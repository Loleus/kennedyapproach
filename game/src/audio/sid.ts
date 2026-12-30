// SID sound for the port.  Decoded audio model of the original
// (all SID writers in W/K/N/BASIC/M enumerated; emulator traces
// tools/probe_sid{3,4}.py + tools/probe_essrig.py):
//   - The ONLY audible path is the ESS DAC: N.PRG's CIA2 timer-B
//     IRQ handler writes sample>>1 to $D418 (master volume/filter)
//     every tick (latch $65 -> 102 cycles -> 9659 Hz); voice 3 is
//     the carrier (N $C544: saw ctrl $41, freq 0 = DC; filter regs
//     $D415-$D417 zeroed = bypassed), so $D418 volume steps ARE
//     the waveform, unfiltered.  essData.ts holds those tick
//     streams (frags 0-39,
//     byte-identical re-capture verified).
//   - Frags 40-44 (J.PRG entries) are silence pauses (rig-measured
//     257/513/1025/2049/3969 ticks).  K $FF/$FE bracket a pilot
//     transmission: $FF puts voice 2 in TEST mode (ctrl $81 = max
//     DC output, SR $F0) and plays frag 44; a following $81/$82
//     sets V2 sustain $80; $FE clears V2 ctrl.  While TEST is on,
//     its constant output adds to the V3 carrier sum, so pilot
//     phrases (e.g. the closing "roger") play louder/harsher and
//     the on/off steps are audible squelch clicks — rendered in
//     playRadio (gain 1+env; env 1.0 after $FF, 8/15 after voice
//     select).  The $448A/$394D V1 snippet saws sit at idle volume
//     and are not perceived as game sounds (user-verified); only
//     the $33BC new-plane squelch is rendered.  Menus, evaluation
//     and touchdown/crash remain silent.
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
// rate 1.0, no resampling), $FF keys the V2 TEST carrier (squelch
// click + frag-44 pause; pilot phrases ride louder), $FE releases
// it, and $80 stops the queue (and clears the carrier).
// A new playRadio call flushes the previous message ($80 stop),
// like the original builders.

import { ESS_VOICE0, ESS_VOICE1, ESS_RATE } from './essData';

// Pause fragment durations in driver ticks (9659 Hz), rig-measured
// (tools/probe_essrig.py gen: frags 40-44 streams are pure idle
// nibble 7).  Code 255 ($FF squelch) plays frag 44 in the original.
const PAUSE_TICKS: Record<number, number> = { 40: 257, 41: 513, 42: 1025, 43: 2049, 44: 3969 };

export type SidProfile = '6581-r2' | '6581-r4' | '8580';

