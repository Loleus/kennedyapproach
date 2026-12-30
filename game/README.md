# Kennedy Approach — port TS (funkcje gry przepisane 1:1)

Przepisana w TypeScript rozgrywka oryginalnego Kennedy Approach (C64, 1985).
Bez emulatora: zasoby to dokładne dumpy ekranów/bitmap/radarów z oryginalnej
gry (`tools/export_port_assets.py` → `src/port/assets.ts`), renderer VIC-II
jest portem zwalidowanej semantyki z `tools/render_live_frame.py`
(wszystkie ekrany i radary renderują się piksel-w-piksel jak w VC64 —
zweryfikowane 0 różnic, także ekran tytułowy z odrzutowcem).

## Interfejs (natywne menu React, jeden ekran, system menu Locomotion)

Canvas C64 w tle (tytuł z samolotem / radar); przed grą **jedno**
statyczne okienko menu React z natywnymi przyciskami DOM: skill
1–5, lista lotnisk (klik = start zmiany od razu), Demo flight,
Replay from disk oraz widoki **Audio** i **Graphics** w tym samym
panelu. Style przepisane 1:1 z `Loleus/locomotionpwa` (`.wwrap/.wcard`
`#23594fc7` radius 23px, `.wopt`, `.wbtn`, `.wsel` dropdown, `.toggle`
On/Off, font Chelsea Market) — patrz `src/App.css` i FINDINGS.md.
Opcje Audio/Graphics: pełne, działające (kategorie dźwięków SID,
głośność + test, wybór MOS 6581 R2/R4/8580; fullscreen, skala
ekranu, pełny panel CRT loco: presety COLOR/B-W/GREEN, palety
PEPTO/COLODORE/ORG C64/BROWSER, raster width, intensity,
antialiasing), zapisywane w localStorage.
Bez przeciąganych okien, bez ekranów rastrowych jako menu.

## Sterowanie (radar)

- Przeciągnięcie na samolocie = joystick (lewo/prawo skręt,
  góra/dół wysokość), kółko = wysokość, TAB = następny samolot,
  ENTER = LAND, H = HOLD, SPACE = turbo, F1 = pauza, ESC = koniec
  zmiany; w stopce natywne przyciski Pause / End shift.

Zasady: sprowadź samolot do pasa lotniska na wysokości ≤1000 ft wzdłuż osi
pasa — wtedy sam się wyrówna i wyląduje. Konflikty <13 px przy różnicy
wysokości <1000 ft liczą opóźnienia, kolizje = katastrofa. Wyjście poza
sektor na ≥2000 ft = obsłużony.

## Uruchomienie
```bash
cd game
npm install
npm run dev     # http://localhost:5173
npm run build   # produkcja do dist/
```

## Struktura
- `src/App.tsx` — jedno natywne menu React (skill/lotniska/Audio/Graphics)
  + radar na canvasie + panel EVALUATION
- `src/port/sim.ts` — symulacja radaru (przepisane funkcje silnika:
  ruch samolotów, autopilot demo, lądowania, konflikty, statystyki)
- `src/port/vic.ts` — renderer VIC-II (tekst/ECM/multicolor/bitmapa/sprite'y)
- `src/port/assets.ts` — wygenerowane zasoby: `TITLE_PIC` (tytuł z samolotem),
  ekrany tekstowe, radary 4 lotnisk, mapa glifów
- `src/main.tsx` — mount Reacta

Regeneracja zasobów: `python3 tools/export_port_assets.py`
(wymaga dumpów w `analysis/memory/`).
