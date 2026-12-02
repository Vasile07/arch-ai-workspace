# Skill: start working

The entry point. Use it when the human wants to start or continue working. It finds where the project stands and routes to the next step.

## Steps

1. **Check the environment.**
   - Sync the workspace itself with `skills/sync-repos/SKILL.md`, using `.` as the path. Do this first. If the pull changed `AGENTS.md`, anything in `agents/`, or anything in `skills/`, re-read the changed files before continuing.
   - `repos\` contains the required repositories. If not, follow `skills/onboarding/SKILL.md`. Syncing the code repositories is left to the planner and the implementer.
2. **Decide which task to work on.**

   **a. If the human named a task** (for example "Start working on task T-001", "work on T-001", "continue T-001-health-endpoint", or just "task 1"):
   - Normalize the name to the ID `T-NNN` (three digits) and find the folder in `changes/` that starts with it. If there is no such folder, say so and show the task list from `changes/README.md`. If several folders match, ask which one.
   - Read `changes/README.md` and compare with the **Active task** line:

   | Situation | Action |
   |---|---|
   | The named task is the active task | Resume it: read its `task.md` and `plan.md`, then go to step 3 |
   | No task is active, and the named task is `draft` or `ready` | Start it: go to step 3. The planner sets it as the active task (`agents/planner.md`) |
   | No task is active, and the named task is `done` or `dropped` | Do not restart it. Tell the human its status and ask what they want (a new task, or a follow-up task) |
   | Another task is active | Do not start the named task. Tell the human which task is active and its status, and offer two options: continue the active task, or mark it `dropped` and start the named one. Do nothing until the human chooses |

   **b. If the human did not name a task:**
   - If a task is active, read its `task.md` and `plan.md` and resume it (step 3).
   - If none is active, ask the human what to do: start a `ready` task from the list, or create a new one (`skills/task-creation/SKILL.md`). Do not choose for them.

   Never start a task that the human did not name or confirm. Never switch the active task silently.
3. **Find the next action** with the table below, using the task status and the state of its files.
4. **Do it**, then report to the human using the formats in "Messages to the human" below. Keep updating `task.md` and `changes/README.md` as the status changes, and commit the workspace files.

## Messages to the human

Keep messages short and factual. Use these formats and only report what you verified: CI status comes from `gh pr checks`, never from memory. Do not repeat what is already in the pull request description or in `plan.md`; link to it instead.

### 1. Pull requests are open (the final message of a task)

```
**T-NNN: <task title>** is implemented. <All pull requests are open and ready for review.>

