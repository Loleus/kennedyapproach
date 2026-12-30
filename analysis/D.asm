95A0: 00           BRK  
95A1: 47 40        SRE  $40
95A3: 09 11        ORA  #$11
95A5: 47 FE        SRE  $FE
95A7: 00           BRK  
95A8: FF FF FF     ISB  $FFFF,X
95AB: FF BE FF     ISB  $FFBE,X
95AE: CB 7F        SBX  #$7F
95B0: 78           SEI  
95B1: 78           SEI  
95B2: 40           RTI  
95B3: 07 07        SLO  $07
95B5: 01 00        ORA  ($00,X)
95B7: FF FE FF     ISB  $FFFE,X
95BA: FF FF FF     ISB  $FFFF,X
95BD: FF 08 FF     ISB  $FF08,X
95C0: FF 08 00     ISB  $0008,X
95C3: FF FF FF     ISB  $FFFF,X
95C6: 00           BRK  
95C7: FF F7 FF     ISB  $FFF7,X
95CA: 00           BRK  
95CB: FF FF FF     ISB  $FFFF,X
95CE: FF 00 01     ISB  $0100,X
95D1: 88           DEY  
95D2: FF 40 FF     ISB  $FF40,X
95D5: 00           BRK  
95D6: FD FF FF     SBC  $FFFF,X
95D9: FF FF FF     ISB  $FFFF,X
95DC: 00           BRK  
95DD: FC 00 00     NOP  $0000,X
95E0: FF FF 00     ISB  $00FF,X
95E3: 01 01        ORA  ($01,X)
95E5: 01 00        ORA  ($00,X)
95E7: FF 00 01     ISB  $0100,X
95EA: 01 01        ORA  ($01,X)
95EC: 00           BRK  
95ED: FF FF FF     ISB  $FFFF,X
95F0: 1A           NOP  
95F1: 9A           TXS  
95F2: 9A           TXS  
95F3: 9A           TXS  
95F4: 72           JAM  
95F5: 52           JAM  
95F6: 02           JAM  
95F7: 02           JAM  
95F8: 02           JAM  
95F9: 00           BRK  
95FA: 2A           ROL  A
95FB: 72           JAM  
95FC: 00           BRK  
95FD: 00           BRK  
95FE: 7A           NOP  
95FF: 72           JAM  
9600: 00           BRK  
9601: 00           BRK  
9602: 2C 44 64     BIT  $6444
9605: A4 C4        LDY  $C4
9607: C4 84        CPY  $84
9609: 64 44        NOP  $44
960B: 00           BRK  
960C: 64 8C        NOP  $8C
960E: 00           BRK  
960F: 00           BRK  
9610: 64 A4        NOP  $A4
9612: 00           BRK  
9613: 00           BRK  
9614: 03 0E        SLO  ($0E,X)
9616: 10 02        BPL  $961A
9618: 0D 01 06     ORA  $0601
961B: 0C 13 00     NOP  $0013
961E: 04 17        NOP  $17
9620: 00           BRK  
9621: 00           BRK  
9622: 00           BRK  
9623: 06 00        ASL  $00
9625: 00           BRK  
9626: 76 FF        ROR  $FF,X
9628: 7F 03 2F     RRA  $2F03,X
962B: 02           JAM  
962C: 01 01        ORA  ($01,X)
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
964B: 05 F7        ORA  $F7
964D: 77 00        RRA  $00,X
964F: 17 00        SLO  $00,X
9651: 00           BRK  
9652: 00           BRK  
9653: 00           BRK  
9654: 00           BRK  
9655: 00           BRK  
9656: BD 00 00     LDA  $0000,X
9659: BC 00 00     LDY  $0000,X
965C: 00           BRK  
965D: 00           BRK  
965E: 4D FF 00     EOR  $00FF
9661: FF 00 7F     ISB  $7F00,X
9664: 75 FF        ADC  $FF,X
9666: 02           JAM  
9667: BC 00 FF     LDY  $FF00,X
966A: 00           BRK  
966B: 00           BRK  
966C: 00           BRK  
966D: 00           BRK  
966E: F7 3C        ISB  $3C,X
9670: 02           JAM  
9671: 00           BRK  
9672: 00           BRK  
9673: FF 80 01     ISB  $0180,X
9676: BF 00 00     LAX  $0000,Y
9679: 00           BRK  
967A: 00           BRK  
967B: 00           BRK  
967C: 01 01        ORA  ($01,X)
967E: 00           BRK  
967F: BF FE 27     LAX  $27FE,Y
9682: 08           PHP  
9683: 00           BRK  
9684: 00           BRK  
9685: 02           JAM  
9686: FF FF FF     ISB  $FFFF,X
9689: FF 44 00     ISB  $0044,X
968C: FF B8 00     ISB  $00B8,X
968F: 8A           TXA  
9690: FF C9 FF     ISB  $FFC9,X
9693: FF FF FF     ISB  $FFFF,X
9696: FF FF FF     ISB  $FFFF,X
9699: FF FF FF     ISB  $FFFF,X
969C: FF FF FF     ISB  $FFFF,X
969F: 40           RTI  
96A0: FF FF FF     ISB  $FFFF,X
96A3: FF 00 BF     ISB  $BF00,X
96A6: FE 00 FF     INC  $FF00,X
96A9: FF FF FF     ISB  $FFFF,X
96AC: BE FF CB     LDX  $CBFF,Y
96AF: 7F FF F7     RRA  $F7FF,X
96B2: FF FF 1B     ISB  $1BFF,X
96B5: 15 1A        ORA  $1A,X
96B7: 23 21        RLA  ($21,X)
96B9: 22           JAM  
96BA: 04 01        NOP  $01
96BC: 06 0C        ASL  $0C
96BE: 11 13        ORA  ($13),Y
96C0: 15 0A        ORA  $0A,X
96C2: 0A           ASL  A
96C3: 0B 04        ANC  #$04
96C5: 05 02        ORA  $02
96C7: 0A           ASL  A
96C8: 0A           ASL  A
96C9: 0A           ASL  A
96CA: 0B 03        ANC  #$03
96CC: 01 0A        ORA  ($0A,X)
96CE: 0A           ASL  A
96CF: 0B 0B        ANC  #$0B
96D1: 0B 0A        ANC  #$0A
96D3: 0B 0A        ANC  #$0A
96D5: 03 FD        SLO  ($FD,X)
96D7: FF FF FF     ISB  $FFFF,X
96DA: FF FF 00     ISB  $00FF,X
96DD: FC 00 06     NOP  $0600,X
96E0: 07 00        SLO  $00
96E2: 0B 0B        ANC  #$0B
96E4: 0A           ASL  A
96E5: 08           PHP  
96E6: 00           BRK  
96E7: 0A           ASL  A
96E8: 01 0B        ORA  ($0B,X)
96EA: 0A           ASL  A
96EB: 01 02        ORA  ($02,X)
96ED: 05 06        ORA  $06
96EF: 0B 04        ANC  #$04
96F1: 0A           ASL  A
96F2: 0B 0A        ANC  #$0A
96F4: FF F7 FF     ISB  $FFF7,X
96F7: FF 4F FF     ISB  $FF4F,X
96FA: FF 00 FE     ISB  $FE00,X
96FD: 00           BRK  
96FE: 00           BRK  
96FF: 06 06        ASL  $06
9701: 05 00        ORA  $00
9703: 00           BRK  
9704: 00           BRK  
9705: 00           BRK  
9706: 06 00        ASL  $00
9708: 01 00        ORA  ($00,X)
970A: 00           BRK  
970B: 06 06        ASL  $06
970D: 06 00        ASL  $00
970F: 06 00        ASL  $00
9711: 07 00        SLO  $00
9713: EF 00 FF     ISB  $FF00
9716: FF 00 BA     ISB  $BA00,X
9719: 43 21        SRE  ($21,X)
971B: 00           BRK  
971C: 00           BRK  
971D: 00           BRK  
971E: 01 01        ORA  ($01,X)
9720: FF 00 00     ISB  $0000,X
9723: 00           BRK  
9724: 00           BRK  
9725: 01 FF        ORA  ($FF,X)
9727: 00           BRK  
9728: 00           BRK  
9729: 00           BRK  
972A: 00           BRK  
972B: 00           BRK  
972C: 00           BRK  
972D: 00           BRK  
972E: 00           BRK  
972F: 01 00        ORA  ($00,X)
9731: 00           BRK  
9732: 00           BRK  
9733: FF 00 00     ISB  $0000,X
9736: 40           RTI  
9737: 00           BRK  
9738: 00           BRK  
9739: 00           BRK  
973A: BF F5 00     LAX  $00F5,Y
973D: 02           JAM  
973E: 02           JAM  
973F: 75 36        ADC  $36,X
9741: 23 07        RLA  ($07,X)
9743: F7 FB        ISB  $FB,X
9745: 7F 0D FF     RRA  $FF0D,X
9748: 8B 33        ANE  #$33
974A: 1F BF F7     SLO  $F7BF,X
974D: 00           BRK  
974E: 00           BRK  
974F: 00           BRK  
9750: 64 00        NOP  $00
9752: 79 41 D1     ADC  $D141,Y
9755: 09 89        ORA  #$89
9757: F9 C9 42     SBC  $42C9,Y
975A: 8A           TXA  
975B: 82 8A        NOP  #$8A
975D: FD 2D 2C     SBC  $2C2D,X
9760: 20 24 24     JSR  $2424
9763: 28           PLP  
9764: 28           PLP  
9765: 01 07        ORA  ($07,X)
9767: 07 03        SLO  $03
9769: 07 07        SLO  $07
976B: 01 01        ORA  ($01,X)
976D: 10 F9        BPL  $9768
976F: 00           BRK  
9770: F8           SED  
9771: 06 06        ASL  $06
9773: 0B 0C        ANC  #$0C
