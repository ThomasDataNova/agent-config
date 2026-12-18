---
name: pr-description
description: Summarize committed changes on the current branch into a ready-to-paste pull request description.
disable-model-invocation: true
---

# PR description

1. Select the comparison base. Use `origin/HEAD` if it resolves to a commit; otherwise try `origin/Trunk`, then `origin/main`. If none resolves, ask for a base ref rather than guessing.
2. Read the complete committed branch diff with `git diff --no-ext-diff --no-textconv --no-color --find-renames <base>...HEAD`. This compares the current `HEAD` with the merge base, so staged and unstaged working-tree changes are excluded.
3. If Git cannot read the comparison, explain the error and stop. If the diff is empty, report that there are no committed branch changes to describe.
4. Write a concise Markdown description that covers the meaningful changes across the complete diff, not a per-commit summary. Use a `## Summary` heading and focused bullets. Describe only changes supported by the diff; do not claim tests were run or passed.
5. Copy the exact description to the clipboard with `Set-Clipboard -Value 'description'`, doubling any single quotes inside the description and preserving its line breaks. If copying fails, report that explicitly.
6. Return only the description, with no label or code fence. If clipboard copying fails, report that separately.

Do not run commands that modify the repository, stage changes, or create a commit.
