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
//     transmission: $FF gates voice 2 noise on (ctrl $81 =
//     noise+gate, AD 0, SR $F0, freq hi $1C) and plays frag 44 —
//     the squelch hiss burst at idle volume 7; a following
//     $81/$82 sets V2 SR $80 and freq hi $07, so hiss continues
//     under the pilot phrases; $FE clears V2 ctrl.  Hardware sum
//     = vol(t) x (V3 carrier + env x noise) — rendered mixed in
//     playRadio.  (An earlier TEST-carrier/click/boost reading
//     was wrong: TEST is ctrl bit 3, $81 is noise+gate.)
//     The $448A/$394D V1 snippet pulses sit at idle volume
//     and are not perceived as game sounds (user-verified); only
//     the $33BC new-plane squelch is rendered.  Menus, evaluation
//     and touchdown/crash remain silent.
//
// WebAudio implementation: one square oscillator per beep through
// a master gain (the $D418 volume).  The context is created lazily
// on the first user gesture (browser autoplay policy).
// Phrase timbre comes from the author's WebSID core (wozzle-c64)
// rendering Kennedy_Approach.sid (audio/sidEngine.ts); the nibble
// streams remain as fallback and timing reference.
//
// Spoken messages are the original ESS recordings: tick-accurate
// sample streams captured from the N.PRG driver + J.PRG data
// (audio/essData.ts), played through the same queue semantics as
// K.PRG $8EA5/$8EE0 — codes 0-44 select a phrase, $81/$82 select
// the pilot voice pitch ($C56F/$C571 = 00/$FF and $64/$FD; each
// voice is stored as its own captured tick stream and played at
// rate 1.0, no resampling), $FF gates V2 noise (squelch hiss over
// the frag-44 pause and under pilot phrases), $FE releases it,
// and $80 stops the queue (and clears the noise).
// A new playRadio call flushes the previous message ($80 stop),
// like the original builders.

import { ESS_VOICE0, ESS_VOICE1, ESS_RATE } from './essData';
import { sidEngineInit, sidEngineRenderPhrase } from './sidEngine';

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

// Engine renders are DEMO-body renders: the demo pilot ($82)
// spectrum is proven wrong vs the game (correction 8) and the
// demo tower carrier pitch is likewise rejected by ear against
// the game captures (correction 9).  Playback therefore uses
// the essData game captures for both voices.  Set true to
// audition the WebSID tower renders again (pilot stays nibble).
const USE_ENGINE_TOWER = false;

class SidVoice {
  private ctx: AudioContext | null = null;
  private master: GainNode | null = null;
  private filter: BiquadFilterNode | null = null;
  private trimGain: GainNode | null = null;
  private radioGate: GainNode | null = null; // fades radio stops ($80/clear)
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
      this.radioGate = this.ctx.createGain();
      this.radioGate.connect(this.master);
      this.master.connect(this.filter);
      this.filter.connect(this.trimGain);
      this.trimGain.connect(this.ctx.destination);
      if (USE_ENGINE_TOWER) sidEngineInit(this.ctx.sampleRate); // author's WebSID core (wozzle-c64), async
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
  // phraseBufs[voice][idx]: voice 0 = $81 pitch, 1 = $82 pitch.
  // Tower (0) prefers the WebSID engine render; pilot (1) uses
  // the essData game captures — the demo body's $82 render does
  // not match the game's pilot spectrum (demo base $C56D=$98 vs
  // game $50; FINDINGS correction 8).  Playback rate 1.0 always.
  private phraseBufs: (AudioBuffer | null)[][] | null = null;
  private radioVoice = 0; // 0 = $81 pitch, 1 = $82 pitch
  private radioSrcs: AudioBufferSourceNode[] = [];
  private noiseOn = false; // V2 noise on (K $FF .. $FE bracket)
  private noiseEnv = 1; // V2 sustain: 15/15 after $FF, 8/15 after $81/$82
  private noiseHz = 13477; // V2 noise step rate: freq hi $1C, then $07
  private radioEndAt = 0; // ctx time the queued speech drains at (K $8E65 ring)

