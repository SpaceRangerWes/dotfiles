#!/usr/bin/env bash
# macOS preferences. Run once per machine: ~/dotfiles/macos.sh
# Every setting is a plain `defaults write`; undo one with `defaults delete <domain> <key>`.
set -euo pipefail

osascript -e 'tell application "System Settings" to quit' 2>/dev/null || true

echo "Finder"
defaults write com.apple.finder AppleShowAllFiles -bool true             # show hidden files
defaults write NSGlobalDomain AppleShowAllExtensions -bool true          # show all file extensions
defaults write com.apple.finder ShowPathbar -bool true                   # path bar at bottom
defaults write com.apple.finder ShowStatusBar -bool true                 # item count / free space
defaults write com.apple.finder _FXSortFoldersFirst -bool true           # folders on top
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"      # search current folder
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"      # list view
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true  # no .DS_Store on network drives
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true      # ...or USB drives

echo "Keyboard"
defaults write NSGlobalDomain KeyRepeat -int 2                           # fast key repeat
defaults write NSGlobalDomain InitialKeyRepeat -int 15                   # short delay before repeat
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false       # hold key = repeat, not accent menu
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false  # no smart quotes
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false   # no smart dashes

echo "Screenshots"
mkdir -p "$HOME/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Screenshots"
defaults write com.apple.screencapture type -string "png"
defaults write com.apple.screencapture disable-shadow -bool true

echo "Dock"
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock show-recents -bool false

echo "Misc"
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true    # expanded save dialogs
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode2 -bool true
# TextEdit: plain text. TextEdit is sandboxed, so this needs a terminal with Full Disk Access.
defaults write com.apple.TextEdit RichText -int 0 2>/dev/null ||
  echo "  skipped TextEdit (grant your terminal Full Disk Access, or set it in TextEdit → Settings)"

for app in Finder Dock SystemUIServer; do killall "$app" >/dev/null 2>&1 || true; done
echo "Done. Keyboard changes take effect after logging out and back in."
