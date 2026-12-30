# Kennedy Approach - Struktura danych

## Pliki konfiguracyjne

### Q.PRG ($02A7) - 89 bajtów
Konfiguracja gry:
```
00 01 02 A0 00 00 00 00 03 F0 00 00 00 00 4E 00
BE 00 C0 05 00 92 BC E6 10 3A 64 8E B8 E2 0C 36
60 8A B4 DE 08 32 5C 86 B0 DA 04 2E 58 82 AC D6
00 2A 54 7E A8 D2 59 59 59 5A 5A 5A 5A 5A 5A 5B
5B 5B 5B 5B 5B 5C 5C 5C 5C 5C 5C 5D 5D 5D 5D 5D
5D 5E 5E 5E 5E 5E 5E 00 00
```

## Pliki danych binarnych

### A-E.PRG ($95A0) - 5 × 469 bajtów
Struktura danych dla różnych lotnisk lub poziomów:

| Plik | Adres | Opis |
|------|-------|------|
| A.PRG | $95A0 | Dane lotniska 1 |
| B.PRG | $9775 | Dane lotniska 2 |
| C.PRG | $994A | Dane lotniska 3 |
| D.PRG | $9B1F | Dane lotniska 4 |
| E.PRG | $9CF4 | Dane lotniska 5 |

Każdy plik ma podobną strukturę:
- Pierwsze 16 bajtów: nagłówek
- Ostatnie 16 bajtów: dane końcowe

## Struktura ekranu

### H.PRG ($0400-$0800) - 1024 bajty
Dane ekranu:
- 40 kolumn × 25 wierszy = 1000 bajtów
- 24 bajty dodatkowe
- Format: każdy bajt = kod znaku PETSCII

### 1-5.PRG ($4800-$5000) - 5 × 2048 bajtów
Mapy lotnisk:
- 5 różnych map dla 5 lotnisk
- Format: screen data 40x25
- Każdy bajt = kod znaku PETSCII

### V.PRG ($6000-$8000) - 8192 bajtów
Bitmapa lub character data:
- 320x200 bitmap (1bpp) = 8000 bajtów
- 192 bajty dodatkowe
- Format: bitmapa 1 bit na piksel

### X.PRG ($5000) - 2369 bajtów
Dane ekranu:
- Prawdopodobnie dane dodatkowe dla ekranu

### Z.PRG ($5000) - 3072 bajtów
Dane (relokowany z $4000):
- Prawdopodobnie dane ekranu lub mapy

### M.PRG ($5992) - 1386 bajtów
Dane (relokowany z $6000):
- Prawdopodobnie dane graficzne

### O.PRG ($5EFC) - 260 bajtów
Dane (relokowany z $6000):
- Prawdopodobnie mały plik danych

### J.PRG ($9800) - 9920 bajtów
Duży plik danych (relokowany z $5000):
- Prawdopodobnie duży plik danych graficznych lub map

### N.PRG ($C000) - 1664 bajtów
Dane:
- Prawdopodobnie dane ekranu lub mapy

### S.PRG ($C800) - 1024 bajty
Dane ekranu:
- Prawdopodobnie screen data 40x25

### Y.PRG ($4C00) - 1024 bajty
Dane ekranu:
- Prawdopodobnie screen data 40x25

### P.PRG ($FF40+$7F40) - 128 bajtów × 2
Dane (relokowany z $4000):
- Dwie kopie tego samego pliku
- Prawdopodobnie mały plik danych

## Format danych ekranu

### Screen Data (40x25)
Każdy bajt reprezentuje jeden znak na ekranie:
- 0x00-0xFF: kod PETSCII
- 0x20: spacja
- 0x41-0x5A: litery A-Z
- 0x61-0x7A: litery a-z
- 0x30-0x39: cyfry 0-9

### Bitmapa (320x200, 1bpp)
Każdy bajt reprezentuje 8 pikseli:
- Bit 7: piksel 0
- Bit 6: piksel 1
- ...
- Bit 0: piksel 7
- 0 = czarny, 1 = biały

### Character Data
Każdy znak zajmuje 8 bajtów:
- 8 wierszy × 8 pikseli
- 1 bit na piksel
- 0 = tło, 1 = znak

## Mapowanie pamięci

### Obszar ekranu
- $0400-$07FF: Screen RAM (1000 bajtów)
- $D800-$DBFF: Color RAM (1000 bajtów)
- $DC00-$DFFF: I/O VIC

### Obszar fontu
- $3800-$3FFF: Font C64 (2048 bajtów)
- 256 znaków × 8 bajtów = 2048 bajtów

### Obszar bitmapy
- $6000-$7FFF: Bitmapa (8192 bajtów)
- 320x200 (1bpp) = 8000 bajtów
- 192 bajty dodatkowe

### Obszar sprite'ów
- $D000-$D010: Sprite registers
- $D010: Sprite X MSB
- $D015: Sprite enable
- $D017: Sprite Y extend
- $D01B: Sprite priority
- $D01C: Sprite multicolor
- $D01D: Sprite X expand
- $D025: Sprite MC1
- $D026: Sprite MC2

## Podsumowanie

Gra Kennedy Approach używa:
1. **Screen data** (40x25) do wyświetlania map lotnisk
2. **Bitmapa** (320x200) do wyświetlania grafiki
3. **Font C64** do wyświetlania tekstu
4. **Sprite'y** do wyświetlania statków powietrznych
5. **Dane binarne** do przechowywania konfiguracji lotnisk

Format danych:
- Bajty = kody PETSCII dla tekstu
- Bity = piksele dla bitmapy
- Bajty = dane binarne dla konfiguracji
