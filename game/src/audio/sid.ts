// SID sound for the port.  Decoded audio model of the original
// (all SID writers in W/K/N/BASIC/M enumerated; emulator traces
// tools/probe_sid{3,4}.py + tools/probe_essrig.py):
//   - The ONLY audible path is the ESS DAC: N.PRG's CIA2 timer-B
//     IRQ handler writes sample>>1 to $D418 (master volume/filter)
//     every tick (latch $65 -> 102 cycles -> 9659 Hz); V1 runs in
//     TEST mode (ctrl $41/$11 from the W setups) as a constant-DC
//     carrier through the LP filter, so $D418 volume steps ARE the
//     waveform.  essData.ts holds those tick streams (frags 0-39,
//     byte-identical re-capture verified).
//   - Frags 40-44 (J.PRG entries) are silence pauses (rig-measured
//     257/513/1025/2049/3969 ticks); K $FF = inaudible tick writes
//     (V2 PW hi $1C, V3 freq hi $00->$81 on gated voices) then N
//     plays frag 44.  Codes $80/$81/$82 voice selects and all W
//     serve/setup writes ($33BC/$3309/$394D/$44B5) touch only
//     gated/test voices — inaudible.  Menus, evaluation, and all
//     game events (touchdown/crash/conflict) are silent in the
//     original too: no music, no beeps anywhere (explicit user
//     requirement honoured by emitting exactly the ESS queue).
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

  // NO invented sounds (user requirement): the port emits only the
  // original ESS speech queue — no beeps, ticks, chimes or noise
  // bursts of its own.  clear() stops the speech queue; called on
  // shift end, demo exit and menu entry so scheduled phrases never
  // play over the evaluation screen.
  clear(): void { this.stopRadioQueue(); /* original $80 stop */ }

  // ----- ESS speech phrases (original recordings, essData.ts) -----
  // phraseBufs[voice][idx]: voice 0 = $81 pitch stream, 1 = $82 stream.
  // Each voice is its own tick-accurate capture played at rate 1.0 —
  // no resampling pitch-shift (that raised e.g. the phrase-19
  // "roger" tail by x1.23 while other phrases sat at ~x1.1).
  private phraseBufs: (AudioBuffer | null)[][] | null = null;
  private radioVoice = 0; // 0 = $81 pitch, 1 = $82 pitch
  private radioSrcs: AudioBufferSourceNode[] = [];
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
  // squelch = frag-44 pause.  Phrases are queued back-to-back like the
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
    for (const code of codes) {
      if (code === 128) { this.stopRadioQueue(); t = this.ctx.currentTime + 0.02; continue; }
      if (code === 129) { this.radioVoice = 0; continue; }
      if (code === 130) { this.radioVoice = 1; continue; }
      if (code === 254) { t += 0.06; continue; }
      if (code === 255) {
        // $FF squelch: K writes tick registers on gated voices
        // (inaudible), then N plays frag 44 — a 3969-tick pause.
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
      src.connect(this.master);
      src.start(t);
      this.radioSrcs.push(src);
      src.onended = () => { const i = this.radioSrcs.indexOf(src); if (i >= 0) this.radioSrcs.splice(i, 1); };
      t += buf.duration + 0.035;
    }
    this.radioEndAt = t;
  }

  // NO invented sounds at all (explicit user requirement): UI
  // moves/confirms, landings, crashes, conflicts and the evaluation
  // fanfare are silent in the port, exactly like the original
  // (BASIC menus + radar shift have no music/beeps beyond the ESS
  // speech queue with its $FF squelch).  Kept as no-op methods so
  // call sites stay unchanged.
  move(): void { /* silent */ }
  confirm(): void { /* silent */ }
  deny(): void { /* silent */ }
  land(): void { /* CLEAR->LAND speech only */ }
  crash(): void { /* silent */ }
  conflict(): void { /* silent */ }
  fanfare(_fired: boolean): void { /* silent evaluation screen */ }
  demoStart(): void { /* silent */ }
  // Audio-options test: the original emergency call opening
  // ($4211 builder): squelch, voice $82, "this is" (16), callsign
  // United (10) + digits 1-0-1, "emergency" (17).  Original ESS
  // phrases only — not an invented sound.
  radio(): void { this.playRadio([255, 130, 16, 10, 1, 0, 1, 17, 254]); }
}

export const sid = new SidVoice();
