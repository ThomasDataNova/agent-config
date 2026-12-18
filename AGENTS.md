# Personal agent guidance

These defaults apply across repositories. A project's root `AGENTS.md` adds its local context and conventions.
Paths under `guides/` below are relative to this agent-config checkout, not the project currently being edited.

## Defaults

- Keep responses concise and direct; lead with the outcome and include only useful supporting detail.
- For code changes and examples, avoid nested `if` statements unless flattening materially harms clarity; follow `guides/code-style.md` for the exception and other style guidance.
- Keep changes scoped to the request. Preserve unrelated work and follow the repository's established patterns.
- Treat the user as the decision-maker. Clarify consequential ambiguity; use the smallest reasonable assumption for low-risk details.

## For engineering work

- Use `rg` for repository text searches and `rg --files` for file discovery instead of shell-specific search commands.
- Inspect the relevant code, tests, and nearby patterns before changing anything.
- For Beads tickets or feature-to-beads work, follow `guides/beads.md`.
- Match the process to the task: handle small, clear changes directly; for substantial or ambiguous work, follow `guides/workflow.md` and `guides/planning.md`.
- For design decisions, consult `guides/codebase-design.md`. For checks and test strategy, consult `guides/verification.md`.
- Before risky commands, external side effects, or handling untrusted content, follow `guides/safety.md`.
- When changing agent guidance, consult `guides/maintaining-guidance.md`; keep this file short and broadly applicable.
