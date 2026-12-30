# KA_BOOT — booting Kennedy Approach in VC64Core (real hardware emulation)

`tools/ka_boot.cpp` is a headless driver for VirtualC64 **5.3.1**
(`libVC64Core.a`). It boots the game from a reconstructed D64 image using
**genuine C64 ROMs** and captures screenshots + full RAM / color-RAM / VIC
state at each phase. This produced the definitive live assets in
`analysis/render/ka_title_live.png`, `ka_options_live.png` and
`analysis/memory/ka_boot1/`.

## ROMs (in `analysis/memory/`)

| file | use | source |
|------|-----|--------|
| `c64basic.rom` (8 KB) | BASIC `$A000` | VICE dumps (`c64basic.h`) via slajerek/RetroDebugger |
| `c64kernal.rom` (8 KB) | KERNAL `$E000` | VICE dumps (`c64kernal.h`) |
| `c64chargen.rom` (4 KB) | CHAR `$D000` | VICE dumps (`c64chargen.h`) |
| `dos1541.rom` (16 KB) | drive 1541 DOS | VICE dumps (`drivedos1541.h`), md5 `a0ce8439d1b8dcf2e1430461f7233a72` |

The 1541 DOS ROM is **mandatory**: without it the drive CPU executes garbage
and jams the whole emulator (`Msg::CPU_JAMMED`, frame stays 0). The MEGA65
OpenROMs also work for booting but their BASIC rejects a token used by
`F.PRG` line 2 ("NOT IMPLEMENTED ERROR IN 2"), so use the genuine ROMs.

## Disk image

Build with `tools/make_ka_d64.py` → `analysis/memory/kennedy_approach.d64`
(174848 bytes, 683 sectors). Contains all KA PRGs under their **bare**
directory names (`F`, `G1`, … — no `.PRG` extension; the game loads files by
bare name, e.g. `LOAD"L",8,1`) plus the original SEQ files
(`----------------.SEQ`, `STEALTH RATING.SEQ`).

## Boot sequence performed by the driver

1. Flash ROMs, `launch`, `powerOn`, `run`, insert D64 (`drive8.insertMedia`).
2. Type (scan-safe, `KeyboardAPI::press(key,delay,duration)`, lowercase
   letters only — uppercase letters in the typed string would add SHIFT and
   produce graphics glyphs):
   `load "f",8,1` ↵
3. Warp 3 s (disk load), back to native speed.
4. `F.PRG` has a 7-byte prefix before its first BASIC line (first real line
   at `$0808`); with the genuine BASIC the driver points TXTTAB there:
   `poke43,8:poke44,8` ↵ then `run` ↵.
   (`F` then loads `L`→`$3800`, `R`→`$D800`, `H`→`$0400`, sets
   `$D018=30`, loads and runs `G`.)
5. Native speed ~12 s → title screen dumps; warp 20 s → `G` loads the rest
   (`I,K,T,X,S,Q,M,P,O,N,J,W,6,V,Y,Z`) → OPTIONS menu dumps.

Warp note: `warpOn(1)` — source 0 is reserved for `config.warpMode` and
throws.

## Build

```bash
# VC64Core 5.3.1 somewhere, e.g. /tmp/vc64v53/Core with libVC64Core.a built
INC=$(find /tmp/vc64v53/Core -type d -not -path "*CMakeFiles*" | sed 's/^/-I/' | tr '\n' ' ')
g++ -std=c++20 -O1 $INC tools/ka_boot.cpp \
  /tmp/vc64v53/Core/libVC64Core.a \
  /tmp/vc64v53/Core/ThirdParty/liblz4.a \
  /tmp/vc64v53/Core/Components/SID/resid/libresid.a \
  -lpthread -o ka_boot
./ka_boot /tmp/ka_run > /tmp/ka_log.txt 2>&1   # never pipe to head (SIGPIPE)
```

Output per dump `i`: `ram_XX.bin` (64 KB C64 RAM), `color_XX.bin` (1 KB
color RAM at `$D800`), `vic_XX.json` (VIC registers + sprite info),
`drieram_XX.bin` (drive DOS RAM), `shot_XX.raw` (520×312 RGBA texture;
convert with any RGBA→PNG script).

## Captured states (run 1)

- dump 0: `LOADING KENNEDY APPROACH...` (charset `$3800` already set)
- dump 1: title screen (`$0400` screen codes + `L` charset + `R` colors)
- dumps 2–7: OPTIONS menu (bank 3: screen `$CC00`, charset `$E000`,
  `ctrl1=155`, bg `[12,1,2,3]`)

## Wersja taśmowa (KENNEDYtape.prg) — boot bez dysku

`tools/ka_boot_tape.cpp` (wariant `ka_boot.cpp`): payload `tape_prg/KENNEDYtape.prg`
wrzuca wprost do RAM pod $0801 i wpisuje `sys2061`. Loader taśmowy sam
dekompresuje wszystkie części z pliku i startuje grę (Atlanta) — bez D64
i bez DOS ROM w ścieżce gry. Build/run jak `ka_boot`, outdir np. `/tmp/ka_tape1`:
dumps 0/1 = mapa w grze, dump 2 = EVALUATION (po crashach bez sterowania).
Dumpy zarchiwizowane w `analysis/memory/ka_tape1/`.
