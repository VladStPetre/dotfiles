# dotfiles

Run `./setup-zsh.sh` to install Zsh, fzf, fd, bat, eza, ripgrep, JetBrainsMono Nerd
Font, Oh My Posh, and Starship, then link the configuration and select Zsh as your
login shell. The script targets Ubuntu/Debian package names. To link files without
installing packages, run `./link.sh` directly.

The Zsh configuration lives in `.config/zsh` and is linked to `~/.config/zsh`;
`.zshenv` sets that directory as `ZDOTDIR`. The upstream Starship theme is
`.config/zsh/starship.toml` and is the default prompt. Your existing Oh My Posh
theme remains at `.config/ohmyposh/vsp.toml`; select it with `ZSH_PROMPT=oh-my-posh`.
Both prompt programs are installed by the setup script.

The linking script creates hardlinks, creates missing parent directories, is safe
to rerun, and refuses to replace existing files that are not already hardlinked to
the repository. Move or remove conflicting files before running it. Hardlinks
require the repository and home directory to be on the same filesystem.
