#!/usr/bin/env python3
"""
probe_sid4.py — controlled K beep-player probe.  For candidate entries
($8EDC/$8EE0/$8F3C/$8EA9) and codes, run the K player in isolation and
log every SID write with cycle deltas.  Player mode boot (ATL S1 $FF).
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_blit import boot_cfg

SENTINEL = 0xC700
ENTRIES = [0x8EDC, 0x8EE0, 0x8F3C, 0x8EA9]
CODES = [0xFF, 0xFE, 0x00, 0x04, 0x10, 0x13, 0x80, 0x81, 0x82]


def run(entry, code):
    cpu, _ = boot_cfg(1, 1, 0xFF)
    cpu.mem[0xDD0F] &= 0xFE
    log = []
    orig_wr = cpu.wr

    def logged_wr(a, v):
        if 0xD400 <= a <= 0xD41B or 0xDC04 <= a <= 0xDC0F or 0xDD04 <= a <= 0xDD0F:
            log.append((cpu.steps, cpu.cur_pc, a, v))
        return orig_wr(a, v)

    cpu.wr = logged_wr
    # ring buffer head + terminator for dequeue-style entries
    cpu.mem[0x8E65] = code
    cpu.mem[0x8E66] = 0xFE
    cpu.mem[0x8E67] = 0xFE
    # K stack: push code word at $8630,X with X pointing at it
    cpu.X = 0xFE
    cpu.mem[0x8630 + 0xFE] = code
    cpu.mem[0x8630 + 0xFF] = 0x00
    cpu.A = code
    cpu.Y = 0
    cpu.mem[0xC700] = 0x4C
    cpu.mem[0xC701] = 0x00
    cpu.mem[0xC702] = 0xC7
    cpu.push(SENTINEL >> 8)
    cpu.push(SENTINEL & 0xFF)
    cpu.PC = entry
    start = cpu.steps
    while cpu.steps - start < 300_000:
        if cpu.PC == SENTINEL:
            break
        cpu.step()
        cpu.mem[0xDD0F] &= 0xFE
    return cpu.steps - start, log


for entry in ENTRIES:
    for code in CODES:
        steps, log = run(entry, code)
        sid = [e for e in log if 0xD400 <= e[2] <= 0xD41B]
        if sid:
            print(f'entry=${entry:04X} code=${code:02X} cycles={steps} sidwrites={len(sid)}')
            base = sid[0][0]
            for s, pc, a, v in sid[:20]:
                print(f'    +{s-base} pc=${pc:04X} ${a:04X}=${v:02X}')
            if len(sid) > 20:
                print(f'    ... +{len(sid)-20} more, last at +{sid[-1][0]-base}')
        else:
            print(f'entry=${entry:04X} code=${code:02X} cycles={steps} sidwrites=0 (total logged={len(log)})')
