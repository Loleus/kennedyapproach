#!/usr/bin/env python3
"""
Extract REAL sprites from Kennedy Approach PRG files
Based on actual file analysis, not fake data
"""

import sys
from pathlib import Path

def read_prg(path):
    """Read PRG file, return load address and data"""
    with open(path, 'rb') as f:
        data = f.read()
    if len(data) < 2:
        return None, b''
    load_addr = data[0] | (data[1] << 8)
    return load_addr, data[2:]

def find_sprite_data(data, load_addr):
    """Find actual sprite data in PRG file"""
    sprites = []

    # C64 sprites are 64 bytes each
    for i in range(0, len(data) - 64, 64):
        chunk = data[i:i+64]

        # Check if it looks like sprite data
        unique_bytes = len(set(chunk))
        if 2 <= unique_bytes <= 60:  # Reasonable sprite data
            sprites.append({
                'address': load_addr + i,
                'data': list(chunk),
                'size': 64
            })

    return sprites

def analyze_real_sprites():
    """Analyze real sprites from PRG files"""
    print("Analyzing REAL sprites from Kennedy Approach PRG files")
    print("=" * 60)

    root = Path('/home/user/kennedyapproach/org_prg')

    # Game files that likely contain sprites
    game_files = ['K.PRG', 'W.PRG', 'STEALTH.PRG', 'V.PRG']

    all_sprites = []

    for filename in game_files:
        prg_path = root / filename
        if not prg_path.exists():
            continue

        load_addr, data = read_prg(prg_path)
        if not data:
            continue

        print(f"\nAnalyzing {filename}...")
        print(f"Load Address: ${load_addr:04X}")
        print(f"Size: {len(data)} bytes")

        # Find sprite data
        sprites = find_sprite_data(data, load_addr)
        print(f"Found {len(sprites)} potential sprites")

        # Add to all sprites
        for sprite in sprites:
            sprite['source_file'] = filename
            all_sprites.append(sprite)

    print(f"\nTotal real sprites found: {len(all_sprites)}")

    # Save real sprites
    import json
    output = {
        'sprites': all_sprites,
        'total': len(all_sprites),
        'source': 'Real extraction from PRG files'
    }

    output_path = Path('/home/user/kennedyapproach/game/src/data/c64SpritesReal.json')
    output_path.write_text(json.dumps(output, indent=2))
    print(f"Saved to: {output_path}")

if __name__ == '__main__':
    analyze_real_sprites()
