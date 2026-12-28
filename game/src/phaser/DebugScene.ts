import Phaser from 'phaser';
import { C64SpriteRenderer } from './C64SpriteRenderer';

export class DebugScene extends Phaser.Scene {
  private spriteRenderer: C64SpriteRenderer;
  private debugText: Phaser.GameObjects.Text | null = null;

  constructor() {
    super({ key: 'DebugScene' });
    this.spriteRenderer = new C64SpriteRenderer();
  }

  async create() {
    // Wait for sprite renderer to load
    await new Promise(resolve => setTimeout(resolve, 500));

    // Create debug text
    this.debugText = this.add.text(10, 10, '', {
      fontSize: '12px',
      fontFamily: 'monospace',
      color: '#ffffff',
    });

    // Update debug info
    this.updateDebugInfo();

    // Update every second
    this.time.addEvent({
      delay: 1000,
      callback: this.updateDebugInfo,
      callbackScope: this,
      loop: true,
    });
  }

  private updateDebugInfo() {
    if (!this.debugText) return;

    const spriteCount = this.spriteRenderer.getSpriteCount();
    const spriteData = this.spriteRenderer.getSpriteData();

    const text = [
      'C64 SPRITE DEBUG INFO',
      '=====================',
      `Total sprites loaded: ${spriteCount}`,
      `Total sprite data: ${spriteData.length}`,
      `Game sprites: ${spriteData.filter(s => ['K.PRG', 'W.PRG', 'STEALTH.PRG', 'V.PRG'].includes(s.source_file)).length}`,
      '',
      'First 5 sprites:',
      ...spriteData.slice(0, 5).map(s => `  ${s.source_file} @ ${s.address.toString(16).toUpperCase()}`),
      '',
      'Sprite textures:',
      ...Array.from(this.spriteRenderer.getAllSpriteTextures().entries()).slice(0, 5).map(([key]) => `  ${key}`)
    ].join('\n');

    this.debugText.setText(text);
  }
}
