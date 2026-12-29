5000: 00           BRK  
5001: 00           BRK  
5002: 00           BRK  
5003: 00           BRK  
5004: 00           BRK  
5005: 00           BRK  
5006: 00           BRK  
5007: 00           BRK  
5008: 00           BRK  
5009: 00           BRK  
500A: 00           BRK  
500B: 00           BRK  
500C: 00           BRK  
500D: 00           BRK  
500E: 00           BRK  
500F: 00           BRK  
5010: 00           BRK  
5011: 00           BRK  
5012: 00           BRK  
5013: 00           BRK  
5014: 00           BRK  
5015: 00           BRK  
5016: 00           BRK  
5017: 00           BRK  
5018: 00           BRK  
5019: 00           BRK  
501A: 00           BRK  
501B: 3C 00 EE     NOP  $EE00,X
501E: 00           BRK  
501F: 00           BRK  
5020: 00           BRK  
5021: 00           BRK  
5022: 66 66        ROR  $66
5024: 18           CLC  
5025: 62           JAM  
5026: 3C 06 0C     NOP  $0C06,X
5029: 30 00        BMI  $502B
502B: 00           BRK  
502C: 00           BRK  
502D: 00           BRK  
502E: 00           BRK  
502F: 00           BRK  
5030: 00           BRK  
5031: 00           BRK  
5032: 00           BRK  
5033: 00           BRK  
5034: 00           BRK  
5035: 00           BRK  
5036: 00           BRK  
5037: 00           BRK  
5038: 00           BRK  
5039: 00           BRK  
503A: 00           BRK  
503B: 00           BRK  
503C: 0E 00 00     ASL  $0000
503F: 3C 00 00     NOP  $0000,X
5042: 00           BRK  
5043: 00           BRK  
5044: 3C 00 00     NOP  $0000,X
5047: 00           BRK  
5048: 3F 3C FC     RLA  $FC3C,X
504B: 00           BRK  
504C: 08           PHP  
504D: C0 02        CPY  #$02
504F: 80 FF        NOP  #$FF
5051: C0 C0        CPY  #$C0
5053: 03 00        SLO  ($00,X)
5055: 00           BRK  
5056: 03 00        SLO  ($00,X)
5058: 0C 00 38     NOP  $3800
505B: 00           BRK  
505C: 03 00        SLO  ($00,X)
505E: C0 FF        CPY  #$FF
5060: FF F0 00     ISB  $00F0,X
5063: FF AA EA     ISB  $EAAA,X
5066: CC 03 00     CPY  $0003
5069: FF 07 FF     ISB  $FF07,X
506C: FD 7F FF     SBC  $FF7F,X
506F: FF 41 40     ISB  $4041,X
5072: 40           RTI  
5073: 01 00        ORA  ($00,X)
5075: 00           BRK  
5076: 01 00        ORA  ($00,X)
5078: 7D 7F 7F     ADC  $7F7F,X
507B: FD FF FF     SBC  $FFFF,X
507E: FD FF 55     SBC  $55FF,X
5081: AA           TAX  
5082: AA           TAX  
5083: AA           TAX  
5084: AA           TAX  
5085: AA           TAX  
5086: AA           TAX  
5087: AA           TAX  
5088: AA           TAX  
5089: AA           TAX  
508A: AA           TAX  
508B: AA           TAX  
508C: AA           TAX  
508D: AA           TAX  
508E: AA           TAX  
508F: AA           TAX  
5090: AA           TAX  
5091: AA           TAX  
5092: AA           TAX  
5093: AA           TAX  
5094: AA           TAX  
5095: AA           TAX  
5096: AA           TAX  
5097: AA           TAX  
5098: AA           TAX  
5099: AA           TAX  
509A: AA           TAX  
509B: 3C 00 00     NOP  $0000,X
509E: 00           BRK  
509F: 81 AA        STA  ($AA,X)
50A1: AA           TAX  
50A2: 99 99 E7     STA  $E799,Y
50A5: 9D C3 F9     STA  $F9C3,X
50A8: F3 CF        ISB  ($CF),Y
50AA: AA           TAX  
50AB: FF AA AA     ISB  $AAAA,X
50AE: FF FF AA     ISB  $AAFF,X
50B1: AA           TAX  
50B2: AA           TAX  
50B3: AA           TAX  
50B4: AA           TAX  
50B5: AA           TAX  
50B6: AA           TAX  
50B7: AA           TAX  
50B8: AA           TAX  
50B9: AA           TAX  
50BA: AA           TAX  
50BB: FF EA FF     ISB  $FFEA,X
50BE: AA           TAX  
50BF: C3 00        DCP  ($00,X)
50C1: 00           BRK  
50C2: 00           BRK  
50C3: 00           BRK  
50C4: 00           BRK  
50C5: 00           BRK  
50C6: 00           BRK  
50C7: 00           BRK  
50C8: 00           BRK  
50C9: 00           BRK  
50CA: 00           BRK  
50CB: 00           BRK  
50CC: 00           BRK  
50CD: 00           BRK  
50CE: 00           BRK  
50CF: 00           BRK  
50D0: 72           JAM  
50D1: 3C 4E 3C     NOP  $3C4E,X
50D4: 9F FF 3C     SHA  $3CFF,Y
50D7: FF E7 F9     ISB  $F9E7,X
50DA: F7 E7        ISB  $E7,X
50DC: 3F E7 FF     RLA  $FFE7,X
50DF: 00           BRK  
50E0: FF 0F FF     ISB  $FF0F,X
50E3: 00           BRK  
50E4: FF 3F 33     ISB  $333F,X
50E7: FC FF 00     NOP  $00FF,X
50EA: FC E7 FF     NOP  $FFE7,X
50ED: E7 FF        ISB  $FF
50EF: FF FF E7     ISB  $E7FF,X
50F2: FF E7 3F     ISB  $3FE7,X
50F5: 1F F8 00     SLO  $00F8,X
50F8: 00           BRK  
50F9: FF FC FF     ISB  $FFFC,X
50FC: F0 E7        BEQ  $50E5
50FE: 0F 0F 00     SLO  $000F
5101: 3F 3C 3F     RLA  $3F3C,X
5104: 3C 3F 3F     NOP  $3F3F,X
5107: 3F 33 3F     RLA  $3F33,X
510A: 03 33        SLO  ($33,X)
510C: 30 33        BMI  $5141
510E: 3C 3F 3F     NOP  $3F3F,X
5111: 0C 3F 3F     NOP  $3F3F
5114: 3F 33 33     RLA  $3333,X
5117: 33 33        RLA  ($33),Y
5119: 33 3F        RLA  ($3F),Y
511B: 30 00        BMI  $511D
511D: FE 18 10     INC  $1018,X
5120: 00           BRK  
5121: 0C 66 66     NOP  $6666
5124: 3E 66 66     ROL  $6666,X
5127: 0C 18 18     NOP  $1818
512A: 66 18        ROR  $18
512C: 00           BRK  
512D: 00           BRK  
512E: 00           BRK  
512F: 03 3F        SLO  ($3F,X)
5131: 0C 3F 3F     NOP  $3F3F
5134: 33 3F        RLA  ($3F),Y
5136: 3F 3F 3F     RLA  $3F3F,X
5139: 3F 00 00     RLA  $0000,X
513C: 18           CLC  
513D: 00           BRK  
513E: 00           BRK  
513F: 66 00        ROR  $00
5141: 00           BRK  
5142: 00           BRK  
5143: 00           BRK  
5144: 3C 02 00     NOP  $0002,X
5147: 00           BRK  
5148: C0 F0        CPY  #$F0
514A: 30 00        BMI  $514C
514C: 08           PHP  
514D: E0 02        CPX  #$02
514F: 80 00        NOP  #$00
5151: 30 C0        BMI  $5113
5153: 0C 00 00     NOP  $0000
5156: 03 00        SLO  ($00,X)
5158: 3B 3C BE     RLA  $BE3C,Y
515B: 00           BRK  
515C: 03 00        SLO  ($00,X)
515E: C0 7F        CPY  #$7F
5160: FF F0 00     ISB  $00F0,X
5163: 00           BRK  
5164: FF FF CC     ISB  $CCFF,X
5167: 03 00        SLO  ($00,X)
5169: FE 1F FF     INC  $FF1F,X
516C: F4 1F        NOP  $1F,X
516E: FF FF D7     ISB  $D7FF,X
5171: D0 40        BNE  $51B3
5173: 17 00        SLO  $00,X
5175: 00           BRK  
5176: 01 00        ORA  ($00,X)
5178: 14 1F        NOP  $1F,X
517A: 7F F4 FF     RRA  $FFF4,X
517D: FF FD FF     ISB  $FFFD,X
5180: 55 FE        EOR  $FE,X
5182: FA           NOP  
5183: FE FA FE     INC  $FEFA,X
5186: FE FE EE     INC  $EEFE,X
5189: FE AE EE     INC  $EEAE,X
518C: EA           NOP  
518D: EE FA FE     INC  $FEFA
5190: FE BA FE     INC  $FEBA,X
5193: FE FE EE     INC  $EEFE,X
5196: EE EE EE     INC  $EEEE
5199: EE FE 7E     INC  $7EFE
519C: 00           BRK  
519D: 00           BRK  
519E: 42           JAM  
519F: 42           JAM  
51A0: AA           TAX  
51A1: BA           TSX  
51A2: 99 99 C1     STA  $C199,Y
51A5: 99 99 F3     STA  $F399,Y
51A8: E7 E7        ISB  $E7
51AA: EE E7 AA     INC  $AAE7
51AD: AA           TAX  
51AE: FF FC FE     ISB  $FEFC,X
51B1: BA           TSX  
51B2: FE FE EE     INC  $EEFE,X
51B5: FE FE FE     INC  $FEFE,X
51B8: BA           TSX  
51B9: FE AA FF     INC  $FFAA,X
51BC: EA           NOP  
51BD: FF AA 99     ISB  $99AA,X
51C0: 00           BRK  
51C1: 00           BRK  
51C2: 00           BRK  
51C3: 00           BRK  
51C4: 00           BRK  
51C5: 00           BRK  
51C6: 00           BRK  
51C7: 00           BRK  
51C8: 00           BRK  
51C9: 00           BRK  
51CA: 00           BRK  
51CB: 00           BRK  
51CC: 00           BRK  
51CD: 00           BRK  
51CE: 00           BRK  
51CF: 00           BRK  
51D0: 74 42        NOP  $42,X
51D2: 2E 7E 9F     ROL  $9F7E
51D5: FF 18 C3     ISB  $C318,X
51D8: E7 F9        ISB  $F9
51DA: E3 E7        ISB  ($E7,X)
51DC: 3F E7 FF     RLA  $FFE7,X
51DF: 80 FF        NOP  #$FF
51E1: 0F FF FF     SLO  $FFFF
51E4: FF 3F 33     ISB  $333F,X
51E7: FC FF 01     NOP  $01FF,X
51EA: FC E7 FF     NOP  $FFE7,X
51ED: E7 FF        ISB  $FF
51EF: FF FF E7     ISB  $E7FF,X
51F2: FF E7 3F     ISB  $3FE7,X
51F5: 1F F8 00     SLO  $00F8,X
51F8: 00           BRK  
51F9: FF FC FF     ISB  $FFFC,X
51FC: F0 E7        BEQ  $51E5
51FE: 0F 0F 00     SLO  $000F
5201: 33 33        RLA  ($33),Y
5203: 33 33        RLA  ($33),Y
5205: 30 30        BMI  $5237
5207: 33 33        RLA  ($33),Y
5209: 0C 03 33     NOP  $3303
520C: 30 3F        BMI  $524D
520E: 33 33        RLA  ($33),Y
5210: 33 33        RLA  ($33),Y
5212: 33 33        RLA  ($33),Y
5214: 0C 33 33     NOP  $3333
5217: 33 33        RLA  ($33),Y
5219: 33 03        RLA  ($03),Y
521B: 30 00        BMI  $521D
521D: FE 3C 30     INC  $303C,X
5220: 00           BRK  
5221: 0C 66 FF     NOP  $FF66
5224: 60           RTS  
5225: 0C 3C 18     NOP  $183C
5228: 30 0C        BMI  $5236
522A: 3C 18 00     NOP  $0018,X
522D: 00           BRK  
522E: 00           BRK  
522F: 06 33        ASL  $33
5231: 3C 33 33     NOP  $3333,X
5234: 33 30        RLA  ($30),Y
5236: 33 33        RLA  ($33),Y
5238: 33 33        RLA  ($33),Y
523A: 0C 18 30     NOP  $3018
523D: 7E C0 06     ROR  $06C0,X
5240: 00           BRK  
5241: 00           BRK  
5242: 00           BRK  
5243: 00           BRK  
5244: 3C 0A 30     NOP  $300A,X
5247: 03 03        SLO  ($03,X)
5249: C0 00        CPY  #$00
524B: 00           BRK  
524C: 08           PHP  
524D: 70 08        BVS  $5257
524F: 20 00 0C     JSR  $0C00
5252: 30 30        BMI  $5284
5254: 00           BRK  
5255: 00           BRK  
5256: 0C 00 FF     NOP  $FF00
5259: EF EF 00     ISB  $00EF
525C: 03 00        SLO  ($00,X)
525E: C0 3F        CPY  #$3F
5260: FF F0 00     ISB  $00F0,X
5263: 00           BRK  
5264: FF FF 33     ISB  $33FF,X
5267: 03 00        SLO  ($00,X)
5269: FC 1D FF     NOP  $FF1D,X
526C: F4 07        NOP  $07,X
526E: FF FF FF     ISB  $FFFF,X
5271: F4 D0        NOP  $D0,X
5273: 1F 00 00     SLO  $0000,X
5276: 01 00        ORA  ($00,X)
5278: 00           BRK  
5279: 07 1F        SLO  $1F
527B: D0 FF        BNE  $527C
527D: FF F4 FF     ISB  $FFF4,X
5280: 75 EE        ADC  $EE,X
5282: EE EE EE     INC  $EEEE
5285: EA           NOP  
5286: EA           NOP  
5287: EE EE BA     INC  $BAEE
528A: AE EE EA     LDX  $EAEE
528D: FE EE EE     INC  $EEEE,X
5290: EE EE EE     INC  $EEEE
5293: EE BA EE     INC  $EEBA
5296: EE EE EE     INC  $EEEE
5299: EE AE FF     INC  $FFAE
529C: 00           BRK  
529D: 24 24        BIT  $24
529F: 00           BRK  
52A0: AA           TAX  
52A1: BA           TSX  
52A2: 99 00 9F     STA  $9F00,Y
52A5: F3 C3        ISB  ($C3),Y
52A7: E7 CF        ISB  $CF
52A9: F3 EE        ISB  ($EE),Y
52AB: E7 AA        ISB  $AA
52AD: AA           TAX  
52AE: FF F9 EE     ISB  $EEF9,X
52B1: FA           NOP  
52B2: EE EE EE     INC  $EEEE
52B5: EA           NOP  
52B6: EE EE EE     INC  $EEEE
52B9: EE AA AA     INC  $AAAA
52BC: EA           NOP  
52BD: 81 EA        STA  ($EA,X)
52BF: F9 0C C0     SBC  $C00C,Y
52C2: 00           BRK  
52C3: 00           BRK  
52C4: 30 03        BMI  $52C9
52C6: 00           BRK  
52C7: 00           BRK  
52C8: 00           BRK  
52C9: 00           BRK  
52CA: 00           BRK  
52CB: 00           BRK  
52CC: 00           BRK  
52CD: 18           CLC  
52CE: 0C 24 3C     NOP  $3C24
52D1: 81 3C        STA  ($3C,X)
52D3: FF 9F FF     ISB  $FF9F,X
52D6: 81 81        STA  ($81,X)
52D8: 99 F9 C1     STA  $C1F9,Y
52DB: E7 CF        ISB  $CF
52DD: E7 FC        ISB  $FC
52DF: C0 FF        CPY  #$FF
52E1: 0F FF FF     SLO  $FFFF
52E4: FF 3F CC     ISB  $CC3F,X
52E7: FC FF 03     NOP  $03FF,X
52EA: FC E7 FF     NOP  $FFE7,X
52ED: E7 FF        ISB  $FF
52EF: FF FF E7     ISB  $E7FF,X
52F2: FF E7 3F     ISB  $3FE7,X
52F5: 1F F8 FF     SLO  $FFF8,X
52F8: 00           BRK  
52F9: FF FC FF     ISB  $FFFC,X
52FC: F0 E7        BEQ  $52E5
52FE: 0F 0F 00     SLO  $000F
5301: 33 33        RLA  ($33),Y
5303: 30 33        BMI  $5338
5305: 30 30        BMI  $5337
5307: 30 33        BMI  $533C
5309: 0C 03 33     NOP  $3303
530C: 30 3F        BMI  $534D
530E: 33 33        RLA  ($33),Y
5310: 33 33        RLA  ($33),Y
5312: 33 30        RLA  ($30),Y
5314: 0C 33 33     NOP  $3333
5317: 33 33        RLA  ($33),Y
5319: 33 03        RLA  ($03),Y
531B: 30 00        BMI  $531D
531D: EE 7E 7F     INC  $7F7E
5320: 00           BRK  
5321: 0C 00 66     NOP  $6600
5324: 3C 18 38     NOP  $3818,X
5327: 00           BRK  
5328: 30 0C        BMI  $5336
532A: FF 7E 00     ISB  $007E,X
532D: 00           BRK  
532E: 00           BRK  
532F: 0C 33 0C     NOP  $0C33
5332: 03 03        SLO  ($03,X)
5334: 33 30        RLA  ($30),Y
5336: 30 33        BMI  $536B
5338: 33 33        RLA  ($33),Y
533A: 00           BRK  
533B: 00           BRK  
533C: 60           RTS  
533D: 00           BRK  
533E: 30 0C        BMI  $534C
5340: FF FF FF     ISB  $FFFF,X
5343: FF 3C 0F     ISB  $0F3C,X
5346: 70 0C        BVS  $5354
5348: 0F 00 00     SLO  $0000
534B: 00           BRK  
534C: 08           PHP  
534D: 38           SEC  
534E: 2A           ROL  A
534F: A8           TAY  
5350: 00           BRK  
5351: 03 30        SLO  ($30,X)
5353: C0 FF        CPY  #$FF
5355: 00           BRK  
5356: 0C 00 EE     NOP  $EE00
5359: FB BB 00     ISB  $00BB,Y
535C: 03 00        SLO  ($00,X)
535E: C0 1F        CPY  #$1F
5360: FF F0 00     ISB  $00F0,X
5363: 00           BRK  
5364: FF FF 33     ISB  $33FF,X
5367: 03 00        SLO  ($00,X)
5369: F8           SED  
536A: 7D FF F4     ADC  $F4FF,X
536D: 1F FF FF     SLO  $FFFF,X
5370: FF F4 D0     ISB  $D0F4,X
5373: 7F 10 00     RRA  $0010,X
5376: 07 01        SLO  $01
5378: 00           BRK  
5379: 07 1F        SLO  $1F
537B: 40           RTI  
537C: D7 FF        DCP  $FF,X
537E: F4 FD        NOP  $FD,X
5380: 5D EE EE     EOR  $EEEE,X
5383: EA           NOP  
5384: EE EA EA     INC  $EAEA
5387: EA           NOP  
5388: EE BA AE     INC  $AEBA
538B: EE EA FE     INC  $FEEA
538E: EE EE EE     INC  $EEEE
5391: EE EE EA     INC  $EAEE
5394: BA           TSX  
5395: EE EE EE     INC  $EEEE
5398: EE EE AE     INC  $AEEE
539B: 7E 18 18     ROR  $1818,X
539E: 18           CLC  
539F: 18           CLC  
53A0: AA           TAX  
53A1: BA           TSX  
53A2: FF 99 C3     ISB  $C399,X
53A5: E7 C7        ISB  $C7
53A7: FF CF F3     ISB  $F3CF,X
53AA: BA           TSX  
53AB: 81 AA        STA  ($AA,X)
53AD: AA           TAX  
53AE: FF F3 EE     ISB  $EEF3,X
53B1: BA           TSX  
53B2: AE AE EE     LDX  $EEAE
53B5: EA           NOP  
53B6: EA           NOP  
53B7: EE EE EE     INC  $EEEE
53BA: EA           NOP  
53BB: AA           TAX  
53BC: EA           NOP  
53BD: FF FA F3     ISB  $F3FA,X
53C0: 00           BRK  
53C1: 00           BRK  
53C2: 00           BRK  
53C3: 00           BRK  
53C4: 00           BRK  
53C5: 00           BRK  
53C6: 00           BRK  
53C7: 00           BRK  
53C8: 00           BRK  
53C9: 00           BRK  
53CA: 00           BRK  
53CB: 00           BRK  
53CC: 0C 24 33     NOP  $3324
53CF: 81 3F        STA  ($3F,X)
53D1: 66 FC        ROR  $FC
53D3: 7E 9F F8     ROR  $F89F,X
53D6: C3 99        DCP  ($99,X)
53D8: 99 F9 80     STA  $80F9,Y
53DB: 00           BRK  
53DC: CF E7 C1     DCP  $C1E7
53DF: E0 FF        CPX  #$FF
53E1: 0F FF FF     SLO  $FFFF
53E4: FF 3F CC     ISB  $CC3F,X
53E7: FC FF 07     NOP  $07FF,X
53EA: FC E0 FF     NOP  $FFE0,X
53ED: E0 07        CPX  #$07
53EF: FF E0 00     ISB  $00E0,X
53F2: 00           BRK  
53F3: 07 3F        SLO  $3F
53F5: 1F F8 FF     SLO  $FFF8,X
53F8: FF FF FC     ISB  $FCFF,X
53FB: FF F0 07     ISB  $07F0,X
53FE: 0F 0F 0C     SLO  $0C0F
5401: 3F 3C 30     RLA  $303C,X
5404: 33 3C        RLA  ($3C),Y
5406: 3C 3F 3F     NOP  $3F3F,X
5409: 0C 03 3C     NOP  $3C03
540C: 30 33        BMI  $5441
540E: 33 33        RLA  ($33),Y
5410: 3F 33 3F     RLA  $3F33,X
5413: 3F 0C 33     RLA  $330C,X
5416: 33 33        RLA  ($33),Y
5418: 0C 0C 0C     NOP  $0C0C
541B: 30 00        BMI  $541D
541D: EE 18 7F     INC  $7F18
5420: 00           BRK  
5421: 0C 00 FF     NOP  $FF00
5424: 06 30        ASL  $30
5426: 67 00        RRA  $00
5428: 30 0C        BMI  $5436
542A: 3C 18 00     NOP  $0018,X
542D: 0F 00 18     SLO  $1800
5430: 33 0C        RLA  ($0C),Y
5432: 0C 0F 3F     NOP  $3F0F
5435: 3F 3F 03     RLA  $033F,X
5438: 0C 3F 00     NOP  $003F
543B: 00           BRK  
543C: 30 7E        BMI  $54BC
543E: FC 18 FF     NOP  $FF18,X
5441: FF FF FF     ISB  $FFFF,X
5444: 3C 3F CC     NOP  $CC3F,X
5447: 30 3C        BMI  $5485
5449: 00           BRK  
544A: 00           BRK  
544B: 00           BRK  
544C: 08           PHP  
544D: 1C 20 08     NOP  $0820,X
5450: 00           BRK  
5451: 00           BRK  
5452: 0C 00 00     NOP  $0000
5455: C0 30        CPY  #$30
5457: 03 FF        SLO  ($FF,X)
5459: FF FF C0     ISB  $C0FF,X
545C: 03 03        SLO  ($03,X)
545E: C0 0F        CPY  #$0F
5460: FF F0 FF     ISB  $FFF0,X
5463: 00           BRK  
5464: FF FF CC     ISB  $CCFF,X
5467: 03 CC        SLO  ($CC,X)
5469: F0 74        BEQ  $54DF
546B: FB FD 07     ISB  $07FD,Y
546E: F7 FF        ISB  $FF,X
5470: FF FD F4     ISB  $F4FD,X
5473: FF 5D 40     ISB  $405D,X
5476: 1F 07 00     SLO  $0007,X
5479: 01 07        ORA  ($07,X)
547B: 00           BRK  
547C: 41 7F        EOR  ($7F,X)
547E: D0 F4        BNE  $5474
5480: 57 FE        SRE  $FE,X
5482: FA           NOP  
5483: EA           NOP  
5484: EE FA FA     INC  $FAFA
5487: FE FE BA     INC  $BAFE,X
548A: AE FA EA     LDX  $EAFA
548D: EE EE EE     INC  $EEEE
5490: FE EE FE     INC  $FEEE,X
5493: FE BA EE     INC  $EEBA,X
5496: EE FE BA     INC  $BAFE
5499: BA           TSX  
549A: BA           TSX  
549B: 3C 00 24     NOP  $2400,X
549E: 24 00        BIT  $00
54A0: AA           TAX  
54A1: BA           TSX  
54A2: FF 00 F9     ISB  $F900,X
54A5: CF 98 FF     DCP  $FF98
54A8: CF F3 FE     DCP  $FEF3
54AB: E7 AA        ISB  $AA
54AD: BE FF E7     LDX  $E7FF,Y
54B0: EE BA BA     INC  $BABA
54B3: BE FE FE     LDX  $FEFE,Y
54B6: FE AE BA     INC  $BAAE,X
54B9: FE AA AA     INC  $AAAA,X
54BC: EA           NOP  
54BD: 81 EA        STA  ($EA,X)
54BF: E7 00        ISB  $00
54C1: 00           BRK  
54C2: 00           BRK  
54C3: 00           BRK  
54C4: 00           BRK  
54C5: 00           BRK  
54C6: 00           BRK  
54C7: 00           BRK  
54C8: 00           BRK  
54C9: 00           BRK  
54CA: 18           CLC  
54CB: 00           BRK  
54CC: 0C 24 33     NOP  $3324
54CF: 00           BRK  
54D0: 3F 3C FC     RLA  $FC3C,X
54D3: 3C 9F F0     NOP  $F09F,X
54D6: C3 99        DCP  ($99,X)
54D8: E7 F9        ISB  $F9
54DA: C1 00        CMP  ($00,X)
54DC: 3F E7 89     RLA  $89E7,X
54DF: F0 FF        BEQ  $54E0
54E1: 0F 00 FF     SLO  $FF00
54E4: FF 3F 33     ISB  $333F,X
54E7: FC 33 0F     NOP  $0F33,X
54EA: FC E0 F0     NOP  $F0E0,X
54ED: E0 07        CPX  #$07
54EF: FF E0 00     ISB  $00E0,X
54F2: 00           BRK  
54F3: 07 3F        SLO  $3F
54F5: 1F F8 FF     SLO  $FFF8,X
54F8: FF FF FC     ISB  $FCFF,X
54FB: 0F FF 07     SLO  $07FF
54FE: FF F0 00     ISB  $00F0,X
5501: 33 33        RLA  ($33),Y
5503: 30 33        BMI  $5538
5505: 30 30        BMI  $5537
5507: 33 33        RLA  ($33),Y
5509: 0C 33 33     NOP  $3333
550C: 30 33        BMI  $5541
550E: 33 33        RLA  ($33),Y
5510: 30 33        BMI  $5545
5512: 3C 03 0C     NOP  $0C03,X
5515: 33 33        RLA  ($33),Y
5517: 3F 33 0C     RLA  $0C33,X
551A: 30 30        BMI  $554C
551C: 00           BRK  
551D: EE 18 30     INC  $3018
5520: 00           BRK  
5521: 00           BRK  
5522: 00           BRK  
5523: 66 7C        ROR  $7C
5525: 66 66        ROR  $66
5527: 00           BRK  
5528: 18           CLC  
5529: 18           CLC  
552A: 66 18        ROR  $18
552C: 00           BRK  
552D: 00           BRK  
552E: 00           BRK  
552F: 30 33        BMI  $5564
5531: 0C 30 03     NOP  $0330
5534: 03 03        SLO  ($03,X)
5536: 33 0C        RLA  ($0C),Y
5538: 33 03        RLA  ($03),Y
553A: 0C 18 18     NOP  $1818
553D: 00           BRK  
553E: 30 00        BMI  $5540
5540: 00           BRK  
5541: F0 00        BEQ  $5543
5543: 3C 3C 3F     NOP  $3F3C,X
5546: CC 30 F0     CPY  $F030
5549: 00           BRK  
554A: 00           BRK  
554B: 00           BRK  
554C: 08           PHP  
554D: 0E 2A A8     ASL  $A82A
5550: 00           BRK  
5551: 00           BRK  
5552: 0C 00 00     NOP  $0000
5555: 30 30        BMI  $5587
5557: 0C DB 2C     NOP  $2CDB
555A: FA           NOP  
555B: 30 03        BMI  $5560
555D: 0C C0 07     NOP  $07C0
5560: FF F0 FF     ISB  $FFF0,X
5563: 00           BRK  
5564: FF FF CC     ISB  $CCFF,X
5567: 03 CC        SLO  ($CC,X)
5569: E0 74        CPX  #$74
556B: FF F4 07     ISB  $07F4,X
556E: FF FF FF     ISB  $FFFF,X
5571: FF F4 FF     ISB  $FFF4,X
5574: FF D0 1F     ISB  $1FD0,X
5577: 07 00        SLO  $00
5579: 00           BRK  
557A: 07 00        SLO  $00
557C: 00           BRK  
557D: 1F 40 F4     SLO  $F440,X
5580: 5D EE EE     EOR  $EEEE,X
5583: EA           NOP  
5584: EE EA EA     INC  $EAEA
5587: EE EE BA     INC  $BAEE
558A: EE EE EA     INC  $EAEE
558D: EE EE EE     INC  $EEEE
5590: EA           NOP  
5591: EE FA AE     INC  $AEFA
5594: BA           TSX  
5595: EE EE FE     INC  $FEEE
5598: EE BA EA     INC  $EABA
559B: 18           CLC  
559C: 00           BRK  
559D: 00           BRK  
559E: 42           JAM  
559F: 42           JAM  
55A0: AA           TAX  
55A1: AA           TAX  
55A2: FF 99 83     ISB  $8399,X
55A5: 99 99 FF     STA  $FF99,Y
55A8: E7 E7        ISB  $E7
55AA: BA           TSX  
55AB: E7 BA        ISB  $BA
55AD: AA           TAX  
55AE: E7 CF        ISB  $CF
55B0: EE BA EA     INC  $EABA
55B3: AE AE AE     LDX  $AEAE
55B6: EE BA EE     INC  $EEBA
55B9: AE AA AA     LDX  $AAAA
55BC: EA           NOP  
55BD: FF AA FF     ISB  $FFAA,X
55C0: 0C C0 00     NOP  $00C0
55C3: 00           BRK  
55C4: 30 03        BMI  $55C9
55C6: 00           BRK  
55C7: 00           BRK  
55C8: 00           BRK  
55C9: 00           BRK  
55CA: 00           BRK  
55CB: 00           BRK  
55CC: 00           BRK  
55CD: 18           CLC  
55CE: 0C 81 18     NOP  $1881
55D1: 18           CLC  
55D2: 18           CLC  
55D3: 18           CLC  
55D4: 9F E3 81     SHA  $81E3,Y
55D7: 81 E7        STA  ($E7,X)
55D9: F9 E3 E7     SBC  $E7E3,Y
55DC: 3F E7 C9     RLA  $C9E7,X
55DF: F8           SED  
55E0: FF 0F 00     ISB  $000F,X
55E3: FF FF 3F     ISB  $3FFF,X
55E6: 33 FC        RLA  ($FC),Y
55E8: 33 1F        RLA  ($1F),Y
55EA: FC E7 F0     NOP  $F0E7,X
55ED: FF E7 FF     ISB  $FFE7,X
55F0: E7 FF        ISB  $FF
55F2: E7 E7        ISB  $E7
55F4: 3F 1F F8     RLA  $F81F,X
55F7: FF FF 00     ISB  $00FF,X
55FA: FC 0F FF     NOP  $FF0F,X
55FD: FF FF F0     ISB  $F0FF,X
5600: 00           BRK  
5601: 33 33        RLA  ($33),Y
5603: 33 33        RLA  ($33),Y
5605: 30 30        BMI  $5637
5607: 33 33        RLA  ($33),Y
5609: 0C 33 33     NOP  $3333
560C: 30 33        BMI  $5641
560E: 33 33        RLA  ($33),Y
5610: 30 3C        BMI  $564E
5612: 33 33        RLA  ($33),Y
5614: 0C 33 0C     NOP  $0C33
5617: 3F 33 0C     RLA  $0C33,X
561A: 30 3C        BMI  $5658
561C: 00           BRK  
561D: EE 18 10     INC  $1018
5620: 00           BRK  
5621: 00           BRK  
5622: 00           BRK  
5623: 66 18        ROR  $18
5625: 46 3F        LSR  $3F
5627: 00           BRK  
5628: 0C 30 00     NOP  $0030
562B: 00           BRK  
562C: 0C 00 0C     NOP  $0C00
562F: 60           RTS  
5630: 33 0C        RLA  ($0C),Y
5632: 30 33        BMI  $5667
5634: 03 33        SLO  ($33,X)
5636: 33 0C        RLA  ($0C),Y
5638: 33 0C        RLA  ($0C),Y
563A: 00           BRK  
563B: 18           CLC  
563C: 0E 00 C0     ASL  $C000
563F: 18           CLC  
5640: 00           BRK  
5641: 3F FF F0     RLA  $F0FF,X
5644: 3C FF F3     NOP  $F3FF,X
5647: 33 C0        RLA  ($C0),Y
5649: 00           BRK  
564A: 00           BRK  
564B: 03 2A        SLO  ($2A,X)
564D: 07 AA        SLO  $AA
564F: AA           TAX  
5650: 00           BRK  
5651: 00           BRK  
5652: 03 00        SLO  ($00,X)
5654: 00           BRK  
5655: 0C C0 30     NOP  $30C0
5658: EF 00 BF     ISB  $BF00
565B: 0C 03 30     NOP  $3003
565E: C0 03        CPY  #$03
5660: FF F0 FF     ISB  $FFF0,X
5663: 00           BRK  
5664: FF FF 33     ISB  $33FF,X
5667: 03 33        SLO  ($33,X)
5669: C0 D0        CPY  #$D0
566B: FF F4 17     ISB  $17F4,X
566E: FF FF FF     ISB  $FFFF,X
5671: FF FD FF     ISB  $FFFD,X
5674: FF D4 7F     ISB  $7FD4,X
5677: 1F 00 00     SLO  $0000,X
567A: 01 00        ORA  ($00,X)
567C: 00           BRK  
567D: 17 40        SLO  $40,X
567F: D0 75        BNE  $56F6
5681: EE EE EE     INC  $EEEE
5684: EE EA EA     INC  $EAEA
5687: EE EE BA     INC  $BAEE
568A: EE EE EA     INC  $EAEE
568D: EE EE EE     INC  $EEEE
5690: EA           NOP  
5691: FA           NOP  
5692: EE EE BA     INC  $BAEE
5695: EE BA FE     INC  $FEBA
5698: EE BA EA     INC  $EABA
569B: 3C 18 18     NOP  $1818,X
569E: 18           CLC  
569F: 99 AA BA     STA  $BAAA,Y
56A2: FF 99 E7     ISB  $E799,X
56A5: B9 C0 FF     LDA  $FFC0,Y
56A8: F3 CF        ISB  ($CF),Y
56AA: EE FF BA     INC  $BAFF
56AD: AA           TAX  
56AE: E7 9F        ISB  $9F
56B0: EE BA EA     INC  $EABA
56B3: EE AE EE     INC  $EEAE
56B6: EE BA EE     INC  $EEBA
56B9: BA           TSX  
56BA: EA           NOP  
56BB: AA           TAX  
56BC: EA           NOP  
56BD: FF AA E7     ISB  $E7AA,X
56C0: 00           BRK  
56C1: 00           BRK  
56C2: 00           BRK  
56C3: 00           BRK  
56C4: 00           BRK  
56C5: 00           BRK  
56C6: 00           BRK  
56C7: 00           BRK  
56C8: 00           BRK  
56C9: 00           BRK  
56CA: 00           BRK  
56CB: 00           BRK  
56CC: 0C 00 00     NOP  $0000
56CF: 24 3C        BIT  $3C
56D1: 3C 3C 3C     NOP  $3C3C,X
56D4: 9F E7 18     SHA  $18E7,Y
56D7: C3 C3        DCP  ($C3,X)
56D9: F9 F7 E7     SBC  $E7F7,Y
56DC: CF E7 C9     DCP  $C9E7
56DF: FC FF 0F     NOP  $0FFF,X
56E2: 00           BRK  
56E3: FF FF 3F     ISB  $3FFF,X
56E6: CC FC CC     CPY  $CCFC
56E9: 3F FC E7     RLA  $E7FC,X
56EC: F0 FF        BEQ  $56ED
56EE: E7 00        ISB  $00
56F0: E7 FF        ISB  $FF
56F2: E7 E7        ISB  $E7
56F4: 3F 1F F8     RLA  $F81F,X
56F7: FF FF 00     ISB  $00FF,X
56FA: 00           BRK  
56FB: 0F FF FF     SLO  $FFFF
56FE: FF F0 00     ISB  $00F0,X
5701: 33 3C        RLA  ($3C),Y
5703: 3F 3C 3F     RLA  $3F3C,X
5706: 30 3F        BMI  $5747
5708: 33 3F        RLA  ($3F),Y
570A: 3F 33 3F     RLA  $3F33,X
570D: 33 33        RLA  ($33),Y
570F: 3F 30 0F     RLA  $0F30,X
5712: 33 3F        RLA  ($3F),Y
5714: 0C 3F 0C     NOP  $0C3F
5717: 33 33        RLA  ($33),Y
5719: 0C 3F 00     NOP  $003F
571C: 00           BRK  
571D: AA           TAX  
571E: 18           CLC  
571F: 00           BRK  
5720: 00           BRK  
5721: 0C 00 00     NOP  $0000
5724: 00           BRK  
5725: 00           BRK  
5726: 00           BRK  
5727: 00           BRK  
5728: 00           BRK  
5729: 00           BRK  
572A: 00           BRK  
572B: 00           BRK  
572C: 30 00        BMI  $572E
572E: 0C 00 3F     NOP  $3F00
5731: 3F 3F 3F     RLA  $3F3F,X
5734: 03 3F        SLO  ($3F,X)
5736: 3F 0C 3F     RLA  $3F0C,X
5739: 0C 00 30     NOP  $3000
573C: 00           BRK  
573D: 00           BRK  
573E: 00           BRK  
573F: 00           BRK  
5740: 00           BRK  
5741: 00           BRK  
5742: 00           BRK  
5743: 00           BRK  
5744: 3C FF F3     NOP  $F3FF,X
5747: 3F 00 00     RLA  $0000,X
574A: 00           BRK  
574B: 0F 2A 03     SLO  $032A
574E: AA           TAX  
574F: AA           TAX  
5750: 00           BRK  
5751: 00           BRK  
5752: 03 00        SLO  ($00,X)
5754: 00           BRK  
5755: 03 C0        SLO  ($C0,X)
5757: C0 3E        CPY  #$3E
5759: 00           BRK  
575A: EC 03 03     CPX  $0303
575D: C0 C0        CPY  #$C0
575F: 01 FF        ORA  ($FF,X)
5761: F0 FF        BEQ  $5762
5763: 00           BRK  
5764: FF FF 33     ISB  $33FF,X
5767: 03 33        SLO  ($33,X)
5769: 80 D0        NOP  #$D0
576B: FF FD 7F     ISB  $7FFD,X
576E: FF FF FF     ISB  $FFFF,X
5771: FF FD FF     ISB  $FFFD,X
5774: FF FD 7F     ISB  $7FFD,X
5777: 7F 00 00     RRA  $0000,X
577A: 01 00        ORA  ($00,X)
577C: 00           BRK  
577D: 01 40        ORA  ($40,X)
577F: 40           RTI  
5780: 55 EE        EOR  $EE,X
5782: FA           NOP  
5783: FE FA FE     INC  $FEFA,X
5786: EA           NOP  
5787: FE EE FE     INC  $FEEE,X
578A: FE EE FE     INC  $FEEE,X
578D: EE EE FE     INC  $FEEE
5790: EA           NOP  
5791: BE EE FE     LDX  $FEEE,Y
5794: BA           TSX  
5795: FE BA EE     INC  $EEBA,X
5798: EE BA FE     INC  $FEBA
579B: 7E 18 18     ROR  $1818,X
579E: 18           CLC  
579F: 18           CLC  
57A0: AA           TAX  
57A1: BA           TSX  
57A2: FF FF FF     ISB  $FFFF,X
57A5: FF FF FF     ISB  $FFFF,X
57A8: FF FF EE     ISB  $EEFF,X
57AB: FF EA AA     ISB  $AAEA,X
57AE: FF FF FE     ISB  $FEFF,X
57B1: FE FE FE     INC  $FEFE,X
57B4: AE FE FE     LDX  $FEFE
57B7: BA           TSX  
57B8: FE BA AA     INC  $AABA,X
57BB: AA           TAX  
57BC: EA           NOP  
57BD: FF AA FF     ISB  $FFAA,X
57C0: 00           BRK  
57C1: 00           BRK  
57C2: 00           BRK  
57C3: 00           BRK  
57C4: 00           BRK  
57C5: 00           BRK  
57C6: 00           BRK  
57C7: 00           BRK  
57C8: 00           BRK  
57C9: 00           BRK  
57CA: 00           BRK  
57CB: 00           BRK  
57CC: 0C 18 0C     NOP  $0C18
57CF: 00           BRK  
57D0: 7E 7E 7E     ROR  $7E7E,X
57D3: 7E 9F E7     ROR  $E79F,X
57D6: 3C FF FF     NOP  $FFFF,X
57D9: F9 FF E7     SBC  $E7FF,Y
57DC: CF E7 FF     DCP  $FFE7
57DF: FE FF 0F     INC  $0FFF,X
57E2: 00           BRK  
57E3: FF 00 3F     ISB  $3F00,X
57E6: CC FC CC     CPY  $CCFC
57E9: 7F FC E7     RRA  $E7FC,X
57EC: F0 FF        BEQ  $57ED
57EE: E7 00        ISB  $00
57F0: E7 FF        ISB  $FF
57F2: E7 E7        ISB  $E7
57F4: 3F 1F F8     RLA  $F81F,X
57F7: FF FF 00     ISB  $00FF,X
57FA: 00           BRK  
57FB: 0F FF FF     SLO  $FFFF
57FE: FF F0 8E     ISB  $8EF0,X
5801: 76 58        ROR  $58,X
5803: A9 20        LDA  #$20
5805: 85 6E        STA  $6E
5807: AD 7E 86     LDA  $867E
580A: D0 08        BNE  $5814
580C: AD 74 86     LDA  $8674
580F: 18           CLC  
5810: 69 18        ADC  #$18
5812: 85 6E        STA  $6E
5814: AD 72 86     LDA  $8672
5817: 4A           LSR  A
5818: 4A           LSR  A
5819: 4A           LSR  A
581A: 85 6D        STA  $6D
581C: 4A           LSR  A
581D: 65 6D        ADC  $6D
581F: 85 6D        STA  $6D
5821: A0 00        LDY  #$00
5823: B1 61        LDA  ($61),Y
5825: 8D 62 86     STA  $8662
5828: C8           INY  
5829: B1 61        LDA  ($61),Y
582B: 18           CLC  
582C: E5 6D        SBC  $6D
582E: 8D 64 86     STA  $8664
5831: 20 06 81     JSR  $8106
5834: A4 6E        LDY  $6E
5836: B9 BC 02     LDA  $02BC,Y
5839: 85 69        STA  $69
583B: B9 DD 02     LDA  $02DD,Y
583E: 85 6A        STA  $6A
5840: A2 00        LDX  #$00
5842: A0 00        LDY  #$00
5844: A9 07        LDA  #$07
5846: 85 70        STA  $70
5848: B1 69        LDA  ($69),Y
584A: 9D 80 FF     STA  $FF80,X
584D: 9D 80 7F     STA  $7F80,X
5850: C8           INY  
5851: E8           INX  
5852: B1 69        LDA  ($69),Y
5854: 9D 80 FF     STA  $FF80,X
5857: 9D 80 7F     STA  $7F80,X
585A: C8           INY  
585B: E8           INX  
585C: B1 69        LDA  ($69),Y
585E: 9D 80 FF     STA  $FF80,X
5861: 9D 80 7F     STA  $7F80,X
5864: C8           INY  
5865: E8           INX  
5866: C8           INY  
5867: C8           INY  
5868: C8           INY  
5869: C6 70        DEC  $70
586B: D0 DB        BNE  $5848
586D: A9 FE        LDA  #$FE
586F: 8D F8 CF     STA  $CFF8
5872: 8D F8 4F     STA  $4FF8
5875: A2 00        LDX  #$00
5877: 60           RTS  
5878: 00           BRK  
5879: 00           BRK  
587A: FF FF 7F     ISB  $7FFF,X
587D: 37 DF        RLA  $DF,X
587F: BB 02 FE     LAS  $FE02,Y
5882: 00           BRK  
5883: 00           BRK  
5884: 88           DEY  
5885: 08           PHP  
5886: FF A0 20     ISB  $20A0,X
5889: BC FD FD     LDY  $FDFD,X
588C: 00           BRK  
588D: 00           BRK  
588E: FF 28 50     ISB  $5028,X
5891: FF FF 7F     ISB  $7FFF,X
5894: FF FF FF     ISB  $FFFF,X
5897: C9 01        CMP  #$01
5899: 00           BRK  
589A: 00           BRK  
589B: FF 08 20     ISB  $2008,X
589E: 00           BRK  
589F: 20 FE BF     JSR  $BFFE
58A2: 00           BRK  
58A3: 88           DEY  
58A4: 00           BRK  
58A5: FF FF 28     ISB  $28FF,X
58A8: 20 71 20     JSR  $2071
58AB: FF 1F BD     ISB  $BD1F,X
58AE: AA           TAX  
58AF: 7D FC FF     ADC  $FFFC,X
58B2: FF 80 FF     ISB  $FF80,X
58B5: 00           BRK  
58B6: FF FF FF     ISB  $FFFF,X
58B9: 75 FF        ADC  $FF,X
58BB: 00           BRK  
58BC: 47 40        SRE  $40
58BE: 10 75        BPL  $5935
58C0: 00           BRK  
58C1: 20 FF FF     JSR  $FFFF
58C4: 00           BRK  
58C5: 68           PLA  
58C6: FD 15 00     SBC  $0015,X
58C9: FC 00 7C     NOP  $7C00,X
58CC: 89 FF        NOP  #$FF
58CE: DF 00 AF     DCP  $AF00,X
58D1: FF 00 FF     ISB  $FF00,X
58D4: 00           BRK  
58D5: 74 00        NOP  $00,X
58D7: 00           BRK  
58D8: FF 08 84     ISB  $8408,X
58DB: 00           BRK  
58DC: 30 40        BMI  $591E
58DE: 00           BRK  
58DF: 04 E4        NOP  $E4
58E1: FE EE 00     INC  $00EE,X
58E4: FF CC FF     ISB  $FFCC,X
58E7: EF FC FF     ISB  $FFFC
58EA: FF A5 FF     ISB  $FFA5,X
58ED: A7 43        LAX  $43
58EF: E7 FF        ISB  $FF
58F1: 21 10        AND  ($10,X)
58F3: 43 FF        SRE  ($FF,X)
58F5: FF A8 F5     ISB  $F5A8,X
58F8: EC C0 FB     CPX  $FBC0
58FB: 65 EC        ADC  $EC
58FD: F1 53        SBC  ($53),Y
58FF: F3 AD        ISB  ($AD),Y
5901: 11 D0        ORA  ($D0),Y
5903: 29 EF        AND  #$EF
5905: 8D 11 D0     STA  $D011
5908: A9 2B        LDA  #$2B
590A: 8D 11 D0     STA  $D011
590D: A9 04        LDA  #$04
590F: 8D 88 02     STA  $0288
5912: AD 02 DD     LDA  $DD02
5915: 09 03        ORA  #$03
5917: 8D 02 DD     STA  $DD02
591A: AD 00 DD     LDA  $DD00
591D: 29 FC        AND  #$FC
591F: 8D 00 DD     STA  $DD00
5922: A9 38        LDA  #$38
5924: 8D 18 D0     STA  $D018
5927: A9 18        LDA  #$18
5929: 8D 16 D0     STA  $D016
592C: A9 00        LDA  #$00
592E: 8D 20 D0     STA  $D020
5931: A9 06        LDA  #$06
5933: 8D 21 D0     STA  $D021
5936: A9 0E        LDA  #$0E
5938: 8D 22 D0     STA  $D022
593B: A9 04        LDA  #$04
593D: 8D 23 D0     STA  $D023
5940: 60           RTS  
