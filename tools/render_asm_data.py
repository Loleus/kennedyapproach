#!/usr/bin/env python3
"""
render_asm_data.py — Kennedy Approach data renderer (works on verified ASM).

Loads byte images from analysis/*.asm (each verified 1:1 against its PRG)
and renders:

  * 2048-byte files  -> charset sheets (16x16 chars, 8x8 px each)
  * 1024-byte files  -> screen RAM 40x25 (PETSCII -> text) and/or color RAM
  * 256/128-byte     -> sprite sheets (64-byte blocks, 24x21 px)
  * everything       -> raw hexdump head for orientation

Outputs PNGs (pure-python PNG writer, C64 Colodore palette) into
analysis/render/ and prints ASCII previews.
"""

import re
import struct
import zlib
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
ASM_DIR = REPO / 'analysis'
OUT_DIR = REPO / 'analysis' / 'render'
OUT_DIR.mkdir(parents=True, exist_ok=True)

LINE_RE = re.compile(
    r'^\s*(?P<addr>[0-9A-Fa-f]{4}):\s+(?P<hex>(?:[0-9A-Fa-f]{2} )*[0-9A-Fa-f]{2})\s{2,}(?P<rest>.*)$'
)

# Colodore palette (r,g,b) for C64 color indices 0..15
C64 = [
    (0, 0, 0), (255, 255, 255), (104, 68, 66), (112, 164, 178),
    (108, 74, 182), (88, 164, 82), (80, 56, 158), (161, 85, 66),
    (96, 89, 88), (155, 120, 91), (112, 108, 146), (124, 192, 162),
    (96, 88, 160), (112, 128, 72), (96, 74, 122), (88, 96, 100),
]

# PETSCII/screencode -> printable ascii (screencodes 0..63 = A-Z,0-9 etc.)
SCREEN_ASCII = (
    '@ABCDEFGHIJKLMNOPQRSTUVWXYZ[£]↑←" !#$%&\'()*+,-./0123456789:;<=>?'
)


def load_asm_image(path):
    mem = {}
    for line in path.read_text().splitlines():
        m = LINE_RE.match(line)
        if not m:
            continue
        a = int(m.group('addr'), 16)
        raw = bytes.fromhex(m.group('hex').replace(' ', ''))
        for i, b in enumerate(raw):
            mem[(a + i) & 0xFFFF] = b
    lo = min(mem)
    data = bytearray()
    for a in range(lo, lo + len(mem)):
        data.append(mem.get(a, 0))
    return lo, bytes(data)


def write_png(path, pixels, w, h):
    """pixels: list of (r,g,b) rows flattened top-left origin."""
    raw = bytearray()
    for y in range(h):
        raw.append(0)  # filter none
        for x in range(w):
            raw.extend(pixels[y * w + x])

    def chunk(tag, payload):
        c = struct.pack('>I', len(payload)) + tag + payload
        c += struct.pack('>I', zlib.crc32(tag + payload) & 0xFFFFFFFF)
        return c

    png = (b'\x89PNG\r\n\x1a\n'
           + chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
           + chunk(b'IDAT', zlib.compress(bytes(raw)))
           + chunk(b'IEND', b''))
    path.write_bytes(png)


def render_charset_png(name, data, scale=4):
    chars = len(data) // 8
    grid = 16
    rows = (chars + grid - 1) // grid
    cw, ch = 8, 8
    w, h = grid * cw * scale, rows * ch * scale
    px = []
    bg = C64[6]   # blue border/black? use black bg, white fg
    fg = C64[1]
    for y in range(h):
        for x in range(w):
            px.append(bg)
    for ci in range(chars):
        gx, gy = ci % grid, ci // grid
        for by in range(8):
            bits = data[ci * 8 + by]
            for bx in range(8):
                if bits & (0x80 >> bx):
                    for sy in range(scale):
                        for sx in range(scale):
                            px[((gy * 8 + by) * scale + sy) * w
                               + (gx * 8 + bx) * scale + sx] = fg
    write_png(OUT_DIR / f'{name}_charset.png', px, w, h)


