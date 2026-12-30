#!/usr/bin/env python3
"""
Extract individual sprites from Kennedy Approach C64
Based on Locomotion's approach - each sprite separately with artifact comparison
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

def extract_sprite_at_address(data, load_addr, address):
    """Extract a single sprite at specific address"""
    offset = address - load_addr
    if offset < 0 or offset + 64 > len(data):
        return None

    sprite_data = data[offset:offset+64]

    # Validate sprite data
    unique_bytes = len(set(sprite_data))
    if unique_bytes < 2:  # All same byte
        return None

    return {
        'address': address,
        'data': list(sprite_data),
        'size': 64
    }

def find_sprite_addresses(data, load_addr):
    """Find likely sprite addresses in PRG data"""
    addresses = []

    # Look for sprite pointers in code
    for i in range(len(data) - 3):
        if data[i] == 0x8D:  # STA abs
            addr = data[i+1] | (data[i+2] << 8)
            if 0x2000 <= addr <= 0x3FFF:  # Common sprite area
                addresses.append(addr)

    # Look for sprite data patterns
    for i in range(0, len(data) - 64, 64):
        chunk = data[i:i+64]
        unique_bytes = len(set(chunk))

        # Good sprite data has 2-60 unique bytes
        if 2 <= unique_bytes <= 60:
            addresses.append(load_addr + i)

    return sorted(set(addresses))

def render_sprite_to_ascii(sprite_data):
    """Render sprite data to ASCII for artifact comparison"""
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

def analyze_sprite_artifacts(sprite_data, address):
    """Analyze sprite for artifacts"""
    # Check for common C64 sprite patterns
    artifacts = []

    # Check for solid blocks (might be corruption)
    solid_rows = 0
    for row in range(21):
        row_bits = 0
        for col in range(24):
            byte_idx = row * 3 + col // 8
            bit_idx = 7 - (col % 8)
            if byte_idx < len(sprite_data):
                bit = (sprite_data[byte_idx] >> bit_idx) & 1
                row_bits += bit

        if row_bits == 24:  # All pixels set
            solid_rows += 1

    if solid_rows > 10:
        artifacts.append(f"Too many solid rows: {solid_rows}")

    # Check for repetitive patterns
    patterns = {}
    for row in range(21):
        row_data = []
        for col in range(24):
            byte_idx = row * 3 + col // 8
            bit_idx = 7 - (col % 8)
            if byte_idx < len(sprite_data):
                bit = (sprite_data[byte_idx] >> bit_idx) & 1
                row_data.append(bit)

        row_str = ''.join(str(b) for b in row_data)
        patterns[row_str] = patterns.get(row_str, 0) + 1

    repetitive_rows = sum(1 for count in patterns.values() if count > 3)
    if repetitive_rows > 5:
        artifacts.append(f"Too many repetitive rows: {repetitive_rows}")

    return artifacts

def extract_all_individual_sprites():
    """Extract all individual sprites with artifact analysis"""
    print("Extracting Individual Sprites from Kennedy Approach C64")
    print("=" * 60)

    root = Path('/home/user/kennedyapproach/org_prg')

    # Files that likely contain sprites
    sprite_files = ['K.PRG', 'W.PRG', 'STEALTH.PRG', 'V.PRG', 'J.PRG', 'X.PRG']

    all_sprites = []

    for filename in sprite_files:
        prg_path = root / filename
        if not prg_path.exists():
            continue

        load_addr, data = read_prg(prg_path)
        if not data:
            continue

        print(f"\nAnalyzing {filename}...")
        print(f"Load Address: ${load_addr:04X}")
        print(f"Size: {len(data)} bytes")

        # Find sprite addresses
        addresses = find_sprite_addresses(data, load_addr)
        print(f"Found {len(addresses)} potential sprite addresses")

        # Extract each sprite individually
        for i, address in enumerate(addresses[:20]):  # Limit to first 20 for analysis
            sprite = extract_sprite_at_address(data, load_addr, address)
            if not sprite:
                continue

            # Analyze artifacts
            artifacts = analyze_sprite_artifacts(sprite['data'], address)

            sprite_info = {
                'id': len(all_sprites) + 1,
                'source_file': filename,
                'address': address,
                'data': sprite['data'],
                'artifacts': artifacts
            }

            all_sprites.append(sprite_info)

            # Print sprite info
            print(f"\nSprite {i+1} at ${address:04X}:")
            if artifacts:
                print(f"  Artifacts: {', '.join(artifacts)}")
            else:
                print("  No artifacts detected")

            # Show ASCII representation
            ascii_art = render_sprite_to_ascii(sprite['data'])
            print("  ASCII:")
            for line in ascii_art.split('\n'):
                print(f"    {line}")

    # Save all sprites
    output_path = Path('/home/user/kennedyapproach/game/src/data/c64SpritesIndividual.json')
    output_path.write_text(json.dumps(all_sprites, indent=2))
    print(f"\nSaved {len(all_sprites)} individual sprites to: {output_path}")

    # Generate TypeScript file
    ts_output = []
    ts_output.append("// Generated by extract_individual_sprites.py")
    ts_output.append("// Individual C64 sprites with artifact analysis")
    ts_output.append("")
    ts_output.append("export const C64_SPRITES_INDIVIDUAL = {")
    ts_output.append(f"  sprites: {json.dumps(all_sprites)},")
    ts_output.append("} as const;")
    ts_output.append("")

    ts_path = Path('/home/user/kennedyapproach/game/src/data/c64SpritesIndividual.ts')
    ts_path.write_text('\n'.join(ts_output))
    print(f"TypeScript file saved to: {ts_path}")

if __name__ == '__main__':
    extract_all_individual_sprites()
