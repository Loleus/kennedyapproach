import type { GameConfig, GameSettings } from '../App';
import { Renderer } from './Renderer';
import { InputManager } from './InputManager';
import { AudioManager } from './AudioManager';
import { GameState, Aircraft } from './types';
import { AIRPORTS, SKILL_LEVELS } from './constants';

export class GameEngine {
  private ctx: CanvasRenderingContext2D;
  private renderer: Renderer;
  private inputManager: InputManager;
  private audioManager: AudioManager;
  
  private config: GameConfig;
  private onGameOver: (stats: { score: number; crashes: number; completions: number; conflicts: number }) => void;

  private state: GameState;
  private animationFrameId: number | null = null;
  private lastTime = 0;
  private isRunning = false;
  private isPaused = false;

  // Game timing
  private readonly TICK_RATE = 1000 / 50; // 50Hz like C64
  private tickAccumulator = 0;

  constructor(
    canvas: HTMLCanvasElement,
    config: GameConfig,
    settings: GameSettings,
    onGameOver: (stats: { score: number; crashes: number; completions: number; conflicts: number }) => void
  ) {
    this.config = config;
    this.onGameOver = onGameOver;

    const ctx = canvas.getContext('2d');
    if (!ctx) throw new Error('Could not get 2D context');
    this.ctx = ctx;
    this.ctx.imageSmoothingEnabled = false;

    this.renderer = new Renderer(this.ctx);
    this.inputManager = new InputManager(canvas);
    this.audioManager = new AudioManager(settings);

    this.state = this.initializeGameState();
  }

  private initializeGameState(): GameState {
    const skill = SKILL_LEVELS[this.config.skillLevel];
    const airport = AIRPORTS[this.config.airport];

    return {
      phase: 'playing',
      time: 0,
      score: 0,
      aircraft: [],
      runways: airport.runways.map((r, i) => ({
        ...r,
        id: i,
        occupied: false,
        approachingAircraft: null
      })),
      messages: [],
      spawnTimer: 0,
      spawnInterval: skill.spawnInterval,
      maxAircraft: skill.maxAircraft,
      stats: {
        crashes: 0,
        completions: 0,
        conflicts: 0,
        emergencyLandings: 0,
        flightDelays: 0,
        badExits: 0
      },
      weather: 'clear',
      visibility: 100,
      selectedAircraft: null,
      paused: false,
      gameTime: 0,
      shiftDuration: 300 // 5 minutes per shift
    };
  }

  start() {
    if (this.isRunning) return;
    this.isRunning = true;
    this.isPaused = false;
    this.lastTime = performance.now();
    
    this.audioManager.initialize();
    this.gameLoop(this.lastTime);
  }

  pause() {
    this.isPaused = true;
    this.state.paused = true;
  }

  resume() {
    this.isPaused = false;
    this.state.paused = false;
    this.lastTime = performance.now();
  }

  restart() {
    this.state = this.initializeGameState();
    this.isPaused = false;
    this.state.paused = false;
    this.lastTime = performance.now();
  }

  destroy() {
    this.isRunning = false;
    if (this.animationFrameId !== null) {
      cancelAnimationFrame(this.animationFrameId);
      this.animationFrameId = null;
    }
    this.inputManager.destroy();
    this.audioManager.destroy();
  }

  private gameLoop(currentTime: number) {
    if (!this.isRunning) return;

    const deltaTime = currentTime - this.lastTime;
    this.lastTime = currentTime;

    if (!this.isPaused) {
      this.tickAccumulator += deltaTime;

      // Update at fixed tick rate
      while (this.tickAccumulator >= this.TICK_RATE) {
        this.update(this.TICK_RATE / 1000);
        this.tickAccumulator -= this.TICK_RATE;
      }

      // Render
      this.renderer.render(this.state);
    }

    this.animationFrameId = requestAnimationFrame((time) => this.gameLoop(time));
  }

