#!/usr/bin/env python3
"""Tape stream unpacker: faithful simulation of the $0060-$00B6 decompressor
from KENNEDYtape.prg.

Loader flow reproduced (from tapeout disasm $080D-$08DC + reloc block):
 1) big shift copy: file runtime $0E00-$C647 -> RAM $47B8-$FFFF (stream in RAM),
    zp pointers ($FD)=$C600 src, ($61)=$FFB8 dst, pages down to src $0E
 2) patch getbyte operand at $0961/$0962 = final zp $61/$62 (=$47B8)
 3) color-loop pass2: file $0900-$09FF -> $0000-$00FF (decompressor block;
    zp $DC/$DD/$DF/$FF/$97 initialised from block data bytes)
 4) JMP $008E with Y=0 -> page-boundary state machine until dest hi wraps.

Decompressor semantics (reloc/$008E):
 PAGE: ASL $DF (bit7 -> extra ROL $DF + DEC $97), LSR <op> (bit0 mode):
       the LSR operand lives at zp $97 == code byte $0097, so DEC $97
       walks the queue pointer down zp $FF,$FE,$FD,... (queue bytes are
       block-tail data at zp $E0-$FF; first pop at page 6 since $DF=$02).
       0 -> fetch dummy byte -> $84 (self-patches CMP operand = escape),
            LITERAL/RUN page
       1 -> RAW page (256 verbatim bytes)
 LITERAL: fetch; ==escape -> RUN; else store literal
 RUN: fetch count, fetch value; store value `count` times
      (count=0 wraps: 257 stores or page end; page exit drops remainder)
 PAGEEND: INC dest hi; wrap to 0 -> done
Output RAM image must equal analysis/memory/ka_tape1/tape_image.bin
and differ from tape-boot RAM only in runtime-modified bytes.
"""
import os, sys

data = open('tape_prg/KENNEDYtape.prg', 'rb').read()
payload = data[2:]

RAM = bytearray(65536)
RAM[0x0801:0x0801 + len(payload)] = payload

# --- 1) big copy, literal translation of $0817-$083E ---
fd, fe = 0x00, 0xC6
p61 = (0x47 ^ 0xFF) & 0xFF          # $B8
p62 = 0xFF                           # DEX from X=0
Y = 0x47
X = 0x0D
while True:
    while True:
        RAM[(((p62 << 8) | p61) + Y) & 0xFFFF] = RAM[((fe << 8) | fd) + Y]
        Y = (Y - 1) & 0xFF
        if Y == 0xFF:
            break
    if X == fe:
        break
    p62 = (p62 - 1) & 0xFF
    fe = (fe - 1) & 0xFF
    if fe == 0:
        break
print(f'big copy done: stream ptr operand <- ${p61 | p62 << 8:04X}')

# --- 2) patch operand at $0961/$0962 ($0840) ---
RAM[0x0961] = p61
RAM[0x0962] = p62

# --- 3) pass2 copy $0900-$09FF -> $0000-$00FF ---
RAM[0x0000:0x0100] = RAM[0x0900:0x0A00]

dlo, dhi = RAM[0xDC], RAM[0xDD]
DF, FF, Z97 = RAM[0xDF], RAM[0xFF], RAM[0x97]
P = RAM[0x61] | (RAM[0x62] << 8)     # operand now inside zp block copy
print(f'init: dest=${dlo | dhi << 8:04X} DF=${DF:02X} FF=${FF:02X} '
      f'97=${Z97:02X} stream=${P:04X}')
assert dlo == 0, 'dest low byte must be 0 for page logic'

fetches = 0
def fetch():
    global P, fetches
    v = RAM[P]
    P = (P + 1) & 0xFFFF
    fetches += 1
    return v

