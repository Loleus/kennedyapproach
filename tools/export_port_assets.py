#!/usr/bin/env python3
"""Export clean port assets for game/src/port/assets.ts.

Sources (real dumps):
  title   : ka_boot1/ram_01+color_01   (bank0,    screen $0400, charset $3800)
  options : ka_boot1/ram_02+color_02   (bank4000, screen $4C00, charset $6000)
  offers  : ka_boot1/ram_joboffers+color_joboffers (bank4000)
  access  : ka_boot1/ram_access+color_access (bank4000)
  eval    : ka_atlanta1/ram_09+color_09 (bank4000, bg[12,14,4,3])
  radars  : ATL ka_atlanta1/ram_02, DFW ka_offer2/ram_02, DEN ka_offer3/ram_02 (bank4000),
            DCA ka_offer4/ram_02 (bankC000)
Derives the V-menu-charset char->glyph map from verified 1x text lines on the
dump screens (2x2 headings use separate glyphs and are not learned), plus
airport landing points from yellow runway clusters in the radar bitmaps.
"""
import base64, json, os, sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
def rd(p): return open(os.path.join(ROOT, p), 'rb').read()
def b64(b): return base64.b64encode(bytes(b)).decode()

def text_screen(rampath, colorpath, bank, saddr, caddr, ctrl1, ctrl2, bg):
    ram, color = rd(rampath), rd(colorpath)
    return {'screen': ram[saddr:saddr+1024], 'charset': ram[caddr:caddr+2048],
            'color': color[:1024], 'ctrl1': ctrl1, 'ctrl2': ctrl2, 'bg': bg,
            'bank': bank, 'screenRel': saddr-bank, 'charsetRel': caddr-bank}

TITLE   = text_screen('analysis/memory/ka_boot1/ram_01.bin', 'analysis/memory/ka_boot1/color_01.bin', 0, 0x0400, 0x3800, 155, 8, [1,1,2,3])
OPTIONS = text_screen('analysis/memory/ka_boot1/ram_02.bin', 'analysis/memory/ka_boot1/color_02.bin', 0x4000, 0x4C00, 0x6000, 155, 200, [12,1,2,3])
OFFERS  = text_screen('analysis/memory/ka_boot1/ram_joboffers.bin', 'analysis/memory/ka_boot1/color_joboffers.bin', 0x4000, 0x4C00, 0x6000, 155, 200, [12,1,2,3])
ACCESS  = text_screen('analysis/memory/ka_boot1/ram_access.bin', 'analysis/memory/ka_boot1/color_access.bin', 0x4000, 0x4C00, 0x6000, 155, 200, [12,1,2,3])
EVAL    = text_screen('analysis/memory/ka_atlanta1/ram_09.bin', 'analysis/memory/ka_atlanta1/color_09.bin', 0x4000, 0x4C00, 0x6000, 155, 200, [12,14,4,3])

GLYPH = {' ': 0x20}
def learn(scr, row, col0, s, label=''):
    for i, ch in enumerate(s):
        if ch == ' ': continue
        g = scr[row*40 + col0 + i]
        if ch in GLYPH and GLYPH[ch] != g:
            print(f'  !! glyph conflict {ch!r}: {GLYPH[ch]:02X} vs {g:02X} @{label}')
        GLYPH[ch] = g

# OPTIONS (1x lines; heading rows 8-9 are 2x2 glyphs, not learned)
learn(OPTIONS['screen'], 11, 10, "1-5  SKILL LEVEL (1)", 'opt-skill')
learn(OPTIONS['screen'], 13, 11, "R    REPLAY FROM DISK", 'opt-replay')
learn(OPTIONS['screen'], 15, 11, "D    DEMO", 'opt-demo')
learn(OPTIONS['screen'], 17, 12, "BROKEN BY EAGLE SOFT!", 'opt-broken')
OPT_DIGIT = (11, 28)

