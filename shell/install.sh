#!/usr/bin/env bash
# Pasang prompt Dusk (starship) + potongan .zshrc
# Jalankan dari folder ini:  ./install.sh

set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)"
ZSHRC="$HOME/.zshrc"
STARSHIP_DIR="$HOME/.config"
MARKER="starship init zsh"

if ! command -v starship >/dev/null 2>&1; then
  echo "starship belum terpasang."
  echo "  brew install starship"
  exit 1
fi

mkdir -p "$STARSHIP_DIR"
if [ -f "$STARSHIP_DIR/starship.toml" ]; then
  cp "$STARSHIP_DIR/starship.toml" "$STARSHIP_DIR/starship.toml.bak.$(date +%Y%m%d-%H%M%S)"
  echo "starship.toml lama dicadangkan."
fi
cp "$SRC/starship.toml" "$STARSHIP_DIR/starship.toml"
echo "starship.toml terpasang."

if [ -f "$ZSHRC" ] && grep -q "$MARKER" "$ZSHRC"; then
  echo "~/.zshrc sudah memuat starship — blok tidak ditambahkan lagi."
else
  [ -f "$ZSHRC" ] && cp "$ZSHRC" "$ZSHRC.bak.$(date +%Y%m%d-%H%M%S)"
  {
    echo ""
    echo "# ===== rice Dusk (ditambahkan otomatis) ====="
    cat "$SRC/zsh-snippet.zsh"
  } >> "$ZSHRC"
  echo "Blok rice ditambahkan ke ~/.zshrc"
fi

echo ""
echo "Buka terminal baru, atau jalankan:  exec zsh"
echo "Cek prompt :  starship --version ; starship prompt"
echo "Coba dekor :  ff"
