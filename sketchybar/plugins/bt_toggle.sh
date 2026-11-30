#!/bin/bash
# Klik BT = nyalakan/matikan Bluetooth seketika.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

if [ "$(blueutil --power 2>/dev/null)" = "1" ]; then
  blueutil --power 0 2>/dev/null
else
  blueutil --power 1 2>/dev/null
fi
sleep 1
"$HOME/.config/sketchybar/plugins/bluetooth.sh"
