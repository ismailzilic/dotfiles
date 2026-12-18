alias c="clear"
alias e="exit"

alias ls="ls --color"
alias la="ls -lahtr"
alias ll="ls -lhtr"

alias tnew="tmux new -s main"
alias tatt="tmux attach -t main"
alias tkill="tmux kill-session -t main"

bindkey '^K' up-line-or-history
bindkey '^J' down-line-or-history
bindkey '^F' autosuggest-accept
bindkey '^H' backward-kill-word

