# ADR-0001: Retrieval and generation are owned by the Python model server

- **Status:** Accepted
- **Date:** 2026-11-14
- **Deciders:** Project author
- **Affects:** `arch-ai-api` (C#), `arch-ai-model` (Python), `arch-ai-knowledge-base`

## Context

ArchAI turns SaaS requirements into architecture recommendations, trade-off explanations, ADRs, and diagrams. The pipeline uses Retrieval-Augmented Generation (RAG) over the curated `arch-ai-knowledge-base`, plus a local language model. Two services take part: a C# backend (`arch-ai-api`) and a Python model server (`arch-ai-model`).

We need to decide which service performs retrieval (embedding the query, searching the vector index, selecting context) and which service builds the prompt and calls the model.

The thesis evaluates LLMs with and without RAG. That requires the retrieval and generation steps to be configurable, observable, and reproducible in one place.

## Decision

The **Python model server owns the whole AI pipeline**: query embedding, retrieval, context selection, prompt construction, model invocation, output parsing, and schema validation.

The **C# backend owns business logic only**: authentication and authorization, request validation, persistence (projects, requirements, results), orchestration of user-facing workflows, and serving the frontend. It sends requirements to the model server and receives a validated, structured result. It does not perform retrieval, build prompts, or talk to the vector store.

## Alternatives considered

1. **Backend performs retrieval, model server only generates.**
   Rejected: it splits one pipeline across two languages and two repositories, so every change to retrieval, chunking, or prompt structure becomes a cross-repo change. It also makes experiments (with RAG vs without RAG, different embedding models, different top-k) harder to run and reproduce from the evaluation harness.

2. **Hybrid: backend retrieves, server builds the prompt and generates.**
   Rejected for the same coupling reasons, with the additional risk that prompt and retrieved context drift apart.

## Consequences

**Positive**

- AI experimentation, evaluation, and reproducibility live in one repository. The evaluation harness can run the exact pipeline the product runs.
- The backend stays independent of AI internals. Models, embeddings, and prompts can change without backend changes, as long as the contract holds.
- The AI ecosystem (embedding, vector store, and model libraries) is stronger in Python.

**Negative / risks**

- The backend depends on the model server's availability and latency. Timeouts, retries, and a clear failure response are required.
- The contract between the two services becomes the critical boundary and needs explicit versioning and contract tests.
- Vector index and knowledge base deployment are the model server's responsibility.

## Implementation notes

- **Contract:** an OpenAPI specification for the model server API, versioned. The backend generates its client from it. Contract tests run in CI on both sides, with the model mocked.
- **Response shape:** structured JSON validated against a schema before it leaves the model server (recommendations, trade-offs, ADR content, diagram source as text such as Mermaid), plus run metadata (model name and version, prompt version, knowledge base commit hash, retrieval parameters).
- **Operational endpoints:** `/health` and `/ready` on the model server.
- **Reproducibility:** the vector index is a build artifact produced from a pinned knowledge base commit. It is not committed to git.
- **Failure handling:** the backend treats the model server as an unreliable dependency (timeouts, bounded retries, a defined error response to the frontend).

## Open items

- Synchronous request/response vs asynchronous jobs: **Decided**, asynchronous jobs with polling and an in-memory job store (see `arch-ai-model` ADR-0003).
- Streaming of partial results to the frontend: **Open**.
- Model and hardware: **Open**, see the separate decision on hardware.
