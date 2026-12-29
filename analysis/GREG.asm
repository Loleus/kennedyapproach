C580: 01 7D        ORA  ($7D,X)
C582: 05 48        ORA  $48
C584: 3A           NOP  
C585: 70 01        BVS  $C588
C587: 06 23        ASL  $23
C589: 6D 05 08     ADC  $0805
C58C: 20 67 02     JSR  $0267
C58F: 27 2F        RLA  $2F
C591: 61 01        ADC  ($01,X)
C593: 09 3D        ORA  #$3D
C595: 4E 02 47     LSR  $4702
C598: 3D 4A 05     AND  $054A,X
C59B: 08           PHP  
C59C: 39 30 04     AND  $0430,Y
C59F: 66 20        ROR  $20
C5A1: 29 02        AND  #$02
C5A3: 46 23        LSR  $23
C5A5: 1F 02 07     SLO  $0702,X
C5A8: 3D 10 04     AND  $0410,X
C5AB: 66 2F        ROR  $2F
C5AD: 09 02        ORA  #$02
C5AF: 08           PHP  
C5B0: 36 04        ROL  $04,X
C5B2: 04 66        NOP  $66
C5B4: 1D F8 04     ORA  $04F8,X
C5B7: 66 1B        ROR  $1B
C5B9: E4 07        CPX  $07
C5BB: 09 01        ORA  #$01
C5BD: C5 04        CMP  $04
C5BF: 69 01        ADC  #$01
C5C1: B7 04        LAX  $04,Y
C5C3: 06 0D        ASL  $0D
C5C5: A9 07        LDA  #$07
C5C7: 09 03        ORA  #$03
C5C9: A1 04        LDA  ($04,X)
C5CB: 27 16        RLA  $16
C5CD: 8E 04 27     STX  $2704
C5D0: 1D 8A 04     ORA  $048A,X
C5D3: 09 0F        ORA  #$0F
C5D5: 83 09        SAX  ($09,X)
C5D7: 48           PHA  
C5D8: 08           PHP  
C5D9: 61 09        ADC  ($09,X)
C5DB: 29 1B        AND  #$1B
C5DD: 32           JAM  
C5DE: 09 09        ORA  #$09
C5E0: 1D 28 09     ORA  $0928,X
C5E3: 06 14        ASL  $14
C5E5: 16 09        ASL  $09,X
C5E7: 29 0D        AND  #$0D
C5E9: 11 09        ORA  ($09),Y
C5EB: 09 FF        ORA  #$FF
C5ED: FF 00 00     ISB  $0000,X
C5F0: FF FF 00     ISB  $00FF,X
C5F3: 00           BRK  
C5F4: FF FF 00     ISB  $00FF,X
C5F7: 00           BRK  
C5F8: FF FF 00     ISB  $00FF,X
C5FB: 00           BRK  
C5FC: FF FF 00     ISB  $00FF,X
C5FF: 00           BRK  
C600: FF FF 00     ISB  $00FF,X
C603: 00           BRK  
C604: FF FF 00     ISB  $00FF,X
C607: 00           BRK  
C608: FF FF 00     ISB  $00FF,X
C60B: 01 FF        ORA  ($FF,X)
C60D: FF 00 00     ISB  $0000,X
C610: FF FF 00     ISB  $00FF,X
C613: 00           BRK  
C614: FF FF 00     ISB  $00FF,X
C617: 00           BRK  
C618: FF FF 00     ISB  $00FF,X
C61B: 00           BRK  
C61C: FF FF 00     ISB  $00FF,X
C61F: 00           BRK  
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
C63F: 00           BRK  
C640: FF FF 00     ISB  $00FF,X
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
C663: 00           BRK  
C664: FF 7F 00     ISB  $007F,X
C667: 68           PLA  
C668: FF B6 00     ISB  $00B6,X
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
C68B: 01 FF        ORA  ($FF,X)
C68D: FF 00 00     ISB  $0000,X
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
C6A8: 00           BRK  
C6A9: 00           BRK  
C6AA: FF FF 00     ISB  $00FF,X
C6AD: 00           BRK  
C6AE: FF FF 00     ISB  $00FF,X
C6B1: 00           BRK  
C6B2: FF FF 00     ISB  $00FF,X
C6B5: 00           BRK  
C6B6: FF FF 00     ISB  $00FF,X
C6B9: 00           BRK  
C6BA: FF FF 00     ISB  $00FF,X
C6BD: 00           BRK  
C6BE: FF FF 00     ISB  $00FF,X
C6C1: 00           BRK  
C6C2: FF FF 00     ISB  $00FF,X
C6C5: 00           BRK  
C6C6: FF FF 00     ISB  $00FF,X
C6C9: 00           BRK  
C6CA: FF FF 00     ISB  $00FF,X
C6CD: 00           BRK  
C6CE: FF FF 00     ISB  $00FF,X
C6D1: 00           BRK  
C6D2: FF FF 00     ISB  $00FF,X
C6D5: 00           BRK  
C6D6: FF FF 00     ISB  $00FF,X
C6D9: 00           BRK  
C6DA: FF FF 00     ISB  $00FF,X
C6DD: 00           BRK  
C6DE: FF FF 00     ISB  $00FF,X
C6E1: 00           BRK  
C6E2: FF FF 00     ISB  $00FF,X
C6E5: 00           BRK  
C6E6: FF 37 00     ISB  $0037,X
C6E9: 49 FF        EOR  #$FF
C6EB: FF 00 00     ISB  $0000,X
C6EE: FF FF 00     ISB  $00FF,X
C6F1: 00           BRK  
C6F2: FF FF 00     ISB  $00FF,X
C6F5: 00           BRK  
C6F6: FF FF 00     ISB  $00FF,X
C6F9: 00           BRK  
C6FA: FF FF 00     ISB  $00FF,X
C6FD: 00           BRK  
C6FE: FF FF 00     ISB  $00FF,X
C701: 00           BRK  
C702: FF FF 00     ISB  $00FF,X
C705: 00           BRK  
C706: FF FF 00     ISB  $00FF,X
C709: 00           BRK  
C70A: FF FE 00     ISB  $00FE,X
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
C73E: FF FF 00     ISB  $00FF,X
C741: 00           BRK  
C742: FF FF 00     ISB  $00FF,X
C745: 00           BRK  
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
C762: FF FF 00     ISB  $00FF,X
C765: 80 FF        NOP  #$FF
C767: D7 00        DCP  $00,X
C769: 49 FF        EOR  #$FF
C76B: FF 00 00     ISB  $0000,X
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
C78A: FF FE 00     ISB  $00FE,X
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
