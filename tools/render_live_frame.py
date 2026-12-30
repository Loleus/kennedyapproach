#!/usr/bin/env python3
"""
render_live_frame.py — render one frame from a VC64 ka_boot live dump.

Usage: render_live_frame.py <ram.bin> <color.bin> <vic.json> <out.png>
       [bank_override] [scale]

RAM is the full 64 KB C64 RAM image; color is the 1 KB color RAM ($D800);
vic.json is the VICIIInfo-derived dump from ka_boot (screen/charset are
bank-relative addresses). The VIC bank is derived from $DD00 in the dump:
bank_base = ((~dd00) & 3) << 14  (dd00&3: 0->$C000, 1->$8000, 2->$4000,
3->$0000). Older dumps without dd00 need bank_override (e.g. 0x4000).

Semantics replicate VirtualC64's VICIIDraw.cpp exactly (validated
pixel-perfect, purity 1.0000, against VC64 screenshots):
  - mode bits ECM=$D011.6, BMM=$D011.5, MCM=$D016.4
  - text glyph index is the FULL screen byte (no hardware reverse video;
    bit7 is the glyph MSB, giving 256 glyphs); ECM masks it to 6 bits
  - MULTICOLOR_TEXT is gated per cell by color-RAM bit3: gated cells use
    pairs 00=BG0($D021) 01=BG1($D022) 10=BG2($D023) 11=color&7;
    non-gated cells are single-bit with fg=color&15
  - MULTICOLOR_BITMAP pairs: 00=BG0 01=screen>>4 10=screen&15
    11=color&15 (full nibble, unlike text)
  - STANDARD_BITMAP: bit=screen>>4, clear=screen&15
  - ECM text background: BG[screen>>6]; invalid ECM+MCM combos render 0
Output is the 320x200 active picture (no border), optionally scaled.

Palette: harvested exactly from VC64 screenshots for the 12 colors the
game uses; colors 2/8/10/13 (never used by KA) computed by replicating
VC64 Monitor::getColor (PAL_8565 luma_pepto, brightness 50, contrast
100, saturation 50) — good to +-1.
"""
import json
import struct
import sys
import zlib
from pathlib import Path

C64 = [
    (0, 0, 0),        # 0 black
    (255, 255, 255),  # 1 white
    (128, 51, 54),    # 2 red      (computed, unused by KA)
    (116, 205, 200),  # 3 cyan
    (141, 59, 151),   # 4 purple
    (85, 172, 77),    # 5 green
    (46, 43, 155),    # 6 blue
    (236, 240, 112),  # 7 yellow
    (141, 79, 40),    # 8 orange   (computed, unused by KA)
    (84, 56, 0),      # 9 brown
    (195, 107, 111),  # 10 lt red  (computed, unused by KA)
    (73, 73, 73),     # 11 dk grey
    (123, 123, 123),  # 12 md grey
    (168, 254, 158),  # 13 lt green(computed, unused by KA)
    (111, 108, 235),  # 14 lt blue
    (177, 177, 177),  # 15 lt grey
]


def bank_base_from_dd00(dd00):
    return ((~dd00) & 3) << 14


