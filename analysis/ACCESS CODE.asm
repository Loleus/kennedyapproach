0801: 19 08 05     ORA  $0508,Y
0804: 00           BRK  
0805: 97 35        SAX  $35,Y
0807: 33 32        RLA  ($32),Y
0809: 38           SEC  
080A: 30 2C        BMI  $0838
080C: 31 35        AND  ($35),Y
080E: 3A           NOP  
080F: 97 35        SAX  $35,Y
0811: 33 32        RLA  ($32),Y
0813: 38           SEC  
0814: 31 2C        AND  ($2C),Y
0816: 31 31        AND  ($31),Y
0818: 00           BRK  
0819: 4E 08 0A     LSR  $0A08
081C: 00           BRK  
081D: 99 22 93     STA  $9322,Y
0820: 90 11        BCC  $0833
0822: 05 C2        ORA  $C2
0824: D2           JAM  
0825: CF CB C5     DCP  $C5CB
0828: CE 20 C2     DEC  $C220
082B: D9 20 D4     CMP  $D420,Y
082E: C8           INY  
082F: C5 20        CMP  $20
0831: C6 C5        DEC  $C5
0833: D7 2C        DCP  $2C,X
0835: A0 D4        LDY  #$D4
0837: C8           INY  
0838: C5 20        CMP  $20
083A: D0 D2        BNE  $080E
083C: CF D5 C4     DCP  $C4D5
083F: 2C 20 D4     BIT  $D420
0842: C8           INY  
0843: C5 20        CMP  $20
0845: C2 C5        NOP  #$C5
0847: D3 D4        DCP  ($D4),Y
0849: 2E 2E 22     ROL  $222E
084C: 3B 00 71     RLA  $7100,Y
084F: 08           PHP  
0850: 14 00        NOP  $00,X
0852: 99 A6 38     STA  $38A6,Y
0855: 29 22        AND  #$22
0857: 12           JAM  
0858: C5 C1        CMP  $C1
085A: C7 CC        DCP  $CC
085C: C5 20        CMP  $20
085E: D3 CF        DCP  ($CF),Y
0860: C6 D4        DEC  $D4
0862: 20 C9 CE     JSR  $CEC9
0865: C3 CF        DCP  ($CF,X)
0867: D2           JAM  
0868: D0 CF        BNE  $0839
086A: D2           JAM  
086B: C1 D4        CMP  ($D4,X)
086D: C5 C4        CMP  $C4
086F: 22           JAM  
0870: 00           BRK  
0871: 88           DEY  
0872: 08           PHP  
0873: 1E 00 99     ASL  $9900,X
0876: 22           JAM  
0877: 11 11        ORA  ($11),Y
0879: C1 C3        CMP  ($C3,X)
087B: C3 C5        DCP  ($C5,X)
087D: D3 D3        DCP  ($D3),Y
087F: 20 C3 CF     JSR  $CFC3
0882: C4 C5        CPY  $C5
0884: D3 3A        DCP  ($3A),Y
0886: 22           JAM  
0887: 00           BRK  
0888: CF 08 28     DCP  $2808
088B: 00           BRK  
088C: 83 20        SAX  ($20,X)
088E: 44 4D        NOP  $4D
0890: 45 2C        EOR  $2C
0892: 56 4F        LSR  $4F,X
0894: 52           JAM  
0895: 2C 41 54     BIT  $5441
0898: 43 2C        SRE  ($2C,X)
089A: 46 41        LSR  $41
089C: 52           JAM  
089D: 2C 49 41     BIT  $4149
08A0: 50 2C        BVC  $08CE
08A2: 47 43        SRE  $43
08A4: 41 2C        EOR  ($2C,X)
08A6: 46 53        LSR  $53
08A8: 53 2C        SRE  ($2C),Y
08AA: 48           PHA  
08AB: 41 54        EOR  ($54,X)
08AD: 2C 56 46     BIT  $4656
08B0: 52           JAM  
08B1: 2C 53 54     BIT  $5453
08B4: 41 52        EOR  ($52,X)
08B6: 2C 53 49     BIT  $4953
08B9: 44 2C        NOP  $2C
08BB: 4A           LSR  A
08BC: 46 52        LSR  $52
08BE: 2C 54 44     BIT  $4454
08C1: 5A           NOP  
08C2: 2C 50 41     BIT  $4150
08C5: 52           JAM  
08C6: 2C 4E 44     BIT  $444E
08C9: 42           JAM  
08CA: 2C 45 4C     BIT  $4C45
08CD: 54 00        NOP  $00,X
08CF: DF 08 32     DCP  $3208,X
08D2: 00           BRK  
08D3: 81 49        STA  ($49,X)
08D5: B2           JAM  
08D6: 31 A4        AND  ($A4),Y
08D8: 31 36        AND  ($36),Y
08DA: 3A           NOP  
08DB: 87 41        SAX  $41
08DD: 24 00        BIT  $00
08DF: F4 08        NOP  $08,X
08E1: 3C 00 99     NOP  $9900,X
08E4: 22           JAM  
08E5: 90 22        BCC  $0909
08E7: C4 28        CPY  $28
08E9: 49 29        EOR  #$29
08EB: 22           JAM  
08EC: 05 2E        ORA  $2E
08EE: 20 20 22     JSR  $2220
08F1: 41 24        EOR  ($24,X)
08F3: 00           BRK  
08F4: FA           NOP  
08F5: 08           PHP  
08F6: 46 00        LSR  $00
08F8: 82 00        NOP  #$00
08FA: 15 09        ORA  $09,X
08FC: 50 00        BVC  $08FE
08FE: 99 22 11     STA  $1122,Y
0901: D7 52        DCP  $52,X
0903: 49 54        EOR  #$54
0905: 45 20        EOR  $20
0907: 54 48        NOP  $48,X
0909: 45 4D        EOR  $4D
090B: 20 44 4F     JSR  $4F44
090E: 57 4E        SRE  $4E,X
0910: 2E 2E 2E     ROL  $2E2E
0913: 22           JAM  
0914: 00           BRK  
0915: 1D 09 5A     ORA  $5A09,X
0918: 00           BRK  
0919: 99 22 13     STA  $1322,Y
091C: 00           BRK  
091D: 00           BRK  
091E: 00           BRK  
