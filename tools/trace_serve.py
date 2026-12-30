#!/usr/bin/env python3
"""
trace_serve.py — run the real W MAIN loop ($2300) on the ka_bank image with
BASIC-equivalent init (run_engine_diag.setup_variables, ATL S1, DM=0) and log
every *changing* write into the aircraft pool $9400-$959F, with the writing
PC and an SVAR snapshot. Purpose: observe the literal b0/b1 movement step,
which instruction computes it, and from which SVAR fields.

Usage: python3 tools/trace_serve.py [max_steps] [out.json]
"""
import json
import sys
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from ka_cpu import KACPU
from run_engine_diag import setup_variables

REPO = Path(__file__).resolve().parent.parent
MEMDIR = REPO / 'analysis' / 'memory'
POOL_LO, POOL_HI = 0x9400, 0x959F
SVAR = 0x8660
SNAP_OFFS = [0x0A, 0x0C, 0x0E, 0x10, 0x18, 0x1E, 0x5A, 0x5C, 0x5E,
             0x64, 0x6C, 0x6E, 0x70, 0x72]


class TraceCPU(KACPU):
    def __init__(self, mem):
        super().__init__(mem)
        self.steps = 0
        self.cur_pc = 0
        self.pool_log = []          # (step, pc, addr, old, new, svar_snapshot)
        self.img_log = []           # writes to record image $8660-$867F (even addrs)
        self.clock_log = []         # (step, SVAR$26 value) on change
        self.visit_steps = []       # every store-back write to slot1 b0 ($9410)
        self.pc_hist = Counter()

    def svar(self, off):
        return self.mem[SVAR + off] | (self.mem[SVAR + off + 1] << 8)

    def rd(self, a):
        a &= 0xFFFF
        if 0xDC00 <= a <= 0xDC0F:
            return 0xFF             # no joystick buttons/directions, no keys
        if 0xDD00 <= a <= 0xDD0F:
            return 0x00             # CIA2: no NMI pending (speech tick idle)
        return super().rd(a)

    def wr(self, a, v):
        a &= 0xFFFF
        v &= 0xFF
        if 0xD000 <= a <= 0xDFFF:
            return                  # IO space: ignore (no giant logs)
        old = self.mem[a]
        if old != v:
            if POOL_LO <= a <= POOL_HI:
                snap = {f'{o:02X}': self.svar(o) for o in SNAP_OFFS}
                snap['X'] = self.X
                self.pool_log.append((self.steps, self.cur_pc, a, old, v, snap))
            if SVAR <= a <= SVAR + 0x1F and (a - SVAR) % 2 == 0:
                self.img_log.append((self.steps, self.cur_pc, a - SVAR,
                                     old, v, self.A, self.X, self.Y))
            if a in (SVAR + 0x26, SVAR + 0x27):
                self.clock_log.append((self.steps, self.svar(0x26)))
        if a == POOL_LO + 16:       # slot1 b0 store-back = one serve visit
            self.visit_steps.append(self.steps)
        self.mem[a] = v

    def step(self):
        self.cur_pc = self.PC
        self.pc_hist[self.PC] += 1
        self.steps += 1
        super().step()


def main():
    max_steps = int(sys.argv[1]) if len(sys.argv) > 1 else 3_000_000
    out_path = sys.argv[2] if len(sys.argv) > 2 else None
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

    halted = 'max-steps'
    try:
        while cpu.steps < max_steps:
            if cpu.PC == 0xC700:
                halted = 'trap-return'
                break
            cpu.step()
            if cpu.steps % 1_000_000 == 0:
                print(f'... {cpu.steps} steps, PC=${cpu.PC:04X}, '
                      f'pool changes={len(cpu.pool_log)}', flush=True)
    except Exception as e:
        halted = f'exception: {type(e).__name__} {e} @ ${cpu.PC:04X}'

    print(f'halted: {halted} after {cpu.steps} steps')
    print('top PCs:', ', '.join(f'${p:04X}x{c}' for p, c in cpu.pc_hist.most_common(8)))

    # pool changes grouped by writing PC
    by_pc = Counter(f'${p:04X}' for _, p, *_ in cpu.pool_log)
    print('pool-writing PCs:', dict(by_pc.most_common(12)))

    b01 = [e for e in cpu.pool_log if (e[2] - POOL_LO) % 16 in (0, 1)]
    print(f'b0/b1 changes: {len(b01)}')
    for step, pc, addr, old, new, snap in b01[:60]:
        slot, byte = divmod(addr - POOL_LO, 16)
        s = snap
        print(f'step {step:>8} PC=${pc:04X} slot {slot} b{byte}: {old}->{new} '
              f"SVAR 0A={s['0A']} 0C={s['0C']} 0E={s['0E']:04X} 18={s['18']} "
              f"1E={s['1E']} 5A={s['5A']} 5C={s['5C']} 5E={s['5E']} "
              f"64={s['64']} 6C={s['6C']} 6E={s['6E']} 70={s['70']} 72={s['72']} "
              f"X={s['X']:02X}")

    # --- record-image writes: find the computing instruction for b0/b1 ---
    img01 = [e for e in cpu.img_log if e[2] in (0, 2)]
    by_pc = Counter(f'${p:04X}' for _, p, *_ in img01)
    print('img b0/b1-writing PCs:', dict(by_pc.most_common(12)))
    print('img b0/b1 changes (first 50):')
    for step, pc, off, old, new, a_, x_, y_ in img01[:50]:
        print(f'  step {step:>8} PC=${pc:04X} off ${off:02X}: {old}->{new} '
              f'A={a_:02X} X={x_:02X} Y={y_:02X}')

    # --- clock relation: SVAR$26 ticks vs movement events, visits ---
    print(f'clock ticks logged: {len(cpu.clock_log)}')
    if cpu.clock_log:
        print(f'  first: {cpu.clock_log[0]}, last: {cpu.clock_log[-1]}')
    print(f'slot1 visits (store-backs): {len(cpu.visit_steps)}')
    mov1 = [s for s, pc, a, *_ in cpu.pool_log
            if a == POOL_LO + 16 and pc == 0x8D77]
    mov1 = sorted(set(mov1))

    def clock_at(step):
        v = 0
        for s, val in cpu.clock_log:
            if s > step:
                break
            v = val
        return v

    def visits_before(step):
        return sum(1 for s in cpu.visit_steps if s <= step)

    print('slot1 b0 movement events: step, clock, visits, dClock, dVisits')
    prev = None
    for s in mov1:
        c, vv = clock_at(s), visits_before(s)
        if prev:
            print(f'  step {s} clock={c} visits={vv} '
                  f'dClock={c - prev[0]} dVisits={vv - prev[1]}')
        prev = (c, vv)

    print('final pool (active slots):')
    for i in range(26):
        r = cpu.mem[POOL_LO + 16 * i:POOL_LO + 16 * i + 16]
        if r[11] or any(r):
            print(f'  slot {i:2d}: {list(r)}')

    if out_path:
        data = [{
            'step': s, 'pc': f'${pc:04X}', 'addr': f'${a:04X}',
            'slot': (a - POOL_LO) // 16, 'byte': (a - POOL_LO) % 16,
            'old': o, 'new': n, 'svar': snap,
        } for s, pc, a, o, n, snap in cpu.pool_log]
        Path(out_path).write_text(json.dumps(data))
        print(f'full log -> {out_path} ({len(data)} entries)')


if __name__ == '__main__':
    main()
