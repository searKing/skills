---
name: why
description: Use when the user invokes /why to trace why code is shaped a certain way from git history and the remote's merge requests or issues.
argument-hint: "<question or target>"
disable-model-invocation: true
---

# Explain why the code is shaped this way

Answer from the historical record, not by guessing from the current code. Do
not edit code or run mutating commands.

## Identify the forge

Run `git remote -v` and classify the remote that contains the target. Do not
assume GitHub, and do not install a client.

- `github.com`: GitHub. Use `gh` (`gh pr view`, `gh issue view`). Refs are `#N`.
- GitLab (`gitlab.com` or self-hosted): use `glab` when it is installed and
  authenticated for that host (`glab mr view`, `glab issue view`). Merge
  requests are `!N`. Issues are `#N`.
- Other self-hosted or internal Git forges: use whatever CLI or MCP client is
  already authenticated for that host (for example `glab` for GitLab-compatible
  forges). Do not call `gh` on a non-GitHub remote.

If no client can read that host, take IDs and URLs from commit subjects and
trailers (`See merge request !N`, `Closes #N`, full URLs) and say the
discussion body was not fetched.

## Investigate

1. Locate the target lines or files, then trace their history with `git log`,
   `git log -S` / `-G`, and `git blame`.
2. Read the commits that introduced the target and each meaningful later
   change.
3. Read the linked merge-request or pull-request discussion, reviews, and
   issues with the client chosen above. Also read nearby ADRs or docs when the
   commit trail is thin.

## Present

- Cite what the authors actually wrote (commit hashes, merge-request or
  pull-request ids, issue ids, dates, and quoted rationale).
- Separate evidence from inference: explicitly label any inference as an
  inference.
- State clearly what the record does not answer. "Nobody wrote down why" is a
  valid finding.
- If the user asks whether the reason still holds, compare the recorded
  premise against the current codebase and say what changed.
