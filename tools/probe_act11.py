#!/usr/bin/env python3
"""
probe_act11.py — serve cadence + dwell (b9) consumption.

1) Logs $335A entries (serve head) with SV$32 slot idx for the first
   N serves: cadence order/timing of slot rotation.
2) Samples slot0 (burst AIR) and slot4 (first timed) pool records
   every 5000 steps: when does b9 (dwell, SV$72) start at 240/60,
   how fast does it decrement, and when do b0/b1 first change?
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_gen import boot, rec

cpu = boot(seed=0)
aprg = open('org_prg/A.PRG', 'rb').read()
cpu.mem[0x95A0:0x95A0 + 469] = aprg[2:2 + 469]

max_steps = int(sys.argv[1]) if len(sys.argv) > 1 else 6000000
prev_cur = -1
serves = 0
last_sample = 0
prev0 = prev4 = None
while cpu.steps < max_steps:
    cpu.step()
    pc = cpu.cur_pc
    if pc != prev_cur:
        if pc == 0x335A and serves < 60:
            print(f'@{cpu.steps:>9} SERVE SV32={cpu.svar(0x32)} SV36={cpu.svar(0x36)} SV38={cpu.svar(0x38)} SV0C={cpu.svar(0x0C)}')
            serves += 1
        prev_cur = pc
    if cpu.steps - last_sample >= 5000:
        last_sample = cpu.steps
        r0 = rec(cpu, 0)
        r4 = rec(cpu, 4)
        t0 = (r0[0], r0[1], r0[9], r0[10])
        t4 = (r4[0], r4[1], r4[9], r4[10])
        if t0 != prev0:
            print(f'@{cpu.steps:>9} slot0 b0,b1,b9,b10={t0}')
            prev0 = t0
        if t4 != prev4:
            print(f'@{cpu.steps:>9} slot4 b0,b1,b9,b10={t4}')
            prev4 = t4
print('end', cpu.steps)
for s in range(5):
    print(f'slot{s}: {rec(cpu, s)}')
