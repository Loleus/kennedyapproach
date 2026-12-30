#!/usr/bin/env python3
"""
build_ka_memory.py — assemble the 64K C64 memory image of Kennedy Approach
exactly as the decoded loaders (F.PRG, G.PRG, 6.PRG) place it.

Load scheme (decoded from BASIC):
  F: L->3800, R->D800, H->0400            (title flow)
  G: I->8000 (helpers)
     RR=255 (own header addr): K(86E0) T(8100) X(5000) N(C000) Q(02A7) W(2300)
     RR=0  (at BF):            S->C800  M->5992  P->FF40  P->7F40  O->5EFC
                               J->9800  V->6000  Y->4C00  Z->5000
     MVB copy: Z[0:1000] $5000 -> $D800   (menu colors)
     A-E -> 95A0 (airport parameter tables, own header addr)
  6.PRG per airport M: (M+48).PRG -> E000, M64K copy E000 -> D800 (colors)
  U -> C580 (demo data)

Outputs:
  analysis/memory/ka_bank.bin       64K image (all loads applied)
  analysis/memory/ka_map.json       what was loaded where (provenance)
"""
import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
PRG = REPO / 'org_prg'
OUT = REPO / 'analysis' / 'memory'
OUT.mkdir(parents=True, exist_ok=True)

mem = bytearray(65536)
provenance = []


def load(name, addr=None, verify_header=False):
    """Load PRG payload at addr (or at its header address)."""
    raw = (PRG / f'{name}.PRG').read_bytes()
    header = raw[0] | (raw[1] << 8)
    payload = raw[2:]
    target = header if verify_header or addr is None else addr
    for i, b in enumerate(payload):
        mem[(target + i) & 0xFFFF] = b
    provenance.append({
        'file': f'{name}.PRG', 'header': header, 'target': target,
        'bytes': len(payload),
    })
    print(f'{name}.PRG -> ${target:04X} ({len(payload)}B)')


def copy(src, dst, n):
    for i in range(n):
        mem[(dst + i) & 0xFFFF] = mem[(src + i) & 0xFFFF]
    provenance.append({'copy': True, 'src': src, 'dst': dst, 'bytes': n})
    print(f'copy ${src:04X} -> ${dst:04X} ({n}B)')


def main():
    # --- title flow (F.PRG) ---
    load('L')                 # 3800 font
    load('R')                 # D800 title colors
    load('H')                 # 0400 title screen

    # --- G.PRG ---
    load('I')                 # 8000 helpers
    for name in ['K', 'T', 'X', 'N', 'Q', 'W']:
        load(name)            # own header addresses
    load('S', 0xC800)
    load('M', 0x5992)
    load('P', 0xFF40)
    load('P', 0x7F40)
    load('O', 0x5EFC)
    load('J', 0x9800)
    load('V')                 # 6000
    load('Y')                 # 4C00
    load('Z', 0x5000)
    copy(0x5000, 0xD800, 1000)     # menu colors
    # G.PRG line 14515 jumps back to 14000 which RELOADS K,T,X (header addrs):
    # X.PRG at $5000 overwrites the Z scratch copy. Only the $D800 copy of Z
    # survives. Reproduce that order faithfully:
    load('X')                 # reload at header $5000

    for name in ['A', 'B', 'C', 'D', 'E']:
        load(name)            # 95A0 airport parameter tables

    # --- 6.PRG airports: 1-5 -> E000 (charset in bank3, $D018=$38) ---
    # final airport selectable; default M=1 (ATLANTA) applied last
    for n in ['1', '2', '3', '4', '5']:
        load(n, 0xE000)

    load('U', 0xC580)         # demo data

    # 6.PRG itself (BASIC at 0801)
    load('6')

    (OUT / 'ka_bank.bin').write_bytes(bytes(mem))
    (OUT / 'ka_map.json').write_text(json.dumps(provenance, indent=2))
    print(f'\nwrote {OUT}/ka_bank.bin (64K) + ka_map.json '
          f'({len(provenance)} operations)')


if __name__ == '__main__':
    main()
