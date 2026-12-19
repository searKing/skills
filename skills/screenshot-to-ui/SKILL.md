---
name: screenshot-to-ui
description: >-
  Use when the user asks to build or update a working UI from one or more
  screenshots, including follow-up images for the same implementation.
  Exclude requests solely for analysis, design review, debugging or text extraction.
argument-hint: "[implementation constraints]"
---

# Screenshot to UI

Implement the pictured UI in the current project. Use the screenshots for
visual intent, the repository for engineering conventions and existing
business logic for behavior. Preserve the product's language and localization.

## Confirm the input

- `/screenshot-to-ui` requests implementation by default. Respect any narrower
  request: if the user only wants analysis, review, debugging or transcription,
  handle that task without starting a UI implementation.
- Use relevant screenshots already in the conversation. If none are accessible,
  ask the user to attach one and wait. If the user says more are coming,
  wait for the batch. Otherwise start with the available images.
- Inspect all images before editing. Group related views by screen, navigation
  and state. Use later images to refine the same implementation. For example,
  two scroll positions of one dialog show one scrollable body, not two dialogs.
- Infer visible details directly. Ask only about missing access, essential
  business rules the project cannot resolve or changes that risk breaking
  existing behavior. Otherwise proceed through implementation and verification.

## Fit the project

Trace the relevant routes, components, design tokens, state, request layer,
data models and i18n. Map each visible feature to existing or missing behavior.
Reuse the stack and components. Keep state in one place and split complex
forms by business responsibility. Avoid unnecessary dependencies.

Prefer real APIs. When an endpoint is missing, isolate and label mock data
outside the UI components. Preserve existing workflows. Use project tokens
unless the user explicitly requests a pixel match, and explain visible tradeoffs.

## Build and exercise the UI

If `ui-ux-pro-max` is available in `~/.agents/skills`, `~/.claude/skills`
or `~/.cursor/skills`, consult its `SKILL.md` for additional visual guidance.
Keep the project constraints and the following requirements in either case.
Continue without installing anything if the skill is absent.

- Match layout, type hierarchy, spacing, borders, radii and icons. Use body
  text of at least 12px, readable contrast and layered surfaces in dark mode.
  Use project icons, not emoji. Avoid decorative controls and page overflow.
- Wire every pictured action, including menus, selection, sorting, filters and
  expansion. Distinguish hover, focus, active, selected and disabled states.
  Provide keyboard access, visible focus, usable targets and accessible names.
- Show loading, empty, success and error states. Prevent duplicate submissions.
  Label fields, validate inline, handle defaults and reset, preserve input on
  failure and guard unsaved changes. Confirm destructive actions.
- Keep dialogs within the viewport with a fixed header and footer, scrollable
  body and working close controls. Check long text, large lists and small screens.

## Verify and report

Run the project's available build, lint and relevant tests. Launch the app
and inspect the real UI in a browser or its native interface. Compare each
screenshot with the corresponding state at relevant viewport sizes. Exercise
the interactions, fix visible deviations and recheck affected flows.

Report briefly in English by default: features and screenshots covered, key
files, real APIs versus mocks, checks run, visual guidance used and remaining
issues. If visual inspection was blocked, say why and what remains unverified.
