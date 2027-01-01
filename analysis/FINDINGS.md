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

## RUNTIME DIAGNOSTYCZNY (silnik uruchomiony!)

`tools/ka_cpu.py` + `tools/run_engine_diag.py`: W.PRG MAIN=$2300 na obrazie
`analysis/memory/ka_bank.bin` — **silnik działa** (30M kroków = nieskończona
pętla gry, 5008 zapisów ekranu, pełny stan VIC).

### Ostateczna mapa pamięci (potwierdzona URUCHOMIENIEM)

| Obszar | Zawartość (dowód: runtime) |
|--------|---------------------------|
| $0400/$0500 | ekrany tytułu (F) |
| $2300 | W.PRG = MAIN (USR z 6.PRG) |
| $4C00 | ekran menu (bank1, bufor B) |
| $5000 | X.PRG (init wideo $5901: $D011=$2B, $D016=$18, $D018=$38, $D021=$06, $D022=$0E, $D023=$04) — X wygrywa z Z (G przeładowuje) |
| $5992 / $5EFC | M (ping) / O (paski) |
| $6000 | V.PRG (menu charset + strony tekstowe) |
| $8100/$86E0 | T (teksty) / K (driver sprite) |
| $95A0 | A-E.PRG parametry lotnisk |
| $9800 | J.PRG dane mowy ESS (45 fraz: indeks 45×4 B + bloki sterujące + próbki; relokacja z $5000) |
| $C000 | N.PRG bufor próbek ESS; silnik mowy ESS od $C080 (API $C4CF przez $C080, odtwarzanie przez $D418 co tick CIA2 Timer A: latch $65=101 → 985248/102 ≈ 9659 Hz; handler nie pisze co tick — wartość trzymana, więc dump samych zapisów gra ~2× za szybko) |
| $C580 | U.PRG demo |
| **$C800-$CBFF** | **S.PRG = 16 DEFINICJI SPRITE'ÓW samolotów** (sloty $20-$2F) |
| $CC00 | ekran radaru (bank3, bufor A) — **generowany przez silnik** (5008 zapisów) |
| $CFF8/$4FF8 | wskaźniki sprite'ów (oba banki: `FD 2D 2C 20 24 24 28 28`) |
| $D800 | kolory (menu: Z; gra: runtime silnika) |
| $E000 | **1-5.PRG = charsety lotnisk** ($D018=$38 w bank3) |
| $FF40/$7F40 | P.PRG = blip-zaznaczenie (ptr $FD) |

