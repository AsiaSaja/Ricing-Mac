#!/usr/bin/env bash
# Pasang config SketchyBar ke ~/.config/sketchybar
# Jalankan dari folder ini:  ./install.sh

set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
DST="$HOME/.config/sketchybar"

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew belum terpasang atau tidak ada di PATH." >&2
  exit 1
fi

if ! command -v sketchybar >/dev/null 2>&1; then
  echo "SketchyBar belum terpasang."
  echo "  brew tap FelixKratz/formulae && brew install sketchybar"
  exit 1
fi

if ! command -v lua >/dev/null 2>&1; then
  echo "Lua belum terpasang. Jalankan: brew install lua" >&2
  exit 1
fi

LUA_VERSION="$(lua -e 'io.write(_VERSION)')"
if [ "$LUA_VERSION" != "Lua 5.5" ]; then
  echo "SbarLua saat ini menyertakan Lua 5.5; interpreter ditemukan: $LUA_VERSION." >&2
  echo "Pastikan Homebrew Lua 5.5 berada lebih awal di PATH." >&2
  exit 1
fi

for tool in git make clang; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "Tool '$tool' tidak ditemukan. Pasang Xcode Command Line Tools: xcode-select --install" >&2
    exit 1
  fi
done

if ! xcode-select -p >/dev/null 2>&1; then
  echo "Xcode Command Line Tools belum terpasang. Jalankan: xcode-select --install" >&2
  exit 1
fi

BUILD_DIR="$(mktemp -d "${TMPDIR:-/tmp}/sbarlua.XXXXXX")"
trap 'rm -rf "$BUILD_DIR"' EXIT

echo "Membangun SbarLua dari source resmi..."
git clone --depth 1 https://github.com/FelixKratz/SbarLua.git "$BUILD_DIR/SbarLua"
make -C "$BUILD_DIR/SbarLua" install

mkdir -p "$DST/plugins" "$DST/helpers" "$DST/items" "$DST/archive"
cp "$SRC/sketchybarrc" "$DST/sketchybarrc"
cp "$SRC"/*.lua "$DST/"
cp "$SRC"/plugins/*.sh "$DST/plugins/"
cp "$SRC"/helpers/app_icons.sh "$SRC"/helpers/app_icons.lua "$DST/helpers/"
cp "$SRC"/items/*.lua "$DST/items/"
cp "$SRC"/archive/* "$DST/archive/"
cp "$SRC"/palette-*.sh "$DST/"
if [ ! -f "$DST/palette.sh" ]; then
  cp "$SRC/palette-dark.sh" "$DST/palette.sh"
  echo "Palet legacy Dusk disiapkan untuk opsi rollback ke Bash."
fi

chmod +x "$DST/sketchybarrc" "$DST/plugins"/*.sh

echo "Config dan modul SbarLua terpasang."
echo "Config tersalin ke $DST"

if ! ls "$HOME/Library/Fonts" /Library/Fonts 2>/dev/null | grep -qi "JetBrainsMono.*Nerd"; then
  echo "PERINGATAN: font 'JetBrainsMono Nerd Font' belum ada."
  echo "  brew install --cask font-jetbrains-mono-nerd-font"
fi

SERVICE_LIST="$(brew services list)"
if printf '%s\n' "$SERVICE_LIST" | awk '$1 == "sketchybar" { found = 1 } END { exit !found }'; then
  brew services restart sketchybar
else
  brew services start sketchybar
fi

echo "SketchyBar dimuat. Untuk memuat ulang config nanti: sketchybar --reload"
