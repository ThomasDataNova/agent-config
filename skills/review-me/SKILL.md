---
name: review-me
description: Review current code changes against repository coding standards and nearby code conventions.
disable-model-invocation: true
---

Review changes for coding-standard and convention violations only. Do not edit files, fix findings, or turn this into a general correctness or security audit.

## Process

1. **Pin the change set.** Run `git status --short`. Use the base ref supplied by the user, or default to `origin/Trunk`. Validate the ref, then review `git diff <base>...HEAD` together with `git diff --cached`. This covers committed branch changes since the merge base and staged changes relative to `HEAD`; exclude unstaged changes. Include added, deleted, and renamed files. If both diffs are empty, report that there are no changes to review. Record the exact changed-file list and combined diff once, then give the same scope to both reviewers.

2. **Build the standards evidence.** Read applicable `AGENTS.md`, `CLAUDE.md`, and Copilot instruction files; search `Wiki/` or `wiki/`, contribution/style guides, and relevant project documentation for coding rules. Inspect applicable formatter, analyzer, and lint configuration so findings do not merely repeat automated checks. For each changed file, inspect nearby code in the same layer and language to identify established local patterns. Prefer explicit written rules over inferred patterns; report both sources precisely.

3. **Run two independent reviewers in parallel.** Use separate subagents with the `standards-reviewer` and `grumpy-reviewer` profiles. Give both the exact same diff, changed-file list, standards-source list, and instruction to inspect surrounding code. They must not see or copy each other's findings. The grumpy reviewer is skeptical about the code, not hostile to the author. If subagent delegation is unavailable, say so instead of simulating two reviewers in one pass.

4. **Verify and consolidate.** Check each proposed finding against the actual diff, surrounding code, and cited standard. Keep only actionable, evidenced deviations. Merge duplicate reports of the same issue; do not drop distinct issues merely because both reviewers found them. Exclude subjective preferences, generic advice, and violations already enforced by configured tooling.

## Output

End with a concise, prioritized list of feedback points. For each point include:

- changed file and line or hunk;
- the concrete mismatch and a suggested correction;
- the written standard (file/page and rule) or nearby code pattern that supports it.

Do not include praise, unrelated bug reports, fixes, or a speculative "pass" checklist. If no evidenced deviations remain, say that no coding-standard or convention findings were found and disclose any standards source the reviewers could not access.
