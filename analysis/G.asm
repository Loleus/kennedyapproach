0801: 2A           ROL  A
0802: 08           PHP  
0803: 00           BRK  
0804: 00           BRK  
0805: 8F 20 50     SAX  $5020
0808: 4C 45 41     JMP  $4145
080B: 53 45        SRE  ($45),Y
080D: 20 44 4F     JSR  $4F44
0810: 4E 27 54     LSR  $5427
0813: 20 53 54     JSR  $5453
0816: 45 41        EOR  $41
0818: 4C 20 54     JMP  $5420
081B: 48           PHA  
081C: 49 53        EOR  #$53
081E: 20 50 52     JSR  $5250
0821: 4F 47 52     SRE  $5247
0824: 41 4D        EOR  ($4D,X)
0826: 20 21 CC     JSR  $CC21
0829: 00           BRK  
082A: 62           JAM  
082B: 08           PHP  
082C: 01 00        ORA  ($00,X)
082E: 97 35        SAX  $35,Y
0830: 32           JAM  
0831: 2C 33 35     BIT  $3533
0834: 3A           NOP  
0835: 97 35        SAX  $35,Y
0837: 36 2C        ROL  $2C,X
0839: 33 35        RLA  ($35),Y
083B: 3A           NOP  
083C: 97 38        SAX  $38,Y
083E: 30 38        BMI  $0878
0840: 2C 32 33     BIT  $3332
0843: 34 3A        NOP  $3A,X
0845: 97 37        SAX  $37,Y
0847: 39 32 2C     AND  $2C32,Y
084A: 31 39        AND  ($39),Y
084C: 33 3A        RLA  ($3A),Y
084E: 8B 53        ANE  #$53
0850: 46 B2        LSR  $B2
0852: 30 A7        BMI  $07FB
0854: 53 46        SRE  ($46),Y
0856: B2           JAM  
0857: 31 3A        AND  ($3A),Y
0859: 93 22        SHA  ($22),Y
085B: 49 22        EOR  #$22
085D: 2C 38 2C     BIT  $2C38
0860: 31 00        AND  ($00),Y
0862: 9B 08 02     SHS  $0208,Y
0865: 00           BRK  
0866: 97 36        SAX  $36,Y
0868: 34 38        NOP  $38,X
086A: 2C 31 3A     BIT  $3A31
086D: 97 36        SAX  $36,Y
086F: 35 37        AND  $37,X
0871: 2C 31 32     BIT  $3231
0874: 38           SEC  
0875: 3A           NOP  
0876: 97 34        SAX  $34,Y
0878: 36 2C        ROL  $2C,X
087A: 33 32        RLA  ($32),Y
087C: 3A           NOP  
087D: 97 34        SAX  $34,Y
087F: 38           SEC  
0880: 2C 33 32     BIT  $3233
0883: 3A           NOP  
0884: 97 35        SAX  $35,Y
0886: 30 2C        BMI  $08B4
0888: 33 32        RLA  ($32),Y
088A: 3A           NOP  
088B: 9C 3A 8D     SHY  $8D3A,X
088E: 31 39        AND  ($39),Y
0890: 30 30        BMI  $08C2
0892: 30 3A        BMI  $08CE
0894: 89 31        NOP  #$31
0896: 34 35        NOP  $35,X
0898: 30 30        BMI  $08CA
089A: 00           BRK  
089B: A6 08        LDX  $08
089D: 03 00        SLO  ($00,X)
089F: 8D 31 35     STA  $3531
08A2: 30 30        BMI  $08D4
08A4: 30 00        BMI  $08A6
08A6: B1 08        LDA  ($08),Y
08A8: 28           PLP  
08A9: 23 52        RLA  ($52,X)
08AB: 52           JAM  
08AC: B2           JAM  
08AD: 32           JAM  
08AE: 35 35        AND  $35,X
08B0: 00           BRK  
08B1: BC 08 2D     LDY  $2D08,X
08B4: 23 8D        RLA  ($8D,X)
08B6: 31 39        AND  ($39),Y
08B8: 35 32        AND  $32,X
08BA: 30 00        BMI  $08BC
08BC: F3 08        ISB  ($08),Y
08BE: 32           JAM  
08BF: 23 97        RLA  ($97,X)
08C1: 41 30        EOR  ($30,X)
08C3: 2C 30 3A     BIT  $3A30
08C6: 97 41        SAX  $41,Y
08C8: 31 2C        AND  ($2C),Y
08CA: A5 4C        LDA  $4C
08CC: 42           JAM  
08CD: 28           PLP  
08CE: 42           JAM  
08CF: 46 29        LSR  $29
08D1: 3A           NOP  
08D2: 97 41        SAX  $41,Y
08D4: 32           JAM  
08D5: 2C 42 46     BIT  $4642
08D8: AD 4B 50     LDA  $504B
08DB: 3A           NOP  
08DC: 97 41        SAX  $41,Y
08DE: 34 2C        NOP  $2C,X
08E0: 32           JAM  
08E1: 31 33        AND  ($33),Y
08E3: 3A           NOP  
08E4: 97 41        SAX  $41,Y
08E6: 35 2C        AND  $2C,X
08E8: 32           JAM  
08E9: 35 35        AND  $35,X
08EB: 3A           NOP  
08EC: 9E 4B 45     SHX  $454B,Y
08EF: 52           JAM  
08F0: 3A           NOP  
08F1: 8E 00 02     STX  $0200
08F4: 09 1C        ORA  #$1C
08F6: 25 52        AND  $52
08F8: 52           JAM  
08F9: B2           JAM  
08FA: 30 3A        BMI  $0936
08FC: 89 39        NOP  #$39
08FE: 30 30        BMI  $0930
0900: 35 00        AND  $00,X
0902: 1C 09 B0     NOP  $B009,X
0905: 36 8F        ROL  $8F,X
0907: 20 2D 2D     JSR  $2D2D
090A: 2D 2D 4C     AND  $4C2D
090D: 4F 41 44     SRE  $4441
0910: 20 46 49     JSR  $4946
0913: 4C 45 53     JMP  $5345
0916: 2D 2D 2D     AND  $2D2D
0919: 2D 2D 00     AND  $002D
091C: 4D 09 B5     EOR  $B509
091F: 36 97        ROL  $97,X
0921: 41 30        EOR  ($30,X)
0923: 2C 30 3A     BIT  $3A30
0926: 97 41        SAX  $41,Y
0928: 31 2C        AND  ($2C),Y
092A: 35 36        AND  $36,X
092C: 3A           NOP  
092D: 97 41        SAX  $41,Y
092F: 32           JAM  
0930: 2C 30 3A     BIT  $3A30
0933: 97 41        SAX  $41,Y
0935: 33 2C        RLA  ($2C),Y
0937: 32           JAM  
0938: 30 38        BMI  $0972
093A: 3A           NOP  
093B: 97 41        SAX  $41,Y
093D: 34 2C        NOP  $2C,X
093F: 30 3A        BMI  $097B
0941: 97 41        SAX  $41,Y
0943: 35 2C        AND  $2C,X
0945: 38           SEC  
0946: 3A           NOP  
0947: 9E 4D 36     SHX  $364D,Y
094A: 34 4B        NOP  $4B,X
094C: 00           BRK  
094D: 6B 09        ARR  #$09
094F: BA           TSX  
0950: 36 46        ROL  $46,X
0952: 24 B2        BIT  $B2
0954: 22           JAM  
0955: 4B 22        ALR  #$22
0957: 3A           NOP  
0958: 8D 39 30     STA  $3039
095B: 30 30        BMI  $098D
095D: 3A           NOP  
095E: 46 24        LSR  $24
0960: B2           JAM  
0961: 22           JAM  
0962: 54 22        NOP  $22,X
0964: 3A           NOP  
0965: 8D 39 30     STA  $3039
0968: 30 30        BMI  $099A
096A: 00           BRK  
096B: 85 09        STA  $09
096D: C4 36        CPY  $36
096F: 46 24        LSR  $24
0971: B2           JAM  
0972: 22           JAM  
0973: 58           CLI  
0974: 22           JAM  
0975: 3A           NOP  
0976: 42           JAM  
0977: 46 B2        LSR  $B2
0979: 32           JAM  
097A: 30 34        BMI  $09B0
097C: 38           SEC  
097D: 30 3A        BMI  $09B9
097F: 8D 39 35     STA  $3539
0982: 30 30        BMI  $09B4
0984: 00           BRK  
0985: AC 09 D8     LDY  $D809
0988: 36 46        ROL  $46,X
098A: 24 B2        BIT  $B2
098C: 22           JAM  
098D: 53 22        SRE  ($22),Y
098F: 3A           NOP  
0990: 42           JAM  
0991: 46 B2        LSR  $B2
0993: 35 31        AND  $31,X
0995: 32           JAM  
0996: 30 30        BMI  $09C8
0998: 3A           NOP  
0999: 8D 39 35     STA  $3539
099C: 30 30        BMI  $09CE
099E: 3A           NOP  
099F: 46 24        LSR  $24
09A1: B2           JAM  
09A2: 22           JAM  
09A3: 51 22        EOR  ($22),Y
09A5: 3A           NOP  
09A6: 8D 39 30     STA  $3039
09A9: 30 30        BMI  $09DB
09AB: 00           BRK  
09AC: DC 09 E2     NOP  $E209,X
09AF: 36 46        ROL  $46,X
09B1: 24 B2        BIT  $B2
09B3: 22           JAM  
09B4: 4D 22 3A     EOR  $3A22
09B7: 42           JAM  
09B8: 46 B2        LSR  $B2
09BA: 32           JAM  
09BB: 32           JAM  
09BC: 39 33 30     AND  $3033,Y
09BF: 3A           NOP  
09C0: 8D 39 35     STA  $3539
09C3: 30 30        BMI  $09F5
09C5: 3A           NOP  
09C6: 46 24        LSR  $24
09C8: B2           JAM  
09C9: 22           JAM  
09CA: 50 22        BVC  $09EE
09CC: 3A           NOP  
09CD: 42           JAM  
09CE: 46 B2        LSR  $B2
09D0: 36 35        ROL  $35,X
09D2: 33 34        RLA  ($34),Y
09D4: 34 3A        NOP  $3A,X
09D6: 8D 39 35     STA  $3539
09D9: 30 30        BMI  $0A0B
09DB: 00           BRK  
09DC: 0C 0A E7     NOP  $E70A
09DF: 36 46        ROL  $46,X
09E1: 24 B2        BIT  $B2
09E3: 22           JAM  
09E4: 50 22        BVC  $0A08
09E6: 3A           NOP  
09E7: 42           JAM  
09E8: 46 B2        LSR  $B2
09EA: 33 32        RLA  ($32),Y
09EC: 35 37        AND  $37,X
09EE: 36 3A        ROL  $3A,X
09F0: 8D 39 35     STA  $3539
09F3: 30 30        BMI  $0A25
09F5: 3A           NOP  
09F6: 46 24        LSR  $24
09F8: B2           JAM  
09F9: 22           JAM  
09FA: 4F 22 3A     SRE  $3A22
09FD: 42           JAM  
09FE: 46 B2        LSR  $B2
0A00: 32           JAM  
0A01: 34 33        NOP  $33,X
0A03: 31 36        AND  ($36),Y
0A05: 3A           NOP  
0A06: 8D 39 35     STA  $3539
0A09: 30 30        BMI  $0A3B
0A0B: 00           BRK  
0A0C: 3E 0A EC     ROL  $EC0A,X
0A0F: 36 46        ROL  $46,X
0A11: 24 B2        BIT  $B2
0A13: 22           JAM  
0A14: 4E 22 3A     LSR  $3A22
0A17: 8D 39 30     STA  $3039
0A1A: 30 30        BMI  $0A4C
0A1C: 3A           NOP  
0A1D: 46 24        LSR  $24
0A1F: B2           JAM  
0A20: 22           JAM  
0A21: 4A           LSR  A
0A22: 22           JAM  
0A23: 3A           NOP  
0A24: 42           JAM  
0A25: 46 B2        LSR  $B2
0A27: 33 38        RLA  ($38),Y
0A29: 39 31 32     AND  $3231,Y
0A2C: 3A           NOP  
0A2D: 8D 39 35     STA  $3539
0A30: 30 30        BMI  $0A62
0A32: 3A           NOP  
0A33: 97 35        SAX  $35,Y
0A35: 30 35        BMI  $0A6C
0A37: 34 31        NOP  $31,X
0A39: 2C 31 35     BIT  $3531
0A3C: 32           JAM  
0A3D: 00           BRK  
0A3E: 4F 0A F6     SRE  $F60A
0A41: 36 46        ROL  $46,X
0A43: 24 B2        BIT  $B2
0A45: 22           JAM  
0A46: 57 22        SRE  $22,X
0A48: 3A           NOP  
0A49: 8D 39 30     STA  $3039
0A4C: 30 30        BMI  $0A7E
0A4E: 00           BRK  
0A4F: 5A           NOP  
0A50: 0A           ASL  A
0A51: 13 37        SLO  ($37),Y
0A53: 93 22        SHA  ($22),Y
0A55: 36 22        ROL  $22,X
0A57: 2C 38 00     BIT  $0038
0A5A: 8A           TXA  
0A5B: 0A           ASL  A
0A5C: A4 38        LDY  $38
0A5E: 46 24        LSR  $24
0A60: B2           JAM  
0A61: 22           JAM  
0A62: 56 22        LSR  $22,X
0A64: 3A           NOP  
0A65: 42           JAM  
0A66: 46 B2        LSR  $B2
0A68: 32           JAM  
0A69: 34 35        NOP  $35,X
0A6B: 37 36        RLA  $36,X
0A6D: 3A           NOP  
0A6E: 8D 39 35     STA  $3539
0A71: 30 30        BMI  $0AA3
0A73: 3A           NOP  
0A74: 46 24        LSR  $24
0A76: B2           JAM  
0A77: 22           JAM  
0A78: 59 22 3A     EOR  $3A22,Y
0A7B: 42           JAM  
0A7C: 46 B2        LSR  $B2
0A7E: 31 39        AND  ($39),Y
0A80: 34 35        NOP  $35,X
0A82: 36 3A        ROL  $3A,X
0A84: 8D 39 35     STA  $3539
0A87: 30 30        BMI  $0AB9
0A89: 00           BRK  
0A8A: A4 0A        LDY  $0A
0A8C: A9 38        LDA  #$38
0A8E: 46 24        LSR  $24
0A90: B2           JAM  
0A91: 22           JAM  
0A92: 5A           NOP  
0A93: 22           JAM  
0A94: 3A           NOP  
0A95: 42           JAM  
0A96: 46 B2        LSR  $B2
0A98: 32           JAM  
0A99: 30 34        BMI  $0ACF
0A9B: 38           SEC  
0A9C: 30 3A        BMI  $0AD8
0A9E: 8D 39 35     STA  $3539
0AA1: 30 30        BMI  $0AD3
0AA3: 00           BRK  
0AA4: BC 0A AA     LDY  $AA0A,X
0AA7: 38           SEC  
0AA8: 97 35        SAX  $35,Y
0AAA: 33 32        RLA  ($32),Y
0AAC: 36 35        ROL  $35,X
0AAE: 2C C2 28     BIT  $28C2
0AB1: 35 33        AND  $33,X
0AB3: 32           JAM  
0AB4: 36 35        ROL  $35,X
0AB6: 29 AF        AND  #$AF
0AB8: 32           JAM  
0AB9: 33 39        RLA  ($39),Y
0ABB: 00           BRK  
0ABC: EF 0A AB     ISB  $AB0A
0ABF: 38           SEC  
0AC0: 97 35        SAX  $35,Y
0AC2: 33 32        RLA  ($32),Y
0AC4: 38           SEC  
0AC5: 30 2C        BMI  $0AF3
0AC7: 30 3A        BMI  $0B03
0AC9: 97 35        SAX  $35,Y
0ACB: 33 32        RLA  ($32),Y
0ACD: 38           SEC  
0ACE: 31 2C        AND  ($2C),Y
0AD0: 30 3A        BMI  $0B0C
0AD2: 97 35        SAX  $35,Y
0AD4: 33 32        RLA  ($32),Y
0AD6: 36 35        ROL  $35,X
0AD8: 2C 31 37     BIT  $3731
0ADB: 31 3A        AND  ($3A),Y
0ADD: 97 35        SAX  $35,Y
0ADF: 36 35        ROL  $35,X
0AE1: 37 38        RLA  $38,X
0AE3: 2C C2 28     BIT  $28C2
0AE6: 35 36        AND  $36,X
0AE8: 35 37        AND  $37,X
0AEA: 38           SEC  
0AEB: 29 B0        AND  #$B0
0AED: 33 00        RLA  ($00),Y
0AEF: 1F 0B AC     SLO  $AC0B,X
0AF2: 38           SEC  
0AF3: 97 35        SAX  $35,Y
0AF5: 36 35        ROL  $35,X
0AF7: 37 36        RLA  $36,X
0AF9: 2C 28 C2     BIT  $C228
0AFC: 28           PLP  
0AFD: 35 36        AND  $36,X
0AFF: 35 37        AND  $37,X
0B01: 36 29        ROL  $29,X
0B03: AF 32 35     LAX  $3532
0B06: 32           JAM  
0B07: 29 B0        AND  #$B0
0B09: 32           JAM  
0B0A: 3A           NOP  
0B0B: 97 35        SAX  $35,Y
0B0D: 33 32        RLA  ($32),Y
0B0F: 37 32        RLA  $32,X
0B11: 2C 35 36     BIT  $3635
0B14: 3A           NOP  
0B15: 97 35        SAX  $35,Y
0B17: 33 32        RLA  ($32),Y
0B19: 37 30        RLA  $30,X
0B1B: 2C 32 34     BIT  $3432
0B1E: 00           BRK  
0B1F: 51 0B        EOR  ($0B),Y
0B21: AE 38 97     LDX  $9738
0B24: 41 30        EOR  ($30,X)
0B26: 2C 30 3A     BIT  $3A30
0B29: 97 41        SAX  $41,Y
0B2B: 31 2C        AND  ($2C),Y
0B2D: 38           SEC  
0B2E: 30 3A        BMI  $0B6A
0B30: 97 41        SAX  $41,Y
0B32: 32           JAM  
0B33: 2C 30 3A     BIT  $3A30
0B36: 97 41        SAX  $41,Y
0B38: 33 2C        RLA  ($2C),Y
0B3A: 32           JAM  
0B3B: 31 36        AND  ($36),Y
0B3D: 3A           NOP  
0B3E: 97 41        SAX  $41,Y
0B40: 34 2C        NOP  $2C,X
0B42: 32           JAM  
0B43: 33 32        RLA  ($32),Y
0B45: 3A           NOP  
0B46: 97 41        SAX  $41,Y
0B48: 35 2C        AND  $2C,X
0B4A: 33 3A        RLA  ($3A),Y
0B4C: 9E 4D 56     SHX  $564D,Y
0B4F: 42           JAM  
0B50: 00           BRK  
0B51: 66 0B        ROR  $0B
0B53: B3 38        LAX  ($38),Y
0B55: 97 35        SAX  $35,Y
0B57: 33 32        RLA  ($32),Y
0B59: 36 35        ROL  $35,X
0B5B: 2C 35 39     BIT  $3935
0B5E: 3A           NOP  
0B5F: 89 31        NOP  #$31
0B61: 34 30        NOP  $30,X
0B63: 30 30        BMI  $0B95
0B65: 00           BRK  
0B66: 92           JAM  
0B67: 0B 98        ANC  #$98
0B69: 3A           NOP  
0B6A: 9F 20 31     SHA  $3120,Y
0B6D: 35 2C        AND  $2C,X
0B6F: 38           SEC  
0B70: 2C 31 35     BIT  $3531
0B73: 3A           NOP  
0B74: 98           TYA  
0B75: 31 35        AND  ($35),Y
0B77: 2C 22 55     BIT  $5522
0B7A: 31 20        AND  ($20),Y
0B7C: 30 20        BMI  $0B9E
0B7E: 32           JAM  
0B7F: 20 32 30     JSR  $3032
0B82: 20 30 22     JSR  $2230
0B85: 3A           NOP  
0B86: A1 23        LDA  ($23,X)
0B88: 31 35        AND  ($35),Y
0B8A: 2C 41 24     BIT  $2441
0B8D: 3A           NOP  
0B8E: A0 31        LDY  #$31
0B90: 35 00        AND  $00,X
0B92: A8           TAY  
0B93: 0B 99        ANC  #$99
0B95: 3A           NOP  
0B96: 8B 41        ANE  #$41
0B98: 24 B3        BIT  $B3
0B9A: B1 C7        LDA  ($C7),Y
0B9C: 28           PLP  
0B9D: 32           JAM  
0B9E: 39 29 A7     AND  $A729,Y
0BA1: 9E 36 34     SHX  $3436,Y
0BA4: 37 33        RLA  $33,X
0BA6: 38           SEC  
0BA7: 00           BRK  
0BA8: AE 0B 9A     LDX  $9A0B
0BAB: 3A           NOP  
0BAC: 8E 00 D2     STX  $D200
0BAF: 0B 38        ANC  #$38
0BB1: 4A           LSR  A
0BB2: 8F 20 2D     SAX  $2D20
0BB5: 53 45        SRE  ($45),Y
0BB7: 54 20        NOP  $20,X
0BB9: 55 50        EOR  $50,X
0BBB: 20 4D 45     JSR  $454D
0BBE: 4D 4F 52     EOR  $524F
0BC1: 59 20 41     EOR  $4120,Y
0BC4: 4E 44 20     LSR  $2044
0BC7: 4C 4F 41     JMP  $414F
0BCA: 44 20        NOP  $20
0BCC: 43 4F        SRE  ($4F,X)
0BCE: 44 45        NOP  $45
0BD0: 2D 00 EC     AND  $EC00
0BD3: 0B 39        ANC  #$39
0BD5: 4A           LSR  A
0BD6: 96 A5        STX  $A5,Y
0BD8: 4C 42 28     JMP  $2842
0BDB: 58           CLI  
0BDC: 29 B2        AND  #$B2
0BDE: 28           PLP  
0BDF: 58           CLI  
0BE0: AB 33        LAX  #$33
0BE2: 32           JAM  
0BE3: 37 36        RLA  $36,X
0BE5: 38           SEC  
0BE6: 29 AF        AND  #$AF
0BE8: 32           JAM  
0BE9: 35 35        AND  $35,X
0BEB: 00           BRK  
0BEC: 31 0C        AND  ($0C),Y
0BEE: 3A           NOP  
0BEF: 4A           LSR  A
0BF0: 53 42        SRE  ($42),Y
0BF2: B2           JAM  
0BF3: 33 32        RLA  ($32),Y
0BF5: 38           SEC  
0BF6: 30 35        BMI  $0C2D
0BF8: 3A           NOP  
0BF9: 4D 56 42     EOR  $4256
0BFC: B2           JAM  
0BFD: 33 32        RLA  ($32),Y
0BFF: 38           SEC  
0C00: 34 30        NOP  $30,X
0C02: 3A           NOP  
0C03: 42           JAM  
0C04: 4D 56 42     EOR  $4256
0C07: B2           JAM  
0C08: 33 32        RLA  ($32),Y
0C0A: 38           SEC  
0C0B: 37 38        RLA  $38,X
0C0D: 3A           NOP  
0C0E: 4B 45        ALR  #$45
0C10: 52           JAM  
0C11: 4E 45 4C     LSR  $4C45
0C14: B2           JAM  
0C15: 33 32        RLA  ($32),Y
0C17: 39 32 33     AND  $3332,Y
0C1A: 3A           NOP  
0C1B: 43 41        SRE  ($41,X)
0C1D: 4C 4C B2     JMP  $B24C
0C20: 33 32        RLA  ($32),Y
0C22: 39 38 30     AND  $3038,Y
0C25: 3A           NOP  
0C26: 4D 36 34     EOR  $3436
0C29: 4B B2        ALR  #$B2
0C2B: 33 33        RLA  ($33),Y
0C2D: 30 30        BMI  $0C5F
0C2F: 36 00        ROL  $00,X
0C31: 75 0C        ADC  $0C,X
0C33: 3B 4A 41     RLA  $414A,Y
0C36: 30 B2        BMI  $0BEA
0C38: 33 32        RLA  ($32),Y
0C3A: 37 36        RLA  $36,X
0C3C: 38           SEC  
0C3D: 3A           NOP  
0C3E: 41 31        EOR  ($31,X)
0C40: B2           JAM  
0C41: 41 30        EOR  ($30,X)
0C43: AA           TAX  
0C44: 31 3A        AND  ($3A),Y
0C46: 41 32        EOR  ($32,X)
0C48: B2           JAM  
0C49: 41 31        EOR  ($31,X)
0C4B: AA           TAX  
0C4C: 31 3A        AND  ($3A),Y
0C4E: 41 33        EOR  ($33,X)
0C50: B2           JAM  
0C51: 41 32        EOR  ($32,X)
0C53: AA           TAX  
0C54: 31 3A        AND  ($3A),Y
0C56: 41 34        EOR  ($34,X)
0C58: B2           JAM  
0C59: 41 33        EOR  ($33,X)
0C5B: AA           TAX  
0C5C: 31 3A        AND  ($3A),Y
0C5E: 41 35        EOR  ($35,X)
0C60: B2           JAM  
0C61: 41 34        EOR  ($34,X)
0C63: AA           TAX  
0C64: 31 3A        AND  ($3A),Y
0C66: 41 36        EOR  ($36,X)
0C68: B2           JAM  
0C69: 41 35        EOR  ($35,X)
0C6B: AA           TAX  
0C6C: 31 3A        AND  ($3A),Y
0C6E: 4B 50        ALR  #$50
0C70: B2           JAM  
0C71: 32           JAM  
0C72: 35 36        AND  $36,X
0C74: 00           BRK  
0C75: 7B 0C 00     RRA  $000C,Y
0C78: 4B 8E        ALR  #$8E
0C7A: 00           BRK  
0C7B: A4 0C        LDY  $0C
0C7D: 40           RTI  
0C7E: 4C 81 49     JMP  $4981
0C81: B2           JAM  
0C82: 30 A4        BMI  $0C28
0C84: C3 28        DCP  ($28,X)
0C86: 46 24        LSR  $24
0C88: 29 AB        AND  #$AB
0C8A: 31 3A        AND  ($3A),Y
0C8C: 97 38        SAX  $38,Y
0C8E: 33 30        RLA  ($30),Y
0C90: AA           TAX  
0C91: 49 2C        EOR  #$2C
0C93: C6 28        DEC  $28
0C95: CA           DEX  
0C96: 28           PLP  
0C97: 46 24        LSR  $24
0C99: 2C 49 AA     BIT  $AA49
0C9C: 31 2C        AND  ($2C),Y
0C9E: 31 29        AND  ($29),Y
0CA0: 29 3A        AND  #$3A
0CA2: 82 00        NOP  #$00
0CA4: D3 0C        DCP  ($0C),Y
0CA6: 46 4C        LSR  $4C
0CA8: 97 41        SAX  $41,Y
0CAA: 30 2C        BMI  $0CD8
0CAC: 30 3A        BMI  $0CE8
0CAE: 97 41        SAX  $41,Y
0CB0: 31 2C        AND  ($2C),Y
0CB2: 38           SEC  
0CB3: 3A           NOP  
0CB4: 97 41        SAX  $41,Y
0CB6: 32           JAM  
0CB7: 2C 52 52     BIT  $5252
0CBA: 3A           NOP  
0CBB: 97 41        SAX  $41,Y
0CBD: 34 2C        NOP  $2C,X
0CBF: 31 38        AND  ($38),Y
0CC1: 36 3A        ROL  $3A,X
0CC3: 97 41        SAX  $41,Y
0CC5: 35 2C        AND  $2C,X
0CC7: 32           JAM  
0CC8: 35 35        AND  $35,X
0CCA: 3A           NOP  
0CCB: 9E 4B 45     SHX  $454B,Y
0CCE: 52           JAM  
0CCF: 4E 45 4C     LSR  $4C45
0CD2: 00           BRK  
0CD3: 06 0D        ASL  $0D
0CD5: 48           PHA  
0CD6: 4C 97 41     JMP  $4197
0CD9: 30 2C        BMI  $0D07
0CDB: C3 28        DCP  ($28,X)
0CDD: 46 24        LSR  $24
0CDF: 29 3A        AND  #$3A
0CE1: 97 41        SAX  $41,Y
0CE3: 31 2C        AND  ($2C),Y
0CE5: 36 32        ROL  $32,X
0CE7: 3A           NOP  
0CE8: 97 41        SAX  $41,Y
0CEA: 32           JAM  
0CEB: 2C 33 3A     BIT  $3A33
0CEE: 97 41        SAX  $41,Y
0CF0: 34 2C        NOP  $2C,X
0CF2: 31 38        AND  ($38),Y
0CF4: 39 3A 97     AND  $973A,Y
0CF7: 41 35        EOR  ($35,X)
0CF9: 2C 32 35     BIT  $3532
0CFC: 35 3A        AND  $3A,X
0CFE: 9E 4B 45     SHX  $454B,Y
0D01: 52           JAM  
0D02: 4E 45 4C     LSR  $4C45
0D05: 00           BRK  
0D06: 0C 0D 4F     NOP  $4F0D
0D09: 4C 8E 00     JMP  $008E
0D0C: 00           BRK  
0D0D: 00           BRK  
0D0E: 46 24        LSR  $24
0D10: 29 3A        AND  #$3A
0D12: 97 41        SAX  $41,Y
0D14: 31 2C        AND  ($2C),Y
0D16: 36 32        ROL  $32,X
0D18: 3A           NOP  
0D19: 97 41        SAX  $41,Y
0D1B: 32           JAM  
0D1C: 2C 33 3A     BIT  $3A33
0D1F: 97 41        SAX  $41,Y
0D21: 34 2C        NOP  $2C,X
0D23: 31 38        AND  ($38),Y
0D25: 39 3A 97     AND  $973A,Y
0D28: 41 35        EOR  ($35,X)
0D2A: 2C 32 35     BIT  $3532
0D2D: 35 3A        AND  $3A,X
0D2F: 9E 4B 45     SHX  $454B,Y
0D32: 52           JAM  
0D33: 4E 45 4C     LSR  $4C45
0D36: 00           BRK  
0D37: 1B 0D 4F     SLO  $4F0D,Y
0D3A: 4C 8E 00     JMP  $008E
0D3D: 00           BRK  
0D3E: 00           BRK  
0D3F: 00           BRK  
0D40: FF          .BYTE $FF
0D41: FF          .BYTE $FF
