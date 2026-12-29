0801: 10 08        BPL  $080B
0803: D1 07        CMP  ($07),Y
0805: 9E 32 30     SHX  $3032,Y
0808: 36 36        ROL  $36,X
080A: 20 4A 45     JSR  $454A
080D: 44 49        NOP  $49
080F: 00           BRK  
0810: 00           BRK  
0811: 00           BRK  
0812: 4B A2        ALR  #$A2
0814: BA           TSX  
0815: BD 0D 07     LDA  $070D,X
0818: 48           PHA  
0819: A0 8F        LDY  #$8F
081B: B9 30 08     LDA  $0830,Y
081E: 99 FF 00     STA  $00FF,Y
0821: 88           DEY  
0822: D0 F7        BNE  $081B
0824: 49 E3        EOR  #$E3
0826: E8           INX  
0827: 97 24        SAX  $24,Y
0829: BD 15 07     LDA  $0715,X
082C: E7 24        ISB  $24
082E: 4C 00 01     JMP  $0100
0831: A8           TAY  
0832: 78           SEI  
0833: E6 01        INC  $01
0835: A2 C5        LDX  #$C5
0837: A9 75        LDA  #$75
0839: 86 AE        STX  $AE
083B: 85 AF        STA  $AF
083D: A9 00        LDA  #$00
083F: 85 AC        STA  $AC
0841: 85 AD        STA  $AD
0843: A5 AC        LDA  $AC
0845: D0 02        BNE  $0849
0847: C6 AD        DEC  $AD
0849: C6 AC        DEC  $AC
084B: A5 AE        LDA  $AE
084D: D0 02        BNE  $0851
084F: C6 AF        DEC  $AF
0851: C6 AE        DEC  $AE
0853: B1 AE        LDA  ($AE),Y
0855: 91 AC        STA  ($AC),Y
0857: A5 AF        LDA  $AF
0859: C9 08        CMP  #$08
085B: D0 E6        BNE  $0843
085D: A5 AE        LDA  $AE
085F: C9 C0        CMP  #$C0
0861: D0 E0        BNE  $0843
0863: A2 00        LDX  #$00
0865: A9 08        LDA  #$08
0867: 86 AE        STX  $AE
0869: 85 AF        STA  $AF
086B: A2 01        LDX  #$01
086D: A0 00        LDY  #$00
086F: 84 A4        STY  $A4
0871: B1 AC        LDA  ($AC),Y
0873: C9 B7        CMP  #$B7
0875: D0 13        BNE  $088A
0877: A2 03        LDX  #$03
0879: C8           INY  
087A: B1 AC        LDA  ($AC),Y
087C: 85 A4        STA  $A4
087E: C8           INY  
087F: B1 AC        LDA  ($AC),Y
0881: C6 A4        DEC  $A4
0883: A4 A4        LDY  $A4
0885: 91 AE        STA  ($AE),Y
0887: 88           DEY  
0888: D0 FB        BNE  $0885
088A: 91 AE        STA  ($AE),Y
088C: A5 A4        LDA  $A4
088E: 38           SEC  
088F: 65 AE        ADC  $AE
0891: 85 2D        STA  $2D
0893: 85 AE        STA  $AE
0895: 90 02        BCC  $0899
0897: E6 AF        INC  $AF
0899: 8A           TXA  
089A: 18           CLC  
089B: 65 AC        ADC  $AC
089D: 85 AC        STA  $AC
089F: 90 CA        BCC  $086B
08A1: E6 AD        INC  $AD
08A3: D0 C6        BNE  $086B
08A5: EA           NOP  
08A6: EA           NOP  
08A7: EA           NOP  
08A8: EA           NOP  
08A9: EA           NOP  
08AA: 68           PLA  
08AB: 49 EE        EOR  #$EE
08AD: 85 01        STA  $01
08AF: 58           CLI  
08B0: A5 AF        LDA  $AF
08B2: 20 57 A6     JSR  $A657
08B5: 68           PLA  
08B6: 68           PLA  
08B7: 20 8C 01     JSR  $018C
08BA: 6C 02 A0     JMP  ($A002)
08BD: 4C 00 58     JMP  $5800
08C0: 3E 14 8A     ROL  $8A14,X
08C3: 67 2F        RRA  $2F
08C5: 91 05        STA  ($05),Y
08C7: 2B 7E        ANC  #$7E
08C9: D5 8C        CMP  $8C,X
08CB: 27 90        RLA  $90
08CD: 43 2A        SRE  ($2A,X)
08CF: B1 72        LDA  ($72),Y
08D1: 68           PLA  
08D2: 9E F2 A1     SHX  $A1F2,Y
08D5: B6 C4        LDX  $C4,Y
08D7: 8A           TXA  
08D8: 89 91        NOP  #$91
08DA: 73 F5        RRA  ($F5),Y
08DC: A6 B3        LDX  $B3
08DE: C7 8D        DCP  $8D
08E0: 91 DD        STA  ($DD),Y
08E2: 2C BA 41     BIT  $41BA
08E5: 6D 7F E3     ADC  $E37F
08E8: 72           JAM  
08E9: 8D 4A 1C     STA  $1C4A
08EC: 53 67        SRE  ($67),Y
08EE: DF E9 38     DCP  $38E9,X
08F1: D4 B1        NOP  $B1,X
08F3: 7A           NOP  
08F4: 62           JAM  
08F5: C8           INY  
08F6: A5 02        LDA  $02
08F8: 19 D3 B2     ORA  $B2D3,Y
08FB: A6 AC        LDX  $AC
08FD: EF 07 8A     ISB  $8A07
0900: 91 8A        STA  ($8A),Y
0902: B3 69        LAX  ($69),Y
0904: 83 C1        SAX  ($C1,X)
0906: 5D 70 88     EOR  $8870,X
0909: 50 F7        BVC  $0902
090B: D2           JAM  
090C: 8C B1 A7     STY  $A7B1
090F: 42           JAM  
0910: 93 75        SHA  ($75),Y
0912: 8F B3 C6     SAX  $C6B3
0915: A5 D2        LDA  $D2
0917: E2 29        NOP  #$29
0919: 38           SEC  
091A: 47 56        SRE  $56
091C: 1B AF CE     SLO  $CEAF,Y
091F: DA           NOP  
0920: 39 21 78     AND  $7821,Y
0923: 45 36        EOR  $36
0925: 27 D5        RLA  $D5
0927: AC 90 8A     LDY  $8A90
092A: 5B 1F D4     SRE  $D41F,Y
092D: E5 63        SBC  $63
092F: 89 33        NOP  #$33
0931: 4C 1D 3A     JMP  $3A1D
0934: 8F 92 7E     SAX  $7E92
0937: F5 90        SBC  $90,X
0939: 16 C4        ASL  $C4,X
093B: D5 F2        CMP  $F2,X
093D: 98           TYA  
093E: D0 E7        BNE  $0927
0940: 11 9A        ORA  ($9A),Y
0942: B3 D5        LAX  ($D5),Y
0944: F3 8E        ISB  ($8E),Y
0946: F6 01        DEC  $01,X
0948: 09 28        ORA  #$28
094A: A3 F2        LAX  ($F2,X)
094C: 8A           TXA  
094D: B4 FC        LDY  $FC,X
094F: BE 66 45     LDX  $4566,Y
0952: 3B D7 E8     RLA  $E8D7,Y
0955: A6 D5        LDX  $D5
0957: EC 01 2A     CPX  $2A01
095A: 3D 6C 7E     AND  $7E6C,X
095D: 9F 51 40     SHA  $4051,Y
0960: 92           JAM  
0961: 65 FB        ADC  $FB
0963: A4 8D        LDY  $8D
0965: C3 61        DCP  ($61,X)
0967: 80 F4        NOP  #$F4
0969: E8           INX  
096A: DC BA 43     NOP  $43BA,X
096D: 90 87        BCC  $08F6
096F: 65 93        ADC  $93
0971: FB D5 F0     ISB  $F0D5,Y
0974: 1A           NOP  
0975: 67 D3        RRA  $D3
0977: 74 11        NOP  $11,X
0979: 73 4F        RRA  ($4F),Y
097B: B4 D1        LDY  $D1,X
097D: C6 3D        DEC  $3D
097F: 6A           ROR  A
0980: 8C 19 5F     STY  $5F19
0983: 72           JAM  
0984: B3 21        LAX  ($21),Y
0986: 69 03        ADC  #$03
0988: 90 28        BCC  $09B2
098A: 4F 1A 5C     SRE  $5C1A
098D: 7E 6D 83     ROR  $836D,X
0990: 77 65        RRA  $65,X
0992: 92           JAM  
0993: 8B 36        ANE  #$36
0995: D7 F1        DCP  $F1,X
0997: 7E A7 C4     ROR  $C4A7,X
099A: E6 72        INC  $72
099C: 19 8E F5     ORA  $F58E,Y
099F: 27 E4        RLA  $E4
09A1: AB C7        LAX  #$C7
09A3: DF 89 E1     DCP  $E189,X
09A6: 01 28        ORA  ($28,X)
09A8: 3B 4E 7A     RLA  $7A4E,Y
09AB: 8D 9E B4     STA  $B49E
09AE: F8           SED  
09AF: E6 B1        INC  $B1
09B1: E2 F3        NOP  #$F3
09B3: E6 73        INC  $73
09B5: 62           JAM  
09B6: 5A           NOP  
09B7: 89 E7        NOP  #$E7
09B9: 1B 01 80     SLO  $8001,Y
09BC: 28           PLP  
09BD: D6 70        DEC  $70,X
09BF: B7 08        LAX  $08,Y
09C1: 00           BRK  
09C2: 40           RTI  
09C3: 63 5C        RRA  ($5C,X)
09C5: 0A           ASL  A
09C6: 00           BRK  
09C7: 00           BRK  
09C8: 00           BRK  
09C9: A0 A0        LDY  #$A0
09CB: 00           BRK  
09CC: 61 E1        ADC  ($E1,X)
09CE: 68           PLA  
09CF: F7 8F        ISB  $8F,X
09D1: 30 DA        BMI  $09AD
09D3: 8F 4E 18     SAX  $184E
09D6: EF D2 C3     ISB  $C3D2
09D9: C3 C3        DCP  ($C3,X)
09DB: D1 EF        CMP  ($EF),Y
09DD: 1F 60 B5     SLO  $B560,X
09E0: 1E 9C 31     ASL  $319C,X
09E3: DF A5 87     DCP  $87A5,X
09E6: 87 86        SAX  $86
09E8: A2 DF        LDX  #$DF
09EA: 3E C1 6B     ROL  $6BC1,X
09ED: 3C 39 63     NOP  $6339,X
09F0: BE 4B 0F     LDX  $0F4B,Y
09F3: 8F 0C 45     SAX  $450C
09F6: BF 7D 0C     LAX  $0C7D,Y
09F9: 00           BRK  
09FA: 08           PHP  
09FB: 08           PHP  
09FC: 09 09        ORA  #$09
09FE: 0A           ASL  A
09FF: 0B 0B        ANC  #$0B
0A01: 0C 0D 0E     NOP  $0E0D
0A04: 0E 0F 10     ASL  $100F
0A07: 10 11        BPL  $0A1A
0A09: 12           JAM  
0A0A: 13 15        SLO  ($15),Y
0A0C: 16 17        ASL  $17,X
0A0E: 19 1A 1C     ORA  $1C1A,Y
0A11: 1D 1F 21     ORA  $211F,X
0A14: 21 23        AND  ($23,X)
0A16: 25 27        AND  $27
0A18: 2A           ROL  A
0A19: 2C 2F 32     BIT  $322F
0A1C: 35 38        AND  $38,X
0A1E: 3B 3F 43     RLA  $433F,Y
0A21: 43 47        SRE  ($47,X)
0A23: 4B 4F        ALR  #$4F
0A25: 54 07        NOP  $07,X
0A27: 72           JAM  
0A28: 09 78        ORA  #$78
0A2A: 09 7E        ORA  #$7E
0A2C: 09 88        ORA  #$88
0A2E: 09 C7        ORA  #$C7
0A30: 09 0B        ORA  #$0B
0A32: 0A           ASL  A
0A33: 39 0A 9B     AND  $9B0A,Y
0A36: 0A           ASL  A
0A37: E9 0A        SBC  #$0A
0A39: 13 0B        SLO  ($0B),Y
0A3B: 6E 0B C3     ROR  $C30B
0A3E: 0B 04        ANC  #$04
0A40: 08           PHP  
0A41: 10 20        BPL  $0A63
0A43: 41 49        EOR  ($49,X)
0A45: 4E 4A 42     LSR  $424A
0A48: 5E 77 5E     LSR  $5E77,X
0A4B: 62           JAM  
0A4C: 55 49        EOR  $49,X
0A4E: 5E 4D 41     LSR  $414D,X
0A51: 56 49        LSR  $49,X
0A53: 3D 2A 63     AND  $632A,X
0A56: 55 49        EOR  $49,X
0A58: 2A           ROL  A
0A59: 73 61        RRA  ($61),Y
0A5B: 55 2A        EOR  $2A,X
0A5D: 7F 71 5D     RRA  $5D71,X
0A60: 61 55        ADC  ($55,X)
0A62: 5D 4D 55     EOR  $554D,X
0A65: 49 4D        EOR  #$4D
0A67: 41 49        EOR  ($49,X)
0A69: 3D 41 31     AND  $3141,X
0A6C: 3D 29 31     AND  $3129,X
0A6F: 3D 41 49     AND  $4941,X
0A72: 4D 55 5D     EOR  $5D55
0A75: 61 6E        ADC  ($6E,X)
0A77: 6D 75 7A     ADC  $7A75
0A7A: 52           JAM  
0A7B: 56 3E        LSR  $3E,X
0A7D: 42           JAM  
0A7E: 26 02        ROL  $02
0A80: 2A           ROL  A
0A81: 02           JAM  
0A82: 0E 02 03     ASL  $0302
0A85: 0D 15 1A     ORA  $1A15
0A88: 16 0E        ASL  $0E,X
0A8A: 22           JAM  
0A8B: 49 3D        EOR  #$3D
0A8D: 1A           NOP  
0A8E: 41 2D        EOR  ($2D,X)
0A90: 15 19        ORA  $19,X
0A92: 21 15        AND  ($15,X)
0A94: 0D 15 21     ORA  $2115
0A97: 15 09        ORA  $09,X
0A99: 0D 15 09     ORA  $0915
0A9C: 0D 19 15     ORA  $1519
0A9F: 0D 15 19     ORA  $1915
0AA2: 21 15        AND  ($15,X)
0AA4: 0D 29 21     ORA  $2129
0AA7: 19 21 21     ORA  $2121,Y
0AAA: 21 19        AND  ($19,X)
0AAC: 22           JAM  
0AAD: 02           JAM  
0AAE: 01 21        ORA  ($21,X)
0AB0: 21 19        AND  ($19,X)
0AB2: 22           JAM  
0AB3: 02           JAM  
0AB4: 22           JAM  
0AB5: 02           JAM  
0AB6: B5 09        LDA  $09,X
0AB8: 0D 15 1D     ORA  $1D15
0ABB: 21 2A        AND  ($2A,X)
0ABD: 29 2D        AND  #$2D
0ABF: 3A           NOP  
0AC0: 1E 22 0A     ASL  $0A22,X
0AC3: 0E B7 04     ASL  $04B7
0AC6: 03 4D        SLO  ($4D,X)
0AC8: 55 5E        EOR  $5E,X
0ACA: 56 4E        LSR  $4E,X
0ACC: 4E 4B 42     LSR  $424B
0ACF: 42           JAM  
0AD0: 56 56        LSR  $56,X
0AD2: 49 3D        EOR  #$3D
0AD4: 22           JAM  
0AD5: 62           JAM  
0AD6: 62           JAM  
0AD7: 55 49        EOR  $49,X
0AD9: 22           JAM  
0ADA: 72           JAM  
0ADB: 72           JAM  
0ADC: 61 55        ADC  ($55,X)
0ADE: 02           JAM  
0ADF: 7E 7E 71     ROR  $717E,X
0AE2: 5D 61 55     EOR  $5561,X
0AE5: 5D 4D 55     EOR  $554D,X
0AE8: 49 4D        EOR  #$4D
0AEA: 41 B7        EOR  ($B7,X)
0AEC: 04 5F        NOP  $5F
0AEE: B7 04        LAX  $04,Y
0AF0: 03 40        SLO  ($40,X)
0AF2: 48           PHA  
0AF3: 4C 54 5D     JMP  $5D54
0AF6: 49 4D        EOR  #$4D
0AF8: 41 49        EOR  ($49,X)
0AFA: 3D 41 29     AND  $2941,X
0AFD: 2D 21 29     AND  $2921
0B00: 41 49        EOR  ($49,X)
0B02: 39 41 4D     AND  $4D41,Y
0B05: 55 49        EOR  $49,X
0B07: 4D 5D 61     EOR  $615D
0B0A: 55 5C        EOR  $5C,X
0B0C: 70 74        BVS  $0B82
0B0E: 7C 81 71     NOP  $7181,X
0B11: 75 5D        ADC  $5D,X
0B13: 61 55        ADC  ($55,X)
0B15: 5D 4D 55     EOR  $554D,X
0B18: 49 4D        EOR  #$4D
0B1A: 5D 61 55     EOR  $5561,X
0B1D: 5D 75 81     EOR  $8175,X
0B20: 89 75        NOP  #$75
0B22: 81 89        STA  ($89,X)
0B24: 7D 80 90     ADC  $9080,X
0B27: 98           TYA  
0B28: A4 A9        LDY  $A9
0B2A: 91 95        STA  ($95),Y
0B2C: 89 91        NOP  #$91
0B2E: 7D 81 75     ADC  $7581,X
0B31: 7D 71 75     ADC  $7571,X
0B34: 81 89        STA  ($89,X)
0B36: 7D 81 91     ADC  $9181,X
0B39: 95 89        STA  $89,X
0B3B: 91 A9        STA  ($A9),Y
0B3D: 89 7D        NOP  #$7D
0B3F: 81 A9        STA  ($A9,X)
0B41: 7D 71 75     ADC  $7571,X
0B44: A9 91        LDA  #$91
0B46: 81 75        STA  ($75,X)
0B48: 91 81        STA  ($81),Y
0B4A: 75 5D        ADC  $5D,X
0B4C: 81 75        STA  ($75,X)
0B4E: 5D 4D 75     EOR  $754D,X
0B51: 5D 4D 0F     EOR  $0F4D,X
0B54: 03 0F        SLO  ($0F,X)
0B56: 03 0F        SLO  ($0F,X)
0B58: 03 0C        SLO  ($0C,X)
0B5A: 14 18        NOP  $18,X
0B5C: 20 29 15     JSR  $1529
0B5F: 19 0D 19     ORA  $190D,Y
0B62: 15 19        ORA  $19,X
0B64: 0D 15 09     ORA  $0915
0B67: 0D 19 21     ORA  $2119
0B6A: 15 0D        ORA  $0D,X
0B6C: 4D 55 49     EOR  $4955
0B6F: 4D 5D 61     EOR  $615D
0B72: 55 5C        EOR  $5C,X
0B74: 54 4C        NOP  $4C,X
0B76: 48           PHA  
0B77: 4D 41 76     EOR  $7641
0B7A: 02           JAM  
0B7B: 28           PLP  
0B7C: 40           RTI  
0B7D: 48           PHA  
0B7E: 4C 55 49     JMP  $4955
0B81: 4D 5D 61     EOR  $615D
0B84: 55 5D        EOR  $5D,X
0B86: 4D 55 49     EOR  $4955
0B89: 4D 41 2D     EOR  $2D41
0B8C: 21 29        AND  ($29,X)
0B8E: 19 21 15     ORA  $1521,Y
0B91: 19 0D 19     ORA  $190D,Y
0B94: 29 0D        AND  #$0D
0B96: 19 29 0D     ORA  $0D29,Y
0B99: 19 29 0D     ORA  $0D29,Y
0B9C: 19 29 0D     ORA  $0D29,Y
0B9F: 19 29 42     ORA  $4229,Y
0BA2: 42           JAM  
0BA3: 5E 56 42     LSR  $4256,X
0BA6: 42           JAM  
0BA7: 76 72        ROR  $72,X
0BA9: 42           JAM  
0BAA: 42           JAM  
0BAB: 76 72        ROR  $72,X
0BAD: 42           JAM  
0BAE: 42           JAM  
0BAF: 76 72        ROR  $72,X
0BB1: 42           JAM  
0BB2: 42           JAM  
0BB3: 5E 56 42     LSR  $4256,X
0BB6: 42           JAM  
0BB7: 4E 4A 42     LSR  $424A
0BBA: 42           JAM  
0BBB: 42           JAM  
0BBC: 3E 42 42     ROL  $4242,X
0BBF: 42           JAM  
0BC0: 3E 42 42     ROL  $4242,X
0BC3: 42           JAM  
0BC4: 3E 43 03     ROL  $0343,X
0BC7: 43 03        SRE  ($03,X)
0BC9: 03 03        SLO  ($03,X)
0BCB: 76 6D        ROR  $6D,X
0BCD: 61 5E        ADC  ($5E,X)
0BCF: 56 4E        LSR  $4E,X
0BD1: 4A           LSR  A
0BD2: 4E 42 B7     LSR  $B742
0BD5: 04 76        NOP  $76
0BD7: 75 6D        ADC  $6D,X
0BD9: 75 7D        ADC  $7D,X
0BDB: B7 04        LAX  $04,Y
0BDD: 82 81        NOP  #$81
0BDF: 7D 81 89     ADC  $8981,X
0BE2: B7 05        LAX  $05,Y
0BE4: 92           JAM  
0BE5: 89 81        NOP  #$81
0BE7: 8A           TXA  
0BE8: 7D 81 8A     ADC  $8A81,X
0BEB: 8A           TXA  
0BEC: 8A           TXA  
0BED: 81 7D        STA  ($7D,X)
0BEF: 82 75        NOP  #$75
0BF1: 7D 82 89     ADC  $8982,X
0BF4: 91 96        STA  ($96),Y
0BF6: 89 81        NOP  #$81
0BF8: 7E 6D 75     ROR  $756D,X
0BFB: 7E 81 89     ROR  $8981,X
0BFE: 92           JAM  
0BFF: 81 7D        STA  ($7D,X)
0C01: 76 A9        ROR  $A9,X
0C03: A5 AA        LDA  $AA
0C05: 96 8A        STX  $8A,Y
0C07: 86 8A        STX  $8A
0C09: 95 91        STA  $91,X
0C0B: 96 8A        STX  $8A,Y
0C0D: 7A           NOP  
0C0E: 76 7A        ROR  $7A,X
0C10: 89 81        NOP  #$81
0C12: 8A           TXA  
0C13: 7E 72 95     ROR  $9572,X
0C16: 91 96        STA  ($96),Y
0C18: 89 85        NOP  #$85
0C1A: 8A           TXA  
0C1B: 72           JAM  
0C1C: 76 4E        ROR  $4E,X
0C1E: 56 76        LSR  $76,X
0C20: 5E 72 03     LSR  $0372,X
0C23: 03 03        SLO  ($03,X)
0C25: 02           JAM  
0C26: 4D 55 5E     EOR  $5E55
0C29: 55 5D        EOR  $5D,X
0C2B: 62           JAM  
0C2C: 5D 61 4A     EOR  $4A61,X
0C2F: 5D 61 6E     EOR  $6E61,X
0C32: 61 6D        ADC  ($6D,X)
0C34: 76 6D        ROR  $6D,X
0C36: 75 56        ADC  $56,X
0C38: 6D 75 7E     ADC  $7E75
0C3B: 75 7D        ADC  $7D,X
0C3D: 82 7D        NOP  #$7D
0C3F: 81 67        STA  ($67,X)
0C41: 01 65        ORA  ($65,X)
0C43: 71 75        ADC  ($75),Y
0C45: 7D 75 71     ADC  $7175,X
0C48: 65 5F        ADC  $5F
0C4A: 02           JAM  
0C4B: 4D 55 5E     EOR  $5E55
0C4E: 42           JAM  
0C4F: 76 61        ROR  $61,X
0C51: 5D 56 49     EOR  $4956,X
0C54: 4D 56 3A     EOR  $3A56
0C57: 6E 5D 55     ROR  $555D
0C5A: 4E 76 76     LSR  $7676
0C5D: 76 63        ROR  $63,X
0C5F: 02           JAM  
0C60: 89 81        NOP  #$81
0C62: 8A           TXA  
0C63: 61 5D        ADC  ($5D,X)
0C65: 62           JAM  
0C66: 5E 62 6E     LSR  $6E62,X
0C69: 76 62        ROR  $62,X
0C6B: 56 B7        LSR  $B7,X
0C6D: 04 72        NOP  $72
0C6F: 4A           LSR  A
0C70: 5E 5E 42     LSR  $425E,X
0C73: 5E 4A 5E     LSR  $5E4A,X
0C76: 03 03        SLO  ($03,X)
0C78: 03 02        SLO  ($02,X)
0C7A: 0D 15 1A     ORA  $1A15
0C7D: 15 19        ORA  $19,X
0C7F: 22           JAM  
0C80: 19 21 2A     ORA  $2A21,Y
0C83: 19 21 2A     ORA  $2A21,Y
0C86: 21 29        AND  ($29,X)
0C88: 2E 29 2D     ROL  $2D29
0C8B: 36 29        ROL  $29,X
0C8D: 31 36        AND  ($36),Y
0C8F: 31 35        AND  ($35),Y
0C91: 0E 05 0D     ASL  $0D05
0C94: 16 16        ASL  $16,X
0C96: 16 0E        ASL  $0E,X
0C98: 0A           ASL  A
0C99: B6 0E        LDX  $0E,Y
0C9B: 0E 0E 36     ASL  $360E
0C9E: 2E 2A 22     ROL  $222A
0CA1: 29 2D        AND  #$2D
0CA3: 36 2E        ROL  $2E,X
0CA5: 2A           ROL  A
0CA6: 22           JAM  
0CA7: 1A           NOP  
0CA8: 21 29        AND  ($29,X)
0CAA: 2E 2A 2E     ROL  $2E2A
0CAD: 1A           NOP  
0CAE: 16 0E        ASL  $0E,X
0CB0: 0A           ASL  A
0CB1: 0E 16 1A     ASL  $1A16
0CB4: 22           JAM  
0CB5: 1A           NOP  
0CB6: 22           JAM  
0CB7: 2A           ROL  A
0CB8: 2E 22 4A     ROL  $4A22
0CBB: 56 56        LSR  $56,X
0CBD: 4A           LSR  A
0CBE: 4A           LSR  A
0CBF: 22           JAM  
0CC0: 1A           NOP  
0CC1: 15 0D        ORA  $0D,X
0CC3: 2E 29 21     ROL  $2129
0CC6: 2A           ROL  A
0CC7: B6 1B        LDX  $1B,Y
0CC9: 0C 6B 0C     NOP  $0C6B
0CCC: BB 0C 00     LAS  $000C,Y
0CCF: A8           TAY  
0CD0: A9 AA        LDA  #$AA
0CD2: AB AC        LAX  #$AC
0CD4: AD AE AF     LDA  $AFAE
0CD7: D0 D1        BNE  $0CAA
0CD9: D2           JAM  
0CDA: D0 D1        BNE  $0CAD
0CDC: D2           JAM  
0CDD: D0 D1        BNE  $0CB0
0CDF: B3 B4        LAX  ($B4),Y
0CE1: B5 B6        LDA  $B6,X
0CE3: B7 01        LAX  $01,Y
0CE5: B7 B8        LAX  $B8,Y
0CE7: B9 BA BB     LDA  $BBBA,Y
0CEA: BC BD BE     LDY  $BEBD,X
0CED: BF C0 C1     LAX  $C1C0,Y
0CF0: C2 C3        NOP  #$C3
0CF2: C4 C5        CPY  $C5
0CF4: C6 C7        DEC  $C7
0CF6: C8           INY  
0CF7: 00           BRK  
0CF8: 00           BRK  
0CF9: B0 B1        BCS  $0CAC
0CFB: B2           JAM  
0CFC: FE B7 19     INC  $19B7,X
0CFF: 00           BRK  
0D00: FF 1E C9     ISB  $C91E,X
0D03: CA           DEX  
0D04: CB CC        SBX  #$CC
0D06: CD CE CF     CMP  $CFCE
0D09: 00           BRK  
0D0A: 00           BRK  
0D0B: 80 81        NOP  #$81
0D0D: 82 83        NOP  #$83
0D0F: 84 85        STY  $85
0D11: 86 87        STX  $87
0D13: 88           DEY  
0D14: 89 8A        NOP  #$8A
0D16: 8B 8C        ANE  #$8C
0D18: 8D 8E B7     STA  $B78E
0D1B: 08           PHP  
0D1C: 00           BRK  
0D1D: 94 95        STY  $95,X
0D1F: 96 97        STX  $97,Y
0D21: 98           TYA  
0D22: 99 9A 9B     STA  $9B9A,Y
0D25: 9C 9D 9E     SHY  $9E9D,X
0D28: 9F A0 A1     SHA  $A1A0,Y
0D2B: A2 00        LDX  #$00
0D2D: 00           BRK  
0D2E: 8F 90 91     SAX  $9190
0D31: 92           JAM  
0D32: 93 FC        SHA  ($FC),Y
0D34: B7 1A        LAX  $1A,Y
0D36: 00           BRK  
0D37: FD A3 A4     SBC  $A4A3,X
0D3A: A5 A6        LDA  $A6
0D3C: A7 00        LAX  $00
0D3E: 00           BRK  
0D3F: D3 D4        DCP  ($D4),Y
0D41: D5 D6        CMP  $D6,X
0D43: D7 D8        DCP  $D8,X
0D45: D9 DA DB     CMP  $DBDA,Y
0D48: DC DD DE     NOP  $DEDD,X
0D4B: DF E0 E1     DCP  $E1E0,X
0D4E: E2 E3        NOP  #$E3
0D50: E4 E5        CPX  $E5
0D52: E6 E7        INC  $E7
0D54: E8           INX  
0D55: F0 F1        BEQ  $0D48
0D57: EF F0 F1     ISB  $F1F0
0D5A: EF F0 F1     ISB  $F1F0
0D5D: F2           JAM  
0D5E: F3 F4        ISB  ($F4),Y
0D60: F5 F6        SBC  $F6,X
0D62: F7 F8        ISB  $F8,X
0D64: F9 00 00     SBC  $0000,Y
0D67: E9 EA        SBC  #$EA
0D69: EB EC        SBC  #$EC
0D6B: ED EE 23     SBC  $23EE
0D6E: 1F 1E B7     SLO  $B71E,X
0D71: 19 00 1D     ORA  $1D00,Y
0D74: C9 FA        CMP  #$FA
0D76: FB 00 89     ISB  $8900,Y
0D79: 0D A1 0D     ORA  $0DA1
0D7C: AC 0D BD     LDY  $BD0D
0D7F: 0D CE 0D     ORA  $0DCE
0D82: F0 0D        BEQ  $0D91
0D84: 06 0E        ASL  $0E
0D86: 19 0E 22     ORA  $220E,Y
0D89: 0E 2C 0E     ASL  $0E2C
0D8C: 35 0E        AND  $0E,X
0D8E: 3D 0E 48     AND  $480E,X
0D91: 0E 53 0E     ASL  $0E53
0D94: 64 0E        NOP  $0E
0D96: 82 0E        NOP  #$0E
0D98: 8F 0E AA     SAX  $AA0E
0D9B: 0E CA 0E     ASL  $0ECA
0D9E: E7 0E        ISB  $0E
0DA0: FB 0E 0F     ISB  $0F0E,Y
0DA3: 0F 23 0F     SLO  $0F23
0DA6: 32           JAM  
0DA7: 0F 4E 0F     SLO  $0F4E
0DAA: 5B 0F 66     SRE  $660F,Y
0DAD: 0F 84 0F     SLO  $0F84
0DB0: D2           JAM  
0DB1: 0F 1E 10     SLO  $101E
0DB4: 30 10        BMI  $0DC6
0DB6: 45 10        EOR  $10
0DB8: 57 10        SRE  $10,X
0DBA: 6D 10 7A     ADC  $7A10
0DBD: 10 8F        BPL  $0D4E
0DBF: 10 A7        BPL  $0D68
0DC1: 10 BE        BPL  $0D81
0DC3: 10 D9        BPL  $0D9E
0DC5: 10 00        BPL  $0DC7
0DC7: 28           PLP  
0DC8: 50 78        BVC  $0E42
0DCA: A0 C8        LDY  #$C8
0DCC: F0 18        BEQ  $0DE6
0DCE: 40           RTI  
0DCF: 68           PLA  
0DD0: 90 B8        BCC  $0D8A
0DD2: E0 08        CPX  #$08
0DD4: 30 58        BMI  $0E2E
0DD6: 80 A8        NOP  #$A8
0DD8: D0 F8        BNE  $0DD2
0DDA: 20 48 70     JSR  $7048
0DDD: 98           TYA  
0DDE: B7 07        LAX  $07,Y
0DE0: 00           BRK  
0DE1: B7 06        LAX  $06,Y
0DE3: 01 B7        ORA  ($B7,X)
0DE5: 07 02        SLO  $02
0DE7: B7 04        LAX  $04,Y
0DE9: 03 07        SLO  ($07,X)
0DEB: 09 07        ORA  #$07
0DED: 40           RTI  
0DEE: 41 42        EOR  ($42,X)
0DF0: 43 44        SRE  ($44,X)
0DF2: 45 46        EOR  $46
0DF4: 47 48        SRE  $48
0DF6: 49 4A        EOR  #$4A
0DF8: 4B 4C        ALR  #$4C
0DFA: 4D 4E 4F     EOR  $4F4E
0DFD: 50 51        BVC  $0E50
0DFF: 52           JAM  
0E00: 53 FF        SRE  ($FF),Y
0E02: 07 0C        SLO  $0C
0E04: 0D 54 55     ORA  $5554
0E07: 56 57        LSR  $57,X
0E09: 58           CLI  
0E0A: 59 5A FF     EOR  $FF5A,Y
0E0D: 01 02        ORA  ($02,X)
0E0F: 0A           ASL  A
0E10: 5B 5C 5D     SRE  $5D5C,Y
0E13: 5E 5F 60     LSR  $605F,X
0E16: 61 62        ADC  ($62,X)
0E18: 63 64        RRA  ($64,X)
0E1A: 65 66        ADC  $66
0E1C: 67 FF        RRA  $FF
0E1E: 01 03        ORA  ($03,X)
0E20: 0A           ASL  A
0E21: 68           PLA  
0E22: 69 6A        ADC  #$6A
0E24: 6B 6C        ARR  #$6C
0E26: 6D 6E 6F     ADC  $6F6E
0E29: 70 71        BVS  $0E9C
0E2B: 72           JAM  
0E2C: 73 74        RRA  ($74),Y
0E2E: FF 01 15     ISB  $1501,X
0E31: 02           JAM  
0E32: 3C 3D 20     NOP  $203D,X
0E35: 0A           ASL  A
0E36: 05 04        ORA  $04
0E38: 09 20        ORA  #$20
0E3A: 32           JAM  
0E3B: 30 30        BMI  $0E6D
0E3D: 31 B7        AND  ($B7),Y
0E3F: 05 20        ORA  $20
0E41: 14 12        NOP  $12,X
0E43: 01 03        ORA  ($03,X)
0E45: 19 20 0C     ORA  $0C20,Y
0E48: 01 07        ORA  ($07,X)
0E4A: 12           JAM  
0E4B: 0F 0E 05     SLO  $050E
0E4E: FF 01 16     ISB  $1601,X
0E51: 0E 26 20     ASL  $2026
0E54: 12           JAM  
0E55: 09 03        ORA  #$03
0E57: 08           PHP  
0E58: 01 12        ORA  ($12,X)
0E5A: 04 20        NOP  $20
0E5C: 05 20        ORA  $20
0E5E: 13 01        SLO  ($01),Y
0E60: 0E 13 0F     ASL  $0F13
0E63: 0D FF 00     ORA  $00FF
0E66: 05 09        ORA  $09
0E68: 05 0E        ORA  $0E
0E6A: 05 0D        ORA  $0D
0E6C: 19 20 0F     ORA  $0F20,Y
0E6F: 02           JAM  
0E70: 13 14        SLO  ($14),Y
0E72: 01 03        ORA  ($03,X)
0E74: 0C 05 13     NOP  $1305
0E77: FF 01 07     ISB  $0701,X
0E7A: 03 12        SLO  ($12,X)
0E7C: 01 04        ORA  ($04,X)
0E7E: 01 12        ORA  ($12,X)
0E80: FF 01 07     ISB  $0701,X
0E83: 1A           NOP  
0E84: 02           JAM  
0E85: 15 0E        ORA  $0E,X
0E87: 0B 05        ANC  #$05
0E89: 12           JAM  
0E8A: FF 01 09     ISB  $0901,X
0E8D: 03 13        SLO  ($13,X)
0E8F: 03 0F        SLO  ($0F,X)
0E91: 15 14        ORA  $14,X
0E93: FF 01 09     ISB  $0901,X
0E96: 1A           NOP  
0E97: 14 01        NOP  $01,X
0E99: 0E 0B FF     ASL  $FF0B
0E9C: 01 0B        ORA  ($0B,X)
0E9E: 01 0D        ORA  ($0D,X)
0EA0: 09 13        ORA  #$13
0EA2: 13 09        SLO  ($09),Y
0EA4: 0C 05 FF     NOP  $FF05
0EA7: 01 0B        ORA  ($0B,X)
0EA9: 1A           NOP  
0EAA: 06 09        ASL  $09
0EAC: 07 08        SLO  $08
0EAE: 14 05        NOP  $05,X
0EB0: 12           JAM  
0EB1: FF 00 0D     ISB  $0D00,X
0EB4: 0A           ASL  A
0EB5: 05 0E        ORA  $0E
0EB7: 05 12        ORA  $12
0EB9: 07 19        SLO  $19
0EBB: 20 06 09     JSR  $0906
0EBE: 05 0C        ORA  $0C
0EC0: 04 13        NOP  $13
0EC2: FF 01 0F     ISB  $0F01,X
0EC5: 04 10        NOP  $10
0EC7: 0F 13 09     SLO  $0913
0ECA: 14 09        NOP  $09,X
0ECC: 16 05        ASL  $05,X
0ECE: B7 0A        LAX  $0A,Y
0ED0: 20 0E 05     JSR  $050E
0ED3: 07 01        SLO  $01
0ED5: 14 09        NOP  $09,X
0ED7: 16 05        ASL  $05,X
0ED9: FF 00 11     ISB  $1100,X
0EDC: 0C 16 0F     NOP  $0F16
0EDF: 0C 03 01     NOP  $0103
0EE2: 0E 0F 05     ASL  $050F
0EE5: 13 FF        SLO  ($FF),Y
0EE7: 01 13        ORA  ($13,X)
0EE9: 05 04        ORA  $04
0EEB: 0F 12 0D     SLO  $0D12
0EEE: 01 0E        ORA  ($0E,X)
0EF0: 14 B7        NOP  $B7,X
0EF2: 0A           ASL  A
0EF3: 20 01 03     JSR  $0301
0EF6: 14 09        NOP  $09,X
0EF8: 16 05        ASL  $05,X
0EFA: FF 06 15     ISB  $1506,X
0EFD: 03 10        SLO  ($10,X)
0EFF: 12           JAM  
0F00: 05 13        ORA  $13
0F02: 13 20        SLO  ($20),Y
0F04: 14 08        NOP  $08,X
0F06: 05 20        ORA  $20
0F08: 06 35        ASL  $35
0F0A: 20 0B 05     JSR  $050B
0F0D: 19 20 06     ORA  $0620,Y
0F10: 0F 12 20     SLO  $2012
0F13: 0C 05 16     NOP  $1605
0F16: 05 0C        ORA  $0C
0F18: 3A           NOP  
0F19: 31 FF        AND  ($FF),Y
0F1B: 06 17        ASL  $17
0F1D: 05 10        ORA  $10
0F1F: 12           JAM  
0F20: 05 13        ORA  $13
0F22: 13 20        SLO  ($20),Y
0F24: 14 08        NOP  $08,X
0F26: 05 20        ORA  $20
0F28: 06 31        ASL  $31
0F2A: 20 0B 05     JSR  $050B
0F2D: 19 20 14     ORA  $1420,Y
0F30: 0F 20 02     SLO  $0220
0F33: 05 07        ORA  $07
0F35: 09 0E        ORA  #$0E
0F37: FF 00 07     ISB  $0700,X
0F3A: 09 31        ORA  #$31
0F3C: 30 30        BMI  $0F6E
0F3E: B7 0A        LAX  $0A,Y
0F40: 20 32 30     JSR  $3032
0F43: 30 FF        BMI  $0F44
0F45: 00           BRK  
0F46: 09 09        ORA  #$09
0F48: 33 30        RLA  ($30),Y
0F4A: 30 B7        BMI  $0F03
0F4C: 0A           ASL  A
0F4D: 20 34 30     JSR  $3034
0F50: 30 FF        BMI  $0F51
0F52: 00           BRK  
0F53: 0B 09        ANC  #$09
0F55: 35 30        AND  $30,X
0F57: 30 B7        BMI  $0F10
0F59: 0A           ASL  A
0F5A: 20 35 30     JSR  $3035
0F5D: 30 FF        BMI  $0F5E
0F5F: 07 05        SLO  $05
0F61: 0B 08        ANC  #$08
0F63: 09 07        ORA  #$07
0F65: 08           PHP  
0F66: 20 13 03     JSR  $0313
0F69: 0F 12 05     SLO  $0512
0F6C: 13 FF        SLO  ($FF),Y
0F6E: 0E 07 05     ASL  $0507
0F71: 12           JAM  
0F72: 01 0E        ORA  ($0E,X)
0F74: 0B 20        ANC  #$20
0F76: 20 09 0E     JSR  $0E09
0F79: 09 14        ORA  #$14
0F7B: 13 20        SLO  ($20),Y
0F7D: 20 0C 16     JSR  $160C
0F80: 0C 20 20     NOP  $2020
0F83: 12           JAM  
0F84: 01 14        ORA  ($14,X)
0F86: 09 0E        ORA  #$0E
0F88: 07 FF        SLO  $FF
0F8A: 07 13        SLO  $13
0F8C: 0C 0C 01     NOP  $010C
0F8F: 13 14        SLO  ($14),Y
0F91: 20 07 01     JSR  $0107
0F94: 0D 05 FF     ORA  $FF05
0F97: 0E 15 0B     ASL  $0B15
0F9A: 12           JAM  
0F9B: 01 14        ORA  ($14,X)
0F9D: 09 0E        ORA  #$0E
0F9F: 07 3A        SLO  $3A
0FA1: FF 01 15     ISB  $1501,X
0FA4: 04 06        NOP  $06
0FA6: 0C 19 20     NOP  $2019
0FA9: 19 0F 15     ORA  $150F,Y
0FAC: 12           JAM  
0FAD: 20 17 01     JSR  $0117
0FB0: 19 20 14     ORA  $1420,Y
0FB3: 08           PHP  
0FB4: 12           JAM  
0FB5: 0F 15 07     SLO  $0715
0FB8: 08           PHP  
0FB9: 20 05 0E     JSR  $0E05
0FBC: 05 0D        ORA  $0D
0FBE: 19 FF 01     ORA  $01FF,Y
0FC1: 16 01        ASL  $01,X
0FC3: 0C 09 0E     NOP  $0E09
0FC6: 05 13        ORA  $13
0FC8: 20 01 0E     JSR  $0E01
0FCB: 04 20        NOP  $20
0FCD: 04 05        NOP  $05
0FCF: 13 14        SLO  ($14),Y
0FD1: 12           JAM  
0FD2: 0F 19 20     SLO  $2019
0FD5: 14 08        NOP  $08,X
0FD7: 05 20        ORA  $20
0FD9: 04 01        NOP  $01
0FDB: 12           JAM  
0FDC: 0B 20        ANC  #$20
0FDE: 14 0F        NOP  $0F,X
0FE0: 17 05        SLO  $05,X
0FE2: 12           JAM  
0FE3: B7 06        LAX  $06,Y
0FE5: 20 15 13     JSR  $1315
0FE8: 05 20        ORA  $20
0FEA: 14 08        NOP  $08,X
0FEC: 05 20        ORA  $20
0FEE: 19 05 0C     ORA  $0C05,Y
0FF1: 0C 0F 17     NOP  $170F
0FF4: 20 05 0E     JSR  $0E05
0FF7: 05 12        ORA  $12
0FF9: 07 19        SLO  $19
0FFB: 20 06 09     JSR  $0906
0FFE: 05 0C        ORA  $0C
1000: 04 13        NOP  $13
1002: 20 01 13     JSR  $1301
1005: 20 06 15     JSR  $1506
1008: 05 0C        ORA  $0C
100A: FF 00 14     ISB  $1400,X
100D: 27 05        RLA  $05
100F: 0E 05 12     ASL  $1205
1012: 07 19        SLO  $19
1014: 3A           NOP  
1015: B7 06        LAX  $06,Y
1017: 20 13 03     JSR  $0313
101A: 0F 12 05     SLO  $0512
101D: 3A           NOP  
101E: B7 07        LAX  $07,Y
1020: 20 04 09     JSR  $0904
1023: 13 14        SLO  ($14),Y
1025: 3A           NOP  
1026: B7 0D        LAX  $0D,Y
1028: 20 0C 05     JSR  $050C
102B: 16 05        ASL  $05,X
102D: 0C 3A 20     NOP  $203A
1030: 20 20 03     JSR  $0320
1033: 0C 0F 03     NOP  $030F
1036: 0B 3A        ANC  #$3A
1038: 20 20 3A     JSR  $3A20
103B: B7 04        LAX  $04,Y
103D: 20 0C 09     JSR  $090C
1040: 16 05        ASL  $05,X
1042: 13 3A        SLO  ($3A),Y
1044: FF 0E 08     ISB  $080E,X
1047: 07 04        SLO  $04
1049: 09 13        ORA  #$13
104B: 14 01        NOP  $01,X
104D: 0E 03 05     ASL  $0503
1050: B7 06        LAX  $06,Y
1052: 2E FF 0E     ROL  $0EFF
1055: 0A           ASL  A
1056: 07 03        SLO  $03
1058: 0C 0F 03     NOP  $030F
105B: 0B B7        ANC  #$B7
105D: 09 2E        ORA  #$2E
105F: 20 20 3A     JSR  $3A20
1062: FF 0E 0C     ISB  $0C0E,X
1065: 07 13        SLO  $13
1067: 03 0F        SLO  ($0F,X)
1069: 12           JAM  
106A: 05 B7        ORA  $B7
106C: 09 2E        ORA  #$2E
106E: FF 0E 0E     ISB  $0E0E,X
1071: 07 0C        SLO  $0C
1073: 09 16        ORA  #$16
1075: 05 13        ORA  $13
1077: B7 0D        LAX  $0D,Y
1079: 2E FF 07     ROL  $07FF
107C: 13 0C        SLO  ($0C),Y
107E: 07 01        SLO  $01
1080: 0D 05 20     ORA  $2005
1083: 0F 16 05     SLO  $0516
1086: 12           JAM  
1087: FF 0E 09     ISB  $090E,X
108A: 06 13        ASL  $13
108C: 03 0F        SLO  ($0F,X)
108E: 12           JAM  
108F: 05 B7        ORA  $B7
1091: 0C 2E FF     NOP  $FF2E
1094: 0E 0B 06     ASL  $060B
1097: 03 0C        SLO  ($0C,X)
1099: 0F 03 0B     SLO  $0B03
109C: B7 0C        LAX  $0C,Y
109E: 2E 20 20     ROL  $2020
10A1: 3A           NOP  
10A2: FF 0E 0D     ISB  $0D0E,X
10A5: 06 03        ASL  $03
10A7: 15 0D        ORA  $0D,X
10A9: 15 0C        ORA  $0C,X
10AB: 01 14        ORA  ($14,X)
10AD: 09 16        ORA  #$16
10AF: 05 20        ORA  $20
10B1: 12           JAM  
10B2: 01 14        ORA  ($14,X)
10B4: 09 0E        ORA  #$0E
10B6: 07 2E        SLO  $2E
10B8: 2E FF 07     ROL  $07FF
10BB: 12           JAM  
10BC: 05 0E        ORA  $0E
10BE: 0F 17 20     SLO  $2017
10C1: 01 04        ORA  ($04,X)
10C3: 16 01        ASL  $01,X
10C5: 0E 03 09     ASL  $0903
10C8: 0E 07 20     ASL  $2007
10CB: 14 0F        NOP  $0F,X
10CD: 20 0C 05     JSR  $050C
10D0: 16 05        ASL  $05,X
10D2: 0C 3A FF     NOP  $FF3A
10D5: 07 05        SLO  $05
10D7: 02           JAM  
10D8: 05 0E        ORA  $0E
10DA: 14 05        NOP  $05,X
10DC: 12           JAM  
10DD: 20 09 0E     JSR  $0E09
10E0: 09 14        ORA  #$14
10E2: 09 01        ORA  #$01
10E4: 0C 13 20     NOP  $2013
10E7: 15 13        ORA  $13,X
10E9: 09 0E        ORA  #$0E
10EB: 07 20        SLO  $20
10ED: 0A           ASL  A
10EE: 0F 19 13     SLO  $1319
10F1: 14 09        NOP  $09,X
10F3: 03 0B        SLO  ($0B,X)
10F5: FF B7 06     ISB  $06B7,X
10F8: 00           BRK  
10F9: 05 05        ORA  $05
10FB: 06 11        ASL  $11
10FD: 0A           ASL  A
10FE: 11 00        ORA  ($00),Y
1100: 06 00        ASL  $00
1102: 05 00        ORA  $00
1104: 0C 00 01     NOP  $0100
1107: 02           JAM  
1108: 07 0E        SLO  $0E
110A: 0C 01 0D     NOP  $0D01
110D: 02           JAM  
110E: 08           PHP  
110F: 04 0C        NOP  $0C
1111: 02           JAM  
1112: B7 04        LAX  $04,Y
1114: 01 B7        ORA  ($B7,X)
1116: 04 00        NOP  $00
1118: B7 04        LAX  $04,Y
111A: 02           JAM  
111B: 00           BRK  
111C: 01 FF        ORA  ($FF,X)
111E: 00           BRK  
111F: 00           BRK  
1120: 01 FF        ORA  ($FF,X)
1122: 00           BRK  
1123: 00           BRK  
1124: 01 FF        ORA  ($FF,X)
1126: 00           BRK  
1127: 01 01        ORA  ($01,X)
1129: 01 B7        ORA  ($B7,X)
112B: 07 00        SLO  $00
112D: 07 02        SLO  $02
112F: 01 00        ORA  ($00,X)
1131: FF 00 10     ISB  $1000,X
1134: 00           BRK  
1135: 00           BRK  
1136: 00           BRK  
1137: 10 10        BPL  $1149
1139: 00           BRK  
113A: B7 07        LAX  $07,Y
113C: 60           RTS  
113D: 5C C0 F6     NOP  $F6C0,X
1140: F6 5C        DEC  $5C,X
1142: 5C F6 03     NOP  $03F6,X
1145: 90 8F        BCC  $10D6
1147: 91 59        STA  ($59),Y
1149: 8E 59 8E     STX  $8E59
114C: 03 90        SLO  ($90,X)
114E: 03 90        SLO  ($90,X)
1150: 59 8E 57     EOR  $578E,Y
1153: 8F 74 8F     SAX  $8F74
1156: 6E 8F 6E     ROR  $6E8F
1159: 8F B7 01     SAX  $01B7
115C: B7 8F        LAX  $8F,Y
115E: CC 8F 6E     CPY  $6E8F
1161: 8F B7 08     SAX  $08B7
1164: 00           BRK  
1165: 05 B7        ORA  $B7
1167: 1E 00 FF     ASL  $FF00,X
116A: FE FD B7     INC  $B7FD,X
116D: 0C 00 C8     NOP  $C800
1170: 11 CE        ORA  ($CE),Y
1172: 11 D4        ORA  ($D4),Y
1174: 11 8E        ORA  ($8E),Y
1176: 12           JAM  
1177: DA           NOP  
1178: 11 EE        ORA  ($EE),Y
117A: 11 02        ORA  ($02),Y
117C: 12           JAM  
117D: 16 12        ASL  $12,X
117F: 66 5A        ROR  $5A
1181: 8E 5A B6     STX  $B65A
1184: 5A           NOP  
1185: DE 5A 66     DEC  $665A,X
1188: DA           NOP  
1189: 8E DA B6     STX  $B6DA
118C: DA           NOP  
118D: DE DA 34     DEC  $34DA,X
1190: 12           JAM  
1191: 52           JAM  
1192: 12           JAM  
1193: 70 12        BVS  $11A7
1195: 3E 12 5C     ROL  $5C12,X
1198: 12           JAM  
1199: 7A           NOP  
119A: 12           JAM  
119B: 48           PHA  
119C: 12           JAM  
119D: 66 12        ROR  $12
119F: 84 12        STY  $12
11A1: 2A           ROL  A
11A2: 12           JAM  
11A3: 2A           ROL  A
11A4: 12           JAM  
11A5: 84 13        STY  $13
11A7: 66 13        ROR  $13
11A9: 48           PHA  
11AA: 13 2A        SLO  ($2A),Y
11AC: 13 0C        SLO  ($0C),Y
11AE: 13 EE        SLO  ($EE),Y
11B0: 12           JAM  
11B1: D0 12        BNE  $11C5
11B3: B2           JAM  
11B4: 12           JAM  
11B5: 2A           ROL  A
11B6: 12           JAM  
11B7: 98           TYA  
11B8: 13 8E        SLO  ($8E),Y
11BA: 13 70        SLO  ($70),Y
11BC: 13 52        SLO  ($52),Y
11BE: 13 34        SLO  ($34),Y
11C0: 13 16        SLO  ($16),Y
11C2: 13 F8        SLO  ($F8),Y
11C4: 12           JAM  
11C5: DA           NOP  
11C6: 12           JAM  
11C7: BC 12 2A     LDY  $2A12,X
11CA: 12           JAM  
11CB: 2A           ROL  A
11CC: 12           JAM  
11CD: 98           TYA  
11CE: 13 7A        SLO  ($7A),Y
11D0: 13 5C        SLO  ($5C),Y
11D2: 13 3E        SLO  ($3E),Y
11D4: 13 20        SLO  ($20),Y
11D6: 13 02        SLO  ($02),Y
11D8: 13 E4        SLO  ($E4),Y
11DA: 12           JAM  
11DB: C6 12        DEC  $12
11DD: 2A           ROL  A
11DE: 12           JAM  
11DF: C0 13        CPY  #$13
11E1: B6 13        LDX  $13,Y
11E3: AC 13 A2     LDY  $A213
11E6: 13 B6        SLO  ($B6),Y
11E8: 13 AC        SLO  ($AC),Y
11EA: 13 A2        SLO  ($A2),Y
11EC: 13 AC        SLO  ($AC),Y
11EE: 13 A2        SLO  ($A2),Y
11F0: 13 B7        SLO  ($B7),Y
11F2: 0A           ASL  A
11F3: 00           BRK  
11F4: 40           RTI  
11F5: 41 42        EOR  ($42,X)
11F7: 43 44        SRE  ($44,X)
11F9: 45 46        EOR  $46
11FB: 47 48        SRE  $48
11FD: 49 4A        EOR  #$4A
11FF: 4B 4C        ALR  #$4C
1201: 4D 4E 4F     EOR  $4F4E
1204: 50 51        BVC  $1257
1206: 52           JAM  
1207: 53 54        SRE  ($54),Y
1209: 55 56        EOR  $56,X
120B: 57 58        SRE  $58,X
120D: 59 5A 5B     EOR  $5B5A,Y
1210: 5C 5D 20     NOP  $205D,X
1213: 21 22        AND  ($22,X)
1215: 23 24        RLA  ($24,X)
1217: 25 26        AND  $26
1219: 27 28        RLA  $28
121B: 29 2A        AND  #$2A
121D: 2B 2C        ANC  #$2C
121F: 2D 2E 2F     AND  $2F2E
1222: 30 31        BMI  $1255
1224: 32           JAM  
1225: 33 34        RLA  ($34),Y
1227: 35 36        AND  $36,X
1229: 37 38        RLA  $38,X
122B: 39 3A 3B     AND  $3B3A,Y
122E: 3C 3D 60     NOP  $603D,X
1231: 61 62        ADC  ($62,X)
1233: 63 64        RRA  ($64,X)
1235: 65 66        ADC  $66
1237: 67 68        RRA  $68
1239: 69 6A        ADC  #$6A
123B: 6B 6C        ARR  #$6C
123D: 6D 6E 6F     ADC  $6F6E
1240: 70 71        BVS  $12B3
1242: 72           JAM  
1243: 73 74        RRA  ($74),Y
1245: 75 76        ADC  $76,X
1247: 77 78        RRA  $78,X
1249: 79 7A 7B     ADC  $7B7A,Y
124C: 7C 7D 94     NOP  $947D,X
124F: 12           JAM  
1250: 9E 12 A8     SHX  $A812,Y
1253: 12           JAM  
1254: 0B 0C        ANC  #$0C
1256: 0D 0E 0F     ORA  $0F0E
1259: 10 11        BPL  $126C
125B: 12           JAM  
125C: 13 14        SLO  ($14),Y
125E: 01 02        ORA  ($02,X)
1260: 03 04        SLO  ($04,X)
1262: 05 06        ORA  $06
1264: 07 08        SLO  $08
1266: 09 0A        ORA  #$0A
1268: 15 16        ORA  $16,X
126A: 17 18        SLO  $18,X
126C: 19 1A 1B     ORA  $1B1A,Y
126F: 1C 1D 1E     NOP  $1E1D,X
1272: 00           BRK  
1273: 00           BRK  
1274: 00           BRK  
1275: 81 82        STA  ($82,X)
1277: 83 84        SAX  ($84,X)
1279: 00           BRK  
127A: 00           BRK  
127B: 00           BRK  
127C: 85 86        STA  $86
127E: 87 88        SAX  $88
1280: 89 8A        NOP  #$8A
1282: 8B 8C        ANE  #$8C
1284: 8D 8E 00     STA  $008E
1287: 00           BRK  
1288: 8F 90 91     SAX  $9190
128B: 92           JAM  
128C: 93 94        SHA  ($94),Y
128E: B7 05        LAX  $05,Y
1290: 00           BRK  
1291: A1 A2        LDA  ($A2,X)
1293: A3 A4        LAX  ($A4,X)
1295: 00           BRK  
1296: 00           BRK  
1297: 00           BRK  
1298: 85 86        STA  $86
129A: E2 99        NOP  #$99
129C: 9A           TXS  
129D: 9B 9C E6     SHS  $E69C,Y
12A0: 8D 8E 00     STA  $008E
12A3: 00           BRK  
12A4: 00           BRK  
12A5: 9D 9E 9F     STA  $9F9E,X
12A8: A0 B7        LDY  #$B7
12AA: 06 00        ASL  $00
12AC: A1 A2        LDA  ($A2,X)
12AE: A3 A4        LAX  ($A4,X)
12B0: 00           BRK  
12B1: 00           BRK  
12B2: 00           BRK  
12B3: 85 E5        STA  $E5
12B5: E1 A5        SBC  ($A5,X)
12B7: A6 A7        LDX  $A7
12B9: A8           TAY  
12BA: E0 E3        CPX  #$E3
12BC: 8E 00 00     STX  $0000
12BF: E0 A9        CPX  #$A9
12C1: AA           TAX  
12C2: AB AC        LAX  #$AC
12C4: E5 B7        SBC  $B7
12C6: 04 00        NOP  $00
12C8: E0 AD        CPX  #$AD
12CA: AE AF B0     LDX  $B0AF
12CD: E8           INX  
12CE: 00           BRK  
12CF: 00           BRK  
12D0: E9 EB        SBC  #$EB
12D2: E3 B1        ISB  ($B1,X)
12D4: B2           JAM  
12D5: B3 B4        LAX  ($B4),Y
12D7: E9 E0        SBC  #$E0
12D9: EF 00 00     ISB  $0000
12DC: E2 B5        NOP  #$B5
12DE: B6 B7        LDX  $B7,Y
12E0: 01 B7        ORA  ($B7,X)
12E2: B8           CLV  
12E3: EB B7        SBC  #$B7
12E5: 04 00        NOP  $00
12E7: B9 BA BB     LDA  $BBBA,Y
12EA: BC BD BE     LDY  $BEBD,X
12ED: 00           BRK  
12EE: 00           BRK  
12EF: E5 E1        SBC  $E1
12F1: C0 C1        CPY  #$C1
12F3: C2 C3        NOP  #$C3
12F5: C4 EC        CPY  $EC
12F7: E4 E8        CPX  $E8
12F9: 00           BRK  
12FA: 00           BRK  
12FB: C5 C6        CMP  $C6
12FD: C7 C8        DCP  $C8
12FF: C9 CA        CMP  #$CA
1301: B7 04        LAX  $04,Y
1303: 00           BRK  
1304: E2 CB        NOP  #$CB
1306: CC CD CE     CPY  $CECD
1309: E6 00        INC  $00
130B: 00           BRK  
130C: 00           BRK  
130D: E9 E4        SBC  #$E4
130F: CF D0 D1     DCP  $D1D0
1312: D2           JAM  
1313: EB ED        SBC  #$ED
1315: 00           BRK  
1316: 00           BRK  
1317: 00           BRK  
1318: E6 D3        INC  $D3
131A: D4 D5        NOP  $D5,X
131C: D6 EE        DEC  $EE,X
131E: B7 05        LAX  $05,Y
1320: 00           BRK  
1321: E2 D7        NOP  #$D7
1323: D8           CLD  
1324: E0 B7        CPX  #$B7
1326: 05 00        ORA  $00
1328: EF D9 DA     ISB  $DAD9
132B: DB DC EE     DCP  $EEDC,Y
132E: B7 05        LAX  $05,Y
1330: 00           BRK  
1331: E9 DD        SBC  #$DD
1333: DE E6 B7     DEC  $B7E6,X
1336: 07 00        SLO  $00
1338: E9 E0        SBC  #$E0
133A: B7 07        LAX  $07,Y
133C: 00           BRK  
133D: EB E2        SBC  #$E2
133F: E6 E4        INC  $E4
1341: B7 07        LAX  $07,Y
1343: 00           BRK  
1344: E7 E5        ISB  $E5
1346: B7 07        LAX  $07,Y
1348: 00           BRK  
1349: F0 F1        BEQ  $133C
134B: F2           JAM  
134C: F3 B7        ISB  ($B7),Y
134E: 06 00        ASL  $00
1350: F4 F5        NOP  $F5,X
1352: F6 F7        DEC  $F7,X
1354: B7 06        LAX  $06,Y
1356: 00           BRK  
1357: F8           SED  
1358: F9 FA FB     SBC  $FBFA,Y
135B: B7 06        LAX  $06,Y
135D: 00           BRK  
135E: FC FD FE     NOP  $FEFD,X
1361: FF 00 00     ISB  $0000,X
1364: 00           BRK  
1365: 2C 2F ED     BIT  $ED2F
1368: 2E AE 2E     ROL  $2EAE
136B: 6F 2E 30     RRA  $302E
136E: 2E F1 2D     ROL  $2DF1
1371: B2           JAM  
1372: 2D 73 2D     AND  $2D73
1375: 34 2D        NOP  $2D,X
1377: F5 2C        SBC  $2C,X
1379: B6 2C        LDX  $2C,Y
137B: 77 2C        RRA  $2C,X
137D: 38           SEC  
137E: 2C F9 2B     BIT  $2BF9
1381: BA           TSX  
1382: 2B 7B        ANC  #$7B
1384: 2B 3C        ANC  #$3C
1386: 2B FD        ANC  #$FD
1388: 2A           ROL  A
1389: BE 2A 7F     LDX  $7F2A,Y
138C: 2A           ROL  A
138D: 40           RTI  
138E: 2A           ROL  A
138F: 01 2A        ORA  ($2A,X)
1391: C2 29        NOP  #$29
1393: 83 29        SAX  ($29,X)
1395: 44 29        NOP  $29
1397: 33 28        RLA  ($28),Y
1399: 33 28        RLA  ($28),Y
139B: 5A           NOP  
139C: 28           PLP  
139D: 5A           NOP  
139E: 28           PLP  
139F: 81 28        STA  ($28,X)
13A1: A8           TAY  
13A2: 28           PLP  
13A3: CF 28 F6     DCP  $F628
13A6: 28           PLP  
13A7: 1D 29 1D     ORA  $1D29,X
13AA: 29 6E        AND  #$6E
13AC: 14 6E        NOP  $6E,X
13AE: 14 82        NOP  $82,X
13B0: 14 D2        NOP  $D2,X
13B2: 14 E6        NOP  $E6,X
13B4: 14 FA        NOP  $FA,X
13B6: 14 36        NOP  $36,X
13B8: 15 4A        ORA  $4A,X
13BA: 15 5E        ORA  $5E,X
13BC: 15 72        ORA  $72,X
13BE: 15 86        ORA  $86,X
13C0: 15 AE        ORA  $AE,X
13C2: 15 AE        ORA  $AE,X
13C4: 15 D6        ORA  $D6,X
13C6: 15 D6        ORA  $D6,X
13C8: 15 D6        ORA  $D6,X
13CA: 15 D6        ORA  $D6,X
13CC: 15 D6        ORA  $D6,X
13CE: 15 D6        ORA  $D6,X
13D0: 15 D6        ORA  $D6,X
13D2: 15 D6        ORA  $D6,X
13D4: 15 D6        ORA  $D6,X
13D6: 15 82        ORA  $82,X
13D8: 14 96        NOP  $96,X
13DA: 14 AA        NOP  $AA,X
13DC: 14 BE        NOP  $BE,X
13DE: 14 96        NOP  $96,X
13E0: 14 FA        NOP  $FA,X
13E2: 14 0E        NOP  $0E,X
13E4: 15 22        ORA  $22,X
13E6: 15 10        ORA  $10,X
13E8: 14 26        NOP  $26,X
13EA: 14 FD        NOP  $FD,X
13EC: 21 0C        AND  ($0C,X)
13EE: 22           JAM  
13EF: 1B 22 2A     SLO  $2A22,Y
13F2: 22           JAM  
13F3: 39 22 48     AND  $4822,Y
13F6: 22           JAM  
13F7: 57 22        SRE  $22,X
13F9: 66 22        ROR  $22
13FB: 75 22        ADC  $22,X
13FD: 84 22        STY  $22
13FF: 93 22        SHA  ($22),Y
1401: A2 22        LDX  #$22
1403: B1 22        LDA  ($22),Y
1405: C0 22        CPY  #$22
1407: CF 22 F4     DCP  $F422
140A: 15 F4        ORA  $F4,X
140C: 15 F4        ORA  $F4,X
140E: 15 1B        ORA  $1B,X
1410: 16 42        ASL  $42,X
1412: 16 69        ASL  $69,X
1414: 16 90        ASL  $90,X
1416: 16 B7        ASL  $B7,X
1418: 01 B7        ORA  ($B7,X)
141A: 16 DE        ASL  $DE,X
141C: 16 DE        ASL  $DE,X
141E: 16 11        ASL  $11,X
1420: 1A           NOP  
1421: 11 1A        ORA  ($1A),Y
1423: 11 1A        ORA  ($1A),Y
1425: 38           SEC  
1426: 1A           NOP  
1427: 05 17        ORA  $17
1429: 2C 17 53     BIT  $5317
142C: 17 7A        SLO  $7A,X
142E: 17 A1        SLO  $A1,X
1430: 17 A1        SLO  $A1,X
1432: 17 11        SLO  $11,X
1434: 1A           NOP  
1435: 11 1A        ORA  ($1A),Y
1437: 11 1A        ORA  ($1A),Y
1439: 38           SEC  
143A: 1A           NOP  
143B: C8           INY  
143C: 17 EF        SLO  $EF,X
143E: 17 16        SLO  $16,X
1440: 18           CLC  
1441: 3D 18 64     AND  $6418,X
1444: 18           CLC  
1445: 64 18        NOP  $18
1447: 11 1A        ORA  ($1A),Y
1449: 11 1A        ORA  ($1A),Y
144B: 11 1A        ORA  ($1A),Y
144D: 38           SEC  
144E: 1A           NOP  
144F: 8B 18        ANE  #$18
1451: B2           JAM  
1452: 18           CLC  
1453: D9 18 00     CMP  $0018,Y
1456: 19 27 19     ORA  $1927,Y
1459: 27 19        RLA  $19
145B: 11 1A        ORA  ($1A),Y
145D: 11 1A        ORA  ($1A),Y
145F: 11 1A        ORA  ($1A),Y
1461: 38           SEC  
1462: 1A           NOP  
1463: 4E 19 75     LSR  $7519
1466: 19 9C 19     ORA  $199C,Y
1469: C3 19        DCP  ($19,X)
146B: EA           NOP  
146C: 19 EA 19     ORA  $19EA,Y
146F: 11 1A        ORA  ($1A),Y
1471: 11 1A        ORA  ($1A),Y
1473: 38           SEC  
1474: 1A           NOP  
1475: 38           SEC  
1476: 1A           NOP  
1477: 5F 1A 86     SRE  $861A,X
147A: 1A           NOP  
147B: AD 1A D4     LDA  $D41A
147E: 1A           NOP  
147F: FB 1A FB     ISB  $FB1A,Y
1482: 1A           NOP  
1483: 11 1A        ORA  ($1A),Y
1485: 11 1A        ORA  ($1A),Y
1487: 38           SEC  
1488: 1A           NOP  
1489: 38           SEC  
148A: 1A           NOP  
148B: 22           JAM  
148C: 1B 49 1B     SLO  $1B49,Y
148F: 70 1B        BVS  $14AC
1491: 97 1B        SAX  $1B,Y
1493: BE 1B BE     LDX  $BE1B,Y
1496: 1B 11 1A     SLO  $1A11,Y
1499: 11 1A        ORA  ($1A),Y
149B: 38           SEC  
149C: 1A           NOP  
149D: 38           SEC  
149E: 1A           NOP  
149F: E5 1B        SBC  $1B
14A1: 0C 1C 33     NOP  $331C
14A4: 1C 5A 1C     NOP  $1C5A,X
14A7: 81 1C        STA  ($1C,X)
14A9: 81 1C        STA  ($1C,X)
14AB: 11 1A        ORA  ($1A),Y
14AD: 11 1A        ORA  ($1A),Y
14AF: 38           SEC  
14B0: 1A           NOP  
14B1: 38           SEC  
14B2: 1A           NOP  
14B3: A8           TAY  
14B4: 1C CF 1C     NOP  $1CCF,X
14B7: F6 1C        DEC  $1C,X
14B9: 1D 1D 44     ORA  $441D,X
14BC: 1D 44 1D     ORA  $1D44,X
14BF: 11 1A        ORA  ($1A),Y
14C1: 11 1A        ORA  ($1A),Y
14C3: 38           SEC  
14C4: 1A           NOP  
14C5: 38           SEC  
14C6: 1A           NOP  
14C7: 6B 1D        ARR  #$1D
14C9: 92           JAM  
14CA: 1D B9 1D     ORA  $1DB9,X
14CD: E0 1D        CPX  #$1D
14CF: 07 1E        SLO  $1E
14D1: 07 1E        SLO  $1E
14D3: 11 1A        ORA  ($1A),Y
14D5: 11 1A        ORA  ($1A),Y
14D7: 38           SEC  
14D8: 1A           NOP  
14D9: 38           SEC  
14DA: 1A           NOP  
14DB: 2E 1E 55     ROL  $551E
14DE: 1E 7C 1E     ASL  $1E7C,X
14E1: A3 1E        LAX  ($1E,X)
14E3: CA           DEX  
14E4: 1E CA 1E     ASL  $1ECA,X
14E7: 11 1A        ORA  ($1A),Y
14E9: 11 1A        ORA  ($1A),Y
14EB: 11 1A        ORA  ($1A),Y
14ED: 38           SEC  
14EE: 1A           NOP  
14EF: F1 1E        SBC  ($1E),Y
14F1: 18           CLC  
14F2: 1F 3F 1F     SLO  $1F3F,X
14F5: 66 1F        ROR  $1F
14F7: 8D 1F 8D     STA  $8D1F
14FA: 1F 11 1A     SLO  $1A11,X
14FD: 11 1A        ORA  ($1A),Y
14FF: 38           SEC  
1500: 1A           NOP  
1501: 38           SEC  
1502: 1A           NOP  
1503: B4 1F        LDY  $1F,X
1505: DB 1F 02     DCP  $021F,Y
1508: 20 29 20     JSR  $2029
150B: 50 20        BVC  $152D
150D: 50 20        BVC  $152F
150F: 11 1A        ORA  ($1A),Y
1511: 11 1A        ORA  ($1A),Y
1513: 38           SEC  
1514: 1A           NOP  
1515: 38           SEC  
1516: 1A           NOP  
1517: 77 20        RRA  $20,X
1519: 9E 20 C5     SHX  $C520,Y
151C: 20 EC 20     JSR  $20EC
151F: 13 21        SLO  ($21),Y
1521: 13 21        SLO  ($21),Y
1523: 11 1A        ORA  ($1A),Y
1525: 11 1A        ORA  ($1A),Y
1527: 38           SEC  
1528: 1A           NOP  
1529: 38           SEC  
152A: 1A           NOP  
152B: 3A           NOP  
152C: 21 61        AND  ($61,X)
152E: 21 88        AND  ($88,X)
1530: 21 AF        AND  ($AF,X)
1532: 21 D6        AND  ($D6,X)
1534: 21 D6        AND  ($D6,X)
1536: 21 22        AND  ($22,X)
1538: 27 22        RLA  $22
153A: 27 49        RLA  $49
153C: 27 49        RLA  $49
153E: 27 70        RLA  $70
1540: 27 97        RLA  $97
1542: 27 BE        RLA  $BE
1544: 27 E5        RLA  $E5
1546: 27 0C        RLA  $0C
1548: 28           PLP  
1549: 0C 28 EA     NOP  $EA28
154C: 25 11        AND  $11
154E: 26 38        ROL  $38
1550: 26 5F        ROL  $5F
1552: 26 86        ROL  $86
1554: 26 AD        ROL  $AD
1556: 26 D4        ROL  $D4
1558: 26 FB        ROL  $FB
155A: 26 11        ROL  $11
155C: 26 38        ROL  $38
155E: 26 5F        ROL  $5F
1560: 26 86        ROL  $86
1562: 26 AD        ROL  $AD
1564: 26 D4        ROL  $D4
1566: 26 FB        ROL  $FB
1568: 26 C3        ROL  $C3
156A: 25 9C        AND  $9C
156C: 25 75        AND  $75
156E: 25 4E        AND  $4E
1570: 25 27        AND  $27
1572: 25 00        AND  $00
1574: 25 D9        AND  $D9
1576: 24 B2        BIT  $B2
1578: 24 8B        BIT  $8B
157A: 24 64        BIT  $64
157C: 24 3D        BIT  $3D
157E: 24 16        BIT  $16
1580: 24 EF        BIT  $EF
1582: 23 C8        RLA  ($C8,X)
1584: 23 A1        RLA  ($A1,X)
1586: 23 7A        RLA  ($7A,X)
1588: 23 53        RLA  ($53,X)
158A: 23 2C        RLA  ($2C,X)
158C: 23 05        RLA  ($05,X)
158E: 23 DE        RLA  ($DE,X)
1590: 22           JAM  
1591: B7 10        LAX  $10,Y
1593: 00           BRK  
1594: 28           PLP  
1595: 00           BRK  
1596: 00           BRK  
1597: 28           PLP  
1598: 00           BRK  
1599: 00           BRK  
159A: 14 B7        NOP  $B7,X
159C: 1D 00 28     ORA  $2800,X
159F: 00           BRK  
15A0: 00           BRK  
15A1: AA           TAX  
15A2: 00           BRK  
15A3: 00           BRK  
15A4: 28           PLP  
15A5: 00           BRK  
15A6: 00           BRK  
15A7: 55 00        EOR  $00,X
15A9: 00           BRK  
15AA: 14 B7        NOP  $B7,X
15AC: 1A           NOP  
15AD: 00           BRK  
15AE: AA           TAX  
15AF: 00           BRK  
15B0: 02           JAM  
15B1: AA           TAX  
15B2: 80 00        NOP  #$00
15B4: AA           TAX  
15B5: 00           BRK  
15B6: 01 55        ORA  ($55,X)
15B8: 40           RTI  
15B9: 00           BRK  
15BA: 55 B7        EOR  $B7,X
15BC: 17 00        SLO  $00,X
15BE: AA           TAX  
15BF: 00           BRK  
15C0: 0A           ASL  A
15C1: AA           TAX  
15C2: A0 0A        LDY  #$0A
15C4: AA           TAX  
15C5: A0 00        LDY  #$00
15C7: AA           TAX  
15C8: 00           BRK  
15C9: 05 55        ORA  $55
15CB: 50 05        BVC  $15D2
15CD: 55 50        EOR  $50,X
15CF: 00           BRK  
15D0: 55 B7        EOR  $B7,X
15D2: 11 00        ORA  ($00),Y
15D4: AA           TAX  
15D5: 00           BRK  
15D6: 0A           ASL  A
15D7: AA           TAX  
15D8: A0 2A        LDY  #$2A
15DA: AA           TAX  
15DB: A8           TAY  
15DC: 0A           ASL  A
15DD: AA           TAX  
15DE: A0 00        LDY  #$00
15E0: AA           TAX  
15E1: 00           BRK  
15E2: 05 55        ORA  $55
15E4: 50 15        BVC  $15FB
15E6: 55 54        EOR  $54,X
15E8: 05 55        ORA  $55
15EA: 50 00        BVC  $15EC
15EC: 55 B7        EOR  $B7,X
15EE: 0B 00        ANC  #$00
15F0: AA           TAX  
15F1: 00           BRK  
15F2: 2A           ROL  A
15F3: AA           TAX  
15F4: A8           TAY  
15F5: B7 06        LAX  $06,Y
15F7: AA           TAX  
15F8: 2A           ROL  A
15F9: AA           TAX  
15FA: A8           TAY  
15FB: 02           JAM  
15FC: AA           TAX  
15FD: 80 15        NOP  #$15
15FF: 55 54        EOR  $54,X
1601: B7 06        LAX  $06,Y
1603: 55 15        EOR  $15,X
1605: 55 54        EOR  $54,X
1607: 01 55        ORA  ($55,X)
1609: 40           RTI  
160A: 00           BRK  
160B: 00           BRK  
160C: 00           BRK  
160D: 02           JAM  
160E: AA           TAX  
160F: 80 2A        NOP  #$2A
1611: AA           TAX  
1612: A8           TAY  
1613: B7 09        LAX  $09,Y
1615: AA           TAX  
1616: 2A           ROL  A
1617: AA           TAX  
1618: A8           TAY  
1619: 02           JAM  
161A: AA           TAX  
161B: 80 15        NOP  #$15
161D: 55 54        EOR  $54,X
161F: B7 09        LAX  $09,Y
1621: 55 15        EOR  $15,X
1623: 55 54        EOR  $54,X
1625: 01 55        ORA  ($55,X)
1627: 40           RTI  
1628: B7 0D        LAX  $0D,Y
162A: 00           BRK  
162B: 55 00        EOR  $00,X
162D: 00           BRK  
162E: 69 00        ADC  #$00
1630: 00           BRK  
1631: 69 00        ADC  #$00
1633: 00           BRK  
1634: 14 00        NOP  $00,X
1636: 00           BRK  
1637: 55 B7        EOR  $B7,X
1639: 16 00        ASL  $00,X
163B: 01 41        ORA  ($41,X)
163D: 40           RTI  
163E: 01 96        ORA  ($96,X)
1640: 40           RTI  
1641: 01 69        ORA  ($69,X)
1643: 40           RTI  
1644: 01 AA        ORA  ($AA,X)
1646: 40           RTI  
1647: 00           BRK  
1648: 55 00        EOR  $00,X
164A: 00           BRK  
164B: 14 00        NOP  $00,X
164D: 01 55        ORA  ($55,X)
164F: 40           RTI  
1650: B7 0F        LAX  $0F,Y
1652: 00           BRK  
1653: 05 41        ORA  $41
1655: 50 06        BVC  $165D
1657: 96 90        STX  $90,Y
1659: 05 AA        ORA  $AA
165B: 50 06        BVC  $1663
165D: 69 90        ADC  #$90
165F: 05 AA        ORA  $AA
1661: 50 00        BVC  $1663
1663: 55 00        EOR  $00,X
1665: 00           BRK  
1666: 14 00        NOP  $00,X
1668: 05 69        ORA  $69
166A: 50 05        BVC  $1671
166C: 55 50        EOR  $50,X
166E: B7 09        LAX  $09,Y
1670: 00           BRK  
1671: 15 00        ORA  $00,X
1673: 54 1A        NOP  $1A,X
1675: 41 A4        EOR  ($A4,X)
1677: 15 96        ORA  $96,X
1679: 54 1A        NOP  $1A,X
167B: 69 A4        ADC  #$A4
167D: 15 AA        ORA  $AA,X
167F: 54 16        NOP  $16,X
1681: 69 94        ADC  #$94
1683: 01 55        ORA  ($55,X)
1685: 40           RTI  
1686: 00           BRK  
1687: 14 00        NOP  $00,X
1689: 01 55        ORA  ($55,X)
168B: 40           RTI  
168C: 15 69        ORA  $69,X
168E: 54 15        NOP  $15,X
1690: 55 54        EOR  $54,X
1692: 00           BRK  
1693: 00           BRK  
1694: 00           BRK  
1695: 54 00        NOP  $00,X
1697: 15 69        ORA  $69,X
1699: 41 69        EOR  ($69,X)
169B: 56 96        LSR  $96,X
169D: 95 69        STA  $69,X
169F: 69 69        ADC  #$69
16A1: 56 AA        LSR  $AA,X
16A3: 95 69        STA  $69,X
16A5: 69 69        ADC  #$69
16A7: 56 AA        LSR  $AA,X
16A9: 95 01        STA  $01,X
16AB: 69 40        ADC  #$40
16AD: 00           BRK  
16AE: 14 00        NOP  $00,X
16B0: 00           BRK  
16B1: 14 00        NOP  $00,X
16B3: 05 69        ORA  $69
16B5: 50 55        BVC  $170C
16B7: AA           TAX  
16B8: B7 04        LAX  $04,Y
16BA: 55 B7        EOR  $B7,X
16BC: 0D 00 55     ORA  $5500
16BF: 00           BRK  
16C0: 00           BRK  
16C1: 69 00        ADC  #$00
16C3: 00           BRK  
16C4: 69 00        ADC  #$00
16C6: 00           BRK  
16C7: 14 00        NOP  $00,X
16C9: 00           BRK  
16CA: 55 B7        EOR  $B7,X
16CC: 17 00        SLO  $00,X
16CE: 41 00        EOR  ($00,X)
16D0: 00           BRK  
16D1: 55 00        EOR  $00,X
16D3: 00           BRK  
16D4: 69 00        ADC  #$00
16D6: 00           BRK  
16D7: 69 00        ADC  #$00
16D9: 00           BRK  
16DA: 55 00        EOR  $00,X
16DC: 00           BRK  
16DD: 14 00        NOP  $00,X
16DF: 00           BRK  
16E0: 55 B7        EOR  $B7,X
16E2: 10 00        BPL  $16E4
16E4: 01 41        ORA  ($41,X)
16E6: 40           RTI  
16E7: 01 96        ORA  ($96,X)
16E9: 40           RTI  
16EA: 01 69        ORA  ($69,X)
16EC: 40           RTI  
16ED: 01 AA        ORA  ($AA,X)
16EF: 40           RTI  
16F0: 01 69        ORA  ($69,X)
16F2: 40           RTI  
16F3: 00           BRK  
16F4: 55 00        EOR  $00,X
16F6: 00           BRK  
16F7: 14 00        NOP  $00,X
16F9: 01 69        ORA  ($69,X)
16FB: 40           RTI  
16FC: 01 55        ORA  ($55,X)
16FE: 40           RTI  
16FF: B7 09        LAX  $09,Y
1701: 00           BRK  
1702: 05 41        ORA  $41
1704: 50 06        BVC  $170C
1706: 55 90        EOR  $90,X
1708: 05 AA        ORA  $AA
170A: 50 06        BVC  $1712
170C: 69 90        ADC  #$90
170E: 05 AA        ORA  $AA
1710: 50 06        BVC  $1718
1712: 69 90        ADC  #$90
1714: 01 69        ORA  ($69,X)
1716: 40           RTI  
1717: 00           BRK  
1718: 14 00        NOP  $00,X
171A: 00           BRK  
171B: 55 00        EOR  $00,X
171D: 05 69        ORA  $69
171F: 50 05        BVC  $1726
1721: 55 50        EOR  $50,X
1723: 00           BRK  
1724: 00           BRK  
1725: 00           BRK  
1726: 05 00        ORA  $00
1728: 50 06        BVC  $1730
172A: 41 90        EOR  ($90,X)
172C: 05 96        ORA  $96
172E: 50 06        BVC  $1736
1730: 69 90        ADC  #$90
1732: 05 AA        ORA  $AA
1734: 50 06        BVC  $173C
1736: 69 90        ADC  #$90
1738: 05 AA        ORA  $AA
173A: 50 01        BVC  $173D
173C: 69 40        ADC  #$40
173E: 00           BRK  
173F: 14 00        NOP  $00,X
1741: 00           BRK  
1742: 14 00        NOP  $00,X
1744: 01 69        ORA  ($69,X)
1746: 40           RTI  
1747: 05 AA        ORA  $AA
1749: 50 05        BVC  $1750
174B: 55 50        EOR  $50,X
174D: B7 0D        LAX  $0D,Y
174F: 00           BRK  
1750: 05 00        ORA  $00
1752: 00           BRK  
1753: 19 00 00     ORA  $0000,Y
1756: 19 00 00     ORA  $0000,Y
1759: 14 00        NOP  $00,X
175B: 00           BRK  
175C: 15 B7        ORA  $B7,X
175E: 17 00        SLO  $00,X
1760: 05 00        ORA  $00
1762: 00           BRK  
1763: 19 00 00     ORA  $0000,Y
1766: 19 00 00     ORA  $0000,Y
1769: 19 00 00     ORA  $0000,Y
176C: 14 00        NOP  $00,X
176E: 00           BRK  
176F: 15 00        ORA  $00,X
1771: 00           BRK  
1772: 55 B7        EOR  $B7,X
1774: 11 00        ORA  ($00),Y
1776: 05 00        ORA  $00
1778: 00           BRK  
1779: 19 00 00     ORA  $0000,Y
177C: 19 00 00     ORA  $0000,Y
177F: 19 00 00     ORA  $0000,Y
1782: 19 00 00     ORA  $0000,Y
1785: 19 00 00     ORA  $0000,Y
1788: 14 00        NOP  $00,X
178A: 00           BRK  
178B: 69 00        ADC  #$00
178D: 00           BRK  
178E: 15 B7        ORA  $B7,X
1790: 0B 00        ANC  #$00
1792: 01 40        ORA  ($40,X)
1794: 00           BRK  
1795: 06 40        ASL  $40
1797: 00           BRK  
1798: 19 40 00     ORA  $0040,Y
179B: 1A           NOP  
179C: 40           RTI  
179D: 00           BRK  
179E: 19 40 00     ORA  $0040,Y
17A1: 1A           NOP  
17A2: 40           RTI  
17A3: 00           BRK  
17A4: 19 00 00     ORA  $0000,Y
17A7: 14 00        NOP  $00,X
17A9: 00           BRK  
17AA: 15 40        ORA  $40,X
17AC: 00           BRK  
17AD: 69 40        ADC  #$40
17AF: 00           BRK  
17B0: 15 40        ORA  $40,X
17B2: B7 05        LAX  $05,Y
17B4: 00           BRK  
17B5: 50 00        BVC  $17B7
17B7: 01 90        ORA  ($90,X)
17B9: 00           BRK  
17BA: 16 50        ASL  $50,X
17BC: 00           BRK  
17BD: 19 90 00     ORA  $0090,Y
17C0: 1A           NOP  
17C1: 50 00        BVC  $17C3
17C3: 19 90 00     ORA  $0090,Y
17C6: 1A           NOP  
17C7: 50 00        BVC  $17C9
17C9: 19 90 00     ORA  $0090,Y
17CC: 15 40        ORA  $40,X
17CE: 00           BRK  
17CF: 14 00        NOP  $00,X
17D1: 00           BRK  
17D2: 69 50        ADC  #$50
17D4: 01 AA        ORA  ($AA,X)
17D6: 50 00        BVC  $17D8
17D8: 55 50        EOR  $50,X
17DA: B7 0D        LAX  $0D,Y
17DC: 00           BRK  
17DD: 50 00        BVC  $17DF
17DF: 00           BRK  
17E0: 64 00        NOP  $00
17E2: 00           BRK  
17E3: 64 00        NOP  $00
17E5: 00           BRK  
17E6: 14 00        NOP  $00,X
17E8: 00           BRK  
17E9: 54 B7        NOP  $B7,X
17EB: 17 00        SLO  $00,X
17ED: 50 00        BVC  $17EF
17EF: 00           BRK  
17F0: 64 00        NOP  $00
17F2: 00           BRK  
17F3: 64 00        NOP  $00
17F5: 00           BRK  
17F6: 64 00        NOP  $00
17F8: 00           BRK  
17F9: 14 00        NOP  $00,X
17FB: 00           BRK  
17FC: 54 00        NOP  $00,X
17FE: 00           BRK  
17FF: 55 B7        EOR  $B7,X
1801: 11 00        ORA  ($00),Y
1803: 50 00        BVC  $1805
1805: 00           BRK  
1806: 64 00        NOP  $00
1808: 00           BRK  
1809: 64 00        NOP  $00
180B: 00           BRK  
180C: 64 00        NOP  $00
180E: 00           BRK  
180F: 64 00        NOP  $00
1811: 00           BRK  
1812: 64 00        NOP  $00
1814: 00           BRK  
1815: 14 00        NOP  $00,X
1817: 00           BRK  
1818: 69 00        ADC  #$00
181A: 00           BRK  
181B: 54 B7        NOP  $B7,X
181D: 0A           ASL  A
181E: 00           BRK  
181F: 01 40        ORA  ($40,X)
1821: 00           BRK  
1822: 01 90        ORA  ($90,X)
1824: 00           BRK  
1825: 01 64        ORA  ($64,X)
1827: 00           BRK  
1828: 01 A4        ORA  ($A4,X)
182A: 00           BRK  
182B: 01 64        ORA  ($64,X)
182D: 00           BRK  
182E: 01 A4        ORA  ($A4,X)
1830: 00           BRK  
1831: 00           BRK  
1832: 64 00        NOP  $00
1834: 00           BRK  
1835: 14 00        NOP  $00,X
1837: 01 54        ORA  ($54,X)
1839: 00           BRK  
183A: 01 69        ORA  ($69,X)
183C: 00           BRK  
183D: 01 54        ORA  ($54,X)
183F: B7 04        LAX  $04,Y
1841: 00           BRK  
1842: 05 00        ORA  $00
1844: 00           BRK  
1845: 06 40        ASL  $40
1847: 00           BRK  
1848: 05 94        ORA  $94
184A: 00           BRK  
184B: 06 64        ASL  $64
184D: 00           BRK  
184E: 05 A4        ORA  $A4
1850: 00           BRK  
1851: 06 64        ASL  $64
1853: 00           BRK  
1854: 05 A4        ORA  $A4
1856: 00           BRK  
1857: 06 64        ASL  $64
1859: 00           BRK  
185A: 01 54        ORA  ($54,X)
185C: 00           BRK  
185D: 00           BRK  
185E: 14 00        NOP  $00,X
1860: 05 69        ORA  $69
1862: 00           BRK  
1863: 05 AA        ORA  $AA
1865: 40           RTI  
1866: 05 55        ORA  $55
1868: B7 14        LAX  $14,Y
186A: 00           BRK  
186B: 14 B7        NOP  $B7,X
186D: 23 00        RLA  ($00,X)
186F: 14 00        NOP  $00,X
1871: 00           BRK  
1872: 69 00        ADC  #$00
1874: 00           BRK  
1875: 14 B7        NOP  $B7,X
1877: 1D 00 14     ORA  $1400,X
187A: 00           BRK  
187B: 00           BRK  
187C: 69 00        ADC  #$00
187E: 01 96        ORA  ($96,X)
1880: 40           RTI  
1881: 01 BE        ORA  ($BE,X)
1883: 40           RTI  
1884: 00           BRK  
1885: 55 B7        EOR  $B7,X
1887: 17 00        SLO  $00,X
1889: 14 00        NOP  $00,X
188B: 00           BRK  
188C: 69 00        ADC  #$00
188E: 01 96        ORA  ($96,X)
1890: 40           RTI  
1891: 06 AA        ASL  $AA
1893: 90 06        BCC  $189B
1895: BE 90 01     LDX  $0190,Y
1898: AA           TAX  
1899: 40           RTI  
189A: 00           BRK  
189B: 55 B7        EOR  $B7,X
189D: 11 00        ORA  ($00),Y
189F: 55 00        EOR  $00,X
18A1: 01 AA        ORA  ($AA,X)
18A3: 40           RTI  
18A4: 06 55        ASL  $55
18A6: 90 06        BCC  $18AE
18A8: AA           TAX  
18A9: 90 1A        BCC  $18C5
18AB: AA           TAX  
18AC: A4 1A        LDY  $1A
18AE: EB A4        SBC  #$A4
18B0: 1A           NOP  
18B1: BE A4 05     LDX  $05A4,Y
18B4: AA           TAX  
18B5: 50 00        BVC  $18B7
18B7: 55 B7        EOR  $B7,X
18B9: 0B 00        ANC  #$00
18BB: 55 00        EOR  $00,X
18BD: 01 AA        ORA  ($AA,X)
18BF: 40           RTI  
18C0: 06 55        ASL  $55
18C2: 90 06        BCC  $18CA
18C4: AA           TAX  
18C5: 90 1A        BCC  $18E1
18C7: AA           TAX  
18C8: A4 1A        LDY  $1A
18CA: 69 A4        ADC  #$A4
18CC: 69 D7        ADC  #$D7
18CE: 69 6A        ADC  #$6A
18D0: 7D A9 1A     ADC  $1AA9,X
18D3: 96 A4        STX  $A4,Y
18D5: 05 AA        ORA  $AA
18D7: 50 00        BVC  $18D9
18D9: 55 B7        EOR  $B7,X
18DB: 05 00        ORA  $00
18DD: 55 00        EOR  $00,X
18DF: 01 AA        ORA  ($AA,X)
18E1: 40           RTI  
18E2: 06 55        ASL  $55
18E4: 90 06        BCC  $18EC
18E6: AA           TAX  
18E7: 90 1A        BCC  $1903
18E9: AA           TAX  
18EA: A4 1A        LDY  $1A
18EC: AA           TAX  
18ED: A4 1A        LDY  $1A
18EF: 69 A4        ADC  #$A4
18F1: 69 D7        ADC  #$D7
18F3: 69 6A        ADC  #$6A
18F5: 7D A9 6A     ADC  $6AA9,X
18F8: 96 A9        STX  $A9,Y
18FA: 1A           NOP  
18FB: AA           TAX  
18FC: A4 05        LDY  $05
18FE: AA           TAX  
18FF: 50 00        BVC  $1901
1901: 55 B7        EOR  $B7,X
1903: 0E 00 14     ASL  $1400
1906: 00           BRK  
1907: 00           BRK  
1908: 14 00        NOP  $00,X
190A: 00           BRK  
190B: 69 00        ADC  #$00
190D: 01 14        ORA  ($14,X)
190F: 40           RTI  
1910: 01 00        ORA  ($00,X)
1912: 40           RTI  
1913: B7 16        LAX  $16,Y
1915: 00           BRK  
1916: 14 00        NOP  $00,X
1918: 00           BRK  
1919: 14 00        NOP  $00,X
191B: 00           BRK  
191C: 7D 00 01     ADC  $0100,X
191F: D7 40        DCP  $40,X
1921: 05 69        ORA  $69
1923: 50 04        BVC  $1929
1925: 14 10        NOP  $10,X
1927: 04 00        NOP  $00
1929: 10 B7        BPL  $18E2
192B: 10 00        BPL  $192D
192D: 14 00        NOP  $00,X
192F: 00           BRK  
1930: 7D 00 00     ADC  $0000,X
1933: 7D 00 01     ADC  $0100,X
1936: 7D 40 07     ADC  $0740,X
1939: D7 D0        DCP  $D0,X
193B: 1F 69 F4     SLO  $F469,X
193E: 1D 14 74     ORA  $7414,X
1941: 1D 00 74     ORA  $7400,X
1944: 04 00        NOP  $00
1946: 10 B7        BPL  $18FF
1948: 0A           ASL  A
1949: 00           BRK  
194A: 14 00        NOP  $00,X
194C: 00           BRK  
194D: 7D 00 00     ADC  $0000,X
1950: 7D 00 00     ADC  $0000,X
1953: 7D 00 01     ADC  $0100,X
1956: 7D 40 07     ADC  $0740,X
1959: D7 D0        DCP  $D0,X
195B: 1F 69 F4     SLO  $F469,X
195E: 1D 7D 74     ORA  $747D,X
1961: 1D 14 74     ORA  $7414,X
1964: 1D 00 74     ORA  $7400,X
1967: 04 00        NOP  $00
1969: 10 B7        BPL  $1922
196B: 04 00        NOP  $00
196D: 14 00        NOP  $00,X
196F: 00           BRK  
1970: 7D 00 00     ADC  $0000,X
1973: 7D 00 00     ADC  $0000,X
1976: 7D 00 00     ADC  $0000,X
1979: 7D 00 01     ADC  $0100,X
197C: 7D 40 07     ADC  $0740,X
197F: D7 D0        DCP  $D0,X
1981: 1F 69 F4     SLO  $F469,X
1984: 7D D7 7D     ADC  $7DD7,X
1987: 74 7D        NOP  $7D,X
1989: 1D 74 14     ORA  $1474,X
198C: 1D 74 00     ORA  $0074,X
198F: 1D 10 00     ORA  $0010,X
1992: 04 B7        NOP  $B7
1994: 0D 00 14     ORA  $1400
1997: 00           BRK  
1998: 00           BRK  
1999: 69 00        ADC  #$00
199B: 01 96        ORA  ($96,X)
199D: 40           RTI  
199E: 01 96        ORA  ($96,X)
19A0: 40           RTI  
19A1: 00           BRK  
19A2: 41 B7        EOR  ($B7,X)
19A4: 17 00        SLO  $00,X
19A6: 55 00        EOR  $00,X
19A8: 01 AA        ORA  ($AA,X)
19AA: 40           RTI  
19AB: 01 55        ORA  ($55,X)
19AD: 40           RTI  
19AE: 06 96        ASL  $96
19B0: 90 05        BCC  $19B7
19B2: 55 50        EOR  $50,X
19B4: 06 96        ASL  $96
19B6: 90 01        BCC  $19B9
19B8: 41 40        EOR  ($40,X)
19BA: B7 10        LAX  $10,Y
19BC: 00           BRK  
19BD: 55 00        EOR  $00,X
19BF: 01 AA        ORA  ($AA,X)
19C1: 40           RTI  
19C2: 01 AA        ORA  ($AA,X)
19C4: 40           RTI  
19C5: 05 55        ORA  $55
19C7: 50 15        BVC  $19DE
19C9: 7D 54 1A     ADC  $1A54,X
19CC: 96 A4        STX  $A4,Y
19CE: 15 55        ORA  $55,X
19D0: 54 1A        NOP  $1A,X
19D2: 96 A4        STX  $A4,Y
19D4: 05 41        ORA  $41
19D6: 50 B7        BVC  $198F
19D8: 09 00        ORA  #$00
19DA: 01 55        ORA  ($55,X)
19DC: 40           RTI  
19DD: 05 AA        ORA  $AA
19DF: 50 06        BVC  $19E7
19E1: 96 90        STX  $90,Y
19E3: 05 AA        ORA  $AA
19E5: 50 15        BVC  $19FC
19E7: 55 54        EOR  $54,X
19E9: 55 7D        EOR  $7D,X
19EB: 55 6A        EOR  $6A,X
19ED: 55 A9        EOR  $A9,X
19EF: 55 69        EOR  $69,X
19F1: B7 04        LAX  $04,Y
19F3: 55 6A        EOR  $6A,X
19F5: 41 A9        EOR  ($A9,X)
19F7: 15 00        ORA  $00,X
19F9: 54 00        NOP  $00,X
19FB: 00           BRK  
19FC: 00           BRK  
19FD: 01 55        ORA  ($55,X)
19FF: 40           RTI  
1A00: 05 AA        ORA  $AA
1A02: 50 06        BVC  $1A0A
1A04: 96 90        STX  $90,Y
1A06: 06 96        ASL  $96
1A08: 90 05        BCC  $1A0F
1A0A: AA           TAX  
1A0B: 50 15        BVC  $1A22
1A0D: 55 54        EOR  $54,X
1A0F: 55 7D        EOR  $7D,X
1A11: B7 04        LAX  $04,Y
1A13: 55 6A        EOR  $6A,X
1A15: 69 A9        ADC  #$A9
1A17: 55 69        EOR  $69,X
1A19: B7 04        LAX  $04,Y
1A1B: 55 6A        EOR  $6A,X
1A1D: 41 A9        EOR  ($A9,X)
1A1F: 15 00        ORA  $00,X
1A21: 54 B7        NOP  $B7,X
1A23: 0D 00 14     ORA  $1400
1A26: 00           BRK  
1A27: 00           BRK  
1A28: 69 00        ADC  #$00
1A2A: 01 96        ORA  ($96,X)
1A2C: 40           RTI  
1A2D: 01 55        ORA  ($55,X)
1A2F: 40           RTI  
1A30: 00           BRK  
1A31: 41 B7        EOR  ($B7,X)
1A33: 17 00        SLO  $00,X
1A35: 55 00        EOR  $00,X
1A37: 01 AA        ORA  ($AA,X)
1A39: 40           RTI  
1A3A: 01 55        ORA  ($55,X)
1A3C: 40           RTI  
1A3D: 06 96        ASL  $96
1A3F: 90 06        BCC  $1A47
1A41: 96 90        STX  $90,Y
1A43: 05 55        ORA  $55
1A45: 50 01        BVC  $1A48
1A47: 41 40        EOR  ($40,X)
1A49: B7 10        LAX  $10,Y
1A4B: 00           BRK  
1A4C: 55 00        EOR  $00,X
1A4E: 01 AA        ORA  ($AA,X)
1A50: 40           RTI  
1A51: 01 AA        ORA  ($AA,X)
1A53: 40           RTI  
1A54: 05 55        ORA  $55
1A56: 50 15        BVC  $1A6D
1A58: 7D 54 1A     ADC  $1A54,X
1A5B: 96 A4        STX  $A4,Y
1A5D: 1A           NOP  
1A5E: 96 A4        STX  $A4,Y
1A60: 15 55        ORA  $55,X
1A62: 54 05        NOP  $05,X
1A64: 41 50        EOR  ($50,X)
1A66: B7 09        LAX  $09,Y
1A68: 00           BRK  
1A69: 01 55        ORA  ($55,X)
1A6B: 40           RTI  
1A6C: 05 AA        ORA  $AA
1A6E: 50 06        BVC  $1A76
1A70: 96 90        STX  $90,Y
1A72: 05 AA        ORA  $AA
1A74: 50 15        BVC  $1A8B
1A76: 55 54        EOR  $54,X
1A78: 55 7D        EOR  $7D,X
1A7A: 55 6A        EOR  $6A,X
1A7C: 55 A9        EOR  $A9,X
1A7E: 6A           ROR  A
1A7F: 69 A9        ADC  #$A9
1A81: B7 04        LAX  $04,Y
1A83: 55 41        EOR  $41,X
1A85: 55 15        EOR  $15,X
1A87: 00           BRK  
1A88: 54 00        NOP  $00,X
1A8A: 00           BRK  
1A8B: 00           BRK  
1A8C: 01 55        ORA  ($55,X)
1A8E: 40           RTI  
1A8F: 05 AA        ORA  $AA
1A91: 50 06        BVC  $1A99
1A93: 96 90        STX  $90,Y
1A95: 06 96        ASL  $96
1A97: 90 05        BCC  $1A9E
1A99: AA           TAX  
1A9A: 50 15        BVC  $1AB1
1A9C: 55 54        EOR  $54,X
1A9E: 55 7D        EOR  $7D,X
1AA0: B7 04        LAX  $04,Y
1AA2: 55 6A        EOR  $6A,X
1AA4: 69 A9        ADC  #$A9
1AA6: 6A           ROR  A
1AA7: 69 A9        ADC  #$A9
1AA9: B7 04        LAX  $04,Y
1AAB: 55 41        EOR  $41,X
1AAD: 55 15        EOR  $15,X
1AAF: 00           BRK  
1AB0: 54 B7        NOP  $B7,X
1AB2: 0D 00 14     ORA  $1400
1AB5: 00           BRK  
1AB6: 00           BRK  
1AB7: 69 00        ADC  #$00
1AB9: 01 55        ORA  ($55,X)
1ABB: 40           RTI  
1ABC: 01 96        ORA  ($96,X)
1ABE: 40           RTI  
1ABF: 00           BRK  
1AC0: 41 B7        EOR  ($B7,X)
1AC2: 17 00        SLO  $00,X
1AC4: 55 00        EOR  $00,X
1AC6: 01 AA        ORA  ($AA,X)
1AC8: 40           RTI  
1AC9: 01 55        ORA  ($55,X)
1ACB: 40           RTI  
1ACC: 05 55        ORA  $55
1ACE: 50 06        BVC  $1AD6
1AD0: 96 90        STX  $90,Y
1AD2: 06 96        ASL  $96
1AD4: 90 01        BCC  $1AD7
1AD6: 41 40        EOR  ($40,X)
1AD8: B7 10        LAX  $10,Y
1ADA: 00           BRK  
1ADB: 55 00        EOR  $00,X
1ADD: 01 AA        ORA  ($AA,X)
1ADF: 40           RTI  
1AE0: 01 AA        ORA  ($AA,X)
1AE2: 40           RTI  
1AE3: 05 55        ORA  $55
1AE5: 50 15        BVC  $1AFC
1AE7: 7D 54 15     ADC  $1554,X
1AEA: 55 54        EOR  $54,X
1AEC: 1A           NOP  
1AED: 96 A4        STX  $A4,Y
1AEF: 1A           NOP  
1AF0: 96 A4        STX  $A4,Y
1AF2: 05 41        ORA  $41
1AF4: 50 B7        BVC  $1AAD
1AF6: 09 00        ORA  #$00
1AF8: 01 55        ORA  ($55,X)
1AFA: 40           RTI  
1AFB: 05 AA        ORA  $AA
1AFD: 50 06        BVC  $1B05
1AFF: 96 90        STX  $90,Y
1B01: 05 AA        ORA  $AA
1B03: 50 15        BVC  $1B1A
1B05: 55 54        EOR  $54,X
1B07: 55 7D        EOR  $7D,X
1B09: B7 05        LAX  $05,Y
1B0B: 55 69        EOR  $69,X
1B0D: 55 6A        EOR  $6A,X
1B0F: 55 A9        EOR  $A9,X
1B11: 6A           ROR  A
1B12: 41 A9        EOR  ($A9,X)
1B14: 15 00        ORA  $00,X
1B16: 54 00        NOP  $00,X
1B18: 00           BRK  
1B19: 00           BRK  
1B1A: 01 55        ORA  ($55,X)
1B1C: 40           RTI  
1B1D: 05 AA        ORA  $AA
1B1F: 50 06        BVC  $1B27
1B21: 96 90        STX  $90,Y
1B23: 06 96        ASL  $96
1B25: 90 05        BCC  $1B2C
1B27: AA           TAX  
1B28: 50 15        BVC  $1B3F
1B2A: 55 54        EOR  $54,X
1B2C: 55 7D        EOR  $7D,X
1B2E: B7 05        LAX  $05,Y
1B30: 55 69        EOR  $69,X
1B32: 55 55        EOR  $55,X
1B34: 69 55        ADC  #$55
1B36: 6A           ROR  A
1B37: 55 A9        EOR  $A9,X
1B39: 6A           ROR  A
1B3A: 41 A9        EOR  ($A9,X)
1B3C: 15 00        ORA  $00,X
1B3E: 54 B7        NOP  $B7,X
1B40: 0D 00 14     ORA  $1400
1B43: 00           BRK  
1B44: 00           BRK  
1B45: 14 00        NOP  $00,X
1B47: 01 69        ORA  ($69,X)
1B49: 40           RTI  
1B4A: 00           BRK  
1B4B: 14 00        NOP  $00,X
1B4D: 00           BRK  
1B4E: 14 B7        NOP  $B7,X
1B50: 17 00        SLO  $00,X
1B52: 14 00        NOP  $00,X
1B54: 00           BRK  
1B55: 14 00        NOP  $00,X
1B57: 00           BRK  
1B58: 69 00        ADC  #$00
1B5A: 05 BE        ORA  $BE
1B5C: 50 00        BVC  $1B5E
1B5E: 69 00        ADC  #$00
1B60: 00           BRK  
1B61: 14 00        NOP  $00,X
1B63: 00           BRK  
1B64: 14 B7        NOP  $B7,X
1B66: 11 00        ORA  ($00),Y
1B68: 14 00        NOP  $00,X
1B6A: 00           BRK  
1B6B: 14 00        NOP  $00,X
1B6D: 00           BRK  
1B6E: 14 00        NOP  $00,X
1B70: 00           BRK  
1B71: 69 00        ADC  #$00
1B73: 15 BE        ORA  $BE,X
1B75: 54 00        NOP  $00,X
1B77: 69 00        ADC  #$00
1B79: 00           BRK  
1B7A: 14 00        NOP  $00,X
1B7C: 00           BRK  
1B7D: 14 00        NOP  $00,X
1B7F: 00           BRK  
1B80: 14 B7        NOP  $B7,X
1B82: 0E 00 14     ASL  $1400
1B85: 00           BRK  
1B86: 00           BRK  
1B87: 14 00        NOP  $00,X
1B89: 00           BRK  
1B8A: 14 00        NOP  $00,X
1B8C: 00           BRK  
1B8D: 69 00        ADC  #$00
1B8F: 15 BE        ORA  $BE,X
1B91: 54 15        NOP  $15,X
1B93: BE 54 00     LDX  $0054,Y
1B96: 69 00        ADC  #$00
1B98: 00           BRK  
1B99: 14 00        NOP  $00,X
1B9B: 00           BRK  
1B9C: 14 00        NOP  $00,X
1B9E: 00           BRK  
1B9F: 14 B7        NOP  $B7,X
1BA1: 08           PHP  
1BA2: 00           BRK  
1BA3: 14 00        NOP  $00,X
1BA5: 00           BRK  
1BA6: 14 00        NOP  $00,X
1BA8: 00           BRK  
1BA9: 14 00        NOP  $00,X
1BAB: 00           BRK  
1BAC: 55 00        EOR  $00,X
1BAE: 01 AA        ORA  ($AA,X)
1BB0: 40           RTI  
1BB1: 55 BE        EOR  $BE,X
1BB3: 55 55        EOR  $55,X
1BB5: BE 55 01     LDX  $0155,Y
1BB8: AA           TAX  
1BB9: 40           RTI  
1BBA: 00           BRK  
1BBB: 55 00        EOR  $00,X
1BBD: 00           BRK  
1BBE: 14 00        NOP  $00,X
1BC0: 00           BRK  
1BC1: 14 00        NOP  $00,X
1BC3: 00           BRK  
1BC4: 14 B7        NOP  $B7,X
1BC6: 11 00        ORA  ($00),Y
1BC8: 55 00        EOR  $00,X
1BCA: 00           BRK  
1BCB: 7D 00 00     ADC  $0000,X
1BCE: 55 00        EOR  $00,X
1BD0: 00           BRK  
1BD1: 14 B7        NOP  $B7,X
1BD3: 19 00 01     ORA  $0100,Y
1BD6: 00           BRK  
1BD7: 40           RTI  
1BD8: 01 55        ORA  ($55,X)
1BDA: 40           RTI  
1BDB: 01 BE        ORA  ($BE,X)
1BDD: 40           RTI  
1BDE: 01 55        ORA  ($55,X)
1BE0: 40           RTI  
1BE1: 00           BRK  
1BE2: 55 B7        EOR  $B7,X
1BE4: 16 00        ASL  $00,X
1BE6: 04 00        NOP  $00
1BE8: 10 05        BPL  $1BEF
1BEA: 00           BRK  
1BEB: 50 06        BVC  $1BF3
1BED: 55 90        EOR  $90,X
1BEF: 05 BE        ORA  $BE
1BF1: 50 01        BVC  $1BF4
1BF3: 55 40        EOR  $40,X
1BF5: 00           BRK  
1BF6: 55 B7        EOR  $B7,X
1BF8: 13 00        SLO  ($00),Y
1BFA: 10 00        BPL  $1BFC
1BFC: 04 10        NOP  $10
1BFE: 00           BRK  
1BFF: 04 15        NOP  $15
1C01: 00           BRK  
1C02: 54 1A        NOP  $1A,X
1C04: 55 A4        EOR  $A4,X
1C06: 16 BE        ASL  $BE,X
1C08: 94 05        STY  $05,X
1C0A: 55 50        EOR  $50,X
1C0C: 01 55        ORA  ($55,X)
1C0E: 40           RTI  
1C0F: B7 0F        LAX  $0F,Y
1C11: 00           BRK  
1C12: 50 00        BVC  $1C14
1C14: 05 50        ORA  $50
1C16: 00           BRK  
1C17: 05 50        ORA  $50
1C19: 00           BRK  
1C1A: 05 65        ORA  $65
1C1C: 00           BRK  
1C1D: 59 6A 55     EOR  $556A,Y
1C20: A9 5A        LDA  #$5A
1C22: BE A5 15     LDX  $15A5,Y
1C25: AA           TAX  
1C26: 54 05        NOP  $05,X
1C28: 55 50        EOR  $50,X
1C2A: 00           BRK  
1C2B: 55 B7        EOR  $B7,X
1C2D: 1A           NOP  
1C2E: 00           BRK  
1C2F: 14 00        NOP  $00,X
1C31: 00           BRK  
1C32: 69 00        ADC  #$00
1C34: 00           BRK  
1C35: 55 B7        EOR  $B7,X
1C37: 1D 00 14     ORA  $1400,X
1C3A: 00           BRK  
1C3B: 00           BRK  
1C3C: 69 00        ADC  #$00
1C3E: 01 96        ORA  ($96,X)
1C40: 40           RTI  
1C41: 01 BE        ORA  ($BE,X)
1C43: 40           RTI  
1C44: 00           BRK  
1C45: 55 B7        EOR  $B7,X
1C47: 17 00        SLO  $00,X
1C49: 14 00        NOP  $00,X
1C4B: 00           BRK  
1C4C: 69 00        ADC  #$00
1C4E: 01 96        ORA  ($96,X)
1C50: 40           RTI  
1C51: 06 AA        ASL  $AA
1C53: 90 06        BCC  $1C5B
1C55: BE 90 01     LDX  $0190,Y
1C58: AA           TAX  
1C59: 40           RTI  
1C5A: 00           BRK  
1C5B: 55 B7        EOR  $B7,X
1C5D: 11 00        ORA  ($00),Y
1C5F: 14 00        NOP  $00,X
1C61: 00           BRK  
1C62: 69 00        ADC  #$00
1C64: 01 96        ORA  ($96,X)
1C66: 40           RTI  
1C67: 06 AA        ASL  $AA
1C69: 90 1A        BCC  $1C85
1C6B: 96 A4        STX  $A4,Y
1C6D: 1A           NOP  
1C6E: 7D A4 1A     ADC  $1AA4,X
1C71: 96 A4        STX  $A4,Y
1C73: 05 AA        ORA  $AA
1C75: 50 00        BVC  $1C77
1C77: 55 B7        EOR  $B7,X
1C79: 0E 00 55     ASL  $5500
1C7C: 00           BRK  
1C7D: 01 AA        ORA  ($AA,X)
1C7F: 40           RTI  
1C80: 06 55        ASL  $55
1C82: 90 1A        BCC  $1C9E
1C84: AA           TAX  
1C85: A4 6A        LDY  $6A
1C87: 96 A9        STX  $A9,Y
1C89: 6A           ROR  A
1C8A: 7D A9 6A     ADC  $6AA9,X
1C8D: 96 A9        STX  $A9,Y
1C8F: 16 AA        ASL  $AA,X
1C91: 94 01        STY  $01,X
1C93: 55 40        EOR  $40,X
1C95: B7 13        LAX  $13,Y
1C97: 00           BRK  
1C98: 14 00        NOP  $00,X
1C9A: 00           BRK  
1C9B: 55 00        EOR  $00,X
1C9D: 01 A6        ORA  ($A6,X)
1C9F: 40           RTI  
1CA0: 01 AA        ORA  ($AA,X)
1CA2: 40           RTI  
1CA3: 00           BRK  
1CA4: 55 B7        EOR  $B7,X
1CA6: 1A           NOP  
1CA7: 00           BRK  
1CA8: 55 00        EOR  $00,X
1CAA: 01 96        ORA  ($96,X)
1CAC: 40           RTI  
1CAD: 06 A6        ASL  $A6
1CAF: 90 06        BCC  $1CB7
1CB1: AA           TAX  
1CB2: 90 05        BCC  $1CB9
1CB4: AA           TAX  
1CB5: 50 00        BVC  $1CB7
1CB7: 55 B7        EOR  $B7,X
1CB9: 14 00        NOP  $00,X
1CBB: 14 00        NOP  $00,X
1CBD: 01 55        ORA  ($55,X)
1CBF: 40           RTI  
1CC0: 06 55        ASL  $55
1CC2: 90 1A        BCC  $1CDE
1CC4: 66 64        ROR  $64
1CC6: 1A           NOP  
1CC7: A6 A4        LDX  $A4
1CC9: 1A           NOP  
1CCA: AA           TAX  
1CCB: A4 05        LDY  $05
1CCD: AA           TAX  
1CCE: 50 00        BVC  $1CD0
1CD0: 55 B7        EOR  $B7,X
1CD2: 11 00        ORA  ($00),Y
1CD4: 14 00        NOP  $00,X
1CD6: 01 55        ORA  ($55,X)
1CD8: 40           RTI  
1CD9: 05 6A        ORA  $6A
1CDB: 50 1A        BVC  $1CF7
1CDD: 59 A4 69     EOR  $69A4,Y
1CE0: A6 69        LDX  $69
1CE2: 6A           ROR  A
1CE3: A6 A9        LDX  $A9
1CE5: 6A           ROR  A
1CE6: AA           TAX  
1CE7: A9 16        LDA  #$16
1CE9: AA           TAX  
1CEA: 94 01        STY  $01,X
1CEC: 55 40        EOR  $40,X
1CEE: B7 0D        LAX  $0D,Y
1CF0: 00           BRK  
1CF1: 14 00        NOP  $00,X
1CF3: 01 55        ORA  ($55,X)
1CF5: 40           RTI  
1CF6: 05 9A        ORA  $9A
1CF8: 50 19        BVC  $1D13
1CFA: 6A           ROR  A
1CFB: 64 1A        NOP  $1A
1CFD: 59 A4 69     EOR  $69A4,Y
1D00: 96 69        STX  $69,Y
1D02: 6A           ROR  A
1D03: A6 99        LDX  $99
1D05: 6A           ROR  A
1D06: A6 A9        LDX  $A9
1D08: 16 AA        ASL  $AA,X
1D0A: 94 01        STY  $01,X
1D0C: 55 40        EOR  $40,X
1D0E: B7 10        LAX  $10,Y
1D10: 00           BRK  
1D11: 3C 00 00     NOP  $0000,X
1D14: 55 00        EOR  $00,X
1D16: 01 AA        ORA  ($AA,X)
1D18: 40           RTI  
1D19: 00           BRK  
1D1A: 55 B7        EOR  $B7,X
1D1C: 1D 00 7D     ORA  $7D00,X
1D1F: 00           BRK  
1D20: 01 96        ORA  ($96,X)
1D22: 40           RTI  
1D23: 06 9A        ASL  $9A
1D25: 90 01        BCC  $1D28
1D27: AA           TAX  
1D28: 40           RTI  
1D29: 00           BRK  
1D2A: 55 B7        EOR  $B7,X
1D2C: 19 00 01     ORA  $0100,Y
1D2F: 7D 40 06     ADC  $0640,X
1D32: 75 90        ADC  $90,X
1D34: 06 9A        ASL  $9A
1D36: 90 1A        BCC  $1D52
1D38: AA           TAX  
1D39: A4 05        LDY  $05
1D3B: AA           TAX  
1D3C: 50 00        BVC  $1D3E
1D3E: 55 B7        EOR  $B7,X
1D40: 16 00        ASL  $00,X
1D42: 05 FF        ORA  $FF
1D44: 50 19        BVC  $1D5F
1D46: 75 64        ADC  $64,X
1D48: 19 96 64     ORA  $6496,Y
1D4B: 6A           ROR  A
1D4C: 9A           TXS  
1D4D: A9 5A        LDA  #$5A
1D4F: AA           TAX  
1D50: A5 05        LDA  $05
1D52: AA           TAX  
1D53: 50 00        BVC  $1D55
1D55: 55 B7        EOR  $B7,X
1D57: 13 00        SLO  ($00),Y
1D59: 05 FF        ORA  $FF
1D5B: 50 19        BVC  $1D76
1D5D: 7D 64 1A     ADC  $1A64,X
1D60: 75 A4        ADC  $A4,X
1D62: 69 96        ADC  #$96
1D64: 69 6A        ADC  #$6A
1D66: 9A           TXS  
1D67: 99 6A AA     STA  $AA6A,Y
1D6A: A9 16        LDA  #$16
1D6C: AA           TAX  
1D6D: 94 01        STY  $01,X
1D6F: 55 40        EOR  $40,X
1D71: B7 04        LAX  $04,Y
1D73: 00           BRK  
1D74: 80 00        NOP  #$00
1D76: 02           JAM  
1D77: E0 00        CPX  #$00
1D79: 02           JAM  
1D7A: E0 00        CPX  #$00
1D7C: 0B FA        ANC  #$FA
1D7E: 08           PHP  
1D7F: B7 04        LAX  $04,Y
1D81: 00           BRK  
1D82: 20 00 00     JSR  $0000
1D85: B8           CLV  
1D86: 00           BRK  
1D87: 02           JAM  
1D88: FA           NOP  
1D89: 00           BRK  
1D8A: 02           JAM  
1D8B: FB 80 02     ISB  $0280,Y
1D8E: 00           BRK  
1D8F: 00           BRK  
1D90: 00           BRK  
1D91: A0 80        LDY  #$80
1D93: 00           BRK  
1D94: BA           TSX  
1D95: E0 00        CPX  #$00
1D97: BB 80 02     LAS  $0280,Y
1D9A: FB 80 0A     ISB  $0A80,Y
1D9D: 80 A0        NOP  #$A0
1D9F: 02           JAM  
1DA0: E2 E0        NOP  #$E0
1DA2: 00           BRK  
1DA3: BA           TSX  
1DA4: E0 00        CPX  #$00
1DA6: BB 80 00     LAS  $0080,Y
1DA9: AA           TAX  
1DAA: 00           BRK  
1DAB: 0A           ASL  A
1DAC: 80 A8        NOP  #$A8
1DAE: 22           JAM  
1DAF: E2 E0        NOP  #$E0
1DB1: 00           BRK  
1DB2: A2 E0        LDX  #$E0
1DB4: 00           BRK  
1DB5: B8           CLV  
1DB6: 80 00        NOP  #$00
1DB8: BE 00 0A     LDX  $0A00,Y
1DBB: A0 20        LDY  #$20
1DBD: 28           PLP  
1DBE: B8           CLV  
1DBF: 88           DEY  
1DC0: 20 B8 00     JSR  $00B8
1DC3: 00           BRK  
1DC4: BE 00 02     LDX  $0200,Y
1DC7: FE 00 0A     INC  $0A00,X
1DCA: 20 28 28     JSR  $2828
1DCD: A0 08        LDY  #$08
1DCF: 20 B8 08     JSR  $08B8
1DD2: 22           JAM  
1DD3: FE 00 02     INC  $0200,X
1DD6: FE 00 08     INC  $0800,X
1DD9: 8A           TXA  
1DDA: 20 20 28     JSR  $2820
1DDD: 08           PHP  
1DDE: 20 BE 08     JSR  $08BE
1DE1: 22           JAM  
1DE2: F8           SED  
1DE3: 00           BRK  
1DE4: 02           JAM  
1DE5: FE 00 08     INC  $0800,X
1DE8: 02           JAM  
1DE9: 80 22        NOP  #$22
1DEB: A8           TAY  
1DEC: 08           PHP  
1DED: 20 BE 08     JSR  $08BE
1DF0: 22           JAM  
1DF1: F8           SED  
1DF2: 08           PHP  
1DF3: 20 BE 08     JSR  $08BE
1DF6: 00           BRK  
1DF7: 8A           TXA  
1DF8: A0 02        LDY  #$02
1DFA: EE 20 02     INC  $0220
1DFD: AE 00 20     LDX  $2000
1E00: BE 08 20     LDX  $2008,Y
1E03: BA           TSX  
1E04: 08           PHP  
1E05: 00           BRK  
1E06: 82 20        NOP  #$20
1E08: 02           JAM  
1E09: AB A8        LAX  #$A8
1E0B: 0B BF        ANC  #$BF
1E0D: 88           DEY  
1E0E: 02           JAM  
1E0F: BA           TSX  
1E10: 00           BRK  
1E11: 20 AA 08     JSR  $08AA
1E14: 00           BRK  
1E15: 20 A0 00     JSR  $00A0
1E18: BA           TSX  
1E19: F8           SED  
1E1A: 02           JAM  
1E1B: A2 A8        LDX  #$A8
1E1D: 02           JAM  
1E1E: 08           PHP  
1E1F: 08           PHP  
1E20: 02           JAM  
1E21: AE 00 00     LDX  $0000
1E24: 00           BRK  
1E25: 20 00 08     JSR  $0800
1E28: A0 00        LDY  #$00
1E2A: AE 28 02     LDX  $0228
1E2D: AE 28 02     LDX  $0228
1E30: EE 08 00     INC  $0008
1E33: A8           TAY  
1E34: 00           BRK  
1E35: 02           JAM  
1E36: FE 00 00     INC  $0000,X
1E39: AE 08 02     LDX  $0208
1E3C: E8           INX  
1E3D: 08           PHP  
1E3E: 02           JAM  
1E3F: AA           TAX  
1E40: 08           PHP  
1E41: 00           BRK  
1E42: 28           PLP  
1E43: 00           BRK  
1E44: 00           BRK  
1E45: BE 00 00     LDX  $0000,Y
1E48: B8           CLV  
1E49: 00           BRK  
1E4A: 00           BRK  
1E4B: A0 08        LDY  #$08
1E4D: 00           BRK  
1E4E: AA           TAX  
1E4F: 08           PHP  
1E50: B7 10        LAX  $10,Y
1E52: 00           BRK  
1E53: 3C 00 00     NOP  $0000,X
1E56: 3C B7 20     NOP  $20B7,X
1E59: 00           BRK  
1E5A: 28           PLP  
1E5B: 00           BRK  
1E5C: 00           BRK  
1E5D: BE 00 00     LDX  $0000,Y
1E60: BE 00 00     LDX  $0000,Y
1E63: 28           PLP  
1E64: B7 1A        LAX  $1A,Y
1E66: 00           BRK  
1E67: 28           PLP  
1E68: 00           BRK  
1E69: 00           BRK  
1E6A: BE 00 02     LDX  $0200,Y
1E6D: FF 80 02     ISB  $0280,X
1E70: FF 80 00     ISB  $0080,X
1E73: BE 00 00     LDX  $0000,Y
1E76: 28           PLP  
1E77: B7 14        LAX  $14,Y
1E79: 00           BRK  
1E7A: 28           PLP  
1E7B: 00           BRK  
1E7C: 02           JAM  
1E7D: AA           TAX  
1E7E: 00           BRK  
1E7F: 02           JAM  
1E80: BE 80 0A     LDX  $0A80,Y
1E83: FF A0 0A     ISB  $0AA0,X
1E86: FF A0 02     ISB  $02A0,X
1E89: BE 80 00     LDX  $0080,Y
1E8C: AA           TAX  
1E8D: 80 00        NOP  #$00
1E8F: 28           PLP  
1E90: B7 0E        LAX  $0E,Y
1E92: 00           BRK  
1E93: A8           TAY  
1E94: 00           BRK  
1E95: 02           JAM  
1E96: AA           TAX  
1E97: 80 0A        NOP  #$0A
1E99: BB A0 0A     LAS  $0AA0,Y
1E9C: FE E8 2A     INC  $2AE8,X
1E9F: FF E8 2B     ISB  $2BE8,X
1EA2: FF A8 2A     ISB  $2AA8,X
1EA5: BF A0 0A     LAX  $0AA0,Y
1EA8: BA           TSX  
1EA9: E0 02        CPX  #$02
1EAB: AA           TAX  
1EAC: 80 00        NOP  #$00
1EAE: 2A           ROL  A
1EAF: B7 0B        LAX  $0B,Y
1EB1: 00           BRK  
1EB2: AA           TAX  
1EB3: 00           BRK  
1EB4: 02           JAM  
1EB5: BA           TSX  
1EB6: 80 0A        NOP  #$0A
1EB8: FB E0 2B     ISB  $2BE0,Y
1EBB: CC E8 2F     CPY  $2FE8
1EBE: 00           BRK  
1EBF: E8           INX  
1EC0: 2B C0        ANC  #$C0
1EC2: F8           SED  
1EC3: 2A           ROL  A
1EC4: F3 E8        ISB  ($E8),Y
1EC6: 0A           ASL  A
1EC7: FF E0 02     ISB  $02E0,X
1ECA: BA           TSX  
1ECB: 80 00        NOP  #$00
1ECD: AA           TAX  
1ECE: B7 0A        LAX  $0A,Y
1ED0: 00           BRK  
1ED1: 08           PHP  
1ED2: 08           PHP  
1ED3: 00           BRK  
1ED4: 10 80        BPL  $1E56
1ED6: 90 01        BCC  $1ED9
1ED8: 3D C8 88     AND  $88C8,X
1EDB: C3 80        DCP  ($80,X)
1EDD: 0F 00 C9     SLO  $C900
1EE0: 07 00        SLO  $00
1EE2: D0 23        BNE  $1F07
1EE4: 03 E0        SLO  ($E0,X)
1EE6: 00           BRK  
1EE7: B1 C2        LDA  ($C2),Y
1EE9: 18           CLC  
1EEA: 0C 20 00     NOP  $0020
1EED: 82 00        NOP  #$00
1EEF: 04 00        NOP  $00
1EF1: 10 00        BPL  $1EF3
1EF3: 10 00        BPL  $1EF5
1EF5: 00           BRK  
1EF6: 01 40        ORA  ($40,X)
1EF8: 00           BRK  
1EF9: 81 00        STA  ($00,X)
1EFB: 10 00        BPL  $1EFD
1EFD: 01 54        ORA  ($54,X)
1EFF: 00           BRK  
1F00: 24 21        BIT  $21
1F02: 7C 05 00     NOP  $0005,X
1F05: FF 00 00     ISB  $0000,X
1F08: FF 00 80     ISB  $8000,X
1F0B: 1C 08 00     NOP  $0008,X
1F0E: 10 40        BPL  $1F50
1F10: 00           BRK  
1F11: 80 40        NOP  #$40
1F13: 60           RTS  
1F14: 00           BRK  
1F15: 08           PHP  
1F16: 05 82        ORA  $82
1F18: 04 11        NOP  $11
1F1A: 00           BRK  
1F1B: 01 00        ORA  ($00,X)
1F1D: 81 00        STA  ($00,X)
1F1F: 40           RTI  
1F20: 00           BRK  
1F21: 00           BRK  
1F22: 10 00        BPL  $1F24
1F24: 09 40        ORA  #$40
1F26: 28           PLP  
1F27: 05 85        ORA  $85
1F29: AA           TAX  
1F2A: 01 02        ORA  ($02,X)
1F2C: BE 80 02     LDX  $0280,Y
1F2F: BE 80 00     LDX  $0080,Y
1F32: AA           TAX  
1F33: 02           JAM  
1F34: 00           BRK  
1F35: 18           CLC  
1F36: 00           BRK  
1F37: 00           BRK  
1F38: 10 40        BPL  $1F7A
1F3A: 00           BRK  
1F3B: 80 40        NOP  #$40
1F3D: 00           BRK  
1F3E: 00           BRK  
1F3F: 02           JAM  
1F40: 01 82        ORA  ($82,X)
1F42: B7 04        LAX  $04,Y
1F44: 00           BRK  
1F45: 40           RTI  
1F46: 00           BRK  
1F47: 00           BRK  
1F48: 00           BRK  
1F49: AA           TAX  
1F4A: 00           BRK  
1F4B: 02           JAM  
1F4C: BA           TSX  
1F4D: 81 16        STA  ($16,X)
1F4F: FF A0 0A     ISB  $0AA0,X
1F52: C3 A0        DCP  ($A0,X)
1F54: 0B C3        ANC  #$C3
1F56: E0 0A        CPX  #$0A
1F58: FF A0 02     ISB  $02A0,X
1F5B: AE 80 00     LDX  $0080
1F5E: 9A           TXS  
1F5F: 00           BRK  
1F60: 00           BRK  
1F61: 10 40        BPL  $1FA3
1F63: 00           BRK  
1F64: 00           BRK  
1F65: 40           RTI  
1F66: B7 07        LAX  $07,Y
1F68: 00           BRK  
1F69: 10 00        BPL  $1F6B
1F6B: 01 21        ORA  ($21,X)
1F6D: 00           BRK  
1F6E: 00           BRK  
1F6F: BA           TSX  
1F70: 10 52        BPL  $1FC4
1F72: C3 80        DCP  ($80,X)
1F74: 01 C0        ORA  ($C0,X)
1F76: E0 12        CPX  #$12
1F78: CF 84 02     DCP  $0284
1F7B: FA           NOP  
1F7C: 00           BRK  
1F7D: 04 A0        NOP  $A0
1F7F: 10 00        BPL  $1F81
1F81: 41 00        EOR  ($00,X)
1F83: 00           BRK  
1F84: 10 00        BPL  $1F86
1F86: 00           BRK  
1F87: 10 40        BPL  $1FC9
1F89: 00           BRK  
1F8A: 00           BRK  
1F8B: 40           RTI  
1F8C: 00           BRK  
1F8D: 10 00        BPL  $1F8F
1F8F: 04 21        NOP  $21
1F91: 00           BRK  
1F92: 02           JAM  
1F93: 0A           ASL  A
1F94: 04 00        NOP  $00
1F96: CF 20 4B     DCP  $4B20
1F99: 00           BRK  
1F9A: C0 04        CPY  #$04
1F9C: 00           BRK  
1F9D: 38           SEC  
1F9E: 4B 00        ALR  #$00
1FA0: 01 00        ORA  ($00,X)
1FA2: 00           BRK  
1FA3: E0 0B        CPX  #$0B
1FA5: 38           SEC  
1FA6: 80 10        NOP  #$10
1FA8: A0 04        LDY  #$04
1FAA: 00           BRK  
1FAB: 41 00        EOR  ($00,X)
1FAD: 00           BRK  
1FAE: 10 00        BPL  $1FB0
1FB0: 00           BRK  
1FB1: 10 40        BPL  $1FF3
1FB3: 10 81        BPL  $1F36
1FB5: 00           BRK  
1FB6: 08           PHP  
1FB7: 08           PHP  
1FB8: 81 03        STA  ($03,X)
1FBA: 0C 08 00     NOP  $0008
1FBD: 00           BRK  
1FBE: 30 20        BMI  $1FE0
1FC0: 00           BRK  
1FC1: 00           BRK  
1FC2: 10 00        BPL  $1FC4
1FC4: 0E 2C B7     ASL  $B72C
1FC7: 04 00        NOP  $00
1FC9: 38           SEC  
1FCA: 0C 0C C0     NOP  $C00C
1FCD: 20 08 20     JSR  $2008
1FD0: 40           RTI  
1FD1: A0 01        LDY  #$01
1FD3: 00           BRK  
1FD4: 41 00        EOR  ($00,X)
1FD6: 00           BRK  
1FD7: 10 00        BPL  $1FD9
1FD9: 00           BRK  
1FDA: 04 40        NOP  $40
1FDC: 18           CLC  
1FDD: 08           PHP  
1FDE: 01 B7        ORA  ($B7,X)
1FE0: 05 00        ORA  $00
1FE2: 08           PHP  
1FE3: 40           RTI  
1FE4: B7 04        LAX  $04,Y
1FE6: 00           BRK  
1FE7: 02           JAM  
1FE8: 20 00 00     JSR  $0000
1FEB: 40           RTI  
1FEC: 00           BRK  
1FED: 09 00        ORA  #$00
1FEF: 00           BRK  
1FF0: 00           BRK  
1FF1: 20 08 20     JSR  $2008
1FF4: 40           RTI  
1FF5: 01 04        ORA  ($04,X)
1FF7: 01 10        ORA  ($10,X)
1FF9: B7 04        LAX  $04,Y
1FFB: 00           BRK  
1FFC: 10 04        BPL  $2002
1FFE: B7 06        LAX  $06,Y
2000: 00           BRK  
2001: 01 B7        ORA  ($B7,X)
2003: 09 00        ORA  #$00
2005: 40           RTI  
2006: B7 04        LAX  $04,Y
2008: 00           BRK  
2009: 01 B7        ORA  ($B7,X)
200B: 06 00        ASL  $00
200D: 40           RTI  
200E: 04 04        NOP  $04
2010: B7 13        LAX  $13,Y
2012: 00           BRK  
2013: 28           PLP  
2014: 00           BRK  
2015: 00           BRK  
2016: BE 00 00     LDX  $0000,Y
2019: BE 00 00     LDX  $0000,Y
201C: 28           PLP  
201D: B7 1A        LAX  $1A,Y
201F: 00           BRK  
2020: 28           PLP  
2021: 00           BRK  
2022: 00           BRK  
2023: AA           TAX  
2024: 00           BRK  
2025: 02           JAM  
2026: BE 80 02     LDX  $0280,Y
2029: BE 80 00     LDX  $0080,Y
202C: AA           TAX  
202D: 00           BRK  
202E: 00           BRK  
202F: 28           PLP  
2030: B7 14        LAX  $14,Y
2032: 00           BRK  
2033: AA           TAX  
2034: 00           BRK  
2035: 02           JAM  
2036: AA           TAX  
2037: 80 0A        NOP  #$0A
2039: BE A0 0A     LDX  $0AA0,Y
203C: FF A0 0A     ISB  $0AA0,X
203F: FF A0 0A     ISB  $0AA0,X
2042: BE A0 02     LDX  $02A0,Y
2045: AA           TAX  
2046: 80 00        NOP  #$00
2048: AA           TAX  
2049: B7 0E        LAX  $0E,Y
204B: 00           BRK  
204C: 28           PLP  
204D: 00           BRK  
204E: 02           JAM  
204F: AA           TAX  
2050: 80 0A        NOP  #$0A
2052: FF A0 0B     ISB  $0BA0,X
2055: FF E0 2B     ISB  $2BE0,X
2058: FF E8 2B     ISB  $2BE8,X
205B: FF E8 0B     ISB  $0BE8,X
205E: FF E0 0A     ISB  $0AE0,X
2061: FF A0 02     ISB  $02A0,X
2064: AA           TAX  
2065: 80 00        NOP  #$00
2067: 28           PLP  
2068: B7 08        LAX  $08,Y
206A: 00           BRK  
206B: AA           TAX  
206C: 00           BRK  
206D: 0A           ASL  A
206E: AA           TAX  
206F: A0 2A        LDY  #$2A
2071: BE A8 2B     LDX  $2BA8,Y
2074: FF E8 AB     ISB  $ABE8,X
2077: FF EA AF     ISB  $AFEA,X
207A: FF FA AF     ISB  $AFFA,X
207D: FF FA AB     ISB  $ABFA,X
2080: FF EA 2B     ISB  $2BEA,X
2083: FF E8 2A     ISB  $2AE8,X
2086: BE A8 0A     LDX  $0AA8,Y
2089: AA           TAX  
208A: A0 00        LDY  #$00
208C: AA           TAX  
208D: B7 0D        LAX  $0D,Y
208F: 00           BRK  
2090: 0C 3C 00     NOP  $003C
2093: 3C EB F0     NOP  $F0EB,X
2096: 3B AA EC     RLA  $ECAA,Y
2099: 1F EB 7C     SLO  $7CEB,X
209C: 15 7D        ORA  $7D,X
209E: 74 15        NOP  $15,X
20A0: 55 54        EOR  $54,X
20A2: 05 55        ORA  $55
20A4: 50 00        BVC  $20A6
20A6: 14 10        NOP  $10,X
20A8: B7 0A        LAX  $0A,Y
20AA: 00           BRK  
20AB: C0 00        CPY  #$00
20AD: 03 00        SLO  ($00,X)
20AF: 00           BRK  
20B0: 03 FC        SLO  ($FC,X)
20B2: 00           BRK  
20B3: 03 AB        SLO  ($AB,X)
20B5: 00           BRK  
20B6: 00           BRK  
20B7: EB 00        SBC  #$00
20B9: 01 EA        ORA  ($EA,X)
20BB: C0 01        CPY  #$01
20BD: 7F C0 01     RRA  $01C0,X
20C0: 55 C0        EOR  $C0,X
20C2: 01 57        ORA  ($57,X)
20C4: 40           RTI  
20C5: 00           BRK  
20C6: 55 40        EOR  $40,X
20C8: 00           BRK  
20C9: 05 40        ORA  $40
20CB: 00           BRK  
20CC: 01 B7        ORA  ($B7,X)
20CE: 05 00        ORA  $00
20D0: F0 00        BEQ  $20D2
20D2: 03 C0        SLO  ($C0,X)
20D4: 00           BRK  
20D5: 03 BC        SLO  ($BC,X)
20D7: 00           BRK  
20D8: 00           BRK  
20D9: EB 00        SBC  #$00
20DB: 00           BRK  
20DC: EB 00        SBC  #$00
20DE: 01 EB        ORA  ($EB,X)
20E0: 00           BRK  
20E1: 01 7E        ORA  ($7E,X)
20E3: C0 01        CPY  #$01
20E5: 57 C0        SRE  $C0,X
20E7: 00           BRK  
20E8: 5F 40 00     SRE  $0040,X
20EB: 15 40        ORA  $40,X
20ED: 00           BRK  
20EE: 05 40        ORA  $40
20F0: 00           BRK  
20F1: 15 00        ORA  $00,X
20F3: 00           BRK  
20F4: 3C 00 00     NOP  $0000,X
20F7: F0 00        BEQ  $20F9
20F9: 00           BRK  
20FA: F0 00        BEQ  $20FC
20FC: 00           BRK  
20FD: EC 00 00     CPX  $0000
2100: EB 00        SBC  #$00
2102: 00           BRK  
2103: EB 00        SBC  #$00
2105: 00           BRK  
2106: EB 00        SBC  #$00
2108: 00           BRK  
2109: 7B 00 00     RRA  $0000,Y
210C: 5F 00 00     SRE  $0000,X
210F: 5F 00 00     SRE  $0000,X
2112: 3D 00 00     AND  $0000,X
2115: 55 00        EOR  $00,X
2117: 00           BRK  
2118: 55 00        EOR  $00,X
211A: 00           BRK  
211B: 0F 00 00     SLO  $0000
211E: 3B C0 00     RLA  $00C0,Y
2121: 3C 00 00     NOP  $0000,X
2124: EC 00 00     CPX  $0000
2127: EB 00        SBC  #$00
2129: 00           BRK  
212A: EB 00        SBC  #$00
212C: 00           BRK  
212D: EB 00        SBC  #$00
212F: 00           BRK  
2130: 7B 40 00     RRA  $0040,Y
2133: 7D 40 03     ADC  $0340,X
2136: ED 40 05     SBC  $0540
2139: F5 40        SBC  $40,X
213B: 05 54        ORA  $54
213D: 40           RTI  
213E: 01 54        ORA  ($54,X)
2140: 00           BRK  
2141: 00           BRK  
2142: 03 00        SLO  ($00,X)
2144: 00           BRK  
2145: 0F C0 00     SLO  $00C0
2148: 3C C0 00     NOP  $00C0,X
214B: 3C 00 00     NOP  $0000,X
214E: EB 00        SBC  #$00
2150: 00           BRK  
2151: EB 00        SBC  #$00
2153: 00           BRK  
2154: EB 40        SBC  #$40
2156: 00           BRK  
2157: 7D 50 03     ADC  $0350,X
215A: 7D 50 03     ADC  $0350,X
215D: F5 10        SBC  $10,X
215F: 05 D5        ORA  $D5
2161: 00           BRK  
2162: 05 54        ORA  $54
2164: 00           BRK  
2165: 01 50        ORA  ($50,X)
2167: B7 05        LAX  $05,Y
2169: 00           BRK  
216A: 0F C0 00     SLO  $00C0
216D: 3B F0 00     RLA  $00F0,Y
2170: EC 30 00     CPX  $0030
2173: EB 00        SBC  #$00
2175: 00           BRK  
2176: EB 00        SBC  #$00
2178: 00           BRK  
2179: EB 50        SBC  #$50
217B: 0C 7B 54     NOP  $547B
217E: 1F ED 54     SLO  $54ED,X
2181: 17 F5        SLO  $F5,X
2183: 44 15        NOP  $15
2185: 55 00        EOR  $00,X
2187: 05 54        ORA  $54
2189: 00           BRK  
218A: 01 50        ORA  ($50,X)
218C: B7 05        LAX  $05,Y
218E: 00           BRK  
218F: 03 C0        SLO  ($C0,X)
2191: 00           BRK  
2192: 3E F0 00     ROL  $00F0,X
2195: EB 3C        SBC  #$3C
2197: 00           BRK  
2198: EB 3C        SBC  #$3C
219A: 0C EB 70     NOP  $70EB
219D: 3C EB 55     NOP  $55EB,X
21A0: 7F AB 55     RRA  $55AB,X
21A3: 5E BD 55     LSR  $55BD,X
21A6: 57 D5        SRE  $D5,X
21A8: 54 15        NOP  $15,X
21AA: 55 10        EOR  $10,X
21AC: 05 54        ORA  $54
21AE: 00           BRK  
21AF: 01 40        ORA  ($40,X)
21B1: B7 14        LAX  $14,Y
21B3: 00           BRK  
21B4: 14 B7        NOP  $B7,X
21B6: 26 00        ROL  $00
21B8: 55 B7        EOR  $B7,X
21BA: 25 00        AND  $00
21BC: 01 55        ORA  ($55,X)
21BE: 40           RTI  
21BF: 01 55        ORA  ($55,X)
21C1: 40           RTI  
21C2: B7 21        LAX  $21,Y
21C4: 00           BRK  
21C5: 01 55        ORA  ($55,X)
21C7: 40           RTI  
21C8: 05 55        ORA  $55
21CA: 50 01        BVC  $21CD
21CC: 55 40        EOR  $40,X
21CE: B7 1E        LAX  $1E,Y
21D0: 00           BRK  
21D1: 05 55        ORA  $55
21D3: 50 15        BVC  $21EA
21D5: 55 54        EOR  $54,X
21D7: 05 55        ORA  $55
21D9: 50 B7        BVC  $2192
21DB: 1E 00 05     ASL  $0500,X
21DE: 55 50        EOR  $50,X
21E0: 15 55        ORA  $55,X
21E2: 54 15        NOP  $15,X
21E4: 55 54        EOR  $54,X
21E6: 05 55        ORA  $55
21E8: 50 B7        BVC  $21A1
21EA: 1B 00 01     SLO  $0100,Y
21ED: 55 40        EOR  $40,X
21EF: 15 55        ORA  $55,X
21F1: 54 55        NOP  $55,X
21F3: 55 55        EOR  $55,X
21F5: 15 55        ORA  $55,X
21F7: 54 01        NOP  $01,X
21F9: 55 40        EOR  $40,X
21FB: B7 07        LAX  $07,Y
21FD: 00           BRK  
21FE: 3C 00 00     NOP  $0000,X
2201: 14 B7        NOP  $B7,X
2203: 23 00        RLA  ($00,X)
2205: 3C 00 00     NOP  $0000,X
2208: 14 B7        NOP  $B7,X
220A: 11 00        ORA  ($00),Y
220C: 14 B7        NOP  $B7,X
220E: 11 00        ORA  ($00),Y
2210: 14 00        NOP  $00,X
2212: 00           BRK  
2213: 7D 00 00     ADC  $0000,X
2216: 14 B7        NOP  $B7,X
2218: 0E 00 55     ASL  $5500
221B: B7 11        LAX  $11,Y
221D: 00           BRK  
221E: 14 00        NOP  $00,X
2220: 02           JAM  
2221: 96 80        STX  $80,Y
2223: 01 7D        ORA  ($7D,X)
2225: 40           RTI  
2226: 00           BRK  
2227: 14 B7        NOP  $B7,X
2229: 0B 00        ANC  #$00
222B: 14 00        NOP  $00,X
222D: 01 55        ORA  ($55,X)
222F: 40           RTI  
2230: 00           BRK  
2231: 55 B7        EOR  $B7,X
2233: 0E 00 14     ASL  $1400
2236: 00           BRK  
2237: 0A           ASL  A
2238: 96 A0        STX  $A0,Y
223A: 05 BE        ORA  $BE
223C: 50 00        BVC  $223E
223E: 55 B7        EOR  $B7,X
2240: 0B 00        ANC  #$00
2242: 14 00        NOP  $00,X
2244: 05 55        ORA  $55
2246: 50 00        BVC  $2248
2248: 55 B7        EOR  $B7,X
224A: 0E 00 14     ASL  $1400
224D: 00           BRK  
224E: 02           JAM  
224F: 96 80        STX  $80,Y
2251: 2A           ROL  A
2252: FF A8 16     ISB  $16A8,X
2255: FF 94 01     ISB  $0194,X
2258: 96 40        STX  $40,Y
225A: 00           BRK  
225B: 41 B7        EOR  ($B7,X)
225D: 05 00        ORA  $00
225F: 55 00        EOR  $00,X
2261: 15 55        ORA  $55,X
2263: 54 01        NOP  $01,X
2265: 55 40        EOR  $40,X
2267: B7 0A        LAX  $0A,Y
2269: 00           BRK  
226A: 14 00        NOP  $00,X
226C: 00           BRK  
226D: 96 00        STX  $00,Y
226F: 0A           ASL  A
2270: 96 A0        STX  $A0,Y
2272: AA           TAX  
2273: FF AA 5A     ISB  $5AAA,X
2276: FF A5 06     ISB  $06A5,X
2279: 96 90        STX  $90,Y
227B: 01 41        ORA  ($41,X)
227D: 40           RTI  
227E: 00           BRK  
227F: 00           BRK  
2280: 00           BRK  
2281: 01 55        ORA  ($55,X)
2283: 40           RTI  
2284: 55 55        EOR  $55,X
2286: 55 05        EOR  $05,X
2288: 55 50        EOR  $50,X
228A: 00           BRK  
228B: 14 00        NOP  $00,X
228D: 00           BRK  
228E: 14 00        NOP  $00,X
2290: 00           BRK  
2291: 14 00        NOP  $00,X
2293: 00           BRK  
2294: 14 00        NOP  $00,X
2296: 00           BRK  
2297: 14 00        NOP  $00,X
2299: 00           BRK  
229A: 14 00        NOP  $00,X
229C: 00           BRK  
229D: 14 00        NOP  $00,X
229F: 00           BRK  
22A0: 14 00        NOP  $00,X
22A2: 00           BRK  
22A3: 14 00        NOP  $00,X
22A5: 00           BRK  
22A6: 14 00        NOP  $00,X
22A8: 00           BRK  
22A9: 14 00        NOP  $00,X
22AB: 00           BRK  
22AC: 14 00        NOP  $00,X
22AE: 00           BRK  
22AF: 14 00        NOP  $00,X
22B1: 00           BRK  
22B2: 14 00        NOP  $00,X
22B4: 00           BRK  
22B5: 14 00        NOP  $00,X
22B7: 00           BRK  
22B8: 14 00        NOP  $00,X
22BA: 00           BRK  
22BB: 14 00        NOP  $00,X
22BD: 00           BRK  
22BE: 14 00        NOP  $00,X
22C0: 00           BRK  
22C1: 14 00        NOP  $00,X
22C3: 00           BRK  
22C4: 28           PLP  
22C5: 00           BRK  
22C6: 00           BRK  
22C7: BE 00 00     LDX  $0000,Y
22CA: 14 00        NOP  $00,X
22CC: 00           BRK  
22CD: 14 00        NOP  $00,X
22CF: 00           BRK  
22D0: 14 00        NOP  $00,X
22D2: 00           BRK  
22D3: 14 00        NOP  $00,X
22D5: 00           BRK  
22D6: 14 00        NOP  $00,X
22D8: 00           BRK  
22D9: 14 00        NOP  $00,X
22DB: 00           BRK  
22DC: 14 00        NOP  $00,X
22DE: 00           BRK  
22DF: 14 00        NOP  $00,X
22E1: 00           BRK  
22E2: 14 00        NOP  $00,X
22E4: 00           BRK  
22E5: 14 00        NOP  $00,X
22E7: 00           BRK  
22E8: 14 00        NOP  $00,X
22EA: 00           BRK  
22EB: 14 00        NOP  $00,X
22ED: 00           BRK  
22EE: 14 00        NOP  $00,X
22F0: 00           BRK  
22F1: 14 00        NOP  $00,X
22F3: 00           BRK  
22F4: 14 00        NOP  $00,X
22F6: 00           BRK  
22F7: 14 00        NOP  $00,X
22F9: 00           BRK  
22FA: 14 00        NOP  $00,X
22FC: 00           BRK  
22FD: 14 00        NOP  $00,X
22FF: 00           BRK  
2300: AA           TAX  
2301: 00           BRK  
2302: 02           JAM  
2303: FF 80 02     ISB  $0280,X
2306: FF 80 00     ISB  $0080,X
2309: 14 00        NOP  $00,X
230B: 00           BRK  
230C: 14 00        NOP  $00,X
230E: 00           BRK  
230F: 14 00        NOP  $00,X
2311: 00           BRK  
2312: 14 00        NOP  $00,X
2314: 00           BRK  
2315: 14 00        NOP  $00,X
2317: 00           BRK  
2318: 14 00        NOP  $00,X
231A: 00           BRK  
231B: 14 00        NOP  $00,X
231D: 00           BRK  
231E: 14 00        NOP  $00,X
2320: 00           BRK  
2321: 14 00        NOP  $00,X
2323: 00           BRK  
2324: 14 00        NOP  $00,X
2326: 00           BRK  
2327: 14 00        NOP  $00,X
2329: 00           BRK  
232A: 14 00        NOP  $00,X
232C: 00           BRK  
232D: 14 00        NOP  $00,X
232F: 00           BRK  
2330: 14 00        NOP  $00,X
2332: 00           BRK  
2333: 14 00        NOP  $00,X
2335: 00           BRK  
2336: 14 00        NOP  $00,X
2338: 00           BRK  
2339: AA           TAX  
233A: 00           BRK  
233B: 02           JAM  
233C: BE 80 0A     LDX  $0A80,Y
233F: FF A0 0B     ISB  $0BA0,X
2342: FF E0 0A     ISB  $0AE0,X
2345: FF A0 00     ISB  $00A0,X
2348: 14 00        NOP  $00,X
234A: 00           BRK  
234B: 14 00        NOP  $00,X
234D: 00           BRK  
234E: 14 00        NOP  $00,X
2350: 00           BRK  
2351: 14 00        NOP  $00,X
2353: 00           BRK  
2354: 14 00        NOP  $00,X
2356: 00           BRK  
2357: 14 00        NOP  $00,X
2359: 00           BRK  
235A: 14 00        NOP  $00,X
235C: 00           BRK  
235D: 14 00        NOP  $00,X
235F: 00           BRK  
2360: 14 00        NOP  $00,X
2362: 00           BRK  
2363: 14 00        NOP  $00,X
2365: 00           BRK  
2366: 14 00        NOP  $00,X
2368: 00           BRK  
2369: 14 00        NOP  $00,X
236B: 00           BRK  
236C: 14 00        NOP  $00,X
236E: 00           BRK  
236F: 14 00        NOP  $00,X
2371: 00           BRK  
2372: AA           TAX  
2373: 00           BRK  
2374: 02           JAM  
2375: BE 80 0B     LDX  $0B80,Y
2378: FF A0 0A     ISB  $0AA0,X
237B: FB E0 0A     ISB  $0AE0,Y
237E: FF A0 02     ISB  $02A0,X
2381: AA           TAX  
2382: 80 00        NOP  #$00
2384: AA           TAX  
2385: B7 05        LAX  $05,Y
2387: 00           BRK  
2388: 14 00        NOP  $00,X
238A: 00           BRK  
238B: 14 00        NOP  $00,X
238D: 00           BRK  
238E: 14 00        NOP  $00,X
2390: 00           BRK  
2391: 14 00        NOP  $00,X
2393: 00           BRK  
2394: 14 00        NOP  $00,X
2396: 00           BRK  
2397: 14 00        NOP  $00,X
2399: 00           BRK  
239A: 14 00        NOP  $00,X
239C: 00           BRK  
239D: 14 00        NOP  $00,X
239F: 00           BRK  
23A0: 14 00        NOP  $00,X
23A2: 00           BRK  
23A3: 14 00        NOP  $00,X
23A5: 00           BRK  
23A6: 14 00        NOP  $00,X
23A8: 00           BRK  
23A9: 14 00        NOP  $00,X
23AB: 02           JAM  
23AC: AA           TAX  
23AD: 80 0A        NOP  #$0A
23AF: BE A0 0A     LDX  $0AA0,Y
23B2: FF E0 0B     ISB  $0BE0,X
23B5: FB A0 02     ISB  $02A0,Y
23B8: BE 80 00     LDX  $0080,Y
23BB: AA           TAX  
23BC: 00           BRK  
23BD: 00           BRK  
23BE: 28           PLP  
23BF: 00           BRK  
23C0: 02           JAM  
23C1: AA           TAX  
23C2: 80 B7        NOP  #$B7
23C4: 04 00        NOP  $00
23C6: 14 00        NOP  $00,X
23C8: 00           BRK  
23C9: 14 00        NOP  $00,X
23CB: 00           BRK  
23CC: 14 00        NOP  $00,X
23CE: 00           BRK  
23CF: 14 00        NOP  $00,X
23D1: 00           BRK  
23D2: 14 00        NOP  $00,X
23D4: 00           BRK  
23D5: 14 00        NOP  $00,X
23D7: 00           BRK  
23D8: 14 00        NOP  $00,X
23DA: 00           BRK  
23DB: 14 00        NOP  $00,X
23DD: 00           BRK  
23DE: 14 00        NOP  $00,X
23E0: 00           BRK  
23E1: 14 00        NOP  $00,X
23E3: 00           BRK  
23E4: 14 00        NOP  $00,X
23E6: 00           BRK  
23E7: AA           TAX  
23E8: 00           BRK  
23E9: 02           JAM  
23EA: BE 80 0A     LDX  $0A80,Y
23ED: FE E0 0B     INC  $0BE0,X
23F0: FF A0 0A     ISB  $0AA0,X
23F3: BB 80 00     LAS  $0080,Y
23F6: BA           TSX  
23F7: 00           BRK  
23F8: 00           BRK  
23F9: A8           TAY  
23FA: 00           BRK  
23FB: 00           BRK  
23FC: 2A           ROL  A
23FD: 00           BRK  
23FE: 02           JAM  
23FF: AA           TAX  
2400: 80 B7        NOP  #$B7
2402: 04 00        NOP  $00
2404: 14 00        NOP  $00,X
2406: 00           BRK  
2407: 14 00        NOP  $00,X
2409: 00           BRK  
240A: 14 00        NOP  $00,X
240C: 00           BRK  
240D: 14 00        NOP  $00,X
240F: 00           BRK  
2410: 14 00        NOP  $00,X
2412: 00           BRK  
2413: 14 00        NOP  $00,X
2415: 00           BRK  
2416: 14 00        NOP  $00,X
2418: 00           BRK  
2419: 14 00        NOP  $00,X
241B: 00           BRK  
241C: 14 00        NOP  $00,X
241E: 00           BRK  
241F: 14 00        NOP  $00,X
2421: 00           BRK  
2422: AA           TAX  
2423: 00           BRK  
2424: 02           JAM  
2425: EB 80        SBC  #$80
2427: 0A           ASL  A
2428: BF A0 0B     LAX  $0BA0,Y
242B: FE E0 0A     INC  $0AE0,X
242E: FF 80 02     ISB  $0280,X
2431: BA           TSX  
2432: 80 00        NOP  #$00
2434: 68           PLA  
2435: 40           RTI  
2436: 00           BRK  
2437: 2A           ROL  A
2438: 00           BRK  
2439: 01 A8        ORA  ($A8,X)
243B: 00           BRK  
243C: 02           JAM  
243D: AA           TAX  
243E: 80 B7        NOP  #$B7
2440: 07 00        SLO  $00
2442: 14 00        NOP  $00,X
2444: 00           BRK  
2445: 14 00        NOP  $00,X
2447: 00           BRK  
2448: 14 00        NOP  $00,X
244A: 00           BRK  
244B: 14 00        NOP  $00,X
244D: 00           BRK  
244E: 14 00        NOP  $00,X
2450: 00           BRK  
2451: 14 00        NOP  $00,X
2453: 00           BRK  
2454: 14 00        NOP  $00,X
2456: 00           BRK  
2457: 14 00        NOP  $00,X
2459: 00           BRK  
245A: 28           PLP  
245B: 00           BRK  
245C: 00           BRK  
245D: AA           TAX  
245E: 80 0A        NOP  #$0A
2460: AE E0 0B     LDX  $0BE0
2463: BF A0 0A     LAX  $0AA0,Y
2466: FE 80 02     INC  $0280,X
2469: EE 80 00     INC  $0080
246C: AA           TAX  
246D: 00           BRK  
246E: 00           BRK  
246F: 28           PLP  
2470: 00           BRK  
2471: 00           BRK  
2472: 68           PLA  
2473: 00           BRK  
2474: 00           BRK  
2475: AA           TAX  
2476: 40           RTI  
2477: 06 AA        ASL  $AA
2479: 20 B7 07     JSR  $07B7
247C: 00           BRK  
247D: 14 00        NOP  $00,X
247F: 00           BRK  
2480: 14 00        NOP  $00,X
2482: 00           BRK  
2483: 14 00        NOP  $00,X
2485: 00           BRK  
2486: 14 00        NOP  $00,X
2488: 00           BRK  
2489: 14 00        NOP  $00,X
248B: 00           BRK  
248C: 14 00        NOP  $00,X
248E: 00           BRK  
248F: 14 00        NOP  $00,X
2491: 00           BRK  
2492: 2A           ROL  A
2493: 00           BRK  
2494: 02           JAM  
2495: BA           TSX  
2496: 80 0A        NOP  #$0A
2498: AE E0 0B     LDX  $0BE0
249B: BE A0 0A     LDX  $0AA0,Y
249E: BB 80 02     LAS  $0280,Y
24A1: AA           TAX  
24A2: A0 02        LDY  #$02
24A4: B8           CLV  
24A5: 00           BRK  
24A6: 00           BRK  
24A7: 2A           ROL  A
24A8: 00           BRK  
24A9: 00           BRK  
24AA: 2A           ROL  A
24AB: 00           BRK  
24AC: 00           BRK  
24AD: A8           TAY  
24AE: 00           BRK  
24AF: 00           BRK  
24B0: 68           PLA  
24B1: 00           BRK  
24B2: 1A           NOP  
24B3: 9A           TXS  
24B4: 50 B7        BVC  $246D
24B6: 0A           ASL  A
24B7: 00           BRK  
24B8: 14 00        NOP  $00,X
24BA: 00           BRK  
24BB: 14 00        NOP  $00,X
24BD: 00           BRK  
24BE: 14 00        NOP  $00,X
24C0: 00           BRK  
24C1: 14 00        NOP  $00,X
24C3: 00           BRK  
24C4: 14 00        NOP  $00,X
24C6: 00           BRK  
24C7: 1A           NOP  
24C8: 00           BRK  
24C9: 02           JAM  
24CA: AA           TAX  
24CB: 80 0A        NOP  #$0A
24CD: EB A0        SBC  #$A0
24CF: 0A           ASL  A
24D0: BE A0 0A     LDX  $0AA0,Y
24D3: EF 80 02     ISB  $0280
24D6: AA           TAX  
24D7: 80 00        NOP  #$00
24D9: BA           TSX  
24DA: 00           BRK  
24DB: 02           JAM  
24DC: AA           TAX  
24DD: 10 00        BPL  $24DF
24DF: 28           PLP  
24E0: 00           BRK  
24E1: 00           BRK  
24E2: 2A           ROL  A
24E3: 00           BRK  
24E4: 00           BRK  
24E5: AA           TAX  
24E6: 00           BRK  
24E7: 00           BRK  
24E8: A8           TAY  
24E9: 00           BRK  
24EA: 4A           LSR  A
24EB: 6A           ROR  A
24EC: 14 B7        NOP  $B7,X
24EE: 0A           ASL  A
24EF: 00           BRK  
24F0: 14 00        NOP  $00,X
24F2: 00           BRK  
24F3: 14 00        NOP  $00,X
24F5: 00           BRK  
24F6: 14 00        NOP  $00,X
24F8: 00           BRK  
24F9: 14 00        NOP  $00,X
24FB: 00           BRK  
24FC: 16 00        ASL  $00,X
24FE: 02           JAM  
24FF: AA           TAX  
2500: 80 0B        NOP  #$0B
2502: AA           TAX  
2503: E0 0A        CPX  #$0A
2505: BE A0 0B     LDX  $0BA0,Y
2508: BA           TSX  
2509: A0 0A        LDY  #$0A
250B: EB 80        SBC  #$80
250D: 00           BRK  
250E: AA           TAX  
250F: 00           BRK  
2510: 00           BRK  
2511: A8           TAY  
2512: 00           BRK  
2513: 00           BRK  
2514: 2A           ROL  A
2515: 00           BRK  
2516: 01 2A        ORA  ($2A,X)
2518: 10 00        BPL  $251A
251A: 28           PLP  
251B: 00           BRK  
251C: 00           BRK  
251D: 2A           ROL  A
251E: 00           BRK  
251F: 00           BRK  
2520: A9 00        LDA  #$00
2522: 2A           ROL  A
2523: AA           TAX  
2524: 45 B7        EOR  $B7
2526: 0D 00 14     ORA  $1400
2529: 00           BRK  
252A: 00           BRK  
252B: 14 00        NOP  $00,X
252D: 00           BRK  
252E: 1A           NOP  
252F: 00           BRK  
2530: 02           JAM  
2531: AB 80        LAX  #$80
2533: 0A           ASL  A
2534: BA           TSX  
2535: A0 0A        LDY  #$0A
2537: BE A0 0A     LDX  $0AA0,Y
253A: AA           TAX  
253B: 80 0A        NOP  #$0A
253D: EB A0        SBC  #$A0
253F: 02           JAM  
2540: AA           TAX  
2541: A0 00        LDY  #$00
2543: 28           PLP  
2544: 00           BRK  
2545: 00           BRK  
2546: A8           TAY  
2547: 00           BRK  
2548: 00           BRK  
2549: A8           TAY  
254A: 00           BRK  
254B: 00           BRK  
254C: 2A           ROL  A
254D: 00           BRK  
254E: 01 2A        ORA  ($2A,X)
2550: 10 00        BPL  $2552
2552: 28           PLP  
2553: 00           BRK  
2554: 00           BRK  
2555: 2A           ROL  A
2556: 00           BRK  
2557: AA           TAX  
2558: A9 91        LDA  #$91
255A: B7 0D        LAX  $0D,Y
255C: 00           BRK  
255D: 14 00        NOP  $00,X
255F: 00           BRK  
2560: 16 00        ASL  $00,X
2562: 02           JAM  
2563: AB 80        LAX  #$80
2565: 0A           ASL  A
2566: EA           NOP  
2567: 80 0A        NOP  #$0A
2569: AE 80 0B     LDX  $0B80
256C: BA           TSX  
256D: A0 02        LDY  #$02
256F: AA           TAX  
2570: E0 08        CPX  #$08
2572: AA           TAX  
2573: 80 00        NOP  #$00
2575: AA           TAX  
2576: 20 02 2A     JSR  $2A02
2579: 10 00        BPL  $257B
257B: 28           PLP  
257C: 00           BRK  
257D: 00           BRK  
257E: A8           TAY  
257F: 00           BRK  
2580: 00           BRK  
2581: A8           TAY  
2582: 00           BRK  
2583: 00           BRK  
2584: 2A           ROL  A
2585: 00           BRK  
2586: 01 2A        ORA  ($2A,X)
2588: 10 00        BPL  $258A
258A: 2A           ROL  A
258B: 00           BRK  
258C: A8           TAY  
258D: A2 A4        LDX  #$A4
258F: B7 10        LAX  $10,Y
2591: 00           BRK  
2592: AA           TAX  
2593: 00           BRK  
2594: 0A           ASL  A
2595: AE 80 0A     LDX  $0A80
2598: EA           NOP  
2599: 80 0A        NOP  #$0A
259B: AE A0 02     LDX  $02A0
259E: AA           TAX  
259F: A0 00        LDY  #$00
25A1: AA           TAX  
25A2: 80 00        NOP  #$00
25A4: 2A           ROL  A
25A5: 00           BRK  
25A6: 04 A8        NOP  $A8
25A8: 00           BRK  
25A9: 00           BRK  
25AA: 6A           ROR  A
25AB: 10 01        BPL  $25AE
25AD: 29 10        AND  #$10
25AF: 00           BRK  
25B0: 28           PLP  
25B1: 00           BRK  
25B2: 00           BRK  
25B3: A8           TAY  
25B4: 00           BRK  
25B5: 00           BRK  
25B6: A8           TAY  
25B7: 00           BRK  
25B8: 00           BRK  
25B9: 2A           ROL  A
25BA: 00           BRK  
25BB: 01 AA        ORA  ($AA,X)
25BD: 10 AA        BPL  $2569
25BF: AA           TAX  
25C0: 29 B7        AND  #$B7
25C2: 0D 00 AA     ORA  $AA00
25C5: 00           BRK  
25C6: 0A           ASL  A
25C7: AA           TAX  
25C8: A0 0A        LDY  #$0A
25CA: BB A0 0A     LAS  $0AA0,Y
25CD: AA           TAX  
25CE: 80 02        NOP  #$02
25D0: AA           TAX  
25D1: A0 00        LDY  #$00
25D3: A8           TAY  
25D4: 80 00        NOP  #$00
25D6: 2A           ROL  A
25D7: 00           BRK  
25D8: 00           BRK  
25D9: 2A           ROL  A
25DA: 00           BRK  
25DB: 00           BRK  
25DC: 28           PLP  
25DD: 00           BRK  
25DE: 10 A8        BPL  $2588
25E0: 00           BRK  
25E1: 00           BRK  
25E2: 6A           ROR  A
25E3: 10 01        BPL  $25E6
25E5: 29 00        AND  #$00
25E7: 00           BRK  
25E8: 28           PLP  
25E9: 10 00        BPL  $25EB
25EB: A8           TAY  
25EC: 00           BRK  
25ED: 00           BRK  
25EE: A8           TAY  
25EF: 00           BRK  
25F0: 00           BRK  
25F1: AA           TAX  
25F2: 00           BRK  
25F3: A1 AA        LDA  ($AA,X)
25F5: 9A           TXS  
25F6: B7 0A        LAX  $0A,Y
25F8: 00           BRK  
25F9: 2A           ROL  A
25FA: 00           BRK  
25FB: 02           JAM  
25FC: AA           TAX  
25FD: A0 0A        LDY  #$0A
25FF: AE A0 0A     LDX  $0AA0
2602: AA           TAX  
2603: 80 02        NOP  #$02
2605: AA           TAX  
2606: 00           BRK  
2607: 00           BRK  
2608: 2A           ROL  A
2609: 80 02        NOP  #$02
260B: A0 A0        LDY  #$A0
260D: 00           BRK  
260E: 99 80 00     STA  $0080,Y
2611: 2A           ROL  A
2612: 00           BRK  
2613: 00           BRK  
2614: 2A           ROL  A
2615: 00           BRK  
2616: 00           BRK  
2617: 08           PHP  
2618: 00           BRK  
2619: 10 A8        BPL  $25C3
261B: 00           BRK  
261C: 00           BRK  
261D: 6A           ROR  A
261E: 10 01        BPL  $2621
2620: 09 00        ORA  #$00
2622: 00           BRK  
2623: 28           PLP  
2624: 10 00        BPL  $2626
2626: A8           TAY  
2627: 00           BRK  
2628: 00           BRK  
2629: A2 00        LDX  #$00
262B: 82 A8        NOP  #$A8
262D: A2 B7        LDX  #$B7
262F: 07 00        SLO  $00
2631: 28           PLP  
2632: 00           BRK  
2633: 02           JAM  
2634: AA           TAX  
2635: A0 0A        LDY  #$0A
2637: AA           TAX  
2638: A0 0A        LDY  #$0A
263A: AA           TAX  
263B: 20 02 28     JSR  $2802
263E: 00           BRK  
263F: 00           BRK  
2640: 20 B7 05     JSR  $05B7
2643: 00           BRK  
2644: 28           PLP  
2645: 00           BRK  
2646: 08           PHP  
2647: 80 20        NOP  #$20
2649: 00           BRK  
264A: 99 00 00     STA  $0000,Y
264D: 2A           ROL  A
264E: 00           BRK  
264F: 00           BRK  
2650: 0A           ASL  A
2651: 00           BRK  
2652: 00           BRK  
2653: 28           PLP  
2654: 00           BRK  
2655: 10 A8        BPL  $25FF
2657: 00           BRK  
2658: 00           BRK  
2659: 4A           LSR  A
265A: 10 04        BPL  $2660
265C: 21 00        AND  ($00,X)
265E: 00           BRK  
265F: A8           TAY  
2660: 10 00        BPL  $2662
2662: 88           DEY  
2663: 00           BRK  
2664: 8A           TXA  
2665: AA           TAX  
2666: 28           PLP  
2667: B7 07        LAX  $07,Y
2669: 00           BRK  
266A: A8           TAY  
266B: 80 0A        NOP  #$0A
266D: 8A           TXA  
266E: 80 02        NOP  #$02
2670: AA           TAX  
2671: 20 00 A2     JSR  $A200
2674: 00           BRK  
2675: 02           JAM  
2676: 00           BRK  
2677: 00           BRK  
2678: 02           JAM  
2679: B7 09        LAX  $09,Y
267B: 00           BRK  
267C: 08           PHP  
267D: 20 08 81     JSR  $8108
2680: 00           BRK  
2681: 00           BRK  
2682: 98           TYA  
2683: 00           BRK  
2684: 00           BRK  
2685: 2A           ROL  A
2686: 00           BRK  
2687: 00           BRK  
2688: 2A           ROL  A
2689: 00           BRK  
268A: 00           BRK  
268B: 28           PLP  
268C: 00           BRK  
268D: 10 A8        BPL  $2637
268F: 00           BRK  
2690: 00           BRK  
2691: 42           JAM  
2692: 10 04        BPL  $2698
2694: 29 00        AND  #$00
2696: 00           BRK  
2697: A8           TAY  
2698: 10 02        BPL  $269C
269A: 02           JAM  
269B: 8A           TXA  
269C: B7 04        LAX  $04,Y
269E: 00           BRK  
269F: 88           DEY  
26A0: 80 08        NOP  #$08
26A2: 8A           TXA  
26A3: 00           BRK  
26A4: 02           JAM  
26A5: 82 00        NOP  #$00
26A7: 00           BRK  
26A8: A0 B7        LDY  #$B7
26AA: 05 00        ORA  $00
26AC: 82 00        NOP  #$00
26AE: 02           JAM  
26AF: 00           BRK  
26B0: 00           BRK  
26B1: 02           JAM  
26B2: B7 06        LAX  $06,Y
26B4: 00           BRK  
26B5: 08           PHP  
26B6: B7 04        LAX  $04,Y
26B8: 00           BRK  
26B9: 04 89        NOP  $89
26BB: 10 00        BPL  $26BD
26BD: 98           TYA  
26BE: 00           BRK  
26BF: 00           BRK  
26C0: 2A           ROL  A
26C1: 00           BRK  
26C2: 00           BRK  
26C3: 22           JAM  
26C4: 00           BRK  
26C5: 00           BRK  
26C6: 28           PLP  
26C7: 00           BRK  
26C8: 40           RTI  
26C9: AA           TAX  
26CA: 00           BRK  
26CB: 00           BRK  
26CC: 41 10        EOR  ($10,X)
26CE: 04 A2        NOP  $A2
26D0: 00           BRK  
26D1: 00           BRK  
26D2: 20 92 00     JSR  $0092
26D5: 00           BRK  
26D6: 00           BRK  
26D7: 08           PHP  
26D8: 80 00        NOP  #$00
26DA: 00           BRK  
26DB: 08           PHP  
26DC: 00           BRK  
26DD: 00           BRK  
26DE: 22           JAM  
26DF: B7 0B        LAX  $0B,Y
26E1: 00           BRK  
26E2: 80 80        NOP  #$80
26E4: 02           JAM  
26E5: 00           BRK  
26E6: 00           BRK  
26E7: 02           JAM  
26E8: B7 06        LAX  $06,Y
26EA: 00           BRK  
26EB: 08           PHP  
26EC: B7 05        LAX  $05,Y
26EE: 00           BRK  
26EF: 89 10        NOP  #$10
26F1: 04 98        NOP  $98
26F3: 00           BRK  
26F4: 00           BRK  
26F5: 22           JAM  
26F6: 00           BRK  
26F7: 00           BRK  
26F8: 22           JAM  
26F9: 00           BRK  
26FA: 00           BRK  
26FB: 22           JAM  
26FC: 00           BRK  
26FD: 40           RTI  
26FE: 28           PLP  
26FF: 00           BRK  
2700: 00           BRK  
2701: 41 10        EOR  ($10,X)
2703: 04 A2        NOP  $A2
2705: 82 B7        NOP  #$B7
2707: 04 00        NOP  $00
2709: 02           JAM  
270A: 00           BRK  
270B: 00           BRK  
270C: 20 B7 12     JSR  $12B7
270F: 00           BRK  
2710: 40           RTI  
2711: 02           JAM  
2712: 00           BRK  
2713: 00           BRK  
2714: 01 B7        ORA  ($B7,X)
2716: 0C 00 09     NOP  $0900
2719: 10 04        BPL  $271F
271B: 90 00        BCC  $271D
271D: 00           BRK  
271E: 0A           ASL  A
271F: 00           BRK  
2720: 00           BRK  
2721: 22           JAM  
2722: 00           BRK  
2723: 00           BRK  
2724: 22           JAM  
2725: 00           BRK  
2726: 00           BRK  
2727: 20 00 00     JSR  $0000
272A: 41 10        EOR  ($10,X)
272C: B7 07        LAX  $07,Y
272E: 00           BRK  
272F: 20 B7 18     JSR  $18B7
2732: 00           BRK  
2733: 40           RTI  
2734: 01 B7        ORA  ($B7,X)
2736: 0C 00 09     NOP  $0900
2739: 10 04        BPL  $273F
273B: 92           JAM  
273C: 00           BRK  
273D: 00           BRK  
273E: 08           PHP  
273F: 00           BRK  
2740: 00           BRK  
2741: 22           JAM  
2742: 00           BRK  
2743: 00           BRK  
2744: 22           JAM  
2745: 00           BRK  
2746: 00           BRK  
2747: 10 B7        BPL  $2700
2749: 25 00        AND  $00
274B: 01 00        ORA  ($00,X)
274D: 40           RTI  
274E: B7 0A        LAX  $0A,Y
2750: 00           BRK  
2751: 10 44        BPL  $2797
2753: 04 00        NOP  $00
2755: 00           BRK  
2756: 00           BRK  
2757: 08           PHP  
2758: 00           BRK  
2759: 00           BRK  
275A: 22           JAM  
275B: 00           BRK  
275C: 00           BRK  
275D: 22           JAM  
275E: B7 2B        LAX  $2B,Y
2760: 00           BRK  
2761: 01 00        ORA  ($00,X)
2763: 40           RTI  
2764: B7 08        LAX  $08,Y
2766: 00           BRK  
2767: 04 00        NOP  $00
2769: 10 40        BPL  $27AB
276B: 04 00        NOP  $00
276D: 00           BRK  
276E: 00           BRK  
276F: 22           JAM  
2770: B7 31        LAX  $31,Y
2772: 00           BRK  
2773: 01 00        ORA  ($00,X)
2775: 40           RTI  
2776: B7 08        LAX  $08,Y
2778: 00           BRK  
2779: 41 00        EOR  ($00,X)
277B: 10 00        BPL  $277D
277D: 0E 06 05     ASL  $0506
2780: 03 03        SLO  ($03,X)
2782: 03 02        SLO  ($02,X)
2784: 03 B7        SLO  ($B7,X)
2786: 06 02        ASL  $02
2788: 01 02        ORA  ($02,X)
278A: 01 02        ORA  ($02,X)
278C: B7 06        LAX  $06,Y
278E: 01 02        ORA  ($02,X)
2790: B7 09        LAX  $09,Y
2792: 01 00        ORA  ($00,X)
2794: B7 04        LAX  $04,Y
2796: 01 00        ORA  ($00,X)
2798: 00           BRK  
2799: 01 01        ORA  ($01,X)
279B: 00           BRK  
279C: 01 01        ORA  ($01,X)
279E: 00           BRK  
279F: 01 01        ORA  ($01,X)
27A1: 00           BRK  
27A2: 01 00        ORA  ($00,X)
27A4: 01 00        ORA  ($00,X)
27A6: 01 00        ORA  ($00,X)
27A8: 01 00        ORA  ($00,X)
27AA: 01 00        ORA  ($00,X)
27AC: 01 00        ORA  ($00,X)
27AE: 00           BRK  
27AF: 01 00        ORA  ($00,X)
27B1: 01 00        ORA  ($00,X)
27B3: 00           BRK  
27B4: 01 00        ORA  ($00,X)
27B6: 00           BRK  
27B7: 00           BRK  
27B8: 01 00        ORA  ($00,X)
27BA: 00           BRK  
27BB: 01 B7        ORA  ($B7,X)
27BD: 04 00        NOP  $00
27BF: 01 B7        ORA  ($B7,X)
27C1: 04 00        NOP  $00
27C3: 01 B7        ORA  ($B7,X)
27C5: 06 00        ASL  $00
27C7: 01 B7        ORA  ($B7,X)
27C9: 07 00        SLO  $00
27CB: 03 05        SLO  ($05,X)
27CD: 07 09        SLO  $09
27CF: 0B 03        ANC  #$03
27D1: 00           BRK  
27D2: E0 2F        CPX  #$2F
27D4: EE 2F FC     INC  $FC2F
27D7: 2F 0A 30     RLA  $300A
27DA: 18           CLC  
27DB: 30 76        BMI  $2853
27DD: 30 66        BMI  $2845
27DF: 30 56        BMI  $2837
27E1: 30 46        BMI  $2829
27E3: 30 36        BMI  $281B
27E5: 30 26        BMI  $280D
27E7: 30 06        BMI  $27EF
27E9: 32           JAM  
27EA: D6 30        DEC  $30,X
27EC: C6 30        DEC  $30
27EE: B6 30        LDX  $30,Y
27F0: A6 30        LDX  $30
27F2: 96 30        STX  $30,Y
27F4: 86 30        STX  $30
27F6: 06 32        ASL  $32
27F8: 36 31        ROL  $31,X
27FA: 26 31        ROL  $31
27FC: 16 31        ASL  $31,X
27FE: 06 31        ASL  $31
2800: F6 30        DEC  $30,X
2802: E6 30        INC  $30
2804: 06 32        ASL  $32
2806: 96 31        STX  $31,Y
2808: 86 31        STX  $31
280A: 76 31        ROR  $31,X
280C: 66 31        ROR  $31
280E: 56 31        LSR  $31,X
2810: 46 31        LSR  $31
2812: 06 32        ASL  $32
2814: F6 31        DEC  $31,X
2816: E6 31        INC  $31
2818: D6 31        DEC  $31,X
281A: C6 31        DEC  $31
281C: B6 31        LDX  $31,Y
281E: A6 31        LDX  $31
2820: 06 32        ASL  $32
2822: 31 42        AND  ($42),Y
2824: 01 31        ORA  ($31,X)
2826: 41 20        EOR  ($20,X)
2828: 14 03        NOP  $03,X
282A: 11 32        ORA  ($32),Y
282C: 41 03        EOR  ($03,X)
282E: 41 01        EOR  ($01,X)
2830: 42           JAM  
2831: 31 30        AND  ($30),Y
2833: 12           JAM  
2834: 40           RTI  
2835: 01 24        ORA  ($24,X)
2837: 12           JAM  
2838: 41 13        EOR  ($13,X)
283A: 42           JAM  
283B: 30 43        BMI  $2880
283D: 01 23        ORA  ($23,X)
283F: 41 21        EOR  ($21,X)
2841: 01 13        ORA  ($13,X)
2843: 42           JAM  
2844: 30 41        BMI  $2887
2846: 32           JAM  
2847: 42           JAM  
2848: 03 14        SLO  ($14,X)
284A: 01 43        ORA  ($43,X)
284C: 42           JAM  
284D: 31 40        AND  ($40),Y
284F: 02           JAM  
2850: 31 41        AND  ($41),Y
2852: 34 21        NOP  $21,X
2854: 30 42        BMI  $2898
2856: 31 24        AND  ($24),Y
2858: 03 40        SLO  ($40,X)
285A: 31 24        AND  ($24),Y
285C: 34 42        NOP  $42,X
285E: 13 40        SLO  ($40),Y
2860: 32           JAM  
2861: 12           JAM  
2862: 34 02        NOP  $02,X
2864: 41 32        EOR  ($32,X)
2866: 32           JAM  
2867: 34 21        NOP  $21,X
2869: 43 03        SRE  ($03,X)
286B: 32           JAM  
286C: 32           JAM  
286D: 42           JAM  
286E: 30 41        BMI  $28B1
2870: 23 31        RLA  ($31,X)
2872: 42           JAM  
2873: 02           JAM  
2874: 31 34        AND  ($34),Y
2876: 32           JAM  
2877: 42           JAM  
2878: 41 33        EOR  ($33,X)
287A: 43 20        SRE  ($20,X)
287C: 34 32        NOP  $32,X
287E: 34 31        NOP  $31,X
2880: 43 31        SRE  ($31,X)
2882: 21 42        AND  ($42,X)
2884: 51 30        EOR  ($30),Y
2886: 01 10        ORA  ($10,X)
2888: 23 14        RLA  ($14,X)
288A: 02           JAM  
288B: 10 01        BPL  $288E
288D: 24 51        BIT  $51
288F: 02           JAM  
2890: 31 10        AND  ($10),Y
2892: 21 41        AND  ($41,X)
2894: 23 01        RLA  ($01,X)
2896: 50 53        BVC  $28EB
2898: 01 43        ORA  ($43,X)
289A: 13 42        SLO  ($42),Y
289C: 10 52        BPL  $28F0
289E: 41 03        EOR  ($03,X)
28A0: 14 23        NOP  $23,X
28A2: 31 24        AND  ($24),Y
28A4: 03 21        SLO  ($21,X)
28A6: 45 03        EOR  $03
28A8: 21 40        AND  ($40,X)
28AA: 10 32        BPL  $28DE
28AC: 15 40        ORA  $40,X
28AE: 32           JAM  
28AF: 03 14        SLO  ($14,X)
28B1: 24 13        BIT  $13
28B3: 42           JAM  
28B4: 50 42        BVC  $28F8
28B6: 35 30        AND  $30,X
28B8: 41 53        EOR  ($53,X)
28BA: 40           RTI  
28BB: 32           JAM  
28BC: 41 35        EOR  ($35,X)
28BE: 35 41        AND  $41,X
28C0: 30 31        BMI  $28F3
28C2: 31 45        AND  ($45),Y
28C4: 25 05        AND  $05
28C6: 43 45        SRE  ($45,X)
28C8: 23 15        RLA  ($15,X)
28CA: 45 31        EOR  $31
28CC: 23 45        RLA  ($45,X)
28CE: 35 13        AND  $13,X
28D0: 40           RTI  
28D1: 03 51        SLO  ($51,X)
28D3: 34 23        NOP  $23,X
28D5: 25 43        AND  $43
28D7: 35 23        AND  $23,X
28D9: 14 34        NOP  $34,X
28DB: 31 25        AND  ($25),Y
28DD: 54 35        NOP  $35,X
28DF: 53 30        SRE  ($30),Y
28E1: 34 31        NOP  $31,X
28E3: 02           JAM  
28E4: 45 41        EOR  $41
28E6: 33 04        RLA  ($04),Y
28E8: 05 51        ORA  $51
28EA: 30 34        BMI  $2920
28EC: 12           JAM  
28ED: 54 53        NOP  $53,X
28EF: 30 31        BMI  $2922
28F1: 50 51        BVC  $2944
28F3: 34 40        NOP  $40,X
28F5: 31 52        AND  ($52),Y
28F7: 32           JAM  
28F8: 05 45        ORA  $45
28FA: 53 41        SRE  ($41),Y
28FC: 53 03        SRE  ($03),Y
28FE: 40           RTI  
28FF: 05 52        ORA  $52
2901: 21 50        AND  ($50,X)
2903: 13 53        SLO  ($53),Y
2905: 23 54        RLA  ($54,X)
2907: 10 01        BPL  $290A
2909: 30 05        BMI  $2910
290B: 31 24        AND  ($24),Y
290D: 03 54        SLO  ($54,X)
290F: 03 02        SLO  ($02,X)
2911: 14 31        NOP  $31,X
2913: 43 54        SRE  ($54,X)
2915: 24 35        BIT  $35
2917: 32           JAM  
2918: 40           RTI  
2919: 13 40        SLO  ($40),Y
291B: 31 53        AND  ($53),Y
291D: 12           JAM  
291E: 32           JAM  
291F: 54 31        NOP  $31,X
2921: 20 41 32     JSR  $3241
2924: 52           JAM  
2925: 43 53        SRE  ($53,X)
2927: 02           JAM  
2928: 43 15        SRE  ($15,X)
292A: 23 25        RLA  ($25,X)
292C: 34 51        NOP  $51,X
292E: 34 35        NOP  $35,X
2930: 02           JAM  
2931: 40           RTI  
2932: 41 52        EOR  ($52,X)
2934: 35 34        AND  $34,X
2936: 03 52        SLO  ($52,X)
2938: 45 12        EOR  $12
293A: 25 32        AND  $32
293C: 35 51        AND  $51,X
293E: 45 53        EOR  $53
2940: 50 13        BVC  $2955
2942: 21 37        AND  ($37,X)
2944: 23 54        RLA  ($54,X)
2946: 35 21        AND  $21,X
2948: 40           RTI  
2949: 19 53 74     ORA  $7453,Y
294C: 15 52        ORA  $52,X
294E: 24 31        BIT  $31
2950: 94 53        STY  $53,X
2952: 31 57        AND  ($57),Y
2954: 40           RTI  
2955: 12           JAM  
2956: 27 53        RLA  $53
2958: 31 24        AND  ($24),Y
295A: 55 03        EOR  $03,X
295C: 70 32        BVS  $2990
295E: 72           JAM  
295F: 91 45        STA  ($45),Y
2961: 13 51        SLO  ($51),Y
2963: 42           JAM  
2964: 37 35        RLA  $35,X
2966: 94 21        STY  $21,X
2968: 35 23        AND  $23,X
296A: 21 73        AND  ($73,X)
296C: 35 41        AND  $41,X
296E: 22           JAM  
296F: 93 92        SHA  ($92),Y
2971: 71 23        ADC  ($23),Y
2973: 10 37        BPL  $29AC
2975: 45 29        EOR  $29
2977: 04 75        NOP  $75
2979: 13 03        SLO  ($03),Y
297B: 25 49        AND  $49
297D: 12           JAM  
297E: 70 54        BVS  $29D4
2980: 55 92        EOR  $92,X
2982: 31 53        AND  ($53),Y
2984: 29 74        AND  #$74
2986: 50 91        BVC  $2919
2988: 97 23        SAX  $23,Y
298A: 73 52        RRA  ($52),Y
298C: 39 31 75     AND  $7531,Y
298F: 95 27        STA  $27,X
2991: 40           RTI  
2992: 94 32        STY  $32,X
2994: 35 59        AND  $59,X
2996: 37 91        RLA  $91,X
2998: 25 52        AND  $52
299A: 79 52 53     ADC  $5352,Y
299D: 92           JAM  
299E: 29 75        AND  #$75
29A0: 35 27        AND  $27,X
29A2: 71 A3        ADC  ($A3),Y
29A4: 2A           ROL  A
29A5: 53 57        SRE  ($57),Y
29A7: 02           JAM  
29A8: 04 13        NOP  $13
29AA: 48           PHA  
29AB: 73 5A        RRA  ($5A),Y
29AD: 21 73        AND  ($73,X)
29AF: A2 97        LDX  #$97
29B1: 01 81        ORA  ($81,X)
29B3: 27 84        RLA  $84
29B5: A3 52        LAX  ($52,X)
29B7: 72           JAM  
29B8: 5A           NOP  
29B9: 13 3A        SLO  ($3A),Y
29BB: 72           JAM  
29BC: 74 91        NOP  $91,X
29BE: 8A           TXA  
29BF: 20 85 37     JSR  $3785
29C2: A5 82        LDA  $82
29C4: 24 81        BIT  $81
29C6: 59 7A 73     EOR  $737A,Y
29C9: 20 29 53     JSR  $5329
29CC: A4 71        LDY  $71
29CE: A2 07        LDX  #$07
29D0: A7 82        LAX  $82
29D2: 3A           NOP  
29D3: 18           CLC  
29D4: 45 72        EOR  $72
29D6: 35 A7        AND  $A7,X
29D8: 15 87        ORA  $87,X
29DA: 57 83        SRE  $83,X
29DC: 10 13        BPL  $29F1
29DE: 7A           NOP  
29DF: A2 87        LDX  #$87
29E1: 4A           LSR  A
29E2: 40           RTI  
29E3: 15 38        ORA  $38,X
29E5: 72           JAM  
29E6: 42           JAM  
29E7: 53 78        SRE  ($78),Y
29E9: 2A           ROL  A
29EA: 57 82        SRE  $82,X
29EC: 23 A1        RLA  ($A1,X)
29EE: 70 A4        BVS  $2994
29F0: A2 2A        LDX  #$2A
29F2: A2 57        LDX  #$57
29F4: 89 A1        NOP  #$A1
29F6: 82 83        NOP  #$83
29F8: 28           PLP  
29F9: 7A           NOP  
29FA: 58           CLI  
29FB: 22           JAM  
29FC: 78           SEI  
29FD: A1 58        LDA  ($58,X)
29FF: 22           JAM  
2A00: 8A           TXA  
2A01: A7 00        LAX  $00
2A03: 20 00 03     JSR  $0300
2A06: 00           BRK  
2A07: 04 03        NOP  $03
2A09: 02           JAM  
2A0A: 20 03 00     JSR  $0003
2A0D: 04 00        NOP  $00
2A0F: 02           JAM  
2A10: 00           BRK  
2A11: 30 00        BMI  $2A13
2A13: 00           BRK  
2A14: 00           BRK  
2A15: 01 01        ORA  ($01,X)
2A17: 01 00        ORA  ($00,X)
2A19: 01 01        ORA  ($01,X)
2A1B: B7 0B        LAX  $0B,Y
2A1D: 00           BRK  
2A1E: 01 00        ORA  ($00,X)
2A20: 0C 01 01     NOP  $0101
2A23: 01 B7        ORA  ($B7,X)
2A25: 06 00        ASL  $00
2A27: 40           RTI  
2A28: 00           BRK  
2A29: 40           RTI  
2A2A: B7 06        LAX  $06,Y
2A2C: 80 B7        NOP  #$B7
2A2E: 06 90        ASL  $90
2A30: 20 1C 18     JSR  $181C
2A33: 14 10        NOP  $10,X
2A35: 0C 08 06     NOP  $0608
2A38: 00           BRK  
2A39: 00           BRK  
2A3A: 00           BRK  
2A3B: 05 09        ORA  $09
2A3D: 08           PHP  
2A3E: 00           BRK  
2A3F: 09 04        ORA  #$04
2A41: 04 04        NOP  $04
2A43: 00           BRK  
2A44: 00           BRK  
2A45: 01 02        ORA  ($02,X)
2A47: 03 04        SLO  ($04,X)
2A49: 05 05        ORA  $05
2A4B: B7 04        LAX  $04,Y
2A4D: 00           BRK  
2A4E: 32           JAM  
2A4F: 64 96        NOP  $96
2A51: C8           INY  
2A52: FA           NOP  
2A53: 2C 5E 90     BIT  $905E
2A56: C2 F4        NOP  #$F4
2A58: 26 58        ROL  $58
2A5A: 8A           TXA  
2A5B: BC EE 20     LDY  $20EE,X
2A5E: 52           JAM  
2A5F: 84 B6        STY  $B6
2A61: E8           INX  
2A62: 1A           NOP  
2A63: 4C 7E B0     JMP  $B07E
2A66: E2 14        NOP  #$14
2A68: 46 78        LSR  $78
2A6A: AA           TAX  
2A6B: DC 0E 40     NOP  $400E,X
2A6E: 72           JAM  
2A6F: A4 D6        LDY  $D6
2A71: 08           PHP  
2A72: 3A           NOP  
2A73: 6C 9E D0     JMP  ($D09E)
2A76: 02           JAM  
2A77: 34 66        NOP  $66,X
2A79: 98           TYA  
2A7A: CA           DEX  
2A7B: FC 2E 60     NOP  $602E,X
2A7E: 92           JAM  
2A7F: C4 F6        CPY  $F6
2A81: 28           PLP  
2A82: 5A           NOP  
2A83: 8C BE F0     STY  $F0BE
2A86: 22           JAM  
2A87: 54 86        NOP  $86,X
2A89: B8           CLV  
2A8A: EA           NOP  
2A8B: 1C 4E 80     NOP  $804E,X
2A8E: B2           JAM  
2A8F: E4 16        CPX  $16
2A91: 48           PHA  
2A92: 7A           NOP  
2A93: AC DE 10     LDY  $10DE
2A96: 42           JAM  
2A97: 74 A6        NOP  $A6,X
2A99: D8           CLD  
2A9A: 0A           ASL  A
2A9B: 3C 6E A0     NOP  $A06E,X
2A9E: D2           JAM  
2A9F: 04 36        NOP  $36
2AA1: 68           PLA  
2AA2: 9A           TXS  
2AA3: CC FE 30     CPY  $30FE
2AA6: 62           JAM  
2AA7: 94 C6        STY  $C6,X
2AA9: F8           SED  
2AAA: 2A           ROL  A
2AAB: 5C 8E C0     NOP  $C08E,X
2AAE: F2           JAM  
2AAF: 24 56        BIT  $56
2AB1: 88           DEY  
2AB2: BA           TSX  
2AB3: EC 1E 50     CPX  $501E
2AB6: 82 B4        NOP  #$B4
2AB8: E6 18        INC  $18
2ABA: 4A           LSR  A
2ABB: 7C AE B7     NOP  $B7AE,X
2ABE: 06 00        ASL  $00
2AC0: B7 05        LAX  $05,Y
2AC2: 01 B7        ORA  ($B7,X)
2AC4: 05 02        ORA  $02
2AC6: B7 05        LAX  $05,Y
2AC8: 03 B7        SLO  ($B7,X)
2ACA: 05 04        ORA  $04
2ACC: B7 05        LAX  $05,Y
2ACE: 05 B7        ORA  $B7
2AD0: 05 06        ORA  $06
2AD2: B7 05        LAX  $05,Y
2AD4: 07 B7        SLO  $B7
2AD6: 06 08        ASL  $08
2AD8: B7 05        LAX  $05,Y
2ADA: 09 B7        ORA  #$B7
2ADC: 05 0A        ORA  $0A
2ADE: B7 05        LAX  $05,Y
2AE0: 0B B7        ANC  #$B7
2AE2: 05 0C        ORA  $0C
2AE4: B7 05        LAX  $05,Y
2AE6: 0D B7 05     ORA  $05B7
2AE9: 0E B7 05     ASL  $05B7
2AEC: 0F B7 06     SLO  $06B7
2AEF: 10 B7        BPL  $2AA8
2AF1: 05 11        ORA  $11
2AF3: B7 05        LAX  $05,Y
2AF5: 12           JAM  
2AF6: B7 05        LAX  $05,Y
2AF8: 13 B7        SLO  ($B7),Y
2AFA: 05 14        ORA  $14
2AFC: B7 04        LAX  $04,Y
2AFE: 15 00        ORA  $00,X
2B00: 03 06        SLO  ($06,X)
2B02: 09 0C        ORA  #$0C
2B04: 0F 12 15     SLO  $1512
2B07: 18           CLC  
2B08: 1B 1E 21     SLO  $211E,Y
2B0B: 24 27        BIT  $27
2B0D: 2A           ROL  A
2B0E: 2D 30 33     AND  $3330
2B11: 36 39        ROL  $39,X
2B13: 3C 3F 42     NOP  $423F,X
2B16: 45 48        EOR  $48
2B18: 4B 4E        ALR  #$4E
2B1A: 51 54        EOR  ($54),Y
2B1C: 57 5A        SRE  $5A,X
2B1E: 5D 60 63     EOR  $6360,X
2B21: 66 69        ROR  $69
2B23: 6C 6F 72     JMP  ($726F)
2B26: 75 78        ADC  $78,X
2B28: 7B 7E 81     RRA  $817E,Y
2B2B: 84 87        STY  $87
2B2D: 8A           TXA  
2B2E: 8D 90 93     STA  $9390
2B31: 96 99        STX  $99,Y
2B33: 9C 9F A2     SHY  $A29F,X
2B36: A5 A8        LDA  $A8
2B38: AB AE        LAX  #$AE
2B3A: B1 B4        LDA  ($B4),Y
2B3C: B7 01        LAX  $01,Y
2B3E: B7 BA        LAX  $BA,Y
2B40: BD C0 C3     LDA  $C3C0,X
2B43: C6 C9        DEC  $C9
2B45: CC CF D2     CPY  $D2CF
2B48: D5 D8        CMP  $D8,X
2B4A: DB DE E1     DCP  $E1DE,Y
2B4D: E4 E7        CPX  $E7
2B4F: EA           NOP  
2B50: ED F0 F3     SBC  $F3F0
2B53: F6 F9        DEC  $F9,X
2B55: FC FF 02     NOP  $02FF,X
2B58: 05 08        ORA  $08
2B5A: 0B 0E        ANC  #$0E
2B5C: 11 14        ORA  ($14),Y
2B5E: 17 1A        SLO  $1A,X
2B60: 1D 20 23     ORA  $2320,X
2B63: 26 29        ROL  $29
2B65: 2C 2F 32     BIT  $322F
2B68: 35 38        AND  $38,X
2B6A: 3B 3E 41     RLA  $413E,Y
2B6D: 44 47        NOP  $47
2B6F: 4A           LSR  A
2B70: 4D B7 56     EOR  $56B7
2B73: 00           BRK  
2B74: B7 1E        LAX  $1E,Y
2B76: 01 00        ORA  ($00,X)
2B78: 01 00        ORA  ($00,X)
2B7A: 00           BRK  
2B7B: 01 01        ORA  ($01,X)
2B7D: 01 69        ORA  ($69,X)
2B7F: 0F 97 5F     SLO  $5F97
2B82: 07 A1        SLO  $A1
2B84: 55 00        EOR  $00,X
2B86: AB 4B        LAX  #$4B
2B88: F9 B5 41     SBC  $41B5,Y
2B8B: F1 BF        SBC  ($BF),Y
2B8D: B7 04        LAX  $04,Y
2B8F: 00           BRK  
2B90: 3D C3 0A     AND  $0AC3,X
2B93: F6 41        DEC  $41,X
2B95: BF 02 FE     LAX  $FE02,Y
2B98: 29 D7        AND  #$D7
2B9A: 01 FF        ORA  ($FF,X)
2B9C: 54 AC        NOP  $AC,X
2B9E: 40           RTI  
2B9F: C0 55        CPY  #$55
2BA1: AB B7        LAX  #$B7
2BA3: 06 04        ASL  $04
2BA5: 4A           LSR  A
2BA6: 4A           LSR  A
2BA7: 2D 2D 27     AND  $272D
2BAA: 27 00        RLA  $00
2BAC: 00           BRK  
2BAD: 01 01        ORA  ($01,X)
2BAF: 63 63        RRA  ($63,X)
2BB1: 01 01        ORA  ($01,X)
2BB3: B7 08        LAX  $08,Y
2BB5: 00           BRK  
2BB6: 02           JAM  
2BB7: 04 00        NOP  $00
2BB9: 00           BRK  
2BBA: 00           BRK  
2BBB: 7A           NOP  
2BBC: 34 9A        NOP  $9A,X
2BBE: 34 8A        NOP  $8A,X
2BC0: 34 00        NOP  $00,X
2BC2: 01 02        ORA  ($02,X)
2BC4: 03 04        SLO  ($04,X)
2BC6: 05 06        ORA  $06
2BC8: 07 08        SLO  $08
2BCA: 09 0A        ORA  #$0A
2BCC: 0B 00        ANC  #$00
2BCE: 01 02        ORA  ($02,X)
2BD0: 03 0C        SLO  ($0C,X)
2BD2: 0D 0E 0F     ORA  $0F0E
2BD5: 10 11        BPL  $2BE8
2BD7: 0C 0D 0E     NOP  $0E0D
2BDA: 0F 10 11     SLO  $1110
2BDD: 0C 0D 0E     NOP  $0E0D
2BE0: 0F 12 13     SLO  $1312
2BE3: 14 15        NOP  $15,X
2BE5: 12           JAM  
2BE6: 13 14        SLO  ($14),Y
2BE8: 15 12        ORA  $12,X
2BEA: 13 14        SLO  ($14),Y
2BEC: 15 12        ORA  $12,X
2BEE: 13 14        SLO  ($14),Y
2BF0: 15 D0        ORA  $D0,X
2BF2: 34 D0        NOP  $D0,X
2BF4: 34 34        NOP  $34,X
2BF6: 35 98        AND  $98,X
2BF8: 35 FC        AND  $FC,X
2BFA: 35 60        AND  $60,X
2BFC: 36 C4        ROL  $C4,X
2BFE: 36 28        ROL  $28,X
2C00: 37 8D        RLA  $8D,X
2C02: 37 F1        RLA  $F1,X
2C04: 37 55        RLA  $55,X
2C06: 38           SEC  
2C07: 00           BRK  
2C08: 01 02        ORA  ($02,X)
2C0A: 03 04        SLO  ($04,X)
2C0C: 05 06        ORA  $06
2C0E: 07 FF        SLO  $FF
2C10: FF FE FD     ISB  $FDFE,X
2C13: FC FB FA     NOP  $FAFB,X
2C16: F9 B7 5A     SBC  $5AB7,Y
2C19: 00           BRK  
2C1A: 01 00        ORA  ($00,X)
2C1C: 01 00        ORA  ($00,X)
2C1E: 01 01        ORA  ($01,X)
2C20: 01 02        ORA  ($02,X)
2C22: 03 04        SLO  ($04,X)
2C24: F0 F0        BEQ  $2C16
2C26: F0 D0        BEQ  $2BF8
2C28: C0 C0        CPY  #$C0
2C2A: B0 C0        BCS  $2BEC
2C2C: B0 C0        BCS  $2BEE
2C2E: B0 90        BCS  $2BC0
2C30: B0 90        BCS  $2BC2
2C32: B0 B7        BCS  $2BEB
2C34: 06 90        ASL  $90
2C36: 00           BRK  
2C37: 90 00        BCC  $2C39
2C39: 90 00        BCC  $2C3B
2C3B: 00           BRK  
2C3C: 90 B7        BCC  $2BF5
2C3E: 33 00        RLA  ($00),Y
2C40: 90 B7        BCC  $2BF9
2C42: 05 00        ORA  $00
2C44: 90 00        BCC  $2C46
2C46: 90 00        BCC  $2C48
2C48: 90 01        BCC  $2C4B
2C4A: 90 91        BCC  $2BDD
2C4C: 90 91        BCC  $2BDF
2C4E: 91 91        STA  ($91),Y
2C50: 92           JAM  
2C51: 93 94        SHA  ($94),Y
2C53: 0F 0F 0F     SLO  $0F0F
2C56: 0D 0D 0D     ORA  $0D0D
2C59: 0B 0C        ANC  #$0C
2C5B: 0C 0C 0B     NOP  $0B0C
2C5E: 0C 0B 0B     NOP  $0B0B
2C61: 09 0A        ORA  #$0A
2C63: 0A           ASL  A
2C64: B7 07        LAX  $07,Y
2C66: 09 00        ORA  #$00
2C68: 09 B7        ORA  #$B7
2C6A: 40           RTI  
2C6B: 00           BRK  
2C6C: 01 00        ORA  ($00,X)
2C6E: 01 00        ORA  ($00,X)
2C70: 01 01        ORA  ($01,X)
2C72: 01 02        ORA  ($02,X)
2C74: 03 04        SLO  ($04,X)
2C76: FF FE FD     ISB  $FDFE,X
2C79: EB EC        SBC  #$EC
2C7B: CB DA        SBX  #$DA
2C7D: CA           DEX  
2C7E: CA           DEX  
2C7F: AA           TAX  
2C80: B9 A9 A9     LDA  $A9A9,Y
2C83: AA           TAX  
2C84: A9 90        LDA  #$90
2C86: A9 99        LDA  #$99
2C88: 99 90 99     STA  $9990,Y
2C8B: 00           BRK  
2C8C: 99 90 B7     STA  $B790,Y
2C8F: 3C 00 10     NOP  $1000,X
2C92: 00           BRK  
2C93: 11 00        ORA  ($00),Y
2C95: 10 00        BPL  $2C97
2C97: 11 10        ORA  ($10),Y
2C99: 11 10        ORA  ($10),Y
2C9B: 21 21        AND  ($21,X)
2C9D: 21 32        AND  ($32,X)
2C9F: 43 44        SRE  ($44,X)
2CA1: B7 31        LAX  $31,Y
2CA3: 00           BRK  
2CA4: 09 0F        ORA  #$0F
2CA6: 0D 0C 0B     ORA  $0B0C
2CA9: 0B 0A        ANC  #$0A
2CAB: 0B 09        ANC  #$09
2CAD: 0A           ASL  A
2CAE: 0A           ASL  A
2CAF: 09 B7        ORA  #$B7
2CB1: 1D 00 01     ORA  $0100,X
2CB4: 00           BRK  
2CB5: 01 00        ORA  ($00,X)
2CB7: 01 01        ORA  ($01,X)
2CB9: 01 02        ORA  ($02,X)
2CBB: 03 04        SLO  ($04,X)
2CBD: F3 D1        ISB  ($D1),Y
2CBF: B1 A1        LDA  ($A1),Y
2CC1: A1 A1        LDA  ($A1,X)
2CC3: A0 A1        LDY  #$A1
2CC5: 90 B1        BCC  $2C78
2CC7: 90 90        BCC  $2C59
2CC9: 90 91        BCC  $2C5C
2CCB: 90 90        BCC  $2C5D
2CCD: 90 91        BCC  $2C60
2CCF: 90 90        BCC  $2C61
2CD1: 00           BRK  
2CD2: 90 90        BCC  $2C64
2CD4: 00           BRK  
2CD5: 90 00        BCC  $2CD7
2CD7: 90 00        BCC  $2CD9
2CD9: 90 00        BCC  $2CDB
2CDB: 90 00        BCC  $2CDD
2CDD: 99 00 00     STA  $0000,Y
2CE0: 90 09        BCC  $2CEB
2CE2: 00           BRK  
2CE3: 00           BRK  
2CE4: 00           BRK  
2CE5: 99 00 09     STA  $0900,Y
2CE8: 00           BRK  
2CE9: B7 05        LAX  $05,Y
2CEB: 09 0B        ORA  #$0B
2CED: B7 32        LAX  $32,Y
2CEF: 00           BRK  
2CF0: 01 01        ORA  ($01,X)
2CF2: 01 00        ORA  ($00,X)
2CF4: 01 00        ORA  ($00,X)
2CF6: 01 00        ORA  ($00,X)
2CF8: 00           BRK  
2CF9: 01 B7        ORA  ($B7,X)
2CFB: 04 00        NOP  $00
2CFD: 01 B7        ORA  ($B7,X)
2CFF: 04 00        NOP  $00
2D01: 01 B7        ORA  ($B7,X)
2D03: 08           PHP  
2D04: 00           BRK  
2D05: 01 B7        ORA  ($B7,X)
2D07: 14 00        NOP  $00,X
2D09: 01 09        ORA  ($09,X)
2D0B: B7 14        LAX  $14,Y
2D0D: 00           BRK  
2D0E: 09 B7        ORA  #$B7
2D10: 08           PHP  
2D11: 00           BRK  
2D12: 09 B7        ORA  #$B7
2D14: 04 00        NOP  $00
2D16: 09 B7        ORA  #$B7
2D18: 04 00        NOP  $00
2D1A: 09 00        ORA  #$00
2D1C: 00           BRK  
2D1D: 09 00        ORA  #$00
2D1F: 09 00        ORA  #$00
2D21: 09 09        ORA  #$09
2D23: 09 00        ORA  #$00
2D25: FA           NOP  
2D26: F9 D9 C9     SBC  $C9D9,Y
2D29: BA           TSX  
2D2A: B9 B9 B9     LDA  $B9B9,Y
2D2D: BA           TSX  
2D2E: A9 A9        LDA  #$A9
2D30: A9 AA        LDA  #$AA
2D32: A9 A9        LDA  #$A9
2D34: A9 9A        LDA  #$9A
2D36: A9 99        LDA  #$99
2D38: A9 9A        LDA  #$9A
2D3A: 99 A9 99     STA  $99A9,Y
2D3D: 9A           TXS  
2D3E: 99 99 99     STA  $9999,Y
2D41: AA           TAX  
2D42: 99 99 09     STA  $0999,Y
2D45: 9A           TXS  
2D46: 99 99 99     STA  $9999,Y
2D49: 9A           TXS  
2D4A: 99 09 99     STA  $9909,Y
2D4D: 9A           TXS  
2D4E: 09 99        ORA  #$99
2D50: 99 0A 99     STA  $990A,Y
2D53: 99 09 9A     STA  $9A09,Y
2D56: 09 99        ORA  #$99
2D58: 09 9A        ORA  #$9A
2D5A: 09 09        ORA  #$09
2D5C: 99 0A 99     STA  $990A,Y
2D5F: 09 09        ORA  #$09
2D61: 9A           TXS  
2D62: 09 09        ORA  #$09
2D64: 09 9A        ORA  #$9A
2D66: 09 09        ORA  #$09
2D68: 09 9A        ORA  #$9A
2D6A: 09 09        ORA  #$09
2D6C: 09 0A        ORA  #$0A
2D6E: 09 09        ORA  #$09
2D70: 09 0A        ORA  #$0A
2D72: 09 09        ORA  #$09
2D74: 09 B7        ORA  #$B7
2D76: 14 00        NOP  $00,X
2D78: F1 C1        SBC  ($C1),Y
2D7A: C1 B0        CMP  ($B0,X)
2D7C: A1 A0        LDA  ($A0,X)
2D7E: A1 A0        LDA  ($A0,X)
2D80: A0 91        LDY  #$91
2D82: A0 90        LDY  #$90
2D84: 90 A0        BCC  $2D26
2D86: 91 B7        STA  ($B7),Y
2D88: 04 90        NOP  $90
2D8A: A1 00        LDA  ($00,X)
2D8C: B7 07        LAX  $07,Y
2D8E: 90 01        BCC  $2D91
2D90: 90 90        BCC  $2D22
2D92: 00           BRK  
2D93: 90 90        BCC  $2D25
2D95: 00           BRK  
2D96: 90 90        BCC  $2D28
2D98: 00           BRK  
2D99: 90 90        BCC  $2D2B
2D9B: 00           BRK  
2D9C: 90 00        BCC  $2D9E
2D9E: 90 00        BCC  $2DA0
2DA0: 90 00        BCC  $2DA2
2DA2: 90 00        BCC  $2DA4
2DA4: 01 99        ORA  ($99,X)
2DA6: 00           BRK  
2DA7: 90 00        BCC  $2DA9
2DA9: 00           BRK  
2DAA: 90 00        BCC  $2DAC
2DAC: 90 00        BCC  $2DAE
2DAE: 00           BRK  
2DAF: 90 00        BCC  $2DB1
2DB1: 00           BRK  
2DB2: 00           BRK  
2DB3: 90 00        BCC  $2DB5
2DB5: 00           BRK  
2DB6: 90 00        BCC  $2DB8
2DB8: 00           BRK  
2DB9: 00           BRK  
2DBA: 99 B7 05     STA  $05B7,Y
2DBD: 00           BRK  
2DBE: 90 00        BCC  $2DC0
2DC0: 00           BRK  
2DC1: 09 00        ORA  #$00
2DC3: 00           BRK  
2DC4: 90 00        BCC  $2DC6
2DC6: 09 B7        ORA  #$B7
2DC8: 04 00        NOP  $00
2DCA: 09 00        ORA  #$00
2DCC: 00           BRK  
2DCD: 09 00        ORA  #$00
2DCF: 09 09        ORA  #$09
2DD1: 09 0A        ORA  #$0A
2DD3: 0B F4        ANC  #$F4
2DD5: D3 D1        DCP  ($D1),Y
2DD7: C1 B1        CMP  ($B1,X)
2DD9: B1 A1        LDA  ($A1),Y
2DDB: B1 A1        LDA  ($A1),Y
2DDD: A1 A0        LDA  ($A0,X)
2DDF: A1 A0        LDA  ($A0,X)
2DE1: A1 90        LDA  ($90,X)
2DE3: A1 90        LDA  ($90,X)
2DE5: A1 90        LDA  ($90,X)
2DE7: A1 90        LDA  ($90,X)
2DE9: 90 91        BCC  $2D7C
2DEB: 90 A0        BCC  $2D8D
2DED: 90 91        BCC  $2D80
2DEF: 90 90        BCC  $2D81
2DF1: 90 91        BCC  $2D84
2DF3: 90 90        BCC  $2D85
2DF5: 90 00        BCC  $2DF7
2DF7: 91 B7        STA  ($B7),Y
2DF9: 04 90        NOP  $90
2DFB: 00           BRK  
2DFC: 90 90        BCC  $2D8E
2DFE: 00           BRK  
2DFF: 90 90        BCC  $2D91
2E01: 00           BRK  
2E02: 90 90        BCC  $2D94
2E04: 01 99        ORA  ($99,X)
2E06: 00           BRK  
2E07: 90 00        BCC  $2E09
2E09: 90 00        BCC  $2E0B
2E0B: 90 00        BCC  $2E0D
2E0D: 90 00        BCC  $2E0F
2E0F: 90 00        BCC  $2E11
2E11: 00           BRK  
2E12: 90 09        BCC  $2E1D
2E14: 90 00        BCC  $2E16
2E16: 00           BRK  
2E17: 90 09        BCC  $2E22
2E19: 00           BRK  
2E1A: 00           BRK  
2E1B: 90 09        BCC  $2E26
2E1D: 00           BRK  
2E1E: 90 00        BCC  $2E20
2E20: 09 00        ORA  #$00
2E22: 00           BRK  
2E23: 99 00 09     STA  $0900,Y
2E26: 00           BRK  
2E27: 09 00        ORA  #$00
2E29: 09 00        ORA  #$00
2E2B: B7 05        LAX  $05,Y
2E2D: 09 0B        ORA  #$0B
2E2F: B7 06        LAX  $06,Y
2E31: 09 B7        ORA  #$B7
2E33: 24 00        BIT  $00
2E35: 01 01        ORA  ($01,X)
2E37: 02           JAM  
2E38: 09 01        ORA  #$01
2E3A: 02           JAM  
2E3B: 01 02        ORA  ($02,X)
2E3D: 01 01        ORA  ($01,X)
2E3F: 02           JAM  
2E40: 09 B7        ORA  #$B7
2E42: 0C 00 14     NOP  $1400
2E45: 1A           NOP  
2E46: 1C 28 1A     NOP  $1A28,X
2E49: 13 18        SLO  ($18),Y
2E4B: 20 18 18     JSR  $1818
2E4E: 20 28 51     JSR  $5128
2E51: 39 79 39     AND  $3979,Y
2E54: C7 39        DCP  $39
2E56: 3D 3B 89     AND  $893B,X
2E59: 3A           NOP  
2E5A: 63 3A        RRA  ($3A,X)
2E5C: 1B 3A DD     SLO  $DD3A,Y
2E5F: 3A           NOP  
2E60: 4B 3A        ALR  #$3A
2E62: 1B 3A DD     SLO  $DD3A,Y
2E65: 3A           NOP  
2E66: B5 3B        LDA  $3B,X
2E68: 1D 3B 93     ORA  $933B,X
2E6B: 39 E3 39     AND  $39E3,Y
2E6E: 65 3B        ADC  $3B
2E70: A3 3A        LAX  ($3A,X)
2E72: 1D 3B 1D     ORA  $1D3B,X
2E75: 3B BD 3A     RLA  $3ABD,Y
2E78: 1D 3B 1D     ORA  $1D3B,X
2E7B: 3B BD 3A     RLA  $3ABD,Y
2E7E: DD 3B 65     CMP  $653B,X
2E81: 39 AD 39     AND  $39AD,Y
2E84: FF 39 8D     ISB  $8D39,X
2E87: 3B AD 39     RLA  $39AD,Y
2E8A: 76 3A        ROR  $3A,X
2E8C: 33 3A        RLA  ($3A),Y
2E8E: FD 3A 33     SBC  $333A,X
2E91: 3A           NOP  
2E92: 33 3A        RLA  ($3A),Y
2E94: FD 3A 8D     SBC  $8D3A,X
2E97: 3B 02 02     RLA  $0202,Y
2E9A: 03 03        SLO  ($03,X)
2E9C: 04 04        NOP  $04
2E9E: 05 05        ORA  $05
2EA0: 00           BRK  
2EA1: B7 04        LAX  $04,Y
2EA3: 01 B7        ORA  ($B7,X)
2EA5: 04 02        NOP  $02
2EA7: 03 03        SLO  ($03,X)
2EA9: 04 04        NOP  $04
2EAB: 05 05        ORA  $05
2EAD: 06 06        ASL  $06
2EAF: 05 04        ORA  $04
2EB1: 03 80        SLO  ($80,X)
2EB3: 81 82        STA  ($82,X)
2EB5: 83 84        SAX  ($84,X)
2EB7: 85 86        STA  $86
2EB9: 87 88        SAX  $88
2EBB: 89 8A        NOP  #$8A
2EBD: 8B 8C        ANE  #$8C
2EBF: 8D 8E B7     STA  $B78E
2EC2: 05 8F        ORA  $8F
2EC4: 00           BRK  
2EC5: 0E 10 14     ASL  $1410
2EC8: 19 21 0E     ORA  $0E21,Y
2ECB: 10 14        BPL  $2EE1
2ECD: 19 21 0E     ORA  $0E21,Y
2ED0: 10 14        BPL  $2EE6
2ED2: 19 21 0E     ORA  $0E21,Y
2ED5: 10 14        BPL  $2EEB
2ED7: 19 21 0E     ORA  $0E21,Y
2EDA: 10 14        BPL  $2EF0
2EDC: 19 21 00     ORA  $0021,Y
2EDF: 7B EA 3F     RRA  $3FEA,Y
2EE2: 3F 83 7B     RLA  $7B83,X
2EE5: EA           NOP  
2EE6: 3F 3F 83     RLA  $833F,X
2EE9: 7B EA 3F     RRA  $3FEA,Y
2EEC: 3F 83 7B     RLA  $7B83,X
2EEF: EA           NOP  
2EF0: 3F 3F 83     RLA  $833F,X
2EF3: 7B EA 3F     RRA  $3FEA,Y
2EF6: 3F 83 20     RLA  $2083,X
2EF9: 21 21        AND  ($21,X)
2EFB: 22           JAM  
2EFC: 22           JAM  
2EFD: 23 23        RLA  ($23,X)
2EFF: 24 24        BIT  $24
2F01: 25 25        AND  $25
2F03: 26 26        ROL  $26
2F05: 27 27        RLA  $27
2F07: 28           PLP  
2F08: 28           PLP  
2F09: 29 29        AND  #$29
2F0B: 2A           ROL  A
2F0C: 2A           ROL  A
2F0D: 2B 2B        ANC  #$2B
2F0F: 2C 2C 2D     BIT  $2D2C
2F12: 00           BRK  
2F13: 02           JAM  
2F14: 02           JAM  
2F15: 02           JAM  
2F16: 03 03        SLO  ($03,X)
2F18: 04 B7        NOP  $B7
2F1A: 04 02        NOP  $02
2F1C: 03 03        SLO  ($03,X)
2F1E: 04 B7        NOP  $B7
2F20: 04 02        NOP  $02
2F22: 03 03        SLO  ($03,X)
2F24: 04 B7        NOP  $B7
2F26: 04 02        NOP  $02
2F28: 03 03        SLO  ($03,X)
2F2A: 04 00        NOP  $00
2F2C: 40           RTI  
2F2D: 80 C0        NOP  #$C0
2F2F: 00           BRK  
2F30: 80 00        NOP  #$00
2F32: 00           BRK  
2F33: 40           RTI  
2F34: 80 C0        NOP  #$C0
2F36: 00           BRK  
2F37: 80 00        NOP  #$00
2F39: 00           BRK  
2F3A: 40           RTI  
2F3B: 80 C0        NOP  #$C0
2F3D: 00           BRK  
2F3E: 80 00        NOP  #$00
2F40: 00           BRK  
2F41: 40           RTI  
2F42: 80 C0        NOP  #$C0
2F44: 00           BRK  
2F45: 80 00        NOP  #$00
2F47: 80 81        NOP  #$81
2F49: 81 82        STA  ($82,X)
2F4B: 83 84        SAX  ($84,X)
2F4D: 85 86        STA  $86
2F4F: 86 87        STX  $87
2F51: 88           DEY  
2F52: 89 8A        NOP  #$8A
2F54: 8B 8C        ANE  #$8C
2F56: 8D 8E B7     STA  $B78E
2F59: 0B 8F        ANC  #$8F
2F5B: 00           BRK  
2F5C: B7 17        LAX  $17,Y
2F5E: 06 20        ASL  $20
2F60: 21 22        AND  ($22,X)
2F62: 23 24        RLA  ($24,X)
2F64: 25 26        AND  $26
2F66: 27 28        RLA  $28
2F68: 28           PLP  
2F69: 29 29        AND  #$29
2F6B: 2A           ROL  A
2F6C: 2A           ROL  A
2F6D: 2B 2B        ANC  #$2B
2F6F: 2C 2C 2D     BIT  $2D2C
2F72: 2D 2E 2E     AND  $2E2E
2F75: 2F 2F 00     RLA  $002F
2F78: B7 17        LAX  $17,Y
2F7A: 04 00        NOP  $00
2F7C: 00           BRK  
2F7D: 01 02        ORA  ($02,X)
2F7F: 03 04        SLO  ($04,X)
2F81: 01 02        ORA  ($02,X)
2F83: 03 04        SLO  ($04,X)
2F85: 01 02        ORA  ($02,X)
2F87: 03 04        SLO  ($04,X)
2F89: 01 02        ORA  ($02,X)
2F8B: 03 04        SLO  ($04,X)
2F8D: 05 80        ORA  $80
2F8F: 81 81        STA  ($81,X)
2F91: 82 82        NOP  #$82
2F93: 83 84        SAX  ($84,X)
2F95: 85 86        STA  $86
2F97: 87 88        SAX  $88
2F99: 89 8A        NOP  #$8A
2F9B: 8B 8C        ANE  #$8C
2F9D: 8D 8E 8F     STA  $8F8E
2FA0: 8F 00 0B     SAX  $0B00
2FA3: 0E 0F 12     ASL  $120F
2FA6: 15 0B        ORA  $0B,X
2FA8: 0E 0F 12     ASL  $120F
2FAB: 15 0B        ORA  $0B,X
2FAD: 0E 0F 12     ASL  $120F
2FB0: 15 0B        ORA  $0B,X
2FB2: 0E 0F 12     ASL  $120F
2FB5: 15 0B        ORA  $0B,X
2FB7: 0E 0F 12     ASL  $120F
2FBA: 15 00        ORA  $00,X
2FBC: CA           DEX  
2FBD: EE 61 12     INC  $1261
2FC0: FA           NOP  
2FC1: CA           DEX  
2FC2: EE 61 12     INC  $1261
2FC5: FA           NOP  
2FC6: CA           DEX  
2FC7: EE 61 12     INC  $1261
2FCA: FA           NOP  
2FCB: CA           DEX  
2FCC: EE 61 12     INC  $1261
2FCF: FA           NOP  
2FD0: CA           DEX  
2FD1: EE 61 12     INC  $1261
2FD4: FA           NOP  
2FD5: 00           BRK  
2FD6: E4 77        CPX  $77
2FD8: 78           SEI  
2FD9: 81 8B        STA  ($8B,X)
2FDB: 98           TYA  
2FDC: 8B 81        ANE  #$81
2FDE: 78           SEI  
2FDF: 77 E4        RRA  $E4,X
2FE1: 9D 07 4C     STA  $4C07,X
2FE4: EA           NOP  
2FE5: 7F C7 A3     RRA  $A3C7,X
2FE8: E2 83        NOP  #$83
2FEA: AB 00        LAX  #$00
2FEC: 97 3F        SAX  $3F,Y
2FEE: 18           CLC  
2FEF: 01 FA        ORA  ($FA,X)
2FF1: 15 3F        ORA  $3F,X
2FF3: 7A           NOP  
2FF4: C6 00        DEC  $00
2FF6: 51 61        EOR  ($61),Y
2FF8: 78           SEI  
2FF9: 9D E3 99     STA  $99E3,X
2FFC: E3 9D        ISB  ($9D,X)
2FFE: 78           SEI  
2FFF: 61 51        ADC  ($51,X)
3001: 46 3E        LSR  $3E
3003: 37 31        RLA  $31,X
3005: 2D 29 26     AND  $2629
3008: 23 21        RLA  ($21,X)
300A: 1D 1C 1A     ORA  $1A1C,X
300D: 19 18 17     ORA  $1718,Y
3010: 15 15        ORA  $15,X
3012: 14 13        NOP  $13,X
3014: 12           JAM  
3015: 80 81        NOP  #$81
3017: 81 81        STA  ($81,X)
3019: 82 82        NOP  #$82
301B: 82 83        NOP  #$83
301D: 83 83        SAX  ($83,X)
301F: 84 84        STY  $84
3021: 84 85        STY  $85
3023: 85 85        STA  $85
3025: 86 86        STX  $86
3027: 86 87        STX  $87
3029: 87 87        SAX  $87
302B: B7 0A        LAX  $0A,Y
302D: 88           DEY  
302E: B7 30        LAX  $30,Y
3030: 00           BRK  
3031: B7 08        LAX  $08,Y
3033: 01 B7        ORA  ($B7,X)
3035: 08           PHP  
3036: 02           JAM  
3037: B7 04        LAX  $04,Y
3039: 03 B7        SLO  ($B7,X)
303B: 04 04        NOP  $04
303D: 00           BRK  
303E: 10 20        BPL  $3060
3040: 30 40        BMI  $3082
3042: 50 60        BVC  $30A4
3044: 70 80        BVS  $2FC6
3046: 90 A0        BCC  $2FE8
3048: B0 C0        BCS  $300A
304A: D0 E0        BNE  $302C
304C: F0 00        BEQ  $304E
304E: 20 40 60     JSR  $6040
3051: 80 A0        NOP  #$A0
3053: C0 E0        CPY  #$E0
3055: 00           BRK  
3056: 20 40 60     JSR  $6040
3059: 80 A0        NOP  #$A0
305B: C0 E0        CPY  #$E0
305D: 00           BRK  
305E: 40           RTI  
305F: 80 C0        NOP  #$C0
3061: 00           BRK  
3062: 40           RTI  
3063: 80 C0        NOP  #$C0
3065: 80 81        NOP  #$81
3067: 81 82        STA  ($82,X)
3069: 82 83        NOP  #$83
306B: 83 84        SAX  ($84,X)
306D: 84 85        STY  $85
306F: 85 86        STA  $86
3071: 86 87        STX  $87
3073: 87 88        SAX  $88
3075: 88           DEY  
3076: 89 89        NOP  #$89
3078: 8A           TXA  
3079: 8A           TXA  
307A: 8B 8B        ANE  #$8B
307C: 8C 8C 8D     STY  $8D8C
307F: 8D 8E 8E     STA  $8E8E
3082: B7 0B        LAX  $0B,Y
3084: 8F B7 18     SAX  $18B7
3087: 00           BRK  
3088: B7 10        LAX  $10,Y
308A: 01 00        ORA  ($00,X)
308C: 10 18        BPL  $30A6
308E: 20 28 30     JSR  $3028
3091: 38           SEC  
3092: 40           RTI  
3093: 48           PHA  
3094: 50 58        BVC  $30EE
3096: 60           RTS  
3097: 68           PLA  
3098: 70 78        BVS  $3112
309A: 80 88        NOP  #$88
309C: 90 98        BCC  $3036
309E: A0 A8        LDY  #$A8
30A0: B0 B8        BCS  $305A
30A2: C0 00        CPY  #$00
30A4: 10 20        BPL  $30C6
30A6: 30 40        BMI  $30E8
30A8: 50 60        BVC  $310A
30AA: 70 80        BVS  $302C
30AC: 90 A0        BCC  $304E
30AE: B0 C0        BCS  $3070
30B0: D0 E0        BNE  $3092
30B2: F0 B7        BEQ  $306B
30B4: 00           BRK  
30B5: EA           NOP  
30B6: B7 00        LAX  $00,Y
30B8: EA           NOP  
30B9: B7 00        LAX  $00,Y
30BB: EA           NOP  
30BC: B7 FB        LAX  $FB,Y
30BE: EA           NOP  
30BF: B7 08        LAX  $08,Y
30C1: 00           BRK  
30C2: 0C 3E 36     NOP  $363E
30C5: 66 7E        ROR  $7E
30C7: C6 C6        DEC  $C6
30C9: 00           BRK  
30CA: FC FE 06     NOP  $06FE,X
30CD: FC C6 FE     NOP  $FEC6,X
30D0: FC 00 7C     NOP  $7C00,X
30D3: FE C6 C0     INC  $C0C6,X
30D6: C6 FE        DEC  $FE
30D8: 7C 00 FC     NOP  $FC00,X
30DB: FE 06 C6     INC  $C606,X
30DE: C6 FE        DEC  $FE
30E0: FC 00 7E     NOP  $7E00,X
30E3: FE C0 FE     INC  $FEC0,X
30E6: C0 FE        CPY  #$FE
30E8: 7E 00 FE     ROR  $FE00,X
30EB: FE 00 FC     INC  $FC00,X
30EE: C0 C0        CPY  #$C0
30F0: C0 00        CPY  #$00
30F2: 7C FE C0     NOP  $C0FE,X
30F5: CE C6 FE     DEC  $FEC6
30F8: 7C 00 C6     NOP  $C600,X
30FB: C6 C6        DEC  $C6
30FD: F6 C6        DEC  $C6,X
30FF: C6 C6        DEC  $C6
3101: 00           BRK  
3102: 7E 7E 18     ROR  $187E,X
3105: 18           CLC  
3106: 18           CLC  
3107: 7E 7E 00     ROR  $007E,X
310A: 7E 7E 0C     ROR  $0C7E,X
310D: CC CC FC     CPY  $FCCC
3110: 78           SEI  
3111: 00           BRK  
3112: CC D8 F0     CPY  $F0D8
3115: F0 D8        BEQ  $30EF
3117: CC C6 00     CPY  $00C6
311A: B7 05        LAX  $05,Y
311C: C0 FE        CPY  #$FE
311E: 7E 00 C6     ROR  $C600,X
3121: EE FE FE     INC  $FEFE
3124: D6 C6        DEC  $C6,X
3126: C6 00        DEC  $00
3128: CC EC FC     CPY  $FCEC
312B: FC DC CC     NOP  $CCDC,X
312E: CC 00 7C     CPY  $7C00
3131: FE C6 C6     INC  $C6C6,X
3134: C6 FE        DEC  $FE
3136: 7C 00 FC     NOP  $FC00,X
3139: FE 06 FC     INC  $FC06,X
313C: C0 C0        CPY  #$C0
313E: C0 00        CPY  #$00
3140: 7C FE C6     NOP  $C6FE,X
3143: C6 C6        DEC  $C6
3145: FE 7B 00     INC  $007B,X
3148: F8           SED  
3149: FE 06 FC     INC  $FC06,X
314C: C6 C6        DEC  $C6
314E: C6 00        DEC  $00
3150: 7E FE C0     ROR  $C0FE,X
3153: 7C 06 FE     NOP  $FE06,X
3156: FC 00 F8     NOP  $F800,X
3159: FC B7 05     NOP  $05B7,X
315C: 0C 00 B7     NOP  $B700
315F: 05 C6        ORA  $C6
3161: FE 7C 00     INC  $007C,X
3164: B7 04        LAX  $04,Y
3166: C6 EE        DEC  $EE
3168: 7C 38 00     NOP  $0038,X
316B: C6 C6        DEC  $C6
316D: D6 FE        DEC  $FE,X
316F: FE EE C6     INC  $C6EE,X
3172: 00           BRK  
3173: C6 EE        DEC  $EE
3175: 7C 38 7C     NOP  $7C38,X
3178: EE C6 00     INC  $00C6
317B: 66 66        ROR  $66
317D: 66 3C        ROR  $3C
317F: 18           CLC  
3180: 18           CLC  
3181: 18           CLC  
3182: 00           BRK  
3183: FE FE 1C     INC  $1CFE,X
3186: 38           SEC  
3187: 70 FE        BVS  $3187
3189: FE 00 C0     INC  $C000,X
318C: F8           SED  
318D: D8           CLD  
318E: FE 18 06     INC  $0618,X
3191: 1E B7 09     ASL  $09B7,X
3194: 00           BRK  
3195: 5A           NOP  
3196: B7 07        LAX  $07,Y
3198: 00           BRK  
3199: AA           TAX  
319A: B7 07        LAX  $07,Y
319C: 00           BRK  
319D: 54 B7        NOP  $B7,X
319F: 0F 00 B7     SLO  $B700
31A2: 04 18        NOP  $18
31A4: 00           BRK  
31A5: 18           CLC  
31A6: 18           CLC  
31A7: 00           BRK  
31A8: 66 66        ROR  $66
31AA: 66 B7        ROR  $B7
31AC: 05 00        ORA  $00
31AE: 3E C0 B7     ROL  $B7C0,X
31B1: 06 00        ASL  $00
31B3: 10 7E        BPL  $3233
31B5: D0 7C        BNE  $3233
31B7: 16 FC        ASL  $FC,X
31B9: 10 00        BPL  $31BB
31BB: 62           JAM  
31BC: D6 DC        DEC  $DC,X
31BE: 7C 76 D6     NOP  $D676,X
31C1: 8C 00 70     STY  $7000
31C4: D8           CLD  
31C5: 73 FE        RRA  ($FE),Y
31C7: CC FE 7B     CPY  $7BFE
31CA: 00           BRK  
31CB: 18           CLC  
31CC: 18           CLC  
31CD: 18           CLC  
31CE: B7 05        LAX  $05,Y
31D0: 00           BRK  
31D1: 18           CLC  
31D2: 30 60        BMI  $3234
31D4: 60           RTS  
31D5: 60           RTS  
31D6: 30 18        BMI  $31F0
31D8: 00           BRK  
31D9: 30 18        BMI  $31F3
31DB: 0C 0C 0C     NOP  $0C0C
31DE: 18           CLC  
31DF: 30 00        BMI  $31E1
31E1: 00           BRK  
31E2: 54 38        NOP  $38,X
31E4: 7C 38 54     NOP  $5438,X
31E7: 00           BRK  
31E8: 00           BRK  
31E9: 00           BRK  
31EA: 30 30        BMI  $321C
31EC: FC 30 30     NOP  $3030,X
31EF: B7 07        LAX  $07,Y
31F1: 00           BRK  
31F2: 30 30        BMI  $3224
31F4: 60           RTS  
31F5: 00           BRK  
31F6: 00           BRK  
31F7: 00           BRK  
31F8: FC B7 09     NOP  $09B7,X
31FB: 00           BRK  
31FC: 30 30        BMI  $322E
31FE: 00           BRK  
31FF: 06 0E        ASL  $0E
3201: 1C 38 70     NOP  $7038,X
3204: E0 C0        CPX  #$C0
3206: 00           BRK  
3207: 7C FE CE     NOP  $CEFE,X
320A: D6 E6        DEC  $E6,X
320C: FE 7C 00     INC  $007C,X
320F: 30 70        BMI  $3281
3211: 30 30        BMI  $3243
3213: 30 FC        BMI  $3211
3215: FC 00 FC     NOP  $FC00,X
3218: FE 0E 3C     INC  $3C0E,X
321B: F0 FE        BEQ  $321B
321D: FE 00 FC     INC  $FC00,X
3220: FE 06 7C     INC  $7C06,X
3223: 06 FE        ASL  $FE
3225: FC 00 C0     NOP  $C000,X
3228: C0 CC        CPY  #$CC
322A: CC FE FE     CPY  $FEFE
322D: 0C 00 FE     NOP  $FE00
3230: FE C0 FC     INC  $FCC0,X
3233: 0E FE FC     ASL  $FCFE
3236: 00           BRK  
3237: 7E FE C0     ROR  $C0FE,X
323A: FC C6 FE     NOP  $FEC6,X
323D: 7C 00 FE     NOP  $FE00,X
3240: FE 0E 1C     INC  $1C0E,X
3243: 38           SEC  
3244: 38           SEC  
3245: 38           SEC  
3246: 00           BRK  
3247: 7C FE C6     NOP  $C6FE,X
324A: 7C C6 FE     NOP  $FEC6,X
324D: 7C 00 7C     NOP  $7C00,X
3250: FE C6 7E     INC  $7EC6,X
3253: 06 FE        ASL  $FE
3255: FC 00 00     NOP  $0000,X
3258: 30 30        BMI  $328A
325A: 00           BRK  
325B: 30 30        BMI  $328D
325D: 00           BRK  
325E: 00           BRK  
325F: 00           BRK  
3260: 18           CLC  
3261: 18           CLC  
3262: 00           BRK  
3263: 18           CLC  
3264: 18           CLC  
3265: 30 00        BMI  $3267
3267: 03 06        SLO  ($06,X)
3269: 0C 18 30     NOP  $3018
326C: 60           RTS  
326D: FF 00 C0     ISB  $C000,X
3270: 60           RTS  
3271: 30 18        BMI  $328B
3273: 0C 06 FF     NOP  $FF06
3276: 00           BRK  
3277: 70 18        BVS  $3291
3279: 0C 06 0C     NOP  $0C06
327C: 18           CLC  
327D: 70 00        BVS  $327F
327F: 3C 66 06     NOP  $0666,X
3282: 0C 18 00     NOP  $0018
3285: 18           CLC  
3286: 00           BRK  
3287: 10 D6        BPL  $325F
3289: BA           TSX  
328A: 44 7A        NOP  $7A
328C: 05 02        ORA  $02
328E: 03 04        SLO  ($04,X)
3290: 35 2E        AND  $2E,X
3292: 91 AF        STA  ($AF),Y
3294: D0 20        BNE  $32B6
3296: E0 1E        CPX  #$1E
3298: B3 BE        LAX  ($BE),Y
329A: B7 04        LAX  $04,Y
329C: 33 3E        RLA  ($3E),Y
329E: 00           BRK  
329F: 00           BRK  
32A0: 39 63 63     AND  $6363,Y
32A3: 63 62        RRA  ($62,X)
32A5: 61 00        ADC  ($00,X)
32A7: 00           BRK  
32A8: E3 16        ISB  ($16,X)
32AA: 36 36        ROL  $36,X
32AC: 36 E3        ROL  $E3,X
32AE: 60           RTS  
32AF: 60           RTS  
32B0: E7 6C        ISB  $6C
32B2: 6F 6C 6C     RRA  $6C6C
32B5: C7 00        DCP  $00
32B7: 00           BRK  
32B8: 8E D8 98     STX  $98D8
32BB: 18           CLC  
32BC: D8           CLD  
32BD: 98           TYA  
32BE: C0 C0        CPY  #$C0
32C0: F1 B7        SBC  ($B7),Y
32C2: 04 CD        NOP  $CD
32C4: 78           SEI  
32C5: 00           BRK  
32C6: 00           BRK  
32C7: 99 B7 04     STA  $04B7,Y
32CA: 9B F3 00     SHS  $00F3,Y
32CD: 00           BRK  
32CE: E3 B7        ISB  ($B7,X)
32D0: 04 36        NOP  $36
32D2: 33 60        RLA  ($60),Y
32D4: 60           RTS  
32D5: E0 B7        CPX  #$B7
32D7: 04 60        NOP  $60
32D9: C0 78        CPY  #$78
32DB: C0 60        CPY  #$60
32DD: 31 19        AND  ($19),Y
32DF: 0D 0D F8     ORA  $F80D
32E2: 00           BRK  
32E3: 01 F3        ORA  ($F3,X)
32E5: B7 04        LAX  $04,Y
32E7: 99 F1 E6     STA  $E6F1,Y
32EA: 86 EF        STX  $EF
32EC: B7 04        LAX  $04,Y
32EE: 86 83        STX  $83
32F0: 00           BRK  
32F1: 00           BRK  
32F2: B6 B7        LDX  $B7,Y
32F4: 04 36        NOP  $36
32F6: 9F 00 00     SHA  $0000,Y
32F9: CF C1 CF     DCP  $CFC1
32FC: D9 D9 8F     CMP  $8FD9,Y
32FF: 00           BRK  
3300: 00           BRK  
3301: 1C B7 04     NOP  $04B7,X
3304: B1 30        LDA  ($30),Y
3306: 00           BRK  
3307: 03 F2        SLO  ($F2,X)
3309: 99 F1 80     STA  $80F1,Y
330C: 98           TYA  
330D: F0 40        BEQ  $334F
330F: 58           CLI  
3310: E8           INX  
3311: 12           JAM  
3312: EA           NOP  
3313: 17 08        SLO  $08,X
3315: 0F 10 D6     SLO  $D610
3318: BA           TSX  
3319: 44 BC        NOP  $BC
331B: 40           RTI  
331C: 80 80        NOP  #$80
331E: 00           BRK  
331F: 78           SEI  
3320: CD CD CD     CMP  $CDCD
3323: F9 C1 C0     SBC  $C0C1,Y
3326: 00           BRK  
3327: E7 8C        ISB  $8C
3329: 8F 8C 8C     SAX  $8C8C
332C: 87 00        SAX  $00
332E: 00           BRK  
332F: 8F D8 8F     SAX  $8FD8
3332: 01 C1        ORA  ($C1,X)
3334: 9F 00 00     SHA  $0000,Y
3337: 1E 33 3E     ASL  $3E33,X
333A: B0 B3        BCS  $32EF
333C: 1E 00 00     ASL  $0000,X
333F: 38           SEC  
3340: B7 05        LAX  $05,Y
3342: 66 00        ROR  $00
3344: 60           RTS  
3345: F9 63 61     SBC  $6163,Y
3348: 60           RTS  
3349: 60           RTS  
334A: 3B 00 00     RLA  $0000,Y
334D: E0 00        CPX  #$00
334F: E0 30        CPX  #$30
3351: 30 E0        BMI  $3333
3353: 00           BRK  
3354: 00           BRK  
3355: 7F FF FF     RRA  $FFFF,X
3358: F8           SED  
3359: F8           SED  
335A: FF FF 00     ISB  $00FF,X
335D: F7 F7        ISB  $F7,X
335F: F7 00        ISB  $00,X
3361: 00           BRK  
3362: FE FF 00     INC  $00FF,X
3365: FC FE FE     NOP  $FEFE,X
3368: B7 04        LAX  $04,Y
336A: 1E 00 3F     ASL  $3F00,X
336D: 7F 7F 78     RRA  $787F,X
3370: 78           SEI  
3371: 7F 7F 00     RRA  $007F,X
3374: FF FF FF     ISB  $FFFF,X
3377: 00           BRK  
3378: 00           BRK  
3379: FF FF 00     ISB  $00FF,X
337C: 80 80        NOP  #$80
337E: 80 00        NOP  #$00
3380: 00           BRK  
3381: 80 80        NOP  #$80
3383: 00           BRK  
3384: 00           BRK  
3385: 03 07        SLO  ($07,X)
3387: 0F 1F 3E     SLO  $3E1F
338A: 7C 00 E3     NOP  $E300,X
338D: B7 06        LAX  $06,Y
338F: F3 00        ISB  ($00),Y
3391: B7 07        LAX  $07,Y
3393: C0 00        CPY  #$00
3395: 3F 3F 3F     RLA  $3F3F,X
3398: B7 05        LAX  $05,Y
339A: 00           BRK  
339B: E3 B7        ISB  ($B7,X)
339D: 06 F3        ASL  $F3
339F: 00           BRK  
33A0: B7 05        LAX  $05,Y
33A2: C0 FF        CPY  #$FF
33A4: FF 00 B7     ISB  $B700,X
33A7: 07 3C        SLO  $3C
33A9: 7F 00 00     RRA  $0000,X
33AC: FF FF FF     ISB  $FFFF,X
33AF: 00           BRK  
33B0: 00           BRK  
33B1: FF 1F 1F     ISB  $1F1F,X
33B4: FF FF FE     ISB  $FEFF,X
33B7: 00           BRK  
33B8: 00           BRK  
33B9: B7 06        LAX  $06,Y
33BB: 1E 00 00     ASL  $0000,X
33BE: 7F 78 78     RRA  $7878,X
33C1: 7F 7F 3F     RRA  $3F7F,X
33C4: 00           BRK  
33C5: 00           BRK  
33C6: FF 00 00     ISB  $0000,X
33C9: FF FF FF     ISB  $FFFF,X
33CC: 00           BRK  
33CD: 00           BRK  
33CE: 80 01        NOP  #$01
33D0: 03 87        SLO  ($87,X)
33D2: 8F 9E 00     SAX  $009E
33D5: 00           BRK  
33D6: F8           SED  
33D7: FF FF 80     ISB  $80FF,X
33DA: B7 04        LAX  $04,Y
33DC: 00           BRK  
33DD: B7 05        LAX  $05,Y
33DF: F3 F1        ISB  ($F1),Y
33E1: 00           BRK  
33E2: 00           BRK  
33E3: C0 C0        CPY  #$C0
33E5: C0 FF        CPY  #$FF
33E7: FF FF B7     ISB  $B7FF,X
33EA: 05 00        ORA  $00
33EC: FC FC FC     NOP  $FCFC,X
33EF: 00           BRK  
33F0: 00           BRK  
33F1: B7 06        LAX  $06,Y
33F3: F3 00        ISB  ($00),Y
33F5: 00           BRK  
33F6: FF B7 05     ISB  $05B7,X
33F9: C0 00        CPY  #$00
33FB: 00           BRK  
33FC: B7 06        LAX  $06,Y
33FE: 3C 00 00     NOP  $0000,X
3401: 00           BRK  
3402: 78           SEI  
3403: B7 04        LAX  $04,Y
3405: CD CC 00     CMP  $00CC
3408: 00           BRK  
3409: F3 B7        ISB  ($B7),Y
340B: 04 9B        NOP  $9B
340D: F1 00        SBC  ($00),Y
340F: 00           BRK  
3410: B7 05        LAX  $05,Y
3412: 6C F8 00     JMP  ($00F8)
3415: 30 31        BMI  $3448
3417: B7 04        LAX  $04,Y
3419: 33 19        RLA  ($19),Y
341B: 00           BRK  
341C: 00           BRK  
341D: E3 30        ISB  ($30,X)
341F: 33 36        RLA  ($36),Y
3421: 36 E3        ROL  $E3,X
3423: 00           BRK  
3424: 00           BRK  
3425: C7 6C        DCP  $6C
3427: EC 6C 6C     CPX  $6C6C
342A: C7 00        DCP  $00
342C: D8           CLD  
342D: C1 B7        CMP  ($B7,X)
342F: 04 DB        NOP  $DB
3431: 9B 00 00     SHS  $0000,Y
3434: E3 36        ISB  ($36,X)
3436: 36 36        ROL  $36,X
3438: 33 30        RLA  ($30),Y
343A: 03 00        SLO  ($00,X)
343C: C0 60        CPY  #$60
343E: 60           RTS  
343F: 60           RTS  
3440: E6 66        INC  $66
3442: C0 B7        CPY  #$B7
3444: 05 00        ORA  $00
3446: 66 66        ROR  $66
3448: B7 0C        LAX  $0C,Y
344A: 00           BRK  
344B: 7E 1F 40     ROR  $401F,X
344E: 01 54        ORA  ($54,X)
3450: 00           BRK  
3451: 00           BRK  
3452: 00           BRK  
3453: 95 2A        STA  $2A,X
3455: 00           BRK  
3456: FF 00 00     ISB  $0000,X
3459: 00           BRK  
345A: 09 F0        ORA  #$F0
345C: 5F 00 A9     SRE  $A900,X
345F: 00           BRK  
3460: 00           BRK  
3461: 00           BRK  
3462: 7E A5 00     ROR  $00A5,X
3465: 1F 40 00     SLO  $0040,X
3468: 00           BRK  
3469: 00           BRK  
346A: 9E 7A 00     SHX  $007A,Y
346D: E9 00        SBC  #$00
346F: 00           BRK  
3470: 00           BRK  
3471: 02           JAM  
3472: 9E 5C 3E     SHX  $3E5C,Y
3475: 40           RTI  
3476: 00           BRK  
3477: 0E 00 9E     ASL  $9E00
347A: 9F 00 97     SHA  $9700,Y
347D: 00           BRK  
347E: 00           BRK  
347F: A5 00        LDA  $00
3481: 78           SEI  
3482: 9E 29 C0     SHX  $C029,Y
3485: 00           BRK  
3486: 7E 00 00     ROR  $0000,X
3489: 02           JAM  
348A: 5C F9 00     NOP  $00F9,X
348D: 00           BRK  
348E: A5 00        LDA  $00
3490: 00           BRK  
3491: E7 25        ISB  $25
3493: C0 00        CPY  #$00
3495: F9 00 00     SBC  $0000,Y
3498: 00           BRK  
3499: 80 EE        NOP  #$EE
349B: 00           BRK  
349C: 3A           NOP  
349D: 40           RTI  
349E: 00           BRK  
349F: 00           BRK  
34A0: 00           BRK  
34A1: 07 70        SLO  $70
34A3: 09 70        ORA  #$70
34A5: B7 04        LAX  $04,Y
34A7: 00           BRK  
34A8: 78           SEI  
34A9: 03 E4        SLO  ($E4,X)
34AB: B7 06        LAX  $06,Y
34AD: 00           BRK  
34AE: 9E B7 06     SHX  $06B7,Y
34B1: 00           BRK  
34B2: 39 40 B7     AND  $B740,Y
34B5: 08           PHP  
34B6: 00           BRK  
34B7: 25 80        AND  $80
34B9: B7 05        LAX  $05,Y
34BB: 00           BRK  
34BC: 05 50        ORA  $50
34BE: B7 05        LAX  $05,Y
34C0: 00           BRK  
34C1: 03 FC        SLO  ($FC,X)
34C3: B7 06        LAX  $06,Y
34C5: 00           BRK  
34C6: AA           TAX  
34C7: B7 06        LAX  $06,Y
34C9: 00           BRK  
34CA: 01 94        ORA  ($94,X)
34CC: B7 07        LAX  $07,Y
34CE: 00           BRK  
34CF: 6C 01 B7     JMP  ($B701)
34D2: 07 00        SLO  $00
34D4: B6 B7        LDX  $B7,Y
34D6: 06 00        ASL  $00
34D8: 2D C0 1B     AND  $1BC0
34DB: B7 05        LAX  $05,Y
34DD: 00           BRK  
34DE: D0 0D        BNE  $34ED
34E0: 60           RTS  
34E1: 0D B7 04     ORA  $04B7
34E4: 00           BRK  
34E5: 02           JAM  
34E6: BB 00 AC     LAS  $AC00,Y
34E9: 01 00        ORA  ($00,X)
34EB: 00           BRK  
34EC: 00           BRK  
34ED: DB 58 03     DCP  $0358,Y
34F0: 00           BRK  
34F1: 6F 00 00     RRA  $0000
34F4: 00           BRK  
34F5: 80 35        NOP  #$35
34F7: 6F 00 00     RRA  $0000
34FA: 5A           NOP  
34FB: 00           BRK  
34FC: 00           BRK  
34FD: 2D B6 68     AND  $68B6
3500: 03 00        SLO  ($00,X)
3502: BD 00 00     LDA  $0000,X
3505: B6 F6        LDX  $F6,Y
3507: 00           BRK  
3508: D6 00        DEC  $00,X
350A: 00           BRK  
350B: 5A           NOP  
350C: 00           BRK  
350D: 80 B6        NOP  #$B6
350F: 35 BC        AND  $BC,X
3511: 01 00        ORA  ($00,X)
3513: B0 00        BCS  $3515
3515: 00           BRK  
3516: B6 AD        LDX  $AD,Y
3518: 00           BRK  
3519: 6B B7        ARR  #$B7
351B: 04 00        NOP  $00
351D: BD 5A 00     LDA  $005A,X
3520: F4 01        NOP  $01,X
3522: 00           BRK  
3523: 00           BRK  
3524: 00           BRK  
3525: 60           RTS  
3526: 0F F5 00     SLO  $00F5
3529: 6A           ROR  A
352A: B7 04        LAX  $04,Y
352C: 00           BRK  
352D: 56 AB        LSR  $AB,X
352F: 00           BRK  
3530: FF B7 04     ISB  $04B7,X
3533: 00           BRK  
3534: BD F4 01     LDA  $01F4,X
3537: 40           RTI  
3538: 15 40        ORA  $40,X
353A: 16 B7        ASL  $B7,X
353C: 07 00        SLO  $00
353E: AA           TAX  
353F: B7 07        LAX  $07,Y
3541: 00           BRK  
3542: C0 3F        CPY  #$3F
3544: B7 08        LAX  $08,Y
3546: 00           BRK  
3547: 50 05        BVC  $354E
3549: B7 07        LAX  $07,Y
354B: 00           BRK  
354C: 58           CLI  
354D: 02           JAM  
354E: 00           BRK  
354F: 00           BRK  
3550: 00           BRK  
3551: B7 01        LAX  $01,Y
3553: B7 00        LAX  $00,Y
3555: E7 00        ISB  $00
3557: 0F 50 00     SLO  $0050
355A: 00           BRK  
355B: 96 64        STX  $64,Y
355D: 00           BRK  
355E: 00           BRK  
355F: A5 00        LDA  $00
3561: 00           BRK  
3562: 00           BRK  
3563: DB 00 00     DCP  $0000,Y
3566: FA           NOP  
3567: B7 04        LAX  $04,Y
3569: 00           BRK  
356A: 6D 00 09     ADC  $0900
356D: 70 B7        BVS  $3526
356F: 04 00        NOP  $00
3571: B6 1C        LDX  $1C,Y
3573: B0 00        BCS  $3575
3575: 00           BRK  
3576: 03 7C        SLO  ($7C,X)
3578: 00           BRK  
3579: DB B7 04     DCP  $04B7,Y
357C: 00           BRK  
357D: A5 00        LDA  $00
357F: 00           BRK  
3580: 6D 00 00     ADC  $0000
3583: 00           BRK  
3584: E9 00        SBC  #$00
3586: 00           BRK  
3587: 00           BRK  
3588: DB 65 0B     DCP  $0B65,Y
358B: DC B7 05     NOP  $05B7,X
358E: 00           BRK  
358F: 55 B7        EOR  $B7,X
3591: 06 00        ASL  $00
3593: 5F B7 06     SRE  $06B7,X
3596: 00           BRK  
3597: 3E C0 B7     ROL  $B7C0,X
359A: 07 00        SLO  $00
359C: DB 02 B7     DCP  $B702,Y
359F: 06 00        ASL  $00
35A1: DB DB B7     DCP  $B7DB,Y
35A4: 06 00        ASL  $00
35A6: 5B DB B7     SRE  $B7DB,Y
35A9: 06 00        ASL  $00
35AB: AD DB B7     LDA  $B7DB
35AE: 06 00        ASL  $00
35B0: AD 5B DA     LDA  $DA5B
35B3: B7 05        LAX  $05,Y
35B5: 00           BRK  
35B6: AE DA F6     LDX  $F6DA
35B9: B7 05        LAX  $05,Y
35BB: 00           BRK  
35BC: D6 F6        DEC  $F6,X
35BE: 80 3D        NOP  #$3D
35C0: B7 04        LAX  $04,Y
35C2: 00           BRK  
35C3: F6 9B        DEC  $9B,X
35C5: 3D 6B B7     AND  $B76B,X
35C8: 04 00        NOP  $00
35CA: BC 16 6B     LDY  $6B16,X
35CD: F0 05        BEQ  $35D4
35CF: B7 04        LAX  $04,Y
35D1: 00           BRK  
35D2: BD D6 00     LDA  $00D6,X
35D5: AB B7        LAX  #$B7
35D7: 04 00        NOP  $00
35D9: 6B A3        ARR  #$A3
35DB: 0F F4 01     SLO  $01F4
35DE: 00           BRK  
35DF: 00           BRK  
35E0: 00           BRK  
35E1: D6 D6        DEC  $D6,X
35E3: 56 00        LSR  $00,X
35E5: 6A           ROR  A
35E6: 00           BRK  
35E7: 00           BRK  
35E8: 00           BRK  
35E9: AF AF AF     LAX  $AFAF
35EC: 00           BRK  
35ED: C0 3F        CPY  #$3F
35EF: 00           BRK  
35F0: 00           BRK  
35F1: 5A           NOP  
35F2: 56 D0        LSR  $D0,X
35F4: 05 00        ORA  $00
35F6: 40           RTI  
35F7: 00           BRK  
35F8: 00           BRK  
35F9: 80 AD        NOP  #$AD
35FB: 03 AA        SLO  ($AA,X)
35FD: B7 05        LAX  $05,Y
35FF: 00           BRK  
3600: 5A           NOP  
3601: D5 FF        CMP  $FF,X
3603: B7 05        LAX  $05,Y
3605: 00           BRK  
3606: BF 6A 40     LAX  $406A,Y
3609: 15 B7        ORA  $B7,X
360B: 04 00        NOP  $00
360D: 56 FF        LSR  $FF,X
360F: 00           BRK  
3610: AA           TAX  
3611: B7 04        LAX  $04,Y
3613: 00           BRK  
3614: AB 40        LAX  #$40
3616: 15 BC        ORA  $BC,X
3618: 03 B7        SLO  ($B7,X)
361A: 04 00        NOP  $00
361C: F5 AA        SBC  $AA,X
361E: 00           BRK  
361F: FD B7 04     SBC  $04B7,X
3622: 00           BRK  
3623: 5A           NOP  
3624: BF 00 40     LAX  $4000,Y
3627: B7 04        LAX  $04,Y
3629: 00           BRK  
362A: AB F0        LAX  #$F0
362C: 05 00        ORA  $00
362E: BC 03 B7     LDY  $B703,X
3631: 07 00        SLO  $00
3633: FD B7 07     SBC  $07B7,X
3636: 00           BRK  
3637: 50 05        BVC  $363E
3639: B7 07        LAX  $07,Y
363B: 00           BRK  
363C: 58           CLI  
363D: 02           JAM  
363E: B7 07        LAX  $07,Y
3640: 00           BRK  
3641: A8           TAY  
3642: 02           JAM  
3643: 00           BRK  
3644: 00           BRK  
3645: 00           BRK  
3646: 15 00        ORA  $00,X
3648: 00           BRK  
3649: 00           BRK  
364A: B0 0F        BCS  $365B
364C: 00           BRK  
364D: 00           BRK  
364E: 60           RTS  
364F: 0A           ASL  A
3650: 00           BRK  
3651: 00           BRK  
3652: 00           BRK  
3653: C0 3F        CPY  #$3F
3655: 00           BRK  
3656: 00           BRK  
3657: 6D B7 07     ADC  $07B7
365A: 00           BRK  
365B: B6 B7        LDX  $B7,Y
365D: 07 00        SLO  $00
365F: DB B7 0A     DCP  $0AB7,Y
3662: 00           BRK  
3663: EA           NOP  
3664: 0F 50 B7     SLO  $B750
3667: 05 00        ORA  $00
3669: A5 FE        LDA  $FE
366B: 00           BRK  
366C: 01 B7        ORA  ($B7,X)
366E: 04 00        NOP  $00
3670: 5F AA 00     SRE  $00AA,X
3673: 7F 00 00     RRA  $0000,X
3676: 00           BRK  
3677: EA           NOP  
3678: 01 54        ORA  ($54,X)
367A: 3E C0 00     ROL  $00C0,X
367D: 00           BRK  
367E: 00           BRK  
367F: 95 FF        STA  $FF,X
3681: 00           BRK  
3682: AA           TAX  
3683: B7 04        LAX  $04,Y
3685: 00           BRK  
3686: FE A9 01     INC  $01A9,X
3689: 54 B7        NOP  $B7,X
368B: 04 00        NOP  $00
368D: A5 57        LDA  $57
368F: FF B7 04     ISB  $04B7,X
3692: 00           BRK  
3693: 02           JAM  
3694: 7A           NOP  
3695: C0 AA        CPY  #$AA
3697: B7 04        LAX  $04,Y
3699: 00           BRK  
369A: A5 95        LDA  $95
369C: 07 50        SLO  $50
369E: 00           BRK  
369F: 01 00        ORA  ($00,X)
36A1: 00           BRK  
36A2: FA           NOP  
36A3: FA           NOP  
36A4: FA           NOP  
36A5: 00           BRK  
36A6: 03 FC        SLO  ($FC,X)
36A8: 00           BRK  
36A9: 00           BRK  
36AA: 97 97        SAX  $97,Y
36AC: 95 00        STA  $00,X
36AE: A9 00        LDA  #$00
36B0: 00           BRK  
36B1: 00           BRK  
36B2: E9 CA        SBC  #$CA
36B4: F0 1F        BEQ  $36D5
36B6: 40           RTI  
36B7: 00           BRK  
36B8: 00           BRK  
36B9: 00           BRK  
36BA: 7E 97 00     ROR  $0097,X
36BD: EA           NOP  
36BE: 00           BRK  
36BF: 00           BRK  
36C0: 00           BRK  
36C1: 3E 97 E9     ROL  $E997,X
36C4: 0F 50 00     SLO  $0050
36C7: 00           BRK  
36C8: 00           BRK  
36C9: 9F E6 7C     SHA  $7CE6,Y
36CC: E9 B7        SBC  #$B7
36CE: 04 00        NOP  $00
36D0: 97 9F        SAX  $9F,Y
36D2: 02           JAM  
36D3: 7C B7 04     NOP  $04B7,X
36D6: 00           BRK  
36D7: BA           TSX  
36D8: A7 9F        LAX  $9F
36DA: B7 05        LAX  $05,Y
36DC: 00           BRK  
36DD: 7A           NOP  
36DE: E5 A7        SBC  $A7
36E0: B7 05        LAX  $05,Y
36E2: 00           BRK  
36E3: 7A           NOP  
36E4: E7 C0        ISB  $C0
36E6: B7 05        LAX  $05,Y
36E8: 00           BRK  
36E9: E5 E7        SBC  $E7
36EB: B7 06        LAX  $06,Y
36ED: 00           BRK  
36EE: E7 E7        ISB  $E7
36F0: B7 06        LAX  $06,Y
36F2: 00           BRK  
36F3: E7 80        ISB  $80
36F5: B7 05        LAX  $05,Y
36F7: 00           BRK  
36F8: 09 A0        ORA  #$A0
36FA: 00           BRK  
36FB: 00           BRK  
36FC: 00           BRK  
36FD: 03 FC        SLO  ($FC,X)
36FF: 00           BRK  
3700: 54 00        NOP  $00,X
3702: 00           BRK  
3703: 00           BRK  
3704: 0E F0 B7     ASL  $B7F0
3707: 05 00        ORA  $00
3709: 2A           ROL  A
370A: 80 B7        NOP  #$B7
370C: 05 00        ORA  $00
370E: 25 80        AND  $80
3710: B7 05        LAX  $05,Y
3712: 00           BRK  
3713: 05 50        ORA  $50
3715: B7 06        LAX  $06,Y
3717: 00           BRK  
3718: 7F B7 07     RRA  $07B7,X
371B: 00           BRK  
371C: E7 B7        ISB  $B7
371E: 07 00        SLO  $00
3720: 9E B7 07     SHX  $07B7,Y
3723: 00           BRK  
3724: 79 B7 07     ADC  $07B7,Y
3727: 00           BRK  
3728: E7 59        ISB  $59
372A: E0 37        CPX  #$37
372C: B7 04        LAX  $04,Y
372E: 00           BRK  
372F: 79 00 00     ADC  $0000,Y
3732: 00           BRK  
3733: 6B 00        ARR  #$00
3735: 00           BRK  
3736: 00           BRK  
3737: E7 B7        ISB  $B7
3739: 04 00        NOP  $00
373B: 5A           NOP  
373C: 00           BRK  
373D: 00           BRK  
373E: 9E 34 0E     SHX  $0E34,Y
3741: 00           BRK  
3742: 00           BRK  
3743: C0 3D        CPY  #$3D
3745: 00           BRK  
3746: 79 00 60     ADC  $6000,Y
3749: 0D B7 04     ORA  $04B7
374C: 00           BRK  
374D: E7 00        ISB  $00
374F: 00           BRK  
3750: AF B7 04     LAX  $04B7
3753: 00           BRK  
3754: 96 19        STX  $19,Y
3756: 00           BRK  
3757: 00           BRK  
3758: 5A           NOP  
3759: 00           BRK  
375A: 00           BRK  
375B: 00           BRK  
375C: DE 00 DB     DEC  $DB00,X
375F: 00           BRK  
3760: F0 05        BEQ  $3767
3762: 00           BRK  
3763: 00           BRK  
3764: F5 B7        SBC  $B7,X
3766: 08           PHP  
3767: 00           BRK  
3768: 54 B7        NOP  $B7,X
376A: 05 00        ORA  $00
376C: F0 B7        BEQ  $3725
376E: 07 00        SLO  $00
3770: 0F B7 07     SLO  $07B7
3773: 00           BRK  
3774: A5 B7        LDA  $B7
3776: 07 00        SLO  $00
3778: 15 B7        ORA  $B7,X
377A: 06 00        ASL  $00
377C: EA           NOP  
377D: B7 0C        LAX  $0C,Y
377F: 00           BRK  
3780: 0A           ASL  A
3781: B7 06        LAX  $06,Y
3783: 00           BRK  
3784: AA           TAX  
3785: AA           TAX  
3786: AA           TAX  
3787: B7 04        LAX  $04,Y
3789: 00           BRK  
378A: 2A           ROL  A
378B: AA           TAX  
378C: AA           TAX  
378D: AA           TAX  
378E: 02           JAM  
378F: 00           BRK  
3790: 00           BRK  
3791: 0A           ASL  A
3792: B7 05        LAX  $05,Y
3794: AA           TAX  
3795: 00           BRK  
3796: 02           JAM  
3797: B7 06        LAX  $06,Y
3799: AA           TAX  
379A: 00           BRK  
379B: 80 B7        NOP  #$B7
379D: 06 AA        ASL  $AA
379F: 00           BRK  
37A0: 00           BRK  
37A1: A0 B7        LDY  #$B7
37A3: 05 AA        ORA  $AA
37A5: 00           BRK  
37A6: 00           BRK  
37A7: 00           BRK  
37A8: A8           TAY  
37A9: AA           TAX  
37AA: AA           TAX  
37AB: AA           TAX  
37AC: 80 B7        NOP  #$B7
37AE: 04 00        NOP  $00
37B0: AA           TAX  
37B1: AA           TAX  
37B2: AA           TAX  
37B3: B7 06        LAX  $06,Y
37B5: 00           BRK  
37B6: A0 B7        LDY  #$B7
37B8: 05 00        ORA  $00
37BA: 0A           ASL  A
37BB: 02           JAM  
37BC: B7 06        LAX  $06,Y
37BE: 00           BRK  
37BF: AA           TAX  
37C0: AA           TAX  
37C1: 2A           ROL  A
37C2: B7 04        LAX  $04,Y
37C4: 00           BRK  
37C5: 0A           ASL  A
37C6: B7 04        LAX  $04,Y
37C8: AA           TAX  
37C9: 02           JAM  
37CA: 00           BRK  
37CB: 00           BRK  
37CC: B7 06        LAX  $06,Y
37CE: AA           TAX  
37CF: 02           JAM  
37D0: 2A           ROL  A
37D1: B7 07        LAX  $07,Y
37D3: AA           TAX  
37D4: 80 B7        NOP  #$B7
37D6: 07 AA        SLO  $AA
37D8: 00           BRK  
37D9: 00           BRK  
37DA: B7 06        LAX  $06,Y
37DC: AA           TAX  
37DD: 00           BRK  
37DE: 00           BRK  
37DF: 00           BRK  
37E0: B7 04        LAX  $04,Y
37E2: AA           TAX  
37E3: 80 00        NOP  #$00
37E5: 00           BRK  
37E6: 00           BRK  
37E7: 80 AA        NOP  #$AA
37E9: AA           TAX  
37EA: A0 B7        LDY  #$B7
37EC: 06 00        ASL  $00
37EE: A0 B7        LDY  #$B7
37F0: 07 00        SLO  $00
37F2: 0A           ASL  A
37F3: B7 05        LAX  $05,Y
37F5: 00           BRK  
37F6: 02           JAM  
37F7: AA           TAX  
37F8: AA           TAX  
37F9: 0A           ASL  A
37FA: B7 04        LAX  $04,Y
37FC: 00           BRK  
37FD: B7 04        LAX  $04,Y
37FF: AA           TAX  
3800: 02           JAM  
3801: 00           BRK  
3802: 00           BRK  
3803: B7 06        LAX  $06,Y
3805: AA           TAX  
3806: 02           JAM  
3807: B7 07        LAX  $07,Y
3809: AA           TAX  
380A: A8           TAY  
380B: B7 07        LAX  $07,Y
380D: AA           TAX  
380E: 00           BRK  
380F: B7 06        LAX  $06,Y
3811: AA           TAX  
3812: 80 00        NOP  #$00
3814: A0 B7        LDY  #$B7
3816: 04 AA        NOP  $AA
3818: 80 00        NOP  #$00
381A: 00           BRK  
381B: 00           BRK  
381C: AA           TAX  
381D: AA           TAX  
381E: A8           TAY  
381F: B7 05        LAX  $05,Y
3821: 00           BRK  
3822: A0 80        LDY  #$80
3824: B7 27        LAX  $27,Y
3826: 00           BRK  
3827: 28           PLP  
3828: B7 04        LAX  $04,Y
382A: 2E 00 00     ROL  $0000
382D: 00           BRK  
382E: 02           JAM  
382F: 0A           ASL  A
3830: 2A           ROL  A
3831: AA           TAX  
3832: FA           NOP  
3833: 00           BRK  
3834: 00           BRK  
3835: 00           BRK  
3836: 80 A0        NOP  #$A0
3838: A8           TAY  
3839: AA           TAX  
383A: AF 00 00     LAX  $0000
383D: 00           BRK  
383E: 28           PLP  
383F: B7 04        LAX  $04,Y
3841: B8           CLV  
3842: B7 1B        LAX  $1B,Y
3844: 00           BRK  
3845: 2A           ROL  A
3846: BF AA 2A     LAX  $2AAA,Y
3849: 00           BRK  
384A: 00           BRK  
384B: 00           BRK  
384C: AA           TAX  
384D: FF FF AF     ISB  $AFFF,X
3850: AA           TAX  
3851: 0A           ASL  A
3852: 00           BRK  
3853: 02           JAM  
3854: AB FF        LAX  #$FF
3856: AA           TAX  
3857: FF AF AA     ISB  $AAAF,X
385A: AF FF FB     LAX  $FBFF
385D: FB FA A9     ISB  $A9FA,Y
3860: E5 E5        SBC  $E5
3862: FE FE FF     INC  $FFFE,X
3865: FF AE 5A     ISB  $5AAE,X
3868: 56 56        LSR  $56,X
386A: BF BF FF     LAX  $FFBF,Y
386D: FF BA A5     ISB  $A5BA,X
3870: 95 95        STA  $95,X
3872: FA           NOP  
3873: FF EF EF     ISB  $EFEF,X
3876: AF 6A 5B     LAX  $5B6A
3879: 5B 00 80     SRE  $8000,Y
387C: EA           NOP  
387D: FF AA FF     ISB  $FFAA,X
3880: FA           NOP  
3881: AA           TAX  
3882: 00           BRK  
3883: 00           BRK  
3884: AA           TAX  
3885: FF FF FA     ISB  $FAFF,X
3888: AA           TAX  
3889: A0 00        LDY  #$00
388B: 00           BRK  
388C: 00           BRK  
388D: A8           TAY  
388E: FE AA A8     INC  $A8AA,X
3891: B7 11        LAX  $11,Y
3893: 00           BRK  
3894: 0A           ASL  A
3895: B7 07        LAX  $07,Y
3897: 00           BRK  
3898: B9 AE 2B     LDA  $2BAE,Y
389B: 2E BA A8     ROL  $A8BA
389E: 20 00 5B     JSR  $5B00
38A1: AE FA A8     LDX  $A8FA
38A4: A0 00        LDY  #$00
38A6: 00           BRK  
38A7: 00           BRK  
38A8: E5 BA        SBC  $BA
38AA: AF 2A 0A     LAX  $0A2A
38AD: 00           BRK  
38AE: 00           BRK  
38AF: 00           BRK  
38B0: 6E BA E8     ROR  $E8BA
38B3: B8           CLV  
38B4: AE 2A 08     LDX  $082A
38B7: 00           BRK  
38B8: A0 B7        LDY  #$B7
38BA: 43 00        SRE  ($00,X)
38BC: A0 B8        LDY  #$B8
38BE: B8           CLV  
38BF: 2E 00 00     ROL  $0000
38C2: 00           BRK  
38C3: 0A           ASL  A
38C4: 2A           ROL  A
38C5: AA           TAX  
38C6: AA           TAX  
38C7: AA           TAX  
38C8: 00           BRK  
38C9: 02           JAM  
38CA: 0B 0B        ANC  #$0B
38CC: 82 AA        NOP  #$AA
38CE: AE AF 00     LDX  $00AF
38D1: 80 80        NOP  #$80
38D3: 80 E0        NOP  #$E0
38D5: E0 EA        CPX  #$EA
38D7: FF B7 06     ISB  $06B7,X
38DA: 00           BRK  
38DB: 80 EA        NOP  #$EA
38DD: B7 06        LAX  $06,Y
38DF: 00           BRK  
38E0: 2A           ROL  A
38E1: BF B7 06     LAX  $06B7,Y
38E4: 00           BRK  
38E5: A0 F8        LDY  #$F8
38E7: B7 07        LAX  $07,Y
38E9: 00           BRK  
38EA: 02           JAM  
38EB: B7 05        LAX  $05,Y
38ED: 00           BRK  
38EE: 02           JAM  
38EF: 2B BF        ANC  #$BF
38F1: 00           BRK  
38F2: 00           BRK  
38F3: 00           BRK  
38F4: 02           JAM  
38F5: 2B BF        ANC  #$BF
38F7: FA           NOP  
38F8: AF 2E 2F     LAX  $2F2E
38FB: BF FB FE     LAX  $FEFB,Y
38FE: FE AA F9     INC  $F9AA,X
3901: EA           NOP  
3902: FE FF FF     INC  $FFFF,X
3905: EB 96        SBC  #$96
3907: 55 55        EOR  $55,X
3909: BF BF FF     LAX  $FFBF,Y
390C: FE AE A9     INC  $A9AE,X
390F: A5 A5        LDA  $A5
3911: BF EF EF     LAX  $EFEF,Y
3914: AA           TAX  
3915: 5B 56 56     SRE  $5656,Y
3918: 5B FF FA     SRE  $FAFF,Y
391B: AF FE FA     LAX  $FAFE
391E: E8           INX  
391F: E0 A0        CPX  #$A0
3921: FF FE EA     ISB  $EAFE,X
3924: A8           TAY  
3925: 80 00        NOP  #$00
3927: 00           BRK  
3928: 00           BRK  
3929: E8           INX  
392A: A0 80        LDY  #$80
392C: B7 05        LAX  $05,Y
392E: 00           BRK  
392F: 0B 2F        ANC  #$2F
3931: 2A           ROL  A
3932: 0A           ASL  A
3933: B7 04        LAX  $04,Y
3935: 00           BRK  
3936: FF FE AA     ISB  $AAFE,X
3939: A8           TAY  
393A: B7 04        LAX  $04,Y
393C: 00           BRK  
393D: FF AA AA     ISB  $AAAA,X
3940: B7 05        LAX  $05,Y
3942: 00           BRK  
3943: F9 FE AE     SBC  $AEFE,Y
3946: AB 0A        LAX  #$0A
3948: 02           JAM  
3949: 0B 0A        ANC  #$0A
394B: 56 5A        LSR  $5A,X
394D: AB FE        LAX  #$FE
394F: EA           NOP  
3950: E8           INX  
3951: A0 80        LDY  #$80
3953: A9 FA        LDA  #$FA
3955: AF AA 0A     LAX  $0AAA
3958: 00           BRK  
3959: 00           BRK  
395A: 00           BRK  
395B: 6E BF EA     ROR  $EABF
395E: AA           TAX  
395F: 80 00        NOP  #$00
3961: 00           BRK  
3962: 00           BRK  
3963: 80 80        NOP  #$80
3965: E0 A0        CPX  #$A0
3967: 80 B7        NOP  #$B7
3969: 29 00        AND  #$00
396B: 0A           ASL  A
396C: 2F B7 06     RLA  $06B7
396F: 00           BRK  
3970: A8           TAY  
3971: FE B7 06     INC  $06B7,X
3974: 00           BRK  
3975: 02           JAM  
3976: AB 00        LAX  #$00
3978: 02           JAM  
3979: 02           JAM  
397A: 02           JAM  
397B: 0B 0B        ANC  #$0B
397D: AB FF        LAX  #$FF
397F: 00           BRK  
3980: 80 E0        NOP  #$E0
3982: E0 82        CPX  #$82
3984: AA           TAX  
3985: BA           TSX  
3986: FA           NOP  
3987: 00           BRK  
3988: 00           BRK  
3989: 00           BRK  
398A: A0 A8        LDY  #$A8
398C: AA           TAX  
398D: AA           TAX  
398E: AA           TAX  
398F: B7 04        LAX  $04,Y
3991: 00           BRK  
3992: 0A           ASL  A
3993: 2E 2E B8     ROL  $B82E
3996: B7 18        LAX  $18,Y
3998: 00           BRK  
3999: 2B 0A        ANC  #$0A
399B: 02           JAM  
399C: B7 05        LAX  $05,Y
399E: 00           BRK  
399F: FF BF AB     ISB  $ABBF,X
39A2: 2A           ROL  A
39A3: 02           JAM  
39A4: 00           BRK  
39A5: 00           BRK  
39A6: 00           BRK  
39A7: FF AF FA     ISB  $FAAF,X
39AA: BF AF 2B     LAX  $2BAF,Y
39AD: 0B 0A        ANC  #$0A
39AF: FE FB FB     INC  $FBFB,X
39B2: AA           TAX  
39B3: E5 95        SBC  $95
39B5: 95 E5        STA  $E5,X
39B7: FE FE FF     INC  $FFFE,X
39BA: BF BA 6A     LAX  $6ABA,Y
39BD: 5A           NOP  
39BE: 5A           NOP  
39BF: AB BF        LAX  #$BF
39C1: FF FF EB     ISB  $EBFF,X
39C4: 96 55        STX  $55,Y
39C6: 55 B8        EOR  $B8,X
39C8: F8           SED  
39C9: FE EF BF     INC  $BFEF,X
39CC: BF AA 6F     LAX  $6FAA,Y
39CF: 00           BRK  
39D0: 00           BRK  
39D1: 00           BRK  
39D2: 80 E8        NOP  #$E8
39D4: FE AF FA     INC  $FAAF,X
39D7: B7 05        LAX  $05,Y
39D9: 00           BRK  
39DA: 80 E8        NOP  #$E8
39DC: FE B7 07     INC  $07B7,X
39DF: 00           BRK  
39E0: 80 B7        NOP  #$B7
39E2: 10 00        BPL  $39E4
39E4: 02           JAM  
39E5: 02           JAM  
39E6: 0B 0A        ANC  #$0A
39E8: 02           JAM  
39E9: 00           BRK  
39EA: 00           BRK  
39EB: 00           BRK  
39EC: B9 FE AB     LDA  $ABFE,Y
39EF: AA           TAX  
39F0: 02           JAM  
39F1: 00           BRK  
39F2: 00           BRK  
39F3: 00           BRK  
39F4: 6A           ROR  A
39F5: AF FA AA     LAX  $AAFA
39F8: A0 00        LDY  #$00
39FA: 00           BRK  
39FB: 00           BRK  
39FC: 95 A5        STA  $A5,X
39FE: EA           NOP  
39FF: BF AB 2B     LAX  $2BAB,Y
3A02: 0A           ASL  A
3A03: 02           JAM  
3A04: 6F BF BA     RRA  $BABF
3A07: EA           NOP  
3A08: A0 80        LDY  #$80
3A0A: E0 A0        CPX  #$A0
3A0C: FF AA AA     ISB  $AAAA,X
3A0F: B7 05        LAX  $05,Y
3A11: 00           BRK  
3A12: FF BF AA     ISB  $AABF,X
3A15: 2A           ROL  A
3A16: B7 04        LAX  $04,Y
3A18: 00           BRK  
3A19: E0 F8        CPX  #$F8
3A1B: A8           TAY  
3A1C: A0 B7        LDY  #$B7
3A1E: 1F 00 28     SLO  $2800,X
3A21: 2E 2E 2C     ROL  $2C2E
3A24: 22           JAM  
3A25: 00           BRK  
3A26: 00           BRK  
3A27: 00           BRK  
3A28: 02           JAM  
3A29: 08           PHP  
3A2A: 2A           ROL  A
3A2B: AA           TAX  
3A2C: F9 00 00     SBC  $0000,Y
3A2F: 00           BRK  
3A30: 80 A0        NOP  #$A0
3A32: 00           BRK  
3A33: AB AF        LAX  #$AF
3A35: 00           BRK  
3A36: 00           BRK  
3A37: 00           BRK  
3A38: 28           PLP  
3A39: B8           CLV  
3A3A: B8           CLV  
3A3B: 38           SEC  
3A3C: 8B 00        ANE  #$00
3A3E: 00           BRK  
3A3F: 00           BRK  
3A40: 2A           ROL  A
3A41: BF AA 2A     LAX  $2AAA,Y
3A44: 00           BRK  
3A45: 00           BRK  
3A46: 00           BRK  
3A47: AA           TAX  
3A48: FF FF AF     ISB  $AFFF,X
3A4B: AA           TAX  
3A4C: 0A           ASL  A
3A4D: 0C 00 A0     NOP  $A000
3A50: FC A0 FC     NOP  $FCA0,X
3A53: A3 A0        LAX  ($A0,X)
3A55: 0F FE FB     SLO  $FBFE
3A58: FB FA A9     ISB  $A9FA,Y
3A5B: FA           NOP  
3A5C: FB A9 59     ISB  $59A9,Y
3A5F: 95 E5        STA  $E5,X
3A61: A5 55        LDA  $55
3A63: A5 95        LDA  $95
3A65: BA           TSX  
3A66: 65 56        ADC  $56
3A68: 5A           NOP  
3A69: 55 56        EOR  $56,X
3A6B: 59 96 B0     EOR  $B096,Y
3A6E: BF EE EF     LAX  $EFEE,Y
3A71: AF 5A AF     LAX  $AF5A
3A74: FF 30 00     ISB  $0030,X
3A77: 0A           ASL  A
3A78: 3F 2A 0F     RLA  $0F2A,X
3A7B: 2A           ROL  A
3A7C: 0A           ASL  A
3A7D: 00           BRK  
3A7E: 00           BRK  
3A7F: AA           TAX  
3A80: FF FF FA     ISB  $FAFF,X
3A83: AA           TAX  
3A84: A0 00        LDY  #$00
3A86: 00           BRK  
3A87: 00           BRK  
3A88: A8           TAY  
3A89: FE AA A8     INC  $A8AA,X
3A8C: 00           BRK  
3A8D: 04 00        NOP  $00
3A8F: 00           BRK  
3A90: 08           PHP  
3A91: B7 04        LAX  $04,Y
3A93: 00           BRK  
3A94: BA           TSX  
3A95: AE 2B 2E     LDX  $2E2B
3A98: BA           TSX  
3A99: A8           TAY  
3A9A: 20 00 59     JSR  $5900
3A9D: A9 FA        LDA  #$FA
3A9F: A8           TAY  
3AA0: A0 00        LDY  #$00
3AA2: 00           BRK  
3AA3: 00           BRK  
3AA4: A5 BA        LDA  $BA
3AA6: AF 2A 0A     LAX  $0A2A
3AA9: 00           BRK  
3AAA: 00           BRK  
3AAB: 00           BRK  
3AAC: AE BA E8     LDX  $E8BA
3AAF: B8           CLV  
3AB0: AE 2A 08     LDX  $082A
3AB3: 00           BRK  
3AB4: 00           BRK  
3AB5: 30 B0        BMI  $3A67
3AB7: 00           BRK  
3AB8: 80 B7        NOP  #$B7
3ABA: 06 00        ASL  $00
3ABC: 28           PLP  
3ABD: 2E 2E 9A     ROL  $9A2E
3AC0: 96 00        STX  $00,Y
3AC2: 00           BRK  
3AC3: 00           BRK  
3AC4: 02           JAM  
3AC5: 0A           ASL  A
3AC6: 2E A9 A9     ROL  $A9A9
3AC9: 00           BRK  
3ACA: 00           BRK  
3ACB: 80 60        NOP  #$60
3ACD: 60           RTS  
3ACE: 68           PLA  
3ACF: 6A           ROR  A
3AD0: 6E 00 00     ROR  $0000
3AD3: 00           BRK  
3AD4: 28           PLP  
3AD5: B8           CLV  
3AD6: A8           TAY  
3AD7: 96 98        STX  $98,Y
3AD9: A5 E5        LDA  $E5
3ADB: FA           NOP  
3ADC: FA           NOP  
3ADD: FA           NOP  
3ADE: A9 E5        LDA  #$E5
3AE0: E5 65        SBC  $65
3AE2: 56 56        LSR  $56,X
3AE4: 5A           NOP  
3AE5: 56 5A        LSR  $5A,X
3AE7: 6A           ROR  A
3AE8: 59 59 55     EOR  $5559,Y
3AEB: 65 95        ADC  $95
3AED: 95 AA        STA  $AA,X
3AEF: 99 55 5A     STA  $5A55,Y
3AF2: 6F 6F AB     RRA  $AB6F
3AF5: 56 55        LSR  $55,X
3AF7: 5A           NOP  
3AF8: 5B B9 AE     SRE  $AEB9,Y
3AFB: 2A           ROL  A
3AFC: 29 B9        AND  #$B9
3AFE: A9 22        LDA  #$22
3B00: 00           BRK  
3B01: 55 56        EOR  $56,X
3B03: 56 58        LSR  $58,X
3B05: 60           RTS  
3B06: 80 00        NOP  #$00
3B08: 00           BRK  
3B09: 55 9A        EOR  $9A,X
3B0B: 97 26        SAX  $26,Y
3B0D: 09 09        ORA  #$09
3B0F: 02           JAM  
3B10: 00           BRK  
3B11: 5A           NOP  
3B12: 56 A6        LSR  $A6,X
3B14: A6 6A        LDX  $6A
3B16: 8A           TXA  
3B17: 08           PHP  
3B18: B7 04        LAX  $04,Y
3B1A: 00           BRK  
3B1B: 28           PLP  
3B1C: AA           TAX  
3B1D: 66 95        ROR  $95
3B1F: 99 00 00     STA  $0000,Y
3B22: 00           BRK  
3B23: 02           JAM  
3B24: 0A           ASL  A
3B25: AE 69 55     LDX  $5569
3B28: 00           BRK  
3B29: 20 98 56     JSR  $5698
3B2C: 66 66        ROR  $66
3B2E: 66 A6        ROR  $A6
3B30: 00           BRK  
3B31: 00           BRK  
3B32: 00           BRK  
3B33: 28           PLP  
3B34: B8           CLV  
3B35: B8           CLV  
3B36: B8           CLV  
3B37: A8           TAY  
3B38: 96 95        STX  $95,Y
3B3A: E5 E9        SBC  $E9
3B3C: 95 A9        STA  $A9,X
3B3E: E6 E5        INC  $E5
3B40: 56 96        LSR  $96,X
3B42: AA           TAX  
3B43: 6B AA        ARR  #$AA
3B45: 6E AA 5A     ROR  $5AAA
3B48: 96 95        STX  $95,Y
3B4A: AA           TAX  
3B4B: A5 A5        LDA  $A5
3B4D: 65 A9        ADC  $A9
3B4F: BA           TSX  
3B50: 56 9B        LSR  $9B,X
3B52: 5B 6F 6A     SRE  $6A6F,Y
3B55: 56 5A        LSR  $5A,X
3B57: 59 A9 A6     EOR  $A6A9,Y
3B5A: 25 9A        AND  $9A
3B5C: AA           TAX  
3B5D: A8           TAY  
3B5E: 20 00 59     JSR  $5900
3B61: A5 55        LDA  $55
3B63: 55 A5        EOR  $A5,X
3B65: 09 02        ORA  #$02
3B67: 00           BRK  
3B68: 95 95        STA  $95,X
3B6A: 99 9A 9A     STA  $9A9A,Y
3B6D: 58           CLI  
3B6E: 60           RTS  
3B6F: 80 9E        NOP  #$9E
3B71: 9A           TXS  
3B72: 58           CLI  
3B73: 98           TYA  
3B74: AA           TAX  
3B75: 2A           ROL  A
3B76: 08           PHP  
3B77: B7 04        LAX  $04,Y
3B79: 00           BRK  
3B7A: 3A           NOP  
3B7B: 25 95        AND  $95
3B7D: 26 26        ROL  $26
3B7F: 0A           ASL  A
3B80: 25 25        AND  $25
3B82: 66 A5        ROR  $A5
3B84: 65 55        ADC  $55
3B86: 59 00 82     EOR  $8200,Y
3B89: 69 99        ADC  #$99
3B8B: A5 6A        LDA  $6A
3B8D: 6A           ROR  A
3B8E: 65 80        ADC  $80
3B90: 60           RTS  
3B91: 58           CLI  
3B92: 98           TYA  
3B93: 98           TYA  
3B94: 98           TYA  
3B95: 9B 58 A6     SHS  $A658,Y
3B98: 96 95        STX  $95,Y
3B9A: 55 66        EOR  $66,X
3B9C: 5A           NOP  
3B9D: 56 A5        LSR  $A5,X
3B9F: 5A           NOP  
3BA0: 6A           ROR  A
3BA1: AE 6B A2     LDX  $A26B
3BA4: A8           TAY  
3BA5: 48           PHA  
3BA6: 68           PLA  
3BA7: A6 AA        LDX  $AA
3BA9: BE B9 09     LDX  $09B9,Y
3BAC: A1 8A        LDA  ($8A,X)
3BAE: 29 A6        AND  #$A6
3BB0: 96 56        STX  $56,Y
3BB2: 55 99        EOR  $99,X
3BB4: 69 A6        ADC  #$A6
3BB6: 96 A5        STX  $A5,Y
3BB8: A9 25        LDA  #$25
3BBA: 56 9A        LSR  $9A,X
3BBC: 95 9A        STA  $9A,X
3BBE: 20 6E AE     JSR  $AE6E
3BC1: BA           TSX  
3BC2: AA           TAX  
3BC3: A6 56        LDX  $56
3BC5: A5 09        LDA  $09
3BC7: AE EB EA     LDX  $EAEB
3BCA: A6 95        LDX  $95
3BCC: 59 63 80     EOR  $8063,Y
3BCF: 56 9A        LSR  $9A,X
3BD1: A4 A8        LDY  $A8
3BD3: 66 9A        ROR  $9A
3BD5: 08           PHP  
3BD6: B7 04        LAX  $04,Y
3BD8: 00           BRK  
3BD9: 02           JAM  
3BDA: 00           BRK  
3BDB: 00           BRK  
3BDC: 00           BRK  
3BDD: 0D 00 00     ORA  $0000
3BE0: 88           DEY  
3BE1: 16 95        ASL  $95,X
3BE3: 09 C6        ORA  #$C6
3BE5: A5 00        LDA  $00
3BE7: 0C 09 25     NOP  $2509
3BEA: 56 76        LSR  $76,X
3BEC: 55 9A        EOR  $9A,X
3BEE: 00           BRK  
3BEF: 80 6C        NOP  #$6C
3BF1: 58           CLI  
3BF2: 55 5D        EOR  $5D,X
3BF4: 95 AA        STA  $AA,X
3BF6: 00           BRK  
3BF7: 08           PHP  
3BF8: 14 A6        NOP  $A6,X
3BFA: 55 66        EOR  $66,X
3BFC: 80 42        NOP  #$42
3BFE: B7 04        LAX  $04,Y
3C00: 00           BRK  
3C01: 40           RTI  
3C02: 00           BRK  
3C03: 60           RTS  
3C04: 9C 02 09     SHY  $0902,X
3C07: A5 96        LDA  $96
3C09: 5A           NOP  
3C0A: 55 97        EOR  $97,X
3C0C: A5 0A        LDA  $0A
3C0E: D3 76        DCP  ($76),Y
3C10: AA           TAX  
3C11: 96 6A        STX  $6A,Y
3C13: 56 59        LSR  $59,X
3C15: AA           TAX  
3C16: AB B0        LAX  #$B0
3C18: 80 80        NOP  #$80
3C1A: C3 80        DCP  ($80,X)
3C1C: A0 AF        LDY  #$AF
3C1E: 2E 0A 02     ROL  $020A
3C21: 0E 02 02     ASL  $0202
3C24: 22           JAM  
3C25: D2           JAM  
3C26: 56 5E        LSR  $5E,X
3C28: D6 59        DEC  $59,X
3C2A: AA           TAX  
3C2B: 55 DD        EOR  $DD,X
3C2D: 58           CLI  
3C2E: 60           RTS  
3C2F: 5A           NOP  
3C30: D6 55        DEC  $55,X
3C32: 76 5A        ROR  $5A,X
3C34: AA           TAX  
3C35: 09 31        ORA  #$31
3C37: 02           JAM  
3C38: B7 04        LAX  $04,Y
3C3A: 00           BRK  
3C3B: 03 65        SLO  ($65,X)
3C3D: 91 A3        STA  ($A3),Y
3C3F: 0D 09 95     ORA  $9509
3C42: 23 00        RLA  ($00,X)
3C44: A3 AA        LAX  ($AA,X)
3C46: 56 69        LSR  $69,X
3C48: 55 58        EOR  $58,X
3C4A: A0 00        LDY  #$00
3C4C: 3A           NOP  
3C4D: A9 95        LDA  #$95
3C4F: 5D 55 A8     EOR  $A855,X
3C52: 00           BRK  
3C53: 00           BRK  
3C54: 41 9E        EOR  ($9E,X)
3C56: 66 55        ROR  $55
3C58: 65 29        ADC  $29
3C5A: 09 02        ORA  #$02
3C5C: E0 00        CPX  #$00
3C5E: 00           BRK  
3C5F: 80 40        NOP  #$40
3C61: 70 80        BVS  $3BE3
3C63: 00           BRK  
3C64: 00           BRK  
3C65: 0C 80 02     NOP  $0280
3C68: 29 25        AND  #$25
3C6A: A5 95        LDA  $95
3C6C: 00           BRK  
3C6D: 0A           ASL  A
3C6E: A9 59        LDA  #$59
3C70: 55 7D        EOR  $7D,X
3C72: DA           NOP  
3C73: 60           RTS  
3C74: 00           BRK  
3C75: 83 60        SAX  ($60,X)
3C77: 60           RTS  
3C78: 5A           NOP  
3C79: 55 95        EOR  $95,X
3C7B: 25 00        AND  $00
3C7D: 00           BRK  
3C7E: 20 00 8C     JSR  $8C00
3C81: 80 68        NOP  #$68
3C83: 56 2F        LSR  $2F,X
3C85: 27 96        RLA  $96
3C87: 96 96        STX  $96,Y
3C89: 25 25        AND  $25
3C8B: 25 C1        AND  $C1
3C8D: 86 42        STX  $42
3C8F: F1 70        SBC  ($70),Y
3C91: 92           JAM  
3C92: 5A           NOP  
3C93: 55 0F        EOR  $0F,X
3C95: 80 4C        NOP  #$4C
3C97: 38           SEC  
3C98: FB 29 FD     ISB  $FD29,Y
3C9B: F5 FE        SBC  $FE,X
3C9D: D6 58        DEC  $58,X
3C9F: D8           CLD  
3CA0: 58           CLI  
3CA1: 60           RTS  
3CA2: 6C 58 09     JMP  ($0958)
3CA5: 3A           NOP  
3CA6: 02           JAM  
3CA7: 00           BRK  
3CA8: 33 00        RLA  ($00),Y
3CAA: 08           PHP  
3CAB: 00           BRK  
3CAC: 59 69 89     EOR  $8969,Y
3CAF: 09 02        ORA  #$02
3CB1: 00           BRK  
3CB2: 30 00        BMI  $3CB4
3CB4: A5 66        LDA  $66
3CB6: 55 56        EOR  $56,X
3CB8: A8           TAY  
3CB9: 00           BRK  
3CBA: 80 00        NOP  #$00
3CBC: 58           CLI  
3CBD: 60           RTS  
3CBE: 80 C8        NOP  #$C8
3CC0: 00           BRK  
3CC1: 00           BRK  
3CC2: C0 B7        CPY  #$B7
3CC4: 04 00        NOP  $00
3CC6: 0C 00 02     NOP  $0200
3CC9: C9 09        CMP  #$09
3CCB: 00           BRK  
3CCC: 20 00 00     JSR  $0000
3CCF: 00           BRK  
3CD0: 8C 60 60     STY  $6060
3CD3: 00           BRK  
3CD4: 82 09        NOP  #$09
3CD6: 09 09        ORA  #$09
3CD8: 02           JAM  
3CD9: 00           BRK  
3CDA: 0C A5 59     NOP  $59A5
3CDD: 55 B0        EOR  $B0,X
3CDF: 58           CLI  
3CE0: 9C 25 25     SHY  $2525,X
3CE3: 58           CLI  
3CE4: BA           TSX  
3CE5: 55 C9        EOR  $C9,X
3CE7: 05 2E        ORA  $2E
3CE9: 5B 60 20     SRE  $2060,Y
3CEC: 00           BRK  
3CED: 80 80        NOP  #$80
3CEF: 8C 00 00     STY  $0000
3CF2: 00           BRK  
3CF3: 09 02        ORA  #$02
3CF5: 00           BRK  
3CF6: 30 00        BMI  $3CF8
3CF8: 20 00 00     JSR  $0000
3CFB: 60           RTS  
3CFC: B0 00        BCS  $3CFE
3CFE: 08           PHP  
3CFF: 00           BRK  
3D00: C0 B7        CPY  #$B7
3D02: 04 00        NOP  $00
3D04: 0C B7 06     NOP  $06B7
3D07: 00           BRK  
3D08: 23 00        RLA  ($00,X)
3D0A: C8           INY  
3D0B: 00           BRK  
3D0C: 0C 80 01     NOP  $0180
3D0F: 20 00 30     JSR  $3000
3D12: 02           JAM  
3D13: 84 00        STY  $00
3D15: 0C 00 00     NOP  $0000
3D18: 0A           ASL  A
3D19: B0 0C        BCS  $3D27
3D1B: 00           BRK  
3D1C: C8           INY  
3D1D: C0 00        CPY  #$00
3D1F: 00           BRK  
3D20: 48           PHA  
3D21: 30 32        BMI  $3D55
3D23: 80 00        NOP  #$00
3D25: 31 00        AND  ($00),Y
3D27: 00           BRK  
3D28: 01 84        ORA  ($84,X)
3D2A: 30 02        BMI  $3D2E
3D2C: 60           RTS  
3D2D: 0C 00 00     NOP  $0000
3D30: 20 00 CC     JSR  $CC00
3D33: 30 02        BMI  $3D37
3D35: C0 00        CPY  #$00
3D37: C1 0C        CMP  ($0C,X)
3D39: C2 20        NOP  #$20
3D3B: 0C 00 20     NOP  $2000
3D3E: D6 0C        DEC  $0C,X
3D40: CB 08        SBX  #$08
3D42: 30 80        BMI  $3CC4
3D44: 03 C8        SLO  ($C8,X)
3D46: 10 00        BPL  $3D48
3D48: 30 38        BMI  $3D82
3D4A: C0 02        CPY  #$02
3D4C: 10 0C        BPL  $3D5A
3D4E: 00           BRK  
3D4F: 00           BRK  
3D50: 00           BRK  
3D51: 4C 00 30     JMP  $3000
3D54: C3 20        DCP  ($20,X)
3D56: 03 00        SLO  ($00,X)
3D58: 08           PHP  
3D59: 40           RTI  
3D5A: 85 2C        STA  $2C
3D5C: 54 00        NOP  $00,X
3D5E: 00           BRK  
3D5F: 00           BRK  
3D60: 32           JAM  
3D61: 84 03        STY  $03
3D63: C0 8D        CPY  #$8D
3D65: 10 00        BPL  $3D67
3D67: 40           RTI  
3D68: 0C 38 0C     NOP  $0C38
3D6B: 20 04 C0     JSR  $C004
3D6E: 00           BRK  
3D6F: 01 31        ORA  ($31,X)
3D71: 80 0E        NOP  #$0E
3D73: C0 00        CPY  #$00
3D75: 48           PHA  
3D76: 30 00        BMI  $3D78
3D78: 10 38        BPL  $3DB2
3D7A: 01 80        ORA  ($80,X)
3D7C: 1B C0 B7     SLO  $B7C0,Y
3D7F: 05 00        ORA  $00
3D81: 08           PHP  
3D82: B7 05        LAX  $05,Y
3D84: 00           BRK  
3D85: 0A           ASL  A
3D86: AA           TAX  
3D87: AA           TAX  
3D88: 2A           ROL  A
3D89: 00           BRK  
3D8A: 00           BRK  
3D8B: 00           BRK  
3D8C: B7 06        LAX  $06,Y
3D8E: AA           TAX  
3D8F: 00           BRK  
3D90: 00           BRK  
3D91: B7 06        LAX  $06,Y
3D93: AA           TAX  
3D94: 00           BRK  
3D95: 00           BRK  
3D96: 00           BRK  
3D97: A0 AA        LDY  #$AA
3D99: AA           TAX  
3D9A: A8           TAY  
3D9B: B7 05        LAX  $05,Y
3D9D: 00           BRK  
3D9E: 0A           ASL  A
3D9F: 2A           ROL  A
3DA0: 2A           ROL  A
3DA1: 02           JAM  
3DA2: 00           BRK  
3DA3: 00           BRK  
3DA4: 0A           ASL  A
3DA5: B7 05        LAX  $05,Y
3DA7: AA           TAX  
3DA8: 00           BRK  
3DA9: 00           BRK  
3DAA: A0 B7        LDY  #$B7
3DAC: 05 AA        ORA  $AA
3DAE: B7 04        LAX  $04,Y
3DB0: 00           BRK  
3DB1: A0 A8        LDY  #$A8
3DB3: A8           TAY  
3DB4: 80 00        NOP  #$00
3DB6: 00           BRK  
3DB7: 00           BRK  
3DB8: 02           JAM  
3DB9: 0A           ASL  A
3DBA: 0A           ASL  A
3DBB: 0A           ASL  A
3DBC: 02           JAM  
3DBD: 00           BRK  
3DBE: 00           BRK  
3DBF: 2A           ROL  A
3DC0: B7 05        LAX  $05,Y
3DC2: AA           TAX  
3DC3: 00           BRK  
3DC4: 00           BRK  
3DC5: A8           TAY  
3DC6: B7 05        LAX  $05,Y
3DC8: AA           TAX  
3DC9: 00           BRK  
3DCA: 00           BRK  
3DCB: 00           BRK  
3DCC: 80 A0        NOP  #$A0
3DCE: A0 A0        LDY  #$A0
3DD0: 80 B7        NOP  #$B7
3DD2: 04 00        NOP  $00
3DD4: 02           JAM  
3DD5: 02           JAM  
3DD6: B7 04        LAX  $04,Y
3DD8: 00           BRK  
3DD9: 0A           ASL  A
3DDA: AA           TAX  
3DDB: AA           TAX  
3DDC: AA           TAX  
3DDD: 2A           ROL  A
3DDE: 00           BRK  
3DDF: 00           BRK  
3DE0: 00           BRK  
3DE1: A0 AA        LDY  #$AA
3DE3: AA           TAX  
3DE4: AA           TAX  
3DE5: A8           TAY  
3DE6: B7 05        LAX  $05,Y
3DE8: 00           BRK  
3DE9: 80 80        NOP  #$80
3DEB: B7 05        LAX  $05,Y
3DED: 00           BRK  
3DEE: C0 70        CPY  #$70
3DF0: 9F 55 95     SHA  $9555,Y
3DF3: FF 00 03     ISB  $0300,X
3DF6: 0E FA AA     ASL  $AAFA
3DF9: FA           NOP  
3DFA: 5E FF 00     LSR  $00FF,X
3DFD: F0 5C        BEQ  $3E5B
3DFF: 9C 97 95     SHY  $9597,X
3E02: 55 FF        EOR  $FF,X
3E04: 00           BRK  
3E05: 00           BRK  
3E06: 00           BRK  
3E07: 03 03        SLO  ($03,X)
3E09: FE 57 FF     INC  $FF57,X
3E0C: 00           BRK  
3E0D: 00           BRK  
3E0E: F0 9C        BEQ  $3DAC
3E10: 97 A5        SAX  $A5,Y
3E12: 95 FF        STA  $FF,X
3E14: B7 04        LAX  $04,Y
3E16: 00           BRK  
3E17: C3 7E        DCP  ($7E,X)
3E19: 57 FF        SRE  $FF,X
3E1B: 00           BRK  
3E1C: 00           BRK  
3E1D: 00           BRK  
3E1E: 3C D7 A5     NOP  $A5D7,X
3E21: A5 FF        LDA  $FF
3E23: 00           BRK  
3E24: 0C 37 E9     NOP  $E937
3E27: A9 EA        LDA  #$EA
3E29: 7F FF 00     RRA  $00FF,X
3E2C: 00           BRK  
3E2D: 00           BRK  
3E2E: F3 5E        ISB  ($5E),Y
3E30: 57 95        SRE  $95,X
3E32: FF 00 00     ISB  $0000,X
3E35: 00           BRK  
3E36: CF 79 EA     DCP  $EA79
3E39: 7F FF 00     RRA  $00FF,X
3E3C: 00           BRK  
3E3D: 00           BRK  
3E3E: 0F F9 5E     SLO  $5EF9
3E41: 97 FF        SAX  $FF,Y
3E43: 00           BRK  
3E44: 00           BRK  
3E45: 03 0D        SLO  ($0D,X)
3E47: FA           NOP  
3E48: 5F 95 FF     SRE  $FF95,X
3E4B: 00           BRK  
3E4C: 00           BRK  
3E4D: 00           BRK  
3E4E: FF 55 A5     ISB  $A555,X
3E51: F9 FF B7     SBC  $B7FF,Y
3E54: 04 00        NOP  $00
3E56: C3 7E        DCP  ($7E,X)
3E58: 57 FF        SRE  $FF,X
3E5A: B7 04        LAX  $04,Y
3E5C: 00           BRK  
3E5D: FC 97 E5     NOP  $E597,X
3E60: FF B7 05     ISB  $05B7,X
3E63: 00           BRK  
3E64: CF 79 FF     DCP  $FF79
3E67: B7 04        LAX  $04,Y
3E69: 00           BRK  
3E6A: 0F 39 E9     SLO  $E939
3E6D: FF B7 04     ISB  $04B7,X
3E70: 00           BRK  
3E71: 3F E9 7D     RLA  $7DE9,X
3E74: FF 00 00     ISB  $0000,X
3E77: 00           BRK  
3E78: 0F 39 E9     SLO  $E939
3E7B: 7F FF B7     RRA  $B7FF,X
3E7E: 04 00        NOP  $00
3E80: C0 73        CPY  #$73
3E82: 5E FF B7     LSR  $B7FF,X
3E85: 05 00        ORA  $00
3E87: F3 9E        ISB  ($9E),Y
3E89: FF B7 05     ISB  $05B7,X
3E8C: 00           BRK  
3E8D: CC 77 FF     CPY  $FF77
3E90: B7 07        LAX  $07,Y
3E92: 00           BRK  
3E93: FF B7 07     ISB  $07B7,X
3E96: 00           BRK  
3E97: FF B7 07     ISB  $07B7,X
3E9A: 00           BRK  
3E9B: FF B7 07     ISB  $07B7,X
3E9E: 00           BRK  
3E9F: FF B7 05     ISB  $05B7,X
3EA2: 00           BRK  
3EA3: 3C DB FF     NOP  $FFDB,X
3EA6: B7 05        LAX  $05,Y
3EA8: 00           BRK  
3EA9: F3 6D        ISB  ($6D),Y
3EAB: FF B7 04     ISB  $04B7,X
3EAE: 00           BRK  
3EAF: C0 73        CPY  #$73
3EB1: AD FF B7     LDA  $B7FF
3EB4: 04 00        NOP  $00
3EB6: FC 5B BD     NOP  $BD5B,X
3EB9: FF 00 00     ISB  $0000,X
3EBC: 0C 37 DB     NOP  $DB37
3EBF: 5A           NOP  
3EC0: 56 FF        LSR  $FF,X
3EC2: 00           BRK  
3EC3: 00           BRK  
3EC4: 00           BRK  
3EC5: 0C 37 D6     NOP  $D637
3EC8: 5A           NOP  
3EC9: FF B7 04     ISB  $04B7,X
3ECC: 00           BRK  
3ECD: 03 CD        SLO  ($CD,X)
3ECF: B6 FF        LDX  $FF,Y
3ED1: B7 05        LAX  $05,Y
3ED3: 00           BRK  
3ED4: CF B5 FF     DCP  $FFB5
3ED7: 00           BRK  
3ED8: 00           BRK  
3ED9: 0C 37 DA     NOP  $DA37
3EDC: 56 6F        LSR  $6F,X
3EDE: FF 00 00     ISB  $0000,X
3EE1: 03 F3        SLO  ($F3,X)
3EE3: AD F5 55     LDA  $55F5
3EE6: FF 00 C0     ISB  $C000,X
3EE9: 70 6C        BVS  $3F57
3EEB: AB AD        LAX  #$AD
3EED: 75 FF        ADC  $FF,X
3EEF: 00           BRK  
3EF0: 00           BRK  
3EF1: 03 3D        SLO  ($3D,X)
3EF3: D5 5A        CMP  $5A,X
3EF5: 56 FF        LSR  $FF,X
3EF7: 00           BRK  
3EF8: 00           BRK  
3EF9: C0 BF        CPY  #$BF
3EFB: AA           TAX  
3EFC: BF D5 FF     LAX  $FFD5,Y
3EFF: 00           BRK  
3F00: 00           BRK  
3F01: 00           BRK  
3F02: 0F F5 5A     SLO  $5AF5
3F05: 57 FF        SRE  $FF,X
3F07: 00           BRK  
3F08: 00           BRK  
3F09: FF 5A AE     ISB  $AE5A,X
3F0C: F7 56        ISB  $56,X
3F0E: FF 00 00     ISB  $0000,X
3F11: 00           BRK  
3F12: C0 B3        CPY  #$B3
3F14: AD B5 FF     LDA  $FFB5
3F17: 00           BRK  
3F18: 00           BRK  
3F19: 0F F5 56     SLO  $56F5
3F1C: EA           NOP  
3F1D: 6A           ROR  A
3F1E: FF 00 00     ISB  $0000,X
3F21: 00           BRK  
3F22: C3 CD        DCP  ($CD,X)
3F24: B6 96        LDX  $96,Y
3F26: FF 00 00     ISB  $0000,X
3F29: F0 6C        BEQ  $3F97
3F2B: 6B 6D        ARR  #$6D
3F2D: A5 FF        LDA  $FF
3F2F: 00           BRK  
3F30: 00           BRK  
3F31: 03 F3        SLO  ($F3,X)
3F33: 6D B5 95     ADC  $95B5
3F36: FF 00 F0     ISB  $F000,X
3F39: 6C 6B 6A     JMP  ($6A6B)
3F3C: 9B A9 FF     SHS  $FFA9,Y
3F3F: 00           BRK  
3F40: 00           BRK  
3F41: 03 0D        SLO  ($0D,X)
3F43: F6 55        DEC  $55,X
3F45: 55 FF        EOR  $FF,X
3F47: 00           BRK  
3F48: 00           BRK  
3F49: 3C D7 A6     NOP  $A6D7,X
3F4C: AA           TAX  
3F4D: 6A           ROR  A
3F4E: FF B7 04     ISB  $04B7,X
3F51: 00           BRK  
3F52: C3 BD        DCP  ($BD,X)
3F54: A5 FF        LDA  $FF
3F56: 00           BRK  
3F57: 3C DB DB     NOP  $DBDB,X
3F5A: 5A           NOP  
3F5B: 6F 6A FF     RRA  $FF6A
3F5E: 00           BRK  
3F5F: 00           BRK  
3F60: 00           BRK  
3F61: 3C DB 6D     NOP  $6DDB,X
3F64: AA           TAX  
3F65: FF 00 00     ISB  $0000,X
3F68: 00           BRK  
3F69: C3 7D        DCP  ($7D,X)
3F6B: AA           TAX  
3F6C: AA           TAX  
3F6D: FF 00 0F     ISB  $0F00,X
3F70: 35 D6        AND  $D6,X
3F72: 6E F7 AA     ROR  $AAF7
3F75: FF 00 00     ISB  $0000,X
3F78: CF 75 B6     DCP  $B675
3F7B: AE AA FF     LDX  $FFAA
3F7E: 00           BRK  
3F7F: FF 55 69     ISB  $6955,X
3F82: 6A           ROR  A
3F83: AF AA FF     LAX  $FFAA
3F86: 00           BRK  
3F87: 3C D7 75     NOP  $75D7,X
3F8A: DA           NOP  
3F8B: 57 AA        SRE  $AA,X
3F8D: FF 00 00     ISB  $0000,X
3F90: C0 7F        CPY  #$7F
3F92: D5 5A        CMP  $5A,X
3F94: AA           TAX  
3F95: FF 00 3C     ISB  $3C00,X
3F98: D7 55        DCP  $55,X
3F9A: E6 7A        INC  $7A
3F9C: AA           TAX  
3F9D: FF 00 00     ISB  $0000,X
3FA0: 00           BRK  
3FA1: C0 7C        CPY  #$7C
3FA3: 57 AA        SRE  $AA,X
3FA5: FF 00 00     ISB  $0000,X
3FA8: 03 0D        SLO  ($0D,X)
3FAA: 3A           NOP  
3FAB: EA           NOP  
3FAC: AA           TAX  
3FAD: FF 00 00     ISB  $0000,X
3FB0: F0 5C        BEQ  $400E
3FB2: 97 5E        SAX  $5E,Y
3FB4: AA           TAX  
3FB5: FF 00 00     ISB  $0000,X
3FB8: 3C D7 A9     NOP  $A9D7,X
3FBB: A5 AA        LDA  $AA
3FBD: FF 00 00     ISB  $0000,X
3FC0: 00           BRK  
3FC1: CF 75 5E     DCP  $5E75
3FC4: AA           TAX  
3FC5: FF B7 04     ISB  $04B7,X
3FC8: 00           BRK  
3FC9: C3 7E        DCP  ($7E,X)
3FCB: AB FF        LAX  #$FF
3FCD: B7 04        LAX  $04,Y
3FCF: 00           BRK  
3FD0: C0 BF        CPY  #$BF
3FD2: AA           TAX  
3FD3: FF 00 00     ISB  $0000,X
3FD6: 00           BRK  
3FD7: 0F FA AA     SLO  $AAFA
3FDA: FE FF 00     INC  $00FF,X
3FDD: 00           BRK  
3FDE: 00           BRK  
3FDF: 0F F5 AF     SLO  $AFF5
3FE2: AA           TAX  
3FE3: FF 00 03     ISB  $0300,X
3FE6: 3D D5 6E     AND  $6ED5,X
3FE9: AB EA        LAX  #$EA
3FEB: FF 00 00     ISB  $0000,X
3FEE: C0 7F        CPY  #$7F
3FF0: 55 FA        EOR  $FA,X
3FF2: AF FF 00     LAX  $00FF
3FF5: 00           BRK  
3FF6: 00           BRK  
3FF7: C0 73        CPY  #$73
3FF9: AE AB FF     LDX  $FFAB
3FFC: 00           BRK  
3FFD: 00           BRK  
3FFE: 30 DF        BMI  $3FDF
4000: 65 AA        ADC  $AA
4002: EA           NOP  
4003: FF 00 00     ISB  $0000,X
4006: 0C 37 D5     NOP  $D537
4009: E9 BE        SBC  #$BE
400B: FF 00 00     ISB  $0000,X
400E: 00           BRK  
400F: C0 73        CPY  #$73
4011: 9E AB FF     SHX  $FFAB,Y
4014: 00           BRK  
4015: 00           BRK  
4016: 00           BRK  
4017: F0 5F        BEQ  $4078
4019: AA           TAX  
401A: EA           NOP  
401B: FF B7 04     ISB  $04B7,X
401E: 00           BRK  
401F: 3C EB AA     NOP  $AAEB,X
4022: FF 00 00     ISB  $0000,X
4025: 00           BRK  
4026: 33 DD        RLA  ($DD),Y
4028: AB FA        LAX  #$FA
402A: FF 00 00     ISB  $0000,X
402D: C0 70        CPY  #$70
402F: 5F A5 AA     SRE  $AAA5,X
4032: FF 00 00     ISB  $0000,X
4035: 00           BRK  
4036: 03 0D        SLO  ($0D,X)
4038: FA           NOP  
4039: AF FF 00     LAX  $00FF
403C: 00           BRK  
403D: 00           BRK  
403E: C0 7C        CPY  #$7C
4040: AB AA        LAX  #$AA
4042: FF 00 00     ISB  $0000,X
4045: 00           BRK  
4046: 3C D7 AA     NOP  $AAD7,X
4049: FA           NOP  
404A: FF B7 05     ISB  $05B7,X
404D: 00           BRK  
404E: CF BA FF     DCP  $FFBA
4051: B7 04        LAX  $04,Y
4053: 00           BRK  
4054: 3C EB BA     NOP  $BAEB,X
4057: FF B7 05     ISB  $05B7,X
405A: 00           BRK  
405B: 3F EA FF     RLA  $FFEA,X
405E: B7 05        LAX  $05,Y
4060: 00           BRK  
4061: 3C EB FF     NOP  $FFEB,X
4064: B7 05        LAX  $05,Y
4066: 00           BRK  
4067: 30 EF        BMI  $4058
4069: FF B7 07     ISB  $07B7,X
406C: 00           BRK  
406D: FF B7 07     ISB  $07B7,X
4070: 00           BRK  
4071: FF B7 07     ISB  $07B7,X
4074: 00           BRK  
4075: FF B7 07     ISB  $07B7,X
4078: 00           BRK  
4079: FF B7 05     ISB  $05B7,X
407C: 00           BRK  
407D: 3C EB FF     NOP  $FFEB,X
4080: B7 04        LAX  $04,Y
4082: 00           BRK  
4083: 0C FB AA     NOP  $AAFB
4086: FF B7 04     ISB  $04B7,X
4089: 00           BRK  
408A: 03 3E        SLO  ($3E,X)
408C: EA           NOP  
408D: FF B7 04     ISB  $04B7,X
4090: 00           BRK  
4091: F0 AF        BEQ  $4042
4093: BA           TSX  
4094: FF B7 05     ISB  $05B7,X
4097: 00           BRK  
4098: CF BA FF     DCP  $FFBA
409B: 00           BRK  
409C: 00           BRK  
409D: 00           BRK  
409E: 0F F5 57     SLO  $57F5
40A1: AE FF B7     LDX  $B7FF
40A4: 04 00        NOP  $00
40A6: F0 AF        BEQ  $4057
40A8: AA           TAX  
40A9: FF 00 00     ISB  $0000,X
40AC: 00           BRK  
40AD: 30 DC        BMI  $408B
40AF: AB BE        LAX  #$BE
40B1: FF 00 00     ISB  $0000,X
40B4: 00           BRK  
40B5: 03 FD        SLO  ($FD,X)
40B7: AA           TAX  
40B8: AB FF        LAX  #$FF
40BA: 00           BRK  
40BB: 00           BRK  
40BC: 00           BRK  
40BD: F0 5F        BEQ  $411E
40BF: FA           NOP  
40C0: AA           TAX  
40C1: FF B7 04     ISB  $04B7,X
40C4: 00           BRK  
40C5: 0F FA AE     SLO  $AEFA
40C8: FF 00 00     ISB  $0000,X
40CB: 0F F5 56     SLO  $56F5
40CE: EA           NOP  
40CF: AF FF 00     LAX  $00FF
40D2: C0 73        CPY  #$73
40D4: 5D 9D FA     EOR  $FA9D,X
40D7: AA           TAX  
40D8: FF 00 00     ISB  $0000,X
40DB: 00           BRK  
40DC: F3 5D        ISB  ($5D),Y
40DE: AE BA FF     LDX  $FFBA
40E1: 00           BRK  
40E2: 00           BRK  
40E3: F0 5F        BEQ  $4144
40E5: 6A           ROR  A
40E6: AF AA FF     LAX  $FFAA
40E9: 00           BRK  
40EA: 00           BRK  
40EB: 00           BRK  
40EC: 3C D7 6E     NOP  $6ED7,X
40EF: AA           TAX  
40F0: FF 00 00     ISB  $0000,X
40F3: 0F F5 5B     SLO  $5BF5
40F6: AE AA FF     LDX  $FFAA
40F9: 00           BRK  
40FA: 00           BRK  
40FB: C0 73        CPY  #$73
40FD: 5D FA AA     EOR  $AAFA,X
4100: FF 00 00     ISB  $0000,X
4103: 3F D5 59     RLA  $59D5,X
4106: AB AA        LAX  #$AA
4108: FF 00 00     ISB  $0000,X
410B: 00           BRK  
410C: C0 7F        CPY  #$7F
410E: EA           NOP  
410F: AA           TAX  
4110: FF 00 03     ISB  $0300,X
4113: 0D F5 5A     ORA  $5AF5
4116: AB AA        LAX  #$AA
4118: FF 00 00     ISB  $0000,X
411B: C0 7C        CPY  #$7C
411D: 57 FE        SRE  $FE,X
411F: AA           TAX  
4120: FF 00 00     ISB  $0000,X
4123: 00           BRK  
4124: 3F EA AA     RLA  $AAEA,X
4127: AF FF B7     LAX  $B7FF
412A: 04 00        NOP  $00
412C: F3 AE        ISB  ($AE),Y
412E: FA           NOP  
412F: FF 00 00     ISB  $0000,X
4132: 0C 37 D9     NOP  $D937
4135: AB AA        LAX  #$AA
4137: FF 00 0C     ISB  $0C00,X
413A: 37 35        RLA  $35,X
413C: D9 6A AA     CMP  $AA6A,Y
413F: FF 00 0F     ISB  $0F00,X
4142: 35 D6        AND  $D6,X
4144: EA           NOP  
4145: 7A           NOP  
4146: AA           TAX  
4147: FF 00 03     ISB  $0300,X
414A: CD 75 9E     CMP  $9E75
414D: AA           TAX  
414E: AF FF 00     LAX  $00FF
4151: 00           BRK  
4152: C3 CD        DCP  ($CD,X)
4154: 75 7A        ADC  $7A,X
4156: EA           NOP  
4157: FF 00 C0     ISB  $C000,X
415A: 73 5D        RRA  ($5D),Y
415C: A7 BE        LAX  $BE
415E: AA           TAX  
415F: FF 00 FC     ISB  $FC00,X
4162: 57 65        SRE  $65,X
4164: E9 BA        SBC  #$BA
4166: AA           TAX  
4167: FF 00 03     ISB  $0300,X
416A: 0D CD 75     ORA  $75CD
416D: 9F AA FF     SHA  $FFAA,Y
4170: 00           BRK  
4171: 00           BRK  
4172: CF 75 5F     DCP  $5F75
4175: A5 AA        LDA  $AA
4177: FF 00 00     ISB  $0000,X
417A: F3 5D        ISB  ($5D),Y
417C: 95 FE        STA  $FE,X
417E: AB FF        LAX  #$FF
4180: 00           BRK  
4181: 00           BRK  
4182: 00           BRK  
4183: CF 75 9F     DCP  $9F75
4186: AA           TAX  
4187: FF 00 00     ISB  $0000,X
418A: F0 5C        BEQ  $41E8
418C: 97 AA        SAX  $AA,Y
418E: AA           TAX  
418F: FF 00 00     ISB  $0000,X
4192: 00           BRK  
4193: FC 57 FA     NOP  $FA57,X
4196: AF FF 00     LAX  $00FF
4199: 00           BRK  
419A: 00           BRK  
419B: CC 77 AA     CPY  $AA77
419E: AA           TAX  
419F: FF 00 00     ISB  $0000,X
41A2: 00           BRK  
41A3: FF A5 F9     ISB  $F9A5,X
41A6: AF FF B7     LAX  $B7FF
41A9: 04 00        NOP  $00
41AB: C0 7F        CPY  #$7F
41AD: 55 FF        EOR  $FF,X
41AF: 00           BRK  
41B0: 00           BRK  
41B1: 03 03        SLO  ($03,X)
41B3: 0E FA AA     ASL  $AAFA
41B6: FF 00 FC     ISB  $FC00,X
41B9: 97 B7        SAX  $B7,Y
41BB: 01 B7        ORA  ($B7,X)
41BD: B9 9E A5     LDA  $A59E,Y
41C0: FF 00 00     ISB  $0000,X
41C3: 03 3E        SLO  ($3E,X)
41C5: EA           NOP  
41C6: 7E 56 FF     ROR  $FF56,X
41C9: 00           BRK  
41CA: 00           BRK  
41CB: F0 5F        BEQ  $422C
41CD: 95 A5        STA  $A5,X
41CF: 95 FF        STA  $FF,X
41D1: 00           BRK  
41D2: 00           BRK  
41D3: 00           BRK  
41D4: 0C CC FF     NOP  $FFCC
41D7: 5A           NOP  
41D8: FF B7 04     ISB  $04B7,X
41DB: 00           BRK  
41DC: 03 FE        SLO  ($FE,X)
41DE: AB FF        LAX  #$FF
41E0: 00           BRK  
41E1: 30 DC        BMI  $41BF
41E3: DC 9C A7     NOP  $A79C,X
41E6: E5 FF        SBC  $FF
41E8: B7 04        LAX  $04,Y
41EA: 00           BRK  
41EB: 3F E9 7E     RLA  $7EE9,X
41EE: FF B7 04     ISB  $04B7,X
41F1: 00           BRK  
41F2: F0 5F        BEQ  $4253
41F4: 95 FF        STA  $FF,X
41F6: B7 06        LAX  $06,Y
41F8: 00           BRK  
41F9: F0 FF        BEQ  $41FA
41FB: B7 05        LAX  $05,Y
41FD: 00           BRK  
41FE: 0F FA FF     SLO  $FFFA
4201: 00           BRK  
4202: 00           BRK  
4203: 30 DC        BMI  $41E1
4205: E7 A5        ISB  $A5
4207: 95 FF        STA  $FF,X
4209: B7 04        LAX  $04,Y
420B: 00           BRK  
420C: F0 5F        BEQ  $426D
420E: 55 FF        EOR  $FF,X
4210: B7 06        LAX  $06,Y
4212: 00           BRK  
4213: FF FF B7     ISB  $B7FF,X
4216: 04 00        NOP  $00
4218: 3C E7 95     NOP  $95E7,X
421B: FF B7 04     ISB  $04B7,X
421E: 00           BRK  
421F: F0 5C        BEQ  $427D
4221: D7 FF        DCP  $FF,X
4223: B7 04        LAX  $04,Y
4225: 00           BRK  
4226: 0C 37 E9     NOP  $E937
4229: FF B7 05     ISB  $05B7,X
422C: 00           BRK  
422D: 0F F9 FF     SLO  $FFF9
4230: B7 05        LAX  $05,Y
4232: 00           BRK  
4233: 03 FD        SLO  ($FD,X)
4235: FF B7 06     ISB  $06B7,X
4238: 00           BRK  
4239: C0 FF        CPY  #$FF
423B: B7 07        LAX  $07,Y
423D: 00           BRK  
423E: FF B7 07     ISB  $07B7,X
4241: 00           BRK  
4242: FF B7 07     ISB  $07B7,X
4245: 00           BRK  
4246: FF B7 07     ISB  $07B7,X
4249: 00           BRK  
424A: FF B7 06     ISB  $06B7,X
424D: 00           BRK  
424E: 03 FF        SLO  ($FF,X)
4250: B7 05        LAX  $05,Y
4252: 00           BRK  
4253: 3C DB FF     NOP  $FFDB,X
4256: B7 04        LAX  $04,Y
4258: 00           BRK  
4259: 0F F6 57     SLO  $57F6
425C: FF 00 00     ISB  $0000,X
425F: 00           BRK  
4260: 0C 0C F7     NOP  $F70C
4263: 59 FF B7     EOR  $B7FF,Y
4266: 04 00        NOP  $00
4268: 3C DB 55     NOP  $55DB,X
426B: FF B7 04     ISB  $04B7,X
426E: 00           BRK  
426F: F0 6C        BEQ  $42DD
4271: 6B FF        ARR  #$FF
4273: B7 05        LAX  $05,Y
4275: 00           BRK  
4276: FF 5A FF     ISB  $FF5A,X
4279: B7 04        LAX  $04,Y
427B: 00           BRK  
427C: 0F 35 D5     SLO  $D535
427F: FF B7 04     ISB  $04B7,X
4282: 00           BRK  
4283: F0 AC        BEQ  $4231
4285: 6B FF        ARR  #$FF
4287: B7 05        LAX  $05,Y
4289: 00           BRK  
428A: 30 33        BMI  $42BF
428C: FF B7 04     ISB  $04B7,X
428F: 00           BRK  
4290: 03 3D        SLO  ($3D,X)
4292: D5 FF        CMP  $FF,X
4294: 00           BRK  
4295: 00           BRK  
4296: 00           BRK  
4297: FF 56 BE     ISB  $BE56,X
429A: D5 FF        CMP  $FF,X
429C: 00           BRK  
429D: 00           BRK  
429E: 00           BRK  
429F: F0 AF        BEQ  $4250
42A1: AA           TAX  
42A2: BF FF B7     LAX  $B7FF,Y
42A5: 04 00        NOP  $00
42A7: C3 BD        DCP  ($BD,X)
42A9: D5 FF        CMP  $FF,X
42AB: 00           BRK  
42AC: 3C DB DB     NOP  $DBDB,X
42AF: 5B 7A D6     SRE  $D67A,Y
42B2: FF 00 00     ISB  $0000,X
42B5: 00           BRK  
42B6: 30 30        BMI  $42E8
42B8: DC 5B FF     NOP  $FF5B,X
42BB: B7 07        LAX  $07,Y
42BD: 00           BRK  
42BE: FF B7 04     ISB  $04B7,X
42C1: 00           BRK  
42C2: 0F 36 D5     SLO  $D536
42C5: FF 00 00     ISB  $0000,X
42C8: 00           BRK  
42C9: 33 DD        RLA  ($DD),Y
42CB: AD B5 FF     LDA  $FFB5
42CE: 00           BRK  
42CF: 00           BRK  
42D0: 00           BRK  
42D1: F0 AF        BEQ  $4282
42D3: 6A           ROR  A
42D4: 5A           NOP  
42D5: FF B7 05     ISB  $05B7,X
42D8: 00           BRK  
42D9: C0 BC        CPY  #$BC
42DB: FF B7 04     ISB  $04B7,X
42DE: 00           BRK  
42DF: 0F 35 D5     SLO  $D535
42E2: FF 00 00     ISB  $0000,X
42E5: 0C 37 D6     NOP  $D637
42E8: 5A           NOP  
42E9: 57 FF        SRE  $FF,X
42EB: B7 04        LAX  $04,Y
42ED: 00           BRK  
42EE: C3 BD        DCP  ($BD,X)
42F0: D5 FF        CMP  $FF,X
42F2: B7 04        LAX  $04,Y
42F4: 00           BRK  
42F5: C0 BC        CPY  #$BC
42F7: 6B FF        ARR  #$FF
42F9: 00           BRK  
42FA: 03 03        SLO  ($03,X)
42FC: 0D 0D 36     ORA  $360D
42FF: D7 FF        DCP  $FF,X
4301: 00           BRK  
4302: 0C 37 F7     NOP  $F737
4305: B6 DA        LDX  $DA,Y
4307: 5F FF 00     SRE  $00FF,X
430A: 00           BRK  
430B: 0F 36 DA     SLO  $DA36
430E: D6 AA        DEC  $AA,X
4310: FF 00 0F     ISB  $0F00,X
4313: 35 D6        AND  $D6,X
4315: 5A           NOP  
4316: AF AA FF     LAX  $FFAA
4319: 00           BRK  
431A: C3 7D        DCP  ($7D,X)
431C: D5 D5        CMP  $D5,X
431E: 5A           NOP  
431F: AA           TAX  
4320: FF 00 FC     ISB  $FC00,X
4323: 57 55        SRE  $55,X
4325: 7A           NOP  
4326: EF AA FF     ISB  $FFAA
4329: 00           BRK  
432A: 0F 35 D5     SLO  $D535
432D: E5 AA        SBC  $AA
432F: AA           TAX  
4330: FF 00 F0     ISB  $F000,X
4333: 5C 57 D7     NOP  $D757,X
4336: B5 AE        LDA  $AE,X
4338: FF B7 04     ISB  $04B7,X
433B: 00           BRK  
433C: 03 FF        SLO  ($FF,X)
433E: AA           TAX  
433F: FF 00 00     ISB  $0000,X
4342: 0F F9 AA     SLO  $AAF9
4345: EA           NOP  
4346: B9 FF 00     LDA  $00FF,Y
4349: 03 0D        SLO  ($0D,X)
434B: CD 7A 5E     CMP  $5E7A
434E: 56 FF        LSR  $FF,X
4350: 00           BRK  
4351: 00           BRK  
4352: C3 CD        DCP  ($CD,X)
4354: 79 9E 56     ADC  $569E,Y
4357: FF 00 00     ISB  $0000,X
435A: 03 CE        SLO  ($CE,X)
435C: FA           NOP  
435D: 5A           NOP  
435E: AA           TAX  
435F: FF B7 05     ISB  $05B7,X
4362: 00           BRK  
4363: 0F FF FF     SLO  $FFFF
4366: B7 04        LAX  $04,Y
4368: 00           BRK  
4369: 3F EA FF     RLA  $FFEA,X
436C: FF 00 00     ISB  $0000,X
436F: 0F F5 5B     SLO  $5BF5
4372: EF FF FF     ISB  $FFFF
4375: 00           BRK  
4376: 03 0D        SLO  ($0D,X)
4378: F5 AE        SBC  $AE,X
437A: BF FF FF     LAX  $FFFF,Y
437D: 00           BRK  
437E: 00           BRK  
437F: C0 C0        CPY  #$C0
4381: 70 AF        BVS  $4332
4383: EA           NOP  
4384: FF B7 06     ISB  $06B7,X
4387: 00           BRK  
4388: FF FF B7     ISB  $B7FF,X
438B: 04 00        NOP  $00
438D: 03 0D        SLO  ($0D,X)
438F: FA           NOP  
4390: FF B7 04     ISB  $04B7,X
4393: 00           BRK  
4394: C0 70        CPY  #$70
4396: EF FF B7     ISB  $B7FF
4399: 06 00        ASL  $00
439B: FF FF B7     ISB  $B7FF,X
439E: 05 00        ORA  $00
43A0: FF EA FF     ISB  $FFEA,X
43A3: 00           BRK  
43A4: 00           BRK  
43A5: 00           BRK  
43A6: 03 3D        SLO  ($3D,X)
43A8: EA           NOP  
43A9: AE FF 00     LDX  $00FF
43AC: 33 DD        RLA  ($DD),Y
43AE: 5A           NOP  
43AF: 6F EB BA     RRA  $BAEB
43B2: FF 00 00     ISB  $0000,X
43B5: C0 70        CPY  #$70
43B7: 5F EA FE     SRE  $FEEA,X
43BA: FF B7 05     ISB  $05B7,X
43BD: 00           BRK  
43BE: FF AA FF     ISB  $FFAA,X
43C1: B7 05        LAX  $05,Y
43C3: 00           BRK  
43C4: C0 FF        CPY  #$FF
43C6: FF B7 06     ISB  $06B7,X
43C9: 00           BRK  
43CA: FF FF B7     ISB  $B7FF,X
43CD: 07 00        SLO  $00
43CF: FF B7 07     ISB  $07B7,X
43D2: 00           BRK  
43D3: FF B7 07     ISB  $07B7,X
43D6: 00           BRK  
43D7: FF B7 07     ISB  $07B7,X
43DA: 00           BRK  
43DB: FF B7 07     ISB  $07B7,X
43DE: 00           BRK  
43DF: FF B7 07     ISB  $07B7,X
43E2: 00           BRK  
43E3: FF B7 07     ISB  $07B7,X
43E6: 00           BRK  
43E7: FF B7 07     ISB  $07B7,X
43EA: 00           BRK  
43EB: FF B7 07     ISB  $07B7,X
43EE: 00           BRK  
43EF: FF B7 07     ISB  $07B7,X
43F2: 00           BRK  
43F3: FF B7 07     ISB  $07B7,X
43F6: 00           BRK  
43F7: FF B7 07     ISB  $07B7,X
43FA: 00           BRK  
43FB: FF B7 07     ISB  $07B7,X
43FE: 00           BRK  
43FF: FF B7 07     ISB  $07B7,X
4402: 00           BRK  
4403: FF B7 07     ISB  $07B7,X
4406: 00           BRK  
4407: FF B7 07     ISB  $07B7,X
440A: 00           BRK  
440B: FF B7 07     ISB  $07B7,X
440E: 00           BRK  
440F: FF B7 06     ISB  $06B7,X
4412: 00           BRK  
4413: 03 FF        SLO  ($FF,X)
4415: B7 06        LAX  $06,Y
4417: 00           BRK  
4418: FF FF B7     ISB  $B7FF,X
441B: 05 00        ORA  $00
441D: FF AA FF     ISB  $FFAA,X
4420: 00           BRK  
4421: 00           BRK  
4422: 03 0D        SLO  ($0D,X)
4424: 35 EB        AND  $EB,X
4426: AE FF 00     LDX  $00FF
4429: 00           BRK  
442A: C0 70        CPY  #$70
442C: EF AB BE     ISB  $BEAB
442F: FF 00 00     ISB  $0000,X
4432: 3F D5 BE     RLA  $BED5,X
4435: AF EA FF     LAX  $FFEA
4438: 00           BRK  
4439: 00           BRK  
443A: 00           BRK  
443B: FC 57 FA     NOP  $FA57,X
443E: AF FF B7     LAX  $B7FF
4441: 04 00        NOP  $00
4443: FC AB FA     NOP  $FAAB,X
4446: FF B7 05     ISB  $05B7,X
4449: 00           BRK  
444A: FF AF FF     ISB  $FFAF,X
444D: 00           BRK  
444E: 0F 35 35     SLO  $3535
4451: DB AF EB     DCP  $EBAF,Y
4454: FF 00 00     ISB  $0000,X
4457: C0 7C        CPY  #$7C
4459: 57 FA        SRE  $FA,X
445B: FF FF B7     ISB  $B7FF,X
445E: 04 00        NOP  $00
4460: FC AB FA     NOP  $FAAB,X
4463: FF B7 05     ISB  $05B7,X
4466: 00           BRK  
4467: FF AA FF     ISB  $FFAA,X
446A: B7 05        LAX  $05,Y
446C: 00           BRK  
446D: FF AB FF     ISB  $FFAB,X
4470: B7 06        LAX  $06,Y
4472: 00           BRK  
4473: FF FF B7     ISB  $B7FF,X
4476: 06 00        ASL  $00
4478: FF FF B7     ISB  $B7FF,X
447B: 05 00        ORA  $00
447D: 3F EA FF     RLA  $FFEA,X
4480: 00           BRK  
4481: 00           BRK  
4482: 00           BRK  
4483: 0C 37 EA     NOP  $EA37
4486: AE FF 00     LDX  $00FF
4489: 00           BRK  
448A: 00           BRK  
448B: F0 5C        BEQ  $44E9
448D: AB FA        LAX  #$FA
448F: FF 00 00     ISB  $0000,X
4492: 00           BRK  
4493: 03 FE        SLO  ($FE,X)
4495: AA           TAX  
4496: FF FF 00     ISB  $00FF,X
4499: 03 0D        SLO  ($0D,X)
449B: F5 6E        SBC  $6E,X
449D: FA           NOP  
449E: AB FF        LAX  #$FF
44A0: 00           BRK  
44A1: C3 7D        DCP  ($7D,X)
44A3: 66 BA        ROR  $BA
44A5: FB AA FF     ISB  $FFAA,Y
44A8: 00           BRK  
44A9: C3 7D        DCP  ($7D,X)
44AB: 56 6F        LSR  $6F,X
44AD: AA           TAX  
44AE: FF FF 00     ISB  $00FF,X
44B1: C0 7C        CPY  #$7C
44B3: 5F EB FF     SRE  $FFEB,X
44B6: AA           TAX  
44B7: FF 00 0F     ISB  $0F00,X
44BA: 35 D5        AND  $D5,X
44BC: 5B AF AA     SRE  $AAAF,Y
44BF: FF 00 30     ISB  $3000,X
44C2: DF B5 5F     DCP  $5FB5,X
44C5: EB FE        SBC  #$FE
44C7: FF 00 00     ISB  $0000,X
44CA: 0C F7 EA     NOP  $EAF7
44CD: EE AB FF     INC  $FFAB
44D0: B7 04        LAX  $04,Y
44D2: 00           BRK  
44D3: FF AE FF     ISB  $FFAE,X
44D6: FF 00 00     ISB  $0000,X
44D9: 0F 35 D6     SLO  $D635
44DC: AE FE FF     LDX  $FFFE
44DF: 00           BRK  
44E0: 00           BRK  
44E1: 00           BRK  
44E2: F0 5F        BEQ  $4543
44E4: EB FF        SBC  #$FF
44E6: FF B7 05     ISB  $05B7,X
44E9: 00           BRK  
44EA: C0 FF        CPY  #$FF
44EC: EA           NOP  
44ED: A0 00        LDY  #$00
44EF: B9 80 58     LDA  $5880,Y
44F2: 99 80 C8     STA  $C880,Y
44F5: B9 80 59     LDA  $5980,Y
44F8: 99 80 C9     STA  $C980,Y
44FB: C8           INY  
44FC: D0 F1        BNE  $44EF
44FE: 4C CD C8     JMP  $C8CD
4501: B7 B9        LAX  $B9,Y
4503: EA           NOP  
4504: A9 00        LDA  #$00
4506: 8D 20 D0     STA  $D020
4509: 8D 21 D0     STA  $D021
450C: 20 3C CA     JSR  $CA3C
450F: A9 00        LDA  #$00
4511: 8D 16 03     STA  $0316
4514: A9 C8        LDA  #$C8
4516: 8D 17 03     STA  $0317
4519: AD 00 DD     LDA  $DD00
451C: 29 FC        AND  #$FC
451E: 09 02        ORA  #$02
4520: 8D 00 DD     STA  $DD00
4523: A9 60        LDA  #$60
4525: 8D 18 D0     STA  $D018
4528: A9 EA        LDA  #$EA
452A: 8D 28 03     STA  $0328
452D: 20 1A CA     JSR  $CA1A
4530: 20 59 C9     JSR  $C959
4533: 20 45 CA     JSR  $CA45
4536: A9 0F        LDA  #$0F
4538: A2 08        LDX  #$08
453A: A8           TAY  
453B: 20 BA FF     JSR  $FFBA
453E: A9 02        LDA  #$02
4540: A2 D5        LDX  #$D5
4542: A0 C9        LDY  #$C9
4544: 20 BD FF     JSR  $FFBD
4547: 20 C0 FF     JSR  $FFC0
454A: B0 2F        BCS  $457B
454C: A9 05        LDA  #$05
454E: A2 08        LDX  #$08
4550: A8           TAY  
4551: 20 BA FF     JSR  $FFBA
4554: A9 10        LDA  #$10
4556: A2 D8        LDX  #$D8
4558: A0 C9        LDY  #$C9
455A: 20 BD FF     JSR  $FFBD
455D: 20 C0 FF     JSR  $FFC0
4560: A2 05        LDX  #$05
4562: 20 C6 FF     JSR  $FFC6
4565: A0 00        LDY  #$00
4567: 20 CF FF     JSR  $FFCF
456A: A6 90        LDX  $90
456C: D0 08        BNE  $4576
456E: 99 36 6B     STA  $6B36,Y
4571: C8           INY  
4572: C0 3C        CPY  #$3C
4574: D0 F1        BNE  $4567
4576: A9 05        LDA  #$05
4578: 20 C3 FF     JSR  $FFC3
457B: A9 0F        LDA  #$0F
457D: 20 C3 FF     JSR  $FFC3
4580: A9 00        LDA  #$00
4582: 8D FF 47     STA  $47FF
4585: 8D FF 4F     STA  $4FFF
4588: A9 FF        LDA  #$FF
458A: 8D FF 57     STA  $57FF
458D: 4C 00 60     JMP  $6000
4590: A9 07        LDA  #$07
4592: 8D A4 11     STA  $11A4
4595: A9 54        LDA  #$54
4597: 8D A2 11     STA  $11A2
459A: A9 40        LDA  #$40
459C: A0 AA        LDY  #$AA
459E: A2 00        LDX  #$00
45A0: 20 AF C9     JSR  $C9AF
45A3: A9 5B        LDA  #$5B
45A5: 8D A2 11     STA  $11A2
45A8: A9 54        LDA  #$54
45AA: A0 01        LDY  #$01
45AC: A2 01        LDX  #$01
45AE: 20 AF C9     JSR  $C9AF
45B1: A9 01        LDA  #$01
45B3: 8D A4 11     STA  $11A4
45B6: A9 68        LDA  #$68
45B8: 8D A2 11     STA  $11A2
45BB: A9 5B        LDA  #$5B
45BD: A0 76        LDY  #$76
45BF: A2 01        LDX  #$01
45C1: 20 AF C9     JSR  $C9AF
45C4: A9 75        LDA  #$75
45C6: 8D A2 11     STA  $11A2
45C9: A9 68        LDA  #$68
45CB: A0 9E        LDY  #$9E
45CD: A2 01        LDX  #$01
45CF: 20 AF C9     JSR  $C9AF
45D2: A9 07        LDA  #$07
45D4: 8D A4 11     STA  $11A4
45D7: A9 7F        LDA  #$7F
45D9: 8D A2 11     STA  $11A2
45DC: A9 75        LDA  #$75
45DE: A0 67        LDY  #$67
45E0: A2 02        LDX  #$02
45E2: 20 AF C9     JSR  $C9AF
45E5: 60           RTS  
45E6: 48           PHA  
45E7: 84 02        STY  $02
45E9: 84 04        STY  $04
45EB: 18           CLC  
45EC: 8A           TXA  
45ED: 69 58        ADC  #$58
45EF: 85 03        STA  $03
45F1: 69 80        ADC  #$80
45F3: 85 05        STA  $05
45F5: A0 00        LDY  #$00
45F7: AE A4 11     LDX  $11A4
45FA: 68           PLA  
45FB: 91 02        STA  ($02),Y
45FD: 48           PHA  
45FE: 8A           TXA  
45FF: 91 04        STA  ($04),Y
4601: C8           INY  
4602: 68           PLA  
4603: 18           CLC  
4604: 69 01        ADC  #$01
4606: CD A2 11     CMP  $11A2
4609: D0 F0        BNE  $45FB
460B: 60           RTS  
460C: 49 30        EOR  #$30
460E: 53 30        SRE  ($30),Y
4610: 3A           NOP  
4611: 53 54        SRE  ($54),Y
4613: 45 41        EOR  $41
4615: 4C 54 48     JMP  $4854
4618: 20 52 41     JSR  $4152
461B: 54 49        NOP  $49,X
461D: 4E 47 2C     LSR  $2C47
4620: 57 B7        SRE  $B7,X
4622: 20 20 05     JSR  $0520
4625: 92           JAM  
4626: 05 92        ORA  $92
4628: 09 92        ORA  #$92
462A: 09 92        ORA  #$92
462C: B7 08        LAX  $08,Y
462E: 0D A0 00     ORA  $00A0
4631: A9 00        LDA  #$00
4633: 99 00 58     STA  $5800,Y
4636: 99 00 59     STA  $5900,Y
4639: 99 00 5A     STA  $5A00,Y
463C: 99 00 5B     STA  $5B00,Y
463F: A9 07        LDA  #$07
4641: 99 00 D8     STA  $D800,Y
4644: 99 00 D9     STA  $D900,Y
4647: 99 00 DA     STA  $DA00,Y
464A: 99 00 DB     STA  $DB00,Y
464D: 88           DEY  
464E: D0 E1        BNE  $4631
4650: 60           RTS  
4651: AD 11 D0     LDA  $D011
4654: 29 6F        AND  #$6F
4656: 8D 11 D0     STA  $D011
4659: 60           RTS  
465A: AD 11 D0     LDA  $D011
465D: 09 10        ORA  #$10
465F: 29 7F        AND  #$7F
4661: 8D 11 D0     STA  $D011
4664: 60           RTS  
4665: B7 00        LAX  $00,Y
4667: EA           NOP  
4668: B7 00        LAX  $00,Y
466A: EA           NOP  
466B: B7 00        LAX  $00,Y
466D: EA           NOP  
466E: B7 00        LAX  $00,Y
4670: EA           NOP  
4671: B7 00        LAX  $00,Y
4673: EA           NOP  
4674: B7 B0        LAX  $B0,Y
4676: EA           NOP  
4677: 20 3C CA     JSR  $CA3C
467A: A9 00        LDA  #$00
467C: 8D 84 11     STA  $1184
467F: 8D 82 11     STA  $1182
4682: 8D 7E 11     STA  $117E
4685: 8D 80 11     STA  $1180
4688: 85 20        STA  $20
468A: 85 21        STA  $21
468C: 8D FC 92     STA  $92FC
468F: 85 38        STA  $38
4691: 85 82        STA  $82
4693: 8D 72 11     STA  $1172
4696: 8D 78 11     STA  $1178
4699: 8D 76 11     STA  $1176
469C: 78           SEI  
469D: A9 7F        LDA  #$7F
469F: 8D 0D DC     STA  $DC0D
46A2: A9 01        LDA  #$01
46A4: 8D 1A D0     STA  $D01A
46A7: A9 FA        LDA  #$FA
46A9: 8D 12 D0     STA  $D012
46AC: AD 11 D0     LDA  $D011
46AF: 29 77        AND  #$77
46B1: 8D 11 D0     STA  $D011
46B4: A9 59        LDA  #$59
46B6: 8D 14 03     STA  $0314
46B9: A9 8E        LDA  #$8E
46BB: 8D 15 03     STA  $0315
46BE: 58           CLI  
46BF: AD 0A CA     LDA  $CA0A
46C2: C9 05        CMP  #$05
46C4: D0 15        BNE  $46DB
46C6: AD 0C CA     LDA  $CA0C
46C9: C9 05        CMP  #$05
46CB: D0 0E        BNE  $46DB
46CD: AD 0E CA     LDA  $CA0E
46D0: C9 09        CMP  #$09
46D2: D0 07        BNE  $46DB
46D4: AD 10 CA     LDA  $CA10
46D7: C9 09        CMP  #$09
46D9: F0 03        BEQ  $46DE
46DB: 4C 64 60     JMP  $6064
46DE: 20 3C CA     JSR  $CA3C
46E1: 20 1A 92     JSR  $921A
46E4: 20 D9 60     JSR  $60D9
46E7: A9 00        LDA  #$00
46E9: 8D 72 11     STA  $1172
46EC: 8D 84 11     STA  $1184
46EF: 8D 88 11     STA  $1188
46F2: 8D 80 11     STA  $1180
46F5: 8D 82 11     STA  $1182
46F8: 85 20        STA  $20
46FA: 85 21        STA  $21
46FC: 8D A6 11     STA  $11A6
46FF: 20 D1 93     JSR  $93D1
4702: 20 23 95     JSR  $9523
4705: 20 C7 91     JSR  $91C7
4708: 20 3E 6A     JSR  $6A3E
470B: A9 04        LDA  #$04
470D: 20 2D 95     JSR  $952D
4710: A9 05        LDA  #$05
4712: 20 2D 95     JSR  $952D
4715: 20 E0 95     JSR  $95E0
4718: 20 1A 92     JSR  $921A
471B: 20 FE 92     JSR  $92FE
471E: A9 00        LDA  #$00
4720: 8D FF 08     STA  $08FF
4723: 20 45 CA     JSR  $CA45
4726: 20 E3 60     JSR  $60E3
4729: 20 5B 61     JSR  $615B
472C: 20 38 6C     JSR  $6C38
472F: 20 68 69     JSR  $6968
4732: 20 16 69     JSR  $6916
4735: AD 63 69     LDA  $6963
4738: 0D 64 69     ORA  $6964
473B: 0D 65 69     ORA  $6965
473E: D0 05        BNE  $4745
4740: 20 4C 93     JSR  $934C
4743: 90 05        BCC  $474A
4745: A9 01        LDA  #$01
4747: 4C DE 67     JMP  $67DE
474A: 20 1A 92     JSR  $921A
474D: 4C AF 60     JMP  $60AF
4750: A9 00        LDA  #$00
4752: A2 14        LDX  #$14
4754: 95 00        STA  $00,X
4756: E8           INX  
4757: D0 FB        BNE  $4754
4759: 60           RTS  
475A: CE 4D 61     DEC  $614D
475D: 10 15        BPL  $4774
475F: A9 05        LDA  #$05
4761: 8D 4D 61     STA  $614D
4764: EE 4F 61     INC  $614F
4767: AD 4F 61     LDA  $614F
476A: 38           SEC  
476B: C9 0F        CMP  #$0F
476D: 90 05        BCC  $4774
476F: A9 00        LDA  #$00
4771: 8D 4F 61     STA  $614F
4774: CE 51 61     DEC  $6151
4777: 10 23        BPL  $479C
4779: A9 05        LDA  #$05
477B: 8D 51 61     STA  $6151
477E: EE 53 61     INC  $6153
4781: AD 53 61     LDA  $6153
4784: 38           SEC  
4785: C9 05        CMP  #$05
4787: 90 02        BCC  $478B
4789: A9 00        LDA  #$00
478B: 8D 53 61     STA  $6153
478E: 0A           ASL  A
478F: AA           TAX  
4790: BD 3C 14     LDA  $143C,X
4793: 8D 14 14     STA  $1414
4796: BD 3D 14     LDA  $143D,X
4799: 8D 15 14     STA  $1415
479C: CE 55 61     DEC  $6155
479F: 10 22        BPL  $47C3
47A1: A9 03        LDA  #$03
47A3: 8D 55 61     STA  $6155
47A6: EE 57 61     INC  $6157
47A9: AD 57 61     LDA  $6157
47AC: C9 03        CMP  #$03
47AE: 90 02        BCC  $47B2
47B0: A9 00        LDA  #$00
47B2: 8D 57 61     STA  $6157
47B5: 0A           ASL  A
47B6: AA           TAX  
47B7: BD 46 14     LDA  $1446,X
47BA: 8D 1A 14     STA  $141A
47BD: BD 47 14     LDA  $1447,X
47C0: 8D 1B 14     STA  $141B
47C3: 60           RTS  
47C4: B7 0E        LAX  $0E,Y
47C6: 00           BRK  
47C7: A2 02        LDX  #$02
47C9: AD 59 61     LDA  $6159
47CC: F0 07        BEQ  $47D5
47CE: A5 1E        LDA  $1E
47D0: F0 03        BEQ  $47D5
47D2: CE 59 61     DEC  $6159
47D5: 86 14        STX  $14
47D7: 8A           TXA  
47D8: 0A           ASL  A
47D9: 85 15        STA  $15
47DB: B5 36        LDA  $36,X
47DD: F0 03        BEQ  $47E2
47DF: 4C 77 62     JMP  $6277
47E2: AD 59 61     LDA  $6159
47E5: 0D 82 11     ORA  $1182
47E8: F0 03        BEQ  $47ED
47EA: 4C 01 64     JMP  $6401
47ED: AD 86 11     LDA  $1186
47F0: F0 10        BEQ  $4802
47F2: A5 39        LDA  $39
47F4: F0 03        BEQ  $47F9
47F6: 4C 01 64     JMP  $6401
47F9: A0 0A        LDY  #$0A
47FB: 20 31 93     JSR  $9331
47FE: A9 06        LDA  #$06
4800: D0 2C        BNE  $482E
4802: AD 88 11     LDA  $1188
4805: 0A           ASL  A
4806: A8           TAY  
4807: B1 26        LDA  ($26),Y
4809: 85 04        STA  $04
480B: C8           INY  
480C: B1 26        LDA  ($26),Y
480E: 85 05        STA  $05
4810: A4 12        LDY  $12
4812: E6 12        INC  $12
4814: B9 00 08     LDA  $0800,Y
4817: 29 0F        AND  #$0F
4819: A8           TAY  
481A: B1 04        LDA  ($04),Y
481C: A8           TAY  
481D: A5 1A        LDA  $1A
481F: 29 01        AND  #$01
4821: F0 08        BEQ  $482B
4823: 98           TYA  
4824: B7 04        LAX  $04,Y
4826: 4A           LSR  A
4827: 4C C2 61     JMP  $61C2
482A: 98           TYA  
482B: 29 0F        AND  #$0F
482D: A8           TAY  
482E: B9 23 34     LDA  $3423,Y
4831: D0 07        BNE  $483A
4833: A5 39        LDA  $39
4835: F0 03        BEQ  $483A
4837: 4C 01 64     JMP  $6401
483A: 94 3D        STY  $3D,X
483C: F6 36        DEC  $36,X
483E: B9 0E 11     LDA  $110E,Y
4841: 9D 27 D0     STA  $D027,X
4844: A9 21        LDA  #$21
4846: 8D 59 61     STA  $6159
4849: A9 00        LDA  #$00
484B: 95 6D        STA  $6D,X
484D: 95 7C        STA  $7C,X
484F: 95 66        STA  $66,X
4851: 8D 86 11     STA  $1186
4854: 8D 8E 11     STA  $118E
4857: 95 4E        STA  $4E,X
4859: 8D 90 11     STA  $1190
485C: B9 23 34     LDA  $3423,Y
485F: F0 33        BEQ  $4894
4861: A4 12        LDY  $12
4863: E6 12        INC  $12
4865: B9 00 08     LDA  $0800,Y
4868: 29 07        AND  #$07
486A: 38           SEC  
486B: C9 05        CMP  #$05
486D: B0 F2        BCS  $4861
486F: AC 72 11     LDY  $1172
4872: D0 04        BNE  $4878
4874: C9 02        CMP  #$02
4876: F0 E9        BEQ  $4861
4878: 85 17        STA  $17
487A: 0A           ASL  A
487B: 18           CLC  
487C: 65 17        ADC  $17
487E: 65 1C        ADC  $1C
4880: A8           TAY  
4881: B9 2E 34     LDA  $342E,Y
4884: CD 42 64     CMP  $6442
4887: F0 D8        BEQ  $4861
4889: 8D 42 64     STA  $6442
488C: 95 40        STA  $40,X
488E: 8D 8C 11     STA  $118C
4891: 4C 61 62     JMP  $6261
4894: E6 39        INC  $39
4896: 8E 8A 11     STX  $118A
4899: B9 69 34     LDA  $3469,Y
489C: A8           TAY  
489D: B9 74 34     LDA  $3474,Y
48A0: 85 02        STA  $02
48A2: B9 75 34     LDA  $3475,Y
48A5: 85 03        STA  $03
48A7: A4 12        LDY  $12
48A9: E6 12        INC  $12
48AB: B9 00 08     LDA  $0800,Y
48AE: 29 0F        AND  #$0F
48B0: A8           TAY  
48B1: B1 02        LDA  ($02),Y
48B3: 95 79        STA  $79,X
48B5: A8           TAY  
48B6: B9 53 34     LDA  $3453,Y
48B9: 95 4E        STA  $4E,X
48BB: 8D 90 11     STA  $1190
48BE: 38           SEC  
48BF: 98           TYA  
48C0: C9 04        CMP  #$04
48C2: 90 B4        BCC  $4878
48C4: B9 3D 34     LDA  $343D,Y
48C7: 95 40        STA  $40,X
48C9: 8D 8C 11     STA  $118C
48CC: 20 50 64     JSR  $6450
48CF: A5 87        LDA  $87
48D1: 95 51        STA  $51,X
48D3: A5 88        LDA  $88
48D5: 95 58        STA  $58,X
48D7: AD 92 11     LDA  $1192
48DA: 95 5F        STA  $5F,X
48DC: 20 8B 65     JSR  $658B
48DF: 4C 01 64     JMP  $6401
48E2: B5 51        LDA  $51,X
48E4: 38           SEC  
48E5: B4 5F        LDY  $5F,X
48E7: D0 06        BNE  $48EF
48E9: C9 14        CMP  #$14
48EB: 90 11        BCC  $48FE
48ED: B0 04        BCS  $48F3
48EF: C9 40        CMP  #$40
48F1: B0 0B        BCS  $48FE
48F3: B5 58        LDA  $58,X
48F5: 38           SEC  
48F6: C9 36        CMP  #$36
48F8: 90 04        BCC  $48FE
48FA: C9 C4        CMP  #$C4
48FC: 90 2D        BCC  $492B
48FE: A9 00        LDA  #$00
4900: 95 36        STA  $36,X
4902: 95 47        STA  $47,X
4904: A4 15        LDY  $15
4906: 99 01 D0     STA  $D001,Y
4909: B4 3D        LDY  $3D,X
490B: A5 83        LDA  $83
490D: F0 0D        BEQ  $491C
490F: C0 02        CPY  #$02
4911: D0 09        BNE  $491C
4913: B5 6D        LDA  $6D,X
4915: D0 05        BNE  $491C
4917: A9 06        LDA  #$06
4919: 8D 86 11     STA  $1186
491C: B9 23 34     LDA  $3423,Y
491F: 25 39        AND  $39
4921: 85 39        STA  $39
4923: D0 03        BNE  $4928
4925: 8D 07 D0     STA  $D007
4928: 4C 01 64     JMP  $6401
492B: A5 1E        LDA  $1E
492D: F0 44        BEQ  $4973
492F: B4 3D        LDY  $3D,X
4931: C0 06        CPY  #$06
4933: D0 0A        BNE  $493F
4935: 38           SEC  
4936: B5 47        LDA  $47,X
4938: C9 4B        CMP  #$4B
493A: B0 10        BCS  $494C
493C: 4C 29 63     JMP  $6329
493F: B9 23 34     LDA  $3423,Y
4942: F0 08        BEQ  $494C
4944: F6 47        DEC  $47,X
4946: B5 47        LDA  $47,X
4948: C9 65        CMP  #$65
494A: F0 B2        BEQ  $48FE
494C: B5 40        LDA  $40,X
494E: B4 47        LDY  $47,X
4950: A6 1C        LDX  $1C
4952: F0 11        BEQ  $4965
4954: E0 01        CPX  #$01
4956: F0 17        BEQ  $496F
4958: AE 33 11     LDX  $1133
495B: 18           CLC  
495C: 79 6B 2F     ADC  $2F6B,Y
495F: 7D 2D 32     ADC  $322D,X
4962: 4C 04 63     JMP  $6304
4965: AE 33 11     LDX  $1133
4968: 38           SEC  
4969: F9 6B 2F     SBC  $2F6B,Y
496C: FD 2D 32     SBC  $322D,X
496F: A6 14        LDX  $14
4971: 95 40        STA  $40,X
4973: B4 3D        LDY  $3D,X
4975: B9 23 34     LDA  $3423,Y
4978: F0 1A        BEQ  $4994
497A: C0 05        CPY  #$05
497C: D0 6C        BNE  $49EA
497E: A5 1A        LDA  $1A
4980: 29 0F        AND  #$0F
4982: C9 0F        CMP  #$0F
4984: D0 64        BNE  $49EA
4986: B5 40        LDA  $40,X
4988: F0 60        BEQ  $49EA
498A: 30 04        BMI  $4990
498C: F6 40        DEC  $40,X
498E: D0 5A        BNE  $49EA
4990: D6 40        DEC  $40,X
4992: D0 56        BNE  $49EA
4994: F6 47        DEC  $47,X
4996: B5 47        LDA  $47,X
4998: C9 65        CMP  #$65
499A: D0 03        BNE  $499F
499C: 4C 93 62     JMP  $6293
499F: B5 79        LDA  $79,X
49A1: 29 FE        AND  #$FE
49A3: A8           TAY  
49A4: B9 AA 34     LDA  $34AA,Y
49A7: 85 02        STA  $02
49A9: B9 AB 34     LDA  $34AB,Y
49AC: 85 03        STA  $03
49AE: B4 47        LDY  $47,X
49B0: B1 02        LDA  ($02),Y
49B2: 48           PHA  
49B3: B7 04        LAX  $04,Y
49B5: 4A           LSR  A
49B6: A8           TAY  
49B7: B9 C0 34     LDA  $34C0,Y
49BA: 85 17        STA  $17
49BC: B5 79        LDA  $79,X
49BE: 29 01        AND  #$01
49C0: F0 08        BEQ  $49CA
49C2: 38           SEC  
49C3: B5 40        LDA  $40,X
49C5: E5 17        SBC  $17
49C7: 4C 65 63     JMP  $6365
49CA: 18           CLC  
49CB: B5 40        LDA  $40,X
49CD: 65 17        ADC  $17
49CF: 95 40        STA  $40,X
49D1: 68           PLA  
49D2: 29 0F        AND  #$0F
49D4: A8           TAY  
49D5: B9 C0 34     LDA  $34C0,Y
49D8: 18           CLC  
49D9: 75 4E        ADC  $4E,X
49DB: 95 4E        STA  $4E,X
49DD: B5 3D        LDA  $3D,X
49DF: C9 06        CMP  #$06
49E1: D0 06        BNE  $49E9
49E3: B5 47        LDA  $47,X
49E5: 29 01        AND  #$01
49E7: F0 AA        BEQ  $4993
49E9: B5 40        LDA  $40,X
49EB: 8D 8C 11     STA  $118C
49EE: B5 47        LDA  $47,X
49F0: 8D 8E 11     STA  $118E
49F3: B5 4E        LDA  $4E,X
49F5: 8D 90 11     STA  $1190
49F8: 20 50 64     JSR  $6450
49FB: A5 87        LDA  $87
49FD: 95 51        STA  $51,X
49FF: A5 88        LDA  $88
4A01: 95 58        STA  $58,X
4A03: AD 92 11     LDA  $1192
4A06: 95 5F        STA  $5F,X
4A08: B5 6D        LDA  $6D,X
4A0A: F0 15        BEQ  $4A21
4A0C: D6 73        DEC  $73,X
4A0E: 10 5B        BPL  $4A6B
4A10: A9 02        LDA  #$02
4A12: 95 73        STA  $73,X
4A14: D6 70        DEC  $70,X
4A16: 10 53        BPL  $4A6B
4A18: B5 3D        LDA  $3D,X
4A1A: F0 03        BEQ  $4A1F
4A1C: 4C 93 62     JMP  $6293
4A1F: D6 6D        DEC  $6D,X
4A21: B5 7C        LDA  $7C,X
4A23: 05 3A        ORA  $3A
4A25: D0 44        BNE  $4A6B
4A27: B4 3D        LDY  $3D,X
4A29: B9 16 32     LDA  $3216,Y
4A2C: F0 3D        BEQ  $4A6B
4A2E: 38           SEC  
4A2F: A4 12        LDY  $12
4A31: E6 12        INC  $12
4A33: B9 00 08     LDA  $0800,Y
4A36: CD D4 2F     CMP  $2FD4
4A39: B0 30        BCS  $4A6B
4A3B: F6 7C        DEC  $7C,X
4A3D: E6 3A        INC  $3A
4A3F: B5 51        LDA  $51,X
4A41: 85 55        STA  $55
4A43: B5 5F        LDA  $5F,X
4A45: 8D 96 11     STA  $1196
4A48: B5 58        LDA  $58,X
4A4A: 69 08        ADC  #$08
4A4C: 85 5C        STA  $5C
4A4E: A4 12        LDY  $12
4A50: E6 12        INC  $12
4A52: B9 00 08     LDA  $0800,Y
4A55: 48           PHA  
4A56: 29 03        AND  #$03
4A58: A8           TAY  
4A59: 68           PLA  
4A5A: 10 04        BPL  $4A60
4A5C: B9 98 11     LDA  $1198,Y
4A5F: A8           TAY  
4A60: 8C 96 11     STY  $1196
4A63: A9 04        LDA  #$04
4A65: 95 7F        STA  $7F,X
4A67: A8           TAY  
4A68: 20 31 93     JSR  $9331
4A6B: 20 8B 65     JSR  $658B
4A6E: A6 14        LDX  $14
4A70: CA           DEX  
4A71: 30 03        BMI  $4A76
4A73: 4C 69 61     JMP  $6169
4A76: A5 39        LDA  $39
4A78: F0 31        BEQ  $4AAB
4A7A: AE 8A 11     LDX  $118A
4A7D: B5 51        LDA  $51,X
4A7F: 85 54        STA  $54
4A81: B4 47        LDY  $47,X
4A83: B9 10 65     LDA  $6510,Y
4A86: 85 5B        STA  $5B
4A88: B5 5F        LDA  $5F,X
4A8A: 85 62        STA  $62
4A8C: B5 66        LDA  $66,X
4A8E: 85 69        STA  $69
4A90: B5 76        LDA  $76,X
4A92: 0A           ASL  A
4A93: A8           TAY  
4A94: B9 9A 15     LDA  $159A,Y
4A97: 85 04        STA  $04
4A99: B9 9B 15     LDA  $159B,Y
4A9C: 85 05        STA  $05
4A9E: A9 80        LDA  #$80
4AA0: 85 02        STA  $02
4AA2: A9 5D        LDA  #$5D
4AA4: 85 03        STA  $03
4AA6: A0 26        LDY  #$26
4AA8: 20 B5 66     JSR  $66B5
4AAB: 60           RTS  
4AAC: 00           BRK  
4AAD: 00           BRK  
4AAE: 00           BRK  
4AAF: 5C 40 5C     NOP  $5C40,X
4AB2: 80 5C        NOP  #$5C
4AB4: C0 5C        CPY  #$5C
4AB6: 00           BRK  
4AB7: 5D 40 5D     EOR  $5D40,X
4ABA: A9 00        LDA  #$00
4ABC: 8D 92 11     STA  $1192
4ABF: 38           SEC  
4AC0: A9 66        LDA  #$66
4AC2: ED 8E 11     SBC  $118E
4AC5: 85 24        STA  $24
4AC7: AD 8C 11     LDA  $118C
4ACA: D0 04        BNE  $4AD0
4ACC: A9 AC        LDA  #$AC
4ACE: D0 38        BNE  $4B08
4AD0: 10 06        BPL  $4AD8
4AD2: 38           SEC  
4AD3: A9 00        LDA  #$00
4AD5: ED 8C 11     SBC  $118C
4AD8: A8           TAY  
4AD9: B9 63 32     LDA  $3263,Y
4ADC: 85 22        STA  $22
4ADE: B9 D3 32     LDA  $32D3,Y
4AE1: 85 23        STA  $23
4AE3: 20 74 65     JSR  $6574
4AE6: A5 25        LDA  $25
4AE8: 06 25        ASL  $25
4AEA: 18           CLC  
4AEB: 65 25        ADC  $25
4AED: 85 25        STA  $25
4AEF: A9 AC        LDA  #$AC
4AF1: AC 8C 11     LDY  $118C
4AF4: 30 0A        BMI  $4B00
4AF6: 38           SEC  
4AF7: E5 25        SBC  $25
4AF9: B0 0D        BCS  $4B08
4AFB: EE 92 11     INC  $1192
4AFE: D0 08        BNE  $4B08
4B00: 18           CLC  
4B01: 65 25        ADC  $25
4B03: 90 03        BCC  $4B08
4B05: EE 92 11     INC  $1192
4B08: 85 87        STA  $87
4B0A: AC 90 11     LDY  $1190
4B0D: D0 08        BNE  $4B17
4B0F: AC 8E 11     LDY  $118E
4B12: B9 10 65     LDA  $6510,Y
4B15: D0 5E        BNE  $4B75
4B17: AE 8E 11     LDX  $118E
4B1A: 38           SEC  
4B1B: B9 D3 32     LDA  $32D3,Y
4B1E: DD B3 33     CMP  $33B3,X
4B21: F0 04        BEQ  $4B27
4B23: 90 21        BCC  $4B46
4B25: B0 0A        BCS  $4B31
4B27: B9 63 32     LDA  $3263,Y
4B2A: DD 43 33     CMP  $3343,X
4B2D: F0 2C        BEQ  $4B5B
4B2F: 90 15        BCC  $4B46
4B31: 38           SEC  
4B32: B9 63 32     LDA  $3263,Y
4B35: FD 43 33     SBC  $3343,X
4B38: 85 22        STA  $22
4B3A: B9 D3 32     LDA  $32D3,Y
4B3D: FD B3 33     SBC  $33B3,X
4B40: 85 23        STA  $23
4B42: A9 00        LDA  #$00
4B44: F0 19        BEQ  $4B5F
4B46: 38           SEC  
4B47: BD 43 33     LDA  $3343,X
4B4A: F9 63 32     SBC  $3263,Y
4B4D: 85 22        STA  $22
4B4F: BD B3 33     LDA  $33B3,X
4B52: F9 D3 32     SBC  $32D3,Y
4B55: 85 23        STA  $23
4B57: A9 01        LDA  #$01
4B59: D0 04        BNE  $4B5F
4B5B: A9 79        LDA  #$79
4B5D: D0 16        BNE  $4B75
4B5F: 8D A0 11     STA  $11A0
4B62: 20 74 65     JSR  $6574
4B65: A9 79        LDA  #$79
4B67: AC A0 11     LDY  $11A0
4B6A: F0 06        BEQ  $4B72
4B6C: 18           CLC  
4B6D: 65 25        ADC  $25
4B6F: 4C 0B 65     JMP  $650B
4B72: 38           SEC  
4B73: E5 25        SBC  $25
4B75: 85 88        STA  $88
4B77: A6 14        LDX  $14
4B79: 60           RTS  
4B7A: B7 1A        LAX  $1A,Y
4B7C: 79 B7 0F     ADC  $0FB7,Y
4B7F: 7A           NOP  
4B80: B7 0A        LAX  $0A,Y
4B82: 7B B7 08     RRA  $08B7,Y
4B85: 7C B7 05     NOP  $05B7,X
4B88: 7D B7 04     ADC  $04B7,X
4B8B: 7E B7 04     ROR  $04B7,X
4B8E: 7F 80 80     RRA  $8080,X
4B91: 80 81        NOP  #$81
4B93: 81 82        STA  ($82,X)
4B95: 82 83        NOP  #$83
4B97: 83 84        SAX  ($84,X)
4B99: 85 86        STA  $86
4B9B: 87 88        SAX  $88
4B9D: 89 8A        NOP  #$8A
4B9F: 8B 8D        ANE  #$8D
4BA1: 8F 91 94     SAX  $9491
4BA4: 98           TYA  
4BA5: 9C A1 A9     SHY  $A9A1,X
4BA8: B3 C2        LAX  ($C2),Y
4BAA: DC A5 22     NOP  $22A5,X
4BAD: 85 25        STA  $25
4BAF: A5 23        LDA  $23
4BB1: A2 07        LDX  #$07
4BB3: 06 25        ASL  $25
4BB5: 2A           ROL  A
4BB6: C5 24        CMP  $24
4BB8: 90 04        BCC  $4BBE
4BBA: E5 24        SBC  $24
4BBC: E6 25        INC  $25
4BBE: CA           DEX  
4BBF: 10 F2        BPL  $4BB3
4BC1: 60           RTS  
4BC2: B5 7C        LDA  $7C,X
4BC4: F0 35        BEQ  $4BFB
4BC6: A9 02        LDA  #$02
4BC8: 9D 27 D0     STA  $D027,X
4BCB: B5 7F        LDA  $7F,X
4BCD: 0A           ASL  A
4BCE: A8           TAY  
4BCF: B9 CC 15     LDA  $15CC,Y
4BD2: 85 04        STA  $04
4BD4: B9 CD 15     LDA  $15CD,Y
4BD7: 85 05        STA  $05
4BD9: D6 7F        DEC  $7F,X
4BDB: 10 0E        BPL  $4BEB
4BDD: D6 7C        DEC  $7C,X
4BDF: 10 0A        BPL  $4BEB
4BE1: D6 7C        DEC  $7C,X
4BE3: B4 3D        LDY  $3D,X
4BE5: B9 0E 11     LDA  $110E,Y
4BE8: 9D 27 D0     STA  $D027,X
4BEB: B4 47        LDY  $47,X
4BED: B9 51 66     LDA  $6651,Y
4BF0: 95 76        STA  $76,X
4BF2: A8           TAY  
4BF3: B9 21 32     LDA  $3221,Y
4BF6: 95 66        STA  $66,X
4BF8: 4C 22 66     JMP  $6622
4BFB: B5 3D        LDA  $3D,X
4BFD: 0A           ASL  A
4BFE: A8           TAY  
4BFF: B5 6D        LDA  $6D,X
4C01: 0A           ASL  A
4C02: AA           TAX  
4C03: BD 4C 14     LDA  $144C,X
4C06: 85 04        STA  $04
4C08: BD 4D 14     LDA  $144D,X
4C0B: 85 05        STA  $05
4C0D: B1 04        LDA  ($04),Y
4C0F: 85 02        STA  $02
4C11: C8           INY  
4C12: B1 04        LDA  ($04),Y
4C14: 85 03        STA  $03
4C16: A6 14        LDX  $14
4C18: B4 47        LDY  $47,X
4C1A: B9 51 66     LDA  $6651,Y
4C1D: 95 76        STA  $76,X
4C1F: A8           TAY  
4C20: B9 21 32     LDA  $3221,Y
4C23: 95 66        STA  $66,X
4C25: B5 76        LDA  $76,X
4C27: 0A           ASL  A
4C28: A8           TAY  
4C29: B5 6D        LDA  $6D,X
4C2B: D0 13        BNE  $4C40
4C2D: B1 02        LDA  ($02),Y
4C2F: 85 04        STA  $04
4C31: C8           INY  
4C32: B1 02        LDA  ($02),Y
4C34: 85 05        STA  $05
4C36: B4 3D        LDY  $3D,X
4C38: B9 0E 11     LDA  $110E,Y
4C3B: 9D 27 D0     STA  $D027,X
4C3E: D0 19        BNE  $4C59
4C40: B5 70        LDA  $70,X
4C42: 0A           ASL  A
4C43: A8           TAY  
4C44: B1 02        LDA  ($02),Y
4C46: 85 04        STA  $04
4C48: C8           INY  
4C49: B1 02        LDA  ($02),Y
4C4B: 85 05        STA  $05
4C4D: 38           SEC  
4C4E: B5 3D        LDA  $3D,X
4C50: C9 02        CMP  #$02
4C52: 90 05        BCC  $4C59
4C54: A9 02        LDA  #$02
4C56: 9D 27 D0     STA  $D027,X
4C59: A5 15        LDA  $15
4C5B: 0A           ASL  A
4C5C: 85 17        STA  $17
4C5E: AD DC 67     LDA  $67DC
4C61: 0A           ASL  A
4C62: 18           CLC  
4C63: 65 17        ADC  $17
4C65: A8           TAY  
4C66: B9 44 64     LDA  $6444,Y
4C69: 85 02        STA  $02
4C6B: B9 45 64     LDA  $6445,Y
4C6E: 85 03        STA  $03
4C70: B5 3D        LDA  $3D,X
4C72: F0 0C        BEQ  $4C80
4C74: C9 01        CMP  #$01
4C76: F0 08        BEQ  $4C80
4C78: C9 0A        CMP  #$0A
4C7A: F0 08        BEQ  $4C84
4C7C: 20 B5 66     JSR  $66B5
4C7F: 60           RTS  
4C80: 20 D5 66     JSR  $66D5
4C83: 60           RTS  
4C84: 20 01 67     JSR  $6701
4C87: 60           RTS  
4C88: B7 0A        LAX  $0A,Y
4C8A: 00           BRK  
4C8B: B7 0A        LAX  $0A,Y
4C8D: 01 B7        ORA  ($B7,X)
4C8F: 0A           ASL  A
4C90: 02           JAM  
4C91: B7 0A        LAX  $0A,Y
4C93: 03 B7        SLO  ($B7,X)
4C95: 0A           ASL  A
4C96: 04 B7        NOP  $B7
4C98: 0A           ASL  A
4C99: 05 B7        ORA  $B7
4C9B: 0A           ASL  A
4C9C: 06 B7        ASL  $B7
4C9E: 0A           ASL  A
4C9F: 07 B7        SLO  $B7
4CA1: 0A           ASL  A
4CA2: 08           PHP  
4CA3: B7 0A        LAX  $0A,Y
4CA5: 09 A5        ORA  #$A5
4CA7: 04 8D        NOP  $8D
4CA9: CC 66 A5     CPY  $A566
4CAC: 05 8D        ORA  $8D
4CAE: CD 66 A5     CMP  $A566
4CB1: 02           JAM  
4CB2: 8D CF 66     STA  $66CF
4CB5: A5 03        LDA  $03
4CB7: 8D D0 66     STA  $66D0
4CBA: A0 26        LDY  #$26
4CBC: B9 00 10     LDA  $1000,Y
4CBF: 99 00 10     STA  $1000,Y
4CC2: 88           DEY  
4CC3: 10 F7        BPL  $4CBC
4CC5: 60           RTS  
4CC6: A5 04        LDA  $04
4CC8: 8D EE 66     STA  $66EE
4CCB: A5 05        LDA  $05
4CCD: 8D EF 66     STA  $66EF
4CD0: A5 02        LDA  $02
4CD2: 8D F6 66     STA  $66F6
4CD5: A5 03        LDA  $03
4CD7: 8D F7 66     STA  $66F7
4CDA: A0 26        LDY  #$26
4CDC: A6 12        LDX  $12
4CDE: B9 00 10     LDA  $1000,Y
4CE1: F0 03        BEQ  $4CE6
4CE3: 3D 00 08     AND  $0800,X
4CE6: 99 00 10     STA  $1000,Y
4CE9: E8           INX  
4CEA: 88           DEY  
4CEB: 10 F1        BPL  $4CDE
4CED: 86 12        STX  $12
4CEF: A6 14        LDX  $14
4CF1: 60           RTS  
4CF2: A0 26        LDY  #$26
4CF4: AD 4F 61     LDA  $614F
4CF7: 0A           ASL  A
4CF8: AA           TAX  
4CF9: BD 50 14     LDA  $1450,X
4CFC: 8D 3A 67     STA  $673A
4CFF: BD 51 14     LDA  $1451,X
4D02: 8D 3B 67     STA  $673B
4D05: A5 04        LDA  $04
4D07: 8D 2F 67     STA  $672F
4D0A: A5 05        LDA  $05
4D0C: 8D 30 67     STA  $6730
4D0F: A5 02        LDA  $02
4D11: 8D 32 67     STA  $6732
4D14: 8D 3D 67     STA  $673D
4D17: A5 03        LDA  $03
4D19: 8D 33 67     STA  $6733
4D1C: 8D 3E 67     STA  $673E
4D1F: B9 00 10     LDA  $1000,Y
4D22: 99 00 10     STA  $1000,Y
4D25: 88           DEY  
4D26: C0 0E        CPY  #$0E
4D28: D0 F5        BNE  $4D1F
4D2A: B9 00 10     LDA  $1000,Y
4D2D: 99 00 10     STA  $1000,Y
4D30: 88           DEY  
4D31: 10 F7        BPL  $4D2A
4D33: A6 14        LDX  $14
4D35: 60           RTS  
4D36: AD DC 67     LDA  $67DC
4D39: 49 01        EOR  #$01
4D3B: 8D DC 67     STA  $67DC
4D3E: A2 06        LDX  #$06
4D40: B5 36        LDA  $36,X
4D42: D0 0C        BNE  $4D50
4D44: AD 15 D0     LDA  $D015
4D47: 3D C6 67     AND  $67C6,X
4D4A: 8D 15 D0     STA  $D015
4D4D: 4C BA 67     JMP  $67BA
4D50: 8A           TXA  
4D51: 0A           ASL  A
4D52: 85 15        STA  $15
4D54: 18           CLC  
4D55: 6D DC 67     ADC  $67DC
4D58: A8           TAY  
4D59: B9 CE 67     LDA  $67CE,Y
4D5C: 9D F8 5B     STA  $5BF8,X
4D5F: B5 58        LDA  $58,X
4D61: A4 15        LDY  $15
4D63: 99 01 D0     STA  $D001,Y
4D66: B4 66        LDY  $66,X
4D68: B5 51        LDA  $51,X
4D6A: 38           SEC  
4D6B: F9 2B 32     SBC  $322B,Y
4D6E: A4 15        LDY  $15
4D70: 99 00 D0     STA  $D000,Y
4D73: B0 09        BCS  $4D7E
4D75: AD 10 D0     LDA  $D010
4D78: B4 5F        LDY  $5F,X
4D7A: F0 09        BEQ  $4D85
4D7C: D0 0C        BNE  $4D8A
4D7E: AD 10 D0     LDA  $D010
4D81: B4 5F        LDY  $5F,X
4D83: F0 05        BEQ  $4D8A
4D85: 1D BE 67     ORA  $67BE,X
4D88: D0 03        BNE  $4D8D
4D8A: 3D C6 67     AND  $67C6,X
4D8D: 8D 10 D0     STA  $D010
4D90: AD 1D D0     LDA  $D01D
4D93: B4 66        LDY  $66,X
4D95: F0 05        BEQ  $4D9C
4D97: 1D BE 67     ORA  $67BE,X
4D9A: D0 03        BNE  $4D9F
4D9C: 3D C6 67     AND  $67C6,X
4D9F: 8D 1D D0     STA  $D01D
4DA2: AD 15 D0     LDA  $D015
4DA5: 1D BE 67     ORA  $67BE,X
4DA8: 8D 15 D0     STA  $D015
4DAB: CA           DEX  
4DAC: 10 92        BPL  $4D40
4DAE: 60           RTS  
4DAF: 01 02        ORA  ($02,X)
4DB1: 04 08        NOP  $08
4DB3: 10 20        BPL  $4DD5
4DB5: 40           RTI  
4DB6: 80 FE        NOP  #$FE
4DB8: FD FB F7     SBC  $F7FB,X
4DBB: EF DF BF     ISB  $BFDF
4DBE: 7F 71 70     RRA  $7071,X
4DC1: 73 72        RRA  ($72),Y
4DC3: 74 75        NOP  $75,X
4DC5: 76 76        ROR  $76,X
4DC7: B7 04        LAX  $04,Y
4DC9: 77 78        RRA  $78,X
4DCB: 78           SEI  
4DCC: 00           BRK  
4DCD: 00           BRK  
4DCE: 8D FF 08     STA  $08FF
4DD1: 20 3C CA     JSR  $CA3C
4DD4: 20 1A 92     JSR  $921A
4DD7: A9 01        LDA  #$01
4DD9: 8D 72 11     STA  $1172
4DDC: 20 FE 92     JSR  $92FE
4DDF: A9 01        LDA  #$01
4DE1: 20 D1 93     JSR  $93D1
4DE4: 20 23 95     JSR  $9523
4DE7: A9 15        LDA  #$15
4DE9: 85 1D        STA  $1D
4DEB: 20 2D 95     JSR  $952D
4DEE: C6 1D        DEC  $1D
4DF0: A5 1D        LDA  $1D
4DF2: C9 05        CMP  #$05
4DF4: D0 F3        BNE  $4DE9
4DF6: A9 01        LDA  #$01
4DF8: 8D 58 DB     STA  $DB58
4DFB: 8D 59 DB     STA  $DB59
4DFE: 8D 69 DB     STA  $DB69
4E01: 8D AA DB     STA  $DBAA
4E04: 8D AB DB     STA  $DBAB
4E07: A9 00        LDA  #$00
4E09: 8D 84 11     STA  $1184
4E0C: 20 3E 6A     JSR  $6A3E
4E0F: 20 78 68     JSR  $6878
4E12: 20 45 CA     JSR  $CA45
4E15: 20 E3 60     JSR  $60E3
4E18: 20 9B 68     JSR  $689B
4E1B: 20 68 69     JSR  $6968
4E1E: 20 16 69     JSR  $6916
4E21: AD 63 69     LDA  $6963
4E24: D0 39        BNE  $4E5F
4E26: AD 64 69     LDA  $6964
4E29: D0 31        BNE  $4E5C
4E2B: AD 65 69     LDA  $6965
4E2E: F0 0F        BEQ  $4E3F
4E30: EE 84 11     INC  $1184
4E33: AD 84 11     LDA  $1184
4E36: C9 03        CMP  #$03
4E38: D0 02        BNE  $4E3C
4E3A: A9 00        LDA  #$00
4E3C: 8D 84 11     STA  $1184
4E3F: AD 84 11     LDA  $1184
4E42: 18           CLC  
4E43: 69 01        ADC  #$01
4E45: 09 30        ORA  #$30
4E47: 8D 69 5B     STA  $5B69
4E4A: 20 4C 93     JSR  $934C
4E4D: 90 13        BCC  $4E62
4E4F: 20 FE 92     JSR  $92FE
4E52: EE FF 08     INC  $08FF
4E55: AD FF 08     LDA  $08FF
4E58: C9 02        CMP  #$02
4E5A: D0 06        BNE  $4E62
4E5C: 4C A9 6D     JMP  $6DA9
4E5F: 4C F1 71     JMP  $71F1
4E62: 20 1A 92     JSR  $921A
4E65: 4C 25 68     JMP  $6825
4E68: A2 04        LDX  #$04
4E6A: 86 14        STX  $14
4E6C: 8A           TXA  
4E6D: 0A           ASL  A
4E6E: AA           TAX  
4E6F: BD 02 69     LDA  $6902,X
4E72: 85 04        STA  $04
4E74: BD 03 69     LDA  $6903,X
4E77: 85 05        STA  $05
4E79: BD 0C 69     LDA  $690C,X
4E7C: 85 02        STA  $02
4E7E: BD 0D 69     LDA  $690D,X
4E81: 85 03        STA  $03
4E83: 20 B5 66     JSR  $66B5
4E86: A6 14        LDX  $14
4E88: CA           DEX  
4E89: 10 DF        BPL  $4E6A
4E8B: AD 14 14     LDA  $1414
4E8E: 85 02        STA  $02
4E90: AD 15 14     LDA  $1415
4E93: 85 03        STA  $03
4E95: A0 12        LDY  #$12
4E97: B1 02        LDA  ($02),Y
4E99: 85 04        STA  $04
4E9B: C8           INY  
4E9C: B1 02        LDA  ($02),Y
4E9E: 85 05        STA  $05
4EA0: A9 00        LDA  #$00
4EA2: 85 02        STA  $02
4EA4: A9 5C        LDA  #$5C
4EA6: 85 03        STA  $03
4EA8: 20 B5 66     JSR  $66B5
4EAB: AD 1A 14     LDA  $141A
4EAE: 85 02        STA  $02
4EB0: AD 1B 14     LDA  $141B
4EB3: 85 03        STA  $03
4EB5: A0 12        LDY  #$12
4EB7: B1 02        LDA  ($02),Y
4EB9: 85 04        STA  $04
4EBB: C8           INY  
4EBC: B1 02        LDA  ($02),Y
4EBE: 85 05        STA  $05
4EC0: A9 C0        LDA  #$C0
4EC2: 85 02        STA  $02
4EC4: A9 5C        LDA  #$5C
4EC6: 85 03        STA  $03
4EC8: 20 B5 66     JSR  $66B5
4ECB: A9 DE        LDA  #$DE
4ECD: 85 04        STA  $04
4ECF: A9 16        LDA  #$16
4ED1: 85 05        STA  $05
4ED3: A9 80        LDA  #$80
4ED5: 85 02        STA  $02
4ED7: A9 5D        LDA  #$5D
4ED9: 85 03        STA  $03
4EDB: 20 D5 66     JSR  $66D5
4EDE: A9 D6        LDA  #$D6
4EE0: 85 04        STA  $04
4EE2: A9 21        LDA  #$21
4EE4: 85 05        STA  $05
4EE6: A9 00        LDA  #$00
4EE8: 85 02        STA  $02
4EEA: A9 5E        LDA  #$5E
4EEC: 85 03        STA  $03
4EEE: 20 01 67     JSR  $6701
4EF1: 60           RTS  
4EF2: FB 1A BE     ISB  $BE1A,Y
4EF5: 1B CA 1E     SLO  $1ECA,Y
4EF8: 8D 1F 13     STA  $131F
4EFB: 21 40        AND  ($40,X)
4EFD: 5C 80 5C     NOP  $5C80,X
4F00: 00           BRK  
4F01: 5D 40 5D     EOR  $5D40,X
4F04: C0 5D        CPY  #$5D
4F06: A9 00        LDA  #$00
4F08: 8D 63 69     STA  $6963
4F0B: 8D 64 69     STA  $6964
4F0E: 8D 65 69     STA  $6965
4F11: AD 66 69     LDA  $6966
4F14: F0 04        BEQ  $4F1A
4F16: CE 66 69     DEC  $6966
4F19: 60           RTS  
4F1A: AD 72 11     LDA  $1172
4F1D: C9 04        CMP  #$04
4F1F: F0 05        BEQ  $4F26
4F21: AD 74 11     LDA  $1174
4F24: F0 07        BEQ  $4F2D
4F26: AD 76 11     LDA  $1176
4F29: C9 85        CMP  #$85
4F2B: D0 05        BNE  $4F32
4F2D: EE 63 69     INC  $6963
4F30: D0 1B        BNE  $4F4D
4F32: C9 86        CMP  #$86
4F34: D0 05        BNE  $4F3B
4F36: EE 64 69     INC  $6964
4F39: D0 12        BNE  $4F4D
4F3B: C9 87        CMP  #$87
4F3D: F0 0B        BEQ  $4F4A
4F3F: AD 72 11     LDA  $1172
4F42: C9 04        CMP  #$04
4F44: F0 0C        BEQ  $4F52
4F46: A5 1B        LDA  $1B
4F48: F0 08        BEQ  $4F52
4F4A: EE 65 69     INC  $6965
4F4D: A9 10        LDA  #$10
4F4F: 8D 66 69     STA  $6966
4F52: 60           RTS  
4F53: 00           BRK  
4F54: 00           BRK  
4F55: 00           BRK  
4F56: 10 00        BPL  $4F58
4F58: AD 76 11     LDA  $1176
4F5B: C9 01        CMP  #$01
4F5D: F0 01        BEQ  $4F60
4F5F: 60           RTS  
4F60: 68           PLA  
4F61: 68           PLA  
4F62: A9 03        LDA  #$03
4F64: 8D 72 11     STA  $1172
4F67: A9 00        LDA  #$00
4F69: 8D FB 10     STA  $10FB
4F6C: 20 FE 92     JSR  $92FE
4F6F: 20 3C CA     JSR  $CA3C
4F72: 20 23 95     JSR  $9523
4F75: A9 19        LDA  #$19
4F77: 20 2D 95     JSR  $952D
4F7A: A9 18        LDA  #$18
4F7C: 20 2D 95     JSR  $952D
4F7F: A9 17        LDA  #$17
4F81: 20 2D 95     JSR  $952D
4F84: A9 16        LDA  #$16
4F86: 20 2D 95     JSR  $952D
4F89: 20 3E 6A     JSR  $6A3E
4F8C: A9 31        LDA  #$31
4F8E: A2 08        LDX  #$08
4F90: 8D 4A 59     STA  $594A
4F93: 8E 4A D9     STX  $D94A
4F96: 8D B1 5A     STA  $5AB1
4F99: 8E B1 DA     STX  $DAB1
4F9C: A9 32        LDA  #$32
4F9E: 8D 72 59     STA  $5972
4FA1: 8E 72 D9     STX  $D972
4FA4: A9 33        LDA  #$33
4FA6: 8D 9A 59     STA  $599A
4FA9: 8E 9A D9     STX  $D99A
4FAC: A9 34        LDA  #$34
4FAE: 8D C2 59     STA  $59C2
4FB1: 8E C2 D9     STX  $D9C2
4FB4: A9 35        LDA  #$35
4FB6: 8D EA 59     STA  $59EA
4FB9: 8E EA D9     STX  $D9EA
4FBC: A9 36        LDA  #$36
4FBE: 8D 12 5A     STA  $5A12
4FC1: 8E 12 DA     STX  $DA12
4FC4: A9 37        LDA  #$37
4FC6: 8D 3A 5A     STA  $5A3A
4FC9: 8E 3A DA     STX  $DA3A
4FCC: A9 38        LDA  #$38
4FCE: 8D 62 5A     STA  $5A62
4FD1: 8E 62 DA     STX  $DA62
4FD4: A9 39        LDA  #$39
4FD6: 8D 8A 5A     STA  $5A8A
4FD9: 8E 8A DA     STX  $DA8A
4FDC: A9 30        LDA  #$30
4FDE: 8D B2 5A     STA  $5AB2
4FE1: 8E B2 DA     STX  $DAB2
4FE4: AD 97 76     LDA  $7697
4FE7: 8D D0 6A     STA  $6AD0
4FEA: AD 98 76     LDA  $7698
4FED: 8D D1 6A     STA  $6AD1
4FF0: 20 FC 95     JSR  $95FC
4FF3: A0 00        LDY  #$00
4FF5: C8           INY  
4FF6: B9 CA 6A     LDA  $6ACA,Y
4FF9: AA           TAX  
4FFA: 29 0F        AND  #$0F
4FFC: 09 30        ORA  #$30
4FFE: 99 5D 5B     STA  $5B5D,Y
5001: A9 01        LDA  #$01
5003: 99 5D DB     STA  $DB5D,Y
5006: 8A           TXA  
5007: 10 EC        BPL  $4FF5
5009: 20 45 CA     JSR  $CA45
500C: 20 0C 7B     JSR  $7B0C
500F: 20 49 6A     JSR  $6A49
5012: A9 00        LDA  #$00
5014: 8D 76 11     STA  $1176
5017: 20 1A 92     JSR  $921A
501A: AD 76 11     LDA  $1176
501D: 05 1B        ORA  $1B
501F: D0 05        BNE  $5026
5021: AD 74 11     LDA  $1174
5024: D0 F1        BNE  $5017
5026: A9 00        LDA  #$00
5028: 8D FF 08     STA  $08FF
502B: 4C 67 60     JMP  $6067
502E: A9 02        LDA  #$02
5030: 20 2D 95     JSR  $952D
5033: A9 03        LDA  #$03
5035: 20 2D 95     JSR  $952D
5038: 60           RTS  
5039: A2 09        LDX  #$09
503B: 86 14        STX  $14
503D: 18           CLC  
503E: BD 59 0D     LDA  $0D59,X
5041: 69 40        ADC  #$40
5043: 85 04        STA  $04
5045: 85 06        STA  $06
5047: BD 71 0D     LDA  $0D71,X
504A: 69 59        ADC  #$59
504C: 85 05        STA  $05
504E: 18           CLC  
504F: 69 80        ADC  #$80
5051: 85 07        STA  $07
5053: 8A           TXA  
5054: 0A           ASL  A
5055: AA           TAX  
5056: 85 15        STA  $15
5058: BD 36 6B     LDA  $6B36,X
505B: 8D D0 6A     STA  $6AD0
505E: BD 37 6B     LDA  $6B37,X
5061: 8D D1 6A     STA  $6AD1
5064: 20 FC 95     JSR  $95FC
5067: A0 1B        LDY  #$1B
5069: A2 00        LDX  #$00
506B: C8           INY  
506C: E8           INX  
506D: BD CA 6A     LDA  $6ACA,X
5070: 29 0F        AND  #$0F
5072: 09 30        ORA  #$30
5074: 91 04        STA  ($04),Y
5076: A9 01        LDA  #$01
5078: 91 06        STA  ($06),Y
507A: BD CA 6A     LDA  $6ACA,X
507D: 10 EC        BPL  $506B
507F: A5 15        LDA  $15
5081: 18           CLC  
5082: 65 14        ADC  $14
5084: AA           TAX  
5085: BD 4A 6B     LDA  $6B4A,X
5088: A0 0F        LDY  #$0F
508A: 91 04        STA  ($04),Y
508C: A9 01        LDA  #$01
508E: 91 06        STA  ($06),Y
5090: BD 4B 6B     LDA  $6B4B,X
5093: C8           INY  
5094: 91 04        STA  ($04),Y
5096: A9 01        LDA  #$01
5098: 91 06        STA  ($06),Y
509A: BD 4C 6B     LDA  $6B4C,X
509D: C8           INY  
509E: 91 04        STA  ($04),Y
50A0: A9 01        LDA  #$01
50A2: 91 06        STA  ($06),Y
50A4: A6 14        LDX  $14
50A6: A0 16        LDY  #$16
50A8: BD 68 6B     LDA  $6B68,X
50AB: 09 30        ORA  #$30
50AD: 91 04        STA  ($04),Y
50AF: A9 01        LDA  #$01
50B1: 91 06        STA  ($06),Y
50B3: CA           DEX  
50B4: 30 03        BMI  $50B9
50B6: 4C 4B 6A     JMP  $6A4B
50B9: 60           RTS  
50BA: B7 36        LAX  $36,Y
50BC: 00           BRK  
50BD: B7 36        LAX  $36,Y
50BF: FF B7 14     ISB  $14B7,X
50C2: 00           BRK  
50C3: B7 1E        LAX  $1E,Y
50C5: 2E B7 18     ROL  $18B7
50C8: 00           BRK  
50C9: B7 40        LAX  $40,Y
50CB: FF B7 16     ISB  $16B7,X
50CE: 00           BRK  
50CF: 38           SEC  
50D0: A2 00        LDX  #$00
50D2: A5 47        LDA  $47
50D4: C5 48        CMP  $48
50D6: B0 05        BCS  $50DD
50D8: A2 01        LDX  #$01
50DA: A5 48        LDA  $48
50DC: 38           SEC  
50DD: C5 49        CMP  $49
50DF: B0 02        BCS  $50E3
50E1: A2 02        LDX  #$02
50E3: B5 3D        LDA  $3D,X
50E5: C9 01        CMP  #$01
50E7: F0 26        BEQ  $510F
50E9: AD 1D 95     LDA  $951D
50EC: 38           SEC  
50ED: C9 56        CMP  #$56
50EF: 90 24        BCC  $5115
50F1: F0 02        BEQ  $50F5
50F3: B0 24        BCS  $5119
50F5: B5 40        LDA  $40,X
50F7: F0 08        BEQ  $5101
50F9: C9 01        CMP  #$01
50FB: F0 04        BEQ  $5101
50FD: C9 FF        CMP  #$FF
50FF: D0 0A        BNE  $510B
5101: A9 01        LDA  #$01
5103: 85 1B        STA  $1B
5105: A9 00        LDA  #$00
5107: 8D 74 11     STA  $1174
510A: 60           RTS  
510B: A9 01        LDA  #$01
510D: D0 0C        BNE  $511B
510F: B5 40        LDA  $40,X
5111: F0 10        BEQ  $5123
5113: 30 04        BMI  $5119
5115: A9 05        LDA  #$05
5117: D0 02        BNE  $511B
5119: A9 09        LDA  #$09
511B: 85 1B        STA  $1B
511D: A9 01        LDA  #$01
511F: 8D 74 11     STA  $1174
5122: 60           RTS  
5123: B5 47        LDA  $47,X
5125: C9 50        CMP  #$50
5127: B0 04        BCS  $512D
5129: A9 01        LDA  #$01
512B: D0 EE        BNE  $511B
512D: A9 02        LDA  #$02
512F: D0 EA        BNE  $511B
5131: AD 9C 11     LDA  $119C
5134: F0 03        BEQ  $5139
5136: CE 9C 11     DEC  $119C
5139: A5 3B        LDA  $3B
513B: D0 3C        BNE  $5179
513D: AD 9C 11     LDA  $119C
5140: 0D 82 11     ORA  $1182
5143: 0D 80 11     ORA  $1180
5146: 0D 74 11     ORA  $1174
5149: F0 03        BEQ  $514E
514B: 4C 3C 6D     JMP  $6D3C
514E: E6 3B        INC  $3B
5150: A9 60        LDA  #$60
5152: 85 4C        STA  $4C
5154: A8           TAY  
5155: B9 10 65     LDA  $6510,Y
5158: 38           SEC  
5159: E9 08        SBC  #$08
515B: 85 5D        STA  $5D
515D: A9 AC        LDA  #$AC
515F: 85 56        STA  $56
5161: A9 00        LDA  #$00
5163: 85 64        STA  $64
5165: A9 19        LDA  #$19
5167: 8D 9C 11     STA  $119C
516A: A0 01        LDY  #$01
516C: 20 31 93     JSR  $9331
516F: 18           CLC  
5170: A5 86        LDA  $86
5172: 69 10        ADC  #$10
5174: 85 86        STA  $86
5176: 4C 3C 6D     JMP  $6D3C
5179: AD 9F 6D     LDA  $6D9F
517C: F0 2A        BEQ  $51A8
517E: AE A1 6D     LDX  $6DA1
5181: B5 3D        LDA  $3D,X
5183: 38           SEC  
5184: C9 08        CMP  #$08
5186: 90 08        BCC  $5190
5188: A0 05        LDY  #$05
518A: 20 31 93     JSR  $9331
518D: 4C B9 6C     JMP  $6CB9
5190: B5 6D        LDA  $6D,X
5192: D0 14        BNE  $51A8
5194: A0 05        LDY  #$05
5196: 20 31 93     JSR  $9331
5199: A9 0E        LDA  #$0E
519B: 95 70        STA  $70,X
519D: F6 6D        DEC  $6D,X
519F: B4 3D        LDY  $3D,X
51A1: B9 58 32     LDA  $3258,Y
51A4: 85 84        STA  $84
51A6: 10 0A        BPL  $51B2
51A8: C6 4C        DEC  $4C
51AA: C6 4C        DEC  $4C
51AC: A5 4C        LDA  $4C
51AE: C9 3C        CMP  #$3C
51B0: B0 62        BCS  $5214
51B2: A9 00        LDA  #$00
51B4: 85 3B        STA  $3B
51B6: A5 21        LDA  $21
51B8: F0 57        BEQ  $5211
51BA: AD 80 11     LDA  $1180
51BD: D0 52        BNE  $5211
51BF: A5 4C        LDA  $4C
51C1: C9 3C        CMP  #$3C
51C3: B0 4C        BCS  $5211
51C5: A5 56        LDA  $56
51C7: C5 57        CMP  $57
51C9: D0 46        BNE  $5211
51CB: A4 12        LDY  $12
51CD: E6 12        INC  $12
51CF: B9 00 08     LDA  $0800,Y
51D2: 10 3D        BPL  $5211
51D4: EE 9F 76     INC  $769F
51D7: EE A7 6D     INC  $6DA7
51DA: AD 9F 76     LDA  $769F
51DD: CD 18 92     CMP  $9218
51E0: D0 2F        BNE  $5211
51E2: A9 01        LDA  #$01
51E4: 8D 82 11     STA  $1182
51E7: 8D A5 6D     STA  $6DA5
51EA: 85 6D        STA  $6D
51EC: 85 6E        STA  $6E
51EE: 85 6F        STA  $6F
51F0: A9 19        LDA  #$19
51F2: 8D A3 6D     STA  $6DA3
51F5: A9 0E        LDA  #$0E
51F7: 85 70        STA  $70
51F9: 85 71        STA  $71
51FB: 85 72        STA  $72
51FD: A0 03        LDY  #$03
51FF: 20 31 93     JSR  $9331
5202: A0 0B        LDY  #$0B
5204: 20 31 93     JSR  $9331
5207: A9 08        LDA  #$08
5209: 8D 2D D0     STA  $D02D
520C: A9 00        LDA  #$00
520E: 8D A6 11     STA  $11A6
5211: 4C 3C 6D     JMP  $6D3C
5214: A8           TAY  
5215: B9 10 65     LDA  $6510,Y
5218: 38           SEC  
5219: E9 07        SBC  #$07
521B: 85 5D        STA  $5D
521D: A5 1A        LDA  $1A
521F: F0 14        BEQ  $5235
5221: A5 1C        LDA  $1C
5223: F0 0A        BEQ  $522F
5225: C9 01        CMP  #$01
5227: F0 0C        BEQ  $5235
5229: C6 56        DEC  $56
522B: F0 85        BEQ  $51B2
522D: D0 06        BNE  $5235
522F: E6 56        INC  $56
5231: D0 02        BNE  $5235
5233: F0 F6        BEQ  $522B
5235: A5 3A        LDA  $3A
5237: F0 32        BEQ  $526B
5239: A5 55        LDA  $55
523B: 38           SEC  
523C: A4 63        LDY  $63
523E: D0 06        BNE  $5246
5240: C9 14        CMP  #$14
5242: 90 0D        BCC  $5251
5244: B0 04        BCS  $524A
5246: C9 40        CMP  #$40
5248: B0 07        BCS  $5251
524A: 38           SEC  
524B: A5 5C        LDA  $5C
524D: C9 C4        CMP  #$C4
524F: 90 07        BCC  $5258
5251: A9 00        LDA  #$00
5253: 85 3A        STA  $3A
5255: 85 63        STA  $63
5257: 60           RTS  
5258: 18           CLC  
5259: A5 55        LDA  $55
525B: 6D 96 11     ADC  $1196
525E: 85 55        STA  $55
5260: 90 02        BCC  $5264
5262: E6 63        INC  $63
5264: 18           CLC  
5265: A5 5C        LDA  $5C
5267: 69 04        ADC  #$04
5269: 85 5C        STA  $5C
526B: A4 12        LDY  $12
526D: E6 12        INC  $12
526F: A9 28        LDA  #$28
5271: 39 00 08     AND  $0800,Y
5274: 8D DC 5D     STA  $5DDC
5277: C8           INY  
5278: A9 BD        LDA  #$BD
527A: 39 00 08     AND  $0800,Y
527D: 8D DF 5D     STA  $5DDF
5280: C8           INY  
5281: A9 BD        LDA  #$BD
5283: 39 00 08     AND  $0800,Y
5286: 8D E2 5D     STA  $5DE2
5289: C8           INY  
528A: A9 28        LDA  #$28
528C: 39 00 08     AND  $0800,Y
528F: 8D E5 5D     STA  $5DE5
5292: A9 00        LDA  #$00
5294: 8D 9F 6D     STA  $6D9F
5297: 60           RTS  
5298: B7 0A        LAX  $0A,Y
529A: 00           BRK  
529B: 20 3C CA     JSR  $CA3C
529E: 20 1A 92     JSR  $921A
52A1: A9 03        LDA  #$03
52A3: 8D 72 11     STA  $1172
52A6: 20 FE 92     JSR  $92FE
52A9: 20 23 95     JSR  $9523
52AC: A9 01        LDA  #$01
52AE: 8D 4A 93     STA  $934A
52B1: A9 00        LDA  #$00
52B3: 8D FA 10     STA  $10FA
52B6: 8D FB 10     STA  $10FB
52B9: 20 2D 95     JSR  $952D
52BC: A9 01        LDA  #$01
52BE: 20 2D 95     JSR  $952D
52C1: 20 45 CA     JSR  $CA45
52C4: A9 00        LDA  #$00
52C6: 85 1A        STA  $1A
52C8: 85 19        STA  $19
52CA: 85 20        STA  $20
52CC: 8D 80 11     STA  $1180
52CF: 85 82        STA  $82
52D1: 8D 82 11     STA  $1182
52D4: 8D A6 11     STA  $11A6
52D7: A5 19        LDA  $19
52D9: F0 FC        BEQ  $52D7
52DB: 20 3C CA     JSR  $CA3C
52DE: 20 1A 92     JSR  $921A
52E1: A9 04        LDA  #$04
52E3: 8D 72 11     STA  $1172
52E6: 20 23 95     JSR  $9523
52E9: A9 00        LDA  #$00
52EB: 20 D1 93     JSR  $93D1
52EE: 20 D9 60     JSR  $60D9
52F1: A4 12        LDY  $12
52F3: E6 12        INC  $12
52F5: B9 00 08     LDA  $0800,Y
52F8: 29 03        AND  #$03
52FA: C9 03        CMP  #$03
52FC: F0 F3        BEQ  $52F1
52FE: 8D 84 11     STA  $1184
5301: 20 C7 91     JSR  $91C7
5304: A9 1A        LDA  #$1A
5306: 20 2D 95     JSR  $952D
5309: A9 1B        LDA  #$1B
530B: 20 2D 95     JSR  $952D
530E: 20 3E 6A     JSR  $6A3E
5311: 20 E0 95     JSR  $95E0
5314: 20 45 CA     JSR  $CA45
5317: 20 E3 60     JSR  $60E3
531A: 20 5B 61     JSR  $615B
531D: 20 38 6C     JSR  $6C38
5320: 20 02 71     JSR  $7102
5323: 20 68 69     JSR  $6968
5326: 20 16 69     JSR  $6916
5329: AD 63 69     LDA  $6963
532C: 0D 64 69     ORA  $6964
532F: 0D 65 69     ORA  $6965
5332: 05 20        ORA  $20
5334: F0 05        BEQ  $533B
5336: A9 00        LDA  #$00
5338: 4C DE 67     JMP  $67DE
533B: 20 1A 92     JSR  $921A
533E: A5 19        LDA  $19
5340: C9 0A        CMP  #$0A
5342: D0 D3        BNE  $5317
5344: F0 F0        BEQ  $5336
5346: AD 1E D0     LDA  $D01E
5349: 85 17        STA  $17
534B: 29 20        AND  #$20
534D: F0 4A        BEQ  $5399
534F: A5 17        LDA  $17
5351: 29 07        AND  #$07
5353: F0 44        BEQ  $5399
5355: C9 07        CMP  #$07
5357: F0 40        BEQ  $5399
5359: C9 06        CMP  #$06
535B: D0 09        BNE  $5366
535D: 38           SEC  
535E: A5 48        LDA  $48
5360: C5 49        CMP  $49
5362: B0 28        BCS  $538C
5364: 90 2A        BCC  $5390
5366: C9 05        CMP  #$05
5368: D0 09        BNE  $5373
536A: 38           SEC  
536B: A5 47        LDA  $47
536D: C5 49        CMP  $49
536F: B0 17        BCS  $5388
5371: 90 1D        BCC  $5390
5373: C9 04        CMP  #$04
5375: F0 1B        BEQ  $5392
5377: C9 03        CMP  #$03
5379: D0 09        BNE  $5384
537B: 38           SEC  
537C: A5 47        LDA  $47
537E: C5 48        CMP  $48
5380: B0 06        BCS  $5388
5382: 90 08        BCC  $538C
5384: C9 02        CMP  #$02
5386: F0 0A        BEQ  $5392
5388: A9 01        LDA  #$01
538A: D0 06        BNE  $5392
538C: A9 02        LDA  #$02
538E: D0 02        BNE  $5392
5390: A9 04        LDA  #$04
5392: 4A           LSR  A
5393: 8D A1 6D     STA  $6DA1
5396: EE 9F 6D     INC  $6D9F
5399: AD 80 11     LDA  $1180
539C: 05 20        ORA  $20
539E: 0D 82 11     ORA  $1182
53A1: D0 56        BNE  $53F9
53A3: A5 82        LDA  $82
53A5: D0 53        BNE  $53FA
53A7: AD 1F D0     LDA  $D01F
53AA: 85 17        STA  $17
53AC: 29 07        AND  #$07
53AE: A8           TAY  
53AF: B9 21 6F     LDA  $6F21,Y
53B2: 30 24        BMI  $53D8
53B4: AA           TAX  
53B5: B5 6D        LDA  $6D,X
53B7: D0 1F        BNE  $53D8
53B9: B5 3D        LDA  $3D,X
53BB: 38           SEC  
53BC: C9 02        CMP  #$02
53BE: B0 3A        BCS  $53FA
53C0: C9 01        CMP  #$01
53C2: F0 0B        BEQ  $53CF
53C4: A0 08        LDY  #$08
53C6: 20 31 93     JSR  $9331
53C9: A9 25        LDA  #$25
53CB: 85 86        STA  $86
53CD: D0 09        BNE  $53D8
53CF: A0 09        LDY  #$09
53D1: 20 31 93     JSR  $9331
53D4: A9 25        LDA  #$25
53D6: 85 85        STA  $85
53D8: A5 17        LDA  $17
53DA: 29 10        AND  #$10
53DC: F0 1B        BEQ  $53F9
53DE: A9 30        LDA  #$30
53E0: 8D 7E 11     STA  $117E
53E3: 85 86        STA  $86
53E5: C6 3A        DEC  $3A
53E7: AD 7C 11     LDA  $117C
53EA: 49 07        EOR  #$07
53EC: 8D 7C 11     STA  $117C
53EF: A9 0F        LDA  #$0F
53F1: 8D FC 92     STA  $92FC
53F4: A0 00        LDY  #$00
53F6: 20 31 93     JSR  $9331
53F9: 60           RTS  
53FA: EE 80 11     INC  $1180
53FD: A9 10        LDA  #$10
53FF: 8D FA 92     STA  $92FA
5402: A9 09        LDA  #$09
5404: 8D F8 92     STA  $92F8
5407: A9 00        LDA  #$00
5409: 85 2E        STA  $2E
540B: 85 2F        STA  $2F
540D: A0 02        LDY  #$02
540F: 20 31 93     JSR  $9331
5412: 60           RTS  
5413: FF 00 01     ISB  $0100,X
5416: FF 02 FF     ISB  $FF02,X
5419: FF FF AD     ISB  $ADFF,X
541C: 82 11        NOP  #$11
541E: 0D 80 11     ORA  $1180
5421: 05 20        ORA  $20
5423: F0 03        BEQ  $5428
5425: 4C 19 70     JMP  $7019
5428: F8           SED  
5429: A0 00        LDY  #$00
542B: 18           CLC  
542C: A5 31        LDA  $31
542E: 65 84        ADC  $84
5430: 84 84        STY  $84
5432: 85 31        STA  $31
5434: A5 30        LDA  $30
5436: 69 00        ADC  #$00
5438: 85 30        STA  $30
543A: CE E0 70     DEC  $70E0
543D: D0 10        BNE  $544F
543F: AE 33 11     LDX  $1133
5442: BD 45 32     LDA  $3245,X
5445: 8D E0 70     STA  $70E0
5448: 18           CLC  
5449: A9 01        LDA  #$01
544B: 65 86        ADC  $86
544D: 85 86        STA  $86
544F: 38           SEC  
5450: A5 2F        LDA  $2F
5452: E5 86        SBC  $86
5454: 84 86        STY  $86
5456: 85 2F        STA  $2F
5458: A5 2E        LDA  $2E
545A: E9 00        SBC  #$00
545C: 85 2E        STA  $2E
545E: A5 2D        LDA  $2D
5460: E9 00        SBC  #$00
5462: 85 2D        STA  $2D
5464: 18           CLC  
5465: A5 2F        LDA  $2F
5467: 65 85        ADC  $85
5469: 84 85        STY  $85
546B: 85 2F        STA  $2F
546D: A5 2E        LDA  $2E
546F: 69 00        ADC  #$00
5471: 85 2E        STA  $2E
5473: A5 2D        LDA  $2D
5475: 69 00        ADC  #$00
5477: 85 2D        STA  $2D
5479: 38           SEC  
547A: A5 2E        LDA  $2E
547C: C9 30        CMP  #$30
547E: 90 08        BCC  $5488
5480: A9 30        LDA  #$30
5482: 85 2E        STA  $2E
5484: A9 00        LDA  #$00
5486: 85 2F        STA  $2F
5488: A5 2D        LDA  $2D
548A: F0 04        BEQ  $5490
548C: 05 2F        ORA  $2F
548E: D0 0A        BNE  $549A
5490: E6 2D        INC  $2D
5492: E6 82        INC  $82
5494: A9 00        LDA  #$00
5496: 85 2E        STA  $2E
5498: 85 2F        STA  $2F
549A: A5 21        LDA  $21
549C: D0 4C        BNE  $54EA
549E: A5 1E        LDA  $1E
54A0: F0 48        BEQ  $54EA
54A2: 38           SEC  
54A3: A5 57        LDA  $57
54A5: A4 65        LDY  $65
54A7: D0 0A        BNE  $54B3
54A9: C9 64        CMP  #$64
54AB: 90 3D        BCC  $54EA
54AD: C9 F5        CMP  #$F5
54AF: 90 1C        BCC  $54CD
54B1: B0 37        BCS  $54EA
54B3: C9 50        CMP  #$50
54B5: 90 33        BCC  $54EA
54B7: 18           CLC  
54B8: A5 2C        LDA  $2C
54BA: 69 01        ADC  #$01
54BC: 85 2C        STA  $2C
54BE: A5 2B        LDA  $2B
54C0: 69 00        ADC  #$00
54C2: 85 2B        STA  $2B
54C4: A5 2A        LDA  $2A
54C6: 69 00        ADC  #$00
54C8: 85 2A        STA  $2A
54CA: 4C EE 6F     JMP  $6FEE
54CD: 38           SEC  
54CE: A5 2C        LDA  $2C
54D0: E9 01        SBC  #$01
54D2: 85 2C        STA  $2C
54D4: A5 2B        LDA  $2B
54D6: E9 00        SBC  #$00
54D8: 85 2B        STA  $2B
54DA: A5 2A        LDA  $2A
54DC: E9 00        SBC  #$00
54DE: 85 2A        STA  $2A
54E0: A5 2A        LDA  $2A
54E2: 05 2B        ORA  $2B
54E4: 05 2C        ORA  $2C
54E6: D0 02        BNE  $54EA
54E8: E6 21        INC  $21
54EA: 18           CLC  
54EB: A5 35        LDA  $35
54ED: 69 01        ADC  #$01
54EF: 85 35        STA  $35
54F1: C9 60        CMP  #$60
54F3: D0 15        BNE  $550A
54F5: A9 00        LDA  #$00
54F7: 85 35        STA  $35
54F9: A5 34        LDA  $34
54FB: 18           CLC  
54FC: 69 01        ADC  #$01
54FE: 85 34        STA  $34
5500: C9 60        CMP  #$60
5502: D0 06        BNE  $550A
5504: A9 00        LDA  #$00
5506: 85 34        STA  $34
5508: E6 33        INC  $33
550A: D8           CLD  
550B: A5 2E        LDA  $2E
550D: 38           SEC  
550E: C9 05        CMP  #$05
5510: B0 07        BCS  $5519
5512: A5 1A        LDA  $1A
5514: 29 02        AND  #$02
5516: 4A           LSR  A
5517: 10 02        BPL  $551B
5519: A9 01        LDA  #$01
551B: 8D 51 DB     STA  $DB51
551E: 8D 52 DB     STA  $DB52
5521: 8D 53 DB     STA  $DB53
5524: 8D 54 DB     STA  $DB54
5527: A5 2F        LDA  $2F
5529: 20 CF 70     JSR  $70CF
552C: A5 02        LDA  $02
552E: 8D 54 5B     STA  $5B54
5531: A5 03        LDA  $03
5533: 8D 53 5B     STA  $5B53
5536: A5 2E        LDA  $2E
5538: 20 CF 70     JSR  $70CF
553B: A5 02        LDA  $02
553D: 8D 52 5B     STA  $5B52
5540: A5 03        LDA  $03
5542: 8D 51 5B     STA  $5B51
5545: A5 31        LDA  $31
5547: 20 CF 70     JSR  $70CF
554A: A5 02        LDA  $02
554C: 8D 5F 5B     STA  $5B5F
554F: A5 03        LDA  $03
5551: 8D 5E 5B     STA  $5B5E
5554: A5 30        LDA  $30
5556: 29 0F        AND  #$0F
5558: 09 30        ORA  #$30
555A: 8D 5D 5B     STA  $5B5D
555D: A5 21        LDA  $21
555F: F0 07        BEQ  $5568
5561: A5 1A        LDA  $1A
5563: 29 02        AND  #$02
5565: 4A           LSR  A
5566: 10 02        BPL  $556A
5568: A9 01        LDA  #$01
556A: 8D 69 DB     STA  $DB69
556D: 8D 6A DB     STA  $DB6A
5570: 8D 6B DB     STA  $DB6B
5573: 8D 6C DB     STA  $DB6C
5576: 8D 6D DB     STA  $DB6D
5579: A5 2C        LDA  $2C
557B: 20 CF 70     JSR  $70CF
557E: A5 02        LDA  $02
5580: 8D 6D 5B     STA  $5B6D
5583: A5 03        LDA  $03
5585: 8D 6C 5B     STA  $5B6C
5588: A5 2B        LDA  $2B
558A: 20 CF 70     JSR  $70CF
558D: A5 02        LDA  $02
558F: 8D 6B 5B     STA  $5B6B
5592: A5 03        LDA  $03
5594: 8D 6A 5B     STA  $5B6A
5597: A5 2A        LDA  $2A
5599: 29 0F        AND  #$0F
559B: 09 30        ORA  #$30
559D: 8D 69 5B     STA  $5B69
55A0: A5 34        LDA  $34
55A2: 20 CF 70     JSR  $70CF
55A5: A5 02        LDA  $02
55A7: 8D 89 5B     STA  $5B89
55AA: A5 03        LDA  $03
55AC: 8D 88 5B     STA  $5B88
55AF: A5 33        LDA  $33
55B1: 20 CF 70     JSR  $70CF
55B4: A5 02        LDA  $02
55B6: 8D 86 5B     STA  $5B86
55B9: A5 03        LDA  $03
55BB: 8D 85 5B     STA  $5B85
55BE: 60           RTS  
55BF: 01 02        ORA  ($02,X)
55C1: 48           PHA  
55C2: 29 0F        AND  #$0F
55C4: 09 30        ORA  #$30
55C6: 85 02        STA  $02
55C8: 68           PLA  
55C9: B7 04        LAX  $04,Y
55CB: 4A           LSR  A
55CC: 09 30        ORA  #$30
55CE: 85 03        STA  $03
55D0: 60           RTS  
55D1: 00           BRK  
55D2: 00           BRK  
55D3: 00           BRK  
55D4: 01 01        ORA  ($01,X)
55D6: FF FF 01     ISB  $01FF,X
55D9: 01 00        ORA  ($00,X)
55DB: 00           BRK  
55DC: 01 01        ORA  ($01,X)
55DE: FF FF 01     ISB  $01FF,X
55E1: 01 00        ORA  ($00,X)
55E3: FF FF FF     ISB  $FFFF,X
55E6: 00           BRK  
55E7: 00           BRK  
55E8: B7 06        LAX  $06,Y
55EA: 01 00        ORA  ($00,X)
55EC: 00           BRK  
55ED: FF FF FF     ISB  $FFFF,X
55F0: A0 02        LDY  #$02
55F2: 84 16        STY  $16
55F4: 98           TYA  
55F5: 0A           ASL  A
55F6: 0A           ASL  A
55F7: 8D E0 71     STA  $71E0
55FA: 0A           ASL  A
55FB: 38           SEC  
55FC: E5 16        SBC  $16
55FE: 8D E1 71     STA  $71E1
5601: A9 00        LDA  #$00
5603: 85 17        STA  $17
5605: A2 03        LDX  #$03
5607: 86 14        STX  $14
5609: 8A           TXA  
560A: 18           CLC  
560B: 6D E0 71     ADC  $71E0
560E: AA           TAX  
560F: 85 15        STA  $15
5611: BD B9 38     LDA  $38B9,X
5614: F0 7B        BEQ  $5691
5616: A5 17        LDA  $17
5618: F0 05        BEQ  $561F
561A: DE B9 38     DEC  $38B9,X
561D: F0 72        BEQ  $5691
561F: E6 17        INC  $17
5621: DE D1 38     DEC  $38D1,X
5624: D0 73        BNE  $5699
5626: BD DD 38     LDA  $38DD,X
5629: 9D D1 38     STA  $38D1,X
562C: DE C5 38     DEC  $38C5,X
562F: 10 09        BPL  $563A
5631: A9 00        LDA  #$00
5633: 9D B9 38     STA  $38B9,X
5636: 85 17        STA  $17
5638: F0 57        BEQ  $5691
563A: BD E9 38     LDA  $38E9,X
563D: 48           PHA  
563E: BC C5 38     LDY  $38C5,X
5641: 8A           TXA  
5642: 0A           ASL  A
5643: AA           TAX  
5644: BD 01 39     LDA  $3901,X
5647: 85 02        STA  $02
5649: BD 02 39     LDA  $3902,X
564C: 85 03        STA  $03
564E: BD 19 39     LDA  $3919,X
5651: 85 04        STA  $04
5653: BD 1A 39     LDA  $391A,X
5656: 85 05        STA  $05
5658: BD 31 39     LDA  $3931,X
565B: 85 06        STA  $06
565D: BD 32 39     LDA  $3932,X
5660: 85 07        STA  $07
5662: AE E1 71     LDX  $71E1
5665: B1 02        LDA  ($02),Y
5667: 9D 01 D4     STA  $D401,X
566A: B1 04        LDA  ($04),Y
566C: 9D 00 D4     STA  $D400,X
566F: B1 06        LDA  ($06),Y
5671: 29 0F        AND  #$0F
5673: AA           TAX  
5674: BD E1 71     LDA  $71E1,X
5677: AE E1 71     LDX  $71E1
567A: 9D 06 D4     STA  $D406,X
567D: 68           PLA  
567E: F0 11        BEQ  $5691
5680: B1 06        LDA  ($06),Y
5682: 29 F0        AND  #$F0
5684: 9D 04 D4     STA  $D404,X
5687: 09 01        ORA  #$01
5689: 9D 04 D4     STA  $D404,X
568C: A6 15        LDX  $15
568E: DE E9 38     DEC  $38E9,X
5691: A6 14        LDX  $14
5693: CA           DEX  
5694: 30 03        BMI  $5699
5696: 4C 19 71     JMP  $7119
5699: A4 16        LDY  $16
569B: 88           DEY  
569C: 30 03        BMI  $56A1
569E: 4C 04 71     JMP  $7104
56A1: A5 17        LDA  $17
56A3: 0D 82 11     ORA  $1182
56A6: D0 25        BNE  $56CD
56A8: AE 33 11     LDX  $1133
56AB: BD 49 39     LDA  $3949,X
56AE: 8D 01 D4     STA  $D401
56B1: A9 00        LDA  #$00
56B3: 8D 00 D4     STA  $D400
56B6: A9 20        LDA  #$20
56B8: 8D 06 D4     STA  $D406
56BB: AD 4A 93     LDA  $934A
56BE: F0 0D        BEQ  $56CD
56C0: A9 80        LDA  #$80
56C2: 8D 04 D4     STA  $D404
56C5: 09 01        ORA  #$01
56C7: 8D 04 D4     STA  $D404
56CA: CE 4A 93     DEC  $934A
56CD: 60           RTS  
56CE: 00           BRK  
56CF: 00           BRK  
56D0: 10 20        BPL  $56F2
56D2: 30 40        BMI  $5714
56D4: 50 60        BVC  $5736
56D6: 70 80        BVS  $5658
56D8: 90 A0        BCC  $567A
56DA: B0 C0        BCS  $569C
56DC: D0 E0        BNE  $56BE
56DE: F0 A9        BEQ  $5689
56E0: 00           BRK  
56E1: 8D 95 76     STA  $7695
56E4: 8D 96 76     STA  $7696
56E7: 8D 99 76     STA  $7699
56EA: 20 3C CA     JSR  $CA3C
56ED: 20 FE 92     JSR  $92FE
56F0: 20 D9 60     JSR  $60D9
56F3: A9 05        LDA  #$05
56F5: 8D 72 11     STA  $1172
56F8: 20 43 76     JSR  $7643
56FB: 20 E7 75     JSR  $75E7
56FE: 20 C7 91     JSR  $91C7
5701: 20 45 CA     JSR  $CA45
5704: AD 9B 76     LDA  $769B
5707: F0 09        BEQ  $5712
5709: 20 02 71     JSR  $7102
570C: 20 1A 92     JSR  $921A
570F: 4C 16 72     JMP  $7216
5712: 20 5B 61     JSR  $615B
5715: 20 E3 60     JSR  $60E3
5718: 20 02 71     JSR  $7102
571B: 20 38 6C     JSR  $6C38
571E: 20 29 6F     JSR  $6F29
5721: 20 ED 77     JSR  $77ED
5724: 20 1A 92     JSR  $921A
5727: A5 20        LDA  $20
5729: F0 06        BEQ  $5731
572B: 20 C9 76     JSR  $76C9
572E: 4C 16 72     JMP  $7216
5731: AD 82 11     LDA  $1182
5734: F0 CE        BEQ  $5704
5736: AD 82 11     LDA  $1182
5739: 0A           ASL  A
573A: A8           TAY  
573B: B9 71 72     LDA  $7271,Y
573E: 85 02        STA  $02
5740: B9 72 72     LDA  $7272,Y
5743: 85 03        STA  $03
5745: 6C 02 00     JMP  ($0002)
5748: AD A6 11     LDA  $11A6
574B: D0 03        BNE  $5750
574D: 20 5B 61     JSR  $615B
5750: 20 02 71     JSR  $7102
5753: 20 38 6C     JSR  $6C38
5756: 20 19 70     JSR  $7019
5759: 20 1A 92     JSR  $921A
575C: 4C 48 72     JMP  $7248
575F: 83 72        SAX  ($72,X)
5761: 83 72        SAX  ($72,X)
5763: 89 72        NOP  #$72
5765: 8F 72 95     SAX  $9572
5768: 72           JAM  
5769: 9B 72 A1     SHS  $A172,Y
576C: 72           JAM  
576D: A7 72        LAX  $72
576F: AD 72 20     LDA  $2072
5772: 59 74 4C     EOR  $4C74,Y
5775: 5A           NOP  
5776: 72           JAM  
5777: 20 05 75     JSR  $7505
577A: 4C 5A 72     JMP  $725A
577D: 20 28 75     JSR  $7528
5780: 4C 5A 72     JMP  $725A
5783: 20 45 75     JSR  $7545
5786: 4C 5A 72     JMP  $725A
5789: 20 64 75     JSR  $7564
578C: 4C 5A 72     JMP  $725A
578F: 20 A1 75     JSR  $75A1
5792: 4C 5A 72     JMP  $725A
5795: 20 A5 75     JSR  $75A5
5798: 4C 5A 72     JMP  $725A
579B: A9 00        LDA  #$00
579D: 85 36        STA  $36
579F: AD 84 11     LDA  $1184
57A2: C9 04        CMP  #$04
57A4: F0 03        BEQ  $57A9
57A6: 4C 6E 73     JMP  $736E
57A9: 8D 99 76     STA  $7699
57AC: 20 3C CA     JSR  $CA3C
57AF: 20 FE 92     JSR  $92FE
57B2: A9 06        LDA  #$06
57B4: 8D 72 11     STA  $1172
57B7: 20 23 95     JSR  $9523
57BA: 20 3E 6A     JSR  $6A3E
57BD: 20 95 78     JSR  $7895
57C0: 20 BD 78     JSR  $78BD
57C3: A9 02        LDA  #$02
57C5: 8D FF 08     STA  $08FF
57C8: A0 00        LDY  #$00
57CA: 8C FB 10     STY  $10FB
57CD: B9 3F 7C     LDA  $7C3F,Y
57D0: 30 0E        BMI  $57E0
57D2: 29 3F        AND  #$3F
57D4: 99 40 59     STA  $5940,Y
57D7: A9 0E        LDA  #$0E
57D9: 99 40 D9     STA  $D940,Y
57DC: C8           INY  
57DD: 4C DF 72     JMP  $72DF
57E0: 20 45 CA     JSR  $CA45
57E3: 20 4C 93     JSR  $934C
57E6: B0 06        BCS  $57EE
57E8: 20 1A 92     JSR  $921A
57EB: 4C F5 72     JMP  $72F5
57EE: A9 00        LDA  #$00
57F0: 8D FF 08     STA  $08FF
57F3: 20 FE 92     JSR  $92FE
57F6: 20 3C CA     JSR  $CA3C
57F9: 20 23 95     JSR  $9523
57FC: 20 3E 6A     JSR  $6A3E
57FF: A6 12        LDX  $12
5801: E6 12        INC  $12
5803: BD 00 08     LDA  $0800,X
5806: 29 1F        AND  #$1F
5808: CD A5 76     CMP  $76A5
580B: F0 F2        BEQ  $57FF
580D: 8D A5 76     STA  $76A5
5810: 0A           ASL  A
5811: AA           TAX  
5812: BD 29 7D     LDA  $7D29,X
5815: 85 02        STA  $02
5817: BD 2A 7D     LDA  $7D2A,X
581A: 85 03        STA  $03
581C: A0 00        LDY  #$00
581E: B1 02        LDA  ($02),Y
5820: 30 0E        BMI  $5830
5822: 29 3F        AND  #$3F
5824: 99 90 59     STA  $5990,Y
5827: A9 0E        LDA  #$0E
5829: 99 90 D9     STA  $D990,Y
582C: C8           INY  
582D: 4C 30 73     JMP  $7330
5830: C8           INY  
5831: B1 02        LDA  ($02),Y
5833: 30 0E        BMI  $5843
5835: 29 3F        AND  #$3F
5837: 99 B8 59     STA  $59B8,Y
583A: A9 08        LDA  #$08
583C: 99 B8 D9     STA  $D9B8,Y
583F: C8           INY  
5840: 4C 43 73     JMP  $7343
5843: 20 45 CA     JSR  $CA45
5846: 20 4C 93     JSR  $934C
5849: B0 06        BCS  $5851
584B: 20 1A 92     JSR  $921A
584E: 4C 58 73     JMP  $7358
5851: 20 FE 92     JSR  $92FE
5854: A9 01        LDA  #$01
5856: 8D 76 11     STA  $1176
5859: 20 68 69     JSR  $6968
585C: 20 3C CA     JSR  $CA3C
585F: A9 06        LDA  #$06
5861: 8D 72 11     STA  $1172
5864: 20 FE 92     JSR  $92FE
5867: 20 23 95     JSR  $9523
586A: A9 00        LDA  #$00
586C: 8D FB 10     STA  $10FB
586F: 20 3E 6A     JSR  $6A3E
5872: A9 22        LDA  #$22
5874: 20 2D 95     JSR  $952D
5877: A9 23        LDA  #$23
5879: 20 2D 95     JSR  $952D
587C: A9 24        LDA  #$24
587E: 20 2D 95     JSR  $952D
5881: A9 25        LDA  #$25
5883: 20 2D 95     JSR  $952D
5886: A9 08        LDA  #$08
5888: 8D 82 D9     STA  $D982
588B: 8D 83 D9     STA  $D983
588E: 8D 84 D9     STA  $D984
5891: 8D 85 D9     STA  $D985
5894: 8D 86 D9     STA  $D986
5897: 8D D2 D9     STA  $D9D2
589A: 8D D3 D9     STA  $D9D3
589D: 8D D5 D9     STA  $D9D5
58A0: 8D D6 D9     STA  $D9D6
58A3: 8D 24 DA     STA  $DA24
58A6: 8D 25 DA     STA  $DA25
58A9: 8D 26 DA     STA  $DA26
58AC: 20 95 78     JSR  $7895
58AF: A5 30        LDA  $30
58B1: 29 0F        AND  #$0F
58B3: 09 30        ORA  #$30
58B5: 8D 82 59     STA  $5982
58B8: A5 31        LDA  $31
58BA: 20 CF 70     JSR  $70CF
58BD: A5 03        LDA  $03
58BF: 8D 83 59     STA  $5983
58C2: A5 02        LDA  $02
58C4: 8D 84 59     STA  $5984
58C7: A9 30        LDA  #$30
58C9: 8D 85 59     STA  $5985
58CC: 8D 86 59     STA  $5986
58CF: A5 33        LDA  $33
58D1: 20 CF 70     JSR  $70CF
58D4: A5 03        LDA  $03
58D6: 8D D2 59     STA  $59D2
58D9: A5 02        LDA  $02
58DB: 8D D3 59     STA  $59D3
58DE: A5 34        LDA  $34
58E0: 20 CF 70     JSR  $70CF
58E3: A5 03        LDA  $03
58E5: 8D D5 59     STA  $59D5
58E8: A5 02        LDA  $02
58EA: 8D D6 59     STA  $59D6
58ED: 20 BD 78     JSR  $78BD
58F0: AD 95 76     LDA  $7695
58F3: 8D D0 6A     STA  $6AD0
58F6: AD 96 76     LDA  $7696
58F9: 8D D1 6A     STA  $6AD1
58FC: 20 FC 95     JSR  $95FC
58FF: A0 00        LDY  #$00
5901: C8           INY  
5902: B9 CA 6A     LDA  $6ACA,Y
5905: AA           TAX  
5906: 29 0F        AND  #$0F
5908: 09 30        ORA  #$30
590A: 99 23 5A     STA  $5A23,Y
590D: 8A           TXA  
590E: 10 F1        BPL  $5901
5910: AD 84 11     LDA  $1184
5913: 8D 99 76     STA  $7699
5916: 18           CLC  
5917: 69 01        ADC  #$01
5919: 8D 84 11     STA  $1184
591C: 69 31        ADC  #$31
591E: 8D EF 5A     STA  $5AEF
5921: A9 01        LDA  #$01
5923: 8D EF DA     STA  $DAEF
5926: 20 45 CA     JSR  $CA45
5929: A9 00        LDA  #$00
592B: 85 1A        STA  $1A
592D: 85 19        STA  $19
592F: A5 1A        LDA  $1A
5931: C9 80        CMP  #$80
5933: D0 FA        BNE  $592F
5935: AD 74 11     LDA  $1174
5938: F0 0A        BEQ  $5944
593A: A5 1B        LDA  $1B
593C: D0 06        BNE  $5944
593E: A5 19        LDA  $19
5940: C9 02        CMP  #$02
5942: D0 F1        BNE  $5935
5944: 4C FC 71     JMP  $71FC
5947: CE A5 6D     DEC  $6DA5
594A: D0 7C        BNE  $59C8
594C: A9 0A        LDA  #$0A
594E: 8D A5 6D     STA  $6DA5
5951: CE A3 6D     DEC  $6DA3
5954: 10 2A        BPL  $5980
5956: A9 00        LDA  #$00
5958: A2 06        LDX  #$06
595A: 95 36        STA  $36,X
595C: CA           DEX  
595D: 10 FB        BPL  $595A
595F: 85 5F        STA  $5F
5961: A0 62        LDY  #$62
5963: 84 47        STY  $47
5965: B9 10 65     LDA  $6510,Y
5968: 85 58        STA  $58
596A: A9 AC        LDA  #$AC
596C: 85 51        STA  $51
596E: A9 03        LDA  #$03
5970: 8D 27 D0     STA  $D027
5973: A9 01        LDA  #$01
5975: 85 66        STA  $66
5977: 85 36        STA  $36
5979: 8D A6 11     STA  $11A6
597C: EE 82 11     INC  $1182
597F: 60           RTS  
5980: AD A3 6D     LDA  $6DA3
5983: 0A           ASL  A
5984: A8           TAY  
5985: B9 CA 13     LDA  $13CA,Y
5988: 85 02        STA  $02
598A: B9 CB 13     LDA  $13CB,Y
598D: 85 03        STA  $03
598F: A0 3E        LDY  #$3E
5991: B1 02        LDA  ($02),Y
5993: 99 00 5E     STA  $5E00,Y
5996: 88           DEY  
5997: 10 F8        BPL  $5991
5999: 38           SEC  
599A: AD A3 6D     LDA  $6DA3
599D: C9 12        CMP  #$12
599F: 90 27        BCC  $59C8
59A1: E9 12        SBC  #$12
59A3: A8           TAY  
59A4: B9 DB 74     LDA  $74DB,Y
59A7: 8D FB 10     STA  $10FB
59AA: B9 E2 74     LDA  $74E2,Y
59AD: 8D 0E 90     STA  $900E
59B0: B9 E9 74     LDA  $74E9,Y
59B3: 8D 2F 90     STA  $902F
59B6: B9 F0 74     LDA  $74F0,Y
59B9: 8D 50 90     STA  $9050
59BC: B9 F7 74     LDA  $74F7,Y
59BF: 8D 71 90     STA  $9071
59C2: B9 FE 74     LDA  $74FE,Y
59C5: 8D 92 90     STA  $9092
59C8: 60           RTS  
59C9: 06 0E        ASL  $0E
59CB: 03 04        SLO  ($04,X)
59CD: 02           JAM  
59CE: 0A           ASL  A
59CF: 07 0E        SLO  $0E
59D1: 0E 03 04     ASL  $0403
59D4: 02           JAM  
59D5: 0A           ASL  A
59D6: 07 03        SLO  $03
59D8: 03 03        SLO  ($03,X)
59DA: 04 02        NOP  $02
59DC: 0A           ASL  A
59DD: 07 B7        SLO  $B7
59DF: 04 04        NOP  $04
59E1: 02           JAM  
59E2: 0A           ASL  A
59E3: 07 B7        SLO  $B7
59E5: 05 02        ORA  $02
59E7: 0A           ASL  A
59E8: 07 B7        SLO  $B7
59EA: 06 0A        ASL  $0A
59EC: 07 C6        SLO  $C6
59EE: 47 C6        SRE  $C6
59F0: 47 30        SRE  $30
59F2: 04 20        NOP  $20
59F4: B7 01        LAX  $01,Y
59F6: B7 75        LAX  $75,Y
59F8: 60           RTS  
59F9: AD 84 11     LDA  $1184
59FC: C9 04        CMP  #$04
59FE: F0 06        BEQ  $5A06
5A00: A9 07        LDA  #$07
5A02: 8D 82 11     STA  $1182
5A05: 60           RTS  
5A06: EE 82 11     INC  $1182
5A09: A9 00        LDA  #$00
5A0B: 8D A1 76     STA  $76A1
5A0E: 8D A3 76     STA  $76A3
5A11: 60           RTS  
5A12: CE A1 76     DEC  $76A1
5A15: 10 17        BPL  $5A2E
5A17: EE A3 76     INC  $76A3
5A1A: C6 58        DEC  $58
5A1C: AD A3 76     LDA  $76A3
5A1F: 8D A1 76     STA  $76A1
5A22: C9 14        CMP  #$14
5A24: D0 08        BNE  $5A2E
5A26: EE 82 11     INC  $1182
5A29: A9 06        LDA  #$06
5A2B: 8D 26 D0     STA  $D026
5A2E: 60           RTS  
5A2F: CE A1 76     DEC  $76A1
5A32: 10 19        BPL  $5A4D
5A34: E6 58        INC  $58
5A36: CE A3 76     DEC  $76A3
5A39: AD A3 76     LDA  $76A3
5A3C: 8D A1 76     STA  $76A1
5A3F: D0 0C        BNE  $5A4D
5A41: EE 82 11     INC  $1182
5A44: A9 00        LDA  #$00
5A46: 85 47        STA  $47
5A48: A0 07        LDY  #$07
5A4A: 20 31 93     JSR  $9331
5A4D: 60           RTS  
5A4E: E6 47        INC  $47
5A50: E6 47        INC  $47
5A52: A5 47        LDA  $47
5A54: C9 5A        CMP  #$5A
5A56: D0 0A        BNE  $5A62
5A58: A0 03        LDY  #$03
5A5A: 20 31 93     JSR  $9331
5A5D: A0 0B        LDY  #$0B
5A5F: 20 31 93     JSR  $9331
5A62: A5 47        LDA  $47
5A64: C9 62        CMP  #$62
5A66: B0 04        BCS  $5A6C
5A68: 20 B7 01     JSR  $01B7
5A6B: B7 75        LAX  $75,Y
5A6D: 60           RTS  
5A6E: EE 82 11     INC  $1182
5A71: A9 00        LDA  #$00
5A73: 85 5F        STA  $5F
5A75: A0 62        LDY  #$62
5A77: 84 47        STY  $47
5A79: B9 10 65     LDA  $6510,Y
5A7C: 85 58        STA  $58
5A7E: A9 01        LDA  #$01
5A80: 85 66        STA  $66
5A82: A9 07        LDA  #$07
5A84: 8D 26 D0     STA  $D026
5A87: A9 24        LDA  #$24
5A89: 8D 21 95     STA  $9521
5A8C: 60           RTS  
5A8D: 20 05 75     JSR  $7505
5A90: 60           RTS  
5A91: CE A1 76     DEC  $76A1
5A94: 10 0C        BPL  $5AA2
5A96: A9 02        LDA  #$02
5A98: 8D A1 76     STA  $76A1
5A9B: C6 58        DEC  $58
5A9D: 10 03        BPL  $5AA2
5A9F: EE 82 11     INC  $1182
5AA2: 60           RTS  
5AA3: A4 47        LDY  $47
5AA5: B9 10 65     LDA  $6510,Y
5AA8: 85 58        STA  $58
5AAA: B9 51 66     LDA  $6651,Y
5AAD: AA           TAX  
5AAE: BD 21 32     LDA  $3221,X
5AB1: 85 66        STA  $66
5AB3: 8A           TXA  
5AB4: 0A           ASL  A
5AB5: A8           TAY  
5AB6: B9 FC 13     LDA  $13FC,Y
5AB9: 85 04        STA  $04
5ABB: B9 FD 13     LDA  $13FD,Y
5ABE: 85 05        STA  $05
5AC0: AD DC 67     LDA  $67DC
5AC3: 0A           ASL  A
5AC4: A8           TAY  
5AC5: B9 44 64     LDA  $6444,Y
5AC8: 85 02        STA  $02
5ACA: B9 45 64     LDA  $6445,Y
5ACD: 85 03        STA  $03
5ACF: 20 B5 66     JSR  $66B5
5AD2: 60           RTS  
5AD3: 20 23 95     JSR  $9523
5AD6: A9 00        LDA  #$00
5AD8: 8D 9B 76     STA  $769B
5ADB: 8D 1F 95     STA  $951F
5ADE: 8D 86 11     STA  $1186
5AE1: 8D 9C 11     STA  $119C
5AE4: 8D 59 61     STA  $6159
5AE7: 8D 82 11     STA  $1182
5AEA: 20 D1 93     JSR  $93D1
5AED: A9 1C        LDA  #$1C
5AEF: 20 2D 95     JSR  $952D
5AF2: A9 01        LDA  #$01
5AF4: 8D 74 94     STA  $9474
5AF7: 8D 4A 93     STA  $934A
5AFA: A2 04        LDX  #$04
5AFC: 9D 5D DB     STA  $DB5D,X
5AFF: 9D 85 DB     STA  $DB85,X
5B02: CA           DEX  
5B03: 10 F7        BPL  $5AFC
5B05: 8D 7C DB     STA  $DB7C
5B08: 8D 92 DB     STA  $DB92
5B0B: A9 06        LDA  #$06
5B0D: 8D 87 DB     STA  $DB87
5B10: A9 30        LDA  #$30
5B12: 8D 60 5B     STA  $5B60
5B15: 8D 61 5B     STA  $5B61
5B18: AD 9D 76     LDA  $769D
5B1B: 09 30        ORA  #$30
5B1D: 8D 92 5B     STA  $5B92
5B20: AD 84 11     LDA  $1184
5B23: 18           CLC  
5B24: 69 01        ADC  #$01
5B26: 09 30        ORA  #$30
5B28: 8D 7C 5B     STA  $5B7C
5B2B: 20 E0 95     JSR  $95E0
5B2E: 60           RTS  
5B2F: A9 00        LDA  #$00
5B31: 85 2B        STA  $2B
5B33: 85 2C        STA  $2C
5B35: 85 33        STA  $33
5B37: 85 34        STA  $34
5B39: 85 35        STA  $35
5B3B: 8D 9F 76     STA  $769F
5B3E: 8D A6 11     STA  $11A6
5B41: A9 01        LDA  #$01
5B43: 85 2A        STA  $2A
5B45: A9 03        LDA  #$03
5B47: 8D 9D 76     STA  $769D
5B4A: A9 00        LDA  #$00
5B4C: 85 82        STA  $82
5B4E: 85 2F        STA  $2F
5B50: 8D 7C 11     STA  $117C
5B53: 8D 51 61     STA  $6151
5B56: 8D 55 61     STA  $6155
5B59: 8D 4D 61     STA  $614D
5B5C: 8D 80 11     STA  $1180
5B5F: 85 20        STA  $20
5B61: 8D FC 92     STA  $92FC
5B64: A9 07        LDA  #$07
5B66: 8D 31 11     STA  $1131
5B69: 8D 35 11     STA  $1135
5B6C: 8D 19 95     STA  $9519
5B6F: 8D 1B 95     STA  $951B
5B72: A9 01        LDA  #$01
5B74: 8D 33 11     STA  $1133
5B77: 85 2D        STA  $2D
5B79: 8D E0 70     STA  $70E0
5B7C: A9 15        LDA  #$15
5B7E: 85 2E        STA  $2E
5B80: 60           RTS  
5B81: B7 12        LAX  $12,Y
5B83: 00           BRK  
5B84: A5 21        LDA  $21
5B86: F0 06        BEQ  $5B8E
5B88: A9 00        LDA  #$00
5B8A: 8D 88 11     STA  $1188
5B8D: 60           RTS  
5B8E: A5 2A        LDA  $2A
5B90: F0 06        BEQ  $5B98
5B92: A9 06        LDA  #$06
5B94: 8D 88 11     STA  $1188
5B97: 60           RTS  
5B98: A5 2B        LDA  $2B
5B9A: B7 05        LAX  $05,Y
5B9C: 4A           LSR  A
5B9D: 18           CLC  
5B9E: 69 01        ADC  #$01
5BA0: 8D 88 11     STA  $1188
5BA3: 60           RTS  
5BA4: 20 3C CA     JSR  $CA3C
5BA7: A9 06        LDA  #$06
5BA9: 8D 72 11     STA  $1172
5BAC: 20 FE 92     JSR  $92FE
5BAF: 20 23 95     JSR  $9523
5BB2: A9 01        LDA  #$01
5BB4: 85 1A        STA  $1A
5BB6: A9 00        LDA  #$00
5BB8: 8D FA 10     STA  $10FA
5BBB: 8D FB 10     STA  $10FB
5BBE: 20 3E 6A     JSR  $6A3E
5BC1: A9 1D        LDA  #$1D
5BC3: 20 2D 95     JSR  $952D
5BC6: A9 1E        LDA  #$1E
5BC8: 20 2D 95     JSR  $952D
5BCB: A9 1F        LDA  #$1F
5BCD: 20 2D 95     JSR  $952D
5BD0: A9 20        LDA  #$20
5BD2: 20 2D 95     JSR  $952D
5BD5: A5 2A        LDA  $2A
5BD7: 09 30        ORA  #$30
5BD9: 8D 58 59     STA  $5958
5BDC: A5 2B        LDA  $2B
5BDE: 20 CF 70     JSR  $70CF
5BE1: A5 03        LDA  $03
5BE3: 8D 59 59     STA  $5959
5BE6: A5 02        LDA  $02
5BE8: 8D 5A 59     STA  $595A
5BEB: A5 2C        LDA  $2C
5BED: 20 CF 70     JSR  $70CF
5BF0: A5 03        LDA  $03
5BF2: 8D 5B 59     STA  $595B
5BF5: A5 02        LDA  $02
5BF7: 8D 5C 59     STA  $595C
5BFA: A5 33        LDA  $33
5BFC: 20 CF 70     JSR  $70CF
5BFF: A5 03        LDA  $03
5C01: 8D A8 59     STA  $59A8
5C04: A5 02        LDA  $02
5C06: 8D A9 59     STA  $59A9
5C09: A5 34        LDA  $34
5C0B: 20 CF 70     JSR  $70CF
5C0E: A5 03        LDA  $03
5C10: 8D AB 59     STA  $59AB
5C13: A5 02        LDA  $02
5C15: 8D AC 59     STA  $59AC
5C18: A5 30        LDA  $30
5C1A: 09 30        ORA  #$30
5C1C: 8D F8 59     STA  $59F8
5C1F: A5 31        LDA  $31
5C21: 20 CF 70     JSR  $70CF
5C24: A5 03        LDA  $03
5C26: 8D F9 59     STA  $59F9
5C29: A5 02        LDA  $02
5C2B: 8D FA 59     STA  $59FA
5C2E: A5 32        LDA  $32
5C30: 20 CF 70     JSR  $70CF
5C33: A5 03        LDA  $03
5C35: 8D FB 59     STA  $59FB
5C38: A5 02        LDA  $02
5C3A: 8D FC 59     STA  $59FC
5C3D: A9 08        LDA  #$08
5C3F: A2 04        LDX  #$04
5C41: 9D 58 D9     STA  $D958,X
5C44: 9D A8 D9     STA  $D9A8,X
5C47: 9D F8 D9     STA  $D9F8,X
5C4A: CA           DEX  
5C4B: 10 F4        BPL  $5C41
5C4D: 8D 4C DA     STA  $DA4C
5C50: A9 0E        LDA  #$0E
5C52: 8D AA D9     STA  $D9AA
5C55: A9 00        LDA  #$00
5C57: 85 17        STA  $17
5C59: CE 9D 76     DEC  $769D
5C5C: D0 02        BNE  $5C60
5C5E: E6 17        INC  $17
5C60: AD 9D 76     LDA  $769D
5C63: 09 30        ORA  #$30
5C65: 8D 4C 5A     STA  $5A4C
5C68: 20 45 CA     JSR  $CA45
5C6B: A5 1A        LDA  $1A
5C6D: D0 FC        BNE  $5C6B
5C6F: 85 19        STA  $19
5C71: A5 17        LDA  $17
5C73: F0 29        BEQ  $5C9E
5C75: A9 21        LDA  #$21
5C77: 20 2D 95     JSR  $952D
5C7A: A5 19        LDA  $19
5C7C: F0 FC        BEQ  $5C7A
5C7E: 68           PLA  
5C7F: 68           PLA  
5C80: AD 95 76     LDA  $7695
5C83: 0D 96 76     ORA  $7696
5C86: F0 08        BEQ  $5C90
5C88: A9 01        LDA  #$01
5C8A: 8D 76 11     STA  $1176
5C8D: 20 68 69     JSR  $6968
5C90: A9 00        LDA  #$00
5C92: 8D 97 76     STA  $7697
5C95: 8D 98 76     STA  $7698
5C98: 8D FF 08     STA  $08FF
5C9B: 4C DE 67     JMP  $67DE
5C9E: A9 00        LDA  #$00
5CA0: A2 06        LDX  #$06
5CA2: 95 36        STA  $36,X
5CA4: 95 47        STA  $47,X
5CA6: CA           DEX  
5CA7: 10 F9        BPL  $5CA2
5CA9: 85 20        STA  $20
5CAB: 20 E0 95     JSR  $95E0
5CAE: 20 5E 76     JSR  $765E
5CB1: 20 23 95     JSR  $9523
5CB4: 20 E7 75     JSR  $75E7
5CB7: 20 C7 91     JSR  $91C7
5CBA: A9 00        LDA  #$00
5CBC: 8D 9B 76     STA  $769B
5CBF: A9 05        LDA  #$05
5CC1: 8D 72 11     STA  $1172
5CC4: 8D 78 11     STA  $1178
5CC7: 60           RTS  
5CC8: AD 82 11     LDA  $1182
5CCB: D0 34        BNE  $5D01
5CCD: A5 2A        LDA  $2A
5CCF: F0 04        BEQ  $5CD5
5CD1: A2 63        LDX  #$63
5CD3: D0 14        BNE  $5CE9
5CD5: A5 2B        LDA  $2B
5CD7: B7 04        LAX  $04,Y
5CD9: 4A           LSR  A
5CDA: AA           TAX  
5CDB: BD 8B 78     LDA  $788B,X
5CDE: 85 17        STA  $17
5CE0: A5 2B        LDA  $2B
5CE2: 29 0F        AND  #$0F
5CE4: 18           CLC  
5CE5: 65 17        ADC  $17
5CE7: AA           TAX  
5CE8: BD 27 78     LDA  $7827,X
5CEB: 38           SEC  
5CEC: CD CB 95     CMP  $95CB
5CEF: F0 0F        BEQ  $5D00
5CF1: 90 07        BCC  $5CFA
5CF3: 8D CB 95     STA  $95CB
5CF6: 20 CD 95     JSR  $95CD
5CF9: 60           RTS  
5CFA: 8D CB 95     STA  $95CB
5CFD: 20 B6 95     JSR  $95B6
5D00: 60           RTS  
5D01: 00           BRK  
5D02: 01 02        ORA  ($02,X)
5D04: 02           JAM  
5D05: 03 03        SLO  ($03,X)
5D07: 03 B7        SLO  ($B7,X)
5D09: 04 04        NOP  $04
5D0B: B7 05        LAX  $05,Y
5D0D: 05 B7        ORA  $B7
5D0F: 06 06        ASL  $06
5D11: B7 07        LAX  $07,Y
5D13: 07 B7        SLO  $B7
5D15: 08           PHP  
5D16: 08           PHP  
5D17: B7 09        LAX  $09,Y
5D19: 09 B7        ORA  #$B7
5D1B: 0A           ASL  A
5D1C: 0A           ASL  A
5D1D: B7 0B        LAX  $0B,Y
5D1F: 0B B7        ANC  #$B7
5D21: 0C 0C B7     NOP  $B70C
5D24: 0D 0D B7     ORA  $B70D
5D27: 08           PHP  
5D28: 0E 00 0A     ASL  $0A00
5D2B: 14 1E        NOP  $1E,X
5D2D: 28           PLP  
5D2E: 32           JAM  
5D2F: 3C 46 50     NOP  $5046,X
5D32: 5A           NOP  
5D33: AD 9D 76     LDA  $769D
5D36: B7 04        LAX  $04,Y
5D38: 0A           ASL  A
5D39: 85 17        STA  $17
5D3B: AD 84 11     LDA  $1184
5D3E: 18           CLC  
5D3F: 69 01        ADC  #$01
5D41: B7 04        LAX  $04,Y
5D43: 0A           ASL  A
5D44: F8           SED  
5D45: 18           CLC  
5D46: 65 17        ADC  $17
5D48: 85 17        STA  $17
5D4A: 18           CLC  
5D4B: A5 31        LDA  $31
5D4D: 65 17        ADC  $17
5D4F: 85 31        STA  $31
5D51: A5 30        LDA  $30
5D53: 69 00        ADC  #$00
5D55: 85 30        STA  $30
5D57: D8           CLD  
5D58: 60           RTS  
5D59: A5 30        LDA  $30
5D5B: 20 85 79     JSR  $7985
5D5E: AA           TAX  
5D5F: BD FF 79     LDA  $79FF,X
5D62: 8D F4 79     STA  $79F4
5D65: BD F5 79     LDA  $79F5,X
5D68: 8D F3 79     STA  $79F3
5D6B: A5 31        LDA  $31
5D6D: 20 85 79     JSR  $7985
5D70: 18           CLC  
5D71: 6D F3 79     ADC  $79F3
5D74: 8D F3 79     STA  $79F3
5D77: AD F4 79     LDA  $79F4
5D7A: 69 00        ADC  #$00
5D7C: 48           PHA  
5D7D: AD F3 79     LDA  $79F3
5D80: 48           PHA  
5D81: A9 00        LDA  #$00
5D83: 48           PHA  
5D84: A9 14        LDA  #$14
5D86: 48           PHA  
5D87: 20 99 79     JSR  $7999
5D8A: AD E9 79     LDA  $79E9
5D8D: 8D F3 79     STA  $79F3
5D90: AD EA 79     LDA  $79EA
5D93: 8D F4 79     STA  $79F4
5D96: A9 00        LDA  #$00
5D98: 48           PHA  
5D99: A5 33        LDA  $33
5D9B: 20 85 79     JSR  $7985
5D9E: 48           PHA  
5D9F: A9 00        LDA  #$00
5DA1: 48           PHA  
5DA2: A9 3C        LDA  #$3C
5DA4: 48           PHA  
5DA5: 20 99 79     JSR  $7999
5DA8: AD E9 79     LDA  $79E9
5DAB: 8D F1 79     STA  $79F1
5DAE: AD EA 79     LDA  $79EA
5DB1: 8D F2 79     STA  $79F2
5DB4: A5 34        LDA  $34
5DB6: 20 85 79     JSR  $7985
5DB9: 18           CLC  
5DBA: 6D F1 79     ADC  $79F1
5DBD: 8D F1 79     STA  $79F1
5DC0: AD F2 79     LDA  $79F2
5DC3: 69 00        ADC  #$00
5DC5: 8D F2 79     STA  $79F2
5DC8: AD F4 79     LDA  $79F4
5DCB: 48           PHA  
5DCC: AD F3 79     LDA  $79F3
5DCF: 48           PHA  
5DD0: AD F2 79     LDA  $79F2
5DD3: 48           PHA  
5DD4: AD F1 79     LDA  $79F1
5DD7: 48           PHA  
5DD8: 20 09 7A     JSR  $7A09
5DDB: AD 5F 7A     LDA  $7A5F
5DDE: 8D F1 79     STA  $79F1
5DE1: AD 60 7A     LDA  $7A60
5DE4: 48           PHA  
5DE5: AD F1 79     LDA  $79F1
5DE8: 48           PHA  
5DE9: A9 00        LDA  #$00
5DEB: 48           PHA  
5DEC: A9 0A        LDA  #$0A
5DEE: 48           PHA  
5DEF: 20 99 79     JSR  $7999
5DF2: AD EA 79     LDA  $79EA
5DF5: 48           PHA  
5DF6: AD E9 79     LDA  $79E9
5DF9: 48           PHA  
5DFA: A9 00        LDA  #$00
5DFC: 48           PHA  
5DFD: A9 05        LDA  #$05
5DFF: 38           SEC  
5E00: ED 84 11     SBC  $1184
5E03: 48           PHA  
5E04: 20 09 7A     JSR  $7A09
5E07: 18           CLC  
5E08: AD 5F 7A     LDA  $7A5F
5E0B: 6D 95 76     ADC  $7695
5E0E: 8D 95 76     STA  $7695
5E11: 8D 97 76     STA  $7697
5E14: AD 60 7A     LDA  $7A60
5E17: 6D 96 76     ADC  $7696
5E1A: 8D 96 76     STA  $7696
5E1D: 8D 98 76     STA  $7698
5E20: 60           RTS  
5E21: A8           TAY  
5E22: 29 F0        AND  #$F0
5E24: 4A           LSR  A
5E25: 85 17        STA  $17
5E27: 4A           LSR  A
5E28: 4A           LSR  A
5E29: 18           CLC  
5E2A: 65 17        ADC  $17
5E2C: 85 17        STA  $17
5E2E: 98           TYA  
5E2F: 29 0F        AND  #$0F
5E31: 18           CLC  
5E32: 65 17        ADC  $17
5E34: 60           RTS  
5E35: 68           PLA  
5E36: 8D EF 79     STA  $79EF
5E39: 68           PLA  
5E3A: 8D F0 79     STA  $79F0
5E3D: 68           PLA  
5E3E: 8D E9 79     STA  $79E9
5E41: 68           PLA  
5E42: 8D EA 79     STA  $79EA
5E45: 68           PLA  
5E46: 8D EB 79     STA  $79EB
5E49: 68           PLA  
5E4A: 8D EC 79     STA  $79EC
5E4D: A9 00        LDA  #$00
5E4F: 8D ED 79     STA  $79ED
5E52: 8D EE 79     STA  $79EE
5E55: A2 11        LDX  #$11
5E57: 18           CLC  
5E58: 6E EE 79     ROR  $79EE
5E5B: 6E ED 79     ROR  $79ED
5E5E: 6E EA 79     ROR  $79EA
5E61: 6E E9 79     ROR  $79E9
5E64: 90 13        BCC  $5E79
5E66: 18           CLC  
5E67: AD EB 79     LDA  $79EB
5E6A: 6D ED 79     ADC  $79ED
5E6D: 8D ED 79     STA  $79ED
5E70: AD EC 79     LDA  $79EC
5E73: 6D EE 79     ADC  $79EE
5E76: 8D EE 79     STA  $79EE
5E79: CA           DEX  
5E7A: D0 DC        BNE  $5E58
5E7C: AD F0 79     LDA  $79F0
5E7F: 48           PHA  
5E80: AD EF 79     LDA  $79EF
5E83: 48           PHA  
5E84: 60           RTS  
5E85: B7 0D        LAX  $0D,Y
5E87: 00           BRK  
5E88: 64 C8        NOP  $C8
5E8A: 2C 90 F4     BIT  $F490
5E8D: 58           CLI  
5E8E: BC 20 84     LDY  $8420,X
5E91: 00           BRK  
5E92: 00           BRK  
5E93: 00           BRK  
5E94: 01 01        ORA  ($01,X)
5E96: 01 02        ORA  ($02,X)
5E98: 02           JAM  
5E99: 03 03        SLO  ($03,X)
5E9B: 68           PLA  
5E9C: 8D EF 79     STA  $79EF
5E9F: 68           PLA  
5EA0: 8D F0 79     STA  $79F0
5EA3: 68           PLA  
5EA4: 8D 63 7A     STA  $7A63
5EA7: 68           PLA  
5EA8: 8D 64 7A     STA  $7A64
5EAB: 68           PLA  
5EAC: 8D 5F 7A     STA  $7A5F
5EAF: 68           PLA  
5EB0: 8D 60 7A     STA  $7A60
5EB3: A9 00        LDA  #$00
5EB5: 8D 61 7A     STA  $7A61
5EB8: 8D 62 7A     STA  $7A62
5EBB: A2 10        LDX  #$10
5EBD: 2E 5F 7A     ROL  $7A5F
5EC0: 2E 60 7A     ROL  $7A60
5EC3: 2E 61 7A     ROL  $7A61
5EC6: 2E 62 7A     ROL  $7A62
5EC9: 38           SEC  
5ECA: AD 61 7A     LDA  $7A61
5ECD: ED 63 7A     SBC  $7A63
5ED0: A8           TAY  
5ED1: AD 62 7A     LDA  $7A62
5ED4: ED 64 7A     SBC  $7A64
5ED7: 90 06        BCC  $5EDF
5ED9: 8C 61 7A     STY  $7A61
5EDC: 8D 62 7A     STA  $7A62
5EDF: CA           DEX  
5EE0: D0 DB        BNE  $5EBD
5EE2: 2E 5F 7A     ROL  $7A5F
5EE5: 2E 60 7A     ROL  $7A60
5EE8: AD F0 79     LDA  $79F0
5EEB: 48           PHA  
5EEC: AD EF 79     LDA  $79EF
5EEF: 48           PHA  
5EF0: 60           RTS  
5EF1: B7 06        LAX  $06,Y
5EF3: 00           BRK  
5EF4: A9 26        LDA  #$26
5EF6: 20 2D 95     JSR  $952D
5EF9: AD 0A 7B     LDA  $7B0A
5EFC: 0A           ASL  A
5EFD: 18           CLC  
5EFE: 6D 0A 7B     ADC  $7B0A
5F01: AA           TAX  
5F02: A9 01        LDA  #$01
5F04: 8D 06 7B     STA  $7B06
5F07: A9 07        LDA  #$07
5F09: 8D 08 7B     STA  $7B08
5F0C: A0 02        LDY  #$02
5F0E: AD 08 7B     LDA  $7B08
5F11: F0 05        BEQ  $5F18
5F13: CE 08 7B     DEC  $7B08
5F16: 10 0F        BPL  $5F27
5F18: AD 74 11     LDA  $1174
5F1B: F0 25        BEQ  $5F42
5F1D: A5 1B        LDA  $1B
5F1F: C9 01        CMP  #$01
5F21: F0 4B        BEQ  $5F6E
5F23: C9 02        CMP  #$02
5F25: F0 58        BEQ  $5F7F
5F27: AD 06 7B     LDA  $7B06
5F2A: 9D 4A 6B     STA  $6B4A,X
5F2D: 8C 02 7B     STY  $7B02
5F30: 8E 04 7B     STX  $7B04
5F33: 20 49 6A     JSR  $6A49
5F36: AE 04 7B     LDX  $7B04
5F39: AC 02 7B     LDY  $7B02
5F3C: 20 1A 92     JSR  $921A
5F3F: 4C 7F 7A     JMP  $7A7F
5F42: AD 06 7B     LDA  $7B06
5F45: C9 1B        CMP  #$1B
5F47: D0 13        BNE  $5F5C
5F49: A9 00        LDA  #$00
5F4B: 9D 4A 6B     STA  $6B4A,X
5F4E: AD 74 11     LDA  $1174
5F51: F0 FB        BEQ  $5F4E
5F53: C0 02        CPY  #$02
5F55: F0 32        BEQ  $5F89
5F57: C8           INY  
5F58: CA           DEX  
5F59: 4C FA 7A     JMP  $7AFA
5F5C: 9D 4A 6B     STA  $6B4A,X
5F5F: A9 01        LDA  #$01
5F61: 8D 06 7B     STA  $7B06
5F64: AD 74 11     LDA  $1174
5F67: F0 FB        BEQ  $5F64
5F69: E8           INX  
5F6A: 88           DEY  
5F6B: 10 1C        BPL  $5F89
5F6D: 60           RTS  
5F6E: EE 06 7B     INC  $7B06
5F71: AD 06 7B     LDA  $7B06
5F74: C9 1C        CMP  #$1C
5F76: D0 11        BNE  $5F89
5F78: A9 01        LDA  #$01
5F7A: 8D 06 7B     STA  $7B06
5F7D: D0 0A        BNE  $5F89
5F7F: CE 06 7B     DEC  $7B06
5F82: D0 05        BNE  $5F89
5F84: A9 1B        LDA  #$1B
5F86: 8D 06 7B     STA  $7B06
5F89: A9 07        LDA  #$07
5F8B: 8D 08 7B     STA  $7B08
5F8E: 4C 98 7A     JMP  $7A98
5F91: B7 0A        LAX  $0A,Y
5F93: 00           BRK  
5F94: AD 95 76     LDA  $7695
5F97: 0D 96 76     ORA  $7696
5F9A: D0 01        BNE  $5F9D
5F9C: 60           RTS  
5F9D: A2 00        LDX  #$00
5F9F: 8A           TXA  
5FA0: 0A           ASL  A
5FA1: A8           TAY  
5FA2: B9 37 6B     LDA  $6B37,Y
5FA5: 38           SEC  
5FA6: CD 96 76     CMP  $7696
5FA9: 90 14        BCC  $5FBF
5FAB: F0 02        BEQ  $5FAF
5FAD: B0 0A        BCS  $5FB9
5FAF: B9 36 6B     LDA  $6B36,Y
5FB2: CD 95 76     CMP  $7695
5FB5: 90 08        BCC  $5FBF
5FB7: F0 06        BEQ  $5FBF
5FB9: E8           INX  
5FBA: E0 0A        CPX  #$0A
5FBC: D0 E1        BNE  $5F9F
5FBE: 60           RTS  
5FBF: 8E 0A 7B     STX  $7B0A
5FC2: E0 09        CPX  #$09
5FC4: D0 03        BNE  $5FC9
5FC6: 4C 8D 7B     JMP  $7B8D
5FC9: A9 08        LDA  #$08
5FCB: 85 14        STA  $14
5FCD: A4 14        LDY  $14
5FCF: A6 14        LDX  $14
5FD1: E8           INX  
5FD2: B9 68 6B     LDA  $6B68,Y
5FD5: 9D 68 6B     STA  $6B68,X
5FD8: 98           TYA  
5FD9: 0A           ASL  A
5FDA: 85 17        STA  $17
5FDC: 18           CLC  
5FDD: 65 14        ADC  $14
5FDF: A8           TAY  
5FE0: 18           CLC  
5FE1: 69 03        ADC  #$03
5FE3: AA           TAX  
5FE4: B9 4C 6B     LDA  $6B4C,Y
5FE7: 9D 4C 6B     STA  $6B4C,X
5FEA: B9 4B 6B     LDA  $6B4B,Y
5FED: 9D 4B 6B     STA  $6B4B,X
5FF0: B9 4A 6B     LDA  $6B4A,Y
5FF3: 9D 4A 6B     STA  $6B4A,X
5FF6: A5 17        LDA  $17
5FF8: A8           TAY  
5FF9: 18           CLC  
5FFA: 69 02        ADC  #$02
5FFC: AA           TAX  
5FFD: B9 37 6B     LDA  $6B37,Y
6000: 9D 37 6B     STA  $6B37,X
6003: B9 36 6B     LDA  $6B36,Y
6006: 9D 36 6B     STA  $6B36,X
6009: A5 14        LDA  $14
600B: CD 0A 7B     CMP  $7B0A
600E: F0 05        BEQ  $6015
6010: C6 14        DEC  $14
6012: 4C 45 7B     JMP  $7B45
6015: AD 0A 7B     LDA  $7B0A
6018: 0A           ASL  A
6019: AA           TAX  
601A: AD 95 76     LDA  $7695
601D: 9D 36 6B     STA  $6B36,X
6020: AD 96 76     LDA  $7696
6023: 9D 37 6B     STA  $6B37,X
6026: 8A           TXA  
6027: 18           CLC  
6028: 6D 0A 7B     ADC  $7B0A
602B: AA           TAX  
602C: A9 00        LDA  #$00
602E: 9D 4A 6B     STA  $6B4A,X
6031: 9D 4B 6B     STA  $6B4B,X
6034: 9D 4C 6B     STA  $6B4C,X
6037: AE 0A 7B     LDX  $7B0A
603A: AD 99 76     LDA  $7699
603D: 18           CLC  
603E: 69 01        ADC  #$01
6040: 9D 68 6B     STA  $6B68,X
6043: 20 49 6A     JSR  $6A49
6046: 20 65 7A     JSR  $7A65
6049: 20 49 6A     JSR  $6A49
604C: 20 3C CA     JSR  $CA3C
604F: 20 1A 92     JSR  $921A
6052: A9 00        LDA  #$00
6054: 8D 1A D0     STA  $D01A
6057: 20 E7 7B     JSR  $7BE7
605A: A9 01        LDA  #$01
605C: 8D 1A D0     STA  $D01A
605F: 68           PLA  
6060: 68           PLA  
6061: A9 00        LDA  #$00
6063: 8D 95 76     STA  $7695
6066: 8D 96 76     STA  $7696
6069: 8D FF 08     STA  $08FF
606C: 4C DE 67     JMP  $67DE
606F: A9 0F        LDA  #$0F
6071: A2 08        LDX  #$08
6073: A8           TAY  
6074: 20 BA FF     JSR  $FFBA
6077: A9 11        LDA  #$11
6079: A2 D7        LDX  #$D7
607B: A0 C9        LDY  #$C9
607D: 20 BD FF     JSR  $FFBD
6080: 20 C0 FF     JSR  $FFC0
6083: B0 2B        BCS  $60B0
6085: A9 05        LDA  #$05
6087: A2 08        LDX  #$08
6089: A8           TAY  
608A: 20 BA FF     JSR  $FFBA
608D: A9 12        LDA  #$12
608F: A2 D8        LDX  #$D8
6091: A0 C9        LDY  #$C9
6093: 20 BD FF     JSR  $FFBD
6096: 20 C0 FF     JSR  $FFC0
6099: A2 05        LDX  #$05
609B: 20 C9 FF     JSR  $FFC9
609E: A0 00        LDY  #$00
60A0: B9 36 6B     LDA  $6B36,Y
60A3: 20 D2 FF     JSR  $FFD2
60A6: C8           INY  
60A7: C0 3C        CPY  #$3C
60A9: D0 F5        BNE  $60A0
60AB: A9 05        LDA  #$05
60AD: 20 C3 FF     JSR  $FFC3
60B0: A9 0F        LDA  #$0F
60B2: 20 C3 FF     JSR  $FFC3
60B5: 20 E7 FF     JSR  $FFE7
60B8: 60           RTS  
60B9: 50 41        BVC  $60FC
60BB: 4C 20 42     JMP  $4220
60BE: 59 20 4A     EOR  $4A20,Y
60C1: 45 44        EOR  $44
60C3: 49 20        EOR  #$20
60C5: 21 21        AND  ($21,X)
60C7: 20 20 54     JSR  $5420
60CA: 48           PHA  
60CB: 45 20        EOR  $20
60CD: 54 4F        NOP  $4F,X
60CF: 57 45        SRE  $45,X
60D1: 52           JAM  
60D2: 20 49 53     JSR  $5349
60D5: 20 44 45     JSR  $4544
60D8: 53 54        SRE  ($54),Y
60DA: 52           JAM  
60DB: 4F 59 45     SRE  $4559
60DE: 44 2E        NOP  $2E
60E0: 20 41 53     JSR  $5341
60E3: 20 42 52     JSR  $5242
60E6: 49 47        EOR  #$47
60E8: 48           PHA  
60E9: 54 B7        NOP  $B7,X
60EB: 07 20        SLO  $20
60ED: 49 4E        EOR  #$4E
60EF: 20 49 54     JSR  $5449
60F2: 53 20        SRE  ($20),Y
60F4: 44 45        NOP  $45
60F6: 4D 49 53     EOR  $5349
60F9: 45 20        EOR  $20
60FB: 41 53        EOR  ($53,X)
60FD: 20 49 54     JSR  $5449
6100: 20 57 41     JSR  $4157
6103: 53 20        SRE  ($20),Y
6105: 44 41        NOP  $41
6107: 52           JAM  
6108: 4B 20        ALR  #$20
610A: 49 4E        EOR  #$4E
610C: 20 49 54     JSR  $5449
610F: 53 B7        SRE  ($B7),Y
6111: 05 20        ORA  $20
6113: 50 52        BVC  $6167
6115: 45 53        EOR  $53
6117: 45 4E        EOR  $4E
6119: 43 45        SRE  ($45,X)
611B: 2E 20 41     ROL  $4120
611E: 20 43 48     JSR  $4843
6121: 41 50        EOR  ($50,X)
6123: 54 45        NOP  $45,X
6125: 52           JAM  
6126: 20 49 53     JSR  $5349
6129: 20 46 49     JSR  $4946
612C: 4E 49 53     LSR  $5349
612F: 48           PHA  
6130: 45 44        EOR  $44
6132: 20 41 4E     JSR  $4E41
6135: 44 B7        NOP  $B7
6137: 05 20        ORA  $20
6139: 41 4E        EOR  ($4E,X)
613B: 4F 54 48     SRE  $4854
613E: 45 52        EOR  $52
6140: 20 56 4F     JSR  $4F56
6143: 4C 55 4D     JMP  $4D55
6146: 45 20        EOR  $20
6148: 49 53        EOR  #$53
614A: 20 50 55     JSR  $5550
614D: 54 20        NOP  $20,X
614F: 4F 4E 20     SRE  $204E
6152: 54 48        NOP  $48,X
6154: 45 20        EOR  $20
6156: 53 48        SRE  ($48),Y
6158: 45 4C        EOR  $4C
615A: 46 2E        LSR  $2E
615C: B7 05        LAX  $05,Y
615E: 20 42 55     JSR  $5542
6161: 54 20        NOP  $20,X
6163: 54 48        NOP  $48,X
6165: 45 20        EOR  $20
6167: 53 54        SRE  ($54),Y
6169: 4F 52 59     SRE  $5952
616C: 20 49 53     JSR  $5349
616F: 20 4E 4F     JSR  $4F4E
6172: 54 20        NOP  $20,X
6174: 46 49        LSR  $49
6176: 4E 49 53     LSR  $5349
6179: 48           PHA  
617A: 45 44        EOR  $44
617C: 2E B7 0A     ROL  $0AB7
617F: 20 49 4E     JSR  $4E49
6182: 44 45        NOP  $45
6184: 45 44        EOR  $44
6186: 2C 20 49     BIT  $4920
6189: 54 20        NOP  $20,X
618B: 49 53        EOR  #$53
618D: 20 4A 55     JSR  $554A
6190: 53 54        SRE  ($54),Y
6192: 20 42 45     JSR  $4542
6195: 47 49        SRE  $49
6197: 4E 4E 49     LSR  $494E
619A: 4E 47 2E     LSR  $2E47
619D: 2E 2E FF     ROL  $FF2E
61A0: 69 7D        ADC  #$7D
61A2: DF 7D 7D     DCP  $7D7D,X
61A5: 7E 1B 7F     ROR  $7F1B,X
61A8: 91 7F        STA  ($7F),Y
61AA: 07 80        SLO  $80
61AC: 7D 80 CB     ADC  $CB80,X
61AF: 80 69        NOP  #$69
61B1: 81 DF        STA  ($DF,X)
61B3: 81 55        STA  ($55,X)
61B5: 82 F3        NOP  #$F3
61B7: 82 91        NOP  #$91
61B9: 83 07        SAX  ($07,X)
61BB: 84 7D        STY  $7D
61BD: 84 CB        STY  $CB
61BF: 84 69        STY  $69
61C1: 85 07        STA  $07
61C3: 86 7D        STX  $7D
61C5: 86 43        STX  $43
61C7: 87 B9        SAX  $B9
61C9: 87 2F        SAX  $2F
61CB: 88           DEY  
61CC: A5 88        LDA  $88
61CE: 43 89        SRE  ($89,X)
61D0: E1 89        SBC  ($89,X)
61D2: A7 8A        LAX  $8A
61D4: 1D 8B 93     ORA  $938B,X
61D7: 8B 31        ANE  #$31
61D9: 8C CF 8C     STY  $8CCF
61DC: 45 8D        EOR  $8D
61DE: 93 8D        SHA  ($8D),Y
61E0: 20 20 22     JSR  $2220
61E3: 49 20        EOR  #$20
61E5: 41 4D        EOR  ($4D,X)
61E7: 20 54 48     JSR  $4854
61EA: 45 20        EOR  $20
61EC: 4D 41 53     EOR  $5341
61EF: 54 45        NOP  $45,X
61F1: 52           JAM  
61F2: 20 4F 46     JSR  $464F
61F5: 20 4D 59     JSR  $594D
61F8: 20 46 41     JSR  $4146
61FB: 54 45        NOP  $45,X
61FD: 3B B7 0D     RLA  $0DB7,Y
6200: 20 49 20     JSR  $2049
6203: 41 4D        EOR  ($4D,X)
6205: 20 54 48     JSR  $4854
6208: 45 20        EOR  $20
620A: 43 41        SRE  ($41,X)
620C: 50 54        BVC  $6262
620E: 41 49        EOR  ($49,X)
6210: 4E 20 4F     LSR  $4F20
6213: 46 20        LSR  $20
6215: 4D 59 20     EOR  $2059
6218: 53 4F        SRE  ($4F),Y
621A: 55 4C        EOR  $4C,X
621C: 2E 22 B7     ROL  $B722
621F: 08           PHP  
6220: 20 FF B7     JSR  $B7FF
6223: 13 20        SLO  ($20),Y
6225: 57 49        SRE  $49,X
6227: 4C 4C 49     JMP  $494C
622A: 41 4D        EOR  ($4D,X)
622C: 20 45 2E     JSR  $2E45
622F: 20 48 45     JSR  $4548
6232: 4E 4C 45     LSR  $454C
6235: 59 FF 20     EOR  $20FF,Y
6238: 20 22 49     JSR  $4922
623B: 54 20        NOP  $20,X
623D: 49 53        EOR  #$53
623F: 20 4E 4F     JSR  $4F4E
6242: 54 20        NOP  $20,X
6244: 54 52        NOP  $52,X
6246: 55 54        EOR  $54,X
6248: 48           PHA  
6249: B7 19        LAX  $19,Y
624B: 20 54 48     JSR  $4854
624E: 41 54        EOR  ($54,X)
6250: 20 4D 41     JSR  $414D
6253: 4B 45        ALR  #$45
6255: 53 20        SRE  ($20),Y
6257: 4D 41 4E     EOR  $4E41
625A: 20 47 52     JSR  $5247
625D: 45 41        EOR  $41
625F: 54 2C        NOP  $2C,X
6261: B7 13        LAX  $13,Y
6263: 20 42 55     JSR  $5542
6266: 54 20        NOP  $20,X
6268: 4D 41 4E     EOR  $4E41
626B: 20 57 48     JSR  $4857
626E: 4F 20 4D     SRE  $4D20
6271: 41 4B        EOR  ($4B,X)
6273: 45 53        EOR  $53
6275: 20 54 52     JSR  $5254
6278: 55 54        EOR  $54,X
627A: 48           PHA  
627B: 20 47 52     JSR  $5247
627E: 45 41        EOR  $41
6280: 54 2E        NOP  $2E,X
6282: 22           JAM  
6283: B7 06        LAX  $06,Y
6285: 20 FF B7     JSR  $B7FF
6288: 1A           NOP  
6289: 20 43 4F     JSR  $4F43
628C: 4E 46 55     LSR  $5546
628F: 43 49        SRE  ($49,X)
6291: 4F 55 53     SRE  $5355
6294: FF 20 20     ISB  $2020,X
6297: 22           JAM  
6298: 45 58        EOR  $58
629A: 50 45        BVC  $62E1
629C: 52           JAM  
629D: 49 45        EOR  #$45
629F: 4E 43 45     LSR  $4543
62A2: 20 49 53     JSR  $5349
62A5: 20 54 48     JSR  $4854
62A8: 45 20        EOR  $20
62AA: 57 4F        SRE  $4F,X
62AC: 52           JAM  
62AD: 53 54        SRE  ($54),Y
62AF: 20 54 45     JSR  $4554
62B2: 41 43        EOR  ($43,X)
62B4: 48           PHA  
62B5: 45 52        EOR  $52
62B7: 2E B7 08     ROL  $08B7
62BA: 20 49 54     JSR  $5449
62BD: 20 47 49     JSR  $4947
62C0: 56 45        LSR  $45,X
62C2: 53 20        SRE  ($20),Y
62C4: 54 48        NOP  $48,X
62C6: 45 20        EOR  $20
62C8: 54 45        NOP  $45,X
62CA: 53 54        SRE  ($54),Y
62CC: 20 42 45     JSR  $4542
62CF: 46 4F        LSR  $4F
62D1: 52           JAM  
62D2: 45 20        EOR  $20
62D4: 50 52        BVC  $6328
62D6: 45 53        EOR  $53
62D8: 45 4E        EOR  $4E
62DA: 54 49        NOP  $49,X
62DC: 4E 47 B7     LSR  $B747
62DF: 05 20        ORA  $20
62E1: 54 48        NOP  $48,X
62E3: 45 20        EOR  $20
62E5: 4C 45 53     JMP  $5345
62E8: 53 4F        SRE  ($4F),Y
62EA: 4E 2E 22     LSR  $222E
62ED: B7 19        LAX  $19,Y
62EF: 20 FF B7     JSR  $B7FF
62F2: 1A           NOP  
62F3: 20 56 45     JSR  $4556
62F6: 52           JAM  
62F7: 4E 4F 4E     LSR  $4E4F
62FA: 20 4C 41     JSR  $414C
62FD: 57 FF        SRE  $FF,X
62FF: 20 20 22     JSR  $2220
6302: 49 4E        EOR  #$4E
6304: 20 54 48     JSR  $4854
6307: 45 20        EOR  $20
6309: 53 43        SRE  ($43),Y
630B: 41 4C        EOR  ($4C,X)
630D: 45 20        EOR  $20
630F: 4F 46 20     SRE  $2046
6312: 44 45        NOP  $45
6314: 53 54        SRE  ($54),Y
6316: 49 4E        EOR  #$4E
6318: 49 45        EOR  #$45
631A: 53 2C        SRE  ($2C),Y
631C: 20 42 52     JSR  $5242
631F: 41 57        EOR  ($57,X)
6321: 4E B7 08     LSR  $08B7
6324: 20 57 49     JSR  $4957
6327: 4C 4C 20     JMP  $204C
632A: 4E 45 56     LSR  $5645
632D: 45 52        EOR  $52
632F: 20 57 45     JSR  $4557
6332: 49 47        EOR  #$47
6334: 48           PHA  
6335: 20 41 53     JSR  $5341
6338: 20 4D 55     JSR  $554D
633B: 43 48        SRE  ($48,X)
633D: 20 41 53     JSR  $5341
6340: 20 42 52     JSR  $5242
6343: 41 49        EOR  ($49,X)
6345: 4E 2E 22     LSR  $222E
6348: 20 20 FF     JSR  $FF20
634B: B7 10        LAX  $10,Y
634D: 20 4A 41     JSR  $414A
6350: 4D 45 53     EOR  $5345
6353: 20 52 55     JSR  $5552
6356: 53 53        SRE  ($53),Y
6358: 45 4C        EOR  $4C
635A: 4C 20 4C     JMP  $4C20
635D: 4F 57 45     SRE  $4557
6360: 4C 4C FF     JMP  $FF4C
6363: 20 20 22     JSR  $2220
6366: 43 48        SRE  ($48,X)
6368: 41 4E        EOR  ($4E,X)
636A: 47 45        SRE  $45
636C: 20 59 4F     JSR  $4F59
636F: 55 52        EOR  $52,X
6371: 20 54 48     JSR  $4854
6374: 4F 55 47     SRE  $4755
6377: 48           PHA  
6378: 54 53        NOP  $53,X
637A: B7 14        LAX  $14,Y
637C: 20 41 4E     JSR  $4E41
637F: 44 20        NOP  $20
6381: 59 4F 55     EOR  $554F,Y
6384: 20 43 48     JSR  $4843
6387: 41 4E        EOR  ($4E,X)
6389: 47 45        SRE  $45
638B: 20 59 4F     JSR  $4F59
638E: 55 52        EOR  $52,X
6390: 20 57 4F     JSR  $4F57
6393: 52           JAM  
6394: 4C 44 2E     JMP  $2E44
6397: 22           JAM  
6398: B7 0A        LAX  $0A,Y
639A: 20 FF B7     JSR  $B7FF
639D: 10 20        BPL  $63BF
639F: 4E 4F 52     LSR  $524F
63A2: 4D 41 4E     EOR  $4E41
63A5: 20 56 49     JSR  $4956
63A8: 4E 43 45     LSR  $4543
63AB: 4E 54 20     LSR  $2054
63AE: 50 45        BVC  $63F5
63B0: 41 4C        EOR  ($4C,X)
63B2: 45 FF        EOR  $FF
63B4: 20 20 22     JSR  $2220
63B7: 44 4F        NOP  $4F
63B9: 20 4E 4F     JSR  $4F4E
63BC: 54 20        NOP  $20,X
63BE: 4E 45 45     LSR  $4545
63C1: 44 4C        NOP  $4C
63C3: 45 53        EOR  $53
63C5: 53 4C        SRE  ($4C),Y
63C7: 59 20 45     EOR  $4520,Y
63CA: 4E 44 41     LSR  $4144
63CD: 4E 47 45     LSR  $4547
63D0: 52           JAM  
63D1: 20 59 4F     JSR  $4F59
63D4: 55 52        EOR  $52,X
63D6: B7 09        LAX  $09,Y
63D8: 20 4C 49     JSR  $494C
63DB: 56 45        LSR  $45,X
63DD: 53 20        SRE  ($20),Y
63DF: 55 4E        EOR  $4E,X
63E1: 54 49        NOP  $49,X
63E3: 4C 20 49     JMP  $4920
63E6: 20 47 49     JSR  $4947
63E9: 56 45        LSR  $45,X
63EB: 20 59 4F     JSR  $4F59
63EE: 55 20        EOR  $20,X
63F0: 54 48        NOP  $48,X
63F2: 45 20        EOR  $20
63F4: 53 49        SRE  ($49),Y
63F6: 47 4E        SRE  $4E
63F8: 41 4C        EOR  ($4C,X)
63FA: 2E 22 20     ROL  $2022
63FD: 20 FF B7     JSR  $B7FF
6400: 10 20        BPL  $6422
6402: 44 57        NOP  $57
6404: 49 47        EOR  #$47
6406: 48           PHA  
6407: 54 20        NOP  $20,X
6409: 44 2E        NOP  $2E
640B: 20 45 49     JSR  $4945
640E: 53 45        SRE  ($45),Y
6410: 4E 48 4F     LSR  $4F48
6413: 57 45        SRE  $45,X
6415: 52           JAM  
6416: FF 20 20     ISB  $2020,X
6419: 22           JAM  
641A: 54 4F        NOP  $4F,X
641C: 20 4B 4E     JSR  $4E4B
641F: 4F 57 20     SRE  $2057
6422: 41 4E        EOR  ($4E,X)
6424: 44 20        NOP  $20
6426: 4E 4F 54     LSR  $544F
6429: 20 41 43     JSR  $4341
642C: 54 20        NOP  $20,X
642E: 49 53        EOR  #$53
6430: 20 54 4F     JSR  $4F54
6433: 20 4E 4F     JSR  $4F4E
6436: 54 20        NOP  $20,X
6438: 4B 4E        ALR  #$4E
643A: 4F 57 2E     SRE  $2E57
643D: 22           JAM  
643E: 20 FF B7     JSR  $B7FF
6441: 16 20        ASL  $20,X
6443: 57 41        SRE  $41,X
6445: 4E 47 20     LSR  $2047
6448: 59 41 4E     EOR  $4E41,Y
644B: 47 20        SRE  $20
644D: 4D 49 4E     EOR  $4E49
6450: 47 FF        SRE  $FF
6452: 20 20 22     JSR  $2220
6455: 54 48        NOP  $48,X
6457: 45 20        EOR  $20
6459: 44 4F        NOP  $4F
645B: 4F 52 20     SRE  $2052
645E: 54 4F        NOP  $4F,X
6460: 20 59 4F     JSR  $4F59
6463: 55 52        EOR  $52,X
6465: 20 43 41     JSR  $4143
6468: 47 45        SRE  $45
646A: 20 49 53     JSR  $5349
646D: 20 4F 50     JSR  $504F
6470: 45 4E        EOR  $4E
6472: 2E B7 0A     ROL  $0AB7
6475: 20 41 4C     JSR  $4C41
6478: 4C 20 59     JMP  $5920
647B: 4F 55 20     SRE  $2055
647E: 48           PHA  
647F: 41 56        EOR  ($56,X)
6481: 45 20        EOR  $20
6483: 54 4F        NOP  $4F,X
6485: 20 44 4F     JSR  $4F44
6488: 20 49 53     JSR  $5349
648B: 20 57 41     JSR  $4157
648E: 4C 4B 20     JMP  $204B
6491: 4F 55 54     SRE  $5455
6494: 2C B7 09     BIT  $09B7
6497: 20 49 46     JSR  $4649
649A: 20 59 4F     JSR  $4F59
649D: 55 20        EOR  $20,X
649F: 44 41        NOP  $41
64A1: 52           JAM  
64A2: 45 2E        EOR  $2E
64A4: 22           JAM  
64A5: B7 18        LAX  $18,Y
64A7: 20 FF B7     JSR  $B7FF
64AA: 18           CLC  
64AB: 20 47 45     JSR  $4547
64AE: 4F 52 47     SRE  $4752
64B1: 45 20        EOR  $20
64B3: 4C 55 43     JMP  $4355
64B6: 41 53        EOR  ($53,X)
64B8: FF 20 20     ISB  $2020,X
64BB: 22           JAM  
64BC: 50 52        BVC  $6510
64BE: 55 44        EOR  $44,X
64C0: 45 4E        EOR  $4E
64C2: 43 45        SRE  ($45,X)
64C4: 20 4B 45     JSR  $454B
64C7: 45 50        EOR  $50
64C9: 53 20        SRE  ($20),Y
64CB: 4C 49 46     JMP  $4649
64CE: 45 20        EOR  $20
64D0: 53 41        SRE  ($41),Y
64D2: 46 45        LSR  $45
64D4: 2C B7 0F     BIT  $0FB7
64D7: 20 42 55     JSR  $5542
64DA: 54 20        NOP  $20,X
64DC: 44 4F        NOP  $4F
64DE: 45 53        EOR  $53
64E0: 20 4E 4F     JSR  $4F4E
64E3: 54 20        NOP  $20,X
64E5: 4F 46 54     SRE  $5446
64E8: 45 4E        EOR  $4E
64EA: 20 4D 41     JSR  $414D
64ED: 4B 45        ALR  #$45
64EF: 20 49 54     JSR  $5449
64F2: 20 48 41     JSR  $4148
64F5: 50 50        BVC  $6547
64F7: 59 2E 22     EOR  $222E,Y
64FA: 20 20 20     JSR  $2020
64FD: FF B7 16     ISB  $16B7,X
6500: 20 53 41     JSR  $4153
6503: 4D 55 45     EOR  $4555
6506: 4C 20 4A     JMP  $4A20
6509: 4F 48 4E     SRE  $4E48
650C: 53 4F        SRE  ($4F),Y
650E: 4E FF 20     LSR  $20FF
6511: 20 22 4D     JSR  $4D22
6514: 49 4C        EOR  #$4C
6516: 49 54        EOR  #$54
6518: 41 52        EOR  ($52,X)
651A: 59 20 49     EOR  $4920,Y
651D: 4E 54 45     LSR  $4554
6520: 4C 4C 49     JMP  $494C
6523: 47 45        SRE  $45
6525: 4E 43 45     LSR  $4543
6528: B7 13        LAX  $13,Y
652A: 20 49 53     JSR  $5349
652D: 20 41 20     JSR  $2041
6530: 43 4F        SRE  ($4F,X)
6532: 4E 54 52     LSR  $5254
6535: 41 44        EOR  ($44,X)
6537: 49 43        EOR  #$43
6539: 54 49        NOP  $49,X
653B: 4F 4E 20     SRE  $204E
653E: 49 4E        EOR  #$4E
6540: 20 54 45     JSR  $4554
6543: 52           JAM  
6544: 4D 53 2E     EOR  $2E53
6547: 22           JAM  
6548: B7 08        LAX  $08,Y
654A: 20 FF B7     JSR  $B7FF
654D: 18           CLC  
654E: 20 47 52     JSR  $5247
6551: 4F 55 43     SRE  $4355
6554: 48           PHA  
6555: 4F 20 4D     SRE  $4D20
6558: 41 52        EOR  ($52,X)
655A: 58           CLI  
655B: FF 20 20     ISB  $2020,X
655E: 22           JAM  
655F: 49 20        EOR  #$20
6561: 48           PHA  
6562: 41 56        EOR  ($56,X)
6564: 45 20        EOR  $20
6566: 4F 46 46     SRE  $4646
6569: 45 4E        EOR  $4E
656B: 44 45        NOP  $45
656D: 44 20        NOP  $20
656F: 47 4F        SRE  $4F
6571: 44 20        NOP  $20
6573: 41 4E        EOR  ($4E,X)
6575: 44 20        NOP  $20
6577: 4D 41 4E     EOR  $4E41
657A: 4B 49        ALR  #$49
657C: 4E 44 B7     LSR  $B744
657F: 09 20        ORA  #$20
6581: 42           JAM  
6582: 45 43        EOR  $43
6584: 41 55        EOR  ($55,X)
6586: 53 45        SRE  ($45),Y
6588: 20 4D 59     JSR  $594D
658B: 20 57 4F     JSR  $4F57
658E: 52           JAM  
658F: 4B 20        ALR  #$20
6591: 44 49        NOP  $49
6593: 44 20        NOP  $20
6595: 4E 4F 54     LSR  $544F
6598: 20 52 45     JSR  $4552
659B: 41 43        EOR  ($43,X)
659D: 48           PHA  
659E: B7 0B        LAX  $0B,Y
65A0: 20 54 48     JSR  $4854
65A3: 45 20        EOR  $20
65A5: 51 55        EOR  ($55),Y
65A7: 41 4C        EOR  ($4C,X)
65A9: 49 54        EOR  #$54
65AB: 59 20 49     EOR  $4920,Y
65AE: 54 20        NOP  $20,X
65B0: 53 48        SRE  ($48),Y
65B2: 4F 55 4C     SRE  $4C55
65B5: 44 20        NOP  $20
65B7: 48           PHA  
65B8: 41 56        EOR  ($56,X)
65BA: 45 2E        EOR  $2E
65BC: 22           JAM  
65BD: B7 09        LAX  $09,Y
65BF: 20 FF B7     JSR  $B7FF
65C2: 13 20        SLO  ($20),Y
65C4: 4C 45 4F     JMP  $4F45
65C7: 4E 41 52     LSR  $5241
65CA: 44 4F        NOP  $4F
65CC: 20 44 41     JSR  $4144
65CF: 20 56 49     JSR  $4956
65D2: 4E 43 49     LSR  $4943
65D5: FF 20 20     ISB  $2020,X
65D8: 22           JAM  
65D9: 47 52        SRE  $52
65DB: 45 41        EOR  $41
65DD: 54 20        NOP  $20,X
65DF: 53 50        SRE  ($50),Y
65E1: 49 52        EOR  #$52
65E3: 49 54        EOR  #$54
65E5: 53 20        SRE  ($20),Y
65E7: 48           PHA  
65E8: 41 56        EOR  ($56,X)
65EA: 45 20        EOR  $20
65EC: 41 4C        EOR  ($4C,X)
65EE: 57 41        SRE  $41,X
65F0: 59 53 B7     EOR  $B753,Y
65F3: 0F 20 46     SLO  $4620
65F6: 4F 55 4E     SRE  $4E55
65F9: 44 20        NOP  $20
65FB: 56 49        LSR  $49,X
65FD: 4F 4C 45     SRE  $454C
6600: 4E 54 20     LSR  $2054
6603: 4F 50 50     SRE  $5050
6606: 4F 53 49     SRE  $4953
6609: 54 49        NOP  $49,X
660B: 4F 4E B7     SRE  $B74E
660E: 10 20        BPL  $6630
6610: 46 52        LSR  $52
6612: 4F 4D 20     SRE  $204D
6615: 4D 45 44     EOR  $4445
6618: 49 4F        EOR  #$4F
661A: 43 52        SRE  ($52,X)
661C: 49 54        EOR  #$54
661E: 49 45        EOR  #$45
6620: 53 2E        SRE  ($2E),Y
6622: 22           JAM  
6623: B7 12        LAX  $12,Y
6625: 20 FF B7     JSR  $B7FF
6628: 15 20        ORA  $20,X
662A: 41 4C        EOR  ($4C,X)
662C: 42           JAM  
662D: 45 52        EOR  $52
662F: 54 20        NOP  $20,X
6631: 45 49        EOR  $49
6633: 4E 53 54     LSR  $5453
6636: 45 49        EOR  $49
6638: 4E FF 20     LSR  $20FF
663B: 20 22 44     JSR  $4422
663E: 45 53        EOR  $53
6640: 54 49        NOP  $49,X
6642: 4E 59 20     LSR  $2059
6645: 49 53        EOR  #$53
6647: 20 4E 4F     JSR  $4F4E
664A: 54 20        NOP  $20,X
664C: 41 20        EOR  ($20,X)
664E: 4D 41 54     EOR  $5441
6651: 54 45        NOP  $45,X
6653: 52           JAM  
6654: 20 4F 46     JSR  $464F
6657: 20 43 48     JSR  $4843
665A: 41 4E        EOR  ($4E,X)
665C: 43 45        SRE  ($45,X)
665E: 2C B7 06     BIT  $06B7
6661: 20 49 54     JSR  $5449
6664: 20 49 53     JSR  $5349
6667: 20 41 20     JSR  $2041
666A: 4D 41 54     EOR  $5441
666D: 54 45        NOP  $45,X
666F: 52           JAM  
6670: 20 4F 46     JSR  $464F
6673: 20 43 48     JSR  $4843
6676: 4F 49 43     SRE  $4349
6679: 45 2E        EOR  $2E
667B: 22           JAM  
667C: B7 0B        LAX  $0B,Y
667E: 20 FF B7     JSR  $B7FF
6681: 0D 20 57     ORA  $5720
6684: 49 4C        EOR  #$4C
6686: 4C 49 41     JMP  $4149
6689: 4D 20 4A     EOR  $4A20
668C: 45 4E        EOR  $4E
668E: 4E 49 4E     LSR  $4E49
6691: 47 53        SRE  $53
6693: 20 42 52     JSR  $5242
6696: 59 41 4E     EOR  $4E41,Y
6699: 54 FF        NOP  $FF,X
669B: 20 20 22     JSR  $2220
669E: 54 48        NOP  $48,X
66A0: 45 52        EOR  $52
66A2: 45 20        EOR  $20
66A4: 49 53        EOR  #$53
66A6: 20 4E 4F     JSR  $4F4E
66A9: 20 46 41     JSR  $4146
66AC: 49 4C        EOR  #$4C
66AE: 55 52        EOR  $52,X
66B0: 45 B7        EOR  $B7
66B2: 15 20        ORA  $20,X
66B4: 45 58        EOR  $58
66B6: 43 45        SRE  ($45,X)
66B8: 50 54        BVC  $670E
66BA: 20 49 4E     JSR  $4E49
66BD: 20 4E 4F     JSR  $4F4E
66C0: 20 4C 4F     JSR  $4F4C
66C3: 4E 47 45     LSR  $4547
66C6: 52           JAM  
66C7: 20 54 52     JSR  $5254
66CA: 59 49 4E     EOR  $4E49,Y
66CD: 47 2E        SRE  $2E
66CF: 22           JAM  
66D0: B7 09        LAX  $09,Y
66D2: 20 FF B7     JSR  $B7FF
66D5: 16 20        ASL  $20,X
66D7: 45 4C        EOR  $4C
66D9: 42           JAM  
66DA: 45 52        EOR  $52
66DC: 54 20        NOP  $20,X
66DE: 48           PHA  
66DF: 55 42        EOR  $42,X
66E1: 42           JAM  
66E2: 41 52        EOR  ($52,X)
66E4: 44 FF        NOP  $FF
66E6: 20 20 22     JSR  $2220
66E9: 45 43        EOR  $43
66EB: 53 54        SRE  ($54),Y
66ED: 41 53        EOR  ($53,X)
66EF: 59 20 57     EOR  $5720,Y
66F2: 49 54        EOR  #$54
66F4: 48           PHA  
66F5: 4F 55 54     SRE  $5455
66F8: 20 41 47     JSR  $4741
66FB: 4F 4E 59     SRE  $594E
66FE: 20 49 53     JSR  $5349
6701: 20 42 41     JSR  $4142
6704: 4C 4F 4E     JMP  $4E4F
6707: 45 59        EOR  $59
6709: 2E 22 20     ROL  $2022
670C: 20 20 FF     JSR  $FF20
670F: B7 13        LAX  $13,Y
6711: 20 57 49     JSR  $4957
6714: 4C 4C 49     JMP  $494C
6717: 41 4D        EOR  ($4D,X)
6719: 20 42 4C     JSR  $4C42
671C: 41 4E        EOR  ($4E,X)
671E: 43 48        SRE  ($48,X)
6720: 41 52        EOR  ($52,X)
6722: 44 FF        NOP  $FF
6724: 20 20 22     JSR  $2220
6727: 54 48        NOP  $48,X
6729: 45 52        EOR  $52
672B: 45 20        EOR  $20
672D: 49 53        EOR  #$53
672F: 20 4E 4F     JSR  $4F4E
6732: 54 48        NOP  $48,X
6734: 49 4E        EOR  #$4E
6736: 47 20        SRE  $20
6738: 59 4F 55     EOR  $554F,Y
673B: 20 43 41     JSR  $4143
673E: 4E 20 44     LSR  $4420
6741: 4F 20 54     SRE  $5420
6744: 48           PHA  
6745: 41 54        EOR  ($54,X)
6747: B7 08        LAX  $08,Y
6749: 20 43 41     JSR  $4143
674C: 4E 27 54     LSR  $5427
674F: 20 42 45     JSR  $4542
6752: 20 44 4F     JSR  $4F44
6755: 4E 45 3B     LSR  $3B45
6758: 20 4E 4F     JSR  $4F4E
675B: 54 48        NOP  $48,X
675D: 49 4E        EOR  #$4E
675F: 47 20        SRE  $20
6761: 59 4F 55     EOR  $554F,Y
6764: 20 43 41     JSR  $4143
6767: 4E 20 53     LSR  $5320
676A: 49 4E        EOR  #$4E
676C: 47 B7        SRE  $B7
676E: 05 20        ORA  $20
6770: 54 48        NOP  $48,X
6772: 41 54        EOR  ($54,X)
6774: 20 43 41     JSR  $4143
6777: 4E 27 54     LSR  $5427
677A: 20 42 45     JSR  $4542
677D: 20 53 55     JSR  $5553
6780: 4E 47 2E     LSR  $2E47
6783: 22           JAM  
6784: B7 11        LAX  $11,Y
6786: 20 FF B7     JSR  $B7FF
6789: 12           JAM  
678A: 20 4C 45     JSR  $454C
678D: 4E 4E 4F     LSR  $4F4E
6790: 4E 20 26     LSR  $2620
6793: 20 4D 43     JSR  $434D
6796: 43 41        SRE  ($41,X)
6798: 52           JAM  
6799: 54 4E        NOP  $4E,X
679B: 45 59        EOR  $59
679D: FF 20 20     ISB  $2020,X
67A0: 22           JAM  
67A1: 53 4F        SRE  ($4F),Y
67A3: 4D 45 20     EOR  $2045
67A6: 4D 45 4E     EOR  $4E45
67A9: 20 53 45     JSR  $4553
67AC: 45 20        EOR  $20
67AE: 54 48        NOP  $48,X
67B0: 49 4E        EOR  #$4E
67B2: 47 53        SRE  $53
67B4: 20 41 53     JSR  $5341
67B7: 20 54 48     JSR  $4854
67BA: 45 59        EOR  $59
67BC: 20 41 52     JSR  $5241
67BF: 45 B7        EOR  $B7
67C1: 09 20        ORA  #$20
67C3: 41 4E        EOR  ($4E,X)
67C5: 44 20        NOP  $20
67C7: 41 53        EOR  ($53,X)
67C9: 4B 20        ALR  #$20
67CB: 27 57        RLA  $57
67CD: 48           PHA  
67CE: 59 3F 27     EOR  $273F,Y
67D1: 20 49 20     JSR  $2049
67D4: 44 52        NOP  $52
67D6: 45 41        EOR  $41
67D8: 4D 20 54     EOR  $5420
67DB: 48           PHA  
67DC: 49 4E        EOR  #$4E
67DE: 47 53        SRE  $53
67E0: 20 54 48     JSR  $4854
67E3: 41 54        EOR  ($54,X)
67E5: B7 06        LAX  $06,Y
67E7: 20 4E 45     JSR  $454E
67EA: 56 45        LSR  $45,X
67EC: 52           JAM  
67ED: 20 57 45     JSR  $4557
67F0: 52           JAM  
67F1: 45 20        EOR  $20
67F3: 41 4E        EOR  ($4E,X)
67F5: 44 20        NOP  $20
67F7: 41 53        EOR  ($53,X)
67F9: 4B 20        ALR  #$20
67FB: 27 57        RLA  $57
67FD: 48           PHA  
67FE: 59 20 4E     EOR  $4E20,Y
6801: 4F 54 3F     SRE  $3F54
6804: 27 22        RLA  $22
6806: B7 07        LAX  $07,Y
6808: 20 FF B7     JSR  $B7FF
680B: 15 20        ORA  $20,X
680D: 4A           LSR  A
680E: 4F 48 4E     SRE  $4E48
6811: 20 46 2E     JSR  $2E46
6814: 20 4B 45     JSR  $454B
6817: 4E 4E 45     LSR  $454E
681A: 44 59        NOP  $59
681C: FF 20 20     ISB  $2020,X
681F: 22           JAM  
6820: 41 44        EOR  ($44,X)
6822: 56 45        LSR  $45,X
6824: 52           JAM  
6825: 53 49        SRE  ($49),Y
6827: 54 59        NOP  $59,X
6829: 20 49 4E     JSR  $4E49
682C: 54 52        NOP  $52,X
682E: 4F 44 55     SRE  $5544
6831: 43 45        SRE  ($45,X)
6833: 53 B7        SRE  ($B7),Y
6835: 14 20        NOP  $20,X
6837: 41 20        EOR  ($20,X)
6839: 4D 41 4E     EOR  $4E41
683C: 20 54 4F     JSR  $4F54
683F: 20 48 49     JSR  $4948
6842: 4D 53 45     EOR  $4553
6845: 4C 46 2E     JMP  $2E46
6848: 22           JAM  
6849: B7 13        LAX  $13,Y
684B: 20 FF B7     JSR  $B7FF
684E: 1B 20 41     SLO  $4120,Y
6851: 4E 4F 4E     LSR  $4E4F
6854: 59 4D 4F     EOR  $4F4D,Y
6857: 55 53        EOR  $53,X
6859: FF 20 20     ISB  $2020,X
685C: 22           JAM  
685D: 54 48        NOP  $48,X
685F: 45 52        EOR  $52
6861: 45 20        EOR  $20
6863: 49 53        EOR  #$53
6865: 20 4E 4F     JSR  $4F4E
6868: 54 48        NOP  $48,X
686A: 49 4E        EOR  #$4E
686C: 47 20        SRE  $20
686E: 4E 4F 42     LSR  $424F
6871: 4C 45 20     JMP  $2045
6874: 49 4E        EOR  #$4E
6876: 20 42 45     JSR  $4542
6879: 49 4E        EOR  #$4E
687B: 47 B7        SRE  $B7
687D: 09 20        ORA  #$20
687F: 53 55        SRE  ($55),Y
6881: 50 45        BVC  $68C8
6883: 52           JAM  
6884: 49 4F        EOR  #$4F
6886: 52           JAM  
6887: 20 54 4F     JSR  $4F54
688A: 20 4F 54     JSR  $544F
688D: 48           PHA  
688E: 45 52        EOR  $52
6890: 20 4D 45     JSR  $454D
6893: 4E 3B B7     LSR  $B73B
6896: 12           JAM  
6897: 20 4E 4F     JSR  $4F4E
689A: 42           JAM  
689B: 49 4C        EOR  #$4C
689D: 49 54        EOR  #$54
689F: 59 20 49     EOR  $4920,Y
68A2: 53 20        SRE  ($20),Y
68A4: 49 4E        EOR  #$4E
68A6: 20 42 45     JSR  $4542
68A9: 49 4E        EOR  #$4E
68AB: 47 20        SRE  $20
68AD: 53 55        SRE  ($55),Y
68AF: 50 45        BVC  $68F6
68B1: 52           JAM  
68B2: 49 4F        EOR  #$4F
68B4: 52           JAM  
68B5: B7 0B        LAX  $0B,Y
68B7: 20 54 4F     JSR  $4F54
68BA: 20 59 4F     JSR  $4F59
68BD: 55 52        EOR  $52,X
68BF: 20 50 52     JSR  $5250
68C2: 45 56        EOR  $56
68C4: 49 4F        EOR  #$4F
68C6: 55 53        EOR  $53,X
68C8: 20 53 45     JSR  $4553
68CB: 4C 46 2E     JMP  $2E46
68CE: 22           JAM  
68CF: B7 0E        LAX  $0E,Y
68D1: 20 FF B7     JSR  $B7FF
68D4: 17 20        SLO  $20,X
68D6: 48           PHA  
68D7: 49 4E        EOR  #$4E
68D9: 44 55        NOP  $55
68DB: 20 50 52     JSR  $5250
68DE: 4F 56 45     SRE  $4556
68E1: 52           JAM  
68E2: 42           JAM  
68E3: FF 20 20     ISB  $2020,X
68E6: 22           JAM  
68E7: 49 4E        EOR  #$4E
68E9: 20 54 48     JSR  $4854
68EC: 45 20        EOR  $20
68EE: 46 49        LSR  $49
68F0: 47 48        SRE  $48
68F2: 54 20        NOP  $20,X
68F4: 46 4F        LSR  $4F
68F6: 52           JAM  
68F7: 20 53 55     JSR  $5553
68FA: 52           JAM  
68FB: 56 49        LSR  $49,X
68FD: 56 41        LSR  $41,X
68FF: 4C 2C 20     JMP  $202C
6902: 41 20        EOR  ($20,X)
6904: 54 49        NOP  $49,X
6906: 45 20        EOR  $20
6908: 4F 52 B7     SRE  $B752
690B: 05 20        ORA  $20
690D: 53 50        SRE  ($50),Y
690F: 4C 49 54     JMP  $5449
6912: 20 44 45     JSR  $4544
6915: 43 49        SRE  ($49,X)
6917: 53 49        SRE  ($49),Y
6919: 4F 4E 20     SRE  $204E
691C: 53 49        SRE  ($49),Y
691E: 4D 50 4C     EOR  $4C50
6921: 59 20 57     EOR  $5720,Y
6924: 49 4C        EOR  #$4C
6926: 4C 20 4E     JMP  $4E20
6929: 4F 54 20     SRE  $2054
692C: 44 4F        NOP  $4F
692E: 2E 22 20     ROL  $2022
6931: 20 FF B7     JSR  $B7FF
6934: 14 20        NOP  $20,X
6936: 4D 45 52     EOR  $5245
6939: 4C 45 20     JMP  $2045
693C: 4C 2E 20     JMP  $202E
693F: 4D 45 41     EOR  $4145
6942: 43 48        SRE  ($48,X)
6944: 41 4D        EOR  ($4D,X)
6946: FF 20 20     ISB  $2020,X
6949: 22           JAM  
694A: 53 45        SRE  ($45),Y
694C: 4C 46 20     JMP  $2046
694F: 54 52        NOP  $52,X
6951: 55 53        EOR  $53,X
6953: 54 20        NOP  $20,X
6955: 49 53        EOR  #$53
6957: B7 1B        LAX  $1B,Y
6959: 20 54 48     JSR  $4854
695C: 45 20        EOR  $20
695E: 45 53        EOR  $53
6960: 53 45        SRE  ($45),Y
6962: 4E 43 45     LSR  $4543
6965: 20 4F 46     JSR  $464F
6968: 20 48 45     JSR  $4548
696B: 52           JAM  
696C: 4F 49 53     SRE  $5349
696F: 4D 2E 22     EOR  $222E
6972: B7 0D        LAX  $0D,Y
6974: 20 FF B7     JSR  $B7FF
6977: 11 20        ORA  ($20),Y
6979: 52           JAM  
697A: 41 4C        EOR  ($4C,X)
697C: 50 48        BVC  $69C6
697E: 20 57 41     JSR  $4157
6981: 4C 44 4F     JMP  $4F44
6984: 20 45 4D     JSR  $4D45
6987: 45 52        EOR  $52
6989: 53 4F        SRE  ($4F),Y
698B: 4E FF 20     LSR  $20FF
698E: 20 22 47     JSR  $4722
6991: 52           JAM  
6992: 45 41        EOR  $41
6994: 54 4E        NOP  $4E,X
6996: 45 53        EOR  $53
6998: 53 20        SRE  ($20),Y
699A: 4C 49 45     JMP  $4549
699D: 53 20        SRE  ($20),Y
699F: 4E 4F 54     LSR  $544F
69A2: 20 49 4E     JSR  $4E49
69A5: 20 42 45     JSR  $4542
69A8: 49 4E        EOR  #$4E
69AA: 47 20        SRE  $20
69AC: 53 54        SRE  ($54),Y
69AE: 52           JAM  
69AF: 4F 4E 47     SRE  $474E
69B2: 2C B7 05     BIT  $05B7
69B5: 20 42 55     JSR  $5542
69B8: 54 20        NOP  $20,X
69BA: 49 4E        EOR  #$4E
69BC: 20 54 48     JSR  $4854
69BF: 45 20        EOR  $20
69C1: 52           JAM  
69C2: 49 47        EOR  #$47
69C4: 48           PHA  
69C5: 54 20        NOP  $20,X
69C7: 55 53        EOR  $53,X
69C9: 45 20        EOR  $20
69CB: 4F 46 20     SRE  $2046
69CE: 53 54        SRE  ($54),Y
69D0: 52           JAM  
69D1: 45 4E        EOR  $4E
69D3: 47 54        SRE  $54
69D5: 48           PHA  
69D6: 2E 22 20     ROL  $2022
69D9: 20 20 FF     JSR  $FF20
69DC: B7 12        LAX  $12,Y
69DE: 20 48 45     JSR  $4548
69E1: 4E 52 59     LSR  $5952
69E4: 20 57 41     JSR  $4157
69E7: 52           JAM  
69E8: 44 20        NOP  $20
69EA: 42           JAM  
69EB: 45 45        EOR  $45
69ED: 43 48        SRE  ($48,X)
69EF: 45 52        EOR  $52
69F1: FF 20 20     ISB  $2020,X
69F4: 22           JAM  
69F5: 54 4F        NOP  $4F,X
69F7: 20 4C 49     JSR  $494C
69FA: 56 45        LSR  $45,X
69FC: 20 57 45     JSR  $4557
69FF: 4C 4C 2C     JMP  $2C4C
6A02: 20 4D 45     JSR  $454D
6A05: 4E 20 4E     LSR  $4E20
6A08: 45 45        EOR  $45
6A0A: 44 20        NOP  $20
6A0C: 4A           LSR  A
6A0D: 4F 59 20     SRE  $2059
6A10: 41 4E        EOR  ($4E,X)
6A12: 44 20        NOP  $20
6A14: 48           PHA  
6A15: 4F 50 45     SRE  $4550
6A18: B7 05        LAX  $05,Y
6A1A: 20 43 4F     JSR  $4F43
6A1D: 4E 43 45     LSR  $4543
6A20: 52           JAM  
6A21: 4E 49 4E     LSR  $4E49
6A24: 47 20        SRE  $20
6A26: 54 48        NOP  $48,X
6A28: 45 49        EOR  $49
6A2A: 52           JAM  
6A2B: 20 44 45     JSR  $4544
6A2E: 53 54        SRE  ($54),Y
6A30: 49 4E        EOR  #$4E
6A32: 59 2C B7     EOR  $B72C,Y
6A35: 0F 20 41     SLO  $4120
6A38: 4E 44 20     LSR  $2044
6A3B: 43 4F        SRE  ($4F,X)
6A3D: 55 52        EOR  $52,X
6A3F: 41 47        EOR  ($47,X)
6A41: 45 20        EOR  $20
6A43: 49 4E        EOR  #$4E
6A45: 20 46 41     JSR  $4146
6A48: 43 49        SRE  ($49,X)
6A4A: 4E 47 20     LSR  $2047
6A4D: 49 54        EOR  #$54
6A4F: 2E 22 B7     ROL  $B722
6A52: 0B 20        ANC  #$20
6A54: FF B7 14     ISB  $14B7,X
6A57: 20 4D 49     JSR  $494D
6A5A: 4C 54 4F     JMP  $4F54
6A5D: 4E 20 53     LSR  $5320
6A60: 54 45        NOP  $45,X
6A62: 49 4E        EOR  #$4E
6A64: 42           JAM  
6A65: 45 52        EOR  $52
6A67: 47 FF        SRE  $FF
6A69: 20 20 22     JSR  $2220
6A6C: 49 54        EOR  #$54
6A6E: 20 49 53     JSR  $5349
6A71: 20 4E 4F     JSR  $4F4E
6A74: 54 20        NOP  $20,X
6A76: 54 48        NOP  $48,X
6A78: 45 20        EOR  $20
6A7A: 4C 45 41     JMP  $4145
6A7D: 50 20        BVC  $6A9F
6A7F: 41 54        EOR  ($54,X)
6A81: 20 54 48     JSR  $4854
6A84: 45 20        EOR  $20
6A86: 53 54        SRE  ($54),Y
6A88: 41 52        EOR  ($52,X)
6A8A: 54 2C        NOP  $2C,X
6A8C: B7 08        LAX  $08,Y
6A8E: 20 42 55     JSR  $5542
6A91: 54 20        NOP  $20,X
6A93: 54 48        NOP  $48,X
6A95: 45 20        EOR  $20
6A97: 53 54        SRE  ($54),Y
6A99: 45 41        EOR  $41
6A9B: 44 59        NOP  $59
6A9D: 20 47 4F     JSR  $4F47
6AA0: 49 4E        EOR  #$4E
6AA2: 47 20        SRE  $20
6AA4: 4F 4E B7     SRE  $B74E
6AA7: 11 20        ORA  ($20),Y
6AA9: 54 48        NOP  $48,X
6AAB: 41 54        EOR  ($54,X)
6AAD: 20 47 45     JSR  $4547
6AB0: 54 53        NOP  $53,X
6AB2: 20 54 48     JSR  $4854
6AB5: 45 52        EOR  $52
6AB7: 45 2E        EOR  $2E
6AB9: 22           JAM  
6ABA: B7 14        LAX  $14,Y
6ABC: 20 FF B7     JSR  $B7FF
6ABF: 16 20        ASL  $20,X
6AC1: 4A           LSR  A
6AC2: 4F 48 4E     SRE  $4E48
6AC5: 20 57 41     JSR  $4157
6AC8: 4E 41 4D     LSR  $4D41
6ACB: 41 4B        EOR  ($4B,X)
6ACD: 45 52        EOR  $52
6ACF: FF 20 20     ISB  $2020,X
6AD2: 22           JAM  
6AD3: 57 48        SRE  $48,X
6AD5: 41 54        EOR  ($54,X)
6AD7: 45 56        EOR  $56
6AD9: 45 52        EOR  $52
6ADB: 20 59 4F     JSR  $4F59
6ADE: 55 20        EOR  $20,X
6AE0: 43 41        SRE  ($41,X)
6AE2: 4E 20 44     LSR  $4420
6AE5: 4F 2C B7     SRE  $B72C
6AE8: 14 20        NOP  $20,X
6AEA: 4F 52 20     SRE  $2052
6AED: 44 52        NOP  $52
6AEF: 45 41        EOR  $41
6AF1: 4D 20 59     EOR  $5920
6AF4: 4F 55 20     SRE  $2055
6AF7: 43 41        SRE  ($41,X)
6AF9: 4E 2C 20     LSR  $202C
6AFC: 42           JAM  
6AFD: 45 47        EOR  $47
6AFF: 49 4E        EOR  #$4E
6B01: 20 49 54     JSR  $5449
6B04: 2E B7 0D     ROL  $0DB7
6B07: 20 42 4F     JSR  $4F42
6B0A: 4C 44 4E     JMP  $4E44
6B0D: 45 53        EOR  $53
6B0F: 53 20        SRE  ($20),Y
6B11: 48           PHA  
6B12: 41 53        EOR  ($53,X)
6B14: 20 47 45     JSR  $4547
6B17: 4E 49 55     LSR  $5549
6B1A: 53 2C        SRE  ($2C),Y
6B1C: 20 50 4F     JSR  $4F50
6B1F: 57 45        SRE  $45,X
6B21: 52           JAM  
6B22: 2C B7 0D     BIT  $0DB7
6B25: 20 41 4E     JSR  $4E41
6B28: 44 20        NOP  $20
6B2A: 4D 41 47     EOR  $4741
6B2D: 49 43        EOR  #$43
6B2F: 20 49 4E     JSR  $4E49
6B32: 20 49 54     JSR  $5449
6B35: 2E 22 B7     ROL  $B722
6B38: 14 20        NOP  $20,X
6B3A: FF B7 1E     ISB  $1EB7,X
6B3D: 20 47 4F     JSR  $4F47
6B40: 45 54        EOR  $54
6B42: 48           PHA  
6B43: 45 FF        EOR  $FF
6B45: 20 20 22     JSR  $2220
6B48: 4C 49 46     JMP  $4649
6B4B: 45 20        EOR  $20
6B4D: 49 53        EOR  #$53
6B4F: 20 45 49     JSR  $4945
6B52: 54 48        NOP  $48,X
6B54: 45 52        EOR  $52
6B56: 20 41 20     JSR  $2041
6B59: 44 41        NOP  $41
6B5B: 52           JAM  
6B5C: 49 4E        EOR  #$4E
6B5E: 47 20        SRE  $20
6B60: 41 44        EOR  ($44,X)
6B62: 56 45        LSR  $45,X
6B64: 4E 54 55     LSR  $5554
6B67: 52           JAM  
6B68: 45 B7        EOR  $B7
6B6A: 07 20        SLO  $20
6B6C: 4F 52 20     SRE  $2052
6B6F: 4E 4F 54     LSR  $544F
6B72: 48           PHA  
6B73: 49 4E        EOR  #$4E
6B75: 47 2E        SRE  $2E
6B77: 22           JAM  
6B78: B7 19        LAX  $19,Y
6B7A: 20 FF B7     JSR  $B7FF
6B7D: 18           CLC  
6B7E: 20 48 45     JSR  $4548
6B81: 4C 45 4E     JMP  $4E45
6B84: 20 4B 45     JSR  $454B
6B87: 4C 4C 45     JMP  $454C
6B8A: 52           JAM  
6B8B: FF 20 20     ISB  $2020,X
6B8E: 22           JAM  
6B8F: 4E 4F 20     LSR  $204F
6B92: 4E 4F 42     LSR  $424F
6B95: 4C 45 20     JMP  $2045
6B98: 54 48        NOP  $48,X
6B9A: 49 4E        EOR  #$4E
6B9C: 47 20        SRE  $20
6B9E: 43 41        SRE  ($41,X)
6BA0: 4E 20 42     LSR  $4220
6BA3: 45 20        EOR  $20
6BA5: 44 4F        NOP  $4F
6BA7: 4E 45 B7     LSR  $B745
6BAA: 0E 20 57     ASL  $5720
6BAD: 49 54        EOR  #$54
6BAF: 48           PHA  
6BB0: 4F 55 54     SRE  $5455
6BB3: 20 52 49     JSR  $4952
6BB6: 53 4B        SRE  ($4B),Y
6BB8: 53 2E        SRE  ($2E),Y
6BBA: 22           JAM  
6BBB: B7 16        LAX  $16,Y
6BBD: 20 FF B7     JSR  $B7FF
6BC0: 1B 20 4D     SLO  $4D20,Y
6BC3: 4F 4E 54     SRE  $544E
6BC6: 41 49        EOR  ($49,X)
6BC8: 47 4E        SRE  $4E
6BCA: 45 FF        EOR  $FF
6BCC: 20 20 22     JSR  $2220
6BCF: 4C 45 54     JMP  $5445
6BD2: 20 4D 45     JSR  $454D
6BD5: 20 54 45     JSR  $4554
6BD8: 4C 4C 20     JMP  $204C
6BDB: 59 4F 55     EOR  $554F,Y
6BDE: 20 54 48     JSR  $4854
6BE1: 45 20        EOR  $20
6BE3: 53 45        SRE  ($45),Y
6BE5: 43 52        SRE  ($52,X)
6BE7: 45 54        EOR  $54
6BE9: 20 54 48     JSR  $4854
6BEC: 41 54        EOR  ($54,X)
6BEE: 20 48 41     JSR  $4148
6BF1: 53 B7        SRE  ($B7),Y
6BF3: 05 20        ORA  $20
6BF5: 4C 45 44     JMP  $4445
6BF8: 20 4D 45     JSR  $454D
6BFB: 20 54 4F     JSR  $4F54
6BFE: 20 4D 59     JSR  $594D
6C01: 20 47 4F     JSR  $4F47
6C04: 41 4C        EOR  ($4C,X)
6C06: 2E 20 4D     ROL  $4D20
6C09: 59 20 53     EOR  $5320,Y
6C0C: 54 52        NOP  $52,X
6C0E: 45 4E        EOR  $4E
6C10: 47 54        SRE  $54
6C12: 48           PHA  
6C13: 20 4C 49     JSR  $494C
6C16: 45 53        EOR  $53
6C18: B7 05        LAX  $05,Y
6C1A: 20 53 4F     JSR  $4F53
6C1D: 4C 45 4C     JMP  $4C45
6C20: 59 20 49     EOR  $4920,Y
6C23: 4E 20 4D     LSR  $4D20
6C26: 59 20 54     EOR  $5420,Y
6C29: 45 4E        EOR  $4E
6C2B: 41 43        EOR  ($43,X)
6C2D: 49 54        EOR  #$54
6C2F: 59 2E 22     EOR  $222E,Y
6C32: B7 0E        LAX  $0E,Y
6C34: 20 FF B7     JSR  $B7FF
6C37: 17 20        SLO  $20,X
6C39: 4C 4F 55     JMP  $554F
6C3C: 49 53        EOR  #$53
6C3E: 20 50 41     JSR  $4150
6C41: 53 54        SRE  ($54),Y
6C43: 45 55        EOR  $55
6C45: 52           JAM  
6C46: FF 20 20     ISB  $2020,X
6C49: 22           JAM  
6C4A: 47 4F        SRE  $4F
6C4C: 20 43 4F     JSR  $4F43
6C4F: 4E 46 49     LSR  $4946
6C52: 44 45        NOP  $45
6C54: 4E 54 4C     LSR  $4C54
6C57: 59 20 49     EOR  $4920,Y
6C5A: 4E 20 54     LSR  $5420
6C5D: 48           PHA  
6C5E: 45 20        EOR  $20
6C60: 44 49        NOP  $49
6C62: 52           JAM  
6C63: 45 43        EOR  $43
6C65: 54 49        NOP  $49,X
6C67: 4F 4E B7     SRE  $B74E
6C6A: 09 20        ORA  #$20
6C6C: 4F 46 20     SRE  $2046
6C6F: 59 4F 55     EOR  $554F,Y
6C72: 52           JAM  
6C73: 20 44 52     JSR  $5244
6C76: 45 41        EOR  $41
6C78: 4D 53 2E     EOR  $2E53
6C7B: 20 4C 49     JSR  $494C
6C7E: 56 45        LSR  $45,X
6C80: 20 54 48     JSR  $4854
6C83: 45 20        EOR  $20
6C85: 4C 49 46     JMP  $4649
6C88: 45 B7        EOR  $B7
6C8A: 0B 20        ANC  #$20
6C8C: 59 4F 55     EOR  $554F,Y
6C8F: 20 48 41     JSR  $4148
6C92: 56 45        LSR  $45,X
6C94: 20 49 4D     JSR  $4D49
6C97: 41 47        EOR  ($47,X)
6C99: 49 4E        EOR  #$4E
6C9B: 45 44        EOR  $44
6C9D: 2E 22 B7     ROL  $B722
6CA0: 12           JAM  
6CA1: 20 FF B7     JSR  $B7FF
6CA4: 11 20        ORA  ($20),Y
6CA6: 48           PHA  
6CA7: 45 4E        EOR  $4E
6CA9: 52           JAM  
6CAA: 59 20 44     EOR  $4420,Y
6CAD: 41 56        EOR  ($56,X)
6CAF: 49 44        EOR  #$44
6CB1: 20 54 48     JSR  $4854
6CB4: 4F 52 45     SRE  $4552
6CB7: 41 55        EOR  ($55,X)
6CB9: FF 20 20     ISB  $2020,X
6CBC: 22           JAM  
6CBD: 49 54        EOR  #$54
6CBF: 20 54 41     JSR  $4154
6CC2: 4B 45        ALR  #$45
6CC4: 53 20        SRE  ($20),Y
6CC6: 41 20        EOR  ($20,X)
6CC8: 50 45        BVC  $6D0F
6CCA: 52           JAM  
6CCB: 53 4F        SRE  ($4F),Y
6CCD: 4E 20 57     LSR  $5720
6CD0: 48           PHA  
6CD1: 4F 20 49     SRE  $4920
6CD4: 53 20        SRE  ($20),Y
6CD6: 57 49        SRE  $49,X
6CD8: 44 45        NOP  $45
6CDA: 20 41 57     JSR  $5741
6CDD: 41 4B        EOR  ($4B,X)
6CDF: 45 B7        EOR  $B7
6CE1: 05 20        ORA  $20
6CE3: 54 4F        NOP  $4F,X
6CE5: 20 4D 41     JSR  $414D
6CE8: 4B 45        ALR  #$45
6CEA: 20 48 49     JSR  $4948
6CED: 53 20        SRE  ($20),Y
6CEF: 44 52        NOP  $52
6CF1: 45 41        EOR  $41
6CF3: 4D 53 20     EOR  $2053
6CF6: 43 4F        SRE  ($4F,X)
6CF8: 4D 45 20     EOR  $2045
6CFB: 54 52        NOP  $52,X
6CFD: 55 45        EOR  $45,X
6CFF: 2E 22 B7     ROL  $B722
6D02: 07 20        SLO  $20
6D04: FF B7 18     ISB  $18B7,X
6D07: 20 52 4F     JSR  $4F52
6D0A: 47 45        SRE  $45
6D0C: 52           JAM  
6D0D: 20 42 41     JSR  $4142
6D10: 42           JAM  
6D11: 53 4F        SRE  ($4F),Y
6D13: 4E FF 20     LSR  $20FF
6D16: 20 22 43     JSR  $4322
6D19: 48           PHA  
6D1A: 41 4E        EOR  ($4E,X)
6D1C: 43 45        SRE  ($45,X)
6D1E: 20 46 41     JSR  $4146
6D21: 56 4F        LSR  $4F,X
6D23: 52           JAM  
6D24: 53 20        SRE  ($20),Y
6D26: 54 48        NOP  $48,X
6D28: 45 20        EOR  $20
6D2A: 50 52        BVC  $6D7E
6D2C: 45 50        EOR  $50
6D2E: 41 52        EOR  ($52,X)
6D30: 45 44        EOR  $44
6D32: 20 4D 49     JSR  $494D
6D35: 4E 44 2E     LSR  $2E44
6D38: 22           JAM  
6D39: B7 04        LAX  $04,Y
6D3B: 20 FF B7     JSR  $B7FF
6D3E: 17 20        SLO  $20,X
6D40: 4C 4F 55     JMP  $554F
6D43: 49 53        EOR  #$53
6D45: 20 50 41     JSR  $4150
6D48: 53 54        SRE  ($54),Y
6D4A: 45 55        EOR  $55
6D4C: 52           JAM  
6D4D: FF 20 20     ISB  $2020,X
6D50: 22           JAM  
6D51: 44 4F        NOP  $4F
6D53: 44 47        NOP  $47
6D55: 45 20        EOR  $20
6D57: 41 4E        EOR  ($4E,X)
6D59: 44 20        NOP  $20
6D5B: 57 45        SRE  $45,X
6D5D: 41 56        EOR  ($56,X)
6D5F: 45 2C        EOR  $2C
6D61: B7 18        LAX  $18,Y
6D63: 20 47 52     JSR  $5247
6D66: 49 50        EOR  #$50
6D68: 20 54 48     JSR  $4854
6D6B: 45 20        EOR  $20
6D6D: 54 48        NOP  $48,X
6D6F: 52           JAM  
6D70: 4F 54 54     SRE  $5454
6D73: 4C 45 2C     JMP  $2C45
6D76: B7 16        LAX  $16,Y
6D78: 20 4E 4F     JSR  $4F4E
6D7B: 20 4D 49     JSR  $494D
6D7E: 53 53        SRE  ($53),Y
6D80: 49 4C        EOR  #$4C
6D82: 45 53        EOR  $53
6D84: 20 57 49     JSR  $4957
6D87: 4C 4C 20     JMP  $204C
6D8A: 43 4F        SRE  ($4F,X)
6D8C: 4D 45 2C     EOR  $2C45
6D8F: B7 12        LAX  $12,Y
6D91: 20 54 48     JSR  $4854
6D94: 45 4E        EOR  $4E
6D96: 20 41 20     JSR  $2041
6D99: 4C 4F 54     JMP  $544F
6D9C: 27 4C        RLA  $4C
6D9E: 4C 2E 22     JMP  $222E
6DA1: B7 16        LAX  $16,Y
6DA3: 20 FF B7     JSR  $B7FF
6DA6: 17 20        SLO  $20,X
6DA8: 54 52        NOP  $52,X
6DAA: 41 43        EOR  ($43,X)
6DAC: 59 20 4C     EOR  $4C20,Y
6DAF: 41 47        EOR  ($47,X)
6DB1: 52           JAM  
6DB2: 4F 4E 45     SRE  $454E
6DB5: FF AD 19     ISB  $19AD,X
6DB8: D0 8D        BNE  $6D47
6DBA: 19 D0 29     ORA  $29D0,Y
6DBD: 01 D0        ORA  ($D0,X)
6DBF: 03 4C        SLO  ($4C,X)
6DC1: 6E 8F E6     ROR  $E68F
6DC4: 1A           NOP  
6DC5: D0 02        BNE  $6DC9
6DC7: E6 19        INC  $19
6DC9: AD FA 10     LDA  $10FA
6DCC: 8D 20 D0     STA  $D020
6DCF: AD FB 10     LDA  $10FB
6DD2: 8D 21 D0     STA  $D021
6DD5: AD FC 10     LDA  $10FC
6DD8: 8D 22 D0     STA  $D022
6DDB: AD FD 10     LDA  $10FD
6DDE: 8D 23 D0     STA  $D023
6DE1: AD FE 10     LDA  $10FE
6DE4: 8D 24 D0     STA  $D024
6DE7: E6 12        INC  $12
6DE9: A9 00        LDA  #$00
6DEB: 8D 02 DC     STA  $DC02
6DEE: A9 FF        LDA  #$FF
6DF0: 8D 03 DC     STA  $DC03
6DF3: AC 00 DC     LDY  $DC00
6DF6: 98           TYA  
6DF7: 29 0F        AND  #$0F
6DF9: 49 0F        EOR  #$0F
6DFB: 85 1B        STA  $1B
6DFD: 98           TYA  
6DFE: 29 10        AND  #$10
6E00: 8D 74 11     STA  $1174
6E03: A9 00        LDA  #$00
6E05: 85 13        STA  $13
6E07: 85 1E        STA  $1E
6E09: 85 1F        STA  $1F
6E0B: 8D 76 11     STA  $1176
6E0E: 8D 1B D0     STA  $D01B
6E11: AD 78 11     LDA  $1178
6E14: D0 5B        BNE  $6E71
6E16: A9 FF        LDA  #$FF
6E18: 8D 02 DC     STA  $DC02
6E1B: A9 00        LDA  #$00
6E1D: 8D 03 DC     STA  $DC03
6E20: A9 FE        LDA  #$FE
6E22: 8D 00 DC     STA  $DC00
6E25: AD 01 DC     LDA  $DC01
6E28: 49 FF        EOR  #$FF
6E2A: F0 0D        BEQ  $6E39
6E2C: B7 04        LAX  $04,Y
6E2E: 4A           LSR  A
6E2F: 29 07        AND  #$07
6E31: A8           TAY  
6E32: B9 47 8F     LDA  $8F47,Y
6E35: 4C 0C 8F     JMP  $8F0C
6E38: A9 FD        LDA  #$FD
6E3A: 8D 00 DC     STA  $DC00
6E3D: AD 01 DC     LDA  $DC01
6E40: 49 FF        EOR  #$FF
6E42: F0 04        BEQ  $6E48
6E44: 30 2D        BMI  $6E73
6E46: 10 1E        BPL  $6E66
6E48: A9 BF        LDA  #$BF
6E4A: 8D 00 DC     STA  $DC00
6E4D: AD 01 DC     LDA  $DC01
6E50: 49 FF        EOR  #$FF
6E52: F0 06        BEQ  $6E5A
6E54: C9 10        CMP  #$10
6E56: F0 1B        BEQ  $6E73
6E58: D0 0C        BNE  $6E66
6E5A: A9 43        LDA  #$43
6E5C: 8D 00 DC     STA  $DC00
6E5F: AD 01 DC     LDA  $DC01
6E62: 49 FF        EOR  #$FF
6E64: F0 0D        BEQ  $6E73
6E66: A9 01        LDA  #$01
6E68: 8D 76 11     STA  $1176
6E6B: A9 10        LDA  #$10
6E6D: 8D 78 11     STA  $1178
6E70: CE 78 11     DEC  $1178
6E73: AE 72 11     LDX  $1172
6E76: BD 41 11     LDA  $1141,X
6E79: 8D 16 D0     STA  $D016
6E7C: A9 60        LDA  #$60
6E7E: 8D 18 D0     STA  $D018
6E81: BD 4F 11     LDA  $114F,X
6E84: 8D 12 D0     STA  $D012
6E87: 8A           TXA  
6E88: 0A           ASL  A
6E89: AA           TAX  
6E8A: BD 56 11     LDA  $1156,X
6E8D: 8D 14 03     STA  $0314
6E90: BD 57 11     LDA  $1157,X
6E93: 8D 15 03     STA  $0315
6E96: BD 64 11     LDA  $1164,X
6E99: 85 10        STA  $10
6E9B: BD 65 11     LDA  $1165,X
6E9E: 85 11        STA  $11
6EA0: 6C 10 00     JMP  ($0010)
6EA3: 85 85        STA  $85
6EA5: 86 85        STX  $85
6EA7: 87 85        SAX  $85
6EA9: 86 85        STX  $85
6EAB: 01 85        ORA  ($85,X)
6EAD: 86 85        STX  $85
6EAF: 87 85        SAX  $85
6EB1: 86 85        STX  $85
6EB3: A9 00        LDA  #$00
6EB5: 85 1B        STA  $1B
6EB7: A9 01        LDA  #$01
6EB9: 85 1E        STA  $1E
6EBB: 20 54 6E     JSR  $6E54
6EBE: 20 03 94     JSR  $9403
6EC1: 20 76 94     JSR  $9476
6EC4: 20 21 92     JSR  $9221
6EC7: 20 45 67     JSR  $6745
6ECA: 68           PLA  
6ECB: A8           TAY  
6ECC: 68           PLA  
6ECD: AA           TAX  
6ECE: 68           PLA  
6ECF: 40           RTI  
6ED0: A2 07        LDX  #$07
6ED2: 8A           TXA  
6ED3: 0A           ASL  A
6ED4: A8           TAY  
6ED5: BD 97 8F     LDA  $8F97,X
6ED8: 99 00 D0     STA  $D000,Y
6EDB: BD 9F 8F     LDA  $8F9F,X
6EDE: 99 01 D0     STA  $D001,Y
6EE1: BD A7 8F     LDA  $8FA7,X
6EE4: 9D 27 D0     STA  $D027,X
6EE7: BD AF 8F     LDA  $8FAF,X
6EEA: 9D F8 5B     STA  $5BF8,X
6EED: CA           DEX  
6EEE: 10 E2        BPL  $6ED2
6EF0: 4C 6E 8F     JMP  $8F6E
6EF3: 97 BF        SAX  $BF,Y
6EF5: 97 BF        SAX  $BF,Y
6EF7: 97 BF        SAX  $BF,Y
6EF9: 97 BF        SAX  $BF,Y
6EFB: 64 64        NOP  $64
6EFD: 74 74        NOP  $74,X
6EFF: 84 84        STY  $84
6F01: A4 A4        LDY  $A4
6F03: 0E 0B 01     ASL  $010B
6F06: 0D 08 02     ORA  $0208
6F09: 07 02        SLO  $02
6F0B: 70 71        BVS  $6F7E
6F0D: 72           JAM  
6F0E: 73 74        RRA  ($74),Y
6F10: 75 76        ADC  $76,X
6F12: 76 20        ROR  $20,X
6F14: 54 6E        NOP  $6E,X
6F16: 20 D6 6B     JSR  $6BD6
6F19: 20 E8 93     JSR  $93E8
6F1C: 20 76 94     JSR  $9476
6F1F: 20 21 92     JSR  $9221
6F22: 20 45 67     JSR  $6745
6F25: 4C 6E 8F     JMP  $8F6E
6F28: AD 76 11     LDA  $1176
6F2B: F0 08        BEQ  $6F35
6F2D: AD 9B 76     LDA  $769B
6F30: 49 01        EOR  #$01
6F32: 8D 9B 76     STA  $769B
6F35: AD 82 11     LDA  $1182
6F38: D0 05        BNE  $6F3F
6F3A: AD 9B 76     LDA  $769B
6F3D: D0 1D        BNE  $6F5C
6F3F: 20 54 6E     JSR  $6E54
6F42: 20 E8 93     JSR  $93E8
6F45: 20 76 94     JSR  $9476
6F48: 20 21 92     JSR  $9221
6F4B: 20 45 67     JSR  $6745
6F4E: 20 A7 76     JSR  $76A7
6F51: AD A7 6D     LDA  $6DA7
6F54: 8D 25 D0     STA  $D025
6F57: A9 00        LDA  #$00
6F59: 8D A7 6D     STA  $6DA7
6F5C: 4C 6E 8F     JMP  $8F6E
6F5F: AD 19 D0     LDA  $D019
6F62: 8D 19 D0     STA  $D019
6F65: 29 01        AND  #$01
6F67: F0 14        BEQ  $6F7D
6F69: A9 0E        LDA  #$0E
6F6B: 8D 21 D0     STA  $D021
6F6E: A9 67        LDA  #$67
6F70: 8D 12 D0     STA  $D012
6F73: A9 24        LDA  #$24
6F75: 8D 14 03     STA  $0314
6F78: A9 90        LDA  #$90
6F7A: 8D 15 03     STA  $0315
6F7D: 4C 6E 8F     JMP  $8F6E
6F80: AD 19 D0     LDA  $D019
6F83: 8D 19 D0     STA  $D019
6F86: 29 01        AND  #$01
6F88: F0 14        BEQ  $6F9E
6F8A: A9 03        LDA  #$03
6F8C: 8D 21 D0     STA  $D021
6F8F: A9 6C        LDA  #$6C
6F91: 8D 12 D0     STA  $D012
6F94: A9 45        LDA  #$45
6F96: 8D 14 03     STA  $0314
6F99: A9 90        LDA  #$90
6F9B: 8D 15 03     STA  $0315
6F9E: 4C 6E 8F     JMP  $8F6E
6FA1: AD 19 D0     LDA  $D019
6FA4: 8D 19 D0     STA  $D019
6FA7: 29 01        AND  #$01
6FA9: F0 14        BEQ  $6FBF
6FAB: A9 04        LDA  #$04
6FAD: 8D 21 D0     STA  $D021
6FB0: A9 6F        LDA  #$6F
6FB2: 8D 12 D0     STA  $D012
6FB5: A9 66        LDA  #$66
6FB7: 8D 14 03     STA  $0314
6FBA: A9 90        LDA  #$90
6FBC: 8D 15 03     STA  $0315
6FBF: 4C 6E 8F     JMP  $8F6E
6FC2: AD 19 D0     LDA  $D019
6FC5: 8D 19 D0     STA  $D019
6FC8: 29 01        AND  #$01
6FCA: F0 14        BEQ  $6FE0
6FCC: A9 02        LDA  #$02
6FCE: 8D 21 D0     STA  $D021
6FD1: A9 72        LDA  #$72
6FD3: 8D 12 D0     STA  $D012
6FD6: A9 87        LDA  #$87
6FD8: 8D 14 03     STA  $0314
6FDB: A9 90        LDA  #$90
6FDD: 8D 15 03     STA  $0315
6FE0: 4C 6E 8F     JMP  $8F6E
6FE3: AD 19 D0     LDA  $D019
6FE6: 8D 19 D0     STA  $D019
6FE9: 29 01        AND  #$01
6FEB: F0 14        BEQ  $7001
6FED: A9 0A        LDA  #$0A
6FEF: 8D 21 D0     STA  $D021
6FF2: A9 75        LDA  #$75
6FF4: 8D 12 D0     STA  $D012
6FF7: A9 A8        LDA  #$A8
6FF9: 8D 14 03     STA  $0314
6FFC: A9 90        LDA  #$90
6FFE: 8D 15 03     STA  $0315
7001: 4C 6E 8F     JMP  $8F6E
7004: AD 19 D0     LDA  $D019
7007: 8D 19 D0     STA  $D019
700A: 29 01        AND  #$01
700C: F0 24        BEQ  $7032
700E: A9 07        LDA  #$07
7010: 8D 21 D0     STA  $D021
7013: A9 64        LDA  #$64
7015: 8D 18 D0     STA  $D018
7018: AD 16 D0     LDA  $D016
701B: 29 F8        AND  #$F8
701D: 0D 1F 95     ORA  $951F
7020: 8D 16 D0     STA  $D016
7023: A9 7E        LDA  #$7E
7025: 8D 12 D0     STA  $D012
7028: A9 D9        LDA  #$D9
702A: 8D 14 03     STA  $0314
702D: A9 90        LDA  #$90
702F: 8D 15 03     STA  $0315
7032: 4C 6E 8F     JMP  $8F6E
7035: AD 19 D0     LDA  $D019
7038: 8D 19 D0     STA  $D019
703B: 29 01        AND  #$01
703D: F0 3C        BEQ  $707B
703F: A9 8F        LDA  #$8F
7041: 8D 12 D0     STA  $D012
7044: A9 22        LDA  #$22
7046: 8D 14 03     STA  $0314
7049: A9 91        LDA  #$91
704B: 8D 15 03     STA  $0315
704E: AD 16 D0     LDA  $D016
7051: 29 F8        AND  #$F8
7053: 8D 16 D0     STA  $D016
7056: A9 05        LDA  #$05
7058: 8D 21 D0     STA  $D021
705B: 8D 21 D0     STA  $D021
705E: 8D 21 D0     STA  $D021
7061: 8D 21 D0     STA  $D021
7064: 8D 21 D0     STA  $D021
7067: AD 1E D0     LDA  $D01E
706A: AD 01 11     LDA  $1101
706D: 8D 23 D0     STA  $D023
7070: A9 60        LDA  #$60
7072: 8D 18 D0     STA  $D018
7075: AD 00 11     LDA  $1100
7078: 8D 22 D0     STA  $D022
707B: 4C 6E 8F     JMP  $8F6E
707E: AD 19 D0     LDA  $D019
7081: 8D 19 D0     STA  $D019
7084: 29 01        AND  #$01
7086: F0 32        BEQ  $70BA
7088: A9 62        LDA  #$62
708A: 8D 18 D0     STA  $D018
708D: AD 39 11     LDA  $1139
7090: 8D 22 D0     STA  $D022
7093: A9 00        LDA  #$00
7095: 8D 23 D0     STA  $D023
7098: AD 1F D0     LDA  $D01F
709B: AD 16 D0     LDA  $D016
709E: 29 F8        AND  #$F8
70A0: 0D 7C 11     ORA  $117C
70A3: 8D 16 D0     STA  $D016
70A6: A9 FF        LDA  #$FF
70A8: 8D 1B D0     STA  $D01B
70AB: A9 61        LDA  #$61
70AD: 8D 14 03     STA  $0314
70B0: A9 91        LDA  #$91
70B2: 8D 15 03     STA  $0315
70B5: A9 D0        LDA  #$D0
70B7: 8D 12 D0     STA  $D012
70BA: 4C 6E 8F     JMP  $8F6E
70BD: AD 19 D0     LDA  $D019
70C0: 8D 19 D0     STA  $D019
70C3: 29 01        AND  #$01
70C5: F0 21        BEQ  $70E8
70C7: A9 60        LDA  #$60
70C9: 8D 18 D0     STA  $D018
70CC: A9 00        LDA  #$00
70CE: 8D 16 D0     STA  $D016
70D1: AD 11 D0     LDA  $D011
70D4: 29 F8        AND  #$F8
70D6: 8D 11 D0     STA  $D011
70D9: A9 F6        LDA  #$F6
70DB: 8D 12 D0     STA  $D012
70DE: A9 59        LDA  #$59
70E0: 8D 14 03     STA  $0314
70E3: A9 8E        LDA  #$8E
70E5: 8D 15 03     STA  $0315
70E8: 4C 6E 8F     JMP  $8F6E
70EB: AD 19 D0     LDA  $D019
70EE: 8D 19 D0     STA  $D019
70F1: 29 01        AND  #$01
70F3: F0 2B        BEQ  $7120
70F5: A9 77        LDA  #$77
70F7: 8D F8 5B     STA  $5BF8
70FA: A9 C4        LDA  #$C4
70FC: 8D 01 D0     STA  $D001
70FF: 8D 03 D0     STA  $D003
7102: A9 78        LDA  #$78
7104: 8D F9 5B     STA  $5BF9
7107: A9 0B        LDA  #$0B
7109: 8D 27 D0     STA  $D027
710C: A9 08        LDA  #$08
710E: 8D 28 D0     STA  $D028
7111: A9 F6        LDA  #$F6
7113: 8D 12 D0     STA  $D012
7116: A9 59        LDA  #$59
7118: 8D 14 03     STA  $0314
711B: A9 8E        LDA  #$8E
711D: 8D 15 03     STA  $0315
7120: 4C 6E 8F     JMP  $8F6E
7123: AC 84 11     LDY  $1184
7126: B9 FB 91     LDA  $91FB,Y
7129: 85 83        STA  $83
712B: B9 CF 2F     LDA  $2FCF,Y
712E: 8D D4 2F     STA  $2FD4
7131: B9 00 92     LDA  $9200,Y
7134: 8D 05 92     STA  $9205
7137: B9 07 92     LDA  $9207,Y
713A: 8D FD 10     STA  $10FD
713D: B9 0C 92     LDA  $920C,Y
7140: 8D FC 10     STA  $10FC
7143: B9 13 92     LDA  $9213,Y
7146: 8D 18 92     STA  $9218
7149: 98           TYA  
714A: 0A           ASL  A
714B: A8           TAY  
714C: B9 D6 2F     LDA  $2FD6,Y
714F: 85 26        STA  $26
7151: B9 D7 2F     LDA  $2FD7,Y
7154: 85 27        STA  $27
7156: 60           RTS  
7157: 00           BRK  
7158: 00           BRK  
7159: 01 01        ORA  ($01,X)
715B: 01 00        ORA  ($00,X)
715D: 40           RTI  
715E: 80 00        NOP  #$00
7160: C0 00        CPY  #$00
7162: 00           BRK  
7163: 05 0D        ORA  $0D
7165: 09 0B        ORA  #$0B
7167: 0A           ASL  A
7168: 0D 01 08     ORA  $0801
716B: 0C 08 00     NOP  $0008
716E: 00           BRK  
716F: 01 02        ORA  ($02,X)
7171: 03 04        SLO  ($04,X)
7173: 05 00        ORA  $00
7175: 00           BRK  
7176: A5 1A        LDA  $1A
7178: C5 1A        CMP  $1A
717A: F0 FC        BEQ  $7178
717C: 60           RTS  
717D: A5 1C        LDA  $1C
717F: 0A           ASL  A
7180: 85 17        STA  $17
7182: AA           TAX  
7183: BD 15 0C     LDA  $0C15,X
7186: 8D 3C 92     STA  $923C
7189: BD 16 0C     LDA  $0C16,X
718C: 8D 3D 92     STA  $923D
718F: A0 4F        LDY  #$4F
7191: AD FF 10     LDA  $10FF
7194: 09 08        ORA  #$08
7196: AA           TAX  
7197: B9 00 10     LDA  $1000,Y
719A: 99 90 59     STA  $5990,Y
719D: 8A           TXA  
719E: 99 90 D9     STA  $D990,Y
71A1: 88           DEY  
71A2: 10 F3        BPL  $7197
71A4: A2 03        LDX  #$03
71A6: 86 14        STX  $14
71A8: 8A           TXA  
71A9: 0A           ASL  A
71AA: A8           TAY  
71AB: B9 B8 11     LDA  $11B8,Y
71AE: 8D D3 92     STA  $92D3
71B1: B9 B9 11     LDA  $11B9,Y
71B4: 8D D4 92     STA  $92D4
71B7: B9 C0 11     LDA  $11C0,Y
71BA: 8D D9 92     STA  $92D9
71BD: B9 C1 11     LDA  $11C1,Y
71C0: 8D DA 92     STA  $92DA
71C3: AD A6 11     LDA  $11A6
71C6: 05 20        ORA  $20
71C8: F0 0C        BEQ  $71D6
71CA: A9 2A        LDA  #$2A
71CC: 8D D0 92     STA  $92D0
71CF: A9 12        LDA  #$12
71D1: 8D D1 92     STA  $92D1
71D4: D0 53        BNE  $7229
71D6: AE FC 92     LDX  $92FC
71D9: BD E8 92     LDA  $92E8,X
71DC: 8D E6 92     STA  $92E6
71DF: E0 00        CPX  #$00
71E1: F0 03        BEQ  $71E6
71E3: CE FC 92     DEC  $92FC
71E6: AD 80 11     LDA  $1180
71E9: F0 27        BEQ  $7212
71EB: CE FA 92     DEC  $92FA
71EE: 10 10        BPL  $7200
71F0: A9 14        LDA  #$14
71F2: 8D FA 92     STA  $92FA
71F5: CE F8 92     DEC  $92F8
71F8: 10 06        BPL  $7200
71FA: CE 80 11     DEC  $1180
71FD: E6 20        INC  $20
71FF: 60           RTS  
7200: B9 B0 11     LDA  $11B0,Y
7203: 85 0C        STA  $0C
7205: B9 B1 11     LDA  $11B1,Y
7208: 85 0D        STA  $0D
720A: AD F8 92     LDA  $92F8
720D: 0A           ASL  A
720E: A8           TAY  
720F: 4C C2 92     JMP  $92C2
7212: B9 A8 11     LDA  $11A8,Y
7215: 85 0C        STA  $0C
7217: B9 A9 11     LDA  $11A9,Y
721A: 85 0D        STA  $0D
721C: A4 17        LDY  $17
721E: B1 0C        LDA  ($0C),Y
7220: 8D D0 92     STA  $92D0
7223: C8           INY  
7224: B1 0C        LDA  ($0C),Y
7226: 8D D1 92     STA  $92D1
7229: A0 09        LDY  #$09
722B: B9 00 10     LDA  $1000,Y
722E: 99 00 10     STA  $1000,Y
7231: AD E6 92     LDA  $92E6
7234: 99 00 10     STA  $1000,Y
7237: 88           DEY  
7238: 10 F1        BPL  $722B
723A: A6 14        LDX  $14
723C: CA           DEX  
723D: 30 C0        BMI  $71FF
723F: 4C 4A 92     JMP  $924A
7242: 0B 00        ANC  #$00
7244: 0B B7        ANC  #$B7
7246: 06 0A        ASL  $0A
7248: B7 05        LAX  $05,Y
724A: 0F B7 04     SLO  $04B7
724D: 09 B7        ORA  #$B7
724F: 06 00        ASL  $00
7251: A2 18        LDX  #$18
7253: A9 00        LDA  #$00
7255: 9D 00 D4     STA  $D400,X
7258: CA           DEX  
7259: 10 FA        BPL  $7255
725B: 8D 05 D4     STA  $D405
725E: 8D 0C D4     STA  $D40C
7261: 8D 13 D4     STA  $D413
7264: A2 0B        LDX  #$0B
7266: 9D B9 38     STA  $38B9,X
7269: CA           DEX  
726A: 10 FA        BPL  $7266
726C: A2 02        LDX  #$02
726E: A9 00        LDA  #$00
7270: 9D 01 09     STA  $0901,X
7273: A9 01        LDA  #$01
7275: 9D 04 09     STA  $0904,X
7278: CA           DEX  
7279: 10 F3        BPL  $726E
727B: 8D 4A 93     STA  $934A
727E: A9 0F        LDA  #$0F
7280: 8D 18 D4     STA  $D418
7283: 60           RTS  
7284: B9 F5 38     LDA  $38F5,Y
7287: 99 C5 38     STA  $38C5,Y
728A: A9 01        LDA  #$01
728C: 99 D1 38     STA  $38D1,Y
728F: 99 B9 38     STA  $38B9,Y
7292: 99 E9 38     STA  $38E9,Y
7295: C0 04        CPY  #$04
7297: B0 03        BCS  $729C
7299: 8D 4A 93     STA  $934A
729C: 60           RTS  
729D: 00           BRK  
729E: 00           BRK  
729F: A2 02        LDX  #$02
72A1: 86 14        STX  $14
72A3: DE 04 09     DEC  $0904,X
72A6: D0 6A        BNE  $7312
72A8: 8A           TXA  
72A9: 0A           ASL  A
72AA: 85 17        STA  $17
72AC: A8           TAY  
72AD: 0A           ASL  A
72AE: 18           CLC  
72AF: 65 17        ADC  $17
72B1: 85 17        STA  $17
72B3: 8A           TXA  
72B4: 65 17        ADC  $17
72B6: 85 17        STA  $17
72B8: AD FF 08     LDA  $08FF
72BB: 0A           ASL  A
72BC: AA           TAX  
72BD: BD 6C 09     LDA  $096C,X
72C0: 85 04        STA  $04
72C2: BD 6D 09     LDA  $096D,X
72C5: 85 05        STA  $05
72C7: B1 04        LDA  ($04),Y
72C9: 85 02        STA  $02
72CB: C8           INY  
72CC: B1 04        LDA  ($04),Y
72CE: 85 03        STA  $03
72D0: A6 14        LDX  $14
72D2: BC 01 09     LDY  $0901,X
72D5: A6 17        LDX  $17
72D7: B1 02        LDA  ($02),Y
72D9: 48           PHA  
72DA: 4A           LSR  A
72DB: 4A           LSR  A
72DC: 84 16        STY  $16
72DE: A8           TAY  
72DF: B9 10 09     LDA  $0910,Y
72E2: 9D 00 D4     STA  $D400,X
72E5: B9 3E 09     LDA  $093E,Y
72E8: 9D 01 D4     STA  $D401,X
72EB: A9 20        LDA  #$20
72ED: 9D 04 D4     STA  $D404,X
72F0: A9 21        LDA  #$21
72F2: 9D 04 D4     STA  $D404,X
72F5: A4 14        LDY  $14
72F7: B9 0A 09     LDA  $090A,Y
72FA: 9D 05 D4     STA  $D405,X
72FD: B9 0D 09     LDA  $090D,Y
7300: 9D 06 D4     STA  $D406,X
7303: 68           PLA  
7304: 29 03        AND  #$03
7306: A8           TAY  
7307: B9 84 09     LDA  $0984,Y
730A: A6 14        LDX  $14
730C: 9D 04 09     STA  $0904,X
730F: FE 01 09     INC  $0901,X
7312: CA           DEX  
7313: 10 8C        BPL  $72A1
7315: AD 01 09     LDA  $0901
7318: AE FF 08     LDX  $08FF
731B: DD 07 09     CMP  $0907,X
731E: D0 02        BNE  $7322
7320: 38           SEC  
7321: 60           RTS  
7322: 18           CLC  
7323: 60           RTS  
7324: 0A           ASL  A
7325: AA           TAX  
7326: BD 02 11     LDA  $1102,X
7329: 85 02        STA  $02
732B: BD 03 11     LDA  $1103,X
732E: 85 03        STA  $03
7330: A0 03        LDY  #$03
7332: B1 02        LDA  ($02),Y
7334: 99 FA 10     STA  $10FA,Y
7337: 88           DEY  
7338: 10 F8        BPL  $7332
733A: 60           RTS  
733B: A2 01        LDX  #$01
733D: DE 31 11     DEC  $1131,X
7340: D0 11        BNE  $7353
7342: 38           SEC  
7343: A9 07        LDA  #$07
7345: ED 33 11     SBC  $1133
7348: E0 01        CPX  #$01
734A: D0 02        BNE  $734E
734C: 0A           ASL  A
734D: 0A           ASL  A
734E: 9D 31 11     STA  $1131,X
7351: 95 1E        STA  $1E,X
7353: CA           DEX  
7354: 10 E7        BPL  $733D
7356: A5 1E        LDA  $1E
7358: F0 1C        BEQ  $7376
735A: CE 74 94     DEC  $9474
735D: 10 17        BPL  $7376
735F: A9 01        LDA  #$01
7361: 8D 74 94     STA  $9474
7364: AE 01 11     LDX  $1101
7367: AD 00 11     LDA  $1100
736A: 8D 01 11     STA  $1101
736D: AD FF 10     LDA  $10FF
7370: 8D 00 11     STA  $1100
7373: 8E FF 10     STX  $10FF
7376: AD 37 11     LDA  $1137
7379: 49 01        EOR  #$01
737B: 8D 37 11     STA  $1137
737E: AA           TAX  
737F: AD 80 11     LDA  $1180
7382: D0 05        BNE  $7389
7384: BD 3B 11     LDA  $113B,X
7387: D0 06        BNE  $738F
7389: AE F8 92     LDX  $92F8
738C: BD 6A 94     LDA  $946A,X
738F: 8D 39 11     STA  $1139
7392: CE 35 11     DEC  $1135
7395: 10 25        BPL  $73BC
7397: A9 04        LDA  #$04
7399: 8D 35 11     STA  $1135
739C: A4 12        LDY  $12
739E: E6 12        INC  $12
73A0: B9 00 08     LDA  $0800,Y
73A3: 29 03        AND  #$03
73A5: A8           TAY  
73A6: B9 3D 11     LDA  $113D,Y
73A9: 18           CLC  
73AA: 6D 7C 11     ADC  $117C
73AD: 30 08        BMI  $73B7
73AF: C9 08        CMP  #$08
73B1: D0 06        BNE  $73B9
73B3: A9 07        LDA  #$07
73B5: D0 02        BNE  $73B9
73B7: A9 00        LDA  #$00
73B9: 8D 7C 11     STA  $117C
73BC: 60           RTS  
73BD: 02           JAM  
73BE: 02           JAM  
73BF: 02           JAM  
73C0: 08           PHP  
73C1: 08           PHP  
73C2: B7 04        LAX  $04,Y
73C4: 07 01        SLO  $01
73C6: 01 00        ORA  ($00,X)
73C8: AD 82 11     LDA  $1182
73CB: F0 04        BEQ  $73D1
73CD: A9 01        LDA  #$01
73CF: 85 1B        STA  $1B
73D1: A6 1B        LDX  $1B
73D3: BD 19 11     LDA  $1119,X
73D6: 85 1C        STA  $1C
73D8: BD 25 11     LDA  $1125,X
73DB: F0 2C        BEQ  $7409
73DD: 30 16        BMI  $73F5
73DF: CE 19 95     DEC  $9519
73E2: 10 25        BPL  $7409
73E4: A9 08        LDA  #$08
73E6: 8D 19 95     STA  $9519
73E9: AD 33 11     LDA  $1133
73EC: C9 06        CMP  #$06
73EE: F0 19        BEQ  $7409
73F0: EE 33 11     INC  $1133
73F3: D0 14        BNE  $7409
73F5: CE 1B 95     DEC  $951B
73F8: 10 0F        BPL  $7409
73FA: A9 08        LDA  #$08
73FC: 8D 1B 95     STA  $951B
73FF: AD 33 11     LDA  $1133
7402: C9 01        CMP  #$01
7404: F0 03        BEQ  $7409
7406: CE 33 11     DEC  $1133
7409: A5 1E        LDA  $1E
740B: F0 35        BEQ  $7442
740D: A5 1C        LDA  $1C
740F: F0 19        BEQ  $742A
7411: C9 01        CMP  #$01
7413: F0 2D        BEQ  $7442
7415: CE 1D 95     DEC  $951D
7418: CE 1F 95     DEC  $951F
741B: CE 1F 95     DEC  $951F
741E: 10 22        BPL  $7442
7420: A9 06        LDA  #$06
7422: 8D 1F 95     STA  $951F
7425: EE 21 95     INC  $9521
7428: 10 18        BPL  $7442
742A: EE 1D 95     INC  $951D
742D: EE 1F 95     INC  $951F
7430: EE 1F 95     INC  $951F
7433: AD 1F 95     LDA  $951F
7436: C9 08        CMP  #$08
7438: D0 08        BNE  $7442
743A: A9 00        LDA  #$00
743C: 8D 1F 95     STA  $951F
743F: CE 21 95     DEC  $9521
7442: A9 00        LDA  #$00
7444: 85 65        STA  $65
7446: AD 1D 95     LDA  $951D
7449: 0A           ASL  A
744A: 85 57        STA  $57
744C: 26 65        ROL  $65
744E: AD 21 95     LDA  $9521
7451: 29 3F        AND  #$3F
7453: 8D 21 95     STA  $9521
7456: A2 00        LDX  #$00
7458: 18           CLC  
7459: 8A           TXA  
745A: 6D 21 95     ADC  $9521
745D: 29 3F        AND  #$3F
745F: 0D 05 92     ORA  $9205
7462: 9D 68 59     STA  $5968,X
7465: E8           INX  
7466: E0 28        CPX  #$28
7468: D0 EE        BNE  $7458
746A: 60           RTS  
746B: B7 04        LAX  $04,Y
746D: 00           BRK  
746E: 7F 00 00     RRA  $0000,X
7471: 00           BRK  
7472: 04 00        NOP  $00
7474: 20 1A CA     JSR  $CA1A
7477: 20 69 96     JSR  $9669
747A: 20 6B 95     JSR  $956B
747D: 60           RTS  
747E: 0A           ASL  A
747F: A8           TAY  
7480: B9 0B 0D     LDA  $0D0B,Y
7483: 85 02        STA  $02
7485: B9 0C 0D     LDA  $0D0C,Y
7488: 85 03        STA  $03
748A: A0 00        LDY  #$00
748C: B1 02        LDA  ($02),Y
748E: 8D A4 11     STA  $11A4
7491: C8           INY  
7492: B1 02        LDA  ($02),Y
7494: AA           TAX  
7495: 18           CLC  
7496: C8           INY  
7497: B1 02        LDA  ($02),Y
7499: 7D 59 0D     ADC  $0D59,X
749C: 85 04        STA  $04
749E: 85 06        STA  $06
74A0: A9 58        LDA  #$58
74A2: 7D 71 0D     ADC  $0D71,X
74A5: 85 05        STA  $05
74A7: 18           CLC  
74A8: 69 80        ADC  #$80
74AA: 85 07        STA  $07
74AC: C8           INY  
74AD: B1 02        LDA  ($02),Y
74AF: 30 0A        BMI  $74BB
74B1: 91 04        STA  ($04),Y
74B3: AD A4 11     LDA  $11A4
74B6: 91 06        STA  ($06),Y
74B8: C8           INY  
74B9: D0 F2        BNE  $74AD
74BB: 60           RTS  
74BC: A9 FF        LDA  #$FF
74BE: 8D 15 D0     STA  $D015
74C1: 8D 1C D0     STA  $D01C
74C4: A9 00        LDA  #$00
74C6: A2 10        LDX  #$10
74C8: 9D 00 D0     STA  $D000,X
74CB: CA           DEX  
74CC: 10 FA        BPL  $74C8
74CE: 8D 17 D0     STA  $D017
74D1: 8D 1B D0     STA  $D01B
74D4: 8D 1D D0     STA  $D01D
74D7: 8D 25 D0     STA  $D025
74DA: 8D 1F 95     STA  $951F
74DD: AA           TAX  
74DE: A8           TAY  
74DF: A9 07        LDA  #$07
74E1: 8D 26 D0     STA  $D026
74E4: A9 00        LDA  #$00
74E6: 85 02        STA  $02
74E8: A9 5C        LDA  #$5C
74EA: 85 03        STA  $03
74EC: 8A           TXA  
74ED: 91 02        STA  ($02),Y
74EF: 88           DEY  
74F0: D0 FB        BNE  $74ED
74F2: E6 03        INC  $03
74F4: E8           INX  
74F5: E0 03        CPX  #$03
74F7: D0 F4        BNE  $74ED
74F9: A9 02        LDA  #$02
74FB: 8D 2B D0     STA  $D02B
74FE: 8D 2C D0     STA  $D02C
7501: A9 04        LDA  #$04
7503: 8D 21 95     STA  $9521
7506: 60           RTS  
7507: A2 14        LDX  #$14
7509: BD 43 33     LDA  $3343,X
750C: 18           CLC  
750D: 69 01        ADC  #$01
750F: A8           TAY  
7510: A9 14        LDA  #$14
7512: 99 00 5E     STA  $5E00,Y
7515: CA           DEX  
7516: EC CB 95     CPX  $95CB
7519: D0 EE        BNE  $7509
751B: 60           RTS  
751C: 0E 00 AE     ASL  $AE00
751F: CB 95        SBX  #$95
7521: BD 43 33     LDA  $3343,X
7524: 18           CLC  
7525: 69 01        ADC  #$01
7527: A8           TAY  
7528: A9 00        LDA  #$00
752A: 99 00 5E     STA  $5E00,Y
752D: CA           DEX  
752E: 10 F1        BPL  $7521
7530: 60           RTS  
7531: A9 0E        LDA  #$0E
7533: 8D CB 95     STA  $95CB
7536: A9 56        LDA  #$56
7538: 8D 1D 95     STA  $951D
753B: A9 54        LDA  #$54
753D: 85 5E        STA  $5E
753F: E6 3C        INC  $3C
7541: 20 B6 95     JSR  $95B6
7544: AD 17 D0     LDA  $D017
7547: 09 40        ORA  #$40
7549: 8D 17 D0     STA  $D017
754C: 60           RTS  
754D: A9 00        LDA  #$00
754F: 8D CA 6A     STA  $6ACA
7552: A9 00        LDA  #$00
7554: 8D 44 96     STA  $9644
7557: 8D 45 96     STA  $9645
755A: A2 10        LDX  #$10
755C: 18           CLC  
755D: 2E D0 6A     ROL  $6AD0
7560: 2E D1 6A     ROL  $6AD1
7563: 2E 44 96     ROL  $9644
7566: 2E 45 96     ROL  $9645
7569: 38           SEC  
756A: AD 44 96     LDA  $9644
756D: E9 0A        SBC  #$0A
756F: A8           TAY  
7570: AD 45 96     LDA  $9645
7573: E9 00        SBC  #$00
7575: 90 06        BCC  $757D
7577: 8C 44 96     STY  $9644
757A: 8D 45 96     STA  $9645
757D: CA           DEX  
757E: D0 DD        BNE  $755D
7580: 2E D0 6A     ROL  $6AD0
7583: 2E D1 6A     ROL  $6AD1
7586: AD 44 96     LDA  $9644
7589: 20 46 96     JSR  $9646
758C: AD D0 6A     LDA  $6AD0
758F: 0D D1 6A     ORA  $6AD1
7592: D0 BE        BNE  $7552
7594: 60           RTS  
7595: 00           BRK  
7596: 00           BRK  
7597: AA           TAX  
7598: AC CA 6A     LDY  $6ACA
759B: F0 0B        BEQ  $75A8
759D: B9 CA 6A     LDA  $6ACA,Y
75A0: C8           INY  
75A1: 99 CA 6A     STA  $6ACA,Y
75A4: 88           DEY  
75A5: 88           DEY  
75A6: D0 F5        BNE  $759D
75A8: 8E CB 6A     STX  $6ACB
75AB: EE CA 6A     INC  $6ACA
75AE: AC CA 6A     LDY  $6ACA
75B1: B9 CA 6A     LDA  $6ACA,Y
75B4: 09 80        ORA  #$80
75B6: 99 CA 6A     STA  $6ACA,Y
75B9: 60           RTS  
75BA: A9 08        LDA  #$08
75BC: A2 27        LDX  #$27
75BE: 9D 68 D9     STA  $D968,X
75C1: CA           DEX  
75C2: 10 FA        BPL  $75BE
75C4: 60           RTS  
