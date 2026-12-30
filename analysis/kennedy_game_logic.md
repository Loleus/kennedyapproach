# Kennedy Approach - Logika gry

## Entry Point i inicjalizacja

### $2300 (W.PRG)
```assembly
2300: JMP $8B94    ; Skok do głównej pętli w K.PRG
```

### $8B94 (K.PRG) - Główna pętla
```assembly
8B94: LDX #$28     ; X = 40 (szerokość ekranu)
8B96: STX $8659    ; Limit = 40
8B99: STX $8656    ; Flaga = 40
8B9C: LDX #$00     ; X = 0
8B9E: STX $8658    ; Baza adresu = 0
8BA1: STX $8654    ; Flaga = 0
8BA4: DEX          ; X = -1
8BA5: DEX          ; X = -2
8BA6: JMP $2303    ; Skok do funkcji inicjalizacji
```

### $8B45 (K.PRG) - Inicjalizacja
```assembly
8B45: LDY #$00     ; Y = 0
8B47: JMP $8B2D    ; Skok do funkcji porównania
```

## Funkcje rysowania

### $8D0A (K.PRG) - Rysowanie sprite'a X
```assembly
8D0A: JSR $8D42    ; Oblicz adres sprite'a
8D0D: LDA $8630,X  ; Pobierz pozycję X
8D10: STA $D000,Y  ; Zapisz do VIC sprite X
8D13: LDA $8CCB,Y  ; Pobierz maskę
8D16: PHA          ; Zapisz maskę na stos
8D17: LDA $8CCA,Y  ; Pobierz maskę
8D1A: AND $D010    ; AND z VIC sprite X MSB
8D1D: STA $862D    ; Zapisz wynik
8D20: LDA $8631,X  ; Pobierz pozycję Y
8D23: ROR A        ; Przesuń w prawo
8D24: PLA          ; Przywróć maskę
8D25: BCC $8D2D    ; Jeśli brak przeniesienia
8D27: ORA $862D    ; OR z wynikiem
8D2A: STA $862D    ; Zapisz
8D2D: LDA $862D    ; Pobierz wynik
8D30: STA $D010    ; Zapisz do VIC sprite X MSB
8D33: DEX          ; X -= 2
8D34: DEX
8D35: RTS
```

### $8D36 (K.PRG) - Rysowanie sprite'a Y
```assembly
8D36: JSR $8D42    ; Oblicz adres sprite'a
8D39: LDA $8630,X  ; Pobierz pozycję X
8D3C: STA $D001,Y  ; Zapisz do VIC sprite Y
8D3F: DEX          ; X -= 2
8D40: DEX
8D41: RTS
```

### $8D42 (K.PRG) - Obliczanie adresu sprite'a
```assembly
8D42: TYA          ; Y = A
8D43: BMI $8D4A    ; Jeśli Y < 0
8D45: ASL A        ; Y *= 2
8D46: TAY          ; A = Y
8D47: LDA $8660,Y  ; Pobierz z tabeli
8D4A: ASL A        ; Y *= 2
8D4B: TAY          ; A = Y
8D4C: RTS
```

## Funkcje dźwiękowe

### $26A0 (W.PRG) - Inicjalizacja dźwięku
```assembly
26A0: .byte $03    ; Dane
26A1: JMP $268C    ; Skok do funkcji
26A4: LDA #$07     ; A = 7
26A6: STA $D418    ; Filter Mode = 7
26A9: LDA #$08     ; A = 8
26AB: STA $D403    ; Voice 1 PWM = 8
26AE: LDY #$2C     ; Y = 44
26B0: JSR $86EE    ; Kopiowanie z tabeli
26B3: LDY #$06     ; Y = 6
26B5: LDA #$DC     ; A = $DC
26B7: JSR $887F    ; Ustawienie wartości 16-bit
26BA: JSR $8A09    ; Zapis 16-bit przez adres
26BD: LDA #$59     ; A = $59
26BF: STA $DC0F    ; Zapis do $DC0F
26C2: LDA #$00     ; A = 0
26C4: STA $D3      ; $D3 = 0
26C6: LDA #$00     ; A = 0
26C8: STA $D6      ; $D6 = 0
```

