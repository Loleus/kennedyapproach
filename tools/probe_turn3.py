#!/usr/bin/env python3
"""probe_turn3.py — turn block at grid-phase position (b0&7=2, b1&7=4):
log every changing write to slot1 b0/b1/b3/b8 with step stamp."""
import sys
sys.path.insert(0, '/home/user/kennedyapproach/tools')
from probe_move import boot, rec, wait_step, POOL

ADDR = {POOL+16:'b0', POOL+17:'b1', POOL+19:'b3', POOL+24:'b8', POOL+22:'b6'}

def run(label, pokes, budget=5000000):
    cpu = boot()
    n = 0
    while not (rec(cpu, 1)[2] == 80 and rec(cpu, 1)[0] != 0) and n < 600000:
        cpu.step(); n += 1
    base = wait_step(cpu, 1, 2500000)
    if base is None:
        print(f'{label}: NO baseline'); return
    mark = len(cpu.pool_log)
    for off, v in pokes.items():
        cpu.mem[POOL + 16 + off] = v & 0xFF
    print(f'--- {label} pokes={pokes}')
    t0 = cpu.steps; shown = 0
    while cpu.steps - t0 < budget and shown < 60:
        cpu.step()
        for e in cpu.pool_log[mark:]:
            if e[2] in ADDR:
                print(f'  steps+{e[0]-t0:7d} pc=${e[1]:04X} {ADDR[e[2]]}: {e[3]}->{e[4]} sv0C={e[5]["0C"]}')
                shown += 1
        mark = len(cpu.pool_log)

run('T6 phase b8=+2', {0:82, 1:124, 3:6, 2:40, 7:40, 8:2, 9:240})
run('T7 phase b8=-2', {0:82, 1:124, 3:6, 2:40, 7:40, 8:0xFE, 9:240})
run('T8 phase b8=+8', {0:82, 1:124, 3:6, 2:40, 7:40, 8:8, 9:240})
