# ~/.bash_profile — minimal; zsh is the main shell. Managed in ~/dotfiles (bash package).
eval "$(/opt/homebrew/bin/brew shellenv)"
export PATH="$HOME/.local/bin:$PATH"
[ -f ~/.bash_profile.local ] && . ~/.bash_profile.local
