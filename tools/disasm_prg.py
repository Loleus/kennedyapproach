#!/usr/bin/env python3
"""
disasm_prg.py — full-fidelity 6502 disassembler for Kennedy Approach PRG files.

Adapted from the Locomotion toolbase (tools/dis6502.py) but modified for
Kennedy Approach:

  * complete opcode map: all 151 legal + 105 documented illegal opcodes
    (256/256 opcodes known -> the disassembler can NEVER hit an unknown
    opcode exception that would cut the listing short)
  * end-of-data handling: a multi-byte instruction that would run past the
    end of the file is emitted as .BYTE lines instead of fabricating
    operand values from out-of-range reads
  * relative branches resolved to absolute targets
  * output format identical to analysis/*.asm:
        ADDR: BB BB BB     MNEM operand
  * guarantees: disassembly always covers 100% of the PRG payload bytes,
    in order, exactly once. Nothing skipped, nothing invented.

Usage:
    python3 tools/disasm_prg.py <file.prg> [out.asm]
    python3 tools/disasm_prg.py --all        # regenerate analysis/*.asm
"""

import sys
from pathlib import Path

# ---------------------------------------------------------------------------
# opcode tables
# ---------------------------------------------------------------------------
# op -> (mnemonic, mode, length). Length is derived from mode below.

