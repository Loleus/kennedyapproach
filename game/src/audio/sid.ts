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
//   radio readback     -> ESS speech queue (see below)
//   touchdown          -> CLEAR->LAND speech only (no chime)
//   crash              -> filtered noise burst
//   conflict onset     -> one short high tick
//   shift evaluation   -> silent (original BASIC screen)
//
// WebAudio implementation: one square oscillator per beep through
// a master gain (the $D418 volume).  The context is created lazily
// on the first user gesture (browser autoplay policy).
//
// Spoken messages are the original ESS recordings: tick-accurate
// sample streams captured from the N.PRG driver + J.PRG data
// (audio/essData.ts), played through the same queue semantics as
// K.PRG $8EA5/$8EE0 — codes 0-44 select a phrase, $81/$82 select
// the pilot voice pitch ($C56F/$C571 = 00/$FF and $64/$FD; each
// voice is stored as its own captured tick stream and played at
// rate 1.0, no resampling), $FF is the squelch/noise burst before
// a new speaker, $FE ends the message and $80 stops the queue.
// A new playRadio call flushes the previous message ($80 stop),
// like the original builders.

import { ESS_VOICE0, ESS_VOICE1, ESS_RATE } from './essData';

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

  // every scheduled tone/noise source, so clear() can silence ALL
  // sound (speech queue + beeps) when a shift/demo ends
  private toneSrcs = new Set<AudioScheduledSourceNode>();
  private pulseWaveCache: PeriodicWave | null = null;
  // SID voice-2 style narrow pulse (PW ~$07 of $FFF): a short harsh
  // tick, not a 50%-duty PC-speaker square (which read as artificial
  // synth beeps over the ESS speech)
  private pulseWave(): PeriodicWave {
    if (!this.pulseWaveCache && this.ctx) {
      const N = 24, d = 0.06;
      const re = new Float32Array(N + 1), im = new Float32Array(N + 1);
      for (let n = 1; n <= N; n++) im[n] = Math.sin(2 * Math.PI * n * d) / (Math.PI * n);
      this.pulseWaveCache = this.ctx.createPeriodicWave(re, im, { disableNormalization: true });
    }
    return this.pulseWaveCache!;
  }

  private tone(freq: number, atMs: number, durMs: number, opts: ToneOpts = {}): void {
    if (!this.ctx || !this.master || this.muted) return;
    const t0 = this.ctx.currentTime + atMs / 1000;
    const osc = this.ctx.createOscillator();
    osc.setPeriodicWave(this.pulseWave());
    osc.frequency.setValueAtTime(freq, t0);
    if (opts.slideTo) osc.frequency.exponentialRampToValueAtTime(Math.max(20, opts.slideTo), t0 + durMs / 1000);
    const g = this.ctx.createGain();
    const v = opts.vol ?? 0.5;
    g.gain.setValueAtTime(0, t0);
    g.gain.linearRampToValueAtTime(v, t0 + 0.002);
    g.gain.setValueAtTime(v, t0 + Math.max(0.002, durMs / 1000 - 0.008));
    g.gain.linearRampToValueAtTime(0, t0 + durMs / 1000);
    osc.connect(g).connect(this.master);
    osc.start(t0);
    const stopAt = t0 + durMs / 1000 + 0.05;
    osc.stop(stopAt);
    this.toneSrcs.add(osc);
    osc.onended = () => { this.toneSrcs.delete(osc); };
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
    this.toneSrcs.add(src);
    src.onended = () => { this.toneSrcs.delete(src); };
  }

  // Silence EVERYTHING now: speech queue ($80 stop semantics) plus
  // all pending beeps/noise.  Called on shift end, demo exit and
  // menu entry — without it, WebAudio sources scheduled seconds
  // ahead kept playing over the evaluation screen.
  clear(): void {
    this.stopRadioQueue();
    if (!this.ctx) return;
    const t = this.ctx.currentTime;
    for (const s of this.toneSrcs) {
      try { s.stop(t); } catch { /* already ended */ }
    }
    this.toneSrcs.clear();
  }

  // ----- ESS speech phrases (original recordings, essData.ts) -----
  // phraseBufs[voice][idx]: voice 0 = $81 pitch stream, 1 = $82 stream.
  // Each voice is its own tick-accurate capture played at rate 1.0 —
  // no resampling pitch-shift (that raised e.g. the phrase-19
  // "roger" tail by x1.23 while other phrases sat at ~x1.1).
  private phraseBufs: (AudioBuffer | null)[][] | null = null;
  private radioVoice = 0; // 0 = $81 pitch, 1 = $82 pitch
  private radioSrcs: AudioBufferSourceNode[] = [];
  private radioEndAt = 0; // ctx time the queued speech drains at

  private phraseBuffer(idx: number, voice: number): AudioBuffer | null {
    if (!this.ctx) return null;
    if (!this.phraseBufs) this.phraseBufs = [ESS_VOICE0.map(() => null), ESS_VOICE1.map(() => null)];
    if (this.phraseBufs[voice][idx]) return this.phraseBufs[voice][idx];
    const ph = (voice === 1 ? ESS_VOICE1 : ESS_VOICE0)[idx];
    if (!ph) return null;
    const bin = atob(ph.b64);
    const raw = new Float32Array(ph.n);
    for (let i = 0; i < ph.n; i++) {
      const b = bin.charCodeAt(i >> 1);
      const v = (i & 1) === 0 ? (b & 0x0F) : (b >> 4) & 0x0F;
      raw[i] = (v - 7.5) / 7.5; // ESS silence sits at volume 7-8
    }
    // resample ESS_RATE (CIA2 timer tick, latch $65 -> 9659 Hz) -> ctx rate
    const sr = this.ctx.sampleRate;
    const len = Math.max(1, Math.round((raw.length * sr) / ESS_RATE));
    const buf = this.ctx.createBuffer(1, len, sr);
    const out = buf.getChannelData(0);
    for (let i = 0; i < len; i++) {
      const p = (i * ESS_RATE) / sr;
      const j = Math.floor(p);
      const f = p - j;
      const a = raw[j] ?? 0;
      const b = raw[j + 1] ?? a;
      out[i] = a + (b - a) * f;
    }
    this.phraseBufs[voice][idx] = buf;
    return buf;
  }

  private stopRadioQueue(): void {
    if (!this.ctx) return;
    const t = this.ctx.currentTime;
    for (const s of this.radioSrcs) {
      try { s.stop(t); } catch { /* already ended */ }
    }
    this.radioSrcs = [];
    this.radioEndAt = t;
  }

  // Play a K.PRG-style speech queue: 0-44 phrase, 128 ($80) stop,
  // 129 ($81) / 130 ($82) voice pitch, 254 ($FE) end, 255 ($FF)
  // squelch burst.  Phrases are queued back-to-back like the
  // CIA2-timer-driven original (the game blocks while speaking).
  playRadio(codes: number[]): void {
    if (!this.radioEnabled || this.muted) return;
    this.ensure();
    if (!this.ctx || !this.master) return;
    // Queue semantics like the original $8E65 ring: a new message
    // is appended after the currently speaking one instead of
    // chopping it (the unconditional flush made consecutive
    // readbacks — demo traffic, wheel altitude orders — audibly
    // interrupt/overlap each other).  An explicit leading $80 stop
    // still interrupts immediately, and a backlog beyond ~12 s is
    // flushed so input spam cannot lag the synth minutes behind.
    const now = this.ctx.currentTime;
    const explicitStop = codes[0] === 128;
    if (explicitStop || this.radioEndAt - now > 12) this.stopRadioQueue();
    let t = Math.max(now + 0.02, this.radioEndAt + 0.02);
    for (const code of codes) {
      if (code === 128) { this.stopRadioQueue(); t = this.ctx.currentTime + 0.02; continue; }
      if (code === 129) { this.radioVoice = 0; continue; }
      if (code === 130) { this.radioVoice = 1; continue; }
      if (code === 254) { t += 0.06; continue; }
      if (code === 255) {
        // squelch tick before a new speaker ($FF in the queue)
        const len = Math.max(1, Math.floor(this.ctx.sampleRate * 0.09));
        const buf = this.ctx.createBuffer(1, len, this.ctx.sampleRate);
        const d = buf.getChannelData(0);
        for (let i = 0; i < len; i++) d[i] = (Math.random() * 2 - 1) * (1 - i / len) * 0.5;
        const src = this.ctx.createBufferSource();
        src.buffer = buf;
        const g = this.ctx.createGain();
        g.gain.value = 0.5;
        src.connect(g).connect(this.master);
        src.start(t);
        this.radioSrcs.push(src);
        t += 0.09;
        continue;
      }
      if (code < 0 || code >= ESS_VOICE0.length) { t += 0.07; continue; }
      const buf = this.phraseBuffer(code, this.radioVoice);
      if (!buf) continue;
      // Each voice is its own tick-accurate stream (frame-repeat
      // timing baked in at capture), so playbackRate stays 1.0:
      // consistent pitch/duration across all phrases and voices.
      const src = this.ctx.createBufferSource();
      src.buffer = buf;
      src.connect(this.master);
      src.start(t);
      this.radioSrcs.push(src);
      t += buf.duration + 0.035;
    }
    this.radioEndAt = t;
  }

  move(): void { if (this.uiEnabled) this.tone(990, 0, 35, { vol: 0.32 }); }
  confirm(): void { if (!this.uiEnabled) return; this.tone(660, 0, 60, { vol: 0.4 }); this.tone(990, 55, 85, { vol: 0.4 }); }
  deny(): void { if (this.uiEnabled) this.tone(165, 0, 150, { vol: 0.45 }); }
  // Audio-options test: the original emergency call opening
  // ($4211 builder): squelch, voice $82, "this is" (16), callsign
  // United (10) + digits 1-0-1, "emergency" (17).
  radio(): void { this.playRadio([255, 130, 16, 10, 1, 0, 1, 17, 254]); }
  // The original has NO melodic jingles: touchdown = CLEAR->LAND
  // speech only, evaluation = silent BASIC screen, demo start = the
  // first spoken message.  The port previously played invented
  // square-wave chimes/arpeggios over the speech (user: artificial,
  // overlapping) — removed; only short voice-2-style ticks and the
  // crash noise burst remain.
  land(): void { /* speech only */ }
  crash(): void { if (!this.gameEnabled) return; this.noise(0, 300, 0.55); }
  conflict(): void { if (!this.gameEnabled) return; this.tone(1900, 0, 45, { vol: 0.22 }); }
  fanfare(_fired: boolean): void { /* silent evaluation screen */ }
  demoStart(): void { /* first demo radio message speaks for itself */ }
}

export const sid = new SidVoice();
