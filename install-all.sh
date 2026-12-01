#!/usr/bin/env bash
# Pasang seluruh rice dari nol (atau pasang ulang setelah macOS di-reset).
# Jalankan:  ./install-all.sh
set -euo pipefail

RICE="$(cd "$(dirname "$0")" && pwd)"
step() { printf '\n\033[1m== %s\033[0m\n' "$1"; }

command -v brew >/dev/null 2>&1 || { echo "Homebrew belum ada. Pasang dulu: https://brew.sh"; exit 1; }

step "1/7 paket (termasuk Lua)"
brew bundle --file="$RICE/Brewfile"

step "2/7 AeroSpace"
mkdir -p "$HOME/.config/aerospace"
cp "$RICE/aerospace.toml" "$HOME/.config/aerospace/aerospace.toml"
cp "$RICE/aerospace/layout.sh" "$HOME/.config/aerospace/layout.sh"
chmod +x "$HOME/.config/aerospace/layout.sh"

step "3/7 SketchyBar + build SbarLua"
( cd "$RICE/sketchybar" && ./install.sh )

step "4/7 Ghostty"
( cd "$RICE/ghostty" && ./install.sh )

step "5/7 Prompt Oh My Zsh"
mkdir -p "$HOME/.oh-my-zsh/custom/themes"
cp "$RICE/shell/dusk.zsh-theme" "$HOME/.oh-my-zsh/custom/themes/dusk.zsh-theme"
if ! grep -q 'ZSH_THEME="dusk"' "$HOME/.zshrc" 2>/dev/null; then
  sed -i '' 's/^ZSH_THEME=.*/ZSH_THEME="dusk"/' "$HOME/.zshrc" 2>/dev/null || true
fi

step "6/7 setelan macOS"
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.15
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock tilesize -int 40
defaults write NSGlobalDomain _HIHideMenuBar -bool true
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain NSAutomaticWindowAnimationsEnabled -bool false
if ! defaults write com.apple.universalaccess reduceTransparency -bool true; then
  echo "Peringatan: macOS menolak setelan Reduce Transparency." >&2
  echo "  Atur manual di System Settings > Accessibility > Display." >&2
fi

step "7/7 menyalakan layanan"
brew services restart sketchybar
killall Dock 2>/dev/null || true
killall ControlCenter 2>/dev/null || true
open -a AeroSpace 2>/dev/null || true

cat <<'EOF'

Selesai. Yang perlu dilakukan manual:
  1. Buka AeroSpace → nyalakan "Start at login"
  2. Buka System Settings → Privacy & Security → Accessibility → centang AeroSpace
  3. Buka Ghostty sekali, lalu exec zsh
Pastikan font JetBrainsMono Nerd Font & sketchybar-app-font terpasang.
EOF
