import type { GameSettings } from '../App';

export class AudioManager {
  private settings: GameSettings;
  private audioContext: AudioContext | null = null;
  private masterGain: GainNode | null = null;
  private initialized = false;

  constructor(settings: GameSettings) {
    this.settings = settings;
  }

  async initialize() {
    if (this.initialized) return;

    try {
      this.audioContext = new (window.AudioContext || (window as any).webkitAudioContext)();
      this.masterGain = this.audioContext.createGain();
      this.masterGain.gain.value = 0.3;
      this.masterGain.connect(this.audioContext.destination);
      this.initialized = true;
    } catch (e) {
      console.warn('Audio not available:', e);
    }
  }

  playSound(type: string) {
    if (!this.settings.soundEnabled || !this.initialized || !this.audioContext || !this.masterGain) {
      return;
    }

    // Resume context if suspended (browser autoplay policy)
    if (this.audioContext.state === 'suspended') {
      this.audioContext.resume();
    }

    switch (type) {
      case 'spawn':
        this.playTone(440, 0.1, 'square');
        break;
      case 'alert':
        this.playTone(880, 0.2, 'sawtooth');
        setTimeout(() => this.playTone(660, 0.2, 'sawtooth'), 100);
        break;
      case 'crash':
        this.playNoise(0.5);
        break;
      case 'land':
        this.playTone(523, 0.1, 'sine');
        setTimeout(() => this.playTone(659, 0.1, 'sine'), 100);
        setTimeout(() => this.playTone(784, 0.2, 'sine'), 200);
        break;
      case 'select':
        this.playTone(330, 0.05, 'square');
        break;
      case 'command':
        this.playTone(550, 0.08, 'triangle');
        break;
      case 'warning':
        this.playTone(220, 0.15, 'sawtooth');
        break;
      case 'success':
        this.playTone(523, 0.1, 'sine');
        setTimeout(() => this.playTone(659, 0.1, 'sine'), 80);
        setTimeout(() => this.playTone(784, 0.15, 'sine'), 160);
        break;
      default:
        this.playTone(440, 0.1, 'square');
    }
  }

  private playTone(frequency: number, duration: number, type: OscillatorType) {
    if (!this.audioContext || !this.masterGain) return;

    const oscillator = this.audioContext.createOscillator();
    const gainNode = this.audioContext.createGain();

    oscillator.type = type;
    oscillator.frequency.value = frequency;

    gainNode.gain.setValueAtTime(0.3, this.audioContext.currentTime);
    gainNode.gain.exponentialRampToValueAtTime(0.01, this.audioContext.currentTime + duration);

    oscillator.connect(gainNode);
    gainNode.connect(this.masterGain);

    oscillator.start(this.audioContext.currentTime);
    oscillator.stop(this.audioContext.currentTime + duration);
  }

  private playNoise(duration: number) {
    if (!this.audioContext || !this.masterGain) return;

    const bufferSize = this.audioContext.sampleRate * duration;
    const buffer = this.audioContext.createBuffer(1, bufferSize, this.audioContext.sampleRate);
    const data = buffer.getChannelData(0);

    for (let i = 0; i < bufferSize; i++) {
      data[i] = (Math.random() * 2 - 1) * (1 - i / bufferSize);
    }

    const source = this.audioContext.createBufferSource();
    const gainNode = this.audioContext.createGain();
    const filter = this.audioContext.createBiquadFilter();

    filter.type = 'lowpass';
    filter.frequency.value = 1000;

    source.buffer = buffer;
    gainNode.gain.setValueAtTime(0.5, this.audioContext.currentTime);
    gainNode.gain.exponentialRampToValueAtTime(0.01, this.audioContext.currentTime + duration);

    source.connect(filter);
    filter.connect(gainNode);
    gainNode.connect(this.masterGain);

    source.start(this.audioContext.currentTime);
  }

  // SID-style effects (placeholder for future WebSid integration)
  playSIDEffect(effectId: number) {
    if (!this.settings.soundEnabled) return;

    // Different SID effect patterns
    switch (effectId) {
      case 1: // Radar ping
        this.playTone(1200, 0.3, 'sine');
        break;
      case 2: // Alert
        for (let i = 0; i < 3; i++) {
          setTimeout(() => this.playTone(800, 0.1, 'square'), i * 150);
        }
        break;
      case 3: // Crash
        this.playNoise(0.8);
        break;
      case 4: // Success chime
        this.playTone(523, 0.15, 'sine');
        setTimeout(() => this.playTone(659, 0.15, 'sine'), 100);
        setTimeout(() => this.playTone(784, 0.2, 'sine'), 200);
        setTimeout(() => this.playTone(1047, 0.3, 'sine'), 300);
        break;
    }
  }

  destroy() {
    if (this.audioContext) {
      this.audioContext.close();
      this.audioContext = null;
    }
    this.initialized = false;
  }
}
