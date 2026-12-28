#!/usr/bin/env python3
"""Ikon nav_quran: mushaf terbuka dengan bulan sabit di atas."""
from PIL import Image, ImageDraw
from pathlib import Path

S = 512
OUT = Path(__file__).resolve().parent.parent / 'assets/icons'
MOON = (255, 226, 128, 255)
CREAM = (255, 252, 240, 255)
PURPLE = (150, 120, 220, 255)
PURPLE_L = (196, 180, 240, 255)

img = Image.new('RGBA', (S, S), (0, 0, 0, 0))
d = ImageDraw.Draw(img)

# Bulan sabit (potong dengan lingkaran transparan via composite).
moon_layer = Image.new('RGBA', (S, S), (0, 0, 0, 0))
md = ImageDraw.Draw(moon_layer)
md.ellipse([180, 20, 320, 160], fill=MOON)
md.ellipse([222, 6, 350, 134], fill=(0, 0, 0, 0))
img = Image.alpha_composite(img, moon_layer)
d = ImageDraw.Draw(img)

# Buku terbuka.
d.polygon([(64, 220), (248, 258), (248, 462), (64, 418)],
          fill=CREAM, outline=PURPLE, width=10)
d.polygon([(448, 220), (264, 258), (264, 462), (448, 418)],
          fill=CREAM, outline=PURPLE, width=10)
d.line([256, 256, 256, 462], fill=PURPLE, width=10)

# Garis tulisan.
for off in (0.0, 0.13, 0.26, 0.39):
    y = 310 + off * 340
    d.line([98, y, 218, y + 6], fill=PURPLE_L, width=9)
    d.line([294, y + 6, 414, y], fill=PURPLE_L, width=9)

img = img.resize((256, 256), Image.LANCZOS)
img.save(OUT / 'nav_quran.png')
print('ok nav_quran (mushaf + bulan)')
