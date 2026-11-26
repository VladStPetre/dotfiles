#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
LOCAL_BIN="$HOME/.local/bin"
FONT_DIR="$HOME/.local/share/fonts"
XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

echo "Updating package index..."
sudo apt update

echo "Installing Zsh and dependencies..."
sudo apt install -y \
  zsh \
  curl \
  git \
  unzip \
  fzf \
  fd-find \
  bat \
  eza \
  ripgrep \
  fontconfig

mkdir -p "$LOCAL_BIN" "$FONT_DIR"

for pair in "fd:fdfind" "bat:batcat"; do
  name="${pair%%:*}"
  package_name="${pair#*:}"
  if ! command -v "$name" >/dev/null 2>&1 && command -v "$package_name" >/dev/null 2>&1; then
    target="$LOCAL_BIN/$name"
    if [[ ! -e "$target" && ! -L "$target" ]]; then
      ln -s "$(command -v "$package_name")" "$target"
    else
      printf 'Keeping existing %s\n' "$target"
    fi
  fi
done

echo "Installing JetBrainsMono Nerd Font..."
font_archive="$(mktemp --suffix=.zip)"
trap 'rm -f "$font_archive"' EXIT
curl -fL --retry 3 \
  https://github.com/ryanoasis/nerd-fonts/releases/latest/download/JetBrainsMono.zip \
  -o "$font_archive"
unzip -oq "$font_archive" -d "$FONT_DIR"
fc-cache -f "$FONT_DIR"

echo "Installing Oh My Posh..."
curl -fsSL https://ohmyposh.dev/install.sh | bash -s -- -d "$LOCAL_BIN"

echo "Installing Starship..."
curl -fsSL https://starship.rs/install.sh | sh -s -- -b "$LOCAL_BIN" -y

echo "Linking dotfiles..."
"$SCRIPT_DIR/link.sh"

mkdir -p "$XDG_CACHE_HOME/zsh" "$XDG_STATE_HOME/zsh"

echo "Setting Zsh as the default shell..."
chsh -s "$(command -v zsh)"

printf '\nDone. Start a new shell with: exec zsh\n'
printf 'Starship is the default prompt. To use your Oh My Posh theme, set ZSH_PROMPT=oh-my-posh.\n'