# OFFERS
learn(OFFERS['screen'], 8, 17, "GS 8", 'off-gs')
learn(OFFERS['screen'], 11, 16, "$18000", 'off-sal')
learn(OFFERS['screen'], 16, 4, "1) ATLANTA", 'off-r1'); learn(OFFERS['screen'], 16, 24, "-", 'off-r1d'); learn(OFFERS['screen'], 16, 26, "GRAVEYARD", 'off-r1s')
learn(OFFERS['screen'], 17, 4, "2) DALLAS-FT.WORTH", 'off-r2'); learn(OFFERS['screen'], 17, 24, "-", 'off-r2d'); learn(OFFERS['screen'], 17, 26, "GRAVEYARD", 'off-r2s')
learn(OFFERS['screen'], 18, 4, "3) DENVER", 'off-r3'); learn(OFFERS['screen'], 18, 24, "-", 'off-r3d'); learn(OFFERS['screen'], 18, 26, "TRAINEE", 'off-r3s')
learn(OFFERS['screen'], 19, 4, "4) WASHINGTON,D.C.", 'off-r4'); learn(OFFERS['screen'], 19, 24, "-", 'off-r4d'); learn(OFFERS['screen'], 19, 26, "TRAINEE", 'off-r4s')
learn(OFFERS['screen'], 21, 13, "YOUR CHOICE ?", 'off-choice')
GLYPH['>'] = OFFERS['screen'][16*40+1]
GLYPH['<'] = OFFERS['screen'][16*40+36]

# ACCESS
learn(ACCESS['screen'], 11, 5, "ENTER COMPUTER ACCESS CODE 13", 'acc')
GLYPH['?'] = ACCESS['screen'][13*40+18]
GLYPH['_'] = ACCESS['screen'][13*40+20]
ACC_NUM = (11, 32); ACC_IN = (13, 20)

# EVAL
learn(EVAL['screen'], 7, 10, "4  CRASH(ES)", 'ev-crash')
learn(EVAL['screen'], 8, 10, "4  MINUTE(S) CONFLICT", 'ev-conf')
learn(EVAL['screen'], 9, 10, "20 MINUTES(S) FLIGHT DELAYS", 'ev-delay')
learn(EVAL['screen'], 12, 11, "YOU'VE BEEN FIRED !", 'ev-verdict')
learn(EVAL['screen'], 14, 1, "FINAL RANK: GS ", 'ev-rank1')
learn(EVAL['screen'], 14, 20, "CAREER TOTAL: $", 'ev-rank2')
learn(EVAL['screen'], 18, 11, "1) NEW GAME", 'ev-r1')
learn(EVAL['screen'], 19, 11, "2) INSTANT REPLAY", 'ev-r2')
learn(EVAL['screen'], 20, 11, "3) SAVE REPLAY", 'ev-r3')
GLYPH['>'] = EVAL['screen'][18*40+6]
GLYPH['<'] = EVAL['screen'][18*40+35]
EVAL_RANK_DIGIT = (14, 16); EVAL_SALARY = (14, 33)

GLYPH.update({'6': 0x36, '7': 0x37, '9': 0x39})  # verified visually against dump charset
print('GLYPH:', {k: f'{v:02X}' for k, v in sorted(GLYPH.items())})
missing = [c for c in "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789.,:!?$()-'<> " if c not in GLYPH]
print('missing:', missing)

