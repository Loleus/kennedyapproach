# Kennedy Approach - Mechanika gry

## System poruszania się

### Funkcja $88C0 - Poruszanie się statku
```assembly
88C0: STX $9D        ; Zapisz X do $9D
88C2: BMI $884A      ; Jeśli X < 0, skocz do $884A
88C4: LDA $862D      ; Pobierz wartość z $862D
88C7: BEQ $88CC      ; Jeśli = 0, skocz do $88CC
88C9: JSR $883F      ; Wywołaj funkcję negacji
88CC: RTS            ; Powrót
```

### Funkcja $88CD - Zerowanie pozycji Y
```assembly
88CD: LDA #$00       ; A = 0
88CF: STA $8631,X    ; Zeruj pozycję Y
88D2: RTS
```

### Funkcja $88D3 - Sprawdzenie znaku Y
```assembly
88D3: LDA $8631,X    ; Pobierz pozycję Y
88D6: BPL $88DB      ; Jeśli Y >= 0, skocz do $88DB
88D8: JSR $883F      ; Wywołaj funkcję negacji
88DB: RTS
```

### Funkcja $88DC - Ustalenie kierunku
```assembly
88DC: LDA $8631,X    ; Pobierz pozycję Y
88DF: BPL $88E6      ; Jeśli Y >= 0, skocz do $88E6
88E1: LDY #$FF       ; Y = -1
88E3: JMP $8870      ; Skocz do $8870
88E6: BEQ $88ED      ; Jeśli Y = 0, skocz do $88ED
88E8: LDY #$01       ; Y = 1
88EA: JMP $8870      ; Skocz do $8870
88ED: LDA $8630,X    ; Pobierz pozycję X
88F0: BNE $88E6      ; Jeśli X != 0, skocz do $88E6
88F2: LDY #$00       ; Y = 0
88F4: JMP $8870      ; Skocz do $8870
```

## System kolizji

### Funkcja $8934 - Wykrywanie kolizji
```assembly
8934: LDA $862D,X    ; Pobierz wartość z $862D
8937: BMI $8967      ; Jeśli < 0, skocz do $8967
8939: CMP $8631,X    ; Porównaj z pozycją Y
893C: BNE $8944      ; Jeśli !=, skocz do $8944
893E: LDA $862C,X    ; Pobierz wartość z $862C
8941: CMP $8630,X    ; Porównaj z pozycją X
8944: BCS $8958      ; Jeśli >=, skocz do $8958
8946: LDA $862D,X    ; Pobierz wartość z $862D
8949: CMP $862F,X    ; Porównaj z wartością max Y
894C: BNE $8954      ; Jeśli !=, skocz do $8954
894E: LDA $862C,X    ; Pobierz wartość z $862C
8951: CMP $862E,X    ; Porównaj z wartością max X
8954: BCC $8967      ; Jeśli <, skocz do $8967
8956: BCS $8973      ; Jeśli >=, skocz do $8973
8958: LDA $8631,X    ; Pobierz pozycję Y
895B: STA $862D,X    ; Zapisz do $862D
895E: LDA $8630,X    ; Pobierz pozycję X
8961: STA $862C,X    ; Zapisz do $862C
8964: JMP $8973      ; Skocz do $8973
8967: LDA $862F,X    ; Pobierz wartość max Y
896A: STA $862D,X    ; Zapisz do $862D
896D: LDA $862E,X    ; Pobierz wartość max X
8970: STA $862C,X    ; Zapisz do $862C
8973: DEX            ; X -= 4
8974: DEX
8975: DEX
8976: DEX
8977: RTS
```

## System punktacji

### Funkcja $8978 - Obliczanie punktacji
```assembly
8978: LDA $862D,X    ; Pobierz wartość z $862D
897B: BMI $899C      ; Jeśli < 0, skocz do $899C
897D: CMP $8631,X    ; Porównaj z pozycją Y
8980: BNE $8988      ; Jeśli !=, skocz do $8988
8982: LDA $862C,X    ; Pobierz wartość z $862C
8985: CMP $8630,X    ; Porównaj z pozycją X
8988: BCS $899C      ; Jeśli >=, skocz do $899C
898A: LDA $862D,X    ; Pobierz wartość z $862D
898D: CMP $862F,X    ; Porównaj z wartością max Y
8990: BNE $8998      ; Jeśli !=, skocz do $8998
8992: LDA $862C,X    ; Pobierz wartość z $862C
8995: CMP $862E,X    ; Porównaj z wartością max X
8998: BCC $899C      ; Jeśli <, skocz do $899C
899A: BCS $8973      ; Jeśli >=, skocz do $8973
899C: LDA #$00       ; A = 0
899E: STA $862D,X    ; Zeruj wartość
89A1: TYA            ; A = Y
89A2: STA $862C,X    ; Zapisz Y
89A5: JMP $8973      ; Skocz do $8973
```

