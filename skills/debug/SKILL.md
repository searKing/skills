---
name: debug
description: Use when a bug, failing test or unexpected result needs a root-cause diagnosis or fix.
disable-model-invocation: true
---

1. Establish expected versus actual behavior. Reproduce with the smallest safe check; capture the exact failure and environment. For intermittent failures, report attempts and frequency.
2. Trace the first incorrect state through the relevant inputs, logs, configuration and recent changes. Test competing explanations one variable at a time. Separate confirmed causes from hypotheses.
3. **Diagnosis only by default.** For a question or investigation, report evidence, the narrowest remedy and how to verify it. Stop without editing files. If blocked, name the missing evidence.
4. Only when a fix is requested, demonstrate a failing regression check, correct the cause without masking the symptom, then rerun the original reproduction and relevant suite. Report results and remaining uncertainty.
