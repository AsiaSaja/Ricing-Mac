#!/bin/bash
# Susun otomatis jendela di workspace yang sedang fokus.
#   3 jendela -> 1 kiri + 2 kanan bertumpuk
#   4 jendela -> 2 kiri bertumpuk + 2 kanan bertumpuk
#   lainnya   -> ratakan saja
export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"

DATA=$(aerospace list-windows --workspace focused --format '%{window-id}|%{window-layout}') || {
  echo "Tidak bisa membaca jendela workspace aktif; layout tidak diubah." >&2
  exit 1
}

IDS=()
while IFS='|' read -r id layout; do
  [ -n "$id" ] || continue
  if [ "$layout" = "floating" ]; then
    echo "Workspace berisi jendela floating; susunan otomatis dilewati." >&2
    exit 0
  fi
  IDS+=("$id")
done <<< "$DATA"

N=${#IDS[@]}

if [ "$N" -lt 2 ]; then
  echo "Susunan otomatis perlu minimal dua jendela; layout tidak diubah." >&2
  exit 0
fi

# mulai dari susunan bersih
aerospace flatten-workspace-tree 2>/dev/null

case "$N" in
  3)
    # B digabung dengan C -> v_tiles(B,C) di kanan, A penuh di kiri
    aerospace join-with --window-id "${IDS[1]}" right 2>/dev/null
    ;;
  4)
    # A+B jadi kolom kiri, C+D jadi kolom kanan
    aerospace join-with --window-id "${IDS[0]}" right 2>/dev/null
    sleep 0.2
    aerospace join-with --window-id "${IDS[2]}" right 2>/dev/null
    ;;
esac

aerospace balance-sizes 2>/dev/null
