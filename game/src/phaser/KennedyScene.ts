import Phaser from 'phaser';
import { KennedyGameEngine, GameState, Aircraft } from '../engine/KennedyGameEngine';
import { C64SpriteRenderer } from './C64SpriteRenderer';

export class KennedyScene extends Phaser.Scene {
  private engine: KennedyGameEngine;
  private spriteRenderer: C64SpriteRenderer;
  private gridGraphics: Phaser.GameObjects.Graphics | null = null;
  private aircraftSprites: Map<number, Phaser.GameObjects.Image> = new Map();
  private trailGraphics: Phaser.GameObjects.Graphics | null = null;
  private uiText: Phaser.GameObjects.Text | null = null;
  private selectedAircraft: Aircraft | null = null;
  private cursorSprite: Phaser.GameObjects.Image | null = null;

  // Grid system
  private readonly GRID_SIZE = 8;
  private readonly CELL_SIZE = 32; // pixels per grid cell
  private readonly OFFSET_X = 32;
  private readonly OFFSET_Y = 32;

  constructor() {
    super({ key: 'KennedyScene' });
    this.engine = new KennedyGameEngine();
    this.spriteRenderer = new C64SpriteRenderer();
  }

  async preload() {
    // Wait for sprite renderer to load data
    await new Promise(resolve => setTimeout(resolve, 100));

    // Create aircraft sprites from C64 data
    this.createAircraftSprites();

    // Create cursor sprite
    const cursorGraphics = this.make.graphics({ x: 0, y: 0, add: false });
    cursorGraphics.lineStyle(2, 0xffffff, 1);
    cursorGraphics.strokeRect(0, 0, 16, 16);
    cursorGraphics.generateTexture('cursor', 16, 16);
    cursorGraphics.destroy();
  }

  private createAircraftSprites() {
    // Get sprite textures from renderer
    const spriteTextures = this.spriteRenderer.getAllSpriteTextures();

    // Find sprites for each aircraft type
    const aircraftTypes = ['light', 'jet', 'concorde'];

    for (const type of aircraftTypes) {
      // Find appropriate sprites from K.PRG (main game sprites)
      const kprgSprites = Array.from(spriteTextures.entries())
        .filter(([key]) => key.includes('K.PRG'))
        .slice(0, 10); // First 10 K.PRG sprites

      if (kprgSprites.length > 0) {
        // Use first sprite for this aircraft type
        const [, canvas] = kprgSprites[0];
        this.textures.addCanvas(`aircraft-${type}`, canvas);
      } else {
        // Use real C64 sprites from c64SpritesReal.json
        this.createRealC64Sprite(type);
      }
    }
  }

