// Kennedy Approach — radar simulation core (TypeScript port).
// Extracted from the original engine behaviour; rendering of the radar
// bitmap/map comes from byte-exact dumps (assets.ts) via vic.ts.
// UI (windows/buttons) lives in App.tsx; this module is pure logic +
// per-frame bitmap preparation (HUD data block drawn into the bitmap).

import { RADARS, OPTIONS, GLYPH, ICON_TABLE, ICON_MTAIL, ICON_TRAIL, type RadarAirport } from './assets';
import type { VicRegs, SpriteReg } from './vic';

export { RADARS };

const SPAWN_INTERVAL = [30, 22, 16, 12, 9];
const MAX_AC = [4, 5, 6, 7, 7]; // 7 blip sprites + 1 cursor sprite
const AIRLINES = ['AA', 'DL', 'UA', 'WN', 'CO', 'NW', 'US', 'AS'];
const ORIGS = ['CHI', 'DAL', 'STL', 'MEM', 'BNA', 'JAN', 'HSV', 'TYS', 'LIT', 'CHA', 'MIA', 'TAM'];
const CLOCK_RATE = 1; // game clock runs in real time

// ---------------- radar ----------------
export interface Aircraft {
  id: number; slot: number; callsign: string; orig: string; destIsAirport: boolean;
  x: number; y: number; hd: number; alt: number; type: string; speed: number;
  cmdHd: number | null; cmdAlt: number | null; state: string;
}

const AC_SPEEDS: Record<string, number> = { LIGHT: 0.9, PROP: 1.2, JET: 1.5, CONCORDE: 2.0 };
export const TYPE_KTS: Record<string, number> = { LIGHT: 140, PROP: 230, JET: 450, CONCORDE: 1200 };

// Aircraft markers: original sprite shapes (bank + ptr*64) by type.
// Static plane icons baked into the map bitmaps (entry-point decor in the
// original) — erased at runtime by repainting from a plain donor cell 6 left,
// so only the moving aircraft glyphs remain on the scope.
const ICON_RECTS: Record<string, [number, number, number, number, number][]> = {
  // [x0, y0, x1, y1, donorDx]
  // Merged from (a) baked entry-point icons and (b) the full glyph
  // footprints (main+trail+third) of the aircraft that were flying in
  // the source dumps the maps were taken from — incomplete erasure
  // left hanging fragments at the edges / off-corridor.
  ATL: [[10, 4, 14, 13, -6], [28, 6, 32, 9, -6]],
  FTW: [[34, 8, 36, 11, -4], [25, 10, 28, 13, -8], [22, 13, 26, 17, -6], [1, 8, 4, 12, 6]],
  DEN: [[19, 17, 21, 20, -6], [18, 4, 22, 8, -6]],
  DCA: [[27, 7, 31, 10, -6], [21, 16, 26, 19, -6], [26, 21, 30, 24, -6]],
};

// Full M.PRG icon area ($5992..$5EFC): main entries 0-32 + $9145 detail patterns.
const ICON_AREA = new Uint8Array([...ICON_TABLE, ...ICON_MTAIL]);

// Aircraft are drawn INTO the bitmap with the original engine's own
// blitter (K.asm $8F84): table icon (3x7 cells) + altitude shadow trail
// ($9108) + per-slot detail blit ($9145), using pattern data recovered
// from the PRG files (see ICON_TABLE in assets.ts). Sprites 1-7 are
// static radar stations; sprite 0 is the selection cursor.
// Type -> sprite size group (original record byte11): 0 large, 1 medium,
// 2 small. Heading bucket byte3 has math angle (b3-4)*45deg (b3=4: east).
const TYPE_GRP: Record<string, number> = { LIGHT: 2, PROP: 1, JET: 1, CONCORDE: 0 };
// Airway corridors (px) recovered from the original record dumps
// (ka_demo1 WAS: verticals x=72/216, horizontals y=84/156;
// ka_atlanta1 ATL: x=88/184/232, tape ATL: y=100; ka_offer2 FTW: y=132;
// ka_offer3 DEN: x=152). Aircraft fly straight along corridors.
// Cruise altitude by type (record byte2 in hundreds of ft; jets 80=8000ft).
const CORRIDORS: Record<string, { v: number[]; h: number[] }> = {
  ATL: { v: [88, 184, 232], h: [100] },
  FTW: { v: [], h: [132] },
  DEN: { v: [152], h: [] },
  DCA: { v: [72, 216], h: [84, 156] },
};
const SPAWN_ALT: Record<string, number> = { LIGHT: 2500, PROP: 5000, JET: 8000, CONCORDE: 8000 };

