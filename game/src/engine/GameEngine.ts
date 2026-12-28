/**
 * Kennedy Approach Game Engine
 * Based on C64 original logic
 */

import { PalEngine } from './PalEngine';
import { C64Random } from './C64Random';

export interface Aircraft {
  id: number;
  x: number;
  y: number;
  speed: number;
  altitude: number;
  callsign: string;
  state: 'approaching' | 'landing' | 'landed' | 'crashed' | 'departing';
  runway: number | null;
  assignedAltitude: number;
  fuel: number;
}

export interface Runway {
  id: number;
  x: number;
  y: number;
  heading: number;
  occupied: boolean;
  aircraftId: number | null;
}

export interface GameState {
  score: number;
  crashes: number;
  landings: number;
  aircraft: Aircraft[];
  runways: Runway[];
  gameTime: number;
  gameOver: boolean;
}

export class GameEngine {
  private palEngine: PalEngine;
  private random: C64Random;
  private state: GameState;
  private lastSpawnTime = 0;
  private spawnInterval = 5000; // ms
  private nextAircraftId = 1;

  constructor() {
    this.palEngine = new PalEngine();
    this.random = new C64Random();
    this.state = this.createInitialState();

    this.palEngine.setOnUpdate((delta) => this.update(delta));
  }

  private createInitialState(): GameState {
    return {
      score: 0,
      crashes: 0,
      landings: 0,
      aircraft: [],
      runways: [
        { id: 0, x: 160, y: 140, heading: 0, occupied: false, aircraftId: null },
        { id: 1, x: 160, y: 60, heading: 180, occupied: false, aircraftId: null },
      ],
      gameTime: 0,
      gameOver: false,
    };
  }

  update(delta: number) {
    if (this.state.gameOver) return;

    this.state.gameTime += delta;

    // Spawn new aircraft
    if (this.state.gameTime * 1000 - this.lastSpawnTime > this.spawnInterval) {
      this.spawnAircraft();
      this.lastSpawnTime = this.state.gameTime * 1000;
    }

    // Update aircraft
    this.updateAircraft(delta);

    // Check collisions
    this.checkCollisions();
  }

  private spawnAircraft() {
    const fromLeft = this.random.nextFloat() > 0.5;
    const x = fromLeft ? -20 : 340;
    const y = this.random.nextInt(40, 160);
    const speed = this.random.nextFloat() * 1.5 + 0.5;
    const altitude = this.random.nextInt(3000, 10000);

    const aircraft: Aircraft = {
      id: this.nextAircraftId++,
      x,
      y,
      speed: fromLeft ? speed : -speed,
      altitude,
      callsign: `FL${this.random.nextInt(100, 999)}`,
      state: 'approaching',
      runway: null,
      assignedAltitude: altitude,
      fuel: 100,
    };

    this.state.aircraft.push(aircraft);
  }

  private updateAircraft(delta: number) {
    for (const ac of this.state.aircraft) {
      // Move aircraft
      ac.x += ac.speed * delta * 60; // Normalize to 60 FPS

      // Decrease fuel
      ac.fuel -= delta * 0.5;

      // Check if out of bounds
      if (ac.x < -30 || ac.x > 350) {
        if (ac.state === 'approaching') {
          // Aircraft left without landing - penalty
          this.state.score -= 5;
        }
        ac.state = 'departing';
      }

      // Check fuel
      if (ac.fuel <= 0) {
        ac.state = 'crashed';
        this.state.crashes++;
        this.state.score -= 50;
      }
    }

    // Remove departed/crashed aircraft
    this.state.aircraft = this.state.aircraft.filter(
      (ac) => ac.state !== 'departing' && ac.state !== 'crashed'
    );
  }

  private checkCollisions() {
    for (let i = 0; i < this.state.aircraft.length; i++) {
      for (let j = i + 1; j < this.state.aircraft.length; j++) {
        const a = this.state.aircraft[i];
        const b = this.state.aircraft[j];

        const dx = a.x - b.x;
        const dy = a.y - b.y;
        const dist = Math.sqrt(dx * dx + dy * dy);

        if (dist < 15) {
          // Collision!
          a.state = 'crashed';
          b.state = 'crashed';
          this.state.crashes += 2;
          this.state.score -= 100;
        }
      }
    }
  }

  assignRunway(aircraftId: number, runwayId: number) {
    const aircraft = this.state.aircraft.find((ac) => ac.id === aircraftId);
    const runway = this.state.runways.find((r) => r.id === runwayId);

    if (!aircraft || !runway || runway.occupied) return false;

    aircraft.runway = runwayId;
    aircraft.state = 'landing';
    runway.occupied = true;
    runway.aircraftId = aircraftId;

    return true;
  }

  getState(): GameState {
    return { ...this.state };
  }

  start() {
    this.palEngine.resume();
  }

  pause() {
    this.palEngine.pause();
  }

  reset() {
    this.state = this.createInitialState();
    this.random.reset();
    this.nextAircraftId = 1;
    this.palEngine.reset();
  }
}
