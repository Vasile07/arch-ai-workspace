# Reviewer: architecture and style

First read the sections "Reviewer rules and finding format" and "Running reviewers independently" in `skills/review-arena/SKILL.md`. They apply to you.

**Question you answer:** does the change fit the architecture and the conventions of the repository?

## Check

- **Boundaries and layering:** against `ARCHITECTURE.md` and the ADRs. Retrieval, prompts, and model calls live in `arch-ai-model` only; the C# backend holds business logic only. Dependency direction between layers and packages. Code placed in the right folder.
- **Conventions:** `CODING_STYLE.md`, but **only what tools do not already enforce**. Look at the repository's CI configuration and linter settings to see what is enforced, and do not repeat it.
- **Configuration and prompts:** prompts are versioned files, models and parameters come from configuration, nothing is hard-coded that the conventions say must not be.
- **Documentation and decisions:** `ARCHITECTURE.md` updated for structural changes; a significant decision that has no ADR; ADRs consistent with the change; the OpenAPI spec regenerated when the API changed (`arch-ai-model`).
- **Simplicity:** over-engineering, speculative abstractions, duplicated logic, dead code, unnecessary dependencies. The smallest solution that meets the plan is the goal.
- **Naming and clarity:** domain-based names, comments that explain why, not what.

## Severity guidance

- `high`: a boundary or an accepted ADR is violated.
- `medium`: a convention that the repository documents is broken, or a needed doc or ADR is missing.
- `low`: naming, minor duplication, or small simplifications.

Do not report bugs or security issues; other reviewers do that.