LEGAL = {
    0x00: ('BRK', 'imp'), 0x01: ('ORA', 'izx'), 0x05: ('ORA', 'zp'),
    0x06: ('ASL', 'zp'), 0x08: ('PHP', 'imp'), 0x09: ('ORA', 'imm'),
    0x0A: ('ASL', 'acc'), 0x0D: ('ORA', 'abs'), 0x0E: ('ASL', 'abs'),
    0x10: ('BPL', 'rel'), 0x11: ('ORA', 'izy'), 0x15: ('ORA', 'zpx'),
    0x16: ('ASL', 'zpx'), 0x18: ('CLC', 'imp'), 0x19: ('ORA', 'aby'),
    0x1D: ('ORA', 'abx'), 0x1E: ('ASL', 'abx'),
    0x20: ('JSR', 'abs'), 0x21: ('AND', 'izx'), 0x24: ('BIT', 'zp'),
    0x25: ('AND', 'zp'), 0x26: ('ROL', 'zp'), 0x28: ('PLP', 'imp'),
    0x29: ('AND', 'imm'), 0x2A: ('ROL', 'acc'), 0x2C: ('BIT', 'abs'),
    0x2D: ('AND', 'abs'), 0x2E: ('ROL', 'abs'),
    0x30: ('BMI', 'rel'), 0x31: ('AND', 'izy'), 0x35: ('AND', 'zpx'),
    0x36: ('ROL', 'zpx'), 0x38: ('SEC', 'imp'), 0x39: ('AND', 'aby'),
    0x3D: ('AND', 'abx'), 0x3E: ('ROL', 'abx'),
    0x40: ('RTI', 'imp'), 0x41: ('EOR', 'izx'), 0x45: ('EOR', 'zp'),
    0x46: ('LSR', 'zp'), 0x48: ('PHA', 'imp'), 0x49: ('EOR', 'imm'),
    0x4A: ('LSR', 'acc'), 0x4C: ('JMP', 'abs'), 0x4D: ('EOR', 'abs'),
    0x4E: ('LSR', 'abs'),
    0x50: ('BVC', 'rel'), 0x51: ('EOR', 'izy'), 0x55: ('EOR', 'zpx'),
    0x56: ('LSR', 'zpx'), 0x58: ('CLI', 'imp'), 0x59: ('EOR', 'aby'),
    0x5D: ('EOR', 'abx'), 0x5E: ('LSR', 'abx'),
    0x60: ('RTS', 'imp'), 0x61: ('ADC', 'izx'), 0x65: ('ADC', 'zp'),
    0x66: ('ROR', 'zp'), 0x68: ('PLA', 'imp'), 0x69: ('ADC', 'imm'),
    0x6A: ('ROR', 'acc'), 0x6C: ('JMP', 'ind'), 0x6D: ('ADC', 'abs'),
    0x6E: ('ROR', 'abs'),
    0x70: ('BVS', 'rel'), 0x71: ('ADC', 'izy'), 0x75: ('ADC', 'zpx'),
    0x76: ('ROR', 'zpx'), 0x78: ('SEI', 'imp'), 0x79: ('ADC', 'aby'),
    0x7D: ('ADC', 'abx'), 0x7E: ('ROR', 'abx'),
    0x81: ('STA', 'izx'), 0x84: ('STY', 'zp'), 0x85: ('STA', 'zp'),
    0x86: ('STX', 'zp'), 0x88: ('DEY', 'imp'), 0x8A: ('TXA', 'imp'),
    0x8C: ('STY', 'abs'), 0x8D: ('STA', 'abs'), 0x8E: ('STX', 'abs'),
    0x90: ('BCC', 'rel'), 0x91: ('STA', 'izy'), 0x94: ('STY', 'zpx'),
    0x95: ('STA', 'zpx'), 0x96: ('STX', 'zpy'), 0x98: ('TYA', 'imp'),
    0x99: ('STA', 'aby'), 0x9A: ('TXS', 'imp'), 0x9D: ('STA', 'abx'),
    0xA0: ('LDY', 'imm'), 0xA1: ('LDA', 'izx'), 0xA2: ('LDX', 'imm'),
    0xA4: ('LDY', 'zp'), 0xA5: ('LDA', 'zp'), 0xA6: ('LDX', 'zp'),
    0xA8: ('TAY', 'imp'), 0xA9: ('LDA', 'imm'), 0xAA: ('TAX', 'imp'),
    0xAC: ('LDY', 'abs'), 0xAD: ('LDA', 'abs'), 0xAE: ('LDX', 'abs'),
    0xB0: ('BCS', 'rel'), 0xB1: ('LDA', 'izy'), 0xB4: ('LDY', 'zpx'),
    0xB5: ('LDA', 'zpx'), 0xB6: ('LDX', 'zpy'), 0xB8: ('CLV', 'imp'),
    0xB9: ('LDA', 'aby'), 0xBA: ('TSX', 'imp'), 0xBC: ('LDY', 'abx'),
    0xBD: ('LDA', 'abx'), 0xBE: ('LDX', 'aby'),
    0xC0: ('CPY', 'imm'), 0xC1: ('CMP', 'izx'), 0xC4: ('CPY', 'zp'),
    0xC5: ('CMP', 'zp'), 0xC6: ('DEC', 'zp'), 0xC8: ('INY', 'imp'),
    0xC9: ('CMP', 'imm'), 0xCA: ('DEX', 'imp'), 0xCC: ('CPY', 'abs'),
    0xCD: ('CMP', 'abs'), 0xCE: ('DEC', 'abs'),
    0xD0: ('BNE', 'rel'), 0xD1: ('CMP', 'izy'), 0xD5: ('CMP', 'zpx'),
    0xD6: ('DEC', 'zpx'), 0xD8: ('CLD', 'imp'), 0xD9: ('CMP', 'aby'),
    0xDD: ('CMP', 'abx'), 0xDE: ('DEC', 'abx'),
    0xE0: ('CPX', 'imm'), 0xE1: ('SBC', 'izx'), 0xE4: ('CPX', 'zp'),
    0xE5: ('SBC', 'zp'), 0xE6: ('INC', 'zp'), 0xE8: ('INX', 'imp'),
    0xE9: ('SBC', 'imm'), 0xEA: ('NOP', 'imp'), 0xEC: ('CPX', 'abs'),
    0xED: ('SBC', 'abs'), 0xEE: ('INC', 'abs'),
    0xF0: ('BEQ', 'rel'), 0xF1: ('SBC', 'izy'), 0xF5: ('SBC', 'zpx'),
    0xF6: ('DEC', 'zpx'), 0xF8: ('SED', 'imp'), 0xF9: ('SBC', 'aby'),
    0xFD: ('SBC', 'abx'), 0xFE: ('INC', 'abx'),
}

