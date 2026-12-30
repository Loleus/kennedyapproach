// True-SID phrase rendering via the deepsid WebSIDPlay engine
// (public/engine/: libsidplayfp-based 6510+CIA+SID in WASM,
// backend glue by Juergen Wothke, https://github.com/Chordian/deepsid).
//
// The Kennedy Approach .sid (org_prg/Kennedy_Approach.sid) is the
// ESS demo RSID: subsong N speaks ESS phrase N through the demo
// driver (game N.PRG relocated, buffer at $C060) at the $82 pilot
// pitch ($C56F=$64/$C571=$FD).  The tower ($81) voice is the same
// file with the two pitch bytes patched to the K $81 values
// ($C56F=$00/$C571=$FF) and loaded under a second FS name.
//
// Rendered phrases are time-aligned to the essData tick streams
// (active-span stretch + head/tail pads), so scheduling/pitch in
// sid.ts are unchanged, but the timbre is the real 6581 output
// instead of linear nibble playback.  Any failure (engine not
// ready, no activity) returns null and sid.ts falls back to the
// nibble buffers.

import { ESS_VOICE0, ESS_VOICE1, ESS_RATE } from './essData';

declare global {
  interface Window {
    spp_backend_state_SIDPlay?: any;
    WASM_SEARCH_PATH?: string;
    ScriptNodePlayer?: any;
  }
}

const ENGINE_SR = 48000;
const FRAME_TAIL = 288000; // 3 s of elements after last activity
const ACT_THR = 700; // int16 activity threshold (~0.5 nibble)
const GAIN = 2.6;
// file offsets of $C56F/$C571 in Kennedy_Approach.sid
// (header 124 + load word 2 + (addr - $9800))
const OFF_C56F = 124 + 2 + (0xC56F - 0x9800);
const NAME_PILOT = 'Kennedy_Approach.sid';
const NAME_TOWER = 'Kennedy_Approach81.sid';

let mod: any = null;
let ready = false;
let starting: Promise<void> | null = null;
let pilotBytes: Uint8Array | null = null;
let loadedVoice = -1; // 0 tower (patched), 1 pilot (demo)
const cache = new Map<string, Float32Array>();
const spans = new Map<string, { n: number; first: number; last: number }>();

function essSpan(voice: number, idx: number) {
  const key = `${voice}:${idx}`;
  const hit = spans.get(key);
  if (hit) return hit;
  const ph = (voice === 1 ? ESS_VOICE1 : ESS_VOICE0)[idx];
  let out = { n: 0, first: -1, last: -1 };
  if (ph) {
    const bin = atob(ph.b64);
    out = { n: ph.n, first: -1, last: -1 };
    for (let i = 0; i < ph.n; i++) {
      const b = bin.charCodeAt(i >> 1);
      const v = (i & 1) === 0 ? (b & 0x0F) : (b >> 4) & 0x0F;
      if (v !== 7 && v !== 8) {
        if (out.first < 0) out.first = i;
        out.last = i;
      }
    }
  }
  spans.set(key, out);
  return out;
}

function loadScript(src: string): Promise<void> {
  return new Promise((resolve, reject) => {
    const s = document.createElement('script');
    s.src = src;
    s.onload = () => resolve();
    s.onerror = () => reject(new Error(`engine glue load failed: ${src}`));
    document.head.appendChild(s);
  });
}

async function fetchBytes(url: string): Promise<Uint8Array> {
  const r = await fetch(url);
  if (!r.ok) throw new Error(`fetch ${url}: ${r.status}`);
  return new Uint8Array(await r.arrayBuffer());
}

function installFile(name: string, bytes: Uint8Array): void {
  try { mod.FS_unlink('/' + name); } catch { /* not present */ }
  mod.FS_createDataFile('/', name, bytes, true, true, true);
}

function loadTune(bytes: Uint8Array, name: string): boolean {
  const buf = mod._malloc(bytes.length);
  try {
    mod.HEAPU8.set(bytes, buf);
    const ret = mod.ccall('emu_load_file', 'number',
      ['string', 'number', 'number', 'number', 'number', 'number', 'number', 'number'],
      [name, buf, bytes.length, ENGINE_SR, 0, 0, 0, 0]);
    return ret === 0;
  } finally {
    mod._free(buf);
  }
}

function ensureVoice(voice: number): boolean {
  if (!ready || !pilotBytes) return false;
  if (loadedVoice === voice) return true;
  const bytes = voice === 1 ? pilotBytes : towerBytes();
  if (!bytes) return false;
  try {
    if (!loadTune(bytes, voice === 1 ? NAME_PILOT : NAME_TOWER)) return false;
  } catch { return false; }
  loadedVoice = voice;
  return true;
}

let towerCache: Uint8Array | null = null;
function towerBytes(): Uint8Array | null {
  if (!pilotBytes) return null;
  if (!towerCache) {
    towerCache = new Uint8Array(pilotBytes);
    towerCache[OFF_C56F] = 0x00; // $C56F (K $81 pitch lo)
    towerCache[OFF_C56F + 2] = 0xFF; // $C571 (K $81 pitch hi)
  }
  return towerCache;
}

