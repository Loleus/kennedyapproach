import type { GameState } from './types';
import { C64_COLORS, AIRPORTS } from './constants';

export class Renderer {
  private ctx: CanvasRenderingContext2D;

  // C64-like font (8x8)
  private font: Map<string, number[]> = new Map();

  constructor(ctx: CanvasRenderingContext2D) {
    this.ctx = ctx;
    this.ctx.imageSmoothingEnabled = false;
    this.initializeFont();
  }

  private initializeFont() {
    // Simple 8x8 pixel font data for key characters
    const fontData: Record<string, number[]> = {
      'A': [0x3C, 0x66, 0x66, 0x7E, 0x66, 0x66, 0x66, 0x00],
      'B': [0x7C, 0x66, 0x66, 0x7C, 0x66, 0x66, 0x7C, 0x00],
      'C': [0x3C, 0x66, 0x60, 0x60, 0x60, 0x66, 0x3C, 0x00],
      'D': [0x7C, 0x66, 0x66, 0x66, 0x66, 0x66, 0x7C, 0x00],
      'E': [0x7E, 0x60, 0x60, 0x7C, 0x60, 0x60, 0x7E, 0x00],
      'F': [0x7E, 0x60, 0x60, 0x7C, 0x60, 0x60, 0x60, 0x00],
      'G': [0x3C, 0x66, 0x60, 0x6E, 0x66, 0x66, 0x3E, 0x00],
      'H': [0x66, 0x66, 0x66, 0x7E, 0x66, 0x66, 0x66, 0x00],
      'I': [0x3C, 0x18, 0x18, 0x18, 0x18, 0x18, 0x3C, 0x00],
      'J': [0x1E, 0x0C, 0x0C, 0x0C, 0x0C, 0x6C, 0x38, 0x00],
      'K': [0x66, 0x6C, 0x78, 0x70, 0x78, 0x6C, 0x66, 0x00],
      'L': [0x60, 0x60, 0x60, 0x60, 0x60, 0x60, 0x7E, 0x00],
      'M': [0x66, 0x7E, 0x7E, 0x66, 0x66, 0x66, 0x66, 0x00],
      'N': [0x66, 0x76, 0x7E, 0x7E, 0x6E, 0x66, 0x66, 0x00],
      'O': [0x3C, 0x66, 0x66, 0x66, 0x66, 0x66, 0x3C, 0x00],
      'P': [0x7C, 0x66, 0x66, 0x7C, 0x60, 0x60, 0x60, 0x00],
      'Q': [0x3C, 0x66, 0x66, 0x66, 0x66, 0x7C, 0x3E, 0x00],
      'R': [0x7C, 0x66, 0x66, 0x7C, 0x78, 0x6C, 0x66, 0x00],
      'S': [0x3C, 0x66, 0x60, 0x3C, 0x06, 0x66, 0x3C, 0x00],
      'T': [0x7E, 0x18, 0x18, 0x18, 0x18, 0x18, 0x18, 0x00],
      'U': [0x66, 0x66, 0x66, 0x66, 0x66, 0x66, 0x3C, 0x00],
      'V': [0x66, 0x66, 0x66, 0x66, 0x66, 0x3C, 0x18, 0x00],
      'W': [0x66, 0x66, 0x66, 0x66, 0x7E, 0x7E, 0x66, 0x00],
      'X': [0x66, 0x66, 0x3C, 0x18, 0x3C, 0x66, 0x66, 0x00],
      'Y': [0x66, 0x66, 0x66, 0x3C, 0x18, 0x18, 0x18, 0x00],
      'Z': [0x7E, 0x06, 0x0C, 0x18, 0x30, 0x60, 0x7E, 0x00],
      '0': [0x3C, 0x66, 0x6E, 0x76, 0x66, 0x66, 0x3C, 0x00],
      '1': [0x18, 0x38, 0x18, 0x18, 0x18, 0x18, 0x7E, 0x00],
      '2': [0x3C, 0x66, 0x06, 0x0C, 0x18, 0x30, 0x7E, 0x00],
      '3': [0x3C, 0x66, 0x06, 0x1C, 0x06, 0x66, 0x3C, 0x00],
      '4': [0x0C, 0x1C, 0x2C, 0x4C, 0x7E, 0x0C, 0x0C, 0x00],
      '5': [0x7E, 0x60, 0x7C, 0x06, 0x06, 0x66, 0x3C, 0x00],
      '6': [0x3C, 0x60, 0x7C, 0x66, 0x66, 0x66, 0x3C, 0x00],
      '7': [0x7E, 0x06, 0x0C, 0x18, 0x30, 0x30, 0x30, 0x00],
      '8': [0x3C, 0x66, 0x66, 0x3C, 0x66, 0x66, 0x3C, 0x00],
      '9': [0x3C, 0x66, 0x66, 0x3E, 0x06, 0x06, 0x3C, 0x00],
      ' ': [0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00],
      '-': [0x00, 0x00, 0x00, 0x7E, 0x00, 0x00, 0x00, 0x00],
      '.': [0x00, 0x00, 0x00, 0x00, 0x00, 0x18, 0x18, 0x00],
      ':': [0x00, 0x18, 0x18, 0x00, 0x18, 0x18, 0x00, 0x00],
      '!': [0x18, 0x18, 0x18, 0x18, 0x18, 0x00, 0x18, 0x00],
      '?': [0x3C, 0x66, 0x06, 0x0C, 0x18, 0x00, 0x18, 0x00],
      '/': [0x06, 0x06, 0x0C, 0x18, 0x30, 0x60, 0x60, 0x00],
      '>': [0x60, 0x30, 0x18, 0x0C, 0x18, 0x30, 0x60, 0x00],
      '<': [0x06, 0x0C, 0x18, 0x30, 0x18, 0x0C, 0x06, 0x00],
      '+': [0x00, 0x18, 0x18, 0x7E, 0x18, 0x18, 0x00, 0x00],
      '(': [0x0C, 0x18, 0x30, 0x30, 0x30, 0x18, 0x0C, 0x00],
      ')': [0x30, 0x18, 0x0C, 0x0C, 0x0C, 0x18, 0x30, 0x00],
      '#': [0x24, 0x24, 0x7E, 0x24, 0x7E, 0x24, 0x24, 0x00],
      '%': [0x62, 0x64, 0x08, 0x10, 0x26, 0x46, 0x00, 0x00]
    };

    for (const [char, data] of Object.entries(fontData)) {
      this.font.set(char, data);
    }
  }

