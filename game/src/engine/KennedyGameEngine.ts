/**
 * Kennedy Approach - Authentic C64 Game Engine
 * Based on original game mechanics from 1985
 */

export interface Vector2 {
  x: number;
  y: number;
}

export interface Aircraft {
  id: number;
  callsign: string;
  type: 'light' | 'jet' | 'concorde';
  position: Vector2;
  heading: number; // 0-7 (8 compass directions)
  altitude: number; // in feet (1000, 2000, 3000, 4000, 5000)
  speed: number; // grid dots per minute
  fuel: number; // minutes
  state: 'approaching' | 'holding' | 'landing' | 'takingoff' | 'cruising' | 'emergency' | 'departed';
  targetAirport: number | null;
  exitPoint: number | null;
  trail: Vector2[];
}

export interface Airport {
  id: number;
  name: string;
  code: string;
  position: Vector2;
  vorPosition: Vector2; // VOR tower position
  runways: Runway[];
}

export interface Runway {
  id: number;
  heading: number; // 0-7
  position: Vector2;
  occupied: boolean;
}

export interface ExitPoint {
  id: number;
  position: Vector2;
  heading: number; // Direction to exit
  name: string;
}

export interface Storm {
  position: Vector2;
  radius: number;
  active: boolean;
}

export interface GameState {
  aircraft: Aircraft[];
  airports: Airport[];
  exitPoints: ExitPoint[];
  storms: Storm[];
  score: number;
  crashes: number;
  conflicts: number;
  landings: number;
  time: number; // minutes since start
  gameOver: boolean;
  paused: boolean;
}

export class KennedyGameEngine {
  private state: GameState;
  private nextAircraftId: number = 1;
  private lastSpawnTime: number = 0;
  private spawnInterval: number = 3000; // ms

  private timeScale: number = 1; // 1 = normal, 2 = fast forward

  constructor() {
    this.state = this.createInitialState();
  }

  private createInitialState(): GameState {
    return {
      aircraft: [],
      airports: this.createAirports(),
      exitPoints: this.createExitPoints(),
      storms: [],
      score: 0,
      crashes: 0,
      conflicts: 0,
      landings: 0,
      time: 0,
      gameOver: false,
      paused: false,
    };
  }

  private createAirports(): Airport[] {
    return [
      {
        id: 0,
        name: 'Atlanta',
        code: 'ATL',
        position: { x: 4, y: 4 },
        vorPosition: { x: 4, y: 6 },
        runways: [
          { id: 0, heading: 0, position: { x: 4, y: 4 }, occupied: false },
          { id: 1, heading: 4, position: { x: 4, y: 4 }, occupied: false },
        ],
      },
    ];
  }

  private createExitPoints(): ExitPoint[] {
    return [
      { id: 0, position: { x: 0, y: 0 }, heading: 1, name: 'NORTHWEST' },
      { id: 1, position: { x: 7, y: 0 }, heading: 3, name: 'NORTHEAST' },
      { id: 2, position: { x: 0, y: 7 }, heading: 7, name: 'SOUTHWEST' },
      { id: 3, position: { x: 7, y: 7 }, heading: 5, name: 'SOUTHEAST' },
      { id: 4, position: { x: 3, y: 0 }, heading: 2, name: 'NORTH' },
      { id: 5, position: { x: 3, y: 7 }, heading: 6, name: 'SOUTH' },
      { id: 6, position: { x: 0, y: 3 }, heading: 0, name: 'WEST' },
      { id: 7, position: { x: 7, y: 3 }, heading: 4, name: 'EAST' },
    ];
  }

  update(deltaTime: number) {
    if (this.state.gameOver || this.state.paused) return;

    const scaledDelta = deltaTime * this.timeScale;
    this.state.time += scaledDelta / 60; // Convert to minutes

    // Spawn new aircraft
    if (this.state.time * 60000 - this.lastSpawnTime > this.spawnInterval) {
      this.spawnAircraft();
      this.lastSpawnTime = this.state.time * 60000;
    }

    // Update aircraft
    this.updateAircraft(scaledDelta);

    // Check conflicts
    this.checkConflicts();

    // Check storms
    this.updateStorms();
  }

  private spawnAircraft() {
    const types: ('light' | 'jet' | 'concorde')[] = ['light', 'jet', 'concorde'];
    const type = types[Math.floor(Math.random() * types.length)];

    const aircraft: Aircraft = {
      id: this.nextAircraftId++,
      callsign: this.generateCallsign(),
      type,
      position: this.getRandomEdgePosition(),
      heading: this.getRandomHeading(),
      altitude: type === 'concorde' ? 5000 : 3000,
      speed: type === 'light' ? 2 : type === 'jet' ? 4 : 8,
      fuel: type === 'light' ? 60 : 15,
      state: 'approaching',
      targetAirport: null,
      exitPoint: null,
      trail: [],
    };

    this.state.aircraft.push(aircraft);
  }

