#!/usr/bin/env python3
"""
Complete graphics extraction from Kennedy Approach C64 PRG files
Based on Locomotion's comprehensive approach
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

def extract_all_sprites(data, load_addr):
    """Extract ALL sprites from PRG data"""
    sprites = []

    # C64 sprites are 64 bytes each (24x21 pixels)
    for i in range(0, len(data) - 64, 64):
        sprite_data = data[i:i+64]

        # Check if it looks like sprite data (not all zeros or all ones)
        unique_bytes = len(set(sprite_data))
        if 2 <= unique_bytes <= 60:  # Reasonable sprite data
            sprites.append({
                'address': load_addr + i,
                'data': list(sprite_data),
                'size': len(sprite_data)
            })

    return sprites

def extract_screen_data(data, load_addr):
    """Extract screen RAM data"""
    if load_addr == 0x0400:
        return {
            'address': load_addr,
            'data': list(data[:1024]),  # 40x25 characters
            'size': 1024
        }
    return None

def extract_charset_data(data, load_addr):
    """Extract charset data"""
    if load_addr == 0x3800:
        return {
            'address': load_addr,
            'data': list(data[:2048]),  # 256 chars * 8 bytes
            'size': 2048
        }
    return None

def extract_bitmap_data(data, load_addr):
    """Extract bitmap data"""
    if load_addr == 0x6000:
        return {
            'address': load_addr,
            'data': list(data[:8192]),  # 320x200 1bpp
            'size': 8192
        }
    return None

def extract_airport_data(data, load_addr):
    """Extract airport map data"""
    if load_addr == 0x4800:
        return {
            'address': load_addr,
            'data': list(data[:2048]),  # 40x25*2 bytes
            'size': 2048
        }
    return None

def analyze_file_completely(prg_path):
    """Completely analyze a PRG file for all graphics data"""
    load_addr, data = read_prg(prg_path)
    if not data:
        return None

    analysis = {
        'filename': prg_path.name,
        'load_address': load_addr,
        'size': len(data),
        'sprites': [],
        'screen': None,
        'charset': None,
        'bitmap': None,
        'airport': None
    }

    # Extract all types of data
    analysis['sprites'] = extract_all_sprites(data, load_addr)
    analysis['screen'] = extract_screen_data(data, load_addr)
    analysis['charset'] = extract_charset_data(data, load_addr)
    analysis['bitmap'] = extract_bitmap_data(data, load_addr)
    analysis['airport'] = extract_airport_data(data, load_addr)

    return analysis

def generate_graphics_data(all_analyses):
    """Generate complete graphics data structure"""
    graphics_data = {
        'sprites': [],
        'screens': [],
        'charsets': [],
        'bitmaps': [],
        'airports': []
    }

    for analysis in all_analyses:
        if not analysis:
            continue

        # Add sprites
        for sprite in analysis['sprites']:
            graphics_data['sprites'].append({
                'id': len(graphics_data['sprites']) + 1,
                'source_file': analysis['filename'],
                'address': sprite['address'],
                'data': sprite['data']
            })

        # Add other data types
        if analysis['screen']:
            graphics_data['screens'].append({
                'source_file': analysis['filename'],
                'address': analysis['screen']['address'],
                'data': analysis['screen']['data']
            })

        if analysis['charset']:
            graphics_data['charsets'].append({
                'source_file': analysis['filename'],
                'address': analysis['charset']['address'],
                'data': analysis['charset']['data']
            })

        if analysis['bitmap']:
            graphics_data['bitmaps'].append({
                'source_file': analysis['filename'],
                'address': analysis['bitmap']['address'],
                'data': analysis['bitmap']['data']
            })

        if analysis['airport']:
            graphics_data['airports'].append({
                'source_file': analysis['filename'],
                'address': analysis['airport']['address'],
                'data': analysis['airport']['data']
            })

    return graphics_data

def main():
    print("Complete Graphics Extraction from Kennedy Approach C64")
    print("=" * 60)

    root = Path('/home/user/kennedyapproach/org_prg')

    # Analyze all PRG files
    prg_files = sorted(root.glob('*.PRG'))
    all_analyses = []

    for prg_file in prg_files:
        print(f"Analyzing {prg_file.name}...")
        analysis = analyze_file_completely(prg_file)
        if analysis:
            all_analyses.append(analysis)

            # Print summary
            print(f"  Load Address: ${analysis['load_address']:04X}")
            print(f"  Size: {analysis['size']} bytes")
            print(f"  Sprites: {len(analysis['sprites'])}")
            print(f"  Screen: {'Yes' if analysis['screen'] else 'No'}")
            print(f"  Charset: {'Yes' if analysis['charset'] else 'No'}")
            print(f"  Bitmap: {'Yes' if analysis['bitmap'] else 'No'}")
            print(f"  Airport: {'Yes' if analysis['airport'] else 'No'}")
            print()

    # Generate complete graphics data
    graphics_data = generate_graphics_data(all_analyses)

    print("=" * 60)
    print("EXTRACTION SUMMARY")
    print("=" * 60)
    print(f"Total sprites: {len(graphics_data['sprites'])}")
    print(f"Total screens: {len(graphics_data['screens'])}")
    print(f"Total charsets: {len(graphics_data['charsets'])}")
    print(f"Total bitmaps: {len(graphics_data['bitmaps'])}")
    print(f"Total airports: {len(graphics_data['airports'])}")

    # Save to JSON
    output_path = Path('/home/user/kennedyapproach/game/src/data/c64GraphicsComplete.json')
    output_path.write_text(json.dumps(graphics_data, indent=2))
    print(f"\nComplete graphics data saved to: {output_path}")

    # Generate TypeScript file
    ts_output = []
    ts_output.append("// Generated by extract_all_graphics.py")
    ts_output.append("// Complete C64 graphics data from Kennedy Approach")
    ts_output.append("")
    ts_output.append("export const C64_GRAPHICS_COMPLETE = {")
    ts_output.append(f"  sprites: {json.dumps(graphics_data['sprites'])},")
    ts_output.append(f"  screens: {json.dumps(graphics_data['screens'])},")
    ts_output.append(f"  charsets: {json.dumps(graphics_data['charsets'])},")
    ts_output.append(f"  bitmaps: {json.dumps(graphics_data['bitmaps'])},")
    ts_output.append(f"  airports: {json.dumps(graphics_data['airports'])}")
    ts_output.append("} as const;")
    ts_output.append("")

    ts_path = Path('/home/user/kennedyapproach/game/src/data/c64GraphicsComplete.ts')
    ts_path.write_text('\n'.join(ts_output))
    print(f"TypeScript file saved to: {ts_path}")

if __name__ == '__main__':
    main()
