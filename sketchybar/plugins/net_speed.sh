#!/bin/bash
# Kecepatan jaringan: selisih byte counter en0 dibagi waktu.
IF=$(route -n get default 2>/dev/null | awk '/interface:/{print $2; exit}')
[ -z "$IF" ] && IF=en0
CACHE="/tmp/rice_net_speed"

COUNTERS=$(netstat -ibn 2>/dev/null | awk -v i="$IF" '$1==i && $3 ~ /^<Link/ {print $(NF-4), $(NF-1); exit}')
[ -z "$COUNTERS" ] && { sketchybar --set net label="--"; exit 0; }
set -- $COUNTERS
RX=$1; TX=$2
NOW=$(date +%s)

if [ -f "$CACHE" ]; then
  read -r PRX PTX PTS < "$CACHE" 2>/dev/null || { PRX=$RX; PTX=$TX; PTS=$((NOW-2)); }
else
  PRX=$RX; PTX=$TX; PTS=$((NOW-2))
fi
printf '%s %s %s\n' "$RX" "$TX" "$NOW" > "$CACHE"

DT=$((NOW-PTS)); [ "$DT" -le 0 ] && DT=1
DRX=$(( (RX-PRX)/DT )); DTX=$(( (TX-PTX)/DT ))
[ "$DRX" -lt 0 ] && DRX=0
[ "$DTX" -lt 0 ] && DTX=0

fmt() {
  awk -v b="$1" 'BEGIN{
    if (b >= 1048576) printf "%.1fM", b/1048576;
    else if (b >= 1024) printf "%.0fK", b/1024;
    else printf "%dB", b;
  }'
}

sketchybar --set net label="↓$(fmt "$DRX") ↑$(fmt "$DTX")"
