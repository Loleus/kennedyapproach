#!/usr/bin/env python3
"""
make_ka_d64.py — build a valid C64 1541 D64 disk image containing every
Kennedy Approach PRG from org_prg/ plus the SEQ files that belong on the
original disk ("----------------.SEQ", "STEALTH RATING.SEQ"), preserving
original filenames (16 chars, PETSCII) and PRG load addresses.

Disk geometry (standard 35-track 1541, 683 sectors):
  tracks  1-17: 21 sectors
  track   18  : 19 sectors  (BAM at 18/0, directory chain from 18/1)
  tracks 19-24: 19 sectors
  tracks 25-30: 18 sectors
  tracks 31-35: 17 sectors

BAM sector (18/0), 1541 layout:
  $00 dir first track, $01 dir first sector, $02 DOS version '2', $03 unused
  $04..$8F per-track entries (35 x [3 bitmap bytes + 1 free-count byte])
  $90..$9F disk name (16 bytes), $A0/$A1 unused, $A2/$A3 disk ID,
  $A4 unused, $A5 DOS type 'A'

Directory sectors (chain starting 18/1): bytes 0-1 = next dir sector link,
then 8 entries of 32 bytes starting at byte 2. Entry layout relative to
entry start: +0 file type, +1 first track, +2 first sector, +3..+18 name,
+19 unused, +20/+21 replacement t/s, +22/+23 relative t/s, +24 unused,
+25/+26 file size in blocks (lo/hi), +27.. unused.
"""
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
PRG = REPO / 'org_prg'
OUT = REPO / 'analysis' / 'memory' / 'kennedy_approach.d64'

TRACK_SECTORS = [21] * 17 + [19] * 7 + [18] * 6 + [17] * 5  # tracks 1..35
assert sum(TRACK_SECTORS) == 683, sum(TRACK_SECTORS)

# Sectors per track cumulative start (sector index of track 1 sector 0 = 0)
TRACK_START = [0]
for n in TRACK_SECTORS:
    TRACK_START.append(TRACK_START[-1] + n)


def block_offset(t, s):
    return (TRACK_START[t - 1] + s) * 256


def to_petscii(name):
    out = []
    for ch in name.upper():
        b = ord(ch)
        if ch == ' ':
            out.append(0xA0)
        elif 0x21 <= b <= 0x5F:      # printable PETSCII range kept as-is
            out.append(b)
        else:
            out.append(b & 0xFF)
    return bytes(out[:16]).ljust(16, b'\xA0')


