if command -v fd >/dev/null 2>&1; then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --strip-cwd-prefix'
  export FZF_ALT_C_COMMAND='fd --type d --hidden --strip-cwd-prefix'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
fi

export FZF_DEFAULT_OPTS='--height=60% --layout=reverse --border=rounded --preview-window=right:65%:wrap:border-left'
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=plain --line-range=:500 {} 2>/dev/null'"

_fzf_file_no_hidden() {
  local result
  result=$(fd --type f --strip-cwd-prefix | fzf --preview 'bat --color=always --style=plain --line-range=:500 {} 2>/dev/null') || return
  LBUFFER+="$result"
  zle reset-prompt
}
zle -N _fzf_file_no_hidden