  private createRealC64Sprite(type: string) {
    // Load real C64 sprites from JSON
    fetch('/src/data/c64SpritesReal.json')
      .then(response => response.json())
      .then(data => {
        const kprgSprites = data.sprites.filter((s: any) => s.source_file === 'K.PRG');
        if (kprgSprites.length > 0) {
          const sprite = kprgSprites[0]; // First K.PRG sprite
          const canvas = this.createSpriteCanvas(sprite);
          this.textures.addCanvas(`aircraft-${type}`, canvas);
        } else {
          this.createFallbackSprite(type);
        }
      })
      .catch(error => {
        console.error('Failed to load real C64 sprites:', error);
        this.createFallbackSprite(type);
      });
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

  private createFallbackSprite(type: string) {
    const graphics = this.make.graphics({ x: 0, y: 0, add: false });

    switch (type) {
      case 'light':
        graphics.fillStyle(0xaaffee, 1);
        graphics.fillTriangle(8, 0, 0, 6, 16, 6);
        graphics.generateTexture('aircraft-light', 16, 8);
        break;

      case 'jet':
        graphics.fillStyle(0xeeee77, 1);
        graphics.fillTriangle(10, 0, 0, 5, 20, 5);
        graphics.generateTexture('aircraft-jet', 20, 10);
        break;

      case 'concorde':
        graphics.fillStyle(0xff7777, 1);
        graphics.fillTriangle(12, 0, 0, 6, 24, 6);
        graphics.generateTexture('aircraft-concorde', 24, 12);
        break;
    }

    graphics.destroy();
  }

  create() {
    this.cameras.main.setBackgroundColor(0x000000);

    // Create grid
    this.gridGraphics = this.add.graphics();
    this.renderGrid();

    // Create trail graphics
    this.trailGraphics = this.add.graphics();

    // Create UI
    this.uiText = this.add.text(4, 4, '', {
      fontSize: '8px',
      fontFamily: 'monospace',
      color: '#aaffee',
    });

    // Create cursor
    this.cursorSprite = this.add.image(0, 0, 'cursor').setVisible(false);

    // Input
    this.input.on('pointerdown', (pointer: Phaser.Input.Pointer) => {
      this.handleClick(pointer.x, pointer.y);
    });

    this.input.keyboard?.on('keydown-SPACE', () => {
      this.engine.setTimeScale(this.engine.getTimeScale() === 1 ? 2 : 1);
    });

    // Game loop
    this.time.addEvent({
      delay: 1000 / 60,
      callback: this.update,
      callbackScope: this,
      loop: true,
    });

    // Start game
    this.engine.start();
  }

  private renderGrid() {
    if (!this.gridGraphics) return;

    const g = this.gridGraphics;
    g.clear();

    // Draw grid dots
    g.fillStyle(0x333333, 1);
    for (let x = 0; x <= this.GRID_SIZE; x++) {
      for (let y = 0; y <= this.GRID_SIZE; y++) {
        const px = this.OFFSET_X + x * this.CELL_SIZE;
        const py = this.OFFSET_Y + y * this.CELL_SIZE;
        g.fillRect(px - 1, py - 1, 2, 2);
      }
    }

    // Draw airports
    const state = this.engine.getState();
    for (const airport of state.airports) {
      const px = this.OFFSET_X + airport.position.x * this.CELL_SIZE;
      const py = this.OFFSET_Y + airport.position.y * this.CELL_SIZE;

      // Airport marker
      g.fillStyle(0x00cc55, 1);
      g.fillRect(px - 4, py - 4, 8, 8);

      // VOR tower
      const vorPx = this.OFFSET_X + airport.vorPosition.x * this.CELL_SIZE;
      const vorPy = this.OFFSET_Y + airport.vorPosition.y * this.CELL_SIZE;
      g.fillStyle(0xeeee77, 1);
      g.fillRect(vorPx - 2, vorPy - 2, 4, 4);
    }

    // Draw exit points
    for (const exit of state.exitPoints) {
      const px = this.OFFSET_X + exit.position.x * this.CELL_SIZE;
      const py = this.OFFSET_Y + exit.position.y * this.CELL_SIZE;

      g.fillStyle(0xff7777, 1);
      g.fillRect(px - 3, py - 3, 6, 6);
    }
  }

  private gridToScreen(gridX: number, gridY: number): { x: number, y: number } {
    return {
      x: this.OFFSET_X + gridX * this.CELL_SIZE,
      y: this.OFFSET_Y + gridY * this.CELL_SIZE,
    };
  }

  private screenToGrid(screenX: number, screenY: number): { x: number, y: number } {
    return {
      x: (screenX - this.OFFSET_X) / this.CELL_SIZE,
      y: (screenY - this.OFFSET_Y) / this.CELL_SIZE,
    };
  }

  update() {
    this.engine.update(16); // 60 FPS

    const state = this.engine.getState();
    this.updateSprites(state);
    this.updateTrails(state);
    this.updateUI(state);
    this.updateCursor();
  }

  private updateSprites(state: GameState) {
    // Update existing sprites
    for (const [id, sprite] of this.aircraftSprites) {
      const aircraft = state.aircraft.find(ac => ac.id === id);
      if (!aircraft) {
        sprite.destroy();
        this.aircraftSprites.delete(id);
        continue;
      }

      const pos = this.gridToScreen(aircraft.position.x, aircraft.position.y);
      sprite.setPosition(pos.x, pos.y);
      sprite.setRotation(aircraft.heading * Math.PI / 4);

      // Color based on state
      switch (aircraft.state) {
        case 'emergency':
          sprite.setTint(0xff0000);
          break;
        case 'holding':
          sprite.setTint(0xffff00);
          break;
        default:
          sprite.clearTint();
      }
    }

    // Create new sprites
    for (const aircraft of state.aircraft) {
      if (!this.aircraftSprites.has(aircraft.id)) {
        const pos = this.gridToScreen(aircraft.position.x, aircraft.position.y);
        const texture = `aircraft-${aircraft.type}`;
        const sprite = this.add.image(pos.x, pos.y, texture);
        sprite.setRotation(aircraft.heading * Math.PI / 4);
        this.aircraftSprites.set(aircraft.id, sprite);
      }
    }
  }

  private updateTrails(state: GameState) {
    if (!this.trailGraphics) return;

    const g = this.trailGraphics;
    g.clear();

    for (const aircraft of state.aircraft) {
      if (aircraft.trail.length > 1) {
        g.lineStyle(1, 0x00cc55, 0.5);
        g.beginPath();

        const start = this.gridToScreen(aircraft.trail[0].x, aircraft.trail[0].y);
        g.moveTo(start.x, start.y);

        for (let i = 1; i < aircraft.trail.length; i++) {
          const pos = this.gridToScreen(aircraft.trail[i].x, aircraft.trail[i].y);
          g.lineTo(pos.x, pos.y);
        }

        g.strokePath();
      }
    }
  }

  private updateUI(state: GameState) {
    if (!this.uiText) return;

    const timeStr = `${Math.floor(state.time)}:${Math.floor((state.time % 1) * 60).toString().padStart(2, '0')}`;
    const text = [
      `TIME: ${timeStr}`,
      `SCORE: ${state.score}`,
      `LANDINGS: ${state.landings}`,
      `CRASHES: ${state.crashes}`,
      `CONFLICTS: ${state.conflicts}`,
      `AIRCRAFT: ${state.aircraft.length}`,
      `TIME SCALE: ${this.engine.getTimeScale()}x`,
      `SPRITES: ${this.spriteRenderer.getSpriteCount()}`
    ].join('\n');

    this.uiText.setText(text);
  }

  private updateCursor() {
    if (!this.cursorSprite) return;

    if (this.selectedAircraft) {
      const pos = this.gridToScreen(this.selectedAircraft.position.x, this.selectedAircraft.position.y);
      this.cursorSprite.setPosition(pos.x, pos.y).setVisible(true);
    } else {
      this.cursorSprite.setVisible(false);
    }
  }

  private handleClick(screenX: number, screenY: number) {
    const gridPos = this.screenToGrid(screenX, screenY);

    // Check if clicked on aircraft
    const state = this.engine.getState();
    for (const aircraft of state.aircraft) {
      const dx = aircraft.position.x - gridPos.x;
      const dy = aircraft.position.y - gridPos.y;
      const distance = Math.sqrt(dx * dx + dy * dy);

      if (distance < 0.5) { // Within 0.5 grid cells
        this.selectedAircraft = aircraft;
        return;
      }
    }

    // Clicked on empty space
    this.selectedAircraft = null;
  }
}
