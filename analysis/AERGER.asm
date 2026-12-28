C580: 01 82        ORA  ($82,X)
C582: 07           ???  
C583: 48           PHA  
C584: 21 65        AND  ($65,X)
C586: 07           ???  
C587: 47           ???  
C588: 27           ???  
C589: 53           ???  
C58A: 08           PHP  
C58B: 27           ???  
C58C: 3D 50 07     AND  $0750,X
C58F: 47           ???  
C590: 3D 3E 07     AND  $073E,X
C593: 47           ???  
C594: 3B           ???  
C595: 34           ???  
C596: 08           PHP  
C597: 27           ???  
C598: 29 1F        AND  #$1F
C59A: 09 A9        ORA  #$A9
C59C: 3A           ???  
C59D: 0C           ???  
C59E: 07           ???  
C59F: 49 30        EOR  #$30
C5A1: 00           BRK  
C5A2: 09 48        ORA  #$48
C5A4: 0F           ???  
C5A5: FB           ???  
C5A6: 07           ???  
C5A7: 49 1A        EOR  #$1A
C5A9: F0 0B        BEQ  $C5B6
C5AB: 68           PLA  
C5AC: 05 EB        ORA  $EB
C5AE: 09 48        ORA  #$48
C5B0: 1D E8 0B     ORA  $0BE8,X
C5B3: 48           PHA  
C5B4: 05 E3        ORA  $E3
C5B6: 07           ???  
C5B7: 47           ???  
C5B8: 0B           ???  
C5B9: DD 09 47     CMP  $4709,X
C5BC: 10 D4        BPL  $C592
C5BE: 0A           ASL  
C5BF: 48           PHA  
C5C0: 05 D1        ORA  $D1
C5C2: 09 29        ORA  #$29
C5C4: 08           PHP  
C5C5: C9 09        CMP  #$09
C5C7: 09 18        ORA  #$18
C5C9: B8           CLV  
C5CA: 0A           ASL  
C5CB: 27           ???  
C5CC: 1D B4 09     ORA  $09B4,X
C5CF: A7           ???  
C5D0: 0F           ???  
C5D1: AD 0B A8     LDA  $A80B
C5D4: 0C           ???  
C5D5: A9 0A        LDA  #$0A
C5D7: A7           ???  
C5D8: 1D 9C 09     ORA  $099C,X
C5DB: 27           ???  
C5DC: 1D 92 0A     ORA  $0A92,X
C5DF: 28           PLP  
C5E0: 1B           ???  
C5E1: 84 0A        STY  $0A
C5E3: 66 1D        ROR  $1D
C5E5: 7C           ???  
C5E6: 0C           ???  
C5E7: 28           PLP  
C5E8: 0F           ???  
C5E9: 77           ???  
C5EA: 0A           ASL  
C5EB: 67           ???  
C5EC: 01 5F        ORA  ($5F,X)
C5EE: 0A           ASL  
C5EF: 09 0B        ORA  #$0B
C5F1: 53           ???  
C5F2: 09 27        ORA  #$27
C5F4: 0B           ???  
C5F5: 47           ???  
C5F6: 0A           ASL  
C5F7: 49 1D        EOR  #$1D
C5F9: 3E 0C 88     ROL  $880C,X
C5FC: 0F           ???  
C5FD: 39 09 47     AND  $4709,Y
C600: 18           CLC  
C601: 2A           ROL  
C602: 0A           ASL  
C603: 49 1D        EOR  #$1D
C605: 1A           ???  
C606: 09 47        ORA  #$47
C608: 1D 14 0A     ORA  $0A14,X
C60B: 69 0E        ADC  #$0E
C60D: 0D 0F 27     ORA  $270F
C610: 0F           ???  
C611: 01 0A        ORA  ($0A,X)
C613: 69 FF        ADC  #$FF
C615: 5B           ???  
C616: 08           PHP  
C617: 29 1B        AND  #$1B
C619: 3A           ???  
C61A: 08           PHP  
C61B: 88           DEY  
C61C: 18           CLC  
C61D: 22           ???  
C61E: 08           PHP  
C61F: 67           ???  
C620: 1D 12 0A     ORA  $0A12,X
C623: 48           PHA  
C624: 1D 06 0A     ORA  $0A06,X
C627: 87           ???  
C628: FF           ???  
C629: FF           ???  
C62A: FF           ???  
C62B: DF           ???  
C62C: EF           ???  
C62D: CE FF CF     DEC  $CFFF
C630: CF           ???  
C631: CF           ???  
C632: CF           ???  
C633: CF           ???  
C634: FF           ???  
C635: DF           ???  
C636: CF           ???  
C637: CF           ???  
C638: FF           ???  
C639: CD FF EF     CMP  $EFFF
C63C: FF           ???  
C63D: CF           ???  
C63E: FF           ???  
C63F: CD CF CE     CMP  $CECF
C642: FF           ???  
C643: CF           ???  
C644: FF           ???  
C645: CF           ???  
C646: DF           ???  
C647: CD EF EF     CMP  $EFEF
C64A: FF           ???  
C64B: CF           ???  
C64C: CF           ???  
C64D: DF           ???  
C64E: FF           ???  
C64F: CD FF CE     CMP  $CEFF
C652: FF           ???  
C653: CE FF CE     DEC  $CEFF
C656: FF           ???  
C657: CD EF CF     CMP  $CFEF
C65A: EF           ???  
C65B: EF           ???  
C65C: FF           ???  
C65D: DF           ???  
C65E: DF           ???  
C65F: EE FF CF     INC  $CFFF
C662: FF           ???  
C663: CD FF CE     CMP  $CEFF
C666: EF           ???  
C667: CD FF CE     CMP  $CEFF
C66A: EF           ???  
C66B: EF           ???  
C66C: DF           ???  
C66D: CF           ???  
C66E: DF           ???  
C66F: CF           ???  
C670: FF           ???  
C671: CE ED CE     DEC  $CEED
C674: DE DE EF     DEC  $EFDE,X
C677: CE CF CF     DEC  $CFCF
C67A: FF           ???  
C67B: CE EF EF     DEC  $EFEF
C67E: DF           ???  
C67F: CC DF CF     CPY  $CFDF
C682: EF           ???  
C683: CF           ???  
C684: FF           ???  
C685: DF           ???  
C686: CF           ???  
C687: CF           ???  
C688: FF           ???  
C689: CF           ???  
C68A: FF           ???  
C68B: CF           ???  
C68C: EF           ???  
C68D: CD FF CE     CMP  $CEFF
C690: CF           ???  
C691: CE ED FE     DEC  $FEED
C694: FF           ???  
C695: CE FF CF     DEC  $CFFF
C698: FF           ???  
C699: EB           ???  
C69A: FF           ???  
C69B: CE E7 CF     DEC  $CFE7
C69E: EF           ???  
C69F: CF           ???  
C6A0: FF           ???  
C6A1: CF           ???  
C6A2: FF           ???  
C6A3: CE DF EF     DEC  $EFDF
C6A6: FF           ???  
C6A7: EF           ???  
C6A8: E6 E6        INC  $E6
C6AA: F6 E6        INC  $E6,X
C6AC: F6 E6        INC  $E6,X
C6AE: F6 E6        INC  $E6,X
C6B0: E6 E6        INC  $E6
C6B2: E6 E6        INC  $E6
C6B4: F6 E6        INC  $E6,X
C6B6: E6 E6        INC  $E6
C6B8: F6 E4        INC  $E4,X
C6BA: E6 E6        INC  $E6
C6BC: F6 E6        INC  $E6,X
C6BE: E6 E6        INC  $E6
C6C0: E6 E6        INC  $E6
C6C2: E6 E6        INC  $E6
C6C4: E6 E6        INC  $E6
C6C6: E6 E6        INC  $E6
C6C8: E6 F4        INC  $F4
C6CA: F6 E6        INC  $E6,X
C6CC: E6 E6        INC  $E6
C6CE: F6 E6        INC  $E6,X
C6D0: E6 E6        INC  $E6
C6D2: E6 E6        INC  $E6
C6D4: E6 E6        INC  $E6
C6D6: E6 E6        INC  $E6
C6D8: E6 E6        INC  $E6
C6DA: E6 E6        INC  $E6
C6DC: E6 E6        INC  $E6
C6DE: E6 E6        INC  $E6
C6E0: E6 E6        INC  $E6
C6E2: E6 E4        INC  $E4
C6E4: E6 E6        INC  $E6
C6E6: E6 E6        INC  $E6
C6E8: F6 E6        INC  $E6,X
C6EA: E6 E6        INC  $E6
C6EC: E6 E6        INC  $E6
C6EE: E6 E6        INC  $E6
C6F0: F6 E6        INC  $E6,X
C6F2: E8           INX  
C6F3: E6 E6        INC  $E6
C6F5: E6 E6        INC  $E6
C6F7: E6 F6        INC  $F6
C6F9: E6 E6        INC  $E6
C6FB: E6 E6        INC  $E6
C6FD: E6 E6        INC  $E6
C6FF: E4 E6        CPX  $E6
C701: E6 E6        INC  $E6
C703: E6 E6        INC  $E6
C705: E6 E6        INC  $E6
C707: E6 E6        INC  $E6
C709: F6 E6        INC  $E6,X
C70B: E6 E6        INC  $E6
C70D: E6 E6        INC  $E6
C70F: E6 E6        INC  $E6
C711: E4 E4        CPX  $E4
C713: E6 E6        INC  $E6
C715: E6 E6        INC  $E6
C717: E6 F6        INC  $F6
C719: F6 E6        INC  $E6,X
C71B: E6 65        INC  $65
C71D: E6 E6        INC  $E6
C71F: E6 F6        INC  $F6
C721: E6 E6        INC  $E6
C723: E4 E6        CPX  $E6
C725: E6 E6        INC  $E6
C727: E6 FF        INC  $FF
C729: 38           SEC  
C72A: FE 20 FF     INC  $FF20,X
C72D: 00           BRK  
C72E: FF           ???  
C72F: C9 CD        CMP  #$CD
C731: 08           PHP  
C732: CD 08 FF     CMP  $FF08
C735: 32           ???  
C736: E9 08        SBC  #$08
C738: EF           ???  
C739: 02           ???  
C73A: FE 70 FF     INC  $FF70,X
C73D: 22           ???  
C73E: EF           ???  
C73F: 01 CF        ORA  ($CF,X)
C741: 0A           ASL  
C742: FF           ???  
C743: 8A           TXA  
C744: FF           ???  
C745: 30 FF        BMI  $C746
C747: 08           PHP  
C748: ED AF FF     SBC  $FFAF
C74B: 00           BRK  
C74C: 1E 08 FF     ASL  $FF08,X
C74F: 48           PHA  
C750: FF           ???  
C751: 00           BRK  
C752: FF           ???  
C753: 48           PHA  
C754: FF           ???  
C755: 00           BRK  
C756: FF           ???  
C757: 48           PHA  
C758: FF           ???  
C759: 8A           TXA  
C75A: FF           ???  
C75B: BC EF 08     LDY  $08EF,X
C75E: F9 68 FF     SBC  $FF68,Y
C761: 08           PHP  
C762: FF           ???  
C763: 08           PHP  
C764: FF           ???  
C765: 00           BRK  
C766: FF           ???  
C767: 00           BRK  
C768: FF           ???  
C769: 0A           ASL  
C76A: FE BD DE     INC  $DEBD,X
C76D: BA           TSX  
C76E: FF           ???  
C76F: 48           PHA  
C770: FF           ???  
C771: 02           ???  
C772: EC 00 16     CPX  $1600
C775: 10 FF        BPL  $C776
C777: 40           RTI  
C778: EF           ???  
C779: 0A           ASL  
C77A: FF           ???  
C77B: 10 FF        BPL  $C77C
C77D: FE EF 00     INC  $00EF,X
C780: BF           ???  
C781: 02           ???  
C782: FF           ???  
C783: 11 FF        ORA  ($FF),Y
C785: 01 FF        ORA  ($FF,X)
C787: 08           PHP  
C788: FF           ???  
C789: 08           PHP  
C78A: EF           ???  
C78B: 08           PHP  
C78C: FA           ???  
C78D: 08           PHP  
C78E: FF           ???  
C78F: 20 FF 00     JSR  $00FF
C792: EC 48 FF     CPX  $FF48
C795: 50 E6        BVC  $C77D
C797: 20 FF 28     JSR  $28FF
C79A: FF           ???  
C79B: 50 F6        BVC  $C793
C79D: 10 E9        BPL  $C788
C79F: 08           PHP  
C7A0: FD 08 FF     SBC  $FF08,X
C7A3: 40           RTI  
C7A4: FF           ???  
C7A5: AC FD E9     LDY  $E9FD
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