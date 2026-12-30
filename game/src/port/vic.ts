// VIC-II renderer: TypeScript port of tools/render_live_frame.py semantics
// (validated pixel-perfect against VirtualC64 screenshots).

export const C64_PALETTE: [number, number, number][] = [
  [0, 0, 0],        // 0 black
  [255, 255, 255],  // 1 white
  [128, 51, 54],    // 2 red
  [116, 205, 200],  // 3 cyan
  [141, 59, 151],   // 4 purple
  [85, 172, 77],    // 5 green
  [46, 43, 155],    // 6 blue
  [236, 240, 112],  // 7 yellow
  [141, 79, 40],    // 8 orange
  [84, 56, 0],      // 9 brown
  [195, 107, 111],  // 10 lt red
  [73, 73, 73],     // 11 dk grey
  [123, 123, 123],  // 12 md grey
  [168, 254, 158],  // 13 lt green
  [111, 108, 235],  // 14 lt blue
  [177, 177, 177],  // 15 lt grey
];

export interface VicRegs {
  ctrl1: number; // $D011
  ctrl2: number; // $D016
  bg: number[];  // $D021-$D024 (0-15)
  bankBase: number;
  screenRel: number;
  charsetRel: number;
}

export interface SpriteReg {
  x: number; // VIC X incl. bit8 (pixel x = x - 24)
  y: number; // VIC Y (pixel y = y - 51)
  on: boolean;
  mc: boolean;
  ex: boolean;
  ey: boolean;
  prio: boolean; // sprite behind background when set
  col: number;
  c1: number;    // multicolor pair 01 ($D025)
  c2: number;    // multicolor pair 10 ($D026)
}

export const W = 320, H = 200;

function colorOf(key: number, s: number, cellcol: number, bg: number[]): number {
  if (key === 0x00 || key === 0x04 || key === 0x02 || key === 0x06 ||
      key === 0x08 || key === 0x0A || key === 0x0C) return bg[0];
  if (key === 0x01 || key === 0x05 || key === 0x03 || key === 0x07 ||
      key === 0x09 || key === 0x0B) return cellcol & 15;
  if (key === 0x0D) return bg[1];
  if (key === 0x0E) return bg[2];
  if (key === 0x0F) return cellcol & 7;
  if (key === 0x10 || key === 0x12 || key === 0x14 || key === 0x16) return s & 15;
  if (key === 0x11 || key === 0x13 || key === 0x15 || key === 0x17) return (s >> 4) & 15;
  if (key === 0x18 || key === 0x1C) return bg[0];
  if (key === 0x19 || key === 0x1D) return (s >> 4) & 15;
  if (key === 0x1A || key === 0x1E) return s & 15;
  if (key === 0x1B || key === 0x1F) return cellcol & 15;
  if (key === 0x20 || key === 0x22 || key === 0x24 || key === 0x26) return bg[(s >> 6) & 3];
  if (key === 0x21 || key === 0x23 || key === 0x25 || key === 0x27) return cellcol & 15;
  return 0; // invalid modes
}

const fgmask = new Uint8Array(W * H);

/** Render 320x200 frame into RGBA out (W*H*4). mem is 64K RAM image. */
export function renderFrame(
  mem: Uint8Array, color: Uint8Array, regs: VicRegs,
  sprites: SpriteReg[], out: Uint8ClampedArray,
): void {
  const bb = regs.bankBase;
  const screenBase = bb + regs.screenRel;
  const charsetBase = bb + regs.charsetRel;
  const bg = [regs.bg[0] & 15, regs.bg[1] & 15, regs.bg[2] & 15, regs.bg[3] & 15];
  const ctrl1 = regs.ctrl1, ctrl2 = regs.ctrl2;
  const ecm = ctrl1 & 0x40;
  const bmm = ctrl1 & 0x20;
  const mcm = ctrl2 & 0x10;
  const mode6 = (ctrl1 & 0x60) | (ctrl2 & 0x10);

  const bgc = C64_PALETTE[bg[0] & 15];
  for (let i = 0; i < W * H; i++) {
    out[i * 4] = bgc[0]; out[i * 4 + 1] = bgc[1]; out[i * 4 + 2] = bgc[2]; out[i * 4 + 3] = 255;
    fgmask[i] = 0;
  }

  for (let ci = 0; ci < 1000; ci++) {
    const cx = ci % 40, cy = (ci / 40) | 0;
    const s = mem[screenBase + ci];
    const cellcol = color[ci];
    const mcbit = cellcol & 0x08;
    const multicolor = (mode6 & 0x10) !== 0 && ((mode6 & 0x20) !== 0 || mcbit !== 0);
    const genMc = mcm !== 0 && (bmm !== 0 || mcbit !== 0);
    let glyphBase: number;
    if (bmm) glyphBase = charsetBase + ci * 8;
    else glyphBase = charsetBase + ((ecm ? (s & 0x3F) : s) * 8);
    for (let by = 0; by < 8; by++) {
      const bits = mem[glyphBase + by];
      const y = cy * 8 + by;
      for (let bx = 0; bx < 8; bx++) {
        let colorbits: number;
        if (genMc) colorbits = (bits >> (6 - (bx & 6))) & 3;
        else {
          const bit = (bits >> (7 - bx)) & 1;
          colorbits = bit << (multicolor ? 1 : 0);
        }
        const key = ((mode6 | mcbit) >> 1) | colorbits;
        const cidx = colorOf(key, s, cellcol, bg) & 15;
        const fg = multicolor ? (colorbits & 2) !== 0 : colorbits !== 0;
        const o = y * W + cx * 8 + bx;
        const c = C64_PALETTE[cidx];
        out[o * 4] = c[0]; out[o * 4 + 1] = c[1]; out[o * 4 + 2] = c[2]; out[o * 4 + 3] = 255;
        fgmask[o] = fg ? 1 : 0;
      }
    }
  }

  const ptrs = screenBase + 0x3F8;
  for (let si = 0; si < 8; si++) {
    const sp = sprites[si];
    if (!sp || !sp.on) continue;
    const dataBase = bb + mem[ptrs + si] * 64;
    const ex = sp.ex ? 2 : 1;
    const ey = sp.ey ? 2 : 1;
    for (let row = 0; row < 21; row++) {
      const yy = sp.y - 51 + row * ey;
      if (yy < 0 || yy >= H) continue;
      for (let col = 0; col < 24; col++) {
        const xx = sp.x + col * ex - 24;
        if (xx < 0 || xx >= W) continue;
        const byte = mem[dataBase + row * 3 + (col >> 3)];
        let cidx: number;
        if (sp.mc) {
          const pair = (byte >> (6 - (col & 6))) & 3;
          if (pair === 0) continue;
          cidx = pair === 1 ? sp.c1 : pair === 2 ? sp.c2 : sp.col;
        } else {
          if (!(byte & (0x80 >> (col & 7)))) continue;
          cidx = sp.col;
        }
        const o = yy * W + xx;
        if (sp.prio && fgmask[o]) continue;
        const c = C64_PALETTE[cidx & 15];
        out[o * 4] = c[0]; out[o * 4 + 1] = c[1]; out[o * 4 + 2] = c[2]; out[o * 4 + 3] = 255;
      }
    }
  }
}
