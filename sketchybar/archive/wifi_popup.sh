#!/bin/bash
# Isi dropdown Wi-Fi, lalu buka/tutup popup.
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2; exit}')
[ -z "$IF" ] && IF=en0
CACHE="$HOME/.cache/rice_wifi_ssid"
mkdir -p "$HOME/.cache"
: > "$CACHE"

CUR=$(networksetup -getairportnetwork "$IF" 2>/dev/null | sed 's/^Current Wi-Fi Network: //')
[ -z "$CUR" ] && CUR="(tidak terhubung)"
sketchybar --set net.title label="WI-FI · $CUR"

i=0
while IFS= read -r raw; do
  i=$((i + 1))
  [ "$i" -gt 5 ] && break
  ssid=$(printf '%s' "$raw" | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
  [ -z "$ssid" ] && continue
  printf '%s\n' "$ssid" >> "$CACHE"
  sketchybar --set "net.$i" drawing=on label="$ssid" \
    click_script="$HOME/.config/sketchybar/plugins/wifi_connect.sh $i"
done < <(networksetup -listpreferredwirelessnetworks "$IF" 2>/dev/null | tail -n +2)

j=$((i + 1))
while [ "$j" -le 5 ]; do
  sketchybar --set "net.$j" drawing=off
  j=$((j + 1))
done

sketchybar --set wifi popup.drawing=toggle