// Render one demo subsong (= ESS phrase idx) to mono int16 @48k.
function renderSong(idx: number): Int16Array | null {
  try {
    mod.ccall('emu_set_subsong', 'number', ['number'], [idx]);
    const chunks: Int16Array[] = [];
    let pos = 0, lastAct = -1;
    for (let f = 0; f < 900; f++) {
      const end = mod.ccall('emu_compute_audio_samples', 'number') || 0;
      const ptr = mod._emu_get_audio_buffer();
      const len = mod._emu_get_audio_buffer_length();
      if (len <= 0) { if (end) break; continue; }
      const ch = mod.HEAP16.slice(ptr >> 1, (ptr >> 1) + len);
      chunks.push(ch);
      for (let i = 0; i < ch.length; i++) {
        if (Math.abs(ch[i]) > ACT_THR) lastAct = pos + i;
      }
      pos += ch.length;
      if (end) break;
      if (lastAct >= 0 && pos - lastAct > FRAME_TAIL) break;
    }
    if (lastAct < 0) return null;
    const all = new Int16Array(pos);
    let o = 0;
    for (const c of chunks) { all.set(c, o); o += c.length; }
    return all;
  } catch {
    return null;
  }
}

// Align a rendered phrase to its essData tick stream: stretch the
// active span onto the essData active span, pad head/tail silence
// to the full stream length.  Output Float32 at outSr.
function align(samples: Int16Array, voice: number, idx: number, outSr: number): Float32Array | null {
  const sp = essSpan(voice, idx);
  if (sp.first < 0 || sp.n === 0) return null;
  let rFirst = -1, rLast = -1;
  for (let i = 0; i < samples.length; i++) {
    if (Math.abs(samples[i]) > ACT_THR) {
      if (rFirst < 0) rFirst = i;
      rLast = i;
    }
  }
  if (rFirst < 0) return null;
  const m = 480; // 10 ms margins @48k
  const s0 = Math.max(0, rFirst - m);
  const s1 = Math.min(samples.length, rLast + m);
  const essSpan48 = ((sp.last - sp.first) / ESS_RATE) * ENGINE_SR;
  const rendSpan = Math.max(1, rLast - rFirst);
  const scale = essSpan48 / rendSpan;
  if (scale < 0.4 || scale > 2.5) return null; // implausible mapping
  const segLen48 = s1 - s0;
  const outSeg = Math.max(1, Math.round(segLen48 * scale * (outSr / ENGINE_SR)));
  const total = Math.round((sp.n / ESS_RATE) * outSr);
  const out = new Float32Array(total);
  let lead = Math.round(((sp.first / ESS_RATE) * outSr) - m * scale * (outSr / ENGINE_SR));
  lead = Math.max(0, Math.min(lead, total - 1));
  const gain = GAIN / 32768;
  for (let i = 0; i < outSeg; i++) {
    const x = (i / Math.max(1, outSeg - 1)) * (segLen48 - 1);
    const j = Math.floor(x), f = x - j;
    const a = samples[s0 + j] ?? 0;
    const b = samples[Math.min(s0 + j + 1, samples.length - 1)] ?? 0;
    const at = lead + i;
    if (at < total) out[at] = (a * (1 - f) + b * f) * gain;
  }
  return out;
}

export function engineInit(): void {
  if (starting) return;
  starting = (async () => {
    try {
      if (typeof window === 'undefined' || typeof document === 'undefined') return;
      window.WASM_SEARCH_PATH = 'engine/';
      window.ScriptNodePlayer = {
        getInstance: () => ({
          isReady: () => true,
          _fileRequestCallback: () => 0,
          _fileSizeRequestCallback: () => pilotBytes?.length ?? 11807,
        }),
      };
      await loadScript('engine/backend_websidplay.js');
      mod = window.spp_backend_state_SIDPlay;
      if (!mod) return;
      const t0 = Date.now();
      while (mod.notReady && Date.now() - t0 < 15000) {
        await new Promise(r => setTimeout(r, 50));
      }
      if (mod.notReady) return;
      pilotBytes = await fetchBytes('engine/Kennedy_Approach.sid');
      installFile(NAME_PILOT, pilotBytes);
      installFile(NAME_TOWER, towerBytes() as Uint8Array);
      ready = true;
    } catch {
      ready = false;
    }
  })();
}

export function engineReady(): boolean {
  return ready;
}

// Synchronous (once the module is up): render+align+cache one
// phrase.  Returns null while the engine is unavailable.
export function engineRenderPhrase(idx: number, voice: number, outSr: number): Float32Array | null {
  if (!ready || idx < 0 || idx >= 40) return null;
  const key = `${voice}:${idx}@${outSr}`;
  const hit = cache.get(key);
  if (hit) return hit;
  if (!ensureVoice(voice)) return null;
  const raw = renderSong(idx);
  if (!raw) return null;
  const out = align(raw, voice, idx, outSr);
  if (out) cache.set(key, out);
  return out;
}
