6000: 00           BRK  
6001: 00           BRK  
6002: 00           BRK  
6003: 00           BRK  
6004: 00           BRK  
6005: 00           BRK  
6006: 00           BRK  
6007: 01 80        ORA  ($80,X)
6009: 00           BRK  
600A: 03 C0        SLO  ($C0,X)
600C: 02           JAM  
600D: AA           TAX  
600E: 80 03        NOP  #$03
6010: FF C0 0A     ISB  $0AC0,X
6013: AA           TAX  
6014: 80 0F        NOP  #$0F
6016: FF C0 09     ISB  $09C0,X
6019: 15 40        ORA  $40,X
601B: 0F 3F C0     SLO  $C03F
601E: 00           BRK  
601F: 01 40        ORA  ($40,X)
6021: 00           BRK  
6022: 03 C0        SLO  ($C0,X)
6024: 00           BRK  
6025: 00           BRK  
6026: 00           BRK  
6027: 00           BRK  
6028: 00           BRK  
6029: 00           BRK  
602A: 00           BRK  
602B: 16 80        ASL  $80,X
602D: 00           BRK  
602E: 3F C0 00     RLA  $00C0,X
6031: 16 80        ASL  $80,X
6033: 00           BRK  
6034: 3F C0 00     RLA  $00C0,X
6037: 1A           NOP  
6038: 54 00        NOP  $00,X
603A: 3F FC 00     RLA  $00FC,X
603D: 6A           ROR  A
603E: 50 00        BVC  $6040
6040: FF F0 00     ISB  $00F0,X
6043: A5 00        LDA  $00
6045: 00           BRK  
6046: FF 00 01     ISB  $0100,X
6049: 90 00        BCC  $604B
604B: 03 F0        SLO  ($F0,X)
604D: 00           BRK  
604E: 02           JAM  
604F: 80 00        NOP  #$00
6051: 03 C0        SLO  ($C0,X)
6053: 00           BRK  
6054: 00           BRK  
6055: 04 00        NOP  $00
6057: 00           BRK  
6058: 0C 00 06     NOP  $0600
605B: 95 A4        STA  $A4,X
605D: 0F FF FC     SLO  $FCFF
6060: 01 A6        ORA  ($A6,X)
6062: 90 03        BCC  $6067
6064: FF F0 00     ISB  $00F0,X
6067: 15 00        ORA  $00,X
6069: 00           BRK  
606A: 3F 00 00     RLA  $0000,X
606D: 15 00        ORA  $00,X
606F: 00           BRK  
6070: 3F 00 00     RLA  $0000,X
6073: 08           PHP  
6074: 00           BRK  
6075: 00           BRK  
6076: 0C 00 00     NOP  $0000
6079: 00           BRK  
607A: 00           BRK  
607B: 00           BRK  
607C: 00           BRK  
607D: 00           BRK  
607E: 02           JAM  
607F: 94 00        STY  $00,X
6081: 03 FC        SLO  ($FC,X)
6083: 00           BRK  
6084: 02           JAM  
6085: 94 00        STY  $00,X
6087: 03 FC        SLO  ($FC,X)
6089: 00           BRK  
608A: 15 A4        ORA  $A4,X
608C: 00           BRK  
608D: 3F FC 00     RLA  $00FC,X
6090: 05 A9        ORA  $A9
6092: 00           BRK  
6093: 0F FF 00     SLO  $00FF
6096: 00           BRK  
6097: 5A           NOP  
6098: 00           BRK  
6099: 00           BRK  
609A: FF 00 00     ISB  $0000,X
609D: 06 40        ASL  $40
609F: 00           BRK  
60A0: 0F C0 00     SLO  $00C0
60A3: 02           JAM  
60A4: 80 00        NOP  #$00
60A6: 03 C0        SLO  ($C0,X)
60A8: 00           BRK  
60A9: 00           BRK  
60AA: 00           BRK  
60AB: 00           BRK  
60AC: 00           BRK  
60AD: 00           BRK  
60AE: 02           JAM  
60AF: 40           RTI  
60B0: 00           BRK  
60B1: 03 C0        SLO  ($C0,X)
60B3: 00           BRK  
60B4: 02           JAM  
60B5: AA           TAX  
60B6: 80 03        NOP  #$03
60B8: FF C0 02     ISB  $02C0,X
60BB: AA           TAX  
60BC: A0 03        LDY  #$03
60BE: FF F0 01     ISB  $01F0,X
60C1: 54 60        NOP  $60,X
60C3: 03 FC        SLO  ($FC,X)
60C5: F0 01        BEQ  $60C8
60C7: 40           RTI  
60C8: 00           BRK  
60C9: 03 C0        SLO  ($C0,X)
60CB: 00           BRK  
60CC: 00           BRK  
60CD: 00           BRK  
60CE: 00           BRK  
60CF: 00           BRK  
60D0: 00           BRK  
60D1: 00           BRK  
60D2: 00           BRK  
60D3: 00           BRK  
60D4: 00           BRK  
60D5: 00           BRK  
60D6: 00           BRK  
60D7: 00           BRK  
60D8: 00           BRK  
60D9: 0A           ASL  A
60DA: 80 00        NOP  #$00
60DC: 0F C0 0A     SLO  $0AC0
60DF: 69 80        ADC  #$80
60E1: 0F FF C0     SLO  $C0FF
60E4: 0A           ASL  A
60E5: A4 00        LDY  $00
60E7: 0F FC 00     SLO  $00FC
60EA: 06 94        ASL  $94
60EC: 00           BRK  
60ED: 0F FC 00     SLO  $00FC
60F0: 02           JAM  
60F1: 50 00        BVC  $60F3
60F3: 03 F0        SLO  ($F0,X)
60F5: 00           BRK  
60F6: 00           BRK  
60F7: 50 00        BVC  $60F9
60F9: 00           BRK  
60FA: F0 00        BEQ  $60FC
60FC: 00           BRK  
60FD: 08           PHP  
60FE: 00           BRK  
60FF: 00           BRK  
6100: 0C 00 00     NOP  $0000
6103: 2A           ROL  A
6104: 00           BRK  
6105: 00           BRK  
6106: 3F 00 00     RLA  $0000,X
6109: 19 00 00     ORA  $0000,Y
610C: 3F 00 00     RLA  $0000,X
610F: 59 40 00     EOR  $0040,Y
6112: FF C0 01     ISB  $01C0,X
6115: 59 50 03     EOR  $0350,Y
6118: FF F0 05     ISB  $05F0,X
611B: 59 54 0F     EOR  $0F54,Y
611E: FF FC 00     ISB  $00FC,X
6121: 00           BRK  
6122: 00           BRK  
6123: 00           BRK  
6124: 00           BRK  
6125: 00           BRK  
6126: 00           BRK  
6127: 00           BRK  
6128: 00           BRK  
6129: 00           BRK  
612A: 00           BRK  
612B: 00           BRK  
612C: 02           JAM  
612D: A0 00        LDY  #$00
612F: 03 F0        SLO  ($F0,X)
6131: 00           BRK  
6132: 02           JAM  
6133: 69 A0        ADC  #$A0
6135: 03 FF        SLO  ($FF,X)
6137: F0 00        BEQ  $6139
6139: 1A           NOP  
613A: A0 00        LDY  #$00
613C: 3F F0 00     RLA  $00F0,X
613F: 16 90        ASL  $90,X
6141: 00           BRK  
6142: 3F F0 00     RLA  $00F0,X
6145: 05 80        ORA  $80
6147: 00           BRK  
6148: 0F C0 00     SLO  $00C0
614B: 05 00        ORA  $00
614D: 00           BRK  
614E: 0F 00 00     SLO  $0000
6151: 00           BRK  
6152: 00           BRK  
6153: 00           BRK  
6154: 00           BRK  
6155: 00           BRK  
6156: 00           BRK  
6157: 04 80        NOP  $80
6159: 00           BRK  
615A: 0C C0 02     NOP  $02C0
615D: AA           TAX  
615E: 80 03        NOP  #$03
6160: FF C0 06     ISB  $06C0,X
6163: AA           TAX  
6164: 80 0F        NOP  #$0F
6166: FF C0 00     ISB  $00C0,X
6169: 54 00        NOP  $00,X
616B: 00           BRK  
616C: FC 00 00     NOP  $0000,X
616F: 14 00        NOP  $00,X
6171: 00           BRK  
6172: 3C 00 00     NOP  $0000,X
6175: 00           BRK  
6176: 00           BRK  
6177: 00           BRK  
6178: 00           BRK  
6179: 00           BRK  
617A: 00           BRK  
617B: 0A           ASL  A
617C: 00           BRK  
617D: 00           BRK  
617E: 0F 00 02     SLO  $0200
6181: 1A           NOP  
6182: 00           BRK  
6183: 03 3F        SLO  ($3F,X)
6185: 00           BRK  
6186: 01 29        ORA  ($29,X)
6188: 40           RTI  
6189: 03 3F        SLO  ($3F,X)
618B: C0 01        CPY  #$01
618D: A8           TAY  
618E: 00           BRK  
618F: 03 FC        SLO  ($FC,X)
6191: 00           BRK  
6192: 02           JAM  
6193: 95 40        STA  $40,X
6195: 03 FF        SLO  ($FF,X)
6197: C0 0A        CPY  #$0A
6199: 55 80        EOR  $80,X
619B: 0F FF C0     SLO  $C0FF
619E: 06 00        ASL  $00
61A0: 00           BRK  
61A1: 0F 00 00     SLO  $0000
61A4: 00           BRK  
61A5: 08           PHP  
61A6: 00           BRK  
61A7: 00           BRK  
61A8: 0C 00 00     NOP  $0000
61AB: 19 00 00     ORA  $0000,Y
61AE: 3F 00 06     RLA  $0600,X
61B1: 08           PHP  
61B2: 24 0F        BIT  $0F
61B4: 0C 3C 01     NOP  $013C
61B7: AA           TAX  
61B8: 90 03        BCC  $61BD
61BA: FF F0 00     ISB  $00F0,X
61BD: 59 40 00     EOR  $0040,Y
61C0: FF C0 00     ISB  $00C0,X
61C3: 08           PHP  
61C4: 00           BRK  
61C5: 00           BRK  
61C6: 0C 00 00     NOP  $0000
61C9: 00           BRK  
61CA: 00           BRK  
61CB: 00           BRK  
61CC: 00           BRK  
61CD: 00           BRK  
61CE: 00           BRK  
61CF: A0 00        LDY  #$00
61D1: 00           BRK  
61D2: F0 00        BEQ  $61D4
61D4: 00           BRK  
61D5: A4 80        LDY  $80
61D7: 00           BRK  
61D8: FC C0 01     NOP  $01C0,X
61DB: 68           PLA  
61DC: 40           RTI  
61DD: 03 FC        SLO  ($FC,X)
61DF: C0 00        CPY  #$00
61E1: 2A           ROL  A
61E2: 40           RTI  
61E3: 00           BRK  
61E4: 3F C0 01     RLA  $01C0,X
61E7: 56 80        LSR  $80,X
61E9: 03 FF        SLO  ($FF,X)
61EB: C0 02        CPY  #$02
61ED: 55 A0        EOR  $A0,X
61EF: 03 FF        SLO  ($FF,X)
61F1: F0 00        BEQ  $61F3
61F3: 00           BRK  
61F4: 90 00        BCC  $61F6
61F6: 00           BRK  
61F7: F0 00        BEQ  $61F9
61F9: 00           BRK  
61FA: 00           BRK  
61FB: 00           BRK  
61FC: 00           BRK  
61FD: 00           BRK  
61FE: 02           JAM  
61FF: 10 00        BPL  $6201
6201: 03 30        SLO  ($30,X)
6203: 00           BRK  
6204: 02           JAM  
6205: AA           TAX  
6206: 80 03        NOP  #$03
6208: FF C0 02     ISB  $02C0,X
620B: AA           TAX  
620C: 90 03        BCC  $6211
620E: FF F0 00     ISB  $00F0,X
6211: 15 00        ORA  $00,X
6213: 00           BRK  
6214: 3F 00 00     RLA  $0000,X
6217: 14 00        NOP  $00,X
6219: 00           BRK  
621A: 3C 00 00     NOP  $0000,X
621D: 00           BRK  
621E: 00           BRK  
621F: 00           BRK  
6220: 00           BRK  
6221: 00           BRK  
6222: 00           BRK  
6223: 00           BRK  
6224: 00           BRK  
6225: 00           BRK  
6226: 00           BRK  
6227: 00           BRK  
6228: 08           PHP  
6229: 5A           NOP  
622A: 80 0C        NOP  #$0C
622C: FF C0 0A     ISB  $0AC0,X
622F: 29 80        AND  #$80
6231: 0F 3F C0     SLO  $C03F
6234: 0A           ASL  A
6235: A5 00        LDA  $00
6237: 0F FF 00     SLO  $00FF
623A: 05 85        ORA  $85
623C: 00           BRK  
623D: 0F CF 00     SLO  $00CF
6240: 01 05        ORA  ($05,X)
6242: 00           BRK  
6243: 03 0F        SLO  ($0F,X)
6245: 00           BRK  
6246: 00           BRK  
6247: 00           BRK  
6248: 00           BRK  
6249: 00           BRK  
624A: 00           BRK  
624B: 00           BRK  
624C: 00           BRK  
624D: 08           PHP  
624E: 00           BRK  
624F: 00           BRK  
6250: 0C 00 00     NOP  $0000
6253: 19 00 00     ORA  $0000,Y
6256: 3F 00 01     RLA  $0100,X
6259: 59 50 03     EOR  $0350,Y
625C: FF F0 05     ISB  $05F0,X
625F: 08           PHP  
6260: 14 0F        NOP  $0F,X
6262: 0C 3C 00     NOP  $003C
6265: AA           TAX  
6266: 80 00        NOP  #$00
6268: FF C0 00     ISB  $00C0,X
626B: 00           BRK  
626C: 00           BRK  
626D: 00           BRK  
626E: 00           BRK  
626F: 00           BRK  
6270: 00           BRK  
6271: 00           BRK  
6272: 00           BRK  
6273: 00           BRK  
6274: 00           BRK  
6275: 00           BRK  
6276: 00           BRK  
6277: 00           BRK  
6278: 00           BRK  
6279: 00           BRK  
627A: 00           BRK  
627B: 00           BRK  
627C: 02           JAM  
627D: A5 20        LDA  $20
627F: 03 FF        SLO  ($FF,X)
6281: 30 02        BMI  $6285
6283: 68           PLA  
6284: A0 03        LDY  #$03
6286: FC F0 00     NOP  $00F0,X
6289: 5A           NOP  
628A: A0 00        LDY  #$00
628C: FF F0 00     ISB  $00F0,X
628F: 52           JAM  
6290: 50 00        BVC  $6292
6292: F3 F0        ISB  ($F0),Y
6294: 00           BRK  
6295: 50 40        BVC  $62D7
6297: 00           BRK  
6298: F0 C0        BEQ  $625A
629A: 00           BRK  
629B: 00           BRK  
629C: 00           BRK  
629D: 00           BRK  
629E: 00           BRK  
629F: 00           BRK  
62A0: 00           BRK  
62A1: 00           BRK  
62A2: 00           BRK  
62A3: 00           BRK  
62A4: 00           BRK  
62A5: 00           BRK  
62A6: 00           BRK  
62A7: 00           BRK  
62A8: 00           BRK  
62A9: 00           BRK  
62AA: 00           BRK  
62AB: 00           BRK  
62AC: 00           BRK  
62AD: 14 80        NOP  $80,X
62AF: 00           BRK  
62B0: 3C C0 00     NOP  $00C0,X
62B3: 96 80        STX  $80,Y
62B5: 00           BRK  
62B6: FF C0 02     ISB  $02C0,X
62B9: AA           TAX  
62BA: 00           BRK  
62BB: 03 FF        SLO  ($FF,X)
62BD: 00           BRK  
62BE: 00           BRK  
62BF: 00           BRK  
62C0: 00           BRK  
62C1: 00           BRK  
62C2: 00           BRK  
62C3: 00           BRK  
62C4: 00           BRK  
62C5: 00           BRK  
62C6: 00           BRK  
62C7: 00           BRK  
62C8: 00           BRK  
62C9: 00           BRK  
62CA: 00           BRK  
62CB: 00           BRK  
62CC: 00           BRK  
62CD: 00           BRK  
62CE: 00           BRK  
62CF: 00           BRK  
62D0: 00           BRK  
62D1: 02           JAM  
62D2: 00           BRK  
62D3: 00           BRK  
62D4: 03 00        SLO  ($00,X)
62D6: 01 02        ORA  ($02,X)
62D8: 00           BRK  
62D9: 03 03        SLO  ($03,X)
62DB: 00           BRK  
62DC: 01 5A        ORA  ($5A,X)
62DE: 40           RTI  
62DF: 03 FF        SLO  ($FF,X)
62E1: C0 00        CPY  #$00
62E3: 94 00        STY  $00,X
62E5: 00           BRK  
62E6: FC 00 02     NOP  $0200,X
62E9: 85 00        STA  $00
62EB: 03 CF        SLO  ($CF,X)
62ED: 00           BRK  
62EE: 00           BRK  
62EF: 00           BRK  
62F0: 00           BRK  
62F1: 00           BRK  
62F2: 00           BRK  
62F3: 00           BRK  
62F4: 00           BRK  
62F5: 00           BRK  
62F6: 00           BRK  
62F7: 00           BRK  
62F8: 00           BRK  
62F9: 00           BRK  
62FA: 00           BRK  
62FB: 08           PHP  
62FC: 00           BRK  
62FD: 00           BRK  
62FE: 0C 00 00     NOP  $0000
6301: 19 00 00     ORA  $0000,Y
6304: 3F 00 01     RLA  $0100,X
6307: 55 50        EOR  $50,X
6309: 03 FF        SLO  ($FF,X)
630B: F0 00        BEQ  $630D
630D: 08           PHP  
630E: 00           BRK  
630F: 00           BRK  
6310: 0C 00 00     NOP  $0000
6313: 00           BRK  
6314: 00           BRK  
6315: 00           BRK  
6316: 00           BRK  
6317: 00           BRK  
6318: 00           BRK  
6319: 00           BRK  
631A: 00           BRK  
631B: 00           BRK  
631C: 00           BRK  
631D: 00           BRK  
631E: 00           BRK  
631F: 00           BRK  
6320: 00           BRK  
6321: 00           BRK  
6322: 00           BRK  
6323: 00           BRK  
6324: 00           BRK  
6325: 80 00        NOP  #$00
6327: 00           BRK  
6328: C0 00        CPY  #$00
632A: 00           BRK  
632B: 80 40        NOP  #$40
632D: 00           BRK  
632E: C0 C0        CPY  #$C0
6330: 01 A5        ORA  ($A5,X)
6332: 40           RTI  
6333: 03 FF        SLO  ($FF,X)
6335: C0 00        CPY  #$00
6337: 16 00        ASL  $00,X
6339: 00           BRK  
633A: 3F 00 00     RLA  $0000,X
633D: 52           JAM  
633E: 80 00        NOP  #$00
6340: F3 C0        ISB  ($C0),Y
6342: 00           BRK  
6343: 00           BRK  
6344: 00           BRK  
6345: 00           BRK  
6346: 00           BRK  
6347: 00           BRK  
6348: 00           BRK  
6349: 00           BRK  
634A: 00           BRK  
634B: 00           BRK  
634C: 00           BRK  
634D: 00           BRK  
634E: 00           BRK  
634F: 00           BRK  
6350: 00           BRK  
6351: 00           BRK  
6352: 00           BRK  
6353: 00           BRK  
6354: 02           JAM  
6355: 14 00        NOP  $00,X
6357: 03 3C        SLO  ($3C,X)
6359: 00           BRK  
635A: 02           JAM  
635B: 96 00        STX  $00,Y
635D: 03 FF        SLO  ($FF,X)
635F: 00           BRK  
6360: 00           BRK  
6361: AA           TAX  
6362: 80 00        NOP  #$00
6364: FF C0 00     ISB  $00C0,X
6367: 00           BRK  
6368: 00           BRK  
6369: 00           BRK  
636A: 00           BRK  
636B: 00           BRK  
636C: 00           BRK  
636D: 00           BRK  
636E: 00           BRK  
636F: 00           BRK  
6370: 00           BRK  
6371: 00           BRK  
6372: 00           BRK  
6373: 00           BRK  
6374: 00           BRK  
6375: 00           BRK  
6376: 00           BRK  
6377: 00           BRK  
6378: 00           BRK  
6379: 50 00        BVC  $637B
637B: 00           BRK  
637C: F0 00        BEQ  $637E
637E: 01 16        ORA  ($16,X)
6380: 00           BRK  
6381: 03 3F        SLO  ($3F,X)
6383: 00           BRK  
6384: 02           JAM  
6385: 65 40        ADC  $40
6387: 03 FF        SLO  ($FF,X)
6389: C0 02        CPY  #$02
638B: 90 50        BCC  $63DD
638D: 03 F0        SLO  ($F0,X)
638F: F0 00        BEQ  $6391
6391: 40           RTI  
6392: 00           BRK  
6393: 00           BRK  
6394: C0 00        CPY  #$00
6396: 00           BRK  
6397: 00           BRK  
6398: 00           BRK  
6399: 00           BRK  
639A: 00           BRK  
639B: 00           BRK  
639C: 00           BRK  
639D: 00           BRK  
639E: 00           BRK  
639F: 00           BRK  
63A0: 00           BRK  
63A1: 00           BRK  
63A2: 00           BRK  
63A3: 00           BRK  
63A4: 00           BRK  
63A5: 00           BRK  
63A6: 00           BRK  
63A7: 00           BRK  
63A8: 01 55        ORA  ($55,X)
63AA: 50 03        BVC  $63AF
63AC: FF F0 00     ISB  $00F0,X
63AF: 08           PHP  
63B0: 00           BRK  
63B1: 00           BRK  
63B2: 0C 00 00     NOP  $0000
63B5: 15 00        ORA  $00,X
63B7: 00           BRK  
63B8: 3F 00 00     RLA  $0000,X
63BB: 00           BRK  
63BC: 00           BRK  
63BD: 00           BRK  
63BE: 00           BRK  
63BF: 00           BRK  
63C0: 00           BRK  
63C1: 00           BRK  
63C2: 00           BRK  
63C3: 00           BRK  
63C4: 00           BRK  
63C5: 00           BRK  
63C6: 00           BRK  
63C7: 00           BRK  
63C8: 00           BRK  
63C9: 00           BRK  
63CA: 00           BRK  
63CB: 00           BRK  
63CC: 00           BRK  
63CD: 05 00        ORA  $00
63CF: 00           BRK  
63D0: 0F 00 00     SLO  $0000
63D3: 94 40        STY  $40,X
63D5: 00           BRK  
63D6: FC C0 01     NOP  $01C0,X
63D9: 59 80 03     EOR  $0380,Y
63DC: FF C0 05     ISB  $05C0,X
63DF: 06 80        ASL  $80
63E1: 0F 0F C0     SLO  $C00F
63E4: 00           BRK  
63E5: 01 00        ORA  ($00,X)
63E7: 00           BRK  
63E8: 03 00        SLO  ($00,X)
63EA: 00           BRK  
63EB: 00           BRK  
63EC: 00           BRK  
63ED: 00           BRK  
63EE: 00           BRK  
63EF: 00           BRK  
63F0: 03 00        SLO  ($00,X)
63F2: 00           BRK  
63F3: 03 00        SLO  ($00,X)
63F5: 00           BRK  
63F6: 0F 00 00     SLO  $0000
63F9: 0F 00 00     SLO  $0000
63FC: 3F FE 00     RLA  $00FE,X
63FF: 3F FF 00     RLA  $00FF,X
6402: FF F8 00     ISB  $00F8,X
6405: FF FC 00     ISB  $00FC,X
6408: 3F FE 00     RLA  $00FE,X
640B: 3F FF 00     RLA  $00FF,X
640E: 0F 00 00     SLO  $0000
6411: 0F 00 00     SLO  $0000
6414: 03 00        SLO  ($00,X)
6416: 00           BRK  
6417: 03 00        SLO  ($00,X)
6419: 00           BRK  
641A: 00           BRK  
641B: 30 00        BMI  $641D
641D: 00           BRK  
641E: 30 00        BMI  $6420
6420: 0C F0 00     NOP  $00F0
6423: 0C F0 00     NOP  $00F0
6426: 0F FF 00     SLO  $00FF
6429: 0F FF 00     SLO  $00FF
642C: 0F FC 00     SLO  $00FC
642F: 0F FC 00     SLO  $00FC
6432: 0F F0 00     SLO  $00F0
6435: 0F F0 00     SLO  $00F0
6438: 0F F0 00     SLO  $00F0
643B: 0F F0 00     SLO  $00F0
643E: 0F FC 00     SLO  $00FC
6441: 0F FC 00     SLO  $00FC
6444: 03 E0        SLO  ($E0,X)
6446: 00           BRK  
6447: 03 F0        SLO  ($F0,X)
6449: 00           BRK  
644A: 03 E0        SLO  ($E0,X)
644C: 00           BRK  
644D: 03 F0        SLO  ($F0,X)
644F: 00           BRK  
6450: 03 E0        SLO  ($E0,X)
6452: 00           BRK  
6453: 03 F0        SLO  ($F0,X)
6455: 00           BRK  
6456: 3F FF 00     RLA  $00FF,X
6459: 3F FF 00     RLA  $00FF,X
645C: 0F FC 00     SLO  $00FC
645F: 0F FC 00     SLO  $00FC
6462: 03 F0        SLO  ($F0,X)
6464: 00           BRK  
6465: 03 F0        SLO  ($F0,X)
6467: 00           BRK  
6468: 00           BRK  
6469: C0 00        CPY  #$00
646B: 00           BRK  
646C: C0 00        CPY  #$00
646E: 03 00        SLO  ($00,X)
6470: 00           BRK  
6471: 03 00        SLO  ($00,X)
6473: 00           BRK  
6474: 03 8C        SLO  ($8C,X)
6476: 00           BRK  
6477: 03 CC        SLO  ($CC,X)
6479: 00           BRK  
647A: 3F FC 00     RLA  $00FC,X
647D: 3F FC 00     RLA  $00FC,X
6480: 0F FC 00     SLO  $00FC
6483: 0F FC 00     SLO  $00FC
6486: 03 FC        SLO  ($FC,X)
6488: 00           BRK  
6489: 03 FC        SLO  ($FC,X)
648B: 00           BRK  
648C: 03 FC        SLO  ($FC,X)
648E: 00           BRK  
648F: 03 FC        SLO  ($FC,X)
6491: 00           BRK  
6492: 0F FC 00     SLO  $00FC
6495: 0F FC 00     SLO  $00FC
6498: 00           BRK  
6499: C0 00        CPY  #$00
649B: 00           BRK  
649C: C0 00        CPY  #$00
649E: 00           BRK  
649F: F0 00        BEQ  $64A1
64A1: 00           BRK  
64A2: F0 00        BEQ  $64A4
64A4: FF FC 00     ISB  $00FC,X
64A7: FF FC 00     ISB  $00FC,X
64AA: 3F FF 00     RLA  $00FF,X
64AD: 3F FF 00     RLA  $00FF,X
64B0: FF FC 00     ISB  $00FC,X
64B3: FF FC 00     ISB  $00FC,X
64B6: 00           BRK  
64B7: F0 00        BEQ  $64B9
64B9: 00           BRK  
64BA: F0 00        BEQ  $64BC
64BC: 00           BRK  
64BD: C0 00        CPY  #$00
64BF: 00           BRK  
64C0: C0 00        CPY  #$00
64C2: 0F FC 00     SLO  $00FC
64C5: 0F FC 00     SLO  $00FC
64C8: 03 FC        SLO  ($FC,X)
64CA: 00           BRK  
64CB: 03 FC        SLO  ($FC,X)
64CD: 00           BRK  
64CE: 03 FC        SLO  ($FC,X)
64D0: 00           BRK  
64D1: 03 FC        SLO  ($FC,X)
64D3: 00           BRK  
64D4: 0F FC 00     SLO  $00FC
64D7: 0F FC 00     SLO  $00FC
64DA: 3F FC 00     RLA  $00FC,X
64DD: 3F FC 00     RLA  $00FC,X
64E0: 03 CC        SLO  ($CC,X)
64E2: 00           BRK  
64E3: 03 CC        SLO  ($CC,X)
64E5: 00           BRK  
64E6: 03 00        SLO  ($00,X)
64E8: 00           BRK  
64E9: 03 00        SLO  ($00,X)
64EB: 00           BRK  
64EC: 00           BRK  
64ED: C0 00        CPY  #$00
64EF: 00           BRK  
64F0: C0 00        CPY  #$00
64F2: 03 F0        SLO  ($F0,X)
64F4: 00           BRK  
64F5: 03 F0        SLO  ($F0,X)
64F7: 00           BRK  
64F8: 0F FC 00     SLO  $00FC
64FB: 0F FC 00     SLO  $00FC
64FE: 3F FF 00     RLA  $00FF,X
6501: 3F FF 00     RLA  $00FF,X
6504: 03 F0        SLO  ($F0,X)
6506: 00           BRK  
6507: 03 F0        SLO  ($F0,X)
6509: 00           BRK  
650A: 03 F0        SLO  ($F0,X)
650C: 00           BRK  
650D: 03 F0        SLO  ($F0,X)
650F: 00           BRK  
6510: 03 30        SLO  ($30,X)
6512: 00           BRK  
6513: 03 30        SLO  ($30,X)
6515: 00           BRK  
6516: 3F F0 00     RLA  $00F0,X
6519: 3F F0 00     RLA  $00F0,X
651C: 3F C0 00     RLA  $00C0,X
651F: 3F C0 00     RLA  $00C0,X
6522: 3F C0 00     RLA  $00C0,X
6525: 3F C0 00     RLA  $00C0,X
6528: 3F F0 00     RLA  $00F0,X
652B: 3F F0 00     RLA  $00F0,X
652E: 3F FC 00     RLA  $00FC,X
6531: 3F FC 00     RLA  $00FC,X
6534: 33 C0        RLA  ($C0),Y
6536: 00           BRK  
6537: 33 C0        RLA  ($C0),Y
6539: 00           BRK  
653A: 00           BRK  
653B: C0 00        CPY  #$00
653D: 00           BRK  
653E: C0 00        CPY  #$00
6540: 00           BRK  
6541: 00           BRK  
6542: 00           BRK  
6543: 00           BRK  
6544: 00           BRK  
6545: 00           BRK  
6546: 3F FC 00     RLA  $00FC,X
6549: 3F FC 00     RLA  $00FC,X
654C: F0 0F        BEQ  $655D
654E: 00           BRK  
654F: F0 0F        BEQ  $6560
6551: 00           BRK  
6552: C0 03        CPY  #$03
6554: 00           BRK  
6555: C0 03        CPY  #$03
6557: 00           BRK  
6558: F0 0F        BEQ  $6569
655A: 00           BRK  
655B: F0 0F        BEQ  $656C
655D: 00           BRK  
655E: 3F FC 00     RLA  $00FC,X
6561: 3F FC 00     RLA  $00FC,X
6564: 00           BRK  
6565: 00           BRK  
6566: 00           BRK  
6567: 00           BRK  
6568: 00           BRK  
6569: 00           BRK  