def render_screen_png(name, data, color=None, scale=2):
    cols, rows = 40, 25
    w, h = cols * 8 * scale, rows * 8 * scale
    px = [C64[6]] * (w * h)  # blue background
    fg = C64[1]
    for ci, code in enumerate(data[:1000]):
        cx, cy = ci % cols, ci // cols
        fgcol = color[ci] if color and ci < len(color) else 1
        fg = C64[fgcol & 15]
        for by in range(8):
            bits = 0  # unknown char data -> solid block per row for visibility
            # screen data has no bitmap; render char cell as half-block if
            # code nonzero, so layout is visible
            row_on = (code & 0x3F) >> by & 3
            if code != 32:
                for bx in range(6):
                    px[(cy * 8 + by) * w * scale // 8]  # no-op placeholder
    # simpler visible layout: one pixel block per char cell colored by code
    cell = 8 * scale
    px = [C64[6]] * (w * h)
    for ci, code in enumerate(data[:1000]):
        cx, cy = ci % cols, ci // cols
        fg = C64[(color[ci] & 15)] if color and ci < len(color) else C64[1]
        if code == 32 or code == 0x20:
            continue
        for sy in range(cell - scale):
            for sx in range(cell - scale):
                px[(cy * cell + scale + sy) * w + cx * cell + scale + sx] = fg
    write_png(OUT_DIR / f'{name}_screen.png', px, w, h)


def render_sprites_png(name, data, scale=6):
    blocks = len(data) // 64
    w, h = 24 * scale, blocks * 21 * scale
    px = [C64[0]] * (w * h)
    fg = C64[7]  # yellow
    for bi in range(blocks):
        for by in range(21):
            for bb in range(3):
                bits = data[bi * 64 + by * 3 + bb]
                for bx in range(8):
                    if bits & (0x80 >> bx):
                        for sy in range(scale):
                            for sx in range(scale):
                                px[(bi * 21 * scale + by * scale + sy) * w
                                   + (bb * 8 + bx) * scale + sx] = fg
    write_png(OUT_DIR / f'{name}_sprites.png', px, w, h)


def charset_ascii(name, data, max_chars=64):
    chars = min(len(data) // 8, max_chars)
    print(f'--- {name}: charset view ({chars} chars shown)')
    for by in range(8):
        row = ''
        for ci in range(chars):
            bits = data[ci * 8 + by]
            row += ''.join('#' if bits & (0x80 >> bx) else '.' for bx in range(8))
            row += ' '
        print(row)


def sprite_ascii(name, data, max_blocks=8):
    blocks = min(len(data) // 64, max_blocks)
    print(f'--- {name}: sprite view ({blocks} blocks)')
    for bi in range(blocks):
        for by in range(21):
            row = ''
            for bb in range(3):
                bits = data[bi * 64 + by * 3 + bb]
                row += ''.join('#' if bits & (0x80 >> bx) else '.' for bx in range(8))
            print(row)
        print()


def screen_ascii(name, data):
    print(f'--- {name}: screen RAM 40x25 (screencodes)')
    for row in range(25):
        line = data[row * 40:(row + 1) * 40]
        txt = ''.join(
            chr(0x20 + (c & 0x3F)) if 0x20 <= (c & 0x7F) < 0x60 else '·'
            for c in line
        )
        print(txt)


def main():
    names = sys_names = [
        '1', '2', '3', '4', '5', 'L', 'H', 'R', 'S', 'Y', 'I', 'P',
        'M', 'O', 'Z', 'G1', 'Q', 'N',
    ]
    for name in names:
        p = ASM_DIR / f'{name}.asm'
        if not p.exists():
            continue
        lo, data = load_asm_image(p)
        print(f'\n=== {name}.asm  load=${lo:04X}  bytes={len(data)} ===')
        if len(data) >= 2048 and len(data) % 8 == 0:
            charset_ascii(name, data[:128])
            render_charset_png(name, data)
        if len(data) >= 1024:
            screen_ascii(name, data)
            render_screen_png(name, data)
        if len(data) in (128, 256, 512):
            sprite_ascii(name, data, max_blocks=len(data) // 64)
            render_sprites_png(name, data)
        print(f'hex head: {data[:24].hex(" ")}')


if __name__ == '__main__':
    main()
