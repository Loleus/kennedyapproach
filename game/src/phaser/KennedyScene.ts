import Phaser from 'phaser';
import { C64_GRAPHICS } from '../data/c64Graphics';

export class KennedyScene extends Phaser.Scene {
  private graphics: Phaser.GameObjects.Graphics | null = null;
  private charsetData: Uint8Array | null = null;
  private airportMap: Uint8Array | null = null;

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

    this.charsetData = decode(C64_GRAPHICS.charset);
    this.airportMap = decode(C64_GRAPHICS.airports[1]);

    // Create aircraft sprite
    const graphics = this.make.graphics({ x: 0, y: 0, add: false });
    graphics.fillStyle(0xaaffee, 1);
    graphics.fillTriangle(8, 0, 0, 6, 16, 6);
    graphics.generateTexture('aircraft', 16, 8);
    graphics.destroy();
  }

  create() {
    this.graphics = this.add.graphics();
    this.cameras.main.setBackgroundColor(0x000000);

    // Render the airport map
    this.renderAirportMap();

    // Add instructions
    this.add.text(4, 188, 'C64 AIRPORT MAP - PRESS 1-5 TO CHANGE', {
      fontSize: '8px',
      fontFamily: 'monospace',
      color: '#aaffee',
    });

    // Keyboard input for airport selection
    this.input.keyboard?.on('keydown-ONE', () => this.changeAirport(1));
    this.input.keyboard?.on('keydown-TWO', () => this.changeAirport(2));
    this.input.keyboard?.on('keydown-THREE', () => this.changeAirport(3));
    this.input.keyboard?.on('keydown-FOUR', () => this.changeAirport(4));
    this.input.keyboard?.on('keydown-FIVE', () => this.changeAirport(5));
  }

  private changeAirport(num: number) {
    const decode = (b64: string): Uint8Array => {
      const binStr = atob(b64);
      const arr = new Uint8Array(binStr.length);
      for (let i = 0; i < binStr.length; i++) {
        arr[i] = binStr.charCodeAt(i);
      }
      return arr;
    };
    this.airportMap = decode(C64_GRAPHICS.airports[num as keyof typeof C64_GRAPHICS.airports]);
    this.renderAirportMap();
  }

  private renderAirportMap() {
    if (!this.graphics || !this.airportMap || !this.charsetData) return;

    const g = this.graphics;
    const airport = this.airportMap;
    const charset = this.charsetData;

    // Clear to black
    g.fillStyle(0x000000);
    g.fillRect(0, 0, 320, 200);

    // Airport map is 40x25 characters (2048 bytes = 40*25*2)
    // Each character is 2 bytes: screen code + color
    for (let row = 0; row < 25; row++) {
      for (let col = 0; col < 40; col++) {
        const idx = (row * 40 + col) * 2;
        const screenCode = airport[idx] || 0;
        const color = airport[idx + 1] || 0;

        // Get character data from charset
        const charOffset = (screenCode & 0xFF) * 8;

        // Draw each pixel of the character
        for (let py = 0; py < 8; py++) {
          const bits = charset[charOffset + py] || 0;
          for (let px = 0; px < 8; px++) {
            if (bits & (0x80 >> px)) {
              // Foreground pixel - use color from airport map
              const c64Color = this.getC64Color(color);
              g.fillStyle(c64Color);
              g.fillRect(col * 8 + px, row * 8 + py, 1, 1);
            }
          }
        }
      }
    }
  }

  private getC64Color(colorIndex: number): number {
    // C64 color palette
    const palette = [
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

    return palette[colorIndex & 0x0F] || 0x000000;
  }
}
