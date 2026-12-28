0801: 2A           ROL  
0802: 08           PHP  
0803: 00           BRK  
0804: 00           BRK  
0805: 8F           ???  
0806: 20 50 4C     JSR  $4C50
0809: 45 41        EOR  $41
080B: 53           ???  
080C: 45 20        EOR  $20
080E: 44           ???  
080F: 4F           ???  
0810: 4E 27 54     LSR  $5427
0813: 20 53 54     JSR  $5453
0816: 45 41        EOR  $41
0818: 4C 20 54     JMP  $5420
081B: 48           PHA  
081C: 49 53        EOR  #$53
081E: 20 50 52     JSR  $5250
0821: 4F           ???  
0822: 47           ???  
0823: 52           ???  
0824: 41 4D        EOR  ($4D,X)
0826: 20 21 CC     JSR  $CC21
0829: 00           BRK  
082A: 62           ???  
082B: 08           PHP  
082C: 01 00        ORA  ($00,X)
082E: 97           ???  
082F: 35 32        AND  $32,X
0831: 2C 33 35     BIT  $3533
0834: 3A           ???  
0835: 97           ???  
0836: 35 36        AND  $36,X
0838: 2C 33 35     BIT  $3533
083B: 3A           ???  
083C: 97           ???  
083D: 38           SEC  
083E: 30 38        BMI  $0878
0840: 2C 32 33     BIT  $3332
0843: 34           ???  
0844: 3A           ???  
0845: 97           ???  
0846: 37           ???  
0847: 39 32 2C     AND  $2C32,Y
084A: 31 39        AND  ($39),Y
084C: 33           ???  
084D: 3A           ???  
084E: 8B           ???  
084F: 53           ???  
0850: 46 B2        LSR  $B2
0852: 30 A7        BMI  $07FB
0854: 53           ???  
0855: 46 B2        LSR  $B2
0857: 31 3A        AND  ($3A),Y
0859: 93           ???  
085A: 22           ???  
085B: 49 22        EOR  #$22
085D: 2C 38 2C     BIT  $2C38
0860: 31 00        AND  ($00),Y
0862: 9B           ???  
0863: 08           PHP  
0864: 02           ???  
0865: 00           BRK  
0866: 97           ???  
0867: 36 34        ROL  $34,X
0869: 38           SEC  
086A: 2C 31 3A     BIT  $3A31
086D: 97           ???  
086E: 36 35        ROL  $35,X
0870: 37           ???  
0871: 2C 31 32     BIT  $3231
0874: 38           SEC  
0875: 3A           ???  
0876: 97           ???  
0877: 34           ???  
0878: 36 2C        ROL  $2C,X
087A: 33           ???  
087B: 32           ???  
087C: 3A           ???  
087D: 97           ???  
087E: 34           ???  
087F: 38           SEC  
0880: 2C 33 32     BIT  $3233
0883: 3A           ???  
0884: 97           ???  
0885: 35 30        AND  $30,X
0887: 2C 33 32     BIT  $3233
088A: 3A           ???  
088B: 9C           ???  
088C: 3A           ???  
088D: 8D 31 39     STA  $3931
0890: 30 30        BMI  $08C2
0892: 30 3A        BMI  $08CE
0894: 89           ???  
0895: 31 34        AND  ($34),Y
0897: 35 30        AND  $30,X
0899: 30 00        BMI  $089B
089B: A6 08        LDX  $08
089D: 03           ???  
089E: 00           BRK  
089F: 8D 31 35     STA  $3531
08A2: 30 30        BMI  $08D4
08A4: 30 00        BMI  $08A6
08A6: B1 08        LDA  ($08),Y
08A8: 28           PLP  
08A9: 23           ???  
08AA: 52           ???  
08AB: 52           ???  
08AC: B2           ???  
08AD: 32           ???  
08AE: 35 35        AND  $35,X
08B0: 00           BRK  
08B1: BC 08 2D     LDY  $2D08,X
08B4: 23           ???  
08B5: 8D 31 39     STA  $3931
08B8: 35 32        AND  $32,X
08BA: 30 00        BMI  $08BC
08BC: F3           ???  
08BD: 08           PHP  
08BE: 32           ???  
08BF: 23           ???  
08C0: 97           ???  
08C1: 41 30        EOR  ($30,X)
08C3: 2C 30 3A     BIT  $3A30
08C6: 97           ???  
08C7: 41 31        EOR  ($31,X)
08C9: 2C A5 4C     BIT  $4CA5
08CC: 42           ???  
08CD: 28           PLP  
08CE: 42           ???  
08CF: 46 29        LSR  $29
08D1: 3A           ???  
08D2: 97           ???  
08D3: 41 32        EOR  ($32,X)
08D5: 2C 42 46     BIT  $4642
08D8: AD 4B 50     LDA  $504B
08DB: 3A           ???  
08DC: 97           ???  
08DD: 41 34        EOR  ($34,X)
08DF: 2C 32 31     BIT  $3132
08E2: 33           ???  
08E3: 3A           ???  
08E4: 97           ???  
08E5: 41 35        EOR  ($35,X)
08E7: 2C 32 35     BIT  $3532
08EA: 35 3A        AND  $3A,X
08EC: 9E           ???  
08ED: 4B           ???  
08EE: 45 52        EOR  $52
08F0: 3A           ???  
08F1: 8E 00 02     STX  $0200
08F4: 09 1C        ORA  #$1C
08F6: 25 52        AND  $52
08F8: 52           ???  
08F9: B2           ???  
08FA: 30 3A        BMI  $0936
08FC: 89           ???  
08FD: 39 30 30     AND  $3030,Y
0900: 35 00        AND  $00,X
0902: 1C           ???  
0903: 09 B0        ORA  #$B0
0905: 36 8F        ROL  $8F,X
0907: 20 2D 2D     JSR  $2D2D
090A: 2D 2D 4C     AND  $4C2D
090D: 4F           ???  
090E: 41 44        EOR  ($44,X)
0910: 20 46 49     JSR  $4946
0913: 4C 45 53     JMP  $5345
0916: 2D 2D 2D     AND  $2D2D
0919: 2D 2D 00     AND  $002D
091C: 4D 09 B5     EOR  $B509
091F: 36 97        ROL  $97,X
0921: 41 30        EOR  ($30,X)
0923: 2C 30 3A     BIT  $3A30
0926: 97           ???  
0927: 41 31        EOR  ($31,X)
0929: 2C 35 36     BIT  $3635
092C: 3A           ???  
092D: 97           ???  
092E: 41 32        EOR  ($32,X)
0930: 2C 30 3A     BIT  $3A30
0933: 97           ???  
0934: 41 33        EOR  ($33,X)
0936: 2C 32 30     BIT  $3032
0939: 38           SEC  
093A: 3A           ???  
093B: 97           ???  
093C: 41 34        EOR  ($34,X)
093E: 2C 30 3A     BIT  $3A30
0941: 97           ???  
0942: 41 35        EOR  ($35,X)
0944: 2C 38 3A     BIT  $3A38
0947: 9E           ???  
0948: 4D 36 34     EOR  $3436
094B: 4B           ???  
094C: 00           BRK  
094D: 6B           ???  
094E: 09 BA        ORA  #$BA
0950: 36 46        ROL  $46,X
0952: 24 B2        BIT  $B2
0954: 22           ???  
0955: 4B           ???  
0956: 22           ???  
0957: 3A           ???  
0958: 8D 39 30     STA  $3039
095B: 30 30        BMI  $098D
095D: 3A           ???  
095E: 46 24        LSR  $24
0960: B2           ???  
0961: 22           ???  
0962: 54           ???  
0963: 22           ???  
0964: 3A           ???  
0965: 8D 39 30     STA  $3039
0968: 30 30        BMI  $099A
096A: 00           BRK  
096B: 85 09        STA  $09
096D: C4 36        CPY  $36
096F: 46 24        LSR  $24
0971: B2           ???  
0972: 22           ???  
0973: 58           CLI  
0974: 22           ???  
0975: 3A           ???  
0976: 42           ???  
0977: 46 B2        LSR  $B2
0979: 32           ???  
097A: 30 34        BMI  $09B0
097C: 38           SEC  
097D: 30 3A        BMI  $09B9
097F: 8D 39 35     STA  $3539
0982: 30 30        BMI  $09B4
0984: 00           BRK  
0985: AC 09 D8     LDY  $D809
0988: 36 46        ROL  $46,X
098A: 24 B2        BIT  $B2
098C: 22           ???  
098D: 53           ???  
098E: 22           ???  
098F: 3A           ???  
0990: 42           ???  
0991: 46 B2        LSR  $B2
0993: 35 31        AND  $31,X
0995: 32           ???  
0996: 30 30        BMI  $09C8
0998: 3A           ???  
0999: 8D 39 35     STA  $3539
099C: 30 30        BMI  $09CE
099E: 3A           ???  
099F: 46 24        LSR  $24
09A1: B2           ???  
09A2: 22           ???  
09A3: 51 22        EOR  ($22),Y
09A5: 3A           ???  
09A6: 8D 39 30     STA  $3039
09A9: 30 30        BMI  $09DB
09AB: 00           BRK  
09AC: DC           ???  
09AD: 09 E2        ORA  #$E2
09AF: 36 46        ROL  $46,X
09B1: 24 B2        BIT  $B2
09B3: 22           ???  
09B4: 4D 22 3A     EOR  $3A22
09B7: 42           ???  
09B8: 46 B2        LSR  $B2
09BA: 32           ???  
09BB: 32           ???  
09BC: 39 33 30     AND  $3033,Y
09BF: 3A           ???  
09C0: 8D 39 35     STA  $3539
09C3: 30 30        BMI  $09F5
09C5: 3A           ???  
09C6: 46 24        LSR  $24
09C8: B2           ???  
09C9: 22           ???  
09CA: 50 22        BVC  $09EE
09CC: 3A           ???  
09CD: 42           ???  
09CE: 46 B2        LSR  $B2
09D0: 36 35        ROL  $35,X
09D2: 33           ???  
09D3: 34           ???  
09D4: 34           ???  
09D5: 3A           ???  
09D6: 8D 39 35     STA  $3539
09D9: 30 30        BMI  $0A0B
09DB: 00           BRK  
09DC: 0C           ???  
09DD: 0A           ASL  
09DE: E7           ???  
09DF: 36 46        ROL  $46,X
09E1: 24 B2        BIT  $B2
09E3: 22           ???  
09E4: 50 22        BVC  $0A08
09E6: 3A           ???  
09E7: 42           ???  
09E8: 46 B2        LSR  $B2
09EA: 33           ???  
09EB: 32           ???  
09EC: 35 37        AND  $37,X
09EE: 36 3A        ROL  $3A,X
09F0: 8D 39 35     STA  $3539
09F3: 30 30        BMI  $0A25
09F5: 3A           ???  
09F6: 46 24        LSR  $24
09F8: B2           ???  
09F9: 22           ???  
09FA: 4F           ???  
09FB: 22           ???  
09FC: 3A           ???  
09FD: 42           ???  
09FE: 46 B2        LSR  $B2
0A00: 32           ???  
0A01: 34           ???  
0A02: 33           ???  
0A03: 31 36        AND  ($36),Y
0A05: 3A           ???  
0A06: 8D 39 35     STA  $3539
0A09: 30 30        BMI  $0A3B
0A0B: 00           BRK  
0A0C: 3E 0A EC     ROL  $EC0A,X
0A0F: 36 46        ROL  $46,X
0A11: 24 B2        BIT  $B2
0A13: 22           ???  
0A14: 4E 22 3A     LSR  $3A22
0A17: 8D 39 30     STA  $3039
0A1A: 30 30        BMI  $0A4C
0A1C: 3A           ???  
0A1D: 46 24        LSR  $24
0A1F: B2           ???  
0A20: 22           ???  
0A21: 4A           LSR  
0A22: 22           ???  
0A23: 3A           ???  
0A24: 42           ???  
0A25: 46 B2        LSR  $B2
0A27: 33           ???  
0A28: 38           SEC  
0A29: 39 31 32     AND  $3231,Y
0A2C: 3A           ???  
0A2D: 8D 39 35     STA  $3539
0A30: 30 30        BMI  $0A62
0A32: 3A           ???  
0A33: 97           ???  
0A34: 35 30        AND  $30,X
0A36: 35 34        AND  $34,X
0A38: 31 2C        AND  ($2C),Y
0A3A: 31 35        AND  ($35),Y
0A3C: 32           ???  
0A3D: 00           BRK  
0A3E: 4F           ???  
0A3F: 0A           ASL  
0A40: F6 36        INC  $36,X
0A42: 46 24        LSR  $24
0A44: B2           ???  
0A45: 22           ???  
0A46: 57           ???  
0A47: 22           ???  
0A48: 3A           ???  
0A49: 8D 39 30     STA  $3039
0A4C: 30 30        BMI  $0A7E
0A4E: 00           BRK  
0A4F: 5A           ???  
0A50: 0A           ASL  
0A51: 13           ???  
0A52: 37           ???  
0A53: 93           ???  
0A54: 22           ???  
0A55: 36 22        ROL  $22,X
0A57: 2C 38 00     BIT  $0038
0A5A: 8A           TXA  
0A5B: 0A           ASL  
0A5C: A4 38        LDY  $38
0A5E: 46 24        LSR  $24
0A60: B2           ???  
0A61: 22           ???  
0A62: 56 22        LSR  $22,X
0A64: 3A           ???  
0A65: 42           ???  
0A66: 46 B2        LSR  $B2
0A68: 32           ???  
0A69: 34           ???  
0A6A: 35 37        AND  $37,X
0A6C: 36 3A        ROL  $3A,X
0A6E: 8D 39 35     STA  $3539
0A71: 30 30        BMI  $0AA3
0A73: 3A           ???  
0A74: 46 24        LSR  $24
0A76: B2           ???  
0A77: 22           ???  
0A78: 59 22 3A     EOR  $3A22,Y
0A7B: 42           ???  
0A7C: 46 B2        LSR  $B2
0A7E: 31 39        AND  ($39),Y
0A80: 34           ???  
0A81: 35 36        AND  $36,X
0A83: 3A           ???  
0A84: 8D 39 35     STA  $3539
0A87: 30 30        BMI  $0AB9
0A89: 00           BRK  
0A8A: A4 0A        LDY  $0A
0A8C: A9 38        LDA  #$38
0A8E: 46 24        LSR  $24
0A90: B2           ???  
0A91: 22           ???  
0A92: 5A           ???  
0A93: 22           ???  
0A94: 3A           ???  
0A95: 42           ???  
0A96: 46 B2        LSR  $B2
0A98: 32           ???  
0A99: 30 34        BMI  $0ACF
0A9B: 38           SEC  
0A9C: 30 3A        BMI  $0AD8
0A9E: 8D 39 35     STA  $3539
0AA1: 30 30        BMI  $0AD3
0AA3: 00           BRK  
0AA4: BC 0A AA     LDY  $AA0A,X
0AA7: 38           SEC  
0AA8: 97           ???  
0AA9: 35 33        AND  $33,X
0AAB: 32           ???  
0AAC: 36 35        ROL  $35,X
0AAE: 2C C2 28     BIT  $28C2
0AB1: 35 33        AND  $33,X
0AB3: 32           ???  
0AB4: 36 35        ROL  $35,X
0AB6: 29 AF        AND  #$AF
0AB8: 32           ???  
0AB9: 33           ???  
0ABA: 39 00 EF     AND  $EF00,Y
0ABD: 0A           ASL  
0ABE: AB           ???  
0ABF: 38           SEC  
0AC0: 97           ???  
0AC1: 35 33        AND  $33,X
0AC3: 32           ???  
0AC4: 38           SEC  
0AC5: 30 2C        BMI  $0AF3
0AC7: 30 3A        BMI  $0B03
0AC9: 97           ???  
0ACA: 35 33        AND  $33,X
0ACC: 32           ???  
0ACD: 38           SEC  
0ACE: 31 2C        AND  ($2C),Y
0AD0: 30 3A        BMI  $0B0C
0AD2: 97           ???  
0AD3: 35 33        AND  $33,X
0AD5: 32           ???  
0AD6: 36 35        ROL  $35,X
0AD8: 2C 31 37     BIT  $3731
0ADB: 31 3A        AND  ($3A),Y
0ADD: 97           ???  
0ADE: 35 36        AND  $36,X
0AE0: 35 37        AND  $37,X
0AE2: 38           SEC  
0AE3: 2C C2 28     BIT  $28C2
0AE6: 35 36        AND  $36,X
0AE8: 35 37        AND  $37,X
0AEA: 38           SEC  
0AEB: 29 B0        AND  #$B0
0AED: 33           ???  
0AEE: 00           BRK  
0AEF: 1F           ???  
0AF0: 0B           ???  
0AF1: AC 38 97     LDY  $9738
0AF4: 35 36        AND  $36,X
0AF6: 35 37        AND  $37,X
0AF8: 36 2C        ROL  $2C,X
0AFA: 28           PLP  
0AFB: C2           ???  
0AFC: 28           PLP  
0AFD: 35 36        AND  $36,X
0AFF: 35 37        AND  $37,X
0B01: 36 29        ROL  $29,X
0B03: AF           ???  
0B04: 32           ???  
0B05: 35 32        AND  $32,X
0B07: 29 B0        AND  #$B0
0B09: 32           ???  
0B0A: 3A           ???  
0B0B: 97           ???  
0B0C: 35 33        AND  $33,X
0B0E: 32           ???  
0B0F: 37           ???  
0B10: 32           ???  
0B11: 2C 35 36     BIT  $3635
0B14: 3A           ???  
0B15: 97           ???  
0B16: 35 33        AND  $33,X
0B18: 32           ???  
0B19: 37           ???  
0B1A: 30 2C        BMI  $0B48
0B1C: 32           ???  
0B1D: 34           ???  
0B1E: 00           BRK  
0B1F: 51 0B        EOR  ($0B),Y
0B21: AE 38 97     LDX  $9738
0B24: 41 30        EOR  ($30,X)
0B26: 2C 30 3A     BIT  $3A30
0B29: 97           ???  
0B2A: 41 31        EOR  ($31,X)
0B2C: 2C 38 30     BIT  $3038
0B2F: 3A           ???  
0B30: 97           ???  
0B31: 41 32        EOR  ($32,X)
0B33: 2C 30 3A     BIT  $3A30
0B36: 97           ???  
0B37: 41 33        EOR  ($33,X)
0B39: 2C 32 31     BIT  $3132
0B3C: 36 3A        ROL  $3A,X
0B3E: 97           ???  
0B3F: 41 34        EOR  ($34,X)
0B41: 2C 32 33     BIT  $3332
0B44: 32           ???  
0B45: 3A           ???  
0B46: 97           ???  
0B47: 41 35        EOR  ($35,X)
0B49: 2C 33 3A     BIT  $3A33
0B4C: 9E           ???  
0B4D: 4D 56 42     EOR  $4256
0B50: 00           BRK  
0B51: 66 0B        ROR  $0B
0B53: B3           ???  
0B54: 38           SEC  
0B55: 97           ???  
0B56: 35 33        AND  $33,X
0B58: 32           ???  
0B59: 36 35        ROL  $35,X
0B5B: 2C 35 39     BIT  $3935
0B5E: 3A           ???  
0B5F: 89           ???  
0B60: 31 34        AND  ($34),Y
0B62: 30 30        BMI  $0B94
0B64: 30 00        BMI  $0B66
0B66: 92           ???  
0B67: 0B           ???  
0B68: 98           TYA  
0B69: 3A           ???  
0B6A: 9F           ???  
0B6B: 20 31 35     JSR  $3531
0B6E: 2C 38 2C     BIT  $2C38
0B71: 31 35        AND  ($35),Y
0B73: 3A           ???  
0B74: 98           TYA  
0B75: 31 35        AND  ($35),Y
0B77: 2C 22 55     BIT  $5522
0B7A: 31 20        AND  ($20),Y
0B7C: 30 20        BMI  $0B9E
0B7E: 32           ???  
0B7F: 20 32 30     JSR  $3032
0B82: 20 30 22     JSR  $2230
0B85: 3A           ???  
0B86: A1 23        LDA  ($23,X)
0B88: 31 35        AND  ($35),Y
0B8A: 2C 41 24     BIT  $2441
0B8D: 3A           ???  
0B8E: A0 31        LDY  #$31
0B90: 35 00        AND  $00,X
0B92: A8           TAY  
0B93: 0B           ???  
0B94: 99 3A 8B     STA  $8B3A,Y
0B97: 41 24        EOR  ($24,X)
0B99: B3           ???  
0B9A: B1 C7        LDA  ($C7),Y
0B9C: 28           PLP  
0B9D: 32           ???  
0B9E: 39 29 A7     AND  $A729,Y
0BA1: 9E           ???  
0BA2: 36 34        ROL  $34,X
0BA4: 37           ???  
0BA5: 33           ???  
0BA6: 38           SEC  
0BA7: 00           BRK  
0BA8: AE 0B 9A     LDX  $9A0B
0BAB: 3A           ???  
0BAC: 8E 00 D2     STX  $D200
0BAF: 0B           ???  
0BB0: 38           SEC  
0BB1: 4A           LSR  
0BB2: 8F           ???  
0BB3: 20 2D 53     JSR  $532D
0BB6: 45 54        EOR  $54
0BB8: 20 55 50     JSR  $5055
0BBB: 20 4D 45     JSR  $454D
0BBE: 4D 4F 52     EOR  $524F
0BC1: 59 20 41     EOR  $4120,Y
0BC4: 4E 44 20     LSR  $2044
0BC7: 4C 4F 41     JMP  $414F
0BCA: 44           ???  
0BCB: 20 43 4F     JSR  $4F43
0BCE: 44           ???  
0BCF: 45 2D        EOR  $2D
0BD1: 00           BRK  
0BD2: EC 0B 39     CPX  $390B
0BD5: 4A           LSR  
0BD6: 96 A5        STX  $A5,Y
0BD8: 4C 42 28     JMP  $2842
0BDB: 58           CLI  
0BDC: 29 B2        AND  #$B2
0BDE: 28           PLP  
0BDF: 58           CLI  
0BE0: AB           ???  
0BE1: 33           ???  
0BE2: 32           ???  
0BE3: 37           ???  
0BE4: 36 38        ROL  $38,X
0BE6: 29 AF        AND  #$AF
0BE8: 32           ???  
0BE9: 35 35        AND  $35,X
0BEB: 00           BRK  
0BEC: 31 0C        AND  ($0C),Y
0BEE: 3A           ???  
0BEF: 4A           LSR  
0BF0: 53           ???  
0BF1: 42           ???  
0BF2: B2           ???  
0BF3: 33           ???  
0BF4: 32           ???  
0BF5: 38           SEC  
0BF6: 30 35        BMI  $0C2D
0BF8: 3A           ???  
0BF9: 4D 56 42     EOR  $4256
0BFC: B2           ???  
0BFD: 33           ???  
0BFE: 32           ???  
0BFF: 38           SEC  
0C00: 34           ???  
0C01: 30 3A        BMI  $0C3D
0C03: 42           ???  
0C04: 4D 56 42     EOR  $4256
0C07: B2           ???  
0C08: 33           ???  
0C09: 32           ???  
0C0A: 38           SEC  
0C0B: 37           ???  
0C0C: 38           SEC  
0C0D: 3A           ???  
0C0E: 4B           ???  
0C0F: 45 52        EOR  $52
0C11: 4E 45 4C     LSR  $4C45
0C14: B2           ???  
0C15: 33           ???  
0C16: 32           ???  
0C17: 39 32 33     AND  $3332,Y
0C1A: 3A           ???  
0C1B: 43           ???  
0C1C: 41 4C        EOR  ($4C,X)
0C1E: 4C B2 33     JMP  $33B2
0C21: 32           ???  
0C22: 39 38 30     AND  $3038,Y
0C25: 3A           ???  
0C26: 4D 36 34     EOR  $3436
0C29: 4B           ???  
0C2A: B2           ???  
0C2B: 33           ???  
0C2C: 33           ???  
0C2D: 30 30        BMI  $0C5F
0C2F: 36 00        ROL  $00,X
0C31: 75 0C        ADC  $0C,X
0C33: 3B           ???  
0C34: 4A           LSR  
0C35: 41 30        EOR  ($30,X)
0C37: B2           ???  
0C38: 33           ???  
0C39: 32           ???  
0C3A: 37           ???  
0C3B: 36 38        ROL  $38,X
0C3D: 3A           ???  
0C3E: 41 31        EOR  ($31,X)
0C40: B2           ???  
0C41: 41 30        EOR  ($30,X)
0C43: AA           TAX  
0C44: 31 3A        AND  ($3A),Y
0C46: 41 32        EOR  ($32,X)
0C48: B2           ???  
0C49: 41 31        EOR  ($31,X)
0C4B: AA           TAX  
0C4C: 31 3A        AND  ($3A),Y
0C4E: 41 33        EOR  ($33,X)
0C50: B2           ???  
0C51: 41 32        EOR  ($32,X)
0C53: AA           TAX  
0C54: 31 3A        AND  ($3A),Y
0C56: 41 34        EOR  ($34,X)
0C58: B2           ???  
0C59: 41 33        EOR  ($33,X)
0C5B: AA           TAX  
0C5C: 31 3A        AND  ($3A),Y
0C5E: 41 35        EOR  ($35,X)
0C60: B2           ???  
0C61: 41 34        EOR  ($34,X)
0C63: AA           TAX  
0C64: 31 3A        AND  ($3A),Y
0C66: 41 36        EOR  ($36,X)
0C68: B2           ???  
0C69: 41 35        EOR  ($35,X)
0C6B: AA           TAX  
0C6C: 31 3A        AND  ($3A),Y
0C6E: 4B           ???  
0C6F: 50 B2        BVC  $0C23
0C71: 32           ???  
0C72: 35 36        AND  $36,X
0C74: 00           BRK  
0C75: 7B           ???  
0C76: 0C           ???  
0C77: 00           BRK  
0C78: 4B           ???  
0C79: 8E 00 A4     STX  $A400
0C7C: 0C           ???  
0C7D: 40           RTI  
0C7E: 4C 81 49     JMP  $4981
0C81: B2           ???  
0C82: 30 A4        BMI  $0C28
0C84: C3           ???  
0C85: 28           PLP  
0C86: 46 24        LSR  $24
0C88: 29 AB        AND  #$AB
0C8A: 31 3A        AND  ($3A),Y
0C8C: 97           ???  
0C8D: 38           SEC  
0C8E: 33           ???  
0C8F: 30 AA        BMI  $0C3B
0C91: 49 2C        EOR  #$2C
0C93: C6 28        DEC  $28
0C95: CA           DEX  
0C96: 28           PLP  
0C97: 46 24        LSR  $24
0C99: 2C 49 AA     BIT  $AA49
0C9C: 31 2C        AND  ($2C),Y
0C9E: 31 29        AND  ($29),Y
0CA0: 29 3A        AND  #$3A
0CA2: 82           ???  
0CA3: 00           BRK  
0CA4: D3           ???  
0CA5: 0C           ???  
0CA6: 46 4C        LSR  $4C
0CA8: 97           ???  
0CA9: 41 30        EOR  ($30,X)
0CAB: 2C 30 3A     BIT  $3A30
0CAE: 97           ???  
0CAF: 41 31        EOR  ($31,X)
0CB1: 2C 38 3A     BIT  $3A38
0CB4: 97           ???  
0CB5: 41 32        EOR  ($32,X)
0CB7: 2C 52 52     BIT  $5252
0CBA: 3A           ???  
0CBB: 97           ???  
0CBC: 41 34        EOR  ($34,X)
0CBE: 2C 31 38     BIT  $3831
0CC1: 36 3A        ROL  $3A,X
0CC3: 97           ???  
0CC4: 41 35        EOR  ($35,X)
0CC6: 2C 32 35     BIT  $3532
0CC9: 35 3A        AND  $3A,X
0CCB: 9E           ???  
0CCC: 4B           ???  
0CCD: 45 52        EOR  $52
0CCF: 4E 45 4C     LSR  $4C45
0CD2: 00           BRK  
0CD3: 06 0D        ASL  $0D
0CD5: 48           PHA  
0CD6: 4C 97 41     JMP  $4197
0CD9: 30 2C        BMI  $0D07
0CDB: C3           ???  
0CDC: 28           PLP  
0CDD: 46 24        LSR  $24
0CDF: 29 3A        AND  #$3A
0CE1: 97           ???  
0CE2: 41 31        EOR  ($31,X)
0CE4: 2C 36 32     BIT  $3236
0CE7: 3A           ???  
0CE8: 97           ???  
0CE9: 41 32        EOR  ($32,X)
0CEB: 2C 33 3A     BIT  $3A33
0CEE: 97           ???  
0CEF: 41 34        EOR  ($34,X)
0CF1: 2C 31 38     BIT  $3831
0CF4: 39 3A 97     AND  $973A,Y
0CF7: 41 35        EOR  ($35,X)
0CF9: 2C 32 35     BIT  $3532
0CFC: 35 3A        AND  $3A,X
0CFE: 9E           ???  
0CFF: 4B           ???  
0D00: 45 52        EOR  $52
0D02: 4E 45 4C     LSR  $4C45
0D05: 00           BRK  
0D06: 0C           ???  
0D07: 0D 4F 4C     ORA  $4C4F
0D0A: 8E 00 00     STX  $0000
0D0D: 00           BRK  
0D0E: 46 24        LSR  $24
0D10: 29 3A        AND  #$3A
0D12: 97           ???  
0D13: 41 31        EOR  ($31,X)
0D15: 2C 36 32     BIT  $3236
0D18: 3A           ???  
0D19: 97           ???  
0D1A: 41 32        EOR  ($32,X)
0D1C: 2C 33 3A     BIT  $3A33
0D1F: 97           ???  
0D20: 41 34        EOR  ($34,X)
0D22: 2C 31 38     BIT  $3831
0D25: 39 3A 97     AND  $973A,Y
0D28: 41 35        EOR  ($35,X)
0D2A: 2C 32 35     BIT  $3532
0D2D: 35 3A        AND  $3A,X
0D2F: 9E           ???  
0D30: 4B           ???  
0D31: 45 52        EOR  $52
0D33: 4E 45 4C     LSR  $4C45
0D36: 00           BRK  
0D37: 1B           ???  
0D38: 0D 4F 4C     ORA  $4C4F
0D3B: 8E 00 00     STX  $0000
0D3E: 00           BRK  
0D3F: 00           BRK  
0D40: FF           ???  
0D41: FF           ???  