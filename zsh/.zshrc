# Prompt
export PROMPT='%1~ %# '

# Aliases
alias venv="source .venv/bin/activate"

# Completion
autoload -Uz compinit 
compinit

# Machine-specific settings and secrets (untracked)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
