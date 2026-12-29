#!/usr/bin/env python3
"""Anchored stitching of the Kennedy Approach tape stream.

Reconstructs the full 254-page decompressed image ($0200-$FFFF) using:
  - beam3 page modes (tools/tape_unpack.py lineage, /tmp/beam_modes.bin) for stream bounds,
  - per-segment beams scored against the tape-boot RAM dump (ground truth),
  - exact DFS for the 6 segment,
  - unique pinned-end gap solutions for head/$4C00 (runtime-overwritten in boot RAM).

Segment beams use pinned stream ends from neighbouring exact segments, so the
true mode path cannot drift. Output: /tmp/tape_image_final.bin plus a report
comparing the image against boot RAM and every org disk part.
"""
import os, sys
sys.setrecursionlimit(100000)

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
tape = open(os.path.join(ROOT, 'tape_prg/KENNEDYtape.prg'), 'rb').read()[2:]
STREAM = tape[0x4FF:]
boot = open(os.path.join(ROOT, 'analysis/memory/ka_tape1/ram_00.bin'), 'rb').read()
img_beam = open('/tmp/beam_ram.bin', 'rb').read()
beam_modes = open('/tmp/beam_modes.bin', 'rb').read()

def pay(n):
    return open(os.path.join(ROOT, f'org_prg/{n}'), 'rb').read()[2:]

def lit_page(pos, limit=None):
    """Decode one LIT page at STREAM[pos] -> (bytes, newpos) or None."""
    if pos >= len(STREAM):
        return None
    esc = STREAM[pos]; pos += 1; out = bytearray()
    while len(out) < 256:
        if pos >= len(STREAM):
            return None
        if limit is not None and pos > limit:
            return None
        b = STREAM[pos]; pos += 1
        if b == esc:
            if pos + 1 >= len(STREAM):
                return None
            cnt = STREAM[pos]; val = STREAM[pos + 1]; pos += 2
            k = cnt if cnt > 0 else 257
            for _ in range(k):
                if len(out) >= 256:
                    break
                out.append(val)
        else:
            out.append(b)
    return bytes(out), pos

def decode_page(pos, mode, limit=None):
    if mode == 'R':
        if pos + 256 > len(STREAM):
            return None
        return STREAM[pos:pos + 256], pos + 256
    return lit_page(pos, limit)

# --- bounds from beam3 modes ---
bounds = {}
p = 47
for pg in range(254):
    bounds[pg] = p
    if beam_modes[pg:pg + 1] == b'R':
        p += 256
    else:
        _, p = lit_page(p)
bounds[254] = p
assert bounds[254] == len(STREAM), (bounds[254], len(STREAM))
print(f'stream bounds ok: end={bounds[254]}')

def seg_beam(name, pg0, pg1, dest, end_pinned=True, width=6000):
    """Beam pages pg0..pg1-1 from bounds[pg0] to bounds[pg1], scored vs boot RAM at dest."""
    s0, s1 = bounds[pg0], bounds[pg1]
    cand = {s0: (0, b'')}
    for pg in range(pg0, pg1):
        want = boot[dest + (pg - pg0) * 256: dest + (pg - pg0 + 1) * 256]
        new = {}
        for pos, (sc, md) in cand.items():
            r = decode_page(pos, 'R', s1)
            if r and r[1] <= s1:
                out, npos = r
                nsc = sc + sum(1 for a, b in zip(out, want) if a != b)
                if npos not in new or nsc < new[npos][0]:
                    new[npos] = (nsc, md + b'R')
            r = lit_page(pos, s1)
            if r and r[1] <= s1:
                out, npos = r
                nsc = sc + sum(1 for a, b in zip(out, want) if a != b)
                if npos not in new or nsc < new[npos][0]:
                    new[npos] = (nsc, md + b'L')
        if not new:
            print(f'  {name}: DIED at page {pg}')
            return None
        items = sorted(new.items(), key=lambda kv: kv[1][0])
        keep = dict(items[:width])
        buckets = {}
        for pos, (sc_md) in items:
            bk = pos // 128
            if bk not in buckets or sc_md[0] < buckets[bk][1][0]:
                buckets[bk] = (pos, sc_md)
        for pos, sc_md in buckets.values():
            keep[pos] = sc_md
        cand = keep
    finals = [(pos, sc_md) for pos, sc_md in cand.items() if not end_pinned or pos == s1]
    if not finals:
        print(f'  {name}: no state at pinned end {s1}; closest: {sorted(cand)[:6]}')
        return None
    pos, (sc, md) = min(finals, key=lambda kv: kv[1][0])
    # re-decode
    out = bytearray(); q = s0
    for m in md:
        page, q = decode_page(q, chr(m))
        out += page
    print(f'  {name}: pages {pg0}-{pg1-1} modes={md.decode()} boot_mismatches={sc}/{len(out)}')
    return bytes(out), md