// static radar stations per airport (sprite slots 1-7 from VC64 dumps)
interface Station { x: number; y: number; col: number; ex: number; ey: number; prio: number; mc: number }
const STATIONS: Record<string, Record<number, Station>> = {
  ATL: {3:{x:305,y:100,col:3,ex:0,ey:0,prio:1,mc:0}, 4:{x:265,y:161,col:7,ex:0,ey:0,prio:1,mc:0}, 6:{x:114,y:162,col:1,ex:0,ey:0,prio:1,mc:0}, 7:{x:178,y:162,col:1,ex:0,ey:0,prio:1,mc:0}},
  FTW: {3:{x:305,y:100,col:3,ex:0,ey:0,prio:1,mc:0}, 4:{x:233,y:161,col:7,ex:0,ey:0,prio:1,mc:0}, 5:{x:185,y:121,col:7,ex:0,ey:0,prio:1,mc:0}, 6:{x:82,y:162,col:1,ex:0,ey:0,prio:1,mc:0}, 7:{x:146,y:162,col:1,ex:0,ey:0,prio:1,mc:0}},
  DEN: {3:{x:305,y:148,col:3,ex:0,ey:0,prio:1,mc:0}, 4:{x:185,y:193,col:7,ex:0,ey:0,prio:1,mc:0}},
  DCA: {3:{x:65,y:209,col:3,ex:0,ey:0,prio:1,mc:0}, 4:{x:265,y:137,col:7,ex:0,ey:0,prio:1,mc:0}, 5:{x:249,y:201,col:7,ex:0,ey:0,prio:1,mc:0}, 6:{x:66,y:138,col:1,ex:0,ey:0,prio:1,mc:0}, 7:{x:130,y:138,col:1,ex:0,ey:0,prio:1,mc:0}},
};

export class KennedyRadar {
  airport: RadarAirport;
  clean: Uint8Array;   // pristine 64K
  work: Uint8Array;    // per-frame working copy
  colorClean: Uint8Array;
  color: Uint8Array;
  regs: VicRegs;
  bank: number; bmpBase: number; screenBase: number;
  aircraft: Aircraft[] = [];
  nextId = 1;
  clockSec = 0; // game seconds since 01:00:00
  selectedId: number | null = null;
  spawnT = 4;
  skill: number;
  demo: boolean;
  paused = false;
  msg = ''; msgT = 0;
  stats = { landings: 0, crashes: 0, conflictMin: 0, delayMin: 0 };

  constructor(airport: RadarAirport, skill: number, demo: boolean) {
    this.airport = airport; this.skill = skill; this.demo = demo;
    this.bank = airport.bank;
    this.clean = new Uint8Array(65536);
    this.clean.set(airport.mem, airport.bank);
    this.work = new Uint8Array(65536);
    this.colorClean = Uint8Array.from(airport.color);
    this.color = new Uint8Array(1024);
    this.regs = { ctrl1: airport.ctrl1, ctrl2: airport.ctrl2, bg: airport.bg, bankBase: airport.bank, screenRel: airport.screenRel, charsetRel: airport.charsetRel };
    this.bmpBase = airport.bank + airport.charsetRel;
    this.screenBase = airport.bank + airport.screenRel;
    // Erase baked icons + source-dump aircraft glyphs from the map
    // bitmap; donors are read from a pristine snapshot and chosen to
    // avoid every erasure rect, so no glyph ink is ever copied over.
    {
      const srcBmp = this.clean.slice();
      const srcCol = this.colorClean.slice();
      for (const [x0, y0, x1, y1, dx] of ICON_RECTS[airport.code] ?? []) {
        for (let cy = y0; cy <= y1; cy++) {
          for (let cx = x0; cx <= x1; cx++) {
            const sx = Math.min(39, Math.max(0, cx + dx));
            const cell = cy * 40 + cx, scell = cy * 40 + sx;
            for (let r = 0; r < 8; r++) this.clean[this.bmpBase + cell * 8 + r] = srcBmp[this.bmpBase + scell * 8 + r];
            this.clean[this.screenBase + cell] = srcBmp[this.screenBase + scell];
            this.colorClean[cell] = srcCol[scell];
          }
        }
      }
    }
    // Original init (dumps): the scope opens EMPTY. Aircraft records are
    // pre-staged inactive at the corridor ends and the generator
    // activates them one by one at the skill interval — nothing is
    // enroute at t=0 (ATL/DFW/DEN/WAS first frames show 1-3 aircraft
    // only after the generator has run; demo attract has 8 after minutes).
    this.spawnT = SPAWN_INTERVAL[skill - 1];
  }

