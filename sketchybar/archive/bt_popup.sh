#!/bin/bash
# Isi dropdown Bluetooth dari perangkat yang sudah dipasangkan.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
CACHE="$HOME/.cache/rice_bt_addr"
mkdir -p "$HOME/.cache"
: > "$CACHE"

sketchybar --set bt.title label="BLUETOOTH"

i=0
while IFS= read -r line; do
  i=$((i + 1))
  [ "$i" -gt 5 ] && break
  addr=$(printf '%s' "$line" | cut -d, -f1 | tr -d ' ')
  name=$(printf '%s' "$line" | cut -d, -f2 | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
  mark=""
  case "$line" in *connected*) mark="• " ;; esac
  printf '%s\n' "$addr" >> "$CACHE"
  sketchybar --set "bt.$i" drawing=on label="${mark}${name}" \
    click_script="$HOME/.config/sketchybar/plugins/bt_connect.sh $i"
done < <(blueutil --paired 2>/dev/null)

j=$((i + 1))
while [ "$j" -le 5 ]; do
  sketchybar --set "bt.$j" drawing=off
  j=$((j + 1))
done

sketchybar --set bt popup.drawing=toggle