def gap_unique(name, pg0, pg1, dest):
    """All mode paths from bounds[pg0] to bounds[pg1]; return the unique one's bytes."""
    s0, s1 = bounds[pg0], bounds[pg1]
    states = {s0: b''}
    for pg in range(pg0, pg1):
        new = {}
        for pos, md in states.items():
            r = decode_page(pos, 'R', s1)
            if r and r[1] <= s1 and r[1] not in new:
                new[r[1]] = md + b'R'
            r = lit_page(pos, s1)
            if r and r[1] <= s1 and r[1] not in new:
                new[r[1]] = md + b'L'
        states = new
    if s1 not in states:
        print(f'  {name}: no pinned path')
        return None
    md = states[s1]
    out = bytearray(); q = s0
    for m in md:
        page, q = decode_page(q, chr(m))
        out += page
    mm = sum(1 for a, b in zip(bytes(out), boot[dest:dest + len(out)]) if a != b)
    print(f'  {name}: unique modes={md.decode()} boot_mismatches={mm}/{len(out)}')
    return bytes(out), md

img = bytearray(img_beam)
final_modes = bytearray(beam_modes)

def apply(pg0, pg1, dest, res):
    if res is None:
        print(f'  !! segment pages {pg0}-{pg1-1} NOT applied, keeping beam3 bytes')
        return
    out, md = res
    img[dest:dest + len(out)] = out
    for i, m in enumerate(md):
        final_modes[pg0 + i] = m

# control: 1.PRG page0 at bounds[214]
r_raw = decode_page(bounds[214], 'R')
r_lit = lit_page(bounds[214])
print('control 1.PRG@bounds214 RAW match:', r_raw and r_raw[0] == pay('1.PRG')[:256],
      ' LIT match:', r_lit and r_lit[0] == pay('1.PRG')[:256])

print('head pages0-5:')
apply(0, 6, 0x0200, gap_unique('head', 0, 6, 0x0200))

print('$4C00 pages74-77:')
apply(74, 78, 0x4C00, gap_unique('gY', 74, 78, 0x4C00))

print('6 pages6-32 (beam vs boot):')
apply(6, 33, 0x0800, seg_beam('six', 6, 33, 0x0800))

print('A pages94-125 (radar template):')
apply(94, 126, 0x6000, seg_beam('A', 94, 126, 0x6000))

print('I page126:')
apply(126, 127, 0x8000, seg_beam('I', 126, 127, 0x8000))

print('T pages127-131:')
apply(127, 132, 0x8100, seg_beam('T', 127, 132, 0x8100))

print('K pages132-147:')
apply(132, 148, 0x8600, seg_beam('K', 132, 148, 0x8600))

print('N pages190-196:')
apply(190, 197, 0xC000, seg_beam('N', 190, 197, 0xC000))

print('midN pages197-198:')
apply(197, 199, 0xC700, seg_beam('midN', 197, 199, 0xC700))

print('gN pages199-205:')
apply(199, 206, 0xC900, seg_beam('gN', 199, 206, 0xC900))

print('B pages222-253:')
apply(222, 254, 0xE000, seg_beam('B', 222, 254, 0xE000))

open('/tmp/tape_image_final.bin', 'wb').write(bytes(img))
open('/tmp/tape_modes_final.bin', 'wb').write(bytes(final_modes))

# --- verification ---
total_mm = sum(1 for a, b in zip(img[0x200:], boot[0x200:]) if a != b)
print(f'\nFINAL vs boot RAM: {total_mm} mismatched bytes in $0200-$FFFF')
bad_pages = []
for pg in range(254):
    a = 0x200 + pg * 256
    mm = sum(1 for x, y in zip(img[a:a + 256], boot[a:a + 256]) if x != y)
    if mm:
        bad_pages.append((pg, a, mm))
print('pages differing from boot RAM:', bad_pages)

print('\nDisk parts in final image:')
for fn in sorted(os.listdir(os.path.join(ROOT, 'org_prg'))):
    if not fn.upper().endswith('.PRG'):
        continue
    p = pay(fn)
    if not p:
        continue
    idx = bytes(img).find(p[:48], 0x200)
    if idx < 0:
        idx = bytes(img).find(p[:16], 0x200)
    if idx < 0:
        print(f'  {fn:16s} len={len(p):5d} NOT PRESENT as contiguous block')
        continue
    seg = bytes(img[idx:idx + len(p)])
    mm = [i for i, (a, b) in enumerate(zip(seg, p)) if a != b]
    print(f'  {fn:16s} len={len(p):5d} image@${idx:04X} mismatches={len(mm)}'
          + (f' first={[hex(i) for i in mm[:8]]}' if mm else ''))
