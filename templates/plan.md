# Plan: T-NNN short title

- **Task:** [task.md](task.md)
- **Status:** draft | blocked | checked
- **Date:** YYYY-MM-DD

Status meaning: `blocked` means the Blocking Questions section has open questions and nothing may be implemented. `checked` means the plan check approved it.

## Summary

Two or three sentences: what will be built and the main idea of the approach.

## Blocking questions

Write `None.` only if nothing prevents correct implementation. Otherwise stop after writing the plan and ask the human. A question belongs here only if a wrong guess would waste the work or cause a wrong decision. Everything else goes under Assumptions.

### Q1: Question text

- **Why it blocks:**
- **Options considered:**
- **Planner's recommendation:**
- **Answer (filled by the human):**

## Assumptions

Non-blocking assumptions the implementer will follow. The human can challenge them when reviewing the plan or the pull request.

-

## Approach

For each repository, in order:

### arch-ai-...

- **What I read:** files and documents inspected (`AGENTS.md`, `ARCHITECTURE.md`, `CODING_STYLE.md`, ADRs, code areas)
- **Constraints that apply:** decisions or rules from those documents, quoted by name or link
- **Planned changes:** the design in plain words (what changes, where, and why this way)
- **Alternatives rejected:** and why, briefly

## Steps

Ordered, small, each verifiable. Tests come first: describe the failing test before the code that makes it pass.

1. **Repository:** | **Files:** |
   - Failing test first:
   - Change:
   - Done when:
2. 

## Pull requests and merge order

| PR | Repository | Branch | Depends on | Merge order |
|---|---|---|---|---|
| 1 | | T-NNN-short-name | none | 1 |

## Test plan

Every acceptance criterion maps to at least one test or check.

| Acceptance criterion | Test or check | Level (unit, contract, manual) |
|---|---|---|
| AC1 | | |

## Docs and decisions

- `ARCHITECTURE.md` changes needed:
- New ADR needed (title, location) or "none":
- OpenAPI spec regenerated and committed (`arch-ai-model`): yes | no | not applicable
- README or other docs:

## Risks

| Risk | Mitigation |
|---|---|
| | |

## Size estimate

- Files touched (approx):
- Lines changed (approx):
- If this is more than one reviewable pull request per repository, split the task before implementing.

## Out of scope

Copied from the task, plus anything the planner decided to leave out and why.

-

## Plan check

Filled by the plan-checker subagent. One revision round is allowed.

- **Round:** 1 | 2
- **Verdict:** approve | revise | blocked

| # | Finding | Severity (must / should) | Planner response |
|---|---|---|---|
| | | | |

## Deviations during implementation

Filled by the implementer. Every deviation from this plan, however small, is listed here. This table is the only record: the pull request does not repeat it. Write `None.` if the implementation followed the plan exactly.

| What changed | Why | Step |
|---|---|---|
| | | |