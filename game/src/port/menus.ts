// Fullscreen C64 text-menu screens, built from the original
// screen dumps in assets.ts (TITLE / OPTIONS / OFFERS / EVAL —
// Y.PRG menu screen $4C00 + V.PRG menu charset + Z color RAM,
// rendered pixel-perfect against VC64 per FINDINGS.md).
//
// Dynamic fields are patched into the screen codes exactly where
// 6.PRG BASIC prints them (line refs below), using the menu
// charset GLYPH mapping.  One fullscreen raster screen at a
// time, keyboard driven, like the original — and like the C64
// menu games of the era.  (An earlier port iteration used
// OS-style draggable HTML windows; that was never part of the
// game, was never agreed, and has been removed entirely.)
//
// Flow (6.PRG):
//   TITLE --any key--> OPTIONS --1-5/ENTER--> OFFERS --select-->
//   radar --shift end--> EVALUATION --1/2/3/4--> offers/replay/
//   save/replay-back-to-options.  OPTIONS: D=demo (l250), R=replay
//   from disk (l200), idle timeout -> demo (l111 A=1500).
//   The ACCESS CODE gate (l20000) is copy protection of the
//   original — the cracked Eagle Soft build's own menu skips it
//   in the port flow (no code typing, as before).

import {
  TITLE, OPTIONS, OFFERS, EVAL, GLYPH,
  OPT_DIGIT, OFFERS_GS_DIGIT, OFFERS_SALARY, OFFERS_ITEM_COL,
  OFFERS_DASH_COL, OFFERS_SHIFT_COL, OFFERS_ROWS,
  type TextScreen,
} from './assets';
import type { VicRegs } from './vic';

export interface ScreenFrame { mem: Uint8Array; color: Uint8Array; regs: VicRegs }

export function buildTextFrame(s: TextScreen): ScreenFrame {
  const mem = new Uint8Array(65536);
  mem.set(s.screen, s.bank + s.screenRel);
  mem.set(s.charset, s.bank + s.charsetRel);
  return {
    mem,
    color: Uint8Array.from(s.color),
    regs: {
      ctrl1: s.ctrl1, ctrl2: s.ctrl2, bg: s.bg,
      bankBase: s.bank, screenRel: s.screenRel, charsetRel: s.charsetRel,
    },
  };
}

class Painter {
  private base: number;
  private colorSnap: Uint8Array;
  private memSnap: Uint8Array;
  constructor(private f: ScreenFrame) {
    this.base = f.regs.bankBase + f.regs.screenRel;
    // snapshot before any clearing: donor template rows (big
    // OPTIONS glyphs, text colors) are read from the pristine dump
    this.colorSnap = Uint8Array.from(f.color);
    this.memSnap = Uint8Array.from(f.mem);
  }
  private idx(row: number, col: number): number { return this.base + row * 40 + col; }
  put(row: number, col: number, text: string): void {
    for (let i = 0; i < text.length; i++) {
      const ch = text[i].toUpperCase();
      this.f.mem[this.idx(row, col + i)] = GLYPH[ch] ?? 32;
    }
  }
  // write text with one uniform color sampled from the template
  putColored(row: number, col: number, text: string, donorRow: number, sampleCol: number): void {
    const c = this.colorSnap[donorRow * 40 + sampleCol];
    this.put(row, col, text);
    for (let i = 0; i < text.length; i++) this.f.color[row * 40 + col + i] = c;
  }
  clearRange(row: number, c0: number, c1: number): void {
    for (let c = c0; c <= c1; c++) this.f.mem[this.idx(row, c)] = 32;
  }
  clearRow(row: number): void { this.clearRange(row, 0, 39); }
  copyRowColors(donor: number, row: number): void {
    for (let c = 0; c < 40; c++) this.f.color[row * 40 + c] = this.colorSnap[donor * 40 + c];
  }
  copyRowAll(donor: number, row: number): void {
    for (let c = 0; c < 40; c++) {
      this.f.mem[this.idx(row, c)] = this.memSnap[this.idx(donor, c)];
      this.f.color[row * 40 + c] = this.colorSnap[donor * 40 + c];
    }
  }
}

// ---- career data (6.PRG l31/l34/l500-515) ----
export const SKILL_NAMES = ['TRAINEE', 'GRAVEYARD', 'AFTERNOON', 'MORNING', 'PRIME TIME'];
export const AIRPORT_NAMES = ['ATLANTA', 'DALLAS-FT.WORTH', 'DENVER', 'WASHINGTON,D.C.', 'NEW YORK'];

