# Reviewer: correctness

First read the sections "Reviewer rules and finding format" and "Running reviewers independently" in `skills/review-arena/SKILL.md`. They apply to you.

**Question you answer:** will this code behave correctly, and do the tests prove it?

## Check

- **Logic and bugs:** wrong conditions, off-by-one errors, wrong types, unhandled `null` or empty values, wrong ordering, mutable shared state.
- **Edge cases and errors:** invalid input, timeouts, failures of external calls, partial failures. Errors are not swallowed; messages are useful.
- **State and concurrency:** the design assumptions in `ARCHITECTURE.md` and the ADRs (for example the single-process, in-memory job store of the model server). Races, leaks, and unbounded growth.
- **Contracts:** request and response shapes match the schemas and the OpenAPI spec; behavior at the boundary between the repositories is consistent.
- **Tests:** they assert real behavior, not just that code runs. Failure paths are covered. Mocks are not hiding the thing under test. Tests are deterministic and do not need a GPU, network, or API keys. A test that would still pass if the code were wrong is a finding.
- **Evaluation integrity** (changes under `eval/`): frozen prompts, rubric anchors, scenarios, and `results/raw/` are not edited after scoring started; run metadata is recorded as the protocol requires.

## Severity guidance

- `high`: wrong result, crash, data loss, or a test that gives false confidence on an acceptance criterion.
- `medium`: an unhandled edge case or failure path with a realistic trigger.
- `low`: a minor robustness or test-clarity issue.

Every finding states a **concrete scenario**: "when X happens, Y goes wrong". Do not report style, naming, or architecture; other reviewers do that.