# Kennedy Approach - Podsumowanie analizy

## Przegląd

Kennedy Approach to gra ATC (Air Traffic Control) na Commodore 64, w której gracz zarządza ruchem lotniczym na lotnisku. Gra została przeanalizowana na poziomie kodu źródłowego (PRG files).

## Struktura plików

### Pliki wykonywalne
| Plik | Rozmiar | Opis |
|------|---------|------|
| F.PRG | 287 B | Boot loader |
| G.PRG | 1345 B | Główny loader z zabezpieczeniami |
| 6.PRG | 6551 B | Program BASIC (menu, kariera) |
| W.PRG | 9428 B | Kod główny gry (assembler) |
| K.PRG | 3360 B | Routines matematyczne |
| T.PRG | 1269 B | Komunikaty ATC |

### Pliki danych
| Plik | Rozmiar | Opis |
|------|---------|------|
| Q.PRG | 89 B | Konfiguracja |
| H.PRG | 1024 B | Dane ekranu |
| 1-5.PRG | 5 × 2048 B | Mapy lotnisk |
| V.PRG | 8192 B | Bitmapa |
| X.PRG | 2369 B | Dane ekranu |
| Z.PRG | 3072 B | Dane (relokowany) |
| M.PRG | 1386 B | Dane (relokowany) |
| O.PRG | 260 B | Dane (relokowany) |
| J.PRG | 9920 B | Duży plik danych |
| N.PRG | 1664 B | Dane |
| S.PRG | 1024 B | Dane ekranu |
| Y.PRG | 1024 B | Dane ekranu |
| P.PRG | 128 B × 2 | Dane (relokowany) |
| A-E.PRG | 5 × 469 B | Dane binarne |

## Łańcuch ładowania

```
F.PRG (BOOT)
  ↓
G.PRG (LOADER)
  ↓
I.PRG (ZABEZPIECZENIA)
  ↓
K.PRG, T.PRG, X.PRG, S.PRG, Q.PRG, M.PRG, P.PRG, O.PRG, N.PRG, J.PRG, W.PRG, V.PRG, Y.PRG, Z.PRG
  ↓
6.PRG (MAIN BASIC)
  ↓
W.PRG (GAME CODE)
```

## Mechanika gry

### Poziomy trudności
1. **TRAINEE** - Początkujący
2. **GRAVEYARD** - Cmentarzysko
3. **AFTERNOON** - Popołudnie
4. **MORNING** - Rano
5. **PRIME TIME** - Szczyt

### Lotniska
1. **ATLANTA**
2. **DALLAS-FT.WORTH**
3. **DENVER**
4. **WASHINGTON,D.C.**
5. **NEW YORK**

### System kariery
- **Promocja**: Awans jeśli C2 ≤ 30 i RK ≠ 7
- **Zwolnienie**: Jeśli CR + EE + EX = 0 AND CF ≤ 1 AND FP < 45
- **Pensja**: SL/12
- **Bonus**: 100 * (CP - FP + 2*EL)
- **Kariera total**: MN = MN + B

### Statystyki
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

## Komunikaty ATC

### Instrukcje
- TURN RIGHT->
- TURN LEFT->
- DESCEND->
- CLIMB->
- HOLD R. AT VOR
- HOLD L. AT VOR

### Statusy
- TURNING R.->
- TURNING L.->
- DESCENDING->
- CLIMBING->
- HOLDING AT VOR

### Alerty
- EMERGENCY!
- MINUTES FUEL!
- SAY HEADING AND ALTITUDE

### Pozwolenia
- CLEAR->LAND

## System dźwięku

### SID Voice 1
- $D404: VOICE1_CTRL
- $D405: VOICE1_AD (Attack/Decay)
- $D406: VOICE1_SR (Sustain/Release)
- $D401: VOICE1_FREQ_H
- $D403: VOICE1_PW_H
- $D418: FILTER_MODE

