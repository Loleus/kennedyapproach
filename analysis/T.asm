8100: 4C 1D 83     JMP  $831D
8103: 4C 42 83     JMP  $8342
8106: 4C 2A 84     JMP  $842A
8109: 4C 43 85     JMP  $8543
810C: 4C 58 85     JMP  $8558
810F: 4C 68 85     JMP  $8568
8112: 4C 8E 85     JMP  $858E
8115: 4C 02 84     JMP  $8402
8118: 4C 7B 85     JMP  $857B
811B: 4C 89 85     JMP  $8589
811E: 03 00        SLO  ($00,X)
8120: 1C 00 00     NOP  $0000,X
8123: 02           JAM  
8124: 03 03        SLO  ($03,X)
8126: 0F 00 86     SLO  $8600
8129: 81 8F        STA  ($8F,X)
812B: 81 98        STA  ($98,X)
812D: 81 A1        STA  ($A1,X)
812F: 81 AA        STA  ($AA,X)
8131: 81 B3        STA  ($B3,X)
8133: 81 BC        STA  ($BC,X)
8135: 81 C9        STA  ($C9,X)
8137: 81 CF        STA  ($CF,X)
8139: 81 DB        STA  ($DB,X)
813B: 81 E5        STA  ($E5,X)
813D: 81 E9        STA  ($E9,X)
813F: 81 F1        STA  ($F1,X)
8141: 81 00        STA  ($00,X)
8143: 82 01        NOP  #$01
8145: 82 11        NOP  #$11
8147: 82 1A        NOP  #$1A
8149: 82 23        NOP  #$23
814B: 82 30        NOP  #$30
814D: 82 35        NOP  #$35
814F: 82 3A        NOP  #$3A
8151: 82 3F        NOP  #$3F
8153: 82 44        NOP  #$44
8155: 82 49        NOP  #$49
8157: 82 4E        NOP  #$4E
8159: 82 53        NOP  #$53
815B: 82 58        NOP  #$58
815D: 82 5D        NOP  #$5D
815F: 82 69        NOP  #$69
8161: 82 6D        NOP  #$6D
8163: 82 71        NOP  #$71
8165: 82 75        NOP  #$75
8167: 82 79        NOP  #$79
8169: 82 7C        NOP  #$7C
816B: 82 7E        NOP  #$7E
816D: 82 8B        NOP  #$8B
816F: 82 94        NOP  #$94
8171: 82 A1        NOP  #$A1
8173: 82 AE        NOP  #$AE
8175: 82 B2        NOP  #$B2
8177: 82 BD        NOP  #$BD
8179: 82 CC        NOP  #$CC
817B: 82 D5        NOP  #$D5
817D: 82 E4        NOP  #$E4
817F: 82 FD        NOP  #$FD
8181: 82 06        NOP  #$06
8183: 83 0F        SAX  ($0F,X)
8185: 83 A0        SAX  ($A0,X)
8187: D7 D2        DCP  $D2,X
8189: CF CE C7     DCP  $C7CE
818C: A0 A0        LDY  #$A0
818E: 00           BRK  
818F: C5 D8        CMP  $D8
8191: C9 D4        CMP  #$D4
8193: A0 C6        LDY  #$C6
8195: C9 D8        CMP  #$D8
8197: 00           BRK  
8198: C5 D8        CMP  $D8
819A: C9 D4        CMP  #$D4
819C: A0 C1        LDY  #$C1
819E: CC D4 00     CPY  $00D4
81A1: C1 C9        CMP  ($C9,X)
81A3: D2           JAM  
81A4: D0 CF        BNE  $8175
81A6: D2           JAM  
81A7: D4 A0        NOP  $A0,X
81A9: 00           BRK  
81AA: C3 CF        DCP  ($CF,X)
81AC: CE C6 CC     DEC  $CCC6
81AF: C9 C3        CMP  #$C3
81B1: D4 00        NOP  $00,X
81B3: CD C9 C4     CMP  $C4C9
81B6: AD C1 C9     LDA  $C9C1
81B9: D2           JAM  
81BA: A0 00        LDY  #$00
81BC: 54 55        NOP  $55,X
81BE: 52           JAM  
81BF: 4E 20 52     LSR  $5220
81C2: 49 47        EOR  #$47
81C4: 48           PHA  
81C5: 54 2D        NOP  $2D,X
81C7: 3E 00 48     ROL  $4800,X
81CA: 45 41        EOR  $41
81CC: 44 20        NOP  $20
81CE: 00           BRK  
81CF: 54 55        NOP  $55,X
81D1: 52           JAM  
81D2: 4E 20 4C     LSR  $4C20
81D5: 45 46        EOR  $46
81D7: 54 2D        NOP  $2D,X
81D9: 3E 00 44     ROL  $4400,X
81DC: 45 53        EOR  $53
81DE: 43 45        SRE  ($45,X)
81E0: 4E 44 2D     LSR  $2D44
81E3: 3E 00 41     ROL  $4100,X
81E6: 54 20        NOP  $20,X
81E8: 00           BRK  
81E9: 43 4C        SRE  ($4C,X)
81EB: 49 4D        EOR  #$4D
81ED: 42           JAM  
81EE: 2D 3E 00     AND  $003E
81F1: 48           PHA  
81F2: 4F 4C 44     SRE  $444C
81F5: 20 52 2E     JSR  $2E52
81F8: 20 41 54     JSR  $5441
81FB: 20 56 4F     JSR  $4F56
81FE: 52           JAM  
81FF: 2C 00 48     BIT  $4800
8202: 4F 4C 44     SRE  $444C
8205: 20 4C 2E     JSR  $2E4C
8208: 20 41 54     JSR  $5441
820B: 20 56 4F     JSR  $4F56
820E: 52           JAM  
820F: 2C 00 A0     BIT  $A000
8212: C3 D2        DCP  ($D2,X)
8214: C1 D3        CMP  ($D3,X)
8216: C8           INY  
8217: A0 A0        LDY  #$A0
8219: 00           BRK  
821A: CC C1 CE     CPY  $CEC1
821D: C4 C9        CPY  $C9
821F: CE C7 A1     DEC  $A1C7
8222: 00           BRK  
8223: 45 4D        EOR  $4D
8225: 45 52        EOR  $52
8227: 47 45        SRE  $45
8229: 4E 43 59     LSR  $5943
822C: 20 21 20     JSR  $2021
822F: 00           BRK  
8230: 30 30        BMI  $8262
8232: 30 2C        BMI  $8260
8234: 00           BRK  
8235: 30 34        BMI  $826B
8237: 35 2C        AND  $2C,X
8239: 00           BRK  
823A: 30 39        BMI  $8275
823C: 30 2C        BMI  $826A
823E: 00           BRK  
823F: 31 33        AND  ($33),Y
8241: 35 2C        AND  $2C,X
8243: 00           BRK  
8244: 31 38        AND  ($38),Y
8246: 30 2C        BMI  $8274
8248: 00           BRK  
8249: 32           JAM  
824A: 32           JAM  
824B: 35 2C        AND  $2C,X
824D: 00           BRK  
824E: 32           JAM  
824F: 37 30        RLA  $30,X
8251: 2C 00 33     BIT  $3300
8254: 31 35        AND  ($35),Y
8256: 2C 00 33     BIT  $3300
8259: 36 30        ROL  $30,X
825B: 2C 00 43     BIT  $4300
825E: 4C 45 41     JMP  $4145
8261: 52           JAM  
8262: 2D 3E 4C     AND  $4C3E
8265: 41 4E        EOR  ($4E,X)
8267: 44 00        NOP  $00
8269: 55 4E        EOR  $4E,X
826B: 20 00 41     JSR  $4100
826E: 4D 20 00     EOR  $0020
8271: 44 4C        NOP  $4C
8273: 20 00 41     JSR  $4100
8276: 46 20        LSR  $20
8278: 00           BRK  
8279: 4E 20 00     LSR  $0020
827C: 2C 00 54     BIT  $5400
827F: 55 52        EOR  $52,X
8281: 4E 49 4E     LSR  $4E49
8284: 47 20        SRE  $20
8286: 52           JAM  
8287: 2E 2D 3E     ROL  $3E2D
828A: 00           BRK  
828B: 48           PHA  
828C: 45 41        EOR  $41
828E: 44 49        NOP  $49
8290: 4E 47 20     LSR  $2047
8293: 00           BRK  
8294: 54 55        NOP  $55,X
8296: 52           JAM  
8297: 4E 49 4E     LSR  $4E49
829A: 47 20        SRE  $20
829C: 4C 2E 2D     JMP  $2D2E
829F: 3E 00 44     ROL  $4400,X
82A2: 45 53        EOR  $53
82A4: 43 45        SRE  ($45,X)
82A6: 4E 44 49     LSR  $4944
82A9: 4E 47 2D     LSR  $2D47
82AC: 3E 00 41     ROL  $4100,X
82AF: 54 20        NOP  $20,X
82B1: 00           BRK  
82B2: 43 4C        SRE  ($4C,X)
82B4: 49 4D        EOR  #$4D
82B6: 42           JAM  
82B7: 49 4E        EOR  #$4E
82B9: 47 2D        SRE  $2D
82BB: 3E 00 48     ROL  $4800,X
82BE: 4F 4C 44     SRE  $444C
82C1: 49 4E        EOR  #$4E
82C3: 47 20        SRE  $20
82C5: 41 54        EOR  ($54,X)
82C7: 20 56 4F     JSR  $4F56
82CA: 52           JAM  
82CB: 00           BRK  
82CC: AD 90 81     LDA  $8190
82CF: 95 93        STA  $93,X
82D1: 85 84        STA  $84
82D3: AD 00 4D     LDA  $4D00
82D6: 49 4E        EOR  #$4E
82D8: 55 54        EOR  $54,X
82DA: 45 53        EOR  $53
82DC: 20 46 55     JSR  $5546
82DF: 45 4C        EOR  $4C
82E1: 20 21 00     JSR  $0021
82E4: 53 41        SRE  ($41),Y
82E6: 59 20 48     EOR  $4820,Y
82E9: 45 41        EOR  $41
82EB: 44 49        NOP  $49
82ED: 4E 47 20     LSR  $2047
82F0: 41 4E        EOR  ($4E,X)
82F2: 44 20        NOP  $20
82F4: 41 4C        EOR  ($4C,X)
82F6: 54 49        NOP  $49,X
82F8: 54 55        NOP  $55,X
82FA: 44 45        NOP  $45
82FC: 00           BRK  
82FD: 90 92        BCC  $8291
82FF: 85 93        STA  $93
8301: 93 A0        SHA  ($A0),Y
8303: 86 B1        STX  $B1
8305: 00           BRK  
8306: AD A0 84     LDA  $84A0
8309: 85 8D        STA  $8D
830B: 8F A0 AD     SAX  $ADA0
830E: 00           BRK  
830F: 90 92        BCC  $82A3
8311: 85 93        STA  $93
8313: 93 A0        SHA  ($A0),Y
8315: 86 B7        STX  $B7
8317: 00           BRK  
8318: 00           BRK  
8319: 03 02        SLO  ($02,X)
831B: 03 00        SLO  ($00,X)
831D: AD 18 83     LDA  $8318
8320: D0 1F        BNE  $8341
8322: A9 FF        LDA  #$FF
8324: 8D 18 83     STA  $8318
8327: 78           SEI  
8328: A9 2A        LDA  #$2A
832A: 8D 04 DC     STA  $DC04
832D: A9 85        LDA  #$85
832F: 8D 05 DC     STA  $DC05
8332: A9 5D        LDA  #$5D
8334: 8D FE FF     STA  $FFFE
8337: A9 83        LDA  #$83
8339: 8D FF FF     STA  $FFFF
833C: A9 05        LDA  #$05
833E: 85 01        STA  $01
8340: 58           CLI  
8341: 60           RTS  
8342: AD 18 83     LDA  $8318
8345: F0 FA        BEQ  $8341
8347: A9 00        LDA  #$00
8349: 8D 18 83     STA  $8318
834C: 78           SEI  
834D: A9 95        LDA  #$95
834F: 8D 04 DC     STA  $DC04
8352: A9 42        LDA  #$42
8354: 8D 05 DC     STA  $DC05
8357: A9 07        LDA  #$07
8359: 85 01        STA  $01
835B: 58           CLI  
835C: 60           RTS  
835D: 48           PHA  
835E: 8A           TXA  
835F: 48           PHA  
8360: 98           TYA  
8361: 48           PHA  
8362: 20 DB 83     JSR  $83DB
8365: CE 1A 83     DEC  $831A
8368: D0 0C        BNE  $8376
836A: 20 B2 84     JSR  $84B2
836D: 20 4D 84     JSR  $844D
8370: AD 23 81     LDA  $8123
8373: 8D 1A 83     STA  $831A
8376: AD 21 81     LDA  $8121
8379: F0 03        BEQ  $837E
837B: CE 21 81     DEC  $8121
837E: CE 1B 83     DEC  $831B
8381: D0 32        BNE  $83B5
8383: AD 1E 81     LDA  $811E
8386: 8D 1B 83     STA  $831B
8389: 20 BE 83     JSR  $83BE
838C: CE 19 83     DEC  $8319
838F: D0 24        BNE  $83B5
8391: AD 00 DC     LDA  $DC00
8394: 49 FF        EOR  #$FF
8396: 29 1F        AND  #$1F
8398: D0 0D        BNE  $83A7
839A: AC 70 86     LDY  $8670
839D: C8           INY  
839E: D0 07        BNE  $83A7
83A0: AD 15 D0     LDA  $D015
83A3: 49 01        EOR  #$01
83A5: D0 05        BNE  $83AC
83A7: AD 15 D0     LDA  $D015
83AA: 09 01        ORA  #$01
83AC: 8D 15 D0     STA  $D015
83AF: AD 24 81     LDA  $8124
83B2: 8D 19 83     STA  $8319
83B5: 68           PLA  
83B6: A8           TAY  
83B7: 68           PLA  
83B8: AA           TAX  
83B9: AD 0D DC     LDA  $DC0D
83BC: 68           PLA  
83BD: 40           RTI  
83BE: A0 06        LDY  #$06
83C0: B9 F9 CF     LDA  $CFF9,Y
83C3: 29 FC        AND  #$FC
83C5: 85 FD        STA  $FD
83C7: B9 F9 CF     LDA  $CFF9,Y
83CA: 18           CLC  
83CB: 69 01        ADC  #$01
83CD: 29 03        AND  #$03
83CF: 05 FD        ORA  $FD
83D1: 99 F9 CF     STA  $CFF9,Y
83D4: 99 F9 4F     STA  $4FF9,Y
83D7: 88           DEY  
83D8: 10 E6        BPL  $83C0
83DA: 60           RTS  
83DB: AC 70 86     LDY  $8670
83DE: C8           INY  
83DF: D0 6B        BNE  $844C
83E1: AD 00 DC     LDA  $DC00
83E4: 49 FF        EOR  #$FF
83E6: 29 0F        AND  #$0F
83E8: F0 62        BEQ  $844C
83EA: 4A           LSR  A
83EB: 90 03        BCC  $83F0
83ED: CE 64 86     DEC  $8664
83F0: 4A           LSR  A
83F1: 90 03        BCC  $83F6
83F3: EE 64 86     INC  $8664
83F6: 4A           LSR  A
83F7: 90 03        BCC  $83FC
83F9: CE 62 86     DEC  $8662
83FC: 4A           LSR  A
83FD: 90 03        BCC  $8402
83FF: EE 62 86     INC  $8662
8402: A9 02        LDA  #$02
8404: CD 62 86     CMP  $8662
8407: 90 03        BCC  $840C
8409: 8D 62 86     STA  $8662
840C: A9 9A        LDA  #$9A
840E: CD 62 86     CMP  $8662
8411: B0 03        BCS  $8416
8413: 8D 62 86     STA  $8662
8416: A9 20        LDA  #$20
8418: CD 64 86     CMP  $8664
841B: 90 03        BCC  $8420
841D: 8D 64 86     STA  $8664
8420: A9 C5        LDA  #$C5
8422: CD 64 86     CMP  $8664
8425: B0 03        BCS  $842A
8427: 8D 64 86     STA  $8664
842A: AD 64 86     LDA  $8664
842D: 18           CLC  
842E: 69 2D        ADC  #$2D
8430: 8D 01 D0     STA  $D001
8433: AD 62 86     LDA  $8662
8436: 18           CLC  
8437: 69 08        ADC  #$08
8439: 0A           ASL  A
843A: A8           TAY  
843B: AD 10 D0     LDA  $D010
843E: 90 04        BCC  $8444
8440: 09 01        ORA  #$01
8442: B0 02        BCS  $8446
8444: 29 FE        AND  #$FE
8446: 8D 10 D0     STA  $D010
8449: 8C 00 D0     STY  $D000
844C: 60           RTS  
844D: A0 00        LDY  #$00
844F: D0 17        BNE  $8468
8451: AD 00 DC     LDA  $DC00
8454: 29 10        AND  #$10
8456: D0 41        BNE  $8499
8458: A9 01        LDA  #$01
845A: 8D 4E 84     STA  $844E
845D: AD 26 81     LDA  $8126
8460: 8D 1C 83     STA  $831C
8463: 20 9A 84     JSR  $849A
8466: D0 31        BNE  $8499
8468: 88           DEY  
8469: D0 22        BNE  $848D
846B: AD 00 DC     LDA  $DC00
846E: 29 10        AND  #$10
8470: F0 0B        BEQ  $847D
8472: A0 01        LDY  #$01
8474: 8C 27 81     STY  $8127
8477: 88           DEY  
8478: 8C 4E 84     STY  $844E
847B: F0 1C        BEQ  $8499
847D: CE 1C 83     DEC  $831C
8480: D0 17        BNE  $8499
8482: A9 02        LDA  #$02
8484: 8D 27 81     STA  $8127
8487: 8D 4E 84     STA  $844E
848A: 20 9A 84     JSR  $849A
848D: AD 00 DC     LDA  $DC00
8490: 29 10        AND  #$10
8492: F0 05        BEQ  $8499
8494: A9 00        LDA  #$00
8496: 8D 4E 84     STA  $844E
8499: 60           RTS  
849A: A9 3B        LDA  #$3B
849C: 8D 01 D4     STA  $D401
849F: A9 00        LDA  #$00
84A1: 8D 04 D4     STA  $D404
84A4: 8D 06 D4     STA  $D406
84A7: A9 01        LDA  #$01
84A9: 8D 05 D4     STA  $D405
84AC: A9 41        LDA  #$41
84AE: 8D 04 D4     STA  $D404
84B1: 60           RTS  
84B2: A0 00        LDY  #$00
84B4: 8C 00 DC     STY  $DC00
84B7: AD 01 DC     LDA  $DC01
84BA: C9 FF        CMP  #$FF
84BC: F0 3D        BEQ  $84FB
84BE: A9 08        LDA  #$08
84C0: 85 F5        STA  $F5
84C2: A9 FE        LDA  #$FE
84C4: 48           PHA  
84C5: 8D 00 DC     STA  $DC00
84C8: AD 01 DC     LDA  $DC01
84CB: CD 01 DC     CMP  $DC01
84CE: D0 F8        BNE  $84C8
84D0: A2 08        LDX  #$08
84D2: 0A           ASL  A
84D3: 90 0C        BCC  $84E1
84D5: C8           INY  
84D6: CA           DEX  
84D7: D0 F9        BNE  $84D2
84D9: 68           PLA  
84DA: 2A           ROL  A
84DB: C6 F5        DEC  $F5
84DD: D0 E5        BNE  $84C4
84DF: F0 1C        BEQ  $84FD
84E1: 68           PLA  
84E2: 98           TYA  
84E3: C5 C5        CMP  $C5
84E5: F0 16        BEQ  $84FD
84E7: A6 C6        LDX  $C6
84E9: EC 89 02     CPX  $0289
84EC: B0 0F        BCS  $84FD
84EE: 20 9A 84     JSR  $849A
84F1: B9 03 85     LDA  $8503,Y
84F4: 9D 77 02     STA  $0277,X
84F7: 98           TYA  
84F8: E8           INX  
84F9: 86 C6        STX  $C6
84FB: 85 C5        STA  $C5
84FD: A9 FF        LDA  #$FF
84FF: 8D 00 DC     STA  $DC00
8502: 60           RTS  
8503: 3F 26 25     RLA  $2526,X
8506: 24 27        BIT  $27
8508: 3E 3D 3C     ROL  $3C3D,X
850B: 3B 04 12     RLA  $1204,Y
850E: 19 1E 00     ORA  $001E,Y
8511: 16 1D        ASL  $1D,X
8513: 17 13        SLO  $13,X
8515: 05 02        ORA  $02
8517: 20 03 11     JSR  $1103
851A: 1F 15 14     SLO  $1415,X
851D: 07 01        SLO  $01
851F: 22           JAM  
8520: 06 18        ASL  $18
8522: 21 0D        AND  ($0D,X)
8524: 0E 0A 0C     ASL  $0C0A
8527: 1A           NOP  
8528: 09 08        ORA  #$08
852A: 23 3A        RLA  ($3A,X)
852C: 39 38 37     AND  $3738,Y
852F: 36 0B        ROL  $0B,X
8531: 0F 35 34     SLO  $3435
8534: 33 32        RLA  ($32),Y
8536: 31 30        AND  ($30),Y
8538: 2F 2E 2D     RLA  $2D2E
853B: 2C 10 2B     BIT  $2B10
853E: 2A           ROL  A
853F: 1C 29 28     NOP  $2829,X
8542: 1B A0 27     SLO  $27A0,Y
8545: A9 00        LDA  #$00
8547: 99 A0 D8     STA  $D8A0,Y
854A: A9 64        LDA  #$64
854C: 99 A0 04     STA  $04A0,Y
854F: 88           DEY  
8550: 10 F3        BPL  $8545
8552: A9 65        LDA  #$65
8554: 8D A8 04     STA  $04A8
8557: 60           RTS  
8558: A0 27        LDY  #$27
855A: A9 01        LDA  #$01
855C: 99 A0 D8     STA  $D8A0,Y
855F: A9 20        LDA  #$20
8561: 99 A0 04     STA  $04A0,Y
8564: 88           DEY  
8565: 10 F3        BPL  $855A
8567: 60           RTS  
8568: A0 07        LDY  #$07
856A: A9 A0        LDA  #$A0
856C: 99 50 04     STA  $0450,Y
856F: 99 78 04     STA  $0478,Y
8572: A9 BB        LDA  #$BB
8574: 99 28 04     STA  $0428,Y
8577: 88           DEY  
8578: 10 F0        BPL  $856A
857A: 60           RTS  
857B: A9 07        LDA  #$07
857D: A0 07        LDY  #$07
857F: 99 50 D8     STA  $D850,Y
8582: 99 78 D8     STA  $D878,Y
8585: 88           DEY  
8586: 10 F7        BPL  $857F
8588: 60           RTS  
8589: A9 00        LDA  #$00
858B: 4C 7D 85     JMP  $857D
858E: A5 02        LDA  $02
8590: 85 6A        STA  $6A
8592: 8E F3 85     STX  $85F3
8595: A0 00        LDY  #$00
8597: 84 69        STY  $69
8599: A9 E8        LDA  #$E8
859B: 85 6B        STA  $6B
859D: A9 03        LDA  #$03
859F: 85 6C        STA  $6C
85A1: A9 00        LDA  #$00
85A3: 8D AC 85     STA  $85AC
85A6: A9 04        LDA  #$04
85A8: 8D AD 85     STA  $85AD
85AB: AE AB 85     LDX  $85AB
85AE: BD 00 50     LDA  $5000,X
85B1: 91 69        STA  ($69),Y
85B3: C8           INY  
85B4: BD 00 51     LDA  $5100,X
85B7: 91 69        STA  ($69),Y
85B9: C8           INY  
85BA: BD 00 52     LDA  $5200,X
85BD: 91 69        STA  ($69),Y
85BF: C8           INY  
85C0: BD 00 53     LDA  $5300,X
85C3: 91 69        STA  ($69),Y
85C5: C8           INY  
85C6: BD 00 54     LDA  $5400,X
85C9: 91 69        STA  ($69),Y
85CB: C8           INY  
85CC: BD 00 55     LDA  $5500,X
85CF: 91 69        STA  ($69),Y
85D1: C8           INY  
85D2: BD 00 56     LDA  $5600,X
85D5: 91 69        STA  ($69),Y
85D7: C8           INY  
85D8: BD 00 57     LDA  $5700,X
85DB: 91 69        STA  ($69),Y
85DD: C8           INY  
85DE: D0 02        BNE  $85E2
85E0: E6 6A        INC  $6A
85E2: EE AC 85     INC  $85AC
85E5: D0 03        BNE  $85EA
85E7: EE AD 85     INC  $85AD
85EA: C6 6B        DEC  $6B
85EC: D0 BD        BNE  $85AB
85EE: C6 6C        DEC  $6C
85F0: 10 B9        BPL  $85AB
85F2: A2 00        LDX  #$00
85F4: 60           RTS  
