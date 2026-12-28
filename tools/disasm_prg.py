#!/usr/bin/env python3
"""
Full PRG disassembler for Kennedy Approach
Analyzes all PRG files and generates assembly listing
"""

import sys
from pathlib import Path

# Add tools to path
sys.path.insert(0, str(Path(__file__).parent))

def read_prg(path):
    """Read PRG file, return load address and data"""
    with open(path, 'rb') as f:
        data = f.read()
    if len(data) < 2:
        return None, b''
    load_addr = data[0] | (data[1] << 8)
    return load_addr, data[2:]

def disassemble_6502(data, load_addr, start=0, length=None):
    """Disassemble 6502 code from PRG data"""
    if length is None:
        length = len(data)

    # 6502 opcode table (simplified)
    opcodes = {
        0x00: ('BRK', 'imp'),
        0x01: ('ORA', 'izx'),
        0x05: ('ORA', 'zp'),
        0x06: ('ASL', 'zp'),
        0x08: ('PHP', 'imp'),
        0x09: ('ORA', 'imm'),
        0x0A: ('ASL', 'acc'),
        0x0D: ('ORA', 'abs'),
        0x0E: ('ASL', 'abs'),
        0x10: ('BPL', 'rel'),
        0x11: ('ORA', 'izy'),
        0x15: ('ORA', 'zpx'),
        0x16: ('ASL', 'zpx'),
        0x18: ('CLC', 'imp'),
        0x19: ('ORA', 'aby'),
        0x1D: ('ORA', 'abx'),
        0x1E: ('ASL', 'abx'),
        0x20: ('JSR', 'abs'),
        0x21: ('AND', 'izx'),
        0x24: ('BIT', 'zp'),
        0x25: ('AND', 'zp'),
        0x26: ('ROL', 'zp'),
        0x28: ('PLP', 'imp'),
        0x29: ('AND', 'imm'),
        0x2A: ('ROL', 'acc'),
        0x2C: ('BIT', 'abs'),
        0x2D: ('AND', 'abs'),
        0x2E: ('ROL', 'abs'),
        0x30: ('BMI', 'rel'),
        0x31: ('AND', 'izy'),
        0x35: ('AND', 'zpx'),
        0x36: ('ROL', 'zpx'),
        0x38: ('SEC', 'imp'),
        0x39: ('AND', 'aby'),
        0x3D: ('AND', 'abx'),
        0x3E: ('ROL', 'abx'),
        0x40: ('RTI', 'imp'),
        0x41: ('EOR', 'izx'),
        0x45: ('EOR', 'zp'),
        0x46: ('LSR', 'zp'),
        0x48: ('PHA', 'imp'),
        0x49: ('EOR', 'imm'),
        0x4A: ('LSR', 'acc'),
        0x4C: ('JMP', 'abs'),
        0x4D: ('EOR', 'abs'),
        0x4E: ('LSR', 'abs'),
        0x50: ('BVC', 'rel'),
        0x51: ('EOR', 'izy'),
        0x55: ('EOR', 'zpx'),
        0x56: ('LSR', 'zpx'),
        0x58: ('CLI', 'imp'),
        0x59: ('EOR', 'aby'),
        0x5D: ('EOR', 'abx'),
        0x5E: ('LSR', 'abx'),
        0x60: ('RTS', 'imp'),
        0x61: ('ADC', 'izx'),
        0x65: ('ADC', 'zp'),
        0x66: ('ROR', 'zp'),
        0x68: ('PLA', 'imp'),
        0x69: ('ADC', 'imm'),
        0x6A: ('ROR', 'acc'),
        0x6C: ('JMP', 'ind'),
        0x6D: ('ADC', 'abs'),
        0x6E: ('ROR', 'abs'),
        0x70: ('BVS', 'rel'),
        0x71: ('ADC', 'izy'),
        0x75: ('ADC', 'zpx'),
        0x76: ('ROR', 'zpx'),
        0x78: ('SEI', 'imp'),
        0x79: ('ADC', 'aby'),
        0x7D: ('ADC', 'abx'),
        0x7E: ('ROR', 'abx'),
        0x81: ('STA', 'izx'),
        0x84: ('STY', 'zp'),
        0x85: ('STA', 'zp'),
        0x86: ('STX', 'zp'),
        0x88: ('DEY', 'imp'),
        0x8A: ('TXA', 'imp'),
        0x8C: ('STY', 'abs'),
        0x8D: ('STA', 'abs'),
        0x8E: ('STX', 'abs'),
        0x90: ('BCC', 'rel'),
        0x91: ('STA', 'izy'),
        0x94: ('STY', 'zpx'),
        0x95: ('STA', 'zpx'),
        0x96: ('STX', 'zpy'),
        0x98: ('TYA', 'imp'),
        0x99: ('STA', 'aby'),
        0x9A: ('TXS', 'imp'),
        0x9D: ('STA', 'abx'),
        0xA0: ('LDY', 'imm'),
        0xA1: ('LDA', 'izx'),
        0xA2: ('LDX', 'imm'),
        0xA4: ('LDY', 'zp'),
        0xA5: ('LDA', 'zp'),
        0xA6: ('LDX', 'zp'),
        0xA8: ('TAY', 'imp'),
        0xA9: ('LDA', 'imm'),
        0xAA: ('TAX', 'imp'),
        0xAC: ('LDY', 'abs'),
        0xAD: ('LDA', 'abs'),
        0xAE: ('LDX', 'abs'),
        0xB0: ('BCS', 'rel'),
        0xB1: ('LDA', 'izy'),
        0xB4: ('LDY', 'zpx'),
        0xB5: ('LDA', 'zpx'),
        0xB6: ('LDX', 'zpy'),
        0xB8: ('CLV', 'imp'),
        0xB9: ('LDA', 'aby'),
        0xBA: ('TSX', 'imp'),
        0xBC: ('LDY', 'abx'),
        0xBD: ('LDA', 'abx'),
        0xBE: ('LDX', 'aby'),
        0xC0: ('CPY', 'imm'),
        0xC1: ('CMP', 'izx'),
        0xC4: ('CPY', 'zp'),
        0xC5: ('CMP', 'zp'),
        0xC6: ('DEC', 'zp'),
        0xC8: ('INY', 'imp'),
        0xC9: ('CMP', 'imm'),
        0xCA: ('DEX', 'imp'),
        0xCC: ('CPY', 'abs'),
        0xCD: ('CMP', 'abs'),
        0xCE: ('DEC', 'abs'),
        0xD0: ('BNE', 'rel'),
        0xD1: ('CMP', 'izy'),
        0xD5: ('CMP', 'zpx'),
        0xD6: ('DEC', 'zpx'),
        0xD8: ('CLD', 'imp'),
        0xD9: ('CMP', 'aby'),
        0xDD: ('CMP', 'abx'),
        0xDE: ('DEC', 'abx'),
        0xE0: ('CPX', 'imm'),
        0xE1: ('SBC', 'izx'),
        0xE4: ('CPX', 'zp'),
        0xE5: ('SBC', 'zp'),
        0xE6: ('INC', 'zp'),
        0xE8: ('INX', 'imp'),
        0xE9: ('SBC', 'imm'),
        0xEA: ('NOP', 'imp'),
        0xEC: ('CPX', 'abs'),
        0xED: ('SBC', 'abs'),
        0xEE: ('INC', 'abs'),
        0xF0: ('BEQ', 'rel'),
        0xF1: ('SBC', 'izy'),
        0xF5: ('SBC', 'zpx'),
        0xF6: ('INC', 'zpx'),
        0xF8: ('SED', 'imp'),
        0xF9: ('SBC', 'aby'),
        0xFD: ('SBC', 'abx'),
        0xFE: ('INC', 'abx'),
    }

    # Addressing mode sizes
    mode_sizes = {
        'imp': 1, 'acc': 1, 'imm': 2, 'zp': 2, 'zpx': 2, 'zpy': 2,
        'abs': 3, 'abx': 3, 'aby': 3, 'izx': 2, 'izy': 2, 'ind': 3, 'rel': 2
    }

    lines = []
    pc = load_addr + start
    offset = start

    while offset < start + length:
        if offset >= len(data):
            break

        opcode = data[offset]
        mnemonic, mode = opcodes.get(opcode, ('???', 'imp'))

        size = mode_sizes.get(mode, 1)
        operand = data[offset+1:offset+size] if size > 1 else b''

        # Format operand
        if mode == 'imm':
            op_str = f'#${operand[0]:02X}' if len(operand) > 0 else ''
        elif mode in ('zp', 'zpx', 'zpy'):
            addr = operand[0] if len(operand) > 0 else 0
            if mode == 'zpx':
                op_str = f'${addr:02X},X'
            elif mode == 'zpy':
                op_str = f'${addr:02X},Y'
            else:
                op_str = f'${addr:02X}'
        elif mode in ('abs', 'abx', 'aby', 'ind'):
            addr = (operand[1] << 8) | operand[0] if len(operand) >= 2 else 0
            if mode == 'abx':
                op_str = f'${addr:04X},X'
            elif mode == 'aby':
                op_str = f'${addr:04X},Y'
            elif mode == 'ind':
                op_str = f'(${addr:04X})'
            else:
                op_str = f'${addr:04X}'
        elif mode == 'rel':
            rel = operand[0] if len(operand) > 0 else 0
            if rel > 127:
                rel -= 256
            target = (pc + 2 + rel) & 0xFFFF
            op_str = f'${target:04X}'
        elif mode == 'izx':
            op_str = f'(${operand[0]:02X},X)' if len(operand) > 0 else ''
        elif mode == 'izy':
            op_str = f'(${operand[0]:02X}),Y' if len(operand) > 0 else ''
        else:
            op_str = ''

        # Format line
        hex_bytes = ' '.join(f'{b:02X}' for b in data[offset:offset+size])
        line = f'{pc:04X}: {hex_bytes:<12} {mnemonic:<4} {op_str}'
        lines.append(line)

        pc += size
        offset += size

    return '\n'.join(lines)

