#!/usr/bin/env python3
"""
Wallpaper Bauhaus/Brutalist untuk rice macOS.

Palet: Catppuccin Latte (base) + aksen langit biru.
Output: wallpaper-a.png (poster penuh), wallpaper-b.png (minimal).

Jalankan:  python3 wallpaper-bauhaus.py
Ukuran:    2560x1600 (MacBook Air M1 13")
"""

from PIL import Image, ImageDraw
from pathlib import Path

W, H = 2560, 1600

# ---- palet (Catppuccin Latte + langit) -------------------------------
CLOUD    = (239, 241, 245)   # #eff1f5  awan / putih
PAPER    = (230, 233, 239)   # #e6e9ef  kertas
SKY      = (220, 233, 248)   # #dce9f8  langit pucat
BLUE     = (30, 102, 245)    # #1e66f5  biru utama
SKYBLUE  = (4, 165, 229)     # #04a5e5  biru langit
INK      = (48, 52, 69)      # #303445  tinta
RED      = (210, 15, 57)     # #d20f39  aksen bauhaus
YELLOW   = (223, 142, 29)    # #df8e1d  aksen bauhaus

OUT = Path(__file__).parent


def bauhaus_a() -> Image.Image:
    """Poster penuh: chip warna, matahari, skyline bertekstur."""
    img = Image.new("RGB", (W, H), SKY)
    d = ImageDraw.Draw(img)

    horizon = int(H * 0.58)
    d.rectangle([0, horizon, W, H], fill=PAPER)          # band bawah
    d.line([0, horizon, W, horizon], fill=INK, width=8)  # garis horizon

    # matahari di belakang skyline
    r = 230
    cx, cy = int(W * 0.72), int(H * 0.30)
    d.ellipse([cx - r, cy - r, cx + r, cy + r], fill=SKYBLUE)

    # grid titik halus di langit
    for gx in range(160, 900, 74):
        for gy in range(150, 520, 74):
            d.ellipse([gx - 6, gy - 6, gx + 6, gy + 6], fill=CLOUD)

    # chi p warna bauhaus
    chip = 66
    for i, c in enumerate((RED, YELLOW, BLUE)):
        x0 = 150 + i * (chip + 26)
        d.rectangle([x0, 132, x0 + chip, 132 + chip], fill=c)

    # skyline: (x, lebar, tinggi, warna, bergaris?)
    towers = [
        (0,    260, 520, INK,   False),
        (260,  180, 380, CLOUD, True),
        (440,  300, 640, BLUE,  False),
        (740,  160, 300, CLOUD, True),
        (900,  220, 470, INK,   False),
        (1120, 340, 700, BLUE,  False),
        (1460, 200, 360, CLOUD, True),
        (1660, 260, 560, INK,   False),
        (1920, 300, 430, BLUE,  False),
        (2220, 340, 610, CLOUD, True),
    ]

    for x, w, h, col, outline in towers:
        top = H - h
        d.rectangle([x, top, x + w, H], fill=col)
        if outline:
            d.rectangle([x, top, x + w, H], outline=INK, width=5)

        # jendela sebagai kotak kecil (tekstur brutalis)
        if col in (INK, BLUE):
            cols = max(2, w // 70)
            rows = max(3, h // 90)
            for i in range(cols):
                for j in range(rows):
                    wx = x + 22 + i * ((w - 44) // max(1, cols))
                    wy = top + 34 + j * ((h - 68) // max(1, rows))
                    if wx + 18 < x + w - 12 and wy + 18 < H - 12:
                        d.rectangle([wx, wy, wx + 18, wy + 18], fill=PAPER)

    return img


def bauhaus_b() -> Image.Image:
    """Minimal: negatif space besar, hanya biru + tinta."""
    img = Image.new("RGB", (W, H), CLOUD)
    d = ImageDraw.Draw(img)

    horizon = int(H * 0.64)
    d.rectangle([0, horizon, W, H], fill=(226, 231, 240))
    d.line([0, horizon, W, horizon], fill=INK, width=6)

    r = 300
    cx, cy = int(W * 0.30), int(H * 0.26)
    d.ellipse([cx - r, cy - r, cx + r, cy + r], fill=BLUE)

    towers = [
        (120,  180, 380, INK,   False),
        (360,  220, 520, CLOUD, True),
        (640,  160, 300, BLUE,  False),
        (860,  240, 620, INK,   False),
        (1160, 200, 420, CLOUD, True),
        (1420, 260, 700, BLUE,  False),
        (1740, 180, 340, CLOUD, True),
        (1980, 280, 560, INK,   False),
        (2320, 200, 440, BLUE,  False),
    ]
    for x, w, h, col, outline in towers:
        top = H - h
        d.rectangle([x, top, x + w, H], fill=col)
        if outline:
            d.rectangle([x, top, x + w, H], outline=INK, width=5)

    return img


if __name__ == "__main__":
    a = bauhaus_a()
    a.save(OUT / "wallpaper-a.png", optimize=True)

    b = bauhaus_b()
    b.save(OUT / "wallpaper-b.png", optimize=True)

    print("wallpaper-a.png", a.size)
    print("wallpaper-b.png", b.size)
