#!/usr/bin/env bash
set -euo pipefail

# Keep both the checkout and the install targets disposable, even on failure.
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/test home"
repo="$tmp/test repo"
script="$repo/scripts/link-skills.sh"
claude="$HOME/.claude/skills"
agents="$HOME/.agents/skills"
mkdir -p "$repo/scripts" "$repo/skills/sample" "$agents/sample"
cp "$(dirname "$0")/link-skills.sh" "$script"
touch "$repo/skills/sample/SKILL.md" "$agents/sample/local-edit"

expect_conflict() {
  if bash "$script" "$@"; then
    echo "Expected a conflict, but the script succeeded." >&2
    exit 1
  fi
}

# A conflict at the second destination must leave the first untouched.
expect_conflict
[[ ! -e "$claude" && -f "$agents/sample/local-edit" ]]

bash "$script" --force
backups=("$HOME"/.skill-backup.*/sample/local-edit)
[[ -f "${backups[0]}" ]]
for dest in "$claude" "$agents"; do
  [[ -L "$dest/sample" && "$dest/sample" -ef "$repo/skills/sample" ]]
done

# Preserve an equivalent link, even if it uses a different path.
unlink "$claude/sample"
ln -s "$repo/skills/./sample" "$claude/sample"
bash "$script"
[[ "$(readlink "$claude/sample")" == "$repo/skills/./sample" ]]

unlink "$agents/sample"
ln -s "$tmp/missing" "$agents/sample"
expect_conflict
[[ "$(readlink "$agents/sample")" == "$tmp/missing" ]]

# Even --force must refuse a destination inside the checkout.
unlink "$agents/sample"
rmdir "$agents"
ln -s "$repo/skills" "$agents"
expect_conflict --force
[[ ! -L "$repo/skills/sample" && -f "$repo/skills/sample/SKILL.md" ]]
echo "Link tests passed."
