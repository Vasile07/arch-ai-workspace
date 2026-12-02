# Skill: task creation

Turn the human's idea into a task folder that meets the **Definition of ready**. You do not plan or implement here.

## Steps

1. **Find the next ID.** List the folders in `changes/`. The new ID is the highest `T-NNN` plus one, with three digits (`T-001` for the first). The folder name is `T-NNN-short-name`, where the short name has at most four lowercase words joined by hyphens.
2. **Create the folder and copy** `templates/task.md` into it as `task.md`. Fill in the ID, type, repositories, creation date, and branch name (`T-NNN-short-name`).
3. **Fill in the content with the human**, in this order:
   - **Description:** what the human wants to achieve, fix, or build, and why. Use their words. Ask only about what is missing.
   - **Context:** only what is not obvious from the repositories: background, constraints, relevant ADRs and documents (link them).
   - **Acceptance criteria:** concrete and checkable. Rewrite any vague criterion ("works well", "is clean") into something that can be verified by running a command or inspecting a specific result. Propose criteria to the human; do not invent requirements.
   - **Out of scope:** things that look related but must not be done. Propose some, since they prevent scope creep.
4. **Check the Definition of ready.** Tick each box only when it is true:
   - The description is clear.
   - Acceptance criteria are testable.
   - The affected repositories are listed.
   - The task is small enough for one reviewable pull request per repository. If it is bigger, propose a split into several tasks and ask the human how to proceed.
   - No other task is active.
   - Out of scope is stated.
5. **Set the status.** `ready` if every box is ticked, otherwise `draft`. A `draft` task is a backlog item and can be completed later.
6. **Register it** in the table in `changes/README.md` (title, repositories, status). Do not change the **Active task** line; the planner sets it when work begins.
7. **Commit and push** the workspace change: `T-NNN: Create task`.
8. **Report** to the human: the task ID, the status, and what is missing if it is still a draft.

## Guidelines

- Ask a few focused questions at a time, not a long form. Use the project documents to avoid asking what you can already read.
- Prefer several small tasks over one large one. If you find a second, separate goal in the idea, propose it as another task.
- Respect decided architecture (`docs/adr/README.md`). If the idea conflicts with a decision, tell the human instead of writing it into the task.
- The ID is also used for branches and pull request titles, so it must not change after creation.
- Public repository: never write secrets or private content into a task.