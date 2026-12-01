# ============================================================
#  Brewfile — starter kit "rice" macOS (Apple Silicon)
#  Pasang:  brew bundle --file=~/dotfiles/rice/Brewfile
#  Simpan ulang: brew bundle dump --force --file=~/dotfiles/rice/Brewfile
# ============================================================

# --- inti: tiling & status bar ---------------------------------
tap "FelixKratz/formulae"          # SketchyBar + JankyBorders
tap "nikitabobko/tap"              # AeroSpace (resmi, sesuai docs)
brew "sketchybar"
brew "lua"                          # Lua 5.5 interpreter untuk sketchybarrc
brew "borders"                     # JankyBorders; kalau tidak ketemu: brew search borders
cask "nikitabobko/tap/aerospace"   # tiling i3-like, TANPA mematikan SIP
# SbarLua dibangun dari source oleh sketchybar/install.sh (make install).

# --- terminal & prompt -----------------------------------------
cask "ghostty"                     # native, cepat, config di ~/.config/ghostty/config
brew "starship"                    # prompt cross-shell
brew "fastfetch"                   # pengganti neofetch
brew "cava"                        # visualizer di terminal (dekorasi murni)

# --- font ------------------------------------------------------
cask "font-jetbrains-mono-nerd-font"
# alternatif: cask "font-iosevka-nerd-font"

# --- keyboard & utilitas GUI -----------------------------------
cask "karabiner-elements"          # remap Caps Lock -> Ctrl/Esc
cask "maccy"                       # clipboard history (menu bar)
cask "stats"                       # monitor di menu bar
# cask "rectangle"                 # alternatif tiling versi GUI kalau tidak mau AeroSpace

# --- pengelola dotfiles & warna --------------------------------
brew "chezmoi"                     # dotfiles sebagai kode
brew "imagemagick"                 # dipakai ekstrak palet dari wallpaper

# --- opsional: rice penuh (butuh SIP partial disable) ---------
# tap "koekeishiya/formulae"
# brew "yabai"
# brew "skhd"
# brew "sketchybar"   # sudah di atas

# --- opsional: proprietary (bukan open source) ------------------
# cask "raycast"                   # launcher; pengganti rofi terbaik di macOS
