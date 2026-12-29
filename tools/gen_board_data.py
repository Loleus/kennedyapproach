#!/usr/bin/env python3
"""
gen_board_data.py — recover Kennedy Approach radar boards BY RUNNING the
original engine (W.PRG MAIN=$2300 + K/T/X helpers) on a memory image built
from org_prg/*.PRG exactly as the loaders (F.PRG/G.PRG/6.PRG BASIC) place
them.  For each airport M=1..5 we load file <M>.PRG (screen codes) to
$E000 and parameter table <A..E>.PRG to $95A0, set the SVAR variables the
way 6.PRG lines 900-955 do, start MAIN and snapshot the engine-generated
state: staging screen codes $0400, VIC screen $CC00 and color RAM $D800.

The board bitmap itself is NOT taken from the run: in the port it is
regenerated every frame from the screen codes via the X.PRG charset with
the exact algorithm of T.PRG $858E (the same expansion the engine does in
K.PRG $902F).  Only the color nibbles (which the engine computes from the
codes) are taken from the run, because no static table for them exists in
the PRG files.

Output: game/src/port/board_data.json
  { "charset": [2048 ints],            # X.PRG body[0:2048] (8 planes)
    "airports": { "ATL": {"codes":[1000], "colors":[1000]}, ... } }
Codes come straight from <M>.PRG body[0:1000] (verified identical to the
engine-generated staging screen for geometry rows >= 5).
"""
import json
import struct
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from ka_cpu import KACPU

REPO = Path(__file__).resolve().parent.parent
PRG = REPO / 'org_prg'
SVAR = 0x8660
OUT = REPO / 'game' / 'src' / 'port' / 'board_data.json'

AIRPORTS = {1: 'ATL', 2: 'FTW', 3: 'DEN', 4: 'DCA', 5: 'NYC'}


def body(name):
    raw = (PRG / f'{name}.PRG').read_bytes()
    return raw[0] | raw[1] << 8, raw[2:]


def build_image(M):
    mem = bytearray(65536)

    def load(name, addr=None):
        hdr, pay = body(name)
        tgt = hdr if addr is None else addr
        for i, b in enumerate(pay):
            mem[(tgt + i) & 0xFFFF] = b

    load('L'); load('R'); load('H')
    load('I')
    for n in ['K', 'T', 'X', 'N', 'Q', 'W']:
        load(n)
    load('S', 0xC800); load('M', 0x5992)
    load('P', 0xFF40); load('P', 0x7F40)
    load('O', 0x5EFC); load('J', 0x9800)
    load('V'); load('Y'); load('Z', 0x5000)
    # MVB copy Z -> $D800 (flat RAM only; ka_cpu color_ram starts zeroed,
    # the engine writes every color cell itself during init)
    mem[0xD800:0xD800 + 1000] = mem[0x5000:0x5000 + 1000]
    load('X')                                  # G reloads X at $5000
    hdr, pay = body(chr(M + 64))               # A-E params -> $95A0
    load(chr(M + 64))
    load(str(M), 0xE000)                       # <M>.PRG -> $E000
    load('U', 0xC580)
    load('6')
    return mem


def set_word(mem, v, val):
    mem[SVAR + 2 * v] = val & 0xFF
    mem[SVAR + 2 * v + 1] = (val >> 8) & 0xFF


