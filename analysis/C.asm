95A0: 00           BRK  
95A1: 47 40        SRE  $40
95A3: 09 11        ORA  #$11
95A5: 47 FF        SRE  $FF
95A7: FF 34 FF     ISB  $FF34,X
95AA: FF FF FF     ISB  $FFFF,X
95AD: FF FF FF     ISB  $FFFF,X
95B0: 10 78        BPL  $962A
95B2: 2F 0F 76     RLA  $760F
95B5: 00           BRK  
95B6: 00           BRK  
95B7: 00           BRK  
95B8: 00           BRK  
95B9: 00           BRK  
95BA: 00           BRK  
95BB: FF FF FC     ISB  $FCFF,X
95BE: FF 98 FF     ISB  $FF98,X
95C1: FF FF FF     ISB  $FFFF,X
95C4: FF FF FF     ISB  $FFFF,X
95C7: FF 36 FF     ISB  $FF36,X
95CA: FF FF FF     ISB  $FFFF,X
95CD: FF FF FF     ISB  $FFFF,X
95D0: FF FF FF     ISB  $FFFF,X
95D3: FF FF FF     ISB  $FFFF,X
95D6: FF FF FF     ISB  $FFFF,X
95D9: 7F FF FF     RRA  $FFFF,X
95DC: FF FF 7F     ISB  $7FFF,X
95DF: 08           PHP  
95E0: FF FF 00     ISB  $00FF,X
95E3: 01 01        ORA  ($01,X)
95E5: 01 00        ORA  ($00,X)
95E7: FF 00 01     ISB  $0100,X
95EA: 01 01        ORA  ($01,X)
95EC: 00           BRK  
95ED: FF FF FF     ISB  $FFFF,X
95F0: 52           JAM  
95F1: 7A           NOP  
95F2: 9A           TXS  
95F3: 9A           TXS  
95F4: 7A           NOP  
95F5: 52           JAM  
95F6: 2A           ROL  A
95F7: 02           JAM  
95F8: 02           JAM  
95F9: 00           BRK  
95FA: 52           JAM  
95FB: 00           BRK  
95FC: 00           BRK  
95FD: 00           BRK  
95FE: 52           JAM  
95FF: 00           BRK  
9600: 00           BRK  
9601: 00           BRK  
9602: 2C 2C 4C     BIT  $4C2C
9605: 9C C4 C4     SHY  $C4C4,X
9608: C4 9C        CPY  $9C
960A: 4C 00 5C     JMP  $5C00
960D: 00           BRK  
960E: 00           BRK  
960F: 00           BRK  
9610: 9C 00 00     SHY  $0000,X
9613: 00           BRK  
9614: 03 0D        SLO  ($0D,X)
9616: 0E 17 06     ASL  $0617
9619: 05 16        ORA  $16
961B: 0C 13 00     NOP  $0013
961E: 04 00        NOP  $00
9620: 00           BRK  
9621: 00           BRK  
9622: 06 00        ASL  $00
9624: 00           BRK  
9625: 00           BRK  
9626: 00           BRK  
9627: 00           BRK  
9628: 00           BRK  
9629: 00           BRK  
962A: 00           BRK  
962B: 00           BRK  
962C: 00           BRK  
962D: 00           BRK  
962E: 1D 15 1C     ORA  $1C15,X
9631: 25 21        AND  $21
9633: 24 00        BIT  $00
9635: 00           BRK  
9636: 00           BRK  
9637: 01 01        ORA  ($01,X)
9639: 02           JAM  
963A: 02           JAM  
963B: 03 00        SLO  ($00,X)
963D: 04 09        NOP  $09
963F: 03 08        SLO  ($08,X)
9641: 02           JAM  
9642: 07 01        SLO  $01
9644: 00           BRK  
9645: 05 00        ORA  $00
9647: 05 00        ORA  $00
9649: 05 00        ORA  $00
964B: 05 BA        ORA  $BA
964D: 00           BRK  
964E: 00           BRK  
964F: 37 00        RLA  $00,X
9651: 00           BRK  
9652: 00           BRK  
9653: 00           BRK  
9654: 00           BRK  
9655: 00           BRK  
9656: 00           BRK  
9657: 00           BRK  
9658: 00           BRK  
9659: 00           BRK  
965A: 00           BRK  
965B: 00           BRK  
965C: 00           BRK  
965D: 00           BRK  
965E: 00           BRK  
965F: F7 00        ISB  $00,X
9661: 00           BRK  
9662: 00           BRK  
9663: 00           BRK  
9664: 00           BRK  
9665: 00           BRK  
9666: 00           BRK  
9667: 00           BRK  
9668: 00           BRK  
9669: 00           BRK  
966A: 00           BRK  
966B: 08           PHP  
966C: 00           BRK  
966D: 00           BRK  
966E: 00           BRK  
966F: 00           BRK  
9670: 00           BRK  
9671: 00           BRK  
9672: 00           BRK  
9673: 00           BRK  
9674: 00           BRK  
9675: 00           BRK  
9676: 00           BRK  
9677: 00           BRK  
9678: 00           BRK  
9679: 00           BRK  
967A: 00           BRK  
967B: 00           BRK  
967C: 00           BRK  
967D: 00           BRK  
967E: 00           BRK  
967F: 7F FF FF     RRA  $FFFF,X
9682: FF FF FF     ISB  $FFFF,X
9685: FF FF FF     ISB  $FFFF,X
9688: FF 3F FF     ISB  $FF3F,X
968B: FF FF FF     ISB  $FFFF,X
968E: FF FF FF     ISB  $FFFF,X
9691: FF FF 7F     ISB  $7FFF,X
9694: FF FF 7F     ISB  $7FFF,X
9697: FF FF FF     ISB  $FFFF,X
969A: FF FF FF     ISB  $FFFF,X
969D: FF FF FF     ISB  $FFFF,X
96A0: FF FF FF     ISB  $FFFF,X
96A3: 37 FF        RLA  $FF,X
96A5: FF FF FF     ISB  $FFFF,X
96A8: 3D FF FF     AND  $FFFF,X
96AB: FF FF FF     ISB  $FFFF,X
96AE: FF FF FF     ISB  $FFFF,X
96B1: FF FF C5     ISB  $C5FF,X
96B4: 1B 15 1A     SLO  $1A15,Y
96B7: 23 21        RLA  ($21,X)
96B9: 22           JAM  
96BA: 03 00        SLO  ($00,X)
96BC: 06 0A        ASL  $0A
96BE: 0F 12 13     SLO  $1312
96C1: 00           BRK  
96C2: 04 0A        NOP  $0A
96C4: 0A           ASL  A
96C5: 06 05        ASL  $05
96C7: 08           PHP  
96C8: 0A           ASL  A
96C9: 0A           ASL  A
96CA: 04 05        NOP  $05
96CC: 0A           ASL  A
96CD: 0A           ASL  A
96CE: 03 07        SLO  ($07,X)
96D0: 0A           ASL  A
96D1: 02           JAM  
96D2: 08           PHP  
96D3: 00           BRK  
96D4: FF FF FF     ISB  $FFFF,X
96D7: FF FF 7F     ISB  $7FFF,X
96DA: FF FF FF     ISB  $FFFF,X
96DD: FF 7F 05     ISB  $057F,X
96E0: 08           PHP  
96E1: 08           PHP  
96E2: 00           BRK  
96E3: 0A           ASL  A
96E4: 0A           ASL  A
96E5: 04 01        NOP  $01
96E7: 02           JAM  
96E8: 0A           ASL  A
96E9: 00           BRK  
96EA: 07 03        SLO  $03
96EC: 0A           ASL  A
96ED: 0A           ASL  A
96EE: 06 0A        ASL  $0A
96F0: 0A           ASL  A
96F1: 0A           ASL  A
96F2: 7F F7 FF     RRA  $FFF7,X
96F5: FF FF 74     ISB  $74FF,X
96F8: FF B2 FF     ISB  $FFB2,X
96FB: FF FF 02     ISB  $02FF,X
96FE: 07 06        SLO  $06
9700: 06 05        ASL  $05
9702: 06 03        ASL  $03
9704: 06 06        ASL  $06
9706: 07 06        SLO  $06
9708: 06 06        ASL  $06
970A: 00           BRK  
970B: 04 06        NOP  $06
970D: 01 03        ORA  ($03,X)
970F: 02           JAM  
9710: 00           BRK  
9711: 00           BRK  
9712: 00           BRK  
9713: 00           BRK  
9714: 00           BRK  
9715: 00           BRK  
9716: 00           BRK  
9717: 00           BRK  
9718: 00           BRK  
9719: 00           BRK  
971A: 00           BRK  
971B: 00           BRK  
971C: 00           BRK  
971D: 00           BRK  
971E: 00           BRK  
971F: 01 FF        ORA  ($FF,X)
9721: 00           BRK  
9722: 00           BRK  
9723: 00           BRK  
9724: FF 00 00     ISB  $0000,X
9727: 00           BRK  
9728: FF 01 00     ISB  $0001,X
972B: FF 01 01     ISB  $0101,X
972E: 00           BRK  
972F: 00           BRK  
9730: 00           BRK  
9731: 00           BRK  
9732: 00           BRK  
9733: 20 08 08     JSR  $0808
9736: 00           BRK  
9737: 00           BRK  
9738: 00           BRK  
9739: 00           BRK  
973A: 00           BRK  
973B: 00           BRK  
973C: 00           BRK  
973D: 00           BRK  
973E: 00           BRK  
973F: FF 00 00     ISB  $0000,X
9742: 00           BRK  
9743: 04 00        NOP  $00
9745: F7 00        ISB  $00,X
9747: 00           BRK  
9748: 10 00        BPL  $974A
974A: 00           BRK  
974B: 00           BRK  
974C: BE 00 00     LDX  $0000,Y
974F: 00           BRK  
9750: 64 00        NOP  $00
9752: 79 31 94     ADC  $9431,Y
9755: B9 C1 00     LDA  $00C1,Y
9758: 00           BRK  
9759: 00           BRK  
975A: 00           BRK  
975B: 00           BRK  
975C: 00           BRK  
975D: FD 2D 2C     SBC  $2C2D,X
9760: 20 24 24     JSR  $2424
9763: 28           PLP  
9764: 28           PLP  
9765: 01 07        ORA  ($07,X)
9767: 07 03        SLO  $03
9769: 07 07        SLO  $07
976B: 01 01        ORA  ($01,X)
976D: 08           PHP  
976E: 19 00 F8     ORA  $F800,Y
9771: 06 06        ASL  $06
9773: 0B 0C        ANC  #$0C
