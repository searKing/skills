---
name: how
description: Use when the user invokes /how to explain how a subsystem, code path, or ownership boundary works.
argument-hint: "<question or target>"
disable-model-invocation: true
---

# Explain how the code works

Answer "how does X work?" questions from the current codebase. Do not edit
code or run mutating commands.

## Explore

1. If the scope is ambiguous, state your interpretation and explore. The user
   can redirect.
2. Trace the real execution path in the codebase: entry points, runtime flow,
   key types, state transitions, and package or layer boundaries.
3. For placement or ownership questions ("where should this live", "which
   package owns this"), compare existing patterns in the repo and cite them.

## Present

Write for a senior engineer onboarding onto this area:

- Lead with the high-level mental model in plain terms.
- Walk through the runtime flow with exact `path:line` and symbol citations.
- Call out non-obvious invariants, edge cases, and failure modes.
- Keep it focused on what the code does now. Use `/why` for historical
  rationale.
