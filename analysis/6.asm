0801: 2A           ROL  A
0802: 08           PHP  
0803: 02           JAM  
0804: 00           BRK  
0805: 97 35        SAX  $35,Y
0807: 32           JAM  
0808: 2C 33 35     BIT  $3533
080B: 3A           NOP  
080C: 97 35        SAX  $35,Y
080E: 36 2C        ROL  $2C,X
0810: 33 35        RLA  ($35),Y
0812: 3A           NOP  
0813: 97 34        SAX  $34,Y
0815: 36 2C        ROL  $2C,X
0817: 33 32        RLA  ($32),Y
0819: 3A           NOP  
081A: 97 34        SAX  $34,Y
081C: 38           SEC  
081D: 2C 33 32     BIT  $3233
0820: 3A           NOP  
0821: 97 35        SAX  $35,Y
0823: 30 2C        BMI  $0851
0825: 33 32        RLA  ($32),Y
0827: 3A           NOP  
0828: 9C 00 60     SHY  $6000,X
082B: 08           PHP  
082C: 03 00        SLO  ($00,X)
082E: 86 41        STX  $41
0830: 52           JAM  
0831: 24 28        BIT  $28
0833: 35 29        AND  $29,X
0835: 2C 53 4B     BIT  $4B53
0838: 24 28        BIT  $28
083A: 35 29        AND  $29,X
083C: 2C 54 25     BIT  $2554
083F: 28           PLP  
0840: 35 29        AND  $29,X
0842: 2C 53 31     BIT  $3153
0845: 25 28        AND  $28
0847: 35 29        AND  $29,X
0849: 3A           NOP  
084A: 96 A5        STX  $A5,Y
084C: 4C 42 28     JMP  $2842
084F: 58           CLI  
0850: 29 B2        AND  #$B2
0852: 28           PLP  
0853: 58           CLI  
0854: AB 33        LAX  #$33
0856: 32           JAM  
0857: 37 36        RLA  $36,X
0859: 38           SEC  
085A: 29 AF        AND  #$AF
085C: 32           JAM  
085D: 35 35        AND  $35,X
085F: 00           BRK  
0860: A1 08        LDA  ($08,X)
0862: 04 00        NOP  $00
0864: 53 42        SRE  ($42),Y
0866: B2           JAM  
0867: 33 32        RLA  ($32),Y
0869: 38           SEC  
086A: 30 35        BMI  $08A1
086C: 3A           NOP  
086D: 4D 36 34     EOR  $3436
0870: 4B B2        ALR  #$B2
0872: 33 33        RLA  ($33),Y
0874: 30 30        BMI  $08A6
0876: 36 3A        ROL  $3A,X
0878: 4B 45        ALR  #$45
087A: B2           JAM  
087B: 33 32        RLA  ($32),Y
087D: 39 32 33     AND  $3332,Y
0880: 3A           NOP  
0881: 43 41        SRE  ($41,X)
0883: 4C 4C B2     JMP  $B24C
0886: 33 32        RLA  ($32),Y
0888: 39 38 30     AND  $3038,Y
088B: 3A           NOP  
088C: 53 56        SRE  ($56),Y
088E: 41 52        EOR  ($52,X)
0890: B2           JAM  
0891: 33 34        RLA  ($34),Y
0893: 34 30        NOP  $30,X
0895: 30 3A        BMI  $08D1
0897: 4D 41 49     EOR  $4941
089A: 4E B2 38     LSR  $38B2
089D: 39 36 30     AND  $3036,Y
08A0: 00           BRK  
08A1: E9 08        SBC  #$08
08A3: 05 00        ORA  $00
08A5: 41 30        EOR  ($30,X)
08A7: B2           JAM  
08A8: 33 32        RLA  ($32),Y
08AA: 37 36        RLA  $36,X
08AC: 38           SEC  
08AD: 3A           NOP  
08AE: 41 31        EOR  ($31,X)
08B0: B2           JAM  
08B1: 41 30        EOR  ($30,X)
08B3: AA           TAX  
08B4: 31 3A        AND  ($3A),Y
08B6: 41 32        EOR  ($32,X)
08B8: B2           JAM  
08B9: 41 31        EOR  ($31,X)
08BB: AA           TAX  
08BC: 31 3A        AND  ($3A),Y
08BE: 41 33        EOR  ($33,X)
08C0: B2           JAM  
08C1: 41 32        EOR  ($32,X)
08C3: AA           TAX  
08C4: 31 3A        AND  ($3A),Y
08C6: 41 34        EOR  ($34,X)
08C8: B2           JAM  
08C9: 41 33        EOR  ($33,X)
08CB: AA           TAX  
08CC: 31 3A        AND  ($3A),Y
08CE: 41 35        EOR  ($35,X)
08D0: B2           JAM  
08D1: 41 34        EOR  ($34,X)
08D3: AA           TAX  
08D4: 31 3A        AND  ($3A),Y
08D6: 41 36        EOR  ($36,X)
08D8: B2           JAM  
08D9: 41 35        EOR  ($35,X)
08DB: AA           TAX  
08DC: 31 3A        AND  ($3A),Y
08DE: 4B 50        ALR  #$50
08E0: B2           JAM  
08E1: 32           JAM  
08E2: 35 36        AND  $36,X
08E4: 3A           NOP  
08E5: 89 32        NOP  #$32
08E7: 30 00        BMI  $08E9
08E9: 11 09        ORA  ($09),Y
08EB: 07 00        SLO  $00
08ED: 56 5A        LSR  $5A,X
08EF: B2           JAM  
08F0: 32           JAM  
08F1: AC 56 AA     LDY  $AA56
08F4: 53 56        SRE  ($56),Y
08F6: 3A           NOP  
08F7: 97 56        SAX  $56,Y
08F9: 5A           NOP  
08FA: 2C A5 4C     BIT  $4CA5
08FD: 42           JAM  
08FE: 28           PLP  
08FF: 5A           NOP  
0900: 56 29        LSR  $29,X
0902: 3A           NOP  
0903: 97 56        SAX  $56,Y
0905: 5A           NOP  
0906: AA           TAX  
0907: 31 2C        AND  ($2C),Y
0909: 5A           NOP  
090A: 56 AD        LSR  $AD,X
090C: 4B 50        ALR  #$50
090E: 3A           NOP  
090F: 8E 00 49     STX  $4900
0912: 09 08        ORA  #$08
0914: 00           BRK  
0915: 56 5A        LSR  $5A,X
0917: B2           JAM  
0918: 32           JAM  
0919: AC 56 AA     LDY  $AA56
091C: 53 56        SRE  ($56),Y
091E: 3A           NOP  
091F: 5A           NOP  
0920: 56 B2        LSR  $B2,X
0922: C2 28        NOP  #$28
0924: 56 5A        LSR  $5A,X
0926: 29 AA        AND  #$AA
0928: 4B 50        ALR  #$50
092A: AC C2 28     LDY  $28C2
092D: 56 5A        LSR  $5A,X
092F: AA           TAX  
0930: 31 29        AND  ($29),Y
0932: 3A           NOP  
0933: 8B 5A        ANE  #$5A
0935: 56 B1        LSR  $B1,X
0937: 33 32        RLA  ($32),Y
0939: 37 36        RLA  $36,X
093B: 37 A7        RLA  $A7,X
093D: 5A           NOP  
093E: 56 B2        LSR  $B2,X
0940: 5A           NOP  
0941: 56 AB        LSR  $AB,X
0943: 36 35        ROL  $35,X
0945: 35 33        AND  $33,X
0947: 36 00        ROL  $00,X
0949: 4F 09 09     SRE  $0909
094C: 00           BRK  
094D: 8E 00 6B     STX  $6B00
0950: 09 0A        ORA  #$0A
0952: 00           BRK  
0953: 9F 31 35     SHA  $3531,Y
0956: 2C 38 2C     BIT  $2C38
0959: 31 35        AND  ($35),Y
095B: 3A           NOP  
095C: 98           TYA  
095D: 31 35        AND  ($35),Y
095F: 2C 22 49     BIT  $4922
0962: 30 22        BMI  $0986
0964: 3A           NOP  
0965: A0 31        LDY  #$31
0967: 35 3A        AND  $3A,X
0969: 8E 00 9D     STX  $9D00
096C: 09 14        ORA  #$14
096E: 00           BRK  
096F: 97 33        SAX  $33,Y
0971: 38           SEC  
0972: 35 38        AND  $38,X
0974: 36 2C        ROL  $2C,X
0976: 30 3A        BMI  $09B2
0978: 8D 31 33     STA  $3331
097B: 30 30        BMI  $09AD
097D: 30 3A        BMI  $09B9
097F: 52           JAM  
0980: 4B B2        ALR  #$B2
0982: 31 3A        AND  ($3A),Y
0984: 8C 3A 81     STY  $813A
0987: 49 B2        EOR  #$B2
0989: 31 A4        AND  ($A4),Y
098B: 35 3A        AND  $3A,X
098D: 87 53        SAX  $53
098F: 4B 24        ALR  #$24
0991: 28           PLP  
0992: 49 29        EOR  #$29
0994: 2C 54 25     BIT  $2554
0997: 28           PLP  
0998: 49 29        EOR  #$29
099A: 3A           NOP  
099B: 82 00        NOP  #$00
099D: DC 09 1F     NOP  $1F09,X
09A0: 00           BRK  
09A1: 83 54        SAX  ($54,X)
09A3: 52           JAM  
09A4: 41 49        EOR  ($49,X)
09A6: 4E 45 45     LSR  $4545
09A9: 2C 31 2C     BIT  $2C31
09AC: 47 52        SRE  $52
09AE: 41 56        EOR  ($56,X)
09B0: 45 59        EOR  $59
09B2: 41 52        EOR  ($52,X)
09B4: 44 2C        NOP  $2C
09B6: 34 2C        NOP  $2C,X
09B8: 41 46        EOR  ($46,X)
09BA: 54 45        NOP  $45,X
09BC: 52           JAM  
09BD: 4E 4F 4F     LSR  $4F4F
09C0: 4E 2C 31     LSR  $312C
09C3: 33 2C        RLA  ($2C),Y
09C5: 4D 4F 52     EOR  $524F
09C8: 4E 49 4E     LSR  $4E49
09CB: 47 2C        SRE  $2C
09CD: 38           SEC  
09CE: 2C 50 52     BIT  $5250
09D1: 49 4D        EOR  #$4D
09D3: 45 20        EOR  $20
09D5: 54 49        NOP  $49,X
09D7: 4D 45 2C     EOR  $2C45
09DA: 35 00        AND  $00,X
09DC: F1 09        SBC  ($09),Y
09DE: 21 00        AND  ($00,X)
09E0: 81 49        STA  ($49,X)
09E2: B2           JAM  
09E3: 31 A4        AND  ($A4),Y
09E5: 35 3A        AND  $3A,X
09E7: 87 41        SAX  $41
09E9: 52           JAM  
09EA: 24 28        BIT  $28
09EC: 49 29        EOR  #$29
09EE: 3A           NOP  
09EF: 82 00        NOP  #$00
09F1: 30 0A        BMI  $09FD
09F3: 22           JAM  
09F4: 00           BRK  
09F5: 83 41        SAX  ($41,X)
09F7: 54 4C        NOP  $4C,X
09F9: 41 4E        EOR  ($4E,X)
09FB: 54 41        NOP  $41,X
09FD: 2C 44 41     BIT  $4144
0A00: 4C 4C 41     JMP  $414C
0A03: 53 2D        SRE  ($2D),Y
0A05: 46 54        LSR  $54
0A07: 2E 57 4F     ROL  $4F57
0A0A: 52           JAM  
0A0B: 54 48        NOP  $48,X
0A0D: 2C 44 45     BIT  $4544
0A10: 4E 56 45     LSR  $4556
0A13: 52           JAM  
0A14: 2C 22 57     BIT  $5722
0A17: 41 53        EOR  ($53,X)
0A19: 48           PHA  
0A1A: 49 4E        EOR  #$4E
0A1C: 47 54        SRE  $54
0A1E: 4F 4E 2C     SRE  $2C4E
0A21: 44 2E        NOP  $2E
0A23: 43 2E        SRE  ($2E,X)
0A25: 22           JAM  
0A26: 2C 4E 45     BIT  $454E
0A29: 57 20        SRE  $20,X
0A2B: 59 4F 52     EOR  $524F,Y
0A2E: 4B 00        ALR  #$00
0A30: 56 0A        LSR  $0A,X
0A32: 64 00        NOP  $00
0A34: 8D 31 33     STA  $3331
0A37: 35 30        AND  $30,X
0A39: 30 3A        BMI  $0A75
0A3B: 97 32        SAX  $32,Y
0A3D: 31 34        AND  ($34),Y
0A3F: 2C 37 3A     BIT  $3A37
0A42: 99 3A 41     STA  $413A,Y
0A45: B2           JAM  
0A46: 31 35        AND  ($35),Y
0A48: 30 30        BMI  $0A7A
0A4A: 3A           NOP  
0A4B: 8B 52        ANE  #$52
0A4D: 4B B1        ALR  #$B1
0A4F: 35 A7        AND  $A7,X
0A51: 52           JAM  
0A52: 4B B2        ALR  #$B2
0A54: 35 00        AND  $00,X
0A56: 8C 0A 65     STY  $650A
0A59: 00           BRK  
0A5A: 99 A3 31     STA  $31A3,Y
0A5D: 33 29        RLA  ($29),Y
0A5F: 22           JAM  
0A60: 05 12        ORA  $12
0A62: DC DD CA     NOP  $CADD,X
0A65: DF A6 A7     DCP  $A7A6,X
0A68: D0 D1        BNE  $0A3B
0A6A: DC DD DA     NOP  $DADD,X
0A6D: DB A4 A5     DCP  $A5A4,Y
0A70: 22           JAM  
0A71: 3A           NOP  
0A72: 99 A3 31     STA  $31A3,Y
0A75: 33 29        RLA  ($29),Y
0A77: 22           JAM  
0A78: 12           JAM  
0A79: 28           PLP  
0A7A: 28           PLP  
0A7B: 28           PLP  
0A7C: 28           PLP  
0A7D: 28           PLP  
0A7E: 28           PLP  
0A7F: 28           PLP  
0A80: 28           PLP  
0A81: 28           PLP  
0A82: 28           PLP  
0A83: 28           PLP  
0A84: 28           PLP  
0A85: 28           PLP  
0A86: 28           PLP  
0A87: 90 22        BCC  $0AAB
0A89: 3A           NOP  
0A8A: 99 00 CB     STA  $CB00,Y
0A8D: 0A           ASL  A
0A8E: 66 00        ROR  $00
0A90: 99 A3 31     STA  $31A3,Y
0A93: 30 29        BMI  $0ABE
0A95: 22           JAM  
0A96: 31 2D        AND  ($2D),Y
0A98: 35 20        AND  $20,X
0A9A: 20 53 4B     JSR  $4B53
0A9D: 49 4C        EOR  #$4C
0A9F: 4C 20 4C     JMP  $4C20
0AA2: 45 56        EOR  $56
0AA4: 45 4C        EOR  $4C
0AA6: 20 28 20     JSR  $2028
0AA9: 29 22        AND  #$22
0AAB: 3A           NOP  
0AAC: 99 3A 99     STA  $993A,Y
0AAF: A3 31        LAX  ($31,X)
0AB1: 30 29        BMI  $0ADC
0AB3: 22           JAM  
0AB4: 20 52 20     JSR  $2052
0AB7: 20 20 52     JSR  $5220
0ABA: 45 50        EOR  $50
0ABC: 4C 41 59     JMP  $5941
0ABF: 20 46 52     JSR  $5246
0AC2: 4F 4D 20     SRE  $204D
0AC5: 44 49        NOP  $49
0AC7: 53 4B        SRE  ($4B),Y
0AC9: 22           JAM  
0ACA: 00           BRK  
0ACB: 0A           ASL  A
0ACC: 0B 68        ANC  #$68
0ACE: 00           BRK  
0ACF: 99 3A 99     STA  $993A,Y
0AD2: A3 31        LAX  ($31,X)
0AD4: 30 29        BMI  $0AFF
0AD6: 22           JAM  
0AD7: 20 44 20     JSR  $2044
0ADA: 20 20 44     JSR  $4420
0ADD: 45 4D        EOR  $4D
0ADF: 4F 22 3A     SRE  $3A22
0AE2: 4F 4F 24     SRE  $244F
0AE5: B2           JAM  
0AE6: 22           JAM  
0AE7: 05 42        ORA  $42
0AE9: 52           JAM  
0AEA: 4F 4B 45     SRE  $454B
0AED: 4E 20 42     LSR  $4220
0AF0: 59 20 45     EOR  $4520,Y
0AF3: 41 47        EOR  ($47,X)
0AF5: 4C 45 20     JMP  $2045
0AF8: 53 4F        SRE  ($4F),Y
0AFA: 46 54        LSR  $54
0AFC: 21 22        AND  ($22,X)
0AFE: 3A           NOP  
0AFF: 99 3A 99     STA  $993A,Y
0B02: A3 31        LAX  ($31,X)
0B04: 32           JAM  
0B05: 29 4F        AND  #$4F
0B07: 4F 24 00     SRE  $0024
0B0A: 39 0B 69     AND  $690B,Y
0B0D: 00           BRK  
0B0E: 97 32        SAX  $32,Y
0B10: 31 34        AND  ($34),Y
0B12: 2C 31 32     BIT  $3231
0B15: 3A           NOP  
0B16: 97 32        SAX  $32,Y
0B18: 31 31        AND  ($31),Y
0B1A: 2C 32 38     BIT  $3832
0B1D: 3A           NOP  
0B1E: 99 22 91     STA  $9122,Y
0B21: 22           JAM  
0B22: CA           DEX  
0B23: 28           PLP  
0B24: C4 28        CPY  $28
0B26: 52           JAM  
0B27: 4B 29        ALR  #$29
0B29: 2C 32 29     BIT  $2932
0B2C: 3B 3A 81     RLA  $813A,Y
0B2F: 49 B2        EOR  #$B2
0B31: 30 A4        BMI  $0AD7
0B33: 31 30        AND  ($30),Y
0B35: 30 3A        BMI  $0B71
0B37: 82 00        NOP  #$00
0B39: 72           JAM  
0B3A: 0B 6A        ANC  #$6A
0B3C: 00           BRK  
0B3D: 4F 55 B2     SRE  $B255
0B40: 30 3A        BMI  $0B7C
0B42: 81 4F        STA  ($4F,X)
0B44: 4F B2 31     SRE  $31B2
0B47: A4 32        LDY  $32
0B49: 32           JAM  
0B4A: 3A           NOP  
0B4B: 4F 55 B2     SRE  $B255
0B4E: 4F 55 AA     SRE  $AA55
0B51: C6 28        DEC  $28
0B53: CA           DEX  
0B54: 28           PLP  
0B55: 4F 4F 24     SRE  $244F
0B58: 2C 4F 4F     BIT  $4F4F
0B5B: 2C 31 29     BIT  $2931
0B5E: 29 3A        AND  #$3A
0B60: 82 3A        NOP  #$3A
0B62: 8B 4F        ANE  #$4F
0B64: 55 B3        EOR  $B3,X
0B66: B1 31        LDA  ($31),Y
0B68: 34 30        NOP  $30,X
0B6A: 34 A7        NOP  $A7,X
0B6C: 31 37        AND  ($37),Y
0B6E: 30 30        BMI  $0BA0
0B70: 30 00        BMI  $0B72
0B72: 86 0B        STX  $0B
0B74: 6E 00 A1     ROR  $A100
0B77: 46 24        LSR  $24
0B79: 3A           NOP  
0B7A: 8B 46        ANE  #$46
0B7C: 24 B3        BIT  $B3
0B7E: B1 22        LDA  ($22),Y
0B80: 22           JAM  
0B81: A7 31        LAX  $31
0B83: 32           JAM  
0B84: 32           JAM  
0B85: 00           BRK  
0B86: 99 0B 6F     STA  $6F0B,Y
0B89: 00           BRK  
0B8A: 41 B2        EOR  ($B2,X)
0B8C: 41 AB        EOR  ($AB,X)
0B8E: 31 3A        AND  ($3A),Y
0B90: 8B 41        ANE  #$41
0B92: B2           JAM  
0B93: 30 A7        BMI  $0B3C
0B95: 32           JAM  
0B96: 35 30        AND  $30,X
0B98: 00           BRK  
0B99: B2           JAM  
0B9A: 0B 70        ANC  #$70
0B9C: 00           BRK  
0B9D: 8B 28        ANE  #$28
0B9F: C2 28        NOP  #$28
0BA1: 35 36        AND  $36,X
0BA3: 33 32        RLA  ($32),Y
0BA5: 30 29        BMI  $0BD0
0BA7: AF 31 36     LAX  $3631
0BAA: 29 B2        AND  #$B2
0BAC: 30 A7        BMI  $0B55
0BAE: 31 36        AND  ($36),Y
0BB0: 30 00        BMI  $0BB2
0BB2: D0 0B        BNE  $0BBF
0BB4: 72           JAM  
0BB5: 00           BRK  
0BB6: 5A           NOP  
0BB7: B2           JAM  
0BB8: 33 AB        RLA  ($AB),Y
0BBA: 28           PLP  
0BBB: C2 28        NOP  #$28
0BBD: 35 36        AND  $36,X
0BBF: 33 32        RLA  ($32),Y
0BC1: 30 29        BMI  $0BEC
0BC3: AF 33 29     LAX  $2933
0BC6: 3A           NOP  
0BC7: 8B 5A        ANE  #$5A
0BC9: B2           JAM  
0BCA: 30 A7        BMI  $0B73
0BCC: 31 31        AND  ($31),Y
0BCE: 30 00        BMI  $0BD0
0BD0: E8           INX  
0BD1: 0B 74        ANC  #$74
0BD3: 00           BRK  
0BD4: 8B 5A        ANE  #$5A
0BD6: B2           JAM  
0BD7: 32           JAM  
0BD8: A7 52        LAX  $52
0BDA: 4B B2        ALR  #$B2
0BDC: 52           JAM  
0BDD: 4B AB        ALR  #$AB
0BDF: 31 AB        AND  ($AB),Y
0BE1: 28           PLP  
0BE2: 52           JAM  
0BE3: 4B B2        ALR  #$B2
0BE5: 31 29        AND  ($29),Y
0BE7: 00           BRK  
0BE8: 00           BRK  
0BE9: 0C 76 00     NOP  $0076
0BEC: 8B 5A        ANE  #$5A
0BEE: B2           JAM  
0BEF: 31 A7        AND  ($A7),Y
0BF1: 52           JAM  
0BF2: 4B B2        ALR  #$B2
0BF4: 52           JAM  
0BF5: 4B AA        ALR  #$AA
0BF7: 31 AA        AND  ($AA),Y
0BF9: 28           PLP  
0BFA: 52           JAM  
0BFB: 4B B2        ALR  #$B2
0BFD: 35 29        AND  $29,X
0BFF: 00           BRK  
0C00: 09 0C        ORA  #$0C
0C02: 78           SEI  
0C03: 00           BRK  
0C04: 89 31        NOP  #$31
0C06: 30 35        BMI  $0C3D
0C08: 00           BRK  
0C09: 19 0C 7A     ORA  $7A0C,Y
0C0C: 00           BRK  
0C0D: 8B 46        ANE  #$46
0C0F: 24 B2        BIT  $B2
0C11: 22           JAM  
0C12: 52           JAM  
0C13: 22           JAM  
0C14: A7 32        LAX  $32
0C16: 30 30        BMI  $0C48
0C18: 00           BRK  
0C19: 29 0C        AND  #$0C
0C1B: 7B 00 8B     RRA  $8B00,Y
0C1E: 46 24        LSR  $24
0C20: B2           JAM  
0C21: 22           JAM  
0C22: 44 22        NOP  $22
0C24: A7 32        LAX  $32
0C26: 35 30        AND  $30,X
0C28: 00           BRK  
0C29: 45 0C        EOR  $0C
0C2B: 7C 00 5A     NOP  $5A00,X
0C2E: B2           JAM  
0C2F: C6 28        DEC  $28
0C31: 46 24        LSR  $24
0C33: 29 AB        AND  #$AB
0C35: 34 38        NOP  $38,X
0C37: 3A           NOP  
0C38: 8B 5A        ANE  #$5A
0C3A: B3 31        LAX  ($31),Y
0C3C: B0 5A        BCS  $0C98
0C3E: B1 35        LDA  ($35),Y
0C40: A7 31        LAX  $31
0C42: 31 30        AND  ($30),Y
0C44: 00           BRK  
0C45: 63 0C        RRA  ($0C,X)
0C47: A0 00        LDY  #$00
0C49: 52           JAM  
0C4A: 4B B2        ALR  #$B2
0C4C: 5A           NOP  
0C4D: 3A           NOP  
0C4E: 53 4B        SRE  ($4B),Y
0C50: B2           JAM  
0C51: 52           JAM  
0C52: 4B 3A        ALR  #$3A
0C54: 4D 50 B2     EOR  $B250
0C57: 31 3A        AND  ($3A),Y
0C59: 4D 4E B2     EOR  $B24E
0C5C: 30 3A        BMI  $0C98
0C5E: 89 35        NOP  #$35
0C60: 30 30        BMI  $0C92
0C62: 00           BRK  
0C63: 95 0C        STA  $0C,X
0C65: C8           INY  
0C66: 00           BRK  
0C67: 97 32        SAX  $32,Y
0C69: 31 34        AND  ($34),Y
0C6B: 2C 31 36     BIT  $3631
0C6E: 3A           NOP  
0C6F: 99 3A 99     STA  $993A,Y
0C72: A3 36        LAX  ($36,X)
0C74: 29 22        AND  #$22
0C76: 05 2D        ORA  $2D
0C78: 2D 2D 2D     AND  $2D2D
0C7B: 2D 49 4E     AND  $4E49
0C7E: 53 45        SRE  ($45),Y
0C80: 52           JAM  
0C81: 54 20        NOP  $20,X
0C83: 52           JAM  
0C84: 45 50        EOR  $50
0C86: 4C 41 59     JMP  $5941
0C89: 20 44 49     JSR  $4944
0C8C: 53 4B        SRE  ($4B),Y
0C8E: 2D 2D 2D     AND  $2D2D
0C91: 2D 2D 22     AND  $222D
0C94: 00           BRK  
0C95: C7 0C        DCP  $0C
0C97: C9 00        CMP  #$00
0C99: 99 3A 97     STA  $973A,Y
0C9C: 32           JAM  
0C9D: 31 31        AND  ($31),Y
0C9F: 2C 36 3A     BIT  $3A36
0CA2: 46 24        LSR  $24
0CA4: B2           JAM  
0CA5: 22           JAM  
0CA6: 22           JAM  
0CA7: 3A           NOP  
0CA8: 85 22        STA  $22
0CAA: 90 52        BCC  $0CFE
0CAC: 45 50        EOR  $50
0CAE: 4C 41 59     JMP  $5941
0CB1: 20 4E 41     JSR  $414E
0CB4: 4D 45 20     EOR  $2045
0CB7: 22           JAM  
0CB8: 3B 46 24     RLA  $2446,Y
0CBB: 3A           NOP  
0CBC: 8B 46        ANE  #$46
0CBE: 24 B2        BIT  $B2
0CC0: 22           JAM  
0CC1: 22           JAM  
0CC2: A7 32        LAX  $32
0CC4: 33 31        RLA  ($31),Y
0CC6: 00           BRK  
0CC7: FC 0C D9     NOP  $D90C,X
0CCA: 00           BRK  
0CCB: 8D 31 30     STA  $3031
0CCE: 3A           NOP  
0CCF: 42           JAM  
0CD0: 46 B2        LSR  $B2
0CD2: 35 30        AND  $30,X
0CD4: 35 36        AND  $36,X
0CD6: 30 3A        BMI  $0D12
0CD8: 8D 39 35     STA  $3539
0CDB: 30 30        BMI  $0D0D
0CDD: 3A           NOP  
0CDE: 8B 45        ANE  #$45
0CE0: 45 B2        EOR  $B2
0CE2: 30 A7        BMI  $0C8B
0CE4: 52           JAM  
0CE5: 50 B2        BVC  $0C99
0CE7: 35 30        AND  $30,X
0CE9: 35 37        AND  $37,X
0CEB: 36 3A        ROL  $3A,X
0CED: 52           JAM  
0CEE: 43 B2        SRE  ($B2,X)
0CF0: 30 3A        BMI  $0D2C
0CF2: 8D 39 30     STA  $3039
0CF5: 30 3A        BMI  $0D31
0CF7: 89 31        NOP  #$31
0CF9: 30 30        BMI  $0D2B
0CFB: 00           BRK  
0CFC: 1E 0D E6     ASL  $E60D,X
0CFF: 00           BRK  
0D00: 99 3A 99     STA  $993A,Y
0D03: A3 35        LAX  ($35,X)
0D05: 29 22        AND  #$22
0D07: 9E 22 41     SHX  $4122,Y
0D0A: 24 22        BIT  $22
0D0C: 2C 20 52     BIT  $5220
0D0F: 45 50        EOR  $50
0D11: 4C 41 59     JMP  $5941
0D14: 20 41 42     JSR  $4241
0D17: 4F 52 54     SRE  $5452
0D1A: 45 44        EOR  $44
0D1C: 22           JAM  
0D1D: 00           BRK  
0D1E: 2C 0D E7     BIT  $E70D
0D21: 00           BRK  
0D22: 8D 32 34     STA  $3432
0D25: 30 3A        BMI  $0D61
0D27: 89 31        NOP  #$31
0D29: 30 30        BMI  $0D5B
0D2B: 00           BRK  
0D2C: 5E 0D F0     LSR  $F00D,X
0D2F: 00           BRK  
0D30: 99 3A 99     STA  $993A,Y
0D33: 22           JAM  
0D34: 05 20        ORA  $20
0D36: 2D 2D 2D     AND  $2D2D
0D39: 49 4E        EOR  #$4E
0D3B: 53 45        SRE  ($45),Y
0D3D: 52           JAM  
0D3E: 54 20        NOP  $20,X
0D40: 47 41        SRE  $41
0D42: 4D 45 20     EOR  $2045
0D45: 44 49        NOP  $49
0D47: 53 4B        SRE  ($4B),Y
0D49: 20 41 4E     JSR  $4E41
0D4C: 44 20        NOP  $20
0D4E: 50 52        BVC  $0DA2
0D50: 45 53        EOR  $53
0D52: 53 20        SRE  ($20),Y
0D54: 41 20        EOR  ($20,X)
0D56: 4B 45        ALR  #$45
0D58: 59 2D 2D     EOR  $2D2D,Y
0D5B: 2D 22 00     AND  $0022
0D5E: 76 0D        ROR  $0D,X
0D60: F1 00        SBC  ($00),Y
0D62: 92           JAM  
0D63: 31 39        AND  ($39),Y
0D65: 38           SEC  
0D66: 2C 31 3A     BIT  $3A31
0D69: 97 31        SAX  $31,Y
0D6B: 39 38 2C     AND  $2C38,Y
0D6E: 30 3A        BMI  $0DAA
0D70: 8D 31 30     STA  $3031
0D73: 3A           NOP  
0D74: 8E 00 A0     STX  $A000
0D77: 0D FA 00     ORA  $00FA
0D7A: 99 22 93     STA  $9322,Y
0D7D: 90 22        BCC  $0DA1
0D7F: 3B 3A 97     RLA  $973A,Y
0D82: 32           JAM  
0D83: 31 34        AND  ($34),Y
0D85: 2C 31 31     BIT  $3131
0D88: 3A           NOP  
0D89: 99 3A 99     STA  $993A,Y
0D8C: A3 31        LAX  ($31,X)
0D8E: 33 29        RLA  ($29),Y
0D90: 22           JAM  
0D91: 4C 4F 41     JMP  $414F
0D94: 44 49        NOP  $49
0D96: 4E 47 20     LSR  $2047
0D99: 44 45        NOP  $45
0D9B: 4D 4F 22     EOR  $224F
0D9E: 3B 00 C4     RLA  $C400,Y
0DA1: 0D FB 00     ORA  $00FB
0DA4: 46 24        LSR  $24
0DA6: B2           JAM  
0DA7: 22           JAM  
0DA8: 55 22        EOR  $22,X
0DAA: 3A           NOP  
0DAB: 42           JAM  
0DAC: 46 B2        LSR  $B2
0DAE: 35 30        AND  $30,X
0DB0: 35 36        AND  $36,X
0DB2: 30 3A        BMI  $0DEE
0DB4: 8D 39 35     STA  $3539
0DB7: 30 30        BMI  $0DE9
0DB9: 3A           NOP  
0DBA: 8B 45        ANE  #$45
0DBC: 45 B1        EOR  $B1
0DBE: 30 A7        BMI  $0D67
0DC0: 32           JAM  
0DC1: 34 30        NOP  $30,X
0DC3: 00           BRK  
0DC4: E5 0D        SBC  $0D
0DC6: FC 00 44     NOP  $4400,X
0DC9: 4D B2 31     EOR  $31B2
0DCC: 3A           NOP  
0DCD: 52           JAM  
0DCE: 50 B2        BVC  $0D82
0DD0: 35 30        AND  $30,X
0DD2: 35 37        AND  $37,X
0DD4: 36 3A        ROL  $3A,X
0DD6: 52           JAM  
0DD7: 43 B2        SRE  ($B2,X)
0DD9: 30 3A        BMI  $0E15
0DDB: 8D 39 30     STA  $3039
0DDE: 30 3A        BMI  $0E1A
0DE0: 89 31        NOP  #$31
0DE2: 30 30        BMI  $0E14
0DE4: 00           BRK  
0DE5: 20 0E F4     JSR  $F40E
0DE8: 01 8D        ORA  ($8D,X)
0DEA: 31 33        AND  ($33),Y
0DEC: 35 30        AND  $30,X
0DEE: 30 3A        BMI  $0E2A
0DF0: 53 4C        SRE  ($4C),Y
0DF2: B2           JAM  
0DF3: 28           PLP  
0DF4: 52           JAM  
0DF5: 4B AA        ALR  #$AA
0DF7: 31 29        AND  ($29),Y
0DF9: AC 36 30     LDY  $3036
0DFC: 30 30        BMI  $0E2E
0DFE: 3A           NOP  
0DFF: 97 32        SAX  $32,Y
0E01: 31 34        AND  ($34),Y
0E03: 2C 36 3A     BIT  $3A36
0E06: 99 3A 99     STA  $993A,Y
0E09: A3 31        LAX  ($31,X)
0E0B: 33 29        RLA  ($29),Y
0E0D: 22           JAM  
0E0E: 05 12        ORA  $12
0E10: FF A3 C0     ISB  $C0A3,X
0E13: C1 A6        CMP  ($A6,X)
0E15: A7 D0        LAX  $D0
0E17: D1 DA        CMP  ($DA),Y
0E19: DB CC CD     DCP  $CDCC,Y
0E1C: 92           JAM  
0E1D: 20 22 00     JSR  $0022
0E20: 53 0E        SRE  ($0E),Y
0E22: F7 01        ISB  $01,X
0E24: 99 A3 31     STA  $31A3,Y
0E27: 37 29        RLA  $29,X
0E29: 22           JAM  
0E2A: 90 47        BCC  $0E73
0E2C: 53 22        SRE  ($22),Y
0E2E: 52           JAM  
0E2F: 4B AA        ALR  #$AA
0E31: 36 3A        ROL  $3A,X
0E33: 97 32        SAX  $32,Y
0E35: 31 34        AND  ($34),Y
0E37: 2C 39 3A     BIT  $3A39
0E3A: 99 3A 99     STA  $993A,Y
0E3D: A3 31        LAX  ($31,X)
0E3F: 33 29        RLA  ($29),Y
0E41: 22           JAM  
0E42: 05 12        ORA  $12
0E44: A4 A5        LDY  $A5
0E46: C0 C1        CPY  #$C1
0E48: D6 D7        DEC  $D7,X
0E4A: C0 C1        CPY  #$C1
0E4C: FF A3 B0     ISB  $B0A3,X
0E4F: B1 92        LDA  ($92),Y
0E51: 22           JAM  
0E52: 00           BRK  
0E53: 6B 0E        ARR  #$0E
0E55: F8           SED  
0E56: 01 99        ORA  ($99,X)
0E58: A3 31        LAX  ($31,X)
0E5A: 36 29        ROL  $29,X
0E5C: 22           JAM  
0E5D: 90 24        BCC  $0E83
0E5F: 22           JAM  
0E60: CA           DEX  
0E61: 28           PLP  
0E62: C4 28        CPY  $28
0E64: 53 4C        SRE  ($4C),Y
0E66: 29 2C        AND  #$2C
0E68: 32           JAM  
0E69: 29 00        AND  #$00
0E6B: 97 0E        SAX  $0E,Y
0E6D: F9 01 97     SBC  $9701,Y
0E70: 32           JAM  
0E71: 31 34        AND  ($34),Y
0E73: 2C 31 32     BIT  $3231
0E76: 3A           NOP  
0E77: 99 3A 99     STA  $993A,Y
0E7A: A3 39        LAX  ($39,X)
0E7C: 29 22        AND  #$22
0E7E: 05 12        ORA  $12
0E80: D2           JAM  
0E81: D3 DC        DCP  ($DC),Y
0E83: DD C2 C3     CMP  $C3C2,X
0E86: 3D DC DD     AND  $DDDC,X
0E89: CA           DEX  
0E8A: CB CA        SBX  #$CA
0E8C: CB C8        SBX  #$C8
0E8E: C9 FF        CMP  #$FF
0E90: A3 A4        LAX  ($A4,X)
0E92: A5 92        LDA  $92
0E94: 3A           NOP  
0E95: 22           JAM  
0E96: 00           BRK  
0E97: BC 0E FA     LDY  $FA0E,X
0E9A: 01 3A        ORA  ($3A,X)
0E9C: 99 A3 39     STA  $39A3,Y
0E9F: 29 22        AND  #$22
0EA1: 05 12        ORA  $12
0EA3: 28           PLP  
0EA4: 28           PLP  
0EA5: 28           PLP  
0EA6: 28           PLP  
0EA7: 28           PLP  
0EA8: 28           PLP  
0EA9: 28           PLP  
0EAA: 28           PLP  
0EAB: 28           PLP  
0EAC: 28           PLP  
0EAD: 28           PLP  
0EAE: 28           PLP  
0EAF: 28           PLP  
0EB0: 28           PLP  
0EB1: 28           PLP  
0EB2: 28           PLP  
0EB3: 28           PLP  
0EB4: 28           PLP  
0EB5: 28           PLP  
0EB6: 28           PLP  
0EB7: 92           JAM  
0EB8: 22           JAM  
0EB9: 3A           NOP  
0EBA: 99 00 E6     STA  $E600,Y
0EBD: 0E FC 01     ASL  $01FC
0EC0: 4D 31 B2     EOR  $B231
0EC3: 31 3A        AND  ($3A),Y
0EC5: 8B 52        ANE  #$52
0EC7: 4B B1        ALR  #$B1
0EC9: 35 A7        AND  $A7,X
0ECB: 4D 31 B2     EOR  $B231
0ECE: 28           PLP  
0ECF: 52           JAM  
0ED0: 4B AB        ALR  #$AB
0ED2: 35 29        AND  $29,X
0ED4: AC 32 AA     LDY  $AA32
0ED7: 31 3A        AND  ($3A),Y
0ED9: 8B 4D        ANE  #$4D
0EDB: 50 B3        BVC  $0E90
0EDD: 4D 31 A7     EOR  $A731
0EE0: 4D 50 B2     EOR  $B250
0EE3: 4D 31 00     EOR  $0031
0EE6: 0A           ASL  A
0EE7: 0F FD 01     SLO  $01FD
0EEA: 4D 32 B2     EOR  $B232
0EED: 35 3A        AND  $3A,X
0EEF: 8B 52        ANE  #$52
0EF1: 4B B3        ALR  #$B3
0EF3: 33 A7        RLA  ($A7),Y
0EF5: 4D 32 B2     EOR  $B232
0EF8: 52           JAM  
0EF9: 4B AC        ALR  #$AC
0EFB: 32           JAM  
0EFC: 3A           NOP  
0EFD: 8B 4D        ANE  #$4D
0EFF: 50 B1        BVC  $0EB2
0F01: 4D 32 A7     EOR  $A732
0F04: 4D 50 B2     EOR  $B250
0F07: 4D 32 00     EOR  $0032
0F0A: 2E 0F FE     ROL  $FE0F
0F0D: 01 81        ORA  ($81,X)
0F0F: 49 B2        EOR  #$B2
0F11: 4D 31 A4     EOR  $A431
0F14: 4D 32 3A     EOR  $3A32
0F17: 53 31        SRE  ($31),Y
0F19: 25 28        AND  $28
0F1B: 49 29        EOR  #$29
0F1D: B2           JAM  
0F1E: 52           JAM  
0F1F: 4B AB        ALR  #$AB
0F21: B5 28        LDA  $28,X
0F23: 28           PLP  
0F24: 49 AA        EOR  #$AA
0F26: 31 29        AND  ($29),Y
0F28: AD 32 29     LDA  $2932
0F2B: AA           TAX  
0F2C: 31 00        AND  ($00),Y
0F2E: 62           JAM  
0F2F: 0F 03 02     SLO  $0203
0F32: 99 22 90     STA  $9022,Y
0F35: 22           JAM  
0F36: A3 34        LAX  ($34,X)
0F38: 29 3B        AND  #$3B
0F3A: CA           DEX  
0F3B: 28           PLP  
0F3C: C4 28        CPY  $28
0F3E: 49 29        EOR  #$29
0F40: 2C 32 29     BIT  $2932
0F43: 22           JAM  
0F44: 29 20        AND  #$20
0F46: 22           JAM  
0F47: 41 52        EOR  ($52,X)
0F49: 24 28        BIT  $28
0F4B: 49 29        EOR  #$29
0F4D: A3 32        LAX  ($32,X)
0F4F: 33 29        RLA  ($29),Y
0F51: 22           JAM  
0F52: 20 2D 20     JSR  $202D
0F55: 22           JAM  
0F56: 53 4B        SRE  ($4B),Y
0F58: 24 28        BIT  $28
0F5A: 53 31        SRE  ($31),Y
0F5C: 25 28        AND  $28
0F5E: 49 29        EOR  #$29
0F60: 29 00        AND  #$00
0F62: 69 0F        ADC  #$0F
0F64: 12           JAM  
0F65: 02           JAM  
0F66: 82 49        NOP  #$49
0F68: 00           BRK  
0F69: 86 0F        STX  $0F
0F6B: 17 02        SLO  $02,X
0F6D: 99 3A 99     STA  $993A,Y
0F70: A3 31        LAX  ($31,X)
0F72: 33 29        RLA  ($29),Y
0F74: 22           JAM  
0F75: 59 4F 55     EOR  $554F,Y
0F78: 52           JAM  
0F79: 20 43 48     JSR  $4843
0F7C: 4F 49 43     SRE  $4349
0F7F: 45 20        EOR  $20
0F81: 3F 20 22     RLA  $2220,X
0F84: 3A           NOP  
0F85: 00           BRK  
0F86: C2 0F        NOP  #$0F
0F88: 1C 02 97     NOP  $9702,X
0F8B: 32           JAM  
0F8C: 31 31        AND  ($31),Y
0F8E: 2C 30 3A     BIT  $3A30
0F91: 97 32        SAX  $32,Y
0F93: 31 34        AND  ($34),Y
0F95: 2C 31 37     BIT  $3731
0F98: AA           TAX  
0F99: 4D 50 AB     EOR  $AB50
0F9C: 4D 31 3A     EOR  $3A31
0F9F: 99 22 91     STA  $9122,Y
0FA2: 05 2D        ORA  $2D
0FA4: 3E 22 3B     ROL  $3B22,X
0FA7: 3A           NOP  
0FA8: 97 32        SAX  $32,Y
0FAA: 31 31        AND  ($31),Y
0FAC: 2C 33 37     BIT  $3733
0FAF: 3A           NOP  
0FB0: 99 22 3C     STA  $3C22,Y
0FB3: 2D 22 3B     AND  $3B22
0FB6: 3A           NOP  
0FB7: 81 5A        STA  ($5A,X)
0FB9: B2           JAM  
0FBA: 30 A4        BMI  $0F60
0FBC: 31 30        AND  ($30),Y
0FBE: 30 3A        BMI  $0FFA
0FC0: 82 00        NOP  #$00
0FC2: D6 0F        DEC  $0F,X
0FC4: 1D 02 A1     ORA  $A102,X
0FC7: 41 24        EOR  ($24,X)
0FC9: 3A           NOP  
0FCA: 8B 41        ANE  #$41
0FCC: 24 B3        BIT  $B3
0FCE: B1 22        LDA  ($22),Y
0FD0: 22           JAM  
0FD1: A7 35        LAX  $35
0FD3: 34 37        NOP  $37,X
0FD5: 00           BRK  
0FD6: EF 0F 1E     ISB  $1E0F
0FD9: 02           JAM  
0FDA: 8B 28        ANE  #$28
0FDC: C2 28        NOP  #$28
0FDE: 35 36        AND  $36,X
0FE0: 33 32        RLA  ($32),Y
0FE2: 30 29        BMI  $100D
0FE4: AF 31 36     LAX  $3631
0FE7: 29 B2        AND  #$B2
0FE9: 30 A7        BMI  $0F92
0FEB: 35 34        AND  $34,X
0FED: 39 00 0D     AND  $0D00,Y
0FF0: 10 1F        BPL  $1011
0FF2: 02           JAM  
0FF3: 5A           NOP  
0FF4: B2           JAM  
0FF5: 33 AB        RLA  ($AB),Y
0FF7: 28           PLP  
0FF8: C2 28        NOP  #$28
0FFA: 35 36        AND  $36,X
0FFC: 33 32        RLA  ($32),Y
0FFE: 30 29        BMI  $1029
1000: AF 33 29     LAX  $2933
1003: 3A           NOP  
1004: 8B 5A        ANE  #$5A
1006: B2           JAM  
1007: 30 A7        BMI  $0FB0
1009: 35 34        AND  $34,X
100B: 31 00        AND  ($00),Y
100D: 4E 10 20     LSR  $2010
1010: 02           JAM  
1011: 97 32        SAX  $32,Y
1013: 31 31        AND  ($31),Y
1015: 2C 30 3A     BIT  $3A30
1018: 97 32        SAX  $32,Y
101A: 31 34        AND  ($34),Y
101C: 2C 31 37     BIT  $3731
101F: AA           TAX  
1020: 4D 50 AB     EOR  $AB50
1023: 4D 31 3A     EOR  $3A31
1026: 99 22 91     STA  $9122,Y
1029: 20 20 22     JSR  $2220
102C: 3B 3A 99     RLA  $993A,Y
102F: A3 33        LAX  ($33,X)
1031: 37 29        RLA  $29,X
1033: 22           JAM  
1034: 20 20 22     JSR  $2220
1037: 3B 3A 8B     RLA  $8B3A,Y
103A: 5A           NOP  
103B: B2           JAM  
103C: 31 A7        AND  ($A7),Y
103E: 4D 50 B2     EOR  $B250
1041: 4D 50 AB     EOR  $AB50
1044: 31 AB        AND  ($AB),Y
1046: 28           PLP  
1047: 4D 50 B2     EOR  $B250
104A: 4D 31 29     EOR  $2931
104D: 00           BRK  
104E: 67 10        RRA  $10
1050: 21 02        AND  ($02,X)
1052: 8B 5A        ANE  #$5A
1054: B2           JAM  
1055: 32           JAM  
1056: A7 4D        LAX  $4D
1058: 50 B2        BVC  $100C
105A: 4D 50 AA     EOR  $AA50
105D: 31 AA        AND  ($AA),Y
105F: 28           PLP  
1060: 4D 50 B2     EOR  $B250
1063: 4D 32 29     EOR  $2932
1066: 00           BRK  
1067: 70 10        BVS  $1079
1069: 22           JAM  
106A: 02           JAM  
106B: 89 35        NOP  #$35
106D: 34 30        NOP  $30,X
106F: 00           BRK  
1070: 8E 10 23     STX  $2310
1073: 02           JAM  
1074: 5A           NOP  
1075: B2           JAM  
1076: C6 28        DEC  $28
1078: 41 24        EOR  ($24,X)
107A: 29 AB        AND  #$AB
107C: 34 38        NOP  $38,X
107E: 3A           NOP  
107F: 8B 5A        ANE  #$5A
1081: B3 4D        LAX  ($4D),Y
1083: 31 B0        AND  ($B0),Y
1085: 5A           NOP  
1086: B1 4D        LDA  ($4D),Y
1088: 32           JAM  
1089: A7 35        LAX  $35
108B: 34 31        NOP  $31,X
108D: 00           BRK  
108E: C1 10        CMP  ($10,X)
1090: 25 02        AND  $02
1092: 4D 50 B2     EOR  $B250
1095: 5A           NOP  
1096: 3A           NOP  
1097: 53 4B        SRE  ($4B),Y
1099: B2           JAM  
109A: 53 31        SRE  ($31),Y
109C: 25 28        AND  $28
109E: 4D 50 29     EOR  $2950
10A1: 3A           NOP  
10A2: 47 4D        SRE  $4D
10A4: B2           JAM  
10A5: C2 28        NOP  #$28
10A7: 35 33        AND  $33,X
10A9: 32           JAM  
10AA: 36 36        ROL  $36,X
10AC: 29 3A        AND  #$3A
10AE: 52           JAM  
10AF: 50 B2        BVC  $1063
10B1: 30 3A        BMI  $10ED
10B3: 44 4D        NOP  $4D
10B5: B2           JAM  
10B6: 30 3A        BMI  $10F2
10B8: 52           JAM  
10B9: 43 B2        SRE  ($B2,X)
10BB: 35 30        AND  $30,X
10BD: 35 37        AND  $37,X
10BF: 35 00        AND  $00,X
10C1: F1 10        SBC  ($10),Y
10C3: 4E 02 97     LSR  $9702
10C6: 20 35 30     JSR  $3035
10C9: 35 36        AND  $36,X
10CB: 30 2C        BMI  $10F9
10CD: 4D 50 3A     EOR  $3A50
10D0: 97 35        SAX  $35,Y
10D2: 30 35        BMI  $1109
10D4: 36 31        ROL  $31,X
10D6: 2C 53 4B     BIT  $4B53
10D9: 3A           NOP  
10DA: 97 35        SAX  $35,Y
10DC: 30 35        BMI  $1113
10DE: 36 32        ROL  $32,X
10E0: 2C 47 4D     BIT  $4D47
10E3: 3A           NOP  
10E4: 8B 51        ANE  #$51
10E6: 51 B2        EOR  ($B2),Y
10E8: 30 A7        BMI  $1091
10EA: 89 32        NOP  #$32
10EC: 30 30        BMI  $111E
10EE: 30 30        BMI  $1120
10F0: 00           BRK  
10F1: 22           JAM  
10F2: 11 57        ORA  ($57),Y
10F4: 02           JAM  
10F5: 8D 39 30     STA  $3039
10F8: 30 3A        BMI  $1134
10FA: 56 B2        LSR  $B2,X
10FC: 32           JAM  
10FD: 36 3A        ROL  $3A,X
10FF: 8D 38 3A     STA  $3A38
1102: 97 5A        SAX  $5A,Y
1104: 56 AA        LSR  $AA,X
1106: 36 35        ROL  $35,X
1108: 35 33        AND  $33,X
110A: 37 2C        RLA  $2C,X
110C: 32           JAM  
110D: 35 35        AND  $35,X
110F: 3A           NOP  
1110: 56 B2        LSR  $B2,X
1112: 36 3A        ROL  $3A,X
1114: 8D 38 3A     STA  $3A38
1117: 8B 5A        ANE  #$5A
1119: 56 B3        LSR  $B3,X
111B: B1 30        LDA  ($30),Y
111D: A7 31        LAX  $31
111F: 30 30        BMI  $1151
1121: 00           BRK  
1122: 57 11        SRE  $11,X
1124: 58           CLI  
1125: 02           JAM  
1126: 41 41        EOR  ($41,X)
1128: B2           JAM  
1129: 30 3A        BMI  $1165
112B: 42           JAM  
112C: B2           JAM  
112D: 30 3A        BMI  $1169
112F: 4D 4E B2     EOR  $B24E
1132: 4D 4E AA     EOR  $AA4E
1135: 53 4C        SRE  ($4C),Y
1137: AD 31 32     LDA  $3231
113A: 3A           NOP  
113B: 8B 43        ANE  #$43
113D: 52           JAM  
113E: AA           TAX  
113F: 45 45        EOR  $45
1141: AA           TAX  
1142: 45 58        EOR  $58
1144: B2           JAM  
1145: 30 AF        BMI  $10F6
1147: 43 46        SRE  ($46,X)
1149: B3 B2        LAX  ($B2),Y
114B: 31 AF        AND  ($AF),Y
114D: 46 50        LSR  $50
114F: B3 34        LAX  ($34),Y
1151: 35 A7        AND  $A7,X
1153: 36 31        ROL  $31,X
1155: 30 00        BMI  $1157
1157: 7A           NOP  
1158: 11 5D        ORA  ($5D),Y
115A: 02           JAM  
115B: 99 A3 31     STA  $31A3,Y
115E: 31 29        AND  ($29),Y
1160: 22           JAM  
1161: 9E 59 4F     SHX  $4F59,Y
1164: 55 27        EOR  $27,X
1166: 56 45        LSR  $45,X
1168: 20 42 45     JSR  $4542
116B: 45 4E        EOR  $4E
116D: 20 46 49     JSR  $4946
1170: 52           JAM  
1171: 45 44        EOR  $44
1173: 20 21 90     JSR  $9021
1176: 22           JAM  
1177: 3A           NOP  
1178: 99 00 B9     STA  $B900,Y
117B: 11 5F        ORA  ($5F),Y
117D: 02           JAM  
117E: 99 22 20     STA  $2022,Y
1181: 46 49        LSR  $49
1183: 4E 41 4C     LSR  $4C41
1186: 20 52 41     JSR  $4152
1189: 4E 4B 3A     LSR  $3A4B
118C: 20 47 53     JSR  $5347
118F: 22           JAM  
1190: 52           JAM  
1191: 4B AA        ALR  #$AA
1193: 36 A3        ROL  $A3,X
1195: 32           JAM  
1196: 30 29        BMI  $11C1
1198: 22           JAM  
1199: 43 41        SRE  ($41,X)
119B: 52           JAM  
119C: 45 45        EOR  $45
119E: 52           JAM  
119F: 20 54 4F     JSR  $4F54
11A2: 54 41        NOP  $41,X
11A4: 4C 3A 20     JMP  $203A
11A7: 24 22        BIT  $22
11A9: CA           DEX  
11AA: 28           PLP  
11AB: C4 28        CPY  $28
11AD: 4D 4E 29     EOR  $294E
11B0: 2C 32 29     BIT  $2932
11B3: 3A           NOP  
11B4: 89 37        NOP  #$37
11B6: 30 30        BMI  $11E8
11B8: 00           BRK  
11B9: CD 11 62     CMP  $6211
11BC: 02           JAM  
11BD: 8B 43        ANE  #$43
11BF: 32           JAM  
11C0: B1 33        LDA  ($33),Y
11C2: 30 B0        BMI  $1174
11C4: 52           JAM  
11C5: 4B B2        ALR  #$B2
11C7: 37 A7        RLA  $A7,X
11C9: 36 32        ROL  $32,X
11CB: 30 00        BMI  $11CD
11CD: 08           PHP  
11CE: 12           JAM  
11CF: 67 02        RRA  $02
11D1: 52           JAM  
11D2: 4B B2        ALR  #$B2
11D4: 52           JAM  
11D5: 4B AA        ALR  #$AA
11D7: 31 3A        AND  ($3A),Y
11D9: 99 22 9E     STA  $9E22,Y
11DC: 20 20 20     JSR  $2020
11DF: 20 20 20     JSR  $2020
11E2: 59 4F 55     EOR  $554F,Y
11E5: 27 56        RLA  $56
11E7: 45 20        EOR  $20
11E9: 42           JAM  
11EA: 45 45        EOR  $45
11EC: 4E 20 50     LSR  $5020
11EF: 52           JAM  
11F0: 4F 4D 4F     SRE  $4F4D
11F3: 54 45        NOP  $45,X
11F5: 44 20        NOP  $20
11F7: 54 4F        NOP  $4F,X
11F9: 20 47 53     JSR  $5347
11FC: 22           JAM  
11FD: 52           JAM  
11FE: 4B AA        ALR  #$AA
1200: 36 22        ROL  $22,X
1202: 21 90        AND  ($90,X)
1204: 22           JAM  
1205: 3A           NOP  
1206: 99 00 28     STA  $2800,Y
1209: 12           JAM  
120A: 6C 02 42     JMP  ($4202)
120D: B2           JAM  
120E: 31 30        AND  ($30),Y
1210: 30 AC        BMI  $11BE
1212: 28           PLP  
1213: 43 50        SRE  ($50,X)
1215: AB 46        LAX  #$46
1217: 50 AA        BVC  $11C3
1219: 32           JAM  
121A: AC 45 4C     LDY  $4C45
121D: 29 3A        AND  #$3A
121F: 8B 42        ANE  #$42
1221: B3 30        LAX  ($30),Y
1223: A7 42        LAX  $42
1225: B2           JAM  
1226: 30 00        BMI  $1228
1228: 62           JAM  
1229: 12           JAM  
122A: 6D 02 99     ADC  $9902
122D: A3 37        LAX  ($37,X)
122F: 29 22        AND  #$22
1231: 53 41        SRE  ($41),Y
1233: 4C 41 52     JMP  $5241
1236: 59 3A 20     EOR  $203A,Y
1239: 24 22        BIT  $22
123B: CA           DEX  
123C: 28           PLP  
123D: C4 28        CPY  $28
123F: 53 4C        SRE  ($4C),Y
1241: AD 31 32     LDA  $3231
1244: 29 2C        AND  #$2C
1246: 32           JAM  
1247: 29 A3        AND  #$A3
1249: 32           JAM  
124A: 31 29        AND  ($29),Y
124C: 22           JAM  
124D: 20 20 42     JSR  $4220
1250: 4F 4E 55     SRE  $554E
1253: 53 3A        SRE  ($3A),Y
1255: 20 24 22     JSR  $2224
1258: CA           DEX  
1259: 28           PLP  
125A: C4 28        CPY  $28
125C: 42           JAM  
125D: 29 2C        AND  #$2C
125F: 32           JAM  
1260: 29 00        AND  #$00
1262: 96 12        STX  $12,Y
1264: 6E 02 4D     ROR  $4D02
1267: 4E B2 4D     LSR  $4DB2
126A: 4E AA 42     LSR  $42AA
126D: 3A           NOP  
126E: 99 3A 99     STA  $993A,Y
1271: A3 31        LAX  ($31,X)
1273: 31 29        AND  ($29),Y
1275: 22           JAM  
1276: 43 41        SRE  ($41,X)
1278: 52           JAM  
1279: 45 45        EOR  $45
127B: 52           JAM  
127C: 20 54 4F     JSR  $4F54
127F: 54 41        NOP  $41,X
1281: 4C 3A 20     JMP  $203A
1284: 24 22        BIT  $22
1286: CA           DEX  
1287: 28           PLP  
1288: C4 28        CPY  $28
128A: 4D 4E 29     EOR  $294E
128D: 2C 32 29     BIT  $2932
1290: 3A           NOP  
1291: 41 41        EOR  ($41,X)
1293: B2           JAM  
1294: 31 00        AND  ($00),Y
1296: CC 12 BC     CPY  $BC12
1299: 02           JAM  
129A: 99 3A 99     STA  $993A,Y
129D: A3 31        LAX  ($31,X)
129F: 33 29        RLA  ($29),Y
12A1: 22           JAM  
12A2: 05 12        ORA  $12
12A4: DC DD CA     NOP  $CADD,X
12A7: DF A6 A7     DCP  $A7A6,X
12AA: D0 D1        BNE  $127D
12AC: DC DD DA     NOP  $DADD,X
12AF: DB A4 A5     DCP  $A5A4,Y
12B2: 22           JAM  
12B3: 3A           NOP  
12B4: 99 A3 31     STA  $31A3,Y
12B7: 33 29        RLA  ($29),Y
12B9: 22           JAM  
12BA: 12           JAM  
12BB: 28           PLP  
12BC: 28           PLP  
12BD: 28           PLP  
12BE: 28           PLP  
12BF: 28           PLP  
12C0: 28           PLP  
12C1: 28           PLP  
12C2: 28           PLP  
12C3: 28           PLP  
12C4: 28           PLP  
12C5: 28           PLP  
12C6: 28           PLP  
12C7: 28           PLP  
12C8: 28           PLP  
12C9: 90 22        BCC  $12ED
12CB: 00           BRK  
12CC: FC 12 C1     NOP  $C112,X
12CF: 02           JAM  
12D0: 42           JAM  
12D1: B2           JAM  
12D2: C2 28        NOP  #$28
12D4: 32           JAM  
12D5: 31 34        AND  ($34),Y
12D7: 29 3A        AND  #$3A
12D9: 5A           NOP  
12DA: 56 B2        LSR  $B2,X
12DC: 31 3A        AND  ($3A),Y
12DE: 8B 41        ANE  #$41
12E0: 41 B2        EOR  ($B2,X)
12E2: 30 A7        BMI  $128B
12E4: 99 A3 31     STA  $31A3,Y
12E7: 31 29        AND  ($29),Y
12E9: 22           JAM  
12EA: 31 29        AND  ($29),Y
12EC: 20 4E 45     JSR  $454E
12EF: 57 20        SRE  $20,X
12F1: 47 41        SRE  $41
12F3: 4D 45 22     EOR  $2245
12F6: 3A           NOP  
12F7: 89 37        NOP  #$37
12F9: 31 30        AND  ($30),Y
12FB: 00           BRK  
12FC: 1A           NOP  
12FD: 13 C3        SLO  ($C3),Y
12FF: 02           JAM  
1300: 99 A3 31     STA  $31A3,Y
1303: 31 29        AND  ($29),Y
1305: 22           JAM  
1306: 31 29        AND  ($29),Y
1308: 20 43 4F     JSR  $4F43
130B: 4E 54 49     LSR  $4954
130E: 4E 55 45     LSR  $4555
1311: 20 43 41     JSR  $4143
1314: 52           JAM  
1315: 45 45        EOR  $45
1317: 52           JAM  
1318: 22           JAM  
1319: 00           BRK  
131A: 4E 13 C6     LSR  $C613
131D: 02           JAM  
131E: 99 A3 31     STA  $31A3,Y
1321: 31 29        AND  ($29),Y
1323: 22           JAM  
1324: 32           JAM  
1325: 29 20        AND  #$20
1327: 49 4E        EOR  #$4E
1329: 53 54        SRE  ($54),Y
132B: 41 4E        EOR  ($4E,X)
132D: 54 20        NOP  $20,X
132F: 52           JAM  
1330: 45 50        EOR  $50
1332: 4C 41 59     JMP  $5941
1335: 22           JAM  
1336: 3A           NOP  
1337: 99 A3 31     STA  $31A3,Y
133A: 31 29        AND  ($29),Y
133C: 22           JAM  
133D: 33 29        RLA  ($29),Y
133F: 20 53 41     JSR  $4153
1342: 56 45        LSR  $45,X
1344: 20 52 45     JSR  $4552
1347: 50 4C        BVC  $1395
1349: 41 59        EOR  ($59,X)
134B: 22           JAM  
134C: 3B 00 79     RLA  $7900,Y
134F: 13 D0        SLO  ($D0),Y
1351: 02           JAM  
1352: 8B 41        ANE  #$41
1354: 41 B2        EOR  ($B2,X)
1356: 31 A7        AND  ($A7),Y
1358: 99 3A 99     STA  $993A,Y
135B: A3 31        LAX  ($31,X)
135D: 31 29        AND  ($29),Y
135F: 22           JAM  
1360: 34 29        NOP  $29,X
1362: 20 52 45     JSR  $4552
1365: 53 54        SRE  ($54),Y
1367: 41 52        EOR  ($52,X)
1369: 54 20        NOP  $20,X
136B: 45 4E        EOR  $4E
136D: 54 49        NOP  $49,X
136F: 52           JAM  
1370: 45 20        EOR  $20
1372: 47 41        SRE  $41
1374: 4D 45 22     EOR  $2245
1377: 3B 00 B1     RLA  $B100,Y
137A: 13 E4        SLO  ($E4),Y
137C: 02           JAM  
137D: 97 32        SAX  $32,Y
137F: 31 34        AND  ($34),Y
1381: 2C 42 AA     BIT  $AA42
1384: 5A           NOP  
1385: 56 3A        LSR  $3A,X
1387: 97 32        SAX  $32,Y
1389: 31 31        AND  ($31),Y
138B: 2C 35 3A     BIT  $3A35
138E: 99 22 91     STA  $9122,Y
1391: 05 2D        ORA  $2D
1393: 3E 22 3B     ROL  $3B22,X
1396: 3A           NOP  
1397: 97 32        SAX  $32,Y
1399: 31 31        AND  ($31),Y
139B: 2C 33 35     BIT  $3533
139E: 3A           NOP  
139F: 99 22 3C     STA  $3C22,Y
13A2: 2D 22 3B     AND  $3B22
13A5: 3A           NOP  
13A6: 81 5A        STA  ($5A,X)
13A8: B2           JAM  
13A9: 30 A4        BMI  $134F
13AB: 31 30        AND  ($30),Y
13AD: 30 3A        BMI  $13E9
13AF: 82 00        NOP  #$00
13B1: C5 13        CMP  $13
13B3: E5 02        SBC  $02
13B5: A1 41        LDA  ($41,X)
13B7: 24 3A        BIT  $3A
13B9: 8B 41        ANE  #$41
13BB: 24 B3        BIT  $B3
13BD: B1 22        LDA  ($22),Y
13BF: 22           JAM  
13C0: A7 37        LAX  $37
13C2: 34 37        NOP  $37,X
13C4: 00           BRK  
13C5: DE 13 E6     DEC  $E613,X
13C8: 02           JAM  
13C9: 8B 28        ANE  #$28
13CB: C2 28        NOP  #$28
13CD: 35 36        AND  $36,X
13CF: 33 32        RLA  ($32),Y
13D1: 30 29        BMI  $13FC
13D3: AF 31 36     LAX  $3631
13D6: 29 B2        AND  #$B2
13D8: 30 A7        BMI  $1381
13DA: 37 35        RLA  $35,X
13DC: 30 00        BMI  $13DE
13DE: FC 13 E7     NOP  $E713,X
13E1: 02           JAM  
13E2: 5A           NOP  
13E3: B2           JAM  
13E4: 33 AB        RLA  ($AB),Y
13E6: 28           PLP  
13E7: C2 28        NOP  #$28
13E9: 35 36        AND  $36,X
13EB: 33 32        RLA  ($32),Y
13ED: 30 29        BMI  $1418
13EF: AF 33 29     LAX  $2933
13F2: 3A           NOP  
13F3: 8B 5A        ANE  #$5A
13F5: B2           JAM  
13F6: 30 A7        BMI  $139F
13F8: 37 34        RLA  $34,X
13FA: 31 00        AND  ($00),Y
13FC: 38           SEC  
13FD: 14 E8        NOP  $E8,X
13FF: 02           JAM  
1400: 97 32        SAX  $32,Y
1402: 31 34        AND  ($34),Y
1404: 2C 42 AA     BIT  $AA42
1407: 5A           NOP  
1408: 56 3A        LSR  $3A,X
140A: 97 32        SAX  $32,Y
140C: 31 31        AND  ($31),Y
140E: 2C 35 3A     BIT  $3A35
1411: 99 22 91     STA  $9122,Y
1414: 20 20 22     JSR  $2220
1417: 3B 3A 99     RLA  $993A,Y
141A: A3 33        LAX  ($33,X)
141C: 35 29        AND  $29,X
141E: 22           JAM  
141F: 20 20 22     JSR  $2220
1422: 3B 3A 8B     RLA  $8B3A,Y
1425: 5A           NOP  
1426: B2           JAM  
1427: 31 A7        AND  ($A7),Y
1429: 5A           NOP  
142A: 56 B2        LSR  $B2,X
142C: 5A           NOP  
142D: 56 AB        LSR  $AB,X
142F: 31 AB        AND  ($AB),Y
1431: 28           PLP  
1432: 5A           NOP  
1433: 56 B2        LSR  $B2,X
1435: 31 29        AND  ($29),Y
1437: 00           BRK  
1438: 53 14        SRE  ($14),Y
143A: E9 02        SBC  #$02
143C: 8B 5A        ANE  #$5A
143E: B2           JAM  
143F: 32           JAM  
1440: A7 5A        LAX  $5A
1442: 56 B2        LSR  $B2,X
1444: 5A           NOP  
1445: 56 AA        LSR  $AA,X
1447: 31 AA        AND  ($AA),Y
1449: 28           PLP  
144A: 5A           NOP  
144B: 56 B2        LSR  $B2,X
144D: 33 AA        RLA  ($AA),Y
144F: 41 41        EOR  ($41,X)
1451: 29 00        AND  #$00
1453: 5C 14 EA     NOP  $EA14,X
1456: 02           JAM  
1457: 89 37        NOP  #$37
1459: 34 30        NOP  $30,X
145B: 00           BRK  
145C: 7B 14 EB     RRA  $EB14,Y
145F: 02           JAM  
1460: 5A           NOP  
1461: B2           JAM  
1462: C6 28        DEC  $28
1464: 41 24        EOR  ($24,X)
1466: 29 AB        AND  #$AB
1468: 34 38        NOP  $38,X
146A: 3A           NOP  
146B: 8B 5A        ANE  #$5A
146D: B3 31        LAX  ($31),Y
146F: B0 5A        BCS  $14CB
1471: B1 33        LDA  ($33),Y
1473: AA           TAX  
1474: 41 41        EOR  ($41,X)
1476: A7 37        LAX  $37
1478: 34 31        NOP  $31,X
147A: 00           BRK  
147B: 94 14        STY  $14,X
147D: EE 02 5A     INC  $5A02
1480: 56 B2        LSR  $B2,X
1482: 5A           NOP  
1483: 3A           NOP  
1484: 8B 41        ANE  #$41
1486: 41 B2        EOR  ($B2,X)
1488: 30 AF        BMI  $1439
148A: 5A           NOP  
148B: 56 B2        LSR  $B2,X
148D: 31 A7        AND  ($A7),Y
148F: 5A           NOP  
1490: 56 B2        LSR  $B2,X
1492: 34 00        NOP  $00,X
1494: B2           JAM  
1495: 14 EF        NOP  $EF,X
1497: 02           JAM  
1498: 91 5A        STA  ($5A),Y
149A: 56 89        LSR  $89,X
149C: 35 30        AND  $30,X
149E: 30 2C        BMI  $14CC
14A0: 38           SEC  
14A1: 30 30        BMI  $14D3
14A3: 2C 38 35     BIT  $3538
14A6: 30 2C        BMI  $14D4
14A8: 31 30        AND  ($30),Y
14AA: 30 3A        BMI  $14E6
14AC: 89 31        NOP  #$31
14AE: 30 30        BMI  $14E0
14B0: 30 00        BMI  $14B2
14B2: CE 14 20     DEC  $2014
14B5: 03 52        SLO  ($52,X)
14B7: 50 B2        BVC  $146B
14B9: 35 30        AND  $30,X
14BB: 35 37        AND  $37,X
14BD: 36 3A        ROL  $3A,X
14BF: 52           JAM  
14C0: 43 B2        SRE  ($B2,X)
14C2: 30 3A        BMI  $14FE
14C4: 8D 39 30     STA  $3039
14C7: 30 3A        BMI  $1503
14C9: 89 37        NOP  #$37
14CB: 30 30        BMI  $14FD
14CD: 00           BRK  
14CE: 0E 15 52     ASL  $5215
14D1: 03 8D        SLO  ($8D,X)
14D3: 31 33        AND  ($33),Y
14D5: 35 30        AND  $30,X
14D7: 30 3A        BMI  $1513
14D9: 97 32        SAX  $32,Y
14DB: 31 34        AND  ($34),Y
14DD: 2C 37 3A     BIT  $3A37
14E0: 99 3A 99     STA  $993A,Y
14E3: 22           JAM  
14E4: 05 20        ORA  $20
14E6: 2D 2D 2D     AND  $2D2D
14E9: 2D 2D 49     AND  $492D
14EC: 4E 53 45     LSR  $4553
14EF: 52           JAM  
14F0: 54 20        NOP  $20,X
14F2: 46 4F        LSR  $4F
14F4: 52           JAM  
14F5: 4D 41 54     EOR  $5441
14F8: 54 45        NOP  $45,X
14FA: 44 20        NOP  $20
14FC: 52           JAM  
14FD: 45 50        EOR  $50
14FF: 4C 41 59     JMP  $5941
1502: 20 44 49     JSR  $4944
1505: 53 4B        SRE  ($4B),Y
1507: 2D 2D 2D     AND  $2D2D
150A: 2D 2D 22     AND  $222D
150D: 00           BRK  
150E: 41 15        EOR  ($15,X)
1510: 54 03        NOP  $03,X
1512: 99 3A 46     STA  $463A,Y
1515: 24 B2        BIT  $B2
1517: 22           JAM  
1518: 22           JAM  
1519: 3A           NOP  
151A: 85 22        STA  $22
151C: 90 20        BCC  $153E
151E: 20 20 20     JSR  $2020
1521: 20 20 20     JSR  $2020
1524: 20 52 45     JSR  $4552
1527: 50 4C        BVC  $1575
1529: 41 59        EOR  ($59,X)
152B: 20 4E 41     JSR  $414E
152E: 4D 45 20     EOR  $2045
1531: 22           JAM  
1532: 3B 46 24     RLA  $2446,Y
1535: 3A           NOP  
1536: 8B 46        ANE  #$46
1538: 24 B2        BIT  $B2
153A: 22           JAM  
153B: 22           JAM  
153C: A7 38        LAX  $38
153E: 38           SEC  
153F: 30 00        BMI  $1541
1541: 68           PLA  
1542: 15 57        ORA  $57,X
1544: 03 99        SLO  ($99,X)
1546: 3A           NOP  
1547: 99 22 20     STA  $2022,Y
154A: 20 20 20     JSR  $2020
154D: 20 20 20     JSR  $2020
1550: 20 53 41     JSR  $4153
1553: 56 49        LSR  $49,X
1555: 4E 47 20     LSR  $2047
1558: 54 4F        NOP  $4F,X
155A: 20 44 49     JSR  $4944
155D: 53 4B        SRE  ($4B),Y
155F: 2E 2E 2E     ROL  $2E2E
1562: 22           JAM  
1563: 3A           NOP  
1564: 8D 31 30     STA  $3031
1567: 00           BRK  
1568: 93 15        SHA  ($15),Y
156A: 5C 03 8D     NOP  $8D03,X
156D: 31 36        AND  ($36),Y
156F: 35 32        AND  $32,X
1571: 30 3A        BMI  $15AD
1573: 97 32        SAX  $32,Y
1575: 35 31        AND  $31,X
1577: 2C 31 32     BIT  $3231
157A: 38           SEC  
157B: 3A           NOP  
157C: 97 32        SAX  $32,Y
157E: 35 32        AND  $32,X
1580: 2C 31 39     BIT  $3931
1583: 37 3A        RLA  $3A,X
1585: 97 41        SAX  $41,Y
1587: 31 2C        AND  ($2C),Y
1589: 30 3A        BMI  $15C5
158B: 97 41        SAX  $41,Y
158D: 32           JAM  
158E: 2C 32 30     BIT  $3032
1591: 30 00        BMI  $1593
1593: C7 15        DCP  $15
1595: 5E 03 97     LSR  $9703,X
1598: 41 30        EOR  ($30,X)
159A: 2C 32 35     BIT  $3532
159D: 31 3A        AND  ($3A),Y
159F: 97 41        SAX  $41,Y
15A1: 34 2C        NOP  $2C,X
15A3: 32           JAM  
15A4: 31 36        AND  ($36),Y
15A6: 3A           NOP  
15A7: 97 41        SAX  $41,Y
15A9: 35 2C        AND  $2C,X
15AB: 32           JAM  
15AC: 35 35        AND  $35,X
15AE: 3A           NOP  
15AF: 9E 4B 45     SHX  $454B,Y
15B2: 52           JAM  
15B3: 4E 45 4C     LSR  $4C45
15B6: 3A           NOP  
15B7: 8D 39 30     STA  $3039
15BA: 32           JAM  
15BB: 30 3A        BMI  $15F7
15BD: 8B 45        ANE  #$45
15BF: 45 B2        EOR  $B2
15C1: 30 A7        BMI  $156A
15C3: 38           SEC  
15C4: 38           SEC  
15C5: 30 00        BMI  $15C7
15C7: E7 15        ISB  $15
15C9: 68           PLA  
15CA: 03 99        SLO  ($99,X)
15CC: 3A           NOP  
15CD: 99 A3 36     STA  $36A3,Y
15D0: 29 22        AND  #$22
15D2: 9E 22 41     SHX  $4122,Y
15D5: 24 22        BIT  $22
15D7: 2C 20 53     BIT  $5320
15DA: 41 56        EOR  ($56,X)
15DC: 45 20        EOR  $20
15DE: 41 42        EOR  ($42,X)
15E0: 4F 52 54     SRE  $5452
15E3: 45 44        EOR  $44
15E5: 22           JAM  
15E6: 00           BRK  
15E7: F5 15        SBC  $15,X
15E9: 70 03        BVS  $15EE
15EB: 8D 32 34     STA  $3432
15EE: 30 3A        BMI  $162A
15F0: 89 37        NOP  #$37
15F2: 30 30        BMI  $1624
15F4: 00           BRK  
15F5: 2E 16 84     ROL  $8416
15F8: 03 99        SLO  ($99,X)
15FA: 22           JAM  
15FB: 93 22        SHA  ($22),Y
15FD: 3B 3A 97     RLA  $973A,Y
1600: 41 30        EOR  ($30,X)
1602: 2C 30 3A     BIT  $3A30
1605: 97 41        SAX  $41,Y
1607: 32           JAM  
1608: 2C A5 20     BIT  $20A5
160B: 4C 42 28     JMP  $2842
160E: 53 56        SRE  ($56),Y
1610: 29 3A        AND  #$3A
1612: 97 41        SAX  $41,Y
1614: 33 2C        RLA  ($2C),Y
1616: 53 56        SRE  ($56),Y
1618: AD 4B 50     LDA  $504B
161B: 3A           NOP  
161C: 97 41        SAX  $41,Y
161E: 34 2C        NOP  $2C,X
1620: 31 32        AND  ($32),Y
1622: 38           SEC  
1623: 3A           NOP  
1624: 97 41        SAX  $41,Y
1626: 35 2C        AND  $2C,X
1628: 30 3A        BMI  $1664
162A: 9E 53 42     SHX  $4253,Y
162D: 00           BRK  
162E: 5B 16 8E     SRE  $8E16,Y
1631: 03 56        SLO  ($56,X)
1633: B2           JAM  
1634: 32           JAM  
1635: 32           JAM  
1636: 3A           NOP  
1637: 5A           NOP  
1638: 56 B2        LSR  $B2,X
163A: 37 3A        RLA  $3A,X
163C: 8D 37 3A     STA  $3A37
163F: 56 B2        LSR  $B2,X
1641: 32           JAM  
1642: 37 3A        RLA  $3A,X
1644: 5A           NOP  
1645: 56 B2        LSR  $B2,X
1647: 52           JAM  
1648: 50 3A        BVC  $1684
164A: 8D 37 3A     STA  $3A37
164D: 56 B2        LSR  $B2,X
164F: 33 30        RLA  ($30),Y
1651: 3A           NOP  
1652: 5A           NOP  
1653: 56 B2        LSR  $B2,X
1655: 44 4D        NOP  $4D
1657: 3A           NOP  
1658: 8D 37 00     STA  $0037
165B: 87 16        SAX  $16
165D: 98           TYA  
165E: 03 56        SLO  ($56,X)
1660: B2           JAM  
1661: 32           JAM  
1662: 36 3A        ROL  $3A,X
1664: 5A           NOP  
1665: 56 B2        LSR  $B2,X
1667: 52           JAM  
1668: 43 3A        SRE  ($3A,X)
166A: 8D 37 3A     STA  $3A37
166D: 56 B2        LSR  $B2,X
166F: 31 31        AND  ($31),Y
1671: 3A           NOP  
1672: 5A           NOP  
1673: 56 B2        LSR  $B2,X
1675: C2 28        NOP  #$28
1677: 35 30        AND  $30,X
1679: 35 36        AND  $36,X
167B: 30 29        BMI  $16A6
167D: AB 4D        LAX  #$4D
167F: AA           TAX  
1680: 32           JAM  
1681: 34 33        NOP  $33,X
1683: 3A           NOP  
1684: 8D 37 00     STA  $0037
1687: BB 16 99     LAS  $9916,Y
168A: 03 56        SLO  ($56,X)
168C: B2           JAM  
168D: 33 31        RLA  ($31),Y
168F: 3A           NOP  
1690: 5A           NOP  
1691: 56 B2        LSR  $B2,X
1693: 35 3A        AND  $3A,X
1695: 8D 37 3A     STA  $3A37
1698: 56 B2        LSR  $B2,X
169A: 33 33        RLA  ($33),Y
169C: 3A           NOP  
169D: 5A           NOP  
169E: 56 B2        LSR  $B2,X
16A0: 38           SEC  
16A1: 3A           NOP  
16A2: 8D 37 3A     STA  $3A37
16A5: 56 B2        LSR  $B2,X
16A7: 33 34        RLA  ($34),Y
16A9: 3A           NOP  
16AA: 8D 37 3A     STA  $3A37
16AD: 56 B2        LSR  $B2,X
16AF: 33 35        RLA  ($35),Y
16B1: 3A           NOP  
16B2: 5A           NOP  
16B3: 56 B2        LSR  $B2,X
16B5: 33 33        RLA  ($33),Y
16B7: 3A           NOP  
16B8: 8D 37 00     STA  $0037
16BB: E9 16        SBC  #$16
16BD: 9A           TXS  
16BE: 03 97        SLO  ($97,X)
16C0: 32           JAM  
16C1: 35 31        AND  $31,X
16C3: 2C C2 28     BIT  $28C2
16C6: 35 30        AND  $30,X
16C8: 35 36        AND  $36,X
16CA: 32           JAM  
16CB: 29 3A        AND  #$3A
16CD: 4D B2 C2     EOR  $C2B2
16D0: 28           PLP  
16D1: 35 30        AND  $30,X
16D3: 35 36        AND  $36,X
16D5: 30 29        BMI  $1700
16D7: 3A           NOP  
16D8: 8B C2        ANE  #$C2
16DA: 28           PLP  
16DB: 33 38        RLA  ($38),Y
16DD: 35 38        AND  $38,X
16DF: 36 29        ROL  $29,X
16E1: B3 B1        LAX  ($B1),Y
16E3: 4D A7 39     EOR  $39A7
16E6: 32           JAM  
16E7: 34 00        NOP  $00,X
16E9: 20 17 9B     JSR  $9B17
16EC: 03 97        SLO  ($97,X)
16EE: 41 30        EOR  ($30,X)
16F0: 2C 30 3A     BIT  $3A30
16F3: 97 41        SAX  $41,Y
16F5: 31 2C        AND  ($2C),Y
16F7: 32           JAM  
16F8: 31 36        AND  ($36),Y
16FA: 3A           NOP  
16FB: 97 41        SAX  $41,Y
16FD: 32           JAM  
16FE: 2C 30 3A     BIT  $3A30
1701: 97 41        SAX  $41,Y
1703: 33 2C        RLA  ($2C),Y
1705: 32           JAM  
1706: 32           JAM  
1707: 34 3A        NOP  $3A,X
1709: 97 41        SAX  $41,Y
170B: 34 2C        NOP  $2C,X
170D: 30 3A        BMI  $1749
170F: 97 41        SAX  $41,Y
1711: 35 2C        AND  $2C,X
1713: 38           SEC  
1714: 3A           NOP  
1715: 9E 4D 36     SHX  $364D,Y
1718: 34 4B        NOP  $4B,X
171A: 3A           NOP  
171B: 89 39        NOP  #$39
171D: 33 32        RLA  ($32),Y
171F: 00           BRK  
1720: 60           RTS  
1721: 17 9C        SLO  $9C,X
1723: 03 99        SLO  ($99,X)
1725: 22           JAM  
1726: 90 22        BCC  $174A
1728: 3A           NOP  
1729: 97 32        SAX  $32,Y
172B: 31 34        AND  ($34),Y
172D: 2C 39 3A     BIT  $3A39
1730: 99 3A 46     STA  $463A,Y
1733: 24 B2        BIT  $B2
1735: 22           JAM  
1736: 4D 4F 56     EOR  $564F
1739: 49 4E        EOR  #$4E
173B: 47 20        SRE  $20
173D: 54 4F        NOP  $4F,X
173F: 20 22 AA     JSR  $AA22
1742: 41 52        EOR  ($52,X)
1744: 24 28        BIT  $28
1746: 4D 29 3A     EOR  $3A29
1749: 97 32        SAX  $32,Y
174B: 31 31        AND  ($31),Y
174D: 2C 28 34     BIT  $3428
1750: 30 AB        BMI  $16FD
1752: C3 28        DCP  ($28,X)
1754: 46 24        LSR  $24
1756: 29 29        AND  #$29
1758: AD 32 3A     LDA  $3A32
175B: 99 46 24     STA  $2446,Y
175E: 3B 00 99     RLA  $9900,Y
1761: 17 A0        SLO  $A0,X
1763: 03 46        SLO  ($46,X)
1765: 24 B2        BIT  $B2
1767: C7 28        DCP  $28
1769: 4D AA 34     EOR  $34AA
176C: 38           SEC  
176D: 29 3A        AND  #$3A
176F: 42           JAM  
1770: 46 B2        LSR  $B2
1772: 35 37        AND  $37,X
1774: 33 34        RLA  ($34),Y
1776: 34 3A        NOP  $3A,X
1778: 8D 39 35     STA  $3539
177B: 30 30        BMI  $17AD
177D: 3A           NOP  
177E: 46 24        LSR  $24
1780: B2           JAM  
1781: C7 28        DCP  $28
1783: 4D AA 36     EOR  $36AA
1786: 34 29        NOP  $29,X
1788: 3A           NOP  
1789: 8D 39 30     STA  $3039
178C: 30 30        BMI  $17BE
178E: 3A           NOP  
178F: 97 33        SAX  $33,Y
1791: 38           SEC  
1792: 34 34        NOP  $34,X
1794: 37 2C        RLA  $2C,X
1796: 32           JAM  
1797: 30 00        BMI  $1799
1799: B6 17        LDX  $17,Y
179B: A1 03        LDA  ($03,X)
179D: 97 33        SAX  $33,Y
179F: 38           SEC  
17A0: 33 30        RLA  ($30),Y
17A2: 36 2C        ROL  $2C,X
17A4: 39 30 3A     AND  $3A30,Y
17A7: 8B 45        ANE  #$45
17A9: 45 B1        EOR  $B1
17AB: 30 A7        BMI  $1754
17AD: 8D 31 33     STA  $3331
17B0: 35 30        AND  $30,X
17B2: 30 3A        BMI  $17EE
17B4: 8E 00 E8     STX  $E800
17B7: 17 A2        SLO  $A2,X
17B9: 03 97        SLO  ($97,X)
17BB: 41 30        EOR  ($30,X)
17BD: 2C 30 3A     BIT  $3A30
17C0: 97 41        SAX  $41,Y
17C2: 31 2C        AND  ($2C),Y
17C4: 32           JAM  
17C5: 32           JAM  
17C6: 34 3A        NOP  $3A,X
17C8: 97 41        SAX  $41,Y
17CA: 32           JAM  
17CB: 2C 30 3A     BIT  $3A30
17CE: 97 41        SAX  $41,Y
17D0: 33 2C        RLA  ($2C),Y
17D2: 32           JAM  
17D3: 31 36        AND  ($36),Y
17D5: 3A           NOP  
17D6: 97 41        SAX  $41,Y
17D8: 34 2C        NOP  $2C,X
17DA: 30 3A        BMI  $1816
17DC: 97 41        SAX  $41,Y
17DE: 35 2C        AND  $2C,X
17E0: 38           SEC  
17E1: 3A           NOP  
17E2: 9E 4D 36     SHX  $364D,Y
17E5: 34 4B        NOP  $4B,X
17E7: 00           BRK  
17E8: 1B 18 A3     SLO  $A318,Y
17EB: 03 97        SLO  ($97,X)
17ED: 41 30        EOR  ($30,X)
17EF: 2C 31 32     BIT  $3231
17F2: 3A           NOP  
17F3: 97 41        SAX  $41,Y
17F5: 31 2C        AND  ($2C),Y
17F7: 32           JAM  
17F8: 35 33        AND  $33,X
17FA: 3A           NOP  
17FB: 97 41        SAX  $41,Y
17FD: 32           JAM  
17FE: 2C 30 3A     BIT  $3A30
1801: 97 41        SAX  $41,Y
1803: 33 2C        RLA  ($2C),Y
1805: 31 32        AND  ($32),Y
1807: 38           SEC  
1808: 3A           NOP  
1809: 97 41        SAX  $41,Y
180B: 34 2C        NOP  $2C,X
180D: 39 3A 97     AND  $973A,Y
1810: 41 35        EOR  ($35,X)
1812: 2C 30 3A     BIT  $3A30
1815: 9E 4D 36     SHX  $364D,Y
1818: 34 4B        NOP  $4B,X
181A: 00           BRK  
181B: 42           JAM  
181C: 18           CLC  
181D: A4 03        LDY  $03
181F: 53 B2        SRE  ($B2),Y
1821: C2 28        NOP  #$28
1823: 35 30        AND  $30,X
1825: 35 36        AND  $36,X
1827: 31 29        AND  ($29),Y
1829: 3A           NOP  
182A: 56 B2        LSR  $B2,X
182C: 33 36        RLA  ($36),Y
182E: 3A           NOP  
182F: 5A           NOP  
1830: 56 B2        LSR  $B2,X
1832: 53 3A        SRE  ($3A),Y
1834: 8D 37 3A     STA  $3A37
1837: 44 4E        NOP  $4E
1839: B2           JAM  
183A: 32           JAM  
183B: AC 53 AA     LDY  $AA53
183E: 4D AA 32     EOR  $32AA
1841: 00           BRK  
1842: 7B 18 A5     RRA  $A518,Y
1845: 03 97        SLO  ($97,X)
1847: 33 38        RLA  ($38),Y
1849: 33 33        RLA  ($33),Y
184B: 30 2C        BMI  $1879
184D: 32           JAM  
184E: 35 35        AND  $35,X
1850: 3A           NOP  
1851: 97 33        SAX  $33,Y
1853: 38           SEC  
1854: 33 34        RLA  ($34),Y
1856: 36 2C        ROL  $2C,X
1858: 32           JAM  
1859: 35 35        AND  $35,X
185B: 3A           NOP  
185C: 97 33        SAX  $33,Y
185E: 38           SEC  
185F: 33 36        RLA  ($36),Y
1861: 32           JAM  
1862: 2C 32 35     BIT  $3532
1865: 35 3A        AND  $3A,X
1867: 97 33        SAX  $33,Y
1869: 38           SEC  
186A: 37 36        RLA  $36,X
186C: 36 2C        ROL  $2C,X
186E: C2 28        NOP  #$28
1870: 33 38        RLA  ($38),Y
1872: 37 36        RLA  $36,X
1874: 36 29        ROL  $29,X
1876: AF 32 34     LAX  $3432
1879: 39 00 AF     AND  $AF00,Y
187C: 18           CLC  
187D: A6 03        LDX  $03
187F: 97 33        SAX  $33,Y
1881: 38           SEC  
1882: 33 31        RLA  ($31),Y
1884: 34 2C        NOP  $2C,X
1886: 32           JAM  
1887: 35 35        AND  $35,X
1889: 3A           NOP  
188A: 8B 28        ANE  #$28
188C: 53 B3        SRE  ($B3),Y
188E: 34 AF        NOP  $AF,X
1890: 28           PLP  
1891: 53 B2        SRE  ($B2),Y
1893: 31 B0        AND  ($B0),Y
1895: 4D B3 B1     EOR  $B1B3
1898: 33 29        RLA  ($29),Y
189A: 29 B0        AND  #$B0
189C: 28           PLP  
189D: C2 28        NOP  #$28
189F: 35 30        AND  $30,X
18A1: 35 36        AND  $36,X
18A3: 32           JAM  
18A4: 29 AF        AND  #$AF
18A6: 31 29        AND  ($29),Y
18A8: B2           JAM  
18A9: 30 A7        BMI  $1852
18AB: 39 33 38     AND  $3833,Y
18AE: 00           BRK  
18AF: E9 18        SBC  #$18
18B1: A7 03        LAX  $03
18B3: 97 33        SAX  $33,Y
18B5: 38           SEC  
18B6: 33 31        RLA  ($31),Y
18B8: 34 2C        NOP  $2C,X
18BA: 30 3A        BMI  $18F6
18BC: 97 33        SAX  $33,Y
18BE: 38           SEC  
18BF: 37 36        RLA  $36,X
18C1: 36 2C        ROL  $2C,X
18C3: C2 28        NOP  #$28
18C5: 33 38        RLA  ($38),Y
18C7: 37 36        RLA  $36,X
18C9: 36 29        ROL  $29,X
18CB: B0 36        BCS  $1903
18CD: 3A           NOP  
18CE: 97 33        SAX  $33,Y
18D0: 38           SEC  
18D1: 33 30        RLA  ($30),Y
18D3: 34 2C        NOP  $2C,X
18D5: 30 3A        BMI  $1911
18D7: 97 33        SAX  $33,Y
18D9: 38           SEC  
18DA: 37 35        RLA  $35,X
18DC: 38           SEC  
18DD: 2C 38 3A     BIT  $3A38
18E0: 97 33        SAX  $33,Y
18E2: 38           SEC  
18E3: 37 35        RLA  $35,X
18E5: 39 2C 38     AND  $382C,Y
18E8: 00           BRK  
18E9: 23 19        RLA  ($19,X)
18EB: A8           TAY  
18EC: 03 5A        SLO  ($5A,X)
18EE: B2           JAM  
18EF: B5 28        LDA  $28,X
18F1: C2 28        NOP  #$28
18F3: 35 30        AND  $30,X
18F5: 35 36        AND  $36,X
18F7: 32           JAM  
18F8: 29 AD        AND  #$AD
18FA: 33 29        RLA  ($29),Y
18FC: 3A           NOP  
18FD: 97 33        SAX  $33,Y
18FF: 38           SEC  
1900: 33 30        RLA  ($30),Y
1902: 35 2C        AND  $2C,X
1904: 5A           NOP  
1905: AA           TAX  
1906: 37 31        RLA  $31,X
1908: 3A           NOP  
1909: 97 33        SAX  $33,Y
190B: 38           SEC  
190C: 37 33        RLA  $33,X
190E: 36 2C        ROL  $2C,X
1910: 31 30        AND  ($30),Y
1912: 30 AA        BMI  $18BE
1914: 5A           NOP  
1915: 3A           NOP  
1916: 97 33        SAX  $33,Y
1918: 38           SEC  
1919: 37 33        RLA  $33,X
191B: 38           SEC  
191C: 2C 31 32     BIT  $3231
191F: 31 AA        AND  ($AA),Y
1921: 5A           NOP  
1922: 00           BRK  
1923: 3F 19 A9     RLA  $A919,X
1926: 03 44        SLO  ($44,X)
1928: 4E B2 B5     LSR  $B5B2
192B: 28           PLP  
192C: 32           JAM  
192D: AC 44 4E     LDY  $4E44
1930: AD 33 29     LDA  $2933
1933: 3A           NOP  
1934: 8B 44        ANE  #$44
1936: 4E B3 38     LSR  $38B3
1939: A7 44        LAX  $44
193B: 4E B2 38     LSR  $38B2
193E: 00           BRK  
193F: 75 19        ADC  $19,X
1941: AA           TAX  
1942: 03 56        SLO  ($56,X)
1944: B2           JAM  
1945: 33 37        RLA  ($37),Y
1947: 3A           NOP  
1948: 5A           NOP  
1949: 56 B2        LSR  $B2,X
194B: B5 28        LDA  $28,X
194D: 44 4E        NOP  $4E
194F: AD 33 29     LDA  $2933
1952: AA           TAX  
1953: 32           JAM  
1954: 3A           NOP  
1955: 8D 37 3A     STA  $3A37
1958: 56 B2        LSR  $B2,X
195A: 33 38        RLA  ($38),Y
195C: 3A           NOP  
195D: 5A           NOP  
195E: 56 B2        LSR  $B2,X
1960: B5 28        LDA  $28,X
1962: 31 36        AND  ($36),Y
1964: 30 AD        BMI  $1913
1966: 44 4E        NOP  $4E
1968: 29 3A        AND  #$3A
196A: 8D 37 3A     STA  $3A37
196D: 56 B2        LSR  $B2,X
196F: 33 39        RLA  ($39),Y
1971: 3A           NOP  
1972: 8D 37 00     STA  $0037
1975: A6 19        LDX  $19
1977: AB 03        LAX  #$03
1979: 56 B2        LSR  $B2,X
197B: 36 3A        ROL  $3A,X
197D: 5A           NOP  
197E: 56 B2        LSR  $B2,X
1980: 28           PLP  
1981: 31 30        AND  ($30),Y
1983: AB 35        LAX  #$35
1985: AC 28 53     LDY  $5328
1988: B1 32        LDA  ($32),Y
198A: 29 29        AND  #$29
198C: AC 36 30     LDY  $3036
198F: AA           TAX  
1990: 31 3A        AND  ($3A),Y
1992: 8D 37 3A     STA  $3A37
1995: 56 B2        LSR  $B2,X
1997: 32           JAM  
1998: 33 3A        RLA  ($3A),Y
199A: 5A           NOP  
199B: 56 B2        LSR  $B2,X
199D: 54 25        NOP  $25,X
199F: 28           PLP  
19A0: 53 29        SRE  ($29),Y
19A2: 3A           NOP  
19A3: 8D 37 00     STA  $0037
19A6: D9 19 AC     CMP  $AC19,Y
19A9: 03 81        SLO  ($81,X)
19AB: 49 B2        EOR  #$B2
19AD: 30 A4        BMI  $1953
19AF: 32           JAM  
19B0: 35 3A        AND  $3A,X
19B2: 97 33        SAX  $33,Y
19B4: 37 38        RLA  $38,X
19B6: 38           SEC  
19B7: 38           SEC  
19B8: AA           TAX  
19B9: 31 30        AND  ($30),Y
19BB: AA           TAX  
19BC: 31 36        AND  ($36),Y
19BE: AC 49 2C     LDY  $2C49
19C1: 32           JAM  
19C2: 35 35        AND  $35,X
19C4: 3A           NOP  
19C5: 82 3A        NOP  #$3A
19C7: 8B 4D        ANE  #$4D
19C9: B2           JAM  
19CA: 33 B0        RLA  ($B0),Y
19CC: 4D B2 34     EOR  $34B2
19CF: A7 97        LAX  $97
19D1: 33 38        RLA  ($38),Y
19D3: 33 33        RLA  ($33),Y
19D5: 30 2C        BMI  $1A03
19D7: 30 00        BMI  $19D9
19D9: FD 19 BB     SBC  $BB19,X
19DC: 03 9E        SLO  ($9E,X)
19DE: 43 41        SRE  ($41,X)
19E0: 4C 4C 3A     JMP  $3A4C
19E3: 5A           NOP  
19E4: B2           JAM  
19E5: B7 28        LAX  $28,Y
19E7: 4D 41 49     EOR  $4941
19EA: 4E 29 3A     LSR  $3A29
19ED: 8D 31 33     STA  $3331
19F0: 30 30        BMI  $1A22
19F2: 30 3A        BMI  $1A2E
19F4: 8B 5A        ANE  #$5A
19F6: B1 31        LDA  ($31),Y
19F8: 32           JAM  
19F9: 38           SEC  
19FA: A7 8E        LAX  $8E
19FC: 00           BRK  
19FD: 09 1A        ORA  #$1A
19FF: C5 03        CMP  $03
1A01: 8B 44        ANE  #$44
1A03: 4D B2 31     EOR  $31B2
1A06: A7 8E        LAX  $8E
1A08: 00           BRK  
1A09: 46 1A        LSR  $1A
1A0B: D4 03        NOP  $03,X
1A0D: 56 B2        LSR  $B2,X
1A0F: 33 3A        RLA  ($3A),Y
1A11: 8D 38 3A     STA  $3A38
1A14: 43 50        SRE  ($50,X)
1A16: B2           JAM  
1A17: 5A           NOP  
1A18: 56 3A        LSR  $3A,X
1A1A: 56 B2        LSR  $B2,X
1A1C: 34 3A        NOP  $3A,X
1A1E: 8D 38 3A     STA  $3A38
1A21: 45 4C        EOR  $4C
1A23: B2           JAM  
1A24: 5A           NOP  
1A25: 56 3A        LSR  $3A,X
1A27: 56 B2        LSR  $B2,X
1A29: 31 33        AND  ($33),Y
1A2B: 3A           NOP  
1A2C: 8D 38 3A     STA  $3A38
1A2F: 43 32        SRE  ($32,X)
1A31: B2           JAM  
1A32: 5A           NOP  
1A33: 56 3A        LSR  $3A,X
1A35: 43 46        SRE  ($46,X)
1A37: B2           JAM  
1A38: B5 28        LDA  $28,X
1A3A: 28           PLP  
1A3B: 43 32        SRE  ($32,X)
1A3D: AA           TAX  
1A3E: 32           JAM  
1A3F: 39 29 AD     AND  $AD29,Y
1A42: 33 30        RLA  ($30),Y
1A44: 29 00        AND  #$00
1A46: 74 1A        NOP  $1A,X
1A48: D5 03        CMP  $03,X
1A4A: 56 B2        LSR  $B2,X
1A4C: 31 34        AND  ($34),Y
1A4E: 3A           NOP  
1A4F: 8D 38 3A     STA  $3A38
1A52: 43 52        SRE  ($52,X)
1A54: B2           JAM  
1A55: 5A           NOP  
1A56: 56 3A        LSR  $3A,X
1A58: 56 B2        LSR  $B2,X
1A5A: 31 38        AND  ($38),Y
1A5C: 3A           NOP  
1A5D: 8D 38 3A     STA  $3A38
1A60: 45 58        EOR  $58
1A62: B2           JAM  
1A63: 5A           NOP  
1A64: 56 3A        LSR  $3A,X
1A66: 56 B2        LSR  $B2,X
1A68: 31 39        AND  ($39),Y
1A6A: 3A           NOP  
1A6B: 8D 38 3A     STA  $3A38
1A6E: 45 45        EOR  $45
1A70: B2           JAM  
1A71: 5A           NOP  
1A72: 56 00        LSR  $00,X
1A74: A1 1A        LDA  ($1A,X)
1A76: D6 03        DEC  $03,X
1A78: 56 B2        LSR  $B2,X
1A7A: 32           JAM  
1A7B: 30 3A        BMI  $1AB7
1A7D: 8D 38 3A     STA  $3A38
1A80: 46 50        LSR  $50
1A82: B2           JAM  
1A83: B5 28        LDA  $28,X
1A85: 28           PLP  
1A86: 5A           NOP  
1A87: 56 AA        LSR  $AA,X
1A89: 32           JAM  
1A8A: 39 29 AD     AND  $AD29,Y
1A8D: 33 30        RLA  ($30),Y
1A8F: 29 3A        AND  #$3A
1A91: 8D 31 33     STA  $3331
1A94: 35 30        AND  $30,X
1A96: 30 3A        BMI  $1AD2
1A98: 97 32        SAX  $32,Y
1A9A: 31 34        AND  ($34),Y
1A9C: 2C 34 3A     BIT  $3A34
1A9F: 99 00 C3     STA  $C300,Y
1AA2: 1A           NOP  
1AA3: DA           NOP  
1AA4: 03 99        SLO  ($99,X)
1AA6: A3 31        LAX  ($31,X)
1AA8: 30 29        BMI  $1AD3
1AAA: 22           JAM  
1AAB: 05 12        ORA  $12
1AAD: C8           INY  
1AAE: C9 AA        CMP  #$AA
1AB0: AB C0        LAX  #$C0
1AB2: C1 D6        CMP  ($D6,X)
1AB4: D7 A8        DCP  $A8,X
1AB6: A9 C0        LDA  #$C0
1AB8: C1 A6        CMP  ($A6,X)
1ABA: A7 D0        LAX  $D0
1ABC: D1 DC        CMP  ($DC),Y
1ABE: DD DA DB     CMP  $DBDA,X
1AC1: 22           JAM  
1AC2: 00           BRK  
1AC3: EE 1A DB     INC  $DB1A
1AC6: 03 99        SLO  ($99,X)
1AC8: A3 31        LAX  ($31,X)
1ACA: 30 29        BMI  $1AF5
1ACC: 22           JAM  
1ACD: 12           JAM  
1ACE: 28           PLP  
1ACF: 28           PLP  
1AD0: 28           PLP  
1AD1: 28           PLP  
1AD2: 28           PLP  
1AD3: 28           PLP  
1AD4: 28           PLP  
1AD5: 28           PLP  
1AD6: 28           PLP  
1AD7: 28           PLP  
1AD8: 28           PLP  
1AD9: 28           PLP  
1ADA: 28           PLP  
1ADB: 28           PLP  
1ADC: 28           PLP  
1ADD: 28           PLP  
1ADE: 28           PLP  
1ADF: 28           PLP  
1AE0: 28           PLP  
1AE1: 28           PLP  
1AE2: 90 22        BCC  $1B06
1AE4: 3A           NOP  
1AE5: 41 B2        EOR  ($B2,X)
1AE7: 39 3A 42     AND  $423A,Y
1AEA: B2           JAM  
1AEB: 31 33        AND  ($33),Y
1AED: 00           BRK  
1AEE: 30 1B        BMI  $1B0B
1AF0: DC 03 8B     NOP  $8B03,X
1AF3: 28           PLP  
1AF4: 43 46        SRE  ($46,X)
1AF6: AA           TAX  
1AF7: 43 52        SRE  ($52,X)
1AF9: AA           TAX  
1AFA: 45 58        EOR  $58
1AFC: AA           TAX  
1AFD: 45 45        EOR  $45
1AFF: AA           TAX  
1B00: 46 50        LSR  $50
1B02: 29 B2        AND  #$B2
1B04: 30 A7        BMI  $1AAD
1B06: 99 3A 99     STA  $993A,Y
1B09: A3 37        LAX  ($37,X)
1B0B: 29 22        AND  #$22
1B0D: 43 4F        SRE  ($4F,X)
1B0F: 4E 47 52     LSR  $5247
1B12: 41 54        EOR  ($54,X)
1B14: 55 4C        EOR  $4C,X
1B16: 41 54        EOR  ($54,X)
1B18: 49 4F        EOR  #$4F
1B1A: 4E 53 2C     LSR  $2C53
1B1D: 20 4E 4F     JSR  $4F4E
1B20: 20 45 52     JSR  $5245
1B23: 52           JAM  
1B24: 4F 52 53     SRE  $5352
1B27: 20 21 22     JSR  $2221
1B2A: 3A           NOP  
1B2B: 89 39        NOP  #$39
1B2D: 39 37 00     AND  $0037,Y
1B30: 50 1B        BVC  $1B4D
1B32: E0 03        CPX  #$03
1B34: 8B 43        ANE  #$43
1B36: 52           JAM  
1B37: B3 B1        LAX  ($B1),Y
1B39: 30 A7        BMI  $1AE2
1B3B: 99 A3 41     STA  $41A3,Y
1B3E: 29 43        AND  #$43
1B40: 52           JAM  
1B41: A3 42        LAX  ($42,X)
1B43: 29 22        AND  #$22
1B45: 43 52        SRE  ($52,X)
1B47: 41 53        EOR  ($53,X)
1B49: 48           PHA  
1B4A: 28           PLP  
1B4B: 45 53        EOR  $53
1B4D: 29 22        AND  #$22
1B4F: 00           BRK  
1B50: 72           JAM  
1B51: 1B E1 03     SLO  $03E1,Y
1B54: 8B 45        ANE  #$45
1B56: 58           CLI  
1B57: B3 B1        LAX  ($B1),Y
1B59: 30 A7        BMI  $1B02
1B5B: 99 A3 41     STA  $41A3,Y
1B5E: 29 45        AND  #$45
1B60: 58           CLI  
1B61: A3 42        LAX  ($42,X)
1B63: 29 22        AND  #$22
1B65: 42           JAM  
1B66: 41 44        EOR  ($44,X)
1B68: 20 45 58     JSR  $5845
1B6B: 49 54        EOR  #$54
1B6D: 28           PLP  
1B6E: 53 29        SRE  ($29),Y
1B70: 22           JAM  
1B71: 00           BRK  
1B72: 9F 1B E2     SHA  $E21B,Y
1B75: 03 8B        SLO  ($8B,X)
1B77: 45 45        EOR  $45
1B79: B3 B1        LAX  ($B1),Y
1B7B: 30 A7        BMI  $1B24
1B7D: 99 A3 41     STA  $41A3,Y
1B80: 29 45        AND  #$45
1B82: 45 A3        EOR  $A3
1B84: 42           JAM  
1B85: 29 22        AND  #$22
1B87: 45 58        EOR  $58
1B89: 49 54        EOR  #$54
1B8B: 28           PLP  
1B8C: 53 29        SRE  ($29),Y
1B8E: 20 57 49     JSR  $4957
1B91: 54 48        NOP  $48,X
1B93: 20 45 4D     JSR  $4D45
1B96: 45 52        EOR  $52
1B98: 47 45        SRE  $45
1B9A: 4E 43 59     LSR  $5943
1B9D: 22           JAM  
1B9E: 00           BRK  
1B9F: C8           INY  
1BA0: 1B E3 03     SLO  $03E3,Y
1BA3: 8B 43        ANE  #$43
1BA5: 46 B3        LSR  $B3
1BA7: B1 30        LDA  ($30),Y
1BA9: A7 99        LAX  $99
1BAB: A3 41        LAX  ($41,X)
1BAD: 29 43        AND  #$43
1BAF: 46 A3        LSR  $A3
1BB1: 42           JAM  
1BB2: 29 22        AND  #$22
1BB4: 4D 49 4E     EOR  $4E49
1BB7: 55 54        EOR  $54,X
1BB9: 45 28        EOR  $28
1BBB: 53 29        SRE  ($29),Y
1BBD: 20 43 4F     JSR  $4F43
1BC0: 4E 46 4C     LSR  $4C46
1BC3: 49 43        EOR  #$43
1BC5: 54 22        NOP  $22,X
1BC7: 00           BRK  
1BC8: F7 1B        ISB  $1B,X
1BCA: E4 03        CPX  $03
1BCC: 8B 46        ANE  #$46
1BCE: 50 B3        BVC  $1B83
1BD0: B1 30        LDA  ($30),Y
1BD2: A7 99        LAX  $99
1BD4: A3 41        LAX  ($41,X)
1BD6: 29 46        AND  #$46
1BD8: 50 A3        BVC  $1B7D
1BDA: 42           JAM  
1BDB: 29 22        AND  #$22
1BDD: 4D 49 4E     EOR  $4E49
1BE0: 55 54        EOR  $54,X
1BE2: 45 53        EOR  $53
1BE4: 28           PLP  
1BE5: 53 29        SRE  ($29),Y
1BE7: 20 46 4C     JSR  $4C46
1BEA: 49 47        EOR  #$47
1BEC: 48           PHA  
1BED: 54 20        NOP  $20,X
1BEF: 44 45        NOP  $45
1BF1: 4C 41 59     JMP  $5941
1BF4: 53 22        SRE  ($22),Y
1BF6: 00           BRK  
1BF7: 22           JAM  
1BF8: 1C E5 03     NOP  $03E5,X
1BFB: 99 3A 8B     STA  $8B3A,Y
1BFE: 43 50        SRE  ($50,X)
1C00: B3 B1        LAX  ($B1),Y
1C02: 30 A7        BMI  $1BAB
1C04: 99 A3 41     STA  $41A3,Y
1C07: 29 43        AND  #$43
1C09: 50 A3        BVC  $1BAE
1C0B: 42           JAM  
1C0C: 29 22        AND  #$22
1C0E: 46 4C        LSR  $4C
1C10: 49 47        EOR  #$47
1C12: 48           PHA  
1C13: 54 20        NOP  $20,X
1C15: 43 4F        SRE  ($4F,X)
1C17: 4D 50 4C     EOR  $4C50
1C1A: 45 54        EOR  $54
1C1C: 49 4F        EOR  #$4F
1C1E: 4E 53 22     LSR  $2253
1C21: 00           BRK  
1C22: 4B 1C        ALR  #$1C
1C24: E6 03        INC  $03
1C26: 8B 45        ANE  #$45
1C28: 4C B3 B1     JMP  $B1B3
1C2B: 30 A7        BMI  $1BD4
1C2D: 99 A3 41     STA  $41A3,Y
1C30: 29 45        AND  #$45
1C32: 4C A3 42     JMP  $42A3
1C35: 29 22        AND  #$22
1C37: 45 4D        EOR  $4D
1C39: 45 52        EOR  $52
1C3B: 47 45        SRE  $45
1C3D: 4E 43 59     LSR  $5943
1C40: 20 4C 41     JSR  $414C
1C43: 4E 44 49     LSR  $4944
1C46: 4E 47 53     LSR  $5347
1C49: 22           JAM  
1C4A: 00           BRK  
1C4B: 53 1C        SRE  ($1C),Y
1C4D: E7 03        ISB  $03
1C4F: 99 3A 8E     STA  $8E3A,Y
1C52: 00           BRK  
1C53: 5E 1C 28     LSR  $281C,X
1C56: 23 52        RLA  ($52,X)
1C58: 52           JAM  
1C59: B2           JAM  
1C5A: 32           JAM  
1C5B: 35 35        AND  $35,X
1C5D: 00           BRK  
1C5E: 69 1C        ADC  #$1C
1C60: 2D 23 8D     AND  $8D23
1C63: 31 36        AND  ($36),Y
1C65: 35 32        AND  $32,X
1C67: 30 00        BMI  $1C69
1C69: 9D 1C 32     STA  $321C,X
1C6C: 23 97        RLA  ($97,X)
1C6E: 41 30        EOR  ($30,X)
1C70: 2C 30 3A     BIT  $3A30
1C73: 97 41        SAX  $41,Y
1C75: 31 2C        AND  ($2C),Y
1C77: A5 4C        LDA  $4C
1C79: 42           JAM  
1C7A: 28           PLP  
1C7B: 42           JAM  
1C7C: 46 29        LSR  $29
1C7E: 3A           NOP  
1C7F: 97 41        SAX  $41,Y
1C81: 32           JAM  
1C82: 2C 42 46     BIT  $4642
1C85: AD 4B 50     LDA  $504B
1C88: 3A           NOP  
1C89: 97 41        SAX  $41,Y
1C8B: 34 2C        NOP  $2C,X
1C8D: 32           JAM  
1C8E: 31 33        AND  ($33),Y
1C90: 3A           NOP  
1C91: 97 41        SAX  $41,Y
1C93: 35 2C        AND  $2C,X
1C95: 32           JAM  
1C96: 35 35        AND  $35,X
1C98: 3A           NOP  
1C99: 9E 4B 45     SHX  $454B,Y
1C9C: 00           BRK  
1C9D: C0 1C        CPY  #$1C
1C9F: 3C 23 9F     NOP  $9F23,X
1CA2: 31 35        AND  ($35),Y
1CA4: 2C 38 2C     BIT  $2C38
1CA7: 31 35        AND  ($35),Y
1CA9: 3A           NOP  
1CAA: 84 31        STY  $31
1CAC: 35 2C        AND  $2C,X
1CAE: 45 45        EOR  $45
1CB0: 3A           NOP  
1CB1: 8B 45        ANE  #$45
1CB3: 45 B1        EOR  $B1
1CB5: 30 A7        BMI  $1C5E
1CB7: 98           TYA  
1CB8: 31 35        AND  ($35),Y
1CBA: 2C 22 49     BIT  $4922
1CBD: 30 22        BMI  $1CE1
1CBF: 00           BRK  
1CC0: CA           DEX  
1CC1: 1C 3D 23     NOP  $233D,X
1CC4: A0 31        LDY  #$31
1CC6: 35 3A        AND  $3A,X
1CC8: 8E 00 D9     STX  $D900
1CCB: 1C 1C 25     NOP  $251C,X
1CCE: 52           JAM  
1CCF: 52           JAM  
1CD0: B2           JAM  
1CD1: 30 3A        BMI  $1D0D
1CD3: 89 39        NOP  #$39
1CD5: 30 30        BMI  $1D07
1CD7: 35 00        AND  $00,X
1CD9: F1 1C        SBC  ($1C),Y
1CDB: C8           INY  
1CDC: 32           JAM  
1CDD: 97 35        SAX  $35,Y
1CDF: 33 32        RLA  ($32),Y
1CE1: 36 35        ROL  $35,X
1CE3: 2C C2 28     BIT  $28C2
1CE6: 35 33        AND  $33,X
1CE8: 32           JAM  
1CE9: 36 35        ROL  $35,X
1CEB: 29 AF        AND  #$AF
1CED: 32           JAM  
1CEE: 33 39        RLA  ($39),Y
1CF0: 00           BRK  
1CF1: 19 1D C9     ORA  $C91D,Y
1CF4: 32           JAM  
1CF5: 97 35        SAX  $35,Y
1CF7: 33 32        RLA  ($32),Y
1CF9: 36 39        ROL  $39,X
1CFB: 2C 30 3A     BIT  $3A30
1CFE: 97 35        SAX  $35,Y
1D00: 33 32        RLA  ($32),Y
1D02: 38           SEC  
1D03: 30 2C        BMI  $1D31
1D05: 31 32        AND  ($32),Y
1D07: 3A           NOP  
1D08: 97 35        SAX  $35,Y
1D0A: 33 32        RLA  ($32),Y
1D0C: 38           SEC  
1D0D: 31 2C        AND  ($2C),Y
1D0F: 31 32        AND  ($32),Y
1D11: 3A           NOP  
1D12: 97 31        SAX  $31,Y
1D14: 39 38 2C     AND  $2C38,Y
1D17: 30 00        BMI  $1D19
1D19: 4A           LSR  A
1D1A: 1D CD 32     ORA  $32CD,X
1D1D: 97 41        SAX  $41,Y
1D1F: 30 2C        BMI  $1D4D
1D21: 30 3A        BMI  $1D5D
1D23: 97 41        SAX  $41,Y
1D25: 31 2C        AND  ($2C),Y
1D27: 32           JAM  
1D28: 30 38        BMI  $1D62
1D2A: 3A           NOP  
1D2B: 97 41        SAX  $41,Y
1D2D: 32           JAM  
1D2E: 2C 30 3A     BIT  $3A30
1D31: 97 41        SAX  $41,Y
1D33: 33 2C        RLA  ($2C),Y
1D35: 39 36 3A     AND  $3A36,Y
1D38: 97 41        SAX  $41,Y
1D3A: 34 2C        NOP  $2C,X
1D3C: 30 3A        BMI  $1D78
1D3E: 97 41        SAX  $41,Y
1D40: 35 2C        AND  $2C,X
1D42: 38           SEC  
1D43: 3A           NOP  
1D44: 9E 4D 36     SHX  $364D,Y
1D47: 34 4B        NOP  $4B,X
1D49: 00           BRK  
1D4A: 80 1D        NOP  #$1D
1D4C: D2           JAM  
1D4D: 32           JAM  
1D4E: 97 36        SAX  $36,Y
1D50: 34 38        NOP  $38,X
1D52: 2C 37 36     BIT  $3637
1D55: 3A           NOP  
1D56: 97 35        SAX  $35,Y
1D58: 36 33        ROL  $33,X
1D5A: 37 38        RLA  $38,X
1D5C: 2C C2 28     BIT  $28C2
1D5F: 35 36        AND  $36,X
1D61: 33 37        RLA  ($37),Y
1D63: 38           SEC  
1D64: 29 B0        AND  #$B0
1D66: 33 3A        RLA  ($3A),Y
1D68: 97 35        SAX  $35,Y
1D6A: 36 35        ROL  $35,X
1D6C: 37 36        RLA  $36,X
1D6E: 2C 28 C2     BIT  $C228
1D71: 28           PLP  
1D72: 35 36        AND  $36,X
1D74: 35 37        AND  $37,X
1D76: 36 29        ROL  $29,X
1D78: AF 32 35     LAX  $3532
1D7B: 32           JAM  
1D7C: 29 B0        AND  #$B0
1D7E: 32           JAM  
1D7F: 00           BRK  
1D80: A2 1D        LDX  #$1D
1D82: D7 32        DCP  $32,X
1D84: 99 22 93     STA  $9322,Y
1D87: 22           JAM  
1D88: 3B 3A 97     RLA  $973A,Y
1D8B: 35 33        AND  $33,X
1D8D: 32           JAM  
1D8E: 37 30        RLA  $30,X
1D90: 2C 32 30     BIT  $3032
1D93: 30 3A        BMI  $1DCF
1D95: 97 35        SAX  $35,Y
1D97: 33 32        RLA  ($32),Y
1D99: 36 35        ROL  $35,X
1D9B: 2C 31 35     BIT  $3531
1D9E: 35 3A        AND  $3A,X
1DA0: 8E 00 D4     STX  $D400
1DA3: 1D BC 34     ORA  $34BC,X
1DA6: 99 22 93     STA  $9322,Y
1DA9: 1F 20 20     SLO  $2020,X
1DAC: 20 12 29     JSR  $2912
1DAF: 28           PLP  
1DB0: 28           PLP  
1DB1: 28           PLP  
1DB2: 28           PLP  
1DB3: 28           PLP  
1DB4: 28           PLP  
1DB5: 28           PLP  
1DB6: 28           PLP  
1DB7: 28           PLP  
1DB8: 28           PLP  
1DB9: 28           PLP  
1DBA: 28           PLP  
1DBB: 28           PLP  
1DBC: 28           PLP  
1DBD: 28           PLP  
1DBE: 28           PLP  
1DBF: 28           PLP  
1DC0: 28           PLP  
1DC1: 28           PLP  
1DC2: 28           PLP  
1DC3: 28           PLP  
1DC4: 28           PLP  
1DC5: 28           PLP  
1DC6: 28           PLP  
1DC7: 28           PLP  
1DC8: 28           PLP  
1DC9: 28           PLP  
1DCA: 28           PLP  
1DCB: 28           PLP  
1DCC: 28           PLP  
1DCD: 28           PLP  
1DCE: 28           PLP  
1DCF: 28           PLP  
1DD0: 2A           ROL  A
1DD1: 92           JAM  
1DD2: 22           JAM  
1DD3: 00           BRK  
1DD4: 06 1E        ASL  $1E
1DD6: C1 34        CMP  ($34,X)
1DD8: 99 22 20     STA  $2022,Y
1DDB: 20 20 12     JSR  $1220
1DDE: 38           SEC  
1DDF: 2D 40 41     AND  $4140
1DE2: 42           JAM  
1DE3: 43 44        SRE  ($44,X)
1DE5: 45 44        EOR  $44
1DE7: 45 42        EOR  $42
1DE9: 43 46        SRE  ($46,X)
1DEB: 47 48        SRE  $48
1DED: 49 92        EOR  #$92
1DEF: 20 12 4A     JSR  $4A12
1DF2: 4B 4C        ALR  #$4C
1DF4: 4D 4C 4D     EOR  $4D4C
1DF7: 4E 4F 24     LSR  $244F
1DFA: 21 4A        AND  ($4A,X)
1DFC: 4B 24        ALR  #$24
1DFE: 25 26        AND  $26
1E00: 27 2D        RLA  $2D
1E02: 38           SEC  
1E03: 92           JAM  
1E04: 22           JAM  
1E05: 00           BRK  
1E06: 38           SEC  
1E07: 1E C2 34     ASL  $34C2,X
1E0A: 99 22 20     STA  $2022,Y
1E0D: 20 20 12     JSR  $1220
1E10: 38           SEC  
1E11: 3D 50 51     AND  $5150,X
1E14: 52           JAM  
1E15: 53 54        SRE  ($54),Y
1E17: 55 54        EOR  $54,X
1E19: 55 52        EOR  $52,X
1E1B: 53 56        SRE  ($56),Y
1E1D: 57 58        SRE  $58,X
1E1F: 59 92 20     EOR  $2092,Y
1E22: 12           JAM  
1E23: 5A           NOP  
1E24: 5B 5C 5D     SRE  $5D5C,Y
1E27: 5C 5D 5E     NOP  $5E5D,X
1E2A: 5F 30 31     SRE  $3130,X
1E2D: 5A           NOP  
1E2E: 5B 34 35     SRE  $3534,Y
1E31: 36 37        ROL  $37,X
1E33: 3D 38 92     AND  $9238,X
1E36: 22           JAM  
1E37: 00           BRK  
1E38: 6A           ROR  A
1E39: 1E C3 34     ASL  $34C3,X
1E3C: 99 22 20     STA  $2022,Y
1E3F: 20 20 12     JSR  $1220
1E42: 39 28 28     AND  $2828,Y
1E45: 28           PLP  
1E46: 28           PLP  
1E47: 28           PLP  
1E48: 28           PLP  
1E49: 28           PLP  
1E4A: 28           PLP  
1E4B: 28           PLP  
1E4C: 28           PLP  
1E4D: 28           PLP  
1E4E: 28           PLP  
1E4F: 28           PLP  
1E50: 28           PLP  
1E51: 28           PLP  
1E52: 28           PLP  
1E53: 28           PLP  
1E54: 28           PLP  
1E55: 28           PLP  
1E56: 28           PLP  
1E57: 28           PLP  
1E58: 28           PLP  
1E59: 28           PLP  
1E5A: 28           PLP  
1E5B: 28           PLP  
1E5C: 28           PLP  
1E5D: 28           PLP  
1E5E: 28           PLP  
1E5F: 28           PLP  
1E60: 28           PLP  
1E61: 28           PLP  
1E62: 28           PLP  
1E63: 28           PLP  
1E64: 3A           NOP  
1E65: 92           JAM  
1E66: 22           JAM  
1E67: 3A           NOP  
1E68: 8E 00 93     STX  $9300
1E6B: 1E 88 40     ASL  $4088,X
1E6E: 81 49        STA  ($49,X)
1E70: B2           JAM  
1E71: 30 A4        BMI  $1E17
1E73: C3 28        DCP  ($28,X)
1E75: 46 24        LSR  $24
1E77: 29 AB        AND  #$AB
1E79: 31 3A        AND  ($3A),Y
1E7B: 97 38        SAX  $38,Y
1E7D: 33 30        RLA  ($30),Y
1E7F: AA           TAX  
1E80: 49 2C        EOR  #$2C
1E82: C6 28        DEC  $28
1E84: CA           DEX  
1E85: 28           PLP  
1E86: 46 24        LSR  $24
1E88: 2C 49 AA     BIT  $AA49
1E8B: 31 2C        AND  ($2C),Y
1E8D: 31 29        AND  ($29),Y
1E8F: 29 3A        AND  #$3A
1E91: 82 00        NOP  #$00
1E93: BE 1E 8E     LDX  $8E1E,Y
1E96: 40           RTI  
1E97: 97 41        SAX  $41,Y
1E99: 30 2C        BMI  $1EC7
1E9B: 30 3A        BMI  $1ED7
1E9D: 97 41        SAX  $41,Y
1E9F: 31 2C        AND  ($2C),Y
1EA1: 38           SEC  
1EA2: 3A           NOP  
1EA3: 97 41        SAX  $41,Y
1EA5: 32           JAM  
1EA6: 2C 52 52     BIT  $5252
1EA9: 3A           NOP  
1EAA: 97 41        SAX  $41,Y
1EAC: 34 2C        NOP  $2C,X
1EAE: 31 38        AND  ($38),Y
1EB0: 36 3A        ROL  $3A,X
1EB2: 97 41        SAX  $41,Y
1EB4: 35 2C        AND  $2C,X
1EB6: 32           JAM  
1EB7: 35 35        AND  $35,X
1EB9: 3A           NOP  
1EBA: 9E 4B 45     SHX  $454B,Y
1EBD: 00           BRK  
1EBE: EF 1E 90     ISB  $901E
1EC1: 40           RTI  
1EC2: 97 41        SAX  $41,Y
1EC4: 30 2C        BMI  $1EF2
1EC6: C3 28        DCP  ($28,X)
1EC8: 46 24        LSR  $24
1ECA: 29 3A        AND  #$3A
1ECC: 97 41        SAX  $41,Y
1ECE: 31 2C        AND  ($2C),Y
1ED0: 36 32        ROL  $32,X
1ED2: 3A           NOP  
1ED3: 97 41        SAX  $41,Y
1ED5: 32           JAM  
1ED6: 2C 33 3A     BIT  $3A33
1ED9: 97 41        SAX  $41,Y
1EDB: 34 2C        NOP  $2C,X
1EDD: 31 38        AND  ($38),Y
1EDF: 39 3A 97     AND  $973A,Y
1EE2: 41 35        EOR  ($35,X)
1EE4: 2C 32 35     BIT  $3532
1EE7: 35 3A        AND  $3A,X
1EE9: 9E 4B 45     SHX  $454B,Y
1EEC: 3A           NOP  
1EED: 8E 00 22     STX  $2200
1EF0: 1F 68 42     SLO  $4268,X
1EF3: 41 24        EOR  ($24,X)
1EF5: B2           JAM  
1EF6: 22           JAM  
1EF7: 4D 2D 45     EOR  $452D
1EFA: 05 02        ORA  $02
1EFC: AE 0C 1C     LDX  $1C0C
1EFF: A2 CC        LDX  #$CC
1F01: 8E 0C 1C     STX  $1C0C
1F04: A2 FF        LDX  #$FF
1F06: 8E 03 1C     STX  $1C03
1F09: A2 55        LDX  #$55
1F0B: 8E 01 1C     STX  $1C01
1F0E: A9 29        LDA  #$29
1F10: 85 08        STA  $08
1F12: A9 80        LDA  #$80
1F14: 85 01        STA  $01
1F16: A9 01        LDA  #$01
1F18: 85 08        STA  $08
1F1A: A9 80        LDA  #$80
1F1C: 85 01        STA  $01
1F1E: D0 E4        BNE  $1F04
1F20: 22           JAM  
1F21: 00           BRK  
1F22: 31 1F        AND  ($1F),Y
1F24: 69 42        ADC  #$42
1F26: 9F 37 2C     SHA  $2C37,Y
1F29: 38           SEC  
1F2A: 2C 31 35     BIT  $3531
1F2D: 2C 41 24     BIT  $2441
1F30: 00           BRK  
1F31: 47 1F        SRE  $1F
1F33: 20 4E 5A     JSR  $5A4E
1F36: B2           JAM  
1F37: 28           PLP  
1F38: C2 28        NOP  #$28
1F3A: 35 33        AND  $33,X
1F3C: 32           JAM  
1F3D: 36 36        ROL  $36,X
1F3F: 29 AF        AND  #$AF
1F41: 31 35        AND  ($35),Y
1F43: 29 AA        AND  #$AA
1F45: 31 00        AND  ($00),Y
1F47: 81 1F        STA  ($1F,X)
1F49: 22           JAM  
1F4A: 4E 99 22     LSR  $2299
1F4D: 93 90        SHA  ($90),Y
1F4F: 22           JAM  
1F50: 3A           NOP  
1F51: 97 32        SAX  $32,Y
1F53: 31 34        AND  ($34),Y
1F55: 2C 31 30     BIT  $3031
1F58: 3A           NOP  
1F59: 99 3A 99     STA  $993A,Y
1F5C: 22           JAM  
1F5D: 20 20 20     JSR  $2020
1F60: 20 20 45     JSR  $4520
1F63: 4E 54 45     LSR  $4554
1F66: 52           JAM  
1F67: 20 43 4F     JSR  $4F43
1F6A: 4D 50 55     EOR  $5550
1F6D: 54 45        NOP  $45,X
1F6F: 52           JAM  
1F70: 20 41 43     JSR  $4341
1F73: 43 45        SRE  ($45,X)
1F75: 53 53        SRE  ($53),Y
1F77: 20 43 4F     JSR  $4F43
1F7A: 44 45        NOP  $45
1F7C: 22           JAM  
1F7D: 5A           NOP  
1F7E: 3A           NOP  
1F7F: 99 00 A0     STA  $A000,Y
1F82: 1F 23 4E     SLO  $4E23,X
1F85: 97 32        SAX  $32,Y
1F87: 31 31        AND  ($31),Y
1F89: 2C 31 38     BIT  $3831
1F8C: 3A           NOP  
1F8D: 85 46        STA  $46
1F8F: 24 3A        BIT  $3A
1F91: 8B C3        ANE  #$C3
1F93: 28           PLP  
1F94: 46 24        LSR  $24
1F96: 29 B3        AND  #$B3
1F98: 33 A7        RLA  ($A7),Y
1F9A: 32           JAM  
1F9B: 30 30        BMI  $1FCD
1F9D: 30 36        BMI  $1FD5
1F9F: 00           BRK  
1FA0: D5 1F        CMP  $1F,X
1FA2: 24 4E        BIT  $4E
1FA4: 51 51        EOR  ($51),Y
1FA6: B2           JAM  
1FA7: 31 3A        AND  ($3A),Y
1FA9: 81 49        STA  ($49,X)
1FAB: B2           JAM  
1FAC: 31 A4        AND  ($A4),Y
1FAE: C3 28        DCP  ($28,X)
1FB0: 46 24        LSR  $24
1FB2: 29 3A        AND  #$3A
1FB4: 51 51        EOR  ($51),Y
1FB6: B2           JAM  
1FB7: 28           PLP  
1FB8: 51 51        EOR  ($51),Y
1FBA: AA           TAX  
1FBB: 28           PLP  
1FBC: C6 28        DEC  $28
1FBE: CA           DEX  
1FBF: 28           PLP  
1FC0: 46 24        LSR  $24
1FC2: 2C 49 2C     BIT  $2C49
1FC5: 31 29        AND  ($29),Y
1FC7: 29 AA        AND  #$AA
1FC9: 49 29        EOR  #$29
1FCB: AF 31 35     LAX  $3531
1FCE: 29 AA        AND  #$AA
1FD0: 31 3A        AND  ($3A),Y
1FD2: 82 49        NOP  #$49
1FD4: 00           BRK  
1FD5: EA           NOP  
1FD6: 1F 25 4E     SLO  $4E25,X
1FD9: 8B 28        ANE  #$28
1FDB: 51 51        EOR  ($51),Y
1FDD: AF 31 35     LAX  $3531
1FE0: 29 AA        AND  #$AA
1FE2: 31 B2        AND  ($B2),Y
1FE4: 5A           NOP  
1FE5: A7 35        LAX  $35
1FE7: 39 39 00     AND  $0039,Y
1FEA: 1C 20 26     NOP  $2620,X
1FED: 4E 51 51     LSR  $5151
1FF0: B2           JAM  
1FF1: 30 3A        BMI  $202D
1FF3: 99 3A 99     STA  $993A,Y
1FF6: A3 31        LAX  ($31,X)
1FF8: 32           JAM  
1FF9: 29 22        AND  #$22
1FFB: 41 43        EOR  ($43,X)
1FFD: 43 45        SRE  ($45,X)
1FFF: 53 53        SRE  ($53),Y
2001: 20 44 45     JSR  $4544
2004: 4E 49 45     LSR  $4549
2007: 44 21        NOP  $21
2009: 22           JAM  
200A: 3A           NOP  
200B: 81 49        STA  ($49,X)
200D: B2           JAM  
200E: 30 A4        BMI  $1FB4
2010: 31 35        AND  ($35),Y
2012: 30 30        BMI  $2044
2014: 3A           NOP  
2015: 82 3A        NOP  #$3A
2017: 89 32        NOP  #$32
2019: 35 30        AND  $30,X
201B: 00           BRK  
201C: 00           BRK  
201D: 00           BRK  
201E: 30 00        BMI  $2020
2020: 20 00 00     JSR  $0000
2023: 00           BRK  
2024: 00           BRK  
2025: 00           BRK  
2026: 00           BRK  
2027: 80 00        NOP  #$00
2029: 00           BRK  
202A: 00           BRK  
202B: 00           BRK  
202C: 00           BRK  
202D: 00           BRK  
202E: 04 00        NOP  $00
2030: 00           BRK  
2031: 37 BF        RLA  $BF,X
2033: FE F7 FF     INC  $FFF7,X
2036: F7 F7        ISB  $F7,X
2038: F7 00        ISB  $00,X
203A: E7 37        ISB  $37
203C: 07 07        SLO  $07
203E: 00           BRK  
203F: 93 B7        SHA  ($B7),Y
2041: 03 43        SLO  ($43,X)
2043: 02           JAM  
2044: A7 01        LAX  $01
2046: 77 FF        RRA  $FF,X
2048: 37 25        RLA  $25,X
204A: 77 F7        RRA  $F7,X
204C: E7 F7        ISB  $F7
204E: 77 F7        RRA  $F7,X
2050: 77 23        RRA  $23,X
2052: F5 77        SBC  $77,X
2054: 77 77        RRA  $77,X
2056: 77 F7        RRA  $F7,X
2058: 97 37        SAX  $37,Y
205A: EF F7 77     ISB  $77F7
205D: E7 B7        ISB  $B7
205F: 27 77        RLA  $77
2061: 67 A7        RRA  $A7
2063: 03 F7        SLO  ($F7,X)
2065: F7 3F        ISB  $3F,X
2067: 4C 88 98     JMP  $9888
206A: 88           DEY  
206B: 08           PHP  
206C: 8C EC FF     STY  $FFEC
206F: DB B8 FD     DCP  $FDB8,Y
2072: 00           BRK  
2073: 00           BRK  
2074: 00           BRK  
2075: 00           BRK  
2076: 00           BRK  
2077: 00           BRK  
2078: 00           BRK  
2079: 00           BRK  
207A: 00           BRK  
207B: 00           BRK  
207C: 00           BRK  
207D: 00           BRK  
207E: 00           BRK  
207F: 00           BRK  
2080: 00           BRK  
2081: 00           BRK  
2082: 00           BRK  
2083: 00           BRK  
2084: 00           BRK  
2085: 00           BRK  
2086: 00           BRK  
2087: 00           BRK  
2088: 00           BRK  
2089: 00           BRK  
208A: 00           BRK  
208B: 00           BRK  
208C: 00           BRK  
208D: 00           BRK  
208E: 00           BRK  
208F: 00           BRK  
2090: 00           BRK  
2091: 00           BRK  
2092: 00           BRK  
2093: 00           BRK  
2094: 00           BRK  
2095: 00           BRK  
2096: 00           BRK  
2097: 00           BRK  
2098: 00           BRK  
2099: 00           BRK  
209A: 00           BRK  
209B: 00           BRK  
209C: 00           BRK  
209D: 00           BRK  
209E: 00           BRK  
209F: 00           BRK  
20A0: 00           BRK  
20A1: 00           BRK  
20A2: 00           BRK  
20A3: 00           BRK  
20A4: 00           BRK  
20A5: 00           BRK  
20A6: 00           BRK  
20A7: 00           BRK  
20A8: 00           BRK  
20A9: 00           BRK  
20AA: 00           BRK  
20AB: 00           BRK  
20AC: 00           BRK  
20AD: 00           BRK  
20AE: 00           BRK  
20AF: 00           BRK  
20B0: 00           BRK  
20B1: 00           BRK  
20B2: 00           BRK  
20B3: 00           BRK  
20B4: 00           BRK  
20B5: 00           BRK  
20B6: 00           BRK  
20B7: 00           BRK  
20B8: 00           BRK  
20B9: 00           BRK  
20BA: 00           BRK  
20BB: 00           BRK  
20BC: 00           BRK  
20BD: 00           BRK  
20BE: 00           BRK  
20BF: 00           BRK  
20C0: 00           BRK  
20C1: 00           BRK  
20C2: 00           BRK  
20C3: 00           BRK  
20C4: 00           BRK  
20C5: 00           BRK  
20C6: 00           BRK  
20C7: 00           BRK  
20C8: 00           BRK  
20C9: 00           BRK  
20CA: 00           BRK  
20CB: 00           BRK  
20CC: 00           BRK  
20CD: 00           BRK  
20CE: 00           BRK  
20CF: 00           BRK  
20D0: 00           BRK  
20D1: 00           BRK  
20D2: 00           BRK  
20D3: 00           BRK  
20D4: 00           BRK  
20D5: 00           BRK  
20D6: 00           BRK  
20D7: 00           BRK  
20D8: 00           BRK  
20D9: FF FF FF     ISB  $FFFF,X
20DC: FF FF FF     ISB  $FFFF,X
20DF: FF FF FF     ISB  $FFFF,X
20E2: FF FF FF     ISB  $FFFF,X
20E5: FF FF FF     ISB  $FFFF,X
20E8: FF FF FF     ISB  $FFFF,X
20EB: FF FF FF     ISB  $FFFF,X
20EE: FF FF FF     ISB  $FFFF,X
20F1: FF FF FF     ISB  $FFFF,X
20F4: FF FF FF     ISB  $FFFF,X
20F7: FF FF FF     ISB  $FFFF,X
20FA: FF FF FF     ISB  $FFFF,X
20FD: FF FF FF     ISB  $FFFF,X
2100: FF FF FF     ISB  $FFFF,X
2103: FF FF FF     ISB  $FFFF,X
2106: FF FF FF     ISB  $FFFF,X
2109: FF FF FF     ISB  $FFFF,X
210C: FF FF FF     ISB  $FFFF,X
210F: FF FF FF     ISB  $FFFF,X
2112: FF FF FF     ISB  $FFFF,X
2115: FF FF FF     ISB  $FFFF,X
2118: FF FF FF     ISB  $FFFF,X
211B: FF FF FF     ISB  $FFFF,X
211E: FF FF FF     ISB  $FFFF,X
2121: FF FF FF     ISB  $FFFF,X
2124: FF FF FF     ISB  $FFFF,X
2127: FF FF 00     ISB  $00FF,X
212A: 00           BRK  
212B: FF FF 00     ISB  $00FF,X
212E: 00           BRK  
212F: FF FF 00     ISB  $00FF,X
2132: 00           BRK  
2133: FF FF 00     ISB  $00FF,X
2136: 00           BRK  
2137: FF FF 00     ISB  $00FF,X
213A: 00           BRK  
213B: FF FF 00     ISB  $00FF,X
213E: 00           BRK  
213F: FF FF 00     ISB  $00FF,X
2142: 00           BRK  
2143: FF FF 00     ISB  $00FF,X
2146: 00           BRK  
2147: FF FF 00     ISB  $00FF,X
214A: 00           BRK  
214B: FF FF 00     ISB  $00FF,X
214E: 00           BRK  
214F: FF FF 00     ISB  $00FF,X
2152: 00           BRK  
2153: FF FF 00     ISB  $00FF,X
2156: 00           BRK  
2157: FF FF 00     ISB  $00FF,X
215A: 00           BRK  
215B: FF FF 00     ISB  $00FF,X
215E: 00           BRK  
215F: FF FF 00     ISB  $00FF,X
2162: 00           BRK  
2163: FF FF 00     ISB  $00FF,X
2166: 00           BRK  
2167: FF FF 00     ISB  $00FF,X
216A: 00           BRK  
216B: FF FF 00     ISB  $00FF,X
216E: 00           BRK  
216F: FF FF 00     ISB  $00FF,X
2172: 00           BRK  
2173: FF FF 00     ISB  $00FF,X
2176: 00           BRK  
2177: FF FF 00     ISB  $00FF,X
217A: 00           BRK  
217B: FF FF 00     ISB  $00FF,X
217E: 00           BRK  
217F: FF FF 00     ISB  $00FF,X
2182: 00           BRK  
2183: FF FF 00     ISB  $00FF,X
2186: 00           BRK  
2187: FF FF 00     ISB  $00FF,X
218A: 00           BRK  
218B: FF FF 00     ISB  $00FF,X
218E: 00           BRK  
218F: FF FF 00     ISB  $00FF,X
2192: 00           BRK  
2193: FF FF 00     ISB  $00FF,X
2196: 00           BRK  
2197: FF          .BYTE $FF
