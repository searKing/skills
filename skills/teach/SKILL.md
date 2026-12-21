---
name: teach
description: Use when the user invokes /teach to explain a change or subsystem plainly so they truly understand it.
argument-hint: "<topic, change, or question>"
disable-model-invocation: true
---

# Teach a change or subsystem

Explain what a thing is, how it works, and why it is built that way in one
plain account at the user's pace. The goal is understanding, not changing code.

## Gather

1. Orient yourself on what the user is asking about and why (reviewing,
   debugging, about to change it, or new to it). Skip what they plainly
   already know.
2. Combine current behavior (as in `/how`) and historical rationale (as in
   `/why`). For a small change, one of them may be enough.
3. Preserve `/why`'s confidence and uncertainty markers: never turn an
   inference or missing record into a stated fact.

## Explain

- Start with a plain definition: name the thing, say what it is in general
  terms, then tie it to the specific code in front of you.
- Explain the concrete mechanism and the problem it solves, not a list of
  functions and constants.
- Give the smallest complete answer first, then offer to go deeper on specific
  threads. Do not quiz the user or pad with framing labels.
- For flows with three or more moving parts, build the diagram up in small
  steps rather than dumping one full diagram at the end.
- Reply with the explanation itself, never a report about what you did.
