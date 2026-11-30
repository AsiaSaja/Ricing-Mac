#!/bin/bash
# Klik item media = play / pause
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
command -v nowplaying-cli >/dev/null 2>&1 && nowplaying-cli togglePlayPause 2>/dev/null
sleep 0.4
"$HOME/.config/sketchybar/plugins/media.sh"
