0801: 0D 08 0A     ORA  $0A08
0804: 00           BRK  
0805: 9E           ???  
0806: 31 34        AND  ($34),Y
0808: 36 38        ROL  $38,X
080A: 38           SEC  
080B: 00           BRK  
080C: 00           BRK  
080D: 00           BRK  
080E: 00           BRK  
080F: 00           BRK  
0810: BC A5 07     LDY  $07A5,X
0813: 18           CLC  
0814: 69 81        ADC  #$81
0816: F0 F3        BEQ  $080B
0818: 38           SEC  
0819: E9 01        SBC  #$01
081B: 48           PHA  
081C: A2 05        LDX  #$05
081E: B5 69        LDA  $69,X
0820: B4 61        LDY  $61,X
0822: 95 61        STA  $61,X
0824: 94 69        STY  $69,X
0826: CA           DEX  
0827: 10 F5        BPL  $081E
0829: A5 56        LDA  $56
082B: 85 70        STA  $70
082D: 20 53 B8     JSR  $B853
0830: 20 B4 BF     JSR  $BFB4
0833: A9 C4        LDA  #$C4
0835: A0 BF        LDY  #$BF
0837: 20 59 E0     JSR  $E059
083A: A9 00        LDA  #$00
083C: 85 6F        STA  $6F
083E: 68           PLA  
083F: 20 B9 BA     JSR  $BAB9
0842: 60           RTS  
0843: 85 71        STA  $71
0845: 84 72        STY  $72
0847: 20 CA BB     JSR  $BBCA
084A: A9 57        LDA  #$57
084C: 20 28 BA     JSR  $BA28
084F: 20 5D E0     JSR  $E05D
0852: A9 57        LDA  #$57
0854: A0 00        LDY  #$00
0856: 4C 28 BA     JMP  $BA28
0859: 85 71        STA  $71
085B: 84 72        STY  $72
085D: 20 C7 BB     JSR  $BBC7
0860: B1 71        LDA  ($71),Y
0862: 85 67        STA  $67
0864: A4 71        LDY  $71
0866: C8           INY  
0867: 98           TYA  
0868: D0 02        BNE  $086C
086A: E6 72        INC  $72
086C: 85 71        STA  $71
086E: A4 72        LDY  $72
0870: 20 28 BA     JSR  $BA28
0873: A5 71        LDA  $71
0875: A4 72        LDY  $72
0877: 18           CLC  
0878: 69 05        ADC  #$05
087A: 90 01        BCC  $087D
087C: C8           INY  
087D: 85 71        STA  $71
087F: 84 72        STY  $72
0881: 20 67 B8     JSR  $B867
0884: A9 5C        LDA  #$5C
0886: A0 00        LDY  #$00
0888: C6 67        DEC  $67
088A: D0 E4        BNE  $0870
088C: 60           RTS  
088D: 98           TYA  
088E: 35 44        AND  $44,X
0890: 7A           ???  
0891: 00           BRK  
0892: 68           PLA  
0893: 28           PLP  
0894: B1 46        LDA  ($46),Y
0896: 00           BRK  
0897: 20 2B BC     JSR  $BC2B
089A: 30 37        BMI  $08D3
089C: D0 20        BNE  $08BE
089E: 20 F3 FF     JSR  $FFF3
08A1: 86 22        STX  $22
08A3: 84 23        STY  $23
08A5: A0 04        LDY  #$04
08A7: B1 22        LDA  ($22),Y
08A9: 85 62        STA  $62
08AB: C8           INY  
08AC: B1 22        LDA  ($22),Y
08AE: 85 64        STA  $64
08B0: A0 08        LDY  #$08
08B2: B1 22        LDA  ($22),Y
08B4: 85 63        STA  $63
08B6: C8           INY  
08B7: B1 22        LDA  ($22),Y
08B9: 85 65        STA  $65
08BB: 4C E3 E0     JMP  $E0E3
08BE: A9 8B        LDA  #$8B
08C0: A0 00        LDY  #$00
08C2: 20 A2 BB     JSR  $BBA2
08C5: A9 8D        LDA  #$8D
08C7: A0 E0        LDY  #$E0
08C9: 20 28 BA     JSR  $BA28
08CC: A9 92        LDA  #$92
08CE: A0 E0        LDY  #$E0
08D0: 20 67 B8     JSR  $B867
08D3: A6 65        LDX  $65
08D5: A5 62        LDA  $62
08D7: 85 65        STA  $65
08D9: 86 62        STX  $62
08DB: A6 63        LDX  $63
08DD: A5 64        LDA  $64
08DF: 85 63        STA  $63
08E1: 86 64        STX  $64
08E3: A9 00        LDA  #$00
08E5: 85 66        STA  $66
08E7: A5 61        LDA  $61
08E9: 85 70        STA  $70
08EB: A9 80        LDA  #$80
08ED: 85 61        STA  $61
08EF: 20 D7 B8     JSR  $B8D7
08F2: A2 8B        LDX  #$8B
08F4: A0 00        LDY  #$00
08F6: 4C D4 BB     JMP  $BBD4
08F9: C9 F0        CMP  #$F0
08FB: D0 07        BNE  $0904
08FD: 84 38        STY  $38
08FF: A8           TAY  
0900: A2 37        LDX  #$37
0902: BD 00 0F     LDA  $0F00,X
0905: 9D 10 02     STA  $0210,X
0908: CA           DEX  
0909: 10 F7        BPL  $0902
090B: A9 00        LDA  #$00
090D: A0 10        LDY  #$10
090F: A2 70        LDX  #$70
0911: 85 03        STA  $03
0913: 84 04        STY  $04
0915: 85 05        STA  $05
0917: 86 06        STX  $06
0919: A2 30        LDX  #$30
091B: A0 00        LDY  #$00
091D: B1 03        LDA  ($03),Y
091F: 91 05        STA  ($05),Y
0921: C8           INY  
0922: D0 F9        BNE  $091D
0924: E6 04        INC  $04
0926: E6 06        INC  $06
0928: CA           DEX  
0929: D0 F2        BNE  $091D
092B: 4C C0 74     JMP  $74C0
092E: A2 B7        LDX  #$B7
0930: A9 E1        LDA  #$E1
0932: 48           PHA  
0933: A9 46        LDA  #$46
0935: 48           PHA  
0936: AD 0F 03     LDA  $030F
0939: 48           PHA  
093A: AD 0C 03     LDA  $030C
093D: AE 0D 03     LDX  $030D
0940: AC 0E 03     LDY  $030E
0943: 28           PLP  
0944: 6C 14 00     JMP  ($0014)
0947: 08           PHP  
0948: 8D 0C 03     STA  $030C
094B: 8E 0D 03     STX  $030D
094E: 8C 0E 03     STY  $030E
0951: 68           PLA  
0952: 8D 0F 03     STA  $030F
0955: 60           RTS  
0956: 20 D4 E1     JSR  $E1D4
0959: A6 2D        LDX  $2D
095B: A4 2E        LDY  $2E
095D: A9 2B        LDA  #$2B
095F: 20 D8 FF     JSR  $FFD8
0962: B0 95        BCS  $08F9
0964: 60           RTS  
0965: A9 01        LDA  #$01
0967: 2C A9 00     BIT  $00A9
096A: 85 0A        STA  $0A
096C: 20 D4 E1     JSR  $E1D4
096F: A5 0A        LDA  $0A
0971: A6 2B        LDX  $2B
0973: A4 2C        LDY  $2C
0975: 20 D5 FF     JSR  $FFD5
0978: B0 57        BCS  $09D1
097A: A5 0A        LDA  $0A
097C: F0 17        BEQ  $0995
097E: A2 1C        LDX  #$1C
0980: 20 B7 FF     JSR  $FFB7
0983: 29 10        AND  #$10
0985: D0 17        BNE  $099E
0987: A5 7A        LDA  $7A
0989: C9 02        CMP  #$02
098B: F0 07        BEQ  $0994
098D: A9 64        LDA  #$64
098F: A0 A3        LDY  #$A3
0991: 4C 1E AB     JMP  $AB1E
0994: 60           RTS  
0995: 20 B7 FF     JSR  $FFB7
0998: 29 BF        AND  #$BF
099A: F0 05        BEQ  $09A1
099C: A2 1D        LDX  #$1D
099E: 4C 37 A4     JMP  $A437
09A1: A5 7B        LDA  $7B
09A3: C9 02        CMP  #$02
09A5: D0 0E        BNE  $09B5
09A7: 86 2D        STX  $2D
09A9: 84 2E        STY  $2E
09AB: A9 76        LDA  #$76
09AD: A0 A3        LDY  #$A3
09AF: 20 1E AB     JSR  $AB1E
09B2: 4C 2A A5     JMP  $A52A
09B5: 20 8E A6     JSR  $A68E
09B8: 20 33 A5     JSR  $A533
09BB: 4C 77 A6     JMP  $A677
09BE: 20 19 E2     JSR  $E219
09C1: 20 C0 FF     JSR  $FFC0
09C4: B0 0B        BCS  $09D1
09C6: 60           RTS  
09C7: 20 19 E2     JSR  $E219
09CA: A5 49        LDA  $49
09CC: 20 C3 FF     JSR  $FFC3
09CF: 90 C3        BCC  $0994
09D1: 4C F9 E0     JMP  $E0F9
09D4: A9 00        LDA  #$00
09D6: 20 BD FF     JSR  $FFBD
09D9: A2 01        LDX  #$01
09DB: A0 00        LDY  #$00
09DD: 20 BA FF     JSR  $FFBA
09E0: 20 06 E2     JSR  $E206
09E3: 20 57 E2     JSR  $E257
09E6: 20 06 E2     JSR  $E206
09E9: 20 00 E2     JSR  $E200
09EC: A0 00        LDY  #$00
09EE: 86 49        STX  $49
09F0: 20 BA FF     JSR  $FFBA
09F3: 20 06 E2     JSR  $E206
09F6: 20 00 E2     JSR  $E200
09F9: 8A           TXA  
09FA: A8           TAY  
09FB: A6 49        LDX  $49
09FD: 4C BA FF     JMP  $FFBA
0A00: 20 0E E2     JSR  $E20E
0A03: 4C 9E B7     JMP  $B79E
0A06: 20 79 00     JSR  $0079
0A09: D0 02        BNE  $0A0D
0A0B: 68           PLA  
0A0C: 68           PLA  
0A0D: 60           RTS  
0A0E: 20 FD AE     JSR  $AEFD
0A11: 20 79 00     JSR  $0079
0A14: D0 F7        BNE  $0A0D
0A16: 4C 08 AF     JMP  $AF08
0A19: A9 00        LDA  #$00
0A1B: 20 BD FF     JSR  $FFBD
0A1E: 20 11 E2     JSR  $E211
0A21: 20 9E B7     JSR  $B79E
0A24: 86 49        STX  $49
0A26: 8A           TXA  
0A27: A2 01        LDX  #$01
0A29: A0 00        LDY  #$00
0A2B: 20 BA FF     JSR  $FFBA
0A2E: 20 06 E2     JSR  $E206
0A31: 20 00 E2     JSR  $E200
0A34: 86 4A        STX  $4A
0A36: A0 00        LDY  #$00
0A38: A5 49        LDA  $49
0A3A: E0 03        CPX  #$03
0A3C: 90 01        BCC  $0A3F
0A3E: 88           DEY  
0A3F: 20 BA FF     JSR  $FFBA
0A42: 20 06 E2     JSR  $E206
0A45: 20 00 E2     JSR  $E200
0A48: 8A           TXA  
0A49: A8           TAY  
0A4A: A6 4A        LDX  $4A
0A4C: A5 49        LDA  $49
0A4E: 20 BA FF     JSR  $FFBA
0A51: 20 06 E2     JSR  $E206
0A54: 20 0E E2     JSR  $E20E
0A57: 20 9E AD     JSR  $AD9E
0A5A: 20 A3 B6     JSR  $B6A3
0A5D: A6 22        LDX  $22
0A5F: A4 23        LDY  $23
0A61: 4C BD FF     JMP  $FFBD
0A64: A9 E0        LDA  #$E0
0A66: A0 E2        LDY  #$E2
0A68: 20 67 B8     JSR  $B867
0A6B: 20 0C BC     JSR  $BC0C
0A6E: A9 E5        LDA  #$E5
0A70: A0 E2        LDY  #$E2
0A72: A6 6E        LDX  $6E
0A74: 20 07 BB     JSR  $BB07
0A77: 20 0C BC     JSR  $BC0C
0A7A: 20 CC BC     JSR  $BCCC
0A7D: A9 00        LDA  #$00
0A7F: 85 6F        STA  $6F
0A81: 20 53 B8     JSR  $B853
0A84: A9 EA        LDA  #$EA
0A86: A0 E2        LDY  #$E2
0A88: 20 50 B8     JSR  $B850
0A8B: A5 66        LDA  $66
0A8D: 48           PHA  
0A8E: 10 0D        BPL  $0A9D
0A90: 20 49 B8     JSR  $B849
0A93: A5 66        LDA  $66
0A95: 30 09        BMI  $0AA0
0A97: A5 12        LDA  $12
0A99: 49 FF        EOR  #$FF
0A9B: 85 12        STA  $12
0A9D: 20 B4 BF     JSR  $BFB4
0AA0: A9 EA        LDA  #$EA
0AA2: A0 E2        LDY  #$E2
0AA4: 20 67 B8     JSR  $B867
0AA7: 68           PLA  
0AA8: 10 03        BPL  $0AAD
0AAA: 20 B4 BF     JSR  $BFB4
0AAD: A9 EF        LDA  #$EF
0AAF: A0 E2        LDY  #$E2
0AB1: 4C 43 E0     JMP  $E043
0AB4: 20 CA BB     JSR  $BBCA
0AB7: A9 00        LDA  #$00
0AB9: 85 12        STA  $12
0ABB: 20 6B E2     JSR  $E26B
0ABE: A2 4E        LDX  #$4E
0AC0: A0 00        LDY  #$00
0AC2: 20 F6 E0     JSR  $E0F6
0AC5: A9 57        LDA  #$57
0AC7: A0 00        LDY  #$00
0AC9: 20 A2 BB     JSR  $BBA2
0ACC: A9 00        LDA  #$00
0ACE: 85 66        STA  $66
0AD0: A5 12        LDA  $12
0AD2: 20 DC E2     JSR  $E2DC
0AD5: A9 4E        LDA  #$4E
0AD7: A0 00        LDY  #$00
0AD9: 4C 0F BB     JMP  $BB0F
0ADC: 48           PHA  
0ADD: 4C 9D E2     JMP  $E29D
0AE0: 81 49        STA  ($49,X)
0AE2: 0F           ???  
0AE3: DA           ???  
0AE4: A2 83        LDX  #$83
0AE6: 49 0F        EOR  #$0F
0AE8: DA           ???  
0AE9: A2 7F        LDX  #$7F
0AEB: 00           BRK  
0AEC: 00           BRK  
0AED: 00           BRK  
0AEE: 00           BRK  
0AEF: 05 84        ORA  $84
0AF1: E6 1A        INC  $1A
0AF3: 2D 1B 86     AND  $861B
0AF6: 28           PLP  
0AF7: 07           ???  
0AF8: FB           ???  
0AF9: F8           SED  
0AFA: 87           ???  
0AFB: 99 68 89     STA  $8968,Y
0AFE: 01 87        ORA  ($87,X)
0B00: 23           ???  
0B01: 35 DF        AND  $DF,X
0B03: E1 86        SBC  ($86,X)
0B05: A5 5D        LDA  $5D
0B07: E7           ???  
0B08: 28           PLP  
0B09: 83           ???  
0B0A: 49 0F        EOR  #$0F
0B0C: DA           ???  
0B0D: A2 A5        LDX  #$A5
0B0F: 66 48        ROR  $48
0B11: 10 03        BPL  $0B16
0B13: 20 B4 BF     JSR  $BFB4
0B16: A5 61        LDA  $61
0B18: 48           PHA  
0B19: C9 81        CMP  #$81
0B1B: 90 07        BCC  $0B24
0B1D: A9 BC        LDA  #$BC
0B1F: A0 B9        LDY  #$B9
0B21: 20 0F BB     JSR  $BB0F
0B24: A9 3E        LDA  #$3E
0B26: A0 E3        LDY  #$E3
0B28: 20 43 E0     JSR  $E043
0B2B: 68           PLA  
0B2C: C9 81        CMP  #$81
0B2E: 90 07        BCC  $0B37
0B30: A9 E0        LDA  #$E0
0B32: A0 E2        LDY  #$E2
0B34: 20 50 B8     JSR  $B850
0B37: 68           PLA  
0B38: 10 03        BPL  $0B3D
0B3A: 4C B4 BF     JMP  $BFB4
0B3D: 60           RTS  
0B3E: 0B           ???  
0B3F: 76 B3        ROR  $B3,X
0B41: 83           ???  
0B42: BD D3 79     LDA  $79D3,X
0B45: 1E F4 A6     ASL  $A6F4,X
0B48: F5 7B        SBC  $7B,X
0B4A: 83           ???  
0B4B: FC           ???  
0B4C: B0 10        BCS  $0B5E
0B4E: 7C           ???  
0B4F: 0C           ???  
0B50: 1F           ???  
0B51: 67           ???  
0B52: CA           DEX  
0B53: 7C           ???  
0B54: DE 53 CB     DEC  $CB53,X
0B57: C1 7D        CMP  ($7D,X)
0B59: 14           ???  
0B5A: 64           ???  
0B5B: 70 4C        BVS  $0BA9
0B5D: 7D B7 EA     ADC  $EAB7,X
0B60: 51 7A        EOR  ($7A),Y
0B62: 7D 63 30     ADC  $3063,X
0B65: 88           DEY  
0B66: 7E 7E 92     ROR  $927E,X
0B69: 44           ???  
0B6A: 99 3A 7E     STA  $7E3A,Y
0B6D: 4C CC 91     JMP  $91CC
0B70: C7           ???  
0B71: 7F           ???  
0B72: AA           TAX  
0B73: AA           TAX  
0B74: AA           TAX  
0B75: 13           ???  
0B76: 81 00        STA  ($00,X)
0B78: 00           BRK  
0B79: 00           BRK  
0B7A: 00           BRK  
0B7B: 20 CC FF     JSR  $FFCC
0B7E: A9 00        LDA  #$00
0B80: 85 13        STA  $13
0B82: 20 7A A6     JSR  $A67A
0B85: 58           CLI  
0B86: A2 80        LDX  #$80
0B88: 6C 00 03     JMP  ($0300)
0B8B: 8A           TXA  
0B8C: 30 03        BMI  $0B91
0B8E: 4C 3A A4     JMP  $A43A
0B91: 4C 74 A4     JMP  $A474
0B94: 20 53 E4     JSR  $E453
0B97: 20 BF E3     JSR  $E3BF
0B9A: 20 22 E4     JSR  $E422
0B9D: A2 FB        LDX  #$FB
0B9F: 9A           TXS  
0BA0: D0 E4        BNE  $0B86
0BA2: E6 7A        INC  $7A
0BA4: D0 02        BNE  $0BA8
0BA6: E6 7B        INC  $7B
0BA8: AD 60 EA     LDA  $EA60
0BAB: C9 3A        CMP  #$3A
0BAD: B0 0A        BCS  $0BB9
0BAF: C9 20        CMP  #$20
0BB1: F0 EF        BEQ  $0BA2
0BB3: 38           SEC  
0BB4: E9 30        SBC  #$30
0BB6: 38           SEC  
0BB7: E9 D0        SBC  #$D0
0BB9: 60           RTS  
0BBA: 80           ???  
0BBB: 4F           ???  
0BBC: C7           ???  
0BBD: 52           ???  
0BBE: 58           CLI  
0BBF: A9 4C        LDA  #$4C
0BC1: 85 54        STA  $54
0BC3: 8D 10 03     STA  $0310
0BC6: A9 48        LDA  #$48
0BC8: A0 B2        LDY  #$B2
0BCA: 8D 11 03     STA  $0311
0BCD: 8C 12 03     STY  $0312
0BD0: A9 91        LDA  #$91
0BD2: A0 B3        LDY  #$B3
0BD4: 85 05        STA  $05
0BD6: 84 06        STY  $06
0BD8: A9 AA        LDA  #$AA
0BDA: A0 B1        LDY  #$B1
0BDC: 85 03        STA  $03
0BDE: 84 04        STY  $04
0BE0: A2 1C        LDX  #$1C
0BE2: BD A2 E3     LDA  $E3A2,X
0BE5: 95 73        STA  $73,X
0BE7: CA           DEX  
0BE8: 10 F8        BPL  $0BE2
0BEA: A9 03        LDA  #$03
0BEC: 85 53        STA  $53
0BEE: A9 00        LDA  #$00
0BF0: 85 68        STA  $68
0BF2: 85 13        STA  $13
0BF4: 85 18        STA  $18
0BF6: A2 01        LDX  #$01
0BF8: 8E FD 01     STX  $01FD
0BFB: 8E FC 01     STX  $01FC
0BFE: A2 19        LDX  #$19
0C00: 86 16        STX  $16
0C02: 38           SEC  
0C03: 20 9C FF     JSR  $FF9C
0C06: 86 2B        STX  $2B
0C08: 84 2C        STY  $2C
0C0A: 38           SEC  
0C0B: 20 99 FF     JSR  $FF99
0C0E: 86 37        STX  $37
0C10: 84 38        STY  $38
0C12: 86 33        STX  $33
0C14: 84 34        STY  $34
0C16: A0 00        LDY  #$00
0C18: 98           TYA  
0C19: 91 2B        STA  ($2B),Y
0C1B: E6 2B        INC  $2B
0C1D: D0 02        BNE  $0C21
0C1F: E6 2C        INC  $2C
0C21: 60           RTS  
0C22: A5 2B        LDA  $2B
0C24: A4 2C        LDY  $2C
0C26: 20 08 A4     JSR  $A408
0C29: A9 73        LDA  #$73
0C2B: A0 E4        LDY  #$E4
0C2D: 20 1E AB     JSR  $AB1E
0C30: A5 37        LDA  $37
0C32: 38           SEC  
0C33: E5 2B        SBC  $2B
0C35: AA           TAX  
0C36: A5 38        LDA  $38
0C38: E5 2C        SBC  $2C
0C3A: 20 CD BD     JSR  $BDCD
0C3D: A9 60        LDA  #$60
0C3F: A0 E4        LDY  #$E4
0C41: 20 1E AB     JSR  $AB1E
0C44: 4C 44 A6     JMP  $A644
0C47: 8B           ???  
0C48: E3           ???  
0C49: 83           ???  
0C4A: A4 7C        LDY  $7C
0C4C: A5 1A        LDA  $1A
0C4E: A7           ???  
0C4F: E4 A7        CPX  $A7
0C51: 86 AE        STX  $AE
0C53: A2 0B        LDX  #$0B
0C55: BD 47 E4     LDA  $E447,X
0C58: 9D 00 03     STA  $0300,X
0C5B: CA           DEX  
0C5C: 10 F7        BPL  $0C55
0C5E: 60           RTS  
0C5F: 00           BRK  
0C60: 20 42 41     JSR  $4142
0C63: 53           ???  
0C64: 49 43        EOR  #$43
0C66: 20 42 59     JSR  $5942
0C69: 54           ???  
0C6A: 45 53        EOR  $53
0C6C: 20 46 52     JSR  $5246
0C6F: 45 45        EOR  $45
0C71: 0D 00 93     ORA  $9300
0C74: 0D 20 20     ORA  $2020
0C77: 20 20 2A     JSR  $2A20
0C7A: 2A           ROL  
0C7B: 2A           ROL  
0C7C: 2A           ROL  
0C7D: 20 43 4F     JSR  $4F43
0C80: 4D 4D 4F     EOR  $4F4D
0C83: 44           ???  
0C84: 4F           ???  
0C85: 52           ???  
0C86: 45 20        EOR  $20
0C88: 36 34        ROL  $34,X
0C8A: 20 42 41     JSR  $4142
0C8D: 53           ???  
0C8E: 49 43        EOR  #$43
0C90: 20 56 32     JSR  $3256
0C93: 20 2A 2A     JSR  $2A2A
0C96: 2A           ROL  
0C97: 2A           ROL  
0C98: 0D 0D 20     ORA  $200D
0C9B: 36 34        ROL  $34,X
0C9D: 4B           ???  
0C9E: 20 52 41     JSR  $4152
0CA1: 4D 20 53     EOR  $5320
0CA4: 59 53 54     EOR  $5453,Y
0CA7: 45 4D        EOR  $4D
0CA9: 20 20 00     JSR  $0020
0CAC: 81 48        STA  ($48,X)
0CAE: 20 C9 FF     JSR  $FFC9
0CB1: AA           TAX  
0CB2: 68           PLA  
0CB3: 90 01        BCC  $0CB6
0CB5: 8A           TXA  
0CB6: 60           RTS  
0CB7: AA           TAX  
0CB8: AA           TAX  
0CB9: AA           TAX  
0CBA: AA           TAX  
0CBB: AA           TAX  
0CBC: AA           TAX  
0CBD: AA           TAX  
0CBE: AA           TAX  
0CBF: AA           TAX  
0CC0: AA           TAX  
0CC1: AA           TAX  
0CC2: AA           TAX  
0CC3: AA           TAX  
0CC4: AA           TAX  
0CC5: AA           TAX  
0CC6: AA           TAX  
0CC7: AA           TAX  
0CC8: AA           TAX  
0CC9: AA           TAX  
0CCA: AA           TAX  
0CCB: AA           TAX  
0CCC: AA           TAX  
0CCD: AA           TAX  
0CCE: AA           TAX  
0CCF: AA           TAX  
0CD0: AA           TAX  
0CD1: AA           TAX  
0CD2: AA           TAX  
0CD3: 85 A9        STA  $A9
0CD5: A9 01        LDA  #$01
0CD7: 85 AB        STA  $AB
0CD9: 60           RTS  
0CDA: AD 86 02     LDA  $0286
0CDD: 91 F3        STA  ($F3),Y
0CDF: 60           RTS  
0CE0: 69 02        ADC  #$02
0CE2: A4 91        LDY  $91
0CE4: C8           INY  
0CE5: D0 04        BNE  $0CEB
0CE7: C5 A1        CMP  $A1
0CE9: D0 F7        BNE  $0CE2
0CEB: 60           RTS  
0CEC: 19 26 44     ORA  $4426,Y
0CEF: 19 1A 11     ORA  $111A,Y
0CF2: E8           INX  
0CF3: 0D 70 0C     ORA  $0C70
0CF6: 06 06        ASL  $06
0CF8: D1 02        CMP  ($02),Y
0CFA: 37           ???  
0CFB: 01 AE        ORA  ($AE,X)
0CFD: 00           BRK  
0CFE: 69 00        ADC  #$00
0D00: A2 00        LDX  #$00
0D02: A0 DC        LDY  #$DC
0D04: 60           RTS  
0D05: A2 28        LDX  #$28
0D07: A0 19        LDY  #$19
0D09: 60           RTS  
0D0A: B0 07        BCS  $0D13
0D0C: 86 D6        STX  $D6
0D0E: 84 D3        STY  $D3
0D10: 20 6C E5     JSR  $E56C
0D13: A6 D6        LDX  $D6
0D15: A4 D3        LDY  $D3
0D17: 60           RTS  
0D18: 20 A0 E5     JSR  $E5A0
0D1B: A9 00        LDA  #$00
0D1D: 8D 91 02     STA  $0291
0D20: 85 CF        STA  $CF
0D22: A9 48        LDA  #$48
0D24: 8D 8F 02     STA  $028F
0D27: A9 EB        LDA  #$EB
0D29: 8D 90 02     STA  $0290
0D2C: A9 0A        LDA  #$0A
0D2E: 8D 89 02     STA  $0289
0D31: 8D 8C 02     STA  $028C
0D34: A9 0E        LDA  #$0E
0D36: 8D 86 02     STA  $0286
0D39: A9 04        LDA  #$04
0D3B: 8D 8B 02     STA  $028B
0D3E: A9 0C        LDA  #$0C
0D40: 85 CD        STA  $CD
0D42: 85 CC        STA  $CC
0D44: AD 88 02     LDA  $0288
0D47: 09 80        ORA  #$80
0D49: A8           TAY  
0D4A: A9 00        LDA  #$00
0D4C: AA           TAX  
0D4D: 94 D9        STY  $D9,X
0D4F: 18           CLC  
0D50: 69 28        ADC  #$28
0D52: 90 01        BCC  $0D55
0D54: C8           INY  
0D55: E8           INX  
0D56: E0 1A        CPX  #$1A
0D58: D0 F3        BNE  $0D4D
0D5A: A9 FF        LDA  #$FF
0D5C: 95 D9        STA  $D9,X
0D5E: A2 18        LDX  #$18
0D60: 20 FF E9     JSR  $E9FF
0D63: CA           DEX  
0D64: 10 FA        BPL  $0D60
0D66: A0 00        LDY  #$00
0D68: 84 D3        STY  $D3
0D6A: 84 D6        STY  $D6
0D6C: A6 D6        LDX  $D6
0D6E: A5 D3        LDA  $D3
0D70: B4 D9        LDY  $D9,X
0D72: 30 08        BMI  $0D7C
0D74: 18           CLC  
0D75: 69 28        ADC  #$28
0D77: 85 D3        STA  $D3
0D79: CA           DEX  
0D7A: 10 F4        BPL  $0D70
0D7C: 20 F0 E9     JSR  $E9F0
0D7F: A9 27        LDA  #$27
0D81: E8           INX  
0D82: B4 D9        LDY  $D9,X
0D84: 30 06        BMI  $0D8C
0D86: 18           CLC  
0D87: 69 28        ADC  #$28
0D89: E8           INX  
0D8A: 10 F6        BPL  $0D82
0D8C: 85 D5        STA  $D5
0D8E: 4C 24 EA     JMP  $EA24
0D91: E4 C9        CPX  $C9
0D93: F0 03        BEQ  $0D98
0D95: 4C ED E6     JMP  $E6ED
0D98: 60           RTS  
0D99: EA           NOP  
0D9A: 20 A0 E5     JSR  $E5A0
0D9D: 4C 66 E5     JMP  $E566
0DA0: A9 03        LDA  #$03
0DA2: 85 9A        STA  $9A
0DA4: A9 00        LDA  #$00
0DA6: 85 99        STA  $99
0DA8: A2 2F        LDX  #$2F
0DAA: BD B8 EC     LDA  $ECB8,X
0DAD: 9D FF CF     STA  $CFFF,X
0DB0: CA           DEX  
0DB1: D0 F7        BNE  $0DAA
0DB3: 60           RTS  
0DB4: AC 77 02     LDY  $0277
0DB7: A2 00        LDX  #$00
0DB9: BD 78 02     LDA  $0278,X
0DBC: 9D 77 02     STA  $0277,X
0DBF: E8           INX  
0DC0: E4 C6        CPX  $C6
0DC2: D0 F5        BNE  $0DB9
0DC4: C6 C6        DEC  $C6
0DC6: 98           TYA  
0DC7: 58           CLI  
0DC8: 18           CLC  
0DC9: 60           RTS  
0DCA: 20 16 E7     JSR  $E716
0DCD: A5 C6        LDA  $C6
0DCF: 85 CC        STA  $CC
0DD1: 8D 92 02     STA  $0292
0DD4: F0 F7        BEQ  $0DCD
0DD6: 78           SEI  
0DD7: A5 CF        LDA  $CF
0DD9: F0 0C        BEQ  $0DE7
0DDB: A5 CE        LDA  $CE
0DDD: AE 87 02     LDX  $0287
0DE0: A0 00        LDY  #$00
0DE2: 84 CF        STY  $CF
0DE4: 20 13 EA     JSR  $EA13
0DE7: 20 B4 E5     JSR  $E5B4
0DEA: C9 83        CMP  #$83
0DEC: D0 10        BNE  $0DFE
0DEE: A2 09        LDX  #$09
0DF0: 78           SEI  
0DF1: 86 C6        STX  $C6
0DF3: BD E6 EC     LDA  $ECE6,X
0DF6: 9D 76 02     STA  $0276,X
0DF9: CA           DEX  
0DFA: D0 F7        BNE  $0DF3
0DFC: F0 CF        BEQ  $0DCD
0DFE: C9 0D        CMP  #$0D
0E00: D0 C8        BNE  $0DCA
0E02: A4 D5        LDY  $D5
0E04: 84 D0        STY  $D0
0E06: B1 D1        LDA  ($D1),Y
0E08: C9 20        CMP  #$20
0E0A: D0 03        BNE  $0E0F
0E0C: 88           DEY  
0E0D: D0 F7        BNE  $0E06
0E0F: C8           INY  
0E10: 84 C8        STY  $C8
0E12: A0 00        LDY  #$00
0E14: 8C 92 02     STY  $0292
0E17: 84 D3        STY  $D3
0E19: 84 D4        STY  $D4
0E1B: A5 C9        LDA  $C9
0E1D: 30 1B        BMI  $0E3A
0E1F: A6 D6        LDX  $D6
0E21: 20 91 E5     JSR  $E591
0E24: E4 C9        CPX  $C9
0E26: D0 12        BNE  $0E3A
0E28: A5 CA        LDA  $CA
0E2A: 85 D3        STA  $D3
0E2C: C5 C8        CMP  $C8
0E2E: 90 0A        BCC  $0E3A
0E30: B0 2B        BCS  $0E5D
0E32: 98           TYA  
0E33: 48           PHA  
0E34: 8A           TXA  
0E35: 48           PHA  
0E36: A5 D0        LDA  $D0
0E38: F0 93        BEQ  $0DCD
0E3A: A4 D3        LDY  $D3
0E3C: B1 D1        LDA  ($D1),Y
0E3E: 85 D7        STA  $D7
0E40: 29 3F        AND  #$3F
0E42: 06 D7        ASL  $D7
0E44: 24 D7        BIT  $D7
0E46: 10 02        BPL  $0E4A
0E48: 09 80        ORA  #$80
0E4A: 90 04        BCC  $0E50
0E4C: A6 D4        LDX  $D4
0E4E: D0 04        BNE  $0E54
0E50: 70 02        BVS  $0E54
0E52: 09 40        ORA  #$40
0E54: E6 D3        INC  $D3
0E56: 20 84 E6     JSR  $E684
0E59: C4 C8        CPY  $C8
0E5B: D0 17        BNE  $0E74
0E5D: A9 00        LDA  #$00
0E5F: 85 D0        STA  $D0
0E61: A9 0D        LDA  #$0D
0E63: A6 99        LDX  $99
0E65: E0 03        CPX  #$03
0E67: F0 06        BEQ  $0E6F
0E69: A6 9A        LDX  $9A
0E6B: E0 03        CPX  #$03
0E6D: F0 03        BEQ  $0E72
0E6F: 20 16 E7     JSR  $E716
0E72: A9 0D        LDA  #$0D
0E74: 85 D7        STA  $D7
0E76: 68           PLA  
0E77: AA           TAX  
0E78: 68           PLA  
0E79: A8           TAY  
0E7A: A5 D7        LDA  $D7
0E7C: C9 DE        CMP  #$DE
0E7E: D0 02        BNE  $0E82
0E80: A9 FF        LDA  #$FF
0E82: 18           CLC  
0E83: 60           RTS  
0E84: C9 22        CMP  #$22
0E86: D0 08        BNE  $0E90
0E88: A5 D4        LDA  $D4
0E8A: 49 01        EOR  #$01
0E8C: 85 D4        STA  $D4
0E8E: A9 22        LDA  #$22
0E90: 60           RTS  
0E91: 09 40        ORA  #$40
0E93: A6 C7        LDX  $C7
0E95: F0 02        BEQ  $0E99
0E97: 09 80        ORA  #$80
0E99: A6 D8        LDX  $D8
0E9B: F0 02        BEQ  $0E9F
0E9D: C6 D8        DEC  $D8
0E9F: AE 86 02     LDX  $0286
0EA2: 20 13 EA     JSR  $EA13
0EA5: 20 B6 E6     JSR  $E6B6
0EA8: 68           PLA  
0EA9: A8           TAY  
0EAA: A5 D8        LDA  $D8
0EAC: F0 02        BEQ  $0EB0
0EAE: 46 D4        LSR  $D4
0EB0: 68           PLA  
0EB1: AA           TAX  
0EB2: 68           PLA  
0EB3: 18           CLC  
0EB4: 58           CLI  
0EB5: 60           RTS  
0EB6: 20 B3 E8     JSR  $E8B3
0EB9: E6 D3        INC  $D3
0EBB: A5 D5        LDA  $D5
0EBD: C5 D3        CMP  $D3
0EBF: B0 3F        BCS  $0F00
0EC1: C9 4F        CMP  #$4F
0EC3: F0 32        BEQ  $0EF7
0EC5: AD 92 02     LDA  $0292
0EC8: F0 03        BEQ  $0ECD
0ECA: 4C 67 E9     JMP  $E967
0ECD: A6 D6        LDX  $D6
0ECF: E0 19        CPX  #$19
0ED1: 90 07        BCC  $0EDA
0ED3: 20 EA E8     JSR  $E8EA
0ED6: C6 D6        DEC  $D6
0ED8: A6 D6        LDX  $D6
0EDA: 16 D9        ASL  $D9,X
0EDC: 56 D9        LSR  $D9,X
0EDE: E8           INX  
0EDF: B5 D9        LDA  $D9,X
0EE1: 09 80        ORA  #$80
0EE3: 95 D9        STA  $D9,X
0EE5: CA           DEX  
0EE6: A5 D5        LDA  $D5
0EE8: 18           CLC  
0EE9: 69 28        ADC  #$28
0EEB: 85 D5        STA  $D5
0EED: B5 D9        LDA  $D9,X
0EEF: 30 03        BMI  $0EF4
0EF1: CA           DEX  
0EF2: D0 F9        BNE  $0EED
0EF4: 4C F0 E9     JMP  $E9F0
0EF7: C6 D6        DEC  $D6
0EF9: 20 7C E8     JSR  $E87C
0EFC: A9 00        LDA  #$00
0EFE: 85 D3        STA  $D3
0F00: AD 12 D0     LDA  $D012
0F03: 29 07        AND  #$07
0F05: C9 03        CMP  #$03
0F07: 90 F7        BCC  $0F00
0F09: 86 05        STX  $05
0F0B: A9 27        LDA  #$27
0F0D: 8D 00 DD     STA  $DD00
0F10: CD 00 DD     CMP  $DD00
0F13: D0 FB        BNE  $0F10
0F15: A9 07        LDA  #$07
0F17: 8D 00 DD     STA  $DD00
0F1A: A2 03        LDX  #$03
0F1C: A9 70        LDA  #$70
0F1E: 46 05        LSR  $05
0F20: 6A           ROR  
0F21: 46 05        LSR  $05
0F23: 6A           ROR  
0F24: 4A           LSR  
0F25: 4A           LSR  
0F26: EA           NOP  
0F27: 8D 00 DD     STA  $DD00
0F2A: CA           DEX  
0F2B: 10 EF        BPL  $0F1C
0F2D: A2 03        LDX  #$03
0F2F: CA           DEX  
0F30: D0 FD        BNE  $0F2F
0F32: A9 07        LDA  #$07
0F34: 8D 00 DD     STA  $DD00
0F37: 60           RTS  
0F38: AD 29 02     LDA  $0229
0F3B: D0 02        BNE  $0F3F
0F3D: 29 3F        AND  #$3F
0F3F: 20 84 E6     JSR  $E684
0F42: 4C 93 E6     JMP  $E693
0F45: A6 D8        LDX  $D8
0F47: F0 03        BEQ  $0F4C
0F49: 4C 97 E6     JMP  $E697
0F4C: C9 14        CMP  #$14
0F4E: D0 2E        BNE  $0F7E
0F50: 98           TYA  
0F51: D0 06        BNE  $0F59
0F53: 20 01 E7     JSR  $E701
0F56: 4C 73 E7     JMP  $E773
0F59: 20 A1 E8     JSR  $E8A1
0F5C: 88           DEY  
0F5D: 84 D3        STY  $D3
0F5F: 20 24 EA     JSR  $EA24
0F62: C8           INY  
0F63: B1 D1        LDA  ($D1),Y
0F65: 88           DEY  
0F66: 91 D1        STA  ($D1),Y
0F68: C8           INY  
0F69: B1 F3        LDA  ($F3),Y
0F6B: 88           DEY  
0F6C: 91 F3        STA  ($F3),Y
0F6E: C8           INY  
0F6F: C4 D5        CPY  $D5
0F71: D0 EF        BNE  $0F62
0F73: A9 20        LDA  #$20
0F75: 91 D1        STA  ($D1),Y
0F77: AD 86 02     LDA  $0286
0F7A: 91 F3        STA  ($F3),Y
0F7C: 10 4D        BPL  $0FCB
0F7E: A6 D4        LDX  $D4
0F80: F0 03        BEQ  $0F85
0F82: 4C 97 E6     JMP  $E697
0F85: C9 12        CMP  #$12
0F87: D0 02        BNE  $0F8B
0F89: 85 C7        STA  $C7
0F8B: C9 13        CMP  #$13
0F8D: D0 03        BNE  $0F92
0F8F: 20 66 E5     JSR  $E566
0F92: C9 1D        CMP  #$1D
0F94: D0 17        BNE  $0FAD
0F96: C8           INY  
0F97: 20 B3 E8     JSR  $E8B3
0F9A: 84 D3        STY  $D3
0F9C: 88           DEY  
0F9D: C4 D5        CPY  $D5
0F9F: 90 09        BCC  $0FAA
0FA1: C6 D6        DEC  $D6
0FA3: 20 7C E8     JSR  $E87C
0FA6: A0 00        LDY  #$00
0FA8: 84 D3        STY  $D3
0FAA: 4C A8 E6     JMP  $E6A8
0FAD: C9 11        CMP  #$11
0FAF: D0 1D        BNE  $0FCE
0FB1: 18           CLC  
0FB2: 98           TYA  
0FB3: 69 28        ADC  #$28
0FB5: A8           TAY  
0FB6: E6 D6        INC  $D6
0FB8: C5 D5        CMP  $D5
0FBA: 90 EC        BCC  $0FA8
0FBC: F0 EA        BEQ  $0FA8
0FBE: C6 D6        DEC  $D6
0FC0: E9 28        SBC  #$28
0FC2: 90 04        BCC  $0FC8
0FC4: 85 D3        STA  $D3
0FC6: D0 F8        BNE  $0FC0
0FC8: 20 7C E8     JSR  $E87C
0FCB: 4C A8 E6     JMP  $E6A8
0FCE: 20 CB E8     JSR  $E8CB
0FD1: 4C 44 EC     JMP  $EC44
0FD4: 29 7F        AND  #$7F
0FD6: C9 7F        CMP  #$7F
0FD8: D0 02        BNE  $0FDC
0FDA: A9 5E        LDA  #$5E
0FDC: C9 20        CMP  #$20
0FDE: 90 03        BCC  $0FE3
0FE0: 4C 91 E6     JMP  $E691
0FE3: C9 0D        CMP  #$0D
0FE5: D0 03        BNE  $0FEA
0FE7: 4C 91 E8     JMP  $E891
0FEA: A6 D4        LDX  $D4
0FEC: D0 3F        BNE  $102D
0FEE: C9 14        CMP  #$14
0FF0: D0 37        BNE  $1029
0FF2: A4 D5        LDY  $D5
0FF4: B1 D1        LDA  ($D1),Y
0FF6: C9 20        CMP  #$20
0FF8: D0 04        BNE  $0FFE
0FFA: C4 D3        CPY  $D3
0FFC: D0 07        BNE  $1005
0FFE: C0 4F        CPY  #$4F
1000: AD 12 D0     LDA  $D012
1003: C9 1E        CMP  #$1E
1005: D0 F9        BNE  $1000
1007: 60           RTS  
1008: A2 00        LDX  #$00
100A: 8E 20 D0     STX  $D020
100D: 8E 21 D0     STX  $D021
1010: E8           INX  
1011: 8E 86 02     STX  $0286
1014: 60           RTS  
1015: 20 E4 FF     JSR  $FFE4
1018: C9 00        CMP  #$00
101A: F0 F9        BEQ  $1015
101C: C9 06        CMP  #$06
101E: F0 01        BEQ  $1021
1020: 60           RTS  
1021: 20 BC 7D     JSR  $7DBC
1024: 20 08 70     JSR  $7008
1027: A9 00        LDA  #$00
1029: 20 77 70     JSR  $7077
102C: 4C C3 74     JMP  $74C3
102F: 48           PHA  
1030: 20 AE FF     JSR  $FFAE
1033: A9 00        LDA  #$00
1035: 85 90        STA  $90
1037: A5 02        LDA  $02
1039: 20 B1 FF     JSR  $FFB1
103C: 68           PLA  
103D: 09 60        ORA  #$60
103F: 20 93 FF     JSR  $FF93
1042: A5 90        LDA  $90
1044: D0 4E        BNE  $1094
1046: 60           RTS  
1047: 48           PHA  
1048: 20 AB FF     JSR  $FFAB
104B: A9 00        LDA  #$00
104D: 85 90        STA  $90
104F: A5 02        LDA  $02
1051: 20 B4 FF     JSR  $FFB4
1054: 68           PLA  
1055: 09 60        ORA  #$60
1057: 20 96 FF     JSR  $FF96
105A: A5 90        LDA  $90
105C: D0 36        BNE  $1094
105E: 60           RTS  
105F: 48           PHA  
1060: 20 AE FF     JSR  $FFAE
1063: A9 00        LDA  #$00
1065: 85 90        STA  $90
1067: A5 02        LDA  $02
1069: 20 B1 FF     JSR  $FFB1
106C: 68           PLA  
106D: 09 F0        ORA  #$F0
106F: 20 93 FF     JSR  $FF93
1072: A5 90        LDA  $90
1074: D0 1E        BNE  $1094
1076: 60           RTS  
1077: 48           PHA  
1078: 20 AE FF     JSR  $FFAE
107B: 20 AB FF     JSR  $FFAB
107E: A9 00        LDA  #$00
1080: 85 90        STA  $90
1082: A5 02        LDA  $02
1084: 20 B1 FF     JSR  $FFB1
1087: 68           PLA  
1088: 09 E0        ORA  #$E0
108A: 20 93 FF     JSR  $FF93
108D: A5 90        LDA  $90
108F: D0 03        BNE  $1094
1091: 4C AE FF     JMP  $FFAE
1094: A2 0A        LDX  #$0A
1096: 20 0E 72     JSR  $720E
1099: 20 15 70     JSR  $7015
109C: 4C C0 74     JMP  $74C0
109F: A9 0F        LDA  #$0F
10A1: 20 2F 70     JSR  $702F
10A4: 4C AE FF     JMP  $FFAE
10A7: A2 00        LDX  #$00
10A9: A0 1C        LDY  #$1C
10AB: 20 28 7D     JSR  $7D28
10AE: 29 04        AND  #$04
10B0: D0 F5        BNE  $10A7
10B2: 60           RTS  
10B3: A2 00        LDX  #$00
10B5: A0 1C        LDY  #$1C
10B7: 20 28 7D     JSR  $7D28
10BA: 09 04        ORA  #$04
10BC: A2 00        LDX  #$00
10BE: A0 1C        LDY  #$1C
10C0: 4C 4F 7D     JMP  $7D4F
10C3: A2 00        LDX  #$00
10C5: A0 1C        LDY  #$1C
10C7: 20 28 7D     JSR  $7D28
10CA: 29 FB        AND  #$FB
10CC: A2 00        LDX  #$00
10CE: A0 1C        LDY  #$1C
10D0: 20 4F 7D     JSR  $7D4F
10D3: A0 00        LDY  #$00
10D5: B1 0F        LDA  ($0F),Y
10D7: 29 7F        AND  #$7F
10D9: 91 0F        STA  ($0F),Y
10DB: 60           RTS  
10DC: A9 0F        LDA  #$0F
10DE: 20 2F 70     JSR  $702F
10E1: A9 49        LDA  #$49
10E3: 20 A8 FF     JSR  $FFA8
10E6: 20 AE FF     JSR  $FFAE
10E9: A9 0F        LDA  #$0F
10EB: 20 47 70     JSR  $7047
10EE: A2 00        LDX  #$00
10F0: 20 A5 FF     JSR  $FFA5
10F3: 9D 00 C0     STA  $C000,X
10F6: C9 0D        CMP  #$0D
10F8: F0 03        BEQ  $10FD
10FA: E8           INX  
10FB: D0 F3        BNE  $10F0
10FD: AD 00 C0     LDA  $C000
1100: 0A           ASL  
1101: 0A           ASL  
1102: 0A           ASL  
1103: 0A           ASL  
1104: 85 30        STA  $30
1106: AD 01 C0     LDA  $C001
1109: 29 0F        AND  #$0F
110B: 05 30        ORA  $30
110D: D0 01        BNE  $1110
110F: 60           RTS  
1110: 20 AF 71     JSR  $71AF
1113: 01 01        ORA  ($01,X)
1115: 16 64        ASL  $64,X
1117: 49 53        EOR  #$53
1119: 4B           ???  
111A: 3A           ???  
111B: 20 00 A2     JSR  $A200
111E: 00           BRK  
111F: BD 00 C0     LDA  $C000,X
1122: C9 0D        CMP  #$0D
1124: F0 0B        BEQ  $1131
1126: 9D 77 07     STA  $0777,X
1129: A9 03        LDA  #$03
112B: 9D 77 DB     STA  $DB77,X
112E: E8           INX  
112F: D0 EE        BNE  $111F
1131: A2 0C        LDX  #$0C
1133: 20 0E 72     JSR  $720E
1136: 20 15 70     JSR  $7015
1139: C9 20        CMP  #$20
113B: D0 F9        BNE  $1136
113D: 4C 24 70     JMP  $7024
1140: B0 06        BCS  $1148
1142: A5 03        LDA  $03
1144: A6 0C        LDX  $0C
1146: 10 04        BPL  $114C
1148: A5 04        LDA  $04
114A: A6 0B        LDX  $0B
114C: 85 02        STA  $02
114E: 86 0A        STX  $0A
1150: 60           RTS  
1151: AA           TAX  
1152: F0 0A        BEQ  $115E
1154: F8           SED  
1155: 18           CLC  
1156: A9 00        LDA  #$00
1158: 69 01        ADC  #$01
115A: CA           DEX  
115B: D0 FB        BNE  $1158
115D: D8           CLD  
115E: 48           PHA  
115F: 4A           LSR  
1160: 4A           LSR  
1161: 4A           LSR  
1162: 4A           LSR  
1163: 09 30        ORA  #$30
1165: 85 30        STA  $30
1167: 68           PLA  
1168: 29 0F        AND  #$0F
116A: 09 30        ORA  #$30
116C: 85 31        STA  $31
116E: 60           RTS  
116F: 08           PHP  
1170: 20 15 70     JSR  $7015
1173: C9 0D        CMP  #$0D
1175: F0 0E        BEQ  $1185
1177: C9 4E        CMP  #$4E
1179: F0 07        BEQ  $1182
117B: C9 59        CMP  #$59
117D: D0 F1        BNE  $1170
117F: 28           PLP  
1180: 38           SEC  
1181: 60           RTS  
1182: 28           PLP  
1183: 18           CLC  
1184: 60           RTS  
1185: 28           PLP  
1186: 60           RTS  
1187: 20 77 74     JSR  $7477
118A: F0 0C        BEQ  $1198
118C: A2 0D        LDX  #$0D
118E: 20 0E 72     JSR  $720E
1191: 20 15 70     JSR  $7015
1194: C9 4F        CMP  #$4F
1196: D0 04        BNE  $119C
1198: 18           CLC  
1199: 4C 40 71     JMP  $7140
119C: C9 42        CMP  #$42
119E: D0 F1        BNE  $1191
11A0: 38           SEC  
11A1: 4C 40 71     JMP  $7140
11A4: E6 06        INC  $06
11A6: D0 02        BNE  $11AA
11A8: E6 07        INC  $07
11AA: A0 00        LDY  #$00
11AC: B1 06        LDA  ($06),Y
11AE: 60           RTS  
11AF: 68           PLA  
11B0: 85 06        STA  $06
11B2: 68           PLA  
11B3: 85 07        STA  $07
11B5: 20 A4 71     JSR  $71A4
11B8: F0 4E        BEQ  $1208
11BA: C9 01        CMP  #$01
11BC: D0 11        BNE  $11CF
11BE: 20 A4 71     JSR  $71A4
11C1: 48           PHA  
11C2: 20 A4 71     JSR  $71A4
11C5: AA           TAX  
11C6: 68           PLA  
11C7: A8           TAY  
11C8: 18           CLC  
11C9: 20 F0 FF     JSR  $FFF0
11CC: 4C B5 71     JMP  $71B5
11CF: C9 03        CMP  #$03
11D1: D0 10        BNE  $11E3
11D3: 20 A4 71     JSR  $71A4
11D6: AA           TAX  
11D7: 20 A4 71     JSR  $71A4
11DA: 20 D2 FF     JSR  $FFD2
11DD: CA           DEX  
11DE: D0 FA        BNE  $11DA
11E0: 4C B5 71     JMP  $71B5
11E3: C9 04        CMP  #$04
11E5: D0 1B        BNE  $1202
11E7: 20 A4 71     JSR  $71A4
11EA: 85 30        STA  $30
11EC: A0 00        LDY  #$00
11EE: 84 31        STY  $31
11F0: B1 30        LDA  ($30),Y
11F2: 20 51 71     JSR  $7151
11F5: A5 30        LDA  $30
11F7: 20 D2 FF     JSR  $FFD2
11FA: A5 31        LDA  $31
11FC: 20 D2 FF     JSR  $FFD2
11FF: 4C B5 71     JMP  $71B5
1202: 20 D2 FF     JSR  $FFD2
1205: 4C B5 71     JMP  $71B5
1208: 20 A4 71     JSR  $71A4
120B: 6C 06 00     JMP  ($0006)
120E: BD 39 72     LDA  $7239,X
1211: 85 06        STA  $06
1213: BD 4C 72     LDA  $724C,X
1216: 85 07        STA  $07
1218: BD 5F 72     LDA  $725F,X
121B: AA           TAX  
121C: A0 27        LDY  #$27
121E: A9 20        LDA  #$20
1220: 99 C0 07     STA  $07C0,Y
1223: A9 01        LDA  #$01
1225: 99 C0 DB     STA  $DBC0,Y
1228: 88           DEY  
1229: 10 F3        BPL  $121E
122B: A0 00        LDY  #$00
122D: B1 06        LDA  ($06),Y
122F: F0 07        BEQ  $1238
1231: 9D C0 07     STA  $07C0,X
1234: C8           INY  
1235: E8           INX  
1236: D0 F5        BNE  $122D
1238: 60           RTS  
1239: 72           ???  
123A: 7E 87 8F     ROR  $8F87,X
123D: 99 AE B6     STA  $B6AE,Y
1240: C1 E6        CMP  ($E6,X)
1242: 0D 15 3C     ORA  $3C15
1245: 53           ???  
1246: 6D 88 AD     ADC  $AD88
1249: B8           CLV  
124A: DF           ???  
124B: 01 72        ORA  ($72,X)
124D: 72           ???  
124E: 72           ???  
124F: 72           ???  
1250: 72           ???  
1251: 72           ???  
1252: 72           ???  
1253: 72           ???  
1254: 72           ???  
1255: 73           ???  
1256: 73           ???  
1257: 73           ???  
1258: 73           ???  
1259: 73           ???  
125A: 73           ???  
125B: 73           ???  
125C: 73           ???  
125D: 73           ???  
125E: 74           ???  
125F: 0E 10 10     ASL  $1010
1262: 0F           ???  
1263: 0A           ASL  
1264: 10 0F        BPL  $1275
1266: 02           ???  
1267: 01 10        ORA  ($10,X)
1269: 01 09        ORA  ($09,X)
126B: 07           ???  
126C: 07           ???  
126D: 02           ???  
126E: 0F           ???  
126F: 01 03        ORA  ($03,X)
1271: 0C           ???  
1272: 43           ???  
1273: 01 0C        ORA  ($0C,X)
1275: 09 02        ORA  #$02
1277: 12           ???  
1278: 01 14        ORA  ($14,X)
127A: 09 0E        ORA  #$0E
127C: 07           ???  
127D: 00           BRK  
127E: 53           ???  
127F: 03           ???  
1280: 01 0E        ORA  ($0E,X)
1282: 0E 09 0E     ASL  $0E09
1285: 07           ???  
1286: 00           BRK  
1287: 52           ???  
1288: 05 01        ORA  $01
128A: 04           ???  
128B: 09 0E        ORA  #$0E
128D: 07           ???  
128E: 00           BRK  
128F: 41 0E        EOR  ($0E,X)
1291: 01 0C        ORA  ($0C,X)
1293: 19 1A 09     ORA  $091A,Y
1296: 0E 07 00     ASL  $0007
1299: 43           ???  
129A: 0F           ???  
129B: 10 19        BPL  $12B6
129D: 20 05 18     JSR  $1805
12A0: 14           ???  
12A1: 12           ???  
12A2: 01 20        ORA  ($20,X)
12A4: 14           ???  
12A5: 12           ???  
12A6: 01 03        ORA  ($03,X)
12A8: 0B           ???  
12A9: 13           ???  
12AA: 3F           ???  
12AB: 20 4E 00     JSR  $004E
12AE: 45 12        EOR  $12
12B0: 01 13        ORA  ($13,X)
12B2: 09 0E        ORA  #$0E
12B4: 07           ???  
12B5: 00           BRK  
12B6: 46 0F        LSR  $0F
12B8: 12           ???  
12B9: 0D 01 14     ORA  $1401
12BC: 14           ???  
12BD: 09 0E        ORA  #$0E
12BF: 07           ???  
12C0: 00           BRK  
12C1: 49 0E        EOR  #$0E
12C3: 13           ???  
12C4: 05 12        ORA  $12
12C6: 14           ???  
12C7: 20 42 41     JSR  $4142
12CA: 43           ???  
12CB: 4B           ???  
12CC: 55 50        EOR  $50,X
12CE: 20 04 09     JSR  $0904
12D1: 13           ???  
12D2: 0B           ???  
12D3: 20 01 0E     JSR  $0E01
12D6: 04           ???  
12D7: 20 10 12     JSR  $1210
12DA: 05 13        ORA  $13
12DC: 13           ???  
12DD: 20 1B 53     JSR  $531B
12E0: 50 41        BVC  $1323
12E2: 43           ???  
12E3: 45 1D        EOR  $1D
12E5: 00           BRK  
12E6: 49 0E        EOR  #$0E
12E8: 13           ???  
12E9: 05 12        ORA  $12
12EB: 14           ???  
12EC: 20 4F 52     JSR  $524F
12EF: 49 47        EOR  #$47
12F1: 49 4E        EOR  #$4E
12F3: 41 4C        EOR  ($4C,X)
12F5: 20 04 09     JSR  $0904
12F8: 13           ???  
12F9: 0B           ???  
12FA: 20 01 0E     JSR  $0E01
12FD: 04           ???  
12FE: 20 10 12     JSR  $1210
1301: 05 13        ORA  $13
1303: 13           ???  
1304: 20 1B 53     JSR  $531B
1307: 50 41        BVC  $134A
1309: 43           ???  
130A: 45 1D        EOR  $1D
130C: 00           BRK  
130D: 57           ???  
130E: 12           ???  
130F: 09 14        ORA  #$14
1311: 09 0E        ORA  #$0E
1313: 07           ???  
1314: 00           BRK  
1315: 45 52        EOR  $52
1317: 52           ???  
1318: 4F           ???  
1319: 52           ???  
131A: 21 20        AND  ($20,X)
131C: 44           ???  
131D: 05 16        ORA  $16
131F: 09 03        ORA  #$03
1321: 05 20        ORA  $20
1323: 0E 0F 14     ASL  $140F
1326: 20 10 12     JSR  $1210
1329: 05 13        ORA  $13
132B: 05 0E        ORA  $0E
132D: 14           ???  
132E: 2C 20 10     BIT  $1020
1331: 12           ???  
1332: 05 13        ORA  $13
1334: 13           ???  
1335: 20 01 20     JSR  $2001
1338: 0B           ???  
1339: 05 19        ORA  $19
133B: 00           BRK  
133C: 50 12        BVC  $1350
133E: 05 13        ORA  $13
1340: 13           ???  
1341: 20 1B 53     JSR  $531B
1344: 50 41        BVC  $1387
1346: 43           ???  
1347: 45 1D        EOR  $1D
1349: 20 06 0F     JSR  $0F06
134C: 12           ???  
134D: 20 0D 0F     JSR  $0F0D
1350: 12           ???  
1351: 05 00        ORA  $00
1353: 50 12        BVC  $1367
1355: 05 13        ORA  $13
1357: 13           ???  
1358: 20 1B 53     JSR  $531B
135B: 50 41        BVC  $139E
135D: 43           ???  
135E: 45 1D        EOR  $1D
1360: 20 14 0F     JSR  $0F14
1363: 20 03 0F     JSR  $0F03
1366: 0E 14 09     ASL  $0914
1369: 0E 15 05     ASL  $0515
136C: 00           BRK  
136D: 4F           ???  
136E: 29 12        AND  #$12
1370: 09 07        ORA  #$07
1372: 09 0E        ORA  #$0E
1374: 01 0C        ORA  ($0C,X)
1376: 20 0F 12     JSR  $120F
1379: 20 42 29     JSR  $2942
137C: 01 03        ORA  ($03,X)
137E: 0B           ???  
137F: 15 10        ORA  $10,X
1381: 20 04 09     JSR  $0904
1384: 13           ???  
1385: 0B           ???  
1386: 3F           ???  
1387: 00           BRK  
1388: 41 0C        EOR  ($0C,X)
138A: 0C           ???  
138B: 20 04 01     JSR  $0104
138E: 14           ???  
138F: 01 20        ORA  ($20,X)
1391: 17           ???  
1392: 09 0C        ORA  #$0C
1394: 0C           ???  
1395: 20 02 05     JSR  $0502
1398: 20 05 12     JSR  $1205
139B: 01 13        ORA  ($13,X)
139D: 05 04        ORA  $04
139F: 2C 20 03     BIT  $0320
13A2: 0F           ???  
13A3: 0E 14 09     ASL  $0914
13A6: 0E 15 05     ASL  $0515
13A9: 3F           ???  
13AA: 20 4E 00     JSR  $004E
13AD: 43           ???  
13AE: 05 12        ORA  $12
13B0: 14           ???  
13B1: 09 06        ORA  #$06
13B3: 19 09 0E     ORA  $0E09,Y
13B6: 07           ???  
13B7: 00           BRK  
13B8: 1B           ???  
13B9: 53           ???  
13BA: 50 41        BVC  $13FD
13BC: 43           ???  
13BD: 45 1D        EOR  $1D
13BF: 20 14 0F     JSR  $0F14
13C2: 20 03 08     JSR  $0803
13C5: 01 0E        ORA  ($0E,X)
13C7: 07           ???  
13C8: 05 20        ORA  $20
13CA: 2F           ???  
13CB: 20 1B 52     JSR  $521B
13CE: 45 54        EOR  $54
13D0: 55 52        EOR  $52,X
13D2: 4E 1D 20     LSR  $201D
13D5: 14           ???  
13D6: 0F           ???  
13D7: 20 13 05     JSR  $0513
13DA: 0C           ???  
13DB: 05 03        ORA  $03
13DD: 14           ???  
13DE: 00           BRK  
13DF: 4D 01 0B     EOR  $0B01
13E2: 05 20        ORA  $20
13E4: 01 0E        ORA  ($0E,X)
13E6: 0F           ???  
13E7: 14           ???  
13E8: 08           PHP  
13E9: 05 12        ORA  $12
13EB: 20 03 0F     JSR  $0F03
13EE: 10 19        BPL  $1409
13F0: 20 0F 06     JSR  $060F
13F3: 20 14 08     JSR  $0814
13F6: 09 13        ORA  #$13
13F8: 20 04 09     JSR  $0904
13FB: 13           ???  
13FC: 0B           ???  
13FD: 3F           ???  
13FE: 20 59 00     JSR  $0059
1401: 41 12        EOR  ($12,X)
1403: 05 20        ORA  $20
1405: 19 0F 15     ORA  $150F,Y
1408: 20 13 15     JSR  $1513
140B: 12           ???  
140C: 05 3F        ORA  $3F
140E: 20 4E 00     JSR  $004E
1411: A2 27        LDX  #$27
1413: A9 20        LDA  #$20
1415: 9D C0 07     STA  $07C0,X
1418: CA           DEX  
1419: 10 FA        BPL  $1415
141B: 60           RTS  
141C: 20 77 74     JSR  $7477
141F: F0 05        BEQ  $1426
1421: A9 53        LDA  #$53
1423: 20 D2 FF     JSR  $FFD2
1426: 60           RTS  
1427: AD F9 07     LDA  $07F9
142A: F0 0F        BEQ  $143B
142C: 20 AF 71     JSR  $71AF
142F: 53           ???  
1430: 20 41 52     JSR  $5241
1433: 45 3A        EOR  $3A
1435: 20 00 A0     JSR  $A000
1438: 1A           ???  
1439: D0 0B        BNE  $1446
143B: 20 AF 71     JSR  $71AF
143E: 20 49 53     JSR  $5349
1441: 3A           ???  
1442: 20 00 A0     JSR  $A000
1445: 18           CLC  
1446: A2 10        LDX  #$10
1448: 18           CLC  
1449: 20 F0 FF     JSR  $FFF0
144C: A2 00        LDX  #$00
144E: 86 39        STX  $39
1450: BD F8 07     LDA  $07F8,X
1453: 20 51 71     JSR  $7151
1456: A5 30        LDA  $30
1458: 20 D2 FF     JSR  $FFD2
145B: A5 31        LDA  $31
145D: 20 D2 FF     JSR  $FFD2
1460: E6 39        INC  $39
1462: A6 39        LDX  $39
1464: BD F8 07     LDA  $07F8,X
1467: D0 01        BNE  $146A
1469: 60           RTS  
146A: A9 2C        LDA  #$2C
146C: 20 D2 FF     JSR  $FFD2
146F: A9 20        LDA  #$20
1471: 20 D2 FF     JSR  $FFD2
1474: 4C 50 74     JMP  $7450
1477: A5 04        LDA  $04
1479: C5 03        CMP  $03
147B: 60           RTS  
147C: A2 04        LDX  #$04
147E: A9 00        LDA  #$00
1480: CA           DEX  
1481: 9D F8 07     STA  $07F8,X
1484: D0 FA        BNE  $1480
1486: 86 39        STX  $39
1488: A9 08        LDA  #$08
148A: 85 02        STA  $02
148C: 20 AE FF     JSR  $FFAE
148F: A9 00        LDA  #$00
1491: 85 90        STA  $90
1493: A5 02        LDA  $02
1495: 20 B1 FF     JSR  $FFB1
1498: A9 6F        LDA  #$6F
149A: 20 93 FF     JSR  $FF93
149D: A5 90        LDA  $90
149F: D0 14        BNE  $14B5
14A1: A2 00        LDX  #$00
14A3: A0 C0        LDY  #$C0
14A5: 20 28 7D     JSR  $7D28
14A8: C9 97        CMP  #$97
14AA: D0 09        BNE  $14B5
14AC: A6 39        LDX  $39
14AE: A5 02        LDA  $02
14B0: 9D F8 07     STA  $07F8,X
14B3: E6 39        INC  $39
14B5: E6 02        INC  $02
14B7: A5 02        LDA  $02
14B9: C9 0C        CMP  #$0C
14BB: D0 CF        BNE  $148C
14BD: 4C AE FF     JMP  $FFAE
14C0: 20 7C 74     JSR  $747C
14C3: 78           SEI  
14C4: D8           CLD  
14C5: A2 F0        LDX  #$F0
14C7: 9A           TXS  
14C8: AD F8 07     LDA  $07F8
14CB: 85 03        STA  $03
14CD: AD F9 07     LDA  $07F9
14D0: D0 03        BNE  $14D5
14D2: AD F8 07     LDA  $07F8
14D5: 85 04        STA  $04
14D7: 20 08 70     JSR  $7008
14DA: A9 00        LDA  #$00
14DC: 85 17        STA  $17
14DE: 20 AF 71     JSR  $71AF
14E1: 93           ???  
14E2: 08           PHP  
14E3: 0E 03 0D     ASL  $0D03
14E6: C0 B2        CPY  #$B2
14E8: 03           ???  
14E9: 0C           ???  
14EA: C0 B2        CPY  #$B2
14EC: 03           ???  
14ED: 0D C0 03     ORA  $03C0
14F0: 0D 20 DD     ORA  $DD20
14F3: 63           ???  
14F4: 4F           ???  
14F5: 50 59        BVC  $1550
14F7: 2D 71 20     AND  $2071
14FA: 20 76 32     JSR  $3276
14FD: 2E 30 DD     ROL  $DD30
1500: 03           ???  
1501: 0D 20 03     ORA  $0320
1504: 0D C0 B1     ORA  $B1C0
1507: 03           ???  
1508: 0C           ???  
1509: C0 B1        CPY  #$B1
150B: 03           ???  
150C: 0D C0 00     ORA  $00C0
150F: AD F8 07     LDA  $07F8
1512: F0 03        BEQ  $1517
1514: 4C 0E 76     JMP  $760E
1517: 20 AF 71     JSR  $71AF
151A: 01 02        ORA  ($02,X)
151C: 08           PHP  
151D: 74           ???  
151E: 48           PHA  
151F: 45 52        EOR  $52
1521: 45 20        EOR  $20
1523: 41 52        EOR  ($52,X)
1525: 45 20        EOR  $20
1527: 4E 4F 20     LSR  $204F
152A: 31 35        AND  ($35),Y
152C: 34           ???  
152D: 31 20        AND  ($20),Y
152F: 4F           ???  
1530: 52           ???  
1531: 20 4F 54     JSR  $544F
1534: 48           PHA  
1535: 45 52        EOR  $52
1537: 20 53 55     JSR  $5553
153A: 50 50        BVC  $158C
153C: 4F           ???  
153D: 52           ???  
153E: 54           ???  
153F: 45 44        EOR  $44
1541: 0D 0D 20     ORA  $200D
1544: 44           ???  
1545: 52           ???  
1546: 49 56        EOR  #$56
1548: 45 53        EOR  $53
154A: 20 4F 4E     JSR  $4E4F
154D: 20 4C 49     JSR  $494C
1550: 4E 45 2E     LSR  $2E45
1553: 20 20 70     JSR  $7020
1556: 4C 45 41     JMP  $4145
1559: 53           ???  
155A: 45 20        EOR  $20
155C: 52           ???  
155D: 45 46        EOR  $46
155F: 45 52        EOR  $52
1561: 20 54 4F     JSR  $4F54
1564: 20 54 48     JSR  $4854
1567: 45 0D        EOR  $0D
1569: 0D 20 53     ORA  $5320
156C: 45 43        EOR  $43
156E: 54           ???  
156F: 49 4F        EOR  #$4F
1571: 4E 20 49     LSR  $4920
1574: 4E 20 54     LSR  $5420
1577: 48           PHA  
1578: 45 20        EOR  $20
157A: 4D 41 4E     EOR  $4E41
157D: 55 41        EOR  $41,X
157F: 4C 20 4F     JMP  $4F20
1582: 4E 20 53     LSR  $5320
1585: 59 53 54     EOR  $5453,Y
1588: 45 4D        EOR  $4D
158A: 20 53 45     JSR  $4553
158D: 54           ???  
158E: 55 50        EOR  $50,X
1590: 2E 0D 0D     ROL  $0D0D
1593: 0D 20 20     ORA  $2020
1596: 77           ???  
1597: 48           PHA  
1598: 45 4E        EOR  $4E
159A: 20 54 48     JSR  $4854
159D: 45 20        EOR  $20
159F: 50 52        BVC  $15F3
15A1: 4F           ???  
15A2: 42           ???  
15A3: 4C 45 4D     JMP  $4D45
15A6: 20 48 41     JSR  $4148
15A9: 53           ???  
15AA: 20 42 45     JSR  $4542
15AD: 45 4E        EOR  $4E
15AF: 20 43 4F     JSR  $4F43
15B2: 52           ???  
15B3: 52           ???  
15B4: 45 43        EOR  $43
15B6: 54           ???  
15B7: 45 44        EOR  $44
15B9: 2C 0D 0D     BIT  $0D0D
15BC: 20 50 52     JSR  $5250
15BF: 45 53        EOR  $53
15C1: 53           ???  
15C2: 20 5B 73     JSR  $735B
15C5: 70 61        BVS  $1628
15C7: 63           ???  
15C8: 65 5D        ADC  $5D
15CA: 20 54 4F     JSR  $4F54
15CD: 20 43 4F     JSR  $4F43
15D0: 4E 54 49     LSR  $4954
15D3: 4E 55 45     LSR  $4555
15D6: 2E 20 20     ROL  $2020
15D9: 74           ???  
15DA: 4F           ???  
15DB: 20 45 58     JSR  $5845
15DE: 49 54        EOR  #$54
15E0: 0D 0D 20     ORA  $200D
15E3: 54           ???  
15E4: 48           PHA  
15E5: 45 20        EOR  $20
15E7: 50 52        BVC  $163B
15E9: 4F           ???  
15EA: 47           ???  
15EB: 52           ???  
15EC: 41 4D        EOR  ($4D,X)
15EE: 20 50 52     JSR  $5250
15F1: 45 53        EOR  $53
15F3: 53           ???  
15F4: 20 5B 73     JSR  $735B
15F7: 74           ???  
15F8: 6F           ???  
15F9: 70 5D        BVS  $1658
15FB: 2E 00 20     ROL  $2000
15FE: 15 70        ORA  $70,X
1600: C9 03        CMP  #$03
1602: D0 03        BNE  $1607
1604: 4C CE 76     JMP  $76CE
1607: C9 20        CMP  #$20
1609: D0 F2        BNE  $15FD
160B: 4C C0 74     JMP  $74C0
160E: 20 AF 71     JSR  $71AF
1611: 01 03        ORA  ($03,X)
1613: 07           ???  
1614: 70 4C        BVS  $1662
1616: 41 43        EOR  ($43,X)
1618: 45 20        EOR  $20
161A: 44           ???  
161B: 49 53        EOR  #$53
161D: 4B           ???  
161E: 00           BRK  
161F: 20 1C 74     JSR  $741C
1622: 20 AF 71     JSR  $71AF
1625: 20 54 4F     JSR  $4F54
1628: 20 42 45     JSR  $4542
162B: 20 43 4F     JSR  $4F43
162E: 50 49        BVC  $1679
1630: 45 44        EOR  $44
1632: 20 49 4E     JSR  $4E49
1635: 20 44 52     JSR  $5244
1638: 49 56        EOR  #$56
163A: 45 00        EOR  $00
163C: 20 1C 74     JSR  $741C
163F: 20 AF 71     JSR  $71AF
1642: 2E 20 20     ROL  $2020
1645: 01 01        ORA  ($01,X)
1647: 09 41        ORA  #$41
1649: 4E 44 20     LSR  $2044
164C: 50 52        BVC  $16A0
164E: 45 53        EOR  $53
1650: 53           ???  
1651: 20 5B 73     JSR  $735B
1654: 70 61        BVS  $16B7
1656: 63           ???  
1657: 65 5D        ADC  $5D
1659: 20 54 4F     JSR  $4F54
165C: 20 42 45     JSR  $4542
165F: 47           ???  
1660: 49 4E        EOR  #$4E
1662: 2E 20 66     ROL  $6620
1665: 4F           ???  
1666: 52           ???  
1667: 20 4F 50     JSR  $504F
166A: 54           ???  
166B: 49 4F        EOR  #$4F
166D: 4E 01 01     LSR  $0101
1670: 0B           ???  
1671: 4D 45 4E     EOR  $4E45
1674: 55 20        EOR  $20,X
1676: 50 52        BVC  $16CA
1678: 45 53        EOR  $53
167A: 53           ???  
167B: 20 5B 66     JSR  $665B
167E: 31 5D        AND  ($5D),Y
1680: 2E 20 74     ROL  $7420
1683: 4F           ???  
1684: 20 45 58     JSR  $5845
1687: 49 54        EOR  #$54
1689: 20 50 52     JSR  $5250
168C: 45 53        EOR  $53
168E: 53           ???  
168F: 20 5B 73     JSR  $735B
1692: 74           ???  
1693: 6F           ???  
1694: 70 5D        BVS  $16F3
1696: 2E 01 0A     ROL  $0A01
1699: 10 6F        BPL  $170A
169B: 52           ???  
169C: 49 47        EOR  #$47
169E: 49 4E        EOR  #$4E
16A0: 41 4C        EOR  ($4C,X)
16A2: 20 44 49     JSR  $4944
16A5: 53           ???  
16A6: 4B           ???  
16A7: 20 49 4E     JSR  $4E49
16AA: 3A           ???  
16AB: 20 04 03     JSR  $0304
16AE: 01 0A        ORA  ($0A,X)
16B0: 12           ???  
16B1: 62           ???  
16B2: 41 43        EOR  ($43,X)
16B4: 4B           ???  
16B5: 55 50        EOR  $50,X
16B7: 20 44 49     JSR  $4944
16BA: 53           ???  
16BB: 4B           ???  
16BC: 20 49 4E     JSR  $4E49
16BF: 3A           ???  
16C0: 20 20 20     JSR  $2020
16C3: 04           ???  
16C4: 04           ???  
16C5: 00           BRK  
16C6: 58           CLI  
16C7: 20 15 70     JSR  $7015
16CA: C9 03        CMP  #$03
16CC: D0 27        BNE  $16F5
16CE: A2 12        LDX  #$12
16D0: 20 0E 72     JSR  $720E
16D3: 18           CLC  
16D4: 20 6F 71     JSR  $716F
16D7: 90 19        BCC  $16F2
16D9: 78           SEI  
16DA: A0 00        LDY  #$00
16DC: A9 77        LDA  #$77
16DE: 84 30        STY  $30
16E0: 85 31        STA  $31
16E2: 91 30        STA  ($30),Y
16E4: C8           INY  
16E5: D0 FB        BNE  $16E2
16E7: E6 31        INC  $31
16E9: A5 31        LDA  $31
16EB: C9 A0        CMP  #$A0
16ED: D0 F3        BNE  $16E2
16EF: 6C FC FF     JMP  ($FFFC)
16F2: 4C C0 74     JMP  $74C0
16F5: C9 20        CMP  #$20
16F7: D0 06        BNE  $16FF
16F9: 20 3C 78     JSR  $783C
16FC: 4C D7 74     JMP  $74D7
16FF: C9 85        CMP  #$85
1701: D0 C4        BNE  $16C7
1703: 20 AF 71     JSR  $71AF
1706: 93           ???  
1707: 03           ???  
1708: 0D C0 B2     ORA  $B2C0
170B: 03           ???  
170C: 0C           ???  
170D: C0 B2        CPY  #$B2
170F: 03           ???  
1710: 0D C0 03     ORA  $03C0
1713: 0D 20 DD     ORA  $DD20
1716: 6F           ???  
1717: 50 54        BVC  $176D
1719: 49 4F        EOR  #$4F
171B: 4E 20 20     LSR  $2020
171E: 6D 45 4E     ADC  $4E45
1721: 55 DD        EOR  $DD,X
1723: 03           ???  
1724: 0D 20 03     ORA  $0320
1727: 0D C0 B1     ORA  $B1C0
172A: 03           ???  
172B: 0C           ???  
172C: C0 B1        CPY  #$B1
172E: 03           ???  
172F: 0D C0 01     ORA  $01C0
1732: 09 05        ORA  #$05
1734: 5B           ???  
1735: 66 31        ROR  $31
1737: 5D 20 63     EOR  $6320,X
173A: 48           PHA  
173B: 41 4E        EOR  ($4E,X)
173D: 47           ???  
173E: 45 20        EOR  $20
1740: 53           ???  
1741: 45 54        EOR  $54
1743: 55 50        EOR  $50,X
1745: 53           ???  
1746: 01 09        ORA  ($09,X)
1748: 07           ???  
1749: 5B           ???  
174A: 66 33        ROR  $33
174C: 5D 20 63     EOR  $6320,X
174F: 4F           ???  
1750: 4E 46 49     LSR  $4946
1753: 47           ???  
1754: 55 52        EOR  $52,X
1756: 45 20        EOR  $20
1758: 44           ???  
1759: 52           ???  
175A: 49 56        EOR  #$56
175C: 45 53        EOR  $53
175E: 01 09        ORA  ($09,X)
1760: 09 5B        ORA  #$5B
1762: 66 35        ROR  $35
1764: 5D 20 63     EOR  $6320,X
1767: 41 54        EOR  ($54,X)
1769: 41 4C        EOR  ($4C,X)
176B: 4F           ???  
176C: 47           ???  
176D: 20 44 49     JSR  $4944
1770: 53           ???  
1771: 4B           ???  
1772: 45 54        EOR  $54
1774: 54           ???  
1775: 45 01        EOR  $01
1777: 09 0B        ORA  #$0B
1779: 5B           ???  
177A: 66 37        ROR  $37
177C: 5D 20 63     EOR  $6320,X
177F: 45 52        EOR  $52
1781: 54           ???  
1782: 49 46        EOR  #$46
1784: 59 20 44     EOR  $4420,Y
1787: 49 53        EOR  #$53
1789: 4B           ???  
178A: 45 54        EOR  $54
178C: 54           ???  
178D: 45 01        EOR  $01
178F: 00           BRK  
1790: 0E 03 28     ASL  $2803
1793: C0 01        CPY  #$01
1795: 04           ???  
1796: 10 61        BPL  $17F9
1798: 56 41        LSR  $41,X
179A: 49 4C        EOR  #$4C
179C: 41 42        EOR  ($42,X)
179E: 4C 45 20     JMP  $2045
17A1: 44           ???  
17A2: 52           ???  
17A3: 49 56        EOR  #$56
17A5: 45 00        EOR  $00
17A7: 20 27 74     JSR  $7427
17AA: 20 AF 71     JSR  $71AF
17AD: 01 0A        ORA  ($0A,X)
17AF: 13           ???  
17B0: 6F           ???  
17B1: 52           ???  
17B2: 49 47        EOR  #$47
17B4: 49 4E        EOR  #$4E
17B6: 41 4C        EOR  ($4C,X)
17B8: 20 44 52     JSR  $5244
17BB: 49 56        EOR  #$56
17BD: 45 3A        EOR  $3A
17BF: 20 04 03     JSR  $0304
17C2: 20 20 20     JSR  $2020
17C5: 01 0A        ORA  ($0A,X)
17C7: 15 62        ORA  $62,X
17C9: 41 43        EOR  ($43,X)
17CB: 4B           ???  
17CC: 55 50        EOR  $50,X
17CE: 20 44 52     JSR  $5244
17D1: 49 56        EOR  #$56
17D3: 45 20        EOR  $20
17D5: 20 3A 20     JSR  $203A
17D8: 04           ???  
17D9: 04           ???  
17DA: 20 20 20     JSR  $2020
17DD: 00           BRK  
17DE: 20 AF 71     JSR  $71AF
17E1: 01 03        ORA  ($03,X)
17E3: 18           CLC  
17E4: 70 52        BVS  $1838
17E6: 45 53        EOR  $53
17E8: 53           ???  
17E9: 20 5B 72     JSR  $725B
17EC: 65 74        ADC  $74
17EE: 75 72        ADC  $72,X
17F0: 6E 5D 20     ROR  $205D
17F3: 54           ???  
17F4: 4F           ???  
17F5: 20 45 58     JSR  $5845
17F8: 49 54        EOR  #$54
17FA: 20 4F 50     JSR  $504F
17FD: 54           ???  
17FE: 49 4F        EOR  #$4F
1800: 4E 20 4D     LSR  $4D20
1803: 45 4E        EOR  $4E
1805: 55 00        EOR  $00,X
1807: 20 15 70     JSR  $7015
180A: C9 0D        CMP  #$0D
180C: D0 03        BNE  $1811
180E: 4C D7 74     JMP  $74D7
1811: C9 85        CMP  #$85
1813: D0 09        BNE  $181E
1815: 20 B8 81     JSR  $81B8
1818: 20 11 74     JSR  $7411
181B: 4C DE 77     JMP  $77DE
181E: C9 86        CMP  #$86
1820: D0 06        BNE  $1828
1822: 20 32 82     JSR  $8232
1825: 4C 03 77     JMP  $7703
1828: C9 87        CMP  #$87
182A: D0 06        BNE  $1832
182C: 20 F4 7E     JSR  $7EF4
182F: 4C 03 77     JMP  $7703
1832: C9 88        CMP  #$88
1834: D0 D1        BNE  $1807
1836: 20 B3 80     JSR  $80B3
1839: 4C 03 77     JMP  $7703
183C: 20 AF 71     JSR  $71AF
183F: 93           ???  
1840: 03           ???  
1841: 0D C0 B2     ORA  $B2C0
1844: 03           ???  
1845: 0C           ???  
1846: C0 B2        CPY  #$B2
1848: 03           ???  
1849: 0D C0 03     ORA  $03C0
184C: 0D 20 DD     ORA  $DD20
184F: 63           ???  
1850: 4F           ???  
1851: 50 59        BVC  $18AC
1853: 2D 71 20     AND  $2071
1856: 20 76 32     JSR  $3276
1859: 2E 30 DD     ROL  $DD30
185C: 03           ???  
185D: 0D 20 03     ORA  $0320
1860: 0D C0 B1     ORA  $B1C0
1863: 03           ???  
1864: 0C           ???  
1865: C0 B1        CPY  #$B1
1867: 03           ???  
1868: 0D C0 01     ORA  $01C0
186B: 02           ???  
186C: 08           PHP  
186D: 03           ???  
186E: 09 30        ORA  #$30
1870: 03           ???  
1871: 0A           ASL  
1872: 31 03        AND  ($03),Y
1874: 0A           ASL  
1875: 32           ???  
1876: 03           ???  
1877: 09 33        ORA  #$33
1879: 01 02        ORA  ($02,X)
187B: 09 31        ORA  #$31
187D: 32           ???  
187E: 33           ???  
187F: 34           ???  
1880: 35 36        AND  $36,X
1882: 37           ???  
1883: 38           SEC  
1884: 39 30 31     AND  $3130,Y
1887: 32           ???  
1888: 33           ???  
1889: 34           ???  
188A: 35 36        AND  $36,X
188C: 37           ???  
188D: 38           SEC  
188E: 39 30 31     AND  $3130,Y
1891: 32           ???  
1892: 33           ???  
1893: 34           ???  
1894: 35 36        AND  $36,X
1896: 37           ???  
1897: 38           SEC  
1898: 39 30 31     AND  $3130,Y
189B: 32           ???  
189C: 33           ???  
189D: 34           ???  
189E: 35 36        AND  $36,X
18A0: 37           ???  
18A1: 38           SEC  
18A2: 01 02        ORA  ($02,X)
18A4: 0A           ASL  
18A5: 03           ???  
18A6: 26 C0        ROL  $C0
18A8: 01 02        ORA  ($02,X)
18AA: 0B           ???  
18AB: 03           ???  
18AC: 26 20        ROL  $20
18AE: 2E 35 03     ROL  $0335
18B1: 26 20        ROL  $20
18B3: 01 02        ORA  ($02,X)
18B5: 0D 03 26     ORA  $2603
18B8: C0 01        CPY  #$01
18BA: 00           BRK  
18BB: 12           ???  
18BC: 74           ???  
18BD: 52           ???  
18BE: 41 43        EOR  ($43,X)
18C0: 4B           ???  
18C1: 3A           ???  
18C2: 20 30 31     JSR  $3130
18C5: 2E 30 00     ROL  $0030
18C8: 20 C2 7B     JSR  $7BC2
18CB: 18           CLC  
18CC: 20 40 71     JSR  $7140
18CF: 20 DC 70     JSR  $70DC
18D2: 20 AA 7B     JSR  $7BAA
18D5: 20 89 7D     JSR  $7D89
18D8: A9 00        LDA  #$00
18DA: 85 1E        STA  $1E
18DC: 20 D2 83     JSR  $83D2
18DF: A9 00        LDA  #$00
18E1: 85 1C        STA  $1C
18E3: 20 A5 7D     JSR  $7DA5
18E6: 20 77 74     JSR  $7477
18E9: F0 0B        BEQ  $18F6
18EB: 38           SEC  
18EC: 20 40 71     JSR  $7140
18EF: 20 A5 7D     JSR  $7DA5
18F2: 18           CLC  
18F3: 20 40 71     JSR  $7140
18F6: A9 02        LDA  #$02
18F8: 85 0A        STA  $0A
18FA: 85 0B        STA  $0B
18FC: 85 0C        STA  $0C
18FE: 20 FD 7B     JSR  $7BFD
1901: A5 1C        LDA  $1C
1903: F0 06        BEQ  $190B
1905: 20 A7 70     JSR  $70A7
1908: 4C 5A 79     JMP  $795A
190B: A2 00        LDX  #$00
190D: 20 F6 7D     JSR  $7DF6
1910: A2 01        LDX  #$01
1912: 20 F6 7D     JSR  $7DF6
1915: A5 1E        LDA  $1E
1917: D0 12        BNE  $192B
1919: A9 01        LDA  #$01
191B: 85 1E        STA  $1E
191D: A2 04        LDX  #$04
191F: 20 0E 72     JSR  $720E
1922: 18           CLC  
1923: 20 6F 71     JSR  $716F
1926: B0 03        BCS  $192B
1928: 20 E1 7B     JSR  $7BE1
192B: A2 01        LDX  #$01
192D: 20 0E 72     JSR  $720E
1930: 20 A7 70     JSR  $70A7
1933: 20 B3 70     JSR  $70B3
1936: A9 02        LDA  #$02
1938: A2 22        LDX  #$22
193A: A0 00        LDY  #$00
193C: 20 4F 7D     JSR  $7D4F
193F: 20 FD 7B     JSR  $7BFD
1942: A6 0E        LDX  $0E
1944: BD 38 03     LDA  $0338,X
1947: C9 FF        CMP  #$FF
1949: F0 0F        BEQ  $195A
194B: C9 01        CMP  #$01
194D: D0 07        BNE  $1956
194F: 8A           TXA  
1950: 20 72 7C     JSR  $7C72
1953: 20 0F 8A     JSR  $8A0F
1956: E6 0E        INC  $0E
1958: D0 E8        BNE  $1942
195A: A5 1C        LDA  $1C
195C: 85 11        STA  $11
195E: A9 02        LDA  #$02
1960: 20 72 7C     JSR  $7C72
1963: 20 C3 70     JSR  $70C3
1966: 18           CLC  
1967: 20 40 71     JSR  $7140
196A: 20 77 74     JSR  $7477
196D: D0 14        BNE  $1983
196F: A5 0B        LDA  $0B
1971: 85 0A        STA  $0A
1973: A5 11        LDA  $11
1975: F0 0C        BEQ  $1983
1977: A2 08        LDX  #$08
1979: 20 0E 72     JSR  $720E
197C: 20 15 70     JSR  $7015
197F: C9 20        CMP  #$20
1981: D0 F9        BNE  $197C
1983: 20 B3 70     JSR  $70B3
1986: A2 00        LDX  #$00
1988: 20 F6 7D     JSR  $7DF6
198B: A5 0C        LDA  $0C
198D: 20 72 7C     JSR  $7C72
1990: 20 FD 7B     JSR  $7BFD
1993: A2 03        LDX  #$03
1995: 20 F6 7D     JSR  $7DF6
1998: A5 0C        LDA  $0C
199A: A2 06        LDX  #$06
199C: A0 00        LDY  #$00
199E: 20 4F 7D     JSR  $7D4F
19A1: A4 20        LDY  $20
19A3: A5 21        LDA  $21
19A5: 84 22        STY  $22
19A7: 85 23        STA  $23
19A9: 38           SEC  
19AA: A9 C0        LDA  #$C0
19AC: E5 21        SBC  $21
19AE: 84 24        STY  $24
19B0: 85 25        STA  $25
19B2: A2 02        LDX  #$02
19B4: 20 0E 72     JSR  $720E
19B7: 20 E0 7E     JSR  $7EE0
19BA: B0 14        BCS  $19D0
19BC: A6 0C        LDX  $0C
19BE: BD 38 03     LDA  $0338,X
19C1: C9 01        CMP  #$01
19C3: D0 03        BNE  $19C8
19C5: 20 49 8A     JSR  $8A49
19C8: 20 D5 7C     JSR  $7CD5
19CB: E6 0C        INC  $0C
19CD: 4C B7 79     JMP  $79B7
19D0: 20 C3 70     JSR  $70C3
19D3: 38           SEC  
19D4: 20 40 71     JSR  $7140
19D7: 20 77 74     JSR  $7477
19DA: D0 10        BNE  $19EC
19DC: A2 07        LDX  #$07
19DE: 20 0E 72     JSR  $720E
19E1: 20 15 70     JSR  $7015
19E4: C9 20        CMP  #$20
19E6: D0 F9        BNE  $19E1
19E8: A5 0C        LDA  $0C
19EA: 85 0A        STA  $0A
19EC: 20 B3 70     JSR  $70B3
19EF: A2 00        LDX  #$00
19F1: 20 F6 7D     JSR  $7DF6
19F4: A5 11        LDA  $11
19F6: C5 1C        CMP  $1C
19F8: D0 62        BNE  $1A5C
19FA: A2 05        LDX  #$05
19FC: 20 0E 72     JSR  $720E
19FF: A9 02        LDA  #$02
1A01: 20 72 7C     JSR  $7C72
1A04: A9 02        LDA  #$02
1A06: A2 22        LDX  #$22
1A08: A0 00        LDY  #$00
1A0A: 20 4F 7D     JSR  $7D4F
1A0D: A2 02        LDX  #$02
1A0F: 20 F6 7D     JSR  $7DF6
1A12: 20 74 7D     JSR  $7D74
1A15: 20 9F 70     JSR  $709F
1A18: 20 D5 7C     JSR  $7CD5
1A1B: A5 0A        LDA  $0A
1A1D: C9 4D        CMP  #$4D
1A1F: D0 F1        BNE  $1A12
1A21: A2 04        LDX  #$04
1A23: 20 F6 7D     JSR  $7DF6
1A26: A2 06        LDX  #$06
1A28: 20 0E 72     JSR  $720E
1A2B: A6 0A        LDX  $0A
1A2D: BD 38 03     LDA  $0338,X
1A30: C9 01        CMP  #$01
1A32: D0 1C        BNE  $1A50
1A34: BD 00 0C     LDA  $0C00,X
1A37: A2 16        LDX  #$16
1A39: A0 00        LDY  #$00
1A3B: 20 4F 7D     JSR  $7D4F
1A3E: A6 0A        LDX  $0A
1A40: BD 50 0C     LDA  $0C50,X
1A43: A2 17        LDX  #$17
1A45: A0 00        LDY  #$00
1A47: 20 4F 7D     JSR  $7D4F
1A4A: 20 74 7D     JSR  $7D74
1A4D: 20 9F 70     JSR  $709F
1A50: A5 0A        LDA  $0A
1A52: C9 02        CMP  #$02
1A54: F0 06        BEQ  $1A5C
1A56: 20 F7 7C     JSR  $7CF7
1A59: 4C 2B 7A     JMP  $7A2B
1A5C: A2 09        LDX  #$09
1A5E: 20 0E 72     JSR  $720E
1A61: A5 20        LDA  $20
1A63: A4 21        LDY  $21
1A65: 85 22        STA  $22
1A67: 84 23        STY  $23
1A69: A2 00        LDX  #$00
1A6B: 20 F6 7D     JSR  $7DF6
1A6E: A5 0B        LDA  $0B
1A70: 20 72 7C     JSR  $7C72
1A73: A5 0B        LDA  $0B
1A75: 20 FD 7B     JSR  $7BFD
1A78: A5 0B        LDA  $0B
1A7A: A2 06        LDX  #$06
1A7C: A0 00        LDY  #$00
1A7E: 20 4F 7D     JSR  $7D4F
1A81: A2 05        LDX  #$05
1A83: 20 F6 7D     JSR  $7DF6
1A86: A6 0A        LDX  $0A
1A88: BD 38 03     LDA  $0338,X
1A8B: C9 01        CMP  #$01
1A8D: D0 19        BNE  $1AA8
1A8F: BD 00 0C     LDA  $0C00,X
1A92: A2 12        LDX  #$12
1A94: A0 00        LDY  #$00
1A96: 20 4F 7D     JSR  $7D4F
1A99: A6 0A        LDX  $0A
1A9B: BD 50 0C     LDA  $0C50,X
1A9E: A2 13        LDX  #$13
1AA0: A0 00        LDY  #$00
1AA2: 20 4F 7D     JSR  $7D4F
1AA5: 20 DB 8A     JSR  $8ADB
1AA8: C9 03        CMP  #$03
1AAA: D0 15        BNE  $1AC1
1AAC: 20 19 7D     JSR  $7D19
1AAF: A9 45        LDA  #$45
1AB1: 20 A8 FF     JSR  $FFA8
1AB4: A9 06        LDA  #$06
1AB6: 20 A8 FF     JSR  $FFA8
1AB9: A9 03        LDA  #$03
1ABB: 20 A8 FF     JSR  $FFA8
1ABE: 20 AE FF     JSR  $FFAE
1AC1: 20 D5 7C     JSR  $7CD5
1AC4: E6 0B        INC  $0B
1AC6: A5 0A        LDA  $0A
1AC8: C5 0C        CMP  $0C
1ACA: D0 BA        BNE  $1A86
1ACC: E6 11        INC  $11
1ACE: A6 0A        LDX  $0A
1AD0: BD 38 03     LDA  $0338,X
1AD3: 30 03        BMI  $1AD8
1AD5: 4C 63 79     JMP  $7963
1AD8: A2 02        LDX  #$02
1ADA: 86 1F        STX  $1F
1ADC: A9 00        LDA  #$00
1ADE: A0 0F        LDY  #$0F
1AE0: 85 20        STA  $20
1AE2: 84 21        STY  $21
1AE4: 20 C3 70     JSR  $70C3
1AE7: 20 11 74     JSR  $7411
1AEA: 20 93 86     JSR  $8693
1AED: C9 FF        CMP  #$FF
1AEF: F0 37        BEQ  $1B28
1AF1: 18           CLC  
1AF2: 20 40 71     JSR  $7140
1AF5: 20 77 74     JSR  $7477
1AF8: D0 10        BNE  $1B0A
1AFA: A5 0B        LDA  $0B
1AFC: 85 0A        STA  $0A
1AFE: A2 08        LDX  #$08
1B00: 20 0E 72     JSR  $720E
1B03: 20 15 70     JSR  $7015
1B06: C9 20        CMP  #$20
1B08: D0 F9        BNE  $1B03
1B0A: 20 B3 70     JSR  $70B3
1B0D: A2 00        LDX  #$00
1B0F: 20 F6 7D     JSR  $7DF6
1B12: A5 1F        LDA  $1F
1B14: 20 72 7C     JSR  $7C72
1B17: 20 D8 7D     JSR  $7DD8
1B1A: A5 0A        LDA  $0A
1B1C: 85 0C        STA  $0C
1B1E: 20 A3 86     JSR  $86A3
1B21: E6 1F        INC  $1F
1B23: E6 21        INC  $21
1B25: 4C E4 7A     JMP  $7AE4
1B28: A2 02        LDX  #$02
1B2A: 86 1F        STX  $1F
1B2C: 20 C3 70     JSR  $70C3
1B2F: 20 11 74     JSR  $7411
1B32: 20 58 85     JSR  $8558
1B35: C9 FF        CMP  #$FF
1B37: F0 52        BEQ  $1B8B
1B39: 18           CLC  
1B3A: 20 40 71     JSR  $7140
1B3D: 20 77 74     JSR  $7477
1B40: D0 10        BNE  $1B52
1B42: A5 0B        LDA  $0B
1B44: 85 0A        STA  $0A
1B46: A2 08        LDX  #$08
1B48: 20 0E 72     JSR  $720E
1B4B: 20 15 70     JSR  $7015
1B4E: C9 20        CMP  #$20
1B50: D0 F9        BNE  $1B4B
1B52: 20 B3 70     JSR  $70B3
1B55: A2 00        LDX  #$00
1B57: 20 F6 7D     JSR  $7DF6
1B5A: A5 1F        LDA  $1F
1B5C: 20 72 7C     JSR  $7C72
1B5F: 20 D8 7D     JSR  $7DD8
1B62: A6 0A        LDX  $0A
1B64: 86 0C        STX  $0C
1B66: BD 38 03     LDA  $0338,X
1B69: 29 1F        AND  #$1F
1B6B: AA           TAX  
1B6C: BD 83 7B     LDA  $7B83,X
1B6F: 8D 81 7B     STA  $7B81
1B72: BD 87 7B     LDA  $7B87,X
1B75: 8D 82 7B     STA  $7B82
1B78: 20 80 7B     JSR  $7B80
1B7B: E6 1F        INC  $1F
1B7D: 4C 2C 7B     JMP  $7B2C
1B80: 4C 69 69     JMP  $6969
1B83: 64           ???  
1B84: E3           ???  
1B85: 91 92        STA  ($92),Y
1B87: 85 85        STA  $85
1B89: 86 86        STX  $86
1B8B: 20 C3 70     JSR  $70C3
1B8E: A2 11        LDX  #$11
1B90: 20 0E 72     JSR  $720E
1B93: 38           SEC  
1B94: 20 6F 71     JSR  $716F
1B97: B0 03        BCS  $1B9C
1B99: 4C BC 7D     JMP  $7DBC
1B9C: A9 01        LDA  #$01
1B9E: 85 1C        STA  $1C
1BA0: 20 BC 7D     JSR  $7DBC
1BA3: 18           CLC  
1BA4: 20 40 71     JSR  $7140
1BA7: 4C E3 78     JMP  $78E3
1BAA: A2 02        LDX  #$02
1BAC: A9 01        LDA  #$01
1BAE: 9D 38 03     STA  $0338,X
1BB1: E8           INX  
1BB2: A9 04        LDA  #$04
1BB4: 9D 38 03     STA  $0338,X
1BB7: E8           INX  
1BB8: E0 4E        CPX  #$4E
1BBA: D0 F0        BNE  $1BAC
1BBC: A9 FF        LDA  #$FF
1BBE: 9D 38 03     STA  $0338,X
1BC1: 60           RTS  
1BC2: A2 4F        LDX  #$4F
1BC4: A9 00        LDA  #$00
1BC6: 9D B0 03     STA  $03B0,X
1BC9: CA           DEX  
1BCA: 10 FA        BPL  $1BC6
1BCC: A9 4D        LDA  #$4D
1BCE: 85 12        STA  $12
1BD0: A9 02        LDA  #$02
1BD2: 85 0C        STA  $0C
1BD4: 85 0B        STA  $0B
1BD6: 85 0E        STA  $0E
1BD8: A9 00        LDA  #$00
1BDA: A0 0F        LDY  #$0F
1BDC: 85 20        STA  $20
1BDE: 84 21        STY  $21
1BE0: 60           RTS  
1BE1: A9 FF        LDA  #$FF
1BE3: A2 47        LDX  #$47
1BE5: 9D 38 03     STA  $0338,X
1BE8: 9D 39 03     STA  $0339,X
1BEB: 9D 3A 03     STA  $033A,X
1BEE: 9D 3B 03     STA  $033B,X
1BF1: 9D 3C 03     STA  $033C,X
1BF4: 9D 3D 03     STA  $033D,X
1BF7: 9D 3E 03     STA  $033E,X
1BFA: 86 12        STX  $12
1BFC: 60           RTS  
1BFD: 18           CLC  
1BFE: A5 0A        LDA  $0A
1C00: 6A           ROR  
1C01: 08           PHP  
1C02: 20 51 71     JSR  $7151
1C05: A5 30        LDA  $30
1C07: 8D D7 06     STA  $06D7
1C0A: A5 31        LDA  $31
1C0C: 8D D8 06     STA  $06D8
1C0F: 28           PLP  
1C10: 90 04        BCC  $1C16
1C12: A9 35        LDA  #$35
1C14: D0 02        BNE  $1C18
1C16: A9 30        LDA  #$30
1C18: 8D DA 06     STA  $06DA
1C1B: A9 B9        LDA  #$B9
1C1D: A0 05        LDY  #$05
1C1F: 85 0F        STA  $0F
1C21: 84 10        STY  $10
1C23: 18           CLC  
1C24: A5 0A        LDA  $0A
1C26: 4A           LSR  
1C27: 08           PHP  
1C28: 18           CLC  
1C29: 65 0F        ADC  $0F
1C2B: 85 0F        STA  $0F
1C2D: 28           PLP  
1C2E: 90 0A        BCC  $1C3A
1C30: A9 27        LDA  #$27
1C32: 65 0F        ADC  $0F
1C34: 85 0F        STA  $0F
1C36: 90 02        BCC  $1C3A
1C38: E6 10        INC  $10
1C3A: A6 0A        LDX  $0A
1C3C: BD 38 03     LDA  $0338,X
1C3F: 30 09        BMI  $1C4A
1C41: AA           TAX  
1C42: BD 62 7C     LDA  $7C62,X
1C45: A0 00        LDY  #$00
1C47: 91 0F        STA  ($0F),Y
1C49: 60           RTS  
1C4A: C9 FF        CMP  #$FF
1C4C: D0 04        BNE  $1C52
1C4E: A9 A0        LDA  #$A0
1C50: D0 F3        BNE  $1C45
1C52: 29 3F        AND  #$3F
1C54: C9 0A        CMP  #$0A
1C56: B0 04        BCS  $1C5C
1C58: 09 B0        ORA  #$B0
1C5A: D0 E9        BNE  $1C45
1C5C: E9 09        SBC  #$09
1C5E: 09 C0        ORA  #$C0
1C60: D0 E3        BNE  $1C45
1C62: AA           TAX  
1C63: AE BF D3     LDX  $D3BF
1C66: A0 BF        LDY  #$BF
1C68: BF           ???  
1C69: BF           ???  
1C6A: BF           ???  
1C6B: BF           ???  
1C6C: BF           ???  
1C6D: BF           ???  
1C6E: BF           ???  
1C6F: BF           ???  
1C70: BF           ???  
1C71: BF           ???  
1C72: 38           SEC  
1C73: 30 06        BMI  $1C7B
1C75: 85 0D        STA  $0D
1C77: E5 0A        SBC  $0A
1C79: D0 01        BNE  $1C7C
1C7B: 60           RTS  
1C7C: B0 0C        BCS  $1C8A
1C7E: 49 FF        EOR  #$FF
1C80: 69 01        ADC  #$01
1C82: 85 39        STA  $39
1C84: 20 BB 7C     JSR  $7CBB
1C87: 4C 8F 7C     JMP  $7C8F
1C8A: 85 39        STA  $39
1C8C: 20 C8 7C     JSR  $7CC8
1C8F: A0 00        LDY  #$00
1C91: B1 0F        LDA  ($0F),Y
1C93: 29 7F        AND  #$7F
1C95: 91 0F        STA  ($0F),Y
1C97: 20 19 7D     JSR  $7D19
1C9A: A9 45        LDA  #$45
1C9C: 20 A8 FF     JSR  $FFA8
1C9F: A5 36        LDA  $36
1CA1: 20 A8 FF     JSR  $FFA8
1CA4: A5 37        LDA  $37
1CA6: 20 A8 FF     JSR  $FFA8
1CA9: 20 AE FF     JSR  $FFAE
1CAC: 18           CLC  
1CAD: A5 0A        LDA  $0A
1CAF: 65 38        ADC  $38
1CB1: 85 0A        STA  $0A
1CB3: 20 FD 7B     JSR  $7BFD
1CB6: C6 39        DEC  $39
1CB8: D0 D5        BNE  $1C8F
1CBA: 60           RTS  
1CBB: A9 FF        LDA  #$FF
1CBD: 85 38        STA  $38
1CBF: A9 D9        LDA  #$D9
1CC1: 85 36        STA  $36
1CC3: A9 01        LDA  #$01
1CC5: 85 37        STA  $37
1CC7: 60           RTS  
1CC8: A9 01        LDA  #$01
1CCA: 85 38        STA  $38
1CCC: A9 E7        LDA  #$E7
1CCE: 85 36        STA  $36
1CD0: A9 01        LDA  #$01
1CD2: 85 37        STA  $37
1CD4: 60           RTS  
1CD5: A0 00        LDY  #$00
1CD7: B1 0F        LDA  ($0F),Y
1CD9: 29 7F        AND  #$7F
1CDB: 91 0F        STA  ($0F),Y
1CDD: 20 19 7D     JSR  $7D19
1CE0: A9 45        LDA  #$45
1CE2: 20 A8 FF     JSR  $FFA8
1CE5: A9 03        LDA  #$03
1CE7: 20 A8 FF     JSR  $FFA8
1CEA: A9 03        LDA  #$03
1CEC: 20 A8 FF     JSR  $FFA8
1CEF: 20 AE FF     JSR  $FFAE
1CF2: E6 0A        INC  $0A
1CF4: 4C FD 7B     JMP  $7BFD
1CF7: A0 00        LDY  #$00
1CF9: B1 0F        LDA  ($0F),Y
1CFB: 29 7F        AND  #$7F
1CFD: 91 0F        STA  ($0F),Y
1CFF: 20 19 7D     JSR  $7D19
1D02: A9 45        LDA  #$45
1D04: 20 A8 FF     JSR  $FFA8
1D07: A9 03        LDA  #$03
1D09: 20 A8 FF     JSR  $FFA8
1D0C: A9 03        LDA  #$03
1D0E: 20 A8 FF     JSR  $FFA8
1D11: 20 AE FF     JSR  $FFAE
1D14: C6 0A        DEC  $0A
1D16: 4C FD 7B     JMP  $7BFD
1D19: A9 0F        LDA  #$0F
1D1B: 20 2F 70     JSR  $702F
1D1E: A9 4D        LDA  #$4D
1D20: 20 A8 FF     JSR  $FFA8
1D23: A9 2D        LDA  #$2D
1D25: 4C A8 FF     JMP  $FFA8
1D28: 86 30        STX  $30
1D2A: 84 31        STY  $31
1D2C: 20 19 7D     JSR  $7D19
1D2F: A9 52        LDA  #$52
1D31: 20 A8 FF     JSR  $FFA8
1D34: A5 30        LDA  $30
1D36: 20 A8 FF     JSR  $FFA8
1D39: A5 31        LDA  $31
1D3B: 20 A8 FF     JSR  $FFA8
1D3E: 20 AE FF     JSR  $FFAE
1D41: A9 0F        LDA  #$0F
1D43: 20 47 70     JSR  $7047
1D46: 20 A5 FF     JSR  $FFA5
1D49: 48           PHA  
1D4A: 20 AB FF     JSR  $FFAB
1D4D: 68           PLA  
1D4E: 60           RTS  
1D4F: 85 30        STA  $30
1D51: 86 31        STX  $31
1D53: 84 32        STY  $32
1D55: 20 19 7D     JSR  $7D19
1D58: A9 57        LDA  #$57
1D5A: 20 A8 FF     JSR  $FFA8
1D5D: A5 31        LDA  $31
1D5F: 20 A8 FF     JSR  $FFA8
1D62: A5 32        LDA  $32
1D64: 20 A8 FF     JSR  $FFA8
1D67: A9 01        LDA  #$01
1D69: 20 A8 FF     JSR  $FFA8
1D6C: A5 30        LDA  $30
1D6E: 20 A8 FF     JSR  $FFA8
1D71: 4C AE FF     JMP  $FFAE
1D74: 20 19 7D     JSR  $7D19
1D77: A9 45        LDA  #$45
1D79: 20 A8 FF     JSR  $FFA8
1D7C: A5 08        LDA  $08
1D7E: 20 A8 FF     JSR  $FFA8
1D81: A5 09        LDA  $09
1D83: 20 A8 FF     JSR  $FFA8
1D86: 4C AE FF     JMP  $FFAE
1D89: A2 07        LDX  #$07
1D8B: 20 F6 7D     JSR  $7DF6
1D8E: 20 74 7D     JSR  $7D74
1D91: A2 06        LDX  #$06
1D93: 86 37        STX  $37
1D95: A0 00        LDY  #$00
1D97: 20 28 7D     JSR  $7D28
1D9A: A6 37        LDX  $37
1D9C: 9D FA 01     STA  $01FA,X
1D9F: E8           INX  
1DA0: E0 0A        CPX  #$0A
1DA2: D0 EF        BNE  $1D93
1DA4: 60           RTS  
1DA5: A9 01        LDA  #$01
1DA7: A2 06        LDX  #$06
1DA9: A0 00        LDY  #$00
1DAB: 20 4F 7D     JSR  $7D4F
1DAE: A9 C0        LDA  #$C0
1DB0: A2 00        LDX  #$00
1DB2: A0 00        LDY  #$00
1DB4: 20 4F 7D     JSR  $7D4F
1DB7: A2 00        LDX  #$00
1DB9: 4C 0E 72     JMP  $720E
1DBC: 18           CLC  
1DBD: 20 40 71     JSR  $7140
1DC0: A5 0A        LDA  $0A
1DC2: 4A           LSR  
1DC3: A2 22        LDX  #$22
1DC5: A0 00        LDY  #$00
1DC7: 20 4F 7D     JSR  $7D4F
1DCA: 38           SEC  
1DCB: 20 40 71     JSR  $7140
1DCE: A5 0A        LDA  $0A
1DD0: 4A           LSR  
1DD1: A2 22        LDX  #$22
1DD3: A0 00        LDY  #$00
1DD5: 4C 4F 7D     JMP  $7D4F
1DD8: A5 1F        LDA  $1F
1DDA: A2 22        LDX  #$22
1DDC: A0 00        LDY  #$00
1DDE: 20 4F 7D     JSR  $7D4F
1DE1: 20 19 7D     JSR  $7D19
1DE4: A9 45        LDA  #$45
1DE6: 20 A8 FF     JSR  $FFA8
1DE9: A9 C0        LDA  #$C0
1DEB: 20 A8 FF     JSR  $FFA8
1DEE: A9 01        LDA  #$01
1DF0: 20 A8 FF     JSR  $FFA8
1DF3: 4C AE FF     JMP  $FFAE
1DF6: 8A           TXA  
1DF7: 0A           ASL  
1DF8: AA           TAX  
1DF9: BD 60 7E     LDA  $7E60,X
1DFC: 85 30        STA  $30
1DFE: BD 61 7E     LDA  $7E61,X
1E01: 85 31        STA  $31
1E03: BD 80 7E     LDA  $7E80,X
1E06: 85 32        STA  $32
1E08: BD A0 7E     LDA  $7EA0,X
1E0B: 85 34        STA  $34
1E0D: BD A1 7E     LDA  $7EA1,X
1E10: 85 35        STA  $35
1E12: BD C0 7E     LDA  $7EC0,X
1E15: 85 08        STA  $08
1E17: BD C1 7E     LDA  $7EC1,X
1E1A: 85 09        STA  $09
1E1C: 20 AE FF     JSR  $FFAE
1E1F: 20 19 7D     JSR  $7D19
1E22: A9 57        LDA  #$57
1E24: 20 A8 FF     JSR  $FFA8
1E27: A5 34        LDA  $34
1E29: 20 A8 FF     JSR  $FFA8
1E2C: A5 35        LDA  $35
1E2E: 20 A8 FF     JSR  $FFA8
1E31: A9 20        LDA  #$20
1E33: 20 A8 FF     JSR  $FFA8
1E36: A0 00        LDY  #$00
1E38: B1 30        LDA  ($30),Y
1E3A: 20 A8 FF     JSR  $FFA8
1E3D: C8           INY  
1E3E: C0 20        CPY  #$20
1E40: D0 F6        BNE  $1E38
1E42: 20 AE FF     JSR  $FFAE
1E45: 18           CLC  
1E46: A5 30        LDA  $30
1E48: 69 20        ADC  #$20
1E4A: 85 30        STA  $30
1E4C: 90 02        BCC  $1E50
1E4E: E6 31        INC  $31
1E50: 18           CLC  
1E51: A5 34        LDA  $34
1E53: 69 20        ADC  #$20
1E55: 85 34        STA  $34
1E57: 90 02        BCC  $1E5B
1E59: E6 35        INC  $35
1E5B: C6 32        DEC  $32
1E5D: D0 C0        BNE  $1E1F
1E5F: 60           RTS  
1E60: 00           BRK  
1E61: 8F           ???  
1E62: 00           BRK  
1E63: 8C A0 90     STY  $90A0
1E66: 40           RTI  
1E67: 8F           ???  
1E68: 00           BRK  
1E69: 91 60        STA  ($60),Y
1E6B: 92           ???  
1E6C: C0 93        CPY  #$93
1E6E: 60           RTS  
1E6F: 94 E0        STY  $E0,X
1E71: 96 00        STX  $00,Y
1E73: 98           TYA  
1E74: A0 94        LDY  #$94
1E76: 80           ???  
1E77: 95 00        STA  $00,X
1E79: 8C 00 8C     STY  $8C00
1E7C: 00           BRK  
1E7D: 8C 00 8C     STY  $8C00
1E80: 02           ???  
1E81: 00           BRK  
1E82: 18           CLC  
1E83: 00           BRK  
1E84: 03           ???  
1E85: 00           BRK  
1E86: 0B           ???  
1E87: 00           BRK  
1E88: 0B           ???  
1E89: 00           BRK  
1E8A: 0B           ???  
1E8B: 00           BRK  
1E8C: 05 00        ORA  $00
1E8E: 02           ???  
1E8F: 00           BRK  
1E90: 09 00        ORA  #$00
1E92: 0B           ???  
1E93: 00           BRK  
1E94: 07           ???  
1E95: 00           BRK  
1E96: 0B           ???  
1E97: 00           BRK  
1E98: 01 00        ORA  ($00,X)
1E9A: 01 00        ORA  ($00,X)
1E9C: 01 00        ORA  ($00,X)
1E9E: 01 00        ORA  ($00,X)
1EA0: C0 01        CPY  #$01
1EA2: 00           BRK  
1EA3: 05 00        ORA  $00
1EA5: 03           ???  
1EA6: 00           BRK  
1EA7: 03           ???  
1EA8: 00           BRK  
1EA9: 03           ???  
1EAA: 00           BRK  
1EAB: 03           ???  
1EAC: 00           BRK  
1EAD: 03           ???  
1EAE: 00           BRK  
1EAF: 03           ???  
1EB0: C0 06        CPY  #$06
1EB2: B0 06        BCS  $1EBA
1EB4: 00           BRK  
1EB5: 04           ???  
1EB6: 00           BRK  
1EB7: 04           ???  
1EB8: 00           BRK  
1EB9: 03           ???  
1EBA: 00           BRK  
1EBB: 03           ???  
1EBC: 00           BRK  
1EBD: 03           ???  
1EBE: 00           BRK  
1EBF: 03           ???  
1EC0: 00           BRK  
1EC1: 00           BRK  
1EC2: 00           BRK  
1EC3: 05 00        ORA  $00
1EC5: 03           ???  
1EC6: 00           BRK  
1EC7: 03           ???  
1EC8: 00           BRK  
1EC9: 03           ???  
1ECA: 00           BRK  
1ECB: 03           ???  
1ECC: 00           BRK  
1ECD: 03           ???  
1ECE: 00           BRK  
1ECF: 03           ???  
1ED0: C0 06        CPY  #$06
1ED2: B0 06        BCS  $1EDA
1ED4: 00           BRK  
1ED5: 04           ???  
1ED6: 00           BRK  
1ED7: 04           ???  
1ED8: 42           ???  
1ED9: D0 42        BNE  $1F1D
1EDB: D0 42        BNE  $1F1F
1EDD: D0 42        BNE  $1F21
1EDF: D0 A9        BNE  $1E8A
1EE1: 16 C5        ASL  $C5,X
1EE3: 25 90        AND  $90
1EE5: 01 60        ORA  ($60,X)
1EE7: A6 0A        LDX  $0A
1EE9: BD 38 03     LDA  $0338,X
1EEC: C9 FF        CMP  #$FF
1EEE: D0 02        BNE  $1EF2
1EF0: 38           SEC  
1EF1: 60           RTS  
1EF2: 18           CLC  
1EF3: 60           RTS  
1EF4: 20 87 71     JSR  $7187
1EF7: 20 AF 71     JSR  $71AF
1EFA: 93           ???  
1EFB: 08           PHP  
1EFC: 0E 03 0D     ASL  $0D03
1EFF: C0 B2        CPY  #$B2
1F01: 03           ???  
1F02: 0C           ???  
1F03: C0 B2        CPY  #$B2
1F05: 03           ???  
1F06: 0D C0 03     ORA  $03C0
1F09: 0D 20 DD     ORA  $DD20
1F0C: 64           ???  
1F0D: 49 53        EOR  #$53
1F0F: 4B           ???  
1F10: 20 63 41     JSR  $4163
1F13: 54           ???  
1F14: 41 4C        EOR  ($4C,X)
1F16: 4F           ???  
1F17: 47           ???  
1F18: DD 03 0D     CMP  $0D03,X
1F1B: 20 03 0D     JSR  $0D03
1F1E: C0 B1        CPY  #$B1
1F20: 03           ???  
1F21: 0C           ???  
1F22: C0 B1        CPY  #$B1
1F24: 03           ???  
1F25: 0D C0 01     ORA  $01C0
1F28: 0C           ???  
1F29: 04           ???  
1F2A: 03           ???  
1F2B: 10 20        BPL  $1F4D
1F2D: 00           BRK  
1F2E: 20 DC 70     JSR  $70DC
1F31: A9 00        LDA  #$00
1F33: 20 5F 70     JSR  $705F
1F36: A9 24        LDA  #$24
1F38: 20 A8 FF     JSR  $FFA8
1F3B: 20 AE FF     JSR  $FFAE
1F3E: A9 00        LDA  #$00
1F40: 20 47 70     JSR  $7047
1F43: 20 63 80     JSR  $8063
1F46: A2 0F        LDX  #$0F
1F48: BD 08 C0     LDA  $C008,X
1F4B: 9D AC 04     STA  $04AC,X
1F4E: CA           DEX  
1F4F: 10 F7        BPL  $1F48
1F51: A9 01        LDA  #$01
1F53: 85 39        STA  $39
1F55: 20 D9 7F     JSR  $7FD9
1F58: A9 0F        LDA  #$0F
1F5A: 85 38        STA  $38
1F5C: 20 63 80     JSR  $8063
1F5F: A2 02        LDX  #$02
1F61: BD 00 C0     LDA  $C000,X
1F64: 85 30        STA  $30
1F66: BD 01 C0     LDA  $C001,X
1F69: 85 31        STA  $31
1F6B: 20 7A 80     JSR  $807A
1F6E: A0 02        LDY  #$02
1F70: B9 00 01     LDA  $0100,Y
1F73: 91 36        STA  ($36),Y
1F75: 88           DEY  
1F76: 10 F8        BPL  $1F70
1F78: A0 1B        LDY  #$1B
1F7A: A2 1A        LDX  #$1A
1F7C: A5 39        LDA  $39
1F7E: D0 04        BNE  $1F84
1F80: A2 14        LDX  #$14
1F82: D0 0A        BNE  $1F8E
1F84: BD 04 C0     LDA  $C004,X
1F87: C9 20        CMP  #$20
1F89: D0 03        BNE  $1F8E
1F8B: CA           DEX  
1F8C: 10 F6        BPL  $1F84
1F8E: BD 04 C0     LDA  $C004,X
1F91: C9 22        CMP  #$22
1F93: D0 02        BNE  $1F97
1F95: A9 20        LDA  #$20
1F97: 91 36        STA  ($36),Y
1F99: 88           DEY  
1F9A: CA           DEX  
1F9B: 10 F1        BPL  $1F8E
1F9D: 18           CLC  
1F9E: A5 36        LDA  $36
1FA0: 69 28        ADC  #$28
1FA2: 85 36        STA  $36
1FA4: A5 37        LDA  $37
1FA6: 69 00        ADC  #$00
1FA8: 85 37        STA  $37
1FAA: A5 39        LDA  $39
1FAC: F0 16        BEQ  $1FC4
1FAE: C6 38        DEC  $38
1FB0: 10 AA        BPL  $1F5C
1FB2: A2 0B        LDX  #$0B
1FB4: 20 0E 72     JSR  $720E
1FB7: 20 15 70     JSR  $7015
1FBA: C9 20        CMP  #$20
1FBC: D0 F9        BNE  $1FB7
1FBE: 20 11 74     JSR  $7411
1FC1: 4C 55 7F     JMP  $7F55
1FC4: A2 0C        LDX  #$0C
1FC6: 20 0E 72     JSR  $720E
1FC9: 20 AB FF     JSR  $FFAB
1FCC: A9 00        LDA  #$00
1FCE: 20 77 70     JSR  $7077
1FD1: 20 15 70     JSR  $7015
1FD4: C9 20        CMP  #$20
1FD6: D0 F9        BNE  $1FD1
1FD8: 60           RTS  
1FD9: A2 0F        LDX  #$0F
1FDB: A9 76        LDA  #$76
1FDD: A0 07        LDY  #$07
1FDF: 85 36        STA  $36
1FE1: 84 37        STY  $37
1FE3: 38           SEC  
1FE4: A5 36        LDA  $36
1FE6: E9 28        SBC  #$28
1FE8: 85 36        STA  $36
1FEA: A5 37        LDA  $37
1FEC: E9 00        SBC  #$00
1FEE: 85 37        STA  $37
1FF0: A0 20        LDY  #$20
1FF2: A9 20        LDA  #$20
1FF4: 91 36        STA  ($36),Y
1FF6: 88           DEY  
1FF7: 10 FB        BPL  $1FF4
1FF9: CA           DEX  
1FFA: 10 E7        BPL  $1FE3
1FFC: EA           NOP  
1FFD: 4C 4F 80     JMP  $804F
2000: D9 76 09     CMP  $0976,Y
2003: 80           ???  
2004: C3           ???  
2005: C2           ???  
2006: CD 38 30     CMP  $3038
2009: A2 FF        LDX  #$FF
200B: 9A           TXS  
200C: 20 AF 71     JSR  $71AF
200F: 93           ???  
2010: 01 02        ORA  ($02,X)
2012: 05 50        ORA  $50
2014: 52           ???  
2015: 4F           ???  
2016: 47           ???  
2017: 52           ???  
2018: 41 4D        EOR  ($4D,X)
201A: 20 48 41     JSR  $4148
201D: 4C 54 45     JMP  $4554
2020: 44           ???  
2021: 2E 01 02     ROL  $0201
2024: 08           PHP  
2025: 52           ???  
2026: 45 53        EOR  $53
2028: 45 54        EOR  $54
202A: 20 41 4C     JSR  $4C41
202D: 4C 20 44     JMP  $4420
2030: 52           ???  
2031: 49 56        EOR  #$56
2033: 45 53        EOR  $53
2035: 20 41 4E     JSR  $4E41
2038: 44           ???  
2039: 20 50 52     JSR  $5250
203C: 45 53        EOR  $53
203E: 53           ???  
203F: 20 41 4E     JSR  $4E41
2042: 59 20 4B     EOR  $4B20,Y
2045: 45 59        EOR  $59
2047: 00           BRK  
2048: 58           CLI  
2049: 20 15 70     JSR  $7015
204C: 4C C0 74     JMP  $74C0
204F: A2 00        LDX  #$00
2051: A9 01        LDA  #$01
2053: 9D 00 D8     STA  $D800,X
2056: 9D 00 D9     STA  $D900,X
2059: 9D 00 DA     STA  $DA00,X
205C: 9D 00 DB     STA  $DB00,X
205F: E8           INX  
2060: D0 F1        BNE  $2053
2062: 60           RTS  
2063: A0 00        LDY  #$00
2065: A2 1F        LDX  #$1F
2067: 20 A5 FF     JSR  $FFA5
206A: 99 00 C0     STA  $C000,Y
206D: C8           INY  
206E: CA           DEX  
206F: 10 F6        BPL  $2067
2071: AD 1E C0     LDA  $C01E
2074: 0D 1F C0     ORA  $C01F
2077: 85 39        STA  $39
2079: 60           RTS  
207A: A9 30        LDA  #$30
207C: 8D 00 01     STA  $0100
207F: 8D 01 01     STA  $0101
2082: 8D 02 01     STA  $0102
2085: A2 00        LDX  #$00
2087: A0 04        LDY  #$04
2089: 38           SEC  
208A: A5 30        LDA  $30
208C: F9 AD 80     SBC  $80AD,Y
208F: 85 32        STA  $32
2091: A5 31        LDA  $31
2093: F9 AE 80     SBC  $80AE,Y
2096: 85 33        STA  $33
2098: 90 0D        BCC  $20A7
209A: FE 00 01     INC  $0100,X
209D: A5 32        LDA  $32
209F: 85 30        STA  $30
20A1: A5 33        LDA  $33
20A3: 85 31        STA  $31
20A5: B0 E3        BCS  $208A
20A7: E8           INX  
20A8: 88           DEY  
20A9: 88           DEY  
20AA: 10 DD        BPL  $2089
20AC: 60           RTS  
20AD: 01 00        ORA  ($00,X)
20AF: 0A           ASL  
20B0: 00           BRK  
20B1: 64           ???  
20B2: 00           BRK  
20B3: 20 AF 71     JSR  $71AF
20B6: 93           ???  
20B7: 03           ???  
20B8: 0D C0 B2     ORA  $B2C0
20BB: 03           ???  
20BC: 0C           ???  
20BD: C0 B2        CPY  #$B2
20BF: 03           ???  
20C0: 0D C0 03     ORA  $03C0
20C3: 0D 20 DD     ORA  $DD20
20C6: 64           ???  
20C7: 49 53        EOR  #$53
20C9: 4B           ???  
20CA: 20 63 45     JSR  $4563
20CD: 52           ???  
20CE: 54           ???  
20CF: 49 46        EOR  #$46
20D1: 59 DD 03     EOR  $03DD,Y
20D4: 0D 20 03     ORA  $0320
20D7: 0D C0 B1     ORA  $B1C0
20DA: 03           ???  
20DB: 0C           ???  
20DC: C0 B1        CPY  #$B1
20DE: 03           ???  
20DF: 0D C0 01     ORA  $01C0
20E2: 02           ???  
20E3: 08           PHP  
20E4: 03           ???  
20E5: 09 30        ORA  #$30
20E7: 03           ???  
20E8: 0A           ASL  
20E9: 31 03        AND  ($03),Y
20EB: 0A           ASL  
20EC: 32           ???  
20ED: 03           ???  
20EE: 09 33        ORA  #$33
20F0: 01 02        ORA  ($02,X)
20F2: 09 31        ORA  #$31
20F4: 32           ???  
20F5: 33           ???  
20F6: 34           ???  
20F7: 35 36        AND  $36,X
20F9: 37           ???  
20FA: 38           SEC  
20FB: 39 30 31     AND  $3130,Y
20FE: 32           ???  
20FF: 33           ???  
2100: 34           ???  
2101: 35 36        AND  $36,X
2103: 37           ???  
2104: 38           SEC  
2105: 39 30 31     AND  $3130,Y
2108: 32           ???  
2109: 33           ???  
210A: 34           ???  
210B: 35 36        AND  $36,X
210D: 37           ???  
210E: 38           SEC  
210F: 39 30 31     AND  $3130,Y
2112: 32           ???  
2113: 33           ???  
2114: 34           ???  
2115: 35 36        AND  $36,X
2117: 37           ???  
2118: 38           SEC  
2119: 01 02        ORA  ($02,X)
211B: 0A           ASL  
211C: 03           ???  
211D: 26 C0        ROL  $C0
211F: 01 02        ORA  ($02,X)
2121: 0B           ???  
2122: 03           ???  
2123: 26 20        ROL  $20
2125: 2E 35 03     ROL  $0335
2128: 26 20        ROL  $20
212A: 01 02        ORA  ($02,X)
212C: 0D 03 26     ORA  $2603
212F: C0 01        CPY  #$01
2131: 00           BRK  
2132: 12           ???  
2133: 74           ???  
2134: 52           ???  
2135: 41 43        EOR  ($43,X)
2137: 4B           ???  
2138: 3A           ???  
2139: 20 30 31     JSR  $3130
213C: 2E 30 00     ROL  $0030
213F: 20 87 71     JSR  $7187
2142: A2 0E        LDX  #$0E
2144: 20 0E 72     JSR  $720E
2147: 18           CLC  
2148: 20 6F 71     JSR  $716F
214B: B0 01        BCS  $214E
214D: 60           RTS  
214E: A2 00        LDX  #$00
2150: 20 0E 72     JSR  $720E
2153: 20 AA 7B     JSR  $7BAA
2156: 20 A5 7D     JSR  $7DA5
2159: A2 06        LDX  #$06
215B: 20 F6 7D     JSR  $7DF6
215E: A2 00        LDX  #$00
2160: A0 1C        LDY  #$1C
2162: 20 28 7D     JSR  $7D28
2165: 29 04        AND  #$04
2167: D0 F5        BNE  $215E
2169: 20 B3 70     JSR  $70B3
216C: A2 0F        LDX  #$0F
216E: 20 0E 72     JSR  $720E
2171: A9 02        LDA  #$02
2173: 85 0A        STA  $0A
2175: A2 22        LDX  #$22
2177: A0 00        LDY  #$00
2179: 20 4F 7D     JSR  $7D4F
217C: 20 FD 7B     JSR  $7BFD
217F: 20 74 7D     JSR  $7D74
2182: A2 00        LDX  #$00
2184: A0 00        LDY  #$00
2186: 20 28 7D     JSR  $7D28
2189: AA           TAX  
218A: BD B6 81     LDA  $81B6,X
218D: A0 00        LDY  #$00
218F: 91 0F        STA  ($0F),Y
2191: A5 0A        LDA  $0A
2193: C9 4D        CMP  #$4D
2195: F0 06        BEQ  $219D
2197: 20 D5 7C     JSR  $7CD5
219A: 4C 7F 81     JMP  $817F
219D: 20 C3 70     JSR  $70C3
21A0: A9 25        LDA  #$25
21A2: A2 22        LDX  #$22
21A4: A0 00        LDY  #$00
21A6: 20 4F 7D     JSR  $7D4F
21A9: A2 0C        LDX  #$0C
21AB: 20 0E 72     JSR  $720E
21AE: 20 15 70     JSR  $7015
21B1: C9 20        CMP  #$20
21B3: D0 F9        BNE  $21AE
21B5: 60           RTS  
21B6: AE AA A2     LDX  $A2AA
21B9: 10 20        BPL  $21DB
21BB: 0E 72 A9     ASL  $A972
21BE: 03           ???  
21BF: 85 39        STA  $39
21C1: 20 EA 81     JSR  $81EA
21C4: 20 15 70     JSR  $7015
21C7: C9 20        CMP  #$20
21C9: D0 06        BNE  $21D1
21CB: 20 0A 82     JSR  $820A
21CE: 4C C4 81     JMP  $81C4
21D1: C9 0D        CMP  #$0D
21D3: D0 EF        BNE  $21C4
21D5: A4 D3        LDY  $D3
21D7: C8           INY  
21D8: C8           INY  
21D9: C8           INY  
21DA: A9 20        LDA  #$20
21DC: 91 D1        STA  ($D1),Y
21DE: C8           INY  
21DF: 91 D1        STA  ($D1),Y
21E1: E6 39        INC  $39
21E3: A5 39        LDA  $39
21E5: C9 05        CMP  #$05
21E7: D0 D8        BNE  $21C1
21E9: 60           RTS  
21EA: A5 39        LDA  $39
21EC: 29 01        AND  #$01
21EE: F0 03        BEQ  $21F3
21F0: A2 13        LDX  #$13
21F2: 2C A2 15     BIT  $15A2
21F5: A0 1A        LDY  #$1A
21F7: 18           CLC  
21F8: 20 F0 FF     JSR  $FFF0
21FB: A4 D3        LDY  $D3
21FD: C8           INY  
21FE: C8           INY  
21FF: C8           INY  
2200: A9 3C        LDA  #$3C
2202: 91 D1        STA  ($D1),Y
2204: C8           INY  
2205: A9 2D        LDA  #$2D
2207: 91 D1        STA  ($D1),Y
2209: 60           RTS  
220A: A6 39        LDX  $39
220C: B5 00        LDA  $00,X
220E: 18           CLC  
220F: 69 01        ADC  #$01
2211: 29 0B        AND  #$0B
2213: A0 00        LDY  #$00
2215: D9 F8 07     CMP  $07F8,Y
2218: F0 07        BEQ  $2221
221A: C8           INY  
221B: C0 04        CPY  #$04
221D: D0 F6        BNE  $2215
221F: F0 ED        BEQ  $220E
2221: 95 00        STA  $00,X
2223: 20 51 71     JSR  $7151
2226: A4 D3        LDY  $D3
2228: A5 30        LDA  $30
222A: 91 D1        STA  ($D1),Y
222C: C8           INY  
222D: A5 31        LDA  $31
222F: 91 D1        STA  ($D1),Y
2231: 60           RTS  
2232: 20 7C 74     JSR  $747C
2235: 20 AF 71     JSR  $71AF
2238: 93           ???  
2239: 03           ???  
223A: 0D C0 B2     ORA  $B2C0
223D: 03           ???  
223E: 0C           ???  
223F: C0 B2        CPY  #$B2
2241: 03           ???  
2242: 0D C0 03     ORA  $03C0
2245: 0D 20 DD     ORA  $DD20
2248: 64           ???  
2249: 52           ???  
224A: 49 56        EOR  #$56
224C: 45 20        EOR  $20
224E: 63           ???  
224F: 48           PHA  
2250: 41 4E        EOR  ($4E,X)
2252: 47           ???  
2253: 45 DD        EOR  $DD
2255: 03           ???  
2256: 0D 20 03     ORA  $0320
2259: 0D C0 B1     ORA  $B1C0
225C: 03           ???  
225D: 0C           ???  
225E: C0 B1        CPY  #$B1
2260: 03           ???  
2261: 0D C0 01     ORA  $01C0
2264: 02           ???  
2265: 06 74        ASL  $74
2267: 4F           ???  
2268: 20 43 48     JSR  $4843
226B: 41 4E        EOR  ($4E,X)
226D: 47           ???  
226E: 45 20        EOR  $20
2270: 41 20        EOR  ($20,X)
2272: 44           ???  
2273: 52           ???  
2274: 49 56        EOR  #$56
2276: 45 20        EOR  $20
2278: 4E 55 4D     LSR  $4D55
227B: 42           ???  
227C: 45 52        EOR  $52
227E: 2C 20 52     BIT  $5220
2281: 45 4D        EOR  $4D
2283: 4F           ???  
2284: 56 45        LSR  $45,X
2286: 20 41 4C     JSR  $4C41
2289: 4C 01 02     JMP  $0201
228C: 08           PHP  
228D: 54           ???  
228E: 48           PHA  
228F: 45 20        EOR  $20
2291: 4F           ???  
2292: 54           ???  
2293: 48           PHA  
2294: 45 52        EOR  $52
2296: 20 44 52     JSR  $5244
2299: 49 56        EOR  #$56
229B: 45 53        EOR  $53
229D: 2C 20 54     BIT  $5420
22A0: 48           PHA  
22A1: 45 4E        EOR  $4E
22A3: 20 50 52     JSR  $5250
22A6: 45 53        EOR  $53
22A8: 53           ???  
22A9: 20 5B 73     JSR  $735B
22AC: 70 61        BVS  $230F
22AE: 63           ???  
22AF: 65 5D        ADC  $5D
22B1: 2E 01 09     ROL  $0901
22B4: 0A           ASL  
22B5: 74           ???  
22B6: 4F           ???  
22B7: 20 45 58     JSR  $5845
22BA: 49 54        EOR  #$54
22BC: 2C 20 50     BIT  $5020
22BF: 52           ???  
22C0: 45 53        EOR  $53
22C2: 53           ???  
22C3: 20 5B 73     JSR  $735B
22C6: 74           ???  
22C7: 6F           ???  
22C8: 70 5D        BVS  $2327
22CA: 2E 00 20     ROL  $2000
22CD: 15 70        ORA  $70,X
22CF: C9 03        CMP  #$03
22D1: D0 01        BNE  $22D4
22D3: 60           RTS  
22D4: C9 20        CMP  #$20
22D6: D0 F4        BNE  $22CC
22D8: 20 7C 74     JSR  $747C
22DB: AD F9 07     LDA  $07F9
22DE: D0 F4        BNE  $22D4
22E0: AD F8 07     LDA  $07F8
22E3: 85 02        STA  $02
22E5: A2 10        LDX  #$10
22E7: 20 0E 72     JSR  $720E
22EA: 20 AF 71     JSR  $71AF
22ED: 01 00        ORA  ($00,X)
22EF: 0D 03 28     ORA  $2803
22F2: C0 01        CPY  #$01
22F4: 08           PHP  
22F5: 10 64        BPL  $235B
22F7: 52           ???  
22F8: 49 56        EOR  #$56
22FA: 45 20        EOR  $20
22FC: 49 53        EOR  #$53
22FE: 20 4E 4F     JSR  $4F4E
2301: 57           ???  
2302: 20 4E 55     JSR  $554E
2305: 4D 42 45     EOR  $4542
2308: 52           ???  
2309: 3A           ???  
230A: 20 20 20     JSR  $2020
230D: 9D 9D 00     STA  $009D,X
2310: A5 02        LDA  $02
2312: 20 51 71     JSR  $7151
2315: A4 D3        LDY  $D3
2317: A5 30        LDA  $30
2319: 91 D1        STA  ($D1),Y
231B: C8           INY  
231C: A5 31        LDA  $31
231E: 91 D1        STA  ($D1),Y
2320: 20 15 70     JSR  $7015
2323: C9 20        CMP  #$20
2325: F0 69        BEQ  $2390
2327: C9 0D        CMP  #$0D
2329: D0 F5        BNE  $2320
232B: 20 11 74     JSR  $7411
232E: 20 AF 71     JSR  $71AF
2331: 01 01        ORA  ($01,X)
2333: 13           ???  
2334: 6E 4F 57     ROR  $574F
2337: 20 52 45     JSR  $4552
233A: 43           ???  
233B: 4F           ???  
233C: 4E 4E 45     LSR  $454E
233F: 43           ???  
2340: 54           ???  
2341: 20 41 4C     JSR  $4C41
2344: 4C 20 54     JMP  $5420
2347: 48           PHA  
2348: 45 20        EOR  $20
234A: 4F           ???  
234B: 54           ???  
234C: 48           PHA  
234D: 45 52        EOR  $52
234F: 20 44 52     JSR  $5244
2352: 49 56        EOR  #$56
2354: 45 53        EOR  $53
2356: 20 41 4E     JSR  $4E41
2359: 44           ???  
235A: 01 07        ORA  ($07,X)
235C: 15 50        ORA  $50,X
235E: 52           ???  
235F: 45 53        EOR  $53
2361: 53           ???  
2362: 20 5B 73     JSR  $735B
2365: 70 61        BVS  $23C8
2367: 63           ???  
2368: 65 5D        ADC  $5D
236A: 20 54 4F     JSR  $4F54
236D: 20 43 4F     JSR  $4F43
2370: 4E 54 49     LSR  $4954
2373: 4E 55 45     LSR  $4555
2376: 2E 00 20     ROL  $2000
2379: 15 70        ORA  $70,X
237B: C9 20        CMP  #$20
237D: D0 F9        BNE  $2378
237F: 20 7C 74     JSR  $747C
2382: AD F8 07     LDA  $07F8
2385: AE F9 07     LDX  $07F9
2388: D0 01        BNE  $238B
238A: AA           TAX  
238B: 85 03        STA  $03
238D: 86 04        STX  $04
238F: 60           RTS  
2390: 20 19 7D     JSR  $7D19
2393: A9 57        LDA  #$57
2395: 20 A8 FF     JSR  $FFA8
2398: A9 77        LDA  #$77
239A: 20 A8 FF     JSR  $FFA8
239D: A9 00        LDA  #$00
239F: 20 A8 FF     JSR  $FFA8
23A2: A9 02        LDA  #$02
23A4: 20 A8 FF     JSR  $FFA8
23A7: E6 02        INC  $02
23A9: A5 02        LDA  $02
23AB: 29 0B        AND  #$0B
23AD: 85 02        STA  $02
23AF: 09 20        ORA  #$20
23B1: 20 A8 FF     JSR  $FFA8
23B4: A5 02        LDA  $02
23B6: 09 40        ORA  #$40
23B8: 20 A8 FF     JSR  $FFA8
23BB: 20 AE FF     JSR  $FFAE
23BE: A5 02        LDA  $02
23C0: 48           PHA  
23C1: 20 7C 74     JSR  $747C
23C4: 68           PLA  
23C5: 85 02        STA  $02
23C7: AD F8 07     LDA  $07F8
23CA: F0 03        BEQ  $23CF
23CC: 4C 10 83     JMP  $8310
23CF: 4C 17 75     JMP  $7517
23D2: A9 00        LDA  #$00
23D4: A0 9C        LDY  #$9C
23D6: 85 30        STA  $30
23D8: 84 31        STY  $31
23DA: A2 00        LDX  #$00
23DC: A0 03        LDY  #$03
23DE: B1 30        LDA  ($30),Y
23E0: D9 00 02     CMP  $0200,Y
23E3: D0 06        BNE  $23EB
23E5: 88           DEY  
23E6: 10 F6        BPL  $23DE
23E8: 4C FA 83     JMP  $83FA
23EB: 18           CLC  
23EC: A5 30        LDA  $30
23EE: 69 04        ADC  #$04
23F0: 85 30        STA  $30
23F2: 90 02        BCC  $23F6
23F4: E6 31        INC  $31
23F6: E8           INX  
23F7: D0 E3        BNE  $23DC
23F9: 60           RTS  
23FA: 86 18        STX  $18
23FC: 20 AF 71     JSR  $71AF
23FF: 01 00        ORA  ($00,X)
2401: 16 69        ASL  $69,X
2403: 4E 53 45     LSR  $4553
2406: 52           ???  
2407: 54           ???  
2408: 20 74 65     JSR  $6574
240B: 6D 70 6C     ADC  $6C70
240E: 61 74        ADC  ($74,X)
2410: 65 20        ADC  $20
2412: 44           ???  
2413: 49 53        EOR  #$53
2415: 4B           ???  
2416: 20 49 4E     JSR  $4E49
2419: 20 6F 72     JSR  $726F
241C: 69 67        ADC  #$67
241E: 69 6E        ADC  #$6E
2420: 20 44 52     JSR  $5244
2423: 49 56        EOR  #$56
2425: 45 20        EOR  $20
2427: 41 4E        EOR  ($4E,X)
2429: 44           ???  
242A: 01 01        ORA  ($01,X)
242C: 18           CLC  
242D: 50 52        BVC  $2481
242F: 45 53        EOR  $53
2431: 53           ???  
2432: 20 5B 73     JSR  $735B
2435: 70 61        BVS  $2498
2437: 63           ???  
2438: 65 5D        ADC  $5D
243A: 2E 20 74     ROL  $7420
243D: 4F           ???  
243E: 20 45 58     JSR  $5845
2441: 49 54        EOR  #$54
2443: 2C 20 50     BIT  $5020
2446: 52           ???  
2447: 45 53        EOR  $53
2449: 53           ???  
244A: 20 5B 72     JSR  $725B
244D: 65 74        ADC  $74
244F: 75 72        ADC  $72,X
2451: 6E 5D 00     ROR  $005D
2454: 20 15 70     JSR  $7015
2457: C9 20        CMP  #$20
2459: F0 07        BEQ  $2462
245B: C9 0D        CMP  #$0D
245D: D0 F5        BNE  $2454
245F: 4C 45 85     JMP  $8545
2462: 20 DC 70     JSR  $70DC
2465: A5 18        LDA  $18
2467: 4A           LSR  
2468: EA           NOP  
2469: EA           NOP  
246A: 48           PHA  
246B: 4A           LSR  
246C: 4A           LSR  
246D: 4A           LSR  
246E: 18           CLC  
246F: 69 14        ADC  #$14
2471: 85 19        STA  $19
2473: 68           PLA  
2474: 29 0F        AND  #$0F
2476: 85 1A        STA  $1A
2478: A5 18        LDA  $18
247A: 6A           ROR  
247B: 6A           ROR  
247C: 29 80        AND  #$80
247E: 85 1B        STA  $1B
2480: A9 02        LDA  #$02
2482: 20 5F 70     JSR  $705F
2485: A9 23        LDA  #$23
2487: 20 A8 FF     JSR  $FFA8
248A: A9 0F        LDA  #$0F
248C: 20 2F 70     JSR  $702F
248F: A2 00        LDX  #$00
2491: BD 50 85     LDA  $8550,X
2494: F0 06        BEQ  $249C
2496: 20 A8 FF     JSR  $FFA8
2499: E8           INX  
249A: 10 F5        BPL  $2491
249C: A5 19        LDA  $19
249E: 20 51 71     JSR  $7151
24A1: A5 30        LDA  $30
24A3: 20 A8 FF     JSR  $FFA8
24A6: A5 31        LDA  $31
24A8: 20 A8 FF     JSR  $FFA8
24AB: A9 2C        LDA  #$2C
24AD: 20 A8 FF     JSR  $FFA8
24B0: A5 1A        LDA  $1A
24B2: 20 51 71     JSR  $7151
24B5: A5 30        LDA  $30
24B7: 20 A8 FF     JSR  $FFA8
24BA: A5 31        LDA  $31
24BC: 20 A8 FF     JSR  $FFA8
24BF: 20 AE FF     JSR  $FFAE
24C2: A9 02        LDA  #$02
24C4: 20 47 70     JSR  $7047
24C7: A2 00        LDX  #$00
24C9: 20 A5 FF     JSR  $FFA5
24CC: 9D 00 C0     STA  $C000,X
24CF: E8           INX  
24D0: D0 F7        BNE  $24C9
24D2: A9 02        LDA  #$02
24D4: 20 77 70     JSR  $7077
24D7: A6 1B        LDX  $1B
24D9: A0 00        LDY  #$00
24DB: BD 00 C0     LDA  $C000,X
24DE: 99 38 03     STA  $0338,Y
24E1: E8           INX  
24E2: C8           INY  
24E3: C0 78        CPY  #$78
24E5: D0 F4        BNE  $24DB
24E7: 20 45 85     JSR  $8545
24EA: 20 AF 71     JSR  $71AF
24ED: 01 02        ORA  ($02,X)
24EF: 16 72        ASL  $72,X
24F1: 45 50        EOR  $50
24F3: 4C 41 43     JMP  $4341
24F6: 45 20        EOR  $20
24F8: 44           ???  
24F9: 49 53        EOR  #$53
24FB: 4B           ???  
24FC: 20 54 4F     JSR  $4F54
24FF: 20 42 45     JSR  $4542
2502: 20 43 4F     JSR  $4F43
2505: 50 49        BVC  $2550
2507: 45 44        EOR  $44
2509: 20 49 4E     JSR  $4E49
250C: 20 6F 72     JSR  $726F
250F: 69 67        ADC  #$67
2511: 69 6E        ADC  #$6E
2513: 01 02        ORA  ($02,X)
2515: 18           CLC  
2516: 44           ???  
2517: 52           ???  
2518: 49 56        EOR  #$56
251A: 45 20        EOR  $20
251C: 41 4E        EOR  ($4E,X)
251E: 44           ???  
251F: 20 50 52     JSR  $5250
2522: 45 53        EOR  $53
2524: 53           ???  
2525: 20 5B 73     JSR  $735B
2528: 70 61        BVS  $258B
252A: 63           ???  
252B: 65 5D        ADC  $5D
252D: 20 54 4F     JSR  $4F54
2530: 20 43 4F     JSR  $4F43
2533: 4E 54 49     LSR  $4954
2536: 4E 55 45     LSR  $4555
2539: 00           BRK  
253A: 20 15 70     JSR  $7015
253D: C9 20        CMP  #$20
253F: D0 F9        BNE  $253A
2541: A9 01        LDA  #$01
2543: 85 1E        STA  $1E
2545: A2 77        LDX  #$77
2547: A9 20        LDA  #$20
2549: 9D 70 07     STA  $0770,X
254C: CA           DEX  
254D: 10 FA        BPL  $2549
254F: 60           RTS  
2550: 55 31        EOR  $31,X
2552: 3A           ???  
2553: 32           ???  
2554: 2C 30 2C     BIT  $2C30
2557: 00           BRK  
2558: A6 1F        LDX  $1F
255A: BD 38 03     LDA  $0338,X
255D: 30 04        BMI  $2563
255F: E6 1F        INC  $1F
2561: D0 F5        BNE  $2558
2563: 60           RTS  
2564: A2 02        LDX  #$02
2566: 20 0E 72     JSR  $720E
2569: A2 0A        LDX  #$0A
256B: 20 F6 7D     JSR  $7DF6
256E: 20 74 7D     JSR  $7D74
2571: 78           SEI  
2572: 20 CB 89     JSR  $89CB
2575: A0 BB        LDY  #$BB
2577: 20 CB 89     JSR  $89CB
257A: 99 00 08     STA  $0800,Y
257D: C8           INY  
257E: D0 F7        BNE  $2577
2580: 20 CB 89     JSR  $89CB
2583: 99 00 09     STA  $0900,Y
2586: C8           INY  
2587: D0 F7        BNE  $2580
2589: 20 C3 70     JSR  $70C3
258C: 38           SEC  
258D: 20 40 71     JSR  $7140
2590: 20 77 74     JSR  $7477
2593: D0 10        BNE  $25A5
2595: A2 07        LDX  #$07
2597: 20 0E 72     JSR  $720E
259A: 20 15 70     JSR  $7015
259D: C9 20        CMP  #$20
259F: D0 F9        BNE  $259A
25A1: A5 0C        LDA  $0C
25A3: 85 0A        STA  $0A
25A5: 20 B3 70     JSR  $70B3
25A8: A2 09        LDX  #$09
25AA: 20 0E 72     JSR  $720E
25AD: A2 00        LDX  #$00
25AF: 20 F6 7D     JSR  $7DF6
25B2: A5 0C        LDA  $0C
25B4: 20 72 7C     JSR  $7C72
25B7: 20 D8 7D     JSR  $7DD8
25BA: A5 0A        LDA  $0A
25BC: 85 0B        STA  $0B
25BE: A2 0B        LDX  #$0B
25C0: 20 F6 7D     JSR  $7DF6
25C3: 20 74 7D     JSR  $7D74
25C6: 78           SEI  
25C7: A2 00        LDX  #$00
25C9: 20 10 02     JSR  $0210
25CC: A0 BB        LDY  #$BB
25CE: BE 00 08     LDX  $0800,Y
25D1: 20 10 02     JSR  $0210
25D4: C8           INY  
25D5: D0 F7        BNE  $25CE
25D7: BE 00 09     LDX  $0900,Y
25DA: 20 10 02     JSR  $0210
25DD: C8           INY  
25DE: D0 F7        BNE  $25D7
25E0: 4C 11 74     JMP  $7411
25E3: A9 00        LDA  #$00
25E5: A0 40        LDY  #$40
25E7: 85 22        STA  $22
25E9: 84 23        STY  $23
25EB: A2 02        LDX  #$02
25ED: 20 0E 72     JSR  $720E
25F0: A2 00        LDX  #$00
25F2: 20 F6 7D     JSR  $7DF6
25F5: C6 1F        DEC  $1F
25F7: C6 1F        DEC  $1F
25F9: A5 1F        LDA  $1F
25FB: 20 72 7C     JSR  $7C72
25FE: 20 D8 7D     JSR  $7DD8
2601: A2 03        LDX  #$03
2603: 20 F6 7D     JSR  $7DF6
2606: 20 49 8A     JSR  $8A49
2609: 20 C3 70     JSR  $70C3
260C: 38           SEC  
260D: 20 40 71     JSR  $7140
2610: 20 77 74     JSR  $7477
2613: D0 10        BNE  $2625
2615: A5 1F        LDA  $1F
2617: 85 0A        STA  $0A
2619: A2 07        LDX  #$07
261B: 20 0E 72     JSR  $720E
261E: 20 15 70     JSR  $7015
2621: C9 20        CMP  #$20
2623: D0 F9        BNE  $261E
2625: 20 B3 70     JSR  $70B3
2628: E6 1F        INC  $1F
262A: E6 1F        INC  $1F
262C: A2 00        LDX  #$00
262E: 20 F6 7D     JSR  $7DF6
2631: A5 1F        LDA  $1F
2633: 20 72 7C     JSR  $7C72
2636: 20 D8 7D     JSR  $7DD8
2639: A2 09        LDX  #$09
263B: 20 0E 72     JSR  $720E
263E: A2 04        LDX  #$04
2640: 20 F6 7D     JSR  $7DF6
2643: A6 1F        LDX  $1F
2645: CA           DEX  
2646: CA           DEX  
2647: BD 00 0C     LDA  $0C00,X
264A: A2 16        LDX  #$16
264C: A0 00        LDY  #$00
264E: 20 4F 7D     JSR  $7D4F
2651: A6 1F        LDX  $1F
2653: CA           DEX  
2654: CA           DEX  
2655: BD 50 0C     LDA  $0C50,X
2658: A2 17        LDX  #$17
265A: A0 00        LDY  #$00
265C: 20 4F 7D     JSR  $7D4F
265F: A6 1F        LDX  $1F
2661: CA           DEX  
2662: CA           DEX  
2663: 8A           TXA  
2664: A2 22        LDX  #$22
2666: A0 00        LDY  #$00
2668: 20 4F 7D     JSR  $7D4F
266B: 20 74 7D     JSR  $7D74
266E: A2 05        LDX  #$05
2670: 20 F6 7D     JSR  $7DF6
2673: A9 00        LDA  #$00
2675: A0 40        LDY  #$40
2677: 85 22        STA  $22
2679: 84 23        STY  $23
267B: A6 1F        LDX  $1F
267D: CA           DEX  
267E: CA           DEX  
267F: 8A           TXA  
2680: A2 06        LDX  #$06
2682: A0 00        LDY  #$00
2684: 20 4F 7D     JSR  $7D4F
2687: 20 DB 8A     JSR  $8ADB
268A: A5 0A        LDA  $0A
268C: 85 0B        STA  $0B
268E: 4C 11 74     JMP  $7411
2691: 60           RTS  
2692: 60           RTS  
2693: A6 1F        LDX  $1F
2695: BD 38 03     LDA  $0338,X
2698: F0 08        BEQ  $26A2
269A: C9 FF        CMP  #$FF
269C: F0 04        BEQ  $26A2
269E: E6 1F        INC  $1F
26A0: D0 F1        BNE  $2693
26A2: 60           RTS  
26A3: 20 90 89     JSR  $8990
26A6: A2 08        LDX  #$08
26A8: 20 F6 7D     JSR  $7DF6
26AB: A2 02        LDX  #$02
26AD: 20 0E 72     JSR  $720E
26B0: A9 00        LDA  #$00
26B2: A0 A1        LDY  #$A1
26B4: 85 22        STA  $22
26B6: 84 23        STY  $23
26B8: 20 74 7D     JSR  $7D74
26BB: 78           SEI  
26BC: A6 1F        LDX  $1F
26BE: BD B0 03     LDA  $03B0,X
26C1: 85 40        STA  $40
26C3: 20 5B 8B     JSR  $8B5B
26C6: C6 40        DEC  $40
26C8: D0 F9        BNE  $26C3
26CA: A2 2F        LDX  #$2F
26CC: 86 00        STX  $00
26CE: A2 36        LDX  #$36
26D0: 86 01        STX  $01
26D2: 20 C3 70     JSR  $70C3
26D5: A2 03        LDX  #$03
26D7: 20 0E 72     JSR  $720E
26DA: 78           SEI  
26DB: A2 34        LDX  #$34
26DD: 86 01        STX  $01
26DF: A2 2B        LDX  #$2B
26E1: 86 00        STX  $00
26E3: A0 00        LDY  #$00
26E5: 98           TYA  
26E6: 99 00 A0     STA  $A000,Y
26E9: C8           INY  
26EA: D0 FA        BNE  $26E6
26EC: A9 A1        LDA  #$A1
26EE: 99 01 A0     STA  $A001,Y
26F1: 18           CLC  
26F2: 69 03        ADC  #$03
26F4: C8           INY  
26F5: C8           INY  
26F6: D0 F6        BNE  $26EE
26F8: A6 1F        LDX  $1F
26FA: BD B0 03     LDA  $03B0,X
26FD: 85 40        STA  $40
26FF: C9 01        CMP  #$01
2701: F0 49        BEQ  $274C
2703: A9 01        LDA  #$01
2705: 85 4F        STA  $4F
2707: A4 4F        LDY  $4F
2709: 88           DEY  
270A: 98           TYA  
270B: 0A           ASL  
270C: A8           TAY  
270D: B9 00 A0     LDA  $A000,Y
2710: 85 41        STA  $41
2712: B9 01 A0     LDA  $A001,Y
2715: 85 42        STA  $42
2717: A5 4F        LDA  $4F
2719: 0A           ASL  
271A: A8           TAY  
271B: B9 00 A0     LDA  $A000,Y
271E: 85 43        STA  $43
2720: B9 01 A0     LDA  $A001,Y
2723: 85 44        STA  $44
2725: A0 00        LDY  #$00
2727: B1 41        LDA  ($41),Y
2729: D1 43        CMP  ($43),Y
272B: F0 22        BEQ  $274F
272D: E6 41        INC  $41
272F: D0 02        BNE  $2733
2731: E6 42        INC  $42
2733: A5 4F        LDA  $4F
2735: 0A           ASL  
2736: A8           TAY  
2737: 38           SEC  
2738: A5 41        LDA  $41
273A: F9 00 A0     SBC  $A000,Y
273D: A5 42        LDA  $42
273F: F9 01 A0     SBC  $A001,Y
2742: 90 E1        BCC  $2725
2744: E6 4F        INC  $4F
2746: A5 4F        LDA  $4F
2748: C5 40        CMP  $40
274A: D0 BB        BNE  $2707
274C: 4C EE 87     JMP  $87EE
274F: A2 03        LDX  #$03
2751: B5 41        LDA  $41,X
2753: 95 45        STA  $45,X
2755: CA           DEX  
2756: 10 F9        BPL  $2751
2758: E6 41        INC  $41
275A: D0 02        BNE  $275E
275C: E6 42        INC  $42
275E: E6 43        INC  $43
2760: D0 02        BNE  $2764
2762: E6 44        INC  $44
2764: A5 42        LDA  $42
2766: 38           SEC  
2767: E9 03        SBC  #$03
2769: 85 30        STA  $30
276B: A4 4F        LDY  $4F
276D: 88           DEY  
276E: 98           TYA  
276F: 0A           ASL  
2770: A8           TAY  
2771: B9 00 A0     LDA  $A000,Y
2774: C5 41        CMP  $41
2776: D0 0A        BNE  $2782
2778: B9 01 A0     LDA  $A001,Y
277B: C5 30        CMP  $30
277D: D0 03        BNE  $2782
277F: 4C 97 87     JMP  $8797
2782: A0 00        LDY  #$00
2784: B1 41        LDA  ($41),Y
2786: D1 43        CMP  ($43),Y
2788: F0 CE        BEQ  $2758
278A: A5 48        LDA  $48
278C: 85 44        STA  $44
278E: A5 47        LDA  $47
2790: 85 43        STA  $43
2792: 4C 2D 87     JMP  $872D
2795: B0 AD        BCS  $2744
2797: 38           SEC  
2798: A5 47        LDA  $47
279A: E5 45        SBC  $45
279C: 85 49        STA  $49
279E: A5 48        LDA  $48
27A0: E5 46        SBC  $46
27A2: 85 4A        STA  $4A
27A4: A0 02        LDY  #$02
27A6: B9 00 A0     LDA  $A000,Y
27A9: 38           SEC  
27AA: E5 47        SBC  $47
27AC: B9 01 A0     LDA  $A001,Y
27AF: E5 48        SBC  $48
27B1: 90 10        BCC  $27C3
27B3: B9 00 A0     LDA  $A000,Y
27B6: E5 49        SBC  $49
27B8: 99 00 A0     STA  $A000,Y
27BB: B9 01 A0     LDA  $A001,Y
27BE: E5 4A        SBC  $4A
27C0: 99 01 A0     STA  $A001,Y
27C3: C8           INY  
27C4: C8           INY  
27C5: D0 DF        BNE  $27A6
27C7: E6 47        INC  $47
27C9: D0 02        BNE  $27CD
27CB: E6 48        INC  $48
27CD: E6 45        INC  $45
27CF: D0 02        BNE  $27D3
27D1: E6 46        INC  $46
27D3: A0 00        LDY  #$00
27D5: B1 47        LDA  ($47),Y
27D7: 91 45        STA  ($45),Y
27D9: A4 40        LDY  $40
27DB: C8           INY  
27DC: 98           TYA  
27DD: 0A           ASL  
27DE: A8           TAY  
27DF: 38           SEC  
27E0: A5 47        LDA  $47
27E2: F9 00 A0     SBC  $A000,Y
27E5: A5 48        LDA  $48
27E7: F9 01 A0     SBC  $A001,Y
27EA: 90 DB        BCC  $27C7
27EC: B0 A7        BCS  $2795
27EE: A0 00        LDY  #$00
27F0: A9 A0        LDA  #$A0
27F2: 84 30        STY  $30
27F4: 85 31        STA  $31
27F6: A9 40        LDA  #$40
27F8: 84 32        STY  $32
27FA: 85 33        STA  $33
27FC: B1 30        LDA  ($30),Y
27FE: 91 32        STA  ($32),Y
2800: C8           INY  
2801: D0 F9        BNE  $27FC
2803: E6 31        INC  $31
2805: E6 33        INC  $33
2807: A5 33        LDA  $33
2809: C9 70        CMP  #$70
280B: D0 EF        BNE  $27FC
280D: B9 01 40     LDA  $4001,Y
2810: 38           SEC  
2811: E9 60        SBC  #$60
2813: 99 01 40     STA  $4001,Y
2816: C8           INY  
2817: C8           INY  
2818: D0 F3        BNE  $280D
281A: A2 2F        LDX  #$2F
281C: 86 00        STX  $00
281E: A2 36        LDX  #$36
2820: 86 01        STX  $01
2822: A5 40        LDA  $40
2824: 85 4A        STA  $4A
2826: A0 00        LDY  #$00
2828: 98           TYA  
2829: AA           TAX  
282A: 85 40        STA  $40
282C: 85 45        STA  $45
282E: 38           SEC  
282F: BD 02 40     LDA  $4002,X
2832: FD 00 40     SBC  $4000,X
2835: 85 41        STA  $41
2837: BD 03 40     LDA  $4003,X
283A: FD 01 40     SBC  $4001,X
283D: 85 42        STA  $42
283F: 38           SEC  
2840: B9 02 40     LDA  $4002,Y
2843: F9 00 40     SBC  $4000,Y
2846: 85 43        STA  $43
2848: B9 03 40     LDA  $4003,Y
284B: F9 01 40     SBC  $4001,Y
284E: 85 44        STA  $44
2850: 38           SEC  
2851: A5 41        LDA  $41
2853: E5 43        SBC  $43
2855: D0 08        BNE  $285F
2857: A5 42        LDA  $42
2859: E5 44        SBC  $44
285B: D0 02        BNE  $285F
285D: E6 40        INC  $40
285F: C8           INY  
2860: C8           INY  
2861: 98           TYA  
2862: 4A           LSR  
2863: C5 4A        CMP  $4A
2865: D0 D8        BNE  $283F
2867: A5 40        LDA  $40
2869: C5 45        CMP  $45
286B: 90 0A        BCC  $2877
286D: 85 45        STA  $45
286F: A5 41        LDA  $41
2871: 85 46        STA  $46
2873: A5 42        LDA  $42
2875: 85 47        STA  $47
2877: E8           INX  
2878: E8           INX  
2879: 8A           TXA  
287A: 4A           LSR  
287B: C5 4A        CMP  $4A
287D: D0 AF        BNE  $282E
287F: 38           SEC  
2880: A5 46        LDA  $46
2882: E9 0A        SBC  #$0A
2884: 85 40        STA  $40
2886: A5 47        LDA  $47
2888: E9 00        SBC  #$00
288A: 85 41        STA  $41
288C: 58           CLI  
288D: 38           SEC  
288E: 20 40 71     JSR  $7140
2891: 20 77 74     JSR  $7477
2894: D0 10        BNE  $28A6
2896: A2 07        LDX  #$07
2898: 20 0E 72     JSR  $720E
289B: 20 15 70     JSR  $7015
289E: C9 20        CMP  #$20
28A0: D0 F9        BNE  $289B
28A2: A5 0C        LDA  $0C
28A4: 85 0A        STA  $0A
28A6: A2 00        LDX  #$00
28A8: 20 F6 7D     JSR  $7DF6
28AB: 20 B3 70     JSR  $70B3
28AE: A5 0C        LDA  $0C
28B0: 20 72 7C     JSR  $7C72
28B3: 20 D8 7D     JSR  $7DD8
28B6: 20 FD 7B     JSR  $7BFD
28B9: A5 0A        LDA  $0A
28BB: 85 0B        STA  $0B
28BD: A2 09        LDX  #$09
28BF: 20 0E 72     JSR  $720E
28C2: 20 90 89     JSR  $8990
28C5: A2 09        LDX  #$09
28C7: 20 F6 7D     JSR  $7DF6
28CA: 20 74 7D     JSR  $7D74
28CD: 78           SEI  
28CE: A6 4A        LDX  $4A
28D0: 86 49        STX  $49
28D2: A0 00        LDY  #$00
28D4: 84 36        STY  $36
28D6: 84 31        STY  $31
28D8: A4 36        LDY  $36
28DA: C8           INY  
28DB: 98           TYA  
28DC: 0A           ASL  
28DD: AA           TAX  
28DE: 38           SEC  
28DF: BD 00 40     LDA  $4000,X
28E2: FD FE 3F     SBC  $3FFE,X
28E5: 85 42        STA  $42
28E7: BD 01 40     LDA  $4001,X
28EA: FD FF 3F     SBC  $3FFF,X
28ED: 85 43        STA  $43
28EF: 38           SEC  
28F0: A5 42        LDA  $42
28F2: E9 08        SBC  #$08
28F4: 85 42        STA  $42
28F6: A5 43        LDA  $43
28F8: E9 00        SBC  #$00
28FA: 85 43        STA  $43
28FC: A9 00        LDA  #$00
28FE: 85 34        STA  $34
2900: 85 35        STA  $35
2902: 38           SEC  
2903: A5 42        LDA  $42
2905: E5 40        SBC  $40
2907: A5 43        LDA  $43
2909: E5 41        SBC  $41
290B: 90 08        BCC  $2915
290D: A5 40        LDA  $40
290F: 85 42        STA  $42
2911: A5 41        LDA  $41
2913: 85 43        STA  $43
2915: A5 36        LDA  $36
2917: 0A           ASL  
2918: A8           TAY  
2919: B9 00 40     LDA  $4000,Y
291C: 85 44        STA  $44
291E: B9 01 40     LDA  $4001,Y
2921: 85 45        STA  $45
2923: 20 7B 89     JSR  $897B
2926: A0 00        LDY  #$00
2928: B1 44        LDA  ($44),Y
292A: F0 3F        BEQ  $296B
292C: 20 7B 89     JSR  $897B
292F: E6 34        INC  $34
2931: D0 02        BNE  $2935
2933: E6 35        INC  $35
2935: E6 44        INC  $44
2937: D0 02        BNE  $293B
2939: E6 45        INC  $45
293B: C6 42        DEC  $42
293D: D0 E7        BNE  $2926
293F: C6 43        DEC  $43
2941: 10 E3        BPL  $2926
2943: A9 00        LDA  #$00
2945: 20 7B 89     JSR  $897B
2948: A5 34        LDA  $34
294A: 38           SEC  
294B: E9 03        SBC  #$03
294D: 08           PHP  
294E: 20 7B 89     JSR  $897B
2951: 28           PLP  
2952: A5 35        LDA  $35
2954: E9 00        SBC  #$00
2956: 20 7B 89     JSR  $897B
2959: 20 7F 89     JSR  $897F
295C: E6 36        INC  $36
295E: C6 49        DEC  $49
2960: F0 03        BEQ  $2965
2962: 4C D8 88     JMP  $88D8
2965: 20 11 74     JSR  $7411
2968: 4C C3 70     JMP  $70C3
296B: A0 05        LDY  #$05
296D: E6 31        INC  $31
296F: A9 FF        LDA  #$FF
2971: 88           DEY  
2972: F0 B8        BEQ  $292C
2974: 20 7B 89     JSR  $897B
2977: A9 FF        LDA  #$FF
2979: D0 F6        BNE  $2971
297B: AA           TAX  
297C: 4C 10 02     JMP  $0210
297F: A5 36        LDA  $36
2981: 18           CLC  
2982: 65 31        ADC  $31
2984: A6 36        LDX  $36
2986: D0 02        BNE  $298A
2988: 85 30        STA  $30
298A: 38           SEC  
298B: E5 30        SBC  $30
298D: 4C 7B 89     JMP  $897B
2990: 20 19 7D     JSR  $7D19
2993: A9 57        LDA  #$57
2995: 20 A8 FF     JSR  $FFA8
2998: A5 20        LDA  $20
299A: 20 A8 FF     JSR  $FFA8
299D: A9 03        LDA  #$03
299F: 20 A8 FF     JSR  $FFA8
29A2: A9 20        LDA  #$20
29A4: 20 A8 FF     JSR  $FFA8
29A7: A0 00        LDY  #$00
29A9: B1 20        LDA  ($20),Y
29AB: 20 A8 FF     JSR  $FFA8
29AE: C8           INY  
29AF: C0 20        CPY  #$20
29B1: D0 F6        BNE  $29A9
29B3: 20 AE FF     JSR  $FFAE
29B6: 18           CLC  
29B7: A5 20        LDA  $20
29B9: 69 20        ADC  #$20
29BB: 85 20        STA  $20
29BD: D0 D1        BNE  $2990
29BF: A6 1F        LDX  $1F
29C1: BD B0 03     LDA  $03B0,X
29C4: A2 0A        LDX  #$0A
29C6: A0 00        LDY  #$00
29C8: 4C 4F 7D     JMP  $7D4F
29CB: AD 12 D0     LDA  $D012
29CE: 29 07        AND  #$07
29D0: C9 03        CMP  #$03
29D2: 90 F7        BCC  $29CB
29D4: A9 27        LDA  #$27
29D6: 8D 00 DD     STA  $DD00
29D9: CD 00 DD     CMP  $DD00
29DC: D0 FB        BNE  $29D9
29DE: A9 07        LDA  #$07
29E0: 8D 00 DD     STA  $DD00
29E3: A2 04        LDX  #$04
29E5: EA           NOP  
29E6: CA           DEX  
29E7: 10 FC        BPL  $29E5
29E9: A2 03        LDX  #$03
29EB: AD 00 DD     LDA  $DD00
29EE: 0A           ASL  
29EF: 08           PHP  
29F0: 0A           ASL  
29F1: 26 05        ROL  $05
29F3: 28           PLP  
29F4: 26 05        ROL  $05
29F6: CA           DEX  
29F7: 10 F2        BPL  $29EB
29F9: A5 05        LDA  $05
29FB: 49 FF        EOR  #$FF
29FD: 60           RTS  
29FE: 78           SEI  
29FF: A0 00        LDY  #$00
2A01: 20 CB 89     JSR  $89CB
2A04: 91 20        STA  ($20),Y
2A06: C8           INY  
2A07: D0 F8        BNE  $2A01
2A09: E6 21        INC  $21
2A0B: C6 25        DEC  $25
2A0D: 58           CLI  
2A0E: 60           RTS  
2A0F: 20 74 7D     JSR  $7D74
2A12: 78           SEI  
2A13: 20 CB 89     JSR  $89CB
2A16: A4 0A        LDY  $0A
2A18: 20 CB 89     JSR  $89CB
2A1B: 99 38 03     STA  $0338,Y
2A1E: 08           PHP  
2A1F: 20 3A 7C     JSR  $7C3A
2A22: 28           PLP  
2A23: F0 19        BEQ  $2A3E
2A25: A2 00        LDX  #$00
2A27: A0 04        LDY  #$04
2A29: 20 28 7D     JSR  $7D28
2A2C: A6 0A        LDX  $0A
2A2E: 9D 00 0C     STA  $0C00,X
2A31: A2 01        LDX  #$01
2A33: A0 04        LDY  #$04
2A35: 20 28 7D     JSR  $7D28
2A38: A6 0A        LDX  $0A
2A3A: 9D 50 0C     STA  $0C50,X
2A3D: 60           RTS  
2A3E: 20 CB 89     JSR  $89CB
2A41: A6 0A        LDX  $0A
2A43: 9D B0 03     STA  $03B0,X
2A46: 4C FE 89     JMP  $89FE
2A49: 20 74 7D     JSR  $7D74
2A4C: 78           SEI  
2A4D: 20 5D 8A     JSR  $8A5D
2A50: 30 06        BMI  $2A58
2A52: 20 8E 8A     JSR  $8A8E
2A55: 4C 4D 8A     JMP  $8A4D
2A58: 85 13        STA  $13
2A5A: 4C 8E 8A     JMP  $8A8E
2A5D: 20 CB 89     JSR  $89CB
2A60: 20 CB 89     JSR  $89CB
2A63: 10 01        BPL  $2A66
2A65: 60           RTS  
2A66: 85 13        STA  $13
2A68: 29 40        AND  #$40
2A6A: F0 06        BEQ  $2A72
2A6C: 20 83 8A     JSR  $8A83
2A6F: A5 13        LDA  $13
2A71: 60           RTS  
2A72: A0 00        LDY  #$00
2A74: 20 CB 89     JSR  $89CB
2A77: 99 00 08     STA  $0800,Y
2A7A: C8           INY  
2A7B: D0 F7        BNE  $2A74
2A7D: 20 83 8A     JSR  $8A83
2A80: A5 13        LDA  $13
2A82: 60           RTS  
2A83: 20 CB 89     JSR  $89CB
2A86: 85 15        STA  $15
2A88: 20 CB 89     JSR  $89CB
2A8B: 85 16        STA  $16
2A8D: 60           RTS  
2A8E: A2 2B        LDX  #$2B
2A90: 86 00        STX  $00
2A92: A2 34        LDX  #$34
2A94: 86 01        STX  $01
2A96: A0 00        LDY  #$00
2A98: A5 13        LDA  $13
2A9A: 91 22        STA  ($22),Y
2A9C: C8           INY  
2A9D: A5 15        LDA  $15
2A9F: 91 22        STA  ($22),Y
2AA1: C8           INY  
2AA2: A5 16        LDA  $16
2AA4: 91 22        STA  ($22),Y
2AA6: 18           CLC  
2AA7: A5 22        LDA  $22
2AA9: 69 03        ADC  #$03
2AAB: 85 22        STA  $22
2AAD: 90 03        BCC  $2AB2
2AAF: 20 AA 8B     JSR  $8BAA
2AB2: A5 13        LDA  $13
2AB4: 29 C0        AND  #$C0
2AB6: D0 0F        BNE  $2AC7
2AB8: A0 00        LDY  #$00
2ABA: B9 00 08     LDA  $0800,Y
2ABD: 91 22        STA  ($22),Y
2ABF: C8           INY  
2AC0: D0 F8        BNE  $2ABA
2AC2: 20 AA 8B     JSR  $8BAA
2AC5: C6 25        DEC  $25
2AC7: 38           SEC  
2AC8: A5 24        LDA  $24
2ACA: E9 03        SBC  #$03
2ACC: 85 24        STA  $24
2ACE: B0 02        BCS  $2AD2
2AD0: C6 25        DEC  $25
2AD2: A2 36        LDX  #$36
2AD4: 86 01        STX  $01
2AD6: A2 2F        LDX  #$2F
2AD8: 86 00        STX  $00
2ADA: 60           RTS  
2ADB: 20 74 7D     JSR  $7D74
2ADE: 78           SEI  
2ADF: 20 19 8B     JSR  $8B19
2AE2: 30 06        BMI  $2AEA
2AE4: 20 ED 8A     JSR  $8AED
2AE7: 4C DF 8A     JMP  $8ADF
2AEA: 4C ED 8A     JMP  $8AED
2AED: 20 10 02     JSR  $0210
2AF0: A6 13        LDX  $13
2AF2: 20 10 02     JSR  $0210
2AF5: A6 15        LDX  $15
2AF7: 20 10 02     JSR  $0210
2AFA: A6 16        LDX  $16
2AFC: 20 10 02     JSR  $0210
2AFF: A5 13        LDA  $13
2B01: 29 80        AND  #$80
2B03: F0 01        BEQ  $2B06
2B05: 60           RTS  
2B06: A5 13        LDA  $13
2B08: 29 40        AND  #$40
2B0A: F0 01        BEQ  $2B0D
2B0C: 60           RTS  
2B0D: A0 00        LDY  #$00
2B0F: BE 00 08     LDX  $0800,Y
2B12: 20 10 02     JSR  $0210
2B15: C8           INY  
2B16: D0 F7        BNE  $2B0F
2B18: 60           RTS  
2B19: A2 2B        LDX  #$2B
2B1B: 86 00        STX  $00
2B1D: A2 34        LDX  #$34
2B1F: 86 01        STX  $01
2B21: A0 00        LDY  #$00
2B23: B1 22        LDA  ($22),Y
2B25: 85 13        STA  $13
2B27: C8           INY  
2B28: B1 22        LDA  ($22),Y
2B2A: 85 15        STA  $15
2B2C: C8           INY  
2B2D: B1 22        LDA  ($22),Y
2B2F: 85 16        STA  $16
2B31: 18           CLC  
2B32: A5 22        LDA  $22
2B34: 69 03        ADC  #$03
2B36: 85 22        STA  $22
2B38: 90 03        BCC  $2B3D
2B3A: 20 AA 8B     JSR  $8BAA
2B3D: A5 13        LDA  $13
2B3F: 29 C0        AND  #$C0
2B41: D0 0D        BNE  $2B50
2B43: A0 00        LDY  #$00
2B45: B1 22        LDA  ($22),Y
2B47: 99 00 08     STA  $0800,Y
2B4A: C8           INY  
2B4B: D0 F8        BNE  $2B45
2B4D: 20 AA 8B     JSR  $8BAA
2B50: A2 36        LDX  #$36
2B52: 86 01        STX  $01
2B54: A2 2F        LDX  #$2F
2B56: 86 00        STX  $00
2B58: A5 13        LDA  $13
2B5A: 60           RTS  
2B5B: 20 CB 89     JSR  $89CB
2B5E: A0 00        LDY  #$00
2B60: 20 CB 89     JSR  $89CB
2B63: 99 00 08     STA  $0800,Y
2B66: C8           INY  
2B67: D0 F7        BNE  $2B60
2B69: 20 CB 89     JSR  $89CB
2B6C: 99 00 09     STA  $0900,Y
2B6F: C8           INY  
2B70: D0 F7        BNE  $2B69
2B72: 20 CB 89     JSR  $89CB
2B75: 99 00 0A     STA  $0A00,Y
2B78: C8           INY  
2B79: D0 F7        BNE  $2B72
2B7B: A2 34        LDX  #$34
2B7D: 86 01        STX  $01
2B7F: A2 2B        LDX  #$2B
2B81: 86 00        STX  $00
2B83: B9 00 08     LDA  $0800,Y
2B86: 91 22        STA  ($22),Y
2B88: C8           INY  
2B89: D0 F8        BNE  $2B83
2B8B: E6 23        INC  $23
2B8D: B9 00 09     LDA  $0900,Y
2B90: 91 22        STA  ($22),Y
2B92: C8           INY  
2B93: D0 F8        BNE  $2B8D
2B95: E6 23        INC  $23
2B97: B9 00 0A     LDA  $0A00,Y
2B9A: 91 22        STA  ($22),Y
2B9C: C8           INY  
2B9D: D0 F8        BNE  $2B97
2B9F: E6 23        INC  $23
2BA1: A2 2F        LDX  #$2F
2BA3: 86 00        STX  $00
2BA5: A2 36        LDX  #$36
2BA7: 86 01        STX  $01
2BA9: 60           RTS  
2BAA: E6 23        INC  $23
2BAC: A5 23        LDA  $23
2BAE: C9 6F        CMP  #$6F
2BB0: F0 01        BEQ  $2BB3
2BB2: 60           RTS  
2BB3: A9 A0        LDA  #$A0
2BB5: 85 23        STA  $23
2BB7: 60           RTS  
2BB8: FF           ???  
2BB9: FF           ???  
2BBA: FF           ???  
2BBB: FF           ???  
2BBC: FF           ???  
2BBD: FF           ???  
2BBE: FF           ???  
2BBF: FF           ???  
2BC0: 00           BRK  
2BC1: 00           BRK  
2BC2: 00           BRK  
2BC3: 00           BRK  
2BC4: 00           BRK  
2BC5: 00           BRK  
2BC6: 00           BRK  
2BC7: 00           BRK  
2BC8: 00           BRK  
2BC9: 00           BRK  
2BCA: 00           BRK  
2BCB: 00           BRK  
2BCC: 00           BRK  
2BCD: 00           BRK  
2BCE: 00           BRK  
2BCF: 00           BRK  
2BD0: 00           BRK  
2BD1: 00           BRK  
2BD2: 00           BRK  
2BD3: 00           BRK  
2BD4: 00           BRK  
2BD5: 00           BRK  
2BD6: 00           BRK  
2BD7: 00           BRK  
2BD8: 00           BRK  
2BD9: 00           BRK  
2BDA: 00           BRK  
2BDB: 00           BRK  
2BDC: 00           BRK  
2BDD: 00           BRK  
2BDE: 00           BRK  
2BDF: 00           BRK  
2BE0: 00           BRK  
2BE1: 00           BRK  
2BE2: 00           BRK  
2BE3: 00           BRK  
2BE4: 00           BRK  
2BE5: 00           BRK  
2BE6: 00           BRK  
2BE7: 00           BRK  
2BE8: 00           BRK  
2BE9: 00           BRK  
2BEA: 00           BRK  
2BEB: 00           BRK  
2BEC: 00           BRK  
2BED: 00           BRK  
2BEE: 00           BRK  
2BEF: 00           BRK  
2BF0: 00           BRK  
2BF1: 00           BRK  
2BF2: 00           BRK  
2BF3: 00           BRK  
2BF4: 00           BRK  
2BF5: 00           BRK  
2BF6: 00           BRK  
2BF7: 00           BRK  
2BF8: 00           BRK  
2BF9: 00           BRK  
2BFA: 00           BRK  
2BFB: 00           BRK  
2BFC: 00           BRK  
2BFD: 00           BRK  
2BFE: 00           BRK  
2BFF: 00           BRK  
2C00: AD 00 1C     LDA  $1C00
2C03: 78           SEI  
2C04: 09 04        ORA  #$04
2C06: 8D 00 1C     STA  $1C00
2C09: 20 2A 05     JSR  $052A
2C0C: 20 CA 07     JSR  $07CA
2C0F: A5 02        LDA  $02
2C11: 48           PHA  
2C12: 20 CA 07     JSR  $07CA
2C15: 68           PLA  
2C16: D0 10        BNE  $2C28
2C18: A5 4B        LDA  $4B
2C1A: 20 CA 07     JSR  $07CA
2C1D: A0 00        LDY  #$00
2C1F: B9 00 03     LDA  $0300,Y
2C22: 20 CA 07     JSR  $07CA
2C25: C8           INY  
2C26: D0 F7        BNE  $2C1F
2C28: 58           CLI  
2C29: 60           RTS  
2C2A: AD 0C 1C     LDA  $1C0C
2C2D: 09 02        ORA  #$02
2C2F: 8D 0C 1C     STA  $1C0C
2C32: 20 00 FE     JSR  $FE00
2C35: A0 40        LDY  #$40
2C37: A2 00        LDX  #$00
2C39: 2C 00 1C     BIT  $1C00
2C3C: 30 0F        BMI  $2C4D
2C3E: CA           DEX  
2C3F: D0 F8        BNE  $2C39
2C41: 88           DEY  
2C42: D0 F5        BNE  $2C39
2C44: A9 FF        LDA  #$FF
2C46: 85 4B        STA  $4B
2C48: A9 03        LDA  #$03
2C4A: 4C FC 07     JMP  $07FC
2C4D: A9 1E        LDA  #$1E
2C4F: 85 07        STA  $07
2C51: C6 07        DEC  $07
2C53: 30 0F        BMI  $2C64
2C55: A0 08        LDY  #$08
2C57: A9 FF        LDA  #$FF
2C59: 8D 05 18     STA  $1805
2C5C: AD 05 18     LDA  $1805
2C5F: D0 08        BNE  $2C69
2C61: 88           DEY  
2C62: D0 F3        BNE  $2C57
2C64: A9 04        LDA  #$04
2C66: 4C FC 07     JMP  $07FC
2C69: 2C 00 1C     BIT  $1C00
2C6C: 30 EE        BMI  $2C5C
2C6E: A0 00        LDY  #$00
2C70: 98           TYA  
2C71: 99 00 03     STA  $0300,Y
2C74: C8           INY  
2C75: D0 FA        BNE  $2C71
2C77: A0 05        LDY  #$05
2C79: 2C 00 1C     BIT  $1C00
2C7C: 30 FB        BMI  $2C79
2C7E: AD 01 1C     LDA  $1C01
2C81: B8           CLV  
2C82: 50 FE        BVC  $2C82
2C84: B8           CLV  
2C85: AD 01 1C     LDA  $1C01
2C88: 85 6F        STA  $6F
2C8A: A9 00        LDA  #$00
2C8C: 85 71        STA  $71
2C8E: 85 72        STA  $72
2C90: 85 73        STA  $73
2C92: 85 74        STA  $74
2C94: AD 00 1C     LDA  $1C00
2C97: 10 0D        BPL  $2CA6
2C99: 50 F9        BVC  $2C94
2C9B: B8           CLV  
2C9C: E6 72        INC  $72
2C9E: D0 F4        BNE  $2C94
2CA0: E6 71        INC  $71
2CA2: D0 F0        BNE  $2C94
2CA4: F0 AB        BEQ  $2C51
2CA6: AD 01 1C     LDA  $1C01
2CA9: B8           CLV  
2CAA: 50 FE        BVC  $2CAA
2CAC: B8           CLV  
2CAD: AD 01 1C     LDA  $1C01
2CB0: 85 70        STA  $70
2CB2: AD 00 1C     LDA  $1C00
2CB5: 10 0D        BPL  $2CC4
2CB7: 50 F9        BVC  $2CB2
2CB9: B8           CLV  
2CBA: E6 74        INC  $74
2CBC: D0 F4        BNE  $2CB2
2CBE: E6 73        INC  $73
2CC0: D0 F0        BNE  $2CB2
2CC2: F0 8D        BEQ  $2C51
2CC4: 38           SEC  
2CC5: A5 72        LDA  $72
2CC7: E5 74        SBC  $74
2CC9: A5 71        LDA  $71
2CCB: E5 73        SBC  $73
2CCD: 08           PHP  
2CCE: B0 03        BCS  $2CD3
2CD0: A5 6F        LDA  $6F
2CD2: 2C A5 70     BIT  $70A5
2CD5: AA           TAX  
2CD6: FE 00 03     INC  $0300,X
2CD9: 28           PLP  
2CDA: B0 03        BCS  $2CDF
2CDC: A5 70        LDA  $70
2CDE: 2C A5 6F     BIT  $6FA5
2CE1: AA           TAX  
2CE2: DE 00 03     DEC  $0300,X
2CE5: 88           DEY  
2CE6: D0 91        BNE  $2C79
2CE8: A9 21        LDA  #$21
2CEA: D9 00 03     CMP  $0300,Y
2CED: F0 08        BEQ  $2CF7
2CEF: 88           DEY  
2CF0: D0 F8        BNE  $2CEA
2CF2: 38           SEC  
2CF3: E9 01        SBC  #$01
2CF5: D0 F3        BNE  $2CEA
2CF7: 84 24        STY  $24
2CF9: A9 25        LDA  #$25
2CFB: A0 00        LDY  #$00
2CFD: D9 00 03     CMP  $0300,Y
2D00: F0 08        BEQ  $2D0A
2D02: 88           DEY  
2D03: D0 F8        BNE  $2CFD
2D05: 18           CLC  
2D06: 69 01        ADC  #$01
2D08: D0 F3        BNE  $2CFD
2D0A: 84 0B        STY  $0B
2D0C: A0 00        LDY  #$00
2D0E: 2C 00 1C     BIT  $1C00
2D11: 30 FB        BMI  $2D0E
2D13: AD 01 1C     LDA  $1C01
2D16: B8           CLV  
2D17: A2 08        LDX  #$08
2D19: AD 00 1C     LDA  $1C00
2D1C: 49 08        EOR  #$08
2D1E: 8D 00 1C     STA  $1C00
2D21: 50 FE        BVC  $2D21
2D23: B8           CLV  
2D24: AD 01 1C     LDA  $1C01
2D27: C5 24        CMP  $24
2D29: F0 18        BEQ  $2D43
2D2B: C5 0B        CMP  $0B
2D2D: F0 DF        BEQ  $2D0E
2D2F: D0 12        BNE  $2D43
2D31: A5 4B        LDA  $4B
2D33: 18           CLC  
2D34: 69 08        ADC  #$08
2D36: 85 4B        STA  $4B
2D38: A8           TAY  
2D39: F0 51        BEQ  $2D8C
2D3B: D0 1B        BNE  $2D58
2D3D: 50 FE        BVC  $2D3D
2D3F: B8           CLV  
2D40: AD 01 1C     LDA  $1C01
2D43: 99 00 03     STA  $0300,Y
2D46: C8           INY  
2D47: CA           DEX  
2D48: D0 F3        BNE  $2D3D
2D4A: 98           TYA  
2D4B: D0 C1        BNE  $2D0E
2D4D: AA           TAX  
2D4E: 85 99        STA  $99
2D50: A9 03        LDA  #$03
2D52: 85 9A        STA  $9A
2D54: A0 08        LDY  #$08
2D56: 84 4B        STY  $4B
2D58: A2 00        LDX  #$00
2D5A: A4 4B        LDY  $4B
2D5C: BD 00 03     LDA  $0300,X
2D5F: D9 00 03     CMP  $0300,Y
2D62: D0 CD        BNE  $2D31
2D64: C8           INY  
2D65: 38           SEC  
2D66: F0 24        BEQ  $2D8C
2D68: E8           INX  
2D69: E0 08        CPX  #$08
2D6B: D0 EF        BNE  $2D5C
2D6D: A5 4B        LDA  $4B
2D6F: 85 99        STA  $99
2D71: A0 00        LDY  #$00
2D73: 98           TYA  
2D74: 38           SEC  
2D75: E5 4B        SBC  $4B
2D77: 85 07        STA  $07
2D79: B9 00 03     LDA  $0300,Y
2D7C: D1 99        CMP  ($99),Y
2D7E: D0 B1        BNE  $2D31
2D80: C8           INY  
2D81: C4 07        CPY  $07
2D83: F0 04        BEQ  $2D89
2D85: C4 99        CPY  $99
2D87: D0 F0        BNE  $2D79
2D89: A4 4B        LDY  $4B
2D8B: 18           CLC  
2D8C: 98           TYA  
2D8D: 6A           ROR  
2D8E: 18           CLC  
2D8F: 6A           ROR  
2D90: 18           CLC  
2D91: 6A           ROR  
2D92: 85 4B        STA  $4B
2D94: A0 00        LDY  #$00
2D96: A5 4B        LDA  $4B
2D98: 0A           ASL  
2D99: 18           CLC  
2D9A: 69 20        ADC  #$20
2D9C: 85 0C        STA  $0C
2D9E: 2C 00 1C     BIT  $1C00
2DA1: 30 FB        BMI  $2D9E
2DA3: AD 01 1C     LDA  $1C01
2DA6: B8           CLV  
2DA7: 98           TYA  
2DA8: 29 F8        AND  #$F8
2DAA: A8           TAY  
2DAB: A2 08        LDX  #$08
2DAD: 50 FE        BVC  $2DAD
2DAF: B8           CLV  
2DB0: AD 01 1C     LDA  $1C01
2DB3: D9 00 03     CMP  $0300,Y
2DB6: D0 0E        BNE  $2DC6
2DB8: C8           INY  
2DB9: CA           DEX  
2DBA: D0 F1        BNE  $2DAD
2DBC: 98           TYA  
2DBD: 4A           LSR  
2DBE: 4A           LSR  
2DBF: 4A           LSR  
2DC0: C5 4B        CMP  $4B
2DC2: D0 DA        BNE  $2D9E
2DC4: F0 07        BEQ  $2DCD
2DC6: C6 0C        DEC  $0C
2DC8: D0 D4        BNE  $2D9E
2DCA: 4C 51 05     JMP  $0551
2DCD: A5 06        LDA  $06
2DCF: 20 4B F2     JSR  $F24B
2DD2: C5 4B        CMP  $4B
2DD4: F0 03        BEQ  $2DD9
2DD6: 4C 7A 07     JMP  $077A
2DD9: 38           SEC  
2DDA: E9 01        SBC  #$01
2DDC: 85 7E        STA  $7E
2DDE: A5 24        LDA  $24
2DE0: C9 52        CMP  #$52
2DE2: F0 03        BEQ  $2DE7
2DE4: 4C 7A 07     JMP  $077A
2DE7: A2 00        LDX  #$00
2DE9: A0 00        LDY  #$00
2DEB: BD 00 03     LDA  $0300,X
2DEE: 99 24 00     STA  $0024,Y
2DF1: E8           INX  
2DF2: C8           INY  
2DF3: C0 08        CPY  #$08
2DF5: D0 F4        BNE  $2DEB
2DF7: 8E 60 02     STX  $0260
2DFA: 20 97 F4     JSR  $F497
2DFD: AD 60 02     LDA  $0260
2E00: 38           SEC  
2E01: E9 08        SBC  #$08
2E03: A8           TAY  
2E04: A5 16        LDA  $16
2E06: 99 00 04     STA  $0400,Y
2E09: A5 17        LDA  $17
2E0B: 99 01 04     STA  $0401,Y
2E0E: A5 18        LDA  $18
2E10: 99 02 04     STA  $0402,Y
2E13: A5 19        LDA  $19
2E15: 99 03 04     STA  $0403,Y
2E18: A5 1A        LDA  $1A
2E1A: 99 04 04     STA  $0404,Y
2E1D: AE 60 02     LDX  $0260
2E20: D0 C7        BNE  $2DE9
2E22: A0 00        LDY  #$00
2E24: 98           TYA  
2E25: F0 20        BEQ  $2E47
2E27: B9 00 04     LDA  $0400,Y
2E2A: D9 F8 03     CMP  $03F8,Y
2E2D: D0 4B        BNE  $2E7A
2E2F: B9 01 04     LDA  $0401,Y
2E32: D9 F9 03     CMP  $03F9,Y
2E35: D0 43        BNE  $2E7A
2E37: B9 03 04     LDA  $0403,Y
2E3A: 38           SEC  
2E3B: F9 FB 03     SBC  $03FB,Y
2E3E: C9 01        CMP  #$01
2E40: F0 05        BEQ  $2E47
2E42: 18           CLC  
2E43: 65 7E        ADC  $7E
2E45: D0 33        BNE  $2E7A
2E47: B9 02 04     LDA  $0402,Y
2E4A: C5 06        CMP  $06
2E4C: D0 2C        BNE  $2E7A
2E4E: A9 00        LDA  #$00
2E50: 59 00 04     EOR  $0400,Y
2E53: 59 01 04     EOR  $0401,Y
2E56: 59 02 04     EOR  $0402,Y
2E59: 59 03 04     EOR  $0403,Y
2E5C: 59 04 04     EOR  $0404,Y
2E5F: 99 05 04     STA  $0405,Y
2E62: D0 16        BNE  $2E7A
2E64: 98           TYA  
2E65: 4A           LSR  
2E66: 4A           LSR  
2E67: 4A           LSR  
2E68: C5 7E        CMP  $7E
2E6A: F0 59        BEQ  $2EC5
2E6C: 18           CLC  
2E6D: 69 01        ADC  #$01
2E6F: 0A           ASL  
2E70: 0A           ASL  
2E71: 0A           ASL  
2E72: A8           TAY  
2E73: D0 AF        BNE  $2E24
2E75: A9 0F        LDA  #$0F
2E77: 4C FC 07     JMP  $07FC
2E7A: A4 4B        LDY  $4B
2E7C: 88           DEY  
2E7D: F0 43        BEQ  $2EC2
2E7F: C8           INY  
2E80: 98           TYA  
2E81: 0A           ASL  
2E82: 0A           ASL  
2E83: 0A           ASL  
2E84: 85 30        STA  $30
2E86: A2 03        LDX  #$03
2E88: 86 31        STX  $31
2E8A: A5 30        LDA  $30
2E8C: 38           SEC  
2E8D: E9 08        SBC  #$08
2E8F: 85 30        STA  $30
2E91: F0 2F        BEQ  $2EC2
2E93: A2 08        LDX  #$08
2E95: A0 00        LDY  #$00
2E97: B9 00 03     LDA  $0300,Y
2E9A: D1 30        CMP  ($30),Y
2E9C: D0 EC        BNE  $2E8A
2E9E: C8           INY  
2E9F: CA           DEX  
2EA0: D0 F5        BNE  $2E97
2EA2: A5 4B        LDA  $4B
2EA4: 0A           ASL  
2EA5: 0A           ASL  
2EA6: 0A           ASL  
2EA7: 85 30        STA  $30
2EA9: A0 07        LDY  #$07
2EAB: B9 00 03     LDA  $0300,Y
2EAE: 91 30        STA  ($30),Y
2EB0: 88           DEY  
2EB1: 10 F8        BPL  $2EAB
2EB3: A0 00        LDY  #$00
2EB5: B9 08 03     LDA  $0308,Y
2EB8: 99 00 03     STA  $0300,Y
2EBB: C8           INY  
2EBC: C0 F8        CPY  #$F8
2EBE: D0 F5        BNE  $2EB5
2EC0: F0 B8        BEQ  $2E7A
2EC2: A9 00        LDA  #$00
2EC4: 2C A9 01     BIT  $01A9
2EC7: 4C FC 07     JMP  $07FC
2ECA: 85 0D        STA  $0D
2ECC: AD 00 18     LDA  $1800
2ECF: 4A           LSR  
2ED0: 90 FA        BCC  $2ECC
2ED2: A9 08        LDA  #$08
2ED4: 8D 00 18     STA  $1800
2ED7: AD 00 18     LDA  $1800
2EDA: 4A           LSR  
2EDB: B0 FA        BCS  $2ED7
2EDD: A2 03        LDX  #$03
2EDF: A9 00        LDA  #$00
2EE1: 06 0D        ASL  $0D
2EE3: 2A           ROL  
2EE4: 0A           ASL  
2EE5: 06 0D        ASL  $0D
2EE7: 2A           ROL  
2EE8: 0A           ASL  
2EE9: 8D 00 18     STA  $1800
2EEC: CA           DEX  
2EED: 10 F0        BPL  $2EDF
2EEF: A2 01        LDX  #$01
2EF1: CA           DEX  
2EF2: D0 FD        BNE  $2EF1
2EF4: EA           NOP  
2EF5: EA           NOP  
2EF6: A9 00        LDA  #$00
2EF8: 8D 00 18     STA  $1800
2EFB: 60           RTS  
2EFC: 85 02        STA  $02
2EFE: 60           RTS  
2EFF: 02           ???  
2F00: A5 22        LDA  $22
2F02: 4A           LSR  
2F03: 85 06        STA  $06
2F05: 20 4B F2     JSR  $F24B
2F08: E8           INX  
2F09: E8           INX  
2F0A: AD 00 1C     LDA  $1C00
2F0D: 29 9C        AND  #$9C
2F0F: 05 4B        ORA  $4B
2F11: 1D F5 01     ORA  $01F5,X
2F14: 8D 00 1C     STA  $1C00
2F17: 58           CLI  
2F18: 60           RTS  
2F19: 78           SEI  
2F1A: C6 22        DEC  $22
2F1C: AE 00 1C     LDX  $1C00
2F1F: CA           DEX  
2F20: 8A           TXA  
2F21: 29 03        AND  #$03
2F23: 85 4B        STA  $4B
2F25: 10 D9        BPL  $2F00
2F27: 78           SEI  
2F28: E6 22        INC  $22
2F2A: AE 00 1C     LDX  $1C00
2F2D: E8           INX  
2F2E: 8A           TXA  
2F2F: 29 03        AND  #$03
2F31: 85 4B        STA  $4B
2F33: 10 CB        BPL  $2F00
2F35: 00           BRK  
2F36: 00           BRK  
2F37: 00           BRK  
2F38: 20 40 60     JSR  $6040
2F3B: 00           BRK  
2F3C: 00           BRK  
2F3D: 00           BRK  
2F3E: 00           BRK  
2F3F: 00           BRK  
2F40: 4C 1D 03     JMP  $031D
2F43: E6 06        INC  $06
2F45: AE 00 1C     LDX  $1C00
2F48: E8           INX  
2F49: 8A           TXA  
2F4A: 29 03        AND  #$03
2F4C: 85 4B        STA  $4B
2F4E: AD 00 1C     LDA  $1C00
2F51: 29 FC        AND  #$FC
2F53: 05 4B        ORA  $4B
2F55: 8D 00 1C     STA  $1C00
2F58: 60           RTS  
2F59: 00           BRK  
2F5A: 20 40 60     JSR  $6040
2F5D: 78           SEI  
2F5E: A9 05        LDA  #$05
2F60: 85 31        STA  $31
2F62: A2 15        LDX  #$15
2F64: A9 00        LDA  #$00
2F66: 9D 00 07     STA  $0700,X
2F69: CA           DEX  
2F6A: 10 FA        BPL  $2F66
2F6C: A5 06        LDA  $06
2F6E: 4A           LSR  
2F6F: 20 4B F2     JSR  $F24B
2F72: 85 43        STA  $43
2F74: 85 4B        STA  $4B
2F76: AD 00 1C     LDA  $1C00
2F79: 29 9F        AND  #$9F
2F7B: 1D 19 03     ORA  $0319,X
2F7E: 8D 00 1C     STA  $1C00
2F81: AD 0C 1C     LDA  $1C0C
2F84: 09 02        ORA  #$02
2F86: 29 1F        AND  #$1F
2F88: 8D 0C 1C     STA  $1C0C
2F8B: 20 C6 03     JSR  $03C6
2F8E: 99 24 00     STA  $0024,Y
2F91: C8           INY  
2F92: 50 FE        BVC  $2F92
2F94: B8           CLV  
2F95: AD 01 1C     LDA  $1C01
2F98: 99 24 00     STA  $0024,Y
2F9B: C0 07        CPY  #$07
2F9D: D0 F2        BNE  $2F91
2F9F: 20 97 F4     JSR  $F497
2FA2: A6 19        LDX  $19
2FA4: E8           INX  
2FA5: E4 43        CPX  $43
2FA7: D0 02        BNE  $2FAB
2FA9: A2 00        LDX  #$00
2FAB: BD 00 07     LDA  $0700,X
2FAE: D0 DB        BNE  $2F8B
2FB0: 86 19        STX  $19
2FB2: FE 00 07     INC  $0700,X
2FB5: 8A           TXA  
2FB6: 45 16        EOR  $16
2FB8: 45 17        EOR  $17
2FBA: 45 18        EOR  $18
2FBC: 85 1A        STA  $1A
2FBE: 20 34 F9     JSR  $F934
2FC1: 20 C6 03     JSR  $03C6
2FC4: 20 BA 03     JSR  $03BA
2FC7: 50 FE        BVC  $2FC7
2FC9: B8           CLV  
2FCA: AD 01 1C     LDA  $1C01
2FCD: 99 00 05     STA  $0500,Y
2FD0: C8           INY  
2FD1: D0 F4        BNE  $2FC7
2FD3: A0 BA        LDY  #$BA
2FD5: 50 FE        BVC  $2FD5
2FD7: B8           CLV  
2FD8: AD 01 1C     LDA  $1C01
2FDB: 99 00 01     STA  $0100,Y
2FDE: C8           INY  
2FDF: D0 F4        BNE  $2FD5
2FE1: 20 E0 F8     JSR  $F8E0
2FE4: 20 04 04     JSR  $0404
2FE7: C6 4B        DEC  $4B
2FE9: A5 4B        LDA  $4B
2FEB: F0 03        BEQ  $2FF0
2FED: 4C 4B 03     JMP  $034B
2FF0: 20 D4 03     JSR  $03D4
2FF3: A9 80        LDA  #$80
2FF5: 20 D4 03     JSR  $03D4
2FF8: 58           CLI  
2FF9: 60           RTS  
2FFA: 2C 00 1C     BIT  $1C00
2FFD: 30 FB        BMI  $2FFA
2FFF: AD 01 1C     LDA  $1C01
3002: B8           CLV  
3003: A0 00        LDY  #$00
3005: 60           RTS  
3006: 20 BA 03     JSR  $03BA
3009: 50 FE        BVC  $3009
300B: B8           CLV  
300C: AD 01 1C     LDA  $1C01
300F: C9 52        CMP  #$52
3011: D0 F3        BNE  $3006
3013: 60           RTS  
3014: 85 08        STA  $08
3016: AD 00 18     LDA  $1800
3019: 4A           LSR  
301A: 90 FA        BCC  $3016
301C: A9 08        LDA  #$08
301E: 8D 00 18     STA  $1800
3021: AD 00 18     LDA  $1800
3024: 4A           LSR  
3025: B0 FA        BCS  $3021
3027: A2 03        LDX  #$03
3029: A9 00        LDA  #$00
302B: 06 08        ASL  $08
302D: 2A           ROL  
302E: 0A           ASL  
302F: 06 08        ASL  $08
3031: 2A           ROL  
3032: 0A           ASL  
3033: 8D 00 18     STA  $1800
3036: CA           DEX  
3037: 10 F0        BPL  $3029
3039: A2 01        LDX  #$01
303B: CA           DEX  
303C: D0 FD        BNE  $303B
303E: EA           NOP  
303F: EA           NOP  
3040: 8E 00 18     STX  $1800
3043: 60           RTS  
3044: A2 00        LDX  #$00
3046: BD 00 05     LDA  $0500,X
3049: D0 10        BNE  $305B
304B: E8           INX  
304C: D0 F8        BNE  $3046
304E: 20 D4 03     JSR  $03D4
3051: A5 19        LDA  $19
3053: 09 40        ORA  #$40
3055: 20 D4 03     JSR  $03D4
3058: 4C 54 04     JMP  $0454
305B: A2 01        LDX  #$01
305D: A4 18        LDY  $18
305F: 88           DEY  
3060: F0 02        BEQ  $3064
3062: A0 4B        LDY  #$4B
3064: CC 00 05     CPY  $0500
3067: D0 18        BNE  $3081
3069: BD 00 05     LDA  $0500,X
306C: C9 01        CMP  #$01
306E: D0 11        BNE  $3081
3070: E8           INX  
3071: D0 F6        BNE  $3069
3073: A5 38        LDA  $38
3075: C5 47        CMP  $47
3077: D0 08        BNE  $3081
3079: 20 E9 F5     JSR  $F5E9
307C: C5 3A        CMP  $3A
307E: D0 01        BNE  $3081
3080: 60           RTS  
3081: 20 D4 03     JSR  $03D4
3084: A5 19        LDA  $19
3086: 20 D4 03     JSR  $03D4
3089: A0 00        LDY  #$00
308B: B9 00 05     LDA  $0500,Y
308E: 20 D4 03     JSR  $03D4
3091: C8           INY  
3092: D0 F7        BNE  $308B
3094: A5 38        LDA  $38
3096: 20 D4 03     JSR  $03D4
3099: A5 3A        LDA  $3A
309B: 4C D4 03     JMP  $03D4
309E: FF           ???  
309F: FF           ???  
30A0: 4C 32 03     JMP  $0332
30A3: E6 22        INC  $22
30A5: AE 00 1C     LDX  $1C00
30A8: E8           INX  
30A9: 8A           TXA  
30AA: 29 03        AND  #$03
30AC: 85 4B        STA  $4B
30AE: AD 00 1C     LDA  $1C00
30B1: 29 FC        AND  #$FC
30B3: 05 4B        ORA  $4B
30B5: 8D 00 1C     STA  $1C00
30B8: A5 22        LDA  $22
30BA: 4A           LSR  
30BB: 20 4B F2     JSR  $F24B
30BE: E8           INX  
30BF: E8           INX  
30C0: AD 00 1C     LDA  $1C00
30C3: 29 9F        AND  #$9F
30C5: 1D 2C 03     ORA  $032C,X
30C8: 8D 00 1C     STA  $1C00
30CB: 60           RTS  
30CC: 00           BRK  
30CD: 00           BRK  
30CE: 00           BRK  
30CF: 20 40 60     JSR  $6040
30D2: 78           SEI  
30D3: AD 0C 1C     LDA  $1C0C
30D6: 29 1F        AND  #$1F
30D8: 09 C2        ORA  #$C2
30DA: 8D 0C 1C     STA  $1C0C
30DD: A9 FF        LDA  #$FF
30DF: 8D 03 1C     STA  $1C03
30E2: A9 55        LDA  #$55
30E4: 8D 01 1C     STA  $1C01
30E7: A2 48        LDX  #$48
30E9: A0 00        LDY  #$00
30EB: 50 FE        BVC  $30EB
30ED: 8D 01 1C     STA  $1C01
30F0: 88           DEY  
30F1: D0 F8        BNE  $30EB
30F3: CA           DEX  
30F4: D0 F5        BNE  $30EB
30F6: 50 FE        BVC  $30F6
30F8: B8           CLV  
30F9: 20 00 FE     JSR  $FE00
30FC: 58           CLI  
30FD: 60           RTS  
30FE: 00           BRK  
30FF: 00           BRK  
3100: 4C 06 03     JMP  $0306
3103: 4C 2E 04     JMP  $042E
3106: 78           SEI  
3107: A5 22        LDA  $22
3109: 4A           LSR  
310A: 85 51        STA  $51
310C: A5 51        LDA  $51
310E: C9 01        CMP  #$01
3110: D0 03        BNE  $3115
3112: A9 00        LDA  #$00
3114: 2C A9 4B     BIT  $4BA9
3117: 8D 00 07     STA  $0700
311A: A9 01        LDA  #$01
311C: AA           TAX  
311D: 9D 00 07     STA  $0700,X
3120: E8           INX  
3121: D0 FA        BNE  $311D
3123: A9 00        LDA  #$00
3125: 85 0D        STA  $0D
3127: A8           TAY  
3128: A9 08        LDA  #$08
312A: 99 00 05     STA  $0500,Y
312D: C8           INY  
312E: C8           INY  
312F: A5 0D        LDA  $0D
3131: 99 00 05     STA  $0500,Y
3134: C8           INY  
3135: A5 51        LDA  $51
3137: 99 00 05     STA  $0500,Y
313A: C8           INY  
313B: A5 17        LDA  $17
313D: 99 00 05     STA  $0500,Y
3140: C8           INY  
3141: A5 16        LDA  $16
3143: 99 00 05     STA  $0500,Y
3146: C8           INY  
3147: A9 0F        LDA  #$0F
3149: 99 00 05     STA  $0500,Y
314C: C8           INY  
314D: 99 00 05     STA  $0500,Y
3150: C8           INY  
3151: B9 FA 04     LDA  $04FA,Y
3154: 59 FB 04     EOR  $04FB,Y
3157: 59 FC 04     EOR  $04FC,Y
315A: 59 FD 04     EOR  $04FD,Y
315D: 99 F9 04     STA  $04F9,Y
3160: E6 0D        INC  $0D
3162: A5 0D        LDA  $0D
3164: C5 43        CMP  $43
3166: 90 C0        BCC  $3128
3168: 98           TYA  
3169: 48           PHA  
316A: A9 05        LDA  #$05
316C: 85 31        STA  $31
316E: 20 30 FE     JSR  $FE30
3171: 68           PLA  
3172: A8           TAY  
3173: 88           DEY  
3174: B9 00 05     LDA  $0500,Y
3177: 99 45 05     STA  $0545,Y
317A: 88           DEY  
317B: D0 F7        BNE  $3174
317D: AD 00 05     LDA  $0500
3180: 8D 45 05     STA  $0545
3183: 20 F5 FD     JSR  $FDF5
3186: A9 07        LDA  #$07
3188: 85 31        STA  $31
318A: 20 E9 F5     JSR  $F5E9
318D: 85 3A        STA  $3A
318F: 20 8F F7     JSR  $F78F
3192: A9 00        LDA  #$00
3194: 85 4B        STA  $4B
3196: AD 0C 1C     LDA  $1C0C
3199: 29 1F        AND  #$1F
319B: 09 C2        ORA  #$C2
319D: 8D 0C 1C     STA  $1C0C
31A0: A9 FF        LDA  #$FF
31A2: 8D 03 1C     STA  $1C03
31A5: A9 55        LDA  #$55
31A7: 8D 01 1C     STA  $1C01
31AA: A2 10        LDX  #$10
31AC: A0 00        LDY  #$00
31AE: 50 FE        BVC  $31AE
31B0: 88           DEY  
31B1: D0 FB        BNE  $31AE
31B3: CA           DEX  
31B4: D0 F8        BNE  $31AE
31B6: 50 FE        BVC  $31B6
31B8: B8           CLV  
31B9: A9 FF        LDA  #$FF
31BB: A2 05        LDX  #$05
31BD: 8D 01 1C     STA  $1C01
31C0: 50 FE        BVC  $31C0
31C2: B8           CLV  
31C3: CA           DEX  
31C4: D0 FA        BNE  $31C0
31C6: A2 0A        LDX  #$0A
31C8: A4 4B        LDY  $4B
31CA: 50 FE        BVC  $31CA
31CC: B8           CLV  
31CD: B9 00 05     LDA  $0500,Y
31D0: 8D 01 1C     STA  $1C01
31D3: C8           INY  
31D4: CA           DEX  
31D5: D0 F3        BNE  $31CA
31D7: A2 09        LDX  #$09
31D9: 50 FE        BVC  $31D9
31DB: B8           CLV  
31DC: A9 55        LDA  #$55
31DE: 8D 01 1C     STA  $1C01
31E1: CA           DEX  
31E2: D0 F5        BNE  $31D9
31E4: A9 FF        LDA  #$FF
31E6: A2 05        LDX  #$05
31E8: 50 FE        BVC  $31E8
31EA: B8           CLV  
31EB: 8D 01 1C     STA  $1C01
31EE: CA           DEX  
31EF: D0 F7        BNE  $31E8
31F1: A2 BB        LDX  #$BB
31F3: 50 FE        BVC  $31F3
31F5: B8           CLV  
31F6: BD 00 01     LDA  $0100,X
31F9: 8D 01 1C     STA  $1C01
31FC: E8           INX  
31FD: D0 F4        BNE  $31F3
31FF: 50 FE        BVC  $31FF
3201: B8           CLV  
3202: BD 00 07     LDA  $0700,X
3205: 8D 01 1C     STA  $1C01
3208: E8           INX  
3209: D0 F4        BNE  $31FF
320B: A2 05        LDX  #$05
320D: A9 55        LDA  #$55
320F: 50 FE        BVC  $320F
3211: B8           CLV  
3212: 8D 01 1C     STA  $1C01
3215: CA           DEX  
3216: D0 F7        BNE  $320F
3218: 18           CLC  
3219: A5 4B        LDA  $4B
321B: 69 0A        ADC  #$0A
321D: 85 4B        STA  $4B
321F: C6 0D        DEC  $0D
3221: F0 03        BEQ  $3226
3223: 4C B6 03     JMP  $03B6
3226: 50 FE        BVC  $3226
3228: B8           CLV  
3229: 20 00 FE     JSR  $FE00
322C: 58           CLI  
322D: 60           RTS  
322E: C6 22        DEC  $22
3230: AE 00 1C     LDX  $1C00
3233: CA           DEX  
3234: 8A           TXA  
3235: 29 03        AND  #$03
3237: 85 4B        STA  $4B
3239: AD 00 1C     LDA  $1C00
323C: 29 FC        AND  #$FC
323E: 05 4B        ORA  $4B
3240: 8D 00 1C     STA  $1C00
3243: A5 22        LDA  $22
3245: 4A           LSR  
3246: 20 4B F2     JSR  $F24B
3249: 85 43        STA  $43
324B: 8A           TXA  
324C: 0A           ASL  
324D: 0A           ASL  
324E: 0A           ASL  
324F: 0A           ASL  
3250: 0A           ASL  
3251: 85 44        STA  $44
3253: AD 00 1C     LDA  $1C00
3256: 29 9F        AND  #$9F
3258: 05 44        ORA  $44
325A: 8D 00 1C     STA  $1C00
325D: 60           RTS  
325E: 00           BRK  
325F: 00           BRK  
3260: 4C 56 04     JMP  $0456
3263: 4C C7 03     JMP  $03C7
3266: 78           SEI  
3267: AD 0C 1C     LDA  $1C0C
326A: 29 1F        AND  #$1F
326C: 09 C2        ORA  #$C2
326E: 8D 0C 1C     STA  $1C0C
3271: A9 FF        LDA  #$FF
3273: 8D 03 1C     STA  $1C03
3276: 20 1F FE     JSR  $FE1F
3279: 20 00 FE     JSR  $FE00
327C: 58           CLI  
327D: 60           RTS  
327E: A9 05        LDA  #$05
3280: 85 31        STA  $31
3282: 20 28 04     JSR  $0428
3285: A5 07        LDA  $07
3287: 10 01        BPL  $328A
3289: 60           RTS  
328A: 20 8F F7     JSR  $F78F
328D: A5 06        LDA  $06
328F: 4A           LSR  
3290: 85 18        STA  $18
3292: A5 07        LDA  $07
3294: 29 3F        AND  #$3F
3296: 85 19        STA  $19
3298: A5 12        LDA  $12
329A: 85 16        STA  $16
329C: A5 13        LDA  $13
329E: 85 17        STA  $17
32A0: 45 16        EOR  $16
32A2: 45 19        EOR  $19
32A4: 45 18        EOR  $18
32A6: 85 1A        STA  $1A
32A8: 20 34 F9     JSR  $F934
32AB: AD 0C 1C     LDA  $1C0C
32AE: 29 1F        AND  #$1F
32B0: 09 E2        ORA  #$E2
32B2: 8D 0C 1C     STA  $1C0C
32B5: 20 BB 03     JSR  $03BB
32B8: 50 FE        BVC  $32B8
32BA: B8           CLV  
32BB: AD 01 1C     LDA  $1C01
32BE: D9 24 00     CMP  $0024,Y
32C1: D0 F2        BNE  $32B5
32C3: C8           INY  
32C4: C0 08        CPY  #$08
32C6: D0 F0        BNE  $32B8
32C8: A2 09        LDX  #$09
32CA: 50 FE        BVC  $32CA
32CC: B8           CLV  
32CD: CA           DEX  
32CE: D0 FA        BNE  $32CA
32D0: A9 FF        LDA  #$FF
32D2: 8D 03 1C     STA  $1C03
32D5: AD 0C 1C     LDA  $1C0C
32D8: 29 1F        AND  #$1F
32DA: 09 C0        ORA  #$C0
32DC: 8D 0C 1C     STA  $1C0C
32DF: A9 FF        LDA  #$FF
32E1: A2 05        LDX  #$05
32E3: 8D 01 1C     STA  $1C01
32E6: B8           CLV  
32E7: 50 FE        BVC  $32E7
32E9: B8           CLV  
32EA: CA           DEX  
32EB: D0 FA        BNE  $32E7
32ED: A0 BB        LDY  #$BB
32EF: B9 00 01     LDA  $0100,Y
32F2: 50 FE        BVC  $32F2
32F4: B8           CLV  
32F5: 8D 01 1C     STA  $1C01
32F8: C8           INY  
32F9: D0 F4        BNE  $32EF
32FB: B9 00 05     LDA  $0500,Y
32FE: 50 FE        BVC  $32FE
3300: B8           CLV  
3301: 8D 01 1C     STA  $1C01
3304: C8           INY  
3305: D0 F4        BNE  $32FB
3307: 50 FE        BVC  $3307
3309: AD 0C 1C     LDA  $1C0C
330C: 29 1F        AND  #$1F
330E: 09 E2        ORA  #$E2
3310: 8D 0C 1C     STA  $1C0C
3313: A9 00        LDA  #$00
3315: 8D 03 1C     STA  $1C03
3318: 4C 22 03     JMP  $0322
331B: 2C 00 1C     BIT  $1C00
331E: 30 FB        BMI  $331B
3320: AD 01 1C     LDA  $1C01
3323: B8           CLV  
3324: A0 00        LDY  #$00
3326: 60           RTS  
3327: 78           SEI  
3328: E6 06        INC  $06
332A: AE 00 1C     LDX  $1C00
332D: E8           INX  
332E: 8A           TXA  
332F: 29 03        AND  #$03
3331: 85 4B        STA  $4B
3333: AD 00 1C     LDA  $1C00
3336: 29 FC        AND  #$FC
3338: 05 4B        ORA  $4B
333A: 8D 00 1C     STA  $1C00
333D: A5 06        LDA  $06
333F: 4A           LSR  
3340: 20 4B F2     JSR  $F24B
3343: E8           INX  
3344: E8           INX  
3345: AD 00 1C     LDA  $1C00
3348: 29 9F        AND  #$9F
334A: 1D F2 03     ORA  $03F2,X
334D: 8D 00 1C     STA  $1C00
3350: 58           CLI  
3351: 60           RTS  
3352: 00           BRK  
3353: 00           BRK  
3354: 00           BRK  
3355: 20 40 60     JSR  $6040
3358: AD 00 18     LDA  $1800
335B: 4A           LSR  
335C: 90 FA        BCC  $3358
335E: A9 08        LDA  #$08
3360: 8D 00 18     STA  $1800
3363: AD 00 18     LDA  $1800
3366: 4A           LSR  
3367: B0 FA        BCS  $3363
3369: A2 04        LDX  #$04
336B: CA           DEX  
336C: D0 FD        BNE  $336B
336E: 8E 00 18     STX  $1800
3371: A2 04        LDX  #$04
3373: AD 00 18     LDA  $1800
3376: 4A           LSR  
3377: 08           PHP  
3378: 4A           LSR  
3379: 4A           LSR  
337A: 66 08        ROR  $08
337C: 28           PLP  
337D: 66 08        ROR  $08
337F: CA           DEX  
3380: D0 F1        BNE  $3373
3382: 8E 00 18     STX  $1800
3385: A5 08        LDA  $08
3387: 60           RTS  
3388: 20 F8 03     JSR  $03F8
338B: 20 F8 03     JSR  $03F8
338E: 48           PHA  
338F: 20 F8 03     JSR  $03F8
3392: 85 47        STA  $47
3394: 20 F8 03     JSR  $03F8
3397: 85 3A        STA  $3A
3399: 68           PLA  
339A: 85 07        STA  $07
339C: 29 C0        AND  #$C0
339E: F0 0A        BEQ  $33AA
33A0: A9 00        LDA  #$00
33A2: A8           TAY  
33A3: 99 00 05     STA  $0500,Y
33A6: C8           INY  
33A7: D0 FA        BNE  $33A3
33A9: 60           RTS  
33AA: A0 00        LDY  #$00
33AC: 20 F8 03     JSR  $03F8
33AF: 99 00 05     STA  $0500,Y
33B2: C8           INY  
33B3: D0 F7        BNE  $33AC
33B5: 60           RTS  
33B6: 78           SEI  
33B7: 20 1E 03     JSR  $031E
33BA: 58           CLI  
33BB: 60           RTS  
33BC: FF           ???  
33BD: FF           ???  
33BE: FF           ???  
33BF: FF           ???  
33C0: 4C 3B 03     JMP  $033B
33C3: E6 22        INC  $22
33C5: AE 00 1C     LDX  $1C00
33C8: E8           INX  
33C9: 8A           TXA  
33CA: 29 03        AND  #$03
33CC: 85 4B        STA  $4B
33CE: AD 00 1C     LDA  $1C00
33D1: 29 FC        AND  #$FC
33D3: 05 4B        ORA  $4B
33D5: 8D 00 1C     STA  $1C00
33D8: A5 22        LDA  $22
33DA: 4A           LSR  
33DB: 20 4B F2     JSR  $F24B
33DE: E8           INX  
33DF: E8           INX  
33E0: AD 00 1C     LDA  $1C00
33E3: 29 9F        AND  #$9F
33E5: 1D 2C 03     ORA  $032C,X
33E8: 8D 00 1C     STA  $1C00
33EB: 60           RTS  
33EC: 00           BRK  
33ED: 00           BRK  
33EE: 00           BRK  
33EF: 20 40 60     JSR  $6040
33F2: AD 0C 1C     LDA  $1C0C
33F5: 09 02        ORA  #$02
33F7: 8D 0C 1C     STA  $1C0C
33FA: 60           RTS  
33FB: 78           SEI  
33FC: 20 32 03     JSR  $0332
33FF: 20 A3 FD     JSR  $FDA3
3402: 20 00 FE     JSR  $FE00
3405: A2 20        LDX  #$20
3407: CA           DEX  
3408: 10 FD        BPL  $3407
340A: A2 04        LDX  #$04
340C: A9 FF        LDA  #$FF
340E: 8D 05 18     STA  $1805
3411: 2C 05 18     BIT  $1805
3414: 10 08        BPL  $341E
3416: 2C 00 1C     BIT  $1C00
3419: 10 F6        BPL  $3411
341B: 4C 97 03     JMP  $0397
341E: CA           DEX  
341F: D0 EB        BNE  $340C
3421: AD 0C 1C     LDA  $1C0C
3424: 29 1F        AND  #$1F
3426: 09 C2        ORA  #$C2
3428: 8D 0C 1C     STA  $1C0C
342B: A9 FF        LDA  #$FF
342D: 8D 03 1C     STA  $1C03
3430: A9 55        LDA  #$55
3432: 20 B2 FD     JSR  $FDB2
3435: 20 00 FE     JSR  $FE00
3438: A2 20        LDX  #$20
343A: CA           DEX  
343B: 10 FD        BPL  $343A
343D: A2 04        LDX  #$04
343F: A9 FF        LDA  #$FF
3441: 8D 05 18     STA  $1805
3444: 2C 05 18     BIT  $1805
3447: 10 08        BPL  $3451
3449: 2C 00 1C     BIT  $1C00
344C: 30 F6        BMI  $3444
344E: 4C 97 03     JMP  $0397
3451: CA           DEX  
3452: D0 EB        BNE  $343F
3454: A9 00        LDA  #$00
3456: 2C A9 01     BIT  $01A9
3459: 85 00        STA  $00
345B: 58           CLI  
345C: 60           RTS  
345D: 00           BRK  
345E: 00           BRK  
345F: 00           BRK  
3460: A2 03        LDX  #$03
3462: A9 00        LDA  #$00
3464: 95 06        STA  $06,X
3466: CA           DEX  
3467: 10 FB        BPL  $3464
3469: 18           CLC  
346A: A2 00        LDX  #$00
346C: BD 00 07     LDA  $0700,X
346F: 20 3A 03     JSR  $033A
3472: 65 06        ADC  $06
3474: 85 06        STA  $06
3476: BD 01 07     LDA  $0701,X
3479: 20 3A 03     JSR  $033A
347C: 65 07        ADC  $07
347E: 85 07        STA  $07
3480: BD 02 07     LDA  $0702,X
3483: 20 3A 03     JSR  $033A
3486: 65 08        ADC  $08
3488: 85 08        STA  $08
348A: BD 03 07     LDA  $0703,X
348D: 20 3A 03     JSR  $033A
3490: 65 09        ADC  $09
3492: 85 09        STA  $09
3494: E8           INX  
3495: E8           INX  
3496: E8           INX  
3497: E8           INX  
3498: D0 D2        BNE  $346C
349A: A8           TAY  
349B: B9 00 07     LDA  $0700,Y
349E: 60           RTS  
349F: FF           ???  
34A0: 78           SEI  
34A1: AD 0C 1C     LDA  $1C0C
34A4: 09 02        ORA  #$02
34A6: 8D 0C 1C     STA  $1C0C
34A9: 20 5B 04     JSR  $045B
34AC: A2 07        LDX  #$07
34AE: 50 FE        BVC  $34AE
34B0: B8           CLV  
34B1: AD 01 1C     LDA  $1C01
34B4: DD 65 04     CMP  $0465,X
34B7: D0 F0        BNE  $34A9
34B9: CA           DEX  
34BA: D0 F2        BNE  $34AE
34BC: 20 50 04     JSR  $0450
34BF: 20 6D 04     JSR  $046D
34C2: 50 FE        BVC  $34C2
34C4: B8           CLV  
34C5: AD 01 1C     LDA  $1C01
34C8: 50 FE        BVC  $34C8
34CA: B8           CLV  
34CB: AD 01 1C     LDA  $1C01
34CE: 99 00 03     STA  $0300,Y
34D1: C8           INY  
34D2: 10 F4        BPL  $34C8
34D4: 20 50 04     JSR  $0450
34D7: 50 FE        BVC  $34D7
34D9: 2C 01 1C     BIT  $1C01
34DC: B8           CLV  
34DD: 88           DEY  
34DE: 88           DEY  
34DF: 50 FE        BVC  $34DF
34E1: B8           CLV  
34E2: AD 01 1C     LDA  $1C01
34E5: 99 00 03     STA  $0300,Y
34E8: C8           INY  
34E9: D0 F4        BNE  $34DF
34EB: 20 B8 04     JSR  $04B8
34EE: 58           CLI  
34EF: 60           RTS  
34F0: AD 00 1C     LDA  $1C00
34F3: 38           SEC  
34F4: E9 20        SBC  #$20
34F6: 09 08        ORA  #$08
34F8: 8D 00 1C     STA  $1C00
34FB: 2C 00 1C     BIT  $1C00
34FE: 30 FB        BMI  $34FB
3500: 2C 01 1C     BIT  $1C01
3503: B8           CLV  
3504: 60           RTS  
3505: 55 55        EOR  $55,X
3507: 55 4E        EOR  $4E,X
3509: 4D 25 D5     EOR  $D525
350C: 52           ???  
350D: A0 BB        LDY  #$BB
350F: 50 FE        BVC  $350F
3511: B8           CLV  
3512: AD 01 1C     LDA  $1C01
3515: 99 00 01     STA  $0100,Y
3518: C8           INY  
3519: D0 F4        BNE  $350F
351B: 50 FE        BVC  $351B
351D: B8           CLV  
351E: AD 01 1C     LDA  $1C01
3521: 99 00 03     STA  $0300,Y
3524: C8           INY  
3525: 4C 50 04     JMP  $0450
3528: 85 08        STA  $08
352A: AD 00 18     LDA  $1800
352D: 4A           LSR  
352E: 90 FA        BCC  $352A
3530: A9 08        LDA  #$08
3532: 8D 00 18     STA  $1800
3535: AD 00 18     LDA  $1800
3538: 4A           LSR  
3539: B0 FA        BCS  $3535
353B: A2 03        LDX  #$03
353D: A9 00        LDA  #$00
353F: 06 08        ASL  $08
3541: 2A           ROL  
3542: 0A           ASL  
3543: 06 08        ASL  $08
3545: 2A           ROL  
3546: 0A           ASL  
3547: 8D 00 18     STA  $1800
354A: CA           DEX  
354B: 10 F0        BPL  $353D
354D: A2 01        LDX  #$01
354F: CA           DEX  
3550: D0 FD        BNE  $354F
3552: EA           NOP  
3553: EA           NOP  
3554: 8E 00 18     STX  $1800
3557: 60           RTS  
3558: 20 88 04     JSR  $0488
355B: A0 BB        LDY  #$BB
355D: B9 00 01     LDA  $0100,Y
3560: 20 88 04     JSR  $0488
3563: C8           INY  
3564: D0 F7        BNE  $355D
3566: B9 00 03     LDA  $0300,Y
3569: 20 88 04     JSR  $0488
356C: C8           INY  
356D: D0 F7        BNE  $3566
356F: 60           RTS  
3570: 00           BRK  
3571: 00           BRK  
3572: 00           BRK  
3573: 00           BRK  
3574: 00           BRK  
3575: 00           BRK  
3576: 00           BRK  
3577: 00           BRK  
3578: 00           BRK  
3579: 00           BRK  
357A: 00           BRK  
357B: 00           BRK  
357C: 00           BRK  
357D: 00           BRK  
357E: 00           BRK  
357F: 00           BRK  
3580: 78           SEI  
3581: 20 3C 05     JSR  $053C
3584: AD 0C 1C     LDA  $1C0C
3587: 29 1F        AND  #$1F
3589: 09 C2        ORA  #$C2
358B: 8D 0C 1C     STA  $1C0C
358E: A9 FF        LDA  #$FF
3590: 8D 03 1C     STA  $1C03
3593: 8D 01 1C     STA  $1C01
3596: 20 1F FE     JSR  $FE1F
3599: 20 E1 04     JSR  $04E1
359C: AD 00 1C     LDA  $1C00
359F: 09 60        ORA  #$60
35A1: 8D 00 1C     STA  $1C00
35A4: A9 FF        LDA  #$FF
35A6: A2 05        LDX  #$05
35A8: 8D 01 1C     STA  $1C01
35AB: 50 FE        BVC  $35AB
35AD: B8           CLV  
35AE: CA           DEX  
35AF: D0 FA        BNE  $35AB
35B1: BD BE 04     LDA  $04BE,X
35B4: 8D 01 1C     STA  $1C01
35B7: 50 FE        BVC  $35B7
35B9: B8           CLV  
35BA: E8           INX  
35BB: E0 0F        CPX  #$0F
35BD: D0 F2        BNE  $35B1
35BF: 20 90 04     JSR  $0490
35C2: A2 BC        LDX  #$BC
35C4: BD 00 01     LDA  $0100,X
35C7: 8D 01 1C     STA  $1C01
35CA: 50 FE        BVC  $35CA
35CC: B8           CLV  
35CD: E8           INX  
35CE: D0 F4        BNE  $35C4
35D0: AD 00 03     LDA  $0300
35D3: 8D 01 1C     STA  $1C01
35D6: 50 FE        BVC  $35D6
35D8: B8           CLV  
35D9: 20 90 04     JSR  $0490
35DC: A0 01        LDY  #$01
35DE: B9 00 03     LDA  $0300,Y
35E1: 8D 01 1C     STA  $1C01
35E4: 50 FE        BVC  $35E4
35E6: B8           CLV  
35E7: C8           INY  
35E8: C0 7E        CPY  #$7E
35EA: 90 F2        BCC  $35DE
35EC: 20 90 04     JSR  $0490
35EF: B9 00 03     LDA  $0300,Y
35F2: 8D 01 1C     STA  $1C01
35F5: 50 FE        BVC  $35F5
35F7: B8           CLV  
35F8: C8           INY  
35F9: D0 F4        BNE  $35EF
35FB: A9 55        LDA  #$55
35FD: 8D 01 1C     STA  $1C01
3600: 50 FE        BVC  $3600
3602: B8           CLV  
3603: 20 00 FE     JSR  $FE00
3606: 58           CLI  
3607: AD 00 1C     LDA  $1C00
360A: 49 08        EOR  #$08
360C: 8D 00 1C     STA  $1C00
360F: 60           RTS  
3610: A9 55        LDA  #$55
3612: 8D 01 1C     STA  $1C01
3615: A2 0A        LDX  #$0A
3617: 50 FE        BVC  $3617
3619: B8           CLV  
361A: CA           DEX  
361B: D0 FA        BNE  $3617
361D: AD 00 1C     LDA  $1C00
3620: 38           SEC  
3621: E9 20        SBC  #$20
3623: 09 08        ORA  #$08
3625: 8D 00 1C     STA  $1C00
3628: A2 05        LDX  #$05
362A: A9 FF        LDA  #$FF
362C: 8D 01 1C     STA  $1C01
362F: 50 FE        BVC  $362F
3631: B8           CLV  
3632: CA           DEX  
3633: D0 FA        BNE  $362F
3635: A9 55        LDA  #$55
3637: 8D 01 1C     STA  $1C01
363A: 50 FE        BVC  $363A
363C: B8           CLV  
363D: 60           RTS  
363E: 52           ???  
363F: D5 25        CMP  $25,X
3641: 4D 4E 55     EOR  $554E
3644: 55 55        EOR  $55,X
3646: 55 55        EOR  $55,X
3648: 55 55        EOR  $55,X
364A: 55 55        EOR  $55,X
364C: 55 55        EOR  $55,X
364E: FF           ???  
364F: FF           ???  
3650: FF           ???  
3651: FF           ???  
3652: FF           ???  
3653: FF           ???  
3654: 52           ???  
3655: 56 A5        LSR  $A5,X
3657: 29 55        AND  #$55
3659: 7C           ???  
365A: 9D D5 29     STA  $29D5,X
365D: 4A           LSR  
365E: 55 55        EOR  $55,X
3660: 55 A9        EOR  $A9,X
3662: FF           ???  
3663: 85 4B        STA  $4B
3665: A0 20        LDY  #$20
3667: A2 00        LDX  #$00
3669: AD 00 1C     LDA  $1C00
366C: 38           SEC  
366D: E9 20        SBC  #$20
366F: 8D 00 1C     STA  $1C00
3672: BD CE 04     LDA  $04CE,X
3675: 8D 01 1C     STA  $1C01
3678: 50 FE        BVC  $3678
367A: B8           CLV  
367B: E8           INX  
367C: E0 10        CPX  #$10
367E: D0 F2        BNE  $3672
3680: A2 00        LDX  #$00
3682: 50 FE        BVC  $3682
3684: B8           CLV  
3685: CA           DEX  
3686: D0 FA        BNE  $3682
3688: 88           DEY  
3689: D0 DC        BNE  $3667
368B: 60           RTS  
368C: AD 00 18     LDA  $1800
368F: 4A           LSR  
3690: 90 FA        BCC  $368C
3692: A9 08        LDA  #$08
3694: 8D 00 18     STA  $1800
3697: AD 00 18     LDA  $1800
369A: 4A           LSR  
369B: B0 FA        BCS  $3697
369D: A2 04        LDX  #$04
369F: CA           DEX  
36A0: D0 FD        BNE  $369F
36A2: 8E 00 18     STX  $1800
36A5: A2 04        LDX  #$04
36A7: AD 00 18     LDA  $1800
36AA: 4A           LSR  
36AB: 08           PHP  
36AC: 4A           LSR  
36AD: 4A           LSR  
36AE: 66 08        ROR  $08
36B0: 28           PLP  
36B1: 66 08        ROR  $08
36B3: CA           DEX  
36B4: D0 F1        BNE  $36A7
36B6: 8E 00 18     STX  $1800
36B9: A5 08        LDA  $08
36BB: 60           RTS  
36BC: 20 0C 05     JSR  $050C
36BF: A0 BB        LDY  #$BB
36C1: 20 0C 05     JSR  $050C
36C4: 99 00 01     STA  $0100,Y
36C7: C8           INY  
36C8: D0 F7        BNE  $36C1
36CA: 20 0C 05     JSR  $050C
36CD: 99 00 03     STA  $0300,Y
36D0: C8           INY  
36D1: D0 F7        BNE  $36CA
36D3: 60           RTS  
36D4: 00           BRK  
36D5: 00           BRK  
36D6: 00           BRK  
36D7: 00           BRK  
36D8: 00           BRK  
36D9: 00           BRK  
36DA: 00           BRK  
36DB: 00           BRK  
36DC: 00           BRK  
36DD: 00           BRK  
36DE: 00           BRK  
36DF: 00           BRK  
36E0: 78           SEI  
36E1: A0 00        LDY  #$00
36E3: 84 08        STY  $08
36E5: B9 DB 06     LDA  $06DB,Y
36E8: 99 BB 01     STA  $01BB,Y
36EB: C8           INY  
36EC: C0 30        CPY  #$30
36EE: D0 F5        BNE  $36E5
36F0: AD 0C 1C     LDA  $1C0C
36F3: 09 E2        ORA  #$E2
36F5: 8D 0C 1C     STA  $1C0C
36F8: 4C 0B 07     JMP  $070B
36FB: 85 25        STA  $25
36FD: AD 00 18     LDA  $1800
3700: 4A           LSR  
3701: 90 FA        BCC  $36FD
3703: A9 08        LDA  #$08
3705: 8D 00 18     STA  $1800
3708: AD 00 18     LDA  $1800
370B: 4A           LSR  
370C: B0 FA        BCS  $3708
370E: A2 03        LDX  #$03
3710: A9 00        LDA  #$00
3712: 06 25        ASL  $25
3714: 2A           ROL  
3715: 0A           ASL  
3716: 06 25        ASL  $25
3718: 2A           ROL  
3719: 0A           ASL  
371A: 8D 00 18     STA  $1800
371D: CA           DEX  
371E: 10 F0        BPL  $3710
3720: A2 01        LDX  #$01
3722: CA           DEX  
3723: D0 FD        BNE  $3722
3725: EA           NOP  
3726: EA           NOP  
3727: 8E 00 18     STX  $1800
372A: 60           RTS  
372B: A6 08        LDX  $08
372D: E8           INX  
372E: 8A           TXA  
372F: 0A           ASL  
3730: 0A           ASL  
3731: 0A           ASL  
3732: 85 09        STA  $09
3734: A0 00        LDY  #$00
3736: 2C 00 1C     BIT  $1C00
3739: 30 FB        BMI  $3736
373B: A2 08        LDX  #$08
373D: AD 01 1C     LDA  $1C01
3740: 98           TYA  
3741: 29 F8        AND  #$F8
3743: A8           TAY  
3744: B8           CLV  
3745: 50 FE        BVC  $3745
3747: B8           CLV  
3748: AD 01 1C     LDA  $1C01
374B: D9 00 03     CMP  $0300,Y
374E: D0 E6        BNE  $3736
3750: C8           INY  
3751: CA           DEX  
3752: D0 F1        BNE  $3745
3754: C4 09        CPY  $09
3756: D0 DE        BNE  $3736
3758: 50 FE        BVC  $3758
375A: B8           CLV  
375B: AD 01 1C     LDA  $1C01
375E: 8D 00 04     STA  $0400
3761: A0 01        LDY  #$01
3763: AE 00 1C     LDX  $1C00
3766: 10 38        BPL  $37A0
3768: 50 F9        BVC  $3763
376A: B8           CLV  
376B: AD 01 1C     LDA  $1C01
376E: 99 00 04     STA  $0400,Y
3771: C8           INY  
3772: D0 EF        BNE  $3763
3774: AE 00 1C     LDX  $1C00
3777: 10 3B        BPL  $37B4
3779: 50 F9        BVC  $3774
377B: B8           CLV  
377C: AD 01 1C     LDA  $1C01
377F: 99 00 05     STA  $0500,Y
3782: C8           INY  
3783: D0 EF        BNE  $3774
3785: AE 00 1C     LDX  $1C00
3788: 10 3E        BPL  $37C8
378A: 50 F9        BVC  $3785
378C: B8           CLV  
378D: AD 01 1C     LDA  $1C01
3790: 99 00 06     STA  $0600,Y
3793: C8           INY  
3794: D0 EF        BNE  $3785
3796: A5 08        LDA  $08
3798: E6 08        INC  $08
379A: C5 0A        CMP  $0A
379C: D0 3E        BNE  $37DC
379E: 58           CLI  
379F: 60           RTS  
37A0: AD 01 1C     LDA  $1C01
37A3: B8           CLV  
37A4: A9 00        LDA  #$00
37A6: 99 00 04     STA  $0400,Y
37A9: C8           INY  
37AA: F0 14        BEQ  $37C0
37AC: 50 FE        BVC  $37AC
37AE: B8           CLV  
37AF: AD 01 1C     LDA  $1C01
37B2: D0 BA        BNE  $376E
37B4: AD 01 1C     LDA  $1C01
37B7: B8           CLV  
37B8: A9 00        LDA  #$00
37BA: 99 00 05     STA  $0500,Y
37BD: C8           INY  
37BE: F0 14        BEQ  $37D4
37C0: 50 FE        BVC  $37C0
37C2: B8           CLV  
37C3: AD 01 1C     LDA  $1C01
37C6: D0 B7        BNE  $377F
37C8: AD 01 1C     LDA  $1C01
37CB: B8           CLV  
37CC: A9 00        LDA  #$00
37CE: 99 00 06     STA  $0600,Y
37D1: C8           INY  
37D2: F0 C2        BEQ  $3796
37D4: 50 FE        BVC  $37D4
37D6: B8           CLV  
37D7: AD 01 1C     LDA  $1C01
37DA: D0 B4        BNE  $3790
37DC: A0 00        LDY  #$00
37DE: 20 BB 01     JSR  $01BB
37E1: B9 00 04     LDA  $0400,Y
37E4: 20 BB 01     JSR  $01BB
37E7: C8           INY  
37E8: D0 F7        BNE  $37E1
37EA: B9 00 05     LDA  $0500,Y
37ED: 20 BB 01     JSR  $01BB
37F0: C8           INY  
37F1: D0 F7        BNE  $37EA
37F3: B9 00 06     LDA  $0600,Y
37F6: 20 BB 01     JSR  $01BB
37F9: C8           INY  
37FA: D0 F7        BNE  $37F3
37FC: 4C 0B 07     JMP  $070B
37FF: 00           BRK  
3800: A9 00        LDA  #$00
3802: 85 08        STA  $08
3804: EA           NOP  
3805: EA           NOP  
3806: EA           NOP  
3807: EA           NOP  
3808: 78           SEI  
3809: AD 0C 1C     LDA  $1C0C
380C: 29 1F        AND  #$1F
380E: 09 C2        ORA  #$C2
3810: 8D 0C 1C     STA  $1C0C
3813: 20 0E FE     JSR  $FE0E
3816: 20 00 FE     JSR  $FE00
3819: A0 00        LDY  #$00
381B: B9 D8 06     LDA  $06D8,Y
381E: 99 BB 01     STA  $01BB,Y
3821: C8           INY  
3822: C0 4E        CPY  #$4E
3824: D0 F5        BNE  $381B
3826: F0 30        BEQ  $3858
3828: AD 00 18     LDA  $1800
382B: 4A           LSR  
382C: 90 FA        BCC  $3828
382E: A9 08        LDA  #$08
3830: 8D 00 18     STA  $1800
3833: AD 00 18     LDA  $1800
3836: 4A           LSR  
3837: B0 FA        BCS  $3833
3839: A2 04        LDX  #$04
383B: CA           DEX  
383C: D0 FD        BNE  $383B
383E: 8E 00 18     STX  $1800
3841: A2 04        LDX  #$04
3843: AD 00 18     LDA  $1800
3846: 4A           LSR  
3847: 08           PHP  
3848: 4A           LSR  
3849: 4A           LSR  
384A: 66 25        ROR  $25
384C: 28           PLP  
384D: 66 25        ROR  $25
384F: CA           DEX  
3850: D0 F1        BNE  $3843
3852: 8E 00 18     STX  $1800
3855: A5 25        LDA  $25
3857: 60           RTS  
3858: A0 00        LDY  #$00
385A: A9 04        LDA  #$04
385C: 8D 17 07     STA  $0717
385F: 20 BB 01     JSR  $01BB
3862: 20 BB 01     JSR  $01BB
3865: 99 00 04     STA  $0400,Y
3868: F0 08        BEQ  $3872
386A: C8           INY  
386B: D0 F5        BNE  $3862
386D: EE 17 07     INC  $0717
3870: D0 F0        BNE  $3862
3872: 20 BB 01     JSR  $01BB
3875: 85 0B        STA  $0B
3877: 20 BB 01     JSR  $01BB
387A: 85 0C        STA  $0C
387C: 20 BB 01     JSR  $01BB
387F: 85 09        STA  $09
3881: D0 1C        BNE  $389F
3883: A9 FF        LDA  #$FF
3885: 8D 03 1C     STA  $1C03
3888: 8D 01 1C     STA  $1C01
388B: AD 0C 1C     LDA  $1C0C
388E: 29 1F        AND  #$1F
3890: 09 C2        ORA  #$C2
3892: 8D 0C 1C     STA  $1C0C
3895: A2 06        LDX  #$06
3897: 50 FE        BVC  $3897
3899: B8           CLV  
389A: CA           DEX  
389B: D0 FA        BNE  $3897
389D: F0 4E        BEQ  $38ED
389F: 2C 00 1C     BIT  $1C00
38A2: 30 FB        BMI  $389F
38A4: AD 01 1C     LDA  $1C01
38A7: B8           CLV  
38A8: A2 08        LDX  #$08
38AA: A0 00        LDY  #$00
38AC: B9 00 03     LDA  $0300,Y
38AF: 50 FE        BVC  $38AF
38B1: B8           CLV  
38B2: 4D 01 1C     EOR  $1C01
38B5: D0 E8        BNE  $389F
38B7: C8           INY  
38B8: CA           DEX  
38B9: D0 F1        BNE  $38AC
38BB: A6 09        LDX  $09
38BD: F0 1C        BEQ  $38DB
38BF: CA           DEX  
38C0: 2C 00 1C     BIT  $1C00
38C3: 10 FB        BPL  $38C0
38C5: 2C 00 1C     BIT  $1C00
38C8: 30 FB        BMI  $38C5
38CA: CA           DEX  
38CB: D0 F3        BNE  $38C0
38CD: 50 FE        BVC  $38CD
38CF: AD 01 1C     LDA  $1C01
38D2: B8           CLV  
38D3: C6 0B        DEC  $0B
38D5: D0 F6        BNE  $38CD
38D7: C6 0C        DEC  $0C
38D9: 10 F2        BPL  $38CD
38DB: A9 FF        LDA  #$FF
38DD: 8D 03 1C     STA  $1C03
38E0: 8D 01 1C     STA  $1C01
38E3: AD 0C 1C     LDA  $1C0C
38E6: 29 1F        AND  #$1F
38E8: 09 C2        ORA  #$C2
38EA: 8D 0C 1C     STA  $1C0C
38ED: A5 08        LDA  $08
38EF: 0A           ASL  
38F0: 0A           ASL  
38F1: 0A           ASL  
38F2: A8           TAY  
38F3: A2 05        LDX  #$05
38F5: 50 FE        BVC  $38F5
38F7: B8           CLV  
38F8: CA           DEX  
38F9: D0 FA        BNE  $38F5
38FB: A2 08        LDX  #$08
38FD: B9 00 03     LDA  $0300,Y
3900: 8D 01 1C     STA  $1C01
3903: 50 FE        BVC  $3903
3905: B8           CLV  
3906: C8           INY  
3907: CA           DEX  
3908: D0 F3        BNE  $38FD
390A: F0 02        BEQ  $390E
390C: 50 FE        BVC  $390C
390E: BD 00 04     LDA  $0400,X
3911: B8           CLV  
3912: F0 22        BEQ  $3936
3914: 8D 01 1C     STA  $1C01
3917: E8           INX  
3918: D0 F2        BNE  $390C
391A: 50 FE        BVC  $391A
391C: BD 00 05     LDA  $0500,X
391F: B8           CLV  
3920: F0 14        BEQ  $3936
3922: 8D 01 1C     STA  $1C01
3925: E8           INX  
3926: D0 F2        BNE  $391A
3928: 50 FE        BVC  $3928
392A: BD 00 06     LDA  $0600,X
392D: B8           CLV  
392E: F0 06        BEQ  $3936
3930: 8D 01 1C     STA  $1C01
3933: E8           INX  
3934: D0 F2        BNE  $3928
3936: 20 00 FE     JSR  $FE00
3939: E6 08        INC  $08
393B: A5 08        LDA  $08
393D: C5 0A        CMP  $0A
393F: F0 03        BEQ  $3944
3941: 4C 08 07     JMP  $0708
3944: 58           CLI  
3945: 60           RTS  
3946: 00           BRK  
3947: 00           BRK  
3948: 00           BRK  
3949: 00           BRK  
394A: 00           BRK  
394B: 00           BRK  
394C: 00           BRK  
394D: 00           BRK  
394E: 00           BRK  
394F: 00           BRK  
3950: 00           BRK  
3951: 00           BRK  
3952: 00           BRK  
3953: 00           BRK  
3954: 00           BRK  
3955: 00           BRK  
3956: 00           BRK  
3957: 00           BRK  
3958: 00           BRK  
3959: 00           BRK  
395A: 00           BRK  
395B: 00           BRK  
395C: 00           BRK  
395D: 00           BRK  
395E: 00           BRK  
395F: 00           BRK  
3960: A0 30        LDY  #$30
3962: B9 90 39     LDA  $3990,Y
3965: 99 F0 07     STA  $07F0,Y
3968: 88           DEY  
3969: 10 F7        BPL  $3962
396B: A0 00        LDY  #$00
396D: A9 00        LDA  #$00
396F: 99 00 3A     STA  $3A00,Y
3972: 88           DEY  
3973: D0 F8        BNE  $396D
3975: EE 71 39     INC  $3971
3978: AD 71 39     LDA  $3971
397B: C9 A1        CMP  #$A1
397D: D0 EC        BNE  $396B
397F: A0 0D        LDY  #$0D
3981: B9 C4 39     LDA  $39C4,Y
3984: 99 00 3C     STA  $3C00,Y
3987: 88           DEY  
3988: 10 F7        BPL  $3981
398A: 4C 00 09     JMP  $0900
398D: EA           NOP  
398E: EA           NOP  
398F: EA           NOP  
3990: 01 01        ORA  ($01,X)
3992: 01 01        ORA  ($01,X)
3994: 01 01        ORA  ($01,X)
3996: 01 01        ORA  ($01,X)
3998: 08           PHP  
3999: 00           BRK  
399A: 00           BRK  
399B: 00           BRK  
399C: 01 01        ORA  ($01,X)
399E: 01 01        ORA  ($01,X)
39A0: 85 56        STA  $56
39A2: 20 0F BC     JSR  $BC0F
39A5: A5 61        LDA  $61
39A7: C9 88        CMP  #$88
39A9: 90 03        BCC  $39AE
39AB: 20 D4 BA     JSR  $BAD4
39AE: 20 CC BC     JSR  $BCCC
39B1: A5 07        LDA  $07
39B3: 18           CLC  
39B4: 69 81        ADC  #$81
39B6: F0 F3        BEQ  $39AB
39B8: 38           SEC  
39B9: E9 01        SBC  #$01
39BB: 48           PHA  
39BC: A2 05        LDX  #$05
39BE: B5 69        LDA  $69,X
39C0: B4 61        LDY  $61,X
39C2: 95 2A        STA  $2A,X
39C4: 37           ???  
39C5: AC 8F C2     LDY  $C28F
39C8: D0 B9        BNE  $3983
39CA: 2C 74 54     BIT  $5474
39CD: 56 BF        LSR  $BF,X
39CF: B4 00        LDY  $00,X
39D1: 00           BRK  
39D2: 00           BRK  
39D3: 00           BRK  
39D4: 00           BRK  
39D5: 00           BRK  
39D6: 00           BRK  
39D7: 00           BRK  
39D8: 00           BRK  
39D9: 00           BRK  