Y = 0
pages = 0
modes = []
# VIC-shadow prefetch ($08A4-$08C1): 47 stream bytes -> $D000-$D02E before JMP $008E
vic_shadow = [fetch() for _ in range(47)]
print(f'vic prefetch: stream now ${P:04X}, shadow[0:4]={[hex(v) for v in vic_shadow[:4]]}')
state = 'PAGE'
done = False
while not done:
    if state == 'PAGE':              # $008E
        c = (DF >> 7) & 1
        DF = (DF << 1) & 0xFF
        if c:
            DF = ((DF << 1) | c) & 0xFF
            # DEC $97 decrements the OPERAND byte of `LSR $FF` at $0097
            # (zp $97 == code byte $0097): the mode-queue pointer walks
            # down zp $FF, $FE, $FD, ... (queue bytes live in block tail).
            RAM[0x97] = (RAM[0x97] - 1) & 0xFF
        op = RAM[0x97]               # current LSR operand
        c = RAM[op] & 1
        RAM[op] >>= 1
        if c == 0:                   # BCC $007B: LITERAL page
            modes.append('L')
            esc = fetch()            # STA $84: dummy byte patches CMP operand
            state = 'LIT'
        else:                        # RAW page $009A
            modes.append('R')
            state = 'RAW'
    elif state == 'LIT':             # $0080
        b = fetch()
        if b == esc:
            state = 'RUN'
        else:
            RAM[(dhi << 8) | Y] = b
            Y = (Y + 1) & 0xFF
            if Y == 0:
                state = 'PAGEEND'
    elif state == 'RUN':             # $006A
        cnt = fetch()
        val = fetch()
        while True:
            RAM[(dhi << 8) | Y] = val
            Y = (Y + 1) & 0xFF
            if Y == 0:
                state = 'PAGEEND'
                break
            cnt = (cnt - 1) & 0xFF
            if cnt == 0:
                state = 'LIT'
                break
    elif state == 'RAW':             # $009A
        RAM[(dhi << 8) | Y] = fetch()
        Y = (Y + 1) & 0xFF
        if Y == 0:
            state = 'PAGEEND'
    elif state == 'PAGEEND':         # $00A2
        dhi = (dhi + 1) & 0xFF
        pages += 1
        if dhi == 0:
            done = True
        else:
            state = 'PAGE'
    if fetches > 400000:
        print('ABORT: fetch overflow')
        break

wrapped = P < 0x47B8
print(f'done: pages={pages} fetches={fetches} stream_end=${P:04X} '
      f'wrapped={wrapped} raw_pages={[i for i, m in enumerate(modes) if m == "R"]}')
print('modes:', ''.join(modes))
open('/tmp/tape_ram.bin', 'wb').write(RAM)

# --- locate org parts in unpacked RAM and diff ---
def loadpart(fn):
    d = open(os.path.join('org_prg', fn), 'rb').read()
    return d[0] | d[1] << 8, d[2:]

os.makedirs('/tmp/tape_parts', exist_ok=True)
print('\npart            tape_addr  len   exact  ndiff  first diffs (off: disk->tape)')
for fn in sorted(os.listdir('org_prg')):
    if not fn.upper().endswith('.PRG'):
        continue
    la, pay = loadpart(fn)
    if not pay:
        continue
    sig = pay[:48] if len(pay) >= 48 else pay
    idx = RAM.find(sig, 0x200)
    used = 48
    if idx < 0:
        sig = pay[:16]
        idx = RAM.find(sig, 0x200)
        used = 16
    if idx < 0:
        print(f'{fn:16s} NOT FOUND (hdr ${la:04X} len {len(pay)})')
        continue
    seg = bytes(RAM[idx:idx + len(pay)])
    diffs = [(i, pay[i], seg[i]) for i in range(len(pay)) if pay[i] != seg[i]]
    exact = 'EXACT' if not diffs else f'{len(diffs)}'
    first = ' '.join(f'{i}:${a:02X}->{b:02X}' for i, a, b in diffs[:12])
    print(f'{fn:16s} ${idx:04X}    {len(pay):5d}  {exact:>6s}  {first}')
    if fn in ('1.PRG', '2.PRG', '3.PRG', '4.PRG', '5.PRG', 'V.PRG', 'L.PRG', 'N.PRG'):
        open(f'/tmp/tape_parts/{fn[:-4]}_tape.bin', 'wb').write(seg)
        open(f'/tmp/tape_parts/{fn[:-4]}_disk.bin', 'wb').write(pay)
