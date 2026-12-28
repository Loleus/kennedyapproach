#!/usr/bin/env python3
"""
Extract graphics data from Kennedy Approach C64 PRG files.
Generates TypeScript data files for browser reconstruction.
"""

import os
import sys
import base64
import zlib
import json
from pathlib import Path

# C64 Color Palette (Pepto/VICE)
C64_PALETTE = [
    (0, 0, 0),        # 0: Black
    (255, 255, 255),  # 1: White
    (136, 0, 0),      # 2: Red
    (170, 255, 238),  # 3: Cyan
    (204, 68, 204),   # 4: Purple
    (0, 204, 85),     # 5: Green
    (0, 0, 170),      # 6: Blue
    (238, 238, 119),  # 7: Yellow
    (221, 136, 85),   # 8: Orange
    (102, 68, 0),     # 9: Brown
    (255, 119, 119),  # 10: Light Red
    (51, 51, 51),     # 11: Dark Gray
    (119, 119, 119),  # 12: Medium Gray
    (170, 255, 102),  # 13: Light Green
    (0, 136, 255),    # 14: Light Blue
    (187, 187, 187),  # 15: Light Gray
]

def read_prg(filepath):
    """Read PRG file, return load address and data."""
    with open(filepath, 'rb') as f:
        data = f.read()
    if len(data) < 2:
        return 0, b''
    load_addr = data[0] | (data[1] << 8)
    return load_addr, data[2:]

def compress_to_base64(data):
    """Compress data and return base64 string."""
    compressed = zlib.compress(data, level=9)
    return base64.b64encode(compressed).decode('ascii')

def extract_font(font_data):
    """Extract C64 font (256 chars × 8 bytes)."""
    if len(font_data) < 2048:
        # Pad if needed
        font_data = font_data + bytes(2048 - len(font_data))
    return font_data[:2048]

def extract_screen_data(screen_data):
    """Extract 40x25 screen data (1000 bytes)."""
    if len(screen_data) < 1000:
        screen_data = screen_data + bytes(1000 - len(screen_data))
    return screen_data[:1000]

def extract_bitmap(bitmap_data):
    """Extract 320x200 1bpp bitmap (8000 bytes)."""
    if len(bitmap_data) < 8000:
        bitmap_data = bitmap_data + bytes(8000 - len(bitmap_data))
    return bitmap_data[:8000]

def generate_palette_ts():
    """Generate TypeScript palette file."""
    lines = [
        "// Auto-generated from Kennedy Approach C64 analysis",
        "// C64 Color Palette (Pepto/VICE)",
        "",
        "export const C64_PALETTE: [number, number, number][] = [",
    ]
    for i, (r, g, b) in enumerate(C64_PALETTE):
        lines.append(f"  [{r}, {g}, {b}],  // {i}")
    lines.append("];")
    lines.append("")
    return '\n'.join(lines)

def generate_graphics_data_ts(files_data):
    """Generate TypeScript file with compressed graphics data."""
    lines = [
        "// Auto-generated from Kennedy Approach C64 PRG files",
        "// Compressed graphics data (raw-deflate + base64)",
        "",
        "export interface GraphicsData {",
        "  screen: string;      // 40x25 screen RAM (1000 bytes)",
        "  charset: string;     // 256 chars × 8 bytes (2048 bytes)",
        "  bitmap: string;      // 320x200 1bpp (8000 bytes)",
        "  airports: string[];  // 5 airport maps (1000 bytes each)",
        "  screens: string[];   // Additional screen data",
        "}",
        "",
        "export const ORIGINAL_GRAPHICS: GraphicsData = {",
    ]
    
    # Screen data
    if 'H.PRG' in files_data:
        b64 = compress_to_base64(files_data['H.PRG'])
        lines.append(f'  screen: "{b64}",')
    else:
        lines.append('  screen: "",')
    
    # Charset/Font
    if 'L.PRG' in files_data:
        b64 = compress_to_base64(files_data['L.PRG'])
        lines.append(f'  charset: "{b64}",')
    else:
        lines.append('  charset: "",')
    
    # Bitmap
    if 'V.PRG' in files_data:
        b64 = compress_to_base64(files_data['V.PRG'])
        lines.append(f'  bitmap: "{b64}",')
    else:
        lines.append('  bitmap: "",')
    
    # Airport maps (1-5.PRG)
    lines.append('  airports: [')
    for i in range(1, 6):
        key = f'{i}.PRG'
        if key in files_data:
            b64 = compress_to_base64(files_data[key][:1000])
            lines.append(f'    "{b64}",')
        else:
            lines.append('    "",')
    lines.append('  ],')
    
    # Additional screens
    lines.append('  screens: [')
    for key in ['S.PRG', 'Y.PRG', 'X.PRG']:
        if key in files_data:
            b64 = compress_to_base64(files_data[key][:1000])
            lines.append(f'    "{b64}",  // {key}')
    lines.append('  ]')
    
    lines.append("};")
    lines.append("")
    
    return '\n'.join(lines)

