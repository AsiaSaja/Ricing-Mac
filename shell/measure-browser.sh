#!/bin/bash
# Ukur total RAM satu browser (jumlah RSS semua proses yang cocok).
# Pakai:  ./measure-browser.sh zen
#         ./measure-browser.sh firefox
#         ./measure-browser.sh "zen browser"
PATTERN="${1:?sebutkan nama proses, misal: zen atau firefox}"

OUT=$(ps -axo rss,comm 2>/dev/null)
[ -z "$OUT" ] && { echo "ps tidak bisa dijalankan di shell ini"; exit 1; }

echo "$OUT" | awk -v p="$PATTERN" '
  NR == 1 { next }                       # lewati header
  tolower($0) ~ tolower(p) { s += $1; n++ }
  END {
    if (n == 0) { printf "%-10s tidak ada proses yang cocok\n", p; exit }
    printf "%-10s %2d proses   %6.0f MB total\n", p, n, s/1024
  }'
