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

Jika macOS menolak perubahan `reduceTransparency`, atur lewat **System Settings
→ Accessibility → Display → Reduce transparency**. Pengaturan visual ini
opsional; kegagalannya tidak menghentikan tahap instalasi lainnya.

Setelah mengubah, jalankan `killall Dock` dan `killall ControlCenter`.

## 2. Berkas yang dipasang

| Tujuan | Isi |
|---|---|
| `~/.config/aerospace/` | `aerospace.toml`, `layout.sh` |
| `~/.config/sketchybar/` | `sketchybarrc`, modul Lua, `items/`, `plugins/`, `helpers/`, `archive/`, `palette*.sh` |
| `~/.local/share/sketchybar_lua/` | modul SbarLua hasil build source |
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

`aerospace`, `sketchybar`, `lua`, `borders`, `ghostty`, `sketchybar-app-font`,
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

## 7. Fase 1 — AeroSpace lebih fleksibel

- `alt-1..9` tetap berpindah workspace; `alt-shift-1..9` sekarang memindahkan
  jendela ke workspace terkait.
- Workspace 3 dimulai dengan `v_accordion`; workspace lainnya memakai `tiles`.
  AeroSpace tidak menyediakan floating sebagai layout root/workspace: floating
  adalah mode per jendela. Dialog yang dikenali AeroSpace tetap mengikuti
  heuristik floating bawaan.
- Finder, System Settings, Calculator, dan Activity Monitor diatur floating.
  Firefox diarahkan ke workspace 2; Ghostty/VS Code ke 1; Preview ke 3.
  Periksa bundle ID lokal dengan `aerospace list-apps` bila rule tidak cocok.
- `alt-space` membuka mode layout; `esc` keluar. `layout.sh` menolak workspace
  yang memuat jendela floating, serta tidak mengubah workspace dengan kurang
  dari dua jendela.
- Perubahan ini hanya mengubah berkas di repo sampai config disalin dan dimuat
  ulang. Rollback repo sebelum commit (pastikan tidak ada edit pribadi yang
  ingin dipertahankan):

  ```bash
  git restore --source=HEAD -- aerospace.toml aerospace/layout.sh CHEATSHEET.md CHANGELOG-rice.md
  ```

  Jika config sudah dipasang, pulihkan salinan
  `~/.config/aerospace/aerospace.toml` sebelumnya, lalu jalankan
  `aerospace reload-config`.

## 8. Fase 2 — event workspace dan media

- Perpindahan workspace AeroSpace sekarang memicu event SketchyBar
  `aerospace_workspace_change`; ikon workspace juga diperbarui pada
  `space_windows_change`. Polling tersembunyi setiap 2 detik dihapus.
- Media memakai event SketchyBar `media_change`, notifikasi Music/Spotify yang
  sudah ada, dan polling cadangan setiap 15 detik. `media_change` deprecated
  pada macOS 26 menurut dokumentasi SketchyBar, jadi polling tetap diperlukan
  untuk Firefox dan media yang tidak mengirim notifikasi.
- `media.sh` mengambil title, artist, dan playback rate dalam satu pemanggilan
  `nowplaying-cli get`; item tidak dikirim ulang ke SketchyBar jika metadata dan
  status playback tidak berubah. Popup menampilkan title, artist, serta tombol
  sebelumnya/putar-jeda/berikutnya dalam satu baris item berlebar tetap.
- Rollback seluruh perubahan Fase 1+2 di repo sebelum commit:

  ```bash
  git restore --source=HEAD -- aerospace.toml sketchybar/sketchybarrc sketchybar/plugins/space.sh sketchybar/plugins/media.sh CHEATSHEET.md CHANGELOG-rice.md
  ```

  Pastikan tidak ada edit pribadi yang ingin dipertahankan. Jika config sudah
  dipasang, pulihkan salinan sebelumnya di `~/.config/aerospace/` dan
  `~/.config/sketchybar/`; muat ulang aplikasi hanya setelah menyetujui
  penerapan.

## 9. Fase 3 — konfigurasi item SketchyBar dengan SbarLua

- Entry point `sketchybar/sketchybarrc` sekarang Lua dan memuat `init.lua`;
  konfigurasi Bash dari akhir Fase 2 dipindahkan ke
  `sketchybar/archive/sketchybarrc-bash-before-sbarlua`. Plugin Bash lama tetap
  ada supaya konfigurasi arsip dapat dipulihkan.
- Struktur Lua memiliki `bar.lua`, `default.lua`, `colors.lua`, `settings.lua`,
  helper ikon app, dan satu modul per item. Warna Dusk didefinisikan ulang
  langsung di Lua dengan nilai yang sama seperti `palette-dark.sh`, sehingga
  startup tidak perlu menjalankan shell untuk membaca palet.
- Item memakai callback event bila tersedia; pemanggilan proses eksternal
  dilakukan asinkron melalui `sbar.exec`. Cuaca dan kueri perangkat keras
  berjalan di latar belakang dengan frekuensi cadangan rendah. Animasi singkat
  hanya digunakan untuk perpindahan workspace dan popup media.
- README dan installer sengaja menunggu Fase 4; jangan gunakan `install.sh`
  lama untuk memasang struktur Lua ini sebelum diperbarui.
- Rollback: salin `sketchybar/archive/sketchybarrc-bash-before-sbarlua` kembali
  sebagai `sketchybar/sketchybarrc`; plugin Bash terkait tidak dihapus.

## 10. Fase 4 — installer dan dokumentasi SbarLua

- `Brewfile` menambahkan Lua dari Homebrew. `sketchybar/install.sh` memeriksa
  SketchyBar, Lua, Git, Make, Clang, dan Xcode Command Line Tools sebelum
  membangun SbarLua.
- Installer mengikuti instruksi resmi SbarLua: clone source, `make install`,
  dan pasang modul ke `~/.local/share/sketchybar_lua/`. Build dilakukan di
  direktori sementara yang dibersihkan setelah proses selesai; seluruh modul
  konfigurasi Lua, plugin Bash, palette, dan konfigurasi Bash arsip disalin ke
  `~/.config/sketchybar/`.
- `uninstall-rice.sh` memindahkan modul SbarLua ke folder backup. Paket Homebrew
  Lua tetap terpasang sesuai kebijakan uninstall yang tidak mencopot paket.
- README menjelaskan struktur, prasyarat build, serta cara rollback ke Bash.
- Popup media membatasi lebar judul dan artis, merapatkan jarak kolom, dan
  memakai latar lebih solid; tombol kontrol dibuat seragam, sementara play/jeda
  dibedakan melalui warna ikon tanpa latar khusus.
- Penerapan tetap manual dari sisi pengguna: jalankan `./install-all.sh` hanya
  setelah meninjau efek `brew bundle`, `defaults`, dan layanan yang dijalankan.
- Rujukan pemasangan resmi: [SbarLua](https://github.com/FelixKratz/SbarLua#lua-module)
  dan [SketchyBar](https://felixkratz.github.io/SketchyBar/setup).
