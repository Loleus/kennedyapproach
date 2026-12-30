#!/usr/bin/env python3
"""
verify_asm_coverage.py — independent verifier for Kennedy Approach ASM files.

Does NOT share code with disasm_prg.py. For every org_prg/*.PRG it:
  1. parses analysis/<name>.asm with a separate, minimal parser
  2. reconstructs the byte stream from the ASM hex columns
  3. compares it byte-for-byte with the PRG payload
  4. checks every line's address = load_addr + byte offset
  5. counts leftover '???' placeholders (must be 0)

Exit code 0 = all files verified, 1 = any mismatch.
"""

import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
PRG_DIR = REPO / 'org_prg'
ASM_DIR = REPO / 'analysis'

LINE_RE = re.compile(
    r'^\s*(?P<addr>[0-9A-Fa-f]{4}):\s+(?P<hex>(?:[0-9A-Fa-f]{2} )*[0-9A-Fa-f]{2})\s{2,}(?P<rest>.*)$'
)


def verify_one(prg: Path):
    data = prg.read_bytes()
    load_addr = data[0] | (data[1] << 8)
    payload = data[2:]

    asm = ASM_DIR / (prg.stem + '.asm')
    if not asm.exists():
        return False, f'{prg.name}: MISSING ASM {asm.name}'

    recon = bytearray()
    offset = 0
    errors = []
    question_marks = 0

    for lineno, line in enumerate(asm.read_text().splitlines(), 1):
        if not line.strip():
            continue
        m = LINE_RE.match(line)
        if not m:
            errors.append(f'{asm.name}:{lineno}: unparseable line: {line!r}')
            continue

        addr = int(m.group('addr'), 16)
        hexbytes = bytes.fromhex(m.group('hex').replace(' ', ''))
        rest = m.group('rest')

        if addr != ((load_addr + offset) & 0xFFFF):
            errors.append(
                f'{asm.name}:{lineno}: addr ${addr:04X} != expected '
                f'${(load_addr + offset) & 0xFFFF:04X}'
            )
        if '???' in rest:
            question_marks += 1

        recon.extend(hexbytes)
        offset += len(hexbytes)

    if offset != len(payload):
        errors.append(
            f'{asm.name}: coverage {offset}/{len(payload)} bytes '
            f'({100.0 * offset / len(payload):.1f}%)'
        )
    elif recon != payload:
        bad = next(i for i, (a, b) in enumerate(zip(recon, payload)) if a != b)
        errors.append(
            f'{asm.name}: byte mismatch at payload offset {bad} '
            f'(ASM ${recon[bad]:02X} vs PRG ${payload[bad]:02X})'
        )

    ok = not errors and question_marks == 0
    detail = (f'{prg.name:<22} {offset:>6}/{len(payload):<6} bytes '
              f'???={question_marks} '
              + ('OK' if ok else ' | '.join(errors[:3])))
    return ok, detail


def main():
    prgs = sorted(PRG_DIR.glob('*.PRG'))
    results = [verify_one(p) for p in prgs]
    for _, detail in results:
        print(detail)
    ok_count = sum(1 for ok, _ in results if ok)
    print(f'\n{ok_count}/{len(results)} ASM files verified byte-for-byte '
          f'against PRG, 0 "???" placeholders allowed')
    sys.exit(0 if ok_count == len(results) else 1)


if __name__ == '__main__':
    main()