// Offers for career rank RK (l508-510): M1=1 (RK>5: (RK-5)*2+1),
// M2=5 (RK<3: RK*2); skill at airport I (1-based) S1=RK-INT((I+1)/2)+1.
export function offerRange(rk: number): { m1: number; m2: number } {
  return { m1: rk > 5 ? (rk - 5) * 2 + 1 : 1, m2: rk < 3 ? rk * 2 : 5 };
}
export function offerSkill(rk: number, ap1: number): number | null {
  const { m1, m2 } = offerRange(rk);
  if (ap1 < m1 || ap1 > m2) return null;
  return rk - Math.floor((ap1 + 1) / 2) + 1;
}
export const gsOfRk = (rk: number) => rk + 6;               // l503/l607
export const salaryYearOfRk = (rk: number) => (rk + 1) * 6000; // l500 SL
export const salaryMoOfRk = (rk: number) => salaryYearOfRk(rk) / 12;

// ---- TITLE ----
export function buildTitleFrame(): ScreenFrame { return buildTextFrame(TITLE); }

// ---- OPTIONS (l100-160): "1-5 SKILL LEVEL (n)" digit at [11,28] ----
export function buildOptionsFrame(skillDigit: number): ScreenFrame {
  const f = buildTextFrame(OPTIONS);
  const p = new Painter(f);
  p.put(OPT_DIGIT[0], OPT_DIGIT[1], String(skillDigit));
  return f;
}

// ---- OFFERS (l500-549) ----
export interface OfferItem { ap1: number; name: string; skill1: number; row: number }
export function buildOffersFrame(rk: number, selectedAp1: number): { frame: ScreenFrame; offers: OfferItem[] } {
  const f = buildTextFrame(OFFERS);
  const p = new Painter(f);
  const { m1, m2 } = offerRange(rk);
  // GS rating digit(s) (l503) and salary (l504)
  p.clearRange(OFFERS_GS_DIGIT[0], OFFERS_GS_DIGIT[1], OFFERS_GS_DIGIT[1] + 2);
  p.put(OFFERS_GS_DIGIT[0], OFFERS_GS_DIGIT[1], String(gsOfRk(rk)));
  p.clearRange(OFFERS_SALARY[0], OFFERS_SALARY[1], OFFERS_SALARY[1] + 8);
  p.put(OFFERS_SALARY[0], OFFERS_SALARY[1], '$' + salaryYearOfRk(rk));
  const offers: OfferItem[] = [];
  for (let k = 0; k < OFFERS_ROWS.length; k++) p.clearRow(OFFERS_ROWS[k]);
  for (let ap1 = m1; ap1 <= m2; ap1++) {
    const row = OFFERS_ROWS[ap1 - m1] ?? OFFERS_ROWS[OFFERS_ROWS.length - 1];
    const sk = offerSkill(rk, ap1) ?? 1;
    p.put(row, OFFERS_ITEM_COL, `${ap1}) ${AIRPORT_NAMES[ap1 - 1]}`);
    p.put(row, OFFERS_DASH_COL, '-');
    p.put(row, OFFERS_SHIFT_COL, SKILL_NAMES[sk - 1]);
    offers.push({ ap1, name: AIRPORT_NAMES[ap1 - 1], skill1: sk, row });
  }
  // selection arrows (l540: "->" at col 0, "<-" at col 37)
  const sel = offers.find(o => o.ap1 === selectedAp1) ?? offers[0];
  if (sel) {
    p.put(sel.row, 0, '->');
    p.put(sel.row, 37, '<-');
  }
  return { frame: f, offers };
}

// ---- EVALUATION (l982-999 error list, l600-622 verdict/pay, l700-751 options) ----
export interface EvalScreenData {
  crashes: number;        // CR (l992 "CRASH(ES)")
  badExits: number;       // EX (l993 "BAD EXIT(S)")
  emergExits: number;     // EE (l994 "EXIT(S) WITH EMERGENCY")
  conflictMinInt: number; // CF (l995 "MINUTE(S) CONFLICT")
  delayMinInt: number;    // FP (l996 "MINUTES(S) FLIGHT DELAYS")
  completions: number;    // CP (l997 "FLIGHT COMPLETIONS")
  emergLandings: number;  // EL (l998 "EMERGENCY LANDINGS")
  fired: boolean;
  promotedToRk: number | null; // l615 promotion (new RK) or null
  rk: number;             // RK at shift start (FINAL RANK / salary SL)
  salaryMo: number;       // SL/12 (l621, success path only)
  bonus: number;          // B (l620/l621, success path only)
  careerTotal: number;    // MN after this shift (l607/l622)
  continueCareer: boolean; // AA: not fired -> "1) CONTINUE CAREER" + RESTART item (l705-720)
  selected: number;       // ZV 1-based eval option index
}

type DynLine =
  | { kind: 'blank' }
  | { kind: 'text'; text: string; col: number; donor: number; extra?: { col: number; text: string } }
  | { kind: 'num'; n: number; label: string }
  | { kind: 'big'; donor: number }
  | { kind: 'item'; idx: number; text: string };

