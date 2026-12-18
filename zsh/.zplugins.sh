# Install Zinit if missing
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}}/zinit/zinit.git"

[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"

source "${ZINIT_HOME}/zinit.zsh"

autoload -Uz compinit && compinit

# Load plugins
if [[ $+commands[fzf] ]]; then
	eval "$(fzf --zsh)"
fi

if [[ $+commands[zoxide] ]]; then
	eval "$(zoxide init zsh --cmd cd)"
fi

zinit ice lucid wait blockf
zinit light zsh-users/zsh-completions

zinit ice lucid wait
zinit light Aloxaf/fzf-tab

zinit ice lucid wait'1'
zinit light zsh-users/zsh-autosuggestions

# Load prompt
zinit ice pick"async.zsh" src"pure.zsh"
zinit light sindresorhus/pure


# Additional plugin configuration

# Completion Styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'
zstyle ':completion:*' menu no
