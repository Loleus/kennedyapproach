0801: FF FF FF     ISB  $FFFF,X
0804: FF 8F CC     ISB  $CC8F,X
0807: 00           BRK  
0808: 2C 08 01     BIT  $0108
080B: 00           BRK  
080C: 97 35        SAX  $35,Y
080E: 32           JAM  
080F: 2C 33 35     BIT  $3533
0812: 3A           NOP  
0813: 97 35        SAX  $35,Y
0815: 36 2C        ROL  $2C,X
0817: 33 35        RLA  ($35),Y
0819: 3A           NOP  
081A: 97 38        SAX  $38,Y
081C: 30 38        BMI  $0856
081E: 2C 32 33     BIT  $3332
0821: 34 3A        NOP  $3A,X
0823: 97 37        SAX  $37,Y
0825: 39 32 2C     AND  $2C32,Y
0828: 31 39        AND  ($39),Y
082A: 33 00        RLA  ($00),Y
082C: 6E 08 02     ROR  $0208
082F: 00           BRK  
0830: 8B 41        ANE  #$41
0832: B2           JAM  
0833: 30 A7        BMI  $07DC
0835: 41 B2        EOR  ($B2,X)
0837: 31 3A        AND  ($3A),Y
0839: 99 22 93     STA  $9322,Y
083C: 98           TYA  
083D: 4C 4F 41     JMP  $414F
0840: 44 49        NOP  $49
0842: 4E 47 20     LSR  $2047
0845: 4B 45        ALR  #$45
0847: 4E 4E 45     LSR  $454E
084A: 44 59        NOP  $59
084C: 20 41 50     JSR  $5041
084F: 50 52        BVC  $08A3
0851: 4F 41 43     SRE  $4341
0854: 48           PHA  
0855: 2E 2E 2E     ROL  $2E2E
0858: 20 20 20     JSR  $2020
085B: 20 20 20     JSR  $2020
085E: 20 20 20     JSR  $2020
0861: 20 22 3B     JSR  $3B22
0864: 3A           NOP  
0865: 93 22        SHA  ($22),Y
0867: 4C 22 2C     JMP  $2C22
086A: 38           SEC  
086B: 2C 31 00     BIT  $0031
086E: 84 08        STY  $08
0870: 03 00        SLO  ($00,X)
0872: 8B 42        ANE  #$42
0874: B2           JAM  
0875: 30 A7        BMI  $081E
0877: 42           JAM  
0878: B2           JAM  
0879: 31 3A        AND  ($3A),Y
087B: 93 22        SHA  ($22),Y
087D: 52           JAM  
087E: 22           JAM  
087F: 2C 38 2C     BIT  $2C38
0882: 31 00        AND  ($00),Y
0884: A4 08        LDY  $08
0886: 04 00        NOP  $00
0888: 8B 43        ANE  #$43
088A: B2           JAM  
088B: 30 A7        BMI  $0834
088D: 43 B2        SRE  ($B2,X)
088F: 31 3A        AND  ($3A),Y
0891: 97 35        SAX  $35,Y
0893: 33 32        RLA  ($32),Y
0895: 37 32        RLA  $32,X
0897: 2C 33 30     BIT  $3033
089A: 3A           NOP  
089B: 93 22        SHA  ($22),Y
089D: 48           PHA  
089E: 22           JAM  
089F: 2C 38 2C     BIT  $2C38
08A2: 31 00        AND  ($00),Y
08A4: C5 08        CMP  $08
08A6: 0A           ASL  A
08A7: 00           BRK  
08A8: 97 35        SAX  $35,Y
08AA: 33 32        RLA  ($32),Y
08AC: 38           SEC  
08AD: 30 2C        BMI  $08DB
08AF: 31 3A        AND  ($3A),Y
08B1: 97 35        SAX  $35,Y
08B3: 33 32        RLA  ($32),Y
08B5: 38           SEC  
08B6: 31 2C        AND  ($2C),Y
08B8: 31 3A        AND  ($3A),Y
08BA: 97 35        SAX  $35,Y
08BC: 33 32        RLA  ($32),Y
08BE: 36 35        ROL  $35,X
08C0: 2C 31 35     BIT  $3531
08C3: 35 00        AND  $00,X
08C5: E7 08        ISB  $08
08C7: 14 00        NOP  $00,X
08C9: 97 34        SAX  $34,Y
08CB: 36 2C        ROL  $2C,X
08CD: 33 32        RLA  ($32),Y
08CF: 3A           NOP  
08D0: 97 34        SAX  $34,Y
08D2: 38           SEC  
08D3: 2C 33 32     BIT  $3233
08D6: 3A           NOP  
08D7: 97 35        SAX  $35,Y
08D9: 30 2C        BMI  $0907
08DB: 33 32        RLA  ($32),Y
08DD: 3A           NOP  
08DE: 9C 3A 93     SHY  $933A,X
08E1: 22           JAM  
08E2: 47 22        SRE  $22
08E4: 2C 38 00     BIT  $0038
08E7: 00           BRK  
08E8: 00           BRK  
08E9: 9C 3A 93     SHY  $933A,X
08EC: 22           JAM  
08ED: 47 22        SRE  $22
08EF: 2C 38 00     BIT  $0038
08F2: 00           BRK  
08F3: 00           BRK  
08F4: 36 2C        ROL  $2C,X
08F6: 33 32        RLA  ($32),Y
08F8: 3A           NOP  
08F9: 97 34        SAX  $34,Y
08FB: 38           SEC  
08FC: 2C 33 32     BIT  $3233
08FF: 3A           NOP  
0900: 97 35        SAX  $35,Y
0902: 30 2C        BMI  $0930
0904: 33 32        RLA  ($32),Y
0906: 3A           NOP  
0907: 9C 3A 93     SHY  $933A,X
090A: 22           JAM  
090B: 47 22        SRE  $22
090D: 2C 38 00     BIT  $0038
0910: 00           BRK  
0911: 00           BRK  
0912: 41 33        EOR  ($33,X)
0914: 2C 32 30     BIT  $3032
0917: 38           SEC  
0918: 3A           NOP  
0919: 97 41        SAX  $41,Y
091B: 34 2C        NOP  $2C,X
091D: 30 3A        BMI  $0959
091F: 97          .BYTE $97
