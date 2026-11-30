#!/bin/bash
# Klik ikon media: tampilkan/sembunyikan kotak judul DAN kotak tombol sekaligus.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
"$HOME/.config/sketchybar/plugins/media.sh"
sketchybar --set media popup.drawing=toggle
sketchybar --set media.anchor popup.drawing=toggle
