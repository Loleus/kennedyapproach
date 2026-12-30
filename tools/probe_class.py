#!/usr/bin/env python3
"""
probe_class.py — which pool byte controls step magnitude / period?
Fresh boot per config: baseline step (natural), poke slot1 bytes + b3=6
(north), observe next step: db1 (magnitude), dSV0C (period in clock-s),
readbacks. Also slot0/cursor probes.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_move import boot, rec, wait_step, POOL

NAMES = {'b0': 0, 'b1': 1, 'b2': 2, 'b3': 3, 'b4': 4, 'b5': 5, 'b6': 6, 'b7': 7,
         'b8': 8, 'b9': 9, 'b10': 10, 'b11': 11}


def poke(cpu, slot, **kw):
    for k, v in kw.items():
        cpu.mem[POOL + 16 * slot + NAMES[k]] = v


def probe(label, slot, pokes):
    cpu = boot()
    n = 0
    while not (rec(cpu, 1)[2] == 80 and rec(cpu, 1)[0] != 0) and n < 600000:
        cpu.step(); n += 1
    base = wait_step(cpu, 1, 2500000)
    if base is None:
        print(f'{label}: NO baseline'); return
    poke(cpu, slot, **pokes)
    ev = wait_step(cpu, slot, 3500000)
    if ev is None:
        print(f'{label}: NO step; pool={rec(cpu, slot)}'); return
    r = ev['r1']
    print(f'{label}: db=({ev["db0"]:+d},{ev["db1"]:+d}) dSV0C={base["sv0C"]-ev["sv0C"]} '
          f'dSteps={ev["steps"]-base["steps"]} readback b3={r[3]} b4={r[4]} '
          f'b5={r[5]} b6={r[6]} b2={r[2]} b7={r[7]}')


if __name__ == '__main__':
    probe('north baseline-class', 1, dict(b3=6))
    probe('b4=10', 1, dict(b3=6, b4=10))
    probe('b4=4', 1, dict(b3=6, b4=4))
    probe('b4=0', 1, dict(b3=6, b4=0))
    probe('b5=64', 1, dict(b3=6, b5=64))
    probe('b6=0', 1, dict(b3=6, b6=0))
    probe('JET ram09 (b4=4,b5=64,b6=0)', 1, dict(b3=6, b4=4, b5=64, b6=0))
    probe('alt b2=20', 1, dict(b3=6, b2=20))
    probe('alt b2=20,b7=20', 1, dict(b3=6, b2=20, b7=20))
    probe('slot0 natural b3=6', 0, dict(b3=6))
    probe('slot0 b3=6,b4=11', 0, dict(b3=6, b4=11))
