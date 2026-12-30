// Phrase rendering through the author's WebSID core (wozzle-c64's
// WebSid6581Core, proven in Wozzle/Locomotion): the Kennedy
// Approach demo RSID (kennedySidBinary.ts) is played by the real
// 6581 engine, subtune N = ESS phrase N (verified: phrase 19
// matches the essData stream).
//
// Only the TOWER voice (0) is rendered here, with bytes patched
// to the K $81 pitch ($C56F=$00/$C571=$FF): its spectrum matches
// the game capture.  The demo body's pilot ($82) render does NOT
// match the game's pilot spectrum (demo base $C56D=$98 vs game
// $50 changes the pilot scene flow - dominant ~1408 Hz vs
// ~500 Hz in the game captures; FINDINGS correction 8), so pilot
// phrases keep the essData nibble buffers in sid.ts.
// Correction 9: tower playback also uses the captures (engine
// tower carrier pitch rejected by ear vs the game); this module
// preloads only when USE_ENGINE_TOWER is enabled in sid.ts.
//
// Kennedy's driver does not restart via the core's
// selectSubtune (verified: after any render the emu stays
// silent), so every phrase is rendered with a FRESH core
// instance.  The 40 tower renders run as a background preload
// after the first user gesture (priority phrases first), each
// cached and time-aligned to the essData tick stream
// (envelope-correlation offset/scale) so sid.ts scheduling and
// pitch are unchanged.  Until a phrase is rendered (or on any
// failure) sid.ts uses the nibble buffers.

import { WebSid6581Core } from './webSid6581Core';
import { ESS_VOICE0, ESS_VOICE1, ESS_RATE } from './essData';
import { KENNEDY_SID_BASE64 } from './kennedySidBinary';

const cache = new Map<string, Float32Array>();
const spanCache = new Map<string, { n: number; first: number; last: number }>();
let started = false;
let voiceDead = [false, false];

const GAIN = 2.6;
// file offsets of $C56F/$C571 in Kennedy_Approach.sid
// (PSID header 124 + load word 2 + (addr - $9800))
const OFF_C56F = 124 + 2 + (0xC56F - 0x9800);

function essSpan(voice: number, idx: number) {
  const key = `${voice}:${idx}`;
  const hit = spanCache.get(key);
  if (hit) return hit;
  const ph = (voice === 1 ? ESS_VOICE1 : ESS_VOICE0)[idx];
  const out = { n: ph ? ph.n : 0, first: -1, last: -1 };
  if (ph) {
    const bin = atob(ph.b64);
    for (let i = 0; i < ph.n; i++) {
      const b = bin.charCodeAt(i >> 1);
      const v = (i & 1) === 0 ? (b & 0x0F) : (b >> 4) & 0x0F;
      if (v !== 7 && v !== 8) {
        if (out.first < 0) out.first = i;
        out.last = i;
      }
    }
  }
  spanCache.set(key, out);
  return out;
}

function sidBytes(patched: boolean): Uint8Array {
  const bin = atob(KENNEDY_SID_BASE64);
  const u = new Uint8Array(bin.length);
  for (let i = 0; i < bin.length; i++) u[i] = bin.charCodeAt(i);
  if (patched) {
    u[OFF_C56F] = 0x00; // $C56F (K $81)
    u[OFF_C56F + 2] = 0xFF; // $C571 (K $81)
  }
  return u;
}

// essData envelope: mean |nibble-7.5| per 5 ms hop.
function essEnv(voice: number, idx: number, sp: { n: number }): number[] {
  const ph = (voice === 1 ? ESS_VOICE1 : ESS_VOICE0)[idx];
  const hop = Math.max(1, Math.round(ESS_RATE * 0.005));
  const out: number[] = [];
  if (!ph) return out;
  const bin = atob(ph.b64);
  for (let s0 = 0; s0 < sp.n; s0 += hop) {
    let acc = 0, c = 0;
    for (let i = s0; i < Math.min(s0 + hop, sp.n); i++) {
      const b = bin.charCodeAt(i >> 1);
      const v = (i & 1) === 0 ? b & 0x0F : (b >> 4) & 0x0F;
      acc += Math.abs(v - 7.5) / 7.5;
      c++;
    }
    out.push(acc / Math.max(1, c));
  }
  return out;
}

