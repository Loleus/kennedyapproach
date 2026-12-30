#!/usr/bin/env python3
"""
render_ka_screens.py — Kennedy Approach pixel-perfect screen renderer.

Renders C64 screen RAM layouts THROUGH the authentic game font (L.PRG at
$3800, which F.PRG's loader selects via $D018=30) with optional color RAM
(R.PRG at $D800). Also renders charset sheets and sprite strips.

Everything is derived exclusively from verified analysis/*.asm byte images.

Outputs:
  analysis/render/<name>_charset.png   charset sheet (16x16 chars)
  analysis/render/<name>_screen.png    320x200 (40x25 chars of 8x8) pixel view
  analysis/render/<name>_sprites.png   sprite strip (24 px wide, 21 rows each)
  analysis/render/ka_assets.json       machine-readable asset dump
"""

import json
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

C64 = [
    (0, 0, 0), (255, 255, 255), (104, 68, 66), (112, 164, 178),
    (108, 74, 182), (88, 164, 82), (80, 56, 158), (161, 85, 66),
    (96, 89, 88), (155, 120, 91), (112, 108, 146), (124, 192, 162),
    (96, 88, 160), (112, 128, 72), (96, 74, 122), (88, 96, 100),
]

LOAD = {}   # name -> (lo, data)


def load_file(name):
    if name in LOAD:
        return LOAD[name]
    p = ASM_DIR / f'{name}.asm'
    mem = {}
    for line in p.read_text().splitlines():
        m = LINE_RE.match(line)
        if not m:
            continue
        a = int(m.group('addr'), 16)
        raw = bytes.fromhex(m.group('hex').replace(' ', ''))
        for i, b in enumerate(raw):
            mem[(a + i) & 0xFFFF] = b
    lo = min(mem)
    data = bytes(mem[(lo + i) & 0xFFFF] for i in range(len(mem)))
    LOAD[name] = (lo, data)
    return lo, data


