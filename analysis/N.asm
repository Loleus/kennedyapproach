C000: FE FF 00     INC  $00FF,X
C003: FF           ???  
C004: FF           ???  
C005: 04           ???  
C006: FF           ???  
C007: F7           ???  
C008: 7F           ???  
C009: 94 41        STY  $41,X
C00B: FF           ???  
C00C: FF           ???  
C00D: FF           ???  
C00E: 4B           ???  
C00F: FF           ???  
C010: E3           ???  
C011: B6 08        LDX  $08,Y
C013: 32           ???  
C014: BA           TSX  
C015: 00           BRK  
C016: B8           CLV  
C017: FF           ???  
C018: 00           BRK  
C019: FF           ???  
C01A: 00           BRK  
C01B: FF           ???  
C01C: 00           BRK  
C01D: 00           BRK  
C01E: FF           ???  
C01F: FF           ???  
C020: 00           BRK  
C021: 00           BRK  
C022: 00           BRK  
C023: FF           ???  
C024: 00           BRK  
C025: 02           ???  
C026: 45 FF        EOR  $FF
C028: FF           ???  
C029: 2F           ???  
C02A: 00           BRK  
C02B: 00           BRK  
C02C: 00           BRK  
C02D: D2           ???  
C02E: 00           BRK  
C02F: BF           ???  
C030: 40           RTI  
C031: 09 00        ORA  #$00
C033: 00           BRK  
C034: 00           BRK  
C035: 00           BRK  
C036: 00           BRK  
C037: 3C           ???  
C038: 00           BRK  
C039: FF           ???  
C03A: 00           BRK  
C03B: 00           BRK  
C03C: 00           BRK  
C03D: FF           ???  
C03E: 3E F7 00     ROL  $00F7,X
C041: FD 00 FF     SBC  $FF00,X
C044: 18           CLC  
C045: F7           ???  
C046: 00           BRK  
C047: FF           ???  
C048: F5 F7        SBC  $F7,X
C04A: 00           BRK  
C04B: FD FF 01     SBC  $01FF,X
C04E: FF           ???  
C04F: FF           ???  
C050: FF           ???  
C051: FF           ???  
C052: 00           BRK  
C053: F5 00        SBC  $00,X
C055: 00           BRK  
C056: 10 FF        BPL  $C057
C058: FF           ???  
C059: FF           ???  
C05A: 00           BRK  
C05B: FF           ???  
C05C: 00           BRK  
C05D: FF           ???  
C05E: FF           ???  
C05F: FF           ???  
C060: 00           BRK  
C061: 00           BRK  
C062: 00           BRK  
C063: 00           BRK  
C064: 00           BRK  
C065: 00           BRK  
C066: 00           BRK  
C067: 04           ???  
C068: 00           BRK  
C069: 00           BRK  
C06A: 00           BRK  
C06B: FF           ???  
C06C: 00           BRK  
C06D: 7F           ???  
C06E: F7           ???  
C06F: 7F           ???  
C070: 00           BRK  
C071: 00           BRK  
C072: 00           BRK  
C073: 00           BRK  
C074: 00           BRK  
C075: 00           BRK  
C076: 00           BRK  
C077: 04           ???  
C078: 00           BRK  
C079: FF           ???  
C07A: 00           BRK  
C07B: BE 00 00     LDX  $0000,Y
C07E: FF           ???  
C07F: 16 4C        ASL  $4C,X
C081: CF           ???  
C082: C4 48        CPY  $48
C084: AD 00 C0     LDA  $C000
C087: 4A           LSR  
C088: 8D 18 D4     STA  $D418
C08B: CD 0D DD     CMP  $DD0D
C08E: C6 AD        DEC  $AD
C090: F0 05        BEQ  $C097
C092: EE 85 C0     INC  $C085
C095: 68           PLA  
C096: 40           RTI  
C097: A9 A4        LDA  #$A4
C099: 8D FA FF     STA  $FFFA
C09C: AD 85 C0     LDA  $C085
C09F: 8D A6 C0     STA  $C0A6
C0A2: 68           PLA  
C0A3: 40           RTI  
C0A4: 48           PHA  
C0A5: AD 00 C0     LDA  $C000
C0A8: 4A           LSR  
C0A9: 8D 18 D4     STA  $D418
C0AC: CD 0D DD     CMP  $DD0D
C0AF: C6 AE        DEC  $AE
C0B1: F0 05        BEQ  $C0B8
C0B3: CE A6 C0     DEC  $C0A6
C0B6: 68           PLA  
C0B7: 40           RTI  
C0B8: A5 AF        LDA  $AF
C0BA: F0 36        BEQ  $C0F2
C0BC: A9 C3        LDA  #$C3
C0BE: 8D FA FF     STA  $FFFA
C0C1: 68           PLA  
C0C2: 40           RTI  
C0C3: 48           PHA  
C0C4: EA           NOP  
C0C5: A9 0E        LDA  #$0E
C0C7: 4A           LSR  
C0C8: 8D 18 D4     STA  $D418
C0CB: CD 0D DD     CMP  $DD0D
C0CE: C6 AF        DEC  $AF
C0D0: F0 20        BEQ  $C0F2
C0D2: A9 D9        LDA  #$D9
C0D4: 8D FA FF     STA  $FFFA
C0D7: 68           PLA  
C0D8: 40           RTI  
C0D9: CD 0D DD     CMP  $DD0D
C0DC: C6 AF        DEC  $AF
C0DE: F0 11        BEQ  $C0F1
C0E0: 40           RTI  
C0E1: 48           PHA  
C0E2: A9 90        LDA  #$90
C0E4: 8D 0F DD     STA  $DD0F
C0E7: A9 07        LDA  #$07
C0E9: 8D 18 D4     STA  $D418
C0EC: CD 0D DD     CMP  $DD0D
C0EF: 68           PLA  
C0F0: 40           RTI  
C0F1: 48           PHA  
C0F2: AD 74 C5     LDA  $C574
C0F5: 8D FA FF     STA  $FFFA
C0F8: AD 75 C5     LDA  $C575
C0FB: 8D 85 C0     STA  $C085
C0FE: AD 76 C5     LDA  $C576
C101: 85 AD        STA  $AD
C103: 85 AE        STA  $AE
C105: AD 77 C5     LDA  $C577
C108: 85 AF        STA  $AF
C10A: D8           CLD  
C10B: EE 7A C5     INC  $C57A
C10E: F0 03        BEQ  $C113
C110: 4C 3A C1     JMP  $C13A
C113: 8A           TXA  
C114: 48           PHA  
C115: 98           TYA  
C116: 48           PHA  
C117: 20 20 C1     JSR  $C120
C11A: 68           PLA  
C11B: A8           TAY  
C11C: 68           PLA  
C11D: AA           TAX  
C11E: 68           PLA  
C11F: 40           RTI  
C120: EE 78 C5     INC  $C578
C123: D0 03        BNE  $C128
C125: 20 BF C1     JSR  $C1BF
C128: AD 79 C5     LDA  $C579
C12B: 8D 7A C5     STA  $C57A
C12E: AD 75 C5     LDA  $C575
C131: 29 40        AND  #$40
C133: 49 40        EOR  #$40
C135: AA           TAX  
C136: 18           CLC  
C137: 4C 7E C1     JMP  $C17E
C13A: 68           PLA  
C13B: 40           RTI  
C13C: 8A           TXA  
C13D: 48           PHA  
C13E: 98           TYA  
C13F: 48           PHA  
C140: AD 7D C5     LDA  $C57D
C143: CD 75 C5     CMP  $C575
C146: F0 03        BEQ  $C14B
C148: 20 23 C4     JSR  $C423
C14B: 20 1F C3     JSR  $C31F
C14E: 68           PLA  
C14F: A8           TAY  
C150: 68           PLA  
C151: AA           TAX  
C152: 68           PLA  
C153: 40           RTI  
C154: AD 76 C5     LDA  $C576
C157: C9 10        CMP  #$10
C159: F0 13        BEQ  $C16E
C15B: 38           SEC  
C15C: ED 7C C5     SBC  $C57C
C15F: 8D 76 C5     STA  $C576
C162: AD 75 C5     LDA  $C575
C165: 18           CLC  
C166: 6D 7C C5     ADC  $C57C
C169: 8D 75 C5     STA  $C575
C16C: 68           PLA  
C16D: 40           RTI  
C16E: AD 75 C5     LDA  $C575
C171: 29 40        AND  #$40
C173: 8D 75 C5     STA  $C575
C176: AD 7B C5     LDA  $C57B
C179: 8D 76 C5     STA  $C576
C17C: 68           PLA  
C17D: 40           RTI  
C17E: A9 E1        LDA  #$E1
C180: 8D 74 C5     STA  $C574
C183: 60           RTS  
C184: A9 C3        LDA  #$C3
C186: 8D 74 C5     STA  $C574
C189: A9 80        LDA  #$80
C18B: 8D 77 C5     STA  $C577
C18E: 60           RTS  
C18F: 4C 99 C3     JMP  $C399
C192: 4C 09 C4     JMP  $C409
C195: 20 6A C2     JSR  $C26A
C198: 4C 9E C1     JMP  $C19E
C19B: 20 E7 C2     JSR  $C2E7
C19E: AD C0 C1     LDA  $C1C0
C1A1: 29 10        AND  #$10
C1A3: F0 11        BEQ  $C1B6
C1A5: AD C0 C1     LDA  $C1C0
C1A8: 49 10        EOR  #$10
C1AA: 8D C0 C1     STA  $C1C0
C1AD: AD 7D C5     LDA  $C57D
C1B0: 8D 75 C5     STA  $C575
C1B3: 4C B9 C1     JMP  $C1B9
C1B6: 20 23 C4     JSR  $C423
C1B9: 20 1F C3     JSR  $C31F
C1BC: 4C 55 C4     JMP  $C455
C1BF: A9 00        LDA  #$00
C1C1: 29 20        AND  #$20
C1C3: F0 06        BEQ  $C1CB
C1C5: A9 7E        LDA  #$7E
C1C7: 8D 38 C1     STA  $C138
C1CA: 60           RTS  
C1CB: A0 00        LDY  #$00
C1CD: B1 A5        LDA  ($A5),Y
C1CF: 8D C0 C1     STA  $C1C0
C1D2: 09 F0        ORA  #$F0
C1D4: 8D 79 C5     STA  $C579
C1D7: C8           INY  
C1D8: B1 A5        LDA  ($A5),Y
C1DA: 4A           LSR  
C1DB: 4A           LSR  
C1DC: 4A           LSR  
C1DD: 09 E0        ORA  #$E0
C1DF: 8D 78 C5     STA  $C578
C1E2: B0 70        BCS  $C254
C1E4: C8           INY  
C1E5: B1 A5        LDA  ($A5),Y
C1E7: 6D 6C C5     ADC  $C56C
C1EA: 85 A9        STA  $A9
C1EC: C8           INY  
C1ED: B1 A5        LDA  ($A5),Y
C1EF: 6D 6D C5     ADC  $C56D
C1F2: 85 AA        STA  $AA
C1F4: A9 83        LDA  #$83
C1F6: 8D 74 C5     STA  $C574
C1F9: A0 01        LDY  #$01
C1FB: B1 A5        LDA  ($A5),Y
C1FD: 29 03        AND  #$03
C1FF: AA           TAX  
C200: C9 02        CMP  #$02
C202: 10 29        BPL  $C22D
C204: A0 00        LDY  #$00
C206: B1 A5        LDA  ($A5),Y
C208: 29 40        AND  #$40
C20A: D0 02        BNE  $C20E
C20C: A9 20        LDA  #$20
C20E: 8D 7B C5     STA  $C57B
C211: 4A           LSR  
C212: 4A           LSR  
C213: 4A           LSR  
C214: 8D 7C C5     STA  $C57C
C217: A9 54        LDA  #$54
C219: 8D 11 C1     STA  $C111
C21C: 8C 77 C5     STY  $C577
C21F: 8A           TXA  
C220: 4A           LSR  
C221: A9 8F        LDA  #$8F
C223: B0 02        BCS  $C227
C225: A9 92        LDA  #$92
C227: 8D 38 C1     STA  $C138
C22A: 4C 5E C2     JMP  $C25E
C22D: A0 00        LDY  #$00
C22F: B1 A5        LDA  ($A5),Y
C231: 2A           ROL  
C232: 2A           ROL  
C233: 2A           ROL  
C234: 29 03        AND  #$03
C236: A8           TAY  
C237: B9 50 C2     LDA  $C250,Y
C23A: 8D 76 C5     STA  $C576
C23D: A9 3C        LDA  #$3C
C23F: 8D 11 C1     STA  $C111
C242: 8A           TXA  
C243: 4A           LSR  
C244: A9 95        LDA  #$95
C246: B0 02        BCS  $C24A
C248: A9 9B        LDA  #$9B
C24A: 8D 38 C1     STA  $C138
C24D: 4C 5E C2     JMP  $C25E
C250: 08           PHP  
C251: 10 18        BPL  $C26B
C253: 20 A9 3A     JSR  $3AA9
C256: 8D 11 C1     STA  $C111
C259: A9 84        LDA  #$84
C25B: 8D 38 C1     STA  $C138
C25E: A5 A5        LDA  $A5
C260: 18           CLC  
C261: 69 04        ADC  #$04
C263: 85 A5        STA  $A5
C265: 90 02        BCC  $C269
C267: E6 A6        INC  $A6
C269: 60           RTS  
C26A: 6D 76 C5     ADC  $C576
C26D: 8D D7 C2     STA  $C2D7
C270: 8E 7D C5     STX  $C57D
C273: A0 00        LDY  #$00
C275: B1 A9        LDA  ($A9),Y
C277: 8D A5 C2     STA  $C2A5
C27A: 29 03        AND  #$03
C27C: 0A           ASL  
C27D: 0A           ASL  
C27E: 18           CLC  
C27F: 69 D7        ADC  #$D7
C281: 85 AB        STA  $AB
C283: AD A5 C2     LDA  $C2A5
C286: 4A           LSR  
C287: 4A           LSR  
C288: 29 03        AND  #$03
C28A: A8           TAY  
C28B: B1 AB        LDA  ($AB),Y
C28D: 9D 00 C0     STA  $C000,X
C290: E8           INX  
C291: 4C AD C2     JMP  $C2AD
C294: A0 00        LDY  #$00
C296: B1 A9        LDA  ($A9),Y
C298: 8D A5 C2     STA  $C2A5
C29B: 29 03        AND  #$03
C29D: A8           TAY  
C29E: B1 AB        LDA  ($AB),Y
C2A0: 9D 00 C0     STA  $C000,X
C2A3: E8           INX  
C2A4: A9 00        LDA  #$00
C2A6: 4A           LSR  
C2A7: 4A           LSR  
C2A8: 29 03        AND  #$03
C2AA: A8           TAY  
C2AB: B1 AB        LDA  ($AB),Y
C2AD: 9D 00 C0     STA  $C000,X
C2B0: E8           INX  
C2B1: AD A5 C2     LDA  $C2A5
C2B4: 4A           LSR  
C2B5: 4A           LSR  
C2B6: 4A           LSR  
C2B7: 4A           LSR  
C2B8: 29 03        AND  #$03
C2BA: A8           TAY  
C2BB: B1 AB        LDA  ($AB),Y
C2BD: 9D 00 C0     STA  $C000,X
C2C0: E8           INX  
C2C1: AD A5 C2     LDA  $C2A5
C2C4: 2A           ROL  
C2C5: 2A           ROL  
C2C6: 2A           ROL  
C2C7: 29 03        AND  #$03
C2C9: A8           TAY  
C2CA: B1 AB        LDA  ($AB),Y
C2CC: 9D 00 C0     STA  $C000,X
C2CF: E8           INX  
C2D0: E6 A9        INC  $A9
C2D2: D0 02        BNE  $C2D6
C2D4: E6 AA        INC  $AA
C2D6: E0 00        CPX  #$00
C2D8: 90 BA        BCC  $C294
C2DA: 60           RTS  
C2DB: 0C           ???  
C2DC: 0E 10 12     ASL  $1210
C2DF: 08           PHP  
C2E0: 0C           ???  
C2E1: 10 14        BPL  $C2F7
C2E3: 02           ???  
C2E4: 0A           ASL  
C2E5: 12           ???  
C2E6: 1A           ???  
C2E7: 6D 76 C5     ADC  $C576
C2EA: 8D 1B C3     STA  $C31B
C2ED: 8E 7D C5     STX  $C57D
C2F0: A0 00        LDY  #$00
C2F2: B1 A9        LDA  ($A9),Y
C2F4: 4A           LSR  
C2F5: 4A           LSR  
C2F6: 4A           LSR  
C2F7: 29 1E        AND  #$1E
C2F9: 9D 00 C0     STA  $C000,X
C2FC: E8           INX  
C2FD: 4C 10 C3     JMP  $C310
C300: B1 A9        LDA  ($A9),Y
C302: 0A           ASL  
C303: 29 1E        AND  #$1E
C305: 9D 00 C0     STA  $C000,X
C308: E8           INX  
C309: B1 A9        LDA  ($A9),Y
C30B: 4A           LSR  
C30C: 4A           LSR  
C30D: 4A           LSR  
C30E: 29 1E        AND  #$1E
C310: 9D 00 C0     STA  $C000,X
C313: E8           INX  
C314: E6 A9        INC  $A9
C316: D0 02        BNE  $C31A
C318: E6 AA        INC  $AA
C31A: E0 00        CPX  #$00
C31C: 90 E2        BCC  $C300
C31E: 60           RTS  
C31F: EE 7E C5     INC  $C57E
C322: F0 24        BEQ  $C348
C324: AD 7F C5     LDA  $C57F
C327: 18           CLC  
C328: 30 08        BMI  $C332
C32A: 6D 70 C5     ADC  $C570
C32D: B0 08        BCS  $C337
C32F: 4C 3A C3     JMP  $C33A
C332: 6D 70 C5     ADC  $C570
C335: B0 03        BCS  $C33A
C337: AD 70 C5     LDA  $C570
C33A: 8D 70 C5     STA  $C570
C33D: 4A           LSR  
C33E: C9 02        CMP  #$02
C340: B0 02        BCS  $C344
C342: A9 02        LDA  #$02
C344: 8D 77 C5     STA  $C577
C347: 60           RTS  
C348: AD 6E C5     LDA  $C56E
C34B: D0 40        BNE  $C38D
C34D: A0 00        LDY  #$00
C34F: B1 A7        LDA  ($A7),Y
C351: AA           TAX  
C352: 29 FE        AND  #$FE
C354: 8D 70 C5     STA  $C570
C357: 8A           TXA  
C358: 4A           LSR  
C359: E6 A7        INC  $A7
C35B: B1 A7        LDA  ($A7),Y
C35D: 6A           ROR  
C35E: 6A           ROR  
C35F: 6A           ROR  
C360: 6A           ROR  
C361: 09 E0        ORA  #$E0
C363: 8D 7E C5     STA  $C57E
C366: B1 A7        LDA  ($A7),Y
C368: 29 0F        AND  #$0F
C36A: A8           TAY  
C36B: B9 7D C3     LDA  $C37D,Y
C36E: 8D 7F C5     STA  $C57F
C371: E6 A7        INC  $A7
C373: D0 02        BNE  $C377
C375: E6 A8        INC  $A8
C377: AD 6F C5     LDA  $C56F
C37A: 4C 27 C3     JMP  $C327
C37D: F4           ???  
C37E: F6 F8        INC  $F8,X
C380: FA           ???  
C381: FC           ???  
C382: FE FF 00     INC  $00FF,X
C385: 01 02        ORA  ($02,X)
C387: 04           ???  
C388: 06 08        ASL  $08
C38A: 0A           ASL  
C38B: 0C           ???  
C38C: 0E AD 6F     ASL  $6FAD
C38F: C5 8D        CMP  $8D
C391: 7F           ???  
C392: C5 AD        CMP  $AD
C394: 70 C5        BVS  $C35B
C396: 4C 3A C3     JMP  $C33A
C399: 8D 75 C5     STA  $C575
C39C: 6D 7B C5     ADC  $C57B
C39F: 8D D1 C3     STA  $C3D1
C3A2: AD 7B C5     LDA  $C57B
C3A5: 8D 76 C5     STA  $C576
C3A8: A0 00        LDY  #$00
C3AA: B1 A9        LDA  ($A9),Y
C3AC: 4A           LSR  
C3AD: 4A           LSR  
C3AE: A8           TAY  
C3AF: A9 0E        LDA  #$0E
C3B1: 90 02        BCC  $C3B5
C3B3: A9 10        LDA  #$10
C3B5: 9D 00 C0     STA  $C000,X
C3B8: E8           INX  
C3B9: 20 EA C3     JSR  $C3EA
C3BC: 4C C6 C3     JMP  $C3C6
C3BF: A0 00        LDY  #$00
C3C1: B1 A9        LDA  ($A9),Y
C3C3: 20 D5 C3     JSR  $C3D5
C3C6: 98           TYA  
C3C7: 20 D5 C3     JSR  $C3D5
C3CA: E6 A9        INC  $A9
C3CC: D0 02        BNE  $C3D0
C3CE: E6 AA        INC  $AA
C3D0: E0 00        CPX  #$00
C3D2: 90 EB        BCC  $C3BF
C3D4: 60           RTS  
C3D5: 4A           LSR  
C3D6: A8           TAY  
C3D7: A9 0E        LDA  #$0E
C3D9: 90 02        BCC  $C3DD
C3DB: A9 10        LDA  #$10
C3DD: 9D 00 C0     STA  $C000,X
C3E0: E8           INX  
C3E1: 98           TYA  
C3E2: 4A           LSR  
C3E3: A8           TAY  
C3E4: A9 0E        LDA  #$0E
C3E6: 90 02        BCC  $C3EA
C3E8: A9 10        LDA  #$10
C3EA: 9D 00 C0     STA  $C000,X
C3ED: E8           INX  
C3EE: 98           TYA  
C3EF: 4A           LSR  
C3F0: A8           TAY  
C3F1: A9 0E        LDA  #$0E
C3F3: 90 02        BCC  $C3F7
C3F5: A9 10        LDA  #$10
C3F7: 9D 00 C0     STA  $C000,X
C3FA: E8           INX  
C3FB: 98           TYA  
C3FC: 4A           LSR  
C3FD: A8           TAY  
C3FE: A9 0E        LDA  #$0E
C400: 90 02        BCC  $C404
C402: A9 10        LDA  #$10
C404: 9D 00 C0     STA  $C000,X
C407: E8           INX  
C408: 60           RTS  
C409: 8D 75 C5     STA  $C575
C40C: 6D 7B C5     ADC  $C57B
C40F: 8D D7 C2     STA  $C2D7
C412: AD 7B C5     LDA  $C57B
C415: 8D 76 C5     STA  $C576
C418: A0 00        LDY  #$00
C41A: B1 A9        LDA  ($A9),Y
C41C: 29 FC        AND  #$FC
C41E: 09 01        ORA  #$01
C420: 4C 77 C2     JMP  $C277
C423: A2 00        LDX  #$00
C425: AD 75 C5     LDA  $C575
C428: 8D 42 C4     STA  $C442
C42B: AD 7D C5     LDA  $C57D
C42E: 8D 3E C4     STA  $C43E
C431: AD 75 C5     LDA  $C575
C434: 29 40        AND  #$40
C436: 49 40        EOR  #$40
C438: 09 20        ORA  #$20
C43A: 8D 46 C4     STA  $C446
C43D: BD 00 C0     LDA  $C000,X
C440: 38           SEC  
C441: 7D 00 C0     ADC  $C000,X
C444: 6A           ROR  
C445: 9D 00 C0     STA  $C000,X
C448: E8           INX  
C449: EC 76 C5     CPX  $C576
C44C: 90 EF        BCC  $C43D
C44E: AD 46 C4     LDA  $C446
C451: 8D 75 C5     STA  $C575
C454: 60           RTS  
C455: AD 78 C5     LDA  $C578
C458: 29 01        AND  #$01
C45A: 18           CLC  
C45B: 6D 71 C5     ADC  $C571
C45E: 18           CLC  
C45F: 10 01        BPL  $C462
C461: 38           SEC  
C462: 6A           ROR  
C463: 48           PHA  
C464: 49 FF        EOR  #$FF
C466: 38           SEC  
C467: 6D 7A C5     ADC  $C57A
C46A: 8D 7A C5     STA  $C57A
C46D: 68           PLA  
C46E: 10 07        BPL  $C477
C470: CD 7E C5     CMP  $C57E
C473: 90 0C        BCC  $C481
C475: F0 0A        BEQ  $C481
C477: 49 FF        EOR  #$FF
C479: 38           SEC  
C47A: 6D 7E C5     ADC  $C57E
C47D: 8D 7E C5     STA  $C57E
C480: 60           RTS  
C481: 38           SEC  
C482: ED 7E C5     SBC  $C57E
C485: 48           PHA  
C486: 20 48 C3     JSR  $C348
C489: 68           PLA  
C48A: 4C 6E C4     JMP  $C46E
C48D: 2A           ROL  
C48E: 2A           ROL  
C48F: 2A           ROL  
C490: AA           TAX  
C491: 6A           ROR  
C492: 29 FC        AND  #$FC
C494: 18           CLC  
C495: 6D 6C C5     ADC  $C56C
C498: 85 A9        STA  $A9
C49A: 8A           TXA  
C49B: 29 03        AND  #$03
C49D: 6D 6D C5     ADC  $C56D
C4A0: 85 AA        STA  $AA
C4A2: A0 00        LDY  #$00
C4A4: B1 A9        LDA  ($A9),Y
C4A6: 6D 6C C5     ADC  $C56C
C4A9: 85 A7        STA  $A7
C4AB: C8           INY  
C4AC: B1 A9        LDA  ($A9),Y
C4AE: 6D 6D C5     ADC  $C56D
C4B1: 85 A8        STA  $A8
C4B3: A9 FF        LDA  #$FF
C4B5: 8D 7E C5     STA  $C57E
C4B8: C8           INY  
C4B9: B1 A9        LDA  ($A9),Y
C4BB: 18           CLC  
C4BC: 6D 6C C5     ADC  $C56C
C4BF: 85 A5        STA  $A5
C4C1: C8           INY  
C4C2: B1 A9        LDA  ($A9),Y
C4C4: 6D 6D C5     ADC  $C56D
C4C7: 85 A6        STA  $A6
C4C9: A9 00        LDA  #$00
C4CB: 8D C0 C1     STA  $C1C0
C4CE: 60           RTS  
C4CF: C9 FF        CMP  #$FF
C4D1: F0 2F        BEQ  $C502
C4D3: C9 FE        CMP  #$FE
C4D5: F0 39        BEQ  $C510
C4D7: C9 FD        CMP  #$FD
C4D9: F0 3D        BEQ  $C518
C4DB: C9 FC        CMP  #$FC
C4DD: F0 5A        BEQ  $C539
C4DF: 20 8D C4     JSR  $C48D
C4E2: 20 10 C5     JSR  $C510
C4E5: 30 28        BMI  $C50F
C4E7: 20 44 C5     JSR  $C544
C4EA: A9 C2        LDA  #$C2
C4EC: 85 AC        STA  $AC
C4EE: A9 C0        LDA  #$C0
C4F0: 8D FB FF     STA  $FFFB
C4F3: A9 C3        LDA  #$C3
C4F5: 8D FA FF     STA  $FFFA
C4F8: A9 01        LDA  #$01
C4FA: 85 AF        STA  $AF
C4FC: 20 25 C1     JSR  $C125
C4FF: 20 21 C5     JSR  $C521
C502: A5 01        LDA  $01
C504: 4A           LSR  
C505: 4A           LSR  
C506: A9 80        LDA  #$80
C508: B0 05        BCS  $C50F
C50A: AD 0F DD     LDA  $DD0F
C50D: 29 01        AND  #$01
C50F: 60           RTS  
C510: A9 90        LDA  #$90
C512: 8D 0F DD     STA  $DD0F
C515: 4C 02 C5     JMP  $C502
C518: 8E 6C C5     STX  $C56C
C51B: 8C 6D C5     STY  $C56D
C51E: 4C 02 C5     JMP  $C502
C521: A9 91        LDA  #$91
C523: 8D 0F DD     STA  $DD0F
C526: A9 65        LDA  #$65
C528: 8D 06 DD     STA  $DD06
C52B: A9 00        LDA  #$00
C52D: 8D 07 DD     STA  $DD07
C530: A9 82        LDA  #$82
C532: 8D 0D DD     STA  $DD0D
C535: AD 0D DD     LDA  $DD0D
C538: 60           RTS  
C539: 8A           TXA  
C53A: 29 07        AND  #$07
C53C: AA           TAX  
C53D: 98           TYA  
C53E: 9D 6E C5     STA  $C56E,X
C541: 4C 02 C5     JMP  $C502
C544: A2 09        LDX  #$09
C546: A9 00        LDA  #$00
C548: 9D 0E D4     STA  $D40E,X
C54B: CA           DEX  
C54C: 10 FA        BPL  $C548
C54E: AD 72 C5     LDA  $C572
C551: 29 03        AND  #$03
C553: A8           TAY  
C554: A2 06        LDX  #$06
C556: 88           DEY  
C557: 30 12        BMI  $C56B
C559: A9 F0        LDA  #$F0
C55B: 9D 0E D4     STA  $D40E,X
C55E: A9 41        LDA  #$41
C560: 9D 0C D4     STA  $D40C,X
C563: 8A           TXA  
C564: 18           CLC  
C565: 69 07        ADC  #$07
C567: AA           TAX  
C568: 4C 56 C5     JMP  $C556
C56B: 60           RTS  
C56C: 00           BRK  
C56D: 50 00        BVC  $C56F
C56F: 00           BRK  
C570: 80           ???  
C571: 00           BRK  
C572: 01 00        ORA  ($00,X)
C574: 00           BRK  
C575: 00           BRK  
C576: 00           BRK  
C577: 00           BRK  
C578: 00           BRK  
C579: FE 00 BE     INC  $BE00,X
C57C: 00           BRK  
C57D: 00           BRK  
C57E: FF           ???  
C57F: 16 DB        ASL  $DB,X
C581: 2A           ROL  
C582: 51 FC        EOR  ($FC),Y
C584: 5A           ???  
C585: FD F7 5D     SBC  $5DF7,X
C588: 75 EF        ADC  $EF,X
C58A: AA           TAX  
C58B: FC           ???  
C58C: 55 75        EOR  $75,X
C58E: E8           INX  
C58F: AA           TAX  
C590: 75 95        ADC  $95,X
C592: AA           TAX  
C593: FC           ???  
C594: 57           ???  
C595: FD F7 5D     SBC  $5DF7,X
C598: 75 EF        ADC  $EF,X
C59A: AA           TAX  
C59B: F7           ???  
C59C: EF           ???  
C59D: F5 51        SBC  $51,X
C59F: FC           ???  
C5A0: 57           ???  
C5A1: 75 E8        ADC  $E8,X
C5A3: AA           TAX  
C5A4: 75 95        ADC  $95,X
C5A6: AA           TAX  
C5A7: FC           ???  
C5A8: C3           ???  
C5A9: F7           ???  
C5AA: 51 F5        EOR  ($F5),Y
C5AC: 5E 75 D4     LSR  $D475,X
C5AF: 51 FC        EOR  ($FC),Y
C5B1: F7           ???  
C5B2: F7           ???  
C5B3: 51 F5        EOR  ($F5),Y
C5B5: 53           ???  
C5B6: 75 D4        ADC  $D4,X
C5B8: 51 F7        EOR  ($F7),Y
C5BA: 57           ???  
C5BB: 75 93        ADC  $93,X
C5BD: AA           TAX  
C5BE: F5 55        SBC  $55,X
C5C0: CD 75 9A     CMP  $9A75
C5C3: AA           TAX  
C5C4: 1C           ???  
C5C5: 55 D8        EOR  $D8,X
C5C7: 10 51        BPL  $C61A
C5C9: DD 85 A0     CMP  $A085,X
C5CC: 75 99        ADC  $99,X
C5CE: AA           TAX  
C5CF: FC           ???  
C5D0: FC           ???  
C5D1: F7           ???  
C5D2: 51 F5        EOR  ($F5),Y
C5D4: 5E 75 D4     LSR  $D475,X
C5D7: 51 FC        EOR  ($FC),Y
C5D9: E0 F7        CPX  #$F7
C5DB: 51 F5        EOR  ($F5),Y
C5DD: 51 75        EOR  ($75),Y
C5DF: D4           ???  
C5E0: 51 F7        EOR  ($F7),Y
C5E2: 5A           ???  
C5E3: 75 93        ADC  $93,X
C5E5: AA           TAX  
C5E6: 75 9A        ADC  $9A,X
C5E8: AA           TAX  
C5E9: 18           CLC  
C5EA: 10 51        BPL  $C63D
C5EC: 1C           ???  
C5ED: ED D8 58     SBC  $58D8
C5F0: D4           ???  
C5F1: 75 99        ADC  $99,X
C5F3: AA           TAX  
C5F4: FC           ???  
C5F5: 5A           ???  
C5F6: 75 96        ADC  $96,X
C5F8: AA           TAX  
C5F9: FC           ???  
C5FA: 57           ???  
C5FB: 75 96        ADC  $96,X
C5FD: AA           TAX  
C5FE: F7           ???  
C5FF: 55 35        EOR  $35,X
C601: D0 A8        BNE  $C5AB
C603: D3           ???  
C604: AB           ???  
C605: F7           ???  
C606: 5A           ???  
C607: 75 9C        ADC  $9C,X
C609: AA           TAX  
C60A: E4 A8        CPX  $A8
C60C: 75 87        ADC  $87,X
C60E: AA           TAX  
C60F: DD 45 AD     CMP  $AD45,X
C612: 75 99        ADC  $99,X
C614: AA           TAX  
C615: 35 62        AND  $62,X
C617: 75 62        ADC  $62,X
C619: 64           ???  
C61A: 75 65        ADC  $65,X
C61C: 75 67        ADC  $67,X
C61E: 75 07        ADC  $07,X
C620: 78           SEI  
C621: 17           ???  
C622: 65 75        ADC  $75
C624: 67           ???  
C625: 75 05        ADC  $05,X
C627: 78           SEI  
C628: 17           ???  
C629: 62           ???  
C62A: 75 62        ADC  $62,X
C62C: 64           ???  
C62D: 75 65        ADC  $65,X
C62F: 75 02        ADC  $02,X
C631: 75 10        ADC  $10,X
C633: 78           SEI  
C634: 17           ???  
C635: 54           ???  
C636: AA           TAX  
C637: 07           ???  
C638: 78           SEI  
C639: 18           CLC  
C63A: 76 64        ROR  $64,X
C63C: 00           BRK  
C63D: 00           BRK  
C63E: 00           BRK  
C63F: 00           BRK  
C640: 00           BRK  
C641: 00           BRK  
C642: 00           BRK  
C643: 00           BRK  
C644: 00           BRK  
C645: 00           BRK  
C646: 00           BRK  
C647: 00           BRK  
C648: 00           BRK  
C649: 00           BRK  
C64A: 00           BRK  
C64B: 00           BRK  
C64C: 00           BRK  
C64D: 00           BRK  
C64E: 00           BRK  
C64F: 00           BRK  
C650: 00           BRK  
C651: 00           BRK  
C652: 00           BRK  
C653: 00           BRK  
C654: 00           BRK  
C655: 00           BRK  
C656: 00           BRK  
C657: 00           BRK  
C658: 00           BRK  
C659: 00           BRK  
C65A: 00           BRK  
C65B: 00           BRK  
C65C: 00           BRK  
C65D: 00           BRK  
C65E: 00           BRK  
C65F: 00           BRK  
C660: 00           BRK  
C661: 00           BRK  
C662: 00           BRK  
C663: 00           BRK  
C664: 00           BRK  
C665: 00           BRK  
C666: 00           BRK  
C667: 00           BRK  
C668: 00           BRK  
C669: 00           BRK  
C66A: 00           BRK  
C66B: 00           BRK  
C66C: 00           BRK  
C66D: 00           BRK  
C66E: 00           BRK  
C66F: 00           BRK  
C670: 00           BRK  
C671: 00           BRK  
C672: 00           BRK  
C673: 00           BRK  
C674: 00           BRK  
C675: 00           BRK  
C676: 00           BRK  
C677: 00           BRK  
C678: 00           BRK  
C679: 00           BRK  
C67A: 00           BRK  
C67B: 00           BRK  
C67C: 00           BRK  
C67D: 00           BRK  
C67E: 00           BRK  
C67F: 16           ASL  $00,X