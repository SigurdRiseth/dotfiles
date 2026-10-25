# Dotfiles

This repository contains my personal configuration files (dotfiles) for MacOS using GNU Stow.

Each top-level directory is a stow package that mirrors paths relative to `~`:

| Package  | Contents                                                          |
| -------- | ----------------------------------------------------------------- |
| `zsh`    | `.zshrc`, `.zprofile`                                             |
| `git`    | `.gitconfig`, `.config/git/ignore`, `.config/git/allowed_signers` |
| `ssh`    | `.ssh/config` (1Password SSH agent)                               |
| `claude` | `.claude/settings.json`                                           |
| `gh`     | `.config/gh/config.yml`                                           |
| `vscode` | VS Code `settings.json` and `keybindings.json`                    |
| `vim`    | `.vimrc`                                                          |

`Brewfile` lists Homebrew formulae, casks and VS Code extensions.

## Setup

### 1. Clone the repository

```bash
git clone git@github.com:SigurdRiseth/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
```

### 2. Install packages

```bash
brew bundle
```

### 3. Create symlinks

```bash
stow */
```

`.stowrc` sets `--target=~` and `--no-folding`, so stow links individual files
rather than whole directories (keeps runtime files from `~/.claude`, `~/.config`
etc. out of the repo).

If a target file already exists, `stow --adopt <package>` moves it into the repo
and links it; check `git diff` afterwards, since the live file overwrites the
repo version.

## Adding a new config

```bash
mkdir -p <pkg>/.config/<tool>
cp ~/.config/<tool>/<file> <pkg>/.config/<tool>/
stow --adopt <pkg>
```

## Updating the Brewfile

```bash
brew bundle dump --force --file=~/.dotfiles/Brewfile
```

## Machine-specific settings and secrets

These files are untracked and loaded if present:

- `~/.zshrc.local`: sourced at the end of `.zshrc` (API keys, tokens)
- `~/.gitconfig.local`: included by `.gitconfig` (e.g. a work email, or
  `[includeIf "gitdir:~/Projects/work/"]` blocks)

Never commit `gh/.config/gh/hosts.yml`, `~/.claude.json`, SSH keys or `known_hosts`.