def main():
    # Files proven NOT to belong to Kennedy Approach (other games that were
    # on the same physical disk) — excluded from the KA working disk.
    NON_KA = {'STEALTH', 'STEALTH RATING', 'TRACK AND FIELD', 'TRACK & FIELD',
              'COPY-Q II', 'COPY-Q 2', 'AERGER', 'ATLANT FLIGHT', 'CHAOS',
              'GREG', 'JIMBUG1', 'LYDIA', 'LYDIA1', 'LYDIA I', 'YES',
              'BOOT', 'ACCESS CODE', '8', 'TRACK&FIELD'}

    files = []  # (name, data, filetype)
    for p in sorted(PRG.glob('*.PRG')):
        if p.stem.upper() not in NON_KA:
            files.append((p.stem.upper()[:16], p.read_bytes(), 0x82))  # PRG
    # SEQ files are part of the original disk image: keep them all.
    for p in sorted(PRG.glob('*.SEQ')):
        files.append((p.stem.upper()[:16], p.read_bytes(), 0x81))      # SEQ

    print(f'{len(files)} files to write')

    disk = bytearray(683 * 256)
    used = {18: {0}}  # BAM sector; directory sectors added below

    # allocation pool: sequential tracks excluding track 18
    free = [(t, s) for t in range(1, 36) if t != 18
            for s in range(TRACK_SECTORS[t - 1])]

    dir_sectors_needed = (len(files) + 7) // 8
    dir_sectors = [(18, s) for s in range(1, 1 + dir_sectors_needed)]
    for (t, s) in dir_sectors:
        used.setdefault(t, set()).add(s)

    entries = []  # (name, ftype, first_t, first_s, last_t, last_s, nblocks)

    for name, data, ftype in files:
        if not data:
            data = b'\x00'
        blocks = [data[i:i + 254] for i in range(0, len(data), 254)]
        if len(blocks) > len(free):
            print(f'ERROR: disk full at {name}', file=sys.stderr)
            sys.exit(1)
        chain = [free.pop(0) for _ in blocks]
        for (t, s) in chain:
            used.setdefault(t, set()).add(s)
        for bi, (t, s) in enumerate(chain):
            off = block_offset(t, s)
            payload = blocks[bi]
            if bi < len(chain) - 1:
                nt, ns = chain[bi + 1]
                disk[off] = nt
                disk[off + 1] = ns
            else:
                # last block: track byte 0, sector byte = offset of last
                # data byte in this sector (payload starts at byte 2)
                disk[off] = 0
                disk[off + 1] = (len(payload) + 1) & 0xFF
            disk[off + 2:off + 2 + len(payload)] = payload
        ft, fs = chain[0]
        lt, ls = chain[-1]
        entries.append((name, ftype, ft, fs, lt, ls, len(chain)))
        print(f'  {name:<16} {len(chain):>3} blocks -> T{ft}/S{fs}')

    # --- directory chain sectors ---
    for di, (dt, ds) in enumerate(dir_sectors):
        base = block_offset(dt, ds)
        if di + 1 < len(dir_sectors):
            nt, ns = dir_sectors[di + 1]
            disk[base] = nt
            disk[base + 1] = ns
        else:
            disk[base] = 0
            disk[base + 1] = 0
        for ei in range(8):
            idx = di * 8 + ei
            if idx >= len(entries):
                break
            name, ftype, ft, fs, lt, ls, size = entries[idx]
            e = base + 2 + ei * 32

            def put(off, val):
                if e + off < base + 256:
                    disk[e + off] = val

            put(0, ftype)
            put(1, ft)
            put(2, fs)
            for k, b in enumerate(to_petscii(name)):
                put(3 + k, b)
            put(20, 0)          # replacement track
            put(21, 0)          # replacement sector
            put(22, 0)          # relative track
            put(23, 0)          # relative sector
            put(28, size & 0xFF)
            put(29, (size >> 8) & 0xFF)

    # --- BAM (18/0) ---
    # Per-track entry (4 bytes at $04+4*(t-1)): [0]=free sector count,
    # [1..3]=allocation bitmap (bit set = free). $02 = DOS type 'A'.
    bam = bytearray(256)
    bam[0] = 18
    bam[1] = 1
    bam[2] = 0x41  # 'A'
    bam[3] = 0
    bits_off = 4
    for t in range(1, 36):
        n = TRACK_SECTORS[t - 1]
        used_t = used.get(t, set())
        b = bytearray(3)
        free_cnt = 0
        for s in range(n):
            if s not in used_t:
                b[s // 8] |= (1 << (s % 8))
                free_cnt += 1
        bam[bits_off] = free_cnt & 0xFF
        bam[bits_off + 1:bits_off + 4] = b
        bits_off += 4
    bam[0x90:0x90 + 16] = to_petscii('KENNEDY APPROACH')
    bam[0xA0] = 0xA0
    bam[0xA1] = 0xA0
    bam[0xA2:0xA4] = b'KA'
    bam[0xA4] = 0xA0
    bam[0xA5] = ord('2')
    bam[0xA6] = ord('A')
    bam[0xA7:0xAB] = b'\xA0\xA0\xA0\xA0'
    boff = block_offset(18, 0)
    disk[boff:boff + 256] = bam

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_bytes(disk)
    print(f'wrote {OUT} ({len(disk)} bytes)')


if __name__ == '__main__':
    main()
