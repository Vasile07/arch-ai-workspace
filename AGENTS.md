# AGENTS.md: arch-ai-workspace

Instructions for any AI coding agent (Codex, Claude, Copilot, or others) working in this workspace. This file is the single source of truth. Tool-specific files (`CLAUDE.md`, `.github/copilot-instructions.md`) only point here. Wrappers for subagents in `.claude/agents/`, `.codex/agents/`, and `.github/agents/` do not exist yet; roles are started from `agents/*.md` directly.

## What this repository is

The orchestration workspace for **ArchAI**, a dissertation project: an AI-assisted software architecture design assistant for cloud-native SaaS applications.

- It contains **no application code**. It holds the rules, agent roles, skills, tasks, plans, review records, ADRs, and metrics.
- The application code lives in separate repositories, cloned into `repos/` (git-ignored). The list is in `repos.json`; the overview is in `docs/project-context.md`.
- The project idea, research questions, and rules for thesis work are in `docs/THESIS_CONTEXT.md`.
- This repository is **public**. Never commit secrets, tokens, personal data, or content of private repositories (especially `arch-ai-paper`).

## Start here

1. Read this file.
2. If `repos/` is missing or incomplete, follow `skills/onboarding/SKILL.md` (it uses `scripts/onboard.ps1`).
3. Use the routing table below to find the procedure for what the human asked.

## Routing (mandatory)

| When | Read and follow |
|---|---|
| The human wants to start or continue working | `skills/start-working/SKILL.md` |
| A new idea or task must be created | `skills/task-creation/SKILL.md` |
| Writing a plan | `agents/planner.md` |
| Checking a plan before implementation | `agents/plan-checker.md` |
| Implementing a plan | `agents/implementer.md` |
| Reviewing an implementation before the PR | `skills/review-arena/SKILL.md` |
| Opening a pull request | `skills/open-pr/SKILL.md` |
| The human says a PR has review comments | `skills/address-review/SKILL.md` |
| Setting up a machine | `skills/onboarding/SKILL.md` |
| Updating repositories before reading or changing them | skills/sync-repos/SKILL.md |

**If a file referenced here does not exist yet, tell the human which file is missing and stop. Do not improvise the procedure.**

## Workflow

```
task.md (goal, acceptance criteria)
  -> plan.md written by the planner (blocking questions pause the flow)
  -> plan check by one subagent
  -> implementation in repos/<repo> on a branch
  -> review loop: CI first, then reviewers, then the orchestrator   (max 3 rounds)
  -> draft pull request (one per repository)
  -> CI is green: mark the pull request ready
  -> human review on GitHub: approve or comment
  -> address-review: read the comments from GitHub, fix or explain
  -> the human merges
```

The pull request review is the human's only gate. There are no approval gates before it.

## Rules for all agents

**Tasks and plans**

1. **One active task at a time.** Check `changes/README.md` before starting another.
2. A task is **ready** only with: a goal, acceptance criteria, the affected repositories, and a size small enough for one pull request per repository. If not, split it or ask.
3. Every plan has a **Blocking Questions** section. If it is not empty, stop and ask the human. Do not implement.
4. Implement only what the plan says. Record every deviation in the pull request description. If something outside the plan seems necessary, stop and ask.
5. Task files live in `changes/T-NNN-short-name/` (`task.md`, `plan.md`, `review.md`). The task ID is also used in branch names and pull request titles.

**Git and pull requests**

6. Work on a branch named `T-NNN-short-name` in each affected repository. **Never commit directly to the default branch of a code repository.**
7. Open pull requests as **drafts**. Mark one ready only when CI is green. One task is one pull request per repository, small and focused. For a task that touches several repositories, the plan states the merge order.
8. **Never merge.** Never force-push or rewrite published history. Never resolve review threads the human opened; the human resolves them.
9. **Never claim that tests, builds, or checks pass without having run them.** Report the actual result.
10. Workspace files (`changes/`, `docs/`, `metrics/`, skills, agents) are committed to this repository's default branch. Code repositories always go through pull requests.

**Review loop**

11. The review loop is at most **3 rounds**. If must-fix findings remain after that, or a finding shows that the plan itself is wrong, stop and tell the human.
12. The human's pull request comments are the corrections. Record each one, with the verdict and the action, in `changes/T-NNN-short-name/review.md`.

**Decisions and documents**

13. **Do not invent decisions.** Items marked Open or Proposed in any document are not decided. Ask, or put the question in the plan.
14. Significant decisions get an ADR: in `docs/adr/` if they span repositories, otherwise in that repository's `docs/adr/`. Never edit an accepted ADR to change its decision; write a new one that supersedes it. Keep `docs/adr/README.md` up to date.
15. Before touching a repository, read its `AGENTS.md`, `ARCHITECTURE.md`, and `CODING_STYLE.md`. Those rules apply there; where they conflict with this file, this file wins. Update a repository's `ARCHITECTURE.md` in the same pull request as a structural change.
16. Respect the boundary decided in `docs/adr/0001-retrieval-owned-by-model-server.md`: retrieval, prompts, and model calls live in `arch-ai-model` only. The C# backend holds business logic only.

**Thesis and honesty**

17. Help with the dissertation text only when the human asks, and follow the rules in `docs/THESIS_CONTEXT.md` (section 10). Never invent results, numbers, or citations.
18. Be explicit about uncertainty and limitations. When requirements are ambiguous, ask.

**Tools and environment**

19. The human works on **Windows**. Use PowerShell syntax for shell commands, and `git` and `gh` for all GitHub operations. Do not rely on features specific to one coding tool in shared instructions.
20. Append one line per finished task to `metrics/runs.jsonl` (format in the `start-working` skill, once it exists).

## Repository map

| Folder | Purpose |
|---|---|
| `agents/` | Role instructions: planner, plan-checker, implementer, reviewers |
| `skills/` | Step-by-step procedures |
| `changes/` | One folder per task: task, plan, review record |
| `templates/` | Templates for tasks, plans, pull requests, repository docs, ADRs |
| `docs/` | Thesis context, workflow, project context, cross-repository ADRs |
| `metrics/` | Task metrics log |
| `scripts/` | PowerShell scripts: onboarding and environment check |
| `repos/` | Cloned application repositories (git-ignored) |