  render(state: GameState) {
    const ctx = this.ctx;
    const width = 320;
    const height = 200;

    // Clear screen
    ctx.fillStyle = C64_COLORS.black;
    ctx.fillRect(0, 0, width, height);

    // Draw radar background
    this.drawRadarBackground(state);

    // Draw runways
    this.drawRunways(state);

    // Draw VOR stations
    this.drawVORs(state);

    // Draw aircraft trails
    this.drawAircraftTrails(state);

    // Draw aircraft
    this.drawAircraft(state);

    // Draw HUD
    this.drawHUD(state);

    // Draw messages
    this.drawMessages(state);

    // Draw pause overlay if paused
    if (state.paused) {
      this.drawPauseOverlay();
    }
  }

  private drawRadarBackground(state: GameState) {
    const ctx = this.ctx;
    const centerX = 160;
    const centerY = 100;

    // Draw range rings
    ctx.strokeStyle = C64_COLORS.darkGray;
    ctx.lineWidth = 1;

    for (let r = 30; r <= 120; r += 30) {
      ctx.beginPath();
      ctx.arc(centerX, centerY, r, 0, Math.PI * 2);
      ctx.stroke();
    }

    // Draw crosshairs
    ctx.beginPath();
    ctx.moveTo(centerX - 130, centerY);
    ctx.lineTo(centerX + 130, centerY);
    ctx.moveTo(centerX, centerY - 100);
    ctx.lineTo(centerX, centerY + 100);
    ctx.stroke();

    // Draw sweep line
    const sweepAngle = (state.gameTime * 60) % 360;
    const rad = (sweepAngle * Math.PI) / 180;
    ctx.strokeStyle = C64_COLORS.green;
    ctx.lineWidth = 2;
    ctx.beginPath();
    ctx.moveTo(centerX, centerY);
    ctx.lineTo(centerX + Math.cos(rad) * 120, centerY + Math.sin(rad) * 120);
    ctx.stroke();
  }

  private drawRunways(state: GameState) {
    const ctx = this.ctx;

    for (const runway of state.runways) {
      const angle = (runway.heading * Math.PI) / 180;
      const dx = Math.cos(angle) * runway.length / 2;
      const dy = Math.sin(angle) * runway.length / 2;

      // Runway strip
      ctx.strokeStyle = runway.occupied ? C64_COLORS.red : C64_COLORS.white;
      ctx.lineWidth = runway.width;
      ctx.beginPath();
      ctx.moveTo(runway.x - dx, runway.y - dy);
      ctx.lineTo(runway.x + dx, runway.y + dy);
      ctx.stroke();

      // Runway center line
      ctx.strokeStyle = C64_COLORS.yellow;
      ctx.lineWidth = 1;
      ctx.setLineDash([4, 4]);
      ctx.beginPath();
      ctx.moveTo(runway.x - dx, runway.y - dy);
      ctx.lineTo(runway.x + dx, runway.y + dy);
      ctx.stroke();
      ctx.setLineDash([]);

      // Runway number
      const num = runway.heading > 180 ? runway.heading - 180 : runway.heading;
      const label = Math.round(num / 10).toString().padStart(2, '0');
      this.drawText(label, runway.x - 6, runway.y - dy - 12, C64_COLORS.white);
    }
  }

