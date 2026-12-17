# Prompt
export PROMPT='%1~ %# '

# Use emacs keybindings even though EDITOR is nvim
bindkey -e

# History
HISTFILE="${ZDOTDIR:-$HOME}/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

setopt APPEND_HISTORY
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_VERIFY

# Aliases
alias venv="source .venv/bin/activate"
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias c="clear"
alias h="history"

# Shell options
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS

setopt INTERACTIVE_COMMENTS
setopt NO_BEEP

# Completion
autoload -Uz compinit 
zmodload zsh/complist
compinit

# Machine-specific settings and secrets (untracked)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
