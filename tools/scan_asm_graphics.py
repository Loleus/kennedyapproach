#!/usr/bin/env python3
"""
scan_asm_graphics.py — Kennedy Approach ASM graphics scanner.

Parses every verified analysis/*.asm listing (byte-for-byte identical to its
PRG payload) into a virtual memory image, then reports all hardware-level
graphics activity found in the CODE:

  VIC-II registers  $D000-$D3FF  (sprite pos/ctrl, charset bank, screen ctrl)
  Sprite pointers   $07F8-$07FF  (which sprite index points to which block)
  Screen RAM        $0400-$07E7  writes
  Color RAM         $D800-$DBE7  writes
  SID               $D400-$D7FF  (audio, listed separately)
  Raster/IRQ        $D012/$D011, $0314-$0317

Each (address, register) reference is attributed to the file and the exact
PC of the instruction, so the report shows REAL code sites, not guesses.
"""

import re
import sys
from pathlib import Path
from collections import defaultdict

REPO = Path(__file__).resolve().parent.parent
ASM_DIR = REPO / 'analysis'

LINE_RE = re.compile(
    r'^\s*(?P<addr>[0-9A-Fa-f]{4}):\s+(?P<hex>(?:[0-9A-Fa-f]{2} )*[0-9A-Fa-f]{2})\s{2,}(?P<rest>.*)$'
)

VIC_NAMES = {
    0x00: 'SP0X', 0x01: 'SP0Y', 0x02: 'SP1X', 0x03: 'SP1Y',
    0x04: 'SP2X', 0x05: 'SP2Y', 0x06: 'SP3X', 0x07: 'SP3Y',
    0x08: 'SP4X', 0x09: 'SP4Y', 0x0A: 'SP5X', 0x0B: 'SP5Y',
    0x0C: 'SP6X', 0x0D: 'SP6Y', 0x0E: 'SP7X', 0x0F: 'SP7Y',
    0x10: 'SPXMSB', 0x11: 'SCROLX', 0x12: 'RASTER', 0x13: 'LPX',
    0x14: 'LPY', 0x15: 'SPENA', 0x16: 'SCROLX2', 0x17: 'SPYEXP',
    0x18: 'VMCB', 0x19: 'VICINT', 0x1A: 'VICINM', 0x1B: 'BSPRI',
    0x1C: 'SPMC', 0x1D: 'SPXEXP', 0x1E: 'SPSPC', 0x1F: 'SPBPC',
    0x20: 'EXTCOL', 0x21: 'BGCOL0', 0x22: 'BGCOL1', 0x23: 'BGCOL2',
    0x24: 'BGCOL3', 0x25: 'SPMC0', 0x26: 'SPMC1', 0x27: 'SPCOL0',
    0x28: 'SPCOL1', 0x29: 'SPCOL2', 0x2A: 'SPCOL3', 0x2B: 'SPCOL4',
    0x2C: 'SPCOL5', 0x2D: 'SPCOL6', 0x2E: 'SPCOL7',
}


def parse_asm(path):
    """Parse a verified ASM listing -> {addr: byte} image + instruction list."""
    mem = {}
    instrs = []
    for line in path.read_text().splitlines():
        m = LINE_RE.match(line)
        if not m:
            continue
        addr = int(m.group('addr'), 16)
        raw = bytes.fromhex(m.group('hex').replace(' ', ''))
        for i, b in enumerate(raw):
            mem[(addr + i) & 0xFFFF] = b
        instrs.append((addr, raw, m.group('rest').strip()))
    return mem, instrs


def scan_file(asm_path):
    mem, instrs = parse_asm(asm_path)
    load_addr = min(mem) if mem else 0

    vic_reads = defaultdict(list)      # reg -> [(pc, rest)]
    vic_writes = defaultdict(list)
    sprptr_writes = []                 # (pc, rest) touching $07F8-$07FF
    screen_writes = []                 # (pc, rest) touching $0400-$07E7
    color_writes = []                  # (pc, rest) touching $D800-$DBE7
    sid_touches = 0
    raster_irqs = []

    abs_targets = set()

    for pc, raw, rest in instrs:
        mnem = rest.split()[0] if rest else ''
        # absolute operand = last 2 bytes of a 3-byte instruction
        if len(raw) == 3 and mnem not in ('JAM',):
            op = raw[1] | (raw[2] << 8)
            abs_targets.add(op)
            if 0xD000 <= op <= 0xD3FF:
                reg = op & 0x3F
                name = VIC_NAMES.get(reg, f'D0{reg:02X}')
                if mnem.startswith('ST'):
                    vic_writes[name].append((pc, rest))
                elif mnem[0] in 'LAECOD':
                    vic_reads[name].append((pc, rest))
            elif 0x07F8 <= op <= 0x07FF:
                sprptr_writes.append((pc, rest))
            elif 0x0400 <= op <= 0x07E7:
                screen_writes.append((pc, rest))
            elif 0xD800 <= op <= 0xDBE7:
                color_writes.append((pc, rest))
            elif 0xD400 <= op <= 0xD7FF:
                sid_touches += 1
            elif op in (0x0314, 0x0315, 0x0316, 0x0317):
                raster_irqs.append((pc, rest))
        # indexed zero-page access via $D0 base registers is rare; also catch
        # "STA $D000,Y" style 3-byte forms (already covered) — nothing else.

    return {
        'name': asm_path.stem,
        'load': load_addr,
        'size': len(mem),
        'vic_r': vic_reads,
        'vic_w': vic_writes,
        'sprptr': sprptr_writes,
        'screen': screen_writes,
        'color': color_writes,
        'sid': sid_touches,
        'irq': raster_irqs,
        'instrs': instrs,
        'mem': mem,
    }


def main():
    results = []
    for asm in sorted(ASM_DIR.glob('*.asm')):
        results.append(scan_file(asm))

    print(f"{'file':<18} {'load':>6} {'size':>7} | {'VIC-w':>5} {'VIC-r':>5} "
          f"{'SPptr':>5} {'SCRN':>5} {'COLR':>5} {'SID':>4} {'IRQ':>4}")
    print('-' * 78)
    for r in results:
        print(f"{r['name']:<18} ${r['load']:04X} {r['size']:>7} | "
              f"{sum(len(v) for v in r['vic_w'].values()):>5} "
              f"{sum(len(v) for v in r['vic_r'].values()):>5} "
              f"{len(r['sprptr']):>5} {len(r['screen']):>5} "
              f"{len(r['color']):>5} {r['sid']:>4} {len(r['irq']):>4}")

    # detail for files with real VIC activity
    active = [r for r in results if r['vic_w'] or r['vic_r'] or r['sprptr']]
    print(f"\n=== VIC activity detail ({len(active)} files) ===")
    for r in active:
        print(f"\n--- {r['name']}.asm (load ${r['load']:04X}) ---")
        for reg, sites in sorted(r['vic_w'].items()):
            ex = ', '.join(f'${pc:04X}' for pc, _ in sites[:4])
            print(f"  W {reg:<7} x{len(sites):<3} @ {ex}")
        for reg, sites in sorted(r['vic_r'].items()):
            ex = ', '.join(f'${pc:04X}' for pc, _ in sites[:3])
            print(f"  R {reg:<7} x{len(sites):<3} @ {ex}")
        for pc, rest in r['sprptr'][:8]:
            print(f"  SPRPTR @ ${pc:04X}: {rest}")
        for pc, rest in r['irq'][:4]:
            print(f"  IRQVEC @ ${pc:04X}: {rest}")


if __name__ == '__main__':
    main()
