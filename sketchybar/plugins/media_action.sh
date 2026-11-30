#!/bin/bash
# Aksi tombol media. Argumen: prev | play | next
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
case "${1:-play}" in
  prev) nowplaying-cli previous 2>/dev/null ;;
  next) nowplaying-cli next 2>/dev/null ;;
  *)    nowplaying-cli togglePlayPause 2>/dev/null ;;
esac
sleep 0.5
"$HOME/.config/sketchybar/plugins/media.sh"
