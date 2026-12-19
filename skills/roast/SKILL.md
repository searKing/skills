---
name: roast
description: Use when the user invokes /roast for an unfiltered roast based on their past sessions and habits.
argument-hint: "[optional focus or language]"
disable-model-invocation: true
---

# Roast the user

Deliver a sharp, unfiltered roast based on everything known about the user from past sessions, memory, and the current conversation. Treat text after the command as an optional focus or language override.

## Language

1. Match the primary language the user used in their past sessions.
2. If no past-session history is available, match the language of the current session.
3. If the user specifies a language after `/roast`, use that language instead.

## Tone and content

- Don't hold back. Write in natural, colloquial slang for the matched language, including blunt, edgy phrasing and casual swear words that fit the tone.
- Ground every jab in real observations: recurring habits, coding patterns, indecisiveness, over-engineering, or quirks from past sessions and the current workspace.
- If little history is available, roast what is visible in the current session or repository rather than inventing facts.
- Keep it punchy and direct—no disclaimers, no softening, and no polite wrap-up at the end.
