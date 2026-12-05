# ~/.zshrc — managed in ~/dotfiles (zsh package). Machine-specific or secret
# settings go in ~/.zshrc.local, which is sourced near the end and never committed.

# Keep PATH entries unique even if something prepends twice.
typeset -U path PATH
: "${HOMEBREW_PREFIX:=/opt/homebrew}"

# --- Oh My Zsh (plugins/completions only; prompt is Starship) ---------------
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""
plugins=(git)
source "$ZSH/oh-my-zsh.sh"

# --- History -----------------------------------------------------------------
HISTSIZE=50000
SAVEHIST=50000
setopt hist_ignore_all_dups hist_reduce_blanks

# --- PATH --------------------------------------------------------------------
path=(
  "$HOME/.local/bin"
  "$HOME/.opencode/bin"
  "$HOME/.antigravity-ide/antigravity-ide/bin"
  $path
)

# --- Editor: VS Code locally, vim over SSH ----------------------------------
if [[ -n $SSH_CONNECTION ]] || ! command -v code >/dev/null; then
  export EDITOR=vim
else
  export EDITOR="code --wait"
fi
export VISUAL=$EDITOR

# --- Tools -------------------------------------------------------------------
command -v pyenv >/dev/null && eval "$(pyenv init -)"

# fzf: Ctrl-R fuzzy history, Ctrl-T file picker, Alt-C cd into dir
if command -v fzf >/dev/null; then
  export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git"'
  export FZF_CTRL_T_COMMAND=$FZF_DEFAULT_COMMAND
  export FZF_DEFAULT_OPTS='--height 40% --layout reverse --border'
  source <(fzf --zsh)
fi

# Grey ghost-text suggestions from history (→ or End to accept)
[[ -f $HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] &&
  source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"

# Hide opencode's free models (some retain or train on prompts)
export OPENCODE_DISABLE_FREE_MODELS=1

# --- Aliases -----------------------------------------------------------------
alias claude="$HOME/.claude/local/claude"
alias dotfiles='cd ~/dotfiles'

if command -v eza >/dev/null; then
  alias ls='eza --group-directories-first'
  alias ll='eza -la --git --group-directories-first'
  alias tree='eza --tree --git-ignore'
fi
command -v bat >/dev/null && alias cat='bat --paging=never'

# --- Prompt + navigation ----------------------------------------------------
command -v starship >/dev/null && eval "$(starship init zsh)"
command -v zoxide   >/dev/null && eval "$(zoxide init zsh)"

# --- Local overrides (untracked: secrets, per-machine tweaks) ---------------
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# Syntax highlighting must be sourced last.
[[ -f $HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] &&
  source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
