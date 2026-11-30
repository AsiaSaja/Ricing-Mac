#!/bin/bash
# Nama aplikasi -> ligature sketchybar-app-font.
# Sumber: meta table font v3.0.35 (helpers/app_icons.json). Tambahkan sendiri kalau perlu.

app_icon() {
  case "$1" in
    Firefox)            echo ":firefox:" ;;
    "Brave Browser")    echo ":brave_browser:" ;;
    Ghostty)            echo ":ghostty:" ;;
    Terminal)           echo ":terminal:" ;;
    iTerm2|iTerm)       echo ":iterm:" ;;
    Warp)               echo ":warp:" ;;
    Alacritty)          echo ":alacritty:" ;;
    Finder)             echo ":finder:" ;;
    Safari)             echo ":safari:" ;;
    TextEdit)           echo ":textedit:" ;;
    Code|"Code - Insiders") echo ":code:" ;;
    Cursor)             echo ":cursor:" ;;
    Discord)            echo ":discord:" ;;
    "System Settings")  echo ":gear:" ;;
    "DeepSeek Harness") echo ":deepseek:" ;;
    Spotify)            echo ":spotify:" ;;
    Preview)            echo ":preview:" ;;
    Notes)              echo ":notes:" ;;
    Calendar)           echo ":calendar:" ;;
    Mail)               echo ":mail:" ;;
    Messages)           echo ":messages:" ;;
    Photos)             echo ":photos:" ;;
    Music)              echo ":music:" ;;
    "Activity Monitor") echo ":activity_monitor:" ;;
    Docker)             echo ":docker:" ;;
    Notion)             echo ":notion:" ;;
    Slack)              echo ":slack:" ;;
    Zoom)               echo ":zoom:" ;;
    *)                  echo ":default:" ;;
  esac
}
