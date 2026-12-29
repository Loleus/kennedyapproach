C580: 03 68        SLO  ($68,X)
C582: 07 49        SLO  $49
C584: 3D 50 09     AND  $0950,X
C587: 88           DEY  
C588: 35 48        AND  $48,X
C58A: 07 28        SLO  $28
C58C: 36 42        ROL  $42,X
C58E: 03 88        SLO  ($88,X)
C590: 38           SEC  
C591: 32           JAM  
C592: 09 28        ORA  #$28
C594: 3D 2E 07     AND  $072E,X
C597: 08           PHP  
C598: 3D 12 09     AND  $0912,X
C59B: 29 0B        AND  #$0B
C59D: DD 04 68     CMP  $6804,X
C5A0: 1D D8 04     ORA  $04D8,X
C5A3: 88           DEY  
C5A4: 1D D0 09     ORA  $09D0,X
C5A7: 08           PHP  
C5A8: 17 9A        SLO  $9A,X
C5AA: 0D 88 07     ORA  $0788
C5AD: 85 05        STA  $05
C5AF: 88           DEY  
C5B0: 18           CLC  
C5B1: 76 0D        ROR  $0D,X
C5B3: 48           PHA  
C5B4: 17 64        SLO  $64,X
C5B6: 0A           ASL  A
C5B7: 88           DEY  
C5B8: 18           CLC  
C5B9: 5A           NOP  
C5BA: 0D A8 1A     ORA  $1AA8
C5BD: 52           JAM  
C5BE: 0D 88 0D     ORA  $0D88
C5C1: 49 0E        EOR  #$0E
C5C3: 28           PLP  
C5C4: 15 32        ORA  $32,X
C5C6: 0E 49 11     ASL  $1149
C5C9: 1E 0B 69     ASL  $690B,X
C5CC: 15 12        ORA  $12,X
C5CE: 10 48        BPL  $C618
C5D0: 1D 02 0B     ORA  $0B02,X
C5D3: 69 FF        ADC  #$FF
C5D5: CC 09 27     CPY  $2709
C5D8: 1D BE 0B     ORA  $0BBE,X
C5DB: 29 14        AND  #$14
C5DD: AE 0B 07     LDX  $070B
C5E0: 05 AB        ORA  $AB
C5E2: 06 A8        ASL  $A8
C5E4: 05 A9        ORA  $A9
C5E6: 08           PHP  
C5E7: 88           DEY  
C5E8: 05 A7        ORA  $A7
C5EA: 0E 88 13     ASL  $1388
C5ED: A4 10        LDY  $10
C5EF: 28           PLP  
C5F0: 05 93        ORA  $93
C5F2: 09 27        ORA  #$27
C5F4: 05 8D        ORA  $8D
C5F6: 0E 08 0F     ASL  $0F08
C5F9: 81 0E        STA  ($0E,X)
C5FB: 28           PLP  
C5FC: 08           PHP  
C5FD: 7D 0E 27     ADC  $270E,X
C600: 07 7B        SLO  $7B
C602: 10 08        BPL  $C60C
C604: 00           BRK  
C605: 63 0E        RRA  ($0E,X)
C607: 29 10        AND  #$10
C609: 5E 11 28     LSR  $2811,X
C60C: 12           JAM  
C60D: 56 0E        LSR  $0E,X
C60F: 07 1D        SLO  $1D
C611: 2E 12 88     ROL  $8812
C614: 12           JAM  
C615: 2C 11 08     BIT  $0811
C618: 1D 28 14     ORA  $1428,X
C61B: 88           DEY  
C61C: 1D 22 14     ORA  $1422,X
C61F: 28           PLP  
C620: 0F 1F 09     SLO  $091F
C623: 27 1D        RLA  $1D
C625: 1C 11 08     NOP  $0811,X
C628: FF F7 1C     ISB  $1CF7,X
C62B: 63 E3        RRA  ($E3,X)
C62D: 80 00        NOP  #$00
C62F: 14 FF        NOP  $FF,X
C631: 9C 7F 00     SHY  $007F,X
C634: F7 90        ISB  $90,X
C636: 63 00        RRA  ($00,X)
C638: FF 9C 63     ISB  $639C,X
C63B: 00           BRK  
C63C: FF FF 00     ISB  $00FF,X
C63F: 00           BRK  
C640: E3 9C        ISB  ($9C,X)
C642: 77 10        RRA  $10,X
C644: 9C FF 1C     SHY  $1CFF,X
C647: 6B E3        ARR  #$E3
C649: 9C 7F 00     SHY  $007F,X
C64C: 84 9C        STY  $9C
C64E: 6B 00        ARR  #$00
C650: E2 E3        NOP  #$E3
C652: 04 1C        NOP  $1C
C654: FF FF 7F     ISB  $7FFF,X
C657: 00           BRK  
C658: FF 9C 7F     ISB  $7F9C,X
C65B: 1C FF E3     NOP  $E3FF,X
C65E: 73 1C        RRA  ($1C),Y
C660: E1 9C        SBC  ($9C,X)
C662: 1C 00 84     NOP  $8400,X
C665: FF 7F 41     ISB  $417F,X
C668: EF 84 7F     ISB  $7F84
C66B: 67 FF        RRA  $FF
C66D: 80 7F        NOP  #$7F
C66F: 00           BRK  
C670: E3 FF        ISB  ($FF,X)
C672: 7F 00 9C     RRA  $9C00,X
C675: 9C 7F 14     SHY  $147F,X
C678: E3 9C        ISB  ($9C,X)
C67A: 7F 1C 9C     RRA  $9C1C,X
C67D: 9C 7F 00     SHY  $007F,X
C680: 9C FF 7F     SHY  $7FFF,X
C683: 7F 9C FF     RRA  $FF9C,X
C686: 7F 1C 80     RRA  $801C,X
C689: 9C 33 1C     SHY  $1C33,X
C68C: FF FC 6B     ISB  $6BFC,X
C68F: 00           BRK  
C690: FF 80 67     ISB  $6780,X
C693: 1C FF 9C     NOP  $9CFF,X
C696: 6B 00        ARR  #$00
C698: FF 9C 63     ISB  $639C,X
C69B: 1C FF FF     NOP  $FFFF,X
C69E: 77 14        RRA  $14,X
C6A0: FF 9C 77     ISB  $779C,X
C6A3: 00           BRK  
C6A4: 80 FF        NOP  #$FF
C6A6: 14 63        NOP  $63,X
C6A8: 63 1C        RRA  ($1C,X)
C6AA: FF 94 00     ISB  $0094,X
C6AD: 7F E3 EB     RRA  $EBE3,X
C6B0: 00           BRK  
C6B1: 63 80        RRA  ($80,X)
C6B3: FB 0C 63     ISB  $630C,Y
C6B6: 80 FB        NOP  #$FB
C6B8: 00           BRK  
C6B9: 63 9C        RRA  ($9C,X)
C6BB: FF 00 00     ISB  $0000,X
C6BE: E3 FF        ISB  ($FF,X)
C6C0: 00           BRK  
C6C1: 63 9C        RRA  ($9C,X)
C6C3: F7 7F        ISB  $7F,X
C6C5: 1C FF 9C     NOP  $9CFF,X
C6C8: 00           BRK  
C6C9: 63 80        RRA  ($80,X)
C6CB: FF 63 63     ISB  $6363,X
C6CE: 80 E3        NOP  #$E3
C6D0: 5D 00 EB     EOR  $EB00,X
C6D3: E3 00        ISB  ($00,X)
C6D5: 00           BRK  
C6D6: 80 E3        NOP  #$E3
C6D8: 00           BRK  
C6D9: 63 9C        RRA  ($9C,X)
C6DB: E3 08        ISB  ($08,X)
C6DD: 00           BRK  
C6DE: 80 E3        NOP  #$E3
C6E0: DE 7F E3     DEC  $E37F,X
C6E3: FF 7F 1C     ISB  $1C7F,X
C6E6: 8C 9E 00     STY  $009E
C6E9: 60           RTS  
C6EA: 9C 80 18     SHY  $1880,X
C6ED: 63 80        RRA  ($80,X)
C6EF: FF 04 00     ISB  $0004,X
C6F2: 88           DEY  
C6F3: FF 63 63     ISB  $6363,X
C6F6: 80 FF        NOP  #$FF
C6F8: 00           BRK  
C6F9: 63 94        RRA  ($94,X)
C6FB: FF 63 63     ISB  $6363,X
C6FE: 80 FF        NOP  #$FF
C700: 63 00        RRA  ($00,X)
C702: 80 80        NOP  #$80
C704: 63 00        RRA  ($00,X)
C706: 9C FF 6B     SHY  $6BFF,X
C709: 63 E0        RRA  ($E0,X)
C70B: E3 1C        ISB  ($1C,X)
C70D: 03 9C        SLO  ($9C,X)
C70F: E3 08        ISB  ($08,X)
C711: 63 98        RRA  ($98,X)
C713: FB 00 63     ISB  $6300,Y
C716: 9C FF 14     SHY  $14FF,X
C719: 63 98        RRA  ($98,X)
C71B: E3 00        ISB  ($00,X)
C71D: 00           BRK  
C71E: 84 E3        STY  $E3
C720: 00           BRK  
C721: 6B 9C        ARR  #$9C
C723: BE 7F 1C     LDX  $1C7F,Y
C726: FF 88 1C     ISB  $1C88,X
C729: 77 9C        RRA  $9C,X
C72B: E3 63        ISB  ($63,X)
C72D: 00           BRK  
C72E: 80 94        NOP  #$94
C730: 7F 1C FF     RRA  $FF1C,X
C733: 80 77        NOP  #$77
C735: 10 E3        BPL  $C71A
C737: 80 7F        NOP  #$7F
C739: 1C E3 80     NOP  $80E3,X
C73C: 7F 7F 90     RRA  $907F,X
C73F: 80 63        NOP  #$63
C741: 1C F7 90     NOP  $90F7,X
C744: 1C 7F 9C     NOP  $9C7F,X
C747: FB 63 1C     ISB  $1C63,Y
C74A: FF 80 04     ISB  $0480,X
C74D: 1C EB 80     NOP  $80EB,X
C750: 73 63        RRA  ($63),Y
C752: 88           DEY  
C753: 9C 7F 7F     SHY  $7F7F,X
C756: FF 80 7F     ISB  $7F80,X
C759: 1C FF 9C     NOP  $9CFF,X
C75C: 7F 63 FB     RRA  $FB63,X
C75F: 9C 61 1C     SHY  $1C61,X
C762: 9C 90 04     SHY  $0490,X
C765: 7F FF C1     RRA  $C1FF,X
C768: 6F 07 FF     RRA  $FF07
C76B: E7 7F        ISB  $7F
C76D: 00           BRK  
C76E: FF 80 63     ISB  $6380,X
C771: 7F FF 80     RRA  $80FF,X
C774: 1C 1C FF     NOP  $FF1C,X
C777: 94 63        STY  $63,X
C779: 1C FF 9C     NOP  $9CFF,X
C77C: 1C 1C FF     NOP  $FF1C,X
C77F: 80 1C        NOP  #$1C
C781: 7F FF FF     RRA  $FFFF,X
C784: 1C 7F FF     NOP  $FF7F,X
C787: 9C 00 1C     SHY  $1C00,X
C78A: B3 9C        LAX  ($9C),Y
C78C: 7F 7C EB     RRA  $EB7C,X
C78F: 84 7F        STY  $7F
C791: 00           BRK  
C792: EB 9C        SBC  #$9C
C794: 7F 1C EB     RRA  $EB1C,X
C797: 80 7F        NOP  #$7F
C799: 1C E3 9C     NOP  $9CE3,X
C79C: 7F 7F FF     RRA  $FF7F,X
C79F: 94 7F        STY  $7F,X
C7A1: 1C F7 80     NOP  $80F7,X
C7A4: 00           BRK  
C7A5: 7F 94 E3     RRA  $E394,X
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