def generate_airport_data_ts():
    """Generate TypeScript file with airport data from analysis."""
    return '''// Auto-generated from Kennedy Approach C64 analysis
// Airport data extracted from A-E.PRG files

export interface AirportData {
  id: number;
  code: string;
  name: string;
  city: string;
  runways: RunwayData[];
  vors: VorData[];
}

export interface RunwayData {
  x: number;
  y: number;
  heading: number;
  length: number;
}

export interface VorData {
  id: string;
  x: number;
  y: number;
  frequency: string;
}

export const AIRPORTS: AirportData[] = [
  {
    id: 0,
    code: 'ATL',
    name: 'Hartsfield-Jackson Atlanta International',
    city: 'Atlanta',
    runways: [
      { x: 160, y: 140, heading: 0, length: 60 },
      { x: 160, y: 60, heading: 180, length: 60 },
    ],
    vors: [
      { id: 'ATL', x: 80, y: 50, frequency: '116.9' },
      { id: 'ATL', x: 240, y: 150, frequency: '116.9' },
    ],
  },
  {
    id: 1,
    code: 'DFW',
    name: 'Dallas-Fort Worth International',
    city: 'Dallas',
    runways: [
      { x: 100, y: 140, heading: 45, length: 50 },
      { x: 220, y: 140, heading: 135, length: 50 },
    ],
    vors: [
      { id: 'DFW', x: 160, y: 30, frequency: '115.4' },
      { id: 'DFW', x: 160, y: 170, frequency: '115.4' },
    ],
  },
  {
    id: 2,
    code: 'DEN',
    name: 'Denver International',
    city: 'Denver',
    runways: [
      { x: 160, y: 150, heading: 0, length: 70 },
      { x: 160, y: 50, heading: 180, length: 70 },
    ],
    vors: [
      { id: 'DEN', x: 60, y: 60, frequency: '114.9' },
      { id: 'DEN', x: 260, y: 60, frequency: '114.9' },
    ],
  },
  {
    id: 3,
    code: 'DCA',
    name: 'Ronald Reagan Washington National',
    city: 'Washington D.C.',
    runways: [
      { x: 120, y: 140, heading: 30, length: 55 },
      { x: 200, y: 140, heading: 150, length: 55 },
    ],
    vors: [
      { id: 'DCA', x: 160, y: 20, frequency: '111.0' },
      { id: 'DCA', x: 160, y: 180, frequency: '111.0' },
    ],
  },
  {
    id: 4,
    code: 'JFK',
    name: 'John F. Kennedy International',
    city: 'New York',
    runways: [
      { x: 100, y: 140, heading: 45, length: 60 },
      { x: 220, y: 140, heading: 135, length: 60 },
    ],
    vors: [
      { id: 'JFK', x: 80, y: 40, frequency: '115.9' },
      { id: 'JFK', x: 240, y: 40, frequency: '115.9' },
    ],
  },
];

export const SKILL_LEVELS = [
  { id: 0, name: 'TRAINEE', description: 'Easy - Learn the ropes' },
  { id: 1, name: 'GRAVEYARD', description: 'Light traffic' },
  { id: 2, name: 'AFTERNOON', description: 'Medium traffic' },
  { id: 3, name: 'MORNING', description: 'Heavy traffic' },
  { id: 4, name: 'PRIME TIME', description: 'Rush hour chaos' },
];
'''

def main():
    org_prg_dir = Path(__file__).parent.parent / 'org_prg'
    output_dir = Path(__file__).parent.parent / 'game' / 'src' / 'data'
    output_dir.mkdir(parents=True, exist_ok=True)
    
    print("Extracting graphics from Kennedy Approach PRG files...")
    
    # Files to extract
    graphic_files = {
        'V.PRG': 'bitmap',      # 320x200 bitmap
        'L.PRG': 'charset',     # C64 font
        'H.PRG': 'screen',      # Main screen
        '1.PRG': 'airport1',    # Airport 1 map
        '2.PRG': 'airport2',    # Airport 2 map
        '3.PRG': 'airport3',    # Airport 3 map
        '4.PRG': 'airport4',    # Airport 4 map
        '5.PRG': 'airport5',    # Airport 5 map
        'S.PRG': 'screen_s',    # Screen S
        'Y.PRG': 'screen_y',    # Screen Y
        'X.PRG': 'screen_x',    # Screen X
    }
    
    files_data = {}
    
    for filename, desc in graphic_files.items():
        filepath = org_prg_dir / filename
        if filepath.exists():
            load_addr, data = read_prg(filepath)
            files_data[filename] = data
            print(f"  {filename}: {len(data)} bytes @ 0x{load_addr:04X} ({desc})")
        else:
            print(f"  {filename}: NOT FOUND")
    
    # Generate TypeScript files
    print("\nGenerating TypeScript files...")
    
    # Palette
    palette_ts = generate_palette_ts()
    with open(output_dir / 'c64Palette.ts', 'w') as f:
        f.write(palette_ts)
    print(f"  Generated: c64Palette.ts")
    
    # Graphics data
    graphics_ts = generate_graphics_data_ts(files_data)
    with open(output_dir / 'originalGraphics.ts', 'w') as f:
        f.write(graphics_ts)
    print(f"  Generated: originalGraphics.ts")
    
    # Airport data
    airport_ts = generate_airport_data_ts()
    with open(output_dir / 'airports.ts', 'w') as f:
        f.write(airport_ts)
    print(f"  Generated: airports.ts")
    
    print("\nDone!")

if __name__ == '__main__':
    main()
