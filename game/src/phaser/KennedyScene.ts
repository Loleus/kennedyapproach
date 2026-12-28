import Phaser from 'phaser';
import { ORIGINAL_GRAPHICS } from '../data/originalGraphics';

export class KennedyScene extends Phaser.Scene {
  private screenData: Uint8Array | null = null;
  private charsetData: Uint8Array | null = null;
  private graphics: Phaser.GameObjects.Graphics | null = null;

  constructor() {
    super({ key: 'KennedyScene' });
  }

  preload() {
    // Decode base64 data
    const decode = (b64: string): Uint8Array => {
      const binStr = atob(b64);
      const arr = new Uint8Array(binStr.length);
      for (let i = 0; i < binStr.length; i++) {
        arr[i] = binStr.charCodeAt(i);
      }
      return arr;
    };

    this.screenData = decode(ORIGINAL_GRAPHICS.screen);
    this.charsetData = decode(ORIGINAL_GRAPHICS.charset);
  }

  create() {
    // Create graphics object for drawing
    this.graphics = this.add.graphics();

    // Set background to black
    this.cameras.main.setBackgroundColor(0x000000);

    // Render the C64 screen
    this.renderC64Screen();
  }

  private renderC64Screen() {
    if (!this.graphics || !this.screenData || !this.charsetData) return;

    const g = this.graphics;
    const screen = this.screenData;
    const charset = this.charsetData;

    // Clear to black
    g.fillStyle(0x000000);
    g.fillRect(0, 0, 320, 200);

    // Render screen RAM (40x25 characters)
    for (let row = 0; row < 25; row++) {
      for (let col = 0; col < 40; col++) {
        const screenIdx = row * 40 + col;
        const charCode = screen[screenIdx] || 0;
        const charOffset = (charCode & 0xFF) * 8;

        // Draw each pixel of the character
        for (let py = 0; py < 8; py++) {
          const bits = charset[charOffset + py] || 0;
          for (let px = 0; px < 8; px++) {
            if (bits & (0x80 >> px)) {
              // Foreground pixel - use cyan
              g.fillStyle(0xaaffee);
              g.fillRect(col * 8 + px, row * 8 + py, 1, 1);
            }
          }
        }
      }
    }
  }
}
