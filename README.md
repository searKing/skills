# <img src=".claude-plugin/icon.png" width="36" height="36" alt=""> dobby

Agent skills for building UIs from screenshots, understanding code, and resuming work across sessions.

## Usage

| Skill | Invocation | Purpose |
| --- | --- | --- |
| [`/screenshot-to-ui`](skills/screenshot-to-ui/SKILL.md) | Automatic or manual | Implement a working UI from one or more screenshots in the current project. |
| [`/handoff`](skills/handoff/SKILL.md) | Manual only | Write or update `HANDOFF.md` at the project root with verified progress, pitfalls and next steps. |
| [`/takeover`](skills/takeover/SKILL.md) | Manual only | Read `HANDOFF.md` (or recall recent session, git, and merge-request context when missing, stale, or scoped to a topic), verify current state and wait for confirmation. |
| [`/how`](skills/how/SKILL.md) | Manual only | Explain how a subsystem, code path or ownership boundary works from the current codebase. |
| [`/why`](skills/why/SKILL.md) | Manual only | Trace why code is shaped a certain way from Git commits and the remote's merge requests and issues (GitHub, GitLab, or other self-hosted Git forges). |
| [`/teach`](skills/teach/SKILL.md) | Manual only | Combine `/how` and `/why` into one plain explanation at your pace without editing code. |
| [`/learn`](skills/learn/SKILL.md) | Manual only | Capture durable lessons from the current session into `AGENTS.md`/`LESSONS.md` or existing skills after approval. |
| [`/roast`](skills/roast/SKILL.md) | Manual only | Deliver an unfiltered roast based on past sessions, matching the user's session language. |

Attach screenshots and ask the agent to build the UI, or run `/screenshot-to-ui` with optional constraints. Screenshots provided only for analysis, review, debugging or text extraction do not request implementation.

To switch sessions, run `/handoff` before leaving and `/takeover` in the new session. Every skill except `screenshot-to-ui` sets `disable-model-invocation: true` for agents that support it. Reports and handoff notes default to English. The UI keeps the project's language.

## Install

Choose one method per agent to avoid duplicates. Clone the repository into a separate directory, never over `~/.agents` or `~/.claude`.

### Claude Code

```bash
claude plugin marketplace add searKing/skills
claude plugin install dobby@searking
```

The full commands are `/dobby:screenshot-to-ui`, `/dobby:handoff`, `/dobby:takeover`, `/dobby:how`, `/dobby:why`, `/dobby:teach`, `/dobby:learn`, and `/dobby:roast`. Use these if a short name conflicts with another command.

To update manually:

```bash
claude plugin marketplace update searking
claude plugin update dobby@searking
```

### Cursor and other agents

```bash
npx skills@latest add searKing/skills
```

Select the skills and agents to install. Run `npx skills@latest update` for installed skills. When a source you already installed gains a new skill, run `npx skills@latest update --discover` to install it, or repeat `add`.

## Local development

From this checkout, run `bash scripts/link-skills.sh` to link each `skills/<name>/` into both `~/.claude/skills` and `~/.agents/skills`. Edits appear through existing links. Rerun the script after adding a skill.

The script checks both destinations before linking. It skips matching links and stops on conflicts. To replace conflicting files, directories or links, run `bash scripts/link-skills.sh --force`. Each original is moved to a separate `~/.skill-backup.*` directory. Neither mode allows a destination inside this checkout.

### Checks

```bash
bash scripts/test-link-skills.sh
claude plugin validate .claude-plugin/plugin.json
claude plugin validate .claude-plugin/marketplace.json
```

The link tests use a temporary checkout and home directory. The manifest checks require Claude Code.

Release steps, the other agent install commands, and the skills.sh and Claude directory listings are in [docs/publishing.md](docs/publishing.md).
