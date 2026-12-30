#!/usr/bin/env python3
"""
probe_essrig.py — re-capture ESS phrase streams by running the original
N.PRG driver ($C4CF dispatcher + $C087 IRQ handler chain) under LeanCPU
with manually injected CIA2 Timer-B NMIs (period 102 cycles, latch $65).
J.PRG relocated at $9800 (base $C56C=$00/$C56D=$98), as in the original
capture rig.  Voice pitch params per K $8D8B/$8D8D table:
  $81: $C56F=$00 $C571=$FF ;  $82: $C56F=$64 $C571=$FD.
Usage: python3 tools/probe_essrig.py check|gen
  check — reproduce phrases 0 for both voices, compare to essData.ts
  gen   — emit phrases 40..44 (both voices) as essData-style JSON lines
"""
import sys, json, base64
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from probe_blit import boot_cfg

REPO = Path(__file__).resolve().parent.parent
NBODY = (REPO / 'org_prg' / 'N.PRG').read_bytes()[2:]
JBODY = (REPO / 'org_prg' / 'J.PRG').read_bytes()[2:]
SENTINEL = 0xC700
PERIOD = 102
DBG = False


def capture(code, voice):
    cpu, _ = boot_cfg(1, 1, 0xFF)
    mem = cpu.mem
    mem[1] &= ~2  # dispatcher $C502 gates phrase start on $01 bit1==0
    mem[0xC000:0xC000 + len(NBODY)] = NBODY
    mem[0x9800:0x9800 + len(JBODY)] = JBODY
    mem[0xC56C] = 0x00
    mem[0xC56D] = 0x98
    if voice == 0:
        mem[0xC56F] = 0x00
        mem[0xC571] = 0xFF
    else:
        mem[0xC56F] = 0x64
        mem[0xC571] = 0xFD
    for a in range(0xA5, 0xB0):
        mem[a] = 0
    # wrap cpu.wr to log $D418 writes and CIA2 $DD0F/$DD06 writes
    writes = []
    orig_wr = cpu.wr

    def logged_wr(a, v):
        if a in (0xD418, 0xDD0F, 0xDD06, 0xDD07, 0xDD0D):
            writes.append((cpu.steps, a, v))
        return orig_wr(a, v)

    cpu.wr = logged_wr
    mem[SENTINEL] = 0x4C
    mem[SENTINEL + 1] = 0x00
    mem[SENTINEL + 2] = 0xC7
    cpu.push(SENTINEL >> 8)
    cpu.push(SENTINEL & 0xFF)
    cpu.A = code
    cpu.PC = 0xC4CF
    # run dispatcher to sentinel (timer start write $DD0F=$91 seen?)
    guard = 0
    while cpu.PC != SENTINEL and guard < 200_000:
        cpu.step()
        guard += 1
    started_at = None
    for s, a, v in writes:
        if a == 0xDD0F and (v & 1):
            started_at = s
            break
    if started_at is None:
        return None, f'no timer start (writes={[(hex(a),hex(v)) for _,a,v in writes[:8]]})'
    if DBG:
        st = {f'${a:04X}': f'{mem[a]:02X}' for a in
              list(range(0xA5, 0xB0)) + list(range(0xC56C, 0xC580))}
        print(f'  [state code={code} v{voice}]', ' '.join(f'{k}={v}' for k, v in st.items()))
    # inject NMIs every PERIOD cycles; sample $D418 after each handler
    stream = []
    guard = 0
    while guard < 40_000:
        target = cpu.steps + PERIOD
        while cpu.steps < target:
            cpu.step()
        # NMI dispatch: push PCH PCL P, vector $FFFA
        pushed_pc = cpu.PC
        sp0 = cpu.SP
        cpu.push(cpu.PC >> 8)
        cpu.push(cpu.PC & 0xFF)
        p = 0x20 | (0x04 if cpu.I else 0) | (0x02 if cpu.Z else 0) \
            | (0x01 if cpu.C else 0) | (0x08 if cpu.D else 0) \
            | (0x40 if cpu.V else 0) | (0x80 if cpu.N else 0)
        cpu.push(p)
        cpu.I = 1
        cpu.PC = mem[0xFFFA] | (mem[0xFFFB] << 8)
        hguard = 0
        while not (cpu.SP == sp0 and cpu.PC == pushed_pc) and hguard < 5_000:
            cpu.step()
            hguard += 1
        val = None
        for s, a, v in reversed(writes):
            if a == 0xD418:
                val = v
                break
        stream.append(val)
        guard += 1
        # stop? $DD0F written with bit0=0 after start (timer stopped)
        if any(s > started_at and a == 0xDD0F and not (v & 1) for s, a, v in writes):
            break
    return stream, f'ticks={len(stream)} started_at={started_at}'


