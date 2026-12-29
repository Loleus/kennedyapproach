C580: 05 02        ORA  $02
C582: AC FF 00     LDY  $00FF
C585: 00           BRK  
C586: FF FF 00     ISB  $00FF,X
C589: 00           BRK  
C58A: FF FF 00     ISB  $00FF,X
C58D: 00           BRK  
C58E: FF FF 4F     ISB  $4FFF,X
C591: 51 00        EOR  ($00),Y
C593: 88           DEY  
C594: 43 47        SRE  ($47,X)
C596: 04 08        NOP  $08
C598: 45 3D        EOR  $3D
C59A: 05 08        ORA  $08
C59C: 54 26        NOP  $26,X
C59E: 02           JAM  
C59F: 2A           ROL  A
C5A0: 54 18        NOP  $18,X
C5A2: 03 4C        SLO  ($4C,X)
C5A4: 5D 00 02     EOR  $0200,X
C5A7: 08           PHP  
C5A8: 3D EA 03     AND  $03EA,X
C5AB: 6B 2A        ARR  #$2A
C5AD: D7 01        DCP  $01,X
C5AF: 88           DEY  
C5B0: 29 C3        AND  #$C3
C5B2: 06 88        ASL  $88
C5B4: 31 B8        AND  ($B8),Y
C5B6: 07 48        SLO  $48
C5B8: 3D 96 07     AND  $0796,X
C5BB: 88           DEY  
C5BC: 3D 8A 03     AND  $038A,X
C5BF: 0C 24 63     NOP  $6324
C5C2: CB 28        SBX  #$28
C5C4: 3A           NOP  
C5C5: 50 0A        BVC  $C5D1
C5C7: 88           DEY  
C5C8: 27 33        RLA  $33
C5CA: 0D 67 3D     ORA  $3D67
C5CD: 0E 08 88     ASL  $8808
C5D0: 33 00        RLA  ($00),Y
C5D2: 0D 67 13     ORA  $1367
C5D5: F4 09        NOP  $09,X
C5D7: 88           DEY  
C5D8: 1A           NOP  
C5D9: EA           NOP  
C5DA: 0B 27        ANC  #$27
C5DC: 13 E0        SLO  ($E0),Y
C5DE: 51 48        EOR  ($48),Y
C5E0: 1D C8 0C     ORA  $0CC8,X
C5E3: 88           DEY  
C5E4: 05 BB        ORA  $BB
C5E6: 12           JAM  
C5E7: 08           PHP  
C5E8: 1A           NOP  
C5E9: B4 0B        LDY  $0B,X
C5EB: 07 06        SLO  $06
C5ED: AD 11 0A     LDA  $0A11
C5F0: 16 94        ASL  $94,X
C5F2: 13 88        SLO  ($88),Y
C5F4: 16 88        ASL  $88,X
C5F6: 0F 88 1D     SLO  $1D88
C5F9: 7E 14 08     ROR  $0814,X
C5FC: 1A           NOP  
C5FD: 4E 10 88     LSR  $8810
C600: 1A           NOP  
C601: 46 0E        LSR  $0E
C603: 68           PLA  
C604: 1D 36 0E     ORA  $0E36,X
C607: 67 1A        RRA  $1A
C609: 2C 17 08     BIT  $0817
C60C: 13 14        SLO  ($14),Y
C60E: 0E 67 FF     ASL  $FF67
C611: 2A           ROL  A
C612: 0F 28 0C     SLO  $0C28
C615: 25 15        AND  $15
C617: 08           PHP  
C618: 1D 1E 14     ORA  $141E,X
C61B: A8           TAY  
C61C: 16 10        ASL  $10,X
C61E: 17 08        SLO  $08,X
C620: FF FF 00     ISB  $00FF,X
C623: 00           BRK  
C624: FF FF 00     ISB  $00FF,X
C627: 00           BRK  
C628: FF FF 00     ISB  $00FF,X
C62B: 00           BRK  
C62C: FF FF 00     ISB  $00FF,X
C62F: 00           BRK  
C630: FF FF 00     ISB  $00FF,X
C633: 00           BRK  
C634: FF FF 00     ISB  $00FF,X
C637: 00           BRK  
C638: FF FF 00     ISB  $00FF,X
C63B: 00           BRK  
C63C: FF FF 00     ISB  $00FF,X
C63F: C8           INY  
C640: FF B6 00     ISB  $00B6,X
C643: 00           BRK  
C644: FF FF 00     ISB  $00FF,X
C647: 00           BRK  
C648: FF FF 00     ISB  $00FF,X
C64B: 00           BRK  
C64C: FF FF 00     ISB  $00FF,X
C64F: 00           BRK  
C650: FF FF 00     ISB  $00FF,X
C653: 00           BRK  
C654: FF FF 00     ISB  $00FF,X
C657: 00           BRK  
C658: FF FF 00     ISB  $00FF,X
C65B: 00           BRK  
C65C: FF FF 00     ISB  $00FF,X
C65F: 00           BRK  
C660: FF FF 00     ISB  $00FF,X
C663: 01 FF        ORA  ($FF,X)
C665: FF 00 00     ISB  $0000,X
C668: FF FF 00     ISB  $00FF,X
C66B: 00           BRK  
C66C: FF FF 00     ISB  $00FF,X
C66F: 00           BRK  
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
C68B: 00           BRK  
C68C: FF FF 00     ISB  $00FF,X
C68F: 00           BRK  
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
C6A8: FF FF 00     ISB  $00FF,X
C6AB: 00           BRK  
C6AC: FF FF 00     ISB  $00FF,X
C6AF: 00           BRK  
C6B0: FF FF 00     ISB  $00FF,X
C6B3: 00           BRK  
C6B4: FF FF 00     ISB  $00FF,X
C6B7: 00           BRK  
C6B8: FF FF 00     ISB  $00FF,X
C6BB: 00           BRK  
C6BC: FF 7F 00     ISB  $007F,X
C6BF: 68           PLA  
C6C0: FF B6 00     ISB  $00B6,X
C6C3: 00           BRK  
C6C4: FF FF 00     ISB  $00FF,X
C6C7: 00           BRK  
C6C8: FF FF 00     ISB  $00FF,X
C6CB: 00           BRK  
C6CC: FF FF 00     ISB  $00FF,X
C6CF: 00           BRK  
C6D0: FF FF 00     ISB  $00FF,X
C6D3: 00           BRK  
C6D4: FF FF 00     ISB  $00FF,X
C6D7: 00           BRK  
C6D8: FF FF 00     ISB  $00FF,X
C6DB: 00           BRK  
C6DC: FF FF 00     ISB  $00FF,X
C6DF: 00           BRK  
C6E0: FF FF 00     ISB  $00FF,X
C6E3: 01 FF        ORA  ($FF,X)
C6E5: FF 00 00     ISB  $0000,X
C6E8: FF FF 00     ISB  $00FF,X
C6EB: 00           BRK  
C6EC: FF FF 00     ISB  $00FF,X
C6EF: 00           BRK  
C6F0: FF FF 00     ISB  $00FF,X
C6F3: 00           BRK  
C6F4: FF FF 00     ISB  $00FF,X
C6F7: 00           BRK  
C6F8: FF FF 00     ISB  $00FF,X
C6FB: 00           BRK  
C6FC: FF FF 00     ISB  $00FF,X
C6FF: 00           BRK  
C700: 00           BRK  
C701: 00           BRK  
C702: FF FF 00     ISB  $00FF,X
C705: 00           BRK  
C706: FF FF 00     ISB  $00FF,X
C709: 00           BRK  
C70A: FF FF 00     ISB  $00FF,X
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
C73E: FF 37 00     ISB  $0037,X
C741: 49 FF        EOR  #$FF
C743: FF 00 00     ISB  $0000,X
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
C762: FF FE 00     ISB  $00FE,X
C765: 00           BRK  
C766: FF FF 00     ISB  $00FF,X
C769: 00           BRK  
C76A: FF FF 00     ISB  $00FF,X
C76D: 00           BRK  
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
C78A: FF FF 00     ISB  $00FF,X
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
C7AA: FF FF 00     ISB  $00FF,X
C7AD: 00           BRK  
C7AE: FF FF 00     ISB  $00FF,X
C7B1: 00           BRK  
C7B2: FF FF 00     ISB  $00FF,X
C7B5: 00           BRK  
C7B6: FF FF 00     ISB  $00FF,X
C7B9: 00           BRK  
C7BA: FF FF 00     ISB  $00FF,X
C7BD: 80 FF        NOP  #$FF
C7BF: D7 00        DCP  $00,X
C7C1: 49 FF        EOR  #$FF
C7C3: FF 00 00     ISB  $0000,X
C7C6: FF FF 00     ISB  $00FF,X
C7C9: 00           BRK  
C7CA: FF FF 00     ISB  $00FF,X
C7CD: 00           BRK  
C7CE: FF FF 00     ISB  $00FF,X
C7D1: 00           BRK  
C7D2: FF FF 00     ISB  $00FF,X
C7D5: 00           BRK  
C7D6: FF FF 00     ISB  $00FF,X
C7D9: 00           BRK  
C7DA: FF FF 00     ISB  $00FF,X
C7DD: 00           BRK  
C7DE: FF FF 00     ISB  $00FF,X
C7E1: 00           BRK  
C7E2: FF FE 00     ISB  $00FE,X
C7E5: 00           BRK  
C7E6: FF FF 00     ISB  $00FF,X
C7E9: 00           BRK  
C7EA: FF FF 00     ISB  $00FF,X
C7ED: 00           BRK  
C7EE: FF FF 00     ISB  $00FF,X
C7F1: 00           BRK  
C7F2: FF FF 00     ISB  $00FF,X
C7F5: 00           BRK  
C7F6: FF FF 00     ISB  $00FF,X
C7F9: 00           BRK  
C7FA: FF FF 00     ISB  $00FF,X
C7FD: 00           BRK  
C7FE: FF          .BYTE $FF
C7FF: FF          .BYTE $FF