  selected(): Aircraft | null { return this.aircraft.find(a => a.id === this.selectedId) ?? null; }

  spawn(): void {
    const cap = this.demo ? 10 : MAX_AC[this.skill - 1]; // demo ram_02 shows 8 concurrent
    if (this.aircraft.length >= cap) return;
    const used = new Set(this.aircraft.map(a => a.slot));
    let slot = 0; while (used.has(slot)) slot++; // lowest free record slot (0..25)
    // Generator from the original dumps: aircraft appear at corridor
    // ends (or map entry points) and fly straight along the airway at
    // cruise altitude; they leave at the far end or land when vectored.
    const cor = CORRIDORS[this.airport.code] ?? { v: [], h: [] };
    const specs: { x: number; y: number; hd: number }[] = [];
    // Enter from off-screen: from under the top status bar, from below
    // the bottom edge, or from the side edges — never pop into mid-map.
    for (const x of cor.v) { specs.push({ x, y: 42, hd: 180 }); specs.push({ x, y: 214, hd: 0 }); }
    for (const y of cor.h) { specs.push({ x: -8, y, hd: 90 }); specs.push({ x: 328, y, hd: 270 }); }
    if (!specs.length) return;
    const spec = specs[(Math.random() * specs.length) | 0];
    const r = spec.hd * Math.PI / 180;
    let x = spec.x, y = spec.y;
    // Enter from just beyond the edge (behind the status bar for the
    // top entries) and fly in — the glyph emerges gradually, as in the
    // original (pre-staged records activate at the corridor ends).
    const back = Math.random() * 6;
    x -= Math.sin(r) * back; y += Math.cos(r) * back;
    const types = ['LIGHT', 'PROP', 'JET', 'CONCORDE'];
    const type = types[(Math.random() * types.length) | 0];
    const cs = AIRLINES[(Math.random() * AIRLINES.length) | 0] + String(100 + ((Math.random() * 900) | 0));
    const destIsAirport = Math.random() < 0.45;
    this.aircraft.push({
      id: this.nextId++, slot, callsign: cs,
      orig: ORIGS[(Math.random() * ORIGS.length) | 0],
      destIsAirport, x, y, hd: spec.hd,
      alt: SPAWN_ALT[type] ?? 8000,
      type, speed: AC_SPEEDS[type], cmdHd: null, cmdAlt: null,
      state: destIsAirport ? 'INBOUND' : 'OUTBOUND',
    });
  }

  say(msg: string, dur = 1.8): void { this.msg = msg; this.msgT = dur; }

  // Radio message in the original format (demo dump):
  // "AM513: TURN RIGHT -> 315, CLIMB -> 2000"
  ack(a: Aircraft): void {
    const parts: string[] = [];
    if (a.cmdHd !== null) {
      const d = ((Math.round(a.cmdHd) - Math.round(a.hd) + 540) % 360) - 180;
      if (Math.abs(d) >= 1) parts.push(`TURN ${d > 0 ? 'RIGHT' : 'LEFT'} -> ${String(((Math.round(a.cmdHd) % 360) + 360) % 360).padStart(3, '0')}`);
    }
    if (a.cmdAlt !== null) {
      const tgt = Math.round(a.cmdAlt);
      if (tgt > Math.round(a.alt)) parts.push(`CLIMB -> ${tgt}`);
      else if (tgt < Math.round(a.alt)) parts.push(`DESCEND -> ${tgt}`);
    }
    this.say(parts.length ? `${a.callsign}: ${parts.join(', ')}` : `${a.callsign}: ROGER`, 3);
  }
  // joystick fire button: transmit current commands
  fireSelected(): void { const a = this.selected(); if (a) this.ack(a); }
  cycleSelection(dir: number): void {
    if (!this.aircraft.length) return;
    const i = this.aircraft.findIndex(a => a.id === this.selectedId);
    const n = this.aircraft.length;
    const j = i < 0 ? (dir > 0 ? 0 : n - 1) : (((i + dir) % n) + n) % n;
    this.select(this.aircraft[j]);
  }

