#!/usr/bin/env python3
"""
probe_act6.py — at $3EA8 read the $96BB-based pointer (stack top after
$8755) and D=mem[ptr]; after the burst dump bar screen codes ($0400)
and render the bitmap frame from emulator memory.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_gen import boot, rec, POOL
import trace_serve
from render_live_frame import render, save_png

trace_serve.SNAP_OFFS = sorted(set(trace_serve.SNAP_OFFS +
    [0x60, 0x62, 0x64, 0x66, 0x68, 0x72, 0x76, 0x7A, 0x7C]))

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


seed = int(sys.argv[1], 0) if len(sys.argv) > 1 else 0
cpu = boot(seed=seed)
cpu.mem[0x95A0:0x95A0 + 469] = BODY
print(f'$8658=${cpu.mem[0x8658]:02X} $8659=${cpu.mem[0x8659]:02X} $FB0={cpu.mem[0xFB]}')
print(f'SVAR48={cpu.svar(0x48)} SVAR60={cpu.svar(0x60)}')
prev_cur = -1
n = 0
while cpu.steps < 200000:
    cpu.step()
    pc = cpu.cur_pc
    if pc != prev_cur and pc == 0x3EA8 and n < 8:
        ptr = cpu.mem[0x8630 + cpu.X] | (cpu.mem[0x8631 + cpu.X] << 8)
        print(f'act{n} @{cpu.steps} ptr=${ptr:04X} D=mem[ptr]={cpu.mem[ptr]} '
              f'SV48={cpu.svar(0x48)} SV60={cpu.svar(0x60)} X={cpu.X}')
        n += 1
    prev_cur = pc

for row in range(4):
    s = ''.join(dec(b) for b in cpu.mem[0x400 + row * 40:0x400 + row * 40 + 40])
    print(f'bar row{row}: {s!r}')
for slot in range(6):
    print(f'slot{slot}: {rec(cpu, slot)}')

vic = {'screen': 0x400, 'charset': 0x2000, 'bank': 0, 'ctrl1': 0x3B,
       'ctrl2': 0x18, 'border': 0, 'bg': [6, 14, 4, 3], 'mcm': 1, 'sprites': []}
px, W, H = render(bytearray(cpu.mem), bytes(cpu.mem[0xD800:0xDC00]), vic, 0)
save_png(px, W, H, '/tmp/frame_boot.png', scale=2)
print('wrote /tmp/frame_boot.png  steps=', cpu.steps)