# Documented illegal opcodes (standard VICE/nmOS names). The unstable ones
# keep their conventional names (ANE, LAS, SHA, SHX, SHY, SHS, LAX#imm).
ILLEGAL = {
    0x02: ('JAM', 'imp'), 0x03: ('SLO', 'izx'), 0x04: ('NOP', 'zp'),
    0x07: ('SLO', 'zp'), 0x0B: ('ANC', 'imm'), 0x0C: ('NOP', 'abs'),
    0x0F: ('SLO', 'abs'),
    0x12: ('JAM', 'imp'), 0x13: ('SLO', 'izy'), 0x14: ('NOP', 'zpx'),
    0x17: ('SLO', 'zpx'), 0x1A: ('NOP', 'imp'), 0x1B: ('SLO', 'aby'),
    0x1C: ('NOP', 'abx'), 0x1F: ('SLO', 'abx'),
    0x22: ('JAM', 'imp'), 0x23: ('RLA', 'izx'), 0x27: ('RLA', 'zp'),
    0x2B: ('ANC', 'imm'), 0x2F: ('RLA', 'abs'),
    0x32: ('JAM', 'imp'), 0x33: ('RLA', 'izy'), 0x34: ('NOP', 'zpx'),
    0x37: ('RLA', 'zpx'), 0x3A: ('NOP', 'imp'), 0x3B: ('RLA', 'aby'),
    0x3C: ('NOP', 'abx'), 0x3F: ('RLA', 'abx'),
    0x42: ('JAM', 'imp'), 0x43: ('SRE', 'izx'), 0x44: ('NOP', 'zp'),
    0x47: ('SRE', 'zp'), 0x4B: ('ALR', 'imm'), 0x4F: ('SRE', 'abs'),
    0x52: ('JAM', 'imp'), 0x53: ('SRE', 'izy'), 0x54: ('NOP', 'zpx'),
    0x57: ('SRE', 'zpx'), 0x5A: ('NOP', 'imp'), 0x5B: ('SRE', 'aby'),
    0x5C: ('NOP', 'abx'), 0x5F: ('SRE', 'abx'),
    0x62: ('JAM', 'imp'), 0x63: ('RRA', 'izx'), 0x64: ('NOP', 'zp'),
    0x67: ('RRA', 'zp'), 0x6B: ('ARR', 'imm'), 0x6F: ('RRA', 'abs'),
    0x72: ('JAM', 'imp'), 0x73: ('RRA', 'izy'), 0x74: ('NOP', 'zpx'),
    0x77: ('RRA', 'zpx'), 0x7A: ('NOP', 'imp'), 0x7B: ('RRA', 'aby'),
    0x7C: ('NOP', 'abx'), 0x7F: ('RRA', 'abx'),
    0x80: ('NOP', 'imm'), 0x82: ('NOP', 'imm'), 0x83: ('SAX', 'izx'),
    0x87: ('SAX', 'zp'),
    0x89: ('NOP', 'imm'), 0x8B: ('ANE', 'imm'), 0x8F: ('SAX', 'abs'),
    0x92: ('JAM', 'imp'), 0x93: ('SHA', 'izy'), 0x97: ('SAX', 'zpy'),
    0x9B: ('SHS', 'aby'), 0x9C: ('SHY', 'abx'), 0x9E: ('SHX', 'aby'),
    0x9F: ('SHA', 'aby'),
    0xA3: ('LAX', 'izx'), 0xA7: ('LAX', 'zp'), 0xAB: ('LAX', 'imm'),
    0xAF: ('LAX', 'abs'),
    0xB2: ('JAM', 'imp'), 0xB3: ('LAX', 'izy'), 0xB7: ('LAX', 'zpy'),
    0xBB: ('LAS', 'aby'), 0xBF: ('LAX', 'aby'),
    0xC2: ('NOP', 'imm'), 0xC3: ('DCP', 'izx'), 0xC7: ('DCP', 'zp'),
    0xCB: ('SBX', 'imm'), 0xCF: ('DCP', 'abs'),
    0xD2: ('JAM', 'imp'), 0xD3: ('DCP', 'izy'), 0xD4: ('NOP', 'zpx'),
    0xD7: ('DCP', 'zpx'), 0xDA: ('NOP', 'imp'), 0xDB: ('DCP', 'aby'),
    0xDC: ('NOP', 'abx'), 0xDF: ('DCP', 'abx'),
    0xE2: ('NOP', 'imm'), 0xE3: ('ISB', 'izx'), 0xE7: ('ISB', 'zp'),
    0xEB: ('SBC', 'imm'), 0xEF: ('ISB', 'abs'),
    0xF2: ('JAM', 'imp'), 0xF3: ('ISB', 'izy'), 0xF4: ('NOP', 'zpx'),
    0xF7: ('ISB', 'zpx'), 0xFA: ('NOP', 'imp'), 0xFB: ('ISB', 'aby'),
    0xFC: ('NOP', 'abx'), 0xFF: ('ISB', 'abx'),
}

