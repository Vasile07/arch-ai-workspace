# Skill: sync repositories

Bring a repository in `repos\`, or the workspace itself, to the latest state of its default branch, safely. Used by the planner before reading and by the implementer before creating a branch. It never destroys anything: no `reset`, `clean`, `stash`, `rebase`, `checkout --` or force options, ever.

## Steps for each repository

Use `$repo = "repos\<name>"` for a code repository, or `$repo = "."` for the workspace itself.

### 1. Collect the state

```powershell
git -C $repo fetch --prune
git -C $repo remote set-head origin --auto          # only if origin/HEAD is missing
$default = (git -C $repo symbolic-ref --short refs/remotes/origin/HEAD) -replace '^origin/', ''
$current = git -C $repo rev-parse --abbrev-ref HEAD   # "HEAD" means detached
git -C $repo status --porcelain                       # changes, including untracked files
git -C $repo rev-list --count "origin/$default..HEAD" # commits not on the default branch
```

If the fetch fails (network, access), stop and report. Do not work from stale data silently.

### 2. Classify the changes from `status --porcelain`

**Ignorable.** Only untracked files (`??`), and only editor, tool, and build leftovers: `.idea/`, `.vscode/`, `.vs/`, `*.user`, `*.suo`, `bin/`, `obj/`, `node_modules/`, `__pycache__/`, `.venv/`, `.DS_Store`, `Thumbs.db`, `*.log`, `*.tmp`. Do not mention them to the human, unless they cause a problem later.

**Relevant.** Everything else:
- any modified, staged, deleted, renamed, or conflicted tracked file (`M`, `A`, `D`, `R`, `U`), even if it is inside `.vscode/` or `.idea/`
- untracked files that look like someone's work: source code, tests, documents, notes, configuration, data. When unsure, look at the file name and the first lines. If it still looks like work, it is relevant.

If a tracked file shows as modified but `git diff` shows only line-ending or whitespace differences, treat it as noise, but still do not discard it.

### 3. Decide

| Situation | Action |
|---|---|
| On the default branch, nothing relevant, no local-only commits | `git -C $repo pull --ff-only` |
| On another branch, nothing relevant, and the branch is fully pushed or already merged into the default branch (`git -C $repo branch --merged "origin/$default"` lists it) | `git -C $repo checkout $default`, then `git -C $repo pull --ff-only` |
| On another branch (or detached HEAD) with relevant changes or local-only commits | **Do not switch.** Go to "Cannot sync" |
| On the default branch with relevant changes or local-only commits | **Do not pull.** Go to "Cannot sync" |

If `pull --ff-only` fails (diverged history, or an untracked file that blocks an incoming file), stop and report the exact error. Do not retry with other options.

### Cannot sync

Do not modify the repository. Report to the human, in one short message per repository: the current branch, what is pending (the relevant files and the number of local-only commits), and the options:

1. The human commits, pushes, or shelves the work, and you run this skill again.
2. For the **planner only**: continue read-only from `origin/<default>` (`git show origin/<default>:<path>`, `git ls-tree -r origin/<default> --name-only`), if the human agrees. The plan then states that it is based on the remote default branch and not on the local working tree.

The **implementer never continues** on a repository that cannot be synced.
For the workspace itself, the read-only option does not apply. Stop and report: the instructions you would follow may be out of date.

### 4. Record the result

Write down, for each repository: the branch it was on, what you did (pulled, switched and pulled, could not sync), and the commit the work is based on:

```powershell
git -C $repo rev-parse --short "origin/$default"
```

The planner records the commit in the "What I read" line of the plan's Approach section. The human only needs a message when a repository could not be synced.

## After syncing

The repository is on its default branch, up to date, with at most ignorable files present. The planner reads from here. The implementer creates the task branch from here.