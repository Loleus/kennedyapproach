// SID sound for the port, modelled on the original voice-2 beep
// player (K.PRG $8EA0-$8F49, sequencer in N.PRG):
//   - square wave (ctrl $80 = gate + square), pulse width $07
//   - $FF note: PW $1C, freq $00/$F0, ctrl $81 (a harsh tick)
//   - $FE: gate off (rest)
//   - volume ramped through $D418 with the filter open ($F0/$41
//     init in N.PRG $C544: SID registers $D400-$D40E cleared)
// The original has no music during the radar shift — voice 2 is
// used for short UI/radio beeps.  The port maps game events onto
// the same kind of beeps:
//   menu cursor move   -> short tick
//   menu confirm       -> two rising ticks
//   menu deny          -> low buzz
//   radio readback     -> one short blip (per printed message)
//   touchdown          -> two-note chime
//   crash              -> noise burst + falling tone
//   conflict onset     -> double alarm blip
//   shift evaluation   -> short fanfare (rising / falling if fired)
//
// WebAudio implementation: one square oscillator per beep through
// a master gain (the $D418 volume).  The context is created lazily
// on the first user gesture (browser autoplay policy).

interface ToneOpts { type?: OscillatorType; vol?: number; slideTo?: number }

export type SidProfile = '6581-r2' | '6581-r4' | '8580';

// Per-profile analog colour approximation (the port beeps through
// WebAudio squares, not a cycle-accurate SID): each MOS revision
// gets its own lowpass cutoff/resonance + level trim on the master
// chain, so switching profiles is audible on the test beeps.
const PROFILE_TONE: Record<SidProfile, { freq: number; q: number; trim: number }> = {
  '6581-r2': { freq: 5200, q: 0.7, trim: 1.0 },
  '6581-r4': { freq: 3600, q: 0.9, trim: 0.92 },
  '8580': { freq: 7600, q: 0.5, trim: 1.06 },
};

class SidVoice {
  private ctx: AudioContext | null = null;
  private master: GainNode | null = null;
  private filter: BiquadFilterNode | null = null;
  private trimGain: GainNode | null = null;
  profile: SidProfile = '6581-r2';
  muted = false;
  volume = 1;
  // category switches (Audio options): UI clicks, radio blips, game alarms
  uiEnabled = true;
  radioEnabled = true;
  gameEnabled = true;

  ensure(): void {
    if (!this.ctx) {
      const AC = window.AudioContext || (window as unknown as { webkitAudioContext?: typeof AudioContext }).webkitAudioContext;
      if (!AC) return;
      this.ctx = new AC();
      this.master = this.ctx.createGain();
      this.master.gain.value = this.muted ? 0 : 0.14 * this.volume;
      this.filter = this.ctx.createBiquadFilter();
      this.filter.type = 'lowpass';
      this.trimGain = this.ctx.createGain();
      this.applyProfile();
      this.master.connect(this.filter);
      this.filter.connect(this.trimGain);
      this.trimGain.connect(this.ctx.destination);
    }
    if (this.ctx.state === 'suspended') void this.ctx.resume();
  }

  private applyProfile(): void {
    const t = PROFILE_TONE[this.profile];
    if (this.filter) {
      this.filter.frequency.value = t.freq;
      this.filter.Q.value = t.q;
    }
    if (this.trimGain) this.trimGain.gain.value = t.trim;
  }

  setProfile(p: SidProfile): void {
    this.profile = p;
    this.applyProfile();
  }

  setMuted(m: boolean): void {
    this.muted = m;
    if (this.master && this.ctx) {
      this.master.gain.setValueAtTime(m ? 0 : 0.14 * this.volume, this.ctx.currentTime);
    }
  }

  setVolume(v: number): void {
    this.volume = Math.max(0, Math.min(1, v));
    if (this.master && this.ctx) {
      this.master.gain.setValueAtTime(this.muted ? 0 : 0.14 * this.volume, this.ctx.currentTime);
    }
  }

