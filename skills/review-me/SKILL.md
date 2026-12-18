---
name: review-me
description: Review committed and work-in-progress changes against repository coding standards and nearby conventions.
disable-model-invocation: true
---

Review changes for coding-standard and convention violations only. Do not edit files, fix findings, or turn this into a general correctness or security audit.

## Process

1. **Pin the change set.** Run `git status --short` and record `HEAD`. If the user supplies a base ref, validate that it resolves to a commit; stop and explain if it does not. Otherwise try `origin/HEAD`, then `origin/Trunk`, then `origin/main`. If none resolves, review working-tree changes against `HEAD` only and disclose that committed branch changes could not be compared without a base. Record the exact changed-file list, `git diff <base>...HEAD` when a base is available, `git diff --cached`, `git diff`, and the contents of untracked files from `git ls-files --others --exclude-standard` as one snapshot. Include additions, deletions, and renames; flag binary or unreadable files whose contents cannot be reviewed. If the snapshot has no changes, report that there are no changes to review. Distinguish committed, staged, unstaged, and untracked changes; when they overlap, review the final contents without attributing unstaged lines to the staged or committed snapshot.

2. **Build the standards evidence.** Read applicable `AGENTS.md`, `CLAUDE.md`, and Copilot instruction files; search `Wiki/` or `wiki/`, contribution/style guides, and relevant project documentation for coding rules. Inspect applicable formatter, analyzer, and lint configuration so findings do not merely repeat automated checks. For each changed file, inspect nearby code in the same layer and language to identify established local patterns. Prefer explicit written rules over inferred patterns; report both sources precisely.

3. **Review directly by default.** Inspect the entire snapshot and applicable standards yourself, regardless of file or line count. If the change spans distinct conventions or layers and an independent standards pass is likely to uncover different issues, run the `standards-reviewer` and `grumpy-reviewer` profiles in parallel instead. Give both the same recorded snapshot, changed-file list, standards-source list, and instruction to inspect surrounding code while distinguishing snapshot layers from later changes. They must not see or copy each other's findings. Do not delegate merely because a size threshold was crossed. If the snapshot cannot be fully inspected, disclose the unreviewed scope rather than reporting a complete review.

4. **Verify and consolidate.** Check every finding against the recorded snapshot, surrounding code, and cited standard. Keep only actionable, evidenced deviations. For delegated reviews, request continuation if a response is truncated and merge duplicates without dropping distinct issues. Exclude subjective preferences, generic advice, and violations already enforced by configured tooling. Before reporting, check whether `HEAD`, tracked diffs, or untracked contents changed during review; if so, refresh the snapshot and review the new scope rather than presenting stale findings.

## Output

End with a prioritized set of separate fenced text blocks, one per distinct finding; put the priority outside each block. Copying any one block into a fresh coding-agent conversation must give it a complete, single-issue task. Include:

- the repository-relative changed file and line or hunk, plus the reviewed base/`HEAD` and whether the change is committed, staged, unstaged, or untracked, so the agent can locate the right code;
- the concrete mismatch and requested correction, scoped to this issue alone;
- the written standard (path/page and relevant rule) or nearby file and pattern that supports it;
- a focused way to verify the correction, without claiming a check has already run.

Place any review-wide caveats outside the pasteable blocks. Do not mix multiple issues into a single task or require access to this review conversation to understand a block. Do not include praise, unrelated bug reports, fixes, or a speculative "pass" checklist. If no evidenced deviations remain after completing the applicable review path, say that no coding-standard or convention findings were found and disclose any standards source the reviewer(s) could not access.
