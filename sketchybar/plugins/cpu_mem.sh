#!/bin/bash
CORES=$(sysctl -n hw.ncpu 2>/dev/null); [ -z "$CORES" ] && CORES=8
CPU=$(ps -A -o %cpu= 2>/dev/null | awk -v c="$CORES" '{s+=$1} END {printf "%d", (c>0 ? s/c : 0)}')
FREE=$(memory_pressure 2>/dev/null | awk -F': ' '/free percentage/{gsub(/[^0-9]/,"",$2); print int($2)}')
[ -z "$FREE" ] && FREE=0
MEM=$((100 - FREE))
sketchybar --set cpu label="${CPU}%  ${MEM}%"
