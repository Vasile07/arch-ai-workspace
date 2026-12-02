# arch-ai-workspace

The orchestration workspace for **ArchAI**, a dissertation project on AI-assisted software architecture design for cloud-native SaaS applications.

It holds the rules, agent roles, skills, tasks, plans, review records, decisions, and metrics used to build ArchAI with AI coding agents. The application code lives in separate repositories that this workspace clones into `repos/`.

The workflow is: **plan, implement, review (loop), pull request, human review, comments addressed by the agent**. The pull request review is the only human gate.

## Prerequisites (Windows)

- Git and the GitHub CLI (`gh`), logged in: `gh auth login`
- Python 3.14 (the `py` launcher) for `arch-ai-model`
- .NET SDK for `arch-ai-api`, Node.js for `arch-ai-fe`
- A coding agent: Codex is the tested path; Claude and Copilot are supported through the same `AGENTS.md`

## Quick start

```powershell
git clone https://github.com/Vasile07/arch-ai-workspace.git
cd arch-ai-workspace

powershell -ExecutionPolicy Bypass -File scripts\check-env.ps1      # check tools
powershell -ExecutionPolicy Bypass -File scripts\onboard.ps1        # clone repos into repos\
powershell -ExecutionPolicy Bypass -File scripts\onboard.ps1 -Setup -Verify   # install and run checks
```

Useful options of `onboard.ps1`: `-Repo <name>` for one repository, `-Setup` to run each repository's setup commands, `-Verify` to run each repository's checks.

`arch-ai-paper` is private and optional. It is skipped with a message when you have no access.

Then start your agent in this folder and tell it what you want to work on. It reads `AGENTS.md` first.

## Structure

```
AGENTS.md          rules, workflow, routing (single source of truth)
repos.json         repositories, commands, checks
agents/            planner, plan-checker, implementer, reviewers
skills/            step-by-step procedures
changes/           one folder per task (task, plan, review record)
templates/         task, plan, PR, repository docs, ADR templates
docs/              thesis context, project context, cross-repository ADRs
metrics/           task metrics log
scripts/           check-env.ps1, onboard.ps1
repos/             cloned repositories (git-ignored)
```

## Build status of the workspace

- ✔️ Foundation: `AGENTS.md`, `repos.json`, onboarding and environment scripts, docs
- ✔️ Templates: task, plan, pull request
- ✔️ Planner, implementer, and the `start-working`, `task-creation`, `open-pr`, `sync-repos` skills
- ✔️ `address-review` skill
- ✔️ Plan-checker and the review arena
- ✔️ Metrics log (defined in `skills/start-working/SKILL.md`; the file is created by the first closed task)
- ⏳ Later, only if needed: agent wrapper generation (`scripts/sync-agents.ps1`)

Files that `AGENTS.md` routes to, and that are not written yet, are listed as unchecked here. Agents must stop and report a missing file, not guess.

## Notes for Codex on Windows (verify against the current Codex documentation)

- Codex reads `AGENTS.md` from the folder you start it in, so start it at the workspace root.
- Git pushes and `gh` calls need network access and your credentials. Check that your Codex sandbox and approval settings allow them, otherwise the agent will not be able to push branches or open pull requests.
- `repos/` is git-ignored. The `.ignore` file re-includes it for ripgrep-based file search. If your agent cannot find files inside `repos/`, check this first.

## Documents

- `docs/THESIS_CONTEXT.md`: project idea, research questions, rules for thesis work
- `docs/project-context.md`: repositories, how they connect, constraints
- `docs/adr/README.md`: index of all architecture decisions