  private getRandomEdgePosition(): Vector2 {
    const edge = Math.floor(Math.random() * 4);
    switch (edge) {
      case 0: return { x: Math.random() * 7, y: 0 }; // Top
      case 1: return { x: 7, y: Math.random() * 7 }; // Right
      case 2: return { x: Math.random() * 7, y: 7 }; // Bottom
      default: return { x: 0, y: Math.random() * 7 }; // Left
    }
  }

  private getRandomHeading(): number {
    return Math.floor(Math.random() * 8);
  }

  private generateCallsign(): string {
    const airlines = ['AA', 'UA', 'DL', 'WN', 'B6', 'AS', 'F9', 'NK'];
    const airline = airlines[Math.floor(Math.random() * airlines.length)];
    const number = Math.floor(Math.random() * 9000) + 1000;
    return `${airline}${number}`;
  }

  private updateAircraft(deltaTime: number) {
    for (const aircraft of this.state.aircraft) {
      // Move aircraft
      const dx = Math.cos(aircraft.heading * Math.PI / 4) * aircraft.speed * deltaTime / 60;
      const dy = Math.sin(aircraft.heading * Math.PI / 4) * aircraft.speed * deltaTime / 60;

      aircraft.position.x += dx;
      aircraft.position.y += dy;

      // Add to trail
      aircraft.trail.push({ ...aircraft.position });
      if (aircraft.trail.length > 20) aircraft.trail.shift();

      // Decrease fuel
      aircraft.fuel -= deltaTime / 60;

      // Check fuel emergency
      if (aircraft.fuel < 8 && aircraft.state !== 'emergency') {
        aircraft.state = 'emergency';
        this.state.score -= 10;
      }

      // Check if out of bounds
      if (aircraft.position.x < -1 || aircraft.position.x > 8 ||
          aircraft.position.y < -1 || aircraft.position.y > 8) {
        this.handleAircraftExit(aircraft);
      }
    }

    // Remove departed aircraft
    this.state.aircraft = this.state.aircraft.filter(ac => ac.state !== 'departed');
  }

  private handleAircraftExit(aircraft: Aircraft) {
    if (aircraft.state === 'cruising' && aircraft.exitPoint !== null) {
      // Successful exit
      this.state.score += 10;
      this.state.landings++;
    } else {
      // Missed exit
      this.state.score -= 5;
    }
    aircraft.state = 'departed';
  }

  private checkConflicts() {
    for (let i = 0; i < this.state.aircraft.length; i++) {
      for (let j = i + 1; j < this.state.aircraft.length; j++) {
        const a = this.state.aircraft[i];
        const b = this.state.aircraft[j];

        const dx = a.position.x - b.position.x;
        const dy = a.position.y - b.position.y;
        const distance = Math.sqrt(dx * dx + dy * dy);

        // Check separation
        if (distance < 3) {
          const altitudeDiff = Math.abs(a.altitude - b.altitude);
          if (altitudeDiff < 1000) {
            // Conflict!
            this.state.conflicts++;
            this.state.score -= 5;
          }
        }
      }
    }
  }

  private updateStorms() {
    // TODO: Implement storm movement and aircraft avoidance
  }

  // Public API for game control
  selectAircraft(aircraftId: number): Aircraft | null {
    return this.state.aircraft.find(ac => ac.id === aircraftId) || null;
  }

  commandAircraft(aircraftId: number, command: string, value: number) {
    const aircraft = this.selectAircraft(aircraftId);
    if (!aircraft) return;

    switch (command) {
      case 'turn':
        aircraft.heading = (aircraft.heading + value) % 8;
        break;
      case 'climb':
        aircraft.altitude = Math.min(aircraft.altitude + value, 5000);
        break;
      case 'descend':
        aircraft.altitude = Math.max(aircraft.altitude - value, 0);
        break;
      case 'exit':
        aircraft.exitPoint = value;
        aircraft.state = 'cruising';
        break;
    }
  }

  getState(): GameState {
    return { ...this.state };
  }

  start() {
    this.state.paused = false;
  }

  pause() {
    this.state.paused = true;
  }

  reset() {
    this.state = this.createInitialState();
    this.nextAircraftId = 1;
    this.lastSpawnTime = 0;
  }

  setTimeScale(scale: number) {
    this.timeScale = scale;
  }

  getTimeScale(): number {
    return this.timeScale;
  }
}
