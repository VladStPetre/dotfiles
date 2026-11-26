alias ls='eza --icons auto'
alias ll='eza -lh --icons --git'
alias la='eza -lah --icons auto --git'
alias tree='eza --tree --icons auto'
alias cat='bat'

compdef eza=ls

alias diff='diff --color=auto'
alias grep='grep --color=auto'
alias df='df -h'
alias -- -='cd -'
alias glog='PAGER="less -F -X" git log'
alias gadog='PAGER="less -F -X" git log --all --decorate --oneline --graph'

alias mvni='mvn clean install'

alias syncstart='sudo systemctl start syncthing@$USER.service'