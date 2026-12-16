---
name: commit-message
description: Generate one concise git commit command from the staged changes.
disable-model-invocation: true
---

# Commit message

1. Read the complete staged diff with `git diff --cached --no-ext-diff --no-textconv --no-color -U0`.
2. If there are no staged changes or Git cannot read the diff, explain that and do not invent a message.
3. Write one concise subject that describes the main user-visible change across the staged diff.
4. Copy the exact final command to the clipboard with `Set-Clipboard -Value 'git commit -m "subject"'`.
5. Return exactly one line in this form, with no label, explanation, or code fence:

   `git commit -m "subject"`

Do not run the commit, change files, or stage anything. Keep the subject on one line and avoid single or double quotes, backticks, dollar signs, or other characters that require shell escaping.

