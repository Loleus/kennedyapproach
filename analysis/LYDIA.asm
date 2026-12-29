C580: 01 7D        ORA  ($7D,X)
C582: 09 87        ORA  #$87
C584: 1B 68 08     SLO  $0868,Y
C587: 08           PHP  
C588: 1D 5E 0A     ORA  $0A5E,X
C58B: 48           PHA  
C58C: 1D 2C 0B     ORA  $0B2C,X
C58F: 88           DEY  
C590: 18           CLC  
C591: 0C 0A 47     NOP  $470A
C594: FF ED D8     ISB  $D8ED,X
C597: 58           CLI  
C598: D4 75        NOP  $75,X
C59A: 99 AA FC     STA  $FCAA,Y
C59D: 5A           NOP  
C59E: 75 96        ADC  $96,X
C5A0: AA           TAX  
C5A1: FC 57 75     NOP  $7557,X
C5A4: 96 AA        STX  $AA,Y
C5A6: F7 55        ISB  $55,X
C5A8: 35 D0        AND  $D0,X
C5AA: A8           TAY  
C5AB: D3 AB        DCP  ($AB),Y
C5AD: F7 5A        ISB  $5A,X
C5AF: 75 9C        ADC  $9C,X
C5B1: AA           TAX  
C5B2: E4 A8        CPX  $A8
C5B4: 75 87        ADC  $87,X
C5B6: AA           TAX  
C5B7: DD 45 AD     CMP  $AD45,X
C5BA: 75 99        ADC  $99,X
C5BC: AA           TAX  
C5BD: 35 62        AND  $62,X
C5BF: 75 62        ADC  $62,X
C5C1: 64 75        NOP  $75
C5C3: 65 75        ADC  $75
C5C5: 67 75        RRA  $75
C5C7: 07 78        SLO  $78
C5C9: 17 65        SLO  $65,X
C5CB: 75 67        ADC  $67,X
C5CD: 75 05        ADC  $05,X
C5CF: 78           SEI  
C5D0: 17 62        SLO  $62,X
C5D2: 75 62        ADC  $62,X
C5D4: 64 75        NOP  $75
C5D6: 65 75        ADC  $75
C5D8: 02           JAM  
C5D9: 75 10        ADC  $10,X
C5DB: 78           SEI  
C5DC: 17 54        SLO  $54,X
C5DE: AA           TAX  
C5DF: 07 78        SLO  $78
C5E1: 18           CLC  
C5E2: 76 64        ROR  $64,X
C5E4: 00           BRK  
C5E5: 00           BRK  
C5E6: 00           BRK  
C5E7: 00           BRK  
C5E8: 00           BRK  
C5E9: 00           BRK  
C5EA: 00           BRK  
C5EB: 00           BRK  
C5EC: 00           BRK  
C5ED: 00           BRK  
C5EE: 00           BRK  
C5EF: 00           BRK  
C5F0: 00           BRK  
C5F1: 00           BRK  
C5F2: 00           BRK  
C5F3: 00           BRK  
C5F4: 00           BRK  
C5F5: 00           BRK  
C5F6: 00           BRK  
C5F7: 00           BRK  
C5F8: 00           BRK  
C5F9: 00           BRK  
C5FA: 00           BRK  
C5FB: 00           BRK  
C5FC: 00           BRK  
C5FD: 00           BRK  
C5FE: 00           BRK  
C5FF: 00           BRK  
C600: 00           BRK  
C601: 00           BRK  
C602: 00           BRK  
C603: 00           BRK  
C604: 00           BRK  
C605: 00           BRK  
C606: 00           BRK  
C607: 00           BRK  
C608: 00           BRK  
C609: 00           BRK  
C60A: 00           BRK  
C60B: 00           BRK  
C60C: 00           BRK  
C60D: 00           BRK  
C60E: 00           BRK  
C60F: 00           BRK  
C610: 00           BRK  
C611: 00           BRK  
C612: 00           BRK  
C613: 00           BRK  
C614: 00           BRK  
C615: 00           BRK  
C616: 00           BRK  
C617: 00           BRK  
C618: 00           BRK  
C619: 00           BRK  
C61A: 00           BRK  
C61B: 00           BRK  
C61C: 00           BRK  
C61D: 00           BRK  
C61E: 00           BRK  
C61F: 00           BRK  
C620: 00           BRK  
C621: 00           BRK  
C622: 00           BRK  
C623: 00           BRK  
C624: 00           BRK  
C625: 00           BRK  
C626: 00           BRK  
C627: 16 6F        ASL  $6F,X
C629: 98           TYA  
C62A: 04 00        NOP  $00
C62C: E3 D0        ISB  ($D0,X)
C62E: 0C 00 FF     NOP  $FF00
C631: FD 1C 00     SBC  $001C,X
C634: E3 80        ISB  ($80,X)
C636: 1C 67 FF     NOP  $FF67,X
C639: 9C 7F 00     SHY  $007F,X
C63C: FF FF 1C     ISB  $1CFF,X
C63F: 04 E3        NOP  $E3
C641: 9C 0C 10     SHY  $100C,X
C644: 9C F3 1C     SHY  $1CF3,X
C647: 6F 8C 98     RRA  $988C
C64A: 7F 00 E3     RRA  $E300,X
C64D: 84 1C        STY  $1C
C64F: 00           BRK  
C650: E3 94        ISB  ($94,X)
C652: 77 1C        RRA  $1C,X
C654: E7 9C        ISB  $9C
C656: 7F 00 FF     RRA  $FF00,X
C659: 9C 7F 1C     SHY  $1C7F,X
C65C: FF 9C 5F     ISB  $5F9C,X
C65F: 1C F3 9C     NOP  $9CF3,X
C662: 76 40        ROR  $40,X
C664: F7 9C        ISB  $9C,X
C666: 63 1C        RRA  ($1C,X)
C668: FF 80 67     ISB  $6780,X
C66B: 04 EF        NOP  $EF
C66D: 94 7F        STY  $7F,X
C66F: 00           BRK  
C670: FF 9C 63     ISB  $639C,X
C673: 14 FF        NOP  $FF,X
C675: 9C 7F 08     SHY  $087F,X
C678: E3 9C        ISB  ($9C,X)
C67A: 7F 1C E3     RRA  $E31C,X
C67D: 9C 7F 00     SHY  $007F,X
C680: FF 9C 63     ISB  $639C,X
C683: 1C FF 9C     NOP  $9CFF,X
C686: 7F 55 E7     RRA  $E755,X
C689: 9C 63 08     SHY  $0863,X
C68C: FF 80 63     ISB  $6380,X
C68F: 00           BRK  
C690: F7 80        ISB  $80,X
C692: 63 00        RRA  ($00,X)
C694: FF 94 77     ISB  $7794,X
C697: 00           BRK  
C698: FF 9C 63     ISB  $639C,X
C69B: 1C FF 98     NOP  $98FF,X
C69E: 63 1C        RRA  ($1C,X)
C6A0: EF 9C 67     ISB  $679C
C6A3: 04 84        NOP  $84
C6A5: 9C 63 00     SHY  $0063,X
C6A8: 8C 7F FF     STY  $FF7F
C6AB: E7 04        ISB  $04
C6AD: 3E E3 FB     ROL  $FBE3,X
C6B0: 0C 06 E3     NOP  $E306
C6B3: EF 0C 67     ISB  $670C
C6B6: E3 94        ISB  ($94,X)
C6B8: 00           BRK  
C6B9: 60           RTS  
C6BA: 80 FF        NOP  #$FF
C6BC: 00           BRK  
C6BD: 1C E3 FA     NOP  $FAE3,X
C6C0: 18           CLC  
C6C1: 63 E7        RRA  ($E7,X)
C6C3: FF 67 08     ISB  $0867,X
C6C6: EF 9C 7B     ISB  $7B9C
C6C9: 77 80        RRA  $80,X
C6CB: FF 00 63     ISB  $6300,X
C6CE: E3 EB        ISB  ($EB,X)
C6D0: 14 63        NOP  $63,X
C6D2: 80 E3        NOP  #$E3
C6D4: 00           BRK  
C6D5: 63 80        RRA  ($80,X)
C6D7: E3 00        ISB  ($00,X)
C6D9: 63 80        RRA  ($80,X)
C6DB: F7 00        ISB  $00,X
C6DD: 63 A0        RRA  ($A0,X)
C6DF: E3 10        ISB  ($10,X)
C6E1: 63 DC        RRA  ($DC,X)
C6E3: 83 00        SAX  ($00,X)
C6E5: 63 80        RRA  ($80,X)
C6E7: BA           TSX  
C6E8: 00           BRK  
C6E9: 7B 9C F7     RRA  $F79C,Y
C6EC: 00           BRK  
C6ED: 7F 80 FF     RRA  $FF80,X
C6F0: 00           BRK  
C6F1: 63 80        RRA  ($80,X)
C6F3: E3 00        ISB  ($00,X)
C6F5: 67 80        RRA  $80
C6F7: F7 00        ISB  $00,X
C6F9: 67 9C        RRA  $9C
C6FB: E7 10        ISB  $10
C6FD: 63 80        RRA  ($80,X)
C6FF: E3 04        ISB  ($04,X)
C701: 63 80        RRA  ($80,X)
C703: E7 10        ISB  $10
C705: 67 80        RRA  $80
C707: 82 18        NOP  #$18
C709: 6B 80        ARR  #$80
C70B: E3 00        ISB  ($00,X)
C70D: 63 88        RRA  ($88,X)
C70F: E7 1C        ISB  $1C
C711: 63 84        RRA  ($84,X)
C713: FB 00 63     ISB  $6300,Y
C716: 98           TYA  
C717: E3 00        ISB  ($00,X)
C719: 63 9C        RRA  ($9C,X)
C71B: E2 00        NOP  #$00
C71D: 6F 9C E3     RRA  $E39C
C720: 00           BRK  
C721: 63 94        RRA  ($94,X)
C723: E3 77        ISB  ($77,X)
C725: 77 9C        RRA  $9C,X
C727: FF EF 18     ISB  $18EF,X
C72A: 84 84        STY  $84
C72C: 63 50        RRA  ($50,X)
C72E: 8C 80 7F     STY  $7F80
C731: 7D 9C 98     ADC  $989C,X
C734: 63 00        RRA  ($00,X)
C736: 9C E7 7F     SHY  $7FE7,X
C739: 1E FF 80     ASL  $80FF,X
C73C: 7F 7F 9C     RRA  $9C7F,X
C73F: 84 63        STY  $63
C741: 1C 9C 90     NOP  $909C,X
C744: 1C 73 9C     NOP  $9C73,X
C747: EF 0C 18     ISB  $180C
C74A: FF 80 63     ISB  $6380,X
C74D: 04 9C        NOP  $9C
C74F: 90 73        BCC  $C7C4
C751: 1C F7 9C     NOP  $9CF7,X
C754: 67 1C        RRA  $1C
C756: FF 80 7F     ISB  $7F80,X
C759: 1C FF 9C     NOP  $9CFF,X
C75C: 7F 1C DF     RRA  $DF1C,X
C75F: 9C 73 1C     SHY  $1C73,X
C762: F7 C0        ISB  $C0,X
C764: 77 1C        RRA  $1C,X
C766: E3 9C        ISB  ($9C,X)
C768: 7F 00 E7     RRA  $E700,X
C76B: 8C 6F 14     STY  $146F
C76E: FF 80 7F     ISB  $7F80,X
C771: 1C E3 94     NOP  $94E3,X
C774: 7F 1C FF     RRA  $FF1C,X
C777: 88           DEY  
C778: 63 1C        RRA  ($1C,X)
C77A: FF 9C 73     ISB  $739C,X
C77D: 1C FF 80     NOP  $80FF,X
C780: 7F 1C E3     RRA  $E31C,X
C783: 9C 7F 1C     SHY  $1C7F,X
C786: FF D5 67     ISB  $67D5,X
C789: 1C E7 8C     NOP  $8CE7,X
C78C: 7F 00 F3     RRA  $F300,X
C78F: 80 77        NOP  #$77
C791: 00           BRK  
C792: E3 80        ISB  ($80,X)
C794: 7F 14 F7     RRA  $F714,X
C797: 80 7F        NOP  #$7F
C799: 1C E3 9D     NOP  $9DE3,X
C79C: 7F 18 E3     RRA  $E318,X
C79F: 9C 7F 1C     SHY  $1C7F,X
C7A2: E7 84        ISB  $84
C7A4: 04 1C        NOP  $1C
C7A6: E3 80        ISB  ($80,X)
C7A8: 00           BRK  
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
