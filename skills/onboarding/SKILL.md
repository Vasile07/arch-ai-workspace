# Skill: onboarding

Set up a machine so the workspace can be used: check the tools, clone the repositories into `repos\`, and optionally install dependencies and run each repository's checks. It is safe to run again at any time: existing clones are only fetched, never pulled, reset, or changed.

Use it when `repos\` is missing or incomplete, when a repository was added to `repos.json`, when the human asks to set up a machine, or when `skills/start-working/SKILL.md` sends you here.

## Rules

- Run the scripts. Do not copy the logic into your own commands.
- **Never install software yourself** (Git, `gh`, Python, .NET, Node). Tell the human what is missing and how to install it, and wait.
- **`gh auth login` is interactive. The human runs it.** Never ask for, store, or print tokens or passwords.
- **Never change anything inside `repos\`** during onboarding, except what the setup commands in `repos.json` do (create `.venv`, install dependencies). Do not fix failing checks here; report them.
- Never commit anything from `repos\` (it is git-ignored). Never copy content of the private `arch-ai-paper` repository into this workspace.
- Report real results from the scripts. Do not claim a repository is ready unless the script says so.

## Steps

### 1. Check the environment

```powershell
powershell -ExecutionPolicy Bypass -File scripts\check-env.ps1
```

| Result | Meaning | Action |
|---|---|---|
| Exit code 1, `git`, `gh`, or `gh login` shows `MISSING` | A required tool is missing | Tell the human exactly what is missing and the hint shown in the table. Stop until it is fixed |
| Exit code 0, other tools `missing` | Only needed for some repositories: Python 3.14 for `arch-ai-model`, .NET SDK for `arch-ai-api`, Node.js and npm for `arch-ai-fe`, Codex optional | Note which repositories are affected. Continue; the setup and checks of those repositories will fail or be skipped until the tool is installed |
| Exit code 0, all `OK` | Ready | Continue |

### 2. Clone or update the repositories

```powershell
powershell -ExecutionPolicy Bypass -File scripts\onboard.ps1
```

Options: `-Repo <name>` for one repository only.

Read the table the script prints:

| Column | Meaning |
|---|---|
| State | `cloned`, `fetched` (already existed, only fetched), `fetch failed`, `CLONE FAILED`, or `skipped (optional, no access)` |
| Branch and Default | The current branch and the remote default branch. **The default branch printed here is the truth.** Do not assume `master` or `main` |
| Tree | `clean` or `dirty`. A dirty tree means there are uncommitted changes. Do not touch them. Tell the human if it matters for the next step (see `skills/sync-repos/SKILL.md`) |

- `skipped (optional, no access)` is normal for `arch-ai-paper` when the human has no access. It is not an error.
- `CLONE FAILED` for a required repository gives exit code 1. Check the network and `gh auth status`. If git cannot authenticate, tell the human to run `gh auth login`, and then `gh auth setup-git`.
- `fetch failed`: tell the human. Do not work from a stale clone silently.

### 3. Install dependencies and run checks (only on request)

```powershell
powershell -ExecutionPolicy Bypass -File scripts\onboard.ps1 -Setup -Verify
```

`-Setup` runs each repository's `setup` commands from `repos.json` (for `arch-ai-model`: create `.venv` with `py -3.14` and install the package with its dev tools). `-Verify` runs each repository's `checks` (for `arch-ai-model`: lint, format check, tests, OpenAPI check). It installs packages and takes time, so **run it only if the human asked for a full setup, or confirms**.

| Result in the table | Meaning |
|---|---|
| Setup: `ok` / `none defined` / `FAILED` | Setup commands ran, none exist for that repository, or one failed |
| Checks: `all passed` | Every defined check passed |
| Checks: `no checks defined` | Normal for `arch-ai-api`, `arch-ai-fe`, and `arch-ai-knowledge-base` until their checks are added to `repos.json` |
| Checks: `FAILED: <names>` | Those checks failed. The script also exits with code 1 |

Do not try to fix failing checks as part of onboarding. Report which repository and which check failed, with the relevant output, and ask the human what to do.

### 4. Report to the human

Keep it short:

```
Onboarding finished.

| Repository | State | Default branch | Setup | Checks |
|---|---|---|---|---|
| arch-ai-model | fetched | master | ok | all passed |

Needs your attention:
- <only if not empty: missing tools and which repository needs them, failed checks, repositories with a dirty working tree, an optional repository that was skipped>
```

If you had to stop, use message format 3 in `skills/start-working/SKILL.md`.

## Adding a repository

1. Add an entry to `repos.json`: `name`, `url`, `optional`, `visibility`, `stack`, `env` (`"venv"` for Python repositories, otherwise `null`), `setup` (commands, may be empty), `checks` (a list of `{ "name": ..., "run": ... }`, may be empty), and `notes`. Leave `checks` empty until the commands are confirmed. Do not invent commands.
2. Update `docs/project-context.md` and the repository map if it changed.
3. Commit and push the workspace change.
4. Run `scripts\onboard.ps1 -Repo <name>`.

## Troubleshooting

| Problem | What to do |
|---|---|
| "running scripts is disabled on this system" | Run the script as shown, with `-ExecutionPolicy Bypass`. That setting applies to that run only |
| `py -3.14` is not found | Python 3.14 or the `py` launcher is missing. Check `py -0` for the installed versions, and tell the human to install Python 3.14 from python.org with the launcher option enabled |
| Clone fails with an authentication error | The human runs `gh auth login`, then `gh auth setup-git`, and you run the script again |
| Setup fails in an existing `.venv` | Tell the human. Do not delete the folder yourself. Deleting `repos\<name>\.venv` and running `-Setup` again is the usual fix |
| A table is empty or looks cut | Run the script again and read the exit code. The scripts print tables in a way that works when the output is captured |