  update(dt: number): void {
    if (this.paused) return;
    this.clockSec += dt * CLOCK_RATE;
    this.msgT -= dt;
    this.spawnT -= dt;
    if (this.spawnT <= 0) { this.spawn(); this.spawnT = SPAWN_INTERVAL[this.skill - 1] * (0.7 + Math.random() * 0.6); }
    const ap = this.airport.airport;
    const axis = ap.vertical ? 0 : 90;

    for (const a of this.aircraft) {
      // autopilot (demo)
      if (this.demo) {
        if (a.destIsAirport) {
          const want = (Math.atan2(ap.x - a.x, -(ap.y - a.y)) * 180 / Math.PI + 360) % 360;
          a.cmdHd = want;
          const d = Math.hypot(ap.x - a.x, ap.y - a.y);
          a.cmdAlt = d < 26 ? 0 : d < 70 ? 500 : Math.max(1500, a.alt);
        } else { a.cmdHd = a.hd; a.cmdAlt = a.alt; }
      }
      // turn toward target heading
      const tHd = a.cmdHd !== null ? a.cmdHd : a.hd;
      let diff = ((tHd - a.hd + 540) % 360) - 180;
      const turn = 12 * dt;
      a.hd = (a.hd + Math.max(-turn, Math.min(turn, diff)) + 360) % 360;
      // altitude toward target
      const tAlt = a.cmdAlt !== null ? a.cmdAlt : a.alt;
      const dAlt = tAlt - a.alt;
      a.alt += Math.max(-300 * dt, Math.min(300 * dt, dAlt));
      // move
      const r = a.hd * Math.PI / 180;
      a.x += Math.sin(r) * a.speed * dt;
      a.y -= Math.cos(r) * a.speed * dt;
      // landing / ground
      const dAp = Math.hypot(ap.x - a.x, ap.y - a.y);
      const axisDiff = Math.min(Math.abs(((a.hd - axis) % 180 + 360) % 180), 180 - Math.abs(((a.hd - axis) % 180 + 360) % 180));
      if (a.state === 'INBOUND' && dAp < 16 && a.alt <= 1000 && axisDiff < 50) {
        a.state = 'LANDING'; a.cmdAlt = 0;
        a.cmdHd = Math.abs(((a.hd - axis + 540) % 360) - 180) < 90 ? axis : axis + 180;
      }
      if (a.state === 'LANDING' && a.alt <= 0) {
        if (dAp < 26) { this.stats.landings++; this.say('LANDED'); a.state = 'DONE'; }
        else { this.stats.crashes++; this.say('CRASH'); a.state = 'DONE'; }
      } else if (a.alt <= 0 && a.state !== 'LANDING') {
        // descended into ground away from airport (only if player commanded 0)
        if (a.cmdAlt === 0) { this.stats.crashes++; this.say('CRASH'); a.state = 'DONE'; }
      }
      // leaving the sector (fully off-screen only: aircraft cross the
      // top status rows and exit at the edges — never vanish mid-map)
      if (a.x < -30 || a.x > 350 || a.y < -14 || a.y > 230) {
        if (a.state === 'INBOUND') this.stats.delayMin += 2;
        a.state = 'DONE';
      }
    }
    // conflicts / collisions
    let conflict = false;
    for (let i = 0; i < this.aircraft.length; i++) {
      for (let j = i + 1; j < this.aircraft.length; j++) {
        const a = this.aircraft[i], b = this.aircraft[j];
        if (a.state === 'DONE' || b.state === 'DONE') continue;
        const d = Math.hypot(a.x - b.x, a.y - b.y);
        const dAlt = Math.abs(a.alt - b.alt);
        if (d < 13 && dAlt < 1000) { conflict = true; this.stats.conflictMin += dt * CLOCK_RATE / 60; }
        if (d < 4.5 && dAlt < 500) {
          a.state = 'DONE'; b.state = 'DONE';
          this.stats.crashes += 2; this.say('CRASH');
        }
      }
    }
    if (conflict && this.msgT <= 0) this.say('CONFLICT', 0.4);
    this.aircraft = this.aircraft.filter(a => a.state !== 'DONE');
    if (this.selectedId !== null && !this.aircraft.some(a => a.id === this.selectedId)) this.selectedId = null;
  }

