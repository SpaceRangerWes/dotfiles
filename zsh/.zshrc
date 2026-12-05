# ~/.zshrc — managed in ~/dotfiles (zsh package). Machine-specific or secret
# settings go in ~/.zshrc.local, which is sourced at the end and never committed.

# Keep PATH entries unique even if something prepends twice.
typeset -U path PATH

# --- Oh My Zsh -------------------------------------------------------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git)
source "$ZSH/oh-my-zsh.sh"

# --- PATH ------------------------------------------------------------------
path=(
  "$HOME/.local/bin"
  "$HOME/.opencode/bin"
  "$HOME/.antigravity-ide/antigravity-ide/bin"
  $path
)

# --- Tools -----------------------------------------------------------------
command -v pyenv  >/dev/null && eval "$(pyenv init -)"
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# Hide opencode's free models (some retain or train on prompts)
export OPENCODE_DISABLE_FREE_MODELS=1

# --- Aliases ---------------------------------------------------------------
alias claude="$HOME/.claude/local/claude"
alias dotfiles='cd ~/dotfiles'

# --- Local overrides (untracked: secrets, per-machine tweaks) ---------------
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
