#!/usr/bin/env python3
"""
probe_jet.py — find a JET-pattern creation (b6=0) by scanning $FB seed,
then observe its step vector/period; also watch altitude convergence rate.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from run_engine_diag import setup_variables
from trace_serve import TraceCPU
from probe_move import rec, wait_step, POOL

REPO = Path(__file__).resolve().parent.parent
MEMDIR = REPO / 'analysis' / 'memory'


def boot(seed=None, zero971b=False):
    mem = bytearray((MEMDIR / 'ka_bank.bin').read_bytes())
    setup_variables(mem, M=1, S=1)
    if zero971b:
        for a in range(0x971B, 0x971B + 256):
            mem[a] = 0
    cpu = TraceCPU(mem)
    cpu.mem[1] = 0x37
    cpu.SP = 0xFF
    cpu.mem[0xC700] = 0x4C
    cpu.mem[0xC701] = 0x00
    cpu.mem[0xC702] = 0xC7
    cpu.push(0xC6)
    cpu.push(0xFF)
    if seed is not None:
        cpu.mem[0xFB] = seed
    cpu.PC = 0x2300
    return cpu


def run_n(cpu, n):
    for _ in range(n):
        cpu.step()


def scan():
    for seed in range(256):
        cpu = boot(seed=seed)
        run_n(cpu, 130000)
        jets = [i for i in range(1, 6) if rec(cpu, i)[2] == 80 and rec(cpu, i)[6] == 0]
        if jets:
            print(f'seed ${seed:02X}: JET-pattern slots {jets} '
                  f'slot{jets[0]}={rec(cpu, jets[0])}')
            return seed, jets[0]
    return None, None


def main():
    seed, slot = scan()
    if seed is None:
        print('no JET via seed scan; trying $971B=0 variant')
        cpu = boot(zero971b=True)
        run_n(cpu, 130000)
        jets = [i for i in range(1, 6) if rec(cpu, i)[2] == 80 and rec(cpu, i)[6] == 0]
        print('zero971b jets:', jets, rec(cpu, jets[0]) if jets else rec(cpu, 1))
        if not jets:
            return
        slot = jets[0]
    else:
        cpu = boot(seed=seed)
        run_n(cpu, 130000)
    print(f'observing slot{slot}={rec(cpu, slot)}')
    e1 = wait_step(cpu, slot, 2500000)
    print('step1:', None if e1 is None else (e1['db0'], e1['db1'], e1['sv0C']))
    if e1:
        e2 = wait_step(cpu, slot, 2500000)
        print('step2:', None if e2 is None else (e2['db0'], e2['db1'], e2['sv0C'],
              'dSV=', e1['sv0C'] - e2['sv0C'], 'dSteps=', e2['steps'] - e1['steps']))

    # altitude convergence: poke b2=20 (b7=80), watch b2 changes over ~2 periods
    cpu.mem[POOL + 16 * slot + 2] = 20
    mark = len(cpu.pool_log)
    start = cpu.steps
    run_n(cpu, 2400000)
    alt = [(e[0], e[3], e[4]) for e in cpu.pool_log[mark:]
           if e[2] == POOL + 16 * slot + 2]
    print(f'altitude b2 changes (poke 20): {alt}')


if __name__ == '__main__':
    main()
