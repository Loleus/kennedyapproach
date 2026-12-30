#!/usr/bin/env python3
"""
probe_act5.py — capture every ingredient of the activation r word:
  at $3EAB (just before JSR $888F): stack top pair D=$8630,X/$8631,X,
                                   $FB, SVAR$48, X
  at $3EB3 (after pop r->SVAR$00): rword = SVAR$00 word
Solve r = g(FB_after, D, ...) empirically.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_gen import boot, rec, POOL
import trace_serve

trace_serve.SNAP_OFFS = sorted(set(trace_serve.SNAP_OFFS +
    [0x60, 0x62, 0x64, 0x66, 0x68, 0x72, 0x76, 0x7A, 0x7C]))

aprg = open('org_prg/A.PRG', 'rb').read()
BODY = aprg[2:2 + 469]
assert BODY[0x11A] == 1


def run(seed, max_steps=200000):
    cpu = boot(seed=seed)
    cpu.mem[0x95A0:0x95A0 + 469] = BODY
    rows = []
    cur = {}
    prev_cur = -1
    while cpu.steps < max_steps:
        cpu.step()
        pc = cpu.cur_pc
        if pc != prev_cur:
            if pc == 0x3EAB:  # before $888F: ingredients on stack/$FB
                cur['step'] = cpu.steps
                cur['D'] = cpu.mem[0x8630 + cpu.X]
                cur['Dhi'] = cpu.mem[0x8631 + cpu.X]
                cur['FB'] = cpu.mem[0xFB]
                cur['SV48'] = cpu.mem[0x8660 + 0x48] | (cpu.mem[0x8661 + 0x48] << 8)
                cur['X'] = cpu.X
                cur['below'] = cpu.mem[0x862E + cpu.X] | (cpu.mem[0x862F + cpu.X] << 8)
            elif pc == 0x3EB3:  # after pop: rword in SVAR$00
                cur['rword'] = cpu.mem[0x8660] | (cpu.mem[0x8661] << 8)
                cur['FBa'] = cpu.mem[0xFB]
                rows.append(dict(cur))
                cur = {}
        prev_cur = pc
    return rows


if __name__ == '__main__':
    seeds = [int(x, 0) for x in sys.argv[1:]] or [0, 1, 2]
    for seed in seeds:
        print(f'--- seed ${seed:02X} ---')
        for r_ in run(seed):
            v = (5 * r_['FB'] + 1) & 0xFF
            print(f"@{r_['step']} FB={r_['FB']} v(5FB+1)={v} FBa={r_['FBa']} "
                  f"D={r_['D']} Dhi={r_['Dhi']} SV48=${r_['SV48']:04X} X={r_['X']} "
                  f"below=${r_['below']:04X} rword={r_['rword']}")
