0801: 2A           ROL  
0802: 08           PHP  
0803: 02           ???  
0804: 00           BRK  
0805: 97           ???  
0806: 35 32        AND  $32,X
0808: 2C 33 35     BIT  $3533
080B: 3A           ???  
080C: 97           ???  
080D: 35 36        AND  $36,X
080F: 2C 33 35     BIT  $3533
0812: 3A           ???  
0813: 97           ???  
0814: 34           ???  
0815: 36 2C        ROL  $2C,X
0817: 33           ???  
0818: 32           ???  
0819: 3A           ???  
081A: 97           ???  
081B: 34           ???  
081C: 38           SEC  
081D: 2C 33 32     BIT  $3233
0820: 3A           ???  
0821: 97           ???  
0822: 35 30        AND  $30,X
0824: 2C 33 32     BIT  $3233
0827: 3A           ???  
0828: 9C           ???  
0829: 00           BRK  
082A: 60           RTS  
082B: 08           PHP  
082C: 03           ???  
082D: 00           BRK  
082E: 86 41        STX  $41
0830: 52           ???  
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
0849: 3A           ???  
084A: 96 A5        STX  $A5,Y
084C: 4C 42 28     JMP  $2842
084F: 58           CLI  
0850: 29 B2        AND  #$B2
0852: 28           PLP  
0853: 58           CLI  
0854: AB           ???  
0855: 33           ???  
0856: 32           ???  
0857: 37           ???  
0858: 36 38        ROL  $38,X
085A: 29 AF        AND  #$AF
085C: 32           ???  
085D: 35 35        AND  $35,X
085F: 00           BRK  
0860: A1 08        LDA  ($08,X)
0862: 04           ???  
0863: 00           BRK  
0864: 53           ???  
0865: 42           ???  
0866: B2           ???  
0867: 33           ???  
0868: 32           ???  
0869: 38           SEC  
086A: 30 35        BMI  $08A1
086C: 3A           ???  
086D: 4D 36 34     EOR  $3436
0870: 4B           ???  
0871: B2           ???  
0872: 33           ???  
0873: 33           ???  
0874: 30 30        BMI  $08A6
0876: 36 3A        ROL  $3A,X
0878: 4B           ???  
0879: 45 B2        EOR  $B2
087B: 33           ???  
087C: 32           ???  
087D: 39 32 33     AND  $3332,Y
0880: 3A           ???  
0881: 43           ???  
0882: 41 4C        EOR  ($4C,X)
0884: 4C B2 33     JMP  $33B2
0887: 32           ???  
0888: 39 38 30     AND  $3038,Y
088B: 3A           ???  
088C: 53           ???  
088D: 56 41        LSR  $41,X
088F: 52           ???  
0890: B2           ???  
0891: 33           ???  
0892: 34           ???  
0893: 34           ???  
0894: 30 30        BMI  $08C6
0896: 3A           ???  
0897: 4D 41 49     EOR  $4941
089A: 4E B2 38     LSR  $38B2
089D: 39 36 30     AND  $3036,Y
08A0: 00           BRK  
08A1: E9 08        SBC  #$08
08A3: 05 00        ORA  $00
08A5: 41 30        EOR  ($30,X)
08A7: B2           ???  
08A8: 33           ???  
08A9: 32           ???  
08AA: 37           ???  
08AB: 36 38        ROL  $38,X
08AD: 3A           ???  
08AE: 41 31        EOR  ($31,X)
08B0: B2           ???  
08B1: 41 30        EOR  ($30,X)
08B3: AA           TAX  
08B4: 31 3A        AND  ($3A),Y
08B6: 41 32        EOR  ($32,X)
08B8: B2           ???  
08B9: 41 31        EOR  ($31,X)
08BB: AA           TAX  
08BC: 31 3A        AND  ($3A),Y
08BE: 41 33        EOR  ($33,X)
08C0: B2           ???  
08C1: 41 32        EOR  ($32,X)
08C3: AA           TAX  
08C4: 31 3A        AND  ($3A),Y
08C6: 41 34        EOR  ($34,X)
08C8: B2           ???  
08C9: 41 33        EOR  ($33,X)
08CB: AA           TAX  
08CC: 31 3A        AND  ($3A),Y
08CE: 41 35        EOR  ($35,X)
08D0: B2           ???  
08D1: 41 34        EOR  ($34,X)
08D3: AA           TAX  
08D4: 31 3A        AND  ($3A),Y
08D6: 41 36        EOR  ($36,X)
08D8: B2           ???  
08D9: 41 35        EOR  ($35,X)
08DB: AA           TAX  
08DC: 31 3A        AND  ($3A),Y
08DE: 4B           ???  
08DF: 50 B2        BVC  $0893
08E1: 32           ???  
08E2: 35 36        AND  $36,X
08E4: 3A           ???  
08E5: 89           ???  
08E6: 32           ???  
08E7: 30 00        BMI  $08E9
08E9: 11 09        ORA  ($09),Y
08EB: 07           ???  
08EC: 00           BRK  
08ED: 56 5A        LSR  $5A,X
08EF: B2           ???  
08F0: 32           ???  
08F1: AC 56 AA     LDY  $AA56
08F4: 53           ???  
08F5: 56 3A        LSR  $3A,X
08F7: 97           ???  
08F8: 56 5A        LSR  $5A,X
08FA: 2C A5 4C     BIT  $4CA5
08FD: 42           ???  
08FE: 28           PLP  
08FF: 5A           ???  
0900: 56 29        LSR  $29,X
0902: 3A           ???  
0903: 97           ???  
0904: 56 5A        LSR  $5A,X
0906: AA           TAX  
0907: 31 2C        AND  ($2C),Y
0909: 5A           ???  
090A: 56 AD        LSR  $AD,X
090C: 4B           ???  
090D: 50 3A        BVC  $0949
090F: 8E 00 49     STX  $4900
0912: 09 08        ORA  #$08
0914: 00           BRK  
0915: 56 5A        LSR  $5A,X
0917: B2           ???  
0918: 32           ???  
0919: AC 56 AA     LDY  $AA56
091C: 53           ???  
091D: 56 3A        LSR  $3A,X
091F: 5A           ???  
0920: 56 B2        LSR  $B2,X
0922: C2           ???  
0923: 28           PLP  
0924: 56 5A        LSR  $5A,X
0926: 29 AA        AND  #$AA
0928: 4B           ???  
0929: 50 AC        BVC  $08D7
092B: C2           ???  
092C: 28           PLP  
092D: 56 5A        LSR  $5A,X
092F: AA           TAX  
0930: 31 29        AND  ($29),Y
0932: 3A           ???  
0933: 8B           ???  
0934: 5A           ???  
0935: 56 B1        LSR  $B1,X
0937: 33           ???  
0938: 32           ???  
0939: 37           ???  
093A: 36 37        ROL  $37,X
093C: A7           ???  
093D: 5A           ???  
093E: 56 B2        LSR  $B2,X
0940: 5A           ???  
0941: 56 AB        LSR  $AB,X
0943: 36 35        ROL  $35,X
0945: 35 33        AND  $33,X
0947: 36 00        ROL  $00,X
0949: 4F           ???  
094A: 09 09        ORA  #$09
094C: 00           BRK  
094D: 8E 00 6B     STX  $6B00
0950: 09 0A        ORA  #$0A
0952: 00           BRK  
0953: 9F           ???  
0954: 31 35        AND  ($35),Y
0956: 2C 38 2C     BIT  $2C38
0959: 31 35        AND  ($35),Y
095B: 3A           ???  
095C: 98           TYA  
095D: 31 35        AND  ($35),Y
095F: 2C 22 49     BIT  $4922
0962: 30 22        BMI  $0986
0964: 3A           ???  
0965: A0 31        LDY  #$31
0967: 35 3A        AND  $3A,X
0969: 8E 00 9D     STX  $9D00
096C: 09 14        ORA  #$14
096E: 00           BRK  
096F: 97           ???  
0970: 33           ???  
0971: 38           SEC  
0972: 35 38        AND  $38,X
0974: 36 2C        ROL  $2C,X
0976: 30 3A        BMI  $09B2
0978: 8D 31 33     STA  $3331
097B: 30 30        BMI  $09AD
097D: 30 3A        BMI  $09B9
097F: 52           ???  
0980: 4B           ???  
0981: B2           ???  
0982: 31 3A        AND  ($3A),Y
0984: 8C 3A 81     STY  $813A
0987: 49 B2        EOR  #$B2
0989: 31 A4        AND  ($A4),Y
098B: 35 3A        AND  $3A,X
098D: 87           ???  
098E: 53           ???  
098F: 4B           ???  
0990: 24 28        BIT  $28
0992: 49 29        EOR  #$29
0994: 2C 54 25     BIT  $2554
0997: 28           PLP  
0998: 49 29        EOR  #$29
099A: 3A           ???  
099B: 82           ???  
099C: 00           BRK  
099D: DC           ???  
099E: 09 1F        ORA  #$1F
09A0: 00           BRK  
09A1: 83           ???  
09A2: 54           ???  
09A3: 52           ???  
09A4: 41 49        EOR  ($49,X)
09A6: 4E 45 45     LSR  $4545
09A9: 2C 31 2C     BIT  $2C31
09AC: 47           ???  
09AD: 52           ???  
09AE: 41 56        EOR  ($56,X)
09B0: 45 59        EOR  $59
09B2: 41 52        EOR  ($52,X)
09B4: 44           ???  
09B5: 2C 34 2C     BIT  $2C34
09B8: 41 46        EOR  ($46,X)
09BA: 54           ???  
09BB: 45 52        EOR  $52
09BD: 4E 4F 4F     LSR  $4F4F
09C0: 4E 2C 31     LSR  $312C
09C3: 33           ???  
09C4: 2C 4D 4F     BIT  $4F4D
09C7: 52           ???  
09C8: 4E 49 4E     LSR  $4E49
09CB: 47           ???  
09CC: 2C 38 2C     BIT  $2C38
09CF: 50 52        BVC  $0A23
09D1: 49 4D        EOR  #$4D
09D3: 45 20        EOR  $20
09D5: 54           ???  
09D6: 49 4D        EOR  #$4D
09D8: 45 2C        EOR  $2C
09DA: 35 00        AND  $00,X
09DC: F1 09        SBC  ($09),Y
09DE: 21 00        AND  ($00,X)
09E0: 81 49        STA  ($49,X)
09E2: B2           ???  
09E3: 31 A4        AND  ($A4),Y
09E5: 35 3A        AND  $3A,X
09E7: 87           ???  
09E8: 41 52        EOR  ($52,X)
09EA: 24 28        BIT  $28
09EC: 49 29        EOR  #$29
09EE: 3A           ???  
09EF: 82           ???  
09F0: 00           BRK  
09F1: 30 0A        BMI  $09FD
09F3: 22           ???  
09F4: 00           BRK  
09F5: 83           ???  
09F6: 41 54        EOR  ($54,X)
09F8: 4C 41 4E     JMP  $4E41
09FB: 54           ???  
09FC: 41 2C        EOR  ($2C,X)
09FE: 44           ???  
09FF: 41 4C        EOR  ($4C,X)
0A01: 4C 41 53     JMP  $5341
0A04: 2D 46 54     AND  $5446
0A07: 2E 57 4F     ROL  $4F57
0A0A: 52           ???  
0A0B: 54           ???  
0A0C: 48           PHA  
0A0D: 2C 44 45     BIT  $4544
0A10: 4E 56 45     LSR  $4556
0A13: 52           ???  
0A14: 2C 22 57     BIT  $5722
0A17: 41 53        EOR  ($53,X)
0A19: 48           PHA  
0A1A: 49 4E        EOR  #$4E
0A1C: 47           ???  
0A1D: 54           ???  
0A1E: 4F           ???  
0A1F: 4E 2C 44     LSR  $442C
0A22: 2E 43 2E     ROL  $2E43
0A25: 22           ???  
0A26: 2C 4E 45     BIT  $454E
0A29: 57           ???  
0A2A: 20 59 4F     JSR  $4F59
0A2D: 52           ???  
0A2E: 4B           ???  
0A2F: 00           BRK  
0A30: 56 0A        LSR  $0A,X
0A32: 64           ???  
0A33: 00           BRK  
0A34: 8D 31 33     STA  $3331
0A37: 35 30        AND  $30,X
0A39: 30 3A        BMI  $0A75
0A3B: 97           ???  
0A3C: 32           ???  
0A3D: 31 34        AND  ($34),Y
0A3F: 2C 37 3A     BIT  $3A37
0A42: 99 3A 41     STA  $413A,Y
0A45: B2           ???  
0A46: 31 35        AND  ($35),Y
0A48: 30 30        BMI  $0A7A
0A4A: 3A           ???  
0A4B: 8B           ???  
0A4C: 52           ???  
0A4D: 4B           ???  
0A4E: B1 35        LDA  ($35),Y
0A50: A7           ???  
0A51: 52           ???  
0A52: 4B           ???  
0A53: B2           ???  
0A54: 35 00        AND  $00,X
0A56: 8C 0A 65     STY  $650A
0A59: 00           BRK  
0A5A: 99 A3 31     STA  $31A3,Y
0A5D: 33           ???  
0A5E: 29 22        AND  #$22
0A60: 05 12        ORA  $12
0A62: DC           ???  
0A63: DD CA DF     CMP  $DFCA,X
0A66: A6 A7        LDX  $A7
0A68: D0 D1        BNE  $0A3B
0A6A: DC           ???  
0A6B: DD DA DB     CMP  $DBDA,X
0A6E: A4 A5        LDY  $A5
0A70: 22           ???  
0A71: 3A           ???  
0A72: 99 A3 31     STA  $31A3,Y
0A75: 33           ???  
0A76: 29 22        AND  #$22
0A78: 12           ???  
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
0A89: 3A           ???  
0A8A: 99 00 CB     STA  $CB00,Y
0A8D: 0A           ASL  
0A8E: 66 00        ROR  $00
0A90: 99 A3 31     STA  $31A3,Y
0A93: 30 29        BMI  $0ABE
0A95: 22           ???  
0A96: 31 2D        AND  ($2D),Y
0A98: 35 20        AND  $20,X
0A9A: 20 53 4B     JSR  $4B53
0A9D: 49 4C        EOR  #$4C
0A9F: 4C 20 4C     JMP  $4C20
0AA2: 45 56        EOR  $56
0AA4: 45 4C        EOR  $4C
0AA6: 20 28 20     JSR  $2028
0AA9: 29 22        AND  #$22
0AAB: 3A           ???  
0AAC: 99 3A 99     STA  $993A,Y
0AAF: A3           ???  
0AB0: 31 30        AND  ($30),Y
0AB2: 29 22        AND  #$22
0AB4: 20 52 20     JSR  $2052
0AB7: 20 20 52     JSR  $5220
0ABA: 45 50        EOR  $50
0ABC: 4C 41 59     JMP  $5941
0ABF: 20 46 52     JSR  $5246
0AC2: 4F           ???  
0AC3: 4D 20 44     EOR  $4420
0AC6: 49 53        EOR  #$53
0AC8: 4B           ???  
0AC9: 22           ???  
0ACA: 00           BRK  
0ACB: 0A           ASL  
0ACC: 0B           ???  
0ACD: 68           PLA  
0ACE: 00           BRK  
0ACF: 99 3A 99     STA  $993A,Y
0AD2: A3           ???  
0AD3: 31 30        AND  ($30),Y
0AD5: 29 22        AND  #$22
0AD7: 20 44 20     JSR  $2044
0ADA: 20 20 44     JSR  $4420
0ADD: 45 4D        EOR  $4D
0ADF: 4F           ???  
0AE0: 22           ???  
0AE1: 3A           ???  
0AE2: 4F           ???  
0AE3: 4F           ???  
0AE4: 24 B2        BIT  $B2
0AE6: 22           ???  
0AE7: 05 42        ORA  $42
0AE9: 52           ???  
0AEA: 4F           ???  
0AEB: 4B           ???  
0AEC: 45 4E        EOR  $4E
0AEE: 20 42 59     JSR  $5942
0AF1: 20 45 41     JSR  $4145
0AF4: 47           ???  
0AF5: 4C 45 20     JMP  $2045
0AF8: 53           ???  
0AF9: 4F           ???  
0AFA: 46 54        LSR  $54
0AFC: 21 22        AND  ($22,X)
0AFE: 3A           ???  
0AFF: 99 3A 99     STA  $993A,Y
0B02: A3           ???  
0B03: 31 32        AND  ($32),Y
0B05: 29 4F        AND  #$4F
0B07: 4F           ???  
0B08: 24 00        BIT  $00
0B0A: 39 0B 69     AND  $690B,Y
0B0D: 00           BRK  
0B0E: 97           ???  
0B0F: 32           ???  
0B10: 31 34        AND  ($34),Y
0B12: 2C 31 32     BIT  $3231
0B15: 3A           ???  
0B16: 97           ???  
0B17: 32           ???  
0B18: 31 31        AND  ($31),Y
0B1A: 2C 32 38     BIT  $3832
0B1D: 3A           ???  
0B1E: 99 22 91     STA  $9122,Y
0B21: 22           ???  
0B22: CA           DEX  
0B23: 28           PLP  
0B24: C4 28        CPY  $28
0B26: 52           ???  
0B27: 4B           ???  
0B28: 29 2C        AND  #$2C
0B2A: 32           ???  
0B2B: 29 3B        AND  #$3B
0B2D: 3A           ???  
0B2E: 81 49        STA  ($49,X)
0B30: B2           ???  
0B31: 30 A4        BMI  $0AD7
0B33: 31 30        AND  ($30),Y
0B35: 30 3A        BMI  $0B71
0B37: 82           ???  
0B38: 00           BRK  
0B39: 72           ???  
0B3A: 0B           ???  
0B3B: 6A           ROR  
0B3C: 00           BRK  
0B3D: 4F           ???  
0B3E: 55 B2        EOR  $B2,X
0B40: 30 3A        BMI  $0B7C
0B42: 81 4F        STA  ($4F,X)
0B44: 4F           ???  
0B45: B2           ???  
0B46: 31 A4        AND  ($A4),Y
0B48: 32           ???  
0B49: 32           ???  
0B4A: 3A           ???  
0B4B: 4F           ???  
0B4C: 55 B2        EOR  $B2,X
0B4E: 4F           ???  
0B4F: 55 AA        EOR  $AA,X
0B51: C6 28        DEC  $28
0B53: CA           DEX  
0B54: 28           PLP  
0B55: 4F           ???  
0B56: 4F           ???  
0B57: 24 2C        BIT  $2C
0B59: 4F           ???  
0B5A: 4F           ???  
0B5B: 2C 31 29     BIT  $2931
0B5E: 29 3A        AND  #$3A
0B60: 82           ???  
0B61: 3A           ???  
0B62: 8B           ???  
0B63: 4F           ???  
0B64: 55 B3        EOR  $B3,X
0B66: B1 31        LDA  ($31),Y
0B68: 34           ???  
0B69: 30 34        BMI  $0B9F
0B6B: A7           ???  
0B6C: 31 37        AND  ($37),Y
0B6E: 30 30        BMI  $0BA0
0B70: 30 00        BMI  $0B72
0B72: 86 0B        STX  $0B
0B74: 6E 00 A1     ROR  $A100
0B77: 46 24        LSR  $24
0B79: 3A           ???  
0B7A: 8B           ???  
0B7B: 46 24        LSR  $24
0B7D: B3           ???  
0B7E: B1 22        LDA  ($22),Y
0B80: 22           ???  
0B81: A7           ???  
0B82: 31 32        AND  ($32),Y
0B84: 32           ???  
0B85: 00           BRK  
0B86: 99 0B 6F     STA  $6F0B,Y
0B89: 00           BRK  
0B8A: 41 B2        EOR  ($B2,X)
0B8C: 41 AB        EOR  ($AB,X)
0B8E: 31 3A        AND  ($3A),Y
0B90: 8B           ???  
0B91: 41 B2        EOR  ($B2,X)
0B93: 30 A7        BMI  $0B3C
0B95: 32           ???  
0B96: 35 30        AND  $30,X
0B98: 00           BRK  
0B99: B2           ???  
0B9A: 0B           ???  
0B9B: 70 00        BVS  $0B9D
0B9D: 8B           ???  
0B9E: 28           PLP  
0B9F: C2           ???  
0BA0: 28           PLP  
0BA1: 35 36        AND  $36,X
0BA3: 33           ???  
0BA4: 32           ???  
0BA5: 30 29        BMI  $0BD0
0BA7: AF           ???  
0BA8: 31 36        AND  ($36),Y
0BAA: 29 B2        AND  #$B2
0BAC: 30 A7        BMI  $0B55
0BAE: 31 36        AND  ($36),Y
0BB0: 30 00        BMI  $0BB2
0BB2: D0 0B        BNE  $0BBF
0BB4: 72           ???  
0BB5: 00           BRK  
0BB6: 5A           ???  
0BB7: B2           ???  
0BB8: 33           ???  
0BB9: AB           ???  
0BBA: 28           PLP  
0BBB: C2           ???  
0BBC: 28           PLP  
0BBD: 35 36        AND  $36,X
0BBF: 33           ???  
0BC0: 32           ???  
0BC1: 30 29        BMI  $0BEC
0BC3: AF           ???  
0BC4: 33           ???  
0BC5: 29 3A        AND  #$3A
0BC7: 8B           ???  
0BC8: 5A           ???  
0BC9: B2           ???  
0BCA: 30 A7        BMI  $0B73
0BCC: 31 31        AND  ($31),Y
0BCE: 30 00        BMI  $0BD0
0BD0: E8           INX  
0BD1: 0B           ???  
0BD2: 74           ???  
0BD3: 00           BRK  
0BD4: 8B           ???  
0BD5: 5A           ???  
0BD6: B2           ???  
0BD7: 32           ???  
0BD8: A7           ???  
0BD9: 52           ???  
0BDA: 4B           ???  
0BDB: B2           ???  
0BDC: 52           ???  
0BDD: 4B           ???  
0BDE: AB           ???  
0BDF: 31 AB        AND  ($AB),Y
0BE1: 28           PLP  
0BE2: 52           ???  
0BE3: 4B           ???  
0BE4: B2           ???  
0BE5: 31 29        AND  ($29),Y
0BE7: 00           BRK  
0BE8: 00           BRK  
0BE9: 0C           ???  
0BEA: 76 00        ROR  $00,X
0BEC: 8B           ???  
0BED: 5A           ???  
0BEE: B2           ???  
0BEF: 31 A7        AND  ($A7),Y
0BF1: 52           ???  
0BF2: 4B           ???  
0BF3: B2           ???  
0BF4: 52           ???  
0BF5: 4B           ???  
0BF6: AA           TAX  
0BF7: 31 AA        AND  ($AA),Y
0BF9: 28           PLP  
0BFA: 52           ???  
0BFB: 4B           ???  
0BFC: B2           ???  
0BFD: 35 29        AND  $29,X
0BFF: 00           BRK  
0C00: 09 0C        ORA  #$0C
0C02: 78           SEI  
0C03: 00           BRK  
0C04: 89           ???  
0C05: 31 30        AND  ($30),Y
0C07: 35 00        AND  $00,X
0C09: 19 0C 7A     ORA  $7A0C,Y
0C0C: 00           BRK  
0C0D: 8B           ???  
0C0E: 46 24        LSR  $24
0C10: B2           ???  
0C11: 22           ???  
0C12: 52           ???  
0C13: 22           ???  
0C14: A7           ???  
0C15: 32           ???  
0C16: 30 30        BMI  $0C48
0C18: 00           BRK  
0C19: 29 0C        AND  #$0C
0C1B: 7B           ???  
0C1C: 00           BRK  
0C1D: 8B           ???  
0C1E: 46 24        LSR  $24
0C20: B2           ???  
0C21: 22           ???  
0C22: 44           ???  
0C23: 22           ???  
0C24: A7           ???  
0C25: 32           ???  
0C26: 35 30        AND  $30,X
0C28: 00           BRK  
0C29: 45 0C        EOR  $0C
0C2B: 7C           ???  
0C2C: 00           BRK  
0C2D: 5A           ???  
0C2E: B2           ???  
0C2F: C6 28        DEC  $28
0C31: 46 24        LSR  $24
0C33: 29 AB        AND  #$AB
0C35: 34           ???  
0C36: 38           SEC  
0C37: 3A           ???  
0C38: 8B           ???  
0C39: 5A           ???  
0C3A: B3           ???  
0C3B: 31 B0        AND  ($B0),Y
0C3D: 5A           ???  
0C3E: B1 35        LDA  ($35),Y
0C40: A7           ???  
0C41: 31 31        AND  ($31),Y
0C43: 30 00        BMI  $0C45
0C45: 63           ???  
0C46: 0C           ???  
0C47: A0 00        LDY  #$00
0C49: 52           ???  
0C4A: 4B           ???  
0C4B: B2           ???  
0C4C: 5A           ???  
0C4D: 3A           ???  
0C4E: 53           ???  
0C4F: 4B           ???  
0C50: B2           ???  
0C51: 52           ???  
0C52: 4B           ???  
0C53: 3A           ???  
0C54: 4D 50 B2     EOR  $B250
0C57: 31 3A        AND  ($3A),Y
0C59: 4D 4E B2     EOR  $B24E
0C5C: 30 3A        BMI  $0C98
0C5E: 89           ???  
0C5F: 35 30        AND  $30,X
0C61: 30 00        BMI  $0C63
0C63: 95 0C        STA  $0C,X
0C65: C8           INY  
0C66: 00           BRK  
0C67: 97           ???  
0C68: 32           ???  
0C69: 31 34        AND  ($34),Y
0C6B: 2C 31 36     BIT  $3631
0C6E: 3A           ???  
0C6F: 99 3A 99     STA  $993A,Y
0C72: A3           ???  
0C73: 36 29        ROL  $29,X
0C75: 22           ???  
0C76: 05 2D        ORA  $2D
0C78: 2D 2D 2D     AND  $2D2D
0C7B: 2D 49 4E     AND  $4E49
0C7E: 53           ???  
0C7F: 45 52        EOR  $52
0C81: 54           ???  
0C82: 20 52 45     JSR  $4552
0C85: 50 4C        BVC  $0CD3
0C87: 41 59        EOR  ($59,X)
0C89: 20 44 49     JSR  $4944
0C8C: 53           ???  
0C8D: 4B           ???  
0C8E: 2D 2D 2D     AND  $2D2D
0C91: 2D 2D 22     AND  $222D
0C94: 00           BRK  
0C95: C7           ???  
0C96: 0C           ???  
0C97: C9 00        CMP  #$00
0C99: 99 3A 97     STA  $973A,Y
0C9C: 32           ???  
0C9D: 31 31        AND  ($31),Y
0C9F: 2C 36 3A     BIT  $3A36
0CA2: 46 24        LSR  $24
0CA4: B2           ???  
0CA5: 22           ???  
0CA6: 22           ???  
0CA7: 3A           ???  
0CA8: 85 22        STA  $22
0CAA: 90 52        BCC  $0CFE
0CAC: 45 50        EOR  $50
0CAE: 4C 41 59     JMP  $5941
0CB1: 20 4E 41     JSR  $414E
0CB4: 4D 45 20     EOR  $2045
0CB7: 22           ???  
0CB8: 3B           ???  
0CB9: 46 24        LSR  $24
0CBB: 3A           ???  
0CBC: 8B           ???  
0CBD: 46 24        LSR  $24
0CBF: B2           ???  
0CC0: 22           ???  
0CC1: 22           ???  
0CC2: A7           ???  
0CC3: 32           ???  
0CC4: 33           ???  
0CC5: 31 00        AND  ($00),Y
0CC7: FC           ???  
0CC8: 0C           ???  
0CC9: D9 00 8D     CMP  $8D00,Y
0CCC: 31 30        AND  ($30),Y
0CCE: 3A           ???  
0CCF: 42           ???  
0CD0: 46 B2        LSR  $B2
0CD2: 35 30        AND  $30,X
0CD4: 35 36        AND  $36,X
0CD6: 30 3A        BMI  $0D12
0CD8: 8D 39 35     STA  $3539
0CDB: 30 30        BMI  $0D0D
0CDD: 3A           ???  
0CDE: 8B           ???  
0CDF: 45 45        EOR  $45
0CE1: B2           ???  
0CE2: 30 A7        BMI  $0C8B
0CE4: 52           ???  
0CE5: 50 B2        BVC  $0C99
0CE7: 35 30        AND  $30,X
0CE9: 35 37        AND  $37,X
0CEB: 36 3A        ROL  $3A,X
0CED: 52           ???  
0CEE: 43           ???  
0CEF: B2           ???  
0CF0: 30 3A        BMI  $0D2C
0CF2: 8D 39 30     STA  $3039
0CF5: 30 3A        BMI  $0D31
0CF7: 89           ???  
0CF8: 31 30        AND  ($30),Y
0CFA: 30 00        BMI  $0CFC
0CFC: 1E 0D E6     ASL  $E60D,X
0CFF: 00           BRK  
0D00: 99 3A 99     STA  $993A,Y
0D03: A3           ???  
0D04: 35 29        AND  $29,X
0D06: 22           ???  
0D07: 9E           ???  
0D08: 22           ???  
0D09: 41 24        EOR  ($24,X)
0D0B: 22           ???  
0D0C: 2C 20 52     BIT  $5220
0D0F: 45 50        EOR  $50
0D11: 4C 41 59     JMP  $5941
0D14: 20 41 42     JSR  $4241
0D17: 4F           ???  
0D18: 52           ???  
0D19: 54           ???  
0D1A: 45 44        EOR  $44
0D1C: 22           ???  
0D1D: 00           BRK  
0D1E: 2C 0D E7     BIT  $E70D
0D21: 00           BRK  
0D22: 8D 32 34     STA  $3432
0D25: 30 3A        BMI  $0D61
0D27: 89           ???  
0D28: 31 30        AND  ($30),Y
0D2A: 30 00        BMI  $0D2C
0D2C: 5E 0D F0     LSR  $F00D,X
0D2F: 00           BRK  
0D30: 99 3A 99     STA  $993A,Y
0D33: 22           ???  
0D34: 05 20        ORA  $20
0D36: 2D 2D 2D     AND  $2D2D
0D39: 49 4E        EOR  #$4E
0D3B: 53           ???  
0D3C: 45 52        EOR  $52
0D3E: 54           ???  
0D3F: 20 47 41     JSR  $4147
0D42: 4D 45 20     EOR  $2045
0D45: 44           ???  
0D46: 49 53        EOR  #$53
0D48: 4B           ???  
0D49: 20 41 4E     JSR  $4E41
0D4C: 44           ???  
0D4D: 20 50 52     JSR  $5250
0D50: 45 53        EOR  $53
0D52: 53           ???  
0D53: 20 41 20     JSR  $2041
0D56: 4B           ???  
0D57: 45 59        EOR  $59
0D59: 2D 2D 2D     AND  $2D2D
0D5C: 22           ???  
0D5D: 00           BRK  
0D5E: 76 0D        ROR  $0D,X
0D60: F1 00        SBC  ($00),Y
0D62: 92           ???  
0D63: 31 39        AND  ($39),Y
0D65: 38           SEC  
0D66: 2C 31 3A     BIT  $3A31
0D69: 97           ???  
0D6A: 31 39        AND  ($39),Y
0D6C: 38           SEC  
0D6D: 2C 30 3A     BIT  $3A30
0D70: 8D 31 30     STA  $3031
0D73: 3A           ???  
0D74: 8E 00 A0     STX  $A000
0D77: 0D FA 00     ORA  $00FA
0D7A: 99 22 93     STA  $9322,Y
0D7D: 90 22        BCC  $0DA1
0D7F: 3B           ???  
0D80: 3A           ???  
0D81: 97           ???  
0D82: 32           ???  
0D83: 31 34        AND  ($34),Y
0D85: 2C 31 31     BIT  $3131
0D88: 3A           ???  
0D89: 99 3A 99     STA  $993A,Y
0D8C: A3           ???  
0D8D: 31 33        AND  ($33),Y
0D8F: 29 22        AND  #$22
0D91: 4C 4F 41     JMP  $414F
0D94: 44           ???  
0D95: 49 4E        EOR  #$4E
0D97: 47           ???  
0D98: 20 44 45     JSR  $4544
0D9B: 4D 4F 22     EOR  $224F
0D9E: 3B           ???  
0D9F: 00           BRK  
0DA0: C4 0D        CPY  $0D
0DA2: FB           ???  
0DA3: 00           BRK  
0DA4: 46 24        LSR  $24
0DA6: B2           ???  
0DA7: 22           ???  
0DA8: 55 22        EOR  $22,X
0DAA: 3A           ???  
0DAB: 42           ???  
0DAC: 46 B2        LSR  $B2
0DAE: 35 30        AND  $30,X
0DB0: 35 36        AND  $36,X
0DB2: 30 3A        BMI  $0DEE
0DB4: 8D 39 35     STA  $3539
0DB7: 30 30        BMI  $0DE9
0DB9: 3A           ???  
0DBA: 8B           ???  
0DBB: 45 45        EOR  $45
0DBD: B1 30        LDA  ($30),Y
0DBF: A7           ???  
0DC0: 32           ???  
0DC1: 34           ???  
0DC2: 30 00        BMI  $0DC4
0DC4: E5 0D        SBC  $0D
0DC6: FC           ???  
0DC7: 00           BRK  
0DC8: 44           ???  
0DC9: 4D B2 31     EOR  $31B2
0DCC: 3A           ???  
0DCD: 52           ???  
0DCE: 50 B2        BVC  $0D82
0DD0: 35 30        AND  $30,X
0DD2: 35 37        AND  $37,X
0DD4: 36 3A        ROL  $3A,X
0DD6: 52           ???  
0DD7: 43           ???  
0DD8: B2           ???  
0DD9: 30 3A        BMI  $0E15
0DDB: 8D 39 30     STA  $3039
0DDE: 30 3A        BMI  $0E1A
0DE0: 89           ???  
0DE1: 31 30        AND  ($30),Y
0DE3: 30 00        BMI  $0DE5
0DE5: 20 0E F4     JSR  $F40E
0DE8: 01 8D        ORA  ($8D,X)
0DEA: 31 33        AND  ($33),Y
0DEC: 35 30        AND  $30,X
0DEE: 30 3A        BMI  $0E2A
0DF0: 53           ???  
0DF1: 4C B2 28     JMP  $28B2
0DF4: 52           ???  
0DF5: 4B           ???  
0DF6: AA           TAX  
0DF7: 31 29        AND  ($29),Y
0DF9: AC 36 30     LDY  $3036
0DFC: 30 30        BMI  $0E2E
0DFE: 3A           ???  
0DFF: 97           ???  
0E00: 32           ???  
0E01: 31 34        AND  ($34),Y
0E03: 2C 36 3A     BIT  $3A36
0E06: 99 3A 99     STA  $993A,Y
0E09: A3           ???  
0E0A: 31 33        AND  ($33),Y
0E0C: 29 22        AND  #$22
0E0E: 05 12        ORA  $12
0E10: FF           ???  
0E11: A3           ???  
0E12: C0 C1        CPY  #$C1
0E14: A6 A7        LDX  $A7
0E16: D0 D1        BNE  $0DE9
0E18: DA           ???  
0E19: DB           ???  
0E1A: CC CD 92     CPY  $92CD
0E1D: 20 22 00     JSR  $0022
0E20: 53           ???  
0E21: 0E F7 01     ASL  $01F7
0E24: 99 A3 31     STA  $31A3,Y
0E27: 37           ???  
0E28: 29 22        AND  #$22
0E2A: 90 47        BCC  $0E73
0E2C: 53           ???  
0E2D: 22           ???  
0E2E: 52           ???  
0E2F: 4B           ???  
0E30: AA           TAX  
0E31: 36 3A        ROL  $3A,X
0E33: 97           ???  
0E34: 32           ???  
0E35: 31 34        AND  ($34),Y
0E37: 2C 39 3A     BIT  $3A39
0E3A: 99 3A 99     STA  $993A,Y
0E3D: A3           ???  
0E3E: 31 33        AND  ($33),Y
0E40: 29 22        AND  #$22
0E42: 05 12        ORA  $12
0E44: A4 A5        LDY  $A5
0E46: C0 C1        CPY  #$C1
0E48: D6 D7        DEC  $D7,X
0E4A: C0 C1        CPY  #$C1
0E4C: FF           ???  
0E4D: A3           ???  
0E4E: B0 B1        BCS  $0E01
0E50: 92           ???  
0E51: 22           ???  
0E52: 00           BRK  
0E53: 6B           ???  
0E54: 0E F8 01     ASL  $01F8
0E57: 99 A3 31     STA  $31A3,Y
0E5A: 36 29        ROL  $29,X
0E5C: 22           ???  
0E5D: 90 24        BCC  $0E83
0E5F: 22           ???  
0E60: CA           DEX  
0E61: 28           PLP  
0E62: C4 28        CPY  $28
0E64: 53           ???  
0E65: 4C 29 2C     JMP  $2C29
0E68: 32           ???  
0E69: 29 00        AND  #$00
0E6B: 97           ???  
0E6C: 0E F9 01     ASL  $01F9
0E6F: 97           ???  
0E70: 32           ???  
0E71: 31 34        AND  ($34),Y
0E73: 2C 31 32     BIT  $3231
0E76: 3A           ???  
0E77: 99 3A 99     STA  $993A,Y
0E7A: A3           ???  
0E7B: 39 29 22     AND  $2229,Y
0E7E: 05 12        ORA  $12
0E80: D2           ???  
0E81: D3           ???  
0E82: DC           ???  
0E83: DD C2 C3     CMP  $C3C2,X
0E86: 3D DC DD     AND  $DDDC,X
0E89: CA           DEX  
0E8A: CB           ???  
0E8B: CA           DEX  
0E8C: CB           ???  
0E8D: C8           INY  
0E8E: C9 FF        CMP  #$FF
0E90: A3           ???  
0E91: A4 A5        LDY  $A5
0E93: 92           ???  
0E94: 3A           ???  
0E95: 22           ???  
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
0EB7: 92           ???  
0EB8: 22           ???  
0EB9: 3A           ???  
0EBA: 99 00 E6     STA  $E600,Y
0EBD: 0E FC 01     ASL  $01FC
0EC0: 4D 31 B2     EOR  $B231
0EC3: 31 3A        AND  ($3A),Y
0EC5: 8B           ???  
0EC6: 52           ???  
0EC7: 4B           ???  
0EC8: B1 35        LDA  ($35),Y
0ECA: A7           ???  
0ECB: 4D 31 B2     EOR  $B231
0ECE: 28           PLP  
0ECF: 52           ???  
0ED0: 4B           ???  
0ED1: AB           ???  
0ED2: 35 29        AND  $29,X
0ED4: AC 32 AA     LDY  $AA32
0ED7: 31 3A        AND  ($3A),Y
0ED9: 8B           ???  
0EDA: 4D 50 B3     EOR  $B350
0EDD: 4D 31 A7     EOR  $A731
0EE0: 4D 50 B2     EOR  $B250
0EE3: 4D 31 00     EOR  $0031
0EE6: 0A           ASL  
0EE7: 0F           ???  
0EE8: FD 01 4D     SBC  $4D01,X
0EEB: 32           ???  
0EEC: B2           ???  
0EED: 35 3A        AND  $3A,X
0EEF: 8B           ???  
0EF0: 52           ???  
0EF1: 4B           ???  
0EF2: B3           ???  
0EF3: 33           ???  
0EF4: A7           ???  
0EF5: 4D 32 B2     EOR  $B232
0EF8: 52           ???  
0EF9: 4B           ???  
0EFA: AC 32 3A     LDY  $3A32
0EFD: 8B           ???  
0EFE: 4D 50 B1     EOR  $B150
0F01: 4D 32 A7     EOR  $A732
0F04: 4D 50 B2     EOR  $B250
0F07: 4D 32 00     EOR  $0032
0F0A: 2E 0F FE     ROL  $FE0F
0F0D: 01 81        ORA  ($81,X)
0F0F: 49 B2        EOR  #$B2
0F11: 4D 31 A4     EOR  $A431
0F14: 4D 32 3A     EOR  $3A32
0F17: 53           ???  
0F18: 31 25        AND  ($25),Y
0F1A: 28           PLP  
0F1B: 49 29        EOR  #$29
0F1D: B2           ???  
0F1E: 52           ???  
0F1F: 4B           ???  
0F20: AB           ???  
0F21: B5 28        LDA  $28,X
0F23: 28           PLP  
0F24: 49 AA        EOR  #$AA
0F26: 31 29        AND  ($29),Y
0F28: AD 32 29     LDA  $2932
0F2B: AA           TAX  
0F2C: 31 00        AND  ($00),Y
0F2E: 62           ???  
0F2F: 0F           ???  
0F30: 03           ???  
0F31: 02           ???  
0F32: 99 22 90     STA  $9022,Y
0F35: 22           ???  
0F36: A3           ???  
0F37: 34           ???  
0F38: 29 3B        AND  #$3B
0F3A: CA           DEX  
0F3B: 28           PLP  
0F3C: C4 28        CPY  $28
0F3E: 49 29        EOR  #$29
0F40: 2C 32 29     BIT  $2932
0F43: 22           ???  
0F44: 29 20        AND  #$20
0F46: 22           ???  
0F47: 41 52        EOR  ($52,X)
0F49: 24 28        BIT  $28
0F4B: 49 29        EOR  #$29
0F4D: A3           ???  
0F4E: 32           ???  
0F4F: 33           ???  
0F50: 29 22        AND  #$22
0F52: 20 2D 20     JSR  $202D
0F55: 22           ???  
0F56: 53           ???  
0F57: 4B           ???  
0F58: 24 28        BIT  $28
0F5A: 53           ???  
0F5B: 31 25        AND  ($25),Y
0F5D: 28           PLP  
0F5E: 49 29        EOR  #$29
0F60: 29 00        AND  #$00
0F62: 69 0F        ADC  #$0F
0F64: 12           ???  
0F65: 02           ???  
0F66: 82           ???  
0F67: 49 00        EOR  #$00
0F69: 86 0F        STX  $0F
0F6B: 17           ???  
0F6C: 02           ???  
0F6D: 99 3A 99     STA  $993A,Y
0F70: A3           ???  
0F71: 31 33        AND  ($33),Y
0F73: 29 22        AND  #$22
0F75: 59 4F 55     EOR  $554F,Y
0F78: 52           ???  
0F79: 20 43 48     JSR  $4843
0F7C: 4F           ???  
0F7D: 49 43        EOR  #$43
0F7F: 45 20        EOR  $20
0F81: 3F           ???  
0F82: 20 22 3A     JSR  $3A22
0F85: 00           BRK  
0F86: C2           ???  
0F87: 0F           ???  
0F88: 1C           ???  
0F89: 02           ???  
0F8A: 97           ???  
0F8B: 32           ???  
0F8C: 31 31        AND  ($31),Y
0F8E: 2C 30 3A     BIT  $3A30
0F91: 97           ???  
0F92: 32           ???  
0F93: 31 34        AND  ($34),Y
0F95: 2C 31 37     BIT  $3731
0F98: AA           TAX  
0F99: 4D 50 AB     EOR  $AB50
0F9C: 4D 31 3A     EOR  $3A31
0F9F: 99 22 91     STA  $9122,Y
0FA2: 05 2D        ORA  $2D
0FA4: 3E 22 3B     ROL  $3B22,X
0FA7: 3A           ???  
0FA8: 97           ???  
0FA9: 32           ???  
0FAA: 31 31        AND  ($31),Y
0FAC: 2C 33 37     BIT  $3733
0FAF: 3A           ???  
0FB0: 99 22 3C     STA  $3C22,Y
0FB3: 2D 22 3B     AND  $3B22
0FB6: 3A           ???  
0FB7: 81 5A        STA  ($5A,X)
0FB9: B2           ???  
0FBA: 30 A4        BMI  $0F60
0FBC: 31 30        AND  ($30),Y
0FBE: 30 3A        BMI  $0FFA
0FC0: 82           ???  
0FC1: 00           BRK  
0FC2: D6 0F        DEC  $0F,X
0FC4: 1D 02 A1     ORA  $A102,X
0FC7: 41 24        EOR  ($24,X)
0FC9: 3A           ???  
0FCA: 8B           ???  
0FCB: 41 24        EOR  ($24,X)
0FCD: B3           ???  
0FCE: B1 22        LDA  ($22),Y
0FD0: 22           ???  
0FD1: A7           ???  
0FD2: 35 34        AND  $34,X
0FD4: 37           ???  
0FD5: 00           BRK  
0FD6: EF           ???  
0FD7: 0F           ???  
0FD8: 1E 02 8B     ASL  $8B02,X
0FDB: 28           PLP  
0FDC: C2           ???  
0FDD: 28           PLP  
0FDE: 35 36        AND  $36,X
0FE0: 33           ???  
0FE1: 32           ???  
0FE2: 30 29        BMI  $100D
0FE4: AF           ???  
0FE5: 31 36        AND  ($36),Y
0FE7: 29 B2        AND  #$B2
0FE9: 30 A7        BMI  $0F92
0FEB: 35 34        AND  $34,X
0FED: 39 00 0D     AND  $0D00,Y
0FF0: 10 1F        BPL  $1011
0FF2: 02           ???  
0FF3: 5A           ???  
0FF4: B2           ???  
0FF5: 33           ???  
0FF6: AB           ???  
0FF7: 28           PLP  
0FF8: C2           ???  
0FF9: 28           PLP  
0FFA: 35 36        AND  $36,X
0FFC: 33           ???  
0FFD: 32           ???  
0FFE: 30 29        BMI  $1029
1000: AF           ???  
1001: 33           ???  
1002: 29 3A        AND  #$3A
1004: 8B           ???  
1005: 5A           ???  
1006: B2           ???  
1007: 30 A7        BMI  $0FB0
1009: 35 34        AND  $34,X
100B: 31 00        AND  ($00),Y
100D: 4E 10 20     LSR  $2010
1010: 02           ???  
1011: 97           ???  
1012: 32           ???  
1013: 31 31        AND  ($31),Y
1015: 2C 30 3A     BIT  $3A30
1018: 97           ???  
1019: 32           ???  
101A: 31 34        AND  ($34),Y
101C: 2C 31 37     BIT  $3731
101F: AA           TAX  
1020: 4D 50 AB     EOR  $AB50
1023: 4D 31 3A     EOR  $3A31
1026: 99 22 91     STA  $9122,Y
1029: 20 20 22     JSR  $2220
102C: 3B           ???  
102D: 3A           ???  
102E: 99 A3 33     STA  $33A3,Y
1031: 37           ???  
1032: 29 22        AND  #$22
1034: 20 20 22     JSR  $2220
1037: 3B           ???  
1038: 3A           ???  
1039: 8B           ???  
103A: 5A           ???  
103B: B2           ???  
103C: 31 A7        AND  ($A7),Y
103E: 4D 50 B2     EOR  $B250
1041: 4D 50 AB     EOR  $AB50
1044: 31 AB        AND  ($AB),Y
1046: 28           PLP  
1047: 4D 50 B2     EOR  $B250
104A: 4D 31 29     EOR  $2931
104D: 00           BRK  
104E: 67           ???  
104F: 10 21        BPL  $1072
1051: 02           ???  
1052: 8B           ???  
1053: 5A           ???  
1054: B2           ???  
1055: 32           ???  
1056: A7           ???  
1057: 4D 50 B2     EOR  $B250
105A: 4D 50 AA     EOR  $AA50
105D: 31 AA        AND  ($AA),Y
105F: 28           PLP  
1060: 4D 50 B2     EOR  $B250
1063: 4D 32 29     EOR  $2932
1066: 00           BRK  
1067: 70 10        BVS  $1079
1069: 22           ???  
106A: 02           ???  
106B: 89           ???  
106C: 35 34        AND  $34,X
106E: 30 00        BMI  $1070
1070: 8E 10 23     STX  $2310
1073: 02           ???  
1074: 5A           ???  
1075: B2           ???  
1076: C6 28        DEC  $28
1078: 41 24        EOR  ($24,X)
107A: 29 AB        AND  #$AB
107C: 34           ???  
107D: 38           SEC  
107E: 3A           ???  
107F: 8B           ???  
1080: 5A           ???  
1081: B3           ???  
1082: 4D 31 B0     EOR  $B031
1085: 5A           ???  
1086: B1 4D        LDA  ($4D),Y
1088: 32           ???  
1089: A7           ???  
108A: 35 34        AND  $34,X
108C: 31 00        AND  ($00),Y
108E: C1 10        CMP  ($10,X)
1090: 25 02        AND  $02
1092: 4D 50 B2     EOR  $B250
1095: 5A           ???  
1096: 3A           ???  
1097: 53           ???  
1098: 4B           ???  
1099: B2           ???  
109A: 53           ???  
109B: 31 25        AND  ($25),Y
109D: 28           PLP  
109E: 4D 50 29     EOR  $2950
10A1: 3A           ???  
10A2: 47           ???  
10A3: 4D B2 C2     EOR  $C2B2
10A6: 28           PLP  
10A7: 35 33        AND  $33,X
10A9: 32           ???  
10AA: 36 36        ROL  $36,X
10AC: 29 3A        AND  #$3A
10AE: 52           ???  
10AF: 50 B2        BVC  $1063
10B1: 30 3A        BMI  $10ED
10B3: 44           ???  
10B4: 4D B2 30     EOR  $30B2
10B7: 3A           ???  
10B8: 52           ???  
10B9: 43           ???  
10BA: B2           ???  
10BB: 35 30        AND  $30,X
10BD: 35 37        AND  $37,X
10BF: 35 00        AND  $00,X
10C1: F1 10        SBC  ($10),Y
10C3: 4E 02 97     LSR  $9702
10C6: 20 35 30     JSR  $3035
10C9: 35 36        AND  $36,X
10CB: 30 2C        BMI  $10F9
10CD: 4D 50 3A     EOR  $3A50
10D0: 97           ???  
10D1: 35 30        AND  $30,X
10D3: 35 36        AND  $36,X
10D5: 31 2C        AND  ($2C),Y
10D7: 53           ???  
10D8: 4B           ???  
10D9: 3A           ???  
10DA: 97           ???  
10DB: 35 30        AND  $30,X
10DD: 35 36        AND  $36,X
10DF: 32           ???  
10E0: 2C 47 4D     BIT  $4D47
10E3: 3A           ???  
10E4: 8B           ???  
10E5: 51 51        EOR  ($51),Y
10E7: B2           ???  
10E8: 30 A7        BMI  $1091
10EA: 89           ???  
10EB: 32           ???  
10EC: 30 30        BMI  $111E
10EE: 30 30        BMI  $1120
10F0: 00           BRK  
10F1: 22           ???  
10F2: 11 57        ORA  ($57),Y
10F4: 02           ???  
10F5: 8D 39 30     STA  $3039
10F8: 30 3A        BMI  $1134
10FA: 56 B2        LSR  $B2,X
10FC: 32           ???  
10FD: 36 3A        ROL  $3A,X
10FF: 8D 38 3A     STA  $3A38
1102: 97           ???  
1103: 5A           ???  
1104: 56 AA        LSR  $AA,X
1106: 36 35        ROL  $35,X
1108: 35 33        AND  $33,X
110A: 37           ???  
110B: 2C 32 35     BIT  $3532
110E: 35 3A        AND  $3A,X
1110: 56 B2        LSR  $B2,X
1112: 36 3A        ROL  $3A,X
1114: 8D 38 3A     STA  $3A38
1117: 8B           ???  
1118: 5A           ???  
1119: 56 B3        LSR  $B3,X
111B: B1 30        LDA  ($30),Y
111D: A7           ???  
111E: 31 30        AND  ($30),Y
1120: 30 00        BMI  $1122
1122: 57           ???  
1123: 11 58        ORA  ($58),Y
1125: 02           ???  
1126: 41 41        EOR  ($41,X)
1128: B2           ???  
1129: 30 3A        BMI  $1165
112B: 42           ???  
112C: B2           ???  
112D: 30 3A        BMI  $1169
112F: 4D 4E B2     EOR  $B24E
1132: 4D 4E AA     EOR  $AA4E
1135: 53           ???  
1136: 4C AD 31     JMP  $31AD
1139: 32           ???  
113A: 3A           ???  
113B: 8B           ???  
113C: 43           ???  
113D: 52           ???  
113E: AA           TAX  
113F: 45 45        EOR  $45
1141: AA           TAX  
1142: 45 58        EOR  $58
1144: B2           ???  
1145: 30 AF        BMI  $10F6
1147: 43           ???  
1148: 46 B3        LSR  $B3
114A: B2           ???  
114B: 31 AF        AND  ($AF),Y
114D: 46 50        LSR  $50
114F: B3           ???  
1150: 34           ???  
1151: 35 A7        AND  $A7,X
1153: 36 31        ROL  $31,X
1155: 30 00        BMI  $1157
1157: 7A           ???  
1158: 11 5D        ORA  ($5D),Y
115A: 02           ???  
115B: 99 A3 31     STA  $31A3,Y
115E: 31 29        AND  ($29),Y
1160: 22           ???  
1161: 9E           ???  
1162: 59 4F 55     EOR  $554F,Y
1165: 27           ???  
1166: 56 45        LSR  $45,X
1168: 20 42 45     JSR  $4542
116B: 45 4E        EOR  $4E
116D: 20 46 49     JSR  $4946
1170: 52           ???  
1171: 45 44        EOR  $44
1173: 20 21 90     JSR  $9021
1176: 22           ???  
1177: 3A           ???  
1178: 99 00 B9     STA  $B900,Y
117B: 11 5F        ORA  ($5F),Y
117D: 02           ???  
117E: 99 22 20     STA  $2022,Y
1181: 46 49        LSR  $49
1183: 4E 41 4C     LSR  $4C41
1186: 20 52 41     JSR  $4152
1189: 4E 4B 3A     LSR  $3A4B
118C: 20 47 53     JSR  $5347
118F: 22           ???  
1190: 52           ???  
1191: 4B           ???  
1192: AA           TAX  
1193: 36 A3        ROL  $A3,X
1195: 32           ???  
1196: 30 29        BMI  $11C1
1198: 22           ???  
1199: 43           ???  
119A: 41 52        EOR  ($52,X)
119C: 45 45        EOR  $45
119E: 52           ???  
119F: 20 54 4F     JSR  $4F54
11A2: 54           ???  
11A3: 41 4C        EOR  ($4C,X)
11A5: 3A           ???  
11A6: 20 24 22     JSR  $2224
11A9: CA           DEX  
11AA: 28           PLP  
11AB: C4 28        CPY  $28
11AD: 4D 4E 29     EOR  $294E
11B0: 2C 32 29     BIT  $2932
11B3: 3A           ???  
11B4: 89           ???  
11B5: 37           ???  
11B6: 30 30        BMI  $11E8
11B8: 00           BRK  
11B9: CD 11 62     CMP  $6211
11BC: 02           ???  
11BD: 8B           ???  
11BE: 43           ???  
11BF: 32           ???  
11C0: B1 33        LDA  ($33),Y
11C2: 30 B0        BMI  $1174
11C4: 52           ???  
11C5: 4B           ???  
11C6: B2           ???  
11C7: 37           ???  
11C8: A7           ???  
11C9: 36 32        ROL  $32,X
11CB: 30 00        BMI  $11CD
11CD: 08           PHP  
11CE: 12           ???  
11CF: 67           ???  
11D0: 02           ???  
11D1: 52           ???  
11D2: 4B           ???  
11D3: B2           ???  
11D4: 52           ???  
11D5: 4B           ???  
11D6: AA           TAX  
11D7: 31 3A        AND  ($3A),Y
11D9: 99 22 9E     STA  $9E22,Y
11DC: 20 20 20     JSR  $2020
11DF: 20 20 20     JSR  $2020
11E2: 59 4F 55     EOR  $554F,Y
11E5: 27           ???  
11E6: 56 45        LSR  $45,X
11E8: 20 42 45     JSR  $4542
11EB: 45 4E        EOR  $4E
11ED: 20 50 52     JSR  $5250
11F0: 4F           ???  
11F1: 4D 4F 54     EOR  $544F
11F4: 45 44        EOR  $44
11F6: 20 54 4F     JSR  $4F54
11F9: 20 47 53     JSR  $5347
11FC: 22           ???  
11FD: 52           ???  
11FE: 4B           ???  
11FF: AA           TAX  
1200: 36 22        ROL  $22,X
1202: 21 90        AND  ($90,X)
1204: 22           ???  
1205: 3A           ???  
1206: 99 00 28     STA  $2800,Y
1209: 12           ???  
120A: 6C 02 42     JMP  ($4202)
120D: B2           ???  
120E: 31 30        AND  ($30),Y
1210: 30 AC        BMI  $11BE
1212: 28           PLP  
1213: 43           ???  
1214: 50 AB        BVC  $11C1
1216: 46 50        LSR  $50
1218: AA           TAX  
1219: 32           ???  
121A: AC 45 4C     LDY  $4C45
121D: 29 3A        AND  #$3A
121F: 8B           ???  
1220: 42           ???  
1221: B3           ???  
1222: 30 A7        BMI  $11CB
1224: 42           ???  
1225: B2           ???  
1226: 30 00        BMI  $1228
1228: 62           ???  
1229: 12           ???  
122A: 6D 02 99     ADC  $9902
122D: A3           ???  
122E: 37           ???  
122F: 29 22        AND  #$22
1231: 53           ???  
1232: 41 4C        EOR  ($4C,X)
1234: 41 52        EOR  ($52,X)
1236: 59 3A 20     EOR  $203A,Y
1239: 24 22        BIT  $22
123B: CA           DEX  
123C: 28           PLP  
123D: C4 28        CPY  $28
123F: 53           ???  
1240: 4C AD 31     JMP  $31AD
1243: 32           ???  
1244: 29 2C        AND  #$2C
1246: 32           ???  
1247: 29 A3        AND  #$A3
1249: 32           ???  
124A: 31 29        AND  ($29),Y
124C: 22           ???  
124D: 20 20 42     JSR  $4220
1250: 4F           ???  
1251: 4E 55 53     LSR  $5355
1254: 3A           ???  
1255: 20 24 22     JSR  $2224
1258: CA           DEX  
1259: 28           PLP  
125A: C4 28        CPY  $28
125C: 42           ???  
125D: 29 2C        AND  #$2C
125F: 32           ???  
1260: 29 00        AND  #$00
1262: 96 12        STX  $12,Y
1264: 6E 02 4D     ROR  $4D02
1267: 4E B2 4D     LSR  $4DB2
126A: 4E AA 42     LSR  $42AA
126D: 3A           ???  
126E: 99 3A 99     STA  $993A,Y
1271: A3           ???  
1272: 31 31        AND  ($31),Y
1274: 29 22        AND  #$22
1276: 43           ???  
1277: 41 52        EOR  ($52,X)
1279: 45 45        EOR  $45
127B: 52           ???  
127C: 20 54 4F     JSR  $4F54
127F: 54           ???  
1280: 41 4C        EOR  ($4C,X)
1282: 3A           ???  
1283: 20 24 22     JSR  $2224
1286: CA           DEX  
1287: 28           PLP  
1288: C4 28        CPY  $28
128A: 4D 4E 29     EOR  $294E
128D: 2C 32 29     BIT  $2932
1290: 3A           ???  
1291: 41 41        EOR  ($41,X)
1293: B2           ???  
1294: 31 00        AND  ($00),Y
1296: CC 12 BC     CPY  $BC12
1299: 02           ???  
129A: 99 3A 99     STA  $993A,Y
129D: A3           ???  
129E: 31 33        AND  ($33),Y
12A0: 29 22        AND  #$22
12A2: 05 12        ORA  $12
12A4: DC           ???  
12A5: DD CA DF     CMP  $DFCA,X
12A8: A6 A7        LDX  $A7
12AA: D0 D1        BNE  $127D
12AC: DC           ???  
12AD: DD DA DB     CMP  $DBDA,X
12B0: A4 A5        LDY  $A5
12B2: 22           ???  
12B3: 3A           ???  
12B4: 99 A3 31     STA  $31A3,Y
12B7: 33           ???  
12B8: 29 22        AND  #$22
12BA: 12           ???  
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
12CC: FC           ???  
12CD: 12           ???  
12CE: C1 02        CMP  ($02,X)
12D0: 42           ???  
12D1: B2           ???  
12D2: C2           ???  
12D3: 28           PLP  
12D4: 32           ???  
12D5: 31 34        AND  ($34),Y
12D7: 29 3A        AND  #$3A
12D9: 5A           ???  
12DA: 56 B2        LSR  $B2,X
12DC: 31 3A        AND  ($3A),Y
12DE: 8B           ???  
12DF: 41 41        EOR  ($41,X)
12E1: B2           ???  
12E2: 30 A7        BMI  $128B
12E4: 99 A3 31     STA  $31A3,Y
12E7: 31 29        AND  ($29),Y
12E9: 22           ???  
12EA: 31 29        AND  ($29),Y
12EC: 20 4E 45     JSR  $454E
12EF: 57           ???  
12F0: 20 47 41     JSR  $4147
12F3: 4D 45 22     EOR  $2245
12F6: 3A           ???  
12F7: 89           ???  
12F8: 37           ???  
12F9: 31 30        AND  ($30),Y
12FB: 00           BRK  
12FC: 1A           ???  
12FD: 13           ???  
12FE: C3           ???  
12FF: 02           ???  
1300: 99 A3 31     STA  $31A3,Y
1303: 31 29        AND  ($29),Y
1305: 22           ???  
1306: 31 29        AND  ($29),Y
1308: 20 43 4F     JSR  $4F43
130B: 4E 54 49     LSR  $4954
130E: 4E 55 45     LSR  $4555
1311: 20 43 41     JSR  $4143
1314: 52           ???  
1315: 45 45        EOR  $45
1317: 52           ???  
1318: 22           ???  
1319: 00           BRK  
131A: 4E 13 C6     LSR  $C613
131D: 02           ???  
131E: 99 A3 31     STA  $31A3,Y
1321: 31 29        AND  ($29),Y
1323: 22           ???  
1324: 32           ???  
1325: 29 20        AND  #$20
1327: 49 4E        EOR  #$4E
1329: 53           ???  
132A: 54           ???  
132B: 41 4E        EOR  ($4E,X)
132D: 54           ???  
132E: 20 52 45     JSR  $4552
1331: 50 4C        BVC  $137F
1333: 41 59        EOR  ($59,X)
1335: 22           ???  
1336: 3A           ???  
1337: 99 A3 31     STA  $31A3,Y
133A: 31 29        AND  ($29),Y
133C: 22           ???  
133D: 33           ???  
133E: 29 20        AND  #$20
1340: 53           ???  
1341: 41 56        EOR  ($56,X)
1343: 45 20        EOR  $20
1345: 52           ???  
1346: 45 50        EOR  $50
1348: 4C 41 59     JMP  $5941
134B: 22           ???  
134C: 3B           ???  
134D: 00           BRK  
134E: 79 13 D0     ADC  $D013,Y
1351: 02           ???  
1352: 8B           ???  
1353: 41 41        EOR  ($41,X)
1355: B2           ???  
1356: 31 A7        AND  ($A7),Y
1358: 99 3A 99     STA  $993A,Y
135B: A3           ???  
135C: 31 31        AND  ($31),Y
135E: 29 22        AND  #$22
1360: 34           ???  
1361: 29 20        AND  #$20
1363: 52           ???  
1364: 45 53        EOR  $53
1366: 54           ???  
1367: 41 52        EOR  ($52,X)
1369: 54           ???  
136A: 20 45 4E     JSR  $4E45
136D: 54           ???  
136E: 49 52        EOR  #$52
1370: 45 20        EOR  $20
1372: 47           ???  
1373: 41 4D        EOR  ($4D,X)
1375: 45 22        EOR  $22
1377: 3B           ???  
1378: 00           BRK  
1379: B1 13        LDA  ($13),Y
137B: E4 02        CPX  $02
137D: 97           ???  
137E: 32           ???  
137F: 31 34        AND  ($34),Y
1381: 2C 42 AA     BIT  $AA42
1384: 5A           ???  
1385: 56 3A        LSR  $3A,X
1387: 97           ???  
1388: 32           ???  
1389: 31 31        AND  ($31),Y
138B: 2C 35 3A     BIT  $3A35
138E: 99 22 91     STA  $9122,Y
1391: 05 2D        ORA  $2D
1393: 3E 22 3B     ROL  $3B22,X
1396: 3A           ???  
1397: 97           ???  
1398: 32           ???  
1399: 31 31        AND  ($31),Y
139B: 2C 33 35     BIT  $3533
139E: 3A           ???  
139F: 99 22 3C     STA  $3C22,Y
13A2: 2D 22 3B     AND  $3B22
13A5: 3A           ???  
13A6: 81 5A        STA  ($5A,X)
13A8: B2           ???  
13A9: 30 A4        BMI  $134F
13AB: 31 30        AND  ($30),Y
13AD: 30 3A        BMI  $13E9
13AF: 82           ???  
13B0: 00           BRK  
13B1: C5 13        CMP  $13
13B3: E5 02        SBC  $02
13B5: A1 41        LDA  ($41,X)
13B7: 24 3A        BIT  $3A
13B9: 8B           ???  
13BA: 41 24        EOR  ($24,X)
13BC: B3           ???  
13BD: B1 22        LDA  ($22),Y
13BF: 22           ???  
13C0: A7           ???  
13C1: 37           ???  
13C2: 34           ???  
13C3: 37           ???  
13C4: 00           BRK  
13C5: DE 13 E6     DEC  $E613,X
13C8: 02           ???  
13C9: 8B           ???  
13CA: 28           PLP  
13CB: C2           ???  
13CC: 28           PLP  
13CD: 35 36        AND  $36,X
13CF: 33           ???  
13D0: 32           ???  
13D1: 30 29        BMI  $13FC
13D3: AF           ???  
13D4: 31 36        AND  ($36),Y
13D6: 29 B2        AND  #$B2
13D8: 30 A7        BMI  $1381
13DA: 37           ???  
13DB: 35 30        AND  $30,X
13DD: 00           BRK  
13DE: FC           ???  
13DF: 13           ???  
13E0: E7           ???  
13E1: 02           ???  
13E2: 5A           ???  
13E3: B2           ???  
13E4: 33           ???  
13E5: AB           ???  
13E6: 28           PLP  
13E7: C2           ???  
13E8: 28           PLP  
13E9: 35 36        AND  $36,X
13EB: 33           ???  
13EC: 32           ???  
13ED: 30 29        BMI  $1418
13EF: AF           ???  
13F0: 33           ???  
13F1: 29 3A        AND  #$3A
13F3: 8B           ???  
13F4: 5A           ???  
13F5: B2           ???  
13F6: 30 A7        BMI  $139F
13F8: 37           ???  
13F9: 34           ???  
13FA: 31 00        AND  ($00),Y
13FC: 38           SEC  
13FD: 14           ???  
13FE: E8           INX  
13FF: 02           ???  
1400: 97           ???  
1401: 32           ???  
1402: 31 34        AND  ($34),Y
1404: 2C 42 AA     BIT  $AA42
1407: 5A           ???  
1408: 56 3A        LSR  $3A,X
140A: 97           ???  
140B: 32           ???  
140C: 31 31        AND  ($31),Y
140E: 2C 35 3A     BIT  $3A35
1411: 99 22 91     STA  $9122,Y
1414: 20 20 22     JSR  $2220
1417: 3B           ???  
1418: 3A           ???  
1419: 99 A3 33     STA  $33A3,Y
141C: 35 29        AND  $29,X
141E: 22           ???  
141F: 20 20 22     JSR  $2220
1422: 3B           ???  
1423: 3A           ???  
1424: 8B           ???  
1425: 5A           ???  
1426: B2           ???  
1427: 31 A7        AND  ($A7),Y
1429: 5A           ???  
142A: 56 B2        LSR  $B2,X
142C: 5A           ???  
142D: 56 AB        LSR  $AB,X
142F: 31 AB        AND  ($AB),Y
1431: 28           PLP  
1432: 5A           ???  
1433: 56 B2        LSR  $B2,X
1435: 31 29        AND  ($29),Y
1437: 00           BRK  
1438: 53           ???  
1439: 14           ???  
143A: E9 02        SBC  #$02
143C: 8B           ???  
143D: 5A           ???  
143E: B2           ???  
143F: 32           ???  
1440: A7           ???  
1441: 5A           ???  
1442: 56 B2        LSR  $B2,X
1444: 5A           ???  
1445: 56 AA        LSR  $AA,X
1447: 31 AA        AND  ($AA),Y
1449: 28           PLP  
144A: 5A           ???  
144B: 56 B2        LSR  $B2,X
144D: 33           ???  
144E: AA           TAX  
144F: 41 41        EOR  ($41,X)
1451: 29 00        AND  #$00
1453: 5C           ???  
1454: 14           ???  
1455: EA           NOP  
1456: 02           ???  
1457: 89           ???  
1458: 37           ???  
1459: 34           ???  
145A: 30 00        BMI  $145C
145C: 7B           ???  
145D: 14           ???  
145E: EB           ???  
145F: 02           ???  
1460: 5A           ???  
1461: B2           ???  
1462: C6 28        DEC  $28
1464: 41 24        EOR  ($24,X)
1466: 29 AB        AND  #$AB
1468: 34           ???  
1469: 38           SEC  
146A: 3A           ???  
146B: 8B           ???  
146C: 5A           ???  
146D: B3           ???  
146E: 31 B0        AND  ($B0),Y
1470: 5A           ???  
1471: B1 33        LDA  ($33),Y
1473: AA           TAX  
1474: 41 41        EOR  ($41,X)
1476: A7           ???  
1477: 37           ???  
1478: 34           ???  
1479: 31 00        AND  ($00),Y
147B: 94 14        STY  $14,X
147D: EE 02 5A     INC  $5A02
1480: 56 B2        LSR  $B2,X
1482: 5A           ???  
1483: 3A           ???  
1484: 8B           ???  
1485: 41 41        EOR  ($41,X)
1487: B2           ???  
1488: 30 AF        BMI  $1439
148A: 5A           ???  
148B: 56 B2        LSR  $B2,X
148D: 31 A7        AND  ($A7),Y
148F: 5A           ???  
1490: 56 B2        LSR  $B2,X
1492: 34           ???  
1493: 00           BRK  
1494: B2           ???  
1495: 14           ???  
1496: EF           ???  
1497: 02           ???  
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
14AC: 89           ???  
14AD: 31 30        AND  ($30),Y
14AF: 30 30        BMI  $14E1
14B1: 00           BRK  
14B2: CE 14 20     DEC  $2014
14B5: 03           ???  
14B6: 52           ???  
14B7: 50 B2        BVC  $146B
14B9: 35 30        AND  $30,X
14BB: 35 37        AND  $37,X
14BD: 36 3A        ROL  $3A,X
14BF: 52           ???  
14C0: 43           ???  
14C1: B2           ???  
14C2: 30 3A        BMI  $14FE
14C4: 8D 39 30     STA  $3039
14C7: 30 3A        BMI  $1503
14C9: 89           ???  
14CA: 37           ???  
14CB: 30 30        BMI  $14FD
14CD: 00           BRK  
14CE: 0E 15 52     ASL  $5215
14D1: 03           ???  
14D2: 8D 31 33     STA  $3331
14D5: 35 30        AND  $30,X
14D7: 30 3A        BMI  $1513
14D9: 97           ???  
14DA: 32           ???  
14DB: 31 34        AND  ($34),Y
14DD: 2C 37 3A     BIT  $3A37
14E0: 99 3A 99     STA  $993A,Y
14E3: 22           ???  
14E4: 05 20        ORA  $20
14E6: 2D 2D 2D     AND  $2D2D
14E9: 2D 2D 49     AND  $492D
14EC: 4E 53 45     LSR  $4553
14EF: 52           ???  
14F0: 54           ???  
14F1: 20 46 4F     JSR  $4F46
14F4: 52           ???  
14F5: 4D 41 54     EOR  $5441
14F8: 54           ???  
14F9: 45 44        EOR  $44
14FB: 20 52 45     JSR  $4552
14FE: 50 4C        BVC  $154C
1500: 41 59        EOR  ($59,X)
1502: 20 44 49     JSR  $4944
1505: 53           ???  
1506: 4B           ???  
1507: 2D 2D 2D     AND  $2D2D
150A: 2D 2D 22     AND  $222D
150D: 00           BRK  
150E: 41 15        EOR  ($15,X)
1510: 54           ???  
1511: 03           ???  
1512: 99 3A 46     STA  $463A,Y
1515: 24 B2        BIT  $B2
1517: 22           ???  
1518: 22           ???  
1519: 3A           ???  
151A: 85 22        STA  $22
151C: 90 20        BCC  $153E
151E: 20 20 20     JSR  $2020
1521: 20 20 20     JSR  $2020
1524: 20 52 45     JSR  $4552
1527: 50 4C        BVC  $1575
1529: 41 59        EOR  ($59,X)
152B: 20 4E 41     JSR  $414E
152E: 4D 45 20     EOR  $2045
1531: 22           ???  
1532: 3B           ???  
1533: 46 24        LSR  $24
1535: 3A           ???  
1536: 8B           ???  
1537: 46 24        LSR  $24
1539: B2           ???  
153A: 22           ???  
153B: 22           ???  
153C: A7           ???  
153D: 38           SEC  
153E: 38           SEC  
153F: 30 00        BMI  $1541
1541: 68           PLA  
1542: 15 57        ORA  $57,X
1544: 03           ???  
1545: 99 3A 99     STA  $993A,Y
1548: 22           ???  
1549: 20 20 20     JSR  $2020
154C: 20 20 20     JSR  $2020
154F: 20 20 53     JSR  $5320
1552: 41 56        EOR  ($56,X)
1554: 49 4E        EOR  #$4E
1556: 47           ???  
1557: 20 54 4F     JSR  $4F54
155A: 20 44 49     JSR  $4944
155D: 53           ???  
155E: 4B           ???  
155F: 2E 2E 2E     ROL  $2E2E
1562: 22           ???  
1563: 3A           ???  
1564: 8D 31 30     STA  $3031
1567: 00           BRK  
1568: 93           ???  
1569: 15 5C        ORA  $5C,X
156B: 03           ???  
156C: 8D 31 36     STA  $3631
156F: 35 32        AND  $32,X
1571: 30 3A        BMI  $15AD
1573: 97           ???  
1574: 32           ???  
1575: 35 31        AND  $31,X
1577: 2C 31 32     BIT  $3231
157A: 38           SEC  
157B: 3A           ???  
157C: 97           ???  
157D: 32           ???  
157E: 35 32        AND  $32,X
1580: 2C 31 39     BIT  $3931
1583: 37           ???  
1584: 3A           ???  
1585: 97           ???  
1586: 41 31        EOR  ($31,X)
1588: 2C 30 3A     BIT  $3A30
158B: 97           ???  
158C: 41 32        EOR  ($32,X)
158E: 2C 32 30     BIT  $3032
1591: 30 00        BMI  $1593
1593: C7           ???  
1594: 15 5E        ORA  $5E,X
1596: 03           ???  
1597: 97           ???  
1598: 41 30        EOR  ($30,X)
159A: 2C 32 35     BIT  $3532
159D: 31 3A        AND  ($3A),Y
159F: 97           ???  
15A0: 41 34        EOR  ($34,X)
15A2: 2C 32 31     BIT  $3132
15A5: 36 3A        ROL  $3A,X
15A7: 97           ???  
15A8: 41 35        EOR  ($35,X)
15AA: 2C 32 35     BIT  $3532
15AD: 35 3A        AND  $3A,X
15AF: 9E           ???  
15B0: 4B           ???  
15B1: 45 52        EOR  $52
15B3: 4E 45 4C     LSR  $4C45
15B6: 3A           ???  
15B7: 8D 39 30     STA  $3039
15BA: 32           ???  
15BB: 30 3A        BMI  $15F7
15BD: 8B           ???  
15BE: 45 45        EOR  $45
15C0: B2           ???  
15C1: 30 A7        BMI  $156A
15C3: 38           SEC  
15C4: 38           SEC  
15C5: 30 00        BMI  $15C7
15C7: E7           ???  
15C8: 15 68        ORA  $68,X
15CA: 03           ???  
15CB: 99 3A 99     STA  $993A,Y
15CE: A3           ???  
15CF: 36 29        ROL  $29,X
15D1: 22           ???  
15D2: 9E           ???  
15D3: 22           ???  
15D4: 41 24        EOR  ($24,X)
15D6: 22           ???  
15D7: 2C 20 53     BIT  $5320
15DA: 41 56        EOR  ($56,X)
15DC: 45 20        EOR  $20
15DE: 41 42        EOR  ($42,X)
15E0: 4F           ???  
15E1: 52           ???  
15E2: 54           ???  
15E3: 45 44        EOR  $44
15E5: 22           ???  
15E6: 00           BRK  
15E7: F5 15        SBC  $15,X
15E9: 70 03        BVS  $15EE
15EB: 8D 32 34     STA  $3432
15EE: 30 3A        BMI  $162A
15F0: 89           ???  
15F1: 37           ???  
15F2: 30 30        BMI  $1624
15F4: 00           BRK  
15F5: 2E 16 84     ROL  $8416
15F8: 03           ???  
15F9: 99 22 93     STA  $9322,Y
15FC: 22           ???  
15FD: 3B           ???  
15FE: 3A           ???  
15FF: 97           ???  
1600: 41 30        EOR  ($30,X)
1602: 2C 30 3A     BIT  $3A30
1605: 97           ???  
1606: 41 32        EOR  ($32,X)
1608: 2C A5 20     BIT  $20A5
160B: 4C 42 28     JMP  $2842
160E: 53           ???  
160F: 56 29        LSR  $29,X
1611: 3A           ???  
1612: 97           ???  
1613: 41 33        EOR  ($33,X)
1615: 2C 53 56     BIT  $5653
1618: AD 4B 50     LDA  $504B
161B: 3A           ???  
161C: 97           ???  
161D: 41 34        EOR  ($34,X)
161F: 2C 31 32     BIT  $3231
1622: 38           SEC  
1623: 3A           ???  
1624: 97           ???  
1625: 41 35        EOR  ($35,X)
1627: 2C 30 3A     BIT  $3A30
162A: 9E           ???  
162B: 53           ???  
162C: 42           ???  
162D: 00           BRK  
162E: 5B           ???  
162F: 16 8E        ASL  $8E,X
1631: 03           ???  
1632: 56 B2        LSR  $B2,X
1634: 32           ???  
1635: 32           ???  
1636: 3A           ???  
1637: 5A           ???  
1638: 56 B2        LSR  $B2,X
163A: 37           ???  
163B: 3A           ???  
163C: 8D 37 3A     STA  $3A37
163F: 56 B2        LSR  $B2,X
1641: 32           ???  
1642: 37           ???  
1643: 3A           ???  
1644: 5A           ???  
1645: 56 B2        LSR  $B2,X
1647: 52           ???  
1648: 50 3A        BVC  $1684
164A: 8D 37 3A     STA  $3A37
164D: 56 B2        LSR  $B2,X
164F: 33           ???  
1650: 30 3A        BMI  $168C
1652: 5A           ???  
1653: 56 B2        LSR  $B2,X
1655: 44           ???  
1656: 4D 3A 8D     EOR  $8D3A
1659: 37           ???  
165A: 00           BRK  
165B: 87           ???  
165C: 16 98        ASL  $98,X
165E: 03           ???  
165F: 56 B2        LSR  $B2,X
1661: 32           ???  
1662: 36 3A        ROL  $3A,X
1664: 5A           ???  
1665: 56 B2        LSR  $B2,X
1667: 52           ???  
1668: 43           ???  
1669: 3A           ???  
166A: 8D 37 3A     STA  $3A37
166D: 56 B2        LSR  $B2,X
166F: 31 31        AND  ($31),Y
1671: 3A           ???  
1672: 5A           ???  
1673: 56 B2        LSR  $B2,X
1675: C2           ???  
1676: 28           PLP  
1677: 35 30        AND  $30,X
1679: 35 36        AND  $36,X
167B: 30 29        BMI  $16A6
167D: AB           ???  
167E: 4D AA 32     EOR  $32AA
1681: 34           ???  
1682: 33           ???  
1683: 3A           ???  
1684: 8D 37 00     STA  $0037
1687: BB           ???  
1688: 16 99        ASL  $99,X
168A: 03           ???  
168B: 56 B2        LSR  $B2,X
168D: 33           ???  
168E: 31 3A        AND  ($3A),Y
1690: 5A           ???  
1691: 56 B2        LSR  $B2,X
1693: 35 3A        AND  $3A,X
1695: 8D 37 3A     STA  $3A37
1698: 56 B2        LSR  $B2,X
169A: 33           ???  
169B: 33           ???  
169C: 3A           ???  
169D: 5A           ???  
169E: 56 B2        LSR  $B2,X
16A0: 38           SEC  
16A1: 3A           ???  
16A2: 8D 37 3A     STA  $3A37
16A5: 56 B2        LSR  $B2,X
16A7: 33           ???  
16A8: 34           ???  
16A9: 3A           ???  
16AA: 8D 37 3A     STA  $3A37
16AD: 56 B2        LSR  $B2,X
16AF: 33           ???  
16B0: 35 3A        AND  $3A,X
16B2: 5A           ???  
16B3: 56 B2        LSR  $B2,X
16B5: 33           ???  
16B6: 33           ???  
16B7: 3A           ???  
16B8: 8D 37 00     STA  $0037
16BB: E9 16        SBC  #$16
16BD: 9A           TXS  
16BE: 03           ???  
16BF: 97           ???  
16C0: 32           ???  
16C1: 35 31        AND  $31,X
16C3: 2C C2 28     BIT  $28C2
16C6: 35 30        AND  $30,X
16C8: 35 36        AND  $36,X
16CA: 32           ???  
16CB: 29 3A        AND  #$3A
16CD: 4D B2 C2     EOR  $C2B2
16D0: 28           PLP  
16D1: 35 30        AND  $30,X
16D3: 35 36        AND  $36,X
16D5: 30 29        BMI  $1700
16D7: 3A           ???  
16D8: 8B           ???  
16D9: C2           ???  
16DA: 28           PLP  
16DB: 33           ???  
16DC: 38           SEC  
16DD: 35 38        AND  $38,X
16DF: 36 29        ROL  $29,X
16E1: B3           ???  
16E2: B1 4D        LDA  ($4D),Y
16E4: A7           ???  
16E5: 39 32 34     AND  $3432,Y
16E8: 00           BRK  
16E9: 20 17 9B     JSR  $9B17
16EC: 03           ???  
16ED: 97           ???  
16EE: 41 30        EOR  ($30,X)
16F0: 2C 30 3A     BIT  $3A30
16F3: 97           ???  
16F4: 41 31        EOR  ($31,X)
16F6: 2C 32 31     BIT  $3132
16F9: 36 3A        ROL  $3A,X
16FB: 97           ???  
16FC: 41 32        EOR  ($32,X)
16FE: 2C 30 3A     BIT  $3A30
1701: 97           ???  
1702: 41 33        EOR  ($33,X)
1704: 2C 32 32     BIT  $3232
1707: 34           ???  
1708: 3A           ???  
1709: 97           ???  
170A: 41 34        EOR  ($34,X)
170C: 2C 30 3A     BIT  $3A30
170F: 97           ???  
1710: 41 35        EOR  ($35,X)
1712: 2C 38 3A     BIT  $3A38
1715: 9E           ???  
1716: 4D 36 34     EOR  $3436
1719: 4B           ???  
171A: 3A           ???  
171B: 89           ???  
171C: 39 33 32     AND  $3233,Y
171F: 00           BRK  
1720: 60           RTS  
1721: 17           ???  
1722: 9C           ???  
1723: 03           ???  
1724: 99 22 90     STA  $9022,Y
1727: 22           ???  
1728: 3A           ???  
1729: 97           ???  
172A: 32           ???  
172B: 31 34        AND  ($34),Y
172D: 2C 39 3A     BIT  $3A39
1730: 99 3A 46     STA  $463A,Y
1733: 24 B2        BIT  $B2
1735: 22           ???  
1736: 4D 4F 56     EOR  $564F
1739: 49 4E        EOR  #$4E
173B: 47           ???  
173C: 20 54 4F     JSR  $4F54
173F: 20 22 AA     JSR  $AA22
1742: 41 52        EOR  ($52,X)
1744: 24 28        BIT  $28
1746: 4D 29 3A     EOR  $3A29
1749: 97           ???  
174A: 32           ???  
174B: 31 31        AND  ($31),Y
174D: 2C 28 34     BIT  $3428
1750: 30 AB        BMI  $16FD
1752: C3           ???  
1753: 28           PLP  
1754: 46 24        LSR  $24
1756: 29 29        AND  #$29
1758: AD 32 3A     LDA  $3A32
175B: 99 46 24     STA  $2446,Y
175E: 3B           ???  
175F: 00           BRK  
1760: 99 17 A0     STA  $A017,Y
1763: 03           ???  
1764: 46 24        LSR  $24
1766: B2           ???  
1767: C7           ???  
1768: 28           PLP  
1769: 4D AA 34     EOR  $34AA
176C: 38           SEC  
176D: 29 3A        AND  #$3A
176F: 42           ???  
1770: 46 B2        LSR  $B2
1772: 35 37        AND  $37,X
1774: 33           ???  
1775: 34           ???  
1776: 34           ???  
1777: 3A           ???  
1778: 8D 39 35     STA  $3539
177B: 30 30        BMI  $17AD
177D: 3A           ???  
177E: 46 24        LSR  $24
1780: B2           ???  
1781: C7           ???  
1782: 28           PLP  
1783: 4D AA 36     EOR  $36AA
1786: 34           ???  
1787: 29 3A        AND  #$3A
1789: 8D 39 30     STA  $3039
178C: 30 30        BMI  $17BE
178E: 3A           ???  
178F: 97           ???  
1790: 33           ???  
1791: 38           SEC  
1792: 34           ???  
1793: 34           ???  
1794: 37           ???  
1795: 2C 32 30     BIT  $3032
1798: 00           BRK  
1799: B6 17        LDX  $17,Y
179B: A1 03        LDA  ($03,X)
179D: 97           ???  
179E: 33           ???  
179F: 38           SEC  
17A0: 33           ???  
17A1: 30 36        BMI  $17D9
17A3: 2C 39 30     BIT  $3039
17A6: 3A           ???  
17A7: 8B           ???  
17A8: 45 45        EOR  $45
17AA: B1 30        LDA  ($30),Y
17AC: A7           ???  
17AD: 8D 31 33     STA  $3331
17B0: 35 30        AND  $30,X
17B2: 30 3A        BMI  $17EE
17B4: 8E 00 E8     STX  $E800
17B7: 17           ???  
17B8: A2 03        LDX  #$03
17BA: 97           ???  
17BB: 41 30        EOR  ($30,X)
17BD: 2C 30 3A     BIT  $3A30
17C0: 97           ???  
17C1: 41 31        EOR  ($31,X)
17C3: 2C 32 32     BIT  $3232
17C6: 34           ???  
17C7: 3A           ???  
17C8: 97           ???  
17C9: 41 32        EOR  ($32,X)
17CB: 2C 30 3A     BIT  $3A30
17CE: 97           ???  
17CF: 41 33        EOR  ($33,X)
17D1: 2C 32 31     BIT  $3132
17D4: 36 3A        ROL  $3A,X
17D6: 97           ???  
17D7: 41 34        EOR  ($34,X)
17D9: 2C 30 3A     BIT  $3A30
17DC: 97           ???  
17DD: 41 35        EOR  ($35,X)
17DF: 2C 38 3A     BIT  $3A38
17E2: 9E           ???  
17E3: 4D 36 34     EOR  $3436
17E6: 4B           ???  
17E7: 00           BRK  
17E8: 1B           ???  
17E9: 18           CLC  
17EA: A3           ???  
17EB: 03           ???  
17EC: 97           ???  
17ED: 41 30        EOR  ($30,X)
17EF: 2C 31 32     BIT  $3231
17F2: 3A           ???  
17F3: 97           ???  
17F4: 41 31        EOR  ($31,X)
17F6: 2C 32 35     BIT  $3532
17F9: 33           ???  
17FA: 3A           ???  
17FB: 97           ???  
17FC: 41 32        EOR  ($32,X)
17FE: 2C 30 3A     BIT  $3A30
1801: 97           ???  
1802: 41 33        EOR  ($33,X)
1804: 2C 31 32     BIT  $3231
1807: 38           SEC  
1808: 3A           ???  
1809: 97           ???  
180A: 41 34        EOR  ($34,X)
180C: 2C 39 3A     BIT  $3A39
180F: 97           ???  
1810: 41 35        EOR  ($35,X)
1812: 2C 30 3A     BIT  $3A30
1815: 9E           ???  
1816: 4D 36 34     EOR  $3436
1819: 4B           ???  
181A: 00           BRK  
181B: 42           ???  
181C: 18           CLC  
181D: A4 03        LDY  $03
181F: 53           ???  
1820: B2           ???  
1821: C2           ???  
1822: 28           PLP  
1823: 35 30        AND  $30,X
1825: 35 36        AND  $36,X
1827: 31 29        AND  ($29),Y
1829: 3A           ???  
182A: 56 B2        LSR  $B2,X
182C: 33           ???  
182D: 36 3A        ROL  $3A,X
182F: 5A           ???  
1830: 56 B2        LSR  $B2,X
1832: 53           ???  
1833: 3A           ???  
1834: 8D 37 3A     STA  $3A37
1837: 44           ???  
1838: 4E B2 32     LSR  $32B2
183B: AC 53 AA     LDY  $AA53
183E: 4D AA 32     EOR  $32AA
1841: 00           BRK  
1842: 7B           ???  
1843: 18           CLC  
1844: A5 03        LDA  $03
1846: 97           ???  
1847: 33           ???  
1848: 38           SEC  
1849: 33           ???  
184A: 33           ???  
184B: 30 2C        BMI  $1879
184D: 32           ???  
184E: 35 35        AND  $35,X
1850: 3A           ???  
1851: 97           ???  
1852: 33           ???  
1853: 38           SEC  
1854: 33           ???  
1855: 34           ???  
1856: 36 2C        ROL  $2C,X
1858: 32           ???  
1859: 35 35        AND  $35,X
185B: 3A           ???  
185C: 97           ???  
185D: 33           ???  
185E: 38           SEC  
185F: 33           ???  
1860: 36 32        ROL  $32,X
1862: 2C 32 35     BIT  $3532
1865: 35 3A        AND  $3A,X
1867: 97           ???  
1868: 33           ???  
1869: 38           SEC  
186A: 37           ???  
186B: 36 36        ROL  $36,X
186D: 2C C2 28     BIT  $28C2
1870: 33           ???  
1871: 38           SEC  
1872: 37           ???  
1873: 36 36        ROL  $36,X
1875: 29 AF        AND  #$AF
1877: 32           ???  
1878: 34           ???  
1879: 39 00 AF     AND  $AF00,Y
187C: 18           CLC  
187D: A6 03        LDX  $03
187F: 97           ???  
1880: 33           ???  
1881: 38           SEC  
1882: 33           ???  
1883: 31 34        AND  ($34),Y
1885: 2C 32 35     BIT  $3532
1888: 35 3A        AND  $3A,X
188A: 8B           ???  
188B: 28           PLP  
188C: 53           ???  
188D: B3           ???  
188E: 34           ???  
188F: AF           ???  
1890: 28           PLP  
1891: 53           ???  
1892: B2           ???  
1893: 31 B0        AND  ($B0),Y
1895: 4D B3 B1     EOR  $B1B3
1898: 33           ???  
1899: 29 29        AND  #$29
189B: B0 28        BCS  $18C5
189D: C2           ???  
189E: 28           PLP  
189F: 35 30        AND  $30,X
18A1: 35 36        AND  $36,X
18A3: 32           ???  
18A4: 29 AF        AND  #$AF
18A6: 31 29        AND  ($29),Y
18A8: B2           ???  
18A9: 30 A7        BMI  $1852
18AB: 39 33 38     AND  $3833,Y
18AE: 00           BRK  
18AF: E9 18        SBC  #$18
18B1: A7           ???  
18B2: 03           ???  
18B3: 97           ???  
18B4: 33           ???  
18B5: 38           SEC  
18B6: 33           ???  
18B7: 31 34        AND  ($34),Y
18B9: 2C 30 3A     BIT  $3A30
18BC: 97           ???  
18BD: 33           ???  
18BE: 38           SEC  
18BF: 37           ???  
18C0: 36 36        ROL  $36,X
18C2: 2C C2 28     BIT  $28C2
18C5: 33           ???  
18C6: 38           SEC  
18C7: 37           ???  
18C8: 36 36        ROL  $36,X
18CA: 29 B0        AND  #$B0
18CC: 36 3A        ROL  $3A,X
18CE: 97           ???  
18CF: 33           ???  
18D0: 38           SEC  
18D1: 33           ???  
18D2: 30 34        BMI  $1908
18D4: 2C 30 3A     BIT  $3A30
18D7: 97           ???  
18D8: 33           ???  
18D9: 38           SEC  
18DA: 37           ???  
18DB: 35 38        AND  $38,X
18DD: 2C 38 3A     BIT  $3A38
18E0: 97           ???  
18E1: 33           ???  
18E2: 38           SEC  
18E3: 37           ???  
18E4: 35 39        AND  $39,X
18E6: 2C 38 00     BIT  $0038
18E9: 23           ???  
18EA: 19 A8 03     ORA  $03A8,Y
18ED: 5A           ???  
18EE: B2           ???  
18EF: B5 28        LDA  $28,X
18F1: C2           ???  
18F2: 28           PLP  
18F3: 35 30        AND  $30,X
18F5: 35 36        AND  $36,X
18F7: 32           ???  
18F8: 29 AD        AND  #$AD
18FA: 33           ???  
18FB: 29 3A        AND  #$3A
18FD: 97           ???  
18FE: 33           ???  
18FF: 38           SEC  
1900: 33           ???  
1901: 30 35        BMI  $1938
1903: 2C 5A AA     BIT  $AA5A
1906: 37           ???  
1907: 31 3A        AND  ($3A),Y
1909: 97           ???  
190A: 33           ???  
190B: 38           SEC  
190C: 37           ???  
190D: 33           ???  
190E: 36 2C        ROL  $2C,X
1910: 31 30        AND  ($30),Y
1912: 30 AA        BMI  $18BE
1914: 5A           ???  
1915: 3A           ???  
1916: 97           ???  
1917: 33           ???  
1918: 38           SEC  
1919: 37           ???  
191A: 33           ???  
191B: 38           SEC  
191C: 2C 31 32     BIT  $3231
191F: 31 AA        AND  ($AA),Y
1921: 5A           ???  
1922: 00           BRK  
1923: 3F           ???  
1924: 19 A9 03     ORA  $03A9,Y
1927: 44           ???  
1928: 4E B2 B5     LSR  $B5B2
192B: 28           PLP  
192C: 32           ???  
192D: AC 44 4E     LDY  $4E44
1930: AD 33 29     LDA  $2933
1933: 3A           ???  
1934: 8B           ???  
1935: 44           ???  
1936: 4E B3 38     LSR  $38B3
1939: A7           ???  
193A: 44           ???  
193B: 4E B2 38     LSR  $38B2
193E: 00           BRK  
193F: 75 19        ADC  $19,X
1941: AA           TAX  
1942: 03           ???  
1943: 56 B2        LSR  $B2,X
1945: 33           ???  
1946: 37           ???  
1947: 3A           ???  
1948: 5A           ???  
1949: 56 B2        LSR  $B2,X
194B: B5 28        LDA  $28,X
194D: 44           ???  
194E: 4E AD 33     LSR  $33AD
1951: 29 AA        AND  #$AA
1953: 32           ???  
1954: 3A           ???  
1955: 8D 37 3A     STA  $3A37
1958: 56 B2        LSR  $B2,X
195A: 33           ???  
195B: 38           SEC  
195C: 3A           ???  
195D: 5A           ???  
195E: 56 B2        LSR  $B2,X
1960: B5 28        LDA  $28,X
1962: 31 36        AND  ($36),Y
1964: 30 AD        BMI  $1913
1966: 44           ???  
1967: 4E 29 3A     LSR  $3A29
196A: 8D 37 3A     STA  $3A37
196D: 56 B2        LSR  $B2,X
196F: 33           ???  
1970: 39 3A 8D     AND  $8D3A,Y
1973: 37           ???  
1974: 00           BRK  
1975: A6 19        LDX  $19
1977: AB           ???  
1978: 03           ???  
1979: 56 B2        LSR  $B2,X
197B: 36 3A        ROL  $3A,X
197D: 5A           ???  
197E: 56 B2        LSR  $B2,X
1980: 28           PLP  
1981: 31 30        AND  ($30),Y
1983: AB           ???  
1984: 35 AC        AND  $AC,X
1986: 28           PLP  
1987: 53           ???  
1988: B1 32        LDA  ($32),Y
198A: 29 29        AND  #$29
198C: AC 36 30     LDY  $3036
198F: AA           TAX  
1990: 31 3A        AND  ($3A),Y
1992: 8D 37 3A     STA  $3A37
1995: 56 B2        LSR  $B2,X
1997: 32           ???  
1998: 33           ???  
1999: 3A           ???  
199A: 5A           ???  
199B: 56 B2        LSR  $B2,X
199D: 54           ???  
199E: 25 28        AND  $28
19A0: 53           ???  
19A1: 29 3A        AND  #$3A
19A3: 8D 37 00     STA  $0037
19A6: D9 19 AC     CMP  $AC19,Y
19A9: 03           ???  
19AA: 81 49        STA  ($49,X)
19AC: B2           ???  
19AD: 30 A4        BMI  $1953
19AF: 32           ???  
19B0: 35 3A        AND  $3A,X
19B2: 97           ???  
19B3: 33           ???  
19B4: 37           ???  
19B5: 38           SEC  
19B6: 38           SEC  
19B7: 38           SEC  
19B8: AA           TAX  
19B9: 31 30        AND  ($30),Y
19BB: AA           TAX  
19BC: 31 36        AND  ($36),Y
19BE: AC 49 2C     LDY  $2C49
19C1: 32           ???  
19C2: 35 35        AND  $35,X
19C4: 3A           ???  
19C5: 82           ???  
19C6: 3A           ???  
19C7: 8B           ???  
19C8: 4D B2 33     EOR  $33B2
19CB: B0 4D        BCS  $1A1A
19CD: B2           ???  
19CE: 34           ???  
19CF: A7           ???  
19D0: 97           ???  
19D1: 33           ???  
19D2: 38           SEC  
19D3: 33           ???  
19D4: 33           ???  
19D5: 30 2C        BMI  $1A03
19D7: 30 00        BMI  $19D9
19D9: FD 19 BB     SBC  $BB19,X
19DC: 03           ???  
19DD: 9E           ???  
19DE: 43           ???  
19DF: 41 4C        EOR  ($4C,X)
19E1: 4C 3A 5A     JMP  $5A3A
19E4: B2           ???  
19E5: B7           ???  
19E6: 28           PLP  
19E7: 4D 41 49     EOR  $4941
19EA: 4E 29 3A     LSR  $3A29
19ED: 8D 31 33     STA  $3331
19F0: 30 30        BMI  $1A22
19F2: 30 3A        BMI  $1A2E
19F4: 8B           ???  
19F5: 5A           ???  
19F6: B1 31        LDA  ($31),Y
19F8: 32           ???  
19F9: 38           SEC  
19FA: A7           ???  
19FB: 8E 00 09     STX  $0900
19FE: 1A           ???  
19FF: C5 03        CMP  $03
1A01: 8B           ???  
1A02: 44           ???  
1A03: 4D B2 31     EOR  $31B2
1A06: A7           ???  
1A07: 8E 00 46     STX  $4600
1A0A: 1A           ???  
1A0B: D4           ???  
1A0C: 03           ???  
1A0D: 56 B2        LSR  $B2,X
1A0F: 33           ???  
1A10: 3A           ???  
1A11: 8D 38 3A     STA  $3A38
1A14: 43           ???  
1A15: 50 B2        BVC  $19C9
1A17: 5A           ???  
1A18: 56 3A        LSR  $3A,X
1A1A: 56 B2        LSR  $B2,X
1A1C: 34           ???  
1A1D: 3A           ???  
1A1E: 8D 38 3A     STA  $3A38
1A21: 45 4C        EOR  $4C
1A23: B2           ???  
1A24: 5A           ???  
1A25: 56 3A        LSR  $3A,X
1A27: 56 B2        LSR  $B2,X
1A29: 31 33        AND  ($33),Y
1A2B: 3A           ???  
1A2C: 8D 38 3A     STA  $3A38
1A2F: 43           ???  
1A30: 32           ???  
1A31: B2           ???  
1A32: 5A           ???  
1A33: 56 3A        LSR  $3A,X
1A35: 43           ???  
1A36: 46 B2        LSR  $B2
1A38: B5 28        LDA  $28,X
1A3A: 28           PLP  
1A3B: 43           ???  
1A3C: 32           ???  
1A3D: AA           TAX  
1A3E: 32           ???  
1A3F: 39 29 AD     AND  $AD29,Y
1A42: 33           ???  
1A43: 30 29        BMI  $1A6E
1A45: 00           BRK  
1A46: 74           ???  
1A47: 1A           ???  
1A48: D5 03        CMP  $03,X
1A4A: 56 B2        LSR  $B2,X
1A4C: 31 34        AND  ($34),Y
1A4E: 3A           ???  
1A4F: 8D 38 3A     STA  $3A38
1A52: 43           ???  
1A53: 52           ???  
1A54: B2           ???  
1A55: 5A           ???  
1A56: 56 3A        LSR  $3A,X
1A58: 56 B2        LSR  $B2,X
1A5A: 31 38        AND  ($38),Y
1A5C: 3A           ???  
1A5D: 8D 38 3A     STA  $3A38
1A60: 45 58        EOR  $58
1A62: B2           ???  
1A63: 5A           ???  
1A64: 56 3A        LSR  $3A,X
1A66: 56 B2        LSR  $B2,X
1A68: 31 39        AND  ($39),Y
1A6A: 3A           ???  
1A6B: 8D 38 3A     STA  $3A38
1A6E: 45 45        EOR  $45
1A70: B2           ???  
1A71: 5A           ???  
1A72: 56 00        LSR  $00,X
1A74: A1 1A        LDA  ($1A,X)
1A76: D6 03        DEC  $03,X
1A78: 56 B2        LSR  $B2,X
1A7A: 32           ???  
1A7B: 30 3A        BMI  $1AB7
1A7D: 8D 38 3A     STA  $3A38
1A80: 46 50        LSR  $50
1A82: B2           ???  
1A83: B5 28        LDA  $28,X
1A85: 28           PLP  
1A86: 5A           ???  
1A87: 56 AA        LSR  $AA,X
1A89: 32           ???  
1A8A: 39 29 AD     AND  $AD29,Y
1A8D: 33           ???  
1A8E: 30 29        BMI  $1AB9
1A90: 3A           ???  
1A91: 8D 31 33     STA  $3331
1A94: 35 30        AND  $30,X
1A96: 30 3A        BMI  $1AD2
1A98: 97           ???  
1A99: 32           ???  
1A9A: 31 34        AND  ($34),Y
1A9C: 2C 34 3A     BIT  $3A34
1A9F: 99 00 C3     STA  $C300,Y
1AA2: 1A           ???  
1AA3: DA           ???  
1AA4: 03           ???  
1AA5: 99 A3 31     STA  $31A3,Y
1AA8: 30 29        BMI  $1AD3
1AAA: 22           ???  
1AAB: 05 12        ORA  $12
1AAD: C8           INY  
1AAE: C9 AA        CMP  #$AA
1AB0: AB           ???  
1AB1: C0 C1        CPY  #$C1
1AB3: D6 D7        DEC  $D7,X
1AB5: A8           TAY  
1AB6: A9 C0        LDA  #$C0
1AB8: C1 A6        CMP  ($A6,X)
1ABA: A7           ???  
1ABB: D0 D1        BNE  $1A8E
1ABD: DC           ???  
1ABE: DD DA DB     CMP  $DBDA,X
1AC1: 22           ???  
1AC2: 00           BRK  
1AC3: EE 1A DB     INC  $DB1A
1AC6: 03           ???  
1AC7: 99 A3 31     STA  $31A3,Y
1ACA: 30 29        BMI  $1AF5
1ACC: 22           ???  
1ACD: 12           ???  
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
1AE4: 3A           ???  
1AE5: 41 B2        EOR  ($B2,X)
1AE7: 39 3A 42     AND  $423A,Y
1AEA: B2           ???  
1AEB: 31 33        AND  ($33),Y
1AED: 00           BRK  
1AEE: 30 1B        BMI  $1B0B
1AF0: DC           ???  
1AF1: 03           ???  
1AF2: 8B           ???  
1AF3: 28           PLP  
1AF4: 43           ???  
1AF5: 46 AA        LSR  $AA
1AF7: 43           ???  
1AF8: 52           ???  
1AF9: AA           TAX  
1AFA: 45 58        EOR  $58
1AFC: AA           TAX  
1AFD: 45 45        EOR  $45
1AFF: AA           TAX  
1B00: 46 50        LSR  $50
1B02: 29 B2        AND  #$B2
1B04: 30 A7        BMI  $1AAD
1B06: 99 3A 99     STA  $993A,Y
1B09: A3           ???  
1B0A: 37           ???  
1B0B: 29 22        AND  #$22
1B0D: 43           ???  
1B0E: 4F           ???  
1B0F: 4E 47 52     LSR  $5247
1B12: 41 54        EOR  ($54,X)
1B14: 55 4C        EOR  $4C,X
1B16: 41 54        EOR  ($54,X)
1B18: 49 4F        EOR  #$4F
1B1A: 4E 53 2C     LSR  $2C53
1B1D: 20 4E 4F     JSR  $4F4E
1B20: 20 45 52     JSR  $5245
1B23: 52           ???  
1B24: 4F           ???  
1B25: 52           ???  
1B26: 53           ???  
1B27: 20 21 22     JSR  $2221
1B2A: 3A           ???  
1B2B: 89           ???  
1B2C: 39 39 37     AND  $3739,Y
1B2F: 00           BRK  
1B30: 50 1B        BVC  $1B4D
1B32: E0 03        CPX  #$03
1B34: 8B           ???  
1B35: 43           ???  
1B36: 52           ???  
1B37: B3           ???  
1B38: B1 30        LDA  ($30),Y
1B3A: A7           ???  
1B3B: 99 A3 41     STA  $41A3,Y
1B3E: 29 43        AND  #$43
1B40: 52           ???  
1B41: A3           ???  
1B42: 42           ???  
1B43: 29 22        AND  #$22
1B45: 43           ???  
1B46: 52           ???  
1B47: 41 53        EOR  ($53,X)
1B49: 48           PHA  
1B4A: 28           PLP  
1B4B: 45 53        EOR  $53
1B4D: 29 22        AND  #$22
1B4F: 00           BRK  
1B50: 72           ???  
1B51: 1B           ???  
1B52: E1 03        SBC  ($03,X)
1B54: 8B           ???  
1B55: 45 58        EOR  $58
1B57: B3           ???  
1B58: B1 30        LDA  ($30),Y
1B5A: A7           ???  
1B5B: 99 A3 41     STA  $41A3,Y
1B5E: 29 45        AND  #$45
1B60: 58           CLI  
1B61: A3           ???  
1B62: 42           ???  
1B63: 29 22        AND  #$22
1B65: 42           ???  
1B66: 41 44        EOR  ($44,X)
1B68: 20 45 58     JSR  $5845
1B6B: 49 54        EOR  #$54
1B6D: 28           PLP  
1B6E: 53           ???  
1B6F: 29 22        AND  #$22
1B71: 00           BRK  
1B72: 9F           ???  
1B73: 1B           ???  
1B74: E2           ???  
1B75: 03           ???  
1B76: 8B           ???  
1B77: 45 45        EOR  $45
1B79: B3           ???  
1B7A: B1 30        LDA  ($30),Y
1B7C: A7           ???  
1B7D: 99 A3 41     STA  $41A3,Y
1B80: 29 45        AND  #$45
1B82: 45 A3        EOR  $A3
1B84: 42           ???  
1B85: 29 22        AND  #$22
1B87: 45 58        EOR  $58
1B89: 49 54        EOR  #$54
1B8B: 28           PLP  
1B8C: 53           ???  
1B8D: 29 20        AND  #$20
1B8F: 57           ???  
1B90: 49 54        EOR  #$54
1B92: 48           PHA  
1B93: 20 45 4D     JSR  $4D45
1B96: 45 52        EOR  $52
1B98: 47           ???  
1B99: 45 4E        EOR  $4E
1B9B: 43           ???  
1B9C: 59 22 00     EOR  $0022,Y
1B9F: C8           INY  
1BA0: 1B           ???  
1BA1: E3           ???  
1BA2: 03           ???  
1BA3: 8B           ???  
1BA4: 43           ???  
1BA5: 46 B3        LSR  $B3
1BA7: B1 30        LDA  ($30),Y
1BA9: A7           ???  
1BAA: 99 A3 41     STA  $41A3,Y
1BAD: 29 43        AND  #$43
1BAF: 46 A3        LSR  $A3
1BB1: 42           ???  
1BB2: 29 22        AND  #$22
1BB4: 4D 49 4E     EOR  $4E49
1BB7: 55 54        EOR  $54,X
1BB9: 45 28        EOR  $28
1BBB: 53           ???  
1BBC: 29 20        AND  #$20
1BBE: 43           ???  
1BBF: 4F           ???  
1BC0: 4E 46 4C     LSR  $4C46
1BC3: 49 43        EOR  #$43
1BC5: 54           ???  
1BC6: 22           ???  
1BC7: 00           BRK  
1BC8: F7           ???  
1BC9: 1B           ???  
1BCA: E4 03        CPX  $03
1BCC: 8B           ???  
1BCD: 46 50        LSR  $50
1BCF: B3           ???  
1BD0: B1 30        LDA  ($30),Y
1BD2: A7           ???  
1BD3: 99 A3 41     STA  $41A3,Y
1BD6: 29 46        AND  #$46
1BD8: 50 A3        BVC  $1B7D
1BDA: 42           ???  
1BDB: 29 22        AND  #$22
1BDD: 4D 49 4E     EOR  $4E49
1BE0: 55 54        EOR  $54,X
1BE2: 45 53        EOR  $53
1BE4: 28           PLP  
1BE5: 53           ???  
1BE6: 29 20        AND  #$20
1BE8: 46 4C        LSR  $4C
1BEA: 49 47        EOR  #$47
1BEC: 48           PHA  
1BED: 54           ???  
1BEE: 20 44 45     JSR  $4544
1BF1: 4C 41 59     JMP  $5941
1BF4: 53           ???  
1BF5: 22           ???  
1BF6: 00           BRK  
1BF7: 22           ???  
1BF8: 1C           ???  
1BF9: E5 03        SBC  $03
1BFB: 99 3A 8B     STA  $8B3A,Y
1BFE: 43           ???  
1BFF: 50 B3        BVC  $1BB4
1C01: B1 30        LDA  ($30),Y
1C03: A7           ???  
1C04: 99 A3 41     STA  $41A3,Y
1C07: 29 43        AND  #$43
1C09: 50 A3        BVC  $1BAE
1C0B: 42           ???  
1C0C: 29 22        AND  #$22
1C0E: 46 4C        LSR  $4C
1C10: 49 47        EOR  #$47
1C12: 48           PHA  
1C13: 54           ???  
1C14: 20 43 4F     JSR  $4F43
1C17: 4D 50 4C     EOR  $4C50
1C1A: 45 54        EOR  $54
1C1C: 49 4F        EOR  #$4F
1C1E: 4E 53 22     LSR  $2253
1C21: 00           BRK  
1C22: 4B           ???  
1C23: 1C           ???  
1C24: E6 03        INC  $03
1C26: 8B           ???  
1C27: 45 4C        EOR  $4C
1C29: B3           ???  
1C2A: B1 30        LDA  ($30),Y
1C2C: A7           ???  
1C2D: 99 A3 41     STA  $41A3,Y
1C30: 29 45        AND  #$45
1C32: 4C A3 42     JMP  $42A3
1C35: 29 22        AND  #$22
1C37: 45 4D        EOR  $4D
1C39: 45 52        EOR  $52
1C3B: 47           ???  
1C3C: 45 4E        EOR  $4E
1C3E: 43           ???  
1C3F: 59 20 4C     EOR  $4C20,Y
1C42: 41 4E        EOR  ($4E,X)
1C44: 44           ???  
1C45: 49 4E        EOR  #$4E
1C47: 47           ???  
1C48: 53           ???  
1C49: 22           ???  
1C4A: 00           BRK  
1C4B: 53           ???  
1C4C: 1C           ???  
1C4D: E7           ???  
1C4E: 03           ???  
1C4F: 99 3A 8E     STA  $8E3A,Y
1C52: 00           BRK  
1C53: 5E 1C 28     LSR  $281C,X
1C56: 23           ???  
1C57: 52           ???  
1C58: 52           ???  
1C59: B2           ???  
1C5A: 32           ???  
1C5B: 35 35        AND  $35,X
1C5D: 00           BRK  
1C5E: 69 1C        ADC  #$1C
1C60: 2D 23 8D     AND  $8D23
1C63: 31 36        AND  ($36),Y
1C65: 35 32        AND  $32,X
1C67: 30 00        BMI  $1C69
1C69: 9D 1C 32     STA  $321C,X
1C6C: 23           ???  
1C6D: 97           ???  
1C6E: 41 30        EOR  ($30,X)
1C70: 2C 30 3A     BIT  $3A30
1C73: 97           ???  
1C74: 41 31        EOR  ($31,X)
1C76: 2C A5 4C     BIT  $4CA5
1C79: 42           ???  
1C7A: 28           PLP  
1C7B: 42           ???  
1C7C: 46 29        LSR  $29
1C7E: 3A           ???  
1C7F: 97           ???  
1C80: 41 32        EOR  ($32,X)
1C82: 2C 42 46     BIT  $4642
1C85: AD 4B 50     LDA  $504B
1C88: 3A           ???  
1C89: 97           ???  
1C8A: 41 34        EOR  ($34,X)
1C8C: 2C 32 31     BIT  $3132
1C8F: 33           ???  
1C90: 3A           ???  
1C91: 97           ???  
1C92: 41 35        EOR  ($35,X)
1C94: 2C 32 35     BIT  $3532
1C97: 35 3A        AND  $3A,X
1C99: 9E           ???  
1C9A: 4B           ???  
1C9B: 45 00        EOR  $00
1C9D: C0 1C        CPY  #$1C
1C9F: 3C           ???  
1CA0: 23           ???  
1CA1: 9F           ???  
1CA2: 31 35        AND  ($35),Y
1CA4: 2C 38 2C     BIT  $2C38
1CA7: 31 35        AND  ($35),Y
1CA9: 3A           ???  
1CAA: 84 31        STY  $31
1CAC: 35 2C        AND  $2C,X
1CAE: 45 45        EOR  $45
1CB0: 3A           ???  
1CB1: 8B           ???  
1CB2: 45 45        EOR  $45
1CB4: B1 30        LDA  ($30),Y
1CB6: A7           ???  
1CB7: 98           TYA  
1CB8: 31 35        AND  ($35),Y
1CBA: 2C 22 49     BIT  $4922
1CBD: 30 22        BMI  $1CE1
1CBF: 00           BRK  
1CC0: CA           DEX  
1CC1: 1C           ???  
1CC2: 3D 23 A0     AND  $A023,X
1CC5: 31 35        AND  ($35),Y
1CC7: 3A           ???  
1CC8: 8E 00 D9     STX  $D900
1CCB: 1C           ???  
1CCC: 1C           ???  
1CCD: 25 52        AND  $52
1CCF: 52           ???  
1CD0: B2           ???  
1CD1: 30 3A        BMI  $1D0D
1CD3: 89           ???  
1CD4: 39 30 30     AND  $3030,Y
1CD7: 35 00        AND  $00,X
1CD9: F1 1C        SBC  ($1C),Y
1CDB: C8           INY  
1CDC: 32           ???  
1CDD: 97           ???  
1CDE: 35 33        AND  $33,X
1CE0: 32           ???  
1CE1: 36 35        ROL  $35,X
1CE3: 2C C2 28     BIT  $28C2
1CE6: 35 33        AND  $33,X
1CE8: 32           ???  
1CE9: 36 35        ROL  $35,X
1CEB: 29 AF        AND  #$AF
1CED: 32           ???  
1CEE: 33           ???  
1CEF: 39 00 19     AND  $1900,Y
1CF2: 1D C9 32     ORA  $32C9,X
1CF5: 97           ???  
1CF6: 35 33        AND  $33,X
1CF8: 32           ???  
1CF9: 36 39        ROL  $39,X
1CFB: 2C 30 3A     BIT  $3A30
1CFE: 97           ???  
1CFF: 35 33        AND  $33,X
1D01: 32           ???  
1D02: 38           SEC  
1D03: 30 2C        BMI  $1D31
1D05: 31 32        AND  ($32),Y
1D07: 3A           ???  
1D08: 97           ???  
1D09: 35 33        AND  $33,X
1D0B: 32           ???  
1D0C: 38           SEC  
1D0D: 31 2C        AND  ($2C),Y
1D0F: 31 32        AND  ($32),Y
1D11: 3A           ???  
1D12: 97           ???  
1D13: 31 39        AND  ($39),Y
1D15: 38           SEC  
1D16: 2C 30 00     BIT  $0030
1D19: 4A           LSR  
1D1A: 1D CD 32     ORA  $32CD,X
1D1D: 97           ???  
1D1E: 41 30        EOR  ($30,X)
1D20: 2C 30 3A     BIT  $3A30
1D23: 97           ???  
1D24: 41 31        EOR  ($31,X)
1D26: 2C 32 30     BIT  $3032
1D29: 38           SEC  
1D2A: 3A           ???  
1D2B: 97           ???  
1D2C: 41 32        EOR  ($32,X)
1D2E: 2C 30 3A     BIT  $3A30
1D31: 97           ???  
1D32: 41 33        EOR  ($33,X)
1D34: 2C 39 36     BIT  $3639
1D37: 3A           ???  
1D38: 97           ???  
1D39: 41 34        EOR  ($34,X)
1D3B: 2C 30 3A     BIT  $3A30
1D3E: 97           ???  
1D3F: 41 35        EOR  ($35,X)
1D41: 2C 38 3A     BIT  $3A38
1D44: 9E           ???  
1D45: 4D 36 34     EOR  $3436
1D48: 4B           ???  
1D49: 00           BRK  
1D4A: 80           ???  
1D4B: 1D D2 32     ORA  $32D2,X
1D4E: 97           ???  
1D4F: 36 34        ROL  $34,X
1D51: 38           SEC  
1D52: 2C 37 36     BIT  $3637
1D55: 3A           ???  
1D56: 97           ???  
1D57: 35 36        AND  $36,X
1D59: 33           ???  
1D5A: 37           ???  
1D5B: 38           SEC  
1D5C: 2C C2 28     BIT  $28C2
1D5F: 35 36        AND  $36,X
1D61: 33           ???  
1D62: 37           ???  
1D63: 38           SEC  
1D64: 29 B0        AND  #$B0
1D66: 33           ???  
1D67: 3A           ???  
1D68: 97           ???  
1D69: 35 36        AND  $36,X
1D6B: 35 37        AND  $37,X
1D6D: 36 2C        ROL  $2C,X
1D6F: 28           PLP  
1D70: C2           ???  
1D71: 28           PLP  
1D72: 35 36        AND  $36,X
1D74: 35 37        AND  $37,X
1D76: 36 29        ROL  $29,X
1D78: AF           ???  
1D79: 32           ???  
1D7A: 35 32        AND  $32,X
1D7C: 29 B0        AND  #$B0
1D7E: 32           ???  
1D7F: 00           BRK  
1D80: A2 1D        LDX  #$1D
1D82: D7           ???  
1D83: 32           ???  
1D84: 99 22 93     STA  $9322,Y
1D87: 22           ???  
1D88: 3B           ???  
1D89: 3A           ???  
1D8A: 97           ???  
1D8B: 35 33        AND  $33,X
1D8D: 32           ???  
1D8E: 37           ???  
1D8F: 30 2C        BMI  $1DBD
1D91: 32           ???  
1D92: 30 30        BMI  $1DC4
1D94: 3A           ???  
1D95: 97           ???  
1D96: 35 33        AND  $33,X
1D98: 32           ???  
1D99: 36 35        ROL  $35,X
1D9B: 2C 31 35     BIT  $3531
1D9E: 35 3A        AND  $3A,X
1DA0: 8E 00 D4     STX  $D400
1DA3: 1D BC 34     ORA  $34BC,X
1DA6: 99 22 93     STA  $9322,Y
1DA9: 1F           ???  
1DAA: 20 20 20     JSR  $2020
1DAD: 12           ???  
1DAE: 29 28        AND  #$28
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
1DD0: 2A           ROL  
1DD1: 92           ???  
1DD2: 22           ???  
1DD3: 00           BRK  
1DD4: 06 1E        ASL  $1E
1DD6: C1 34        CMP  ($34,X)
1DD8: 99 22 20     STA  $2022,Y
1DDB: 20 20 12     JSR  $1220
1DDE: 38           SEC  
1DDF: 2D 40 41     AND  $4140
1DE2: 42           ???  
1DE3: 43           ???  
1DE4: 44           ???  
1DE5: 45 44        EOR  $44
1DE7: 45 42        EOR  $42
1DE9: 43           ???  
1DEA: 46 47        LSR  $47
1DEC: 48           PHA  
1DED: 49 92        EOR  #$92
1DEF: 20 12 4A     JSR  $4A12
1DF2: 4B           ???  
1DF3: 4C 4D 4C     JMP  $4C4D
1DF6: 4D 4E 4F     EOR  $4F4E
1DF9: 24 21        BIT  $21
1DFB: 4A           LSR  
1DFC: 4B           ???  
1DFD: 24 25        BIT  $25
1DFF: 26 27        ROL  $27
1E01: 2D 38 92     AND  $9238
1E04: 22           ???  
1E05: 00           BRK  
1E06: 38           SEC  
1E07: 1E C2 34     ASL  $34C2,X
1E0A: 99 22 20     STA  $2022,Y
1E0D: 20 20 12     JSR  $1220
1E10: 38           SEC  
1E11: 3D 50 51     AND  $5150,X
1E14: 52           ???  
1E15: 53           ???  
1E16: 54           ???  
1E17: 55 54        EOR  $54,X
1E19: 55 52        EOR  $52,X
1E1B: 53           ???  
1E1C: 56 57        LSR  $57,X
1E1E: 58           CLI  
1E1F: 59 92 20     EOR  $2092,Y
1E22: 12           ???  
1E23: 5A           ???  
1E24: 5B           ???  
1E25: 5C           ???  
1E26: 5D 5C 5D     EOR  $5D5C,X
1E29: 5E 5F 30     LSR  $305F,X
1E2C: 31 5A        AND  ($5A),Y
1E2E: 5B           ???  
1E2F: 34           ???  
1E30: 35 36        AND  $36,X
1E32: 37           ???  
1E33: 3D 38 92     AND  $9238,X
1E36: 22           ???  
1E37: 00           BRK  
1E38: 6A           ROR  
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
1E64: 3A           ???  
1E65: 92           ???  
1E66: 22           ???  
1E67: 3A           ???  
1E68: 8E 00 93     STX  $9300
1E6B: 1E 88 40     ASL  $4088,X
1E6E: 81 49        STA  ($49,X)
1E70: B2           ???  
1E71: 30 A4        BMI  $1E17
1E73: C3           ???  
1E74: 28           PLP  
1E75: 46 24        LSR  $24
1E77: 29 AB        AND  #$AB
1E79: 31 3A        AND  ($3A),Y
1E7B: 97           ???  
1E7C: 38           SEC  
1E7D: 33           ???  
1E7E: 30 AA        BMI  $1E2A
1E80: 49 2C        EOR  #$2C
1E82: C6 28        DEC  $28
1E84: CA           DEX  
1E85: 28           PLP  
1E86: 46 24        LSR  $24
1E88: 2C 49 AA     BIT  $AA49
1E8B: 31 2C        AND  ($2C),Y
1E8D: 31 29        AND  ($29),Y
1E8F: 29 3A        AND  #$3A
1E91: 82           ???  
1E92: 00           BRK  
1E93: BE 1E 8E     LDX  $8E1E,Y
1E96: 40           RTI  
1E97: 97           ???  
1E98: 41 30        EOR  ($30,X)
1E9A: 2C 30 3A     BIT  $3A30
1E9D: 97           ???  
1E9E: 41 31        EOR  ($31,X)
1EA0: 2C 38 3A     BIT  $3A38
1EA3: 97           ???  
1EA4: 41 32        EOR  ($32,X)
1EA6: 2C 52 52     BIT  $5252
1EA9: 3A           ???  
1EAA: 97           ???  
1EAB: 41 34        EOR  ($34,X)
1EAD: 2C 31 38     BIT  $3831
1EB0: 36 3A        ROL  $3A,X
1EB2: 97           ???  
1EB3: 41 35        EOR  ($35,X)
1EB5: 2C 32 35     BIT  $3532
1EB8: 35 3A        AND  $3A,X
1EBA: 9E           ???  
1EBB: 4B           ???  
1EBC: 45 00        EOR  $00
1EBE: EF           ???  
1EBF: 1E 90 40     ASL  $4090,X
1EC2: 97           ???  
1EC3: 41 30        EOR  ($30,X)
1EC5: 2C C3 28     BIT  $28C3
1EC8: 46 24        LSR  $24
1ECA: 29 3A        AND  #$3A
1ECC: 97           ???  
1ECD: 41 31        EOR  ($31,X)
1ECF: 2C 36 32     BIT  $3236
1ED2: 3A           ???  
1ED3: 97           ???  
1ED4: 41 32        EOR  ($32,X)
1ED6: 2C 33 3A     BIT  $3A33
1ED9: 97           ???  
1EDA: 41 34        EOR  ($34,X)
1EDC: 2C 31 38     BIT  $3831
1EDF: 39 3A 97     AND  $973A,Y
1EE2: 41 35        EOR  ($35,X)
1EE4: 2C 32 35     BIT  $3532
1EE7: 35 3A        AND  $3A,X
1EE9: 9E           ???  
1EEA: 4B           ???  
1EEB: 45 3A        EOR  $3A
1EED: 8E 00 22     STX  $2200
1EF0: 1F           ???  
1EF1: 68           PLA  
1EF2: 42           ???  
1EF3: 41 24        EOR  ($24,X)
1EF5: B2           ???  
1EF6: 22           ???  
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
1F20: 22           ???  
1F21: 00           BRK  
1F22: 31 1F        AND  ($1F),Y
1F24: 69 42        ADC  #$42
1F26: 9F           ???  
1F27: 37           ???  
1F28: 2C 38 2C     BIT  $2C38
1F2B: 31 35        AND  ($35),Y
1F2D: 2C 41 24     BIT  $2441
1F30: 00           BRK  
1F31: 47           ???  
1F32: 1F           ???  
1F33: 20 4E 5A     JSR  $5A4E
1F36: B2           ???  
1F37: 28           PLP  
1F38: C2           ???  
1F39: 28           PLP  
1F3A: 35 33        AND  $33,X
1F3C: 32           ???  
1F3D: 36 36        ROL  $36,X
1F3F: 29 AF        AND  #$AF
1F41: 31 35        AND  ($35),Y
1F43: 29 AA        AND  #$AA
1F45: 31 00        AND  ($00),Y
1F47: 81 1F        STA  ($1F,X)
1F49: 22           ???  
1F4A: 4E 99 22     LSR  $2299
1F4D: 93           ???  
1F4E: 90 22        BCC  $1F72
1F50: 3A           ???  
1F51: 97           ???  
1F52: 32           ???  
1F53: 31 34        AND  ($34),Y
1F55: 2C 31 30     BIT  $3031
1F58: 3A           ???  
1F59: 99 3A 99     STA  $993A,Y
1F5C: 22           ???  
1F5D: 20 20 20     JSR  $2020
1F60: 20 20 45     JSR  $4520
1F63: 4E 54 45     LSR  $4554
1F66: 52           ???  
1F67: 20 43 4F     JSR  $4F43
1F6A: 4D 50 55     EOR  $5550
1F6D: 54           ???  
1F6E: 45 52        EOR  $52
1F70: 20 41 43     JSR  $4341
1F73: 43           ???  
1F74: 45 53        EOR  $53
1F76: 53           ???  
1F77: 20 43 4F     JSR  $4F43
1F7A: 44           ???  
1F7B: 45 22        EOR  $22
1F7D: 5A           ???  
1F7E: 3A           ???  
1F7F: 99 00 A0     STA  $A000,Y
1F82: 1F           ???  
1F83: 23           ???  
1F84: 4E 97 32     LSR  $3297
1F87: 31 31        AND  ($31),Y
1F89: 2C 31 38     BIT  $3831
1F8C: 3A           ???  
1F8D: 85 46        STA  $46
1F8F: 24 3A        BIT  $3A
1F91: 8B           ???  
1F92: C3           ???  
1F93: 28           PLP  
1F94: 46 24        LSR  $24
1F96: 29 B3        AND  #$B3
1F98: 33           ???  
1F99: A7           ???  
1F9A: 32           ???  
1F9B: 30 30        BMI  $1FCD
1F9D: 30 36        BMI  $1FD5
1F9F: 00           BRK  
1FA0: D5 1F        CMP  $1F,X
1FA2: 24 4E        BIT  $4E
1FA4: 51 51        EOR  ($51),Y
1FA6: B2           ???  
1FA7: 31 3A        AND  ($3A),Y
1FA9: 81 49        STA  ($49,X)
1FAB: B2           ???  
1FAC: 31 A4        AND  ($A4),Y
1FAE: C3           ???  
1FAF: 28           PLP  
1FB0: 46 24        LSR  $24
1FB2: 29 3A        AND  #$3A
1FB4: 51 51        EOR  ($51),Y
1FB6: B2           ???  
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
1FCB: AF           ???  
1FCC: 31 35        AND  ($35),Y
1FCE: 29 AA        AND  #$AA
1FD0: 31 3A        AND  ($3A),Y
1FD2: 82           ???  
1FD3: 49 00        EOR  #$00
1FD5: EA           NOP  
1FD6: 1F           ???  
1FD7: 25 4E        AND  $4E
1FD9: 8B           ???  
1FDA: 28           PLP  
1FDB: 51 51        EOR  ($51),Y
1FDD: AF           ???  
1FDE: 31 35        AND  ($35),Y
1FE0: 29 AA        AND  #$AA
1FE2: 31 B2        AND  ($B2),Y
1FE4: 5A           ???  
1FE5: A7           ???  
1FE6: 35 39        AND  $39,X
1FE8: 39 00 1C     AND  $1C00,Y
1FEB: 20 26 4E     JSR  $4E26
1FEE: 51 51        EOR  ($51),Y
1FF0: B2           ???  
1FF1: 30 3A        BMI  $202D
1FF3: 99 3A 99     STA  $993A,Y
1FF6: A3           ???  
1FF7: 31 32        AND  ($32),Y
1FF9: 29 22        AND  #$22
1FFB: 41 43        EOR  ($43,X)
1FFD: 43           ???  
1FFE: 45 53        EOR  $53
2000: 53           ???  
2001: 20 44 45     JSR  $4544
2004: 4E 49 45     LSR  $4549
2007: 44           ???  
2008: 21 22        AND  ($22,X)
200A: 3A           ???  
200B: 81 49        STA  ($49,X)
200D: B2           ???  
200E: 30 A4        BMI  $1FB4
2010: 31 35        AND  ($35),Y
2012: 30 30        BMI  $2044
2014: 3A           ???  
2015: 82           ???  
2016: 3A           ???  
2017: 89           ???  
2018: 32           ???  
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
2027: 80           ???  
2028: 00           BRK  
2029: 00           BRK  
202A: 00           BRK  
202B: 00           BRK  
202C: 00           BRK  
202D: 00           BRK  
202E: 04           ???  
202F: 00           BRK  
2030: 00           BRK  
2031: 37           ???  
2032: BF           ???  
2033: FE F7 FF     INC  $FFF7,X
2036: F7           ???  
2037: F7           ???  
2038: F7           ???  
2039: 00           BRK  
203A: E7           ???  
203B: 37           ???  
203C: 07           ???  
203D: 07           ???  
203E: 00           BRK  
203F: 93           ???  
2040: B7           ???  
2041: 03           ???  
2042: 43           ???  
2043: 02           ???  
2044: A7           ???  
2045: 01 77        ORA  ($77,X)
2047: FF           ???  
2048: 37           ???  
2049: 25 77        AND  $77
204B: F7           ???  
204C: E7           ???  
204D: F7           ???  
204E: 77           ???  
204F: F7           ???  
2050: 77           ???  
2051: 23           ???  
2052: F5 77        SBC  $77,X
2054: 77           ???  
2055: 77           ???  
2056: 77           ???  
2057: F7           ???  
2058: 97           ???  
2059: 37           ???  
205A: EF           ???  
205B: F7           ???  
205C: 77           ???  
205D: E7           ???  
205E: B7           ???  
205F: 27           ???  
2060: 77           ???  
2061: 67           ???  
2062: A7           ???  
2063: 03           ???  
2064: F7           ???  
2065: F7           ???  
2066: 3F           ???  
2067: 4C 88 98     JMP  $9888
206A: 88           DEY  
206B: 08           PHP  
206C: 8C EC FF     STY  $FFEC
206F: DB           ???  
2070: B8           CLV  
2071: FD 00 00     SBC  $0000,X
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
20D9: FF           ???  
20DA: FF           ???  
20DB: FF           ???  
20DC: FF           ???  
20DD: FF           ???  
20DE: FF           ???  
20DF: FF           ???  
20E0: FF           ???  
20E1: FF           ???  
20E2: FF           ???  
20E3: FF           ???  
20E4: FF           ???  
20E5: FF           ???  
20E6: FF           ???  
20E7: FF           ???  
20E8: FF           ???  
20E9: FF           ???  
20EA: FF           ???  
20EB: FF           ???  
20EC: FF           ???  
20ED: FF           ???  
20EE: FF           ???  
20EF: FF           ???  
20F0: FF           ???  
20F1: FF           ???  
20F2: FF           ???  
20F3: FF           ???  
20F4: FF           ???  
20F5: FF           ???  
20F6: FF           ???  
20F7: FF           ???  
20F8: FF           ???  
20F9: FF           ???  
20FA: FF           ???  
20FB: FF           ???  
20FC: FF           ???  
20FD: FF           ???  
20FE: FF           ???  
20FF: FF           ???  
2100: FF           ???  
2101: FF           ???  
2102: FF           ???  
2103: FF           ???  
2104: FF           ???  
2105: FF           ???  
2106: FF           ???  
2107: FF           ???  
2108: FF           ???  
2109: FF           ???  
210A: FF           ???  
210B: FF           ???  
210C: FF           ???  
210D: FF           ???  
210E: FF           ???  
210F: FF           ???  
2110: FF           ???  
2111: FF           ???  
2112: FF           ???  
2113: FF           ???  
2114: FF           ???  
2115: FF           ???  
2116: FF           ???  
2117: FF           ???  
2118: FF           ???  
2119: FF           ???  
211A: FF           ???  
211B: FF           ???  
211C: FF           ???  
211D: FF           ???  
211E: FF           ???  
211F: FF           ???  
2120: FF           ???  
2121: FF           ???  
2122: FF           ???  
2123: FF           ???  
2124: FF           ???  
2125: FF           ???  
2126: FF           ???  
2127: FF           ???  
2128: FF           ???  
2129: 00           BRK  
212A: 00           BRK  
212B: FF           ???  
212C: FF           ???  
212D: 00           BRK  
212E: 00           BRK  
212F: FF           ???  
2130: FF           ???  
2131: 00           BRK  
2132: 00           BRK  
2133: FF           ???  
2134: FF           ???  
2135: 00           BRK  
2136: 00           BRK  
2137: FF           ???  
2138: FF           ???  
2139: 00           BRK  
213A: 00           BRK  
213B: FF           ???  
213C: FF           ???  
213D: 00           BRK  
213E: 00           BRK  
213F: FF           ???  
2140: FF           ???  
2141: 00           BRK  
2142: 00           BRK  
2143: FF           ???  
2144: FF           ???  
2145: 00           BRK  
2146: 00           BRK  
2147: FF           ???  
2148: FF           ???  
2149: 00           BRK  
214A: 00           BRK  
214B: FF           ???  
214C: FF           ???  
214D: 00           BRK  
214E: 00           BRK  
214F: FF           ???  
2150: FF           ???  
2151: 00           BRK  
2152: 00           BRK  
2153: FF           ???  
2154: FF           ???  
2155: 00           BRK  
2156: 00           BRK  
2157: FF           ???  
2158: FF           ???  
2159: 00           BRK  
215A: 00           BRK  
215B: FF           ???  
215C: FF           ???  
215D: 00           BRK  
215E: 00           BRK  
215F: FF           ???  
2160: FF           ???  
2161: 00           BRK  
2162: 00           BRK  
2163: FF           ???  
2164: FF           ???  
2165: 00           BRK  
2166: 00           BRK  
2167: FF           ???  
2168: FF           ???  
2169: 00           BRK  
216A: 00           BRK  
216B: FF           ???  
216C: FF           ???  
216D: 00           BRK  
216E: 00           BRK  
216F: FF           ???  
2170: FF           ???  
2171: 00           BRK  
2172: 00           BRK  
2173: FF           ???  
2174: FF           ???  
2175: 00           BRK  
2176: 00           BRK  
2177: FF           ???  
2178: FF           ???  
2179: 00           BRK  
217A: 00           BRK  
217B: FF           ???  
217C: FF           ???  
217D: 00           BRK  
217E: 00           BRK  
217F: FF           ???  
2180: FF           ???  
2181: 00           BRK  
2182: 00           BRK  
2183: FF           ???  
2184: FF           ???  
2185: 00           BRK  
2186: 00           BRK  
2187: FF           ???  
2188: FF           ???  
2189: 00           BRK  
218A: 00           BRK  
218B: FF           ???  
218C: FF           ???  
218D: 00           BRK  
218E: 00           BRK  
218F: FF           ???  
2190: FF           ???  
2191: 00           BRK  
2192: 00           BRK  
2193: FF           ???  
2194: FF           ???  
2195: 00           BRK  
2196: 00           BRK  
2197: FF           ???  