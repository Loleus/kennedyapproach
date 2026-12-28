# Kennedy Approach - Analiza C64 i Rekonstrukcja Web

Repozytorium zawiera analizę gry **Kennedy Approach** (Commodore 64, 1985) oraz rekonstrukcję w przeglądarce.

## Zawartość

```
├── analysis/          # Dokumentacja analizy źródła C64
├── game/              # Rekonstrukcja w przeglądarce (React + Canvas)
├── org_prg/           # Oryginalne pliki PRG z dysku C64
├── tools/             # Narzędzia do analizy
└── docs/              # Dodatkowa dokumentacja
```

## Szybki start - Gra w przeglądarce

```bash
cd game
npm install
npm run dev
```

Otwórz `http://localhost:5173`

## Architektura rekonstrukcji

Projekt naśladuje architekturę **Wozzle** i **Locomotion**:

- **Canvas tylko dla gameplay** - cała rozgrywka na canvasie 320x200
- **Wszystko inne w React** - menu, ustawienia, intro w HTML/React
- **Jeden ekran wyboru** - poziom trudności, lotnisko, tryb na jednym ekranie
- **Miejsce na HD** - struktura pozwala na dodanie trybu HD
- **Dźwięk SID** - AudioManager z obsługą efektów (placeholder dla WebSid)

### Struktura komponentów

```
App.tsx (Router)
├── IntroScreen      - Boot sequence C64
├── MainMenu         - Wybór poziomu/lotniska/trybu
├── GameCanvas       - Canvas 320x200 z grą
│   └── GameEngine   - Silnik gry
│       ├── Renderer - Rysowanie (C64 colors, font)
│       ├── Input    - Klawiatura/mysz
│       └── Audio    - Efekty dźwiękowe
├── CareerScreen     - System kariery
├── SettingsModal    - Ustawienia
└── GameOverScreen   - Ekran końcowy
```

## Analiza źródła C64

Szczegółowa analiza w katalogu `analysis/`:
- `kennedy_structure.md` - Struktura gry i łańcuch ładowania (F→G→6→W)
- `kennedy_variables.md` - Zmienne i funkcje w pamięci
- `kennedy_game_logic.md` - Logika gry i entry points
- `kennedy_data_structure.md` - Formaty danych i mapy pamięci
- `kennedy_mechanics.md` - Mechanika (ruch $88C0, kolizje $8934, punktacja $8978)
- `kennedy_summary.md` - Podsumowanie całej analizy

## Narzędzia analizy

```bash
cd tools
python prg_inventory.py ../org_prg    # Inwentaryzacja plików
python classify_prgs.py ../org_prg    # Klasyfikacja (entropia, opcode)
python disasm_prg.py ../org_prg/W.PRG # Disasembler 6502
```

## Mapowanie C64 → Web

| Oryginał C64 | Rekonstrukcja Web |
|--------------|-------------------|
| F.PRG (BOOT) | IntroScreen - boot sequence |
| G.PRG (loader) | IntroScreen - "PLEASE DON'T STEAL" |
| 6.PRG (menu BASIC) | MainMenu - wybór poziomu/lotniska |
| W.PRG (game code) | GameEngine - główna pętla |
| T.PRG (ATC) | Renderer - komunikaty ATC |
| K.PRG (math) | GameEngine - logika 16-bit |
| SID 6581 | AudioManager - efekty |
| VIC sprites | Canvas - samoloty jako trójkąty |
| 320x200 bitmap | Canvas 320x200 |

## Licencja

Analiza edukacyjna. Oryginalna gra Kennedy Approach jest własnością praw do Digital Integration.