  private phraseBuffer(idx: number, voice: number): AudioBuffer | null {
    if (!this.ctx) return null;
    if (!this.phraseBufs) this.phraseBufs = [ESS_VOICE0.map(() => null), ESS_VOICE1.map(() => null)];
    if (this.phraseBufs[voice][idx]) return this.phraseBufs[voice][idx];
    // Preferred: true 6581 render via the author's WebSID core
    // (wozzle-c64), time-aligned to the essData tick stream.
    const eng = USE_ENGINE_TOWER && voice === 0 ? sidEngineRenderPhrase(idx, voice, this.ctx.sampleRate) : null;
    if (eng) {
      const eb = this.ctx.createBuffer(1, eng.length, this.ctx.sampleRate);
      const ed = eb.getChannelData(0);
      ed.set(eng);
      this.applyEdgeFades(ed);
      this.phraseBufs[voice][idx] = eb;
      return eb;
    }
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
    this.applyEdgeFades(out);
    this.phraseBufs[voice][idx] = buf;
    return buf;
  }

  private stopRadioQueue(): void {
    if (!this.ctx) return;
    const t = this.ctx.currentTime;
    // Fade the gate before stopping: a hard stop mid-waveform
    // bangs (the $80 flush at every message head, clear() at
    // shift end).  Gate restores for the next message, whose
    // first phrase starts >=20 ms out (a soft squelch opening).
    for (const s of this.radioSrcs) {
      try { s.stop(t + 0.03); } catch { /* already ended */ }
    }
    this.radioSrcs = [];
    if (this.radioGate) {
      const g = this.radioGate.gain;
      if (g.cancelScheduledValues) g.cancelScheduledValues(t);
      g.setValueAtTime(Math.max(0.0001, g.value), t);
      g.linearRampToValueAtTime(0, t + 0.012);
      g.setValueAtTime(0, t + 0.03);
      g.linearRampToValueAtTime(1, t + 0.055);
    }
    this.radioEndAt = t;
  }

  // 2 ms edge fades baked into cached phrase buffers (the
  // engine render starts with an init burst remnant and the
  // nibble ZOH starts at a nonzero DAC level — both click).
  private applyEdgeFades(d: Float32Array): void {
    const sr = this.ctx ? this.ctx.sampleRate : 48000;
    const f = Math.min(Math.round(sr * 0.002), Math.floor(d.length / 8));
    for (let i = 0; i < f; i++) {
      const g = i / f;
      d[i] *= g;
      d[d.length - 1 - i] *= g;
    }
  }

  // essData volume nibbles v(t) for one phrase — the hardware
  // $D418 envelope that drives the V2 noise underlay amplitude.
  private volCache = new Map<string, Uint8Array>();
  private phraseVols(voice: number, idx: number): Uint8Array | null {
    const key = `${voice}:${idx}`;
    const hit = this.volCache.get(key);
    if (hit) return hit;
    const ph = (voice === 1 ? ESS_VOICE1 : ESS_VOICE0)[idx];
    if (!ph) return null;
    const bin = atob(ph.b64);
    const v = new Uint8Array(ph.n);
    for (let i = 0; i < ph.n; i++) {
      const b = bin.charCodeAt(i >> 1);
      v[i] = (i & 1) === 0 ? b & 0x0F : (b >> 4) & 0x0F;
    }
    this.volCache.set(key, v);
    return v;
  }

