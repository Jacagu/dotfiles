# Plugin Manager Zinit
# Download Zinit, if it's not installed yet
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"

# Source/load zinit
source "${ZINIT_HOME}/zinit.zsh"

source <(fzf --zsh)

# Set default editor
export EDITOR="nvim"
export SUDO_EDITOR="$EDITOR"

## ALIASES
# fzf para interactive nvim
alias inv='nvim $(fzf -m --preview="cat {}")'
# intentui - mi cli de confianza para react-aria y tailwind based design system
alias intentui='bunx @intentui/cli@latest'
alias intentui-beta='bunx @intentui/cli@beta'

# nvm
export NVM_DIR="$HOME/.nvm"
source $(brew --prefix nvm)/nvm.sh
# export PATH="$(npm root -g):$PATH"
export EDITOR="nvim"

# Yazi setup 
function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
		builtin cd -- "$cwd"
	fi
	rm -f -- "$tmp"
}

# Zoxide
eval "$(zoxide init --cmd cd zsh)"

# Syntax Highlighting
zinit light zsh-users/zsh-syntax-highlighting
# Autocompletions
zinit light zsh-users/zsh-completions
# Autosuggestions
# zinit light zsh-users/zsh-autosuggestions
# Fzf tab for completions
zinit light Aloxaf/fzf-tab

# SNIPPETS
# Git snippets
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::archlinux
zinit snippet OMZP::aws
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found

autoload -U compinit && compinit # Automatically load automcompletions at startup of terminal

# oh-my-posh prompt
eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/zen.toml)"

# Keybindings
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# History
HISTFILE=~/.history
HISTSIZE=10000
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendHistory
setopt shareHistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups

# Styling options
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors '${(s.:.)LS_COLORS}'
zstyle ':completion:*' menu no

# Aliases
alias ls='ls --color'

# Created by `pipx` on 2025-01-29 18:18:12
export PATH="$PATH:/home/jairocaballero/.local/bin"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/opt/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/opt/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

# source /usr/share/nvm/init-nvm.sh

# pnpm
export PNPM_HOME="/Users/jairocaballero/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# bun completions
[ -s "/Users/jairocaballero/.bun/_bun" ] && source "/Users/jairocaballero/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
