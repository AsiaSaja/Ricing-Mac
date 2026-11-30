#!/bin/bash
# Berapa RAM yang dipakai "rice" (AeroSpace, SketchyBar, borders, Ghostty).
ps -axo rss,comm 2>/dev/null | awk '
  NR == 1 { next }
  /AeroSpace/       { a += $1; na++ }
  /sketchybar/      { s += $1; ns++ }
  /borders/         { b += $1; nb++ }
  /Ghostty/         { g += $1; ng++ }
  END {
    t = a + s + b + g; n = na + ns + nb + ng
    printf "AeroSpace   %2d proses  %6.0f MB\n", na, a/1024
    printf "SketchyBar  %2d proses  %6.0f MB\n", ns, s/1024
    printf "borders     %2d proses  %6.0f MB\n", nb, b/1024
    printf "Ghostty     %2d proses  %6.0f MB\n", ng, g/1024
    printf "--------------------------------\n"
    printf "TOTAL       %2d proses  %6.0f MB\n", n, t/1024
  }'
