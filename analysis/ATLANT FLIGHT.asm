C580: 01 17        ORA  ($17,X)
C582: 0A           ASL  
C583: 49 4A        EOR  #$4A
C585: 0F           ???  
C586: 07           ???  
C587: A9 4F        LDA  #$4F
C589: 0D 0A A8     ORA  $A80A
C58C: 5D 04 0C     EOR  $0C04,X
C58F: A7           ???  
C590: 2F           ???  
C591: F7           ???  
C592: 08           PHP  
C593: 08           PHP  
C594: 2F           ???  
C595: F5 07        SBC  $07,X
C597: A9 24        LDA  #$24
C599: E3           ???  
C59A: 0A           ASL  
C59B: 29 37        AND  #$37
C59D: DE 07 29     DEC  $2907,X
C5A0: 3D D4 0A     AND  $0AD4,X
C5A3: 08           PHP  
C5A4: 3D C0 0A     AND  $0AC0,X
C5A7: A7           ???  
C5A8: 2D BB 0C     AND  $0CBB
C5AB: A9 37        LDA  #$37
C5AD: B0 0B        BCS  $C5BA
C5AF: 88           DEY  
C5B0: 3A           ???  
C5B1: A4 0C        LDY  $0C
C5B3: A9 3B        LDA  #$3B
C5B5: 96 0A        STX  $0A,Y
C5B7: A7           ???  
C5B8: 3D 82 0A     AND  $0A82,X
C5BB: A7           ???  
C5BC: 3D 76 10     AND  $1076,X
C5BF: 87           ???  
C5C0: 3D 6E 0A     AND  $0A6E,X
C5C3: 87           ???  
C5C4: 3D 56 10     AND  $1056,X
C5C7: 68           PLA  
C5C8: 2F           ???  
C5C9: 51 0A        EOR  ($0A),Y
C5CB: 67           ???  
C5CC: 38           SEC  
C5CD: 42           ???  
C5CE: 0F           ???  
C5CF: 88           DEY  
C5D0: 3D 3C 10     AND  $103C,X
C5D3: 69 3B        ADC  #$3B
C5D5: 2A           ROL  
C5D6: 10 69        BPL  $C641
C5D8: 35 26        AND  $26,X
C5DA: 0A           ASL  
C5DB: 67           ???  
C5DC: 2D 17 10     AND  $1017
C5DF: 67           ???  
C5E0: 38           SEC  
C5E1: 12           ???  
C5E2: 0A           ASL  
C5E3: 28           PLP  
C5E4: 27           ???  
C5E5: 0D 0A 27     ORA  $270A
C5E8: 07           ???  
C5E9: FD 0A 26     SBC  $260A,X
C5EC: 17           ???  
C5ED: F0 0A        BEQ  $C5F9
C5EF: 26 0C        ROL  $0C
C5F1: EB           ???  
C5F2: 0A           ASL  
C5F3: 2F           ???  
C5F4: 1D DA 0A     ORA  $0ADA,X
C5F7: 29 1D        AND  #$1D
C5F9: D4           ???  
C5FA: 10 69        BPL  $C665
C5FC: 0E CD 0A     ASL  $0ACD
C5FF: 29 1D        AND  #$1D
C601: C6 10        DEC  $10
C603: 29 15        AND  #$15
C605: C2           ???  
C606: 0F           ???  
C607: 88           DEY  
C608: 00           BRK  
C609: B3           ???  
C60A: 10 49        BPL  $C655
C60C: 15 B0        ORA  $B0,X
C60E: 0A           ASL  
C60F: 29 1D        AND  #$1D
C611: A8           TAY  
C612: 15 A7        ORA  $A7,X
C614: 1D A4 15     ORA  $15A4,X
C617: 48           PHA  
C618: 0B           ???  
C619: A1 0A        LDA  ($0A,X)
C61B: 2A           ROL  
C61C: 0F           ???  
C61D: 9D 0A 29     STA  $290A,X
C620: 1D 92 15     ORA  $1592,X
C623: 27           ???  
C624: 12           ???  
C625: 8E 10 28     STX  $2810
C628: 1A           ???  
C629: 86 13        STX  $13
C62B: 48           PHA  
C62C: 13           ???  
C62D: 7E 0A 29     ROR  $290A,X
C630: 12           ???  
C631: 7C           ???  
C632: 15 48        ORA  $48,X
C634: 0E 79 0A     ASL  $0A79
C637: 29 0F        AND  #$0F
C639: 6F           ???  
C63A: 10 08        BPL  $C644
C63C: 01 67        ORA  ($67,X)
C63E: 0A           ASL  
C63F: 29 0F        AND  #$0F
C641: 61 15        ADC  ($15,X)
C643: 48           PHA  
C644: 1D 58 17     ORA  $1758,X
C647: 48           PHA  
C648: 1D 44 0A     ORA  $0A44,X
C64B: 29 09        AND  #$09
C64D: 41 15        EOR  ($15,X)
C64F: 49 04        EOR  #$04
C651: 37           ???  
C652: 17           ???  
C653: 28           PLP  
C654: 0F           ???  
C655: 33           ???  
C656: 13           ???  
C657: 47           ???  
C658: 0F           ???  
C659: 25 0A        AND  $0A
C65B: 08           PHP  
C65C: 1D 1A 15     ORA  $151A,X
C65F: 49 1D        EOR  #$1D
C661: 10 13        BPL  $C676
C663: 48           PHA  
C664: 1D 06 15     ORA  $1506,X
C667: 49 1D        EOR  #$1D
C669: 02           ???  
C66A: 19 48 FF     ORA  $FF48,Y
C66D: FF           ???  
C66E: 00           BRK  
C66F: 00           BRK  
C670: FF           ???  
C671: FF           ???  
C672: 00           BRK  
C673: 00           BRK  
C674: FF           ???  
C675: FF           ???  
C676: 00           BRK  
C677: 00           BRK  
C678: FF           ???  
C679: FF           ???  
C67A: 00           BRK  
C67B: 00           BRK  
C67C: FF           ???  
C67D: FF           ???  
C67E: 00           BRK  
C67F: 00           BRK  
C680: FF           ???  
C681: FF           ???  
C682: 00           BRK  
C683: 00           BRK  
C684: FF           ???  
C685: FF           ???  
C686: 00           BRK  
C687: 00           BRK  
C688: FF           ???  
C689: FF           ???  
C68A: 00           BRK  
C68B: 01 FF        ORA  ($FF,X)
C68D: FF           ???  
C68E: 00           BRK  
C68F: 00           BRK  
C690: FF           ???  
C691: FF           ???  
C692: 00           BRK  
C693: 00           BRK  
C694: FF           ???  
C695: FF           ???  
C696: 00           BRK  
C697: 00           BRK  
C698: FF           ???  
C699: FF           ???  
C69A: 00           BRK  
C69B: 00           BRK  
C69C: FF           ???  
C69D: FF           ???  
C69E: 00           BRK  
C69F: 00           BRK  
C6A0: FF           ???  
C6A1: FF           ???  
C6A2: 00           BRK  
C6A3: 00           BRK  
C6A4: FF           ???  
C6A5: FF           ???  
C6A6: 00           BRK  
C6A7: 00           BRK  
C6A8: 00           BRK  
C6A9: 00           BRK  
C6AA: FF           ???  
C6AB: FF           ???  
C6AC: 00           BRK  
C6AD: 00           BRK  
C6AE: FF           ???  
C6AF: FF           ???  
C6B0: 00           BRK  
C6B1: 00           BRK  
C6B2: FF           ???  
C6B3: FF           ???  
C6B4: 00           BRK  
C6B5: 00           BRK  
C6B6: FF           ???  
C6B7: FF           ???  
C6B8: 00           BRK  
C6B9: 00           BRK  
C6BA: FF           ???  
C6BB: FF           ???  
C6BC: 00           BRK  
C6BD: 00           BRK  
C6BE: FF           ???  
C6BF: FF           ???  
C6C0: 00           BRK  
C6C1: 00           BRK  
C6C2: FF           ???  
C6C3: FF           ???  
C6C4: 00           BRK  
C6C5: 00           BRK  
C6C6: FF           ???  
C6C7: FF           ???  
C6C8: 00           BRK  
C6C9: 00           BRK  
C6CA: FF           ???  
C6CB: FF           ???  
C6CC: 00           BRK  
C6CD: 00           BRK  
C6CE: FF           ???  
C6CF: FF           ???  
C6D0: 00           BRK  
C6D1: 00           BRK  
C6D2: FF           ???  
C6D3: FF           ???  
C6D4: 00           BRK  
C6D5: 00           BRK  
C6D6: FF           ???  
C6D7: FF           ???  
C6D8: 00           BRK  
C6D9: 00           BRK  
C6DA: FF           ???  
C6DB: FF           ???  
C6DC: 00           BRK  
C6DD: 00           BRK  
C6DE: FF           ???  
C6DF: FF           ???  
C6E0: 00           BRK  
C6E1: 00           BRK  
C6E2: FF           ???  
C6E3: FF           ???  
C6E4: 00           BRK  
C6E5: 00           BRK  
C6E6: FF           ???  
C6E7: 37           ???  
C6E8: 00           BRK  
C6E9: 49 FF        EOR  #$FF
C6EB: FF           ???  
C6EC: 00           BRK  
C6ED: 00           BRK  
C6EE: FF           ???  
C6EF: FF           ???  
C6F0: 00           BRK  
C6F1: 00           BRK  
C6F2: FF           ???  
C6F3: FF           ???  
C6F4: 00           BRK  
C6F5: 00           BRK  
C6F6: FF           ???  
C6F7: FF           ???  
C6F8: 00           BRK  
C6F9: 00           BRK  
C6FA: FF           ???  
C6FB: FF           ???  
C6FC: 00           BRK  
C6FD: 00           BRK  
C6FE: FF           ???  
C6FF: FF           ???  
C700: 00           BRK  
C701: 00           BRK  
C702: FF           ???  
C703: FF           ???  
C704: 00           BRK  
C705: 00           BRK  
C706: FF           ???  
C707: FF           ???  
C708: 00           BRK  
C709: 00           BRK  
C70A: FF           ???  
C70B: FE 00 00     INC  $0000,X
C70E: FF           ???  
C70F: FF           ???  
C710: 00           BRK  
C711: 00           BRK  
C712: FF           ???  
C713: FF           ???  
C714: 00           BRK  
C715: 00           BRK  
C716: FF           ???  
C717: FF           ???  
C718: 00           BRK  
C719: 00           BRK  
C71A: FF           ???  
C71B: FF           ???  
C71C: 00           BRK  
C71D: 00           BRK  
C71E: FF           ???  
C71F: FF           ???  
C720: 00           BRK  
C721: 00           BRK  
C722: FF           ???  
C723: FF           ???  
C724: 00           BRK  
C725: 00           BRK  
C726: FF           ???  
C727: FF           ???  
C728: 00           BRK  
C729: 00           BRK  
C72A: FF           ???  
C72B: FF           ???  
C72C: 00           BRK  
C72D: 00           BRK  
C72E: FF           ???  
C72F: FF           ???  
C730: 00           BRK  
C731: 00           BRK  
C732: FF           ???  
C733: FF           ???  
C734: 00           BRK  
C735: 00           BRK  
C736: FF           ???  
C737: FF           ???  
C738: 00           BRK  
C739: 00           BRK  
C73A: FF           ???  
C73B: FF           ???  
C73C: 00           BRK  
C73D: 00           BRK  
C73E: FF           ???  
C73F: FF           ???  
C740: 00           BRK  
C741: 00           BRK  
C742: FF           ???  
C743: FF           ???  
C744: 00           BRK  
C745: 00           BRK  
C746: FF           ???  
C747: FF           ???  
C748: 00           BRK  
C749: 00           BRK  
C74A: FF           ???  
C74B: FF           ???  
C74C: 00           BRK  
C74D: 00           BRK  
C74E: FF           ???  
C74F: FF           ???  
C750: 00           BRK  
C751: 00           BRK  
C752: FF           ???  
C753: FF           ???  
C754: 00           BRK  
C755: 00           BRK  
C756: FF           ???  
C757: FF           ???  
C758: 00           BRK  
C759: 00           BRK  
C75A: FF           ???  
C75B: FF           ???  
C75C: 00           BRK  
C75D: 00           BRK  
C75E: FF           ???  
C75F: FF           ???  
C760: 00           BRK  
C761: 00           BRK  
C762: FF           ???  
C763: FF           ???  
C764: 00           BRK  
C765: 80           ???  
C766: FF           ???  
C767: D7           ???  
C768: 00           BRK  
C769: 49 FF        EOR  #$FF
C76B: FF           ???  
C76C: 00           BRK  
C76D: 00           BRK  
C76E: FF           ???  
C76F: FF           ???  
C770: 00           BRK  
C771: 00           BRK  
C772: FF           ???  
C773: FF           ???  
C774: 00           BRK  
C775: 00           BRK  
C776: FF           ???  
C777: FF           ???  
C778: 00           BRK  
C779: 00           BRK  
C77A: FF           ???  
C77B: FF           ???  
C77C: 00           BRK  
C77D: 00           BRK  
C77E: FF           ???  
C77F: FF           ???  
C780: 00           BRK  
C781: 00           BRK  
C782: FF           ???  
C783: FF           ???  
C784: 00           BRK  
C785: 00           BRK  
C786: FF           ???  
C787: FF           ???  
C788: 00           BRK  
C789: 00           BRK  
C78A: FF           ???  
C78B: FE 00 00     INC  $0000,X
C78E: FF           ???  
C78F: FF           ???  
C790: 00           BRK  
C791: 00           BRK  
C792: FF           ???  
C793: FF           ???  
C794: 00           BRK  
C795: 00           BRK  
C796: FF           ???  
C797: FF           ???  
C798: 00           BRK  
C799: 00           BRK  
C79A: FF           ???  
C79B: FF           ???  
C79C: 00           BRK  
C79D: 00           BRK  
C79E: FF           ???  
C79F: FF           ???  
C7A0: 00           BRK  
C7A1: 00           BRK  
C7A2: FF           ???  
C7A3: FF           ???  
C7A4: 00           BRK  
C7A5: 00           BRK  
C7A6: FF           ???  
C7A7: FF           ???  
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