  private update(dt: number) {
    const state = this.state;
    state.gameTime += dt;

    // Check shift end
    if (state.gameTime >= state.shiftDuration) {
      this.endGame();
      return;
    }

    // Spawn aircraft
    state.spawnTimer += dt;
    if (state.spawnTimer >= state.spawnInterval && state.aircraft.length < state.maxAircraft) {
      this.spawnAircraft();
      state.spawnTimer = 0;
    }

    // Update aircraft
    this.updateAircraft(dt);

    // Check collisions
    this.checkCollisions();

    // Update messages
    this.updateMessages(dt);

    // Update score
    this.updateScore();
  }

  private spawnAircraft() {
    const state = this.state;
    const airport = AIRPORTS[this.config.airport];
    
    const id = `AC${Date.now()}`;
    const type = this.selectAircraftType();
    const airline = this.selectAirline();
    const callsign = `${airline.code}${Math.floor(Math.random() * 900 + 100)}`;
    
    // Spawn at edge of screen
    const edge = Math.floor(Math.random() * 4); // 0: top, 1: right, 2: bottom, 3: left
    let x = 0, y = 0, targetX = 160, targetY = 100;
    
    switch (edge) {
      case 0: x = Math.random() * 320; y = -10; break;
      case 1: x = 330; y = Math.random() * 200; break;
      case 2: x = Math.random() * 320; y = 210; break;
      case 3: x = -10; y = Math.random() * 200; break;
    }

    // Target the nearest VOR or runway
    const vor = airport.vors[Math.floor(Math.random() * airport.vors.length)];
    targetX = vor.x;
    targetY = vor.y;

    const aircraft: Aircraft = {
      id,
      callsign,
      type,
      airline,
      x,
      y,
      targetX,
      targetY,
      altitude: 3000 + Math.random() * 6000,
      speed: 120 + Math.random() * 80,
      heading: Math.atan2(targetY - y, targetX - x) * 180 / Math.PI,
      targetAltitude: 3000,
      targetSpeed: 120,
      state: 'approaching',
      fuel: 100,
      emergency: false,
      assignedRunway: null,
      holdingPattern: false,
      holdTimer: 0,
      clearedToLand: false,
      landed: false,
      crashed: false,
      trail: []
    };

    state.aircraft.push(aircraft);
    this.audioManager.playSound('spawn');
  }

  private selectAircraftType(): string {
    const types = ['B737', 'A320', 'B747', 'B777', 'A330', 'B787', 'A380', 'CRJ', 'E175'];
    return types[Math.floor(Math.random() * types.length)];
  }

  private selectAirline(): { code: string; name: string; color: string } {
    const airlines = [
      { code: 'AA', name: 'American', color: '#ff0000' },
      { code: 'UA', name: 'United', color: '#0000ff' },
      { code: 'DL', name: 'Delta', color: '#cc0000' },
      { code: 'WN', name: 'Southwest', color: '#ff6600' },
      { code: 'BA', name: 'British Airways', color: '#00008b' },
      { code: 'LH', name: 'Lufthansa', color: '#ffcc00' },
      { code: 'AF', name: 'Air France', color: '#002395' },
      { code: 'KL', name: 'KLM', color: '#00a1de' }
    ];
    return airlines[Math.floor(Math.random() * airlines.length)];
  }

