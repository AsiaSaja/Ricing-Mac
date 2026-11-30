# Spesifikasi Rice — Luqman (Dusk)

Revisi 29 Nov 2026, malam. Arah berubah dari "Bauhaus terang" ke **Dusk**: langit malam,
bar mengambang, sudut membulat. Brutalisme dibatalkan bukan karena jelek, tapi karena
dua referensi yang benar-benar disukai justru mengarah ke sini.

---

## 1. Arah

**Gelap, tenang, mengambang.** Bar bukan strip yang menempel di layar, tapi dua pil
semi-transparan yang melayang di atas wallpaper langit.

Aturan yang dipegang: satu palet, monospace di mana-mana, satu aksen hangat, dan
pemisahan informasi lewat opasitas — bukan lewat warna-warna berbeda.

---

## 2. Palet Dusk

| Nama | Hex | Dipakai untuk |
|---|---|---|
| navy | `#16233A` | latar pil (55% alpha) |
| awan | `#E6EDF7` | teks utama |
| sekunder | `#9FB3CC` | teks item kanan |
| dim | `#5C7089` | pemisah, ikon |
| **sky** | `#7FB2F0` | aksen utama, border aktif |
| hangat | `#E4572E` | chip kecil sebelum jam |

---

## 3. Keputusan final

| Elemen | Nilai |
|---|---|
| Bar | tinggi 36, transparan; dua pil kaca tanpa outline, blur 40 |
| Kiri | glyph Apple, workspace 1–9 (angka + maks 3 ikon app), nama app fokus |
| Kanan | volume · media · kecepatan ↓↑ · IP · bluetooth · baterai · jam |
| Palet | `palette-light.sh` (kaca terang) atau `palette-dark.sh` (Dusk) |
| Font | JetBrains Mono NF 11–13; ikon app: sketchybar-app-font |
| Workspace aktif | hanya angkanya menyala (`ACCENT`), 1 pt lebih besar |
| Baterai | selalu tampil; oranye di bawah 20% |
| Media | event Music/Spotify + cadangan polling 15 dtk; klik = play/pause |
| SSID | tidak tersedia (diredact macOS 26); ditampilkan IP |
| Gap jendela | 6 dalam / 10 luar / 44 atas |
| Border jendela | JankyBorders 5 px |

---

## 4. Yang sudah jalan

- AeroSpace: tiling, 9 workspace, master-stack (`⌥u`), flatten (`⌥⇧b`),
  event `exec-on-workspace-change` → bar berubah seketika
- JankyBorders: garis biru 5 px
- SketchyBar: dua pil, ikon app per workspace, media, kecepatan jaringan, IP
- Ghostty + tema Dusk (`~/.config/ghostty/themes/dusk`)
- Prompt: `dusk.zsh-theme` di Oh My Zsh (bukan starship)
- fastfetch: logo Apple, alias `ff`
- Konflik dicatat: `⌥f` dan `⌥b` dipakai AeroSpace, jadi lompat-kata di shell mati

---

## 5. Yang masih terbuka

1. **Border warna per aplikasi** — ide dari repo SxC97, menyentuh daemon `borders`.
2. **Wallpaper cheat-sheet** — daftar keybind dicetak di wallpaper.
3. **Zen Browser** + `userChrome.css` — belum dipasang sama sekali.
4. **Ghostty + tema** — terminal masih bawaan.
5. **Theme.md lama** (Bauhaus/Catppuccin Latte) sudah tidak berlaku.

---

## 6. Berkas

| Berkas | Isi |
|---|---|
| `sketchybar/sketchybarrc-v5` | config bar yang dipakai |
| `sketchybar/plugins/` | space, front_app, cpu_mem, volume, wifi, battery, clock |
| `aerospace.toml` | tiling + gap + border startup |
| `Brewfile` | daftar paket |
| `wallpaper-a.png`, `-b.png` | wallpaper Bauhaus (opsional, tidak dipakai) |
