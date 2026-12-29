C580: 02           JAM  
C581: C6 07        DEC  $07
C583: 68           PLA  
C584: 5D C4 07     EOR  $07C4,X
C587: 69 56        ADC  #$56
C589: B8           CLV  
C58A: 03 08        SLO  ($08,X)
C58C: 5D A8 07     EOR  $07A8,X
C58F: 28           PLP  
C590: 52           JAM  
C591: A4 08        LDY  $08
C593: 68           PLA  
C594: 42           JAM  
C595: 9F 0A 88     SHA  $880A,Y
C598: 58           CLI  
C599: 8C 08 68     STY  $6808
C59C: 5D 84 08     EOR  $0884,X
C59F: 48           PHA  
C5A0: 48           PHA  
C5A1: 7F 0A 48     RRA  $480A,X
C5A4: 5D 7A 07     EOR  $077A,X
C5A7: 08           PHP  
C5A8: 5D 6E 08     EOR  $086E,X
C5AB: 28           PLP  
C5AC: 4F 6B 0A     SRE  $0A6B
C5AF: 48           PHA  
C5B0: 46 67        LSR  $67
C5B2: 0C 68 5D     NOP  $5D68
C5B5: 54 08        NOP  $08,X
C5B7: 08           PHP  
C5B8: 5B 48 0A     SRE  $0A48,Y
C5BB: 68           PLA  
C5BC: 5D 32 0A     EOR  $0A32,X
C5BF: 48           PHA  
C5C0: 5B 24 0A     SRE  $0A24,Y
C5C3: 28           PLP  
C5C4: 4F 21 0C     SRE  $0C21
C5C7: 69 4F        ADC  #$4F
C5C9: 1D 0A 08     ORA  $080A,X
C5CC: 24 FF        BIT  $FF
C5CE: 0C 48 37     NOP  $3748
C5D1: E0 0C        CPX  #$0C
C5D3: 28           PLP  
C5D4: 3B D6 0C     RLA  $0CD6,Y
C5D7: 08           PHP  
C5D8: 3D 72 14     AND  $1472,X
C5DB: 88           DEY  
C5DC: 39 46 14     AND  $1446,Y
C5DF: 68           PLA  
C5E0: 3D 3C 16     AND  $163C,X
C5E3: 88           DEY  
C5E4: 28           PLP  
C5E5: 19 16 68     ORA  $6816,Y
C5E8: 3B 10 14     RLA  $1410,Y
C5EB: 48           PHA  
C5EC: 33 02        RLA  ($02),Y
C5EE: 14 28        NOP  $28,X
C5F0: 0C E1 16     NOP  $16E1
C5F3: 49 16        EOR  #$16
C5F5: C8           INY  
C5F6: 17 68        SLO  $68,X
C5F8: 00           BRK  
C5F9: B7 17        LAX  $17,Y
C5FB: 68           PLA  
C5FC: 17 AE        SLO  $AE,X
C5FE: 16 28        ASL  $28,X
C600: 0F A1 18     SLO  $18A1
C603: A7 1B        LAX  $1B
C605: 98           TYA  
C606: 16 08        ASL  $08,X
C608: 17 92        SLO  $92,X
C60A: 17 28        SLO  $28,X
C60C: 0F 8B 18     SLO  $188B
C60F: 48           PHA  
C610: 12           JAM  
C611: 86 16        STX  $16
C613: 08           PHP  
C614: 1D 7E 14     ORA  $147E,X
C617: 27 1D        RLA  $1D
C619: 72           JAM  
C61A: 17 08        SLO  $08,X
C61C: 15 70        ORA  $70,X
C61E: 18           CLC  
C61F: 28           PLP  
C620: 11 6C        ORA  ($6C),Y
C622: 01 88        ORA  ($88,X)
C624: 0F 67 14     SLO  $1467
C627: 27 1D        RLA  $1D
C629: 64 17        NOP  $17
C62B: 08           PHP  
C62C: 1D 60 18     ORA  $1860,X
C62F: 28           PLP  
C630: 0F 53 18     SLO  $1853
C633: 08           PHP  
C634: 1D 4C 01     ORA  $014C,X
C637: 48           PHA  
C638: 0F 49 14     SLO  $1449
C63B: 27 1B        RLA  $1B
C63D: 3A           NOP  
C63E: 01 48        ORA  ($48,X)
C640: 1D 2A 08     ORA  $082A,X
C643: 68           PLA  
C644: 0F 25 01     SLO  $0125
C647: 28           PLP  
C648: 1D 20 14     ORA  $1420,X
C64B: 27 0F        RLA  $0F
C64D: 1B 01 08     SLO  $0801,Y
C650: 0B 01        ANC  #$01
C652: 08           PHP  
C653: 67 FF        RRA  $FF
C655: 9C 7F 1C     SHY  $1C7F,X
C658: FF 9C 7F     ISB  $7F9C,X
C65B: 1C FF 9C     NOP  $9CFF,X
C65E: 7F 1C FF     RRA  $FF1C,X
C661: 9C 1C 1C     SHY  $1C1C,X
C664: FF 9C 7F     ISB  $7F9C,X
C667: 1C 9C 9C     NOP  $9C9C,X
C66A: 7F 1C BF     RRA  $BF1C,X
C66D: 9C 7F 1C     SHY  $1C7F,X
C670: FF 9C 7F     ISB  $7F9C,X
C673: 1C FF 9C     NOP  $9CFF,X
C676: 7F 1C FF     RRA  $FF1C,X
C679: 9C 7F 1C     SHY  $1C7F,X
C67C: FF 9C 7F     ISB  $7F9C,X
C67F: 1C FF 9C     NOP  $9CFF,X
C682: 7F 1C FF     RRA  $FF1C,X
C685: 9C 7F 1C     SHY  $1C7F,X
C688: FF 9C 7F     ISB  $7F9C,X
C68B: 1C FF 9C     NOP  $9CFF,X
C68E: 7F 1C BE     RRA  $BE1C,X
C691: 9C 1C 1C     SHY  $1C1C,X
C694: 9E 9C 7D     SHX  $7D9C,Y
C697: 1C FF 9C     NOP  $9CFF,X
C69A: 1C 1C 9C     NOP  $9C1C,X
C69D: 9C 7F 7F     SHY  $7F7F,X
C6A0: FF 9C 7D     ISB  $7D9C,X
C6A3: 1C FF 9C     NOP  $9CFF,X
C6A6: 7D 1C 00     ADC  $001C,X
C6A9: 63 80        RRA  ($80,X)
C6AB: E3 00        ISB  ($00,X)
C6AD: 63 80        RRA  ($80,X)
C6AF: E3 00        ISB  ($00,X)
C6B1: 63 80        RRA  ($80,X)
C6B3: E3 00        ISB  ($00,X)
C6B5: 63 80        RRA  ($80,X)
C6B7: E3 00        ISB  ($00,X)
C6B9: 63 80        RRA  ($80,X)
C6BB: E3 00        ISB  ($00,X)
C6BD: 63 80        RRA  ($80,X)
C6BF: E3 00        ISB  ($00,X)
C6C1: 63 C1        RRA  ($C1,X)
C6C3: A3 00        LAX  ($00,X)
C6C5: 63 80        RRA  ($80,X)
C6C7: E3 00        ISB  ($00,X)
C6C9: 63 80        RRA  ($80,X)
C6CB: E3 00        ISB  ($00,X)
C6CD: 63 80        RRA  ($80,X)
C6CF: E3 00        ISB  ($00,X)
C6D1: 63 80        RRA  ($80,X)
C6D3: E3 00        ISB  ($00,X)
C6D5: 63 80        RRA  ($80,X)
C6D7: E3 00        ISB  ($00,X)
C6D9: 63 80        RRA  ($80,X)
C6DB: E3 00        ISB  ($00,X)
C6DD: 63 80        RRA  ($80,X)
C6DF: E3 00        ISB  ($00,X)
C6E1: 63 E3        RRA  ($E3,X)
C6E3: E3 00        ISB  ($00,X)
C6E5: 63 80        RRA  ($80,X)
C6E7: E3 23        ISB  ($23,X)
C6E9: 63 80        RRA  ($80,X)
C6EB: E3 00        ISB  ($00,X)
C6ED: 63 80        RRA  ($80,X)
C6EF: E3 00        ISB  ($00,X)
C6F1: 63 80        RRA  ($80,X)
C6F3: E3 00        ISB  ($00,X)
C6F5: 63 80        RRA  ($80,X)
C6F7: E3 00        ISB  ($00,X)
C6F9: 63 80        RRA  ($80,X)
C6FB: E3 00        ISB  ($00,X)
C6FD: 63 80        RRA  ($80,X)
C6FF: E3 00        ISB  ($00,X)
C701: 63 80        RRA  ($80,X)
C703: E3 00        ISB  ($00,X)
C705: 63 80        RRA  ($80,X)
C707: E3 00        ISB  ($00,X)
C709: 63 80        RRA  ($80,X)
C70B: E3 00        ISB  ($00,X)
C70D: 63 80        RRA  ($80,X)
C70F: E3 41        ISB  ($41,X)
C711: 63 E3        RRA  ($E3,X)
C713: E3 61        ISB  ($61,X)
C715: 63 82        RRA  ($82,X)
C717: E3 00        ISB  ($00,X)
C719: 63 E3        RRA  ($E3,X)
C71B: E3 63        ISB  ($63,X)
C71D: 63 80        RRA  ($80,X)
C71F: 80 00        NOP  #$00
C721: 63 82        RRA  ($82,X)
C723: E3 00        ISB  ($00,X)
C725: 63 82        RRA  ($82,X)
C727: E3 7F        ISB  ($7F,X)
C729: 1C FF 9C     NOP  $9CFF,X
C72C: 7F 1C FF     RRA  $FF1C,X
C72F: 9C 7F 1C     SHY  $1C7F,X
C732: FF 9C 7F     ISB  $7F9C,X
C735: 1C FF 9C     NOP  $9CFF,X
C738: 7F 1C FF     RRA  $FF1C,X
C73B: 9C 7F 1C     SHY  $1C7F,X
C73E: FF 9C 7F     ISB  $7F9C,X
C741: 1C BC 9C     NOP  $9CBC,X
C744: 7F 1C FF     RRA  $FF1C,X
C747: 9C 7F 1C     SHY  $1C7F,X
C74A: FF 9C 7F     ISB  $7F9C,X
C74D: 1C FF 9C     NOP  $9CFF,X
C750: 7F 1C FF     RRA  $FF1C,X
C753: 9C 7F 1C     SHY  $1C7F,X
C756: FF 9C 7F     ISB  $7F9C,X
C759: 1C FF 9C     NOP  $9CFF,X
C75C: 7F 1C FF     RRA  $FF1C,X
C75F: 9C 7F 1C     SHY  $1C7F,X
C762: 9C 9C 7F     SHY  $7F9C,X
C765: 1C FF 9C     NOP  $9CFF,X
C768: 1C 1C FF     NOP  $FF1C,X
C76B: 9C 3F 1C     SHY  $1C3F,X
C76E: FF 9C 7F     ISB  $7F9C,X
C771: 1C FF 9C     NOP  $9CFF,X
C774: 7F 1C FF     RRA  $FF1C,X
C777: 9C 7F 1C     SHY  $1C7F,X
C77A: FF 9C 7F     ISB  $7F9C,X
C77D: 1C FF 9C     NOP  $9CFF,X
C780: 7F 1C FF     RRA  $FF1C,X
C783: 9C 7F 1C     SHY  $1C7F,X
C786: FF 9C 7F     ISB  $7F9C,X
C789: 1C FF 9C     NOP  $9CFF,X
C78C: 7F 1C FF     RRA  $FF1C,X
C78F: 9C 3E 1C     SHY  $1C3E,X
C792: 9C 9C 1E     SHY  $1E9C,X
C795: 1C FD 9C     NOP  $9CFD,X
C798: 7F 1C 9C     RRA  $9C1C,X
C79B: 9C 1C 1C     SHY  $1C1C,X
C79E: FF FF 7F     ISB  $7FFF,X
C7A1: 1C FD 9C     NOP  $9CFD,X
C7A4: 7F 1C FD     RRA  $FD1C,X
C7A7: 9C 00 00     SHY  $0000,X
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
