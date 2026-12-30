#!/usr/bin/env python3
"""
probe_gen.py — observe the real creation generator in the emulator:
burst creations at shift start and timed creations afterwards.
Usage: python3 tools/probe_gen.py sweep|long [steps]
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from ka_cpu import KACPU
from run_engine_diag import setup_variables
import trace_serve
from trace_serve import TraceCPU

trace_serve.SNAP_OFFS = sorted(set(trace_serve.SNAP_OFFS +
    [0x36, 0x38, 0x3A, 0x4A, 0x10, 0x70, 0x6E, 0x6C]))

REPO = Path(__file__).resolve().parent.parent
MEMDIR = REPO / 'analysis' / 'memory'
POOL = 0x9400


class LeanCPU(TraceCPU):
    def step(self):  # skip pc_hist for long runs
        self.cur_pc = self.PC
        self.steps += 1
        KACPU.step(self)


def boot(seed=None):
    mem = bytearray((MEMDIR / 'ka_bank.bin').read_bytes())
    setup_variables(mem, M=1, S=1)
    cpu = LeanCPU(mem)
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


def rec(cpu, slot):
    return list(cpu.mem[POOL + 16 * slot:POOL + 16 * slot + 16])


def run_observe(cpu, max_steps, label):
    seen = set()
    mark = 0
    print(f'--- {label} ---')
    while cpu.steps < max_steps:
        cpu.step()
        grew = len(cpu.pool_log) > mark
        if grew:
            for e in cpu.pool_log[mark:]:
                slot = (e[2] - POOL) // 16
                if slot not in seen:
                    seen.add(slot)
                    for _ in range(300):
                        cpu.step()
                    s = e[5]
                    r = rec(cpu, slot)
                    print(f'create slot {slot} step={e[0]} SV0C={s["0C"]} '
                          f'RP36={s["36"]} V28_38={s["38"]} SV3A={s["3A"]} '
                          f'SV0A={s["0A"]} SV10={s["10"]} SV70={s["70"]} '
                          f'SV6E={s["6E"]} SV6C={s["6C"]} rec={r}')
                    break
            mark = len(cpu.pool_log)
    print(f'end steps={cpu.steps} SV0C={cpu.svar(0x0C)} RP={cpu.svar(0x36)} '
          f'created={sorted(seen)}')


def main():
    mode = sys.argv[1] if len(sys.argv) > 1 else 'sweep'
    if mode == 'sweep':
        for seed in range(16):
            cpu = boot(seed=seed)
            run_observe(cpu, 200000, f'seed ${seed:02X}')
    else:
        steps = int(sys.argv[2]) if len(sys.argv) > 2 else 60000000
        cpu = boot()
        run_observe(cpu, steps, 'long default-seed')


if __name__ == '__main__':
    main()
