# Project context

Short technical overview for agents and for the human. For the project idea, research questions, and thesis rules, read `THESIS_CONTEXT.md`.

## Repositories

| Repository | Stack | Role | Visibility |
|---|---|---|---|
| `arch-ai-api` | C# | Backend: authentication, authorization, persistence, workflows. Calls the model server. No retrieval or prompt logic | public |
| `arch-ai-fe` | React | Frontend | public |
| `arch-ai-knowledge-base` | Markdown | Curated architecture knowledge used for retrieval | public |
| `arch-ai-model` | Python 3.14, FastAPI | RAG pipeline, model server (asynchronous jobs), evaluation harness | public |
| `arch-ai-paper` | text | The dissertation. Optional; never copy its content here | private |

The machine-readable list, with commands, is `repos.json`.

## How the pieces connect

```
arch-ai-fe  ->  arch-ai-api  ->  arch-ai-model  ->  language model (local or hosted)
                                      ^
                  arch-ai-knowledge-base (pinned commit -> vector index, a build artifact)
```

- The backend submits requirements to the model server and polls the job until it succeeds or fails, then stores the result itself.
- The model server owns retrieval, prompt construction, generation, and validation. The API contract is `arch-ai-model/docs/api/openapi.json`, generated from the code.

## Constraints

- Development GPU has 4 GB VRAM. Local models are limited to about 4B parameters at 4-bit quantization.
- Only free models are used: open-weight models locally and free hosted tiers.
- Fine-tuning is out of scope.

## Key decisions

See `adr/README.md`. In short: retrieval and generation live in the model server; Python 3.14 and FastAPI; asynchronous jobs with an in-memory store; the evaluation compares three models with and without RAG.

## Known state to verify

Observed when browsing GitHub; verify before relying on it:

- `arch-ai-api` had no README, and appeared to contain two similarly named domain folders (`Arch.AI.Domain` and `ArchAI.Domain`). Clean up before agents work there.
- Default branches seen on the first onboarding run: `master` for `arch-ai-api`, `arch-ai-fe`, and `arch-ai-model`; `main` for `arch-ai-knowledge-base`. `scripts/onboard.ps1` prints the current one for each repository; always use that, not this note.
- Build and test commands for `arch-ai-api` and `arch-ai-fe` are not defined yet. CI pipelines are planned for both.