  private drawVORs(state: GameState) {
    const ctx = this.ctx;
    const airport = AIRPORTS[state.aircraft.length > 0 ? 0 : 0]; // Use current airport

    for (const vor of airport.vors) {
      // VOR symbol (hexagon)
      ctx.fillStyle = C64_COLORS.mediumGray;
      ctx.beginPath();
      for (let i = 0; i < 6; i++) {
        const angle = (i * Math.PI) / 3;
        const x = vor.x + Math.cos(angle) * 4;
        const y = vor.y + Math.sin(angle) * 4;
        if (i === 0) ctx.moveTo(x, y);
        else ctx.lineTo(x, y);
      }
      ctx.closePath();
      ctx.fill();

      // VOR identifier
      this.drawText(vor.id, vor.x - 6, vor.y - 12, C64_COLORS.mediumGray);
    }
  }

  private drawAircraftTrails(state: GameState) {
    const ctx = this.ctx;

    for (const ac of state.aircraft) {
      if (ac.trail.length < 2) continue;

      ctx.strokeStyle = ac.airline.color + '40';
      ctx.lineWidth = 1;
      ctx.beginPath();
      ctx.moveTo(ac.trail[0].x, ac.trail[0].y);

      for (let i = 1; i < ac.trail.length; i++) {
        ctx.lineTo(ac.trail[i].x, ac.trail[i].y);
      }

      ctx.stroke();
    }
  }

  private drawAircraft(state: GameState) {
    const ctx = this.ctx;

    for (const ac of state.aircraft) {
      if (ac.crashed) {
        this.drawCrash(ac.x, ac.y);
        continue;
      }

      if (ac.landed) continue;

      const isSelected = state.selectedAircraft === ac.id;
      const angle = (ac.heading * Math.PI) / 180;

      // Aircraft symbol (arrow/triangle)
      ctx.save();
      ctx.translate(ac.x, ac.y);
      ctx.rotate(angle);

      // Draw aircraft shape
      ctx.fillStyle = ac.emergency ? C64_COLORS.red : ac.airline.color;
      ctx.beginPath();
      ctx.moveTo(6, 0);
      ctx.lineTo(-4, -3);
      ctx.lineTo(-2, 0);
      ctx.lineTo(-4, 3);
      ctx.closePath();
      ctx.fill();

      // Selection highlight
      if (isSelected) {
        ctx.strokeStyle = C64_COLORS.yellow;
        ctx.lineWidth = 1;
        ctx.beginPath();
        ctx.arc(0, 0, 8, 0, Math.PI * 2);
        ctx.stroke();
      }

      ctx.restore();

      // Data tag
      const tagX = ac.x + 10;
      const tagY = ac.y - 15;
      
      // Callsign
      this.drawText(ac.callsign, tagX, tagY, ac.emergency ? C64_COLORS.red : C64_COLORS.white);
      
      // Altitude
      const alt = Math.round(ac.altitude / 100).toString().padStart(3, '0');
      this.drawText(alt, tagX, tagY + 8, C64_COLORS.lightGray);
      
      // Ground speed
      const gs = Math.round(ac.speed).toString().padStart(3, '0');
      this.drawText(gs, tagX + 20, tagY + 8, C64_COLORS.mediumGray);

      // Emergency indicator
      if (ac.emergency) {
        this.drawText('!', ac.x - 12, ac.y - 4, C64_COLORS.red);
      }

      // Holding pattern indicator
      if (ac.holdingPattern) {
        ctx.strokeStyle = C64_COLORS.cyan;
        ctx.lineWidth = 1;
        ctx.beginPath();
        ctx.arc(ac.targetX, ac.targetY, 8, 0, Math.PI * 1.5);
        ctx.stroke();
      }
    }
  }

