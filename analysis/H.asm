0400: 0D 09 03     ORA  $0309
0403: 12           JAM  
0404: 0F 10 12     SLO  $1210
0407: 0F 13 05     SLO  $0513
040A: 20 10 12     JSR  $1210
040D: 05 13        ORA  $13
040F: 05 0E        ORA  $0E
0411: 14 13        NOP  $13,X
0413: 3A           NOP  
0414: 20 20 20     JSR  $2020
0417: 20 20 20     JSR  $2020
041A: 20 20 20     JSR  $2020
041D: 20 20 20     JSR  $2020
0420: 20 20 20     JSR  $2020
0423: 20 20 20     JSR  $2020
0426: 20 20 20     JSR  $2020
0429: A9 A8        LDA  #$A8
042B: A8           TAY  
042C: A8           TAY  
042D: A8           TAY  
042E: A8           TAY  
042F: A8           TAY  
0430: A8           TAY  
0431: A8           TAY  
0432: A8           TAY  
0433: A8           TAY  
0434: A8           TAY  
0435: A8           TAY  
0436: A8           TAY  
0437: A8           TAY  
0438: A8           TAY  
0439: A8           TAY  
043A: A8           TAY  
043B: A8           TAY  
043C: A8           TAY  
043D: A8           TAY  
043E: A8           TAY  
043F: A8           TAY  
0440: A8           TAY  
0441: A8           TAY  
0442: A8           TAY  
0443: A8           TAY  
0444: A8           TAY  
0445: A8           TAY  
0446: A8           TAY  
0447: A8           TAY  
0448: A8           TAY  
0449: A8           TAY  
044A: A8           TAY  
044B: A8           TAY  
044C: A8           TAY  
044D: A8           TAY  
044E: AA           TAX  
044F: 20 20 B8     JSR  $B820
0452: 22           JAM  
0453: 20 80 81     JSR  $8180
0456: 82 83        NOP  #$83
0458: 84 85        STY  $85
045A: 84 85        STY  $85
045C: 82 83        NOP  #$83
045E: 86 87        STX  $87
0460: 88           DEY  
0461: 89 20        NOP  #$20
0463: 20 8A 8B     JSR  $8B8A
0466: 8C 8D 8C     STY  $8C8D
0469: 8D 8E 8F     STA  $8F8E
046C: A4 A1        LDY  $A1
046E: 8A           TXA  
046F: 8B A2        ANE  #$A2
0471: A3 A6        LAX  ($A6,X)
0473: A7 20        LAX  $20
0475: 22           JAM  
0476: B8           CLV  
0477: 20 20 B8     JSR  $B820
047A: 20 20 42     JSR  $4220
047D: 43 46        SRE  ($46,X)
047F: 47 4A        SRE  $4A
0481: 4B 4A        ALR  #$4A
0483: 4B 46        ALR  #$46
0485: 47 4E        SRE  $4E
0487: 4F 66 67     SRE  $6766
048A: 20 20 6A     JSR  $6A20
048D: 6B 6E        ARR  #$6E
048F: 6F 6E 6F     RRA  $6F6E
0492: 72           JAM  
0493: 73 76        RRA  ($76),Y
0495: 77 6A        RRA  $6A,X
0497: 6B 7A        ARR  #$7A
0499: 7B B6 B7     RRA  $B7B6,Y
049C: 20 20 B8     JSR  $B820
049F: 20 20 B8     JSR  $B820
04A2: 20 20 20     JSR  $2020
04A5: 20 20 20     JSR  $2020
04A8: 20 20 20     JSR  $2020
04AB: 20 20 20     JSR  $2020
04AE: 20 20 20     JSR  $2020
04B1: 20 AB AC     JSR  $ACAB
04B4: 20 20 20     JSR  $2020
04B7: 20 20 20     JSR  $2020
04BA: 20 20 20     JSR  $2020
04BD: 20 20 20     JSR  $2020
04C0: 20 20 20     JSR  $2020
04C3: 20 20 20     JSR  $2020
04C6: B8           CLV  
04C7: 20 20 B8     JSR  $B820
04CA: 20 20 20     JSR  $2020
04CD: 20 20 20     JSR  $2020
04D0: 20 20 20     JSR  $2020
04D3: 20 20 20     JSR  $2020
04D6: 20 20 20     JSR  $2020
04D9: 20 BB BC     JSR  $BCBB
04DC: 20 20 20     JSR  $2020
04DF: 20 20 20     JSR  $2020
04E2: 20 20 20     JSR  $2020
04E5: 20 20 20     JSR  $2020
04E8: 20 20 20     JSR  $2020
04EB: 20 20 20     JSR  $2020
04EE: B8           CLV  
04EF: 20 20 B8     JSR  $B820
04F2: 20 20 20     JSR  $2020
04F5: 20 20 20     JSR  $2020
04F8: 20 C0 C1     JSR  $C1C0
04FB: DA           NOP  
04FC: DB C6 C7     DCP  $C7C6,Y
04FF: F0 F1        BEQ  $04F2
0501: 20 CE CF     JSR  $CFCE
0504: DC DD D6     NOP  $D6DD,X
0507: D7 D6        DCP  $D6,X
0509: D7 D0        DCP  $D0,X
050B: D1 E4        CMP  ($E4),Y
050D: E5 20        SBC  $20
050F: 20 20 20     JSR  $2020
0512: 20 20 20     JSR  $2020
0515: 20 B8 20     JSR  $20B8
0518: 20 B9 A8     JSR  $A8B9
051B: A8           TAY  
051C: A8           TAY  
051D: A8           TAY  
051E: A8           TAY  
051F: A8           TAY  
0520: A8           TAY  
0521: A8           TAY  
0522: A8           TAY  
0523: A8           TAY  
0524: A8           TAY  
0525: A8           TAY  
0526: A8           TAY  
0527: A8           TAY  
0528: A8           TAY  
0529: A8           TAY  
052A: A8           TAY  
052B: A8           TAY  
052C: A8           TAY  
052D: A8           TAY  
052E: A8           TAY  
052F: A8           TAY  
0530: A8           TAY  
0531: A8           TAY  
0532: A8           TAY  
0533: A8           TAY  
0534: A8           TAY  
0535: A8           TAY  
0536: A8           TAY  
0537: A8           TAY  
0538: A8           TAY  
0539: A8           TAY  
053A: A8           TAY  
053B: A8           TAY  
053C: A8           TAY  
053D: A8           TAY  
053E: BA           TSX  
053F: 20 20 20     JSR  $2020
0542: 20 20 20     JSR  $2020
0545: 20 20 20     JSR  $2020
0548: 20 20 20     JSR  $2020
054B: 20 20 20     JSR  $2020
054E: 20 20 20     JSR  $2020
0551: 20 20 20     JSR  $2020
0554: 20 20 20     JSR  $2020
0557: 20 20 20     JSR  $2020
055A: 20 20 20     JSR  $2020
055D: 20 20 20     JSR  $2020
0560: 20 20 20     JSR  $2020
0563: 20 20 20     JSR  $2020
0566: 20 20 20     JSR  $2020
0569: 20 20 20     JSR  $2020
056C: 20 20 20     JSR  $2020
056F: 20 20 01     JSR  $0120
0572: 0C 13 0F     NOP  $0F13
0575: 20 06 12     JSR  $1206
0578: 0F 0D 20     SLO  $200D
057B: 0D 09 03     ORA  $0309
057E: 12           JAM  
057F: 0F 10 12     SLO  $1210
0582: 0F 13 05     SLO  $0513
0585: 3A           NOP  
0586: 20 20 20     JSR  $2020
0589: 20 20 20     JSR  $2020
058C: 20 20 20     JSR  $2020
058F: 20 20 20     JSR  $2020
0592: 20 20 20     JSR  $2020
0595: 20 20 20     JSR  $2020
0598: 20 20 20     JSR  $2020
059B: 20 20 20     JSR  $2020
059E: 20 20 20     JSR  $2020
05A1: 20 20 20     JSR  $2020
05A4: 20 20 20     JSR  $2020
05A7: 20 20 20     JSR  $2020
05AA: 20 20 20     JSR  $2020
05AD: 20 20 20     JSR  $2020
05B0: 20 20 20     JSR  $2020
05B3: 20 20 20     JSR  $2020
05B6: 20 20 20     JSR  $2020
05B9: 20 20 20     JSR  $2020
05BC: C4 C5        CPY  $C5
05BE: E2 E3        NOP  #$E3
05C0: E8           INX  
05C1: E9 E4        SBC  #$E4
05C3: E5 C0        SBC  $C0
05C5: C1 C6        CMP  ($C6,X)
05C7: C7 C8        DCP  $C8
05C9: C9 20        CMP  #$20
05CB: D0 D1        BNE  $059E
05CD: DA           NOP  
05CE: DB 20 C8     DCP  $C820,Y
05D1: C9 E8        CMP  #$E8
05D3: E9 E2        SBC  #$E2
05D5: E3 DC        ISB  ($DC,X)
05D7: DD DE DF     CMP  $DFDE,X
05DA: C8           INY  
05DB: C9 20        CMP  #$20
05DD: 20 20 20     JSR  $2020
05E0: 20 20 20     JSR  $2020
05E3: 20 20 CA     JSR  $CA20
05E6: CB 52        SBX  #$52
05E8: 53 5A        SRE  ($5A),Y
05EA: 5B 20 E4     SRE  $E420,Y
05ED: E5 E6        SBC  $E6
05EF: E7 E2        ISB  $E2
05F1: E3 D0        ISB  ($D0,X)
05F3: D1 D4        CMP  ($D4),Y
05F5: D5 C8        CMP  $C8,X
05F7: C9 20        CMP  #$20
05F9: C8           INY  
05FA: C9 C0        CMP  #$C0
05FC: C1 CC        CMP  ($CC,X)
05FE: CD D6 D7     CMP  $D7D6
0601: C8           INY  
0602: C9 20        CMP  #$20
0604: 20 20 20     JSR  $2020
0607: 20 20 20     JSR  $2020
060A: 20 20 20     JSR  $2020
060D: 20 20 20     JSR  $2020
0610: D8           CLD  
0611: D9 D0 D1     CMP  $D1D0,Y
0614: CC CD 20     CPY  $20CD
0617: C0 C1        CPY  #$C1
0619: D6 D7        DEC  $D7,X
061B: D6 D7        DEC  $D7,X
061D: C8           INY  
061E: C9 F0        CMP  #$F0
0620: F1 20        SBC  ($20),Y
0622: C0 C1        CPY  #$C1
0624: C4 C5        CPY  $C5
0626: C8           INY  
0627: C9 20        CMP  #$20
0629: 20 20 20     JSR  $2020
062C: 20 20 20     JSR  $2020
062F: 20 20 20     JSR  $2020
0632: 20 20 20     JSR  $2020
0635: 20 20 20     JSR  $2020
0638: 20 20 E4     JSR  $E420
063B: E5 DC        SBC  $DC
063D: DD D6 D7     CMP  $D7D6,X
0640: DC DD 20     NOP  $20DD,X
0643: CA           DEX  
0644: CB D6        SBX  #$D6
0646: D7 D0        DCP  $D0,X
0648: D1 CC        CMP  ($CC),Y
064A: CD CE CF     CMP  $CFCE
064D: E6 E7        INC  $E7
064F: 20 20 20     JSR  $2020
0652: 20 20 20     JSR  $2020
0655: 20 20 20     JSR  $2020
0658: 20 20 20     JSR  $2020
065B: 20 20 20     JSR  $2020
065E: 20 20 20     JSR  $2020
0661: 20 20 20     JSR  $2020
0664: 20 20 20     JSR  $2020
0667: 20 20 20     JSR  $2020
066A: 20 20 20     JSR  $2020
066D: 20 20 20     JSR  $2020
0670: 20 20 20     JSR  $2020
0673: 20 20 20     JSR  $2020
0676: 20 20 20     JSR  $2020
0679: 20 20 20     JSR  $2020
067C: 20 20 20     JSR  $2020
067F: 20 20 20     JSR  $2020
0682: 20 20 20     JSR  $2020
0685: 20 20 20     JSR  $2020
0688: 20 20 0D     JSR  $0D20
068B: 09 03        ORA  #$03
068D: 12           JAM  
068E: 0F 10 12     SLO  $1210
0691: 0F 13 05     SLO  $0513
0694: 20 13 0F     JSR  $0F13
0697: 06 14        ASL  $14
0699: 17 01        SLO  $01,X
069B: 12           JAM  
069C: 05 20        ORA  $20
069E: 20 20 20     JSR  $2020
06A1: 20 20 20     JSR  $2020
06A4: 20 20 20     JSR  $2020
06A7: 20 20 20     JSR  $2020
06AA: 20 20 20     JSR  $2020
06AD: 20 20 20     JSR  $2020
06B0: 20 20 31     JSR  $3120
06B3: 32           JAM  
06B4: 30 20        BMI  $06D6
06B6: 0C 01 0B     NOP  $0B01
06B9: 05 06        ORA  $06
06BB: 12           JAM  
06BC: 0F 0E 14     SLO  $140E
06BF: 20 04 12     JSR  $1204
06C2: 09 16        ORA  #$16
06C4: 05 20        ORA  $20
06C6: 20 20 20     JSR  $2020
06C9: 20 20 20     JSR  $2020
06CC: 20 20 20     JSR  $2020
06CF: 20 20 20     JSR  $2020
06D2: 20 20 20     JSR  $2020
06D5: 20 20 20     JSR  $2020
06D8: 20 20 08     JSR  $0820
06DB: 15 0E        ORA  $0E,X
06DD: 14 20        NOP  $20,X
06DF: 16 01        ASL  $01,X
06E1: 0C 0C 05     NOP  $050C
06E4: 19 2C 0D     ORA  $0D2C,Y
06E7: 04 20        NOP  $20
06E9: 32           JAM  
06EA: 31 30        AND  ($30),Y
06EC: 33 30        RLA  ($30),Y
06EE: 20 20 20     JSR  $2020
06F1: 20 20 20     JSR  $2020
06F4: 20 20 20     JSR  $2020
06F7: 20 20 20     JSR  $2020
06FA: 20 20 20     JSR  $2020
06FD: 20 20 20     JSR  $2020
0700: 20 20 20     JSR  $2020
0703: 20 20 28     JSR  $2820
0706: 33 30        RLA  ($30),Y
0708: 31 29        AND  ($29),Y
070A: 20 36 36     JSR  $3636
070D: 37 2D        RLA  $2D,X
070F: 31 31        AND  ($31),Y
0711: 35 31        AND  $31,X
0713: 20 20 20     JSR  $2020
0716: 20 20 20     JSR  $2020
0719: 20 20 20     JSR  $2020
071C: 20 20 20     JSR  $2020
071F: 20 20 20     JSR  $2020
0722: 20 20 20     JSR  $2020
0725: 20 20 20     JSR  $2020
0728: 20 20 20     JSR  $2020
072B: 20 20 20     JSR  $2020
072E: 20 20 20     JSR  $2020
0731: 20 20 20     JSR  $2020
0734: 20 20 20     JSR  $2020
0737: 20 20 20     JSR  $2020
073A: 20 20 20     JSR  $2020
073D: 20 20 20     JSR  $2020
0740: 20 20 20     JSR  $2020
0743: 20 20 20     JSR  $2020
0746: 20 20 28     JSR  $2820
0749: 03 29        SLO  ($29,X)
074B: 03 0F        SLO  ($0F,X)
074D: 10 19        BPL  $0768
074F: 12           JAM  
0750: 09 07        ORA  #$07
0752: 08           PHP  
0753: 14 20        NOP  $20,X
0755: 31 39        AND  ($39),Y
0757: 38           SEC  
0758: 35 2C        AND  $2C,X
075A: 20 02 12     JSR  $1202
075D: 0F 0B 05     SLO  $050B
0760: 0E 20 02     ASL  $0220
0763: 19 20 05     ORA  $0520,Y
0766: 01 07        ORA  ($07,X)
0768: 0C 05 20     NOP  $2005
076B: 13 0F        SLO  ($0F),Y
076D: 06 14        ASL  $14
076F: 20 2F 2F     JSR  $2F2F
0772: 2F 2F 2F     RLA  $2F2F
0775: 2F 2F 2F     RLA  $2F2F
0778: 2F 2F 2F     RLA  $2F2F
077B: 2F 2F 2F     RLA  $2F2F
077E: 2F 2F 2F     RLA  $2F2F
0781: 2F 2F 2F     RLA  $2F2F
0784: 2F 2F 2F     RLA  $2F2F
0787: 2F 2F 2F     RLA  $2F2F
078A: 2F 2F 2F     RLA  $2F2F
078D: 2F 2F 2F     RLA  $2F2F
0790: 2F 2F 2F     RLA  $2F2F
0793: 2F 2F 2F     RLA  $2F2F
0796: 2F 2F 20     RLA  $202F
0799: 20 20 20     JSR  $2020
079C: 20 13 0F     JSR  $0F13
079F: 06 14        ASL  $14
07A1: 17 01        SLO  $01,X
07A3: 12           JAM  
07A4: 05 20        ORA  $20
07A6: 13 10        SLO  ($10),Y
07A8: 05 05        ORA  $05
07AA: 03 08        SLO  ($08,X)
07AC: 20 28 03     JSR  $0328
07AF: 29 28        AND  #$28
07B1: 10 29        BPL  $07DC
07B3: 20 31 39     JSR  $3931
07B6: 38           SEC  
07B7: 34 20        NOP  $20,X
07B9: 02           JAM  
07BA: 19 20 20     ORA  $2020,Y
07BD: 20 20 20     JSR  $2020
07C0: 05 0C        ORA  $0C
07C2: 05 03        ORA  $03
07C4: 14 12        NOP  $12,X
07C6: 0F 0E 09     SLO  $090E
07C9: 03 20        SLO  ($20,X)
07CB: 13 10        SLO  ($10),Y
07CD: 05 05        ORA  $05
07CF: 03 08        SLO  ($08,X)
07D1: 20 13 19     JSR  $1913
07D4: 13 14        SLO  ($14),Y
07D6: 05 0D        ORA  $0D
07D8: 13 20        SLO  ($20),Y
07DA: 0F 06 20     SLO  $2006
07DD: 02           JAM  
07DE: 05 12        ORA  $12
07E0: 0B 05        ANC  #$05
07E2: 0C 05 19     NOP  $1905
07E5: 2C 03 01     BIT  $0103
07E8: 1C 1C 1C     NOP  $1C1C,X
07EB: 1C 00 00     NOP  $0000,X
07EE: 00           BRK  
07EF: 00           BRK  
07F0: 00           BRK  
07F1: 80 80        NOP  #$80
07F3: 80 00        NOP  #$00
07F5: 80 00        NOP  #$00
07F7: 80 00        NOP  #$00
07F9: 00           BRK  
07FA: 10 00        BPL  $07FC
07FC: 00           BRK  
07FD: 10 00        BPL  $07FF
07FF: 10          .BYTE $10
