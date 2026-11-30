#!/bin/bash
L=$(date '+%d %b %H:%M' | tr '[:lower:]' '[:upper:]')
sketchybar --set clock label="$L"
