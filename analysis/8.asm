0801: 2A           ROL  A
0802: 08           PHP  
0803: 64 00        NOP  $00
0805: 99 22 93     STA  $9322,Y
0808: 11 11        ORA  ($11),Y
080A: 20 20 20     JSR  $2020
080D: 20 20 20     JSR  $2020
0810: 20 20 20     JSR  $2020
0813: 41 43        EOR  ($43,X)
0815: 54 55        NOP  $55,X
0817: 41 4C        EOR  ($4C,X)
0819: 20 20 49     JSR  $4920
081C: 2E 44 2E     ROL  $2E44
081F: 20 20 43     JSR  $4320
0822: 48           PHA  
0823: 45 43        EOR  $43
0825: 4B 45        ALR  #$45
0827: 52           JAM  
0828: 22           JAM  
0829: 00           BRK  
082A: 5B 08 78     SRE  $7808,Y
082D: 00           BRK  
082E: 99 22 11     STA  $1122,Y
0831: 11 20        ORA  ($20),Y
0833: 20 20 54     JSR  $5420
0836: 48           PHA  
0837: 49 53        EOR  #$53
0839: 20 50 52     JSR  $5250
083C: 4F 47 52     SRE  $5247
083F: 41 4D        EOR  ($4D,X)
0841: 20 57 49     JSR  $4957
0844: 4C 4C 20     JMP  $204C
0847: 43 48        SRE  ($48,X)
0849: 45 43        EOR  $43
084B: 4B 20        ALR  #$20
084D: 54 48        NOP  $48,X
084F: 45 20        EOR  $20
0851: 49 2E        EOR  #$2E
0853: 44 2E        NOP  $2E
0855: 20 4F 46     JSR  $464F
0858: 20 22 00     JSR  $0022
085B: 86 08        STX  $08
085D: 8C 00 99     STY  $9900
0860: 22           JAM  
0861: 11 20        ORA  ($20),Y
0863: 20 20 20     JSR  $2020
0866: 20 54 48     JSR  $4854
0869: 45 20        EOR  $20
086B: 41 43        EOR  ($43,X)
086D: 54 55        NOP  $55,X
086F: 41 4C        EOR  ($4C,X)
0871: 20 42 4C     JSR  $4C42
0874: 4F 43 4B     SRE  $4B43
0877: 20 4F 4E     JSR  $4E4F
087A: 20 54 48     JSR  $4854
087D: 45 20        EOR  $20
087F: 44 49        NOP  $49
0881: 53 4B        SRE  ($4B),Y
0883: 2E 22 00     ROL  $0022
0886: B2           JAM  
0887: 08           PHP  
0888: A0 00        LDY  #$00
088A: 99 22 11     STA  $1122,Y
088D: 11 11        ORA  ($11),Y
088F: 20 20 20     JSR  $2020
0892: 20 20 20     JSR  $2020
0895: 20 49 4E     JSR  $4E49
0898: 53 45        SRE  ($45),Y
089A: 52           JAM  
089B: 54 20        NOP  $20,X
089D: 44 49        NOP  $49
089F: 53 4B        SRE  ($4B),Y
08A1: 20 54 4F     JSR  $4F54
08A4: 20 42 45     JSR  $4542
08A7: 20 41 4E     JSR  $4E41
08AA: 41 4C        EOR  ($4C,X)
08AC: 59 5A 45     EOR  $455A,Y
08AF: 44 22        NOP  $22
08B1: 00           BRK  
08B2: BB 08 B4     LAS  $B408,Y
08B5: 00           BRK  
08B6: 8D 37 32     STA  $3237
08B9: 30 00        BMI  $08BB
08BB: C4 08        CPY  $08
08BD: C8           INY  
08BE: 00           BRK  
08BF: 44 4E        NOP  $4E
08C1: B2           JAM  
08C2: 38           SEC  
08C3: 00           BRK  
08C4: E0 08        CPX  #$08
08C6: DC 00 85     NOP  $8500,X
08C9: 22           JAM  
08CA: 93 11        SHA  ($11),Y
08CC: 11 20        ORA  ($20),Y
08CE: 20 57 48     JSR  $4857
08D1: 49 43        EOR  #$43
08D3: 48           PHA  
08D4: 20 54 52     JSR  $5254
08D7: 41 43        EOR  ($43,X)
08D9: 4B 20        ALR  #$20
08DB: 22           JAM  
08DC: 3B 54 52     RLA  $5254,Y
08DF: 00           BRK  
08E0: EA           NOP  
08E1: 08           PHP  
08E2: F0 00        BEQ  $08E4
08E4: 53 45        SRE  ($45),Y
08E6: B2           JAM  
08E7: 32           JAM  
08E8: 30 00        BMI  $08EA
08EA: FB 08 04     ISB  $0408,Y
08ED: 01 8B        ORA  ($8B,X)
08EF: 54 52        NOP  $52,X
08F1: B1 31        LDA  ($31),Y
08F3: 37 A7        RLA  $A7,X
08F5: 53 45        SRE  ($45),Y
08F7: B2           JAM  
08F8: 31 38        AND  ($38),Y
08FA: 00           BRK  
08FB: 0C 09 18     NOP  $1809
08FE: 01 8B        ORA  ($8B,X)
0900: 54 52        NOP  $52,X
0902: B1 32        LDA  ($32),Y
0904: 34 A7        NOP  $A7,X
0906: 53 45        SRE  ($45),Y
0908: B2           JAM  
0909: 31 37        AND  ($37),Y
090B: 00           BRK  
090C: 1D 09 2C     ORA  $2C09,X
090F: 01 8B        ORA  ($8B,X)
0911: 54 52        NOP  $52,X
0913: B1 33        LDA  ($33),Y
0915: 30 A7        BMI  $08BE
0917: 53 45        SRE  ($45),Y
0919: B2           JAM  
091A: 31 36        AND  ($36),Y
091C: 00           BRK  
091D: 47 09        SRE  $09
091F: 40           RTI  
0920: 01 99        ORA  ($99,X)
0922: 22           JAM  
0923: 11 A0        ORA  ($A0),Y
0925: 44 49        NOP  $49
0927: 53 4B        SRE  ($4B),Y
0929: 20 49 44     JSR  $4449
092C: 20 20 20     JSR  $2020
092F: 20 20 20     JSR  $2020
0932: 53 45        SRE  ($45),Y
0934: 43 54        SRE  ($54,X)
0936: 4F 52 20     SRE  $2052
0939: 49 44        EOR  #$44
093B: 20 20 20     JSR  $2020
093E: 20 54 52     JSR  $5254
0941: 20 20 53     JSR  $5320
0944: 45 22        EOR  $22
0946: 00           BRK  
0947: 54 09        NOP  $09,X
0949: 54 01        NOP  $01,X
094B: 81 42        STA  ($42,X)
094D: 4C B2 30     JMP  $30B2
0950: A4 53        LDY  $53
0952: 45 00        EOR  $00
0954: 7B 09 68     RRA  $6809,Y
0957: 01 A0        ORA  ($A0,X)
0959: 35 3A        AND  $3A,X
095B: A0 31        LDY  #$31
095D: 35 3A        AND  $3A,X
095F: 9F 31 35     SHA  $3531,Y
0962: 2C 44 4E     BIT  $4E44
0965: 2C 31 35     BIT  $3531
0968: 2C 22 49     BIT  $4922
096B: 30 3A        BMI  $09A7
096D: 22           JAM  
096E: 3A           NOP  
096F: 9F 35 2C     SHA  $2C35,Y
0972: 44 4E        NOP  $4E
0974: 2C 35 2C     BIT  $2C35
0977: 22           JAM  
0978: 23 22        RLA  ($22,X)
097A: 00           BRK  
097B: 92           JAM  
097C: 09 7C        ORA  #$7C
097E: 01 98        ORA  ($98,X)
0980: 31 35        AND  ($35),Y
0982: 2C 22 55     BIT  $5522
0985: 31 22        AND  ($22),Y
0987: 3B 35 3B     RLA  $3B35,Y
098A: 30 3B        BMI  $09C7
098C: 54 52        NOP  $52,X
098E: 3B 42 4C     RLA  $4C42,Y
0991: 00           BRK  
0992: A6 09        LDX  $09
0994: 90 01        BCC  $0997
0996: 84 31        STY  $31
0998: 35 2C        AND  $2C,X
099A: 41 24        EOR  ($24,X)
099C: 2C 42 24     BIT  $2442
099F: 2C 43 24     BIT  $2443
09A2: 2C 44 24     BIT  $2444
09A5: 00           BRK  
09A6: B9 09 A4     LDA  $A409,Y
09A9: 01 8B        ORA  ($8B,X)
09AB: 20 C5 20     JSR  $20C5
09AE: 28           PLP  
09AF: 41 24        EOR  ($24,X)
09B1: 29 20        AND  #$20
09B3: A7 20        LAX  $20
09B5: 34 36        NOP  $36,X
09B7: 30 00        BMI  $09B9
09B9: C2 09        NOP  #$09
09BB: B8           CLV  
09BC: 01 89        ORA  ($89,X)
09BE: 34 38        NOP  $38,X
09C0: 30 00        BMI  $09C2
09C2: D9 09 CC     CMP  $CC09,Y
09C5: 01 99        ORA  ($99,X)
09C7: 41 24        EOR  ($24,X)
09C9: 22           JAM  
09CA: 2C 22 42     BIT  $4222
09CD: 24 22        BIT  $22
09CF: 2C 22 43     BIT  $4322
09D2: 24 22        BIT  $22
09D4: 2C 22 44     BIT  $4422
09D7: 24 00        BIT  $00
09D9: E0 09        CPX  #$09
09DB: E0 01        CPX  #$01
09DD: A0 35        LDY  #$35
09DF: 00           BRK  
09E0: EC 09 F4     CPX  $F409
09E3: 01 81        ORA  ($81,X)
09E5: 54 57        NOP  $57,X
09E7: B2           JAM  
09E8: 31 A4        AND  ($A4),Y
09EA: 38           SEC  
09EB: 00           BRK  
09EC: 09 0A        ORA  #$0A
09EE: 08           PHP  
09EF: 02           JAM  
09F0: 98           TYA  
09F1: 31 35        AND  ($35),Y
09F3: 2C 22 4D     BIT  $4D22
09F6: 2D 52 22     AND  $2252
09F9: 3B C7 28     RLA  $28C7,Y
09FC: 54 57        NOP  $57,X
09FE: AA           TAX  
09FF: 31 37        AND  ($37),Y
0A01: 29 3B        AND  #$3B
0A03: C7 28        DCP  $28
0A05: 30 30        BMI  $0A37
0A07: 29 00        AND  #$00
0A09: 27 0A        RLA  $0A
0A0B: 1C 02 A1     NOP  $A102,X
0A0E: 23 31        RLA  ($31,X)
0A10: 35 2C        AND  $2C,X
0A12: 57 57        SRE  $57,X
0A14: 24 3A        BIT  $3A
0A16: 8B 57        ANE  #$57
0A18: 57 24        SRE  $24,X
0A1A: B2           JAM  
0A1B: 22           JAM  
0A1C: 22           JAM  
0A1D: A7 57        LAX  $57
0A1F: 57 24        SRE  $24,X
0A21: B2           JAM  
0A22: C7 28        DCP  $28
0A24: 30 29        BMI  $0A4F
0A26: 00           BRK  
0A27: 38           SEC  
0A28: 0A           ASL  A
0A29: 30 02        BMI  $0A2D
0A2B: 57 28        SRE  $28,X
0A2D: 54 57        NOP  $57,X
0A2F: 29 B2        AND  #$B2
0A31: C6 28        DEC  $28
0A33: 57 57        SRE  $57,X
0A35: 24 29        BIT  $29
0A37: 00           BRK  
0A38: 3E 0A 44     ROL  $440A,X
0A3B: 02           JAM  
0A3C: 82 00        NOP  #$00
0A3E: 71 0A        ADC  ($0A),Y
0A40: 58           CLI  
0A41: 02           JAM  
0A42: 99 57 28     STA  $2857,Y
0A45: 31 29        AND  ($29),Y
0A47: 22           JAM  
0A48: 20 22 57     JSR  $5722
0A4B: 28           PLP  
0A4C: 32           JAM  
0A4D: 29 22        AND  #$22
0A4F: 20 20 20     JSR  $2020
0A52: 20 22 57     JSR  $5722
0A55: 28           PLP  
0A56: 35 29        AND  $29,X
0A58: 22           JAM  
0A59: 20 22 57     JSR  $5722
0A5C: 28           PLP  
0A5D: 36 29        ROL  $29,X
0A5F: 22           JAM  
0A60: 20 20 20     JSR  $2020
0A63: 20 22 57     JSR  $5722
0A66: 28           PLP  
0A67: 37 29        RLA  $29,X
0A69: 22           JAM  
0A6A: 20 22 57     JSR  $5722
0A6D: 28           PLP  
0A6E: 38           SEC  
0A6F: 29 00        AND  #$00
0A71: 77 0A        RRA  $0A,X
0A73: 6C 02 82     JMP  ($8202)
0A76: 00           BRK  
0A77: 82 0A        NOP  #$0A
0A79: 80 02        NOP  #$02
0A7B: A0 35        LDY  #$35
0A7D: 3A           NOP  
0A7E: A0 31        LDY  #$31
0A80: 35 00        AND  $00,X
0A82: A6 0A        LDX  $0A
0A84: 94 02        STY  $02,X
0A86: 85 22        STA  $22
0A88: 20 20 41     JSR  $4120
0A8B: 4E 4F 54     LSR  $544F
0A8E: 48           PHA  
0A8F: 45 52        EOR  $52
0A91: 20 20 54     JSR  $5420
0A94: 52           JAM  
0A95: 41 43        EOR  ($43,X)
0A97: 4B 20        ALR  #$20
0A99: 20 28 59     JSR  $5928
0A9C: 2F 4E 29     RLA  $294E
0A9F: 20 22 3B     JSR  $3B22
0AA2: 59 4E 24     EOR  $244E,Y
0AA5: 00           BRK  
0AA6: B7 0A        LAX  $0A,Y
0AA8: A8           TAY  
0AA9: 02           JAM  
0AAA: 8B 59        ANE  #$59
0AAC: 4E 24 B2     LSR  $B224
0AAF: 22           JAM  
0AB0: 59 22 A7     EOR  $A722,Y
0AB3: 31 30        AND  ($30),Y
0AB5: 30 00        BMI  $0AB7
0AB7: BD 0A BC     LDA  $BC0A,X
0ABA: 02           JAM  
0ABB: 80 00        NOP  #$00
0ABD: EB 0A        SBC  #$0A
0ABF: D0 02        BNE  $0AC3
0AC1: 99 22 11     STA  $1122,Y
0AC4: 11 11        ORA  ($11),Y
0AC6: 20 20 20     JSR  $2020
0AC9: 20 20 20     JSR  $2020
0ACC: 20 20 50     JSR  $5020
0ACF: 52           JAM  
0AD0: 45 53        EOR  $53
0AD2: 53 20        SRE  ($20),Y
0AD4: 12           JAM  
0AD5: 20 53 50     JSR  $5053
0AD8: 41 43        EOR  ($43,X)
0ADA: 45 20        EOR  $20
0ADC: 92           JAM  
0ADD: 20 54 4F     JSR  $4F54
0AE0: 20 43 4F     JSR  $4F43
0AE3: 4E 54 49     LSR  $4954
0AE6: 4E 55 45     LSR  $4555
0AE9: 22           JAM  
0AEA: 00           BRK  
0AEB: FE 0A E4     INC  $E40A,X
0AEE: 02           JAM  
0AEF: A1 41        LDA  ($41,X)
0AF1: 24 3A        BIT  $3A
0AF3: 8B 41        ANE  #$41
0AF5: 24 B2        BIT  $B2
0AF7: 22           JAM  
0AF8: 22           JAM  
0AF9: A7 37        LAX  $37
0AFB: 34 30        NOP  $30,X
0AFD: 00           BRK  
0AFE: 04 0B        NOP  $0B
0B00: F8           SED  
0B01: 02           JAM  
0B02: 8E 00 00     STX  $0000
0B05: 00           BRK  
