ZPLUGINDIR="$ZDOTDIR/plugins"

_zplugin_load() {
  local repository="$1"
  local plugin="$2"
  local plugin_path="$ZPLUGINDIR/$plugin"

  if [[ ! -d "$plugin_path" ]]; then
    mkdir -p "$ZPLUGINDIR"
    printf 'Installing %s...\n' "$plugin"
    git clone --depth=1 "https://github.com/$repository/$plugin" "$plugin_path" || {
      printf 'ERROR: failed to install %s\n' "$plugin" >&2
      return 1
    }
  fi

  source "$plugin_path/$plugin.plugin.zsh"
}

zplugin-update() {
  local plugin_path
  for plugin_path in "$ZPLUGINDIR"/*/; do
    [[ -d "$plugin_path" ]] || continue
    printf 'Updating %s...\n' "${plugin_path:t}"
    git -C "$plugin_path" pull --ff-only || return 1
  done
}

_zplugin_load zsh-users zsh-autosuggestions
_zplugin_load zsh-users zsh-history-substring-search
_zplugin_load zdharma-continuum fast-syntax-highlighting
