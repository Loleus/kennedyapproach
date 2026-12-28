C580: 01 2C        ORA  ($2C,X)
C582: 09 28        ORA  #$28
C584: 2F           ???  
C585: 21 07        AND  ($07,X)
C587: 67           ???  
C588: 3D 16 07     AND  $0716,X
C58B: 47           ???  
C58C: 2F           ???  
C58D: 13           ???  
C58E: 0A           ASL  
C58F: 68           PLA  
C590: 25 0F        AND  $0F
C592: 07           ???  
C593: 28           PLP  
C594: 30 00        BMI  $C596
C596: 09 88        ORA  #$88
C598: 0A           ASL  
C599: F3           ???  
C59A: 0B           ???  
C59B: 88           DEY  
C59C: 08           PHP  
C59D: F1 09        SBC  ($09),Y
C59F: 28           PLP  
C5A0: 1A           ???  
C5A1: EA           NOP  
C5A2: 0A           ASL  
C5A3: 28           PLP  
C5A4: 10 E0        BPL  $C586
C5A6: 09 88        ORA  #$88
C5A8: 08           PHP  
C5A9: DD 07 08     CMP  $0807,X
C5AC: 0F           ???  
C5AD: D9 09 28     CMP  $2809,Y
C5B0: 0A           ASL  
C5B1: C7           ???  
C5B2: 0C           ???  
C5B3: 48           PHA  
C5B4: 06 BF        ASL  $BF
C5B6: 09 88        ORA  #$88
C5B8: 1D A8 0A     ORA  $0AA8,X
C5BB: 08           PHP  
C5BC: 0A           ASL  
C5BD: 77           ???  
C5BE: 0D A9 0E     ORA  $0EA9
C5C1: 71 0C        ADC  ($0C),Y
C5C3: 49 1D        EOR  #$1D
C5C5: 6A           ROR  
C5C6: 0E 88 0C     ASL  $0C88
C5C9: 53           ???  
C5CA: 0D 47 18     ORA  $1847
C5CD: 44           ???  
C5CE: 0C           ???  
C5CF: 29 0D        AND  #$0D
C5D1: 41 0D        EOR  ($0D,X)
C5D3: 47           ???  
C5D4: 0E 31 0F     ASL  $0F31
C5D7: 27           ???  
C5D8: 1D 2E 0C     ORA  $0C2E,X
C5DB: 08           PHP  
C5DC: 0E 2B 0F     ASL  $0F2B
C5DF: 48           PHA  
C5E0: 0B           ???  
C5E1: 23           ???  
C5E2: 0D 47 0F     ORA  $0F47
C5E5: 17           ???  
C5E6: 0F           ???  
C5E7: 27           ???  
C5E8: 1D 0E 0F     ORA  $0F0E,X
C5EB: 27           ???  
C5EC: FF           ???  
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
C62A: 04           ???  
C62B: 00           BRK  
C62C: E3           ???  
C62D: D0 0C        BNE  $C63B
C62F: 00           BRK  
C630: FF           ???  
C631: FD 1C 00     SBC  $001C,X
C634: E3           ???  
C635: 80           ???  
C636: 1C           ???  
C637: 67           ???  
C638: FF           ???  
C639: 9C           ???  
C63A: 7F           ???  
C63B: 00           BRK  
C63C: FF           ???  
C63D: FF           ???  
C63E: 1C           ???  
C63F: 04           ???  
C640: E3           ???  
C641: 9C           ???  
C642: 0C           ???  
C643: 10 9C        BPL  $C5E1
C645: F3           ???  
C646: 1C           ???  
C647: 6F           ???  
C648: 8C 98 7F     STY  $7F98
C64B: 00           BRK  
C64C: E3           ???  
C64D: 84 1C        STY  $1C
C64F: 00           BRK  
C650: E3           ???  
C651: 94 77        STY  $77,X
C653: 1C           ???  
C654: E7           ???  
C655: 9C           ???  
C656: 7F           ???  
C657: 00           BRK  
C658: FF           ???  
C659: 9C           ???  
C65A: 7F           ???  
C65B: 1C           ???  
C65C: FF           ???  
C65D: 9C           ???  
C65E: 5F           ???  
C65F: 1C           ???  
C660: F3           ???  
C661: 9C           ???  
C662: 76 40        ROR  $40,X
C664: F7           ???  
C665: 9C           ???  
C666: 63           ???  
C667: 1C           ???  
C668: FF           ???  
C669: 80           ???  
C66A: 67           ???  
C66B: 04           ???  
C66C: EF           ???  
C66D: 94 7F        STY  $7F,X
C66F: 00           BRK  
C670: FF           ???  
C671: 9C           ???  
C672: 63           ???  
C673: 14           ???  
C674: FF           ???  
C675: 9C           ???  
C676: 7F           ???  
C677: 08           PHP  
C678: E3           ???  
C679: 9C           ???  
C67A: 7F           ???  
C67B: 1C           ???  
C67C: E3           ???  
C67D: 9C           ???  
C67E: 7F           ???  
C67F: 00           BRK  
C680: FF           ???  
C681: 9C           ???  
C682: 63           ???  
C683: 1C           ???  
C684: FF           ???  
C685: 9C           ???  
C686: 7F           ???  
C687: 55 E7        EOR  $E7,X
C689: 9C           ???  
C68A: 63           ???  
C68B: 08           PHP  
C68C: FF           ???  
C68D: 80           ???  
C68E: 63           ???  
C68F: 00           BRK  
C690: F7           ???  
C691: 80           ???  
C692: 63           ???  
C693: 00           BRK  
C694: FF           ???  
C695: 94 77        STY  $77,X
C697: 00           BRK  
C698: FF           ???  
C699: 9C           ???  
C69A: 63           ???  
C69B: 1C           ???  
C69C: FF           ???  
C69D: 98           TYA  
C69E: 63           ???  
C69F: 1C           ???  
C6A0: EF           ???  
C6A1: 9C           ???  
C6A2: 67           ???  
C6A3: 04           ???  
C6A4: 84 9C        STY  $9C
C6A6: 63           ???  
C6A7: 00           BRK  
C6A8: 8C 7F FF     STY  $FF7F
C6AB: E7           ???  
C6AC: 04           ???  
C6AD: 3E E3 FB     ROL  $FBE3,X
C6B0: 0C           ???  
C6B1: 06 E3        ASL  $E3
C6B3: EF           ???  
C6B4: 0C           ???  
C6B5: 67           ???  
C6B6: E3           ???  
C6B7: 94 00        STY  $00,X
C6B9: 60           RTS  
C6BA: 80           ???  
C6BB: FF           ???  
C6BC: 00           BRK  
C6BD: 1C           ???  
C6BE: E3           ???  
C6BF: FA           ???  
C6C0: 18           CLC  
C6C1: 63           ???  
C6C2: E7           ???  
C6C3: FF           ???  
C6C4: 67           ???  
C6C5: 08           PHP  
C6C6: EF           ???  
C6C7: 9C           ???  
C6C8: 7B           ???  
C6C9: 77           ???  
C6CA: 80           ???  
C6CB: FF           ???  
C6CC: 00           BRK  
C6CD: 63           ???  
C6CE: E3           ???  
C6CF: EB           ???  
C6D0: 14           ???  
C6D1: 63           ???  
C6D2: 80           ???  
C6D3: E3           ???  
C6D4: 00           BRK  
C6D5: 63           ???  
C6D6: 80           ???  
C6D7: E3           ???  
C6D8: 00           BRK  
C6D9: 63           ???  
C6DA: 80           ???  
C6DB: F7           ???  
C6DC: 00           BRK  
C6DD: 63           ???  
C6DE: A0 E3        LDY  #$E3
C6E0: 10 63        BPL  $C745
C6E2: DC           ???  
C6E3: 83           ???  
C6E4: 00           BRK  
C6E5: 63           ???  
C6E6: 80           ???  
C6E7: BA           TSX  
C6E8: 00           BRK  
C6E9: 7B           ???  
C6EA: 9C           ???  
C6EB: F7           ???  
C6EC: 00           BRK  
C6ED: 7F           ???  
C6EE: 80           ???  
C6EF: FF           ???  
C6F0: 00           BRK  
C6F1: 63           ???  
C6F2: 80           ???  
C6F3: E3           ???  
C6F4: 00           BRK  
C6F5: 67           ???  
C6F6: 80           ???  
C6F7: F7           ???  
C6F8: 00           BRK  
C6F9: 67           ???  
C6FA: 9C           ???  
C6FB: E7           ???  
C6FC: 10 63        BPL  $C761
C6FE: 80           ???  
C6FF: E3           ???  
C700: 04           ???  
C701: 63           ???  
C702: 80           ???  
C703: E7           ???  
C704: 10 67        BPL  $C76D
C706: 80           ???  
C707: 82           ???  
C708: 18           CLC  
C709: 6B           ???  
C70A: 80           ???  
C70B: E3           ???  
C70C: 00           BRK  
C70D: 63           ???  
C70E: 88           DEY  
C70F: E7           ???  
C710: 1C           ???  
C711: 63           ???  
C712: 84 FB        STY  $FB
C714: 00           BRK  
C715: 63           ???  
C716: 98           TYA  
C717: E3           ???  
C718: 00           BRK  
C719: 63           ???  
C71A: 9C           ???  
C71B: E2           ???  
C71C: 00           BRK  
C71D: 6F           ???  
C71E: 9C           ???  
C71F: E3           ???  
C720: 00           BRK  
C721: 63           ???  
C722: 94 E3        STY  $E3,X
C724: 77           ???  
C725: 77           ???  
C726: 9C           ???  
C727: FF           ???  
C728: EF           ???  
C729: 18           CLC  
C72A: 84 84        STY  $84
C72C: 63           ???  
C72D: 50 8C        BVC  $C6BB
C72F: 80           ???  
C730: 7F           ???  
C731: 7D 9C 98     ADC  $989C,X
C734: 63           ???  
C735: 00           BRK  
C736: 9C           ???  
C737: E7           ???  
C738: 7F           ???  
C739: 1E FF 80     ASL  $80FF,X
C73C: 7F           ???  
C73D: 7F           ???  
C73E: 9C           ???  
C73F: 84 63        STY  $63
C741: 1C           ???  
C742: 9C           ???  
C743: 90 1C        BCC  $C761
C745: 73           ???  
C746: 9C           ???  
C747: EF           ???  
C748: 0C           ???  
C749: 18           CLC  
C74A: FF           ???  
C74B: 80           ???  
C74C: 63           ???  
C74D: 04           ???  
C74E: 9C           ???  
C74F: 90 73        BCC  $C7C4
C751: 1C           ???  
C752: F7           ???  
C753: 9C           ???  
C754: 67           ???  
C755: 1C           ???  
C756: FF           ???  
C757: 80           ???  
C758: 7F           ???  
C759: 1C           ???  
C75A: FF           ???  
C75B: 9C           ???  
C75C: 7F           ???  
C75D: 1C           ???  
C75E: DF           ???  
C75F: 9C           ???  
C760: 73           ???  
C761: 1C           ???  
C762: F7           ???  
C763: C0 77        CPY  #$77
C765: 1C           ???  
C766: E3           ???  
C767: 9C           ???  
C768: 7F           ???  
C769: 00           BRK  
C76A: E7           ???  
C76B: 8C 6F 14     STY  $146F
C76E: FF           ???  
C76F: 80           ???  
C770: 7F           ???  
C771: 1C           ???  
C772: E3           ???  
C773: 94 7F        STY  $7F,X
C775: 1C           ???  
C776: FF           ???  
C777: 88           DEY  
C778: 63           ???  
C779: 1C           ???  
C77A: FF           ???  
C77B: 9C           ???  
C77C: 73           ???  
C77D: 1C           ???  
C77E: FF           ???  
C77F: 80           ???  
C780: 7F           ???  
C781: 1C           ???  
C782: E3           ???  
C783: 9C           ???  
C784: 7F           ???  
C785: 1C           ???  
C786: FF           ???  
C787: D5 67        CMP  $67,X
C789: 1C           ???  
C78A: E7           ???  
C78B: 8C 7F 00     STY  $007F
C78E: F3           ???  
C78F: 80           ???  
C790: 77           ???  
C791: 00           BRK  
C792: E3           ???  
C793: 80           ???  
C794: 7F           ???  
C795: 14           ???  
C796: F7           ???  
C797: 80           ???  
C798: 7F           ???  
C799: 1C           ???  
C79A: E3           ???  
C79B: 9D 7F 18     STA  $187F,X
C79E: E3           ???  
C79F: 9C           ???  
C7A0: 7F           ???  
C7A1: 1C           ???  
C7A2: E7           ???  
C7A3: 84 04        STY  $04
C7A5: 1C           ???  
C7A6: E3           ???  
C7A7: 80           ???  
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
C7C6: 3C           ???  
C7C7: 00           BRK  
C7C8: 00           BRK  
C7C9: FC           ???  
C7CA: 00           BRK  
C7CB: 00           BRK  
C7CC: FC           ???  
C7CD: 00           BRK  
C7CE: 00           BRK  
C7CF: 18           CLC  
C7D0: 00           BRK  
C7D1: 00           BRK  
C7D2: 3C           ???  
C7D3: 00           BRK  
C7D4: 00           BRK  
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