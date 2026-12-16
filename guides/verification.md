# Verification

- Read the project's documented commands and inspect its manifests or CI configuration. Use the existing toolchain and conventions.
- Choose the smallest checks that directly cover the changed behavior. Add or update focused tests for behavior changes and important edge cases.
- For bug fixes, reproduce the failure or write a regression test first when practical; confirm the test distinguishes the broken behavior from the fix.
- Do not weaken assertions, delete useful tests, or add success-shaped fallbacks merely to make checks pass. Investigate failures and fix their cause.
- For UI or end-to-end behavior, use the available browser, integration, or manual feedback loop when unit tests cannot establish the result.
- Review the final diff for missed requirements, accidental scope, and unrelated edits. Report what was and was not verified accurately.
