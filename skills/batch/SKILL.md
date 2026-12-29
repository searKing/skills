---
name: batch
description: Use when one mechanical migration spans multiple files or packages.
disable-model-invocation: true
---

Use the migration requested by the user.

1. Identify affected paths, existing edits, the transformation rule and exclusions. Show the proposed units and checks. Stop for a plan-only request; ask for the rule if missing.
2. Assign each writable path to one owner. Reserve shared manifests, lockfiles, generated outputs and repo-wide formatting for a single integration step.
3. Assume agents share the workspace unless verified otherwise. A fresh context is not a worktree. Parallelize writes only with verified isolation or disjoint files and side effects. Otherwise execute sequentially. Never switch the shared checkout under running workers.
4. Give each worker its paths, rule and focused check. Wait for results, inspect the combined diff, and resolve missing or conflicting edits before integration. Preserve unrelated work.
5. Run shared generation once, then build, lint and test the integrated result. Report completed, failed and unverified units with the checks run.
