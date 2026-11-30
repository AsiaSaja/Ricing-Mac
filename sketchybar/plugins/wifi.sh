#!/bin/bash
# Alamat IP Wi-Fi. SSID tidak tersedia (diredact macOS 26).
IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2; exit}')
[ -z "$IF" ] && IF=en0

IP=$(ipconfig getifaddr "$IF" 2>/dev/null)
if [ -z "$IP" ]; then
  STATE=$(ifconfig "$IF" 2>/dev/null | awk '/status:/{print $2; exit}')
  [ "$STATE" = "active" ] && IP="no-ip" || IP="OFF"
fi
sketchybar --set wifi label="$IP"
