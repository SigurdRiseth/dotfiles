alias venv="source .venv/bin/activate"

export PROMPT='%1~ %# '

autoload -Uz compinit && compinit

# Machine-specific settings and secrets (untracked)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
