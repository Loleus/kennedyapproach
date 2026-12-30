# Kennedy Approach — port TS (funkcje gry przepisane 1:1)

Przepisana w TypeScript rozgrywka oryginalnego Kennedy Approach (C64, 1985).
Bez emulatora: zasoby to dokładne dumpy ekranów/bitmap/radarów z oryginalnej
gry (`tools/export_port_assets.py` → `src/port/assets.ts`), renderer VIC-II
jest portem zwalidowanej semantyki z `tools/render_live_frame.py`
(wszystkie ekrany i radary renderują się piksel-w-piksel jak w VC64 —
zweryfikowane 0 różnic, także ekran tytułowy z odrzutowcem).

## Interfejs (styl Locomotion, jeden ekran)

Ekran gry (canvas C64) wypełnia tło; wszystko pozostałe to przeciągalne
okna React unoszące się nad nim. Główny ekran to oryginalny tytuł z HUGE
odrzutowcem (bitmapa `V.PRG` + screen/color RAM złapane z żywego VC64 —
dump `ka_hunt3` nr 99). Cała gra jest obsługiwana myszą: **zero kodów
dostępów, zero pisania na klawiaturze**.

Przepływ: START → OPTIONS (skill 1–5, klik) → JOB OFFERS (klik karty
lotniska = start zmiany od razu) → radar → EVALUATION (koniec zmiany).

## Sterowanie (radar, tylko mysz)

- Klik samolotu na radarze (albo jego wiersza w oknie TRAFFIC) — wybór
- Okno CONTROL: przyciski kursu (◀15°/15°▶ oraz 0°…315°), wysokości
  (−500/+500, presety 1k–4k), `LAND` (prowadzi na lotnisko po profilu
  podejścia), `EXIT SECTOR`
- Okno STATUS: lotnisko, zegar, komunikaty radiowe, lądowania/katastrofy
- Pasek narzędzi na dole (jak w Locomotion): przełączanie okien, pauza,
  koniec zmiany; DEMO — autopilot lata zamiast Ciebie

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
- `src/App.tsx` — shell Locomotion: canvas + przeciągalne okna React
  (Welcome/Options/Job Offers/Traffic/Control/Status/Evaluation)
- `src/port/sim.ts` — symulacja radaru (przepisane funkcje silnika:
  ruch samolotów, autopilot demo, lądowania, konflikty, statystyki)
- `src/port/vic.ts` — renderer VIC-II (tekst/ECM/multicolor/bitmapa/sprite'y)
- `src/port/assets.ts` — wygenerowane zasoby: `TITLE_PIC` (tytuł z samolotem),
  ekrany tekstowe, radary 4 lotnisk, mapa glifów
- `src/main.tsx` — mount Reacta

Regeneracja zasobów: `python3 tools/export_port_assets.py`
(wymaga dumpów w `analysis/memory/`).
