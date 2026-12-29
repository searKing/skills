---
name: ambitious-engineering
description: Use for ambitious targets (100x faster, half the LOC), historical bug properties, invariant proofs, overnight runs or help choosing engineering goals and terminology.
---

# Ambitious engineering

Use the size of the goal to challenge the design. Be empirical about the result.
The user's actual outcome matters more than the proxy metric.

## Choose the task

Use the current user's goal. A bare slash invocation means no goal. Follow the first matching route:

- **“I lack the vocabulary”:** give 8–12 domain terms ranked by how much each changes the design. Show what each would change here and how to request it precisely. Stop and wait for a choice; no edits or baseline required.
- **No goal or only “optimize this”:** inspect the repo read-only. Look for expensive paths, duplication, fix history, benchmarks and state transitions. Suggest 4–6 concrete goals, each with a file or package, evidence of leverage, a measurable target, an exact check and a constraint. Recommend one, ask the user to choose, then stop. Do not edit.
- **Specific goal:** follow the requested scope. A question, review or plan does not authorize implementation. For unattended work, establish the overnight limits before starting.

## Agree on what counts

State the contract briefly. Use repo conventions for obvious defaults; ask only about choices that materially affect scope or correctness.

1. **Target:** name the user-visible outcome, workload, unit and threshold. Pair it with a second quantified goal when useful. Keep both if requested; never silently lower either.
2. **Floor:** by default preserve features, public HTTP/CLI/protocol behavior, data migrations, formatting and readability. All existing tests must pass. Never delete, skip or weaken tests to hit a number.
3. **Evidence:** before editing, record the starting revision and local changes, exact measurement commands, inputs and existing check results. Separate pre-existing failures from regressions. Continue unaffected work if safe, but never call a failing or unrun check green.

## Execute and verify

Study the real call path, specification or reference implementation first. Compare a structural alternative with the obvious local fix. Test the hypothesis most likely to change the outcome, then remeasure after each reversible step.

### Make this 100x faster

Profile first. Quantify how much time the hotspot accounts for; if eliminating it cannot reach the goal, reconsider the algorithm, data representation, batching or I/O across the call chain. Verify output equivalence. Repeat the same benchmark on both versions with identical inputs, environment, concurrency and cache state. Report sample count, median and spread per hotspot and end-to-end. Never compare a warm microbenchmark to a cold full run.

### Delete half the codebase

Freeze the counting rule and module boundaries first. Default to production LOC, excluding tests, generated and vendored code on both sides. Count new and moved code too. Remove proven dead paths, duplication and redundant abstractions in slices. Check tests, types, lint and build after each slice. Moving code out of scope or compressing formatting is not a reduction.

### Turn every past bug into a property test

Define the history range and inventory fixes from logs and diffs, not just `fix:` subjects. Map each fix to a general rule, generated input domain or state transitions, and a reproducible failing seed. Run the same property on the pre-fix revision in a temporary checkout and on the current code. Preserve local changes. Count only **expected assertion failure before, pass now**. A build error, missing history or unrelated failure is unverified. Report verified fixes / total, listing exceptions by revision.

### Prove implicit invariants or find counterexamples

Inspect ordering, bounds, concurrency, retries, persistence and protocol transitions. State each property, assumptions and scope. Check the premise is reachable. Classify each as **proved** (show the argument or proof artifact), **refuted** (minimal reproducible trace), or **unresolved**. Fuzzing and bounded searches only establish what was checked; no counterexample is not a general proof.

### Other goals

- **Root cause / leaks:** reproduce the symptom, isolate the mechanism and add a regression check. For leaks, compare retained resources after repeated identical load and cleanup cycles, not total allocations.
- **Redesign without a big-bang rewrite:** describe the target, then ship independently testable steps with an exit criterion, rollback and green checks for each. Use flags where they make rollback safer.

## Overnight work

Before unattended execution, establish the goal, base revision, isolated worktree or agreed workspace, checks, time or iteration budget, and decision log location. Record each decision, evidence and next action. Do not assume background execution is available. Commit only with explicit permission. Pushing, publishing, deploying and destructive cleanup each require separate authorization.

Stop when all targets and floors pass, no useful experiment fits the remaining budget, or progress needs unavailable evidence or permission. Report the blocker and next experiment instead of retrying unchanged work.

## Review and report

Prefer an independent reviewer or different model when available and permitted. Have it assess the contract, diff and raw evidence before seeing the author's verdict. Resolve disagreement with a discriminating test. Otherwise do a separate review pass and label it self-review.

Run the final checks. Give one row per target, hotspot or module. Example: make decoding 100x faster and halve production LOC while preserving wire compatibility.

| Metric and scope | Baseline | Final | Change | Target | Verdict |
| --- | --- | --- | --- | --- | --- |
| Decode latency | 40 ms/op | 4 ms/op | 10x faster | ≤0.4 ms/op | Missed |
| Decoder LOC | 2,000 | 900 | 55% reduction | ≤1,000 | Met |

Include exact commands, floor results, trade-offs and remaining bottlenecks. Overall success requires every target and floor to pass. Mark incomparable or missing evidence **unverified**, not met or missed. Never claim “every” without a denominator.
