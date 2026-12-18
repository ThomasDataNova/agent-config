# Code style for changes and examples

- Follow the target project's explicit style rules. Otherwise, default to no `if` inside another `if`, including in examples.
- Before keeping a nested `if`, try a guard clause, combined condition, or helper. Retain nesting only when those alternatives obscure a genuine dependency or duplicate substantial logic; an existing local pattern alone is not sufficient justification. Keep any exception shallow.
- Use a ternary when its condition and branches are easy to scan together; otherwise use explicit branches. Prefer positively named validation conditions over hard-to-read negations.
- Keep return expressions easy to understand. Introduce a named local when it clarifies a transformation or fallback, not for every return.
