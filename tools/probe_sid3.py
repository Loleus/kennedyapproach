#!/usr/bin/env python3
"""
probe_sid3.py — intercept every WRITE to SID $D400-$D41B / CIA2 $DC04-$DC0F
by wrapping cpu.wr, during unattended player-mode run ATL S1 seed $FF.
Records (step, pc, addr, val).  LeanCPU has no CIA2 timer-B IRQ, so the
N.PRG tick driver never steps: this isolates W/K-side SID activity
(ESS voice setups + K beep player) exactly as executed in the original.
"""
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_blit import boot_cfg

cpu, dn = boot_cfg(1, 1, 0xFF)
LOG = []
orig_wr = cpu.wr


def logged_wr(a, v):
    if 0xD400 <= a <= 0xD41B or 0xDC04 <= a <= 0xDC0F:
        LOG.append((cpu.steps, cpu.cur_pc, a, v))
    return orig_wr(a, v)


cpu.wr = logged_wr
cpu.mem[0xDD0F] &= 0xFE

MAX = 9_000_000
deq = []
n = 0
while cpu.steps < MAX:
    if cpu.PC == 0x8EDC:
        n += 1
    cpu.step()
    cpu.mem[0xDD0F] &= 0xFE

ev = LOG
print(f'steps={cpu.steps} intercepted writes={len(ev)} deq_pc_iters={n}')
by_pc_reg = Counter((pc, a) for _, pc, a, _ in ev)
print('--- by (pc, reg) top40:')
for (pc, a), n2 in sorted(by_pc_reg.items(), key=lambda kv: -kv[1])[:40]:
    zone = 'W' if 0x2300 <= pc < 0x4800 else 'K' if 0x8600 <= pc < 0x9100 else 'N' if 0xC000 <= pc < 0xC700 else 'oth'
    print(f'  pc=${pc:04X} [{zone}] reg=${a:04X} x{n2}')
print('--- events grouped (gap<6000 steps), first 20 groups:')
groups = []
for e in ev:
    if groups and e[0] - groups[-1][1] < 6000:
        groups[-1][1] = e[0]
        groups[-1][2].append(e)
    else:
        groups.append([e[0], e[0], [e]])
for s0, s1, g in groups[:20]:
    print(f'  steps {s0}..{s1} ({len(g)} writes):')
    for s, pc, a, v in g[:28]:
        print(f'    +{s-s0} pc=${pc:04X} ${a:04X}=${v:02X}')
    if len(g) > 28:
        print(f'    ... +{len(g)-28} more')
print(f'total groups={len(groups)}')