export function buildEvalFrame(d: EvalScreenData): { frame: ScreenFrame; itemRows: number[] } {
  const f = buildTextFrame(EVAL);
  const p = new Painter(f);
  const num = (n: number, label: string): DynLine => ({ kind: 'num', n, label });
  const lines: DynLine[] = [];
  const allZero = d.crashes + d.badExits + d.emergExits + d.conflictMinInt + d.delayMinInt === 0;
  if (allZero) {
    lines.push({ kind: 'blank' });
    lines.push({ kind: 'text', text: 'CONGRATULATIONS, NO ERRORS !', col: 7, donor: 12 }); // l988
  } else {
    if (d.crashes) lines.push(num(d.crashes, 'CRASH(ES)'));
    if (d.badExits) lines.push(num(d.badExits, 'BAD EXIT(S)'));
    if (d.emergExits) lines.push(num(d.emergExits, 'EXIT(S) WITH EMERGENCY'));
    if (d.conflictMinInt) lines.push(num(d.conflictMinInt, 'MINUTE(S) CONFLICT'));
    if (d.delayMinInt) lines.push(num(d.delayMinInt, 'MINUTES(S) FLIGHT DELAYS'));
  }
  lines.push({ kind: 'blank' }); // l997
  if (d.completions) lines.push(num(d.completions, 'FLIGHT COMPLETIONS'));
  if (d.emergLandings) lines.push(num(d.emergLandings, 'EMERGENCY LANDINGS'));
  lines.push({ kind: 'blank' }); // l999
  if (d.fired) {
    lines.push({ kind: 'text', text: "YOU'VE BEEN FIRED !", col: 11, donor: 12 }); // l605
    lines.push({ kind: 'blank' });
    lines.push({
      kind: 'text', text: ` FINAL RANK: GS${gsOfRk(d.rk)}`, col: 0, donor: 14,
      extra: { col: 20, text: `CAREER TOTAL: $${d.careerTotal}` }, // l607 TAB(20)
    });
  } else {
    if (d.promotedToRk !== null) {
      lines.push({ kind: 'text', text: `YOU'VE BEEN PROMOTED TO GS${gsOfRk(d.promotedToRk)}!`, col: 6, donor: 12 }); // l615
      lines.push({ kind: 'blank' });
    }
    lines.push({
      kind: 'text', text: `SALARY: $${d.salaryMo}`, col: 7, donor: 7,
      extra: { col: 23, text: `BONUS: $${d.bonus}` }, // l621 TAB(7)/TAB(21)+"  "
    });
    lines.push({ kind: 'blank' });
    lines.push({ kind: 'text', text: `CAREER TOTAL: $${d.careerTotal}`, col: 11, donor: 7 }); // l622
  }
  lines.push({ kind: 'blank' }); // l700
  lines.push({ kind: 'big', donor: 16 }); // OPTIONS big glyphs (template rows 16-17)
  lines.push({ kind: 'big', donor: 17 });
  const items: DynLine[] = [
    { kind: 'item', idx: 1, text: d.continueCareer ? '1) CONTINUE CAREER' : '1) NEW GAME' },
    { kind: 'item', idx: 2, text: '2) INSTANT REPLAY' },
    { kind: 'item', idx: 3, text: '3) SAVE REPLAY' },
  ];
  if (d.continueCareer) items.push({ kind: 'item', idx: 4, text: '4) RESTART ENTIRE GAME' });
  lines.push(...items);

  // place from row 7; if the block is tall, shift up like the
  // BASIC screen scroll would (last line lands on row 24)
  const total = lines.length;
  let startRow = 7;
  if (startRow + total - 1 > 24) startRow = Math.max(5, 25 - total);
  // clear the template body first so no stale dump text survives
  for (let r = startRow; r <= 24; r++) p.clearRow(r);
  const itemRows: number[] = [];
  lines.forEach((ln, i) => {
    const row = startRow + i;
    if (ln.kind === 'blank') return;
    if (ln.kind === 'big') { p.copyRowAll(ln.donor, row); return; }
    const donor = ln.kind === 'num' ? 7 : ln.kind === 'item' ? 18 : ln.donor;
    p.copyRowColors(donor, row);
    if (ln.kind === 'num') {
      p.putColored(row, 10, String(ln.n), 7, 10);
      p.putColored(row, 13, ln.label, 7, 13);
    } else if (ln.kind === 'item') {
      p.putColored(row, 11, ln.text, 18, 11);
      itemRows[ln.idx - 1] = row;
    } else {
      p.putColored(row, ln.col, ln.text, donor, ln.col);
      if (ln.extra) p.putColored(row, ln.extra.col, ln.extra.text, donor, ln.extra.col);
    }
  });
  // selection arrows (l740: "->" col 5, "<-" col 35)
  const selRow = itemRows[d.selected - 1];
  if (selRow !== undefined) {
    p.put(selRow, 5, '->');
    p.put(selRow, 35, '<-');
  }
  return { frame: f, itemRows };
}