  private updateAircraft(dt: number) {
    const state = this.state;

    for (const ac of state.aircraft) {
      if (ac.crashed || ac.landed) continue;

      // Update trail
      if (Math.floor(state.gameTime * 10) % 3 === 0) {
        ac.trail.push({ x: ac.x, y: ac.y });
        if (ac.trail.length > 10) ac.trail.shift();
      }

      // Calculate movement
      const dx = ac.targetX - ac.x;
      const dy = ac.targetY - ac.y;
      const dist = Math.sqrt(dx * dx + dy * dy);

      if (dist > 5) {
        const speed = ac.speed / 3600; // Convert to units per second
        ac.x += (dx / dist) * speed * dt * 50;
        ac.y += (dy / dist) * speed * dt * 50;
        ac.heading = Math.atan2(dy, dx) * 180 / Math.PI;
      }

      // Handle holding pattern
      if (ac.holdingPattern) {
        ac.holdTimer += dt;
        // Circular holding pattern
        const holdRadius = 20;
        const angle = ac.holdTimer * 2;
        ac.x = ac.targetX + Math.cos(angle) * holdRadius;
        ac.y = ac.targetY + Math.sin(angle) * holdRadius;
      }

      // Update fuel
      ac.fuel -= dt * 0.5;
      if (ac.fuel < 20 && !ac.emergency) {
        ac.emergency = true;
        this.addMessage(`${ac.callsign} - EMERGENCY!`, 'emergency');
        this.audioManager.playSound('alert');
      }

      // Check if reached target
      if (dist < 10 && !ac.holdingPattern && !ac.clearedToLand) {
        if (ac.state === 'approaching') {
          ac.state = 'holding';
          ac.holdingPattern = true;
          ac.targetX = ac.x;
          ac.targetY = ac.y;
          this.addMessage(`${ac.callsign} - HOLDING AT VOR`, 'info');
        }
      }

      // Handle landing
      if (ac.clearedToLand && ac.assignedRunway !== null) {
        const runway = state.runways[ac.assignedRunway];
        const rdx = runway.x - ac.x;
        const rdy = runway.y - ac.y;
        const rDist = Math.sqrt(rdx * rdx + rdy * rdy);

        if (rDist < 15) {
          // Landed!
          ac.landed = true;
          ac.state = 'landed';
          runway.occupied = false;
          runway.approachingAircraft = null;
          state.stats.completions++;
          state.score += 100;
          this.addMessage(`${ac.callsign} - CLEAR TO LAND`, 'success');
          this.audioManager.playSound('land');
        }
      }

      // Check bounds
      if (ac.x < -50 || ac.x > 370 || ac.y < -50 || ac.y > 250) {
        if (!ac.crashed && !ac.landed) {
          ac.crashed = true;
          state.stats.crashes++;
          this.addMessage(`${ac.callsign} - CRASHED!`, 'danger');
          this.audioManager.playSound('crash');
        }
      }
    }

    // Remove old aircraft
    state.aircraft = state.aircraft.filter(ac => {
      if (ac.crashed || ac.landed) {
        return state.gameTime - (ac as any).removeTime < 3;
      }
      return true;
    });
  }

  private checkCollisions() {
    const state = this.state;
    const aircraft = state.aircraft.filter(ac => !ac.crashed && !ac.landed);

    for (let i = 0; i < aircraft.length; i++) {
      for (let j = i + 1; j < aircraft.length; j++) {
        const a = aircraft[i];
        const b = aircraft[j];

        const dx = a.x - b.x;
        const dy = a.y - b.y;
        const dist = Math.sqrt(dx * dx + dy * dy);

        if (dist < 15) {
          // Collision!
          if (!a.crashed && !b.crashed) {
            a.crashed = true;
            b.crashed = true;
            state.stats.crashes += 2;
            state.stats.conflicts++;
            this.addMessage(`COLLISION: ${a.callsign} & ${b.callsign}!`, 'danger');
            this.audioManager.playSound('crash');
          }
        } else if (dist < 30 && !(a as any).conflictWarned) {
          // Near miss warning
          (a as any).conflictWarned = true;
          (b as any).conflictWarned = true;
          state.stats.conflicts++;
          this.addMessage(`TRAFFIC ALERT: ${a.callsign}`, 'warning');
          this.audioManager.playSound('alert');
        }
      }
    }
  }

  private updateMessages(dt: number) {
    const state = this.state;
    for (const msg of state.messages) {
      msg.time += dt;
    }
    state.messages = state.messages.filter(m => m.time < 5);
  }

  private updateScore() {
    const state = this.state;
    const skill = SKILL_LEVELS[this.config.skillLevel];
    
    // Score for keeping aircraft safe
    const activeAircraft = state.aircraft.filter(ac => !ac.crashed && !ac.landed).length;
    state.score += activeAircraft * 0.1 * skill.scoreMultiplier;
  }

  private addMessage(text: string, type: 'info' | 'warning' | 'danger' | 'success' | 'emergency') {
    this.state.messages.push({
      text,
      type,
      time: 0
    });
  }

  private endGame() {
    this.isRunning = false;
    this.onGameOver({
      score: Math.floor(this.state.score),
      crashes: this.state.stats.crashes,
      completions: this.state.stats.completions,
      conflicts: this.state.stats.conflicts
    });
  }
}
