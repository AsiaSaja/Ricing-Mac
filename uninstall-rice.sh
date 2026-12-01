#!/usr/bin/env bash
# Kembalikan Mac ke tampilan biasa. Config TIDAK dihapus — dipindahkan ke
# ~/.rice-backup-<tanggal> supaya bisa dipasang lagi kapan saja.
# Jalankan:  ./uninstall-rice.sh
set -uo pipefail

STAMP="$(date +%Y%m%d-%H%M%S)"
BAK="$HOME/.rice-backup-$STAMP"
step() { printf '\n\033[1m== %s\033[0m\n' "$1"; }

step "1/6 menghentikan layanan"
brew services stop sketchybar   >/dev/null 2>&1 || true
brew services stop borders      >/dev/null 2>&1 || true
brew services stop dnscrypt-proxy >/dev/null 2>&1 || true
osascript -e 'quit app "AeroSpace"' >/dev/null 2>&1 || true
killall borders >/dev/null 2>&1 || true

step "2/6 memindahkan config ke $BAK"
mkdir -p "$BAK"
for d in sketchybar aerospace ghostty; do
  if [ -e "$HOME/.config/$d" ]; then
    mv "$HOME/.config/$d" "$BAK/$d"
    echo "  ~/.config/$d -> backup"
  fi
done
if [ -e "$HOME/.local/share/sketchybar_lua" ]; then
  mkdir -p "$BAK/.local/share"
  mv "$HOME/.local/share/sketchybar_lua" "$BAK/.local/share/sketchybar_lua"
  echo "  ~/.local/share/sketchybar_lua -> backup"
fi

step "3/6 mengembalikan Dock & menu bar"
defaults write com.apple.dock autohide -bool false
defaults delete com.apple.dock autohide-delay 2>/dev/null || true
defaults delete com.apple.dock autohide-time-modifier 2>/dev/null || true
defaults write com.apple.dock show-recents -bool true
defaults delete com.apple.dock tilesize 2>/dev/null || true
defaults write NSGlobalDomain _HIHideMenuBar -bool false

step "4/6 mengembalikan keyboard & tampilan"
defaults delete NSGlobalDomain KeyRepeat 2>/dev/null || true
defaults delete NSGlobalDomain InitialKeyRepeat 2>/dev/null || true
defaults delete NSGlobalDomain NSAutomaticWindowAnimationsEnabled 2>/dev/null || true
defaults write com.apple.universalaccess reduceTransparency -bool false
defaults delete -g AppleWindowTabbingMode 2>/dev/null || true

step "5/6 mengembalikan prompt zsh"
if [ -f "$HOME/.zshrc" ]; then
  sed -i '' '/# Potongan tambahan untuk ~\/.zshrc/,$d' "$HOME/.zshrc" 2>/dev/null || true
  sed -i '' 's/^ZSH_THEME=.*/ZSH_THEME="robbyrussell"/' "$HOME/.zshrc" 2>/dev/null || true
  echo "  prompt kembali ke robbyrussell"
fi

step "6/6 menerapkan ulang"
killall Dock 2>/dev/null || true
killall ControlCenter 2>/dev/null || true

cat <<EOF

Selesai. Mac kembali ke tampilan biasa.
Config rice disimpan di: $BAK
Untuk memasang lagi:  ./install-all.sh (dari folder kit)

Yang TIDAK dihapus (aman, tidak mengganggu):
  - paket Homebrew (aerospace, sketchybar, lua, borders, ghostty, dll)
  - font Nerd Font
  - file kit ini
EOF