# ---------- radars: airport point from yellow (color 7) runway cluster ----------
def airport_point(ram, color, bank):
    scr = ram[bank+3072:bank+3072+1024]
    bmp = ram[bank+8192:bank+8192+8192]
    col = [[0]*320 for _ in range(200)]
    for ci in range(1000):
        s = scr[ci]; cx, cy = ci % 40, ci // 40
        for by in range(8):
            bits = bmp[ci*8+by]
            for bx in range(0, 8, 2):
                pair = (bits >> (6-bx)) & 3
                c = 6 if pair == 0 else (s >> 4) if pair == 1 else (s & 15) if pair == 2 else (color[ci] & 15)
                col[cy*8+by][cx*8+bx] = c; col[cy*8+by][cx*8+bx+1] = c
    seen = [[False]*320 for _ in range(200)]; best = []
    for y in range(200):
        for x in range(320):
            if col[y][x] == 7 and not seen[y][x]:
                stack, pts = [(x, y)], []; seen[y][x] = True
                while stack:
                    px_, py_ = stack.pop(); pts.append((px_, py_))
                    for dx in (-1, 0, 1):
                        for dy in (-1, 0, 1):
                            nx, ny = px_+dx, py_+dy
                            if 0 <= nx < 320 and 0 <= ny < 200 and not seen[ny][nx] and col[ny][nx] == 7:
                                seen[ny][nx] = True; stack.append((nx, ny))
                if len(pts) > len(best): best = pts
    xs = [p[0] for p in best]; ys = [p[1] for p in best]
    vert = (max(ys)-min(ys)) > (max(xs)-min(xs))
    return {'x': sum(xs)//len(xs), 'y': sum(ys)//len(ys), 'vertical': vert}

RADARS = []
for name, code, rampath, colorpath, bank in [
    ('Atlanta', 'ATL', 'analysis/memory/ka_atlanta1/ram_02.bin', 'analysis/memory/ka_atlanta1/color_02.bin', 0x4000),
    ('Dallas-Ft.Worth', 'FTW', 'analysis/memory/ka_offer2/ram_02.bin', 'analysis/memory/ka_offer2/color_02.bin', 0x4000),
    ('Denver', 'DEN', 'analysis/memory/ka_offer3/ram_02.bin', 'analysis/memory/ka_offer3/color_02.bin', 0x4000),
    ('Washington,D.C.', 'DCA', 'analysis/memory/ka_offer4/ram_02.bin', 'analysis/memory/ka_offer4/color_02.bin', 0xC000),
]:
    ram, color = rd(rampath), rd(colorpath)
    ap = airport_point(ram, color, bank)
    print(name, 'airport:', ap)
    # NOTE: dump mem/color bitmaps are NOT exported for RADARS any more.
    # Radar boards are regenerated from the original PRG data
    # (tools/gen_board_data.py -> game/src/port/board_data.json, expanded
    # in sim.ts).  Only bank/regs/airport-point metadata comes from here.
    RADARS.append({'name': name, 'code': code, 'bank': bank, 'ctrl1': 59, 'ctrl2': 24, 'bg': [6,14,4,3],
                   'screenRel': 3072, 'charsetRel': 8192, 'airport': ap})

# ---------- emit TS ----------
# --- title bitmap (huge plane): ka_hunt3 dump 99, displayed during G load ---
_ram99 = rd('analysis/memory/ka_hunt3/ram_99.bin')
_col99 = rd('analysis/memory/ka_hunt3/color_99.bin')
_vprg = rd('org_prg/V.PRG')[2:]
assert _ram99[0x6000:0x8000] == _vprg, 'V.PRG body != ram99 $6000 bitmap'
TITLE_PIC = {'bank': 0x4000, 'mem': _ram99[0x4000:0x8000], 'color': _col99[:1000],
             'ctrl1': 59, 'ctrl2': 24, 'bg': [0, 1, 2, 3], 'screenRel': 0x0C00, 'charsetRel': 0x2000}
print('TITLE_PIC ok: bitmap == V.PRG body')

def ts_screen(ts):
    return ("{screen:b64('%s'),charset:b64('%s'),color:b64('%s'),ctrl1:%d,ctrl2:%d,bg:[%s],bank:%d,screenRel:%d,charsetRel:%d}"
            % (b64(ts['screen']), b64(ts['charset']), b64(ts['color']), ts['ctrl1'], ts['ctrl2'],
               ','.join(map(str, ts['bg'])), ts['bank'], ts['screenRel'], ts['charsetRel']))

out = []
out.append("// GENERATED by tools/export_port_assets.py - do not edit by hand.")
out.append("export interface TextScreen { screen: Uint8Array; charset: Uint8Array; color: Uint8Array; ctrl1: number; ctrl2: number; bg: number[]; bank: number; screenRel: number; charsetRel: number; }")
out.append("export interface RadarAirport { name: string; code: string; bank: number; ctrl1: number; ctrl2: number; bg: number[]; screenRel: number; charsetRel: number; airport: { x: number; y: number; vertical: boolean }; }")
out.append("const b64 = (s: string) => Uint8Array.from(atob(s), (c) => c.charCodeAt(0));")
for var, ts in [('TITLE', TITLE), ('OPTIONS', OPTIONS), ('OFFERS', OFFERS), ('ACCESS', ACCESS), ('EVAL', EVAL)]:
    out.append(f"export const {var}: TextScreen = {ts_screen(ts)};")
out.append("export const RADARS: RadarAirport[] = [")
for r in RADARS:
    out.append("{name:'%s',code:'%s',bank:%d,ctrl1:%d,ctrl2:%d,bg:[%s],screenRel:%d,charsetRel:%d,airport:{x:%d,y:%d,vertical:%s}},"
               % (r['name'], r['code'], r['bank'], r['ctrl1'], r['ctrl2'],
                  ','.join(map(str, r['bg'])), r['screenRel'], r['charsetRel'],
                  r['airport']['x'], r['airport']['y'], 'true' if r['airport']['vertical'] else 'false'))
out.append("];")
out.append("export interface BitmapScreen { mem: Uint8Array; color: Uint8Array; ctrl1: number; ctrl2: number; bg: number[]; bank: number; screenRel: number; charsetRel: number; }")
_tp = TITLE_PIC
out.append("export const TITLE_PIC: BitmapScreen = "
           "{mem:b64('%s'),color:b64('%s'),ctrl1:%d,ctrl2:%d,bg:[%s],bank:%d,screenRel:%d,charsetRel:%d};"
           % (b64(_tp['mem']), b64(_tp['color']), _tp['ctrl1'], _tp['ctrl2'],
              ','.join(map(str, _tp['bg'])), _tp['bank'], _tp['screenRel'], _tp['charsetRel']))
out.append(f"export const GLYPH: Record<string, number> = {json.dumps(GLYPH)};")
out.append(f"export const OPT_DIGIT = [{OPT_DIGIT[0]},{OPT_DIGIT[1]}] as const;")
out.append(f"export const ACC_NUM = [{ACC_NUM[0]},{ACC_NUM[1]}] as const;")
out.append(f"export const ACC_INPUT = [{ACC_IN[0]},{ACC_IN[1]}] as const;")
out.append("export const OFFERS_GS_DIGIT = [8,20] as const;")
out.append("export const OFFERS_SALARY = [11,16] as const;")
out.append("export const OFFERS_ITEM_COL = 4;")
out.append("export const OFFERS_DASH_COL = 24;")
out.append("export const OFFERS_SHIFT_COL = 26;")
out.append("export const OFFERS_ROWS = [16,17,18,19] as const;")
out.append("export const EVAL_CRASH = [7,10] as const;")
out.append("export const EVAL_CONFLICT = [8,10] as const;")
out.append("export const EVAL_DELAY = [9,10] as const;")
out.append("export const EVAL_VERDICT = [12,11] as const;")
out.append(f"export const EVAL_RANK_DIGIT = [{EVAL_RANK_DIGIT[0]},{EVAL_RANK_DIGIT[1]}] as const;")
out.append(f"export const EVAL_SALARY = [{EVAL_SALARY[0]},{EVAL_SALARY[1]}] as const;")
out.append("export const EVAL_OPT_ROWS = [18,19,20] as const;")
out.append("export const EVAL_ARROW_L = [5,6] as const;")
out.append("export const EVAL_ARROW_R = [35,36] as const;")
open(os.path.join(ROOT, 'game/src/port/assets.ts'), 'w').write('\n'.join(out) + '\n')
print('wrote game/src/port/assets.ts')
