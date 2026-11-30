#!/usr/bin/env bash
# Pasang config Ghostty + tema Dusk
# Jalankan dari folder ini:  ./install.sh

set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
DST="$HOME/.config/ghostty"

if ! command -v ghostty >/dev/null 2>&1 && [ ! -d "/Applications/Ghostty.app" ]; then
  echo "Ghostty belum terpasang."
  echo "  brew install --cask ghostty"
  exit 1
fi

mkdir -p "$DST/themes"

# cadangkan config lama kalau ada
if [ -f "$DST/config" ]; then
  cp "$DST/config" "$DST/config.bak.$(date +%Y%m%d-%H%M%S)"
  echo "Config lama dicadangkan."
fi

cp "$SRC/config" "$DST/config"
cp "$SRC/themes/dusk" "$DST/themes/dusk"

echo "Terpasang ke $DST"
echo "Buka Ghostty, lalu cek dengan:  ghostty +show-config | grep -E 'theme|font-size'"