def to_nibbles(stream):
    out = []
    last = 7
    for v in stream:
        if v is not None:
            last = v & 0xF
        out.append(last)
    return out


def pack(nib):
    raw = bytearray()
    for i in range(0, len(nib) - 1, 2):
        raw.append((nib[i] & 0xF) | ((nib[i + 1] & 0xF) << 4))
    if len(nib) % 2:
        raw.append(nib[-1] & 0xF)
    return base64.b64encode(bytes(raw)).decode()


if __name__ == '__main__':
    mode = sys.argv[1] if len(sys.argv) > 1 else 'check'
    if mode == 'check':
        import re
        src = (REPO / 'game' / 'src' / 'audio' / 'essData.ts').read_text()
        i0 = src.find('ESS_VOICE0')
        i1 = src.find('ESS_VOICE1')
        def phrases(seg):
            return [(int(m.group(1)), m.group(2)) for m in
                    re.finditer(r'\{\s*n:\s*(\d+),\s*b64:\s*"([^"]*)"', seg)]
        V0 = phrases(src[i0:i1])
        V1 = phrases(src[i1:])
        def nibbles(ph):
            n, b64 = ph
            raw = base64.b64decode(b64)
            out = []
            for b in raw:
                out.append(b & 0xF)
                out.append(b >> 4)
            return out[:n]
        for voice, V in ((0, V0), (1, V1)):
            stream, info = capture(0, voice)
            mine = to_nibbles(stream) if stream else []
            ref = nibbles(V[0])
            # find best alignment offset (trim leading ticks)
            best = None
            for off in range(0, 40):
                cand = mine[off:]
                m = sum(1 for a, b in zip(cand, ref) if a == b)
                L = min(len(cand), len(ref))
                if best is None or m > best[0]:
                    best = (m, off, L)
            print(f'voice{voice} phrase0: rig={len(mine)} ref={len(ref)} {info}')
            print(f'  best match {best[0]}/{best[2]} at offset {best[1]}')
            print(f'  rig head: {mine[best[1]:best[1]+16]}')
            print(f'  ref head: {ref[:16]}')
    elif mode == 'diag':
        globals()['DBG'] = True
        for code in (1, 39, 40, 42, 44):
            stream, info = capture(code, 0)
            nib = to_nibbles(stream) if stream else []
            ns = next((i for i, x in enumerate(nib) if x not in (7, 8)), None)
            print(f'code{code}: ticks={len(nib)} first-sound@{ns} {info}')
    elif mode == 'gen':
        out = {}
        for voice in (0, 1):
            out[f'v{voice}'] = {}
            for code in range(40, 45):
                stream, info = capture(code, voice)
                nib = to_nibbles(stream) if stream else []
                print(f'voice{voice} code{code}: ticks={len(nib)} {info}', file=sys.stderr)
                out[f'v{voice}'][code] = {'n': len(nib), 'b64': pack(nib)}
        Path('/tmp/essgen.json').write_text(json.dumps(out))
        print('wrote /tmp/essgen.json', file=sys.stderr)
