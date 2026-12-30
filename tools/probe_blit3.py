#!/usr/bin/env python3
"""probe_blit3.py — trace K $8F84 blitter entries per slot in the
first 400k steps (ATL S1 player seed $FF, unattended)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_blit import boot_cfg
from probe_gen import rec

cpu, dn = boot_cfg(1, 1, seed=0xFF)
hits = {}
firsts = {}
prev = -1
while cpu.steps < 400000:
    cpu.step()
    pc = cpu.cur_pc
    if pc == 0x8F84 and prev != pc:
        slot = cpu.svar(0x32)
        hits[slot] = hits.get(slot, 0) + 1
        if slot not in firsts:
            r = rec(cpu, slot)
            sp = cpu.SP
            ret = cpu.mem[sp + 1] | (cpu.mem[sp + 2] << 8)
            firsts[slot] = (cpu.steps, f'${ret:04X}', r[0], r[1], r[2], r[10])
    prev = pc
print('$8F84 hits per slot (first 400k steps):', dict(sorted(hits.items())))
for slot in sorted(firsts):
    print(f' slot{slot} first {firsts[slot]}')
