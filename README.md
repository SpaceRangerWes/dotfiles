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
| `starship` | `~/.config/starship.toml` (prompt)                       |
| `bin`      | `~/.local/bin/dot` (maintenance command)                 |
| `Brewfile` | Homebrew formulae, casks, VS Code extensions             |

## New machine

```sh
git clone https://github.com/SpaceRangerWes/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

Then optionally apply macOS preferences (Finder, keyboard, Dock, screenshots):
`~/dotfiles/macos.sh`

## Day to day

| Command      | Does                                                                 |
|--------------|----------------------------------------------------------------------|
| `dot update` | pull repo, `brew bundle` + upgrade, update Oh My Zsh, relink, refresh Brewfile |
| `dot doctor` | check links, Brewfile, secret scanning, local files                  |
| `dot stow`   | (re)link all packages                                                |
| `dot edit`   | open this repo in your editor                                        |

- **Edit a config:** just edit it in place (it's a symlink), then commit here.
- **Track a new file:** move it into a package (new packages also go in
  `PACKAGES` in `bin/.local/bin/dot`), then `dot stow`.

## Shell cheatsheet

- `Ctrl-R` fuzzy history search, `Ctrl-T` fuzzy file picker, `Alt-C` fuzzy cd (fzf)
- `→` accepts the grey history suggestion
- `z <partial-dir>` jumps to a frequent directory (zoxide)
- `ls`/`ll`/`tree` use eza, `cat` uses bat; `command ls` / `command cat` for the originals
- Git: `git st`, `git lg`, `git undo`, `git amend`; diffs render through delta

## Secrets and personal info

This repo is public. Nothing secret or personal belongs in it. Put those in
untracked files instead:

- `~/.zshrc.local` — sourced at the end of `.zshrc` (tokens, API keys)
- `~/.gitconfig.local` — included by `.gitconfig` (name, email, signing key)
- `~/.bash_profile.local`

Guards: `.gitignore` blocks common secret files, a `gitleaks` pre-commit hook
(`hooks/pre-commit`, enabled by `install.sh`) rejects commits containing secrets,
and a GitHub Action re-scans every push.

## History

The `legacy-2016` branch holds the original fork of
[holman/dotfiles](https://github.com/holman/dotfiles).
