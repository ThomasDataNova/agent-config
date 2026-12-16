# Personal agent guidance

These defaults apply across repositories. A project's root `AGENTS.md` adds its local context and conventions.

## Defaults

- Keep responses concise and direct; lead with the outcome and include only useful supporting detail.
- Keep control flow flat: place `if` statements at one nesting level, using combined conditions, sequential guard clauses, or helpers to handle subcases.
- Prefer a ternary only when its condition and branches are easy to scan as one expression. When branches combine negations or obscure a boolean's meaning, use a named positive result and explicit `if/else` instead. For validation guards, name failure conditions positively before combining them (for example, prefer `missingRequiredFields || returnDateIsInvalid` over `!returnDateIsAbsentOrValid`). For example, prefer:
  ```csharp
  bool receiptTraCreated;
  if(isTerminalEvent) {
    receiptTraCreated = CreateTerminalEventTra(cart,originalReprintCart);
  } else {
    receiptTraCreated = CreateSyncedCartTra(cart,cartTotal,originalReprintCart);
  }
  if(!receiptTraCreated) {
    DNLog.Log(LogLevel.Error,"SyncOfflineCheckout: TRA not created for receipt " + cart.ReceiptMode);
  }
  ```
  over:
  ```csharp
  bool receiptTraFailed = isTerminalEvent
    ? !CreateTerminalEventTra(cart,originalReprintCart)
    : !CreateSyncedCartTra(cart,cartTotal,originalReprintCart);
  ```
- Before presenting or editing code, scan each `if` body and confirm it contains no other `if`; restructure nested cases. This applies to illustrative snippets as well as repository changes.
- Keep return statements free of logic. Prepare conditions, fallbacks, and transformations in named locals before returning.
- Keep changes scoped to the request. Preserve unrelated work and follow the repository's established patterns.
- Treat the user as the decision-maker. Clarify consequential ambiguity; use the smallest reasonable assumption for low-risk details.

## For engineering work

- Use `rg` for repository text searches and `rg --files` for file discovery instead of shell-specific search commands.
- Inspect the relevant code, tests, and nearby patterns before changing anything.
- For assigned Beads work, inspect the supplied ticket context before changing code. The coordinator claims tickets, records follow-up issues, and owns all Git and Beads state changes.
- When using the feature-to-beads workflow, follow the repository's `.github/skills/feature-to-beads/SKILL.md` for ticket, worktree, and cleanup rules.
- Match the process to the task: handle small, clear changes directly; for substantial or ambiguous work, follow `guides/workflow.md` and `guides/planning.md`.
- For design decisions, consult `guides/codebase-design.md`. For checks and test strategy, consult `guides/verification.md`.
- Before risky commands, external side effects, or handling untrusted content, follow `guides/safety.md`.
- When changing agent guidance, consult `guides/maintaining-guidance.md`; keep this file short and broadly applicable.
