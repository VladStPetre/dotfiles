export VIRTUAL_ENV_DISABLE_PROMPT=1

case "${ZSH_PROMPT:-starship}" in
  starship)
    if ! command -v starship >/dev/null 2>&1; then
      print -u2 'starship is not installed; run setup-zsh.sh or set ZSH_PROMPT=oh-my-posh'
      return 1
    fi
    eval "$(starship init zsh)"
    ;;
  oh-my-posh)
    if ! command -v oh-my-posh >/dev/null 2>&1; then
      print -u2 'oh-my-posh is not installed; run setup-zsh.sh or set ZSH_PROMPT=starship'
      return 1
    fi
    eval "$(oh-my-posh init zsh --config "$XDG_CONFIG_HOME/ohmyposh/vsp.toml")"
    ;;
  *)
    print -u2 "Unknown ZSH_PROMPT '$ZSH_PROMPT'; choose starship or oh-my-posh"
    return 1
    ;;
esac
