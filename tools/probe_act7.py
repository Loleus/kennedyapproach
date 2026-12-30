#!/usr/bin/env python3
"""
probe_act7.py — timeline: log every $4174 entry (step, SVAR$32 slot idx)
and dump bar rows ($0400 codes) at milestones.  Shows when each bar
column is written (creation vs serve refresh) and whether burst
columns are present from t=0.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_gen import boot, rec, POOL
import trace_serve

trace_serve.SNAP_OFFS = sorted(set(trace_serve.SNAP_OFFS +
    [0x58, 0x5A, 0x36, 0x38, 0x3A, 0x0C]))

aprg = open('org_prg/A.PRG', 'rb').read()
BODY = aprg[2:2 + 469]
assert BODY[0x11A] == 1


def dec(c):
    if c in (0xA0, 0x80, 0x20):
        return ' '
    if 0x81 <= c <= 0x9A:
        return chr(65 + c - 0x81)
    if 0xB0 <= c <= 0xB9:
        return str(c - 0xB0)
    if c == 0xAA:
        return '*'
    if c == 0xBA:
        return ':'
    if c == 0xBC:
        return '|'
    return f'<{c:02X}>'


def bar(cpu):
    return [''.join(dec(b) for b in cpu.mem[0x400 + r * 40:0x400 + r * 40 + 40]) for r in range(4)]


max_steps = int(sys.argv[1]) if len(sys.argv) > 1 else 40000000
cpu = boot(seed=0)
cpu.mem[0x95A0:0x95A0 + 469] = BODY
marks = [120000, 1000000, 5000000, 10000000, 20000000, 34700000, max_steps]
prev_cur = -1
last4174 = {}
while cpu.steps < max_steps:
    cpu.step()
    pc = cpu.cur_pc
    if pc != prev_cur:
        if pc == 0x4174:
            idx = cpu.svar(0x32)
            last4174[idx] = cpu.steps
        if marks and cpu.steps >= marks[0]:
            m = marks.pop(0)
            rows = bar(cpu)
            print(f'== @{cpu.steps} (mark {m}) SV0C={cpu.svar(0x0C)} SV58={cpu.svar(0x58)} '
                  f'RP36={cpu.svar(0x36)} SV38={cpu.svar(0x38)} SV3A={cpu.svar(0x3A)}')
            for r_ in rows:
                print(f'   {r_!r}')
            print('   $4174 last:', dict(sorted(last4174.items())))
    prev_cur = pc
print('end steps', cpu.steps, 'SV0C', cpu.svar(0x0C))
for slot in range(7):
    print(f'slot{slot}: {rec(cpu, slot)}')
