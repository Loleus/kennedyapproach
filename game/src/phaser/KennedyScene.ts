import Phaser from 'phaser';
import { ORIGINAL_GRAPHICS } from '../data/originalGraphics';

interface Aircraft {
  x: number;
  y: number;
  speed: number;
  altitude: number;
  callsign: string;
  sprite: Phaser.GameObjects.Image;
  trail: { x: number; y: number }[];
}

export class KennedyScene extends Phaser.Scene {
  private screenData: Uint8Array | null = null;
  private charsetData: Uint8Array | null = null;
  private graphics: Phaser.GameObjects.Graphics | null = null;
  private aircraft: Aircraft[] = [];
  private lastSpawnTime = 0;
  private spawnInterval = 3000; // ms
  private gameTime = 0;
  private score = 0;
  private scoreText: Phaser.GameObjects.Text | null = null;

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

    // Create a simple aircraft sprite
    const graphics = this.make.graphics({ x: 0, y: 0, add: false });
    graphics.fillStyle(0xaaffee, 1);
    graphics.fillTriangle(8, 0, 0, 6, 16, 6); // Triangle pointing right
    graphics.generateTexture('aircraft', 16, 8);
    graphics.destroy();
  }

  create() {
    // Create graphics object for drawing background
    this.graphics = this.add.graphics();

    // Set background to black
    this.cameras.main.setBackgroundColor(0x000000);

    // Render the C64 screen background
    this.renderC64Screen();

    // Add score text
    this.scoreText = this.add.text(4, 4, 'SCORE: 0', {
      fontSize: '8px',
      fontFamily: 'monospace',
      color: '#aaffee',
    });

    // Start game timer
    this.time.addEvent({
      delay: 1000 / 60,
      callback: this.update,
      callbackScope: this,
      loop: true,
    });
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

  private spawnAircraft() {
    // Spawn from left or right side
    const fromLeft = Math.random() > 0.5;
    const x = fromLeft ? -20 : 340;
    const y = Phaser.Math.Between(40, 160);
    const speed = Phaser.Math.FloatBetween(0.5, 2.0);

    // Create sprite
    const sprite = this.add.image(x, y, 'aircraft');
    sprite.setFlipX(!fromLeft);

    // Add trail
    const trail: { x: number; y: number }[] = [];

    const aircraft: Aircraft = {
      x,
      y,
      speed: fromLeft ? speed : -speed,
      altitude: Phaser.Math.Between(3000, 10000),
      callsign: `FL${Phaser.Math.Between(100, 999)}`,
      sprite,
      trail,
    };

    this.aircraft.push(aircraft);
  }

  update() {
    const delta = this.game.loop.delta / 1000;
    this.gameTime += delta;

    // Spawn new aircraft
    if (this.time.now - this.lastSpawnTime > this.spawnInterval) {
      this.spawnAircraft();
      this.lastSpawnTime = this.time.now;
    }

    // Update aircraft
    for (let i = this.aircraft.length - 1; i >= 0; i--) {
      const ac = this.aircraft[i];

      // Move aircraft
      ac.x += ac.speed;

      // Add to trail
      ac.trail.push({ x: ac.x, y: ac.y });
      if (ac.trail.length > 20) ac.trail.shift();

      // Update sprite position
      ac.sprite.setPosition(ac.x, ac.y);

      // Draw trail
      this.drawTrail(ac);

      // Remove if off screen
      if (ac.x < -30 || ac.x > 350) {
        ac.sprite.destroy();
        this.aircraft.splice(i, 1);
        this.score += 10;
        this.updateScore();
      }
    }
  }

  private drawTrail(aircraft: Aircraft) {
    if (!this.graphics) return;

    const g = this.graphics;
    g.fillStyle(0x00cc55, 0.3);

    for (const point of aircraft.trail) {
      g.fillRect(point.x - 1, point.y - 1, 2, 2);
    }
  }

  private updateScore() {
    if (this.scoreText) {
      this.scoreText.setText(`SCORE: ${this.score}`);
    }
  }
}
