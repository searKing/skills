# <img src=".claude-plugin/icon.png" width="36" height="36" alt=""> dobby

Shared agent skills for engineering, verification, session handoff, code understanding and screenshot-to-UI work. This repository is the source of [Dobby](https://github.com/searKing/openai-agents-go/blob/main/cmd/dobby/README.md)'s embedded skills and the `dobby@searking` plugin.

## Usage

| Skill | Invocation | Purpose |
| --- | --- | --- |
| [`/ambitious-engineering`](skills/ambitious-engineering/SKILL.md) | Automatic or manual | Choose and measure ambitious targets without compromising correctness. |
| [`/batch`](skills/batch/SKILL.md) | Manual only | Partition migrations safely, accounting for shared files and generated outputs. |
| [`/debug`](skills/debug/SKILL.md) | Manual only | Diagnose before editing; include a fix only when requested. |
| [`/grill-me`](skills/grill-me/SKILL.md) | Automatic or manual | Challenge a design with up to three independent questions per round. |
| [`/simplify`](skills/simplify/SKILL.md) | Automatic or manual | Review or simplify a scoped change without altering behavior. |
| [`/verify`](skills/verify/SKILL.md) | Automatic or manual | Verify behavior, build, lint and tests with fresh evidence. |
| [`/screenshot-to-ui`](skills/screenshot-to-ui/SKILL.md) | Automatic or manual | Implement a working UI from one or more screenshots in the current project. |
| [`/handoff`](skills/handoff/SKILL.md) | Manual only | Write or update `HANDOFF.md` at the project root with verified progress, pitfalls and next steps. |
| [`/takeover`](skills/takeover/SKILL.md) | Manual only | Read `HANDOFF.md` (or recall recent session, git, and merge-request context when missing, stale, or scoped to a topic), verify current state and wait for confirmation. |
| [`/how`](skills/how/SKILL.md) | Manual only | Explain how a subsystem, code path or ownership boundary works from the current codebase. |
| [`/why`](skills/why/SKILL.md) | Manual only | Trace why code is shaped a certain way from Git commits and the remote's merge requests and issues (GitHub, GitLab, or other self-hosted Git forges). |
| [`/teach`](skills/teach/SKILL.md) | Manual only | Combine `/how` and `/why` into one plain explanation at your pace without editing code. |
| [`/learn`](skills/learn/SKILL.md) | Manual only | Capture durable lessons in project guidance or skill sources after approval. |
| [`/roast`](skills/roast/SKILL.md) | Manual only | Deliver an unfiltered roast based on past sessions, matching the user's session language. |

Attach screenshots and ask the agent to build the UI, or run `/screenshot-to-ui` with optional constraints. Screenshots provided only for analysis, review, debugging or text extraction do not request implementation.

To switch sessions, run `/handoff` before leaving and `/takeover` in the new session. Manual-only skills set `disable-model-invocation: true` for agents that support it. Reports and handoff notes default to English. The UI keeps the project's language.

## Install

Choose one method per agent to avoid duplicates. Clone the repository into a separate directory, never over `~/.agents` or `~/.claude`.

### [Dobby](https://github.com/searKing/openai-agents-go/blob/main/cmd/dobby/README.md)

**Already using Dobby?** Run `/skills` in an interactive session. Skills marked `built-in` work offline without installing this plugin. The bundled set depends on your Dobby version. Builds with the nine-skill snapshot include `ambitious-engineering`, `batch`, `debug`, `grill-me`, `handoff`, `learn`, `simplify`, `takeover` and `verify`.

**Install or upgrade Dobby itself.** Download the [Dobby release](https://github.com/searKing/openai-agents-go/releases) archive for your OS and CPU, verify it against `checksums.txt`, then extract `dobby` (or `dobby.exe`) into a directory on your `PATH`. Run `dobby version` to confirm. To refresh the built-ins, upgrade the CLI with `dobby update` or install a newer release. Build and update details are in the [Dobby README](https://github.com/searKing/openai-agents-go/blob/main/cmd/dobby/README.md). If you build from source, run `make dev-build` in the updated Dobby checkout and use `./dobby` instead of `dobby` below.

**Install the full catalog** to add `how`, `why`, `teach`, `roast` and `screenshot-to-ui`, or to use newer skills without waiting for a CLI release. With Dobby installed, you only need Git and access to this public skills repository. First check which marketplaces and plugins you already have:

```bash
dobby plugin marketplace list
dobby plugin list
```

If `searking` is **not** listed, register it once with `dobby plugin marketplace add searKing/skills`. Builds with the built-in marketplace skip this step. A listed marketplace does not mean the plugin is installed. If `dobby` is already installed from this marketplace, skip to the update command.

```bash
dobby plugin install dobby@searking
```

**Update the plugin** from this repository's `main` branch:

```bash
dobby plugin update dobby@searking
```

This refreshes the marketplace and replaces the installed plugin. `dobby plugin marketplace update searking` alone only refreshes the catalog. Neither command changes the skills embedded in the CLI.

Restart Dobby after installing or updating, then run `/skills` to check which copy is active. The plugin overrides matching built-ins. To return to the bundled versions, run `dobby plugin uninstall dobby` and restart. Other user or workspace overrides still apply.

### [Claude Code](https://code.claude.com/docs/en/plugins/install)

```bash
claude plugin marketplace add searKing/skills
claude plugin install dobby@searking
```

Use `/dobby:<skill>` (for example `/dobby:debug`) if a short name conflicts with another command.

To update manually:

```bash
claude plugin marketplace update searking
claude plugin update dobby@searking
```

### [Codex](https://developers.openai.com/plugins/build/plugins)

```bash
codex plugin marketplace add searKing/skills
codex plugin add dobby@searking
```

Codex reads `.claude-plugin/marketplace.json` from the repository. Refresh the catalog with `codex plugin marketplace upgrade searking`.

### [GitHub Copilot](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/plugins-finding-installing)

```bash
copilot plugin marketplace add searKing/skills
copilot plugin install dobby@searking
```

Once, add this to `~/.copilot/settings.json`:

```json
{
  "extraKnownMarketplaces": {
    "searking": {
      "source": { "source": "github", "repo": "searKing/skills" },
      "autoUpdate": true
    }
  }
}
```

### [Cursor](https://cursor.com/docs/skills) and other agents

Install with the [skills CLI](https://www.skills.sh/docs/cli):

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

Release steps, and the skills.sh and Claude directory listings, are in [docs/publishing.md](docs/publishing.md).
