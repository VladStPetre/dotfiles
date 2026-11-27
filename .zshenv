export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"
export STARSHIP_CONFIG="$ZDOTDIR/starship.toml"

export ZSH_PROMPT=oh-my-posh

##### Java + Maven setup #####
export JAVA_HOME=$HOME/.jdks/corretto-25.0.5.1
export M2_HOME=$HOME/_tools/apache-maven-3.10.2


# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

##### PATH #####
export PATH=$PATH:$HOME/.fzf/bin
export PATH=$PATH:$JAVA_HOME/bin:$M2_HOME/bin


### !!!! obfuscate before commiting !!! ###

#### Docker swarm ####
