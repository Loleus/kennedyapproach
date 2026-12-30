#!/usr/bin/env python3
"""
probe_act10.py — settle the $4174 column-lag question empirically.

Logs every entry to $2667 (JSR $3E9C site), $3E9C (activation),
$2672 (JSR $4174 site) and $4174 itself, with SV$32 / SV$58 / SV$0E
and slot4's record sentinel b10, plus every served-slot $4174 hit
($33E8/$3408 caller distinguishes burst write vs serve refresh via
return-address on the 6502 stack: $2671 / $33EA / $340A).
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_gen import boot, POOL


def b10_of(cpu, slot):
    # probe_gen.rec() returns the 16 pool bytes of a slot; b10 = sentinel
    from probe_gen import rec
    return rec(cpu, slot)[10]


def run(seed, max_steps):
    cpu = boot(seed=seed)
    aprg = open('org_prg/A.PRG', 'rb').read()
    cpu.mem[0x95A0:0x95A0 + 469] = aprg[2:2 + 469]
    prev_cur = -1
    n_act = 0
    while cpu.steps < max_steps:
        cpu.step()
        pc = cpu.cur_pc
        if pc == prev_cur:
            continue
        prev_cur = pc
        if pc == 0x2667:
            print(f'@{cpu.steps} $2667 JSR3E9C  SV58={cpu.svar(0x58)} SV32={cpu.svar(0x32)} '
                  f'SV0E={cpu.svar(0x0E)} slot4b10={b10_of(cpu, 4)}')
        elif pc == 0x3E9C:
            n_act += 1
            sp = cpu.SP
            ret = cpu.mem[0x100 + sp + 1] | (cpu.mem[0x100 + sp + 2] << 8)
            print(f'@{cpu.steps} $3E9C act#{n_act} ret={ret:04X} SV58={cpu.svar(0x58)} SV32={cpu.svar(0x32)}')
        elif pc == 0x2672:
            print(f'@{cpu.steps} $2672 JSR4174  SV32={cpu.svar(0x32)} SV58={cpu.svar(0x58)} slot4b10={b10_of(cpu, 4)}')
        elif pc == 0x4174:
            sp = cpu.SP
            ret = cpu.mem[0x100 + sp + 1] | (cpu.mem[0x100 + sp + 2] << 8)
            tag = {0x2671: 'BURST', 0x33EA: 'SERVE33E8', 0x340A: 'SERVE3408'}.get(ret, f'RET{ret:04X}')
            if cpu.svar(0x32) == 4 or tag == 'BURST':
                print(f'@{cpu.steps} $4174 {tag:10s} SV32={cpu.svar(0x32)} SV58={cpu.svar(0x58)} slot4b10={b10_of(cpu, 4)}')


if __name__ == '__main__':
    seed = int(sys.argv[1], 0) if len(sys.argv) > 1 else 0
    steps = int(sys.argv[2]) if len(sys.argv) > 2 else 8000000
    run(seed, steps)
