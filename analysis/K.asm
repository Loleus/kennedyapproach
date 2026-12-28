86E0: 4C 00 23     JMP  $2300
86E3: CC 59 86     CPY  $8659
86E6: 30 06        BMI  $86EE
86E8: 98           TYA  
86E9: 18           CLC  
86EA: 6D 58 86     ADC  $8658
86ED: A8           TAY  
86EE: E8           INX  
86EF: E8           INX  
86F0: B9 60 86     LDA  $8660,Y
86F3: 9D 30 86     STA  $8630,X
86F6: B9 61 86     LDA  $8661,Y
86F9: 9D 31 86     STA  $8631,X
86FC: 60           RTS  
86FD: CC 59 86     CPY  $8659
8700: 30 06        BMI  $8708
8702: 98           TYA  
8703: 18           CLC  
8704: 6D 58 86     ADC  $8658
8707: A8           TAY  
8708: BD 30 86     LDA  $8630,X
870B: 99 60 86     STA  $8660,Y
870E: BD 31 86     LDA  $8631,X
8711: 99 61 86     STA  $8661,Y
8714: CA           DEX  
8715: CA           DEX  
8716: 60           RTS  
8717: 8D 59 86     STA  $8659
871A: BD 30 86     LDA  $8630,X
871D: 29 3F        AND  #$3F
871F: 0A           ASL  
8720: 8D 58 86     STA  $8658
8723: CA           DEX  
8724: CA           DEX  
8725: 60           RTS  
8726: 18           CLC  
8727: 7D 30 86     ADC  $8630,X
872A: 9D 30 86     STA  $8630,X
872D: 90 03        BCC  $8732
872F: FE 31 86     INC  $8631,X
8732: 60           RTS  
8733: 8D 53 86     STA  $8653
8736: 38           SEC  
8737: BD 30 86     LDA  $8630,X
873A: ED 53 86     SBC  $8653
873D: 9D 30 86     STA  $8630,X
8740: BD 31 86     LDA  $8631,X
8743: E9 00        SBC  #$00
8745: 9D 31 86     STA  $8631,X
8748: 60           RTS  
8749: CC 59 86     CPY  $8659
874C: 30 06        BMI  $8754
874E: 98           TYA  
874F: 18           CLC  
8750: 6D 58 86     ADC  $8658
8753: A8           TAY  
8754: 60           RTS  
8755: 20 49 87     JSR  $8749
8758: 18           CLC  
8759: B9 60 86     LDA  $8660,Y
875C: 7D 30 86     ADC  $8630,X
875F: 9D 30 86     STA  $8630,X
8762: B9 61 86     LDA  $8661,Y
8765: 7D 31 86     ADC  $8631,X
8768: 9D 31 86     STA  $8631,X
876B: 60           RTS  
876C: 20 49 87     JSR  $8749
876F: 38           SEC  
8770: BD 30 86     LDA  $8630,X
8773: F9 60 86     SBC  $8660,Y
8776: 9D 30 86     STA  $8630,X
8779: BD 31 86     LDA  $8631,X
877C: F9 61 86     SBC  $8661,Y
877F: 9D 31 86     STA  $8631,X
8782: 60           RTS  
8783: 20 49 87     JSR  $8749
8786: BD 30 86     LDA  $8630,X
8789: 99 60 86     STA  $8660,Y
878C: BD 31 86     LDA  $8631,X
878F: 99 61 86     STA  $8661,Y
8792: 60           RTS  
8793: 8D 53 86     STA  $8653
8796: 20 49 87     JSR  $8749
8799: AD 53 86     LDA  $8653
879C: 99 60 86     STA  $8660,Y
879F: A9 00        LDA  #$00
87A1: 99 61 86     STA  $8661,Y
87A4: 60           RTS  
87A5: A9 00        LDA  #$00
87A7: E8           INX  
87A8: E8           INX  
87A9: 9D 30 86     STA  $8630,X
87AC: 9D 31 86     STA  $8631,X
87AF: 60           RTS  
87B0: 18           CLC  
87B1: BD 30 86     LDA  $8630,X
87B4: 7D 2E 86     ADC  $862E,X
87B7: 9D 2E 86     STA  $862E,X
87BA: BD 31 86     LDA  $8631,X
87BD: 7D 2F 86     ADC  $862F,X
87C0: 9D 2F 86     STA  $862F,X
87C3: CA           DEX  
87C4: CA           DEX  
87C5: 60           RTS  
87C6: 38           SEC  
87C7: BD 2E 86     LDA  $862E,X
87CA: FD 30 86     SBC  $8630,X
87CD: 9D 2E 86     STA  $862E,X
87D0: BD 2F 86     LDA  $862F,X
87D3: FD 31 86     SBC  $8631,X
87D6: 9D 2F 86     STA  $862F,X
87D9: CA           DEX  
87DA: CA           DEX  
87DB: 60           RTS  
87DC: A0 10        LDY  #$10
87DE: A9 00        LDA  #$00
87E0: 9D 32 86     STA  $8632,X
87E3: 9D 33 86     STA  $8633,X
87E6: BD 30 86     LDA  $8630,X
87E9: 4A           LSR  
87EA: 90 13        BCC  $87FF
87EC: 18           CLC  
87ED: BD 32 86     LDA  $8632,X
87F0: 7D 2E 86     ADC  $862E,X
87F3: 9D 32 86     STA  $8632,X
87F6: BD 33 86     LDA  $8633,X
87F9: 7D 2F 86     ADC  $862F,X
87FC: 9D 33 86     STA  $8633,X
87FF: 7E 33 86     ROR  $8633,X
8802: 7E 32 86     ROR  $8632,X
8805: 7E 31 86     ROR  $8631,X
8808: 7E 30 86     ROR  $8630,X
880B: 88           DEY  
880C: D0 D8        BNE  $87E6
880E: BD 30 86     LDA  $8630,X
8811: 9D 2E 86     STA  $862E,X
8814: BD 31 86     LDA  $8631,X
8817: 9D 2F 86     STA  $862F,X
881A: CA           DEX  
881B: CA           DEX  
881C: 60           RTS  
881D: BD 31 86     LDA  $8631,X
8820: 2A           ROL  
8821: 7E 31 86     ROR  $8631,X
8824: 7E 30 86     ROR  $8630,X
8827: 88           DEY  
8828: D0 F3        BNE  $881D
882A: 60           RTS  
882B: 5E 31 86     LSR  $8631,X
882E: 7E 30 86     ROR  $8630,X
8831: 88           DEY  
8832: D0 F7        BNE  $882B
8834: 60           RTS  
8835: 1E 30 86     ASL  $8630,X
8838: 3E 31 86     ROL  $8631,X
883B: 88           DEY  
883C: D0 F7        BNE  $8835
883E: 60           RTS  
883F: 38           SEC  
8840: A9 00        LDA  #$00
8842: FD 30 86     SBC  $8630,X
8845: 9D 30 86     STA  $8630,X
8848: A9 00        LDA  #$00
884A: FD 31 86     SBC  $8631,X
884D: 9D 31 86     STA  $8631,X
8850: 60           RTS  
8851: 38           SEC  
8852: A9 00        LDA  #$00
8854: FD 2E 86     SBC  $862E,X
8857: 9D 2E 86     STA  $862E,X
885A: A9 00        LDA  #$00
885C: FD 2F 86     SBC  $862F,X
885F: 9D 2F 86     STA  $862F,X
8862: 60           RTS  
8863: E8           INX  
8864: E8           INX  
8865: 9D 30 86     STA  $8630,X
8868: A9 00        LDA  #$00
886A: 9D 31 86     STA  $8631,X
886D: 60           RTS  
886E: E8           INX  
886F: E8           INX  
8870: A9 00        LDA  #$00
8872: 9D 31 86     STA  $8631,X
8875: 98           TYA  
8876: 10 03        BPL  $887B
8878: DE 31 86     DEC  $8631,X
887B: 9D 30 86     STA  $8630,X
887E: 60           RTS  
887F: E8           INX  
8880: E8           INX  
8881: 9D 31 86     STA  $8631,X
8884: 98           TYA  
8885: 9D 30 86     STA  $8630,X
8888: 60           RTS  
8889: BC 30 86     LDY  $8630,X
888C: 4C 70 88     JMP  $8870
888F: E8           INX  
8890: E8           INX  
8891: A5 FB        LDA  $FB
8893: 0A           ASL  
8894: 0A           ASL  
8895: 18           CLC  
8896: 65 FB        ADC  $FB
8898: 18           CLC  
8899: 69 01        ADC  #$01
889B: 85 FB        STA  $FB
889D: 9D 30 86     STA  $8630,X
88A0: A9 00        LDA  #$00
88A2: 9D 31 86     STA  $8631,X
88A5: 8D 2D 86     STA  $862D
88A8: BD 2F 86     LDA  $862F,X
88AB: 10 06        BPL  $88B3
88AD: 20 51 88     JSR  $8851
88B0: EE 2D 86     INC  $862D
88B3: A0 08        LDY  #$08
88B5: 20 DE 87     JSR  $87DE
88B8: BD 35 86     LDA  $8635,X
88BB: 9D 31 86     STA  $8631,X
88BE: BD 34 86     LDA  $8634,X
88C1: 9D 30 86     STA  $8630,X
88C4: AD 2D 86     LDA  $862D
88C7: F0 03        BEQ  $88CC
88C9: 20 3F 88     JSR  $883F
88CC: 60           RTS  
88CD: A9 00        LDA  #$00
88CF: 9D 31 86     STA  $8631,X
88D2: 60           RTS  
88D3: BD 31 86     LDA  $8631,X
88D6: 10 03        BPL  $88DB
88D8: 20 3F 88     JSR  $883F
88DB: 60           RTS  
88DC: BD 31 86     LDA  $8631,X
88DF: 10 05        BPL  $88E6
88E1: A0 FF        LDY  #$FF
88E3: 4C 70 88     JMP  $8870
88E6: F0 05        BEQ  $88ED
88E8: A0 01        LDY  #$01
88EA: 4C 70 88     JMP  $8870
88ED: BD 30 86     LDA  $8630,X
88F0: D0 F4        BNE  $88E6
88F2: A0 00        LDY  #$00
88F4: 4C 70 88     JMP  $8870
88F7: 20 1D 8B     JSR  $8B1D
88FA: A0 00        LDY  #$00
88FC: E8           INX  
88FD: E8           INX  
88FE: A9 00        LDA  #$00
8900: 9D 31 86     STA  $8631,X
8903: B1 61        LDA  ($61),Y
8905: 9D 30 86     STA  $8630,X
8908: 60           RTS  
8909: 20 1D 8B     JSR  $8B1D
890C: A0 00        LDY  #$00
890E: BD 30 86     LDA  $8630,X
8911: 91 61        STA  ($61),Y
8913: CA           DEX  
8914: CA           DEX  
8915: 60           RTS  
8916: 20 1D 8B     JSR  $8B1D
8919: AC 60 86     LDY  $8660
891C: 4C 0E 89     JMP  $890E
891F: BD 30 86     LDA  $8630,X
8922: D0 03        BNE  $8927
8924: DE 31 86     DEC  $8631,X
8927: BD 31 86     LDA  $8631,X
892A: 48           PHA  
892B: BC 30 86     LDY  $8630,X
892E: 88           DEY  
892F: 98           TYA  
8930: 48           PHA  
8931: CA           DEX  
8932: CA           DEX  
8933: 60           RTS  
8934: BD 2D 86     LDA  $862D,X
8937: 30 2E        BMI  $8967
8939: DD 31 86     CMP  $8631,X
893C: D0 06        BNE  $8944
893E: BD 2C 86     LDA  $862C,X
8941: DD 30 86     CMP  $8630,X
8944: B0 12        BCS  $8958
8946: BD 2D 86     LDA  $862D,X
8949: DD 2F 86     CMP  $862F,X
894C: D0 06        BNE  $8954
894E: BD 2C 86     LDA  $862C,X
8951: DD 2E 86     CMP  $862E,X
8954: 90 11        BCC  $8967
8956: B0 1B        BCS  $8973
8958: BD 31 86     LDA  $8631,X
895B: 9D 2D 86     STA  $862D,X
895E: BD 30 86     LDA  $8630,X
8961: 9D 2C 86     STA  $862C,X
8964: 4C 73 89     JMP  $8973
8967: BD 2F 86     LDA  $862F,X
896A: 9D 2D 86     STA  $862D,X
896D: BD 2E 86     LDA  $862E,X
8970: 9D 2C 86     STA  $862C,X
8973: CA           DEX  
8974: CA           DEX  
8975: CA           DEX  
8976: CA           DEX  
8977: 60           RTS  
8978: BD 2D 86     LDA  $862D,X
897B: 30 1F        BMI  $899C
897D: DD 31 86     CMP  $8631,X
8980: D0 06        BNE  $8988
8982: BD 2C 86     LDA  $862C,X
8985: DD 30 86     CMP  $8630,X
8988: B0 12        BCS  $899C
898A: BD 2D 86     LDA  $862D,X
898D: DD 2F 86     CMP  $862F,X
8990: D0 06        BNE  $8998
8992: BD 2C 86     LDA  $862C,X
8995: DD 2E 86     CMP  $862E,X
8998: 90 02        BCC  $899C
899A: B0 D7        BCS  $8973
899C: A9 00        LDA  #$00
899E: 9D 2D 86     STA  $862D,X
89A1: 98           TYA  
89A2: 9D 2C 86     STA  $862C,X
89A5: 4C 73 89     JMP  $8973
89A8: BC 30 86     LDY  $8630,X
89AB: B9 00 DC     LDA  $DC00,Y
89AE: A0 00        LDY  #$00
89B0: 6A           ROR  
89B1: B0 02        BCS  $89B5
89B3: A0 FF        LDY  #$FF
89B5: 6A           ROR  
89B6: B0 02        BCS  $89BA
89B8: A0 01        LDY  #$01
89BA: 48           PHA  
89BB: 20 70 88     JSR  $8870
89BE: 68           PLA  
89BF: A0 00        LDY  #$00
89C1: 6A           ROR  
89C2: B0 02        BCS  $89C6
89C4: A0 FF        LDY  #$FF
89C6: 6A           ROR  
89C7: B0 02        BCS  $89CB
89C9: A0 01        LDY  #$01
89CB: 4C 6E 88     JMP  $886E
89CE: BC 30 86     LDY  $8630,X
89D1: B9 00 DC     LDA  $DC00,Y
89D4: 6A           ROR  
89D5: 6A           ROR  
89D6: 6A           ROR  
89D7: 6A           ROR  
89D8: 29 01        AND  #$01
89DA: 49 01        EOR  #$01
89DC: 9D 30 86     STA  $8630,X
89DF: A9 00        LDA  #$00
89E1: 9D 31 86     STA  $8631,X
89E4: 60           RTS  
89E5: FE 30 86     INC  $8630,X
89E8: D0 03        BNE  $89ED
89EA: FE 31 86     INC  $8631,X
89ED: 60           RTS  
89EE: BD 30 86     LDA  $8630,X
89F1: D0 03        BNE  $89F6
89F3: DE 31 86     DEC  $8631,X
89F6: DE 30 86     DEC  $8630,X
89F9: 60           RTS  
89FA: BD 30 86     LDA  $8630,X
89FD: 9D 32 86     STA  $8632,X
8A00: BD 31 86     LDA  $8631,X
8A03: 9D 33 86     STA  $8633,X
8A06: E8           INX  
8A07: E8           INX  
8A08: 60           RTS  
8A09: A0 00        LDY  #$00
8A0B: 20 1D 8B     JSR  $8B1D
8A0E: BD 30 86     LDA  $8630,X
8A11: 91 61        STA  ($61),Y
8A13: C8           INY  
8A14: BD 31 86     LDA  $8631,X
8A17: 91 61        STA  ($61),Y
8A19: CA           DEX  
8A1A: CA           DEX  
8A1B: 60           RTS  
8A1C: 20 1D 8B     JSR  $8B1D
8A1F: E8           INX  
8A20: E8           INX  
8A21: A0 00        LDY  #$00
8A23: B1 61        LDA  ($61),Y
8A25: 9D 30 86     STA  $8630,X
8A28: C8           INY  
8A29: B1 61        LDA  ($61),Y
8A2B: 9D 31 86     STA  $8631,X
8A2E: 60           RTS  
8A2F: A9 00        LDA  #$00
8A31: 8D 57 86     STA  $8657
8A34: 20 9E 8A     JSR  $8A9E
8A37: CA           DEX  
8A38: CA           DEX  
8A39: 20 9E 8A     JSR  $8A9E
8A3C: E8           INX  
8A3D: E8           INX  
8A3E: A9 00        LDA  #$00
8A40: 9D 34 86     STA  $8634,X
8A43: 9D 35 86     STA  $8635,X
8A46: 9D 32 86     STA  $8632,X
8A49: 9D 33 86     STA  $8633,X
8A4C: A0 10        LDY  #$10
8A4E: 1E 34 86     ASL  $8634,X
8A51: 3E 35 86     ROL  $8635,X
8A54: 1E 2E 86     ASL  $862E,X
8A57: 3E 2F 86     ROL  $862F,X
8A5A: 3E 32 86     ROL  $8632,X
8A5D: 3E 33 86     ROL  $8633,X
8A60: 38           SEC  
8A61: BD 32 86     LDA  $8632,X
8A64: FD 30 86     SBC  $8630,X
8A67: 8D 2D 86     STA  $862D
8A6A: BD 33 86     LDA  $8633,X
8A6D: FD 31 86     SBC  $8631,X
8A70: 8D 2E 86     STA  $862E
8A73: 90 0F        BCC  $8A84
8A75: FE 34 86     INC  $8634,X
8A78: AD 2D 86     LDA  $862D
8A7B: 9D 32 86     STA  $8632,X
8A7E: AD 2E 86     LDA  $862E
8A81: 9D 33 86     STA  $8633,X
8A84: 88           DEY  
8A85: D0 C7        BNE  $8A4E
8A87: BD 35 86     LDA  $8635,X
8A8A: 9D 31 86     STA  $8631,X
8A8D: BD 34 86     LDA  $8634,X
8A90: 9D 30 86     STA  $8630,X
8A93: AD 57 86     LDA  $8657
8A96: F0 03        BEQ  $8A9B
8A98: 20 3F 88     JSR  $883F
8A9B: 4C 0E 88     JMP  $880E
8A9E: BD 31 86     LDA  $8631,X
8AA1: 10 0B        BPL  $8AAE
8AA3: 20 3F 88     JSR  $883F
8AA6: A9 01        LDA  #$01
8AA8: 4D 57 86     EOR  $8657
8AAB: 8D 57 86     STA  $8657
8AAE: 60           RTS  
8AAF: CA           DEX  
8AB0: CA           DEX  
8AB1: A8           TAY  
8AB2: 20 FD 86     JSR  $86FD
8AB5: E8           INX  
8AB6: E8           INX  
8AB7: 8C 53 86     STY  $8653
8ABA: AC 54 86     LDY  $8654
8ABD: BD 32 86     LDA  $8632,X
8AC0: 99 00 86     STA  $8600,Y
8AC3: BD 33 86     LDA  $8633,X
8AC6: 99 01 86     STA  $8601,Y
8AC9: AD 53 86     LDA  $8653
8ACC: 99 02 86     STA  $8602,Y
8ACF: C8           INY  
8AD0: C8           INY  
8AD1: C8           INY  
8AD2: 8C 54 86     STY  $8654
8AD5: CA           DEX  
8AD6: CA           DEX  
8AD7: 60           RTS  
8AD8: 8C 53 86     STY  $8653
8ADB: 0E 53 86     ASL  $8653
8ADE: 8E 52 86     STX  $8652
8AE1: AC 54 86     LDY  $8654
8AE4: 8C 55 86     STY  $8655
8AE7: 88           DEY  
8AE8: 88           DEY  
8AE9: 88           DEY  
8AEA: 8C 54 86     STY  $8654
8AED: 30 2A        BMI  $8B19
8AEF: B9 02 86     LDA  $8602,Y
8AF2: CD 53 86     CMP  $8653
8AF5: D0 F0        BNE  $8AE7
8AF7: AE 53 86     LDX  $8653
8AFA: FE 60 86     INC  $8660,X
8AFD: D0 03        BNE  $8B02
8AFF: FE 61 86     INC  $8661,X
8B02: 38           SEC  
8B03: B9 00 86     LDA  $8600,Y
8B06: FD 60 86     SBC  $8660,X
8B09: B9 01 86     LDA  $8601,Y
8B0C: FD 61 86     SBC  $8661,X
8B0F: 18           CLC  
8B10: 30 07        BMI  $8B19
8B12: 38           SEC  
8B13: AC 55 86     LDY  $8655
8B16: 8C 54 86     STY  $8654
8B19: AE 52 86     LDX  $8652
8B1C: 60           RTS  
8B1D: BD 30 86     LDA  $8630,X
8B20: 85 61        STA  $61
8B22: BD 31 86     LDA  $8631,X
8B25: 85 62        STA  $62
8B27: CA           DEX  
8B28: CA           DEX  
8B29: 60           RTS  
8B2A: 20 C6 87     JSR  $87C6
8B2D: 8C 53 86     STY  $8653
8B30: 20 DC 88     JSR  $88DC
8B33: BD 30 86     LDA  $8630,X
8B36: CD 53 86     CMP  $8653
8B39: 38           SEC  
8B3A: F0 01        BEQ  $8B3D
8B3C: 18           CLC  
8B3D: CA           DEX  
8B3E: CA           DEX  
8B3F: 60           RTS  
8B40: A0 01        LDY  #$01
8B42: 4C 2D 8B     JMP  $8B2D
8B45: A0 00        LDY  #$00
8B47: 4C 2D 8B     JMP  $8B2D
8B4A: BC 2E 86     LDY  $862E,X
8B4D: BD 30 86     LDA  $8630,X
8B50: 9D 2E 86     STA  $862E,X
8B53: 98           TYA  
8B54: 9D 30 86     STA  $8630,X
8B57: BC 2F 86     LDY  $862F,X
8B5A: BD 31 86     LDA  $8631,X
8B5D: 9D 2F 86     STA  $862F,X
8B60: 98           TYA  
8B61: 9D 31 86     STA  $8631,X
8B64: 60           RTS  
8B65: 3D 30 86     AND  $8630,X
8B68: 9D 30 86     STA  $8630,X
8B6B: A9 00        LDA  #$00
8B6D: 9D 31 86     STA  $8631,X
8B70: 60           RTS  
8B71: BD 30 86     LDA  $8630,X
8B74: 3D 2E 86     AND  $862E,X
8B77: 9D 2E 86     STA  $862E,X
8B7A: BD 31 86     LDA  $8631,X
8B7D: 3D 2F 86     AND  $862F,X
8B80: 9D 2F 86     STA  $862F,X
8B83: CA           DEX  
8B84: CA           DEX  
8B85: 60           RTS  
8B86: 1D 30 86     ORA  $8630,X
8B89: 9D 30 86     STA  $8630,X
8B8C: 60           RTS  
8B8D: 5D 30 86     EOR  $8630,X
8B90: 9D 30 86     STA  $8630,X
8B93: 60           RTS  
8B94: A2 28        LDX  #$28
8B96: 8E 59 86     STX  $8659
8B99: 8E 56 86     STX  $8656
8B9C: A2 00        LDX  #$00
8B9E: 8E 58 86     STX  $8658
8BA1: 8E 54 86     STX  $8654
8BA4: CA           DEX  
8BA5: CA           DEX  
8BA6: 4C 03 23     JMP  $2303
8BA9: 00           BRK  
8BAA: 28           PLP  
8BAB: 50 78        BVC  $8C25
8BAD: A0 C8        LDY  #$C8
8BAF: F0 18        BEQ  $8BC9
8BB1: 40           RTI  
8BB2: 68           PLA  
8BB3: 90 B8        BCC  $8B6D
8BB5: E0 08        CPX  #$08
8BB7: 30 58        BMI  $8C11
8BB9: 80           ???  
8BBA: A8           TAY  
8BBB: D0 F8        BNE  $8BB5
8BBD: 20 48 70     JSR  $7048
8BC0: 98           TYA  
8BC1: C0 00        CPY  #$00
8BC3: 00           BRK  
8BC4: 00           BRK  
8BC5: 00           BRK  
8BC6: 00           BRK  
8BC7: 00           BRK  
8BC8: 00           BRK  
8BC9: 01 01        ORA  ($01,X)
8BCB: 01 01        ORA  ($01,X)
8BCD: 01 01        ORA  ($01,X)
8BCF: 02           ???  
8BD0: 02           ???  
8BD1: 02           ???  
8BD2: 02           ???  
8BD3: 02           ???  
8BD4: 02           ???  
8BD5: 02           ???  
8BD6: 03           ???  
8BD7: 03           ???  
8BD8: 03           ???  
8BD9: 03           ???  
8BDA: 03           ???  
8BDB: 8C 53 86     STY  $8653
8BDE: 8E 52 86     STX  $8652
8BE1: BD 31 86     LDA  $8631,X
8BE4: 10 25        BPL  $8C0B
8BE6: 20 3F 88     JSR  $883F
8BE9: 20 80 8C     JSR  $8C80
8BEC: A0 00        LDY  #$00
8BEE: A9 2D        LDA  #$2D
8BF0: 20 79 8C     JSR  $8C79
8BF3: AE 52 86     LDX  $8652
8BF6: 4C 0B 8C     JMP  $8C0B
8BF9: 01 0A        ORA  ($0A,X)
8BFB: 64           ???  
8BFC: E8           INX  
8BFD: 10 00        BPL  $8BFF
8BFF: 00           BRK  
8C00: 00           BRK  
8C01: 03           ???  
8C02: 27           ???  
8C03: 8E 52 86     STX  $8652
8C06: A9 01        LDA  #$01
8C08: 8D 53 86     STA  $8653
8C0B: BD 30 86     LDA  $8630,X
8C0E: 8D FE 02     STA  $02FE
8C11: BD 31 86     LDA  $8631,X
8C14: 8D FF 02     STA  $02FF
8C17: A2 04        LDX  #$04
8C19: A9 30        LDA  #$30
8C1B: 9D A7 02     STA  $02A7,X
8C1E: CA           DEX  
8C1F: 10 FA        BPL  $8C1B
8C21: A2 04        LDX  #$04
8C23: 38           SEC  
8C24: AD FF 02     LDA  $02FF
8C27: DD FE 8B     CMP  $8BFE,X
8C2A: 90 24        BCC  $8C50
8C2C: D0 09        BNE  $8C37
8C2E: 38           SEC  
8C2F: AD FE 02     LDA  $02FE
8C32: DD F9 8B     CMP  $8BF9,X
8C35: 90 19        BCC  $8C50
8C37: 38           SEC  
8C38: AD FE 02     LDA  $02FE
8C3B: FD F9 8B     SBC  $8BF9,X
8C3E: 8D FE 02     STA  $02FE
8C41: AD FF 02     LDA  $02FF
8C44: FD FE 8B     SBC  $8BFE,X
8C47: 8D FF 02     STA  $02FF
8C4A: FE A7 02     INC  $02A7,X
8C4D: 4C 23 8C     JMP  $8C23
8C50: CA           DEX  
8C51: 10 D0        BPL  $8C23
8C53: 20 80 8C     JSR  $8C80
8C56: A0 00        LDY  #$00
8C58: AE 53 86     LDX  $8653
8C5B: CA           DEX  
8C5C: 8C 53 86     STY  $8653
8C5F: BD A7 02     LDA  $02A7,X
8C62: 20 79 8C     JSR  $8C79
8C65: 10 F8        BPL  $8C5F
8C67: AE 53 86     LDX  $8653
8C6A: F0 07        BEQ  $8C73
8C6C: A9 20        LDA  #$20
8C6E: 20 79 8C     JSR  $8C79
8C71: D0 F9        BNE  $8C6C
8C73: AE 52 86     LDX  $8652
8C76: CA           DEX  
8C77: CA           DEX  
8C78: 60           RTS  
8C79: 91 D1        STA  ($D1),Y
8C7B: C8           INY  
8C7C: E6 D3        INC  $D3
8C7E: CA           DEX  
8C7F: 60           RTS  
8C80: A4 D6        LDY  $D6
8C82: 18           CLC  
8C83: B9 A9 8B     LDA  $8BA9,Y
8C86: 65 D3        ADC  $D3
8C88: 85 D1        STA  $D1
8C8A: B9 C2 8B     LDA  $8BC2,Y
8C8D: 6D 88 02     ADC  $0288
8C90: 85 D2        STA  $D2
8C92: 60           RTS  
8C93: 8E 52 86     STX  $8652
8C96: 8C 53 86     STY  $8653
8C99: 20 80 8C     JSR  $8C80
8C9C: BD 30 86     LDA  $8630,X
8C9F: 0A           ASL  
8CA0: A8           TAY  
8CA1: B9 28 81     LDA  $8128,Y
8CA4: 85 61        STA  $61
8CA6: B9 29 81     LDA  $8129,Y
8CA9: 85 62        STA  $62
8CAB: A0 00        LDY  #$00
8CAD: B1 61        LDA  ($61),Y
8CAF: F0 B6        BEQ  $8C67
8CB1: C9 40        CMP  #$40
8CB3: 90 02        BCC  $8CB7
8CB5: 29 BF        AND  #$BF
8CB7: 91 D1        STA  ($D1),Y
8CB9: E6 D3        INC  $D3
8CBB: C8           INY  
8CBC: D0 EF        BNE  $8CAD
8CBE: 84 D3        STY  $D3
8CC0: 20 7B 86     JSR  $867B
8CC3: A0 00        LDY  #$00
8CC5: B1 9E        LDA  ($9E),Y
8CC7: 85 D6        STA  $D6
8CC9: 60           RTS  
8CCA: FE 01 FD     INC  $FD01,X
8CCD: 02           ???  
8CCE: FB           ???  
8CCF: 04           ???  
8CD0: F7           ???  
8CD1: 08           PHP  
8CD2: EF           ???  
8CD3: 10 DF        BPL  $8CB4
8CD5: 20 BF 40     JSR  $40BF
8CD8: 7F           ???  
8CD9: 80           ???  
8CDA: FE 01 FD     INC  $FD01,X
8CDD: 02           ???  
8CDE: FB           ???  
8CDF: 04           ???  
8CE0: F7           ???  
8CE1: 08           PHP  
8CE2: EF           ???  
8CE3: 10 DF        BPL  $8CC4
8CE5: 20 BF 40     JSR  $40BF
8CE8: 7F           ???  
8CE9: 80           ???  
8CEA: 00           BRK  
8CEB: 00           BRK  
8CEC: 00           BRK  
8CED: 00           BRK  
8CEE: 00           BRK  
8CEF: 00           BRK  
8CF0: 00           BRK  
8CF1: 00           BRK  
8CF2: 00           BRK  
8CF3: 00           BRK  
8CF4: 00           BRK  
8CF5: 00           BRK  
8CF6: 00           BRK  
8CF7: 00           BRK  
8CF8: 00           BRK  
8CF9: 00           BRK  
8CFA: 01 00        ORA  ($00,X)
8CFC: 01 00        ORA  ($00,X)
8CFE: 01 00        ORA  ($00,X)
8D00: 01 00        ORA  ($00,X)
8D02: 01 00        ORA  ($00,X)
8D04: 01 00        ORA  ($00,X)
8D06: 01 00        ORA  ($00,X)
8D08: 01 00        ORA  ($00,X)
8D0A: 20 42 8D     JSR  $8D42
8D0D: BD 30 86     LDA  $8630,X
8D10: 99 00 D0     STA  $D000,Y
8D13: B9 CB 8C     LDA  $8CCB,Y
8D16: 48           PHA  
8D17: B9 CA 8C     LDA  $8CCA,Y
8D1A: 2D 10 D0     AND  $D010
8D1D: 8D 2D 86     STA  $862D
8D20: BD 31 86     LDA  $8631,X
8D23: 6A           ROR  
8D24: 68           PLA  
8D25: 90 06        BCC  $8D2D
8D27: 0D 2D 86     ORA  $862D
8D2A: 8D 2D 86     STA  $862D
8D2D: AD 2D 86     LDA  $862D
8D30: 8D 10 D0     STA  $D010
8D33: CA           DEX  
8D34: CA           DEX  
8D35: 60           RTS  
8D36: 20 42 8D     JSR  $8D42
8D39: BD 30 86     LDA  $8630,X
8D3C: 99 01 D0     STA  $D001,Y
8D3F: CA           DEX  
8D40: CA           DEX  
8D41: 60           RTS  
8D42: 98           TYA  
8D43: 30 05        BMI  $8D4A
8D45: 0A           ASL  
8D46: A8           TAY  
8D47: B9 60 86     LDA  $8660,Y
8D4A: 0A           ASL  
8D4B: A8           TAY  
8D4C: 60           RTS  
8D4D: 20 1D 8B     JSR  $8B1D
8D50: 8E 52 86     STX  $8652
8D53: A2 7E        LDX  #$7E
8D55: A0 0F        LDY  #$0F
8D57: B1 61        LDA  ($61),Y
8D59: 9D 60 86     STA  $8660,X
8D5C: A9 00        LDA  #$00
8D5E: 9D 61 86     STA  $8661,X
8D61: CA           DEX  
8D62: CA           DEX  
8D63: 88           DEY  
8D64: 10 F1        BPL  $8D57
8D66: AE 52 86     LDX  $8652
8D69: 60           RTS  
8D6A: 20 1D 8B     JSR  $8B1D
8D6D: 8E 52 86     STX  $8652
8D70: A2 7E        LDX  #$7E
8D72: A0 0F        LDY  #$0F
8D74: BD 60 86     LDA  $8660,X
8D77: 91 61        STA  ($61),Y
8D79: CA           DEX  
8D7A: CA           DEX  
8D7B: 88           DEY  
8D7C: 10 F6        BPL  $8D74
8D7E: AE 52 86     LDX  $8652
8D81: 60           RTS  
8D82: 20 1D 8B     JSR  $8B1D
8D85: AC 60 86     LDY  $8660
8D88: 4C FC 88     JMP  $88FC
8D8B: FF           ???  
8D8C: FD 00 64     SBC  $6400,X
8D8F: 17           ???  
8D90: 00           BRK  
8D91: 18           CLC  
8D92: 00           BRK  
8D93: 17           ???  
8D94: 00           BRK  
8D95: 18           CLC  
8D96: 00           BRK  
8D97: C0 00        CPY  #$00
8D99: F0 12        BEQ  $8DAD
8D9B: AD C6 86     LDA  $86C6
8D9E: 99 8F 8D     STA  $8D8F,Y
8DA1: 99 91 8D     STA  $8D91,Y
8DA4: AD C8 86     LDA  $86C8
8DA7: 99 93 8D     STA  $8D93,Y
8DAA: 99 95 8D     STA  $8D95,Y
8DAD: AD C0 86     LDA  $86C0
8DB0: 38           SEC  
8DB1: F9 8F 8D     SBC  $8D8F,Y
8DB4: B0 02        BCS  $8DB8
8DB6: A9 00        LDA  #$00
8DB8: 8D 35 8E     STA  $8E35
8DBB: 18           CLC  
8DBC: AD C0 86     LDA  $86C0
8DBF: 79 91 8D     ADC  $8D91,Y
8DC2: 90 02        BCC  $8DC6
8DC4: A9 FF        LDA  #$FF
8DC6: 8D 39 8E     STA  $8E39
8DC9: AD C2 86     LDA  $86C2
8DCC: 38           SEC  
8DCD: F9 93 8D     SBC  $8D93,Y
8DD0: B0 02        BCS  $8DD4
8DD2: A9 00        LDA  #$00
8DD4: 8D 1D 8E     STA  $8E1D
8DD7: AD C2 86     LDA  $86C2
8DDA: 18           CLC  
8DDB: 79 95 8D     ADC  $8D95,Y
8DDE: 90 02        BCC  $8DE2
8DE0: A9 FF        LDA  #$FF
8DE2: 8D 21 8E     STA  $8E21
8DE5: C0 00        CPY  #$00
8DE7: D0 08        BNE  $8DF1
8DE9: AD C4 86     LDA  $86C4
8DEC: 38           SEC  
8DED: E9 0F        SBC  #$0F
8DEF: B0 02        BCS  $8DF3
8DF1: A9 00        LDA  #$00
8DF3: 8D 29 8E     STA  $8E29
8DF6: AD C4 86     LDA  $86C4
8DF9: 18           CLC  
8DFA: 69 10        ADC  #$10
8DFC: 8D 2D 8E     STA  $8E2D
8DFF: 20 DC 8E     JSR  $8EDC
8E02: 60           RTS  
8E03: BD 30 86     LDA  $8630,X
8E06: 85 61        STA  $61
8E08: BD 31 86     LDA  $8631,X
8E0B: 85 62        STA  $62
8E0D: 8E 5B 8E     STX  $8E5B
8E10: A2 00        LDX  #$00
8E12: A0 0A        LDY  #$0A
8E14: B1 61        LDA  ($61),Y
8E16: D0 41        BNE  $8E59
8E18: A0 01        LDY  #$01
8E1A: B1 61        LDA  ($61),Y
8E1C: C9 00        CMP  #$00
8E1E: 90 39        BCC  $8E59
8E20: C9 00        CMP  #$00
8E22: B0 35        BCS  $8E59
8E24: A0 02        LDY  #$02
8E26: B1 61        LDA  ($61),Y
8E28: C9 00        CMP  #$00
8E2A: 90 2D        BCC  $8E59
8E2C: C9 00        CMP  #$00
8E2E: B0 29        BCS  $8E59
8E30: A0 00        LDY  #$00
8E32: B1 61        LDA  ($61),Y
8E34: C9 00        CMP  #$00
8E36: 90 21        BCC  $8E59
8E38: C9 00        CMP  #$00
8E3A: B0 1D        BCS  $8E59
8E3C: A0 00        LDY  #$00
8E3E: B1 61        LDA  ($61),Y
8E40: CD C0 86     CMP  $86C0
8E43: D0 13        BNE  $8E58
8E45: A0 01        LDY  #$01
8E47: B1 61        LDA  ($61),Y
8E49: CD C2 86     CMP  $86C2
8E4C: D0 0A        BNE  $8E58
8E4E: A0 02        LDY  #$02
8E50: B1 61        LDA  ($61),Y
8E52: CD C4 86     CMP  $86C4
8E55: D0 01        BNE  $8E58
8E57: E8           INX  
8E58: E8           INX  
8E59: 8A           TXA  
8E5A: A2 00        LDX  #$00
8E5C: 9D 30 86     STA  $8630,X
8E5F: A9 00        LDA  #$00
8E61: 9D 31 86     STA  $8631,X
8E64: 60           RTS  
8E65: 96 0B        STX  $0B,Y
8E67: 20 70 00     JSR  $0070
8E6A: 51 F0        EOR  ($F0),Y
8E6C: 95 0C        STA  $0C,X
8E6E: B0 71        BCS  $8EE1
8E70: 00           BRK  
8E71: 51 02        EOR  ($02),Y
8E73: 96 0C        STX  $0C,Y
8E75: B1 71        LDA  ($71),Y
8E77: 00           BRK  
8E78: 80           ???  
8E79: EE 01 7D     INC  $7D01
8E7C: 7D 40 00     ADC  $0040,X
8E7F: 52           ???  
8E80: 00           BRK  
8E81: EE 01 45     INC  $4501
8E84: 17           ???  
8E85: 52           ???  
8E86: 0A           ASL  
8E87: C0 46        CPY  #$46
8E89: 00           BRK  
8E8A: 02           ???  
8E8B: AF           ???  
8E8C: 67           ???  
8E8D: 00           BRK  
8E8E: 46 00        LSR  $00
8E90: 03           ???  
8E91: A9 67        LDA  #$67
8E93: 00           BRK  
8E94: 52           ???  
8E95: 04           ???  
8E96: 51 01        EOR  ($01),Y
8E98: D4           ???  
8E99: 30 52        BMI  $8EED
8E9B: 00           BRK  
8E9C: 51 04        EOR  ($04),Y
8E9E: D4           ???  
8E9F: 30 52        BMI  $8EF3
8EA1: 00           BRK  
8EA2: 51 05        EOR  ($05),Y
8EA4: D4           ???  
8EA5: BD 30 86     LDA  $8630,X
8EA8: C9 80        CMP  #$80
8EAA: D0 1C        BNE  $8EC8
8EAC: A9 FE        LDA  #$FE
8EAE: 8E 52 86     STX  $8652
8EB1: 20 80 C0     JSR  $C080
8EB4: AE 52 86     LDX  $8652
8EB7: A9 00        LDA  #$00
8EB9: 8D DD 8E     STA  $8EDD
8EBC: 8D C9 8E     STA  $8EC9
8EBF: 8D E8 8E     STA  $8EE8
8EC2: 8D 0B D4     STA  $D40B
8EC5: CA           DEX  
8EC6: CA           DEX  
8EC7: 60           RTS  
8EC8: A0 00        LDY  #$00
8ECA: BD 30 86     LDA  $8630,X
8ECD: 99 65 8E     STA  $8E65,Y
8ED0: EE DD 8E     INC  $8EDD
8ED3: C8           INY  
8ED4: 98           TYA  
8ED5: 29 3F        AND  #$3F
8ED7: 8D C9 8E     STA  $8EC9
8EDA: CA           DEX  
8EDB: CA           DEX  
8EDC: A9 00        LDA  #$00
8EDE: F0 69        BEQ  $8F49
8EE0: AD 0F DD     LDA  $DD0F
8EE3: 29 01        AND  #$01
8EE5: D0 62        BNE  $8F49
8EE7: A0 00        LDY  #$00
8EE9: B9 65 8E     LDA  $8E65,Y
8EEC: 10 46        BPL  $8F34
8EEE: C9 FF        CMP  #$FF
8EF0: F0 29        BEQ  $8F1B
8EF2: C9 FE        CMP  #$FE
8EF4: D0 08        BNE  $8EFE
8EF6: A9 00        LDA  #$00
8EF8: 8D 0B D4     STA  $D40B
8EFB: 4C 3C 8F     JMP  $8F3C
8EFE: 29 7F        AND  #$7F
8F00: A8           TAY  
8F01: 88           DEY  
8F02: B9 8D 8D     LDA  $8D8D,Y
8F05: 8D 6F C5     STA  $C56F
8F08: B9 8B 8D     LDA  $8D8B,Y
8F0B: 8D 71 C5     STA  $C571
8F0E: A9 80        LDA  #$80
8F10: 8D 0D D4     STA  $D40D
8F13: A9 07        LDA  #$07
8F15: 8D 08 D4     STA  $D408
8F18: 4C 3C 8F     JMP  $8F3C
8F1B: A9 1C        LDA  #$1C
8F1D: 8D 08 D4     STA  $D408
8F20: A9 00        LDA  #$00
8F22: 8D 0B D4     STA  $D40B
8F25: 8D 0C D4     STA  $D40C
8F28: A9 F0        LDA  #$F0
8F2A: 8D 0D D4     STA  $D40D
8F2D: A9 81        LDA  #$81
8F2F: 8D 0B D4     STA  $D40B
8F32: A9 2C        LDA  #$2C
8F34: 8E 3B 8F     STX  $8F3B
8F37: 20 80 C0     JSR  $C080
8F3A: A2 00        LDX  #$00
8F3C: CE DD 8E     DEC  $8EDD
8F3F: AC E8 8E     LDY  $8EE8
8F42: C8           INY  
8F43: 98           TYA  
8F44: 29 3F        AND  #$3F
8F46: 8D E8 8E     STA  $8EE8
8F49: 60           RTS  
8F4A: BD 30 86     LDA  $8630,X
8F4D: 85 69        STA  $69
8F4F: BD 31 86     LDA  $8631,X
8F52: 85 6A        STA  $6A
8F54: A0 00        LDY  #$00
8F56: B1 69        LDA  ($69),Y
8F58: 8D A8 02     STA  $02A8
8F5B: C8           INY  
8F5C: B1 69        LDA  ($69),Y
8F5E: 8D A7 02     STA  $02A7
8F61: 18           CLC  
8F62: A5 69        LDA  $69
8F64: 69 02        ADC  #$02
8F66: 85 69        STA  $69
8F68: 90 02        BCC  $8F6C
8F6A: E6 6A        INC  $6A
8F6C: BD 2E 86     LDA  $862E,X
8F6F: 8D B7 02     STA  $02B7
8F72: A9 00        LDA  #$00
8F74: 8D B8 02     STA  $02B8
8F77: BD 2F 86     LDA  $862F,X
8F7A: 0A           ASL  
8F7B: 8D B5 02     STA  $02B5
8F7E: A9 00        LDA  #$00
8F80: 2A           ROL  
8F81: 8D B6 02     STA  $02B6
8F84: 20 AD 91     JSR  $91AD
8F87: AC A8 02     LDY  $02A8
8F8A: A9 00        LDA  #$00
8F8C: 99 A9 02     STA  $02A9,Y
8F8F: 99 AF 02     STA  $02AF,Y
8F92: 88           DEY  
8F93: B1 69        LDA  ($69),Y
8F95: 99 A9 02     STA  $02A9,Y
8F98: 88           DEY  
8F99: 10 F8        BPL  $8F93
8F9B: 18           CLC  
8F9C: AD A8 02     LDA  $02A8
8F9F: 65 69        ADC  $69
8FA1: 85 69        STA  $69
8FA3: 90 02        BCC  $8FA7
8FA5: E6 6A        INC  $6A
8FA7: AC A8 02     LDY  $02A8
8FAA: 88           DEY  
8FAB: B1 69        LDA  ($69),Y
8FAD: 99 AF 02     STA  $02AF,Y
8FB0: 88           DEY  
8FB1: 10 F8        BPL  $8FAB
8FB3: AD B5 02     LDA  $02B5
8FB6: 29 06        AND  #$06
8FB8: F0 1C        BEQ  $8FD6
8FBA: A8           TAY  
8FBB: 4E A9 02     LSR  $02A9
8FBE: 6E AA 02     ROR  $02AA
8FC1: 6E AB 02     ROR  $02AB
8FC4: 6E AC 02     ROR  $02AC
8FC7: 4E AF 02     LSR  $02AF
8FCA: 6E B0 02     ROR  $02B0
8FCD: 6E B1 02     ROR  $02B1
8FD0: 6E B2 02     ROR  $02B2
8FD3: 88           DEY  
8FD4: D0 E5        BNE  $8FBB
8FD6: A0 FF        LDY  #$FF
8FD8: C8           INY  
8FD9: B9 A9 02     LDA  $02A9,Y
8FDC: 51 6B        EOR  ($6B),Y
8FDE: 39 AF 02     AND  $02AF,Y
8FE1: 51 6B        EOR  ($6B),Y
8FE3: 91 6B        STA  ($6B),Y
8FE5: 18           CLC  
8FE6: A5 6B        LDA  $6B
8FE8: 69 07        ADC  #$07
8FEA: 85 6B        STA  $6B
8FEC: 90 02        BCC  $8FF0
8FEE: E6 6C        INC  $6C
8FF0: CC A8 02     CPY  $02A8
8FF3: D0 E3        BNE  $8FD8
8FF5: 18           CLC  
8FF6: AD A8 02     LDA  $02A8
8FF9: 65 69        ADC  $69
8FFB: 85 69        STA  $69
8FFD: 90 02        BCC  $9001
8FFF: E6 6A        INC  $6A
9001: EE B7 02     INC  $02B7
9004: CE A7 02     DEC  $02A7
9007: F0 03        BEQ  $900C
9009: 4C 84 8F     JMP  $8F84
900C: CA           DEX  
900D: CA           DEX  
900E: CA           DEX  
900F: CA           DEX  
9010: 60           RTS  
9011: 14           ???  
9012: 3C           ???  
9013: 28           PLP  
9014: 3C           ???  
9015: 00           BRK  
9016: 00           BRK  
9017: 14           ???  
9018: 3C           ???  
9019: 28           PLP  
901A: 3C           ???  
901B: 00           BRK  
901C: 00           BRK  
901D: 14           ???  
901E: 3C           ???  
901F: 28           PLP  
9020: 3C           ???  
9021: 00           BRK  
9022: 00           BRK  
9023: 14           ???  
9024: 3C           ???  
9025: 28           PLP  
9026: 3C           ???  
9027: 00           BRK  
9028: 00           BRK  
9029: 14           ???  
902A: 3C           ???  
902B: 28           PLP  
902C: 3C           ???  
902D: 20 DC 8E     JSR  $8EDC
9030: A9 00        LDA  #$00
9032: 85 61        STA  $61
9034: A9 94        LDA  #$94
9036: 85 62        STA  $62
9038: 8E AB 91     STX  $91AB
903B: AC 70 86     LDY  $8670
903E: 8C 55 90     STY  $9055
9041: 8C D7 90     STY  $90D7
9044: 20 12 81     JSR  $8112
9047: AD 8A 86     LDA  $868A
904A: F0 03        BEQ  $904F
904C: 4C 78 91     JMP  $9178
904F: A2 00        LDX  #$00
9051: 8E B8 02     STX  $02B8
9054: E0 00        CPX  #$00
9056: D0 17        BNE  $906F
9058: A9 20        LDA  #$20
905A: 85 6E        STA  $6E
905C: AD 7E 86     LDA  $867E
905F: D0 08        BNE  $9069
9061: AD 74 86     LDA  $8674
9064: 18           CLC  
9065: 69 18        ADC  #$18
9067: 85 6E        STA  $6E
9069: AD 72 86     LDA  $8672
906C: 4C 88 90     JMP  $9088
906F: A0 0A        LDY  #$0A
9071: B1 61        LDA  ($61),Y
9073: F0 03        BEQ  $9078
9075: 4C 65 91     JMP  $9165
9078: A0 0B        LDY  #$0B
907A: B1 61        LDA  ($61),Y
907C: 0A           ASL  
907D: 0A           ASL  
907E: 0A           ASL  
907F: A0 03        LDY  #$03
9081: 71 61        ADC  ($61),Y
9083: 85 6E        STA  $6E
9085: 88           DEY  
9086: B1 61        LDA  ($61),Y
9088: 4A           LSR  
9089: 4A           LSR  
908A: 4A           LSR  
908B: 85 6D        STA  $6D
908D: 4A           LSR  
908E: 65 6D        ADC  $6D
9090: 85 6D        STA  $6D
9092: A0 01        LDY  #$01
9094: B1 61        LDA  ($61),Y
9096: 38           SEC  
9097: E5 6D        SBC  $6D
9099: E9 05        SBC  #$05
909B: 8D B7 02     STA  $02B7
909E: 48           PHA  
909F: 88           DEY  
90A0: B1 61        LDA  ($61),Y
90A2: 48           PHA  
90A3: E9 06        SBC  #$06
90A5: C9 A0        CMP  #$A0
90A7: 90 0D        BCC  $90B6
90A9: 48           PHA  
90AA: AD B7 02     LDA  $02B7
90AD: E9 08        SBC  #$08
90AF: 8D B7 02     STA  $02B7
90B2: 68           PLA  
90B3: 18           CLC  
90B4: 69 A0        ADC  #$A0
90B6: 0A           ASL  
90B7: 8D B5 02     STA  $02B5
90BA: A9 00        LDA  #$00
90BC: 2A           ROL  
90BD: 8D B6 02     STA  $02B6
90C0: A4 6E        LDY  $6E
90C2: B9 BC 02     LDA  $02BC,Y
90C5: 85 69        STA  $69
90C7: B9 DD 02     LDA  $02DD,Y
90CA: 85 6A        STA  $6A
90CC: A9 03        LDA  #$03
90CE: 8D A8 02     STA  $02A8
90D1: A9 07        LDA  #$07
90D3: 8D A7 02     STA  $02A7
90D6: E0 00        CPX  #$00
90D8: F0 0A        BEQ  $90E4
90DA: E8           INX  
90DB: E8           INX  
90DC: E8           INX  
90DD: E8           INX  
90DE: 20 84 8F     JSR  $8F84
90E1: 4C FD 90     JMP  $90FD
90E4: AD B7 02     LDA  $02B7
90E7: 18           CLC  
90E8: 69 07        ADC  #$07
90EA: 8D B7 02     STA  $02B7
90ED: A0 00        LDY  #$00
90EF: B1 61        LDA  ($61),Y
90F1: 8D 62 86     STA  $8662
90F4: C8           INY  
90F5: B1 61        LDA  ($61),Y
90F7: 18           CLC  
90F8: E5 6D        SBC  $6D
90FA: 8D 64 86     STA  $8664
90FD: A9 01        LDA  #$01
90FF: 8D A8 02     STA  $02A8
9102: C6 6D        DEC  $6D
9104: 30 2B        BMI  $9131
9106: F0 29        BEQ  $9131
9108: A5 6D        LDA  $6D
910A: 8D A7 02     STA  $02A7
910D: 06 6D        ASL  $6D
910F: 38           SEC  
9110: A9 2D        LDA  #$2D
9112: E5 6D        SBC  $6D
9114: 85 69        STA  $69
9116: A9 90        LDA  #$90
9118: E9 00        SBC  #$00
911A: 85 6A        STA  $6A
911C: 18           CLC  
911D: AD B5 02     LDA  $02B5
9120: 69 08        ADC  #$08
9122: 8D B5 02     STA  $02B5
9125: 90 03        BCC  $912A
9127: EE B6 02     INC  $02B6
912A: E8           INX  
912B: E8           INX  
912C: E8           INX  
912D: E8           INX  
912E: 20 84 8F     JSR  $8F84
9131: 68           PLA  
9132: 18           CLC  
9133: 69 02        ADC  #$02
9135: 0A           ASL  
9136: 8D B5 02     STA  $02B5
9139: A9 00        LDA  #$00
913B: 2A           ROL  
913C: 8D B6 02     STA  $02B6
913F: 68           PLA  
9140: 69 08        ADC  #$08
9142: 8D B7 02     STA  $02B7
9145: 8A           TXA  
9146: 0A           ASL  
9147: 8D 4E 91     STA  $914E
914A: 0A           ASL  
914B: 0A           ASL  
914C: 18           CLC  
914D: 69 00        ADC  #$00
914F: 69 FC        ADC  #$FC
9151: 85 69        STA  $69
9153: A9 00        LDA  #$00
9155: 69 5E        ADC  #$5E
9157: 85 6A        STA  $6A
9159: A9 05        LDA  #$05
915B: 8D A7 02     STA  $02A7
915E: E8           INX  
915F: E8           INX  
9160: E8           INX  
9161: E8           INX  
9162: 20 84 8F     JSR  $8F84
9165: A9 10        LDA  #$10
9167: 18           CLC  
9168: 65 61        ADC  $61
916A: 85 61        STA  $61
916C: 90 02        BCC  $9170
916E: E6 62        INC  $62
9170: E8           INX  
9171: E0 1A        CPX  #$1A
9173: F0 03        BEQ  $9178
9175: 4C 54 90     JMP  $9054
9178: AD 02 DD     LDA  $DD02
917B: 09 03        ORA  #$03
917D: 8D 02 DD     STA  $DD02
9180: AD 00 DD     LDA  $DD00
9183: 49 02        EOR  #$02
9185: 8D 00 DD     STA  $DD00
9188: AE 70 86     LDX  $8670
918B: E8           INX  
918C: F0 06        BEQ  $9194
918E: 20 06 81     JSR  $8106
9191: 4C 9C 91     JMP  $919C
9194: A0 FD        LDY  #$FD
9196: 8C F8 CF     STY  $CFF8
9199: 8C F8 4F     STY  $4FF8
919C: A5 02        LDA  $02
919E: 49 80        EOR  #$80
91A0: 85 02        STA  $02
91A2: AD 11 D0     LDA  $D011
91A5: 09 10        ORA  #$10
91A7: 8D 11 D0     STA  $D011
91AA: A2 00        LDX  #$00
91AC: 60           RTS  
91AD: A9 00        LDA  #$00
91AF: 85 6C        STA  $6C
91B1: AD B7 02     LDA  $02B7
91B4: 48           PHA  
91B5: 29 F8        AND  #$F8
91B7: 0A           ASL  
91B8: 26 6C        ROL  $6C
91BA: 0A           ASL  
91BB: 26 6C        ROL  $6C
91BD: 0A           ASL  
91BE: 26 6C        ROL  $6C
91C0: 48           PHA  
91C1: 8D B9 02     STA  $02B9
91C4: A5 6C        LDA  $6C
91C6: 8D BA 02     STA  $02BA
91C9: 68           PLA  
91CA: 0A           ASL  
91CB: 26 6C        ROL  $6C
91CD: 0A           ASL  
91CE: 26 6C        ROL  $6C
91D0: 6D B9 02     ADC  $02B9
91D3: 85 6B        STA  $6B
91D5: A5 6C        LDA  $6C
91D7: 6D BA 02     ADC  $02BA
91DA: 85 6C        STA  $6C
91DC: AD B5 02     LDA  $02B5
91DF: 29 F8        AND  #$F8
91E1: 65 6B        ADC  $6B
91E3: 85 6B        STA  $6B
91E5: AD B6 02     LDA  $02B6
91E8: 65 6C        ADC  $6C
91EA: 85 6C        STA  $6C
91EC: 68           PLA  
91ED: 29 07        AND  #$07
91EF: 65 6B        ADC  $6B
91F1: 85 6B        STA  $6B
91F3: A5 6C        LDA  $6C
91F5: 65 02        ADC  $02
91F7: 85 6C        STA  $6C
91F9: 60           RTS  
91FA: FF           ???  
91FB: FF           ???  
91FC: FF           ???  
91FD: FF           ???  
91FE: FF           ???  
91FF: FF           ???  
9200: 00           BRK  
9201: 00           BRK  
9202: 00           BRK  
9203: 00           BRK  
9204: 00           BRK  
9205: 00           BRK  
9206: 00           BRK  
9207: 00           BRK  
9208: 00           BRK  
9209: 00           BRK  
920A: 00           BRK  
920B: 00           BRK  
920C: 00           BRK  
920D: 00           BRK  
920E: 00           BRK  
920F: 00           BRK  
9210: 00           BRK  
9211: 00           BRK  
9212: 00           BRK  
9213: 00           BRK  
9214: 00           BRK  
9215: 00           BRK  
9216: 00           BRK  
9217: 00           BRK  
9218: 00           BRK  
9219: 00           BRK  
921A: 00           BRK  
921B: 00           BRK  
921C: 00           BRK  
921D: 00           BRK  
921E: 00           BRK  
921F: 00           BRK  
9220: 00           BRK  
9221: 00           BRK  
9222: 00           BRK  
9223: 00           BRK  
9224: 00           BRK  
9225: 00           BRK  
9226: 00           BRK  
9227: 00           BRK  
9228: 00           BRK  
9229: 00           BRK  
922A: 00           BRK  
922B: 00           BRK  
922C: 00           BRK  
922D: 00           BRK  
922E: 00           BRK  
922F: 00           BRK  
9230: 00           BRK  
9231: 00           BRK  
9232: 00           BRK  
9233: 00           BRK  
9234: 00           BRK  
9235: 00           BRK  
9236: 00           BRK  
9237: 00           BRK  
9238: 00           BRK  
9239: 00           BRK  
923A: 00           BRK  
923B: 00           BRK  
923C: 00           BRK  
923D: 00           BRK  
923E: 00           BRK  
923F: 00           BRK  
9240: 00           BRK  
9241: 00           BRK  
9242: 00           BRK  
9243: 00           BRK  
9244: 00           BRK  
9245: 00           BRK  
9246: 00           BRK  
9247: 00           BRK  
9248: 00           BRK  
9249: 00           BRK  
924A: 00           BRK  
924B: 00           BRK  
924C: 00           BRK  
924D: 00           BRK  
924E: 00           BRK  
924F: 00           BRK  
9250: 00           BRK  
9251: 00           BRK  
9252: 00           BRK  
9253: 00           BRK  
9254: 00           BRK  
9255: 00           BRK  
9256: 00           BRK  
9257: 00           BRK  
9258: 00           BRK  
9259: 00           BRK  
925A: 00           BRK  
925B: 00           BRK  
925C: 00           BRK  
925D: 00           BRK  
925E: 00           BRK  
925F: 00           BRK  
9260: 00           BRK  
9261: 00           BRK  
9262: 00           BRK  
9263: 00           BRK  
9264: 00           BRK  
9265: 00           BRK  
9266: 00           BRK  
9267: 00           BRK  
9268: 00           BRK  
9269: 00           BRK  
926A: 00           BRK  
926B: 00           BRK  
926C: 00           BRK  
926D: 00           BRK  
926E: 00           BRK  
926F: 00           BRK  
9270: 00           BRK  
9271: 00           BRK  
9272: 00           BRK  
9273: 00           BRK  
9274: 00           BRK  
9275: 00           BRK  
9276: 00           BRK  
9277: 00           BRK  
9278: 00           BRK  
9279: 00           BRK  
927A: 00           BRK  
927B: 00           BRK  
927C: 00           BRK  
927D: 00           BRK  
927E: 00           BRK  
927F: 00           BRK  
9280: FF           ???  
9281: FF           ???  
9282: FF           ???  
9283: FF           ???  
9284: FF           ???  
9285: FF           ???  
9286: FF           ???  
9287: FF           ???  
9288: FF           ???  
9289: FF           ???  
928A: FF           ???  
928B: FF           ???  
928C: FF           ???  
928D: FF           ???  
928E: FF           ???  
928F: FF           ???  
9290: FF           ???  
9291: FF           ???  
9292: FF           ???  
9293: FF           ???  
9294: FF           ???  
9295: FF           ???  
9296: FF           ???  
9297: FF           ???  
9298: FF           ???  
9299: FF           ???  
929A: FF           ???  
929B: FF           ???  
929C: FF           ???  
929D: FF           ???  
929E: FF           ???  
929F: FF           ???  
92A0: FF           ???  
92A1: FF           ???  
92A2: FF           ???  
92A3: FF           ???  
92A4: FF           ???  
92A5: FF           ???  
92A6: FF           ???  
92A7: FF           ???  
92A8: FF           ???  
92A9: FF           ???  
92AA: FF           ???  
92AB: FF           ???  
92AC: FF           ???  
92AD: FF           ???  
92AE: FF           ???  
92AF: FF           ???  
92B0: FF           ???  
92B1: FF           ???  
92B2: FF           ???  
92B3: FF           ???  
92B4: FF           ???  
92B5: FF           ???  
92B6: FF           ???  
92B7: FF           ???  
92B8: FF           ???  
92B9: FF           ???  
92BA: FF           ???  
92BB: FF           ???  
92BC: FF           ???  
92BD: FF           ???  
92BE: FF           ???  
92BF: FF           ???  
92C0: FF           ???  
92C1: FF           ???  
92C2: FF           ???  
92C3: FF           ???  
92C4: FF           ???  
92C5: FF           ???  
92C6: FF           ???  
92C7: FF           ???  
92C8: FF           ???  
92C9: FF           ???  
92CA: FF           ???  
92CB: FF           ???  
92CC: FF           ???  
92CD: FF           ???  
92CE: FF           ???  
92CF: FF           ???  
92D0: 65 FE        ADC  $FE
92D2: 22           ???  
92D3: 31 22        AND  ($22),Y
92D5: F2           ???  
92D6: E2           ???  
92D7: 91 82        STA  ($82),Y
92D9: 96 72        STX  $72,Y
92DB: FA           ???  
92DC: 32           ???  
92DD: FC           ???  
92DE: 31 7E        AND  ($7E),Y
92E0: 9E           ???  
92E1: CC 2B A2     CPY  $A22B
92E4: 31 45        AND  ($45),Y
92E6: BA           TSX  
92E7: 3A           ???  
92E8: 82           ???  
92E9: 9E           ???  
92EA: F3           ???  
92EB: 91 20        STA  ($20),Y
92ED: B2           ???  
92EE: DE 31 BA     DEC  $BA31,X
92F1: 29 41        AND  #$41
92F3: AA           TAX  
92F4: C3           ???  
92F5: 93           ???  
92F6: D8           CLD  
92F7: 51 75        EOR  ($75),Y
92F9: 9A           TXS  
92FA: AA           TAX  
92FB: F5 91        SBC  $91,X
92FD: F5 10        SBC  $10,X
92FF: FC           ???  
9300: FC           ???  
9301: F8           SED  
9302: D8           CLD  
9303: 5B           ???  
9304: D5 35        CMP  $35,X
9306: F7           ???  
9307: 5D 75 EF     EOR  $EF75,X
930A: AA           TAX  
930B: FC           ???  
930C: 55 75        EOR  $75,X
930E: E8           INX  
930F: AA           TAX  
9310: 75 95        ADC  $95,X
9312: AA           TAX  
9313: FC           ???  
9314: 57           ???  
9315: FD F7 5D     SBC  $5DF7,X
9318: 75 EF        ADC  $EF,X
931A: AA           TAX  
931B: F7           ???  
931C: ED F5 51     SBC  $51F5
931F: FC           ???  
9320: 57           ???  
9321: 75 E8        ADC  $E8,X
9323: AA           TAX  
9324: 75 95        ADC  $95,X
9326: AA           TAX  
9327: FC           ???  
9328: C0 F7        CPY  #$F7
932A: 51 F5        EOR  ($F5),Y
932C: 5F           ???  
932D: 75 D5        ADC  $D5,X
932F: 51 FC        EOR  ($FC),Y
9331: F5 F7        SBC  $F7,X
9333: 51 F5        EOR  ($F5),Y
9335: 53           ???  
9336: 75 D5        ADC  $D5,X
9338: 51 F7        EOR  ($F7),Y
933A: 57           ???  
933B: 75 93        ADC  $93,X
933D: AA           TAX  
933E: F5 55        SBC  $55,X
9340: 75 9A        ADC  $9A,X
9342: AA           TAX  
9343: 1C           ???  
9344: 55 D8        EOR  $D8,X
9346: 11 51        ORA  ($51),Y
9348: 9D 85 A0     STA  $A085,X
934B: 75 99        ADC  $99,X
934D: AA           TAX  
934E: FC           ???  
934F: F2           ???  
9350: F7           ???  
9351: 51 F5        EOR  ($F5),Y
9353: 5E 75 D5     LSR  $D575,X
9356: 51 FC        EOR  ($FC),Y
9358: E6 F7        INC  $F7
935A: 51 F5        EOR  ($F5),Y
935C: 51 75        EOR  ($75),Y
935E: D5 51        CMP  $51,X
9360: F7           ???  
9361: 5A           ???  
9362: 75 93        ADC  $93,X
9364: AA           TAX  
9365: 75 9A        ADC  $9A,X
9367: AA           TAX  
9368: 18           CLC  
9369: 11 51        ORA  ($51),Y
936B: 1C           ???  
936C: 50 D8        BVC  $9346
936E: 5B           ???  
936F: D5 75        CMP  $75,X
9371: 99 AA FC     STA  $FCAA,Y
9374: 5A           ???  
9375: 75 96        ADC  $96,X
9377: AA           TAX  
9378: FC           ???  
9379: 57           ???  
937A: 75 96        ADC  $96,X
937C: AA           TAX  
937D: F7           ???  
937E: 55 35        EOR  $35,X
9380: D0 A8        BNE  $932A
9382: D3           ???  
9383: AB           ???  
9384: F7           ???  
9385: 5A           ???  
9386: 75 9C        ADC  $9C,X
9388: AA           TAX  
9389: E4 A8        CPX  $A8
938B: 75 87        ADC  $87,X
938D: AA           TAX  
938E: DD 45 AD     CMP  $AD45,X
9391: 75 99        ADC  $99,X
9393: AA           TAX  
9394: 35 62        AND  $62,X
9396: 75 62        ADC  $62,X
9398: 64           ???  
9399: 75 65        ADC  $65,X
939B: 75 67        ADC  $67,X
939D: 75 64        ADC  $64,X
939F: 00           BRK  
93A0: 65 75        ADC  $75
93A2: 67           ???  
93A3: 75 05        ADC  $05,X
93A5: 78           SEI  
93A6: 17           ???  
93A7: 62           ???  
93A8: 75 62        ADC  $62,X
93AA: 64           ???  
93AB: 75 65        ADC  $65,X
93AD: 75 67        ADC  $67,X
93AF: 75 10        ADC  $10,X
93B1: 78           SEI  
93B2: 17           ???  
93B3: 54           ???  
93B4: AA           TAX  
93B5: 07           ???  
93B6: 78           SEI  
93B7: 18           CLC  
93B8: 76 64        ROR  $64,X
93BA: 75 75        ADC  $75,X
93BC: 75 75        ADC  $75,X
93BE: 75 75        ADC  $75,X
93C0: 75 75        ADC  $75,X
93C2: 75 75        ADC  $75,X
93C4: 75 75        ADC  $75,X
93C6: ED 75 75     SBC  $7575
93C9: ED 75 75     SBC  $7575
93CC: 75 75        ADC  $75,X
93CE: 75 75        ADC  $75,X
93D0: 75 75        ADC  $75,X
93D2: 75 75        ADC  $75,X
93D4: 75 75        ADC  $75,X
93D6: 75 75        ADC  $75,X
93D8: 75 75        ADC  $75,X
93DA: EE E9 75     INC  $75E9
93DD: 75 75        ADC  $75,X
93DF: 75 75        ADC  $75,X
93E1: 75 75        ADC  $75,X
93E3: 75 75        ADC  $75,X
93E5: 75 75        ADC  $75,X
93E7: 75 75        ADC  $75,X
93E9: 75 75        ADC  $75,X
93EB: 75 75        ADC  $75,X
93ED: 75 ED        ADC  $ED,X
93EF: 75 75        ADC  $75,X
93F1: ED 75 75     SBC  $7575
93F4: 75 75        ADC  $75,X
93F6: 75 75        ADC  $75,X
93F8: 75 95        ADC  $95,X
93FA: 94 8F        STY  $8F,X
93FC: 8E 93 92     STX  $9293
93FF: A5           LDA  $00