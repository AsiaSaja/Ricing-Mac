#!/bin/bash
# Baterai: selalu tampil. Di bawah 20% labelnya diberi warna peringatan.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

PALETTE="$HOME/.config/sketchybar/palette.sh"
[ -f "$PALETTE" ] && source "$PALETTE"
: "${FG:=0xffe6edf7}"
: "${WARM:=0xffe4572e}"

INFO=$(pmset -g batt 2>/dev/null)
PCT=$(echo "$INFO" | grep -o '[0-9]\{1,3\}%' | head -1 | tr -d '%')
[ -z "$PCT" ] && exit 0

case "$INFO" in *"AC Power"*) CHG=1 ;; *) CHG=0 ;; esac

if [ "$CHG" -eq 1 ]; then
  L="${PCT}% +"
else
  L="${PCT}%"
fi

if [ "$PCT" -le 20 ] && [ "$CHG" -eq 0 ]; then C="$WARM"; else C="$FG"; fi

sketchybar --set battery drawing=on label="$L" label.color="$C"