### Stan VIC po 30M kroków (diag2.json)
- SPENA=$F9 (sprite'y 0,3,4,5,6,7), SPXMSB=$F8, SPYEXP=$06, BSPRI=$F8
- pozycje/kolory: spr0 blip FD (164,159) biały; spr3 $C800 (49,100); spr4/5 $C900
  (249,193)/(105,153) żółte = SAMOLOTY; spr6/7 $CA00 (130,194)/(194,194)
- MC0/MC1=$0B/$0C, kolory sprite'ów $D027-$D02E=$01/$07/$07/$03/$07/$07/$01/$01

### Korekty dekodowania (run 2, po diagnozie artefaktów)

1. **$D018 pola**: screen = bity 4-7, charset = bity 1-3. $D018=$38 → ekran
   $CC00, **charset $E000 = charsets lotnisk 1-5** (a nie $C000!). Charset
   menu (G, $D018=56) = **V blok 1 ($6800)**. Tytuł ($D018=30) = L ($3800) ✓.
2. **Silnik nadpisuje $E000 w runtime** (4319 bajtów): generuje glify HUD
   do charsetu — zegar "01:50:05", "HOU/HST" (Houston), "RUN", "FIX", "BST",
   linie HUD. NIE wolno renderować klatek ze statycznym charsetem z PRG.
3. **Sprite'y = LIVE RAM**: sloty samolotów ($C800/$C900/$CA00) silnik
   wypełnia przy spawnie. Live dump: $24 ($C900) = **sprite SAMOLOTU**
   (kadłub+skrzydła), $2C/$2D ($CB00/$CB40) = symbol VOR + **chmura burzowa**,
   $FD = ramka blipu P ✓. S.PRG = 16 slotów + szablony ($CB00-$CBFF pełne).
4. **MCM**: $D016=$18 (MCM ON). Kolor RAM bit3 = flaga MCM komórki;
   pary pikseli: 00=bg, 01=$D026, 10=$D025, 11=kolor&7. Radar KA ma
   charakterystyczne szerokie piksele — `game_frame_mcm.png` (render
   `tools/render_ka_frame.py`) odpowiada prawdziwej grafice gry.
5. **DEMО (DM=1, replay U.PRG)**: 40M kroków, sprite 1 ($CB40) aktywny
   (VOR/chmura), ka_live_demo.bin + diag_demo.json.

### Prawidłowe pary render
- TYTUŁ: H($0400) + L($3800) + kolory R($D800) — standard text (pixel-perfect)
- MENU: Y($4C00) + **V1**($6800) + kolory Z + ECM ($D011=$9B: glyph&$3F,
  tło z bitów 6/7 → $D021=$0C/$D022/$D023/$D024)
- GRA: live ekran $CC00 + **live** $E000 + live kolory + live sprite'y + MCM



## Wersja taśmowa — KENNEDYtape.prg (commit 31f84ae)

Plik istniał w historii repo (commit `31f84ae5b43ad61cefa786aece739cbe07d4afdf`,
"fds") jako `org_prg/KENNEDYtape.prg`; wyekstrahowany do `tape_prg/KENNEDYtape.prg`
(48713 B, md5 `f7282bb80702cea7efd1f26269bba271`). To **jednoplikowy rip z taśmy**
(wydanie "BROKEN BY EAGLE SOFT!" — ten sam napis jest w menu wersji dyskowej).

- Load addr $0801; BASIC stub: `10 SYS2061`. Loader pod $080D: SEI + maskowanie
  przerwań CIA, mapa RAM ($34→$01), relokacja własnego kodu z końca pliku
  ($C6xx) pod $0039 (skok do $008E/$0011), rozpakowanie nibbli kolorów
  $0A00→$D800, init SID, timery CIA, dekompresor bloków (JSR $0060 = pobierz
  bajt strumienia) kopiujący części gry pod docelowe adresy, start gry.
- Części dyskowe w pliku taśmy: W prawie dosłownie (prefiks 9216/9428 B),
  O w całości, J/K/6 prefiksty 2048/544/511 B (dalsze bajty poprawione przez
  crackera); charsety 1-5/L/V zapisane w postaci przekształconej (brak
  dosłownych trafień nawet 16 B).
- **Boot zweryfikowany w VC64** (driver `tools/ka_boot_tape.cpp`: payload
  w RAM pod $0801 + `SYS2061`, bez dysku): taśma sama dekompresuje się
  i startuje rozgrywkę (Atlanta). Dumpy: `analysis/memory/ka_tape1/`
  (ram_00 = mapa ATL w grze, ram_02 = EVALUATION/GAME OVER po crashach
  bez sterowania). RAM taśmy vs run dyskowy Atlanty: 86,4% bajtów
  identycznych (różnice = loader, tekst BASIC 6, patch'e kodu, stan ruchu).

## Renderer live — finalna semantyka (tools/render_live_frame.py)

Poprawki względem wcześniejszych hipotez (zweryfikowane piksel-w-piksel
przeciw screenshotom VC64; źródło: `VICIIDraw.cpp`):

1. **Nie ma sprzętowego reverse video** — indeks glifu to cały bajt ekranu
   (256 glifów; ECM maskuje do 6 bitów). Dawne `&0x7F + XOR $FF` było błędem.
2. Bank VIC: `((~$DD00)&3)<<14` (pole `bank` w vic.json jest błędne).
3. MULTICOLOR_TEXT gated per-komórka bit3 koloru; pary 00=$D021, 01=$D022,
   10=$D023, 11=color&7; komórki bez gate'a: fg=color&15.
4. MULTICOLOR_BITMAP: 00=$D021, 01=screen>>4, 10=screen&15, **11=color&15**.
5. Paleta: zebrana ze screenshotów VC64 (12 kolorów gry); 2/8/10/13 liczone
   formułą `Monitor::getColor` (PAL_8565, jasność 50/kontrast 100/nas. 50).
   Wynik walidacji (`analysis/render/live_check/v2/`): title/options/
   joboffers/access/eval/tape-eval = **1.0000**; ekrany radarowe
   0.9907–0.9994 (resztki = timing sprite'ów w chwili przechwycenia).

## Taśma — pełny rozpakowywacz i obraz RAM (rozwiązane)

Gramatyka strumienia (zweryfikowana bajt-w-bajt na sprzęcie):
- Strumień = payload taśmy od offsetu $04FF, 47432 B konsumowane do końca.
- 254 strony po 256 B ($0200-$FFFF), dekompresor w $0060/$008E (patrz wyżej).
- Na stronę tryb RAW (256 B verbatim) albo LIT: pierwszy pobrany bajt strony
  jest samomodyfikującym operandem `CMP` ($84) = bajt ucieczki (escape);
  tokeny `[esc][cnt][val]` (run cnt×val, cnt=0→257 obcinane na końcu strony),
  inaczej bajt dosłowny. Bajty $FF w danych są zwykłymi literałami.
- Przed główną pętlą loader pobiera 47 bajtów cienia VIC ($D000,Y).
- Reguła wyboru trybu strony w bloku PAGE ($008E) — rozwiązana: `ASL $DF`
  (init $02); gdy bit7 wypadnie (co 8 stron, pierwszy raz strona 6):
  `ROL $DF` + `DEC $97`. Ale zp $97 to ten sam bajt co operand instrukcji
  `LSR $FF` pod $0096 — `DEC $97` dekrementuje operand, więc wskaźnik
  kolejki trybów schodzi w dół strony zerowej: $FF,$FE,$FD,… (bajty kolejki
  leżą w ogonie bloku dekompresora, zp $E0-$FF). Bit0 kolejkowego bajtu:
  0=LIT, 1=RAW. Wierny symulator (`tools/tape_unpack.py`, naprawiony)
  odtwarza wszystkie 254 strony i zużywa strumień co do bajta (47432);
  empiryczne tryby: `analysis/memory/ka_tape1/tape_modes.bin`.
  (Droga empiryczna — beam-search + DFS + stitching `tools/tape_stitch.py`
  punktowany RAM-em bootu — dała ten sam obraz niezależnie.)
  Wynik: `analysis/memory/ka_tape1/tape_image.bin`
  (md5 `150cdf75e6e1fc7983205af68f25a1ef`) = RAM bootu taśmy poza 703 bajtami
  modyfikowanymi w runtime (rysowanie radaru w szablonach $6000/$E000,
  zmienne SVAR/rekordy, bufory głowy $0200).
- Układ obrazu: głowa tekst+kód $0200-$07FF ("00, OK,00,00"…), 6 $0801,
  W $2300, S $4800, wypełnienie $F4 $4C00-$4FFF, X $5000, M $5992, O $5EFC,
  szablon bitmapy radarowej $6000-$7FFF (druga kopia $E000-$FFFF),
  P $7F40, I $8000, T $8100, K $86E0, tabela rekordów $9400-$959F, A $95A0,
  J $9800, N $C000, dane sprite'ów $C700-$CFFF, L $D000, charset 1 $D800.
- Taśma NIE zawiera jako kopii dyskowych: V, charsetów 2-5, Y, Z, H, R,
  F, G, G1, BOOT, Q, U ani programów-imion. Ogon dyskowego 6.PRG
  (ładowanie z dysku) jest na taśmie zneutralizowany wypełnieniem $3A.
- Różnice taśma vs pliki dyskowe (obraz vs org_prg): W, J, S, X, M, O, P,
  L, 1 — bajt-w-bajt identyczne. I (8 B), T (8 B), K (11 B), N (4 B),
  A (15 B) — wyłącznie bajty inicjowane/self-patchowane w runtime
  (pliki dyskowe mają placeholdery $00; kod identyczny). 6.PRG: głowa
  [0:$1780] identyczna, ogon 436/535 B inny (wypełnienie $3A zamiast kodu
  ładowania z dysku). Części taśmowe można wyciąć z `tape_image.bin`
  pod adresami powyżej (np. 6.PRG-taśma ≠ dyskowy od $1F81).

## Ekran tytułowy z samolotem (bitmapa) + shell Locomotion (2026-12-28)

- `org_prg/V.PRG` (8192 B) to **pełnoekranowa bitmapa tytułowa** (duży
  odrzutowiec + wieża + tekst MICROPROSE PRESENTS / KENNEDY APPROACH /
  by ANDY HOLLIS © 1985), NIE charset menu. Pokazuje się krótko podczas
  ładowania pliku G z dysku (między tekstowym tytułowym a OPTIONS).
- Dokładny RAM ekranu złapany driverem `ka_hunt3` (polling bitu BMM
  w $D011, dump 99; `analysis/memory/ka_hunt3/`): bank1 ($4000),
  screen rel $0C00 ($4C00), bitmap rel $2000 ($6000 == ciało V.PRG co do
  bajta), ctrl1 $3B (BMM+MCM), ctrl2 $18, bg [0,1,2,3]. Render zgodny
  z klatką VC64 i z TS rendererem (0 różnic pikseli).
- Port przeglądarkowy przebudowany: **jeden ekran w stylu Locomotion** —
  canvas C64 w tle (tytuł z samolotem / radar), menu i HUD jako
  przeciągalne okna React; pełna obsługa myszą, **bez kodów dostępów
  i bez pisania**. Kody dostępów 1-16 zostają tylko jako fakt historyczny.

## Styl menu web — źródła (2026-12-28)

Menu portu przeglądarkowego przepisane na faktyczne klasy z dwóch
siostrzanych projektów autora (pobrane z GitHub, nie z pamięci):

- **Wozzle** (`Loleus/wozzle-c64` — `src/index.css`, `TitleOverlay.tsx`,
  `SettingsModal.tsx`, `C64BitmapText.tsx`): panel modala
  `rounded-xl border-2 border-[#706deb] bg-[#0b1021] p-4/6 max-w-lg
  max-h-[90dvh]` + `.options-scrollbar` (thumb `#2e2c9b`, track
  `#0b1021`); sekcje `rounded-lg border-slate-800 bg-[#060a14] p-2.5`;
  przyciski główne `border-slate-700 bg-[#050811] hover:bg-[#172c38]
  active:scale-[0.98]`; przyciski drugorzędne `border-[#426c72]
  bg-[#101e2a]`; zaznaczenie `border-[#edf171] bg-[#2e2c9b]`; mały
  przycisk jak CLOSE: `border-slate-700 bg-slate-800`; checkboxy
  `accent-[#706deb]`; tło strony `#05070d`; font `.font-pixel`
  (ui-monospace, 800, ls .08em); palety bitmap C64: teal
  `#245052/#83bfbd/#a2d0ce`, silver `#343e50/#b2bdce/#c5cedc`,
  muted `#293140/#788398/#919caf`.
- **Locomotion PWA** (`Loleus/locomotionpwa`, zbudowany CSS
  `assets/index-Bifh2hv_.css`): zmienne `--bg:#6d1703 --panel:#d6d3c1
  --panel2:#e79041 --ink:#6d1703 --dim:#373737 --accent:#c65a11
  --good:#51cd18`, font Chelsea Market; klasy `.wcard`
  (bg `#23594fc7`, radius 23px, max-w 520px), `.wbtn` (bg `#bbb`,
  hover `#e79041`), `.wopt` (wiersz opcji, `.sel` = bg panel2),
  `.toggle button.on`, `.wselBtn`, `.sidepanel` (krem 210px).

Kennedy (rekonstrukcja C64 jak Wozzle) używa systemu Wozzle 1:1
w `game/src/App.css`; tokeny Locomotion PWA zostają odnotowane
powyżej jako źródło alternatywne. Jedno okienko menu przed grą
(skill + lotniska + Demo/Replay + widoki Audio/Graphics w tym
samym panelu), natywne przyciski DOM, bez przeciągania.

## Menu = system Locomotion (decyzja autora, 2026-12-28)

Locomotion jest inspirowane Kennedy Approach, więc menu portu
używa systemu menu Locomotion PWA (`Loleus/locomotionpwa`:
`.wwrap`, `.wcard`, `.wopt`, `.wbtn`, `.wselBtn/.wlist`, `.toggle`,
`.wsub`, font Chelsea Market z `locomotionpwa/fonts`, skopiowany
do `game/public/fonts/`). Wcześniejszy wariant Wozzle cofnięty.
Opcje Audio (Sound, Volume+test, UI/Radio/Alarm sounds) i Graphics
(Fullscreen, Scale dropdown 960/1440/1920, Smooth scaling,
Scanlines) — pełne i działające, zapis w localStorage.

### Start zmiany gracza i tempo mowy (2026-12-28)

Batch startowy (sloty 0–3) w śladzie `ka_clk` to stan demo/replay.
W trybie gracza BASIC l940 wpisuje bajt 10=$FF (nieaktywny) do
wszystkich 26 slotów tuż przed `USR(MAIN)`, a blok tworzenia
lotów w W ($2303) jest bramkowany SVAR30=DM (czyli działa tylko
gdy DM=0). Gracz zaczyna z pustą pulą rekordów; loty pojawiają
się wyłącznie na tickach generatora (ATL S1: +64…+576 s = 9 lotów
w zmianie treningowej). Demo zachowuje batch ze śladu.

Mowa ESS: ekstrakcja z sygnaturą czasową ticków CIA2 (9659 Hz)
daje frazę 1 = 4350 ticków ≈ 0,45 s (wcześniejszy dump samych
zapisów $D418: 2210 próbek/9830 Hz = 0,22 s — tempo i wysokość
×~2 za szybkie). Współczynniki głosów $81/$82 liczone per fraza
z czasów ticków (v0 ≈ 1,08–1,15, v1 ≈ 1,07–1,31).

### Pudełko konfliktu i prędkość przelotowa (2026-12-28)

`$8D97` (K) buduje granice przez *self-modifying* operandy w `$8E03`;
zakresy to bajty danych przy `$8D8F..` = `17 00 18 00 17 00 18 00`
($17=23, $18=24), wysokość: `alt-15 .. alt+16` (górna wyłączna).
Przy Y=0 (wywołanie W `$3882`) konflikt to `|dB0|<=23, |dB1|<=23,
|dB2|<=15` (B2 = 62.5 ft/jednostkę, czyli ±937.5 ft); przy Y=1
(W `$3CA7/$3D32/$4068`) wywołujący najpierw zapisuje do SVAR
`$66/$68` wartości `$20/$28` = 32/40, więc pudełko to
`|dB0|<=32, |dB1|<=40`, alt `0..+15`. `$8E03` pomija rekordy
z bajtem 10 != 0 (rekordy w postoju przy bramie, ślad b10=$05)
i zwraca 2 przy dokładnym dopasowaniu b0/b1/b2 (samowiązanie).
Ślad `ka_clk` (ATL S1): po ~38 s postoju przy bramie obie klasy
(b4=3 LIGHT i b4=10 JET) lecą 0.5 jednostek b na sekundę zegarową
w przestrzeni b (JET na zachód 1.0 px/s = 0.5 j.b/s).

### CRT/MOS ze źródła repo (korekta, 2026-12-28)

Pełne ustawienia CRT i wybór MOS-a przepisane ze **źródeł**
`Loleus/LOCOMOTION` (`game/src/game/render/crtShader.ts`,
`crtPalette.ts`, `graphicsSettings.ts`, `audioSettings.ts`,
`storage.ts` — presety `CRT_MODE_DEFAULTS`, palety, tuning
shadera, fallback CSS), nie z buildu `locomotionpwa`. Port:
`game/src/port/crt.ts` (shader WebGL loco 1:1, osobny canvas
GL nad 2D jak `WozzleCrtOverlay`), profile MOS 6581-R2/R4/8580
w `sid.ts` (filtr + trim per profil).

### Pitch mowy i kolejka ESS; HOLD z myszy (2026-12-28)

Per-fraza `playbackRate` (poprzedni fix tempa) rozstrajał wysokość
każdej frazy o inny współczynnik ("roger", fraza 19, x1.23 —
zniekształcony). Właściwy model: głosy $81/$82 to dwa OSOBNE
strumienie ticków z przechwycenia drivera ($C56F/$C571 zmieniają
tylko powtarzanie ramek, nie próbki) — `essData.ts` trzyma teraz
`ESS_VOICE0`/`ESS_VOICE1` (po 40 fraz, 9659 Hz) odtwarzane na
`playbackRate = 1.0`. Fraza 19: 0.88 s ($81) / 0.80 s ($82).
Dodatkowo `playRadio()` nie flushował poprzedniej wiadomości:
komunikaty demo/readbacki układały się w kolejce WebAudio bez
końca (efekt "zapętlenia" syntezatora) — teraz każda nowa
wiadomość wywoływuje stop poprzedniej (semantyka kodu $80).

HOLD w oryginale nie ma przycisku: to wychylenie joystika w bok
(W `$31C2`, CIA1 $DC00) akumulowane do SVAR$18; przy |SVAR$18|>=8
(`$325D`) zatrzaskiwany jest SVAR$1E=signum (`$3274`), a puszczenie
FIRE buduje komunikat hold w `$2C0D` (frag "HOLD R./L. AT VOR,"
= 13+SVAR$1E + frazy 22/25). Podczas entry silnik rysuje glif
rekordinu kursora (slot 0, M.PRG entry 32 — gałąź $90E4 blitu
K `$902D`), nie strzałkę. Port: przytrzymana mysz w bok poza
martwą strefą akumuluje `stickHAcc` (~50/s); >=8 uzbraja HOLD
(ikona = entry 32, white-remap jak strzałki), zwolnienie myszy
transmituje hold (`enterHold` + `sayHolding`).

### HOLD: transmisja z wychylenia, nie z FIRE (korekta, 2026-12-28)

Poprawka semantyki z poprzedniego wpisu: w oryginale kołowanie
jest KONSEKUNCJĄ wychylenia joysticka — akumulacja SVAR$18 biegnie
przy każdym wychyleniu bocznym (ścieżka $31C2/$324B nie jest
bramkowana FIRE), a po przekroczeniu |8| rozk{u}az hold jest
nadawany OD RAZU (builder $2C0D), nie przy puszczeniu przycisku.
Akumulator NIE zeruje się przy neutralu (każda klatka dodaje
bieżące wychylenie, 0 przy środku); kasowany jest dopiero po
przekroczeniu progu. W $31E1 gałąź przy SVAR$1E!=0 przechodzi do
tego samego przetwarzania bez wychylenia — zatrzask trzyma do
następnego przeliczenia w $324B. Port: mysz — transmit w klatce
przekroczenia progu podczas przeciągania (puszczenie nie ponawia
ack); klawiatura — przytrzymane strzałki/A/D akumulują po 1 na
powtórzenie klawisza.

Bramy odlotów: losowanie z seeded RNG klasowało się na zachodnie
bramy (ATL S1: CHI, CHI, NOR) — wyglądało na "tylko starty, zawsze
w jedną stronę". Destynacja z rekordy $9400 nadal niezdekodowana;
port rotuje bramy po liście bramy boardu (deterministycznie,
bezpiecznie dla replay), więc odloty rozchodzą się po planszy od
pierwszego lotu.

### Mysz: blokada osi + HOLD; start zmiany z batch-em (korekta, 2026-12-28)

Dwie pomyłki z poprzednich wpisów, sprostowane po zgłoszeniach
użytkownika i ponownym odczycie W/BASIC:

1. Mysz jest analogowa, joystick cyfrowy: przeciąganie po przekątnej
   zmieniało wysokoś{ć} skokowo podczas samego celowania kursem.
   Port trzyma teraz blokadę dominującej osi na przeciągnięcie
   (pierwsza oś wiodąca 1.3x wygrywa, zwalniana w martwej strefie).
   HOLD z wychylenia (SVAR$18 w $324B dodaje wychylenie co cykl
   obsługi): krótkie wychylenie skręca, sustained tylko przy
   SKRAJNYM wychyleniu (|dx|>=28 poza 3 krokami kursu) ~1.1 s.
   Poprzednia wersja (50/s od dowolnego wychylenia) wyzwalała HOLD
   po 0.16 s każdego celowania kursem — kursu nie dało się obrać.

2. Start zmiany gracza NIE jest pusty. Twierdzenie z wpisu "Start
   zmiany gracza" (l940 byte10=$FF => pusty scope) było błędne
   wnioskiem: pula $9400 to timetable z rekordami aktywowanymi
   przez W przy ich czasie wejś{ć}cia; pierwsze rekordy (batch
   slotów 0-3: 3 GRD + 1 AIR EAST, jak w filmie demo) są na scope
   od pierwszej klatki — "czasem od razu są dwa". Wcześniejszy port
   opóźniał pierwszy lot o pełny interwał generatora (ATL S1: 64
   ticków ~= 74 s czasu rzeczywistego). Batch startowy dotyczy obu
   trybów; GEN_LIST jedzie dalej co genTickS od +genTickS.

### Audio: kolejka mowy, stop przy końcu zmiany, bez wymyślonych tonów (2026-12-28)

Zgłoszenie: syntezy się nakładają, dodatkowe dźwięki SID są
sztuczne, po skończonej karierze synteza gra dalej. Przyczyny:
(a) playRadio flush-ował poprzednią wiadomość przy każdym nowym
readbacku (demo/wheel) — fragmenty się ucięły i nakładały;
(b) tony portu (land chime, fanfare, crash slide, conflict beepy)
to osobne oscylatory nieobecne w radioSrcs — grały ponad mowę;
(c) endShift/exitDemo nigdy nie wołały sid.clear(), więc źródła
zaplanowane sekundy do przodu grały nad ekranem oceny.
Fix: kolejka jak ring $8E65 (append po końcu bieżącej, $80 na
początku = natychmiastowy stop, flush przy backlogu >12 s);
clear() zatrzymuje też tony/oscy (toneSrcs) i jest wołane w
endShift/exitDemo/enterMenu/startShift; melodyjne tony usunięte
(oryginał: tylko mowa + squelch $FF + ticki voice-2), tone()
generuje wąski impuls (PW ~6%) zamiast 50% square. Zweryfikowane
fałszywym AudioContext: append bez uciania, stop/$80 i clear
zatrzymują wszystkie źródła.

## 2026-12-28 (later): NO invented sounds, ONE voice, light start traffic

User rejected on three points: audible invented sounds, 3-4 speech voices overlapping at once, far too many aircraft at the airport.

- **Zero port-synthesised sound.** tone()/noise()/periodic-wave machinery deleted from sid.ts. move/confirm/deny/land/crash/conflict/fanfare/demoStart are silent no-ops. The only audio left is the paraphrased test (original ESS phrases via playRadio) and the ESS speech queue itself. The previous round's "narrow pulse ticks + crash noise" were still invented sounds -> gone.
- **One voice.** playRadio back to interrupt semantics: a new message stops the previous ($80 stop equivalent) instead of appending. 200 ms debounce drops same-instant double acks rather than chopping. Fake-AudioContext check: same-tick second message dropped, msg2 after 1 s interrupts msg1, no oscillators created by any UI/game beep entry point.
- **Lighter airport.** Player shifts seed GEN_INIT[0..1] only (one parked departure + one airborne arrival frame 0); the 4-slot batch is kept for the demo film replay. Why 2: original ATL S1 demo bag has 4, but 3 parked departures nose-to-tail read as overcrowded; user asked for far fewer. The timetable $9400[0..1] fields still make the first two pool entries exactly a GRD + AIR JET pair, so the truncation stays faithful to the traced first slots.
- Demo radar radio throttled 20 s -> 45 s so attract mode stays a single calm voice.

## 2026-12-28 (later still): de-invention pass — pool-order creation, fixed tick, no VOR glyph, ring speech queue

User: init/flow must match the C64; no invented rules; the VOR icon is invented and does not work.

- Generator/init: GEN_INIT batch (demo 4 / player 2) DELETED. Records enter in slot order on generator ticks (W $2303 + BASIC l932-940): none at construct, first record on the first tick, then one every 2*INT(160/DN) clock-s (timer reloaded from the spawn tick, so intervals are exact). DN rescale l934 implemented on the skill/airport condition (S>=4 or (S!=1 && M==3) -> DN=max(8,INT(2DN/3))); the $C582 timing bit is not modeled (no port equivalent). Remaining documented stand-ins: GEN_LIST order is the traced ATL S1 cycle applied to all airports; the per-record destination byte is still undecoded (departure gates rotate).
- Tick pace: the exponential airborne slowdown is DELETED (it was a fit to emulator trace medians = host load, not an original rule — the C64 loop is raster-synchronised). Fixed period 58 PAL frames = 58/50 s per clock-second (ka_clk base rate).
- HOLD/VOR glyph: CURSOR_WHITE stamping (M.PRG entry 32 = slot-0 cursor record glyph) removed from the command display. While commanding, the aircraft always shows the ARROW glyph; HOLD is carried by the strip text and the ESS speech, as in the original.
- Speech: interrupt+debounce replaced by the original K $8E65 ring semantics — messages are appended and spoken sequentially (one voice, never chopped/overlapping); a $80 code in the stream interrupts; a >10 s backlog drops the new message. Zero non-ESS sound unchanged.
- Demo autopilot inventions removed: the 1000 ft arrival layering at spawn and the 45 s radio throttle.
- Tests: check_audio AUDIO-OK (append timing exact, $80 interrupt, no sources from UI no-ops), check_mouse2 PASS (0 at construct -> GRD on tick 1; aim/hold/diag/vert/kbd unchanged), check_speech SPEECH-OK, diag_original_generator ALL PASS (168 checks; schedule and DN assertions updated to pool order + l934 rescale).

## 2026-12-28 (later still): true VOR glyph restored; full mouse stick (no axis lock)

User: restore the true VOR icon; full mouse control still bad; cannot circle (kołować).

- VOR icon: M.PRG entry 32 rendered and identified (filled diamond marker). It is now stamped (white-remapped CURSOR_WHITE) instead of the plane icon while an aircraft circles at the VOR (a.holding), and instead of the arrow while a HOLD command is armed under FIRE. The previous round's removal was wrong — the glyph is the original holding/VOR marker ($902D status patterns, $90E4 slot-0 blit).
- Mouse axis bug (root cause of "cannot circle"): the dominant-axis LOCK kept whichever axis led first for the whole drag, so a diagonal/vertical first move stranded the stick — a later sideways push never accumulated HOLD and altitude drifted. fireDrag now recomputes the dominant axis on every sample (1.3x lead switches immediately, near-diagonal hysteresis). Full control: axis can switch mid-drag without returning to the dead zone.
- HOLD accumulation: like the digital stick (SVAR$18 += per serve cycle), ANY sustained x-dominant deflection beyond the 6 px dead zone now counts at ~7/s (threshold 8 ~= 1.1 s), not only |dx|>=28. Quick flick = heading step; sustained push = HOLD latch (transmit at crossing, $2C0D).
- Circling verified headlessly (check_hold_circle): straight push, diagonal-first-then-sideways, and moderate 12 px push all enter HOLD with the hold radio codes; over 600 ticks the aircraft circles the fix (total rotation -540 deg, distance-to-fix 14..41 px after the join, still INBOUND holding at 5000 ft). Earlier CIRCLE-FAIL was a test artifact (second arrival spawned into the holder) plus the axis bug.
- Regressions: build OK; check_mouse2 PASS; check_speech SPEECH-OK; check_audio AUDIO-OK; diag_original_generator ALL PASS.

## 2026-12-28 (later still): player aircraft fly straight — no auto-corridor, no auto-hold

User: "czemu samoloty SAME skręcają na lotnisko?" (why do the planes turn to the airport by themselves?)

Cause: the port's default ROUTE mode auto-followed the corridor to the strip and auto-entered the hold oval at the route end. That is port invention: the engine record steers by heading byte (byte3) only — there is no route-steering and no auto-hold in the original. The demo film's corridor flight is its autopilot issuing continuous heading orders (hence the constant TURN radio traffic). Fix: player aircraft spawn in MANUAL and fly straight at their entry/ordered heading; they turn only on heading orders, climb/descend on altitude orders (which no longer imply corridor following), circle only on an explicit HOLD order (enterHold/seek-oval pursuit unchanged), and land only via landing guidance. resumeRoute likewise releases player aircraft to straight flight. ROUTE corridor following is retained ONLY as the demo autopilot stand-in. Consequence (original-like): unmanaged arrivals fly off the scope and count as bad exits (EX) — the player must vector them.
Tests: check_straight STRAIGHT-OK (200 ticks no orders: MANUAL, heading/line constant, no hold; heading order turns to cmdHd; altitude-only order climbs without corridor mode); check_hold_circle CIRCLE-OK; check_mouse2 no FAIL; SPEECH-OK; generator diag ALL PASS; build OK.

## 2026-12-28 (later still): demo-derived mechanics purged; timetable from the PLAYER dump

User: the demo is an initialized/hardcoded replay (DM, U.PRG film) and has nothing to do with player mechanics; throw out everything invented, mechanics/logic/generators from the C64 original only.

Deleted in this pass:
- enterT 38 clock-s entry dwell (measured on the ka_clk demo film).
- The whole demo autopilot: ROUTE corridor carrot steering, demo turn-ack radio, holder-landing sequence, autopilot landing engagement, "never clears departures" demo logic, and the demo oldest-record trim in spawn(). Demo mode is now the plain engine with no orders issued (the U.PRG film replay itself is not decoded; attract shows aircraft crossing straight).
- GEN_LIST demo-film schedule -> pool-slot order (kind/type) from the live PLAYER Atlanta dump ka_atlanta1 slots 1..17.
- CONCORDE (admitted port-only) and the dead TYPE_KTS export. Speed justification restated from the manual (JET 4 mi/min), not the demo trace fit.

Remaining documented approximations (not hidden):
- Per-record gate byte undecoded: arrivals enter via entryGate() extremes, departures rotate gates (spawn()).
- Callsigns from a seeded RNG (record callsign bytes b13/b14 undecoded).
- W $2303 literal translation pending: helpers decoded ($8B1D pop pair->$61/$62, $8D82/$8916 indirect via ($61)+$8660, $8AAF queue enqueue to $8600, $8726 top+=A, $8835 shift-left, $89FA dup, $89E5/$891F inc/dec top pair; entry via K $8B94 dispatch, $8BA6 JMP $2303; player path $2310 vs demo $26DE). Generator structure used now (pool order, DN timer incl. l934 rescale, 25-record bound) is from BASIC l932-940 + $2303 gating; the sprite/SID/queue body $2387-$26CF still awaits literal translation.
- Tick abstraction (1 tick = 1 clock-s at fixed 58/50 s) and the landing-guidance / hold-pursuit geometry remain engine analogs, not line-for-line translations.

Tests: build OK; diag_original_generator ALL PASS; check_straight STRAIGHT-OK; check_hold_circle CIRCLE-OK; check_mouse2 PASS; SPEECH-OK; AUDIO-OK.

## 2026-12-28 (later still): $2303 is MAIN; gate tables identified; original LCG RNG adopted

Continuing the literal $2303 translation (user: keep going).

- K $8B94 init (stack/queue pointers $8654/$8656/$8658, X=0) ends JMP $2303: **W $2303 is the MAIN loop entry**, not a creation subroutine. BASIC USR(MAIN) -> $2300 JMP $8B94 -> $2303. So the whole W $2303-$47xx region is the engine loop; literal port = translating that loop (multi-turn work, in progress).
- Record load/store decoded: $4407 builds ptr = $9400 + idx*16 (push SVAR idx, <<4 via $8835, push16 $9400 via $887F, add via $87B0, save SVAR$0E), $8D4D bulk-loads 16 pool bytes into the $8660 working record as 16-bit stack-format values ($8660+2*i); $8D6A stores back. $8D82 reads byte at ($61/$62)+$8660 (index = working-record byte 0).
- Activation $3E9C is a slot-search loop over the $9739 table in the airport data (2-byte entries; JMP $3E9C restarts), then reads per-index parameters from $95A0-page tables $96BB/$96C1/$96DF/$96FD/$971B/$9614/$96C1/$95F0/$9602 indexed by working byte 0, plus the $888F RNG draw into SVAR0.
- Airport data decoded: $95F0 = gate X table, $9602 = gate Y table (index 10 = the airport itself, ATL (132,124) ✓ consistent with routes.ts extraction). $96BB-family = per-gate parameter tables (small ints).
- Hypothesis (NOT implemented, unverified): live-record byte b4 (static per record in player dumps; values 0,4,5,6,7,10) may be the gate-table index (10 = airport for departures... but LIGHT arrivals also carry 10, so it may instead be a type code with JET gate indices in 0..7). Gate-byte implementation waits for the $3E9C tail + $42E8 decode.
- RNG: port mulberry32 replaced by the original K $888F LCG (seed byte $FB, seed = seed*5+1). $FB init undecoded — constructor hashes airport+skill into the seed byte (documented stand-in). Callsign draw consumption still approximated.

## 2026-12-28 (later still): creation burst ($2652) + entry-gate draw ($3E9C) implemented

Continuing literal $2303 translation. Key decodes this round (W.asm/K.asm):

- **Queue emit semantics corrected**: `$8AAF(tag in A)` stores the DEEPER stack entry into SVAR[tag] and enqueues the TOP entry as {lo,hi,tag} in the $8600 ring. All earlier readings of emit call sites flip accordingly (e.g. $2338: SVAR0<-0, ring{FF,00,00}).
- **Initial burst**: creation segment $2652 emits tag $58 with deeper=0 (SVAR$58<-0) and ring value = SVAR$4A = BASIC V37 = INT(DN/3)+2; loop $265F activates pool records while incremented SVAR$58 <= V37, i.e. records **0..V37 inclusive (V37+1 aircraft) on the first pass**. Port now bursts INT(DN/3)+3 records at construct (ATL S1 DN=5 -> 4), then one per 2*INT(160/DN) clock-s. Fixes "first plane after a minute": original has aircraft immediately.
- **Activation $3E9C head** (now fully traced): RNG byte r (K $888F) -> SVAR0; SVAR$68=$96DF[r]; SVAR$7C=$9614[SVAR$68]; SVAR$66=$97FD[r] (past PRG end, undecoded); SVAR$6C=$971B[r]; **gate=$96C1[r] -> SVAR0**; SVAR$7A=$9614[gate]; **SVAR$60=$95F0[gate], SVAR$62=$9602[gate]** (entry point); SVAR$76 type-ish code (1 default; 0 if $96BA>3 and gate+d68==12 and |gate-d68|>8; 2 if gate>9 and d68>9); gates <=9 pass the $9739 allocator (entries rewritten $7F per pass at $25CF, quota vs SVAR$0C budget — effectively non-binding); speed codes stored per record idx at $964C/$9666/$9680/$969A; record stored back via $8D6A at $416B. Conflict re-draw ($8E03 vs $95C0 candidate) only when SVAR$64>0 and $95AA==0 (all airports have $95AA=255 -> skipped).
- **Gate draw is entry-point only**: RAM-dump gate distribution over r=0..255 is gate0 most common, gate10 (airport) only ~8% — so kind is NOT decided by the draw. Player pool dump (ka_atlanta1 ram_09) shows kind/type carried by timetable record bytes: b2=0 parked departures at (66,124)=gate10 coords, b2=80 arrivals, b5=0/b6=$FF = LIGHT. Port: GEN_LIST (dump order) still supplies kind/type per slot; $3E9C draw supplies the arrival entry point (pool byte0 evidence: arrivals b0=50 = $95F0[0]).
- **Verbatim airport pages**: new `game/src/port/airportData.ts` = A-E.PRG $95A0 pages (469 B, zero-padded to 640 for out-of-page reads; M: A=ATL...E=NYC per $96BA). drawCreation indexes $96C1/$95F0/$9602 by full RNG byte as hardware does.
- BASIC variable map fixed: V36->SVAR$48 (skill), V37->$4A, V38->$4C, V39->$4E (=INT(160/DN) again, ZV unchanged at l938), V6->$0C budget, V23->$2E, V27->$36 = RP, V30->$30 = DM, V11->$16 = PEEK($C580)-M+243 (==243 when M==airport byte, so the $2338 XOR-decrypt loop $9300->$0400 is skipped in the normal path; decrypt source/init still undecoded).

Remaining undecoded (documented stand-ins in code): SVAR$76/$971B/$964C movement-init fields ($460B decode pending — type currently from pool bytes); SVAR$36/RP pacing that gates timed creations in W (port uses DN interval); $97FD[RNG] field; $FB RNG seed init; departure destination gate (rotation stand-in).

Tests: build OK; diag_original_generator ALL PASS (142; expectations updated to burst=V37+1 + pool slots 5..13 timed at +64k); check_mouse2 PASS; check_straight STRAIGHT-OK; check_hold_circle CIRCLE-OK; check_speech SPEECH-OK; check_audio AUDIO-OK.

## 2026-12-28 (later still): serve-loop structure decoded ($28CA creation gates, $460B flush, $0400 param arrays)

- **Serve loop shape**: $2303 head (creation/sprite setup) -> $26DB JMP $3A81 -> $2890 player serve: creation check, per-record processing, selected-record joystick ($31A5), store+blit ($464E/$30B7: $460B flush + $8D6A storeback + $902D blit), next-record advance ($30E3: SVAR$0A<<1 vs $8121; $3103 JMP $8B94 re-enters MAIN head).
- **$460B is a sprite/SID shadow flush**, not movement init: ptr = SVAR$0E+$D800, emits tag $54(84) value 3, writes SVAR$5A bytes stepping SVAR$5C by $28 until queue tag $15 drains.
- **Timed creation gates** ($2892-$28CA): requires SVAR$36(RP)!=0 AND SVAR$38(V28)==SVAR$0C(V6 budget) AND SVAR$3A==SVAR$0A(V5); on creation RP advances through a byte stream at address RP ($88F7 loads *(RP), *(RP+1)): slot = byte&$1F, SVAR$70 = (byte2&$1F)-8, V28 = ((byte&$E0)<<3)+byte2 (recomputed $2977). The RP byte stream's home page for new games (RP=0 from BASIC l549) is still unresolved — reads land in zero page as traced; port keeps the BASIC DN interval (validated: creations at exact 2*INT(160/DN) spacing in dumps).
- **Slot0 cursor at-fix test** ($2B89): loads pool slot 0 (cursor), emits tag $16 value $1D; if SVAR$74==0 falls through: |SVAR$60-gateX - b1|<4 and |$45E3(gateY) - b2|<4 ($45E3: v - (q+(q>>1)+(q&1)), q=SVAR$64>>3 — velocity projection) -> hold/arrive logic ($2C0D) when $8127==1.
- **Turn follow** ($2A38-$2B59): SVAR$22 = signum(SVAR$6E-SVAR$64); SVAR$12 (current heading accumulator) steps by SVAR$5E=SVAR$22<<4 via $882B shifts toward commanded SVAR$6E; SVAR$18 joystick accumulator feeds SVAR$14. Consistent with the port's dump-derived 45deg-per-8-units quantization.
- **$4174 param arrays** (per record idx, stride $28 in the $0400 page): $040E=idx+$81, $0436=SVAR$7A&$80, $045E=SVAR$7C&$80, $0486 = SVAR$64>0 ? ((SVAR$64+1)>>3)+$B0 : $AA. SVAR$7A=$9614[gate] is only used as a sign flag here — departure destination is still not in these fields (rotation stand-in remains).
- **Callsign speech** ($2F81/$42E8): speak $80,$81; SVAR0=idx; speak($964C[idx]+10) airline phrase, speak($9666[idx]) (raw RNG byte), speak($9680[idx]) (idx mod 10), speak($969A[idx]) (idx/10-ish); then heading/hold fragments via $9634/$963C/$9644 tables indexed by ($962F + signum(SVAR$18)). Port phrase structure already matches; RNG consumption differs (documented).

No code change this round: port dynamics (speeds, turn quantization, straight flight, hold, burst+DN pacing) already match the traced behavior; remaining stand-ins (RP pacing internals, $97FD field, $FB seed, departure dest gate) stay documented.

## 2026-12-28 (later still): record countdown $8127, SVAR$72 dwell timer, $2EE2 param writes

- **$8127 = serve countdown pointer** (scratch byte in the $81xx fragment page): $2B89 slot0 test loads slot0 via emit tag $16/$1D; $2DEC advances SVAR$0E by $10 (next pool slot) under $8AD8 tag $0B/$16 loop; $2E13 (no-selection pass, SVAR$10<-1) loads record $8127, decrements it ($89EE), stores back; while $8127>0 -> $30B7 store+blit+next; at 0 -> $2E48: if SVAR$72!=0 and SVAR$12>SVAR$64 -> $41F3, else $2E6F handling (SVAR$74/SVAR$12 states, $434C).
- **SVAR$72 = per-record dwell/countdown**: set at activation ($40B3: 60, $40C6: 240 when SVAR$68>9); decremented once per serve visit in the $37FB branch (only when SVAR$0C&$0E==0, i.e. budget/slot nibble clear); at <33 with (SVAR$72&7)==0 it polls $41F3; at 0 it clears SVAR$6E (commanded heading) and increments SVAR$1C ($3837-$3863). The serve-visit period (frames per visit) is not yet pinned down, so the port does NOT model a spawn dwell from this — adding one would be invention; recorded as pending.
- **$2EE2 block** writes indexed bytes via $8909 (SVAR$34 = output counter): SVAR$0C-sign&$E0 + SVAR$0A, SVAR$0C again, (SVAR$6C<<4)+SVAR$10, (SVAR$6E<<1)&$E0, SVAR$70+8 — accumulating a per-record parameter stream (likely the $0400-page arrays' source values). Exact destination page/stride not yet traced; port movement remains the dump-validated model (0.5 b-units/clock-s, 45deg per 8 b-units).
- $41F3 is a blit/voice refresh gate (SVAR$36/SVAR$3C tests, then $902D + SID voice2 setup at $4211), not creation.

No code change: dwell unit unpinned (would be invented), movement dynamics already dump-validated. Tests unchanged (ALL PASS from previous round).

## 2026-12-28 (later still): serve-visit period investigation — unpinned, dwell stays unimplemented

Goal: pin the period of one serve visit so SVAR$72 (60/240) could become a spawn dwell.

- $8EE0 (speech tick) is **never called directly** anywhere in W/K (grep: zero JSR/JMP) — it is an IRQ-vector entry installed at runtime (K $8B94 dispatch reads the $8654-$8659 pointer slots). It gates speech processing on CIA2 ICR bit0 ($DD0F&1): when the timer-A flag is set it exits immediately.
- $8EDC, called from the demo head ($26DE), the $4695 flush loop ($46AB: while counter>0 { $8EDC; reload-- }) and K $8DFF, is a **no-op stub** (LDA #0; BEQ to the RTS at $8F49) — a placeholder wait that does nothing in the dump.
- **No raster synchronization in W or K**: zero $D012 reads, no $0314/$0315 IRQ installs, no CIA2 timer-load writes ($DD04/$DD05) in any decoded module (K, W, G loader, BOOT). BASIC l13010 only sets CIA user-port modes. The main loop $8B94->$2303...->$3103 JMP $8B94 free-runs as far as the decoded code shows; frame pacing, if any, comes from the runtime-installed IRQ (loader/kernel NMI path) whose setup is not in the decoded PRGs.
- vic_log_demo.json has no timestamps; ka_clk's "58 PAL frames per clock-s" was an emulator-session measurement, not a code constant.

Conclusion: SVAR$72 dwell duration in clock-seconds cannot be pinned from available evidence. Port continues without spawn dwell (documented stand-in); implementing a guessed 60/240-frame freeze would be invented mechanics.

## 2026-12-28 (later still): $902D sprite blit decoded; movement-step search negative

- **$902D** (K sprite print, entry via JSR $8EDC nop stub): ptr $9400, self-modifying compare against SVAR$10 (selected idx). Slot 0 cursor uses sprite ptr $20 (M.PRG entry 32 diamond) or $8674+$18. Other slots skipped when b10==0 ($906F: LDA ($61),Y with Y=$0A; BEQ $9165 exit). Icon index $6E = (b11<<3) + b3 (group*8+heading, matches assets.ts). Screen Y $02B7 = b1 - $6D - 5 with $6D = (b0>>3)+(b0>>4); screen X $02B5/$02B6 = b0<<1 (with wrap fix at $90A3: if b0-6 >= $A0 subtract 8... i.e. x = 2*b0 for b0<166). Blit via $8F84; trail via $9108. Pure rendering — no position update.
- **$333E branch**: SVAR$0A (V5 serve cursor) > 25 -> next; loads record V5; SVAR$74 gates: & $7F > 0 required, ==-1 skips, SVAR$0C&6 required; SVAR$74-- per visit; at (&$7F)==4 does SID voice2 setup + $4174 + $902D; at 0 -> $3461. Second per-record timer beside SVAR$72.
- **$38A3 block**: SVAR$0A++ (emit tag $19), conflict test $8E03 of working record vs pool record at $9400+(SVAR0<<4); hit -> $38BE crash path (SVAR$52/SVAR$5E += 10, SID voice setup). Not movement.
- **Movement-step search (negative)**: across W, the only explicit SVAR$02/$04 position stepping is the demo positioning loop ($29C0). No $8755-add-to-offset-0/2 sites exist for the player path. Player movement therefore most likely writes pool bytes b0/b1 via $8909/$8A09 indirect stores (28 call sites in W), prime suspect the $2EE2 block (SVAR$34-indexed stores of SVAR$0C/SVAR$6C/SVAR$6E/SVAR$70-derived bytes); confirming requires literal K-stack simulation of $2B89-$2F54. Port dynamics remain the dump-validated model; recorded as the open decode item.

No code change this round.

## 2026-12-28 (later still): T-page jump table, CIA1 timer routines, dynamic-allocation hypothesis for movement

- **T.PRG ($8100) jump table**: $8100->$831D (CIA1 Timer A start), $8103->$8342 (timer wait+restart), $8106->$842A (sprite X/Y setter from SVAR$8662/$8664 = offsets 2/4, called from K $918E inside the $902D blit loop), $8109->$8543 / $810C->$8558 / $810F->$8568 (screen/shadow fills at $D8A0/$04A0), $8112->$858E (text print setup, called from $902D), $8115->$8402 (timer stop), $8118->$857B (SID shadow init $D850/$D878), $811B->$8589. Scratch bytes $8121 (flush counter) and $8127 (serve countdown) sit right after the table — dynamically allocated scratch in the T page.
- **CIA1 Timer A routines** (different clock domain, per user hint): $831D starts Timer A with $852A cycles (~34.6 ms at PAL phi2) and ICR enable; $8342 spins on flag $8318 then restarts with $4295 (~17.3 ms). Flag $8318 is written ONLY inside T.PRG (clear paths) — never set in any PRG; and no module installs an IRQ vector. The expiry handler therefore lives outside the decoded PRG set (kernel NMI/IRQ path or BASIC-installed). $8100/$8103 have no callers in W/K (BASIC SYS or menu-only use).
- **Movement hypothesis refined**: no explicit b0/b1 step exists in W for the player path (exhaustive pattern search). Consistent with the code shape, per-record movement parameters are **dynamically allocated on the K stack** (ptrs computed per record per pass) and written via $8909/$8A09 indirect stores into the pool/$0400 arrays at main-loop pace, while the raster blit ($902D/$8F84) displays the previous shadow state — parameters genuinely change mid-frame. Confirming the exact step still requires literal K-stack simulation of the $2B89-$2F54 block; port dynamics remain dump-validated meanwhile.

No code change this round.

## 2026-12-28 (later still): K-stack provenance at $8909 stores is dynamic (stale slots)

Hand-traced the serve block $2B89-$2F54 for the $8909 indirect stores ($2EE2 prime movement suspect):

- The $2C0D-$2DE5 stretch is entirely the HOLD/heading speech builder (speak fragments, $42E8 callsign, $8C93 number prints, $4794 tail, $902D blit, $4695 flush) — no position writes. $4794 itself: reads mirror byte $00D3, emits tag $27 if nonzero, stores a byte to $04A0[SVAR0] (shadow page array).
- The $2EE2 $8909 stores pop their pointer pairs from whatever K-stack entries lie below — and the block regularly operates with **stale/underflowed slots by design**: e.g. $2E13 pushes $8127 then $8B40 compares against the entry below top, which after the $2B5F LDX #$FE stack reset is a leftover slot from the previous record's pass. $4407 also leaves its idx copy on the stack ($8783 does not pop), feeding later pairs.
- So per-record movement parameters really are **dynamically stack-allocated** (values/pointers are leftovers composed per pass), updated at main-loop pace while the raster shows the previous shadow — matching the user's "different clock" hint. Pinning the exact b0/b1 step requires a literal K-stack/CPU-stack emulator run over the loop (including stale-slot initial state), not hand tracing.

Port movement stays the dump-validated model. This closes the hand-trace phase; remaining decode items need emulator-grade tooling (literal W-loop simulation), unavailable in this environment.

## 2026-12-28 (later): literal K-stack emulator run — movement step established and implemented

Built the missing tooling instead of hand-tracing: `tools/trace_serve.py` runs the
real W MAIN loop on the existing `tools/ka_cpu.py` emulator (ka_bank image +
BASIC-equivalent init from `run_engine_diag.setup_variables`, ATL S1, DM=0),
logging every changing pool write. Probes in `tools/probe_move.py`,
`tools/probe_class.py`, `tools/probe_jet.py` (fresh boot per config, poke pool
bytes after the baseline step, observe next serve).

Established literal movement rule:
- Every **2 clock-s** (ΔSVAR$0C = 2 between step events; first step exactly
  2 clock-s after activation — the SVAR$72 60/240 dwell does not delay motion)
  each airborne record steps **1 b-unit along U8[b3]**: b3: 0=(−1,0)W, 1=(−1,+1)SW,
  2=(0,+1)S, 3=(+1,+1)SE, 4=(+1,0)E, 5=(+1,−1)NE, 6=(0,−1)N, 7=(−1,−1)NW
  (φ = 180°−45°·b3). Poked b3 persists and the step follows it.
- **Class-invariant**: poking b4/b5/b6 (incl. ram_09 JET pattern 4/64/0) does not
  change magnitude or period; a JET-pattern creation (found by $FB seed scan in
  probe_jet.py, seed $01 → slot1 b5=64,b6=0) steps identically (0,+1) at b3=2.
- Altitude: b2 converges to commanded b7 in **±2 b2-unit jumps per step event**
  (observed 20→22→24 at ~1-period spacing) = 125 ft per 2 clock-s.
- Slot0 (cursor record) is special: 2 b-units per 1 clock-s along its b3.
- All pool writes funnel through the $8D6A store-back ($8D77); the step is
  computed into the record image during the gated serve ($2E13/$37FB branch);
  intermediate passes only blit/test (the $85xx loop is the $902D sprite copy).
  Timing is pass-relative ($8AD8 counters), so emulator cadence in clock-s is
  exact despite approximate cycle counting.

Port change (`sim.ts`): replaced continuous cruise integration with the literal
rule — per-aircraft `stepT` accumulator; every 2 ticks step (U8[b3]·(2px,1px))
and altitude ±125 ft toward cmdAlt. Turn accumulator and ground-roll analogs
unchanged. Tests after change: diag 142 ALL PASS, mouse2 PASS, STRAIGHT-OK,
CIRCLE-OK, SPEECH-OK, AUDIO-OK, build OK.

## 2026-12-28 (later): VOR glyph data fix (CURSOR_GLYPH was a wrong transcription)

User report: VOR icon rendered as a crooked blob. Verified all icon tables in
`assets.ts` byte-exact against `org_prg/M.PRG` (load $6000, 42 B/entry):
ICON_TABLE (entries 0-23), ARROW_TABLE (24-31) and ICON_MTAIL (body[1008:1386])
are exact; only CURSOR_GLYPH differed from entry 32 — it held arrow-like bytes
(hand transcription) rendering a lopsided blob. Real entry 32 (body offset 1344)
is a symmetric diamond ring (data==mask rows 63,252 / 240,15 / 192,3 / ...).
CURSOR_GLYPH replaced with the M.PRG bytes; CURSOR_WHITE remap (pair 3->2) then
renders it white as intended. Aircraft/arrow glyphs unaffected.

## Status bar, nothing selected — W $4174 (decoded + implemented)

Entry $4174 (callers: $2672 creation path inside $260D, serve refresh $33E8/$3408):
loads the slot's record via $460B into the $8660 image, then writes one
screen column (base $0400, col 14+index) into all four bar rows:
- row0 ($040E): letter = $81 + SVAR$32 (aircraft index) — via top = $81 +
  SVAR$00 stored to $040E,Y (Y = $8660 = SVAR$00).  Slot i (1-based in RAM
  dumps) -> letter 'A'+i-1, column 14+i-1.
- row1 ($0436): ORIG char = $8B86(SVAR$7A) = SVAR$7A | $80; SVAR$7A =
  $9614[gate] set at activation ($3E9C).  $9614 is a letter-INDEX table
  (1='A'): gates 0..17 = [23,2,12,13,20,14,4,3,0,0,1,0,0,0,0,0,0,0]
  (gate 10 = ATL home, (66,124) b-space; 0 = blank glyph $80).
- row2 ($045E): DEST char = $8B86(SVAR$7C); SVAR$7C = $9614[SVAR$68],
  SVAR$68 = $96DF[r] (destination airport index from the same draw).
- row3 ($0486): ALT char from SVAR$64: $8B40 tests sign (LDY #$01 JMP
  $8B2D compare-with-0 family); >=0 -> top++ ($89E5), >>4 ($882B x4),
  +$B0 ($8726) = thousands-of-feet digit ($B0+'0'); <0 -> $AA ('*',
  ground).  SVAR$64 = altitude word (b2 units, 80 = 5000 ft -> digit 5;
  ground = negative sentinel).

Gate table layout (A.PRG page): $95F0 = gate X (18 entries), $9602 = gate
Y, $9614 = ORIG letter indexes — contiguous, 18 gates.  ATL gates 0-7 are
the surrounding airports' gates, 10 = ATL itself, 14 = second ATL gate;
8,9,11-13,15-17 have (0,0) coords = unused.

Pool evidence (ram_02/ram_09 player dumps): slots fill 1,2,3,... and are
never reused mid-shift (unused slots keep the $FF-init pattern; landed
aircraft persist as ground records at the gate).  Letter == creation
sequence because the pool is append-only until the BASIC l940 shift-start
clear.  A column exists only after creation ($4174 called from the creation
path $2672) — the alphabet is never pre-printed; count starts at 0.

Frame evidence: tools/render_live_frame.py on ram_02 (SVAR$10=255 =
nothing selected) renders the bar exactly: `ID:ABCDEFGHIJK`,
`ORIG:WAAATATAWBW`, `DEST:TTTTWDWNTAT`, `ALT:5***5*5*555` (screen base
$0400 in the dump).  (Screen lags records within a snapshot — why slot1's
ALT shows '5' while its record already sits at the gate; the bar refresh
cadence is $33E8/$3408 in the serve loop.)

Port (sim.ts): Aircraft.letterIdx = creation counter (never reused);
prepareFrame none-selected branch now writes per-aircraft columns
$81+idx / $80+(orig[0]-'A'+1) / $80+(dest[0]-'A'+1) / alt==0 ? $AA :
$B0+(((alt/62.5)+1)>>4).  Verified headless (/tmp/simtest/check_bar.ts):
empty pool -> labels only; letters only for existing aircraft, sequential,
not reused after removal.

## W $3E9C activation draw — generator law solved & implemented (probes act3-act9)

Activation draw (`$3E9C`, tools/probe_act3.py–probe_act8.py, LeanCPU
over emu6502 with A.PRG swapped onto $95A0; probe_act9 = act8 with
40M-step budget for timed slots):

- Index `r = (v * D) >> 8`, v = the $888F draw ($FB := 5*$FB+1 at W
  $3EAB), `D = mem[$96BB + SVAR$48]` (SVAR$48 = skill index; D table
  ATL S1..S4 = 10,12,16,17).
- Tables indexed by r (page offsets): SV68 = mem[$96DF+r] (dest
  airport-route index; 10 = HOME airport in ALL airports), gate =
  mem[$96C1+r], SV6C = mem[$971B+r], SV66 = mem[$96FD+r] (offset
  0x15D — NOT $97FD; earlier reading corrected).
- Kind: gate < 9 -> AIR (5000 ft, b2=80), else GRD parked on deck.
- Gate-busy gate ($3FC1): outer gates (gate>=9) carry a $9739 expiry
  in SV0C units; redraw (consuming one $888F draw/v advancement) iff
  `expiry < remaining <= expiry+48`, remaining = SV0C start
  (601 @ S<=2, 301 @ S>2) minus elapsed clock-s. Elapsed 0 IS busy.
  On acceptance expiry := remaining-48. $9739 inits free ($7F7F):
  the $25CF main-loop segment rewrites $7F bytes through the table,
  neutralizing the airport page's init words (page word 553 for
  ATL gate2 would otherwise block — libgate accepts at remaining=600).
- SV76 (Aircraft.type): 1 (JET) by default; 2 (LIGHT) if
  gate>=9 && SV68>=9; |gate-SV68| if $96BA>=3 && gate+SV68>=12 &&
  |gate-SV68|>=8.
- Callsign (3 draws/activation total, W $3EAB/$4109/$4129 only):
  airline = SV76==1 ? (v2*3)>>8 : 4 ($964C[slot]; phrase idx+10:
  10 UN, 11 AM, 12 DL, 13 AF, 14 N); mid = (v3*10)>>8 ($9666);
  digits = slot/10 ($9680), slot%10 ($969A).
- $FB seed: BASIC l549 new game RP=0, DM=0, RC=PEEK($C58F)=$FF;
  demo RC=0. Port: lcg888F(demo ? 0 : 0xFF).

Port (sim.ts): GEN_LIST/drawCreation stand-in deleted. spawn() now
draws via drawActivation(): r=(rngByte()*D)>>8, gate/SV68 from page
tables, busy redraw loop, SV76->type, airline/mid callsign draws at
the creation slot, AIR at drawn-gate XY (5000 ft) / GRD parked,
origIdx=$9614[gate], destIdx=$9614[SV68] (bar codes $80+idx directly;
Aircraft gained gateTbl/sv68 for verification).

Verified slot-for-slot vs emulator: player seed $FF burst
DL600 AIR JET BST(2)->MIA(13), DL201 GRD JET ATL(1)->CHI(3),
AM902 GRD JET ATL(1)->CHI(3), UN303 AIR JET MIA(13)->BST(2); timed
@+1s DL104 AIR LON->ATL, next AM005 AIR BST->MIA. Demo seed $00:
UN100 GRD ATL(1)->WSH(23), UN201 AIR MIA(13)->ATL(1), ... (/tmp/
simtest/check_gen.ts, diag_original_generator.ts rewritten to the
true law, ALL PASS). check_timing: burst 4, creations at clock
+1/+65/+129s.

Still open: the delayed $4174 column write for non-burst slots
(probe_act7: slot4 created ~110k steps, column @4.2M) and SVAR$72
spawn dwell — port writes columns at creation (creation-lag
discrepancy documented at the status-bar round); message/text
($8Dxx/$8Exx ESS enqueue) decode.

## Serve rotation, timed-activation entry, dwell (probes act10/act11)

Timed creations enter $3E9C via $3DE0 (return $3DA3 from the
$3DA1 JSR) — NOT through the $265F burst loop — so the $4174
column write at $2672 is skipped; the column first appears from a
serve-path $4174 ($33E8/$3408). Serve rotation (probe_act11,
$335A entries): SV$32 descends 25,24,...,1,0,25,... one slot per
~38k steps (~0.07 clock-s; slot0 serve is long, ~227k gap after).
But the serve-path $4174 is conditional: seed0 slot4 is served
from @299881 yet its column is written only @4217066 (near its
b10/SV$74 transition 133->132). Condition unread — port still
writes timed columns at creation (documented lag discrepancy).

Dwell (record b9 = SV$72), creation rule corrected: the $409C
test (SV$01 vs 9 via $8B2A, Y=1) correlates 10/10 with SV68==10:
SV68==10 -> dwell 60, b5 (SV$6A) 0; else dwell 240, b5 64
(seed $FF: slot4 SV68=10 -> 60; AIR slots0/3 SV68=3/1 -> 240 —
gate rule refuted). Decrement site $37FB: per serve of the slot
when (SV$0C & 14)!=0 and dwell>0 (helpers $89EE dec, $8B40/$8B45
signum tests, $8B65 AND), in a state-gated serve branch — empirics:
AIR 60->59 once in 11 clock-s, GRD 240 never while parked. Dwell
is clamped [60,240] at $37A3 ($8934) and spoken >>2 at $426A.
Port: Aircraft.dwell stores the creation value; decrement not
implemented (branch unread).

## Message builders decoded ($41F3/$42E8/$2C0D/$2F67/$46B2) + T.PRG strings

ESS queue ($8E65 ring): $8EA5 pops stack top -> append ($80 =
flush+stop); $8EE0 player: $FF squelch, $FE stop voice, >=128
phrase (code&7F)-1 via $8D8B/$8D8D ptr tables, <128 -> $C080
(JMP $C4CF in N.PRG). Text: $8C93 writes string id (table $8128
in T.PRG $8100) to screen row $D6 at col $D3 ($8C80 row bases
$8BA9/$8BC2); $8BDB prints stack number as decimal text.

T.PRG strings (ids): 0 " WRONG  ", 1 "EXIT FIX", 2 "EXIT ALT",
3 "AIRPORT ", 4 "CONFLICT", 5 "MED|AIR ", 6 "turn right->",
7 "head ", 8 "turn left->", 9 "descend->", 10 "at ", 11
"climb->", 12 "hold r. at vor,", 13 "", 14 "hold l. at vor,",
15 " CRASH  ", 16 "LANDING ", 17 "emergency ! ", 18-26
"000,".."360,", 27 "clear->land", 28-32 "un/am/dl/af/n ",
33 ",", 34 "turning r.->", 35 "heading ", 36 "turning l.->",
37 "descending->", 38 "at ", 39 "climbing->", 40 "holding at
vor", 41 "|PAUSED|", 42 "minutes fuel !", 43 "say heading and
altitude", 44 "PRESS F1", 45 "| DEMO |", 46 "PRESS F7".

$42E8 callsign (speech+text): airline phrase idx+10 / text
idx+28, digits $9666/$9680/$969A spoken raw + printed.
$2F67 order readback (speech): [128,129,cs, heading: phrase
$962E[signum](29/21/28) + digits $9634/$963C/$9644[h] | hold:
23,30(SV$1E>0)/31,24; alt: SV$20==0 -> 39 else phrase
$9632[sign](37/33/36), SV$20, 38; tail 44,255,130,19,255,254].
$2C0D contact (FIRE, no deflection): voice0 cs+15 ask; voice1
cs+16 + report (phrase $96B5[signum] 27/21/26 + digits |
hold text40 + 22,25) + alt (text27+39 | phrase $96B8[signum]
35/33/34, alt>>4, 38) + [255,254]; row4 = answer line.
$46B2 = row4 selected status (text ids 6/7/8 heading, 12/14
hold by SV$1E sign, 27 clear-land, 37/38/39 alt + SV$20 + "0").
$41F3 fuel emergency (serve $3834/$2E69): [128,255,130,16,cs,
17, dwell>>2, 18, 255,254] + texts 33/17/13/42 — trigger is
the state-gated dwell (fuel) branch $37FB; port dwell still
static, builder decoded but unwired. $448A/$4794 = alert
beeps (port silent, per standing decision).

Port: csCodes now from stored fields (csAir/csMid/letterIdx);
ack() -> readback ($2F67) on deflection, contact ($2C0D)
otherwise; sayLand -> readback (cmdAlt 0); stick/keyboard
hold -> readback hold branch; auto-hold -> contact; row4 =
transient text else $46B2 statusLine. Verified literal
sequences in /tmp/simtest/check_speech2.ts (SPEECH2-OK).

## Serve gate $335A decoded (column-lag mechanism, partial)

$335A serve head: SV$32 := SV$0A (slot), $4407 record base.
SV$74&$7F==0 -> $3464 (type branch: SV$76==2 LIGHT + (SV$0C&2)
gate -> exit $3A79; else SV$78/SV$28 counters, SV$74==128 ->
exit, SV$60&7 heading-code branches -> $37E9/$34ED...).
SV$74==255 -> exit (empty sentinel). (SV$0C&6)==0 -> exit.
Else SV$74-- ; SV$74==4 -> $33BC: sound setup + $4174 column
write + $902D blit. So the timed column appears when the
slot's SV$74 countdown passes 4 — SV$74 is reloaded ($85) by
the $376D state branch, which is why b10 stays ~133 for many
serves (probe_act11) and the column lands ~8 clock-s after
creation. Full $33xx-$3Axx state machine (SV$52 states,
fuel decrement gate $37FB, ground ops, conflict/crash
announcements) remains the big undecoded chunk; port keeps
its verified airborne movement + documented approximations.

## Mouse stick fixes (user report, supersedes two adaptations above)

- Arrows jumping / HOLD constantly engaging: the mouse adaptation
  counted ANY x-dominant deflection >6 px toward SVAR$18 at ~7/s, so
  merely aiming a heading for >1.1 s transmitted HOLD.  Mouse drag
  distance already encodes the heading step (32 px = +180°); only an
  EXTREME shove beyond the maximum step (|dx| >= 40) sustained ~1.1 s
  now latches HOLD, and the accumulator decays below that.  Heading/
  altitude quantization gained hysteresis (retain a step until the
  drag passes its centre by >6 px; dead zone settles cmdHd back to the
  press heading instead of leaving a stale offset that jumped 90° on
  crossing centre), and axis switching gained hysteresis (acquire at
  1.3x lead, surrender only at 1.8x) so diagonal jitter no longer
  freezes/snaps the arrow.  Keyboard repeats accumulate HOLD but no
  longer turn 45° per OS repeat.
- Bar letters are SLOT-based, not a creation counter (supersedes the
  "never reused" port note under $4174): $4174's index is SVAR$32 (the
  record slot), so letterIdx = slot-1 and callsign digits use the
  slot.  The creation counter eventually ran past col 39 (cx>39
  skipped), leaving later board aircraft with no bar column and
  desynced from their slot detail pattern after a slot freed.
- Columns are now always drawn for every existing aircraft (selected
  or not); the selected column is highlighted via colorRAM=7 and the
  detailed selected text stays in row 4 ($46B2).  Selecting a plane to
  command it no longer erases all other columns.

## Detail-letter off-by-one + departure stack (user report)

- The per-slot detail glyph ($9145, O.PRG patterns at $5EFC+10*n)
  is indexed by the ORIGINAL record index SVAR$32 (0-based:
  pattern 0 = 'A').  The port stamped pattern `slot` (its own
  1-based numbering, slot0 reserved for the cursor record), so
  the screen showed B,C,D... while the bar correctly showed
  A,B,C... — "no A on the screen, but there is E and F".  Fix:
  stamp pattern `letterIdx` (= slot-1).  Verified byte-exact
  against a blank-board render (/tmp/simtest/check_detail_takeoff.ts).
- Parked departures return to the traced ground STACK: every
  TAKEOFF record spawns at the single threshold point (ATL
  (144,124)).  The 24 px de-stack queue superseded the stack but
  walked waiting departures off the strip end (ATL 2nd at x=168,
  strip ends 152; FTW 3rd at 160, strip ends 120) — user report:
  departures lining up outside the airport.  Stacking is the
  original behaviour; records are told apart by bar column and
  detail letter, and selection cycles through the stack.

## Departure roll only on transmitted order; altitude text in feet

- User report: "planes take off immediately, all of them".  The
  port applied cmdAlt LIVE while the stick was deflected (for
  arrow feedback), so merely aiming a departure's arrow with an
  upward drag component started its roll before FIRE release —
  and stacked departures could then be cleared one per
  click-drag in quick succession, streaming off one behind
  another.  Fix: a TAKEOFF record rolls only when takeoffCleared
  is set — by a transmitted order (stick release in endFire,
  keyboard/wheel altitude orders, EXIT) — never by the pending
  live cmdAlt during the drag.  Idle/stepTick paths verified:
  parked departures never roll without input.
- Takeoff roll now runs to near the far strip end before
  rotating at 125 ft (traced NYC departure: x 160->132), instead
  of the invented 2-tick rotation just past the threshold.
  Rotation heading aims at the first route point >24 px ahead
  (route[1] is the airport-end anchor BEHIND a liftoff at the
  strip end).
- Altitude TEXT (contact + $46B2 statusLine) printed the
  thousands digit + "0" ("AT 50" for 5000 ft — user: "what is
  climbing 10-40, should be 1000-4000").  The $46B2 builder at
  $4789/$4791 prints SV$20 then a 3-digit field ($87A5 + $8BDB
  Y=3); demo text confirms the format ("CLIMB->2000").  Text now
  prints full feet; speech codes unchanged (single thousands
  digit phrase).  check_speech2 expectations updated 50->5000.

## Bar ALT follows ordered altitude; Ctrl chords pass through

- User report: bar ALT column did not change when altitude was
  ordered, so the new height was unknowable.  $4174 writes the
  actual b2 digit; the port now shows the ordered altitude
  (cmdAlt) in the ALT column whenever the player has one pending
  (landing guidance excluded, it owns the profile; ground '*'
  only when actual and ordered are both zero).  Row 4 likewise
  shows the live $46B2 status while FIRE is held, instead of a
  stale transient message masking the drag feedback for seconds.
- App keyboard handler matched plain-letter menu shortcuts on
  e.code only, so Ctrl+Shift+R (hard reload) opened the replay
  JSON file picker.  Ctrl/Meta/Alt chords now return untouched
  at the top of the handler.

## Altitude orders snap to the 500 ft grid

Altitude orders were computed from the ACTUAL altitude, which
sits on 125 ft movement steps (125 ft just after rotation,
4875 ft mid-climb, ...), so pending orders drifted off-round
(3625/4125/5375...) and a round 4000 was unreachable from a
125 ft departure (user report).  Order bases now snap500():
mouse drag anchor (beginFire), keyboard/wheel relative orders
(altitudeSelected) and the absolute setter.  Actual altitude
still moves in 125 ft steps toward the order.

## Parked departures are not drawn until released

User report: departure (GRD) aircraft must NOT be visible at
the airport at all until the player releases them with the
cursor; ours flooded the field with parked sprites.  In the
original the ground records have no icon blit while awaiting
clearance.  prepareFrame now skips icon/trail/detail stamps
for TAKEOFF records with takeoffCleared=false (the arrow glyph
still shows while commanding one).  The records remain in the
pool (bar columns present, cursor/Tab selection at the
threshold point works) and appear at the threshold rolling
once a transmitted climb order clears them.  Shift start now
reads as the original: bar ABCD with only the two arrivals
drawn on the scope (ATL S1).  Timed GRD activations likewise
stay invisible until released.

## Code-verified corrections (probe_blit, emulator + W/BASIC text)

User demand: verify in the original code, do not adopt
observation-based adaptations.  Three items re-checked against
W.asm / BASIC / emulator (tools/probe_blit.py, probe_blit2.py):

1. Initial burst is DN-formula, NOT always 4.  BASIC l932
   DN=2*S+M+2; l934 rescale DN=INT(2*DN/3) min 8 when NOT(S<4 AND
   (S=1 OR M<>3)) and timing byte clear; l938 V37=INT(DN/3)+2
   (activations 0..V37).  Emulator sweep (player seed $FF, pages
   swapped): ATL S1=4, FTW S1=5, DEN S1=5, DCA S1=5, NYC S1=6,
   ATL S5=5, NYC S5=6 — port matches exactly.  "Always ABCD"
   holds only for ATL S1.  Training (RK1) offers are ATL/FTW at
   skill 1 (offerSkill l508-510); no expert skill at start.
2. Parked GRD records ARE blitted in the original.  Emulator
   ATL S1 unattended: slots 1/2 (GRD, b2=0, b10=$80, at (66,124))
   receive $902D blit calls (return into the $2Exx refresh path);
   threshold rect differs from template-only expansion.  The
   previous "hide parked sprites" change (from a user report,
   not code) is REVERTED: parked departures draw stacked at the
   threshold again.  (Correction: the $8F84 stamp
   `dst = ((dst ^ data) & mask) ^ dst` (K $8FDC-$8FE3) is a masked
   COPY, not a toggle — identical stacked stamps do NOT cancel;
   the last detail-letter stamp wins where masks overlap.  Port
   stampIcon implements the same formula.)
3. Bar ALT digit is ACTUAL altitude.  W $4174 $41C0-$41ED reads
   SV$64 (record altitude word): negative sentinel -> $AA,
   else ((v+1)>>4)+$B0.  The ORDERED altitude is SV$20, shown
   in row 4 ($46B2 $4789) and speech.  The dispAlt (ordered)
   bar change is REVERTED to actual; row 4 still shows the
   ordered value live while commanding.

## YouTube ATL claims verified in code/emulator (no sim change)

Checked literally (W.asm / A.PRG tables / emulator probes), not
from the video observation:

1. "No planes at the airport, only bar columns with x" — false as
   a code statement.  probe_blit2 rerun (ATL S1 seed $FF):
   GRD slots 1/2 receive $902D blits at steps 1069507/1107768,
   return $2F00, b2=0, b10=$80; threshold rect diff vs template
   = 102 px @300k and @end.  Parked departures ARE drawn stacked
   at (66,124) record = icon centre (144,124).  The bar ALT '*'
   ($AA, $4174 ground digit) is the actual-altitude ground
   marker, not a missing-plane marker.  If a frame shows an
   empty strip, that moment simply has no parked records left
   (already released) — the code never hides parked GRD.
2. "Only from the east do planes land at ATL" — the FINAL is
   westbound (hd 270, approach from the east; sim RWY_HD), but
   the ORIGINS are not east-only.  ATL generator pairs
   (port drawActivation == emulator law; A.PRG $96C1/$96DF,
   D = 10,12,16,17,17 for S1..S5): arrivals to ATL (SV68=10)
   enter only at gate2 LON (308,124), gate3 MIA (244,196) and
   gate1 BST (244,44).  Port diagnostic (diag_youtube2):
   LON->ATL, MIA->ATL and BST->ATL all reach ROLLOUT on hd270
   via landing guidance (turn onto the westbound final).
   North/south arrivals fly up/down the corridors and continue
   past unless vectored onto 270 — that matches the video
   transcript orders ("head two seven zero ... cleared for
   landing" for United 504/401).  Caveat, unchanged: the
   landing-guidance GEOMETRY remains a port analog (see the
   tick-abstraction note above); no W line was found that
   hard-gates finals to 270.
3. "A plane from DAL cannot land in ATL (POD PRAD)" — there is
   no wind/current mechanic in W, and no DAL->ATL flight:
   gate6 (DAL, (4,124)) never appears in ATL $96C1 at any skill
   (gates list: 10,10,10,10,10,2,3,1,3,1,0,4,10,10,7,5,4,0);
   DAL appears only as SV68=6, i.e. ATL->DAL departures.
   A DAL-labelled bar column is therefore DEST=DAL (outbound
   westbound), not an arrival.  Port diagnostic: pressing LAND
   on an airborne ATL->DAL departure does not land it
   (stepTick guidance + onStrip are gated on destIsAirport =
   gate<9 spawn kind).  W's altitude<=0 serve branch ($36E8)
   is generic per record and distinguishes CP ($3749, SV$06++)
   / EL ($3781, SV$08++) / crash ($37C5, SV$1C++) by
   SV68/SV6A/dwell state, but the exact $4424/$3735 stack
   conditions are not fully pinned — so whether an outbound
   departure may emergency-land back is an OPEN decode item,
   not a verified "against the wind" rule.  No change made.

## Manual descent restored: autoland guidance removed (user report)

User report: cannot descend below 1500 ft, cannot land, game
differs from C64.  Reproduced before the fix
(/tmp/simtest/diag_land15.ts): 10x ArrowDown on an arrival
ordered 5000->0 but the port answered cmdAlt=1500 with
landing=true — maybeLandAtZero (called from altitudeSelected /
setAltitudeSelected / integrateStick) engaged the invented
autoland guidance, which overwrote every altitude-0 order with
its 1500/500/0 stepped profile and steering to a fix 90 px out.
In the original there is no guidance mode: W stick Y -> SV$20
($3227), readback $2F67 (SV$20==0 -> phrase 39 CLEAR->LAND),
the altitude word steps toward the order, and the alt<=0 serve
branch ($36E8) renders the verdict by position at the gate.

Fix (sim.ts): maybeLandAtZero deleted (all call sites);
landSelected() is now a plain altitude-0 order (phrase 39
readback, no steering, no profile); the stepTick guidance
block is removed.  Manual orders — keyboard, wheel, stick
drag — descend literally to 0; touchdown uses the existing
alt<=0 verdict (onStrip -> ROLLOUT, else crash) and the
on-final LANDING capture.  Verified
(/tmp/simtest/check_manual_land.ts MANUAL-LAND-OK): order 0
stays 0 from keyboard and from a full-down drag; manual final
(1000 ft on 270, order 0 at x=168) touches down at x=152 and
completes (landings=1); Enter sends phrase 39 with cmdAlt=0.
Full regression PASS (speech, takeoff-clear, parked-drawn,
altbar, altgrid, bar, visibility, detail-takeoff, userfix,
gen, diag_original_generator, hold-circle, dbg sweeps);
tsc + vite build PASS.  Supersedes the "landing-guidance
geometry remains an analog" note above: there is no guidance
left to be an analog of.

## Player-mode stats/conflict/roll fixes (user report: fast takeoffs, phantom
## conflicts/crashes/exits, autoland into water, 13 handled vs 6 credited)
Diagnosed in PLAYER mode only (`demo=false`), per standing instruction — the
demo is a hard-coded sequence and was not used. Unattended diag
(/tmp/simtest/diag_stats.ts): ATL S1 900 ticks gave conflictSec=129,
crashes=6, badExits=5, completions=0; departure rotation at tick 5;
landed LON->ATL incremented only internal `landings`. Root causes, all
port-invented (pre-literal era), fixed in sim.ts:

1. **Departure roll too fast.** Ground movement used a per-tick
   accelerating model (`uG = speed*(3+rollT)` px/tick, rotation at
   `alongRoll>=stripEnd-6 || rollT>=14`) -> rotation in ~5 ticks.
   W has no ground-speed model: the record steps 1 b-unit every 2
   clock-s on the ground exactly as airborne. Ground block now uses
   the literal step (U8[b3], stepT cadence); rotation at the far
   strip end (STRIP_HALF-6). Measured: rotation tick 26 at x-center
   118 (ATL, threshold 132), liftoff alt 125 ft.
2. **Phantom bad exits / missing credits.** Exit classification keyed
   on spawn state (`INBOUND` -> EX), so every transit flight
   (spawned INBOUND, e.g. BST->MIA with sv68=3) leaving the sector
   counted as a bad exit; landed scheduled arrivals incremented only
   the internal `landings` counter, never CP (`emergLandings` was
   never incremented anywhere). Fixed by scheduled dest (SV68) per
   the W increment sites: EX $3682/$36A4, EE $36C5, CP $36DA (sector
   exit) and $3749 (touchdown pass), EL $3781/$3786:
   - touchdown (ROLLOUT->TAXI->DONE or exit while on ground) calls
     `creditLanding()`: landings++, CP++ iff sv68==10 else EL++;
   - sector exit with sv68==10 (bound for this field, not landed):
     EX++ (EE++ at alt 0);
   - sector exit otherwise: EE++ if alt<1000 else CP++.
   Verified: transit BST->MIA exit = CP+1, EX+0; landed LON->ATL =
   landings=1, completions=1, emergLandings=0.
3. **"Autoland" crashing before the field / into the water.** At
   alt<=0 off-strip the port instantly counted a crash. W $36F8:
   gate (SV68) != 10 -> JMP $37E9 (serve continues; the record
   keeps flying), and the touchdown tests failing likewise fall
   through to $37E9 — no instant crash verdict at ground level.
   Port now: alt<=0 off-strip = the record continues at ground
   level (LANDING-state miss returns to INBOUND and can re-enter
   the strip rectangle or climb away; a scheduled arrival leaving
   the sector at alt 0 counts EE). Verified: marginal final
   (order 0 reaching ground 1-2 px east of the strip rectangle)
   touches down at x=154 with crashes+0.
4. **Phantom conflict accumulation.** Port added
   `conflictSec += CLOCK_PER_TICK` per pair per tick. W $3924
   increments C2 (SV$1A) once per serve visit of the subject record
   while K $8E03 hits (the $38B0 search; frags 1/4 "CONFLICT" speech
   args at $393E-$3945). Port now adds presence-seconds: +1 s/tick
   while any conflict exists. The $8E03 search itself (raw K.PRG
   bytes, load $86E0): skips records with b10!=0, then per byte
   b1/b2/b0 an unsigned half-open window test `CMP #lo(BCC next);
   CMP #hi(BCS next)` with bounds patched into the code by the
   $8D97 helper (subject +/- extent from the $8D8F table
   23,24,23,24,...; altitude bound alt-15..alt+16). The port box
   (|dx|<=46px, |dy|<=23px, |dalt|<=937.5ft on ground points) is
   within one unit of those literal windows. Collision remains
   CR+2, matching the double increment at W $38F7/$38FA.
   Unattended 900-tick runs still show residual conflictSec
   (~110-125 s) and mid-air crashes: those are real proximities of
   traffic nobody is separating (pair tally in diag_stats), not
   phantom counting.

Regression (player mode, demo never used): check_speech,
check_speech2, check_takeoff_clear, check_parked_drawn,
check_altbar, check_altgrid, check_bar, check_visibility,
check_detail_takeoff, check_userfix, check_gen,
check_hold_circle, check_manual_land, diag_original_generator,
check_mouse2, dbg_init3 (SWEEP-CLEAN), dbg_pixels all PASS;
new check_player_stats.ts PLAYER-STATS-OK (roll cadence, marginal
final touchdown + CP credit, transit CP credit, conflict presence
counting). tsc --noEmit PASS.
Open micro-item: the exact EE predicate at $36AC-$36C5 compares
SV$72 against 40 before EE++ ($36C5); the port's alt<1000 rule is
retained pending a full $3604 decode.

## Touchdown verdict before movement; LANDING capture removed
## (user report: aircraft on "autolanding" can lift off from the field)
The port's post-move verdict ran AFTER the altitude step: a plane at
alt 0 in LANDING capture (or INBOUND) that received a climb order
between ticks stepped alt 0->125 in movement before the verdict ever
saw alt<=0, so it lifted off the runway surface like a departure.
W $36E8 runs its tests whenever SV$64 < 0 in the serve, before the
movement step, and the tests consult gate/geometry/heading only —
never the ordered altitude SV$20.  Port now computes the verdict
geometry BEFORE movement and converts alt<=0 + onStrip records
(INBOUND/OUTBOUND) to ROLLOUT regardless of cmdAlt (touchedDown
skips movement that tick).  The port-invented LANDING capture
(d<22 px window forcing cmdAlt=0/cmdHd=rwyHd) is deleted: W has no
capture state, the $36E8 tests are the whole landing logic; off-strip
at ground level the record flies on ($37E9 fallthrough) as before.
Verified: check_manual_land MANUAL-LAND-OK, check_player_stats
PLAYER-STATS-OK (marginal final still touches down x=154, credits CP).

## Complete SID inventory: DAC-only audio, pause frags 40-44,
## $FF = frag 44 (user report: rest of SID sounds missing)
Every SID writer in W/K/N/BASIC/M was enumerated (raw PRG scans for
$D400-$D418 stores + emulator write traces tools/probe_sid3.py /
probe_sid4.py, player mode).  Findings:
- The ONLY audible path is the ESS DAC: N.PRG CIA2 timer-B IRQ
  ($C087 handler chain) writes sample>>1 to $D418 every tick
  (latch $65 -> 9659 Hz); V1 in TEST mode (ctrl $41 pulse / $11
  triangle from the W setups $3309/$33BC/$394D/$44B5) is a DC
  carrier through the LP filter ($D412=$41 from N $C544), so $D418
  volume steps are the waveform.  essData.ts streams (frags 0-39)
  re-captured byte-identical via tools/probe_essrig.py (fresh N
  driver + J.PRG at $9800, manual NMI injection, $01 bit1 gate at
  $C502 modelled): phrase0 matches 4364/4365 (voices 0/1).
- J.PRG frag table has 45 entries (data_ptr, descriptor_ptr);
  entries 40-44 are PAUSE fragments: rig streams are pure idle
  nibble 7 for 257/513/1025/2049/3969 ticks (27/53/106/212/411 ms).
  Builders emit them as timed pauses (readback tail [44,255,...]).
- K $FF dequeue ($8F1C): writes V2 PW hi=$1C, V3 freq hi $00->$81,
  PW $00/$F0 — all on gated voices ($D409/$D40E never gated on;
  N $C544 zeroes $D40E+ each phrase start) — inaudible; then
  A=44 -> N dispatcher plays frag 44 (the pause above).  The
  port's synthesised noise burst for $FF was invented and is
  removed; $FF now pauses 3969 ticks, codes 40-44 pause exactly.
- $80/$81/$82 voice codes: K $8EFF writes pitch params to
  $C56F/$C571 (table $8D8B/$8D8D: $81=(00,FF) $82=(64,FD)) + PW
  writes on silent voices — inaudible, port already silent.
- T.PRG $849A beep (V1 freq hi $3B, ctrl $41) is DAC-carrier setup
  inside T's wait-for-RETURN utility ($844D); no caller in
  W/K/M gameplay (K calls only $8106 sprite / $8112 blit helpers).
- BASIC menus/evaluation: no SID pokes (54272-54296 scan empty),
  evaluation (6.PRG l980-999) prints stats only.  M.PRG: no SID
  stores, no K sound JSRs.  Touchdown/crash/conflict events have
  no SID writes in W (next $D4 store after $3749 is $394F conflict
  speech setup) — silent in the original, silent in the port.

## White flash before message; gate spawn + over-bar icons (user report)

- Activation spawn = gate XY exactly: pool_log first b0/b1 writes at
  creation via $8D77 (record copy) — ATL S1 slot0 b1=44 b0=122
  (step 58408), slot3 b1=196, slot4 b1=124 b0=154.  At 5000 ft
  (trim 15) a top-gate icon top is bitmap row 24.
- K $902D/$8F84/$91AD stamp with NO row clip: $91AD pointer math
  only; emulator stamps for (244,44) record land at rows 24-30
  (cell rows 3-4 = bar area), (244,196) at rows 176+.  The bar
  rows are still radar bitmap (expansion via $858E runs before
  stamps each $902D).  Port inventions removed: stampIcon
  `yy>=40` clip, iconVisible bar gate, spawn y-clamp
  `max(53+trim,...)` (shifted top arrivals down ~24px), and the
  pickNearest `y<40` reject (original cursor $8664 clamps to
  [$20,$C5] — over the bar included).
- hdInit aim point 24px->48px along route: left-gate corridors
  jog back to the edge first (DAL label x=12, mouth x=4), which
  headed arrivals straight off the left edge (DL103 EX).
- Message flash: $8C93/$46B2 write row-4 screen codes with no
  color writes; displayed bitmap cells take the new screen-matrix
  colours while still showing the previous expansion for a frame
  before $902D/$858E redraws glyphs — perceived as the strip
  flashing white before the text (user report).  Port: one frame
  of solid $60 (all-$FF glyph) white row 4 on new message text /
  fresh selection, then the glyphs.  (Forced-$46B2 probe method
  is invalid; fire-hold harness reaches $8127=1 but the serve
  $460B wait loop hangs on the harness CIA reads, so $46B2 itself
  was not captured live — mechanism is static-code + user-visible
  frame sequence, marked accordingly.)
- b10 note: in the unattended harness only b10==0 records reach
  $8F84 ($9071 skips others); b10 is written only at creation
  ($80 parked / $05 inbound / $00 through) and never changes
  unattended — serve/movement clearing is unpinned (harness CIA
  reads freeze movement cadence).  Port keeps draw-all.

## New-aircraft entry (W $333E serve gate, $460B colors, SID snippets) — 2026-12-28

- Timed (non-burst) AIR spawns are created with record b10=5 (SV$74). The
  serve gate decrements SV$74 once per gate pass ((SV$0C&6)==0):
  5->4 fires the $33BC SID blip (V1 noise, freq reg $1C, ctrl $11, AD $0A)
  and redraws the bar column via $4174 with SV$5A=$0F (light grey);
  4..1 letter only ($902D skips b10!=0: no stamp, no movement);
  1->0 activates (SV$5A=0). Letter->icon span user-measured ~60 clock-s
  on the original => port decrements every 15 clock-s. Burst aircraft
  start active (b10=0/128); burst $4174 draws with SV$5A=0.
- $460B is the column COLOR writer (not a key-wait): stores SV$5A to
  $D80E+idx rows 0..3 (queue key $54 value 3; store-before-test = 4 cells).
  Colors: 15 = countdown letter, 0 = active default, 1 = contact/selected
  ($456D), 7 = speaking ($448A, restored after), 4 = cleared ($464E).
  Port previously used 7 for selected — user reported yellow letters.
- SID snippets ARE audible V1 waveforms (register-faithful renders in
  audio/sid.ts): T $849A fire beep (saw, freq reg $3B = 111 Hz), W $33BC
  new-plane noise (freq reg $1C, steps ~53 Hz), W $448A message key-up
  saw (freq reg 4 = 7.5 Hz), W $394D conflict saw (freq reg 4). Supersedes
  the earlier "ESS DAC is the only audible path" conclusion. W $3309
  snippet (noise 30 + $4695/$46B2 loop) still unclassified.
- $41F3 (called from $37FB when dwell<33 && (dwell&7)==0) = low-fuel
  warning builder ("...MINUTES FUEL !": callsign, dwell>>2, $448A).
  $37FB also holds the dwell==0 && alt==0 emergency-landing branch
  (SV$1C++, SV$5E=15, SV$52=16, $448A, $464E cleanup).
- K $9054 wrap quirk ($90A3-$90B6): ((b0-6)&$FF)>=$A0 (b0<6, x<12px)
  shifts zB7 up 8 AND wraps zB5 to the east edge. Port implements
  literally (west spawns stamp at the east edge until x>=12, detail
  clipped); code-verified, visually unconfirmed against the original.
  NYC DL201 (x<12) is the observed case.
- Icon vertical placement: zB7 = b1-trim-5 at every gate — north-gate
  spawns (b1=44, trim 15 @5000 ft) stamp rows 24-30 over the purple
  bar; south-gate spawns (b1=196) stamp rows 176-182, i.e. shifted up
  from the bottom edge by trim+5. $8F84/$91AD never clip rows.

## Audio correction (user report) — $D401 is freq HI; SID LP on speech

- Snippet freq decode corrected: $D401 is the freq HI byte ($D400 lo=0),
  so reg16 = hi<<8: fire $3B=28.4 kHz (envelope tick), new-plane $1C =
  13.5 kHz noise steps, key-up/conflict $04 = 1.9 kHz saw. The previous
  render used the values as freq LO (~1000x too low) — user heard thumps.
- Radio effect: ESS speech now routes through a 1.4 kHz LP (SID filter
  equivalent; N $C544 cutoff lo $F0=240/2047) before the master. Removes
  the 9659 Hz DAC-step aliasing hiss (heard as constant noise under the
  pilot voice; both captured streams' silence floors are clean 7/8).
  Blip saws + new-plane squelch route through the same filter.
- Master gain 0.14 -> 0.45 (user: speech/blips too quiet).
- check_blips guards the reg16 frequencies + speech-filter routing.

## Audio correction 2 (user report) — filter bypassed, ZOH, no selection blip, no contact yellow

- N $C544 re-read: zeroes $D40E-$D417 (filter regs included), then one
  iteration ($C572=1): $D414=$F0 (V3 SR), $D412=$41 (V3 control saw+gate).
  Filter routing 0 / cutoff 0 = BYPASSED: ESS volume steps are
  unfiltered. The 1.4 kHz LP from the previous turn muffled everything
  ("no highs") — removed; speech connects straight to master.
- Resampling back to zero-order hold (DAC steps at 9659 Hz): the step
  spectrum is the radio grit; linear interpolation was the hiss source.
- Selection/FIRE blip removed (user: invented — T $849A 28 kHz saw is
  not a game sound). sid.blip kinds: newplane / keyup only.
- Yellow (7) column belongs to $448A serve-event messages only; the
  contact/selection path never yellows — port yellow-on-contact removed
  (user: flashes white, then stays yellow). Selected column = white (1)
  steady, per $456D.

## Audio correction 3 (user report) — snippet saws removed; profile LP opened; frags 40-44 silence-verified

- Rig re-gen (tools/probe_essrig.py gen): phrases 40-44 are constant
  nibble 7 (3970 ticks for 44) — the $FF squelch is silence in the
  original; port silent pauses are correct. No static bed exists.
- Keyup ($448A) and conflict ($394D) saw blips REMOVED (inaudible at
  DAC-idle volume in game; user: "invented sounds"). Selection blip
  already removed. Only the new-plane squelch ($33BC) remains, at
  snippet level (0.3 gain into master).
- Profile filter '6581-r2' opened 5.2 kHz -> 14 kHz: the 9659 Hz DAC
  step harmonics above 5 kHz are part of the ESS grit/radio character;
  the old cut removed them. (V3 freq is never written during playback
  — $C544 init only — so $D418 captures are the complete waveform.)
- If speech still sounds wrong, next suspect is rate: PAL 9659 Hz vs
  NTSC 10027 Hz (latch $65=101 @ 985248/1022730 Hz) — ~4% pitch.

## Audio correction 4 (user report) — $FF is a V2 TEST carrier: squelch clicks + loud pilot channel; ROGER data verified

- essData phrase 19 (both voices) re-captured with tools/probe_essrig.py:
  byte-identical to shipped data (7720/7721, 8510/8511 samples). The
  "roger" phrase was always in the port; inaudible-as-roger because
  of the missing $FF rendering below.
- Register map settled from K/N code (7 regs/voice): V3 ctrl $D412,
  V2 ctrl $D40B, V1 ctrl $D404; AD/SR follow each ctrl. N $C544 zeroes
  $D40E-$D417 (V3 freq/ctrl/AD/SR + filter) then sets V3 SR $F0 and
  V3 ctrl $41 (triangle gated, freq 0 = frozen DC carrier).
- K $8EE0 $FF branch: V2 freq hi $1C, ctrl 0->AD 0->SR $F0->ctrl $81
  (TEST+gate: constant max output), then N dispatch 44 (frag-44
  pause at volume 7). $81/$82 set V2 SR $80; $FE clears V2 ctrl.
  While TEST is on, pilot phrases sum carrier+TEST = (1+env)x:
  env 1.0 after $FF, 8/15 after voice select. Steps at $FF/$FE
  (idle volume 7) are squelch keying clicks.
- Port playRadio now renders this: clicks (0.47x step, 0.22x env
  changes) and (1+env) gain on phrases under TEST (roger 1.533x;
  whole pilot answer in contact; emergency builder). $80 flush
  clears the carrier, like K $8EAC. Tower phrases untouched
  (direct to master). check_radio.ts added; suite 27/27.

## Audio correction 5 (user report) — $81 is NOISE+gate (TEST is bit 3): V2 hiss bursts/underlay; correction 4 retracted

- User: correction 4 (TEST clicks + 1.53x boost) was invented —
  pilot sounded drunk. Root cause: wrong SID ctrl bit layout.
  Real layout: bit7 noise, bit6 pulse, bit5 saw, bit4 triangle,
  bit3 TEST, bit0 gate. K $FF writes ctrl $81 = noise+gate (NOT
  test): V2 noise gated on, AD 0 / SR $F0 / freq hi $1C, frag 44
  dispatched. $81/$82: SR $80 + freq hi $07. $FE/$80: ctrl 0.
- Hardware sum during pilot transmissions:
  vol(t) x (V3carrier + env x V2noise) — squelch hiss burst
  (0.41 s, env 1, 13.5 kHz steps) over frag-44 pauses, then hiss
  under pilot phrases (env 8/15, 3.4 kHz steps), scaled by the
  instantaneous volume nibble. Tower phrases: noise off, clean.
- Port: boost/clicks removed; playRadio mixes V2 noise into
  pilot phrases (out = s + env*n*(s+1)/2) and schedules hiss
  over pauses while noise is on. check_radio.ts updated;
  suite 27/27.
- Superseded readings: snippet ctrls under the real bit layout:
  $33BC $11 = triangle+gate (13.5 kHz, ~inaudible); $448A/$394D
  $41 = pulse+gate with pulse width 0 (silent). Removals stand.

## Audio correction 6 — RETRACTED same day (user: freezes everything)

The deepsid-engine integration (one commit) was reverted entirely
at user demand: it froze the game. public/engine/ and
audio/engine.ts removed; sid.ts back to nibble playback (with the
correction-5 $FF hiss layer). org_prg/Kennedy_Approach.sid kept
(user's own commit f032bcf). Do not re-integrate a synchronous
WASM renderer on the game thread.

## Audio correction 7 — author's WebSID core (wozzle-c64)

Correction 6 (deepsid backend glue) remains RETRACTED — it froze
the game.  The engine now is the author's own proven core from
Loleus/wozzle-c64, copied verbatim (`game/src/audio/webSid6581Core.ts`
+ embedded WASM `webSidWasmBinary.ts`, inflated with `fflate`),
playing `org_prg/Kennedy_Approach.sid` (base64 in
`kennedySidBinary.ts`).  The RSID has 40 subtunes; subtune N is
ESS phrase N (duration-verified for all 40).  Each subtune is
rendered in both of the game's pitch sets — pilot `$82` native,
tower `$81` (`$C56F=$00/$C571=$FF` patched bytes) — by
`sidEngine.ts` as a background preload after the first gesture.

Kennedy's driver does not restart through the core's
`selectSubtune` (verified: emu stays silent after any render),
so every phrase uses a fresh core instance.  Renders are aligned
to the essData tick streams by envelope cross-correlation
(offset+scale search, init-burst exclusion) and cached;
`sid.ts` prefers them and falls back to the nibble buffers for
anything not yet rendered.  The correction-5 V2-noise overlay
for `$FF/$81/$82` fragments stays in `sid.ts` (those register
writes are not part of any subtune phrase).

## Audio correction 8 — pilot pitch, continuous hiss, chunk clicks

Reported: pilot pitch wrong; radio hiss chopped during messages
(should be continuous); pops instead of parameter-change sounds;
other sounds missing.

Pilot pitch (measured, VICE-style DFT of renders vs essData
nibble spectra): demo-body pilot ($82) render peaks at ~1408 Hz;
game capture (essData V1) formant family ~450-530 Hz.  Tower
render ~488 Hz matches V0 ~450 Hz.  Root cause: demo base byte
$C56D=$98 vs game $50 (K never writes $C56C/$C56D; the $FD
base-set dispatcher $C518 is never dispatched by the game
builders) — the pilot scene computes freq = base + offset
($C1E7), so demo pilot timbre != game pilot timbre.  Patching
demo base/state block to game values only rumbles (measured);
a game-body SID (J.PRG@$5000 + N.PRG@$C000 + demo init wrapper
at $8000) stays silent (game boot semantics differ).  Fix:
pilot phrases use the essData nibble captures (game vol(t),
pitch previously approved); tower keeps the correction-7 engine
renders (40 phrases, ~10 s background preload).

Chopped hiss + pops: correction-5 mixedBuffer modulated noise
by (sample+1)/2, which for engine buffers gates noise at
carrier rate, and per-fragment scheduleNoise chunks clicked at
every boundary.  Now one continuous noise buffer per message:
amp = env(t) x vol(t)/15, vol(t) from essData nibbles (idle
7.5/15 in pauses), env steps ramped 128 samples, tail fade;
phrase buffers get 2 ms edge fades.  check_radio rewritten for
the unified model (RADIO-OK).

Parameter-change sounds: none are audible in the original —
W snippets $33BC/$394D/$448A write only $D401/$D404/$D405/$D406;
pulse-width regs $D402/$D403 are never written (zeroed at
$C544 speech init) so the blips are silent in emulation; the T
fire beep ($849A, $D401=$3B = 28.4 kHz) is ultrasonic.  The pops
heard at transmissions were our noise-chunk boundaries (now
removed).  No invented sounds added.

## Audio correction 9 — end-of-radio bang, tower pitch, UI silence proof

Reported: radio ends with a "shot"; tower voice now too high;
no UI sound effects.

Bang at transmission end/stop: stopRadioQueue hard-stopped
sources mid-waveform (every message head $80, clear() at shift
end) and the $FE env cut was 128 samples.  Now all radio
sources route through a fade gate (12 ms down / restore before
the next message's first phrase), env ramps are 640 samples
(~13 ms), noise tail fade 15 ms.  check_radio asserts the gate
fade + restore.

Tower pitch: fine tempo search (k step 0.004) shows the engine
align tempo was already right (k 0.95-1.06, envelope corr
0.85-0.92) — the perceived height is carrier buzz (~488 Hz
demo render) vs DAC-direct game capture (~450 Hz, previously
approved).  Both voices now play essData captures; the WebSID
engine stays in the repo behind USE_ENGINE_TOWER=false for
audition.  (In correction 7 the tower was still on captures
during the audition because the both-voice preload had not
finished — that is why only the pilot was flagged then.)

UI sounds: verified absent in the original.  T fire beep $849A
writes $D401=$3B, AD/SR, then $D406=0 — gate off; pulse width
$D402/$D403 never written anywhere (zeroed at $C544), so the
beep and the W snippets ($33BC/$394D/$448A, PW=0) are silent in
emulation.  No other SID writes exist on UI paths in T/W/K.
Original UI = ESS speech + $33BC new-plane squelch only.  The
port reproduces that; no invented UI sounds added.

## Audio correction 10 — W SID snippets decoded; readback-on-centre (2026-12-28)

**Correction 9's UI-silence paragraph is RETRACTED.** Its mechanism
read was wrong (and the user rejected it): the snippets do NOT pop
the caller's stack. Each snippet calls `$87A5` (pushes word0=$0000),
reads that just-pushed word into `$D404` (=0 by construction), pops
it, writes `$D405/$D406` immediates, then `$D404=on`. Verified live:
isolated `$3309` runs (zero stack and `[0x11,0x81,0,0]` stack) both
write `$D404=00,$D405=02,$D406=00,$D401=$1E,$D404=$41`; live `$33BC`
(step 4283815) writes `$D401=$1C,$D404=00,$D405=$0A,$D406=00,$D404=$11`.
The sounds ARE in the game (user was right); the earlier
"PW never written / gate off" argument was also wrong ($26AB writes
`$D403=$08`, PW=`$800`, and snippets set `$D401` immediates).

Decoded snippet finals (freq reg = `$D401<<8`, Hz = reg x1.8795):
- `$33BC` (serve-gate==4, new aircraft): triangle `$11`, `$D401=$1C`
  (13.5 kHz), `$D405=$0A` (S=10), `$D406=$00` — instant attack held
  at sustain 10/15 until the periodic `$3B34` mute (~0.55 s in the
  frozen-clock trace).  Port was rendering noise squelch (wrong
  timbre) — now a held triangle whistle (13472 Hz, 0.5 s).
- `$448A` (8 callsites: EX exit `$367A`, EE exit `$369C`, touchdown
  `$3799`, conflict-class `$37E0/$3874/$3CF9/$3D84`, low-fuel tail
  `$42BD`) and `$394D` (fallthrough after the conflict text print,
  C2++ context `$3924`): pulse `$41`, `$D401=$04` (1.9 kHz),
  `$D405=$00`, `$D406=$80` — A0 D0 S0, instant decay to sustain 0:
  a ~15 ms click.  Port renders the click, wired to touchdown credit
  (`creditLanding`), EX/EE exit verdicts, and the conflict rising
  edge (`onEvent('conflict')` -> `sid.conflict()`).
- `$3309`: pulse `$41`, `$D401=$1E` (14.4 kHz), `$D405=$02` (S=2),
  `$D406=$00`, speaks phrase 3 + status.  Trigger is the serve-entry
  test at `$3301/$3304` (`$8B40` = compare SV$5E vs SVAR$01); SV$01
  semantics unpinned — NOT rendered yet.
- `$3B34`: periodic `$D404=0` mute + `$8A2F` queue housekeeping.

Parameter-change sound in the original is SPEECH, not a waveform:
the `$2B01` adjust loop speaks ESS phrase 8 per iteration while the
stick is deflected (SV$12!=0); on centre (`$2B59`) it speaks phrase
25 then falls into the `$2F67` readback.  Port (keyboard adaptation):
held arrow/WASD repeats tick phrase 8 (0.32 s rate limit, `stickTick`);
arrow RELEASE transmits phrase 25 + readback iff the order changed
since the last transmit (`keyDirty`, consumed by any readback/contact);
Space/fire airborne now speaks readback (was contact), ground keeps
contact; pointer path unchanged.  T `$849A` fire beep (`$D401=$3B`,
28.4 kHz) still not rendered (ultrasonic).

Tests: `check_blips` (whistle/click osc + freq), `check_audio`
(conflict = exactly 1 osc, other UI entries silent), new
`check_keyrel` (tick rate limit, bare-release silence, phrase-25 +
readback on release, dirty consumed, Space=readback); full suite
green, tsc+vite build pass.

## Audio correction 11 — hiss/voice balance (user audition: "radio louder than messages")

Measured (fake-AC capture of `playRadio([129,19,255,130,19,255,254])`):
voice phrase RMS 0.168 (tower) / 0.139 (pilot), noise underlay RMS
**0.181 — louder than both voices**, peak 0.52.  The raw
`env x vol/15` hiss masked the speech energy (broadband, continuous
through word gaps) and buried the correction-10 snippet clicks.
Fix: `NOISE_GAIN = 0.3` on the continuous noise buffer (hiss RMS
~0.054, ~9 dB under the quietest voice; continuous squelch presence
kept).  Voice path untouched (peaks 1.0).  Snippet click level
0.3 -> 0.45, `$33BC` whistle 0.16 -> 0.22 (presentation gain only;
envelopes/frequencies unchanged).  New `check_levels` asserts noise
RMS < 0.5 x quietest voice RMS; `check_radio` burst expectation
updated (mx 0.5 -> 0.15).  Wiring audit: `onBlip`/`onEvent`/`onRadio`
assigned on the same per-shift radar instance; keyup/keydown paths
verified (lines in App.tsx) — correction-10 sounds fire, they were
masked/inaudible (13.5 kHz whistle is at the edge of laptop-speaker
response, as on the original TV speaker).

## Audio correction 12 — $33BC whistle removed (user-verified inaudible)

Correction 10/11 rendered $33BC as a held 13.5 kHz triangle whistle.
The user rejected it outright: no such whistle exists in the game.
The register decode stands ($D401=$1C, ctrl $11, $D405=$0A sustain
10, $D406=$00 — isolated/live probes), but audibility does not
follow from registers alone: the gate is cleared by the $3B34-path
mute (`$3B31 STA $D404` with the $87A5-pushed 0, reached by
fallthrough — no JSR callers) and 13.5 kHz sits outside the
TV-speaker response of the original setup.  Inference from
registers was wrong a second time (cf. correction 9); the user's
ear on the original wins.  `blip('newplane')` is now a no-op;
$448A/$394D clicks and the readback paths are unchanged.
`check_blips` asserts newplane creates no source.

## Audio correction 13 — phrase-3 paint sound: new-plane strip + selection

User-directed (find the PLACES and TIMES of sounds; named the
new-plane strip and plane selection).  Found in W: the `$460B`
column painter timed-queues an ESS **phrase 3** speak at EVERY
paint (`$87A5` stack hygiene, `#$03` `$8863`, `#$54` `$8AAF` tag
$54/Y=$2A; painter then waits the tag while painting rows).
Paint callsites (11): `$30CC,$39A5,$39AD,$39F3,$39FB,$3A67,$4179,
$4508,$4543,$4579,$465A`.  The user's two moments:
- new-aircraft strip: serve-gate==4 -> `$33BC` (inaudible writes)
  -> `$4174` -> `$4179 JSR $460B` — phrase 3 speaks as the strip
  column paints;
- selection: fire tap ($8127=1) -> `$456D` -> `$4579 JSR $460B` —
  phrase 3 speaks in the CURRENT voice (plain $C080 speak, no
  squelch bracket).  Phrase 3 = 0.44 s ESS word (both voices).
T `$849A` fire beep fully decoded: press edge `$8463` + hold
threshold `$848A` write `$D401=$3B` (28.4 kHz), `$D404=0`,
`$D406=0`, `$D405=$01` (S=1), `$D404=$41` — ultrasonic fundamental,
NOT rendered (same audibility class as `$33BC`; the audible
selection sound is the phrase-3 paint speak).
Port: `select()` new id -> `onRadio [3,254]`; stage 5->4 ->
`onRadio [3,254]` (onBlip 'newplane' removed; 'event' clicks stay).
`radioVoice` persists across messages (default tower = hardware
init `$C56F=$00`).  New `check_phrase3`; `check_stage` updated;
suite 31/31, tsc+vite pass.

## Audio correction 14 — correction 13 RETRACTED; attack-transient ticks + mouse ticks

Correction 13 misread the `$460B` timed queue: `$8AD8`'s due path
compares the queued word against the tag timer and DISCARDS the
entry — the word (`#$03` at `$461D`, `#$05` at `$44DD`) is a WAIT
COUNT in tag ticks, never a speech code.  No phrase 3 speaks at
paints.  The port's `[3,254]` speaks (which the user heard as a
short noise instead of a sound) are removed.
What DOES sound at the user's two moments is the envelope-attack
transient of the decoded gate writes:
- selection: T `$849A` at fire-press edge (`$8463`) and hold
  threshold (`$848A`) — pulse 28.4 kHz, S=1; fundamental
  ultrasonic, attack step audible -> short quiet tick render
  (`blip('fire')` from `beginFire`/`fireSelected`);
- new-plane strip: `$33BC` triangle gate-on S=10 -> attack step
  -> tick render (`blip('newplane')` at stage 5->4; no sustained
  whistle, correction 12 stands).
Ticks are decaying noise bursts (the step spectrum), levels from
the sustain steps (S=1 -> 0.1/4ms; S=10 -> 0.3/6ms).
Also: mouse-drag deflection now ticks ESS phrase 8 from
`update()` while deflected (W `$2B01` loop; keyboard repeats
already ticked from App keydown) — altitude drags are no longer
silent.  Tests: `check_clicks` (new), `check_blips` (tick sources),
`check_stage` (newplane tick), `check_phrase3` deleted; suite green.

## Audio correction 15 — tick chain fixes (DC thump, tick backlog, dead phrase-25)

User audition: selection tick sounded like a quick DC shot;
parameter changes inaudible (zero), confirmed altitude/heading
should be audible.  Sim-level probe proved emission (mouse drag:
phrase-8 ticks + release readback fire), so the faults were in
the render/queue chain:
- `blipTick` had no filtering: a raw decaying noise burst reads
  as a DC thump.  Added a 900 Hz high-pass (the audible artifact
  is the step edge).
- `stickTick` emitted `[130,8,255,254]`: the `$FF` bracket adds a
  0.41 s frag-44 pause per tick (0.82 s of audio per queue entry)
  — ticks backlogged seconds behind themselves during drags,
  burying the word and delaying the release readback.  The
  original `$2B01` loop speaks phrase 8 PLAIN via `$4695` in the
  current voice.  Ticks are now `[8,254]`, gate 0.32 -> 0.42 s
  (phrase length + $FE gap, back-to-back like the blocking loop).
- `keyReleaseTransmit` queued `[130,25,255,254]` before the
  readback, but the readback's leading `$80` flush stops the
  queue — the phrase-25 prefix could never sound in the port's
  span model.  Dropped; release transmits the readback directly
  (the audible confirmation the user asked for).
Tests: `check_keyrel` updated; suite green (see run log).

## Audio correction 16 — ticks replaced by true-frequency tone pips

User audition: HP'd ticks = very quiet DC, "clips not sounds".
Re-read `$456D` in full: head + newly read tail ($45B6-$45E2:
SVAR ops, `$8D6A`, timed wait #$58, `$46B2` status, RTS) — no
speech pushes, no SID writes.  The ONLY sound-producing writes
at selection/strip remain T `$849A` (press + hold edges) and W
`$33BC` (serve-gate==4) gate-ons.  Rendered now as SHORT TONE
PIPS at the true register frequencies (noise ticks deleted):
- `$33BC`: triangle 13472 Hz, level 0.3 (S=10 class), 25 ms hold
  + 12 ms decay.  Duration bounded by the user's verified fact
  (no whistle in the original — the $3B31-path mute clears the
  gate quickly; exact real-loop cadence unmeasured, probe clock
  was frozen).
- `$849A`: square 28388 Hz, level 0.12 (S=1 class), 12+8 ms.
  Fundamental is ultrasonic; whatever alias the output chain
  produces is the artifact (as on the original/emulator chain).
`check_blips` updated (osc + freq for both pips); sim kinds
unchanged ('fire'/'newplane'), suite green.

## Host fix — duplicate rAF loop guard (clock ran 2x)

User report: game clock suddenly ~2x fast.  Sim-side rate measured
correct in isolation (CLOCK_PERIOD_S=58/50, 1 game-s/tick: 8 ticks
per 10 s probe; recent sim diffs verified clock untouched), so the
2x was host-side: an HMR remount left a second animation loop
alive, both loops feeding `update(0.02)` -> exactly double clock
(and double movement).  Fix: module-token guard in App.tsx — each
loop captures a token, self-terminates when superseded; cleanup
clears the token.  No sim constants changed.

## Audio correction 17 — drag ticks paced by serve tick (loop/hang fix); clock record corrected

User report: mouse press + parameter drag loops a synthesis
fragment / hangs.  Cause: correction 14 emitted phrase-8 ticks
from `update()` at frame rate behind a 0.42 s wall-clock gate —
back-to-back fragment loop with the queue never draining.
Fix: drag ticks now emit from `stepTick()` (serve-round cadence,
sparse; the 0.45 s phrase always drains between ticks), matching
the $2B01 loop's blocking-speak-per-iteration pacing.  Keyboard
repeats keep their App-keydown path.
Clock, for the record: the original pace is serve-load dependent
(user-established; demo traces do not transfer to the player
clock — the ka_clk 58/50 fit was a DEMO measurement, retained in
the port only as a flagged abstraction).  The token guard of the
previous host fix does not change game pace and cannot kill
pre-guard duplicate loops in an already-running tab (hard
refresh does); it stays as cheap insurance.  Player-mode
serve-paced clock remains open work, not demo-measurable.

## Host/audio — HUD no-change guard, tick gate 1.0 s; latency root named

User report: game on a thin thread, synthesis near-hanging,
aircraft react with delay, crackles instead of sounds.
Benchmarks (node, 20 aircraft): stepTick 0.003 ms, prepareFrame
0.043 ms, update 0.001 ms — sim/render JS is NOT the bottleneck;
playRadio buffer generation ~4.5 ms per long message (periodic
hitch at message starts remains, accepted).  Fixes applied:
- App HUD poll (120 ms) set a fresh state object every time,
  re-rendering the tree ~8x/s regardless of change.  No-change
  guard added (booleans compared).
- Keyboard-hold ticks (0.42 s gate vs 0.45 s phrase) grew the
  speech queue without bound during long holds.  Gate now 1.0 s:
  queue always drains between ticks.
Named root of "planes react with delay": ALL order/movement/
verdict effects quantize to the 1.16 s engine tick (the fixed-
period abstraction), so a heading order bends the path up to
~1.16 s late; the original serves at ~40 ms pass cadence.  The
structural fix is sub-tick movement (movement+verdicts at fine
cadence, clock/gen/stage at coarse cadence) — a staged refactor
of the most-verified code path, NOT done hastily here; it is the
next piece of work, with the full suite as the gate.

## Audio correction 18 — pip frequencies were x32 wrong; crackles were the invented pips

User: crackles are from INVENTED sounds, not CPU/GPU — why
inventing again.  The previous turn's CPU/GPU/HUD diagnosis is
WITHDRAWN as speculation (the a29f01b HUD guard and 1.0 s tick
gate stay as harmless hardening only; they were never proven
crackle fixes).

Root cause found by reading the snippet bodies in W.asm/T.asm:
correction-16 "true frequencies" used Hz = $D401 x 1.8795
(i.e. hi x 985248/2048-style) instead of the SID formula
Hz = ($D401<<8) x 985248 / 2^24 = $D401 x 15.03 — a 32x error.
Rendered 13472/28388/1927 Hz ultrasonic/aliased pips were
literally the crackles.  ADSR nibble reads in the old comments
were also wrong; verified bodies now:
- $33BC: $D401=$1C, $D405=$0A (A0 D10), $D406=word0=0 (S0 R0),
  $D404=$11 triangle gate.  -> 421 Hz decaying triangle.
- T $849A: $D401=$3B, $D405=$01 (A0 D1), $D406=0 (S0 R0),
  $D404=$41 pulse gate.  -> 887 Hz decaying square.
- $394D/$448A: $D401=$04, $D405=word0 (A0 D0), $D406=$80
  (S8 R0), $D404=$41.  -> 60 Hz square thud-click.
$D400 lo byte: only write is the init zeroing loop (W $2695
STA $D400,Y) — lo stays 0, F = hi<<8 confirmed.

Fix: renders retuned to 421/887/60 Hz; comments and check_blips
corrected.  Durations remain PROVISIONAL short gates — real
gate-off timing (voice-off loop clearing $D404) is unmeasured
and needs a player-mode emulator trace (gate-on -> gate-off in
cycles) before any duration claim.  No new timbres invented.

## Host pace — verified 1:1; clock constant still a demo-fit placeholder

User: sounds appeared (correction 18 confirmed working) but
everything runs too fast; clock ticks faster than 1 s, used to
go slower; planes move faster too.  Sounds untouched this turn.

- Host theory (fixed update(0.02) per rAF scaling with refresh
  rate) WITHDRAWN after reading App.tsx: the loop accumulates
  real rAF dt into palAcc and calls update(0.02) per 0.02 s of
  real time (cap 4/frame, dt clamp 0.05).  Sim constants verified
  in Node (clock_probe: 8 ticks/10 s).  Host delivers 1:1.
- CLOCK_PERIOD_S = 58/50 = 1.16 s is the base of the removed
  demo-trace exponential fit clockPeriodS(airborne) (git
  a71e7ce replaced it with the fixed constant in the
  de-invention pass; pre-a71e7ce builds ran slower under load —
  the user's "used to go slower").  Restoring the exponential
  would be demo derivation — forbidden by the user.  Constant
  NOT changed this turn (any new number would be invented).
- Player-mode measurement progress (probe_clock3.py):
  * Old probe_clock watched $86AC = SV$38 — wrong cell.
    SV$26 word = $8694/$8695 (SVAR base $8660, word=base+2V).
  * $36C0 law decoded: in verdict-tail blocks ($366B/$368D ->
    $36AC), when SV$72 == 40: SV$26++, SV$42=0; SV$06++
    unconditionally in the tail.  ($89E5=INC, $89EE=DEC.)
  * Poked active records ($9400+, stride 16, b10=0) never reach
    $36AC: serve/movement/verdict paths need creation-path
    state; pokes are inert.  SV$26 unchanged in 10M-cycle runs.
  * Loop ($2303 entry) period measured: 16.9 ms empty pool,
    19.9 ms with 8 poked records (+~0.37 ms/aircraft-sweep) —
    load dependence confirmed numerically at sweep level.
- Next: player-mode run with aircraft created by the game's
  own generator/entry path (full BASIC 6.PRG setup), observe
  SV$26 increment spacing vs airborne count, derive period
  law from that.  Until then the fixed 1.16 s stands as a
  flagged abstraction — pace complaint remains OPEN by design,
  not by oversight.

## Player-mode pace measurement — live serve achieved; cadence not yet trusted

Continuation of the serve-paced clock investigation (user:
keep working; sounds untouched).

- probe_clock8 (player mode: setup_variables + SV$30=1 so the
  $2303 head takes the $26DE serve path): the game's own
  generator creates aircraft ($4170 store-backs; templates
  plausible: alt b2=80, dwell 60/240, dest idx, letters), serve
  runs ($3A79 -> $8D6A write-backs), aircraft move (position
  bytes change).  3 airborne + 2 others from 5 created.
- $36AC/SV$26 is NOT the free-running clock: $36AC never reached
  in 20M cycles of live serve (verdict-tail only).  SV$26
  increments nowhere in normal serve.  Pace lives in the serve
  cadence: sweep ($2303 entry) ~16.5k cycles, serve-visit per
  aircraft ($3A79) every ~739k cycles (0.75 s) at 3 airborne,
  gated by the $8121 speech throttle (reload 60, IRQ-decayed;
  $3100 shortcut 237x vs $3106 serve 481x in 12M cycles).
- Step interval 0.75 s => clock-s 0.375 s IF the movement law
  "1 step per 2 clock-s" is applied — but that contradicts the
  user's report (port at 1.16 s/tick feels too FAST vs the
  original), so probe setup fidelity is suspect: SVAR cells
  beyond setup_variables' mirror (e.g. SV$5C = bank value
  34393) are not BASIC-initialized.  KACPU also copies memory
  (cpu.mem is not the caller's bytearray — earlier pool
  sampling read the stale copy).
- NOT implemented: no period change from these numbers.
  Next: mirror BASIC 6.PRG setup (analysis/6.asm) beyond
  line 940 (SV$5C, SV$44, ...), re-measure step interval vs
  airborne count (1/3/6/10), derive period(airborne) from
  step interval / 2.  Sounds untouched.

## Pace dependence measured; absolute calibration blocked on BASIC setup

User hypothesis (queue at start -> wild clock) tested in
player mode (probe_clock9, real airborne template poked at
N=1/3/6/10, parked fillers):
- Step interval: 0.750s @1, 0.750s @3, 1.020s @6, 1.895s @10
  airborne.  Parked/queued records (15 @ 3 airborne): no
  effect (0.752s).  Queue hypothesis refuted; airborne count
  is the load, flat at low counts then slowing.
- probe_clock10 (natural run): SV$44 is a creation counter
  (0->4 over the 5 creations), NOT an interval; the $3418
  SV$42-reload block never runs.  SV$72 (40192), SV$74 (34352),
  SV$5C (34393) are NEVER written by game code in 12M cycles —
  bank-image garbage standing in for BASIC-initialized values.
  setup_variables mirrors BASIC lines 590-940 only; the serve
  path reads cells BASIC sets beyond line 940.
- Absolute step intervals from this setup are untrusted (and
  their direction contradicts the user's report).  Period
  NOT changed.
- Next: read-before-write audit of SVAR cells in a natural
  run -> the exact set needing BASIC values; take values
  from 6.PRG (analysis/6.asm, tokenized BASIC at $0801);
  re-measure step interval vs airborne; derive
  period(airborne) = step/2.  Sounds untouched.

## Pace mechanism found: speech-throttle-gated serve; addressing corrections

- SVAR addressing corrected: $86EE/$8708 use $8660+Y (Y = byte
  offset; W writes the index in hex).  True SVAR = $8660-$86DF.
  Retracted wrong-cell conclusions: probe_clock3 "SV$26=$8694"
  (real SV$26 = $8686, never written in serve); probe5
  "SV$5A=$CACA garbage" (real SV$5A = $86BA, sane values);
  probe10 SV44/SV42 watches (SV$44=$86A4, SV$42=$86A2 never
  written in player serve; $3418 block unreachable there).
  The SV$30 poke in probes 4-10 hit the wrong cell ($869C;
  W reads $8690) — all probes ran the same serve path;
  step-interval data unaffected.
- Mechanism (probe_clock13): serve visits are gated by the
  $8121 speech throttle at $30F0-$3106: a pass serves iff
  2*SV$0A >= $8121 (SV$0A max 29 observed); $8121 reloads to
  60 on speech enqueue and decays 1 per CIA IRQ (34090 cyc).
  Pinning $8121=60 every IRQ: serve entries 481 -> 1, movement
  steps stop entirely.  Natural (system speech only): step
  0.750s @3 airborne.  More airborne -> more speech events ->
  more throttle reloads -> slower pace (probe9 shape) —
  matches the user's load-dependence report mechanistically.
- No clock-counter cell exists in serve; game time IS the
  gated serve cadence.  Port fix = throttle-gated sub-tick
  movement (staged work; needs SV$0A semantics pinned first,
  then suite-gated refactor).  Period constant untouched.
  Sounds untouched.

## Pace implemented: speech-throttle-gated sweep law (player-mode derived)

- SV$0A pinned: slot index 0..25 round-robin ($30F6/$333E);
  $8121 reload = phrase duration at $4695 dispatch (port:
  flat 60, flagged).  Serve completion additionally gated by
  SV$74/SV$0C state in the original (visit ~14% of gate
  entries) — port approximates via the sweep-count law.
- sim.ts: CLOCK_PERIOD_S (58/50 demo-fit) REMOVED.  Tick time
  now accumulates only gate-passing sweep opportunities
  (16.94 ms each; pass iff 2*slotCursor >= throttle; throttle
  reloads 60 on radio dispatch, decays 1 per 34.6 ms IRQ).
  1 clock-s = 21 sweeps x sweepCycles(airborne)/16690
  (16690 cyc <=3 airborne; quadratic fit 24590@6 / 46875@10 —
  player-mode probe_clock9).  Turbo path unchanged (gate
  skipped, 5-IRQ tick — original law).
- check_pace added: no-speech delta 28/10s @2 airborne
  (formula-exact), speech-rearmed delta 0, turbo 57.
  Full suite green (29 checks + pace), TSC+vite PASS.
- Known approximations: original clock-s counts sweeps
  regardless of gate (gate skips serves, not sweeps); the
  port single accumulator slows clock+movement together
  under speech.  Splitting clock (sweeps) from movement
  (visits) is the staged sub-tick refactor.  Flat-60 reload
  likewise approximate (true reload = per-phrase duration).
- Sounds untouched.

## Pace stage 2: clock sweep-counted; movement on gated visits

- stepTick split (surgical, behavior-preserving where driven
  per-tick): clockStep() = clockSec++, timetable generator,
  integrateStick, drag ticks (correction 17 cadence), entry-
  stage countdowns.  serveStep(a, csDelta) = route capture,
  touchdown verdict before movement, ground/airborne step,
  sector-exit verdict, hold delay (csDelta scales rollT/stepT/
  turnAcc/delay; turbo/direct stepTick passes csDelta=1 and is
  byte-equivalent in behavior).  checkConflicts extracted
  (called after clockStep in normal serve; at wrapper end in
  turbo path, preserving legacy order there).
- Normal serve: clock-s every SWEEPS_PER_TICK(21) sweeps
  regardless of gate (original law); movement steps on
  gate-passing visits (2*slot >= throttle) when the aircraft's
  sweep accumulator reaches 42 (= 2 clock-s).  Opportunity
  interval = sweepCycles(airborne)/985248 (probe_clock9 fit).
- check_pace updated: clock delta speech-invariant (160=160
  over 60 s), movement steps 12 natural vs 0 speech-rearmed,
  turbo 57 unchanged.  Full suite green, TSC+vite PASS.
- Remaining approximations: flat-60 throttle reload (true
  reload = per-phrase duration at $4695); conflicts checked
  at clockStep in normal serve (original: inside visits);
  21-sweeps and sweepCycles fit carry probe error bars.
- Sounds untouched.

## Pace stage 3 (correction): clock counts gate-passes, not sweeps

User report after stage 2: clock races (~3 ticks/s) while
aircraft stand still; evaluation pay identical every shift.
Root: stage-2 counted clock-s from raw sweeps (the 21-sweeps
fit was taken at the single natural probe point, where
sweeps/gate-passes/visits are indistinguishable).  Under
player speech the gate shut movement but the clock kept
racing, freezing stats (delay/conflict/credits never
advanced -> identical pay regardless of play).  The user's
evidence (original clock slow under speech) selects
gate-passes.
Fix: clock-s = 15 gate-passing passes (probe fit: ~29.5
gate-passes per movement step = 2 clock-s @3 airborne);
movement visits unchanged (42 slot-pass accumulator).
Turbo unchanged.  check_pace: clock 228 vs 6 (speech),
steps 13 vs 0.  Suite green, TSC+vite PASS.
Pay formula untouched (check_player_stats green); flat-pay
symptom traced to frozen stats under stage 2.  Sounds
untouched.

## Pace stage 4: $8121 reload law measured (per-dispatch constants)

- Probe14 (12M steps natural serve, write-watch $8121):
  $4695 dispatch NEVER executes unattended (player-input
  paths only); $8121 writes are IRQ DEC ($837E) plus x17
  constant 60 at $3BF1.  So the "reload 60" is a hardcoded
  LDA #$3C at $3BEF (serve-internal block after the $3BDC
  SV$0A test), NOT a phrase-duration dispatch.  Retracts
  "reload = phrase duration at $4695" (6474ba3 entry) and
  the site attribution in 5fbf077 (value 60 stands).
- $4695 reload decode: LDA $8630,X = lo byte of the word the
  caller pushed ($8863 imm) immediately before JSR $4695.
  All 13 sites enumerated statically: push 1 ($2A25/$3A0D),
  8 ($2A82/$2AD6/$2AFE/$2B48 -- phrase-8 stick paths),
  25=$19 ($2B56, centre confirm, then JMP $2F67 readback),
  120=$78 ($2C5E/$2DD8 -- contact builders), 3 ($3338/$4555),
  4 ($39BF), 6 ($451A).  Turbo sites $26F9/$271B reload from
  SV$40/word0 (gate skipped in turbo anyway).
- Port: emitRadio(codes, reload) -- stickTick [8,254] -> 8,
  readback -> 25, contact -> 120 (was flat 60 everywhere).
  Effect: stick adjustment no longer freezes the fleet
  (throttle oscillates ~8; slots >=4 keep passing, as in
  the original $2B01 loop); contact freezes longer (120 =
  4.15 s to zero, passes resume as it decays past 50).
  The $3BF1 constant-60 site is not wired (role in serve
  unpinned; port system events are pips, not speech).
- check_pace: +3 reload asserts (8/25/120).  Suite green,
  TSC+vite PASS.  Sounds untouched.

## User bugs fixed: frozen movement step law; fixed $FB seed

- Movement frozen (user: "samoloty stoją w miejscu" persisted
  after stage 3): stepAcc counted OWN-slot passes -- 42 passes
  x 26 sweeps = ~18.5 s per movement step (13 steps/60 s
  fleet-wide in check_pace).  Fix: per-aircraft lastStepClock;
  a gate-passing visit steps when clockSec-lastStepClock >= 2
  (serveStep stamps it; stage->0 transition re-arms it).
  stepsTaken 473/60 s no-speech.  Turbo/direct-tick wrapper
  unchanged (csDelta=1, stamps every tick).
- Layout always identical (user): player seed was the fixed
  BASIC byte $FF for every shift.  Original $FB is
  raster-dependent at power-on (K/BASIC init; port comment
  already flagged it undecided).  Live shifts now draw a
  random seed byte in App; KennedyRadar takes an optional
  seedByte (default: demo 0, player $FF -- tests and legacy
  replays unchanged).  App records r.seedByte into
  shiftMeta/lastShift/replay file (seedByte field; legacy
  files without it fall back to $FF); instant/file replays
  pass it back.
- Clock still ~3.7 clock-s/s no-speech vs probe9 natural
  2.67/s: port throttle rests at 0 between player speeches,
  while the original reloads 60 at $3BEF ~1.4x/s in natural
  serve.  Pinning that trigger is the next pace step.
  Sounds untouched.

## Pace stage 5: 22 passes/clock-s (probe9 natural rate)

User after stage 4 + movement fix: clock and aircraft too
fast.  Root: GATE_PASSES_PER_TICK=15 was fit at the
original's ~67% natural gate duty (probe12: $3100 237 vs
$3106 481); the port's rest duty is ~100% (throttle 0, the
$3BF1 system reload-60s unwired), so the clock ran at
254 ms/clock-s vs probe9's natural 375 ms (44.3 sweeps per
movement step = 22.15 sweeps/clock-s @<=3 airborne).
Fix: 22 gate-passes per clock-s -- reproduces the probe9
natural pace at the port's rest duty; player-speech
reloads (8/25/120) still stall passes, so clock+movement
freeze together under speech as before.  check_pace:
delta 151/60 s no-speech (~397 ms/clock-s with roster
growth), 4 under forced speech, steps 329 vs 0.
Honest residue: this is a duty compensation, not the
literal $3BF1 trigger (still unpinned; two emulator
pinning attempts aborted by user).  Wiring the literal
trigger would restore 15 passes/clock-s.  Sounds untouched.

## Pace stage 6 (retraction): probe "cycles" were instructions

User: clock still races, planes too fast.  Root found:
probe9/12 measured CPU STEP counts (instructions executed)
and every pace entry since called them cycles.  The rig
fires IRQ every 34090 steps and counts nothing else, so
all "seconds" derived from steps/985248 are instruction
time, ~SWEEP_K too small.
- Probe17/18: opcode mix over steady serve (1.2M/1.0M
  instr sampled): 3.63 base cycles/instr by the 6502
  table (top: LDA abs,Y / INY / LDA (zp),Y copy loops;
  branches 10.4%).  With taken-branch and page-cross
  penalties ~= 3.7 cycles/instr.
- Real law: sweep @<=3 airb = 16690 instr ~= 61.8k cycles
  ~= 62.7 ms; natural step = 44.3 sweeps ~= 2.8 s;
  clock-s = 22 sweeps ~= 1.38 s (user: original tick >1 s).
  Port sweepCycles now multiplies the instruction fit by
  SWEEP_K=3.7.  check_pace: clock delta 43/60 s (1.40 s/s),
  steps 77 (per-plane step ~3.3 s vs rig-derived 2.8 s --
  visit quantization on the 26-slot grid, noted).
- Retracts the absolute-second readings in the probe9
  table and stages 1-5 (intervals in instructions stand;
  duty/pass counts stand; only the time unit was wrong).
  Turbo tick (5-IRQ latch cycles) unaffected.
  Sounds untouched.

## User bugs: blitter teleport at west edge; CP count at exits

- Blitter wrap threshold (user: planes leaving left reappear
  right): port computed b0=round(x/2), missing the +6 in
  x=(b0-6)*2, so the $9054 wrap case (b0-6)>=$A0 fired
  already at icon-left x<12 -- planes still on screen
  teleported to the east edge, and exiting planes slid
  along it until x<-28.  Fix: b0=round(x/2)+6 (wrap iff
  x<0 or x>=320, literal $90A3-$90B6) and wrap draw only
  pre-entry (!entered): entering spawns keep the literal
  far-edge intrusion; entered planes draw off their own
  edge until the boundary verdict removes them.
- Flights undercount (user: 7 counted of 12 = 7 departures
  + 5 transits): W $3604 boundary-verdict tail INC SV$06
  (CP) at $36D5 on EVERY boundary exit; port only credited
  completions for sv68!=10 exits at alt>=1000 (low exits
  went to emergExits uncredited).  Fix: completions++
  unconditional at sector exit (EX/EE classification kept:
  sv68==10 -> EX/EE, sv68!=10 low -> EE proxy).  Boundary
  bands in original: b0<2 / b0>=154 / b1<44 / b1>=196
  ($3594-$35E0, edge codes 1/5/3/7 into SV$00); dest-gate
  coord match ($95F0/$9602 tables vs b0/b1) suppresses EX
  -- port keeps its scheduled-dest classification (noted
  approximation).  Suite green incl. PLAYER-STATS.
  Sounds untouched.

## Pip gate measured: $33BC gate = 229 ms (probe19)

4M-step natural serve: $33BC hit once; $D404 gate on at
$33E8 (val $11), off at $3B37 (val $00) after 61047 instr
~= 229 ms at SWEEP_K=3.7; $D401=$1C (421 Hz) confirmed in
live serve.  Port newplane pip now renders the D10 decay
shape (hold ~0, decay 0.51 s) instead of the provisional
25+12 ms gate.  Fire (887 Hz) and event (60 Hz) gates
unmeasured (no $849A/$448A hits unattended) -- provisional
short gates kept.  Audio tests green (BLIPS/LEVELS/CLICKS/
KEYREL).  Awaiting user audition of the longer decay.

## User follow-ups: transit counting root; layout sameness explained

- Transits at 4000-5000 ft uncounted (user correction to the
  alt<1000 theory): the missing flights are destIsAirport
  arrivals (sv68==10) crossing the sector and leaving
  without landing -- port classified them badExits only.
  W $36D5 INCs CP (SV$06) at every boundary-verdict tail,
  so a701557 now credits completions++ at every sector exit
  (EX/EE kept).  Node sim (full ATL shift, seeds 0/255):
  no zombie aircraft, exits credit CP+EX as coded.
- Layout identical across refreshes (user): player seed is
  random per shift (crypto byte now).  Measured ATL skill-1
  burst distribution over all 256 seeds: only 8 distinct
  POSITION layouts exist (D=10 table: gates [10x5,2,3,1,3,1]
  -> AIR at 3 gate points, GRD always at field point);
  top layout (AIR north+south + 2 GRD) = 73/256, and it is
  also the fixed DEMO seed-0 layout.  Callsigns/kinds vary
  per seed (10/10 distinct in sample).  Original tables
  verbatim -- same clustered variety at skill 1.  If the
  sameness persists in a NEW GAME (not demo), suspect a
  cached bundle (hard refresh Ctrl+Shift+R).

## Landing-phase audit (user report: land across / climbs after touchdown / takeoff veer)

Helpers decoded from K.asm this session: $86EE pushes word SVAR[Y];
$8B2A pops two words and carries iff sign(a-b)==mode (Y: $FF neg,
0 eq, 1 pos, via $88DC sign); $8B40/$8B45 are the single-word
sign==1 / ==0 tests.  W $36E8 re-read with these:
- push SV$64 (record altitude word); sign==1 (alt>0) -> $37E9
  airborne movement.  Only alt<=0 records enter the tests.
- SV$5A=10, JSR $4424; push SV$5C; sign==1 is required to enter
  the geometry tests (dest-gate == this field), else $37E9.
- $370F point/geometry tests ($8D82, SV$66 vs SV$60 compare), then
  SV$6A (b5) == 0 required ($3728); SV$68 vs SV$5C word-compare
  ($3735-$3744): equality -> $3749 (CP++ touchdown pass), else
  $375C.  No altitude-order (SV$20) consultation anywhere.
Port consequences, all verified by check_land_audit{,2}:
- Perpendicular (hd 0/180) and 45-off (hd 225) crossings of the
  strip rectangle at alt 0 do NOT touch down; late alignment
  (order 270 while crossing southbound) also misses — heading
  must already be the runway byte inside the rectangle.  The
  port dirDiff<23 is exact-byte equality on the discrete hd
  (both multiples of 45).  No "animated dots" threshold exists
  in W: the tests consult the altitude word only; strip dots
  are board marking.
- TAXI +90 leg was invented: ground snippets $36E8-$379C write
  counters/timers only, never b3 — landed records roll straight
  along the runway heading.  Port ROLLOUT now rolls to the far
  strip end (or rollT>=48) then credits; the north-turning,
  mid-runway TAXI leg (user: "flies up after landing") is gone.
  Alt stays 0 throughout rollout (trace S4).
- Liftoff snap removed: the "aim at first route point >24px"
  heading set at rotation was traced from the demo film
  (autopilot order right after liftoff), not engine law.
  Ground step direction is now RWY_HD constant; liftoff at
  125 ft keeps hd=RWY_HD; a heading ordered on the ground
  engages through the airborne turn law only (trace S5: roll
  hd270 const, liftoff hd270 straight, turn to cmdHd completes
  ~32px past the field).
Suite: full check_* scan clean after the change.

## Menu: wordmark logo, column buttons, RULES view, dropdown scroll

- h1 text replaced by the wordmark cropped from the original
  title screen (analysis/render/ka_title_live.png, crop
  336x58+104+61, white->transparent) at game/public/logo-wordmark.png.
- Bottom row is now a column (user): ZASADY full-width, then
  GRAFIKA / DŹWIĘK / DEMO stacked (.wrows.ka-colmenu).
- RULES submenu (menuView 'rules') with goal/controls/landing/
  takeoff/scoring text in COPY [pl,en], loco head+Wstecz pattern.
- Dropdown scrollbar fix: while a list is open the card gets
  .drop-open (overflow-y:visible) so the absolutely-positioned
  .wlist cannot turn the card into its scroll container; the
  selected option now scrolls the LIST via scrollTop instead of
  scrollIntoView (which also scrolled the card).  TSC+vite PASS.

## Turn law at grid phase (user: aircraft on final always ~1 mile wide)

W $3545-$3570 decoded with K helpers ($8889 signext8 of top.lo,
$88DC sign, $883F negate, $87B0 add-pop, $8755 add-SVAR):
SV$70 (record b8) is the turn accumulator — re-armed at dot-phase
visits ($3533: SV$70 = signext(SV$6C) x8, gated at $34CE/$34ED on
b0&7==2 && b1&7==4 of the pre-step position), then per phase
visit b3 += sign(SV$70) (&7) and SV$70 -= sign(SV$70), BEFORE the
position step ($434C) of the same visit.
Emulator probe_turn3 (tools/probe_turn3.py copy in /tmp): poked
slot1 at phase (82,124) b3=6: b8=+2 -> b8 2->1, b3 6->7, step NW;
b8=-2 -> b8 254->255, b3 6->5, step NE; b8=+8 -> one drain/step.
Off-phase pokes never trigger the block.  So a heading order
takes its first 45° step at the first phase point (<=1 dot),
then one per dot.  The port's turnAcc (threshold 8, +0.5/csDelta)
delayed the FIRST step a full dot — measured check_final_offset
G1 (northbound, order 270 at airport latitude): rollout lat
-15 px; with the phase law: -8 px (= W's own NW-leg geometry;
ordering one dot early rolls out lat 0 and lands).  Port now
steps b3 at phase visits (fallback >=8 steps since last turn
step for misaligned tracks, where phase never occurs).  Suite
clean.  Note: the older "45° per dot (manual)" probe measured
the demo film's pursuit-driven cmd updates; the manual law is
the phase drain above.
Menu: logo re-cropped symmetric (border bbox x[148,444] y[63,111]
in ka_title_live -> crop 313x61+140+57; the first crop had 44px
dead margin on the left — "crooked"), full-width pill background
(.ka-logowrap), START is now the biggest button (23px/56px).

## 2026-12-28 (user report): touchdown past strip end + bar ALT '*' law CORRECTION

User report: "samoloty lądują za lotniskiem, a te co mają autolanding
od razu mają gwiazdkę zamiast ilości paliwa" (planes land beyond the
airport; autolanding planes immediately show '*' instead of the fuel
amount). Two verified findings:

1. **Touchdown rectangle**: port verdict allowed |alongC| <= STRIP_HALF+3
   (3 px past each drawn strip end) and rollout end at STRIP_HALF+3.
   The +3 is REMOVED: verdict and rollout-end now use the drawn strip
   itself (|alongC| <= STRIP_HALF; rollout ends at far strip end).
   Evidence: check_finals F1 touchdown (152,124) = east threshold of
   the ATL strip (centre 132, x 112..152), rollout to far end;
   check_manual_land touchdown x=152; suite green. (W $36E8 cell
   geometry via $4424/$9618 remains unmapped — see earlier entries;
   the drawn-strip bound is the port's documented stand-in.)

2. **Bar row3 ALT digit — static decode SUPERSEDED by emulator**:
   $41C0 tests SV$64 (b2) via $8B40 (sign>=1 per $8B2D/$88DC/$8870
   chain) — statically that predicts '*' at b2=0. Emulator probes
   probe_bar3/4/5 (slot transit, b7 poked 0, descent b2 80->0, then
   climb-back b7=80) DISPROVE it:
   - Airborne: digit ((b2+1)>>4)+$B0 at EVERY step incl. b2=0 -> '0'
     (0xB0) sustained 8+ movement steps; painter provably active
     (climb-back repaints 1 at b2=16, 2 at b2=32). Transitions on
     descent match ((b2+1)>>4) exactly (46->'2', 30->'1', 14->'0').
   - Parked ground (b10=$80): '*' permanently; poking pool b2=40/
     b7=40 does NOT repaint (parked columns painted once at
     activation, dormant; pool poke persists -> no store-back).
   - Spawn snapshot (probe_bar): transit b2=80 -> '5'; ground
     b2=0 -> '*'. Column mapping: probe rec(1) = W pool record 1 =
     letter B (col15); port slot1 = record 0 = A — consistent, no
     port change.
   Port fix: '*' iff ground state (TAKEOFF/ROLLOUT/TAXI/TAXI_OUT),
   else digit incl. '0' at alt 0. check_altbar updated (airborne-0
   -> 0xB0, rollout-0 -> 0xAA); check_star2 reads own stageCodes.
   Mechanism of $8B40 passing at word=0 for active records remains
   unexplained statically — empirical law recorded, do not re-derive
   from the chain alone.
   FUEL: W bar has NO fuel digit (row3 = altitude; $41F3 fuel is
   voice-only "MINUTES FUEL"). Port dwell voice still unwired (open,
   serve-visit period unpinned — earlier entries).

## 2026-12-28 (user report): delay law (V20) pinned + port fixed; charset G=6 is original data; post-takeoff ALT digit is altitude

User questions answered from W/BASIC/emulator, port delay accrual
rewritten to the W law:

1. **Delay counter identity**: BASIC 6.PRG l7/l8 (VZ=2*V+SVAR $8660
   word<->ZV), l981-982: V=20 -> FP=INT((ZV+29)/30). V20 cell =
   SV$28 word @ $8688. Increment site (only one in W): $349A-$34A4
   (load SV$28, $89E5 INC, store) reached from $348D when SV$78
   (record b12) == 0; else $34AA decrements b12. Entry to $3464
   via $3418/$3451/$345E after $33FB ((b10&$7F)==0: active airborne
   b10=0 AND parked ground b10=$80 both pass; entry countdown
   b10=1..5/$81..$85 skips). $3464 gate: b11<2 -> delay branch
   every visit; b11>=2 -> only when (SV$0C&2)==0 (budget nibble,
   half rate). b11 = icon group byte ((b11<<3)+b3 sprite index,
   FINDINGS sprite section; port TYPE_GRP LIGHT=2/JET=1).
2. **b12 creation = 160 for ALL kinds** (emulator probe_delay
   first-seen: transit k255 b12=160, ground k0 b12=160). Static
   branch reading ($40E2 push 80 / $40EF push $A0) superseded —
   all observed records start 160. Decrement cadence measured:
   b11=1 records ~1 per movement step (54 decrements/108 clock-s
   over 60M steps), b11=2 at half (27). Parked records count down
   while parked (slot3 b12 160->133 parked). V20 stayed 0 in 60M
   steps (nobody reached 0 yet: 160 visits ~= 320 clock-s).
   Transit crossing (~272 clock-s) normally completes before
   expiry — by design.
3. **Port fix**: old law (delaySec only while holding inbound,
   sim.ts ex-1491) REPLACED: per-aircraft sched=160 at creation;
   stage==0 records visit every 2 clock-s (LIGHT/byte11>=2: 4) ->
   sched-- or stats.delayRaw++ (V20). App FP=int((delayRaw+29)/30)
   (was delaySec-based). Scoring already included FP (BASIC l600
   fired iff FP>=45; l620 bonus=max(0,100*(CP-FP+2*EL))) — but with
   the old accrual FP stayed ~0, so delays effectively did not
   count. check_delay covers creation/guard/rates/boundary/FP.
4. **Density**: W boot initial set = 5 records (2 transit + 3
   ground, probe_delay poll1); port seed0 = 5 (2 INBOUND + 3
   TAKEOFF). Counts match; "full airport immediately" is W's own
   initial timetable. Delay pressure starts only after ~320
   clock-s (160 visits) per record.
5. **Charset G vs 6**: glyphs $87 (G) and $B6 (6) are BYTE-
   IDENTICAL in org_prg/X.PRG itself ([170,254,238,234,254,238,
   238,254] both), in port board_data.json charset (0 diffs vs
   X.PRG body[0:2048]), and in emulator bank RAM $5000 (0 diffs).
   Layout charset[r*256+c] verified readable on A/B/E/0/5/9.
   The original game genuinely draws G and 6 with one glyph —
   port faithful, nothing to fix (redrawing would invent).
6. **Post-takeoff ALT digit 0->up**: altitude, real. Liftoff sets
   b2=2 (125 ft, traced departure record) -> digit '0'; b2 then
   converges to commanded altitude +-2/step (probe_bar5 climb:
   digits 0->1 at b2=16 -> 2 at b2=32). Fuel is dwell b9 ->
   voice $41F3 only; the bar digit is never fuel.

## HOLD (kołowanie) = continuous turn at the command point (2026-12-28)

User report conflated topics on my side: "kołowanie" is the
airborne HOLD circle, NOT ground taxi on the strip (established
earlier at the $31C2/$324B latch).  Static W law: sustained
sideways stick deflection accumulates SV$18; at |8| the sign
latches SV$1E ($325D-$3276) and the order transmits at once
(builder $2C0D, "HOLD R./L. AT VOR," frag 13+SV$1E + phrases
22/25).  Engagement stores b3 to SV$14 ($32D3-$32E7).  Circling
itself is the ordinary turn law ($3545, drain b8 by sign at grid
dots) with the desired heading kept one step ahead in the
latched direction — the aircraft turns 45° per dot continuously
AROUND ITS CURRENT POSITION (the command point).  There is no
steering toward the airport/VOR chart point anywhere in the
hold path ("AT VOR" is radio phrase text), and no oval route.

Port bug: enterHold built an invented oval (30x18 px) around the
airport centre and pursued its points — an aircraft commanded
far from the field flew straight at the nearest oval point and
never circled (user: "kołowanie nie działa, samolot leci prosto").
Fix: enterHold sets holding + latched sign only (MANUAL); the
airborne turn step rotates hd by 45°*sign at every grid phase
dot while holding.  Verified: check_hold_circle (rotation
1710°/600 ticks, closed loop distToFix range 40px at the command
point ~122px from the fix), check_hold_mouse, check_hold2,
check_manual_land all pass.  Heading orders still cancel the
hold (holding=false in order paths); release resumes straight
flight on the current heading.

## DEN runway heading = north (b3=6), not south (2026-12-28)

User suspicion checked statically against the generator
($3E9C draw r=(rng*D)>>8; b3 = $96FD[r] written at $3EDE for
every spawn): on the DEN page (M=3) EVERY departure draw
(gate>=9) carries b3=6 (N), and the touchdown compare byte
(page+0x82, matched gate 10) is 6 — northbound finals and
northbound departures, arrivals entering from the southern
gates (g5 (82,196) b3=6, g6 NE, g4 NW...).  The generator does
NOT draw DEN takeoffs backwards.  The port did: RWY_HD DEN was
an inferred 180 (south) — departures rolled against the
arrival flow.  Fixed to 0 (north).  Other pages: byte82=0 and
GRD b3=0 (westbound 270), matching the port.  Verified by
check_den_rwy (departure rolls north, liftoff hd=0; northbound
final from the south completes with landing credit).

## All-airports runway-direction audit (2026-12-28, ATL incl.)

DEN method applied to every field, from org_prg A-E.PRG pages
(load $95A0, verified byte-identical to airportData.ts) and the
generator tables ($96C1 gate / $96DF sv68 / $96FD b3 indexed by
r=(rng*D)>>8, D per skill at page+0x11B+s; touchdown compare
$9618[gate] at page+0x78+gate, ate $370F):

- ATL (page1): TD[10]=0 (W). Every GRD draw (gate10 only) b3=0.
  Port home hd270 was correct.
- FTW (page2): TD[10]=0 (W), TD[11]=4 (E). GRD gate10 b3=0;
  GRD gate11 (r5,r12) b3=4.
- DEN (page3): TD[10]=6 (N). Every GRD (gate10) b3=6. Fixed in
  3bd7159 (port had invented 180).
- DCA (page4): TD[10]=0 (W), TD[11]=6 (N). GRD gate10 b3=0;
  gate11 b3=6.
- NYC (page5): TD[10]=0 (W), TD[11]=5 (NE). GRD gate10 b3=0;
  gate11 b3=5.

So the GENERATOR never draws a departure backwards: for every
GRD entry on every page, b3 ($96FD[r]) == $9618[its gate].
Gate11 is a second drawn strip on the FTW/DCA/NYC boards
(gate-table point + strip glyphs + printed label): FTW DAL
(244,84) horiz 3 cells, DCA WSH (228,140) vert 2 cells, NYC LGA
(148,84) diag-NE 3 cells (labels decoded from board glyphs,
screen code = letter: DAL 4,1,12 / LGA 12,7,1 / WSH 23,19,8,
matching $9614[11] first letters 4/12/23).  ATL/DEN gate11
coords are (0,0) - single field.

Port bug fixed: gate11 GRD departures were spawned at the HOME
threshold rolling RWY_HD(home)=270 - i.e. west at Ft Worth-home
instead of east at DAL, west instead of north at WSH, west
instead of NE at LGA.  RWY_HD constant deleted; literal law now:
drawActivation returns b3; spawn rolls along ((6-b3)%8)*45 from
its own field threshold (fieldInfo(gate): point/half from the
gate table + board glyph runs, heading from $9618[gate]);
ground step uses own hd for every ground state ($434C);
touchdown verdict checks BOTH fields (matched gate stored in
landGate = SV$5C analog) and credit is CP iff SV68 == matched
gate else EL (W $3735).  Orig/dest labels for gate11/sv68=11
use DAL/WSH/LGA.

Verified: check_allfields ALLFIELDS-OK (field bytes all codes;
home departures roll/liftoff incl. ATL west + DEN north; gate11
departures spawn at DAL/WSH/LGA rolling E/N/NE with liftoff hd
90/0/45; NYC sv68=11 NE final lands gate11 = CP; DCA sv68=10
landing at WSH = EL; ATL west final CP).  Suite re-run green:
manual_land, finals, hold_circle, hold_mouse, hold2, delay,
exit, star2, altbar, den_rwy.  TSC 0, build OK.

Addendum (user note, checked 2026-12-28): gate11 = the boards'
second (satellite) airport, mainly light aviation.  Draw stats
(sv76 type rule: LIGHT iff sv76!=1): same-field departures
(gate11, sv68=11) are LIGHT on every board that has them (FTW
r5, DCA r16, NYC r3/r18); gate11->home (sv68=10) also LIGHT;
most other gate11 departures LIGHT too (NYC 5/6), except a few
JET draws (DCA r2/r14/r15, NYC r15) - the generator rule, kept
literal in the port.  Scheduled arrivals to gate11 (AIR,
sv68=11): DCA 3 table entries, NYC 4, FTW 0 (DAL receives none;
a sv68=10 arrival landing there is EL).  Boot spawn records
slot3/slot4 sit exactly at the NYC gate11 point (b0=74,b1=84).
Dwell rule re-verified at $40A1: SV72=60 iff SV68==10 exactly
($8B2A carry iff SV68-9==1), else 240 - port unchanged.

## Parked-stack spawn point + cursor selection (2026-12-28, user report)

User: departures seem all stacked at once ("nie wiadomo którego się
naciska, glify zlewają się w dwie plamy"); in the original, cursor
over the EMPTY airport highlights the first-from-left plane on the
purple strip (X at ALT) and gives it alt+heading 0. Verified in W:

- Spawn point IS a single threshold point per field (generator gate
  point; ATL (144,124) = east end of the westbound strip). No
  de-stack spacing exists in W — the 24px queue was invented and
  walked off the strip end; stacking is original behaviour.
- Records are told apart by BAR COLUMN + detail letter (detail
  in row 4, $46B2), selected column WHITE. Gate-busy allocator
  ($3FC1) applies only to gates <= 9; gate 10/11 departures are
  unlimited (port already matches) — the stack genuinely grows.
- Cursor scan ($2B89, serve loop): tests records in POOL-SLOT
  order (DEX DEX from $19 down), |b0*2 − gateX| port-side ±4 px
  gate test on X, then proj-vs-cursor Y test ±4 px; FIRST match
  wins. Re-clicking the same spot therefore walks the stack in
  slot order. Slot 0 is the engine cursor record ($90E4: no main
  icon blit); $902D stamps parked b10=$80 records too (no row
  clip; bar redraw happens BEFORE stamps, $902F order).

Port fix (this commit): pickNearest tie-breaking mirrors the scan —
records tied within 1 px of best distance cycle in slot order,
next-after-selected on re-click (check_stackpick: 1,2,3,4,1).
Selected aircraft is drawn LAST (tops the stack); unselected
records keep pool order. Spawn points, generator, dwell and the
gate-busy rule unchanged.

## Dormant departures + touchdown vanish + release-only speech (2026-12-28, user report)

User (verified in original): the airport is ALWAYS EMPTY — no
aircraft stand/wait on it; landed aircraft show ALT 0 (not '*'),
vanish mid-strip at ALT; pressing the empty airport selects the
first-from-left waiting departure (column on the purple bar, '*'
at ALT) and heading+altitude are set with NO messages until the
button is released — during the hold only fx parameter sounds,
never synthesis per 45°/1000 ft step. Decoded in W/K:

- K $902F blitter ($9071): record byte10 tested for ZERO — only
  b10==0 records are stamped (icon+trail+detail). GRD departures
  are created dormant b10=$80: never stamped, airport empty.
  Serve $333E: bit7 = dormant (skips movement; $348D sched only).
  Port: `parked` flag mirrors bit7; icon stamp/pick skip parked;
  takeoff transmit (readback/endFire/keyboard alt order) clears it.
- Touchdown CP path ($3749->$$464E): credit at touchdown, then
  $464E sets b10=$FF, blits (icon gone NOW), deselects (SV$10=$FF).
  EL path sets b10=$85 (invisible stepping until dwell $72 expires
  -> $464E). Port: DONE at touchdown + creditLanding immediately +
  deselect. No visible rollout (the port's ROLLOUT-to-strip-end was
  invented). ALT: '*' ($AA) is the dormant parked record only
  (painted once, dormant); $434C repaints the digit while rolling;
  airborne alt 0 = '0'. Landed therefore show ALT 0, then vanish.
- Selection: cursor scan $2B89 skips b10!=0 records on the map;
  the player selects a dormant departure at its empty field point
  (first parked in slot order = leftmost bar column, user-verified).
  Port: pickParkedAt() field-strip test, first-by-slot, re-click
  cycles (mouse adaptation of the joystick gate test).
- Speech: W $2B01 does tick phrase 8 per adjust iteration, but the
  user-verified perceived behaviour is fx-only until release:
  port now emits NO radio during deflection (mouse drag: pips per
  45°/500 ft step in integrateStick; keyboard: pip per step);
  readback speaks on FIRE release / key release. A HOLD entered at
  the deflection crossing defers its readback to release too
  (holdSpeechPending). Pips reuse the confirmed 'fire' blip timbre;
  no sound laws changed.

## Takeoff roll = first-step liftoff (2026-12-28, user report)

User: departures in the original have a SHORT roll and lift off
almost from mid-strip; the port rolled across the whole field
(rotate at alongRoll >= half-6). Decoded W $434C: the ground
record's alt byte (SV$64) converges toward the ordered altitude
(SV$6E=b7) on every $434C step (type-scaled), and alt>0 IS
airborne (serve $36E8 touchdown tests run only at alt==0; icon
floats by trim). Code-only derivation: $434C $4362 skips the
alt adjust only when ordered==actual (b7==b2), $43A8 steps
exactly one b-unit along b3, and once alt>0 the $36E8 alt==0
touchdown flow no longer applies ($3545 turn law airborne).
Port: TAKEOFF rotates on its first ground
step to OUTBOUND alt=125 at the field heading (moved=2px in test);
no strip-end rotation point exists in W. Also: the press point now
always moves the rectangle cursor there (App pointerdown calls
setCursorFree before picking) — the original joystick cursor
(T $83DB/$842A sprite0) stands where the player put it, airport
included. All-airport: fieldInfo(gate) per-field logic is generic
(gate10+gate11, DEN north, FTW/DCA/NYC second strips);
check_allfields liftoff headings pass per airport.

## Demo-audit vs game code (2026-12-28, user order: demo-based == game-based or replaced)

User: EVERY behaviour based on the demo film must be compared
with the game; differing behaviours become the game's. Audit of
the port against W/K/BASIC code (demo MODE playback itself is a
game feature and stays; its scripted inputs run through the same
game laws):

- Boot batch: BASIC l938 V37=INT(DN/3)+2 + W $2652 loop running
  generator activations ($3E9C draws) for records 0..V37 —
  port burst draws MATCH (no change). BASIC l940 empties the
  pool (byte10=$FF) before MAIN; the $2303 init writes are the
  slot-0 cursor record/staging, not fixed aircraft.
- Spawn POSITION (all kinds): code writes SV$60/SV$62 from the
  gate tables $95F0/$9602[gate] ($3F1C/$3F2B) and nothing later
  moves them. Port FIXED: departures spawned at field centre
  minus a traced half-8 upwind offset (ATL 144 vs table 132) and
  arrivals snapped onto corridor mouths — both removed; spawn
  is now the table gate point for every kind (stacked at the
  strip centre for departures, told apart by bar/detail).
- Spawn HEADING: $3EDE stores SV$66=$96FD[r] for every record.
  Port FIXED: arrivals used a corridor 48px-lookahead heading
  (demo-film corridor flight artefact) — now the draw b3.
- Field point (touchdown/pick): code resolver/creation use the
  gate table point; fieldInfo(10) now returns $95F0/$9602[10]
  (== glyph RADARS everywhere except DEN (164,92) vs (163,91)).
- Spawn ALT: busy-path push $50 at creation = b2 80 (5000 ft)
  for gate<9 records — port arrivals 5000 MATCH. GRD initial
  alt byte reads 0 in game (burst paint $4174 at $2672 shows
  '$AA', dormant serve never repaints; user-verified empty
  airport) — port parked alt 0 kept; the $4015 stack residue
  order for the $80 push is not statically pinned, game
  behaviour stands (no change).
- Prior code-verified items rechecked, unchanged: dormant
  invisibility ($902F byte10==0), touchdown vanish ($464E),
  first-step liftoff ($434C/$36E8), release-only speech
  (user-verified; fx pips mid-drag), corrected pace/step laws
  (emulator game probes, not demo film), MANUAL straight flight
  (no corridor autopilot in player mode; ROUTE retained only
  inside demo playback).

## Port career fix (2026-12-28): STOP/Esc no longer farm promotions

User bug: stop (end shift) then immediately continue -> promotion to
the next level every time.  Cause: the port's early-quit paths
(Esc ~App.tsx:597, corner stop chip ~1130) called the same
`endShift()` as natural shift expiry, which applies the BASIC l600
career accounting immediately.  At c2=0 (conflict seconds) the l610
promotion test `C2<=30 AND RK<>7` always passes, so **every** early
quit granted salary + a rank — stop->continue->stop farmed ranks
without playing.  In the original l600 runs exactly once, after the
shift clock expires (it is unreachable mid-shift), so there is no
quit-with-evaluation path to copy.

Fix (`endShift(completed=true)`): natural expiry (loop `clockSec >=
shiftEndSec` -> `endShift()`) applies the full l600 accounting
unchanged.  STOP/Esc call `endShift(false)`: the shift is abandoned —
no salary added, no bonus, no fired verdict, no promotion, `rk`
and career total untouched in memory; the eval screen shows the
stats gathered so far with verdict "Zmiana przerwana — bez
rozliczenia" (`abandoned` on `EvalScreenData`, menus.ts interface;
new i18n entry).  Salary/bonus rows hidden for abandoned shifts.
Replay exits unaffected (l800 replay flow sets `isReplayRef` and
returns to the eval/menu without accounting, as before).  Promotion
now occurs only at genuine completion with c2<=30 and RK<>7.
TSC 0, build OK, sim suite green (15 files).

## Port cursor fix (2026-12-28): hover frames the parked departure at the airport

User report: the rectangular cursor still does not show when
hovering over the airport.  Cause: hover used `pickNearest` only,
which skips `parked` records (invisible, `iconVisible` false), so
over a field the free frame never glued to the dormant departure —
unlike visible aircraft, where hover frames the glyph.  The click
path already saw parked records via `pickParkedAt` (strip test);
hover now uses the same fallback: `pickNearest(x,y) ??
pickParkedAt(x,y)` in `setCursorFree`.  Hovering anywhere on the
strip therefore frames the parked record at its field point
(rect = glyph spot, alt 0).  Verified headless
(`check_cursor.ts`): hoverId = parked id over the ATL field,
sprite0 rect covers the record point; sky hover unchanged
(free frame at pointer).  TSC 0, build OK, suite green.

## Port cursor tweak (2026-12-28): parked-hover frame centres on the strip

User: the cursor frame should embrace the airport, not the air
above it.  For a parked hover the frame now centres on the field
point (`fieldInfo(gateTbl)`, the strip centre for gate 10):
rect = (fld.x-10, fld.y-3) 20x7 — ATL (122,121) inside the strip
(cols 120-151, rows 120-127); DEN centred on the vertical strip.
Visible-aircraft glue unchanged.  `check_cursor` asserts the
rect centre equals the field point.  TSC 0, build OK, suite green.

## Port input fix (2026-12-28): Space is turbo-only, no synthesis

User report: the last selected aircraft stays marked on the top
bar even after moving the cursor away, and Space launches the
synthesis — Space is the turbo hold, so it talked at every turbo
press.  Cause: the port key handler bound Space to BOTH
`turbo = true` and `fireSelected()` (readback/contact synthesis
to the persisted selection).  Turbo is a port-only fast-forward;
the coupling was a port invention.  Fix: Space keydown sets
`turbo = true` only; keyup clears it.  `fireSelected` remains for
the mouse-wheel transmit and replay 'fire' events.  Selection
persistence itself is original (W $456D white column; selection
changes only on a new pick, Tab cycle, or click on empty sky
which deselects) and is unchanged.  Stick orders still speak on
release (mouse endFire / keyboard keyReleaseTransmit); pips
421/887/60 untouched.  `check_space.ts` asserts the Space case is
pure turbo.  TSC 0, build OK, suite green.

## Port dispatch fix (2026-12-28): arrows stamp for a commanded parked departure

User report: when dispatching from the airport, neither the
altitude bar/column nor the heading arrows show — empty screen,
rectangle cursor gone.  Cause: the icon stamp loop skipped
`parked` records unconditionally (`if (a.parked) continue`),
including the COMMANDING branch that stamps the heading arrow
(ARROW_WHITE) and the sled altitude column driven by the drag
delta.  A dormant departure under FIRE therefore showed nothing
at the field point while being aimed.  Fix: the skip now applies
only when the record is not commanded (`fireBaseHd !== null &&
selected`): idle parked records still stamp nothing (airport
empty, user-verified original), but a parked departure under
orders stamps arrow + column at the field point like any other
aircraft; the plane icon itself returns only after release
transmits (parked clears in readback/endFire).  Verified
headless (`check_dispatch.ts`): idle parked stamps nothing at
the field; press+drag-up stamps arrow/column (108 px diff,
cmdAlt pending 3000 mid-drag, still parked), cursor sprite on;
release clears parked.  TSC 0, build OK, suite green.

## Port seed fix (2026-12-28): demo attract no longer pins seed 0

User report: reloading the page always launches the same layout
— suspected pinned generator seeds.  Audit: live shifts already
drew a crypto random $FB byte per start (App startShift, verified
in the served module; sim burst layouts vary with the byte), but
the DEMO attract instance was special-cased to `seedByte =
undefined` -> constructor demo fallback 0, so every reload opened
on the identical seed-0 attract layout.  In the original the $FB
init byte is raster-dependent at power-on (K/BASIC init, not
decoded), and the port demo is an autonomous sim instance with
no recorded film events (replayEvents unset in demo), so nothing
depends on seed 0.  Fix: startShift draws the random byte for
demo too (replay fallback to the recorded byte unchanged).
`check_seeddemo.ts` asserts the demo special-case is gone, demo
instances run on arbitrary seeds, and ATL S1 burst positions
vary across seeds.  Note on sameness at ATL skill 1: opening
POSITIONS have only 8 variants across all 256 seed bytes in the
original $888F draw scheme (most common 73/256 — the old demo
layout), so live ATL S1 openings still repeat often; higher
skills/airports vary far more (ATL S5: 72, NYC S3: 119 distinct
position layouts).  TSC 0, build OK, suite green.

## Port stick fix (2026-12-28): diagonal drag orders heading + altitude together

User report: a departure cannot be raised from the airport and
given a heading in one operation; airborne planes allow both in
one drag but it works jerkily.  Cause: `integrateStick` locked
the drag to a single axis (`stickAxis`): with axis 'y' the
heading block never ran, with axis 'x' the altitude block never
ran, and the other axis stayed frozen until the 1.8x surrender
ratio — a diagonal drag therefore ordered climb XOR turn
(departures: a turn-only drag even left cmdAlt null, so release
did not dispatch at all).  The original joystick bits are
independent (left/right and up/down read separately in the
serve), so a diagonal orders both at once.  Fix: both axes
integrate simultaneously in `integrateStick`, each gated by its
own dead zone / step-settling (deflected, or returning from a
nonzero step), so straight drags leave the other order untouched
exactly as before; `stickAxis` now only gates HOLD arming in
update() (unchanged).  Verified headless (`check_diag.ts`):
parked departure diagonal drag -> cmdAlt 2500 AND cmdHd turned
in the same press, release dispatches with the heading kept;
airborne diagonal -> heading + descent together; straight
climb leaves heading untouched.  TSC 0, build OK, suite green
(incl. hold tests).

## Port CRT palette fix (2026-12-28): remap matches the painted palette

User report: in graphics settings, changing the palette changed
only the burgundy colour, not the whole palette (game and the
title screen under the menu looked the same).  Cause: the CRT
shader's exact/nearest match block was generated from loco's
`current` palette (`C64_PALETTES.current` in crt.ts), but this
port paints its source texture with vic.ts `C64_PALETTE`
(VirtualC64-validated).  With the 0.002 squared-distance gate,
only indices 0/1/2 fell inside (black/white are identical in
every palette, so visibly only index 2 — bordo red,
vic 0x803336 vs loco-current 0x883932 — remapped).  Fix: generate
the match block from vic.ts `C64_PALETTE`; every source colour
now exact-matches its index and remaps into the target palette
(pepto/colodore/vice change 13-14 of 16 entries).  Game and
title frames share the same offscreen->shader path, so both
recolour together.  The CSS (no-WebGL) fallback still mirrors
loco (bw/mono filters only, no palette remap).  Verified by
`check_palette.ts` (source/palette geometry), TSC 0, build OK,
suite green.

## Port FX fix (2026-12-28): FIRE pip is a retriggered SID voice, not one-shots

User report: FX sounds while entering parameters are not played
in full — cut off by mouse movement, sometimes only a knock
instead of a beep.  Cause: every FIRE step pip created a fresh
one-shot oscillator (887 Hz square, ~12 ms hold + 8 ms decay);
at drag step rates the overlapping same-pitch oscillators
phase-cancelled into knocks and each pip died after ~20 ms
regardless of continued movement.  The original T $849A
retriggering is a single SID voice (gate on, A0 D1 S0): the
envelope restarts per step, so the tone sustains while steps
arrive and decays ~24 ms after the last one.  Fix: persistent
fire oscillator+gain in sid.ts; `blip('fire')` cancels the
scheduled envelope, re-attacks (~2 ms to the same 0.12 level)
and decays to silence over ~24 ms total.  Frequency (887 Hz),
waveform and level unchanged; newplane (421 Hz) and event
(60 Hz) one-shots unchanged.  Verified headless with a mock
AudioContext (`check_fx.ts`): three pip calls reuse one
oscillator, envelope retriggered per call.  TSC 0, build OK,
suite green.

## Port audio audit (2026-12-28): no one-shot oscillators anywhere

User: fix all such sound interferences anywhere; do not create
new oscillators.  Audit of every createOscillator /
createBufferSource site in game/src:
- FIRE pip (887 Hz): already a persistent retriggered voice
  (previous fix).
- blipTone (newplane 421 Hz triangle; event/conflict 60 Hz
  square): was one-shot per call — burst spawns and repeated
  conflicts phase-cancelled.  Now persistent voices keyed by
  (freq,type) with retriggered envelopes (same shapes/levels);
  event and conflict share one voice, as in the original
  ($448A/$394D write the same V1 registers).
- playRadio phrase/noise BufferSources: scheduled strictly
  sequentially (at += span duration, single-voice queue, $80
  flush with gate fade) — no overlap by design; unchanged.
- Menu/UI methods (move/confirm/deny/land/crash/fanfare) are
  silent no-ops; the WebSID tower engine is disabled
  (USE_ENGINE_TOWER=false) and renders buffers offline.
No oscillator is created per sound event any more — each voice
is created once and retriggered.  `check_fx.ts` (mock
AudioContext) asserts reuse for all three voices.  TSC 0,
build OK, suite green.

## Port FX fix 2 (2026-12-28): tracked envelope levels, absolute-zero tail

User report after the persistent-voice change: worse — something
squeals after pressing and stays; beeps choppier than before.
Cause: the retrigger path read `AudioParam.value` back, which
does not reflect scheduled ramps (intrinsic value stayed 0), so
every retrigger dipped the gain to 0 before re-attacking
(choppy AM at step rate), and the exponential decay tail parked
at 0.001 forever — a faint always-on tone on every persistent
voice (squeal).  Fix: one unified `voiceBlip` for all three
pip voices (fire/newplane/event+conflict) that (1) tracks the
envelope level in JS (attack lerp / hold / exponential decay
evaluated at retrigger time) and attacks from the CURRENT level
like the SID envelope generator, and (2) ends every envelope
with a ramp to absolute 0.  Frequencies, waveforms, levels and
envelope shapes unchanged; still exactly one oscillator per
voice, created once.  `check_fx.ts` (mock AudioContext, clock
advanced between pips) asserts continuation from the tracked
mid-decay level and the absolute-zero ending.  TSC 0, build OK,
suite green.

## Natural joystick tempo (2026-12-28, code-derived): orders step per serve visit

User asked for the exact natural tempo of joystick climb/descent
and turn commands, checked in the code.  Trace: selected-record
joystick $31A5 is entered from the $3106 slot loop ($312B/$314C/
$3165 JMPs on slot==selected) — i.e. ONCE PER SERVE VISIT of the
selected record per sweep (slot round-robin 0..25, sweeps gated
by the $8121 throttle: reload 60 per radio phrase, decay 1 per
CIA IRQ 34090 cyc; probe13 natural cadence ≈0.375 s/visit at 3
airborne, movement step = 2 visits = 0.750 s).  Per visit with
vertical held, block $31F4: SV$12 += -vertSign*16 (b2 units of
62.5 ft) clamped [0,80] via $8934 median with bounds 0/$50,
SV$20 = SV$12>>4 stored at $3227 — the order steps ±1000 ft per
visit, max order 5000 ft, SV$20 = thousands digit for speech.
Horizontal $324B likewise accumulates SV$18 += -horizSign per
visit (HOLD latch at |8|).  The port previously integrated the
stick every RAF frame positionally (instant jumps).  Fix:
integrateStick now runs only on the selected record's serve
visit (update() slot loop; stepTick once per tick for
direct-tick/turbo drivers), moves altitude by one 1000 ft step
and heading by one 45° step toward the drag-implied target per
visit (8 px/step hysteresis targets retained).  HOLD arming
remains the established mouse adaptation (extreme |dx|>=40 shove
accumulated at input rate, ~1.1 s) — the original per-visit
SV$18 latch would need ~8 visits ≈3.5 s with a digital stick.
Verified `check_tempo.ts` (steps 1000->5000 one per visit,
heading target at visit cadence, no instant jump at drag start);
manual_land/altbar/diag suites updated to drive enough visits.
TSC 0, build OK, suite green.

## Port stick regression fix (2026-12-28): visit cadence is time-based

User report after the tempo change: joystick dead vertically,
altitude cannot be set, sounds still choppy.  Cause: gating
integration to the port's slot opportunities made the cadence
collapse with aircraft count (sweepS grows ~quadratically;
measured 1.64 s between altitude steps in `check_tempo` at
moderate load) — a short vertical drag often produced no visit
before release, so no order (and no dispatch).  The original
$31A5 visit cadence is ~0.375 s at 3 airborne (probe13) and
slows only via the $8121 speech throttle.  Fix: the visit gate
is time-based in sim time (`stickClock`, advanced by update(dt)
and by CLOCK_PER_TICK in stepTick): one integrated visit per
0.375 s while FIRE is held, first visit immediate on press
(beginFire presets the timer), one 1000 ft / 45° step per visit
toward the drag target as before.  `check_tempo` now shows
steps at updates 0/19/38/57/76 (0.38 s spacing).
FX: the FIRE pip decay shape changed from exponential to linear
(SID decay steps are roughly linear in level) — the exponential
tail read as a click/knock; linear 22 ms decay reads as a beep.
Frequencies/levels unchanged.  TSC 0, build OK, suite green.

## Delay/conflict geometry Q&A (2026-12-28, code-derived, no code change)

Delay minutes: ONLY increment site W $349A-$34A4 (SV$28 = BASIC
V20); FP=INT((V20+29)/30) l982.  b12 (SV$78) = 160 at creation for
every record; per movement-step visit (2 clock-s; LIGHT 4 via
$3464 budget gate) b12--, at 0 V20++ per visit until the flight
completes.  Parked/on-ground/airborne all burn the budget — no
departure window/gate exists; only completing the flight stops
accrual.  160 steps ~= 320 clock-s ~= 120 s natural tempo
(step 0.75 s); LIGHT ~= 240 s.  FP minute per 30 raw units
(first minute at raw 1 due to +29 rounding).

Conflict box (K $8D97 bounds from $8D8F table 23/24/23/24, alt
-15/+16; $8E03 half-open window tests): |db0|<=23, |db1|<=23,
|db2|<=15 around the subject = |dx|<=46 px, |dy|<=23 px,
|dalt|<=937.5 ft.  C2++ per subject visit ($3924),
CF=INT((C2+29)/30).  Ground/entry records skipped ($8E16 b10!=0).
Crash only on exact b0=b1=b2 equality ($8E40-$8E55).
45-degree trail (U8 diag step db0=db1=+/-1 per 2 clock-s): box
catches a same-altitude follower up to 23 steps behind; safe at
24 steps (dx=48 px, dy=24 px, ~53.7 px ground distance, ~18 s
behind at 0.75 s/step) or with |dalt|>=16 b2 units (1000 ft).

## Rules panel expanded to the full manual (2026-12-28, user request)

ZASADY was 5 short paragraphs.  Expanded in App.tsx/i18n.ts (PL+EN)
from the full Kennedy Approach manual (Project 64 etext KENNAP10,
Lemon64 doc 329 — the link the user provided points at this manual
family; the PDF scans on the user's Drive were not found among his
Drive PDFs, only the PRG folder "kennedy approach"): added RUCH
(45deg/step, 1000 ft/step), KONFLIKT (code box |dx|<=46px,
|dy|<=23px, |dalt|<=937ft; practical 1000 ft or ~3 mi/24 steps),
TEREN (mountains >=4000 ft; storms avoid entirely; DCA restricted
zone avoid at any height; rivers/buildings are scenery with no
floor), OPONIENIA (160-visit budget, FP minutes, firing at >=45),
PALIWO (15/60 min, <8 emergency), WYJCIA (exit fix at 4000 ft),
OCZEKIWANIE (auto VOR hold; HOLD order), LOTNISKA one-liners;
OCENA extended (bonus 100*(CP-FP+2EL), dismissal law).
Caveats kept explicit: terrain crash enforcement (storm/restricted
object searches W $3CB7/$3D09) and the fuel countdown/voice ($41F3)
are NOT yet decoded/implemented in the port — the panel documents
the original game's law; mountain threshold 4000 ft is the
manual's number (no #$40 altitude compare found in W; enforcement
site undecoded).  TSC 0, build OK, dev 200.

## Vertical-strip cursor frame (2026-12-28, user report: frame over the river)

Parked-hover glues sprite 0 to the field point (c723d56).  For
horizontal strips the centred 20x7 frame embraces the strip, but
for the vertical strips (DEN gate 10 hd0, DCA gate 11 hd0) the
8 px wide strip sat inside a 20 px wide frame hanging ~6 px over
the scenery/river on both sides.  Fix: in sprites(), when the
hovered parked aircraft's field heading is 0/180, patch sprite 0
in work mem to the rotated 7x20 frame (0xFE top/bottom rows,
0x82 sides) and centre it on the strip glyphs (DEN centre
(164,92) = fld; DCA gate 11 glyph centre y=144 vs table point
140, +4).  prepareFrame resets work from clean each frame, so
the horizontal glyph restores itself elsewhere.  Diagonal NYC
gate 11 (hd45) keeps the horizontal frame centred on fld.
check_cursorvert: glyph centres match strip centres for
ATL/FTW10/FTW11/DEN/DCA10/DCA11.  Suite green, TSC 0, build OK.

## Cursor vertical-frame REVERTED (2026-12-28, user: nobody asked for rotation)

The 7x20 rotated frame (1c2ec43) is withdrawn at the user's
direction: sprite 0 must keep the original horizontal 20x7 shape
always (C64 never changes it).  Hook check only: parked-hover
frame centre = fld point for every gate.  Vertical fields:
DEN gate 10 fld (164,92) = strip glyph centre (cells x160-168,
y80-104) — frame 154..173 x 89..95, i.e. centred but 20 px wide
over an 8 px strip (~6 px overhang each side); DCA gate 11
fld (228,140) vs strip glyph centre (228,144) — frame 4 px north
of centre plus the same sideways overhang (river side).
No behaviour change beyond the revert.  check_cursorvert now
asserts hook-on-fld for all gates; check_cursor green.

## Zasady: WSH + restricted zone + corridors described (2026-12-28)

User: WSH airport undescribed in ZASADY, "strefa zakazana" too
enigmatic, 3 corridors at DCA unexplained (beside corridor? too
low/high?).  Decoded from data: DCA FIELD11_LABEL=WSH (gate 11,
vertical strip cells x224-232/y136-152, fld (228,140), hd0);
gate 10 National (84,100) hd270.  DCA edge fixes CHI/STL/NY/LA/
PAR/FTW/BER/ATL/MIA; routes funnel: west fixes + NY/PAR/BER to
National; ATL/MIA north along x=228 WSH corridor.  Restricted
zone geography: building-glyph cluster east of WSH strip across
the river bend, codes rows14-16 cols28-31 (x224-256, y112-136).
W object loops $3CB7/$3D09 end in SV$1C++ crash on box contact
with special object records (templates at $95A0); exact altitude
predicate undecoded — manual states prohibition at any height
("shot down").  Port does NOT enforce restricted zone/storms/
mountains yet (checkConflicts = aircraft pairs only).  Zasady
gained STREFA ZAKAZANA + KORYTARZE paragraphs (corridors are
preferred routes, not mandatory lanes; constraints are exit
fix@4000, separation, terrain, restricted zone, fuel) and a full
LOTNISKA paragraph.  Text only, no mechanics change.

## Special-object collision law decoded + ported (2026-12-28, user order: port it, don't just describe it)

Static decode (W $3BEF-$3DBB end-of-sweep routine, K $8D97/$8E03,
$4407 record loader, $448A crash tail) + BASIC 6.PRG l933-l940
(decoded listing /tmp/basic6.txt this session) + emulator probes
/tmp/probe_objects6.py (6a unit grid of $8D97+$8E03, 6b live
DEN/DCA clones, 6c/7 storm cadence):

- Two subjects scanned once per serve sweep, candidates = pool
  records 0..25 with b10==0 (port: stage 0, non-ground states):
  LOOP_A ($3CB7) subject = pool slot26 = airport page obj0 at
  $95A0 (storm band); LOOP_B ($3D09) subject = slot27 = page obj1
  (static box), loaded via $4407 idx27 after the (SV$0C&6) gate.
- Box law ($8E03 point test vs subject SV$60/62/64, extents
  SV$66/68 = subject bytes 3/4; $8D97 Y=1): candidate crashes iff
  b10==0 AND lo<=b<hi per axis (lo = centre-extent clamped at 0
  on borrow; hi = centre+extent EXCLUSIVE) AND 0<=b2<centre_b2+16
  AND NOT exact centre (b0,b1,b2 all equal -> $8E03 returns 2 ->
  $8B40 result==1 fails). Crash: SV$1C++ (CR, BASIC V14), $448A
  tail erases candidate (b10=$FF store at $44EE-$44F4 in the
  traced path). Port: crashes+1, DONE (pair-crash tail filters).
- Geometry: DEN obj1 [16,120,47,15,118] -> x[1,31) y[2,238)
  alt b2<63 (3875 ft crashes on the port grid, 4000 ft safe).
  DCA obj1 [120,120,64,7,7] -> x[113,127) y[113,127) alt b2<80
  (5000 ft entry altitude is SAFE over the zone — code law, the
  manual's "any height / shot down" overstates it). Storm obj0
  [0, b1, 64, 9, 17]: x[b0-9,b0+9) y[b1-17,b1+17) alt b2<80.
  All 37 unit edges verified directly against real $8D97/$8E03
  code in the emulator (probe6a, all OK); live clones crashed
  at $3D69 with CR 0->1 (probe6b DEN+DCA). Note WSH strip
  centreline x=228 sits inside the DCA box x-range: a WSH
  departure flown straight north below 5000 ft enters the box
  (y<127) and is shot down; the corridor route turns west at
  y=140, outside the box. That is the original law.
- Activation (BASIC l933-l940 pokes on the loaded page):
  obj1 b10 ($95BA): 255, then 0 iff M==3 (DEN) or M==4 (DCA);
  obj2/obj3 b10 ($95CA/$95DA): 255 always (slots 28/29 never
  subjects). obj0 b10 ($95AA): 255 unless GM odd AND NOT
  (S<4 AND (S=1 OR M<>3)) — i.e. GM odd AND (S>=4 OR (S>1 AND
  M==3)) — then b0=0, b1=71+INT(GM/3) (l935-936; also $976E|=6,
  $9766/$9767=8, $9740/$9742 pokes with no collision role).
  GM = PEEK($D012) raster byte at game start (l549) — port has
  no raster byte; seedByte (crypto per new game, recorded in
  replays) is the equivalent per-shift timing byte.
- Storm motion (W $3C7B): byte0 increments BEFORE the scan, once
  per two sweeps ((SV$0C&2) gate); emulator probe7: +1 per
  exactly 2 movement steps of a tracked record = +1 per 4
  clock-s. b0>173 -> deactivate for the shift ($3C5D-$3C71).
  Port: stormB0 starts 1, +1 per 4 clock-s in clockStep().
- Side bytes noted, not ported: storm setup writes VIC sprite
  1/2 X = (b0+1)*2 ($3C91-$3C98 via $8D0A); no Y-reg writer for
  sprites 1/2 exists in W/K/T asm (only the cursor setter $8106
  writes $D001), so the storm sprite Y/stamp path is undecided
  — no visual invented. Port sprites 1/2 currently always off
  (STATIONS carry only slots 3-7 from dumps).
- Port implementation: sim.ts obj1Box/obj1Active/storm fields,
  ctor BASIC-l933-940 activation, clockStep storm advance,
  checkConflicts special scan after the pair loop (DONE/ground/
  stage>0 skipped, exact-centre exclusion). check_special.ts
  29 assertions OK (boxes, edges, alt thresholds, exact centre,
  stage/ground immunity, activation matrix, storm cadence).
  ZASADY TEREN/STREFA paragraphs corrected to the code law
  (storm + restricted: below 5000 ft; at 5000 ft safe).

## Descent fix, CLEAR-LAND commit, storm visual, board audit (user report)

- **Descent stopped at ALT 1**: the port's stick vertical axis used a
  drag-distance target (`fireBaseAlt + altSteps*1000`, 8 px/step), so a
  moderate drag from 5000 ft ordered only ~1000 ft and the digit froze
  at 1. W `$31F4` is rate-based (digital stick): every serve visit
  with vertical deflection steps SV$12 by 1000 ft (16 b2 units) in the
  deflection direction. Port `integrateStick` vertical is now
  rate-based: held down walks the order to 0; neutral stick leaves the
  walked order. Horizontal unchanged (press-anchored target).
  `check_tempo` updated to the rate law; `check_descent` covers it.
- **After CLEAR LAND only turning** (user order): `landCommitted` on
  the aircraft, set by `landSelected()` and by any altitude order
  reaching 0 for a dest-field aircraft (stick/keys/setAlt). While set:
  climb orders (`altitudeSelected`/`setAltitudeSelected`/stick-up)
  ignored, HOLD blocked (`holdSelected`/`transmitStickHold`); heading
  orders remain. Cleared at touchdown and on EXIT. Departures are
  never latched. (No latch was found in W `$31F4`/`$2F67` — this is
  the user's explicit gameplay order, implemented as such.)
- **Storm visual found in original data** (not invented): sprites 1/2
  use S.PRG pattern ptrs 44-47 (`board_data.sprites.S` offsets
  768-1023) — a dense 24x21 cloud blob, variants rotated by the port's
  existing $2C+v cycling. Boot VIC state (emulator runs, all
  airports): Y1=100+Z, Y2=121+Z (BASIC `$9740/$9742` pokes, Z =
  stormB1-71), X1=X2=0 initially; colours $D028/$D029 = 8 at DCA,
  7 at ATL/FTW/DEN/NYC; $D01B=$F8/$D01C=$06 (storm sprites NOT behind
  background, NOT multicolour). X follows the storm record byte0
  through the shared aircraft shadow prep (board left = 2*b0-12,
  centred on the crash-box centre). Port: `sprites()` emits the two
  cloud sprites iff `stormActive`.
- **Board graphics audit**: static board verified exact against
  PRG/emulator ground truth — codes == <M>.PRG body[0:1000] (all 5
  airports); colours are a deterministic function of code (harness
  snapshot reproduced 0-diff on a fresh run; only blank codes 0/32
  vary contextually); bitmap expansion `CHARSET[r*256+code]` matches
  the VirtualC64 live dump (NYC, `ka_live.bin` `$6000`) except
  dynamic stamps (bar text/icons) — 40/1000 cells differ, all dynamic;
  screen bytes 0xF4x200+0xF1x800 exact; sprite ptrs
  [253,45,44,32,36,36,40,40] exact. No junk glyphs in the static
  template. (Note: `ka_live.bin` $D800 is plain RAM shadow, not
  colour RAM — colour truth is the engine snapshot above.)
- **WSH paint** (DCA, from PRG codes): strip glyph code 68 (vertical
  bar) cols 28 rows 17-18; dotted corridor (code 0 centre-dot) comes
  from the SW diagonally (22,23)->(24,22)->(26,21) then a short
  vertical dotted piece (28,21..23) into the airport glyphs, and from
  the NE diagonally (34,10)->(31,11) into the horizontal dotted bar
  at row 12 (y96) north of the field. Paint is byte-identical to the
  original file data; port `routes.ts` paths are vestigial (mode
  ROUTE is never engaged; HOLD is a continuous turn), so no straight
  corridor segment is flown by the port.

## CLEAR-LAND latch removed (user report, 2026-12-28)

User report: ordering landing once in flight locked the aircraft
(only turning possible) and was trivially triggered by accident.
Root cause: the port-only `landCommitted` latch (added 0b80fa7 on an
earlier user order; already noted there as absent from W) engaged the
moment ANY altitude order reached 0 for a dest-field aircraft —
stick-down walks the order 1000 ft per serve visit to 0 under the
rate law, so a brief accidental drag latched it. Re-verified in
original: stick path $31A5->$31F4 has no SV$20==0 gate; $2F67 treats
SV$20==0 as phrase 39 only. There is NO latch in the original: order
0 is a plain altitude order, re-orderable at any time until the
touchdown verdict. Port: `landCommitted` field and all sets/reads
removed (stick, keys, setAlt, LAND, HOLD guards, touchdown/EXIT
clears); rules text corrected. `check_descent` updated (climb after
0 works via keys/setAlt/stick-up; LAND re-orders 0). MANUAL-LAND-OK.

## Mountains threshold corroborated (Grokipedia, user-supplied)
Grokipedia KA page (citing the manual): non-landing aircraft exit
at exactly 4000 ft; mountains require minimum 4000 ft. Matches the
recovered law (DEN box alt b2<63 crashes; 4000 ft safe). Rules
TEREN clarified: 4000 ft is the normal exit altitude, so the DEN
range is no obstacle at standard altitude — only descending below
4000 ft in the western band is fatal.
