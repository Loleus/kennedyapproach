C580: 01 82        ORA  ($82,X)
C582: 07 48        SLO  $48
C584: 21 65        AND  ($65,X)
C586: 07 47        SLO  $47
C588: 27 53        RLA  $53
C58A: 08           PHP  
C58B: 27 3D        RLA  $3D
C58D: 50 07        BVC  $C596
C58F: 47 3D        SRE  $3D
C591: 3E 07 47     ROL  $4707,X
C594: 3B 34 08     RLA  $0834,Y
C597: 27 29        RLA  $29
C599: 1F 09 A9     SLO  $A909,X
C59C: 3A           NOP  
C59D: 0C 07 49     NOP  $4907
C5A0: 30 00        BMI  $C5A2
C5A2: 09 48        ORA  #$48
C5A4: 0F FB 07     SLO  $07FB
C5A7: 49 1A        EOR  #$1A
C5A9: F0 0B        BEQ  $C5B6
C5AB: 68           PLA  
C5AC: 05 EB        ORA  $EB
C5AE: 09 48        ORA  #$48
C5B0: 1D E8 0B     ORA  $0BE8,X
C5B3: 48           PHA  
C5B4: 05 E3        ORA  $E3
C5B6: 07 47        SLO  $47
C5B8: 0B DD        ANC  #$DD
C5BA: 09 47        ORA  #$47
C5BC: 10 D4        BPL  $C592
C5BE: 0A           ASL  A
C5BF: 48           PHA  
C5C0: 05 D1        ORA  $D1
C5C2: 09 29        ORA  #$29
C5C4: 08           PHP  
C5C5: C9 09        CMP  #$09
C5C7: 09 18        ORA  #$18
C5C9: B8           CLV  
C5CA: 0A           ASL  A
C5CB: 27 1D        RLA  $1D
C5CD: B4 09        LDY  $09,X
C5CF: A7 0F        LAX  $0F
C5D1: AD 0B A8     LDA  $A80B
C5D4: 0C A9 0A     NOP  $0AA9
C5D7: A7 1D        LAX  $1D
C5D9: 9C 09 27     SHY  $2709,X
C5DC: 1D 92 0A     ORA  $0A92,X
C5DF: 28           PLP  
C5E0: 1B 84 0A     SLO  $0A84,Y
C5E3: 66 1D        ROR  $1D
C5E5: 7C 0C 28     NOP  $280C,X
C5E8: 0F 77 0A     SLO  $0A77
C5EB: 67 01        RRA  $01
C5ED: 5F 0A 09     SRE  $090A,X
C5F0: 0B 53        ANC  #$53
C5F2: 09 27        ORA  #$27
C5F4: 0B 47        ANC  #$47
C5F6: 0A           ASL  A
C5F7: 49 1D        EOR  #$1D
C5F9: 3E 0C 88     ROL  $880C,X
C5FC: 0F 39 09     SLO  $0939
C5FF: 47 18        SRE  $18
C601: 2A           ROL  A
C602: 0A           ASL  A
C603: 49 1D        EOR  #$1D
C605: 1A           NOP  
C606: 09 47        ORA  #$47
C608: 1D 14 0A     ORA  $0A14,X
C60B: 69 0E        ADC  #$0E
C60D: 0D 0F 27     ORA  $270F
C610: 0F 01 0A     SLO  $0A01
C613: 69 FF        ADC  #$FF
C615: 5B 08 29     SRE  $2908,Y
C618: 1B 3A 08     SLO  $083A,Y
C61B: 88           DEY  
C61C: 18           CLC  
C61D: 22           JAM  
C61E: 08           PHP  
C61F: 67 1D        RRA  $1D
C621: 12           JAM  
C622: 0A           ASL  A
C623: 48           PHA  
C624: 1D 06 0A     ORA  $0A06,X
C627: 87 FF        SAX  $FF
C629: FF FF DF     ISB  $DFFF,X
C62C: EF CE FF     ISB  $FFCE
C62F: CF CF CF     DCP  $CFCF
C632: CF CF FF     DCP  $FFCF
C635: DF CF CF     DCP  $CFCF,X
C638: FF CD FF     ISB  $FFCD,X
C63B: EF FF CF     ISB  $CFFF
C63E: FF CD CF     ISB  $CFCD,X
C641: CE FF CF     DEC  $CFFF
C644: FF CF DF     ISB  $DFCF,X
C647: CD EF EF     CMP  $EFEF
C64A: FF CF CF     ISB  $CFCF,X
C64D: DF FF CD     DCP  $CDFF,X
C650: FF CE FF     ISB  $FFCE,X
C653: CE FF CE     DEC  $CEFF
C656: FF CD EF     ISB  $EFCD,X
C659: CF EF EF     DCP  $EFEF
C65C: FF DF DF     ISB  $DFDF,X
C65F: EE FF CF     INC  $CFFF
C662: FF CD FF     ISB  $FFCD,X
C665: CE EF CD     DEC  $CDEF
C668: FF CE EF     ISB  $EFCE,X
C66B: EF DF CF     ISB  $CFDF
C66E: DF CF FF     DCP  $FFCF,X
C671: CE ED CE     DEC  $CEED
C674: DE DE EF     DEC  $EFDE,X
C677: CE CF CF     DEC  $CFCF
C67A: FF CE EF     ISB  $EFCE,X
C67D: EF DF CC     ISB  $CCDF
C680: DF CF EF     DCP  $EFCF,X
C683: CF FF DF     DCP  $DFFF
C686: CF CF FF     DCP  $FFCF
C689: CF FF CF     DCP  $CFFF
C68C: EF CD FF     ISB  $FFCD
C68F: CE CF CE     DEC  $CECF
C692: ED FE FF     SBC  $FFFE
C695: CE FF CF     DEC  $CFFF
C698: FF EB FF     ISB  $FFEB,X
C69B: CE E7 CF     DEC  $CFE7
C69E: EF CF FF     ISB  $FFCF
C6A1: CF FF CE     DCP  $CEFF
C6A4: DF EF FF     DCP  $FFEF,X
C6A7: EF E6 E6     ISB  $E6E6
C6AA: F6 E6        DEC  $E6,X
C6AC: F6 E6        DEC  $E6,X
C6AE: F6 E6        DEC  $E6,X
C6B0: E6 E6        INC  $E6
C6B2: E6 E6        INC  $E6
C6B4: F6 E6        DEC  $E6,X
C6B6: E6 E6        INC  $E6
C6B8: F6 E4        DEC  $E4,X
C6BA: E6 E6        INC  $E6
C6BC: F6 E6        DEC  $E6,X
C6BE: E6 E6        INC  $E6
C6C0: E6 E6        INC  $E6
C6C2: E6 E6        INC  $E6
C6C4: E6 E6        INC  $E6
C6C6: E6 E6        INC  $E6
C6C8: E6 F4        INC  $F4
C6CA: F6 E6        DEC  $E6,X
C6CC: E6 E6        INC  $E6
C6CE: F6 E6        DEC  $E6,X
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
C6E8: F6 E6        DEC  $E6,X
C6EA: E6 E6        INC  $E6
C6EC: E6 E6        INC  $E6
C6EE: E6 E6        INC  $E6
C6F0: F6 E6        DEC  $E6,X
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
C709: F6 E6        DEC  $E6,X
C70B: E6 E6        INC  $E6
C70D: E6 E6        INC  $E6
C70F: E6 E6        INC  $E6
C711: E4 E4        CPX  $E4
C713: E6 E6        INC  $E6
C715: E6 E6        INC  $E6
C717: E6 F6        INC  $F6
C719: F6 E6        DEC  $E6,X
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
C72E: FF C9 CD     ISB  $CDC9,X
C731: 08           PHP  
C732: CD 08 FF     CMP  $FF08
C735: 32           JAM  
C736: E9 08        SBC  #$08
C738: EF 02 FE     ISB  $FE02
C73B: 70 FF        BVS  $C73C
C73D: 22           JAM  
C73E: EF 01 CF     ISB  $CF01
C741: 0A           ASL  A
C742: FF 8A FF     ISB  $FF8A,X
C745: 30 FF        BMI  $C746
C747: 08           PHP  
C748: ED AF FF     SBC  $FFAF
C74B: 00           BRK  
C74C: 1E 08 FF     ASL  $FF08,X
C74F: 48           PHA  
C750: FF 00 FF     ISB  $FF00,X
C753: 48           PHA  
C754: FF 00 FF     ISB  $FF00,X
C757: 48           PHA  
C758: FF 8A FF     ISB  $FF8A,X
C75B: BC EF 08     LDY  $08EF,X
C75E: F9 68 FF     SBC  $FF68,Y
C761: 08           PHP  
C762: FF 08 FF     ISB  $FF08,X
C765: 00           BRK  
C766: FF 00 FF     ISB  $FF00,X
C769: 0A           ASL  A
C76A: FE BD DE     INC  $DEBD,X
C76D: BA           TSX  
C76E: FF 48 FF     ISB  $FF48,X
C771: 02           JAM  
C772: EC 00 16     CPX  $1600
C775: 10 FF        BPL  $C776
C777: 40           RTI  
C778: EF 0A FF     ISB  $FF0A
C77B: 10 FF        BPL  $C77C
C77D: FE EF 00     INC  $00EF,X
C780: BF 02 FF     LAX  $FF02,Y
C783: 11 FF        ORA  ($FF),Y
C785: 01 FF        ORA  ($FF,X)
C787: 08           PHP  
C788: FF 08 EF     ISB  $EF08,X
C78B: 08           PHP  
C78C: FA           NOP  
C78D: 08           PHP  
C78E: FF 20 FF     ISB  $FF20,X
C791: 00           BRK  
C792: EC 48 FF     CPX  $FF48
C795: 50 E6        BVC  $C77D
C797: 20 FF 28     JSR  $28FF
C79A: FF 50 F6     ISB  $F650,X
C79D: 10 E9        BPL  $C788
C79F: 08           PHP  
C7A0: FD 08 FF     SBC  $FF08,X
C7A3: 40           RTI  
C7A4: FF AC FD     ISB  $FDAC,X
C7A7: E9 00        SBC  #$00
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
