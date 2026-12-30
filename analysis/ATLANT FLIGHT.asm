C580: 01 17        ORA  ($17,X)
C582: 0A           ASL  A
C583: 49 4A        EOR  #$4A
C585: 0F 07 A9     SLO  $A907
C588: 4F 0D 0A     SRE  $0A0D
C58B: A8           TAY  
C58C: 5D 04 0C     EOR  $0C04,X
C58F: A7 2F        LAX  $2F
C591: F7 08        ISB  $08,X
C593: 08           PHP  
C594: 2F F5 07     RLA  $07F5
C597: A9 24        LDA  #$24
C599: E3 0A        ISB  ($0A,X)
C59B: 29 37        AND  #$37
C59D: DE 07 29     DEC  $2907,X
C5A0: 3D D4 0A     AND  $0AD4,X
C5A3: 08           PHP  
C5A4: 3D C0 0A     AND  $0AC0,X
C5A7: A7 2D        LAX  $2D
C5A9: BB 0C A9     LAS  $A90C,Y
C5AC: 37 B0        RLA  $B0,X
C5AE: 0B 88        ANC  #$88
C5B0: 3A           NOP  
C5B1: A4 0C        LDY  $0C
C5B3: A9 3B        LDA  #$3B
C5B5: 96 0A        STX  $0A,Y
C5B7: A7 3D        LAX  $3D
C5B9: 82 0A        NOP  #$0A
C5BB: A7 3D        LAX  $3D
C5BD: 76 10        ROR  $10,X
C5BF: 87 3D        SAX  $3D
C5C1: 6E 0A 87     ROR  $870A
C5C4: 3D 56 10     AND  $1056,X
C5C7: 68           PLA  
C5C8: 2F 51 0A     RLA  $0A51
C5CB: 67 38        RRA  $38
C5CD: 42           JAM  
C5CE: 0F 88 3D     SLO  $3D88
C5D1: 3C 10 69     NOP  $6910,X
C5D4: 3B 2A 10     RLA  $102A,Y
C5D7: 69 35        ADC  #$35
C5D9: 26 0A        ROL  $0A
C5DB: 67 2D        RRA  $2D
C5DD: 17 10        SLO  $10,X
C5DF: 67 38        RRA  $38
C5E1: 12           JAM  
C5E2: 0A           ASL  A
C5E3: 28           PLP  
C5E4: 27 0D        RLA  $0D
C5E6: 0A           ASL  A
C5E7: 27 07        RLA  $07
C5E9: FD 0A 26     SBC  $260A,X
C5EC: 17 F0        SLO  $F0,X
C5EE: 0A           ASL  A
C5EF: 26 0C        ROL  $0C
C5F1: EB 0A        SBC  #$0A
C5F3: 2F 1D DA     RLA  $DA1D
C5F6: 0A           ASL  A
C5F7: 29 1D        AND  #$1D
C5F9: D4 10        NOP  $10,X
C5FB: 69 0E        ADC  #$0E
C5FD: CD 0A 29     CMP  $290A
C600: 1D C6 10     ORA  $10C6,X
C603: 29 15        AND  #$15
C605: C2 0F        NOP  #$0F
C607: 88           DEY  
C608: 00           BRK  
C609: B3 10        LAX  ($10),Y
C60B: 49 15        EOR  #$15
C60D: B0 0A        BCS  $C619
C60F: 29 1D        AND  #$1D
C611: A8           TAY  
C612: 15 A7        ORA  $A7,X
C614: 1D A4 15     ORA  $15A4,X
C617: 48           PHA  
C618: 0B A1        ANC  #$A1
C61A: 0A           ASL  A
C61B: 2A           ROL  A
C61C: 0F 9D 0A     SLO  $0A9D
C61F: 29 1D        AND  #$1D
C621: 92           JAM  
C622: 15 27        ORA  $27,X
C624: 12           JAM  
C625: 8E 10 28     STX  $2810
C628: 1A           NOP  
C629: 86 13        STX  $13
C62B: 48           PHA  
C62C: 13 7E        SLO  ($7E),Y
C62E: 0A           ASL  A
C62F: 29 12        AND  #$12
C631: 7C 15 48     NOP  $4815,X
C634: 0E 79 0A     ASL  $0A79
C637: 29 0F        AND  #$0F
C639: 6F 10 08     RRA  $0810
C63C: 01 67        ORA  ($67,X)
C63E: 0A           ASL  A
C63F: 29 0F        AND  #$0F
C641: 61 15        ADC  ($15,X)
C643: 48           PHA  
C644: 1D 58 17     ORA  $1758,X
C647: 48           PHA  
C648: 1D 44 0A     ORA  $0A44,X
C64B: 29 09        AND  #$09
C64D: 41 15        EOR  ($15,X)
C64F: 49 04        EOR  #$04
C651: 37 17        RLA  $17,X
C653: 28           PLP  
C654: 0F 33 13     SLO  $1333
C657: 47 0F        SRE  $0F
C659: 25 0A        AND  $0A
C65B: 08           PHP  
C65C: 1D 1A 15     ORA  $151A,X
C65F: 49 1D        EOR  #$1D
C661: 10 13        BPL  $C676
C663: 48           PHA  
C664: 1D 06 15     ORA  $1506,X
C667: 49 1D        EOR  #$1D
C669: 02           JAM  
C66A: 19 48 FF     ORA  $FF48,Y
C66D: FF 00 00     ISB  $0000,X
C670: FF FF 00     ISB  $00FF,X
C673: 00           BRK  
C674: FF FF 00     ISB  $00FF,X
C677: 00           BRK  
C678: FF FF 00     ISB  $00FF,X
C67B: 00           BRK  
C67C: FF FF 00     ISB  $00FF,X
C67F: 00           BRK  
C680: FF FF 00     ISB  $00FF,X
C683: 00           BRK  
C684: FF FF 00     ISB  $00FF,X
C687: 00           BRK  
C688: FF FF 00     ISB  $00FF,X
C68B: 01 FF        ORA  ($FF,X)
C68D: FF 00 00     ISB  $0000,X
C690: FF FF 00     ISB  $00FF,X
C693: 00           BRK  
C694: FF FF 00     ISB  $00FF,X
C697: 00           BRK  
C698: FF FF 00     ISB  $00FF,X
C69B: 00           BRK  
C69C: FF FF 00     ISB  $00FF,X
C69F: 00           BRK  
C6A0: FF FF 00     ISB  $00FF,X
C6A3: 00           BRK  
C6A4: FF FF 00     ISB  $00FF,X
C6A7: 00           BRK  
C6A8: 00           BRK  
C6A9: 00           BRK  
C6AA: FF FF 00     ISB  $00FF,X
C6AD: 00           BRK  
C6AE: FF FF 00     ISB  $00FF,X
C6B1: 00           BRK  
C6B2: FF FF 00     ISB  $00FF,X
C6B5: 00           BRK  
C6B6: FF FF 00     ISB  $00FF,X
C6B9: 00           BRK  
C6BA: FF FF 00     ISB  $00FF,X
C6BD: 00           BRK  
C6BE: FF FF 00     ISB  $00FF,X
C6C1: 00           BRK  
C6C2: FF FF 00     ISB  $00FF,X
C6C5: 00           BRK  
C6C6: FF FF 00     ISB  $00FF,X
C6C9: 00           BRK  
C6CA: FF FF 00     ISB  $00FF,X
C6CD: 00           BRK  
C6CE: FF FF 00     ISB  $00FF,X
C6D1: 00           BRK  
C6D2: FF FF 00     ISB  $00FF,X
C6D5: 00           BRK  
C6D6: FF FF 00     ISB  $00FF,X
C6D9: 00           BRK  
C6DA: FF FF 00     ISB  $00FF,X
C6DD: 00           BRK  
C6DE: FF FF 00     ISB  $00FF,X
C6E1: 00           BRK  
C6E2: FF FF 00     ISB  $00FF,X
C6E5: 00           BRK  
C6E6: FF 37 00     ISB  $0037,X
C6E9: 49 FF        EOR  #$FF
C6EB: FF 00 00     ISB  $0000,X
C6EE: FF FF 00     ISB  $00FF,X
C6F1: 00           BRK  
C6F2: FF FF 00     ISB  $00FF,X
C6F5: 00           BRK  
C6F6: FF FF 00     ISB  $00FF,X
C6F9: 00           BRK  
C6FA: FF FF 00     ISB  $00FF,X
C6FD: 00           BRK  
C6FE: FF FF 00     ISB  $00FF,X
C701: 00           BRK  
C702: FF FF 00     ISB  $00FF,X
C705: 00           BRK  
C706: FF FF 00     ISB  $00FF,X
C709: 00           BRK  
C70A: FF FE 00     ISB  $00FE,X
C70D: 00           BRK  
C70E: FF FF 00     ISB  $00FF,X
C711: 00           BRK  
C712: FF FF 00     ISB  $00FF,X
C715: 00           BRK  
C716: FF FF 00     ISB  $00FF,X
C719: 00           BRK  
C71A: FF FF 00     ISB  $00FF,X
C71D: 00           BRK  
C71E: FF FF 00     ISB  $00FF,X
C721: 00           BRK  
C722: FF FF 00     ISB  $00FF,X
C725: 00           BRK  
C726: FF FF 00     ISB  $00FF,X
C729: 00           BRK  
C72A: FF FF 00     ISB  $00FF,X
C72D: 00           BRK  
C72E: FF FF 00     ISB  $00FF,X
C731: 00           BRK  
C732: FF FF 00     ISB  $00FF,X
C735: 00           BRK  
C736: FF FF 00     ISB  $00FF,X
C739: 00           BRK  
C73A: FF FF 00     ISB  $00FF,X
C73D: 00           BRK  
C73E: FF FF 00     ISB  $00FF,X
C741: 00           BRK  
C742: FF FF 00     ISB  $00FF,X
C745: 00           BRK  
C746: FF FF 00     ISB  $00FF,X
C749: 00           BRK  
C74A: FF FF 00     ISB  $00FF,X
C74D: 00           BRK  
C74E: FF FF 00     ISB  $00FF,X
C751: 00           BRK  
C752: FF FF 00     ISB  $00FF,X
C755: 00           BRK  
C756: FF FF 00     ISB  $00FF,X
C759: 00           BRK  
C75A: FF FF 00     ISB  $00FF,X
C75D: 00           BRK  
C75E: FF FF 00     ISB  $00FF,X
C761: 00           BRK  
C762: FF FF 00     ISB  $00FF,X
C765: 80 FF        NOP  #$FF
C767: D7 00        DCP  $00,X
C769: 49 FF        EOR  #$FF
C76B: FF 00 00     ISB  $0000,X
C76E: FF FF 00     ISB  $00FF,X
C771: 00           BRK  
C772: FF FF 00     ISB  $00FF,X
C775: 00           BRK  
C776: FF FF 00     ISB  $00FF,X
C779: 00           BRK  
C77A: FF FF 00     ISB  $00FF,X
C77D: 00           BRK  
C77E: FF FF 00     ISB  $00FF,X
C781: 00           BRK  
C782: FF FF 00     ISB  $00FF,X
C785: 00           BRK  
C786: FF FF 00     ISB  $00FF,X
C789: 00           BRK  
C78A: FF FE 00     ISB  $00FE,X
C78D: 00           BRK  
C78E: FF FF 00     ISB  $00FF,X
C791: 00           BRK  
C792: FF FF 00     ISB  $00FF,X
C795: 00           BRK  
C796: FF FF 00     ISB  $00FF,X
C799: 00           BRK  
C79A: FF FF 00     ISB  $00FF,X
C79D: 00           BRK  
C79E: FF FF 00     ISB  $00FF,X
C7A1: 00           BRK  
C7A2: FF FF 00     ISB  $00FF,X
C7A5: 00           BRK  
C7A6: FF FF 00     ISB  $00FF,X
C7A9: 00           BRK  
C7AA: 00           BRK  
C7AB: 00           BRK  
C7AC: 00           BRK  
C7AD: 00           BRK  
C7AE: 00           BRK  
C7AF: 00           BRK  
C7B0: 00           BRK  
C7B1: 00           BRK  
C7B2: 00           BRK  
C7B3: 00           BRK  
C7B4: 00           BRK  
C7B5: 00           BRK  
C7B6: 00           BRK  
C7B7: 00           BRK  
C7B8: 00           BRK  
C7B9: 00           BRK  
C7BA: 00           BRK  
C7BB: 00           BRK  
C7BC: 00           BRK  
C7BD: 00           BRK  
C7BE: 00           BRK  
C7BF: 00           BRK  
C7C0: 4E 00 00     LSR  $0000
C7C3: 2E 00 00     ROL  $0000
C7C6: 3C 00 00     NOP  $0000,X
C7C9: FC 00 00     NOP  $0000,X
C7CC: FC 00 00     NOP  $0000,X
C7CF: 18           CLC  
C7D0: 00           BRK  
C7D1: 00           BRK  
C7D2: 3C 00 00     NOP  $0000,X
C7D5: 7E 00 00     ROR  $0000,X
C7D8: 00           BRK  
C7D9: 00           BRK  
C7DA: 00           BRK  
C7DB: 00           BRK  
C7DC: 00           BRK  
C7DD: 00           BRK  
C7DE: 00           BRK  
C7DF: 00           BRK  
C7E0: 00           BRK  
C7E1: 00           BRK  
C7E2: 00           BRK  
C7E3: 00           BRK  
C7E4: 00           BRK  
C7E5: 00           BRK  
C7E6: 00           BRK  
C7E7: 00           BRK  
C7E8: 00           BRK  
C7E9: 00           BRK  
C7EA: 00           BRK  
C7EB: 00           BRK  
C7EC: 00           BRK  
C7ED: 00           BRK  
C7EE: 00           BRK  
C7EF: 00           BRK  
C7F0: 00           BRK  
C7F1: 00           BRK  
C7F2: 00           BRK  
C7F3: 00           BRK  
C7F4: 00           BRK  
C7F5: 00           BRK  
C7F6: 00           BRK  
C7F7: 00           BRK  
C7F8: 00           BRK  
C7F9: 00           BRK  
C7FA: 00           BRK  
C7FB: 00           BRK  
C7FC: 00           BRK  
C7FD: 00           BRK  
C7FE: 00           BRK  
C7FF: 00           BRK  