### $330F (W.PRG) - Odtwarzanie dźwięku
```assembly
330F: STA $D404    ; Voice 1 CTRL = A
3312: DEX          ; X -= 2
3313: DEX
3314: LDA #$02     ; A = 2
3316: STA $D405    ; Voice 1 AD = 2
3319: JSR $87A5    ; Zerowanie wartości
331C: LDA $8630,X  ; Pobierz wartość
331F: STA $D406    ; Voice 1 SR = A
3322: DEX          ; X -= 2
3323: DEX
3324: LDA #$1E     ; A = 30
3326: STA $D401    ; Voice 1 FREQ_H = 30
3329: LDA #$41     ; A = $41
332B: STA $D404    ; Voice 1 CTRL = $41
```

### $394F (W.PRG) - Odtwarzanie dźwięku (2)
```assembly
394F: STA $D401    ; Voice 1 FREQ_H = A
3952: JSR $87A5    ; Zerowanie wartości
3955: LDA $8630,X  ; Pobierz wartość
3958: STA $D404    ; Voice 1 CTRL = A
395B: DEX          ; X -= 2
395C: DEX
395D: JSR $87A5    ; Zerowanie wartości
3960: LDA $8630,X  ; Pobierz wartość
3963: STA $D405    ; Voice 1 AD = A
3966: DEX          ; X -= 2
3967: DEX
3968: LDA #$80     ; A = $80
396A: STA $D406    ; Voice 1 SR = $80
396D: LDA #$41     ; A = $41
396F: STA $D404    ; Voice 1 CTRL = $41
```

## Funkcje pomocnicze

### $8C80 (K.PRG) - Obliczanie adresu ekranu
```assembly
8C80: LDY $D6      ; Y = $D6
8C82: CLC          ; Clear carry
8C83: LDA $8BA9,Y  ; Pobierz z tabeli
8C86: ADC $D3      ; Dodaj $D3
8C88: STA $D1      ; $D1 = wynik
8C8A: LDA $8BC2,Y  ; Pobierz z tabeli
8C8D: ADC $0288    ; Dodaj $0288
8C90: STA $D2      ; $D2 = wynik
8C92: RTS
```

### $8C79 (K.PRG) - Zapis do ekranu
```assembly
8C79: STA ($D1),Y  ; Zapisz A do adresu ($D1),Y
8C7B: INY          ; Y++
8C7C: INC $D3      ; $D3++
8C7E: DEX          ; X--
8C7F: RTS
```

## Zmienne ekranu

### $D1-$D3
- $D1: Adres bazowy ekranu (niski bajt)
- $D2: Adres bazowy ekranu (wysoki bajt)
- $D3: Przesunięcie w linii

### $D6
- Indeks bieżącej linii ekranu

### $0288
- Baza adresu ekranu (wysoki bajt)

## Tabela sprite'ów ($8CCA-$8CCB)
```assembly
8CCA: .byte $FE, $02, $FB, $04, $F7, $08, $EF, $10, $DF, $20, $BF, $40, $7F, $80
8CCB: .byte $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01, $01
```

## Tabela adresów ekranu ($8BA9-$8BC2)
```assembly
8BA9: .byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
8BC2: .byte $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
```

## Podsumowanie

Gra Kennedy Approach używa:
1. **VIC sprites** do rysowania statków powietrznych
2. **SID Voice 1** do dźwięków
3. **Tabele** do przechowywania pozycji sprite'ów
4. **Zmienne $D1-$D3** do zarządzania ekranem
5. **Funkcje pomocnicze** do obliczania adresów

Mechanika gry:
- Poruszanie statków po ekranie
- Odtwarzanie dźwięków
- Wyświetlanie komunikatów ATC
- System kariery i statystyk
