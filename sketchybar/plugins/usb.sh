#!/bin/bash
# Perkiraan jumlah perangkat USB yang terpasang (di luar controller internal).
N=$(ioreg -p IOUSB -w0 2>/dev/null | grep -E "\+-o" | grep -vcE "Root|USBXHCI")
sketchybar --set usb label="${N:-0}"
