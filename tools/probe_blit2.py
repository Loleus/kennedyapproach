#!/usr/bin/env python3
"""probe_blit2.py — who calls $902D for parked GRD slots 1/2?
Captures the return address on the stack at each $902D entry for
slots 1 and 2, plus threshold-rect diff snapshots at 300k steps
(before their first blit) and at end of run."""
import sys, json
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_blit import boot_cfg
from probe_gen import rec

REPO = Path(__file__).resolve().parent.parent
bd = json.loads((REPO / 'game/src/port/board_data.json').read_text())
codes = bd['airports']['ATL']['codes']
charset = bd['charset']
BMP = 16384 + 8192


def rect_diff(cpu):
    diff = 0
    for yy in range(116, 136):
        for xx in range(128, 160):
            cell = (yy >> 3) * 40 + (xx >> 3)
            exp = charset[((yy & 7) * 256) + codes[cell]]
            off = BMP + ((yy >> 3) * 320) + (yy & 7) + (xx >> 3) * 8
            if ((cpu.mem[off] >> (7 - (xx & 7))) & 1) != ((exp >> (7 - (xx & 7))) & 1):
                diff += 1
    return diff


cpu, dn = boot_cfg(1, 1, seed=0xFF)
calls = []
snap = {}
while cpu.steps < 1400000:
    cpu.step()
    if cpu.cur_pc == 0x902D:
        slot = cpu.svar(0x32)
        if slot in (1, 2):
            sp = cpu.SP
            ret = cpu.mem[sp + 1] | (cpu.mem[sp + 2] << 8)
            r = rec(cpu, slot)
            calls.append((cpu.steps, slot, f'${ret:04X}', r[2], r[10]))
    if cpu.steps >= 300000 and 'mid' not in snap:
        snap['mid'] = rect_diff(cpu)
print('$902D calls for GRD slots 1/2 (step, slot, return-addr, b2, b10):')
for c in calls:
    print(' ', c)
print('threshold rect diffs @300k:', snap.get('mid'), ' @end:', rect_diff(cpu))