  private drawCrash(x: number, y: number) {
    const ctx = this.ctx;
    
    // Explosion symbol
    ctx.fillStyle = C64_COLORS.red;
    for (let i = 0; i < 8; i++) {
      const angle = (i * Math.PI) / 4;
      const len = 5 + (i % 2) * 3;
      ctx.fillRect(
        x + Math.cos(angle) * len - 1,
        y + Math.sin(angle) * len - 1,
        2, 2
      );
    }
    
    ctx.fillStyle = C64_COLORS.orange;
    ctx.beginPath();
    ctx.arc(x, y, 3, 0, Math.PI * 2);
    ctx.fill();
  }

  private drawHUD(state: GameState) {
    const ctx = this.ctx;

    // Top bar background
    ctx.fillStyle = C64_COLORS.darkGray + '80';
    ctx.fillRect(0, 0, 320, 16);

    // Score
    this.drawText('SCORE:', 4, 4, C64_COLORS.white);
    this.drawText(state.score.toString().padStart(6, '0'), 44, 4, C64_COLORS.yellow);

    // Aircraft count
    const activeCount = state.aircraft.filter(a => !a.crashed && !a.landed).length;
    this.drawText('AC:', 120, 4, C64_COLORS.white);
    this.drawText(`${activeCount}/${state.maxAircraft}`, 140, 4, C64_COLORS.cyan);

    // Time remaining
    const timeLeft = Math.max(0, state.shiftDuration - state.gameTime);
    const minutes = Math.floor(timeLeft / 60);
    const seconds = Math.floor(timeLeft % 60);
    this.drawText('TIME:', 200, 4, C64_COLORS.white);
    this.drawText(`${minutes}:${seconds.toString().padStart(2, '0')}`, 240, 4, 
      timeLeft < 30 ? C64_COLORS.red : C64_COLORS.white);

    // Stats bar at bottom
    ctx.fillStyle = C64_COLORS.darkGray + '80';
    ctx.fillRect(0, 184, 320, 16);

    // Stats
    this.drawText(`OK:${state.stats.completions}`, 4, 188, C64_COLORS.green);
    this.drawText(`X:${state.stats.crashes}`, 64, 188, C64_COLORS.red);
    this.drawText(`!:${state.stats.conflicts}`, 104, 188, C64_COLORS.yellow);
    this.drawText(`E:${state.stats.emergencyLandings}`, 144, 188, C64_COLORS.orange);

    // Controls hint
    this.drawText('ESC:MENU', 260, 188, C64_COLORS.mediumGray);
  }

  private drawMessages(state: GameState) {
    const ctx = this.ctx;
    let y = 20;

    for (const msg of state.messages) {
      if (msg.time > 4) continue;

      const alpha = msg.time > 3 ? 1 - (msg.time - 3) : 1;
      
      let color = C64_COLORS.white;
      switch (msg.type) {
        case 'warning': color = C64_COLORS.yellow; break;
        case 'danger': color = C64_COLORS.red; break;
        case 'success': color = C64_COLORS.green; break;
        case 'emergency': color = C64_COLORS.red; break;
      }

      ctx.globalAlpha = alpha;
      
      // Message background
      const textWidth = msg.text.length * 6;
      ctx.fillStyle = C64_COLORS.black + '80';
      ctx.fillRect(320 - textWidth - 8, y - 2, textWidth + 8, 10);
      
      this.drawText(msg.text, 320 - textWidth - 4, y, color);
      
      ctx.globalAlpha = 1;
      y += 12;
    }
  }

  private drawPauseOverlay() {
    const ctx = this.ctx;

    // Dark overlay
    ctx.fillStyle = 'rgba(0, 0, 0, 0.7)';
    ctx.fillRect(0, 0, 320, 200);

    // Pause text
    const pauseText = 'PAUSED';
    const textWidth = pauseText.length * 12;
    this.drawText(pauseText, (320 - textWidth) / 2, 90, C64_COLORS.white, 2);

    // Instructions
    this.drawText('PRESS P TO RESUME', 120, 110, C64_COLORS.mediumGray);
    this.drawText('ESC FOR MENU', 124, 120, C64_COLORS.mediumGray);
  }

  private drawText(text: string, x: number, y: number, color: string, scale = 1) {
    const ctx = this.ctx;
    ctx.fillStyle = color;

    for (let i = 0; i < text.length; i++) {
      const char = text[i].toUpperCase();
      const glyph = this.font.get(char) || this.font.get(' ') || [0, 0, 0, 0, 0, 0, 0, 0];
      
      const charX = x + i * 6 * scale;
      
      for (let row = 0; row < 8; row++) {
        const bits = glyph[row];
        for (let col = 0; col < 8; col++) {
          if (bits & (0x80 >> col)) {
            ctx.fillRect(charX + col * scale, y + row * scale, scale, scale);
          }
        }
      }
    }
  }
}
