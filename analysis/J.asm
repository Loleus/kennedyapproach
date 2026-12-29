5000: B4 00        LDY  $00,X
5002: 1A           NOP  
5003: 03 C0        SLO  ($C0,X)
5005: 00           BRK  
5006: 22           JAM  
5007: 03 D0        SLO  ($D0,X)
5009: 00           BRK  
500A: 2A           ROL  A
500B: 03 D8        SLO  ($D8,X)
500D: 00           BRK  
500E: 36 03        ROL  $03,X
5010: E2 00        NOP  #$00
5012: 3E 03 EC     ROL  $EC03,X
5015: 00           BRK  
5016: 46 03        LSR  $03
5018: FA           NOP  
5019: 00           BRK  
501A: 52           JAM  
501B: 03 00        SLO  ($00,X)
501D: 01 66        ORA  ($66,X)
501F: 03 0C        SLO  ($0C,X)
5021: 01 76        ORA  ($76,X)
5023: 03 14        SLO  ($14,X)
5025: 01 86        ORA  ($86,X)
5027: 03 20        SLO  ($20,X)
5029: 01 8A        ORA  ($8A,X)
502B: 03 2C        SLO  ($2C,X)
502D: 01 A6        ORA  ($A6,X)
502F: 03 3C        SLO  ($3C,X)
5031: 01 BA        ORA  ($BA,X)
5033: 03 42        SLO  ($42,X)
5035: 01 D6        ORA  ($D6,X)
5037: 03 52        SLO  ($52,X)
5039: 01 EE        ORA  ($EE,X)
503B: 03 64        SLO  ($64,X)
503D: 01 0A        ORA  ($0A,X)
503F: 04 8C        NOP  $8C
5041: 01 56        ORA  ($56,X)
5043: 04 A0        NOP  $A0
5045: 01 6E        ORA  ($6E,X)
5047: 04 BE        NOP  $BE
5049: 01 92        ORA  ($92,X)
504B: 04 DC        NOP  $DC
504D: 01 AE        ORA  ($AE,X)
504F: 04 F0        NOP  $F0
5051: 01 C2        ORA  ($C2,X)
5053: 04 F6        NOP  $F6
5055: 01 DE        ORA  ($DE,X)
5057: 04 00        NOP  $00
5059: 02           JAM  
505A: FA           NOP  
505B: 04 12        NOP  $12
505D: 02           JAM  
505E: 26 05        ROL  $05
5060: 20 02 42     JSR  $4202
5063: 05 24        ORA  $24
5065: 02           JAM  
5066: 5A           NOP  
5067: 05 36        ORA  $36
5069: 02           JAM  
506A: 6A           ROR  A
506B: 05 4A        ORA  $4A
506D: 02           JAM  
506E: 92           JAM  
506F: 05 62        ORA  $62
5071: 02           JAM  
5072: B6 05        LDX  $05,Y
5074: 7C 02 DA     NOP  $DA02,X
5077: 05 94        ORA  $94
5079: 02           JAM  
507A: FE 05 A2     INC  $A205,X
507D: 02           JAM  
507E: 12           JAM  
507F: 06 46        ASL  $46
5081: 02           JAM  
5082: 2A           ROL  A
5083: 06 20        ASL  $20
5085: 02           JAM  
5086: 36 06        ROL  $06,X
5088: AE 02 4A     LDX  $4A02
508B: 06 BC        ASL  $BC
508D: 02           JAM  
508E: 62           JAM  
508F: 06 D2        ASL  $D2
5091: 02           JAM  
5092: 8E 06 E4     STX  $E406
5095: 02           JAM  
5096: A6 06        LDX  $06
5098: F6 02        DEC  $02,X
509A: D2           JAM  
509B: 06 06        ASL  $06
509D: 03 FA        SLO  ($FA,X)
509F: 06 B4        ASL  $B4
50A1: 00           BRK  
50A2: 1E 07 B4     ASL  $B407,X
50A5: 00           BRK  
50A6: 22           JAM  
50A7: 07 B4        SLO  $B4
50A9: 00           BRK  
50AA: 26 07        ROL  $07
50AC: B4 00        LDY  $00,X
50AE: 2A           ROL  A
50AF: 07 B4        SLO  $B4
50B1: 00           BRK  
50B2: 2E 07 3B     ROL  $3B07
50B5: B4 29        LDY  $29,X
50B7: 97 2B        SAX  $2B,Y
50B9: C9 35        CMP  #$35
50BB: 2B 83        ANC  #$83
50BD: 44 53        NOP  $53
50BF: 75 93        ADC  $93,X
50C1: 61 33        ADC  ($33,X)
50C3: C4 25        CPY  $25
50C5: E5 23        SBC  $23
50C7: E9 27        SBC  #$27
50C9: DB 39 9C     DCP  $9C39,Y
50CC: 6F 44 3D     RRA  $3D44
50CF: B5 25        LDA  $25,X
50D1: 78           SEI  
50D2: 2F C9 3B     RLA  $3BC9
50D5: 5B 79 43     SRE  $4379,Y
50D8: 3B 36 31     RLA  $3136,Y
50DB: A9 3F        LDA  #$3F
50DD: 8B 6D        ANE  #$6D
50DF: 64 47        NOP  $47
50E1: 55 33        EOR  $33,X
50E3: 76 29        ROR  $29,X
50E5: B7 2B        LAX  $2B,Y
50E7: A9 39        LDA  #$39
50E9: 3A           NOP  
50EA: 69 14        ADC  #$14
50EC: 2F B6 29     RLA  $29B6
50EF: A7 2B        LAX  $2B
50F1: C9 35        CMP  #$35
50F3: 7B 65 34     RRA  $3465,Y
50F6: 31 B5        AND  ($B5),Y
50F8: 27 A9        RLA  $A9
50FA: 21 4A        AND  ($4A,X)
50FC: 4F E9 51     SRE  $51E9
50FF: 64 31        NOP  $31
5101: 85 21        STA  $21
5103: A7 23        LAX  $23
5105: C9 37        CMP  #$37
5107: DB 65 AF     DCP  $AF65,Y
510A: AF 42 2F     LAX  $2F42
510D: 95 23        STA  $23,X
510F: C9 2F        CMP  #$2F
5111: 9D 73 A3     STA  $A373,X
5114: 8D 81 3F     STA  $3F81
5117: D3 2F        DCP  ($2F),Y
5119: D5 29        CMP  $29,X
511B: C9 33        CMP  #$33
511D: 2B 83        ANC  #$83
511F: 04 A0        NOP  $A0
5121: C4 53        CPY  $53
5123: 96 4D        STX  $4D,Y
5125: D7 4B        DCP  $4B,X
5127: DA           NOP  
5128: 53 A7        SRE  ($A7),Y
512A: 57 AB        SRE  $AB,X
512C: 77 53        RRA  $53,X
512E: 3B A4 23     RLA  $23A4,Y
5131: 47 27        SRE  $27
5133: 98           TYA  
5134: 33 79        RLA  ($79),Y
5136: 51 AA        EOR  ($AA),Y
5138: 69 A8        ADC  #$A8
513A: 71 AB        ADC  ($AB),Y
513C: 61 1A        ADC  ($1A,X)
513E: 9B 83 6B     SHS  $6B83,Y
5141: C4 75        CPY  $75
5143: A2 4B        LDX  #$4B
5145: A4 35        LDY  $35
5147: 46 29        LSR  $29
5149: D8           CLD  
514A: 2D CC 51     AND  $51CC
514D: AF A1 DB     LAX  $DBA1
5150: A7 51        LAX  $51
5152: 81 82        STA  ($82,X)
5154: 45 95        EOR  $95
5156: 3D B9 4D     AND  $4DB9,X
5159: C1 37        CMP  ($37,X)
515B: 07 39        SLO  $39
515D: C9 47        CMP  #$47
515F: CD 8D AC     CMP  $AC8D
5162: B5 D7        LDA  $D7,X
5164: 2D EB 35     AND  $35EB
5167: 38           SEC  
5168: 45 D9        EOR  $D9
516A: 35 C6        AND  $C6,X
516C: 39 DB 53     AND  $53DB,Y
516F: BF A5 A4     LAX  $A4A5,Y
5172: 87 D2        SAX  $D2
5174: 7D AE 69     ADC  $69AE,X
5177: E0 53        CPX  #$53
5179: 87 5F        SAX  $5F
517B: CB 6F        SBX  #$6F
517D: B1 43        LDA  ($43),Y
517F: 27 53        RLA  $53
5181: CB 65        SBX  #$65
5183: B5 6B        LDA  $6B,X
5185: BB 8B 9C     LAS  $9C8B,Y
5188: BB A7 B5     LAS  $B5A7,Y
518B: D7 A7        DCP  $A7,X
518D: F7 97        ISB  $97,X
518F: F7 81        ISB  $81,X
5191: F7 65        ISB  $65,X
5193: F7 4D        ISB  $4D,X
5195: D0 2D        BNE  $51C4
5197: 94 17        STY  $17,X
5199: 96 45        STX  $45,Y
519B: A5 3B        LDA  $3B
519D: 87 3F        SAX  $3F
519F: 99 45 A3     STA  $A345,Y
51A2: 25 B5        AND  $B5
51A4: 1D C6 19     ORA  $19C6,X
51A7: A7 19        LAX  $19
51A9: 46 0C        LSR  $0C
51AB: F7 0D        ISB  $0D,X
51AD: 98           TYA  
51AE: 1F 88 27     SLO  $2788,X
51B1: D9 2F DB     CMP  $DB2F,Y
51B4: 41 CA        EOR  ($CA,X)
51B6: 43 D9        SRE  ($D9,X)
51B8: 4B DC        ALR  #$DC
51BA: 65 AF        ADC  $AF
51BC: B5 AD        LDA  $AD,X
51BE: 3D B3 1F     AND  $1FB3,X
51C1: E4 19        CPX  $19
51C3: A6 11        LDX  $11
51C5: 19 2D A6     ORA  $A62D,Y
51C8: 25 BA        AND  $BA
51CA: 0F D5 09     SLO  $09D5
51CD: 67 0B        RRA  $0B
51CF: B8           CLV  
51D0: 0F 59 25     SLO  $2559
51D3: AA           TAX  
51D4: 3D CB 55     AND  $55CB,X
51D7: AC 87 8E     LDY  $8E87
51DA: E3 C9        ISB  ($C9,X)
51DC: A7 A1        LAX  $A1
51DE: 6D 93 45     ADC  $4593
51E1: A4 2F        LDY  $2F
51E3: 66 25        ROR  $25
51E5: 78           SEI  
51E6: 2F 6A 59     RLA  $596A
51E9: CA           DEX  
51EA: 6D CF 9D     ADC  $9DCF
51ED: B9 A7 B8     LDA  $B8A7,Y
51F0: 47 75        SRE  $75
51F2: 35 57        AND  $57,X
51F4: 49 D7        EOR  #$D7
51F6: 47 C3        SRE  $C3
51F8: 2F 57 81     RLA  $8157
51FB: AA           TAX  
51FC: 93 62        SHA  ($62),Y
51FE: 47 B7        SRE  $B7
5200: 31 65        AND  ($65),Y
5202: 1F 89 35     SLO  $3589,X
5205: DB 41 D7     DCP  $D741,Y
5208: A3 BA        LAX  ($BA,X)
520A: B3 A0        LAX  ($A0),Y
520C: 6B E2        ARR  #$E2
520E: 5F BB 71     SRE  $71BB,X
5211: 74 39        NOP  $39,X
5213: 95 29        STA  $29,X
5215: 97 2D        SAX  $2D,Y
5217: 9D 7D AC     STA  $AC7D,X
521A: A9 72        LDA  #$72
521C: 65 D9        ADC  $D9
521E: 93 DD        SHA  ($DD),Y
5220: 6B A4        ARR  #$A4
5222: 59 D7 43     EOR  $43D7,Y
5225: B4 2F        LDY  $2F,X
5227: 58           CLI  
5228: 39 59 4D     AND  $4D59,Y
522B: 28           PLP  
522C: 59 97 59     EOR  $5997,Y
522F: 8A           TXA  
5230: 7B 5B B9     RRA  $B95B,Y
5233: E7 99        ISB  $99
5235: A7 37        LAX  $37
5237: ED 3F 77     SBC  $773F
523A: 3B 76 31     RLA  $3176,Y
523D: 55 1C        EOR  $1C,X
523F: D8           CLD  
5240: 31 CD        AND  ($CD),Y
5242: 5F CF 9B     SRE  $9BCF,X
5245: 84 67        STY  $67
5247: A9 73        LDA  #$73
5249: DB 45 95     DCP  $9545,Y
524C: 37 46        RLA  $46,X
524E: 30 E7        BMI  $5237
5250: 31 79        AND  ($79),Y
5252: 41 A4        EOR  ($A4,X)
5254: 29 AA        AND  #$AA
5256: 47 DE        SRE  $DE
5258: 6F F7 8D     RRA  $8DF7
525B: DF A9 92     DCP  $92A9,X
525E: 67 A9        RRA  $A9
5260: 73 DB        RRA  ($DB),Y
5262: 4F 55 3D     SRE  $3D55
5265: 66 37        ROR  $37
5267: A9 49        LDA  #$49
5269: 9A           TXS  
526A: 5D C5 55     EOR  $55C5,X
526D: A4 41        LDY  $41
526F: CA           DEX  
5270: 55 EE        EOR  $EE,X
5272: 73 F7        RRA  ($F7),Y
5274: 91 EF        STA  ($EF),Y
5276: AD C5 67     LDA  $67C5
5279: A9 73        LDA  #$73
527B: DB 4F 55     DCP  $554F,Y
527E: 3D 66 37     AND  $3766,X
5281: A9 3F        LDA  #$3F
5283: 57 41        SRE  $41,X
5285: A4 29        LDY  $29
5287: AA           TAX  
5288: 47 DE        SRE  $DE
528A: 6F F7 8D     RRA  $8DF7
528D: DF B7 A2     DCP  $A2B7,X
5290: 67 A9        RRA  $A9
5292: 73 DB        RRA  ($DB),Y
5294: 61 C9        ADC  ($C9,X)
5296: 63 A3        RRA  ($A3,X)
5298: 43 B8        SRE  ($B8,X)
529A: 4D DD 73     EOR  $73DD
529D: F7 91        ISB  $91,X
529F: EF AD D5     ISB  $D5AD
52A2: 49 84        EOR  #$84
52A4: 29 AA        AND  #$AA
52A6: 47 DE        SRE  $DE
52A8: 6F F7 8D     RRA  $8DF7
52AB: DF B7 A2     DCP  $A2B7,X
52AE: 63 9B        RRA  ($9B,X)
52B0: 8D 99 99     STA  $9999
52B3: 03 39        SLO  ($39,X)
52B5: A6 35        LDX  $35
52B7: AB 67        LAX  #$67
52B9: A9 73        LDA  #$73
52BB: DB 5B B4     DCP  $B45B,Y
52BE: 4B C7        ALR  #$C7
52C0: 2B 85        ANC  #$85
52C2: 1F 88 29     SLO  $2988,X
52C5: 8A           TXA  
52C6: 8D CB A1     STA  $A1CB
52C9: C5 9B        CMP  $9B
52CB: C3 8B        DCP  ($8B,X)
52CD: D9 67 A9     CMP  $A967,Y
52D0: 73 DB        RRA  ($DB),Y
52D2: 47 B5        SRE  $B5
52D4: 3F 79 53     RLA  $5379,X
52D7: BD 8B CD     LDA  $CD8B,X
52DA: AD 82 6B     LDA  $6B82
52DD: B5 65        LDA  $65,X
52DF: AA           TAX  
52E0: 67 A9        RRA  $A9
52E2: 73 DB        RRA  ($DB),Y
52E4: 73 B4        RRA  ($B4),Y
52E6: 63 C7        RRA  ($C7,X)
52E8: 43 99        SRE  ($99,X)
52EA: 4F 36 41     SRE  $4136
52ED: 45 29        EOR  $29
52EF: C7 49        DCP  $49
52F1: D7 67        DCP  $67,X
52F3: A9 73        LDA  #$73
52F5: DB 4D 49     DCP  $494D,Y
52F8: 67 4A        RRA  $4A
52FA: 95 83        STA  $83,X
52FC: 81 9A        STA  ($9A,X)
52FE: 35 AB        AND  $AB,X
5300: 5F EF 81     SRE  $81EF,X
5303: F7 95        ISB  $95,X
5305: AB 3D        LAX  #$3D
5307: 98           TYA  
5308: 45 CD        EOR  $CD
530A: 75 CF        ADC  $CF,X
530C: A7 94        LAX  $94
530E: 8D 87 63     STA  $6387
5311: 37 63        RLA  $63,X
5313: 18           CLC  
5314: 73 5B        RRA  ($5B),Y
5316: 8D 7A AB     STA  $AB7A
5319: A7 5F        LAX  $5F
531B: D9 32 07     CMP  $0732,Y
531E: BD 7A 8A     LDA  $8A7A,X
5321: 07 5C        SLO  $5C
5323: FC 00 00     NOP  $0000,X
5326: BD 8A 56     LDA  $568A,X
5329: 08           PHP  
532A: 5B FC 00     SRE  $00FC,Y
532D: 00           BRK  
532E: 5F D1 0A     SRE  $0AD1,X
5331: 09 BD        ORA  #$BD
5333: A2 3A        LDX  #$3A
5335: 09 5F        ORA  #$5F
5337: C1 CA        CMP  ($CA,X)
5339: 09 BD        ORA  #$BD
533B: 82 0A        NOP  #$0A
533D: 0A           ASL  A
533E: 5F A9 CA     SRE  $CAA9,X
5341: 0A           ASL  A
5342: BD 82 2A     LDA  $2A82,X
5345: 0B 5F        ANC  #$5F
5347: A1 CA        LDA  ($CA,X)
5349: 0A           ASL  A
534A: 9D 82 EA     STA  $EA82,X
534D: 0B 7F        ANC  #$7F
534F: C9 CA        CMP  #$CA
5351: 0A           ASL  A
5352: 5F A9 32     SRE  $32A9,X
5355: 07 9D        SLO  $9D
5357: C2 AA        NOP  #$AA
5359: 0C 5C FC     NOP  $FC5C
535C: 00           BRK  
535D: 00           BRK  
535E: 5F F1 0A     SRE  $0AF1,X
5361: 0D 7F C9     ORA  $C97F
5364: 32           JAM  
5365: 07 5F        SLO  $5F
5367: A9 32        LDA  #$32
5369: 07 9D        SLO  $9D
536B: CA           DEX  
536C: 1A           NOP  
536D: 0D 5F E9     ORA  $E95F
5370: CA           DEX  
5371: 0A           ASL  A
5372: BD D2 6E     LDA  $6ED2,X
5375: 0D 5C FC     ORA  $FC5C
5378: 00           BRK  
5379: 00           BRK  
537A: 9D C2 CE     STA  $CEC2,X
537D: 0D 59 FC     ORA  $FC59
5380: 00           BRK  
5381: 00           BRK  
5382: 7F E9 B6     RRA  $B6E9,X
5385: 0D BD 82     ORA  $82BD
5388: 2E 0E 9D     ROL  $9D0E
538B: AA           TAX  
538C: FE 0E 5E     INC  $5E0E,X
538F: FC 00 00     NOP  $0000,X
5392: 5F F1 BA     SRE  $BAF1,X
5395: 0F 9D E2     SLO  $E29D
5398: 82 0F        NOP  #$0F
539A: 5D FC 00     EOR  $00FC,X
539D: 00           BRK  
539E: 5F F1 EE     SRE  $EEF1,X
53A1: 0E 7C FC     ASL  $FC7C
53A4: 00           BRK  
53A5: 00           BRK  
53A6: 9D 8A 4E     STA  $4E8A,X
53A9: 10 5B        BPL  $5406
53AB: FC 00 00     NOP  $0000,X
53AE: 5F F1 3E     SRE  $3EF1,X
53B1: 10 9D        BPL  $5350
53B3: D2           JAM  
53B4: 02           JAM  
53B5: 11 7C        ORA  ($7C),Y
53B7: FC 00 00     NOP  $0000,X
53BA: 5B FC 00     SRE  $00FC,Y
53BD: 00           BRK  
53BE: 5F F9 B2     SRE  $B2F9,X
53C1: 0F 9D DA     SLO  $DA9D
53C4: D2           JAM  
53C5: 0F 5E FC     SLO  $FC5E
53C8: 00           BRK  
53C9: 00           BRK  
53CA: 5F E9 BA     SRE  $BAE9,X
53CD: 0F 9D E2     SLO  $E29D
53D0: 0E 10 7C     ASL  $7C10
53D3: FC 00 00     NOP  $0000,X
53D6: 9D BA FA     STA  $FABA,X
53D9: 11 5F        ORA  ($5F),Y
53DB: A9 4A        LDA  #$4A
53DD: 11 9D        ORA  ($9D),Y
53DF: C2 66        NOP  #$66
53E1: 12           JAM  
53E2: 5D FC 00     EOR  $00FC,X
53E5: 00           BRK  
53E6: 5F A9 A2     SRE  $A2A9,X
53E9: 11 7C        ORA  ($7C),Y
53EB: FC 00 00     NOP  $0000,X
53EE: 9D C2 CE     STA  $CEC2,X
53F1: 12           JAM  
53F2: 5F E1 4A     SRE  $4AE1,X
53F5: 11 9D        ORA  ($9D),Y
53F7: C2 2E        NOP  #$2E
53F9: 13 5E        SLO  ($5E),Y
53FB: FC 00 00     NOP  $0000,X
53FE: 5F F9 C6     SRE  $C6F9,X
5401: 12           JAM  
5402: 9D EA 8E     STA  $8EEA,X
5405: 13 7C        SLO  ($7C),Y
5407: FC 00 00     NOP  $0000,X
540A: 5B F4 00     SRE  $00F4,Y
540D: 00           BRK  
540E: 5F A9 B2     SRE  $B2A9,X
5411: 13 9D        SLO  ($9D),Y
5413: D2           JAM  
5414: 3A           NOP  
5415: 14 5F        NOP  $5F,X
5417: D9 0A 14     CMP  $140A,Y
541A: 9D E2 82     STA  $82E2,X
541D: 14 5F        NOP  $5F,X
541F: FC 00 00     NOP  $0000,X
5422: 5F F9 B2     SRE  $B2F9,X
5425: 0F 9D DA     SLO  $DA9D
5428: B2           JAM  
5429: 14 5C        NOP  $5C,X
542B: FC 00 00     NOP  $0000,X
542E: 9D AA EE     STA  $EEAA,X
5431: 14 5D        NOP  $5D,X
5433: FC 00 00     NOP  $0000,X
5436: 5F F9 32     SRE  $32F9,X
5439: 14 9D        NOP  $9D,X
543B: EA           NOP  
543C: 72           JAM  
543D: 15 5E        ORA  $5E,X
543F: FC 00 00     NOP  $0000,X
5442: 5F E9 BA     SRE  $BAE9,X
5445: 0F 9D D2     SLO  $D29D
5448: 96 15        STX  $15,Y
544A: 5E FC 00     LSR  $00FC,X
544D: 00           BRK  
544E: 5F F9 B2     SRE  $B2F9,X
5451: 0F FE FA     SLO  $FAFE
5454: DE 15 9D     DEC  $9D15,X
5457: CA           DEX  
5458: EE 15 5F     INC  $5F15
545B: C1 B2        CMP  ($B2,X)
545D: 13 5F        SLO  ($5F),Y
545F: FC 00 00     NOP  $0000,X
5462: 9D CA 42     STA  $42CA,X
5465: 16 5F        ASL  $5F,X
5467: D1 B2        CMP  ($B2),Y
5469: 13 7B        SLO  ($7B),Y
546B: F4 00        NOP  $00,X
546D: 00           BRK  
546E: 58           CLI  
546F: F4 00        NOP  $00,X
5471: 00           BRK  
5472: 9D 6A 06     STA  $066A,X
5475: 17 5F        SLO  $5F,X
5477: FC 00 00     NOP  $0000,X
547A: 5F C9 96     SRE  $96C9,X
547D: 16 9D        ASL  $9D,X
547F: D2           JAM  
5480: EA           NOP  
5481: 17 5F        SLO  $5F,X
5483: FC 00 00     NOP  $0000,X
5486: 5F C9 CE     SRE  $CEC9,X
5489: 16 9D        ASL  $9D,X
548B: D2           JAM  
548C: 32           JAM  
548D: 18           CLC  
548E: 7D 9C 00     ADC  $009C,X
5491: 00           BRK  
5492: 5C FC 00     NOP  $00FC,X
5495: 00           BRK  
5496: 9D 9A 8A     STA  $8A9A,X
5499: 18           CLC  
549A: 5E FC 00     LSR  $00FC,X
549D: 00           BRK  
549E: 5F C1 A2     SRE  $A2C1,X
54A1: 11 5F        ORA  ($5F),Y
54A3: F1 7A        SBC  ($7A),Y
54A5: 18           CLC  
54A6: 5F C1 4A     SRE  $4AC1,X
54A9: 11 BD        ORA  ($BD),Y
54AB: 6A           ROR  A
54AC: 26 19        ROL  $19
54AE: 9D 82 0A     STA  $0A82,X
54B1: 1A           NOP  
54B2: 5F FC 00     SRE  $00FC,X
54B5: 00           BRK  
54B6: 5F D1 96     SRE  $96D1,X
54B9: 16 9D        ASL  $9D,X
54BB: D2           JAM  
54BC: CA           DEX  
54BD: 1A           NOP  
54BE: 7B E4 00     RRA  $00E4,Y
54C1: 00           BRK  
54C2: 5D 9C 00     EOR  $009C,X
54C5: 00           BRK  
54C6: 5F D9 0A     SRE  $0AD9,X
54C9: 14 9C        NOP  $9C,X
54CB: DA           NOP  
54CC: 12           JAM  
54CD: 1B 5E FC     SLO  $FC5E,Y
54D0: 00           BRK  
54D1: 00           BRK  
54D2: 5F F9 B2     SRE  $B2F9,X
54D5: 0F 9D FA     SLO  $FA9D
54D8: A2 1B        LDX  #$1B
54DA: 7B FC 00     RRA  $00FC,Y
54DD: 00           BRK  
54DE: 5D 9C 00     EOR  $009C,X
54E1: 00           BRK  
54E2: 5F D9 0A     SRE  $0AD9,X
54E5: 14 9D        NOP  $9D,X
54E7: DA           NOP  
54E8: 12           JAM  
54E9: 1B 5E FC     SLO  $FC5E,Y
54EC: 00           BRK  
54ED: 00           BRK  
54EE: 5F F9 B2     SRE  $B2F9,X
54F1: 0F 9D CA     SLO  $CA9D
54F4: 4E 1B 79     LSR  $791B
54F7: F4 00        NOP  $00,X
54F9: 00           BRK  
54FA: 5A           NOP  
54FB: EC 00 00     CPX  $0000
54FE: 5F D9 0A     SRE  $0AD9,X
5501: 14 9D        NOP  $9D,X
5503: C2 A2        NOP  #$A2
5505: 1D 5F FC     ORA  $FC5F,X
5508: 00           BRK  
5509: 00           BRK  
550A: 5F F9 B2     SRE  $B2F9,X
550D: 0F 9D D2     SLO  $D29D
5510: 02           JAM  
5511: 1E 5B F4     ASL  $F45B,X
5514: 00           BRK  
5515: 00           BRK  
5516: 9D EA AE     STA  $AEEA,X
5519: 1B 5B FC     SLO  $FC5B,Y
551C: 00           BRK  
551D: 00           BRK  
551E: 5F F1 EE     SRE  $EEF1,X
5521: 0E 78 FC     ASL  $FC78
5524: 00           BRK  
5525: 00           BRK  
5526: 58           CLI  
5527: F4 00        NOP  $00,X
5529: 00           BRK  
552A: 5F D9 0A     SRE  $0AD9,X
552D: 14 9D        NOP  $9D,X
552F: 9A           TXS  
5530: D2           JAM  
5531: 1B 5E FC     SLO  $FC5E,Y
5534: 00           BRK  
5535: 00           BRK  
5536: 5F F9 B2     SRE  $B2F9,X
5539: 0F 9D FA     SLO  $FA9D
553C: A2 1B        LDX  #$1B
553E: 78           SEI  
553F: FC 00 00     NOP  $0000,X
5542: 5B EC 00     SRE  $00EC,Y
5545: 00           BRK  
5546: 9D EA AE     STA  $AEEA,X
5549: 1B 5B FC     SLO  $FC5B,Y
554C: 00           BRK  
554D: 00           BRK  
554E: 5F D9 4A     SRE  $4AD9,X
5551: 11 9D        ORA  ($9D),Y
5553: 4A           LSR  A
5554: 6E 1C FD     ROR  $FD1C
5557: F2           JAM  
5558: 82 1D        NOP  #$1D
555A: 5B FC 00     SRE  $00FC,Y
555D: 00           BRK  
555E: 5F D9 4A     SRE  $4AD9,X
5561: 11 9D        ORA  ($9D),Y
5563: 4A           LSR  A
5564: 6E 1C FD     ROR  $FD1C
5567: F2           JAM  
5568: 82 1D        NOP  #$1D
556A: 5D 9C 00     EOR  $009C,X
556D: 00           BRK  
556E: 5F D9 4A     SRE  $4AD9,X
5571: 1E 9D 9A     ASL  $9A9D,X
5574: 8A           TXA  
5575: 1E 8D BA     ASL  $BA8D,X
5578: B6 1F        LDX  $1F,Y
557A: 5F C9 4A     SRE  $4AC9,X
557D: 11 5C        ORA  ($5C),Y
557F: FC 00 00     NOP  $0000,X
5582: 5F E9 72     SRE  $72E9,X
5585: 1E 59 EC     ASL  $EC59,X
5588: 00           BRK  
5589: 00           BRK  
558A: 5F E9 72     SRE  $72E9,X
558D: 1E BD EA     ASL  $EABD,X
5590: 4A           LSR  A
5591: 20 5D 9C     JSR  $9C5D
5594: 00           BRK  
5595: 00           BRK  
5596: 5F D9 4A     SRE  $4AD9,X
5599: 1E 9D 9A     ASL  $9A9D,X
559C: 8A           TXA  
559D: 1E 8D AA     ASL  $AA8D,X
55A0: 26 1F        ROL  $1F
55A2: 5B FC 00     SRE  $00FC,Y
55A5: 00           BRK  
55A6: 5F E9 72     SRE  $72E9,X
55A9: 1E 59 EC     ASL  $EC59,X
55AC: 00           BRK  
55AD: 00           BRK  
55AE: 5F E9 72     SRE  $72E9,X
55B1: 1E BD EA     ASL  $EABD,X
55B4: 4A           LSR  A
55B5: 20 5D 9C     JSR  $9C5D
55B8: 00           BRK  
55B9: 00           BRK  
55BA: 5F D9 4A     SRE  $4AD9,X
55BD: 1E 9D 6A     ASL  $6A9D,X
55C0: 16 21        ASL  $21,X
55C2: 5F C9 4A     SRE  $4AC9,X
55C5: 11 5C        ORA  ($5C),Y
55C7: FC 00 00     NOP  $0000,X
55CA: 5F E9 72     SRE  $72E9,X
55CD: 1E 59 EC     ASL  $EC59,X
55D0: 00           BRK  
55D1: 00           BRK  
55D2: 5F E9 72     SRE  $72E9,X
55D5: 1E BD EA     ASL  $EABD,X
55D8: 4A           LSR  A
55D9: 20 5D 9C     JSR  $9C5D
55DC: 00           BRK  
55DD: 00           BRK  
55DE: 5F D9 4A     SRE  $4AD9,X
55E1: 1E 9D B2     ASL  $B29D,X
55E4: 16 21        ASL  $21,X
55E6: 8D AA 26     STA  $26AA
55E9: 1F 5C FC     SLO  $FC5C,X
55EC: 00           BRK  
55ED: 00           BRK  
55EE: 5F E9 72     SRE  $72E9,X
55F1: 1E 59 EC     ASL  $EC59,X
55F4: 00           BRK  
55F5: 00           BRK  
55F6: 5F E9 72     SRE  $72E9,X
55F9: 1E BD EA     ASL  $EABD,X
55FC: 4A           LSR  A
55FD: 20 5C FC     JSR  $FC5C
5600: 00           BRK  
5601: 00           BRK  
5602: 9D C2 9A     STA  $9AC2,X
5605: 21 5F        AND  ($5F,X)
5607: C9 4A        CMP  #$4A
5609: 11 5C        ORA  ($5C),Y
560B: FC 00 00     NOP  $0000,X
560E: 7F E9 72     RRA  $72E9,X
5611: 1E 5C FC     ASL  $FC5C,X
5614: 00           BRK  
5615: 00           BRK  
5616: 9D FA AA     STA  $AAFA,X
5619: 1F 8D C2     SLO  $C28D,X
561C: 4A           LSR  A
561D: 1F 5C FC     SLO  $FC5C,X
5620: 00           BRK  
5621: 00           BRK  
5622: 5F E9 72     SRE  $72E9,X
5625: 1E 7C FC     ASL  $FC7C,X
5628: 00           BRK  
5629: 00           BRK  
562A: 5F 9C 00     SRE  $009C,X
562D: 00           BRK  
562E: 5F E9 72     SRE  $72E9,X
5631: 1E BD EA     ASL  $EABD,X
5634: 4A           LSR  A
5635: 20 5B EC     JSR  $EC5B
5638: 00           BRK  
5639: 00           BRK  
563A: 9D EA AE     STA  $AEEA,X
563D: 1B 5B FC     SLO  $FC5B,Y
5640: 00           BRK  
5641: 00           BRK  
5642: 5F F1 EE     SRE  $EEF1,X
5645: 0E 7C FC     ASL  $FC7C
5648: 00           BRK  
5649: 00           BRK  
564A: 5D 9C 00     EOR  $009C,X
564D: 00           BRK  
564E: 5F D9 22     SRE  $22D9,X
5651: 20 9D 92     JSR  $929D
5654: 6E 20 5C     ROR  $5C20
5657: FC 00 00     NOP  $0000,X
565A: 5F E9 72     SRE  $72E9,X
565D: 1E BD EA     ASL  $EABD,X
5660: 4A           LSR  A
5661: 20 5D 9C     JSR  $9C5D
5664: 00           BRK  
5665: 00           BRK  
5666: 5F F9 B2     SRE  $B2F9,X
5669: 0F 9D EA     SLO  $EA9D
566C: FA           NOP  
566D: 21 5F        AND  ($5F,X)
566F: B1 32        LDA  ($32),Y
5671: 07 9D        SLO  $9D
5673: C2 1E        NOP  #$1E
5675: 22           JAM  
5676: 5F FC 00     SRE  $00FC,X
5679: 00           BRK  
567A: 5F F9 B2     SRE  $B2F9,X
567D: 0F 9D DA     SLO  $DA9D
5680: 7E 22 58     ROR  $5822,X
5683: F4 00        NOP  $00,X
5685: 00           BRK  
5686: 5F E9 72     SRE  $72E9,X
5689: 1E BD EA     ASL  $EABD,X
568C: 4A           LSR  A
568D: 20 5D 9C     JSR  $9C5D
5690: 00           BRK  
5691: 00           BRK  
5692: 5F D1 BA     SRE  $BAD1,X
5695: 22           JAM  
5696: 9D 92 EA     STA  $EA92,X
5699: 22           JAM  
569A: 5B FC 00     SRE  $00FC,Y
569D: 00           BRK  
569E: 5F E9 72     SRE  $72E9,X
56A1: 1E BD EA     ASL  $EABD,X
56A4: 4A           LSR  A
56A5: 20 5D 9C     JSR  $9C5D
56A8: 00           BRK  
56A9: 00           BRK  
56AA: 5F F9 B2     SRE  $B2F9,X
56AD: 0F 9D EA     SLO  $EA9D
56B0: A2 23        LDX  #$23
56B2: 5F B1 32     SRE  $32B1,X
56B5: 07 9D        SLO  $9D
56B7: A2 C6        LDX  #$C6
56B9: 23 5F        RLA  ($5F,X)
56BB: FC 00 00     NOP  $0000,X
56BE: 5F F1 92     SRE  $92F1,X
56C1: 23 9D        RLA  ($9D,X)
56C3: FA           NOP  
56C4: 56 24        LSR  $24,X
56C6: 5A           NOP  
56C7: F4 00        NOP  $00,X
56C9: 00           BRK  
56CA: 5F E9 72     SRE  $72E9,X
56CD: 1E BD EA     ASL  $EABD,X
56D0: 4A           LSR  A
56D1: 20 5B FC     JSR  $FC5B
56D4: 00           BRK  
56D5: 00           BRK  
56D6: 5F E9 CA     SRE  $CAE9,X
56D9: 09 9D        ORA  #$9D
56DB: 9A           TXS  
56DC: 62           JAM  
56DD: 24 5F        BIT  $5F
56DF: FC 00 00     NOP  $0000,X
56E2: 5F C1 4A     SRE  $4AC1,X
56E5: 11 5F        ORA  ($5F),Y
56E7: F1 4A        SBC  ($4A),Y
56E9: 11 9D        ORA  ($9D),Y
56EB: DA           NOP  
56EC: FE 24 5B     INC  $5B24,X
56EF: FC 00 00     NOP  $0000,X
56F2: 5F F1 EE     SRE  $EEF1,X
56F5: 0E 78 F4     ASL  $F478
56F8: 00           BRK  
56F9: 00           BRK  
56FA: 5A           NOP  
56FB: FC 00 00     NOP  $0000,X
56FE: 5F D1 BA     SRE  $BAD1,X
5701: 22           JAM  
5702: 9D B2 52     STA  $52B2,X
5705: 25 5F        AND  $5F
5707: FC 00 00     NOP  $0000,X
570A: 5F E9 3A     SRE  $3AE9,X
570D: 25 5F        AND  $5F
570F: D1 4A        CMP  ($4A),Y
5711: 11 9D        ORA  ($9D),Y
5713: 9A           TXS  
5714: CA           DEX  
5715: 25 5E        AND  $5E
5717: FC 00 00     NOP  $0000,X
571A: FD DA 66     SBC  $66DA,X
571D: 26 7E        ROL  $7E
571F: FC 00 00     NOP  $0000,X
5722: 7C FC 00     NOP  $00FC,X
5725: 00           BRK  
5726: 78           SEI  
5727: FC 00 00     NOP  $0000,X
572A: 78           SEI  
572B: F4 00        NOP  $00,X
572D: 00           BRK  
572E: 7F 0C 00     RRA  $000C,X
5731: 00           BRK  
5732: 4B 39        ALR  #$39
5734: 5C 8D D5     NOP  $D58D,X
5737: 38           SEC  
5738: 8E D3 E3     STX  $E3D3
573B: 38           SEC  
573C: 8E A2 56     STX  $56A2
573F: 4B 54        ALR  #$54
5741: 8A           TXA  
5742: 53 2D        SRE  ($2D),Y
5744: A5 B4        LDA  $B4
5746: AC 95 A4     LDY  $A495
5749: 94 57        STY  $57,X
574B: 6B 69        ARR  #$69
574D: A5 55        LDA  $55
574F: 55 D5        EOR  $D5,X
5751: AA           TAX  
5752: A9 4A        LDA  #$4A
5754: 2B 2E        ANC  #$2E
5756: 4B 6B        ALR  #$6B
5758: 95 56        STA  $56,X
575A: CB 56        SBX  #$56
575C: 2A           ROL  A
575D: B5 56        LDA  $56,X
575F: 55 AC        EOR  $AC,X
5761: 8A           TXA  
5762: AB AA        LAX  #$AA
5764: A4 1A        LDY  $1A
5766: AE 55 B5     LDX  $B555
5769: 5C 97 D6     NOP  $D697,X
576C: AA           TAX  
576D: 4A           LSR  A
576E: 55 55        EOR  $55,X
5770: D5 55        CMP  $55,X
5772: 55 A9        EOR  $A9,X
5774: AA           TAX  
5775: AA           TAX  
5776: 52           JAM  
5777: 55 B5        EOR  $B5,X
5779: D2           JAM  
577A: E9 AA        SBC  #$AA
577C: CA           DEX  
577D: B1 96        LDA  ($96),Y
577F: 56 55        LSR  $55,X
5781: B5 43        LDA  $43,X
5783: 95 AA        STA  $AA,X
5785: A6 6B        LDX  $6B
5787: 55 B5        EOR  $B5,X
5789: 52           JAM  
578A: 8C 77 87     STY  $8777
578D: 77 54        RRA  $54,X
578F: 74 64        NOP  $64,X
5791: 65 98        ADC  $98
5793: C6 C7        DEC  $C7
5795: D9 8C 77     CMP  $778C,Y
5798: 77 77        RRA  $77,X
579A: 45 54        EOR  $54
579C: 66 65        ROR  $65
579E: 77 A9        RRA  $A9,X
57A0: A9 E9        LDA  #$E9
57A2: 8C 88 67     STY  $6788
57A5: 55 34        EOR  $34,X
57A7: 34 44        NOP  $44,X
57A9: 53 76        SRE  ($76),Y
57AB: BB CB FC     LAS  $FCCB,Y
57AE: 8C 79 66     STY  $6679
57B1: 76 34        ROR  $34,X
57B3: 23 44        RLA  ($44,X)
57B5: 64 76        NOP  $76
57B7: BA           TSX  
57B8: CB FD        SBX  #$FD
57BA: 9C 79 75     SHY  $7579,X
57BD: 68           PLA  
57BE: 34 33        NOP  $33,X
57C0: 43 45        SRE  ($45,X)
57C2: 74 DB        NOP  $DB,X
57C4: BC FC 8C     LDY  $8CFC,X
57C7: 77 98        RRA  $98,X
57C9: 58           CLI  
57CA: 33 55        RLA  ($55),Y
57CC: 44 44        NOP  $44
57CE: 95 BC        STA  $BC,X
57D0: 9A           TXS  
57D1: FC 8C A9     NOP  $A98C,X
57D4: 89 67        NOP  #$67
57D6: 66 45        ROR  $45
57D8: 44 54        NOP  $54
57DA: A8           TAY  
57DB: 89 97        NOP  #$97
57DD: EC 8C 78     CPX  $788C
57E0: 87 77        SAX  $77
57E2: 56 44        LSR  $44,X
57E4: 54 76        NOP  $76,X
57E6: 98           TYA  
57E7: 88           DEY  
57E8: A8           TAY  
57E9: EC 8C 88     CPX  $888C
57EC: A9 8A        LDA  #$8A
57EE: 35 33        AND  $33,X
57F0: 54 76        NOP  $76,X
57F2: 88           DEY  
57F3: 77 97        RRA  $97,X
57F5: FD 8C A9     SBC  $A98C,X
57F8: BB 9B 46     LAS  $469B,Y
57FB: 33 64        RLA  ($64),Y
57FD: 77 67        RRA  $67,X
57FF: 76 97        ROR  $97,X
5801: FC 8C A9     NOP  $A98C,X
5804: BA           TSX  
5805: 8A           TXA  
5806: 57 44        SRE  $44,X
5808: 64 77        NOP  $77
580A: 56 65        LSR  $65,X
580C: A7 EC        LAX  $EC
580E: AC BB AA     LDY  $AABB
5811: 78           SEI  
5812: 46 55        LSR  $55
5814: 65 77        ADC  $77
5816: 46 65        LSR  $65
5818: A8           TAY  
5819: FC AC AB     NOP  $ABAC,X
581C: 89 67        NOP  #$67
581E: 55 56        EOR  $56,X
5820: 66 66        ROR  $66
5822: 55 86        EOR  $86,X
5824: B9 EC 9C     LDA  $9CEC,Y
5827: 89 78        NOP  #$78
5829: 77 66        RRA  $66,X
582B: 66 55        ROR  $55
582D: 55 55        EOR  $55,X
582F: 86 CA        STX  $CA
5831: ED 9C 78     SBC  $789C
5834: 67 66        RRA  $66
5836: 66 66        ROR  $66
5838: 55 55        EOR  $55,X
583A: 66 97        ROR  $97
583C: BA           TSX  
583D: DC 9C 89     NOP  $899C,X
5840: 78           SEI  
5841: 77 67        RRA  $67,X
5843: 66 66        ROR  $66
5845: 66 66        ROR  $66
5847: 87 A9        SAX  $A9
5849: CB 8C        SBX  #$8C
584B: 99 89 77     STA  $7789,Y
584E: 66 66        ROR  $66
5850: 66 76        ROR  $76
5852: 77 87        RRA  $87,X
5854: 99 AA 8C     STA  $8CAA,Y
5857: 88           DEY  
5858: 77 67        RRA  $67,X
585A: 66 66        ROR  $66
585C: 66 77        ROR  $77
585E: 88           DEY  
585F: 98           TYA  
5860: 99 A9 8C     STA  $8CA9,Y
5863: 88           DEY  
5864: 77 67        RRA  $67,X
5866: 66 66        ROR  $66
5868: 66 76        ROR  $76
586A: 87 98        SAX  $98
586C: A9 AA        LDA  #$AA
586E: 8C 77 77     STY  $7777
5871: 66 66        ROR  $66
5873: 55 55        EOR  $55,X
5875: 76 87        ROR  $87,X
5877: 98           TYA  
5878: AA           TAX  
5879: BB 8C 88     LAS  $888C,Y
587C: 88           DEY  
587D: 78           SEI  
587E: 56 44        LSR  $44,X
5880: 44 54        NOP  $54
5882: 76 A9        ROR  $A9,X
5884: CB DC        SBX  #$DC
5886: AC 9A 78     LDY  $789A
5889: 67 76        RRA  $76
588B: 67 77        RRA  $77
588D: 55 44        EOR  $44,X
588F: 65 B9        ADC  $B9
5891: FC 9C BB     NOP  $BB9C,X
5894: 8A           TXA  
5895: 57 64        SRE  $64,X
5897: 67 98        RRA  $98
5899: 56 24        LSR  $24,X
589B: 43 C8        SRE  ($C8,X)
589D: FD 7C A8     SBC  $A87C,X
58A0: 99 89 65     STA  $6589,Y
58A3: 57 87        SRE  $87,X
58A5: 55 34        EOR  $34,X
58A7: 54 C9        NOP  $C9,X
58A9: FC 7C 98     NOP  $987C,X
58AC: 99 69 75     STA  $7569,Y
58AF: 57 87        SRE  $87,X
58B1: 45 45        EOR  $45
58B3: 75 CA        ADC  $CA,X
58B5: EB 8C        SBC  #$8C
58B7: 89 88        NOP  #$88
58B9: 87 98        SAX  $98
58BB: 48           PHA  
58BC: 55 84        EOR  $84,X
58BE: 68           PLA  
58BF: 44 96        NOP  $96
58C1: FE 8C AA     INC  $AA8C,X
58C4: 9A           TXS  
58C5: 46 A7        LSR  $A7
58C7: 69 33        ADC  #$33
58C9: 63 79        RRA  ($79,X)
58CB: 56 95        LSR  $95,X
58CD: FD 8C 77     SBC  $778C,X
58D0: 67 56        RRA  $56
58D2: 66 77        ROR  $77
58D4: 66 87        ROR  $87
58D6: 67 97        RRA  $97
58D8: 89 CA        NOP  #$CA
58DA: 8C 77 67     STY  $6777
58DD: 66 66        ROR  $66
58DF: 77 77        RRA  $77,X
58E1: 77 77        RRA  $77,X
58E3: 98           TYA  
58E4: 99 BA 8C     STA  $8CBA,Y
58E7: 78           SEI  
58E8: 67 66        RRA  $66
58EA: 66 77        ROR  $77
58EC: 77 77        RRA  $77,X
58EE: 77 98        RRA  $98,X
58F0: 99 BA 8C     STA  $8CBA,Y
58F3: 77 77        RRA  $77,X
58F5: 66 66        ROR  $66
58F7: 77 77        RRA  $77,X
58F9: 77 78        RRA  $78,X
58FB: 98           TYA  
58FC: 99 A9 8C     STA  $8CA9,Y
58FF: 78           SEI  
5900: 87 67        SAX  $67
5902: 76 77        ROR  $77,X
5904: 77 77        RRA  $77,X
5906: 77 88        RRA  $88,X
5908: 88           DEY  
5909: B9 35 59     LDA  $5935,Y
590C: 54 B3        NOP  $B3,X
590E: B4 56        LDY  $56,X
5910: 2B 4B        ANC  #$4B
5912: 3D A5 B2     AND  $B2A5,X
5915: AC A5 65     LDY  $65A5
5918: 2A           ROL  A
5919: 56 B9        LSR  $B9,X
591B: 69 19        ADC  #$19
591D: C6 71        DEC  $71
591F: 38           SEC  
5920: 1D 7D C3     ORA  $C37D,X
5923: 87 87        SAX  $87
5925: C7 E3        DCP  $E3
5927: 38           SEC  
5928: DC E1 ED     NOP  $EDE1,X
592B: F0 C1        BEQ  $58EE
592D: C7 C3        DCP  $C3
592F: C3 07        DCP  ($07,X)
5931: 3E 07 79     ROL  $7907,X
5934: F8           SED  
5935: C0 03        CPY  #$03
5937: 1F 3E 70     SLO  $703E,X
593A: 8C 88 67     STY  $6788
593D: 45 54        EOR  $54
593F: 55 55        EOR  $55,X
5941: 65 98        ADC  $98
5943: AA           TAX  
5944: AA           TAX  
5945: CB 8C        SBX  #$8C
5947: 78           SEI  
5948: 56 55        LSR  $55,X
594A: 45 33        EOR  $33
594C: 32           JAM  
594D: 65 87        ADC  $87
594F: B9 CB ED     LDA  $EDCB,Y
5952: 9C 78 56     SHY  $5678,X
5955: 45 33        EOR  $33
5957: 33 33        RLA  ($33),Y
5959: 75 98        ADC  $98,X
595B: BA           TSX  
595C: CB ED        SBX  #$ED
595E: 8C 78 66     STY  $6678
5961: 45 23        EOR  $23
5963: 22           JAM  
5964: 53 76        SRE  ($76),Y
5966: 98           TYA  
5967: AA           TAX  
5968: CB ED        SBX  #$ED
596A: 7C 77 77     NOP  $7777,X
596D: 56 34        LSR  $34,X
596F: 43 64        SRE  ($64,X)
5971: 87 88        SAX  $88
5973: 98           TYA  
5974: A9 DC        LDA  #$DC
5976: 7C 77 77     NOP  $7777,X
5979: 56 44        LSR  $44,X
597B: 44 65        NOP  $65
597D: 87 88        SAX  $88
597F: 88           DEY  
5980: A9 CB        LDA  #$CB
5982: 7C 77 67     NOP  $6777,X
5985: 56 44        LSR  $44,X
5987: 54 76        NOP  $76,X
5989: 88           DEY  
598A: 88           DEY  
598B: 88           DEY  
598C: A9 CB        LDA  #$CB
598E: 8C 78 67     STY  $6778
5991: 56 55        LSR  $55,X
5993: 66 77        ROR  $77
5995: 88           DEY  
5996: 78           SEI  
5997: 88           DEY  
5998: 99 BA 8C     STA  $8CBA,Y
599B: 78           SEI  
599C: 66 55        ROR  $55
599E: 65 76        ADC  $76
59A0: 77 77        RRA  $77,X
59A2: 77 88        RRA  $88,X
59A4: A9 AA        LDA  #$AA
59A6: 8C 67 56     STY  $5667
59A9: 55 65        EOR  $65,X
59AB: 66 77        ROR  $77
59AD: 77 87        RRA  $87,X
59AF: 98           TYA  
59B0: AA           TAX  
59B1: BB 8C 77     LAS  $778C,Y
59B4: 56 55        LSR  $55,X
59B6: 55 66        EOR  $66,X
59B8: 66 76        ROR  $76
59BA: 87 98        SAX  $98
59BC: AA           TAX  
59BD: BB 8C 77     LAS  $778C,Y
59C0: 66 66        ROR  $66
59C2: 66 66        ROR  $66
59C4: 77 77        RRA  $77,X
59C6: 77 88        RRA  $88,X
59C8: A9 BA        LDA  #$BA
59CA: 63 B3        RRA  ($B3,X)
59CC: 7C 86 71     NOP  $7186,X
59CF: 38           SEC  
59D0: C6 63        DEC  $63
59D2: E3 3C        ISB  ($3C,X)
59D4: 86 6D        STX  $6D
59D6: F0 70        BEQ  $5A48
59D8: 2C 36 65     BIT  $6536
59DB: 79 74 D1     ADC  $D174,Y
59DE: 99 4C 2C     STA  $2C4C,Y
59E1: 9D 33 9D     STA  $9D33,X
59E4: 9B 3D 6C     SHS  $6C3D,Y
59E7: AC B9 8C     LDY  $8CB9
59EA: 9D 93 1C     STA  $1C93,X
59ED: C7 C5        DCP  $C5
59EF: D8           CLD  
59F0: 99 4C A3     STA  $A34C,Y
59F3: 3B 26 3B     RLA  $3B26,Y
59F6: DD 5A 1A     CMP  $1A5A,X
59F9: 8F 37 56     SAX  $5637
59FC: 1C A7 D1     NOP  $D1A7,X
59FF: 66 AC        ROR  $AC
5A01: 64 73        NOP  $73
5A03: 89 6C        NOP  #$6C
5A05: 4E CB 5D     LSR  $5DCB
5A08: 95 CB        STA  $CB,X
5A0A: 8C 78 77     STY  $7778
5A0D: 88           DEY  
5A0E: 67 66        RRA  $66
5A10: 66 77        ROR  $77
5A12: 88           DEY  
5A13: 87 77        SAX  $77
5A15: D9 8C 78     CMP  $788C,Y
5A18: 76 99        ROR  $99,X
5A1A: 47 54        SRE  $54
5A1C: 77 77        RRA  $77,X
5A1E: 77 87        RRA  $87,X
5A20: 98           TYA  
5A21: DB 8C 77     DCP  $778C,Y
5A24: 87 78        SAX  $78
5A26: 46 43        LSR  $43
5A28: 76 77        ROR  $77,X
5A2A: 66 87        ROR  $87
5A2C: A9 EC        LDA  #$EC
5A2E: 9C 78 76     SHY  $7678,X
5A31: 88           DEY  
5A32: 57 22        SRE  $22,X
5A34: 54 76        NOP  $76,X
5A36: 88           DEY  
5A37: 77 A8        RRA  $A8,X
5A39: FC 9C 89     NOP  $899C,X
5A3C: 57 75        SRE  $75,X
5A3E: 78           SEI  
5A3F: 55 24        EOR  $24,X
5A41: 62           JAM  
5A42: BA           TSX  
5A43: 8A           TXA  
5A44: 86 FC        STX  $FC
5A46: 9C 67 B8     SHY  $B867,X
5A49: 49 51        EOR  #$51
5A4B: 89 35        NOP  #$35
5A4D: 32           JAM  
5A4E: B8           CLV  
5A4F: AB 78        LAX  #$78
5A51: FA           NOP  
5A52: 8C 89 66     STY  $6689
5A55: 89 23        NOP  #$23
5A57: 76 55        ROR  $55,X
5A59: 56 75        LSR  $75,X
5A5B: FC 39 F6     NOP  $F639,X
5A5E: 6C B7 39     JMP  ($39B7)
5A61: 96 26        STX  $26,Y
5A63: 93 19        SHA  ($19),Y
5A65: B1 5B        LDA  ($5B),Y
5A67: A5 AC        LDA  $AC
5A69: CA           DEX  
5A6A: 8C 66 77     STY  $7766
5A6D: 66 45        ROR  $45
5A6F: 65 35        ADC  $35
5A71: A5 58        LDA  $58
5A73: D9 8B E9     CMP  $E98B,Y
5A76: 7C 89 54     NOP  $5489,X
5A79: 77 33        RRA  $33,X
5A7B: 66 56        ROR  $56
5A7D: A4 5A        LDY  $5A
5A7F: D6 7D        DEC  $7D,X
5A81: F5 7C        SBC  $7C,X
5A83: 88           DEY  
5A84: 46 76        LSR  $76
5A86: 46 65        LSR  $65
5A88: 67 84        RRA  $84
5A8A: 7B B6 8C     RRA  $8CB6,Y
5A8D: D7 8C        DCP  $8C,X
5A8F: 76 58        ROR  $58,X
5A91: 74 38        NOP  $38,X
5A93: 83 48        SAX  ($48,X)
5A95: A5 69        LDA  $69
5A97: B8           CLV  
5A98: 8A           TXA  
5A99: C8           INY  
5A9A: 8C 86 58     STY  $5886
5A9D: 74 48        NOP  $48,X
5A9F: 83 49        SAX  ($49,X)
5AA1: A4 5A        LDY  $5A
5AA3: B8           CLV  
5AA4: 8A           TXA  
5AA5: B8           CLV  
5AA6: 7C 77 77     NOP  $7777,X
5AA9: 66 67        ROR  $67
5AAB: 64 68        NOP  $68
5AAD: 85 7A        STA  $7A
5AAF: A7 9A        LAX  $9A
5AB1: B7 7C        LAX  $7C,Y
5AB3: 77 77        RRA  $77,X
5AB5: 66 77        ROR  $77
5AB7: 64 58        NOP  $58
5AB9: 75 79        ADC  $79,X
5ABB: A7 9A        LAX  $9A
5ABD: B8           CLV  
5ABE: 7C 77 77     NOP  $7777,X
5AC1: 77 76        RRA  $76,X
5AC3: 66 77        ROR  $77
5AC5: 76 89        ROR  $89,X
5AC7: A7 9A        LAX  $9A
5AC9: B7 C3        LAX  $C3,Y
5ACB: F1 38        SBC  ($38),Y
5ACD: 66 F9        ROR  $F9
5ACF: 38           SEC  
5AD0: 86 C3        STX  $C3
5AD2: 3D 70 3C     AND  $3C70,X
5AD5: C7 E1        DCP  $E1
5AD7: 30 23        BMI  $5AFC
5AD9: 4B 65        ALR  #$65
5ADB: 18           CLC  
5ADC: 1D CE 63     ORA  $63CE,X
5ADF: 3C 6C 70     NOP  $706C,X
5AE2: 2D 16 3B     AND  $3B16
5AE5: 9F 71 9C     SHA  $9C71,Y
5AE8: E3 66        ISB  ($66,X)
5AEA: 8D 33 1C     STA  $1C33
5AED: 07 63        SLO  $63
5AEF: 1C CB E1     NOP  $E1CB,X
5AF2: 73 34        RRA  ($34),Y
5AF4: 1C 8F C3     NOP  $C38F,X
5AF7: 98           TYA  
5AF8: CD 2A 31     CMP  $312A
5AFB: C7 66        DCP  $66
5AFD: 59 59 64     EOR  $6459,Y
5B00: 32           JAM  
5B01: 74 53        NOP  $53,X
5B03: DA           NOP  
5B04: C8           INY  
5B05: B1 89        LDA  ($89),Y
5B07: 51 71        EOR  ($71),Y
5B09: 2A           ROL  A
5B0A: 8B 65        ANE  #$65
5B0C: C2 C5        NOP  #$C5
5B0E: B1 C3        LDA  ($C3),Y
5B10: 73 D3        RRA  ($D3),Y
5B12: 57 8C        SRE  $8C,X
5B14: 4A           LSR  A
5B15: 4C 6D D7     JMP  $D76D
5B18: 78           SEI  
5B19: 34 3D        NOP  $3D,X
5B1B: C7 1D        DCP  $1D
5B1D: 1E 67 CC     ASL  $CC67,X
5B20: 74 3C        NOP  $3C,X
5B22: CB 79        SBX  #$79
5B24: 6A           ROR  A
5B25: D7 98        DCP  $98,X
5B27: 38           SEC  
5B28: 9C E0 9C     SHY  $9CE0,X
5B2B: 88           DEY  
5B2C: 68           PLA  
5B2D: 76 77        ROR  $77,X
5B2F: 66 66        ROR  $66
5B31: 56 65        LSR  $65,X
5B33: 87 A9        SAX  $A9
5B35: DB 9C 9A     DCP  $9A9C,Y
5B38: 88           DEY  
5B39: 77 67        RRA  $67,X
5B3B: 65 45        ADC  $45
5B3D: 44 54        NOP  $54
5B3F: 86 CA        STX  $CA
5B41: FE 9C 99     INC  $999C,X
5B44: 78           SEI  
5B45: 77 66        RRA  $66,X
5B47: 55 45        EOR  $45,X
5B49: 44 43        NOP  $43
5B4B: 86 DB        STX  $DB
5B4D: FE 8C 88     INC  $888C,X
5B50: 88           DEY  
5B51: 88           DEY  
5B52: 77 56        RRA  $56,X
5B54: 35 32        AND  $32,X
5B56: 54 97        NOP  $97,X
5B58: DB FE 8C     DCP  $8CFE,Y
5B5B: 98           TYA  
5B5C: 89 88        NOP  #$88
5B5E: 77 46        RRA  $46,X
5B60: 34 42        NOP  $42,X
5B62: 54 97        NOP  $97,X
5B64: DB FE 8C     DCP  $8CFE,Y
5B67: 98           TYA  
5B68: 89 88        NOP  #$88
5B6A: 67 56        RRA  $56
5B6C: 34 43        NOP  $43,X
5B6E: 54 97        NOP  $97,X
5B70: CB FE        SBX  #$FE
5B72: 8C 88 88     STY  $8888
5B75: 77 77        RRA  $77,X
5B77: 56 45        LSR  $45,X
5B79: 44 54        NOP  $54
5B7B: 97 CB        SAX  $CB,Y
5B7D: ED 8C 88     SBC  $888C
5B80: 89 88        NOP  #$88
5B82: 78           SEI  
5B83: 67 45        RRA  $45
5B85: 44 54        NOP  $54
5B87: 86 B9        STX  $B9
5B89: ED 9C 89     SBC  $899C
5B8C: 88           DEY  
5B8D: 88           DEY  
5B8E: 77 66        RRA  $66,X
5B90: 55 44        EOR  $44,X
5B92: 55 87        EOR  $87,X
5B94: BA           TSX  
5B95: DC AC AA     NOP  $AAAC,X
5B98: 9A           TXS  
5B99: 78           SEI  
5B9A: 66 56        ROR  $56
5B9C: 65 66        ADC  $66
5B9E: 55 76        EOR  $76,X
5BA0: A9 DC        LDA  #$DC
5BA2: 8C 98 AA     STY  $AA98
5BA5: BB 58 22     LAS  $2258,Y
5BA8: 65 67        ADC  $67
5BAA: 66 66        ROR  $66
5BAC: 97 EC        SAX  $EC,Y
5BAE: AC 78 A9     LDY  $A978
5BB1: 9B 77 56     SHS  $5677,Y
5BB4: 23 63        RLA  ($63,X)
5BB6: AA           TAX  
5BB7: 58           CLI  
5BB8: 85 FC        STA  $FC
5BBA: AC 99 AA     LDY  $AA99
5BBD: 79 76 78     ADC  $7876,Y
5BC0: 24 63        BIT  $63
5BC2: A9 68        LDA  #$68
5BC4: 85 EB        STA  $EB
5BC6: 8C 99 99     STY  $9999
5BC9: 77 77        RRA  $77,X
5BCB: 77 45        RRA  $45,X
5BCD: 54 97        NOP  $97,X
5BCF: 89 87        NOP  #$87
5BD1: CA           DEX  
5BD2: 8C 88 88     STY  $8888
5BD5: 88           DEY  
5BD6: 67 77        RRA  $77
5BD8: 68           PLA  
5BD9: 54 97        NOP  $97,X
5BDB: 89 87        NOP  #$87
5BDD: A9 8C        LDA  #$8C
5BDF: 77 98        RRA  $98,X
5BE1: 78           SEI  
5BE2: 77 78        RRA  $78,X
5BE4: 78           SEI  
5BE5: 66 87        ROR  $87
5BE7: 89 76        NOP  #$76
5BE9: B8           CLV  
5BEA: 6C 98 AA     JMP  ($AA98)
5BED: 9A           TXS  
5BEE: 68           PLA  
5BEF: 66 66        ROR  $66
5BF1: 66 46        ROR  $46
5BF3: 54 A7        NOP  $A7,X
5BF5: FC 5C 75     NOP  $755C,X
5BF8: A8           TAY  
5BF9: BB 8A 66     LAS  $668A,Y
5BFC: 77 87        RRA  $87,X
5BFE: 35 32        AND  $32,X
5C00: A7 FD        LAX  $FD
5C02: 5C 54 98     NOP  $9854,X
5C05: CA           DEX  
5C06: 8B 45        ANE  #$45
5C08: 87 A8        SAX  $A8
5C0A: 36 22        ROL  $22,X
5C0C: 95 FD        STA  $FD,X
5C0E: 5C 45 97     NOP  $9745,X
5C11: B9 9B 47     LDA  $479B,Y
5C14: 97 B8        SAX  $B8,Y
5C16: 49 21        EOR  #$21
5C18: 84 FC        STY  $FC
5C1A: 6C 36 A7     JMP  ($A736)
5C1D: C9 8B        CMP  #$8B
5C1F: 46 97        LSR  $97
5C21: 97 48        SAX  $48,Y
5C23: 31 96        AND  ($96),Y
5C25: FC 7C 56     NOP  $567C,X
5C28: 86 BA        STX  $BA
5C2A: 9B 57 76     SHS  $7657,Y
5C2D: 87 57        SAX  $57
5C2F: 34 95        NOP  $95,X
5C31: FC 7C 66     NOP  $667C,X
5C34: 86 BA        STX  $BA
5C36: 9B 57 75     SHS  $7557,Y
5C39: 87 57        SAX  $57
5C3B: 35 A5        AND  $A5,X
5C3D: FB 6C 56     ISB  $566C,Y
5C40: 86 B9        STX  $B9
5C42: AB 68        LAX  #$68
5C44: 54 75        NOP  $75,X
5C46: 79 47 84     ADC  $8447,Y
5C49: FB 6C 97     ISB  $976C,Y
5C4C: 78           SEI  
5C4D: 86 AA        STX  $AA
5C4F: 7B 55 84     RRA  $8455,Y
5C52: 79 46 84     ADC  $8446,Y
5C55: FB 6C 55     ISB  $556C,Y
5C58: A8           TAY  
5C59: 9B 88 AA     SHS  $AA88,Y
5C5C: 57 43        SRE  $43,X
5C5E: 77 68        RRA  $68,X
5C60: 85 EA        STA  $EA
5C62: 8C 88 98     STY  $9888
5C65: 99 78 76     STA  $7678,Y
5C68: 56 44        LSR  $44,X
5C6A: 56 88        LSR  $88,X
5C6C: A7 EA        LAX  $EA
5C6E: 9C 99 99     SHY  $9999,X
5C71: 89 67        NOP  #$67
5C73: 66 55        ROR  $55
5C75: 55 76        EOR  $76,X
5C77: 88           DEY  
5C78: A7 CA        LAX  $CA
5C7A: 9C 99 99     SHY  $9999,X
5C7D: 89 56        NOP  #$56
5C7F: 65 56        ADC  $56
5C81: 56 65        LSR  $65,X
5C83: A9 79        LDA  #$79
5C85: D9 8C 99     CMP  $998C,Y
5C88: 77 88        RRA  $88,X
5C8A: 46 75        LSR  $75
5C8C: 67 65        RRA  $65
5C8E: 97 89        SAX  $89,Y
5C90: 87 CA        SAX  $CA
5C92: 8C 88 87     STY  $8788
5C95: 67 66        RRA  $66
5C97: 66 66        ROR  $66
5C99: 76 88        ROR  $88,X
5C9B: 88           DEY  
5C9C: 98           TYA  
5C9D: BA           TSX  
5C9E: 8C 78 77     STY  $7778
5CA1: 77 66        RRA  $66,X
5CA3: 66 76        ROR  $76
5CA5: 87 88        SAX  $88
5CA7: 88           DEY  
5CA8: 98           TYA  
5CA9: A9 8C        LDA  #$8C
5CAB: 78           SEI  
5CAC: 87 78        SAX  $78
5CAE: 54 67        NOP  $67,X
5CB0: 56 65        LSR  $65,X
5CB2: 97 9A        SAX  $9A,Y
5CB4: 87 DA        SAX  $DA
5CB6: AC 7A 76     LDY  $767A
5CB9: A9 16        LDA  #$16
5CBB: 41 67        EOR  ($67,X)
5CBD: 53 76        SRE  ($76),Y
5CBF: AA           TAX  
5CC0: A9 FB        LDA  #$FB
5CC2: AC 8B 77     LDY  $778B
5CC5: C9 28        CMP  #$28
5CC7: 52           JAM  
5CC8: 69 52        ADC  #$52
5CCA: 65 AA        ADC  $AA
5CCC: 99 D9 9C     STA  $9CD9,Y
5CCF: AA           TAX  
5CD0: 99 A9 59     STA  $59A9,Y
5CD3: 54 55        NOP  $55,X
5CD5: 44 65        NOP  $65
5CD7: 98           TYA  
5CD8: 99 EB 9C     STA  $9CEB,Y
5CDB: 9A           TXS  
5CDC: 98           TYA  
5CDD: 99 57 65     STA  $6557,Y
5CE0: 56 55        LSR  $55,X
5CE2: 65 98        ADC  $98
5CE4: 99 CA 9C     STA  $9CCA,Y
5CE7: 9A           TXS  
5CE8: 88           DEY  
5CE9: 88           DEY  
5CEA: 67 56        RRA  $56
5CEC: 65 66        ADC  $66
5CEE: 65 99        ADC  $99
5CF0: 88           DEY  
5CF1: B9 8C 99     LDA  $998C,Y
5CF4: 88           DEY  
5CF5: 77 77        RRA  $77,X
5CF7: 56 65        LSR  $65,X
5CF9: 77 66        RRA  $66,X
5CFB: 98           TYA  
5CFC: 89 B9        NOP  #$B9
5CFE: 7C 88 77     NOP  $7788,X
5D01: 77 77        RRA  $77,X
5D03: 67 76        RRA  $76
5D05: 88           DEY  
5D06: 77 98        RRA  $98,X
5D08: 88           DEY  
5D09: A8           TAY  
5D0A: E3 71        ISB  ($71,X)
5D0C: 38           SEC  
5D0D: CE 70 38     DEC  $3870
5D10: 9C E3 71     SHY  $71E3,X
5D13: 0C 17 8E     NOP  $8E17
5D16: 63 B9        RRA  ($B9,X)
5D18: 38           SEC  
5D19: B5 8C        LDA  $8C,X
5D1B: 98           TYA  
5D1C: 99 67 55     STA  $5567,Y
5D1F: 66 45        ROR  $45
5D21: 64 97        NOP  $97
5D23: 99 96 FA     STA  $FA96,Y
5D26: AC AA AA     LDY  $AAAA
5D29: 89 45        NOP  #$45
5D2B: 65 25        ADC  $25
5D2D: 52           JAM  
5D2E: 87 99        SAX  $99
5D30: 87 FB        SAX  $FB
5D32: 8C A9 BB     STY  $BBA9
5D35: AA           TAX  
5D36: 46 85        LSR  $85
5D38: 37 20        RLA  $20,X
5D3A: 76 99        ROR  $99,X
5D3C: 87 FC        SAX  $FC
5D3E: 6C 77 CA     JMP  ($CA77)
5D41: BC 46 85     LDY  $8546,X
5D44: 48           PHA  
5D45: 20 75 A9     JSR  $A975
5D48: 88           DEY  
5D49: FB 7C 77     ISB  $777C,Y
5D4C: 98           TYA  
5D4D: BB 68 97     LAS  $9768,Y
5D50: 36 31        ROL  $31,X
5D52: 86 79        STX  $79
5D54: 86 FC        STX  $FC
5D56: 7C 87 98     NOP  $9887,X
5D59: AA           TAX  
5D5A: 78           SEI  
5D5B: 87 36        SAX  $36
5D5D: 32           JAM  
5D5E: 86 78        STX  $78
5D60: 86 FC        STX  $FC
5D62: 8C 88 77     STY  $7788
5D65: 78           SEI  
5D66: 77 77        RRA  $77,X
5D68: 66 66        ROR  $66
5D6A: 77 77        RRA  $77,X
5D6C: 97 DB        SAX  $DB,Y
5D6E: 8C 99 89     STY  $8999
5D71: 77 66        RRA  $66,X
5D73: 56 44        LSR  $44,X
5D75: 75 88        ADC  $88,X
5D77: 88           DEY  
5D78: A8           TAY  
5D79: DB 8C A9     DCP  $A98C,Y
5D7C: AB 68        LAX  #$68
5D7E: 54 77        NOP  $77,X
5D80: 36 53        ROL  $53,X
5D82: 97 89        SAX  $89,Y
5D84: 88           DEY  
5D85: EB 7C        SBC  #$7C
5D87: 78           SEI  
5D88: 88           DEY  
5D89: 67 64        RRA  $64
5D8B: 67 55        RRA  $55
5D8D: 97 88        SAX  $88,Y
5D8F: 9A           TXS  
5D90: 88           DEY  
5D91: C8           INY  
5D92: 7C 78 78     NOP  $7878,X
5D95: 77 65        RRA  $65,X
5D97: 66 54        ROR  $54
5D99: 98           TYA  
5D9A: 79 B9 88     ADC  $88B9,Y
5D9D: C8           INY  
5D9E: 7C 78 76     NOP  $7678,X
5DA1: 66 76        ROR  $76
5DA3: 67 76        RRA  $76
5DA5: 88           DEY  
5DA6: 77 98        RRA  $98,X
5DA8: 98           TYA  
5DA9: CA           DEX  
5DAA: 7C 77 88     NOP  $8877,X
5DAD: 77 77        RRA  $77,X
5DAF: 77 67        RRA  $67,X
5DB1: 87 88        SAX  $88
5DB3: 99 98 A8     STA  $A898,Y
5DB6: AB 95        LAX  #$95
5DB8: 4E AE 95     LSR  $95AE
5DBB: 5C 29 55     NOP  $5529,X
5DBE: D5 6A        CMP  $6A,X
5DC0: B5 AA        LDA  $AA,X
5DC2: 56 96        LSR  $96,X
5DC4: 57 95        SRE  $95,X
5DC6: AD 56 57     LDA  $5756
5DC9: AA           TAX  
5DCA: 56 AB        LSR  $AB,X
5DCC: DC 2A 9C     NOP  $9C2A,X
5DCF: 9A           TXS  
5DD0: 99 89 77     STA  $7789,Y
5DD3: 45 43        EOR  $43
5DD5: 46 65        LSR  $65
5DD7: A9 A9        LDA  #$A9
5DD9: DA           NOP  
5DDA: 9C CB AB     SHY  $ABCB,X
5DDD: 79 66 44     ADC  $4466,Y
5DE0: 32           JAM  
5DE1: 44 56        NOP  $56
5DE3: B7 AB        LAX  $AB,Y
5DE5: FA           NOP  
5DE6: 9C 99 88     SHY  $8899,X
5DE9: 68           PLA  
5DEA: 66 55        ROR  $55
5DEC: 44 55        NOP  $55
5DEE: 67 B7        RRA  $B7
5DF0: 9C E9 9C     SHY  $9CE9,X
5DF3: 88           DEY  
5DF4: 77 67        RRA  $67,X
5DF6: 55 55        EOR  $55,X
5DF8: 55 65        EOR  $65,X
5DFA: 67 B7        RRA  $B7
5DFC: 9C E9 9C     SHY  $9CE9,X
5DFF: 88           DEY  
5E00: 88           DEY  
5E01: 77 57        RRA  $57,X
5E03: 66 45        ROR  $45
5E05: 75 67        ADC  $67,X
5E07: A8           TAY  
5E08: 9A           TXS  
5E09: BA           TSX  
5E0A: 8C 78 77     STY  $7778
5E0D: 67 66        RRA  $66
5E0F: 55 66        EOR  $66,X
5E11: 75 78        ADC  $78,X
5E13: A8           TAY  
5E14: AA           TAX  
5E15: B9 7C 78     LDA  $787C,Y
5E18: 77 66        RRA  $66,X
5E1A: 67 64        RRA  $64
5E1C: 68           PLA  
5E1D: 84 79        STY  $79
5E1F: A6 8A        LDX  $8A
5E21: C8           INY  
5E22: 7C 78 77     NOP  $7778,X
5E25: 77 77        RRA  $77,X
5E27: 76 78        ROR  $78,X
5E29: 86 79        STX  $79
5E2B: 97 89        SAX  $89,Y
5E2D: A8           TAY  
5E2E: 7C 78 76     NOP  $7678,X
5E31: 67 65        RRA  $65
5E33: 87 67        SAX  $67
5E35: 98           TYA  
5E36: 68           PLA  
5E37: 97 89        SAX  $89,Y
5E39: C9 7C        CMP  #$7C
5E3B: 78           SEI  
5E3C: 66 66        ROR  $66
5E3E: 65 87        ADC  $87
5E40: 67 97        RRA  $97
5E42: 68           PLA  
5E43: 97 9A        SAX  $9A,Y
5E45: DA           NOP  
5E46: 8C BB 8A     STY  $8ABB
5E49: 34 A6        NOP  $A6,X
5E4B: 79 25 51     ADC  $5125,Y
5E4E: 77 87        RRA  $87,X
5E50: 99 FC 8C     STA  $8CFC,Y
5E53: 67 55        RRA  $55
5E55: A7 DC        LAX  $DC
5E57: 6B 22        ARR  #$22
5E59: 52           JAM  
5E5A: 76 68        ROR  $68,X
5E5C: A7 FB        LAX  $FB
5E5E: 8C 45 96     STY  $9645
5E61: BA           TSX  
5E62: 88           DEY  
5E63: 47 87        SRE  $87
5E65: 77 34        RRA  $34,X
5E67: 43 B8        SRE  ($B8,X)
5E69: FD 6C 45     SBC  $456C,X
5E6C: 86 CA        STX  $CA
5E6E: BC 38 53     LDY  $5338,X
5E71: 86 57        STX  $57
5E73: 44 96        NOP  $96
5E75: FD 6C 66     SBC  $666C,X
5E78: 87 A9        SAX  $A9
5E7A: 87 47        SAX  $47
5E7C: 87 77        SAX  $77
5E7E: 45 44        EOR  $44
5E80: B8           CLV  
5E81: FD 7C 66     SBC  $667C,X
5E84: 87 9A        SAX  $9A
5E86: 88           DEY  
5E87: 57 86        SRE  $86,X
5E89: 66 46        ROR  $46
5E8B: 54 B8        NOP  $B8,X
5E8D: FC 7C 78     NOP  $787C,X
5E90: 87 98        SAX  $98
5E92: 89 58        NOP  #$58
5E94: 65 76        ADC  $76
5E96: 67 45        RRA  $45
5E98: 97 FC        SAX  $FC,Y
5E9A: 7C 75 CB     NOP  $CB75,X
5E9D: 6A           ROR  A
5E9E: 53 A7        SRE  ($A7),Y
5EA0: 6A           ROR  A
5EA1: 34 64        NOP  $64,X
5EA3: 88           DEY  
5EA4: 87 FB        SAX  $FB
5EA6: 8C BA 69     STY  $69BA
5EA9: A7 58        LAX  $58
5EAB: 64 67        NOP  $67
5EAD: 55 65        EOR  $65,X
5EAF: 99 76 FB     STA  $FB76,Y
5EB2: 9C A9 79     SHY  $79A9,X
5EB5: 77 77        RRA  $77,X
5EB7: 66 66        ROR  $66
5EB9: 56 55        LSR  $55,X
5EBB: B8           CLV  
5EBC: 79 F9 8C     ADC  $8CF9,Y
5EBF: 78           SEI  
5EC0: 77 66        RRA  $66,X
5EC2: 65 77        ADC  $77
5EC4: 77 78        RRA  $78,X
5EC6: 77 88        RRA  $88,X
5EC8: 98           TYA  
5EC9: BA           TSX  
5ECA: 8C 78 77     STY  $7778
5ECD: 66 66        ROR  $66
5ECF: 77 77        RRA  $77,X
5ED1: 77 77        RRA  $77,X
5ED3: 88           DEY  
5ED4: 98           TYA  
5ED5: A9 8C        LDA  #$8C
5ED7: 77 77        RRA  $77,X
5ED9: 66 66        ROR  $66
5EDB: 77 77        RRA  $77,X
5EDD: 77 78        RRA  $78,X
5EDF: 98           TYA  
5EE0: 99 A9 8C     STA  $8CA9,Y
5EE3: 77 77        RRA  $77,X
5EE5: 67 76        RRA  $76
5EE7: 77 77        RRA  $77,X
5EE9: 78           SEI  
5EEA: 88           DEY  
5EEB: 88           DEY  
5EEC: 98           TYA  
5EED: A9 93        LDA  #$93
5EEF: 8E 79 CC     STX  $CC79
5EF2: F1 CC        SBC  ($CC),Y
5EF4: CE C9 19     DEC  $19C9
5EF7: CF 39 CF     DCP  $CF39
5EFA: 39 9C 99     AND  $999C,Y
5EFD: 99 7C 87     STA  $877C,Y
5F00: 67 77        RRA  $77
5F02: 87 66        SAX  $66
5F04: 78           SEI  
5F05: 87 87        SAX  $87
5F07: 79 99 A7     ADC  $A799,Y
5F0A: 7C 87 56     NOP  $5687,X
5F0D: 77 67        RRA  $67,X
5F0F: 64 79        NOP  $79
5F11: 87 87        SAX  $87
5F13: 99 89 B7     STA  $B789,Y
5F16: 8C 67 66     STY  $6667
5F19: 67 66        RRA  $66
5F1B: 65 67        ADC  $67
5F1D: 77 85        RRA  $85,X
5F1F: AB 78        LAX  #$78
5F21: E8           INX  
5F22: 8C 77 87     STY  $8777
5F25: 67 76        RRA  $76
5F27: 77 77        RRA  $77,X
5F29: 78           SEI  
5F2A: 76 98        ROR  $98,X
5F2C: 88           DEY  
5F2D: B9 8C 78     LDA  $788C,Y
5F30: 77 67        RRA  $67,X
5F32: 76 77        ROR  $77,X
5F34: 87 88        SAX  $88
5F36: 77 88        RRA  $88,X
5F38: 88           DEY  
5F39: A9 8C        LDA  #$8C
5F3B: 87 68        SAX  $68
5F3D: 66 76        ROR  $76
5F3F: 77 77        RRA  $77,X
5F41: 98           TYA  
5F42: 78           SEI  
5F43: 97 78        SAX  $78,Y
5F45: C8           INY  
5F46: 8C C9 4A     STY  $4AC9
5F49: 85 88        STA  $88
5F4B: 66 47        ROR  $47
5F4D: 83 79        SAX  ($79,X)
5F4F: 76 88        ROR  $88,X
5F51: FA           NOP  
5F52: 8C A7 69     STY  $69A7
5F55: 96 AA        STX  $AA,Y
5F57: 68           PLA  
5F58: 26 A2        ROL  $A2
5F5A: 5A           NOP  
5F5B: 24 95        BIT  $95
5F5D: FC 7C A7     NOP  $A77C,X
5F60: 69 95        ADC  #$95
5F62: AA           TAX  
5F63: 89 37        NOP  #$37
5F65: A2 5A        LDX  #$5A
5F67: 34 85        NOP  $85,X
5F69: FB 5C A7     ISB  $A75C,Y
5F6C: 7A           NOP  
5F6D: 76 99        ROR  $99,X
5F6F: A9 27        LDA  #$27
5F71: 92           JAM  
5F72: 6A           ROR  A
5F73: 34 95        NOP  $95,X
5F75: FB 8C AA     ISB  $AA8C,Y
5F78: 66 B8        ROR  $B8
5F7A: 69 65        ADC  #$65
5F7C: 77 55        RRA  $55,X
5F7E: 65 88        ADC  $88
5F80: 87 EA        SAX  $EA
5F82: 8C 78 66     STY  $6678
5F85: 77 67        RRA  $67,X
5F87: 65 77        ADC  $77
5F89: 66 87        ROR  $87
5F8B: 89 98        NOP  #$98
5F8D: AA           TAX  
5F8E: 8C 67 86     STY  $8667
5F91: 78           SEI  
5F92: 55 66        EOR  $66,X
5F94: 76 66        ROR  $66,X
5F96: 75 AA        ADC  $AA,X
5F98: 88           DEY  
5F99: EA           NOP  
5F9A: 9C 68 76     SHY  $7668,X
5F9D: 78           SEI  
5F9E: 55 66        EOR  $66,X
5FA0: 76 56        ROR  $56,X
5FA2: 75 AB        ADC  $AB,X
5FA4: 88           DEY  
5FA5: EA           NOP  
5FA6: 8C 67 76     STY  $7667
5FA9: 78           SEI  
5FAA: 55 76        EOR  $76,X
5FAC: 67 76        RRA  $76
5FAE: 76 9A        ROR  $9A,X
5FB0: 88           DEY  
5FB1: E9 59        SBC  #$59
5FB3: 95 A5        STA  $A5,X
5FB5: A5 A5        LDA  $A5
5FB7: 34 AD        NOP  $AD,X
5FB9: DA           NOP  
5FBA: 31 99        AND  ($99),Y
5FBC: 35 AE        AND  $AE,X
5FBE: 35 29        AND  $29,X
5FC0: 95 B4        STA  $B4,X
5FC2: 73 2B        RRA  ($2B),Y
5FC4: 95 AA        STA  $AA,X
5FC6: 55 AD        EOR  $AD,X
5FC8: D5 A5        CMP  $A5,X
5FCA: 57 69        SRE  $69,X
5FCC: B5 38        LDA  $38,X
5FCE: 94 86        STY  $86,X
5FD0: E7 AD        ISB  $AD
5FD2: 7C 98 BB     NOP  $BB98,X
5FD5: 36 73        ROL  $73,X
5FD7: 59 34 84     EOR  $8434,Y
5FDA: 86 89        STX  $89
5FDC: 99 FA 8C     STA  $8CFA,Y
5FDF: 98           TYA  
5FE0: CC 59 72     CPY  $7259
5FE3: 59 13 62     EOR  $6213,Y
5FE6: 86 9B        STX  $9B
5FE8: 87 FB        SAX  $FB
5FEA: AC 89 98     LDY  $9889
5FED: 78           SEI  
5FEE: B9 49 11     LDA  $1149,Y
5FF1: 73 98        RRA  ($98),Y
5FF3: 7A           NOP  
5FF4: 86 FA        STX  $FA
5FF6: 7C 87 A8     NOP  $A887,X
5FF9: 9A           TXS  
5FFA: 78           SEI  
5FFB: 56 64        LSR  $64,X
5FFD: 98           TYA  
5FFE: 46 45        LSR  $45
6000: A6 FC        LDX  $FC
6002: 7C 98 A9     NOP  $A998,X
6005: 7A           NOP  
6006: 45 54        EOR  $54
6008: 65 97        ADC  $97
600A: 57 67        SRE  $67,X
600C: B8           CLV  
600D: EA           NOP  
600E: 9C 99 78     SHY  $7899,X
6011: 66 86        ROR  $86
6013: 67 44        RRA  $44
6015: 75 88        ADC  $88,X
6017: 89 98        NOP  #$98
6019: CA           DEX  
601A: AC AA 8A     LDY  $8AAA
601D: 66 87        ROR  $87
601F: 58           CLI  
6020: 33 74        RLA  ($74),Y
6022: 88           DEY  
6023: 78           SEI  
6024: 97 DA        SAX  $DA,Y
6026: 9C BA 9A     SHY  $9ABA,X
6029: 67 86        RRA  $86
602B: 58           CLI  
602C: 33 84        RLA  ($84),Y
602E: 79 78 87     ADC  $8778,Y
6031: FA           NOP  
6032: 8C 98 89     STY  $8998
6035: 77 77        RRA  $77,X
6037: 67 55        RRA  $55
6039: 75 98        ADC  $98,X
603B: 78           SEI  
603C: 97 CA        SAX  $CA,Y
603E: 71 38        ADC  ($38),Y
6040: 1E 8F 31     ASL  $318F,X
6043: E7 18        ISB  $18
6045: 77 1B        RRA  $1B,X
6047: 87 B9        SAX  $B9
6049: 91 73        STA  ($73),Y
604B: 8C 63 9C     STY  $9C63
604E: 7C 89 67     NOP  $6789,X
6051: 87 CA        SAX  $CA
6053: 7B 13 62     RRA  $6213,Y
6056: 77 78        RRA  $78,X
6058: 97 FA        SAX  $FA,Y
605A: 8C 88 88     STY  $8888
605D: 78           SEI  
605E: 77 57        RRA  $57,X
6060: 54 86        NOP  $86,X
6062: 78           SEI  
6063: 77 97        RRA  $97,X
6065: FB 7C 77     ISB  $777C,Y
6068: 77 77        RRA  $77,X
606A: 77 67        RRA  $67,X
606C: 77 98        RRA  $98,X
606E: 78           SEI  
606F: 88           DEY  
6070: 88           DEY  
6071: B9 7C 77     LDA  $777C,Y
6074: 77 78        RRA  $78,X
6076: 77 67        RRA  $67,X
6078: 76 88        ROR  $88,X
607A: 88           DEY  
607B: 88           DEY  
607C: 88           DEY  
607D: A9 7C        LDA  #$7C
607F: 77 77        RRA  $77,X
6081: 78           SEI  
6082: 77 66        RRA  $66,X
6084: 66 87        ROR  $87
6086: 88           DEY  
6087: 88           DEY  
6088: 88           DEY  
6089: A9 9C        LDA  #$9C
608B: A9 8A        LDA  #$8A
608D: 77 67        RRA  $67,X
608F: 66 67        ROR  $67
6091: 53 87        SRE  ($87),Y
6093: 68           PLA  
6094: 86 FB        STX  $FB
6096: 9C 87 AA     SHY  $AA87,X
6099: 8A           TXA  
609A: 45 96        EOR  $96
609C: 59 53 66     EOR  $6653,Y
609F: 76 98        ROR  $98,X
60A1: DB 8C A9     DCP  $A98C,Y
60A4: 9A           TXS  
60A5: 78           SEI  
60A6: 66 98        ROR  $98
60A8: 47 53        SRE  $53
60AA: 77 66        RRA  $66,X
60AC: 97 EB        SAX  $EB,Y
60AE: 8C 99 89     STY  $8999
60B1: 88           DEY  
60B2: 87 78        SAX  $78
60B4: 55 65        EOR  $65,X
60B6: 76 67        ROR  $67,X
60B8: 86 EB        STX  $EB
60BA: 8C 99 88     STY  $8899
60BD: 88           DEY  
60BE: 88           DEY  
60BF: 67 55        RRA  $55
60C1: 65 77        ADC  $77
60C3: 66 97        ROR  $97
60C5: DB 9C 89     DCP  $899C,Y
60C8: 88           DEY  
60C9: 88           DEY  
60CA: 78           SEI  
60CB: 56 65        LSR  $65,X
60CD: 66 66        ROR  $66
60CF: 76 97        ROR  $97,X
60D1: CB 9C        SBX  #$9C
60D3: 99 88 88     STA  $8888,Y
60D6: 78           SEI  
60D7: 66 55        ROR  $55
60D9: 65 77        ADC  $77
60DB: 77 97        RRA  $97,X
60DD: DB 9C 9A     DCP  $9A9C,Y
60E0: 78           SEI  
60E1: 76 88        ROR  $88,X
60E3: 67 45        RRA  $45
60E5: 54 87        NOP  $87,X
60E7: 78           SEI  
60E8: 87 EB        SAX  $EB
60EA: 8C BA 8A     STY  $8ABA
60ED: 77 88        RRA  $88,X
60EF: 57 34        SRE  $34,X
60F1: 54 98        NOP  $98,X
60F3: 89 87        NOP  #$87
60F5: CA           DEX  
60F6: 9C 99 89     SHY  $8999,X
60F9: 78           SEI  
60FA: 77 56        RRA  $56,X
60FC: 45 54        EOR  $54
60FE: 87 99        SAX  $99
6100: 98           TYA  
6101: CA           DEX  
6102: 8C 88 77     STY  $7788
6105: 77 66        RRA  $66,X
6107: 66 66        ROR  $66
6109: 66 76        ROR  $76
610B: 99 98 CA     STA  $CA98,Y
610E: 8C 99 89     STY  $8999
6111: 78           SEI  
6112: 55 66        EOR  $66,X
6114: 56 65        LSR  $65,X
6116: 86 99        STX  $99
6118: 88           DEY  
6119: DA           NOP  
611A: 8C 88 78     STY  $7888
611D: 77 77        RRA  $77,X
611F: 77 66        RRA  $66,X
6121: 76 77        ROR  $77,X
6123: 88           DEY  
6124: 88           DEY  
6125: CA           DEX  
6126: 8C 78 87     STY  $8778
6129: 67 65        RRA  $65
612B: 77 77        RRA  $77,X
612D: 88           DEY  
612E: 77 88        RRA  $88,X
6130: 98           TYA  
6131: AA           TAX  
6132: 8C 78 87     STY  $8778
6135: 67 65        RRA  $65
6137: 77 77        RRA  $77,X
6139: 88           DEY  
613A: 77 88        RRA  $88,X
613C: 98           TYA  
613D: AA           TAX  
613E: 7C 77 77     NOP  $7777,X
6141: 67 76        RRA  $76
6143: 77 77        RRA  $77,X
6145: 88           DEY  
6146: 77 88        RRA  $88,X
6148: 99 A9 07     STA  $07A9,Y
614B: 87 E1        SAX  $E1
614D: C3 83        DCP  ($83,X)
614F: C3 F1        DCP  ($F1,X)
6151: 70 C3        BVS  $6116
6153: 17 8E        SLO  $8E,X
6155: 83 C1        SAX  ($C1,X)
6157: F1 99        SBC  ($99),Y
6159: 61 4F        ADC  ($4F,X)
615B: B8           CLV  
615C: F9 98 71     SBC  $7198,Y
615F: 5E 9C 9E     LSR  $9E9C,X
6162: 9B 9A 13     SHS  $139A,Y
6165: 8F E1 E2     SAX  $E2E1
6168: 99 53 C7     STA  $C753,Y
616B: C1 C3        CMP  ($C3,X)
616D: 4C 79 32     JMP  $3279
6170: B3 72        LAX  ($72),Y
6172: 3D 63 26     AND  $2663,X
6175: 87 C1        SAX  $C1
6177: 25 0B        AND  $0B
6179: 9B 89 07     SHS  $0789,Y
617C: 1E 83 65     ASL  $6583,X
617F: 79 4C DC     ADC  $DC4C,Y
6182: 19 99 62     ORA  $6299,Y
6185: E0 25        CPX  #$25
6187: 79 D9 71     ADC  $71D9,Y
618A: C7 C7        DCP  $C7
618C: 71 9A        ADC  ($9A),Y
618E: 33 0F        RLA  ($0F),Y
6190: 79 71 C5     ADC  $C571,Y
6193: 69 4C        ADC  #$4C
6195: 9C 71 70     SHY  $7071,X
6198: 8E C3 CD     STX  $CDC3
619B: 98           TYA  
619C: C5 C3        CMP  $C3
619E: 31 CE        AND  ($CE),Y
61A0: 0F 1F 47     SLO  $471F
61A3: 0B 55        ANC  #$55
61A5: 53 55        SRE  ($55),Y
61A7: AB 72        LAX  #$72
61A9: C8           INY  
61AA: F1 CA        SBC  ($CA),Y
61AC: 92           JAM  
61AD: AA           TAX  
61AE: 56 D5        LSR  $D5,X
61B0: 54 AD        NOP  $AD,X
61B2: A9 5A        LDA  #$5A
61B4: B5 AA        LDA  $AA,X
61B6: 54 55        NOP  $55,X
61B8: 55 D5        EOR  $D5,X
61BA: AB 4A        LAX  #$4A
61BC: AA           TAX  
61BD: 2A           ROL  A
61BE: 55 B5        EOR  $B5,X
61C0: 5A           NOP  
61C1: 55 A9        EOR  $A9,X
61C3: AA           TAX  
61C4: AA           TAX  
61C5: 4A           LSR  A
61C6: 55 D5        EOR  $D5,X
61C8: 4A           LSR  A
61C9: 55 57        EOR  $57,X
61CB: 55 A9        EOR  $A9,X
61CD: AA           TAX  
61CE: 56 A5        LSR  $A5,X
61D0: AA           TAX  
61D1: 56 6B        LSR  $6B,X
61D3: 55 95        EOR  $95,X
61D5: AA           TAX  
61D6: 55 A5        EOR  $A5,X
61D8: AA           TAX  
61D9: 95 55        STA  $55,X
61DB: AD AC AA     LDA  $AAAC
61DE: 25 55        AND  $55
61E0: 95 BA        STA  $BA,X
61E2: 57 AD        SRE  $AD,X
61E4: 4A           LSR  A
61E5: 2B 55        ANC  #$55
61E7: 59 D5 AA     EOR  $AAD5,Y
61EA: 95 5E        STA  $5E,X
61EC: A5 A2        LDA  $A2
61EE: 54 A5        NOP  $A5,X
61F0: 54 AD        NOP  $AD,X
61F2: 53 5A        SRE  ($5A),Y
61F4: D5 AA        CMP  $AA,X
61F6: 54 B8        NOP  $B8,X
61F8: 16 87        ASL  $87,X
61FA: 5C BA 8A     NOP  $8ABA,X
61FD: 66 86        ROR  $86
61FF: 28           PLP  
6200: 81 69        STA  ($69,X)
6202: 43 CC        SRE  ($CC,X)
6204: 87 F8        SAX  $F8
6206: 6C BA 89     JMP  ($89BA)
6209: 67 76        RRA  $76
620B: 38           SEC  
620C: 73 78        RRA  ($78),Y
620E: 54 AB        NOP  $AB,X
6210: 88           DEY  
6211: E8           INX  
6212: 8C A9 8A     STY  $8AA9
6215: 77 67        RRA  $67,X
6217: 56 64        LSR  $64,X
6219: 66 55        ROR  $55
621B: CA           DEX  
621C: 69 E8        ADC  #$E8
621E: 9C AA 89     SHY  $89AA,X
6221: 88           DEY  
6222: 68           PLA  
6223: 45 65        EOR  $65
6225: 66 65        ROR  $65
6227: AA           TAX  
6228: 88           DEY  
6229: D9 9C 99     CMP  $999C,Y
622C: 9A           TXS  
622D: 88           DEY  
622E: 68           PLA  
622F: 44 76        NOP  $76
6231: 45 85        EOR  $85
6233: 9B 66 EA     SHS  $EA66,Y
6236: 9C 99 AA     SHY  $AA99,X
6239: 79 66 66     ADC  $6666,Y
623C: 56 44        LSR  $44,X
623E: 96 8A        STX  $8A,Y
6240: 76 FA        ROR  $FA,X
6242: 9C 99 89     SHY  $8999,X
6245: 77 77        RRA  $77,X
6247: 67 55        RRA  $55
6249: 65 87        ADC  $87
624B: 78           SEI  
624C: 86 DB        STX  $DB
624E: 8C 99 78     STY  $7899
6251: 77 88        RRA  $88,X
6253: 67 55        RRA  $55
6255: 76 77        ROR  $77,X
6257: 77 87        RRA  $87,X
6259: CA           DEX  
625A: 8C 88 88     STY  $8888
625D: 88           DEY  
625E: 77 67        RRA  $67,X
6260: 66 77        ROR  $77
6262: 77 77        RRA  $77,X
6264: 87 BA        SAX  $BA
6266: 8C 99 AA     STY  $AA99
6269: 79 56 54     ADC  $5456,Y
626C: 76 77        ROR  $77,X
626E: 77 77        RRA  $77,X
6270: 98           TYA  
6271: CB 9C        SBX  #$9C
6273: 99 99 89     STA  $8999,Y
6276: 67 55        RRA  $55
6278: 66 76        ROR  $76
627A: 77 66        RRA  $66,X
627C: 97 DB        SAX  $DB,Y
627E: 8C 99 78     STY  $7899
6281: 97 9A        SAX  $9A,Y
6283: 36 64        ROL  $64,X
6285: 87 67        SAX  $67
6287: 55 96        EOR  $96,X
6289: FC 5C C8     NOP  $C85C,X
628C: 8B 55        ANE  #$55
628E: B9 69 55     LDA  $5569,Y
6291: 55 97        EOR  $97,X
6293: 46 84        LSR  $84
6295: FD 8C 78     SBC  $788C,X
6298: 98           TYA  
6299: 9A           TXS  
629A: 45 96        EOR  $96
629C: 79 45 75     ADC  $7545,Y
629F: 88           DEY  
62A0: 87 DA        SAX  $DA
62A2: 8C 78 98     STY  $9878
62A5: 89 56        NOP  #$56
62A7: 86 78        STX  $78
62A9: 55 76        EOR  $76,X
62AB: 88           DEY  
62AC: 87 C9        SAX  $C9
62AE: 8C 88 88     STY  $8888
62B1: 77 66        RRA  $66,X
62B3: 77 77        RRA  $77,X
62B5: 77 77        RRA  $77,X
62B7: 88           DEY  
62B8: 76 D9        ROR  $D9,X
62BA: 8C 88 77     STY  $7788
62BD: 77 76        RRA  $76,X
62BF: 77 77        RRA  $77,X
62C1: 88           DEY  
62C2: 67 87        RRA  $87
62C4: 88           DEY  
62C5: A9 3D        LDA  #$3D
62C7: 7C F0 C3     NOP  $C3F0,X
62CA: 07 0F        SLO  $0F
62CC: 1E 3E 7C     ASL  $7C3E,X
62CF: 88           DEY  
62D0: 67 77        RRA  $77
62D2: 67 76        RRA  $76
62D4: 78           SEI  
62D5: 88           DEY  
62D6: 88           DEY  
62D7: 87 98        SAX  $98
62D9: A9 7C        LDA  #$7C
62DB: 88           DEY  
62DC: 78           SEI  
62DD: 77 66        RRA  $66,X
62DF: 76 77        ROR  $77,X
62E1: 88           DEY  
62E2: 88           DEY  
62E3: 88           DEY  
62E4: 88           DEY  
62E5: A9 8C        LDA  #$8C
62E7: 88           DEY  
62E8: 78           SEI  
62E9: 66 76        ROR  $76
62EB: 77 56        RRA  $56,X
62ED: 97 78        SAX  $78,Y
62EF: 87 98        SAX  $98
62F1: DA           NOP  
62F2: 9C 88 99     SHY  $9988,X
62F5: 9A           TXS  
62F6: 57 54        SRE  $54,X
62F8: 66 77        ROR  $77
62FA: 45 65        EOR  $65
62FC: B9 FC 9C     LDA  $9CFC,Y
62FF: A9 89        LDA  #$89
6301: 77 66        RRA  $66,X
6303: 66 77        ROR  $77
6305: 66 55        ROR  $55
6307: 65 B8        ADC  $B8
6309: FD 8C 88     SBC  $888C,X
630C: 77 67        RRA  $67,X
630E: 66 66        ROR  $66
6310: 66 55        ROR  $55
6312: 55 86        EOR  $86,X
6314: CA           DEX  
6315: ED 8C 77     SBC  $778C
6318: 66 66        ROR  $66
631A: 66 66        ROR  $66
631C: 66 55        ROR  $55
631E: 65 97        ADC  $97
6320: BA           TSX  
6321: DC 8C 77     NOP  $778C,X
6324: 67 66        RRA  $66
6326: 77 77        RRA  $77,X
6328: 67 66        RRA  $66
632A: 76 87        ROR  $87,X
632C: A9 CB        LDA  #$CB
632E: AC 9A 78     LDY  $789A
6331: 66 86        ROR  $86
6333: 68           PLA  
6334: 23 64        RLA  ($64,X)
6336: 87 78        SAX  $78
6338: 97 FC        SAX  $FC,Y
633A: 9C BA AB     SHY  $ABBA,X
633D: 68           PLA  
633E: 65 88        ADC  $88
6340: 15 41        ORA  $41,X
6342: 87 99        SAX  $99
6344: 88           DEY  
6345: FB 6C 87     ISB  $876C,Y
6348: A9 DB        LDA  #$DB
634A: 59 75 26     EOR  $2675,Y
634D: 40           RTI  
634E: A7 8A        LAX  $8A
6350: 76 FB        ROR  $FB,X
6352: 6C B7 79     JMP  ($79B7)
6355: 87 98        SAX  $98
6357: 88           DEY  
6358: 56 64        LSR  $64,X
635A: 66 66        ROR  $66
635C: 96 FC        STX  $FC,Y
635E: 7C 87 88     NOP  $8887,X
6361: 99 78 55     STA  $5578,Y
6364: 44 86        NOP  $86
6366: 88           DEY  
6367: 89 88        NOP  #$88
6369: C9 8C        CMP  #$8C
636B: 77 78        RRA  $78,X
636D: 77 66        RRA  $66,X
636F: 66 77        ROR  $77
6371: 98           TYA  
6372: 78           SEI  
6373: 77 88        RRA  $88,X
6375: B9 8C 87     LDA  $878C,Y
6378: 78           SEI  
6379: 67 65        RRA  $65
637B: 66 77        ROR  $77
637D: 98           TYA  
637E: 78           SEI  
637F: 77 88        RRA  $88,X
6381: BA           TSX  
6382: 8C 88 77     STY  $7788
6385: 67 65        RRA  $65
6387: 66 87        ROR  $87
6389: 99 67 87     STA  $8767,Y
638C: 88           DEY  
638D: BA           TSX  
638E: 9C 9A 78     SHY  $789A,X
6391: A8           TAY  
6392: 79 34 43     ADC  $4334,Y
6395: 65 A8        ADC  $A8
6397: 79 86 FC     ADC  $FC86,Y
639A: 9C BC 68     SHY  $68BC,X
639D: 76 88        ROR  $88,X
639F: 57 34        SRE  $34,X
63A1: 54 B8        NOP  $B8,X
63A3: 7A           NOP  
63A4: 75 FB        ADC  $FB,X
63A6: 8C AA 89     STY  $89AA
63A9: 88           DEY  
63AA: 78           SEI  
63AB: 66 45        ROR  $45
63AD: 43 B8        SRE  ($B8,X)
63AF: 7B 64 FA     RRA  $FA64,Y
63B2: 3D 1E 0E     AND  $0E1E,X
63B5: C7 E1        DCP  $E1
63B7: F1 58        SBC  ($58),Y
63B9: 2C 55 15     BIT  $1555
63BC: 1E A7 E5     ASL  $E5A7,X
63BF: 52           JAM  
63C0: 58           CLI  
63C1: AC F3 54     LDY  $54F3
63C4: BD AA 5A     LDA  $5AAA,X
63C7: AB B5        LAX  #$B5
63C9: 56 AB        LSR  $AB,X
63CB: 2C 55 AB     BIT  $AB55
63CE: 55 5A        EOR  $5A,X
63D0: 55 55        EOR  $55,X
63D2: B7 4A        LAX  $4A,Y
63D4: B5 AA        LDA  $AA,X
63D6: A3 AA        LAX  ($AA,X)
63D8: 54 55        NOP  $55,X
63DA: 69 55        ADC  #$55
63DC: AA           TAX  
63DD: AA           TAX  
63DE: 56 D7        LSR  $D7,X
63E0: 6A           ROR  A
63E1: 55 53        EOR  $53,X
63E3: BD D2 AA     LDA  $AAD2,X
63E6: 5A           NOP  
63E7: 55 2B        EOR  $2B,X
63E9: 4B 57        ALR  #$57
63EB: 55 A9        EOR  $A9,X
63ED: DA           NOP  
63EE: 54 4A        NOP  $4A,X
63F0: A9 2A        LDA  #$2A
63F2: 53 A9        SRE  ($A9),Y
63F4: B5 2A        LDA  $2A,X
63F6: 55 55        EOR  $55,X
63F8: B5 58        LDA  $58,X
63FA: 57 95        SRE  $95,X
63FC: A5 AA        LDA  $AA
63FE: 5A           NOP  
63FF: AD EA 4A     LDA  $4AEA
6402: 4B 4D        ALR  #$4D
6404: 95 AA        STA  $AA,X
6406: D5 E1        CMP  $E1,X
6408: 2A           ROL  A
6409: 1E C9 99     ASL  $99C9,X
640C: 99 9D 73     STA  $739D,Y
640F: E6 99        INC  $99
6411: 99 39 E3     STA  $E339,Y
6414: 99 B3 99     STA  $99B3,Y
6417: D9 CC 9C     CMP  $9CCC,Y
641A: 3D 63 66     AND  $6663,X
641D: 9C 99 CD     SHY  $CD99,X
6420: CC 39 CD     CPY  $CD39
6423: 4C 7C 8C     JMP  $8C7C
6426: 19 98 71     ORA  $7198,Y
6429: CE 7D F0     DEC  $F07D
642C: CC 9C 99     CPY  $999C
642F: F3 CC        ISB  ($CC),Y
6431: 6C D3 C3     JMP  ($C3D3)
6434: C5 A9        CMP  $A9
6436: A5 53        LDA  $53
6438: 4B 49        ALR  #$49
643A: 8C 99 89     STY  $8999
643D: 67 76        RRA  $76
643F: 57 44        SRE  $44,X
6441: 75 76        ADC  $76,X
6443: 87 98        SAX  $98
6445: EC 9C 99     CPX  $999C
6448: AA           TAX  
6449: 79 54 56     ADC  $5654,Y
644C: 34 64        NOP  $64,X
644E: 87 89        SAX  $89
6450: A8           TAY  
6451: EC 9C AA     CPX  $AA9C
6454: 89 88        NOP  #$88
6456: 57 55        SRE  $55,X
6458: 55 65        EOR  $65,X
645A: 76 99        ROR  $99,X
645C: 98           TYA  
645D: EB 7C        SBC  #$7C
645F: B9 79 77     LDA  $7779,Y
6462: 68           PLA  
6463: 45 55        EOR  $55
6465: 66 76        ROR  $76
6467: 99 99 DB     STA  $DB99,Y
646A: 8C 88 88     STY  $8888
646D: 67 66        RRA  $66
646F: 56 55        LSR  $55,X
6471: 66 66        ROR  $66
6473: A8           TAY  
6474: 99 FB 8C     STA  $8CFB,Y
6477: 87 88        SAX  $88
6479: 67 66        RRA  $66
647B: 66 55        ROR  $55
647D: 76 67        ROR  $67,X
647F: 97 9A        SAX  $9A,Y
6481: DA           NOP  
6482: 8C 77 88     STY  $8877
6485: 77 78        RRA  $78,X
6487: 76 67        ROR  $67,X
6489: 76 67        ROR  $67,X
648B: 98           TYA  
648C: 78           SEI  
648D: D8           CLD  
648E: 8C 88 89     STY  $8988
6491: 77 78        RRA  $78,X
6493: 76 67        ROR  $67,X
6495: 66 55        ROR  $55
6497: A8           TAY  
6498: 78           SEI  
6499: E9 9C        SBC  #$9C
649B: 99 89 88     STA  $8889,Y
649E: 78           SEI  
649F: 66 56        ROR  $56
64A1: 55 65        EOR  $65,X
64A3: 98           TYA  
64A4: 88           DEY  
64A5: EA           NOP  
64A6: 9C 89 78     SHY  $7889,X
64A9: 87 57        SAX  $57
64AB: 65 56        ADC  $56
64AD: 54 75        NOP  $75,X
64AF: BA           TSX  
64B0: 89 FB        NOP  #$FB
64B2: 7C B9 48     NOP  $48B9,X
64B5: 84 59        STY  $59
64B7: 53 56        SRE  ($56),Y
64B9: 64 56        NOP  $56
64BB: B8           CLV  
64BC: 9B EA 8C     SHS  $8CEA,Y
64BF: A8           TAY  
64C0: 8B 76        ANE  #$76
64C2: 58           CLI  
64C3: 55 45        EOR  $45,X
64C5: 85 47        STA  $47
64C7: C8           INY  
64C8: 7B F9 9C     RRA  $9CF9,Y
64CB: 88           DEY  
64CC: 78           SEI  
64CD: 77 67        RRA  $67,X
64CF: 77 66        RRA  $66,X
64D1: 77 56        RRA  $56,X
64D3: A7 89        LAX  $89
64D5: DA           NOP  
64D6: 7C 87 78     NOP  $7887,X
64D9: 77 67        RRA  $67,X
64DB: 76 78        ROR  $78,X
64DD: 87 78        SAX  $78
64DF: 76 98        ROR  $98,X
64E1: BA           TSX  
64E2: 8C 87 88     STY  $8887
64E5: 77 67        RRA  $67,X
64E7: 76 77        ROR  $77,X
64E9: 87 67        SAX  $67
64EB: 87 88        SAX  $88
64ED: B9 8C 66     LDA  $668C,Y
64F0: 97 AA        SAX  $AA,Y
64F2: 57 96        SRE  $96,X
64F4: 89 45        NOP  #$45
64F6: 54 99        NOP  $99,X
64F8: 56 FA        LSR  $FA,X
64FA: 8C 78 A8     STY  $A878
64FD: 69 55        ADC  #$55
64FF: 87 77        SAX  $77
6501: 46 64        LSR  $64
6503: 99 87 EB     STA  $EB87,Y
6506: 8C 78 77     STY  $7778
6509: 67 76        RRA  $76
650B: 78           SEI  
650C: 77 77        RRA  $77,X
650E: 77 88        RRA  $88,X
6510: 88           DEY  
6511: B9 8C 88     LDA  $888C,Y
6514: 77 66        RRA  $66,X
6516: 76 77        ROR  $77,X
6518: 77 88        RRA  $88,X
651A: 77 88        RRA  $88,X
651C: 88           DEY  
651D: B9 8C 99     LDA  $998C,Y
6520: 88           DEY  
6521: 67 66        RRA  $66
6523: 88           DEY  
6524: 67 66        RRA  $66
6526: 76 88        ROR  $88,X
6528: 77 DA        RRA  $DA,X
652A: 7C 77 97     NOP  $9777,X
652D: BB 37 B5     LAS  $B537,Y
6530: 8D 22 65     STA  $6522
6533: 88           DEY  
6534: 77 FA        RRA  $FA,X
6536: 5C 98 99     NOP  $9998,X
6539: 88           DEY  
653A: 77 A8        RRA  $A8,X
653C: 69 43        ADC  #$43
653E: 86 68        STX  $68
6540: 75 FB        ADC  $FB,X
6542: 6C 98 79     JMP  ($7998)
6545: 86 A9        STX  $A9
6547: 79 55 75     ADC  $7555,Y
654A: 78           SEI  
654B: 45 85        EOR  $85
654D: FC 7C 77     NOP  $777C,X
6550: 88           DEY  
6551: 99 89 67     STA  $6789,Y
6554: 66 76        ROR  $76
6556: 67 55        RRA  $55
6558: 96 FC        STX  $FC,Y
655A: 8C 88 88     STY  $8888
655D: 78           SEI  
655E: 67 66        RRA  $66
6560: 77 76        RRA  $76,X
6562: 66 76        ROR  $76
6564: A8           TAY  
6565: CB 8C        SBX  #$8C
6567: 78           SEI  
6568: 77 77        RRA  $77,X
656A: 77 77        RRA  $77,X
656C: 77 77        RRA  $77,X
656E: 77 87        RRA  $87,X
6570: 98           TYA  
6571: A9 8C        LDA  #$8C
6573: 78           SEI  
6574: 67 76        RRA  $76
6576: 76 56        ROR  $56,X
6578: 54 76        NOP  $76,X
657A: 79 88 97     ADC  $9788,Y
657D: EA           NOP  
657E: 9C 89 67     SHY  $6789,X
6581: 56 86        LSR  $86,X
6583: 57 44        SRE  $44,X
6585: 75 87        ADC  $87,X
6587: 8A           TXA  
6588: 97 EA        SAX  $EA,Y
658A: 8C 88 77     STY  $7788
658D: 77 77        RRA  $77,X
658F: 66 66        ROR  $66
6591: 87 77        SAX  $77
6593: 88           DEY  
6594: 98           TYA  
6595: B9 8C 78     LDA  $788C,Y
6598: 87 67        SAX  $67
659A: 54 56        NOP  $56,X
659C: 55 75        EOR  $75,X
659E: 87 9B        SAX  $9B
65A0: 87 FA        SAX  $FA
65A2: AC 77 A9     LDY  $A977
65A5: 37 40        RLA  $40,X
65A7: 47 33        SRE  $33
65A9: 95 98        STA  $98,X
65AB: 9C 87 FB     SHY  $FB87,X
65AE: 9C 78 88     SHY  $8878,X
65B1: 46 63        LSR  $63
65B3: 58           CLI  
65B4: 44 96        NOP  $96
65B6: 99 8A 87     STA  $878A,Y
65B9: FA           NOP  
65BA: 8C 77 77     STY  $7777
65BD: 66 66        ROR  $66
65BF: 56 54        LSR  $54,X
65C1: 86 78        STX  $78
65C3: 88           DEY  
65C4: 98           TYA  
65C5: DB 8C 77     DCP  $778C,Y
65C8: 77 67        RRA  $67,X
65CA: 66 56        ROR  $56
65CC: 75 87        ADC  $87,X
65CE: 88           DEY  
65CF: 88           DEY  
65D0: 98           TYA  
65D1: A9 8C        LDA  #$8C
65D3: 77 77        RRA  $77,X
65D5: 67 66        RRA  $66
65D7: 66 76        ROR  $76
65D9: 87 88        SAX  $88
65DB: 88           DEY  
65DC: 98           TYA  
65DD: A9 7C        LDA  #$7C
65DF: 77 88        RRA  $88,X
65E1: 88           DEY  
65E2: 88           DEY  
65E3: 77 77        RRA  $77,X
65E5: 77 66        RRA  $66,X
65E7: 77 77        RRA  $77,X
65E9: 77 87        RRA  $87,X
65EB: 99 99 A9     STA  $A999,Y
65EE: 7C 77 87     NOP  $8777,X
65F1: 78           SEI  
65F2: 77 77        RRA  $77,X
65F4: 76 87        ROR  $87,X
65F6: 88           DEY  
65F7: 88           DEY  
65F8: 98           TYA  
65F9: A9 8C        LDA  #$8C
65FB: 78           SEI  
65FC: 77 77        RRA  $77,X
65FE: 77 56        RRA  $56,X
6600: 75 98        ADC  $98,X
6602: 88           DEY  
6603: 88           DEY  
6604: 88           DEY  
6605: B9 9C 66     LDA  $669C,Y
6608: A8           TAY  
6609: 5A           NOP  
660A: 21 76        AND  ($76,X)
660C: 35 64        AND  $64,X
660E: 77 A9        RRA  $A9,X
6610: AA           TAX  
6611: EB 9C        SBC  #$9C
6613: 9A           TXS  
6614: 66 88        ROR  $88
6616: 36 33        ROL  $33,X
6618: 54 55        NOP  $55,X
661A: 63 EC        RRA  ($EC,X)
661C: 9B FA 9C     SHS  $9CFA,Y
661F: 9A           TXS  
6620: 65 A9        ADC  $A9
6622: 38           SEC  
6623: 42           JAM  
6624: 75 56        ADC  $56,X
6626: 63 EC        RRA  ($EC,X)
6628: 6A           ROR  A
6629: F8           SED  
662A: 9C 79 55     SHY  $5579,X
662D: 97 58        SAX  $58,Y
662F: 53 87        SRE  ($87),Y
6631: 57 64        SRE  $64,X
6633: C9 79        CMP  #$79
6635: EA           NOP  
6636: 8C 77 77     STY  $7777
6639: 77 56        RRA  $56,X
663B: 75 77        ADC  $77,X
663D: 66 87        ROR  $87
663F: A9 97        LDA  #$97
6641: F9 8C 87     SBC  $878C,Y
6644: 78           SEI  
6645: 66 46        ROR  $46
6647: 65 44        ADC  $44
6649: A7 27        LAX  $27
664B: F8           SED  
664C: 6B F7        ARR  #$F7
664E: 8C 87 77     STY  $7787
6651: 67 45        RRA  $45
6653: 54 44        NOP  $44,X
6655: 87 56        SAX  $56
6657: D8           CLD  
6658: 8B F9        ANE  #$F9
665A: 8C 77 88     STY  $8877
665D: 57 43        SRE  $43,X
665F: 55 34        EOR  $34,X
6661: 86 56        STX  $56
6663: C8           INY  
6664: 9C FA 8C     SHY  $8CFA,X
6667: 88           DEY  
6668: 67 55        RRA  $55
666A: 55 45        EOR  $45,X
666C: 54 76        NOP  $76,X
666E: 44 D9        NOP  $D9
6670: 9C FA 8C     SHY  $8CFA,X
6673: 9A           TXS  
6674: 46 65        LSR  $65
6676: 35 43        AND  $43,X
6678: 65 77        ADC  $77
667A: 75 DC        ADC  $DC,X
667C: 8A           TXA  
667D: E9 8C        SBC  #$8C
667F: 78           SEI  
6680: 55 66        EOR  $66,X
6682: 44 65        NOP  $65
6684: 66 76        ROR  $76
6686: 87 BA        SAX  $BA
6688: 89 EA        NOP  #$EA
668A: 7C 77 66     NOP  $6677,X
668D: 66 55        ROR  $55
668F: 75 66        ADC  $66,X
6691: 75 97        ADC  $97,X
6693: 99 B7 DA     STA  $DAB7,Y
6696: 93 79        SHA  ($79),Y
6698: 93 4E        SHA  ($4E),Y
669A: DA           NOP  
669B: 26 59        ROL  $59
669D: 0C 25 99     NOP  $9925
66A0: 49 9A        EOR  #$9A
66A2: C9 96        CMP  #$96
66A4: D5 B6        CMP  $B6,X
66A6: 4B 92        ALR  #$92
66A8: 4C A9 4D     JMP  $4DA9
66AB: 72           JAM  
66AC: A9 AA        LDA  #$AA
66AE: 49 49        EOR  #$49
66B0: 5B 9A 6C     SRE  $6C9A,Y
66B3: 53 B5        SRE  ($B5),Y
66B5: D5 57        CMP  $57,X
66B7: 59 97 34     EOR  $3497,Y
66BA: CD AD D8     CMP  $D8AD
66BD: 12           JAM  
66BE: 4D 65 DA     EOR  $DA65
66C1: 36 6D        ROL  $6D,X
66C3: D5 94        CMP  $94,X
66C5: 6D 73 52     ADC  $5273
66C8: C6 1C        DEC  $1C
66CA: 25 6D        AND  $6D
66CC: 72           JAM  
66CD: 86 3B        STX  $3B
66CF: BA           TSX  
66D0: AA           TAX  
66D1: EA           NOP  
66D2: 54 4D        NOP  $4D,X
66D4: 75 4D        ADC  $4D,X
66D6: 6B AA        ARR  #$AA
66D8: AA           TAX  
66D9: 3A           NOP  
66DA: 55 D5        EOR  $D5,X
66DC: B5 54        LDA  $54,X
66DE: 47 AB        SRE  $AB
66E0: AA           TAX  
66E1: 52           JAM  
66E2: 35 25        AND  $25,X
66E4: 4D 85 B9     EOR  $B985
66E7: 54 59        NOP  $59,X
66E9: A9 25        LDA  #$25
66EB: BB 2B D7     LAS  $D72B,Y
66EE: AB B2        LAX  #$B2
66F0: 92           JAM  
66F1: 14 55        NOP  $55,X
66F3: AD 6A 86     LDA  $866A
66F6: AD 4E AD     LDA  $AD4E
66F9: AA           TAX  
66FA: 55 55        EOR  $55,X
66FC: 55 71        EOR  $71,X
66FE: AB AA        LAX  #$AA
6700: 8A           TXA  
6701: 4A           LSR  A
6702: 95 52        STA  $52,X
6704: 55 55        EOR  $55,X
6706: 8C 77 77     STY  $7777
6709: 67 65        RRA  $65
670B: 68           PLA  
670C: 65 88        ADC  $88
670E: 77 99        RRA  $99,X
6710: 88           DEY  
6711: A9 8C        LDA  #$8C
6713: 67 87        RRA  $87
6715: 57 75        SRE  $75,X
6717: 67 66        RRA  $66
6719: 97 68        SAX  $68,Y
671B: A8           TAY  
671C: 79 C8 8C     ADC  $8CC8,Y
671F: 57 77        SRE  $77,X
6721: 56 65        LSR  $65,X
6723: 56 77        LSR  $77,X
6725: A6 57        LDX  $57
6727: C8           INY  
6728: 6A           ROR  A
6729: E7 8C        ISB  $8C
672B: 67 77        RRA  $77
672D: 67 65        RRA  $65
672F: 67 55        RRA  $55
6731: 97 57        SAX  $57,Y
6733: B7 8A        LAX  $8A,Y
6735: D8           CLD  
6736: 8C 89 77     STY  $7789
6739: 67 55        RRA  $55
673B: 55 65        EOR  $65,X
673D: 87 77        SAX  $77
673F: BA           TSX  
6740: 79 D8 8C     ADC  $8CD8,Y
6743: 77 87        RRA  $87,X
6745: 78           SEI  
6746: 76 77        ROR  $77,X
6748: 77 88        RRA  $88,X
674A: 66 87        ROR  $87
674C: 88           DEY  
674D: B9 8C 77     LDA  $778C,Y
6750: 88           DEY  
6751: 68           PLA  
6752: 76 78        ROR  $78,X
6754: 87 99        SAX  $99
6756: 67 87        RRA  $87
6758: 88           DEY  
6759: A9 8C        LDA  #$8C
675B: 78           SEI  
675C: 87 67        SAX  $67
675E: 76 78        ROR  $78,X
6760: 76 99        ROR  $99,X
6762: 67 87        RRA  $87
6764: 88           DEY  
6765: A9 8C        LDA  #$8C
6767: 77 87        RRA  $87,X
6769: 67 76        RRA  $76
676B: 77 77        RRA  $77,X
676D: 99 67 87     STA  $8767,Y
6770: 88           DEY  
6771: A9 8C        LDA  #$8C
6773: 77 87        RRA  $87,X
6775: 67 76        RRA  $76
6777: 77 87        RRA  $87,X
6779: 89 77        NOP  #$77
677B: 77 88        RRA  $88,X
677D: A9 8C        LDA  #$8C
677F: 77 88        RRA  $88,X
6781: 67 66        RRA  $66
6783: 66 76        ROR  $76
6785: 99 77 77     STA  $7777,Y
6788: 87 C9        SAX  $C9
678A: 9C 78 66     SHY  $6678,X
678D: A8           TAY  
678E: 9A           TXS  
678F: 36 43        ROL  $43,X
6791: 87 77        SAX  $77
6793: 67 97        RRA  $97
6795: EB 7C        SBC  #$7C
6797: 98           TYA  
6798: 79 87 88     ADC  $8887,Y
679B: 57 55        SRE  $55,X
679D: 65 87        ADC  $87
679F: 68           PLA  
67A0: 86 EB        STX  $EB
67A2: 7C 98 79     NOP  $7998,X
67A5: 77 88        RRA  $88,X
67A7: 67 46        RRA  $46
67A9: 64 97        NOP  $97
67AB: 69 85        ADC  #$85
67AD: FB 7C A8     ISB  $A87C,Y
67B0: 79 76 88     ADC  $8876,Y
67B3: 68           PLA  
67B4: 56 64        LSR  $64,X
67B6: 97 69        SAX  $69,Y
67B8: 74 FB        NOP  $FB,X
67BA: 8C 76 A9     STY  $A976
67BD: 68           PLA  
67BE: 75 89        ADC  $89,X
67C0: 36 73        ROL  $73,X
67C2: 99 58 96     STA  $9658,Y
67C5: EB 8C        SBC  #$8C
67C7: 97 8A        SAX  $8A,Y
67C9: 77 66        RRA  $66,X
67CB: 55 67        EOR  $67,X
67CD: 54 A6        NOP  $A6,X
67CF: 8A           TXA  
67D0: 76 FB        ROR  $FB,X
67D2: 8C 97 89     STY  $8997
67D5: 68           PLA  
67D6: 55 54        EOR  $54,X
67D8: 67 44        RRA  $44
67DA: A6 8B        LDX  $8B
67DC: 86 FB        STX  $FB
67DE: 8C 88 77     STY  $7788
67E1: 78           SEI  
67E2: 66 55        ROR  $55
67E4: 66 66        ROR  $66
67E6: 86 9A        STX  $9A
67E8: 88           DEY  
67E9: DA           NOP  
67EA: 9C 67 75     SHY  $7567,X
67ED: 78           SEI  
67EE: 87 45        SAX  $45
67F0: 88           DEY  
67F1: 57 84        SRE  $84,X
67F3: 9B 88 C8     SHS  $C888,Y
67F6: 9C 77 66     SHY  $6677,X
67F9: 9A           TXS  
67FA: 43 66        SRE  ($66,X)
67FC: 68           PLA  
67FD: 74 64        NOP  $64,X
67FF: CE 68 F7     DEC  $F768
6802: AC 5A 84     LDY  $845A
6805: 9C 30 88     SHY  $8830,X
6808: 5A           NOP  
6809: 84 73        STY  $73
680B: 9E 67 F6     SHX  $F667,Y
680E: 8C 79 87     STY  $8779
6811: 89 64        NOP  #$64
6813: 78           SEI  
6814: 67 75        RRA  $75
6816: 85 7B        STA  $7B
6818: 66 F8        ROR  $F8
681A: 8C 88 77     STY  $7788
681D: 67 66        RRA  $66
681F: 78           SEI  
6820: 87 88        SAX  $88
6822: 67 88        RRA  $88
6824: 77 B8        RRA  $B8,X
6826: 8C 77 77     STY  $7777
6829: 67 76        RRA  $76
682B: 77 76        RRA  $76,X
682D: 88           DEY  
682E: 77 88        RRA  $88,X
6830: 88           DEY  
6831: A9 8C        LDA  #$8C
6833: 78           SEI  
6834: 88           DEY  
6835: 78           SEI  
6836: 75 87        ADC  $87,X
6838: 66 75        ROR  $75
683A: 78           SEI  
683B: 88           DEY  
683C: 87 C9        SAX  $C9
683E: 8C 89 97     STY  $9789
6841: 99 45 77     STA  $7745,Y
6844: 56 65        LSR  $65,X
6846: 76 AA        ROR  $AA,X
6848: 67 F9        RRA  $F9
684A: 7C 9A 65     NOP  $659A,X
684D: 99 38 74     STA  $7438,Y
6850: 96 57        STX  $57,Y
6852: 54 DB        NOP  $DB,X
6854: 68           PLA  
6855: F8           SED  
6856: 7C A8 78     NOP  $78A8,X
6859: 77 67        RRA  $67,X
685B: 67 64        RRA  $64
685D: 98           TYA  
685E: 45 CA        EOR  $CA
6860: 69 E7        ADC  #$E7
6862: 8C 87 77     STY  $7787
6865: 78           SEI  
6866: 66 77        ROR  $77
6868: 65 98        ADC  $98
686A: 57 B9        SRE  $B9,X
686C: 78           SEI  
686D: B7 8C        LAX  $8C,Y
686F: 77 77        RRA  $77,X
6871: 77 67        RRA  $67,X
6873: 77 66        RRA  $66,X
6875: 87 67        SAX  $67
6877: 98           TYA  
6878: 79 A7 9D     ADC  $9DA7,Y
687B: 3A           NOP  
687C: 0D C7 62     ORA  $62C7
687F: 69 4E        ADC  #$4E
6881: A6 C3        LDX  $C3
6883: 4C CD 95     JMP  $95CD
6886: E6 34        INC  $34
6888: A9 A3        LDA  #$A3
688A: 7C 77 78     NOP  $7877,X
688D: 77 77        RRA  $77,X
688F: 67 87        RRA  $87
6891: 89 77        NOP  #$77
6893: 98           TYA  
6894: 88           DEY  
6895: A9 7C        LDA  #$7C
6897: 87 78        SAX  $78
6899: 67 77        RRA  $77
689B: 66 76        ROR  $76
689D: 88           DEY  
689E: 77 98        RRA  $98,X
68A0: 88           DEY  
68A1: B9 7C 77     LDA  $777C,Y
68A4: 88           DEY  
68A5: 67 75        RRA  $75
68A7: 77 87        RRA  $87,X
68A9: 89 67        NOP  #$67
68AB: 87 88        SAX  $88
68AD: A9 8C        LDA  #$8C
68AF: AA           TAX  
68B0: 9A           TXS  
68B1: 67 76        RRA  $76
68B3: 46 54        LSR  $54
68B5: 87 77        SAX  $77
68B7: 78           SEI  
68B8: 87 FB        SAX  $FB
68BA: AC 99 98     LDY  $9899
68BD: 79 66 76     ADC  $7666,Y
68C0: 46 44        LSR  $44
68C2: 75 98        ADC  $98,X
68C4: 77 FA        RRA  $FA,X
68C6: 8C A9 99     STY  $99A9
68C9: AA           TAX  
68CA: 46 65        LSR  $65
68CC: 56 55        LSR  $55,X
68CE: 63 CC        RRA  ($CC,X)
68D0: 58           CLI  
68D1: F7 8C        ISB  $8C,X
68D3: DB 6A B8     DCP  $B86A,Y
68D6: 37 63        RLA  $63,X
68D8: 58           CLI  
68D9: 54 75        NOP  $75,X
68DB: AB 68        LAX  #$68
68DD: F8           SED  
68DE: 8C 88 67     STY  $6788
68E1: 77 66        RRA  $66,X
68E3: 77 77        RRA  $77,X
68E5: 87 66        SAX  $66
68E7: 88           DEY  
68E8: 77 D9        RRA  $D9,X
68EA: 8C 78 77     STY  $7778
68ED: 67 75        RRA  $75
68EF: 68           PLA  
68F0: 76 99        ROR  $99,X
68F2: 66 87        ROR  $87
68F4: 88           DEY  
68F5: B9 8C 88     LDA  $888C,Y
68F8: 88           DEY  
68F9: 89 55        NOP  #$55
68FB: 77 67        RRA  $67,X
68FD: 66 53        ROR  $53
68FF: AA           TAX  
6900: 68           PLA  
6901: F9 8C BC     SBC  $BC8C,Y
6904: 67 B9        RRA  $B9
6906: 57 44        SRE  $44,X
6908: 66 66        ROR  $66
690A: 52           JAM  
690B: CC 79 F8     CPY  $F879
690E: 9C 8A 87     SHY  $878A,X
6911: CB 47        SBX  #$47
6913: 44 56        NOP  $56
6915: 66 52        ROR  $52
6917: CC 68 F8     CPY  $F868
691A: 8C 87 98     STY  $9887
691D: 79 44 86     ADC  $8644,Y
6920: 67 66        RRA  $66
6922: 75 AA        ADC  $AA,X
6924: 68           PLA  
6925: D8           CLD  
6926: 8C 88 67     STY  $6788
6929: 77 76        RRA  $76,X
692B: 67 77        RRA  $77
692D: 87 76        SAX  $76
692F: A9 68        LDA  #$68
6931: C8           INY  
6932: 7C 87 68     NOP  $6887,X
6935: 76 67        ROR  $67,X
6937: 66 67        ROR  $67
6939: 87 66        SAX  $66
693B: A9 79        LDA  #$79
693D: D7 7C        DCP  $7C,X
693F: 87 67        SAX  $67
6941: 77 66        RRA  $66,X
6943: 55 67        EOR  $67,X
6945: 86 66        STX  $66
6947: B9 8A C8     LDA  $C88A,Y
694A: 7C 77 77     NOP  $7777,X
694D: 67 66        RRA  $66
694F: 56 66        LSR  $66,X
6951: 87 66        SAX  $66
6953: B9 7A D8     LDA  $D87A,Y
6956: 8C 78 67     STY  $6778
6959: 77 66        RRA  $66,X
695B: 56 65        LSR  $65,X
695D: 78           SEI  
695E: 65 BA        ADC  $BA
6960: 89 C9        NOP  #$C9
6962: 8C 78 77     STY  $7778
6965: 67 55        RRA  $55
6967: 66 56        ROR  $56
6969: 66 86        ROR  $86
696B: AA           TAX  
696C: 89 DA        NOP  #$DA
696E: 8C 88 78     STY  $7888
6971: 67 66        RRA  $66
6973: 56 44        LSR  $44,X
6975: 76 87        ROR  $87,X
6977: 99 99 DB     STA  $DB99,Y
697A: 8C 77 77     STY  $7777
697D: 77 66        RRA  $66,X
697F: 56 55        LSR  $55,X
6981: 77 77        RRA  $77,X
6983: 87 A9        SAX  $A9
6985: DB 7C 87     DCP  $877C,Y
6988: 77 67        RRA  $67,X
698A: 66 66        ROR  $66
698C: 76 88        ROR  $88,X
698E: 67 76        RRA  $76
6990: 98           TYA  
6991: CB 8C        SBX  #$8C
6993: 99 78 56     STA  $5678,Y
6996: 65 76        ADC  $76
6998: 87 78        SAX  $78
699A: 66 76        ROR  $76
699C: 98           TYA  
699D: CB 9C        SBX  #$9C
699F: 99 78 56     STA  $5678,Y
69A2: 55 76        EOR  $76,X
69A4: 88           DEY  
69A5: 88           DEY  
69A6: 67 76        RRA  $76
69A8: 98           TYA  
69A9: BA           TSX  
69AA: 8C 88 78     STY  $7888
69AD: 67 66        RRA  $66
69AF: 66 66        ROR  $66
69B1: 66 66        ROR  $66
69B3: 87 A9        SAX  $A9
69B5: CB 8C        SBX  #$8C
69B7: 78           SEI  
69B8: 67 66        RRA  $66
69BA: 66 66        ROR  $66
69BC: 66 66        ROR  $66
69BE: 66 87        ROR  $87
69C0: BA           TSX  
69C1: DC 8C 78     NOP  $788C,X
69C4: 77 77        RRA  $77,X
69C6: 77 77        RRA  $77,X
69C8: 67 76        RRA  $76
69CA: 66 87        ROR  $87
69CC: A9 BA        LDA  #$BA
69CE: 8C 88 77     STY  $7788
69D1: 77 77        RRA  $77,X
69D3: 77 66        RRA  $66,X
69D5: 66 66        ROR  $66
69D7: 87 A9        SAX  $A9
69D9: CB 8C        SBX  #$8C
69DB: 88           DEY  
69DC: 77 77        RRA  $77,X
69DE: 77 77        RRA  $77,X
69E0: 67 66        RRA  $66
69E2: 66 87        ROR  $87
69E4: A9 BA        LDA  #$BA
69E6: 8C 88 77     STY  $7788
69E9: 77 77        RRA  $77,X
69EB: 77 67        RRA  $67,X
69ED: 66 66        ROR  $66
69EF: 87 99        SAX  $99
69F1: AA           TAX  
69F2: 8C 88 88     STY  $8888
69F5: 77 77        RRA  $77,X
69F7: 77 77        RRA  $77,X
69F9: 77 67        RRA  $67,X
69FB: 87 98        SAX  $98
69FD: A9 8C        LDA  #$8C
69FF: 88           DEY  
6A00: 88           DEY  
6A01: 77 77        RRA  $77,X
6A03: 77 77        RRA  $77,X
6A05: 77 67        RRA  $67,X
6A07: 77 98        RRA  $98,X
6A09: A9 8C        LDA  #$8C
6A0B: 88           DEY  
6A0C: 88           DEY  
6A0D: 77 66        RRA  $66,X
6A0F: 76 77        ROR  $77,X
6A11: 77 77        RRA  $77,X
6A13: 77 98        RRA  $98,X
6A15: AA           TAX  
6A16: 8C 88 88     STY  $8888
6A19: 78           SEI  
6A1A: 66 66        ROR  $66
6A1C: 87 78        SAX  $78
6A1E: 67 76        RRA  $76
6A20: 98           TYA  
6A21: BA           TSX  
6A22: 8C 88 88     STY  $8888
6A25: 78           SEI  
6A26: 66 66        ROR  $66
6A28: 87 88        SAX  $88
6A2A: 67 76        RRA  $76
6A2C: 98           TYA  
6A2D: BA           TSX  
6A2E: 8C 98 99     STY  $9998
6A31: 78           SEI  
6A32: 56 76        LSR  $76,X
6A34: 88           DEY  
6A35: 78           SEI  
6A36: 66 76        ROR  $76
6A38: 98           TYA  
6A39: BA           TSX  
6A3A: 7C 98 99     NOP  $9998,X
6A3D: 78           SEI  
6A3E: 55 75        EOR  $75,X
6A40: 88           DEY  
6A41: 78           SEI  
6A42: 66 76        ROR  $76
6A44: 98           TYA  
6A45: BA           TSX  
6A46: 8C 98 99     STY  $9998
6A49: 89 67        NOP  #$67
6A4B: 55 76        EOR  $76,X
6A4D: 88           DEY  
6A4E: 67 55        RRA  $55
6A50: 96 DB        STX  $DB,Y
6A52: 7C 87 B9     NOP  $B987,X
6A55: 9B 46 53     SHS  $5346,Y
6A58: 87 88        SAX  $88
6A5A: 67 55        RRA  $55
6A5C: 86 EB        STX  $EB
6A5E: 6C 76 A9     JMP  ($A976)
6A61: 9A           TXS  
6A62: 78           SEI  
6A63: 55 96        EOR  $96,X
6A65: 9A           TXS  
6A66: 68           PLA  
6A67: 34 74        NOP  $74,X
6A69: FB 8C 56     ISB  $568C,Y
6A6C: 55 A7        EOR  $A7,X
6A6E: 8A           TXA  
6A6F: 77 87        RRA  $87,X
6A71: BA           TSX  
6A72: 59 11 74     EOR  $7411,Y
6A75: FC 7C 55     NOP  $557C,X
6A78: 44 B7        NOP  $B7
6A7A: 8A           TXA  
6A7B: 88           DEY  
6A7C: 87 BA        SAX  $BA
6A7E: 59 22 74     EOR  $7422,Y
6A81: FC 8C 56     NOP  $568C,X
6A84: 34 96        NOP  $96,X
6A86: AB 88        LAX  #$88
6A88: 77 C9        RRA  $C9,X
6A8A: 6B 12        ARR  #$12
6A8C: 63 FB        RRA  ($FB,X)
6A8E: 7C 67 45     NOP  $4567,X
6A91: 85 AA        STA  $AA
6A93: 99 68 B8     STA  $B868,Y
6A96: 6A           ROR  A
6A97: 23 63        RLA  ($63,X)
6A99: FB 7C 67     ISB  $677C,Y
6A9C: 45 84        EOR  $84
6A9E: AA           TAX  
6A9F: AB 58        LAX  #$58
6AA1: A6 6A        LDX  $6A
6AA3: 23 74        RLA  ($74,X)
6AA5: FB 6C 99     ISB  $996C,Y
6AA8: 45 76        EOR  $76
6AAA: A8           TAY  
6AAB: AB 57        LAX  #$57
6AAD: A7 6A        LAX  $6A
6AAF: 23 74        RLA  ($74,X)
6AB1: FB 5C A8     ISB  $A85C,Y
6AB4: 89 68        NOP  #$68
6AB6: A7 8A        LAX  $8A
6AB8: 34 97        NOP  $97,X
6ABA: 68           PLA  
6ABB: 55 65        EOR  $65,X
6ABD: FB 7C B8     ISB  $B87C,Y
6AC0: 8A           TXA  
6AC1: 78           SEI  
6AC2: 86 68        STX  $68
6AC4: 44 85        NOP  $85
6AC6: 79 86 78     ADC  $7886,Y
6AC9: E9 8C        SBC  #$8C
6ACB: 77 88        RRA  $88,X
6ACD: 78           SEI  
6ACE: 77 67        RRA  $67,X
6AD0: 86 67        STX  $67
6AD2: 86 AA        STX  $AA
6AD4: 67 C8        RRA  $C8
6AD6: 8C 87 9A     STY  $9A87
6AD9: 67 76        RRA  $76
6ADB: 67 76        RRA  $76
6ADD: 57 96        SRE  $96,X
6ADF: 99 67 C9     STA  $C967,Y
6AE2: 8C 98 89     STY  $8998
6AE5: 77 77        RRA  $77,X
6AE7: 67 76        RRA  $76
6AE9: 66 86        ROR  $86
6AEB: 89 66        NOP  #$66
6AED: E9 8C        SBC  #$8C
6AEF: A9 89        LDA  #$89
6AF1: 87 78        SAX  $78
6AF3: 66 66        ROR  $66
6AF5: 66 97        ROR  $97
6AF7: 79 65 D9     ADC  $D965,Y
6AFA: 8C 9A 78     STY  $789A
6AFD: 87 78        SAX  $78
6AFF: 67 66        RRA  $66
6B01: 66 87        ROR  $87
6B03: 78           SEI  
6B04: 76 C9        ROR  $C9,X
6B06: 8C 99 78     STY  $7899
6B09: 87 78        SAX  $78
6B0B: 77 66        RRA  $66,X
6B0D: 66 87        ROR  $87
6B0F: 78           SEI  
6B10: 76 B9        ROR  $B9,X
6B12: 7C 98 68     NOP  $6898,X
6B15: 87 78        SAX  $78
6B17: 77 76        RRA  $76,X
6B19: 78           SEI  
6B1A: 66 98        ROR  $98
6B1C: 77 C9        RRA  $C9,X
6B1E: 7C 88 78     NOP  $7888,X
6B21: 87 89        SAX  $89
6B23: 76 67        ROR  $67,X
6B25: 66 65        ROR  $65
6B27: 98           TYA  
6B28: 77 E9        RRA  $E9,X
6B2A: 8C 88 55     STY  $5588
6B2D: DA           NOP  
6B2E: 7B 65 66     RRA  $6665,Y
6B31: 36 31        ROL  $31,X
6B33: DA           NOP  
6B34: 68           PLA  
6B35: F9 8C 98     SBC  $988C,Y
6B38: 66 CA        ROR  $CA
6B3A: 6A           ROR  A
6B3B: 65 66        ADC  $66
6B3D: 46 42        LSR  $42
6B3F: CA           DEX  
6B40: 69 F9        ADC  #$F9
6B42: AC 89 67     LDY  $6789
6B45: 98           TYA  
6B46: 48           PHA  
6B47: 63 67        RRA  ($67,X)
6B49: 56 54        LSR  $54,X
6B4B: B9 7A F9     LDA  $F97A,Y
6B4E: 7C A7 59     NOP  $59A7,X
6B51: 84 49        STY  $49
6B53: 62           JAM  
6B54: 58           CLI  
6B55: 74 67        NOP  $67,X
6B57: B9 8A F8     LDA  $F88A,Y
6B5A: 7C B8 6C     NOP  $6CB8,X
6B5D: 94 4A        STY  $4A,X
6B5F: 63 57        RRA  ($57,X)
6B61: 73 59        RRA  ($59),Y
6B63: B7 8A        LAX  $8A,Y
6B65: E8           INX  
6B66: 9C 87 99     SHY  $9987,X
6B69: 88           DEY  
6B6A: 57 56        SRE  $56,X
6B6C: 44 85        NOP  $85
6B6E: 47 D8        SRE  $D8
6B70: 6C E7 8C     JMP  ($8CE7)
6B73: 88           DEY  
6B74: 77 67        RRA  $67,X
6B76: 65 77        ADC  $77
6B78: 66 87        ROR  $87
6B7A: 67 97        RRA  $97
6B7C: 89 C9        NOP  #$C9
6B7E: 8C 88 78     STY  $7888
6B81: 66 55        ROR  $55
6B83: 76 77        ROR  $77,X
6B85: 88           DEY  
6B86: 67 97        RRA  $97
6B88: 89 C9        NOP  #$C9
6B8A: 7C 87 88     NOP  $8887,X
6B8D: 67 66        RRA  $66
6B8F: 76 77        ROR  $77,X
6B91: 88           DEY  
6B92: 67 87        RRA  $87
6B94: 99 B9 7C     STA  $7CB9,Y
6B97: 87 88        SAX  $88
6B99: 77 66        RRA  $66,X
6B9B: 77 77        RRA  $77,X
6B9D: 88           DEY  
6B9E: 67 87        RRA  $87
6BA0: 98           TYA  
6BA1: AA           TAX  
6BA2: 7C 88 78     NOP  $7888,X
6BA5: 77 77        RRA  $77,X
6BA7: 77 67        RRA  $67,X
6BA9: 77 77        RRA  $77,X
6BAB: 88           DEY  
6BAC: 98           TYA  
6BAD: A9 6C        LDA  #$6C
6BAF: 77 96        RRA  $96,X
6BB1: BA           TSX  
6BB2: 7A           NOP  
6BB3: 98           TYA  
6BB4: 67 45        RRA  $45
6BB6: 64 99        NOP  $99
6BB8: 56 F9        LSR  $F9,X
6BBA: 5C 66 B6     NOP  $B666,X
6BBD: BD 78 98     LDA  $9878,X
6BC0: 78           SEI  
6BC1: 14 51        NOP  $51,X
6BC3: AA           TAX  
6BC4: 66 FA        ROR  $FA
6BC6: 6C 88 86     JMP  ($8688)
6BC9: DC 59 A6     NOP  $A659,X
6BCC: 48           PHA  
6BCD: 31 86        AND  ($86),Y
6BCF: 89 65        NOP  #$65
6BD1: FB 8C 88     ISB  $888C,Y
6BD4: 78           SEI  
6BD5: 77 77        RRA  $77,X
6BD7: 77 77        RRA  $77,X
6BD9: 77 66        RRA  $66,X
6BDB: 77 98        RRA  $98,X
6BDD: A9 8C        LDA  #$8C
6BDF: 88           DEY  
6BE0: 78           SEI  
6BE1: 77 77        RRA  $77,X
6BE3: 77 77        RRA  $77,X
6BE5: 76 66        ROR  $66,X
6BE7: 76 98        ROR  $98,X
6BE9: BA           TSX  
6BEA: 8C 88 88     STY  $8888
6BED: 88           DEY  
6BEE: 77 77        RRA  $77,X
6BF0: 67 66        RRA  $66
6BF2: 55 76        EOR  $76,X
6BF4: A8           TAY  
6BF5: CB 8C        SBX  #$8C
6BF7: 88           DEY  
6BF8: 88           DEY  
6BF9: 88           DEY  
6BFA: 77 77        RRA  $77,X
6BFC: 66 66        ROR  $66
6BFE: 55 76        EOR  $76,X
6C00: A9 CB        LDA  #$CB
6C02: 8C 88 88     STY  $8888
6C05: 88           DEY  
6C06: 77 77        RRA  $77,X
6C08: 66 55        ROR  $55
6C0A: 55 76        EOR  $76,X
6C0C: A9 CB        LDA  #$CB
6C0E: 9C 88 78     SHY  $7888,X
6C11: 77 77        RRA  $77,X
6C13: 77 56        RRA  $56,X
6C15: 55 55        EOR  $55,X
6C17: 86 B9        STX  $B9
6C19: CB 8C        SBX  #$8C
6C1B: 88           DEY  
6C1C: 88           DEY  
6C1D: 78           SEI  
6C1E: 77 67        RRA  $67,X
6C20: 56 55        LSR  $55,X
6C22: 65 87        ADC  $87
6C24: BA           TSX  
6C25: CB 8C        SBX  #$8C
6C27: 88           DEY  
6C28: 88           DEY  
6C29: 78           SEI  
6C2A: 77 66        RRA  $66,X
6C2C: 56 55        LSR  $55,X
6C2E: 66 87        ROR  $87
6C30: B9 CB 7C     LDA  $7CCB,Y
6C33: 77 78        RRA  $78,X
6C35: 77 77        RRA  $77,X
6C37: 66 66        ROR  $66
6C39: 65 66        ADC  $66
6C3B: 87 A9        SAX  $A9
6C3D: CB 8C        SBX  #$8C
6C3F: 77 77        RRA  $77,X
6C41: 77 77        RRA  $77,X
6C43: 66 56        ROR  $56
6C45: 65 76        ADC  $76
6C47: 88           DEY  
6C48: A9 BB        LDA  #$BB
6C4A: 8C 77 67     STY  $6777
6C4D: 77 77        RRA  $77,X
6C4F: 67 66        RRA  $66
6C51: 66 76        ROR  $76
6C53: 98           TYA  
6C54: A9 BA        LDA  #$BA
6C56: 8C 77 67     STY  $6777
6C59: 76 77        ROR  $77,X
6C5B: 77 77        RRA  $77,X
6C5D: 76 77        ROR  $77,X
6C5F: 87 99        SAX  $99
6C61: AA           TAX  
6C62: 8C 77 67     STY  $6777
6C65: 66 66        ROR  $66
6C67: 76 77        ROR  $77,X
6C69: 77 77        RRA  $77,X
6C6B: 87 99        SAX  $99
6C6D: C9 8C        CMP  #$8C
6C6F: 78           SEI  
6C70: 66 67        ROR  $67
6C72: 66 66        ROR  $66
6C74: 76 78        ROR  $78,X
6C76: 76 A9        ROR  $A9,X
6C78: 89 A9        NOP  #$A9
6C7A: 8C 77 67     STY  $6777
6C7D: 55 55        EOR  $55,X
6C7F: 66 56        ROR  $56
6C81: 97 67        SAX  $67,Y
6C83: C9 7A        CMP  #$7A
6C85: D8           CLD  
6C86: 8C 78 66     STY  $6678
6C89: 67 55        RRA  $55
6C8B: 76 56        ROR  $56,X
6C8D: 96 68        STX  $68,Y
6C8F: A7 8B        LAX  $8B
6C91: C8           INY  
6C92: 7C 87 67     NOP  $6787,X
6C95: 77 66        RRA  $66,X
6C97: 66 66        ROR  $66
6C99: 87 87        SAX  $87
6C9B: 98           TYA  
6C9C: 99 A9 8C     STA  $8CA9,Y
6C9F: 77 67        RRA  $67,X
6CA1: 76 66        ROR  $66,X
6CA3: 76 66        ROR  $66,X
6CA5: 87 88        SAX  $88
6CA7: 98           TYA  
6CA8: 9A           TXS  
6CA9: A8           TAY  
6CAA: 8C 77 67     STY  $6777
6CAD: 75 56        ADC  $56,X
6CAF: 75 57        ADC  $57,X
6CB1: 86 88        STX  $88
6CB3: 98           TYA  
6CB4: 9A           TXS  
6CB5: B8           CLV  
6CB6: 8C 77 77     STY  $7777
6CB9: 66 66        ROR  $66
6CBB: 66 66        ROR  $66
6CBD: 86 78        STX  $78
6CBF: 97 9A        SAX  $9A,Y
6CC1: B9 8C 88     LDA  $888C,Y
6CC4: 67 77        RRA  $77
6CC6: 57 65        SRE  $65,X
6CC8: 66 66        ROR  $66
6CCA: 77 98        RRA  $98,X
6CCC: A9 CB        LDA  #$CB
6CCE: 8C 88 88     STY  $8888
6CD1: 88           DEY  
6CD2: 67 56        RRA  $56
6CD4: 65 76        ADC  $76
6CD6: 77 77        RRA  $77,X
6CD8: A8           TAY  
6CD9: CB 9C        SBX  #$9C
6CDB: A9 AA        LDA  #$AA
6CDD: 89 56        NOP  #$56
6CDF: 55 65        EOR  $65,X
6CE1: 76 67        ROR  $67,X
6CE3: 76 98        ROR  $98,X
6CE5: CB AC        SBX  #$AC
6CE7: AA           TAX  
6CE8: 89 77        NOP  #$77
6CEA: 66 66        ROR  $66
6CEC: 67 66        RRA  $66
6CEE: 55 76        EOR  $76,X
6CF0: A8           TAY  
6CF1: DC 9C 99     NOP  $999C,X
6CF4: 78           SEI  
6CF5: 77 77        RRA  $77,X
6CF7: 77 66        RRA  $66,X
6CF9: 55 55        EOR  $55,X
6CFB: 86 A9        STX  $A9
6CFD: CB 9C        SBX  #$9C
6CFF: 89 88        NOP  #$88
6D01: 77 77        RRA  $77,X
6D03: 66 56        ROR  $56
6D05: 55 65        EOR  $65,X
6D07: 87 B9        SAX  $B9
6D09: CB 9C        SBX  #$9C
6D0B: 88           DEY  
6D0C: 88           DEY  
6D0D: 88           DEY  
6D0E: 77 66        RRA  $66,X
6D10: 55 55        EOR  $55,X
6D12: 65 87        ADC  $87
6D14: B9 CB 9C     LDA  $9CCB,Y
6D17: 99 88 88     STA  $8888,Y
6D1A: 77 66        RRA  $66,X
6D1C: 56 55        LSR  $55,X
6D1E: 55 86        EOR  $86,X
6D20: B9 CC 9C     LDA  $9CCC,Y
6D23: 99 89 77     STA  $7789,Y
6D26: 76 87        ROR  $87,X
6D28: 78           SEI  
6D29: 56 44        LSR  $44,X
6D2B: 65 A8        ADC  $A8
6D2D: EC 8C A9     CPX  $A98C
6D30: 89 78        NOP  #$78
6D32: 66 87        ROR  $87
6D34: 89 78        NOP  #$78
6D36: 35 43        AND  $43,X
6D38: A7 FC        LAX  $FC
6D3A: 7C 98 99     NOP  $9998,X
6D3D: 89 67        NOP  #$67
6D3F: 87 89        SAX  $89
6D41: 78           SEI  
6D42: 34 43        NOP  $43,X
6D44: A6 FD        LDX  $FD
6D46: 7C 98 9A     NOP  $9A98,X
6D49: 78           SEI  
6D4A: 77 87        RRA  $87,X
6D4C: 99 78 35     STA  $3578,Y
6D4F: 32           JAM  
6D50: A6 FD        LDX  $FD
6D52: 7C 98 99     NOP  $9998,X
6D55: 78           SEI  
6D56: 66 86        ROR  $86
6D58: AA           TAX  
6D59: 89 35        NOP  #$35
6D5B: 33 96        RLA  ($96),Y
6D5D: FC 6C 98     NOP  $986C,X
6D60: 99 89 67     STA  $6789,Y
6D63: 76 89        ROR  $89,X
6D65: 88           DEY  
6D66: 46 33        LSR  $33
6D68: 96 FC        STX  $FC,Y
6D6A: 5C 86 A9     NOP  $A986,X
6D6D: 9A           TXS  
6D6E: 67 66        RRA  $66
6D70: 87 99        SAX  $99
6D72: 57 44        SRE  $44,X
6D74: 86 EB        STX  $EB
6D76: 7C 76 87     NOP  $8776,X
6D79: A9 89        LDA  #$89
6D7B: 66 87        ROR  $87
6D7D: 88           DEY  
6D7E: 67 44        RRA  $44
6D80: 85 EB        STA  $EB
6D82: 9C 77 77     SHY  $7777,X
6D85: 77 77        RRA  $77,X
6D87: 77 77        RRA  $77,X
6D89: A8           TAY  
6D8A: 9A           TXS  
6D8B: 57 65        SRE  $65,X
6D8D: 88           DEY  
6D8E: 67 45        RRA  $45
6D90: 86 DB        STX  $DB
6D92: 7C 88 88     NOP  $8888,X
6D95: 77 87        RRA  $87,X
6D97: 88           DEY  
6D98: 77 87        RRA  $87,X
6D9A: 99 67 66     STA  $6667,Y
6D9D: 87 77        SAX  $77
6D9F: 77 88        RRA  $88,X
6DA1: A9 8C        LDA  #$8C
6DA3: 88           DEY  
6DA4: 77 77        RRA  $77,X
6DA6: 77 77        RRA  $77,X
6DA8: 67 77        RRA  $77
6DAA: 66 76        ROR  $76
6DAC: 98           TYA  
6DAD: BA           TSX  
6DAE: 8C 88 78     STY  $7888
6DB1: 77 77        RRA  $77,X
6DB3: 87 68        SAX  $68
6DB5: 66 55        ROR  $55
6DB7: 75 A8        ADC  $A8,X
6DB9: DB 9C 98     DCP  $989C,Y
6DBC: 78           SEI  
6DBD: 77 77        RRA  $77,X
6DBF: 77 67        RRA  $67,X
6DC1: 55 44        EOR  $44,X
6DC3: 75 A9        ADC  $A9,X
6DC5: EC 9C 88     CPX  $889C
6DC8: 78           SEI  
6DC9: 87 88        SAX  $88
6DCB: 77 57        RRA  $57,X
6DCD: 44 44        NOP  $44
6DCF: 76 B9        ROR  $B9,X
6DD1: DC 9C 88     NOP  $889C,X
6DD4: 78           SEI  
6DD5: 77 87        RRA  $87,X
6DD7: 77 56        RRA  $56,X
6DD9: 55 55        EOR  $55,X
6DDB: 76 A9        ROR  $A9,X
6DDD: CB 8C        SBX  #$8C
6DDF: 88           DEY  
6DE0: 77 77        RRA  $77,X
6DE2: 77 77        RRA  $77,X
6DE4: 66 55        ROR  $55
6DE6: 65 87        ADC  $87
6DE8: B9 CB 8C     LDA  $8CCB,Y
6DEB: 78           SEI  
6DEC: 67 66        RRA  $66
6DEE: 66 76        ROR  $76
6DF0: 66 66        ROR  $66
6DF2: 76 97        ROR  $97,X
6DF4: AA           TAX  
6DF5: CB 8C        SBX  #$8C
6DF7: 77 67        RRA  $67,X
6DF9: 66 66        ROR  $66
6DFB: 66 66        ROR  $66
6DFD: 76 77        ROR  $77,X
6DFF: 87 AA        SAX  $AA
6E01: CB 8C        SBX  #$8C
6E03: 99 78 78     STA  $7878,Y
6E06: 45 76        EOR  $76
6E08: 46 54        LSR  $54
6E0A: 76 A9        ROR  $A9,X
6E0C: 78           SEI  
6E0D: FB 8C B9     ISB  $B98C,Y
6E10: 58           CLI  
6E11: A6 4A        LDX  $4A
6E13: 62           JAM  
6E14: 68           PLA  
6E15: 63 67        RRA  ($67,X)
6E17: BA           TSX  
6E18: 79 F8 9C     ADC  $9CF8,Y
6E1B: 88           DEY  
6E1C: 89 76        NOP  #$76
6E1E: 57 76        SRE  $76,X
6E20: 66 86        ROR  $86
6E22: 26 C7        ROL  $C7
6E24: 7A           NOP  
6E25: F8           SED  
6E26: 8C 88 78     STY  $7888
6E29: 67 66        RRA  $66
6E2B: 76 77        ROR  $77,X
6E2D: 88           DEY  
6E2E: 67 87        RRA  $87
6E30: 88           DEY  
6E31: DA           NOP  
6E32: 7C 87 88     NOP  $8887,X
6E35: 67 66        RRA  $66
6E37: 76 77        ROR  $77,X
6E39: 88           DEY  
6E3A: 67 87        RRA  $87
6E3C: 99 BA 7C     STA  $7CBA,Y
6E3F: 77 78        RRA  $78,X
6E41: 77 66        RRA  $66,X
6E43: 76 77        ROR  $77,X
6E45: 88           DEY  
6E46: 77 88        RRA  $88,X
6E48: 98           TYA  
6E49: A9 6D        LDA  #$6D
6E4B: 2B DB        ANC  #$DB
6E4D: 92           JAM  
6E4E: 48           PHA  
6E4F: 96 D4        STX  $D4,Y
6E51: B4 63        LDY  $63,X
6E53: 73 72        RRA  ($72),Y
6E55: B6 65        LDX  $65,Y
6E57: 59 9F 72     EOR  $729F,Y
6E5A: E5 60        SBC  $60
6E5C: 9C 9E E5     SHY  $E59E,X
6E5F: 3C 4E 73     NOP  $734E,X
6E62: 8B C7        ANE  #$C7
6E64: 33 E6        RLA  ($E6),Y
6E66: 71 0D        ADC  ($0D),Y
6E68: CF C4 1D     DCP  $1DC4
6E6B: 07 3D        SLO  $3D
6E6D: 07 E3        SLO  $E3
6E6F: E0 1C        CPX  #$1C
6E71: 36 53        ROL  $53,X
6E73: 47 93        SRE  $93
6E75: B6 6D        LDX  $6D,Y
6E77: 4B 5A        ALR  #$5A
6E79: 28           PLP  
6E7A: 63 94        RRA  ($94,X)
6E7C: 96 A4        STX  $A4,Y
6E7E: E5 68        SBC  $68
6E80: 5D 56 63     EOR  $6356,X
6E83: 6C C7 4A     JMP  ($4AC7)
6E86: E2 74        NOP  #$74
6E88: 1C CB 8C     NOP  $8CCB,X
6E8B: 88           DEY  
6E8C: 88           DEY  
6E8D: 88           DEY  
6E8E: 67 66        RRA  $66
6E90: 66 76        ROR  $76
6E92: 88           DEY  
6E93: 78           SEI  
6E94: 87 BA        SAX  $BA
6E96: 8C 99 99     STY  $9999
6E99: 88           DEY  
6E9A: 77 56        RRA  $56,X
6E9C: 55 86        EOR  $86,X
6E9E: 88           DEY  
6E9F: 77 98        RRA  $98,X
6EA1: BA           TSX  
6EA2: 8C 99 89     STY  $8999
6EA5: 88           DEY  
6EA6: 78           SEI  
6EA7: 56 65        LSR  $65,X
6EA9: 87 78        SAX  $78
6EAB: 56 96        LSR  $96,X
6EAD: DB 8C 99     DCP  $998C,Y
6EB0: 88           DEY  
6EB1: 88           DEY  
6EB2: 88           DEY  
6EB3: 56 65        LSR  $65,X
6EB5: 87 78        SAX  $78
6EB7: 56 96        LSR  $96,X
6EB9: DB 9C 89     DCP  $899C,Y
6EBC: 88           DEY  
6EBD: 78           SEI  
6EBE: 77 67        RRA  $67,X
6EC0: 56 76        LSR  $76,X
6EC2: 88           DEY  
6EC3: 67 86        RRA  $86
6EC5: DB 8C 88     DCP  $888C,Y
6EC8: 78           SEI  
6EC9: 77 77        RRA  $77,X
6ECB: 66 76        ROR  $76
6ECD: 88           DEY  
6ECE: 77 77        RRA  $77,X
6ED0: 98           TYA  
6ED1: AA           TAX  
6ED2: 8C 88 88     STY  $8888
6ED5: 77 66        RRA  $66,X
6ED7: 66 77        ROR  $77
6ED9: 87 78        SAX  $78
6EDB: 88           DEY  
6EDC: 88           DEY  
6EDD: A9 8C        LDA  #$8C
6EDF: A9 99        LDA  #$99
6EE1: 78           SEI  
6EE2: 67 55        RRA  $55
6EE4: 66 66        ROR  $66
6EE6: 76 98        ROR  $98,X
6EE8: 79 C9 9C     ADC  $9CC9,Y
6EEB: 99 88 77     STA  $7788,Y
6EEE: 77 56        RRA  $56,X
6EF0: 76 66        ROR  $66,X
6EF2: 66 87        ROR  $87
6EF4: 99 C9 8C     STA  $8CC9,Y
6EF7: 99 78 77     STA  $7778,Y
6EFA: 66 66        ROR  $66
6EFC: 67 76        RRA  $76
6EFE: 67 97        RRA  $97
6F00: 9A           TXS  
6F01: CA           DEX  
6F02: 8C 88 78     STY  $7888
6F05: 77 66        RRA  $66,X
6F07: 76 77        ROR  $77,X
6F09: 77 77        RRA  $77,X
6F0B: 87 99        SAX  $99
6F0D: AA           TAX  
6F0E: 8C 88 88     STY  $8888
6F11: 67 66        RRA  $66
6F13: 66 77        ROR  $77
6F15: 88           DEY  
6F16: 78           SEI  
6F17: 87 88        SAX  $88
6F19: A9 8C        LDA  #$8C
6F1B: 88           DEY  
6F1C: 77 77        RRA  $77,X
6F1E: 66 76        ROR  $76
6F20: 77 88        RRA  $88,X
6F22: 77 87        RRA  $87,X
6F24: 98           TYA  
6F25: A9 8C        LDA  #$8C
6F27: 89 88        NOP  #$88
6F29: 67 66        RRA  $66
6F2B: 66 77        ROR  $77
6F2D: 77 66        RRA  $66,X
6F2F: 87 99        SAX  $99
6F31: BA           TSX  
6F32: 8C 88 78     STY  $7888
6F35: 77 66        RRA  $66,X
6F37: 66 77        ROR  $77
6F39: 66 66        ROR  $66
6F3B: 87 A9        SAX  $A9
6F3D: BB 8C 77     LAS  $778C,Y
6F40: 77 77        RRA  $77,X
6F42: 77 77        RRA  $77,X
6F44: 77 77        RRA  $77,X
6F46: 77 87        RRA  $87,X
6F48: 98           TYA  
6F49: AA           TAX  
6F4A: 8C 78 77     STY  $7778
6F4D: 77 77        RRA  $77,X
6F4F: 77 77        RRA  $77,X
6F51: 77 77        RRA  $77,X
6F53: 87 98        SAX  $98
6F55: AA           TAX  
6F56: 8C 99 89     STY  $8999
6F59: 67 66        RRA  $66
6F5B: 66 66        ROR  $66
6F5D: 66 66        ROR  $66
6F5F: 77 A8        RRA  $A8,X
6F61: CB 8C        SBX  #$8C
6F63: 87 AA        SAX  $AA
6F65: 8A           TXA  
6F66: 56 65        LSR  $65,X
6F68: 77 77        RRA  $77,X
6F6A: 56 55        LSR  $55,X
6F6C: A7 EC        LAX  $EC
6F6E: 6C 76 98     JMP  ($9876)
6F71: AA           TAX  
6F72: 58           CLI  
6F73: 65 77        ADC  $77
6F75: 99 36 32     STA  $3236,Y
6F78: A7 FD        LAX  $FD
6F7A: 8C 55 87     STY  $8755
6F7D: CA           DEX  
6F7E: 69 55        ADC  #$55
6F80: 87 A9        SAX  $A9
6F82: 26 31        ROL  $31
6F84: A7 FC        LAX  $FC
6F86: 5C A8 7A     NOP  $7AA8,X
6F89: 76 A8        ROR  $A8,X
6F8B: 9B 25 94     SHS  $9425,Y
6F8E: 7A           NOP  
6F8F: 24 83        BIT  $83
6F91: FD 8C 88     SBC  $888C,X
6F94: 88           DEY  
6F95: 98           TYA  
6F96: 78           SEI  
6F97: 66 66        ROR  $66
6F99: 55 65        EOR  $65,X
6F9B: 98           TYA  
6F9C: 77 EA        RRA  $EA,X
6F9E: 8C 87 78     STY  $7887
6FA1: 66 67        ROR  $67
6FA3: 66 65        ROR  $65
6FA5: 77 66        RRA  $66,X
6FA7: A8           TAY  
6FA8: 79 D9 8C     ADC  $8CD9,Y
6FAB: 77 77        RRA  $77,X
6FAD: 77 77        RRA  $77,X
6FAF: 77 77        RRA  $77,X
6FB1: 77 77        RRA  $77,X
6FB3: 88           DEY  
6FB4: 99 A9 8C     STA  $8CA9,Y
6FB7: 88           DEY  
6FB8: 78           SEI  
6FB9: 77 77        RRA  $77,X
6FBB: 77 77        RRA  $77,X
6FBD: 77 67        RRA  $67,X
6FBF: 76 98        ROR  $98,X
6FC1: B9 8C 88     LDA  $888C,Y
6FC4: 88           DEY  
6FC5: 77 66        RRA  $66,X
6FC7: 66 77        ROR  $77
6FC9: 77 66        RRA  $66,X
6FCB: 87 98        SAX  $98
6FCD: BA           TSX  
6FCE: 8C 88 88     STY  $8888
6FD1: 67 66        RRA  $66
6FD3: 66 76        ROR  $76
6FD5: 77 77        RRA  $77,X
6FD7: 87 99        SAX  $99
6FD9: AA           TAX  
6FDA: 7C 88 88     NOP  $8888,X
6FDD: 67 56        RRA  $56
6FDF: 65 76        ADC  $76
6FE1: 77 77        RRA  $77,X
6FE3: 88           DEY  
6FE4: A9 AA        LDA  #$AA
6FE6: 8C 88 87     STY  $8788
6FE9: 77 67        RRA  $67,X
6FEB: 55 65        EOR  $65,X
6FED: 77 77        RRA  $77,X
6FEF: 77 A9        RRA  $A9,X
6FF1: CB 6C        SBX  #$6C
6FF3: 99 89 87     STA  $8789,Y
6FF6: A9 79        LDA  #$79
6FF8: 35 63        AND  $63,X
6FFA: 78           SEI  
6FFB: 55 96        EOR  $96,X
6FFD: FC 3C 84     NOP  $843C,X
7000: AB 88        LAX  #$88
7002: CA           DEX  
7003: 8A           TXA  
7004: 16 61        ASL  $61,X
7006: 79 65 87     ADC  $8765,Y
7009: FB 5C 64     ISB  $645C,Y
700C: A9 AA        LDA  #$AA
700E: 99 A9 37     STA  $37A9,Y
7011: 41 88        EOR  ($88,X)
7013: 66 76        ROR  $76
7015: FB 5C 87     ISB  $875C,Y
7018: 88           DEY  
7019: 98           TYA  
701A: 89 88        NOP  #$88
701C: 46 53        LSR  $53
701E: 87 78        SAX  $78
7020: 86 FB        STX  $FB
7022: 1D F8 F0     ORA  $F0F8,X
7025: E1 C3        SBC  ($C3,X)
7027: 0F 3E 78     SLO  $783E
702A: 79 B0 F8     ADC  $F8B0,Y
702D: E1 83        SBC  ($83,X)
702F: 17 CA        SLO  $CA,X
7031: CC 3B B5     CPY  $B53B
7034: F1 F5        SBC  ($F5),Y
7036: C2 8D        NOP  #$8D
7038: 3C 2C CB     NOP  $CB2C,X
703B: A5 74        LDA  $74
703D: 3C B5 64     NOP  $64B5,X
7040: B5 CA        LDA  $CA,X
7042: 2D F0 48     AND  $48F0
7045: A7 87        LAX  $87
7047: 55 27        EOR  $27,X
7049: B5 8C        LDA  $8C,X
704B: 77 77        RRA  $77,X
704D: 66 66        ROR  $66
704F: 66 76        ROR  $76
7051: 87 88        SAX  $88
7053: 88           DEY  
7054: 98           TYA  
7055: AA           TAX  
7056: 7C 77 77     NOP  $7777,X
7059: 66 66        ROR  $66
705B: 55 66        EOR  $66,X
705D: 87 88        SAX  $88
705F: 88           DEY  
7060: 99 BA 8C     STA  $8CBA,Y
7063: 78           SEI  
7064: 77 66        RRA  $66,X
7066: 66 66        ROR  $66
7068: 77 87        RRA  $87,X
706A: 77 87        RRA  $87,X
706C: 98           TYA  
706D: AA           TAX  
706E: 9C 99 88     SHY  $8899,X
7071: 77 77        RRA  $77,X
7073: 77 66        RRA  $66,X
7075: 66 66        ROR  $66
7077: 87 A9        SAX  $A9
7079: BA           TSX  
707A: 8C 99 98     STY  $9899
707D: 78           SEI  
707E: 77 67        RRA  $67,X
7080: 87 56        SAX  $56
7082: 45 54        EOR  $54
7084: A8           TAY  
7085: FC 6C 66     NOP  $666C,X
7088: A8           TAY  
7089: AA           TAX  
708A: 78           SEI  
708B: 57 A6        SRE  $A6,X
708D: 78           SEI  
708E: 36 21        ROL  $21,X
7090: B7 FD        LAX  $FD,Y
7092: 6C 89 88     JMP  ($8889)
7095: 76 B9        ROR  $B9,X
7097: 69 56        ADC  #$56
7099: 94 7B        STY  $7B,X
709B: 12           JAM  
709C: 73 FD        RRA  ($FD),Y
709E: 8C 54 CA     STY  $CA54
70A1: 9A           TXS  
70A2: 35 A6        AND  $A6,X
70A4: 5A           NOP  
70A5: 53 67        SRE  ($67),Y
70A7: 66 86        ROR  $86
70A9: FB 8C 78     ISB  $788C,Y
70AC: 87 78        SAX  $78
70AE: 66 67        ROR  $67
70B0: 76 88        ROR  $88,X
70B2: 77 88        RRA  $88,X
70B4: 87 C9        SAX  $C9
70B6: 8C 78 77     STY  $7778
70B9: 77 76        RRA  $76,X
70BB: 77 77        RRA  $77,X
70BD: 88           DEY  
70BE: 77 88        RRA  $88,X
70C0: 88           DEY  
70C1: B9 8C 88     LDA  $888C,Y
70C4: 78           SEI  
70C5: 77 66        RRA  $66,X
70C7: 66 76        ROR  $76
70C9: 77 66        RRA  $66,X
70CB: 98           TYA  
70CC: 98           TYA  
70CD: DA           NOP  
70CE: 8C A9 78     STY  $78A9
70D1: 87 56        SAX  $56
70D3: 77 55        RRA  $55,X
70D5: 76 55        ROR  $55,X
70D7: 97 A9        SAX  $A9,Y
70D9: DB 8C 99     DCP  $998C,Y
70DC: 78           SEI  
70DD: 87 56        SAX  $56
70DF: 76 67        ROR  $67,X
70E1: 87 67        SAX  $67
70E3: 87 98        SAX  $98
70E5: BA           TSX  
70E6: 8C 88 88     STY  $8888
70E9: 67 66        RRA  $66
70EB: 66 76        ROR  $76
70ED: 88           DEY  
70EE: 88           DEY  
70EF: 88           DEY  
70F0: 88           DEY  
70F1: A9 7C        LDA  #$7C
70F3: 88           DEY  
70F4: 88           DEY  
70F5: 77 66        RRA  $66,X
70F7: 66 77        ROR  $77
70F9: 77 77        RRA  $77,X
70FB: 87 98        SAX  $98
70FD: BA           TSX  
70FE: 8C 88 88     STY  $8888
7101: 77 66        RRA  $66,X
7103: 66 77        ROR  $77
7105: 77 77        RRA  $77,X
7107: 87 98        SAX  $98
7109: BA           TSX  
710A: 8C 78 77     STY  $7778
710D: 77 77        RRA  $77,X
710F: 77 77        RRA  $77,X
7111: 77 77        RRA  $77,X
7113: 88           DEY  
7114: 99 A9 8C     STA  $8CA9,Y
7117: 88           DEY  
7118: 78           SEI  
7119: 77 77        RRA  $77,X
711B: 77 67        RRA  $67,X
711D: 66 87        ROR  $87
711F: 89 87        NOP  #$87
7121: B9 8C 88     LDA  $888C,Y
7124: 77 77        RRA  $77,X
7126: 77 77        RRA  $77,X
7128: 66 66        ROR  $66
712A: 87 88        SAX  $88
712C: 88           DEY  
712D: BA           TSX  
712E: 9C 78 77     SHY  $7778,X
7131: 77 87        RRA  $87,X
7133: 78           SEI  
7134: 56 65        LSR  $65,X
7136: 88           DEY  
7137: 78           SEI  
7138: 87 CA        SAX  $CA
713A: 9C 89 88     SHY  $8889,X
713D: 77 87        RRA  $87,X
713F: 78           SEI  
7140: 56 65        LSR  $65,X
7142: 87 78        SAX  $78
7144: 87 CA        SAX  $CA
7146: 9C 99 78     SHY  $7899,X
7149: 77 77        RRA  $77,X
714B: 77 66        RRA  $66,X
714D: 65 87        ADC  $87
714F: 78           SEI  
7150: 87 CA        SAX  $CA
7152: 9C 99 78     SHY  $7899,X
7155: 77 77        RRA  $77,X
7157: 77 67        RRA  $67,X
7159: 66 86        ROR  $86
715B: 78           SEI  
715C: 87 CA        SAX  $CA
715E: 8C 88 88     STY  $8888
7161: 77 66        RRA  $66,X
7163: 87 78        SAX  $78
7165: 76 87        ROR  $87,X
7167: 77 87        RRA  $87,X
7169: CA           DEX  
716A: 8C 88 88     STY  $8888
716D: 67 66        RRA  $66
716F: 77 77        RRA  $77,X
7171: 77 77        RRA  $77,X
7173: 77 98        RRA  $98,X
7175: AA           TAX  
7176: 8C 88 88     STY  $8888
7179: 67 66        RRA  $66
717B: 77 77        RRA  $77,X
717D: 77 77        RRA  $77,X
717F: 87 98        SAX  $98
7181: AA           TAX  
7182: 8C 88 88     STY  $8888
7185: 67 76        RRA  $76
7187: 77 77        RRA  $77,X
7189: 77 77        RRA  $77,X
718B: 87 98        SAX  $98
718D: A9 7C        LDA  #$7C
718F: 88           DEY  
7190: 88           DEY  
7191: 77 77        RRA  $77,X
7193: 76 77        ROR  $77,X
7195: 77 77        RRA  $77,X
7197: 77 98        RRA  $98,X
7199: BA           TSX  
719A: 8C 88 88     STY  $8888
719D: 77 66        RRA  $66,X
719F: 76 77        ROR  $77,X
71A1: 66 66        ROR  $66
71A3: 87 A9        SAX  $A9
71A5: BA           TSX  
71A6: 9C 88 67     SHY  $6788,X
71A9: 66 66        ROR  $66
71AB: 66 77        ROR  $77
71AD: 77 77        RRA  $77,X
71AF: 88           DEY  
71B0: 99 AA 8C     STA  $8CAA,Y
71B3: 88           DEY  
71B4: 77 67        RRA  $67,X
71B6: 66 66        ROR  $66
71B8: 77 67        RRA  $67,X
71BA: 66 87        ROR  $87
71BC: A9 BA        LDA  #$BA
71BE: 8C 88 78     STY  $7888
71C1: 67 66        RRA  $66
71C3: 66 77        ROR  $77
71C5: 77 66        RRA  $66,X
71C7: 77 A9        RRA  $A9,X
71C9: CB 8C        SBX  #$8C
71CB: 87 99        SAX  $99
71CD: 99 9A 45     STA  $459A,Y
71D0: 45 74        EOR  $74
71D2: 68           PLA  
71D3: 54 A7        NOP  $A7,X
71D5: FD 4C 85     SBC  $854C,X
71D8: 9B 97 DC     SHS  $DC97,Y
71DB: 79 16 61     ADC  $6116,Y
71DE: 78           SEI  
71DF: 55 86        EOR  $86,X
71E1: FB 5C 64     ISB  $645C,Y
71E4: A9 AA        LDA  #$AA
71E6: 89 A9        NOP  #$A9
71E8: 37 40        RLA  $40,X
71EA: 78           SEI  
71EB: 67 75        RRA  $75
71ED: FB 6C 76     ISB  $766C,Y
71F0: 97 BA        SAX  $BA,Y
71F2: 79 98 58     ADC  $5898,Y
71F5: 43 86        SRE  ($86,X)
71F7: 78           SEI  
71F8: 76 EA        ROR  $EA,X
71FA: 6C A9 46     JMP  ($46A9)
71FD: 64 57        NOP  $57
71FF: 64 77        NOP  $77
7201: 87 66        SAX  $66
7203: EB 3A        SBC  #$3A
7205: F6 8C        DEC  $8C,X
7207: 66 67        ROR  $67
7209: 44 76        NOP  $76
720B: 45 77        EOR  $77
720D: A7 47        LAX  $47
720F: F9 5C F6     SBC  $F65C,Y
7212: 8C 37 97     STY  $9737
7215: 26 84        ROL  $84
7217: 57 46        SRE  $46,X
7219: C6 48        DEC  $48
721B: F9 6E F4     SBC  $F46E,Y
721E: 9C 89 88     SHY  $8889,X
7221: 78           SEI  
7222: 57 66        SRE  $66,X
7224: 56 64        LSR  $64,X
7226: 76 88        ROR  $88,X
7228: 98           TYA  
7229: EB 8C        SBC  #$8C
722B: 88           DEY  
722C: 98           TYA  
722D: 89 67        NOP  #$67
722F: 76 67        ROR  $67,X
7231: 54 66        NOP  $66,X
7233: 87 98        SAX  $98
7235: EA           NOP  
7236: 8C 77 87     STY  $8777
7239: 99 79 76     STA  $7679,Y
723C: 78           SEI  
723D: 55 55        EOR  $55,X
723F: 76 A8        ROR  $A8,X
7241: CB 8C        SBX  #$8C
7243: 88           DEY  
7244: 88           DEY  
7245: 88           DEY  
7246: 78           SEI  
7247: 87 67        SAX  $67
7249: 65 66        ADC  $66
724B: 76 88        ROR  $88,X
724D: DA           NOP  
724E: 7C 99 89     NOP  $8999,X
7251: 87 88        SAX  $88
7253: 77 67        RRA  $67,X
7255: 66 66        ROR  $66
7257: 76 98        ROR  $98,X
7259: CA           DEX  
725A: 8C 88 78     STY  $7888
725D: 77 77        RRA  $77,X
725F: 77 77        RRA  $77,X
7261: 77 77        RRA  $77,X
7263: 77 98        RRA  $98,X
7265: AA           TAX  
7266: 8C 88 88     STY  $8888
7269: 67 76        RRA  $76
726B: 77 77        RRA  $77,X
726D: 77 77        RRA  $77,X
726F: 77 98        RRA  $98,X
7271: AA           TAX  
7272: 8C 78 77     STY  $7778
7275: 67 76        RRA  $76
7277: 77 77        RRA  $77,X
7279: 77 77        RRA  $77,X
727B: 88           DEY  
727C: 99 A9 8C     STA  $8CA9,Y
727F: 99 87 88     STA  $8887,Y
7282: 46 54        LSR  $54
7284: 55 55        EOR  $55,X
7286: 76 AA        ROR  $AA,X
7288: 88           DEY  
7289: FB 8C AB     ISB  $AB8C,Y
728C: 66 A8        ROR  $A8
728E: 48           PHA  
728F: 44 54        NOP  $54
7291: 55 65        EOR  $65,X
7293: DB 79 FA     DCP  $FA79,Y
7296: 8C 99 88     STY  $8899
7299: 77 67        RRA  $67,X
729B: 57 53        SRE  $53,X
729D: 77 55        RRA  $55,X
729F: CA           DEX  
72A0: 69 E8        ADC  #$E8
72A2: 8C 88 87     STY  $8788
72A5: 68           PLA  
72A6: 66 77        ROR  $77
72A8: 86 88        STX  $88
72AA: 56 87        LSR  $87,X
72AC: 88           DEY  
72AD: C9 7C        CMP  #$7C
72AF: 87 88        SAX  $88
72B1: 77 66        RRA  $66,X
72B3: 77 77        RRA  $77,X
72B5: 88           DEY  
72B6: 67 87        RRA  $87
72B8: 98           TYA  
72B9: BA           TSX  
72BA: F5 E1        SBC  $E1,X
72BC: E1 E1        SBC  ($E1,X)
72BE: 83 07        SAX  ($07,X)
72C0: 0F 3E F3     SLO  $F33E
72C3: F8           SED  
72C4: E0 C1        CPX  #$C1
72C6: 83 07        SAX  ($07,X)
72C8: 1F 9C 83     SLO  $839C,X
72CB: CB 53        SBX  #$53
72CD: 65 71        ADC  $71
72CF: 58           CLI  
72D0: 6E B1 B5     ROR  $B5B1
72D3: D9 B3 74     CMP  $74B3,Y
72D6: 52           JAM  
72D7: 5B 97 3A     SRE  $3A97,Y
72DA: 27 7D        RLA  $7D
72DC: 5C B2 55     NOP  $55B2,X
72DF: 4B 97        ALR  #$97
72E1: 34 17        NOP  $17,X
72E3: 4F 96 B4     SRE  $B496
72E6: 2C 75 B2     BIT  $B275
72E9: 85 8C        STA  $8C
72EB: 89 88        NOP  #$88
72ED: 77 77        RRA  $77,X
72EF: 77 67        RRA  $67,X
72F1: 66 66        ROR  $66
72F3: 87 A9        SAX  $A9
72F5: AA           TAX  
72F6: 8C 99 99     STY  $9999
72F9: 88           DEY  
72FA: 67 66        RRA  $66
72FC: 77 66        RRA  $66,X
72FE: 55 65        EOR  $65,X
7300: A8           TAY  
7301: DC 5C 75     NOP  $755C,X
7304: BA           TSX  
7305: AB 78        LAX  #$78
7307: 55 88        EOR  $88,X
7309: 87 36        SAX  $36
730B: 32           JAM  
730C: A6 FD        LDX  $FD
730E: 6C 65 A9     JMP  ($A965)
7311: BB 79 55     LAS  $5579,Y
7314: 87 98        SAX  $98
7316: 36 21        ROL  $21,X
7318: A6 FE        LDX  $FE
731A: 7C 55 97     NOP  $9755,X
731D: BB 8A 55     LAS  $558A,Y
7320: 76 98        ROR  $98,X
7322: 37 31        RLA  $31,X
7324: A6 FD        LDX  $FD
7326: 9C 67 77     SHY  $7767,X
7329: A8           TAY  
732A: 9A           TXS  
732B: 56 65        LSR  $65,X
732D: A8           TAY  
732E: 59 22 95     EOR  $9522,Y
7331: FD 7C 78     SBC  $787C,X
7334: 77 A7        RRA  $A7,X
7336: 9A           TXS  
7337: 58           CLI  
7338: 65 96        ADC  $96
733A: 58           CLI  
733B: 33 95        RLA  ($95),Y
733D: FD 7C 87     SBC  $877C,X
7340: 89 88        NOP  #$88
7342: 88           DEY  
7343: 89 47        NOP  #$47
7345: 74 78        NOP  $78,X
7347: 46 85        LSR  $85
7349: FB 9C 76     ISB  $769C,Y
734C: B9 8B 33     LDA  $338B,Y
734F: B7 59        LAX  $59,Y
7351: 43 65        SRE  ($65,X)
7353: 87 88        SAX  $88
7355: FB 8C 88     ISB  $888C,Y
7358: A9 79        LDA  #$79
735A: 44 86        NOP  $86
735C: 78           SEI  
735D: 76 66        ROR  $66,X
735F: 87 99        SAX  $99
7361: CA           DEX  
7362: 7C 87 88     NOP  $8887,X
7365: 78           SEI  
7366: 56 76        LSR  $76,X
7368: 87 99        SAX  $99
736A: 67 77        RRA  $77
736C: 87 C9        SAX  $C9
736E: 7C 87 88     NOP  $8887,X
7371: 78           SEI  
7372: 56 66        LSR  $66,X
7374: 87 99        SAX  $99
7376: 78           SEI  
7377: 77 87        RRA  $87,X
7379: B9 7C 87     LDA  $877C,Y
737C: 88           DEY  
737D: 77 66        RRA  $66,X
737F: 66 87        ROR  $87
7381: 98           TYA  
7382: 78           SEI  
7383: 77 88        RRA  $88,X
7385: B9 8C 77     LDA  $778C,Y
7388: 77 77        RRA  $77,X
738A: 66 77        ROR  $77
738C: 77 88        RRA  $88,X
738E: 77 87        RRA  $87,X
7390: 99 A9 93     STA  $93A9,Y
7393: 17 DA        SLO  $DA,X
7395: E4 2D        CPX  $2D
7397: D3 52        DCP  ($52),Y
7399: B5 D5        LDA  $D5,X
739B: 5A           NOP  
739C: 1C CE B1     NOP  $B1CE,X
739F: 52           JAM  
73A0: 4B 29        ALR  #$29
73A2: 9C 57 76     SHY  $7657,X
73A5: 36 53        ROL  $53,X
73A7: 76 56        ROR  $56,X
73A9: 66 86        ROR  $86
73AB: BC 78 F9     LDY  $F978,X
73AE: BC 47 64     LDY  $6447,X
73B1: 68           PLA  
73B2: 33 44        RLA  ($44),Y
73B4: 75 67        ADC  $67,X
73B6: 74 CC        NOP  $CC,X
73B8: 89 FA        NOP  #$FA
73BA: 8C 68 77     STY  $7768
73BD: 77 54        RRA  $54,X
73BF: 75 66        ADC  $66,X
73C1: 66 87        ROR  $87
73C3: AA           TAX  
73C4: 99 B9 9C     STA  $9CB9,Y
73C7: 8A           TXA  
73C8: 87 79        SAX  $79
73CA: 44 66        NOP  $66
73CC: 45 53        EOR  $53
73CE: 96 AB        STX  $AB,Y
73D0: 97 FB        SAX  $FB,Y
73D2: 9C 9A 88     SHY  $889A,X
73D5: AA           TAX  
73D6: 25 84        AND  $84
73D8: 59 21 74     EOR  $7421,Y
73DB: AA           TAX  
73DC: 99 FC 8C     STA  $8CFC,Y
73DF: AA           TAX  
73E0: 68           PLA  
73E1: B9 37 95     LDA  $9537,Y
73E4: 7B 22 52     RRA  $5222,Y
73E7: 98           TYA  
73E8: 98           TYA  
73E9: FC 8C 99     NOP  $998C,X
73EC: 88           DEY  
73ED: 98           TYA  
73EE: 57 85        SRE  $85,X
73F0: 79 44 54     ADC  $5444,Y
73F3: 77 A9        RRA  $A9,X
73F5: FB 8C 99     ISB  $998C,Y
73F8: 88           DEY  
73F9: 98           TYA  
73FA: 69 64        ADC  #$64
73FC: 87 45        SAX  $45
73FE: 55 86        EOR  $86,X
7400: A8           TAY  
7401: EC 8C 99     CPX  $998C
7404: 89 88        NOP  #$88
7406: 68           PLA  
7407: 65 77        ADC  $77
7409: 45 54        EOR  $54
740B: 87 A9        SAX  $A9
740D: EB 9C        SBC  #$9C
740F: 99 98 89     STA  $8998,Y
7412: 57 64        SRE  $64,X
7414: 77 45        RRA  $45,X
7416: 55 87        EOR  $87,X
7418: A9 DB        LDA  #$DB
741A: 7C 88 78     NOP  $7888,X
741D: 67 66        RRA  $66
741F: 77 77        RRA  $77,X
7421: 77 77        RRA  $77,X
7423: 88           DEY  
7424: 98           TYA  
7425: CA           DEX  
7426: 8C 88 78     STY  $7888
7429: 67 66        RRA  $66
742B: 66 77        ROR  $77
742D: 77 77        RRA  $77,X
742F: 87 98        SAX  $98
7431: CA           DEX  
7432: 8C 88 89     STY  $8988
7435: 67 66        RRA  $66
7437: 66 76        ROR  $76
7439: 87 78        SAX  $78
743B: 88           DEY  
743C: 98           TYA  
743D: BA           TSX  
743E: 8C 88 88     STY  $8888
7441: 67 66        RRA  $66
7443: 66 77        ROR  $77
7445: 87 78        SAX  $78
7447: 88           DEY  
7448: 88           DEY  
7449: A9 8C        LDA  #$8C
744B: 78           SEI  
744C: 77 67        RRA  $67,X
744E: 76 77        ROR  $77,X
7450: 77 77        RRA  $77,X
7452: 77 87        RRA  $87,X
7454: 98           TYA  
7455: A9 8C        LDA  #$8C
7457: 78           SEI  
7458: 77 77        RRA  $77,X
745A: 77 76        RRA  $76,X
745C: 77 66        RRA  $66,X
745E: 87 88        SAX  $88
7460: 88           DEY  
7461: B9 7C AA     LDA  $AA7C,Y
7464: 89 88        NOP  #$88
7466: 77 78        RRA  $78,X
7468: 24 84        BIT  $84
746A: 78           SEI  
746B: 56 96        LSR  $96,X
746D: FC 5C A7     NOP  $A75C,X
7470: 8A           TXA  
7471: 87 87        SAX  $87
7473: AB 26        LAX  #$26
7475: 83 68        SAX  ($68,X)
7477: 44 85        NOP  $85
7479: FD 6C 97     SBC  $976C,X
747C: 78           SEI  
747D: 77 86        RRA  $86,X
747F: AA           TAX  
7480: 46 96        LSR  $96
7482: 58           CLI  
7483: 34 85        NOP  $85,X
7485: FC 6C 98     NOP  $986C,X
7488: 78           SEI  
7489: 86 99        STX  $99
748B: 8A           TXA  
748C: 45 96        EOR  $96
748E: 58           CLI  
748F: 34 84        NOP  $84,X
7491: FD 7C 77     SBC  $777C,X
7494: 87 A9        SAX  $A9
7496: 89 67        NOP  #$67
7498: 66 98        ROR  $98
749A: 58           CLI  
749B: 33 95        RLA  ($95),Y
749D: FC 7C 98     NOP  $987C,X
74A0: AA           TAX  
74A1: 89 56        NOP  #$56
74A3: 65 97        ADC  $97
74A5: 89 46        NOP  #$46
74A7: 54 96        NOP  $96,X
74A9: EC 8C 99     CPX  $998C
74AC: AA           TAX  
74AD: 89 56        NOP  #$56
74AF: 54 76        NOP  $76,X
74B1: 88           DEY  
74B2: 67 76        RRA  $76
74B4: 98           TYA  
74B5: CA           DEX  
74B6: 8C 78 77     STY  $7778
74B9: 77 66        RRA  $66,X
74BB: 66 76        ROR  $76
74BD: 87 78        SAX  $78
74BF: 88           DEY  
74C0: 98           TYA  
74C1: B9 7C 88     LDA  $887C,Y
74C4: 87 77        SAX  $77
74C6: 76 76        ROR  $76,X
74C8: 77 78        RRA  $78,X
74CA: 77 97        RRA  $97,X
74CC: A7 A7        LAX  $A7
74CE: 8C 88 87     STY  $8788
74D1: 78           SEI  
74D2: 66 66        ROR  $66
74D4: 65 87        ADC  $87
74D6: 88           DEY  
74D7: 88           DEY  
74D8: 98           TYA  
74D9: A9 7C        LDA  #$7C
74DB: 88           DEY  
74DC: 77 78        RRA  $78,X
74DE: 66 77        ROR  $77
74E0: 76 98        ROR  $98,X
74E2: 67 87        RRA  $87
74E4: 88           DEY  
74E5: D9 7C 78     CMP  $787C,Y
74E8: 77 78        RRA  $78,X
74EA: 65 77        ADC  $77
74EC: 66 98        ROR  $98
74EE: 67 87        RRA  $87
74F0: 99 B9 7C     STA  $7CB9,Y
74F3: 77 77        RRA  $77,X
74F5: 77 76        RRA  $76,X
74F7: 77 77        RRA  $77,X
74F9: 87 77        SAX  $77
74FB: 98           TYA  
74FC: 99 A9 8C     STA  $8CA9,Y
74FF: 88           DEY  
7500: 78           SEI  
7501: 77 67        RRA  $67,X
7503: 66 66        ROR  $66
7505: 76 77        ROR  $77,X
7507: 99 89 B9     STA  $B989,Y
750A: 8C 88 77     STY  $7788
750D: 66 56        ROR  $56
750F: 66 65        ROR  $65
7511: 87 77        SAX  $77
7513: A9 89        LDA  #$89
7515: B9 7C 78     LDA  $787C,Y
7518: 67 77        RRA  $77
751A: 66 76        ROR  $76
751C: 67 86        RRA  $86
751E: 78           SEI  
751F: A7 8A        LAX  $8A
7521: B8           CLV  
7522: 7C 87 67     NOP  $6787,X
7525: 76 67        ROR  $67,X
7527: 76 67        ROR  $67,X
7529: 86 78        STX  $78
752B: A7 8A        LAX  $8A
752D: B7 7C        LAX  $7C,Y
752F: 87 67        SAX  $67
7531: 76 67        ROR  $67,X
7533: 76 78        ROR  $78,X
7535: 85 7A        STA  $7A
7537: A6 7B        LDX  $7B
7539: B7 E3        LAX  $E3,Y
753B: 39 96 4D     AND  $4D96,Y
753E: B9 91 8D     LDA  $8D91,Y
7541: 99 73 3C     STA  $3C73,Y
7544: 8E C7 E3     STX  $E3C7
7547: 70 78        BVS  $75C1
7549: 98           TYA  
754A: 3D C7 46     AND  $46C7,X
754D: 8E 31 63     STX  $6331
7550: 74 3C        NOP  $3C,X
7552: 8C 88 78     STY  $7888
7555: 67 45        RRA  $45
7557: 54 76        NOP  $76,X
7559: 87 88        SAX  $88
755B: 87 99        SAX  $99
755D: BA           TSX  
755E: 7C 77 77     NOP  $7777,X
7561: 77 56        RRA  $56,X
7563: 65 77        ADC  $77
7565: 87 77        SAX  $77
7567: 87 A9        SAX  $A9
7569: CA           DEX  
756A: 7C A8 58     NOP  $58A8,X
756D: 75 57        ADC  $57,X
756F: 55 35        EOR  $35,X
7571: 85 78        STA  $78
7573: 87 A9        SAX  $A9
7575: FB 8C 87     ISB  $878C,Y
7578: 57 75        SRE  $75,X
757A: 57 54        SRE  $54,X
757C: 56 75        LSR  $75,X
757E: 56 C9        LSR  $C9,X
7580: 7A           NOP  
7581: F9 8C 77     SBC  $778C,Y
7584: 67 66        RRA  $66
7586: 55 55        EOR  $55,X
7588: 55 97        EOR  $97,X
758A: 56 D9        LSR  $D9,X
758C: 7A           NOP  
758D: E8           INX  
758E: 9C 68 66     SHY  $6668,X
7591: 77 66        RRA  $66,X
7593: 35 76        AND  $76,X
7595: 88           DEY  
7596: 53 DD        SRE  ($DD),Y
7598: 59 F6 9C     EOR  $9CF6,Y
759B: 68           PLA  
759C: 55 A8        EOR  $A8,X
759E: 68           PLA  
759F: 33 97        RLA  ($97),Y
75A1: 47 62        SRE  $62
75A3: CC 79 D9     CPY  $D979
75A6: 8C 9A 46     STY  $469A
75A9: 85 88        STA  $88
75AB: 57 45        SRE  $45,X
75AD: 53 A7        SRE  ($A7),Y
75AF: 8B 76        ANE  #$76
75B1: FA           NOP  
75B2: 7C 89 56     NOP  $5689,X
75B5: 76 77        ROR  $77,X
75B7: 66 57        ROR  $57
75B9: 43 B7        SRE  ($B7,X)
75BB: 8C 66 FA     STY  $FA66
75BE: 8C 67 76     STY  $7667
75C1: 88           DEY  
75C2: 67 76        RRA  $76
75C4: 88           DEY  
75C5: 77 87        RRA  $87,X
75C7: 99 88 A9     STA  $A988,Y
75CA: 8C 78 77     STY  $7778
75CD: 77 77        RRA  $77,X
75CF: 77 66        RRA  $66,X
75D1: 65 66        ADC  $66
75D3: 77 A9        RRA  $A9,X
75D5: DB 9C 88     DCP  $889C,Y
75D8: 77 77        RRA  $77,X
75DA: 77 67        RRA  $67,X
75DC: 66 55        ROR  $55
75DE: 65 87        ADC  $87
75E0: BA           TSX  
75E1: DC 9C AA     NOP  $AA9C,X
75E4: 89 67        NOP  #$67
75E6: 66 77        ROR  $77
75E8: 77 67        RRA  $67,X
75EA: 45 65        EOR  $65
75EC: A8           TAY  
75ED: EC 8C A9     CPX  $A98C
75F0: BB 8A 46     LAS  $468A,Y
75F3: 44 75        NOP  $75
75F5: 78           SEI  
75F6: 56 66        LSR  $66,X
75F8: 97 EC        SAX  $EC,Y
75FA: 8C 98 89     STY  $8998
75FD: 77 56        RRA  $56,X
75FF: 65 77        ADC  $77
7601: 87 66        SAX  $66
7603: 66 A8        ROR  $A8
7605: EB 8C        SBC  #$8C
7607: 98           TYA  
7608: 78           SEI  
7609: 67 65        RRA  $65
760B: 65 77        ADC  $77
760D: 77 66        RRA  $66,X
760F: 76 A9        ROR  $A9,X
7611: DB 8C 88     DCP  $888C,Y
7614: 98           TYA  
7615: 89 67        NOP  #$67
7617: 55 66        EOR  $66,X
7619: 76 56        ROR  $56,X
761B: 65 A8        ADC  $A8
761D: FC 5C 76     NOP  $765C,X
7620: 78           SEI  
7621: 97 DC        SAX  $DC,Y
7623: 7A           NOP  
7624: 25 72        AND  $72
7626: 89 45        NOP  #$45
7628: 75 FC        ADC  $FC,X
762A: 5C 54 A8     NOP  $A854,X
762D: AA           TAX  
762E: 89 A9        NOP  #$A9
7630: 38           SEC  
7631: 50 99        BVC  $75CC
7633: 67 66        RRA  $66
7635: FA           NOP  
7636: 7C 55 97     NOP  $9755,X
7639: CA           DEX  
763A: 7B 96 59     RRA  $5996,Y
763D: 31 97        AND  ($97),Y
763F: 79 66 FA     ADC  $FA66,Y
7642: 9C 77 A8     SHY  $A877,X
7645: 9A           TXS  
7646: 47 84        SRE  $84
7648: 8A           TXA  
7649: 33 76        RLA  ($76),Y
764B: 77 86        RRA  $86,X
764D: FB 7C A9     ISB  $A97C,Y
7650: 79 65 77     ADC  $7765,Y
7653: 76 78        ROR  $78,X
7655: 76 78        ROR  $78,X
7657: 77 98        RRA  $98,X
7659: CA           DEX  
765A: 8C 78 77     STY  $7778
765D: 56 65        LSR  $65,X
765F: 77 76        RRA  $76,X
7661: 88           DEY  
7662: 77 88        RRA  $88,X
7664: 98           TYA  
7665: BA           TSX  
7666: 6C 88 78     JMP  ($7888)
7669: 87 99        SAX  $99
766B: 78           SEI  
766C: 76 88        ROR  $88,X
766E: 58           CLI  
766F: 86 56        STX  $56
7671: 53 67        SRE  ($67),Y
7673: BA           TSX  
7674: 78           SEI  
7675: FA           NOP  
7676: 6C 76 87     JMP  ($8776)
7679: 89 87        NOP  #$87
767B: BB 57 B7     LAS  $B757,Y
767E: 49 53        EOR  #$53
7680: 77 56        RRA  $56,X
7682: 65 AA        ADC  $AA
7684: 87 F9        SAX  $F9
7686: 7C 88 87     NOP  $8788,X
7689: 88           DEY  
768A: 78           SEI  
768B: 88           DEY  
768C: 77 66        RRA  $66,X
768E: 87 57        SAX  $57
7690: 85 79        STA  $79
7692: 55 A9        EOR  $A9,X
7694: 78           SEI  
7695: C9 8C        CMP  #$8C
7697: 77 77        RRA  $77,X
7699: 77 98        RRA  $98,X
769B: 88           DEY  
769C: 88           DEY  
769D: 67 66        RRA  $66
769F: 77 87        RRA  $87,X
76A1: 88           DEY  
76A2: 66 87        ROR  $87
76A4: 88           DEY  
76A5: C9 7C        CMP  #$7C
76A7: 77 88        RRA  $88,X
76A9: 88           DEY  
76AA: 88           DEY  
76AB: 88           DEY  
76AC: 88           DEY  
76AD: 67 66        RRA  $66
76AF: 77 87        RRA  $87,X
76B1: 88           DEY  
76B2: 77 87        RRA  $87,X
76B4: 88           DEY  
76B5: A9 FF        LDA  #$FF
76B7: FF FF FF     ISB  $FFFF,X
76BA: FF FF FF     ISB  $FFFF,X
76BD: FF FF FF     ISB  $FFFF,X
