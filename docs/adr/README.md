# Architecture decision records (all repositories)

ADRs that span several repositories live in this folder. ADRs that only one repository implements live in that repository's `docs/adr/`. This index lists both, so every decision is findable in one place.

Do not edit an accepted ADR to change its decision: write a new ADR that supersedes it and update the old one's status. Numbering is per repository.

## Workspace (cross-repository)

| ADR | Title | Status |
|---|---|---|
| [0001](0001-retrieval-owned-by-model-server.md) | Retrieval and generation are owned by the Python model server | Accepted |

## arch-ai-model

| ADR | Title | Status |
|---|---|---|
| [0001](https://github.com/Vasile07/arch-ai-model/blob/master/docs/adr/0001-model-strategy-under-4gb-vram.md) | Model strategy and evaluation design under a 4 GB VRAM, free-models constraint | Proposed |
| [0002](https://github.com/Vasile07/arch-ai-model/blob/master/docs/adr/0002-python-314-and-fastapi.md) | Python 3.14 and FastAPI for the model server | Accepted |
| [0003](https://github.com/Vasile07/arch-ai-model/blob/master/docs/adr/0003-async-jobs-with-in-memory-store.md) | Asynchronous generation with an in-memory job store | Accepted |

## arch-ai-api, arch-ai-fe, arch-ai-knowledge-base

No ADRs yet.