  private tone(freq: number, atMs: number, durMs: number, opts: ToneOpts = {}): void {
    if (!this.ctx || !this.master || this.muted) return;
    const t0 = this.ctx.currentTime + atMs / 1000;
    const osc = this.ctx.createOscillator();
    osc.type = opts.type ?? 'square';
    osc.frequency.setValueAtTime(freq, t0);
    if (opts.slideTo) osc.frequency.exponentialRampToValueAtTime(Math.max(20, opts.slideTo), t0 + durMs / 1000);
    const g = this.ctx.createGain();
    const v = opts.vol ?? 0.5;
    g.gain.setValueAtTime(0, t0);
    g.gain.linearRampToValueAtTime(v, t0 + 0.004);
    g.gain.setValueAtTime(v, t0 + Math.max(0.004, durMs / 1000 - 0.01));
    g.gain.linearRampToValueAtTime(0, t0 + durMs / 1000);
    osc.connect(g).connect(this.master);
    osc.start(t0);
    osc.stop(t0 + durMs / 1000 + 0.05);
  }

  private noise(atMs: number, durMs: number, vol = 0.7): void {
    if (!this.ctx || !this.master || this.muted) return;
    const t0 = this.ctx.currentTime + atMs / 1000;
    const len = Math.max(1, Math.floor(this.ctx.sampleRate * durMs / 1000));
    const buf = this.ctx.createBuffer(1, len, this.ctx.sampleRate);
    const data = buf.getChannelData(0);
    for (let i = 0; i < len; i++) data[i] = Math.random() * 2 - 1;
    const src = this.ctx.createBufferSource();
    src.buffer = buf;
    const f = this.ctx.createBiquadFilter();
    f.type = 'lowpass';
    f.frequency.setValueAtTime(3200, t0);
    f.frequency.exponentialRampToValueAtTime(240, t0 + durMs / 1000);
    const g = this.ctx.createGain();
    g.gain.setValueAtTime(vol, t0);
    g.gain.exponentialRampToValueAtTime(0.01, t0 + durMs / 1000);
    src.connect(f).connect(g).connect(this.master);
    src.start(t0);
  }

  clear(): void { /* prompt confirmed: original gate-off ($FE) */ }

  move(): void { if (this.uiEnabled) this.tone(990, 0, 35, { vol: 0.32 }); }
  confirm(): void { if (!this.uiEnabled) return; this.tone(660, 0, 60, { vol: 0.4 }); this.tone(990, 55, 85, { vol: 0.4 }); }
  deny(): void { if (this.uiEnabled) this.tone(165, 0, 150, { vol: 0.45 }); }
  radio(): void { if (this.radioEnabled) this.tone(1560, 0, 42, { vol: 0.22 }); }
  land(): void { if (!this.gameEnabled) return; this.tone(784, 0, 80, { vol: 0.4 }); this.tone(1175, 70, 140, { vol: 0.4 }); }
  crash(): void { if (!this.gameEnabled) return; this.noise(0, 380, 0.8); this.tone(300, 0, 380, { vol: 0.4, slideTo: 42 }); }
  conflict(): void { if (!this.gameEnabled) return; this.tone(1560, 0, 60, { vol: 0.35 }); this.tone(1560, 90, 60, { vol: 0.35 }); }
  fanfare(fired: boolean): void {
    if (!this.gameEnabled) return;
    if (fired) {
      this.tone(392, 0, 140, { vol: 0.4 });
      this.tone(330, 130, 140, { vol: 0.4 });
      this.tone(262, 260, 260, { vol: 0.4 });
    } else {
      this.tone(523, 0, 100, { vol: 0.4 });
      this.tone(659, 90, 100, { vol: 0.4 });
      this.tone(784, 180, 100, { vol: 0.4 });
      this.tone(1047, 270, 220, { vol: 0.42 });
    }
  }
  demoStart(): void { if (!this.uiEnabled) return; this.tone(880, 0, 70, { vol: 0.38 }); this.tone(880, 90, 70, { vol: 0.38 }); }
}

export const sid = new SidVoice();
