#!/bin/bash
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

ADDR=$(sed -n "${1}p" "$HOME/.cache/rice_bt_addr" 2>/dev/null)
[ -z "$ADDR" ] && exit 0

blueutil --connect "$ADDR" >/dev/null 2>&1
sleep 1
sketchybar --set bt popup.drawing=off
"$HOME/.config/sketchybar/plugins/bluetooth.sh"
