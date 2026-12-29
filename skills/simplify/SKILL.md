---
name: simplify
description: Use when the user wants a simplicity review or behavior-preserving cleanup of specific changes.
---

Keep observable behavior, public contracts and unrelated edits intact.

1. Honor the requested paths, revision range and staging scope. For staged-only review use `git diff --cached` and the index version, not working-tree content. For unstaged changes use `git diff`. Without an explicit scope, check `git status --short`, both diffs and relevant untracked files. If no change is in scope, stop.
2. Look for duplicated logic, dead branches, needless indirection and repeated work. Prefer existing helpers. Reject changes that only save lines or hide complexity behind a new abstraction.
3. For review-only requests, report locations, concrete benefits and risks, then stop without editing.
4. For cleanup, make only justified changes in scope. Format touched files, run lint and relevant behavior tests, and review the diff. Report what became simpler and the evidence that behavior stayed the same.
