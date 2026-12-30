#!/usr/bin/env python3
"""
run_engine_diag.py — run the real Kennedy Approach engine (W.PRG MAIN=$2300)
on the assembled 64K memory image and capture the ACTUAL video state.

Setup mirrors 6.PRG lines 590-940 for airport M=1 (ATLANTA), skill S=1:
  - clear $8660..$86DF (128B, M64K fill 0)
  - word vars at SVAR=$8660+2V (GOSUB 7/8 semantics)
  - airport param pokes ($95A0 area), aircraft record pokes ($9400+)
  - POKE $C56D=152 (G.PRG line 14060)

Then JSR MAIN=$2300; trap return at $C700 (JMP self). Captures:
  - VIC registers final + write log
  - color RAM $D800-$DBE7
  - screen RAM writes + final content of $CC00/$4C00/$0400
  - sprite pointers $CFF8-$CFFF / $4FF8-$4FFF
Outputs analysis/memory/diag.json and a rendered engine screen.
"""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from ka_cpu import KACPU

REPO = Path(__file__).resolve().parent.parent
MEMDIR = REPO / 'analysis' / 'memory'
SVAR = 0x8660


def set_word(mem, v, val):
    mem[SVAR + 2 * v] = val & 0xFF
    mem[SVAR + 2 * v + 1] = (val >> 8) & 0xFF


def setup_variables(mem, M=1, S=1):
    for a in range(SVAR, SVAR + 128):
        mem[a] = 0
    RP, RC, DM = 0, 0xC58F, 0
    set_word(mem, 22, 7)                       # V=22 ZV=7
    set_word(mem, 27, RP)                      # V=27
    set_word(mem, 30, DM)                      # V=30
    set_word(mem, 26, RC)                      # V=26
    u0 = mem[0xC580]
    set_word(mem, 11, u0 - M + 243)            # V=11
    set_word(mem, 31, 5)
    set_word(mem, 33, 8)
    set_word(mem, 34, 8)                       # V=34 keeps previous ZV
    set_word(mem, 35, 33)
    DN = 2 * S + M + 2
    set_word(mem, 36, S)                       # V=36
    set_word(mem, 37, DN // 3 + 2)             # V=37
    set_word(mem, 38, 160 // DN)               # V=38
    set_word(mem, 39, 160 // DN)               # V=39 keeps
    set_word(mem, 6, (10 - 5 * (1 if S > 2 else 0)) * 60 + 1)   # V=6
    set_word(mem, 23, 1)                       # V=23 T%(S)=1

    # line 928-940 pokes
    mem[0xC56D] = 152
    for a, val in [(0x95BA, 255), (0x95CA, 255), (0x95DA, 255)]:
        mem[a] = val
    mem[0x976E] &= 249
    mem[0x95AA] = 255
    if not (S < 4 and (S == 1 or M != 3)):
        mem[0x95AA] = 0
        mem[0x976E] |= 6
        mem[0x95A0] = 0
        mem[0x9766] = 8
        mem[0x9767] = 8
        Z = 0
        mem[0x95A1] = Z + 71
        mem[0x9740] = 100 + Z
        mem[0x9742] = 121 + Z
        DN = max(int(2 * DN / 3), 8)
        set_word(mem, 37, DN // 3 + 2)
        set_word(mem, 38, 160 // DN)
    set_word(mem, 39, 0)                       # line 938 V=39 no ZV -> keep? set 0
    set_word(mem, 6, (10 - 5 * (1 if S > 2 else 0)) * 60 + 1)
    set_word(mem, 23, 1)
    for i in range(26):
        mem[0x940A + 16 * i] = 255


def main():
    mem = bytearray((MEMDIR / 'ka_bank.bin').read_bytes())
    setup_variables(mem, M=1, S=1)

    cpu = KACPU(mem)
    cpu.mem[1] = 0x37
    cpu.SP = 0xFF
    cpu.log_ram = True
    # trap at $C700: JMP $C700 ; return pushed JSR-style ($C6FF)
    cpu.mem[0xC700] = 0x4C
    cpu.mem[0xC701] = 0x00
    cpu.mem[0xC702] = 0xC7
    cpu.push(0xC6)
    cpu.push(0xFF)
    cpu.PC = 0x2300

    MAXSTEPS = 20_000_000
    steps = 0
    halted = 'max-steps'
    try:
        while steps < MAXSTEPS:
            if cpu.PC == 0xC700:
                halted = 'trap-return'
                break
            cpu.step()
            steps += 1
    except Exception as e:
        halted = f'exception: {e} @ ${cpu.PC:04X}'

    vic_final = {f'D0{i:02X}': cpu.vic[i] for i in range(0x40)}
    ptr_c = bytes(cpu.mem[0xCFF8:0xD000]).hex()
    ptr_4 = bytes(cpu.mem[0x4FF8:0x5000]).hex()
    screens = {
        'CC00': bytes(cpu.mem[0xCC00:0xD000]).hex(),
        '4C00': bytes(cpu.mem[0x4C00:0x5000]).hex(),
        '0400': bytes(cpu.mem[0x0400:0x0500]).hex(),
    }
    colors = bytes(cpu.color_ram).hex()

    out = {
        'halted': halted,
        'steps': steps,
        'vic_final': vic_final,
        'vic_write_log_len': len(cpu.vic_writes),
        'vic_write_log_head': [f'{a:04X}={v:02X}' for a, v in cpu.vic_writes[:80]],
        'cia_writes': [f'{a:04X}={v:02X}' for a, v in cpu.cia_writes[:20]],
        'sprite_ptrs_CFF8': ptr_c,
        'sprite_ptrs_4FF8': ptr_4,
        'screen_CC00': screens['CC00'],
        'screen_4C00': screens['4C00'],
        'screen_0400': screens['0400'],
        'color_ram': colors,
        'screen_write_count': len(cpu.screen_writes),
        'A': cpu.A, 'X': cpu.X, 'Y': cpu.Y, 'PC': cpu.PC, 'mem1': cpu.mem[1],
    }
    (MEMDIR / 'diag.json').write_text(json.dumps(out, indent=2))
    # full live RAM snapshot — sprite blocks and engine data live here
    (MEMDIR / 'ka_live.bin').write_bytes(bytes(cpu.mem))
    print(f"live RAM snapshot written ({len(cpu.mem)} bytes)")
    print(f"halted: {halted} after {steps} steps")
    print(f"VIC final: " + ' '.join(f'{k}={v:02X}' for k, v in vic_final.items() if v))
    print(f"sprite ptrs CFF8: {ptr_c}")
    print(f"sprite ptrs 4FF8: {ptr_4}")
    print(f"color RAM head: {colors[:80]}")
    print(f"screen writes: {len(cpu.screen_writes)}")


if __name__ == '__main__':
    main()
