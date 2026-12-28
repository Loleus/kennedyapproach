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
501B: 3C           ???  
501C: 00           BRK  
501D: EE 00 00     INC  $0000
5020: 00           BRK  
5021: 00           BRK  
5022: 66 66        ROR  $66
5024: 18           CLC  
5025: 62           ???  
5026: 3C           ???  
5027: 06 0C        ASL  $0C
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
503F: 3C           ???  
5040: 00           BRK  
5041: 00           BRK  
5042: 00           BRK  
5043: 00           BRK  
5044: 3C           ???  
5045: 00           BRK  
5046: 00           BRK  
5047: 00           BRK  
5048: 3F           ???  
5049: 3C           ???  
504A: FC           ???  
504B: 00           BRK  
504C: 08           PHP  
504D: C0 02        CPY  #$02
504F: 80           ???  
5050: FF           ???  
5051: C0 C0        CPY  #$C0
5053: 03           ???  
5054: 00           BRK  
5055: 00           BRK  
5056: 03           ???  
5057: 00           BRK  
5058: 0C           ???  
5059: 00           BRK  
505A: 38           SEC  
505B: 00           BRK  
505C: 03           ???  
505D: 00           BRK  
505E: C0 FF        CPY  #$FF
5060: FF           ???  
5061: F0 00        BEQ  $5063
5063: FF           ???  
5064: AA           TAX  
5065: EA           NOP  
5066: CC 03 00     CPY  $0003
5069: FF           ???  
506A: 07           ???  
506B: FF           ???  
506C: FD 7F FF     SBC  $FF7F,X
506F: FF           ???  
5070: 41 40        EOR  ($40,X)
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
509B: 3C           ???  
509C: 00           BRK  
509D: 00           BRK  
509E: 00           BRK  
509F: 81 AA        STA  ($AA,X)
50A1: AA           TAX  
50A2: 99 99 E7     STA  $E799,Y
50A5: 9D C3 F9     STA  $F9C3,X
50A8: F3           ???  
50A9: CF           ???  
50AA: AA           TAX  
50AB: FF           ???  
50AC: AA           TAX  
50AD: AA           TAX  
50AE: FF           ???  
50AF: FF           ???  
50B0: AA           TAX  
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
50BB: FF           ???  
50BC: EA           NOP  
50BD: FF           ???  
50BE: AA           TAX  
50BF: C3           ???  
50C0: 00           BRK  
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
50D0: 72           ???  
50D1: 3C           ???  
50D2: 4E 3C 9F     LSR  $9F3C
50D5: FF           ???  
50D6: 3C           ???  
50D7: FF           ???  
50D8: E7           ???  
50D9: F9 F7 E7     SBC  $E7F7,Y
50DC: 3F           ???  
50DD: E7           ???  
50DE: FF           ???  
50DF: 00           BRK  
50E0: FF           ???  
50E1: 0F           ???  
50E2: FF           ???  
50E3: 00           BRK  
50E4: FF           ???  
50E5: 3F           ???  
50E6: 33           ???  
50E7: FC           ???  
50E8: FF           ???  
50E9: 00           BRK  
50EA: FC           ???  
50EB: E7           ???  
50EC: FF           ???  
50ED: E7           ???  
50EE: FF           ???  
50EF: FF           ???  
50F0: FF           ???  
50F1: E7           ???  
50F2: FF           ???  
50F3: E7           ???  
50F4: 3F           ???  
50F5: 1F           ???  
50F6: F8           SED  
50F7: 00           BRK  
50F8: 00           BRK  
50F9: FF           ???  
50FA: FC           ???  
50FB: FF           ???  
50FC: F0 E7        BEQ  $50E5
50FE: 0F           ???  
50FF: 0F           ???  
5100: 00           BRK  
5101: 3F           ???  
5102: 3C           ???  
5103: 3F           ???  
5104: 3C           ???  
5105: 3F           ???  
5106: 3F           ???  
5107: 3F           ???  
5108: 33           ???  
5109: 3F           ???  
510A: 03           ???  
510B: 33           ???  
510C: 30 33        BMI  $5141
510E: 3C           ???  
510F: 3F           ???  
5110: 3F           ???  
5111: 0C           ???  
5112: 3F           ???  
5113: 3F           ???  
5114: 3F           ???  
5115: 33           ???  
5116: 33           ???  
5117: 33           ???  
5118: 33           ???  
5119: 33           ???  
511A: 3F           ???  
511B: 30 00        BMI  $511D
511D: FE 18 10     INC  $1018,X
5120: 00           BRK  
5121: 0C           ???  
5122: 66 66        ROR  $66
5124: 3E 66 66     ROL  $6666,X
5127: 0C           ???  
5128: 18           CLC  
5129: 18           CLC  
512A: 66 18        ROR  $18
512C: 00           BRK  
512D: 00           BRK  
512E: 00           BRK  
512F: 03           ???  
5130: 3F           ???  
5131: 0C           ???  
5132: 3F           ???  
5133: 3F           ???  
5134: 33           ???  
5135: 3F           ???  
5136: 3F           ???  
5137: 3F           ???  
5138: 3F           ???  
5139: 3F           ???  
513A: 00           BRK  
513B: 00           BRK  
513C: 18           CLC  
513D: 00           BRK  
513E: 00           BRK  
513F: 66 00        ROR  $00
5141: 00           BRK  
5142: 00           BRK  
5143: 00           BRK  
5144: 3C           ???  
5145: 02           ???  
5146: 00           BRK  
5147: 00           BRK  
5148: C0 F0        CPY  #$F0
514A: 30 00        BMI  $514C
514C: 08           PHP  
514D: E0 02        CPX  #$02
514F: 80           ???  
5150: 00           BRK  
5151: 30 C0        BMI  $5113
5153: 0C           ???  
5154: 00           BRK  
5155: 00           BRK  
5156: 03           ???  
5157: 00           BRK  
5158: 3B           ???  
5159: 3C           ???  
515A: BE 00 03     LDX  $0300,Y
515D: 00           BRK  
515E: C0 7F        CPY  #$7F
5160: FF           ???  
5161: F0 00        BEQ  $5163
5163: 00           BRK  
5164: FF           ???  
5165: FF           ???  
5166: CC 03 00     CPY  $0003
5169: FE 1F FF     INC  $FF1F,X
516C: F4           ???  
516D: 1F           ???  
516E: FF           ???  
516F: FF           ???  
5170: D7           ???  
5171: D0 40        BNE  $51B3
5173: 17           ???  
5174: 00           BRK  
5175: 00           BRK  
5176: 01 00        ORA  ($00,X)
5178: 14           ???  
5179: 1F           ???  
517A: 7F           ???  
517B: F4           ???  
517C: FF           ???  
517D: FF           ???  
517E: FD FF 55     SBC  $55FF,X
5181: FE FA FE     INC  $FEFA,X
5184: FA           ???  
5185: FE FE FE     INC  $FEFE,X
5188: EE FE AE     INC  $AEFE
518B: EE EA EE     INC  $EEEA
518E: FA           ???  
518F: FE FE BA     INC  $BAFE,X
5192: FE FE FE     INC  $FEFE,X
5195: EE EE EE     INC  $EEEE
5198: EE EE FE     INC  $FEEE
519B: 7E 00 00     ROR  $0000,X
519E: 42           ???  
519F: 42           ???  
51A0: AA           TAX  
51A1: BA           TSX  
51A2: 99 99 C1     STA  $C199,Y
51A5: 99 99 F3     STA  $F399,Y
51A8: E7           ???  
51A9: E7           ???  
51AA: EE E7 AA     INC  $AAE7
51AD: AA           TAX  
51AE: FF           ???  
51AF: FC           ???  
51B0: FE BA FE     INC  $FEBA,X
51B3: FE EE FE     INC  $FEEE,X
51B6: FE FE BA     INC  $BAFE,X
51B9: FE AA FF     INC  $FFAA,X
51BC: EA           NOP  
51BD: FF           ???  
51BE: AA           TAX  
51BF: 99 00 00     STA  $0000,Y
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
51D0: 74           ???  
51D1: 42           ???  
51D2: 2E 7E 9F     ROL  $9F7E
51D5: FF           ???  
51D6: 18           CLC  
51D7: C3           ???  
51D8: E7           ???  
51D9: F9 E3 E7     SBC  $E7E3,Y
51DC: 3F           ???  
51DD: E7           ???  
51DE: FF           ???  
51DF: 80           ???  
51E0: FF           ???  
51E1: 0F           ???  
51E2: FF           ???  
51E3: FF           ???  
51E4: FF           ???  
51E5: 3F           ???  
51E6: 33           ???  
51E7: FC           ???  
51E8: FF           ???  
51E9: 01 FC        ORA  ($FC,X)
51EB: E7           ???  
51EC: FF           ???  
51ED: E7           ???  
51EE: FF           ???  
51EF: FF           ???  
51F0: FF           ???  
51F1: E7           ???  
51F2: FF           ???  
51F3: E7           ???  
51F4: 3F           ???  
51F5: 1F           ???  
51F6: F8           SED  
51F7: 00           BRK  
51F8: 00           BRK  
51F9: FF           ???  
51FA: FC           ???  
51FB: FF           ???  
51FC: F0 E7        BEQ  $51E5
51FE: 0F           ???  
51FF: 0F           ???  
5200: 00           BRK  
5201: 33           ???  
5202: 33           ???  
5203: 33           ???  
5204: 33           ???  
5205: 30 30        BMI  $5237
5207: 33           ???  
5208: 33           ???  
5209: 0C           ???  
520A: 03           ???  
520B: 33           ???  
520C: 30 3F        BMI  $524D
520E: 33           ???  
520F: 33           ???  
5210: 33           ???  
5211: 33           ???  
5212: 33           ???  
5213: 33           ???  
5214: 0C           ???  
5215: 33           ???  
5216: 33           ???  
5217: 33           ???  
5218: 33           ???  
5219: 33           ???  
521A: 03           ???  
521B: 30 00        BMI  $521D
521D: FE 3C 30     INC  $303C,X
5220: 00           BRK  
5221: 0C           ???  
5222: 66 FF        ROR  $FF
5224: 60           RTS  
5225: 0C           ???  
5226: 3C           ???  
5227: 18           CLC  
5228: 30 0C        BMI  $5236
522A: 3C           ???  
522B: 18           CLC  
522C: 00           BRK  
522D: 00           BRK  
522E: 00           BRK  
522F: 06 33        ASL  $33
5231: 3C           ???  
5232: 33           ???  
5233: 33           ???  
5234: 33           ???  
5235: 30 33        BMI  $526A
5237: 33           ???  
5238: 33           ???  
5239: 33           ???  
523A: 0C           ???  
523B: 18           CLC  
523C: 30 7E        BMI  $52BC
523E: C0 06        CPY  #$06
5240: 00           BRK  
5241: 00           BRK  
5242: 00           BRK  
5243: 00           BRK  
5244: 3C           ???  
5245: 0A           ASL  
5246: 30 03        BMI  $524B
5248: 03           ???  
5249: C0 00        CPY  #$00
524B: 00           BRK  
524C: 08           PHP  
524D: 70 08        BVS  $5257
524F: 20 00 0C     JSR  $0C00
5252: 30 30        BMI  $5284
5254: 00           BRK  
5255: 00           BRK  
5256: 0C           ???  
5257: 00           BRK  
5258: FF           ???  
5259: EF           ???  
525A: EF           ???  
525B: 00           BRK  
525C: 03           ???  
525D: 00           BRK  
525E: C0 3F        CPY  #$3F
5260: FF           ???  
5261: F0 00        BEQ  $5263
5263: 00           BRK  
5264: FF           ???  
5265: FF           ???  
5266: 33           ???  
5267: 03           ???  
5268: 00           BRK  
5269: FC           ???  
526A: 1D FF F4     ORA  $F4FF,X
526D: 07           ???  
526E: FF           ???  
526F: FF           ???  
5270: FF           ???  
5271: F4           ???  
5272: D0 1F        BNE  $5293
5274: 00           BRK  
5275: 00           BRK  
5276: 01 00        ORA  ($00,X)
5278: 00           BRK  
5279: 07           ???  
527A: 1F           ???  
527B: D0 FF        BNE  $527C
527D: FF           ???  
527E: F4           ???  
527F: FF           ???  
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
52A5: F3           ???  
52A6: C3           ???  
52A7: E7           ???  
52A8: CF           ???  
52A9: F3           ???  
52AA: EE E7 AA     INC  $AAE7
52AD: AA           TAX  
52AE: FF           ???  
52AF: F9 EE FA     SBC  $FAEE,Y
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
52CE: 0C           ???  
52CF: 24 3C        BIT  $3C
52D1: 81 3C        STA  ($3C,X)
52D3: FF           ???  
52D4: 9F           ???  
52D5: FF           ???  
52D6: 81 81        STA  ($81,X)
52D8: 99 F9 C1     STA  $C1F9,Y
52DB: E7           ???  
52DC: CF           ???  
52DD: E7           ???  
52DE: FC           ???  
52DF: C0 FF        CPY  #$FF
52E1: 0F           ???  
52E2: FF           ???  
52E3: FF           ???  
52E4: FF           ???  
52E5: 3F           ???  
52E6: CC FC FF     CPY  $FFFC
52E9: 03           ???  
52EA: FC           ???  
52EB: E7           ???  
52EC: FF           ???  
52ED: E7           ???  
52EE: FF           ???  
52EF: FF           ???  
52F0: FF           ???  
52F1: E7           ???  
52F2: FF           ???  
52F3: E7           ???  
52F4: 3F           ???  
52F5: 1F           ???  
52F6: F8           SED  
52F7: FF           ???  
52F8: 00           BRK  
52F9: FF           ???  
52FA: FC           ???  
52FB: FF           ???  
52FC: F0 E7        BEQ  $52E5
52FE: 0F           ???  
52FF: 0F           ???  
5300: 00           BRK  
5301: 33           ???  
5302: 33           ???  
5303: 30 33        BMI  $5338
5305: 30 30        BMI  $5337
5307: 30 33        BMI  $533C
5309: 0C           ???  
530A: 03           ???  
530B: 33           ???  
530C: 30 3F        BMI  $534D
530E: 33           ???  
530F: 33           ???  
5310: 33           ???  
5311: 33           ???  
5312: 33           ???  
5313: 30 0C        BMI  $5321
5315: 33           ???  
5316: 33           ???  
5317: 33           ???  
5318: 33           ???  
5319: 33           ???  
531A: 03           ???  
531B: 30 00        BMI  $531D
531D: EE 7E 7F     INC  $7F7E
5320: 00           BRK  
5321: 0C           ???  
5322: 00           BRK  
5323: 66 3C        ROR  $3C
5325: 18           CLC  
5326: 38           SEC  
5327: 00           BRK  
5328: 30 0C        BMI  $5336
532A: FF           ???  
532B: 7E 00 00     ROR  $0000,X
532E: 00           BRK  
532F: 0C           ???  
5330: 33           ???  
5331: 0C           ???  
5332: 03           ???  
5333: 03           ???  
5334: 33           ???  
5335: 30 30        BMI  $5367
5337: 33           ???  
5338: 33           ???  
5339: 33           ???  
533A: 00           BRK  
533B: 00           BRK  
533C: 60           RTS  
533D: 00           BRK  
533E: 30 0C        BMI  $534C
5340: FF           ???  
5341: FF           ???  
5342: FF           ???  
5343: FF           ???  
5344: 3C           ???  
5345: 0F           ???  
5346: 70 0C        BVS  $5354
5348: 0F           ???  
5349: 00           BRK  
534A: 00           BRK  
534B: 00           BRK  
534C: 08           PHP  
534D: 38           SEC  
534E: 2A           ROL  
534F: A8           TAY  
5350: 00           BRK  
5351: 03           ???  
5352: 30 C0        BMI  $5314
5354: FF           ???  
5355: 00           BRK  
5356: 0C           ???  
5357: 00           BRK  
5358: EE FB BB     INC  $BBFB
535B: 00           BRK  
535C: 03           ???  
535D: 00           BRK  
535E: C0 1F        CPY  #$1F
5360: FF           ???  
5361: F0 00        BEQ  $5363
5363: 00           BRK  
5364: FF           ???  
5365: FF           ???  
5366: 33           ???  
5367: 03           ???  
5368: 00           BRK  
5369: F8           SED  
536A: 7D FF F4     ADC  $F4FF,X
536D: 1F           ???  
536E: FF           ???  
536F: FF           ???  
5370: FF           ???  
5371: F4           ???  
5372: D0 7F        BNE  $53F3
5374: 10 00        BPL  $5376
5376: 07           ???  
5377: 01 00        ORA  ($00,X)
5379: 07           ???  
537A: 1F           ???  
537B: 40           RTI  
537C: D7           ???  
537D: FF           ???  
537E: F4           ???  
537F: FD 5D EE     SBC  $EE5D,X
5382: EE EA EE     INC  $EEEA
5385: EA           NOP  
5386: EA           NOP  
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
53A2: FF           ???  
53A3: 99 C3 E7     STA  $E7C3,Y
53A6: C7           ???  
53A7: FF           ???  
53A8: CF           ???  
53A9: F3           ???  
53AA: BA           TSX  
53AB: 81 AA        STA  ($AA,X)
53AD: AA           TAX  
53AE: FF           ???  
53AF: F3           ???  
53B0: EE BA AE     INC  $AEBA
53B3: AE EE EA     LDX  $EAEE
53B6: EA           NOP  
53B7: EE EE EE     INC  $EEEE
53BA: EA           NOP  
53BB: AA           TAX  
53BC: EA           NOP  
53BD: FF           ???  
53BE: FA           ???  
53BF: F3           ???  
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
53CC: 0C           ???  
53CD: 24 33        BIT  $33
53CF: 81 3F        STA  ($3F,X)
53D1: 66 FC        ROR  $FC
53D3: 7E 9F F8     ROR  $F89F,X
53D6: C3           ???  
53D7: 99 99 F9     STA  $F999,Y
53DA: 80           ???  
53DB: 00           BRK  
53DC: CF           ???  
53DD: E7           ???  
53DE: C1 E0        CMP  ($E0,X)
53E0: FF           ???  
53E1: 0F           ???  
53E2: FF           ???  
53E3: FF           ???  
53E4: FF           ???  
53E5: 3F           ???  
53E6: CC FC FF     CPY  $FFFC
53E9: 07           ???  
53EA: FC           ???  
53EB: E0 FF        CPX  #$FF
53ED: E0 07        CPX  #$07
53EF: FF           ???  
53F0: E0 00        CPX  #$00
53F2: 00           BRK  
53F3: 07           ???  
53F4: 3F           ???  
53F5: 1F           ???  
53F6: F8           SED  
53F7: FF           ???  
53F8: FF           ???  
53F9: FF           ???  
53FA: FC           ???  
53FB: FF           ???  
53FC: F0 07        BEQ  $5405
53FE: 0F           ???  
53FF: 0F           ???  
5400: 0C           ???  
5401: 3F           ???  
5402: 3C           ???  
5403: 30 33        BMI  $5438
5405: 3C           ???  
5406: 3C           ???  
5407: 3F           ???  
5408: 3F           ???  
5409: 0C           ???  
540A: 03           ???  
540B: 3C           ???  
540C: 30 33        BMI  $5441
540E: 33           ???  
540F: 33           ???  
5410: 3F           ???  
5411: 33           ???  
5412: 3F           ???  
5413: 3F           ???  
5414: 0C           ???  
5415: 33           ???  
5416: 33           ???  
5417: 33           ???  
5418: 0C           ???  
5419: 0C           ???  
541A: 0C           ???  
541B: 30 00        BMI  $541D
541D: EE 18 7F     INC  $7F18
5420: 00           BRK  
5421: 0C           ???  
5422: 00           BRK  
5423: FF           ???  
5424: 06 30        ASL  $30
5426: 67           ???  
5427: 00           BRK  
5428: 30 0C        BMI  $5436
542A: 3C           ???  
542B: 18           CLC  
542C: 00           BRK  
542D: 0F           ???  
542E: 00           BRK  
542F: 18           CLC  
5430: 33           ???  
5431: 0C           ???  
5432: 0C           ???  
5433: 0F           ???  
5434: 3F           ???  
5435: 3F           ???  
5436: 3F           ???  
5437: 03           ???  
5438: 0C           ???  
5439: 3F           ???  
543A: 00           BRK  
543B: 00           BRK  
543C: 30 7E        BMI  $54BC
543E: FC           ???  
543F: 18           CLC  
5440: FF           ???  
5441: FF           ???  
5442: FF           ???  
5443: FF           ???  
5444: 3C           ???  
5445: 3F           ???  
5446: CC 30 3C     CPY  $3C30
5449: 00           BRK  
544A: 00           BRK  
544B: 00           BRK  
544C: 08           PHP  
544D: 1C           ???  
544E: 20 08 00     JSR  $0008
5451: 00           BRK  
5452: 0C           ???  
5453: 00           BRK  
5454: 00           BRK  
5455: C0 30        CPY  #$30
5457: 03           ???  
5458: FF           ???  
5459: FF           ???  
545A: FF           ???  
545B: C0 03        CPY  #$03
545D: 03           ???  
545E: C0 0F        CPY  #$0F
5460: FF           ???  
5461: F0 FF        BEQ  $5462
5463: 00           BRK  
5464: FF           ???  
5465: FF           ???  
5466: CC 03 CC     CPY  $CC03
5469: F0 74        BEQ  $54DF
546B: FB           ???  
546C: FD 07 F7     SBC  $F707,X
546F: FF           ???  
5470: FF           ???  
5471: FD F4 FF     SBC  $FFF4,X
5474: 5D 40 1F     EOR  $1F40,X
5477: 07           ???  
5478: 00           BRK  
5479: 01 07        ORA  ($07,X)
547B: 00           BRK  
547C: 41 7F        EOR  ($7F,X)
547E: D0 F4        BNE  $5474
5480: 57           ???  
5481: FE FA EA     INC  $EAFA,X
5484: EE FA FA     INC  $FAFA
5487: FE FE BA     INC  $BAFE,X
548A: AE FA EA     LDX  $EAFA
548D: EE EE EE     INC  $EEEE
5490: FE EE FE     INC  $FEEE,X
5493: FE BA EE     INC  $EEBA,X
5496: EE FE BA     INC  $BAFE
5499: BA           TSX  
549A: BA           TSX  
549B: 3C           ???  
549C: 00           BRK  
549D: 24 24        BIT  $24
549F: 00           BRK  
54A0: AA           TAX  
54A1: BA           TSX  
54A2: FF           ???  
54A3: 00           BRK  
54A4: F9 CF 98     SBC  $98CF,Y
54A7: FF           ???  
54A8: CF           ???  
54A9: F3           ???  
54AA: FE E7 AA     INC  $AAE7,X
54AD: BE FF E7     LDX  $E7FF,Y
54B0: EE BA BA     INC  $BABA
54B3: BE FE FE     LDX  $FEFE,Y
54B6: FE AE BA     INC  $BAAE,X
54B9: FE AA AA     INC  $AAAA,X
54BC: EA           NOP  
54BD: 81 EA        STA  ($EA,X)
54BF: E7           ???  
54C0: 00           BRK  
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
54CC: 0C           ???  
54CD: 24 33        BIT  $33
54CF: 00           BRK  
54D0: 3F           ???  
54D1: 3C           ???  
54D2: FC           ???  
54D3: 3C           ???  
54D4: 9F           ???  
54D5: F0 C3        BEQ  $549A
54D7: 99 E7 F9     STA  $F9E7,Y
54DA: C1 00        CMP  ($00,X)
54DC: 3F           ???  
54DD: E7           ???  
54DE: 89           ???  
54DF: F0 FF        BEQ  $54E0
54E1: 0F           ???  
54E2: 00           BRK  
54E3: FF           ???  
54E4: FF           ???  
54E5: 3F           ???  
54E6: 33           ???  
54E7: FC           ???  
54E8: 33           ???  
54E9: 0F           ???  
54EA: FC           ???  
54EB: E0 F0        CPX  #$F0
54ED: E0 07        CPX  #$07
54EF: FF           ???  
54F0: E0 00        CPX  #$00
54F2: 00           BRK  
54F3: 07           ???  
54F4: 3F           ???  
54F5: 1F           ???  
54F6: F8           SED  
54F7: FF           ???  
54F8: FF           ???  
54F9: FF           ???  
54FA: FC           ???  
54FB: 0F           ???  
54FC: FF           ???  
54FD: 07           ???  
54FE: FF           ???  
54FF: F0 00        BEQ  $5501
5501: 33           ???  
5502: 33           ???  
5503: 30 33        BMI  $5538
5505: 30 30        BMI  $5537
5507: 33           ???  
5508: 33           ???  
5509: 0C           ???  
550A: 33           ???  
550B: 33           ???  
550C: 30 33        BMI  $5541
550E: 33           ???  
550F: 33           ???  
5510: 30 33        BMI  $5545
5512: 3C           ???  
5513: 03           ???  
5514: 0C           ???  
5515: 33           ???  
5516: 33           ???  
5517: 3F           ???  
5518: 33           ???  
5519: 0C           ???  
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
5531: 0C           ???  
5532: 30 03        BMI  $5537
5534: 03           ???  
5535: 03           ???  
5536: 33           ???  
5537: 0C           ???  
5538: 33           ???  
5539: 03           ???  
553A: 0C           ???  
553B: 18           CLC  
553C: 18           CLC  
553D: 00           BRK  
553E: 30 00        BMI  $5540
5540: 00           BRK  
5541: F0 00        BEQ  $5543
5543: 3C           ???  
5544: 3C           ???  
5545: 3F           ???  
5546: CC 30 F0     CPY  $F030
5549: 00           BRK  
554A: 00           BRK  
554B: 00           BRK  
554C: 08           PHP  
554D: 0E 2A A8     ASL  $A82A
5550: 00           BRK  
5551: 00           BRK  
5552: 0C           ???  
5553: 00           BRK  
5554: 00           BRK  
5555: 30 30        BMI  $5587
5557: 0C           ???  
5558: DB           ???  
5559: 2C FA 30     BIT  $30FA
555C: 03           ???  
555D: 0C           ???  
555E: C0 07        CPY  #$07
5560: FF           ???  
5561: F0 FF        BEQ  $5562
5563: 00           BRK  
5564: FF           ???  
5565: FF           ???  
5566: CC 03 CC     CPY  $CC03
5569: E0 74        CPX  #$74
556B: FF           ???  
556C: F4           ???  
556D: 07           ???  
556E: FF           ???  
556F: FF           ???  
5570: FF           ???  
5571: FF           ???  
5572: F4           ???  
5573: FF           ???  
5574: FF           ???  
5575: D0 1F        BNE  $5596
5577: 07           ???  
5578: 00           BRK  
5579: 00           BRK  
557A: 07           ???  
557B: 00           BRK  
557C: 00           BRK  
557D: 1F           ???  
557E: 40           RTI  
557F: F4           ???  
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
559E: 42           ???  
559F: 42           ???  
55A0: AA           TAX  
55A1: AA           TAX  
55A2: FF           ???  
55A3: 99 83 99     STA  $9983,Y
55A6: 99 FF E7     STA  $E7FF,Y
55A9: E7           ???  
55AA: BA           TSX  
55AB: E7           ???  
55AC: BA           TSX  
55AD: AA           TAX  
55AE: E7           ???  
55AF: CF           ???  
55B0: EE BA EA     INC  $EABA
55B3: AE AE AE     LDX  $AEAE
55B6: EE BA EE     INC  $EEBA
55B9: AE AA AA     LDX  $AAAA
55BC: EA           NOP  
55BD: FF           ???  
55BE: AA           TAX  
55BF: FF           ???  
55C0: 0C           ???  
55C1: C0 00        CPY  #$00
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
55CE: 0C           ???  
55CF: 81 18        STA  ($18,X)
55D1: 18           CLC  
55D2: 18           CLC  
55D3: 18           CLC  
55D4: 9F           ???  
55D5: E3           ???  
55D6: 81 81        STA  ($81,X)
55D8: E7           ???  
55D9: F9 E3 E7     SBC  $E7E3,Y
55DC: 3F           ???  
55DD: E7           ???  
55DE: C9 F8        CMP  #$F8
55E0: FF           ???  
55E1: 0F           ???  
55E2: 00           BRK  
55E3: FF           ???  
55E4: FF           ???  
55E5: 3F           ???  
55E6: 33           ???  
55E7: FC           ???  
55E8: 33           ???  
55E9: 1F           ???  
55EA: FC           ???  
55EB: E7           ???  
55EC: F0 FF        BEQ  $55ED
55EE: E7           ???  
55EF: FF           ???  
55F0: E7           ???  
55F1: FF           ???  
55F2: E7           ???  
55F3: E7           ???  
55F4: 3F           ???  
55F5: 1F           ???  
55F6: F8           SED  
55F7: FF           ???  
55F8: FF           ???  
55F9: 00           BRK  
55FA: FC           ???  
55FB: 0F           ???  
55FC: FF           ???  
55FD: FF           ???  
55FE: FF           ???  
55FF: F0 00        BEQ  $5601
5601: 33           ???  
5602: 33           ???  
5603: 33           ???  
5604: 33           ???  
5605: 30 30        BMI  $5637
5607: 33           ???  
5608: 33           ???  
5609: 0C           ???  
560A: 33           ???  
560B: 33           ???  
560C: 30 33        BMI  $5641
560E: 33           ???  
560F: 33           ???  
5610: 30 3C        BMI  $564E
5612: 33           ???  
5613: 33           ???  
5614: 0C           ???  
5615: 33           ???  
5616: 0C           ???  
5617: 3F           ???  
5618: 33           ???  
5619: 0C           ???  
561A: 30 3C        BMI  $5658
561C: 00           BRK  
561D: EE 18 10     INC  $1018
5620: 00           BRK  
5621: 00           BRK  
5622: 00           BRK  
5623: 66 18        ROR  $18
5625: 46 3F        LSR  $3F
5627: 00           BRK  
5628: 0C           ???  
5629: 30 00        BMI  $562B
562B: 00           BRK  
562C: 0C           ???  
562D: 00           BRK  
562E: 0C           ???  
562F: 60           RTS  
5630: 33           ???  
5631: 0C           ???  
5632: 30 33        BMI  $5667
5634: 03           ???  
5635: 33           ???  
5636: 33           ???  
5637: 0C           ???  
5638: 33           ???  
5639: 0C           ???  
563A: 00           BRK  
563B: 18           CLC  
563C: 0E 00 C0     ASL  $C000
563F: 18           CLC  
5640: 00           BRK  
5641: 3F           ???  
5642: FF           ???  
5643: F0 3C        BEQ  $5681
5645: FF           ???  
5646: F3           ???  
5647: 33           ???  
5648: C0 00        CPY  #$00
564A: 00           BRK  
564B: 03           ???  
564C: 2A           ROL  
564D: 07           ???  
564E: AA           TAX  
564F: AA           TAX  
5650: 00           BRK  
5651: 00           BRK  
5652: 03           ???  
5653: 00           BRK  
5654: 00           BRK  
5655: 0C           ???  
5656: C0 30        CPY  #$30
5658: EF           ???  
5659: 00           BRK  
565A: BF           ???  
565B: 0C           ???  
565C: 03           ???  
565D: 30 C0        BMI  $561F
565F: 03           ???  
5660: FF           ???  
5661: F0 FF        BEQ  $5662
5663: 00           BRK  
5664: FF           ???  
5665: FF           ???  
5666: 33           ???  
5667: 03           ???  
5668: 33           ???  
5669: C0 D0        CPY  #$D0
566B: FF           ???  
566C: F4           ???  
566D: 17           ???  
566E: FF           ???  
566F: FF           ???  
5670: FF           ???  
5671: FF           ???  
5672: FD FF FF     SBC  $FFFF,X
5675: D4           ???  
5676: 7F           ???  
5677: 1F           ???  
5678: 00           BRK  
5679: 00           BRK  
567A: 01 00        ORA  ($00,X)
567C: 00           BRK  
567D: 17           ???  
567E: 40           RTI  
567F: D0 75        BNE  $56F6
5681: EE EE EE     INC  $EEEE
5684: EE EA EA     INC  $EAEA
5687: EE EE BA     INC  $BAEE
568A: EE EE EA     INC  $EAEE
568D: EE EE EE     INC  $EEEE
5690: EA           NOP  
5691: FA           ???  
5692: EE EE BA     INC  $BAEE
5695: EE BA FE     INC  $FEBA
5698: EE BA EA     INC  $EABA
569B: 3C           ???  
569C: 18           CLC  
569D: 18           CLC  
569E: 18           CLC  
569F: 99 AA BA     STA  $BAAA,Y
56A2: FF           ???  
56A3: 99 E7 B9     STA  $B9E7,Y
56A6: C0 FF        CPY  #$FF
56A8: F3           ???  
56A9: CF           ???  
56AA: EE FF BA     INC  $BAFF
56AD: AA           TAX  
56AE: E7           ???  
56AF: 9F           ???  
56B0: EE BA EA     INC  $EABA
56B3: EE AE EE     INC  $EEAE
56B6: EE BA EE     INC  $EEBA
56B9: BA           TSX  
56BA: EA           NOP  
56BB: AA           TAX  
56BC: EA           NOP  
56BD: FF           ???  
56BE: AA           TAX  
56BF: E7           ???  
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
56CC: 0C           ???  
56CD: 00           BRK  
56CE: 00           BRK  
56CF: 24 3C        BIT  $3C
56D1: 3C           ???  
56D2: 3C           ???  
56D3: 3C           ???  
56D4: 9F           ???  
56D5: E7           ???  
56D6: 18           CLC  
56D7: C3           ???  
56D8: C3           ???  
56D9: F9 F7 E7     SBC  $E7F7,Y
56DC: CF           ???  
56DD: E7           ???  
56DE: C9 FC        CMP  #$FC
56E0: FF           ???  
56E1: 0F           ???  
56E2: 00           BRK  
56E3: FF           ???  
56E4: FF           ???  
56E5: 3F           ???  
56E6: CC FC CC     CPY  $CCFC
56E9: 3F           ???  
56EA: FC           ???  
56EB: E7           ???  
56EC: F0 FF        BEQ  $56ED
56EE: E7           ???  
56EF: 00           BRK  
56F0: E7           ???  
56F1: FF           ???  
56F2: E7           ???  
56F3: E7           ???  
56F4: 3F           ???  
56F5: 1F           ???  
56F6: F8           SED  
56F7: FF           ???  
56F8: FF           ???  
56F9: 00           BRK  
56FA: 00           BRK  
56FB: 0F           ???  
56FC: FF           ???  
56FD: FF           ???  
56FE: FF           ???  
56FF: F0 00        BEQ  $5701
5701: 33           ???  
5702: 3C           ???  
5703: 3F           ???  
5704: 3C           ???  
5705: 3F           ???  
5706: 30 3F        BMI  $5747
5708: 33           ???  
5709: 3F           ???  
570A: 3F           ???  
570B: 33           ???  
570C: 3F           ???  
570D: 33           ???  
570E: 33           ???  
570F: 3F           ???  
5710: 30 0F        BMI  $5721
5712: 33           ???  
5713: 3F           ???  
5714: 0C           ???  
5715: 3F           ???  
5716: 0C           ???  
5717: 33           ???  
5718: 33           ???  
5719: 0C           ???  
571A: 3F           ???  
571B: 00           BRK  
571C: 00           BRK  
571D: AA           TAX  
571E: 18           CLC  
571F: 00           BRK  
5720: 00           BRK  
5721: 0C           ???  
5722: 00           BRK  
5723: 00           BRK  
5724: 00           BRK  
5725: 00           BRK  
5726: 00           BRK  
5727: 00           BRK  
5728: 00           BRK  
5729: 00           BRK  
572A: 00           BRK  
572B: 00           BRK  
572C: 30 00        BMI  $572E
572E: 0C           ???  
572F: 00           BRK  
5730: 3F           ???  
5731: 3F           ???  
5732: 3F           ???  
5733: 3F           ???  
5734: 03           ???  
5735: 3F           ???  
5736: 3F           ???  
5737: 0C           ???  
5738: 3F           ???  
5739: 0C           ???  
573A: 00           BRK  
573B: 30 00        BMI  $573D
573D: 00           BRK  
573E: 00           BRK  
573F: 00           BRK  
5740: 00           BRK  
5741: 00           BRK  
5742: 00           BRK  
5743: 00           BRK  
5744: 3C           ???  
5745: FF           ???  
5746: F3           ???  
5747: 3F           ???  
5748: 00           BRK  
5749: 00           BRK  
574A: 00           BRK  
574B: 0F           ???  
574C: 2A           ROL  
574D: 03           ???  
574E: AA           TAX  
574F: AA           TAX  
5750: 00           BRK  
5751: 00           BRK  
5752: 03           ???  
5753: 00           BRK  
5754: 00           BRK  
5755: 03           ???  
5756: C0 C0        CPY  #$C0
5758: 3E 00 EC     ROL  $EC00,X
575B: 03           ???  
575C: 03           ???  
575D: C0 C0        CPY  #$C0
575F: 01 FF        ORA  ($FF,X)
5761: F0 FF        BEQ  $5762
5763: 00           BRK  
5764: FF           ???  
5765: FF           ???  
5766: 33           ???  
5767: 03           ???  
5768: 33           ???  
5769: 80           ???  
576A: D0 FF        BNE  $576B
576C: FD 7F FF     SBC  $FF7F,X
576F: FF           ???  
5770: FF           ???  
5771: FF           ???  
5772: FD FF FF     SBC  $FFFF,X
5775: FD 7F 7F     SBC  $7F7F,X
5778: 00           BRK  
5779: 00           BRK  
577A: 01 00        ORA  ($00,X)
577C: 00           BRK  
577D: 01 40        ORA  ($40,X)
577F: 40           RTI  
5780: 55 EE        EOR  $EE,X
5782: FA           ???  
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
57A2: FF           ???  
57A3: FF           ???  
57A4: FF           ???  
57A5: FF           ???  
57A6: FF           ???  
57A7: FF           ???  
57A8: FF           ???  
57A9: FF           ???  
57AA: EE FF EA     INC  $EAFF
57AD: AA           TAX  
57AE: FF           ???  
57AF: FF           ???  
57B0: FE FE FE     INC  $FEFE,X
57B3: FE AE FE     INC  $FEAE,X
57B6: FE BA FE     INC  $FEBA,X
57B9: BA           TSX  
57BA: AA           TAX  
57BB: AA           TAX  
57BC: EA           NOP  
57BD: FF           ???  
57BE: AA           TAX  
57BF: FF           ???  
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
57CC: 0C           ???  
57CD: 18           CLC  
57CE: 0C           ???  
57CF: 00           BRK  
57D0: 7E 7E 7E     ROR  $7E7E,X
57D3: 7E 9F E7     ROR  $E79F,X
57D6: 3C           ???  
57D7: FF           ???  
57D8: FF           ???  
57D9: F9 FF E7     SBC  $E7FF,Y
57DC: CF           ???  
57DD: E7           ???  
57DE: FF           ???  
57DF: FE FF 0F     INC  $0FFF,X
57E2: 00           BRK  
57E3: FF           ???  
57E4: 00           BRK  
57E5: 3F           ???  
57E6: CC FC CC     CPY  $CCFC
57E9: 7F           ???  
57EA: FC           ???  
57EB: E7           ???  
57EC: F0 FF        BEQ  $57ED
57EE: E7           ???  
57EF: 00           BRK  
57F0: E7           ???  
57F1: FF           ???  
57F2: E7           ???  
57F3: E7           ???  
57F4: 3F           ???  
57F5: 1F           ???  
57F6: F8           SED  
57F7: FF           ???  
57F8: FF           ???  
57F9: 00           BRK  
57FA: 00           BRK  
57FB: 0F           ???  
57FC: FF           ???  
57FD: FF           ???  
57FE: FF           ???  
57FF: F0 8E        BEQ  $578F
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
5817: 4A           LSR  
5818: 4A           LSR  
5819: 4A           LSR  
581A: 85 6D        STA  $6D
581C: 4A           LSR  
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
587A: FF           ???  
587B: FF           ???  
587C: 7F           ???  
587D: 37           ???  
587E: DF           ???  
587F: BB           ???  
5880: 02           ???  
5881: FE 00 00     INC  $0000,X
5884: 88           DEY  
5885: 08           PHP  
5886: FF           ???  
5887: A0 20        LDY  #$20
5889: BC FD FD     LDY  $FDFD,X
588C: 00           BRK  
588D: 00           BRK  
588E: FF           ???  
588F: 28           PLP  
5890: 50 FF        BVC  $5891
5892: FF           ???  
5893: 7F           ???  
5894: FF           ???  
5895: FF           ???  
5896: FF           ???  
5897: C9 01        CMP  #$01
5899: 00           BRK  
589A: 00           BRK  
589B: FF           ???  
589C: 08           PHP  
589D: 20 00 20     JSR  $2000
58A0: FE BF 00     INC  $00BF,X
58A3: 88           DEY  
58A4: 00           BRK  
58A5: FF           ???  
58A6: FF           ???  
58A7: 28           PLP  
58A8: 20 71 20     JSR  $2071
58AB: FF           ???  
58AC: 1F           ???  
58AD: BD AA 7D     LDA  $7DAA,X
58B0: FC           ???  
58B1: FF           ???  
58B2: FF           ???  
58B3: 80           ???  
58B4: FF           ???  
58B5: 00           BRK  
58B6: FF           ???  
58B7: FF           ???  
58B8: FF           ???  
58B9: 75 FF        ADC  $FF,X
58BB: 00           BRK  
58BC: 47           ???  
58BD: 40           RTI  
58BE: 10 75        BPL  $5935
58C0: 00           BRK  
58C1: 20 FF FF     JSR  $FFFF
58C4: 00           BRK  
58C5: 68           PLA  
58C6: FD 15 00     SBC  $0015,X
58C9: FC           ???  
58CA: 00           BRK  
58CB: 7C           ???  
58CC: 89           ???  
58CD: FF           ???  
58CE: DF           ???  
58CF: 00           BRK  
58D0: AF           ???  
58D1: FF           ???  
58D2: 00           BRK  
58D3: FF           ???  
58D4: 00           BRK  
58D5: 74           ???  
58D6: 00           BRK  
58D7: 00           BRK  
58D8: FF           ???  
58D9: 08           PHP  
58DA: 84 00        STY  $00
58DC: 30 40        BMI  $591E
58DE: 00           BRK  
58DF: 04           ???  
58E0: E4 FE        CPX  $FE
58E2: EE 00 FF     INC  $FF00
58E5: CC FF EF     CPY  $EFFF
58E8: FC           ???  
58E9: FF           ???  
58EA: FF           ???  
58EB: A5 FF        LDA  $FF
58ED: A7           ???  
58EE: 43           ???  
58EF: E7           ???  
58F0: FF           ???  
58F1: 21 10        AND  ($10,X)
58F3: 43           ???  
58F4: FF           ???  
58F5: FF           ???  
58F6: A8           TAY  
58F7: F5 EC        SBC  $EC,X
58F9: C0 FB        CPY  #$FB
58FB: 65 EC        ADC  $EC
58FD: F1 53        SBC  ($53),Y
58FF: F3           ???  
5900: AD 11 D0     LDA  $D011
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