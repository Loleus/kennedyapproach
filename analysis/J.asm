5000: B4 00        LDY  $00,X
5002: 1A           ???  
5003: 03           ???  
5004: C0 00        CPY  #$00
5006: 22           ???  
5007: 03           ???  
5008: D0 00        BNE  $500A
500A: 2A           ROL  
500B: 03           ???  
500C: D8           CLD  
500D: 00           BRK  
500E: 36 03        ROL  $03,X
5010: E2           ???  
5011: 00           BRK  
5012: 3E 03 EC     ROL  $EC03,X
5015: 00           BRK  
5016: 46 03        LSR  $03
5018: FA           ???  
5019: 00           BRK  
501A: 52           ???  
501B: 03           ???  
501C: 00           BRK  
501D: 01 66        ORA  ($66,X)
501F: 03           ???  
5020: 0C           ???  
5021: 01 76        ORA  ($76,X)
5023: 03           ???  
5024: 14           ???  
5025: 01 86        ORA  ($86,X)
5027: 03           ???  
5028: 20 01 8A     JSR  $8A01
502B: 03           ???  
502C: 2C 01 A6     BIT  $A601
502F: 03           ???  
5030: 3C           ???  
5031: 01 BA        ORA  ($BA,X)
5033: 03           ???  
5034: 42           ???  
5035: 01 D6        ORA  ($D6,X)
5037: 03           ???  
5038: 52           ???  
5039: 01 EE        ORA  ($EE,X)
503B: 03           ???  
503C: 64           ???  
503D: 01 0A        ORA  ($0A,X)
503F: 04           ???  
5040: 8C 01 56     STY  $5601
5043: 04           ???  
5044: A0 01        LDY  #$01
5046: 6E 04 BE     ROR  $BE04
5049: 01 92        ORA  ($92,X)
504B: 04           ???  
504C: DC           ???  
504D: 01 AE        ORA  ($AE,X)
504F: 04           ???  
5050: F0 01        BEQ  $5053
5052: C2           ???  
5053: 04           ???  
5054: F6 01        INC  $01,X
5056: DE 04 00     DEC  $0004,X
5059: 02           ???  
505A: FA           ???  
505B: 04           ???  
505C: 12           ???  
505D: 02           ???  
505E: 26 05        ROL  $05
5060: 20 02 42     JSR  $4202
5063: 05 24        ORA  $24
5065: 02           ???  
5066: 5A           ???  
5067: 05 36        ORA  $36
5069: 02           ???  
506A: 6A           ROR  
506B: 05 4A        ORA  $4A
506D: 02           ???  
506E: 92           ???  
506F: 05 62        ORA  $62
5071: 02           ???  
5072: B6 05        LDX  $05,Y
5074: 7C           ???  
5075: 02           ???  
5076: DA           ???  
5077: 05 94        ORA  $94
5079: 02           ???  
507A: FE 05 A2     INC  $A205,X
507D: 02           ???  
507E: 12           ???  
507F: 06 46        ASL  $46
5081: 02           ???  
5082: 2A           ROL  
5083: 06 20        ASL  $20
5085: 02           ???  
5086: 36 06        ROL  $06,X
5088: AE 02 4A     LDX  $4A02
508B: 06 BC        ASL  $BC
508D: 02           ???  
508E: 62           ???  
508F: 06 D2        ASL  $D2
5091: 02           ???  
5092: 8E 06 E4     STX  $E406
5095: 02           ???  
5096: A6 06        LDX  $06
5098: F6 02        INC  $02,X
509A: D2           ???  
509B: 06 06        ASL  $06
509D: 03           ???  
509E: FA           ???  
509F: 06 B4        ASL  $B4
50A1: 00           BRK  
50A2: 1E 07 B4     ASL  $B407,X
50A5: 00           BRK  
50A6: 22           ???  
50A7: 07           ???  
50A8: B4 00        LDY  $00,X
50AA: 26 07        ROL  $07
50AC: B4 00        LDY  $00,X
50AE: 2A           ROL  
50AF: 07           ???  
50B0: B4 00        LDY  $00,X
50B2: 2E 07 3B     ROL  $3B07
50B5: B4 29        LDY  $29,X
50B7: 97           ???  
50B8: 2B           ???  
50B9: C9 35        CMP  #$35
50BB: 2B           ???  
50BC: 83           ???  
50BD: 44           ???  
50BE: 53           ???  
50BF: 75 93        ADC  $93,X
50C1: 61 33        ADC  ($33,X)
50C3: C4 25        CPY  $25
50C5: E5 23        SBC  $23
50C7: E9 27        SBC  #$27
50C9: DB           ???  
50CA: 39 9C 6F     AND  $6F9C,Y
50CD: 44           ???  
50CE: 3D B5 25     AND  $25B5,X
50D1: 78           SEI  
50D2: 2F           ???  
50D3: C9 3B        CMP  #$3B
50D5: 5B           ???  
50D6: 79 43 3B     ADC  $3B43,Y
50D9: 36 31        ROL  $31,X
50DB: A9 3F        LDA  #$3F
50DD: 8B           ???  
50DE: 6D 64 47     ADC  $4764
50E1: 55 33        EOR  $33,X
50E3: 76 29        ROR  $29,X
50E5: B7           ???  
50E6: 2B           ???  
50E7: A9 39        LDA  #$39
50E9: 3A           ???  
50EA: 69 14        ADC  #$14
50EC: 2F           ???  
50ED: B6 29        LDX  $29,Y
50EF: A7           ???  
50F0: 2B           ???  
50F1: C9 35        CMP  #$35
50F3: 7B           ???  
50F4: 65 34        ADC  $34
50F6: 31 B5        AND  ($B5),Y
50F8: 27           ???  
50F9: A9 21        LDA  #$21
50FB: 4A           LSR  
50FC: 4F           ???  
50FD: E9 51        SBC  #$51
50FF: 64           ???  
5100: 31 85        AND  ($85),Y
5102: 21 A7        AND  ($A7,X)
5104: 23           ???  
5105: C9 37        CMP  #$37
5107: DB           ???  
5108: 65 AF        ADC  $AF
510A: AF           ???  
510B: 42           ???  
510C: 2F           ???  
510D: 95 23        STA  $23,X
510F: C9 2F        CMP  #$2F
5111: 9D 73 A3     STA  $A373,X
5114: 8D 81 3F     STA  $3F81
5117: D3           ???  
5118: 2F           ???  
5119: D5 29        CMP  $29,X
511B: C9 33        CMP  #$33
511D: 2B           ???  
511E: 83           ???  
511F: 04           ???  
5120: A0 C4        LDY  #$C4
5122: 53           ???  
5123: 96 4D        STX  $4D,Y
5125: D7           ???  
5126: 4B           ???  
5127: DA           ???  
5128: 53           ???  
5129: A7           ???  
512A: 57           ???  
512B: AB           ???  
512C: 77           ???  
512D: 53           ???  
512E: 3B           ???  
512F: A4 23        LDY  $23
5131: 47           ???  
5132: 27           ???  
5133: 98           TYA  
5134: 33           ???  
5135: 79 51 AA     ADC  $AA51,Y
5138: 69 A8        ADC  #$A8
513A: 71 AB        ADC  ($AB),Y
513C: 61 1A        ADC  ($1A,X)
513E: 9B           ???  
513F: 83           ???  
5140: 6B           ???  
5141: C4 75        CPY  $75
5143: A2 4B        LDX  #$4B
5145: A4 35        LDY  $35
5147: 46 29        LSR  $29
5149: D8           CLD  
514A: 2D CC 51     AND  $51CC
514D: AF           ???  
514E: A1 DB        LDA  ($DB,X)
5150: A7           ???  
5151: 51 81        EOR  ($81),Y
5153: 82           ???  
5154: 45 95        EOR  $95
5156: 3D B9 4D     AND  $4DB9,X
5159: C1 37        CMP  ($37,X)
515B: 07           ???  
515C: 39 C9 47     AND  $47C9,Y
515F: CD 8D AC     CMP  $AC8D
5162: B5 D7        LDA  $D7,X
5164: 2D EB 35     AND  $35EB
5167: 38           SEC  
5168: 45 D9        EOR  $D9
516A: 35 C6        AND  $C6,X
516C: 39 DB 53     AND  $53DB,Y
516F: BF           ???  
5170: A5 A4        LDA  $A4
5172: 87           ???  
5173: D2           ???  
5174: 7D AE 69     ADC  $69AE,X
5177: E0 53        CPX  #$53
5179: 87           ???  
517A: 5F           ???  
517B: CB           ???  
517C: 6F           ???  
517D: B1 43        LDA  ($43),Y
517F: 27           ???  
5180: 53           ???  
5181: CB           ???  
5182: 65 B5        ADC  $B5
5184: 6B           ???  
5185: BB           ???  
5186: 8B           ???  
5187: 9C           ???  
5188: BB           ???  
5189: A7           ???  
518A: B5 D7        LDA  $D7,X
518C: A7           ???  
518D: F7           ???  
518E: 97           ???  
518F: F7           ???  
5190: 81 F7        STA  ($F7,X)
5192: 65 F7        ADC  $F7
5194: 4D D0 2D     EOR  $2DD0
5197: 94 17        STY  $17,X
5199: 96 45        STX  $45,Y
519B: A5 3B        LDA  $3B
519D: 87           ???  
519E: 3F           ???  
519F: 99 45 A3     STA  $A345,Y
51A2: 25 B5        AND  $B5
51A4: 1D C6 19     ORA  $19C6,X
51A7: A7           ???  
51A8: 19 46 0C     ORA  $0C46,Y
51AB: F7           ???  
51AC: 0D 98 1F     ORA  $1F98
51AF: 88           DEY  
51B0: 27           ???  
51B1: D9 2F DB     CMP  $DB2F,Y
51B4: 41 CA        EOR  ($CA,X)
51B6: 43           ???  
51B7: D9 4B DC     CMP  $DC4B,Y
51BA: 65 AF        ADC  $AF
51BC: B5 AD        LDA  $AD,X
51BE: 3D B3 1F     AND  $1FB3,X
51C1: E4 19        CPX  $19
51C3: A6 11        LDX  $11
51C5: 19 2D A6     ORA  $A62D,Y
51C8: 25 BA        AND  $BA
51CA: 0F           ???  
51CB: D5 09        CMP  $09,X
51CD: 67           ???  
51CE: 0B           ???  
51CF: B8           CLV  
51D0: 0F           ???  
51D1: 59 25 AA     EOR  $AA25,Y
51D4: 3D CB 55     AND  $55CB,X
51D7: AC 87 8E     LDY  $8E87
51DA: E3           ???  
51DB: C9 A7        CMP  #$A7
51DD: A1 6D        LDA  ($6D,X)
51DF: 93           ???  
51E0: 45 A4        EOR  $A4
51E2: 2F           ???  
51E3: 66 25        ROR  $25
51E5: 78           SEI  
51E6: 2F           ???  
51E7: 6A           ROR  
51E8: 59 CA 6D     EOR  $6DCA,Y
51EB: CF           ???  
51EC: 9D B9 A7     STA  $A7B9,X
51EF: B8           CLV  
51F0: 47           ???  
51F1: 75 35        ADC  $35,X
51F3: 57           ???  
51F4: 49 D7        EOR  #$D7
51F6: 47           ???  
51F7: C3           ???  
51F8: 2F           ???  
51F9: 57           ???  
51FA: 81 AA        STA  ($AA,X)
51FC: 93           ???  
51FD: 62           ???  
51FE: 47           ???  
51FF: B7           ???  
5200: 31 65        AND  ($65),Y
5202: 1F           ???  
5203: 89           ???  
5204: 35 DB        AND  $DB,X
5206: 41 D7        EOR  ($D7,X)
5208: A3           ???  
5209: BA           TSX  
520A: B3           ???  
520B: A0 6B        LDY  #$6B
520D: E2           ???  
520E: 5F           ???  
520F: BB           ???  
5210: 71 74        ADC  ($74),Y
5212: 39 95 29     AND  $2995,Y
5215: 97           ???  
5216: 2D 9D 7D     AND  $7D9D
5219: AC A9 72     LDY  $72A9
521C: 65 D9        ADC  $D9
521E: 93           ???  
521F: DD 6B A4     CMP  $A46B,X
5222: 59 D7 43     EOR  $43D7,Y
5225: B4 2F        LDY  $2F,X
5227: 58           CLI  
5228: 39 59 4D     AND  $4D59,Y
522B: 28           PLP  
522C: 59 97 59     EOR  $5997,Y
522F: 8A           TXA  
5230: 7B           ???  
5231: 5B           ???  
5232: B9 E7 99     LDA  $99E7,Y
5235: A7           ???  
5236: 37           ???  
5237: ED 3F 77     SBC  $773F
523A: 3B           ???  
523B: 76 31        ROR  $31,X
523D: 55 1C        EOR  $1C,X
523F: D8           CLD  
5240: 31 CD        AND  ($CD),Y
5242: 5F           ???  
5243: CF           ???  
5244: 9B           ???  
5245: 84 67        STY  $67
5247: A9 73        LDA  #$73
5249: DB           ???  
524A: 45 95        EOR  $95
524C: 37           ???  
524D: 46 30        LSR  $30
524F: E7           ???  
5250: 31 79        AND  ($79),Y
5252: 41 A4        EOR  ($A4,X)
5254: 29 AA        AND  #$AA
5256: 47           ???  
5257: DE 6F F7     DEC  $F76F,X
525A: 8D DF A9     STA  $A9DF
525D: 92           ???  
525E: 67           ???  
525F: A9 73        LDA  #$73
5261: DB           ???  
5262: 4F           ???  
5263: 55 3D        EOR  $3D,X
5265: 66 37        ROR  $37
5267: A9 49        LDA  #$49
5269: 9A           TXS  
526A: 5D C5 55     EOR  $55C5,X
526D: A4 41        LDY  $41
526F: CA           DEX  
5270: 55 EE        EOR  $EE,X
5272: 73           ???  
5273: F7           ???  
5274: 91 EF        STA  ($EF),Y
5276: AD C5 67     LDA  $67C5
5279: A9 73        LDA  #$73
527B: DB           ???  
527C: 4F           ???  
527D: 55 3D        EOR  $3D,X
527F: 66 37        ROR  $37
5281: A9 3F        LDA  #$3F
5283: 57           ???  
5284: 41 A4        EOR  ($A4,X)
5286: 29 AA        AND  #$AA
5288: 47           ???  
5289: DE 6F F7     DEC  $F76F,X
528C: 8D DF B7     STA  $B7DF
528F: A2 67        LDX  #$67
5291: A9 73        LDA  #$73
5293: DB           ???  
5294: 61 C9        ADC  ($C9,X)
5296: 63           ???  
5297: A3           ???  
5298: 43           ???  
5299: B8           CLV  
529A: 4D DD 73     EOR  $73DD
529D: F7           ???  
529E: 91 EF        STA  ($EF),Y
52A0: AD D5 49     LDA  $49D5
52A3: 84 29        STY  $29
52A5: AA           TAX  
52A6: 47           ???  
52A7: DE 6F F7     DEC  $F76F,X
52AA: 8D DF B7     STA  $B7DF
52AD: A2 63        LDX  #$63
52AF: 9B           ???  
52B0: 8D 99 99     STA  $9999
52B3: 03           ???  
52B4: 39 A6 35     AND  $35A6,Y
52B7: AB           ???  
52B8: 67           ???  
52B9: A9 73        LDA  #$73
52BB: DB           ???  
52BC: 5B           ???  
52BD: B4 4B        LDY  $4B,X
52BF: C7           ???  
52C0: 2B           ???  
52C1: 85 1F        STA  $1F
52C3: 88           DEY  
52C4: 29 8A        AND  #$8A
52C6: 8D CB A1     STA  $A1CB
52C9: C5 9B        CMP  $9B
52CB: C3           ???  
52CC: 8B           ???  
52CD: D9 67 A9     CMP  $A967,Y
52D0: 73           ???  
52D1: DB           ???  
52D2: 47           ???  
52D3: B5 3F        LDA  $3F,X
52D5: 79 53 BD     ADC  $BD53,Y
52D8: 8B           ???  
52D9: CD AD 82     CMP  $82AD
52DC: 6B           ???  
52DD: B5 65        LDA  $65,X
52DF: AA           TAX  
52E0: 67           ???  
52E1: A9 73        LDA  #$73
52E3: DB           ???  
52E4: 73           ???  
52E5: B4 63        LDY  $63,X
52E7: C7           ???  
52E8: 43           ???  
52E9: 99 4F 36     STA  $364F,Y
52EC: 41 45        EOR  ($45,X)
52EE: 29 C7        AND  #$C7
52F0: 49 D7        EOR  #$D7
52F2: 67           ???  
52F3: A9 73        LDA  #$73
52F5: DB           ???  
52F6: 4D 49 67     EOR  $6749
52F9: 4A           LSR  
52FA: 95 83        STA  $83,X
52FC: 81 9A        STA  ($9A,X)
52FE: 35 AB        AND  $AB,X
5300: 5F           ???  
5301: EF           ???  
5302: 81 F7        STA  ($F7,X)
5304: 95 AB        STA  $AB,X
5306: 3D 98 45     AND  $4598,X
5309: CD 75 CF     CMP  $CF75
530C: A7           ???  
530D: 94 8D        STY  $8D,X
530F: 87           ???  
5310: 63           ???  
5311: 37           ???  
5312: 63           ???  
5313: 18           CLC  
5314: 73           ???  
5315: 5B           ???  
5316: 8D 7A AB     STA  $AB7A
5319: A7           ???  
531A: 5F           ???  
531B: D9 32 07     CMP  $0732,Y
531E: BD 7A 8A     LDA  $8A7A,X
5321: 07           ???  
5322: 5C           ???  
5323: FC           ???  
5324: 00           BRK  
5325: 00           BRK  
5326: BD 8A 56     LDA  $568A,X
5329: 08           PHP  
532A: 5B           ???  
532B: FC           ???  
532C: 00           BRK  
532D: 00           BRK  
532E: 5F           ???  
532F: D1 0A        CMP  ($0A),Y
5331: 09 BD        ORA  #$BD
5333: A2 3A        LDX  #$3A
5335: 09 5F        ORA  #$5F
5337: C1 CA        CMP  ($CA,X)
5339: 09 BD        ORA  #$BD
533B: 82           ???  
533C: 0A           ASL  
533D: 0A           ASL  
533E: 5F           ???  
533F: A9 CA        LDA  #$CA
5341: 0A           ASL  
5342: BD 82 2A     LDA  $2A82,X
5345: 0B           ???  
5346: 5F           ???  
5347: A1 CA        LDA  ($CA,X)
5349: 0A           ASL  
534A: 9D 82 EA     STA  $EA82,X
534D: 0B           ???  
534E: 7F           ???  
534F: C9 CA        CMP  #$CA
5351: 0A           ASL  
5352: 5F           ???  
5353: A9 32        LDA  #$32
5355: 07           ???  
5356: 9D C2 AA     STA  $AAC2,X
5359: 0C           ???  
535A: 5C           ???  
535B: FC           ???  
535C: 00           BRK  
535D: 00           BRK  
535E: 5F           ???  
535F: F1 0A        SBC  ($0A),Y
5361: 0D 7F C9     ORA  $C97F
5364: 32           ???  
5365: 07           ???  
5366: 5F           ???  
5367: A9 32        LDA  #$32
5369: 07           ???  
536A: 9D CA 1A     STA  $1ACA,X
536D: 0D 5F E9     ORA  $E95F
5370: CA           DEX  
5371: 0A           ASL  
5372: BD D2 6E     LDA  $6ED2,X
5375: 0D 5C FC     ORA  $FC5C
5378: 00           BRK  
5379: 00           BRK  
537A: 9D C2 CE     STA  $CEC2,X
537D: 0D 59 FC     ORA  $FC59
5380: 00           BRK  
5381: 00           BRK  
5382: 7F           ???  
5383: E9 B6        SBC  #$B6
5385: 0D BD 82     ORA  $82BD
5388: 2E 0E 9D     ROL  $9D0E
538B: AA           TAX  
538C: FE 0E 5E     INC  $5E0E,X
538F: FC           ???  
5390: 00           BRK  
5391: 00           BRK  
5392: 5F           ???  
5393: F1 BA        SBC  ($BA),Y
5395: 0F           ???  
5396: 9D E2 82     STA  $82E2,X
5399: 0F           ???  
539A: 5D FC 00     EOR  $00FC,X
539D: 00           BRK  
539E: 5F           ???  
539F: F1 EE        SBC  ($EE),Y
53A1: 0E 7C FC     ASL  $FC7C
53A4: 00           BRK  
53A5: 00           BRK  
53A6: 9D 8A 4E     STA  $4E8A,X
53A9: 10 5B        BPL  $5406
53AB: FC           ???  
53AC: 00           BRK  
53AD: 00           BRK  
53AE: 5F           ???  
53AF: F1 3E        SBC  ($3E),Y
53B1: 10 9D        BPL  $5350
53B3: D2           ???  
53B4: 02           ???  
53B5: 11 7C        ORA  ($7C),Y
53B7: FC           ???  
53B8: 00           BRK  
53B9: 00           BRK  
53BA: 5B           ???  
53BB: FC           ???  
53BC: 00           BRK  
53BD: 00           BRK  
53BE: 5F           ???  
53BF: F9 B2 0F     SBC  $0FB2,Y
53C2: 9D DA D2     STA  $D2DA,X
53C5: 0F           ???  
53C6: 5E FC 00     LSR  $00FC,X
53C9: 00           BRK  
53CA: 5F           ???  
53CB: E9 BA        SBC  #$BA
53CD: 0F           ???  
53CE: 9D E2 0E     STA  $0EE2,X
53D1: 10 7C        BPL  $544F
53D3: FC           ???  
53D4: 00           BRK  
53D5: 00           BRK  
53D6: 9D BA FA     STA  $FABA,X
53D9: 11 5F        ORA  ($5F),Y
53DB: A9 4A        LDA  #$4A
53DD: 11 9D        ORA  ($9D),Y
53DF: C2           ???  
53E0: 66 12        ROR  $12
53E2: 5D FC 00     EOR  $00FC,X
53E5: 00           BRK  
53E6: 5F           ???  
53E7: A9 A2        LDA  #$A2
53E9: 11 7C        ORA  ($7C),Y
53EB: FC           ???  
53EC: 00           BRK  
53ED: 00           BRK  
53EE: 9D C2 CE     STA  $CEC2,X
53F1: 12           ???  
53F2: 5F           ???  
53F3: E1 4A        SBC  ($4A,X)
53F5: 11 9D        ORA  ($9D),Y
53F7: C2           ???  
53F8: 2E 13 5E     ROL  $5E13
53FB: FC           ???  
53FC: 00           BRK  
53FD: 00           BRK  
53FE: 5F           ???  
53FF: F9 C6 12     SBC  $12C6,Y
5402: 9D EA 8E     STA  $8EEA,X
5405: 13           ???  
5406: 7C           ???  
5407: FC           ???  
5408: 00           BRK  
5409: 00           BRK  
540A: 5B           ???  
540B: F4           ???  
540C: 00           BRK  
540D: 00           BRK  
540E: 5F           ???  
540F: A9 B2        LDA  #$B2
5411: 13           ???  
5412: 9D D2 3A     STA  $3AD2,X
5415: 14           ???  
5416: 5F           ???  
5417: D9 0A 14     CMP  $140A,Y
541A: 9D E2 82     STA  $82E2,X
541D: 14           ???  
541E: 5F           ???  
541F: FC           ???  
5420: 00           BRK  
5421: 00           BRK  
5422: 5F           ???  
5423: F9 B2 0F     SBC  $0FB2,Y
5426: 9D DA B2     STA  $B2DA,X
5429: 14           ???  
542A: 5C           ???  
542B: FC           ???  
542C: 00           BRK  
542D: 00           BRK  
542E: 9D AA EE     STA  $EEAA,X
5431: 14           ???  
5432: 5D FC 00     EOR  $00FC,X
5435: 00           BRK  
5436: 5F           ???  
5437: F9 32 14     SBC  $1432,Y
543A: 9D EA 72     STA  $72EA,X
543D: 15 5E        ORA  $5E,X
543F: FC           ???  
5440: 00           BRK  
5441: 00           BRK  
5442: 5F           ???  
5443: E9 BA        SBC  #$BA
5445: 0F           ???  
5446: 9D D2 96     STA  $96D2,X
5449: 15 5E        ORA  $5E,X
544B: FC           ???  
544C: 00           BRK  
544D: 00           BRK  
544E: 5F           ???  
544F: F9 B2 0F     SBC  $0FB2,Y
5452: FE FA DE     INC  $DEFA,X
5455: 15 9D        ORA  $9D,X
5457: CA           DEX  
5458: EE 15 5F     INC  $5F15
545B: C1 B2        CMP  ($B2,X)
545D: 13           ???  
545E: 5F           ???  
545F: FC           ???  
5460: 00           BRK  
5461: 00           BRK  
5462: 9D CA 42     STA  $42CA,X
5465: 16 5F        ASL  $5F,X
5467: D1 B2        CMP  ($B2),Y
5469: 13           ???  
546A: 7B           ???  
546B: F4           ???  
546C: 00           BRK  
546D: 00           BRK  
546E: 58           CLI  
546F: F4           ???  
5470: 00           BRK  
5471: 00           BRK  
5472: 9D 6A 06     STA  $066A,X
5475: 17           ???  
5476: 5F           ???  
5477: FC           ???  
5478: 00           BRK  
5479: 00           BRK  
547A: 5F           ???  
547B: C9 96        CMP  #$96
547D: 16 9D        ASL  $9D,X
547F: D2           ???  
5480: EA           NOP  
5481: 17           ???  
5482: 5F           ???  
5483: FC           ???  
5484: 00           BRK  
5485: 00           BRK  
5486: 5F           ???  
5487: C9 CE        CMP  #$CE
5489: 16 9D        ASL  $9D,X
548B: D2           ???  
548C: 32           ???  
548D: 18           CLC  
548E: 7D 9C 00     ADC  $009C,X
5491: 00           BRK  
5492: 5C           ???  
5493: FC           ???  
5494: 00           BRK  
5495: 00           BRK  
5496: 9D 9A 8A     STA  $8A9A,X
5499: 18           CLC  
549A: 5E FC 00     LSR  $00FC,X
549D: 00           BRK  
549E: 5F           ???  
549F: C1 A2        CMP  ($A2,X)
54A1: 11 5F        ORA  ($5F),Y
54A3: F1 7A        SBC  ($7A),Y
54A5: 18           CLC  
54A6: 5F           ???  
54A7: C1 4A        CMP  ($4A,X)
54A9: 11 BD        ORA  ($BD),Y
54AB: 6A           ROR  
54AC: 26 19        ROL  $19
54AE: 9D 82 0A     STA  $0A82,X
54B1: 1A           ???  
54B2: 5F           ???  
54B3: FC           ???  
54B4: 00           BRK  
54B5: 00           BRK  
54B6: 5F           ???  
54B7: D1 96        CMP  ($96),Y
54B9: 16 9D        ASL  $9D,X
54BB: D2           ???  
54BC: CA           DEX  
54BD: 1A           ???  
54BE: 7B           ???  
54BF: E4 00        CPX  $00
54C1: 00           BRK  
54C2: 5D 9C 00     EOR  $009C,X
54C5: 00           BRK  
54C6: 5F           ???  
54C7: D9 0A 14     CMP  $140A,Y
54CA: 9C           ???  
54CB: DA           ???  
54CC: 12           ???  
54CD: 1B           ???  
54CE: 5E FC 00     LSR  $00FC,X
54D1: 00           BRK  
54D2: 5F           ???  
54D3: F9 B2 0F     SBC  $0FB2,Y
54D6: 9D FA A2     STA  $A2FA,X
54D9: 1B           ???  
54DA: 7B           ???  
54DB: FC           ???  
54DC: 00           BRK  
54DD: 00           BRK  
54DE: 5D 9C 00     EOR  $009C,X
54E1: 00           BRK  
54E2: 5F           ???  
54E3: D9 0A 14     CMP  $140A,Y
54E6: 9D DA 12     STA  $12DA,X
54E9: 1B           ???  
54EA: 5E FC 00     LSR  $00FC,X
54ED: 00           BRK  
54EE: 5F           ???  
54EF: F9 B2 0F     SBC  $0FB2,Y
54F2: 9D CA 4E     STA  $4ECA,X
54F5: 1B           ???  
54F6: 79 F4 00     ADC  $00F4,Y
54F9: 00           BRK  
54FA: 5A           ???  
54FB: EC 00 00     CPX  $0000
54FE: 5F           ???  
54FF: D9 0A 14     CMP  $140A,Y
5502: 9D C2 A2     STA  $A2C2,X
5505: 1D 5F FC     ORA  $FC5F,X
5508: 00           BRK  
5509: 00           BRK  
550A: 5F           ???  
550B: F9 B2 0F     SBC  $0FB2,Y
550E: 9D D2 02     STA  $02D2,X
5511: 1E 5B F4     ASL  $F45B,X
5514: 00           BRK  
5515: 00           BRK  
5516: 9D EA AE     STA  $AEEA,X
5519: 1B           ???  
551A: 5B           ???  
551B: FC           ???  
551C: 00           BRK  
551D: 00           BRK  
551E: 5F           ???  
551F: F1 EE        SBC  ($EE),Y
5521: 0E 78 FC     ASL  $FC78
5524: 00           BRK  
5525: 00           BRK  
5526: 58           CLI  
5527: F4           ???  
5528: 00           BRK  
5529: 00           BRK  
552A: 5F           ???  
552B: D9 0A 14     CMP  $140A,Y
552E: 9D 9A D2     STA  $D29A,X
5531: 1B           ???  
5532: 5E FC 00     LSR  $00FC,X
5535: 00           BRK  
5536: 5F           ???  
5537: F9 B2 0F     SBC  $0FB2,Y
553A: 9D FA A2     STA  $A2FA,X
553D: 1B           ???  
553E: 78           SEI  
553F: FC           ???  
5540: 00           BRK  
5541: 00           BRK  
5542: 5B           ???  
5543: EC 00 00     CPX  $0000
5546: 9D EA AE     STA  $AEEA,X
5549: 1B           ???  
554A: 5B           ???  
554B: FC           ???  
554C: 00           BRK  
554D: 00           BRK  
554E: 5F           ???  
554F: D9 4A 11     CMP  $114A,Y
5552: 9D 4A 6E     STA  $6E4A,X
5555: 1C           ???  
5556: FD F2 82     SBC  $82F2,X
5559: 1D 5B FC     ORA  $FC5B,X
555C: 00           BRK  
555D: 00           BRK  
555E: 5F           ???  
555F: D9 4A 11     CMP  $114A,Y
5562: 9D 4A 6E     STA  $6E4A,X
5565: 1C           ???  
5566: FD F2 82     SBC  $82F2,X
5569: 1D 5D 9C     ORA  $9C5D,X
556C: 00           BRK  
556D: 00           BRK  
556E: 5F           ???  
556F: D9 4A 1E     CMP  $1E4A,Y
5572: 9D 9A 8A     STA  $8A9A,X
5575: 1E 8D BA     ASL  $BA8D,X
5578: B6 1F        LDX  $1F,Y
557A: 5F           ???  
557B: C9 4A        CMP  #$4A
557D: 11 5C        ORA  ($5C),Y
557F: FC           ???  
5580: 00           BRK  
5581: 00           BRK  
5582: 5F           ???  
5583: E9 72        SBC  #$72
5585: 1E 59 EC     ASL  $EC59,X
5588: 00           BRK  
5589: 00           BRK  
558A: 5F           ???  
558B: E9 72        SBC  #$72
558D: 1E BD EA     ASL  $EABD,X
5590: 4A           LSR  
5591: 20 5D 9C     JSR  $9C5D
5594: 00           BRK  
5595: 00           BRK  
5596: 5F           ???  
5597: D9 4A 1E     CMP  $1E4A,Y
559A: 9D 9A 8A     STA  $8A9A,X
559D: 1E 8D AA     ASL  $AA8D,X
55A0: 26 1F        ROL  $1F
55A2: 5B           ???  
55A3: FC           ???  
55A4: 00           BRK  
55A5: 00           BRK  
55A6: 5F           ???  
55A7: E9 72        SBC  #$72
55A9: 1E 59 EC     ASL  $EC59,X
55AC: 00           BRK  
55AD: 00           BRK  
55AE: 5F           ???  
55AF: E9 72        SBC  #$72
55B1: 1E BD EA     ASL  $EABD,X
55B4: 4A           LSR  
55B5: 20 5D 9C     JSR  $9C5D
55B8: 00           BRK  
55B9: 00           BRK  
55BA: 5F           ???  
55BB: D9 4A 1E     CMP  $1E4A,Y
55BE: 9D 6A 16     STA  $166A,X
55C1: 21 5F        AND  ($5F,X)
55C3: C9 4A        CMP  #$4A
55C5: 11 5C        ORA  ($5C),Y
55C7: FC           ???  
55C8: 00           BRK  
55C9: 00           BRK  
55CA: 5F           ???  
55CB: E9 72        SBC  #$72
55CD: 1E 59 EC     ASL  $EC59,X
55D0: 00           BRK  
55D1: 00           BRK  
55D2: 5F           ???  
55D3: E9 72        SBC  #$72
55D5: 1E BD EA     ASL  $EABD,X
55D8: 4A           LSR  
55D9: 20 5D 9C     JSR  $9C5D
55DC: 00           BRK  
55DD: 00           BRK  
55DE: 5F           ???  
55DF: D9 4A 1E     CMP  $1E4A,Y
55E2: 9D B2 16     STA  $16B2,X
55E5: 21 8D        AND  ($8D,X)
55E7: AA           TAX  
55E8: 26 1F        ROL  $1F
55EA: 5C           ???  
55EB: FC           ???  
55EC: 00           BRK  
55ED: 00           BRK  
55EE: 5F           ???  
55EF: E9 72        SBC  #$72
55F1: 1E 59 EC     ASL  $EC59,X
55F4: 00           BRK  
55F5: 00           BRK  
55F6: 5F           ???  
55F7: E9 72        SBC  #$72
55F9: 1E BD EA     ASL  $EABD,X
55FC: 4A           LSR  
55FD: 20 5C FC     JSR  $FC5C
5600: 00           BRK  
5601: 00           BRK  
5602: 9D C2 9A     STA  $9AC2,X
5605: 21 5F        AND  ($5F,X)
5607: C9 4A        CMP  #$4A
5609: 11 5C        ORA  ($5C),Y
560B: FC           ???  
560C: 00           BRK  
560D: 00           BRK  
560E: 7F           ???  
560F: E9 72        SBC  #$72
5611: 1E 5C FC     ASL  $FC5C,X
5614: 00           BRK  
5615: 00           BRK  
5616: 9D FA AA     STA  $AAFA,X
5619: 1F           ???  
561A: 8D C2 4A     STA  $4AC2
561D: 1F           ???  
561E: 5C           ???  
561F: FC           ???  
5620: 00           BRK  
5621: 00           BRK  
5622: 5F           ???  
5623: E9 72        SBC  #$72
5625: 1E 7C FC     ASL  $FC7C,X
5628: 00           BRK  
5629: 00           BRK  
562A: 5F           ???  
562B: 9C           ???  
562C: 00           BRK  
562D: 00           BRK  
562E: 5F           ???  
562F: E9 72        SBC  #$72
5631: 1E BD EA     ASL  $EABD,X
5634: 4A           LSR  
5635: 20 5B EC     JSR  $EC5B
5638: 00           BRK  
5639: 00           BRK  
563A: 9D EA AE     STA  $AEEA,X
563D: 1B           ???  
563E: 5B           ???  
563F: FC           ???  
5640: 00           BRK  
5641: 00           BRK  
5642: 5F           ???  
5643: F1 EE        SBC  ($EE),Y
5645: 0E 7C FC     ASL  $FC7C
5648: 00           BRK  
5649: 00           BRK  
564A: 5D 9C 00     EOR  $009C,X
564D: 00           BRK  
564E: 5F           ???  
564F: D9 22 20     CMP  $2022,Y
5652: 9D 92 6E     STA  $6E92,X
5655: 20 5C FC     JSR  $FC5C
5658: 00           BRK  
5659: 00           BRK  
565A: 5F           ???  
565B: E9 72        SBC  #$72
565D: 1E BD EA     ASL  $EABD,X
5660: 4A           LSR  
5661: 20 5D 9C     JSR  $9C5D
5664: 00           BRK  
5665: 00           BRK  
5666: 5F           ???  
5667: F9 B2 0F     SBC  $0FB2,Y
566A: 9D EA FA     STA  $FAEA,X
566D: 21 5F        AND  ($5F,X)
566F: B1 32        LDA  ($32),Y
5671: 07           ???  
5672: 9D C2 1E     STA  $1EC2,X
5675: 22           ???  
5676: 5F           ???  
5677: FC           ???  
5678: 00           BRK  
5679: 00           BRK  
567A: 5F           ???  
567B: F9 B2 0F     SBC  $0FB2,Y
567E: 9D DA 7E     STA  $7EDA,X
5681: 22           ???  
5682: 58           CLI  
5683: F4           ???  
5684: 00           BRK  
5685: 00           BRK  
5686: 5F           ???  
5687: E9 72        SBC  #$72
5689: 1E BD EA     ASL  $EABD,X
568C: 4A           LSR  
568D: 20 5D 9C     JSR  $9C5D
5690: 00           BRK  
5691: 00           BRK  
5692: 5F           ???  
5693: D1 BA        CMP  ($BA),Y
5695: 22           ???  
5696: 9D 92 EA     STA  $EA92,X
5699: 22           ???  
569A: 5B           ???  
569B: FC           ???  
569C: 00           BRK  
569D: 00           BRK  
569E: 5F           ???  
569F: E9 72        SBC  #$72
56A1: 1E BD EA     ASL  $EABD,X
56A4: 4A           LSR  
56A5: 20 5D 9C     JSR  $9C5D
56A8: 00           BRK  
56A9: 00           BRK  
56AA: 5F           ???  
56AB: F9 B2 0F     SBC  $0FB2,Y
56AE: 9D EA A2     STA  $A2EA,X
56B1: 23           ???  
56B2: 5F           ???  
56B3: B1 32        LDA  ($32),Y
56B5: 07           ???  
56B6: 9D A2 C6     STA  $C6A2,X
56B9: 23           ???  
56BA: 5F           ???  
56BB: FC           ???  
56BC: 00           BRK  
56BD: 00           BRK  
56BE: 5F           ???  
56BF: F1 92        SBC  ($92),Y
56C1: 23           ???  
56C2: 9D FA 56     STA  $56FA,X
56C5: 24 5A        BIT  $5A
56C7: F4           ???  
56C8: 00           BRK  
56C9: 00           BRK  
56CA: 5F           ???  
56CB: E9 72        SBC  #$72
56CD: 1E BD EA     ASL  $EABD,X
56D0: 4A           LSR  
56D1: 20 5B FC     JSR  $FC5B
56D4: 00           BRK  
56D5: 00           BRK  
56D6: 5F           ???  
56D7: E9 CA        SBC  #$CA
56D9: 09 9D        ORA  #$9D
56DB: 9A           TXS  
56DC: 62           ???  
56DD: 24 5F        BIT  $5F
56DF: FC           ???  
56E0: 00           BRK  
56E1: 00           BRK  
56E2: 5F           ???  
56E3: C1 4A        CMP  ($4A,X)
56E5: 11 5F        ORA  ($5F),Y
56E7: F1 4A        SBC  ($4A),Y
56E9: 11 9D        ORA  ($9D),Y
56EB: DA           ???  
56EC: FE 24 5B     INC  $5B24,X
56EF: FC           ???  
56F0: 00           BRK  
56F1: 00           BRK  
56F2: 5F           ???  
56F3: F1 EE        SBC  ($EE),Y
56F5: 0E 78 F4     ASL  $F478
56F8: 00           BRK  
56F9: 00           BRK  
56FA: 5A           ???  
56FB: FC           ???  
56FC: 00           BRK  
56FD: 00           BRK  
56FE: 5F           ???  
56FF: D1 BA        CMP  ($BA),Y
5701: 22           ???  
5702: 9D B2 52     STA  $52B2,X
5705: 25 5F        AND  $5F
5707: FC           ???  
5708: 00           BRK  
5709: 00           BRK  
570A: 5F           ???  
570B: E9 3A        SBC  #$3A
570D: 25 5F        AND  $5F
570F: D1 4A        CMP  ($4A),Y
5711: 11 9D        ORA  ($9D),Y
5713: 9A           TXS  
5714: CA           DEX  
5715: 25 5E        AND  $5E
5717: FC           ???  
5718: 00           BRK  
5719: 00           BRK  
571A: FD DA 66     SBC  $66DA,X
571D: 26 7E        ROL  $7E
571F: FC           ???  
5720: 00           BRK  
5721: 00           BRK  
5722: 7C           ???  
5723: FC           ???  
5724: 00           BRK  
5725: 00           BRK  
5726: 78           SEI  
5727: FC           ???  
5728: 00           BRK  
5729: 00           BRK  
572A: 78           SEI  
572B: F4           ???  
572C: 00           BRK  
572D: 00           BRK  
572E: 7F           ???  
572F: 0C           ???  
5730: 00           BRK  
5731: 00           BRK  
5732: 4B           ???  
5733: 39 5C 8D     AND  $8D5C,Y
5736: D5 38        CMP  $38,X
5738: 8E D3 E3     STX  $E3D3
573B: 38           SEC  
573C: 8E A2 56     STX  $56A2
573F: 4B           ???  
5740: 54           ???  
5741: 8A           TXA  
5742: 53           ???  
5743: 2D A5 B4     AND  $B4A5
5746: AC 95 A4     LDY  $A495
5749: 94 57        STY  $57,X
574B: 6B           ???  
574C: 69 A5        ADC  #$A5
574E: 55 55        EOR  $55,X
5750: D5 AA        CMP  $AA,X
5752: A9 4A        LDA  #$4A
5754: 2B           ???  
5755: 2E 4B 6B     ROL  $6B4B
5758: 95 56        STA  $56,X
575A: CB           ???  
575B: 56 2A        LSR  $2A,X
575D: B5 56        LDA  $56,X
575F: 55 AC        EOR  $AC,X
5761: 8A           TXA  
5762: AB           ???  
5763: AA           TAX  
5764: A4 1A        LDY  $1A
5766: AE 55 B5     LDX  $B555
5769: 5C           ???  
576A: 97           ???  
576B: D6 AA        DEC  $AA,X
576D: 4A           LSR  
576E: 55 55        EOR  $55,X
5770: D5 55        CMP  $55,X
5772: 55 A9        EOR  $A9,X
5774: AA           TAX  
5775: AA           TAX  
5776: 52           ???  
5777: 55 B5        EOR  $B5,X
5779: D2           ???  
577A: E9 AA        SBC  #$AA
577C: CA           DEX  
577D: B1 96        LDA  ($96),Y
577F: 56 55        LSR  $55,X
5781: B5 43        LDA  $43,X
5783: 95 AA        STA  $AA,X
5785: A6 6B        LDX  $6B
5787: 55 B5        EOR  $B5,X
5789: 52           ???  
578A: 8C 77 87     STY  $8777
578D: 77           ???  
578E: 54           ???  
578F: 74           ???  
5790: 64           ???  
5791: 65 98        ADC  $98
5793: C6 C7        DEC  $C7
5795: D9 8C 77     CMP  $778C,Y
5798: 77           ???  
5799: 77           ???  
579A: 45 54        EOR  $54
579C: 66 65        ROR  $65
579E: 77           ???  
579F: A9 A9        LDA  #$A9
57A1: E9 8C        SBC  #$8C
57A3: 88           DEY  
57A4: 67           ???  
57A5: 55 34        EOR  $34,X
57A7: 34           ???  
57A8: 44           ???  
57A9: 53           ???  
57AA: 76 BB        ROR  $BB,X
57AC: CB           ???  
57AD: FC           ???  
57AE: 8C 79 66     STY  $6679
57B1: 76 34        ROR  $34,X
57B3: 23           ???  
57B4: 44           ???  
57B5: 64           ???  
57B6: 76 BA        ROR  $BA,X
57B8: CB           ???  
57B9: FD 9C 79     SBC  $799C,X
57BC: 75 68        ADC  $68,X
57BE: 34           ???  
57BF: 33           ???  
57C0: 43           ???  
57C1: 45 74        EOR  $74
57C3: DB           ???  
57C4: BC FC 8C     LDY  $8CFC,X
57C7: 77           ???  
57C8: 98           TYA  
57C9: 58           CLI  
57CA: 33           ???  
57CB: 55 44        EOR  $44,X
57CD: 44           ???  
57CE: 95 BC        STA  $BC,X
57D0: 9A           TXS  
57D1: FC           ???  
57D2: 8C A9 89     STY  $89A9
57D5: 67           ???  
57D6: 66 45        ROR  $45
57D8: 44           ???  
57D9: 54           ???  
57DA: A8           TAY  
57DB: 89           ???  
57DC: 97           ???  
57DD: EC 8C 78     CPX  $788C
57E0: 87           ???  
57E1: 77           ???  
57E2: 56 44        LSR  $44,X
57E4: 54           ???  
57E5: 76 98        ROR  $98,X
57E7: 88           DEY  
57E8: A8           TAY  
57E9: EC 8C 88     CPX  $888C
57EC: A9 8A        LDA  #$8A
57EE: 35 33        AND  $33,X
57F0: 54           ???  
57F1: 76 88        ROR  $88,X
57F3: 77           ???  
57F4: 97           ???  
57F5: FD 8C A9     SBC  $A98C,X
57F8: BB           ???  
57F9: 9B           ???  
57FA: 46 33        LSR  $33
57FC: 64           ???  
57FD: 77           ???  
57FE: 67           ???  
57FF: 76 97        ROR  $97,X
5801: FC           ???  
5802: 8C A9 BA     STY  $BAA9
5805: 8A           TXA  
5806: 57           ???  
5807: 44           ???  
5808: 64           ???  
5809: 77           ???  
580A: 56 65        LSR  $65,X
580C: A7           ???  
580D: EC AC BB     CPX  $BBAC
5810: AA           TAX  
5811: 78           SEI  
5812: 46 55        LSR  $55
5814: 65 77        ADC  $77
5816: 46 65        LSR  $65
5818: A8           TAY  
5819: FC           ???  
581A: AC AB 89     LDY  $89AB
581D: 67           ???  
581E: 55 56        EOR  $56,X
5820: 66 66        ROR  $66
5822: 55 86        EOR  $86,X
5824: B9 EC 9C     LDA  $9CEC,Y
5827: 89           ???  
5828: 78           SEI  
5829: 77           ???  
582A: 66 66        ROR  $66
582C: 55 55        EOR  $55,X
582E: 55 86        EOR  $86,X
5830: CA           DEX  
5831: ED 9C 78     SBC  $789C
5834: 67           ???  
5835: 66 66        ROR  $66
5837: 66 55        ROR  $55
5839: 55 66        EOR  $66,X
583B: 97           ???  
583C: BA           TSX  
583D: DC           ???  
583E: 9C           ???  
583F: 89           ???  
5840: 78           SEI  
5841: 77           ???  
5842: 67           ???  
5843: 66 66        ROR  $66
5845: 66 66        ROR  $66
5847: 87           ???  
5848: A9 CB        LDA  #$CB
584A: 8C 99 89     STY  $8999
584D: 77           ???  
584E: 66 66        ROR  $66
5850: 66 76        ROR  $76
5852: 77           ???  
5853: 87           ???  
5854: 99 AA 8C     STA  $8CAA,Y
5857: 88           DEY  
5858: 77           ???  
5859: 67           ???  
585A: 66 66        ROR  $66
585C: 66 77        ROR  $77
585E: 88           DEY  
585F: 98           TYA  
5860: 99 A9 8C     STA  $8CA9,Y
5863: 88           DEY  
5864: 77           ???  
5865: 67           ???  
5866: 66 66        ROR  $66
5868: 66 76        ROR  $76
586A: 87           ???  
586B: 98           TYA  
586C: A9 AA        LDA  #$AA
586E: 8C 77 77     STY  $7777
5871: 66 66        ROR  $66
5873: 55 55        EOR  $55,X
5875: 76 87        ROR  $87,X
5877: 98           TYA  
5878: AA           TAX  
5879: BB           ???  
587A: 8C 88 88     STY  $8888
587D: 78           SEI  
587E: 56 44        LSR  $44,X
5880: 44           ???  
5881: 54           ???  
5882: 76 A9        ROR  $A9,X
5884: CB           ???  
5885: DC           ???  
5886: AC 9A 78     LDY  $789A
5889: 67           ???  
588A: 76 67        ROR  $67,X
588C: 77           ???  
588D: 55 44        EOR  $44,X
588F: 65 B9        ADC  $B9
5891: FC           ???  
5892: 9C           ???  
5893: BB           ???  
5894: 8A           TXA  
5895: 57           ???  
5896: 64           ???  
5897: 67           ???  
5898: 98           TYA  
5899: 56 24        LSR  $24,X
589B: 43           ???  
589C: C8           INY  
589D: FD 7C A8     SBC  $A87C,X
58A0: 99 89 65     STA  $6589,Y
58A3: 57           ???  
58A4: 87           ???  
58A5: 55 34        EOR  $34,X
58A7: 54           ???  
58A8: C9 FC        CMP  #$FC
58AA: 7C           ???  
58AB: 98           TYA  
58AC: 99 69 75     STA  $7569,Y
58AF: 57           ???  
58B0: 87           ???  
58B1: 45 45        EOR  $45
58B3: 75 CA        ADC  $CA,X
58B5: EB           ???  
58B6: 8C 89 88     STY  $8889
58B9: 87           ???  
58BA: 98           TYA  
58BB: 48           PHA  
58BC: 55 84        EOR  $84,X
58BE: 68           PLA  
58BF: 44           ???  
58C0: 96 FE        STX  $FE,Y
58C2: 8C AA 9A     STY  $9AAA
58C5: 46 A7        LSR  $A7
58C7: 69 33        ADC  #$33
58C9: 63           ???  
58CA: 79 56 95     ADC  $9556,Y
58CD: FD 8C 77     SBC  $778C,X
58D0: 67           ???  
58D1: 56 66        LSR  $66,X
58D3: 77           ???  
58D4: 66 87        ROR  $87
58D6: 67           ???  
58D7: 97           ???  
58D8: 89           ???  
58D9: CA           DEX  
58DA: 8C 77 67     STY  $6777
58DD: 66 66        ROR  $66
58DF: 77           ???  
58E0: 77           ???  
58E1: 77           ???  
58E2: 77           ???  
58E3: 98           TYA  
58E4: 99 BA 8C     STA  $8CBA,Y
58E7: 78           SEI  
58E8: 67           ???  
58E9: 66 66        ROR  $66
58EB: 77           ???  
58EC: 77           ???  
58ED: 77           ???  
58EE: 77           ???  
58EF: 98           TYA  
58F0: 99 BA 8C     STA  $8CBA,Y
58F3: 77           ???  
58F4: 77           ???  
58F5: 66 66        ROR  $66
58F7: 77           ???  
58F8: 77           ???  
58F9: 77           ???  
58FA: 78           SEI  
58FB: 98           TYA  
58FC: 99 A9 8C     STA  $8CA9,Y
58FF: 78           SEI  
5900: 87           ???  
5901: 67           ???  
5902: 76 77        ROR  $77,X
5904: 77           ???  
5905: 77           ???  
5906: 77           ???  
5907: 88           DEY  
5908: 88           DEY  
5909: B9 35 59     LDA  $5935,Y
590C: 54           ???  
590D: B3           ???  
590E: B4 56        LDY  $56,X
5910: 2B           ???  
5911: 4B           ???  
5912: 3D A5 B2     AND  $B2A5,X
5915: AC A5 65     LDY  $65A5
5918: 2A           ROL  
5919: 56 B9        LSR  $B9,X
591B: 69 19        ADC  #$19
591D: C6 71        DEC  $71
591F: 38           SEC  
5920: 1D 7D C3     ORA  $C37D,X
5923: 87           ???  
5924: 87           ???  
5925: C7           ???  
5926: E3           ???  
5927: 38           SEC  
5928: DC           ???  
5929: E1 ED        SBC  ($ED,X)
592B: F0 C1        BEQ  $58EE
592D: C7           ???  
592E: C3           ???  
592F: C3           ???  
5930: 07           ???  
5931: 3E 07 79     ROL  $7907,X
5934: F8           SED  
5935: C0 03        CPY  #$03
5937: 1F           ???  
5938: 3E 70 8C     ROL  $8C70,X
593B: 88           DEY  
593C: 67           ???  
593D: 45 54        EOR  $54
593F: 55 55        EOR  $55,X
5941: 65 98        ADC  $98
5943: AA           TAX  
5944: AA           TAX  
5945: CB           ???  
5946: 8C 78 56     STY  $5678
5949: 55 45        EOR  $45,X
594B: 33           ???  
594C: 32           ???  
594D: 65 87        ADC  $87
594F: B9 CB ED     LDA  $EDCB,Y
5952: 9C           ???  
5953: 78           SEI  
5954: 56 45        LSR  $45,X
5956: 33           ???  
5957: 33           ???  
5958: 33           ???  
5959: 75 98        ADC  $98,X
595B: BA           TSX  
595C: CB           ???  
595D: ED 8C 78     SBC  $788C
5960: 66 45        ROR  $45
5962: 23           ???  
5963: 22           ???  
5964: 53           ???  
5965: 76 98        ROR  $98,X
5967: AA           TAX  
5968: CB           ???  
5969: ED 7C 77     SBC  $777C
596C: 77           ???  
596D: 56 34        LSR  $34,X
596F: 43           ???  
5970: 64           ???  
5971: 87           ???  
5972: 88           DEY  
5973: 98           TYA  
5974: A9 DC        LDA  #$DC
5976: 7C           ???  
5977: 77           ???  
5978: 77           ???  
5979: 56 44        LSR  $44,X
597B: 44           ???  
597C: 65 87        ADC  $87
597E: 88           DEY  
597F: 88           DEY  
5980: A9 CB        LDA  #$CB
5982: 7C           ???  
5983: 77           ???  
5984: 67           ???  
5985: 56 44        LSR  $44,X
5987: 54           ???  
5988: 76 88        ROR  $88,X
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
59A0: 77           ???  
59A1: 77           ???  
59A2: 77           ???  
59A3: 88           DEY  
59A4: A9 AA        LDA  #$AA
59A6: 8C 67 56     STY  $5667
59A9: 55 65        EOR  $65,X
59AB: 66 77        ROR  $77
59AD: 77           ???  
59AE: 87           ???  
59AF: 98           TYA  
59B0: AA           TAX  
59B1: BB           ???  
59B2: 8C 77 56     STY  $5677
59B5: 55 55        EOR  $55,X
59B7: 66 66        ROR  $66
59B9: 76 87        ROR  $87,X
59BB: 98           TYA  
59BC: AA           TAX  
59BD: BB           ???  
59BE: 8C 77 66     STY  $6677
59C1: 66 66        ROR  $66
59C3: 66 77        ROR  $77
59C5: 77           ???  
59C6: 77           ???  
59C7: 88           DEY  
59C8: A9 BA        LDA  #$BA
59CA: 63           ???  
59CB: B3           ???  
59CC: 7C           ???  
59CD: 86 71        STX  $71
59CF: 38           SEC  
59D0: C6 63        DEC  $63
59D2: E3           ???  
59D3: 3C           ???  
59D4: 86 6D        STX  $6D
59D6: F0 70        BEQ  $5A48
59D8: 2C 36 65     BIT  $6536
59DB: 79 74 D1     ADC  $D174,Y
59DE: 99 4C 2C     STA  $2C4C,Y
59E1: 9D 33 9D     STA  $9D33,X
59E4: 9B           ???  
59E5: 3D 6C AC     AND  $AC6C,X
59E8: B9 8C 9D     LDA  $9D8C,Y
59EB: 93           ???  
59EC: 1C           ???  
59ED: C7           ???  
59EE: C5 D8        CMP  $D8
59F0: 99 4C A3     STA  $A34C,Y
59F3: 3B           ???  
59F4: 26 3B        ROL  $3B
59F6: DD 5A 1A     CMP  $1A5A,X
59F9: 8F           ???  
59FA: 37           ???  
59FB: 56 1C        LSR  $1C,X
59FD: A7           ???  
59FE: D1 66        CMP  ($66),Y
5A00: AC 64 73     LDY  $7364
5A03: 89           ???  
5A04: 6C 4E CB     JMP  ($CB4E)
5A07: 5D 95 CB     EOR  $CB95,X
5A0A: 8C 78 77     STY  $7778
5A0D: 88           DEY  
5A0E: 67           ???  
5A0F: 66 66        ROR  $66
5A11: 77           ???  
5A12: 88           DEY  
5A13: 87           ???  
5A14: 77           ???  
5A15: D9 8C 78     CMP  $788C,Y
5A18: 76 99        ROR  $99,X
5A1A: 47           ???  
5A1B: 54           ???  
5A1C: 77           ???  
5A1D: 77           ???  
5A1E: 77           ???  
5A1F: 87           ???  
5A20: 98           TYA  
5A21: DB           ???  
5A22: 8C 77 87     STY  $8777
5A25: 78           SEI  
5A26: 46 43        LSR  $43
5A28: 76 77        ROR  $77,X
5A2A: 66 87        ROR  $87
5A2C: A9 EC        LDA  #$EC
5A2E: 9C           ???  
5A2F: 78           SEI  
5A30: 76 88        ROR  $88,X
5A32: 57           ???  
5A33: 22           ???  
5A34: 54           ???  
5A35: 76 88        ROR  $88,X
5A37: 77           ???  
5A38: A8           TAY  
5A39: FC           ???  
5A3A: 9C           ???  
5A3B: 89           ???  
5A3C: 57           ???  
5A3D: 75 78        ADC  $78,X
5A3F: 55 24        EOR  $24,X
5A41: 62           ???  
5A42: BA           TSX  
5A43: 8A           TXA  
5A44: 86 FC        STX  $FC
5A46: 9C           ???  
5A47: 67           ???  
5A48: B8           CLV  
5A49: 49 51        EOR  #$51
5A4B: 89           ???  
5A4C: 35 32        AND  $32,X
5A4E: B8           CLV  
5A4F: AB           ???  
5A50: 78           SEI  
5A51: FA           ???  
5A52: 8C 89 66     STY  $6689
5A55: 89           ???  
5A56: 23           ???  
5A57: 76 55        ROR  $55,X
5A59: 56 75        LSR  $75,X
5A5B: FC           ???  
5A5C: 39 F6 6C     AND  $6CF6,Y
5A5F: B7           ???  
5A60: 39 96 26     AND  $2696,Y
5A63: 93           ???  
5A64: 19 B1 5B     ORA  $5BB1,Y
5A67: A5 AC        LDA  $AC
5A69: CA           DEX  
5A6A: 8C 66 77     STY  $7766
5A6D: 66 45        ROR  $45
5A6F: 65 35        ADC  $35
5A71: A5 58        LDA  $58
5A73: D9 8B E9     CMP  $E98B,Y
5A76: 7C           ???  
5A77: 89           ???  
5A78: 54           ???  
5A79: 77           ???  
5A7A: 33           ???  
5A7B: 66 56        ROR  $56
5A7D: A4 5A        LDY  $5A
5A7F: D6 7D        DEC  $7D,X
5A81: F5 7C        SBC  $7C,X
5A83: 88           DEY  
5A84: 46 76        LSR  $76
5A86: 46 65        LSR  $65
5A88: 67           ???  
5A89: 84 7B        STY  $7B
5A8B: B6 8C        LDX  $8C,Y
5A8D: D7           ???  
5A8E: 8C 76 58     STY  $5876
5A91: 74           ???  
5A92: 38           SEC  
5A93: 83           ???  
5A94: 48           PHA  
5A95: A5 69        LDA  $69
5A97: B8           CLV  
5A98: 8A           TXA  
5A99: C8           INY  
5A9A: 8C 86 58     STY  $5886
5A9D: 74           ???  
5A9E: 48           PHA  
5A9F: 83           ???  
5AA0: 49 A4        EOR  #$A4
5AA2: 5A           ???  
5AA3: B8           CLV  
5AA4: 8A           TXA  
5AA5: B8           CLV  
5AA6: 7C           ???  
5AA7: 77           ???  
5AA8: 77           ???  
5AA9: 66 67        ROR  $67
5AAB: 64           ???  
5AAC: 68           PLA  
5AAD: 85 7A        STA  $7A
5AAF: A7           ???  
5AB0: 9A           TXS  
5AB1: B7           ???  
5AB2: 7C           ???  
5AB3: 77           ???  
5AB4: 77           ???  
5AB5: 66 77        ROR  $77
5AB7: 64           ???  
5AB8: 58           CLI  
5AB9: 75 79        ADC  $79,X
5ABB: A7           ???  
5ABC: 9A           TXS  
5ABD: B8           CLV  
5ABE: 7C           ???  
5ABF: 77           ???  
5AC0: 77           ???  
5AC1: 77           ???  
5AC2: 76 66        ROR  $66,X
5AC4: 77           ???  
5AC5: 76 89        ROR  $89,X
5AC7: A7           ???  
5AC8: 9A           TXS  
5AC9: B7           ???  
5ACA: C3           ???  
5ACB: F1 38        SBC  ($38),Y
5ACD: 66 F9        ROR  $F9
5ACF: 38           SEC  
5AD0: 86 C3        STX  $C3
5AD2: 3D 70 3C     AND  $3C70,X
5AD5: C7           ???  
5AD6: E1 30        SBC  ($30,X)
5AD8: 23           ???  
5AD9: 4B           ???  
5ADA: 65 18        ADC  $18
5ADC: 1D CE 63     ORA  $63CE,X
5ADF: 3C           ???  
5AE0: 6C 70 2D     JMP  ($2D70)
5AE3: 16 3B        ASL  $3B,X
5AE5: 9F           ???  
5AE6: 71 9C        ADC  ($9C),Y
5AE8: E3           ???  
5AE9: 66 8D        ROR  $8D
5AEB: 33           ???  
5AEC: 1C           ???  
5AED: 07           ???  
5AEE: 63           ???  
5AEF: 1C           ???  
5AF0: CB           ???  
5AF1: E1 73        SBC  ($73,X)
5AF3: 34           ???  
5AF4: 1C           ???  
5AF5: 8F           ???  
5AF6: C3           ???  
5AF7: 98           TYA  
5AF8: CD 2A 31     CMP  $312A
5AFB: C7           ???  
5AFC: 66 59        ROR  $59
5AFE: 59 64 32     EOR  $3264,Y
5B01: 74           ???  
5B02: 53           ???  
5B03: DA           ???  
5B04: C8           INY  
5B05: B1 89        LDA  ($89),Y
5B07: 51 71        EOR  ($71),Y
5B09: 2A           ROL  
5B0A: 8B           ???  
5B0B: 65 C2        ADC  $C2
5B0D: C5 B1        CMP  $B1
5B0F: C3           ???  
5B10: 73           ???  
5B11: D3           ???  
5B12: 57           ???  
5B13: 8C 4A 4C     STY  $4C4A
5B16: 6D D7 78     ADC  $78D7
5B19: 34           ???  
5B1A: 3D C7 1D     AND  $1DC7,X
5B1D: 1E 67 CC     ASL  $CC67,X
5B20: 74           ???  
5B21: 3C           ???  
5B22: CB           ???  
5B23: 79 6A D7     ADC  $D76A,Y
5B26: 98           TYA  
5B27: 38           SEC  
5B28: 9C           ???  
5B29: E0 9C        CPX  #$9C
5B2B: 88           DEY  
5B2C: 68           PLA  
5B2D: 76 77        ROR  $77,X
5B2F: 66 66        ROR  $66
5B31: 56 65        LSR  $65,X
5B33: 87           ???  
5B34: A9 DB        LDA  #$DB
5B36: 9C           ???  
5B37: 9A           TXS  
5B38: 88           DEY  
5B39: 77           ???  
5B3A: 67           ???  
5B3B: 65 45        ADC  $45
5B3D: 44           ???  
5B3E: 54           ???  
5B3F: 86 CA        STX  $CA
5B41: FE 9C 99     INC  $999C,X
5B44: 78           SEI  
5B45: 77           ???  
5B46: 66 55        ROR  $55
5B48: 45 44        EOR  $44
5B4A: 43           ???  
5B4B: 86 DB        STX  $DB
5B4D: FE 8C 88     INC  $888C,X
5B50: 88           DEY  
5B51: 88           DEY  
5B52: 77           ???  
5B53: 56 35        LSR  $35,X
5B55: 32           ???  
5B56: 54           ???  
5B57: 97           ???  
5B58: DB           ???  
5B59: FE 8C 98     INC  $988C,X
5B5C: 89           ???  
5B5D: 88           DEY  
5B5E: 77           ???  
5B5F: 46 34        LSR  $34
5B61: 42           ???  
5B62: 54           ???  
5B63: 97           ???  
5B64: DB           ???  
5B65: FE 8C 98     INC  $988C,X
5B68: 89           ???  
5B69: 88           DEY  
5B6A: 67           ???  
5B6B: 56 34        LSR  $34,X
5B6D: 43           ???  
5B6E: 54           ???  
5B6F: 97           ???  
5B70: CB           ???  
5B71: FE 8C 88     INC  $888C,X
5B74: 88           DEY  
5B75: 77           ???  
5B76: 77           ???  
5B77: 56 45        LSR  $45,X
5B79: 44           ???  
5B7A: 54           ???  
5B7B: 97           ???  
5B7C: CB           ???  
5B7D: ED 8C 88     SBC  $888C
5B80: 89           ???  
5B81: 88           DEY  
5B82: 78           SEI  
5B83: 67           ???  
5B84: 45 44        EOR  $44
5B86: 54           ???  
5B87: 86 B9        STX  $B9
5B89: ED 9C 89     SBC  $899C
5B8C: 88           DEY  
5B8D: 88           DEY  
5B8E: 77           ???  
5B8F: 66 55        ROR  $55
5B91: 44           ???  
5B92: 55 87        EOR  $87,X
5B94: BA           TSX  
5B95: DC           ???  
5B96: AC AA 9A     LDY  $9AAA
5B99: 78           SEI  
5B9A: 66 56        ROR  $56
5B9C: 65 66        ADC  $66
5B9E: 55 76        EOR  $76,X
5BA0: A9 DC        LDA  #$DC
5BA2: 8C 98 AA     STY  $AA98
5BA5: BB           ???  
5BA6: 58           CLI  
5BA7: 22           ???  
5BA8: 65 67        ADC  $67
5BAA: 66 66        ROR  $66
5BAC: 97           ???  
5BAD: EC AC 78     CPX  $78AC
5BB0: A9 9B        LDA  #$9B
5BB2: 77           ???  
5BB3: 56 23        LSR  $23,X
5BB5: 63           ???  
5BB6: AA           TAX  
5BB7: 58           CLI  
5BB8: 85 FC        STA  $FC
5BBA: AC 99 AA     LDY  $AA99
5BBD: 79 76 78     ADC  $7876,Y
5BC0: 24 63        BIT  $63
5BC2: A9 68        LDA  #$68
5BC4: 85 EB        STA  $EB
5BC6: 8C 99 99     STY  $9999
5BC9: 77           ???  
5BCA: 77           ???  
5BCB: 77           ???  
5BCC: 45 54        EOR  $54
5BCE: 97           ???  
5BCF: 89           ???  
5BD0: 87           ???  
5BD1: CA           DEX  
5BD2: 8C 88 88     STY  $8888
5BD5: 88           DEY  
5BD6: 67           ???  
5BD7: 77           ???  
5BD8: 68           PLA  
5BD9: 54           ???  
5BDA: 97           ???  
5BDB: 89           ???  
5BDC: 87           ???  
5BDD: A9 8C        LDA  #$8C
5BDF: 77           ???  
5BE0: 98           TYA  
5BE1: 78           SEI  
5BE2: 77           ???  
5BE3: 78           SEI  
5BE4: 78           SEI  
5BE5: 66 87        ROR  $87
5BE7: 89           ???  
5BE8: 76 B8        ROR  $B8,X
5BEA: 6C 98 AA     JMP  ($AA98)
5BED: 9A           TXS  
5BEE: 68           PLA  
5BEF: 66 66        ROR  $66
5BF1: 66 46        ROR  $46
5BF3: 54           ???  
5BF4: A7           ???  
5BF5: FC           ???  
5BF6: 5C           ???  
5BF7: 75 A8        ADC  $A8,X
5BF9: BB           ???  
5BFA: 8A           TXA  
5BFB: 66 77        ROR  $77
5BFD: 87           ???  
5BFE: 35 32        AND  $32,X
5C00: A7           ???  
5C01: FD 5C 54     SBC  $545C,X
5C04: 98           TYA  
5C05: CA           DEX  
5C06: 8B           ???  
5C07: 45 87        EOR  $87
5C09: A8           TAY  
5C0A: 36 22        ROL  $22,X
5C0C: 95 FD        STA  $FD,X
5C0E: 5C           ???  
5C0F: 45 97        EOR  $97
5C11: B9 9B 47     LDA  $479B,Y
5C14: 97           ???  
5C15: B8           CLV  
5C16: 49 21        EOR  #$21
5C18: 84 FC        STY  $FC
5C1A: 6C 36 A7     JMP  ($A736)
5C1D: C9 8B        CMP  #$8B
5C1F: 46 97        LSR  $97
5C21: 97           ???  
5C22: 48           PHA  
5C23: 31 96        AND  ($96),Y
5C25: FC           ???  
5C26: 7C           ???  
5C27: 56 86        LSR  $86,X
5C29: BA           TSX  
5C2A: 9B           ???  
5C2B: 57           ???  
5C2C: 76 87        ROR  $87,X
5C2E: 57           ???  
5C2F: 34           ???  
5C30: 95 FC        STA  $FC,X
5C32: 7C           ???  
5C33: 66 86        ROR  $86
5C35: BA           TSX  
5C36: 9B           ???  
5C37: 57           ???  
5C38: 75 87        ADC  $87,X
5C3A: 57           ???  
5C3B: 35 A5        AND  $A5,X
5C3D: FB           ???  
5C3E: 6C 56 86     JMP  ($8656)
5C41: B9 AB 68     LDA  $68AB,Y
5C44: 54           ???  
5C45: 75 79        ADC  $79,X
5C47: 47           ???  
5C48: 84 FB        STY  $FB
5C4A: 6C 97 78     JMP  ($7897)
5C4D: 86 AA        STX  $AA
5C4F: 7B           ???  
5C50: 55 84        EOR  $84,X
5C52: 79 46 84     ADC  $8446,Y
5C55: FB           ???  
5C56: 6C 55 A8     JMP  ($A855)
5C59: 9B           ???  
5C5A: 88           DEY  
5C5B: AA           TAX  
5C5C: 57           ???  
5C5D: 43           ???  
5C5E: 77           ???  
5C5F: 68           PLA  
5C60: 85 EA        STA  $EA
5C62: 8C 88 98     STY  $9888
5C65: 99 78 76     STA  $7678,Y
5C68: 56 44        LSR  $44,X
5C6A: 56 88        LSR  $88,X
5C6C: A7           ???  
5C6D: EA           NOP  
5C6E: 9C           ???  
5C6F: 99 99 89     STA  $8999,Y
5C72: 67           ???  
5C73: 66 55        ROR  $55
5C75: 55 76        EOR  $76,X
5C77: 88           DEY  
5C78: A7           ???  
5C79: CA           DEX  
5C7A: 9C           ???  
5C7B: 99 99 89     STA  $8999,Y
5C7E: 56 65        LSR  $65,X
5C80: 56 56        LSR  $56,X
5C82: 65 A9        ADC  $A9
5C84: 79 D9 8C     ADC  $8CD9,Y
5C87: 99 77 88     STA  $8877,Y
5C8A: 46 75        LSR  $75
5C8C: 67           ???  
5C8D: 65 97        ADC  $97
5C8F: 89           ???  
5C90: 87           ???  
5C91: CA           DEX  
5C92: 8C 88 87     STY  $8788
5C95: 67           ???  
5C96: 66 66        ROR  $66
5C98: 66 76        ROR  $76
5C9A: 88           DEY  
5C9B: 88           DEY  
5C9C: 98           TYA  
5C9D: BA           TSX  
5C9E: 8C 78 77     STY  $7778
5CA1: 77           ???  
5CA2: 66 66        ROR  $66
5CA4: 76 87        ROR  $87,X
5CA6: 88           DEY  
5CA7: 88           DEY  
5CA8: 98           TYA  
5CA9: A9 8C        LDA  #$8C
5CAB: 78           SEI  
5CAC: 87           ???  
5CAD: 78           SEI  
5CAE: 54           ???  
5CAF: 67           ???  
5CB0: 56 65        LSR  $65,X
5CB2: 97           ???  
5CB3: 9A           TXS  
5CB4: 87           ???  
5CB5: DA           ???  
5CB6: AC 7A 76     LDY  $767A
5CB9: A9 16        LDA  #$16
5CBB: 41 67        EOR  ($67,X)
5CBD: 53           ???  
5CBE: 76 AA        ROR  $AA,X
5CC0: A9 FB        LDA  #$FB
5CC2: AC 8B 77     LDY  $778B
5CC5: C9 28        CMP  #$28
5CC7: 52           ???  
5CC8: 69 52        ADC  #$52
5CCA: 65 AA        ADC  $AA
5CCC: 99 D9 9C     STA  $9CD9,Y
5CCF: AA           TAX  
5CD0: 99 A9 59     STA  $59A9,Y
5CD3: 54           ???  
5CD4: 55 44        EOR  $44,X
5CD6: 65 98        ADC  $98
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
5CEA: 67           ???  
5CEB: 56 65        LSR  $65,X
5CED: 66 65        ROR  $65
5CEF: 99 88 B9     STA  $B988,Y
5CF2: 8C 99 88     STY  $8899
5CF5: 77           ???  
5CF6: 77           ???  
5CF7: 56 65        LSR  $65,X
5CF9: 77           ???  
5CFA: 66 98        ROR  $98
5CFC: 89           ???  
5CFD: B9 7C 88     LDA  $887C,Y
5D00: 77           ???  
5D01: 77           ???  
5D02: 77           ???  
5D03: 67           ???  
5D04: 76 88        ROR  $88,X
5D06: 77           ???  
5D07: 98           TYA  
5D08: 88           DEY  
5D09: A8           TAY  
5D0A: E3           ???  
5D0B: 71 38        ADC  ($38),Y
5D0D: CE 70 38     DEC  $3870
5D10: 9C           ???  
5D11: E3           ???  
5D12: 71 0C        ADC  ($0C),Y
5D14: 17           ???  
5D15: 8E 63 B9     STX  $B963
5D18: 38           SEC  
5D19: B5 8C        LDA  $8C,X
5D1B: 98           TYA  
5D1C: 99 67 55     STA  $5567,Y
5D1F: 66 45        ROR  $45
5D21: 64           ???  
5D22: 97           ???  
5D23: 99 96 FA     STA  $FA96,Y
5D26: AC AA AA     LDY  $AAAA
5D29: 89           ???  
5D2A: 45 65        EOR  $65
5D2C: 25 52        AND  $52
5D2E: 87           ???  
5D2F: 99 87 FB     STA  $FB87,Y
5D32: 8C A9 BB     STY  $BBA9
5D35: AA           TAX  
5D36: 46 85        LSR  $85
5D38: 37           ???  
5D39: 20 76 99     JSR  $9976
5D3C: 87           ???  
5D3D: FC           ???  
5D3E: 6C 77 CA     JMP  ($CA77)
5D41: BC 46 85     LDY  $8546,X
5D44: 48           PHA  
5D45: 20 75 A9     JSR  $A975
5D48: 88           DEY  
5D49: FB           ???  
5D4A: 7C           ???  
5D4B: 77           ???  
5D4C: 98           TYA  
5D4D: BB           ???  
5D4E: 68           PLA  
5D4F: 97           ???  
5D50: 36 31        ROL  $31,X
5D52: 86 79        STX  $79
5D54: 86 FC        STX  $FC
5D56: 7C           ???  
5D57: 87           ???  
5D58: 98           TYA  
5D59: AA           TAX  
5D5A: 78           SEI  
5D5B: 87           ???  
5D5C: 36 32        ROL  $32,X
5D5E: 86 78        STX  $78
5D60: 86 FC        STX  $FC
5D62: 8C 88 77     STY  $7788
5D65: 78           SEI  
5D66: 77           ???  
5D67: 77           ???  
5D68: 66 66        ROR  $66
5D6A: 77           ???  
5D6B: 77           ???  
5D6C: 97           ???  
5D6D: DB           ???  
5D6E: 8C 99 89     STY  $8999
5D71: 77           ???  
5D72: 66 56        ROR  $56
5D74: 44           ???  
5D75: 75 88        ADC  $88,X
5D77: 88           DEY  
5D78: A8           TAY  
5D79: DB           ???  
5D7A: 8C A9 AB     STY  $ABA9
5D7D: 68           PLA  
5D7E: 54           ???  
5D7F: 77           ???  
5D80: 36 53        ROL  $53,X
5D82: 97           ???  
5D83: 89           ???  
5D84: 88           DEY  
5D85: EB           ???  
5D86: 7C           ???  
5D87: 78           SEI  
5D88: 88           DEY  
5D89: 67           ???  
5D8A: 64           ???  
5D8B: 67           ???  
5D8C: 55 97        EOR  $97,X
5D8E: 88           DEY  
5D8F: 9A           TXS  
5D90: 88           DEY  
5D91: C8           INY  
5D92: 7C           ???  
5D93: 78           SEI  
5D94: 78           SEI  
5D95: 77           ???  
5D96: 65 66        ADC  $66
5D98: 54           ???  
5D99: 98           TYA  
5D9A: 79 B9 88     ADC  $88B9,Y
5D9D: C8           INY  
5D9E: 7C           ???  
5D9F: 78           SEI  
5DA0: 76 66        ROR  $66,X
5DA2: 76 67        ROR  $67,X
5DA4: 76 88        ROR  $88,X
5DA6: 77           ???  
5DA7: 98           TYA  
5DA8: 98           TYA  
5DA9: CA           DEX  
5DAA: 7C           ???  
5DAB: 77           ???  
5DAC: 88           DEY  
5DAD: 77           ???  
5DAE: 77           ???  
5DAF: 77           ???  
5DB0: 67           ???  
5DB1: 87           ???  
5DB2: 88           DEY  
5DB3: 99 98 A8     STA  $A898,Y
5DB6: AB           ???  
5DB7: 95 4E        STA  $4E,X
5DB9: AE 95 5C     LDX  $5C95
5DBC: 29 55        AND  #$55
5DBE: D5 6A        CMP  $6A,X
5DC0: B5 AA        LDA  $AA,X
5DC2: 56 96        LSR  $96,X
5DC4: 57           ???  
5DC5: 95 AD        STA  $AD,X
5DC7: 56 57        LSR  $57,X
5DC9: AA           TAX  
5DCA: 56 AB        LSR  $AB,X
5DCC: DC           ???  
5DCD: 2A           ROL  
5DCE: 9C           ???  
5DCF: 9A           TXS  
5DD0: 99 89 77     STA  $7789,Y
5DD3: 45 43        EOR  $43
5DD5: 46 65        LSR  $65
5DD7: A9 A9        LDA  #$A9
5DD9: DA           ???  
5DDA: 9C           ???  
5DDB: CB           ???  
5DDC: AB           ???  
5DDD: 79 66 44     ADC  $4466,Y
5DE0: 32           ???  
5DE1: 44           ???  
5DE2: 56 B7        LSR  $B7,X
5DE4: AB           ???  
5DE5: FA           ???  
5DE6: 9C           ???  
5DE7: 99 88 68     STA  $6888,Y
5DEA: 66 55        ROR  $55
5DEC: 44           ???  
5DED: 55 67        EOR  $67,X
5DEF: B7           ???  
5DF0: 9C           ???  
5DF1: E9 9C        SBC  #$9C
5DF3: 88           DEY  
5DF4: 77           ???  
5DF5: 67           ???  
5DF6: 55 55        EOR  $55,X
5DF8: 55 65        EOR  $65,X
5DFA: 67           ???  
5DFB: B7           ???  
5DFC: 9C           ???  
5DFD: E9 9C        SBC  #$9C
5DFF: 88           DEY  
5E00: 88           DEY  
5E01: 77           ???  
5E02: 57           ???  
5E03: 66 45        ROR  $45
5E05: 75 67        ADC  $67,X
5E07: A8           TAY  
5E08: 9A           TXS  
5E09: BA           TSX  
5E0A: 8C 78 77     STY  $7778
5E0D: 67           ???  
5E0E: 66 55        ROR  $55
5E10: 66 75        ROR  $75
5E12: 78           SEI  
5E13: A8           TAY  
5E14: AA           TAX  
5E15: B9 7C 78     LDA  $787C,Y
5E18: 77           ???  
5E19: 66 67        ROR  $67
5E1B: 64           ???  
5E1C: 68           PLA  
5E1D: 84 79        STY  $79
5E1F: A6 8A        LDX  $8A
5E21: C8           INY  
5E22: 7C           ???  
5E23: 78           SEI  
5E24: 77           ???  
5E25: 77           ???  
5E26: 77           ???  
5E27: 76 78        ROR  $78,X
5E29: 86 79        STX  $79
5E2B: 97           ???  
5E2C: 89           ???  
5E2D: A8           TAY  
5E2E: 7C           ???  
5E2F: 78           SEI  
5E30: 76 67        ROR  $67,X
5E32: 65 87        ADC  $87
5E34: 67           ???  
5E35: 98           TYA  
5E36: 68           PLA  
5E37: 97           ???  
5E38: 89           ???  
5E39: C9 7C        CMP  #$7C
5E3B: 78           SEI  
5E3C: 66 66        ROR  $66
5E3E: 65 87        ADC  $87
5E40: 67           ???  
5E41: 97           ???  
5E42: 68           PLA  
5E43: 97           ???  
5E44: 9A           TXS  
5E45: DA           ???  
5E46: 8C BB 8A     STY  $8ABB
5E49: 34           ???  
5E4A: A6 79        LDX  $79
5E4C: 25 51        AND  $51
5E4E: 77           ???  
5E4F: 87           ???  
5E50: 99 FC 8C     STA  $8CFC,Y
5E53: 67           ???  
5E54: 55 A7        EOR  $A7,X
5E56: DC           ???  
5E57: 6B           ???  
5E58: 22           ???  
5E59: 52           ???  
5E5A: 76 68        ROR  $68,X
5E5C: A7           ???  
5E5D: FB           ???  
5E5E: 8C 45 96     STY  $9645
5E61: BA           TSX  
5E62: 88           DEY  
5E63: 47           ???  
5E64: 87           ???  
5E65: 77           ???  
5E66: 34           ???  
5E67: 43           ???  
5E68: B8           CLV  
5E69: FD 6C 45     SBC  $456C,X
5E6C: 86 CA        STX  $CA
5E6E: BC 38 53     LDY  $5338,X
5E71: 86 57        STX  $57
5E73: 44           ???  
5E74: 96 FD        STX  $FD,Y
5E76: 6C 66 87     JMP  ($8766)
5E79: A9 87        LDA  #$87
5E7B: 47           ???  
5E7C: 87           ???  
5E7D: 77           ???  
5E7E: 45 44        EOR  $44
5E80: B8           CLV  
5E81: FD 7C 66     SBC  $667C,X
5E84: 87           ???  
5E85: 9A           TXS  
5E86: 88           DEY  
5E87: 57           ???  
5E88: 86 66        STX  $66
5E8A: 46 54        LSR  $54
5E8C: B8           CLV  
5E8D: FC           ???  
5E8E: 7C           ???  
5E8F: 78           SEI  
5E90: 87           ???  
5E91: 98           TYA  
5E92: 89           ???  
5E93: 58           CLI  
5E94: 65 76        ADC  $76
5E96: 67           ???  
5E97: 45 97        EOR  $97
5E99: FC           ???  
5E9A: 7C           ???  
5E9B: 75 CB        ADC  $CB,X
5E9D: 6A           ROR  
5E9E: 53           ???  
5E9F: A7           ???  
5EA0: 6A           ROR  
5EA1: 34           ???  
5EA2: 64           ???  
5EA3: 88           DEY  
5EA4: 87           ???  
5EA5: FB           ???  
5EA6: 8C BA 69     STY  $69BA
5EA9: A7           ???  
5EAA: 58           CLI  
5EAB: 64           ???  
5EAC: 67           ???  
5EAD: 55 65        EOR  $65,X
5EAF: 99 76 FB     STA  $FB76,Y
5EB2: 9C           ???  
5EB3: A9 79        LDA  #$79
5EB5: 77           ???  
5EB6: 77           ???  
5EB7: 66 66        ROR  $66
5EB9: 56 55        LSR  $55,X
5EBB: B8           CLV  
5EBC: 79 F9 8C     ADC  $8CF9,Y
5EBF: 78           SEI  
5EC0: 77           ???  
5EC1: 66 65        ROR  $65
5EC3: 77           ???  
5EC4: 77           ???  
5EC5: 78           SEI  
5EC6: 77           ???  
5EC7: 88           DEY  
5EC8: 98           TYA  
5EC9: BA           TSX  
5ECA: 8C 78 77     STY  $7778
5ECD: 66 66        ROR  $66
5ECF: 77           ???  
5ED0: 77           ???  
5ED1: 77           ???  
5ED2: 77           ???  
5ED3: 88           DEY  
5ED4: 98           TYA  
5ED5: A9 8C        LDA  #$8C
5ED7: 77           ???  
5ED8: 77           ???  
5ED9: 66 66        ROR  $66
5EDB: 77           ???  
5EDC: 77           ???  
5EDD: 77           ???  
5EDE: 78           SEI  
5EDF: 98           TYA  
5EE0: 99 A9 8C     STA  $8CA9,Y
5EE3: 77           ???  
5EE4: 77           ???  
5EE5: 67           ???  
5EE6: 76 77        ROR  $77,X
5EE8: 77           ???  
5EE9: 78           SEI  
5EEA: 88           DEY  
5EEB: 88           DEY  
5EEC: 98           TYA  
5EED: A9 93        LDA  #$93
5EEF: 8E 79 CC     STX  $CC79
5EF2: F1 CC        SBC  ($CC),Y
5EF4: CE C9 19     DEC  $19C9
5EF7: CF           ???  
5EF8: 39 CF 39     AND  $39CF,Y
5EFB: 9C           ???  
5EFC: 99 99 7C     STA  $7C99,Y
5EFF: 87           ???  
5F00: 67           ???  
5F01: 77           ???  
5F02: 87           ???  
5F03: 66 78        ROR  $78
5F05: 87           ???  
5F06: 87           ???  
5F07: 79 99 A7     ADC  $A799,Y
5F0A: 7C           ???  
5F0B: 87           ???  
5F0C: 56 77        LSR  $77,X
5F0E: 67           ???  
5F0F: 64           ???  
5F10: 79 87 87     ADC  $8787,Y
5F13: 99 89 B7     STA  $B789,Y
5F16: 8C 67 66     STY  $6667
5F19: 67           ???  
5F1A: 66 65        ROR  $65
5F1C: 67           ???  
5F1D: 77           ???  
5F1E: 85 AB        STA  $AB
5F20: 78           SEI  
5F21: E8           INX  
5F22: 8C 77 87     STY  $8777
5F25: 67           ???  
5F26: 76 77        ROR  $77,X
5F28: 77           ???  
5F29: 78           SEI  
5F2A: 76 98        ROR  $98,X
5F2C: 88           DEY  
5F2D: B9 8C 78     LDA  $788C,Y
5F30: 77           ???  
5F31: 67           ???  
5F32: 76 77        ROR  $77,X
5F34: 87           ???  
5F35: 88           DEY  
5F36: 77           ???  
5F37: 88           DEY  
5F38: 88           DEY  
5F39: A9 8C        LDA  #$8C
5F3B: 87           ???  
5F3C: 68           PLA  
5F3D: 66 76        ROR  $76
5F3F: 77           ???  
5F40: 77           ???  
5F41: 98           TYA  
5F42: 78           SEI  
5F43: 97           ???  
5F44: 78           SEI  
5F45: C8           INY  
5F46: 8C C9 4A     STY  $4AC9
5F49: 85 88        STA  $88
5F4B: 66 47        ROR  $47
5F4D: 83           ???  
5F4E: 79 76 88     ADC  $8876,Y
5F51: FA           ???  
5F52: 8C A7 69     STY  $69A7
5F55: 96 AA        STX  $AA,Y
5F57: 68           PLA  
5F58: 26 A2        ROL  $A2
5F5A: 5A           ???  
5F5B: 24 95        BIT  $95
5F5D: FC           ???  
5F5E: 7C           ???  
5F5F: A7           ???  
5F60: 69 95        ADC  #$95
5F62: AA           TAX  
5F63: 89           ???  
5F64: 37           ???  
5F65: A2 5A        LDX  #$5A
5F67: 34           ???  
5F68: 85 FB        STA  $FB
5F6A: 5C           ???  
5F6B: A7           ???  
5F6C: 7A           ???  
5F6D: 76 99        ROR  $99,X
5F6F: A9 27        LDA  #$27
5F71: 92           ???  
5F72: 6A           ROR  
5F73: 34           ???  
5F74: 95 FB        STA  $FB,X
5F76: 8C AA 66     STY  $66AA
5F79: B8           CLV  
5F7A: 69 65        ADC  #$65
5F7C: 77           ???  
5F7D: 55 65        EOR  $65,X
5F7F: 88           DEY  
5F80: 87           ???  
5F81: EA           NOP  
5F82: 8C 78 66     STY  $6678
5F85: 77           ???  
5F86: 67           ???  
5F87: 65 77        ADC  $77
5F89: 66 87        ROR  $87
5F8B: 89           ???  
5F8C: 98           TYA  
5F8D: AA           TAX  
5F8E: 8C 67 86     STY  $8667
5F91: 78           SEI  
5F92: 55 66        EOR  $66,X
5F94: 76 66        ROR  $66,X
5F96: 75 AA        ADC  $AA,X
5F98: 88           DEY  
5F99: EA           NOP  
5F9A: 9C           ???  
5F9B: 68           PLA  
5F9C: 76 78        ROR  $78,X
5F9E: 55 66        EOR  $66,X
5FA0: 76 56        ROR  $56,X
5FA2: 75 AB        ADC  $AB,X
5FA4: 88           DEY  
5FA5: EA           NOP  
5FA6: 8C 67 76     STY  $7667
5FA9: 78           SEI  
5FAA: 55 76        EOR  $76,X
5FAC: 67           ???  
5FAD: 76 76        ROR  $76,X
5FAF: 9A           TXS  
5FB0: 88           DEY  
5FB1: E9 59        SBC  #$59
5FB3: 95 A5        STA  $A5,X
5FB5: A5 A5        LDA  $A5
5FB7: 34           ???  
5FB8: AD DA 31     LDA  $31DA
5FBB: 99 35 AE     STA  $AE35,Y
5FBE: 35 29        AND  $29,X
5FC0: 95 B4        STA  $B4,X
5FC2: 73           ???  
5FC3: 2B           ???  
5FC4: 95 AA        STA  $AA,X
5FC6: 55 AD        EOR  $AD,X
5FC8: D5 A5        CMP  $A5,X
5FCA: 57           ???  
5FCB: 69 B5        ADC  #$B5
5FCD: 38           SEC  
5FCE: 94 86        STY  $86,X
5FD0: E7           ???  
5FD1: AD 7C 98     LDA  $987C
5FD4: BB           ???  
5FD5: 36 73        ROL  $73,X
5FD7: 59 34 84     EOR  $8434,Y
5FDA: 86 89        STX  $89
5FDC: 99 FA 8C     STA  $8CFA,Y
5FDF: 98           TYA  
5FE0: CC 59 72     CPY  $7259
5FE3: 59 13 62     EOR  $6213,Y
5FE6: 86 9B        STX  $9B
5FE8: 87           ???  
5FE9: FB           ???  
5FEA: AC 89 98     LDY  $9889
5FED: 78           SEI  
5FEE: B9 49 11     LDA  $1149,Y
5FF1: 73           ???  
5FF2: 98           TYA  
5FF3: 7A           ???  
5FF4: 86 FA        STX  $FA
5FF6: 7C           ???  
5FF7: 87           ???  
5FF8: A8           TAY  
5FF9: 9A           TXS  
5FFA: 78           SEI  
5FFB: 56 64        LSR  $64,X
5FFD: 98           TYA  
5FFE: 46 45        LSR  $45
6000: A6 FC        LDX  $FC
6002: 7C           ???  
6003: 98           TYA  
6004: A9 7A        LDA  #$7A
6006: 45 54        EOR  $54
6008: 65 97        ADC  $97
600A: 57           ???  
600B: 67           ???  
600C: B8           CLV  
600D: EA           NOP  
600E: 9C           ???  
600F: 99 78 66     STA  $6678,Y
6012: 86 67        STX  $67
6014: 44           ???  
6015: 75 88        ADC  $88,X
6017: 89           ???  
6018: 98           TYA  
6019: CA           DEX  
601A: AC AA 8A     LDY  $8AAA
601D: 66 87        ROR  $87
601F: 58           CLI  
6020: 33           ???  
6021: 74           ???  
6022: 88           DEY  
6023: 78           SEI  
6024: 97           ???  
6025: DA           ???  
6026: 9C           ???  
6027: BA           TSX  
6028: 9A           TXS  
6029: 67           ???  
602A: 86 58        STX  $58
602C: 33           ???  
602D: 84 79        STY  $79
602F: 78           SEI  
6030: 87           ???  
6031: FA           ???  
6032: 8C 98 89     STY  $8998
6035: 77           ???  
6036: 77           ???  
6037: 67           ???  
6038: 55 75        EOR  $75,X
603A: 98           TYA  
603B: 78           SEI  
603C: 97           ???  
603D: CA           DEX  
603E: 71 38        ADC  ($38),Y
6040: 1E 8F 31     ASL  $318F,X
6043: E7           ???  
6044: 18           CLC  
6045: 77           ???  
6046: 1B           ???  
6047: 87           ???  
6048: B9 91 73     LDA  $7391,Y
604B: 8C 63 9C     STY  $9C63
604E: 7C           ???  
604F: 89           ???  
6050: 67           ???  
6051: 87           ???  
6052: CA           DEX  
6053: 7B           ???  
6054: 13           ???  
6055: 62           ???  
6056: 77           ???  
6057: 78           SEI  
6058: 97           ???  
6059: FA           ???  
605A: 8C 88 88     STY  $8888
605D: 78           SEI  
605E: 77           ???  
605F: 57           ???  
6060: 54           ???  
6061: 86 78        STX  $78
6063: 77           ???  
6064: 97           ???  
6065: FB           ???  
6066: 7C           ???  
6067: 77           ???  
6068: 77           ???  
6069: 77           ???  
606A: 77           ???  
606B: 67           ???  
606C: 77           ???  
606D: 98           TYA  
606E: 78           SEI  
606F: 88           DEY  
6070: 88           DEY  
6071: B9 7C 77     LDA  $777C,Y
6074: 77           ???  
6075: 78           SEI  
6076: 77           ???  
6077: 67           ???  
6078: 76 88        ROR  $88,X
607A: 88           DEY  
607B: 88           DEY  
607C: 88           DEY  
607D: A9 7C        LDA  #$7C
607F: 77           ???  
6080: 77           ???  
6081: 78           SEI  
6082: 77           ???  
6083: 66 66        ROR  $66
6085: 87           ???  
6086: 88           DEY  
6087: 88           DEY  
6088: 88           DEY  
6089: A9 9C        LDA  #$9C
608B: A9 8A        LDA  #$8A
608D: 77           ???  
608E: 67           ???  
608F: 66 67        ROR  $67
6091: 53           ???  
6092: 87           ???  
6093: 68           PLA  
6094: 86 FB        STX  $FB
6096: 9C           ???  
6097: 87           ???  
6098: AA           TAX  
6099: 8A           TXA  
609A: 45 96        EOR  $96
609C: 59 53 66     EOR  $6653,Y
609F: 76 98        ROR  $98,X
60A1: DB           ???  
60A2: 8C A9 9A     STY  $9AA9
60A5: 78           SEI  
60A6: 66 98        ROR  $98
60A8: 47           ???  
60A9: 53           ???  
60AA: 77           ???  
60AB: 66 97        ROR  $97
60AD: EB           ???  
60AE: 8C 99 89     STY  $8999
60B1: 88           DEY  
60B2: 87           ???  
60B3: 78           SEI  
60B4: 55 65        EOR  $65,X
60B6: 76 67        ROR  $67,X
60B8: 86 EB        STX  $EB
60BA: 8C 99 88     STY  $8899
60BD: 88           DEY  
60BE: 88           DEY  
60BF: 67           ???  
60C0: 55 65        EOR  $65,X
60C2: 77           ???  
60C3: 66 97        ROR  $97
60C5: DB           ???  
60C6: 9C           ???  
60C7: 89           ???  
60C8: 88           DEY  
60C9: 88           DEY  
60CA: 78           SEI  
60CB: 56 65        LSR  $65,X
60CD: 66 66        ROR  $66
60CF: 76 97        ROR  $97,X
60D1: CB           ???  
60D2: 9C           ???  
60D3: 99 88 88     STA  $8888,Y
60D6: 78           SEI  
60D7: 66 55        ROR  $55
60D9: 65 77        ADC  $77
60DB: 77           ???  
60DC: 97           ???  
60DD: DB           ???  
60DE: 9C           ???  
60DF: 9A           TXS  
60E0: 78           SEI  
60E1: 76 88        ROR  $88,X
60E3: 67           ???  
60E4: 45 54        EOR  $54
60E6: 87           ???  
60E7: 78           SEI  
60E8: 87           ???  
60E9: EB           ???  
60EA: 8C BA 8A     STY  $8ABA
60ED: 77           ???  
60EE: 88           DEY  
60EF: 57           ???  
60F0: 34           ???  
60F1: 54           ???  
60F2: 98           TYA  
60F3: 89           ???  
60F4: 87           ???  
60F5: CA           DEX  
60F6: 9C           ???  
60F7: 99 89 78     STA  $7889,Y
60FA: 77           ???  
60FB: 56 45        LSR  $45,X
60FD: 54           ???  
60FE: 87           ???  
60FF: 99 98 CA     STA  $CA98,Y
6102: 8C 88 77     STY  $7788
6105: 77           ???  
6106: 66 66        ROR  $66
6108: 66 66        ROR  $66
610A: 76 99        ROR  $99,X
610C: 98           TYA  
610D: CA           DEX  
610E: 8C 99 89     STY  $8999
6111: 78           SEI  
6112: 55 66        EOR  $66,X
6114: 56 65        LSR  $65,X
6116: 86 99        STX  $99
6118: 88           DEY  
6119: DA           ???  
611A: 8C 88 78     STY  $7888
611D: 77           ???  
611E: 77           ???  
611F: 77           ???  
6120: 66 76        ROR  $76
6122: 77           ???  
6123: 88           DEY  
6124: 88           DEY  
6125: CA           DEX  
6126: 8C 78 87     STY  $8778
6129: 67           ???  
612A: 65 77        ADC  $77
612C: 77           ???  
612D: 88           DEY  
612E: 77           ???  
612F: 88           DEY  
6130: 98           TYA  
6131: AA           TAX  
6132: 8C 78 87     STY  $8778
6135: 67           ???  
6136: 65 77        ADC  $77
6138: 77           ???  
6139: 88           DEY  
613A: 77           ???  
613B: 88           DEY  
613C: 98           TYA  
613D: AA           TAX  
613E: 7C           ???  
613F: 77           ???  
6140: 77           ???  
6141: 67           ???  
6142: 76 77        ROR  $77,X
6144: 77           ???  
6145: 88           DEY  
6146: 77           ???  
6147: 88           DEY  
6148: 99 A9 07     STA  $07A9,Y
614B: 87           ???  
614C: E1 C3        SBC  ($C3,X)
614E: 83           ???  
614F: C3           ???  
6150: F1 70        SBC  ($70),Y
6152: C3           ???  
6153: 17           ???  
6154: 8E 83 C1     STX  $C183
6157: F1 99        SBC  ($99),Y
6159: 61 4F        ADC  ($4F,X)
615B: B8           CLV  
615C: F9 98 71     SBC  $7198,Y
615F: 5E 9C 9E     LSR  $9E9C,X
6162: 9B           ???  
6163: 9A           TXS  
6164: 13           ???  
6165: 8F           ???  
6166: E1 E2        SBC  ($E2,X)
6168: 99 53 C7     STA  $C753,Y
616B: C1 C3        CMP  ($C3,X)
616D: 4C 79 32     JMP  $3279
6170: B3           ???  
6171: 72           ???  
6172: 3D 63 26     AND  $2663,X
6175: 87           ???  
6176: C1 25        CMP  ($25,X)
6178: 0B           ???  
6179: 9B           ???  
617A: 89           ???  
617B: 07           ???  
617C: 1E 83 65     ASL  $6583,X
617F: 79 4C DC     ADC  $DC4C,Y
6182: 19 99 62     ORA  $6299,Y
6185: E0 25        CPX  #$25
6187: 79 D9 71     ADC  $71D9,Y
618A: C7           ???  
618B: C7           ???  
618C: 71 9A        ADC  ($9A),Y
618E: 33           ???  
618F: 0F           ???  
6190: 79 71 C5     ADC  $C571,Y
6193: 69 4C        ADC  #$4C
6195: 9C           ???  
6196: 71 70        ADC  ($70),Y
6198: 8E C3 CD     STX  $CDC3
619B: 98           TYA  
619C: C5 C3        CMP  $C3
619E: 31 CE        AND  ($CE),Y
61A0: 0F           ???  
61A1: 1F           ???  
61A2: 47           ???  
61A3: 0B           ???  
61A4: 55 53        EOR  $53,X
61A6: 55 AB        EOR  $AB,X
61A8: 72           ???  
61A9: C8           INY  
61AA: F1 CA        SBC  ($CA),Y
61AC: 92           ???  
61AD: AA           TAX  
61AE: 56 D5        LSR  $D5,X
61B0: 54           ???  
61B1: AD A9 5A     LDA  $5AA9
61B4: B5 AA        LDA  $AA,X
61B6: 54           ???  
61B7: 55 55        EOR  $55,X
61B9: D5 AB        CMP  $AB,X
61BB: 4A           LSR  
61BC: AA           TAX  
61BD: 2A           ROL  
61BE: 55 B5        EOR  $B5,X
61C0: 5A           ???  
61C1: 55 A9        EOR  $A9,X
61C3: AA           TAX  
61C4: AA           TAX  
61C5: 4A           LSR  
61C6: 55 D5        EOR  $D5,X
61C8: 4A           LSR  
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
61E2: 57           ???  
61E3: AD 4A 2B     LDA  $2B4A
61E6: 55 59        EOR  $59,X
61E8: D5 AA        CMP  $AA,X
61EA: 95 5E        STA  $5E,X
61EC: A5 A2        LDA  $A2
61EE: 54           ???  
61EF: A5 54        LDA  $54
61F1: AD 53 5A     LDA  $5A53
61F4: D5 AA        CMP  $AA,X
61F6: 54           ???  
61F7: B8           CLV  
61F8: 16 87        ASL  $87,X
61FA: 5C           ???  
61FB: BA           TSX  
61FC: 8A           TXA  
61FD: 66 86        ROR  $86
61FF: 28           PLP  
6200: 81 69        STA  ($69,X)
6202: 43           ???  
6203: CC 87 F8     CPY  $F887
6206: 6C BA 89     JMP  ($89BA)
6209: 67           ???  
620A: 76 38        ROR  $38,X
620C: 73           ???  
620D: 78           SEI  
620E: 54           ???  
620F: AB           ???  
6210: 88           DEY  
6211: E8           INX  
6212: 8C A9 8A     STY  $8AA9
6215: 77           ???  
6216: 67           ???  
6217: 56 64        LSR  $64,X
6219: 66 55        ROR  $55
621B: CA           DEX  
621C: 69 E8        ADC  #$E8
621E: 9C           ???  
621F: AA           TAX  
6220: 89           ???  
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
622F: 44           ???  
6230: 76 45        ROR  $45,X
6232: 85 9B        STA  $9B
6234: 66 EA        ROR  $EA
6236: 9C           ???  
6237: 99 AA 79     STA  $79AA,Y
623A: 66 66        ROR  $66
623C: 56 44        LSR  $44,X
623E: 96 8A        STX  $8A,Y
6240: 76 FA        ROR  $FA,X
6242: 9C           ???  
6243: 99 89 77     STA  $7789,Y
6246: 77           ???  
6247: 67           ???  
6248: 55 65        EOR  $65,X
624A: 87           ???  
624B: 78           SEI  
624C: 86 DB        STX  $DB
624E: 8C 99 78     STY  $7899
6251: 77           ???  
6252: 88           DEY  
6253: 67           ???  
6254: 55 76        EOR  $76,X
6256: 77           ???  
6257: 77           ???  
6258: 87           ???  
6259: CA           DEX  
625A: 8C 88 88     STY  $8888
625D: 88           DEY  
625E: 77           ???  
625F: 67           ???  
6260: 66 77        ROR  $77
6262: 77           ???  
6263: 77           ???  
6264: 87           ???  
6265: BA           TSX  
6266: 8C 99 AA     STY  $AA99
6269: 79 56 54     ADC  $5456,Y
626C: 76 77        ROR  $77,X
626E: 77           ???  
626F: 77           ???  
6270: 98           TYA  
6271: CB           ???  
6272: 9C           ???  
6273: 99 99 89     STA  $8999,Y
6276: 67           ???  
6277: 55 66        EOR  $66,X
6279: 76 77        ROR  $77,X
627B: 66 97        ROR  $97
627D: DB           ???  
627E: 8C 99 78     STY  $7899
6281: 97           ???  
6282: 9A           TXS  
6283: 36 64        ROL  $64,X
6285: 87           ???  
6286: 67           ???  
6287: 55 96        EOR  $96,X
6289: FC           ???  
628A: 5C           ???  
628B: C8           INY  
628C: 8B           ???  
628D: 55 B9        EOR  $B9,X
628F: 69 55        ADC  #$55
6291: 55 97        EOR  $97,X
6293: 46 84        LSR  $84
6295: FD 8C 78     SBC  $788C,X
6298: 98           TYA  
6299: 9A           TXS  
629A: 45 96        EOR  $96
629C: 79 45 75     ADC  $7545,Y
629F: 88           DEY  
62A0: 87           ???  
62A1: DA           ???  
62A2: 8C 78 98     STY  $9878
62A5: 89           ???  
62A6: 56 86        LSR  $86,X
62A8: 78           SEI  
62A9: 55 76        EOR  $76,X
62AB: 88           DEY  
62AC: 87           ???  
62AD: C9 8C        CMP  #$8C
62AF: 88           DEY  
62B0: 88           DEY  
62B1: 77           ???  
62B2: 66 77        ROR  $77
62B4: 77           ???  
62B5: 77           ???  
62B6: 77           ???  
62B7: 88           DEY  
62B8: 76 D9        ROR  $D9,X
62BA: 8C 88 77     STY  $7788
62BD: 77           ???  
62BE: 76 77        ROR  $77,X
62C0: 77           ???  
62C1: 88           DEY  
62C2: 67           ???  
62C3: 87           ???  
62C4: 88           DEY  
62C5: A9 3D        LDA  #$3D
62C7: 7C           ???  
62C8: F0 C3        BEQ  $628D
62CA: 07           ???  
62CB: 0F           ???  
62CC: 1E 3E 7C     ASL  $7C3E,X
62CF: 88           DEY  
62D0: 67           ???  
62D1: 77           ???  
62D2: 67           ???  
62D3: 76 78        ROR  $78,X
62D5: 88           DEY  
62D6: 88           DEY  
62D7: 87           ???  
62D8: 98           TYA  
62D9: A9 7C        LDA  #$7C
62DB: 88           DEY  
62DC: 78           SEI  
62DD: 77           ???  
62DE: 66 76        ROR  $76
62E0: 77           ???  
62E1: 88           DEY  
62E2: 88           DEY  
62E3: 88           DEY  
62E4: 88           DEY  
62E5: A9 8C        LDA  #$8C
62E7: 88           DEY  
62E8: 78           SEI  
62E9: 66 76        ROR  $76
62EB: 77           ???  
62EC: 56 97        LSR  $97,X
62EE: 78           SEI  
62EF: 87           ???  
62F0: 98           TYA  
62F1: DA           ???  
62F2: 9C           ???  
62F3: 88           DEY  
62F4: 99 9A 57     STA  $579A,Y
62F7: 54           ???  
62F8: 66 77        ROR  $77
62FA: 45 65        EOR  $65
62FC: B9 FC 9C     LDA  $9CFC,Y
62FF: A9 89        LDA  #$89
6301: 77           ???  
6302: 66 66        ROR  $66
6304: 77           ???  
6305: 66 55        ROR  $55
6307: 65 B8        ADC  $B8
6309: FD 8C 88     SBC  $888C,X
630C: 77           ???  
630D: 67           ???  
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
6321: DC           ???  
6322: 8C 77 67     STY  $6777
6325: 66 77        ROR  $77
6327: 77           ???  
6328: 67           ???  
6329: 66 76        ROR  $76
632B: 87           ???  
632C: A9 CB        LDA  #$CB
632E: AC 9A 78     LDY  $789A
6331: 66 86        ROR  $86
6333: 68           PLA  
6334: 23           ???  
6335: 64           ???  
6336: 87           ???  
6337: 78           SEI  
6338: 97           ???  
6339: FC           ???  
633A: 9C           ???  
633B: BA           TSX  
633C: AB           ???  
633D: 68           PLA  
633E: 65 88        ADC  $88
6340: 15 41        ORA  $41,X
6342: 87           ???  
6343: 99 88 FB     STA  $FB88,Y
6346: 6C 87 A9     JMP  ($A987)
6349: DB           ???  
634A: 59 75 26     EOR  $2675,Y
634D: 40           RTI  
634E: A7           ???  
634F: 8A           TXA  
6350: 76 FB        ROR  $FB,X
6352: 6C B7 79     JMP  ($79B7)
6355: 87           ???  
6356: 98           TYA  
6357: 88           DEY  
6358: 56 64        LSR  $64,X
635A: 66 66        ROR  $66
635C: 96 FC        STX  $FC,Y
635E: 7C           ???  
635F: 87           ???  
6360: 88           DEY  
6361: 99 78 55     STA  $5578,Y
6364: 44           ???  
6365: 86 88        STX  $88
6367: 89           ???  
6368: 88           DEY  
6369: C9 8C        CMP  #$8C
636B: 77           ???  
636C: 78           SEI  
636D: 77           ???  
636E: 66 66        ROR  $66
6370: 77           ???  
6371: 98           TYA  
6372: 78           SEI  
6373: 77           ???  
6374: 88           DEY  
6375: B9 8C 87     LDA  $878C,Y
6378: 78           SEI  
6379: 67           ???  
637A: 65 66        ADC  $66
637C: 77           ???  
637D: 98           TYA  
637E: 78           SEI  
637F: 77           ???  
6380: 88           DEY  
6381: BA           TSX  
6382: 8C 88 77     STY  $7788
6385: 67           ???  
6386: 65 66        ADC  $66
6388: 87           ???  
6389: 99 67 87     STA  $8767,Y
638C: 88           DEY  
638D: BA           TSX  
638E: 9C           ???  
638F: 9A           TXS  
6390: 78           SEI  
6391: A8           TAY  
6392: 79 34 43     ADC  $4334,Y
6395: 65 A8        ADC  $A8
6397: 79 86 FC     ADC  $FC86,Y
639A: 9C           ???  
639B: BC 68 76     LDY  $7668,X
639E: 88           DEY  
639F: 57           ???  
63A0: 34           ???  
63A1: 54           ???  
63A2: B8           CLV  
63A3: 7A           ???  
63A4: 75 FB        ADC  $FB,X
63A6: 8C AA 89     STY  $89AA
63A9: 88           DEY  
63AA: 78           SEI  
63AB: 66 45        ROR  $45
63AD: 43           ???  
63AE: B8           CLV  
63AF: 7B           ???  
63B0: 64           ???  
63B1: FA           ???  
63B2: 3D 1E 0E     AND  $0E1E,X
63B5: C7           ???  
63B6: E1 F1        SBC  ($F1,X)
63B8: 58           CLI  
63B9: 2C 55 15     BIT  $1555
63BC: 1E A7 E5     ASL  $E5A7,X
63BF: 52           ???  
63C0: 58           CLI  
63C1: AC F3 54     LDY  $54F3
63C4: BD AA 5A     LDA  $5AAA,X
63C7: AB           ???  
63C8: B5 56        LDA  $56,X
63CA: AB           ???  
63CB: 2C 55 AB     BIT  $AB55
63CE: 55 5A        EOR  $5A,X
63D0: 55 55        EOR  $55,X
63D2: B7           ???  
63D3: 4A           LSR  
63D4: B5 AA        LDA  $AA,X
63D6: A3           ???  
63D7: AA           TAX  
63D8: 54           ???  
63D9: 55 69        EOR  $69,X
63DB: 55 AA        EOR  $AA,X
63DD: AA           TAX  
63DE: 56 D7        LSR  $D7,X
63E0: 6A           ROR  
63E1: 55 53        EOR  $53,X
63E3: BD D2 AA     LDA  $AAD2,X
63E6: 5A           ???  
63E7: 55 2B        EOR  $2B,X
63E9: 4B           ???  
63EA: 57           ???  
63EB: 55 A9        EOR  $A9,X
63ED: DA           ???  
63EE: 54           ???  
63EF: 4A           LSR  
63F0: A9 2A        LDA  #$2A
63F2: 53           ???  
63F3: A9 B5        LDA  #$B5
63F5: 2A           ROL  
63F6: 55 55        EOR  $55,X
63F8: B5 58        LDA  $58,X
63FA: 57           ???  
63FB: 95 A5        STA  $A5,X
63FD: AA           TAX  
63FE: 5A           ???  
63FF: AD EA 4A     LDA  $4AEA
6402: 4B           ???  
6403: 4D 95 AA     EOR  $AA95
6406: D5 E1        CMP  $E1,X
6408: 2A           ROL  
6409: 1E C9 99     ASL  $99C9,X
640C: 99 9D 73     STA  $739D,Y
640F: E6 99        INC  $99
6411: 99 39 E3     STA  $E339,Y
6414: 99 B3 99     STA  $99B3,Y
6417: D9 CC 9C     CMP  $9CCC,Y
641A: 3D 63 66     AND  $6663,X
641D: 9C           ???  
641E: 99 CD CC     STA  $CCCD,Y
6421: 39 CD 4C     AND  $4CCD,Y
6424: 7C           ???  
6425: 8C 19 98     STY  $9819
6428: 71 CE        ADC  ($CE),Y
642A: 7D F0 CC     ADC  $CCF0,X
642D: 9C           ???  
642E: 99 F3 CC     STA  $CCF3,Y
6431: 6C D3 C3     JMP  ($C3D3)
6434: C5 A9        CMP  $A9
6436: A5 53        LDA  $53
6438: 4B           ???  
6439: 49 8C        EOR  #$8C
643B: 99 89 67     STA  $6789,Y
643E: 76 57        ROR  $57,X
6440: 44           ???  
6441: 75 76        ADC  $76,X
6443: 87           ???  
6444: 98           TYA  
6445: EC 9C 99     CPX  $999C
6448: AA           TAX  
6449: 79 54 56     ADC  $5654,Y
644C: 34           ???  
644D: 64           ???  
644E: 87           ???  
644F: 89           ???  
6450: A8           TAY  
6451: EC 9C AA     CPX  $AA9C
6454: 89           ???  
6455: 88           DEY  
6456: 57           ???  
6457: 55 55        EOR  $55,X
6459: 65 76        ADC  $76
645B: 99 98 EB     STA  $EB98,Y
645E: 7C           ???  
645F: B9 79 77     LDA  $7779,Y
6462: 68           PLA  
6463: 45 55        EOR  $55
6465: 66 76        ROR  $76
6467: 99 99 DB     STA  $DB99,Y
646A: 8C 88 88     STY  $8888
646D: 67           ???  
646E: 66 56        ROR  $56
6470: 55 66        EOR  $66,X
6472: 66 A8        ROR  $A8
6474: 99 FB 8C     STA  $8CFB,Y
6477: 87           ???  
6478: 88           DEY  
6479: 67           ???  
647A: 66 66        ROR  $66
647C: 55 76        EOR  $76,X
647E: 67           ???  
647F: 97           ???  
6480: 9A           TXS  
6481: DA           ???  
6482: 8C 77 88     STY  $8877
6485: 77           ???  
6486: 78           SEI  
6487: 76 67        ROR  $67,X
6489: 76 67        ROR  $67,X
648B: 98           TYA  
648C: 78           SEI  
648D: D8           CLD  
648E: 8C 88 89     STY  $8988
6491: 77           ???  
6492: 78           SEI  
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
64A6: 9C           ???  
64A7: 89           ???  
64A8: 78           SEI  
64A9: 87           ???  
64AA: 57           ???  
64AB: 65 56        ADC  $56
64AD: 54           ???  
64AE: 75 BA        ADC  $BA,X
64B0: 89           ???  
64B1: FB           ???  
64B2: 7C           ???  
64B3: B9 48 84     LDA  $8448,Y
64B6: 59 53 56     EOR  $5653,Y
64B9: 64           ???  
64BA: 56 B8        LSR  $B8,X
64BC: 9B           ???  
64BD: EA           NOP  
64BE: 8C A8 8B     STY  $8BA8
64C1: 76 58        ROR  $58,X
64C3: 55 45        EOR  $45,X
64C5: 85 47        STA  $47
64C7: C8           INY  
64C8: 7B           ???  
64C9: F9 9C 88     SBC  $889C,Y
64CC: 78           SEI  
64CD: 77           ???  
64CE: 67           ???  
64CF: 77           ???  
64D0: 66 77        ROR  $77
64D2: 56 A7        LSR  $A7,X
64D4: 89           ???  
64D5: DA           ???  
64D6: 7C           ???  
64D7: 87           ???  
64D8: 78           SEI  
64D9: 77           ???  
64DA: 67           ???  
64DB: 76 78        ROR  $78,X
64DD: 87           ???  
64DE: 78           SEI  
64DF: 76 98        ROR  $98,X
64E1: BA           TSX  
64E2: 8C 87 88     STY  $8887
64E5: 77           ???  
64E6: 67           ???  
64E7: 76 77        ROR  $77,X
64E9: 87           ???  
64EA: 67           ???  
64EB: 87           ???  
64EC: 88           DEY  
64ED: B9 8C 66     LDA  $668C,Y
64F0: 97           ???  
64F1: AA           TAX  
64F2: 57           ???  
64F3: 96 89        STX  $89,Y
64F5: 45 54        EOR  $54
64F7: 99 56 FA     STA  $FA56,Y
64FA: 8C 78 A8     STY  $A878
64FD: 69 55        ADC  #$55
64FF: 87           ???  
6500: 77           ???  
6501: 46 64        LSR  $64
6503: 99 87 EB     STA  $EB87,Y
6506: 8C 78 77     STY  $7778
6509: 67           ???  
650A: 76 78        ROR  $78,X
650C: 77           ???  
650D: 77           ???  
650E: 77           ???  
650F: 88           DEY  
6510: 88           DEY  
6511: B9 8C 88     LDA  $888C,Y
6514: 77           ???  
6515: 66 76        ROR  $76
6517: 77           ???  
6518: 77           ???  
6519: 88           DEY  
651A: 77           ???  
651B: 88           DEY  
651C: 88           DEY  
651D: B9 8C 99     LDA  $998C,Y
6520: 88           DEY  
6521: 67           ???  
6522: 66 88        ROR  $88
6524: 67           ???  
6525: 66 76        ROR  $76
6527: 88           DEY  
6528: 77           ???  
6529: DA           ???  
652A: 7C           ???  
652B: 77           ???  
652C: 97           ???  
652D: BB           ???  
652E: 37           ???  
652F: B5 8D        LDA  $8D,X
6531: 22           ???  
6532: 65 88        ADC  $88
6534: 77           ???  
6535: FA           ???  
6536: 5C           ???  
6537: 98           TYA  
6538: 99 88 77     STA  $7788,Y
653B: A8           TAY  
653C: 69 43        ADC  #$43
653E: 86 68        STX  $68
6540: 75 FB        ADC  $FB,X
6542: 6C 98 79     JMP  ($7998)
6545: 86 A9        STX  $A9
6547: 79 55 75     ADC  $7555,Y
654A: 78           SEI  
654B: 45 85        EOR  $85
654D: FC           ???  
654E: 7C           ???  
654F: 77           ???  
6550: 88           DEY  
6551: 99 89 67     STA  $6789,Y
6554: 66 76        ROR  $76
6556: 67           ???  
6557: 55 96        EOR  $96,X
6559: FC           ???  
655A: 8C 88 88     STY  $8888
655D: 78           SEI  
655E: 67           ???  
655F: 66 77        ROR  $77
6561: 76 66        ROR  $66,X
6563: 76 A8        ROR  $A8,X
6565: CB           ???  
6566: 8C 78 77     STY  $7778
6569: 77           ???  
656A: 77           ???  
656B: 77           ???  
656C: 77           ???  
656D: 77           ???  
656E: 77           ???  
656F: 87           ???  
6570: 98           TYA  
6571: A9 8C        LDA  #$8C
6573: 78           SEI  
6574: 67           ???  
6575: 76 76        ROR  $76,X
6577: 56 54        LSR  $54,X
6579: 76 79        ROR  $79,X
657B: 88           DEY  
657C: 97           ???  
657D: EA           NOP  
657E: 9C           ???  
657F: 89           ???  
6580: 67           ???  
6581: 56 86        LSR  $86,X
6583: 57           ???  
6584: 44           ???  
6585: 75 87        ADC  $87,X
6587: 8A           TXA  
6588: 97           ???  
6589: EA           NOP  
658A: 8C 88 77     STY  $7788
658D: 77           ???  
658E: 77           ???  
658F: 66 66        ROR  $66
6591: 87           ???  
6592: 77           ???  
6593: 88           DEY  
6594: 98           TYA  
6595: B9 8C 78     LDA  $788C,Y
6598: 87           ???  
6599: 67           ???  
659A: 54           ???  
659B: 56 55        LSR  $55,X
659D: 75 87        ADC  $87,X
659F: 9B           ???  
65A0: 87           ???  
65A1: FA           ???  
65A2: AC 77 A9     LDY  $A977
65A5: 37           ???  
65A6: 40           RTI  
65A7: 47           ???  
65A8: 33           ???  
65A9: 95 98        STA  $98,X
65AB: 9C           ???  
65AC: 87           ???  
65AD: FB           ???  
65AE: 9C           ???  
65AF: 78           SEI  
65B0: 88           DEY  
65B1: 46 63        LSR  $63
65B3: 58           CLI  
65B4: 44           ???  
65B5: 96 99        STX  $99,Y
65B7: 8A           TXA  
65B8: 87           ???  
65B9: FA           ???  
65BA: 8C 77 77     STY  $7777
65BD: 66 66        ROR  $66
65BF: 56 54        LSR  $54,X
65C1: 86 78        STX  $78
65C3: 88           DEY  
65C4: 98           TYA  
65C5: DB           ???  
65C6: 8C 77 77     STY  $7777
65C9: 67           ???  
65CA: 66 56        ROR  $56
65CC: 75 87        ADC  $87,X
65CE: 88           DEY  
65CF: 88           DEY  
65D0: 98           TYA  
65D1: A9 8C        LDA  #$8C
65D3: 77           ???  
65D4: 77           ???  
65D5: 67           ???  
65D6: 66 66        ROR  $66
65D8: 76 87        ROR  $87,X
65DA: 88           DEY  
65DB: 88           DEY  
65DC: 98           TYA  
65DD: A9 7C        LDA  #$7C
65DF: 77           ???  
65E0: 88           DEY  
65E1: 88           DEY  
65E2: 88           DEY  
65E3: 77           ???  
65E4: 77           ???  
65E5: 77           ???  
65E6: 66 77        ROR  $77
65E8: 77           ???  
65E9: 77           ???  
65EA: 87           ???  
65EB: 99 99 A9     STA  $A999,Y
65EE: 7C           ???  
65EF: 77           ???  
65F0: 87           ???  
65F1: 78           SEI  
65F2: 77           ???  
65F3: 77           ???  
65F4: 76 87        ROR  $87,X
65F6: 88           DEY  
65F7: 88           DEY  
65F8: 98           TYA  
65F9: A9 8C        LDA  #$8C
65FB: 78           SEI  
65FC: 77           ???  
65FD: 77           ???  
65FE: 77           ???  
65FF: 56 75        LSR  $75,X
6601: 98           TYA  
6602: 88           DEY  
6603: 88           DEY  
6604: 88           DEY  
6605: B9 9C 66     LDA  $669C,Y
6608: A8           TAY  
6609: 5A           ???  
660A: 21 76        AND  ($76,X)
660C: 35 64        AND  $64,X
660E: 77           ???  
660F: A9 AA        LDA  #$AA
6611: EB           ???  
6612: 9C           ???  
6613: 9A           TXS  
6614: 66 88        ROR  $88
6616: 36 33        ROL  $33,X
6618: 54           ???  
6619: 55 63        EOR  $63,X
661B: EC 9B FA     CPX  $FA9B
661E: 9C           ???  
661F: 9A           TXS  
6620: 65 A9        ADC  $A9
6622: 38           SEC  
6623: 42           ???  
6624: 75 56        ADC  $56,X
6626: 63           ???  
6627: EC 6A F8     CPX  $F86A
662A: 9C           ???  
662B: 79 55 97     ADC  $9755,Y
662E: 58           CLI  
662F: 53           ???  
6630: 87           ???  
6631: 57           ???  
6632: 64           ???  
6633: C9 79        CMP  #$79
6635: EA           NOP  
6636: 8C 77 77     STY  $7777
6639: 77           ???  
663A: 56 75        LSR  $75,X
663C: 77           ???  
663D: 66 87        ROR  $87
663F: A9 97        LDA  #$97
6641: F9 8C 87     SBC  $878C,Y
6644: 78           SEI  
6645: 66 46        ROR  $46
6647: 65 44        ADC  $44
6649: A7           ???  
664A: 27           ???  
664B: F8           SED  
664C: 6B           ???  
664D: F7           ???  
664E: 8C 87 77     STY  $7787
6651: 67           ???  
6652: 45 54        EOR  $54
6654: 44           ???  
6655: 87           ???  
6656: 56 D8        LSR  $D8,X
6658: 8B           ???  
6659: F9 8C 77     SBC  $778C,Y
665C: 88           DEY  
665D: 57           ???  
665E: 43           ???  
665F: 55 34        EOR  $34,X
6661: 86 56        STX  $56
6663: C8           INY  
6664: 9C           ???  
6665: FA           ???  
6666: 8C 88 67     STY  $6788
6669: 55 55        EOR  $55,X
666B: 45 54        EOR  $54
666D: 76 44        ROR  $44,X
666F: D9 9C FA     CMP  $FA9C,Y
6672: 8C 9A 46     STY  $469A
6675: 65 35        ADC  $35
6677: 43           ???  
6678: 65 77        ADC  $77
667A: 75 DC        ADC  $DC,X
667C: 8A           TXA  
667D: E9 8C        SBC  #$8C
667F: 78           SEI  
6680: 55 66        EOR  $66,X
6682: 44           ???  
6683: 65 66        ADC  $66
6685: 76 87        ROR  $87,X
6687: BA           TSX  
6688: 89           ???  
6689: EA           NOP  
668A: 7C           ???  
668B: 77           ???  
668C: 66 66        ROR  $66
668E: 55 75        EOR  $75,X
6690: 66 75        ROR  $75
6692: 97           ???  
6693: 99 B7 DA     STA  $DAB7,Y
6696: 93           ???  
6697: 79 93 4E     ADC  $4E93,Y
669A: DA           ???  
669B: 26 59        ROL  $59
669D: 0C           ???  
669E: 25 99        AND  $99
66A0: 49 9A        EOR  #$9A
66A2: C9 96        CMP  #$96
66A4: D5 B6        CMP  $B6,X
66A6: 4B           ???  
66A7: 92           ???  
66A8: 4C A9 4D     JMP  $4DA9
66AB: 72           ???  
66AC: A9 AA        LDA  #$AA
66AE: 49 49        EOR  #$49
66B0: 5B           ???  
66B1: 9A           TXS  
66B2: 6C 53 B5     JMP  ($B553)
66B5: D5 57        CMP  $57,X
66B7: 59 97 34     EOR  $3497,Y
66BA: CD AD D8     CMP  $D8AD
66BD: 12           ???  
66BE: 4D 65 DA     EOR  $DA65
66C1: 36 6D        ROL  $6D,X
66C3: D5 94        CMP  $94,X
66C5: 6D 73 52     ADC  $5273
66C8: C6 1C        DEC  $1C
66CA: 25 6D        AND  $6D
66CC: 72           ???  
66CD: 86 3B        STX  $3B
66CF: BA           TSX  
66D0: AA           TAX  
66D1: EA           NOP  
66D2: 54           ???  
66D3: 4D 75 4D     EOR  $4D75
66D6: 6B           ???  
66D7: AA           TAX  
66D8: AA           TAX  
66D9: 3A           ???  
66DA: 55 D5        EOR  $D5,X
66DC: B5 54        LDA  $54,X
66DE: 47           ???  
66DF: AB           ???  
66E0: AA           TAX  
66E1: 52           ???  
66E2: 35 25        AND  $25,X
66E4: 4D 85 B9     EOR  $B985
66E7: 54           ???  
66E8: 59 A9 25     EOR  $25A9,Y
66EB: BB           ???  
66EC: 2B           ???  
66ED: D7           ???  
66EE: AB           ???  
66EF: B2           ???  
66F0: 92           ???  
66F1: 14           ???  
66F2: 55 AD        EOR  $AD,X
66F4: 6A           ROR  
66F5: 86 AD        STX  $AD
66F7: 4E AD AA     LSR  $AAAD
66FA: 55 55        EOR  $55,X
66FC: 55 71        EOR  $71,X
66FE: AB           ???  
66FF: AA           TAX  
6700: 8A           TXA  
6701: 4A           LSR  
6702: 95 52        STA  $52,X
6704: 55 55        EOR  $55,X
6706: 8C 77 77     STY  $7777
6709: 67           ???  
670A: 65 68        ADC  $68
670C: 65 88        ADC  $88
670E: 77           ???  
670F: 99 88 A9     STA  $A988,Y
6712: 8C 67 87     STY  $8767
6715: 57           ???  
6716: 75 67        ADC  $67,X
6718: 66 97        ROR  $97
671A: 68           PLA  
671B: A8           TAY  
671C: 79 C8 8C     ADC  $8CC8,Y
671F: 57           ???  
6720: 77           ???  
6721: 56 65        LSR  $65,X
6723: 56 77        LSR  $77,X
6725: A6 57        LDX  $57
6727: C8           INY  
6728: 6A           ROR  
6729: E7           ???  
672A: 8C 67 77     STY  $7767
672D: 67           ???  
672E: 65 67        ADC  $67
6730: 55 97        EOR  $97,X
6732: 57           ???  
6733: B7           ???  
6734: 8A           TXA  
6735: D8           CLD  
6736: 8C 89 77     STY  $7789
6739: 67           ???  
673A: 55 55        EOR  $55,X
673C: 65 87        ADC  $87
673E: 77           ???  
673F: BA           TSX  
6740: 79 D8 8C     ADC  $8CD8,Y
6743: 77           ???  
6744: 87           ???  
6745: 78           SEI  
6746: 76 77        ROR  $77,X
6748: 77           ???  
6749: 88           DEY  
674A: 66 87        ROR  $87
674C: 88           DEY  
674D: B9 8C 77     LDA  $778C,Y
6750: 88           DEY  
6751: 68           PLA  
6752: 76 78        ROR  $78,X
6754: 87           ???  
6755: 99 67 87     STA  $8767,Y
6758: 88           DEY  
6759: A9 8C        LDA  #$8C
675B: 78           SEI  
675C: 87           ???  
675D: 67           ???  
675E: 76 78        ROR  $78,X
6760: 76 99        ROR  $99,X
6762: 67           ???  
6763: 87           ???  
6764: 88           DEY  
6765: A9 8C        LDA  #$8C
6767: 77           ???  
6768: 87           ???  
6769: 67           ???  
676A: 76 77        ROR  $77,X
676C: 77           ???  
676D: 99 67 87     STA  $8767,Y
6770: 88           DEY  
6771: A9 8C        LDA  #$8C
6773: 77           ???  
6774: 87           ???  
6775: 67           ???  
6776: 76 77        ROR  $77,X
6778: 87           ???  
6779: 89           ???  
677A: 77           ???  
677B: 77           ???  
677C: 88           DEY  
677D: A9 8C        LDA  #$8C
677F: 77           ???  
6780: 88           DEY  
6781: 67           ???  
6782: 66 66        ROR  $66
6784: 76 99        ROR  $99,X
6786: 77           ???  
6787: 77           ???  
6788: 87           ???  
6789: C9 9C        CMP  #$9C
678B: 78           SEI  
678C: 66 A8        ROR  $A8
678E: 9A           TXS  
678F: 36 43        ROL  $43,X
6791: 87           ???  
6792: 77           ???  
6793: 67           ???  
6794: 97           ???  
6795: EB           ???  
6796: 7C           ???  
6797: 98           TYA  
6798: 79 87 88     ADC  $8887,Y
679B: 57           ???  
679C: 55 65        EOR  $65,X
679E: 87           ???  
679F: 68           PLA  
67A0: 86 EB        STX  $EB
67A2: 7C           ???  
67A3: 98           TYA  
67A4: 79 77 88     ADC  $8877,Y
67A7: 67           ???  
67A8: 46 64        LSR  $64
67AA: 97           ???  
67AB: 69 85        ADC  #$85
67AD: FB           ???  
67AE: 7C           ???  
67AF: A8           TAY  
67B0: 79 76 88     ADC  $8876,Y
67B3: 68           PLA  
67B4: 56 64        LSR  $64,X
67B6: 97           ???  
67B7: 69 74        ADC  #$74
67B9: FB           ???  
67BA: 8C 76 A9     STY  $A976
67BD: 68           PLA  
67BE: 75 89        ADC  $89,X
67C0: 36 73        ROL  $73,X
67C2: 99 58 96     STA  $9658,Y
67C5: EB           ???  
67C6: 8C 97 8A     STY  $8A97
67C9: 77           ???  
67CA: 66 55        ROR  $55
67CC: 67           ???  
67CD: 54           ???  
67CE: A6 8A        LDX  $8A
67D0: 76 FB        ROR  $FB,X
67D2: 8C 97 89     STY  $8997
67D5: 68           PLA  
67D6: 55 54        EOR  $54,X
67D8: 67           ???  
67D9: 44           ???  
67DA: A6 8B        LDX  $8B
67DC: 86 FB        STX  $FB
67DE: 8C 88 77     STY  $7788
67E1: 78           SEI  
67E2: 66 55        ROR  $55
67E4: 66 66        ROR  $66
67E6: 86 9A        STX  $9A
67E8: 88           DEY  
67E9: DA           ???  
67EA: 9C           ???  
67EB: 67           ???  
67EC: 75 78        ADC  $78,X
67EE: 87           ???  
67EF: 45 88        EOR  $88
67F1: 57           ???  
67F2: 84 9B        STY  $9B
67F4: 88           DEY  
67F5: C8           INY  
67F6: 9C           ???  
67F7: 77           ???  
67F8: 66 9A        ROR  $9A
67FA: 43           ???  
67FB: 66 68        ROR  $68
67FD: 74           ???  
67FE: 64           ???  
67FF: CE 68 F7     DEC  $F768
6802: AC 5A 84     LDY  $845A
6805: 9C           ???  
6806: 30 88        BMI  $6790
6808: 5A           ???  
6809: 84 73        STY  $73
680B: 9E           ???  
680C: 67           ???  
680D: F6 8C        INC  $8C,X
680F: 79 87 89     ADC  $8987,Y
6812: 64           ???  
6813: 78           SEI  
6814: 67           ???  
6815: 75 85        ADC  $85,X
6817: 7B           ???  
6818: 66 F8        ROR  $F8
681A: 8C 88 77     STY  $7788
681D: 67           ???  
681E: 66 78        ROR  $78
6820: 87           ???  
6821: 88           DEY  
6822: 67           ???  
6823: 88           DEY  
6824: 77           ???  
6825: B8           CLV  
6826: 8C 77 77     STY  $7777
6829: 67           ???  
682A: 76 77        ROR  $77,X
682C: 76 88        ROR  $88,X
682E: 77           ???  
682F: 88           DEY  
6830: 88           DEY  
6831: A9 8C        LDA  #$8C
6833: 78           SEI  
6834: 88           DEY  
6835: 78           SEI  
6836: 75 87        ADC  $87,X
6838: 66 75        ROR  $75
683A: 78           SEI  
683B: 88           DEY  
683C: 87           ???  
683D: C9 8C        CMP  #$8C
683F: 89           ???  
6840: 97           ???  
6841: 99 45 77     STA  $7745,Y
6844: 56 65        LSR  $65,X
6846: 76 AA        ROR  $AA,X
6848: 67           ???  
6849: F9 7C 9A     SBC  $9A7C,Y
684C: 65 99        ADC  $99
684E: 38           SEC  
684F: 74           ???  
6850: 96 57        STX  $57,Y
6852: 54           ???  
6853: DB           ???  
6854: 68           PLA  
6855: F8           SED  
6856: 7C           ???  
6857: A8           TAY  
6858: 78           SEI  
6859: 77           ???  
685A: 67           ???  
685B: 67           ???  
685C: 64           ???  
685D: 98           TYA  
685E: 45 CA        EOR  $CA
6860: 69 E7        ADC  #$E7
6862: 8C 87 77     STY  $7787
6865: 78           SEI  
6866: 66 77        ROR  $77
6868: 65 98        ADC  $98
686A: 57           ???  
686B: B9 78 B7     LDA  $B778,Y
686E: 8C 77 77     STY  $7777
6871: 77           ???  
6872: 67           ???  
6873: 77           ???  
6874: 66 87        ROR  $87
6876: 67           ???  
6877: 98           TYA  
6878: 79 A7 9D     ADC  $9DA7,Y
687B: 3A           ???  
687C: 0D C7 62     ORA  $62C7
687F: 69 4E        ADC  #$4E
6881: A6 C3        LDX  $C3
6883: 4C CD 95     JMP  $95CD
6886: E6 34        INC  $34
6888: A9 A3        LDA  #$A3
688A: 7C           ???  
688B: 77           ???  
688C: 78           SEI  
688D: 77           ???  
688E: 77           ???  
688F: 67           ???  
6890: 87           ???  
6891: 89           ???  
6892: 77           ???  
6893: 98           TYA  
6894: 88           DEY  
6895: A9 7C        LDA  #$7C
6897: 87           ???  
6898: 78           SEI  
6899: 67           ???  
689A: 77           ???  
689B: 66 76        ROR  $76
689D: 88           DEY  
689E: 77           ???  
689F: 98           TYA  
68A0: 88           DEY  
68A1: B9 7C 77     LDA  $777C,Y
68A4: 88           DEY  
68A5: 67           ???  
68A6: 75 77        ADC  $77,X
68A8: 87           ???  
68A9: 89           ???  
68AA: 67           ???  
68AB: 87           ???  
68AC: 88           DEY  
68AD: A9 8C        LDA  #$8C
68AF: AA           TAX  
68B0: 9A           TXS  
68B1: 67           ???  
68B2: 76 46        ROR  $46,X
68B4: 54           ???  
68B5: 87           ???  
68B6: 77           ???  
68B7: 78           SEI  
68B8: 87           ???  
68B9: FB           ???  
68BA: AC 99 98     LDY  $9899
68BD: 79 66 76     ADC  $7666,Y
68C0: 46 44        LSR  $44
68C2: 75 98        ADC  $98,X
68C4: 77           ???  
68C5: FA           ???  
68C6: 8C A9 99     STY  $99A9
68C9: AA           TAX  
68CA: 46 65        LSR  $65
68CC: 56 55        LSR  $55,X
68CE: 63           ???  
68CF: CC 58 F7     CPY  $F758
68D2: 8C DB 6A     STY  $6ADB
68D5: B8           CLV  
68D6: 37           ???  
68D7: 63           ???  
68D8: 58           CLI  
68D9: 54           ???  
68DA: 75 AB        ADC  $AB,X
68DC: 68           PLA  
68DD: F8           SED  
68DE: 8C 88 67     STY  $6788
68E1: 77           ???  
68E2: 66 77        ROR  $77
68E4: 77           ???  
68E5: 87           ???  
68E6: 66 88        ROR  $88
68E8: 77           ???  
68E9: D9 8C 78     CMP  $788C,Y
68EC: 77           ???  
68ED: 67           ???  
68EE: 75 68        ADC  $68,X
68F0: 76 99        ROR  $99,X
68F2: 66 87        ROR  $87
68F4: 88           DEY  
68F5: B9 8C 88     LDA  $888C,Y
68F8: 88           DEY  
68F9: 89           ???  
68FA: 55 77        EOR  $77,X
68FC: 67           ???  
68FD: 66 53        ROR  $53
68FF: AA           TAX  
6900: 68           PLA  
6901: F9 8C BC     SBC  $BC8C,Y
6904: 67           ???  
6905: B9 57 44     LDA  $4457,Y
6908: 66 66        ROR  $66
690A: 52           ???  
690B: CC 79 F8     CPY  $F879
690E: 9C           ???  
690F: 8A           TXA  
6910: 87           ???  
6911: CB           ???  
6912: 47           ???  
6913: 44           ???  
6914: 56 66        LSR  $66,X
6916: 52           ???  
6917: CC 68 F8     CPY  $F868
691A: 8C 87 98     STY  $9887
691D: 79 44 86     ADC  $8644,Y
6920: 67           ???  
6921: 66 75        ROR  $75
6923: AA           TAX  
6924: 68           PLA  
6925: D8           CLD  
6926: 8C 88 67     STY  $6788
6929: 77           ???  
692A: 76 67        ROR  $67,X
692C: 77           ???  
692D: 87           ???  
692E: 76 A9        ROR  $A9,X
6930: 68           PLA  
6931: C8           INY  
6932: 7C           ???  
6933: 87           ???  
6934: 68           PLA  
6935: 76 67        ROR  $67,X
6937: 66 67        ROR  $67
6939: 87           ???  
693A: 66 A9        ROR  $A9
693C: 79 D7 7C     ADC  $7CD7,Y
693F: 87           ???  
6940: 67           ???  
6941: 77           ???  
6942: 66 55        ROR  $55
6944: 67           ???  
6945: 86 66        STX  $66
6947: B9 8A C8     LDA  $C88A,Y
694A: 7C           ???  
694B: 77           ???  
694C: 77           ???  
694D: 67           ???  
694E: 66 56        ROR  $56
6950: 66 87        ROR  $87
6952: 66 B9        ROR  $B9
6954: 7A           ???  
6955: D8           CLD  
6956: 8C 78 67     STY  $6778
6959: 77           ???  
695A: 66 56        ROR  $56
695C: 65 78        ADC  $78
695E: 65 BA        ADC  $BA
6960: 89           ???  
6961: C9 8C        CMP  #$8C
6963: 78           SEI  
6964: 77           ???  
6965: 67           ???  
6966: 55 66        EOR  $66,X
6968: 56 66        LSR  $66,X
696A: 86 AA        STX  $AA
696C: 89           ???  
696D: DA           ???  
696E: 8C 88 78     STY  $7888
6971: 67           ???  
6972: 66 56        ROR  $56
6974: 44           ???  
6975: 76 87        ROR  $87,X
6977: 99 99 DB     STA  $DB99,Y
697A: 8C 77 77     STY  $7777
697D: 77           ???  
697E: 66 56        ROR  $56
6980: 55 77        EOR  $77,X
6982: 77           ???  
6983: 87           ???  
6984: A9 DB        LDA  #$DB
6986: 7C           ???  
6987: 87           ???  
6988: 77           ???  
6989: 67           ???  
698A: 66 66        ROR  $66
698C: 76 88        ROR  $88,X
698E: 67           ???  
698F: 76 98        ROR  $98,X
6991: CB           ???  
6992: 8C 99 78     STY  $7899
6995: 56 65        LSR  $65,X
6997: 76 87        ROR  $87,X
6999: 78           SEI  
699A: 66 76        ROR  $76
699C: 98           TYA  
699D: CB           ???  
699E: 9C           ???  
699F: 99 78 56     STA  $5678,Y
69A2: 55 76        EOR  $76,X
69A4: 88           DEY  
69A5: 88           DEY  
69A6: 67           ???  
69A7: 76 98        ROR  $98,X
69A9: BA           TSX  
69AA: 8C 88 78     STY  $7888
69AD: 67           ???  
69AE: 66 66        ROR  $66
69B0: 66 66        ROR  $66
69B2: 66 87        ROR  $87
69B4: A9 CB        LDA  #$CB
69B6: 8C 78 67     STY  $6778
69B9: 66 66        ROR  $66
69BB: 66 66        ROR  $66
69BD: 66 66        ROR  $66
69BF: 87           ???  
69C0: BA           TSX  
69C1: DC           ???  
69C2: 8C 78 77     STY  $7778
69C5: 77           ???  
69C6: 77           ???  
69C7: 77           ???  
69C8: 67           ???  
69C9: 76 66        ROR  $66,X
69CB: 87           ???  
69CC: A9 BA        LDA  #$BA
69CE: 8C 88 77     STY  $7788
69D1: 77           ???  
69D2: 77           ???  
69D3: 77           ???  
69D4: 66 66        ROR  $66
69D6: 66 87        ROR  $87
69D8: A9 CB        LDA  #$CB
69DA: 8C 88 77     STY  $7788
69DD: 77           ???  
69DE: 77           ???  
69DF: 77           ???  
69E0: 67           ???  
69E1: 66 66        ROR  $66
69E3: 87           ???  
69E4: A9 BA        LDA  #$BA
69E6: 8C 88 77     STY  $7788
69E9: 77           ???  
69EA: 77           ???  
69EB: 77           ???  
69EC: 67           ???  
69ED: 66 66        ROR  $66
69EF: 87           ???  
69F0: 99 AA 8C     STA  $8CAA,Y
69F3: 88           DEY  
69F4: 88           DEY  
69F5: 77           ???  
69F6: 77           ???  
69F7: 77           ???  
69F8: 77           ???  
69F9: 77           ???  
69FA: 67           ???  
69FB: 87           ???  
69FC: 98           TYA  
69FD: A9 8C        LDA  #$8C
69FF: 88           DEY  
6A00: 88           DEY  
6A01: 77           ???  
6A02: 77           ???  
6A03: 77           ???  
6A04: 77           ???  
6A05: 77           ???  
6A06: 67           ???  
6A07: 77           ???  
6A08: 98           TYA  
6A09: A9 8C        LDA  #$8C
6A0B: 88           DEY  
6A0C: 88           DEY  
6A0D: 77           ???  
6A0E: 66 76        ROR  $76
6A10: 77           ???  
6A11: 77           ???  
6A12: 77           ???  
6A13: 77           ???  
6A14: 98           TYA  
6A15: AA           TAX  
6A16: 8C 88 88     STY  $8888
6A19: 78           SEI  
6A1A: 66 66        ROR  $66
6A1C: 87           ???  
6A1D: 78           SEI  
6A1E: 67           ???  
6A1F: 76 98        ROR  $98,X
6A21: BA           TSX  
6A22: 8C 88 88     STY  $8888
6A25: 78           SEI  
6A26: 66 66        ROR  $66
6A28: 87           ???  
6A29: 88           DEY  
6A2A: 67           ???  
6A2B: 76 98        ROR  $98,X
6A2D: BA           TSX  
6A2E: 8C 98 99     STY  $9998
6A31: 78           SEI  
6A32: 56 76        LSR  $76,X
6A34: 88           DEY  
6A35: 78           SEI  
6A36: 66 76        ROR  $76
6A38: 98           TYA  
6A39: BA           TSX  
6A3A: 7C           ???  
6A3B: 98           TYA  
6A3C: 99 78 55     STA  $5578,Y
6A3F: 75 88        ADC  $88,X
6A41: 78           SEI  
6A42: 66 76        ROR  $76
6A44: 98           TYA  
6A45: BA           TSX  
6A46: 8C 98 99     STY  $9998
6A49: 89           ???  
6A4A: 67           ???  
6A4B: 55 76        EOR  $76,X
6A4D: 88           DEY  
6A4E: 67           ???  
6A4F: 55 96        EOR  $96,X
6A51: DB           ???  
6A52: 7C           ???  
6A53: 87           ???  
6A54: B9 9B 46     LDA  $469B,Y
6A57: 53           ???  
6A58: 87           ???  
6A59: 88           DEY  
6A5A: 67           ???  
6A5B: 55 86        EOR  $86,X
6A5D: EB           ???  
6A5E: 6C 76 A9     JMP  ($A976)
6A61: 9A           TXS  
6A62: 78           SEI  
6A63: 55 96        EOR  $96,X
6A65: 9A           TXS  
6A66: 68           PLA  
6A67: 34           ???  
6A68: 74           ???  
6A69: FB           ???  
6A6A: 8C 56 55     STY  $5556
6A6D: A7           ???  
6A6E: 8A           TXA  
6A6F: 77           ???  
6A70: 87           ???  
6A71: BA           TSX  
6A72: 59 11 74     EOR  $7411,Y
6A75: FC           ???  
6A76: 7C           ???  
6A77: 55 44        EOR  $44,X
6A79: B7           ???  
6A7A: 8A           TXA  
6A7B: 88           DEY  
6A7C: 87           ???  
6A7D: BA           TSX  
6A7E: 59 22 74     EOR  $7422,Y
6A81: FC           ???  
6A82: 8C 56 34     STY  $3456
6A85: 96 AB        STX  $AB,Y
6A87: 88           DEY  
6A88: 77           ???  
6A89: C9 6B        CMP  #$6B
6A8B: 12           ???  
6A8C: 63           ???  
6A8D: FB           ???  
6A8E: 7C           ???  
6A8F: 67           ???  
6A90: 45 85        EOR  $85
6A92: AA           TAX  
6A93: 99 68 B8     STA  $B868,Y
6A96: 6A           ROR  
6A97: 23           ???  
6A98: 63           ???  
6A99: FB           ???  
6A9A: 7C           ???  
6A9B: 67           ???  
6A9C: 45 84        EOR  $84
6A9E: AA           TAX  
6A9F: AB           ???  
6AA0: 58           CLI  
6AA1: A6 6A        LDX  $6A
6AA3: 23           ???  
6AA4: 74           ???  
6AA5: FB           ???  
6AA6: 6C 99 45     JMP  ($4599)
6AA9: 76 A8        ROR  $A8,X
6AAB: AB           ???  
6AAC: 57           ???  
6AAD: A7           ???  
6AAE: 6A           ROR  
6AAF: 23           ???  
6AB0: 74           ???  
6AB1: FB           ???  
6AB2: 5C           ???  
6AB3: A8           TAY  
6AB4: 89           ???  
6AB5: 68           PLA  
6AB6: A7           ???  
6AB7: 8A           TXA  
6AB8: 34           ???  
6AB9: 97           ???  
6ABA: 68           PLA  
6ABB: 55 65        EOR  $65,X
6ABD: FB           ???  
6ABE: 7C           ???  
6ABF: B8           CLV  
6AC0: 8A           TXA  
6AC1: 78           SEI  
6AC2: 86 68        STX  $68
6AC4: 44           ???  
6AC5: 85 79        STA  $79
6AC7: 86 78        STX  $78
6AC9: E9 8C        SBC  #$8C
6ACB: 77           ???  
6ACC: 88           DEY  
6ACD: 78           SEI  
6ACE: 77           ???  
6ACF: 67           ???  
6AD0: 86 67        STX  $67
6AD2: 86 AA        STX  $AA
6AD4: 67           ???  
6AD5: C8           INY  
6AD6: 8C 87 9A     STY  $9A87
6AD9: 67           ???  
6ADA: 76 67        ROR  $67,X
6ADC: 76 57        ROR  $57,X
6ADE: 96 99        STX  $99,Y
6AE0: 67           ???  
6AE1: C9 8C        CMP  #$8C
6AE3: 98           TYA  
6AE4: 89           ???  
6AE5: 77           ???  
6AE6: 77           ???  
6AE7: 67           ???  
6AE8: 76 66        ROR  $66,X
6AEA: 86 89        STX  $89
6AEC: 66 E9        ROR  $E9
6AEE: 8C A9 89     STY  $89A9
6AF1: 87           ???  
6AF2: 78           SEI  
6AF3: 66 66        ROR  $66
6AF5: 66 97        ROR  $97
6AF7: 79 65 D9     ADC  $D965,Y
6AFA: 8C 9A 78     STY  $789A
6AFD: 87           ???  
6AFE: 78           SEI  
6AFF: 67           ???  
6B00: 66 66        ROR  $66
6B02: 87           ???  
6B03: 78           SEI  
6B04: 76 C9        ROR  $C9,X
6B06: 8C 99 78     STY  $7899
6B09: 87           ???  
6B0A: 78           SEI  
6B0B: 77           ???  
6B0C: 66 66        ROR  $66
6B0E: 87           ???  
6B0F: 78           SEI  
6B10: 76 B9        ROR  $B9,X
6B12: 7C           ???  
6B13: 98           TYA  
6B14: 68           PLA  
6B15: 87           ???  
6B16: 78           SEI  
6B17: 77           ???  
6B18: 76 78        ROR  $78,X
6B1A: 66 98        ROR  $98
6B1C: 77           ???  
6B1D: C9 7C        CMP  #$7C
6B1F: 88           DEY  
6B20: 78           SEI  
6B21: 87           ???  
6B22: 89           ???  
6B23: 76 67        ROR  $67,X
6B25: 66 65        ROR  $65
6B27: 98           TYA  
6B28: 77           ???  
6B29: E9 8C        SBC  #$8C
6B2B: 88           DEY  
6B2C: 55 DA        EOR  $DA,X
6B2E: 7B           ???  
6B2F: 65 66        ADC  $66
6B31: 36 31        ROL  $31,X
6B33: DA           ???  
6B34: 68           PLA  
6B35: F9 8C 98     SBC  $988C,Y
6B38: 66 CA        ROR  $CA
6B3A: 6A           ROR  
6B3B: 65 66        ADC  $66
6B3D: 46 42        LSR  $42
6B3F: CA           DEX  
6B40: 69 F9        ADC  #$F9
6B42: AC 89 67     LDY  $6789
6B45: 98           TYA  
6B46: 48           PHA  
6B47: 63           ???  
6B48: 67           ???  
6B49: 56 54        LSR  $54,X
6B4B: B9 7A F9     LDA  $F97A,Y
6B4E: 7C           ???  
6B4F: A7           ???  
6B50: 59 84 49     EOR  $4984,Y
6B53: 62           ???  
6B54: 58           CLI  
6B55: 74           ???  
6B56: 67           ???  
6B57: B9 8A F8     LDA  $F88A,Y
6B5A: 7C           ???  
6B5B: B8           CLV  
6B5C: 6C 94 4A     JMP  ($4A94)
6B5F: 63           ???  
6B60: 57           ???  
6B61: 73           ???  
6B62: 59 B7 8A     EOR  $8AB7,Y
6B65: E8           INX  
6B66: 9C           ???  
6B67: 87           ???  
6B68: 99 88 57     STA  $5788,Y
6B6B: 56 44        LSR  $44,X
6B6D: 85 47        STA  $47
6B6F: D8           CLD  
6B70: 6C E7 8C     JMP  ($8CE7)
6B73: 88           DEY  
6B74: 77           ???  
6B75: 67           ???  
6B76: 65 77        ADC  $77
6B78: 66 87        ROR  $87
6B7A: 67           ???  
6B7B: 97           ???  
6B7C: 89           ???  
6B7D: C9 8C        CMP  #$8C
6B7F: 88           DEY  
6B80: 78           SEI  
6B81: 66 55        ROR  $55
6B83: 76 77        ROR  $77,X
6B85: 88           DEY  
6B86: 67           ???  
6B87: 97           ???  
6B88: 89           ???  
6B89: C9 7C        CMP  #$7C
6B8B: 87           ???  
6B8C: 88           DEY  
6B8D: 67           ???  
6B8E: 66 76        ROR  $76
6B90: 77           ???  
6B91: 88           DEY  
6B92: 67           ???  
6B93: 87           ???  
6B94: 99 B9 7C     STA  $7CB9,Y
6B97: 87           ???  
6B98: 88           DEY  
6B99: 77           ???  
6B9A: 66 77        ROR  $77
6B9C: 77           ???  
6B9D: 88           DEY  
6B9E: 67           ???  
6B9F: 87           ???  
6BA0: 98           TYA  
6BA1: AA           TAX  
6BA2: 7C           ???  
6BA3: 88           DEY  
6BA4: 78           SEI  
6BA5: 77           ???  
6BA6: 77           ???  
6BA7: 77           ???  
6BA8: 67           ???  
6BA9: 77           ???  
6BAA: 77           ???  
6BAB: 88           DEY  
6BAC: 98           TYA  
6BAD: A9 6C        LDA  #$6C
6BAF: 77           ???  
6BB0: 96 BA        STX  $BA,Y
6BB2: 7A           ???  
6BB3: 98           TYA  
6BB4: 67           ???  
6BB5: 45 64        EOR  $64
6BB7: 99 56 F9     STA  $F956,Y
6BBA: 5C           ???  
6BBB: 66 B6        ROR  $B6
6BBD: BD 78 98     LDA  $9878,X
6BC0: 78           SEI  
6BC1: 14           ???  
6BC2: 51 AA        EOR  ($AA),Y
6BC4: 66 FA        ROR  $FA
6BC6: 6C 88 86     JMP  ($8688)
6BC9: DC           ???  
6BCA: 59 A6 48     EOR  $48A6,Y
6BCD: 31 86        AND  ($86),Y
6BCF: 89           ???  
6BD0: 65 FB        ADC  $FB
6BD2: 8C 88 78     STY  $7888
6BD5: 77           ???  
6BD6: 77           ???  
6BD7: 77           ???  
6BD8: 77           ???  
6BD9: 77           ???  
6BDA: 66 77        ROR  $77
6BDC: 98           TYA  
6BDD: A9 8C        LDA  #$8C
6BDF: 88           DEY  
6BE0: 78           SEI  
6BE1: 77           ???  
6BE2: 77           ???  
6BE3: 77           ???  
6BE4: 77           ???  
6BE5: 76 66        ROR  $66,X
6BE7: 76 98        ROR  $98,X
6BE9: BA           TSX  
6BEA: 8C 88 88     STY  $8888
6BED: 88           DEY  
6BEE: 77           ???  
6BEF: 77           ???  
6BF0: 67           ???  
6BF1: 66 55        ROR  $55
6BF3: 76 A8        ROR  $A8,X
6BF5: CB           ???  
6BF6: 8C 88 88     STY  $8888
6BF9: 88           DEY  
6BFA: 77           ???  
6BFB: 77           ???  
6BFC: 66 66        ROR  $66
6BFE: 55 76        EOR  $76,X
6C00: A9 CB        LDA  #$CB
6C02: 8C 88 88     STY  $8888
6C05: 88           DEY  
6C06: 77           ???  
6C07: 77           ???  
6C08: 66 55        ROR  $55
6C0A: 55 76        EOR  $76,X
6C0C: A9 CB        LDA  #$CB
6C0E: 9C           ???  
6C0F: 88           DEY  
6C10: 78           SEI  
6C11: 77           ???  
6C12: 77           ???  
6C13: 77           ???  
6C14: 56 55        LSR  $55,X
6C16: 55 86        EOR  $86,X
6C18: B9 CB 8C     LDA  $8CCB,Y
6C1B: 88           DEY  
6C1C: 88           DEY  
6C1D: 78           SEI  
6C1E: 77           ???  
6C1F: 67           ???  
6C20: 56 55        LSR  $55,X
6C22: 65 87        ADC  $87
6C24: BA           TSX  
6C25: CB           ???  
6C26: 8C 88 88     STY  $8888
6C29: 78           SEI  
6C2A: 77           ???  
6C2B: 66 56        ROR  $56
6C2D: 55 66        EOR  $66,X
6C2F: 87           ???  
6C30: B9 CB 7C     LDA  $7CCB,Y
6C33: 77           ???  
6C34: 78           SEI  
6C35: 77           ???  
6C36: 77           ???  
6C37: 66 66        ROR  $66
6C39: 65 66        ADC  $66
6C3B: 87           ???  
6C3C: A9 CB        LDA  #$CB
6C3E: 8C 77 77     STY  $7777
6C41: 77           ???  
6C42: 77           ???  
6C43: 66 56        ROR  $56
6C45: 65 76        ADC  $76
6C47: 88           DEY  
6C48: A9 BB        LDA  #$BB
6C4A: 8C 77 67     STY  $6777
6C4D: 77           ???  
6C4E: 77           ???  
6C4F: 67           ???  
6C50: 66 66        ROR  $66
6C52: 76 98        ROR  $98,X
6C54: A9 BA        LDA  #$BA
6C56: 8C 77 67     STY  $6777
6C59: 76 77        ROR  $77,X
6C5B: 77           ???  
6C5C: 77           ???  
6C5D: 76 77        ROR  $77,X
6C5F: 87           ???  
6C60: 99 AA 8C     STA  $8CAA,Y
6C63: 77           ???  
6C64: 67           ???  
6C65: 66 66        ROR  $66
6C67: 76 77        ROR  $77,X
6C69: 77           ???  
6C6A: 77           ???  
6C6B: 87           ???  
6C6C: 99 C9 8C     STA  $8CC9,Y
6C6F: 78           SEI  
6C70: 66 67        ROR  $67
6C72: 66 66        ROR  $66
6C74: 76 78        ROR  $78,X
6C76: 76 A9        ROR  $A9,X
6C78: 89           ???  
6C79: A9 8C        LDA  #$8C
6C7B: 77           ???  
6C7C: 67           ???  
6C7D: 55 55        EOR  $55,X
6C7F: 66 56        ROR  $56
6C81: 97           ???  
6C82: 67           ???  
6C83: C9 7A        CMP  #$7A
6C85: D8           CLD  
6C86: 8C 78 66     STY  $6678
6C89: 67           ???  
6C8A: 55 76        EOR  $76,X
6C8C: 56 96        LSR  $96,X
6C8E: 68           PLA  
6C8F: A7           ???  
6C90: 8B           ???  
6C91: C8           INY  
6C92: 7C           ???  
6C93: 87           ???  
6C94: 67           ???  
6C95: 77           ???  
6C96: 66 66        ROR  $66
6C98: 66 87        ROR  $87
6C9A: 87           ???  
6C9B: 98           TYA  
6C9C: 99 A9 8C     STA  $8CA9,Y
6C9F: 77           ???  
6CA0: 67           ???  
6CA1: 76 66        ROR  $66,X
6CA3: 76 66        ROR  $66,X
6CA5: 87           ???  
6CA6: 88           DEY  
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
6CBF: 97           ???  
6CC0: 9A           TXS  
6CC1: B9 8C 88     LDA  $888C,Y
6CC4: 67           ???  
6CC5: 77           ???  
6CC6: 57           ???  
6CC7: 65 66        ADC  $66
6CC9: 66 77        ROR  $77
6CCB: 98           TYA  
6CCC: A9 CB        LDA  #$CB
6CCE: 8C 88 88     STY  $8888
6CD1: 88           DEY  
6CD2: 67           ???  
6CD3: 56 65        LSR  $65,X
6CD5: 76 77        ROR  $77,X
6CD7: 77           ???  
6CD8: A8           TAY  
6CD9: CB           ???  
6CDA: 9C           ???  
6CDB: A9 AA        LDA  #$AA
6CDD: 89           ???  
6CDE: 56 55        LSR  $55,X
6CE0: 65 76        ADC  $76
6CE2: 67           ???  
6CE3: 76 98        ROR  $98,X
6CE5: CB           ???  
6CE6: AC AA 89     LDY  $89AA
6CE9: 77           ???  
6CEA: 66 66        ROR  $66
6CEC: 67           ???  
6CED: 66 55        ROR  $55
6CEF: 76 A8        ROR  $A8,X
6CF1: DC           ???  
6CF2: 9C           ???  
6CF3: 99 78 77     STA  $7778,Y
6CF6: 77           ???  
6CF7: 77           ???  
6CF8: 66 55        ROR  $55
6CFA: 55 86        EOR  $86,X
6CFC: A9 CB        LDA  #$CB
6CFE: 9C           ???  
6CFF: 89           ???  
6D00: 88           DEY  
6D01: 77           ???  
6D02: 77           ???  
6D03: 66 56        ROR  $56
6D05: 55 65        EOR  $65,X
6D07: 87           ???  
6D08: B9 CB 9C     LDA  $9CCB,Y
6D0B: 88           DEY  
6D0C: 88           DEY  
6D0D: 88           DEY  
6D0E: 77           ???  
6D0F: 66 55        ROR  $55
6D11: 55 65        EOR  $65,X
6D13: 87           ???  
6D14: B9 CB 9C     LDA  $9CCB,Y
6D17: 99 88 88     STA  $8888,Y
6D1A: 77           ???  
6D1B: 66 56        ROR  $56
6D1D: 55 55        EOR  $55,X
6D1F: 86 B9        STX  $B9
6D21: CC 9C 99     CPY  $999C
6D24: 89           ???  
6D25: 77           ???  
6D26: 76 87        ROR  $87,X
6D28: 78           SEI  
6D29: 56 44        LSR  $44,X
6D2B: 65 A8        ADC  $A8
6D2D: EC 8C A9     CPX  $A98C
6D30: 89           ???  
6D31: 78           SEI  
6D32: 66 87        ROR  $87
6D34: 89           ???  
6D35: 78           SEI  
6D36: 35 43        AND  $43,X
6D38: A7           ???  
6D39: FC           ???  
6D3A: 7C           ???  
6D3B: 98           TYA  
6D3C: 99 89 67     STA  $6789,Y
6D3F: 87           ???  
6D40: 89           ???  
6D41: 78           SEI  
6D42: 34           ???  
6D43: 43           ???  
6D44: A6 FD        LDX  $FD
6D46: 7C           ???  
6D47: 98           TYA  
6D48: 9A           TXS  
6D49: 78           SEI  
6D4A: 77           ???  
6D4B: 87           ???  
6D4C: 99 78 35     STA  $3578,Y
6D4F: 32           ???  
6D50: A6 FD        LDX  $FD
6D52: 7C           ???  
6D53: 98           TYA  
6D54: 99 78 66     STA  $6678,Y
6D57: 86 AA        STX  $AA
6D59: 89           ???  
6D5A: 35 33        AND  $33,X
6D5C: 96 FC        STX  $FC,Y
6D5E: 6C 98 99     JMP  ($9998)
6D61: 89           ???  
6D62: 67           ???  
6D63: 76 89        ROR  $89,X
6D65: 88           DEY  
6D66: 46 33        LSR  $33
6D68: 96 FC        STX  $FC,Y
6D6A: 5C           ???  
6D6B: 86 A9        STX  $A9
6D6D: 9A           TXS  
6D6E: 67           ???  
6D6F: 66 87        ROR  $87
6D71: 99 57 44     STA  $4457,Y
6D74: 86 EB        STX  $EB
6D76: 7C           ???  
6D77: 76 87        ROR  $87,X
6D79: A9 89        LDA  #$89
6D7B: 66 87        ROR  $87
6D7D: 88           DEY  
6D7E: 67           ???  
6D7F: 44           ???  
6D80: 85 EB        STA  $EB
6D82: 9C           ???  
6D83: 77           ???  
6D84: 77           ???  
6D85: 77           ???  
6D86: 77           ???  
6D87: 77           ???  
6D88: 77           ???  
6D89: A8           TAY  
6D8A: 9A           TXS  
6D8B: 57           ???  
6D8C: 65 88        ADC  $88
6D8E: 67           ???  
6D8F: 45 86        EOR  $86
6D91: DB           ???  
6D92: 7C           ???  
6D93: 88           DEY  
6D94: 88           DEY  
6D95: 77           ???  
6D96: 87           ???  
6D97: 88           DEY  
6D98: 77           ???  
6D99: 87           ???  
6D9A: 99 67 66     STA  $6667,Y
6D9D: 87           ???  
6D9E: 77           ???  
6D9F: 77           ???  
6DA0: 88           DEY  
6DA1: A9 8C        LDA  #$8C
6DA3: 88           DEY  
6DA4: 77           ???  
6DA5: 77           ???  
6DA6: 77           ???  
6DA7: 77           ???  
6DA8: 67           ???  
6DA9: 77           ???  
6DAA: 66 76        ROR  $76
6DAC: 98           TYA  
6DAD: BA           TSX  
6DAE: 8C 88 78     STY  $7888
6DB1: 77           ???  
6DB2: 77           ???  
6DB3: 87           ???  
6DB4: 68           PLA  
6DB5: 66 55        ROR  $55
6DB7: 75 A8        ADC  $A8,X
6DB9: DB           ???  
6DBA: 9C           ???  
6DBB: 98           TYA  
6DBC: 78           SEI  
6DBD: 77           ???  
6DBE: 77           ???  
6DBF: 77           ???  
6DC0: 67           ???  
6DC1: 55 44        EOR  $44,X
6DC3: 75 A9        ADC  $A9,X
6DC5: EC 9C 88     CPX  $889C
6DC8: 78           SEI  
6DC9: 87           ???  
6DCA: 88           DEY  
6DCB: 77           ???  
6DCC: 57           ???  
6DCD: 44           ???  
6DCE: 44           ???  
6DCF: 76 B9        ROR  $B9,X
6DD1: DC           ???  
6DD2: 9C           ???  
6DD3: 88           DEY  
6DD4: 78           SEI  
6DD5: 77           ???  
6DD6: 87           ???  
6DD7: 77           ???  
6DD8: 56 55        LSR  $55,X
6DDA: 55 76        EOR  $76,X
6DDC: A9 CB        LDA  #$CB
6DDE: 8C 88 77     STY  $7788
6DE1: 77           ???  
6DE2: 77           ???  
6DE3: 77           ???  
6DE4: 66 55        ROR  $55
6DE6: 65 87        ADC  $87
6DE8: B9 CB 8C     LDA  $8CCB,Y
6DEB: 78           SEI  
6DEC: 67           ???  
6DED: 66 66        ROR  $66
6DEF: 76 66        ROR  $66,X
6DF1: 66 76        ROR  $76
6DF3: 97           ???  
6DF4: AA           TAX  
6DF5: CB           ???  
6DF6: 8C 77 67     STY  $6777
6DF9: 66 66        ROR  $66
6DFB: 66 66        ROR  $66
6DFD: 76 77        ROR  $77,X
6DFF: 87           ???  
6E00: AA           TAX  
6E01: CB           ???  
6E02: 8C 99 78     STY  $7899
6E05: 78           SEI  
6E06: 45 76        EOR  $76
6E08: 46 54        LSR  $54
6E0A: 76 A9        ROR  $A9,X
6E0C: 78           SEI  
6E0D: FB           ???  
6E0E: 8C B9 58     STY  $58B9
6E11: A6 4A        LDX  $4A
6E13: 62           ???  
6E14: 68           PLA  
6E15: 63           ???  
6E16: 67           ???  
6E17: BA           TSX  
6E18: 79 F8 9C     ADC  $9CF8,Y
6E1B: 88           DEY  
6E1C: 89           ???  
6E1D: 76 57        ROR  $57,X
6E1F: 76 66        ROR  $66,X
6E21: 86 26        STX  $26
6E23: C7           ???  
6E24: 7A           ???  
6E25: F8           SED  
6E26: 8C 88 78     STY  $7888
6E29: 67           ???  
6E2A: 66 76        ROR  $76
6E2C: 77           ???  
6E2D: 88           DEY  
6E2E: 67           ???  
6E2F: 87           ???  
6E30: 88           DEY  
6E31: DA           ???  
6E32: 7C           ???  
6E33: 87           ???  
6E34: 88           DEY  
6E35: 67           ???  
6E36: 66 76        ROR  $76
6E38: 77           ???  
6E39: 88           DEY  
6E3A: 67           ???  
6E3B: 87           ???  
6E3C: 99 BA 7C     STA  $7CBA,Y
6E3F: 77           ???  
6E40: 78           SEI  
6E41: 77           ???  
6E42: 66 76        ROR  $76
6E44: 77           ???  
6E45: 88           DEY  
6E46: 77           ???  
6E47: 88           DEY  
6E48: 98           TYA  
6E49: A9 6D        LDA  #$6D
6E4B: 2B           ???  
6E4C: DB           ???  
6E4D: 92           ???  
6E4E: 48           PHA  
6E4F: 96 D4        STX  $D4,Y
6E51: B4 63        LDY  $63,X
6E53: 73           ???  
6E54: 72           ???  
6E55: B6 65        LDX  $65,Y
6E57: 59 9F 72     EOR  $729F,Y
6E5A: E5 60        SBC  $60
6E5C: 9C           ???  
6E5D: 9E           ???  
6E5E: E5 3C        SBC  $3C
6E60: 4E 73 8B     LSR  $8B73
6E63: C7           ???  
6E64: 33           ???  
6E65: E6 71        INC  $71
6E67: 0D CF C4     ORA  $C4CF
6E6A: 1D 07 3D     ORA  $3D07,X
6E6D: 07           ???  
6E6E: E3           ???  
6E6F: E0 1C        CPX  #$1C
6E71: 36 53        ROL  $53,X
6E73: 47           ???  
6E74: 93           ???  
6E75: B6 6D        LDX  $6D,Y
6E77: 4B           ???  
6E78: 5A           ???  
6E79: 28           PLP  
6E7A: 63           ???  
6E7B: 94 96        STY  $96,X
6E7D: A4 E5        LDY  $E5
6E7F: 68           PLA  
6E80: 5D 56 63     EOR  $6356,X
6E83: 6C C7 4A     JMP  ($4AC7)
6E86: E2           ???  
6E87: 74           ???  
6E88: 1C           ???  
6E89: CB           ???  
6E8A: 8C 88 88     STY  $8888
6E8D: 88           DEY  
6E8E: 67           ???  
6E8F: 66 66        ROR  $66
6E91: 76 88        ROR  $88,X
6E93: 78           SEI  
6E94: 87           ???  
6E95: BA           TSX  
6E96: 8C 99 99     STY  $9999
6E99: 88           DEY  
6E9A: 77           ???  
6E9B: 56 55        LSR  $55,X
6E9D: 86 88        STX  $88
6E9F: 77           ???  
6EA0: 98           TYA  
6EA1: BA           TSX  
6EA2: 8C 99 89     STY  $8999
6EA5: 88           DEY  
6EA6: 78           SEI  
6EA7: 56 65        LSR  $65,X
6EA9: 87           ???  
6EAA: 78           SEI  
6EAB: 56 96        LSR  $96,X
6EAD: DB           ???  
6EAE: 8C 99 88     STY  $8899
6EB1: 88           DEY  
6EB2: 88           DEY  
6EB3: 56 65        LSR  $65,X
6EB5: 87           ???  
6EB6: 78           SEI  
6EB7: 56 96        LSR  $96,X
6EB9: DB           ???  
6EBA: 9C           ???  
6EBB: 89           ???  
6EBC: 88           DEY  
6EBD: 78           SEI  
6EBE: 77           ???  
6EBF: 67           ???  
6EC0: 56 76        LSR  $76,X
6EC2: 88           DEY  
6EC3: 67           ???  
6EC4: 86 DB        STX  $DB
6EC6: 8C 88 78     STY  $7888
6EC9: 77           ???  
6ECA: 77           ???  
6ECB: 66 76        ROR  $76
6ECD: 88           DEY  
6ECE: 77           ???  
6ECF: 77           ???  
6ED0: 98           TYA  
6ED1: AA           TAX  
6ED2: 8C 88 88     STY  $8888
6ED5: 77           ???  
6ED6: 66 66        ROR  $66
6ED8: 77           ???  
6ED9: 87           ???  
6EDA: 78           SEI  
6EDB: 88           DEY  
6EDC: 88           DEY  
6EDD: A9 8C        LDA  #$8C
6EDF: A9 99        LDA  #$99
6EE1: 78           SEI  
6EE2: 67           ???  
6EE3: 55 66        EOR  $66,X
6EE5: 66 76        ROR  $76
6EE7: 98           TYA  
6EE8: 79 C9 9C     ADC  $9CC9,Y
6EEB: 99 88 77     STA  $7788,Y
6EEE: 77           ???  
6EEF: 56 76        LSR  $76,X
6EF1: 66 66        ROR  $66
6EF3: 87           ???  
6EF4: 99 C9 8C     STA  $8CC9,Y
6EF7: 99 78 77     STA  $7778,Y
6EFA: 66 66        ROR  $66
6EFC: 67           ???  
6EFD: 76 67        ROR  $67,X
6EFF: 97           ???  
6F00: 9A           TXS  
6F01: CA           DEX  
6F02: 8C 88 78     STY  $7888
6F05: 77           ???  
6F06: 66 76        ROR  $76
6F08: 77           ???  
6F09: 77           ???  
6F0A: 77           ???  
6F0B: 87           ???  
6F0C: 99 AA 8C     STA  $8CAA,Y
6F0F: 88           DEY  
6F10: 88           DEY  
6F11: 67           ???  
6F12: 66 66        ROR  $66
6F14: 77           ???  
6F15: 88           DEY  
6F16: 78           SEI  
6F17: 87           ???  
6F18: 88           DEY  
6F19: A9 8C        LDA  #$8C
6F1B: 88           DEY  
6F1C: 77           ???  
6F1D: 77           ???  
6F1E: 66 76        ROR  $76
6F20: 77           ???  
6F21: 88           DEY  
6F22: 77           ???  
6F23: 87           ???  
6F24: 98           TYA  
6F25: A9 8C        LDA  #$8C
6F27: 89           ???  
6F28: 88           DEY  
6F29: 67           ???  
6F2A: 66 66        ROR  $66
6F2C: 77           ???  
6F2D: 77           ???  
6F2E: 66 87        ROR  $87
6F30: 99 BA 8C     STA  $8CBA,Y
6F33: 88           DEY  
6F34: 78           SEI  
6F35: 77           ???  
6F36: 66 66        ROR  $66
6F38: 77           ???  
6F39: 66 66        ROR  $66
6F3B: 87           ???  
6F3C: A9 BB        LDA  #$BB
6F3E: 8C 77 77     STY  $7777
6F41: 77           ???  
6F42: 77           ???  
6F43: 77           ???  
6F44: 77           ???  
6F45: 77           ???  
6F46: 77           ???  
6F47: 87           ???  
6F48: 98           TYA  
6F49: AA           TAX  
6F4A: 8C 78 77     STY  $7778
6F4D: 77           ???  
6F4E: 77           ???  
6F4F: 77           ???  
6F50: 77           ???  
6F51: 77           ???  
6F52: 77           ???  
6F53: 87           ???  
6F54: 98           TYA  
6F55: AA           TAX  
6F56: 8C 99 89     STY  $8999
6F59: 67           ???  
6F5A: 66 66        ROR  $66
6F5C: 66 66        ROR  $66
6F5E: 66 77        ROR  $77
6F60: A8           TAY  
6F61: CB           ???  
6F62: 8C 87 AA     STY  $AA87
6F65: 8A           TXA  
6F66: 56 65        LSR  $65,X
6F68: 77           ???  
6F69: 77           ???  
6F6A: 56 55        LSR  $55,X
6F6C: A7           ???  
6F6D: EC 6C 76     CPX  $766C
6F70: 98           TYA  
6F71: AA           TAX  
6F72: 58           CLI  
6F73: 65 77        ADC  $77
6F75: 99 36 32     STA  $3236,Y
6F78: A7           ???  
6F79: FD 8C 55     SBC  $558C,X
6F7C: 87           ???  
6F7D: CA           DEX  
6F7E: 69 55        ADC  #$55
6F80: 87           ???  
6F81: A9 26        LDA  #$26
6F83: 31 A7        AND  ($A7),Y
6F85: FC           ???  
6F86: 5C           ???  
6F87: A8           TAY  
6F88: 7A           ???  
6F89: 76 A8        ROR  $A8,X
6F8B: 9B           ???  
6F8C: 25 94        AND  $94
6F8E: 7A           ???  
6F8F: 24 83        BIT  $83
6F91: FD 8C 88     SBC  $888C,X
6F94: 88           DEY  
6F95: 98           TYA  
6F96: 78           SEI  
6F97: 66 66        ROR  $66
6F99: 55 65        EOR  $65,X
6F9B: 98           TYA  
6F9C: 77           ???  
6F9D: EA           NOP  
6F9E: 8C 87 78     STY  $7887
6FA1: 66 67        ROR  $67
6FA3: 66 65        ROR  $65
6FA5: 77           ???  
6FA6: 66 A8        ROR  $A8
6FA8: 79 D9 8C     ADC  $8CD9,Y
6FAB: 77           ???  
6FAC: 77           ???  
6FAD: 77           ???  
6FAE: 77           ???  
6FAF: 77           ???  
6FB0: 77           ???  
6FB1: 77           ???  
6FB2: 77           ???  
6FB3: 88           DEY  
6FB4: 99 A9 8C     STA  $8CA9,Y
6FB7: 88           DEY  
6FB8: 78           SEI  
6FB9: 77           ???  
6FBA: 77           ???  
6FBB: 77           ???  
6FBC: 77           ???  
6FBD: 77           ???  
6FBE: 67           ???  
6FBF: 76 98        ROR  $98,X
6FC1: B9 8C 88     LDA  $888C,Y
6FC4: 88           DEY  
6FC5: 77           ???  
6FC6: 66 66        ROR  $66
6FC8: 77           ???  
6FC9: 77           ???  
6FCA: 66 87        ROR  $87
6FCC: 98           TYA  
6FCD: BA           TSX  
6FCE: 8C 88 88     STY  $8888
6FD1: 67           ???  
6FD2: 66 66        ROR  $66
6FD4: 76 77        ROR  $77,X
6FD6: 77           ???  
6FD7: 87           ???  
6FD8: 99 AA 7C     STA  $7CAA,Y
6FDB: 88           DEY  
6FDC: 88           DEY  
6FDD: 67           ???  
6FDE: 56 65        LSR  $65,X
6FE0: 76 77        ROR  $77,X
6FE2: 77           ???  
6FE3: 88           DEY  
6FE4: A9 AA        LDA  #$AA
6FE6: 8C 88 87     STY  $8788
6FE9: 77           ???  
6FEA: 67           ???  
6FEB: 55 65        EOR  $65,X
6FED: 77           ???  
6FEE: 77           ???  
6FEF: 77           ???  
6FF0: A9 CB        LDA  #$CB
6FF2: 6C 99 89     JMP  ($8999)
6FF5: 87           ???  
6FF6: A9 79        LDA  #$79
6FF8: 35 63        AND  $63,X
6FFA: 78           SEI  
6FFB: 55 96        EOR  $96,X
6FFD: FC           ???  
6FFE: 3C           ???  
6FFF: 84 AB        STY  $AB
7001: 88           DEY  
7002: CA           DEX  
7003: 8A           TXA  
7004: 16 61        ASL  $61,X
7006: 79 65 87     ADC  $8765,Y
7009: FB           ???  
700A: 5C           ???  
700B: 64           ???  
700C: A9 AA        LDA  #$AA
700E: 99 A9 37     STA  $37A9,Y
7011: 41 88        EOR  ($88,X)
7013: 66 76        ROR  $76
7015: FB           ???  
7016: 5C           ???  
7017: 87           ???  
7018: 88           DEY  
7019: 98           TYA  
701A: 89           ???  
701B: 88           DEY  
701C: 46 53        LSR  $53
701E: 87           ???  
701F: 78           SEI  
7020: 86 FB        STX  $FB
7022: 1D F8 F0     ORA  $F0F8,X
7025: E1 C3        SBC  ($C3,X)
7027: 0F           ???  
7028: 3E 78 79     ROL  $7978,X
702B: B0 F8        BCS  $7025
702D: E1 83        SBC  ($83,X)
702F: 17           ???  
7030: CA           DEX  
7031: CC 3B B5     CPY  $B53B
7034: F1 F5        SBC  ($F5),Y
7036: C2           ???  
7037: 8D 3C 2C     STA  $2C3C
703A: CB           ???  
703B: A5 74        LDA  $74
703D: 3C           ???  
703E: B5 64        LDA  $64,X
7040: B5 CA        LDA  $CA,X
7042: 2D F0 48     AND  $48F0
7045: A7           ???  
7046: 87           ???  
7047: 55 27        EOR  $27,X
7049: B5 8C        LDA  $8C,X
704B: 77           ???  
704C: 77           ???  
704D: 66 66        ROR  $66
704F: 66 76        ROR  $76
7051: 87           ???  
7052: 88           DEY  
7053: 88           DEY  
7054: 98           TYA  
7055: AA           TAX  
7056: 7C           ???  
7057: 77           ???  
7058: 77           ???  
7059: 66 66        ROR  $66
705B: 55 66        EOR  $66,X
705D: 87           ???  
705E: 88           DEY  
705F: 88           DEY  
7060: 99 BA 8C     STA  $8CBA,Y
7063: 78           SEI  
7064: 77           ???  
7065: 66 66        ROR  $66
7067: 66 77        ROR  $77
7069: 87           ???  
706A: 77           ???  
706B: 87           ???  
706C: 98           TYA  
706D: AA           TAX  
706E: 9C           ???  
706F: 99 88 77     STA  $7788,Y
7072: 77           ???  
7073: 77           ???  
7074: 66 66        ROR  $66
7076: 66 87        ROR  $87
7078: A9 BA        LDA  #$BA
707A: 8C 99 98     STY  $9899
707D: 78           SEI  
707E: 77           ???  
707F: 67           ???  
7080: 87           ???  
7081: 56 45        LSR  $45,X
7083: 54           ???  
7084: A8           TAY  
7085: FC           ???  
7086: 6C 66 A8     JMP  ($A866)
7089: AA           TAX  
708A: 78           SEI  
708B: 57           ???  
708C: A6 78        LDX  $78
708E: 36 21        ROL  $21,X
7090: B7           ???  
7091: FD 6C 89     SBC  $896C,X
7094: 88           DEY  
7095: 76 B9        ROR  $B9,X
7097: 69 56        ADC  #$56
7099: 94 7B        STY  $7B,X
709B: 12           ???  
709C: 73           ???  
709D: FD 8C 54     SBC  $548C,X
70A0: CA           DEX  
70A1: 9A           TXS  
70A2: 35 A6        AND  $A6,X
70A4: 5A           ???  
70A5: 53           ???  
70A6: 67           ???  
70A7: 66 86        ROR  $86
70A9: FB           ???  
70AA: 8C 78 87     STY  $8778
70AD: 78           SEI  
70AE: 66 67        ROR  $67
70B0: 76 88        ROR  $88,X
70B2: 77           ???  
70B3: 88           DEY  
70B4: 87           ???  
70B5: C9 8C        CMP  #$8C
70B7: 78           SEI  
70B8: 77           ???  
70B9: 77           ???  
70BA: 76 77        ROR  $77,X
70BC: 77           ???  
70BD: 88           DEY  
70BE: 77           ???  
70BF: 88           DEY  
70C0: 88           DEY  
70C1: B9 8C 88     LDA  $888C,Y
70C4: 78           SEI  
70C5: 77           ???  
70C6: 66 66        ROR  $66
70C8: 76 77        ROR  $77,X
70CA: 66 98        ROR  $98
70CC: 98           TYA  
70CD: DA           ???  
70CE: 8C A9 78     STY  $78A9
70D1: 87           ???  
70D2: 56 77        LSR  $77,X
70D4: 55 76        EOR  $76,X
70D6: 55 97        EOR  $97,X
70D8: A9 DB        LDA  #$DB
70DA: 8C 99 78     STY  $7899
70DD: 87           ???  
70DE: 56 76        LSR  $76,X
70E0: 67           ???  
70E1: 87           ???  
70E2: 67           ???  
70E3: 87           ???  
70E4: 98           TYA  
70E5: BA           TSX  
70E6: 8C 88 88     STY  $8888
70E9: 67           ???  
70EA: 66 66        ROR  $66
70EC: 76 88        ROR  $88,X
70EE: 88           DEY  
70EF: 88           DEY  
70F0: 88           DEY  
70F1: A9 7C        LDA  #$7C
70F3: 88           DEY  
70F4: 88           DEY  
70F5: 77           ???  
70F6: 66 66        ROR  $66
70F8: 77           ???  
70F9: 77           ???  
70FA: 77           ???  
70FB: 87           ???  
70FC: 98           TYA  
70FD: BA           TSX  
70FE: 8C 88 88     STY  $8888
7101: 77           ???  
7102: 66 66        ROR  $66
7104: 77           ???  
7105: 77           ???  
7106: 77           ???  
7107: 87           ???  
7108: 98           TYA  
7109: BA           TSX  
710A: 8C 78 77     STY  $7778
710D: 77           ???  
710E: 77           ???  
710F: 77           ???  
7110: 77           ???  
7111: 77           ???  
7112: 77           ???  
7113: 88           DEY  
7114: 99 A9 8C     STA  $8CA9,Y
7117: 88           DEY  
7118: 78           SEI  
7119: 77           ???  
711A: 77           ???  
711B: 77           ???  
711C: 67           ???  
711D: 66 87        ROR  $87
711F: 89           ???  
7120: 87           ???  
7121: B9 8C 88     LDA  $888C,Y
7124: 77           ???  
7125: 77           ???  
7126: 77           ???  
7127: 77           ???  
7128: 66 66        ROR  $66
712A: 87           ???  
712B: 88           DEY  
712C: 88           DEY  
712D: BA           TSX  
712E: 9C           ???  
712F: 78           SEI  
7130: 77           ???  
7131: 77           ???  
7132: 87           ???  
7133: 78           SEI  
7134: 56 65        LSR  $65,X
7136: 88           DEY  
7137: 78           SEI  
7138: 87           ???  
7139: CA           DEX  
713A: 9C           ???  
713B: 89           ???  
713C: 88           DEY  
713D: 77           ???  
713E: 87           ???  
713F: 78           SEI  
7140: 56 65        LSR  $65,X
7142: 87           ???  
7143: 78           SEI  
7144: 87           ???  
7145: CA           DEX  
7146: 9C           ???  
7147: 99 78 77     STA  $7778,Y
714A: 77           ???  
714B: 77           ???  
714C: 66 65        ROR  $65
714E: 87           ???  
714F: 78           SEI  
7150: 87           ???  
7151: CA           DEX  
7152: 9C           ???  
7153: 99 78 77     STA  $7778,Y
7156: 77           ???  
7157: 77           ???  
7158: 67           ???  
7159: 66 86        ROR  $86
715B: 78           SEI  
715C: 87           ???  
715D: CA           DEX  
715E: 8C 88 88     STY  $8888
7161: 77           ???  
7162: 66 87        ROR  $87
7164: 78           SEI  
7165: 76 87        ROR  $87,X
7167: 77           ???  
7168: 87           ???  
7169: CA           DEX  
716A: 8C 88 88     STY  $8888
716D: 67           ???  
716E: 66 77        ROR  $77
7170: 77           ???  
7171: 77           ???  
7172: 77           ???  
7173: 77           ???  
7174: 98           TYA  
7175: AA           TAX  
7176: 8C 88 88     STY  $8888
7179: 67           ???  
717A: 66 77        ROR  $77
717C: 77           ???  
717D: 77           ???  
717E: 77           ???  
717F: 87           ???  
7180: 98           TYA  
7181: AA           TAX  
7182: 8C 88 88     STY  $8888
7185: 67           ???  
7186: 76 77        ROR  $77,X
7188: 77           ???  
7189: 77           ???  
718A: 77           ???  
718B: 87           ???  
718C: 98           TYA  
718D: A9 7C        LDA  #$7C
718F: 88           DEY  
7190: 88           DEY  
7191: 77           ???  
7192: 77           ???  
7193: 76 77        ROR  $77,X
7195: 77           ???  
7196: 77           ???  
7197: 77           ???  
7198: 98           TYA  
7199: BA           TSX  
719A: 8C 88 88     STY  $8888
719D: 77           ???  
719E: 66 76        ROR  $76
71A0: 77           ???  
71A1: 66 66        ROR  $66
71A3: 87           ???  
71A4: A9 BA        LDA  #$BA
71A6: 9C           ???  
71A7: 88           DEY  
71A8: 67           ???  
71A9: 66 66        ROR  $66
71AB: 66 77        ROR  $77
71AD: 77           ???  
71AE: 77           ???  
71AF: 88           DEY  
71B0: 99 AA 8C     STA  $8CAA,Y
71B3: 88           DEY  
71B4: 77           ???  
71B5: 67           ???  
71B6: 66 66        ROR  $66
71B8: 77           ???  
71B9: 67           ???  
71BA: 66 87        ROR  $87
71BC: A9 BA        LDA  #$BA
71BE: 8C 88 78     STY  $7888
71C1: 67           ???  
71C2: 66 66        ROR  $66
71C4: 77           ???  
71C5: 77           ???  
71C6: 66 77        ROR  $77
71C8: A9 CB        LDA  #$CB
71CA: 8C 87 99     STY  $9987
71CD: 99 9A 45     STA  $459A,Y
71D0: 45 74        EOR  $74
71D2: 68           PLA  
71D3: 54           ???  
71D4: A7           ???  
71D5: FD 4C 85     SBC  $854C,X
71D8: 9B           ???  
71D9: 97           ???  
71DA: DC           ???  
71DB: 79 16 61     ADC  $6116,Y
71DE: 78           SEI  
71DF: 55 86        EOR  $86,X
71E1: FB           ???  
71E2: 5C           ???  
71E3: 64           ???  
71E4: A9 AA        LDA  #$AA
71E6: 89           ???  
71E7: A9 37        LDA  #$37
71E9: 40           RTI  
71EA: 78           SEI  
71EB: 67           ???  
71EC: 75 FB        ADC  $FB,X
71EE: 6C 76 97     JMP  ($9776)
71F1: BA           TSX  
71F2: 79 98 58     ADC  $5898,Y
71F5: 43           ???  
71F6: 86 78        STX  $78
71F8: 76 EA        ROR  $EA,X
71FA: 6C A9 46     JMP  ($46A9)
71FD: 64           ???  
71FE: 57           ???  
71FF: 64           ???  
7200: 77           ???  
7201: 87           ???  
7202: 66 EB        ROR  $EB
7204: 3A           ???  
7205: F6 8C        INC  $8C,X
7207: 66 67        ROR  $67
7209: 44           ???  
720A: 76 45        ROR  $45,X
720C: 77           ???  
720D: A7           ???  
720E: 47           ???  
720F: F9 5C F6     SBC  $F65C,Y
7212: 8C 37 97     STY  $9737
7215: 26 84        ROL  $84
7217: 57           ???  
7218: 46 C6        LSR  $C6
721A: 48           PHA  
721B: F9 6E F4     SBC  $F46E,Y
721E: 9C           ???  
721F: 89           ???  
7220: 88           DEY  
7221: 78           SEI  
7222: 57           ???  
7223: 66 56        ROR  $56
7225: 64           ???  
7226: 76 88        ROR  $88,X
7228: 98           TYA  
7229: EB           ???  
722A: 8C 88 98     STY  $9888
722D: 89           ???  
722E: 67           ???  
722F: 76 67        ROR  $67,X
7231: 54           ???  
7232: 66 87        ROR  $87
7234: 98           TYA  
7235: EA           NOP  
7236: 8C 77 87     STY  $8777
7239: 99 79 76     STA  $7679,Y
723C: 78           SEI  
723D: 55 55        EOR  $55,X
723F: 76 A8        ROR  $A8,X
7241: CB           ???  
7242: 8C 88 88     STY  $8888
7245: 88           DEY  
7246: 78           SEI  
7247: 87           ???  
7248: 67           ???  
7249: 65 66        ADC  $66
724B: 76 88        ROR  $88,X
724D: DA           ???  
724E: 7C           ???  
724F: 99 89 87     STA  $8789,Y
7252: 88           DEY  
7253: 77           ???  
7254: 67           ???  
7255: 66 66        ROR  $66
7257: 76 98        ROR  $98,X
7259: CA           DEX  
725A: 8C 88 78     STY  $7888
725D: 77           ???  
725E: 77           ???  
725F: 77           ???  
7260: 77           ???  
7261: 77           ???  
7262: 77           ???  
7263: 77           ???  
7264: 98           TYA  
7265: AA           TAX  
7266: 8C 88 88     STY  $8888
7269: 67           ???  
726A: 76 77        ROR  $77,X
726C: 77           ???  
726D: 77           ???  
726E: 77           ???  
726F: 77           ???  
7270: 98           TYA  
7271: AA           TAX  
7272: 8C 78 77     STY  $7778
7275: 67           ???  
7276: 76 77        ROR  $77,X
7278: 77           ???  
7279: 77           ???  
727A: 77           ???  
727B: 88           DEY  
727C: 99 A9 8C     STA  $8CA9,Y
727F: 99 87 88     STA  $8887,Y
7282: 46 54        LSR  $54
7284: 55 55        EOR  $55,X
7286: 76 AA        ROR  $AA,X
7288: 88           DEY  
7289: FB           ???  
728A: 8C AB 66     STY  $66AB
728D: A8           TAY  
728E: 48           PHA  
728F: 44           ???  
7290: 54           ???  
7291: 55 65        EOR  $65,X
7293: DB           ???  
7294: 79 FA 8C     ADC  $8CFA,Y
7297: 99 88 77     STA  $7788,Y
729A: 67           ???  
729B: 57           ???  
729C: 53           ???  
729D: 77           ???  
729E: 55 CA        EOR  $CA,X
72A0: 69 E8        ADC  #$E8
72A2: 8C 88 87     STY  $8788
72A5: 68           PLA  
72A6: 66 77        ROR  $77
72A8: 86 88        STX  $88
72AA: 56 87        LSR  $87,X
72AC: 88           DEY  
72AD: C9 7C        CMP  #$7C
72AF: 87           ???  
72B0: 88           DEY  
72B1: 77           ???  
72B2: 66 77        ROR  $77
72B4: 77           ???  
72B5: 88           DEY  
72B6: 67           ???  
72B7: 87           ???  
72B8: 98           TYA  
72B9: BA           TSX  
72BA: F5 E1        SBC  $E1,X
72BC: E1 E1        SBC  ($E1,X)
72BE: 83           ???  
72BF: 07           ???  
72C0: 0F           ???  
72C1: 3E F3 F8     ROL  $F8F3,X
72C4: E0 C1        CPX  #$C1
72C6: 83           ???  
72C7: 07           ???  
72C8: 1F           ???  
72C9: 9C           ???  
72CA: 83           ???  
72CB: CB           ???  
72CC: 53           ???  
72CD: 65 71        ADC  $71
72CF: 58           CLI  
72D0: 6E B1 B5     ROR  $B5B1
72D3: D9 B3 74     CMP  $74B3,Y
72D6: 52           ???  
72D7: 5B           ???  
72D8: 97           ???  
72D9: 3A           ???  
72DA: 27           ???  
72DB: 7D 5C B2     ADC  $B25C,X
72DE: 55 4B        EOR  $4B,X
72E0: 97           ???  
72E1: 34           ???  
72E2: 17           ???  
72E3: 4F           ???  
72E4: 96 B4        STX  $B4,Y
72E6: 2C 75 B2     BIT  $B275
72E9: 85 8C        STA  $8C
72EB: 89           ???  
72EC: 88           DEY  
72ED: 77           ???  
72EE: 77           ???  
72EF: 77           ???  
72F0: 67           ???  
72F1: 66 66        ROR  $66
72F3: 87           ???  
72F4: A9 AA        LDA  #$AA
72F6: 8C 99 99     STY  $9999
72F9: 88           DEY  
72FA: 67           ???  
72FB: 66 77        ROR  $77
72FD: 66 55        ROR  $55
72FF: 65 A8        ADC  $A8
7301: DC           ???  
7302: 5C           ???  
7303: 75 BA        ADC  $BA,X
7305: AB           ???  
7306: 78           SEI  
7307: 55 88        EOR  $88,X
7309: 87           ???  
730A: 36 32        ROL  $32,X
730C: A6 FD        LDX  $FD
730E: 6C 65 A9     JMP  ($A965)
7311: BB           ???  
7312: 79 55 87     ADC  $8755,Y
7315: 98           TYA  
7316: 36 21        ROL  $21,X
7318: A6 FE        LDX  $FE
731A: 7C           ???  
731B: 55 97        EOR  $97,X
731D: BB           ???  
731E: 8A           TXA  
731F: 55 76        EOR  $76,X
7321: 98           TYA  
7322: 37           ???  
7323: 31 A6        AND  ($A6),Y
7325: FD 9C 67     SBC  $679C,X
7328: 77           ???  
7329: A8           TAY  
732A: 9A           TXS  
732B: 56 65        LSR  $65,X
732D: A8           TAY  
732E: 59 22 95     EOR  $9522,Y
7331: FD 7C 78     SBC  $787C,X
7334: 77           ???  
7335: A7           ???  
7336: 9A           TXS  
7337: 58           CLI  
7338: 65 96        ADC  $96
733A: 58           CLI  
733B: 33           ???  
733C: 95 FD        STA  $FD,X
733E: 7C           ???  
733F: 87           ???  
7340: 89           ???  
7341: 88           DEY  
7342: 88           DEY  
7343: 89           ???  
7344: 47           ???  
7345: 74           ???  
7346: 78           SEI  
7347: 46 85        LSR  $85
7349: FB           ???  
734A: 9C           ???  
734B: 76 B9        ROR  $B9,X
734D: 8B           ???  
734E: 33           ???  
734F: B7           ???  
7350: 59 43 65     EOR  $6543,Y
7353: 87           ???  
7354: 88           DEY  
7355: FB           ???  
7356: 8C 88 A9     STY  $A988
7359: 79 44 86     ADC  $8644,Y
735C: 78           SEI  
735D: 76 66        ROR  $66,X
735F: 87           ???  
7360: 99 CA 7C     STA  $7CCA,Y
7363: 87           ???  
7364: 88           DEY  
7365: 78           SEI  
7366: 56 76        LSR  $76,X
7368: 87           ???  
7369: 99 67 77     STA  $7767,Y
736C: 87           ???  
736D: C9 7C        CMP  #$7C
736F: 87           ???  
7370: 88           DEY  
7371: 78           SEI  
7372: 56 66        LSR  $66,X
7374: 87           ???  
7375: 99 78 77     STA  $7778,Y
7378: 87           ???  
7379: B9 7C 87     LDA  $877C,Y
737C: 88           DEY  
737D: 77           ???  
737E: 66 66        ROR  $66
7380: 87           ???  
7381: 98           TYA  
7382: 78           SEI  
7383: 77           ???  
7384: 88           DEY  
7385: B9 8C 77     LDA  $778C,Y
7388: 77           ???  
7389: 77           ???  
738A: 66 77        ROR  $77
738C: 77           ???  
738D: 88           DEY  
738E: 77           ???  
738F: 87           ???  
7390: 99 A9 93     STA  $93A9,Y
7393: 17           ???  
7394: DA           ???  
7395: E4 2D        CPX  $2D
7397: D3           ???  
7398: 52           ???  
7399: B5 D5        LDA  $D5,X
739B: 5A           ???  
739C: 1C           ???  
739D: CE B1 52     DEC  $52B1
73A0: 4B           ???  
73A1: 29 9C        AND  #$9C
73A3: 57           ???  
73A4: 76 36        ROR  $36,X
73A6: 53           ???  
73A7: 76 56        ROR  $56,X
73A9: 66 86        ROR  $86
73AB: BC 78 F9     LDY  $F978,X
73AE: BC 47 64     LDY  $6447,X
73B1: 68           PLA  
73B2: 33           ???  
73B3: 44           ???  
73B4: 75 67        ADC  $67,X
73B6: 74           ???  
73B7: CC 89 FA     CPY  $FA89
73BA: 8C 68 77     STY  $7768
73BD: 77           ???  
73BE: 54           ???  
73BF: 75 66        ADC  $66,X
73C1: 66 87        ROR  $87
73C3: AA           TAX  
73C4: 99 B9 9C     STA  $9CB9,Y
73C7: 8A           TXA  
73C8: 87           ???  
73C9: 79 44 66     ADC  $6644,Y
73CC: 45 53        EOR  $53
73CE: 96 AB        STX  $AB,Y
73D0: 97           ???  
73D1: FB           ???  
73D2: 9C           ???  
73D3: 9A           TXS  
73D4: 88           DEY  
73D5: AA           TAX  
73D6: 25 84        AND  $84
73D8: 59 21 74     EOR  $7421,Y
73DB: AA           TAX  
73DC: 99 FC 8C     STA  $8CFC,Y
73DF: AA           TAX  
73E0: 68           PLA  
73E1: B9 37 95     LDA  $9537,Y
73E4: 7B           ???  
73E5: 22           ???  
73E6: 52           ???  
73E7: 98           TYA  
73E8: 98           TYA  
73E9: FC           ???  
73EA: 8C 99 88     STY  $8899
73ED: 98           TYA  
73EE: 57           ???  
73EF: 85 79        STA  $79
73F1: 44           ???  
73F2: 54           ???  
73F3: 77           ???  
73F4: A9 FB        LDA  #$FB
73F6: 8C 99 88     STY  $8899
73F9: 98           TYA  
73FA: 69 64        ADC  #$64
73FC: 87           ???  
73FD: 45 55        EOR  $55
73FF: 86 A8        STX  $A8
7401: EC 8C 99     CPX  $998C
7404: 89           ???  
7405: 88           DEY  
7406: 68           PLA  
7407: 65 77        ADC  $77
7409: 45 54        EOR  $54
740B: 87           ???  
740C: A9 EB        LDA  #$EB
740E: 9C           ???  
740F: 99 98 89     STA  $8998,Y
7412: 57           ???  
7413: 64           ???  
7414: 77           ???  
7415: 45 55        EOR  $55
7417: 87           ???  
7418: A9 DB        LDA  #$DB
741A: 7C           ???  
741B: 88           DEY  
741C: 78           SEI  
741D: 67           ???  
741E: 66 77        ROR  $77
7420: 77           ???  
7421: 77           ???  
7422: 77           ???  
7423: 88           DEY  
7424: 98           TYA  
7425: CA           DEX  
7426: 8C 88 78     STY  $7888
7429: 67           ???  
742A: 66 66        ROR  $66
742C: 77           ???  
742D: 77           ???  
742E: 77           ???  
742F: 87           ???  
7430: 98           TYA  
7431: CA           DEX  
7432: 8C 88 89     STY  $8988
7435: 67           ???  
7436: 66 66        ROR  $66
7438: 76 87        ROR  $87,X
743A: 78           SEI  
743B: 88           DEY  
743C: 98           TYA  
743D: BA           TSX  
743E: 8C 88 88     STY  $8888
7441: 67           ???  
7442: 66 66        ROR  $66
7444: 77           ???  
7445: 87           ???  
7446: 78           SEI  
7447: 88           DEY  
7448: 88           DEY  
7449: A9 8C        LDA  #$8C
744B: 78           SEI  
744C: 77           ???  
744D: 67           ???  
744E: 76 77        ROR  $77,X
7450: 77           ???  
7451: 77           ???  
7452: 77           ???  
7453: 87           ???  
7454: 98           TYA  
7455: A9 8C        LDA  #$8C
7457: 78           SEI  
7458: 77           ???  
7459: 77           ???  
745A: 77           ???  
745B: 76 77        ROR  $77,X
745D: 66 87        ROR  $87
745F: 88           DEY  
7460: 88           DEY  
7461: B9 7C AA     LDA  $AA7C,Y
7464: 89           ???  
7465: 88           DEY  
7466: 77           ???  
7467: 78           SEI  
7468: 24 84        BIT  $84
746A: 78           SEI  
746B: 56 96        LSR  $96,X
746D: FC           ???  
746E: 5C           ???  
746F: A7           ???  
7470: 8A           TXA  
7471: 87           ???  
7472: 87           ???  
7473: AB           ???  
7474: 26 83        ROL  $83
7476: 68           PLA  
7477: 44           ???  
7478: 85 FD        STA  $FD
747A: 6C 97 78     JMP  ($7897)
747D: 77           ???  
747E: 86 AA        STX  $AA
7480: 46 96        LSR  $96
7482: 58           CLI  
7483: 34           ???  
7484: 85 FC        STA  $FC
7486: 6C 98 78     JMP  ($7898)
7489: 86 99        STX  $99
748B: 8A           TXA  
748C: 45 96        EOR  $96
748E: 58           CLI  
748F: 34           ???  
7490: 84 FD        STY  $FD
7492: 7C           ???  
7493: 77           ???  
7494: 87           ???  
7495: A9 89        LDA  #$89
7497: 67           ???  
7498: 66 98        ROR  $98
749A: 58           CLI  
749B: 33           ???  
749C: 95 FC        STA  $FC,X
749E: 7C           ???  
749F: 98           TYA  
74A0: AA           TAX  
74A1: 89           ???  
74A2: 56 65        LSR  $65,X
74A4: 97           ???  
74A5: 89           ???  
74A6: 46 54        LSR  $54
74A8: 96 EC        STX  $EC,Y
74AA: 8C 99 AA     STY  $AA99
74AD: 89           ???  
74AE: 56 54        LSR  $54,X
74B0: 76 88        ROR  $88,X
74B2: 67           ???  
74B3: 76 98        ROR  $98,X
74B5: CA           DEX  
74B6: 8C 78 77     STY  $7778
74B9: 77           ???  
74BA: 66 66        ROR  $66
74BC: 76 87        ROR  $87,X
74BE: 78           SEI  
74BF: 88           DEY  
74C0: 98           TYA  
74C1: B9 7C 88     LDA  $887C,Y
74C4: 87           ???  
74C5: 77           ???  
74C6: 76 76        ROR  $76,X
74C8: 77           ???  
74C9: 78           SEI  
74CA: 77           ???  
74CB: 97           ???  
74CC: A7           ???  
74CD: A7           ???  
74CE: 8C 88 87     STY  $8788
74D1: 78           SEI  
74D2: 66 66        ROR  $66
74D4: 65 87        ADC  $87
74D6: 88           DEY  
74D7: 88           DEY  
74D8: 98           TYA  
74D9: A9 7C        LDA  #$7C
74DB: 88           DEY  
74DC: 77           ???  
74DD: 78           SEI  
74DE: 66 77        ROR  $77
74E0: 76 98        ROR  $98,X
74E2: 67           ???  
74E3: 87           ???  
74E4: 88           DEY  
74E5: D9 7C 78     CMP  $787C,Y
74E8: 77           ???  
74E9: 78           SEI  
74EA: 65 77        ADC  $77
74EC: 66 98        ROR  $98
74EE: 67           ???  
74EF: 87           ???  
74F0: 99 B9 7C     STA  $7CB9,Y
74F3: 77           ???  
74F4: 77           ???  
74F5: 77           ???  
74F6: 76 77        ROR  $77,X
74F8: 77           ???  
74F9: 87           ???  
74FA: 77           ???  
74FB: 98           TYA  
74FC: 99 A9 8C     STA  $8CA9,Y
74FF: 88           DEY  
7500: 78           SEI  
7501: 77           ???  
7502: 67           ???  
7503: 66 66        ROR  $66
7505: 76 77        ROR  $77,X
7507: 99 89 B9     STA  $B989,Y
750A: 8C 88 77     STY  $7788
750D: 66 56        ROR  $56
750F: 66 65        ROR  $65
7511: 87           ???  
7512: 77           ???  
7513: A9 89        LDA  #$89
7515: B9 7C 78     LDA  $787C,Y
7518: 67           ???  
7519: 77           ???  
751A: 66 76        ROR  $76
751C: 67           ???  
751D: 86 78        STX  $78
751F: A7           ???  
7520: 8A           TXA  
7521: B8           CLV  
7522: 7C           ???  
7523: 87           ???  
7524: 67           ???  
7525: 76 67        ROR  $67,X
7527: 76 67        ROR  $67,X
7529: 86 78        STX  $78
752B: A7           ???  
752C: 8A           TXA  
752D: B7           ???  
752E: 7C           ???  
752F: 87           ???  
7530: 67           ???  
7531: 76 67        ROR  $67,X
7533: 76 78        ROR  $78,X
7535: 85 7A        STA  $7A
7537: A6 7B        LDX  $7B
7539: B7           ???  
753A: E3           ???  
753B: 39 96 4D     AND  $4D96,Y
753E: B9 91 8D     LDA  $8D91,Y
7541: 99 73 3C     STA  $3C73,Y
7544: 8E C7 E3     STX  $E3C7
7547: 70 78        BVS  $75C1
7549: 98           TYA  
754A: 3D C7 46     AND  $46C7,X
754D: 8E 31 63     STX  $6331
7550: 74           ???  
7551: 3C           ???  
7552: 8C 88 78     STY  $7888
7555: 67           ???  
7556: 45 54        EOR  $54
7558: 76 87        ROR  $87,X
755A: 88           DEY  
755B: 87           ???  
755C: 99 BA 7C     STA  $7CBA,Y
755F: 77           ???  
7560: 77           ???  
7561: 77           ???  
7562: 56 65        LSR  $65,X
7564: 77           ???  
7565: 87           ???  
7566: 77           ???  
7567: 87           ???  
7568: A9 CA        LDA  #$CA
756A: 7C           ???  
756B: A8           TAY  
756C: 58           CLI  
756D: 75 57        ADC  $57,X
756F: 55 35        EOR  $35,X
7571: 85 78        STA  $78
7573: 87           ???  
7574: A9 FB        LDA  #$FB
7576: 8C 87 57     STY  $5787
7579: 75 57        ADC  $57,X
757B: 54           ???  
757C: 56 75        LSR  $75,X
757E: 56 C9        LSR  $C9,X
7580: 7A           ???  
7581: F9 8C 77     SBC  $778C,Y
7584: 67           ???  
7585: 66 55        ROR  $55
7587: 55 55        EOR  $55,X
7589: 97           ???  
758A: 56 D9        LSR  $D9,X
758C: 7A           ???  
758D: E8           INX  
758E: 9C           ???  
758F: 68           PLA  
7590: 66 77        ROR  $77
7592: 66 35        ROR  $35
7594: 76 88        ROR  $88,X
7596: 53           ???  
7597: DD 59 F6     CMP  $F659,X
759A: 9C           ???  
759B: 68           PLA  
759C: 55 A8        EOR  $A8,X
759E: 68           PLA  
759F: 33           ???  
75A0: 97           ???  
75A1: 47           ???  
75A2: 62           ???  
75A3: CC 79 D9     CPY  $D979
75A6: 8C 9A 46     STY  $469A
75A9: 85 88        STA  $88
75AB: 57           ???  
75AC: 45 53        EOR  $53
75AE: A7           ???  
75AF: 8B           ???  
75B0: 76 FA        ROR  $FA,X
75B2: 7C           ???  
75B3: 89           ???  
75B4: 56 76        LSR  $76,X
75B6: 77           ???  
75B7: 66 57        ROR  $57
75B9: 43           ???  
75BA: B7           ???  
75BB: 8C 66 FA     STY  $FA66
75BE: 8C 67 76     STY  $7667
75C1: 88           DEY  
75C2: 67           ???  
75C3: 76 88        ROR  $88,X
75C5: 77           ???  
75C6: 87           ???  
75C7: 99 88 A9     STA  $A988,Y
75CA: 8C 78 77     STY  $7778
75CD: 77           ???  
75CE: 77           ???  
75CF: 77           ???  
75D0: 66 65        ROR  $65
75D2: 66 77        ROR  $77
75D4: A9 DB        LDA  #$DB
75D6: 9C           ???  
75D7: 88           DEY  
75D8: 77           ???  
75D9: 77           ???  
75DA: 77           ???  
75DB: 67           ???  
75DC: 66 55        ROR  $55
75DE: 65 87        ADC  $87
75E0: BA           TSX  
75E1: DC           ???  
75E2: 9C           ???  
75E3: AA           TAX  
75E4: 89           ???  
75E5: 67           ???  
75E6: 66 77        ROR  $77
75E8: 77           ???  
75E9: 67           ???  
75EA: 45 65        EOR  $65
75EC: A8           TAY  
75ED: EC 8C A9     CPX  $A98C
75F0: BB           ???  
75F1: 8A           TXA  
75F2: 46 44        LSR  $44
75F4: 75 78        ADC  $78,X
75F6: 56 66        LSR  $66,X
75F8: 97           ???  
75F9: EC 8C 98     CPX  $988C
75FC: 89           ???  
75FD: 77           ???  
75FE: 56 65        LSR  $65,X
7600: 77           ???  
7601: 87           ???  
7602: 66 66        ROR  $66
7604: A8           TAY  
7605: EB           ???  
7606: 8C 98 78     STY  $7898
7609: 67           ???  
760A: 65 65        ADC  $65
760C: 77           ???  
760D: 77           ???  
760E: 66 76        ROR  $76
7610: A9 DB        LDA  #$DB
7612: 8C 88 98     STY  $9888
7615: 89           ???  
7616: 67           ???  
7617: 55 66        EOR  $66,X
7619: 76 56        ROR  $56,X
761B: 65 A8        ADC  $A8
761D: FC           ???  
761E: 5C           ???  
761F: 76 78        ROR  $78,X
7621: 97           ???  
7622: DC           ???  
7623: 7A           ???  
7624: 25 72        AND  $72
7626: 89           ???  
7627: 45 75        EOR  $75
7629: FC           ???  
762A: 5C           ???  
762B: 54           ???  
762C: A8           TAY  
762D: AA           TAX  
762E: 89           ???  
762F: A9 38        LDA  #$38
7631: 50 99        BVC  $75CC
7633: 67           ???  
7634: 66 FA        ROR  $FA
7636: 7C           ???  
7637: 55 97        EOR  $97,X
7639: CA           DEX  
763A: 7B           ???  
763B: 96 59        STX  $59,Y
763D: 31 97        AND  ($97),Y
763F: 79 66 FA     ADC  $FA66,Y
7642: 9C           ???  
7643: 77           ???  
7644: A8           TAY  
7645: 9A           TXS  
7646: 47           ???  
7647: 84 8A        STY  $8A
7649: 33           ???  
764A: 76 77        ROR  $77,X
764C: 86 FB        STX  $FB
764E: 7C           ???  
764F: A9 79        LDA  #$79
7651: 65 77        ADC  $77
7653: 76 78        ROR  $78,X
7655: 76 78        ROR  $78,X
7657: 77           ???  
7658: 98           TYA  
7659: CA           DEX  
765A: 8C 78 77     STY  $7778
765D: 56 65        LSR  $65,X
765F: 77           ???  
7660: 76 88        ROR  $88,X
7662: 77           ???  
7663: 88           DEY  
7664: 98           TYA  
7665: BA           TSX  
7666: 6C 88 78     JMP  ($7888)
7669: 87           ???  
766A: 99 78 76     STA  $7678,Y
766D: 88           DEY  
766E: 58           CLI  
766F: 86 56        STX  $56
7671: 53           ???  
7672: 67           ???  
7673: BA           TSX  
7674: 78           SEI  
7675: FA           ???  
7676: 6C 76 87     JMP  ($8776)
7679: 89           ???  
767A: 87           ???  
767B: BB           ???  
767C: 57           ???  
767D: B7           ???  
767E: 49 53        EOR  #$53
7680: 77           ???  
7681: 56 65        LSR  $65,X
7683: AA           TAX  
7684: 87           ???  
7685: F9 7C 88     SBC  $887C,Y
7688: 87           ???  
7689: 88           DEY  
768A: 78           SEI  
768B: 88           DEY  
768C: 77           ???  
768D: 66 87        ROR  $87
768F: 57           ???  
7690: 85 79        STA  $79
7692: 55 A9        EOR  $A9,X
7694: 78           SEI  
7695: C9 8C        CMP  #$8C
7697: 77           ???  
7698: 77           ???  
7699: 77           ???  
769A: 98           TYA  
769B: 88           DEY  
769C: 88           DEY  
769D: 67           ???  
769E: 66 77        ROR  $77
76A0: 87           ???  
76A1: 88           DEY  
76A2: 66 87        ROR  $87
76A4: 88           DEY  
76A5: C9 7C        CMP  #$7C
76A7: 77           ???  
76A8: 88           DEY  
76A9: 88           DEY  
76AA: 88           DEY  
76AB: 88           DEY  
76AC: 88           DEY  
76AD: 67           ???  
76AE: 66 77        ROR  $77
76B0: 87           ???  
76B1: 88           DEY  
76B2: 77           ???  
76B3: 87           ???  
76B4: 88           DEY  
76B5: A9 FF        LDA  #$FF
76B7: FF           ???  
76B8: FF           ???  
76B9: FF           ???  
76BA: FF           ???  
76BB: FF           ???  
76BC: FF           ???  
76BD: FF           ???  
76BE: FF           ???  
76BF: FF           ???  