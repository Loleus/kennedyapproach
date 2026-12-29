#!/usr/bin/env python3
"""
extract_asm_strings.py — printable-string extractor for Kennedy Approach ASM.

Parses verified analysis/*.asm images and extracts ASCII/PETSCII strings
>= min length, with addresses. Identifies game text: commands, airport
names, menus, prompts.
"""

import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
ASM_DIR = REPO / 'analysis'

LINE_RE = re.compile(
    r'^\s*(?P<addr>[0-9A-Fa-f]{4}):\s+(?P<hex>(?:[0-9A-Fa-f]{2} )*[0-9A-Fa-f]{2})\s{2,}(?P<rest>.*)$'
)

MIN_LEN = 4


def load(path):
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
    return lo, bytes(mem[(lo + i) & 0xFFFF] for i in range(len(mem)))


def pet_to_ascii(b):
    # PETSCII letters are uppercase in 0x41-0x5A/0xC1-0xDA; map safely
    if 0x41 <= b <= 0x5A:
        return chr(b)
    if 0xC1 <= b <= 0xDA:
        return chr(b - 0x80)
    if 0x20 <= b <= 0x40:
        return chr(b)
    if 0x5B <= b <= 0x5F:
        return '[]^-_'[b - 0x5B]
    return None


def strings(data, lo, min_len=MIN_LEN):
    out = []
    cur = []
    start = 0
    for i, b in enumerate(data):
        c = pet_to_ascii(b)
        if c is not None:
            if not cur:
                start = i
            cur.append(c)
        else:
            if len(cur) >= min_len:
                out.append((lo + start, ''.join(cur)))
            cur = []
    if len(cur) >= min_len:
        out.append((lo + start, ''.join(cur)))
    return out


def main():
    names = sys.argv[1:] or [
        'T', 'K', 'W', 'X', 'V', 'J', 'M', 'N', 'O', 'H', 'S', 'Y',
        'L', 'Z', 'R', 'I', 'P', 'Q', 'G1', 'BOOT', 'ACCESS CODE',
        '8', 'F', 'G', 'A', 'B', 'C', 'D', 'E',
        'AERGER', 'ATLANT FLIGHT', 'CHAOS', 'GREG', 'JIMBUG1',
        'LYDIA', 'LYDIA I', 'U', 'YES', 'COPY-Q II',
        '1', '2', '3', '4', '5', '6', 'STEALTH', 'TRACK & FIELD',
    ]
    for name in names:
        p = ASM_DIR / f'{name}.asm'
        if not p.exists():
            continue
        lo, data = load(p)
        found = strings(data, lo)
        if not found:
            continue
        print(f'\n=== {name}.asm (${lo:04X}, {len(data)}B) — '
              f'{len(found)} strings ===')
        for addr, s in found:
            s = s.replace('\r', ' ')
            if len(s) > 72:
                s = s[:69] + '...'
            print(f'  ${addr:04X}: {s}')


if __name__ == '__main__':
    main()
