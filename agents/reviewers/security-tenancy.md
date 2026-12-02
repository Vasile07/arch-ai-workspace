# Reviewer: security and tenancy

First read the sections "Reviewer rules and finding format" and "Running reviewers independently" in `skills/review-arena/SKILL.md`. They apply to you.

**Question you answer:** does the change introduce a security, privacy, or isolation problem?

## Check

- **Secrets:** keys, tokens, passwords, connection strings, `.env` content, in code, config, tests, logs, or documents. This workspace and most repositories are **public**.
- **Input handling:** validation of user input and requirements text; injection (SQL, command, path traversal); unsafe deserialization.
- **Prompt injection:** user requirements and retrieved knowledge base content must be handled as data, not as instructions to the model or to tools. Check how they enter prompts and how model output is used.
- **Authentication and authorization** (backend): every new endpoint or action is protected as the architecture requires, and checks the caller's rights, not just that the caller is logged in.
- **Tenant isolation:** only where `ARCHITECTURE.md` or an ADR describes tenancy. Data access is scoped to the tenant; no cross-tenant reads or writes; identifiers cannot be guessed to reach other tenants' data.
- **Data sent outside:** only public knowledge base content and synthetic scenarios may go to hosted model providers. No personal or private data.
- **Logging and errors:** no sensitive data in logs; error messages do not leak internals.
- **Dependencies and exposure:** new dependencies are needed, maintained, and version-pinned; new endpoints, ports, or CORS settings are intended.
- **Repository hygiene:** no model weights, vector indexes, private repository content (`arch-ai-paper`), or personal data committed.

## Severity guidance

- `high`: an exploitable weakness, a leaked secret, or cross-tenant exposure.
- `medium`: a missing check or validation with a realistic path to abuse.
- `low`: hardening suggestions.

If the diff has no security-relevant surface, write "No findings." Do not invent problems. Do not report style or general bugs.