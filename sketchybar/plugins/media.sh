#!/bin/bash
# Media: ikon saja di bar; judul & artis di popup.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
CACHE="/tmp/rice_media_last"

if ! command -v nowplaying-cli >/dev/null 2>&1; then
  sketchybar --set media drawing=off; exit 0
fi

TITLE=$(nowplaying-cli get title 2>/dev/null | head -1)
ARTIST=$(nowplaying-cli get artist 2>/dev/null | head -1)
RATE=$(nowplaying-cli get playbackRate 2>/dev/null | head -1)

if [ -z "$TITLE" ] || [ "$TITLE" = "null" ]; then
  sketchybar --set media drawing=off popup.drawing=off; exit 0
fi

if [ -n "$ARTIST" ] && [ "$ARTIST" != "null" ]; then L="$ARTIST — $TITLE"; else L="$TITLE"; fi
[ ${#L} -gt 34 ] && L="$(printf '%s' "$L" | cut -c1-14)…"

# ikon play/pause sesuai status
# bash 3.2 tidak mengenal \u di printf -> pakai byte UTF-8 langsung
# U+F04B (play) = EF 81 8B | U+F04C (pause) = EF 81 8C
if [ "$RATE" = "0" ]; then
  ICON=$(printf '\357\201\213'); LBL="Putar"
else
  ICON=$(printf '\357\201\214'); LBL="Jeda"
fi

# pastikan item tampil, terlepas dari cache
sketchybar --set media drawing=on label.drawing=off
sketchybar --set media.title label="$L"

LAST=$(cat "$CACHE" 2>/dev/null)
if [ "$L|$ICON" != "$LAST" ]; then
  printf '%s' "$L|$ICON" > "$CACHE"
  sketchybar --set media.title label="$L"
  sketchybar --set media.play icon="$ICON" label="$LBL"
fi