  // Play a K.PRG-style speech queue: 0-44 phrase, 128 ($80) stop,
  // 129 ($81) / 130 ($82) voice pitch, 254 ($FE) noise release,
  // 255 ($FF) squelch = V2 noise on + frag-44 hiss pause.  Phrases
  // are queued back-to-back like the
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
    const sr = this.ctx.sampleRate;
    // Timeline spans: phrases (clean buffers) interleaved with
    // pauses/gaps.  The V2 noise underlay is ONE continuous
    // buffer over the whole message: amp = env(t) x vol(t)/15
    // with vol(t) from the essData nibbles during phrases and
    // idle 7.5/15 during pauses — hardware-faithful and free of
    // the chunk-boundary clicks of per-fragment scheduling.
    type Span = { dur: number; on: boolean; env: number; hz: number; vol: [number, number] | null; buf: AudioBuffer | null };
    let spans: Span[] = [];
    let tStart = Math.max(now + 0.02, this.radioEndAt + 0.02);
    let t = tStart;
    let noiseOn = this.noiseOn;
    let noiseEnv = this.noiseEnv;
    let noiseHz = this.noiseHz;
    const gap = (dur: number) => {
      if (dur > 0) { spans.push({ dur, on: noiseOn, env: noiseEnv, hz: noiseHz, vol: null, buf: null }); t += dur; }
    };
    for (const code of codes) {
      if (code === 128) { this.stopRadioQueue(); spans = []; noiseOn = false; noiseEnv = 1; noiseHz = 13477; tStart = this.ctx.currentTime + 0.02; t = tStart; continue; }
      if (code === 129) { this.radioVoice = 0; if (noiseOn) { noiseEnv = 8 / 15; noiseHz = 3368; } continue; }
      if (code === 130) { this.radioVoice = 1; if (noiseOn) { noiseEnv = 8 / 15; noiseHz = 3368; } continue; }
      if (code === 254) { noiseOn = false; gap(0.06); continue; }
      if (code === 255) {
        // $FF: K gates V2 noise on (ctrl $81, SR $F0, freq hi $1C)
        // and dispatches frag 44 — squelch hiss over the pause.
        noiseOn = true; noiseEnv = 1; noiseHz = 13477;
        gap(PAUSE_TICKS[44] / ESS_RATE);
        continue;
      }
      const pauseTicks = PAUSE_TICKS[code];
      if (pauseTicks !== undefined) { gap(pauseTicks / ESS_RATE); continue; }
      if (code < 0 || code >= ESS_VOICE0.length) { gap(0.07); continue; }
      const buf = this.phraseBuffer(code, this.radioVoice);
      if (!buf) continue;
      spans.push({ dur: buf.duration, on: noiseOn, env: noiseEnv, hz: noiseHz, vol: [this.radioVoice, code], buf });
      t += buf.duration;
      gap(0.035);
    }
    // Phrase sources: clean buffers, back-to-back.
    let at = tStart;
    for (const sp of spans) {
      if (sp.buf) {
        const src = this.ctx.createBufferSource();
        src.buffer = sp.buf;
        src.connect(this.radioGate ?? this.master);
        src.start(at);
        this.radioSrcs.push(src);
        src.onended = () => { const i = this.radioSrcs.indexOf(src); if (i >= 0) this.radioSrcs.splice(i, 1); };
      }
      at += sp.dur;
    }
    // Continuous V2 noise buffer (K $FF: ctrl $81 + SR $F0 +
    // freq hi $1C; voice select: SR $80 + freq hi $07; $FE/$80:
    // ctrl 0).  Env steps are ramped over 640 samples so $FF/$FE
    // transitions do not click; vol(t) steps stay abrupt,
    // as DAC writes do on hardware.
    if (spans.some((sp) => sp.on)) {
      const total = spans.reduce((a, sp) => a + sp.dur, 0);
      const len = Math.max(1, Math.round(total * sr));
      const buf = this.ctx.createBuffer(1, len, sr);
      const out = buf.getChannelData(0);
      const RAMP = 640; // ~13 ms env steps: no clicks at $FF/$FE
      // Hiss underlay gain vs the capture-based voice path: raw
      // env x vol/15 measured RMS 0.181 — LOUDER than the voices
      // (0.139-0.168) and masking the $448A/$394D clicks (user
      // audition).  0.3 puts hiss ~9 dB under voice RMS while
      // keeping the continuous squelch presence.
      const NOISE_GAIN = 0.3;
      let pos = 0;
      let prevEnvAmp = 0;
      for (const sp of spans) {
        const n = Math.round(sp.dur * sr);
        const target = sp.on ? sp.env : 0;
        const seg = Math.max(1, Math.round(sr / Math.max(1, sp.hz)));
        const vols = sp.vol ? this.phraseVols(sp.vol[0], sp.vol[1]) : null;
        let nv = 0;
        for (let i = 0; i < n && pos < len; i++, pos++) {
          if (i % seg === 0) nv = Math.random() * 2 - 1;
          let vol: number;
          if (vols) {
            const ti = Math.floor((i * ESS_RATE) / sr);
            vol = (vols[Math.min(vols.length - 1, ti)] ?? 7.5) / 15;
          } else {
            vol = 7.5 / 15; // idle volume during pauses/gaps
          }
          const envAmp = i < RAMP ? prevEnvAmp + (target - prevEnvAmp) * (i / RAMP) : target;
          out[pos] = nv * envAmp * vol * NOISE_GAIN;
        }
        prevEnvAmp = target;
      }
      const tf = Math.min(720, len >> 2); // 15 ms tail fade
      for (let i = 0; i < tf; i++) out[len - 1 - i] *= i / tf;
      const src = this.ctx.createBufferSource();
      src.buffer = buf;
      src.connect(this.radioGate ?? this.master);
      src.start(tStart);
      this.radioSrcs.push(src);
      src.onended = () => { const i = this.radioSrcs.indexOf(src); if (i >= 0) this.radioSrcs.splice(i, 1); };
    }
    this.noiseOn = noiseOn;
    this.noiseEnv = noiseEnv;
    this.noiseHz = noiseHz;
    this.radioEndAt = t;
  }

  // Menu/UI moves, landings, crashes, conflicts and the evaluation
  // fanfare produce no sound: no original mechanism maps to them
  // (kept as no-op methods so call sites stay unchanged).  The
  // $394D/$448A snippet clicks and the $33BC blip ARE rendered
  // below (blipTone) — they are real W.PRG SID writes.
  move(): void { /* silent */ }
  confirm(): void { /* silent */ }
  deny(): void { /* silent */ }
  land(): void { /* CLEAR->LAND speech only */ }
  crash(): void { /* silent */ }
  conflict(): void {
    // W $394D (fallthrough after the conflict text print): same
    // register setup as $448A — pulse $41, $D401=$04 -> 60 Hz
    // square, $D405=word0 (A0 D0), $D406=$80 (S8 R0).  Correction
    // 18: was 1927 Hz (the x32 formula error) — a crackle source.
    this.blipTone(60, 'square', 0.45, 0.004, 0.012);
  }
  fanfare(_fired: boolean): void { /* silent evaluation screen */ }
  demoStart(): void { /* silent */ }

  // ----- W.PRG SID snippet blips (register-derived renders) -----
  // Verified from the W.asm/T.asm bodies (correction 18).  $D400
  // lo byte is never written after the init zeroing loop
  // (W $2695 STA $D400,Y), so F = $D401<<8 and
  // Hz = F x 985248 / 2^24 = $D401 x 15.03.  (Correction 16 used
  // x1.8795 per unit — 32x too high: the 13.5/28.4 kHz ultrasonic
  // pips were the crackles the user heard.  The x1.8795 constant
  // and the ADSR nibble misreads in the old comment are retracted.)
  //  newplane $33BC: $D401=$1C -> 421 Hz triangle ($11),
  //    $D405=$0A (A0 D10), $D406=word0=0 (S0 R0): a tone decaying
  //    to silence — rendered as a short decaying blip at 421 Hz.
  //  fire T $849A: $D401=$3B -> 887 Hz square ($41), $D405=$01
  //    (A0 D1), $D406=0 (S0): fast-decaying beep, low level.
  //  event $448A / conflict $394D: $D401=$04 -> 60 Hz square
  //    ($41), $D405=word0 (A0 D0), $D406=$80 (S8 R0): instant
  //    attack/decay to sustain 8 — a low thud-click.
  //  Durations: newplane gate measured (probe19, natural
  //  serve: gate on $33E8 -> off $3B37 = 61047 instr ~=
  //  229 ms at SWEEP_K=3.7); with D10 the audible shape is
  //  the decay ramp itself (~0.51 s), not a constant hold.
  //  Fire/event gates still provisional (no hits unattended).
  //  (correction 13's phrase-3 paint speak was a misread: the
  //  $460B timed word is a WAIT COUNT, $8AD8 discards it on due —
  //  retracted in correction 14.)
  private blipGuards(): boolean {
    if (!this.radioEnabled || this.muted) return false;
    this.ensure();
    return !!this.ctx && !!this.master;
  }
  // Persistent blip voices: the SID has one V1 voice per
  // snippet (newplane $33BC, event/conflict $448A/$394D share
  // registers, fire $849A), retriggered in place — never a fresh
  // oscillator per call (overlapping one-shots phase-cancelled
  // into knocks).  The envelope level is tracked in JS: AudioParam
  // .value does not reflect scheduled ramps, so reading it back
  // dipped the gain to 0 on every retrigger (choppy beeps) and
  // the 0.001 decay tail left a faint always-on tone (squeal).
  // Retriggering now attacks from the tracked current level and
  // every envelope ends at absolute 0.
  private blipVoices = new Map<string, {
    osc: OscillatorNode; gain: GainNode;
    t0: number; from: number; level: number; hold: number; decay: number; shape: 'exp' | 'lin';
  }>();
  private voiceBlip(key: string, freqHz: number, type: OscillatorType, level: number, hold: number, decay: number, shape: 'exp' | 'lin' = 'exp'): void {
    if (!this.blipGuards() || !this.ctx || !this.master) return;
    const t = this.ctx.currentTime;
    let v = this.blipVoices.get(key);
    let cur = 0;
    if (v) {
      // tracked envelope value at t: attack lerp, hold, exp decay
      const dt = t - v.t0;
      if (dt < 0.002) cur = v.from + (v.level - v.from) * Math.max(0, dt / 0.002);
      else if (dt <= v.hold) cur = v.level;
      else if (dt < v.hold + v.decay) cur = v.shape === 'lin'
        ? v.level * (1 - (dt - v.hold) / v.decay)
        : v.level * Math.pow(0.001 / v.level, (dt - v.hold) / v.decay);
      else cur = 0;
    } else {
      const osc = this.ctx.createOscillator();
      osc.type = type;
      osc.frequency.value = freqHz;
      const gain = this.ctx.createGain();
      gain.gain.value = 0;
      osc.connect(gain); gain.connect(this.master);
      osc.start();
      v = { osc, gain, t0: t, from: 0, level, hold, decay, shape };
      this.blipVoices.set(key, v);
    }
    const g = v.gain.gain;
    g.cancelScheduledValues(t);
    g.setValueAtTime(cur, t);
    g.linearRampToValueAtTime(level, t + 0.002);
    if (hold > 0.002) g.setValueAtTime(level, t + hold);
    if (shape === 'lin') g.linearRampToValueAtTime(0, t + hold + decay);
    else {
      g.exponentialRampToValueAtTime(0.001, t + hold + decay);
      g.linearRampToValueAtTime(0, t + hold + decay + 0.004);
    }
    v.t0 = t; v.from = cur; v.level = level; v.hold = hold; v.decay = decay; v.shape = shape;
  }
  private blipTone(freqHz: number, type: OscillatorType, level: number, hold: number, decay: number): void {
    this.voiceBlip(`${freqHz}|${type}`, freqHz, type, level, hold, decay);
  }
  // Fire pip (T $849A): the stick-step tick — same persistent
  // voice, A0 D1 S0 envelope (~2 ms attack, ~24 ms decay).
  private fireVoice(): void {
    // SID decay steps are roughly linear in level: a linear
    // 22 ms decay reads as a beep, the exponential tail as a click.
    this.voiceBlip('fire', 887, 'square', 0.12, 0.002, 0.022, 'lin');
  }
  blip(kind: 'newplane' | 'event' | 'fire'): void {
    if (kind === 'newplane') {
      // $33BC: 421 Hz triangle, A0 D10 S0; gate 229 ms measured,
      // envelope decays across ~0.51 s (D10).  Was 13472 Hz —
      // the correction-16 x32 formula error.
      this.blipTone(421, 'triangle', 0.3, 0.002, 0.51);
    } else if (kind === 'fire') {
      // T $849A: 887 Hz square, A0 D1 S0.  Was 28388 Hz (x32 err).
      this.fireVoice();
    } else {
      // $448A/$394D: 60 Hz square, A0 D0 S8.  Was 1927 Hz (x32).
      this.blipTone(60, 'square', 0.45, 0.004, 0.012);
    }
  }
  // Audio-options test: the original emergency call opening
  // ($4211 builder): squelch, voice $82, "this is" (16), callsign
  // United (10) + digits 1-0-1, "emergency" (17).  Original ESS
  // phrases only — not an invented sound.
  radio(): void { this.playRadio([255, 130, 16, 10, 1, 0, 1, 17, 254]); }
}

export const sid = new SidVoice();
