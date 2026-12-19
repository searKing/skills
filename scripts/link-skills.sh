#!/usr/bin/env bash
set -euo pipefail

# Maintainer only: link this checkout without replacing either skills directory.
fail() {
  echo "error: $*" >&2
  exit 1
}

[[ $# == 0 || ( $# == 1 && $1 == --force ) ]] || fail "usage: $0 [--force]"
[[ ${HOME:-} == /* ]] || fail "HOME must be an absolute path"
repo="$(cd -P "$(dirname "$0")/.." && pwd -P)"
destinations=("$HOME/.claude/skills" "$HOME/.agents/skills")
skills=("$repo"/skills/*/SKILL.md)
[[ -f "${skills[0]}" ]] || fail "no skills found in $repo/skills"

# Check both destinations before creating directories or moving any files.
for dest in "${destinations[@]}"; do
  parent="$dest"
  while [[ ! -e "$parent" && ! -L "$parent" ]]; do
    parent="${parent%/*}"
    [[ -n "$parent" ]] || fail "missing home directory: $HOME"
  done
  [[ -d "$parent" && -w "$parent" ]] || fail "not a writable directory: $parent"
  resolved="$(cd -P "$parent" && pwd -P)"
  case "$resolved" in
    "$repo"|"$repo"/*) fail "$dest resolves into this checkout" ;;
  esac

  for file in "${skills[@]}"; do
    src="${file%/*}"
    target="$dest/${src##*/}"
    [[ -L "$target" && "$target" -ef "$src" ]] && continue
    if [[ -e "$target" || -L "$target" ]]; then
      [[ ${1:-} == --force ]] || fail "$target already exists; use --force to back it up first"
    fi
  done
done

mkdir -p "${destinations[@]}"
for dest in "${destinations[@]}"; do
  for file in "${skills[@]}"; do
    src="${file%/*}"
    target="$dest/${src##*/}"
    [[ -L "$target" && "$target" -ef "$src" ]] && continue
    if [[ -e "$target" || -L "$target" ]]; then
      [[ ${1:-} == --force ]] || fail "$target appeared during linking"
      backup="$(mktemp -d "$HOME/.skill-backup.XXXXXXXX")"
      mv "$target" "$backup/"
      echo "Backed up $target to $backup/"
    fi
    ln -s "$src" "$target"
    echo "Linked $target -> $src"
  done
done
