#!/bin/bash
# Jumlah layar aktif (1 = internal saja, 2+ = ada proyektor/monitor).
N=$(system_profiler SPDisplaysDataType 2>/dev/null | grep -cE "^\s+Resolution:")
[ "${N:-0}" -lt 1 ] && N=1
sketchybar --set display label="$N"