MODE_LEN = {
    'imp': 1, 'acc': 1, 'imm': 2, 'zp': 2, 'zpx': 2, 'zpy': 2,
    'abs': 3, 'abx': 3, 'aby': 3, 'izx': 2, 'izy': 2, 'ind': 3, 'rel': 2,
}

OPCODES = {**LEGAL, **ILLEGAL}

assert len(OPCODES) == 256, f"opcode map incomplete: {len(OPCODES)}/256"


def read_prg(path):
    """Read a PRG file -> (load_address, payload bytes)."""
    data = Path(path).read_bytes()
    if len(data) < 2:
        raise ValueError(f"{path}: too small to be a PRG (no load address)")
    load_addr = data[0] | (data[1] << 8)
    return load_addr, data[2:]


def disassemble(data, load_addr):
    """Disassemble the whole payload. Returns list of formatted lines.

    Every payload byte is represented exactly once. If a multi-byte
    instruction would cross the end of the payload, the remaining bytes
    are emitted as .BYTE lines (never invented operands).
    """
    lines = []
    n = len(data)
    off = 0
    pc = load_addr & 0xFFFF
    while off < n:
        op = data[off]
        mnem, mode = OPCODES[op]
        size = MODE_LEN[mode]

        if off + size > n:
            # instruction would cross end of data -> dump rest as .BYTE
            while off < n:
                lines.append(
                    f'{pc:04X}: {data[off]:02X}          .BYTE ${data[off]:02X}'
                )
                off += 1
                pc = (pc + 1) & 0xFFFF
            break

        raw = data[off:off + size]
        hexs = ' '.join(f'{b:02X}' for b in raw)

        if size == 1:
            op_str = '' if mode != 'acc' else 'A'
        elif mode == 'imm':
            op_str = f'#${raw[1]:02X}'
        elif mode == 'zp':
            op_str = f'${raw[1]:02X}'
        elif mode == 'zpx':
            op_str = f'${raw[1]:02X},X'
        elif mode == 'zpy':
            op_str = f'${raw[1]:02X},Y'
        elif mode == 'izx':
            op_str = f'(${raw[1]:02X},X)'
        elif mode == 'izy':
            op_str = f'(${raw[1]:02X}),Y'
        elif mode == 'abs':
            op_str = f'${raw[1] | (raw[2] << 8):04X}'
        elif mode == 'abx':
            op_str = f'${raw[1] | (raw[2] << 8):04X},X'
        elif mode == 'aby':
            op_str = f'${raw[1] | (raw[2] << 8):04X},Y'
        elif mode == 'ind':
            op_str = f'(${raw[1] | (raw[2] << 8):04X})'
        elif mode == 'rel':
            rel = raw[1] - 256 if raw[1] > 127 else raw[1]
            op_str = f'${(pc + 2 + rel) & 0xFFFF:04X}'
        else:
            op_str = ''

        lines.append(f'{pc:04X}: {hexs:<12} {mnem:<4} {op_str}')
        off += size
        pc = (pc + size) & 0xFFFF

    return lines


