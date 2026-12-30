#!/usr/bin/env python3
"""
Analyze Kennedy Approach game logic from PRG files
Based on Locomotion's approach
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

def find_code_patterns(data, load_addr):
    """Find common 6502 code patterns"""
    patterns = []

    # Look for JMP/JSR instructions
    for i in range(len(data) - 2):
        if data[i] == 0x4C:  # JMP
            target = data[i+1] | (data[i+2] << 8)
            patterns.append((load_addr + i, 'JMP', target))
        elif data[i] == 0x20:  # JSR
            target = data[i+1] | (data[i+2] << 8)
            patterns.append((load_addr + i, 'JSR', target))

    # Look for LDA/STA to screen memory
    for i in range(len(data) - 2):
        if data[i] == 0xAD:  # LDA abs
            addr = data[i+1] | (data[i+2] << 8)
            if 0x0400 <= addr <= 0x07E7:  # Screen RAM
                patterns.append((load_addr + i, 'LDA screen', addr))
        elif data[i] == 0x8D:  # STA abs
            addr = data[i+1] | (data[i+2] << 8)
            if 0x0400 <= addr <= 0x07E7:  # Screen RAM
                patterns.append((load_addr + i, 'STA screen', addr))

    return patterns

def analyze_k_prg():
    """Analyze K.PRG - main game code"""
    print("\n" + "="*60)
    print("ANALYZING K.PRG - MAIN GAME CODE")
    print("="*60)

    load_addr, data = read_prg('/home/user/kennedyapproach/org_prg/K.PRG')
    print(f"Load Address: ${load_addr:04X}")
    print(f"Size: {len(data)} bytes")

    # Find entry points
    patterns = find_code_patterns(data, load_addr)

    print("\nCode Patterns Found:")
    for addr, pattern, target in patterns[:20]:  # First 20 patterns
        print(f"  ${addr:04X}: {pattern} ${target:04X}")

    # Look for specific game logic
    print("\nLooking for game logic...")

    # Check for sprite handling
    sprite_patterns = []
    for i in range(len(data) - 3):
        if data[i] == 0x8D and 0xD000 <= (data[i+1] | (data[i+2] << 8)) <= 0xD01E:
            sprite_patterns.append(load_addr + i)

    if sprite_patterns:
        print(f"Found {len(sprite_patterns)} sprite-related instructions")

    # Check for sound
    sound_patterns = []
    for i in range(len(data) - 3):
        if data[i] == 0x8D and 0xD400 <= (data[i+1] | (data[i+2] << 8)) <= 0xD41C:
            sound_patterns.append(load_addr + i)

    if sound_patterns:
        print(f"Found {len(sound_patterns)} SID sound instructions")

    return data

def analyze_w_prg():
    """Analyze W.PRG - initialization code"""
    print("\n" + "="*60)
    print("ANALYZING W.PRG - INITIALIZATION CODE")
    print("="*60)

    load_addr, data = read_prg('/home/user/kennedyapproach/org_prg/W.PRG')
    print(f"Load Address: ${load_addr:04X}")
    print(f"Size: {len(data)} bytes")

    # Find entry point
    if len(data) >= 3 and data[0] == 0x4C:
        entry = data[1] | (data[2] << 8)
        print(f"Entry Point: JMP ${entry:04X}")

    # Look for initialization patterns
    print("\nInitialization patterns:")
    for i in range(min(100, len(data))):
        if data[i] == 0xA9:  # LDA #
            value = data[i+1] if i+1 < len(data) else 0
            print(f"  ${load_addr + i:04X}: LDA #${value:02X}")
        elif data[i] == 0xA0:  # LDY #
            value = data[i+1] if i+1 < len(data) else 0
            print(f"  ${load_addr + i:04X}: LDY #${value:02X}")

    return data

def analyze_stealth_prg():
    """Analyze STEALTH.PRG - large file"""
    print("\n" + "="*60)
    print("ANALYZING STEALTH.PRG - LARGE FILE")
    print("="*60)

    load_addr, data = read_prg('/home/user/kennedyapproach/org_prg/STEALTH.PRG')
    print(f"Load Address: ${load_addr:04X}")
    print(f"Size: {len(data)} bytes")

    # Check for BASIC program
    if len(data) > 10:
        # Look for BASIC line format
        if data[0] == 0x0B and data[1] == 0x08:
            print("Appears to be a BASIC program")
            # Try to read BASIC lines
            offset = 4  # Skip link and line number
            while offset < len(data) - 2:
                line_len = data[offset]
                if line_len == 0:
                    break
                line_data = data[offset+1:offset+line_len]
                try:
                    line_text = line_data.decode('ascii', errors='ignore')
                    if len(line_text.strip()) > 0:
                        print(f"  {line_text}")
                except:
                    pass
                offset += line_len + 1

    # Look for embedded data
    print("\nLooking for embedded data...")
    for i in range(len(data) - 100):
        # Check for screen RAM patterns
        if data[i] == 0x20 and data[i+1] == 0x20 and data[i+2] == 0x20:
            # Could be screen data
            pass

    return data

def main():
    print("Kennedy Approach - Game Logic Analysis")
    print("=" * 60)

    # Analyze main files
    k_data = analyze_k_prg()
    w_data = analyze_w_prg()
    stealth_data = analyze_stealth_prg()

    # Look for game constants
    print("\n" + "="*60)
    print("GAME CONSTANTS AND DATA")
    print("="*60)

    # Check airport data
    for i in range(1, 6):
        prg_file = f'/home/user/kennedyapproach/org_prg/{i}.PRG'
        load_addr, data = read_prg(prg_file)
        if data:
            print(f"\nAirport {i} (${load_addr:04X}):")
            # Look for runway patterns
            for j in range(len(data) - 10):
                if data[j] == 0x2D and data[j+1] == 0x2D:  # '--'
                    print(f"  Runway pattern at offset {j}")
                    break

    print("\nAnalysis complete. Check the generated .asm files for full disassembly.")

if __name__ == '__main__':
    main()
