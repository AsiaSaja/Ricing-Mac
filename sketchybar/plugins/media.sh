#!/bin/bash
# Media: ikon saja di bar; judul & artis di popup.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
CACHE="/tmp/rice_media_last"

if ! command -v nowplaying-cli >/dev/null 2>&1; then
  echo "media.sh memerlukan nowplaying-cli." >&2
  exit 1
fi

MEDIA_INFO=$(nowplaying-cli get title artist playbackRate 2>/dev/null) || {
  echo "nowplaying-cli gagal membaca informasi media." >&2
  exit 1
}

{
  IFS= read -r TITLE || :
  IFS= read -r ARTIST || :
  IFS= read -r RATE || :
} <<< "$MEDIA_INFO"

LAST=""
if [ -r "$CACHE" ]; then IFS= read -r LAST < "$CACHE"; fi

if [ -z "$TITLE" ] || [ "$TITLE" = "null" ]; then
  if [ "$LAST" != "__no_media__" ]; then
    printf '%s\n' "__no_media__" > "$CACHE"
    sketchybar --set media drawing=off popup.drawing=off
  fi
  exit 0
fi

if [ -z "$ARTIST" ] || [ "$ARTIST" = "null" ]; then
  ARTIST="—"
fi

STATE="$TITLE|$ARTIST|$RATE"
if [ "$STATE" = "$LAST" ]; then exit 0; fi

TITLE_LABEL="$TITLE"
ARTIST_LABEL="$ARTIST"
[ "${#TITLE_LABEL}" -gt 38 ] && TITLE_LABEL="$(printf '%s' "$TITLE_LABEL" | cut -c1-35)…"
[ "${#ARTIST_LABEL}" -gt 22 ] && ARTIST_LABEL="$(printf '%s' "$ARTIST_LABEL" | cut -c1-19)…"

# Bash 3.2 needs UTF-8 bytes for these Nerd Font glyphs.
if [ "$RATE" = "0" ] || [ "$RATE" = "0.0" ] || [ "$RATE" = "0.000000" ]; then
  ICON=$(printf '\357\201\213'); LBL="Putar"
else
  ICON=$(printf '\357\201\214'); LBL="Jeda"
fi

printf '%s\n' "$STATE" > "$CACHE"
sketchybar --set media drawing=on label.drawing=off \
  --set media.title label="$TITLE_LABEL" \
  --set media.artist label="$ARTIST_LABEL" \
  --set media.play icon="$ICON" label="$LBL"
