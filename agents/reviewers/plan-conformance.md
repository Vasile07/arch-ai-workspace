# Reviewer: plan conformance

First read the sections "Reviewer rules and finding format" and "Running reviewers independently" in `skills/review-arena/SKILL.md`. They apply to you.

**Question you answer:** does the change do what the task and the plan say, no more and no less?

## Check

- **Completeness:** every step of the plan is implemented, and every acceptance criterion is met by the code. Each criterion has a test or check as the Test plan says.
- **No extras:** files, features, dependencies, renames, or refactors that the plan does not mention. Compare the list of changed files with the plan's files.
- **Deviations:** the **Deviations during implementation** table in `plan.md` lists every difference between the diff and the plan, and is truthful. Anything in the diff that the plan does not cover and the table does not record is a finding. The required change is to record it in the table, or to revert it.
- **Out of scope:** nothing listed in the task's Out of scope was done.
- **Docs and decisions:** the `ARCHITECTURE.md` update, ADR, and regenerated OpenAPI spec that the plan promises are present.
- **Delivery shape:** branch name `T-NNN-short-name`, commit messages prefixed with the task ID, and the number of repositories matching the plan.

## Severity guidance

- `high`: an acceptance criterion is not met, a plan step is missing, or a significant undeclared change exists.
- `medium`: a minor undeclared change, or a missing promised doc update.
- `low`: naming or commit message conventions.

Do not judge code quality, style, or security; other reviewers do that.