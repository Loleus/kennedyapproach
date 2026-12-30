#!/usr/bin/env python3
"""
decode_basic.py — PETSCII/tokenized BASIC decoder for Kennedy Approach
loader files (F.PRG, G.PRG, 6.PRG, ACCESS CODE.PRG, 8.PRG).

Prints the full listing with line numbers; every decimal number that looks
like an address/poke value gets a $hex annotation, so the load scheme is
readable directly.
"""

import re
import sys
from pathlib import Path

# C64 BASIC V2 tokens ($80-$CB)
BASIC_TOKENS = {
    0x80: 'END', 0x81: 'FOR', 0x82: 'NEXT', 0x83: 'DATA', 0x84: 'INPUT#',
    0x85: 'INPUT', 0x86: 'DIM', 0x87: 'READ', 0x88: 'LET', 0x89: 'GOTO',
    0x8A: 'RUN', 0x8B: 'IF', 0x8C: 'RESTORE', 0x8D: 'GOSUB', 0x8E: 'RETURN',
    0x8F: 'REM', 0x90: 'STOP', 0x91: 'ON', 0x92: 'WAIT', 0x93: 'LOAD',
    0x94: 'SAVE', 0x95: 'VERIFY', 0x96: 'DEF', 0x97: 'POKE', 0x98: 'PRINT#',
    0x99: 'PRINT', 0x9A: 'CONT', 0x9B: 'LIST', 0x9C: 'CLR', 0x9D: 'CMD',
    0x9E: 'SYS', 0x9F: 'OPEN', 0xA0: 'CLOSE', 0xA1: 'GET', 0xA2: 'NEW',
    0xA3: 'TAB(', 0xA4: 'TO', 0xA5: 'FN', 0xA6: 'SPC(', 0xA7: 'THEN',
    0xA8: 'NOT', 0xA9: 'STEP', 0xAA: '+', 0xAB: '-', 0xAC: '*', 0xAD: '/',
    0xAE: '^', 0xAF: 'AND', 0xB0: 'OR', 0xB1: '>', 0xB2: '=', 0xB3: '<',
    0xB4: 'SGN', 0xB5: 'INT', 0xB6: 'ABS', 0xB7: 'USR', 0xB8: 'FRE',
    0xB9: 'POS', 0xBA: 'SQR', 0xBB: 'RND', 0xBC: 'LOG', 0xBD: 'EXP',
    0xBE: 'COS', 0xBF: 'SIN', 0xC0: 'TAN', 0xC1: 'ATN', 0xC2: 'PEEK',
    0xC3: 'LEN', 0xC4: 'STR$', 0xC5: 'VAL', 0xC6: 'ASC', 0xC7: 'CHR$',
    0xC8: 'LEFT$', 0xC9: 'RIGHT$', 0xCA: 'MID$', 0xCB: 'GO',
}


def pet_to_ascii(b):
    if 0x41 <= b <= 0x5A:
        return chr(b)
    if 0xC1 <= b <= 0xDA:
        return chr(b - 0x80)          # lowercase -> uppercase form
    if 0x20 <= b <= 0x40:
        return chr(b)
    if 0x5B <= b <= 0x5F:
        return '[]^-_'[b - 0x5B]
    if 0x60 == b:
        return ' '
    if 0xDB == b:
        return '+'
    return None


def decode(data, load):
    i = 0
    out = []
    while i + 4 <= len(data):
        ln_lo, ln_hi = data[i], data[i + 1]
        link = ln_lo | (ln_hi << 8)
        if link == 0:
            break
        lineno = data[i + 2] | (data[i + 3] << 8)
        j = i + 4
        parts = []
        in_quote = False
        numbuf = ''
        while j < len(data) and data[j] != 0:
            b = data[j]
            if b == 0x22:
                in_quote = not in_quote
                parts.append('"')
                j += 1
                continue
            if in_quote:
                c = pet_to_ascii(b)
                parts.append(c if c else f'{{{b:02X}}}')
                j += 1
                continue
            if b in BASIC_TOKENS:
                parts.append(BASIC_TOKENS[b])
                j += 1
                continue
            if 0x20 <= b <= 0x40 or b == 0x2C:
                parts.append(chr(b))
                j += 1
                continue
            c = pet_to_ascii(b)
            parts.append(c if c else f'{{{b:02X}}}')
            j += 1
        text = ''.join(parts)

        # annotate decimal addresses
        def ann(m):
            v = int(m.group(0))
            if 0x0801 <= v <= 0xFFFF and (v & 0x0FFF) != 0:
                return f'{m.group(0)}[${v:04X}]'
            if v in (53265, 53272, 53280, 53281, 53270, 56576, 56578, 648):
                return f'{m.group(0)}'
            return m.group(0)
        text = re.sub(r'\b\d{4,5}\b', ann, text)
        out.append((lineno, text))
        i += link - 1 if False else (j - 0)  # advance handled below
        # next line: j points at the terminating 0; skip it
        i = j + 1
    return out


def main():
    names = sys.argv[1:] or ['F', 'G']
    for name in names:
        p = Path(__file__).resolve().parent.parent / 'org_prg' / f'{name}.PRG'
        raw = p.read_bytes()
        load = raw[0] | raw[1] << 8
        data = raw[2:]
        print(f'\n=== {name}.PRG (load ${load:04X}) BASIC listing ===')
        for lineno, text in decode(data, load):
            print(f'{lineno:>4}  {text}')


if __name__ == '__main__':
    main()