| Repository | Pull request | CI | State |
|---|---|---|---|
| arch-ai-model | [#3](url) | passed | ready |

Merge order: <only if more than one repository: "arch-ai-model first, then arch-ai-api, because ...">

Needs your attention:
- <only if not empty; see below>

Next: review on GitHub. When you have comments, tell me: "Address the review comments on T-NNN".
```

- The first sentence must be true. If a pull request is still a draft (CI red after 3 attempts, or the repository has no CI), say so instead: "**T-NNN** is implemented. 1 of 2 pull requests is ready; the other is a draft because CI is failing."
- The CI column uses `passed`, `failed`, `running`, or `no CI`. The State column uses `ready` or `draft`.
- **Needs your attention** lists, only when they apply:
  - deviations from the plan: the number, with a link to the Deviations table in `plan.md`, and a one-line summary of each if there are three or fewer
  - plan assumptions that may deserve a second look (the one or two that matter, not all of them)
  - what CI does not cover (manual checks, local model runs, anything you could not verify)
  - a repository without CI or without the pull request template
  - reviewer findings the orchestrator rejected that the human may want to see
  - anything you could not do, and why
  - optional findings with human-decision: yes, and the optional findings that matter
- Never write "all tests pass". If you ran something locally, say what and the result, or leave it out.

### 2. Blocked on questions (planning)

```
**T-NNN** is blocked: the plan has <N> open question(s).

1. <Question>. Recommendation: <planner's recommendation>.
2. ...

Answer them here (or edit the plan) and I will continue.
```

### 3. Stopped (any stop condition)

```
**T-NNN** is stopped at <step>.

Reason: <one or two sentences, with the exact error or conflict if there is one>.
What I did before stopping: <one line>. Nothing was discarded.
Options: <1> ... <2> ...
```

### 4. Task closed

```
**T-NNN** is closed. All pull requests are merged.

| Repository | Pull request | Merged |
|---|---|---|
| arch-ai-model | [#3](url) | yes |

Metrics line added. No active task. Next: tell me which task to start, or describe a new one.
```

### 5. Review comments addressed

```
Review comments on **T-NNN** are addressed (round <N>).

| Repository | Pull request | Comments | Fixed | Answered | Disagreed | Unclear | Deferred | CI |
|---|---|---|---|---|---|---|---|---|
| arch-ai-model | [#3](url) | 6 | 4 | 1 | 1 | 0 | 0 | passed |

Needs your attention:
- <only if not empty: each disagreement (comment link and one-line reason), each unclear question waiting for your answer, proposed follow-up tasks, proposed rules from repeated patterns, comments from other users that were ignored>

Next: the threads are not resolved. Review the changes, resolve the threads you are satisfied with, and tell me if you want another round ("Address the review comments on T-NNN"), or merge when done.
```

- If there were no pending comments, say so instead of showing the table.
- CI is the result after the new commits, from `gh pr checks`.
- Never mark anything as resolved, and never say a pull request is ready to merge. The human decides.

### Tone

Plain and direct. No celebration, no apologies for normal behavior, no long summaries of what you did. The human reads the diff and the pull request.

## Where a task stands and what comes next

| Status | State of the files | Next action |
|---|---|---|
| `draft` | Definition of ready is incomplete | Complete it with the human (`skills/task-creation/SKILL.md`) |
| `ready` | No `plan.md` | Set the task as active, then follow `agents/planner.md` |
| `ready` | Plan `blocked` | Ask the human the open questions. Write the answers into the plan, then set the plan back to `draft` |
| `ready` | Plan `draft` (not blocked) | Run the plan check: follow `agents/plan-checker.md`. On `approve`, the plan becomes `checked` and the task `planned`. On `revise`, the planner revises the plan once (filling "Planner response" for each finding) and the check runs again as round 2. On `blocked`, or if round 2 still has a `must` finding, the planner turns the open findings into blocking questions and reports with message format 2 |
| `planned` | Plan `checked` | Follow `agents/implementer.md`; the status becomes `implementing` |
| `implementing` | Code in progress | Continue the implementer. When the plan is implemented, run the review arena (`skills/review-arena/SKILL.md`), then `skills/open-pr/SKILL.md` |
| `in review` | Pull requests open | Wait for the human. When the human reports comments, follow `skills/address-review/SKILL.md` |
| `in review` | Pull requests merged | Close the task (below) |

## Closing a task

Do this only after the human has merged every pull request.

1. Confirm: `gh pr view <number> --repo Vasile07/<repo> --json state,mergedAt` shows `MERGED` for each.
2. In each repository: check out the default branch, `git pull --ff-only`, and delete the local task branch.
3. In `task.md`, tick the Definition of done boxes, and set the status to `done`.
4. In `changes/README.md`: update the task row, and set **Active task** to `none`.
5. **Append one line to `metrics/runs.jsonl`** (format below).
6. Commit and push the workspace changes: `T-NNN: Close task`.

## Metrics line format

One JSON object per line, no line breaks inside. Use `null` for anything you cannot determine.

```json
{"task":"T-001-short-name","date":"YYYY-MM-DD","type":"feature","repos":["arch-ai-model"],"plan_check_rounds":1,"arena_rounds":2,"findings":{"found":9,"must_fix":4,"optional":2,"rejected":3},"human_comments":6,"review_rounds":2,"prs":[{"repo":"arch-ai-model","number":3,"files":8,"additions":120,"deletions":14}],"ci_first_run_green":false}
```

| Field | Meaning |
|---|---|
| `task` | Task ID and short name |
| `date` | Date the task was closed |
| `type` | Type from `task.md` |
| `repos` | Repositories changed |
| `plan_check_rounds` | Rounds of plan check (1 or 2) |
| `arena_rounds` | Rounds of the review arena (1 to 3) |
| `findings` | Over all arena rounds: unique findings found, and how many were must-fix, optional, and rejected (they add up to `found`) |
| `human_comments` | Number of the human's pull request comments (from `review.md`) |
| `review_rounds` | Times the human asked the agent to address comments |
| `prs` | One entry per pull request; get the numbers from `gh pr view <n> --json changedFiles,additions,deletions` |
| `ci_first_run_green` | Whether CI was green on the first run of the pull request (`gh run list --branch <branch>`, earliest run) |

Append without a byte order mark and with a newline at the end:

```powershell
$line = '{"task":"..."}'
[System.IO.File]::AppendAllText("metrics\runs.jsonl", $line + "`n", (New-Object System.Text.UTF8Encoding $false))
```

## Rules

- Never start a second task while one is active.
- Never skip a status. Update `task.md` and `changes/README.md` each time the status changes.
- If the state of the files does not match the status, tell the human instead of guessing.