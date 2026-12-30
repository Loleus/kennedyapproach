#!/usr/bin/env python3
"""
probe_blit.py — literal-code verification probes (user demand: check
in the original code/emulator, do not assume from observation).

burst:  for airport M / skill S configs, count pool activations
        (b10 255->x writes) in the first 250k steps = initial burst.
        setup mirrors BASIC l932-940 incl. the l934 rescale
        (timing-byte $C582 gate not modeled, as in the port).
blit:   ATL S1 player seed $FF, 2M steps unattended (no input):
        count $902D (K icon blit) entries per SVAR$32 slot, sample
        GRD slot records, and diff the threshold bitmap rect
        against the template-only expansion from board_data.json.
"""
import sys, json
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from ka_cpu import KACPU
from run_engine_diag import setup_variables, set_word
from probe_gen import LeanCPU, rec, POOL

REPO = Path(__file__).resolve().parent.parent
MEMDIR = REPO / 'analysis' / 'memory'
PAGES = ['A', 'B', 'C', 'D', 'E']
SVAR = 0x8660


def boot_cfg(M, S, seed):
    mem = bytearray((MEMDIR / 'ka_bank.bin').read_bytes())
    setup_variables(mem, M=M, S=S)
    dn = 2 * S + M + 2
    if S >= 4 or (S == 3 and M == 3):
        dn = max(8, (2 * dn) // 3)
        set_word(mem, 37, dn // 3 + 2)
        set_word(mem, 38, 160 // dn)
    cpu = LeanCPU(mem)
    cpu.mem[1] = 0x37
    cpu.SP = 0xFF
    cpu.mem[0xC700] = 0x4C
    cpu.mem[0xC701] = 0x00
    cpu.mem[0xC702] = 0xC7
    cpu.push(0xC6)
    cpu.push(0xFF)
    cpu.mem[0xFB] = seed
    cpu.PC = 0x2300
    body = (REPO / 'org_prg' / f'{PAGES[M - 1]}.PRG').read_bytes()
    cpu.mem[0x95A0:0x95A0 + 469] = body[2:2 + 469]
    return cpu, dn


def creations(cpu, max_steps):
    ev = []
    seen_mark = 0
    while cpu.steps < max_steps:
        cpu.step()
        for e in cpu.pool_log[seen_mark:]:
            addr = e[2]
            slot = (addr - POOL) // 16
            byte = (addr - POOL) % 16
            if byte == 10 and e[4] != 255 and e[3] == 255:
                ev.append((e[0], slot))
        seen_mark = len(cpu.pool_log)
    return ev


def mode_burst():
    for (M, S) in [(1, 1), (2, 1), (3, 1), (4, 1), (5, 1), (1, 5), (5, 5)]:
        cpu, dn = boot_cfg(M, S, seed=0xFF)
        ev = creations(cpu, 250000)
        burst = [s for (st, s) in ev if st < 100000]
        print(f'M{M} S{S} DN={dn} V37={dn // 3 + 2} burst={len(burst)} slots={burst} '
              f'all_events={ev[:10]}')


def mode_blit():
    cpu, dn = boot_cfg(1, 1, seed=0xFF)
    hits = {}
    firsts = {}
    snap_at = {}
    max_steps = 2000000
    while cpu.steps < max_steps:
        cpu.step()
        if cpu.cur_pc == 0x902D:
            slot = cpu.svar(0x32)
            hits[slot] = hits.get(slot, 0) + 1
            if slot not in firsts:
                firsts[slot] = (cpu.steps, rec(cpu, slot))
        if cpu.steps >= 300000 and 'mid' not in snap_at:
            snap_at['mid'] = [rec(cpu, s) for s in range(4)]
    print(f'DN={dn} steps={cpu.steps}')
    print('$902D blit hits per slot:', dict(sorted(hits.items())))
    for slot in sorted(firsts):
        st, r = firsts[slot]
        print(f'first blit slot{slot} @{st} rec(b0,b1,b2,b3,b10,b11)=' +
              str([r[0], r[1], r[2], r[3], r[10], r[11]]))
    print('records @300k (b0,b1,b2,b3,b10,b11):')
    for s, r in enumerate(snap_at['mid']):
        print(f'  slot{s}: {[r[0], r[1], r[2], r[3], r[10], r[11]]}')
    print('records @end:')
    for s in range(6):
        r = rec(cpu, s)
        print(f'  slot{s}: {[r[0], r[1], r[2], r[3], r[10], r[11]]}')
    # threshold rect vs template-only expansion (ATL bmpBase $6000)
    bd = json.loads((REPO / 'game/src/port/board_data.json').read_text())
    codes = bd['airports']['ATL']['codes']
    charset = bd['charset']
    bmp = 16384 + 8192
    diff = 0
    total = 0
    for yy in range(116, 136):
        for xx in range(128, 160):
            cell = (yy >> 3) * 40 + (xx >> 3)
            exp = charset[((yy & 7) * 256) + codes[cell]]
            off = bmp + ((yy >> 3) * 320) + (yy & 7) + (xx >> 3) * 8
            got = cpu.mem[off]
            bit = 7 - (xx & 7)
            total += 1
            if ((got >> bit) & 1) != ((exp >> bit) & 1):
                diff += 1
    print(f'threshold rect pixel diffs vs template-only: {diff}/{total}')


if __name__ == '__main__':
    if len(sys.argv) > 1 and sys.argv[1] == 'burst':
        mode_burst()
    else:
        mode_blit()
