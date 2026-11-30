# Catatan Perubahan Sistem

Semua yang diubah pada macOS, supaya bisa diaudit atau dikembalikan satu per satu.
Dibuat 30 Nov 2026.

---

## 1. Setelan `defaults` (dapat dikembalikan)

| Perintah | Nilai awal | Cara kembali |
|---|---|---|
| `com.apple.dock autohide` | `false` | `defaults write com.apple.dock autohide -bool false` |
| `com.apple.dock autohide-delay` | tidak diset | `defaults delete com.apple.dock autohide-delay` |
| `com.apple.dock autohide-time-modifier` | tidak diset | `defaults delete com.apple.dock autohide-time-modifier` |
| `com.apple.dock show-recents` | `true` | `defaults write com.apple.dock show-recents -bool true` |
| `com.apple.dock tilesize` | bawaan | `defaults delete com.apple.dock tilesize` |
| `NSGlobalDomain _HIHideMenuBar` | `false` | `defaults write NSGlobalDomain _HIHideMenuBar -bool false` |
| `NSGlobalDomain KeyRepeat` | `6` | `defaults delete NSGlobalDomain KeyRepeat` |
| `NSGlobalDomain InitialKeyRepeat` | `25` | `defaults delete NSGlobalDomain InitialKeyRepeat` |
| `NSGlobalDomain NSAutomaticWindowAnimationsEnabled` | `true` | `defaults delete ...` |
| `com.apple.universalaccess reduceTransparency` | `false` | `defaults write ... -bool false` |

Setelah mengubah, jalankan `killall Dock` dan `killall ControlCenter`.

## 2. Berkas yang dipasang

| Tujuan | Isi |
|---|---|
| `~/.config/aerospace/` | `aerospace.toml`, `layout.sh` |
| `~/.config/sketchybar/` | `sketchybarrc`, `plugins/`, `helpers/`, `palette*.sh` |
| `~/.config/ghostty/` | `config`, `themes/dusk`, `themes/dusk-light` |
| `~/.oh-my-zsh/custom/themes/dusk.zsh-theme` | prompt |
| `~/.config/yazi/` | `package.toml`, `theme.toml` (flavor) |
| `~/Library/Fonts/` | JetBrainsMono NF, sketchybar-app-font |

Semua bisa dihapus tanpa merusak sistem.

## 3. Layanan yang berjalan

| Layanan | Perintah |
|---|---|
| `sketchybar` | `brew services start/stop sketchybar` |
| `borders` | dijalankan AeroSpace lewat `after-startup-command` |
| `AeroSpace` | aplikasi biasa, ada di menu bar |
| `dnscrypt-proxy` (opsional) | `sudo brew services start/stop dnscrypt-proxy` |

## 4. Paket yang ditambahkan

`aerospace`, `sketchybar`, `borders`, `ghostty`, `sketchybar-app-font`,
`jetbrains-mono-nerd-font`, `starship` (tidak dipakai), `fastfetch`,
`yazi`, `blueutil`, `nowplaying-cli`, `eza`, `bat`, `fd`, `rg`, `fzf`, `zoxide`.

Mencopot semuanya: `brew uninstall <nama>` — atau `brew bundle cleanup --file=Brewfile`
(hanya menghapus yang tercatat di Brewfile).

## 5. Kalau ingin segalanya kembali

```bash
cd ~/Documents/deepseek-harness/default-workspace/rice
./uninstall-rice.sh
```

Config dipindah ke `~/.rice-backup-<tanggal>`, tidak dihapus.

## 6. Batas yang sudah ditemukan (jangan diulang)

| Batas | Sebab |
|---|---|
| Popup SketchyBar tidak bisa dua baris (judul di atas, tombol berjajar di bawah) | Popup hanya satu sumbu: `horizontal=on` = semua sebaris, `off` = semua menumpuk |
| SSID Wi-Fi tidak bisa ditampilkan | macOS 26 meredact untuk proses non-GUI; yang ditampilkan IP |
| Tab native macOS tidak bekerja di Ghostty saat AeroSpace aktif | Window manager memindahkan jendela sebelum tab sempat menempel; pakai split |
| `printf '\uXXXX'` di skrip | bash bawaan macOS 3.2 tidak mengenal `\u`; pakai byte UTF-8 (`\357\201\213`) |
| Thumbnail artwork di popup media | MediaRemote tidak membawa `ArtworkData` saat memutar lewat Firefox |
