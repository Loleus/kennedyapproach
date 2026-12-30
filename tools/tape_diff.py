#!/usr/bin/env python3
"""
tape_diff.py — tape-vs-disk diff for KENNEDYtape.prg.

The tape file stores game parts in a stream with RLE tokens:
  token  [A][count][value]  -> value x count     (A = page marker byte)
  marker [A]                -> nothing (at output page boundaries $xx00)
  literal byte              -> itself
This grammar was reverse-engineered from guided alignments of the disk
parts W/J/K/6/O against the tape stream (see analysis/FINDINGS.md).

Script:
  1. Guided-aligns each anchored disk part against the tape stream and
     verifies every diff is explained by the token grammar above.
     Unexplained ops are candidate cracker patches.
  2. Diffs live RAM (tape boot vs disk boot, same Atlanta scenario)
     in the code regions W/J/K to find runtime patches.
  3. Maps unclaimed tape-stream gaps and tries to match disk parts
     (charsets L/V/1-5, screens H/Y/R/S, ...) against them.

Usage: python3 tools/tape_diff.py
"""
import difflib
import os
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TAPE = ROOT / 'tape_prg/KENNEDYtape.prg'
ORG = ROOT / 'org_prg'


def load_prg(p):
    d = Path(p).read_bytes()
    if len(d) < 2:
        return None, d
    return d[0] | d[1] << 8, d[2:]


def guided_align(name, tape, orgpay):
    """Align disk plaintext vs tape stream segment anchored at first hit."""
    anchor = tape.find(orgpay[:32])
    if anchor < 0:
        anchor = tape.find(orgpay[:16])
    if anchor < 0:
        return None
    seg = tape[anchor:anchor + len(orgpay) + 8192]
    sm = difflib.SequenceMatcher(a=orgpay, b=seg, autojunk=False)
    return anchor, seg, sm.get_opcodes()


def verify_tokens(name, orgpay, seg, ops, loadaddr):
    """Check each non-eq op against token grammar. Return unexplained ops."""
    bad = []
    ntok = nmark = 0
    for tag, i1, i2, j1, j2 in ops:
        if tag == 'equal':
            continue
        tb = seg[j1:j2]
        pb = orgpay[i1:i2]
        if tag == 'insert' and len(tb) == 1:
            # page marker: output address must be page-aligned
            if (loadaddr + i1) & 0xFF == 0:
                nmark += 1
                continue
            bad.append((tag, i1, i2, j1, j2, 'insert not at page boundary'))
            continue
        if tag == 'replace' and len(tb) == 2:
            # [A][count] + value byte shared with following eq byte
            A, cnt = tb
            val = orgpay[i2] if i2 < len(orgpay) else None
            if val is not None and pb == bytes([val]) * (cnt - 1) and \
                    orgpay[i2] == val:
                ntok += 1
                continue
            bad.append((tag, i1, i2, j1, j2,
                        f'token [{A:02X}][{cnt:02X}] plain={pb.hex()}'))
            continue
        bad.append((tag, i1, i2, j1, j2, f'plain={pb.hex()[:40]} tape={tb.hex()[:40]}'))
    return ntok, nmark, bad


def main():
    tape = TAPE.read_bytes()[2:]
    parts = {}
    for fn in sorted(os.listdir(ORG)):
        la, pay = load_prg(ORG / fn)
        if la is not None and len(pay) >= 16:
            parts[fn] = (la, pay)

    print('== 1. Guided alignment (disk part vs tape stream) ==')
    claimed = []  # (tape_start, tape_end, name)
    for name in ('W.PRG', 'J.PRG', 'K.PRG', '6.PRG', 'O.PRG', 'P.PRG', 'M.PRG'):
        la, pay = parts[name]
        res = guided_align(name, tape, pay)
        if not res:
            print(f'{name}: NO ANCHOR')
            continue
        anchor, seg, ops = res
        ntok, nmark, bad = verify_tokens(name, pay, seg, ops, la)
        # tape segment end: last eq op end mapped back
        end = anchor
        for tag, i1, i2, j1, j2 in ops:
            if tag == 'equal':
                end = anchor + j2
        claimed.append((anchor, end, name))
        print(f'{name}: tape@${anchor+0x801:05X}..${end+0x801:05X} '
              f'tokens={ntok} markers={nmark} UNEXPLAINED={len(bad)}')
        for tag, i1, i2, j1, j2, why in bad[:15]:
            print(f'   ! {tag} part[{i1}:{i2}] (addr ${la+i1:04X}) {why}')
            c = max(0, i1 - 8)
            print(f'     plain ctx: {pay[c:i2+8].hex()}')

    print('\n== 2. RAM diffs (tape boot vs disk boot, Atlanta) ==')
    tram = ROOT / 'analysis/memory/ka_tape1/ram_00.bin'
    dram = ROOT / 'analysis/memory/ka_atlanta1/ram_02.bin'
    if tram.exists() and dram.exists():
        t = tram.read_bytes()
        d = dram.read_bytes()
        regions = [('W $2300-$47FF', 0x2300, 0x4800),
                   ('K $86E0-$93FF', 0x86E0, 0x9400),
                   ('J $9800-$BEFF', 0x9800, 0xBF00),
                   ('I $8000-$85FF', 0x8000, 0x8600)]
        for label, a, b in regions:
            diffs = [i for i in range(a, b) if t[i] != d[i]]
            print(f'{label}: {len(diffs)} diff bytes')
            # group consecutive
            groups = []
            for i in diffs:
                if groups and i == groups[-1][1] + 1:
                    groups[-1][1] = i
                else:
                    groups.append([i, i])
            for s, e in groups[:12]:
                print(f'   ${s:04X}-${e:04X} ({e-s+1}B) disk={d[s:e+1].hex()[:48]} '
                      f'tape={t[s:e+1].hex()[:48]}')

    print('\n== 3. Tape stream layout / gaps ==')
    claimed.sort()
    prev_end = 0
    for s, e, name in claimed:
        if s > prev_end:
            print(f' GAP tape[${prev_end+0x801:05X}..${s+0x801:05X}) {s-prev_end} B')
        print(f' {name}: tape[${s+0x801:05X}..${e+0x801:05X}) {e-s} B')
        prev_end = max(prev_end, e)
    print(f' GAP tape[${prev_end+0x801:05X}..${len(tape)+0x801:05X}) {len(tape)-prev_end} B (tail)')

    print('\n== 4. Match remaining disk parts against tape (anchor search) ==')
    for fn, (la, pay) in sorted(parts.items()):
        if fn in ('W.PRG', 'J.PRG', 'K.PRG', '6.PRG', 'O.PRG', 'P.PRG', 'M.PRG'):
            continue
        res = guided_align(fn, tape, pay)
        if res:
            anchor, seg, ops = res
            eq = sum(i2 - i1 for tag, i1, i2, j1, j2 in ops if tag == 'equal')
            print(f'{fn}: anchor tape@${anchor+0x801:05X} eq={eq}/{len(pay)} '
                  f'({eq/len(pay):.2f})')
        else:
            print(f'{fn}: no anchor')


if __name__ == '__main__':
    main()
