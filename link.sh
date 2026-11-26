#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
HOME_DIR="${HOME:?HOME must be set}"

sources=(
  ".zshenv"
  ".zshrc"
  ".config/ohmyposh/vsp.toml"
)

check_link() {
  local relative_path="$1"
  local source="$SCRIPT_DIR/$relative_path"
  local target="$HOME_DIR/$relative_path"

  if [[ ! -f "$source" ]]; then
    printf 'Missing source file: %s\n' "$source" >&2
    return 1
  fi

  if [[ -e "$target" || -L "$target" ]] && [[ ! "$source" -ef "$target" ]]; then
    printf 'Refusing to replace existing target: %s\n' "$target" >&2
    printf 'Move or remove it, then run this script again.\n' >&2
    return 1
  fi
}

for relative_path in "${sources[@]}"; do
  check_link "$relative_path"
done

for relative_path in "${sources[@]}"; do
  source="$SCRIPT_DIR/$relative_path"
  target="$HOME_DIR/$relative_path"

  if [[ "$source" -ef "$target" ]]; then
    printf 'Already linked: %s\n' "$target"
    continue
  fi

  mkdir -p "$(dirname -- "$target")"
  if ln -- "$source" "$target"; then
    printf 'Linked: %s -> %s\n' "$target" "$source"
  else
    printf 'Could not create hardlink at %s. Hardlinks require both paths to be on the same filesystem.\n' "$target" >&2
    exit 1
  fi
done
