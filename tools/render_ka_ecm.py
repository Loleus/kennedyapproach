#!/usr/bin/env python3
"""
render_ka_ecm.py — correct ECM-mode renders for Kennedy Approach screens.

Video config decoded from G.PRG/X.PRG loaders:
  - menu:  VIC bank 1, $D018=56 -> screen $4C00 (Y), charset $6000 (V block 0)
  - radar: VIC bank 3, $D018=38 (X init) -> screen $CC00, charset $C000 (N)
  - $D011 bit5 = ECM: glyph = code & $3F (chars 0..63 only),
    background selected by code bits 6-7:
        00 -> $D021, 01 -> $D022, 10 -> $D023, 11 -> $D024
  - $D016 bit4 = MCM: color RAM bit3 -> multicolor glyph (rendered fg as-is)
  - $D022=$0E, $D023=$04 set by X init; $D024 assumed $06 (KERNAL default)

Colors: title uses R.PRG; menu uses Z.PRG block 0 (MVB-moved to $D800).
Radar color RAM is generated at runtime -> rendered with neutral white fg.
"""

import sys
from pathlib import Path
sys.path.insert(0, 'tools')
from render_asm_data import load_asm_image
import render_ka_screens as R

OUT = R.OUT_DIR

BG_ECM = [0, 14, 4, 6]   # $D021, $D022, $D023, $D024


def render_ecm(name, screen, font, fgcolor=None, bg=BG_ECM, fg_default=1):
    cols, rows = 40, 25
    w, h = cols * 8, rows * 8
    px = []
    for y in range(h):
        for x in range(w):
            px.append(R.C64[bg[0] & 15])

    for ci in range(min(1000, len(screen))):
        code = screen[ci]
        glyph = code & 0x3F
        bgidx = bg[(code >> 6) & 3] & 15
        cx, cy = ci % cols, ci // cols
        fg = (fgcolor[ci] & 15) if fgcolor and ci < len(fgcolor) else fg_default
        mcm = bool(fgcolor and ci < len(fgcolor) and (fgcolor[ci] & 8))
        for by in range(8):
            bits = font[glyph * 8 + by] if glyph * 8 + by < len(font) else 0
            if mcm:
                bits |= bits >> 1   # crude MCM: widen pixels
            for bx in range(8):
                if bits & (0x80 >> bx):
                    px[(cy * 8 + by) * w + cx * 8 + bx] = R.C64[fg]
    R.write_png(OUT / f'{name}.png', px, w, h, scale=2)
    print(f'rendered {name}.png')


def main():
    lo_Y, Y = load_asm_image(Path('analysis/Y.asm'))
    lo_Z, Z = load_asm_image(Path('analysis/Z.asm'))
    lo_S, S = load_asm_image(Path('analysis/S.asm'))
    lo_V, V = load_asm_image(Path('analysis/V.asm'))
    lo_N, N = load_asm_image(Path('analysis/N.asm'))

    V0 = V[:2048]
    Nc = N + bytes(2048 - len(N))

    # MENU: charset V0, screen Y, colors Z[0:1000]
    render_ecm('Y_menu_ecm', Y[:1000], V0, fgcolor=Z[:1000])

    # RADAR pre-render: charset N (chars 0-63), screen S, neutral fg
    render_ecm('S_radar_ecm', S[:1000], Nc, fgcolor=None)

    # radar with colors from R (test — R is title colors, likely wrong pair)
    lo_R, Rb = load_asm_image(Path('analysis/R.asm'))
    render_ecm('S_radar_ecm_Rcolors', S[:1000], Nc, fgcolor=Rb[:1000])

    # 1-5 through ECM semantics as screens (test; they are charsets, but
    # the airport-select screen may embed them differently)
    for n in ['1', '2', '3', '4', '5']:
        lo, d = load_asm_image(Path(f'analysis/{n}.asm'))
        render_ecm(f'ap{n}_ecm', d[:1000], V0, fgcolor=Z[:1000])


if __name__ == '__main__':
    main()
