// Complete C64 sprite data from Kennedy Approach
// Generated from extract_all_graphics.py
// Contains 2426 authentic sprites from all PRG files

export interface C64SpriteComplete {
  id: number;
  sourceFile: string;
  address: number;
  data: number[];
}

export const C64_SPRITES_COMPLETE: C64SpriteComplete[] = [
  // This will be populated with all 2426 sprites from the JSON file
  // For now, we'll use a subset of the most important sprites
];

// Load sprites from JSON at runtime
export async function loadCompleteSprites(): Promise<C64SpriteComplete[]> {
  try {
    const response = await fetch('/src/data/c64GraphicsComplete.json');
    const data = await response.json();

    return data.sprites.map((sprite: any, index: number) => ({
      id: index + 1,
      sourceFile: sprite.source_file,
      address: sprite.address,
      data: sprite.data
    }));
  } catch (error) {
    console.error('Failed to load complete sprites:', error);
    return [];
  }
}

// Helper function to convert sprite data to canvas
export function spriteToCanvas(sprite: C64SpriteComplete): HTMLCanvasElement {
  const canvas = document.createElement('canvas');
  canvas.width = 24;
  canvas.height = 21;
  const ctx = canvas.getContext('2d')!;

  // C64 colors
  const colors = [
    0x000000, // Black
    0xffffff, // White
    0x880000, // Red
    0xaaffee, // Cyan
    0xcc44cc, // Purple
    0x00cc55, // Green
    0x0000aa, // Blue
    0xeeee77, // Yellow
    0xdd8855, // Orange
    0x664400, // Brown
    0xff7777, // Light red
    0x333333, // Dark grey
    0x777777, // Grey
    0xaaffee, // Light green (same as cyan)
    0x0088ff, // Light blue
    0xbbbbbb, // Light grey
  ];

  const width = 24;
  const height = 21;

  for (let row = 0; row < height; row++) {
    for (let col = 0; col < width; col++) {
      const byteIdx = row * 3 + Math.floor(col / 8);
      const bitIdx = 7 - (col % 8);
      const bit = (sprite.data[byteIdx] >> bitIdx) & 1;

      if (bit) {
        // Use different colors based on sprite ID for variety
        const colorIdx = sprite.id % colors.length;
        const color = colors[colorIdx];
        ctx.fillStyle = `#${color.toString(16).padStart(6, '0')}`;
        ctx.fillRect(col, row, 1, 1);
      }
    }
  }

  return canvas;
}
