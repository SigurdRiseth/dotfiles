# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# Rustup
export PATH="$(brew --prefix rustup)/bin:$PATH"

# Docker Desktop
export PATH="$PATH:/Users/sigurdriseth/.docker/bin"

export EDITOR=nvim
export VISUAL=nvim
