# Rice macOS — Luqman

Dotfiles lengkap untuk MacBook Air M1 (8/256): tiling window manager, status bar,
terminal, prompt, dan file manager TUI. Semua konfigurasi teks, semua bisa
dipasang ulang atau dikembalikan.

Dibuat 29–30 November 2026.

---

## Pasang

```bash
cd ~/Documents/deepseek-harness/default-workspace/rice
./install-all.sh
```

Setelah selesai, tiga hal manual:
1. Buka **AeroSpace** → nyalakan *Start at login*
2. **System Settings → Privacy & Security → Accessibility** → centang AeroSpace
3. Buka Ghostty, lalu `exec zsh`

`install-all.sh` menjalankan `brew bundle`, memasang konfigurasi, mengubah
beberapa nilai `defaults`, dan menyalakan layanan. Tinjau skrip sebelum
menjalankannya. SketchyBar memakai Lua dari Homebrew dan SbarLua yang dibangun
dari source; build memerlukan Git serta Xcode Command Line Tools. Jika tools
Apple itu belum ada, pasang terpisah dengan `xcode-select --install`.

## Kembalikan ke macOS biasa

```bash
./uninstall-rice.sh
```

Config **dipindahkan** ke `~/.rice-backup-<tanggal>`, bukan dihapus — jadi bisa
dipasang lagi kapan saja dengan `install-all.sh`.

---

## Isi

| Berkas | Isi |
|---|---|
| `aerospace.toml` | tiling, workspace 1–9, master-stack, gap 6/10/44 |
| `aerospace/layout.sh` | susun otomatis: 3 jendela → 1+2, 4 jendela → 2+2 |
| `sketchybar/sketchybarrc` | entry point Lua yang memuat konfigurasi SbarLua |
| `sketchybar/items/` | modul item terpisah; event-driven dengan polling fallback rendah |
| `sketchybar/archive/` | konfigurasi Bash lama untuk rollback |
| `sketchybar/` | dua pil kaca Dusk, ikon app per workspace, media, cuaca, dan status sistem |
| `ghostty/` | config + tema `dusk` dan `dusk-light` (auto siang/malam) |
| `shell/` | tema zsh `dusk`, `zsh-extras`, `measure-browser.sh`, `measure-rice.sh` |
| `fastfetch/` | config + contoh logo ASCII kustom |
| `Brewfile` | semua paket |
| `theme.md` | spesifikasi desain dan alasan tiap nilai |
| `CHEATSHEET.md` | semua keybind + rencana pembiasaan |
| `CHANGELOG-rice.md` | semua yang diubah di sistem + cara mengembalikannya |
| `wallpaper-*.png` | wallpaper buatan sendiri (Bauhaus & Dusk) |

`sketchybar/install.sh` meng-clone SbarLua resmi ke direktori sementara,
menjalankan `make install`, lalu menyalin konfigurasi dan item Lua ke
`~/.config/sketchybar/`. Modul hasil build berada di
`~/.local/share/sketchybar_lua/`. Untuk kembali ke konfigurasi Bash, salin
`~/.config/sketchybar/archive/sketchybarrc-bash-before-sbarlua` ke
`~/.config/sketchybar/sketchybarrc`, lalu muat ulang SketchyBar. Dependensi
Homebrew tidak dicopot oleh `uninstall-rice.sh`; modul SbarLua dipindahkan ke
folder backup bersama konfigurasi. Langkah build mengikuti [SbarLua README](https://github.com/FelixKratz/SbarLua#lua-module)
dan [petunjuk instalasi SketchyBar](https://felixkratz.github.io/SketchyBar/setup).

## Prinsip yang dipakai

1. **Ukur dulu, ubah satu variabel, lihat hasilnya.** Hampir semua kesalahan
   selama pembuatan terjadi saat langkah ini dilewati.
2. **Konfigurasi sebagai teks.** Tidak ada yang hidup hanya di klik-klik GUI.
3. **Yang tidak bisa dijelaskan dalam satu kalimat, tidak dipasang.**
4. **Preferensi pemiliknya menang.** Rice ini bukan untuk memenangkan perdebatan,
   tapi untuk dipakai setiap hari.

## Kalau nanti ingin lanjut

- Border warna per aplikasi (JankyBorders + skrip per app)
- Wallpaper cheat-sheet (keybind dicetak di latar)
- DNS terenkripsi: `dnscrypt-proxy` + Quad9 (lihat CHEATSHEET/CHANGELOG)
- Zen browser + `userChrome.css` (belum dipasang; sempat dicoba, tidak dipakai)
