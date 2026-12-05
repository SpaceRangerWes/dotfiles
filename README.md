# dotfiles

macOS dotfiles managed with [GNU Stow](https://www.gnu.org/software/stow/). Each
top-level folder is a "package" whose contents mirror `$HOME`; stow symlinks them
into place, so editing `~/.zshrc` edits the file in this repo.

| Package    | Links                                                   |
|------------|---------------------------------------------------------|
| `zsh`      | `~/.zshrc`, `~/.zprofile`                                |
| `bash`     | `~/.bash_profile`                                        |
| `git`      | `~/.gitconfig`, `~/.config/git/ignore`                   |
| `ssh`      | `~/.ssh/config` (never keys)                             |
| `gh`       | `~/.config/gh/config.yml` (never `hosts.yml`)            |
| `vscode`   | `~/Library/Application Support/Code/User/settings.json`  |
| `Brewfile` | Homebrew formulae, casks, VS Code extensions             |

## New machine

```sh
git clone https://github.com/SpaceRangerWes/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

## Day to day

- **Edit a config:** just edit it in place (it's a symlink), then commit here.
- **Track a new file:** move it into the right package, then re-stow:
  `mv ~/.foorc ~/dotfiles/foo/ && cd ~/dotfiles && stow --no-folding -t ~ foo`
- **Update Brewfile:** `brew bundle dump --file=~/dotfiles/Brewfile --force`

## Secrets and personal info

This repo is public. Nothing secret or personal belongs in it. Put those in
untracked files instead:

- `~/.zshrc.local` — sourced at the end of `.zshrc` (tokens, API keys)
- `~/.gitconfig.local` — included by `.gitconfig` (name, email, signing key)
- `~/.bash_profile.local`

Guards: `.gitignore` blocks common secret files, and a `gitleaks` pre-commit hook
(`hooks/pre-commit`, enabled by `install.sh`) rejects commits containing secrets.

## History

The `legacy-2016` branch holds the original fork of
[holman/dotfiles](https://github.com/holman/dotfiles).
