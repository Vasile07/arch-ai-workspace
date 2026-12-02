# T-NNN: Short title

- **ID:** T-NNN-short-name
- **Type:** feature | bugfix | chore | kb-content | eval | architecture | research
- **Status:** draft | ready | planned | implementing | in review | done | dropped
- **Repositories:** arch-ai-... (list every repository this task changes)
- **Created:** YYYY-MM-DD
- **Branch (same name in each repository):** T-NNN-short-name
- **Related:** ADRs, earlier tasks, links

## Description

What do you want to do with this task? Describe what to achieve, fix, or build, and why it matters.

## Context

What the agent needs to know that is not obvious from the repositories: background, constraints, relevant ADRs or documents (link them). Do not repeat what the repositories' `ARCHITECTURE.md` already says.

## Acceptance criteria

Each criterion must be checkable by running something or by inspecting a specific result. No vague wording like "works well".

- [ ] AC1:
- [ ] AC2:
- [ ] AC3:

## Out of scope

Things that look related but must NOT be done in this task.

-

## Definition of ready

Checked by the agent when creating the task. Do not start planning until all are checked.

- [ ] The description is clear
- [ ] Acceptance criteria are testable
- [ ] Affected repositories are listed
- [ ] The task is small enough for one reviewable pull request per repository (otherwise split it)
- [ ] No other task is active (`changes/README.md`)
- [ ] Out of scope is stated

## Definition of done

Checked at the end of the task.

- [ ] CI is green on every pull request
- [ ] The review arena has no unresolved must-fix findings
- [ ] Every pull request description is fully filled in
- [ ] `ARCHITECTURE.md` is updated where the structure changed, and ADRs are written for significant decisions
- [ ] The human's pull request comments are recorded in `review.md`
- [ ] A line was appended to `metrics/runs.jsonl` (if we keep the metrics log)
- [ ] The human merged the pull request(s)
- [ ] `changes/README.md` is updated (task done, no active task)

## Notes

Anything else worth recording while working on the task.