  // ----- bitmap HUD -----
  setPair(x: number, y: number, pair: number): void {
    const cell = ((y >> 3) * 40) + (x >> 3);
    const idx = this.bmpBase + cell * 8 + (y & 7);
    const sh = 6 - (x & 6);
    this.work[idx] = (this.work[idx] & ~(3 << sh)) | (pair << sh);
  }

  // Faithful port of the $8F84 blitter (K.asm) plus its $9108/$9145
  // callers: per row, copy width data bytes + width mask bytes, shift
  // both right by (zB5 & 6) across 4 bytes, then per column
  // dst = ((dst ^ data) & mask) ^ dst (columns stride 8 bitmap bytes).
  // zB5/zB7 are the icon origin in pixels (zB5 even, as in record math).
  stampIcon(pat: ArrayLike<number>, off: number, zB5: number, zB7: number, rows: number, width: number): void {
    const bmp = this.bmpBase;
    let p = off;
    for (let r = 0; r < rows; r++) {
      const yy = zB7 + r;
      const b1 = [0, 0, 0, 0], b2 = [0, 0, 0, 0];
      for (let i = 0; i < width; i++) { b1[i] = pat[p + i]; b2[i] = pat[p + width + i]; }
      const sh = zB5 & 6;
      for (let s = 0; s < sh; s++) {
        for (const buf of [b1, b2]) {
          let carry = 0;
          for (let i = 0; i < 4; i++) {
            const nc = buf[i] & 1;
            buf[i] = ((buf[i] >> 1) | (carry << 7)) & 0xff;
            carry = nc;
          }
        }
      }
      if (yy >= 32 && yy < 200) { // rows 0-3 are the status bar: aircraft pass underneath it
        const base = bmp + ((yy >> 3) * 320) + (yy & 7) + Math.floor(zB5 / 8) * 8;
        for (let i = 0; i <= width; i++) {
          const o = base + i * 8;
          if (o < bmp || o >= bmp + 0x2000) continue;
          const bg = this.work[o];
          this.work[o] = (((b1[i] ^ bg) & b2[i]) ^ bg) & 0xff;
        }
      }
      p += 2 * width;
    }
  }

  fillCell(cx: number, cy: number, loNibble: number, colorVal: number): void {
    const cell = cy * 40 + cx;
    this.work[this.screenBase + cell] = loNibble & 15;
    this.color[cell] = colorVal;
    for (let r = 0; r < 8; r++) this.work[this.bmpBase + cell * 8 + r] = 0xAA; // pair 10
  }

  bmpText(cx: number, cy: number, s: string, fgColor: number): void {
    for (let i = 0; i < s.length; i++) {
      const ch = s[i];
      const g = (GLYPH[ch] ?? GLYPH[' ']) * 8;
      const cell = cy * 40 + cx + i;
      this.work[this.screenBase + cell] = 4; // pair10 = purple status bg
      this.color[cell] = fgColor;
      for (let r = 0; r < 8; r++) {
        const bits = OPTIONS.charset[g + r];
        let v = 0;
        for (let p = 0; p < 4; p++) {
          const two = (bits >> (6 - p * 2)) & 3; // both 1x pixels under this 2px pair
          v |= (two ? 3 : 2) << (6 - p * 2);
        }
        this.work[this.bmpBase + cell * 8 + r] = v;
      }
    }
  }

