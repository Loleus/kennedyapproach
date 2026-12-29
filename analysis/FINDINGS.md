# Kennedy Approach — ANALIZA WŁASCIWA (na zweryfikowanych ASM)

Data: 2026-12-29. Wszystkie poniższe wnioski pochodzą WYŁĄCZNIE z plików
`analysis/*.asm`, z których każdy jest zweryfikowany bajt-w-bajt z `org_prg/*.PRG`
(`tools/verify_asm_coverage.py`: 47/47 OK, zero `???`).

## Struktura dysku gry (potwierdzona z loaderów + dekodowanych BASIC)

**F.PRG** (BASIC) — loader 1: L, R, H, G; $D018=30 (charset $3800 L, ekran $0400 H)
**G.PRG** (BASIC) — loader 2 (`-SET UP MEMORY AND LOAD CODE-`):
- SYS I.PRG helpers: SB=$8025, MVB=$8048 (move), BMVB=$806E, KERNEL=$809B (LOAD
  wrapper), CALL=$80D4, M64K=$80EE (fill $D000-$D7FF)
- RR=255 → LOAD pod adres z nagłówka pliku; RR=0 → LOAD pod adres BF
- kolejność: I, K, T, X($5000), S(**$C800**), Q, M(**$5992**), P(**$FF40**),
  P(**$7F40**), O(**$5EFC**), N, J(**$9800**), W, 6
- potem: V($6000), Y($4C00), Z($5000 → MVB → **$D800 kolory menu**)
- video: $D011=$AB (ECM), bank1 ($DD00 OR 2), $D018=56 (ekran $4C00, charset
  $6000 = V block0)

**6.PRG** (BASIC 6551B) — **GŁÓWNY PROGRAM GRY**:
- SKILLS: TRAINEE/GRAVEYARD/AFTERNOON/MORNING/PRIME TIME
- lotniska: ATLANTA, DALLAS-FT.WORTH, DENVER, WASHINGTON D.C., NEW YORK
- MAIN=$2300 (W.PRG) przez USR(); SVAR=$8660 (tablica zmiennych BASIC↔silnik)
- per lotnisko M: `F$=CHR$(M+48)` → **1-5.PRG → $E000 → M64K → $D800 = tablica
  KOLORÓW radaru**; `F$=CHR$(M+64)` → A-E.PRG = tablice parametrów ($95A0)
- gra: $D011=$3B (ECM ON), menu: $D016=$C8 (MCM), bg/border=$0C
- ACCESS CODE weryfikowany z tekstu; REPLAY: U.PRG (demo na $C580)


## Mapa plików (rola ustalona z kodu i danych)

| Plik | Adres | Rola (dowód) |
|------|-------|--------------|
| F | $0801 | loader 1 (L,R,H,G) — tekst "LOADING KENNEDY APPROACH..." |
| G | $0801 | loader 2 (reszta) — bank 3, ekran $CC00, charset $C000 |
| ACCESS CODE | $0801 | kody dostępu: DME,VOR,ATC,FAR,IAP,GCA,FSS,HAT,VFR,STAR,SID... |
| 8 | $0801 | narzędzie dyskowe "ACTUAL I.D. CHECKER" (nie gra) |
| 6 | $0801 | BASIC: kod gry + tekst lotnisk **"ATLANTA,DALLAS-FT.WORTH,DENVER, WASHINGTON D.C., NEW YORK"** ($09F6) |
| L | $3800 | **font tekstowy 2048B** (tytułowy + litery; $D018=30) |
| 1-5 | $4800→$E000→$D800 | **tablice KOLORÓW radaru per lotnisko** (1000B użyte) |
| Y | $4C00 | **ekran menu** (bank1, charset V0, kolory Z) |
| P | $4000 | **sprite'y 2×64B** (ramka blipu 20×7), ładowany na $7F40 i $FF40 |
| S | $C800 | **szablon ekranu radaru** (silnik kopiuje do $CC00) |
| Z | $5000 | **kolory menu** (MVB $5000→$D800) |
| M | $5992 | **animacja ping radaru: 22 klatki × 63B** |
| O | $5EFC | **4 sprite'y × 63B** |
| V | $6000 | **charset menu ($6000, idx4) + strony tekstowe** |
| J | $9800 | silnik dodatkowy |
| X | $5000 | init ekranu ($D011=$2B, bg $06/$0E/$04) — nadpisywany przez Z |
| K | $86E0 | **driver sprite'ów** + double-buffer bank1↔bank3 ($DD00 EOR 2) |
| N | $C000 | **charset radaru** (bank3, 208 znaków) |
| A-E | $95A0 | **tablice parametrów lotnisk** (patchowane POKE z 6.PRG) |
| U | $C580 | dane DEMO |
| I | $8000 | helpery: SB/MVB/BMVB/KERNEL/CALL/M64K |
| W | $2300 | **silnik gry**: init sprite'ów ($D015,$D010,$D017,$D01B,$D01C,$D01D,$D027 kolory, wskaźniki $CFF8,Y!), mini-interpreter tablic $97xx (G1) |
| R | $D800 | **RAM kolorów 1024B** ($0C = szary — radar) |
| H | $0400 | **ekran tytułowy** 1024B (screencodes $80-$F1 = wielki font tytułowy) |
| Q | $02A7 | tablica 89B (dane) |
| G1 | $973A | tablice interpretera W (75B) |
| I | $8000 | loader stub (256B) |
| STEALTH, TRACK & FIELD, COPY-Q II, AERGER, ATLANT FLIGHT, CHAOS, GREG, JIMBUG1, LYDIA*, U, YES, A-E, BOOT | różne | **NIE-KA** (cured disk full of other programs / tools) |

## Renderowania (analysis/render/)

- `H_screen.png` — **EKRAN TYTUŁOWY 1:1** ("KENNEDY APPROACH" by ANDY HOLLIS,
  MicroProse 1985) przez font L — PIXEL PERFECT
- `S_radar_screen.png` — ekran radaru (woda/pasy) przez charset N
- `Y_screen.png`, `N_self_screen.png`, `V_*_screen.png` — ekrany tekstowe
- `L_font_charset.png`, `airport_1..5_charset.png`, `N_charset...`,
  `Z_a/b_charset.png`, `V_0..3_charset.png` — wszystkie zestawy znaków
- `P_sprites.png` (blip), `M_ping_sprites.png` (22 klatki ping), `O_sprites.png`
- `ka_assets.json` — indeks zasobów

## Narzędzia (tools/, działają na ASM)

- `disasm_prg.py` — deasembler 256/256 opcode'ów (fixed 0xF6 DEC, end-of-data .BYTE)
- `verify_asm_coverage.py` — niezależna weryfikacja 1:1 ASM↔PRG
- `scan_asm_graphics.py` — skan VIC/SID/sprite-rejestrów per plik
- `scan_asm_xrefs.py` — mapa referencji międzyplikowych
- `extract_asm_strings.py` — teksty PETSCII z adresami
- `render_asm_data.py`, `render_ka_screens.py` — renderery PNG/ASCII

## Wniosek

Gra jest W CAŁOŚCI character-based (brak klasycznych sprite'ów samolotów —
samoloty to znaki z charsetów 1-5/N + blipy ping z M i ramki z P).
Droga do pixel-perfect portu: charsety (L, N, 1-5, Z, V) + ekrany (H, Y, S,
V) + kolory (R) + animacje (M, P) + teksty (T, 6) — wszystkie już wyekstrahowane
i renderowalne. Kolejny krok: pipeline danych do `game/src/data/`.
