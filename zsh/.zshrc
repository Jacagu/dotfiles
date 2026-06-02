zmodload zsh/zprof

# ================================
# PATH (ordenado y sin duplicados)
# ================================

export PATH="$HOME/.local/bin:$HOME/.bun/bin:$HOME/Library/pnpm:$PATH"

# ================================
# Zinit (Plugin Manager)
# ================================

ZINIT_HOME="${XDG_DATA_HOME:-$HOME/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME/.git" ]; then
  mkdir -p "$(dirname "$ZINIT_HOME")"
  git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

source "$ZINIT_HOME/zinit.zsh"

# ================================
# Core Tools
# ================================

source <(fzf --zsh)
eval "$(zoxide init --cmd cd zsh)"

# ================================
# Editor
# ================================

export EDITOR="nvim"
export SUDO_EDITOR="$EDITOR"

# ================================
# NVM
# ================================

export NVM_DIR="$HOME/.nvm"
[ -s "$(brew --prefix nvm)/nvm.sh" ] && source "$(brew --prefix nvm)/nvm.sh"

# ================================
# Bun
# ================================

export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# ================================
# PNPM
# ================================

export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# ================================
# Conda (managed by conda init)
# ================================

# __conda_setup="$('/opt/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
# if [ $? -eq 0 ]; then
#   eval "$__conda_setup"
# elif [ -f "/opt/anaconda3/etc/profile.d/conda.sh" ]; then
#   . "/opt/anaconda3/etc/profile.d/conda.sh"
# else
#   export PATH="/opt/anaconda3/bin:$PATH"
# fi
# unset __conda_setup

# ================================
# GHCup
# ================================

[ -f "$HOME/.ghcup/env" ] && . "$HOME/.ghcup/env"

# ================================
# Zinit Plugins
# ================================

zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light Aloxaf/fzf-tab

# OMZ Snippets
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::aws
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx
zinit snippet OMZP::command-not-found

autoload -Uz compinit
compinit -C

# ================================
# Prompt
# ================================

eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/zen.toml)"

# ================================
# History
# ================================

HISTFILE=~/.history
HISTSIZE=10000
SAVEHIST=$HISTSIZE

setopt appendHistory
setopt shareHistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups

# ================================
# Completion Styling
# ================================

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' menu no

# ================================
# Aliases
# ================================

alias ls='eza -al --icons=always'
# alias lstr='eza -a --oneline -ls=time --no-user --no-permissions --no-filesize --icons=always'
alias tree='eza -a --oneline --tree --no-user --no-permissions --no-filesize --icons=always'
alias inv='nvim $(fzf -m --preview="cat {}")'
alias intentui='bunx @intentui/cli@latest'
alias intentui-beta='bunx @intentui/cli@beta'
# alias jj='jj log -n 10'

# ================================
# Yazi helper
# ================================

function y() {
  local tmp="$(mktemp -t yazi-cwd.XXXXXX)" cwd
  yazi "$@" --cwd-file="$tmp"
  if cwd="$(cat "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    cd "$cwd"
  fi
  rm -f "$tmp"
}

# ================================
# Carapace
# ================================

export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'
source <(carapace _carapace)

# ================================
# Node global resolution (optional)
# ================================

export NODE_PATH=$(npm root -g)

# bun completions
[ -s "/Users/jairocaballero/.bun/_bun" ] && source "/Users/jairocaballero/.bun/_bun"

zprof
export PATH="$HOME/Library/Python/3.13/bin:$PATH"
export PATH="$HOME/Library/Python/3.13/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
