#!/bin/bash
# Suhu Jakarta, cache 15 menit supaya tidak memanggil API terus.
CACHE="/tmp/rice_weather.txt"
if [ -f "$CACHE" ] && [ $(( $(date +%s) - $(stat -f %m "$CACHE") )) -lt 900 ]; then
  T=$(cat "$CACHE")
else
  T=$(curl -sS --max-time 8 "https://wttr.in/Jakarta?format=%t" 2>/dev/null | tr -d '\n')
  case "$T" in ""|"Unknown"*) T="" ;; esac
  [ -n "$T" ] && printf '%s' "$T" > "$CACHE"
fi
if [ -z "$T" ]; then sketchybar --set weather drawing=off; else
  sketchybar --set weather drawing=on label="$T"
fi
