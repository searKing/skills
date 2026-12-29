# Developing and publishing dobby

This repository is the plugin `dobby` in the `searking` marketplace. The public install name is `dobby@searking`. Keep the plugin name stable: an existing install is recorded under that name, and another public plugin already uses the name `dobby`.

The version in `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json` must be the same. The manifests describe the source version, not necessarily a published release. Tags use `dobby--v<version>`.

## Install

Use one method for each agent. Installing the plugin and copying the skills both leaves every skill twice. Clone this repository into its own directory. Do not clone it over `~/.agents` or `~/.claude`.

### [Dobby](https://github.com/searKing/openai-agents-go/blob/main/cmd/dobby/README.md)

See [Dobby installation and updates](../README.md#dobby) for the CLI and optional plugin. Users update bundled skills by upgrading Dobby, and installed skills with `dobby plugin update dobby@searking`. The [snapshot refresh](#refresh-dobbys-embedded-subset) is a maintainer step only.

### [Claude Code](https://code.claude.com/docs/en/plugins/install)

From a shell:

```bash
claude plugin marketplace add searKing/skills
claude plugin install dobby@searking
```

From inside a Claude Code session, one command adds the marketplace and installs the plugin:

```text
/plugin install dobby --marketplace searKing/skills
```

Open a new session if the commands do not appear. Qualify any command as `/dobby:<skill>`. This marketplace is the repository itself. It does not appear in Anthropic's plugin directory until someone submits it there.

Update from a shell with:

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

Cursor has no install command inside the chat. Run this in a terminal, then open a new session. The installer is the [skills CLI](https://www.skills.sh/docs/cli):

```bash
npx skills add searKing/skills -g -a cursor -s '*' -y
```

The installed commands have no plugin prefix. See the invocation table in the README. Attaching screenshots and asking for the interface also triggers `screenshot-to-ui`.

For another agent, replace `cursor` with its name, or omit `-a` and `-y` to choose interactively. Omit `-g` to install into the current project instead of the user account. Run `npx skills update -g` for skills that are already installed. When a new skill directory appears, run `npx skills update -g --discover` to install it from the tracked source, or run `add` again. Do not also install `dobby@searking` into the same agent.

## Local development

Run this from a checkout:

```bash
bash scripts/link-skills.sh
```

The script links each `skills/<name>/` directory into `~/.claude/skills` and `~/.agents/skills`. A later pull is visible through those links. Run it again after adding a skill. It checks both destinations before it writes. It skips a link that already points at the same skill and stops when another file or link is in the way.

To replace an existing entry, run `bash scripts/link-skills.sh --force`. The script moves the old entry into a new `~/.skill-backup.*` directory. It refuses a destination that resolves inside this checkout.

Before a release, run:

```bash
bash scripts/test-link-skills.sh
claude plugin validate --strict .
```

The link test uses a temporary checkout and home directory. Validation requires Claude Code and checks that the two manifests agree.

## Release

1. Raise `version` to the same semantic version in both `.claude-plugin/plugin.json` and the `dobby` entry in `.claude-plugin/marketplace.json`.
2. Run the checks above from a clean `main` worktree.
3. Commit and push `main`. Do not rewrite a release that has already been published.
4. Create and push the official tag:

   ```bash
   claude plugin tag --push
   ```

   For version `0.2.0`, this creates the annotated tag `dobby--v0.2.0` at `HEAD`. Preview it with `claude plugin tag --dry-run`.
5. Publish the GitHub release:

   ```bash
   gh release create dobby--v0.2.0 --title "dobby 0.2.0" --notes "Release notes"
   ```

   Replace both occurrences of the version. The repository must stay public for the install commands and directory checks to work.

## Refresh Dobby's embedded subset

Edit the shared `skills/<name>/SKILL.md` here, never the generated snapshot in Dobby. Keep the shared text portable: a client may append user arguments instead of expanding variables and may not supply a session ID. After committing, run `make skills-sync SKILLS_REF=<commit-or-tag>` in the sibling Dobby checkout, followed by `make skills-check` and its tests. Review the snapshot and lockfile together. Publish the source revision before distributing a Dobby release that references it. Updating the marketplace alone does not replace embedded skills.

## skills.sh

There is no submission form and no GitHub Action for skills.sh. The leaderboard records an ordinary installation:

```bash
npx skills add searKing/skills
```

Run that command from a normal shell, with telemetry left on. An installation inside GitHub Actions is marked as CI and is not the documented way to create the listing. The page is `https://skills.sh/searKing/skills`. It appears after the installation is indexed.

## Anthropic plugin directory

Submitting to the browsable Claude directory is a separate, manual step. Open [the developer portal](https://claude.ai/directory/manage), choose **Submit new**, then **Plugin bundle**, and enter `searKing/skills`. Leave the plugin path empty. A person with a paid Claude account must connect GitHub and accept the directory terms. No command in this repository submits that form.

Leave the tracked ref empty to follow `main`. The portal checks later commits on that branch. The git tag remains the version used by plugin clients and does not move after it is pushed.