def render(ram, color, vic, bank_override=None):
    if bank_override is not None:
        bb = bank_override
    elif vic.get('dd00') is not None:
        bb = bank_base_from_dd00(int(vic['dd00']))
    else:
        bb = 0
    screen_base = bb + vic['screen']
    charset_base = bb + vic['charset']
    screen = ram[screen_base:screen_base + 1024]
    # 8 KB slice covers both 2 KB text charset and 8 KB bitmap
    mem = ram[charset_base:charset_base + 8192]
    bg = [vic['bg'][i] & 15 for i in range(4)]  # $D021..$D024
    ctrl1 = int(vic.get('ctrl1', 0))
    ctrl2 = int(vic.get('ctrl2', 0))
    ecm = ctrl1 & 0x40
    bmm = ctrl1 & 0x20
    mcm = ctrl2 & 0x10
    mode6 = (ctrl1 & 0x60) | (ctrl2 & 0x10)

    cols, rows = 40, 25
    W, H = 320, 200
    px = [C64[bg[0]]] * (W * H)
    fgmask = [False] * (W * H)

    def color_of(key, s, cellcol):
        # VC64 drawCanvasPixel switch on ((mode|mcBit)>>1)|colorbits
        if key in (0x00, 0x04, 0x02, 0x06, 0x08, 0x0A, 0x0C):
            return bg[0]
        if key in (0x01, 0x05, 0x03, 0x07, 0x09, 0x0B):
            return cellcol & 15
        if key == 0x0D:
            return bg[1]
        if key == 0x0E:
            return bg[2]
        if key == 0x0F:
            return cellcol & 7
        if key in (0x10, 0x12, 0x14, 0x16):  # std bitmap bit=0
            return s & 15
        if key in (0x11, 0x13, 0x15, 0x17):  # std bitmap bit=1
            return (s >> 4) & 15
        if key in (0x18, 0x1C):
            return bg[0]
        if key in (0x19, 0x1D):
            return (s >> 4) & 15
        if key in (0x1A, 0x1E):
            return s & 15
        if key in (0x1B, 0x1F):
            return cellcol & 15
        if key in (0x20, 0x22, 0x24, 0x26):  # ECM background
            return bg[(s >> 6) & 3]
        if key in (0x21, 0x23, 0x25, 0x27):
            return cellcol & 15
        return 0  # invalid modes

    for ci in range(1000):
        cx, cy = ci % cols, ci // cols
        s = screen[ci]
        cellcol = color[ci]
        mcbit = cellcol & 0x08
        multicolor = bool(mode6 & 0x10) and bool((mode6 & 0x20) or mcbit)
        gen_mc = bool(mcm) and bool(bmm or mcbit)
        if bmm:
            glyph_base = ci * 8
        else:
            g = (s & 0x3F) if ecm else s
            glyph_base = g * 8
        for by in range(8):
            bits = mem[glyph_base + by]
            y = cy * 8 + by
            for bx in range(8):
                if gen_mc:
                    colorbits = (bits >> (6 - (bx & 6))) & 3
                else:
                    bit = (bits >> (7 - bx)) & 1
                    colorbits = bit << (1 if multicolor else 0)
                key = ((mode6 | mcbit) >> 1) | colorbits
                cidx = color_of(key, s, cellcol)
                fg = (colorbits & 2) != 0 if multicolor else colorbits != 0
                o = y * W + cx * 8 + bx
                px[o] = C64[cidx & 15]
                fgmask[o] = bool(fg)

    # sprites
    ptrs = screen[0x3F8:0x400]
    for si, sp in enumerate(vic.get('sprites', [])):
        if not sp.get('on'):
            continue
        data = ram[bb + ptrs[si] * 64: bb + ptrs[si] * 64 + 64]
        sx, sy = sp['x'], sp['y']
        ex = 2 if sp.get('ex') else 1
        ey = 2 if sp.get('ey') else 1
        mc = sp.get('mc', 0)
        prio = sp.get('prio', 0)
        for row in range(21):
            yy = sy - 51 + row * ey
            if yy < 0 or yy >= H:
                continue
            for col in range(24):
                xx = sx + col * ex - 24
                if xx < 0 or xx >= W:
                    continue
                byte = data[row * 3 + (col // 8)]
                if mc:
                    pair = (byte >> (6 - (col & 6))) & 3
                    if pair == 0:
                        continue
                    cidx = (sp['c1'] if pair == 1 else
                            sp['c2'] if pair == 2 else sp['col'])
                else:
                    if not (byte & (0x80 >> (col & 7))):
                        continue
                    cidx = sp['col']
                o = yy * W + xx
                if prio and fgmask[o]:
                    continue
                px[o] = C64[cidx & 15]
    return px, W, H


def save_png(px, W, H, path, scale=1):
    if scale != 1:
        npx = []
        for y in range(H):
            row = []
            for x in range(W):
                row += [px[y * W + x]] * scale
            for _ in range(scale):
                npx += row
        px, W, H = npx, W * scale, H * scale
    rows = b''
    for y in range(H):
        rows += b'\x00' + b''.join(bytes(px[y * W + x]) for x in range(W))

    def chunk(t, data):
        c = struct.pack('>I', len(data)) + t + data
        return c + struct.pack('>I', zlib.crc32(t + data) & 0xffffffff)

    out = (b'\x89PNG\r\n\x1a\n'
           + chunk(b'IHDR', struct.pack('>IIBBBBB', W, H, 8, 2, 0, 0, 0))
           + chunk(b'IDAT', zlib.compress(rows))
           + chunk(b'IEND', b''))
    Path(path).write_bytes(out)


def main():
    ram = Path(sys.argv[1]).read_bytes()
    color = Path(sys.argv[2]).read_bytes()
    vic = json.loads(Path(sys.argv[3]).read_text())
    bank = None
    if len(sys.argv) > 5:
        bank = int(sys.argv[5], 0)
    scale = int(sys.argv[6]) if len(sys.argv) > 6 else 2
    px, W, H = render(ram, color, vic, bank_override=bank)
    save_png(px, W, H, sys.argv[4], scale=scale)
    print(f'wrote {sys.argv[4]}')


if __name__ == '__main__':
    main()
