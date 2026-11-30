#!/usr/bin/env bash
# Pasang config SketchyBar ke ~/.config/sketchybar
# Jalankan dari folder ini:  ./install.sh

set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
DST="$HOME/.config/sketchybar"

if ! command -v sketchybar >/dev/null 2>&1; then
  echo "SketchyBar belum terpasang."
  echo "  brew tap FelixKratz/formulae && brew install sketchybar"
  exit 1
fi

mkdir -p "$DST/plugins"
cp "$SRC/sketchybarrc" "$DST/sketchybarrc"
cp "$SRC"/plugins/*.sh "$DST/plugins/"
mkdir -p "$DST/helpers"
cp "$SRC"/helpers/app_icons.sh "$DST/helpers/"
cp "$SRC"/palette-light.sh "$SRC"/palette-dark.sh "$DST"/ 2>/dev/null || true
if [ ! -f "$DST/palette.sh" ]; then
  cp "$SRC/palette-light.sh" "$DST/palette.sh"
  echo "Palet awal: kaca terang (tukar dengan palette-dark.sh kalau ingin gelap)."
fi

chmod +x "$DST/sketchybarrc" "$DST/plugins"/*.sh

echo "Config tersalin ke $DST"

if ! ls "$HOME/Library/Fonts" /Library/Fonts 2>/dev/null | grep -qi "JetBrainsMono.*Nerd"; then
  echo "PERINGATAN: font 'JetBrainsMono Nerd Font' belum ada."
  echo "  brew install --cask font-jetbrains-mono-nerd-font"
fi

if brew services list 2>/dev/null | grep -q "^sketchybar"; then
  brew services restart sketchybar >/dev/null 2>&1 || true
else
  brew services start sketchybar >/dev/null 2>&1 || true
fi

sleep 1
echo "SketchyBar dijalankan. Untuk memuat ulang config nanti:  sketchybar --reload"
