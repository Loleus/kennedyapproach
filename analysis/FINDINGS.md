# Kennedy Approach — ANALIZA WŁASCIWA (na zweryfikowanych ASM)

Data: 2026-12-29. Wszystkie poniższe wnioski pochodzą WYŁĄCZNIE z plików
`analysis/*.asm`, z których każdy jest zweryfikowany bajt-w-bajt z `org_prg/*.PRG`
(`tools/verify_asm_coverage.py`: 47/47 OK, zero `???`).

## Struktura dysku gry (potwierdzona z loaderów)

**F.PRG** (BASIC, $0801) — loader startowy:
- `"LOADING KENNEDY APPROACH..."`
- ładuje: L, R, H, G
- `POKE 53272,30` → **$D018=30 → charset $3800 (L.PRG), ekran $0400**

**G.PRG** (BASIC, $0801) — loader główny `-SET UP MEMORY AND LOAD CODE-`:
- ładuje: K, T, X, S, Q, M, P, O, N, J, W, 6, V, Y, Z
- `POKE 56576,252` → **VIC bank 3 ($C000-$FFFF)**
- `POKE 53272,56` → **$D018=56 → ekran $CC00, charset $C000 (N.PRG)**
- `POKE 53265,59` → włączony ekran, `53270,24` (scroll), `53280/53281,0` (czarny)

## Mapa plików (rola ustalona z kodu i danych)

| Plik | Adres | Rola (dowód) |
|------|-------|--------------|
| F | $0801 | loader 1 (L,R,H,G) — tekst "LOADING KENNEDY APPROACH..." |
| G | $0801 | loader 2 (reszta) — bank 3, ekran $CC00, charset $C000 |
| ACCESS CODE | $0801 | kody dostępu: DME,VOR,ATC,FAR,IAP,GCA,FSS,HAT,VFR,STAR,SID... |
| 8 | $0801 | narzędzie dyskowe "ACTUAL I.D. CHECKER" (nie gra) |
| 6 | $0801 | BASIC: kod gry + tekst lotnisk **"ATLANTA,DALLAS-FT.WORTH,DENVER, WASHINGTON D.C., NEW YORK"** ($09F6) |
| L | $3800 | **font tekstowy 2048B** (tytułowy + litery; $D018=30) |
| 1-5 | $4800 | **5 zestawów znaków lotnisk, po 2048B** (wykresy radaru, brzegi, pasy) |
| Y | $4C00 | **ekran menu** 1024B (screencodes) |
| P | $4000 | **sprite'y 2×64B**: blok0 = ramka blipu 20×7 px ($FFFFFF0/$C00030...) |
| S | $4000 | **ekran radaru** 1024B (woda, pasy startu) — przez charset N |
| Z | $4000 | **znaki linii/granic** 3072B (2× charset) |
| M | $6000 | **animacja ping radaru: 22 klatki × 63B** (rozszerzający się romb) |
| O | $6000 | **4 sprite'y × 63B** (paski ukośne) |
| V | $6000 | **ekrany tekstowe 8192B** (4×2048B; "JOHN F. KENNEDY", "CHANCE FAVORS THE PREPARED MIND.") |
| J | $5000 | silnik (9920B), wypełnia ekrany |
| X | $5000 | **init ekranu**: $D011=$2B, ekran $0400, charset $3800, bg $06, border $00, multimode $D022=$0E/$D023=$04 |
| T | $8100 | **teksty komend ATC**: TURN RIGHT/LEFT->, DESCEND->, CLIMB->, HOLD R./L. AT VOR,, CLEAR->LAND, CRASH, LANDING, EMERGENCY !, MINUTES FUEL !, SAY HEADING AND ALTITUDE, kursy 000/045/090/135/180/225/270/315/360 |
| K | $86E0 | **driver sprite'ów**: tablice $8630/$8631 (X/Y), zapis $D000/$D001 (SP0X/Y), maski MSB $D010, $D011 |
| N | $C000 | **charset radaru 1664B** (208 znaków: woda, fale, pasy, blipy) |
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
