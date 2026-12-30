#!/usr/bin/env python3
"""
probe_act3.py — correlate $888F draws with activation outputs.

Hooks:
  * edge pc==$3E9C  -> activation window opens (step stamp)
  * edge pc==$889D  -> draw result = mem[$8630+X] after the STA
At each pool-record creation (first write to a fresh slot) drain 300
steps and correlate: draws inside the activation window that created
the record, SVAR snapshot at write time (pool_log snap), final record.

The ka_bank $95A0 page is airport E (NYC, $96BA=5); overwrite it with
the A.PRG body so the run is ecologically ATL (M=1).
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_gen import boot, rec, POOL
import trace_serve

trace_serve.SNAP_OFFS = sorted(set(trace_serve.SNAP_OFFS +
    [0x60, 0x62, 0x64, 0x66, 0x68, 0x6A, 0x72, 0x74, 0x76, 0x7A, 0x7C]))

aprg = open('org_prg/A.PRG', 'rb').read()
BODY = aprg[2:2 + 469]
assert BODY[0x11A] == 1, BODY[0x11A]


def run(seed, max_steps=260000):
    cpu = boot(seed=seed)
    cpu.mem[0x95A0:0x95A0 + 469] = BODY
    activations = []   # (step)
    draws = []         # (step, r_lo)
    seen = set()
    mark = 0
    out = []
    prev_cur = -1
    while cpu.steps < max_steps:
        cpu.step()
        pc = cpu.cur_pc
        if pc != prev_cur:
            if pc == 0x3E9C:
                activations.append(cpu.steps)
            elif pc == 0x889D:
                draws.append((cpu.steps, cpu.mem[0x8630 + cpu.X]))
        prev_cur = pc
        if len(cpu.pool_log) > mark:
            for e in cpu.pool_log[mark:]:
                slot = (e[2] - POOL) // 16
                if slot not in seen:
                    seen.add(slot)
                    for _ in range(300):
                        cpu.step()
                    # activation window: last $3E9C before the write,
                    # draws from that activation up to the write step
                    wstep = e[0]
                    astart = max([a for a in activations if a <= wstep], default=0)
                    adraws = [r for st, r in draws if astart <= st <= wstep + 4000]
                    s = e[5]
                    out.append((slot, wstep, astart, adraws, s, rec(cpu, slot)))
                    break
            mark = len(cpu.pool_log)
    return out


if __name__ == '__main__':
    seeds = [int(x, 0) for x in sys.argv[1:]] or list(range(6))
    for seed in seeds:
        print(f'--- seed ${seed:02X} (A.PRG page) ---')
        for slot, wstep, astart, adraws, s, r_ in run(seed):
            print(f'slot{slot} write@{wstep} act@{astart} draws={adraws} '
                  f'SV60={s["60"]} SV62={s["62"]} SV64={s["64"]} SV66={s["66"]} '
                  f'SV68={s["68"]} SV6A={s["6A"]} SV72={s["72"]} SV74={s["74"]} '
                  f'SV76={s["76"]} SV7A={s["7A"]} SV7C={s["7C"]} rec={r_}')
