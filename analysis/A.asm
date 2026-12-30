95A0: 00           BRK  
95A1: 47 40        SRE  $40
95A3: 09 11        ORA  #$11
95A5: 47 37        SRE  $37
95A7: 00           BRK  
95A8: 00           BRK  
95A9: 34 FF        NOP  $FF,X
95AB: 00           BRK  
95AC: 8A           TXA  
95AD: B0 53        BCS  $9602
95AF: 00           BRK  
95B0: 00           BRK  
95B1: 00           BRK  
95B2: 12           JAM  
95B3: 53 30        SRE  ($30),Y
95B5: 02           JAM  
95B6: 97 10        SAX  $10,Y
95B8: 80 00        NOP  #$00
95BA: FF F4 10     ISB  $10F4,X
95BD: 24 00        BIT  $00
95BF: F8           SED  
95C0: 37 34        RLA  $34,X
95C2: 00           BRK  
95C3: 25 00        AND  $00
95C5: 00           BRK  
95C6: 00           BRK  
95C7: 00           BRK  
95C8: 00           BRK  
95C9: 00           BRK  
95CA: FF 00 37     ISB  $3700,X
95CD: 90 00        BCC  $95CF
95CF: 80 24        NOP  #$24
95D1: 20 02 00     JSR  $0002
95D4: 37 00        RLA  $00,X
95D6: 00           BRK  
95D7: 37 64        RLA  $64,X
95D9: 00           BRK  
95DA: FF 00 00     ISB  $0000,X
95DD: 80 00        NOP  #$00
95DF: 41 FF        EOR  ($FF,X)
95E1: FF 00 01     ISB  $0100,X
95E4: 01 01        ORA  ($01,X)
95E6: 00           BRK  
95E7: FF 00 01     ISB  $0100,X
95EA: 01 01        ORA  ($01,X)
95EC: 00           BRK  
95ED: FF FF FF     ISB  $FFFF,X
95F0: 32           JAM  
95F1: 7A           NOP  
95F2: 9A           TXS  
95F3: 7A           NOP  
95F4: 32           JAM  
95F5: 02           JAM  
95F6: 02           JAM  
95F7: 02           JAM  
95F8: 00           BRK  
95F9: 00           BRK  
95FA: 42           JAM  
95FB: 00           BRK  
95FC: 00           BRK  
95FD: 00           BRK  
95FE: 7A           NOP  
95FF: 00           BRK  
9600: 00           BRK  
9601: 00           BRK  
9602: 2C 2C 7C     BIT  $7C2C
9605: C4 C4        CPY  $C4
9607: B4 7C        LDY  $7C,X
9609: 44 00        NOP  $00
960B: 00           BRK  
960C: 7C 00 00     NOP  $0000,X
960F: 00           BRK  
9610: 7C 00 00     NOP  $0000,X
9613: 00           BRK  
9614: 17 02        SLO  $02,X
9616: 0C 0D 14     NOP  $140D
9619: 0E 04 03     ASL  $0304
961C: 00           BRK  
961D: 00           BRK  
961E: 01 00        ORA  ($00,X)
9620: 00           BRK  
9621: 00           BRK  
9622: 00           BRK  
9623: 00           BRK  
9624: 00           BRK  
9625: 00           BRK  
9626: BD FF FF     LDA  $FFFF,X
9629: FC FC FF     NOP  $FFFC,X
962C: 3C FC 1D     NOP  $1DFC,X
962F: 15 1C        ORA  $1C,X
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
964B: 05 00        ORA  $00
964D: 00           BRK  
964E: 01 02        ORA  ($02,X)
9650: 04 00        NOP  $00
9652: 01 02        ORA  ($02,X)
9654: 02           JAM  
9655: FF FF BF     ISB  $BFFF,X
9658: DF FF FE     DCP  $FEFF,X
965B: FF FF FF     ISB  $FFFF,X
965E: F7 7F        ISB  $7F,X
9660: FD BE 7F     SBC  $7FBE,X
9663: FF FF FE     ISB  $FEFF,X
9666: 01 02        ORA  ($02,X)
9668: 03 04        SLO  ($04,X)
966A: 09 05        ORA  #$05
966C: 00           BRK  
966D: 05 05        ORA  $05
966F: FF FF BF     ISB  $BFFF,X
9672: FF FF 3F     ISB  $3FFF,X
9675: FF 7F FF     ISB  $FF7F,X
9678: FF FF FF     ISB  $FFFF,X
967B: FF 7E FF     ISB  $FF7E,X
967E: FF FF 00     ISB  $00FF,X
9681: 00           BRK  
9682: 00           BRK  
9683: 00           BRK  
9684: 00           BRK  
9685: 00           BRK  
9686: 00           BRK  
9687: 00           BRK  
9688: 00           BRK  
9689: 00           BRK  
968A: 00           BRK  
968B: 00           BRK  
968C: 00           BRK  
968D: 08           PHP  
968E: 00           BRK  
968F: 00           BRK  
9690: 94 00        STY  $00,X
9692: 10 12        BPL  $96A6
9694: 00           BRK  
9695: 00           BRK  
9696: 00           BRK  
9697: 01 00        ORA  ($00,X)
9699: 00           BRK  
969A: 00           BRK  
969B: 01 02        ORA  ($02,X)
969D: 03 04        SLO  ($04,X)
969F: 05 06        ORA  $06
96A1: 07 08        SLO  $08
96A3: 40           RTI  
96A4: 00           BRK  
96A5: 82 37        NOP  #$37
96A7: 00           BRK  
96A8: 00           BRK  
96A9: 34 00        NOP  $00,X
96AB: 00           BRK  
96AC: 0A           ASL  A
96AD: B0 53        BCS  $9702
96AF: 00           BRK  
96B0: 00           BRK  
96B1: 00           BRK  
96B2: 12           JAM  
96B3: 53 1B        SRE  ($1B),Y
96B5: 15 1A        ORA  $1A,X
96B7: 23 21        RLA  ($21,X)
96B9: 22           JAM  
96BA: 01 00        ORA  ($00,X)
96BC: 0A           ASL  A
96BD: 0C 10 11     NOP  $1110
96C0: 11 0A        ORA  ($0A),Y
96C2: 0A           ASL  A
96C3: 0A           ASL  A
96C4: 0A           ASL  A
96C5: 0A           ASL  A
96C6: 02           JAM  
96C7: 03 01        SLO  ($01,X)
96C9: 03 01        SLO  ($01,X)
96CB: 00           BRK  
96CC: 04 0A        NOP  $0A
96CE: 0A           ASL  A
96CF: 07 05        SLO  $05
96D1: 04 00        NOP  $00
96D3: 0B 0A        ANC  #$0A
96D5: 0A           ASL  A
96D6: 0B 02        ANC  #$02
96D8: 00           BRK  
96D9: 04 0A        NOP  $0A
96DB: 0B 0A        ANC  #$0A
96DD: 01 00        ORA  ($00,X)
96DF: 00           BRK  
96E0: 07 06        SLO  $06
96E2: 05 04        ORA  $04
96E4: 0A           ASL  A
96E5: 0A           ASL  A
96E6: 0A           ASL  A
96E7: 01 03        ORA  ($03,X)
96E9: 04 00        NOP  $00
96EB: 01 03        ORA  ($03,X)
96ED: 0A           ASL  A
96EE: 0A           ASL  A
96EF: 0A           ASL  A
96F0: 0A           ASL  A
96F1: 0A           ASL  A
96F2: 01 02        ORA  ($02,X)
96F4: 02           JAM  
96F5: 00           BRK  
96F6: 02           JAM  
96F7: 0A           ASL  A
96F8: 03 03        SLO  ($03,X)
96FA: 0B 0B        ANC  #$0B
96FC: 78           SEI  
96FD: 00           BRK  
96FE: 00           BRK  
96FF: 00           BRK  
9700: 00           BRK  
9701: 00           BRK  
9702: 00           BRK  
9703: 06 02        ASL  $02
9705: 06 02        ASL  $02
9707: 02           JAM  
9708: 06 00        ASL  $00
970A: 00           BRK  
970B: 04 04        NOP  $04
970D: 05 03        ORA  $03
970F: 05 00        ORA  $00
9711: 00           BRK  
9712: 05 07        ORA  $07
9714: 03 06        SLO  ($06,X)
9716: 00           BRK  
9717: 05 00        ORA  $00
9719: 01 FF        ORA  ($FF,X)
971B: 00           BRK  
971C: 00           BRK  
971D: 00           BRK  
971E: 00           BRK  
971F: 00           BRK  
9720: FF FF FF     ISB  $FFFF,X
9723: 00           BRK  
9724: 00           BRK  
9725: 00           BRK  
9726: 00           BRK  
9727: 00           BRK  
9728: 00           BRK  
9729: 00           BRK  
972A: 00           BRK  
972B: FF FF 00     ISB  $00FF,X
972E: 00           BRK  
972F: 00           BRK  
9730: 00           BRK  
9731: 00           BRK  
9732: 00           BRK  
9733: FF 00 00     ISB  $0000,X
9736: 00           BRK  
9737: FF FC 29     ISB  $29FC,X
973A: 02           JAM  
973B: 7F 7F 29     RRA  $297F,X
973E: 02           JAM  
973F: 7F 7F 29     RRA  $297F,X
9742: 02           JAM  
9743: 29 02        AND  #$02
9745: 7F 7F 7F     RRA  $7F7F,X
9748: 7F 7F 7F     RRA  $7F7F,X
974B: 7F 7F 00     RRA  $007F,X
974E: 00           BRK  
974F: 00           BRK  
9750: 64 00        NOP  $00
9752: 79 31 64     ADC  $6431,Y
9755: 09 A1        ORA  #$A1
9757: 00           BRK  
9758: 00           BRK  
9759: 72           JAM  
975A: A2 B2        LDX  #$B2
975C: A2 FD        LDX  #$FD
975E: 2D 2C 20     AND  $202C
9761: 24 24        BIT  $24
9763: 28           PLP  
9764: 28           PLP  
9765: 01 07        ORA  ($07,X)
9767: 07 03        SLO  $03
9769: 07 07        SLO  $07
976B: 01 01        ORA  ($01,X)
976D: 18           CLC  
976E: D9 00 F8     CMP  $F800,Y
9771: 06 06        ASL  $06
9773: 0B 0C        ANC  #$0C
