# Skill: open pull requests

Publish the finished work as **draft** pull requests, get CI green, and mark them ready for the human. You never merge.

## Preconditions

- The implementation is finished in every repository, committed on the branch `T-NNN-short-name`, with no relevant uncommitted changes (ignorable files as defined in skills/sync-repos/SKILL.md do not count)    .
- The review arena finished with the outcome `pass` (`skills/review-arena/SKILL.md`). Its prepared values go into the "Review arena" section of the pull request description.
- The Deviations table in `plan.md` is filled in and committed.
- Documentation, ADRs, and (for `arch-ai-model` API changes) the regenerated `docs/api/openapi.json` are committed.
- The repository's checks were run locally, with real results.

## Steps for each repository, in the plan's merge order

1. **Push the branch.**
   ```powershell
   git -C repos\<name> push -u origin T-NNN-short-name
   ```
2. **Fill in the pull request description.**
   - Use `repos\<name>\.github\pull_request_template.md`. If the repository has none, use `templates\pull_request_template.md` from the workspace, and tell the human that the repository lacks the template.
   - Fill every section honestly. Leave nothing as template placeholder text. Write `none` where nothing applies.
   - Review arena section: rounds, must-fix findings found and fixed, rejected findings with reasons, open items. If the arena was skipped, say so.
   - Do not repeat the plan, deviations, or acceptance criteria. Link the task folder instead.
   - Save the body to a temporary file **outside the repository**, as UTF-8 without a byte order mark:
     ```powershell
     $body = Join-Path $env:TEMP "pr-T-NNN-<name>.md"
     [System.IO.File]::WriteAllText($body, $text, (New-Object System.Text.UTF8Encoding $false))
     ```
3. **Create the draft pull request.**
   ```powershell
   $default = (git -C repos\<name> symbolic-ref --short refs/remotes/origin/HEAD) -replace '^origin/', ''
   gh pr create --repo Vasile07/<name> --draft --base $default --head T-NNN-short-name `
     --title "T-NNN: <task title>" --body-file $body
   ```
   Note the pull request number from the output.
4. **Watch CI.**
   ```powershell
   gh pr checks <number> --repo Vasile07/<name> --watch
   ```
   (Check that your `gh` version supports `--watch`.)
   - **Green:** go to step 5.
   - **Red:** read the failure (`gh run view <run-id> --repo Vasile07/<name> --log-failed`), fix it with a new commit on the branch, push, and watch again. At most **3 attempts**; then stop and report to the human. Never fix a failure by weakening a test or editing CI to skip it.
   - **No checks reported (the repository has no CI yet):** do not mark the pull request ready. Tell the human, state it in the pull request description, and leave it as a draft for the human to decide.
5. **Mark it ready** only when CI is green: `gh pr ready <number> --repo Vasile07/<name>`.

## After all pull requests exist

- **Several repositories:** update each description's "Related pull requests and merge order" line with the links to the others (`gh pr edit <number> --repo Vasile07/<name> --body-file $body`).
- Add the pull request links to the Notes section of `task.md`.
- Set the task status to `in review` in `task.md` and in `changes/README.md`.
- Commit and push the workspace changes: `T-NNN: Open pull requests`.
- **Tell the human** with message format 1 in `skills/start-working/SKILL.md` ("Messages to the human").

## Rules

- Never run `gh pr merge`, never use admin overrides, never force-push.
- Never mark a pull request ready while CI is red or not finished.
- Never put secrets, tokens, or private repository content in a description.
- Do not resolve review threads. When the human has comments, follow `skills/address-review/SKILL.md`.