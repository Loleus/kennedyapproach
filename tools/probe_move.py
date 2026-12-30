#!/usr/bin/env python3
"""
probe_move.py — emulator probes of the literal movement step.
Fresh boot per config: wait for slot1 activation + one natural step (baseline),
then poke pool b3=<h>, observe next step vector (db0,db1) and readbacks.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from run_engine_diag import setup_variables
from trace_serve import TraceCPU

REPO = Path(__file__).resolve().parent.parent
MEMDIR = REPO / 'analysis' / 'memory'
POOL = 0x9400


def boot():
    mem = bytearray((MEMDIR / 'ka_bank.bin').read_bytes())
    setup_variables(mem, M=1, S=1)
    cpu = TraceCPU(mem)
    cpu.mem[1] = 0x37
    cpu.SP = 0xFF
    cpu.mem[0xC700] = 0x4C
    cpu.mem[0xC701] = 0x00
    cpu.mem[0xC702] = 0xC7
    cpu.push(0xC6)
    cpu.push(0xFF)
    cpu.PC = 0x2300
    return cpu


def rec(cpu, slot):
    return list(cpu.mem[POOL + 16 * slot:POOL + 16 * slot + 16])


def wait_step(cpu, slot, budget):
    """Run until slot b0 or b1 changes in pool; return dict or None."""
    r0 = rec(cpu, slot)
    mark = len(cpu.pool_log)
    start = cpu.steps
    while cpu.steps - start < budget:
        cpu.step()
        hit = False
        for e in cpu.pool_log[mark:]:
            if e[2] in (POOL + 16 * slot, POOL + 16 * slot + 1):
                hit = True
        mark = len(cpu.pool_log)
        if hit:
            for _ in range(300):    # drain: let $8D6A store-back finish
                cpu.step()
            r1 = rec(cpu, slot)
            return {'db0': r1[0] - r0[0], 'db1': r1[1] - r0[1],
                    'sv0C': cpu.svar(0x0C), 'steps': cpu.steps, 'r1': r1}
    return None


def probe(h):
    cpu = boot()
    # wait activation of slot1
    n = 0
    while not (rec(cpu, 1)[2] == 80 and rec(cpu, 1)[0] != 0) and n < 600000:
        cpu.step(); n += 1
    base = wait_step(cpu, 1, 2500000)
    tag = f'b3={h}'
    if base is None:
        print(f'{tag}: NO baseline step'); return
    print(f'{tag}: baseline db=({base["db0"]:+d},{base["db1"]:+d}) '
          f'b3={base["r1"][3]} b4={base["r1"][4]} sv0C={base["sv0C"]}')
    cpu.mem[POOL + 16 * 1 + 3] = h
    ev = wait_step(cpu, 1, 2500000)
    if ev is None:
        print(f'{tag}: NO step after poke; pool={rec(cpu, 1)}'); return
    print(f'{tag}: poked -> db=({ev["db0"]:+d},{ev["db1"]:+d}) '
          f'readback b3={ev["r1"][3]} b4={ev["r1"][4]} b5={ev["r1"][5]} '
          f'b6={ev["r1"][6]} sv0C={ev["sv0C"]} dSteps={ev["steps"]-base["steps"]}')


if __name__ == '__main__':
    for h in [int(a) for a in sys.argv[1:]] or list(range(8)):
        probe(h)
