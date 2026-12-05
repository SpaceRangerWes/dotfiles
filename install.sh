#!/usr/bin/env bash
# Bootstrap a Mac from this repo. Safe to re-run.
#   git clone git@github.com:SpaceRangerWes/dotfiles.git ~/dotfiles && ~/dotfiles/install.sh
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
PACKAGES=(zsh bash git ssh gh vscode)

# 1. Homebrew + packages
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
brew bundle --file="$DOTFILES/Brewfile"

# 2. Oh My Zsh (keep our .zshrc)
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c \
    "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# 3. Symlink configs. --no-folding links individual files, never whole
#    directories, so apps can't write secrets (e.g. gh's hosts.yml) into the repo.
mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"
cd "$DOTFILES"
stow --target="$HOME" --no-folding --restow "${PACKAGES[@]}"

# 4. Secret scanning on every commit to this repo
git -C "$DOTFILES" config core.hooksPath hooks

# 5. Git identity lives outside the repo
if ! git config --file "$HOME/.gitconfig.local" user.email >/dev/null 2>&1; then
  echo "Note: set your identity in ~/.gitconfig.local:"
  echo "  git config --file ~/.gitconfig.local user.name  'Your Name'"
  echo "  git config --file ~/.gitconfig.local user.email 'you@example.com'"
fi

echo "Done. Put secrets/per-machine settings in ~/.zshrc.local and ~/.gitconfig.local."