  prepareFrame(): void {
    this.work.set(this.clean);
    this.color.set(this.colorClean);
    // purple status bar rows 0..3
    for (let cy = 0; cy < 4; cy++) for (let cx = 0; cx < 40; cx++) this.fillCell(cx, cy, 4, 0);
    // HUD text (clock/message/data block) is drawn by the shell as a canvas
    // overlay from statusBar() — 1x glyphs cannot be read inside the
    // multicolor bitmap (2px pairs). The purple bar rows stay as backdrop.
    // aircraft icons drawn into the bitmap (original engine behaviour);
    // sprite ptrs stay as dumped (0 = cursor, 1-7 = radar stations)
    for (let ai = 0; ai < this.aircraft.length; ai++) {
      const a = this.aircraft[ai];
      const grp = TYPE_GRP[a.type] ?? 1;
      // heading bucket (original byte3): compass hd -> b3, (b3-4)*45deg math angle
      const b3 = (((Math.round((270 - a.hd) / 45)) % 8) + 8) % 8;
      // altitude byte (original byte2, hundreds of ft): trim lifts the icon
      // and lengths the shadow trail below it ($9108 blit).
      const b2 = Math.max(0, Math.min(255, Math.round(a.alt / 100)));
      const trim = (b2 >> 3) + (b2 >> 4);
      const zB5 = Math.round(a.x / 2) * 2 - 6;
      const zB7 = Math.round(a.y) - 3 - trim;
      this.stampIcon(ICON_TABLE, (grp * 8 + b3) * 42, zB5, zB7, 7, 3);
      if (trim >= 2) {
        const rows = trim - 1;
        const pat = new Uint8Array(rows * 2);
        const phase = (((28 - 2 * rows) % 6) + 6) % 6; // sled ptr $902D-2*rows, $9011 period 6
        for (let i = 0; i < pat.length; i++) pat[i] = ICON_TRAIL[(phase + i) % 6];
        this.stampIcon(pat, 0, zB5 + 8, zB7 + 7, rows, 1);
      }
      // $9145 detail mark: pattern index is slot-1 (slot for selected)
      const thirdIdx = a.id === this.selectedId ? a.slot : a.slot - 1;
      const thirdOff = 1120 + thirdIdx * 10; // $5DFC area in ICON_AREA coords
      if (thirdOff >= 0 && thirdOff + 10 <= ICON_AREA.length) {
        this.stampIcon(ICON_AREA, thirdOff, zB5 + 4, zB7 + 8, 5, 1);
      }
    }
  }

  // Original status-bar fields (dumps): clock box + ID/ORIG/DEST/ALT
  // labels with the selected aircraft's values; labels are drawn by the
  // shell. `msg` is the radio-message strip below the bar.
  statusBar(): { clock: string; demo: boolean; id: string; orig: string; dest: string; alt: string; msg: string } {
    const t = 3600 + Math.floor(this.clockSec);
    const hh = String(((t / 3600) | 0) % 24).padStart(2, '0');
    const mm = String(((t / 60) | 0) % 60).padStart(2, '0');
    const ss = String(t % 60).padStart(2, '0');
    const sel = this.selected();
    return {
      clock: `${hh}:${mm}:${ss}`,
      demo: this.demo,
      id: sel ? sel.callsign : '',
      orig: sel ? sel.orig : '',
      dest: sel ? (sel.destIsAirport ? this.airport.code : 'EXIT') : '',
      alt: sel ? String(Math.round(sel.alt / 100) * 100) : '',
      msg: this.msgT > 0 ? this.msg : '',
    };
  }

