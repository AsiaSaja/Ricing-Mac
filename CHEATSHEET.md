# Cheatsheet Rice — Dusk

`⌥` = tombol **option** (di kiri `⌘`). Huruf kecil semua, kecuali ditulis `⇧`.
Versi ini diperbarui setelah `join-with`, `flatten`, dan klik bar ditambahkan.

---

## 1. Yang paling sering — hafalkan empat ini dulu

| Tombol | Arti |
|---|---|
| `⌥` + `1` … `9` | pindah workspace |
| `⌥` + `h` `j` `k` `l` | pindah fokus (kiri, bawah, atas, kanan) |
| `⌥` + `⇧` + `h` `j` `k` `l` | geser jendela ke arah itu |
| `⌥` + `⇥` | balik ke workspace sebelumnya |

Kalau baru hafal empat ini, kamu sudah bisa kerja seharian tanpa trackpad.

---

## 2. Workspace

| Tombol | Arti |
|---|---|
| `⌥` + `1..9` | pindah ke workspace |
| `⌥` + `⇧` + `1..9` | bawa jendela yang fokus ke workspace itu |

Saran pola: **1** = kerja (editor + terminal), **2** = browser, **3** = PDF/skripsi.
Firefox otomatis ke workspace 2; Ghostty dan VS Code ke 1; Preview ke 3.

---

## 3. Fokus & geser jendela

| Tombol | Arti |
|---|---|
| `⌥` + `h` / `l` | fokus kiri / kanan |
| `⌥` + `k` / `j` | fokus atas / bawah |
| `⌥` + `⇧` + `h` / `l` | geser jendela ke kiri / kanan |
| `⌥` + `⇧` + `k` / `j` | geser jendela ke atas / bawah |

---

## 4. Layout

| Tombol | Arti |
|---|---|
| `⌥` + `,` | **accordion** — jendela ditumpuk seperti tab |
| `⌥` + `/` | putar tiling horizontal ↔ vertikal |
| `⌥` + `t` | paksa berdampingan (horizontal) |
| `⌥` + `⇧` + `t` | paksa bertumpuk (vertikal) |
| `⌥` + `b` | ratakan ukuran jendela |
| `⌥` + `⇧` + `b` | **flatten** — kembalikan ke satu baris (tombol reset) |
| `⌥` + `Space` | masuk mode layout |
| `⌥⇧f` atau `⌥Space`, lalu `f` | toggle floating ↔ tiling untuk jendela fokus |
| `⌥Space`, lalu `t` / `a` | tiles / accordion |
| `⌥Space`, lalu `h` / `j` / `k` / `l` | `join-with` kiri / bawah / atas / kanan |
| `⌥Space`, lalu `b` | ratakan ukuran |
| `⌥Space`, lalu `g` | susun otomatis 1+2 atau 2+2 |
| `Esc` | keluar dari mode layout atau resize |

Layout tiling/accordion bisa diubah per workspace.
Workspace 3 dimulai sebagai `v_accordion`; workspace lain memakai `tiles`.
`floating` adalah mode per jendela, bukan layout default workspace. AeroSpace
otomatis membuat banyak dialog floating; Finder, System Settings, Calculator,
dan Activity Monitor juga diatur floating.

---

## 5. Master + tumpukan (satu penuh di kiri, dua bertumpuk di kanan)

Tidak ada tombol jadi; ini resep tiga langkah:

1. `⌥` + `t` → pastikan jendela berjajar.
2. Fokus **jendela tengah** (`⌥` + `h` / `l`).
3. `⌥` + `u` → `join-with right`.
4. `⌥` + `b` → ratakan.

Hasilnya:

```
h_tiles
├── jendela kiri        (penuh memanjang)
└── v_tiles
    ├── jendela tengah  (bertumpuk)
    └── jendela kanan   (bertumpuk)
```

| Tombol | Arti |
|---|---|
| `⌥` + `u` | gabung dengan tetangga **kanan** (`join-with right`) |
| `⌥` + `y` | gabung dengan tetangga **kiri** (`join-with left`) |

Bongkar susunannya dengan `⌥` + `⇧` + `b` kalau kacau.

---

## 6. Ukuran, floating, dan layar

| Tombol | Arti |
|---|---|
| `⌥` + `r` | masuk mode resize → `h`/`l` lebar, `j`/`k` tinggi → `enter`/`esc` |
| `⌥` + `f` | fullscreen versi AeroSpace (jendela tetap di grid) |
| `⌥` + `⇧` + `f` | **floating** ↔ kembali tiling |

**Satu jendela di workspace akan selalu mengisi penuh.** Itu bukan bug — itu
tiling. Kalau ingin ukuran bebas, jadikan floating (`⌥` + `⇧` + `f`), lalu
seret/ubah ukuran dengan mouse; AeroSpace tidak mengganggu jendela floating.

`⌥` + `r` mengubah **bobot**, bukan piksel tetap. Setelah menambah/mengurangi
jendela, tekan `⌥` + `b` supaya pembagiannya kembali rata.

**Jangan pakai tombol hijau.** Itu fullscreen macOS: membuat Space sendiri yang
tidak bisa diatur AeroSpace. Kalau terlanjur, `⌃` + `⌘` + `f` untuk keluar.

