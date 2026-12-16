# Maintaining agent guidance

- Keep the root `AGENTS.md` limited to stable rules that matter across most tasks. Every always-loaded line competes for attention on every request.
- Put project architecture, terminology, and real build/test commands in the project's own `AGENTS.md`, not in personal global guidance.
- Put conditional procedures and specialized practices in a guide or skill; point to them clearly and load them only when relevant.
- Add a rule after observing a concrete, repeated failure. Prefer an automated guardrail when the mistake is mechanically detectable; reserve prose for judgment that tools cannot enforce.
- Keep one authoritative copy of each rule. Remove stale, redundant, vague, or conflicting guidance instead of appending another exception.
- Recheck pointers and commands when tools or repositories change. Prefer facts that can be discovered from the project over copied directory maps that can go stale.
