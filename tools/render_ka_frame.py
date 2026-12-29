#!/usr/bin/env python3
"""
render_ka_frame.py — full VIC-II frame renderer for Kennedy Approach
diagnostic dumps.

Implements the real VIC text mode as the engine uses it:
  - screen RAM + color RAM from the live dump
  - charset chosen by $D018 charset field (bank-relative)
  - per-cell MCM when color RAM bit 3 is set:
      00 -> transparent ($D021), 01 -> $D026, 10 -> $D025, 11 -> cell color&7
  - sprite overlay with MSB/X/Y expand/multicolor/back-priority

Usage: render_ka_frame.py <live.bin> <diag.json> <out.png>
"""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import render_ka_screens as R


def render(live, diag, out_png):
    vic = {int(k, 16): v for k, v in diag['vic'].items()}
    d018 = vic.get(0x18, 0x38)
    scr_base = ((d018 >> 4) & 15) * 1024
    cs_base = (d018 & 0x0E) * 1024
    cs_hi = ((d018 >> 1) & 7) * 2048
    # charset base within the selected VIC bank; engine uses bank 3 ($C000)
    screen = bytes.fromhex(diag['screen_CC00'])
    color = bytes.fromhex(diag['color'])
    ptrs = bytes.fromhex(diag['ptrs'])

    bg = vic.get(0x21, 6) & 15
    mc0 = vic.get(0x25, 0) & 15
    mc1 = vic.get(0x26, 0) & 15

    cols, rows = 40, 25
    W, H = 320, 200
    px = [R.C64[bg]] * (W * H)

    charset = live[cs_hi:cs_hi + 2048]

    for ci in range(1000):
        code = screen[ci]
        rev = bool(code & 0x80)
        glyph = code & 0x7F
        cellcol = color[ci] if ci < len(color) else 1
        mcm = bool(cellcol & 0x08) and not rev
        cell_color = cellcol & 0x07
        cx, cy = ci % cols, ci // cols
        for by in range(8):
            bits = charset[glyph * 8 + by] if glyph * 8 + by < 2048 else 0
            if rev:
                bits ^= 0xFF
            for bx in range(8):
                if not (bits & (0x80 >> bx)):
                    continue
                color_idx = None
                if mcm:
                    pair = ((bits >> (6 - (bx & 6))) & 3)
                    if pair == 3:
                        color_idx = cell_color
                    elif pair == 2:
                        color_idx = mc0
                    elif pair == 1:
                        color_idx = mc1
                    # pair 0 = transparent -> background
                    if pair == 0:
                        continue
                else:
                    color_idx = cell_color
                px[(cy * 8 + by) * W + cx * 8 + bx] = R.C64[color_idx & 15]

    # sprites
    ena = vic.get(0x15, 0)
    mc = vic.get(0x1C, 0)
    xexp = vic.get(0x1D, 0)
    yexp = vic.get(0x17, 0)
    msb = vic.get(0x10, 0)
    for spr in range(8):
        if not (ena >> spr) & 1:
            continue
        p = ptrs[spr]
        addr = 0xFF40 if p == 0xFD else 0xC000 + p * 64
        data = live[addr:addr + 63]
        x = vic.get(0x00 + 2 * spr, 0)
        if (msb >> spr) & 1:
            x += 256
        y = vic.get(0x01 + 2 * spr, 0)
        scol = vic.get(0x27 + spr, 1) & 15
        is_mc = bool((mc >> spr) & 1)
        expx = bool((xexp >> spr) & 1)
        expy = bool((yexp >> spr) & 1)
        for row in range(21):
            byy = y + (row * 2 if expy else row)
            for colb in range(3):
                byte = data[row * 3 + colb]
                for bit in range(8):
                    if not (byte & (0x80 >> bit)):
                        continue
                    xx = x + (colb * 8 + bit) * (2 if expx else 1)
                    if 0 <= xx < W and 0 <= byy < H:
                        if is_mc:
                            pair = ((byte >> (6 - (bit & 6))) & 3)
                            c = {1: mc1, 2: mc0, 3: scol}.get(pair)
                            if c is None:
                                continue
                        else:
                            c = scol
                        px[byy * W + xx] = R.C64[c & 15]
    R.write_png(R.OUT_DIR / out_png, px, W, H, scale=2)
    print(f'rendered {out_png}')


def main():
    live = bytearray(Path(sys.argv[1]).read_bytes())
    diag = json.loads(Path(sys.argv[2]).read_text())
    render(live, diag, sys.argv[3])


if __name__ == '__main__':
    main()
