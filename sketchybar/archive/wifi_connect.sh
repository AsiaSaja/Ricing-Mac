#!/bin/bash
# Sambung ke SSID nomor $1 (dari cache yang ditulis wifi_popup.sh)
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2; exit}')
[ -z "$IF" ] && IF=en0

SSID=$(sed -n "${1}p" "$HOME/.cache/rice_wifi_ssid" 2>/dev/null)
[ -z "$SSID" ] && exit 0

sketchybar --set "net.$1" label="… $SSID"
networksetup -setairportnetwork "$IF" "$SSID" >/dev/null 2>&1
sleep 2
sketchybar --set wifi popup.drawing=off
"$HOME/.config/sketchybar/plugins/wifi.sh"
