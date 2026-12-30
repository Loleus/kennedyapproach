#!/usr/bin/env python3
"""
ka_cpu.py — Kennedy Approach diagnostic CPU.

Base: vendored locomotion emu6502 (tools/ka_cpu_base.py), adapted for KA:
  * VIC-II capture: writes to $D000-$D3FF recorded in vic[] (I/O space,
    not RAM) — includes sprite regs, $D011/$D016/$D018/$D021-$D024
  * color RAM capture: $D800-$DBFF (CHAREN=1) or RAM-under (CHAREN=0)
  * CIA writes recorded, $DD00 bank switching tracked
  * all JAM (KIL) opcodes treated as 1-byte NOP (engine data tables can
    contain them when read as code)
"""

from ka_cpu_base import CPU as BaseCPU

JAMS = {0x02, 0x12, 0x22, 0x32, 0x42, 0x52, 0x62, 0x72,
        0x92, 0xB2, 0xD2, 0xF2}


class KACPU(BaseCPU):
    def __init__(self, mem):
        super().__init__(mem)
        self.vic = bytearray(64)          # $D000-$D03F last values
        self.vic_writes = []              # (addr, val) in order
        self.color_ram = bytearray(1000)  # $D800-$DBE7
        self.cia_writes = []              # (addr, val)
        self.screen_writes = []           # (pc, addr, val) screen areas
        self.last_pcs = []
        self.log_ram = False
        self.cycles = 0
        self.cia_tb_latch = 0x852A        # Timer A: $852A ≈ 1 frame
        self.cia_tb_count = 0x852A
        self.cia_icr = 0

    def rd(self, a):
        a &= 0xFFFF
        if a == 0xDC0D:
            # CIA ICR: Timer A underflow flag, auto-cleared on read
            v = self.cia_icr
            self.cia_icr = 0
            return v
        return super().rd(a)


    def wr(self, a, v):
        a &= 0xFFFF
        v &= 0xFF
        charen = bool(self.mem[1] & 4)
        if 0xD000 <= a <= 0xD3FF:
            if charen:
                self.vic[a & 0x3F] = v
                self.vic_writes.append((a, v))
                return
            self.mem[a] = v               # RAM under I/O
            return
        if 0xD400 <= a <= 0xD7FF:
            return                        # SID: ignore
        if 0xD800 <= a <= 0xDBFF:
            if charen:
                if a <= 0xDBE7:
                    self.color_ram[a - 0xD800] = v
                return
            self.mem[a] = v
            return
        if 0xDC00 <= a <= 0xDFFF:
            self.cia_writes.append((a, v))
            return
        if self.log_ram and (0x0400 <= a <= 0x07FF or 0x4C00 <= a <= 0x4FFF
                             or 0xCC00 <= a <= 0xCFFF):
            self.screen_writes.append((self.PC, a, v))
        self.last_pcs.append(self.PC)
        if len(self.last_pcs) > 400:
            self.last_pcs.pop(0)
        super().wr(a, v)

    def _illegal(self, op, *args):
        if op in JAMS:
            return                        # JAM = NOP
        # fall back to the base CPU's illegal-opcode table (the engine
        # executes some of them, e.g. ISB abs,X, on certain paths)
        return super()._illegal(op, *args)

    def step(self):
        # CIA Timer A countdown (2 cycles per visible step approximation)
        self.cycles += 2
        self.cia_tb_count -= 2
        if self.cia_tb_count <= 0:
            self.cia_tb_count += self.cia_tb_latch
            self.cia_icr |= 0x01
        # deliver CIA Timer A IRQ when pending, unmasked (I=0), and the
        # timer is freshly expired (count wrapped -> underflow window)
        if self.cia_icr & 0x01 and not self.I and self.cia_tb_count > 0x8000:
            self.cia_icr &= 0xFE
            self.push(self.PC >> 8); self.push(self.PC & 0xFF)
            self.push((self.N << 7) | (self.V << 6) | 0x20 | (self.Z << 1) | self.C)
            self.I = 1
            self.PC = self.rd(0xFFFE) | (self.rd(0xFFFF) << 8)
            return
        super().step()
