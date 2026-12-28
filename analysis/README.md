# Kennedy Approach source-data inventory

This directory records source-level facts extracted from the original C64 files in `org_prg/`. It is intentionally separate from any future browser implementation.

## Generated artifacts

- `prg_inventory.json`: SHA-256, C64 load address, payload size, printable strings, and raw head bytes for every `.PRG`/`.SEQ` file.
- `prg_classification.json`: byte-frequency entropy and a rough 6502-opcode density estimate. These are triage signals, not proof of code vs data.

Regenerate with:

```sh
python3 tools/prg_inventory.py
python3 tools/classify_prgs.py
```

The disassembler is a deliberately small linear tool for inspecting known load ranges:

```sh
python3 tools/disasm_prg.py org_prg/K.PRG --start 0x86e0 --count 80
```

## Current source findings

The Kennedy loader is present as BASIC in `G.PRG` and `6.PRG`, with the initial message and screen setup in `F.PRG`. `G.PRG` identifies itself with `PLEASE DON'T STEAL THIS PROGRAM !`; this is a copy-protection message, not evidence that the game code itself is a cracktro. The separate `STEALTH.PRG` and `TRACK & FIELD.PRG` contain their own loaders and are currently treated as unrelated disk programs until a loader link is demonstrated.

`G.PRG` line 14000+ loads the following files by name, using a Kernal LOAD helper. `RR=255` requests the normal PRG header/load address; `RR=0` requests an absolute address supplied in `BF`.

| Loader call | File | Requested address | Extracted PRG header |
|---|---|---:|---:|
| `F$="K": SYS9000` | K.PRG | PRG header | `$86E0` |
| `F$="T": SYS9000` | T.PRG | PRG header | `$8100` |
| `F$="X": BF=20480: SYS9500` | X.PRG | `$5000` | `$5000` |
| `F$="S": BF=51200: SYS9500` | S.PRG | `$C800` | `$C800` |
| `F$="Q": SYS9000` | Q.PRG | PRG header | `$02A7` |
| `F$="M": BF=22930: SYS9500` | M.PRG | `$5992` | `$6000` |
| `F$="P": BF=65344: SYS9500` | P.PRG | `$FF40` | `$4000` |
| `F$="P": BF=32576: SYS9500` | P.PRG | `$7F40` | `$4000` |
| `F$="O": BF=24316: SYS9500` | O.PRG | `$5EFC` | `$6000` |
| `F$="N": SYS9000` | N.PRG | PRG header | `$C000` |
| `F$="J": BF=38912: SYS9500` | J.PRG | `$9800` | `$5000` |
| `F$="W": SYS9000` | W.PRG | PRG header | `$2300` |
| `F$="V": BF=24576: SYS9500` | V.PRG | `$6000` | `$6000` |
| `F$="Y": BF=19456: SYS9500` | Y.PRG | `$4C00` | `$4C00` |
| `F$="Z": BF=20480: SYS9500` | Z.PRG | `$5000` | `$4000` |

The requested-address mismatches for M, P, O, J and Z are important loader semantics: those files must be relocated by the loader and must not be interpreted only at their extracted PRG headers.

`G.PRG` line 14510 uses Kernal MVB (`SYS32840`) with source `$5000`, destination `$D800`, length 3 pages. This is a screen/color-memory setup operation and explains why X/Y/Z screen data are loaded before it.

`6.PRG` is the main career/menu BASIC program. Its decoded strings include five airports (`ATLANTA`, `DALLAS-FT.WORTH`, `DENVER`, `WASHINGTON,D.C.`, `NEW YORK`), five skill levels (`TRAINEE`, `GRAVEYARD`, `AFTERNOON`, `MORNING`, `PRIME TIME`), replay/demo handling, promotion/firing, salary and career totals, and the access-code flow. It also contains `BROKEN BY EAGLE SOFT!`, so the file combines game logic with a crack/protection banner; this must be documented rather than treated as gameplay text.

`T.PRG` is a mixed text/code block at `$8100-$85F5`. Its readable ATC messages include `TURN RIGHT->`, `TURN LEFT->`, `DESCEND->`, `CLIMB->`, `HOLD R. AT VOR`, `HOLD L. AT VOR`, `EMERGENCY`, `MINUTES FUEL`, and `SAY HEADING AND ALTITUDE`. These are direct source evidence for the gameplay instruction vocabulary.

## Files not yet classified as Kennedy code

`STEALTH.PRG`, `TRACK & FIELD.PRG`, `COPY-Q II.PRG`, `8.PRG`, `ACCESS CODE.PRG`, and the many `$C580` files have distinct loaders or disk-utility/crack content. They remain excluded from the Kennedy implementation until a concrete reference in the Kennedy boot chain is found.
