# Kennedy Approach — port TS (funkcje gry przepisane 1:1)

Przepisana w TypeScript rozgrywka oryginalnego Kennedy Approach (C64, 1985).
Bez emulatora: zasoby to dokładne dumpy ekranów/bitmap/sprite'ów z oryginalnej
gry (`tools/export_port_assets.py` → `src/port/assets.ts`), renderer VIC-II
jest portem zwalidowanej semantyki z `tools/render_live_frame.py`
(ekran tytułowy, OPTIONS, JOB OFFERS, ACCESS CODE i radar renderują się
piksel-w-piksel jak w VC64).

## Przepływ gry (jak w oryginale)
TITLE → (klawisz) OPTIONS: wpisz 1-5 (skill), Enter; `D` = demo →
JOB OFFERS: strzałki/1-4 + Enter → ACCESS CODE: wpisz słowo kodu z listy
1-16 i Enter → radar → F7 = EVALUATION (NEW GAME / INSTANT REPLAY / SAVE REPLAY).

## Sterowanie (radar)
- TAB lub klik — wybierz samolot (Command Mode) albo zwolnij wybór (Esc / długie SPACJA)
- ← → — kurs komendowy (±15°), ↑ ↓ — wysokość komendowa (±500 ft)
- SPACJA (krótko) — transmisja „Roger” (zatwierdza komendy), przytrzymanie >0,9 s — koniec Command Mode
- F1 — pauza, F7 — koniec zmiany (EVALUATION), TAB — następny samolot

Zasady: sprowadź samolot do pasa lotniska (żółty pas) na wysokości ≤1000 ft
wzdłuż osi pasa; konflikty <13 px przy różnicy wysokości <1000 ft liczą
opóźnienia, kolizje = katastrofa. Wyjście poza sektor na ≥2000 ft = obsłużony.

## Uruchomienie
```bash
cd game
npm install
npm run dev     # http://localhost:5173
npm run build   # produkcja do dist/
```

## Struktura
- `src/port/vic.ts` — renderer VIC-II (tekst/ECM/multicolor/bitmapa/sprite'y)
- `src/port/assets.ts` — wygenerowane zasoby (ekrany, radary 4 lotnisk, mapa glifów)
- `src/port/game.ts` — przepisane funkcje gry: ekrany, symulacja radarusterowanie
- `src/main.tsx` — host canvasa

Regeneracja zasobów: `python3 tools/export_port_assets.py`
(wymaga dumpów w `analysis/memory/`).
