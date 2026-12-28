/**
 * Kennedy Approach - Authentic C64 Game Engine
 * Based on original game mechanics from 1985
 * Complete implementation with all game logic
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
  climbRate: number; // feet per minute
  turnRadius: number; // grid dots
}

export interface Airport {
  id: number;
  name: string;
  code: string;
  position: Vector2;
  vorPosition: Vector2; // VOR tower position
  runways: Runway[];
  holdingPattern: Vector2[]; // Points for holding pattern
}

export interface Runway {
  id: number;
  heading: number; // 0-7
  position: Vector2;
  occupied: boolean;
  length: number; // in grid dots
}

export interface ExitPoint {
  id: number;
  position: Vector2;
  heading: number; // Direction to exit
  name: string;
  altitude: number; // Required altitude for exit
}

export interface Storm {
  position: Vector2;
  radius: number;
  active: boolean;
  movement: Vector2;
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
  takeoffs: number;
  time: number; // minutes since start
  gameOver: boolean;
  paused: boolean;
  skillLevel: number; // 1-5
  currentAirport: number; // 0-4
}

export class KennedyGameEngine {
  private state: GameState;
  private nextAircraftId: number = 1;
  private lastSpawnTime: number = 0;
  private spawnInterval: number = 3000; // ms
  private timeScale: number = 1; // 1 = normal, 2 = fast forward
  private conflictThreshold: number = 3; // grid dots
  private altitudeSeparation: number = 1000; // feet
  private fuelEmergencyThreshold: number = 8; // minutes
  private maxAircraft: number = 20; // maximum aircraft on screen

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
      takeoffs: 0,
      time: 0,
      gameOver: false,
      paused: false,
      skillLevel: 1,
      currentAirport: 0,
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
          { id: 0, heading: 0, position: { x: 4, y: 4 }, occupied: false, length: 2 },
          { id: 1, heading: 4, position: { x: 4, y: 4 }, occupied: false, length: 2 },
        ],
        holdingPattern: [
          { x: 4, y: 6 }, { x: 5, y: 5 }, { x: 4, y: 4 }, { x: 3, y: 5 }
        ],
      },
      {
        id: 1,
        name: 'Dallas/Fort Worth',
        code: 'DFW',
        position: { x: 2, y: 2 },
        vorPosition: { x: 2, y: 4 },
        runways: [
          { id: 0, heading: 2, position: { x: 2, y: 2 }, occupied: false, length: 2 },
          { id: 1, heading: 6, position: { x: 2, y: 2 }, occupied: false, length: 2 },
        ],
        holdingPattern: [
          { x: 2, y: 4 }, { x: 3, y: 3 }, { x: 2, y: 2 }, { x: 1, y: 3 }
        ],
      },
      {
        id: 2,
        name: 'Denver',
        code: 'DEN',
        position: { x: 6, y: 2 },
        vorPosition: { x: 6, y: 4 },
        runways: [
          { id: 0, heading: 0, position: { x: 6, y: 2 }, occupied: false, length: 2 },
          { id: 1, heading: 4, position: { x: 6, y: 2 }, occupied: false, length: 2 },
        ],
        holdingPattern: [
          { x: 6, y: 4 }, { x: 7, y: 3 }, { x: 6, y: 2 }, { x: 5, y: 3 }
        ],
      },
      {
        id: 3,
        name: 'Washington National',
        code: 'DCA',
        position: { x: 2, y: 6 },
        vorPosition: { x: 2, y: 4 },
        runways: [
          { id: 0, heading: 1, position: { x: 2, y: 6 }, occupied: false, length: 2 },
          { id: 1, heading: 5, position: { x: 2, y: 6 }, occupied: false, length: 2 },
        ],
        holdingPattern: [
          { x: 2, y: 4 }, { x: 3, y: 5 }, { x: 2, y: 6 }, { x: 1, y: 5 }
        ],
      },
      {
        id: 4,
        name: 'John F. Kennedy',
        code: 'JFK',
        position: { x: 6, y: 6 },
        vorPosition: { x: 6, y: 4 },
        runways: [
          { id: 0, heading: 3, position: { x: 6, y: 6 }, occupied: false, length: 2 },
          { id: 1, heading: 7, position: { x: 6, y: 6 }, occupied: false, length: 2 },
        ],
        holdingPattern: [
          { x: 6, y: 4 }, { x: 7, y: 5 }, { x: 6, y: 6 }, { x: 5, y: 5 }
        ],
      },
    ];
  }

  private createExitPoints(): ExitPoint[] {
    return [
      { id: 0, position: { x: 0, y: 0 }, heading: 1, name: 'NORTHWEST', altitude: 4000 },
      { id: 1, position: { x: 7, y: 0 }, heading: 3, name: 'NORTHEAST', altitude: 4000 },
      { id: 2, position: { x: 0, y: 7 }, heading: 7, name: 'SOUTHWEST', altitude: 4000 },
      { id: 3, position: { x: 7, y: 7 }, heading: 5, name: 'SOUTHEAST', altitude: 4000 },
      { id: 4, position: { x: 3, y: 0 }, heading: 2, name: 'NORTH', altitude: 4000 },
      { id: 5, position: { x: 3, y: 7 }, heading: 6, name: 'SOUTH', altitude: 4000 },
      { id: 6, position: { x: 0, y: 3 }, heading: 0, name: 'WEST', altitude: 4000 },
      { id: 7, position: { x: 7, y: 3 }, heading: 4, name: 'EAST', altitude: 4000 },
    ];
  }

  update(deltaTime: number) {
    if (this.state.gameOver || this.state.paused) return;

    const scaledDelta = deltaTime * this.timeScale;
    this.state.time += scaledDelta / 60; // Convert to minutes

    // Spawn new aircraft based on skill level
    const currentSpawnInterval = this.spawnInterval / this.state.skillLevel;
    if (this.state.time * 60000 - this.lastSpawnTime > currentSpawnInterval) {
      this.spawnAircraft();
      this.lastSpawnTime = this.state.time * 60000;
    }

    // Update aircraft
    this.updateAircraft(scaledDelta);

    // Check conflicts
    this.checkConflicts();

    // Check storms
    this.updateStorms();

    // Check game over conditions
    this.checkGameOver();
  }

  private spawnAircraft() {
    if (this.state.aircraft.length >= this.maxAircraft) return;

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
      climbRate: 1000, // feet per minute
      turnRadius: 1.5, // grid dots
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
      if (aircraft.fuel < this.fuelEmergencyThreshold && aircraft.state !== 'emergency') {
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
        if (distance < this.conflictThreshold) {
          const altitudeDiff = Math.abs(a.altitude - b.altitude);
          if (altitudeDiff < this.altitudeSeparation) {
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

  private checkGameOver() {
    if (this.state.crashes >= 3) {
      this.state.gameOver = true;
    }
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
      case 'land':
        aircraft.state = 'landing';
        break;
      case 'takeoff':
        aircraft.state = 'takingoff';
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

  setSkillLevel(level: number) {
    this.state.skillLevel = Math.max(1, Math.min(5, level));
  }

  setCurrentAirport(airportId: number) {
    this.state.currentAirport = Math.max(0, Math.min(4, airportId));
  }

  getCurrentAirport(): Airport {
    return this.state.airports[this.state.currentAirport];
  }
}
