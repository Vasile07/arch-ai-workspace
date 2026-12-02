# ArchAI: Thesis and Application Context

Purpose of this file: give any agent (Codex, Claude, Copilot) enough context to help write the dissertation at any time, without re-explaining the project. It is the shared source of truth for the **idea**, not for the implementation. For implementation details, read each repository's `ARCHITECTURE.md`.

Status legend used in this file:

- **Decided**: confirmed by the author.
- **Proposed**: suggested, not yet confirmed. Do not present it as settled.
- **Open**: needs a decision from the author.

---

## 1. Working title (Decided)

**AI-Assisted Software Architecture Design Assistant for Cloud-Native SaaS Applications**

## 2. Theme (Decided)

The dissertation explores the use of Large Language Models (LLMs) and Retrieval-Augmented Generation (RAG) to support software architecture design and decision-making for modern cloud-native SaaS applications.

Designing the architecture of a SaaS application requires balancing several quality attributes (scalability, maintainability, security, availability, operational cost) while also addressing SaaS-specific concerns: multi-tenancy, tenant isolation, authentication and authorization, and deployment strategies. These decisions are complex and require significant expertise.

Recent advances in AI suggest that LLMs can assist software architects by analyzing requirements, proposing architectural solutions, explaining trade-offs, and generating Architecture Decision Records (ADRs).

## 3. Main idea (Decided)

Design and evaluate an AI-assisted framework that transforms SaaS application requirements into architecture recommendations and architectural decision support.

A prototype application (ArchAI) is developed to:

- Analyze functional and non-functional requirements.
- Recommend suitable architectural patterns.
- Suggest SaaS-specific architectural decisions (multi-tenancy, tenant isolation, authentication and authorization strategies, deployment).
- Explain architectural trade-offs.
- Generate Architecture Decision Records (ADRs).
- Produce architecture diagrams.

**Key point:** the focus of the dissertation is the **evaluation of AI as a decision-support tool for software architecture**, not the application itself. The application is the instrument used for the evaluation.

The application focuses **only on SaaS applications**.

## 4. Research questions (Decided)

**Main question:** To what extent can Large Language Models support software architecture decision-making for cloud-native SaaS applications during the early stages of software development?

**Sub-questions:**

1. Can LLMs transform SaaS application requirements into meaningful architectural recommendations?
2. Can LLMs recommend appropriate SaaS-specific architectural decisions such as multi-tenancy, authentication, and deployment strategies?
3. Can LLMs generate useful Architecture Decision Records (ADRs)?
4. How closely do AI-generated recommendations align with software architecture best practices?
5. What are the strengths and limitations of AI-assisted architecture design?

## 5. Expected contributions (Decided)

- A framework for AI-assisted software architecture design for cloud-native SaaS applications.
- A prototype demonstrating the proposed framework.
- An evaluation of the effectiveness of LLMs in software architecture decision-making.
- Identification of strengths, limitations, and potential future improvements.

## 6. The application: components (Decided)

| Component | Technology | Repository | Role |
|---|---|---|---|
| Backend API | C# | `arch-ai-api` | Receives requirements, orchestrates the pipeline, calls the model and knowledge base |
| Frontend | React | `arch-ai-fe` | User interface for entering requirements and viewing recommendations, ADRs, diagrams |
| Knowledge base | Markdown documents | `arch-ai-knowledge-base` | Curated architecture knowledge used for retrieval (RAG) |
| AI model | Local model (contents Open) | `arch-ai-model` | Language model used for generation. Repository created, still empty |

**Out of scope (Decided):** fine-tuning or training any model. The system uses pre-trained models, with and without RAG. The `arch-ai-model` repository contains the RAG pipeline (ingestion, chunking, embeddings, retrieval), the generation layer, the model server that answers the backend, and the evaluation harness. Notebooks are for exploration only.

Implementation details (pipeline stages, prompts, retrieval design, data model) are **Open** and will be documented in the repositories' `ARCHITECTURE.md` files as they are built. Do not infer them from this file.

## 7. Evaluation approach (Proposed, not decided)

This section is a starting point for discussion. The author has not confirmed it.

- A **set of SaaS requirement scenarios** with reference architecture decisions, derived from established sources (for example, well-known architecture literature and cloud provider guidance).
- A **rubric** to score outputs, covering for example: fit of the recommended pattern, correctness of tenancy and isolation choices, authentication and authorization choices, quality of trade-off explanation, usefulness and completeness of ADRs.
- **Comparison conditions**, for example with and without RAG, and possibly different models.
- **Raters**: the author, and ideally at least one independent expert; optionally an LLM-as-judge as a secondary signal (with its limits stated).
- **Reproducibility metadata** for every run: model name and version, parameters, prompt version, knowledge base commit hash, scenario used, date.

Open questions: number of scenarios, who the independent raters are, which models are compared, which metrics are reported.

## 8. Development process (Decided, secondary to the thesis)

The application is built through an AI-assisted workspace: a planner, an implementer, and a multi-agent review step, followed by a GitHub pull request reviewed by the author. See `AGENTS.md` for the rules. The process can be described in the thesis as the development method, but it is not the research subject. If the thesis discusses it, use the task files and metrics log in the workspace as evidence.

## 9. Thesis structure and language (Open)

- Language of the thesis: **Open**.
- University template and formatting requirements: **Open**.
- Chapter structure: **Open**. A typical outline for reference only: Introduction, Background and related work, Proposed framework, Implementation, Evaluation, Results and discussion, Conclusions and future work.
- University rules on the use of AI tools in writing: **Open**. Check them before using agents to produce thesis text.

## 10. Rules for agents helping with the thesis

1. **Do not invent results, numbers, citations, or quotations.** If evidence is missing, write a clearly marked placeholder such as `[TODO: result from evaluation run X]`.
2. **Cite real sources only.** If a source cannot be verified, say so. Prefer peer-reviewed papers, books, and official documentation, and give the full reference.
3. **Distinguish status.** Treat Proposed and Open items as unconfirmed, and ask the author before writing them as fact.
4. **The author owns the text.** Offer outlines, drafts, critique, and editing suggestions as requested; the author decides what goes into the thesis. Follow the university's policy on AI use.
5. **Keep claims proportional.** The evaluation is on a limited set of scenarios, so avoid overgeneralizing. State limitations explicitly.
6. **Use evidence from the workspace** (task files, metrics log, evaluation runs, ADRs) rather than memory when describing what was done.
7. **Ask when ambiguous.** Do not fill gaps with assumptions about the implementation.

## 11. Decision log (starts empty)

Record thesis-relevant decisions here as they are made, with date and reason.

| Date | Decision | Reason |
|---|---|---|
| | | |

## 12. Pointers

- Per-repository architecture: `ARCHITECTURE.md` in each repository.
- Per-repository conventions: `CODING_STYLE.md` in each repository.
- Task history and review evidence: `changes/` in this workspace.
- The thesis text itself (when started): the separate private `arch-ai-paper` repository, ignored by this workspace.