  sprites(): SpriteReg[] {
    const off: SpriteReg = { x: 0, y: 0, on: false, mc: false, ex: false, ey: false, prio: false, col: 1, c1: 11, c2: 12 };
    const out: SpriteReg[] = [];
    // sprite 0: THE selection rectangle (original ptr 0xFD shape) — one only,
    // sitting on the selected aircraft
    const sel = this.selected();
    // Sprite 0 shape (P.PRG) is a 20x7 rect at the sprite origin:
    // screen rect = (x-24, y-51). Centre it on the drawn glyph, which
    // sits trim pixels above the ground position (altitude byte2).
    let cx = 0, cy = 0, cursorOn = false;
    if (sel) {
      const b2 = Math.max(0, Math.min(255, Math.round(sel.alt / 100)));
      const trim = (b2 >> 3) + (b2 >> 4);
      const centreX = Math.round(sel.x / 2) * 2;       // glyph centre (px)
      const centreY = Math.round(sel.y) - trim;        // glyph centre (px)
      // never let the cursor fly off the top: while the glyph is still
      // under the status bar (or off-screen) the cursor stays hidden
      cursorOn = centreY >= 34 && centreY <= 199 && centreX >= -6 && centreX <= 326;
      cx = centreX + 15; // rect centre col 9.5 -> +24-9.5 ~ +15
      cy = Math.max(51, Math.min(247, centreY + 48));  // rect centre row 3 -> +51-3 = +48
    }
    out.push(cursorOn
      ? { x: cx, y: cy, on: true, mc: false, ex: false, ey: false, prio: false, col: 1, c1: 11, c2: 12 }
      : { ...off });
    // sprites 1..7: static radar stations (dumped positions/shapes)
    const st = STATIONS[this.airport.code] ?? {};
    for (let i = 1; i < 8; i++) {
      const s = st[i];
      out.push(s
        ? { x: s.x, y: s.y, on: true, mc: !!s.mc, ex: !!s.ex, ey: !!s.ey, prio: !!s.prio, col: s.col, c1: 11, c2: 12 }
        : { ...off });
    }
    return out;
  }

  // ----- external commands (used by React windows / canvas clicks) -----
  select(a: Aircraft | null): void {
    this.selectedId = a ? a.id : null;
    if (a) { a.cmdHd = Math.round(a.hd); a.cmdAlt = Math.round(a.alt / 500) * 500; }
  }
  selectedOrNull(): Aircraft | null { return this.selected(); }
  turnSelected(deltaDeg: number): void {
    const a = this.selected(); if (!a) return;
    a.cmdHd = (((a.cmdHd ?? a.hd) + deltaDeg) % 360 + 360) % 360;
    this.ack(a);
  }
  setHeadingSelected(deg: number): void {
    const a = this.selected(); if (!a) return;
    a.cmdHd = ((deg % 360) + 360) % 360;
    this.ack(a);
  }
  altitudeSelected(deltaFt: number): void {
    const a = this.selected(); if (!a) return;
    a.cmdAlt = Math.max(0, Math.min(9500, (a.cmdAlt ?? a.alt) + deltaFt));
    this.ack(a);
  }
  setAltitudeSelected(ft: number): void {
    const a = this.selected(); if (!a) return;
    a.cmdAlt = Math.max(0, Math.min(9500, ft));
    this.ack(a);
  }
  landSelected(): void {
    // steer to an approach fix on the runway axis, then along the axis,
    // flying a stepped approach profile down
    const a = this.selected(); if (!a || !a.destIsAirport) return;
    const ap = this.airport.airport;
    const d = Math.hypot(ap.x - a.x, ap.y - a.y);
    const axis = ap.vertical ? 0 : 90;
    const toAp = (Math.atan2(ap.x - a.x, -(ap.y - a.y)) * 180 / Math.PI + 360) % 360;
    const axisDir = Math.abs(((toAp - axis + 540) % 360) - 180) < 90 ? axis : axis + 180;
    const r = axisDir * Math.PI / 180;
    const fx = ap.x - Math.sin(r) * 38, fy = ap.y + Math.cos(r) * 38; // fix before threshold
    a.cmdHd = d > 34
      ? (Math.atan2(fx - a.x, -(fy - a.y)) * 180 / Math.PI + 360) % 360
      : axisDir;
    a.cmdAlt = d < 26 ? 0 : d < 70 ? 500 : Math.max(1500, Math.round(a.alt / 500) * 500);
    this.say(`${a.callsign}: CLEARED TO LAND`, 3);
  }
  exitSelected(): void {
    const a = this.selected(); if (!a) return;
    a.cmdHd = (Math.atan2(160 - a.x, -(100 - a.y)) * 180 / Math.PI + 360) % 360;
    a.cmdAlt = Math.max(a.alt, 3000);
    a.destIsAirport = false;
    this.ack(a);
  }
  pickNearest(x: number, y: number): Aircraft | null {
    let best: Aircraft | null = null, bd = 14;
    for (const a of this.aircraft) {
      const d = Math.hypot(a.x - x, a.y - y);
      if (d < bd) { bd = d; best = a; }
    }
    return best;
  }
}
