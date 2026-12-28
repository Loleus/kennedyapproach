# Kennedy Approach - Browser Reconstruction

Rekonstrukcja gry **Kennedy Approach** (Commodore 64, 1985) w przeglądarce, oparta na analizie oryginalnych plików PRG.

## Architektura

Projekt naśladuje architekturę **Wozzle** i **Locomotion**:

```
┌─────────────────────────────────────────────────────────────┐
│                        App.tsx                              │
│                   (Główny Router)                          │
├──────────────┬──────────────┬──────────────┬────────────────┤
│ IntroScreen  │  MainMenu    │ GameCanvas   │ SettingsModal  │
│  (React)     │   (React)    │  (Canvas)    │    (React)     │
├──────────────┼──────────────┼──────────────┼────────────────┤
│CareerScreen  │GameOverScreen│ GameEngine   │ InputManager   │
│  (React)     │   (React)    │  (Canvas)    │ AudioManager   │
└──────────────┴──────────────┴──────────────┴────────────────┘
```

### Zasady architektury

1. **Canvas tylko dla gameplay** - cała rozgrywka renderowana na canvasie 320x200 (natywna rozdzielczość C64)
2. **Wszystko inne w React** - menu, ustawienia, intro, ekrany końcowe to komponenty HTML/React
3. **Jeden ekran wyboru przed grą** - poziom trudności, lotnisko, tryb gry - wszystko na jednym ekranie
4. **Miejsce na HD** - struktura pozwala na dodanie trybu HD w przyszłości (etykieta "HD MODE - COMING SOON")
5. **Dźwięk SID** - AudioManager z obsługą efektów SID (placeholder dla WebSid)

## Funkcje

### Tryby gry
- **CAREER** - system kariery z awansami i pensją
- **FREE PLAY** - swobodna gra bez konsekwencji
- **DEMO** - tryb demonstracyjny

### Poziomy trudności
| Poziom | Nazwa | Opis |
|--------|-------|------|
| 1 | TRAINEE | Łatwy - nauka |
| 2 | GRAVEYARD | Lekki ruch |
| 3 | AFTERNOON | Średni ruch |
| 4 | MORNING | Duży ruch |
| 5 | PRIME TIME | Chaos szczytu |

### Lotniska
- ATL - Atlanta (Hartsfield-Jackson)
- DFW - Dallas-Fort Worth
- DEN - Denver International
- DCA - Washington D.C. (Ronald Reagan)
- JFK - New York (John F. Kennedy)

### System kariery
- Promocje na podstawie wyników
- Rangi GS-1 do GS-11
- Pensja rośnie z awansami
- Odblokowywanie lotnisk

## Technologie

- **React 18** - komponenty UI
- **TypeScript** - typowanie
- **Vite** - bundler i dev server
- **Canvas 2D** - rendering gry (320x200, pixel-perfect)
- **Web Audio API** - dźwięki (placeholder dla SID)

## Uruchomienie

```bash
cd game
npm install
npm run dev
```

Otwórz `http://localhost:5173`

## Struktura katalogów

```
game/
├── src/
│   ├── components/
│   │   ├── App.tsx              # Główny komponent/router
│   │   ├── IntroScreen.tsx      # Ekran intro z boot sequence
│   │   ├── MainMenu.tsx         # Główne menu (wybór poziomu, lotniska, trybu)
│   │   ├── GameCanvas.tsx       # Canvas z grą
│   │   ├── SettingsModal.tsx    # Modal ustawień
│   │   ├── CareerScreen.tsx     # Ekran kariery
│   │   └── GameOverScreen.tsx   # Ekran końcowy
│   ├── game/
│   │   ├── GameEngine.ts        # Główny silnik gry
│   │   ├── Renderer.ts          # Renderer canvas
│   │   ├── InputManager.ts      # Obsługa wejścia
│   │   ├── AudioManager.ts      # Obsługa dźwięku
│   │   ├── types.ts             # Definicje typów
│   │   ├── constants.ts         # Dane lotnisk, poziomów
│   │   └── useGameEngine.ts     # React hook dla silnika
│   ├── main.tsx                 # Entry point
│   └── index.html               # HTML template
├── package.json
├── vite.config.ts
└── tsconfig.json
```

## Mapowanie z oryginalnego C64

| Oryginał | Rekonstrukcja |
|----------|---------------|
| F.PRG (BOOT) | IntroScreen - boot sequence |
| G.PRG (loader) | IntroScreen - "PLEASE DON'T STEAL" |
| 6.PRG (menu BASIC) | MainMenu - wybór poziomu/lotniska |
| W.PRG (game code) | GameEngine - główna pętla |
| T.PRG (ATC messages) | Renderer - komunikaty |
| K.PRG (math routines) | GameEngine - logika |
| SID (dźwięk) | AudioManager - efekty |
| VIC sprites | Canvas - samoloty jako trójkąty |
| 320x200 bitmap | Canvas 320x200 |

## Rozszerzenia w przyszłości

1. **WebSid integration** - autentyczna emulacja SID 6581
2. **HD Mode** - wyższa rozdzielczość, wygładzone grafiki
3. **Więcej lotnisk** - dodatkowe mapy
4. **Pogoda** - system warunków atmosferycznych
5. **Ruch uliczny** - samoloty startujące

## Źródło

Projekt oparty na analizie oryginalnych plików z dysku C64:
- `analysis/kennedy_structure.md` - struktura i ładowanie
- `analysis/kennedy_mechanics.md` - mechanika gry
- `analysis/kennedy_data_structure.md` - formaty danych
- `analysis/kennedy_game_logic.md` - logika gry
