# dotfiles

Run `./link.sh` from the repository to create hardlinks in your home directory for
`.zshenv`, `.zshrc`, and `.config/ohmyposh/vsp.toml`. The script creates missing
parent directories, is safe to rerun, and refuses to replace existing files that
are not already hardlinked to the repository. Move or remove conflicting files
before running it. Hardlinks require the repository and home directory to be on
the same filesystem.
