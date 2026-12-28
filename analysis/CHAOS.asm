C580: 02           ???  
C581: C6 07        DEC  $07
C583: 68           PLA  
C584: 5D C4 07     EOR  $07C4,X
C587: 69 56        ADC  #$56
C589: B8           CLV  
C58A: 03           ???  
C58B: 08           PHP  
C58C: 5D A8 07     EOR  $07A8,X
C58F: 28           PLP  
C590: 52           ???  
C591: A4 08        LDY  $08
C593: 68           PLA  
C594: 42           ???  
C595: 9F           ???  
C596: 0A           ASL  
C597: 88           DEY  
C598: 58           CLI  
C599: 8C 08 68     STY  $6808
C59C: 5D 84 08     EOR  $0884,X
C59F: 48           PHA  
C5A0: 48           PHA  
C5A1: 7F           ???  
C5A2: 0A           ASL  
C5A3: 48           PHA  
C5A4: 5D 7A 07     EOR  $077A,X
C5A7: 08           PHP  
C5A8: 5D 6E 08     EOR  $086E,X
C5AB: 28           PLP  
C5AC: 4F           ???  
C5AD: 6B           ???  
C5AE: 0A           ASL  
C5AF: 48           PHA  
C5B0: 46 67        LSR  $67
C5B2: 0C           ???  
C5B3: 68           PLA  
C5B4: 5D 54 08     EOR  $0854,X
C5B7: 08           PHP  
C5B8: 5B           ???  
C5B9: 48           PHA  
C5BA: 0A           ASL  
C5BB: 68           PLA  
C5BC: 5D 32 0A     EOR  $0A32,X
C5BF: 48           PHA  
C5C0: 5B           ???  
C5C1: 24 0A        BIT  $0A
C5C3: 28           PLP  
C5C4: 4F           ???  
C5C5: 21 0C        AND  ($0C,X)
C5C7: 69 4F        ADC  #$4F
C5C9: 1D 0A 08     ORA  $080A,X
C5CC: 24 FF        BIT  $FF
C5CE: 0C           ???  
C5CF: 48           PHA  
C5D0: 37           ???  
C5D1: E0 0C        CPX  #$0C
C5D3: 28           PLP  
C5D4: 3B           ???  
C5D5: D6 0C        DEC  $0C,X
C5D7: 08           PHP  
C5D8: 3D 72 14     AND  $1472,X
C5DB: 88           DEY  
C5DC: 39 46 14     AND  $1446,Y
C5DF: 68           PLA  
C5E0: 3D 3C 16     AND  $163C,X
C5E3: 88           DEY  
C5E4: 28           PLP  
C5E5: 19 16 68     ORA  $6816,Y
C5E8: 3B           ???  
C5E9: 10 14        BPL  $C5FF
C5EB: 48           PHA  
C5EC: 33           ???  
C5ED: 02           ???  
C5EE: 14           ???  
C5EF: 28           PLP  
C5F0: 0C           ???  
C5F1: E1 16        SBC  ($16,X)
C5F3: 49 16        EOR  #$16
C5F5: C8           INY  
C5F6: 17           ???  
C5F7: 68           PLA  
C5F8: 00           BRK  
C5F9: B7           ???  
C5FA: 17           ???  
C5FB: 68           PLA  
C5FC: 17           ???  
C5FD: AE 16 28     LDX  $2816
C600: 0F           ???  
C601: A1 18        LDA  ($18,X)
C603: A7           ???  
C604: 1B           ???  
C605: 98           TYA  
C606: 16 08        ASL  $08,X
C608: 17           ???  
C609: 92           ???  
C60A: 17           ???  
C60B: 28           PLP  
C60C: 0F           ???  
C60D: 8B           ???  
C60E: 18           CLC  
C60F: 48           PHA  
C610: 12           ???  
C611: 86 16        STX  $16
C613: 08           PHP  
C614: 1D 7E 14     ORA  $147E,X
C617: 27           ???  
C618: 1D 72 17     ORA  $1772,X
C61B: 08           PHP  
C61C: 15 70        ORA  $70,X
C61E: 18           CLC  
C61F: 28           PLP  
C620: 11 6C        ORA  ($6C),Y
C622: 01 88        ORA  ($88,X)
C624: 0F           ???  
C625: 67           ???  
C626: 14           ???  
C627: 27           ???  
C628: 1D 64 17     ORA  $1764,X
C62B: 08           PHP  
C62C: 1D 60 18     ORA  $1860,X
C62F: 28           PLP  
C630: 0F           ???  
C631: 53           ???  
C632: 18           CLC  
C633: 08           PHP  
C634: 1D 4C 01     ORA  $014C,X
C637: 48           PHA  
C638: 0F           ???  
C639: 49 14        EOR  #$14
C63B: 27           ???  
C63C: 1B           ???  
C63D: 3A           ???  
C63E: 01 48        ORA  ($48,X)
C640: 1D 2A 08     ORA  $082A,X
C643: 68           PLA  
C644: 0F           ???  
C645: 25 01        AND  $01
C647: 28           PLP  
C648: 1D 20 14     ORA  $1420,X
C64B: 27           ???  
C64C: 0F           ???  
C64D: 1B           ???  
C64E: 01 08        ORA  ($08,X)
C650: 0B           ???  
C651: 01 08        ORA  ($08,X)
C653: 67           ???  
C654: FF           ???  
C655: 9C           ???  
C656: 7F           ???  
C657: 1C           ???  
C658: FF           ???  
C659: 9C           ???  
C65A: 7F           ???  
C65B: 1C           ???  
C65C: FF           ???  
C65D: 9C           ???  
C65E: 7F           ???  
C65F: 1C           ???  
C660: FF           ???  
C661: 9C           ???  
C662: 1C           ???  
C663: 1C           ???  
C664: FF           ???  
C665: 9C           ???  
C666: 7F           ???  
C667: 1C           ???  
C668: 9C           ???  
C669: 9C           ???  
C66A: 7F           ???  
C66B: 1C           ???  
C66C: BF           ???  
C66D: 9C           ???  
C66E: 7F           ???  
C66F: 1C           ???  
C670: FF           ???  
C671: 9C           ???  
C672: 7F           ???  
C673: 1C           ???  
C674: FF           ???  
C675: 9C           ???  
C676: 7F           ???  
C677: 1C           ???  
C678: FF           ???  
C679: 9C           ???  
C67A: 7F           ???  
C67B: 1C           ???  
C67C: FF           ???  
C67D: 9C           ???  
C67E: 7F           ???  
C67F: 1C           ???  
C680: FF           ???  
C681: 9C           ???  
C682: 7F           ???  
C683: 1C           ???  
C684: FF           ???  
C685: 9C           ???  
C686: 7F           ???  
C687: 1C           ???  
C688: FF           ???  
C689: 9C           ???  
C68A: 7F           ???  
C68B: 1C           ???  
C68C: FF           ???  
C68D: 9C           ???  
C68E: 7F           ???  
C68F: 1C           ???  
C690: BE 9C 1C     LDX  $1C9C,Y
C693: 1C           ???  
C694: 9E           ???  
C695: 9C           ???  
C696: 7D 1C FF     ADC  $FF1C,X
C699: 9C           ???  
C69A: 1C           ???  
C69B: 1C           ???  
C69C: 9C           ???  
C69D: 9C           ???  
C69E: 7F           ???  
C69F: 7F           ???  
C6A0: FF           ???  
C6A1: 9C           ???  
C6A2: 7D 1C FF     ADC  $FF1C,X
C6A5: 9C           ???  
C6A6: 7D 1C 00     ADC  $001C,X
C6A9: 63           ???  
C6AA: 80           ???  
C6AB: E3           ???  
C6AC: 00           BRK  
C6AD: 63           ???  
C6AE: 80           ???  
C6AF: E3           ???  
C6B0: 00           BRK  
C6B1: 63           ???  
C6B2: 80           ???  
C6B3: E3           ???  
C6B4: 00           BRK  
C6B5: 63           ???  
C6B6: 80           ???  
C6B7: E3           ???  
C6B8: 00           BRK  
C6B9: 63           ???  
C6BA: 80           ???  
C6BB: E3           ???  
C6BC: 00           BRK  
C6BD: 63           ???  
C6BE: 80           ???  
C6BF: E3           ???  
C6C0: 00           BRK  
C6C1: 63           ???  
C6C2: C1 A3        CMP  ($A3,X)
C6C4: 00           BRK  
C6C5: 63           ???  
C6C6: 80           ???  
C6C7: E3           ???  
C6C8: 00           BRK  
C6C9: 63           ???  
C6CA: 80           ???  
C6CB: E3           ???  
C6CC: 00           BRK  
C6CD: 63           ???  
C6CE: 80           ???  
C6CF: E3           ???  
C6D0: 00           BRK  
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
C6DB: E3           ???  
C6DC: 00           BRK  
C6DD: 63           ???  
C6DE: 80           ???  
C6DF: E3           ???  
C6E0: 00           BRK  
C6E1: 63           ???  
C6E2: E3           ???  
C6E3: E3           ???  
C6E4: 00           BRK  
C6E5: 63           ???  
C6E6: 80           ???  
C6E7: E3           ???  
C6E8: 23           ???  
C6E9: 63           ???  
C6EA: 80           ???  
C6EB: E3           ???  
C6EC: 00           BRK  
C6ED: 63           ???  
C6EE: 80           ???  
C6EF: E3           ???  
C6F0: 00           BRK  
C6F1: 63           ???  
C6F2: 80           ???  
C6F3: E3           ???  
C6F4: 00           BRK  
C6F5: 63           ???  
C6F6: 80           ???  
C6F7: E3           ???  
C6F8: 00           BRK  
C6F9: 63           ???  
C6FA: 80           ???  
C6FB: E3           ???  
C6FC: 00           BRK  
C6FD: 63           ???  
C6FE: 80           ???  
C6FF: E3           ???  
C700: 00           BRK  
C701: 63           ???  
C702: 80           ???  
C703: E3           ???  
C704: 00           BRK  
C705: 63           ???  
C706: 80           ???  
C707: E3           ???  
C708: 00           BRK  
C709: 63           ???  
C70A: 80           ???  
C70B: E3           ???  
C70C: 00           BRK  
C70D: 63           ???  
C70E: 80           ???  
C70F: E3           ???  
C710: 41 63        EOR  ($63,X)
C712: E3           ???  
C713: E3           ???  
C714: 61 63        ADC  ($63,X)
C716: 82           ???  
C717: E3           ???  
C718: 00           BRK  
C719: 63           ???  
C71A: E3           ???  
C71B: E3           ???  
C71C: 63           ???  
C71D: 63           ???  
C71E: 80           ???  
C71F: 80           ???  
C720: 00           BRK  
C721: 63           ???  
C722: 82           ???  
C723: E3           ???  
C724: 00           BRK  
C725: 63           ???  
C726: 82           ???  
C727: E3           ???  
C728: 7F           ???  
C729: 1C           ???  
C72A: FF           ???  
C72B: 9C           ???  
C72C: 7F           ???  
C72D: 1C           ???  
C72E: FF           ???  
C72F: 9C           ???  
C730: 7F           ???  
C731: 1C           ???  
C732: FF           ???  
C733: 9C           ???  
C734: 7F           ???  
C735: 1C           ???  
C736: FF           ???  
C737: 9C           ???  
C738: 7F           ???  
C739: 1C           ???  
C73A: FF           ???  
C73B: 9C           ???  
C73C: 7F           ???  
C73D: 1C           ???  
C73E: FF           ???  
C73F: 9C           ???  
C740: 7F           ???  
C741: 1C           ???  
C742: BC 9C 7F     LDY  $7F9C,X
C745: 1C           ???  
C746: FF           ???  
C747: 9C           ???  
C748: 7F           ???  
C749: 1C           ???  
C74A: FF           ???  
C74B: 9C           ???  
C74C: 7F           ???  
C74D: 1C           ???  
C74E: FF           ???  
C74F: 9C           ???  
C750: 7F           ???  
C751: 1C           ???  
C752: FF           ???  
C753: 9C           ???  
C754: 7F           ???  
C755: 1C           ???  
C756: FF           ???  
C757: 9C           ???  
C758: 7F           ???  
C759: 1C           ???  
C75A: FF           ???  
C75B: 9C           ???  
C75C: 7F           ???  
C75D: 1C           ???  
C75E: FF           ???  
C75F: 9C           ???  
C760: 7F           ???  
C761: 1C           ???  
C762: 9C           ???  
C763: 9C           ???  
C764: 7F           ???  
C765: 1C           ???  
C766: FF           ???  
C767: 9C           ???  
C768: 1C           ???  
C769: 1C           ???  
C76A: FF           ???  
C76B: 9C           ???  
C76C: 3F           ???  
C76D: 1C           ???  
C76E: FF           ???  
C76F: 9C           ???  
C770: 7F           ???  
C771: 1C           ???  
C772: FF           ???  
C773: 9C           ???  
C774: 7F           ???  
C775: 1C           ???  
C776: FF           ???  
C777: 9C           ???  
C778: 7F           ???  
C779: 1C           ???  
C77A: FF           ???  
C77B: 9C           ???  
C77C: 7F           ???  
C77D: 1C           ???  
C77E: FF           ???  
C77F: 9C           ???  
C780: 7F           ???  
C781: 1C           ???  
C782: FF           ???  
C783: 9C           ???  
C784: 7F           ???  
C785: 1C           ???  
C786: FF           ???  
C787: 9C           ???  
C788: 7F           ???  
C789: 1C           ???  
C78A: FF           ???  
C78B: 9C           ???  
C78C: 7F           ???  
C78D: 1C           ???  
C78E: FF           ???  
C78F: 9C           ???  
C790: 3E 1C 9C     ROL  $9C1C,X
C793: 9C           ???  
C794: 1E 1C FD     ASL  $FD1C,X
C797: 9C           ???  
C798: 7F           ???  
C799: 1C           ???  
C79A: 9C           ???  
C79B: 9C           ???  
C79C: 1C           ???  
C79D: 1C           ???  
C79E: FF           ???  
C79F: FF           ???  
C7A0: 7F           ???  
C7A1: 1C           ???  
C7A2: FD 9C 7F     SBC  $7F9C,X
C7A5: 1C           ???  
C7A6: FD 9C 00     SBC  $009C,X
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