// Per-profile analog colour approximation (the port beeps through
// WebAudio squares, not a cycle-accurate SID): each MOS revision
// gets its own lowpass cutoff/resonance + level trim on the master
// chain, so switching profiles is audible on the test beeps.
const PROFILE_TONE: Record<SidProfile, { freq: number; q: number; trim: number }> = {
  '6581-r2': { freq: 14000, q: 0.4, trim: 1.0 }, // ~bypass: DAC step harmonics (the ESS grit) live above 5 kHz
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
      this.master.gain.value = this.muted ? 0 : 0.45 * this.volume;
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
      this.master.gain.setValueAtTime(m ? 0 : 0.45 * this.volume, this.ctx.currentTime);
    }
  }

  setVolume(v: number): void {
    this.volume = Math.max(0, Math.min(1, v));
    if (this.master && this.ctx) {
      this.master.gain.setValueAtTime(this.muted ? 0 : 0.45 * this.volume, this.ctx.currentTime);
    }
  }

  // Only the original's own sounds: ESS speech queue plus the
  // register-faithful V1 blips below (no invented UI sounds).
  // clear() stops the speech queue; called on shift end, demo
  // exit and menu entry so scheduled phrases never play over the
  // evaluation screen.
  clear(): void { this.stopRadioQueue(); /* original $80 stop */ }

  // ----- ESS speech phrases (original recordings, essData.ts) -----
  // phraseBufs[voice][idx]: voice 0 = $81 pitch stream, 1 = $82 stream.
  // Each voice is its own tick-accurate capture played at rate 1.0 —
  // no resampling pitch-shift (that raised e.g. the phrase-19
  // "roger" tail by x1.23 while other phrases sat at ~x1.1).
  private phraseBufs: (AudioBuffer | null)[][] | null = null;
  private radioVoice = 0; // 0 = $81 pitch, 1 = $82 pitch
  private radioSrcs: AudioBufferSourceNode[] = [];
  private testCarrier = false; // V2 TEST on (K $FF .. $FE bracket)
  private testEnv = 1; // V2 sustain level: 1.0 after $FF, 8/15 after $81/$82
  private radioEndAt = 0; // ctx time the queued speech drains at (K $8E65 ring)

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
    // Zero-order hold (DAC sample-and-hold at 9659 Hz): the step
    // spectrum IS the original radio grit — no interpolation, no LP
    // (N $C544 zeroes the SID filter regs: bypassed/unfiltered).
    for (let i = 0; i < len; i++) {
      const j = Math.floor((i * ESS_RATE) / sr);
      out[i] = raw[Math.min(raw.length - 1, j)] ?? 0;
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

  // Squelch keying click: the audible step when K switches the
  // V2 TEST carrier (its constant output starts/stops scaling the
  // idle volume 7).  Short band-limited tick, level ~ the step.
  private squelchClick(at: number, level: number): void {
    if (!this.ctx || !this.master) return;
    const sr = this.ctx.sampleRate;
    const len = Math.max(1, Math.round(0.012 * sr));
    const buf = this.ctx.createBuffer(1, len, sr);
    const out = buf.getChannelData(0);
    for (let i = 0; i < len; i++) out[i] = Math.random() * 2 - 1;
    const src = this.ctx.createBufferSource();
    src.buffer = buf;
    const lp = this.ctx.createBiquadFilter();
    lp.type = 'lowpass'; lp.frequency.value = 3000; lp.Q.value = 0.5;
    const g = this.ctx.createGain();
    g.gain.setValueAtTime(level, at);
    g.gain.exponentialRampToValueAtTime(0.001, at + 0.012);
    src.connect(lp); lp.connect(g); g.connect(this.master);
    src.start(at);
    this.radioSrcs.push(src);
    src.onended = () => { const i = this.radioSrcs.indexOf(src); if (i >= 0) this.radioSrcs.splice(i, 1); };
  }

  // Play a K.PRG-style speech queue: 0-44 phrase, 128 ($80) stop,
  // 129 ($81) / 130 ($82) voice pitch, 254 ($FE) carrier release,
  // 255 ($FF) squelch = V2 TEST on + frag-44 pause.  Phrases are
  // queued back-to-back like the
  // CIA2-timer-driven original (the game blocks while speaking).
  playRadio(codes: number[]): void {
    if (!this.radioEnabled || this.muted) return;
    this.ensure();
    if (!this.ctx || !this.master) return;
    // Original K.PRG speech queue ($8E65 ring, $8EA5 enqueue /
    // $8EE0 dequeue): messages are appended and spoken strictly
    // one phrase after another — a single voice, never chopped
    // and never overlapping.  If the backlog passes ~10 s the
    // new message is dropped rather than spoken minutes late
    // (the ring is finite in the original too).  A $80 code in
    // the stream stops everything queued, as in the builders.
    const now = this.ctx.currentTime;
    if (this.radioEndAt - now > 10 && codes[0] !== 128) return;
    let t = Math.max(now + 0.02, this.radioEndAt + 0.02);
    // V2 TEST-carrier state (K $FF: ctrl $81 + SR $F0; voice select:
    // SR $80; $FE/$80: ctrl 0).  While on, pilot phrases ride on
    // carrier + TEST sum = (1+env)x volume-nibble waveform.
    let testOn = this.testCarrier;
    let testEnv = this.testEnv;
    const testLevel = () => (testOn ? testEnv : 0);
    const setTest = (on: boolean, env: number) => {
      const d = Math.abs((on ? env : 0) - testLevel());
      if (d > 0.05) this.squelchClick(t, 0.47 * d);
      testOn = on;
      testEnv = env;
    };
    for (const code of codes) {
      if (code === 128) { this.stopRadioQueue(); testOn = false; testEnv = 1; t = this.ctx.currentTime + 0.02; continue; }
      if (code === 129) { this.radioVoice = 0; if (testOn) setTest(true, 8 / 15); continue; }
      if (code === 130) { this.radioVoice = 1; if (testOn) setTest(true, 8 / 15); continue; }
      if (code === 254) { if (testOn) setTest(false, 1); t += 0.06; continue; }
      if (code === 255) {
        // $FF: K puts V2 into TEST mode (ctrl $81, SR $F0) and
        // dispatches frag 44.  The TEST step is the squelch click;
        // following pilot phrases ride on the TEST carrier sum.
        setTest(true, 1);
        t += PAUSE_TICKS[44] / ESS_RATE;
        continue;
      }
      const pauseTicks = PAUSE_TICKS[code];
      if (pauseTicks !== undefined) { t += pauseTicks / ESS_RATE; continue; }
      if (code < 0 || code >= ESS_VOICE0.length) { t += 0.07; continue; }
      const buf = this.phraseBuffer(code, this.radioVoice);
      if (!buf) continue;
      // Each voice is its own tick-accurate stream (frame-repeat
      // timing baked in at capture), so playbackRate stays 1.0:
      // consistent pitch/duration across all phrases and voices.
      const src = this.ctx.createBufferSource();
      src.buffer = buf;
      if (testOn) {
        const g = this.ctx.createGain();
        g.gain.value = 1 + testEnv; // V3 carrier + V2 TEST sum
        src.connect(g); g.connect(this.master);
      } else {
        src.connect(this.master);
      }
      src.start(t);
      this.radioSrcs.push(src);
      src.onended = () => { const i = this.radioSrcs.indexOf(src); if (i >= 0) this.radioSrcs.splice(i, 1); };
      t += buf.duration + 0.035;
    }
    this.testCarrier = testOn;
    this.testEnv = testEnv;
    this.radioEndAt = t;
  }

  // Menu/UI moves, landings, crashes, conflicts and the evaluation
  // fanfare produce no audible sound in the game (the $394D/$448A
  // snippet writes sit at DAC-idle volume and are not perceived as
  // game sounds — user-verified) — kept as no-op methods so call
  // sites stay unchanged.
  move(): void { /* silent */ }
  confirm(): void { /* silent */ }
  deny(): void { /* silent */ }
  land(): void { /* CLEAR->LAND speech only */ }
  crash(): void { /* silent */ }
  conflict(): void { /* silent (see above) */ }
  fanfare(_fired: boolean): void { /* silent evaluation screen */ }
  demoStart(): void { /* silent */ }

  // ----- W.PRG SID snippet blips (register-faithful renders) -----
  // $D401 is the freq HI byte ($D400 lo = 0): reg16 = $D401<<8,
  // Hz = reg16 * 985248 / 2^19 (x1.8795).
  //  fire     T $849A:  $D401=$3B (28.4 kHz) — NOT rendered (inaudible in game; user-verified)
  //  newplane W $33BC:  $D401=$1C (13.5 kHz), noise $11, AD=$0A SR=$00
  //  keyup    W $448A / conflict W $394D: $D401=$04 (1.9 kHz) saws —
  //           NOT rendered (inaudible at DAC-idle volume; user-verified)
  private blipGuards(): boolean {
    if (!this.radioEnabled || this.muted) return false;
    this.ensure();
    return !!this.ctx && !!this.master;
  }
  private blipNoise(freqReg: number, dur = 0.6, level = 0.9): void {
    if (!this.blipGuards() || !this.ctx || !this.master) return;
    const sr = this.ctx.sampleRate;
    const len = Math.max(1, Math.round(dur * sr));
    const buf = this.ctx.createBuffer(1, len, sr);
    const out = buf.getChannelData(0);
    // SID noise at freq reg F steps at F*1.8795 Hz: sample-and-hold
    // random levels (the $33BC squelch crackle).
    const stepHz = Math.max(1, freqReg * 1.8795);
    const seg = Math.max(1, Math.round(sr / stepHz));
    let v = 0;
    for (let i = 0; i < len; i++) {
      if (i % seg === 0) v = Math.random() * 2 - 1;
      out[i] = v;
    }
    const t = this.ctx.currentTime;
    const src = this.ctx.createBufferSource();
    src.buffer = buf;
    const g = this.ctx.createGain();
    g.gain.setValueAtTime(0, t);
    g.gain.linearRampToValueAtTime(level, t + 0.004);
    g.gain.exponentialRampToValueAtTime(0.001, t + dur);
    const lp = this.ctx.createBiquadFilter();
    lp.type = 'lowpass'; lp.frequency.value = 4200; lp.Q.value = 0.4;
    src.connect(lp); lp.connect(g); g.connect(this.master);
    src.start(t);
  }
  blip(kind: 'newplane'): void {
    // $D401 is the freq HI byte (lo $D400 = 0): reg16 = hi<<8.
    // Only the new-aircraft squelch is rendered, at snippet level
    // (the $33BC gate sits on the DAC-idle volume ~3/15 — faint).
    // No selection/key-up/conflict tones: inaudible in game
    // (user-verified); do not re-add.
    if (kind === 'newplane') this.blipNoise(0x1C00, 0.6, 0.3); // 13.5 kHz squelch
  }
  // Audio-options test: the original emergency call opening
  // ($4211 builder): squelch, voice $82, "this is" (16), callsign
  // United (10) + digits 1-0-1, "emergency" (17).  Original ESS
  // phrases only — not an invented sound.
  radio(): void { this.playRadio([255, 130, 16, 10, 1, 0, 1, 17, 254]); }
}

export const sid = new SidVoice();
