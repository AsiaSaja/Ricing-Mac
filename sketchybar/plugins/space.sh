#!/bin/bash
# Workspace: angka + ikon aplikasi yang ada di dalamnya (maks 3).
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

PALETTE="$HOME/.config/sketchybar/palette.sh"
[ -f "$PALETTE" ] && source "$PALETTE"
: "${ACCENT:=0xff7fb2f0}"
: "${WS_FG:=0xff9fb3cc}"

source "$HOME/.config/sketchybar/helpers/app_icons.sh"

FOCUSED="${FOCUSED_WORKSPACE:-}"
if [ -z "$FOCUSED" ]; then
  FOCUSED=$(aerospace list-workspaces --focused) || {
    echo "Tidak bisa membaca workspace fokus dari AeroSpace." >&2
    exit 1
  }
fi
[ -z "$FOCUSED" ] && exit 0

DATA=$(aerospace list-windows --monitor all --format '%{workspace}|%{app-name}') || {
  echo "Tidak bisa membaca daftar jendela AeroSpace." >&2
  exit 1
}

declare -a I C
for sid in 1 2 3 4 5 6 7 8 9; do C[$sid]=0; I[$sid]=""; done

while IFS='|' read -r ws app; do
  [ -z "$ws" ] && continue
  case "$ws" in
    1|2|3|4|5|6|7|8|9) ;;
    *) continue ;;
  esac
  if [ "${C[$ws]}" -lt 3 ]; then
    I[$ws]="${I[$ws]}$(app_icon "$app") "
    C[$ws]=$(( C[$ws] + 1 ))
  fi
done <<< "$DATA"

set --
for sid in 1 2 3 4 5 6 7 8 9; do
  if [ "$sid" = "$FOCUSED" ]; then col="$ACCENT"; else col="$WS_FG"; fi
  set -- "$@" --set "space.$sid" \
    icon="$sid" \
    label="${I[$sid]}" \
    icon.color="$col" \
    label.color="$col" \
    background.drawing=off
done

sketchybar "$@"