def analyze_prg_file(prg_path):
    """Analyze a single PRG file"""
    load_addr, data = read_prg(prg_path)

    if load_addr is None:
        return None

    print(f"\n{'='*60}")
    print(f"File: {prg_path.name}")
    print(f"Load Address: ${load_addr:04X}")
    print(f"Size: {len(data)} bytes")
    print(f"{'='*60}")

    # Check if it looks like code or data
    if len(data) > 100:
        # Try to disassemble first 50 bytes
        disasm = disassemble_6502(data, load_addr, 0, min(50, len(data)))
        print("First 50 bytes disassembly:")
        print(disasm)

        # Check for common patterns
        if b'KENNEDY' in data or b'APPROACH' in data:
            print("\n*** Contains 'KENNEDY' or 'APPROACH' text ***")
        if b'ATLANT' in data or b'DFW' in data or b'DEN' in data:
            print("\n*** Contains airport codes ***")

    return {
        'name': prg_path.name,
        'load_addr': load_addr,
        'size': len(data),
        'data': data
    }

def main():
    root = Path('/home/user/kennedyapproach/org_prg')

    print("Kennedy Approach PRG Analysis")
    print("=" * 60)

    # Analyze all PRG files
    prg_files = sorted(root.glob('*.PRG'))

    for prg_file in prg_files:
        info = analyze_prg_file(prg_file)
        if info:
            # Save disassembly for important files
            if info['size'] > 500:  # Larger files likely contain code
                disasm = disassemble_6502(info['data'], info['load_addr'])
                disasm_path = Path(f'/home/user/kennedyapproach/analysis/{prg_file.stem}.asm')
                disasm_path.parent.mkdir(exist_ok=True)
                disasm_path.write_text(disasm)
                print(f"\nFull disassembly saved to: {disasm_path}")

if __name__ == '__main__':
    main()
