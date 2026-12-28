import Phaser from 'phaser';
import { ORIGINAL_GRAPHICS } from '../data/originalGraphics';
import { GameEngine, GameState } from '../engine/GameEngine';

interface AircraftSprite {
  id: number;
  sprite: Phaser.GameObjects.Image;
  trail: Phaser.GameObjects.Graphics;
}

export class KennedyScene extends Phaser.Scene {
  private screenData: Uint8Array | null = null;
  private charsetData: Uint8Array | null = null;
  private graphics: Phaser.GameObjects.Graphics | null = null;
  private engine: GameEngine | null = null;
  private aircraftSprites: Map<number, AircraftSprite> = new Map();
  private scoreText: Phaser.GameObjects.Text | null = null;
  private statsText: Phaser.GameObjects.Text | null = null;

  constructor() {
    super({ key: 'KennedyScene' });
  }

  preload() {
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
    this.renderC64Screen();

    // Create engine
    this.engine = new GameEngine();

    // UI
    this.scoreText = this.add.text(4, 4, 'SCORE: 0', {
      fontSize: '8px',
      fontFamily: 'monospace',
      color: '#aaffee',
    });

    this.statsText = this.add.text(4, 188, 'LANDINGS: 0  CRASHES: 0', {
      fontSize: '8px',
      fontFamily: 'monospace',
      color: '#aaffee',
    });

    // Start game loop
    this.time.addEvent({
      delay: 1000 / 60,
      callback: this.update,
      callbackScope: this,
      loop: true,
    });

    // Input
    this.input.on('pointerdown', (pointer: Phaser.Input.Pointer) => {
      this.handleClick(pointer.x, pointer.y);
    });
  }

  private renderC64Screen() {
    if (!this.graphics || !this.screenData || !this.charsetData) return;

    const g = this.graphics;
    const screen = this.screenData;
    const charset = this.charsetData;

    g.fillStyle(0x000000);
    g.fillRect(0, 0, 320, 200);

    for (let row = 0; row < 25; row++) {
      for (let col = 0; col < 40; col++) {
        const screenIdx = row * 40 + col;
        const charCode = screen[screenIdx] || 0;
        const charOffset = (charCode & 0xFF) * 8;

        for (let py = 0; py < 8; py++) {
          const bits = charset[charOffset + py] || 0;
          for (let px = 0; px < 8; px++) {
            if (bits & (0x80 >> px)) {
              g.fillStyle(0xaaffee);
              g.fillRect(col * 8 + px, row * 8 + py, 1, 1);
            }
          }
        }
      }
    }
  }

  update() {
    if (!this.engine) return;

    const state = this.engine.getState();
    this.updateSprites(state);
    this.updateUI(state);
  }

  private updateSprites(state: GameState) {
    // Update existing sprites
    for (const [id, aircraftSprite] of this.aircraftSprites) {
      const aircraft = state.aircraft.find((ac) => ac.id === id);
      if (!aircraft) {
        // Remove sprite
        aircraftSprite.sprite.destroy();
        aircraftSprite.trail.destroy();
        this.aircraftSprites.delete(id);
        continue;
      }

      aircraftSprite.sprite.setPosition(aircraft.x, aircraft.y);
      aircraftSprite.sprite.setFlipX(aircraft.speed < 0);

      // Draw trail
      this.drawTrail(aircraftSprite.trail, aircraft.x, aircraft.y, aircraft.speed < 0);
    }

    // Create new sprites
    for (const aircraft of state.aircraft) {
      if (!this.aircraftSprites.has(aircraft.id)) {
        const sprite = this.add.image(aircraft.x, aircraft.y, 'aircraft');
        sprite.setFlipX(aircraft.speed < 0);

        const trail = this.add.graphics();

        this.aircraftSprites.set(aircraft.id, { id: aircraft.id, sprite, trail });
      }
    }
  }

  private drawTrail(trail: Phaser.GameObjects.Graphics, x: number, y: number, flipX: boolean) {
    trail.clear();
    trail.fillStyle(0x00cc55, 0.3);

    const offset = flipX ? 1 : -1;
    for (let i = 1; i <= 10; i++) {
      trail.fillRect(x + offset * i * 2 - 1, y - 1, 2, 2);
    }
  }

  private updateUI(state: GameState) {
    if (this.scoreText) {
      this.scoreText.setText(`SCORE: ${state.score}`);
    }
    if (this.statsText) {
      this.statsText.setText(`LANDINGS: ${state.landings}  CRASHES: ${state.crashes}`);
    }
  }

  private handleClick(x: number, y: number) {
    if (!this.engine) return;

    const state = this.engine.getState();

    // Find clicked aircraft
    for (const aircraft of state.aircraft) {
      const dx = aircraft.x - x;
      const dy = aircraft.y - y;
      const dist = Math.sqrt(dx * dx + dy * dy);

      if (dist < 15) {
        // Try to assign runway
        for (const runway of state.runways) {
          if (this.engine.assignRunway(aircraft.id, runway.id)) {
            break;
          }
        }
        break;
      }
    }
  }
}
