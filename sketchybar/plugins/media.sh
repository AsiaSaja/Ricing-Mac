#!/bin/bash
# Media player, update cepat + hanya kirim ke sketchybar kalau berubah.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

CACHE="/tmp/rice_media_last"

if ! command -v nowplaying-cli >/dev/null 2>&1; then
  sketchybar --set media drawing=off; exit 0
fi

TITLE=$(nowplaying-cli get title 2>/dev/null | head -1)
ARTIST=$(nowplaying-cli get artist 2>/dev/null | head -1)

if [ -z "$TITLE" ] || [ "$TITLE" = "null" ]; then
  L=""
else
  if [ -n "$ARTIST" ] && [ "$ARTIST" != "null" ]; then
    L="$ARTIST — $TITLE"
  else
    L="$TITLE"
  fi
  [ ${#L} -gt 32 ] && L="$(printf '%s' "$L" | cut -c1-31)…"
fi

# tidak berubah -> jangan sentuh bar (hilangkan kedip & hemat proses)
LAST=$(cat "$CACHE" 2>/dev/null)
[ "$L" = "$LAST" ] && exit 0
printf '%s' "$L" > "$CACHE"

if [ -z "$L" ]; then
  sketchybar --set media drawing=off
else
  sketchybar --set media drawing=on label="$L"
fi