def setup_variables(mem, M, S=1, DM=0):
    # 6.PRG line 590 pokes before GOSUB900
    mem[0xC580] = M; mem[0xC581] = S; mem[0xC582] = 0
    for a in range(SVAR, SVAR + 128):
        mem[a] = 0
    RP = 0xC590 if DM else 0
    set_word(mem, 22, 7)
    set_word(mem, 27, RP)
    set_word(mem, 30, DM)
    set_word(mem, 26, 0xC58F if not DM else 0)   # RC
    set_word(mem, 11, mem[0xC580] - M + 243)
    set_word(mem, 31, 5)
    set_word(mem, 33, 8)
    set_word(mem, 34, 8)
    set_word(mem, 35, 33)
    DN = 2 * S + M + 2
    set_word(mem, 36, S)
    set_word(mem, 37, DN // 3 + 2)
    set_word(mem, 38, 160 // DN)
    set_word(mem, 39, 160 // DN)
    set_word(mem, 6, 601)
    set_word(mem, 23, 1)                          # T%(1)=1
    mem[0xC56D] = 152                             # G.PRG poke
    for a in (0x95BA, 0x95CA, 0x95DA, 0x95AA):
        mem[a] = 255
    mem[0x976E] &= 249
    for i in range(26):
        mem[0x940A + 16 * i] = 255


def run_airport(M, max_steps=12_000_000, check_every=500_000):
    mem = build_image(M)
    DM = 1 if M == 5 else 0
    setup_variables(mem, M, 1, DM)
    hdr, fbody = body(str(M))
    filecodes = fbody[:1000]

    cpu = KACPU(mem)
    cpu.mem[1] = 0x37
    cpu.SP = 0xFF
    cpu.mem[0xC700] = 0x4C; cpu.mem[0xC701] = 0x00; cpu.mem[0xC702] = 0xC7
    cpu.push(0xC6); cpu.push(0xFF)
    cpu.PC = 0x2300

    steps = 0
    prev_col = None
    stable = 0
    t0 = time.time()
    halted = 'max-steps'
    while steps < max_steps:
        for _ in range(check_every):
            if cpu.PC == 0xC700:
                halted = 'trap-return'
                break
            cpu.step()
            steps += 1
        staging = bytes(cpu.mem[0x0400:0x0400 + 1000])
        geom_match = sum(1 for i in range(200, 1000) if staging[i] == filecodes[i])
        col = bytes(b & 15 for b in cpu.color_ram[:1000])
        col_changed = None if prev_col is None else sum(1 for a, b in zip(col, prev_col) if a != b)
        print(f'  M={M} steps={steps} geom_match={geom_match}/800 '
              f'color_changed={col_changed} elapsed={time.time()-t0:.1f}s', flush=True)
        if geom_match == 800 and col_changed == 0:
            stable += 1
            if stable >= 2:
                break
        else:
            stable = 0
        prev_col = col
        if halted == 'trap-return':
            break

    staging = bytes(cpu.mem[0x0400:0x0400 + 1000])
    colors = [b & 15 for b in cpu.color_ram[:1000]]
    scr_cc = bytes(cpu.mem[0xCC00:0xCC00 + 1000])
    scr_4c = bytes(cpu.mem[0x4C00:0x4C00 + 1000])
    print(f'M={M} done halted={halted} steps={steps} '
          f'scrCC==scr4C:{scr_cc == scr_4c} scrCC uniq={sorted(set(scr_cc))}')
    return {
        'codes': list(filecodes),
        'colors': colors,
        'staging': list(staging),
        'screen_cc00': list(scr_cc),
        'steps': steps,
    }


def main():
    only = [int(x) for x in sys.argv[1:]] or [1, 2, 3, 4, 5]
    _, xbody = body('X')
    _, sbody = body('S')
    _, pbody = body('P')
    _, obody = body('O')
    _, kbody = body('K')
    sled = kbody[0x8FB0 - 0x86E0:0x9030 - 0x86E0]  # trail sled bytes $8FB0..$902F
    data = {'charset': list(xbody[:2048]), 'airports': {},
            'sprites': {'S': list(sbody), 'P': list(pbody), 'O': list(obody),
                        'sled': list(sled)}}
    if OUT.exists():
        old = json.loads(OUT.read_text())
        if old.get('charset') == data['charset']:
            data['airports'] = old.get('airports', {})
    for M in only:
        print(f'=== airport M={M} ({AIRPORTS[M]}) ===', flush=True)
        r = run_airport(M)
        data['airports'][AIRPORTS[M]] = {
            'codes': r['codes'], 'colors': r['colors'],
        }
        # keep diagnostics next to the tool output (not shipped in game/)
        diag = {
            'staging': r['staging'], 'screen_cc00': r['screen_cc00'],
            'steps': r['steps'],
        }
        (REPO / 'analysis' / 'memory' / f'boardgen_M{M}.json').write_text(
            json.dumps(diag))
        OUT.write_text(json.dumps(data))
        print(f'wrote {OUT} (airports: {sorted(data["airports"])})', flush=True)


if __name__ == '__main__':
    main()
