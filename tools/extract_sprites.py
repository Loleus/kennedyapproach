#!/usr/bin/env python3
"""
Extract C64 sprites from Kennedy Approach PRG files
Based on Locomotion's approach
"""

import base64
import json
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

def extract_sprite_data(data, load_addr):
    """Extract sprite data from PRG file"""
    sprites = []

    # Look for sprite patterns (64 bytes per sprite)
    for i in range(0, len(data) - 64, 64):
        sprite_data = data[i:i+64]

        # Check if it looks like sprite data (not all zeros)
        if any(b != 0 for b in sprite_data):
            sprites.append({
                'address': load_addr + i,
                'data': sprite_data
            })

    return sprites

def render_sprite_to_ascii(sprite_data):
    """Render sprite data to ASCII for debugging"""
    lines = []
    for row in range(21):  # C64 sprites are 21 rows
        line = ''
        for col in range(24):  # 24 columns
            byte_idx = row * 3 + col // 8
            bit_idx = 7 - (col % 8)
            if byte_idx < len(sprite_data):
                bit = (sprite_data[byte_idx] >> bit_idx) & 1
                line += '#' if bit else '.'
            else:
                line += '?'
        lines.append(line)
    return '\n'.join(lines)

def analyze_sprite_patterns():
    """Analyze sprite patterns in Kennedy Approach files"""
    print("Analyzing sprite patterns in Kennedy Approach...")

    # Check main game files for sprite data
    files_to_check = ['K.PRG', 'W.PRG', 'STEALTH.PRG', 'V.PRG']

    for filename in files_to_check:
        prg_path = Path(f'/home/user/kennedyapproach/org_prg/{filename}')
        if not prg_path.exists():
            continue

        load_addr, data = read_prg(prg_path)
        if not data:
            continue

        print(f"\n{'='*60}")
        print(f"File: {filename}")
        print(f"Load Address: ${load_addr:04X}")
        print(f"Size: {len(data)} bytes")
        print(f"{'='*60}")

        # Look for sprite-like data
        sprites = extract_sprite_data(data, load_addr)

        if sprites:
            print(f"Found {len(sprites)} potential sprites")

            # Show first few sprites
            for i, sprite in enumerate(sprites[:3]):
                print(f"\nSprite {i+1} at ${sprite['address']:04X}:")
                print(render_sprite_to_ascii(sprite['data']))

        # Look for sprite pointers
        print("\nLooking for sprite pointers...")
        for i in range(len(data) - 2):
            if data[i] == 0x8D:  # STA abs
                addr = data[i+1] | (data[i+2] << 8)
                if 0xD000 <= addr <= 0xD01E:  # VIC sprite registers
                    print(f"  Sprite register access at ${load_addr + i:04X}: ${addr:04X}")

def extract_airport_sprites():
    """Extract airport-related sprites from airport files"""
    print("\nExtracting airport sprites...")

    for i in range(1, 6):
        prg_path = Path(f'/home/user/kennedyapproach/org_prg/{i}.PRG')
        if not prg_path.exists():
            continue

        load_addr, data = read_prg(prg_path)
        if not data:
            continue

        print(f"\nAirport {i} (${load_addr:04X}):")

        # Airport files are 2048 bytes (40x25*2)
        # Look for runway patterns
        for j in range(0, len(data) - 16, 16):
            chunk = data[j:j+16]
            # Check for runway-like patterns
            if chunk.count(0x2D) > 8:  # Many '-' characters
                print(f"  Runway pattern at offset {j}")

        # Look for airport structures
        for j in range(len(data) - 4):
            if data[j] == 0x20 and data[j+1] == 0x20:  # Spaces
                # Could be airport layout
                pass

def main():
    print("Kennedy Approach - Sprite Extraction Analysis")
    print("=" * 60)

    analyze_sprite_patterns()
    extract_airport_sprites()

    print("\n" + "=" * 60)
    print("Analysis complete. Check output for sprite patterns.")

if __name__ == '__main__':
    main()
