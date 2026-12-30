# Kennedy Approach - Analiza struktury gry

## 1. Łańcuch ładowania

```
F.PRG (BOOT) → G.PRG (loader/protection) → 6.PRG (main BASIC) → W.PRG (game code)
```

### F.PRG (BOOT)
- Wyświetla "LOADING KENNEDY APPROACH..."
- Ładuje G.PRG

### G.PRG (LOADER)
- Banner: "PLEASE DON'T STEAL THIS PROGRAM !"
- Ładuje I.PRG (kod zabezpieczeń)
- Ładuje wszystkie pliki gry:
  - K.PRG → $86E0 (routines matematyczne)
  - T.PRG → $8100 (komunikaty ATC)
  - X.PRG → $5000 (dane ekranu)
  - S.PRG → $C800 (dane ekranu)
  - Q.PRG → $02A7 (konfiguracja)
  - M.PRG → $5992 (RELOKOWANY z $6000)
  - P.PRG → $FF40 + $7F40 (RELOKOWANY z $4000)
  - O.PRG → $5EFC (RELOKOWANY z $6000)
  - N.PRG → $C000 (dane)
  - J.PRG → $9800 (RELOKOWANY z $5000)
  - W.PRG → $2300 (kod główny)
  - V.PRG → $6000 (dane graficzne)
  - Y.PRG → $4C00 (dane ekranu)
  - Z.PRG → $5000 (RELOKOWANY z $4000)
- Ładuje 6.PRG (main career/menu)

## 2. Menu główne (6.PRG)

### Opcje:
- Wybór poziomu trudności (1-5)
- R: Replay z dysku
- D: Demo
- Banner: "BROKEN BY EAGLE SOFT!"

### Poziomy trudności:
| Poziom | Nazwa | Wartość |
|--------|-------|---------|
| 1 | TRAINEE | 1 |
| 2 | GRAVEYARD | 4 |
| 3 | AFTERNOON | 13 |
| 4 | MORNING | 8 |
| 5 | PRIME TIME | 5 |

### Lotniska:
1. ATLANTA
2. DALLAS-FT.WORTH
3. DENVER
4. WASHINGTON,D.C.
5. NEW YORK

## 3. System kariery

### Promocja:
- Rank (RK) 7-11 → GS7-GS11
- Awans jeśli: C2 ≤ 30 i RK ≠ 7

### Zwolnienie:
- Jeśli: CR + EE + EX = 0 AND CF ≤ 1 AND FP < 45

### Ekonomia:
- Pensja: SL/12
- Bonus: 100 * (CP - FP + 2*EL)
- Kariera total: MN = MN + B

## 4. Statystyki gry

| Zmienna | Opis |
|---------|------|
| CP | Flight Completions |
| EL | Emergency Landings |
| C2 | Total Crashes |
| CF | Minute Conflicts |
| CR | Crashes |
| EX | Bad Exits |
| EE | Exits with Emergency |
| FP | Minutes Flight Delays |

## 5. Komunikaty ATC (T.PRG)

### Instrukcje:
- TURN RIGHT->
- TURN LEFT->
- DESCEND->
- CLIMB->
- HOLD R. AT VOR
- HOLD L. AT VOR

### Statusy:
- TURNING R.->
- TURNING L.->
- DESCENDING->
- CLIMBING->
- HOLDING AT VOR

### Alerty:
- EMERGENCY!
- MINUTES FUEL!
- SAY HEADING AND ALTITUDE

### Pozwolenia:
- CLEAR->LAND

## 6. System dźwięku (W.PRG)

### SID Voice 1:
- $D404: VOICE1_CTRL
- $D405: VOICE1_AD (Attack/Decay)
- $D406: VOICE1_SR (Sustain/Release)
- $D401: VOICE1_FREQ_H
- $D403: VOICE1_PW_H
- $D418: FILTER_MODE

### Użycie:
- Inicjalizacja dźwięków
- Efekty podczas gry
- Alerty ATC

### Mowa ESS (Electronic Speech Systems) — N.PRG + J.PRG + kolejka K.PRG $8EA5
- Silnik ESS: N.PRG, API pod $C080 → $C4CF (A=$FD ustawia bazę danych
  $C56C/D, A=$FE wyłącza, inaczej indeks frazy). Dane: J.PRG
  (indeks 45 wpisów w $9800 po relokacji; frazy 0-39 z dźwiękiem,
  40-44 puste/cisza). Odtwarzanie tylko rejestrem głośności SID
  $D418 (16 poziomów, cisza = 7-8) z przerwaniem CIA2 Timera A
  ($65 zliczeń ≈ 9830 Hz PAL); próbki rosną w buforze $C000.
- Kolejka K.PRG $8EA5 (kolejka $8E65, tick $8EE0 z CIA2 Timer B):
  bajt <128 = indeks frazy ESS; $80 = stop (wyczyść kolejkę);
  $81-$FD (≠$FE/$FF) = zdarzenie wysokości głosu — indeks
  (bajt&$7F)-1 do tabel $8D8D/$8D8B → $C56F/$C571 (w grze tylko
  $81: 00/$FF i $82: $64/$FD); $FE = cisza; $FF = burst szumu
  (V2) + fraza 44.
