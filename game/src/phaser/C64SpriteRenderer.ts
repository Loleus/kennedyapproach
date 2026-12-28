/**
 * C64 Sprite Renderer
 * Renders authentic C64 sprites from extracted data
 */

export class C64SpriteRenderer {
  private spriteTextures: Map<string, HTMLCanvasElement> = new Map();
  private spriteData: any[] = [];

  constructor() {
    this.loadSpriteData();
  }

  private async loadSpriteData() {
    try {
      console.log('C64SpriteRenderer: Loading sprite data...');
      const response = await fetch('/src/data/c64GraphicsComplete.json');
      const data = await response.json();
      this.spriteData = data.sprites;

      console.log('C64SpriteRenderer: Loaded', data.sprites.length, 'sprites');
      console.log('C64SpriteRenderer: First sprite:', data.sprites[0]);

      // Create textures for game sprites
      this.createGameSpriteTextures();
    } catch (error) {
      console.error('C64SpriteRenderer: Failed to load sprite data:', error);
    }
  }

  private createGameSpriteTextures() {
    // Filter game sprites
    const gameFiles = ['K.PRG', 'W.PRG', 'STEALTH.PRG', 'V.PRG'];
    const gameSprites = this.spriteData.filter(sprite =>
      gameFiles.includes(sprite.source_file)
    );

    // Create textures for each game sprite
    for (const sprite of gameSprites) {
      const canvas = this.createSpriteCanvas(sprite);
      this.spriteTextures.set(`${sprite.source_file}-${sprite.address}`, canvas);
    }
  }

  private createSpriteCanvas(sprite: any): HTMLCanvasElement {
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

    // Render sprite pixels
    for (let row = 0; row < 21; row++) {
      for (let col = 0; col < 24; col++) {
        const byteIdx = row * 3 + Math.floor(col / 8);
        const bitIdx = 7 - (col % 8);

        if (byteIdx < sprite.data.length) {
          const bit = (sprite.data[byteIdx] >> bitIdx) & 1;

          if (bit) {
            // Use different colors based on sprite type
            const colorIdx = sprite.id % colors.length;
            const color = colors[colorIdx];
            ctx.fillStyle = `#${color.toString(16).padStart(6, '0')}`;
            ctx.fillRect(col, row, 1, 1);
          }
        }
      }
    }

    return canvas;
  }

  public getSpriteTexture(spriteId: string): HTMLCanvasElement | null {
    return this.spriteTextures.get(spriteId) || null;
  }

  public getAllSpriteTextures(): Map<string, HTMLCanvasElement> {
    return new Map(this.spriteTextures);
  }

  public getSpriteCount(): number {
    return this.spriteTextures.size;
  }

  public getSpriteData(): any[] {
    return this.spriteData;
  }
}
