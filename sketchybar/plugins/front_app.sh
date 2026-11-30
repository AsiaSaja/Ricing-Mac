#!/bin/bash
# Nama aplikasi yang sedang fokus. Dipicu event front_app_switched, bukan polling.
[ -z "$INFO" ] && exit 0
sketchybar --set front_app label="$INFO"
