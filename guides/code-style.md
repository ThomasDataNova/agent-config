# Code style for changes and examples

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