---

## 7. Bar: isi dan klik

Urutan kanan: `vol · ♪ media · ↓↑ speed · IP · BT · batt · jam`

| Klik | Hasil |
|---|---|
| `1` … `9` | pindah workspace |
| glyph Apple | buka System Settings |
| `♪ Artist — Judul` | **play / pause** |
| `↓1.2M ↑40K` | — (hanya informasi) |
| `192.168.1.5` | buka panel Wi-Fi |
| `BT ON/OFF` | buka panel Bluetooth |
| volume | buka panel Sound |
| baterai | buka panel Battery |

Popup media menampilkan judul, artis, serta tombol sebelumnya, putar/jeda, dan
berikutnya dalam satu baris berlebar tetap.

Catatan: **nama Wi-Fi (SSID) tidak bisa ditampilkan.** macOS 26 meredact-nya
untuk proses non-GUI (`ipconfig`, `networksetup`, `system_profiler` semuanya
mengembalikan `<redacted>`), jadi yang ditampilkan adalah IP.

---

## 8. Ghostty (terminal)

**Panel (split) — pengganti tab**, karena tab native macOS bentrok dengan AeroSpace.

| Tombol | Fungsi |
|---|---|
| `⌘` + `D` | panel baru di kanan |
| `⌘` + `⇧` + `D` | panel baru di bawah |
| `⌘` + `⇧` + `Enter` | zoom panel aktif (seperti tab) |
| `⌘` + `[` / `]` | panel sebelumnya / berikutnya |
| `⌘` + `⌥` + panah | pindah panel ke arah tertentu |
| `⌘` + `⌃` + panah | ubah ukuran panel |
| **`⌘` + `W`** | **tutup panel yang aktif** |

**Tiga cara menutup — jangan sampai tertukar:**

| Tombol | Menutup apa |
|---|---|
| `⌘` + `W` | panel yang sedang fokus saja |
| `⌘` + `⌥` + `W` | seluruh tab |
| `⌘` + `⇧` + `W` | seluruh jendela |
| `⌘` + `Q` | keluar dari Ghostty (semua jendela) |

Lainnya:

| Tombol | Fungsi |
|---|---|
| `⌘` + `,` | muat ulang config |
| `⌘` + `K` | bersihkan layar |
| `⌘` + `+` / `-` | besar/kecil font |
| `⌘` + `T` | buka jendela baru — **hindari**, akan di-tile AeroSpace |

---

## 9. Utilitas

| Tombol | Arti |
|---|---|
| `⌥` + `⇧` + `r` | muat ulang config AeroSpace |
| `⌥` + `⇥` | workspace bolak-balik |
| `⌥` + `⇧` + `b` | reset susunan (flatten) |
| `⌥` + `g` | susun otomatis; dilewati jika workspace berisi jendela floating |

---

## 10. Jebakan yang sering bikin bingung

| Yang terlihat | Sebenarnya |
|---|---|
| Jendela mengambang sendiri | Itu **dialog** (Open/Save, panel Settings). Memang floating, bukan bug. |
| Jendela penuh walau baru dibuka | Satu-satunya jendela di workspace → memang mengisi penuh. |
| Resize terasa terbalik | Container-nya vertikal; `h`/`l` mengubah sumbu container, bukan layar. |
| Menyeret tepi jendela | Tidak didukung. Pakai `⌥` + `r`. |
| `⌥` + `f` / `⌥` + `b` tidak jalan di shell | Dipakai AeroSpace. Di shell itu lompat-kata; mau dipindah, bilang. |
| Aplikasi tidak pindah workspace otomatis | Cocokkan bundle ID dengan `aerospace list-apps`, lalu sesuaikan rule di `aerospace.toml`. |
| Nama Wi-Fi jadi `<redacted>` | Diredact macOS 26, bukan salah config. |
| Baterai hilang walau sedang dipakai | Sudah diperbaiki — sekarang selalu tampil. |

---

## 11. Rencana pembiasaan 3 hari

Aturannya satu: **kalau lupa, buka cheatsheet ini — jangan pakai trackpad.**

**Hari 1 — workspace dan fokus saja**
Hanya `⌥1..5`, `⌥hjkl`, `⌥⇥`. Larang diri pakai trackpad untuk pindah jendela.
Target: 20 kali per hari tanpa berpikir.

**Hari 2 — tambah memindahkan jendela**
Tambah `⌥⇧1..3` dan `⌥⇧hjkl`. Mulai biasakan: bukan *pindah ke jendela*, tapi
*menyusun jendela* ke workspace yang benar.

**Hari 3 — tambah bentuk**
Tambah `⌥,` (accordion), `⌥t`, dan **latihan rebuild**: `⌥⇧b` → `⌥t` →
fokus tengah → `⌥u` → `⌥b`, ulangi 5 kali. Resize (`⌥r`) paling akhir.

**Setelah 3 hari:** ukur. Kalau masih sering pakai trackpad, biasanya jumlah
workspace terlalu banyak atau pemetaannya tidak cocok — itu masalah desain,
bukan hafalan.
