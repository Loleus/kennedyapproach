#!/usr/bin/env python3
"""test_matrix.py — render screen candidates against every charset candidate.
Neutral colors (white on black), full 256-char mapping, no reverse.
Output: analysis/render/test/<scr>_x_<cs>.png + ASCII preview to stdout.
"""
import sys
from pathlib import Path
sys.path.insert(0, 'tools')
from render_asm_data import load_asm_image
from render_ka_screens import render_screen, OUT_DIR

TEST = OUT_DIR / 'test'
TEST.mkdir(exist_ok=True)

import render_ka_screens as R

def render(name, screen, font, bg=0):
    cols, rows = 40, 25
    w, h = cols * 8, rows * 8
    px = []
    for y in range(h):
        for x in range(w):
            px.append(R.C64[bg])
    for ci in range(min(1000, len(screen))):
        code = screen[ci]
        cx, cy = ci % cols, ci // cols
        for by in range(8):
            bits = font[code * 8 + by] if code * 8 + by < len(font) else 0
            for bx in range(8):
                if bits & (0x80 >> bx):
                    px[(cy * 8 + by) * w + cx * 8 + bx] = R.C64[1]
    R.write_png(TEST / f'{name}.png', px, w, h, scale=2)


charsets = {}
for cs in ['L', 'N', 'Z_a', 'Z_b', 'V_0', 'V_1', 'V_2', 'V_3']:
    p = ASM = Path(f'analysis/render/{cs}_charset.png')
    # rebuild from source data
    if cs == 'N':
        lo, d = load_asm_image(Path('analysis/N.asm'))
        charsets[cs] = d + bytes(2048 - len(d))
    elif cs == 'L':
        lo, d = load_asm_image(Path('analysis/L.asm'))
        charsets[cs] = d
    elif cs.startswith('Z'):
        lo, d = load_asm_image(Path('analysis/Z.asm'))
        off = 0 if cs.endswith('a') else 2048
        charsets[cs] = d[off:off+2048]
    else:
        lo, d = load_asm_image(Path('analysis/V.asm'))
        i = int(cs.split('_')[1])
        charsets[cs] = d[i*2048:(i+1)*2048]

screens = {}
for s in ['S', 'Y']:
    lo, d = load_asm_image(Path(f'analysis/{s}.asm'))
    screens[s] = d[:1000]

for sname, scr in screens.items():
    for csname, cs in charsets.items():
        render(f'{sname}_x_{csname}', scr, cs)
        print(f'rendered {sname}_x_{csname}')
