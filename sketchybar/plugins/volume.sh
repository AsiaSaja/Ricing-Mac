#!/bin/bash
V=$(osascript -e 'output volume of (get volume settings)' 2>/dev/null)
M=$(osascript -e 'output muted of (get volume settings)' 2>/dev/null)
if [ "$M" = "true" ]; then L="MUTE"
elif [ -n "$V" ]; then L="${V}%"
else L="--"; fi
sketchybar --set volume label="$L"
