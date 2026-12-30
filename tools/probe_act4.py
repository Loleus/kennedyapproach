#!/usr/bin/env python3
"""
probe_act4.py — capture the actual r word used by $3E9C.
Edge pc==$3EB3 (just after $8708 pop r->SVAR$00): read SVAR$00 word.
Correlate with gate/SV68/routing fields and the 3 $889D draws.
Page = A.PRG body poked over ka_bank (ATL-ecological).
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
assert BODY[0x11A] == 1


def run(seed, max_steps=260000):
    cpu = boot(seed=seed)
    cpu.mem[0x95A0:0x95A0 + 469] = BODY
    acts = []    # (step, rword)
    draws = []   # (step, lo byte at $889D)
    seen = set()
    mark = 0
    out = []
    prev_cur = -1
    pending_act = None
    while cpu.steps < max_steps:
        cpu.step()
        pc = cpu.cur_pc
        if pc != prev_cur:
            if pc == 0x3EB3:
                rw = cpu.mem[0x8660] | (cpu.mem[0x8661] << 8)
                pending_act = (cpu.steps, rw)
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
                    wstep = e[0]
                    s = e[5]
                    out.append((slot, wstep, pending_act, list(draws[-6:]), s, rec(cpu, slot)))
                    break
            mark = len(cpu.pool_log)
    return out


if __name__ == '__main__':
    seeds = [int(x, 0) for x in sys.argv[1:]] or [0, 1]
    for seed in seeds:
        print(f'--- seed ${seed:02X} ---')
        for slot, wstep, pact, draws, s, r_ in run(seed):
            rw = pact[1] if pact else -1
            rlo = rw & 0xFF
            img = BODY
            def pg(a):
                i = a - 0x95A0
                return img[i] if 0 <= i < len(img) else None
            print(f'slot{slot} actstep={pact[0] if pact else "?"} rword=${rw:04X} rlo={rlo} '
                  f'mem96DF[rlo]={pg(0x96DF+rlo)} mem96C1[rlo]={pg(0x96C1+rlo)} '
                  f'mem971B[rlo]={pg(0x971B+rlo)} mem97FD[rlo]={pg(0x97FD+rlo)} | '
                  f'SV68={s["68"]} SV60={s["60"]} SV62={s["62"]} SV64={s["64"]} SV66={s["66"]} '
                  f'SV6C={None} SV76={s["76"]} SV7A={s["7A"]} SV7C={s["7C"]} draws_tail={draws} rec={r_}')
