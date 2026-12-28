/**
 * PAL Engine - C64 timing emulation
 * Based on Locomotion's approach
 */

export const PAL_FPS = 50; // 50Hz PAL
export const PAL_FRAME_MS = 1000 / PAL_FPS; // 20ms per frame
export const PAL_TICKS_PER_FRAME = 1;

export interface PalState {
  frame: number;
  tick: number;
  time: number; // seconds
  paused: boolean;
}

export class PalEngine {
  private state: PalState = {
    frame: 0,
    tick: 0,
    time: 0,
    paused: false,
  };

  private lastFrameTime = 0;
  private accumulator = 0;
  private onUpdate: ((delta: number) => void) | null = null;
  private onFrame: ((frame: number) => void) | null = null;

  constructor() {
    this.lastFrameTime = performance.now();
  }

  setOnUpdate(callback: (delta: number) => void) {
    this.onUpdate = callback;
  }

  setOnFrame(callback: (frame: number) => void) {
    this.onFrame = callback;
  }

  update(currentTime: number) {
    if (this.state.paused) return;

    const delta = currentTime - this.lastFrameTime;
    this.lastFrameTime = currentTime;
    this.accumulator += delta;

    // Fixed timestep at PAL rate
    while (this.accumulator >= PAL_FRAME_MS) {
      this.tick();
      this.accumulator -= PAL_FRAME_MS;
    }

    // Call update with delta time
    if (this.onUpdate) {
      this.onUpdate(delta / 1000);
    }
  }

  private tick() {
    this.state.frame++;
    this.state.tick++;
    this.state.time += PAL_FRAME_MS / 1000;

    if (this.onFrame) {
      this.onFrame(this.state.frame);
    }
  }

  pause() {
    this.state.paused = true;
  }

  resume() {
    this.state.paused = false;
    this.lastFrameTime = performance.now();
  }

  getState(): PalState {
    return { ...this.state };
  }

  reset() {
    this.state = {
      frame: 0,
      tick: 0,
      time: 0,
      paused: false,
    };
    this.lastFrameTime = performance.now();
    this.accumulator = 0;
  }
}
