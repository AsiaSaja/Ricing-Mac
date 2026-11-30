#!/bin/bash
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
if command -v blueutil >/dev/null 2>&1; then
  [ "$(blueutil --power 2>/dev/null)" = "1" ] && sketchybar --set bt label="ON" || sketchybar --set bt label="OFF"
else
  sketchybar --set bt label="?"
fi
