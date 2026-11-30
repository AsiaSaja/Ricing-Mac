#!/bin/bash
# Klik NET = nyalakan/matikan Wi-Fi seketika (tanpa membuka Settings).
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2; exit}')
[ -z "$IF" ] && IF=en0

STATE=$(ifconfig "$IF" 2>/dev/null | awk '/status:/{print $2; exit}')
if [ "$STATE" = "active" ]; then
  networksetup -setairportpower "$IF" off 2>/dev/null
else
  networksetup -setairportpower "$IF" on 2>/dev/null
fi
sleep 1
"$HOME/.config/sketchybar/plugins/wifi.sh"