def load_addr_to_asm_name(prg_path):
    return Path(prg_path).stem + '.asm'


def convert(prg_path, out_dir, quiet=False):
    """Convert one PRG -> ASM, verify 1:1 byte coverage, return stats."""
    prg_path = Path(prg_path)
    out_dir = Path(out_dir)
    load_addr, data = read_prg(prg_path)
    lines = disassemble(data, load_addr)

    out_path = out_dir / load_addr_to_asm_name(prg_path)
    out_path.write_text('\n'.join(lines) + '\n')

    # --- self-verification: re-parse the ASM and reconstruct the payload ---
    recon = bytearray()
    addrs = []
    for ln in lines:
        head = ln.split(':', 1)[0].strip()
        addrs.append(int(head, 16))
        bytefield = ln[6:18].strip()
        if not bytefield:  # shouldn't happen
            raise AssertionError(f'{out_path.name}: line without bytes: {ln}')
        recon.extend(int(h, 16) for h in bytefield.split(' ') if h)

    ok_bytes = bytes(recon) == data
    # line i starts at payload offset = sum of bytes emitted by lines < i
    ok_addrs = True
    off = 0
    for a, ln in zip(addrs, lines):
        if a != ((load_addr + off) & 0xFFFF):
            ok_addrs = False
            break
        n_b = len(ln[6:18].strip().split(' '))
        off += n_b
    covered = len(recon)
    status = 'OK' if (ok_bytes and ok_addrs and covered == len(data)) \
        else 'FAIL'
    if not quiet:
        print(f'{prg_path.name:<22} load=${load_addr:04X} '
              f'bytes={len(data):>6} asm_lines={len(lines):>6} '
              f'covered={covered:>6} {status}')
    return {
        'name': prg_path.name,
        'load_addr': load_addr,
        'bytes': len(data),
        'covered': covered,
        'status': status,
        'out': str(out_path),
    }


def main(argv):
    repo = Path(__file__).resolve().parent.parent
    prg_dir = repo / 'org_prg'
    out_dir = repo / 'analysis'

    if argv and argv[0] != '--all':
        src = Path(argv[0])
        out = Path(argv[1]) if len(argv) > 1 else out_dir
        stats = convert(src, out)
        sys.exit(0 if stats['status'] == 'OK' else 1)

    if not argv or argv[0] == '--all':
        prgs = sorted(prg_dir.glob('*.PRG'))
        print(f'Converting {len(prgs)} PRG files -> {out_dir}/')
        print(f"{'file':<22} {'load':>8} {'bytes':>7} {'lines':>7} "
              f"{'cover':>7}  status")
        results = [convert(p, out_dir, quiet=True) for p in prgs]
        for r in results:
            print(f"{r['name']:<22} ${r['load_addr']:04X}  "
                  f"{r['bytes']:>6}  {len(open(r['out']).readlines()):>6}  "
                  f"{r['covered']:>6}  {r['status']}")
        bad = [r for r in results if r['status'] != 'OK']
        print(f'\n{len(results) - len(bad)}/{len(results)} files OK, '
              f'{len(bad)} FAILED')
        sys.exit(1 if bad else 0)


if __name__ == '__main__':
    main(sys.argv[1:])
