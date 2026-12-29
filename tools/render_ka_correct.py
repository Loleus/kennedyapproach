#!/usr/bin/env python3
"""
render_ka_correct.py — corrected-mode renders.

Video modes decoded from loaders + engine code:
  TITLE (F flow):  $D018=30, bank0: screen $0400 (H), charset $3800 (L),
                   color RAM = R.PRG at $D800. Standard text (53265 default).
  MENU  (G 14507): $D011=171 -> ECM ON, bank1, $D018=56: screen $4C00 (Y),
                   charset $6000 (V block0), colors = Z moved to $D800.
  GAME  (G 14515): $D011=59 -> ECM OFF, standard text, bank1/bank3 flip
                   (K.asm $DD00 EOR 2), $D018=$32-ish:
                   screen $4C00/$CC00, charset $4800 per airport (1-5) in
                   bank1 / $C000=N or $E000 in bank3.
Radar color RAM is runtime-generated -> neutral white.

Renders (analysis/render/c_*.png):
  c_radar_<ap>      S screen through airport charset 1..5, standard text
  c_radar_V0        S screen through V0 charset (generic frame)
  c_radar_N         S through N charset (bank3 alternative)
"""
import sys
from pathlib import Path
sys.path.insert(0, 'tools')
from render_asm_data import load_asm_image
import render_ka_screens as R


def render_std(name, screen, font, fgcolor=None, bg=0, fg_default=1):
    """Standard text mode: glyph = code & 0x7F, reverse if code & 0x80."""
    cols, rows = 40, 25
    w, h = cols * 8, rows * 8
    px = [R.C64[bg & 15]] * (w * h)
    for ci in range(min(1000, len(screen))):
        code = screen[ci]
        rev = bool(code & 0x80)
        glyph = code & 0x7F
        fg = (fgcolor[ci] & 15) if fgcolor and ci < len(fgcolor) else fg_default
        if rev:
            fg, _ = bg & 15, None
        cx, cy = ci % cols, ci // cols
        for by in range(8):
            bits = font[glyph * 8 + by] if glyph * 8 + by < len(font) else 0
            if rev:
                bits ^= 0xFF
            for bx in range(8):
                if bits & (0x80 >> bx):
                    px[(cy * 8 + by) * w + cx * 8 + bx] = R.C64[fg]
    R.write_png(R.OUT_DIR / f'{name}.png', px, w, h, scale=2)
    print(f'rendered {name}.png')


def main():
    lo_S, S = load_asm_image(Path('analysis/S.asm'))
    lo_V, V = load_asm_image(Path('analysis/V.asm'))
    V0 = V[:2048]
    lo_N, N = load_asm_image(Path('analysis/N.asm'))
    Nc = N + bytes(2048 - len(N))

    render_std('c_radar_V0', S[:1000], V0)
    render_std('c_radar_N', S[:1000], Nc)
    for ap in ['1', '2', '3', '4', '5']:
        lo, d = load_asm_image(Path(f'analysis/{ap}.asm'))
        render_std(f'c_radar_ap{ap}', S[:1000], d)


if __name__ == '__main__':
    main()