### Funkcje dźwiękowe
- $26A0: Inicjalizacja dźwięku
- $330F: Odtwarzanie dźwięku
- $394F: Odtwarzanie dźwięku (2)

## System grafiki

### VIC Sprites
- $D010: SPRITE_X_MSB
- $D015: SPRITE_ENABLE
- $D017: SPRITE_Y_EXTEND
- $D01B: SPRITE_PRIORITY
- $D01C: SPRITE_MULTICOLOR
- $D01D: SPRITE_X_EXPAND
- $D025: SPRITE_MC1
- $D026: SPRITE_MC2

### Funkcje rysowania
- $8D0A: Rysowanie sprite'a X
- $8D36: Rysowanie sprite'a Y
- $8D42: Obliczanie adresu sprite'a

## Routines matematyczne (K.PRG)

### Operacje arytmetyczne (16-bit)
- $8726: Dodawanie 16-bit
- $8733: Odejmowanie 16-bit
- $881D: Przesunięcie w prawo
- $8835: Przesunięcie w lewo (ASL)
- $883F: Negacja 16-bit
- $8863: Ustawienie wartości 16-bit
- $89E5: Inkrementacja 16-bit
- $89EE: Dekrementacja 16-bit

### Operacje logiczne
- $8B40: AND z akumulatorem
- $8B86: OR z akumulatorem
- $8B8D: XOR z akumulatorem

### Operacje na pamięci
- $88F7: Odczyt bajtu z adresu
- $8909: Zapis bajtu do adresu
- $8916: Odczyt 16-bit z adresu
- $891F: Zapis 16-bit do adresu

## Mechanika gry

### System poruszania się
- Pozycje X i Y statków
- Kierunki ruchu
- Prędkość ruchu

### System kolizji
- Wykrywanie kolizji między statkami
- Wykrywanie kolizji z przeszkodami
- Reakcja na kolizje

### System punktacji
- Obliczanie punktów za manewry
- Bonusy za bezpieczne lądowanie
- Kary za kolizje

### System kierunków
- Tabela kierunków ($DC00)
- Odczyt kierunku z tabeli
- Zmiana kierunku

## Zabezpieczenia

### I.PRG ($8000)
- Kod zabezpieczeń przed kopiowaniem
- Funkcje kopiowania pamięci
- Obsługa wektorów przerwań

### G.PRG
- Banner "PLEASE DON'T STEAL THIS PROGRAM !"
- Sprawdzenie integralności dysku
- Komunikat o kradzieży

### 6.PRG
- Banner "BROKEN BY EAGLE SOFT!"

## Crack/Protection

### Osobne programy na dysku
- STEALTH.PRG: Crack JEDI
- TRACK & FIELD.PRG: Crack 7UP
- ACCESS CODE.PRG: Narzędzie do kodów dostępu

**Uwaga**: Te programy NIE są częścią Kennedy Approach, ale znajdują się na tym samym dysku.

## Mapa pamięci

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

## Narzędzia analizy

### tools/prg_inventory.py
Inwentaryzacja wszystkich plików PRG/SEQ:
- SHA-256
- Adres ładowania
- Rozmiar
- Printable strings

### tools/classify_prgs.py
Klasyfikacja plików:
- Entropia
- Gęstość opcode 6502

### tools/disasm_prg.py
Disasembler 6502:
- Linear disassembly
- Obsługa znanych adresów

## Podsumowanie

Kennedy Approach to gra ATC na Commodore 64 z:
- **5 poziomami trudności**
- **5 lotniskami**
- **Systemem kariery**
- **Komunikatami ATC**
- **Systemem dźwięku SID**
- **Systemem grafiki VIC**
- **Mechaniką poruszania się statków**
- **Systemem kolizji i punktacji**

Gra została przeanalizowana na poziomie kodu źródłowego, co pozwala na:
- Pełne zrozumienie mechaniki gry
- Rekonstrukcję w przeglądarce (Canvas/TypeScript/Phaser 3)
- Zachowanie wierności oryginałowi
