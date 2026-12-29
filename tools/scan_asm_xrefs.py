#!/usr/bin/env python3
"""
scan_asm_xrefs.py — Kennedy Approach cross-file reference map.

Every analysis/*.asm is parsed into a memory image. For each absolute
operand (3-byte instructions) found in CODE, report which file's load
range it targets. This reveals the overlay/segment structure of the game
disk: who executes into whom, and who reads whose data tables.

Also reports, per file, the referenced target ranges (first/last address)
so data tables can be dumped from the right source file.
"""

import re
from pathlib import Path
from collections import defaultdict

REPO = Path(__file__).resolve().parent.parent
ASM_DIR = REPO / 'analysis'

LINE_RE = re.compile(
    r'^\s*(?P<addr>[0-9A-Fa-f]{4}):\s+(?P<hex>(?:[0-9A-Fa-f]{2} )*[0-9A-Fa-f]{2})\s{2,}(?P<rest>.*)$'
)


def parse(path):
    mem = {}
    instrs = []
    for line in path.read_text().splitlines():
        m = LINE_RE.match(line)
        if not m:
            continue
        a = int(m.group('addr'), 16)
        raw = bytes.fromhex(m.group('hex').replace(' ', ''))
        for i, b in enumerate(raw):
            mem[(a + i) & 0xFFFF] = b
        instrs.append((a, raw, m.group('rest').strip()))
    return mem, instrs


files = {}
for asm in sorted(ASM_DIR.glob('*.asm')):
    mem, instrs = parse(asm)
    if mem:
        lo = min(mem)
        hi = max(mem)
        files[asm.stem] = {
            'lo': lo, 'hi': hi, 'size': hi - lo + 1,
            'mem': mem, 'instrs': instrs,
        }


def owner(addr):
    for name, f in files.items():
        if f['lo'] <= addr <= f['hi']:
            return name
    return None


SPECIAL = {
    (0x0000, 0x00FF): 'ZP',
    (0x0100, 0x01FF): 'STACK',
    (0x0200, 0x03FF): 'SYS',
    (0x0400, 0x07FF): 'SCREEN',
    (0xD000, 0xD3FF): 'VIC',
    (0xD400, 0xD7FF): 'SID',
    (0xD800, 0xDBFF): 'COLOR',
    (0xDC00, 0xDFFF): 'CIA',
    (0xE000, 0xFFFF): 'KERNAL',
}


def zone(addr):
    if owner(addr):
        return f'FILE:{owner(addr)}'
    for (lo, hi), name in SPECIAL.items():
        if lo <= addr <= hi:
            return name
    return 'FREE'


# count code-flow targets (JSR/JMP) and data reads separately
xrefs = defaultdict(lambda: defaultdict(int))   # src -> zone -> count
details = defaultdict(list)                     # src -> (zone, pc, rest)

for src, f in files.items():
    for pc, raw, rest in f['instrs']:
        mnem = rest.split()[0] if rest else ''
        if len(raw) != 3 or mnem in ('JAM', 'BRK'):
            continue
        op = raw[1] | (raw[2] << 8)
        z = zone(op)
        if z == src:
            continue
        xrefs[src][z] += 1
        if mnem in ('JSR', 'JMP') or z.startswith('FILE:'):
            details[src].append((z, pc, rest[:44]))

print('Cross-file / zone reference map (absolute operands in code):')
print(f"{'src':<18} {'targets'}")
print('-' * 100)
for src in sorted(xrefs, key=lambda s: files[s]['lo']):
    tgt = xrefs[src]
    parts = ', '.join(f'{z}:{n}' for z, n in sorted(tgt.items(), key=lambda kv: -kv[1]))
    print(f"{src:<18} {parts}")

print('\nJSR/JMP entries into other files (first 12 per source):')
for src in sorted(details):
    jsrs = [(z, pc, r) for z, pc, r in details[src] if z.startswith('FILE:')]
    if not jsrs:
        continue
    print(f'\n--- {src} -> {len(jsrs)} code/data refs into other files')
    seen = set()
    shown = 0
    for z, pc, rest in jsrs:
        key = (z, rest)
        if key in seen:
            continue
        seen.add(key)
        print(f'   ${pc:04X}: {rest}   -> {z}')
        shown += 1
        if shown >= 12:
            print('   ...')
            break