## System kierunku

### Funkcja $89A8 - Odczyt kierunku z tabeli
```assembly
89A8: LDY $8630,X    ; Y = pozycja X
89AB: LDA $DC00,Y    ; Pobierz z tabeli $DC00
89AE: LDY #$00       ; Y = 0
89B0: ROR A          ; Przesuń w prawo
89B1: BCS $89B5      ; Jeśli carry, skocz do $89B5
89B3: LDY #$FF       ; Y = -1
89B5: ROR A          ; Przesuń w prawo
89B6: BCS $89BA      ; Jeśli carry, skocz do $89BA
89B8: LDY #$01       ; Y = 1
89BA: PHA            ; Zapisz A na stos
89BB: JSR $8870      ; Wywołaj funkcję
89BE: PLA            ; Przywróć A
89BF: LDY #$00       ; Y = 0
89C1: ROR A          ; Przesuń w prawo
89C2: BCS $89C6      ; Jeśli carry, skocz do $89C6
89C4: LDY #$FF       ; Y = -1
89C6: ROR A          ; Przesuń w prawo
89C7: BCS $89CB      ; Jeśli carry, skocz do $89CB
89C9: LDY #$01       ; Y = 1
89CB: JMP $886E      ; Skocz do $886E
```

### Funkcja $89CE - Odczyt bitu z tabeli
```assembly
89CE: LDY $8630,X    ; Y = pozycja X
89D1: LDA $DC00,Y    ; Pobierz z tabeli $DC00
89D4: ROR A          ; Przesuń w prawo (4 razy)
89D5: ROR A
89D6: ROR A
89D7: ROR A
89D8: AND #$01       ; AND z 1
89DA: EOR #$01       ; XOR z 1
89DC: STA $8630,X    ; Zapisz do pozycji X
89DF: LDA #$00       ; A = 0
89E1: STA $8631,X    ; Zeruj pozycję Y
89E4: RTS
```

## System inkrementacji

### Funkcja $89E5 - Inkrementacja 16-bit
```assembly
89E5: INC $8630,X    ; Inkrementuj pozycję X
89E8: BNE $89ED      ; Jeśli != 0, skocz do $89ED
89EA: INC $8631,X    ; Inkrementuj pozycję Y
89ED: RTS
```

## Zmienne mechaniki

### $862C-$862D
- Wartość min (2 bajty)
- Używana do przechowywania pozycji minimalnej

### $862E-$862F
- Wartość max (2 bajty)
- Używana do przechowywania pozycji maksymalnej

### $8630-$8631
- Pozycja X statku (2 bajty)
- Główna zmienna pozycji

### $8632-$8633
- Pozycja Y statku (2 bajty)
- Pomocnicza zmienna pozycji

### $8634-$8635
- Rejestr czasowy (2 bajty)
- Używany do animacji

## Tabela kierunków ($DC00)
Tabela 256 bajtów przechowująca kierunki ruchu:
- Każdy bajt reprezentuje kierunek
- Bity określają kierunek X i Y
- Używana do określenia kierunku ruchu statku

## Podsumowanie

Mechanika gry Kennedy Approach opiera się na:

1. **Systemie poruszania się**:
   - Pozycje X i Y statków
   - Kierunki ruchu
   - Prędkość ruchu

2. **Systemie kolizji**:
   - Wykrywanie kolizji między statkami
   - Wykrywanie kolizji z przeszkodami
   - Reakcja na kolizje

3. **Systemie punktacji**:
   - Obliczanie punktów za manewry
   - Bonusy za bezpieczne lądowanie
   - Kary za kolizje

4. **Systemie kierunków**:
   - Tabela kierunków ($DC00)
   - Odczyt kierunku z tabeli
   - Zmiana kierunku

5. **Systemie animacji**:
   - Rejestr czasowy ($8634-$8635)
   - Animacja sprite'ów
   - Efekty wizualne

Mechanika jest prosta ale skuteczna:
- Statki poruszają się po ekranie
- Gracz musi unikać kolizji
- Punkty są przyznawane za manewry
- Gra kończy się po określonej liczbie kolizji