- Mapowanie fraz (z wywołań W.PRG): 0-9 cyfry, 10 United, 11 American,
  12 Delta, 13 Air Force, 14 numer N, 15 „say heading and altitude",
  16 „this is", 17 „emergency", 18 „minutes fuel", 22+25 holding/VOR,
  39 przy CLEAR->LAND. Pełne strumienie próbek fraz 0-39:
  `game/src/audio/essData.ts` (wygenerowane emulatorem 6502 przez
  sterownik N.PRG).

## 7. Grafika

### VIC Sprites:
- $D010: SPRITE_X_MSB
- $D015: SPRITE_ENABLE
- $D017: SPRITE_Y_EXTEND
- $D01B: SPRITE_PRIORITY
- $D01C: SPRITE_MULTICOLOR
- $D01D: SPRITE_X_EXPAND
- $D025: SPRITE_MC1
- $D026: SPRITE_MC2

### Dane graficzne:
- Font: L.PRG ($3800-$4000) - 2048 bajtów
- Map data: 1-5.PRG ($4800-$5000) - 5 × 2048 bajtów
- Screen data: H.PRG ($0400-$0800) - 1024 bajty
- V.PRG ($6000-$8000) - 8192 bajty (bitmap/character data)
- J.PRG ($9800-$BF00) - 9920 bajtów (relokowany z $5000)

## 8. Mapa pamięci

| Adres | Rozmiar | Opis |
|-------|---------|------|
| $0000-$00FF | 256 | Zero Page |
| $0100-$01FF | 256 | Stack |
| $02A7-$0300 | 89 | Q.PRG (konfiguracja) |
| $0400-$0800 | 1024 | H.PRG (dane ekranu) |
| $0801-$2198 | 6551 | 6.PRG (main BASIC) |
| $2300-$47D4 | 9428 | W.PRG (kod główny) |
| $3800-$4000 | 2048 | L.PRG (font) |
| $4800-$5000 | 10240 | 1-5.PRG (mapy) |
| $5000-$5941 | 2369 | X.PRG + Z.PRG |
| $5992-$5EFC | 1386 | M.PRG + O.PRG |
| $6000-$8000 | 8192 | V.PRG (grafika) |
| $8000-$8100 | 256 | I.PRG (zabezpieczenia) |
| $8100-$85F5 | 1269 | T.PRG (komunikaty ATC) |
| $86E0-$9400 | 3360 | K.PRG (routines) |
| $95A0-$9775 | 2345 | A-E.PRG (dane) |
| $9800-$BF00 | 9920 | J.PRG (dane) |
| $C000-$C680 | 1664 | N.PRG (dane) |
| $C800-$CC00 | 1024 | S.PRG (dane ekranu) |
| $FF40-$FFC0 | 128 | P.PRG (dane) |

## 9. Routines matematyczne (K.PRG)

### Główne funkcje:
- $86EE: Kopiowanie danych z tabeli
- $8708: Zapisywanie danych do tabeli
- $8717: Inicjalizacja tablicy
- $8726: Dodawanie 16-bit
- $8733: Odejmowanie 16-bit
- $8749: Korekcja adresu
- $8755: Dodawanie z tabelą
- $876C: Odejmowanie od tabeli
- $8783: Przypisanie z tabelą
- $87DC: Mnożenie przez przesunięcie
- $881D: Przesunięcie w prawo (dzielenie)
- $8835: Przesunięcie w lewo (mnożenie)
- $8863: Ustawienie wartości 16-bit
- $8870: Ustawienie wartości 16-bit ze znakiem
- $888F: Obliczanie indeksu * 9 + 1
- $88F7: Odczyt bajtu z adresu
- $8909: Zapis bajtu do adresu
- $8916: Odczyt 16-bit z adresu
- $891F: Zapis 16-bit do adresu
- $89A8: Odczyt z tabeli $DC00
- $89CE: Odczyt bitu z tabeli $DC00
- $89E5: Inkrementacja 16-bit
- $89EE: Dekrementacja 16-bit
- $89FA: Kopiowanie 16-bit
- $8A09: Zapis 16-bit przez adres
- $8A1C: Odczyt 16-bit przez adres

## 10. Pliki zabezpieczeń

### I.PRG ($8000):
- Kod zabezpieczeń przed kopiowaniem
- Funkcje kopiowania pamięci
- Obsługa wektorów przerwań

### G.PRG:
- Banner "PLEASE DON'T STEAL THIS PROGRAM !"
- Sprawdzenie integralności dysku
- Komunikat o kradzieży

## 11. Crack/Protection

### Banner w 6.PRG:
- "BROKEN BY EAGLE SOFT!"

### Osobne programy na dysku:
- STEALTH.PRG - crack JEDI
- TRACK & FIELD.PRG - crack 7UP
- ACCESS CODE.PRG - narzędzie do kodów dostępu

Te programy NIE są częścią Kennedy Approach, ale znajdują się na tym samym dysku.
