#!/usr/bin/env python3
"""Mockup 3 arah warna bar untuk dipilih sebelum menyentuh config asli."""

import os
from PIL import Image, ImageDraw, ImageFont

HOME = os.path.expanduser("~")
W, H = 1600, 900
FB = os.path.join(HOME, "Library/Fonts/JetBrainsMonoNerdFont-Bold.ttf")
FR = os.path.join(HOME, "Library/Fonts/JetBrainsMonoNerdFont-Regular.ttf")

VARIANTS = [
    dict(name="paper", bar="#F5F1E8", text="#1E1E1E", muted="#8A8578",
         accent="#1E66F5", red="#D20F39", win="#FBF8F2", line="#DAD3C4"),
    dict(name="dusk",  bar="#1B2A41", text="#E6EDF7", muted="#5C7089",
         accent="#7FB2F0", red="#E4572E", win="#22334D", line="#2C4160"),
    dict(name="awan",  bar="#DCE9F8", text="#22314A", muted="#7C8CA6",
         accent="#1E66F5", red="#D20F39", win="#EAF2FC", line="#C7D8EC"),
]


def render(v):
    img = Image.open("wallpaper-b.png").resize((W, H)).convert("RGB")
    d = ImageDraw.Draw(img)
    f13 = ImageFont.truetype(FB, 13)
    f12 = ImageFont.truetype(FR, 12)

    # ---- bar
    d.rectangle([0, 0, W, 28], fill=v["bar"])
    d.line([0, 28, W, 28], fill=v["text"], width=2)

    # ---- workspace 1..9
    x = 10
    for i in range(1, 10):
        if i == 1:
            d.rectangle([x, 3, x + 22, 25], fill=v["accent"])
            col = "#FFFFFF"
        else:
            col = v["muted"]
        tw = d.textlength(str(i), font=f13)
        d.text((x + (22 - tw) / 2, 6), str(i), font=f13, fill=col)
        x += 24

    # ---- kanan
    items = "CPU 10%  |  MEM 35%  |  VOL 13%  |  NET ON  |  BATT 87%"
    clock = "19:31"
    cw = d.textlength(clock, font=f13)
    cx = W - 10 - cw
    d.text((cx, 6), clock, font=f13, fill=v["text"])
    d.rectangle([cx - 18, 10, cx - 10, 18], fill=v["red"])
    iw = d.textlength(items, font=f12)
    d.text((cx - 30 - iw, 7), items, font=f12, fill=v["text"])

    # ---- jendela
    def window(x0, y0, x1, y1, title, active):
        d.rectangle([x0, y0, x1, y1], fill=v["win"])
        bc = v["accent"] if active else v["muted"]
        d.rectangle([x0, y0, x1, y1], outline=bc, width=5)
        d.rectangle([x0 + 5, y0 + 5, x1 - 5, y0 + 31], fill=v["bar"])
        d.text((x0 + 14, y0 + 9), title, font=f12, fill=v["text"])
        yy = y0 + 52
        for i in range(6):
            frac = 0.25 + 0.55 * (((i * 7) % 5) / 4)
            d.line([x0 + 18, yy, x0 + 18 + (x1 - x0 - 60) * frac, yy],
                   fill=v["line"], width=9)
            yy += 36

    window(10, 44, 790, 890, "TERMINAL", True)
    window(796, 44, 1590, 890, "EDITOR", False)

    out = f"preview-{v['name']}.png"
    img.save(out)
    print(out)


for v in VARIANTS:
    render(v)
