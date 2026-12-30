#!/usr/bin/env python3
"""
probe_act8.py — callsign bytes per created slot: $964C/$9666/$9680/$969A
(stride $1A) sampled after each creation, with the activation's draws.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_gen import boot, rec, POOL
import trace_serve

trace_serve.SNAP_OFFS = sorted(set(trace_serve.SNAP_OFFS +
    [0x60, 0x62, 0x68, 0x72, 0x76, 0x7A, 0x7C]))

aprg = open('org_prg/A.PRG', 'rb').read()
BODY = aprg[2:2 + 469]
assert BODY[0x11A] == 1


def run(seed, max_steps=40000000):
    cpu = boot(seed=seed)
    cpu.mem[0x95A0:0x95A0 + 469] = BODY
    seen = set()
    mark = 0
    out = []
    draws = []
    prev_cur = -1
    last_act_step = 0
    while cpu.steps < max_steps:
        cpu.step()
        pc = cpu.cur_pc
        if pc != prev_cur:
            if pc == 0x3E9C:
                last_act_step = cpu.steps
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
                    ad = [v for st, v in draws if last_act_step <= st <= e[0] + 500]
                    cs = [cpu.mem[0x964C + slot], cpu.mem[0x9666 + slot],
                          cpu.mem[0x9680 + slot], cpu.mem[0x969A + slot]]
                    s = e[5]
                    out.append((slot, ad, cs, s, rec(cpu, slot)))
                    break
            mark = len(cpu.pool_log)
    return out


if __name__ == '__main__':
    for seed in [int(x, 0) for x in sys.argv[1:]] or [0, 255]:
        print(f'--- seed ${seed:02X} ---')
        for slot, ad, cs, s, r_ in run(seed):
            print(f'slot{slot} draws={ad} CSbytes={cs} SV68={s["68"]} SV76={s["76"]} '
                  f'rec_b11={r_[11]} b13={r_[13]} b14={r_[14]} kind={"AIR" if r_[2] else "GRD"}')
