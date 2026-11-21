# Prompt
export PROMPT='%1~ %# '

# Use emacs keybindings even though EDITOR is nvim
bindkey -e

# Aliases
alias venv="source .venv/bin/activate"
alias ..="cd .."
alias ...="cd ../.."

# Completion
autoload -Uz compinit 
compinit

# Machine-specific settings and secrets (untracked)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