// Align rendered samples to the essData tick stream by envelope
// cross-correlation: find (tau, k) with emu_t = tau + k*ess_t
// maximising correlation of 5 ms envelopes, then resample.
// Rendered samples in the first 0.12 s (init burst) are excluded
// from scoring.  Returns null when the best correlation is weak
// (wrong subtune mapping) so sid.ts falls back to nibbles.
function align(samples: Float32Array, voice: number, idx: number, outSr: number): Float32Array | null {
  const sp = essSpan(voice, idx);
  if (sp.n === 0) return null;
  const hopS = Math.round(outSr * 0.005);
  const envR: number[] = [];
  for (let s0 = 0; s0 < samples.length; s0 += hopS) {
    let acc = 0, c = 0;
    for (let i = s0; i < Math.min(s0 + hopS, samples.length); i++) { acc += Math.abs(samples[i]); c++; }
    envR.push(acc / Math.max(1, c));
  }
  const envE = essEnv(voice, idx, sp);
  const guardBins = Math.floor(0.12 / 0.005);
  let bestCorr = -2, bestTau = 0, bestK = 1;
  for (const k of [0.94, 0.97, 1.0, 1.03, 1.06]) {
    for (let tauB = -10; tauB <= 40; tauB++) {
      let n = 0, ma = 0, mb = 0;
      const pairs: [number, number][] = [];
      for (let i = 0; i < envE.length; i++) {
        const j = Math.round(tauB + k * i);
        if (j < guardBins || j >= envR.length) continue;
        pairs.push([envE[i], envR[j]]);
        ma += envE[i]; mb += envR[j]; n++;
      }
      if (n < 8) continue;
      ma /= n; mb /= n;
      let num = 0, da = 0, db = 0;
      for (const [a, b] of pairs) { num += (a - ma) * (b - mb); da += (a - ma) ** 2; db += (b - mb) ** 2; }
      if (da <= 0 || db <= 0) continue;
      const c = num / Math.sqrt(da * db);
      if (c > bestCorr) { bestCorr = c; bestTau = tauB; bestK = k; }
    }
  }
  // Correct renders peak at ~0.7 with this envelope metric
  // (SID audio envelope vs nibble-deviation envelope); 0.35 is
  // still ~5 sigma above chance for ~200 bins.
  if (bestCorr < 0.35) return null;
  const total = Math.round((sp.n / ESS_RATE) * outSr);
  const out = new Float32Array(total);
  // Both envelope hops are 5 ms, so emu_t = tau + k * ess_t with
  // tau in seconds directly.
  const tauSec = (bestTau * hopS) / outSr;
  for (let i = 0; i < total; i++) {
    const t = i / outSr;
    const x = (tauSec + bestK * t) * outSr;
    const j = Math.floor(x), f = x - j;
    const a = j >= 0 && j < samples.length ? samples[j] : 0;
    const b = j + 1 >= 0 && j + 1 < samples.length ? samples[j + 1] : 0;
    out[i] = (a * (1 - f) + b * f) * GAIN;
  }
  return out;
}

async function renderPhrase(idx: number, voice: number, outSr: number): Promise<void> {
  const key = `${voice}:${idx}@${outSr}`;
  if (cache.has(key) || voiceDead[voice]) return;
  try {
    const sp = essSpan(voice, idx);
    if (sp.n === 0) return;
    const core = await WebSid6581Core.create(outSr, sidBytes(voice === 0));
    core.selectSubtune(idx);
    // Render the full budget (no early break): phrases contain
    // internal pauses and a lead-in before the first syllable, so
    // silence-based stopping would truncate them.  Rendering is
    // cheap (~10 ms per 0.12 s chunk).
    const maxSamples = Math.ceil(((sp.n / ESS_RATE) * 1.5 + 1.0) * outSr);
    const chunkLen = Math.max(2048, Math.round(outSr * 0.12));
    const chunks: Float32Array[] = [];
    let total = 0;
    while (total < maxSamples) {
      const buf = new Float32Array(chunkLen);
      core.render(buf);
      chunks.push(buf);
      total += buf.length;
    }
    const all = new Float32Array(total);
    let o = 0;
    for (const c of chunks) { all.set(c, o); o += c.length; }
    const aligned = align(all, voice, idx, outSr);
    if (aligned) cache.set(key, aligned);
  } catch {
    voiceDead[voice] = true; // fall back to nibble buffers for this voice
  }
}

const PRIORITY = [19, 16, 17, 18, 20, 21, 22];

export function sidEngineInit(sampleRate: number): void {
  if (started) return;
  started = true;
  if (typeof window === 'undefined' || typeof WebAssembly === 'undefined') return;
  const order: number[] = [...PRIORITY];
  for (let i = 0; i < 40; i++) if (!PRIORITY.includes(i)) order.push(i);
  void (async () => {
    for (const idx of order) {
      await renderPhrase(idx, 0, sampleRate); // tower only (see header)
      await new Promise((r) => setTimeout(r, 10));
    }
  })();
}

// Synchronous cache lookup for sid.ts; null until preloaded.
export function sidEngineRenderPhrase(idx: number, voice: number, outSr: number): Float32Array | null {
  return cache.get(`${voice}:${idx}@${outSr}`) ?? null;
}