def write_png(path, pixels, w, h, scale=1):
    W, H = w * scale, h * scale
    raw = bytearray()
    for y in range(H):
        raw.append(0)
        sy = y // scale
        for x in range(W):
            raw.extend(pixels[sy * w + (x // scale)])

    def chunk(tag, payload):
        c = struct.pack('>I', len(payload)) + tag + payload
        c += struct.pack('>I', zlib.crc32(tag + payload) & 0xFFFFFFFF)
        return c

    png = (b'\x89PNG\r\n\x1a\n'
           + chunk(b'IHDR', struct.pack('>IIBBBBB', W, H, 8, 2, 0, 0, 0))
           + chunk(b'IDAT', zlib.compress(bytes(raw)))
           + chunk(b'IEND', b''))
    path.write_bytes(png)


def render_charset_sheet(name, data, chars=256, scale=4):
    px = []
    grid = 16
    rows = (chars + grid - 1) // grid
    w, h = grid * 8, rows * 8
    for y in range(h):
        for x in range(w):
            px.append(C64[0])
    for ci in range(min(chars, len(data) // 8)):
        gx, gy = ci % grid, ci // grid
        for by in range(8):
            bits = data[ci * 8 + by] if ci * 8 + by < len(data) else 0
            for bx in range(8):
                if bits & (0x80 >> bx):
                    px[(gy * 8 + by) * w + gx * 8 + bx] = C64[1]
    write_png(OUT_DIR / f'{name}_charset.png', px, w, h, scale)


def render_screen(name, screen, font, color=None, bg=6, border=0,
                  reverse_color=None):
    """screen: bytes of screencodes (1000). font: 2048 charset bytes.
    color: bytes of color RAM (1000) or None."""
    cols, rows = 40, 25
    w, h = cols * 8, rows * 8
    px = []
    for y in range(h):
        for x in range(w):
            px.append(C64[bg])

    def draw_cell(ci, code, fg):
        cx, cy = ci % cols, ci // cols
        rev = bool(reverse_color and ci < len(reverse_color)
                   and (reverse_color[ci] & 0x80))
        for by in range(8):
            bits = font[code * 8 + by] if code * 8 + by < len(font) else 0
            if rev:
                bits ^= 0xFF
            for bx in range(8):
                if bits & (0x80 >> bx):
                    px[(cy * 8 + by) * w + cx * 8 + bx] = C64[fg & 15]

    for ci in range(min(1000, len(screen))):
        code = screen[ci] & 0xFF   # full charset: $00-$7F text, $80-$FF big/title font
        col = color[ci] & 0x0F if color and ci < len(color) else 1
        draw_cell(ci, code, col)
    write_png(OUT_DIR / f'{name}_screen.png', px, w, h, scale=2)


def render_sprites(name, data, stride=64, count=None, scale=8):
    if count is None:
        count = len(data) // stride
    w, h = 24, count * 21
    px = []
    for y in range(h):
        for x in range(w):
            px.append(C64[0])
    for bi in range(count):
        for by in range(21):
            for bb in range(3):
                off = bi * stride + by * 3 + bb
                if off >= len(data):
                    bits = 0
                else:
                    bits = data[off]
                for bx in range(8):
                    if bits & (0x80 >> bx):
                        px[(bi * 21 + by) * w + bb * 8 + bx] = C64[7]
    write_png(OUT_DIR / f'{name}_sprites.png', px, w, h, scale)


def main():
    assets = {'charsets': {}, 'screens': {}, 'sprites': {}}

    # ---- font / charsets -------------------------------------------------
    lo_L, font = load_file('L')
    render_charset_sheet('L_font', font)
    assets['charsets']['L_font'] = {
        'load': lo_L, 'bytes': len(font),
        'png': 'analysis/render/L_font_charset.png',
        'note': 'main text font, $D018=30 by F.PRG loader'}

    for n in ['1', '2', '3', '4', '5']:
        lo, data = load_file(n)
        render_charset_sheet(f'airport_{n}', data)
        assets['charsets'][f'airport_{n}'] = {
            'load': lo, 'bytes': len(data),
            'png': f'analysis/render/airport_{n}_charset.png'}

    lo_V, vdata = load_file('V')
    for i, off in enumerate(range(0, 8192, 2048)):
        render_charset_sheet(f'V_{i}', vdata[off:off + 2048])
        assets['charsets'][f'V_{i}'] = {
            'load': lo_V + off, 'bytes': 2048,
            'png': f'analysis/render/V_{i}_charset.png'}

    lo_Z, zdata = load_file('Z')
    for off, tag in [(0, 'a'), (2048, 'b')]:
        render_charset_sheet(f'Z_{tag}', zdata[off:off + 2048])
        assets['charsets'][f'Z_{tag}'] = {
            'load': lo_Z + off, 'bytes': 2048,
            'png': f'analysis/render/Z_{tag}_charset.png'}

    # ---- screens through L font ------------------------------------------
    lo_R, rdata = load_file('R')
    color = rdata[:1000]

    screens = []
    for n in ['H', 'Y', 'S']:
        lo, data = load_file(n)
        scr = data[:1000]
        render_screen(n, scr, font, color=color if lo == lo_R else None)
        assets['screens'][n] = {
            'load': lo, 'bytes': len(data),
            'png': f'analysis/render/{n}_screen.png'}
        screens.append(n)

    lo_N, ndata = load_file('N')
    render_screen('N', ndata[:1000], font,
                  color=color if lo_N == lo_R else None)
    assets['screens']['N'] = {'load': lo_N, 'bytes': len(ndata),
                              'png': 'analysis/render/N_screen.png'}

    # 1-5 as screens (through L font) to test the screen hypothesis
    for n in ['1', '2', '3', '4', '5']:
        lo, data = load_file(n)
        render_screen(f'as_screen_{n}', data[:1000], font, color=color)
        assets['screens'][f'as_screen_{n}'] = {
            'load': lo, 'png': f'analysis/render/as_screen_{n}_screen.png'}

    # V text screens (V = charsets at 6000/6800/7000/7800; text seen ~6800+)
    lo_V, vdata = load_file('V')
    for off, tag in [(2048, 'v2k'), (4096, 'v4k'), (6144, 'v6k')]:
        render_screen(f'V_{tag}', vdata[off:off + 1000], font)
        assets['screens'][f'V_{tag}'] = {
            'load': lo_V + off,
            'png': f'analysis/render/V_{tag}_screen.png'}

    # ---- sprites ----------------------------------------------------------
    lo_P, pdata = load_file('P')
    render_sprites('P', pdata, stride=64, count=2)
    assets['sprites']['P'] = {
        'load': lo_P, 'count': 2, 'stride': 64,
        'png': 'analysis/render/P_sprites.png',
        'note': 'block0 = 20x7 box (radar blip frame), block1 empty'}

    lo_M, mdata = load_file('M')
    render_sprites('M_ping', mdata, stride=63, count=22)
    assets['sprites']['M_ping'] = {
        'load': lo_M, 'count': 22, 'stride': 63,
        'png': 'analysis/render/M_ping_sprites.png',
        'note': 'expanding diamond ping animation frames'}

    lo_O, odata = load_file('O')
    render_sprites('O', odata, stride=63, count=4)
    assets['sprites']['O'] = {
        'load': lo_O, 'count': 4, 'stride': 63,
        'png': 'analysis/render/O_sprites.png',
        'note': 'diagonal stripe tiles'}

    # ---- color dump -------------------------------------------------------
    assets['color_R'] = {
        'load': lo_R, 'bytes': len(rdata),
        'first_40_rows_distinct': sorted(set(rdata[:1000]))}

    (OUT_DIR / 'ka_assets.json').write_text(json.dumps(assets, indent=2))
    print(json.dumps({k: (v if k != 'charsets' else list(v))
                      for k, v in assets.items()}, indent=2, default=str))
    print('\nPNG outputs in analysis/render/')


if __name__ == '__main__':
    main()
