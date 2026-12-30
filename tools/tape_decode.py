#!/usr/bin/env python3
"""
tape_decode.py — sequential guided decode of KENNEDYtape.prg stream.

Stream grammar (empirical): literal bytes, run tokens [A][count][value]
(A = per-block escape/page byte), and single marker bytes [A] consumed
at output page boundaries. Guided alignment (difflib) between a disk
part plaintext and its tape segment yields the token/marker layout;
reconstruction walks the ops to recover the tape version of the part
and lists every byte that is NOT explained by the token grammar
(candidate cracker patches).

Segments are bounded by consecutive anchors; slack between a part's
stream end and the next anchor is searched for further parts.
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


def walk(pay, seg, ops, loadaddr):
    """Reconstruct tape version of pay from seg via ops.

    Returns (reconstructed_bytes, patches, stream_end_j).
    patches: list of (plain_off, kind, plain_bytes, tape_bytes).
    """
    out = bytearray()
    patches = []
    stream_end = 0
    for tag, i1, i2, j1, j2 in ops:
        tb = seg[j1:j2]
        pb = pay[i1:i2]
        if tag == 'equal':
            out += tb
            stream_end = j2
        elif tag == 'insert':
            # marker/token-fragment bytes: consumed, no output.
            # (aligner may split a token [A][cnt] here; the value byte
            #  is emitted by the following eq/replace handling)
            stream_end = j2
            if len(tb) > 2:
                patches.append((i1, 'insert>2', b'', tb))
        elif tag == 'replace' and len(tb) == 2:
            A, cnt = tb
            val = None
            for cand in (pay[i2] if i2 < len(pay) else None,
                         pay[i1 - 1] if i1 > 0 else None):
                if cand is not None and pb == bytes([cand]) * len(pb):
                    val = cand
                    break
            if val is not None and len(pb) in (cnt - 1, cnt, cnt + 1):
                out += bytes([val]) * len(pb)   # token-explained
            else:
                out += tb[:len(pb)] if len(tb) >= len(pb) else pb
                patches.append((i1, 'replace', pb, tb))
            stream_end = j2
        elif tag == 'delete':
            out += pb
            patches.append((i1, 'delete', pb, b''))
        else:  # replace with len != 2, or other
            out += tb[:len(pb)] if len(tb) >= len(pb) else pb
            patches.append((i1, tag, pb, tb))
            stream_end = j2
    return bytes(out), patches, stream_end


def align_score(pay, seg, loadaddr):
    if len(seg) < 32:
        return -1, None
    sm = difflib.SequenceMatcher(a=pay, b=seg, autojunk=False)
    rec, patches, send = walk(pay, seg, sm.get_opcodes(), loadaddr)
    if len(rec) != len(pay):
        return -1, None
    same = sum(1 for a, b in zip(rec, pay) if a == b)
    return same / len(pay), (rec, patches, send)


def main():
    tape = TAPE.read_bytes()[2:]
    parts = {}
    for fn in sorted(os.listdir(ORG)):
        la, pay = load_prg(ORG / fn)
        if la is not None and len(pay) >= 16:
            parts[fn] = (la, pay)

    anchors = {}
    for fn, (la, pay) in parts.items():
        i = tape.find(pay[:32])
        if i < 0:
            i = tape.find(pay[:16])
        if i >= 0:
            anchors[fn] = i
    ordered = sorted(anchors.items(), key=lambda kv: kv[1])
    # drop spurious tiny parts anchored inside head region by collision:
    # keep only anchors whose part is the longest at that offset cluster
    print('anchors:', {k: hex(v) for k, v in ordered})

    print('\n== sequential walk of anchored parts ==')
    slacks = []
    prev_stream_end = 0
    for idx, (fn, a) in enumerate(ordered):
        la, pay = parts[fn]
        nxt = ordered[idx + 1][1] if idx + 1 < len(ordered) else len(tape)
        seg = tape[a:nxt]
        sm = difflib.SequenceMatcher(a=pay, b=seg, autojunk=False)
        rec, patches, send = walk(pay, seg, sm.get_opcodes(), la)
        same = sum(1 for x, y in zip(rec, pay) if x == y) if len(rec) == len(pay) else -1
        print(f'{fn}: anchor=${a+0x801:05X} stream_len={send} '
              f'rec_same={same}/{len(pay)} patches={len(patches)}')
        for off, kind, pb, tb in patches[:8]:
            print(f'   patch @{off} addr=${la+off:04X} {kind} plain={pb.hex()[:32]} tape={tb.hex()[:32]}')
        if a > prev_stream_end:
            slacks.append((prev_stream_end, a, f'before {fn}'))
        prev_stream_end = a + send
    if prev_stream_end < len(tape):
        slacks.append((prev_stream_end, len(tape), 'tail'))

    print('\n== slacks ==')
    for a, b, label in slacks:
        print(f' tape[${a+0x801:05X}..${b+0x801:05X}) {b-a}B {label}')

    print('\n== search unanchored parts in slacks ==')
    anchored = set(anchors)
    for fn, (la, pay) in sorted(parts.items()):
        if fn in anchored:
            continue
        best = (0, None)
        for a, b, label in slacks:
            score, res = align_score(pay, tape[a:b], la)
            if score > best[0]:
                best = (score, (a, b, label, res))
        if best[1]:
            s, (a, b, label, res) = best
            rec, patches, send = res
            print(f'{fn}: score={s:.3f} in slack tape[${a+0x801:05X}..${b+0x801:05X}) '
                  f'({label}) stream_len={send} patches={len(patches)}')
            for off, kind, pb, tb in patches[:5]:
                print(f'   patch @{off} addr=${la+off:04X} {kind} plain={pb.hex()[:24]} tape={tb.hex()[:24]}')
        else:
            print(f'{fn}: no match')


if __name__ == '__main__':
    main()
