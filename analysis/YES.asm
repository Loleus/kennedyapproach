C580: 03           ???  
C581: 68           PLA  
C582: 07           ???  
C583: 49 3D        EOR  #$3D
C585: 50 09        BVC  $C590
C587: 88           DEY  
C588: 35 48        AND  $48,X
C58A: 07           ???  
C58B: 28           PLP  
C58C: 36 42        ROL  $42,X
C58E: 03           ???  
C58F: 88           DEY  
C590: 38           SEC  
C591: 32           ???  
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
C5A8: 17           ???  
C5A9: 9A           TXS  
C5AA: 0D 88 07     ORA  $0788
C5AD: 85 05        STA  $05
C5AF: 88           DEY  
C5B0: 18           CLC  
C5B1: 76 0D        ROR  $0D,X
C5B3: 48           PHA  
C5B4: 17           ???  
C5B5: 64           ???  
C5B6: 0A           ASL  
C5B7: 88           DEY  
C5B8: 18           CLC  
C5B9: 5A           ???  
C5BA: 0D A8 1A     ORA  $1AA8
C5BD: 52           ???  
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
C600: 07           ???  
C601: 7B           ???  
C602: 10 08        BPL  $C60C
C604: 00           BRK  
C605: 63           ???  
C606: 0E 29 10     ASL  $1029
C609: 5E 11 28     LSR  $2811,X
C60C: 12           ???  
C60D: 56 0E        LSR  $0E,X
C60F: 07           ???  
C610: 1D 2E 12     ORA  $122E,X
C613: 88           DEY  
C614: 12           ???  
C615: 2C 11 08     BIT  $0811
C618: 1D 28 14     ORA  $1428,X
C61B: 88           DEY  
C61C: 1D 22 14     ORA  $1422,X
C61F: 28           PLP  
C620: 0F           ???  
C621: 1F           ???  
C622: 09 27        ORA  #$27
C624: 1D 1C 11     ORA  $111C,X
C627: 08           PHP  
C628: FF           ???  
C629: F7           ???  
C62A: 1C           ???  
C62B: 63           ???  
C62C: E3           ???  
C62D: 80           ???  
C62E: 00           BRK  
C62F: 14           ???  
C630: FF           ???  
C631: 9C           ???  
C632: 7F           ???  
C633: 00           BRK  
C634: F7           ???  
C635: 90 63        BCC  $C69A
C637: 00           BRK  
C638: FF           ???  
C639: 9C           ???  
C63A: 63           ???  
C63B: 00           BRK  
C63C: FF           ???  
C63D: FF           ???  
C63E: 00           BRK  
C63F: 00           BRK  
C640: E3           ???  
C641: 9C           ???  
C642: 77           ???  
C643: 10 9C        BPL  $C5E1
C645: FF           ???  
C646: 1C           ???  
C647: 6B           ???  
C648: E3           ???  
C649: 9C           ???  
C64A: 7F           ???  
C64B: 00           BRK  
C64C: 84 9C        STY  $9C
C64E: 6B           ???  
C64F: 00           BRK  
C650: E2           ???  
C651: E3           ???  
C652: 04           ???  
C653: 1C           ???  
C654: FF           ???  
C655: FF           ???  
C656: 7F           ???  
C657: 00           BRK  
C658: FF           ???  
C659: 9C           ???  
C65A: 7F           ???  
C65B: 1C           ???  
C65C: FF           ???  
C65D: E3           ???  
C65E: 73           ???  
C65F: 1C           ???  
C660: E1 9C        SBC  ($9C,X)
C662: 1C           ???  
C663: 00           BRK  
C664: 84 FF        STY  $FF
C666: 7F           ???  
C667: 41 EF        EOR  ($EF,X)
C669: 84 7F        STY  $7F
C66B: 67           ???  
C66C: FF           ???  
C66D: 80           ???  
C66E: 7F           ???  
C66F: 00           BRK  
C670: E3           ???  
C671: FF           ???  
C672: 7F           ???  
C673: 00           BRK  
C674: 9C           ???  
C675: 9C           ???  
C676: 7F           ???  
C677: 14           ???  
C678: E3           ???  
C679: 9C           ???  
C67A: 7F           ???  
C67B: 1C           ???  
C67C: 9C           ???  
C67D: 9C           ???  
C67E: 7F           ???  
C67F: 00           BRK  
C680: 9C           ???  
C681: FF           ???  
C682: 7F           ???  
C683: 7F           ???  
C684: 9C           ???  
C685: FF           ???  
C686: 7F           ???  
C687: 1C           ???  
C688: 80           ???  
C689: 9C           ???  
C68A: 33           ???  
C68B: 1C           ???  
C68C: FF           ???  
C68D: FC           ???  
C68E: 6B           ???  
C68F: 00           BRK  
C690: FF           ???  
C691: 80           ???  
C692: 67           ???  
C693: 1C           ???  
C694: FF           ???  
C695: 9C           ???  
C696: 6B           ???  
C697: 00           BRK  
C698: FF           ???  
C699: 9C           ???  
C69A: 63           ???  
C69B: 1C           ???  
C69C: FF           ???  
C69D: FF           ???  
C69E: 77           ???  
C69F: 14           ???  
C6A0: FF           ???  
C6A1: 9C           ???  
C6A2: 77           ???  
C6A3: 00           BRK  
C6A4: 80           ???  
C6A5: FF           ???  
C6A6: 14           ???  
C6A7: 63           ???  
C6A8: 63           ???  
C6A9: 1C           ???  
C6AA: FF           ???  
C6AB: 94 00        STY  $00,X
C6AD: 7F           ???  
C6AE: E3           ???  
C6AF: EB           ???  
C6B0: 00           BRK  
C6B1: 63           ???  
C6B2: 80           ???  
C6B3: FB           ???  
C6B4: 0C           ???  
C6B5: 63           ???  
C6B6: 80           ???  
C6B7: FB           ???  
C6B8: 00           BRK  
C6B9: 63           ???  
C6BA: 9C           ???  
C6BB: FF           ???  
C6BC: 00           BRK  
C6BD: 00           BRK  
C6BE: E3           ???  
C6BF: FF           ???  
C6C0: 00           BRK  
C6C1: 63           ???  
C6C2: 9C           ???  
C6C3: F7           ???  
C6C4: 7F           ???  
C6C5: 1C           ???  
C6C6: FF           ???  
C6C7: 9C           ???  
C6C8: 00           BRK  
C6C9: 63           ???  
C6CA: 80           ???  
C6CB: FF           ???  
C6CC: 63           ???  
C6CD: 63           ???  
C6CE: 80           ???  
C6CF: E3           ???  
C6D0: 5D 00 EB     EOR  $EB00,X
C6D3: E3           ???  
C6D4: 00           BRK  
C6D5: 00           BRK  
C6D6: 80           ???  
C6D7: E3           ???  
C6D8: 00           BRK  
C6D9: 63           ???  
C6DA: 9C           ???  
C6DB: E3           ???  
C6DC: 08           PHP  
C6DD: 00           BRK  
C6DE: 80           ???  
C6DF: E3           ???  
C6E0: DE 7F E3     DEC  $E37F,X
C6E3: FF           ???  
C6E4: 7F           ???  
C6E5: 1C           ???  
C6E6: 8C 9E 00     STY  $009E
C6E9: 60           RTS  
C6EA: 9C           ???  
C6EB: 80           ???  
C6EC: 18           CLC  
C6ED: 63           ???  
C6EE: 80           ???  
C6EF: FF           ???  
C6F0: 04           ???  
C6F1: 00           BRK  
C6F2: 88           DEY  
C6F3: FF           ???  
C6F4: 63           ???  
C6F5: 63           ???  
C6F6: 80           ???  
C6F7: FF           ???  
C6F8: 00           BRK  
C6F9: 63           ???  
C6FA: 94 FF        STY  $FF,X
C6FC: 63           ???  
C6FD: 63           ???  
C6FE: 80           ???  
C6FF: FF           ???  
C700: 63           ???  
C701: 00           BRK  
C702: 80           ???  
C703: 80           ???  
C704: 63           ???  
C705: 00           BRK  
C706: 9C           ???  
C707: FF           ???  
C708: 6B           ???  
C709: 63           ???  
C70A: E0 E3        CPX  #$E3
C70C: 1C           ???  
C70D: 03           ???  
C70E: 9C           ???  
C70F: E3           ???  
C710: 08           PHP  
C711: 63           ???  
C712: 98           TYA  
C713: FB           ???  
C714: 00           BRK  
C715: 63           ???  
C716: 9C           ???  
C717: FF           ???  
C718: 14           ???  
C719: 63           ???  
C71A: 98           TYA  
C71B: E3           ???  
C71C: 00           BRK  
C71D: 00           BRK  
C71E: 84 E3        STY  $E3
C720: 00           BRK  
C721: 6B           ???  
C722: 9C           ???  
C723: BE 7F 1C     LDX  $1C7F,Y
C726: FF           ???  
C727: 88           DEY  
C728: 1C           ???  
C729: 77           ???  
C72A: 9C           ???  
C72B: E3           ???  
C72C: 63           ???  
C72D: 00           BRK  
C72E: 80           ???  
C72F: 94 7F        STY  $7F,X
C731: 1C           ???  
C732: FF           ???  
C733: 80           ???  
C734: 77           ???  
C735: 10 E3        BPL  $C71A
C737: 80           ???  
C738: 7F           ???  
C739: 1C           ???  
C73A: E3           ???  
C73B: 80           ???  
C73C: 7F           ???  
C73D: 7F           ???  
C73E: 90 80        BCC  $C6C0
C740: 63           ???  
C741: 1C           ???  
C742: F7           ???  
C743: 90 1C        BCC  $C761
C745: 7F           ???  
C746: 9C           ???  
C747: FB           ???  
C748: 63           ???  
C749: 1C           ???  
C74A: FF           ???  
C74B: 80           ???  
C74C: 04           ???  
C74D: 1C           ???  
C74E: EB           ???  
C74F: 80           ???  
C750: 73           ???  
C751: 63           ???  
C752: 88           DEY  
C753: 9C           ???  
C754: 7F           ???  
C755: 7F           ???  
C756: FF           ???  
C757: 80           ???  
C758: 7F           ???  
C759: 1C           ???  
C75A: FF           ???  
C75B: 9C           ???  
C75C: 7F           ???  
C75D: 63           ???  
C75E: FB           ???  
C75F: 9C           ???  
C760: 61 1C        ADC  ($1C,X)
C762: 9C           ???  
C763: 90 04        BCC  $C769
C765: 7F           ???  
C766: FF           ???  
C767: C1 6F        CMP  ($6F,X)
C769: 07           ???  
C76A: FF           ???  
C76B: E7           ???  
C76C: 7F           ???  
C76D: 00           BRK  
C76E: FF           ???  
C76F: 80           ???  
C770: 63           ???  
C771: 7F           ???  
C772: FF           ???  
C773: 80           ???  
C774: 1C           ???  
C775: 1C           ???  
C776: FF           ???  
C777: 94 63        STY  $63,X
C779: 1C           ???  
C77A: FF           ???  
C77B: 9C           ???  
C77C: 1C           ???  
C77D: 1C           ???  
C77E: FF           ???  
C77F: 80           ???  
C780: 1C           ???  
C781: 7F           ???  
C782: FF           ???  
C783: FF           ???  
C784: 1C           ???  
C785: 7F           ???  
C786: FF           ???  
C787: 9C           ???  
C788: 00           BRK  
C789: 1C           ???  
C78A: B3           ???  
C78B: 9C           ???  
C78C: 7F           ???  
C78D: 7C           ???  
C78E: EB           ???  
C78F: 84 7F        STY  $7F
C791: 00           BRK  
C792: EB           ???  
C793: 9C           ???  
C794: 7F           ???  
C795: 1C           ???  
C796: EB           ???  
C797: 80           ???  
C798: 7F           ???  
C799: 1C           ???  
C79A: E3           ???  
C79B: 9C           ???  
C79C: 7F           ???  
C79D: 7F           ???  
C79E: FF           ???  
C79F: 94 7F        STY  $7F,X
C7A1: 1C           ???  
C7A2: F7           ???  
C7A3: 80           ???  
C7A4: 00           BRK  
C7A5: 7F           ???  
C7A6: 94 E3        STY  $E3,X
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