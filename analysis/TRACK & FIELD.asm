0801: 25 08        AND  $08
0803: 0A           ASL  
0804: 00           BRK  
0805: 9E           ???  
0806: 32           ???  
0807: 30 38        BMI  $0841
0809: 37           ???  
080A: 20 20 20     JSR  $2020
080D: 20 20 54     JSR  $5420
0810: 52           ???  
0811: 41 43        EOR  ($43,X)
0813: 4B           ???  
0814: 20 26 20     JSR  $2026
0817: 46 49        LSR  $49
0819: 45 4C        EOR  $4C
081B: 44           ???  
081C: 20 20 20     JSR  $2020
081F: 20 20 37     JSR  $3720
0822: 55 50        EOR  $50,X
0824: 00           BRK  
0825: 00           BRK  
0826: 00           BRK  
0827: A2 00        LDX  #$00
0829: BD 38 08     LDA  $0838,X
082C: 9D 00 01     STA  $0100,X
082F: E8           INX  
0830: D0 F7        BNE  $0829
0832: A2 FF        LDX  #$FF
0834: 9A           TXS  
0835: 4C 00 01     JMP  $0100
0838: 78           SEI  
0839: A9 34        LDA  #$34
083B: 85 01        STA  $01
083D: A0 00        LDY  #$00
083F: A9 E9        LDA  #$E9
0841: 85 AE        STA  $AE
0843: A9 0B        LDA  #$0B
0845: 85 AF        STA  $AF
0847: A9 00        LDA  #$00
0849: 85 AC        STA  $AC
084B: 85 AD        STA  $AD
084D: A5 AC        LDA  $AC
084F: D0 02        BNE  $0853
0851: C6 AD        DEC  $AD
0853: C6 AC        DEC  $AC
0855: A5 AE        LDA  $AE
0857: D0 02        BNE  $085B
0859: C6 AF        DEC  $AF
085B: C6 AE        DEC  $AE
085D: B1 AE        LDA  ($AE),Y
085F: 91 AC        STA  ($AC),Y
0861: A5 AE        LDA  $AE
0863: C9 BE        CMP  #$BE
0865: D0 E6        BNE  $084D
0867: A5 AF        LDA  $AF
0869: C9 08        CMP  #$08
086B: D0 E0        BNE  $084D
086D: A9 CE        LDA  #$CE
086F: 85 AE        STA  $AE
0871: A9 CC        LDA  #$CC
0873: 85 AF        STA  $AF
0875: B1 AC        LDA  ($AC),Y
0877: C9 BF        CMP  #$BF
0879: D0 12        BNE  $088D
087B: 20 78 01     JSR  $0178
087E: B1 AC        LDA  ($AC),Y
0880: AA           TAX  
0881: A9 00        LDA  #$00
0883: 91 AE        STA  ($AE),Y
0885: 20 7F 01     JSR  $017F
0888: CA           DEX  
0889: D0 F8        BNE  $0883
088B: F0 16        BEQ  $08A3
088D: C9 CF        CMP  #$CF
088F: D0 0D        BNE  $089E
0891: 20 78 01     JSR  $0178
0894: B1 AC        LDA  ($AC),Y
0896: AA           TAX  
0897: 20 78 01     JSR  $0178
089A: B1 AC        LDA  ($AC),Y
089C: D0 E5        BNE  $0883
089E: 91 AE        STA  ($AE),Y
08A0: 20 7F 01     JSR  $017F
08A3: 20 78 01     JSR  $0178
08A6: D0 CD        BNE  $0875
08A8: A9 37        LDA  #$37
08AA: 85 01        STA  $01
08AC: 58           CLI  
08AD: 4C CE CC     JMP  $CCCE
08B0: E6 AC        INC  $AC
08B2: D0 02        BNE  $08B6
08B4: E6 AD        INC  $AD
08B6: 60           RTS  
08B7: E6 AE        INC  $AE
08B9: D0 02        BNE  $08BD
08BB: E6 AF        INC  $AF
08BD: 60           RTS  
08BE: A9 37        LDA  #$37
08C0: 85 01        STA  $01
08C2: 58           CLI  
08C3: A2 00        LDX  #$00
08C5: BD 80 CE     LDA  $CE80,X
08C8: 9D 00 09     STA  $0900,X
08CB: E0 80        CPX  #$80
08CD: B0 06        BCS  $08D5
08CF: BD 80 CF     LDA  $CF80,X
08D2: 01 CF        ORA  ($CF,X)
08D4: 9D 00 0A     STA  $0A00,X
08D7: E8           INX  
08D8: D0 ED        BNE  $08C7
08DA: 20 44 E5     JSR  $E544
08DD: A2 07        LDX  #$07
08DF: BD 78 CE     LDA  $CE78,X
08E2: 9D F8 07     STA  $07F8,X
08E5: CA           DEX  
08E6: 10 F7        BPL  $08DF
08E8: A2 10        LDX  #$10
08EA: BD 67 CE     LDA  $CE67,X
08ED: 9D 00 D0     STA  $D000,X
08F0: CA           DEX  
08F1: 10 F7        BPL  $08EA
08F3: A9 FF        LDA  #$FF
08F5: 8D 1D D0     STA  $D01D
08F8: 8D 17 D0     STA  $D017
08FB: A9 0C        LDA  #$0C
08FD: 8D 20 D0     STA  $D020
0900: 8D 21 D0     STA  $D021
0903: A9 09        LDA  #$09
0905: A2 08        LDX  #$08
0907: 9D 27 D0     STA  $D027,X
090A: CA           DEX  
090B: 10 FA        BPL  $0907
090D: 20 EC CD     JSR  $CDEC
0910: A2 E0        LDX  #$E0
0912: 8E 4D CE     STX  $CE4D
0915: A2 07        LDX  #$07
0917: 38           SEC  
0918: 2E 15 D0     ROL  $D015
091B: 20 31 CE     JSR  $CE31
091E: CA           DEX  
091F: 10 F6        BPL  $0917
0921: A9 90        LDA  #$90
0923: 8D 07 CE     STA  $CE07
0926: A9 12        LDA  #$12
0928: 8D 05 DC     STA  $DC05
092B: A2 40        LDX  #$40
092D: 8E 4D CE     STX  $CE4D
0930: CE 04 CE     DEC  $CE04
0933: EE 07 CE     INC  $CE07
0936: 20 31 CE     JSR  $CE31
0939: AD 07 CE     LDA  $CE07
093C: C9 D0        CMP  #$D0
093E: D0 F0        BNE  $0930
0940: A9 20        LDA  #$20
0942: 8D 4D CE     STA  $CE4D
0945: 18           CLC  
0946: A2 0B        LDX  #$0B
0948: A0 10        LDY  #$10
094A: 20 F0 FF     JSR  $FFF0
094D: A2 00        LDX  #$00
094F: BD 5E CE     LDA  $CE5E,X
0952: 20 D2 FF     JSR  $FFD2
0955: 20 31 CE     JSR  $CE31
0958: E8           INX  
0959: E0 09        CPX  #$09
095B: D0 F2        BNE  $094F
095D: 18           CLC  
095E: A2 0D        LDX  #$0D
0960: A0 0A        LDY  #$0A
0962: 20 F0 FF     JSR  $FFF0
0965: A2 00        LDX  #$00
0967: BD 0B 08     LDA  $080B,X
096A: 20 D2 FF     JSR  $FFD2
096D: 20 31 CE     JSR  $CE31
0970: E8           INX  
0971: E0 14        CPX  #$14
0973: D0 F2        BNE  $0967
0975: 20 31 CE     JSR  $CE31
0978: A5 C6        LDA  $C6
097A: EA           NOP  
097B: F0 F8        BEQ  $0975
097D: 78           SEI  
097E: A9 31        LDA  #$31
0980: 8D 14 03     STA  $0314
0983: A9 EA        LDA  #$EA
0985: 8D 15 03     STA  $0315
0988: 58           CLI  
0989: 20 81 FF     JSR  $FF81
098C: A9 AD        LDA  #$AD
098E: 8D 44 08     STA  $0844
0991: A9 E4        LDA  #$E4
0993: 8D 40 08     STA  $0840
0996: A9 0B        LDA  #$0B
0998: 8D 6A 08     STA  $086A
099B: A9 E9        LDA  #$E9
099D: 8D 64 08     STA  $0864
09A0: A9 09        LDA  #$09
09A2: 8D 72 08     STA  $0872
09A5: A9 00        LDA  #$00
09A7: 8D 6E 08     STA  $086E
09AA: A9 70        LDA  #$70
09AC: 8D AF 08     STA  $08AF
09AF: A9 00        LDA  #$00
09B1: 8D AE 08     STA  $08AE
09B4: A2 00        LDX  #$00
09B6: 8E 20 D0     STX  $D020
09B9: 8E 21 D0     STX  $D021
09BC: A9 01        LDA  #$01
09BE: 9D 00 D8     STA  $D800,X
09C1: 9D 00 D9     STA  $D900,X
09C4: 9D 00 DA     STA  $DA00,X
09C7: 9D 00 DB     STA  $DB00,X
09CA: A9 D0        LDA  #$D0
09CC: 9D 00 04     STA  $0400,X
09CF: 9D 00 05     STA  $0500,X
09D2: 9D 00 06     STA  $0600,X
09D5: 9D 00 07     STA  $0700,X
09D8: E8           INX  
09D9: D0 E1        BNE  $09BC
09DB: 4C 27 08     JMP  $0827
09DE: 78           SEI  
09DF: A9 FE        LDA  #$FE
09E1: 8D 14 03     STA  $0314
09E4: A9 CD        LDA  #$CD
09E6: 8D 15 03     STA  $0315
09E9: A9 80        LDA  #$80
09EB: 8D 05 DC     STA  $DC05
09EE: 58           CLI  
09EF: 60           RTS  
09F0: AD 12 D0     LDA  $D012
09F3: 30 03        BMI  $09F8
09F5: A9 74        LDA  #$74
09F7: 2C A9 74     BIT  $74A9
09FA: A2 0F        LDX  #$0F
09FC: 9D 00 D0     STA  $D000,X
09FF: CA           DEX  
0A00: CA           DEX  
0A01: 10 F9        BPL  $09FC
0A03: A2 0E        LDX  #$0E
0A05: DE 00 D0     DEC  $D000,X
0A08: D0 0C        BNE  $0A16
0A0A: DE 00 D0     DEC  $D000,X
0A0D: AD 10 D0     LDA  $D010
0A10: 5D 4E CE     EOR  $CE4E,X
0A13: 8D 10 D0     STA  $D010
0A16: 2C 20 D0     BIT  $D020
0A19: CA           DEX  
0A1A: 2C 20 D0     BIT  $D020
0A1D: CA           DEX  
0A1E: 10 E5        BPL  $0A05
0A20: 4C 31 EA     JMP  $EA31
0A23: 8E 4C CE     STX  $CE4C
0A26: 8C 4B CE     STY  $CE4B
0A29: A2 00        LDX  #$00
0A2B: A0 00        LDY  #$00
0A2D: 88           DEY  
0A2E: D0 FD        BNE  $0A2D
0A30: E8           INX  
0A31: EC 4D CE     CPX  $CE4D
0A34: D0 F5        BNE  $0A2B
0A36: AE 4C CE     LDX  $CE4C
0A39: AC 4B CE     LDY  $CE4B
0A3C: 60           RTS  
0A3D: 84 02        STY  $02
0A3F: E0 01        CPX  #$01
0A41: 00           BRK  
0A42: 02           ???  
0A43: 00           BRK  
0A44: 04           ???  
0A45: FF           ???  
0A46: 08           PHP  
0A47: 00           BRK  
0A48: 10 00        BPL  $0A4A
0A4A: 20 00 40     JSR  $4000
0A4D: 00           BRK  
0A4E: 80           ???  
0A4F: 00           BRK  
0A50: 9E           ???  
0A51: 50 52        BVC  $0AA5
0A53: 45 53        EOR  $53
0A55: 45 4E        EOR  $4E
0A57: 54           ???  
0A58: 53           ???  
0A59: 1A           ???  
0A5A: 34           ???  
0A5B: 4E 34 82     LSR  $8234
0A5E: 34           ???  
0A5F: B6 34        LDX  $34,Y
0A61: E9 34        SBC  #$34
0A63: 1C           ???  
0A64: 34           ???  
0A65: 4F           ???  
0A66: 34           ???  
0A67: 84 34        STY  $34
0A69: E0 24        CPX  #$24
0A6B: 25 26        AND  $26
0A6D: 24 27        BIT  $27
0A6F: 28           PLP  
0A70: 26 29        ROL  $29
0A72: 00           BRK  
0A73: FF           ???  
0A74: 80           ???  
0A75: 07           ???  
0A76: 00           BRK  
0A77: 70 18        BVS  $0A91
0A79: 00           BRK  
0A7A: 0C           ???  
0A7B: 20 00 02     JSR  $0200
0A7E: 20 00 01     JSR  $0100
0A81: 40           RTI  
0A82: 03           ???  
0A83: E1 40        SBC  ($40,X)
0A85: 0C           ???  
0A86: 11 40        ORA  ($40),Y
0A88: 10 0E        BPL  $0A98
0A8A: 80           ???  
0A8B: 20 00 80     JSR  $8000
0A8E: 20 00 80     JSR  $8000
0A91: 20 00 FF     JSR  $FF00
0A94: E0 00        CPX  #$00
0A96: FF           ???  
0A97: E0 00        CPX  #$00
0A99: 7F           ???  
0A9A: F0 0E        BEQ  $0AAA
0A9C: 7F           ???  
0A9D: FC           ???  
0A9E: 1F           ???  
0A9F: 7F           ???  
0AA0: FF           ???  
0AA1: FF           ???  
0AA2: 3F           ???  
0AA3: FF           ???  
0AA4: FF           ???  
0AA5: 3F           ???  
0AA6: FF           ???  
0AA7: FE 1F FF     INC  $FF1F,X
0AAA: FC           ???  
0AAB: 07           ???  
0AAC: FF           ???  
0AAD: F0 00        BEQ  $0AAF
0AAF: FF           ???  
0AB0: 80           ???  
0AB1: 00           BRK  
0AB2: 3F           ???  
0AB3: FF           ???  
0AB4: F0 40        BEQ  $0AF6
0AB6: 00           BRK  
0AB7: 0C           ???  
0AB8: 80           ???  
0AB9: 00           BRK  
0ABA: 02           ???  
0ABB: 81 FF        STA  ($FF,X)
0ABD: 81 81        STA  ($81,X)
0ABF: 00           BRK  
0AC0: 41 81        EOR  ($81,X)
0AC2: 00           BRK  
0AC3: 21 81        AND  ($81,X)
0AC5: 00           BRK  
0AC6: 21 81        AND  ($81,X)
0AC8: 00           BRK  
0AC9: 41 81        EOR  ($81,X)
0ACB: 00           BRK  
0ACC: 82           ???  
0ACD: 81 FF        STA  ($FF,X)
0ACF: 0C           ???  
0AD0: 80           ???  
0AD1: 00           BRK  
0AD2: 10 FF        BPL  $0AD3
0AD4: FF           ???  
0AD5: E0 FF        CPX  #$FF
0AD7: FF           ???  
0AD8: E0 FF        CPX  #$FF
0ADA: 7F           ???  
0ADB: F0 FF        BEQ  $0ADC
0ADD: 3F           ???  
0ADE: F8           SED  
0ADF: FF           ???  
0AE0: 1F           ???  
0AE1: FC           ???  
0AE2: FF           ???  
0AE3: 0F           ???  
0AE4: FE FF 07     INC  $07FF,X
0AE7: FF           ???  
0AE8: FF           ???  
0AE9: 03           ???  
0AEA: FF           ???  
0AEB: FF           ???  
0AEC: 00           BRK  
0AED: FF           ???  
0AEE: 7E 00 3E     ROR  $3E00,X
0AF1: 00           BRK  
0AF2: 0F           ???  
0AF3: FF           ???  
0AF4: F0 30        BEQ  $0B26
0AF6: 00           BRK  
0AF7: 0C           ???  
0AF8: 40           RTI  
0AF9: 00           BRK  
0AFA: 02           ???  
0AFB: 80           ???  
0AFC: FF           ???  
0AFD: 01 81        ORA  ($81,X)
0AFF: 00           BRK  
0B00: 81 81        STA  ($81,X)
0B02: 00           BRK  
0B03: 81 81        STA  ($81,X)
0B05: 00           BRK  
0B06: 81 81        STA  ($81,X)
0B08: 00           BRK  
0B09: 81 81        STA  ($81,X)
0B0B: 00           BRK  
0B0C: 81 81        STA  ($81,X)
0B0E: FF           ???  
0B0F: 81 80        STA  ($80,X)
0B11: 00           BRK  
0B12: 01 CF        ORA  ($CF,X)
0B14: 07           ???  
0B15: FF           ???  
0B16: 81 FF        STA  ($FF,X)
0B18: FF           ???  
0B19: 00           BRK  
0B1A: FF           ???  
0B1B: FF           ???  
0B1C: 00           BRK  
0B1D: FF           ???  
0B1E: FF           ???  
0B1F: 00           BRK  
0B20: FF           ???  
0B21: FF           ???  
0B22: 00           BRK  
0B23: FF           ???  
0B24: FF           ???  
0B25: 00           BRK  
0B26: FF           ???  
0B27: FF           ???  
0B28: 00           BRK  
0B29: FF           ???  
0B2A: 7E 00 7E     ROR  $7E00,X
0B2D: 00           BRK  
0B2E: 7E 00 1E     ROR  $1E00,X
0B31: 81 00        STA  ($00,X)
0B33: 61 81        ADC  ($81,X)
0B35: 00           BRK  
0B36: 81 81        STA  ($81,X)
0B38: 01 01        ORA  ($01,X)
0B3A: 81 02        STA  ($02,X)
0B3C: 01 81        ORA  ($81,X)
0B3E: 04           ???  
0B3F: 02           ???  
0B40: 81 08        STA  ($08,X)
0B42: 02           ???  
0B43: 81 10        STA  ($10,X)
0B45: 04           ???  
0B46: 81 20        STA  ($20,X)
0B48: 08           PHP  
0B49: 81 40        STA  ($40,X)
0B4B: 10 81        BPL  $0ACE
0B4D: 80           ???  
0B4E: 20 FF FF     JSR  $FFFF
0B51: C0 FF        CPY  #$FF
0B53: FF           ???  
0B54: C0 FF        CPY  #$FF
0B56: FF           ???  
0B57: E0 FF        CPX  #$FF
0B59: 7F           ???  
0B5A: F0 FF        BEQ  $0B5B
0B5C: 3F           ???  
0B5D: F8           SED  
0B5E: FF           ???  
0B5F: 1F           ???  
0B60: FC           ???  
0B61: FF           ???  
0B62: 0F           ???  
0B63: FE FF 07     INC  $07FF,X
0B66: FF           ???  
0B67: FF           ???  
0B68: 03           ???  
0B69: FF           ???  
0B6A: 7E 00 FE     ROR  $FE00,X
0B6D: 00           BRK  
0B6E: 3F           ???  
0B6F: 00           BRK  
0B70: FC           ???  
0B71: 40           RTI  
0B72: 81 02        STA  ($02,X)
0B74: 80           ???  
0B75: 81 01        STA  ($01,X)
0B77: 80           ???  
0B78: 42           ???  
0B79: 01 80        ORA  ($80,X)
0B7B: 24 01        BIT  $01
0B7D: 80           ???  
0B7E: 18           CLC  
0B7F: 01 80        ORA  ($80,X)
0B81: 00           BRK  
0B82: 01 80        ORA  ($80,X)
0B84: 00           BRK  
0B85: 01 80        ORA  ($80,X)
0B87: 00           BRK  
0B88: 01 80        ORA  ($80,X)
0B8A: 00           BRK  
0B8B: 01 80        ORA  ($80,X)
0B8D: 00           BRK  
0B8E: 01 CF        ORA  ($CF,X)
0B90: 07           ???  
0B91: FF           ???  
0B92: 7E FF FF     ROR  $FFFF,X
0B95: 3C           ???  
0B96: FF           ???  
0B97: FF           ???  
0B98: 18           CLC  
0B99: FF           ???  
0B9A: FF           ???  
0B9B: 00           BRK  
0B9C: FF           ???  
0B9D: FF           ???  
0B9E: 00           BRK  
0B9F: FF           ???  
0BA0: FF           ???  
0BA1: 00           BRK  
0BA2: FF           ???  
0BA3: FF           ???  
0BA4: 00           BRK  
0BA5: FF           ???  
0BA6: 7E 00 7E     ROR  $7E00,X
0BA9: 00           BRK  
0BAA: 7E 00 7C     ROR  $7C00,X
0BAD: 81 00        STA  ($00,X)
0BAF: 82           ???  
0BB0: 80           ???  
0BB1: 80           ???  
0BB2: 81 80        STA  ($80,X)
0BB4: 40           RTI  
0BB5: 81 80        STA  ($80,X)
0BB7: 20 81 80     JSR  $8081
0BBA: 10 81        BPL  $0B3D
0BBC: 80           ???  
0BBD: 08           PHP  
0BBE: 81 80        STA  ($80,X)
0BC0: 04           ???  
0BC1: 81 80        STA  ($80,X)
0BC3: 02           ???  
0BC4: 81 80        STA  ($80,X)
0BC6: 01 81        ORA  ($81,X)
0BC8: 80           ???  
0BC9: 00           BRK  
0BCA: 81 CF        STA  ($CF,X)
0BCC: 04           ???  
0BCD: FF           ???  
0BCE: 7F           ???  
0BCF: FF           ???  
0BD0: FF           ???  
0BD1: 3F           ???  
0BD2: FF           ???  
0BD3: FF           ???  
0BD4: 1F           ???  
0BD5: FF           ???  
0BD6: FF           ???  
0BD7: 0F           ???  
0BD8: FF           ???  
0BD9: FF           ???  
0BDA: 07           ???  
0BDB: FF           ???  
0BDC: FF           ???  
0BDD: 03           ???  
0BDE: FF           ???  
0BDF: FF           ???  
0BE0: 01 FF        ORA  ($FF,X)
0BE2: FF           ???  
0BE3: 00           BRK  
0BE4: FF           ???  
0BE5: 7E 00 7E     ROR  $7E00,X
0BE8: 1F           ???  
0BE9: C3           ???  
0BEA: 07           ???  
0BEB: 08           PHP  
0BEC: 09 00        ORA  #$00
0BEE: C1 00        CMP  ($00,X)
0BF0: 2D 08 40     AND  $4008
0BF3: 43           ???  
0BF4: 0F           ???  
0BF5: 3E 0F 40     ROL  $400F,X
0BF8: 0F           ???  
0BF9: 45 0F        EOR  $0F
0BFB: 43           ???  
0BFC: 0F           ???  
0BFD: 3E 0F 40     ROL  $400F,X
0C00: 0F           ???  
0C01: 45 0F        EOR  $0F
0C03: 43           ???  
0C04: 0F           ???  
0C05: 3E 0F 40     ROL  $400F,X
0C08: 0F           ???  
0C09: 43           ???  
0C0A: 07           ???  
0C0B: 45 07        EOR  $07
0C0D: C2           ???  
0C0E: 09 FA        ORA  #$FA
0C10: 47           ???  
0C11: 1F           ???  
0C12: FF           ???  
0C13: C2           ???  
0C14: 09 00        ORA  #$00
0C16: C1 00        CMP  ($00,X)
0C18: 08           PHP  
0C19: C0 40        CPY  #$40
0C1B: 3E 0F 3B     ROL  $3B0F,X
0C1E: 0F           ???  
0C1F: 3C           ???  
0C20: 0F           ???  
0C21: 40           RTI  
0C22: 0F           ???  
0C23: 3E 0F 3B     ROL  $3B0F,X
0C26: 0F           ???  
0C27: 3C           ???  
0C28: 0F           ???  
0C29: 40           RTI  
0C2A: 0F           ???  
0C2B: 3E 0F 3B     ROL  $3B0F,X
0C2E: 0F           ???  
0C2F: 3C           ???  
0C30: 0F           ???  
0C31: 4A           LSR  
0C32: 07           ???  
0C33: 4C 07 C2     JMP  $C207
0C36: 09 FA        ORA  #$FA
0C38: 4E 1F FF     LSR  $FF1F
0C3B: C2           ???  
0C3C: 0A           ASL  
0C3D: 00           BRK  
0C3E: C1 00        CMP  ($00,X)
0C40: 08           PHP  
0C41: C0 40        CPY  #$40
0C43: 26 0F        ROL  $0F
0C45: 1F           ???  
0C46: 0F           ???  
0C47: 1F           ???  
0C48: 0F           ???  
0C49: 28           PLP  
0C4A: 0F           ???  
0C4B: 26 0F        ROL  $0F
0C4D: 1F           ???  
0C4E: 0F           ???  
0C4F: 1F           ???  
0C50: 0F           ???  
0C51: 28           PLP  
0C52: 0F           ???  
0C53: 26 0F        ROL  $0F
0C55: 1F           ???  
0C56: 0F           ???  
0C57: 1F           ???  
0C58: 0F           ???  
0C59: 1F           ???  
0C5A: 07           ???  
0C5B: 21 07        AND  ($07,X)
0C5D: C2           ???  
0C5E: 0A           ASL  
0C5F: AA           TAX  
0C60: 2A           ROL  
0C61: 1F           ???  
0C62: FF           ???  
0C63: C3           ???  
0C64: 0F           ???  
0C65: C2           ???  
0C66: 00           BRK  
0C67: F0 C0        BEQ  $0C29
0C69: 80           ???  
0C6A: C4 1D        CPY  $1D
0C6C: 30 81        BMI  $0BEF
0C6E: 30 81        BMI  $0BF1
0C70: 30 81        BMI  $0BF3
0C72: 31 81        AND  ($81),Y
0C74: 30 81        BMI  $0BF7
0C76: 30 81        BMI  $0BF9
0C78: 31 81        AND  ($81),Y
0C7A: C5 83        CMP  $83
0C7C: 08           PHP  
0C7D: FF           ???  
0C7E: C2           ???  
0C7F: 00           BRK  
0C80: 30 C1        BMI  $0C43
0C82: 00           BRK  
0C83: 08           PHP  
0C84: C0 40        CPY  #$40
0C86: C4 01        CPY  $01
0C88: 48           PHA  
0C89: 80           ???  
0C8A: 49 80        EOR  #$80
0C8C: 4A           LSR  
0C8D: 80           ???  
0C8E: 4C 80 4D     JMP  $4D80
0C91: 80           ???  
0C92: 4E 80 4F     LSR  $4F80
0C95: 80           ???  
0C96: 50 80        BVC  $0C18
0C98: 51 84        EOR  ($84),Y
0C9A: 50 81        BVC  $0C1D
0C9C: 4F           ???  
0C9D: 81 4E        STA  ($4E,X)
0C9F: 80           ???  
0CA0: 4D 80 4C     EOR  $4C80
0CA3: 80           ???  
0CA4: 4A           LSR  
0CA5: 80           ???  
0CA6: 48           PHA  
0CA7: 80           ???  
0CA8: 60           RTS  
0CA9: 1D 48 80     ORA  $8048,X
0CAC: 49 80        EOR  #$80
0CAE: 4A           LSR  
0CAF: 80           ???  
0CB0: 4C 80 4D     JMP  $4D80
0CB3: 80           ???  
0CB4: 4E 80 4F     LSR  $4F80
0CB7: 80           ???  
0CB8: 50 80        BVC  $0C3A
0CBA: 51 82        EOR  ($82),Y
0CBC: 50 81        BVC  $0C3F
0CBE: 4F           ???  
0CBF: 82           ???  
0CC0: 4E 80 4D     LSR  $4D80
0CC3: 80           ???  
0CC4: 4C 80 4A     JMP  $4A80
0CC7: 80           ???  
0CC8: 48           PHA  
0CC9: 80           ???  
0CCA: 60           RTS  
0CCB: 09 48        ORA  #$48
0CCD: 80           ???  
0CCE: 49 80        EOR  #$80
0CD0: 4A           LSR  
0CD1: 80           ???  
0CD2: 4C 80 4D     JMP  $4D80
0CD5: 80           ???  
0CD6: 4E 80 4F     LSR  $4F80
0CD9: 80           ???  
0CDA: 50 80        BVC  $0C5C
0CDC: 51 86        EOR  ($86),Y
0CDE: 50 82        BVC  $0C62
0CE0: 4F           ???  
0CE1: 81 4E        STA  ($4E,X)
0CE3: 80           ???  
0CE4: 4D 80 4C     EOR  $4C80
0CE7: 80           ???  
0CE8: 4A           LSR  
0CE9: 80           ???  
0CEA: 48           PHA  
0CEB: 80           ???  
0CEC: 60           RTS  
0CED: 3B           ???  
0CEE: 48           PHA  
0CEF: 80           ???  
0CF0: 49 80        EOR  #$80
0CF2: 4A           LSR  
0CF3: 80           ???  
0CF4: 4C 80 4D     JMP  $4D80
0CF7: 80           ???  
0CF8: 4E 80 4F     LSR  $4F80
0CFB: 80           ???  
0CFC: 50 80        BVC  $0C7E
0CFE: 51 81        EOR  ($81),Y
0D00: 50 81        BVC  $0C83
0D02: 4F           ???  
0D03: 80           ???  
0D04: 4E 80 4D     LSR  $4D80
0D07: 80           ???  
0D08: 4C 80 4A     JMP  $4A80
0D0B: 80           ???  
0D0C: 48           PHA  
0D0D: 80           ???  
0D0E: 60           RTS  
0D0F: 04           ???  
0D10: C5 9F        CMP  $9F
0D12: 08           PHP  
0D13: FF           ???  
0D14: C3           ???  
0D15: 0F           ???  
0D16: C2           ???  
0D17: 00           BRK  
0D18: 30 C0        BMI  $0CDA
0D1A: 80           ???  
0D1B: 5E 00 60     LSR  $6000,X
0D1E: 01 FF        ORA  ($FF,X)
0D20: C3           ???  
0D21: 0F           ???  
0D22: C2           ???  
0D23: 00           BRK  
0D24: B0 C0        BCS  $0CE6
0D26: 80           ???  
0D27: 18           CLC  
0D28: 00           BRK  
0D29: FF           ???  
0D2A: C3           ???  
0D2B: 0F           ???  
0D2C: C2           ???  
0D2D: 00           BRK  
0D2E: F0 C0        BEQ  $0CF0
0D30: 80           ???  
0D31: 0D 00 0C     ORA  $0C00
0D34: 00           BRK  
0D35: 0E 00 0F     ASL  $0F00
0D38: 00           BRK  
0D39: FF           ???  
0D3A: C3           ???  
0D3B: 0F           ???  
0D3C: C2           ???  
0D3D: 00           BRK  
0D3E: F0 C0        BEQ  $0D00
0D40: 20 24 22     JSR  $2224
0D43: FF           ???  
0D44: C2           ???  
0D45: 00           BRK  
0D46: F0 C0        BEQ  $0D08
0D48: 20 25 22     JSR  $2225
0D4B: FF           ???  
0D4C: C3           ???  
0D4D: 0F           ???  
0D4E: C2           ???  
0D4F: 00           BRK  
0D50: F0 C1        BEQ  $0D13
0D52: C0 40        CPY  #$40
0D54: 4D 27 FF     EOR  $FF27
0D57: C2           ???  
0D58: 00           BRK  
0D59: F0 C1        BEQ  $0D1C
0D5B: C0 40        CPY  #$40
0D5D: 40           RTI  
0D5E: 27           ???  
0D5F: FF           ???  
0D60: C3           ???  
0D61: 0F           ???  
0D62: C2           ???  
0D63: 00           BRK  
0D64: F0 C1        BEQ  $0D27
0D66: C0 40        CPY  #$40
0D68: C4 0C        CPY  $0C
0D6A: 40           RTI  
0D6B: 81 41        STA  ($41,X)
0D6D: 81 C5        STA  ($C5,X)
0D6F: 81 09        STA  ($09,X)
0D71: 60           RTS  
0D72: 13           ???  
0D73: C4 0C        CPY  $0C
0D75: 40           RTI  
0D76: 81 41        STA  ($41,X)
0D78: 81 C5        STA  ($C5,X)
0D7A: 8C 09 60     STY  $6009
0D7D: 13           ???  
0D7E: C4 0C        CPY  $0C
0D80: 40           RTI  
0D81: 81 41        STA  ($41,X)
0D83: 81 C5        STA  ($C5,X)
0D85: 97           ???  
0D86: 09 FF        ORA  #$FF
0D88: C3           ???  
0D89: 0F           ???  
0D8A: C2           ???  
0D8B: 00           BRK  
0D8C: F8           SED  
0D8D: C0 80        CPY  #$80
0D8F: 18           CLC  
0D90: 80           ???  
0D91: 24 81        BIT  $81
0D93: 30 80        BMI  $0D15
0D95: 18           CLC  
0D96: 04           ???  
0D97: FF           ???  
0D98: C3           ???  
0D99: 0F           ???  
0D9A: C2           ???  
0D9B: 89           ???  
0D9C: 00           BRK  
0D9D: C0 80        CPY  #$80
0D9F: 29 81        AND  #$81
0DA1: 2B           ???  
0DA2: 81 2D        STA  ($2D,X)
0DA4: 81 2F        STA  ($2F,X)
0DA6: 81 30        STA  ($30,X)
0DA8: 81 2F        STA  ($2F,X)
0DAA: 80           ???  
0DAB: 2D 80 2B     AND  $2B80
0DAE: 80           ???  
0DAF: 29 80        AND  #$80
0DB1: 28           PLP  
0DB2: 80           ???  
0DB3: 26 80        ROL  $80
0DB5: 24 80        BIT  $80
0DB7: 23           ???  
0DB8: 80           ???  
0DB9: 21 00        AND  ($00,X)
0DBB: FF           ???  
0DBC: C3           ???  
0DBD: 0F           ???  
0DBE: C2           ???  
0DBF: 08           PHP  
0DC0: 00           BRK  
0DC1: C1 C0        CMP  ($C0,X)
0DC3: 40           RTI  
0DC4: 1D 0A 21     ORA  $210A,X
0DC7: 0A           ASL  
0DC8: 24 0A        BIT  $0A
0DCA: 29 0A        AND  #$0A
0DCC: 60           RTS  
0DCD: 02           ???  
0DCE: 21 03        AND  ($03,X)
0DD0: 21 03        AND  ($03,X)
0DD2: 21 0A        AND  ($0A,X)
0DD4: 22           ???  
0DD5: 0A           ASL  
0DD6: 21 05        AND  ($05,X)
0DD8: 22           ???  
0DD9: 05 24        ORA  $24
0DDB: 0A           ASL  
0DDC: C2           ???  
0DDD: 00           BRK  
0DDE: A0 29        LDY  #$29
0DE0: 1D FF C2     ORA  $C2FF,X
0DE3: 08           PHP  
0DE4: 00           BRK  
0DE5: C1 C0        CMP  ($C0,X)
0DE7: 40           RTI  
0DE8: 60           RTS  
0DE9: 4D 41 05     EOR  $0541
0DEC: 45 05        EOR  $05
0DEE: 48           PHA  
0DEF: 0A           ASL  
0DF0: C2           ???  
0DF1: 00           BRK  
0DF2: 70 4D        BVS  $0E41
0DF4: 1D FF C2     ORA  $C2FF,X
0DF7: 08           PHP  
0DF8: 00           BRK  
0DF9: C1 C0        CMP  ($C0,X)
0DFB: 40           RTI  
0DFC: 35 0A        AND  $0A,X
0DFE: 39 0A 3C     AND  $3C0A,Y
0E01: 0A           ASL  
0E02: 41 0A        EOR  ($0A,X)
0E04: 60           RTS  
0E05: 02           ???  
0E06: 39 03 39     AND  $3903,Y
0E09: 03           ???  
0E0A: 39 0A 3A     AND  $3A0A,Y
0E0D: 0A           ASL  
0E0E: 39 05 3A     AND  $3A05,Y
0E11: 05 3C        ORA  $3C
0E13: 0A           ASL  
0E14: C2           ???  
0E15: 00           BRK  
0E16: 70 3C        BVS  $0E54
0E18: 1D FF C3     ORA  $C3FF,X
0E1B: 0F           ???  
0E1C: C2           ???  
0E1D: 00           BRK  
0E1E: 99 C1 C0     STA  $C0C1,Y
0E21: 40           RTI  
0E22: 60           RTS  
0E23: 1F           ???  
0E24: 3A           ???  
0E25: 1F           ???  
0E26: 3F           ???  
0E27: 15 41        ORA  $41,X
0E29: 15 43        ORA  $43,X
0E2B: 15 41        ORA  $41,X
0E2D: 3F           ???  
0E2E: 3E 5F 3A     ROL  $3A5F,X
0E31: 1F           ???  
0E32: 3F           ???  
0E33: 15 41        ORA  $41,X
0E35: 15 43        ORA  $43,X
0E37: 15 41        ORA  $41,X
0E39: 5F           ???  
0E3A: 60           RTS  
0E3B: 3D 3A 1F     AND  $1F3A,X
0E3E: 3F           ???  
0E3F: 15 41        ORA  $41,X
0E41: 15 43        ORA  $43,X
0E43: 15 41        ORA  $41,X
0E45: 3F           ???  
0E46: 3E 5F 3E     ROL  $3E5F,X
0E49: 1F           ???  
0E4A: 3F           ???  
0E4B: 15 3E        ORA  $3E,X
0E4D: 15 3A        ORA  $3A,X
0E4F: 15 3A        ORA  $3A,X
0E51: 7F           ???  
0E52: FF           ???  
0E53: C2           ???  
0E54: 09 00        ORA  #$00
0E56: C1 C0        CMP  ($C0,X)
0E58: 20 C4 40     JSR  $40C4
0E5B: 22           ???  
0E5C: 0F           ???  
0E5D: C5 72        CMP  $72
0E5F: 0A           ASL  
0E60: FF           ???  
0E61: C0 80        CPY  #$80
0E63: C4 07        CPY  $07
0E65: C2           ???  
0E66: 0A           ASL  
0E67: 00           BRK  
0E68: 5B           ???  
0E69: 05 60        ORA  $60
0E6B: 09 C2        ORA  #$C2
0E6D: 09 00        ORA  #$00
0E6F: 5B           ???  
0E70: 05 60        ORA  $60
0E72: 09 C2        ORA  #$C2
0E74: 08           PHP  
0E75: 00           BRK  
0E76: 5B           ???  
0E77: 05 60        ORA  $60
0E79: 09 C2        ORA  #$C2
0E7B: 07           ???  
0E7C: 00           BRK  
0E7D: 5B           ???  
0E7E: 05 60        ORA  $60
0E80: 09 C2        ORA  #$C2
0E82: 06 00        ASL  $00
0E84: 5B           ???  
0E85: 05 60        ORA  $60
0E87: 09 C2        ORA  #$C2
0E89: 05 00        ORA  $00
0E8B: 5B           ???  
0E8C: 05 60        ORA  $60
0E8E: 09 C2        ORA  #$C2
0E90: 04           ???  
0E91: 00           BRK  
0E92: 5B           ???  
0E93: 05 60        ORA  $60
0E95: 09 C2        ORA  #$C2
0E97: 08           PHP  
0E98: 00           BRK  
0E99: 5B           ???  
0E9A: 05 60        ORA  $60
0E9C: 09 C5        ORA  #$C5
0E9E: 7C           ???  
0E9F: 0A           ASL  
0EA0: FF           ???  
0EA1: C3           ???  
0EA2: 0F           ???  
0EA3: C2           ???  
0EA4: 00           BRK  
0EA5: F0 C1        BEQ  $0E68
0EA7: C0 40        CPY  #$40
0EA9: 34           ???  
0EAA: 05 39        ORA  $39
0EAC: 05 3D        ORA  $3D
0EAE: 05 3B        ORA  $3B
0EB0: 05 34        ORA  $34
0EB2: 05 39        ORA  $39
0EB4: 05 3D        ORA  $3D
0EB6: 05 3B        ORA  $3B
0EB8: 05 34        ORA  $34
0EBA: 05 39        ORA  $39
0EBC: 05 3B        ORA  $3B
0EBE: 05 39        ORA  $39
0EC0: 05 38        ORA  $38
0EC2: 05 3B        ORA  $3B
0EC4: 05 40        ORA  $40
0EC6: 05 3B        ORA  $3B
0EC8: 05 3D        ORA  $3D
0ECA: 05 3C        ORA  $3C
0ECC: 05 3B        ORA  $3B
0ECE: 05 3A        ORA  $3A
0ED0: 05 39        ORA  $39
0ED2: 13           ???  
0ED3: FF           ???  
0ED4: C3           ???  
0ED5: 0F           ???  
0ED6: C2           ???  
0ED7: 00           BRK  
0ED8: F0 C1        BEQ  $0E9B
0EDA: C0 40        CPY  #$40
0EDC: 60           RTS  
0EDD: 17           ???  
0EDE: 1C           ???  
0EDF: 05 21        ORA  $21
0EE1: 05 25        ORA  $25
0EE3: 05 23        ORA  $23
0EE5: 05 1C        ORA  $1C
0EE7: 05 21        ORA  $21
0EE9: 05 23        ORA  $23
0EEB: 05 21        ORA  $21
0EED: 05 20        ORA  $20
0EEF: 05 23        ORA  $23
0EF1: 05 28        ORA  $28
0EF3: 05 23        ORA  $23
0EF5: 05 25        ORA  $25
0EF7: 05 24        ORA  $24
0EF9: 05 23        ORA  $23
0EFB: 05 22        ORA  $22
0EFD: 05 21        ORA  $21
0EFF: 13           ???  
0F00: FF           ???  
0F01: C3           ???  
0F02: 0F           ???  
0F03: C2           ???  
0F04: 00           BRK  
0F05: F0 C1        BEQ  $0EC8
0F07: C0 40        CPY  #$40
0F09: 37           ???  
0F0A: 01 37        ORA  ($37,X)
0F0C: 01 37        ORA  ($37,X)
0F0E: 04           ???  
0F0F: 3A           ???  
0F10: 01 3A        ORA  ($3A,X)
0F12: 01 3A        ORA  ($3A,X)
0F14: 04           ???  
0F15: 3F           ???  
0F16: 01 3F        ORA  ($3F,X)
0F18: 01 3F        ORA  ($3F,X)
0F1A: 04           ???  
0F1B: 3A           ???  
0F1C: 01 3A        ORA  ($3A,X)
0F1E: 01 3A        ORA  ($3A,X)
0F20: 04           ???  
0F21: 3F           ???  
0F22: 01 3F        ORA  ($3F,X)
0F24: 01 3F        ORA  ($3F,X)
0F26: 04           ???  
0F27: 43           ???  
0F28: 01 43        ORA  ($43,X)
0F2A: 01 43        ORA  ($43,X)
0F2C: 08           PHP  
0F2D: FF           ???  
0F2E: C2           ???  
0F2F: 00           BRK  
0F30: F0 C1        BEQ  $0EF3
0F32: C0 40        CPY  #$40
0F34: 33           ???  
0F35: 01 33        ORA  ($33,X)
0F37: 01 33        ORA  ($33,X)
0F39: 04           ???  
0F3A: 37           ???  
0F3B: 01 37        ORA  ($37,X)
0F3D: 01 37        ORA  ($37,X)
0F3F: 04           ???  
0F40: 3A           ???  
0F41: 01 3A        ORA  ($3A,X)
0F43: 01 3A        ORA  ($3A,X)
0F45: 04           ???  
0F46: 37           ???  
0F47: 01 37        ORA  ($37,X)
0F49: 01 37        ORA  ($37,X)
0F4B: 04           ???  
0F4C: 3A           ???  
0F4D: 01 3A        ORA  ($3A,X)
0F4F: 01 3A        ORA  ($3A,X)
0F51: 04           ???  
0F52: 3F           ???  
0F53: 01 3F        ORA  ($3F,X)
0F55: 01 3F        ORA  ($3F,X)
0F57: 08           PHP  
0F58: FF           ???  
0F59: C2           ???  
0F5A: 00           BRK  
0F5B: F0 C1        BEQ  $0F1E
0F5D: C0 40        CPY  #$40
0F5F: 2B           ???  
0F60: 01 2B        ORA  ($2B,X)
0F62: 01 2B        ORA  ($2B,X)
0F64: 04           ???  
0F65: 2E 01 2E     ROL  $2E01
0F68: 01 2E        ORA  ($2E,X)
0F6A: 04           ???  
0F6B: 33           ???  
0F6C: 01 33        ORA  ($33,X)
0F6E: 01 33        ORA  ($33,X)
0F70: 04           ???  
0F71: 2E 01 2E     ROL  $2E01
0F74: 01 2E        ORA  ($2E,X)
0F76: 04           ???  
0F77: 33           ???  
0F78: 01 33        ORA  ($33,X)
0F7A: 01 33        ORA  ($33,X)
0F7C: 04           ???  
0F7D: 37           ???  
0F7E: 01 37        ORA  ($37,X)
0F80: 01 37        ORA  ($37,X)
0F82: 08           PHP  
0F83: FF           ???  
0F84: C3           ???  
0F85: 0F           ???  
0F86: C2           ???  
0F87: 00           BRK  
0F88: F5 C1        SBC  $C1,X
0F8A: C0 40        CPY  #$40
0F8C: 32           ???  
0F8D: 07           ???  
0F8E: 32           ???  
0F8F: 07           ???  
0F90: 32           ???  
0F91: 07           ???  
0F92: 37           ???  
0F93: 07           ???  
0F94: 60           RTS  
0F95: 05 37        ORA  $37
0F97: 07           ???  
0F98: 3C           ???  
0F99: 07           ???  
0F9A: 3B           ???  
0F9B: 07           ???  
0F9C: 39 07 3B     AND  $3B07,Y
0F9F: 07           ???  
0FA0: 60           RTS  
0FA1: 05 37        ORA  $37
0FA3: 03           ???  
0FA4: 37           ???  
0FA5: 03           ???  
0FA6: 37           ???  
0FA7: 07           ???  
0FA8: 37           ???  
0FA9: 07           ???  
0FAA: 37           ???  
0FAB: 07           ???  
0FAC: 3A           ???  
0FAD: 07           ???  
0FAE: 60           RTS  
0FAF: 05 3A        ORA  $3A
0FB1: 07           ???  
0FB2: 43           ???  
0FB3: 07           ???  
0FB4: 41 07        EOR  ($07,X)
0FB6: 3F           ???  
0FB7: 07           ???  
0FB8: 43           ???  
0FB9: 13           ???  
0FBA: FF           ???  
0FBB: C2           ???  
0FBC: 00           BRK  
0FBD: F5 C1        SBC  $C1,X
0FBF: C0 40        CPY  #$40
0FC1: 2F           ???  
0FC2: 07           ???  
0FC3: 2F           ???  
0FC4: 07           ???  
0FC5: 2F           ???  
0FC6: 07           ???  
0FC7: 32           ???  
0FC8: 07           ???  
0FC9: 60           RTS  
0FCA: 05 32        ORA  $32
0FCC: 07           ???  
0FCD: 39 07 37     AND  $3707,Y
0FD0: 07           ???  
0FD1: 32           ???  
0FD2: 07           ???  
0FD3: 37           ???  
0FD4: 07           ???  
0FD5: 60           RTS  
0FD6: 05 33        ORA  $33
0FD8: 03           ???  
0FD9: 33           ???  
0FDA: 03           ???  
0FDB: 33           ???  
0FDC: 07           ???  
0FDD: 33           ???  
0FDE: 07           ???  
0FDF: 33           ???  
0FE0: 07           ???  
0FE1: 37           ???  
0FE2: 07           ???  
0FE3: 60           RTS  
0FE4: 05 37        ORA  $37
0FE6: 07           ???  
0FE7: 3A           ???  
0FE8: 07           ???  
0FE9: 3A           ???  
0FEA: 07           ???  
0FEB: 3A           ???  
0FEC: 07           ???  
0FED: 3E 13 FF     ROL  $FF13,X
0FF0: B4 B5        LDY  $B5,X
0FF2: C3           ???  
0FF3: B5 D2        LDA  $D2,X
0FF5: B5 E3        LDA  $E3,X
0FF7: B5 EC        LDA  $EC,X
0FF9: B5 FA        LDA  $FA,X
0FFB: B5 1E        LDA  $1E,X
0FFD: 86 18        STX  $18
0FFF: 8E 8B 96     STX  $968B
1002: 7E 9F FA     ROR  $FA9F,X
1005: A8           TAY  
1006: 06 B3        ASL  $B3
1008: AC BD F3     LDY  $F3BD
100B: C8           INY  
100C: E6 D4        INC  $D4
100E: 8F           ???  
100F: E1 F8        SBC  ($F8,X)
1011: EE 2E FD     INC  $FD2E
1014: 00           BRK  
1015: A8           TAY  
1016: 90 78        BCC  $1090
1018: 60           RTS  
1019: 48           PHA  
101A: 30 18        BMI  $1034
101C: 00           BRK  
101D: 00           BRK  
101E: 07           ???  
101F: 0E 99 22     ASL  $2299
1022: 59 93 32     EOR  $3293,Y
1025: 23           ???  
1026: 21 32        AND  ($32,X)
1028: 22           ???  
1029: 00           BRK  
102A: 02           ???  
102B: 04           ???  
102C: 08           PHP  
102D: 0C           ???  
102E: 0E 10 12     ASL  $1210
1031: 18           CLC  
1032: 1E 22 26     ASL  $2622,X
1035: 2C 30 32     BIT  $3230
1038: 38           SEC  
1039: 3C           ???  
103A: 40           RTI  
103B: 37           ???  
103C: 09 41        ORA  #$41
103E: 09 51        ORA  #$51
1040: 09 5B        ORA  #$5B
1042: 09 63        ORA  #$63
1044: 09 6E        ORA  #$6E
1046: 09 77        ORA  #$77
1048: 09 9F        ORA  #$9F
104A: 09 AF        ORA  #$AF
104C: 09 D3        ORA  #$D3
104E: 09 F9        ORA  #$F9
1050: 09 0D        ORA  #$0D
1052: 0A           ASL  
1053: 31 0A        AND  ($0A),Y
1055: 6A           ROR  
1056: 0A           ASL  
1057: 78           SEI  
1058: 0A           ASL  
1059: B8           CLV  
105A: 0A           ASL  
105B: EB           ???  
105C: 0A           ASL  
105D: 9B           ???  
105E: 0B           ???  
105F: D2           ???  
1060: 0B           ???  
1061: 18           CLC  
1062: 0B           ???  
1063: 45 0B        EOR  $0B
1065: 70 0B        BVS  $1072
1067: 7A           ???  
1068: 08           PHP  
1069: 95 08        STA  $08,X
106B: 2B           ???  
106C: 09 00        ORA  #$00
106E: 08           PHP  
106F: 2A           ROL  
1070: 08           PHP  
1071: 52           ???  
1072: 08           PHP  
1073: 96 0C        STX  $0C,Y
1075: A1 0C        LDA  ($0C,X)
1077: AA           TAX  
1078: 0C           ???  
1079: CF           ???  
107A: 01 BF        ORA  ($BF,X)
107C: 0C           ???  
107D: D2           ???  
107E: 0C           ???  
107F: E7           ???  
1080: 0C           ???  
1081: C3           ???  
1082: 0F           ???  
1083: C2           ???  
1084: 08           PHP  
1085: 00           BRK  
1086: C1 C0        CMP  ($C0,X)
1088: 20 50 04     JSR  $0450
108B: FF           ???  
108C: C2           ???  
108D: 08           PHP  
108E: 00           BRK  
108F: C1 C0        CMP  ($C0,X)
1091: 20 46 04     JSR  $0446
1094: FF           ???  
1095: C3           ???  
1096: 0F           ???  
1097: C2           ???  
1098: 08           PHP  
1099: 00           BRK  
109A: C0 20        CPY  #$20
109C: 34           ???  
109D: 0C           ???  
109E: 60           RTS  
109F: 0C           ???  
10A0: 32           ???  
10A1: 05 32        ORA  $32
10A3: 05 C2        ORA  $C2
10A5: 08           PHP  
10A6: 99 32 1D     STA  $1D32,Y
10A9: FF           ???  
10AA: C2           ???  
10AB: 08           PHP  
10AC: 00           BRK  
10AD: C0 20        CPY  #$20
10AF: 2F           ???  
10B0: 0C           ???  
10B1: 60           RTS  
10B2: 0C           ???  
10B3: 2D 05 2D     AND  $2D05
10B6: 05 C2        ORA  $C2
10B8: 08           PHP  
10B9: 99 2D 1D     STA  $1D2D,Y
10BC: FF           ???  
10BD: C3           ???  
10BE: 0F           ???  
10BF: C2           ???  
10C0: 08           PHP  
10C1: 00           BRK  
10C2: C0 20        CPY  #$20
10C4: 32           ???  
10C5: 0C           ???  
10C6: 60           RTS  
10C7: 0C           ???  
10C8: 34           ???  
10C9: 05 34        ORA  $34
10CB: 05 C2        ORA  $C2
10CD: 08           PHP  
10CE: 99 34 1D     STA  $1D34,Y
10D1: FF           ???  
10D2: C2           ???  
10D3: 08           PHP  
10D4: 00           BRK  
10D5: C0 20        CPY  #$20
10D7: 2D 0C 60     AND  $600C
10DA: 0C           ???  
10DB: 2F           ???  
10DC: 05 2F        ORA  $2F
10DE: 05 C2        ORA  $C2
10E0: 08           PHP  
10E1: 99 2F 1D     STA  $1D2F,Y
10E4: FF           ???  
10E5: BF           ???  
10E6: 08           PHP  
10E7: CF           ???  
10E8: 0B           ???  
10E9: 55 FF        EOR  $FF,X
10EB: CF           ???  
10EC: 05 55        ORA  $55
10EE: 45 55        EOR  $55
10F0: FF           ???  
10F1: 55 54        EOR  $54,X
10F3: 55 55        EOR  $55,X
10F5: 5D 57 57     EOR  $5757,X
10F8: FF           ???  
10F9: 55 55        EOR  $55,X
10FB: 54           ???  
10FC: CF           ???  
10FD: 04           ???  
10FE: 55 D5        EOR  $D5,X
1100: D5 75        CMP  $75,X
1102: 75 5D        ADC  $5D,X
1104: CF           ???  
1105: 03           ???  
1106: 55 FF        EOR  $FF,X
1108: D5 75        CMP  $75,X
110A: 75 5D        ADC  $5D,X
110C: 5D 57 57     EOR  $5757,X
110F: CF           ???  
1110: 08           PHP  
1111: 55 FF        EOR  $FF,X
1113: CF           ???  
1114: 03           ???  
1115: 55 15        EOR  $15,X
1117: 54           ???  
1118: 55 55        EOR  $55,X
111A: FF           ???  
111B: 55 55        EOR  $55,X
111D: 45 55        EOR  $55
111F: 55 54        EOR  $54,X
1121: CF           ???  
1122: 03           ???  
1123: 55 15        EOR  $15,X
1125: 55 55        EOR  $55,X
1127: D5 D5        CMP  $D5,X
1129: CF           ???  
112A: 03           ???  
112B: F5 CF        SBC  $CF,X
112D: 03           ???  
112E: 75 55        ADC  $55,X
1130: 55 45        EOR  $45,X
1132: 55 55        EOR  $55,X
1134: 54           ???  
1135: 55 15        EOR  $15,X
1137: FF           ???  
1138: FF           ???  
1139: BF           ???  
113A: 06 55        ASL  $55
113C: FF           ???  
113D: CF           ???  
113E: 03           ???  
113F: 55 FF        EOR  $FF,X
1141: 55 55        EOR  $55,X
1143: FF           ???  
1144: 55 FF        EOR  $FF,X
1146: 55 55        EOR  $55,X
1148: FF           ???  
1149: 55 55        EOR  $55,X
114B: CF           ???  
114C: 08           PHP  
114D: FF           ???  
114E: 55 55        EOR  $55,X
1150: CF           ???  
1151: 06 FF        ASL  $FF
1153: AA           TAX  
1154: AA           TAX  
1155: 9A           TXS  
1156: CF           ???  
1157: 04           ???  
1158: AA           TAX  
1159: A9 00        LDA  #$00
115B: CF           ???  
115C: 07           ???  
115D: AA           TAX  
115E: 00           BRK  
115F: CF           ???  
1160: 07           ???  
1161: FF           ???  
1162: 51 54        EOR  ($54),Y
1164: 54           ???  
1165: FF           ???  
1166: CF           ???  
1167: 04           ???  
1168: 55 CF        EOR  $CF,X
116A: 03           ???  
116B: AA           TAX  
116C: 2A           ROL  
116D: 2A           ROL  
116E: 4A           LSR  
116F: 4A           LSR  
1170: 52           ???  
1171: 52           ???  
1172: 54           ???  
1173: 54           ???  
1174: CF           ???  
1175: 05 55        ORA  $55
1177: CF           ???  
1178: 08           PHP  
1179: AA           TAX  
117A: 55 D5        EOR  $D5,X
117C: D5 F5        CMP  $F5,X
117E: F5 FD        SBC  $FD,X
1180: FD FF 69     SBC  $69FF,X
1183: 69 CF        ADC  #$CF
1185: 06 EB        ASL  $EB
1187: FF           ???  
1188: CF           ???  
1189: 07           ???  
118A: CF           ???  
118B: FF           ???  
118C: 00           BRK  
118D: CF           ???  
118E: 05 3C        ORA  $3C
1190: 00           BRK  
1191: FF           ???  
1192: 00           BRK  
1193: FC           ???  
1194: FC           ???  
1195: C0 FC        CPY  #$FC
1197: FC           ???  
1198: 00           BRK  
1199: FF           ???  
119A: CF           ???  
119B: 03           ???  
119C: 3C           ???  
119D: 00           BRK  
119E: CF           ???  
119F: 03           ???  
11A0: FC           ???  
11A1: FF           ???  
11A2: 00           BRK  
11A3: 3F           ???  
11A4: 3F           ???  
11A5: 00           BRK  
11A6: FC           ???  
11A7: FC           ???  
11A8: 00           BRK  
11A9: FF           ???  
11AA: CF           ???  
11AB: 03           ???  
11AC: 3F           ???  
11AD: 00           BRK  
11AE: 3C           ???  
11AF: 3C           ???  
11B0: 00           BRK  
11B1: FF           ???  
11B2: 03           ???  
11B3: CF           ???  
11B4: 06 F3        ASL  $F3
11B6: FF           ???  
11B7: 00           BRK  
11B8: 3C           ???  
11B9: 3C           ???  
11BA: 00           BRK  
11BB: 3C           ???  
11BC: 3C           ???  
11BD: 00           BRK  
11BE: FF           ???  
11BF: 00           BRK  
11C0: 3C           ???  
11C1: 3C           ???  
11C2: 00           BRK  
11C3: CF           ???  
11C4: 03           ???  
11C5: FC           ???  
11C6: CF           ???  
11C7: 08           PHP  
11C8: 15 CF        ORA  $CF,X
11CA: 08           PHP  
11CB: 25 CF        AND  $CF
11CD: 08           PHP  
11CE: 29 CF        AND  #$CF
11D0: 08           PHP  
11D1: 2A           ROL  
11D2: 00           BRK  
11D3: 00           BRK  
11D4: 3B           ???  
11D5: CF           ???  
11D6: 03           ???  
11D7: 42           ???  
11D8: 3A           ???  
11D9: 00           BRK  
11DA: 01 01        ORA  ($01,X)
11DC: E2           ???  
11DD: A2 A4        LDX  #$A4
11DF: A4 A8        LDY  $A8
11E1: 08           PHP  
11E2: 00           BRK  
11E3: 00           BRK  
11E4: 7B           ???  
11E5: 42           ???  
11E6: 7B           ???  
11E7: 0A           ASL  
11E8: 7B           ???  
11E9: BF           ???  
11EA: 03           ???  
11EB: CE 10 90     DEC  $9010
11EE: 10 CE        BPL  $11BE
11F0: BF           ???  
11F1: 03           ???  
11F2: CF           ???  
11F3: 0F           ???  
11F4: FF           ???  
11F5: BF           ???  
11F6: 07           ???  
11F7: CF           ???  
11F8: 08           PHP  
11F9: 03           ???  
11FA: CF           ???  
11FB: 08           PHP  
11FC: C0 00        CPY  #$00
11FE: 7E 7E 00     ROR  $007E,X
1201: 00           BRK  
1202: 7E 7E 00     ROR  $007E,X
1205: FF           ???  
1206: CF           ???  
1207: 07           ???  
1208: 03           ???  
1209: FF           ???  
120A: CF           ???  
120B: 07           ???  
120C: C0 DD        CPY  #$DD
120E: 02           ???  
120F: 09 25        ORA  #$25
1211: 15 05        ORA  $05,X
1213: 01 0F        ORA  ($0F,X)
1215: 3F           ???  
1216: 80           ???  
1217: 60           RTS  
1218: 58           CLI  
1219: 54           ???  
121A: 50 40        BVC  $125C
121C: F0 FC        BEQ  $121A
121E: FF           ???  
121F: FF           ???  
1220: BF           ???  
1221: 06 0A        ASL  $0A
1223: 25 95        AND  $95
1225: 55 15        EOR  $15,X
1227: 05 3F        ORA  $3F
1229: FF           ???  
122A: 00           BRK  
122B: 80           ???  
122C: 60           RTS  
122D: 50 40        BVC  $126F
122F: 00           BRK  
1230: C0 F0        CPY  #$F0
1232: 02           ???  
1233: 09 05        ORA  #$05
1235: 05 01        ORA  $01
1237: CF           ???  
1238: 03           ???  
1239: 0F           ???  
123A: 80           ???  
123B: 60           RTS  
123C: 50 50        BVC  $128E
123E: 40           RTI  
123F: CF           ???  
1240: 03           ???  
1241: F0 28        BEQ  $126B
1243: 96 55        STX  $55,Y
1245: 55 14        EOR  $14,X
1247: FF           ???  
1248: FF           ???  
1249: 3C           ???  
124A: 00           BRK  
124B: 08           PHP  
124C: 26 15        ROL  $15
124E: 15 04        ORA  $04,X
1250: 3F           ???  
1251: 3F           ???  
1252: FF           ???  
1253: 7D 7D BF     ADC  $BF7D,X
1256: 05 FF        ORA  $FF
1258: FF           ???  
1259: BF           ???  
125A: 06 CF        ASL  $CF
125C: 08           PHP  
125D: FF           ???  
125E: BF           ???  
125F: 06 FF        ASL  $FF
1261: FF           ???  
1262: BF           ???  
1263: 04           ???  
1264: 0A           ASL  
1265: 25 15        AND  $15
1267: 15 85        ORA  $85,X
1269: 6F           ???  
126A: 5B           ???  
126B: 54           ???  
126C: 50 40        BVC  $12AE
126E: F0 FC        BEQ  $126C
1270: 0A           ASL  
1271: E5 95        SBC  $95
1273: 55 15        EOR  $15,X
1275: 05 3F        ORA  $3F
1277: FF           ???  
1278: CF           ???  
1279: 05 AE        ORA  $AE
127B: CF           ???  
127C: 03           ???  
127D: AF           ???  
127E: CF           ???  
127F: 05 FB        ORA  $FB
1281: EF           ???  
1282: EF           ???  
1283: CF           ???  
1284: 01 BF        ORA  ($BF,X)
1286: AA           TAX  
1287: AA           TAX  
1288: CF           ???  
1289: 03           ???  
128A: FF           ???  
128B: CF           ???  
128C: 03           ???  
128D: FB           ???  
128E: AA           TAX  
128F: AA           TAX  
1290: CF           ???  
1291: 03           ???  
1292: FF           ???  
1293: CF           ???  
1294: 03           ???  
1295: AE CF 03     LDX  $03CF
1298: AF           ???  
1299: CF           ???  
129A: 03           ???  
129B: FF           ???  
129C: AA           TAX  
129D: AA           TAX  
129E: CF           ???  
129F: 01 BF        ORA  ($BF,X)
12A1: CF           ???  
12A2: 05 FF        ORA  $FF
12A4: AA           TAX  
12A5: AA           TAX  
12A6: FE FA CF     INC  $CFFA,X
12A9: 04           ???  
12AA: FF           ???  
12AB: AA           TAX  
12AC: AA           TAX  
12AD: CF           ???  
12AE: 05 FF        ORA  $FF
12B0: CF           ???  
12B1: 02           ???  
12B2: BF           ???  
12B3: EF           ???  
12B4: EB           ???  
12B5: FA           ???  
12B6: CF           ???  
12B7: 04           ???  
12B8: FF           ???  
12B9: AA           TAX  
12BA: AA           TAX  
12BB: 15 15        ORA  $15,X
12BD: 04           ???  
12BE: 3F           ???  
12BF: 3F           ???  
12C0: CF           ???  
12C1: 01 BF        ORA  ($BF,X)
12C3: 40           RTI  
12C4: 40           RTI  
12C5: BF           ???  
12C6: 06 08        ASL  $08
12C8: 26 81        ROL  $81
12CA: 6F           ???  
12CB: 5B           ???  
12CC: 57           ???  
12CD: 50 40        BVC  $130F
12CF: F0 FC        BEQ  $12CD
12D1: 4A           LSR  
12D2: E5 95        SBC  $95
12D4: 55 15        EOR  $15,X
12D6: 05 3F        ORA  $3F
12D8: FF           ???  
12D9: BF           ???  
12DA: 04           ???  
12DB: 80           ???  
12DC: 60           RTS  
12DD: 50 50        BVC  $132F
12DF: 28           PLP  
12E0: 96 55        STX  $55,Y
12E2: 55 16        EOR  $16,X
12E4: 39 F5 F5     AND  $F5F5,Y
12E7: BF           ???  
12E8: 03           ???  
12E9: 28           PLP  
12EA: 96 55        STX  $55,Y
12EC: 55 14        EOR  $14,X
12EE: AA           TAX  
12EF: AA           TAX  
12F0: CF           ???  
12F1: 05 FF        ORA  $FF
12F3: FE AA AA     INC  $AAAA,X
12F6: CF           ???  
12F7: 03           ???  
12F8: FF           ???  
12F9: EB           ???  
12FA: AA           TAX  
12FB: BE 00 00     LDX  $0000,Y
12FE: 3C           ???  
12FF: CF           ???  
1300: 04           ???  
1301: 42           ???  
1302: BF           ???  
1303: 03           ???  
1304: CF           ???  
1305: 05 08        ORA  $08
1307: BF           ???  
1308: 03           ???  
1309: 7C           ???  
130A: CF           ???  
130B: 04           ???  
130C: 02           ???  
130D: 3C           ???  
130E: 00           BRK  
130F: 00           BRK  
1310: 7C           ???  
1311: CF           ???  
1312: 04           ???  
1313: 02           ???  
1314: 3C           ???  
1315: 00           BRK  
1316: 00           BRK  
1317: CF           ???  
1318: 05 42        ORA  $42
131A: 3C           ???  
131B: 00           BRK  
131C: 00           BRK  
131D: 3E CF 04     ROL  $04CF,X
1320: 40           RTI  
1321: 3C           ???  
1322: 00           BRK  
1323: 00           BRK  
1324: CF           ???  
1325: 05 40        ORA  $40
1327: 3C           ???  
1328: 00           BRK  
1329: 00           BRK  
132A: 78           SEI  
132B: CF           ???  
132C: 04           ???  
132D: 04           ???  
132E: BF           ???  
132F: 03           ???  
1330: 3C           ???  
1331: CF           ???  
1332: 04           ???  
1333: 42           ???  
1334: 3C           ???  
1335: 00           BRK  
1336: 00           BRK  
1337: 3C           ???  
1338: CF           ???  
1339: 04           ???  
133A: 42           ???  
133B: 3C           ???  
133C: CF           ???  
133D: 05 42        ORA  $42
133F: 3C           ???  
1340: 00           BRK  
1341: 00           BRK  
1342: CF           ???  
1343: 06 08        ASL  $08
1345: 00           BRK  
1346: 00           BRK  
1347: CF           ???  
1348: 05 40        ORA  $40
134A: 3E 00 00     ROL  $0000,X
134D: CF           ???  
134E: 05 02        ORA  $02
1350: 7C           ???  
1351: 00           BRK  
1352: 00           BRK  
1353: CF           ???  
1354: 06 02        ASL  $02
1356: 00           BRK  
1357: 00           BRK  
1358: CF           ???  
1359: 05 02        ORA  $02
135B: 7C           ???  
135C: 00           BRK  
135D: 00           BRK  
135E: CF           ???  
135F: 05 42        ORA  $42
1361: 3C           ???  
1362: 00           BRK  
1363: 00           BRK  
1364: CF           ???  
1365: 06 04        ASL  $04
1367: 00           BRK  
1368: 00           BRK  
1369: CF           ???  
136A: 05 42        ORA  $42
136C: 3C           ???  
136D: 00           BRK  
136E: 00           BRK  
136F: CF           ???  
1370: 06 02        ASL  $02
1372: BF           ???  
1373: 07           ???  
1374: 0C           ???  
1375: BF           ???  
1376: 04           ???  
1377: 0C           ???  
1378: BF           ???  
1379: 05 CF        ORA  $CF
137B: 08           PHP  
137C: F8           SED  
137D: CF           ???  
137E: 08           PHP  
137F: 3F           ???  
1380: CF           ???  
1381: 04           ???  
1382: F8           SED  
1383: CF           ???  
1384: 04           ???  
1385: FF           ???  
1386: CF           ???  
1387: 04           ???  
1388: 3F           ???  
1389: CF           ???  
138A: 04           ???  
138B: FF           ???  
138C: BF           ???  
138D: 04           ???  
138E: CF           ???  
138F: 04           ???  
1390: FF           ???  
1391: 18           CLC  
1392: 1C           ???  
1393: FE FF FF     INC  $FFFF,X
1396: FE 1C 18     INC  $181C,X
1399: 00           BRK  
139A: 28           PLP  
139B: 7C           ???  
139C: 28           PLP  
139D: 7C           ???  
139E: 28           PLP  
139F: 00           BRK  
13A0: 00           BRK  
13A1: 1C           ???  
13A2: 22           ???  
13A3: 49 5D        EOR  #$5D
13A5: 49 22        EOR  #$22
13A7: 1C           ???  
13A8: 00           BRK  
13A9: 41 22        EOR  ($22,X)
13AB: 14           ???  
13AC: 08           PHP  
13AD: 14           ???  
13AE: 22           ???  
13AF: 41 BF        EOR  ($BF,X)
13B1: 03           ???  
13B2: 7C           ???  
13B3: CF           ???  
13B4: 03           ???  
13B5: 54           ???  
13B6: BF           ???  
13B7: 04           ???  
13B8: DB           ???  
13B9: 92           ???  
13BA: DA           ???  
13BB: 52           ???  
13BC: DB           ???  
13BD: 00           BRK  
13BE: C0 C0        CPY  #$C0
13C0: BF           ???  
13C1: 06 38        ASL  $38
13C3: 7C           ???  
13C4: CF           ???  
13C5: 03           ???  
13C6: FE 7C 38     INC  $387C,X
13C9: 00           BRK  
13CA: AA           TAX  
13CB: CF           ???  
13CC: 07           ???  
13CD: FF           ???  
13CE: AA           TAX  
13CF: CF           ???  
13D0: 0F           ???  
13D1: FE DD BF     INC  $BFDD,X
13D4: 08           PHP  
13D5: 55 55        EOR  $55,X
13D7: 95 A9        STA  $A9,X
13D9: A5 95        LDA  $95
13DB: 65 55        ADC  $55
13DD: BF           ???  
13DE: 03           ???  
13DF: 0A           ASL  
13E0: 05 0A        ORA  $0A
13E2: 16 15        ASL  $15,X
13E4: BF           ???  
13E5: 03           ???  
13E6: AA           TAX  
13E7: 95 A9        STA  $A9,X
13E9: A5 95        LDA  $95
13EB: 2A           ROL  
13EC: CF           ???  
13ED: 03           ???  
13EE: 15 CF        ORA  $CF,X
13F0: 04           ???  
13F1: 55 02        EOR  $02,X
13F3: CF           ???  
13F4: 03           ???  
13F5: 01 CF        ORA  ($CF,X)
13F7: 04           ???  
13F8: 05 AA        ORA  $AA
13FA: CF           ???  
13FB: 03           ???  
13FC: 5A           ???  
13FD: 58           CLI  
13FE: 68           PLA  
13FF: 68           PLA  
1400: A8           TAY  
1401: AA           TAX  
1402: CF           ???  
1403: 04           ???  
1404: 55 CF        EOR  $CF,X
1406: 03           ???  
1407: 56 CF        LSR  $CF,X
1409: 03           ???  
140A: A0 CF        LDY  #$CF
140C: 04           ???  
140D: 80           ???  
140E: 00           BRK  
140F: CF           ???  
1410: 04           ???  
1411: 55 CF        EOR  $CF,X
1413: 04           ???  
1414: 15 CF        ORA  $CF,X
1416: 04           ???  
1417: 05 CF        ORA  $CF
1419: 04           ???  
141A: 01 A8        ORA  ($A8,X)
141C: 68           PLA  
141D: 68           PLA  
141E: 58           CLI  
141F: CF           ???  
1420: 03           ???  
1421: 5A           ???  
1422: 56 00        LSR  $00,X
1424: CF           ???  
1425: 04           ???  
1426: 80           ???  
1427: CF           ???  
1428: 04           ???  
1429: A0 5A        LDY  #$5A
142B: CF           ???  
142C: 06 55        ASL  $55
142E: AA           TAX  
142F: CF           ???  
1430: 07           ???  
1431: 55 00        EOR  $00,X
1433: 00           BRK  
1434: A0 68        LDY  #$68
1436: 58           CLI  
1437: 5A           ???  
1438: 56 56        LSR  $56,X
143A: BF           ???  
143B: 03           ???  
143C: AA           TAX  
143D: 56 5A        LSR  $5A,X
143F: CF           ???  
1440: 04           ???  
1441: 56 5A        LSR  $5A,X
1443: 58           CLI  
1444: 68           PLA  
1445: A0 00        LDY  #$00
1447: 00           BRK  
1448: AA           TAX  
1449: CF           ???  
144A: 04           ???  
144B: 55 BF        EOR  $BF,X
144D: 06 CF        ASL  $CF
144F: 05 55        ORA  $55
1451: CF           ???  
1452: 04           ???  
1453: 15 CF        ORA  $CF,X
1455: 04           ???  
1456: 55 00        EOR  $00,X
1458: CF           ???  
1459: 03           ???  
145A: 01 CF        ORA  ($CF,X)
145C: 04           ???  
145D: 05 56        ORA  $56
145F: CF           ???  
1460: 03           ???  
1461: 5A           ???  
1462: 58           CLI  
1463: CF           ???  
1464: 03           ???  
1465: 68           PLA  
1466: CF           ???  
1467: 05 55        ORA  $55
1469: CF           ???  
146A: 03           ???  
146B: 56 AA        LSR  $AA,X
146D: CF           ???  
146E: 03           ???  
146F: 55 CF        EOR  $CF,X
1471: 04           ???  
1472: 15 0A        ORA  $0A,X
1474: CF           ???  
1475: 03           ???  
1476: 05 CF        ORA  $CF
1478: 04           ???  
1479: 01 CF        ORA  ($CF,X)
147B: 07           ???  
147C: 55 AA        EOR  $AA,X
147E: 2A           ROL  
147F: 2A           ROL  
1480: 3F           ???  
1481: 3F           ???  
1482: CF           ???  
1483: 04           ???  
1484: FF           ???  
1485: 02           ???  
1486: 02           ???  
1487: 03           ???  
1488: 03           ???  
1489: CF           ???  
148A: 04           ???  
148B: 0F           ???  
148C: AA           TAX  
148D: AA           TAX  
148E: CF           ???  
148F: 06 FF        ASL  $FF
1491: AA           TAX  
1492: AA           TAX  
1493: FE FE FA     INC  $FAFE,X
1496: CF           ???  
1497: 03           ???  
1498: F8           SED  
1499: CF           ???  
149A: 04           ???  
149B: A0 CF        LDY  #$CF
149D: 04           ???  
149E: 80           ???  
149F: BF           ???  
14A0: 04           ???  
14A1: CF           ???  
14A2: 04           ???  
14A3: 80           ???  
14A4: AA           TAX  
14A5: AA           TAX  
14A6: CF           ???  
14A7: 06 FA        ASL  $FA
14A9: CF           ???  
14AA: 03           ???  
14AB: A0 F7        LDY  #$F7
14AD: C7           ???  
14AE: C9 C2        CMP  #$C2
14B0: C0 54        CPY  #$54
14B2: 75 CF        ADC  $CF,X
14B4: 03           ???  
14B5: FD FA E8     SBC  $E8FA,X
14B8: A0 AA        LDY  #$AA
14BA: AA           TAX  
14BB: FF           ???  
14BC: FF           ???  
14BD: CF           ???  
14BE: 04           ???  
14BF: 3F           ???  
14C0: 0A           ASL  
14C1: 0A           ASL  
14C2: 0F           ???  
14C3: 0F           ???  
14C4: CF           ???  
14C5: 04           ???  
14C6: 03           ???  
14C7: AA           TAX  
14C8: AA           TAX  
14C9: EA           NOP  
14CA: CF           ???  
14CB: 04           ???  
14CC: FA           ???  
14CD: FE 00 02     INC  $0200,X
14D0: 0A           ASL  
14D1: 3F           ???  
14D2: CF           ???  
14D3: 04           ???  
14D4: FF           ???  
14D5: BF           ???  
14D6: 05 03        ORA  $03
14D8: 0F           ???  
14D9: 3F           ???  
14DA: FE AA AA     INC  $AAAA,X
14DD: FA           ???  
14DE: E8           INX  
14DF: A0 80        LDY  #$80
14E1: 00           BRK  
14E2: A8           TAY  
14E3: A0 80        LDY  #$80
14E5: BF           ???  
14E6: 05 CF        ORA  $CF
14E8: 04           ???  
14E9: A0 80        LDY  #$80
14EB: 83           ???  
14EC: 8F           ???  
14ED: FF           ???  
14EE: FF           ???  
14EF: AA           TAX  
14F0: AA           TAX  
14F1: CF           ???  
14F2: 03           ???  
14F3: FF           ???  
14F4: FE FA 00     INC  $00FA,X
14F7: 03           ???  
14F8: 0E 3E CF     ASL  $CF3E
14FB: 04           ???  
14FC: FE AA AA     INC  $AAAA,X
14FF: E0 A0        CPX  #$A0
1501: CF           ???  
1502: 04           ???  
1503: 80           ???  
1504: AA           TAX  
1505: AA           TAX  
1506: BF           ???  
1507: 09 80        ORA  #$80
1509: 80           ???  
150A: A0 E0        LDY  #$E0
150C: E0 A8        CPX  #$A8
150E: A8           TAY  
150F: F8           SED  
1510: F8           SED  
1511: FA           ???  
1512: CF           ???  
1513: 03           ???  
1514: FE 80 A8     INC  $A880,X
1517: EA           NOP  
1518: FE CF 04     INC  $04CF,X
151B: FF           ???  
151C: BF           ???  
151D: 03           ???  
151E: 03           ???  
151F: 0F           ???  
1520: 3F           ???  
1521: FF           ???  
1522: FF           ???  
1523: 02           ???  
1524: BF           ???  
1525: 08           PHP  
1526: 0A           ASL  
1527: AF           ???  
1528: CF           ???  
1529: 05 FF        ORA  $FF
152B: 0A           ASL  
152C: 0A           ASL  
152D: 0F           ???  
152E: 0F           ???  
152F: CF           ???  
1530: 04           ???  
1531: 3F           ???  
1532: AA           TAX  
1533: AA           TAX  
1534: CF           ???  
1535: 06 FF        ASL  $FF
1537: AA           TAX  
1538: AA           TAX  
1539: CF           ???  
153A: 03           ???  
153B: FF           ???  
153C: CF           ???  
153D: 03           ???  
153E: 3F           ???  
153F: 2A           ROL  
1540: 2A           ROL  
1541: 3F           ???  
1542: CF           ???  
1543: 03           ???  
1544: 0F           ???  
1545: 03           ???  
1546: 03           ???  
1547: A0 BA        LDY  #$BA
1549: CF           ???  
154A: 06 FF        ASL  $FF
154C: 00           BRK  
154D: 00           BRK  
154E: 80           ???  
154F: AA           TAX  
1550: FB           ???  
1551: CF           ???  
1552: 03           ???  
1553: FF           ???  
1554: CF           ???  
1555: 06 55        ASL  $55
1557: D5 FF        CMP  $FF,X
1559: AA           TAX  
155A: AA           TAX  
155B: FF           ???  
155C: FE FE FA     INC  $FAFE,X
155F: E8           INX  
1560: A0 BF        LDY  #$BF
1562: 04           ???  
1563: C0 CF        CPY  #$CF
1565: 03           ???  
1566: E0 80        CPX  #$80
1568: 80           ???  
1569: BF           ???  
156A: 06 AA        ASL  $AA
156C: AA           TAX  
156D: 0F           ???  
156E: 0F           ???  
156F: 03           ???  
1570: 03           ???  
1571: 00           BRK  
1572: 00           BRK  
1573: F0 BF        BEQ  $1534
1575: 07           ???  
1576: A0 80        LDY  #$80
1578: BF           ???  
1579: 06 AA        ASL  $AA
157B: AA           TAX  
157C: FE FA F8     INC  $F8FA,X
157F: CF           ???  
1580: 05 E0        ORA  $E0
1582: CF           ???  
1583: 0A           ASL  
1584: 80           ???  
1585: CF           ???  
1586: 04           ???  
1587: E0 02        CPX  #$02
1589: 0A           ASL  
158A: 2F           ???  
158B: AF           ???  
158C: CF           ???  
158D: 03           ???  
158E: FF           ???  
158F: FC           ???  
1590: BF           ???  
1591: 04           ???  
1592: 0F           ???  
1593: 0F           ???  
1594: 3F           ???  
1595: 3F           ???  
1596: AA           TAX  
1597: AA           TAX  
1598: CF           ???  
1599: 06 FE        ASL  $FE
159B: AA           TAX  
159C: AA           TAX  
159D: FA           ???  
159E: F8           SED  
159F: F8           SED  
15A0: E8           INX  
15A1: E0 E0        CPX  #$E0
15A3: AA           TAX  
15A4: AA           TAX  
15A5: FF           ???  
15A6: FE FA E8     INC  $E8FA,X
15A9: A0 80        LDY  #$80
15AB: AA           TAX  
15AC: AA           TAX  
15AD: CF           ???  
15AE: 05 FF        ORA  $FF
15B0: FA           ???  
15B1: FF           ???  
15B2: 3F           ???  
15B3: CF           ???  
15B4: 03           ???  
15B5: 0F           ???  
15B6: CF           ???  
15B7: 03           ???  
15B8: 03           ???  
15B9: 02           ???  
15BA: 02           ???  
15BB: 03           ???  
15BC: 0F           ???  
15BD: 0F           ???  
15BE: 3F           ???  
15BF: FF           ???  
15C0: FF           ???  
15C1: BF           ???  
15C2: 07           ???  
15C3: 03           ???  
15C4: 02           ???  
15C5: 02           ???  
15C6: BF           ???  
15C7: 06 AA        ASL  $AA
15C9: AA           TAX  
15CA: 3F           ???  
15CB: 0F           ???  
15CC: 0F           ???  
15CD: CF           ???  
15CE: 03           ???  
15CF: 03           ???  
15D0: CF           ???  
15D1: 06 55        ASL  $55
15D3: 56 A9        LSR  $A9,X
15D5: 2A           ROL  
15D6: 15 CF        ORA  $CF,X
15D8: 03           ???  
15D9: 55 BF        EOR  $BF,X
15DB: 0B           ???  
15DC: 01 05        ORA  ($05,X)
15DE: 15 55        ORA  $55,X
15E0: 55 56        EOR  $56,X
15E2: 5A           ???  
15E3: A8           TAY  
15E4: A8           TAY  
15E5: 5A           ???  
15E6: 56 55        LSR  $55,X
15E8: 55 15        EOR  $15,X
15EA: 05 01        ORA  $01
15EC: A0 A0        LDY  #$A0
15EE: BF           ???  
15EF: 06 CF        ASL  $CF
15F1: 0E 55 CF     ASL  $CF55
15F4: 03           ???  
15F5: 56 55        LSR  $55,X
15F7: 95 A9        STA  $A9,X
15F9: A5 95        LDA  $95
15FB: 65 55        ADC  $55
15FD: 65 55        ADC  $55
15FF: 55 5A        EOR  $5A,X
1601: 56 55        LSR  $55,X
1603: 56 55        LSR  $55,X
1605: 16 15        ASL  $15,X
1607: 15 29        ORA  $29,X
1609: A5 95        LDA  $95
160B: 65 55        ADC  $55
160D: AA           TAX  
160E: 55 55        EOR  $55,X
1610: A5 95        LDA  $95
1612: 55 95        EOR  $95,X
1614: CF           ???  
1615: 04           ???  
1616: 55 5A        EOR  $5A,X
1618: 56 55        LSR  $55,X
161A: 56 55        LSR  $55,X
161C: 56 5A        LSR  $5A,X
161E: 9A           TXS  
161F: AA           TAX  
1620: A8           TAY  
1621: A8           TAY  
1622: 68           PLA  
1623: 68           PLA  
1624: BF           ???  
1625: 03           ???  
1626: AA           TAX  
1627: 55 5A        EOR  $5A,X
1629: 56 55        LSR  $55,X
162B: BF           ???  
162C: 03           ???  
162D: 0A           ASL  
162E: 09 25        ORA  #$25
1630: 19 15 CF     ORA  $CF15,Y
1633: 03           ???  
1634: 55 5A        EOR  $5A,X
1636: 56 55        LSR  $55,X
1638: 56 56        LSR  $56,X
163A: 55 55        EOR  $55,X
163C: 95 A9        STA  $A9,X
163E: A5 96        LDA  $96
1640: 66 56        ROR  $56
1642: 00           BRK  
1643: FF           ???  
1644: 55 BF        EOR  $BF,X
1646: 03           ???  
1647: FF           ???  
1648: 55 CF        EOR  $CF,X
164A: 03           ???  
164B: 01 02        ORA  ($02,X)
164D: 06 05        ASL  $05
164F: 06 05        ASL  $05
1651: BF           ???  
1652: 03           ???  
1653: FF           ???  
1654: 55 BF        EOR  $BF,X
1656: 0E 95 CF     ASL  $CF95
1659: 04           ???  
165A: 55 BF        EOR  $BF,X
165C: 03           ???  
165D: AA           TAX  
165E: 6A           ROR  
165F: 59 66 55     EOR  $5566,Y
1662: BF           ???  
1663: 10 FF        BPL  $1664
1665: AA           TAX  
1666: 2A           ROL  
1667: BF           ???  
1668: 05 FE        ORA  $FE
166A: AA           TAX  
166B: A8           TAY  
166C: BF           ???  
166D: 05 FF        ORA  $FF
166F: CF           ???  
1670: 03           ???  
1671: AA           TAX  
1672: BF           ???  
1673: 04           ???  
1674: EA           NOP  
1675: AA           TAX  
1676: A8           TAY  
1677: A0 50        LDY  #$50
1679: BF           ???  
167A: 03           ???  
167B: E0 CF        CPX  #$CF
167D: 03           ???  
167E: A0 50        LDY  #$50
1680: BF           ???  
1681: 03           ???  
1682: 02           ???  
1683: 0E 3F 3F     ASL  $3F3F
1686: FD F6 FA     SBC  $FAF6,X
1689: FA           ???  
168A: AA           TAX  
168B: AA           TAX  
168C: 5F           ???  
168D: 6F           ???  
168E: AF           ???  
168F: CF           ???  
1690: 01 BF        ORA  ($BF,X)
1692: FF           ???  
1693: FF           ???  
1694: 80           ???  
1695: A0 CF        LDY  #$CF
1697: 03           ???  
1698: F4           ???  
1699: D4           ???  
169A: D0 50        BNE  $16EC
169C: AA           TAX  
169D: AA           TAX  
169E: CF           ???  
169F: 06 FF        ASL  $FF
16A1: BF           ???  
16A2: 04           ???  
16A3: 03           ???  
16A4: 03           ???  
16A5: 0F           ???  
16A6: 3F           ???  
16A7: AD A4 F4     LDA  $F4A4
16AA: D0 40        BNE  $16EC
16AC: 40           RTI  
16AD: 00           BRK  
16AE: 00           BRK  
16AF: 2A           ROL  
16B0: AA           TAX  
16B1: CF           ???  
16B2: 03           ???  
16B3: FF           ???  
16B4: CF           ???  
16B5: 03           ???  
16B6: FD BF 03     SBC  $03BF,X
16B9: CF           ???  
16BA: 05 03        ORA  $03
16BC: FF           ???  
16BD: FF           ???  
16BE: 2F           ???  
16BF: 2A           ROL  
16C0: 0A           ASL  
16C1: BF           ???  
16C2: 03           ???  
16C3: 55 FF        EOR  $FF,X
16C5: FF           ???  
16C6: AA           TAX  
16C7: AA           TAX  
16C8: BF           ???  
16C9: 03           ???  
16CA: AA           TAX  
16CB: AA           TAX  
16CC: 5F           ???  
16CD: 6F           ???  
16CE: CF           ???  
16CF: 03           ???  
16D0: AB           ???  
16D1: AA           TAX  
16D2: 40           RTI  
16D3: 40           RTI  
16D4: D0 D0        BNE  $16A6
16D6: F4           ???  
16D7: F4           ???  
16D8: FD FD BF     SBC  $BFFD,X
16DB: 03           ???  
16DC: 10 34        BPL  $1712
16DE: FD D4 D0     SBC  $D0D4,X
16E1: CF           ???  
16E2: 03           ???  
16E3: FF           ???  
16E4: AA           TAX  
16E5: A8           TAY  
16E6: BF           ???  
16E7: 03           ???  
16E8: D0 D0        BNE  $16BA
16EA: F4           ???  
16EB: FD BF 04     SBC  $04BF,X
16EE: FF           ???  
16EF: CF           ???  
16F0: 03           ???  
16F1: AA           TAX  
16F2: 55 BF        EOR  $BF,X
16F4: 03           ???  
16F5: DD 00 00     CMP  $0000,X
16F8: 02           ???  
16F9: 03           ???  
16FA: 5F           ???  
16FB: 03           ???  
16FC: 5F           ???  
16FD: 03           ???  
16FE: 5F           ???  
16FF: 03           ???  
1700: 10 20        BPL  $1722
1702: 9E           ???  
1703: 00           BRK  
1704: 5B           ???  
1705: 5A           ???  
1706: 59 5A 59     EOR  $595A,Y
1709: 5A           ???  
170A: 59 5A 5E     EOR  $5E5A,Y
170D: A1 00        LDA  ($00,X)
170F: 64           ???  
1710: 01 61        ORA  ($61,X)
1712: 08           PHP  
1713: A4 00        LDY  $00
1715: 5B           ???  
1716: 5D 5E 00     EOR  $005E,X
1719: 52           ???  
171A: 12           ???  
171B: 12           ???  
171C: 55 0F        EOR  $0F,X
171E: 00           BRK  
171F: 00           BRK  
1720: 1B           ???  
1721: 1E 1D 21     ASL  $211D,X
1724: 00           BRK  
1725: 00           BRK  
1726: 33           ???  
1727: 35 1D        AND  $1D,X
1729: 32           ???  
172A: 30 00        BMI  $172C
172C: 00           BRK  
172D: 1B           ???  
172E: 1E 00 28     ASL  $2800,X
1731: 2D CF 03     AND  $03CF
1734: 63           ???  
1735: 87           ???  
1736: 00           BRK  
1737: 15 5D        ORA  $5D,X
1739: 62           ???  
173A: 08           PHP  
173B: 60           RTS  
173C: 67           ???  
173D: 68           PLA  
173E: 67           ???  
173F: 54           ???  
1740: 11 00        ORA  ($00),Y
1742: 1C           ???  
1743: 1D 1F 1D     ORA  $1D1F,X
1746: 21 00        AND  ($00,X)
1748: 36 43        ROL  $43,X
174A: 42           ???  
174B: 34           ???  
174C: 40           RTI  
174D: 31 00        AND  ($00),Y
174F: 1C           ???  
1750: 1D 2B 27     ORA  $272B,X
1753: 2C 29 84     BIT  $8429
1756: 65 86        ADC  $86
1758: 00           BRK  
1759: 04           ???  
175A: 0E 06 00     ASL  $0006
175D: 04           ???  
175E: 06 18        ASL  $18
1760: 0B           ???  
1761: BF           ???  
1762: 03           ???  
1763: 1B           ???  
1764: CF           ???  
1765: 03           ???  
1766: 37           ???  
1767: 21 00        AND  ($00,X)
1769: 37           ???  
176A: 44           ???  
176B: BF           ???  
176C: 05 1B        ORA  $1B
176E: 37           ???  
176F: 37           ???  
1770: 21 2A        AND  ($2A,X)
1772: BF           ???  
1773: 0A           ASL  
1774: 05 0E        ORA  $0E
1776: 07           ???  
1777: 1F           ???  
1778: 05 0E        ORA  $0E
177A: 1F           ???  
177B: 0A           ASL  
177C: 0E 0C 00     ASL  $000C
177F: 1C           ???  
1780: 1D 1F 00     ORA  $001F,X
1783: 37           ???  
1784: 21 00        AND  ($00,X)
1786: 38           SEC  
1787: 45 00        EOR  $00
1789: 00           BRK  
178A: 4D 49 1C     EOR  $1C49
178D: 1D 1F 37     ORA  $371F,X
1790: 21 CF        AND  ($CF,X)
1792: 04           ???  
1793: 65 BF        ADC  $BF
1795: 07           ???  
1796: 04           ???  
1797: 0E 06 00     ASL  $0006
179A: 04           ???  
179B: 06 00        ASL  $00
179D: 00           BRK  
179E: 18           CLC  
179F: 0B           ???  
17A0: 00           BRK  
17A1: 1B           ???  
17A2: 1E 00 00     ASL  $0000,X
17A5: 37           ???  
17A6: 21 00        AND  ($00,X)
17A8: 39 CF 03     AND  $03CF,Y
17AB: 37           ???  
17AC: 4A           LSR  
17AD: 42           ???  
17AE: 1B           ???  
17AF: 1E 00 37     ASL  $3700,X
17B2: 21 CF        AND  ($CF,X)
17B4: 06 63        ASL  $63
17B6: BF           ???  
17B7: 05 B2        ORA  $B2
17B9: 00           BRK  
17BA: 1B           ???  
17BB: 37           ???  
17BC: 37           ???  
17BD: 1E 00 00     ASL  $0000,X
17C0: 1B           ???  
17C1: 1E 00 00     ASL  $0000,X
17C4: 1B           ???  
17C5: CF           ???  
17C6: 03           ???  
17C7: 37           ???  
17C8: 1E 00 1B     ASL  $1B00,X
17CB: 1E BF 03     ASL  $03BF,X
17CE: 36 37        ROL  $37,X
17D0: 37           ???  
17D1: 30 BF        BMI  $1792
17D3: 0E 1C 37     ASL  $371C
17D6: 2E 2F 56     ROL  $562F
17D9: 00           BRK  
17DA: 1C           ???  
17DB: 1D 1F 00     ORA  $001F,X
17DE: 1C           ???  
17DF: 1D 1F 83     ORA  $831F,X
17E2: 00           BRK  
17E3: 1C           ???  
17E4: 1D 1F 00     ORA  $001F,X
17E7: 00           BRK  
17E8: 1C           ???  
17E9: 1E 00 50     ASL  $5000,X
17EC: 31 84        AND  ($84),Y
17EE: 65 85        ADC  $85
17F0: 00           BRK  
17F1: 70 71        BVS  $1864
17F3: 72           ???  
17F4: 00           BRK  
17F5: 00           BRK  
17F6: 1B           ???  
17F7: 1D 1D 1E     ORA  $1E1D,X
17FA: 00           BRK  
17FB: 00           BRK  
17FC: 1B           ???  
17FD: 1E 00 00     ASL  $0000,X
1800: 1B           ???  
1801: 1D 1D 1E     ORA  $1E1D,X
1804: 00           BRK  
1805: 00           BRK  
1806: 1B           ???  
1807: 1E 83 00     ASL  $0083,X
180A: 1B           ???  
180B: 1F           ???  
180C: 00           BRK  
180D: 4F           ???  
180E: 48           PHA  
180F: 84 63        STY  $63
1811: 84 00        STY  $00
1813: 74           ???  
1814: 73           ???  
1815: 75 00        ADC  $00,X
1817: 00           BRK  
1818: 1C           ???  
1819: 1D 2E 2F     ORA  $2F2E,X
181C: 56 00        LSR  $00,X
181E: 1C           ???  
181F: 1D 1F 00     ORA  $001F,X
1822: 1C           ???  
1823: 1D 1F 83     ORA  $831F,X
1826: 00           BRK  
1827: 1C           ???  
1828: 1D 1F 00     ORA  $001F,X
182B: 00           BRK  
182C: 1C           ???  
182D: 1E 00 4E     ASL  $4E00,X
1830: 4D 49 83     EOR  $8349
1833: 65 84        ADC  $84
1835: 00           BRK  
1836: 77           ???  
1837: 76 7A        ROR  $7A,X
1839: 7B           ???  
183A: 7C           ???  
183B: 00           BRK  
183C: 1B           ???  
183D: 1E 84 00     ASL  $0084,X
1840: 1B           ???  
1841: 1E 00 00     ASL  $0000,X
1844: 1B           ???  
1845: 83           ???  
1846: 1D 1E 00     ORA  $001E,X
1849: 1B           ???  
184A: 1D 1D 1E     ORA  $1E1D,X
184D: 00           BRK  
184E: 1B           ???  
184F: 1D 1D 4B     ORA  $4B1D,X
1852: 4A           LSR  
1853: 83           ???  
1854: 63           ???  
1855: 86 00        STX  $00
1857: 78           SEI  
1858: 79 7D 7E     ADC  $7E7D,Y
185B: 00           BRK  
185C: 7F           ???  
185D: 6F           ???  
185E: 84 00        STY  $00
1860: 7F           ???  
1861: 6F           ???  
1862: 00           BRK  
1863: 00           BRK  
1864: 84 7F        STY  $7F
1866: 6F           ???  
1867: 00           BRK  
1868: 83           ???  
1869: 7F           ???  
186A: 6F           ???  
186B: 00           BRK  
186C: 83           ???  
186D: 7F           ???  
186E: 6E 83 65     ROR  $6583
1871: 84 00        STY  $00
1873: FF           ???  
1874: 00           BRK  
1875: 13           ???  
1876: 05 16        ORA  $16
1878: 05 0E        ORA  $0E
187A: 00           BRK  
187B: 15 10        ORA  $10,X
187D: 00           BRK  
187E: 00           BRK  
187F: 1C           ???  
1880: 24 23        BIT  $23
1882: 20 BF 04     JSR  $04BF
1885: FF           ???  
1886: 00           BRK  
1887: 00           BRK  
1888: 08           PHP  
1889: 09 00        ORA  #$00
188B: 10 05        BPL  $1892
188D: 0B           ???  
188E: 0F           ???  
188F: 00           BRK  
1890: 01 0E        ORA  ($0E,X)
1892: 04           ???  
1893: 00           BRK  
1894: 13           ???  
1895: 23           ???  
1896: BF           ???  
1897: 04           ???  
1898: FF           ???  
1899: 00           BRK  
189A: 02           ???  
189B: 19 00 14     ORA  $1400,Y
189E: 09 07        ORA  #$07
18A0: 05 12        ORA  $12
18A2: 13           ???  
18A3: 00           BRK  
18A4: 1C           ???  
18A5: 24 23        BIT  $23
18A7: 1E FF 03     ASL  $03FF,X
18AA: 0F           ???  
18AB: 0E 16 05     ASL  $0516
18AE: 12           ???  
18AF: 13           ???  
18B0: 09 0F        ORA  #$0F
18B2: 0E 00 02     ASL  $0200
18B5: 19 FF 0A     ORA  $0AFF,Y
18B8: 0F           ???  
18B9: 05 00        ORA  $00
18BB: 13           ???  
18BC: 09 0D        ORA  #$0D
18BE: 0B           ???  
18BF: 0F           ???  
18C0: FF           ???  
18C1: 04           ???  
18C2: 01 0E        ORA  ($0E,X)
18C4: 00           BRK  
18C5: 04           ???  
18C6: 01 0E        ORA  ($0E,X)
18C8: 08           PHP  
18C9: 0F           ???  
18CA: 06 FF        ASL  $FF
18CC: 0D 01 14     ORA  $1401
18CF: 14           ???  
18D0: 00           BRK  
18D1: 04           ???  
18D2: 05 03        ORA  $03
18D4: 0B           ???  
18D5: 05 12        ORA  $12
18D7: FF           ???  
18D8: BF           ???  
18D9: 03           ???  
18DA: 7D 00 0C     ADC  $0C00,X
18DD: 05 16        ORA  $16
18DF: 05 0C        ORA  $0C
18E1: 00           BRK  
18E2: 0F           ???  
18E3: 06 00        ASL  $00
18E5: 04           ???  
18E6: 09 06        ORA  #$06
18E8: 06 09        ASL  $09
18EA: 03           ???  
18EB: 15 0C        ORA  $0C,X
18ED: 14           ???  
18EE: 19 84 00     ORA  $0084,Y
18F1: 05 01        ORA  $01
18F3: 13           ???  
18F4: 19 B5 00     ORA  $00B5,Y
18F7: 0E 15 0D     ASL  $0D15
18FA: 02           ???  
18FB: 05 12        ORA  $12
18FD: 00           BRK  
18FE: 0F           ???  
18FF: 06 00        ASL  $00
1901: 10 0C        BPL  $190F
1903: 01 19        ORA  ($19,X)
1905: 05 12        ORA  $12
1907: 13           ???  
1908: 89           ???  
1909: 00           BRK  
190A: 1C           ???  
190B: B5 00        LDA  $00,X
190D: 0E 15 0D     ASL  $0D15
1910: 02           ???  
1911: 05 12        ORA  $12
1913: 00           BRK  
1914: 0F           ???  
1915: 06 00        ASL  $00
1917: 10 01        BPL  $191A
1919: 12           ???  
191A: 14           ???  
191B: 09 03        ORA  #$03
191D: 09 10        ORA  #$10
191F: 01 0E        ORA  ($0E,X)
1921: 14           ???  
1922: 13           ???  
1923: 84 00        STY  $00
1925: 1C           ???  
1926: B5 00        LDA  $00,X
1928: 0B           ???  
1929: 05 19        ORA  $19
192B: 02           ???  
192C: 0F           ???  
192D: 01 12        ORA  ($12,X)
192F: 04           ???  
1930: FF           ???  
1931: 05 01        ORA  $01
1933: 13           ???  
1934: 19 89 00     ORA  $0089,Y
1937: FF           ???  
1938: 0E 0F 12     ASL  $120F
193B: 0D 01 0C     ORA  $0C01
193E: 87           ???  
193F: 00           BRK  
1940: FF           ???  
1941: 04           ???  
1942: 09 06        ORA  #$06
1944: 06 09        ASL  $09
1946: 03           ???  
1947: 15 0C        ORA  $0C,X
1949: 14           ???  
194A: 84 00        STY  $00
194C: FF           ???  
194D: 01 17        ORA  ($17,X)
194F: 05 13        ORA  $13
1951: 0F           ???  
1952: 0D 05 86     ORA  $8605
1955: 00           BRK  
1956: FF           ???  
1957: 0B           ???  
1958: 05 19        ORA  $19
195A: 02           ???  
195B: 0F           ???  
195C: 01 12        ORA  ($12,X)
195E: 04           ???  
195F: FF           ???  
1960: 11 15        ORA  ($15),Y
1962: 09 03        ORA  #$03
1964: 0B           ???  
1965: 13           ???  
1966: 08           PHP  
1967: 2E FF B4     ROL  $B4FF
196A: B0 AC        BCS  $1918
196C: AA           TAX  
196D: A8           TAY  
196E: A6 A4        LDX  $A4
1970: A2 A0        LDX  #$A0
1972: 9C           ???  
1973: 98           TYA  
1974: 94 A2        STY  $A2,X
1976: A3           ???  
1977: 97           ???  
1978: 9D 81 A2     STA  $A281,X
197B: 78           SEI  
197C: B9 82 BD     LDA  $BD82,Y
197F: 96 C2        STX  $C2,Y
1981: A3           ???  
1982: BC A8 B8     LDY  $B8A8,X
1985: 96 77        STX  $77,Y
1987: 72           ???  
1988: 75 97        ADC  $97,X
198A: AF           ???  
198B: D0 D0        BNE  $195D
198D: B9 CF 03     LDA  $03CF,Y
1990: 98           TYA  
1991: FE 09 FE     INC  $FE09,X
1994: 09 FE        ORA  #$FE
1996: 09 E6        ORA  #$E6
1998: 09 A8        ORA  #$A8
199A: 08           PHP  
199B: FF           ???  
199C: 12           ???  
199D: 01 0E        ORA  ($0E,X)
199F: 0B           ???  
19A0: 00           BRK  
19A1: 09 13        ORA  #$13
19A3: FF           ???  
19A4: 00           BRK  
19A5: 28           PLP  
19A6: 50 78        BVC  $1A20
19A8: FE 00 FE     INC  $FE00,X
19AB: 00           BRK  
19AC: FE 00 FE     INC  $FE00,X
19AF: 00           BRK  
19B0: FE 00 FE     INC  $FE00,X
19B3: 00           BRK  
19B4: 84 00        STY  $00
19B6: FF           ???  
19B7: FE 01 FE     INC  $FE01,X
19BA: 01 FE        ORA  ($FE,X)
19BC: 01 FE        ORA  ($FE,X)
19BE: 01 90        ORA  ($90,X)
19C0: 01 FF        ORA  ($FF,X)
19C2: 13           ???  
19C3: 14           ???  
19C4: 01 12        ORA  ($12,X)
19C6: 14           ???  
19C7: FF           ???  
19C8: 06 0F        ASL  $0F
19CA: 15 0C        ORA  $0C,X
19CC: 00           BRK  
19CD: FF           ???  
19CE: 00           BRK  
19CF: 01 02        ORA  ($02,X)
19D1: 04           ???  
19D2: 08           PHP  
19D3: 08           PHP  
19D4: 0A           ASL  
19D5: 0A           ASL  
19D6: BF           ???  
19D7: 04           ???  
19D8: FF           ???  
19D9: FF           ???  
19DA: BF           ???  
19DB: 04           ???  
19DC: CF           ???  
19DD: 04           ???  
19DE: FF           ???  
19DF: BF           ???  
19E0: 04           ???  
19E1: 02           ???  
19E2: 06 02        ASL  $02
19E4: 06 CF        ASL  $CF
19E6: 04           ???  
19E7: 01 BF        ORA  ($BF,X)
19E9: 08           PHP  
19EA: 20 20 38     JSR  $3820
19ED: 38           SEC  
19EE: 20 20 38     JSR  $3820
19F1: 38           SEC  
19F2: BF           ???  
19F3: 08           PHP  
19F4: 88           DEY  
19F5: C8           INY  
19F6: 88           DEY  
19F7: C8           INY  
19F8: 9D DD 9D     STA  $9DDD,X
19FB: DD BF 14     CMP  $14BF,X
19FE: 83           ???  
19FF: FC           ???  
1A00: FB           ???  
1A01: FA           ???  
1A02: F9 F8 F7     SBC  $F7F8,Y
1A05: F6 F5        INC  $F5,X
1A07: F3           ???  
1A08: F2           ???  
1A09: F1 EF        SBC  ($EF),Y
1A0B: ED EC EA     SBC  $EAEC
1A0E: E8           INX  
1A0F: E6 E4        INC  $E4
1A11: E2           ???  
1A12: E0 DE        CPX  #$DE
1A14: DB           ???  
1A15: D9 D7 D4     CMP  $D4D7,Y
1A18: D2           ???  
1A19: CF           ???  
1A1A: 01 CF        ORA  ($CF,X)
1A1C: CC CA C7     CPY  $C7CA
1A1F: C4 C1        CPY  $C1
1A21: BE BB B8     LDX  $B8BB,Y
1A24: B5 B2        LDA  $B2,X
1A26: AF           ???  
1A27: AB           ???  
1A28: A8           TAY  
1A29: A5 A1        LDA  $A1
1A2B: 9E           ???  
1A2C: 9A           TXS  
1A2D: 96 93        STX  $93,Y
1A2F: 8F           ???  
1A30: 8B           ???  
1A31: 88           DEY  
1A32: 84 80        STY  $80
1A34: 7C           ???  
1A35: 78           SEI  
1A36: 74           ???  
1A37: 70 6C        BVS  $1AA5
1A39: 68           PLA  
1A3A: 64           ???  
1A3B: 60           RTS  
1A3C: 5C           ???  
1A3D: 58           CLI  
1A3E: 53           ???  
1A3F: 4F           ???  
1A40: 4B           ???  
1A41: 47           ???  
1A42: 42           ???  
1A43: 3E 3A 35     ROL  $353A,X
1A46: 31 2C        AND  ($2C),Y
1A48: 46 46        LSR  $46
1A4A: 47           ???  
1A4B: 47           ???  
1A4C: CF           ???  
1A4D: 04           ???  
1A4E: 48           PHA  
1A4F: 47           ???  
1A50: 47           ???  
1A51: 46 46        LSR  $46
1A53: 01 03        ORA  ($03,X)
1A55: 05 07        ORA  $07
1A57: 09 0B        ORA  #$0B
1A59: 0B           ???  
1A5A: 09 07        ORA  #$07
1A5C: 05 03        ORA  $03
1A5E: 01 02        ORA  ($02,X)
1A60: 04           ???  
1A61: 06 08        ASL  $08
1A63: 0A           ASL  
1A64: 0C           ???  
1A65: 0C           ???  
1A66: 0A           ASL  
1A67: 08           PHP  
1A68: 06 04        ASL  $04
1A6A: 02           ???  
1A6B: 0D 0F 11     ORA  $110F
1A6E: 13           ???  
1A6F: 15 17        ORA  $17,X
1A71: 0D 0F 11     ORA  $110F
1A74: 13           ???  
1A75: 15 17        ORA  $17,X
1A77: 0E 10 12     ASL  $1210
1A7A: 14           ???  
1A7B: 16 18        ASL  $18,X
1A7D: 0E 10 12     ASL  $1210
1A80: 14           ???  
1A81: 16 18        ASL  $18,X
1A83: F8           SED  
1A84: 00           BRK  
1A85: FF           ???  
1A86: F8           SED  
1A87: 00           BRK  
1A88: FF           ???  
1A89: A8           TAY  
1A8A: 01 FF        ORA  ($FF,X)
1A8C: A8           TAY  
1A8D: 00           BRK  
1A8E: FF           ???  
1A8F: F8           SED  
1A90: 00           BRK  
1A91: FF           ???  
1A92: A8           TAY  
1A93: 4D F8 00     EOR  $00F8
1A96: FF           ???  
1A97: AD 00 1C     LDA  $1C00
1A9A: 1B           ???  
1A9B: 98           TYA  
1A9C: 00           BRK  
1A9D: 1D 1B 98     ORA  $981B,X
1AA0: 00           BRK  
1AA1: 1E 1B 98     ASL  $981B,X
1AA4: 00           BRK  
1AA5: 1F           ???  
1AA6: 1B           ???  
1AA7: 98           TYA  
1AA8: 00           BRK  
1AA9: 20 1B 98     JSR  $981B
1AAC: 00           BRK  
1AAD: 21 1B        AND  ($1B,X)
1AAF: 98           TYA  
1AB0: 00           BRK  
1AB1: 22           ???  
1AB2: 1B           ???  
1AB3: 98           TYA  
1AB4: 00           BRK  
1AB5: 23           ???  
1AB6: 1B           ???  
1AB7: 99 00 24     STA  $2400,Y
1ABA: 1B           ???  
1ABB: FF           ???  
1ABC: AB           ???  
1ABD: 00           BRK  
1ABE: 1C           ???  
1ABF: 1B           ???  
1AC0: 96 00        STX  $00,Y
1AC2: 1D 1B 96     ORA  $961B,X
1AC5: 00           BRK  
1AC6: 1E 1B 96     ASL  $961B,X
1AC9: 00           BRK  
1ACA: 1F           ???  
1ACB: 1B           ???  
1ACC: 95 00        STA  $00,X
1ACE: 20 1B 95     JSR  $951B
1AD1: 00           BRK  
1AD2: 21 1B        AND  ($1B,X)
1AD4: 95 00        STA  $00,X
1AD6: 22           ???  
1AD7: 1B           ???  
1AD8: 95 00        STA  $00,X
1ADA: 23           ???  
1ADB: 1B           ???  
1ADC: 95 00        STA  $00,X
1ADE: 24 1B        BIT  $1B
1AE0: 95 00        STA  $00,X
1AE2: 1C           ???  
1AE3: 1B           ???  
1AE4: 1B           ???  
1AE5: FF           ???  
1AE6: 40           RTI  
1AE7: 04           ???  
1AE8: 42           ???  
1AE9: 43           ???  
1AEA: 48           PHA  
1AEB: 49 40        EOR  #$40
1AED: 04           ???  
1AEE: 41 4C        EOR  ($4C,X)
1AF0: 41 4A        EOR  ($4A,X)
1AF2: 40           RTI  
1AF3: 04           ???  
1AF4: 48           PHA  
1AF5: 42           ???  
1AF6: 49 43        EOR  #$43
1AF8: FF           ???  
1AF9: D0 01        BNE  $1AFC
1AFB: F8           SED  
1AFC: 09 FF        ORA  #$FF
1AFE: A8           TAY  
1AFF: 00           BRK  
1B00: F8           SED  
1B01: 01 F8        ORA  ($F8,X)
1B03: 09 FF        ORA  #$FF
1B05: 1C           ???  
1B06: 00           BRK  
1B07: 1B           ???  
1B08: 00           BRK  
1B09: 1B           ???  
1B0A: 00           BRK  
1B0B: 00           BRK  
1B0C: 0D 00 05     ORA  $0500
1B0F: 00           BRK  
1B10: 14           ???  
1B11: 00           BRK  
1B12: 05 00        ORA  $00
1B14: 12           ???  
1B15: 00           BRK  
1B16: 00           BRK  
1B17: 04           ???  
1B18: 00           BRK  
1B19: 01 00        ORA  ($00,X)
1B1B: 13           ???  
1B1C: 00           BRK  
1B1D: 08           PHP  
1B1E: FF           ???  
1B1F: 1C           ???  
1B20: 00           BRK  
1B21: 1C           ???  
1B22: 00           BRK  
1B23: 1B           ???  
1B24: 00           BRK  
1B25: 00           BRK  
1B26: 0D 00 05     ORA  $0500
1B29: 00           BRK  
1B2A: 14           ???  
1B2B: 00           BRK  
1B2C: 05 00        ORA  $00
1B2E: 12           ???  
1B2F: 00           BRK  
1B30: 00           BRK  
1B31: 08           PHP  
1B32: 00           BRK  
1B33: 15 00        ORA  $00,X
1B35: 12           ???  
1B36: 00           BRK  
1B37: 04           ???  
1B38: 00           BRK  
1B39: 0C           ???  
1B3A: 00           BRK  
1B3B: 05 00        ORA  $00
1B3D: 13           ???  
1B3E: FF           ???  
1B3F: 04           ???  
1B40: 0A           ASL  
1B41: 5F           ???  
1B42: 00           BRK  
1B43: 5A           ???  
1B44: 5F           ???  
1B45: 48           PHA  
1B46: 48           PHA  
1B47: 5F           ???  
1B48: 48           PHA  
1B49: 48           PHA  
1B4A: 00           BRK  
1B4B: 04           ???  
1B4C: 0A           ASL  
1B4D: 49 4D        EOR  #$4D
1B4F: 59 49 5E     EOR  $5E49,Y
1B52: 5D 49 47     EOR  $4749,X
1B55: 45 46        EOR  $46
1B57: 04           ???  
1B58: 0A           ASL  
1B59: 40           RTI  
1B5A: 4E 00 40     LSR  $4000
1B5D: 5B           ???  
1B5E: 4F           ???  
1B5F: 44           ???  
1B60: 47           ???  
1B61: 00           BRK  
1B62: 47           ???  
1B63: FF           ???  
1B64: 0A           ASL  
1B65: 08           PHP  
1B66: 08           PHP  
1B67: 09 0A        ORA  #$0A
1B69: 0B           ???  
1B6A: 0C           ???  
1B6B: 0D 0E 0F     ORA  $0F0E
1B6E: 05 08        ORA  $08
1B70: 0A           ASL  
1B71: 0A           ASL  
1B72: 0E 0E 0F     ASL  $0F0E
1B75: 0F           ???  
1B76: 09 09        ORA  #$09
1B78: FF           ???  
1B79: 0D 32 0D     ORA  $0D32
1B7C: 00           BRK  
1B7D: 0C           ???  
1B7E: 00           BRK  
1B7F: 0B           ???  
1B80: 00           BRK  
1B81: 0A           ASL  
1B82: 32           ???  
1B83: 0A           ASL  
1B84: 00           BRK  
1B85: 06 32        ASL  $32
1B87: 07           ???  
1B88: 00           BRK  
1B89: 07           ???  
1B8A: 32           ???  
1B8B: 08           PHP  
1B8C: 00           BRK  
1B8D: 08           PHP  
1B8E: 32           ???  
1B8F: 09 00        ORA  #$00
1B91: 46 00        LSR  $00
1B93: 48           PHA  
1B94: 32           ???  
1B95: 4B           ???  
1B96: 00           BRK  
1B97: 50 00        BVC  $1B99
1B99: 55 00        EOR  $00,X
1B9B: 5A           ???  
1B9C: 00           BRK  
1B9D: 0E 00 0D     ASL  $0D00
1BA0: 32           ???  
1BA1: 0D 00 0C     ORA  $0C00
1BA4: 32           ???  
1BA5: 0C           ???  
1BA6: 00           BRK  
1BA7: 0B           ???  
1BA8: 32           ???  
1BA9: 4B           ???  
1BAA: 00           BRK  
1BAB: 4D 00 4F     EOR  $4F00
1BAE: 00           BRK  
1BAF: 50 00        BVC  $1BB1
1BB1: 51 00        EOR  ($00),Y
1BB3: 52           ???  
1BB4: 00           BRK  
1BB5: 02           ???  
1BB6: 1E 02 23     ASL  $2302,X
1BB9: 02           ???  
1BBA: 24 02        BIT  $02
1BBC: 25 02        AND  $02
1BBE: 26 02        ROL  $02
1BC0: 28           PLP  
1BC1: 0F           ???  
1BC2: 0A           ASL  
1BC3: 05 05        ORA  $05
1BC5: CF           ???  
1BC6: 0C           ???  
1BC7: 01 A8        ORA  ($A8,X)
1BC9: 50 A8        BVC  $1B73
1BCB: 4F           ???  
1BCC: FF           ???  
1BCD: EE 4E E7     INC  $E74E
1BD0: 4E 50 5E     LSR  $5E50
1BD3: 83           ???  
1BD4: 50 5F        BVC  $1C35
1BD6: 83           ???  
1BD7: 50 60        BVC  $1C39
1BD9: 83           ???  
1BDA: 50 61        BVC  $1C3D
1BDC: 83           ???  
1BDD: 50 62        BVC  $1C41
1BDF: 83           ???  
1BE0: 50 63        BVC  $1C45
1BE2: 83           ???  
1BE3: 50 5B        BVC  $1C40
1BE5: 5C           ???  
1BE6: 50 8F        BVC  $1B77
1BE8: 4E EE 51     LSR  $51EE
1BEB: EB           ???  
1BEC: 51 5A        EOR  ($5A),Y
1BEE: 87           ???  
1BEF: 51 5A        EOR  ($5A),Y
1BF1: 87           ???  
1BF2: 51 5A        EOR  ($5A),Y
1BF4: 96 51        STX  $51,Y
1BF6: EE 50 D8     INC  $D850
1BF9: 50 56        BVC  $1C51
1BFB: BD 53 FF     LDA  $FF53,X
1BFE: C6 01        DEC  $01
1C00: 50 01        BVC  $1C03
1C02: 06 57        ASL  $57
1C04: 56 58        LSR  $58,X
1C06: 58           CLI  
1C07: 52           ???  
1C08: 52           ???  
1C09: 0D 04 52     ORA  $5204
1C0C: 52           ???  
1C0D: 58           CLI  
1C0E: 52           ???  
1C0F: 31 04        AND  ($04),Y
1C11: 42           ???  
1C12: 43           ???  
1C13: 48           PHA  
1C14: 49 01        EOR  #$01
1C16: 08           PHP  
1C17: 42           ???  
1C18: 43           ???  
1C19: 48           PHA  
1C1A: 55 56        EOR  $56,X
1C1C: 52           ???  
1C1D: 58           CLI  
1C1E: 52           ???  
1C1F: 0D 04 58     ORA  $5804
1C22: 52           ???  
1C23: 58           CLI  
1C24: 52           ???  
1C25: 32           ???  
1C26: 04           ???  
1C27: 41 4C        EOR  ($4C,X)
1C29: 41 4A        EOR  ($4A,X)
1C2B: 01 04        ORA  ($04,X)
1C2D: 57           ???  
1C2E: 56 58        LSR  $58,X
1C30: 58           CLI  
1C31: 0D 04 52     ORA  $5204
1C34: 52           ???  
1C35: 58           CLI  
1C36: 52           ???  
1C37: 32           ???  
1C38: 04           ???  
1C39: 48           PHA  
1C3A: 42           ???  
1C3B: 49 43        EOR  #$43
1C3D: 01 04        ORA  ($04,X)
1C3F: 42           ???  
1C40: 55 56        EOR  $56,X
1C42: 52           ???  
1C43: 0D 04 58     ORA  $5804
1C46: 52           ???  
1C47: 58           CLI  
1C48: 52           ???  
1C49: C8           INY  
1C4A: 01 50        ORA  ($50,X)
1C4C: 01 04        ORA  ($04,X)
1C4E: 50 59        BVC  $1CA9
1C50: 57           ???  
1C51: 56 0D        LSR  $0D,X
1C53: 04           ???  
1C54: 52           ???  
1C55: 58           CLI  
1C56: 58           CLI  
1C57: 52           ???  
1C58: CC 01 50     CPY  $5001
1C5B: 37           ???  
1C5C: 01 54        ORA  ($54,X)
1C5E: FF           ???  
1C5F: A8           TAY  
1C60: 0D D0 09     ORA  $09D0
1C63: F8           SED  
1C64: 0D F8 09     ORA  $09F8
1C67: D0 0D        BNE  $1C76
1C69: D0 01        BNE  $1C6C
1C6B: FF           ???  
1C6C: 8B           ???  
1C6D: 00           BRK  
1C6E: 0C           ???  
1C6F: 00           BRK  
1C70: 0F           ???  
1C71: 00           BRK  
1C72: 0E 00 07     ASL  $0700
1C75: BF           ???  
1C76: 03           ???  
1C77: 0A           ASL  
1C78: 00           BRK  
1C79: 15 00        ORA  $00,X
1C7B: 0D 00 10     ORA  $1000
1C7E: FF           ???  
1C7F: 01 02        ORA  ($02,X)
1C81: 04           ???  
1C82: 08           PHP  
1C83: 10 20        BPL  $1CA5
1C85: 40           RTI  
1C86: 80           ???  
1C87: FE FD FB     INC  $FBFD,X
1C8A: F7           ???  
1C8B: EF           ???  
1C8C: DF           ???  
1C8D: CF           ???  
1C8E: 01 BF        ORA  ($BF,X)
1C90: 7F           ???  
1C91: 31 0C        AND  ($0C),Y
1C93: 06 50        ASL  $50
1C95: 90 01        BCC  $1C98
1C97: 40           RTI  
1C98: 86 4F        STX  $4F
1C9A: 0E 07 50     ASL  $5007
1C9D: 90 01        BCC  $1CA0
1C9F: 40           RTI  
1CA0: 87           ???  
1CA1: 69 0C        ADC  #$0C
1CA3: 06 50        ASL  $50
1CA5: 90 01        BCC  $1CA8
1CA7: 40           RTI  
1CA8: 86 86        STX  $86
1CAA: 0E 07 50     ASL  $5007
1CAD: 90 01        BCC  $1CB0
1CAF: 40           RTI  
1CB0: 87           ???  
1CB1: A5 0C        LDA  $0C
1CB3: 06 50        ASL  $50
1CB5: 90 01        BCC  $1CB8
1CB7: 40           RTI  
1CB8: 86 C3        STX  $C3
1CBA: 0E 07 50     ASL  $5007
1CBD: 90 01        BCC  $1CC0
1CBF: 40           RTI  
1CC0: 87           ???  
1CC1: E1 0C        SBC  ($0C,X)
1CC3: 06 50        ASL  $50
1CC5: 90 01        BCC  $1CC8
1CC7: 40           RTI  
1CC8: 86 FF        STX  $FF
1CCA: 0E 07 50     ASL  $5007
1CCD: 90 01        BCC  $1CD0
1CCF: 40           RTI  
1CD0: 87           ???  
1CD1: 14           ???  
1CD2: 0C           ???  
1CD3: 06 4D        ASL  $4D
1CD5: 90 01        BCC  $1CD8
1CD7: 43           ???  
1CD8: 06 17        ASL  $17
1CDA: 00           BRK  
1CDB: 00           BRK  
1CDC: 4D A3 01     EOR  $01A3
1CDF: 42           ???  
1CE0: BF           ???  
1CE1: 03           ???  
1CE2: 40           RTI  
1CE3: 00           BRK  
1CE4: 40           RTI  
1CE5: 00           BRK  
1CE6: 40           RTI  
1CE7: 00           BRK  
1CE8: 40           RTI  
1CE9: 00           BRK  
1CEA: 40           RTI  
1CEB: 00           BRK  
1CEC: 40           RTI  
1CED: 00           BRK  
1CEE: 40           RTI  
1CEF: 00           BRK  
1CF0: 40           RTI  
1CF1: 00           BRK  
1CF2: 78           SEI  
1CF3: 8A           TXA  
1CF4: 00           BRK  
1CF5: 17           ???  
1CF6: 0F           ???  
1CF7: 12           ???  
1CF8: 0C           ???  
1CF9: 04           ???  
1CFA: 00           BRK  
1CFB: 12           ???  
1CFC: 05 03        ORA  $03
1CFE: 0F           ???  
1CFF: 12           ???  
1D00: 04           ???  
1D01: 8E 00 79     STX  $7900
1D04: 00           BRK  
1D05: 00           BRK  
1D06: 78           SEI  
1D07: 1C           ???  
1D08: 13           ???  
1D09: 14           ???  
1D0A: 93           ???  
1D0B: 00           BRK  
1D0C: 11 15        ORA  ($15),Y
1D0E: 01 0C        ORA  ($0C,X)
1D10: 09 06        ORA  #$06
1D12: 19 87 00     ORA  $0087,Y
1D15: 79 00 00     ADC  $0000,Y
1D18: 78           SEI  
1D19: 1D 0E 04     ORA  $040E,X
1D1C: A1 00        LDA  ($00,X)
1D1E: 79 00 00     ADC  $0000,Y
1D21: 78           SEI  
1D22: 1E 12 04     ASL  $0412,X
1D25: A1 00        LDA  ($00,X)
1D27: 79 00 00     ADC  $0000,Y
1D2A: 78           SEI  
1D2B: 1F           ???  
1D2C: 14           ???  
1D2D: 08           PHP  
1D2E: A1 00        LDA  ($00,X)
1D30: 79 00 00     ADC  $0000,Y
1D33: 7A           ???  
1D34: A4 7C        LDY  $7C
1D36: 7B           ???  
1D37: FF           ???  
1D38: 00           BRK  
1D39: 1C           ???  
1D3A: 13           ???  
1D3B: 14           ???  
1D3C: 00           BRK  
1D3D: 14           ???  
1D3E: 12           ???  
1D3F: 19 87 00     ORA  $0087,Y
1D42: 79 00 FF     ADC  $FF00,Y
1D45: 00           BRK  
1D46: 1D 0E 04     ORA  $040E,X
1D49: 00           BRK  
1D4A: 14           ???  
1D4B: 12           ???  
1D4C: 19 87 00     ORA  $0087,Y
1D4F: 79 00 FF     ADC  $FF00,Y
1D52: 00           BRK  
1D53: 1E 12 04     ASL  $0412,X
1D56: 00           BRK  
1D57: 14           ???  
1D58: 12           ???  
1D59: 19 87 00     ORA  $0087,Y
1D5C: 79 00 FF     ADC  $FF00,Y
1D5F: 00           BRK  
1D60: 02           ???  
1D61: 06 01        ASL  $01
1D63: 07           ???  
1D64: ED 4F 50     SBC  $504F
1D67: FE 00 FE     INC  $FE00,X
1D6A: 00           BRK  
1D6B: FE 00 98     INC  $9800,X
1D6E: 00           BRK  
1D6F: ED 4E 50     SBC  $504E
1D72: FE 00 FE     INC  $FE00,X
1D75: 00           BRK  
1D76: FE 00 98     INC  $9800,X
1D79: 00           BRK  
1D7A: ED 42 50     SBC  $5042
1D7D: FE 00 FE     INC  $FE00,X
1D80: 00           BRK  
1D81: FE 00 98     INC  $9800,X
1D84: 00           BRK  
1D85: 9A           TXS  
1D86: 00           BRK  
1D87: 1E 1B 9A     ASL  $9A1B,X
1D8A: 00           BRK  
1D8B: 1D 1B 9A     ORA  $9A1B,X
1D8E: 00           BRK  
1D8F: 1C           ???  
1D90: 1B           ???  
1D91: 9A           TXS  
1D92: 00           BRK  
1D93: 1B           ???  
1D94: 9F           ???  
1D95: 00           BRK  
1D96: 1C           ???  
1D97: 1B           ???  
1D98: 9E           ???  
1D99: 00           BRK  
1D9A: 1D 1B 9E     ORA  $9E1B,X
1D9D: 00           BRK  
1D9E: 1E 1B 9E     ASL  $9E1B,X
1DA1: 00           BRK  
1DA2: 1F           ???  
1DA3: 1B           ???  
1DA4: 9E           ???  
1DA5: 00           BRK  
1DA6: 20 1B 9E     JSR  $9E1B
1DA9: 00           BRK  
1DAA: 21 1B        AND  ($1B,X)
1DAC: 9E           ???  
1DAD: 00           BRK  
1DAE: 22           ???  
1DAF: 1B           ???  
1DB0: 9E           ???  
1DB1: 00           BRK  
1DB2: 23           ???  
1DB3: 1B           ???  
1DB4: 9E           ???  
1DB5: 00           BRK  
1DB6: 24 1B        BIT  $1B
1DB8: 9E           ???  
1DB9: 00           BRK  
1DBA: 1C           ???  
1DBB: 1B           ???  
1DBC: 1B           ???  
1DBD: 99 00 FF     STA  $FF00,Y
1DC0: F8           SED  
1DC1: 00           BRK  
1DC2: F8           SED  
1DC3: 00           BRK  
1DC4: D0 00        BNE  $1DC6
1DC6: F8           SED  
1DC7: 09 D0        ORA  #$D0
1DC9: 09 A8        ORA  #$A8
1DCB: 01 FF        ORA  ($FF,X)
1DCD: A8           TAY  
1DCE: 4A           LSR  
1DCF: A8           TAY  
1DD0: 00           BRK  
1DD1: A8           TAY  
1DD2: 4A           LSR  
1DD3: 88           DEY  
1DD4: 00           BRK  
1DD5: 0A           ASL  
1DD6: 00           BRK  
1DD7: 01 00        ORA  ($00,X)
1DD9: 16 00        ASL  $00,X
1DDB: 05 00        ORA  $00
1DDD: 0C           ???  
1DDE: 00           BRK  
1DDF: 09 00        ORA  #$00
1DE1: 0E BF 03     ASL  $03BF
1DE4: 14           ???  
1DE5: 00           BRK  
1DE6: 08           PHP  
1DE7: 00           BRK  
1DE8: 12           ???  
1DE9: 00           BRK  
1DEA: 0F           ???  
1DEB: 00           BRK  
1DEC: 17           ???  
1DED: 87           ???  
1DEE: 00           BRK  
1DEF: A8           TAY  
1DF0: 4C D0 00     JMP  $00D0
1DF3: A8           TAY  
1DF4: 4C FF 06     JMP  $06FF
1DF7: 00           BRK  
1DF8: 0F           ???  
1DF9: 00           BRK  
1DFA: 15 00        ORA  $00,X
1DFC: 0C           ???  
1DFD: FF           ???  
1DFE: A8           TAY  
1DFF: 00           BRK  
1E00: 87           ???  
1E01: 01 90        ORA  ($90,X)
1E03: 09 8C        ORA  #$8C
1E05: 01 85        ORA  ($85,X)
1E07: 07           ???  
1E08: FF           ???  
1E09: A8           TAY  
1E0A: 50 00        BVC  $1E0C
1E0C: 13           ???  
1E0D: 10 05        BPL  $1E14
1E0F: 05 04        ORA  $04
1E11: 3D 8C 30     AND  $308C,X
1E14: 90 00        BCC  $1E16
1E16: 34           ???  
1E17: 35 36        AND  $36,X
1E19: 37           ???  
1E1A: FF           ???  
1E1B: A8           TAY  
1E1C: 50 00        BVC  $1E1E
1E1E: 13           ???  
1E1F: 10 05        BPL  $1E26
1E21: 05 04        ORA  $04
1E23: 3D 88 30     AND  $3088,X
1E26: 94 00        STY  $00,X
1E28: 34           ???  
1E29: 35 36        AND  $36,X
1E2B: 37           ???  
1E2C: FF           ???  
1E2D: 2C 30 35     BIT  $3530
1E30: 39 3D 41     AND  $413D,Y
1E33: 46 4A        LSR  $4A
1E35: 4E 53 57     LSR  $5753
1E38: 5B           ???  
1E39: 5F           ???  
1E3A: 63           ???  
1E3B: 67           ???  
1E3C: 6B           ???  
1E3D: 6F           ???  
1E3E: 73           ???  
1E3F: 77           ???  
1E40: 7B           ???  
1E41: 7F           ???  
1E42: 83           ???  
1E43: 87           ???  
1E44: 8A           TXA  
1E45: 8E 92 95     STX  $9592
1E48: 99 9C A0     STA  $A09C,Y
1E4B: A3           ???  
1E4C: A7           ???  
1E4D: AA           TAX  
1E4E: AD B1 B4     LDA  $B4B1
1E51: B7           ???  
1E52: BA           TSX  
1E53: BD C0 C3     LDA  $C3C0,X
1E56: C6 C8        DEC  $C8
1E58: CB           ???  
1E59: CE D0 D3     DEC  $D3D0
1E5C: D5 D8        CMP  $D8,X
1E5E: DA           ???  
1E5F: DC           ???  
1E60: DF           ???  
1E61: E1 E3        SBC  ($E3,X)
1E63: E5 E7        SBC  $E7
1E65: E8           INX  
1E66: EA           NOP  
1E67: EC EE EF     CPX  $EFEE
1E6A: F1 F2        SBC  ($F2),Y
1E6C: F3           ???  
1E6D: F5 F6        SBC  $F6,X
1E6F: F7           ???  
1E70: F8           SED  
1E71: F9 FA FB     SBC  $FBFA,Y
1E74: FB           ???  
1E75: 00           BRK  
1E76: 04           ???  
1E77: 06 00        ASL  $00
1E79: 03           ???  
1E7A: 05 04        ORA  $04
1E7C: 09 13        ORA  #$13
1E7E: 11 15        ORA  ($15),Y
1E80: 01 0C        ORA  ($0C,X)
1E82: 09 06        ORA  #$06
1E84: 09 05        ORA  #$05
1E86: 04           ???  
1E87: FF           ???  
1E88: 14           ???  
1E89: 08           PHP  
1E8A: 05 00        ORA  $00
1E8C: 17           ???  
1E8D: 09 0E        ORA  #$0E
1E8F: 0E 05 12     ASL  $1205
1E92: 00           BRK  
1E93: 09 13        ORA  #$13
1E95: FF           ???  
1E96: 1D 0E 04     ORA  $040E,X
1E99: 1E 12 04     ASL  $0412,X
1E9C: 1F           ???  
1E9D: 14           ???  
1E9E: 08           PHP  
1E9F: FF           ???  
1EA0: 14           ???  
1EA1: 08           PHP  
1EA2: 05 00        ORA  $00
1EA4: 03           ???  
1EA5: 08           PHP  
1EA6: 01 0D        ORA  ($0D,X)
1EA8: 10 09        BPL  $1EB3
1EAA: 0F           ???  
1EAB: 0E 00 09     ASL  $0900
1EAE: 13           ???  
1EAF: FF           ???  
1EB0: 00           BRK  
1EB1: 00           BRK  
1EB2: 0D 01 12     ORA  $1201
1EB5: 0B           ???  
1EB6: 00           BRK  
1EB7: FF           ???  
1EB8: 07           ???  
1EB9: 05 14        ORA  $14
1EBB: 00           BRK  
1EBC: 13           ???  
1EBD: 05 14        ORA  $14
1EBF: FF           ???  
1EC0: 83           ???  
1EC1: 00           BRK  
1EC2: 07           ???  
1EC3: 0F           ???  
1EC4: 00           BRK  
1EC5: 00           BRK  
1EC6: FF           ???  
1EC7: 9C           ???  
1EC8: 00           BRK  
1EC9: 23           ???  
1ECA: 1B           ???  
1ECB: 00           BRK  
1ECC: 00           BRK  
1ECD: 76 4D        ROR  $4D,X
1ECF: 1C           ???  
1ED0: 1B           ???  
1ED1: 1B           ???  
1ED2: 6D 7D 98     ADC  $987D
1ED5: 00           BRK  
1ED6: 21 1B        AND  ($1B,X)
1ED8: 76 4D        ROR  $4D,X
1EDA: 5D 6D 7D     EOR  $7D6D,X
1EDD: 81 89        STA  ($89,X)
1EDF: 81 8A        STA  ($8A,X)
1EE1: 00           BRK  
1EE2: 00           BRK  
1EE3: 81 8B        STA  ($8B,X)
1EE5: 96 00        STX  $00,Y
1EE7: 1F           ???  
1EE8: 1B           ???  
1EE9: 76 4D        ROR  $4D,X
1EEB: 5D 7D 81     EOR  $817D,X
1EEE: 89           ???  
1EEF: 81 8A        STA  ($8A,X)
1EF1: 83           ???  
1EF2: 00           BRK  
1EF3: 81 87        STA  ($87,X)
1EF5: 86 00        STX  $00
1EF7: 81 83        STA  ($83,X)
1EF9: 84 00        STY  $00
1EFB: 54           ???  
1EFC: CF           ???  
1EFD: 03           ???  
1EFE: 74           ???  
1EFF: 73           ???  
1F00: 86 00        STX  $00
1F02: 1D 1B 4D     ORA  $4D1B,X
1F05: 5D 6D 7D     EOR  $7D6D,X
1F08: 81 89        STA  ($89,X)
1F0A: 81 8A        STA  ($8A,X)
1F0C: 84 00        STY  $00
1F0E: 81 88        STA  ($88,X)
1F10: 85 00        STA  $00
1F12: 81 87        STA  ($87,X)
1F14: 86 00        STX  $00
1F16: 81 85        STA  ($85,X)
1F18: 83           ???  
1F19: 00           BRK  
1F1A: 55 65        EOR  $65,X
1F1C: 70 70        BVS  $1F8E
1F1E: 72           ???  
1F1F: 76 4D        ROR  $4D,X
1F21: 5D 6D 7D     EOR  $7D6D,X
1F24: 81 89        STA  ($89,X)
1F26: 81 8A        STA  ($8A,X)
1F28: 81 86        STA  ($86,X)
1F2A: 85 00        STA  $00
1F2C: 81 88        STA  ($88,X)
1F2E: 85 00        STA  $00
1F30: 81 88        STA  ($88,X)
1F32: 85 00        STA  $00
1F34: 81 85        STA  ($85,X)
1F36: 85 00        STA  $00
1F38: 81 87        STA  ($87,X)
1F3A: 83           ???  
1F3B: 00           BRK  
1F3C: 56 64        LSR  $64,X
1F3E: 66 75        ROR  $75
1F40: 71 62        ADC  ($62),Y
1F42: 63           ???  
1F43: 85 00        STA  $00
1F45: 81 86        STA  ($86,X)
1F47: 85 00        STA  $00
1F49: 81 83        STA  ($83,X)
1F4B: 85 00        STA  $00
1F4D: 81 85        STA  ($85,X)
1F4F: 85 00        STA  $00
1F51: 81 83        STA  ($83,X)
1F53: 86 00        STX  $00
1F55: 81 84        STA  ($84,X)
1F57: 89           ???  
1F58: 00           BRK  
1F59: 60           RTS  
1F5A: 61 62        ADC  ($62,X)
1F5C: 63           ???  
1F5D: 81 83        STA  ($83,X)
1F5F: 86 00        STX  $00
1F61: 81 85        STA  ($85,X)
1F63: 85 00        STA  $00
1F65: 81 84        STA  ($84,X)
1F67: 85 00        STA  $00
1F69: 81 83        STA  ($83,X)
1F6B: 86 00        STX  $00
1F6D: 81 84        STA  ($84,X)
1F6F: 8D 00 60     STA  $6000
1F72: 61 62        ADC  ($62,X)
1F74: 63           ???  
1F75: 00           BRK  
1F76: 00           BRK  
1F77: 81 85        STA  ($85,X)
1F79: 85 00        STA  $00
1F7B: 81 83        STA  ($83,X)
1F7D: 86 00        STX  $00
1F7F: 81 84        STA  ($84,X)
1F81: 85 00        STA  $00
1F83: 81 87        STA  ($87,X)
1F85: 92           ???  
1F86: 00           BRK  
1F87: 60           RTS  
1F88: 61 62        ADC  ($62,X)
1F8A: 63           ???  
1F8B: 83           ???  
1F8C: 00           BRK  
1F8D: 81 83        STA  ($83,X)
1F8F: 86 00        STX  $00
1F91: 81 85        STA  ($85,X)
1F93: 86 00        STX  $00
1F95: 81 85        STA  ($85,X)
1F97: 96 00        STX  $00,Y
1F99: 60           RTS  
1F9A: 61 81        ADC  ($81,X)
1F9C: 80           ???  
1F9D: 63           ???  
1F9E: 85 00        STA  $00
1FA0: 81 85        STA  ($85,X)
1FA2: 86 00        STX  $00
1FA4: 81 87        STA  ($87,X)
1FA6: 9B           ???  
1FA7: 00           BRK  
1FA8: 60           RTS  
1FA9: 61 62        ADC  ($62,X)
1FAB: 63           ???  
1FAC: 81 85        STA  ($85,X)
1FAE: 87           ???  
1FAF: 00           BRK  
1FB0: 81 84        STA  ($84,X)
1FB2: 9F           ???  
1FB3: 00           BRK  
1FB4: 60           RTS  
1FB5: 61 62        ADC  ($62,X)
1FB7: 63           ???  
1FB8: 83           ???  
1FB9: 00           BRK  
1FBA: 81 85        STA  ($85,X)
1FBC: 85 00        STA  $00
1FBE: A8           TAY  
1FBF: 38           SEC  
1FC0: FF           ???  
1FC1: B2           ???  
1FC2: 00           BRK  
1FC3: 43           ???  
1FC4: 90 40        BCC  $2006
1FC6: 89           ???  
1FC7: 00           BRK  
1FC8: 50 51        BVC  $201B
1FCA: 52           ???  
1FCB: 53           ???  
1FCC: 8A           TXA  
1FCD: 00           BRK  
1FCE: 41 83        EOR  ($83,X)
1FD0: 00           BRK  
1FD1: 4A           LSR  
1FD2: 49 48        EOR  #$48
1FD4: 47           ???  
1FD5: 47           ???  
1FD6: 58           CLI  
1FD7: 59 5A 8A     EOR  $8A5A,Y
1FDA: 00           BRK  
1FDB: 50 51        BVC  $202E
1FDD: 52           ???  
1FDE: 53           ???  
1FDF: 8E 00 41     STX  $4100
1FE2: 00           BRK  
1FE3: 00           BRK  
1FE4: 4C 4B 86     JMP  $864B
1FE7: 47           ???  
1FE8: 5B           ???  
1FE9: 5C           ???  
1FEA: 85 00        STA  $00
1FEC: 50 51        BVC  $203F
1FEE: 52           ???  
1FEF: 53           ???  
1FF0: 92           ???  
1FF1: 00           BRK  
1FF2: 41 00        EOR  ($00,X)
1FF4: 4E 8A 47     LSR  $478A
1FF7: 5E 50 51     LSR  $5150,X
1FFA: 52           ???  
1FFB: 53           ???  
1FFC: 96 00        STX  $00,Y
1FFE: 41 00        EOR  ($00,X)
2000: 4F           ???  
2001: 8A           TXA  
2002: 47           ???  
2003: 5F           ???  
2004: 9A           TXS  
2005: 00           BRK  
2006: 41 00        EOR  ($00,X)
2008: 77           ???  
2009: 8A           TXA  
200A: 47           ???  
200B: 57           ???  
200C: 9A           TXS  
200D: 00           BRK  
200E: 41 00        EOR  ($00,X)
2010: 7F           ???  
2011: 8A           TXA  
2012: 47           ???  
2013: 6F           ???  
2014: 9A           TXS  
2015: 00           BRK  
2016: 41 00        EOR  ($00,X)
2018: 7E 8A 47     ROR  $478A,X
201B: 6E 60 61     ROR  $6160
201E: 62           ???  
201F: 63           ???  
2020: 96 00        STX  $00,Y
2022: 41 00        EOR  ($00,X)
2024: 00           BRK  
2025: 7C           ???  
2026: 7B           ???  
2027: 86 47        STX  $47
2029: 6B           ???  
202A: 6C 85 00     JMP  ($0085)
202D: 60           RTS  
202E: 61 62        ADC  ($62,X)
2030: 63           ???  
2031: 92           ???  
2032: 00           BRK  
2033: 41 83        EOR  ($83,X)
2035: 00           BRK  
2036: 7A           ???  
2037: 79 78 47     ADC  $4778,Y
203A: 47           ???  
203B: 68           PLA  
203C: 69 6A        ADC  #$6A
203E: 8A           TXA  
203F: 00           BRK  
2040: 60           RTS  
2041: 61 62        ADC  ($62,X)
2043: 63           ???  
2044: 8E 00 44     STX  $4400
2047: 90 40        BCC  $2089
2049: 89           ???  
204A: 00           BRK  
204B: 60           RTS  
204C: 61 62        ADC  ($62,X)
204E: 63           ???  
204F: A8           TAY  
2050: 38           SEC  
2051: FF           ???  
2052: BF           ???  
2053: 03           ???  
2054: CF           ???  
2055: 03           ???  
2056: 55 00        EOR  $00,X
2058: 00           BRK  
2059: CF           ???  
205A: 08           PHP  
205B: 50 BF        BVC  $201C
205D: 03           ???  
205E: CF           ???  
205F: 03           ???  
2060: 55 05        EOR  $05,X
2062: 05 BF        ORA  $BF
2064: 03           ???  
2065: CF           ???  
2066: 03           ???  
2067: 55 CF        EOR  $CF,X
2069: 05 50        ORA  $50
206B: CF           ???  
206C: 03           ???  
206D: 55 00        EOR  $00,X
206F: 00           BRK  
2070: CF           ???  
2071: 0B           ???  
2072: 05 CF        ORA  $CF
2074: 03           ???  
2075: 55 00        EOR  $00,X
2077: 00           BRK  
2078: CF           ???  
2079: 08           PHP  
207A: FF           ???  
207B: 03           ???  
207C: CF           ???  
207D: 07           ???  
207E: FF           ???  
207F: 00           BRK  
2080: 00           BRK  
2081: 0F           ???  
2082: 0F           ???  
2083: CF           ???  
2084: 04           ???  
2085: FF           ???  
2086: BF           ???  
2087: 06 0F        ASL  $0F
2089: 0F           ???  
208A: 3F           ???  
208B: CF           ???  
208C: 07           ???  
208D: FF           ???  
208E: 00           BRK  
208F: 00           BRK  
2090: 03           ???  
2091: 03           ???  
2092: 0F           ???  
2093: 0F           ???  
2094: 3F           ???  
2095: 3F           ???  
2096: BF           ???  
2097: 06 FF        ASL  $FF
2099: BF           ???  
209A: 04           ???  
209B: CF           ???  
209C: 03           ???  
209D: 03           ???  
209E: CF           ???  
209F: 05 0F        ORA  $0F
20A1: CF           ???  
20A2: 05 3F        ORA  $3F
20A4: BF           ???  
20A5: 06 0F        ASL  $0F
20A7: F0 BF        BEQ  $2068
20A9: 04           ???  
20AA: 0F           ???  
20AB: F0 BF        BEQ  $206C
20AD: 04           ???  
20AE: 0F           ???  
20AF: F0 BF        BEQ  $2070
20B1: 04           ???  
20B2: 0F           ???  
20B3: F0 BF        BEQ  $2074
20B5: 08           PHP  
20B6: 15 14        ORA  $14,X
20B8: 17           ???  
20B9: 14           ???  
20BA: 11 1D        ORA  ($1D),Y
20BC: 11 1D        ORA  ($1D),Y
20BE: 13           ???  
20BF: 10 1C        BPL  $20DD
20C1: 13           ???  
20C2: 10 17        BPL  $20DB
20C4: 07           ???  
20C5: 07           ???  
20C6: 04           ???  
20C7: 04           ???  
20C8: 01 01        ORA  ($01,X)
20CA: 00           BRK  
20CB: 00           BRK  
20CC: CF           ???  
20CD: 08           PHP  
20CE: FC           ???  
20CF: C0 CF        CPY  #$CF
20D1: 07           ???  
20D2: FF           ???  
20D3: 00           BRK  
20D4: 00           BRK  
20D5: F0 F0        BEQ  $20C7
20D7: CF           ???  
20D8: 04           ???  
20D9: FF           ???  
20DA: BF           ???  
20DB: 06 F0        ASL  $F0
20DD: F0 FC        BEQ  $20DB
20DF: CF           ???  
20E0: 07           ???  
20E1: FF           ???  
20E2: 00           BRK  
20E3: 00           BRK  
20E4: C0 C0        CPY  #$C0
20E6: F0 F0        BEQ  $20D8
20E8: FC           ???  
20E9: FC           ???  
20EA: BF           ???  
20EB: 05 FF        ORA  $FF
20ED: BF           ???  
20EE: 05 CF        ORA  $CF
20F0: 03           ???  
20F1: C0 CF        CPY  #$CF
20F3: 05 F0        ORA  $F0
20F5: CF           ???  
20F6: 05 FC        ORA  $FC
20F8: F0 0F        BEQ  $2109
20FA: BF           ???  
20FB: 08           PHP  
20FC: F0 0F        BEQ  $210D
20FE: BF           ???  
20FF: 08           PHP  
2100: F0 0F        BEQ  $2111
2102: BF           ???  
2103: 08           PHP  
2104: F0 0F        BEQ  $2115
2106: 4C 73 CF     JMP  $CF73
2109: 03           ???  
210A: 43           ???  
210B: 4C 70 55     JMP  $5570
210E: 30 0C        BMI  $211C
2110: 55 43        EOR  $43,X
2112: 4C 70 40     JMP  $4070
2115: 57           ???  
2116: 3F           ???  
2117: CF           ???  
2118: 05 FF        ORA  $FF
211A: 3F           ???  
211B: 55 CF        EOR  $CF,X
211D: 06 FF        ASL  $FF
211F: 3F           ???  
2120: 55 CF        EOR  $CF,X
2122: 07           ???  
2123: FF           ???  
2124: C0 CF        CPY  #$CF
2126: 04           ???  
2127: FF           ???  
2128: F0 F0        BEQ  $211A
212A: 00           BRK  
212B: 00           BRK  
212C: F0 F0        BEQ  $211E
212E: BF           ???  
212F: 06 CF        ASL  $CF
2131: 07           ???  
2132: FF           ???  
2133: CF           ???  
2134: 03           ???  
2135: FC           ???  
2136: F0 F0        BEQ  $2128
2138: C0 C0        CPY  #$C0
213A: BF           ???  
213B: 06 FF        ASL  $FF
213D: BF           ???  
213E: 03           ???  
213F: F0 F0        BEQ  $2131
2141: CF           ???  
2142: 03           ???  
2143: C0 BF        CPY  #$BF
2145: 03           ???  
2146: CF           ???  
2147: 05 FC        ORA  $FC
2149: CF           ???  
214A: 03           ???  
214B: F0 30        BEQ  $217D
214D: 0C           ???  
214E: 55 03        EOR  $03,X
2150: 0C           ???  
2151: 30 C0        BMI  $2113
2153: 57           ???  
2154: 0D 31 C1     ORA  $C131
2157: 0D 31 C1     ORA  $C131
215A: 01 55        ORA  ($55,X)
215C: 40           RTI  
215D: 40           RTI  
215E: 55 41        EOR  $41,X
2160: 4D 71 C1     EOR  $C171
2163: 41 00        EOR  ($00,X)
2165: 00           BRK  
2166: CF           ???  
2167: 06 40        ASL  $40
2169: 00           BRK  
216A: 00           BRK  
216B: 55 C0        EOR  $C0,X
216D: 30 0C        BMI  $217B
216F: 03           ???  
2170: C0 F0        CPY  #$F0
2172: FC           ???  
2173: CF           ???  
2174: 03           ???  
2175: FF           ???  
2176: FC           ???  
2177: F3           ???  
2178: 55 BF        EOR  $BF,X
217A: 07           ???  
217B: FF           ???  
217C: CF           ???  
217D: 08           PHP  
217E: 3F           ???  
217F: CF           ???  
2180: 07           ???  
2181: FF           ???  
2182: 03           ???  
2183: CF           ???  
2184: 04           ???  
2185: FF           ???  
2186: 0F           ???  
2187: 0F           ???  
2188: 00           BRK  
2189: 00           BRK  
218A: 0F           ???  
218B: 0F           ???  
218C: BF           ???  
218D: 06 CF        ASL  $CF
218F: 07           ???  
2190: FF           ???  
2191: CF           ???  
2192: 03           ???  
2193: 3F           ???  
2194: 0F           ???  
2195: 0F           ???  
2196: 03           ???  
2197: 03           ???  
2198: BF           ???  
2199: 05 FF        ORA  $FF
219B: BF           ???  
219C: 04           ???  
219D: 0F           ???  
219E: 0F           ???  
219F: CF           ???  
21A0: 03           ???  
21A1: 03           ???  
21A2: BF           ???  
21A3: 03           ???  
21A4: CF           ???  
21A5: 05 3F        ORA  $3F
21A7: CF           ???  
21A8: 03           ???  
21A9: 0F           ???  
21AA: 0C           ???  
21AB: 0C           ???  
21AC: 00           BRK  
21AD: 00           BRK  
21AE: F0 0F        BEQ  $21BF
21B0: BF           ???  
21B1: 03           ???  
21B2: FF           ???  
21B3: BF           ???  
21B4: 04           ???  
21B5: 03           ???  
21B6: 03           ???  
21B7: 00           BRK  
21B8: 00           BRK  
21B9: 0C           ???  
21BA: 0C           ???  
21BB: 00           BRK  
21BC: 00           BRK  
21BD: F0 0F        BEQ  $21CE
21BF: 00           BRK  
21C0: 00           BRK  
21C1: 0C           ???  
21C2: 0C           ???  
21C3: BF           ???  
21C4: 06 C0        ASL  $C0
21C6: C0 BF        CPY  #$BF
21C8: 06 30        ASL  $30
21CA: 30 BF        BMI  $218B
21CC: 08           PHP  
21CD: 30 30        BMI  $21FF
21CF: BF           ???  
21D0: 04           ???  
21D1: 03           ???  
21D2: 03           ???  
21D3: BF           ???  
21D4: 04           ???  
21D5: C0 C0        CPY  #$C0
21D7: BF           ???  
21D8: 08           PHP  
21D9: FF           ???  
21DA: BF           ???  
21DB: 06 FF        ASL  $FF
21DD: BF           ???  
21DE: 0A           ASL  
21DF: 0C           ???  
21E0: 0C           ???  
21E1: 00           BRK  
21E2: 00           BRK  
21E3: DD 0F A0     CMP  $A00F,X
21E6: 1F           ???  
21E7: 40           RTI  
21E8: 1F           ???  
21E9: 40           RTI  
21EA: 29 04        AND  #$04
21EC: 24 68        BIT  $68
21EE: 29 04        AND  #$04
21F0: 07           ???  
21F1: 01 0D        ORA  ($0D,X)
21F3: 05 00        ORA  $00
21F5: 0F           ???  
21F6: 16 05        ASL  $05,X
21F8: 12           ???  
21F9: FF           ???  
21FA: 10 0C        BPL  $2208
21FC: 01 19        ORA  ($19,X)
21FE: 05 12        ORA  $12
2200: FF           ???  
2201: 10 0C        BPL  $220F
2203: 01 19        ORA  ($19,X)
2205: 05 12        ORA  $12
2207: 00           BRK  
2208: 7E FF 03     ROR  $03FF,X
220B: 0F           ???  
220C: 0D 10 15     ORA  $1510
220F: 14           ???  
2210: 05 12        ORA  $12
2212: FF           ???  
2213: 06 0F        ASL  $0F
2215: 15 0C        ORA  $0C,X
2217: FE 00 A8     INC  $A800,X
221A: 00           BRK  
221B: 9D 84 8B     STA  $8B84,X
221E: 00           BRK  
221F: 81 84        STA  ($84,X)
2221: 8B           ???  
2222: 00           BRK  
2223: 07           ???  
2224: 12           ???  
2225: 05 01        ORA  $01
2227: 14           ???  
2228: 8B           ???  
2229: 00           BRK  
222A: 81 84        STA  ($84,X)
222C: 8B           ???  
222D: 00           BRK  
222E: 81 84        STA  ($84,X)
2230: 86 00        STX  $00
2232: 14           ???  
2233: 08           PHP  
2234: 09 13        ORA  #$13
2236: 00           BRK  
2237: 09 13        ORA  #$13
2239: 00           BRK  
223A: 14           ???  
223B: 08           PHP  
223C: 05 00        ORA  $00
223E: 1C           ???  
223F: 13           ???  
2240: 14           ???  
2241: 86 00        STX  $00
2243: 81 84        STA  ($84,X)
2245: 8B           ???  
2246: 00           BRK  
2247: 81 84        STA  ($84,X)
2249: 88           DEY  
224A: 00           BRK  
224B: 09 0E        ORA  #$0E
224D: 00           BRK  
224E: 14           ???  
224F: 08           PHP  
2250: 05 00        ORA  $00
2252: 17           ???  
2253: 0F           ???  
2254: 12           ???  
2255: 0C           ???  
2256: 04           ???  
2257: 87           ???  
2258: 00           BRK  
2259: 81 84        STA  ($84,X)
225B: 8B           ???  
225C: 00           BRK  
225D: 9D 84 FE     STA  $FE84,X
2260: 00           BRK  
2261: FE 00 A1     INC  $A100,X
2264: 00           BRK  
2265: FF           ???  
2266: FE 00 A8     INC  $A800,X
2269: 00           BRK  
226A: FE 07 FE     INC  $FE07,X
226D: 07           ???  
226E: FF           ???  
226F: 08           PHP  
2270: 05 09        ORA  $09
2272: 07           ???  
2273: 08           PHP  
2274: 14           ???  
2275: FF           ???  
2276: 06 01        ASL  $01
2278: 15 0C        ORA  $0C,X
227A: 14           ???  
227B: FF           ???  
227C: 02           ???  
227D: 0F           ???  
227E: 02           ???  
227F: 19 02 1E     ORA  $1E02,Y
2282: 02           ???  
2283: 23           ???  
2284: 02           ???  
2285: 24 02        BIT  $02
2287: 25 02        AND  $02
2289: 26 02        ROL  $02
228B: 27           ???  
228C: 02           ???  
228D: 28           PLP  
228E: 02           ???  
228F: 29 02        AND  #$02
2291: 2A           ROL  
2292: 02           ???  
2293: 2B           ???  
2294: 02           ???  
2295: 2C 02 2D     BIT  $2D02
2298: 02           ???  
2299: 2E 02 2F     ROL  $2F02
229C: 02           ???  
229D: 30 02        BMI  $22A1
229F: 31 02        AND  ($02),Y
22A1: 32           ???  
22A2: A8           TAY  
22A3: 4A           LSR  
22A4: A8           TAY  
22A5: 00           BRK  
22A6: A8           TAY  
22A7: 4A           LSR  
22A8: 8C 00 08     STY  $0800
22AB: 00           BRK  
22AC: 09 00        ORA  #$00
22AE: 07           ???  
22AF: 00           BRK  
22B0: 08           PHP  
22B1: BF           ???  
22B2: 03           ???  
22B3: 0A           ASL  
22B4: 00           BRK  
22B5: 15 00        ORA  $00,X
22B7: 0D 00 10     ORA  $1000
22BA: 8B           ???  
22BB: 00           BRK  
22BC: A8           TAY  
22BD: 4C D0 58     JMP  $58D0
22C0: A8           TAY  
22C1: 58           CLI  
22C2: FF           ???  
22C3: A8           TAY  
22C4: 4F           ???  
22C5: F8           SED  
22C6: 4E A8 42     LSR  $42A8
22C9: F8           SED  
22CA: 00           BRK  
22CB: FF           ???  
22CC: F8           SED  
22CD: 00           BRK  
22CE: D0 00        BNE  $22D0
22D0: F8           SED  
22D1: 09 F8        ORA  #$F8
22D3: 09 D0        ORA  #$D0
22D5: 09 F8        ORA  #$F8
22D7: 01 FF        ORA  ($FF,X)
22D9: F8           SED  
22DA: 58           CLI  
22DB: 9C           ???  
22DC: 58           CLI  
22DD: 73           ???  
22DE: 89           ???  
22DF: 6E 72 E1     ROR  $E172
22E2: 58           CLI  
22E3: F8           SED  
22E4: 58           CLI  
22E5: 9C           ???  
22E6: 58           CLI  
22E7: 70 89        BVS  $2272
22E9: 00           BRK  
22EA: 6F           ???  
22EB: E1 58        SBC  ($58,X)
22ED: F8           SED  
22EE: 58           CLI  
22EF: 9C           ???  
22F0: 58           CLI  
22F1: 70 89        BVS  $227C
22F3: 00           BRK  
22F4: 6F           ???  
22F5: E1 58        SBC  ($58,X)
22F7: 69 00        ADC  #$00
22F9: 00           BRK  
22FA: 52           ???  
22FB: 94 01        STY  $01,X
22FD: 8C 80 69     STY  $6980
2300: 02           ???  
2301: 01 54        ORA  ($54,X)
2303: 94 01        STY  $01,X
2305: 90 81        BCC  $2288
2307: 69 0C        ADC  #$0C
2309: 06 54        ASL  $54
230B: 94 01        STY  $01,X
230D: 91 86        STA  ($86),Y
230F: 00           BRK  
2310: 58           CLI  
2311: A7           ???  
2312: 58           CLI  
2313: A7           ???  
2314: 58           CLI  
2315: A7           ???  
2316: 58           CLI  
2317: A7           ???  
2318: 58           CLI  
2319: A7           ???  
231A: 58           CLI  
231B: A7           ???  
231C: 58           CLI  
231D: A7           ???  
231E: 58           CLI  
231F: A7           ???  
2320: 58           CLI  
2321: A7           ???  
2322: 58           CLI  
2323: A7           ???  
2324: 58           CLI  
2325: A7           ???  
2326: 58           CLI  
2327: A7           ???  
2328: 58           CLI  
2329: A7           ???  
232A: 5A           ???  
232B: FF           ???  
232C: 58           CLI  
232D: 87           ???  
232E: 58           CLI  
232F: 6C 58 A7     JMP  ($A758)
2332: 58           CLI  
2333: A7           ???  
2334: 58           CLI  
2335: A7           ???  
2336: 58           CLI  
2337: A7           ???  
2338: 58           CLI  
2339: A7           ???  
233A: 58           CLI  
233B: A7           ???  
233C: 58           CLI  
233D: A7           ???  
233E: 58           CLI  
233F: A7           ???  
2340: 58           CLI  
2341: A7           ???  
2342: 58           CLI  
2343: A7           ???  
2344: 58           CLI  
2345: A7           ???  
2346: 58           CLI  
2347: A7           ???  
2348: 58           CLI  
2349: A7           ???  
234A: 58           CLI  
234B: A7           ???  
234C: 58           CLI  
234D: A7           ???  
234E: 58           CLI  
234F: A7           ???  
2350: 58           CLI  
2351: A7           ???  
2352: 58           CLI  
2353: A7           ???  
2354: 58           CLI  
2355: A7           ???  
2356: 58           CLI  
2357: A7           ???  
2358: 58           CLI  
2359: A7           ???  
235A: 58           CLI  
235B: A7           ???  
235C: 58           CLI  
235D: A7           ???  
235E: 58           CLI  
235F: A7           ???  
2360: 58           CLI  
2361: A7           ???  
2362: 58           CLI  
2363: A7           ???  
2364: 58           CLI  
2365: A7           ???  
2366: 58           CLI  
2367: A7           ???  
2368: 58           CLI  
2369: A7           ???  
236A: 58           CLI  
236B: FF           ???  
236C: 58           CLI  
236D: A7           ???  
236E: 58           CLI  
236F: A7           ???  
2370: 00           BRK  
2371: FF           ???  
2372: 00           BRK  
2373: FF           ???  
2374: 00           BRK  
2375: FF           ???  
2376: 00           BRK  
2377: FF           ???  
2378: 00           BRK  
2379: FF           ???  
237A: 00           BRK  
237B: FF           ???  
237C: 00           BRK  
237D: FF           ???  
237E: 00           BRK  
237F: FF           ???  
2380: A5 FF        LDA  $FF
2382: 00           BRK  
2383: FF           ???  
2384: 00           BRK  
2385: FF           ???  
2386: 00           BRK  
2387: FF           ???  
2388: 00           BRK  
2389: F9 00 FF     SBC  $FF00,Y
238C: 00           BRK  
238D: FF           ???  
238E: 00           BRK  
238F: FF           ???  
2390: 00           BRK  
2391: FF           ???  
2392: 00           BRK  
2393: FF           ???  
2394: 00           BRK  
2395: FF           ???  
2396: 00           BRK  
2397: FF           ???  
2398: 00           BRK  
2399: FF           ???  
239A: 00           BRK  
239B: FF           ???  
239C: 00           BRK  
239D: FF           ???  
239E: 00           BRK  
239F: FF           ???  
23A0: 00           BRK  
23A1: FF           ???  
23A2: 00           BRK  
23A3: FF           ???  
23A4: 00           BRK  
23A5: FF           ???  
23A6: 00           BRK  
23A7: FF           ???  
23A8: 00           BRK  
23A9: FF           ???  
23AA: 00           BRK  
23AB: BB           ???  
23AC: D9 FF 58     CMP  $58FF,Y
23AF: FF           ???  
23B0: 00           BRK  
23B1: FF           ???  
23B2: 00           BRK  
23B3: FF           ???  
23B4: 00           BRK  
23B5: FF           ???  
23B6: 00           BRK  
23B7: FF           ???  
23B8: 00           BRK  
23B9: FF           ???  
23BA: 00           BRK  
23BB: FF           ???  
23BC: 00           BRK  
23BD: FF           ???  
23BE: 00           BRK  
23BF: FF           ???  
23C0: 00           BRK  
23C1: FF           ???  
23C2: 00           BRK  
23C3: FF           ???  
23C4: 00           BRK  
23C5: FF           ???  
23C6: 00           BRK  
23C7: FF           ???  
23C8: 00           BRK  
23C9: FF           ???  
23CA: 00           BRK  
23CB: FF           ???  
23CC: 00           BRK  
23CD: FF           ???  
23CE: 00           BRK  
23CF: FF           ???  
23D0: 00           BRK  
23D1: FF           ???  
23D2: 00           BRK  
23D3: FF           ???  
23D4: 00           BRK  
23D5: FF           ???  
23D6: 00           BRK  
23D7: FF           ???  
23D8: 00           BRK  
23D9: FF           ???  
23DA: 00           BRK  
23DB: FF           ???  
23DC: 00           BRK  
23DD: FF           ???  
23DE: 00           BRK  
23DF: FF           ???  
23E0: 00           BRK  
23E1: FF           ???  
23E2: 00           BRK  
23E3: FF           ???  
23E4: 00           BRK  
23E5: FF           ???  
23E6: 00           BRK  
23E7: FF           ???  
23E8: 00           BRK  
23E9: FF           ???  
23EA: 00           BRK  
23EB: FF           ???  
23EC: CF           ???  
23ED: 04           ???  
23EE: 58           CLI  
23EF: 48           PHA  
23F0: A7           ???  
23F1: 58           CLI  
23F2: A7           ???  
23F3: 58           CLI  
23F4: A7           ???  
23F5: 58           CLI  
23F6: A7           ???  
23F7: 58           CLI  
23F8: A7           ???  
23F9: 58           CLI  
23FA: A7           ???  
23FB: 58           CLI  
23FC: A7           ???  
23FD: 58           CLI  
23FE: FF           ???  
23FF: 58           CLI  
2400: A7           ???  
2401: 58           CLI  
2402: A7           ???  
2403: 58           CLI  
2404: A7           ???  
2405: 58           CLI  
2406: A7           ???  
2407: 58           CLI  
2408: A7           ???  
2409: 58           CLI  
240A: FF           ???  
240B: 58           CLI  
240C: A7           ???  
240D: 58           CLI  
240E: A7           ???  
240F: 58           CLI  
2410: A7           ???  
2411: 58           CLI  
2412: A7           ???  
2413: 58           CLI  
2414: A7           ???  
2415: 58           CLI  
2416: A7           ???  
2417: 58           CLI  
2418: A7           ???  
2419: 58           CLI  
241A: A7           ???  
241B: 58           CLI  
241C: A7           ???  
241D: 58           CLI  
241E: A7           ???  
241F: 58           CLI  
2420: A7           ???  
2421: 58           CLI  
2422: A7           ???  
2423: 58           CLI  
2424: A7           ???  
2425: 58           CLI  
2426: A7           ???  
2427: 58           CLI  
2428: A7           ???  
2429: DB           ???  
242A: FF           ???  
242B: 50 87        BVC  $23B4
242D: 58           CLI  
242E: 6C 58 A7     JMP  ($A758)
2431: 58           CLI  
2432: A7           ???  
2433: 58           CLI  
2434: A7           ???  
2435: 58           CLI  
2436: A7           ???  
2437: 58           CLI  
2438: A7           ???  
2439: 58           CLI  
243A: A7           ???  
243B: 58           CLI  
243C: A7           ???  
243D: 58           CLI  
243E: A7           ???  
243F: 58           CLI  
2440: A7           ???  
2441: 58           CLI  
2442: A7           ???  
2443: 58           CLI  
2444: A7           ???  
2445: 58           CLI  
2446: A7           ???  
2447: 58           CLI  
2448: A7           ???  
2449: 58           CLI  
244A: A7           ???  
244B: 58           CLI  
244C: A7           ???  
244D: 58           CLI  
244E: A7           ???  
244F: 58           CLI  
2450: A7           ???  
2451: 58           CLI  
2452: A7           ???  
2453: 58           CLI  
2454: A7           ???  
2455: 58           CLI  
2456: A7           ???  
2457: 58           CLI  
2458: A7           ???  
2459: 58           CLI  
245A: A7           ???  
245B: 58           CLI  
245C: A7           ???  
245D: 58           CLI  
245E: A7           ???  
245F: 58           CLI  
2460: A7           ???  
2461: 58           CLI  
2462: A7           ???  
2463: 58           CLI  
2464: A7           ???  
2465: 58           CLI  
2466: A7           ???  
2467: 58           CLI  
2468: A7           ???  
2469: 58           CLI  
246A: FF           ???  
246B: 50 A7        BVC  $2414
246D: 58           CLI  
246E: A7           ???  
246F: 00           BRK  
2470: FF           ???  
2471: 00           BRK  
2472: FF           ???  
2473: 00           BRK  
2474: FF           ???  
2475: 00           BRK  
2476: FF           ???  
2477: 00           BRK  
2478: FF           ???  
2479: 00           BRK  
247A: FF           ???  
247B: 00           BRK  
247C: FF           ???  
247D: 00           BRK  
247E: F7           ???  
247F: A5 FF        LDA  $FF
2481: 00           BRK  
2482: FF           ???  
2483: 00           BRK  
2484: FF           ???  
2485: 00           BRK  
2486: FF           ???  
2487: 00           BRK  
2488: FD 00 F7     SBC  $F700,X
248B: 00           BRK  
248C: FF           ???  
248D: 00           BRK  
248E: FF           ???  
248F: 00           BRK  
2490: FF           ???  
2491: 00           BRK  
2492: FF           ???  
2493: 00           BRK  
2494: FF           ???  
2495: 00           BRK  
2496: FF           ???  
2497: 00           BRK  
2498: FF           ???  
2499: 00           BRK  
249A: FF           ???  
249B: 00           BRK  
249C: FF           ???  
249D: 00           BRK  
249E: FF           ???  
249F: 00           BRK  
24A0: FF           ???  
24A1: 00           BRK  
24A2: FF           ???  
24A3: 00           BRK  
24A4: FF           ???  
24A5: 00           BRK  
24A6: FF           ???  
24A7: 00           BRK  
24A8: FF           ???  
24A9: 00           BRK  
24AA: FB           ???  
24AB: D9 FF 58     CMP  $58FF,Y
24AE: F7           ???  
24AF: 00           BRK  
24B0: FF           ???  
24B1: 00           BRK  
24B2: FF           ???  
24B3: 00           BRK  
24B4: FF           ???  
24B5: 00           BRK  
24B6: FF           ???  
24B7: 00           BRK  
24B8: FF           ???  
24B9: 00           BRK  
24BA: FF           ???  
24BB: 00           BRK  
24BC: FF           ???  
24BD: 00           BRK  
24BE: FF           ???  
24BF: 00           BRK  
24C0: FF           ???  
24C1: 00           BRK  
24C2: FF           ???  
24C3: 00           BRK  
24C4: FF           ???  
24C5: 00           BRK  
24C6: FF           ???  
24C7: 00           BRK  
24C8: FF           ???  
24C9: 00           BRK  
24CA: FF           ???  
24CB: 00           BRK  
24CC: FF           ???  
24CD: 00           BRK  
24CE: FF           ???  
24CF: 00           BRK  
24D0: FF           ???  
24D1: 00           BRK  
24D2: FF           ???  
24D3: 00           BRK  
24D4: FF           ???  
24D5: 00           BRK  
24D6: FF           ???  
24D7: 00           BRK  
24D8: FF           ???  
24D9: 00           BRK  
24DA: FF           ???  
24DB: 00           BRK  
24DC: FF           ???  
24DD: 00           BRK  
24DE: FF           ???  
24DF: 00           BRK  
24E0: FF           ???  
24E1: 00           BRK  
24E2: FF           ???  
24E3: 00           BRK  
24E4: FF           ???  
24E5: 00           BRK  
24E6: FF           ???  
24E7: 00           BRK  
24E8: FF           ???  
24E9: 00           BRK  
24EA: FF           ???  
24EB: CF           ???  
24EC: 05 58        ORA  $58
24EE: A7           ???  
24EF: 58           CLI  
24F0: A7           ???  
24F1: 58           CLI  
24F2: A7           ???  
24F3: 58           CLI  
24F4: A7           ???  
24F5: 58           CLI  
24F6: A7           ???  
24F7: 58           CLI  
24F8: A7           ???  
24F9: 58           CLI  
24FA: A7           ???  
24FB: 58           CLI  
24FC: FF           ???  
24FD: 58           CLI  
24FE: A7           ???  
24FF: 58           CLI  
2500: A7           ???  
2501: 58           CLI  
2502: A7           ???  
2503: 58           CLI  
2504: A7           ???  
2505: 58           CLI  
2506: A7           ???  
2507: 58           CLI  
2508: FF           ???  
2509: 58           CLI  
250A: A7           ???  
250B: 58           CLI  
250C: A7           ???  
250D: 58           CLI  
250E: A7           ???  
250F: 58           CLI  
2510: A7           ???  
2511: 58           CLI  
2512: A7           ???  
2513: 58           CLI  
2514: A7           ???  
2515: 58           CLI  
2516: A7           ???  
2517: 58           CLI  
2518: A7           ???  
2519: 58           CLI  
251A: A7           ???  
251B: 58           CLI  
251C: A7           ???  
251D: 58           CLI  
251E: A7           ???  
251F: 58           CLI  
2520: A7           ???  
2521: 58           CLI  
2522: A7           ???  
2523: 58           CLI  
2524: A7           ???  
2525: 58           CLI  
2526: A7           ???  
2527: DF           ???  
2528: FF           ???  
2529: 58           CLI  
252A: 87           ???  
252B: 58           CLI  
252C: 6C 58 A7     JMP  ($A758)
252F: 58           CLI  
2530: A7           ???  
2531: 58           CLI  
2532: A7           ???  
2533: 58           CLI  
2534: A7           ???  
2535: 58           CLI  
2536: A7           ???  
2537: 58           CLI  
2538: A7           ???  
2539: 58           CLI  
253A: A7           ???  
253B: 58           CLI  
253C: A7           ???  
253D: 58           CLI  
253E: A7           ???  
253F: 58           CLI  
2540: A7           ???  
2541: 58           CLI  
2542: A7           ???  
2543: 58           CLI  
2544: A7           ???  
2545: 58           CLI  
2546: A7           ???  
2547: 58           CLI  
2548: A7           ???  
2549: 58           CLI  
254A: A7           ???  
254B: 58           CLI  
254C: A7           ???  
254D: 58           CLI  
254E: A7           ???  
254F: 58           CLI  
2550: A7           ???  
2551: 58           CLI  
2552: A7           ???  
2553: 58           CLI  
2554: A7           ???  
2555: 58           CLI  
2556: A7           ???  
2557: 58           CLI  
2558: A7           ???  
2559: 58           CLI  
255A: A7           ???  
255B: 58           CLI  
255C: A7           ???  
255D: 58           CLI  
255E: A7           ???  
255F: 58           CLI  
2560: A7           ???  
2561: 58           CLI  
2562: A7           ???  
2563: 58           CLI  
2564: A7           ???  
2565: 58           CLI  
2566: A7           ???  
2567: 58           CLI  
2568: FF           ???  
2569: 58           CLI  
256A: A7           ???  
256B: 58           CLI  
256C: A7           ???  
256D: 10 FF        BPL  $256E
256F: 00           BRK  
2570: FF           ???  
2571: 00           BRK  
2572: FF           ???  
2573: 00           BRK  
2574: FF           ???  
2575: 00           BRK  
2576: FF           ???  
2577: 00           BRK  
2578: FF           ???  
2579: 00           BRK  
257A: FF           ???  
257B: 00           BRK  
257C: FF           ???  
257D: A5 FF        LDA  $FF
257F: 00           BRK  
2580: FF           ???  
2581: 00           BRK  
2582: FF           ???  
2583: 00           BRK  
2584: FF           ???  
2585: 00           BRK  
2586: FD 00 FF     SBC  $FF00,X
2589: 00           BRK  
258A: FF           ???  
258B: 00           BRK  
258C: FF           ???  
258D: 00           BRK  
258E: FF           ???  
258F: 00           BRK  
2590: FF           ???  
2591: 00           BRK  
2592: FF           ???  
2593: 00           BRK  
2594: FF           ???  
2595: 00           BRK  
2596: FF           ???  
2597: 00           BRK  
2598: FF           ???  
2599: 00           BRK  
259A: FF           ???  
259B: 00           BRK  
259C: FF           ???  
259D: 00           BRK  
259E: FF           ???  
259F: 00           BRK  
25A0: FF           ???  
25A1: 00           BRK  
25A2: FF           ???  
25A3: 00           BRK  
25A4: FF           ???  
25A5: 00           BRK  
25A6: FF           ???  
25A7: 00           BRK  
25A8: BB           ???  
25A9: D9 FF 58     CMP  $58FF,Y
25AC: FF           ???  
25AD: 00           BRK  
25AE: FF           ???  
25AF: 00           BRK  
25B0: FF           ???  
25B1: 00           BRK  
25B2: FF           ???  
25B3: 00           BRK  
25B4: FF           ???  
25B5: 00           BRK  
25B6: FF           ???  
25B7: 00           BRK  
25B8: FF           ???  
25B9: 00           BRK  
25BA: FF           ???  
25BB: 00           BRK  
25BC: FF           ???  
25BD: 00           BRK  
25BE: FF           ???  
25BF: 00           BRK  
25C0: FF           ???  
25C1: 00           BRK  
25C2: FF           ???  
25C3: 00           BRK  
25C4: FF           ???  
25C5: 00           BRK  
25C6: FF           ???  
25C7: 00           BRK  
25C8: FF           ???  
25C9: 00           BRK  
25CA: FF           ???  
25CB: 00           BRK  
25CC: FF           ???  
25CD: 00           BRK  
25CE: FF           ???  
25CF: 00           BRK  
25D0: FF           ???  
25D1: 00           BRK  
25D2: FF           ???  
25D3: 00           BRK  
25D4: FF           ???  
25D5: 00           BRK  
25D6: FF           ???  
25D7: 00           BRK  
25D8: FF           ???  
25D9: 00           BRK  
25DA: FF           ???  
25DB: 00           BRK  
25DC: FF           ???  
25DD: 00           BRK  
25DE: FF           ???  
25DF: 00           BRK  
25E0: FF           ???  
25E1: 00           BRK  
25E2: FF           ???  
25E3: 00           BRK  
25E4: FF           ???  
25E5: 00           BRK  
25E6: FF           ???  
25E7: 00           BRK  
25E8: FF           ???  
25E9: CF           ???  
25EA: 05 58        ORA  $58
25EC: A7           ???  
25ED: 58           CLI  
25EE: A7           ???  
25EF: 58           CLI  
25F0: A7           ???  
25F1: 58           CLI  
25F2: A7           ???  
25F3: 58           CLI  
25F4: A7           ???  
25F5: 58           CLI  
25F6: A7           ???  
25F7: 58           CLI  
25F8: A7           ???  
25F9: 58           CLI  
25FA: FF           ???  
25FB: 58           CLI  
25FC: A7           ???  
25FD: 58           CLI  
25FE: A7           ???  
25FF: 58           CLI  
2600: A7           ???  
2601: 58           CLI  
2602: A7           ???  
2603: 58           CLI  
2604: A7           ???  
2605: 58           CLI  
2606: FF           ???  
2607: 58           CLI  
2608: A7           ???  
2609: 58           CLI  
260A: A7           ???  
260B: 58           CLI  
260C: A7           ???  
260D: 58           CLI  
260E: A7           ???  
260F: 58           CLI  
2610: A7           ???  
2611: 58           CLI  
2612: A7           ???  
2613: 58           CLI  
2614: A7           ???  
2615: 58           CLI  
2616: A7           ???  
2617: 58           CLI  
2618: A7           ???  
2619: 58           CLI  
261A: A7           ???  
261B: 58           CLI  
261C: A7           ???  
261D: 58           CLI  
261E: A7           ???  
261F: 58           CLI  
2620: A7           ???  
2621: 58           CLI  
2622: A7           ???  
2623: 58           CLI  
2624: A7           ???  
2625: 5E FF 50     LSR  $50FF,X
2628: 87           ???  
2629: 58           CLI  
262A: 6C 58 A7     JMP  ($A758)
262D: 58           CLI  
262E: A7           ???  
262F: 58           CLI  
2630: A7           ???  
2631: 58           CLI  
2632: A7           ???  
2633: 58           CLI  
2634: A7           ???  
2635: 58           CLI  
2636: A7           ???  
2637: 58           CLI  
2638: A7           ???  
2639: 58           CLI  
263A: A7           ???  
263B: 58           CLI  
263C: A7           ???  
263D: 58           CLI  
263E: A7           ???  
263F: 58           CLI  
2640: A7           ???  
2641: 58           CLI  
2642: A7           ???  
2643: 58           CLI  
2644: A7           ???  
2645: 58           CLI  
2646: A7           ???  
2647: 58           CLI  
2648: A7           ???  
2649: 58           CLI  
264A: A7           ???  
264B: 58           CLI  
264C: A7           ???  
264D: 58           CLI  
264E: A7           ???  
264F: 58           CLI  
2650: A7           ???  
2651: 58           CLI  
2652: A7           ???  
2653: 58           CLI  
2654: A7           ???  
2655: 58           CLI  
2656: A7           ???  
2657: 58           CLI  
2658: A7           ???  
2659: 58           CLI  
265A: A7           ???  
265B: 58           CLI  
265C: A7           ???  
265D: 58           CLI  
265E: A7           ???  
265F: 58           CLI  
2660: A7           ???  
2661: 58           CLI  
2662: A7           ???  
2663: 58           CLI  
2664: A7           ???  
2665: 58           CLI  
2666: FF           ???  
2667: 50 A7        BVC  $2610
2669: 58           CLI  
266A: A7           ???  
266B: 00           BRK  
266C: FF           ???  
266D: 00           BRK  
266E: FF           ???  
266F: 00           BRK  
2670: FF           ???  
2671: 00           BRK  
2672: FF           ???  
2673: 00           BRK  
2674: FF           ???  
2675: 00           BRK  
2676: FF           ???  
2677: 00           BRK  
2678: FF           ???  
2679: 00           BRK  
267A: FF           ???  
267B: A5 FF        LDA  $FF
267D: 00           BRK  
267E: FF           ???  
267F: 00           BRK  
2680: FF           ???  
2681: 00           BRK  
2682: FF           ???  
2683: 00           BRK  
2684: FD 00 FF     SBC  $FF00,X
2687: 00           BRK  
2688: FF           ???  
2689: 00           BRK  
268A: FF           ???  
268B: 00           BRK  
268C: FF           ???  
268D: 00           BRK  
268E: FF           ???  
268F: 00           BRK  
2690: FF           ???  
2691: 00           BRK  
2692: FF           ???  
2693: 00           BRK  
2694: FF           ???  
2695: 00           BRK  
2696: FF           ???  
2697: 00           BRK  
2698: FF           ???  
2699: 00           BRK  
269A: FF           ???  
269B: 00           BRK  
269C: FF           ???  
269D: 00           BRK  
269E: FF           ???  
269F: 00           BRK  
26A0: FF           ???  
26A1: 00           BRK  
26A2: FF           ???  
26A3: 00           BRK  
26A4: FF           ???  
26A5: 00           BRK  
26A6: FB           ???  
26A7: D9 FF 58     CMP  $58FF,Y
26AA: FF           ???  
26AB: 00           BRK  
26AC: FF           ???  
26AD: 00           BRK  
26AE: FF           ???  
26AF: 00           BRK  
26B0: FF           ???  
26B1: 00           BRK  
26B2: FF           ???  
26B3: 00           BRK  
26B4: FF           ???  
26B5: 00           BRK  
26B6: FF           ???  
26B7: 00           BRK  
26B8: FF           ???  
26B9: 00           BRK  
26BA: FF           ???  
26BB: 00           BRK  
26BC: FF           ???  
26BD: 00           BRK  
26BE: FF           ???  
26BF: 00           BRK  
26C0: FF           ???  
26C1: 00           BRK  
26C2: FF           ???  
26C3: 00           BRK  
26C4: FF           ???  
26C5: 00           BRK  
26C6: FF           ???  
26C7: 00           BRK  
26C8: FF           ???  
26C9: 00           BRK  
26CA: FF           ???  
26CB: 00           BRK  
26CC: FF           ???  
26CD: 00           BRK  
26CE: FF           ???  
26CF: 00           BRK  
26D0: FF           ???  
26D1: 00           BRK  
26D2: FF           ???  
26D3: 00           BRK  
26D4: FF           ???  
26D5: 00           BRK  
26D6: FF           ???  
26D7: 00           BRK  
26D8: FF           ???  
26D9: 00           BRK  
26DA: FF           ???  
26DB: 00           BRK  
26DC: FF           ???  
26DD: 00           BRK  
26DE: FF           ???  
26DF: 00           BRK  
26E0: FF           ???  
26E1: 00           BRK  
26E2: FF           ???  
26E3: 00           BRK  
26E4: FF           ???  
26E5: 00           BRK  
26E6: FF           ???  
26E7: CF           ???  
26E8: 05 58        ORA  $58
26EA: A7           ???  
26EB: 58           CLI  
26EC: A7           ???  
26ED: 58           CLI  
26EE: A7           ???  
26EF: 58           CLI  
26F0: A7           ???  
26F1: 58           CLI  
26F2: A7           ???  
26F3: 58           CLI  
26F4: A7           ???  
26F5: 58           CLI  
26F6: A7           ???  
26F7: 58           CLI  
26F8: FF           ???  
26F9: 58           CLI  
26FA: A7           ???  
26FB: 58           CLI  
26FC: A7           ???  
26FD: 58           CLI  
26FE: A7           ???  
26FF: 58           CLI  
2700: A7           ???  
2701: 58           CLI  
2702: A7           ???  
2703: 58           CLI  
2704: FF           ???  
2705: 58           CLI  
2706: A7           ???  
2707: 58           CLI  
2708: A7           ???  
2709: 58           CLI  
270A: A7           ???  
270B: 58           CLI  
270C: A7           ???  
270D: 58           CLI  
270E: A7           ???  
270F: 58           CLI  
2710: A7           ???  
2711: 58           CLI  
2712: A7           ???  
2713: 58           CLI  
2714: A7           ???  
2715: 58           CLI  
2716: A7           ???  
2717: 58           CLI  
2718: A7           ???  
2719: 58           CLI  
271A: A7           ???  
271B: 58           CLI  
271C: A7           ???  
271D: 58           CLI  
271E: A7           ???  
271F: 58           CLI  
2720: A7           ???  
2721: 58           CLI  
2722: A7           ???  
2723: 5B           ???  
2724: FF           ???  
2725: 58           CLI  
2726: 87           ???  
2727: 58           CLI  
2728: 6C 58 A7     JMP  ($A758)
272B: 58           CLI  
272C: A7           ???  
272D: 58           CLI  
272E: A7           ???  
272F: 58           CLI  
2730: A7           ???  
2731: 58           CLI  
2732: A7           ???  
2733: 58           CLI  
2734: A7           ???  
2735: 58           CLI  
2736: A7           ???  
2737: 58           CLI  
2738: A7           ???  
2739: 58           CLI  
273A: A7           ???  
273B: 58           CLI  
273C: A7           ???  
273D: 58           CLI  
273E: A7           ???  
273F: 58           CLI  
2740: A7           ???  
2741: 58           CLI  
2742: A7           ???  
2743: 58           CLI  
2744: A7           ???  
2745: 58           CLI  
2746: A7           ???  
2747: 58           CLI  
2748: A7           ???  
2749: 58           CLI  
274A: A7           ???  
274B: 58           CLI  
274C: A7           ???  
274D: 58           CLI  
274E: A7           ???  
274F: 58           CLI  
2750: A7           ???  
2751: 58           CLI  
2752: A7           ???  
2753: 58           CLI  
2754: A7           ???  
2755: 58           CLI  
2756: A7           ???  
2757: 58           CLI  
2758: A7           ???  
2759: 58           CLI  
275A: A7           ???  
275B: 58           CLI  
275C: A7           ???  
275D: 58           CLI  
275E: A7           ???  
275F: 58           CLI  
2760: A7           ???  
2761: 58           CLI  
2762: A7           ???  
2763: 58           CLI  
2764: FF           ???  
2765: 58           CLI  
2766: A7           ???  
2767: 58           CLI  
2768: A7           ???  
2769: 10 FF        BPL  $276A
276B: 00           BRK  
276C: FF           ???  
276D: 00           BRK  
276E: FF           ???  
276F: 00           BRK  
2770: FF           ???  
2771: 00           BRK  
2772: FF           ???  
2773: 00           BRK  
2774: FF           ???  
2775: 00           BRK  
2776: FF           ???  
2777: 00           BRK  
2778: FF           ???  
2779: A5 FF        LDA  $FF
277B: 00           BRK  
277C: FF           ???  
277D: 00           BRK  
277E: FF           ???  
277F: 00           BRK  
2780: FF           ???  
2781: 00           BRK  
2782: FD 00 FF     SBC  $FF00,X
2785: 00           BRK  
2786: FF           ???  
2787: 00           BRK  
2788: FF           ???  
2789: 00           BRK  
278A: FF           ???  
278B: 00           BRK  
278C: FF           ???  
278D: 00           BRK  
278E: FF           ???  
278F: 00           BRK  
2790: FF           ???  
2791: 00           BRK  
2792: FF           ???  
2793: 00           BRK  
2794: FF           ???  
2795: 00           BRK  
2796: FF           ???  
2797: 00           BRK  
2798: FF           ???  
2799: 00           BRK  
279A: FF           ???  
279B: 00           BRK  
279C: FF           ???  
279D: 00           BRK  
279E: FF           ???  
279F: 00           BRK  
27A0: FF           ???  
27A1: 00           BRK  
27A2: FF           ???  
27A3: 00           BRK  
27A4: BB           ???  
27A5: D9 FF 58     CMP  $58FF,Y
27A8: FF           ???  
27A9: 00           BRK  
27AA: FF           ???  
27AB: 00           BRK  
27AC: FF           ???  
27AD: 00           BRK  
27AE: FF           ???  
27AF: 00           BRK  
27B0: FF           ???  
27B1: 00           BRK  
27B2: FF           ???  
27B3: 00           BRK  
27B4: FF           ???  
27B5: 00           BRK  
27B6: FF           ???  
27B7: 00           BRK  
27B8: FF           ???  
27B9: 00           BRK  
27BA: FF           ???  
27BB: 00           BRK  
27BC: FF           ???  
27BD: 00           BRK  
27BE: FF           ???  
27BF: 00           BRK  
27C0: FF           ???  
27C1: 00           BRK  
27C2: FF           ???  
27C3: 00           BRK  
27C4: FF           ???  
27C5: 00           BRK  
27C6: FF           ???  
27C7: 00           BRK  
27C8: FF           ???  
27C9: 00           BRK  
27CA: FF           ???  
27CB: 00           BRK  
27CC: FF           ???  
27CD: 00           BRK  
27CE: FF           ???  
27CF: 00           BRK  
27D0: FF           ???  
27D1: 00           BRK  
27D2: FF           ???  
27D3: 00           BRK  
27D4: FF           ???  
27D5: 00           BRK  
27D6: FF           ???  
27D7: 00           BRK  
27D8: FF           ???  
27D9: 00           BRK  
27DA: FF           ???  
27DB: 00           BRK  
27DC: FF           ???  
27DD: 00           BRK  
27DE: FF           ???  
27DF: 00           BRK  
27E0: FF           ???  
27E1: 00           BRK  
27E2: FF           ???  
27E3: 00           BRK  
27E4: FF           ???  
27E5: CF           ???  
27E6: 05 58        ORA  $58
27E8: A7           ???  
27E9: 58           CLI  
27EA: A7           ???  
27EB: 58           CLI  
27EC: A7           ???  
27ED: 58           CLI  
27EE: A7           ???  
27EF: 58           CLI  
27F0: A7           ???  
27F1: 58           CLI  
27F2: A7           ???  
27F3: 58           CLI  
27F4: A7           ???  
27F5: 58           CLI  
27F6: FF           ???  
27F7: 58           CLI  
27F8: A7           ???  
27F9: 58           CLI  
27FA: A7           ???  
27FB: 58           CLI  
27FC: A7           ???  
27FD: 58           CLI  
27FE: A7           ???  
27FF: 58           CLI  
2800: A7           ???  
2801: 58           CLI  
2802: FF           ???  
2803: 58           CLI  
2804: A7           ???  
2805: 58           CLI  
2806: A7           ???  
2807: 58           CLI  
2808: A7           ???  
2809: 58           CLI  
280A: A7           ???  
280B: 58           CLI  
280C: A7           ???  
280D: 58           CLI  
280E: A7           ???  
280F: 58           CLI  
2810: A7           ???  
2811: 58           CLI  
2812: A7           ???  
2813: 58           CLI  
2814: A7           ???  
2815: 58           CLI  
2816: A7           ???  
2817: 58           CLI  
2818: A7           ???  
2819: 58           CLI  
281A: A7           ???  
281B: 58           CLI  
281C: A7           ???  
281D: 58           CLI  
281E: A7           ???  
281F: 58           CLI  
2820: A7           ???  
2821: DB           ???  
2822: FF           ???  
2823: 50 87        BVC  $27AC
2825: 58           CLI  
2826: 6C 58 A7     JMP  ($A758)
2829: 58           CLI  
282A: A7           ???  
282B: 58           CLI  
282C: A7           ???  
282D: 58           CLI  
282E: A7           ???  
282F: 58           CLI  
2830: A7           ???  
2831: 58           CLI  
2832: A7           ???  
2833: 58           CLI  
2834: A7           ???  
2835: 58           CLI  
2836: A7           ???  
2837: 58           CLI  
2838: A7           ???  
2839: 58           CLI  
283A: A7           ???  
283B: 58           CLI  
283C: A7           ???  
283D: 58           CLI  
283E: A7           ???  
283F: 58           CLI  
2840: A7           ???  
2841: 58           CLI  
2842: A7           ???  
2843: 58           CLI  
2844: A7           ???  
2845: 58           CLI  
2846: A7           ???  
2847: 58           CLI  
2848: A7           ???  
2849: 58           CLI  
284A: A7           ???  
284B: 58           CLI  
284C: A7           ???  
284D: 58           CLI  
284E: A7           ???  
284F: 58           CLI  
2850: A7           ???  
2851: 58           CLI  
2852: A7           ???  
2853: 58           CLI  
2854: A7           ???  
2855: 58           CLI  
2856: A7           ???  
2857: 58           CLI  
2858: A7           ???  
2859: 58           CLI  
285A: A7           ???  
285B: 58           CLI  
285C: A7           ???  
285D: 58           CLI  
285E: A7           ???  
285F: 58           CLI  
2860: A7           ???  
2861: 58           CLI  
2862: FF           ???  
2863: 50 A7        BVC  $280C
2865: 58           CLI  
2866: A7           ???  
2867: 00           BRK  
2868: FF           ???  
2869: 00           BRK  
286A: FF           ???  
286B: 00           BRK  
286C: FF           ???  
286D: 00           BRK  
286E: FF           ???  
286F: 00           BRK  
2870: FF           ???  
2871: 00           BRK  
2872: FF           ???  
2873: 00           BRK  
2874: FF           ???  
2875: 00           BRK  
2876: FF           ???  
2877: A5 FF        LDA  $FF
2879: 00           BRK  
287A: FF           ???  
287B: 00           BRK  
287C: FF           ???  
287D: 00           BRK  
287E: FF           ???  
287F: 00           BRK  
2880: FD 00 FF     SBC  $FF00,X
2883: 00           BRK  
2884: FF           ???  
2885: 00           BRK  
2886: FF           ???  
2887: 00           BRK  
2888: FF           ???  
2889: 00           BRK  
288A: FF           ???  
288B: 00           BRK  
288C: FF           ???  
288D: 00           BRK  
288E: FF           ???  
288F: 00           BRK  
2890: FF           ???  
2891: 00           BRK  
2892: FF           ???  
2893: 00           BRK  
2894: FF           ???  
2895: 00           BRK  
2896: FF           ???  
2897: 00           BRK  
2898: FF           ???  
2899: 00           BRK  
289A: FF           ???  
289B: 00           BRK  
289C: FF           ???  
289D: 00           BRK  
289E: FF           ???  
289F: 00           BRK  
28A0: FF           ???  
28A1: 00           BRK  
28A2: FB           ???  
28A3: D9 FF 58     CMP  $58FF,Y
28A6: FF           ???  
28A7: 00           BRK  
28A8: FF           ???  
28A9: 00           BRK  
28AA: FF           ???  
28AB: 00           BRK  
28AC: FF           ???  
28AD: 00           BRK  
28AE: FF           ???  
28AF: 00           BRK  
28B0: FF           ???  
28B1: 00           BRK  
28B2: FF           ???  
28B3: 00           BRK  
28B4: FF           ???  
28B5: 00           BRK  
28B6: FF           ???  
28B7: 00           BRK  
28B8: FF           ???  
28B9: 00           BRK  
28BA: FF           ???  
28BB: 00           BRK  
28BC: FF           ???  
28BD: 00           BRK  
28BE: FF           ???  
28BF: 00           BRK  
28C0: FF           ???  
28C1: 00           BRK  
28C2: FF           ???  
28C3: 00           BRK  
28C4: FF           ???  
28C5: 00           BRK  
28C6: FF           ???  
28C7: 00           BRK  
28C8: FF           ???  
28C9: 00           BRK  
28CA: FF           ???  
28CB: 00           BRK  
28CC: FF           ???  
28CD: 00           BRK  
28CE: FF           ???  
28CF: 00           BRK  
28D0: FF           ???  
28D1: 00           BRK  
28D2: FF           ???  
28D3: 00           BRK  
28D4: FF           ???  
28D5: 00           BRK  
28D6: FF           ???  
28D7: 00           BRK  
28D8: FF           ???  
28D9: 00           BRK  
28DA: FF           ???  
28DB: 00           BRK  
28DC: FF           ???  
28DD: 00           BRK  
28DE: FF           ???  
28DF: 00           BRK  
28E0: FF           ???  
28E1: 00           BRK  
28E2: FF           ???  
28E3: CF           ???  
28E4: 05 58        ORA  $58
28E6: A7           ???  
28E7: 58           CLI  
28E8: A7           ???  
28E9: 58           CLI  
28EA: A7           ???  
28EB: 58           CLI  
28EC: A7           ???  
28ED: 58           CLI  
28EE: A7           ???  
28EF: 58           CLI  
28F0: A7           ???  
28F1: 58           CLI  
28F2: A7           ???  
28F3: 58           CLI  
28F4: FF           ???  
28F5: 58           CLI  
28F6: A7           ???  
28F7: 58           CLI  
28F8: A7           ???  
28F9: 58           CLI  
28FA: A7           ???  
28FB: 58           CLI  
28FC: A7           ???  
28FD: 58           CLI  
28FE: A7           ???  
28FF: 58           CLI  
2900: FF           ???  
2901: 58           CLI  
2902: A7           ???  
2903: 58           CLI  
2904: A7           ???  
2905: 58           CLI  
2906: A7           ???  
2907: 58           CLI  
2908: A7           ???  
2909: 58           CLI  
290A: A7           ???  
290B: 58           CLI  
290C: A7           ???  
290D: 58           CLI  
290E: A7           ???  
290F: 58           CLI  
2910: A7           ???  
2911: 58           CLI  
2912: A7           ???  
2913: 58           CLI  
2914: A7           ???  
2915: 58           CLI  
2916: A7           ???  
2917: 58           CLI  
2918: A7           ???  
2919: 58           CLI  
291A: A7           ???  
291B: 58           CLI  
291C: A7           ???  
291D: 58           CLI  
291E: A7           ???  
291F: D9 FF 58     CMP  $58FF,Y
2922: 87           ???  
2923: 58           CLI  
2924: 6C 58 A7     JMP  ($A758)
2927: 58           CLI  
2928: A7           ???  
2929: 58           CLI  
292A: A7           ???  
292B: 58           CLI  
292C: A7           ???  
292D: 58           CLI  
292E: A7           ???  
292F: 58           CLI  
2930: A7           ???  
2931: 58           CLI  
2932: A7           ???  
2933: 58           CLI  
2934: A7           ???  
2935: 58           CLI  
2936: A7           ???  
2937: 58           CLI  
2938: A7           ???  
2939: 58           CLI  
293A: A7           ???  
293B: 58           CLI  
293C: A7           ???  
293D: 58           CLI  
293E: A7           ???  
293F: 58           CLI  
2940: A7           ???  
2941: 58           CLI  
2942: A7           ???  
2943: 58           CLI  
2944: A7           ???  
2945: 58           CLI  
2946: A7           ???  
2947: 58           CLI  
2948: A7           ???  
2949: 58           CLI  
294A: A7           ???  
294B: 58           CLI  
294C: A7           ???  
294D: 58           CLI  
294E: A7           ???  
294F: 58           CLI  
2950: A7           ???  
2951: 58           CLI  
2952: A7           ???  
2953: 58           CLI  
2954: A7           ???  
2955: 58           CLI  
2956: A7           ???  
2957: 58           CLI  
2958: A7           ???  
2959: 58           CLI  
295A: A7           ???  
295B: 58           CLI  
295C: A7           ???  
295D: 58           CLI  
295E: A7           ???  
295F: 58           CLI  
2960: FF           ???  
2961: 58           CLI  
2962: A7           ???  
2963: 58           CLI  
2964: A7           ???  
2965: 00           BRK  
2966: FF           ???  
2967: 00           BRK  
2968: FF           ???  
2969: 00           BRK  
296A: FF           ???  
296B: 00           BRK  
296C: FF           ???  
296D: 00           BRK  
296E: FF           ???  
296F: 00           BRK  
2970: FF           ???  
2971: 00           BRK  
2972: FF           ???  
2973: 00           BRK  
2974: FF           ???  
2975: A5 FF        LDA  $FF
2977: 00           BRK  
2978: FF           ???  
2979: 00           BRK  
297A: FF           ???  
297B: 00           BRK  
297C: FF           ???  
297D: 00           BRK  
297E: FD 00 FF     SBC  $FF00,X
2981: 00           BRK  
2982: FF           ???  
2983: 00           BRK  
2984: FF           ???  
2985: 00           BRK  
2986: FF           ???  
2987: 00           BRK  
2988: FF           ???  
2989: 00           BRK  
298A: FF           ???  
298B: 00           BRK  
298C: FF           ???  
298D: 00           BRK  
298E: FF           ???  
298F: 00           BRK  
2990: FF           ???  
2991: 00           BRK  
2992: FF           ???  
2993: 00           BRK  
2994: FF           ???  
2995: 00           BRK  
2996: FF           ???  
2997: 00           BRK  
2998: FF           ???  
2999: 00           BRK  
299A: FF           ???  
299B: 00           BRK  
299C: FF           ???  
299D: 00           BRK  
299E: FF           ???  
299F: 00           BRK  
29A0: FB           ???  
29A1: D9 FF 58     CMP  $58FF,Y
29A4: FF           ???  
29A5: 00           BRK  
29A6: FF           ???  
29A7: 00           BRK  
29A8: FF           ???  
29A9: 00           BRK  
29AA: FF           ???  
29AB: 00           BRK  
29AC: FF           ???  
29AD: 00           BRK  
29AE: FF           ???  
29AF: 00           BRK  
29B0: FF           ???  
29B1: 00           BRK  
29B2: FF           ???  
29B3: 00           BRK  
29B4: FF           ???  
29B5: 00           BRK  
29B6: FF           ???  
29B7: 00           BRK  
29B8: FF           ???  
29B9: 00           BRK  
29BA: FF           ???  
29BB: 00           BRK  
29BC: FF           ???  
29BD: 00           BRK  
29BE: FF           ???  
29BF: 00           BRK  
29C0: FF           ???  
29C1: 00           BRK  
29C2: FF           ???  
29C3: 00           BRK  
29C4: FF           ???  
29C5: 00           BRK  
29C6: FF           ???  
29C7: 00           BRK  
29C8: FF           ???  
29C9: 00           BRK  
29CA: FF           ???  
29CB: 00           BRK  
29CC: FF           ???  
29CD: 00           BRK  
29CE: FF           ???  
29CF: 00           BRK  
29D0: FF           ???  
29D1: 00           BRK  
29D2: FF           ???  
29D3: 00           BRK  
29D4: FF           ???  
29D5: 00           BRK  
29D6: FF           ???  
29D7: 00           BRK  
29D8: FF           ???  
29D9: 00           BRK  
29DA: FF           ???  
29DB: 00           BRK  
29DC: FF           ???  
29DD: 00           BRK  
29DE: FF           ???  
29DF: 00           BRK  
29E0: FF           ???  
29E1: CF           ???  
29E2: 05 58        ORA  $58
29E4: A7           ???  
29E5: 58           CLI  
29E6: A7           ???  
29E7: 58           CLI  
29E8: A7           ???  
29E9: 58           CLI  
29EA: A7           ???  
29EB: 58           CLI  
29EC: A7           ???  
29ED: 58           CLI  
29EE: A7           ???  
29EF: 58           CLI  
29F0: A7           ???  
29F1: 58           CLI  
29F2: FF           ???  
29F3: 58           CLI  
29F4: A7           ???  
29F5: 58           CLI  
29F6: A7           ???  
29F7: 58           CLI  
29F8: A7           ???  
29F9: 58           CLI  
29FA: A7           ???  
29FB: 58           CLI  
29FC: A7           ???  
29FD: 58           CLI  
29FE: FF           ???  
29FF: 58           CLI  
2A00: A7           ???  
2A01: 58           CLI  
2A02: A7           ???  
2A03: 58           CLI  
2A04: A7           ???  
2A05: 58           CLI  
2A06: A7           ???  
2A07: 58           CLI  
2A08: A7           ???  
2A09: 58           CLI  
2A0A: A7           ???  
2A0B: 58           CLI  
2A0C: A7           ???  
2A0D: 58           CLI  
2A0E: A7           ???  
2A0F: 58           CLI  
2A10: A7           ???  
2A11: 58           CLI  
2A12: A7           ???  
2A13: 58           CLI  
2A14: A7           ???  
2A15: 58           CLI  
2A16: A7           ???  
2A17: 58           CLI  
2A18: A7           ???  
2A19: 58           CLI  
2A1A: A7           ???  
2A1B: 58           CLI  
2A1C: A7           ???  
2A1D: 5B           ???  
2A1E: FF           ???  
2A1F: 50 A7        BVC  $29C8
2A21: 58           CLI  
2A22: 6C 58 A7     JMP  ($A758)
2A25: 58           CLI  
2A26: A7           ???  
2A27: 58           CLI  
2A28: A7           ???  
2A29: 58           CLI  
2A2A: A7           ???  
2A2B: 58           CLI  
2A2C: A7           ???  
2A2D: 58           CLI  
2A2E: A7           ???  
2A2F: 58           CLI  
2A30: A7           ???  
2A31: 58           CLI  
2A32: A7           ???  
2A33: 58           CLI  
2A34: A7           ???  
2A35: 58           CLI  
2A36: A7           ???  
2A37: 58           CLI  
2A38: A7           ???  
2A39: 58           CLI  
2A3A: A7           ???  
2A3B: 58           CLI  
2A3C: A7           ???  
2A3D: 58           CLI  
2A3E: A7           ???  
2A3F: 58           CLI  
2A40: A7           ???  
2A41: 58           CLI  
2A42: A7           ???  
2A43: 58           CLI  
2A44: A7           ???  
2A45: 58           CLI  
2A46: A7           ???  
2A47: 58           CLI  
2A48: A7           ???  
2A49: 58           CLI  
2A4A: A7           ???  
2A4B: 58           CLI  
2A4C: A7           ???  
2A4D: 58           CLI  
2A4E: A7           ???  
2A4F: 58           CLI  
2A50: A7           ???  
2A51: 58           CLI  
2A52: A7           ???  
2A53: 58           CLI  
2A54: A7           ???  
2A55: 58           CLI  
2A56: A7           ???  
2A57: 58           CLI  
2A58: A7           ???  
2A59: 58           CLI  
2A5A: A7           ???  
2A5B: 58           CLI  
2A5C: A7           ???  
2A5D: 58           CLI  
2A5E: FF           ???  
2A5F: 50 A7        BVC  $2A08
2A61: 58           CLI  
2A62: A7           ???  
2A63: 00           BRK  
2A64: FF           ???  
2A65: 00           BRK  
2A66: FF           ???  
2A67: 00           BRK  
2A68: FF           ???  
2A69: 00           BRK  
2A6A: FF           ???  
2A6B: 00           BRK  
2A6C: FF           ???  
2A6D: 00           BRK  
2A6E: FF           ???  
2A6F: 00           BRK  
2A70: FF           ???  
2A71: 00           BRK  
2A72: FF           ???  
2A73: A5 FF        LDA  $FF
2A75: 00           BRK  
2A76: FF           ???  
2A77: 00           BRK  
2A78: FF           ???  
2A79: 00           BRK  
2A7A: FF           ???  
2A7B: 00           BRK  
2A7C: FD 00 FF     SBC  $FF00,X
2A7F: 00           BRK  
2A80: FF           ???  
2A81: 00           BRK  
2A82: FF           ???  
2A83: 00           BRK  
2A84: FF           ???  
2A85: 00           BRK  
2A86: FF           ???  
2A87: 00           BRK  
2A88: FF           ???  
2A89: 00           BRK  
2A8A: FF           ???  
2A8B: 00           BRK  
2A8C: FF           ???  
2A8D: 00           BRK  
2A8E: FF           ???  
2A8F: 00           BRK  
2A90: FF           ???  
2A91: 00           BRK  
2A92: FF           ???  
2A93: 00           BRK  
2A94: FF           ???  
2A95: 00           BRK  
2A96: FF           ???  
2A97: 00           BRK  
2A98: FF           ???  
2A99: 00           BRK  
2A9A: FF           ???  
2A9B: 00           BRK  
2A9C: FF           ???  
2A9D: 00           BRK  
2A9E: BB           ???  
2A9F: D9 FF 58     CMP  $58FF,Y
2AA2: FF           ???  
2AA3: 00           BRK  
2AA4: FF           ???  
2AA5: 00           BRK  
2AA6: FF           ???  
2AA7: 00           BRK  
2AA8: FF           ???  
2AA9: 00           BRK  
2AAA: FF           ???  
2AAB: 00           BRK  
2AAC: FF           ???  
2AAD: 00           BRK  
2AAE: FF           ???  
2AAF: 00           BRK  
2AB0: FF           ???  
2AB1: 00           BRK  
2AB2: FF           ???  
2AB3: 00           BRK  
2AB4: FF           ???  
2AB5: 00           BRK  
2AB6: FF           ???  
2AB7: 00           BRK  
2AB8: FF           ???  
2AB9: 00           BRK  
2ABA: FF           ???  
2ABB: 00           BRK  
2ABC: FF           ???  
2ABD: 00           BRK  
2ABE: FF           ???  
2ABF: 00           BRK  
2AC0: FF           ???  
2AC1: 00           BRK  
2AC2: FF           ???  
2AC3: 00           BRK  
2AC4: FF           ???  
2AC5: 00           BRK  
2AC6: FF           ???  
2AC7: 00           BRK  
2AC8: FF           ???  
2AC9: 00           BRK  
2ACA: FF           ???  
2ACB: 00           BRK  
2ACC: FF           ???  
2ACD: 00           BRK  
2ACE: FF           ???  
2ACF: 00           BRK  
2AD0: FF           ???  
2AD1: 00           BRK  
2AD2: FF           ???  
2AD3: 00           BRK  
2AD4: FF           ???  
2AD5: 00           BRK  
2AD6: FF           ???  
2AD7: 00           BRK  
2AD8: FF           ???  
2AD9: 00           BRK  
2ADA: FF           ???  
2ADB: 00           BRK  
2ADC: FF           ???  
2ADD: 00           BRK  
2ADE: FF           ???  
2ADF: 58           CLI  
2AE0: 78           SEI  
2AE1: CF           ???  
2AE2: 03           ???  
2AE3: 58           CLI  
2AE4: A7           ???  
2AE5: 58           CLI  
2AE6: A7           ???  
2AE7: 58           CLI  
2AE8: A7           ???  
2AE9: 58           CLI  
2AEA: A7           ???  
2AEB: 58           CLI  
2AEC: A7           ???  
2AED: 58           CLI  
2AEE: A7           ???  
2AEF: 58           CLI  
2AF0: A7           ???  
2AF1: 58           CLI  
2AF2: FF           ???  
2AF3: 58           CLI  
2AF4: A7           ???  
2AF5: 58           CLI  
2AF6: A7           ???  
2AF7: 58           CLI  
2AF8: A7           ???  
2AF9: 58           CLI  
2AFA: A7           ???  
2AFB: 58           CLI  
2AFC: A7           ???  
2AFD: 58           CLI  
2AFE: FF           ???  
2AFF: 58           CLI  
2B00: A7           ???  
2B01: 58           CLI  
2B02: A7           ???  
2B03: 58           CLI  
2B04: A7           ???  
2B05: 58           CLI  
2B06: A7           ???  
2B07: 58           CLI  
2B08: A7           ???  
2B09: 58           CLI  
2B0A: A7           ???  
2B0B: 58           CLI  
2B0C: A7           ???  
2B0D: 58           CLI  
2B0E: A7           ???  
2B0F: 58           CLI  
2B10: A7           ???  
2B11: 58           CLI  
2B12: A7           ???  
2B13: 58           CLI  
2B14: A7           ???  
2B15: 58           CLI  
2B16: A7           ???  
2B17: 58           CLI  
2B18: A7           ???  
2B19: 58           CLI  
2B1A: A7           ???  
2B1B: 58           CLI  
2B1C: A7           ???  
2B1D: D9 FF 58     CMP  $58FF,Y
2B20: 87           ???  
2B21: 58           CLI  
2B22: 6C 58 A7     JMP  ($A758)
2B25: 58           CLI  
2B26: A7           ???  
2B27: 58           CLI  
2B28: A7           ???  
2B29: 58           CLI  
2B2A: A7           ???  
2B2B: 58           CLI  
2B2C: A7           ???  
2B2D: 58           CLI  
2B2E: A7           ???  
2B2F: 58           CLI  
2B30: A7           ???  
2B31: 58           CLI  
2B32: A7           ???  
2B33: 58           CLI  
2B34: A7           ???  
2B35: 58           CLI  
2B36: A7           ???  
2B37: 58           CLI  
2B38: A7           ???  
2B39: 58           CLI  
2B3A: A7           ???  
2B3B: 58           CLI  
2B3C: A7           ???  
2B3D: 58           CLI  
2B3E: A7           ???  
2B3F: 58           CLI  
2B40: A7           ???  
2B41: 58           CLI  
2B42: A7           ???  
2B43: 58           CLI  
2B44: A7           ???  
2B45: 58           CLI  
2B46: A7           ???  
2B47: 58           CLI  
2B48: A7           ???  
2B49: 58           CLI  
2B4A: A7           ???  
2B4B: 58           CLI  
2B4C: A7           ???  
2B4D: 58           CLI  
2B4E: A7           ???  
2B4F: 58           CLI  
2B50: A7           ???  
2B51: 58           CLI  
2B52: A7           ???  
2B53: 58           CLI  
2B54: A7           ???  
2B55: 58           CLI  
2B56: A7           ???  
2B57: 58           CLI  
2B58: A7           ???  
2B59: 58           CLI  
2B5A: A7           ???  
2B5B: 58           CLI  
2B5C: A7           ???  
2B5D: 58           CLI  
2B5E: FF           ???  
2B5F: 58           CLI  
2B60: A7           ???  
2B61: 58           CLI  
2B62: A7           ???  
2B63: 00           BRK  
2B64: FF           ???  
2B65: 00           BRK  
2B66: FF           ???  
2B67: 00           BRK  
2B68: FF           ???  
2B69: 00           BRK  
2B6A: FF           ???  
2B6B: 00           BRK  
2B6C: FF           ???  
2B6D: 00           BRK  
2B6E: FF           ???  
2B6F: 00           BRK  
2B70: FF           ???  
2B71: 00           BRK  
2B72: FF           ???  
2B73: A5 FF        LDA  $FF
2B75: 00           BRK  
2B76: FF           ???  
2B77: 00           BRK  
2B78: FF           ???  
2B79: 00           BRK  
2B7A: FF           ???  
2B7B: 00           BRK  
2B7C: FD 00 FF     SBC  $FF00,X
2B7F: 00           BRK  
2B80: FF           ???  
2B81: 00           BRK  
2B82: FF           ???  
2B83: 00           BRK  
2B84: FF           ???  
2B85: 00           BRK  
2B86: FF           ???  
2B87: 00           BRK  
2B88: FF           ???  
2B89: 00           BRK  
2B8A: FF           ???  
2B8B: 00           BRK  
2B8C: FF           ???  
2B8D: 00           BRK  
2B8E: FF           ???  
2B8F: 00           BRK  
2B90: FF           ???  
2B91: 00           BRK  
2B92: FF           ???  
2B93: 00           BRK  
2B94: FF           ???  
2B95: 00           BRK  
2B96: FF           ???  
2B97: 00           BRK  
2B98: FF           ???  
2B99: 00           BRK  
2B9A: FF           ???  
2B9B: 00           BRK  
2B9C: FF           ???  
2B9D: 00           BRK  
2B9E: FB           ???  
2B9F: D9 FF 58     CMP  $58FF,Y
2BA2: FF           ???  
2BA3: 00           BRK  
2BA4: FF           ???  
2BA5: 00           BRK  
2BA6: FF           ???  
2BA7: 00           BRK  
2BA8: FF           ???  
2BA9: 00           BRK  
2BAA: FF           ???  
2BAB: 00           BRK  
2BAC: FF           ???  
2BAD: 00           BRK  
2BAE: FF           ???  
2BAF: 00           BRK  
2BB0: FF           ???  
2BB1: 00           BRK  
2BB2: FF           ???  
2BB3: 00           BRK  
2BB4: FF           ???  
2BB5: 00           BRK  
2BB6: FF           ???  
2BB7: 00           BRK  
2BB8: FF           ???  
2BB9: 00           BRK  
2BBA: FF           ???  
2BBB: 00           BRK  
2BBC: FF           ???  
2BBD: 00           BRK  
2BBE: FF           ???  
2BBF: 00           BRK  
2BC0: FF           ???  
2BC1: 00           BRK  
2BC2: FF           ???  
2BC3: 00           BRK  
2BC4: FF           ???  
2BC5: 00           BRK  
2BC6: FF           ???  
2BC7: 00           BRK  
2BC8: FF           ???  
2BC9: 00           BRK  
2BCA: FF           ???  
2BCB: 00           BRK  
2BCC: FF           ???  
2BCD: 00           BRK  
2BCE: FF           ???  
2BCF: 00           BRK  
2BD0: FF           ???  
2BD1: 00           BRK  
2BD2: FF           ???  
2BD3: 00           BRK  
2BD4: FF           ???  
2BD5: 00           BRK  
2BD6: FF           ???  
2BD7: 00           BRK  
2BD8: FF           ???  
2BD9: 00           BRK  
2BDA: FF           ???  
2BDB: 00           BRK  
2BDC: FF           ???  
2BDD: 00           BRK  
2BDE: FF           ???  
2BDF: CF           ???  
2BE0: 05 58        ORA  $58
2BE2: A7           ???  
2BE3: 58           CLI  
2BE4: A7           ???  
2BE5: 58           CLI  
2BE6: A7           ???  
2BE7: 58           CLI  
2BE8: A7           ???  
2BE9: 58           CLI  
2BEA: A7           ???  
2BEB: 58           CLI  
2BEC: A7           ???  
2BED: 58           CLI  
2BEE: A7           ???  
2BEF: 58           CLI  
2BF0: FF           ???  
2BF1: 58           CLI  
2BF2: A7           ???  
2BF3: 58           CLI  
2BF4: A7           ???  
2BF5: 58           CLI  
2BF6: A7           ???  
2BF7: 58           CLI  
2BF8: A7           ???  
2BF9: 58           CLI  
2BFA: A7           ???  
2BFB: 58           CLI  
2BFC: FF           ???  
2BFD: 58           CLI  
2BFE: A7           ???  
2BFF: 58           CLI  
2C00: A7           ???  
2C01: 58           CLI  
2C02: A7           ???  
2C03: 58           CLI  
2C04: A7           ???  
2C05: 58           CLI  
2C06: A7           ???  
2C07: 58           CLI  
2C08: A7           ???  
2C09: 58           CLI  
2C0A: A7           ???  
2C0B: 58           CLI  
2C0C: A7           ???  
2C0D: 58           CLI  
2C0E: A7           ???  
2C0F: 58           CLI  
2C10: A7           ???  
2C11: 58           CLI  
2C12: A7           ???  
2C13: 58           CLI  
2C14: A7           ???  
2C15: 58           CLI  
2C16: A7           ???  
2C17: 58           CLI  
2C18: A7           ???  
2C19: 58           CLI  
2C1A: A7           ???  
2C1B: 5E FF 58     LSR  $58FF,X
2C1E: 87           ???  
2C1F: 58           CLI  
2C20: 6C 58 A7     JMP  ($A758)
2C23: 58           CLI  
2C24: A7           ???  
2C25: 58           CLI  
2C26: A7           ???  
2C27: 58           CLI  
2C28: A7           ???  
2C29: 58           CLI  
2C2A: A7           ???  
2C2B: 58           CLI  
2C2C: A7           ???  
2C2D: 58           CLI  
2C2E: A7           ???  
2C2F: 58           CLI  
2C30: A7           ???  
2C31: 58           CLI  
2C32: A7           ???  
2C33: 58           CLI  
2C34: A7           ???  
2C35: 58           CLI  
2C36: A7           ???  
2C37: 58           CLI  
2C38: A7           ???  
2C39: 58           CLI  
2C3A: A7           ???  
2C3B: 58           CLI  
2C3C: A7           ???  
2C3D: 58           CLI  
2C3E: A7           ???  
2C3F: 58           CLI  
2C40: A7           ???  
2C41: 58           CLI  
2C42: A7           ???  
2C43: 58           CLI  
2C44: A7           ???  
2C45: 58           CLI  
2C46: A7           ???  
2C47: 58           CLI  
2C48: A7           ???  
2C49: 58           CLI  
2C4A: A7           ???  
2C4B: 58           CLI  
2C4C: A7           ???  
2C4D: 58           CLI  
2C4E: A7           ???  
2C4F: 58           CLI  
2C50: A7           ???  
2C51: 58           CLI  
2C52: A7           ???  
2C53: 58           CLI  
2C54: A7           ???  
2C55: 58           CLI  
2C56: A7           ???  
2C57: 58           CLI  
2C58: A7           ???  
2C59: 58           CLI  
2C5A: A7           ???  
2C5B: 58           CLI  
2C5C: FF           ???  
2C5D: 58           CLI  
2C5E: A7           ???  
2C5F: 58           CLI  
2C60: A7           ???  
2C61: 00           BRK  
2C62: FF           ???  
2C63: 00           BRK  
2C64: FF           ???  
2C65: 00           BRK  
2C66: FF           ???  
2C67: 00           BRK  
2C68: FF           ???  
2C69: 00           BRK  
2C6A: FF           ???  
2C6B: 00           BRK  
2C6C: FF           ???  
2C6D: 00           BRK  
2C6E: FF           ???  
2C6F: 00           BRK  
2C70: FF           ???  
2C71: A5 FF        LDA  $FF
2C73: 00           BRK  
2C74: FF           ???  
2C75: 00           BRK  
2C76: FF           ???  
2C77: 00           BRK  
2C78: FF           ???  
2C79: 00           BRK  
2C7A: FD 00 FF     SBC  $FF00,X
2C7D: 00           BRK  
2C7E: FF           ???  
2C7F: 00           BRK  
2C80: FF           ???  
2C81: 00           BRK  
2C82: FF           ???  
2C83: 00           BRK  
2C84: FF           ???  
2C85: 00           BRK  
2C86: FF           ???  
2C87: 00           BRK  
2C88: FF           ???  
2C89: 00           BRK  
2C8A: FF           ???  
2C8B: 00           BRK  
2C8C: FF           ???  
2C8D: 00           BRK  
2C8E: FF           ???  
2C8F: 00           BRK  
2C90: FF           ???  
2C91: 00           BRK  
2C92: FF           ???  
2C93: 00           BRK  
2C94: FF           ???  
2C95: 00           BRK  
2C96: FF           ???  
2C97: 00           BRK  
2C98: FF           ???  
2C99: 00           BRK  
2C9A: FF           ???  
2C9B: 00           BRK  
2C9C: FB           ???  
2C9D: D9 FF 58     CMP  $58FF,Y
2CA0: F7           ???  
2CA1: 00           BRK  
2CA2: FF           ???  
2CA3: 00           BRK  
2CA4: FF           ???  
2CA5: 00           BRK  
2CA6: FF           ???  
2CA7: 00           BRK  
2CA8: FF           ???  
2CA9: 00           BRK  
2CAA: FF           ???  
2CAB: 00           BRK  
2CAC: FF           ???  
2CAD: 00           BRK  
2CAE: FF           ???  
2CAF: 00           BRK  
2CB0: FF           ???  
2CB1: 00           BRK  
2CB2: FF           ???  
2CB3: 00           BRK  
2CB4: FF           ???  
2CB5: 00           BRK  
2CB6: FF           ???  
2CB7: 00           BRK  
2CB8: FF           ???  
2CB9: 00           BRK  
2CBA: FF           ???  
2CBB: 00           BRK  
2CBC: FF           ???  
2CBD: 00           BRK  
2CBE: FF           ???  
2CBF: 00           BRK  
2CC0: FF           ???  
2CC1: 00           BRK  
2CC2: FF           ???  
2CC3: 00           BRK  
2CC4: FF           ???  
2CC5: 00           BRK  
2CC6: FF           ???  
2CC7: 00           BRK  
2CC8: FF           ???  
2CC9: 00           BRK  
2CCA: FF           ???  
2CCB: 00           BRK  
2CCC: FF           ???  
2CCD: 00           BRK  
2CCE: FF           ???  
2CCF: 00           BRK  
2CD0: FF           ???  
2CD1: 00           BRK  
2CD2: FF           ???  
2CD3: 00           BRK  
2CD4: FF           ???  
2CD5: 00           BRK  
2CD6: FF           ???  
2CD7: 00           BRK  
2CD8: FF           ???  
2CD9: 00           BRK  
2CDA: FF           ???  
2CDB: 00           BRK  
2CDC: FF           ???  
2CDD: CF           ???  
2CDE: 05 58        ORA  $58
2CE0: A7           ???  
2CE1: 58           CLI  
2CE2: A7           ???  
2CE3: 58           CLI  
2CE4: A7           ???  
2CE5: 58           CLI  
2CE6: A7           ???  
2CE7: 58           CLI  
2CE8: A7           ???  
2CE9: 58           CLI  
2CEA: A7           ???  
2CEB: 58           CLI  
2CEC: A7           ???  
2CED: 58           CLI  
2CEE: FF           ???  
2CEF: 58           CLI  
2CF0: A7           ???  
2CF1: 58           CLI  
2CF2: A7           ???  
2CF3: 58           CLI  
2CF4: A7           ???  
2CF5: 58           CLI  
2CF6: A7           ???  
2CF7: 58           CLI  
2CF8: A7           ???  
2CF9: 58           CLI  
2CFA: FF           ???  
2CFB: 58           CLI  
2CFC: A7           ???  
2CFD: 58           CLI  
2CFE: A7           ???  
2CFF: 58           CLI  
2D00: A7           ???  
2D01: 58           CLI  
2D02: A7           ???  
2D03: 58           CLI  
2D04: A7           ???  
2D05: 58           CLI  
2D06: A7           ???  
2D07: 58           CLI  
2D08: A7           ???  
2D09: 58           CLI  
2D0A: A7           ???  
2D0B: 58           CLI  
2D0C: A7           ???  
2D0D: 58           CLI  
2D0E: A7           ???  
2D0F: 58           CLI  
2D10: A7           ???  
2D11: 58           CLI  
2D12: A7           ???  
2D13: 58           CLI  
2D14: A7           ???  
2D15: 58           CLI  
2D16: A7           ???  
2D17: 58           CLI  
2D18: A7           ???  
2D19: FB           ???  
2D1A: FF           ???  
2D1B: 58           CLI  
2D1C: 87           ???  
2D1D: 58           CLI  
2D1E: 6C 58 A7     JMP  ($A758)
2D21: 58           CLI  
2D22: A7           ???  
2D23: 58           CLI  
2D24: A7           ???  
2D25: 58           CLI  
2D26: A7           ???  
2D27: 58           CLI  
2D28: A7           ???  
2D29: 58           CLI  
2D2A: A7           ???  
2D2B: 58           CLI  
2D2C: A7           ???  
2D2D: 58           CLI  
2D2E: A7           ???  
2D2F: 58           CLI  
2D30: A7           ???  
2D31: 58           CLI  
2D32: A7           ???  
2D33: 58           CLI  
2D34: A7           ???  
2D35: 58           CLI  
2D36: A7           ???  
2D37: 58           CLI  
2D38: A7           ???  
2D39: 58           CLI  
2D3A: A7           ???  
2D3B: 58           CLI  
2D3C: A7           ???  
2D3D: 58           CLI  
2D3E: A7           ???  
2D3F: 58           CLI  
2D40: A7           ???  
2D41: 58           CLI  
2D42: A7           ???  
2D43: 58           CLI  
2D44: A7           ???  
2D45: 58           CLI  
2D46: A7           ???  
2D47: 58           CLI  
2D48: A7           ???  
2D49: 58           CLI  
2D4A: A7           ???  
2D4B: 58           CLI  
2D4C: A7           ???  
2D4D: 58           CLI  
2D4E: A7           ???  
2D4F: 58           CLI  
2D50: A7           ???  
2D51: 58           CLI  
2D52: A7           ???  
2D53: 58           CLI  
2D54: A7           ???  
2D55: 58           CLI  
2D56: A7           ???  
2D57: 58           CLI  
2D58: A7           ???  
2D59: 58           CLI  
2D5A: FF           ???  
2D5B: 58           CLI  
2D5C: A7           ???  
2D5D: 58           CLI  
2D5E: A7           ???  
2D5F: 00           BRK  
2D60: FF           ???  
2D61: 00           BRK  
2D62: FF           ???  
2D63: 00           BRK  
2D64: FF           ???  
2D65: 00           BRK  
2D66: FF           ???  
2D67: 00           BRK  
2D68: FF           ???  
2D69: 00           BRK  
2D6A: FF           ???  
2D6B: 00           BRK  
2D6C: FF           ???  
2D6D: 00           BRK  
2D6E: FF           ???  
2D6F: A5 FF        LDA  $FF
2D71: 00           BRK  
2D72: FF           ???  
2D73: 00           BRK  
2D74: FF           ???  
2D75: 00           BRK  
2D76: FF           ???  
2D77: 00           BRK  
2D78: FD 00 FF     SBC  $FF00,X
2D7B: 00           BRK  
2D7C: FF           ???  
2D7D: 00           BRK  
2D7E: FF           ???  
2D7F: 00           BRK  
2D80: FF           ???  
2D81: 00           BRK  
2D82: FF           ???  
2D83: 00           BRK  
2D84: FF           ???  
2D85: 00           BRK  
2D86: FF           ???  
2D87: 00           BRK  
2D88: FF           ???  
2D89: 00           BRK  
2D8A: FF           ???  
2D8B: 00           BRK  
2D8C: FF           ???  
2D8D: 00           BRK  
2D8E: FF           ???  
2D8F: 00           BRK  
2D90: FF           ???  
2D91: 00           BRK  
2D92: FF           ???  
2D93: 00           BRK  
2D94: FF           ???  
2D95: 00           BRK  
2D96: FF           ???  
2D97: 00           BRK  
2D98: FF           ???  
2D99: 00           BRK  
2D9A: FB           ???  
2D9B: D9 FF 58     CMP  $58FF,Y
2D9E: FF           ???  
2D9F: 00           BRK  
2DA0: FF           ???  
2DA1: 00           BRK  
2DA2: FF           ???  
2DA3: 00           BRK  
2DA4: FF           ???  
2DA5: 00           BRK  
2DA6: FF           ???  
2DA7: 00           BRK  
2DA8: FF           ???  
2DA9: 00           BRK  
2DAA: FF           ???  
2DAB: 00           BRK  
2DAC: FF           ???  
2DAD: 00           BRK  
2DAE: FF           ???  
2DAF: 00           BRK  
2DB0: FF           ???  
2DB1: 00           BRK  
2DB2: FF           ???  
2DB3: 00           BRK  
2DB4: FF           ???  
2DB5: 00           BRK  
2DB6: FF           ???  
2DB7: 00           BRK  
2DB8: FF           ???  
2DB9: 00           BRK  
2DBA: FF           ???  
2DBB: 00           BRK  
2DBC: FF           ???  
2DBD: 00           BRK  
2DBE: FF           ???  
2DBF: 00           BRK  
2DC0: FF           ???  
2DC1: 00           BRK  
2DC2: FF           ???  
2DC3: 00           BRK  
2DC4: FF           ???  
2DC5: 00           BRK  
2DC6: FF           ???  
2DC7: 00           BRK  
2DC8: FF           ???  
2DC9: 00           BRK  
2DCA: FF           ???  
2DCB: 00           BRK  
2DCC: FF           ???  
2DCD: 00           BRK  
2DCE: FF           ???  
2DCF: 00           BRK  
2DD0: FF           ???  
2DD1: 00           BRK  
2DD2: FF           ???  
2DD3: 00           BRK  
2DD4: FF           ???  
2DD5: 00           BRK  
2DD6: FF           ???  
2DD7: 00           BRK  
2DD8: FF           ???  
2DD9: 00           BRK  
2DDA: FF           ???  
2DDB: CF           ???  
2DDC: 04           ???  
2DDD: 58           CLI  
2DDE: 48           PHA  
2DDF: A7           ???  
2DE0: 58           CLI  
2DE1: A7           ???  
2DE2: 58           CLI  
2DE3: A7           ???  
2DE4: 58           CLI  
2DE5: A7           ???  
2DE6: 58           CLI  
2DE7: A7           ???  
2DE8: 58           CLI  
2DE9: A7           ???  
2DEA: 58           CLI  
2DEB: A7           ???  
2DEC: 58           CLI  
2DED: FF           ???  
2DEE: 58           CLI  
2DEF: A7           ???  
2DF0: 58           CLI  
2DF1: A7           ???  
2DF2: 58           CLI  
2DF3: A7           ???  
2DF4: 58           CLI  
2DF5: A7           ???  
2DF6: 58           CLI  
2DF7: A7           ???  
2DF8: 58           CLI  
2DF9: FF           ???  
2DFA: 58           CLI  
2DFB: A7           ???  
2DFC: 58           CLI  
2DFD: A7           ???  
2DFE: 58           CLI  
2DFF: A7           ???  
2E00: 58           CLI  
2E01: A7           ???  
2E02: 58           CLI  
2E03: A7           ???  
2E04: 58           CLI  
2E05: A7           ???  
2E06: 58           CLI  
2E07: A7           ???  
2E08: 58           CLI  
2E09: A7           ???  
2E0A: 58           CLI  
2E0B: A7           ???  
2E0C: 58           CLI  
2E0D: A7           ???  
2E0E: 58           CLI  
2E0F: A7           ???  
2E10: 58           CLI  
2E11: A7           ???  
2E12: 58           CLI  
2E13: A7           ???  
2E14: 58           CLI  
2E15: A7           ???  
2E16: 58           CLI  
2E17: A7           ???  
2E18: 7F           ???  
2E19: FF           ???  
2E1A: 50 A7        BVC  $2DC3
2E1C: 58           CLI  
2E1D: 6C 58 A7     JMP  ($A758)
2E20: 58           CLI  
2E21: A7           ???  
2E22: 58           CLI  
2E23: A7           ???  
2E24: 58           CLI  
2E25: A7           ???  
2E26: 58           CLI  
2E27: A7           ???  
2E28: 58           CLI  
2E29: A7           ???  
2E2A: 58           CLI  
2E2B: A7           ???  
2E2C: 58           CLI  
2E2D: A7           ???  
2E2E: 58           CLI  
2E2F: A7           ???  
2E30: 58           CLI  
2E31: A7           ???  
2E32: 58           CLI  
2E33: A7           ???  
2E34: 58           CLI  
2E35: A7           ???  
2E36: 58           CLI  
2E37: A7           ???  
2E38: 58           CLI  
2E39: A7           ???  
2E3A: 58           CLI  
2E3B: A7           ???  
2E3C: 58           CLI  
2E3D: A7           ???  
2E3E: 58           CLI  
2E3F: A7           ???  
2E40: 58           CLI  
2E41: A7           ???  
2E42: 58           CLI  
2E43: A7           ???  
2E44: 58           CLI  
2E45: A7           ???  
2E46: 58           CLI  
2E47: A7           ???  
2E48: 58           CLI  
2E49: A7           ???  
2E4A: 58           CLI  
2E4B: A7           ???  
2E4C: 58           CLI  
2E4D: A7           ???  
2E4E: 58           CLI  
2E4F: A7           ???  
2E50: 58           CLI  
2E51: A7           ???  
2E52: 58           CLI  
2E53: A7           ???  
2E54: 58           CLI  
2E55: A7           ???  
2E56: 58           CLI  
2E57: A7           ???  
2E58: 58           CLI  
2E59: FF           ???  
2E5A: 50 A7        BVC  $2E03
2E5C: 58           CLI  
2E5D: A7           ???  
2E5E: 10 FF        BPL  $2E5F
2E60: 00           BRK  
2E61: FF           ???  
2E62: 00           BRK  
2E63: FF           ???  
2E64: 00           BRK  
2E65: FF           ???  
2E66: 00           BRK  
2E67: FF           ???  
2E68: 00           BRK  
2E69: FF           ???  
2E6A: 00           BRK  
2E6B: FF           ???  
2E6C: 00           BRK  
2E6D: FF           ???  
2E6E: A5 FF        LDA  $FF
2E70: 00           BRK  
2E71: FF           ???  
2E72: 00           BRK  
2E73: FF           ???  
2E74: 00           BRK  
2E75: FF           ???  
2E76: 00           BRK  
2E77: FD 00 FF     SBC  $FF00,X
2E7A: 00           BRK  
2E7B: FF           ???  
2E7C: 00           BRK  
2E7D: FF           ???  
2E7E: 00           BRK  
2E7F: FF           ???  
2E80: 00           BRK  
2E81: FF           ???  
2E82: 00           BRK  
2E83: FF           ???  
2E84: 00           BRK  
2E85: FF           ???  
2E86: 00           BRK  
2E87: FF           ???  
2E88: 00           BRK  
2E89: FF           ???  
2E8A: 00           BRK  
2E8B: FF           ???  
2E8C: 00           BRK  
2E8D: FF           ???  
2E8E: 00           BRK  
2E8F: FF           ???  
2E90: 00           BRK  
2E91: FF           ???  
2E92: 00           BRK  
2E93: FF           ???  
2E94: 00           BRK  
2E95: FF           ???  
2E96: 00           BRK  
2E97: FF           ???  
2E98: 00           BRK  
2E99: FB           ???  
2E9A: D9 FF 58     CMP  $58FF,Y
2E9D: FF           ???  
2E9E: 00           BRK  
2E9F: FF           ???  
2EA0: 00           BRK  
2EA1: FF           ???  
2EA2: 00           BRK  
2EA3: FF           ???  
2EA4: 00           BRK  
2EA5: FF           ???  
2EA6: 00           BRK  
2EA7: FF           ???  
2EA8: 00           BRK  
2EA9: FF           ???  
2EAA: 00           BRK  
2EAB: FF           ???  
2EAC: 00           BRK  
2EAD: FF           ???  
2EAE: 00           BRK  
2EAF: FF           ???  
2EB0: 00           BRK  
2EB1: FF           ???  
2EB2: 00           BRK  
2EB3: FF           ???  
2EB4: 00           BRK  
2EB5: FF           ???  
2EB6: 00           BRK  
2EB7: FF           ???  
2EB8: 00           BRK  
2EB9: FF           ???  
2EBA: 00           BRK  
2EBB: FF           ???  
2EBC: 00           BRK  
2EBD: FF           ???  
2EBE: 00           BRK  
2EBF: FF           ???  
2EC0: 00           BRK  
2EC1: FF           ???  
2EC2: 00           BRK  
2EC3: FF           ???  
2EC4: 00           BRK  
2EC5: FF           ???  
2EC6: 00           BRK  
2EC7: FF           ???  
2EC8: 00           BRK  
2EC9: FF           ???  
2ECA: 00           BRK  
2ECB: FF           ???  
2ECC: 00           BRK  
2ECD: FF           ???  
2ECE: 00           BRK  
2ECF: FF           ???  
2ED0: 00           BRK  
2ED1: FF           ???  
2ED2: 00           BRK  
2ED3: FF           ???  
2ED4: 00           BRK  
2ED5: FF           ???  
2ED6: 00           BRK  
2ED7: FF           ???  
2ED8: 00           BRK  
2ED9: FF           ???  
2EDA: 58           CLI  
2EDB: 78           SEI  
2EDC: 58           CLI  
2EDD: 58           CLI  
2EDE: 48           PHA  
2EDF: A7           ???  
2EE0: 58           CLI  
2EE1: A7           ???  
2EE2: 58           CLI  
2EE3: A7           ???  
2EE4: 58           CLI  
2EE5: A7           ???  
2EE6: 58           CLI  
2EE7: A7           ???  
2EE8: 58           CLI  
2EE9: A7           ???  
2EEA: 58           CLI  
2EEB: A7           ???  
2EEC: 58           CLI  
2EED: FF           ???  
2EEE: 58           CLI  
2EEF: A7           ???  
2EF0: 58           CLI  
2EF1: A7           ???  
2EF2: 58           CLI  
2EF3: A7           ???  
2EF4: 58           CLI  
2EF5: A7           ???  
2EF6: 58           CLI  
2EF7: A7           ???  
2EF8: 58           CLI  
2EF9: FF           ???  
2EFA: 58           CLI  
2EFB: A7           ???  
2EFC: 58           CLI  
2EFD: A7           ???  
2EFE: 58           CLI  
2EFF: A7           ???  
2F00: 58           CLI  
2F01: A7           ???  
2F02: 58           CLI  
2F03: A7           ???  
2F04: 58           CLI  
2F05: A7           ???  
2F06: 58           CLI  
2F07: A7           ???  
2F08: 58           CLI  
2F09: A7           ???  
2F0A: 58           CLI  
2F0B: A7           ???  
2F0C: 58           CLI  
2F0D: A7           ???  
2F0E: 58           CLI  
2F0F: A7           ???  
2F10: 58           CLI  
2F11: A7           ???  
2F12: 58           CLI  
2F13: A7           ???  
2F14: 58           CLI  
2F15: A7           ???  
2F16: 58           CLI  
2F17: A7           ???  
2F18: FE FF 58     INC  $58FF,X
2F1B: 87           ???  
2F1C: 58           CLI  
2F1D: 6C 58 A7     JMP  ($A758)
2F20: 58           CLI  
2F21: A7           ???  
2F22: 58           CLI  
2F23: A7           ???  
2F24: 58           CLI  
2F25: A7           ???  
2F26: 58           CLI  
2F27: A7           ???  
2F28: 58           CLI  
2F29: A7           ???  
2F2A: 58           CLI  
2F2B: A7           ???  
2F2C: 58           CLI  
2F2D: A7           ???  
2F2E: 58           CLI  
2F2F: A7           ???  
2F30: 58           CLI  
2F31: A7           ???  
2F32: 58           CLI  
2F33: A7           ???  
2F34: 58           CLI  
2F35: A7           ???  
2F36: 58           CLI  
2F37: A7           ???  
2F38: 58           CLI  
2F39: A7           ???  
2F3A: 58           CLI  
2F3B: A7           ???  
2F3C: 58           CLI  
2F3D: A7           ???  
2F3E: 58           CLI  
2F3F: A7           ???  
2F40: 58           CLI  
2F41: A7           ???  
2F42: 58           CLI  
2F43: A7           ???  
2F44: 58           CLI  
2F45: A7           ???  
2F46: 58           CLI  
2F47: A7           ???  
2F48: 58           CLI  
2F49: A7           ???  
2F4A: 58           CLI  
2F4B: A7           ???  
2F4C: 58           CLI  
2F4D: A7           ???  
2F4E: 58           CLI  
2F4F: A7           ???  
2F50: 58           CLI  
2F51: A7           ???  
2F52: 58           CLI  
2F53: A7           ???  
2F54: 58           CLI  
2F55: A7           ???  
2F56: 58           CLI  
2F57: A7           ???  
2F58: 58           CLI  
2F59: FF           ???  
2F5A: 58           CLI  
2F5B: A7           ???  
2F5C: 58           CLI  
2F5D: A7           ???  
2F5E: 00           BRK  
2F5F: FF           ???  
2F60: 00           BRK  
2F61: FF           ???  
2F62: 00           BRK  
2F63: FF           ???  
2F64: 00           BRK  
2F65: FF           ???  
2F66: 00           BRK  
2F67: FF           ???  
2F68: 00           BRK  
2F69: FF           ???  
2F6A: 00           BRK  
2F6B: FF           ???  
2F6C: 00           BRK  
2F6D: F7           ???  
2F6E: A5 FF        LDA  $FF
2F70: 00           BRK  
2F71: FF           ???  
2F72: 00           BRK  
2F73: FF           ???  
2F74: 00           BRK  
2F75: FF           ???  
2F76: 00           BRK  
2F77: FD 00 F7     SBC  $F700,X
2F7A: 00           BRK  
2F7B: FF           ???  
2F7C: 00           BRK  
2F7D: FF           ???  
2F7E: 00           BRK  
2F7F: FF           ???  
2F80: 00           BRK  
2F81: FF           ???  
2F82: 00           BRK  
2F83: FF           ???  
2F84: 00           BRK  
2F85: FF           ???  
2F86: 00           BRK  
2F87: FF           ???  
2F88: 00           BRK  
2F89: FF           ???  
2F8A: 00           BRK  
2F8B: FF           ???  
2F8C: 00           BRK  
2F8D: FF           ???  
2F8E: 00           BRK  
2F8F: FF           ???  
2F90: 00           BRK  
2F91: FF           ???  
2F92: 00           BRK  
2F93: FF           ???  
2F94: 00           BRK  
2F95: FF           ???  
2F96: 00           BRK  
2F97: FF           ???  
2F98: 00           BRK  
2F99: BB           ???  
2F9A: D9 FF 58     CMP  $58FF,Y
2F9D: F7           ???  
2F9E: 00           BRK  
2F9F: FF           ???  
2FA0: 00           BRK  
2FA1: FF           ???  
2FA2: 00           BRK  
2FA3: FF           ???  
2FA4: 00           BRK  
2FA5: FF           ???  
2FA6: 00           BRK  
2FA7: FF           ???  
2FA8: 00           BRK  
2FA9: FF           ???  
2FAA: 00           BRK  
2FAB: FF           ???  
2FAC: 00           BRK  
2FAD: FF           ???  
2FAE: 00           BRK  
2FAF: FF           ???  
2FB0: 00           BRK  
2FB1: FF           ???  
2FB2: 00           BRK  
2FB3: FF           ???  
2FB4: 00           BRK  
2FB5: FF           ???  
2FB6: 00           BRK  
2FB7: FF           ???  
2FB8: 00           BRK  
2FB9: FF           ???  
2FBA: 00           BRK  
2FBB: FF           ???  
2FBC: 00           BRK  
2FBD: FF           ???  
2FBE: 00           BRK  
2FBF: FF           ???  
2FC0: 00           BRK  
2FC1: FF           ???  
2FC2: 00           BRK  
2FC3: FF           ???  
2FC4: 00           BRK  
2FC5: FF           ???  
2FC6: 00           BRK  
2FC7: FF           ???  
2FC8: 00           BRK  
2FC9: FF           ???  
2FCA: 00           BRK  
2FCB: FF           ???  
2FCC: 00           BRK  
2FCD: FF           ???  
2FCE: 00           BRK  
2FCF: FF           ???  
2FD0: 00           BRK  
2FD1: FF           ???  
2FD2: 00           BRK  
2FD3: FF           ???  
2FD4: 00           BRK  
2FD5: FF           ???  
2FD6: 00           BRK  
2FD7: FF           ???  
2FD8: 00           BRK  
2FD9: FF           ???  
2FDA: CF           ???  
2FDB: 05 58        ORA  $58
2FDD: A7           ???  
2FDE: 58           CLI  
2FDF: A7           ???  
2FE0: 58           CLI  
2FE1: A7           ???  
2FE2: 58           CLI  
2FE3: A7           ???  
2FE4: 58           CLI  
2FE5: A7           ???  
2FE6: 58           CLI  
2FE7: A7           ???  
2FE8: 58           CLI  
2FE9: A7           ???  
2FEA: 58           CLI  
2FEB: FF           ???  
2FEC: 58           CLI  
2FED: A7           ???  
2FEE: 58           CLI  
2FEF: A7           ???  
2FF0: 58           CLI  
2FF1: A7           ???  
2FF2: 58           CLI  
2FF3: A7           ???  
2FF4: 58           CLI  
2FF5: A7           ???  
2FF6: 58           CLI  
2FF7: FF           ???  
2FF8: 58           CLI  
2FF9: A7           ???  
2FFA: 58           CLI  
2FFB: A7           ???  
2FFC: 58           CLI  
2FFD: A7           ???  
2FFE: 58           CLI  
2FFF: A7           ???  
3000: 58           CLI  
3001: A7           ???  
3002: 58           CLI  
3003: A7           ???  
3004: 58           CLI  
3005: A7           ???  
3006: 58           CLI  
3007: A7           ???  
3008: 58           CLI  
3009: A7           ???  
300A: 58           CLI  
300B: A7           ???  
300C: 58           CLI  
300D: A7           ???  
300E: 58           CLI  
300F: A7           ???  
3010: 58           CLI  
3011: A7           ???  
3012: 58           CLI  
3013: A7           ???  
3014: 58           CLI  
3015: A7           ???  
3016: DA           ???  
3017: FF           ???  
3018: 50 87        BVC  $2FA1
301A: 58           CLI  
301B: 6C 58 A7     JMP  ($A758)
301E: 58           CLI  
301F: A7           ???  
3020: 58           CLI  
3021: A7           ???  
3022: 58           CLI  
3023: A7           ???  
3024: 58           CLI  
3025: A7           ???  
3026: 58           CLI  
3027: A7           ???  
3028: 58           CLI  
3029: A7           ???  
302A: 58           CLI  
302B: A7           ???  
302C: 58           CLI  
302D: A7           ???  
302E: 58           CLI  
302F: A7           ???  
3030: 58           CLI  
3031: A7           ???  
3032: 58           CLI  
3033: A7           ???  
3034: 58           CLI  
3035: A7           ???  
3036: 58           CLI  
3037: A7           ???  
3038: 58           CLI  
3039: A7           ???  
303A: 58           CLI  
303B: A7           ???  
303C: 58           CLI  
303D: A7           ???  
303E: 58           CLI  
303F: A7           ???  
3040: 58           CLI  
3041: A7           ???  
3042: 58           CLI  
3043: A7           ???  
3044: 58           CLI  
3045: A7           ???  
3046: 58           CLI  
3047: A7           ???  
3048: 58           CLI  
3049: A7           ???  
304A: 58           CLI  
304B: A7           ???  
304C: 58           CLI  
304D: A7           ???  
304E: 58           CLI  
304F: A7           ???  
3050: 58           CLI  
3051: A7           ???  
3052: 58           CLI  
3053: A7           ???  
3054: 58           CLI  
3055: A7           ???  
3056: 58           CLI  
3057: FF           ???  
3058: 50 A7        BVC  $3001
305A: 58           CLI  
305B: A7           ???  
305C: 00           BRK  
305D: FF           ???  
305E: 00           BRK  
305F: FF           ???  
3060: 00           BRK  
3061: FF           ???  
3062: 00           BRK  
3063: FF           ???  
3064: 00           BRK  
3065: FF           ???  
3066: 00           BRK  
3067: FF           ???  
3068: 00           BRK  
3069: FF           ???  
306A: 00           BRK  
306B: FF           ???  
306C: A5 FF        LDA  $FF
306E: 00           BRK  
306F: FF           ???  
3070: 00           BRK  
3071: FF           ???  
3072: 00           BRK  
3073: FF           ???  
3074: 00           BRK  
3075: F9 00 FF     SBC  $FF00,Y
3078: 00           BRK  
3079: FF           ???  
307A: 00           BRK  
307B: FF           ???  
307C: 00           BRK  
307D: FF           ???  
307E: 00           BRK  
307F: FF           ???  
3080: 00           BRK  
3081: FF           ???  
3082: 00           BRK  
3083: FF           ???  
3084: 00           BRK  
3085: FF           ???  
3086: 00           BRK  
3087: FF           ???  
3088: 00           BRK  
3089: FF           ???  
308A: 00           BRK  
308B: FF           ???  
308C: 00           BRK  
308D: FF           ???  
308E: 00           BRK  
308F: FF           ???  
3090: 00           BRK  
3091: FF           ???  
3092: 00           BRK  
3093: FF           ???  
3094: 00           BRK  
3095: FF           ???  
3096: 00           BRK  
3097: FB           ???  
3098: D9 FF 58     CMP  $58FF,Y
309B: FF           ???  
309C: 00           BRK  
309D: FF           ???  
309E: 00           BRK  
309F: FF           ???  
30A0: 00           BRK  
30A1: FF           ???  
30A2: 00           BRK  
30A3: FF           ???  
30A4: 00           BRK  
30A5: FF           ???  
30A6: 00           BRK  
30A7: FF           ???  
30A8: 00           BRK  
30A9: FF           ???  
30AA: 00           BRK  
30AB: FF           ???  
30AC: 00           BRK  
30AD: FF           ???  
30AE: 00           BRK  
30AF: FF           ???  
30B0: 00           BRK  
30B1: FF           ???  
30B2: 00           BRK  
30B3: FF           ???  
30B4: 00           BRK  
30B5: FF           ???  
30B6: 00           BRK  
30B7: FF           ???  
30B8: 00           BRK  
30B9: FF           ???  
30BA: 00           BRK  
30BB: FF           ???  
30BC: 00           BRK  
30BD: FF           ???  
30BE: 00           BRK  
30BF: FF           ???  
30C0: 00           BRK  
30C1: FF           ???  
30C2: 00           BRK  
30C3: FF           ???  
30C4: 00           BRK  
30C5: FF           ???  
30C6: 00           BRK  
30C7: FF           ???  
30C8: 00           BRK  
30C9: FF           ???  
30CA: 00           BRK  
30CB: FF           ???  
30CC: 00           BRK  
30CD: FF           ???  
30CE: 00           BRK  
30CF: FF           ???  
30D0: 00           BRK  
30D1: FF           ???  
30D2: 00           BRK  
30D3: FF           ???  
30D4: 00           BRK  
30D5: FF           ???  
30D6: 00           BRK  
30D7: FF           ???  
30D8: CF           ???  
30D9: 05 58        ORA  $58
30DB: A7           ???  
30DC: 58           CLI  
30DD: A7           ???  
30DE: 58           CLI  
30DF: A7           ???  
30E0: 58           CLI  
30E1: A7           ???  
30E2: 58           CLI  
30E3: A7           ???  
30E4: 58           CLI  
30E5: A7           ???  
30E6: 58           CLI  
30E7: A7           ???  
30E8: 58           CLI  
30E9: FF           ???  
30EA: 58           CLI  
30EB: A7           ???  
30EC: 58           CLI  
30ED: A7           ???  
30EE: 58           CLI  
30EF: A7           ???  
30F0: 58           CLI  
30F1: A7           ???  
30F2: 58           CLI  
30F3: A7           ???  
30F4: 58           CLI  
30F5: FF           ???  
30F6: 58           CLI  
30F7: A7           ???  
30F8: 58           CLI  
30F9: A7           ???  
30FA: 58           CLI  
30FB: A7           ???  
30FC: 58           CLI  
30FD: A7           ???  
30FE: 58           CLI  
30FF: A7           ???  
3100: 58           CLI  
3101: A7           ???  
3102: 58           CLI  
3103: A7           ???  
3104: 58           CLI  
3105: A7           ???  
3106: 58           CLI  
3107: A7           ???  
3108: 58           CLI  
3109: A7           ???  
310A: 58           CLI  
310B: A7           ???  
310C: 58           CLI  
310D: A7           ???  
310E: 58           CLI  
310F: A7           ???  
3110: 58           CLI  
3111: A7           ???  
3112: 58           CLI  
3113: A7           ???  
3114: 5B           ???  
3115: FF           ???  
3116: 58           CLI  
3117: 87           ???  
3118: 58           CLI  
3119: 6C 58 A7     JMP  ($A758)
311C: 58           CLI  
311D: A7           ???  
311E: 58           CLI  
311F: A7           ???  
3120: 58           CLI  
3121: A7           ???  
3122: 58           CLI  
3123: A7           ???  
3124: 58           CLI  
3125: A7           ???  
3126: 58           CLI  
3127: A7           ???  
3128: 58           CLI  
3129: A7           ???  
312A: 58           CLI  
312B: A7           ???  
312C: 58           CLI  
312D: A7           ???  
312E: 58           CLI  
312F: A7           ???  
3130: 58           CLI  
3131: A7           ???  
3132: 58           CLI  
3133: A7           ???  
3134: 58           CLI  
3135: A7           ???  
3136: 58           CLI  
3137: A7           ???  
3138: 58           CLI  
3139: A7           ???  
313A: 58           CLI  
313B: A7           ???  
313C: 58           CLI  
313D: A7           ???  
313E: 58           CLI  
313F: A7           ???  
3140: 58           CLI  
3141: A7           ???  
3142: 58           CLI  
3143: A7           ???  
3144: 58           CLI  
3145: A7           ???  
3146: 58           CLI  
3147: A7           ???  
3148: 58           CLI  
3149: A7           ???  
314A: 58           CLI  
314B: A7           ???  
314C: 58           CLI  
314D: A7           ???  
314E: 58           CLI  
314F: A7           ???  
3150: 58           CLI  
3151: A7           ???  
3152: 58           CLI  
3153: A7           ???  
3154: 58           CLI  
3155: FF           ???  
3156: 58           CLI  
3157: A7           ???  
3158: 58           CLI  
3159: A7           ???  
315A: 00           BRK  
315B: FF           ???  
315C: 00           BRK  
315D: FF           ???  
315E: 00           BRK  
315F: FF           ???  
3160: 00           BRK  
3161: FF           ???  
3162: 00           BRK  
3163: FF           ???  
3164: 00           BRK  
3165: FF           ???  
3166: 00           BRK  
3167: FF           ???  
3168: 00           BRK  
3169: FF           ???  
316A: A5 FF        LDA  $FF
316C: 00           BRK  
316D: FF           ???  
316E: 00           BRK  
316F: FF           ???  
3170: 00           BRK  
3171: FF           ???  
3172: 00           BRK  
3173: F9 00 FF     SBC  $FF00,Y
3176: 00           BRK  
3177: FF           ???  
3178: 00           BRK  
3179: FF           ???  
317A: 00           BRK  
317B: FF           ???  
317C: 00           BRK  
317D: FF           ???  
317E: 00           BRK  
317F: FF           ???  
3180: 00           BRK  
3181: FF           ???  
3182: 00           BRK  
3183: FF           ???  
3184: 00           BRK  
3185: FF           ???  
3186: 00           BRK  
3187: FF           ???  
3188: 00           BRK  
3189: FF           ???  
318A: 00           BRK  
318B: FF           ???  
318C: 00           BRK  
318D: FF           ???  
318E: 00           BRK  
318F: FF           ???  
3190: 00           BRK  
3191: FF           ???  
3192: 00           BRK  
3193: FF           ???  
3194: 00           BRK  
3195: FB           ???  
3196: D9 FF 58     CMP  $58FF,Y
3199: FF           ???  
319A: 00           BRK  
319B: FF           ???  
319C: 00           BRK  
319D: FF           ???  
319E: 00           BRK  
319F: FF           ???  
31A0: 00           BRK  
31A1: FF           ???  
31A2: 00           BRK  
31A3: FF           ???  
31A4: 00           BRK  
31A5: FF           ???  
31A6: 00           BRK  
31A7: FF           ???  
31A8: 00           BRK  
31A9: FF           ???  
31AA: 00           BRK  
31AB: FF           ???  
31AC: 00           BRK  
31AD: FF           ???  
31AE: 00           BRK  
31AF: FF           ???  
31B0: 00           BRK  
31B1: FF           ???  
31B2: 00           BRK  
31B3: FF           ???  
31B4: 00           BRK  
31B5: FF           ???  
31B6: 00           BRK  
31B7: FF           ???  
31B8: 00           BRK  
31B9: FF           ???  
31BA: 00           BRK  
31BB: FF           ???  
31BC: 00           BRK  
31BD: FF           ???  
31BE: 00           BRK  
31BF: FF           ???  
31C0: 00           BRK  
31C1: FF           ???  
31C2: 00           BRK  
31C3: FF           ???  
31C4: 00           BRK  
31C5: FF           ???  
31C6: 00           BRK  
31C7: FF           ???  
31C8: 00           BRK  
31C9: FF           ???  
31CA: 00           BRK  
31CB: FF           ???  
31CC: 00           BRK  
31CD: FF           ???  
31CE: 00           BRK  
31CF: FF           ???  
31D0: 00           BRK  
31D1: FF           ???  
31D2: 00           BRK  
31D3: FF           ???  
31D4: 00           BRK  
31D5: FF           ???  
31D6: CF           ???  
31D7: 05 58        ORA  $58
31D9: A7           ???  
31DA: 58           CLI  
31DB: A7           ???  
31DC: 58           CLI  
31DD: A7           ???  
31DE: 58           CLI  
31DF: A7           ???  
31E0: 58           CLI  
31E1: A7           ???  
31E2: 58           CLI  
31E3: A7           ???  
31E4: 58           CLI  
31E5: A7           ???  
31E6: 58           CLI  
31E7: FF           ???  
31E8: 58           CLI  
31E9: A7           ???  
31EA: 58           CLI  
31EB: A7           ???  
31EC: 58           CLI  
31ED: A7           ???  
31EE: 58           CLI  
31EF: A7           ???  
31F0: 58           CLI  
31F1: A7           ???  
31F2: 58           CLI  
31F3: FF           ???  
31F4: 58           CLI  
31F5: A7           ???  
31F6: 58           CLI  
31F7: A7           ???  
31F8: 58           CLI  
31F9: A7           ???  
31FA: 58           CLI  
31FB: A7           ???  
31FC: 58           CLI  
31FD: A7           ???  
31FE: 58           CLI  
31FF: A7           ???  
3200: 58           CLI  
3201: A7           ???  
3202: 58           CLI  
3203: A7           ???  
3204: 58           CLI  
3205: A7           ???  
3206: 58           CLI  
3207: A7           ???  
3208: 58           CLI  
3209: A7           ???  
320A: 58           CLI  
320B: A7           ???  
320C: 58           CLI  
320D: A7           ???  
320E: 58           CLI  
320F: A7           ???  
3210: 58           CLI  
3211: A7           ???  
3212: FF           ???  
3213: FF           ???  
3214: 50 87        BVC  $319D
3216: 58           CLI  
3217: 6C 58 A7     JMP  ($A758)
321A: 58           CLI  
321B: A7           ???  
321C: 58           CLI  
321D: A7           ???  
321E: 58           CLI  
321F: A7           ???  
3220: 58           CLI  
3221: A7           ???  
3222: 58           CLI  
3223: A7           ???  
3224: 58           CLI  
3225: A7           ???  
3226: 58           CLI  
3227: A7           ???  
3228: 58           CLI  
3229: A7           ???  
322A: 58           CLI  
322B: A7           ???  
322C: 58           CLI  
322D: A7           ???  
322E: 58           CLI  
322F: A7           ???  
3230: 58           CLI  
3231: A7           ???  
3232: 58           CLI  
3233: A7           ???  
3234: 58           CLI  
3235: A7           ???  
3236: 58           CLI  
3237: A7           ???  
3238: 58           CLI  
3239: A7           ???  
323A: 58           CLI  
323B: A7           ???  
323C: 58           CLI  
323D: A7           ???  
323E: 58           CLI  
323F: A7           ???  
3240: 58           CLI  
3241: A7           ???  
3242: 58           CLI  
3243: A7           ???  
3244: 58           CLI  
3245: A7           ???  
3246: 58           CLI  
3247: A7           ???  
3248: 58           CLI  
3249: A7           ???  
324A: 58           CLI  
324B: A7           ???  
324C: 58           CLI  
324D: A7           ???  
324E: 58           CLI  
324F: A7           ???  
3250: 58           CLI  
3251: A7           ???  
3252: 58           CLI  
3253: FF           ???  
3254: 50 A7        BVC  $31FD
3256: 58           CLI  
3257: A7           ???  
3258: 00           BRK  
3259: FF           ???  
325A: 00           BRK  
325B: FF           ???  
325C: 00           BRK  
325D: FF           ???  
325E: 00           BRK  
325F: FF           ???  
3260: 00           BRK  
3261: FF           ???  
3262: 00           BRK  
3263: FF           ???  
3264: 00           BRK  
3265: FF           ???  
3266: 00           BRK  
3267: FF           ???  
3268: A5 FF        LDA  $FF
326A: 00           BRK  
326B: FF           ???  
326C: 00           BRK  
326D: FF           ???  
326E: 00           BRK  
326F: FF           ???  
3270: 00           BRK  
3271: FD 00 FF     SBC  $FF00,X
3274: 00           BRK  
3275: FF           ???  
3276: 00           BRK  
3277: FF           ???  
3278: 00           BRK  
3279: FF           ???  
327A: 00           BRK  
327B: FF           ???  
327C: 00           BRK  
327D: FF           ???  
327E: 00           BRK  
327F: FF           ???  
3280: 00           BRK  
3281: FF           ???  
3282: 00           BRK  
3283: FF           ???  
3284: 00           BRK  
3285: FF           ???  
3286: 00           BRK  
3287: FF           ???  
3288: 00           BRK  
3289: FF           ???  
328A: 00           BRK  
328B: FF           ???  
328C: 00           BRK  
328D: FF           ???  
328E: 00           BRK  
328F: FF           ???  
3290: 00           BRK  
3291: FF           ???  
3292: 00           BRK  
3293: FB           ???  
3294: D9 FF 58     CMP  $58FF,Y
3297: F7           ???  
3298: 00           BRK  
3299: FF           ???  
329A: 00           BRK  
329B: FF           ???  
329C: 00           BRK  
329D: FF           ???  
329E: 00           BRK  
329F: FF           ???  
32A0: 00           BRK  
32A1: FF           ???  
32A2: 00           BRK  
32A3: FF           ???  
32A4: 00           BRK  
32A5: FF           ???  
32A6: 00           BRK  
32A7: FF           ???  
32A8: 00           BRK  
32A9: FF           ???  
32AA: 00           BRK  
32AB: FF           ???  
32AC: 00           BRK  
32AD: FF           ???  
32AE: 00           BRK  
32AF: FF           ???  
32B0: 00           BRK  
32B1: FF           ???  
32B2: 00           BRK  
32B3: FF           ???  
32B4: 00           BRK  
32B5: FF           ???  
32B6: 00           BRK  
32B7: FF           ???  
32B8: 00           BRK  
32B9: FF           ???  
32BA: 00           BRK  
32BB: FF           ???  
32BC: 00           BRK  
32BD: FF           ???  
32BE: 00           BRK  
32BF: FF           ???  
32C0: 00           BRK  
32C1: FF           ???  
32C2: 00           BRK  
32C3: FF           ???  
32C4: 00           BRK  
32C5: FF           ???  
32C6: 00           BRK  
32C7: FF           ???  
32C8: 00           BRK  
32C9: FF           ???  
32CA: 00           BRK  
32CB: FF           ???  
32CC: 00           BRK  
32CD: FF           ???  
32CE: 00           BRK  
32CF: FF           ???  
32D0: 00           BRK  
32D1: FF           ???  
32D2: 00           BRK  
32D3: EF           ???  
32D4: CF           ???  
32D5: 05 58        ORA  $58
32D7: A7           ???  
32D8: 58           CLI  
32D9: A7           ???  
32DA: 58           CLI  
32DB: A7           ???  
32DC: 58           CLI  
32DD: A7           ???  
32DE: 58           CLI  
32DF: A7           ???  
32E0: 58           CLI  
32E1: A7           ???  
32E2: 58           CLI  
32E3: A7           ???  
32E4: 58           CLI  
32E5: FF           ???  
32E6: 58           CLI  
32E7: A7           ???  
32E8: 58           CLI  
32E9: A7           ???  
32EA: 58           CLI  
32EB: A7           ???  
32EC: 58           CLI  
32ED: A7           ???  
32EE: 58           CLI  
32EF: A7           ???  
32F0: 58           CLI  
32F1: FF           ???  
32F2: 58           CLI  
32F3: A7           ???  
32F4: 58           CLI  
32F5: A7           ???  
32F6: 58           CLI  
32F7: A7           ???  
32F8: 58           CLI  
32F9: A7           ???  
32FA: 58           CLI  
32FB: A7           ???  
32FC: 58           CLI  
32FD: A7           ???  
32FE: 58           CLI  
32FF: A7           ???  
3300: 58           CLI  
3301: A7           ???  
3302: 58           CLI  
3303: A7           ???  
3304: 58           CLI  
3305: A7           ???  
3306: 58           CLI  
3307: A7           ???  
3308: 58           CLI  
3309: A7           ???  
330A: 58           CLI  
330B: A7           ???  
330C: 58           CLI  
330D: A7           ???  
330E: 58           CLI  
330F: A7           ???  
3310: DD FF 58     CMP  $58FF,X
3313: 87           ???  
3314: 58           CLI  
3315: 6C 58 A7     JMP  ($A758)
3318: 58           CLI  
3319: A7           ???  
331A: 58           CLI  
331B: A7           ???  
331C: 58           CLI  
331D: A7           ???  
331E: 58           CLI  
331F: A7           ???  
3320: 58           CLI  
3321: A7           ???  
3322: 58           CLI  
3323: A7           ???  
3324: 58           CLI  
3325: A7           ???  
3326: 58           CLI  
3327: A7           ???  
3328: 58           CLI  
3329: A7           ???  
332A: 58           CLI  
332B: A7           ???  
332C: 58           CLI  
332D: A7           ???  
332E: 58           CLI  
332F: A7           ???  
3330: 58           CLI  
3331: A7           ???  
3332: 58           CLI  
3333: A7           ???  
3334: 58           CLI  
3335: A7           ???  
3336: 58           CLI  
3337: A7           ???  
3338: 58           CLI  
3339: A7           ???  
333A: 58           CLI  
333B: A7           ???  
333C: 58           CLI  
333D: A7           ???  
333E: 58           CLI  
333F: A7           ???  
3340: 58           CLI  
3341: A7           ???  
3342: 58           CLI  
3343: A7           ???  
3344: 58           CLI  
3345: A7           ???  
3346: 58           CLI  
3347: A7           ???  
3348: 58           CLI  
3349: A7           ???  
334A: 58           CLI  
334B: A7           ???  
334C: 58           CLI  
334D: A7           ???  
334E: 58           CLI  
334F: A7           ???  
3350: 58           CLI  
3351: FF           ???  
3352: 58           CLI  
3353: A7           ???  
3354: 58           CLI  
3355: A7           ???  
3356: 10 FF        BPL  $3357
3358: 00           BRK  
3359: FF           ???  
335A: 00           BRK  
335B: FF           ???  
335C: 00           BRK  
335D: FF           ???  
335E: 00           BRK  
335F: FF           ???  
3360: 00           BRK  
3361: FF           ???  
3362: 00           BRK  
3363: FF           ???  
3364: 00           BRK  
3365: FF           ???  
3366: A5 FF        LDA  $FF
3368: 00           BRK  
3369: FF           ???  
336A: 00           BRK  
336B: FF           ???  
336C: 00           BRK  
336D: FF           ???  
336E: 00           BRK  
336F: F9 00 FF     SBC  $FF00,Y
3372: 00           BRK  
3373: FF           ???  
3374: 00           BRK  
3375: FF           ???  
3376: 00           BRK  
3377: FF           ???  
3378: 00           BRK  
3379: FF           ???  
337A: 00           BRK  
337B: FF           ???  
337C: 00           BRK  
337D: FF           ???  
337E: 00           BRK  
337F: FF           ???  
3380: 00           BRK  
3381: FF           ???  
3382: 00           BRK  
3383: FF           ???  
3384: 00           BRK  
3385: FF           ???  
3386: 00           BRK  
3387: FF           ???  
3388: 00           BRK  
3389: FF           ???  
338A: 00           BRK  
338B: FF           ???  
338C: 00           BRK  
338D: FF           ???  
338E: 00           BRK  
338F: FF           ???  
3390: 00           BRK  
3391: FB           ???  
3392: D9 FF 58     CMP  $58FF,Y
3395: FF           ???  
3396: 00           BRK  
3397: FF           ???  
3398: 00           BRK  
3399: FF           ???  
339A: 00           BRK  
339B: FF           ???  
339C: 00           BRK  
339D: FF           ???  
339E: 00           BRK  
339F: FF           ???  
33A0: 00           BRK  
33A1: FF           ???  
33A2: 00           BRK  
33A3: FF           ???  
33A4: 00           BRK  
33A5: FF           ???  
33A6: 00           BRK  
33A7: FF           ???  
33A8: 00           BRK  
33A9: FF           ???  
33AA: 00           BRK  
33AB: FF           ???  
33AC: 00           BRK  
33AD: FF           ???  
33AE: 00           BRK  
33AF: FF           ???  
33B0: 00           BRK  
33B1: FF           ???  
33B2: 00           BRK  
33B3: FF           ???  
33B4: 00           BRK  
33B5: FF           ???  
33B6: 00           BRK  
33B7: FF           ???  
33B8: 00           BRK  
33B9: FF           ???  
33BA: 00           BRK  
33BB: FF           ???  
33BC: 00           BRK  
33BD: FF           ???  
33BE: 00           BRK  
33BF: FF           ???  
33C0: 00           BRK  
33C1: FF           ???  
33C2: 00           BRK  
33C3: FF           ???  
33C4: 00           BRK  
33C5: FF           ???  
33C6: 00           BRK  
33C7: FF           ???  
33C8: 00           BRK  
33C9: FF           ???  
33CA: 00           BRK  
33CB: FF           ???  
33CC: 00           BRK  
33CD: FF           ???  
33CE: 00           BRK  
33CF: FF           ???  
33D0: 00           BRK  
33D1: FF           ???  
33D2: CF           ???  
33D3: 04           ???  
33D4: 58           CLI  
33D5: 48           PHA  
33D6: A7           ???  
33D7: 58           CLI  
33D8: A7           ???  
33D9: 58           CLI  
33DA: A7           ???  
33DB: 58           CLI  
33DC: A7           ???  
33DD: 58           CLI  
33DE: A7           ???  
33DF: 58           CLI  
33E0: A7           ???  
33E1: 58           CLI  
33E2: A7           ???  
33E3: 58           CLI  
33E4: FF           ???  
33E5: 58           CLI  
33E6: A7           ???  
33E7: 58           CLI  
33E8: A7           ???  
33E9: 58           CLI  
33EA: A7           ???  
33EB: 58           CLI  
33EC: A7           ???  
33ED: 58           CLI  
33EE: A7           ???  
33EF: 58           CLI  
33F0: FF           ???  
33F1: 58           CLI  
33F2: A7           ???  
33F3: 58           CLI  
33F4: A7           ???  
33F5: 58           CLI  
33F6: A7           ???  
33F7: 58           CLI  
33F8: A7           ???  
33F9: 58           CLI  
33FA: A7           ???  
33FB: 58           CLI  
33FC: A7           ???  
33FD: 58           CLI  
33FE: A7           ???  
33FF: 58           CLI  
3400: A7           ???  
3401: 58           CLI  
3402: A7           ???  
3403: 58           CLI  
3404: A7           ???  
3405: 58           CLI  
3406: A7           ???  
3407: 58           CLI  
3408: A7           ???  
3409: 58           CLI  
340A: A7           ???  
340B: 58           CLI  
340C: A7           ???  
340D: 58           CLI  
340E: A7           ???  
340F: 5D FF 50     EOR  $50FF,X
3412: 87           ???  
3413: 58           CLI  
3414: 6C 58 A7     JMP  ($A758)
3417: 58           CLI  
3418: A7           ???  
3419: 58           CLI  
341A: A7           ???  
341B: 58           CLI  
341C: A7           ???  
341D: 58           CLI  
341E: A7           ???  
341F: 58           CLI  
3420: A7           ???  
3421: 58           CLI  
3422: A7           ???  
3423: 58           CLI  
3424: A7           ???  
3425: 58           CLI  
3426: A7           ???  
3427: 58           CLI  
3428: A7           ???  
3429: 58           CLI  
342A: A7           ???  
342B: 58           CLI  
342C: A7           ???  
342D: 58           CLI  
342E: A7           ???  
342F: 58           CLI  
3430: A7           ???  
3431: 58           CLI  
3432: A7           ???  
3433: 58           CLI  
3434: A7           ???  
3435: 58           CLI  
3436: A7           ???  
3437: 58           CLI  
3438: A7           ???  
3439: 58           CLI  
343A: A7           ???  
343B: 58           CLI  
343C: A7           ???  
343D: 58           CLI  
343E: A7           ???  
343F: 58           CLI  
3440: A7           ???  
3441: 58           CLI  
3442: A7           ???  
3443: 58           CLI  
3444: A7           ???  
3445: 58           CLI  
3446: A7           ???  
3447: 58           CLI  
3448: A7           ???  
3449: 58           CLI  
344A: A7           ???  
344B: 58           CLI  
344C: A7           ???  
344D: 58           CLI  
344E: A7           ???  
344F: 58           CLI  
3450: FF           ???  
3451: 50 A7        BVC  $33FA
3453: 58           CLI  
3454: A7           ???  
3455: 00           BRK  
3456: FF           ???  
3457: 00           BRK  
3458: FF           ???  
3459: 00           BRK  
345A: FF           ???  
345B: 00           BRK  
345C: FF           ???  
345D: 00           BRK  
345E: FF           ???  
345F: 00           BRK  
3460: FF           ???  
3461: 00           BRK  
3462: FF           ???  
3463: 00           BRK  
3464: FF           ???  
3465: A5 FF        LDA  $FF
3467: 00           BRK  
3468: FF           ???  
3469: 00           BRK  
346A: FF           ???  
346B: 00           BRK  
346C: FF           ???  
346D: 00           BRK  
346E: FD 00 FF     SBC  $FF00,X
3471: 00           BRK  
3472: FF           ???  
3473: 00           BRK  
3474: FF           ???  
3475: 00           BRK  
3476: FF           ???  
3477: 00           BRK  
3478: FF           ???  
3479: 00           BRK  
347A: FF           ???  
347B: 00           BRK  
347C: FF           ???  
347D: 00           BRK  
347E: FF           ???  
347F: 00           BRK  
3480: FF           ???  
3481: 00           BRK  
3482: FF           ???  
3483: 00           BRK  
3484: FF           ???  
3485: 00           BRK  
3486: FF           ???  
3487: 00           BRK  
3488: FF           ???  
3489: 00           BRK  
348A: FF           ???  
348B: 00           BRK  
348C: FF           ???  
348D: 00           BRK  
348E: FF           ???  
348F: 00           BRK  
3490: FB           ???  
3491: D9 FF 58     CMP  $58FF,Y
3494: F7           ???  
3495: 00           BRK  
3496: FF           ???  
3497: 00           BRK  
3498: FF           ???  
3499: 00           BRK  
349A: FF           ???  
349B: 00           BRK  
349C: FF           ???  
349D: 00           BRK  
349E: FF           ???  
349F: 00           BRK  
34A0: FF           ???  
34A1: 00           BRK  
34A2: FF           ???  
34A3: 00           BRK  
34A4: FF           ???  
34A5: 00           BRK  
34A6: FF           ???  
34A7: 00           BRK  
34A8: FF           ???  
34A9: 00           BRK  
34AA: FF           ???  
34AB: 00           BRK  
34AC: FF           ???  
34AD: 00           BRK  
34AE: FF           ???  
34AF: 00           BRK  
34B0: FF           ???  
34B1: 00           BRK  
34B2: FF           ???  
34B3: 00           BRK  
34B4: FF           ???  
34B5: 00           BRK  
34B6: FF           ???  
34B7: 00           BRK  
34B8: FF           ???  
34B9: 00           BRK  
34BA: FF           ???  
34BB: 00           BRK  
34BC: FF           ???  
34BD: 00           BRK  
34BE: FF           ???  
34BF: 00           BRK  
34C0: FF           ???  
34C1: 00           BRK  
34C2: FF           ???  
34C3: 00           BRK  
34C4: FF           ???  
34C5: 00           BRK  
34C6: FF           ???  
34C7: 00           BRK  
34C8: FF           ???  
34C9: 00           BRK  
34CA: FF           ???  
34CB: 00           BRK  
34CC: FF           ???  
34CD: 00           BRK  
34CE: FF           ???  
34CF: 00           BRK  
34D0: FF           ???  
34D1: CF           ???  
34D2: 05 58        ORA  $58
34D4: A7           ???  
34D5: 58           CLI  
34D6: A7           ???  
34D7: 58           CLI  
34D8: A7           ???  
34D9: 58           CLI  
34DA: A7           ???  
34DB: 58           CLI  
34DC: A7           ???  
34DD: 58           CLI  
34DE: A7           ???  
34DF: 58           CLI  
34E0: A7           ???  
34E1: 58           CLI  
34E2: FF           ???  
34E3: 58           CLI  
34E4: A7           ???  
34E5: 58           CLI  
34E6: A7           ???  
34E7: 58           CLI  
34E8: A7           ???  
34E9: 58           CLI  
34EA: A7           ???  
34EB: 58           CLI  
34EC: A7           ???  
34ED: 58           CLI  
34EE: FF           ???  
34EF: 58           CLI  
34F0: A7           ???  
34F1: 58           CLI  
34F2: A7           ???  
34F3: 58           CLI  
34F4: A7           ???  
34F5: 58           CLI  
34F6: A7           ???  
34F7: 58           CLI  
34F8: A7           ???  
34F9: 58           CLI  
34FA: A7           ???  
34FB: 58           CLI  
34FC: A7           ???  
34FD: 58           CLI  
34FE: A7           ???  
34FF: 58           CLI  
3500: A7           ???  
3501: 58           CLI  
3502: A7           ???  
3503: 58           CLI  
3504: A7           ???  
3505: 58           CLI  
3506: A7           ???  
3507: 58           CLI  
3508: A7           ???  
3509: 58           CLI  
350A: A7           ???  
350B: 58           CLI  
350C: A7           ???  
350D: 5F           ???  
350E: FF           ???  
350F: 50 87        BVC  $3498
3511: 58           CLI  
3512: 6C 58 A7     JMP  ($A758)
3515: 58           CLI  
3516: A7           ???  
3517: 58           CLI  
3518: A7           ???  
3519: 58           CLI  
351A: A7           ???  
351B: 58           CLI  
351C: A7           ???  
351D: 58           CLI  
351E: A7           ???  
351F: 58           CLI  
3520: A7           ???  
3521: 58           CLI  
3522: A7           ???  
3523: 58           CLI  
3524: A7           ???  
3525: 58           CLI  
3526: A7           ???  
3527: 58           CLI  
3528: A7           ???  
3529: 58           CLI  
352A: A7           ???  
352B: 58           CLI  
352C: A7           ???  
352D: 58           CLI  
352E: A7           ???  
352F: 58           CLI  
3530: A7           ???  
3531: 58           CLI  
3532: A7           ???  
3533: 58           CLI  
3534: A7           ???  
3535: 58           CLI  
3536: A7           ???  
3537: 58           CLI  
3538: A7           ???  
3539: 58           CLI  
353A: A7           ???  
353B: 58           CLI  
353C: A7           ???  
353D: 58           CLI  
353E: A7           ???  
353F: 58           CLI  
3540: A7           ???  
3541: 58           CLI  
3542: A7           ???  
3543: 58           CLI  
3544: A7           ???  
3545: 58           CLI  
3546: A7           ???  
3547: 58           CLI  
3548: A7           ???  
3549: 58           CLI  
354A: A7           ???  
354B: 58           CLI  
354C: A7           ???  
354D: 58           CLI  
354E: FF           ???  
354F: 50 A7        BVC  $34F8
3551: 58           CLI  
3552: A7           ???  
3553: 10 FF        BPL  $3554
3555: 00           BRK  
3556: FF           ???  
3557: 00           BRK  
3558: FF           ???  
3559: 00           BRK  
355A: FF           ???  
355B: 00           BRK  
355C: FF           ???  
355D: 00           BRK  
355E: FF           ???  
355F: 00           BRK  
3560: FF           ???  
3561: 00           BRK  
3562: FF           ???  
3563: A5 FF        LDA  $FF
3565: 00           BRK  
3566: FF           ???  
3567: 00           BRK  
3568: FF           ???  
3569: 00           BRK  
356A: FF           ???  
356B: 00           BRK  
356C: FD 00 FF     SBC  $FF00,X
356F: 00           BRK  
3570: FF           ???  
3571: 00           BRK  
3572: FF           ???  
3573: 00           BRK  
3574: FF           ???  
3575: 00           BRK  
3576: FF           ???  
3577: 00           BRK  
3578: FF           ???  
3579: 00           BRK  
357A: FF           ???  
357B: 00           BRK  
357C: FF           ???  
357D: 00           BRK  
357E: FF           ???  
357F: 00           BRK  
3580: FF           ???  
3581: 00           BRK  
3582: FF           ???  
3583: 00           BRK  
3584: FF           ???  
3585: 00           BRK  
3586: FF           ???  
3587: 00           BRK  
3588: FF           ???  
3589: 00           BRK  
358A: FF           ???  
358B: 00           BRK  
358C: FF           ???  
358D: 00           BRK  
358E: FB           ???  
358F: D9 FF 58     CMP  $58FF,Y
3592: FF           ???  
3593: 00           BRK  
3594: FF           ???  
3595: 00           BRK  
3596: FF           ???  
3597: 00           BRK  
3598: FF           ???  
3599: 00           BRK  
359A: FF           ???  
359B: 00           BRK  
359C: FF           ???  
359D: 00           BRK  
359E: FF           ???  
359F: 00           BRK  
35A0: FF           ???  
35A1: 00           BRK  
35A2: FF           ???  
35A3: 00           BRK  
35A4: FF           ???  
35A5: 00           BRK  
35A6: FF           ???  
35A7: 00           BRK  
35A8: FF           ???  
35A9: 00           BRK  
35AA: FF           ???  
35AB: 00           BRK  
35AC: FF           ???  
35AD: 00           BRK  
35AE: FF           ???  
35AF: 00           BRK  
35B0: FF           ???  
35B1: 00           BRK  
35B2: FF           ???  
35B3: 00           BRK  
35B4: FF           ???  
35B5: 00           BRK  
35B6: FF           ???  
35B7: 00           BRK  
35B8: FF           ???  
35B9: 00           BRK  
35BA: FF           ???  
35BB: 00           BRK  
35BC: FF           ???  
35BD: 00           BRK  
35BE: FF           ???  
35BF: 00           BRK  
35C0: FF           ???  
35C1: 00           BRK  
35C2: FF           ???  
35C3: 00           BRK  
35C4: FF           ???  
35C5: 00           BRK  
35C6: FF           ???  
35C7: 00           BRK  
35C8: FF           ???  
35C9: 00           BRK  
35CA: FF           ???  
35CB: 00           BRK  
35CC: FF           ???  
35CD: 00           BRK  
35CE: FF           ???  
35CF: CF           ???  
35D0: 05 58        ORA  $58
35D2: A7           ???  
35D3: 58           CLI  
35D4: A7           ???  
35D5: 58           CLI  
35D6: A7           ???  
35D7: 58           CLI  
35D8: A7           ???  
35D9: 58           CLI  
35DA: A7           ???  
35DB: 58           CLI  
35DC: A7           ???  
35DD: 58           CLI  
35DE: A7           ???  
35DF: 58           CLI  
35E0: FF           ???  
35E1: 58           CLI  
35E2: A7           ???  
35E3: 58           CLI  
35E4: A7           ???  
35E5: 58           CLI  
35E6: A7           ???  
35E7: 58           CLI  
35E8: A7           ???  
35E9: 58           CLI  
35EA: A7           ???  
35EB: 58           CLI  
35EC: FF           ???  
35ED: 58           CLI  
35EE: A7           ???  
35EF: 58           CLI  
35F0: A7           ???  
35F1: 58           CLI  
35F2: A7           ???  
35F3: 58           CLI  
35F4: A7           ???  
35F5: 58           CLI  
35F6: A7           ???  
35F7: 58           CLI  
35F8: A7           ???  
35F9: 58           CLI  
35FA: A7           ???  
35FB: 58           CLI  
35FC: A7           ???  
35FD: 58           CLI  
35FE: A7           ???  
35FF: 58           CLI  
3600: A7           ???  
3601: 58           CLI  
3602: A7           ???  
3603: 58           CLI  
3604: A7           ???  
3605: 58           CLI  
3606: A7           ???  
3607: 58           CLI  
3608: A7           ???  
3609: 58           CLI  
360A: A7           ???  
360B: 5A           ???  
360C: FF           ???  
360D: 50 87        BVC  $3596
360F: 58           CLI  
3610: 6C 58 A7     JMP  ($A758)
3613: 58           CLI  
3614: A7           ???  
3615: 58           CLI  
3616: A7           ???  
3617: 58           CLI  
3618: A7           ???  
3619: 58           CLI  
361A: A7           ???  
361B: 58           CLI  
361C: A7           ???  
361D: 58           CLI  
361E: A7           ???  
361F: 58           CLI  
3620: A7           ???  
3621: 58           CLI  
3622: A7           ???  
3623: 58           CLI  
3624: A7           ???  
3625: 58           CLI  
3626: A7           ???  
3627: 58           CLI  
3628: A7           ???  
3629: 58           CLI  
362A: A7           ???  
362B: 58           CLI  
362C: A7           ???  
362D: 58           CLI  
362E: A7           ???  
362F: 58           CLI  
3630: A7           ???  
3631: 58           CLI  
3632: A7           ???  
3633: 58           CLI  
3634: A7           ???  
3635: 58           CLI  
3636: A7           ???  
3637: 58           CLI  
3638: A7           ???  
3639: 58           CLI  
363A: A7           ???  
363B: 58           CLI  
363C: A7           ???  
363D: 58           CLI  
363E: A7           ???  
363F: 58           CLI  
3640: A7           ???  
3641: 58           CLI  
3642: A7           ???  
3643: 58           CLI  
3644: A7           ???  
3645: 58           CLI  
3646: A7           ???  
3647: 58           CLI  
3648: A7           ???  
3649: 58           CLI  
364A: A7           ???  
364B: 58           CLI  
364C: FF           ???  
364D: 50 A7        BVC  $35F6
364F: 58           CLI  
3650: A7           ???  
3651: 00           BRK  
3652: FF           ???  
3653: 00           BRK  
3654: FF           ???  
3655: 00           BRK  
3656: FF           ???  
3657: 00           BRK  
3658: FF           ???  
3659: 00           BRK  
365A: FF           ???  
365B: 00           BRK  
365C: FF           ???  
365D: 00           BRK  
365E: FF           ???  
365F: 00           BRK  
3660: FF           ???  
3661: A5 FF        LDA  $FF
3663: 00           BRK  
3664: FF           ???  
3665: 00           BRK  
3666: FF           ???  
3667: 00           BRK  
3668: FF           ???  
3669: 00           BRK  
366A: FD 00 FF     SBC  $FF00,X
366D: 00           BRK  
366E: FF           ???  
366F: 00           BRK  
3670: FF           ???  
3671: 00           BRK  
3672: FF           ???  
3673: 00           BRK  
3674: FF           ???  
3675: 00           BRK  
3676: FF           ???  
3677: 00           BRK  
3678: FF           ???  
3679: 00           BRK  
367A: FF           ???  
367B: 00           BRK  
367C: FF           ???  
367D: 00           BRK  
367E: FF           ???  
367F: 00           BRK  
3680: FF           ???  
3681: 00           BRK  
3682: FF           ???  
3683: 00           BRK  
3684: FF           ???  
3685: 00           BRK  
3686: FF           ???  
3687: 00           BRK  
3688: FF           ???  
3689: 00           BRK  
368A: FF           ???  
368B: 00           BRK  
368C: FB           ???  
368D: D9 FF 58     CMP  $58FF,Y
3690: FF           ???  
3691: 00           BRK  
3692: FF           ???  
3693: 00           BRK  
3694: FF           ???  
3695: 00           BRK  
3696: FF           ???  
3697: 00           BRK  
3698: FF           ???  
3699: 00           BRK  
369A: FF           ???  
369B: 00           BRK  
369C: FF           ???  
369D: 00           BRK  
369E: FF           ???  
369F: 00           BRK  
36A0: FF           ???  
36A1: 00           BRK  
36A2: FF           ???  
36A3: 00           BRK  
36A4: FF           ???  
36A5: 00           BRK  
36A6: FF           ???  
36A7: 00           BRK  
36A8: FF           ???  
36A9: 00           BRK  
36AA: FF           ???  
36AB: 00           BRK  
36AC: FF           ???  
36AD: 00           BRK  
36AE: FF           ???  
36AF: 00           BRK  
36B0: FF           ???  
36B1: 00           BRK  
36B2: FF           ???  
36B3: 00           BRK  
36B4: FF           ???  
36B5: 00           BRK  
36B6: FF           ???  
36B7: 00           BRK  
36B8: FF           ???  
36B9: 00           BRK  
36BA: FF           ???  
36BB: 00           BRK  
36BC: FF           ???  
36BD: 00           BRK  
36BE: FF           ???  
36BF: 00           BRK  
36C0: FF           ???  
36C1: 00           BRK  
36C2: FF           ???  
36C3: 00           BRK  
36C4: FF           ???  
36C5: 00           BRK  
36C6: FF           ???  
36C7: 00           BRK  
36C8: FF           ???  
36C9: 00           BRK  
36CA: FF           ???  
36CB: 00           BRK  
36CC: FF           ???  
36CD: CF           ???  
36CE: 05 58        ORA  $58
36D0: A7           ???  
36D1: 58           CLI  
36D2: A7           ???  
36D3: 58           CLI  
36D4: A7           ???  
36D5: 58           CLI  
36D6: A7           ???  
36D7: 58           CLI  
36D8: A7           ???  
36D9: 58           CLI  
36DA: A7           ???  
36DB: 58           CLI  
36DC: A7           ???  
36DD: 58           CLI  
36DE: FF           ???  
36DF: 58           CLI  
36E0: A7           ???  
36E1: 58           CLI  
36E2: A7           ???  
36E3: 58           CLI  
36E4: A7           ???  
36E5: 58           CLI  
36E6: A7           ???  
36E7: 58           CLI  
36E8: A7           ???  
36E9: 58           CLI  
36EA: FF           ???  
36EB: 58           CLI  
36EC: A7           ???  
36ED: 58           CLI  
36EE: A7           ???  
36EF: 58           CLI  
36F0: A7           ???  
36F1: 58           CLI  
36F2: A7           ???  
36F3: 58           CLI  
36F4: A7           ???  
36F5: 58           CLI  
36F6: A7           ???  
36F7: 58           CLI  
36F8: A7           ???  
36F9: 58           CLI  
36FA: A7           ???  
36FB: 58           CLI  
36FC: A7           ???  
36FD: 58           CLI  
36FE: A7           ???  
36FF: 58           CLI  
3700: A7           ???  
3701: 58           CLI  
3702: A7           ???  
3703: 58           CLI  
3704: A7           ???  
3705: 58           CLI  
3706: A7           ???  
3707: 58           CLI  
3708: A7           ???  
3709: DA           ???  
370A: FF           ???  
370B: 58           CLI  
370C: 87           ???  
370D: 58           CLI  
370E: 6C 58 A7     JMP  ($A758)
3711: 58           CLI  
3712: A7           ???  
3713: 58           CLI  
3714: A7           ???  
3715: 58           CLI  
3716: A7           ???  
3717: 58           CLI  
3718: A7           ???  
3719: 58           CLI  
371A: A7           ???  
371B: 58           CLI  
371C: A7           ???  
371D: 58           CLI  
371E: A7           ???  
371F: 58           CLI  
3720: A7           ???  
3721: 58           CLI  
3722: A7           ???  
3723: 58           CLI  
3724: A7           ???  
3725: 58           CLI  
3726: A7           ???  
3727: 58           CLI  
3728: A7           ???  
3729: 58           CLI  
372A: A7           ???  
372B: 58           CLI  
372C: A7           ???  
372D: 58           CLI  
372E: A7           ???  
372F: 58           CLI  
3730: A7           ???  
3731: 58           CLI  
3732: A7           ???  
3733: 58           CLI  
3734: A7           ???  
3735: 58           CLI  
3736: A7           ???  
3737: 58           CLI  
3738: A7           ???  
3739: 58           CLI  
373A: A7           ???  
373B: 58           CLI  
373C: A7           ???  
373D: 58           CLI  
373E: A7           ???  
373F: 58           CLI  
3740: A7           ???  
3741: 58           CLI  
3742: A7           ???  
3743: 58           CLI  
3744: A7           ???  
3745: 58           CLI  
3746: A7           ???  
3747: 58           CLI  
3748: A7           ???  
3749: 58           CLI  
374A: FF           ???  
374B: 58           CLI  
374C: A7           ???  
374D: 58           CLI  
374E: A7           ???  
374F: 10 FF        BPL  $3750
3751: 00           BRK  
3752: FF           ???  
3753: 00           BRK  
3754: FF           ???  
3755: 00           BRK  
3756: FF           ???  
3757: 00           BRK  
3758: FF           ???  
3759: 00           BRK  
375A: FF           ???  
375B: 00           BRK  
375C: FF           ???  
375D: 00           BRK  
375E: FF           ???  
375F: A5 FF        LDA  $FF
3761: 00           BRK  
3762: FF           ???  
3763: 00           BRK  
3764: FF           ???  
3765: 00           BRK  
3766: FF           ???  
3767: 00           BRK  
3768: FD 00 FF     SBC  $FF00,X
376B: 00           BRK  
376C: FF           ???  
376D: 00           BRK  
376E: FF           ???  
376F: 00           BRK  
3770: FF           ???  
3771: 00           BRK  
3772: FF           ???  
3773: 00           BRK  
3774: FF           ???  
3775: 00           BRK  
3776: FF           ???  
3777: 00           BRK  
3778: FF           ???  
3779: 00           BRK  
377A: FF           ???  
377B: 00           BRK  
377C: FF           ???  
377D: 00           BRK  
377E: FF           ???  
377F: 00           BRK  
3780: FF           ???  
3781: 00           BRK  
3782: FF           ???  
3783: 00           BRK  
3784: FF           ???  
3785: 00           BRK  
3786: FF           ???  
3787: 00           BRK  
3788: FF           ???  
3789: 00           BRK  
378A: FB           ???  
378B: D9 FF 58     CMP  $58FF,Y
378E: FF           ???  
378F: 00           BRK  
3790: FF           ???  
3791: 00           BRK  
3792: FF           ???  
3793: 00           BRK  
3794: FF           ???  
3795: 00           BRK  
3796: FF           ???  
3797: 00           BRK  
3798: FF           ???  
3799: 00           BRK  
379A: FF           ???  
379B: 00           BRK  
379C: FF           ???  
379D: 00           BRK  
379E: FF           ???  
379F: 00           BRK  
37A0: FF           ???  
37A1: 00           BRK  
37A2: FF           ???  
37A3: 00           BRK  
37A4: FF           ???  
37A5: 00           BRK  
37A6: FF           ???  
37A7: 00           BRK  
37A8: FF           ???  
37A9: 00           BRK  
37AA: FF           ???  
37AB: 00           BRK  
37AC: FF           ???  
37AD: 00           BRK  
37AE: FF           ???  
37AF: 00           BRK  
37B0: FF           ???  
37B1: 00           BRK  
37B2: FF           ???  
37B3: 00           BRK  
37B4: FF           ???  
37B5: 00           BRK  
37B6: FF           ???  
37B7: 00           BRK  
37B8: FF           ???  
37B9: 00           BRK  
37BA: FF           ???  
37BB: 00           BRK  
37BC: FF           ???  
37BD: 00           BRK  
37BE: FF           ???  
37BF: 00           BRK  
37C0: FF           ???  
37C1: 00           BRK  
37C2: FF           ???  
37C3: 00           BRK  
37C4: FF           ???  
37C5: 00           BRK  
37C6: FF           ???  
37C7: 00           BRK  
37C8: FF           ???  
37C9: 00           BRK  
37CA: FF           ???  
37CB: CF           ???  
37CC: 04           ???  
37CD: 58           CLI  
37CE: 00           BRK  
37CF: CD 58 A7     CMP  $A758
37D2: 58           CLI  
37D3: A7           ???  
37D4: 58           CLI  
37D5: A7           ???  
37D6: 58           CLI  
37D7: A7           ???  
37D8: 58           CLI  
37D9: A7           ???  
37DA: 58           CLI  
37DB: A7           ???  
37DC: 58           CLI  
37DD: FF           ???  
37DE: 58           CLI  
37DF: A7           ???  
37E0: 58           CLI  
37E1: A7           ???  
37E2: 58           CLI  
37E3: A7           ???  
37E4: 58           CLI  
37E5: A7           ???  
37E6: 58           CLI  
37E7: A7           ???  
37E8: 58           CLI  
37E9: FF           ???  
37EA: 58           CLI  
37EB: A7           ???  
37EC: 58           CLI  
37ED: A7           ???  
37EE: 58           CLI  
37EF: A7           ???  
37F0: 58           CLI  
37F1: A7           ???  
37F2: 58           CLI  
37F3: A7           ???  
37F4: 58           CLI  
37F5: A7           ???  
37F6: 58           CLI  
37F7: A7           ???  
37F8: 58           CLI  
37F9: A7           ???  
37FA: 58           CLI  
37FB: A7           ???  
37FC: 58           CLI  
37FD: A7           ???  
37FE: 58           CLI  
37FF: A7           ???  
3800: 58           CLI  
3801: A7           ???  
3802: 58           CLI  
3803: A7           ???  
3804: 58           CLI  
3805: A7           ???  
3806: 58           CLI  
3807: A7           ???  
3808: DF           ???  
3809: FF           ???  
380A: 50 87        BVC  $3793
380C: 58           CLI  
380D: 6C 58 A7     JMP  ($A758)
3810: 58           CLI  
3811: A7           ???  
3812: 58           CLI  
3813: A7           ???  
3814: 58           CLI  
3815: A7           ???  
3816: 58           CLI  
3817: A7           ???  
3818: 58           CLI  
3819: A7           ???  
381A: 58           CLI  
381B: A7           ???  
381C: 58           CLI  
381D: A7           ???  
381E: 58           CLI  
381F: A7           ???  
3820: 58           CLI  
3821: A7           ???  
3822: 58           CLI  
3823: A7           ???  
3824: 58           CLI  
3825: A7           ???  
3826: 58           CLI  
3827: A7           ???  
3828: 58           CLI  
3829: A7           ???  
382A: 58           CLI  
382B: A7           ???  
382C: 58           CLI  
382D: A7           ???  
382E: 58           CLI  
382F: A7           ???  
3830: 58           CLI  
3831: A7           ???  
3832: 58           CLI  
3833: A7           ???  
3834: 58           CLI  
3835: A7           ???  
3836: 58           CLI  
3837: A7           ???  
3838: 58           CLI  
3839: A7           ???  
383A: 58           CLI  
383B: A7           ???  
383C: 58           CLI  
383D: A7           ???  
383E: 58           CLI  
383F: A7           ???  
3840: 58           CLI  
3841: A7           ???  
3842: 58           CLI  
3843: A7           ???  
3844: 58           CLI  
3845: A7           ???  
3846: 58           CLI  
3847: A7           ???  
3848: 58           CLI  
3849: FF           ???  
384A: 50 A7        BVC  $37F3
384C: 58           CLI  
384D: A7           ???  
384E: 10 FF        BPL  $384F
3850: 00           BRK  
3851: FF           ???  
3852: 00           BRK  
3853: FF           ???  
3854: 00           BRK  
3855: FF           ???  
3856: 00           BRK  
3857: FF           ???  
3858: 00           BRK  
3859: FF           ???  
385A: 00           BRK  
385B: FF           ???  
385C: 00           BRK  
385D: F7           ???  
385E: A5 FF        LDA  $FF
3860: 00           BRK  
3861: FF           ???  
3862: 00           BRK  
3863: FF           ???  
3864: 00           BRK  
3865: FF           ???  
3866: 00           BRK  
3867: FD 00 F7     SBC  $F700,X
386A: 00           BRK  
386B: FF           ???  
386C: 00           BRK  
386D: FF           ???  
386E: 00           BRK  
386F: FF           ???  
3870: 00           BRK  
3871: FF           ???  
3872: 00           BRK  
3873: FF           ???  
3874: 00           BRK  
3875: FF           ???  
3876: 00           BRK  
3877: FF           ???  
3878: 00           BRK  
3879: FF           ???  
387A: 00           BRK  
387B: FF           ???  
387C: 00           BRK  
387D: FF           ???  
387E: 00           BRK  
387F: FF           ???  
3880: 00           BRK  
3881: FF           ???  
3882: 00           BRK  
3883: FF           ???  
3884: 00           BRK  
3885: FF           ???  
3886: 00           BRK  
3887: FF           ???  
3888: 00           BRK  
3889: FB           ???  
388A: D9 FF 58     CMP  $58FF,Y
388D: F7           ???  
388E: 00           BRK  
388F: FF           ???  
3890: 00           BRK  
3891: FF           ???  
3892: 00           BRK  
3893: FF           ???  
3894: 00           BRK  
3895: FF           ???  
3896: 00           BRK  
3897: FF           ???  
3898: 00           BRK  
3899: FF           ???  
389A: 00           BRK  
389B: FF           ???  
389C: 00           BRK  
389D: FF           ???  
389E: 00           BRK  
389F: FF           ???  
38A0: 00           BRK  
38A1: FF           ???  
38A2: 00           BRK  
38A3: FF           ???  
38A4: 00           BRK  
38A5: FF           ???  
38A6: 00           BRK  
38A7: FF           ???  
38A8: 00           BRK  
38A9: FF           ???  
38AA: 00           BRK  
38AB: FF           ???  
38AC: 00           BRK  
38AD: FF           ???  
38AE: 00           BRK  
38AF: FF           ???  
38B0: 00           BRK  
38B1: FF           ???  
38B2: 00           BRK  
38B3: FF           ???  
38B4: 00           BRK  
38B5: FF           ???  
38B6: 00           BRK  
38B7: FF           ???  
38B8: 00           BRK  
38B9: FF           ???  
38BA: 00           BRK  
38BB: FF           ???  
38BC: 00           BRK  
38BD: FF           ???  
38BE: 00           BRK  
38BF: FF           ???  
38C0: 00           BRK  
38C1: FF           ???  
38C2: 00           BRK  
38C3: FF           ???  
38C4: 00           BRK  
38C5: FF           ???  
38C6: 00           BRK  
38C7: FF           ???  
38C8: 00           BRK  
38C9: FF           ???  
38CA: CF           ???  
38CB: 05 58        ORA  $58
38CD: A7           ???  
38CE: 58           CLI  
38CF: A7           ???  
38D0: 58           CLI  
38D1: A7           ???  
38D2: 58           CLI  
38D3: A7           ???  
38D4: 58           CLI  
38D5: A7           ???  
38D6: 58           CLI  
38D7: A7           ???  
38D8: 58           CLI  
38D9: A7           ???  
38DA: 58           CLI  
38DB: FF           ???  
38DC: 58           CLI  
38DD: A7           ???  
38DE: 58           CLI  
38DF: A7           ???  
38E0: 58           CLI  
38E1: A7           ???  
38E2: 58           CLI  
38E3: A7           ???  
38E4: 58           CLI  
38E5: A7           ???  
38E6: 58           CLI  
38E7: FF           ???  
38E8: 58           CLI  
38E9: A7           ???  
38EA: 58           CLI  
38EB: A7           ???  
38EC: 58           CLI  
38ED: A7           ???  
38EE: 58           CLI  
38EF: A7           ???  
38F0: 58           CLI  
38F1: A7           ???  
38F2: 58           CLI  
38F3: A7           ???  
38F4: 58           CLI  
38F5: A7           ???  
38F6: 58           CLI  
38F7: A7           ???  
38F8: 58           CLI  
38F9: A7           ???  
38FA: 58           CLI  
38FB: A7           ???  
38FC: 58           CLI  
38FD: A7           ???  
38FE: 58           CLI  
38FF: A7           ???  
3900: 58           CLI  
3901: A7           ???  
3902: 58           CLI  
3903: A7           ???  
3904: 58           CLI  
3905: A7           ???  
3906: 5B           ???  
3907: FF           ???  
3908: 58           CLI  
3909: 87           ???  
390A: 58           CLI  
390B: 6C 58 A7     JMP  ($A758)
390E: 58           CLI  
390F: A7           ???  
3910: 58           CLI  
3911: A7           ???  
3912: 58           CLI  
3913: A7           ???  
3914: 58           CLI  
3915: A7           ???  
3916: 58           CLI  
3917: A7           ???  
3918: 58           CLI  
3919: A7           ???  
391A: 58           CLI  
391B: A7           ???  
391C: 58           CLI  
391D: A7           ???  
391E: 58           CLI  
391F: A7           ???  
3920: 58           CLI  
3921: A7           ???  
3922: 58           CLI  
3923: A7           ???  
3924: 58           CLI  
3925: A7           ???  
3926: 58           CLI  
3927: A7           ???  
3928: 58           CLI  
3929: A7           ???  
392A: 58           CLI  
392B: A7           ???  
392C: 58           CLI  
392D: A7           ???  
392E: 58           CLI  
392F: A7           ???  
3930: 58           CLI  
3931: A7           ???  
3932: 58           CLI  
3933: A7           ???  
3934: 58           CLI  
3935: A7           ???  
3936: 58           CLI  
3937: A7           ???  
3938: 58           CLI  
3939: A7           ???  
393A: 58           CLI  
393B: A7           ???  
393C: 58           CLI  
393D: A7           ???  
393E: 58           CLI  
393F: A7           ???  
3940: 58           CLI  
3941: A7           ???  
3942: 58           CLI  
3943: A7           ???  
3944: 58           CLI  
3945: A7           ???  
3946: 58           CLI  
3947: FF           ???  
3948: 58           CLI  
3949: A7           ???  
394A: 58           CLI  
394B: A7           ???  
394C: 00           BRK  
394D: FF           ???  
394E: 00           BRK  
394F: FF           ???  
3950: 00           BRK  
3951: FF           ???  
3952: 00           BRK  
3953: FF           ???  
3954: 00           BRK  
3955: FF           ???  
3956: 00           BRK  
3957: FF           ???  
3958: 00           BRK  
3959: FF           ???  
395A: 00           BRK  
395B: FF           ???  
395C: A5 FF        LDA  $FF
395E: 00           BRK  
395F: FF           ???  
3960: 00           BRK  
3961: FF           ???  
3962: 00           BRK  
3963: FF           ???  
3964: 00           BRK  
3965: FD 00 FF     SBC  $FF00,X
3968: 00           BRK  
3969: FF           ???  
396A: 00           BRK  
396B: FF           ???  
396C: 00           BRK  
396D: FF           ???  
396E: 00           BRK  
396F: FF           ???  
3970: 00           BRK  
3971: FF           ???  
3972: 00           BRK  
3973: FF           ???  
3974: 00           BRK  
3975: FF           ???  
3976: 00           BRK  
3977: FF           ???  
3978: 00           BRK  
3979: FF           ???  
397A: 00           BRK  
397B: FF           ???  
397C: 00           BRK  
397D: FF           ???  
397E: 00           BRK  
397F: FF           ???  
3980: 00           BRK  
3981: FF           ???  
3982: 00           BRK  
3983: FF           ???  
3984: 00           BRK  
3985: FF           ???  
3986: 00           BRK  
3987: FB           ???  
3988: D9 FF 58     CMP  $58FF,Y
398B: FF           ???  
398C: 00           BRK  
398D: FF           ???  
398E: 00           BRK  
398F: FF           ???  
3990: 00           BRK  
3991: FF           ???  
3992: 00           BRK  
3993: FF           ???  
3994: 00           BRK  
3995: FF           ???  
3996: 00           BRK  
3997: FF           ???  
3998: 00           BRK  
3999: FF           ???  
399A: 00           BRK  
399B: FF           ???  
399C: 00           BRK  
399D: FF           ???  
399E: 00           BRK  
399F: FF           ???  
39A0: 00           BRK  
39A1: FF           ???  
39A2: 00           BRK  
39A3: FF           ???  
39A4: 00           BRK  
39A5: FF           ???  
39A6: 00           BRK  
39A7: FF           ???  
39A8: 00           BRK  
39A9: FF           ???  
39AA: 00           BRK  
39AB: FF           ???  
39AC: 00           BRK  
39AD: FF           ???  
39AE: 00           BRK  
39AF: FF           ???  
39B0: 00           BRK  
39B1: FF           ???  
39B2: 00           BRK  
39B3: FF           ???  
39B4: 00           BRK  
39B5: FF           ???  
39B6: 00           BRK  
39B7: FF           ???  
39B8: 00           BRK  
39B9: FF           ???  
39BA: 00           BRK  
39BB: FF           ???  
39BC: 00           BRK  
39BD: FF           ???  
39BE: 00           BRK  
39BF: FF           ???  
39C0: 00           BRK  
39C1: FF           ???  
39C2: 00           BRK  
39C3: FF           ???  
39C4: 00           BRK  
39C5: FF           ???  
39C6: 00           BRK  
39C7: FF           ???  
39C8: CF           ???  
39C9: 05 58        ORA  $58
39CB: A7           ???  
39CC: 58           CLI  
39CD: A7           ???  
39CE: 58           CLI  
39CF: A7           ???  
39D0: 58           CLI  
39D1: A7           ???  
39D2: 58           CLI  
39D3: A7           ???  
39D4: 58           CLI  
39D5: A7           ???  
39D6: 58           CLI  
39D7: A7           ???  
39D8: 58           CLI  
39D9: FF           ???  
39DA: 58           CLI  
39DB: A7           ???  
39DC: 58           CLI  
39DD: A7           ???  
39DE: 58           CLI  
39DF: A7           ???  
39E0: 58           CLI  
39E1: A7           ???  
39E2: 58           CLI  
39E3: A7           ???  
39E4: 58           CLI  
39E5: FF           ???  
39E6: 58           CLI  
39E7: A7           ???  
39E8: 58           CLI  
39E9: A7           ???  
39EA: 58           CLI  
39EB: A7           ???  
39EC: 58           CLI  
39ED: A7           ???  
39EE: 58           CLI  
39EF: A7           ???  
39F0: 58           CLI  
39F1: A7           ???  
39F2: 58           CLI  
39F3: A7           ???  
39F4: 58           CLI  
39F5: A7           ???  
39F6: 58           CLI  
39F7: A7           ???  
39F8: 58           CLI  
39F9: A7           ???  
39FA: 58           CLI  
39FB: A7           ???  
39FC: 58           CLI  
39FD: A7           ???  
39FE: 58           CLI  
39FF: A7           ???  
3A00: 58           CLI  
3A01: A7           ???  
3A02: 58           CLI  
3A03: A7           ???  
3A04: 5B           ???  
3A05: FF           ???  
3A06: 58           CLI  
3A07: 87           ???  
3A08: 58           CLI  
3A09: 6C 58 A7     JMP  ($A758)
3A0C: 58           CLI  
3A0D: A7           ???  
3A0E: 58           CLI  
3A0F: A7           ???  
3A10: 58           CLI  
3A11: A7           ???  
3A12: 58           CLI  
3A13: A7           ???  
3A14: 58           CLI  
3A15: A7           ???  
3A16: 58           CLI  
3A17: A7           ???  
3A18: 58           CLI  
3A19: A7           ???  
3A1A: 58           CLI  
3A1B: A7           ???  
3A1C: 58           CLI  
3A1D: A7           ???  
3A1E: 58           CLI  
3A1F: A7           ???  
3A20: 58           CLI  
3A21: A7           ???  
3A22: 58           CLI  
3A23: A7           ???  
3A24: 58           CLI  
3A25: A7           ???  
3A26: 58           CLI  
3A27: A7           ???  
3A28: 58           CLI  
3A29: A7           ???  
3A2A: 58           CLI  
3A2B: A7           ???  
3A2C: 58           CLI  
3A2D: A7           ???  
3A2E: 58           CLI  
3A2F: A7           ???  
3A30: 58           CLI  
3A31: A7           ???  
3A32: 58           CLI  
3A33: A7           ???  
3A34: 58           CLI  
3A35: A7           ???  
3A36: 58           CLI  
3A37: A7           ???  
3A38: 58           CLI  
3A39: A7           ???  
3A3A: 58           CLI  
3A3B: A7           ???  
3A3C: 58           CLI  
3A3D: A7           ???  
3A3E: 58           CLI  
3A3F: A7           ???  
3A40: 58           CLI  
3A41: A7           ???  
3A42: 58           CLI  
3A43: A7           ???  
3A44: 58           CLI  
3A45: FF           ???  
3A46: 58           CLI  
3A47: A7           ???  
3A48: 58           CLI  
3A49: A7           ???  
3A4A: 10 FF        BPL  $3A4B
3A4C: 00           BRK  
3A4D: FF           ???  
3A4E: 00           BRK  
3A4F: FF           ???  
3A50: 00           BRK  
3A51: FF           ???  
3A52: 00           BRK  
3A53: FF           ???  
3A54: 00           BRK  
3A55: FF           ???  
3A56: 00           BRK  
3A57: FF           ???  
3A58: 00           BRK  
3A59: FF           ???  
3A5A: A5 FF        LDA  $FF
3A5C: 00           BRK  
3A5D: FF           ???  
3A5E: 00           BRK  
3A5F: FF           ???  
3A60: 00           BRK  
3A61: FF           ???  
3A62: 00           BRK  
3A63: FD 00 FF     SBC  $FF00,X
3A66: 00           BRK  
3A67: FF           ???  
3A68: 00           BRK  
3A69: FF           ???  
3A6A: 00           BRK  
3A6B: FF           ???  
3A6C: 00           BRK  
3A6D: FF           ???  
3A6E: 00           BRK  
3A6F: FF           ???  
3A70: 00           BRK  
3A71: FF           ???  
3A72: 00           BRK  
3A73: FF           ???  
3A74: 00           BRK  
3A75: FF           ???  
3A76: 00           BRK  
3A77: FF           ???  
3A78: 00           BRK  
3A79: FF           ???  
3A7A: 00           BRK  
3A7B: FF           ???  
3A7C: 00           BRK  
3A7D: FF           ???  
3A7E: 00           BRK  
3A7F: FF           ???  
3A80: 00           BRK  
3A81: FF           ???  
3A82: 00           BRK  
3A83: FF           ???  
3A84: 00           BRK  
3A85: FB           ???  
3A86: D9 FF 58     CMP  $58FF,Y
3A89: FF           ???  
3A8A: 00           BRK  
3A8B: FF           ???  
3A8C: 00           BRK  
3A8D: FF           ???  
3A8E: 00           BRK  
3A8F: FF           ???  
3A90: 00           BRK  
3A91: FF           ???  
3A92: 00           BRK  
3A93: FF           ???  
3A94: 00           BRK  
3A95: FF           ???  
3A96: 00           BRK  
3A97: FF           ???  
3A98: 00           BRK  
3A99: FF           ???  
3A9A: 00           BRK  
3A9B: FF           ???  
3A9C: 00           BRK  
3A9D: FF           ???  
3A9E: 00           BRK  
3A9F: FF           ???  
3AA0: 00           BRK  
3AA1: FF           ???  
3AA2: 00           BRK  
3AA3: FF           ???  
3AA4: 00           BRK  
3AA5: FF           ???  
3AA6: 00           BRK  
3AA7: FF           ???  
3AA8: 00           BRK  
3AA9: FF           ???  
3AAA: 00           BRK  
3AAB: FF           ???  
3AAC: 00           BRK  
3AAD: FF           ???  
3AAE: 00           BRK  
3AAF: FF           ???  
3AB0: 00           BRK  
3AB1: FF           ???  
3AB2: 00           BRK  
3AB3: FF           ???  
3AB4: 00           BRK  
3AB5: FF           ???  
3AB6: 00           BRK  
3AB7: FF           ???  
3AB8: 00           BRK  
3AB9: FF           ???  
3ABA: 00           BRK  
3ABB: FF           ???  
3ABC: 00           BRK  
3ABD: FF           ???  
3ABE: 00           BRK  
3ABF: FF           ???  
3AC0: 00           BRK  
3AC1: FF           ???  
3AC2: 00           BRK  
3AC3: FF           ???  
3AC4: 00           BRK  
3AC5: FF           ???  
3AC6: CF           ???  
3AC7: 05 58        ORA  $58
3AC9: A7           ???  
3ACA: 58           CLI  
3ACB: A7           ???  
3ACC: 58           CLI  
3ACD: A7           ???  
3ACE: 58           CLI  
3ACF: A7           ???  
3AD0: 58           CLI  
3AD1: A7           ???  
3AD2: 58           CLI  
3AD3: A7           ???  
3AD4: 58           CLI  
3AD5: A7           ???  
3AD6: 58           CLI  
3AD7: FF           ???  
3AD8: 58           CLI  
3AD9: A7           ???  
3ADA: 58           CLI  
3ADB: A7           ???  
3ADC: 58           CLI  
3ADD: A7           ???  
3ADE: 58           CLI  
3ADF: A7           ???  
3AE0: 58           CLI  
3AE1: A7           ???  
3AE2: 58           CLI  
3AE3: FF           ???  
3AE4: 58           CLI  
3AE5: A7           ???  
3AE6: 58           CLI  
3AE7: A7           ???  
3AE8: 58           CLI  
3AE9: A7           ???  
3AEA: 58           CLI  
3AEB: A7           ???  
3AEC: 58           CLI  
3AED: A7           ???  
3AEE: 58           CLI  
3AEF: A7           ???  
3AF0: 58           CLI  
3AF1: A7           ???  
3AF2: 58           CLI  
3AF3: A7           ???  
3AF4: 58           CLI  
3AF5: A7           ???  
3AF6: 58           CLI  
3AF7: A7           ???  
3AF8: 58           CLI  
3AF9: A7           ???  
3AFA: 58           CLI  
3AFB: A7           ???  
3AFC: 58           CLI  
3AFD: A7           ???  
3AFE: 58           CLI  
3AFF: A7           ???  
3B00: 58           CLI  
3B01: A7           ???  
3B02: 58           CLI  
3B03: FF           ???  
3B04: 58           CLI  
3B05: 87           ???  
3B06: 58           CLI  
3B07: 6C 58 A7     JMP  ($A758)
3B0A: 58           CLI  
3B0B: A7           ???  
3B0C: 58           CLI  
3B0D: A7           ???  
3B0E: 58           CLI  
3B0F: A7           ???  
3B10: 58           CLI  
3B11: A7           ???  
3B12: 58           CLI  
3B13: A7           ???  
3B14: 58           CLI  
3B15: A7           ???  
3B16: 58           CLI  
3B17: A7           ???  
3B18: 58           CLI  
3B19: A7           ???  
3B1A: 58           CLI  
3B1B: A7           ???  
3B1C: 58           CLI  
3B1D: A7           ???  
3B1E: 58           CLI  
3B1F: A7           ???  
3B20: 58           CLI  
3B21: A7           ???  
3B22: 58           CLI  
3B23: A7           ???  
3B24: 58           CLI  
3B25: A7           ???  
3B26: 58           CLI  
3B27: A7           ???  
3B28: 58           CLI  
3B29: A7           ???  
3B2A: 58           CLI  
3B2B: A7           ???  
3B2C: 58           CLI  
3B2D: A7           ???  
3B2E: 58           CLI  
3B2F: A7           ???  
3B30: 58           CLI  
3B31: A7           ???  
3B32: 58           CLI  
3B33: A7           ???  
3B34: 58           CLI  
3B35: A7           ???  
3B36: 58           CLI  
3B37: A7           ???  
3B38: 58           CLI  
3B39: A7           ???  
3B3A: 58           CLI  
3B3B: A7           ???  
3B3C: 58           CLI  
3B3D: A7           ???  
3B3E: 58           CLI  
3B3F: A7           ???  
3B40: 58           CLI  
3B41: A7           ???  
3B42: 58           CLI  
3B43: FF           ???  
3B44: 58           CLI  
3B45: A7           ???  
3B46: 58           CLI  
3B47: A7           ???  
3B48: 10 FF        BPL  $3B49
3B4A: 00           BRK  
3B4B: FF           ???  
3B4C: 00           BRK  
3B4D: FF           ???  
3B4E: 00           BRK  
3B4F: FF           ???  
3B50: 00           BRK  
3B51: FF           ???  
3B52: 00           BRK  
3B53: FF           ???  
3B54: 00           BRK  
3B55: FF           ???  
3B56: 00           BRK  
3B57: FF           ???  
3B58: A5 FF        LDA  $FF
3B5A: 00           BRK  
3B5B: FF           ???  
3B5C: 00           BRK  
3B5D: FF           ???  
3B5E: 00           BRK  
3B5F: FF           ???  
3B60: 00           BRK  
3B61: F9 00 FF     SBC  $FF00,Y
3B64: 00           BRK  
3B65: FF           ???  
3B66: 00           BRK  
3B67: FF           ???  
3B68: 00           BRK  
3B69: FF           ???  
3B6A: 00           BRK  
3B6B: FF           ???  
3B6C: 00           BRK  
3B6D: FF           ???  
3B6E: 00           BRK  
3B6F: FF           ???  
3B70: 00           BRK  
3B71: FF           ???  
3B72: 00           BRK  
3B73: FF           ???  
3B74: 00           BRK  
3B75: FF           ???  
3B76: 00           BRK  
3B77: FF           ???  
3B78: 00           BRK  
3B79: FF           ???  
3B7A: 00           BRK  
3B7B: FF           ???  
3B7C: 00           BRK  
3B7D: FF           ???  
3B7E: 00           BRK  
3B7F: FF           ???  
3B80: 00           BRK  
3B81: FF           ???  
3B82: 00           BRK  
3B83: FB           ???  
3B84: D9 FF 58     CMP  $58FF,Y
3B87: FF           ???  
3B88: 00           BRK  
3B89: FF           ???  
3B8A: 00           BRK  
3B8B: FF           ???  
3B8C: 00           BRK  
3B8D: FF           ???  
3B8E: 00           BRK  
3B8F: FF           ???  
3B90: 00           BRK  
3B91: FF           ???  
3B92: 00           BRK  
3B93: FF           ???  
3B94: 00           BRK  
3B95: FF           ???  
3B96: 00           BRK  
3B97: FF           ???  
3B98: 00           BRK  
3B99: FF           ???  
3B9A: 00           BRK  
3B9B: FF           ???  
3B9C: 00           BRK  
3B9D: FF           ???  
3B9E: 00           BRK  
3B9F: FF           ???  
3BA0: 00           BRK  
3BA1: FF           ???  
3BA2: 00           BRK  
3BA3: FF           ???  
3BA4: 00           BRK  
3BA5: FF           ???  
3BA6: 00           BRK  
3BA7: FF           ???  
3BA8: 00           BRK  
3BA9: FF           ???  
3BAA: 00           BRK  
3BAB: FF           ???  
3BAC: 00           BRK  
3BAD: FF           ???  
3BAE: 00           BRK  
3BAF: FF           ???  
3BB0: 00           BRK  
3BB1: FF           ???  
3BB2: 00           BRK  
3BB3: FF           ???  
3BB4: 00           BRK  
3BB5: FF           ???  
3BB6: 00           BRK  
3BB7: FF           ???  
3BB8: 00           BRK  
3BB9: FF           ???  
3BBA: 00           BRK  
3BBB: FF           ???  
3BBC: 00           BRK  
3BBD: FF           ???  
3BBE: 00           BRK  
3BBF: FF           ???  
3BC0: 00           BRK  
3BC1: FF           ???  
3BC2: 00           BRK  
3BC3: FF           ???  
3BC4: CF           ???  
3BC5: 04           ???  
3BC6: 58           CLI  
3BC7: 48           PHA  
3BC8: A7           ???  
3BC9: 58           CLI  
3BCA: A7           ???  
3BCB: 58           CLI  
3BCC: A7           ???  
3BCD: 58           CLI  
3BCE: A7           ???  
3BCF: 58           CLI  
3BD0: A7           ???  
3BD1: 58           CLI  
3BD2: A7           ???  
3BD3: 58           CLI  
3BD4: A7           ???  
3BD5: 58           CLI  
3BD6: FF           ???  
3BD7: 58           CLI  
3BD8: A7           ???  
3BD9: 58           CLI  
3BDA: A7           ???  
3BDB: 58           CLI  
3BDC: A7           ???  
3BDD: 58           CLI  
3BDE: A7           ???  
3BDF: 58           CLI  
3BE0: A7           ???  
3BE1: 58           CLI  
3BE2: FF           ???  
3BE3: 58           CLI  
3BE4: A7           ???  
3BE5: 58           CLI  
3BE6: A7           ???  
3BE7: 58           CLI  
3BE8: A7           ???  
3BE9: 58           CLI  
3BEA: A7           ???  
3BEB: 58           CLI  
3BEC: A7           ???  
3BED: 58           CLI  
3BEE: A7           ???  
3BEF: 58           CLI  
3BF0: A7           ???  
3BF1: 58           CLI  
3BF2: A7           ???  
3BF3: 58           CLI  
3BF4: A7           ???  
3BF5: 58           CLI  
3BF6: A7           ???  
3BF7: 58           CLI  
3BF8: A7           ???  
3BF9: 58           CLI  
3BFA: A7           ???  
3BFB: 58           CLI  
3BFC: A7           ???  
3BFD: 58           CLI  
3BFE: A7           ???  
3BFF: 58           CLI  
3C00: A7           ???  
3C01: DB           ???  
3C02: FF           ???  
3C03: 50 87        BVC  $3B8C
3C05: 58           CLI  
3C06: 6C 58 A7     JMP  ($A758)
3C09: 58           CLI  
3C0A: A7           ???  
3C0B: 58           CLI  
3C0C: A7           ???  
3C0D: 58           CLI  
3C0E: A7           ???  
3C0F: 58           CLI  
3C10: A7           ???  
3C11: 58           CLI  
3C12: A7           ???  
3C13: 58           CLI  
3C14: A7           ???  
3C15: 58           CLI  
3C16: A7           ???  
3C17: 58           CLI  
3C18: A7           ???  
3C19: 58           CLI  
3C1A: A7           ???  
3C1B: 58           CLI  
3C1C: A7           ???  
3C1D: 58           CLI  
3C1E: A7           ???  
3C1F: 58           CLI  
3C20: A7           ???  
3C21: 58           CLI  
3C22: A7           ???  
3C23: 58           CLI  
3C24: A7           ???  
3C25: 58           CLI  
3C26: A7           ???  
3C27: 58           CLI  
3C28: A7           ???  
3C29: 58           CLI  
3C2A: A7           ???  
3C2B: 58           CLI  
3C2C: A7           ???  
3C2D: 58           CLI  
3C2E: A7           ???  
3C2F: 58           CLI  
3C30: A7           ???  
3C31: 58           CLI  
3C32: A7           ???  
3C33: 58           CLI  
3C34: A7           ???  
3C35: 58           CLI  
3C36: A7           ???  
3C37: 58           CLI  
3C38: A7           ???  
3C39: 58           CLI  
3C3A: A7           ???  
3C3B: 58           CLI  
3C3C: A7           ???  
3C3D: 58           CLI  
3C3E: A7           ???  
3C3F: 58           CLI  
3C40: A7           ???  
3C41: 58           CLI  
3C42: FF           ???  
3C43: 50 A7        BVC  $3BEC
3C45: 58           CLI  
3C46: A7           ???  
3C47: 00           BRK  
3C48: FF           ???  
3C49: 00           BRK  
3C4A: FF           ???  
3C4B: 00           BRK  
3C4C: FF           ???  
3C4D: 00           BRK  
3C4E: FF           ???  
3C4F: 00           BRK  
3C50: FF           ???  
3C51: 00           BRK  
3C52: FF           ???  
3C53: 00           BRK  
3C54: FF           ???  
3C55: 00           BRK  
3C56: FF           ???  
3C57: A5 FF        LDA  $FF
3C59: 00           BRK  
3C5A: FF           ???  
3C5B: 00           BRK  
3C5C: FF           ???  
3C5D: 00           BRK  
3C5E: FF           ???  
3C5F: 00           BRK  
3C60: FD 00 FF     SBC  $FF00,X
3C63: 00           BRK  
3C64: FF           ???  
3C65: 00           BRK  
3C66: FF           ???  
3C67: 00           BRK  
3C68: FF           ???  
3C69: 00           BRK  
3C6A: FF           ???  
3C6B: 00           BRK  
3C6C: FF           ???  
3C6D: 00           BRK  
3C6E: FF           ???  
3C6F: 00           BRK  
3C70: FF           ???  
3C71: 00           BRK  
3C72: FF           ???  
3C73: 00           BRK  
3C74: FF           ???  
3C75: 00           BRK  
3C76: FF           ???  
3C77: 00           BRK  
3C78: FF           ???  
3C79: 00           BRK  
3C7A: FF           ???  
3C7B: 00           BRK  
3C7C: FF           ???  
3C7D: 00           BRK  
3C7E: FF           ???  
3C7F: 00           BRK  
3C80: FF           ???  
3C81: 00           BRK  
3C82: BB           ???  
3C83: D9 FF 58     CMP  $58FF,Y
3C86: FF           ???  
3C87: 00           BRK  
3C88: FF           ???  
3C89: 00           BRK  
3C8A: FF           ???  
3C8B: 00           BRK  
3C8C: FF           ???  
3C8D: 00           BRK  
3C8E: FF           ???  
3C8F: 00           BRK  
3C90: FF           ???  
3C91: 00           BRK  
3C92: FF           ???  
3C93: 00           BRK  
3C94: FF           ???  
3C95: 00           BRK  
3C96: FF           ???  
3C97: 00           BRK  
3C98: FF           ???  
3C99: 00           BRK  
3C9A: FF           ???  
3C9B: 00           BRK  
3C9C: FF           ???  
3C9D: 00           BRK  
3C9E: FF           ???  
3C9F: 00           BRK  
3CA0: FF           ???  
3CA1: 00           BRK  
3CA2: FF           ???  
3CA3: 00           BRK  
3CA4: FF           ???  
3CA5: 00           BRK  
3CA6: FF           ???  
3CA7: 00           BRK  
3CA8: FF           ???  
3CA9: 00           BRK  
3CAA: FF           ???  
3CAB: 00           BRK  
3CAC: FF           ???  
3CAD: 00           BRK  
3CAE: FF           ???  
3CAF: 00           BRK  
3CB0: FF           ???  
3CB1: 00           BRK  
3CB2: FF           ???  
3CB3: 00           BRK  
3CB4: FF           ???  
3CB5: 00           BRK  
3CB6: FF           ???  
3CB7: 00           BRK  
3CB8: FF           ???  
3CB9: 00           BRK  
3CBA: FF           ???  
3CBB: 00           BRK  
3CBC: FF           ???  
3CBD: 00           BRK  
3CBE: FF           ???  
3CBF: 00           BRK  
3CC0: FF           ???  
3CC1: 00           BRK  
3CC2: FF           ???  
3CC3: CF           ???  
3CC4: 04           ???  
3CC5: 58           CLI  
3CC6: 48           PHA  
3CC7: A7           ???  
3CC8: 58           CLI  
3CC9: A7           ???  
3CCA: 58           CLI  
3CCB: A7           ???  
3CCC: 58           CLI  
3CCD: A7           ???  
3CCE: 58           CLI  
3CCF: A7           ???  
3CD0: 58           CLI  
3CD1: A7           ???  
3CD2: 58           CLI  
3CD3: A7           ???  
3CD4: 58           CLI  
3CD5: FF           ???  
3CD6: 58           CLI  
3CD7: A7           ???  
3CD8: 58           CLI  
3CD9: A7           ???  
3CDA: 58           CLI  
3CDB: A7           ???  
3CDC: 58           CLI  
3CDD: A7           ???  
3CDE: 58           CLI  
3CDF: A7           ???  
3CE0: 58           CLI  
3CE1: FF           ???  
3CE2: 58           CLI  
3CE3: A7           ???  
3CE4: 58           CLI  
3CE5: A7           ???  
3CE6: 58           CLI  
3CE7: A7           ???  
3CE8: 58           CLI  
3CE9: A7           ???  
3CEA: 58           CLI  
3CEB: A7           ???  
3CEC: 58           CLI  
3CED: A7           ???  
3CEE: 58           CLI  
3CEF: A7           ???  
3CF0: 58           CLI  
3CF1: A7           ???  
3CF2: 58           CLI  
3CF3: A7           ???  
3CF4: 58           CLI  
3CF5: A7           ???  
3CF6: 58           CLI  
3CF7: A7           ???  
3CF8: 58           CLI  
3CF9: A7           ???  
3CFA: 58           CLI  
3CFB: A7           ???  
3CFC: 58           CLI  
3CFD: A7           ???  
3CFE: 58           CLI  
3CFF: A7           ???  
3D00: D9 FF 58     CMP  $58FF,Y
3D03: 87           ???  
3D04: 58           CLI  
3D05: 6C 58 A7     JMP  ($A758)
3D08: 58           CLI  
3D09: A7           ???  
3D0A: 58           CLI  
3D0B: A7           ???  
3D0C: 58           CLI  
3D0D: A7           ???  
3D0E: 58           CLI  
3D0F: A7           ???  
3D10: 58           CLI  
3D11: A7           ???  
3D12: 58           CLI  
3D13: A7           ???  
3D14: 58           CLI  
3D15: A7           ???  
3D16: 58           CLI  
3D17: A7           ???  
3D18: 58           CLI  
3D19: A7           ???  
3D1A: 58           CLI  
3D1B: A7           ???  
3D1C: 58           CLI  
3D1D: A7           ???  
3D1E: 58           CLI  
3D1F: A7           ???  
3D20: 58           CLI  
3D21: A7           ???  
3D22: 58           CLI  
3D23: A7           ???  
3D24: 58           CLI  
3D25: A7           ???  
3D26: 58           CLI  
3D27: A7           ???  
3D28: 58           CLI  
3D29: A7           ???  
3D2A: 58           CLI  
3D2B: A7           ???  
3D2C: 58           CLI  
3D2D: A7           ???  
3D2E: 58           CLI  
3D2F: A7           ???  
3D30: 58           CLI  
3D31: A7           ???  
3D32: 58           CLI  
3D33: A7           ???  
3D34: 58           CLI  
3D35: A7           ???  
3D36: 58           CLI  
3D37: A7           ???  
3D38: 58           CLI  
3D39: A7           ???  
3D3A: 58           CLI  
3D3B: A7           ???  
3D3C: 58           CLI  
3D3D: A7           ???  
3D3E: 58           CLI  
3D3F: A7           ???  
3D40: 58           CLI  
3D41: FF           ???  
3D42: 58           CLI  
3D43: A7           ???  
3D44: 58           CLI  
3D45: A7           ???  
3D46: 10 FF        BPL  $3D47
3D48: 00           BRK  
3D49: FF           ???  
3D4A: 00           BRK  
3D4B: FF           ???  
3D4C: 00           BRK  
3D4D: FF           ???  
3D4E: 00           BRK  
3D4F: FF           ???  
3D50: 00           BRK  
3D51: FF           ???  
3D52: 00           BRK  
3D53: FF           ???  
3D54: 00           BRK  
3D55: FF           ???  
3D56: A5 FF        LDA  $FF
3D58: 00           BRK  
3D59: FF           ???  
3D5A: 00           BRK  
3D5B: FF           ???  
3D5C: 00           BRK  
3D5D: FF           ???  
3D5E: 00           BRK  
3D5F: FD 00 FF     SBC  $FF00,X
3D62: 00           BRK  
3D63: FF           ???  
3D64: 00           BRK  
3D65: FF           ???  
3D66: 00           BRK  
3D67: FF           ???  
3D68: 00           BRK  
3D69: FF           ???  
3D6A: 00           BRK  
3D6B: FF           ???  
3D6C: 00           BRK  
3D6D: FF           ???  
3D6E: 00           BRK  
3D6F: FF           ???  
3D70: 00           BRK  
3D71: FF           ???  
3D72: 00           BRK  
3D73: FF           ???  
3D74: 00           BRK  
3D75: FF           ???  
3D76: 00           BRK  
3D77: FF           ???  
3D78: 00           BRK  
3D79: FF           ???  
3D7A: 00           BRK  
3D7B: FF           ???  
3D7C: 00           BRK  
3D7D: FF           ???  
3D7E: 00           BRK  
3D7F: FF           ???  
3D80: 00           BRK  
3D81: FB           ???  
3D82: D9 FF 58     CMP  $58FF,Y
3D85: FF           ???  
3D86: 00           BRK  
3D87: FF           ???  
3D88: 00           BRK  
3D89: FF           ???  
3D8A: 00           BRK  
3D8B: FF           ???  
3D8C: 00           BRK  
3D8D: FF           ???  
3D8E: 00           BRK  
3D8F: FF           ???  
3D90: 00           BRK  
3D91: FF           ???  
3D92: 00           BRK  
3D93: FF           ???  
3D94: 00           BRK  
3D95: FF           ???  
3D96: 00           BRK  
3D97: FF           ???  
3D98: 00           BRK  
3D99: FF           ???  
3D9A: 00           BRK  
3D9B: FF           ???  
3D9C: 00           BRK  
3D9D: FF           ???  
3D9E: 00           BRK  
3D9F: FF           ???  
3DA0: 00           BRK  
3DA1: FF           ???  
3DA2: 00           BRK  
3DA3: FF           ???  
3DA4: 00           BRK  
3DA5: FF           ???  
3DA6: 00           BRK  
3DA7: FF           ???  
3DA8: 00           BRK  
3DA9: FF           ???  
3DAA: 00           BRK  
3DAB: FF           ???  
3DAC: 00           BRK  
3DAD: FF           ???  
3DAE: 00           BRK  
3DAF: FF           ???  
3DB0: 00           BRK  
3DB1: FF           ???  
3DB2: 00           BRK  
3DB3: FF           ???  
3DB4: 00           BRK  
3DB5: FF           ???  
3DB6: 00           BRK  
3DB7: FF           ???  
3DB8: 00           BRK  
3DB9: FF           ???  
3DBA: 00           BRK  
3DBB: FF           ???  
3DBC: 00           BRK  
3DBD: FF           ???  
3DBE: 00           BRK  
3DBF: FF           ???  
3DC0: 00           BRK  
3DC1: FF           ???  
3DC2: CF           ???  
3DC3: 04           ???  
3DC4: 58           CLI  
3DC5: 48           PHA  
3DC6: A7           ???  
3DC7: 58           CLI  
3DC8: A7           ???  
3DC9: 58           CLI  
3DCA: A7           ???  
3DCB: 58           CLI  
3DCC: A7           ???  
3DCD: 58           CLI  
3DCE: A7           ???  
3DCF: 58           CLI  
3DD0: A7           ???  
3DD1: 58           CLI  
3DD2: A7           ???  
3DD3: 58           CLI  
3DD4: FF           ???  
3DD5: 58           CLI  
3DD6: A7           ???  
3DD7: 58           CLI  
3DD8: A7           ???  
3DD9: 58           CLI  
3DDA: A7           ???  
3DDB: 58           CLI  
3DDC: A7           ???  
3DDD: 58           CLI  
3DDE: A7           ???  
3DDF: 58           CLI  
3DE0: FF           ???  
3DE1: 58           CLI  
3DE2: A7           ???  
3DE3: 58           CLI  
3DE4: A7           ???  
3DE5: 58           CLI  
3DE6: A7           ???  
3DE7: 58           CLI  
3DE8: A7           ???  
3DE9: 58           CLI  
3DEA: A7           ???  
3DEB: 58           CLI  
3DEC: A7           ???  
3DED: 58           CLI  
3DEE: A7           ???  
3DEF: 58           CLI  
3DF0: A7           ???  
3DF1: 58           CLI  
3DF2: A7           ???  
3DF3: 58           CLI  
3DF4: A7           ???  
3DF5: 58           CLI  
3DF6: A7           ???  
3DF7: 58           CLI  
3DF8: A7           ???  
3DF9: 58           CLI  
3DFA: A7           ???  
3DFB: 58           CLI  
3DFC: A7           ???  
3DFD: 58           CLI  
3DFE: A7           ???  
3DFF: DD FF 58     CMP  $58FF,X
3E02: 87           ???  
3E03: 58           CLI  
3E04: 6C 58 A7     JMP  ($A758)
3E07: 58           CLI  
3E08: A7           ???  
3E09: 58           CLI  
3E0A: A7           ???  
3E0B: 58           CLI  
3E0C: A7           ???  
3E0D: 58           CLI  
3E0E: A7           ???  
3E0F: 58           CLI  
3E10: A7           ???  
3E11: 58           CLI  
3E12: A7           ???  
3E13: 58           CLI  
3E14: A7           ???  
3E15: 58           CLI  
3E16: A7           ???  
3E17: 58           CLI  
3E18: A7           ???  
3E19: 58           CLI  
3E1A: A7           ???  
3E1B: 58           CLI  
3E1C: A7           ???  
3E1D: 58           CLI  
3E1E: A7           ???  
3E1F: 58           CLI  
3E20: A7           ???  
3E21: 58           CLI  
3E22: A7           ???  
3E23: 58           CLI  
3E24: A7           ???  
3E25: 58           CLI  
3E26: A7           ???  
3E27: 58           CLI  
3E28: A7           ???  
3E29: 58           CLI  
3E2A: A7           ???  
3E2B: 58           CLI  
3E2C: A7           ???  
3E2D: 58           CLI  
3E2E: A7           ???  
3E2F: 58           CLI  
3E30: A7           ???  
3E31: 58           CLI  
3E32: A7           ???  
3E33: 58           CLI  
3E34: A7           ???  
3E35: 58           CLI  
3E36: A7           ???  
3E37: 58           CLI  
3E38: A7           ???  
3E39: 58           CLI  
3E3A: A7           ???  
3E3B: 58           CLI  
3E3C: A7           ???  
3E3D: 58           CLI  
3E3E: A7           ???  
3E3F: 58           CLI  
3E40: FF           ???  
3E41: 58           CLI  
3E42: A7           ???  
3E43: 58           CLI  
3E44: A7           ???  
3E45: 00           BRK  
3E46: FF           ???  
3E47: 00           BRK  
3E48: FF           ???  
3E49: 00           BRK  
3E4A: FF           ???  
3E4B: 00           BRK  
3E4C: FF           ???  
3E4D: 00           BRK  
3E4E: FF           ???  
3E4F: 00           BRK  
3E50: FF           ???  
3E51: 00           BRK  
3E52: FF           ???  
3E53: 00           BRK  
3E54: FF           ???  
3E55: A5 FF        LDA  $FF
3E57: 00           BRK  
3E58: FF           ???  
3E59: 00           BRK  
3E5A: FF           ???  
3E5B: 00           BRK  
3E5C: FF           ???  
3E5D: 00           BRK  
3E5E: FD 00 FF     SBC  $FF00,X
3E61: 00           BRK  
3E62: FF           ???  
3E63: 00           BRK  
3E64: FF           ???  
3E65: 00           BRK  
3E66: FF           ???  
3E67: 00           BRK  
3E68: FF           ???  
3E69: 00           BRK  
3E6A: FF           ???  
3E6B: 00           BRK  
3E6C: FF           ???  
3E6D: 00           BRK  
3E6E: FF           ???  
3E6F: 00           BRK  
3E70: FF           ???  
3E71: 00           BRK  
3E72: FF           ???  
3E73: 00           BRK  
3E74: FF           ???  
3E75: 00           BRK  
3E76: FF           ???  
3E77: 00           BRK  
3E78: FF           ???  
3E79: 00           BRK  
3E7A: FF           ???  
3E7B: 00           BRK  
3E7C: FF           ???  
3E7D: 00           BRK  
3E7E: FF           ???  
3E7F: 00           BRK  
3E80: BB           ???  
3E81: D9 FF 58     CMP  $58FF,Y
3E84: FF           ???  
3E85: 00           BRK  
3E86: FF           ???  
3E87: 00           BRK  
3E88: FF           ???  
3E89: 00           BRK  
3E8A: FF           ???  
3E8B: 00           BRK  
3E8C: FF           ???  
3E8D: 00           BRK  
3E8E: FF           ???  
3E8F: 00           BRK  
3E90: FF           ???  
3E91: 00           BRK  
3E92: FF           ???  
3E93: 00           BRK  
3E94: FF           ???  
3E95: 00           BRK  
3E96: FF           ???  
3E97: 00           BRK  
3E98: FF           ???  
3E99: 00           BRK  
3E9A: FF           ???  
3E9B: 00           BRK  
3E9C: FF           ???  
3E9D: 00           BRK  
3E9E: FF           ???  
3E9F: 00           BRK  
3EA0: FF           ???  
3EA1: 00           BRK  
3EA2: FF           ???  
3EA3: 00           BRK  
3EA4: FF           ???  
3EA5: 00           BRK  
3EA6: FF           ???  
3EA7: 00           BRK  
3EA8: FF           ???  
3EA9: 00           BRK  
3EAA: FF           ???  
3EAB: 00           BRK  
3EAC: FF           ???  
3EAD: 00           BRK  
3EAE: FF           ???  
3EAF: 00           BRK  
3EB0: FF           ???  
3EB1: 00           BRK  
3EB2: FF           ???  
3EB3: 00           BRK  
3EB4: FF           ???  
3EB5: 00           BRK  
3EB6: FF           ???  
3EB7: 00           BRK  
3EB8: FF           ???  
3EB9: 00           BRK  
3EBA: FF           ???  
3EBB: 00           BRK  
3EBC: FF           ???  
3EBD: 00           BRK  
3EBE: FF           ???  
3EBF: 00           BRK  
3EC0: FF           ???  
3EC1: CF           ???  
3EC2: 05 58        ORA  $58
3EC4: A7           ???  
3EC5: 58           CLI  
3EC6: A7           ???  
3EC7: 58           CLI  
3EC8: A7           ???  
3EC9: 58           CLI  
3ECA: A7           ???  
3ECB: 58           CLI  
3ECC: A7           ???  
3ECD: 58           CLI  
3ECE: A7           ???  
3ECF: 58           CLI  
3ED0: A7           ???  
3ED1: 58           CLI  
3ED2: FF           ???  
3ED3: 58           CLI  
3ED4: A7           ???  
3ED5: 58           CLI  
3ED6: A7           ???  
3ED7: 58           CLI  
3ED8: A7           ???  
3ED9: 58           CLI  
3EDA: A7           ???  
3EDB: 58           CLI  
3EDC: A7           ???  
3EDD: 58           CLI  
3EDE: FF           ???  
3EDF: 58           CLI  
3EE0: A7           ???  
3EE1: 58           CLI  
3EE2: A7           ???  
3EE3: 58           CLI  
3EE4: A7           ???  
3EE5: 58           CLI  
3EE6: A7           ???  
3EE7: 58           CLI  
3EE8: A7           ???  
3EE9: 58           CLI  
3EEA: A7           ???  
3EEB: 58           CLI  
3EEC: A7           ???  
3EED: 58           CLI  
3EEE: A7           ???  
3EEF: 58           CLI  
3EF0: A7           ???  
3EF1: 58           CLI  
3EF2: A7           ???  
3EF3: 58           CLI  
3EF4: A7           ???  
3EF5: 58           CLI  
3EF6: A7           ???  
3EF7: 58           CLI  
3EF8: A7           ???  
3EF9: 58           CLI  
3EFA: A7           ???  
3EFB: 58           CLI  
3EFC: A7           ???  
3EFD: DE FF 58     DEC  $58FF,X
3F00: 87           ???  
3F01: 58           CLI  
3F02: 6C 58 A7     JMP  ($A758)
3F05: 58           CLI  
3F06: A7           ???  
3F07: 58           CLI  
3F08: A7           ???  
3F09: 58           CLI  
3F0A: A7           ???  
3F0B: 58           CLI  
3F0C: A7           ???  
3F0D: 58           CLI  
3F0E: A7           ???  
3F0F: 58           CLI  
3F10: A7           ???  
3F11: 58           CLI  
3F12: A7           ???  
3F13: 58           CLI  
3F14: A7           ???  
3F15: 58           CLI  
3F16: A7           ???  
3F17: 58           CLI  
3F18: A7           ???  
3F19: 58           CLI  
3F1A: A7           ???  
3F1B: 58           CLI  
3F1C: A7           ???  
3F1D: 58           CLI  
3F1E: A7           ???  
3F1F: 58           CLI  
3F20: A7           ???  
3F21: 58           CLI  
3F22: A7           ???  
3F23: 58           CLI  
3F24: A7           ???  
3F25: 58           CLI  
3F26: A7           ???  
3F27: 58           CLI  
3F28: A7           ???  
3F29: 58           CLI  
3F2A: A7           ???  
3F2B: 58           CLI  
3F2C: A7           ???  
3F2D: 58           CLI  
3F2E: A7           ???  
3F2F: 58           CLI  
3F30: A7           ???  
3F31: 58           CLI  
3F32: A7           ???  
3F33: 58           CLI  
3F34: A7           ???  
3F35: 58           CLI  
3F36: A7           ???  
3F37: 58           CLI  
3F38: A7           ???  
3F39: 58           CLI  
3F3A: A7           ???  
3F3B: 58           CLI  
3F3C: A7           ???  
3F3D: 58           CLI  
3F3E: FF           ???  
3F3F: 58           CLI  
3F40: A7           ???  
3F41: 58           CLI  
3F42: A7           ???  
3F43: 10 FF        BPL  $3F44
3F45: 00           BRK  
3F46: FF           ???  
3F47: 00           BRK  
3F48: FF           ???  
3F49: 00           BRK  
3F4A: FF           ???  
3F4B: 00           BRK  
3F4C: FF           ???  
3F4D: 00           BRK  
3F4E: FF           ???  
3F4F: 00           BRK  
3F50: FF           ???  
3F51: 00           BRK  
3F52: FF           ???  
3F53: A5 FF        LDA  $FF
3F55: 00           BRK  
3F56: FF           ???  
3F57: 00           BRK  
3F58: FF           ???  
3F59: 00           BRK  
3F5A: FF           ???  
3F5B: 00           BRK  
3F5C: FD 00 FF     SBC  $FF00,X
3F5F: 00           BRK  
3F60: FF           ???  
3F61: 00           BRK  
3F62: FF           ???  
3F63: 00           BRK  
3F64: FF           ???  
3F65: 00           BRK  
3F66: FF           ???  
3F67: 00           BRK  
3F68: FF           ???  
3F69: 00           BRK  
3F6A: FF           ???  
3F6B: 00           BRK  
3F6C: FF           ???  
3F6D: 00           BRK  
3F6E: FF           ???  
3F6F: 00           BRK  
3F70: FF           ???  
3F71: 00           BRK  
3F72: FF           ???  
3F73: 00           BRK  
3F74: FF           ???  
3F75: 00           BRK  
3F76: FF           ???  
3F77: 00           BRK  
3F78: FF           ???  
3F79: 00           BRK  
3F7A: FF           ???  
3F7B: 00           BRK  
3F7C: FF           ???  
3F7D: 00           BRK  
3F7E: BB           ???  
3F7F: D9 FF 58     CMP  $58FF,Y
3F82: FF           ???  
3F83: 00           BRK  
3F84: FF           ???  
3F85: 00           BRK  
3F86: FF           ???  
3F87: 00           BRK  
3F88: FF           ???  
3F89: 00           BRK  
3F8A: FF           ???  
3F8B: 00           BRK  
3F8C: FF           ???  
3F8D: 00           BRK  
3F8E: FF           ???  
3F8F: 00           BRK  
3F90: FF           ???  
3F91: 00           BRK  
3F92: FF           ???  
3F93: 00           BRK  
3F94: FF           ???  
3F95: 00           BRK  
3F96: FF           ???  
3F97: 00           BRK  
3F98: FF           ???  
3F99: 00           BRK  
3F9A: FF           ???  
3F9B: 00           BRK  
3F9C: FF           ???  
3F9D: 00           BRK  
3F9E: FF           ???  
3F9F: 00           BRK  
3FA0: FF           ???  
3FA1: 00           BRK  
3FA2: FF           ???  
3FA3: 00           BRK  
3FA4: FF           ???  
3FA5: 00           BRK  
3FA6: FF           ???  
3FA7: 00           BRK  
3FA8: FF           ???  
3FA9: 00           BRK  
3FAA: FF           ???  
3FAB: 00           BRK  
3FAC: FF           ???  
3FAD: 00           BRK  
3FAE: FF           ???  
3FAF: 00           BRK  
3FB0: FF           ???  
3FB1: 00           BRK  
3FB2: FF           ???  
3FB3: 00           BRK  
3FB4: FF           ???  
3FB5: 00           BRK  
3FB6: FF           ???  
3FB7: 00           BRK  
3FB8: FF           ???  
3FB9: 00           BRK  
3FBA: FF           ???  
3FBB: 00           BRK  
3FBC: FF           ???  
3FBD: 00           BRK  
3FBE: FF           ???  
3FBF: CF           ???  
3FC0: 05 58        ORA  $58
3FC2: A7           ???  
3FC3: 58           CLI  
3FC4: A7           ???  
3FC5: 58           CLI  
3FC6: A7           ???  
3FC7: 58           CLI  
3FC8: A7           ???  
3FC9: 58           CLI  
3FCA: A7           ???  
3FCB: 58           CLI  
3FCC: A7           ???  
3FCD: 58           CLI  
3FCE: A7           ???  
3FCF: 58           CLI  
3FD0: FF           ???  
3FD1: 58           CLI  
3FD2: A7           ???  
3FD3: 58           CLI  
3FD4: A7           ???  
3FD5: 58           CLI  
3FD6: A7           ???  
3FD7: 58           CLI  
3FD8: A7           ???  
3FD9: 58           CLI  
3FDA: A7           ???  
3FDB: 58           CLI  
3FDC: FF           ???  
3FDD: 58           CLI  
3FDE: A7           ???  
3FDF: 58           CLI  
3FE0: A7           ???  
3FE1: 58           CLI  
3FE2: A7           ???  
3FE3: 58           CLI  
3FE4: A7           ???  
3FE5: 58           CLI  
3FE6: A7           ???  
3FE7: 58           CLI  
3FE8: A7           ???  
3FE9: 58           CLI  
3FEA: A7           ???  
3FEB: 58           CLI  
3FEC: A7           ???  
3FED: 58           CLI  
3FEE: A7           ???  
3FEF: 58           CLI  
3FF0: A7           ???  
3FF1: 58           CLI  
3FF2: A7           ???  
3FF3: 58           CLI  
3FF4: A7           ???  
3FF5: 58           CLI  
3FF6: A7           ???  
3FF7: 58           CLI  
3FF8: A7           ???  
3FF9: 58           CLI  
3FFA: A7           ???  
3FFB: 78           SEI  
3FFC: FF           ???  
3FFD: 50 A7        BVC  $3FA6
3FFF: 58           CLI  
4000: 6C 58 A7     JMP  ($A758)
4003: 58           CLI  
4004: A7           ???  
4005: 58           CLI  
4006: A7           ???  
4007: 58           CLI  
4008: A7           ???  
4009: 58           CLI  
400A: A7           ???  
400B: 58           CLI  
400C: A7           ???  
400D: 58           CLI  
400E: A7           ???  
400F: 58           CLI  
4010: A7           ???  
4011: 58           CLI  
4012: A7           ???  
4013: 58           CLI  
4014: A7           ???  
4015: 58           CLI  
4016: A7           ???  
4017: 58           CLI  
4018: A7           ???  
4019: 58           CLI  
401A: A7           ???  
401B: 58           CLI  
401C: A7           ???  
401D: 58           CLI  
401E: A7           ???  
401F: 58           CLI  
4020: A7           ???  
4021: 58           CLI  
4022: A7           ???  
4023: 58           CLI  
4024: A7           ???  
4025: 58           CLI  
4026: A7           ???  
4027: 58           CLI  
4028: A7           ???  
4029: 58           CLI  
402A: A7           ???  
402B: 58           CLI  
402C: A7           ???  
402D: 58           CLI  
402E: A7           ???  
402F: 58           CLI  
4030: A7           ???  
4031: 58           CLI  
4032: A7           ???  
4033: 58           CLI  
4034: A7           ???  
4035: 58           CLI  
4036: A7           ???  
4037: 58           CLI  
4038: A7           ???  
4039: 58           CLI  
403A: A7           ???  
403B: 58           CLI  
403C: FF           ???  
403D: 50 A7        BVC  $3FE6
403F: 58           CLI  
4040: A7           ???  
4041: 10 FF        BPL  $4042
4043: 00           BRK  
4044: FF           ???  
4045: 00           BRK  
4046: FF           ???  
4047: 00           BRK  
4048: FF           ???  
4049: 00           BRK  
404A: FF           ???  
404B: 00           BRK  
404C: FF           ???  
404D: 00           BRK  
404E: FF           ???  
404F: 00           BRK  
4050: FF           ???  
4051: A5 FF        LDA  $FF
4053: 00           BRK  
4054: FF           ???  
4055: 00           BRK  
4056: FF           ???  
4057: 00           BRK  
4058: FF           ???  
4059: 00           BRK  
405A: F9 00 FF     SBC  $FF00,Y
405D: 00           BRK  
405E: FF           ???  
405F: 00           BRK  
4060: FF           ???  
4061: 00           BRK  
4062: FF           ???  
4063: 00           BRK  
4064: FF           ???  
4065: 00           BRK  
4066: FF           ???  
4067: 00           BRK  
4068: FF           ???  
4069: 00           BRK  
406A: FF           ???  
406B: 00           BRK  
406C: FF           ???  
406D: 00           BRK  
406E: FF           ???  
406F: 00           BRK  
4070: FF           ???  
4071: 00           BRK  
4072: FF           ???  
4073: 00           BRK  
4074: FF           ???  
4075: 00           BRK  
4076: FF           ???  
4077: 00           BRK  
4078: FF           ???  
4079: 00           BRK  
407A: FF           ???  
407B: 00           BRK  
407C: FB           ???  
407D: D9 FF 58     CMP  $58FF,Y
4080: FF           ???  
4081: 00           BRK  
4082: FF           ???  
4083: 00           BRK  
4084: FF           ???  
4085: 00           BRK  
4086: FF           ???  
4087: 00           BRK  
4088: FF           ???  
4089: 00           BRK  
408A: FF           ???  
408B: 00           BRK  
408C: FF           ???  
408D: 00           BRK  
408E: FF           ???  
408F: 00           BRK  
4090: FF           ???  
4091: 00           BRK  
4092: FF           ???  
4093: 00           BRK  
4094: FF           ???  
4095: 00           BRK  
4096: FF           ???  
4097: 00           BRK  
4098: FF           ???  
4099: 00           BRK  
409A: FF           ???  
409B: 00           BRK  
409C: FF           ???  
409D: 00           BRK  
409E: FF           ???  
409F: 00           BRK  
40A0: FF           ???  
40A1: 00           BRK  
40A2: FF           ???  
40A3: 00           BRK  
40A4: FF           ???  
40A5: 00           BRK  
40A6: FF           ???  
40A7: 00           BRK  
40A8: FF           ???  
40A9: 00           BRK  
40AA: FF           ???  
40AB: 00           BRK  
40AC: FF           ???  
40AD: 00           BRK  
40AE: FF           ???  
40AF: 00           BRK  
40B0: FF           ???  
40B1: 00           BRK  
40B2: FF           ???  
40B3: 00           BRK  
40B4: FF           ???  
40B5: 00           BRK  
40B6: FF           ???  
40B7: 00           BRK  
40B8: FF           ???  
40B9: 00           BRK  
40BA: FF           ???  
40BB: 00           BRK  
40BC: FF           ???  
40BD: CF           ???  
40BE: 04           ???  
40BF: 58           CLI  
40C0: BF           ???  
40C1: 42           ???  
40C2: 0F           ???  
40C3: 00           BRK  
40C4: 00           BRK  
40C5: 3F           ???  
40C6: 00           BRK  
40C7: 00           BRK  
40C8: FF           ???  
40C9: 00           BRK  
40CA: 00           BRK  
40CB: FF           ???  
40CC: 00           BRK  
40CD: 00           BRK  
40CE: F7           ???  
40CF: 00           BRK  
40D0: 00           BRK  
40D1: F5 00        SBC  $00,X
40D3: 00           BRK  
40D4: F5 00        SBC  $00,X
40D6: 00           BRK  
40D7: 35 00        AND  $00,X
40D9: 00           BRK  
40DA: 36 00        ROL  $00,X
40DC: 00           BRK  
40DD: D6 00        DEC  $00,X
40DF: 03           ???  
40E0: 56 00        LSR  $00,X
40E2: 0D 56 00     ORA  $0056
40E5: 35 5A        AND  $5A,X
40E7: 00           BRK  
40E8: 35 FA        AND  $FA,X
40EA: 00           BRK  
40EB: 35 FA        AND  $FA,X
40ED: 00           BRK  
40EE: 35 FA        AND  $FA,X
40F0: 00           BRK  
40F1: 35 FA        AND  $FA,X
40F3: 00           BRK  
40F4: 0D EA 00     ORA  $00EA
40F7: 0D 6A 00     ORA  $006A
40FA: 01 5A        ORA  ($5A,X)
40FC: 00           BRK  
40FD: 03           ???  
40FE: 5F           ???  
40FF: 00           BRK  
4100: F0 00        BEQ  $4102
4102: 00           BRK  
4103: FC           ???  
4104: 00           BRK  
4105: 00           BRK  
4106: 5C           ???  
4107: 00           BRK  
4108: 00           BRK  
4109: 7C           ???  
410A: 00           BRK  
410B: 00           BRK  
410C: 57           ???  
410D: 00           BRK  
410E: 00           BRK  
410F: 75 00        ADC  $00,X
4111: 00           BRK  
4112: 7F           ???  
4113: 00           BRK  
4114: 00           BRK  
4115: 5C           ???  
4116: 00           BRK  
4117: 00           BRK  
4118: B0 00        BCS  $411A
411A: 00           BRK  
411B: B0 C0        BCS  $40DD
411D: 00           BRK  
411E: AC 70 00     LDY  $0070
4121: AF           ???  
4122: 50 00        BVC  $4124
4124: AF           ???  
4125: 70 00        BVS  $4127
4127: AD 70 00     LDA  $0070
412A: AD 70 00     LDA  $0070
412D: B5 C0        LDA  $C0,X
412F: 00           BRK  
4130: A7           ???  
4131: 00           BRK  
4132: 00           BRK  
4133: 97           ???  
4134: 00           BRK  
4135: 00           BRK  
4136: 9C           ???  
4137: 00           BRK  
4138: 00           BRK  
4139: B0 00        BCS  $413B
413B: 00           BRK  
413C: F0 BF        BEQ  $40FD
413E: 05 0F        ORA  $0F
4140: 00           BRK  
4141: 00           BRK  
4142: 3F           ???  
4143: 00           BRK  
4144: 00           BRK  
4145: FF           ???  
4146: 00           BRK  
4147: 00           BRK  
4148: FF           ???  
4149: 00           BRK  
414A: 00           BRK  
414B: F7           ???  
414C: 00           BRK  
414D: 00           BRK  
414E: F5 00        SBC  $00,X
4150: 00           BRK  
4151: F5 00        SBC  $00,X
4153: 00           BRK  
4154: 35 00        AND  $00,X
4156: 00           BRK  
4157: 36 00        ROL  $00,X
4159: 00           BRK  
415A: 35 00        AND  $00,X
415C: 00           BRK  
415D: D5 00        CMP  $00,X
415F: 00           BRK  
4160: D6 00        DEC  $00,X
4162: 03           ???  
4163: 56 00        LSR  $00,X
4165: 03           ???  
4166: 56 00        LSR  $00,X
4168: 0D 5A 00     ORA  $005A
416B: 0D 7A 00     ORA  $007A
416E: 0D 6A 00     ORA  $006A
4171: 0D 5A 00     ORA  $005A
4174: 03           ???  
4175: 56 00        LSR  $00,X
4177: 03           ???  
4178: 95 00        STA  $00,X
417A: 00           BRK  
417B: F5 00        SBC  $00,X
417D: F0 00        BEQ  $417F
417F: 00           BRK  
4180: FC           ???  
4181: 00           BRK  
4182: 00           BRK  
4183: 5C           ???  
4184: 00           BRK  
4185: 00           BRK  
4186: 7C           ???  
4187: 00           BRK  
4188: 00           BRK  
4189: 57           ???  
418A: 00           BRK  
418B: 00           BRK  
418C: 75 00        ADC  $00,X
418E: 00           BRK  
418F: 7F           ???  
4190: 00           BRK  
4191: 00           BRK  
4192: 5C           ???  
4193: 00           BRK  
4194: 00           BRK  
4195: B0 00        BCS  $4197
4197: 00           BRK  
4198: B0 00        BCS  $419A
419A: 00           BRK  
419B: AC 00 00     LDY  $0000
419E: AC F0 00     LDY  $00F0
41A1: AF           ???  
41A2: 5C           ???  
41A3: 00           BRK  
41A4: AF           ???  
41A5: 5C           ???  
41A6: 00           BRK  
41A7: AD 5C 00     LDA  $005C
41AA: B5 70        LDA  $70,X
41AC: 00           BRK  
41AD: A5 C0        LDA  $C0
41AF: 00           BRK  
41B0: 97           ???  
41B1: 00           BRK  
41B2: 00           BRK  
41B3: 9C           ???  
41B4: 00           BRK  
41B5: 00           BRK  
41B6: B0 00        BCS  $41B8
41B8: 00           BRK  
41B9: F0 BF        BEQ  $417A
41BB: 05 0F        ORA  $0F
41BD: 00           BRK  
41BE: 00           BRK  
41BF: 3F           ???  
41C0: 00           BRK  
41C1: 00           BRK  
41C2: FF           ???  
41C3: 00           BRK  
41C4: 00           BRK  
41C5: FF           ???  
41C6: 00           BRK  
41C7: 00           BRK  
41C8: F7           ???  
41C9: 00           BRK  
41CA: 00           BRK  
41CB: F5 00        SBC  $00,X
41CD: 00           BRK  
41CE: F5 00        SBC  $00,X
41D0: 00           BRK  
41D1: 35 00        AND  $00,X
41D3: 00           BRK  
41D4: 36 00        ROL  $00,X
41D6: 00           BRK  
41D7: 35 00        AND  $00,X
41D9: 00           BRK  
41DA: 35 00        AND  $00,X
41DC: 00           BRK  
41DD: D5 00        CMP  $00,X
41DF: 00           BRK  
41E0: D5 00        CMP  $00,X
41E2: 00           BRK  
41E3: D6 00        DEC  $00,X
41E5: 03           ???  
41E6: 56 00        LSR  $00,X
41E8: 03           ???  
41E9: 56 00        LSR  $00,X
41EB: 03           ???  
41EC: 5A           ???  
41ED: 00           BRK  
41EE: 03           ???  
41EF: 56 00        LSR  $00,X
41F1: 03           ???  
41F2: 55 00        EOR  $00,X
41F4: 00           BRK  
41F5: D5 00        CMP  $00,X
41F7: 00           BRK  
41F8: FD 00 F0     SBC  $F000,X
41FB: 00           BRK  
41FC: 00           BRK  
41FD: FC           ???  
41FE: 00           BRK  
41FF: 00           BRK  
4200: 5C           ???  
4201: 00           BRK  
4202: 00           BRK  
4203: 7C           ???  
4204: 00           BRK  
4205: 00           BRK  
4206: 57           ???  
4207: 00           BRK  
4208: 00           BRK  
4209: 75 00        ADC  $00,X
420B: 00           BRK  
420C: 7F           ???  
420D: 00           BRK  
420E: 00           BRK  
420F: 5C           ???  
4210: 00           BRK  
4211: 00           BRK  
4212: B0 00        BCS  $4214
4214: 00           BRK  
4215: B0 00        BCS  $4217
4217: 00           BRK  
4218: AC 00 00     LDY  $0000
421B: AC 00 00     LDY  $0000
421E: AC 00 00     LDY  $0000
4221: AC 00 00     LDY  $0000
4224: AC 00 00     LDY  $0000
4227: B0 00        BCS  $4229
4229: 00           BRK  
422A: B0 00        BCS  $422C
422C: 00           BRK  
422D: CF           ???  
422E: 01 BF        ORA  ($BF,X)
4230: 00           BRK  
4231: 00           BRK  
4232: A5 C0        LDA  $C0
4234: 00           BRK  
4235: 55 C0        EOR  $C0,X
4237: 00           BRK  
4238: 5F           ???  
4239: BF           ???  
423A: 05 0F        ORA  $0F
423C: 00           BRK  
423D: 00           BRK  
423E: 3F           ???  
423F: 00           BRK  
4240: 00           BRK  
4241: FF           ???  
4242: 00           BRK  
4243: 00           BRK  
4244: FF           ???  
4245: 00           BRK  
4246: 00           BRK  
4247: F7           ???  
4248: 00           BRK  
4249: 00           BRK  
424A: F5 00        SBC  $00,X
424C: 00           BRK  
424D: F5 00        SBC  $00,X
424F: 00           BRK  
4250: 35 00        AND  $00,X
4252: 00           BRK  
4253: 0E 00 00     ASL  $0000
4256: 35 00        AND  $00,X
4258: 00           BRK  
4259: 35 00        AND  $00,X
425B: 00           BRK  
425C: 35 00        AND  $00,X
425E: 00           BRK  
425F: E5 00        SBC  $00
4261: 00           BRK  
4262: E5 00        SBC  $00
4264: 00           BRK  
4265: E5 00        SBC  $00
4267: 00           BRK  
4268: E5 00        SBC  $00
426A: 00           BRK  
426B: E5 00        SBC  $00
426D: 00           BRK  
426E: E9 00        SBC  #$00
4270: 00           BRK  
4271: E9 00        SBC  #$00
4273: 00           BRK  
4274: 39 00 00     AND  $0000,Y
4277: 3F           ???  
4278: 00           BRK  
4279: F0 00        BEQ  $427B
427B: 00           BRK  
427C: FC           ???  
427D: 00           BRK  
427E: 00           BRK  
427F: 5C           ???  
4280: 00           BRK  
4281: 00           BRK  
4282: 7C           ???  
4283: 00           BRK  
4284: 00           BRK  
4285: 57           ???  
4286: 00           BRK  
4287: 00           BRK  
4288: 75 00        ADC  $00,X
428A: 00           BRK  
428B: 7F           ???  
428C: 00           BRK  
428D: 00           BRK  
428E: 5C           ???  
428F: 00           BRK  
4290: 00           BRK  
4291: B0 00        BCS  $4293
4293: 00           BRK  
4294: B0 00        BCS  $4296
4296: 00           BRK  
4297: AC 00 00     LDY  $0000
429A: AC 00 00     LDY  $0000
429D: AC 00 00     LDY  $0000
42A0: AC 00 00     LDY  $0000
42A3: 6F           ???  
42A4: C0 00        CPY  #$00
42A6: 6D C0 00     ADC  $00C0
42A9: 65 C0        ADC  $C0
42AB: 00           BRK  
42AC: 55 C0        EOR  $C0,X
42AE: 00           BRK  
42AF: 57           ???  
42B0: 00           BRK  
42B1: 00           BRK  
42B2: 7C           ???  
42B3: 00           BRK  
42B4: 00           BRK  
42B5: F0 BF        BEQ  $4276
42B7: 05 03        ORA  $03
42B9: 00           BRK  
42BA: 00           BRK  
42BB: 0F           ???  
42BC: 00           BRK  
42BD: 00           BRK  
42BE: 3F           ???  
42BF: 00           BRK  
42C0: 00           BRK  
42C1: 3F           ???  
42C2: 00           BRK  
42C3: 00           BRK  
42C4: 3D 00 00     AND  $0000,X
42C7: 3D 00 00     AND  $0000,X
42CA: 3D 00 00     AND  $0000,X
42CD: 0D 00 00     ORA  $0000
42D0: 0E 00 00     ASL  $0000
42D3: 39 00 00     AND  $0000,Y
42D6: E9 00        SBC  #$00
42D8: 03           ???  
42D9: 69 00        ADC  #$00
42DB: 03           ???  
42DC: 69 00        ADC  #$00
42DE: 0D 69 00     ORA  $0069
42E1: 0D 6A 00     ORA  $006A
42E4: 35 6A        AND  $6A,X
42E6: 00           BRK  
42E7: 35 EA        AND  $EA,X
42E9: 00           BRK  
42EA: 0D EA 00     ORA  $00EA
42ED: 03           ???  
42EE: EA           NOP  
42EF: 00           BRK  
42F0: 00           BRK  
42F1: EA           NOP  
42F2: 00           BRK  
42F3: 00           BRK  
42F4: FF           ???  
42F5: 00           BRK  
42F6: FC           ???  
42F7: 00           BRK  
42F8: 00           BRK  
42F9: FF           ???  
42FA: 00           BRK  
42FB: 00           BRK  
42FC: D7           ???  
42FD: 00           BRK  
42FE: 00           BRK  
42FF: DF           ???  
4300: 00           BRK  
4301: 00           BRK  
4302: D5 C0        CMP  $C0,X
4304: 00           BRK  
4305: 5D 40 00     EOR  $0040,X
4308: 5F           ???  
4309: C0 00        CPY  #$00
430B: 57           ???  
430C: 00           BRK  
430D: 00           BRK  
430E: B0 00        BCS  $4310
4310: 00           BRK  
4311: 6C 00 00     JMP  ($0000)
4314: 6C 00 00     JMP  ($0000)
4317: 5C           ???  
4318: F0 00        BEQ  $431A
431A: 5F           ???  
431B: 5C           ???  
431C: 00           BRK  
431D: 5F           ???  
431E: 5C           ???  
431F: 00           BRK  
4320: 5D 5C 00     EOR  $005C,X
4323: 55 70        EOR  $70,X
4325: 00           BRK  
4326: 55 C0        EOR  $C0,X
4328: 00           BRK  
4329: 57           ???  
432A: 00           BRK  
432B: 00           BRK  
432C: 5C           ???  
432D: 00           BRK  
432E: 00           BRK  
432F: B0 00        BCS  $4331
4331: 00           BRK  
4332: F0 BF        BEQ  $42F3
4334: 05 03        ORA  $03
4336: 00           BRK  
4337: 00           BRK  
4338: 0F           ???  
4339: 00           BRK  
433A: 00           BRK  
433B: 3F           ???  
433C: 00           BRK  
433D: 00           BRK  
433E: 3F           ???  
433F: 00           BRK  
4340: 00           BRK  
4341: 3D 00 00     AND  $0000,X
4344: 3D 00 00     AND  $0000,X
4347: 3D 00 00     AND  $0000,X
434A: 0D 00 00     ORA  $0000
434D: 3A           ???  
434E: 00           BRK  
434F: 00           BRK  
4350: E9 00        SBC  #$00
4352: 03           ???  
4353: 69 00        ADC  #$00
4355: 03           ???  
4356: 69 00        ADC  #$00
4358: 0D 6A 00     ORA  $006A
435B: 0D 6A 00     ORA  $006A
435E: 35 EA        AND  $EA,X
4360: 00           BRK  
4361: 35 EA        AND  $EA,X
4363: 00           BRK  
4364: 0D EA 00     ORA  $00EA
4367: 0D 6A 00     ORA  $006A
436A: 03           ???  
436B: AA           TAX  
436C: 00           BRK  
436D: 00           BRK  
436E: AA           TAX  
436F: 00           BRK  
4370: 00           BRK  
4371: FF           ???  
4372: 00           BRK  
4373: FC           ???  
4374: 00           BRK  
4375: 00           BRK  
4376: FF           ???  
4377: 00           BRK  
4378: 00           BRK  
4379: D7           ???  
437A: 00           BRK  
437B: 00           BRK  
437C: DF           ???  
437D: 00           BRK  
437E: 00           BRK  
437F: D5 C0        CMP  $C0,X
4381: 00           BRK  
4382: 5D 40 00     EOR  $0040,X
4385: 5F           ???  
4386: C0 00        CPY  #$00
4388: 57           ???  
4389: 00           BRK  
438A: 00           BRK  
438B: B0 C0        BCS  $434D
438D: 00           BRK  
438E: 6F           ???  
438F: 70 00        BVS  $4391
4391: 6D 70 00     ADC  $0070
4394: 5D 70 00     EOR  $0070,X
4397: 5D C0 00     EOR  $00C0,X
439A: 5D C0 00     EOR  $00C0,X
439D: 5D C0 00     EOR  $00C0,X
43A0: 55 00        EOR  $00,X
43A2: 00           BRK  
43A3: 97           ???  
43A4: 00           BRK  
43A5: 00           BRK  
43A6: BC 00 00     LDY  $0000,X
43A9: B0 00        BCS  $43AB
43AB: 00           BRK  
43AC: B0 00        BCS  $43AE
43AE: 00           BRK  
43AF: F0 BF        BEQ  $4370
43B1: 03           ???  
43B2: 30 03        BMI  $43B7
43B4: AE FC 03     LDX  $03FC
43B7: AF           ???  
43B8: EC 03 AB     CPX  $AB03
43BB: E7           ???  
43BC: 0D 6B E5     ORA  $E56B
43BF: CD 5B ED     CMP  $ED5B
43C2: CD 5C CD     CMP  $CD5C
43C5: 75 70        ADC  $70,X
43C7: 03           ???  
43C8: 55 C0        EOR  $C0,X
43CA: 03           ???  
43CB: 55 00        EOR  $00,X
43CD: 03           ???  
43CE: 57           ???  
43CF: 00           BRK  
43D0: 00           BRK  
43D1: DC           ???  
43D2: 00           BRK  
43D3: 00           BRK  
43D4: 30 BF        BMI  $4395
43D6: 1D AC 00     ORA  $00AC,X
43D9: 00           BRK  
43DA: A7           ???  
43DB: C0 00        CPY  #$00
43DD: 95 70        STA  $70,X
43DF: 00           BRK  
43E0: 95 70        STA  $70,X
43E2: 00           BRK  
43E3: 55 5C        EOR  $5C,X
43E5: 00           BRK  
43E6: F5 5C        SBC  $5C,X
43E8: 00           BRK  
43E9: 0F           ???  
43EA: 57           ???  
43EB: 00           BRK  
43EC: 00           BRK  
43ED: D7           ???  
43EE: 00           BRK  
43EF: 00           BRK  
43F0: D5 0F        CMP  $0F,X
43F2: 00           BRK  
43F3: 35 FB        AND  $FB,X
43F5: 00           BRK  
43F6: 35 6B        AND  $6B,X
43F8: 00           BRK  
43F9: 0E AC 00     ASL  $00AC
43FC: 0E B0 00     ASL  $00B0
43FF: 03           ???  
4400: C0 BF        CPY  #$BF
4402: 18           CLC  
4403: EB           ???  
4404: 00           BRK  
4405: 00           BRK  
4406: EB           ???  
4407: 00           BRK  
4408: 00           BRK  
4409: EB           ???  
440A: 03           ???  
440B: F3           ???  
440C: 6A           ROR  
440D: 0E B3 5A     ASL  $5AB3
4410: 3A           ???  
4411: B3           ???  
4412: 57           ???  
4413: 3F           ???  
4414: 5F           ???  
4415: 57           ???  
4416: 00           BRK  
4417: 5F           ???  
4418: 57           ???  
4419: 00           BRK  
441A: 57           ???  
441B: 5C           ???  
441C: 00           BRK  
441D: D5 5C        CMP  $5C,X
441F: 00           BRK  
4420: 35 70        AND  $70,X
4422: 00           BRK  
4423: 35 70        AND  $70,X
4425: 00           BRK  
4426: 0D C0 00     ORA  $00C0
4429: 03           ???  
442A: BF           ???  
442B: 17           ???  
442C: B0 00        BCS  $442E
442E: 00           BRK  
442F: AC 00 00     LDY  $0000
4432: 97           ???  
4433: 00           BRK  
4434: 00           BRK  
4435: 95 C0        STA  $C0,X
4437: 00           BRK  
4438: D5 70        CMP  $70,X
443A: 00           BRK  
443B: D5 70        CMP  $70,X
443D: 00           BRK  
443E: 35 5C        AND  $5C,X
4440: 00           BRK  
4441: 0D 5C 00     ORA  $005C
4444: 03           ???  
4445: 5C           ???  
4446: 00           BRK  
4447: 03           ???  
4448: 5C           ???  
4449: 00           BRK  
444A: 03           ???  
444B: 5C           ???  
444C: 00           BRK  
444D: 00           BRK  
444E: D7           ???  
444F: F0 00        BEQ  $4451
4451: D7           ???  
4452: B0 00        BCS  $4454
4454: DA           ???  
4455: C0 00        CPY  #$00
4457: EB           ???  
4458: 00           BRK  
4459: 00           BRK  
445A: 3C           ???  
445B: BF           ???  
445C: 12           ???  
445D: EC EB 03     CPX  $03EB
4460: AC EB 0E     LDY  $0EEB
4463: 97           ???  
4464: EB           ???  
4465: 0F           ???  
4466: D5 AA        CMP  $AA,X
4468: 00           BRK  
4469: 35 A9        AND  $A9,X
446B: 00           BRK  
446C: 35 55        AND  $55,X
446E: 00           BRK  
446F: 35 55        AND  $55,X
4471: 00           BRK  
4472: 0D 55 00     ORA  $0055
4475: 0D 5F 00     ORA  $005F
4478: 0D 73 00     ORA  $0073
447B: 03           ???  
447C: 70 00        BVS  $447E
447E: 03           ???  
447F: C0 00        CPY  #$00
4481: 00           BRK  
4482: 03           ???  
4483: 00           BRK  
4484: 00           BRK  
4485: 03           ???  
4486: 00           BRK  
4487: 00           BRK  
4488: 03           ???  
4489: 00           BRK  
448A: 00           BRK  
448B: 03           ???  
448C: 00           BRK  
448D: 00           BRK  
448E: 03           ???  
448F: BF           ???  
4490: 0D B0 00     ORA  $00B0
4493: 00           BRK  
4494: B0 00        BCS  $4496
4496: 00           BRK  
4497: B0 00        BCS  $4499
4499: 00           BRK  
449A: B0 00        BCS  $449C
449C: 00           BRK  
449D: 5C           ???  
449E: 00           BRK  
449F: 00           BRK  
44A0: 5C           ???  
44A1: 00           BRK  
44A2: 00           BRK  
44A3: 5C           ???  
44A4: 00           BRK  
44A5: 00           BRK  
44A6: 5C           ???  
44A7: 00           BRK  
44A8: 00           BRK  
44A9: 57           ???  
44AA: 00           BRK  
44AB: 00           BRK  
44AC: 57           ???  
44AD: 00           BRK  
44AE: 00           BRK  
44AF: 57           ???  
44B0: 00           BRK  
44B1: 00           BRK  
44B2: D7           ???  
44B3: 00           BRK  
44B4: 00           BRK  
44B5: 57           ???  
44B6: 00           BRK  
44B7: 00           BRK  
44B8: 57           ???  
44B9: 00           BRK  
44BA: 00           BRK  
44BB: 5C           ???  
44BC: 00           BRK  
44BD: 00           BRK  
44BE: 5C           ???  
44BF: 00           BRK  
44C0: 00           BRK  
44C1: 5F           ???  
44C2: 00           BRK  
44C3: 00           BRK  
44C4: EA           NOP  
44C5: C0 00        CPY  #$00
44C7: EA           NOP  
44C8: C0 BF        CPY  #$BF
44CA: 0A           ASL  
44CB: EB           ???  
44CC: 00           BRK  
44CD: 00           BRK  
44CE: EB           ???  
44CF: 00           BRK  
44D0: 00           BRK  
44D1: EB           ???  
44D2: 00           BRK  
44D3: 00           BRK  
44D4: EA           NOP  
44D5: 00           BRK  
44D6: 0C           ???  
44D7: E9 00        SBC  #$00
44D9: 3B           ???  
44DA: 75 00        ADC  $00,X
44DC: 39 5D 00     AND  $005D,Y
44DF: 39 55 00     AND  $0055,Y
44E2: 3B           ???  
44E3: 55 00        EOR  $00,X
44E5: 38           SEC  
44E6: D5 00        CMP  $00,X
44E8: 38           SEC  
44E9: 3F           ???  
44EA: 00           BRK  
44EB: 30 03        BMI  $44F0
44ED: 00           BRK  
44EE: 00           BRK  
44EF: 0D 00 00     ORA  $0000
44F2: 0D 00 00     ORA  $0000
44F5: 05 00        ORA  $00
44F7: 00           BRK  
44F8: 35 00        AND  $00,X
44FA: 00           BRK  
44FB: 35 00        AND  $00,X
44FD: 00           BRK  
44FE: 3A           ???  
44FF: 00           BRK  
4500: 00           BRK  
4501: 3A           ???  
4502: BF           ???  
4503: 07           ???  
4504: B0 00        BCS  $4506
4506: 00           BRK  
4507: B0 00        BCS  $4509
4509: 00           BRK  
450A: A0 00        LDY  #$00
450C: 00           BRK  
450D: 9C           ???  
450E: 00           BRK  
450F: 00           BRK  
4510: 5C           ???  
4511: 00           BRK  
4512: 00           BRK  
4513: 5C           ???  
4514: 00           BRK  
4515: 00           BRK  
4516: 57           ???  
4517: 00           BRK  
4518: 00           BRK  
4519: 57           ???  
451A: 00           BRK  
451B: 00           BRK  
451C: 57           ???  
451D: 00           BRK  
451E: 00           BRK  
451F: 57           ???  
4520: 00           BRK  
4521: 00           BRK  
4522: 5C           ???  
4523: 00           BRK  
4524: 00           BRK  
4525: 5C           ???  
4526: 00           BRK  
4527: 00           BRK  
4528: 5C           ???  
4529: 00           BRK  
452A: 00           BRK  
452B: 70 00        BVS  $452D
452D: 00           BRK  
452E: 70 00        BVS  $4530
4530: 00           BRK  
4531: C0 00        CPY  #$00
4533: 00           BRK  
4534: C0 00        CPY  #$00
4536: 00           BRK  
4537: BC 00 00     LDY  $0000,X
453A: AC BF 0B     LDY  $0BBF
453D: EB           ???  
453E: 00           BRK  
453F: 00           BRK  
4540: EB           ???  
4541: 00           BRK  
4542: 00           BRK  
4543: EB           ???  
4544: 00           BRK  
4545: 00           BRK  
4546: EA           NOP  
4547: 00           BRK  
4548: 00           BRK  
4549: D5 00        CMP  $00,X
454B: 00           BRK  
454C: D5 00        CMP  $00,X
454E: 00           BRK  
454F: D5 00        CMP  $00,X
4551: 00           BRK  
4552: D5 00        CMP  $00,X
4554: 00           BRK  
4555: 35 00        AND  $00,X
4557: 00           BRK  
4558: 39 00 00     AND  $0000,Y
455B: EA           NOP  
455C: 00           BRK  
455D: 00           BRK  
455E: D6 00        DEC  $00,X
4560: 00           BRK  
4561: D7           ???  
4562: 00           BRK  
4563: 03           ???  
4564: 5C           ???  
4565: 00           BRK  
4566: 03           ???  
4567: 5C           ???  
4568: 00           BRK  
4569: 03           ???  
456A: 70 00        BVS  $456C
456C: 0C           ???  
456D: 70 00        BVS  $456F
456F: 0E AC 00     ASL  $00AC
4572: 0E AB BF     ASL  $BFAB
4575: 07           ???  
4576: B0 00        BCS  $4578
4578: 00           BRK  
4579: B0 00        BCS  $457B
457B: 00           BRK  
457C: 9C           ???  
457D: 00           BRK  
457E: 00           BRK  
457F: 9C           ???  
4580: 00           BRK  
4581: 00           BRK  
4582: 57           ???  
4583: 00           BRK  
4584: 00           BRK  
4585: 57           ???  
4586: 00           BRK  
4587: 00           BRK  
4588: 55 C0        EOR  $C0,X
458A: 00           BRK  
458B: 55 C0        EOR  $C0,X
458D: 00           BRK  
458E: 57           ???  
458F: 00           BRK  
4590: 00           BRK  
4591: 5C           ???  
4592: 00           BRK  
4593: 00           BRK  
4594: 70 00        BVS  $4596
4596: 00           BRK  
4597: C0 00        CPY  #$00
4599: 00           BRK  
459A: C0 BF        CPY  #$BF
459C: 1C           ???  
459D: 03           ???  
459E: EB           ???  
459F: 00           BRK  
45A0: 03           ???  
45A1: AB           ???  
45A2: 00           BRK  
45A3: 03           ???  
45A4: AB           ???  
45A5: 00           BRK  
45A6: 00           BRK  
45A7: EA           NOP  
45A8: 00           BRK  
45A9: 03           ???  
45AA: 55 00        EOR  $00,X
45AC: 03           ???  
45AD: 55 00        EOR  $00,X
45AF: 03           ???  
45B0: 57           ???  
45B1: 00           BRK  
45B2: 03           ???  
45B3: 57           ???  
45B4: 00           BRK  
45B5: 03           ???  
45B6: 5C           ???  
45B7: 00           BRK  
45B8: 03           ???  
45B9: 5C           ???  
45BA: 00           BRK  
45BB: 0D 5C 00     ORA  $005C
45BE: 35 7E        AND  $7E,X
45C0: 00           BRK  
45C1: D5 73        CMP  $73,X
45C3: 00           BRK  
45C4: D5 C0        CMP  $C0,X
45C6: 03           ???  
45C7: 57           ???  
45C8: 00           BRK  
45C9: 03           ???  
45CA: AC 00 03     LDY  $0300
45CD: AC 00 00     LDY  $0000
45D0: EB           ???  
45D1: 00           BRK  
45D2: 00           BRK  
45D3: 3B           ???  
45D4: BF           ???  
45D5: 08           PHP  
45D6: B0 00        BCS  $45D8
45D8: 00           BRK  
45D9: BC 00 00     LDY  $0000,X
45DC: A7           ???  
45DD: 00           BRK  
45DE: 00           BRK  
45DF: 95 C0        STA  $C0,X
45E1: 00           BRK  
45E2: 55 C0        EOR  $C0,X
45E4: 00           BRK  
45E5: D5 C0        CMP  $C0,X
45E7: 00           BRK  
45E8: D7           ???  
45E9: 00           BRK  
45EA: 00           BRK  
45EB: 57           ???  
45EC: 00           BRK  
45ED: 00           BRK  
45EE: 5C           ???  
45EF: 00           BRK  
45F0: 00           BRK  
45F1: 5C           ???  
45F2: 00           BRK  
45F3: 00           BRK  
45F4: 70 00        BVS  $45F6
45F6: 00           BRK  
45F7: B0 00        BCS  $45F9
45F9: 00           BRK  
45FA: AC 00 00     LDY  $0000
45FD: EC 00 00     CPX  $0000
4600: 30 BF        BMI  $45C1
4602: 1D 0F 00     ORA  $000F,X
4605: 00           BRK  
4606: 3F           ???  
4607: 00           BRK  
4608: 00           BRK  
4609: FF           ???  
460A: 00           BRK  
460B: 00           BRK  
460C: FF           ???  
460D: 00           BRK  
460E: 00           BRK  
460F: F7           ???  
4610: 00           BRK  
4611: F0 F5        BEQ  $4608
4613: 03           ???  
4614: 5C           ???  
4615: F5 0D        SBC  $0D,X
4617: 55 35        EOR  $35,X
4619: 0D D6 2B     ORA  $2BD6
461C: 35 FA        AND  $FA,X
461E: AD 37 0E     LDA  $0E37
4621: AD 17 0E     LDA  $0E17
4624: A9 DC        LDA  #$DC
4626: 3A           ???  
4627: AA           TAX  
4628: 5C           ???  
4629: 3A           ???  
462A: AA           TAX  
462B: FC           ???  
462C: 3A           ???  
462D: AA           TAX  
462E: 00           BRK  
462F: 3A           ???  
4630: AB           ???  
4631: 00           BRK  
4632: 3A           ???  
4633: AC 00 EA     LDY  $EA00
4636: B0 00        BCS  $4638
4638: FE CF 01     INC  $01CF,X
463B: BF           ???  
463C: BF           ???  
463D: 07           ???  
463E: F0 00        BEQ  $4640
4640: 00           BRK  
4641: FC           ???  
4642: 00           BRK  
4643: 00           BRK  
4644: 5C           ???  
4645: 00           BRK  
4646: 00           BRK  
4647: 7C           ???  
4648: 00           BRK  
4649: 00           BRK  
464A: 57           ???  
464B: 00           BRK  
464C: 00           BRK  
464D: 75 00        ADC  $00,X
464F: 00           BRK  
4650: 7F           ???  
4651: 00           BRK  
4652: 00           BRK  
4653: 5C           ???  
4654: 00           BRK  
4655: 00           BRK  
4656: 70 00        BVS  $4658
4658: 00           BRK  
4659: FF           ???  
465A: 03           ???  
465B: C0 55        CPY  #$55
465D: FD 70 55     SBC  $5570,X
4660: 55 70        EOR  $70,X
4662: 55 57        EOR  $57,X
4664: C0 3F        CPY  #$3F
4666: FC           ???  
4667: BF           ???  
4668: 0C           ???  
4669: 03           ???  
466A: FF           ???  
466B: 00           BRK  
466C: 0F           ???  
466D: 00           BRK  
466E: 00           BRK  
466F: EB           ???  
4670: FE 00 E5     INC  $E500,X
4673: 57           ???  
4674: 03           ???  
4675: 55 55        EOR  $55,X
4677: 35 55        AND  $55,X
4679: 55 E5        EOR  $E5,X
467B: 55 56        EOR  $56,X
467D: E9 FF        SBC  #$FF
467F: AF           ???  
4680: EB           ???  
4681: 00           BRK  
4682: F0 3C        BEQ  $46C0
4684: BF           ???  
4685: 2A           ROL  
4686: 55 FF        EOR  $FF,X
4688: FB           ???  
4689: 55 55        EOR  $55,X
468B: 6B           ???  
468C: D5 55        CMP  $55,X
468E: 6C D7 57     JMP  ($57D7)
4691: EC 70 30     CPX  $3070
4694: 30 BF        BMI  $4655
4696: 31 58        AND  ($58),Y
4698: A7           ???  
4699: 58           CLI  
469A: A7           ???  
469B: 58           CLI  
469C: A7           ???  
469D: 58           CLI  
469E: A7           ???  
469F: 58           CLI  
46A0: A7           ???  
46A1: 58           CLI  
46A2: A7           ???  
46A3: 58           CLI  
46A4: A7           ???  
46A5: 58           CLI  
46A6: A7           ???  
46A7: 58           CLI  
46A8: A7           ???  
46A9: 58           CLI  
46AA: A7           ???  
46AB: 58           CLI  
46AC: A7           ???  
46AD: 58           CLI  
46AE: A7           ???  
46AF: 58           CLI  
46B0: A7           ???  
46B1: 58           CLI  
46B2: A7           ???  
46B3: 58           CLI  
46B4: A7           ???  
46B5: 58           CLI  
46B6: A7           ???  
46B7: 58           CLI  
46B8: A7           ???  
46B9: 58           CLI  
46BA: A7           ???  
46BB: 58           CLI  
46BC: A7           ???  
46BD: 58           CLI  
46BE: A7           ???  
46BF: 58           CLI  
46C0: A7           ???  
46C1: 58           CLI  
46C2: A7           ???  
46C3: 58           CLI  
46C4: A7           ???  
46C5: 58           CLI  
46C6: A7           ???  
46C7: 58           CLI  
46C8: A7           ???  
46C9: 58           CLI  
46CA: A7           ???  
46CB: 58           CLI  
46CC: A7           ???  
46CD: 58           CLI  
46CE: A7           ???  
46CF: 58           CLI  
46D0: A7           ???  
46D1: 58           CLI  
46D2: FF           ???  
46D3: 58           CLI  
46D4: A7           ???  
46D5: 58           CLI  
46D6: A7           ???  
46D7: 00           BRK  
46D8: FF           ???  
46D9: 00           BRK  
46DA: FF           ???  
46DB: 00           BRK  
46DC: FF           ???  
46DD: 00           BRK  
46DE: FF           ???  
46DF: 00           BRK  
46E0: FF           ???  
46E1: 00           BRK  
46E2: FF           ???  
46E3: 00           BRK  
46E4: FF           ???  
46E5: 00           BRK  
46E6: FF           ???  
46E7: A5 FF        LDA  $FF
46E9: 00           BRK  
46EA: FF           ???  
46EB: 00           BRK  
46EC: FF           ???  
46ED: 00           BRK  
46EE: FF           ???  
46EF: 00           BRK  
46F0: FD 00 FF     SBC  $FF00,X
46F3: 00           BRK  
46F4: FF           ???  
46F5: 00           BRK  
46F6: FF           ???  
46F7: 00           BRK  
46F8: FF           ???  
46F9: 00           BRK  
46FA: FF           ???  
46FB: 00           BRK  
46FC: FF           ???  
46FD: 00           BRK  
46FE: FF           ???  
46FF: 00           BRK  
4700: FF           ???  
4701: 00           BRK  
4702: FF           ???  
4703: 00           BRK  
4704: FF           ???  
4705: 00           BRK  
4706: FF           ???  
4707: 00           BRK  
4708: FF           ???  
4709: 00           BRK  
470A: FF           ???  
470B: 00           BRK  
470C: FF           ???  
470D: 00           BRK  
470E: FF           ???  
470F: 00           BRK  
4710: FF           ???  
4711: 00           BRK  
4712: BB           ???  
4713: D9 FF 58     CMP  $58FF,Y
4716: FF           ???  
4717: 00           BRK  
4718: FF           ???  
4719: 00           BRK  
471A: FF           ???  
471B: 00           BRK  
471C: FF           ???  
471D: 00           BRK  
471E: FF           ???  
471F: 00           BRK  
4720: FF           ???  
4721: 00           BRK  
4722: FF           ???  
4723: 00           BRK  
4724: FF           ???  
4725: 00           BRK  
4726: FF           ???  
4727: 00           BRK  
4728: FF           ???  
4729: 00           BRK  
472A: FF           ???  
472B: 00           BRK  
472C: FF           ???  
472D: 00           BRK  
472E: FF           ???  
472F: 00           BRK  
4730: FF           ???  
4731: 00           BRK  
4732: FF           ???  
4733: 00           BRK  
4734: FF           ???  
4735: 00           BRK  
4736: FF           ???  
4737: 00           BRK  
4738: FF           ???  
4739: 00           BRK  
473A: FF           ???  
473B: 00           BRK  
473C: FF           ???  
473D: 00           BRK  
473E: FF           ???  
473F: 00           BRK  
4740: FF           ???  
4741: 00           BRK  
4742: FF           ???  
4743: 00           BRK  
4744: FF           ???  
4745: 00           BRK  
4746: FF           ???  
4747: 00           BRK  
4748: FF           ???  
4749: 00           BRK  
474A: FF           ???  
474B: 00           BRK  
474C: FF           ???  
474D: 00           BRK  
474E: FF           ???  
474F: 00           BRK  
4750: FF           ???  
4751: 00           BRK  
4752: FF           ???  
4753: CF           ???  
4754: 05 58        ORA  $58
4756: A7           ???  
4757: 58           CLI  
4758: A7           ???  
4759: 58           CLI  
475A: A7           ???  
475B: 58           CLI  
475C: A7           ???  
475D: 58           CLI  
475E: A7           ???  
475F: 58           CLI  
4760: A7           ???  
4761: 58           CLI  
4762: A7           ???  
4763: 58           CLI  
4764: FF           ???  
4765: 58           CLI  
4766: A7           ???  
4767: 58           CLI  
4768: A7           ???  
4769: 58           CLI  
476A: A7           ???  
476B: 58           CLI  
476C: A7           ???  
476D: 58           CLI  
476E: A7           ???  
476F: 58           CLI  
4770: FF           ???  
4771: 58           CLI  
4772: A7           ???  
4773: 58           CLI  
4774: A7           ???  
4775: 58           CLI  
4776: A7           ???  
4777: 58           CLI  
4778: A7           ???  
4779: 58           CLI  
477A: A7           ???  
477B: 58           CLI  
477C: A7           ???  
477D: 58           CLI  
477E: A7           ???  
477F: 58           CLI  
4780: A7           ???  
4781: 58           CLI  
4782: A7           ???  
4783: 58           CLI  
4784: A7           ???  
4785: 58           CLI  
4786: A7           ???  
4787: 58           CLI  
4788: A7           ???  
4789: 58           CLI  
478A: A7           ???  
478B: 58           CLI  
478C: A7           ???  
478D: 58           CLI  
478E: A7           ???  
478F: DF           ???  
4790: FF           ???  
4791: 58           CLI  
4792: 87           ???  
4793: 58           CLI  
4794: 6C 58 A7     JMP  ($A758)
4797: 58           CLI  
4798: A7           ???  
4799: 58           CLI  
479A: A7           ???  
479B: 58           CLI  
479C: A7           ???  
479D: 58           CLI  
479E: A7           ???  
479F: 58           CLI  
47A0: A7           ???  
47A1: 58           CLI  
47A2: A7           ???  
47A3: 58           CLI  
47A4: A7           ???  
47A5: 58           CLI  
47A6: A7           ???  
47A7: 58           CLI  
47A8: A7           ???  
47A9: 58           CLI  
47AA: A7           ???  
47AB: 58           CLI  
47AC: A7           ???  
47AD: 58           CLI  
47AE: A7           ???  
47AF: 58           CLI  
47B0: A7           ???  
47B1: 58           CLI  
47B2: A7           ???  
47B3: 58           CLI  
47B4: A7           ???  
47B5: 58           CLI  
47B6: A7           ???  
47B7: 58           CLI  
47B8: A7           ???  
47B9: 58           CLI  
47BA: A7           ???  
47BB: 58           CLI  
47BC: A7           ???  
47BD: 58           CLI  
47BE: A7           ???  
47BF: 58           CLI  
47C0: A7           ???  
47C1: 58           CLI  
47C2: A7           ???  
47C3: 58           CLI  
47C4: A7           ???  
47C5: 58           CLI  
47C6: A7           ???  
47C7: 58           CLI  
47C8: A7           ???  
47C9: 58           CLI  
47CA: A7           ???  
47CB: 58           CLI  
47CC: A7           ???  
47CD: 58           CLI  
47CE: A7           ???  
47CF: 58           CLI  
47D0: FF           ???  
47D1: 58           CLI  
47D2: A7           ???  
47D3: 58           CLI  
47D4: A7           ???  
47D5: 00           BRK  
47D6: FF           ???  
47D7: 00           BRK  
47D8: FF           ???  
47D9: 00           BRK  
47DA: FF           ???  
47DB: 00           BRK  
47DC: FF           ???  
47DD: 00           BRK  
47DE: FF           ???  
47DF: 00           BRK  
47E0: FF           ???  
47E1: 00           BRK  
47E2: FF           ???  
47E3: 00           BRK  
47E4: FF           ???  
47E5: A5 FF        LDA  $FF
47E7: 00           BRK  
47E8: FF           ???  
47E9: 00           BRK  
47EA: FF           ???  
47EB: 00           BRK  
47EC: FF           ???  
47ED: 00           BRK  
47EE: FD 00 FF     SBC  $FF00,X
47F1: 00           BRK  
47F2: FF           ???  
47F3: 00           BRK  
47F4: FF           ???  
47F5: 00           BRK  
47F6: FF           ???  
47F7: 00           BRK  
47F8: FF           ???  
47F9: 00           BRK  
47FA: FF           ???  
47FB: 00           BRK  
47FC: FF           ???  
47FD: 00           BRK  
47FE: FF           ???  
47FF: 00           BRK  
4800: FF           ???  
4801: 00           BRK  
4802: FF           ???  
4803: 00           BRK  
4804: FF           ???  
4805: 00           BRK  
4806: FF           ???  
4807: 00           BRK  
4808: FF           ???  
4809: 00           BRK  
480A: FF           ???  
480B: 00           BRK  
480C: FF           ???  
480D: 00           BRK  
480E: FF           ???  
480F: 00           BRK  
4810: FB           ???  
4811: D9 FF 58     CMP  $58FF,Y
4814: F7           ???  
4815: 00           BRK  
4816: FF           ???  
4817: 00           BRK  
4818: FF           ???  
4819: 00           BRK  
481A: FF           ???  
481B: 00           BRK  
481C: FF           ???  
481D: 00           BRK  
481E: FF           ???  
481F: 00           BRK  
4820: FF           ???  
4821: 00           BRK  
4822: FF           ???  
4823: 00           BRK  
4824: FF           ???  
4825: 00           BRK  
4826: FF           ???  
4827: 00           BRK  
4828: FF           ???  
4829: 00           BRK  
482A: FF           ???  
482B: 00           BRK  
482C: FF           ???  
482D: 00           BRK  
482E: FF           ???  
482F: 00           BRK  
4830: FF           ???  
4831: 00           BRK  
4832: FF           ???  
4833: 00           BRK  
4834: FF           ???  
4835: 00           BRK  
4836: FF           ???  
4837: 00           BRK  
4838: FF           ???  
4839: 00           BRK  
483A: FF           ???  
483B: 00           BRK  
483C: FF           ???  
483D: 00           BRK  
483E: FF           ???  
483F: 00           BRK  
4840: FF           ???  
4841: 00           BRK  
4842: FF           ???  
4843: 00           BRK  
4844: FF           ???  
4845: 00           BRK  
4846: FF           ???  
4847: 00           BRK  
4848: FF           ???  
4849: 00           BRK  
484A: FF           ???  
484B: 00           BRK  
484C: FF           ???  
484D: 00           BRK  
484E: FF           ???  
484F: 00           BRK  
4850: EF           ???  
4851: CF           ???  
4852: 04           ???  
4853: 58           CLI  
4854: 48           PHA  
4855: A7           ???  
4856: 58           CLI  
4857: A7           ???  
4858: 58           CLI  
4859: A7           ???  
485A: 58           CLI  
485B: A7           ???  
485C: 58           CLI  
485D: A7           ???  
485E: 58           CLI  
485F: A7           ???  
4860: 58           CLI  
4861: A7           ???  
4862: 58           CLI  
4863: FF           ???  
4864: 58           CLI  
4865: A7           ???  
4866: 58           CLI  
4867: A7           ???  
4868: 58           CLI  
4869: A7           ???  
486A: 58           CLI  
486B: A7           ???  
486C: 58           CLI  
486D: A7           ???  
486E: 58           CLI  
486F: FF           ???  
4870: 58           CLI  
4871: A7           ???  
4872: 58           CLI  
4873: A7           ???  
4874: 58           CLI  
4875: A7           ???  
4876: 58           CLI  
4877: A7           ???  
4878: 58           CLI  
4879: A7           ???  
487A: 58           CLI  
487B: A7           ???  
487C: 58           CLI  
487D: A7           ???  
487E: 58           CLI  
487F: A7           ???  
4880: 58           CLI  
4881: A7           ???  
4882: 58           CLI  
4883: A7           ???  
4884: 58           CLI  
4885: A7           ???  
4886: 58           CLI  
4887: A7           ???  
4888: 58           CLI  
4889: A7           ???  
488A: 58           CLI  
488B: A7           ???  
488C: 58           CLI  
488D: A7           ???  
488E: FF           ???  
488F: FF           ???  
4890: 58           CLI  
4891: A7           ???  
4892: 58           CLI  
4893: 6C 58 A7     JMP  ($A758)
4896: 58           CLI  
4897: A7           ???  
4898: 58           CLI  
4899: A7           ???  
489A: 58           CLI  
489B: A7           ???  
489C: 58           CLI  
489D: A7           ???  
489E: 58           CLI  
489F: A7           ???  
48A0: 58           CLI  
48A1: A7           ???  
48A2: 58           CLI  
48A3: A7           ???  
48A4: 58           CLI  
48A5: A7           ???  
48A6: 58           CLI  
48A7: A7           ???  
48A8: 58           CLI  
48A9: A7           ???  
48AA: 58           CLI  
48AB: A7           ???  
48AC: 58           CLI  
48AD: A7           ???  
48AE: 58           CLI  
48AF: A7           ???  
48B0: 58           CLI  
48B1: A7           ???  
48B2: 58           CLI  
48B3: A7           ???  
48B4: 58           CLI  
48B5: A7           ???  
48B6: 58           CLI  
48B7: A7           ???  
48B8: 58           CLI  
48B9: A7           ???  
48BA: 58           CLI  
48BB: A7           ???  
48BC: 58           CLI  
48BD: A7           ???  
48BE: 58           CLI  
48BF: A7           ???  
48C0: 58           CLI  
48C1: A7           ???  
48C2: 58           CLI  
48C3: A7           ???  
48C4: 58           CLI  
48C5: A7           ???  
48C6: 58           CLI  
48C7: A7           ???  
48C8: 58           CLI  
48C9: A7           ???  
48CA: 58           CLI  
48CB: A7           ???  
48CC: 58           CLI  
48CD: A7           ???  
48CE: 58           CLI  
48CF: FF           ???  
48D0: 58           CLI  
48D1: A7           ???  
48D2: 58           CLI  
48D3: A7           ???  
48D4: 00           BRK  
48D5: FF           ???  
48D6: 00           BRK  
48D7: FF           ???  
48D8: 00           BRK  
48D9: FF           ???  
48DA: 00           BRK  
48DB: FF           ???  
48DC: 00           BRK  
48DD: FF           ???  
48DE: 00           BRK  
48DF: FF           ???  
48E0: 00           BRK  
48E1: FF           ???  
48E2: 00           BRK  
48E3: FF           ???  
48E4: A5 FF        LDA  $FF
48E6: 00           BRK  
48E7: FF           ???  
48E8: 00           BRK  
48E9: FF           ???  
48EA: 00           BRK  
48EB: FF           ???  
48EC: 00           BRK  
48ED: FD 00 FF     SBC  $FF00,X
48F0: 00           BRK  
48F1: FF           ???  
48F2: 00           BRK  
48F3: FF           ???  
48F4: 00           BRK  
48F5: FF           ???  
48F6: 00           BRK  
48F7: FF           ???  
48F8: 00           BRK  
48F9: FF           ???  
48FA: 00           BRK  
48FB: FF           ???  
48FC: 00           BRK  
48FD: FF           ???  
48FE: 00           BRK  
48FF: FF           ???  
4900: 00           BRK  
4901: FF           ???  
4902: 00           BRK  
4903: FF           ???  
4904: 00           BRK  
4905: FF           ???  
4906: 00           BRK  
4907: FF           ???  
4908: 00           BRK  
4909: FF           ???  
490A: 00           BRK  
490B: FF           ???  
490C: 00           BRK  
490D: FF           ???  
490E: 00           BRK  
490F: BB           ???  
4910: D9 FF 58     CMP  $58FF,Y
4913: FF           ???  
4914: 00           BRK  
4915: FF           ???  
4916: 00           BRK  
4917: FF           ???  
4918: 00           BRK  
4919: FF           ???  
491A: 00           BRK  
491B: FF           ???  
491C: 00           BRK  
491D: FF           ???  
491E: 00           BRK  
491F: FF           ???  
4920: 00           BRK  
4921: FF           ???  
4922: 00           BRK  
4923: FF           ???  
4924: 00           BRK  
4925: FF           ???  
4926: 00           BRK  
4927: FF           ???  
4928: 00           BRK  
4929: FF           ???  
492A: 00           BRK  
492B: FF           ???  
492C: 00           BRK  
492D: FF           ???  
492E: 00           BRK  
492F: FF           ???  
4930: 00           BRK  
4931: FF           ???  
4932: 00           BRK  
4933: FF           ???  
4934: 00           BRK  
4935: FF           ???  
4936: 00           BRK  
4937: FF           ???  
4938: 00           BRK  
4939: FF           ???  
493A: 00           BRK  
493B: FF           ???  
493C: 00           BRK  
493D: FF           ???  
493E: 00           BRK  
493F: FF           ???  
4940: 00           BRK  
4941: FF           ???  
4942: 00           BRK  
4943: FF           ???  
4944: 00           BRK  
4945: FF           ???  
4946: 00           BRK  
4947: FF           ???  
4948: 00           BRK  
4949: FF           ???  
494A: 00           BRK  
494B: FF           ???  
494C: 00           BRK  
494D: FF           ???  
494E: 00           BRK  
494F: FF           ???  
4950: 58           CLI  
4951: 78           SEI  
4952: 58           CLI  
4953: 58           CLI  
4954: 48           PHA  
4955: A7           ???  
4956: 58           CLI  
4957: A7           ???  
4958: 58           CLI  
4959: A7           ???  
495A: 58           CLI  
495B: A7           ???  
495C: 58           CLI  
495D: A7           ???  
495E: 58           CLI  
495F: A7           ???  
4960: 58           CLI  
4961: A7           ???  
4962: 58           CLI  
4963: FF           ???  
4964: 58           CLI  
4965: A7           ???  
4966: 58           CLI  
4967: A7           ???  
4968: 58           CLI  
4969: A7           ???  
496A: 58           CLI  
496B: A7           ???  
496C: 58           CLI  
496D: A7           ???  
496E: 58           CLI  
496F: FF           ???  
4970: 58           CLI  
4971: A7           ???  
4972: 58           CLI  
4973: A7           ???  
4974: 58           CLI  
4975: A7           ???  
4976: 58           CLI  
4977: A7           ???  
4978: 58           CLI  
4979: A7           ???  
497A: 58           CLI  
497B: A7           ???  
497C: 58           CLI  
497D: A7           ???  
497E: 58           CLI  
497F: A7           ???  
4980: 58           CLI  
4981: A7           ???  
4982: 58           CLI  
4983: A7           ???  
4984: 58           CLI  
4985: A7           ???  
4986: 58           CLI  
4987: A7           ???  
4988: 58           CLI  
4989: A7           ???  
498A: 58           CLI  
498B: A7           ???  
498C: 58           CLI  
498D: A7           ???  
498E: DB           ???  
498F: FF           ???  
4990: 58           CLI  
4991: 87           ???  
4992: 58           CLI  
4993: 6C 58 A7     JMP  ($A758)
4996: 58           CLI  
4997: A7           ???  
4998: 58           CLI  
4999: A7           ???  
499A: 58           CLI  
499B: A7           ???  
499C: 58           CLI  
499D: A7           ???  
499E: 58           CLI  
499F: A7           ???  
49A0: 58           CLI  
49A1: A7           ???  
49A2: 58           CLI  
49A3: A7           ???  
49A4: 58           CLI  
49A5: A7           ???  
49A6: 58           CLI  
49A7: A7           ???  
49A8: 58           CLI  
49A9: A7           ???  
49AA: 58           CLI  
49AB: A7           ???  
49AC: 58           CLI  
49AD: A7           ???  
49AE: 58           CLI  
49AF: A7           ???  
49B0: 58           CLI  
49B1: A7           ???  
49B2: 58           CLI  
49B3: A7           ???  
49B4: 58           CLI  
49B5: A7           ???  
49B6: 58           CLI  
49B7: A7           ???  
49B8: 58           CLI  
49B9: A7           ???  
49BA: 58           CLI  
49BB: A7           ???  
49BC: 58           CLI  
49BD: A7           ???  
49BE: 58           CLI  
49BF: A7           ???  
49C0: 58           CLI  
49C1: A7           ???  
49C2: 58           CLI  
49C3: A7           ???  
49C4: 58           CLI  
49C5: A7           ???  
49C6: 58           CLI  
49C7: A7           ???  
49C8: 58           CLI  
49C9: A7           ???  
49CA: 58           CLI  
49CB: A7           ???  
49CC: 58           CLI  
49CD: A7           ???  
49CE: 58           CLI  
49CF: FF           ???  
49D0: 58           CLI  
49D1: A7           ???  
49D2: 58           CLI  
49D3: A7           ???  
49D4: 10 FF        BPL  $49D5
49D6: 00           BRK  
49D7: FF           ???  
49D8: 00           BRK  
49D9: FF           ???  
49DA: 00           BRK  
49DB: FF           ???  
49DC: 00           BRK  
49DD: FF           ???  
49DE: 00           BRK  
49DF: FF           ???  
49E0: 00           BRK  
49E1: FF           ???  
49E2: 00           BRK  
49E3: F7           ???  
49E4: A5 FF        LDA  $FF
49E6: 00           BRK  
49E7: FF           ???  
49E8: 00           BRK  
49E9: FF           ???  
49EA: 00           BRK  
49EB: FF           ???  
49EC: 00           BRK  
49ED: FD 00 F7     SBC  $F700,X
49F0: 00           BRK  
49F1: FF           ???  
49F2: 00           BRK  
49F3: FF           ???  
49F4: 00           BRK  
49F5: FF           ???  
49F6: 00           BRK  
49F7: FF           ???  
49F8: 00           BRK  
49F9: FF           ???  
49FA: 00           BRK  
49FB: FF           ???  
49FC: 00           BRK  
49FD: FF           ???  
49FE: 00           BRK  
49FF: FF           ???  
4A00: 00           BRK  
4A01: FF           ???  
4A02: 00           BRK  
4A03: FF           ???  
4A04: 00           BRK  
4A05: FF           ???  
4A06: 00           BRK  
4A07: FF           ???  
4A08: 00           BRK  
4A09: FF           ???  
4A0A: 00           BRK  
4A0B: FF           ???  
4A0C: 00           BRK  
4A0D: FF           ???  
4A0E: 00           BRK  
4A0F: F3           ???  
4A10: D9 FF 58     CMP  $58FF,Y
4A13: F7           ???  
4A14: 00           BRK  
4A15: FF           ???  
4A16: 00           BRK  
4A17: FF           ???  
4A18: 00           BRK  
4A19: FF           ???  
4A1A: 00           BRK  
4A1B: FF           ???  
4A1C: 00           BRK  
4A1D: FF           ???  
4A1E: 00           BRK  
4A1F: FF           ???  
4A20: 00           BRK  
4A21: FF           ???  
4A22: 00           BRK  
4A23: FF           ???  
4A24: 00           BRK  
4A25: FF           ???  
4A26: 00           BRK  
4A27: FF           ???  
4A28: 00           BRK  
4A29: FF           ???  
4A2A: 00           BRK  
4A2B: FF           ???  
4A2C: 00           BRK  
4A2D: FF           ???  
4A2E: 00           BRK  
4A2F: FF           ???  
4A30: 00           BRK  
4A31: FF           ???  
4A32: 00           BRK  
4A33: FF           ???  
4A34: 00           BRK  
4A35: FF           ???  
4A36: 00           BRK  
4A37: FF           ???  
4A38: 00           BRK  
4A39: FF           ???  
4A3A: 00           BRK  
4A3B: FF           ???  
4A3C: 00           BRK  
4A3D: FF           ???  
4A3E: 00           BRK  
4A3F: FF           ???  
4A40: 00           BRK  
4A41: FF           ???  
4A42: 00           BRK  
4A43: FF           ???  
4A44: 00           BRK  
4A45: FF           ???  
4A46: 00           BRK  
4A47: FF           ???  
4A48: 00           BRK  
4A49: FF           ???  
4A4A: 00           BRK  
4A4B: FF           ???  
4A4C: 00           BRK  
4A4D: FF           ???  
4A4E: 00           BRK  
4A4F: FF           ???  
4A50: CF           ???  
4A51: 05 58        ORA  $58
4A53: A7           ???  
4A54: 58           CLI  
4A55: A7           ???  
4A56: 58           CLI  
4A57: A7           ???  
4A58: 58           CLI  
4A59: A7           ???  
4A5A: 58           CLI  
4A5B: A7           ???  
4A5C: 58           CLI  
4A5D: A7           ???  
4A5E: 58           CLI  
4A5F: A7           ???  
4A60: 58           CLI  
4A61: FF           ???  
4A62: 58           CLI  
4A63: A7           ???  
4A64: 58           CLI  
4A65: A7           ???  
4A66: 58           CLI  
4A67: A7           ???  
4A68: 58           CLI  
4A69: A7           ???  
4A6A: 58           CLI  
4A6B: A7           ???  
4A6C: 58           CLI  
4A6D: FF           ???  
4A6E: 58           CLI  
4A6F: A7           ???  
4A70: 58           CLI  
4A71: A7           ???  
4A72: 58           CLI  
4A73: A7           ???  
4A74: 58           CLI  
4A75: A7           ???  
4A76: 58           CLI  
4A77: A7           ???  
4A78: 58           CLI  
4A79: A7           ???  
4A7A: 58           CLI  
4A7B: A7           ???  
4A7C: 58           CLI  
4A7D: A7           ???  
4A7E: 58           CLI  
4A7F: A7           ???  
4A80: 58           CLI  
4A81: A7           ???  
4A82: 58           CLI  
4A83: A7           ???  
4A84: 58           CLI  
4A85: A7           ???  
4A86: 58           CLI  
4A87: A7           ???  
4A88: 58           CLI  
4A89: A7           ???  
4A8A: 58           CLI  
4A8B: A7           ???  
4A8C: 7F           ???  
4A8D: FF           ???  
4A8E: 58           CLI  
4A8F: A7           ???  
4A90: 58           CLI  
4A91: 6C 58 A7     JMP  ($A758)
4A94: 58           CLI  
4A95: A7           ???  
4A96: 58           CLI  
4A97: A7           ???  
4A98: 58           CLI  
4A99: A7           ???  
4A9A: 58           CLI  
4A9B: A7           ???  
4A9C: 58           CLI  
4A9D: A7           ???  
4A9E: 58           CLI  
4A9F: A7           ???  
4AA0: 58           CLI  
4AA1: A7           ???  
4AA2: 58           CLI  
4AA3: A7           ???  
4AA4: 58           CLI  
4AA5: A7           ???  
4AA6: 58           CLI  
4AA7: A7           ???  
4AA8: 58           CLI  
4AA9: A7           ???  
4AAA: 58           CLI  
4AAB: A7           ???  
4AAC: 58           CLI  
4AAD: A7           ???  
4AAE: 58           CLI  
4AAF: A7           ???  
4AB0: 58           CLI  
4AB1: A7           ???  
4AB2: 58           CLI  
4AB3: A7           ???  
4AB4: 58           CLI  
4AB5: A7           ???  
4AB6: 58           CLI  
4AB7: A7           ???  
4AB8: 58           CLI  
4AB9: A7           ???  
4ABA: 58           CLI  
4ABB: A7           ???  
4ABC: 58           CLI  
4ABD: A7           ???  
4ABE: 58           CLI  
4ABF: A7           ???  
4AC0: 58           CLI  
4AC1: A7           ???  
4AC2: 58           CLI  
4AC3: A7           ???  
4AC4: 58           CLI  
4AC5: A7           ???  
4AC6: 58           CLI  
4AC7: A7           ???  
4AC8: 58           CLI  
4AC9: A7           ???  
4ACA: 58           CLI  
4ACB: A7           ???  
4ACC: 58           CLI  
4ACD: FF           ???  
4ACE: 58           CLI  
4ACF: A7           ???  
4AD0: 58           CLI  
4AD1: A7           ???  
4AD2: 10 FF        BPL  $4AD3
4AD4: 00           BRK  
4AD5: FF           ???  
4AD6: 00           BRK  
4AD7: FF           ???  
4AD8: 00           BRK  
4AD9: FF           ???  
4ADA: 00           BRK  
4ADB: FF           ???  
4ADC: 00           BRK  
4ADD: FF           ???  
4ADE: 00           BRK  
4ADF: FF           ???  
4AE0: 00           BRK  
4AE1: FF           ???  
4AE2: A5 FF        LDA  $FF
4AE4: 00           BRK  
4AE5: FF           ???  
4AE6: 00           BRK  
4AE7: FF           ???  
4AE8: 00           BRK  
4AE9: FF           ???  
4AEA: 00           BRK  
4AEB: FD 00 FF     SBC  $FF00,X
4AEE: 00           BRK  
4AEF: FF           ???  
4AF0: 00           BRK  
4AF1: FF           ???  
4AF2: 00           BRK  
4AF3: FF           ???  
4AF4: 00           BRK  
4AF5: FF           ???  
4AF6: 00           BRK  
4AF7: FF           ???  
4AF8: 00           BRK  
4AF9: FF           ???  
4AFA: 00           BRK  
4AFB: FF           ???  
4AFC: 00           BRK  
4AFD: FF           ???  
4AFE: 00           BRK  
4AFF: FF           ???  
4B00: 00           BRK  
4B01: FF           ???  
4B02: 00           BRK  
4B03: FF           ???  
4B04: 00           BRK  
4B05: FF           ???  
4B06: 00           BRK  
4B07: FF           ???  
4B08: 00           BRK  
4B09: FF           ???  
4B0A: 00           BRK  
4B0B: FF           ???  
4B0C: 00           BRK  
4B0D: FB           ???  
4B0E: D9 FF 58     CMP  $58FF,Y
4B11: F7           ???  
4B12: 00           BRK  
4B13: FF           ???  
4B14: 00           BRK  
4B15: FF           ???  
4B16: 00           BRK  
4B17: FF           ???  
4B18: 00           BRK  
4B19: FF           ???  
4B1A: 00           BRK  
4B1B: FF           ???  
4B1C: 00           BRK  
4B1D: FF           ???  
4B1E: 00           BRK  
4B1F: FF           ???  
4B20: 00           BRK  
4B21: FF           ???  
4B22: 00           BRK  
4B23: FF           ???  
4B24: 00           BRK  
4B25: FF           ???  
4B26: 00           BRK  
4B27: FF           ???  
4B28: 00           BRK  
4B29: FF           ???  
4B2A: 00           BRK  
4B2B: FF           ???  
4B2C: 00           BRK  
4B2D: FF           ???  
4B2E: 00           BRK  
4B2F: FF           ???  
4B30: 00           BRK  
4B31: FF           ???  
4B32: 00           BRK  
4B33: FF           ???  
4B34: 00           BRK  
4B35: FF           ???  
4B36: 00           BRK  
4B37: FF           ???  
4B38: 00           BRK  
4B39: FF           ???  
4B3A: 00           BRK  
4B3B: FF           ???  
4B3C: 00           BRK  
4B3D: FF           ???  
4B3E: 00           BRK  
4B3F: FF           ???  
4B40: 00           BRK  
4B41: FF           ???  
4B42: 00           BRK  
4B43: FF           ???  
4B44: 00           BRK  
4B45: FF           ???  
4B46: 00           BRK  
4B47: FF           ???  
4B48: 00           BRK  
4B49: FF           ???  
4B4A: 00           BRK  
4B4B: FF           ???  
4B4C: 00           BRK  
4B4D: FF           ???  
4B4E: 58           CLI  
4B4F: 78           SEI  
4B50: CF           ???  
4B51: 03           ???  
4B52: 58           CLI  
4B53: A7           ???  
4B54: 58           CLI  
4B55: A7           ???  
4B56: 58           CLI  
4B57: A7           ???  
4B58: 58           CLI  
4B59: A7           ???  
4B5A: 58           CLI  
4B5B: A7           ???  
4B5C: 58           CLI  
4B5D: A7           ???  
4B5E: 58           CLI  
4B5F: A7           ???  
4B60: 58           CLI  
4B61: FF           ???  
4B62: 58           CLI  
4B63: A7           ???  
4B64: 58           CLI  
4B65: A7           ???  
4B66: 58           CLI  
4B67: A7           ???  
4B68: 58           CLI  
4B69: A7           ???  
4B6A: 58           CLI  
4B6B: A7           ???  
4B6C: 58           CLI  
4B6D: FF           ???  
4B6E: 58           CLI  
4B6F: A7           ???  
4B70: 58           CLI  
4B71: A7           ???  
4B72: 58           CLI  
4B73: A7           ???  
4B74: 58           CLI  
4B75: A7           ???  
4B76: 58           CLI  
4B77: A7           ???  
4B78: 58           CLI  
4B79: A7           ???  
4B7A: 58           CLI  
4B7B: A7           ???  
4B7C: 58           CLI  
4B7D: A7           ???  
4B7E: 58           CLI  
4B7F: A7           ???  
4B80: 58           CLI  
4B81: A7           ???  
4B82: 58           CLI  
4B83: A7           ???  
4B84: 58           CLI  
4B85: A7           ???  
4B86: 58           CLI  
4B87: A7           ???  
4B88: 58           CLI  
4B89: A7           ???  
4B8A: 58           CLI  
4B8B: A7           ???  
4B8C: DD FF 58     CMP  $58FF,X
4B8F: 87           ???  
4B90: 58           CLI  
4B91: 6C 58 A7     JMP  ($A758)
4B94: 58           CLI  
4B95: A7           ???  
4B96: 58           CLI  
4B97: A7           ???  
4B98: 58           CLI  
4B99: A7           ???  
4B9A: 58           CLI  
4B9B: A7           ???  
4B9C: 58           CLI  
4B9D: A7           ???  
4B9E: 58           CLI  
4B9F: A7           ???  
4BA0: 58           CLI  
4BA1: A7           ???  
4BA2: 58           CLI  
4BA3: A7           ???  
4BA4: 58           CLI  
4BA5: A7           ???  
4BA6: 58           CLI  
4BA7: A7           ???  
4BA8: 58           CLI  
4BA9: A7           ???  
4BAA: 58           CLI  
4BAB: A7           ???  
4BAC: 58           CLI  
4BAD: A7           ???  
4BAE: 58           CLI  
4BAF: A7           ???  
4BB0: 58           CLI  
4BB1: A7           ???  
4BB2: 58           CLI  
4BB3: A7           ???  
4BB4: 58           CLI  
4BB5: A7           ???  
4BB6: 58           CLI  
4BB7: A7           ???  
4BB8: 58           CLI  
4BB9: A7           ???  
4BBA: 58           CLI  
4BBB: A7           ???  
4BBC: 58           CLI  
4BBD: A7           ???  
4BBE: 58           CLI  
4BBF: A7           ???  
4BC0: 58           CLI  
4BC1: A7           ???  
4BC2: 58           CLI  
4BC3: A7           ???  
4BC4: 58           CLI  
4BC5: A7           ???  
4BC6: 58           CLI  
4BC7: A7           ???  
4BC8: 58           CLI  
4BC9: A7           ???  
4BCA: 58           CLI  
4BCB: A7           ???  
4BCC: 58           CLI  
4BCD: FF           ???  
4BCE: 58           CLI  
4BCF: A7           ???  
4BD0: 58           CLI  
4BD1: A7           ???  
4BD2: 10 FF        BPL  $4BD3
4BD4: 00           BRK  
4BD5: FF           ???  
4BD6: 00           BRK  
4BD7: FF           ???  
4BD8: 00           BRK  
4BD9: FF           ???  
4BDA: 00           BRK  
4BDB: FF           ???  
4BDC: 00           BRK  
4BDD: FF           ???  
4BDE: 00           BRK  
4BDF: FF           ???  
4BE0: 00           BRK  
4BE1: FF           ???  
4BE2: A5 FF        LDA  $FF
4BE4: 00           BRK  
4BE5: FF           ???  
4BE6: 00           BRK  
4BE7: FF           ???  
4BE8: 00           BRK  
4BE9: FF           ???  
4BEA: 00           BRK  
4BEB: FD 00 FF     SBC  $FF00,X
4BEE: 00           BRK  
4BEF: FF           ???  
4BF0: 00           BRK  
4BF1: FF           ???  
4BF2: 00           BRK  
4BF3: FF           ???  
4BF4: 00           BRK  
4BF5: FF           ???  
4BF6: 00           BRK  
4BF7: FF           ???  
4BF8: 00           BRK  
4BF9: FF           ???  
4BFA: 00           BRK  
4BFB: FF           ???  
4BFC: 00           BRK  
4BFD: FF           ???  
4BFE: 00           BRK  
4BFF: FF           ???  
4C00: 00           BRK  
4C01: FF           ???  
4C02: 00           BRK  
4C03: FF           ???  
4C04: 00           BRK  
4C05: FF           ???  
4C06: 00           BRK  
4C07: FF           ???  
4C08: 00           BRK  
4C09: FF           ???  
4C0A: 00           BRK  
4C0B: FF           ???  
4C0C: 00           BRK  
4C0D: BB           ???  
4C0E: D9 FF 58     CMP  $58FF,Y
4C11: F7           ???  
4C12: 00           BRK  
4C13: FF           ???  
4C14: 00           BRK  
4C15: FF           ???  
4C16: 00           BRK  
4C17: FF           ???  
4C18: 00           BRK  
4C19: FF           ???  
4C1A: 00           BRK  
4C1B: FF           ???  
4C1C: 00           BRK  
4C1D: FF           ???  
4C1E: 00           BRK  
4C1F: FF           ???  
4C20: 00           BRK  
4C21: FF           ???  
4C22: 00           BRK  
4C23: FF           ???  
4C24: 00           BRK  
4C25: FF           ???  
4C26: 00           BRK  
4C27: FF           ???  
4C28: 00           BRK  
4C29: FF           ???  
4C2A: 00           BRK  
4C2B: FF           ???  
4C2C: 00           BRK  
4C2D: FF           ???  
4C2E: 00           BRK  
4C2F: FF           ???  
4C30: 00           BRK  
4C31: FF           ???  
4C32: 00           BRK  
4C33: FF           ???  
4C34: 00           BRK  
4C35: FF           ???  
4C36: 00           BRK  
4C37: FF           ???  
4C38: 00           BRK  
4C39: FF           ???  
4C3A: 00           BRK  
4C3B: FF           ???  
4C3C: 00           BRK  
4C3D: FF           ???  
4C3E: 00           BRK  
4C3F: FF           ???  
4C40: 00           BRK  
4C41: FF           ???  
4C42: 00           BRK  
4C43: FF           ???  
4C44: 00           BRK  
4C45: FF           ???  
4C46: 00           BRK  
4C47: FF           ???  
4C48: 00           BRK  
4C49: FF           ???  
4C4A: 00           BRK  
4C4B: FF           ???  
4C4C: 00           BRK  
4C4D: FF           ???  
4C4E: CF           ???  
4C4F: 04           ???  
4C50: 58           CLI  
4C51: 48           PHA  
4C52: A7           ???  
4C53: 58           CLI  
4C54: A7           ???  
4C55: 58           CLI  
4C56: A7           ???  
4C57: 58           CLI  
4C58: A7           ???  
4C59: 58           CLI  
4C5A: A7           ???  
4C5B: 58           CLI  
4C5C: A7           ???  
4C5D: 58           CLI  
4C5E: A7           ???  
4C5F: 58           CLI  
4C60: FF           ???  
4C61: 58           CLI  
4C62: A7           ???  
4C63: 58           CLI  
4C64: A7           ???  
4C65: 58           CLI  
4C66: A7           ???  
4C67: 58           CLI  
4C68: A7           ???  
4C69: 58           CLI  
4C6A: A7           ???  
4C6B: 58           CLI  
4C6C: FF           ???  
4C6D: 58           CLI  
4C6E: A7           ???  
4C6F: 58           CLI  
4C70: A7           ???  
4C71: 58           CLI  
4C72: A7           ???  
4C73: 58           CLI  
4C74: A7           ???  
4C75: 58           CLI  
4C76: A7           ???  
4C77: 58           CLI  
4C78: A7           ???  
4C79: 58           CLI  
4C7A: A7           ???  
4C7B: 58           CLI  
4C7C: A7           ???  
4C7D: 58           CLI  
4C7E: A7           ???  
4C7F: 58           CLI  
4C80: A7           ???  
4C81: 58           CLI  
4C82: A7           ???  
4C83: 58           CLI  
4C84: A7           ???  
4C85: 58           CLI  
4C86: A7           ???  
4C87: 58           CLI  
4C88: A7           ???  
4C89: 58           CLI  
4C8A: A7           ???  
4C8B: DF           ???  
4C8C: FF           ???  
4C8D: 58           CLI  
4C8E: 87           ???  
4C8F: 58           CLI  
4C90: 6C 58 A7     JMP  ($A758)
4C93: 58           CLI  
4C94: A7           ???  
4C95: 58           CLI  
4C96: A7           ???  
4C97: 58           CLI  
4C98: A7           ???  
4C99: 58           CLI  
4C9A: A7           ???  
4C9B: 58           CLI  
4C9C: A7           ???  
4C9D: 58           CLI  
4C9E: A7           ???  
4C9F: 58           CLI  
4CA0: A7           ???  
4CA1: 58           CLI  
4CA2: A7           ???  
4CA3: 58           CLI  
4CA4: A7           ???  
4CA5: 58           CLI  
4CA6: A7           ???  
4CA7: 58           CLI  
4CA8: A7           ???  
4CA9: 58           CLI  
4CAA: A7           ???  
4CAB: 58           CLI  
4CAC: A7           ???  
4CAD: 58           CLI  
4CAE: A7           ???  
4CAF: 58           CLI  
4CB0: A7           ???  
4CB1: 58           CLI  
4CB2: A7           ???  
4CB3: 58           CLI  
4CB4: A7           ???  
4CB5: 58           CLI  
4CB6: A7           ???  
4CB7: 58           CLI  
4CB8: A7           ???  
4CB9: 58           CLI  
4CBA: A7           ???  
4CBB: 58           CLI  
4CBC: A7           ???  
4CBD: 58           CLI  
4CBE: A7           ???  
4CBF: 58           CLI  
4CC0: A7           ???  
4CC1: 58           CLI  
4CC2: A7           ???  
4CC3: 58           CLI  
4CC4: A7           ???  
4CC5: 58           CLI  
4CC6: A7           ???  
4CC7: 58           CLI  
4CC8: A7           ???  
4CC9: 58           CLI  
4CCA: A7           ???  
4CCB: 58           CLI  
4CCC: FF           ???  
4CCD: 58           CLI  
4CCE: A7           ???  
4CCF: 58           CLI  
4CD0: A7           ???  
4CD1: 10 FF        BPL  $4CD2
4CD3: 00           BRK  
4CD4: FF           ???  
4CD5: 00           BRK  
4CD6: FF           ???  
4CD7: 00           BRK  
4CD8: FF           ???  
4CD9: 00           BRK  
4CDA: FF           ???  
4CDB: 00           BRK  
4CDC: FF           ???  
4CDD: 00           BRK  
4CDE: FF           ???  
4CDF: 00           BRK  
4CE0: FF           ???  
4CE1: A5 FF        LDA  $FF
4CE3: 00           BRK  
4CE4: FF           ???  
4CE5: 00           BRK  
4CE6: FF           ???  
4CE7: 00           BRK  
4CE8: FF           ???  
4CE9: 00           BRK  
4CEA: F9 00 FF     SBC  $FF00,Y
4CED: 00           BRK  
4CEE: FF           ???  
4CEF: 00           BRK  
4CF0: FF           ???  
4CF1: 00           BRK  
4CF2: FF           ???  
4CF3: 00           BRK  
4CF4: FF           ???  
4CF5: 00           BRK  
4CF6: FF           ???  
4CF7: 00           BRK  
4CF8: FF           ???  
4CF9: 00           BRK  
4CFA: FF           ???  
4CFB: 00           BRK  
4CFC: FF           ???  
4CFD: 00           BRK  
4CFE: FF           ???  
4CFF: 00           BRK  
4D00: FF           ???  
4D01: 00           BRK  
4D02: FF           ???  
4D03: 00           BRK  
4D04: FF           ???  
4D05: 00           BRK  
4D06: FF           ???  
4D07: 00           BRK  
4D08: FF           ???  
4D09: 00           BRK  
4D0A: FF           ???  
4D0B: 00           BRK  
4D0C: FB           ???  
4D0D: D9 FF 58     CMP  $58FF,Y
4D10: F7           ???  
4D11: 00           BRK  
4D12: FF           ???  
4D13: 00           BRK  
4D14: FF           ???  
4D15: 00           BRK  
4D16: FF           ???  
4D17: 00           BRK  
4D18: FF           ???  
4D19: 00           BRK  
4D1A: FF           ???  
4D1B: 00           BRK  
4D1C: FF           ???  
4D1D: 00           BRK  
4D1E: FF           ???  
4D1F: 00           BRK  
4D20: FF           ???  
4D21: 00           BRK  
4D22: FF           ???  
4D23: 00           BRK  
4D24: FF           ???  
4D25: 00           BRK  
4D26: FF           ???  
4D27: 00           BRK  
4D28: FF           ???  
4D29: 00           BRK  
4D2A: FF           ???  
4D2B: 00           BRK  
4D2C: FF           ???  
4D2D: 00           BRK  
4D2E: FF           ???  
4D2F: 00           BRK  
4D30: FF           ???  
4D31: 00           BRK  
4D32: FF           ???  
4D33: 00           BRK  
4D34: FF           ???  
4D35: 00           BRK  
4D36: FF           ???  
4D37: 00           BRK  
4D38: FF           ???  
4D39: 00           BRK  
4D3A: FF           ???  
4D3B: 00           BRK  
4D3C: FF           ???  
4D3D: 00           BRK  
4D3E: FF           ???  
4D3F: 00           BRK  
4D40: FF           ???  
4D41: 00           BRK  
4D42: FF           ???  
4D43: 00           BRK  
4D44: FF           ???  
4D45: 00           BRK  
4D46: FF           ???  
4D47: 00           BRK  
4D48: FF           ???  
4D49: 00           BRK  
4D4A: FF           ???  
4D4B: 00           BRK  
4D4C: FF           ???  
4D4D: CF           ???  
4D4E: 05 58        ORA  $58
4D50: A7           ???  
4D51: 58           CLI  
4D52: A7           ???  
4D53: 58           CLI  
4D54: A7           ???  
4D55: 58           CLI  
4D56: A7           ???  
4D57: 58           CLI  
4D58: A7           ???  
4D59: 58           CLI  
4D5A: A7           ???  
4D5B: 58           CLI  
4D5C: A7           ???  
4D5D: 58           CLI  
4D5E: FF           ???  
4D5F: 58           CLI  
4D60: A7           ???  
4D61: 58           CLI  
4D62: A7           ???  
4D63: 58           CLI  
4D64: A7           ???  
4D65: 58           CLI  
4D66: A7           ???  
4D67: 58           CLI  
4D68: A7           ???  
4D69: 58           CLI  
4D6A: FF           ???  
4D6B: 58           CLI  
4D6C: A7           ???  
4D6D: 58           CLI  
4D6E: A7           ???  
4D6F: 58           CLI  
4D70: A7           ???  
4D71: 58           CLI  
4D72: A7           ???  
4D73: 58           CLI  
4D74: A7           ???  
4D75: 58           CLI  
4D76: A7           ???  
4D77: 58           CLI  
4D78: A7           ???  
4D79: 58           CLI  
4D7A: A7           ???  
4D7B: 58           CLI  
4D7C: A7           ???  
4D7D: 58           CLI  
4D7E: A7           ???  
4D7F: 58           CLI  
4D80: A7           ???  
4D81: 58           CLI  
4D82: A7           ???  
4D83: 58           CLI  
4D84: A7           ???  
4D85: 58           CLI  
4D86: A7           ???  
4D87: 58           CLI  
4D88: A7           ???  
4D89: 7C           ???  
4D8A: FF           ???  
4D8B: 58           CLI  
4D8C: 87           ???  
4D8D: 58           CLI  
4D8E: 6C 58 A7     JMP  ($A758)
4D91: 58           CLI  
4D92: A7           ???  
4D93: 58           CLI  
4D94: A7           ???  
4D95: 58           CLI  
4D96: A7           ???  
4D97: 58           CLI  
4D98: A7           ???  
4D99: 58           CLI  
4D9A: A7           ???  
4D9B: 58           CLI  
4D9C: A7           ???  
4D9D: 58           CLI  
4D9E: A7           ???  
4D9F: 58           CLI  
4DA0: A7           ???  
4DA1: 58           CLI  
4DA2: A7           ???  
4DA3: 58           CLI  
4DA4: A7           ???  
4DA5: 58           CLI  
4DA6: A7           ???  
4DA7: 58           CLI  
4DA8: A7           ???  
4DA9: 58           CLI  
4DAA: A7           ???  
4DAB: 58           CLI  
4DAC: A7           ???  
4DAD: 58           CLI  
4DAE: A7           ???  
4DAF: 58           CLI  
4DB0: A7           ???  
4DB1: 58           CLI  
4DB2: A7           ???  
4DB3: 58           CLI  
4DB4: A7           ???  
4DB5: 58           CLI  
4DB6: A7           ???  
4DB7: 58           CLI  
4DB8: A7           ???  
4DB9: 58           CLI  
4DBA: A7           ???  
4DBB: 58           CLI  
4DBC: A7           ???  
4DBD: 58           CLI  
4DBE: A7           ???  
4DBF: 58           CLI  
4DC0: A7           ???  
4DC1: 58           CLI  
4DC2: A7           ???  
4DC3: 58           CLI  
4DC4: A7           ???  
4DC5: 58           CLI  
4DC6: A7           ???  
4DC7: 58           CLI  
4DC8: A7           ???  
4DC9: 58           CLI  
4DCA: FF           ???  
4DCB: 58           CLI  
4DCC: A7           ???  
4DCD: 58           CLI  
4DCE: A7           ???  
4DCF: 10 FF        BPL  $4DD0
4DD1: 00           BRK  
4DD2: FF           ???  
4DD3: 00           BRK  
4DD4: FF           ???  
4DD5: 00           BRK  
4DD6: FF           ???  
4DD7: 00           BRK  
4DD8: FF           ???  
4DD9: 00           BRK  
4DDA: FF           ???  
4DDB: 00           BRK  
4DDC: FF           ???  
4DDD: 00           BRK  
4DDE: FF           ???  
4DDF: A5 FF        LDA  $FF
4DE1: 00           BRK  
4DE2: FF           ???  
4DE3: 00           BRK  
4DE4: FF           ???  
4DE5: 00           BRK  
4DE6: FF           ???  
4DE7: 00           BRK  
4DE8: FD 00 FF     SBC  $FF00,X
4DEB: 00           BRK  
4DEC: FF           ???  
4DED: 00           BRK  
4DEE: FF           ???  
4DEF: 00           BRK  
4DF0: FF           ???  
4DF1: 00           BRK  
4DF2: FF           ???  
4DF3: 00           BRK  
4DF4: FF           ???  
4DF5: 00           BRK  
4DF6: FF           ???  
4DF7: 00           BRK  
4DF8: FF           ???  
4DF9: 00           BRK  
4DFA: FF           ???  
4DFB: 00           BRK  
4DFC: FF           ???  
4DFD: 00           BRK  
4DFE: FF           ???  
4DFF: 00           BRK  
4E00: FF           ???  
4E01: 00           BRK  
4E02: FF           ???  
4E03: 00           BRK  
4E04: FF           ???  
4E05: 00           BRK  
4E06: FF           ???  
4E07: 00           BRK  
4E08: FF           ???  
4E09: 00           BRK  
4E0A: FB           ???  
4E0B: D9 FF 58     CMP  $58FF,Y
4E0E: F7           ???  
4E0F: 00           BRK  
4E10: FF           ???  
4E11: 00           BRK  
4E12: FF           ???  
4E13: 00           BRK  
4E14: FF           ???  
4E15: 00           BRK  
4E16: FF           ???  
4E17: 00           BRK  
4E18: FF           ???  
4E19: 00           BRK  
4E1A: FF           ???  
4E1B: 00           BRK  
4E1C: FF           ???  
4E1D: 00           BRK  
4E1E: FF           ???  
4E1F: 00           BRK  
4E20: FF           ???  
4E21: 00           BRK  
4E22: FF           ???  
4E23: 00           BRK  
4E24: FF           ???  
4E25: 00           BRK  
4E26: FF           ???  
4E27: 00           BRK  
4E28: FF           ???  
4E29: 00           BRK  
4E2A: FF           ???  
4E2B: 00           BRK  
4E2C: FF           ???  
4E2D: 00           BRK  
4E2E: FF           ???  
4E2F: 00           BRK  
4E30: FF           ???  
4E31: 00           BRK  
4E32: FF           ???  
4E33: 00           BRK  
4E34: FF           ???  
4E35: 00           BRK  
4E36: FF           ???  
4E37: 00           BRK  
4E38: FF           ???  
4E39: 00           BRK  
4E3A: FF           ???  
4E3B: 00           BRK  
4E3C: FF           ???  
4E3D: 00           BRK  
4E3E: FF           ???  
4E3F: 00           BRK  
4E40: FF           ???  
4E41: 00           BRK  
4E42: FF           ???  
4E43: 00           BRK  
4E44: FF           ???  
4E45: 00           BRK  
4E46: FF           ???  
4E47: 00           BRK  
4E48: FF           ???  
4E49: 00           BRK  
4E4A: FF           ???  
4E4B: CF           ???  
4E4C: 04           ???  
4E4D: 58           CLI  
4E4E: 48           PHA  
4E4F: A7           ???  
4E50: 58           CLI  
4E51: A7           ???  
4E52: 58           CLI  
4E53: A7           ???  
4E54: 58           CLI  
4E55: A7           ???  
4E56: 58           CLI  
4E57: A7           ???  
4E58: 58           CLI  
4E59: A7           ???  
4E5A: 58           CLI  
4E5B: A7           ???  
4E5C: 58           CLI  
4E5D: FF           ???  
4E5E: 58           CLI  
4E5F: A7           ???  
4E60: 58           CLI  
4E61: A7           ???  
4E62: 58           CLI  
4E63: A7           ???  
4E64: 58           CLI  
4E65: A7           ???  
4E66: 58           CLI  
4E67: A7           ???  
4E68: 58           CLI  
4E69: FF           ???  
4E6A: 58           CLI  
4E6B: A7           ???  
4E6C: 58           CLI  
4E6D: A7           ???  
4E6E: 58           CLI  
4E6F: A7           ???  
4E70: 58           CLI  
4E71: A7           ???  
4E72: 58           CLI  
4E73: A7           ???  
4E74: 58           CLI  
4E75: A7           ???  
4E76: 58           CLI  
4E77: A7           ???  
4E78: 58           CLI  
4E79: A7           ???  
4E7A: 58           CLI  
4E7B: A7           ???  
4E7C: 58           CLI  
4E7D: A7           ???  
4E7E: 58           CLI  
4E7F: A7           ???  
4E80: 58           CLI  
4E81: A7           ???  
4E82: 58           CLI  
4E83: A7           ???  
4E84: 58           CLI  
4E85: A7           ???  
4E86: 58           CLI  
4E87: A7           ???  
4E88: 5E FF 58     LSR  $58FF,X
4E8B: 87           ???  
4E8C: 58           CLI  
4E8D: 6C 58 A7     JMP  ($A758)
4E90: 58           CLI  
4E91: A7           ???  
4E92: 58           CLI  
4E93: A7           ???  
4E94: 58           CLI  
4E95: A7           ???  
4E96: 58           CLI  
4E97: A7           ???  
4E98: 58           CLI  
4E99: A7           ???  
4E9A: 58           CLI  
4E9B: A7           ???  
4E9C: 58           CLI  
4E9D: A7           ???  
4E9E: 58           CLI  
4E9F: A7           ???  
4EA0: 58           CLI  
4EA1: A7           ???  
4EA2: 58           CLI  
4EA3: A7           ???  
4EA4: 58           CLI  
4EA5: A7           ???  
4EA6: 58           CLI  
4EA7: A7           ???  
4EA8: 58           CLI  
4EA9: A7           ???  
4EAA: 58           CLI  
4EAB: A7           ???  
4EAC: 58           CLI  
4EAD: A7           ???  
4EAE: 58           CLI  
4EAF: A7           ???  
4EB0: 58           CLI  
4EB1: A7           ???  
4EB2: 58           CLI  
4EB3: A7           ???  
4EB4: 58           CLI  
4EB5: A7           ???  
4EB6: 58           CLI  
4EB7: A7           ???  
4EB8: 58           CLI  
4EB9: A7           ???  
4EBA: 58           CLI  
4EBB: A7           ???  
4EBC: 58           CLI  
4EBD: A7           ???  
4EBE: 58           CLI  
4EBF: A7           ???  
4EC0: 58           CLI  
4EC1: A7           ???  
4EC2: 58           CLI  
4EC3: A7           ???  
4EC4: 58           CLI  
4EC5: A7           ???  
4EC6: 58           CLI  
4EC7: A7           ???  
4EC8: 58           CLI  
4EC9: FF           ???  
4ECA: 58           CLI  
4ECB: A7           ???  
4ECC: 58           CLI  
4ECD: A7           ???  
4ECE: 00           BRK  
4ECF: FF           ???  
4ED0: 00           BRK  
4ED1: FF           ???  
4ED2: 00           BRK  
4ED3: FF           ???  
4ED4: 00           BRK  
4ED5: FF           ???  
4ED6: 00           BRK  
4ED7: FF           ???  
4ED8: 00           BRK  
4ED9: FF           ???  
4EDA: 00           BRK  
4EDB: FF           ???  
4EDC: 00           BRK  
4EDD: FF           ???  
4EDE: A5 FF        LDA  $FF
4EE0: 00           BRK  
4EE1: FF           ???  
4EE2: 00           BRK  
4EE3: FF           ???  
4EE4: 00           BRK  
4EE5: FF           ???  
4EE6: 00           BRK  
4EE7: F9 00 FF     SBC  $FF00,Y
4EEA: 00           BRK  
4EEB: FF           ???  
4EEC: 00           BRK  
4EED: FF           ???  
4EEE: 00           BRK  
4EEF: FF           ???  
4EF0: 00           BRK  
4EF1: FF           ???  
4EF2: 00           BRK  
4EF3: FF           ???  
4EF4: 00           BRK  
4EF5: FF           ???  
4EF6: 00           BRK  
4EF7: FF           ???  
4EF8: 00           BRK  
4EF9: FF           ???  
4EFA: 00           BRK  
4EFB: FF           ???  
4EFC: 00           BRK  
4EFD: FF           ???  
4EFE: 00           BRK  
4EFF: FF           ???  
4F00: 00           BRK  
4F01: FF           ???  
4F02: 00           BRK  
4F03: FF           ???  
4F04: 00           BRK  
4F05: FF           ???  
4F06: 00           BRK  
4F07: FF           ???  
4F08: 00           BRK  
4F09: FB           ???  
4F0A: D9 FF 58     CMP  $58FF,Y
4F0D: F7           ???  
4F0E: 00           BRK  
4F0F: FF           ???  
4F10: 00           BRK  
4F11: FF           ???  
4F12: 00           BRK  
4F13: FF           ???  
4F14: 00           BRK  
4F15: FF           ???  
4F16: 00           BRK  
4F17: FF           ???  
4F18: 00           BRK  
4F19: FF           ???  
4F1A: 00           BRK  
4F1B: FF           ???  
4F1C: 00           BRK  
4F1D: FF           ???  
4F1E: 00           BRK  
4F1F: FF           ???  
4F20: 00           BRK  
4F21: FF           ???  
4F22: 00           BRK  
4F23: FF           ???  
4F24: 00           BRK  
4F25: FF           ???  
4F26: 00           BRK  
4F27: FF           ???  
4F28: 00           BRK  
4F29: FF           ???  
4F2A: 00           BRK  
4F2B: FF           ???  
4F2C: 00           BRK  
4F2D: FF           ???  
4F2E: 00           BRK  
4F2F: FF           ???  
4F30: 00           BRK  
4F31: FF           ???  
4F32: 00           BRK  
4F33: FF           ???  
4F34: 00           BRK  
4F35: FF           ???  
4F36: 00           BRK  
4F37: FF           ???  
4F38: 00           BRK  
4F39: FF           ???  
4F3A: 00           BRK  
4F3B: FF           ???  
4F3C: 00           BRK  
4F3D: FF           ???  
4F3E: 00           BRK  
4F3F: FF           ???  
4F40: 00           BRK  
4F41: FF           ???  
4F42: 00           BRK  
4F43: FF           ???  
4F44: 00           BRK  
4F45: FF           ???  
4F46: 00           BRK  
4F47: FF           ???  
4F48: 00           BRK  
4F49: FF           ???  
4F4A: CF           ???  
4F4B: 04           ???  
4F4C: 58           CLI  
4F4D: 00           BRK  
4F4E: 20 00 00     JSR  $0000
4F51: 28           PLP  
4F52: 00           BRK  
4F53: 00           BRK  
4F54: 2B           ???  
4F55: 00           BRK  
4F56: 00           BRK  
4F57: 3B           ???  
4F58: 00           BRK  
4F59: 00           BRK  
4F5A: 33           ???  
4F5B: 80           ???  
4F5C: 00           BRK  
4F5D: 33           ???  
4F5E: B0 00        BCS  $4F60
4F60: 30 B0        BMI  $4F12
4F62: 00           BRK  
4F63: 30 38        BMI  $4F9D
4F65: 00           BRK  
4F66: 30 3A        BMI  $4FA2
4F68: 00           BRK  
4F69: 30 0A        BMI  $4F75
4F6B: FF           ???  
4F6C: F0 0A        BEQ  $4F78
4F6E: 00           BRK  
4F6F: 00           BRK  
4F70: 02           ???  
4F71: 00           BRK  
4F72: 00           BRK  
4F73: 03           ???  
4F74: 00           BRK  
4F75: 00           BRK  
4F76: 03           ???  
4F77: 00           BRK  
4F78: 00           BRK  
4F79: 03           ???  
4F7A: 00           BRK  
4F7B: 00           BRK  
4F7C: 03           ???  
4F7D: 00           BRK  
4F7E: 00           BRK  
4F7F: 03           ???  
4F80: 00           BRK  
4F81: 00           BRK  
4F82: 03           ???  
4F83: 00           BRK  
4F84: 0F           ???  
4F85: FF           ???  
4F86: BF           ???  
4F87: 07           ???  
4F88: C0 00        CPY  #$00
4F8A: 00           BRK  
4F8B: C0 00        CPY  #$00
4F8D: 00           BRK  
4F8E: C0 00        CPY  #$00
4F90: 00           BRK  
4F91: C0 00        CPY  #$00
4F93: 00           BRK  
4F94: FF           ???  
4F95: FE 80 00     INC  $0080,X
4F98: 02           ???  
4F99: 80           ???  
4F9A: 00           BRK  
4F9B: 02           ???  
4F9C: 80           ???  
4F9D: 00           BRK  
4F9E: 02           ???  
4F9F: 80           ???  
4FA0: 00           BRK  
4FA1: 00           BRK  
4FA2: A0 00        LDY  #$00
4FA4: 00           BRK  
4FA5: A0 00        LDY  #$00
4FA7: 00           BRK  
4FA8: F0 00        BEQ  $4FAA
4FAA: 00           BRK  
4FAB: A0 00        LDY  #$00
4FAD: 00           BRK  
4FAE: A0 00        LDY  #$00
4FB0: 00           BRK  
4FB1: A0 00        LDY  #$00
4FB3: 00           BRK  
4FB4: F0 00        BEQ  $4FB6
4FB6: 00           BRK  
4FB7: A0 0C        LDY  #$0C
4FB9: 00           BRK  
4FBA: A0 0C        LDY  #$0C
4FBC: 00           BRK  
4FBD: 28           PLP  
4FBE: 0C           ???  
4FBF: 00           BRK  
4FC0: 28           PLP  
4FC1: 0C           ???  
4FC2: 00           BRK  
4FC3: 28           PLP  
4FC4: 0F           ???  
4FC5: FF           ???  
4FC6: E8           INX  
4FC7: 00           BRK  
4FC8: C0 00        CPY  #$00
4FCA: 00           BRK  
4FCB: C0 00        CPY  #$00
4FCD: 00           BRK  
4FCE: C0 00        CPY  #$00
4FD0: 00           BRK  
4FD1: C0 00        CPY  #$00
4FD3: 00           BRK  
4FD4: C0 00        CPY  #$00
4FD6: 00           BRK  
4FD7: C0 00        CPY  #$00
4FD9: 00           BRK  
4FDA: C0 00        CPY  #$00
4FDC: 00           BRK  
4FDD: C0 00        CPY  #$00
4FDF: 00           BRK  
4FE0: C0 00        CPY  #$00
4FE2: 00           BRK  
4FE3: C0 00        CPY  #$00
4FE5: 00           BRK  
4FE6: C0 00        CPY  #$00
4FE8: 00           BRK  
4FE9: C0 00        CPY  #$00
4FEB: 00           BRK  
4FEC: C0 00        CPY  #$00
4FEE: 00           BRK  
4FEF: C0 00        CPY  #$00
4FF1: 00           BRK  
4FF2: C0 00        CPY  #$00
4FF4: 00           BRK  
4FF5: C0 00        CPY  #$00
4FF7: 00           BRK  
4FF8: C0 00        CPY  #$00
4FFA: 00           BRK  
4FFB: C0 00        CPY  #$00
4FFD: 00           BRK  
4FFE: C0 00        CPY  #$00
5000: 00           BRK  
5001: C0 00        CPY  #$00
5003: 00           BRK  
5004: C0 BF        CPY  #$BF
5006: 03           ???  
5007: E0 00        CPX  #$00
5009: 00           BRK  
500A: E0 00        CPX  #$00
500C: 00           BRK  
500D: C8           INY  
500E: 00           BRK  
500F: 00           BRK  
5010: C8           INY  
5011: 00           BRK  
5012: 00           BRK  
5013: C2           ???  
5014: 00           BRK  
5015: 00           BRK  
5016: C2           ???  
5017: 00           BRK  
5018: 00           BRK  
5019: C0 80        CPY  #$80
501B: 00           BRK  
501C: C0 80        CPY  #$80
501E: 00           BRK  
501F: C0 20        CPY  #$20
5021: 00           BRK  
5022: C0 20        CPY  #$20
5024: 00           BRK  
5025: C0 08        CPY  #$08
5027: 00           BRK  
5028: C0 08        CPY  #$08
502A: 00           BRK  
502B: C0 02        CPY  #$02
502D: 00           BRK  
502E: C0 02        CPY  #$02
5030: 00           BRK  
5031: C0 00        CPY  #$00
5033: 80           ???  
5034: C0 00        CPY  #$00
5036: 80           ???  
5037: C0 00        CPY  #$00
5039: 20 C0 00     JSR  $00C0
503C: 20 C0 00     JSR  $00C0
503F: 08           PHP  
5040: C0 00        CPY  #$00
5042: 08           PHP  
5043: C0 00        CPY  #$00
5045: 02           ???  
5046: 00           BRK  
5047: E0 00        CPX  #$00
5049: 00           BRK  
504A: E0 00        CPX  #$00
504C: 00           BRK  
504D: E0 00        CPX  #$00
504F: 00           BRK  
5050: E0 00        CPX  #$00
5052: 00           BRK  
5053: C8           INY  
5054: 00           BRK  
5055: 00           BRK  
5056: C8           INY  
5057: 00           BRK  
5058: 00           BRK  
5059: C8           INY  
505A: 00           BRK  
505B: 00           BRK  
505C: C8           INY  
505D: 00           BRK  
505E: 00           BRK  
505F: C2           ???  
5060: 00           BRK  
5061: 00           BRK  
5062: C2           ???  
5063: 00           BRK  
5064: 00           BRK  
5065: C2           ???  
5066: 00           BRK  
5067: 00           BRK  
5068: C2           ???  
5069: 00           BRK  
506A: 00           BRK  
506B: C0 80        CPY  #$80
506D: 00           BRK  
506E: C0 80        CPY  #$80
5070: 00           BRK  
5071: C0 80        CPY  #$80
5073: 00           BRK  
5074: C0 80        CPY  #$80
5076: 00           BRK  
5077: C0 20        CPY  #$20
5079: 00           BRK  
507A: C0 20        CPY  #$20
507C: 00           BRK  
507D: C0 08        CPY  #$08
507F: 00           BRK  
5080: C0 08        CPY  #$08
5082: 00           BRK  
5083: C0 02        CPY  #$02
5085: BF           ???  
5086: 04           ???  
5087: 0F           ???  
5088: 00           BRK  
5089: 00           BRK  
508A: 3F           ???  
508B: 00           BRK  
508C: 00           BRK  
508D: FF           ???  
508E: 00           BRK  
508F: 00           BRK  
5090: FF           ???  
5091: 00           BRK  
5092: 00           BRK  
5093: F7           ???  
5094: 00           BRK  
5095: 00           BRK  
5096: F5 00        SBC  $00,X
5098: 50 F5        BVC  $508F
509A: 00           BRK  
509B: 50 35        BVC  $50D2
509D: 00           BRK  
509E: DC           ???  
509F: 3A           ???  
50A0: 00           BRK  
50A1: 14           ???  
50A2: D6 00        DEC  $00,X
50A4: 17           ???  
50A5: 56 00        LSR  $00,X
50A7: 35 56        AND  $56,X
50A9: 00           BRK  
50AA: 05 5A        ORA  $5A
50AC: 00           BRK  
50AD: 0D 6A 00     ORA  $006A
50B0: 03           ???  
50B1: EA           NOP  
50B2: 00           BRK  
50B3: 00           BRK  
50B4: EA           NOP  
50B5: 00           BRK  
50B6: 00           BRK  
50B7: EA           NOP  
50B8: 00           BRK  
50B9: 00           BRK  
50BA: EA           NOP  
50BB: 00           BRK  
50BC: 00           BRK  
50BD: EA           NOP  
50BE: 00           BRK  
50BF: 00           BRK  
50C0: EA           NOP  
50C1: 00           BRK  
50C2: 00           BRK  
50C3: FF           ???  
50C4: 00           BRK  
50C5: F0 00        BEQ  $50C7
50C7: 00           BRK  
50C8: FC           ???  
50C9: 00           BRK  
50CA: 00           BRK  
50CB: 5C           ???  
50CC: 00           BRK  
50CD: 00           BRK  
50CE: 7C           ???  
50CF: 00           BRK  
50D0: 00           BRK  
50D1: 57           ???  
50D2: 00           BRK  
50D3: 00           BRK  
50D4: 75 00        ADC  $00,X
50D6: 00           BRK  
50D7: 7F           ???  
50D8: 00           BRK  
50D9: 00           BRK  
50DA: 5C           ???  
50DB: 00           BRK  
50DC: 00           BRK  
50DD: B0 00        BCS  $50DF
50DF: 00           BRK  
50E0: B0 00        BCS  $50E2
50E2: 00           BRK  
50E3: AC 00 00     LDY  $0000
50E6: AC 70 00     LDY  $0070
50E9: AC 50 00     LDY  $0050
50EC: AF           ???  
50ED: 50 00        BVC  $50EF
50EF: AD 70 00     LDA  $0070
50F2: AD C0 00     LDA  $00C0
50F5: B7           ???  
50F6: 00           BRK  
50F7: 00           BRK  
50F8: BC 00 00     LDY  $0000,X
50FB: B0 00        BCS  $50FD
50FD: 00           BRK  
50FE: B0 00        BCS  $5100
5100: 00           BRK  
5101: B0 BF        BCS  $50C2
5103: 03           ???  
5104: F0 00        BEQ  $5106
5106: 00           BRK  
5107: FC           ???  
5108: 00           BRK  
5109: 00           BRK  
510A: 5C           ???  
510B: 00           BRK  
510C: 00           BRK  
510D: 7C           ???  
510E: 00           BRK  
510F: 00           BRK  
5110: 57           ???  
5111: 00           BRK  
5112: 00           BRK  
5113: 75 00        ADC  $00,X
5115: 00           BRK  
5116: 7F           ???  
5117: 00           BRK  
5118: 00           BRK  
5119: 5C           ???  
511A: 00           BRK  
511B: 00           BRK  
511C: B0 00        BCS  $511E
511E: 00           BRK  
511F: B0 00        BCS  $5121
5121: 00           BRK  
5122: AC 00 00     LDY  $0000
5125: AC 00 00     LDY  $0000
5128: AC 00 00     LDY  $0000
512B: AC 00 00     LDY  $0000
512E: AC 00 00     LDY  $0000
5131: AD 00 00     LDA  $0000
5134: AD 50 00     LDA  $0050
5137: AD 70 00     LDA  $0070
513A: B3           ???  
513B: 50 00        BVC  $513D
513D: B0 F0        BCS  $512F
513F: 00           BRK  
5140: F0 BF        BEQ  $5101
5142: 03           ???  
5143: F0 00        BEQ  $5145
5145: 00           BRK  
5146: FC           ???  
5147: 00           BRK  
5148: 00           BRK  
5149: 5C           ???  
514A: 00           BRK  
514B: 00           BRK  
514C: 7C           ???  
514D: 00           BRK  
514E: 00           BRK  
514F: 57           ???  
5150: 00           BRK  
5151: 00           BRK  
5152: 75 00        ADC  $00,X
5154: 00           BRK  
5155: 7F           ???  
5156: 00           BRK  
5157: 00           BRK  
5158: 5C           ???  
5159: 00           BRK  
515A: 00           BRK  
515B: B0 00        BCS  $515D
515D: 00           BRK  
515E: B0 00        BCS  $5160
5160: 00           BRK  
5161: AC 00 00     LDY  $0000
5164: AC 00 00     LDY  $0000
5167: AC 00 00     LDY  $0000
516A: AC 00 00     LDY  $0000
516D: AC 00 00     LDY  $0000
5170: AC 00 00     LDY  $0000
5173: AC 00 00     LDY  $0000
5176: B7           ???  
5177: 00           BRK  
5178: 00           BRK  
5179: B7           ???  
517A: 00           BRK  
517B: 00           BRK  
517C: B7           ???  
517D: 00           BRK  
517E: 00           BRK  
517F: FC           ???  
5180: BF           ???  
5181: 0B           ???  
5182: 01 00        ORA  ($00,X)
5184: 00           BRK  
5185: 02           ???  
5186: 00           BRK  
5187: 00           BRK  
5188: 04           ???  
5189: 00           BRK  
518A: 00           BRK  
518B: 08           PHP  
518C: 00           BRK  
518D: 00           BRK  
518E: 10 00        BPL  $5190
5190: 00           BRK  
5191: 20 00 00     JSR  $0000
5194: 40           RTI  
5195: 00           BRK  
5196: 00           BRK  
5197: 80           ???  
5198: 00           BRK  
5199: 01 00        ORA  ($00,X)
519B: 00           BRK  
519C: 02           ???  
519D: 00           BRK  
519E: 00           BRK  
519F: 04           ???  
51A0: 00           BRK  
51A1: 00           BRK  
51A2: 08           PHP  
51A3: 00           BRK  
51A4: 00           BRK  
51A5: 10 00        BPL  $51A7
51A7: 00           BRK  
51A8: 20 00 00     JSR  $0000
51AB: 40           RTI  
51AC: 00           BRK  
51AD: 00           BRK  
51AE: 80           ???  
51AF: BF           ???  
51B0: 25 06        AND  $06
51B2: 00           BRK  
51B3: 00           BRK  
51B4: 18           CLC  
51B5: 00           BRK  
51B6: 00           BRK  
51B7: E0 00        CPX  #$00
51B9: 03           ???  
51BA: 00           BRK  
51BB: 00           BRK  
51BC: 1C           ???  
51BD: 00           BRK  
51BE: 00           BRK  
51BF: 60           RTS  
51C0: 00           BRK  
51C1: 03           ???  
51C2: 80           ???  
51C3: 00           BRK  
51C4: 0C           ???  
51C5: 00           BRK  
51C6: 00           BRK  
51C7: 30 00        BMI  $51C9
51C9: 00           BRK  
51CA: C0 BF        CPY  #$BF
51CC: 33           ???  
51CD: CF           ???  
51CE: 03           ???  
51CF: FF           ???  
51D0: BF           ???  
51D1: 2B           ???  
51D2: 80           ???  
51D3: 00           BRK  
51D4: 00           BRK  
51D5: 60           RTS  
51D6: 00           BRK  
51D7: 00           BRK  
51D8: 18           CLC  
51D9: 00           BRK  
51DA: 00           BRK  
51DB: 07           ???  
51DC: BF           ???  
51DD: 03           ???  
51DE: C0 00        CPY  #$00
51E0: 00           BRK  
51E1: 38           SEC  
51E2: 00           BRK  
51E3: 00           BRK  
51E4: 06 00        ASL  $00
51E6: 00           BRK  
51E7: 01 C0        ORA  ($C0,X)
51E9: 00           BRK  
51EA: 00           BRK  
51EB: 30 00        BMI  $51ED
51ED: 00           BRK  
51EE: 0C           ???  
51EF: 00           BRK  
51F0: 00           BRK  
51F1: 03           ???  
51F2: BF           ???  
51F3: 10 80        BPL  $5175
51F5: 00           BRK  
51F6: 00           BRK  
51F7: 40           RTI  
51F8: 00           BRK  
51F9: 00           BRK  
51FA: 20 00 00     JSR  $0000
51FD: 10 00        BPL  $51FF
51FF: 00           BRK  
5200: 08           PHP  
5201: 00           BRK  
5202: 00           BRK  
5203: 04           ???  
5204: 00           BRK  
5205: 00           BRK  
5206: 02           ???  
5207: 00           BRK  
5208: 00           BRK  
5209: 01 BF        ORA  ($BF,X)
520B: 03           ???  
520C: 80           ???  
520D: 00           BRK  
520E: 00           BRK  
520F: 40           RTI  
5210: 00           BRK  
5211: 00           BRK  
5212: 20 00 00     JSR  $0000
5215: 10 00        BPL  $5217
5217: 00           BRK  
5218: 08           PHP  
5219: 00           BRK  
521A: 00           BRK  
521B: 04           ???  
521C: 00           BRK  
521D: 00           BRK  
521E: 02           ???  
521F: 00           BRK  
5220: 00           BRK  
5221: 01 BF        ORA  ($BF,X)
5223: 31 05        AND  ($05),Y
5225: 00           BRK  
5226: 00           BRK  
5227: D6 00        DEC  $00,X
5229: 03           ???  
522A: 5A           ???  
522B: 00           BRK  
522C: 01 5A        ORA  ($5A,X)
522E: 00           BRK  
522F: 0D FA 00     ORA  $00FA
5232: 05 3A        ORA  $3A
5234: 00           BRK  
5235: 37           ???  
5236: EA           NOP  
5237: 00           BRK  
5238: 34           ???  
5239: EA           NOP  
523A: 00           BRK  
523B: 3F           ???  
523C: EA           NOP  
523D: BF           ???  
523E: 0D 0F F0     ORA  $F00F
5241: 00           BRK  
5242: 3F           ???  
5243: FC           ???  
5244: 00           BRK  
5245: FF           ???  
5246: 5C           ???  
5247: 00           BRK  
5248: FF           ???  
5249: 7C           ???  
524A: 00           BRK  
524B: F7           ???  
524C: 57           ???  
524D: 00           BRK  
524E: F5 75        SBC  $75,X
5250: 00           BRK  
5251: F5 7F        SBC  $7F,X
5253: 00           BRK  
5254: 35 5C        AND  $5C,X
5256: 00           BRK  
5257: AA           TAX  
5258: B0 00        BCS  $525A
525A: AA           TAX  
525B: 70 00        BVS  $525D
525D: A9 5C        LDA  #$5C
525F: 00           BRK  
5260: A9 57        LDA  #$57
5262: 00           BRK  
5263: AA           TAX  
5264: 55 C0        EOR  $C0,X
5266: AA           TAX  
5267: B5 70        LDA  $70,X
5269: AA           TAX  
526A: CD 5C AB     CMP  $AB5C
526D: 00           BRK  
526E: D7           ???  
526F: AC 00 37     LDY  $3700
5272: 00           BRK  
5273: 00           BRK  
5274: 0C           ???  
5275: FF           ???  
5276: C0 00        CPY  #$00
5278: EB           ???  
5279: B0 03        BCS  $527E
527B: AE AC 03     LDX  $03AC
527E: AE 97 0D     LDX  $0D97
5281: BA           TSX  
5282: B5 75        LDA  $75,X
5284: 57           ???  
5285: 85 55        STA  $55
5287: 5D CD 55     EOR  $55CD,X
528A: 73           ???  
528B: 03           ???  
528C: 55 C3        EOR  $C3,X
528E: 00           BRK  
528F: D7           ???  
5290: 00           BRK  
5291: 00           BRK  
5292: 3C           ???  
5293: BF           ???  
5294: 20 F0 00     JSR  $00F0
5297: 0F           ???  
5298: B0 00        BCS  $529A
529A: 00           BRK  
529B: B0 00        BCS  $529D
529D: 00           BRK  
529E: EC 00 00     CPX  $0000
52A1: DC           ???  
52A2: 00           BRK  
52A3: 00           BRK  
52A4: 5C           ???  
52A5: 00           BRK  
52A6: 00           BRK  
52A7: 5C           ???  
52A8: 00           BRK  
52A9: 00           BRK  
52AA: 54           ???  
52AB: 00           BRK  
52AC: 00           BRK  
52AD: 57           ???  
52AE: 00           BRK  
52AF: 00           BRK  
52B0: D7           ???  
52B1: 00           BRK  
52B2: 00           BRK  
52B3: D5 00        CMP  $00,X
52B5: 00           BRK  
52B6: 35 00        AND  $00,X
52B8: 00           BRK  
52B9: 35 00        AND  $00,X
52BB: 00           BRK  
52BC: 17           ???  
52BD: 00           BRK  
52BE: 00           BRK  
52BF: D7           ???  
52C0: 00           BRK  
52C1: 00           BRK  
52C2: D4           ???  
52C3: 00           BRK  
52C4: 00           BRK  
52C5: 14           ???  
52C6: 00           BRK  
52C7: 00           BRK  
52C8: 1C           ???  
52C9: 00           BRK  
52CA: 00           BRK  
52CB: DC           ???  
52CC: 00           BRK  
52CD: 00           BRK  
52CE: EB           ???  
52CF: 00           BRK  
52D0: 00           BRK  
52D1: EA           NOP  
52D2: C0 BF        CPY  #$BF
52D4: 09 0F        ORA  #$0F
52D6: F0 00        BEQ  $52D8
52D8: 3F           ???  
52D9: F4           ???  
52DA: 00           BRK  
52DB: 15 D4        ORA  $D4,X
52DD: 00           BRK  
52DE: 37           ???  
52DF: D4           ???  
52E0: 00           BRK  
52E1: 15 D7        ORA  $D7,X
52E3: 00           BRK  
52E4: 5D 77 00     EOR  $0077,X
52E7: 3D 75 00     AND  $0075,X
52EA: 15 75        ORA  $75,X
52EC: 03           ???  
52ED: B5 A5        LDA  $A5,X
52EF: 0D AF 95     ORA  $95AF
52F2: 05 A5        ORA  $A5
52F4: 95 35        STA  $35,X
52F6: AA           TAX  
52F7: B5 15        LDA  $15,X
52F9: AA           TAX  
52FA: AF           ???  
52FB: 17           ???  
52FC: AA           TAX  
52FD: AC 17 AA     LDY  $AA17
5300: AC 15 AA     LDY  $AA15
5303: AC 35 EA     LDY  $EA35
5306: A0 05        LDY  #$05
5308: EA           NOP  
5309: A0 0D        LDY  #$0D
530B: EA           NOP  
530C: B0 BF        BCS  $52CD
530E: 05 0F        ORA  $0F
5310: C0 00        CPY  #$00
5312: 3F           ???  
5313: F0 00        BEQ  $5315
5315: 15 FC        ORA  $FC,X
5317: 00           BRK  
5318: 37           ???  
5319: 7C           ???  
531A: 00           BRK  
531B: 15 7C        ORA  $7C,X
531D: 00           BRK  
531E: 5D 75 00     EOR  $0075,X
5321: 3D 75 00     AND  $0075,X
5324: 15 57        ORA  $57,X
5326: 00           BRK  
5327: 05 75        ORA  $75
5329: 03           ???  
532A: 9F           ???  
532B: A5 0D        LDA  $0D
532D: A5 95        LDA  $95
532F: 05 A9        ORA  $A9
5331: 95 35        STA  $35,X
5333: AA           TAX  
5334: 95 15        STA  $15,X
5336: AA           TAX  
5337: A5 17        LDA  $17
5339: AA           TAX  
533A: AF           ???  
533B: 17           ???  
533C: AA           TAX  
533D: AC 15 AA     LDY  $AA15
5340: AC 35 EA     LDY  $EA35
5343: A0 05        LDY  #$05
5345: EA           NOP  
5346: A0 0D        LDY  #$0D
5348: EA           NOP  
5349: B0 BF        BCS  $530A
534B: 08           PHP  
534C: 0F           ???  
534D: F0 00        BEQ  $534F
534F: 0F           ???  
5350: FC           ???  
5351: 00           BRK  
5352: 3F           ???  
5353: FC           ???  
5354: 00           BRK  
5355: 3F           ???  
5356: FC           ???  
5357: 00           BRK  
5358: 35 FC        AND  $FC,X
535A: 00           BRK  
535B: D5 FC        CMP  $FC,X
535D: 03           ???  
535E: 57           ???  
535F: 70 0D        BVS  $536E
5361: 5D 70 05     EOR  $0570,X
5364: 75 E9        ADC  $E9,X
5366: 35 6F        AND  $6F,X
5368: 65 35        ADC  $35
536A: E5 65        SBC  $65
536C: 0F           ???  
536D: EA           NOP  
536E: A5 00        LDA  $00
5370: EA           NOP  
5371: A5 00        LDA  $00
5373: EA           NOP  
5374: A5 00        LDA  $00
5376: E5 95        SBC  $95
5378: 00           BRK  
5379: ED 55 00     SBC  $0055
537C: E5 54        SBC  $54
537E: 00           BRK  
537F: 25 6C        AND  $6C
5381: 00           BRK  
5382: 3A           ???  
5383: A0 BF        LDY  #$BF
5385: 08           PHP  
5386: 0F           ???  
5387: F0 00        BEQ  $5389
5389: 0F           ???  
538A: FC           ???  
538B: 00           BRK  
538C: 3F           ???  
538D: FC           ???  
538E: 00           BRK  
538F: 3F           ???  
5390: FC           ???  
5391: 00           BRK  
5392: 3D 7C 00     AND  $007C,X
5395: D5 7C        CMP  $7C,X
5397: 03           ???  
5398: 57           ???  
5399: 70 0D        BVS  $53A8
539B: 5F           ???  
539C: F0 0D        BEQ  $53AB
539E: 75 E9        ADC  $E9,X
53A0: 0D 6F 65     ORA  $656F
53A3: 03           ???  
53A4: E5 65        SBC  $65
53A6: 00           BRK  
53A7: EA           NOP  
53A8: A5 00        LDA  $00
53AA: EA           NOP  
53AB: A5 00        LDA  $00
53AD: EA           NOP  
53AE: A5 00        LDA  $00
53B0: E5 95        SBC  $95
53B2: 00           BRK  
53B3: ED 55 00     SBC  $0055
53B6: E5 54        SBC  $54
53B8: 00           BRK  
53B9: 25 6C        AND  $6C
53BB: 00           BRK  
53BC: 3A           ???  
53BD: A0 BF        LDY  #$BF
53BF: 06 0F        ASL  $0F
53C1: 00           BRK  
53C2: 00           BRK  
53C3: 3F           ???  
53C4: 0F           ???  
53C5: 00           BRK  
53C6: 15 35        ORA  $35,X
53C8: 00           BRK  
53C9: 37           ???  
53CA: 35 00        AND  $00,X
53CC: 15 37        ORA  $37,X
53CE: 00           BRK  
53CF: 5D 35 00     EOR  $0035,X
53D2: 3D 0D C0     AND  $C00D,X
53D5: 15 0D        ORA  $0D,X
53D7: 7C           ???  
53D8: 05 01        ORA  $01
53DA: 55 9F        EOR  $9F,X
53DC: 03           ???  
53DD: 55 A5        EOR  $A5,X
53DF: 03           ???  
53E0: 55 A9        EOR  $A9,X
53E2: 00           BRK  
53E3: 3F           ???  
53E4: AA           TAX  
53E5: 00           BRK  
53E6: 03           ???  
53E7: AA           TAX  
53E8: 00           BRK  
53E9: 03           ???  
53EA: AA           TAX  
53EB: 00           BRK  
53EC: 00           BRK  
53ED: AA           TAX  
53EE: 00           BRK  
53EF: 00           BRK  
53F0: AA           TAX  
53F1: 00           BRK  
53F2: 00           BRK  
53F3: EA           NOP  
53F4: 00           BRK  
53F5: 00           BRK  
53F6: EA           NOP  
53F7: 00           BRK  
53F8: 00           BRK  
53F9: EA           NOP  
53FA: BF           ???  
53FB: 04           ???  
53FC: C0 00        CPY  #$00
53FE: 00           BRK  
53FF: F0 00        BEQ  $5401
5401: 00           BRK  
5402: FC           ???  
5403: 00           BRK  
5404: 00           BRK  
5405: FC           ???  
5406: 00           BRK  
5407: F0 DC        BEQ  $53E5
5409: 03           ???  
540A: 5C           ???  
540B: 5C           ???  
540C: 03           ???  
540D: 5C           ???  
540E: 5C           ???  
540F: 00           BRK  
5410: DC           ???  
5411: 70 00        BVS  $5413
5413: 5C           ???  
5414: 70 03        BVS  $5419
5416: 5C           ???  
5417: 59 C3 70     EOR  $70C3,Y
541A: 59 7D 70     EOR  $707D,Y
541D: 69 55        ADC  #$55
541F: 40           RTI  
5420: A9 55        LDA  #$55
5422: C0 AB        CPY  #$AB
5424: D7           ???  
5425: 00           BRK  
5426: AB           ???  
5427: 3C           ???  
5428: 00           BRK  
5429: AB           ???  
542A: 00           BRK  
542B: 00           BRK  
542C: A8           TAY  
542D: 00           BRK  
542E: 00           BRK  
542F: AC 00 00     LDY  $0000
5432: AC 00 00     LDY  $0000
5435: AC BF 0A     LDY  $0ABF
5438: F0 0F        BEQ  $5449
543A: 03           ???  
543B: 5C           ???  
543C: 3F           ???  
543D: 03           ???  
543E: 5C           ???  
543F: 15 03        ORA  $03,X
5441: 70 37        BVS  $547A
5443: 01 70        ORA  ($70,X)
5445: 15 0D        ORA  $0D,X
5447: 40           RTI  
5448: 5D 0D 70     EOR  $700D,X
544B: 3D 0D 5F     AND  $5F0D,X
544E: 15 01        ORA  $01,X
5450: 55 B5        EOR  $B5,X
5452: 03           ???  
5453: 55 AF        EOR  $AF,X
5455: 00           BRK  
5456: F5 A5        SBC  $A5,X
5458: 00           BRK  
5459: 0F           ???  
545A: AA           TAX  
545B: 00           BRK  
545C: 03           ???  
545D: AA           TAX  
545E: 00           BRK  
545F: 03           ???  
5460: AA           TAX  
5461: 00           BRK  
5462: 00           BRK  
5463: AA           TAX  
5464: 00           BRK  
5465: 00           BRK  
5466: AA           TAX  
5467: 00           BRK  
5468: 00           BRK  
5469: EA           NOP  
546A: 00           BRK  
546B: 00           BRK  
546C: EA           NOP  
546D: 00           BRK  
546E: 00           BRK  
546F: EA           NOP  
5470: BF           ???  
5471: 07           ???  
5472: F0 0F        BEQ  $5483
5474: 00           BRK  
5475: FC           ???  
5476: 35 C0        AND  $C0,X
5478: FC           ???  
5479: 35 C0        AND  $C0,X
547B: FC           ???  
547C: 0D C0 DC     ORA  $DCC0
547F: 0D C0 5C     ORA  $5CC0
5482: 0D 40 70     ORA  $7040
5485: 01 70        ORA  ($70,X)
5487: 70 0D        BVS  $5496
5489: 70 D9        BVS  $5464
548B: F5 70        SBC  $70,X
548D: 59 55 40     EOR  $4055,Y
5490: 69 55        ADC  #$55
5492: C0 A9        CPY  #$A9
5494: 5F           ???  
5495: 00           BRK  
5496: AB           ???  
5497: F0 00        BEQ  $5499
5499: AB           ???  
549A: 00           BRK  
549B: 00           BRK  
549C: AB           ???  
549D: 00           BRK  
549E: 00           BRK  
549F: A8           TAY  
54A0: 00           BRK  
54A1: 00           BRK  
54A2: AC 00 00     LDY  $0000
54A5: AC 00 00     LDY  $0000
54A8: AC BF 04     LDY  $04BF
54AB: 3F           ???  
54AC: F0 00        BEQ  $54AE
54AE: EA           NOP  
54AF: AC 00 EA     LDY  $EA00
54B2: AC 00 EA     LDY  $EA00
54B5: AC 00 EA     LDY  $EA00
54B8: AC 00 AB     LDY  $AB00
54BB: AC 00 57     LDY  $5700
54BE: 5C           ???  
54BF: 03           ???  
54C0: 57           ???  
54C1: 5C           ???  
54C2: 03           ???  
54C3: 54           ???  
54C4: 5C           ???  
54C5: 03           ???  
54C6: 5C           ???  
54C7: 5C           ???  
54C8: 01 5C        ORA  ($5C,X)
54CA: 5C           ???  
54CB: 0D 50 5C     ORA  $5C50
54CE: 0D 70 54     ORA  $5470
54D1: 0D 70 D4     ORA  $D470
54D4: 0D 50 DC     ORA  $DC50
54D7: 01 50        ORA  ($50,X)
54D9: DC           ???  
54DA: 01 40        ORA  ($40,X)
54DC: DC           ???  
54DD: 0D 40 DC     ORA  $DC40
54E0: 0D C0 DC     ORA  $DCC0
54E3: 3A           ???  
54E4: C0 EB        CPY  #$EB
54E6: EA           NOP  
54E7: C0 EB        CPY  #$EB
54E9: 00           BRK  
54EA: F0 00        BEQ  $54EC
54EC: 00           BRK  
54ED: DF           ???  
54EE: 00           BRK  
54EF: 00           BRK  
54F0: D5 C0        CMP  $C0,X
54F2: 00           BRK  
54F3: 3D 73 F0     AND  $F073,X
54F6: 03           ???  
54F7: 5F           ???  
54F8: FC           ???  
54F9: 03           ???  
54FA: 57           ???  
54FB: 5C           ???  
54FC: 00           BRK  
54FD: D7           ???  
54FE: 7C           ???  
54FF: 00           BRK  
5500: 35 57        AND  $57,X
5502: 00           BRK  
5503: 35 75        AND  $75,X
5505: 00           BRK  
5506: 35 7F        AND  $7F,X
5508: 00           BRK  
5509: 0D 5C 00     ORA  $005C
550C: 0D 6C 00     ORA  $006C
550F: 0D 6B 00     ORA  $006B
5512: 02           ???  
5513: 6B           ???  
5514: 00           BRK  
5515: 03           ???  
5516: AB           ???  
5517: 00           BRK  
5518: 03           ???  
5519: AB           ???  
551A: 00           BRK  
551B: 03           ???  
551C: AB           ???  
551D: 00           BRK  
551E: 03           ???  
551F: A8           TAY  
5520: 00           BRK  
5521: 03           ???  
5522: AC 00 03     LDY  $0300
5525: AC 00 03     LDY  $0300
5528: FC           ???  
5529: 00           BRK  
552A: 00           BRK  
552B: 0E AC 00     ASL  $00AC
552E: 0E AC 00     ASL  $00AC
5531: 0E AC 0C     ASL  $0CAC
5534: 0E AC 3B     ASL  $3BAC
5537: 0E AC 3A     ASL  $3AAC
553A: CD 5C E9     CMP  $E95C
553D: 75 5C        ADC  $5C,X
553F: EF           ???  
5540: 5D 50 30     EOR  $3050,X
5543: 55 70        EOR  $70,X
5545: 00           BRK  
5546: D5 40        CMP  $40,X
5548: 00           BRK  
5549: F5 C0        SBC  $C0,X
554B: 03           ???  
554C: 55 C0        EOR  $C0,X
554E: 0D 5F 00     ORA  $005F
5551: 0D 70 00     ORA  $0070
5554: 35 C0        AND  $C0,X
5556: 00           BRK  
5557: E7           ???  
5558: 00           BRK  
5559: 00           BRK  
555A: EC 00 00     CPX  $0000
555D: A0 00        LDY  #$00
555F: 00           BRK  
5560: B0 00        BCS  $5562
5562: 00           BRK  
5563: 80           ???  
5564: 00           BRK  
5565: 00           BRK  
5566: C0 BF        CPY  #$BF
5568: 05 F0        ORA  $F0
556A: 00           BRK  
556B: 0F           ???  
556C: FC           ???  
556D: 00           BRK  
556E: 0F           ???  
556F: FF           ???  
5570: 00           BRK  
5571: 3F           ???  
5572: DF           ???  
5573: 00           BRK  
5574: FD DC 03     SBC  $03DC,X
5577: AB           ???  
5578: 55 0E        EOR  $0E,X
557A: A6 75        LDX  $75
557C: 3A           ???  
557D: 95 5F        STA  $5F,X
557F: 3A           ???  
5580: A5 70        LDA  $70
5582: EA           NOP  
5583: A9 5C        LDA  #$5C
5585: FA           ???  
5586: CF           ???  
5587: 01 BF        ORA  ($BF,X)
5589: 57           ???  
558A: BF           ???  
558B: 20 EF C0     JSR  $C0EF
558E: 03           ???  
558F: AA           TAX  
5590: C0 03        CPY  #$03
5592: AA           TAX  
5593: 70 03        BVS  $5598
5595: A9 5C        LDA  #$5C
5597: 00           BRK  
5598: E9 57        SBC  #$57
559A: 00           BRK  
559B: 3D 55 00     AND  $0055,X
559E: 03           ???  
559F: 55 00        EOR  $00,X
55A1: 00           BRK  
55A2: F5 00        SBC  $00,X
55A4: 00           BRK  
55A5: 0F           ???  
55A6: BF           ???  
55A7: 25 D5        AND  $D5
55A9: C0 00        CPY  #$00
55AB: 05 70        ORA  $70
55AD: 00           BRK  
55AE: 03           ???  
55AF: 5C           ???  
55B0: 00           BRK  
55B1: 00           BRK  
55B2: D7           ???  
55B3: 00           BRK  
55B4: 00           BRK  
55B5: 3C           ???  
55B6: 00           BRK  
55B7: C0 00        CPY  #$00
55B9: 00           BRK  
55BA: 70 00        BVS  $55BC
55BC: 00           BRK  
55BD: 5C           ???  
55BE: 0C           ???  
55BF: 00           BRK  
55C0: 57           ???  
55C1: 38           SEC  
55C2: 00           BRK  
55C3: D5 EC        CMP  $EC,X
55C5: 00           BRK  
55C6: 35 A0        AND  $A0,X
55C8: 00           BRK  
55C9: 0F           ???  
55CA: B0 00        BCS  $55CC
55CC: 00           BRK  
55CD: C0 BF        CPY  #$BF
55CF: 1C           ???  
55D0: FC           ???  
55D1: 00           BRK  
55D2: 03           ???  
55D3: FF           ???  
55D4: 00           BRK  
55D5: 0F           ???  
55D6: FF           ???  
55D7: 00           BRK  
55D8: 0D DC 00     ORA  $00DC
55DB: 0F           ???  
55DC: 55 00        EOR  $00,X
55DE: 3A           ???  
55DF: 5D 00 E6     EOR  $E600,X
55E2: 5F           ???  
55E3: 03           ???  
55E4: A5 D7        LDA  $D7
55E6: 03           ???  
55E7: 95 CD        STA  $CD,X
55E9: 0E A5 F5     ASL  $F5A5
55EC: 3A           ???  
55ED: A5 77        LDA  $77
55EF: 3A           ???  
55F0: AD 57 FA     LDA  $FA57
55F3: BD 5C BF     LDA  $BF5C,X
55F6: 19 3A A5     ORA  $A53A,Y
55F9: 77           ???  
55FA: 3A           ???  
55FB: AD 57 FA     LDA  $FA57
55FE: BD 5C EF     LDA  $EF5C,X
5601: C3           ???  
5602: 70 EA        BVS  $55EE
5604: CF           ???  
5605: 01 BF        ORA  ($BF,X)
5607: C0 EA        CPY  #$EA
5609: 95 C0        STA  $C0,X
560B: EA           NOP  
560C: 55 70        EOR  $70,X
560E: 3A           ???  
560F: 55 70        EOR  $70,X
5611: 0F           ???  
5612: 35 70        AND  $70,X
5614: 00           BRK  
5615: D5 70        CMP  $70,X
5617: 00           BRK  
5618: 55 C0        EOR  $C0,X
561A: 03           ???  
561B: 97           ???  
561C: 00           BRK  
561D: 03           ???  
561E: 9C           ???  
561F: 00           BRK  
5620: 03           ???  
5621: EC 00 00     CPX  $0000
5624: EB           ???  
5625: BF           ???  
5626: 1A           ???  
5627: 0F           ???  
5628: F0 00        BEQ  $562A
562A: 3F           ???  
562B: FC           ???  
562C: 00           BRK  
562D: FF           ???  
562E: 5C           ???  
562F: 00           BRK  
5630: FF           ???  
5631: 7C           ???  
5632: 00           BRK  
5633: F7           ???  
5634: 57           ???  
5635: 00           BRK  
5636: F5 75        SBC  $75,X
5638: 00           BRK  
5639: F5 7F        SBC  $7F,X
563B: 00           BRK  
563C: 35 5C        AND  $5C,X
563E: 00           BRK  
563F: 0E B0 00     ASL  $00B0
5642: 39 B0 00     AND  $00B0,Y
5645: 35 AC        AND  $AC,X
5647: 00           BRK  
5648: 35 AC        AND  $AC,X
564A: 00           BRK  
564B: E5 AC        SBC  $AC
564D: 00           BRK  
564E: E5 AC        SBC  $AC
5650: 00           BRK  
5651: E5 AC        SBC  $AC
5653: 00           BRK  
5654: E5 AC        SBC  $AC
5656: 00           BRK  
5657: E5 6C        SBC  $6C
5659: 00           BRK  
565A: E5 6C        SBC  $6C
565C: 00           BRK  
565D: E9 5C        SBC  #$5C
565F: 00           BRK  
5660: 00           BRK  
5661: 3A           ???  
5662: 57           ???  
5663: 00           BRK  
5664: 3F           ???  
5665: 57           ???  
5666: 00           BRK  
5667: EB           ???  
5668: 97           ???  
5669: 00           BRK  
566A: EB           ???  
566B: AC 00 EE     LDY  $EE00
566E: B0 00        BCS  $5670
5670: E9 B0        SBC  #$B0
5672: 00           BRK  
5673: D5 70        CMP  $70,X
5675: 00           BRK  
5676: 35 70        AND  $70,X
5678: 00           BRK  
5679: 35 70        AND  $70,X
567B: 00           BRK  
567C: 35 70        AND  $70,X
567E: 00           BRK  
567F: 0D 70 00     ORA  $0070
5682: 0D 70 00     ORA  $0070
5685: 0D 70 00     ORA  $0070
5688: 35 C0        AND  $C0,X
568A: 00           BRK  
568B: 35 C0        AND  $C0,X
568D: 00           BRK  
568E: 35 C0        AND  $C0,X
5690: 00           BRK  
5691: 35 C0        AND  $C0,X
5693: 00           BRK  
5694: 35 C0        AND  $C0,X
5696: 00           BRK  
5697: 0D C0 00     ORA  $00C0
569A: 0E B0 00     ASL  $00B0
569D: 0E AC BF     ASL  $BFAC
56A0: 08           PHP  
56A1: 0F           ???  
56A2: F0 00        BEQ  $56A4
56A4: 3F           ???  
56A5: FC           ???  
56A6: 00           BRK  
56A7: 35 FF        AND  $FF,X
56A9: 00           BRK  
56AA: 3D FF 00     AND  $00FF,X
56AD: D5 DF        CMP  $DF,X
56AF: 00           BRK  
56B0: 5D 5F 00     EOR  $005F,X
56B3: FD 5F 00     SBC  $005F,X
56B6: 35 5C        AND  $5C,X
56B8: 00           BRK  
56B9: 0E B0 00     ASL  $00B0
56BC: 0E 6C 00     ASL  $006C
56BF: 3A           ???  
56C0: 5C           ???  
56C1: 00           BRK  
56C2: 3A           ???  
56C3: 5C           ???  
56C4: 00           BRK  
56C5: 3A           ???  
56C6: 5B           ???  
56C7: 00           BRK  
56C8: 3A           ???  
56C9: 5B           ???  
56CA: 00           BRK  
56CB: 3A           ???  
56CC: 5B           ???  
56CD: 00           BRK  
56CE: 3A           ???  
56CF: 5B           ???  
56D0: 00           BRK  
56D1: 39 5B 00     AND  $005B,Y
56D4: 39 5B 00     AND  $005B,Y
56D7: 35 6B        AND  $6B,X
56D9: 00           BRK  
56DA: 00           BRK  
56DB: D5 AC        CMP  $AC,X
56DD: 00           BRK  
56DE: D5 FC        CMP  $FC,X
56E0: 00           BRK  
56E1: D6 EB        DEC  $EB,X
56E3: 00           BRK  
56E4: 3A           ???  
56E5: EB           ???  
56E6: 00           BRK  
56E7: 0E BB 00     ASL  $00BB
56EA: 0E 6B 00     ASL  $006B
56ED: 0D 57 00     ORA  $0057
56F0: 0D 5C 00     ORA  $005C
56F3: 0D 5C 00     ORA  $005C
56F6: 0D 5C 00     ORA  $005C
56F9: 0D 70 00     ORA  $0070
56FC: 0D 70 00     ORA  $0070
56FF: 0D 70 00     ORA  $0070
5702: 03           ???  
5703: 5C           ???  
5704: 00           BRK  
5705: 03           ???  
5706: 5C           ???  
5707: 00           BRK  
5708: 03           ???  
5709: 5C           ???  
570A: 00           BRK  
570B: 03           ???  
570C: 5C           ???  
570D: 00           BRK  
570E: 03           ???  
570F: 5C           ???  
5710: 00           BRK  
5711: 03           ???  
5712: 70 00        BVS  $5714
5714: 0E B0 00     ASL  $00B0
5717: 3A           ???  
5718: B0 BF        BCS  $56D9
571A: 07           ???  
571B: 0F           ???  
571C: 00           BRK  
571D: 00           BRK  
571E: 3B           ???  
571F: 00           BRK  
5720: 00           BRK  
5721: 3B           ???  
5722: 00           BRK  
5723: 00           BRK  
5724: EB           ???  
5725: 00           BRK  
5726: 03           ???  
5727: AC 00 0D     LDY  $0D00
572A: B0 00        BCS  $572C
572C: 35 B0        AND  $B0,X
572E: 00           BRK  
572F: D7           ???  
5730: F0 03        BEQ  $5735
5732: 57           ???  
5733: 00           BRK  
5734: 0D 5C 00     ORA  $005C
5737: 0D 5F 0F     ORA  $0F5F
573A: 0D 55 FA     ORA  $FA55
573D: 03           ???  
573E: 55 AA        EOR  $AA,X
5740: 00           BRK  
5741: D5 AA        CMP  $AA,X
5743: 00           BRK  
5744: 37           ???  
5745: A5 00        LDA  $00
5747: EF           ???  
5748: 95 00        STA  $00,X
574A: EB           ???  
574B: FD 03 A5     SBC  $A503,X
574E: 55 03        EOR  $03,X
5750: B5 55        LDA  $55,X
5752: 03           ???  
5753: CF           ???  
5754: 01 CF        ORA  ($CF,X)
5756: F5 BF        SBC  $BF,X
5758: 1B           ???  
5759: FF           ???  
575A: 00           BRK  
575B: 03           ???  
575C: FF           ???  
575D: 00           BRK  
575E: 03           ???  
575F: FD 00 0F     SBC  $0F00,X
5762: 77           ???  
5763: FF           ???  
5764: FF           ???  
5765: 75 EA        ADC  $EA,X
5767: AA           TAX  
5768: 57           ???  
5769: EA           NOP  
576A: AA           TAX  
576B: 97           ???  
576C: EA           NOP  
576D: A9 95        LDA  #$95
576F: 6A           ROR  
5770: A5 73        LDA  $73
5772: 5A           ???  
5773: A5 5D        LDA  $5D
5775: 5F           ???  
5776: FD 55 5C     SBC  $5C55,X
5779: 03           ???  
577A: 55 70        EOR  $70,X
577C: 00           BRK  
577D: D7           ???  
577E: BF           ???  
577F: 1C           ???  
5780: C0 00        CPY  #$00
5782: 00           BRK  
5783: C0 00        CPY  #$00
5785: 00           BRK  
5786: C0 00        CPY  #$00
5788: 00           BRK  
5789: 70 00        BVS  $578B
578B: 00           BRK  
578C: 50 00        BVC  $578E
578E: 00           BRK  
578F: F0 00        BEQ  $5791
5791: 00           BRK  
5792: DC           ???  
5793: 00           BRK  
5794: 00           BRK  
5795: 5C           ???  
5796: 00           BRK  
5797: 00           BRK  
5798: 70 00        BVS  $579A
579A: 00           BRK  
579B: 70 00        BVS  $579D
579D: 00           BRK  
579E: C0 BF        CPY  #$BF
57A0: 07           ???  
57A1: 0F           ???  
57A2: F0 00        BEQ  $57A4
57A4: 3F           ???  
57A5: FC           ???  
57A6: 00           BRK  
57A7: FF           ???  
57A8: 5C           ???  
57A9: 00           BRK  
57AA: FF           ???  
57AB: 7C           ???  
57AC: 00           BRK  
57AD: F7           ???  
57AE: 57           ???  
57AF: 00           BRK  
57B0: F5 75        SBC  $75,X
57B2: 00           BRK  
57B3: F5 7F        SBC  $7F,X
57B5: 00           BRK  
57B6: 35 5C        AND  $5C,X
57B8: 00           BRK  
57B9: AA           TAX  
57BA: 5C           ???  
57BB: 03           ???  
57BC: 9A           TXS  
57BD: F0 0E        BEQ  $57CD
57BF: 56 C0        LSR  $C0,X
57C1: 3A           ???  
57C2: 56 C0        LSR  $C0,X
57C4: 3A           ???  
57C5: 5A           ???  
57C6: 00           BRK  
57C7: E9 5B        SBC  #$5B
57C9: 00           BRK  
57CA: E9 5C        SBC  #$5C
57CC: 00           BRK  
57CD: EA           NOP  
57CE: 57           ???  
57CF: 00           BRK  
57D0: AA           TAX  
57D1: D5 C0        CMP  $C0,X
57D3: FA           ???  
57D4: BD 70 0F     LDA  $0F70,X
57D7: C3           ???  
57D8: 5C           ???  
57D9: 00           BRK  
57DA: 00           BRK  
57DB: 5C           ???  
57DC: 00           BRK  
57DD: 00           BRK  
57DE: F0 BF        BEQ  $579F
57E0: 0F           ???  
57E1: 03           ???  
57E2: 00           BRK  
57E3: 00           BRK  
57E4: 03           ???  
57E5: 00           BRK  
57E6: 00           BRK  
57E7: 02           ???  
57E8: 00           BRK  
57E9: 00           BRK  
57EA: 0E 00 00     ASL  $0000
57ED: 0E 00 00     ASL  $0000
57F0: 0E 00 00     ASL  $0000
57F3: 0E 00 00     ASL  $0000
57F6: 0F           ???  
57F7: 00           BRK  
57F8: 00           BRK  
57F9: 0D 00 00     ORA  $0000
57FC: 05 00        ORA  $00
57FE: 3C           ???  
57FF: 35 00        AND  $00,X
5801: 29 75        AND  #$75
5803: 00           BRK  
5804: E9 57        SBC  #$57
5806: 00           BRK  
5807: EF           ???  
5808: 57           ???  
5809: 00           BRK  
580A: B0 3C        BCS  $5848
580C: 00           BRK  
580D: C0 BF        CPY  #$BF
580F: 1A           ???  
5810: E0 00        CPX  #$00
5812: 00           BRK  
5813: EA           NOP  
5814: 00           BRK  
5815: 00           BRK  
5816: BA           TSX  
5817: 00           BRK  
5818: 00           BRK  
5819: B9 C0 00     LDA  $00C0,Y
581C: B5 70        LDA  $70,X
581E: 00           BRK  
581F: D5 5C        CMP  $5C,X
5821: 00           BRK  
5822: 4D 57 00     EOR  $0057
5825: C3           ???  
5826: D7           ???  
5827: 00           BRK  
5828: C3           ???  
5829: 54           ???  
582A: 00           BRK  
582B: 01 5C        ORA  ($5C,X)
582D: 00           BRK  
582E: 0D 70 00     ORA  $0070
5831: 35 C0        AND  $C0,X
5833: 00           BRK  
5834: 3A           ???  
5835: B0 00        BCS  $5837
5837: 3A           ???  
5838: AC BF 1D     LDY  $1DBF
583B: 03           ???  
583C: A0 00        LDY  #$00
583E: 03           ???  
583F: AA           TAX  
5840: 00           BRK  
5841: 03           ???  
5842: AA           TAX  
5843: 00           BRK  
5844: 03           ???  
5845: AA           TAX  
5846: 00           BRK  
5847: 03           ???  
5848: AB           ???  
5849: FF           ???  
584A: 03           ???  
584B: 57           ???  
584C: DD 30 57     CMP  $5730,X
584F: 55 EC        EOR  $EC,X
5851: D7           ???  
5852: 5D E7 D7     EOR  $D7E7,X
5855: 51 E5        EOR  ($E5),Y
5857: 57           ???  
5858: 71 ED        ADC  ($ED),Y
585A: 5E AD E3     LSR  $E3AD,X
585D: F2           ???  
585E: A9 BF        LDA  #$BF
5860: 06 0F        ASL  $0F
5862: 00           BRK  
5863: 00           BRK  
5864: 3F           ???  
5865: 03           ???  
5866: FC           ???  
5867: 3F           ???  
5868: 0E AB F5     ASL  $F5AB
586B: 3A           ???  
586C: AA           TAX  
586D: 97           ???  
586E: EA           NOP  
586F: AF           ???  
5870: 95 EA        STA  $EA,X
5872: B5 75        LDA  $75,X
5874: FA           ???  
5875: B5 F5        LDA  $F5,X
5877: 0F           ???  
5878: F5 C7        SBC  $C7,X
587A: 00           BRK  
587B: C5 CC        CMP  $CC
587D: 00           BRK  
587E: 55 C0        EOR  $C0,X
5880: 00           BRK  
5881: 55 C0        EOR  $C0,X
5883: 00           BRK  
5884: 00           BRK  
5885: C0 00        CPY  #$00
5887: 00           BRK  
5888: C0 00        CPY  #$00
588A: 00           BRK  
588B: C0 00        CPY  #$00
588D: 00           BRK  
588E: C0 00        CPY  #$00
5890: 00           BRK  
5891: C0 00        CPY  #$00
5893: 00           BRK  
5894: C0 00        CPY  #$00
5896: 00           BRK  
5897: 70 00        BVS  $5899
5899: 00           BRK  
589A: 70 BF        BVS  $585B
589C: 07           ???  
589D: C0 00        CPY  #$00
589F: 00           BRK  
58A0: F0 00        BEQ  $58A2
58A2: 00           BRK  
58A3: F0 00        BEQ  $58A5
58A5: 00           BRK  
58A6: F0 00        BEQ  $58A8
58A8: 00           BRK  
58A9: F0 00        BEQ  $58AB
58AB: 00           BRK  
58AC: F0 00        BEQ  $58AE
58AE: 00           BRK  
58AF: C0 00        CPY  #$00
58B1: 00           BRK  
58B2: C0 BF        CPY  #$BF
58B4: 24 3C        BIT  $3C
58B6: 00           BRK  
58B7: 00           BRK  
58B8: FF           ???  
58B9: 00           BRK  
58BA: 00           BRK  
58BB: 3C           ???  
58BC: BF           ???  
58BD: 39 28 00     AND  $0028,Y
58C0: 00           BRK  
58C1: AA           TAX  
58C2: 00           BRK  
58C3: 00           BRK  
58C4: 28           PLP  
58C5: BF           ???  
58C6: 3C           ???  
58C7: 2A           ROL  
58C8: AA           TAX  
58C9: A8           TAY  
58CA: CF           ???  
58CB: 03           ???  
58CC: AA           TAX  
58CD: CF           ???  
58CE: 01 BF        ORA  ($BF,X)
58D0: FF           ???  
58D1: FE CF 01     INC  $01CF,X
58D4: BF           ???  
58D5: FF           ???  
58D6: FE CF 01     INC  $01CF,X
58D9: BF           ???  
58DA: FF           ???  
58DB: FE CF 01     INC  $01CF,X
58DE: BF           ???  
58DF: FF           ???  
58E0: FE CF 01     INC  $01CF,X
58E3: BF           ???  
58E4: FF           ???  
58E5: FE CF 01     INC  $01CF,X
58E8: BF           ???  
58E9: FF           ???  
58EA: FE CF 01     INC  $01CF,X
58ED: BF           ???  
58EE: FF           ???  
58EF: FE CF 01     INC  $01CF,X
58F2: BF           ???  
58F3: FF           ???  
58F4: FE CF 01     INC  $01CF,X
58F7: BF           ???  
58F8: FF           ???  
58F9: FE CF 01     INC  $01CF,X
58FC: BF           ???  
58FD: FF           ???  
58FE: FE CF 01     INC  $01CF,X
5901: BF           ???  
5902: FF           ???  
5903: FE CF 01     INC  $01CF,X
5906: BF           ???  
5907: FF           ???  
5908: FE CF 03     INC  $03CF,X
590B: AA           TAX  
590C: 2A           ROL  
590D: AA           TAX  
590E: A8           TAY  
590F: BF           ???  
5910: 0D 0C FF     ORA  $FF0C
5913: FC           ???  
5914: 3C           ???  
5915: CC CC 0C     CPY  $0CCC
5918: CC CC 0C     CPY  $0CCC
591B: CC CC 3F     CPY  $3FCC
591E: FF           ???  
591F: FC           ???  
5920: BF           ???  
5921: 04           ???  
5922: 0A           ASL  
5923: 00           BRK  
5924: 00           BRK  
5925: 2A           ROL  
5926: 80           ???  
5927: 02           ???  
5928: AA           TAX  
5929: A8           TAY  
592A: 00           BRK  
592B: 55 50        EOR  $50,X
592D: 00           BRK  
592E: 69 50        ADC  #$50
5930: 01 65        ORA  ($65,X)
5932: 50 05        BVC  $5939
5934: 55 50        EOR  $50,X
5936: 05 65        ORA  $65
5938: 80           ???  
5939: 01 A5        ORA  ($A5,X)
593B: 80           ???  
593C: 00           BRK  
593D: 56 80        LSR  $80,X
593F: 01 5A        ORA  ($5A,X)
5941: 80           ???  
5942: 01 A9        ORA  ($A9,X)
5944: 80           ???  
5945: 00           BRK  
5946: A2 40        LDX  #$40
5948: 00           BRK  
5949: A2 80        LDX  #$80
594B: 02           ???  
594C: AA           TAX  
594D: 80           ???  
594E: 00           BRK  
594F: 0C           ???  
5950: FF           ???  
5951: FC           ???  
5952: 3C           ???  
5953: CC CC 0C     CPY  $0CCC
5956: CC CC 0C     CPY  $0CCC
5959: CC CC 3F     CPY  $3FCC
595C: FF           ???  
595D: FC           ???  
595E: 00           BRK  
595F: 11 00        ORA  ($00),Y
5961: 20 6A 42     JSR  $426A
5964: 28           PLP  
5965: 2A           ROL  
5966: 0A           ASL  
5967: 2A           ROL  
5968: 19 2A 0A     ORA  $0A2A,Y
596B: 2A           ROL  
596C: 28           PLP  
596D: 0A           ASL  
596E: AA           TAX  
596F: A8           TAY  
5970: 02           ???  
5971: AA           TAX  
5972: A0 02        LDY  #$02
5974: AA           TAX  
5975: A0 00        LDY  #$00
5977: AA           TAX  
5978: 80           ???  
5979: 00           BRK  
597A: 2A           ROL  
597B: 00           BRK  
597C: 00           BRK  
597D: 08           PHP  
597E: 00           BRK  
597F: 00           BRK  
5980: 08           PHP  
5981: 00           BRK  
5982: 00           BRK  
5983: 2A           ROL  
5984: 00           BRK  
5985: 00           BRK  
5986: 2A           ROL  
5987: 00           BRK  
5988: 00           BRK  
5989: 08           PHP  
598A: 00           BRK  
598B: 00           BRK  
598C: 08           PHP  
598D: 00           BRK  
598E: 00           BRK  
598F: F0 00        BEQ  $5991
5991: 00           BRK  
5992: 50 00        BVC  $5994
5994: 00           BRK  
5995: A1 00        LDA  ($00,X)
5997: 00           BRK  
5998: A4 00        LDY  $00
599A: 00           BRK  
599B: A0 00        LDY  #$00
599D: 00           BRK  
599E: 50 00        BVC  $59A0
59A0: 00           BRK  
59A1: 54           ???  
59A2: 00           BRK  
59A3: 00           BRK  
59A4: 44           ???  
59A5: BF           ???  
59A6: 2B           ???  
59A7: 03           ???  
59A8: C0 00        CPY  #$00
59AA: 03           ???  
59AB: FC           ???  
59AC: 00           BRK  
59AD: 0D 77 00     ORA  $0077
59B0: 35 F7        AND  $F7,X
59B2: 03           ???  
59B3: 57           ???  
59B4: F7           ???  
59B5: 01 5F        ORA  ($5F,X)
59B7: B7           ???  
59B8: 05 7A        ORA  $7A
59BA: D7           ???  
59BB: 35 EA        AND  $EA,X
59BD: D4           ???  
59BE: 15 AA        ORA  $AA,X
59C0: DC           ???  
59C1: D7           ???  
59C2: AA           TAX  
59C3: 5C           ???  
59C4: D6 AB        DEC  $AB,X
59C6: 5C           ???  
59C7: 3D 6B 50     AND  $506B,X
59CA: FF           ???  
59CB: 6D 70 FF     ADC  $FF70
59CE: F5 70        SBC  $70,X
59D0: FF           ???  
59D1: F5 40        SBC  $40,X
59D3: FF           ???  
59D4: F5 C0        SBC  $C0,X
59D6: 3F           ???  
59D7: FF           ???  
59D8: 00           BRK  
59D9: 0F           ???  
59DA: C0 BF        CPY  #$BF
59DC: 0C           ???  
59DD: FF           ???  
59DE: C0 03        CPY  #$03
59E0: DD C0 03     CMP  $03C0,X
59E3: 5D C0 0D     EOR  $0DC0,X
59E6: 7D 40 05     ADC  $0540,X
59E9: FB           ???  
59EA: 70 35        BVS  $5A21
59EC: AA           TAX  
59ED: 50 36        BVC  $5A25
59EF: AB           ???  
59F0: 5C           ???  
59F1: 36 AA        ROL  $AA,X
59F3: 9C           ???  
59F4: 36 AA        ROL  $AA,X
59F6: 9C           ???  
59F7: 35 AA        AND  $AA,X
59F9: 9C           ???  
59FA: 35 AA        AND  $AA,X
59FC: 5C           ???  
59FD: 0D 9A 5C     ORA  $5C9A
5A00: 03           ???  
5A01: 56 70        LSR  $70,X
5A03: 03           ???  
5A04: FF           ???  
5A05: 00           BRK  
5A06: 03           ???  
5A07: FF           ???  
5A08: 00           BRK  
5A09: 03           ???  
5A0A: FF           ???  
5A0B: 00           BRK  
5A0C: 03           ???  
5A0D: FF           ???  
5A0E: 00           BRK  
5A0F: 00           BRK  
5A10: FC           ???  
5A11: BF           ???  
5A12: 0B           ???  
5A13: 03           ???  
5A14: C0 00        CPY  #$00
5A16: 3F           ???  
5A17: C0 00        CPY  #$00
5A19: DD 70 00     CMP  $0070,X
5A1C: DF           ???  
5A1D: 5C           ???  
5A1E: 00           BRK  
5A1F: DF           ???  
5A20: D5 C0        CMP  $C0,X
5A22: DE F5 40     DEC  $40F5,X
5A25: D7           ???  
5A26: AD 50 17     LDA  $1750
5A29: AB           ???  
5A2A: 5C           ???  
5A2B: 37           ???  
5A2C: AA           TAX  
5A2D: 54           ???  
5A2E: 35 AA        AND  $AA,X
5A30: D7           ???  
5A31: 35 EA        AND  $EA,X
5A33: 97           ???  
5A34: 05 E9        ORA  $E9
5A36: 7C           ???  
5A37: 0D 79 FF     ORA  $FF79
5A3A: 0D 5F FF     ORA  $FF5F
5A3D: 00           BRK  
5A3E: 5F           ???  
5A3F: FF           ???  
5A40: 00           BRK  
5A41: 5F           ???  
5A42: FF           ???  
5A43: 00           BRK  
5A44: FF           ???  
5A45: FC           ???  
5A46: 00           BRK  
5A47: 03           ???  
5A48: F0 BF        BEQ  $5A09
5A4A: 1D D5 C0     ORA  $C0D5,X
5A4D: 00           BRK  
5A4E: 55 70        EOR  $70,X
5A50: 03           ???  
5A51: 5E FC 0D     LSR  $0DFC,X
5A54: 7A           ???  
5A55: FF           ???  
5A56: 35 FA        AND  $FA,X
5A58: FF           ???  
5A59: F5 EA        SBC  $EA,X
5A5B: 7F           ???  
5A5C: DF           ???  
5A5D: EA           NOP  
5A5E: 7F           ???  
5A5F: D7           ???  
5A60: AA           TAX  
5A61: 7F           ???  
5A62: C5 AA        CMP  $AA
5A64: FF           ???  
5A65: FD 6A CF     SBC  $CF6A,X
5A68: 01 BF        ORA  ($BF,X)
5A6A: 3F           ???  
5A6B: 5A           ???  
5A6C: 5C           ???  
5A6D: 03           ???  
5A6E: 55 70        EOR  $70,X
5A70: 00           BRK  
5A71: D5 C0        CMP  $C0,X
5A73: 00           BRK  
5A74: 0F           ???  
5A75: BF           ???  
5A76: 0C           ???  
5A77: 03           ???  
5A78: F0 00        BEQ  $5A7A
5A7A: FF           ???  
5A7B: FC           ???  
5A7C: 03           ???  
5A7D: 5F           ???  
5A7E: FF           ???  
5A7F: 01 5F        ORA  ($5F,X)
5A81: FF           ???  
5A82: 0D 5F FF     ORA  $FF5F
5A85: 0D 79 FF     ORA  $FF79
5A88: 05 E9        ORA  $E9
5A8A: 7C           ???  
5A8B: 35 EA        AND  $EA,X
5A8D: 97           ???  
5A8E: 35 AA        AND  $AA,X
5A90: D7           ???  
5A91: 37           ???  
5A92: AA           TAX  
5A93: 54           ???  
5A94: 17           ???  
5A95: AB           ???  
5A96: 5C           ???  
5A97: D7           ???  
5A98: AD 50 DE     LDA  $DE50
5A9B: F5 40        SBC  $40,X
5A9D: DF           ???  
5A9E: D5 C0        CMP  $C0,X
5AA0: DF           ???  
5AA1: 5C           ???  
5AA2: 00           BRK  
5AA3: DD 70 00     CMP  $0070,X
5AA6: 3F           ???  
5AA7: C0 00        CPY  #$00
5AA9: 03           ???  
5AAA: C0 BF        CPY  #$BF
5AAC: 0C           ???  
5AAD: FC           ???  
5AAE: 00           BRK  
5AAF: 03           ???  
5AB0: FF           ???  
5AB1: 00           BRK  
5AB2: 03           ???  
5AB3: FF           ???  
5AB4: 00           BRK  
5AB5: 03           ???  
5AB6: FF           ???  
5AB7: 00           BRK  
5AB8: 03           ???  
5AB9: FF           ???  
5ABA: 00           BRK  
5ABB: 03           ???  
5ABC: 56 70        LSR  $70,X
5ABE: 0D 9A 5C     ORA  $5C9A
5AC1: 35 AA        AND  $AA,X
5AC3: 5C           ???  
5AC4: 35 AA        AND  $AA,X
5AC6: 9C           ???  
5AC7: 36 AA        ROL  $AA,X
5AC9: 9C           ???  
5ACA: 36 AA        ROL  $AA,X
5ACC: 9C           ???  
5ACD: 36 AB        ROL  $AB,X
5ACF: 5C           ???  
5AD0: 35 AA        AND  $AA,X
5AD2: 50 05        BVC  $5AD9
5AD4: FB           ???  
5AD5: 70 0D        BVS  $5AE4
5AD7: 7D 40 03     ADC  $0340,X
5ADA: 5D C0 03     EOR  $03C0,X
5ADD: DD C0 00     CMP  $00C0,X
5AE0: FF           ???  
5AE1: C0 BF        CPY  #$BF
5AE3: 0A           ASL  
5AE4: 0F           ???  
5AE5: C0 00        CPY  #$00
5AE7: 3F           ???  
5AE8: FF           ???  
5AE9: 00           BRK  
5AEA: FF           ???  
5AEB: F5 00        SBC  $00,X
5AED: FF           ???  
5AEE: F5 00        SBC  $00,X
5AF0: FF           ???  
5AF1: F5 70        SBC  $70,X
5AF3: FF           ???  
5AF4: 6D 70 3D     ADC  $3D70
5AF7: 6B           ???  
5AF8: 50 D6        BVC  $5AD0
5AFA: AB           ???  
5AFB: 5C           ???  
5AFC: D7           ???  
5AFD: AA           TAX  
5AFE: 5C           ???  
5AFF: 15 AA        ORA  $AA,X
5B01: DC           ???  
5B02: 35 EA        AND  $EA,X
5B04: D4           ???  
5B05: 05 7A        ORA  $7A
5B07: D7           ???  
5B08: 01 5F        ORA  ($5F,X)
5B0A: B7           ???  
5B0B: 03           ???  
5B0C: 57           ???  
5B0D: F7           ???  
5B0E: 00           BRK  
5B0F: 35 F7        AND  $F7,X
5B11: 00           BRK  
5B12: 0D 77 00     ORA  $0077
5B15: 03           ???  
5B16: FC           ???  
5B17: 00           BRK  
5B18: 03           ???  
5B19: C0 BF        CPY  #$BF
5B1B: 16 03        ASL  $03,X
5B1D: 57           ???  
5B1E: 00           BRK  
5B1F: 0D 55 00     ORA  $0055
5B22: 3F           ???  
5B23: B5 C0        LDA  $C0,X
5B25: FF           ???  
5B26: AD 70 FF     LDA  $FF70
5B29: AF           ???  
5B2A: 5C           ???  
5B2B: FD AB 5F     SBC  $5FAB,X
5B2E: FD AB F7     SBC  $F7AB,X
5B31: FD AA D7     SBC  $D7AA,X
5B34: FF           ???  
5B35: AA           TAX  
5B36: 53           ???  
5B37: FE A9 7F     INC  $7FA9,X
5B3A: 35 A5        AND  $A5,X
5B3C: FC           ???  
5B3D: 0D 55 C0     ORA  $C055
5B40: 03           ???  
5B41: 57           ???  
5B42: 00           BRK  
5B43: 00           BRK  
5B44: F0 BF        BEQ  $5B05
5B46: 06 28        ASL  $28
5B48: 00           BRK  
5B49: 00           BRK  
5B4A: 96 00        STX  $00,Y
5B4C: 00           BRK  
5B4D: 9A           TXS  
5B4E: 00           BRK  
5B4F: 00           BRK  
5B50: AA           TAX  
5B51: 00           BRK  
5B52: 00           BRK  
5B53: 28           PLP  
5B54: 00           BRK  
5B55: 00           BRK  
5B56: 80           ???  
5B57: 00           BRK  
5B58: 00           BRK  
5B59: 80           ???  
5B5A: 00           BRK  
5B5B: 02           ???  
5B5C: 00           BRK  
5B5D: 00           BRK  
5B5E: 02           ???  
5B5F: 00           BRK  
5B60: 00           BRK  
5B61: 08           PHP  
5B62: 00           BRK  
5B63: 00           BRK  
5B64: 08           PHP  
5B65: 00           BRK  
5B66: 00           BRK  
5B67: 20 00 00     JSR  $0000
5B6A: 20 00 00     JSR  $0000
5B6D: 80           ???  
5B6E: 00           BRK  
5B6F: 00           BRK  
5B70: 80           ???  
5B71: BF           ???  
5B72: 15 0A        ORA  $0A,X
5B74: 00           BRK  
5B75: 00           BRK  
5B76: 25 80        AND  $80
5B78: 00           BRK  
5B79: 25 80        AND  $80
5B7B: 00           BRK  
5B7C: 2A           ROL  
5B7D: 80           ???  
5B7E: 00           BRK  
5B7F: 0A           ASL  
5B80: 00           BRK  
5B81: 00           BRK  
5B82: 08           PHP  
5B83: 00           BRK  
5B84: 00           BRK  
5B85: 08           PHP  
5B86: 00           BRK  
5B87: 00           BRK  
5B88: 08           PHP  
5B89: 00           BRK  
5B8A: 00           BRK  
5B8B: 08           PHP  
5B8C: 00           BRK  
5B8D: 00           BRK  
5B8E: 08           PHP  
5B8F: 00           BRK  
5B90: 00           BRK  
5B91: 08           PHP  
5B92: 00           BRK  
5B93: 00           BRK  
5B94: 08           PHP  
5B95: 00           BRK  
5B96: 00           BRK  
5B97: 08           PHP  
5B98: 00           BRK  
5B99: 00           BRK  
5B9A: 08           PHP  
5B9B: 00           BRK  
5B9C: 00           BRK  
5B9D: 08           PHP  
5B9E: 00           BRK  
5B9F: 00           BRK  
5BA0: 08           PHP  
5BA1: 00           BRK  
5BA2: 00           BRK  
5BA3: 08           PHP  
5BA4: 00           BRK  
5BA5: 00           BRK  
5BA6: 08           PHP  
5BA7: 00           BRK  
5BA8: 00           BRK  
5BA9: 08           PHP  
5BAA: BF           ???  
5BAB: 09 28        ORA  #$28
5BAD: 00           BRK  
5BAE: 00           BRK  
5BAF: 96 00        STX  $00,Y
5BB1: 00           BRK  
5BB2: A6 00        LDX  $00
5BB4: 00           BRK  
5BB5: AA           TAX  
5BB6: 00           BRK  
5BB7: 00           BRK  
5BB8: 28           PLP  
5BB9: 00           BRK  
5BBA: 00           BRK  
5BBB: 02           ???  
5BBC: 00           BRK  
5BBD: 00           BRK  
5BBE: 02           ???  
5BBF: BF           ???  
5BC0: 03           ???  
5BC1: 80           ???  
5BC2: 00           BRK  
5BC3: 00           BRK  
5BC4: 80           ???  
5BC5: 00           BRK  
5BC6: 00           BRK  
5BC7: 20 00 00     JSR  $0000
5BCA: 20 00 00     JSR  $0000
5BCD: 08           PHP  
5BCE: 00           BRK  
5BCF: 00           BRK  
5BD0: 08           PHP  
5BD1: 00           BRK  
5BD2: 00           BRK  
5BD3: 02           ???  
5BD4: 00           BRK  
5BD5: 00           BRK  
5BD6: 02           ???  
5BD7: BF           ???  
5BD8: 1A           ???  
5BD9: 28           PLP  
5BDA: 00           BRK  
5BDB: 00           BRK  
5BDC: 9A           TXS  
5BDD: 00           BRK  
5BDE: 00           BRK  
5BDF: 5A           ???  
5BE0: CF           ???  
5BE1: 03           ???  
5BE2: AA           TAX  
5BE3: 00           BRK  
5BE4: 00           BRK  
5BE5: 28           PLP  
5BE6: BF           ???  
5BE7: 40           RTI  
5BE8: 02           ???  
5BE9: 00           BRK  
5BEA: 00           BRK  
5BEB: 02           ???  
5BEC: 00           BRK  
5BED: 00           BRK  
5BEE: 08           PHP  
5BEF: 00           BRK  
5BF0: 00           BRK  
5BF1: 08           PHP  
5BF2: 00           BRK  
5BF3: 00           BRK  
5BF4: 20 00 00     JSR  $0000
5BF7: 20 00 00     JSR  $0000
5BFA: 80           ???  
5BFB: 00           BRK  
5BFC: 00           BRK  
5BFD: 80           ???  
5BFE: 00           BRK  
5BFF: 02           ???  
5C00: 00           BRK  
5C01: 00           BRK  
5C02: 02           ???  
5C03: 00           BRK  
5C04: 00           BRK  
5C05: 28           PLP  
5C06: 00           BRK  
5C07: 00           BRK  
5C08: AA           TAX  
5C09: 00           BRK  
5C0A: 00           BRK  
5C0B: A6 00        LDX  $00
5C0D: 00           BRK  
5C0E: 96 00        STX  $00,Y
5C10: 00           BRK  
5C11: 28           PLP  
5C12: BF           ???  
5C13: 09 08        ORA  #$08
5C15: 00           BRK  
5C16: 00           BRK  
5C17: 08           PHP  
5C18: 00           BRK  
5C19: 00           BRK  
5C1A: 08           PHP  
5C1B: 00           BRK  
5C1C: 00           BRK  
5C1D: 08           PHP  
5C1E: 00           BRK  
5C1F: 00           BRK  
5C20: 08           PHP  
5C21: 00           BRK  
5C22: 00           BRK  
5C23: 08           PHP  
5C24: 00           BRK  
5C25: 00           BRK  
5C26: 08           PHP  
5C27: 00           BRK  
5C28: 00           BRK  
5C29: 08           PHP  
5C2A: 00           BRK  
5C2B: 00           BRK  
5C2C: 08           PHP  
5C2D: 00           BRK  
5C2E: 00           BRK  
5C2F: 08           PHP  
5C30: 00           BRK  
5C31: 00           BRK  
5C32: 08           PHP  
5C33: 00           BRK  
5C34: 00           BRK  
5C35: 08           PHP  
5C36: 00           BRK  
5C37: 00           BRK  
5C38: 08           PHP  
5C39: 00           BRK  
5C3A: 00           BRK  
5C3B: 08           PHP  
5C3C: 00           BRK  
5C3D: 00           BRK  
5C3E: 0A           ASL  
5C3F: 00           BRK  
5C40: 00           BRK  
5C41: 2A           ROL  
5C42: 80           ???  
5C43: 00           BRK  
5C44: 25 80        AND  $80
5C46: 00           BRK  
5C47: 25 80        AND  $80
5C49: 00           BRK  
5C4A: 0A           ASL  
5C4B: BF           ???  
5C4C: 15 80        ORA  $80,X
5C4E: 00           BRK  
5C4F: 00           BRK  
5C50: 80           ???  
5C51: 00           BRK  
5C52: 00           BRK  
5C53: 20 00 00     JSR  $0000
5C56: 20 00 00     JSR  $0000
5C59: 08           PHP  
5C5A: 00           BRK  
5C5B: 00           BRK  
5C5C: 08           PHP  
5C5D: 00           BRK  
5C5E: 00           BRK  
5C5F: 02           ???  
5C60: 00           BRK  
5C61: 00           BRK  
5C62: 02           ???  
5C63: BF           ???  
5C64: 03           ???  
5C65: 80           ???  
5C66: 00           BRK  
5C67: 00           BRK  
5C68: 80           ???  
5C69: 00           BRK  
5C6A: 00           BRK  
5C6B: 28           PLP  
5C6C: 00           BRK  
5C6D: 00           BRK  
5C6E: AA           TAX  
5C6F: 00           BRK  
5C70: 00           BRK  
5C71: 9A           TXS  
5C72: 00           BRK  
5C73: 00           BRK  
5C74: 96 00        STX  $00,Y
5C76: 00           BRK  
5C77: 28           PLP  
5C78: BF           ???  
5C79: 0A           ASL  
5C7A: 28           PLP  
5C7B: 00           BRK  
5C7C: 00           BRK  
5C7D: A6 AA        LDX  $AA
5C7F: AA           TAX  
5C80: A5 00        LDA  $00
5C82: 00           BRK  
5C83: AA           TAX  
5C84: 00           BRK  
5C85: 00           BRK  
5C86: 28           PLP  
5C87: BF           ???  
5C88: 2F           ???  
5C89: 0F           ???  
5C8A: F0 03        BEQ  $5C8F
5C8C: 3F           ???  
5C8D: FC           ???  
5C8E: 0D 35 FF     ORA  $FF35
5C91: 05 3D        ORA  $3D
5C93: FF           ???  
5C94: 37           ???  
5C95: D5 DF        CMP  $DF,X
5C97: 37           ???  
5C98: 5D 5F 14     EOR  $145F,X
5C9B: FD 5F 14     SBC  $145F,X
5C9E: 35 5C        AND  $5C,X
5CA0: DC           ???  
5CA1: 3A           ???  
5CA2: AC D7 3A     LDY  $3AD7
5CA5: AC 35 A9     LDY  $A935
5CA8: 6C 0D A9     JMP  ($A90D)
5CAB: 60           RTS  
5CAC: 37           ???  
5CAD: A5 70        LDA  $70
5CAF: 35 A5        AND  $A5,X
5CB1: 70 0D        BVS  $5CC0
5CB3: 55 80        EOR  $80,X
5CB5: 03           ???  
5CB6: 55 80        EOR  $80,X
5CB8: 03           ???  
5CB9: 96 C0        STX  $C0,Y
5CBB: 03           ???  
5CBC: AA           TAX  
5CBD: C0 03        CPY  #$03
5CBF: AA           TAX  
5CC0: 00           BRK  
5CC1: 02           ???  
5CC2: FF           ???  
5CC3: 00           BRK  
5CC4: 00           BRK  
5CC5: 02           ???  
5CC6: BB           ???  
5CC7: 00           BRK  
5CC8: 0E BB 00     ASL  $00BB
5CCB: 0E EB 00     ASL  $00EB
5CCE: 0D EB 00     ORA  $00EB
5CD1: 35 57        AND  $57,X
5CD3: 00           BRK  
5CD4: 35 5C        AND  $5C,X
5CD6: 00           BRK  
5CD7: 35 74        AND  $74,X
5CD9: 00           BRK  
5CDA: 15 DC        ORA  $DC,X
5CDC: 00           BRK  
5CDD: D5 DC        CMP  $DC,X
5CDF: 00           BRK  
5CE0: D7           ???  
5CE1: 50 00        BVC  $5CE3
5CE3: D7           ???  
5CE4: 70 00        BVS  $5CE6
5CE6: 17           ???  
5CE7: 70 00        BVS  $5CE9
5CE9: 37           ???  
5CEA: 50 00        BVC  $5CEC
5CEC: 35 DC        AND  $DC,X
5CEE: 00           BRK  
5CEF: 05 DC        ORA  $DC
5CF1: 00           BRK  
5CF2: 0E 1B 00     ASL  $001B
5CF5: 0E EB 00     ASL  $00EB
5CF8: 0A           ASL  
5CF9: EC 00 3B     CPX  $3B00
5CFC: B0 00        BCS  $5CFE
5CFE: 3C           ???  
5CFF: C0 BF        CPY  #$BF
5D01: 07           ???  
5D02: 0F           ???  
5D03: 00           BRK  
5D04: 00           BRK  
5D05: FB           ???  
5D06: 00           BRK  
5D07: FF           ???  
5D08: AB           ???  
5D09: 03           ???  
5D0A: 5D AF 03     EOR  $03AF,X
5D0D: 75 FB        ADC  $FB,X
5D0F: 03           ???  
5D10: D5 6B        CMP  $6B,X
5D12: 00           BRK  
5D13: 55 6C        EOR  $6C,X
5D15: 03           ???  
5D16: 55 F0        EOR  $F0,X
5D18: 0D 5F 00     ORA  $005F
5D1B: 0D 7D C0     ORA  $C07D
5D1E: 0D CE 80     ORA  $80CE
5D21: 0D 4E C0     ORA  $C04E
5D24: 0D 7B 00     ORA  $007B
5D27: 0D 4C 00     ORA  $004C
5D2A: 0D C0 00     ORA  $00C0
5D2D: 0D C0 00     ORA  $00C0
5D30: 3A           ???  
5D31: C0 00        CPY  #$00
5D33: EF           ???  
5D34: 00           BRK  
5D35: 00           BRK  
5D36: F0 BF        BEQ  $5CF7
5D38: 14           ???  
5D39: 13           ???  
5D3A: 00           BRK  
5D3B: 00           BRK  
5D3C: DF           ???  
5D3D: 00           BRK  
5D3E: 01 D7        ORA  ($D7,X)
5D40: 03           ???  
5D41: CD 57 3E     CMP  $3E57
5D44: BD 7F EA     LDA  $EA7F,X
5D47: AD FF AA     LDA  $AAFF
5D4A: AB           ???  
5D4B: 57           ???  
5D4C: AA           TAX  
5D4D: B5 55        LDA  $55,X
5D4F: AA           TAX  
5D50: D5 7D        CMP  $7D,X
5D52: AA           TAX  
5D53: D5 C3        CMP  $C3,X
5D55: AA           TAX  
5D56: 80           ???  
5D57: 00           BRK  
5D58: A0 BF        LDY  #$BF
5D5A: 2D C0 00     AND  $00C0
5D5D: 00           BRK  
5D5E: C0 00        CPY  #$00
5D60: 00           BRK  
5D61: C0 00        CPY  #$00
5D63: 00           BRK  
5D64: C0 00        CPY  #$00
5D66: 00           BRK  
5D67: C0 00        CPY  #$00
5D69: 00           BRK  
5D6A: 5C           ???  
5D6B: 00           BRK  
5D6C: 00           BRK  
5D6D: D4           ???  
5D6E: BF           ???  
5D6F: 16 0F        ASL  $0F,X
5D71: 00           BRK  
5D72: 03           ???  
5D73: 3B           ???  
5D74: 00           BRK  
5D75: 0E EC 0C     ASL  $0CEC
5D78: 3B           ???  
5D79: EC 37 3B     CPX  $3B37
5D7C: D4           ???  
5D7D: 37           ???  
5D7E: 35 F7        AND  $F7,X
5D80: 37           ???  
5D81: 05 75        ORA  $75
5D83: C5 0D        CMP  $0D
5D85: 5D 4D 03     EOR  $034D,X
5D88: 57           ???  
5D89: 7D 00 D7     ADC  $D700,X
5D8C: 73           ???  
5D8D: 00           BRK  
5D8E: 35 D0        AND  $D0,X
5D90: 00           BRK  
5D91: 35 DC        AND  $DC,X
5D93: 00           BRK  
5D94: 05 7C        ORA  $7C
5D96: 00           BRK  
5D97: 05 7F        ORA  $7F
5D99: 00           BRK  
5D9A: 0D 5B 00     ORA  $005B
5D9D: 01 6B        ORA  ($6B,X)
5D9F: 00           BRK  
5DA0: 01 7B        ORA  ($7B,X)
5DA2: 00           BRK  
5DA3: 03           ???  
5DA4: AF           ???  
5DA5: 00           BRK  
5DA6: 03           ???  
5DA7: AB           ???  
5DA8: 00           BRK  
5DA9: 00           BRK  
5DAA: EB           ???  
5DAB: 00           BRK  
5DAC: 00           BRK  
5DAD: 3C           ???  
5DAE: BF           ???  
5DAF: 0B           ???  
5DB0: 0F           ???  
5DB1: 00           BRK  
5DB2: 00           BRK  
5DB3: 3F           ???  
5DB4: C0 00        CPY  #$00
5DB6: 3F           ???  
5DB7: FC           ???  
5DB8: C0 37        CPY  #$37
5DBA: F7           ???  
5DBB: C0 1D        CPY  #$1D
5DBD: F7           ???  
5DBE: 70 55        BVS  $5E15
5DC0: F7           ???  
5DC1: 5C           ???  
5DC2: F5 D7        SBC  $D7,X
5DC4: 57           ???  
5DC5: D7           ???  
5DC6: DC           ???  
5DC7: DE AB 5C     DEC  $5CAB,X
5DCA: 3A           ???  
5DCB: 95 70        STA  $70,X
5DCD: EA           NOP  
5DCE: 55 C0        EOR  $C0,X
5DD0: AA           TAX  
5DD1: 57           ???  
5DD2: 00           BRK  
5DD3: AA           TAX  
5DD4: BC 00 AA     LDY  $AA00,X
5DD7: B0 00        BCS  $5DD9
5DD9: AA           TAX  
5DDA: C0 00        CPY  #$00
5DDC: AF           ???  
5DDD: 00           BRK  
5DDE: 00           BRK  
5DDF: F0 BF        BEQ  $5DA0
5DE1: 06 02        ASL  $02
5DE3: 02           ???  
5DE4: 00           BRK  
5DE5: 02           ???  
5DE6: 02           ???  
5DE7: 00           BRK  
5DE8: 02           ???  
5DE9: 02           ???  
5DEA: 00           BRK  
5DEB: 02           ???  
5DEC: 02           ???  
5DED: 00           BRK  
5DEE: 02           ???  
5DEF: 02           ???  
5DF0: 00           BRK  
5DF1: 02           ???  
5DF2: 02           ???  
5DF3: 00           BRK  
5DF4: 02           ???  
5DF5: 02           ???  
5DF6: 00           BRK  
5DF7: 02           ???  
5DF8: 02           ???  
5DF9: 00           BRK  
5DFA: 02           ???  
5DFB: 02           ???  
5DFC: 00           BRK  
5DFD: 02           ???  
5DFE: 02           ???  
5DFF: 00           BRK  
5E00: 02           ???  
5E01: 02           ???  
5E02: 00           BRK  
5E03: 02           ???  
5E04: 02           ???  
5E05: 00           BRK  
5E06: 02           ???  
5E07: 02           ???  
5E08: 00           BRK  
5E09: 03           ???  
5E0A: 02           ???  
5E0B: 00           BRK  
5E0C: 02           ???  
5E0D: 03           ???  
5E0E: 00           BRK  
5E0F: 03           ???  
5E10: 02           ???  
5E11: C0 02        CPY  #$02
5E13: CA           DEX  
5E14: B0 0A        BCS  $5E20
5E16: BA           TSX  
5E17: AC 2A AE     LDY  $AE2A
5E1A: A8           TAY  
5E1B: AA           TAX  
5E1C: A8           TAY  
5E1D: BF           ???  
5E1E: 05 02        ORA  $02
5E20: 02           ???  
5E21: 00           BRK  
5E22: 02           ???  
5E23: 02           ???  
5E24: 00           BRK  
5E25: 02           ???  
5E26: 02           ???  
5E27: 00           BRK  
5E28: 02           ???  
5E29: 02           ???  
5E2A: 00           BRK  
5E2B: 02           ???  
5E2C: 02           ???  
5E2D: 00           BRK  
5E2E: 02           ???  
5E2F: 02           ???  
5E30: 00           BRK  
5E31: 02           ???  
5E32: 02           ???  
5E33: 00           BRK  
5E34: 02           ???  
5E35: 02           ???  
5E36: 00           BRK  
5E37: 02           ???  
5E38: 02           ???  
5E39: 00           BRK  
5E3A: 02           ???  
5E3B: 02           ???  
5E3C: 00           BRK  
5E3D: 02           ???  
5E3E: 02           ???  
5E3F: 00           BRK  
5E40: 02           ???  
5E41: 02           ???  
5E42: 00           BRK  
5E43: 02           ???  
5E44: 02           ???  
5E45: 00           BRK  
5E46: 02           ???  
5E47: 02           ???  
5E48: 00           BRK  
5E49: 02           ???  
5E4A: 02           ???  
5E4B: 00           BRK  
5E4C: 02           ???  
5E4D: 02           ???  
5E4E: 00           BRK  
5E4F: 02           ???  
5E50: 02           ???  
5E51: 00           BRK  
5E52: 02           ???  
5E53: 02           ???  
5E54: 00           BRK  
5E55: 02           ???  
5E56: 02           ???  
5E57: 00           BRK  
5E58: 02           ???  
5E59: 02           ???  
5E5A: 00           BRK  
5E5B: 02           ???  
5E5C: 02           ???  
5E5D: 00           BRK  
5E5E: 00           BRK  
5E5F: 02           ???  
5E60: AA           TAX  
5E61: BF           ???  
5E62: 4D 33 FF     EOR  $FF33
5E65: F0 F3        BEQ  $5E5A
5E67: 33           ???  
5E68: 30 33        BMI  $5E9D
5E6A: 33           ???  
5E6B: 30 33        BMI  $5EA0
5E6D: 33           ???  
5E6E: 30 FF        BMI  $5E6F
5E70: FF           ???  
5E71: F0 BF        BEQ  $5E32
5E73: 06 02        ASL  $02
5E75: 20 00 09     JSR  $0900
5E78: 98           TYA  
5E79: 00           BRK  
5E7A: 27           ???  
5E7B: 76 00        ROR  $00,X
5E7D: A9 9A        LDA  #$9A
5E7F: A0 AA        LDY  #$AA
5E81: AA           TAX  
5E82: 90 AA        BCC  $5E2E
5E84: AA           TAX  
5E85: A0 2A        LDY  #$2A
5E87: AA           TAX  
5E88: 80           ???  
5E89: 0A           ASL  
5E8A: A8           TAY  
5E8B: 00           BRK  
5E8C: 0A           ASL  
5E8D: A0 00        LDY  #$00
5E8F: 00           BRK  
5E90: 02           ???  
5E91: 00           BRK  
5E92: 00           BRK  
5E93: 02           ???  
5E94: 00           BRK  
5E95: 00           BRK  
5E96: 02           ???  
5E97: 00           BRK  
5E98: 00           BRK  
5E99: 02           ???  
5E9A: 00           BRK  
5E9B: 00           BRK  
5E9C: 02           ???  
5E9D: 00           BRK  
5E9E: 00           BRK  
5E9F: 02           ???  
5EA0: 00           BRK  
5EA1: 00           BRK  
5EA2: 02           ???  
5EA3: 00           BRK  
5EA4: 00           BRK  
5EA5: 02           ???  
5EA6: 00           BRK  
5EA7: 00           BRK  
5EA8: 02           ???  
5EA9: 00           BRK  
5EAA: 00           BRK  
5EAB: 02           ???  
5EAC: 00           BRK  
5EAD: 00           BRK  
5EAE: 02           ???  
5EAF: 00           BRK  
5EB0: 00           BRK  
5EB1: 02           ???  
5EB2: 00           BRK  
5EB3: 00           BRK  
5EB4: 02           ???  
5EB5: 00           BRK  
5EB6: 00           BRK  
5EB7: 02           ???  
5EB8: 00           BRK  
5EB9: 00           BRK  
5EBA: 02           ???  
5EBB: 00           BRK  
5EBC: 00           BRK  
5EBD: 02           ???  
5EBE: 00           BRK  
5EBF: 00           BRK  
5EC0: 02           ???  
5EC1: 00           BRK  
5EC2: 00           BRK  
5EC3: 02           ???  
5EC4: 00           BRK  
5EC5: 00           BRK  
5EC6: 02           ???  
5EC7: 00           BRK  
5EC8: 00           BRK  
5EC9: 02           ???  
5ECA: 00           BRK  
5ECB: 00           BRK  
5ECC: 02           ???  
5ECD: BF           ???  
5ECE: 03           ???  
5ECF: 02           ???  
5ED0: AA           TAX  
5ED1: 00           BRK  
5ED2: 00           BRK  
5ED3: 02           ???  
5ED4: 00           BRK  
5ED5: 00           BRK  
5ED6: 02           ???  
5ED7: 00           BRK  
5ED8: 00           BRK  
5ED9: 02           ???  
5EDA: 00           BRK  
5EDB: 00           BRK  
5EDC: 02           ???  
5EDD: 00           BRK  
5EDE: 00           BRK  
5EDF: 02           ???  
5EE0: 00           BRK  
5EE1: 00           BRK  
5EE2: 02           ???  
5EE3: 00           BRK  
5EE4: 00           BRK  
5EE5: 02           ???  
5EE6: 00           BRK  
5EE7: 00           BRK  
5EE8: 02           ???  
5EE9: 00           BRK  
5EEA: 00           BRK  
5EEB: 02           ???  
5EEC: 00           BRK  
5EED: 00           BRK  
5EEE: 02           ???  
5EEF: 00           BRK  
5EF0: 00           BRK  
5EF1: 02           ???  
5EF2: 00           BRK  
5EF3: 00           BRK  
5EF4: 02           ???  
5EF5: 00           BRK  
5EF6: 00           BRK  
5EF7: 02           ???  
5EF8: 00           BRK  
5EF9: 00           BRK  
5EFA: 02           ???  
5EFB: 00           BRK  
5EFC: 00           BRK  
5EFD: 02           ???  
5EFE: 00           BRK  
5EFF: 00           BRK  
5F00: 02           ???  
5F01: 00           BRK  
5F02: 00           BRK  
5F03: 02           ???  
5F04: 00           BRK  
5F05: 00           BRK  
5F06: 02           ???  
5F07: 00           BRK  
5F08: 00           BRK  
5F09: 02           ???  
5F0A: 00           BRK  
5F0B: 00           BRK  
5F0C: 02           ???  
5F0D: 00           BRK  
5F0E: 00           BRK  
5F0F: 02           ???  
5F10: BB           ???  
5F11: 5A           ???  
5F12: 30 5F        BMI  $5F73
5F14: EE 05 A8     INC  $A805
5F17: 00           BRK  
5F18: FF           ???  
5F19: 00           BRK  
5F1A: FF           ???  
5F1B: 00           BRK  
5F1C: FF           ???  
5F1D: 00           BRK  
5F1E: FF           ???  
5F1F: A5 FF        LDA  $FF
5F21: 00           BRK  
5F22: FF           ???  
5F23: 00           BRK  
5F24: FF           ???  
5F25: 00           BRK  
5F26: FF           ???  
5F27: 00           BRK  
5F28: FD 00 F7     SBC  $F700,X
5F2B: 00           BRK  
5F2C: FF           ???  
5F2D: 00           BRK  
5F2E: FF           ???  
5F2F: 00           BRK  
5F30: FF           ???  
5F31: 00           BRK  
5F32: FF           ???  
5F33: 00           BRK  
5F34: FF           ???  
5F35: 00           BRK  
5F36: FF           ???  
5F37: 00           BRK  
5F38: FF           ???  
5F39: 00           BRK  
5F3A: FF           ???  
5F3B: 00           BRK  
5F3C: FF           ???  
5F3D: 00           BRK  
5F3E: FF           ???  
5F3F: 00           BRK  
5F40: FF           ???  
5F41: 00           BRK  
5F42: FF           ???  
5F43: 00           BRK  
5F44: FF           ???  
5F45: 00           BRK  
5F46: FF           ???  
5F47: 00           BRK  
5F48: FF           ???  
5F49: 00           BRK  
5F4A: BB           ???  
5F4B: D9 FF 58     CMP  $58FF,Y
5F4E: F7           ???  
5F4F: 00           BRK  
5F50: FF           ???  
5F51: 00           BRK  
5F52: FF           ???  
5F53: 00           BRK  
5F54: FF           ???  
5F55: 00           BRK  
5F56: FF           ???  
5F57: 00           BRK  
5F58: FF           ???  
5F59: 00           BRK  
5F5A: FF           ???  
5F5B: 00           BRK  
5F5C: FF           ???  
5F5D: 00           BRK  
5F5E: FF           ???  
5F5F: 00           BRK  
5F60: FF           ???  
5F61: 00           BRK  
5F62: FF           ???  
5F63: 00           BRK  
5F64: FF           ???  
5F65: 00           BRK  
5F66: FF           ???  
5F67: 00           BRK  
5F68: FF           ???  
5F69: 00           BRK  
5F6A: FF           ???  
5F6B: 00           BRK  
5F6C: FF           ???  
5F6D: 00           BRK  
5F6E: FF           ???  
5F6F: 00           BRK  
5F70: FF           ???  
5F71: 00           BRK  
5F72: FF           ???  
5F73: 00           BRK  
5F74: FF           ???  
5F75: 00           BRK  
5F76: FF           ???  
5F77: 00           BRK  
5F78: FF           ???  
5F79: 00           BRK  
5F7A: FF           ???  
5F7B: 00           BRK  
5F7C: FF           ???  
5F7D: 00           BRK  
5F7E: FF           ???  
5F7F: 00           BRK  
5F80: FF           ???  
5F81: 00           BRK  
5F82: FF           ???  
5F83: 00           BRK  
5F84: FF           ???  
5F85: 00           BRK  
5F86: FF           ???  
5F87: 00           BRK  
5F88: FF           ???  
5F89: 00           BRK  
5F8A: FF           ???  
5F8B: 58           CLI  
5F8C: 58           CLI  
5F8D: 02           ???  
5F8E: 00           BRK  
5F8F: 00           BRK  
5F90: 02           ???  
5F91: 00           BRK  
5F92: 00           BRK  
5F93: 02           ???  
5F94: 00           BRK  
5F95: 00           BRK  
5F96: 02           ???  
5F97: 00           BRK  
5F98: 00           BRK  
5F99: 02           ???  
5F9A: 00           BRK  
5F9B: 00           BRK  
5F9C: 02           ???  
5F9D: 00           BRK  
5F9E: 00           BRK  
5F9F: 02           ???  
5FA0: 00           BRK  
5FA1: 00           BRK  
5FA2: 02           ???  
5FA3: 00           BRK  
5FA4: 00           BRK  
5FA5: 02           ???  
5FA6: 00           BRK  
5FA7: 00           BRK  
5FA8: 02           ???  
5FA9: 00           BRK  
5FAA: 00           BRK  
5FAB: 02           ???  
5FAC: 00           BRK  
5FAD: 00           BRK  
5FAE: 02           ???  
5FAF: 00           BRK  
5FB0: 00           BRK  
5FB1: 02           ???  
5FB2: 00           BRK  
5FB3: 00           BRK  
5FB4: 02           ???  
5FB5: 00           BRK  
5FB6: 00           BRK  
5FB7: 02           ???  
5FB8: 00           BRK  
5FB9: 00           BRK  
5FBA: 02           ???  
5FBB: 00           BRK  
5FBC: 00           BRK  
5FBD: 02           ???  
5FBE: 00           BRK  
5FBF: 00           BRK  
5FC0: 02           ???  
5FC1: 00           BRK  
5FC2: 00           BRK  
5FC3: 02           ???  
5FC4: BF           ???  
5FC5: 03           ???  
5FC6: 02           ???  
5FC7: AA           TAX  
5FC8: 00           BRK  
5FC9: 00           BRK  
5FCA: 02           ???  
5FCB: 00           BRK  
5FCC: 00           BRK  
5FCD: 02           ???  
5FCE: 00           BRK  
5FCF: 00           BRK  
5FD0: 02           ???  
5FD1: 00           BRK  
5FD2: 00           BRK  
5FD3: 02           ???  
5FD4: 00           BRK  
5FD5: 00           BRK  
5FD6: 02           ???  
5FD7: 00           BRK  
5FD8: 00           BRK  
5FD9: 02           ???  
5FDA: 00           BRK  
5FDB: 00           BRK  
5FDC: 02           ???  
5FDD: 00           BRK  
5FDE: 00           BRK  
5FDF: 02           ???  
5FE0: 00           BRK  
5FE1: 00           BRK  
5FE2: 02           ???  
5FE3: 00           BRK  
5FE4: 00           BRK  
5FE5: 02           ???  
5FE6: 00           BRK  
5FE7: 00           BRK  
5FE8: 02           ???  
5FE9: 00           BRK  
5FEA: 00           BRK  
5FEB: 02           ???  
5FEC: 00           BRK  
5FED: 00           BRK  
5FEE: 02           ???  
5FEF: 00           BRK  
5FF0: 00           BRK  
5FF1: 02           ???  
5FF2: 00           BRK  
5FF3: 00           BRK  
5FF4: 02           ???  
5FF5: 00           BRK  
5FF6: 00           BRK  
5FF7: 02           ???  
5FF8: 00           BRK  
5FF9: 00           BRK  
5FFA: 02           ???  
5FFB: 00           BRK  
5FFC: 00           BRK  
5FFD: 02           ???  
5FFE: 00           BRK  
5FFF: 00           BRK  
6000: 02           ???  
6001: 00           BRK  
6002: 00           BRK  
6003: 02           ???  
6004: 00           BRK  
6005: 00           BRK  
6006: 02           ???  
6007: BB           ???  
6008: 5A           ???  
6009: 30 5F        BMI  $606A
600B: EE 05 A8     INC  $A805
600E: 00           BRK  
600F: FF           ???  
6010: 00           BRK  
6011: FF           ???  
6012: 00           BRK  
6013: FF           ???  
6014: 00           BRK  
6015: FF           ???  
6016: A5 FF        LDA  $FF
6018: 00           BRK  
6019: FF           ???  
601A: 00           BRK  
601B: FF           ???  
601C: 00           BRK  
601D: FF           ???  
601E: 00           BRK  
601F: FD 00 F7     SBC  $F700,X
6022: 00           BRK  
6023: FF           ???  
6024: 00           BRK  
6025: FF           ???  
6026: 00           BRK  
6027: FF           ???  
6028: 00           BRK  
6029: FF           ???  
602A: 00           BRK  
602B: FF           ???  
602C: 00           BRK  
602D: FF           ???  
602E: 00           BRK  
602F: FF           ???  
6030: 00           BRK  
6031: FF           ???  
6032: 00           BRK  
6033: FF           ???  
6034: 00           BRK  
6035: FF           ???  
6036: 00           BRK  
6037: FF           ???  
6038: 00           BRK  
6039: FF           ???  
603A: 00           BRK  
603B: FF           ???  
603C: 00           BRK  
603D: FF           ???  
603E: 00           BRK  
603F: FF           ???  
6040: 00           BRK  
6041: BB           ???  
6042: D9 FF 58     CMP  $58FF,Y
6045: F7           ???  
6046: 00           BRK  
6047: FF           ???  
6048: 00           BRK  
6049: FF           ???  
604A: 00           BRK  
604B: FF           ???  
604C: 00           BRK  
604D: FF           ???  
604E: 00           BRK  
604F: FF           ???  
6050: 00           BRK  
6051: FF           ???  
6052: 00           BRK  
6053: FF           ???  
6054: 00           BRK  
6055: FF           ???  
6056: 00           BRK  
6057: FF           ???  
6058: 00           BRK  
6059: FF           ???  
605A: 00           BRK  
605B: FF           ???  
605C: 00           BRK  
605D: FF           ???  
605E: 00           BRK  
605F: FF           ???  
6060: 00           BRK  
6061: FF           ???  
6062: 00           BRK  
6063: FF           ???  
6064: 00           BRK  
6065: FF           ???  
6066: 00           BRK  
6067: FF           ???  
6068: 00           BRK  
6069: FF           ???  
606A: 00           BRK  
606B: FF           ???  
606C: 00           BRK  
606D: FF           ???  
606E: 00           BRK  
606F: FF           ???  
6070: 00           BRK  
6071: FF           ???  
6072: 00           BRK  
6073: FF           ???  
6074: 00           BRK  
6075: FF           ???  
6076: 00           BRK  
6077: FF           ???  
6078: 00           BRK  
6079: FF           ???  
607A: 00           BRK  
607B: FF           ???  
607C: 00           BRK  
607D: FF           ???  
607E: 00           BRK  
607F: FF           ???  
6080: 00           BRK  
6081: FF           ???  
6082: 58           CLI  
6083: 58           CLI  
6084: 02           ???  
6085: 00           BRK  
6086: 00           BRK  
6087: 02           ???  
6088: 00           BRK  
6089: 00           BRK  
608A: 02           ???  
608B: 00           BRK  
608C: 00           BRK  
608D: 02           ???  
608E: 00           BRK  
608F: 00           BRK  
6090: 02           ???  
6091: 00           BRK  
6092: 00           BRK  
6093: 02           ???  
6094: 00           BRK  
6095: 00           BRK  
6096: 02           ???  
6097: 00           BRK  
6098: 00           BRK  
6099: 02           ???  
609A: 00           BRK  
609B: 00           BRK  
609C: 02           ???  
609D: 00           BRK  
609E: 00           BRK  
609F: 02           ???  
60A0: 00           BRK  
60A1: 00           BRK  
60A2: 02           ???  
60A3: 00           BRK  
60A4: 00           BRK  
60A5: 02           ???  
60A6: 00           BRK  
60A7: 00           BRK  
60A8: 02           ???  
60A9: 00           BRK  
60AA: 00           BRK  
60AB: 02           ???  
60AC: 00           BRK  
60AD: 00           BRK  
60AE: 02           ???  
60AF: 00           BRK  
60B0: 00           BRK  
60B1: 02           ???  
60B2: 00           BRK  
60B3: 00           BRK  
60B4: 02           ???  
60B5: 00           BRK  
60B6: 00           BRK  
60B7: 02           ???  
60B8: 00           BRK  
60B9: 00           BRK  
60BA: 02           ???  
60BB: BF           ???  
60BC: 03           ???  
60BD: 02           ???  
60BE: AA           TAX  
60BF: 00           BRK  
60C0: 00           BRK  
60C1: 02           ???  
60C2: 00           BRK  
60C3: 00           BRK  
60C4: 02           ???  
60C5: 00           BRK  
60C6: 00           BRK  
60C7: 02           ???  
60C8: 00           BRK  
60C9: 00           BRK  
60CA: 02           ???  
60CB: 00           BRK  
60CC: 00           BRK  
60CD: 02           ???  
60CE: 00           BRK  
60CF: 00           BRK  
60D0: 02           ???  
60D1: 00           BRK  
60D2: 00           BRK  
60D3: 02           ???  
60D4: 00           BRK  
60D5: 00           BRK  
60D6: 02           ???  
60D7: 00           BRK  
60D8: 00           BRK  
60D9: 02           ???  
60DA: 00           BRK  
60DB: 00           BRK  
60DC: 02           ???  
60DD: 00           BRK  
60DE: 00           BRK  
60DF: 02           ???  
60E0: 00           BRK  
60E1: 00           BRK  
60E2: 02           ???  
60E3: 00           BRK  
60E4: 00           BRK  
60E5: 02           ???  
60E6: 00           BRK  
60E7: 00           BRK  
60E8: 02           ???  
60E9: 00           BRK  
60EA: 00           BRK  
60EB: 02           ???  
60EC: 00           BRK  
60ED: 00           BRK  
60EE: 02           ???  
60EF: 00           BRK  
60F0: 00           BRK  
60F1: 02           ???  
60F2: 00           BRK  
60F3: 00           BRK  
60F4: 02           ???  
60F5: 00           BRK  
60F6: 00           BRK  
60F7: 02           ???  
60F8: 00           BRK  
60F9: 00           BRK  
60FA: 02           ???  
60FB: 00           BRK  
60FC: 00           BRK  
60FD: 02           ???  
60FE: BB           ???  
60FF: 5A           ???  
6100: 30 5F        BMI  $6161
6102: EE 05 A8     INC  $A805
6105: 00           BRK  
6106: FF           ???  
6107: 00           BRK  
6108: FF           ???  
6109: 00           BRK  
610A: FF           ???  
610B: 00           BRK  
610C: FF           ???  
610D: A5 FF        LDA  $FF
610F: 00           BRK  
6110: FF           ???  
6111: 00           BRK  
6112: FF           ???  
6113: 00           BRK  
6114: FF           ???  
6115: 00           BRK  
6116: FD 00 F7     SBC  $F700,X
6119: 00           BRK  
611A: FF           ???  
611B: 00           BRK  
611C: FF           ???  
611D: 00           BRK  
611E: FF           ???  
611F: 00           BRK  
6120: FF           ???  
6121: 00           BRK  
6122: FF           ???  
6123: 00           BRK  
6124: FF           ???  
6125: 00           BRK  
6126: FF           ???  
6127: 00           BRK  
6128: FF           ???  
6129: 00           BRK  
612A: FF           ???  
612B: 00           BRK  
612C: FF           ???  
612D: 00           BRK  
612E: FF           ???  
612F: 00           BRK  
6130: FF           ???  
6131: 00           BRK  
6132: FF           ???  
6133: 00           BRK  
6134: FF           ???  
6135: 00           BRK  
6136: FF           ???  
6137: 00           BRK  
6138: BB           ???  
6139: D9 FF 58     CMP  $58FF,Y
613C: F7           ???  
613D: 00           BRK  
613E: FF           ???  
613F: 00           BRK  
6140: FF           ???  
6141: 00           BRK  
6142: FF           ???  
6143: 00           BRK  
6144: FF           ???  
6145: 00           BRK  
6146: FF           ???  
6147: 00           BRK  
6148: FF           ???  
6149: 00           BRK  
614A: FF           ???  
614B: 00           BRK  
614C: FF           ???  
614D: 00           BRK  
614E: FF           ???  
614F: 00           BRK  
6150: FF           ???  
6151: 00           BRK  
6152: FF           ???  
6153: 00           BRK  
6154: FF           ???  
6155: 00           BRK  
6156: FF           ???  
6157: 00           BRK  
6158: FF           ???  
6159: 00           BRK  
615A: FF           ???  
615B: 00           BRK  
615C: FF           ???  
615D: 00           BRK  
615E: FF           ???  
615F: 00           BRK  
6160: FF           ???  
6161: 00           BRK  
6162: FF           ???  
6163: 00           BRK  
6164: FF           ???  
6165: 00           BRK  
6166: FF           ???  
6167: 00           BRK  
6168: FF           ???  
6169: 00           BRK  
616A: FF           ???  
616B: 00           BRK  
616C: FF           ???  
616D: 00           BRK  
616E: FF           ???  
616F: 00           BRK  
6170: FF           ???  
6171: 00           BRK  
6172: FF           ???  
6173: 00           BRK  
6174: FF           ???  
6175: 00           BRK  
6176: FF           ???  
6177: 00           BRK  
6178: FF           ???  
6179: 58           CLI  
617A: 58           CLI  
617B: 02           ???  
617C: 00           BRK  
617D: 00           BRK  
617E: 02           ???  
617F: 00           BRK  
6180: 00           BRK  
6181: 02           ???  
6182: 00           BRK  
6183: 00           BRK  
6184: 02           ???  
6185: 00           BRK  
6186: 00           BRK  
6187: 02           ???  
6188: 00           BRK  
6189: 00           BRK  
618A: 02           ???  
618B: 00           BRK  
618C: 00           BRK  
618D: 02           ???  
618E: 00           BRK  
618F: 00           BRK  
6190: 02           ???  
6191: 00           BRK  
6192: 00           BRK  
6193: 02           ???  
6194: 00           BRK  
6195: 00           BRK  
6196: 02           ???  
6197: 00           BRK  
6198: 00           BRK  
6199: 02           ???  
619A: 00           BRK  
619B: 00           BRK  
619C: 02           ???  
619D: 00           BRK  
619E: 00           BRK  
619F: 02           ???  
61A0: 00           BRK  
61A1: 00           BRK  
61A2: 02           ???  
61A3: 00           BRK  
61A4: 00           BRK  
61A5: 02           ???  
61A6: 00           BRK  
61A7: 00           BRK  
61A8: 02           ???  
61A9: 00           BRK  
61AA: 00           BRK  
61AB: 02           ???  
61AC: 00           BRK  
61AD: 00           BRK  
61AE: 02           ???  
61AF: 00           BRK  
61B0: 00           BRK  
61B1: 02           ???  
61B2: BF           ???  
61B3: 03           ???  
61B4: 02           ???  
61B5: AA           TAX  
61B6: 00           BRK  
61B7: 00           BRK  
61B8: 02           ???  
61B9: 00           BRK  
61BA: 00           BRK  
61BB: 02           ???  
61BC: 00           BRK  
61BD: 00           BRK  
61BE: 02           ???  
61BF: 00           BRK  
61C0: 00           BRK  
61C1: 02           ???  
61C2: 00           BRK  
61C3: 00           BRK  
61C4: 02           ???  
61C5: 00           BRK  
61C6: 00           BRK  
61C7: 02           ???  
61C8: 00           BRK  
61C9: 00           BRK  
61CA: 02           ???  
61CB: 00           BRK  
61CC: 00           BRK  
61CD: 02           ???  
61CE: 00           BRK  
61CF: 00           BRK  
61D0: 02           ???  
61D1: 00           BRK  
61D2: 00           BRK  
61D3: 02           ???  
61D4: 00           BRK  
61D5: 00           BRK  
61D6: 02           ???  
61D7: 00           BRK  
61D8: 00           BRK  
61D9: 02           ???  
61DA: 00           BRK  
61DB: 00           BRK  
61DC: 02           ???  
61DD: 00           BRK  
61DE: 00           BRK  
61DF: 02           ???  
61E0: 00           BRK  
61E1: 00           BRK  
61E2: 02           ???  
61E3: 00           BRK  
61E4: 00           BRK  
61E5: 02           ???  
61E6: 00           BRK  
61E7: 00           BRK  
61E8: 02           ???  
61E9: 00           BRK  
61EA: 00           BRK  
61EB: 02           ???  
61EC: 00           BRK  
61ED: 00           BRK  
61EE: 02           ???  
61EF: 00           BRK  
61F0: 00           BRK  
61F1: 02           ???  
61F2: 00           BRK  
61F3: 00           BRK  
61F4: 02           ???  
61F5: BB           ???  
61F6: 5A           ???  
61F7: 30 5F        BMI  $6258
61F9: EE 05 A8     INC  $A805
61FC: 00           BRK  
61FD: FF           ???  
61FE: 00           BRK  
61FF: FF           ???  
6200: 00           BRK  
6201: FF           ???  
6202: 00           BRK  
6203: FF           ???  
6204: A5 FF        LDA  $FF
6206: 00           BRK  
6207: FF           ???  
6208: 00           BRK  
6209: FF           ???  
620A: 00           BRK  
620B: FF           ???  
620C: 00           BRK  
620D: FD 00 F7     SBC  $F700,X
6210: 00           BRK  
6211: FF           ???  
6212: 00           BRK  
6213: FF           ???  
6214: 00           BRK  
6215: FF           ???  
6216: 00           BRK  
6217: FF           ???  
6218: 00           BRK  
6219: FF           ???  
621A: 00           BRK  
621B: FF           ???  
621C: 00           BRK  
621D: FF           ???  
621E: 00           BRK  
621F: FF           ???  
6220: 00           BRK  
6221: FF           ???  
6222: 00           BRK  
6223: FF           ???  
6224: 00           BRK  
6225: FF           ???  
6226: 00           BRK  
6227: FF           ???  
6228: 00           BRK  
6229: FF           ???  
622A: 00           BRK  
622B: FF           ???  
622C: 00           BRK  
622D: FF           ???  
622E: 00           BRK  
622F: BB           ???  
6230: D9 FF 58     CMP  $58FF,Y
6233: F7           ???  
6234: 00           BRK  
6235: FF           ???  
6236: 00           BRK  
6237: FF           ???  
6238: 00           BRK  
6239: FF           ???  
623A: 00           BRK  
623B: FF           ???  
623C: 00           BRK  
623D: FF           ???  
623E: 00           BRK  
623F: FF           ???  
6240: 00           BRK  
6241: FF           ???  
6242: 00           BRK  
6243: FF           ???  
6244: 00           BRK  
6245: FF           ???  
6246: 00           BRK  
6247: FF           ???  
6248: 00           BRK  
6249: FF           ???  
624A: 00           BRK  
624B: FF           ???  
624C: 00           BRK  
624D: FF           ???  
624E: 00           BRK  
624F: FF           ???  
6250: 00           BRK  
6251: FF           ???  
6252: 00           BRK  
6253: FF           ???  
6254: 00           BRK  
6255: FF           ???  
6256: 00           BRK  
6257: FF           ???  
6258: 00           BRK  
6259: FF           ???  
625A: 00           BRK  
625B: FF           ???  
625C: 00           BRK  
625D: FF           ???  
625E: 00           BRK  
625F: FF           ???  
6260: 00           BRK  
6261: FF           ???  
6262: 00           BRK  
6263: FF           ???  
6264: 00           BRK  
6265: FF           ???  
6266: 00           BRK  
6267: FF           ???  
6268: 00           BRK  
6269: FF           ???  
626A: 00           BRK  
626B: FF           ???  
626C: 00           BRK  
626D: FF           ???  
626E: 00           BRK  
626F: FF           ???  
6270: 58           CLI  
6271: 58           CLI  
6272: 02           ???  
6273: 00           BRK  
6274: 00           BRK  
6275: 02           ???  
6276: 00           BRK  
6277: 00           BRK  
6278: 02           ???  
6279: 00           BRK  
627A: 00           BRK  
627B: 02           ???  
627C: 00           BRK  
627D: 00           BRK  
627E: 02           ???  
627F: 00           BRK  
6280: 00           BRK  
6281: 02           ???  
6282: 00           BRK  
6283: 00           BRK  
6284: 02           ???  
6285: 00           BRK  
6286: 00           BRK  
6287: 02           ???  
6288: 00           BRK  
6289: 00           BRK  
628A: 02           ???  
628B: 00           BRK  
628C: 00           BRK  
628D: 02           ???  
628E: 00           BRK  
628F: 00           BRK  
6290: 02           ???  
6291: 00           BRK  
6292: 00           BRK  
6293: 02           ???  
6294: 00           BRK  
6295: 00           BRK  
6296: 02           ???  
6297: 00           BRK  
6298: 00           BRK  
6299: 02           ???  
629A: 00           BRK  
629B: 00           BRK  
629C: 02           ???  
629D: 00           BRK  
629E: 00           BRK  
629F: 02           ???  
62A0: 00           BRK  
62A1: 00           BRK  
62A2: 02           ???  
62A3: 00           BRK  
62A4: 00           BRK  
62A5: 02           ???  
62A6: 00           BRK  
62A7: 00           BRK  
62A8: 02           ???  
62A9: BF           ???  
62AA: 03           ???  
62AB: 02           ???  
62AC: AA           TAX  
62AD: 00           BRK  
62AE: 00           BRK  
62AF: 02           ???  
62B0: 00           BRK  
62B1: 00           BRK  
62B2: 02           ???  
62B3: 00           BRK  
62B4: 00           BRK  
62B5: 02           ???  
62B6: 00           BRK  
62B7: 00           BRK  
62B8: 02           ???  
62B9: 00           BRK  
62BA: 00           BRK  
62BB: 02           ???  
62BC: 00           BRK  
62BD: 00           BRK  
62BE: 02           ???  
62BF: 00           BRK  
62C0: 00           BRK  
62C1: 02           ???  
62C2: 00           BRK  
62C3: 00           BRK  
62C4: 02           ???  
62C5: 00           BRK  
62C6: 00           BRK  
62C7: 02           ???  
62C8: 00           BRK  
62C9: 00           BRK  
62CA: 02           ???  
62CB: 00           BRK  
62CC: 00           BRK  
62CD: 02           ???  
62CE: 00           BRK  
62CF: 00           BRK  
62D0: 02           ???  
62D1: 00           BRK  
62D2: 00           BRK  
62D3: 02           ???  
62D4: 00           BRK  
62D5: 00           BRK  
62D6: 02           ???  
62D7: 00           BRK  
62D8: 00           BRK  
62D9: 02           ???  
62DA: 00           BRK  
62DB: 00           BRK  
62DC: 02           ???  
62DD: 00           BRK  
62DE: 00           BRK  
62DF: 02           ???  
62E0: 00           BRK  
62E1: 00           BRK  
62E2: 02           ???  
62E3: 00           BRK  
62E4: 00           BRK  
62E5: 02           ???  
62E6: 00           BRK  
62E7: 00           BRK  
62E8: 02           ???  
62E9: 00           BRK  
62EA: 00           BRK  
62EB: 02           ???  
62EC: BB           ???  
62ED: 5A           ???  
62EE: 30 5F        BMI  $634F
62F0: EE 05 A8     INC  $A805
62F3: 00           BRK  
62F4: FF           ???  
62F5: 00           BRK  
62F6: FF           ???  
62F7: 00           BRK  
62F8: FF           ???  
62F9: 00           BRK  
62FA: FF           ???  
62FB: A5 FF        LDA  $FF
62FD: 00           BRK  
62FE: FF           ???  
62FF: 00           BRK  
6300: FF           ???  
6301: 00           BRK  
6302: FF           ???  
6303: 00           BRK  
6304: FD 00 F7     SBC  $F700,X
6307: 00           BRK  
6308: FF           ???  
6309: 00           BRK  
630A: FF           ???  
630B: 00           BRK  
630C: FF           ???  
630D: 00           BRK  
630E: FF           ???  
630F: 00           BRK  
6310: FF           ???  
6311: 00           BRK  
6312: FF           ???  
6313: 00           BRK  
6314: FF           ???  
6315: 00           BRK  
6316: FF           ???  
6317: 00           BRK  
6318: FF           ???  
6319: 00           BRK  
631A: FF           ???  
631B: 00           BRK  
631C: FF           ???  
631D: 00           BRK  
631E: FF           ???  
631F: 00           BRK  
6320: FF           ???  
6321: 00           BRK  
6322: FF           ???  
6323: 00           BRK  
6324: FF           ???  
6325: 00           BRK  
6326: BB           ???  
6327: D9 FF 58     CMP  $58FF,Y
632A: F7           ???  
632B: 00           BRK  
632C: FF           ???  
632D: 00           BRK  
632E: FF           ???  
632F: 00           BRK  
6330: FF           ???  
6331: 00           BRK  
6332: FF           ???  
6333: 00           BRK  
6334: FF           ???  
6335: 00           BRK  
6336: FF           ???  
6337: 00           BRK  
6338: FF           ???  
6339: 00           BRK  
633A: FF           ???  
633B: 00           BRK  
633C: FF           ???  
633D: 00           BRK  
633E: FF           ???  
633F: 00           BRK  
6340: FF           ???  
6341: 00           BRK  
6342: FF           ???  
6343: 00           BRK  
6344: FF           ???  
6345: 00           BRK  
6346: FF           ???  
6347: 00           BRK  
6348: FF           ???  
6349: 00           BRK  
634A: FF           ???  
634B: 00           BRK  
634C: FF           ???  
634D: 00           BRK  
634E: FF           ???  
634F: 00           BRK  
6350: FF           ???  
6351: 00           BRK  
6352: FF           ???  
6353: 00           BRK  
6354: FF           ???  
6355: 00           BRK  
6356: FF           ???  
6357: 00           BRK  
6358: FF           ???  
6359: 00           BRK  
635A: FF           ???  
635B: 00           BRK  
635C: FF           ???  
635D: 00           BRK  
635E: FF           ???  
635F: 00           BRK  
6360: FF           ???  
6361: 00           BRK  
6362: FF           ???  
6363: 00           BRK  
6364: FF           ???  
6365: 00           BRK  
6366: FF           ???  
6367: 58           CLI  
6368: 58           CLI  
6369: 02           ???  
636A: 00           BRK  
636B: 00           BRK  
636C: 02           ???  
636D: 00           BRK  
636E: 00           BRK  
636F: 02           ???  
6370: 00           BRK  
6371: 00           BRK  
6372: 02           ???  
6373: 00           BRK  
6374: 00           BRK  
6375: 02           ???  
6376: 00           BRK  
6377: 00           BRK  
6378: 02           ???  
6379: 00           BRK  
637A: 00           BRK  
637B: 02           ???  
637C: 00           BRK  
637D: 00           BRK  
637E: 02           ???  
637F: 00           BRK  
6380: 00           BRK  
6381: 02           ???  
6382: 00           BRK  
6383: 00           BRK  
6384: 02           ???  
6385: 00           BRK  
6386: 00           BRK  
6387: 02           ???  
6388: 00           BRK  
6389: 00           BRK  
638A: 02           ???  
638B: 00           BRK  
638C: 00           BRK  
638D: 02           ???  
638E: 00           BRK  
638F: 00           BRK  
6390: 02           ???  
6391: 00           BRK  
6392: 00           BRK  
6393: 02           ???  
6394: 00           BRK  
6395: 00           BRK  
6396: 02           ???  
6397: 00           BRK  
6398: 00           BRK  
6399: 02           ???  
639A: 00           BRK  
639B: 00           BRK  
639C: 02           ???  
639D: 00           BRK  
639E: 00           BRK  
639F: 02           ???  
63A0: BF           ???  
63A1: 03           ???  
63A2: 02           ???  
63A3: AA           TAX  
63A4: 00           BRK  
63A5: 00           BRK  
63A6: 02           ???  
63A7: 00           BRK  
63A8: 00           BRK  
63A9: 02           ???  
63AA: 00           BRK  
63AB: 00           BRK  
63AC: 02           ???  
63AD: 00           BRK  
63AE: 00           BRK  
63AF: 02           ???  
63B0: 00           BRK  
63B1: 00           BRK  
63B2: 02           ???  
63B3: 00           BRK  
63B4: 00           BRK  
63B5: 02           ???  
63B6: 00           BRK  
63B7: 00           BRK  
63B8: 02           ???  
63B9: 00           BRK  
63BA: 00           BRK  
63BB: 02           ???  
63BC: 00           BRK  
63BD: 00           BRK  
63BE: 02           ???  
63BF: 00           BRK  
63C0: 00           BRK  
63C1: 02           ???  
63C2: 00           BRK  
63C3: 00           BRK  
63C4: 02           ???  
63C5: 00           BRK  
63C6: 00           BRK  
63C7: 02           ???  
63C8: 00           BRK  
63C9: 00           BRK  
63CA: 02           ???  
63CB: 00           BRK  
63CC: 00           BRK  
63CD: 02           ???  
63CE: 00           BRK  
63CF: 00           BRK  
63D0: 02           ???  
63D1: 00           BRK  
63D2: 00           BRK  
63D3: 02           ???  
63D4: 00           BRK  
63D5: 00           BRK  
63D6: 02           ???  
63D7: 00           BRK  
63D8: 00           BRK  
63D9: 02           ???  
63DA: 00           BRK  
63DB: 00           BRK  
63DC: 02           ???  
63DD: 00           BRK  
63DE: 00           BRK  
63DF: 02           ???  
63E0: 00           BRK  
63E1: 00           BRK  
63E2: 02           ???  
63E3: BB           ???  
63E4: 5A           ???  
63E5: 30 5F        BMI  $6446
63E7: EE 05 A8     INC  $A805
63EA: 00           BRK  
63EB: FF           ???  
63EC: 00           BRK  
63ED: FF           ???  
63EE: 00           BRK  
63EF: FF           ???  
63F0: 00           BRK  
63F1: FF           ???  
63F2: A5 FF        LDA  $FF
63F4: 00           BRK  
63F5: FF           ???  
63F6: 00           BRK  
63F7: FF           ???  
63F8: 00           BRK  
63F9: FF           ???  
63FA: 00           BRK  
63FB: FD 00 F7     SBC  $F700,X
63FE: 00           BRK  
63FF: FF           ???  
6400: 00           BRK  
6401: FF           ???  
6402: 00           BRK  
6403: FF           ???  
6404: 00           BRK  
6405: FF           ???  
6406: 00           BRK  
6407: FF           ???  
6408: 00           BRK  
6409: FF           ???  
640A: 00           BRK  
640B: FF           ???  
640C: 00           BRK  
640D: FF           ???  
640E: 00           BRK  
640F: FF           ???  
6410: 00           BRK  
6411: FF           ???  
6412: 00           BRK  
6413: FF           ???  
6414: 00           BRK  
6415: FF           ???  
6416: 00           BRK  
6417: FF           ???  
6418: 00           BRK  
6419: FF           ???  
641A: 00           BRK  
641B: FF           ???  
641C: 00           BRK  
641D: BB           ???  
641E: D9 FF 58     CMP  $58FF,Y
6421: F7           ???  
6422: 00           BRK  
6423: FF           ???  
6424: 00           BRK  
6425: FF           ???  
6426: 00           BRK  
6427: FF           ???  
6428: 00           BRK  
6429: FF           ???  
642A: 00           BRK  
642B: FF           ???  
642C: 00           BRK  
642D: FF           ???  
642E: 00           BRK  
642F: FF           ???  
6430: 00           BRK  
6431: FF           ???  
6432: 00           BRK  
6433: FF           ???  
6434: 00           BRK  
6435: FF           ???  
6436: 00           BRK  
6437: FF           ???  
6438: 00           BRK  
6439: FF           ???  
643A: 00           BRK  
643B: FF           ???  
643C: 00           BRK  
643D: FF           ???  
643E: 00           BRK  
643F: FF           ???  
6440: 00           BRK  
6441: FF           ???  
6442: 00           BRK  
6443: FF           ???  
6444: 00           BRK  
6445: FF           ???  
6446: 00           BRK  
6447: FF           ???  
6448: 00           BRK  
6449: FF           ???  
644A: 00           BRK  
644B: FF           ???  
644C: 00           BRK  
644D: FF           ???  
644E: 00           BRK  
644F: FF           ???  
6450: 00           BRK  
6451: FF           ???  
6452: 00           BRK  
6453: FF           ???  
6454: 00           BRK  
6455: FF           ???  
6456: 00           BRK  
6457: FF           ???  
6458: 00           BRK  
6459: FF           ???  
645A: 00           BRK  
645B: FF           ???  
645C: 00           BRK  
645D: FF           ???  
645E: CF           ???  
645F: 05 58        ORA  $58
6461: A7           ???  
6462: 58           CLI  
6463: A7           ???  
6464: 58           CLI  
6465: A7           ???  
6466: 58           CLI  
6467: A7           ???  
6468: 58           CLI  
6469: A7           ???  
646A: 58           CLI  
646B: A7           ???  
646C: 58           CLI  
646D: A7           ???  
646E: 58           CLI  
646F: FF           ???  
6470: 58           CLI  
6471: A7           ???  
6472: 58           CLI  
6473: A7           ???  
6474: 58           CLI  
6475: A7           ???  
6476: 58           CLI  
6477: A7           ???  
6478: 58           CLI  
6479: A7           ???  
647A: 58           CLI  
647B: FF           ???  
647C: 58           CLI  
647D: A7           ???  
647E: 58           CLI  
647F: A7           ???  
6480: 58           CLI  
6481: A7           ???  
6482: 58           CLI  
6483: A7           ???  
6484: 58           CLI  
6485: A7           ???  
6486: 58           CLI  
6487: A7           ???  
6488: 58           CLI  
6489: A7           ???  
648A: 58           CLI  
648B: A7           ???  
648C: 58           CLI  
648D: A7           ???  
648E: 58           CLI  
648F: A7           ???  
6490: 58           CLI  
6491: A7           ???  
6492: 58           CLI  
6493: A7           ???  
6494: 58           CLI  
6495: A7           ???  
6496: 58           CLI  
6497: A7           ???  
6498: 58           CLI  
6499: A7           ???  
649A: FF           ???  
649B: FF           ???  
649C: 50 A7        BVC  $6445
649E: 58           CLI  
649F: 6C 58 A7     JMP  ($A758)
64A2: 58           CLI  
64A3: A7           ???  
64A4: 58           CLI  
64A5: A7           ???  
64A6: 58           CLI  
64A7: A7           ???  
64A8: 58           CLI  
64A9: A7           ???  
64AA: 58           CLI  
64AB: A7           ???  
64AC: 58           CLI  
64AD: A7           ???  
64AE: 58           CLI  
64AF: A7           ???  
64B0: 58           CLI  
64B1: A7           ???  
64B2: 58           CLI  
64B3: A7           ???  
64B4: 58           CLI  
64B5: A7           ???  
64B6: 58           CLI  
64B7: A7           ???  
64B8: 58           CLI  
64B9: A7           ???  
64BA: 58           CLI  
64BB: A7           ???  
64BC: 58           CLI  
64BD: A7           ???  
64BE: 58           CLI  
64BF: A7           ???  
64C0: 58           CLI  
64C1: A7           ???  
64C2: 58           CLI  
64C3: A7           ???  
64C4: 58           CLI  
64C5: A7           ???  
64C6: 58           CLI  
64C7: A7           ???  
64C8: 58           CLI  
64C9: A7           ???  
64CA: 58           CLI  
64CB: A7           ???  
64CC: 58           CLI  
64CD: A7           ???  
64CE: 58           CLI  
64CF: A7           ???  
64D0: 58           CLI  
64D1: A7           ???  
64D2: 58           CLI  
64D3: A7           ???  
64D4: 58           CLI  
64D5: A7           ???  
64D6: 58           CLI  
64D7: A7           ???  
64D8: 58           CLI  
64D9: A7           ???  
64DA: 58           CLI  
64DB: FF           ???  
64DC: 50 A7        BVC  $6485
64DE: 58           CLI  
64DF: A7           ???  
64E0: 10 FF        BPL  $64E1
64E2: 00           BRK  
64E3: FF           ???  
64E4: 00           BRK  
64E5: FF           ???  
64E6: 00           BRK  
64E7: FF           ???  
64E8: 00           BRK  
64E9: FF           ???  
64EA: 00           BRK  
64EB: FF           ???  
64EC: 00           BRK  
64ED: FF           ???  
64EE: 00           BRK  
64EF: FF           ???  
64F0: A5 FF        LDA  $FF
64F2: 00           BRK  
64F3: FF           ???  
64F4: 00           BRK  
64F5: FF           ???  
64F6: 00           BRK  
64F7: FF           ???  
64F8: 00           BRK  
64F9: FD 00 FF     SBC  $FF00,X
64FC: 00           BRK  
64FD: FF           ???  
64FE: 00           BRK  
64FF: FF           ???  
6500: 00           BRK  
6501: FF           ???  
6502: 00           BRK  
6503: FF           ???  
6504: 00           BRK  
6505: FF           ???  
6506: 00           BRK  
6507: FF           ???  
6508: 00           BRK  
6509: FF           ???  
650A: 00           BRK  
650B: FF           ???  
650C: 00           BRK  
650D: FF           ???  
650E: 00           BRK  
650F: FF           ???  
6510: 00           BRK  
6511: FF           ???  
6512: 00           BRK  
6513: FF           ???  
6514: 00           BRK  
6515: FF           ???  
6516: 00           BRK  
6517: FF           ???  
6518: 00           BRK  
6519: FF           ???  
651A: 00           BRK  
651B: FB           ???  
651C: D9 FF 58     CMP  $58FF,Y
651F: FF           ???  
6520: 00           BRK  
6521: FF           ???  
6522: 00           BRK  
6523: FF           ???  
6524: 00           BRK  
6525: FF           ???  
6526: 00           BRK  
6527: FF           ???  
6528: 00           BRK  
6529: FF           ???  
652A: 00           BRK  
652B: FF           ???  
652C: 00           BRK  
652D: FF           ???  
652E: 00           BRK  
652F: FF           ???  
6530: 00           BRK  
6531: FF           ???  
6532: 00           BRK  
6533: FF           ???  
6534: 00           BRK  
6535: FF           ???  
6536: 00           BRK  
6537: FF           ???  
6538: 00           BRK  
6539: FF           ???  
653A: 00           BRK  
653B: FF           ???  
653C: 00           BRK  
653D: FF           ???  
653E: 00           BRK  
653F: FF           ???  
6540: 00           BRK  
6541: FF           ???  
6542: 00           BRK  
6543: FF           ???  
6544: 00           BRK  
6545: FF           ???  
6546: 00           BRK  
6547: FF           ???  
6548: 00           BRK  
6549: FF           ???  
654A: 00           BRK  
654B: FF           ???  
654C: 00           BRK  
654D: FF           ???  
654E: 00           BRK  
654F: FF           ???  
6550: 00           BRK  
6551: FF           ???  
6552: 00           BRK  
6553: FF           ???  
6554: 00           BRK  
6555: FF           ???  
6556: 00           BRK  
6557: FF           ???  
6558: 00           BRK  
6559: FF           ???  
655A: 00           BRK  
655B: FF           ???  
655C: 58           CLI  
655D: 78           SEI  
655E: CF           ???  
655F: 03           ???  
6560: 58           CLI  
6561: A7           ???  
6562: 58           CLI  
6563: A7           ???  
6564: 58           CLI  
6565: A7           ???  
6566: 58           CLI  
6567: A7           ???  
6568: 58           CLI  
6569: A7           ???  
656A: 58           CLI  
656B: A7           ???  
656C: 58           CLI  
656D: A7           ???  
656E: 58           CLI  
656F: FF           ???  
6570: 58           CLI  
6571: A7           ???  
6572: 58           CLI  
6573: A7           ???  
6574: 58           CLI  
6575: A7           ???  
6576: 58           CLI  
6577: A7           ???  
6578: 58           CLI  
6579: A7           ???  
657A: 58           CLI  
657B: FF           ???  
657C: 58           CLI  
657D: A7           ???  
657E: 58           CLI  
657F: A7           ???  
6580: 58           CLI  
6581: A7           ???  
6582: 58           CLI  
6583: A7           ???  
6584: 58           CLI  
6585: A7           ???  
6586: 58           CLI  
6587: A7           ???  
6588: 58           CLI  
6589: A7           ???  
658A: 58           CLI  
658B: A7           ???  
658C: 58           CLI  
658D: A7           ???  
658E: 58           CLI  
658F: A7           ???  
6590: 58           CLI  
6591: A7           ???  
6592: 58           CLI  
6593: A7           ???  
6594: 58           CLI  
6595: A7           ???  
6596: 58           CLI  
6597: A7           ???  
6598: 58           CLI  
6599: A7           ???  
659A: FF           ???  
659B: FF           ???  
659C: 58           CLI  
659D: A7           ???  
659E: 58           CLI  
659F: 6C 58 A7     JMP  ($A758)
65A2: 58           CLI  
65A3: A7           ???  
65A4: 58           CLI  
65A5: A7           ???  
65A6: 58           CLI  
65A7: A7           ???  
65A8: 58           CLI  
65A9: A7           ???  
65AA: 58           CLI  
65AB: A7           ???  
65AC: 58           CLI  
65AD: A7           ???  
65AE: 58           CLI  
65AF: A7           ???  
65B0: 58           CLI  
65B1: A7           ???  
65B2: 58           CLI  
65B3: A7           ???  
65B4: 58           CLI  
65B5: A7           ???  
65B6: 58           CLI  
65B7: A7           ???  
65B8: 58           CLI  
65B9: A7           ???  
65BA: 58           CLI  
65BB: A7           ???  
65BC: 58           CLI  
65BD: A7           ???  
65BE: 58           CLI  
65BF: A7           ???  
65C0: 58           CLI  
65C1: A7           ???  
65C2: 58           CLI  
65C3: A7           ???  
65C4: 58           CLI  
65C5: A7           ???  
65C6: 58           CLI  
65C7: A7           ???  
65C8: 58           CLI  
65C9: A7           ???  
65CA: 58           CLI  
65CB: A7           ???  
65CC: 58           CLI  
65CD: A7           ???  
65CE: 58           CLI  
65CF: A7           ???  
65D0: 58           CLI  
65D1: A7           ???  
65D2: 58           CLI  
65D3: A7           ???  
65D4: 58           CLI  
65D5: A7           ???  
65D6: 58           CLI  
65D7: A7           ???  
65D8: 58           CLI  
65D9: A7           ???  
65DA: 58           CLI  
65DB: FF           ???  
65DC: 58           CLI  
65DD: A7           ???  
65DE: 58           CLI  
65DF: A7           ???  
65E0: 00           BRK  
65E1: FF           ???  
65E2: 00           BRK  
65E3: FF           ???  
65E4: 00           BRK  
65E5: FF           ???  
65E6: 00           BRK  
65E7: FF           ???  
65E8: 00           BRK  
65E9: FF           ???  
65EA: 00           BRK  
65EB: FF           ???  
65EC: 00           BRK  
65ED: FF           ???  
65EE: 00           BRK  
65EF: FF           ???  
65F0: A5 FF        LDA  $FF
65F2: 00           BRK  
65F3: FF           ???  
65F4: 00           BRK  
65F5: FF           ???  
65F6: 00           BRK  
65F7: FF           ???  
65F8: 00           BRK  
65F9: FD 00 FF     SBC  $FF00,X
65FC: 00           BRK  
65FD: FF           ???  
65FE: 00           BRK  
65FF: FF           ???  
6600: 00           BRK  
6601: FF           ???  
6602: 00           BRK  
6603: FF           ???  
6604: 00           BRK  
6605: FF           ???  
6606: 00           BRK  
6607: FF           ???  
6608: 00           BRK  
6609: FF           ???  
660A: 00           BRK  
660B: FF           ???  
660C: 00           BRK  
660D: FF           ???  
660E: 00           BRK  
660F: FF           ???  
6610: 00           BRK  
6611: FF           ???  
6612: 00           BRK  
6613: FF           ???  
6614: 00           BRK  
6615: FF           ???  
6616: 00           BRK  
6617: FF           ???  
6618: 00           BRK  
6619: FF           ???  
661A: 00           BRK  
661B: BB           ???  
661C: D9 FF 58     CMP  $58FF,Y
661F: F7           ???  
6620: 00           BRK  
6621: FF           ???  
6622: 00           BRK  
6623: FF           ???  
6624: 00           BRK  
6625: FF           ???  
6626: 00           BRK  
6627: FF           ???  
6628: 00           BRK  
6629: FF           ???  
662A: 00           BRK  
662B: FF           ???  
662C: 00           BRK  
662D: FF           ???  
662E: 00           BRK  
662F: FF           ???  
6630: 00           BRK  
6631: FF           ???  
6632: 00           BRK  
6633: FF           ???  
6634: 00           BRK  
6635: FF           ???  
6636: 00           BRK  
6637: FF           ???  
6638: 00           BRK  
6639: FF           ???  
663A: 00           BRK  
663B: FF           ???  
663C: 00           BRK  
663D: FF           ???  
663E: 00           BRK  
663F: FF           ???  
6640: 00           BRK  
6641: FF           ???  
6642: 00           BRK  
6643: FF           ???  
6644: 00           BRK  
6645: FF           ???  
6646: 00           BRK  
6647: FF           ???  
6648: 00           BRK  
6649: FF           ???  
664A: 00           BRK  
664B: FF           ???  
664C: 00           BRK  
664D: FF           ???  
664E: 00           BRK  
664F: FF           ???  
6650: 00           BRK  
6651: FF           ???  
6652: 00           BRK  
6653: FF           ???  
6654: 00           BRK  
6655: FF           ???  
6656: 00           BRK  
6657: FF           ???  
6658: 00           BRK  
6659: FF           ???  
665A: 00           BRK  
665B: EF           ???  
665C: 58           CLI  
665D: 78           SEI  
665E: CF           ???  
665F: 03           ???  
6660: 58           CLI  
6661: A7           ???  
6662: 58           CLI  
6663: A7           ???  
6664: 58           CLI  
6665: A7           ???  
6666: 58           CLI  
6667: A7           ???  
6668: 58           CLI  
6669: A7           ???  
666A: 58           CLI  
666B: A7           ???  
666C: 58           CLI  
666D: A7           ???  
666E: 58           CLI  
666F: FF           ???  
6670: 58           CLI  
6671: A7           ???  
6672: 58           CLI  
6673: A7           ???  
6674: 58           CLI  
6675: A7           ???  
6676: 58           CLI  
6677: A7           ???  
6678: 58           CLI  
6679: A7           ???  
667A: 58           CLI  
667B: FF           ???  
667C: 58           CLI  
667D: A7           ???  
667E: 58           CLI  
667F: A7           ???  
6680: 58           CLI  
6681: A7           ???  
6682: 58           CLI  
6683: A7           ???  
6684: 58           CLI  
6685: A7           ???  
6686: 58           CLI  
6687: A7           ???  
6688: 58           CLI  
6689: A7           ???  
668A: 58           CLI  
668B: A7           ???  
668C: 58           CLI  
668D: A7           ???  
668E: 58           CLI  
668F: A7           ???  
6690: 58           CLI  
6691: A7           ???  
6692: 58           CLI  
6693: A7           ???  
6694: 58           CLI  
6695: A7           ???  
6696: 58           CLI  
6697: A7           ???  
6698: 58           CLI  
6699: A7           ???  
669A: 59 FF 58     EOR  $58FF,Y
669D: A7           ???  
669E: 58           CLI  
669F: 6C 58 A7     JMP  ($A758)
66A2: 58           CLI  
66A3: A7           ???  
66A4: 58           CLI  
66A5: A7           ???  
66A6: 58           CLI  
66A7: A7           ???  
66A8: 58           CLI  
66A9: A7           ???  
66AA: 58           CLI  
66AB: A7           ???  
66AC: 58           CLI  
66AD: A7           ???  
66AE: 58           CLI  
66AF: A7           ???  
66B0: 58           CLI  
66B1: A7           ???  
66B2: 58           CLI  
66B3: A7           ???  
66B4: 58           CLI  
66B5: A7           ???  
66B6: 58           CLI  
66B7: A7           ???  
66B8: 58           CLI  
66B9: A7           ???  
66BA: 58           CLI  
66BB: A7           ???  
66BC: 58           CLI  
66BD: A7           ???  
66BE: 58           CLI  
66BF: A7           ???  
66C0: 58           CLI  
66C1: A7           ???  
66C2: 58           CLI  
66C3: A7           ???  
66C4: 58           CLI  
66C5: A7           ???  
66C6: 58           CLI  
66C7: A7           ???  
66C8: 58           CLI  
66C9: A7           ???  
66CA: 58           CLI  
66CB: A7           ???  
66CC: 58           CLI  
66CD: A7           ???  
66CE: 58           CLI  
66CF: A7           ???  
66D0: 58           CLI  
66D1: A7           ???  
66D2: 58           CLI  
66D3: A7           ???  
66D4: 58           CLI  
66D5: A7           ???  
66D6: 58           CLI  
66D7: A7           ???  
66D8: 58           CLI  
66D9: A7           ???  
66DA: 58           CLI  
66DB: FF           ???  
66DC: 58           CLI  
66DD: A7           ???  
66DE: 58           CLI  
66DF: A7           ???  
66E0: 10 FF        BPL  $66E1
66E2: 00           BRK  
66E3: FF           ???  
66E4: 00           BRK  
66E5: FF           ???  
66E6: 00           BRK  
66E7: FF           ???  
66E8: 00           BRK  
66E9: FF           ???  
66EA: 00           BRK  
66EB: FF           ???  
66EC: 00           BRK  
66ED: FF           ???  
66EE: 00           BRK  
66EF: FF           ???  
66F0: A5 FF        LDA  $FF
66F2: 00           BRK  
66F3: FF           ???  
66F4: 00           BRK  
66F5: FF           ???  
66F6: 00           BRK  
66F7: FF           ???  
66F8: 00           BRK  
66F9: FD 00 FF     SBC  $FF00,X
66FC: 00           BRK  
66FD: FF           ???  
66FE: 00           BRK  
66FF: FF           ???  
6700: 00           BRK  
6701: FF           ???  
6702: 00           BRK  
6703: FF           ???  
6704: 00           BRK  
6705: FF           ???  
6706: 00           BRK  
6707: FF           ???  
6708: 00           BRK  
6709: FF           ???  
670A: 00           BRK  
670B: FF           ???  
670C: 00           BRK  
670D: FF           ???  
670E: 00           BRK  
670F: FF           ???  
6710: 00           BRK  
6711: FF           ???  
6712: 00           BRK  
6713: FF           ???  
6714: 00           BRK  
6715: FF           ???  
6716: 00           BRK  
6717: FF           ???  
6718: 00           BRK  
6719: FF           ???  
671A: 00           BRK  
671B: B9 D9 FF     LDA  $FFD9,Y
671E: 58           CLI  
671F: FF           ???  
6720: 00           BRK  
6721: FF           ???  
6722: 00           BRK  
6723: FF           ???  
6724: 00           BRK  
6725: FF           ???  
6726: 00           BRK  
6727: FF           ???  
6728: 00           BRK  
6729: FF           ???  
672A: 00           BRK  
672B: FF           ???  
672C: 00           BRK  
672D: FF           ???  
672E: 00           BRK  
672F: FF           ???  
6730: 00           BRK  
6731: FF           ???  
6732: 00           BRK  
6733: FF           ???  
6734: 00           BRK  
6735: FF           ???  
6736: 00           BRK  
6737: FF           ???  
6738: 00           BRK  
6739: FF           ???  
673A: 00           BRK  
673B: FF           ???  
673C: 00           BRK  
673D: FF           ???  
673E: 00           BRK  
673F: FF           ???  
6740: 00           BRK  
6741: FF           ???  
6742: 00           BRK  
6743: FF           ???  
6744: 00           BRK  
6745: FF           ???  
6746: 00           BRK  
6747: FF           ???  
6748: 00           BRK  
6749: FF           ???  
674A: 00           BRK  
674B: FF           ???  
674C: 00           BRK  
674D: FF           ???  
674E: 00           BRK  
674F: FF           ???  
6750: 00           BRK  
6751: FF           ???  
6752: 00           BRK  
6753: FF           ???  
6754: 00           BRK  
6755: FF           ???  
6756: 00           BRK  
6757: FF           ???  
6758: 00           BRK  
6759: FF           ???  
675A: 00           BRK  
675B: FF           ???  
675C: CF           ???  
675D: 04           ???  
675E: 58           CLI  
675F: BF           ???  
6760: 00           BRK  
6761: BF           ???  
6762: 00           BRK  
6763: BF           ???  
6764: 28           PLP  
6765: A9 00        LDA  #$00
6767: A2 09        LDX  #$09
6769: A0 08        LDY  #$08
676B: 85 FB        STA  $FB
676D: A9 00        LDA  #$00
676F: 85 FD        STA  $FD
6771: 86 FC        STX  $FC
6773: 84 FE        STY  $FE
6775: A0 00        LDY  #$00
6777: A2 66        LDX  #$66
6779: B1 FB        LDA  ($FB),Y
677B: 91 FD        STA  ($FD),Y
677D: 88           DEY  
677E: D0 F9        BNE  $6779
6780: E6 FC        INC  $FC
6782: E6 FE        INC  $FE
6784: CA           DEX  
6785: D0 F2        BNE  $6779
6787: A9 00        LDA  #$00
6789: A2 E0        LDX  #$E0
678B: A0 E0        LDY  #$E0
678D: 85 FB        STA  $FB
678F: A9 00        LDA  #$00
6791: 85 FD        STA  $FD
6793: 86 FC        STX  $FC
6795: 84 FE        STY  $FE
6797: A0 00        LDY  #$00
6799: A2 20        LDX  #$20
679B: B1 FB        LDA  ($FB),Y
679D: 91 FD        STA  ($FD),Y
679F: 88           DEY  
67A0: D0 F9        BNE  $679B
67A2: E6 FC        INC  $FC
67A4: E6 FE        INC  $FE
67A6: CA           DEX  
67A7: D0 F2        BNE  $679B
67A9: A9 35        LDA  #$35
67AB: 85 01        STA  $01
67AD: 4C 00 80     JMP  $8000
67B0: BF           ???  
67B1: 00           BRK  
67B2: BF           ???  
67B3: 00           BRK  
67B4: BF           ???  
67B5: 00           BRK  
67B6: BF           ???  
67B7: 00           BRK  
67B8: BF           ???  
67B9: 00           BRK  
67BA: BF           ???  
67BB: 00           BRK  
67BC: BF           ???  
67BD: 00           BRK  
67BE: BF           ???  
67BF: 00           BRK  
67C0: BF           ???  
67C1: 00           BRK  
67C2: BF           ???  
67C3: 00           BRK  
67C4: BF           ???  
67C5: 00           BRK  
67C6: BF           ???  
67C7: 00           BRK  
67C8: BF           ???  
67C9: 00           BRK  
67CA: BF           ???  
67CB: 00           BRK  
67CC: BF           ???  
67CD: 00           BRK  
67CE: BF           ???  
67CF: B5 78        LDA  $78,X
67D1: A2 10        LDX  #$10
67D3: A9 00        LDA  #$00
67D5: 95 00        STA  $00,X
67D7: E8           INX  
67D8: D0 FB        BNE  $67D5
67DA: 20 6E AB     JSR  $AB6E
67DD: 78           SEI  
67DE: A2 FF        LDX  #$FF
67E0: 9A           TXS  
67E1: A9 00        LDA  #$00
67E3: 85 10        STA  $10
67E5: A9 68        LDA  #$68
67E7: 85 11        STA  $11
67E9: A2 18        LDX  #$18
67EB: A9 00        LDA  #$00
67ED: 85 68        STA  $68
67EF: 20 ED 90     JSR  $90ED
67F2: A9 00        LDA  #$00
67F4: 85 10        STA  $10
67F6: A9 48        LDA  #$48
67F8: 85 11        STA  $11
67FA: A2 02        LDX  #$02
67FC: A9 00        LDA  #$00
67FE: 20 ED 90     JSR  $90ED
6801: A5 01        LDA  $01
6803: 29 FB        AND  #$FB
6805: 85 01        STA  $01
6807: A9 08        LDA  #$08
6809: 85 12        STA  $12
680B: A9 D0        LDA  #$D0
680D: 85 13        STA  $13
680F: A9 08        LDA  #$08
6811: 85 10        STA  $10
6813: A9 48        LDA  #$48
6815: 85 11        STA  $11
6817: A2 01        LDX  #$01
6819: 20 FA 90     JSR  $90FA
681C: A9 08        LDA  #$08
681E: 85 12        STA  $12
6820: A9 D1        LDA  #$D1
6822: 85 13        STA  $13
6824: A9 08        LDA  #$08
6826: 85 10        STA  $10
6828: A9 49        LDA  #$49
682A: 85 11        STA  $11
682C: A2 01        LDX  #$01
682E: 20 FA 90     JSR  $90FA
6831: A9 80        LDA  #$80
6833: 85 12        STA  $12
6835: A9 D1        LDA  #$D1
6837: 85 13        STA  $13
6839: A9 D8        LDA  #$D8
683B: 85 10        STA  $10
683D: A9 48        LDA  #$48
683F: 85 11        STA  $11
6841: A2 01        LDX  #$01
6843: A9 B0        LDA  #$B0
6845: 85 80        STA  $80
6847: A0 00        LDY  #$00
6849: 20 FE 90     JSR  $90FE
684C: A9 00        LDA  #$00
684E: 85 12        STA  $12
6850: A9 48        LDA  #$48
6852: 85 13        STA  $13
6854: A9 00        LDA  #$00
6856: 85 10        STA  $10
6858: A9 70        LDA  #$70
685A: 85 11        STA  $11
685C: A2 02        LDX  #$02
685E: 20 FA 90     JSR  $90FA
6861: A5 01        LDA  $01
6863: 09 04        ORA  #$04
6865: 85 01        STA  $01
6867: A9 9B        LDA  #$9B
6869: 85 12        STA  $12
686B: A9 0E        LDA  #$0E
686D: 85 13        STA  $13
686F: A9 00        LDA  #$00
6871: 85 10        STA  $10
6873: A9 72        LDA  #$72
6875: 85 11        STA  $11
6877: A9 DD        LDA  #$DD
6879: 85 19        STA  $19
687B: 20 19 91     JSR  $9119
687E: A9 00        LDA  #$00
6880: 8D 20 D0     STA  $D020
6883: 8D 21 D0     STA  $D021
6886: 8D 11 D0     STA  $D011
6889: 8D 15 D0     STA  $D015
688C: 8D 1D D0     STA  $D01D
688F: 8D 17 D0     STA  $D017
6892: 8D 21 D0     STA  $D021
6895: 85 26        STA  $26
6897: 85 27        STA  $27
6899: 8D 0E DC     STA  $DC0E
689C: 8D 00 C6     STA  $C600
689F: 8D 01 C6     STA  $C601
68A2: A9 81        LDA  #$81
68A4: 8D 0D DC     STA  $DC0D
68A7: A9 01        LDA  #$01
68A9: 8D 1A D0     STA  $D01A
68AC: 85 18        STA  $18
68AE: A9 96        LDA  #$96
68B0: 8D 00 DD     STA  $DD00
68B3: A9 E2        LDA  #$E2
68B5: 8D 18 D0     STA  $D018
68B8: A9 10        LDA  #$10
68BA: 8D 16 D0     STA  $D016
68BD: A9 1B        LDA  #$1B
68BF: 8D 11 D0     STA  $D011
68C2: 20 08 B5     JSR  $B508
68C5: 20 F6 B4     JSR  $B4F6
68C8: A9 00        LDA  #$00
68CA: 85 6C        STA  $6C
68CC: E6 6C        INC  $6C
68CE: 85 63        STA  $63
68D0: 85 64        STA  $64
68D2: E6 64        INC  $64
68D4: 8D 07 37     STA  $3707
68D7: 20 12 A7     JSR  $A712
68DA: 4C 0A 81     JMP  $810A
68DD: A2 03        LDX  #$03
68DF: A9 1C        LDA  #$1C
68E1: 9D 50 37     STA  $3750,X
68E4: CA           DEX  
68E5: 10 F8        BPL  $68DF
68E7: A9 9B        LDA  #$9B
68E9: 85 12        STA  $12
68EB: A9 0E        LDA  #$0E
68ED: 85 13        STA  $13
68EF: A9 00        LDA  #$00
68F1: 85 10        STA  $10
68F3: A9 72        LDA  #$72
68F5: 85 11        STA  $11
68F7: A9 DD        LDA  #$DD
68F9: 85 19        STA  $19
68FB: 20 19 91     JSR  $9119
68FE: 20 F6 B4     JSR  $B4F6
6901: 20 12 A7     JSR  $A712
6904: 20 C0 AA     JSR  $AAC0
6907: 4C 37 81     JMP  $8137
690A: A9 DA        LDA  #$DA
690C: 85 3A        STA  $3A
690E: A9 87        LDA  #$87
6910: 85 3B        STA  $3B
6912: 20 5E B6     JSR  $B65E
6915: A9 00        LDA  #$00
6917: 85 68        STA  $68
6919: A2 03        LDX  #$03
691B: E4 63        CPX  $63
691D: D0 02        BNE  $6921
691F: A5 64        LDA  $64
6921: 9D 80 36     STA  $3680,X
6924: CA           DEX  
6925: 10 F4        BPL  $691B
6927: A9 00        LDA  #$00
6929: 85 37        STA  $37
692B: 0A           ASL  
692C: 0A           ASL  
692D: 85 82        STA  $82
692F: A9 75        LDA  #$75
6931: 85 80        STA  $80
6933: A9 81        LDA  #$81
6935: 85 81        STA  $81
6937: A5 80        LDA  $80
6939: 18           CLC  
693A: 65 82        ADC  $82
693C: 85 80        STA  $80
693E: 90 02        BCC  $6942
6940: E6 81        INC  $81
6942: 6C 80 00     JMP  ($0080)
6945: 20 F1 81     JSR  $81F1
6948: EA           NOP  
6949: 20 4C 83     JSR  $834C
694C: EA           NOP  
694D: 20 4C 83     JSR  $834C
6950: EA           NOP  
6951: 20 F1 81     JSR  $81F1
6954: EA           NOP  
6955: 20 4C 83     JSR  $834C
6958: EA           NOP  
6959: 20 81 84     JSR  $8481
695C: A9 08        LDA  #$08
695E: 20 AA B4     JSR  $B4AA
6961: A9 00        LDA  #$00
6963: 85 70        STA  $70
6965: 20 24 BD     JSR  $BD24
6968: A2 03        LDX  #$03
696A: BD 80 36     LDA  $3680,X
696D: D0 06        BNE  $6975
696F: CA           DEX  
6970: 10 F8        BPL  $696A
6972: 4C A1 9E     JMP  $9EA1
6975: E6 6C        INC  $6C
6977: A5 6C        LDA  $6C
6979: C9 05        CMP  #$05
697B: 30 02        BMI  $697F
697D: C6 6C        DEC  $6C
697F: 4C 57 81     JMP  $8157
6982: 20 6D 84     JSR  $846D
6985: 20 51 86     JSR  $8651
6988: 20 56 B9     JSR  $B956
698B: A6 4E        LDX  $4E
698D: A9 7D        LDA  #$7D
698F: 20 C3 92     JSR  $92C3
6992: A6 4C        LDX  $4C
6994: D0 06        BNE  $699C
6996: A6 4E        LDX  $4E
6998: CA           DEX  
6999: 20 C3 92     JSR  $92C3
699C: 20 69 B6     JSR  $B669
699F: A9 00        LDA  #$00
69A1: 85 61        STA  $61
69A3: 8D 05 37     STA  $3705
69A6: 8D 06 37     STA  $3706
69A9: 8D 03 37     STA  $3703
69AC: 8D 04 37     STA  $3704
69AF: 20 77 84     JSR  $8477
69B2: A5 61        LDA  $61
69B4: D0 0A        BNE  $69C0
69B6: A5 4C        LDA  $4C
69B8: F0 F8        BEQ  $69B2
69BA: 20 19 A5     JSR  $A519
69BD: 4C E2 81     JMP  $81E2
69C0: 60           RTS  
69C1: A9 00        LDA  #$00
69C3: 85 4C        STA  $4C
69C5: 20 16 BA     JSR  $BA16
69C8: A2 01        LDX  #$01
69CA: A0 00        LDY  #$00
69CC: A9 03        LDA  #$03
69CE: 85 62        STA  $62
69D0: A9 01        LDA  #$01
69D2: 9D 07 37     STA  $3707,X
69D5: 9D 08 37     STA  $3708,X
69D8: BD 7F 36     LDA  $367F,X
69DB: F0 06        BEQ  $69E3
69DD: C8           INY  
69DE: C6 62        DEC  $62
69E0: DE 07 37     DEC  $3707,X
69E3: BD 80 36     LDA  $3680,X
69E6: F0 08        BEQ  $69F0
69E8: C8           INY  
69E9: A9 00        LDA  #$00
69EB: 85 62        STA  $62
69ED: 9D 08 37     STA  $3708,X
69F0: 86 65        STX  $65
69F2: C0 00        CPY  #$00
69F4: D0 03        BNE  $69F9
69F6: 4C 37 83     JMP  $8337
69F9: 86 4E        STX  $4E
69FB: 20 B2 81     JSR  $81B2
69FE: A9 00        LDA  #$00
6A00: 85 60        STA  $60
6A02: 85 6F        STA  $6F
6A04: AD 12 C6     LDA  $C612
6A07: CD 13 C6     CMP  $C613
6A0A: D0 2F        BNE  $6A3B
6A0C: AD 14 C6     LDA  $C614
6A0F: CD 15 C6     CMP  $C615
6A12: D0 27        BNE  $6A3B
6A14: C9 27        CMP  #$27
6A16: F0 23        BEQ  $6A3B
6A18: E6 60        INC  $60
6A1A: A9 5A        LDA  #$5A
6A1C: 85 3E        STA  $3E
6A1E: AD B4 37     LDA  $37B4
6A21: 09 08        ORA  #$08
6A23: 8D B4 37     STA  $37B4
6A26: A9 32        LDA  #$32
6A28: 8D DA 37     STA  $37DA
6A2B: AD E6 37     LDA  $37E6
6A2E: 8D EA 37     STA  $37EA
6A31: A9 0B        LDA  #$0B
6A33: 20 AA B4     JSR  $B4AA
6A36: A9 72        LDA  #$72
6A38: 8D FA 37     STA  $37FA
6A3B: A6 65        LDX  $65
6A3D: E8           INX  
6A3E: 8A           TXA  
6A3F: 29 01        AND  #$01
6A41: A8           TAY  
6A42: CA           DEX  
6A43: 86 66        STX  $66
6A45: 8A           TXA  
6A46: 0A           ASL  
6A47: 85 67        STA  $67
6A49: B9 12 C6     LDA  $C612,Y
6A4C: 85 41        STA  $41
6A4E: 85 7A        STA  $7A
6A50: A6 67        LDX  $67
6A52: 9D 9D 36     STA  $369D,X
6A55: B9 14 C6     LDA  $C614,Y
6A58: 85 42        STA  $42
6A5A: 85 79        STA  $79
6A5C: 9D 9C 36     STA  $369C,X
6A5F: 84 67        STY  $67
6A61: 20 15 B9     JSR  $B915
6A64: A4 66        LDY  $66
6A66: C9 00        CMP  #$00
6A68: D0 02        BNE  $6A6C
6A6A: A9 FF        LDA  #$FF
6A6C: 99 BC 36     STA  $36BC,Y
6A6F: BE 08 37     LDX  $3708,Y
6A72: D0 14        BNE  $6A88
6A74: 20 8B B7     JSR  $B78B
6A77: A9 00        LDA  #$00
6A79: 85 7B        STA  $7B
6A7B: A9 36        LDA  #$36
6A7D: 85 7C        STA  $7C
6A7F: A5 37        LDA  $37
6A81: 0A           ASL  
6A82: 09 80        ORA  #$80
6A84: A8           TAY  
6A85: 20 13 BC     JSR  $BC13
6A88: A6 65        LDX  $65
6A8A: C6 4E        DEC  $4E
6A8C: A4 67        LDY  $67
6A8E: CA           DEX  
6A8F: C8           INY  
6A90: C0 02        CPY  #$02
6A92: D0 AF        BNE  $6A43
6A94: 20 56 B9     JSR  $B956
6A97: 20 69 B6     JSR  $B669
6A9A: A9 02        LDA  #$02
6A9C: 20 B6 92     JSR  $92B6
6A9F: A9 01        LDA  #$01
6AA1: 85 4B        STA  $4B
6AA3: AA           TAX  
6AA4: 20 9E BC     JSR  $BC9E
6AA7: A2 00        LDX  #$00
6AA9: 20 9E BC     JSR  $BC9E
6AAC: 20 07 83     JSR  $8307
6AAF: 20 E5 82     JSR  $82E5
6AB2: 4C 2E 83     JMP  $832E
6AB5: E6 4E        INC  $4E
6AB7: A2 01        LDX  #$01
6AB9: A5 37        LDA  $37
6ABB: 0A           ASL  
6ABC: A8           TAY  
6ABD: B9 00 36     LDA  $3600,Y
6AC0: DD 14 C6     CMP  $C614,X
6AC3: D0 0C        BNE  $6AD1
6AC5: B9 01 36     LDA  $3601,Y
6AC8: DD 12 C6     CMP  $C612,X
6ACB: D0 04        BNE  $6AD1
6ACD: 20 93 BA     JSR  $BA93
6AD0: 60           RTS  
6AD1: E6 4E        INC  $4E
6AD3: CA           DEX  
6AD4: 10 E7        BPL  $6ABD
6AD6: 60           RTS  
6AD7: A5 65        LDA  $65
6AD9: AA           TAX  
6ADA: 29 01        AND  #$01
6ADC: A8           TAY  
6ADD: 86 4E        STX  $4E
6ADF: BD 16 C6     LDA  $C616,X
6AE2: C9 03        CMP  #$03
6AE4: F0 0A        BEQ  $6AF0
6AE6: BD 08 37     LDA  $3708,X
6AE9: D0 0E        BNE  $6AF9
6AEB: BD BC 36     LDA  $36BC,X
6AEE: 10 09        BPL  $6AF9
6AF0: 84 67        STY  $67
6AF2: 20 4B 84     JSR  $844B
6AF5: A6 4E        LDX  $4E
6AF7: A4 67        LDY  $67
6AF9: CA           DEX  
6AFA: 88           DEY  
6AFB: 10 E0        BPL  $6ADD
6AFD: 60           RTS  
6AFE: A5 6F        LDA  $6F
6B00: D0 07        BNE  $6B09
6B02: A9 04        LDA  #$04
6B04: 20 B6 92     JSR  $92B6
6B07: A6 65        LDX  $65
6B09: E8           INX  
6B0A: E8           INX  
6B0B: E0 03        CPX  #$03
6B0D: D0 03        BNE  $6B12
6B0F: 4C FA 81     JMP  $81FA
6B12: A9 01        LDA  #$01
6B14: 85 70        STA  $70
6B16: 20 24 BD     JSR  $BD24
6B19: E6 37        INC  $37
6B1B: 60           RTS  
6B1C: A9 01        LDA  #$01
6B1E: 85 4C        STA  $4C
6B20: A9 00        LDA  #$00
6B22: 85 4D        STA  $4D
6B24: 20 16 BA     JSR  $BA16
6B27: A2 00        LDX  #$00
6B29: A9 00        LDA  #$00
6B2B: 85 6F        STA  $6F
6B2D: 86 4E        STX  $4E
6B2F: BD 80 36     LDA  $3680,X
6B32: D0 03        BNE  $6B37
6B34: 4C 29 84     JMP  $8429
6B37: A9 00        LDA  #$00
6B39: 85 60        STA  $60
6B3B: 20 B2 81     JSR  $81B2
6B3E: A5 60        LDA  $60
6B40: F0 03        BEQ  $6B45
6B42: 20 B8 B8     JSR  $B8B8
6B45: A6 4E        LDX  $4E
6B47: 8A           TXA  
6B48: 0A           ASL  
6B49: 85 66        STA  $66
6B4B: A5 4D        LDA  $4D
6B4D: CF           ???  
6B4E: 03           ???  
6B4F: 0A           ASL  
6B50: 65 66        ADC  $66
6B52: A8           TAY  
6B53: A5 48        LDA  $48
6B55: 85 42        STA  $42
6B57: 85 79        STA  $79
6B59: 99 84 36     STA  $3684,Y
6B5C: A5 47        LDA  $47
6B5E: 85 41        STA  $41
6B60: 85 7A        STA  $7A
6B62: 99 85 36     STA  $3685,Y
6B65: A9 9C        LDA  #$9C
6B67: 85 7B        STA  $7B
6B69: A9 36        LDA  #$36
6B6B: 85 7C        STA  $7C
6B6D: A4 66        LDY  $66
6B6F: 20 13 BC     JSR  $BC13
6B72: A9 00        LDA  #$00
6B74: 85 7B        STA  $7B
6B76: A9 36        LDA  #$36
6B78: 85 7C        STA  $7C
6B7A: A5 37        LDA  $37
6B7C: 0A           ASL  
6B7D: A8           TAY  
6B7E: 84 65        STY  $65
6B80: 20 13 BC     JSR  $BC13
6B83: 20 15 B9     JSR  $B915
6B86: F0 08        BEQ  $6B90
6B88: A4 4E        LDY  $4E
6B8A: 99 BC 36     STA  $36BC,Y
6B8D: 4C CA 83     JMP  $83CA
6B90: A6 4E        LDX  $4E
6B92: BD BC 36     LDA  $36BC,X
6B95: D0 03        BNE  $6B9A
6B97: DE BC 36     DEC  $36BC,X
6B9A: E6 4D        INC  $4D
6B9C: 20 3F 99     JSR  $993F
6B9F: C6 4D        DEC  $4D
6BA1: A9 00        LDA  #$00
6BA3: A6 4E        LDX  $4E
6BA5: 20 C3 92     JSR  $92C3
6BA8: 20 56 B9     JSR  $B956
6BAB: A9 7D        LDA  #$7D
6BAD: A6 4E        LDX  $4E
6BAF: 20 C3 92     JSR  $92C3
6BB2: A9 02        LDA  #$02
6BB4: 20 B6 92     JSR  $92B6
6BB7: 20 9E BC     JSR  $BC9E
6BBA: A4 65        LDY  $65
6BBC: A5 48        LDA  $48
6BBE: D9 00 36     CMP  $3600,Y
6BC1: 90 0A        BCC  $6BCD
6BC3: A5 47        LDA  $47
6BC5: D9 01 36     CMP  $3601,Y
6BC8: 90 03        BCC  $6BCD
6BCA: 20 93 BA     JSR  $BA93
6BCD: A6 4E        LDX  $4E
6BCF: A5 4D        LDA  $4D
6BD1: C9 02        CMP  #$02
6BD3: D0 1B        BNE  $6BF0
6BD5: BD BC 36     LDA  $36BC,X
6BD8: 10 06        BPL  $6BE0
6BDA: 20 4B 84     JSR  $844B
6BDD: 4C 20 84     JMP  $8420
6BE0: 8A           TXA  
6BE1: 0A           ASL  
6BE2: AA           TAX  
6BE3: BD 9C 36     LDA  $369C,X
6BE6: 85 42        STA  $42
6BE8: BD 9D 36     LDA  $369D,X
6BEB: 85 41        STA  $41
6BED: 20 8B B7     JSR  $B78B
6BF0: A5 6F        LDA  $6F
6BF2: D0 05        BNE  $6BF9
6BF4: A9 04        LDA  #$04
6BF6: 20 B6 92     JSR  $92B6
6BF9: A6 4E        LDX  $4E
6BFB: E8           INX  
6BFC: E0 04        CPX  #$04
6BFE: F0 03        BEQ  $6C03
6C00: 4C 59 83     JMP  $8359
6C03: E6 4D        INC  $4D
6C05: A6 4D        LDX  $4D
6C07: E0 03        CPX  #$03
6C09: F0 03        BEQ  $6C0E
6C0B: 4C 57 83     JMP  $8357
6C0E: 20 69 B6     JSR  $B669
6C11: A9 01        LDA  #$01
6C13: 85 70        STA  $70
6C15: 20 24 BD     JSR  $BD24
6C18: E6 37        INC  $37
6C1A: 60           RTS  
6C1B: A6 4E        LDX  $4E
6C1D: DE 80 36     DEC  $3680,X
6C20: D0 0C        BNE  $6C2E
6C22: 20 51 BA     JSR  $BA51
6C25: A9 01        LDA  #$01
6C27: 85 6F        STA  $6F
6C29: A9 04        LDA  #$04
6C2B: 20 B6 92     JSR  $92B6
6C2E: 60           RTS  
6C2F: 60           RTS  
6C30: A9 3C        LDA  #$3C
6C32: 85 6A        STA  $6A
6C34: 85 69        STA  $69
6C36: A5 6A        LDA  $6A
6C38: C9 3A        CMP  #$3A
6C3A: D0 FA        BNE  $6C36
6C3C: 60           RTS  
6C3D: A9 0B        LDA  #$0B
6C3F: 8D 11 D0     STA  $D011
6C42: 20 5F 84     JSR  $845F
6C45: 78           SEI  
6C46: 60           RTS  
6C47: 58           CLI  
6C48: 20 5F 84     JSR  $845F
6C4B: A9 1B        LDA  #$1B
6C4D: 8D 11 D0     STA  $D011
6C50: 60           RTS  
6C51: A9 02        LDA  #$02
6C53: 85 4C        STA  $4C
6C55: 20 16 BA     JSR  $BA16
6C58: A2 00        LDX  #$00
6C5A: 86 4E        STX  $4E
6C5C: 86 65        STX  $65
6C5E: 8E 16 C6     STX  $C616
6C61: 8E 17 C6     STX  $C617
6C64: 8E 18 C6     STX  $C618
6C67: 8E 19 C6     STX  $C619
6C6A: BD 80 36     LDA  $3680,X
6C6D: D0 58        BNE  $6CC7
6C6F: 4C 2C 86     JMP  $862C
6C72: 8A           TXA  
6C73: 48           PHA  
6C74: A9 FF        LDA  #$FF
6C76: 8D BC 37     STA  $37BC
6C79: A9 00        LDA  #$00
6C7B: 8D FE 37     STA  $37FE
6C7E: AD E8 37     LDA  $37E8
6C81: C9 90        CMP  #$90
6C83: D0 0F        BNE  $6C94
6C85: 18           CLC  
6C86: 69 15        ADC  #$15
6C88: 8D E8 37     STA  $37E8
6C8B: AD D8 37     LDA  $37D8
6C8E: 18           CLC  
6C8F: 69 04        ADC  #$04
6C91: 8D D8 37     STA  $37D8
6C94: AD 02 37     LDA  $3702
6C97: D0 10        BNE  $6CA9
6C99: A2 00        LDX  #$00
6C9B: 20 DA BC     JSR  $BCDA
6C9E: A6 4E        LDX  $4E
6CA0: BD 9F 1B     LDA  $1B9F,X
6CA3: 8D C6 37     STA  $37C6
6CA6: 4C F4 84     JMP  $84F4
6CA9: A9 00        LDA  #$00
6CAB: 85 4D        STA  $4D
6CAD: A6 4E        LDX  $4E
6CAF: BD 16 C6     LDA  $C616,X
6CB2: C9 03        CMP  #$03
6CB4: D0 09        BNE  $6CBF
6CB6: BD BC 36     LDA  $36BC,X
6CB9: 10 04        BPL  $6CBF
6CBB: A9 02        LDA  #$02
6CBD: 85 4D        STA  $4D
6CBF: A2 00        LDX  #$00
6CC1: 20 FF BC     JSR  $BCFF
6CC4: 68           PLA  
6CC5: AA           TAX  
6CC6: 60           RTS  
6CC7: BD 16 C6     LDA  $C616,X
6CCA: C9 03        CMP  #$03
6CCC: F0 A1        BEQ  $6C6F
6CCE: BD 84 36     LDA  $3684,X
6CD1: 0A           ASL  
6CD2: A8           TAY  
6CD3: B9 8B 21     LDA  $218B,Y
6CD6: 85 42        STA  $42
6CD8: 85 48        STA  $48
6CDA: B9 8C 21     LDA  $218C,Y
6CDD: 85 41        STA  $41
6CDF: 85 47        STA  $47
6CE1: 20 B2 81     JSR  $81B2
6CE4: A6 4E        LDX  $4E
6CE6: E6 65        INC  $65
6CE8: AD 02 37     LDA  $3702
6CEB: F0 5E        BEQ  $6D4B
6CED: BD BC 36     LDA  $36BC,X
6CF0: D0 05        BNE  $6CF7
6CF2: A9 FF        LDA  #$FF
6CF4: 9D BC 36     STA  $36BC,X
6CF7: FE 16 C6     INC  $C616,X
6CFA: 20 9A C1     JSR  $C19A
6CFD: BD 16 C6     LDA  $C616,X
6D00: C9 02        CMP  #$02
6D02: D0 0E        BNE  $6D12
6D04: BD 84 36     LDA  $3684,X
6D07: F0 03        BEQ  $6D0C
6D09: 4C FA 85     JMP  $85FA
6D0C: FE 88 36     INC  $3688,X
6D0F: 4C FA 85     JMP  $85FA
6D12: C9 03        CMP  #$03
6D14: F0 03        BEQ  $6D19
6D16: 4C FA 85     JMP  $85FA
6D19: BD 84 36     LDA  $3684,X
6D1C: 38           SEC  
6D1D: E5 6C        SBC  $6C
6D1F: 38           SEC  
6D20: E9 03        SBC  #$03
6D22: 30 21        BMI  $6D45
6D24: 85 66        STA  $66
6D26: A9 F4        LDA  #$F4
6D28: 85 73        STA  $73
6D2A: A9 01        LDA  #$01
6D2C: 85 72        STA  $72
6D2E: 20 C8 B8     JSR  $B8C8
6D31: C6 66        DEC  $66
6D33: 10 F9        BPL  $6D2E
6D35: AD FD 20     LDA  $20FD
6D38: 85 72        STA  $72
6D3A: AD FE 20     LDA  $20FE
6D3D: 85 73        STA  $73
6D3F: 20 C8 B8     JSR  $B8C8
6D42: 4C FA 85     JMP  $85FA
6D45: 20 4B 84     JSR  $844B
6D48: 4C FA 85     JMP  $85FA
6D4B: 20 15 B9     JSR  $B915
6D4E: D0 02        BNE  $6D52
6D50: A9 FF        LDA  #$FF
6D52: A6 4E        LDX  $4E
6D54: 9D BC 36     STA  $36BC,X
6D57: BD 84 36     LDA  $3684,X
6D5A: FE 84 36     INC  $3684,X
6D5D: 0A           ASL  
6D5E: A8           TAY  
6D5F: 8A           TXA  
6D60: 0A           ASL  
6D61: AA           TAX  
6D62: B9 8B 21     LDA  $218B,Y
6D65: 9D 9C 36     STA  $369C,X
6D68: 85 79        STA  $79
6D6A: B9 8C 21     LDA  $218C,Y
6D6D: 9D 9D 36     STA  $369D,X
6D70: 85 7A        STA  $7A
6D72: A9 00        LDA  #$00
6D74: 85 7B        STA  $7B
6D76: A9 36        LDA  #$36
6D78: 85 7C        STA  $7C
6D7A: A5 37        LDA  $37
6D7C: 0A           ASL  
6D7D: A8           TAY  
6D7E: 84 67        STY  $67
6D80: 86 66        STX  $66
6D82: 20 13 BC     JSR  $BC13
6D85: A6 4E        LDX  $4E
6D87: A9 00        LDA  #$00
6D89: 20 C3 92     JSR  $92C3
6D8C: 20 56 B9     JSR  $B956
6D8F: A9 7D        LDA  #$7D
6D91: A6 4E        LDX  $4E
6D93: 20 C3 92     JSR  $92C3
6D96: A6 4E        LDX  $4E
6D98: BD 88 36     LDA  $3688,X
6D9B: F0 2D        BEQ  $6DCA
6D9D: A4 6C        LDY  $6C
6D9F: CF           ???  
6DA0: 03           ???  
6DA1: C8           INY  
6DA2: 98           TYA  
6DA3: DD 84 36     CMP  $3684,X
6DA6: D0 22        BNE  $6DCA
6DA8: A9 8F        LDA  #$8F
6DAA: 8D FE 37     STA  $37FE
6DAD: A9 09        LDA  #$09
6DAF: 8D CE 37     STA  $37CE
6DB2: A9 A8        LDA  #$A8
6DB4: 8D EE 37     STA  $37EE
6DB7: A9 00        LDA  #$00
6DB9: 8D F6 37     STA  $37F6
6DBC: 78           SEI  
6DBD: A9 0B        LDA  #$0B
6DBF: 20 AA B4     JSR  $B4AA
6DC2: 58           CLI  
6DC3: A9 01        LDA  #$01
6DC5: 85 60        STA  $60
6DC7: 20 B8 B8     JSR  $B8B8
6DCA: A9 02        LDA  #$02
6DCC: 20 B6 92     JSR  $92B6
6DCF: 20 A2 84     JSR  $84A2
6DD2: A9 01        LDA  #$01
6DD4: 20 B6 92     JSR  $92B6
6DD7: AD 02 37     LDA  $3702
6DDA: D0 17        BNE  $6DF3
6DDC: A6 66        LDX  $66
6DDE: A4 67        LDY  $67
6DE0: BD 9C 36     LDA  $369C,X
6DE3: D9 00 36     CMP  $3600,Y
6DE6: D0 0B        BNE  $6DF3
6DE8: BD 9D 36     LDA  $369D,X
6DEB: D9 01 36     CMP  $3601,Y
6DEE: D0 03        BNE  $6DF3
6DF0: 20 93 BA     JSR  $BA93
6DF3: A5 6F        LDA  $6F
6DF5: D0 05        BNE  $6DFC
6DF7: A9 04        LDA  #$04
6DF9: 20 B6 92     JSR  $92B6
6DFC: E6 4E        INC  $4E
6DFE: A6 4E        LDX  $4E
6E00: E0 04        CPX  #$04
6E02: 10 03        BPL  $6E07
6E04: 4C 9A 84     JMP  $849A
6E07: A5 65        LDA  $65
6E09: F0 09        BEQ  $6E14
6E0B: A2 00        LDX  #$00
6E0D: 86 4E        STX  $4E
6E0F: 86 65        STX  $65
6E11: 4C 9A 84     JMP  $849A
6E14: 20 69 B6     JSR  $B669
6E17: A9 01        LDA  #$01
6E19: 85 70        STA  $70
6E1B: 20 24 BD     JSR  $BD24
6E1E: E6 37        INC  $37
6E20: 60           RTS  
6E21: A9 00        LDA  #$00
6E23: 85 12        STA  $12
6E25: A9 70        LDA  #$70
6E27: 85 13        STA  $13
6E29: A9 00        LDA  #$00
6E2B: 85 10        STA  $10
6E2D: A9 48        LDA  #$48
6E2F: 85 11        STA  $11
6E31: A2 02        LDX  #$02
6E33: 20 FA 90     JSR  $90FA
6E36: A9 0D        LDA  #$0D
6E38: 8D 18 03     STA  $0318
6E3B: A9 80        LDA  #$80
6E3D: 8D 19 03     STA  $0319
6E40: A9 A9        LDA  #$A9
6E42: 8D 14 03     STA  $0314
6E45: A9 87        LDA  #$87
6E47: 8D 15 03     STA  $0315
6E4A: A9 00        LDA  #$00
6E4C: 85 10        STA  $10
6E4E: A9 78        LDA  #$78
6E50: 85 11        STA  $11
6E52: A2 01        LDX  #$01
6E54: A9 00        LDA  #$00
6E56: 20 ED 90     JSR  $90ED
6E59: A9 00        LDA  #$00
6E5B: 85 10        STA  $10
6E5D: A9 D8        LDA  #$D8
6E5F: 85 11        STA  $11
6E61: A2 04        LDX  #$04
6E63: A9 05        LDA  #$05
6E65: 20 ED 90     JSR  $90ED
6E68: A9 E5        LDA  #$E5
6E6A: 85 12        STA  $12
6E6C: A9 17        LDA  #$17
6E6E: 85 13        STA  $13
6E70: A9 B0        LDA  #$B0
6E72: 85 10        STA  $10
6E74: A9 37        LDA  #$37
6E76: 85 11        STA  $11
6E78: A9 83        LDA  #$83
6E7A: 85 19        STA  $19
6E7C: 20 19 91     JSR  $9119
6E7F: 20 A8 87     JSR  $87A8
6E82: A9 9B        LDA  #$9B
6E84: 85 12        STA  $12
6E86: A9 0E        LDA  #$0E
6E88: 85 13        STA  $13
6E8A: A9 00        LDA  #$00
6E8C: 85 10        STA  $10
6E8E: A9 4A        LDA  #$4A
6E90: 85 11        STA  $11
6E92: A9 DD        LDA  #$DD
6E94: 85 19        STA  $19
6E96: 20 19 91     JSR  $9119
6E99: A9 30        LDA  #$30
6E9B: 85 12        STA  $12
6E9D: A9 1B        LDA  #$1B
6E9F: 85 13        STA  $13
6EA1: A9 00        LDA  #$00
6EA3: 85 10        STA  $10
6EA5: A9 6C        LDA  #$6C
6EA7: 85 11        STA  $11
6EA9: 20 33 91     JSR  $9133
6EAC: A9 30        LDA  #$30
6EAE: 85 12        STA  $12
6EB0: A9 1B        LDA  #$1B
6EB2: 85 13        STA  $13
6EB4: A9 00        LDA  #$00
6EB6: 85 10        STA  $10
6EB8: A9 78        LDA  #$78
6EBA: 85 11        STA  $11
6EBC: 20 33 91     JSR  $9133
6EBF: 20 49 87     JSR  $8749
6EC2: A5 37        LDA  $37
6EC4: C9 02        CMP  #$02
6EC6: D0 06        BNE  $6ECE
6EC8: 20 C5 A3     JSR  $A3C5
6ECB: 4C 36 87     JMP  $8736
6ECE: C9 01        CMP  #$01
6ED0: D0 06        BNE  $6ED8
6ED2: 20 E6 99     JSR  $99E6
6ED5: 4C 36 87     JMP  $8736
6ED8: C9 05        CMP  #$05
6EDA: D0 06        BNE  $6EE2
6EDC: 20 0C C2     JSR  $C20C
6EDF: 4C 43 87     JMP  $8743
6EE2: C9 04        CMP  #$04
6EE4: D0 06        BNE  $6EEC
6EE6: 20 DC BE     JSR  $BEDC
6EE9: 4C 43 87     JMP  $8743
6EEC: A9 FA        LDA  #$FA
6EEE: 85 12        STA  $12
6EF0: A9 0C        LDA  #$0C
6EF2: 85 13        STA  $13
6EF4: A9 00        LDA  #$00
6EF6: 85 10        STA  $10
6EF8: A9 72        LDA  #$72
6EFA: 85 11        STA  $11
6EFC: A9 DD        LDA  #$DD
6EFE: 85 19        STA  $19
6F00: 20 19 91     JSR  $9119
6F03: 20 F5 95     JSR  $95F5
6F06: A5 37        LDA  $37
6F08: C9 01        CMP  #$01
6F0A: F0 07        BEQ  $6F13
6F0C: C9 02        CMP  #$02
6F0E: F0 03        BEQ  $6F13
6F10: 20 24 BB     JSR  $BB24
6F13: A9 A0        LDA  #$A0
6F15: 8D 12 D0     STA  $D012
6F18: 60           RTS  
6F19: A0 01        LDY  #$01
6F1B: A2 02        LDX  #$02
6F1D: 8A           TXA  
6F1E: 99 00 D8     STA  $D800,Y
6F21: C0 C9        CPY  #$C9
6F23: B0 0F        BCS  $6F34
6F25: 98           TYA  
6F26: 18           CLC  
6F27: 69 25        ADC  #$25
6F29: A8           TAY  
6F2A: 8A           TXA  
6F2B: 99 00 D8     STA  $D800,Y
6F2E: CF           ???  
6F2F: 03           ???  
6F30: C8           INY  
6F31: 4C 4E 87     JMP  $874E
6F34: C8           INY  
6F35: C0 F0        CPY  #$F0
6F37: 90 E5        BCC  $6F1E
6F39: A2 12        LDX  #$12
6F3B: A9 01        LDA  #$01
6F3D: 9D 0B D8     STA  $D80B,X
6F40: CA           DEX  
6F41: 10 FA        BPL  $6F3D
6F43: A2 05        LDX  #$05
6F45: 9D 48 D8     STA  $D848,X
6F48: CA           DEX  
6F49: 10 FA        BPL  $6F45
6F4B: A2 06        LDX  #$06
6F4D: A9 05        LDA  #$05
6F4F: 9D 40 D8     STA  $D840,X
6F52: CA           DEX  
6F53: 10 FA        BPL  $6F4F
6F55: 8D 4A D8     STA  $D84A
6F58: 8D 1B D8     STA  $D81B
6F5B: A9 D8        LDA  #$D8
6F5D: 85 13        STA  $13
6F5F: A9 2A        LDA  #$2A
6F61: 85 12        STA  $12
6F63: A9 01        LDA  #$01
6F65: A0 02        LDY  #$02
6F67: 91 12        STA  ($12),Y
6F69: 88           DEY  
6F6A: 10 FB        BPL  $6F67
6F6C: A5 12        LDA  $12
6F6E: 18           CLC  
6F6F: 69 28        ADC  #$28
6F71: 85 12        STA  $12
6F73: C9 CA        CMP  #$CA
6F75: 90 EC        BCC  $6F63
6F77: 60           RTS  
6F78: 60           RTS  
6F79: D8           CLD  
6F7A: AD 0D DC     LDA  $DC0D
6F7D: AD 19 D0     LDA  $D019
6F80: 29 01        AND  #$01
6F82: F0 07        BEQ  $6F8B
6F84: BA           TSX  
6F85: 8E 10 C6     STX  $C610
6F88: 6C 3A 00     JMP  ($003A)
6F8B: 4C 8A 89     JMP  $898A
6F8E: 20 BA 89     JSR  $89BA
6F91: A2 01        LDX  #$01
6F93: BD 0C C6     LDA  $C60C,X
6F96: D0 03        BNE  $6F9B
6F98: 20 9C 8F     JSR  $8F9C
6F9B: 20 F9 8E     JSR  $8EF9
6F9E: 20 1F A2     JSR  $A21F
6FA1: 20 76 BC     JSR  $BC76
6FA4: 4C 8A 89     JMP  $898A
6FA7: 4C 91 88     JMP  $8891
6FAA: A5 18        LDA  $18
6FAC: D0 F9        BNE  $6FA7
6FAE: 20 A4 8A     JSR  $8AA4
6FB1: 20 20 8F     JSR  $8F20
6FB4: A9 00        LDA  #$00
6FB6: 8D 21 D0     STA  $D021
6FB9: 8D 23 D0     STA  $D023
6FBC: A9 0A        LDA  #$0A
6FBE: 8D 22 D0     STA  $D022
6FC1: AD 16 D0     LDA  $D016
6FC4: 29 F8        AND  #$F8
6FC6: 8D 16 D0     STA  $D016
6FC9: AD 18 D0     LDA  $D018
6FCC: 29 F1        AND  #$F1
6FCE: 09 02        ORA  #$02
6FD0: 8D 18 D0     STA  $D018
6FD3: A9 01        LDA  #$01
6FD5: 8D 19 D0     STA  $D019
6FD8: 85 18        STA  $18
6FDA: A5 4F        LDA  $4F
6FDC: F0 0A        BEQ  $6FE8
6FDE: AD 18 D0     LDA  $D018
6FE1: 29 0F        AND  #$0F
6FE3: 09 B0        ORA  #$B0
6FE5: 8D 18 D0     STA  $D018
6FE8: A5 4B        LDA  $4B
6FEA: F0 14        BEQ  $7000
6FEC: C9 02        CMP  #$02
6FEE: D0 0A        BNE  $6FFA
6FF0: A2 00        LDX  #$00
6FF2: 20 F6 B2     JSR  $B2F6
6FF5: A2 01        LDX  #$01
6FF7: 20 F6 B2     JSR  $B2F6
6FFA: 20 7D 9E     JSR  $9E7D
6FFD: 4C 83 88     JMP  $8883
7000: A2 00        LDX  #$00
7002: BD 0C C6     LDA  $C60C,X
7005: D0 06        BNE  $700D
7007: 20 AD 93     JSR  $93AD
700A: 4C 40 88     JMP  $8840
700D: 20 DD 8E     JSR  $8EDD
7010: A2 01        LDX  #$01
7012: BD 0C C6     LDA  $C60C,X
7015: D0 06        BNE  $701D
7017: 20 AD 93     JSR  $93AD
701A: 4C 50 88     JMP  $8850
701D: 20 DD 8E     JSR  $8EDD
7020: A9 CF        LDA  #$CF
7022: 01 BF        ORA  ($BF,X)
7024: 85 80        STA  $80
7026: A9 DF        LDA  #$DF
7028: 85 82        STA  $82
702A: A2 01        LDX  #$01
702C: A5 62        LDA  $62
702E: F0 0E        BEQ  $703E
7030: 29 01        AND  #$01
7032: 85 81        STA  $81
7034: E4 81        CPX  $81
7036: D0 06        BNE  $703E
7038: 20 03 90     JSR  $9003
703B: 4C 6F 88     JMP  $886F
703E: 20 7D 9E     JSR  $9E7D
7041: 20 2D A2     JSR  $A22D
7044: 20 F7 8D     JSR  $8DF7
7047: A9 FB        LDA  #$FB
7049: 85 80        STA  $80
704B: A9 FD        LDA  #$FD
704D: 85 82        STA  $82
704F: 20 52 95     JSR  $9552
7052: CA           DEX  
7053: 10 D7        BPL  $702C
7055: A9 61        LDA  #$61
7057: 8D 12 D0     STA  $D012
705A: 4C 8A 89     JMP  $898A
705D: 4C BE 87     JMP  $87BE
7060: 4C 40 89     JMP  $8940
7063: C9 01        CMP  #$01
7065: F0 F6        BEQ  $705D
7067: C9 02        CMP  #$02
7069: F0 3A        BEQ  $70A5
706B: C9 03        CMP  #$03
706D: F0 F1        BEQ  $7060
706F: A9 00        LDA  #$00
7071: 8D 21 D0     STA  $D021
7074: AD 16 D0     LDA  $D016
7077: 29 F8        AND  #$F8
7079: 8D 16 D0     STA  $D016
707C: 20 20 8F     JSR  $8F20
707F: A9 00        LDA  #$00
7081: 85 18        STA  $18
7083: A9 F6        LDA  #$F6
7085: 8D 12 D0     STA  $D012
7088: A9 01        LDA  #$01
708A: 8D 19 D0     STA  $D019
708D: AD 16 D0     LDA  $D016
7090: 29 F8        AND  #$F8
7092: 05 21        ORA  $21
7094: 8D 16 D0     STA  $D016
7097: A9 05        LDA  #$05
7099: 8D 21 D0     STA  $D021
709C: 20 24 94     JSR  $9424
709F: 20 7C 94     JSR  $947C
70A2: 4C 8A 89     JMP  $898A
70A5: 20 39 8A     JSR  $8A39
70A8: A2 00        LDX  #$00
70AA: A5 37        LDA  $37
70AC: F0 0B        BEQ  $70B9
70AE: A9 CF        LDA  #$CF
70B0: 01 CF        ORA  ($CF,X)
70B2: 85 12        STA  $12
70B4: A9 1A        LDA  #$1A
70B6: 85 13        STA  $13
70B8: 4C EF 88     JMP  $88EF
70BB: A9 0F        LDA  #$0F
70BD: 85 12        STA  $12
70BF: A9 1B        LDA  #$1B
70C1: 85 13        STA  $13
70C3: 20 7E A1     JSR  $A17E
70C6: E8           INX  
70C7: 20 7E A1     JSR  $A17E
70CA: A5 5C        LDA  $5C
70CC: F0 43        BEQ  $7111
70CE: A5 4B        LDA  $4B
70D0: D0 3F        BNE  $7111
70D2: 20 70 89     JSR  $8970
70D5: A5 17        LDA  $17
70D7: C9 27        CMP  #$27
70D9: D0 36        BNE  $7111
70DB: A9 27        LDA  #$27
70DD: 85 17        STA  $17
70DF: A9 88        LDA  #$88
70E1: 8D E4 37     STA  $37E4
70E4: A9 C8        LDA  #$C8
70E6: 8D E5 37     STA  $37E5
70E9: A2 01        LDX  #$01
70EB: 20 6B 95     JSR  $956B
70EE: 20 9E BC     JSR  $BC9E
70F1: 20 23 9C     JSR  $9C23
70F4: A2 00        LDX  #$00
70F6: 20 6B 95     JSR  $956B
70F9: 20 9E BC     JSR  $BC9E
70FC: 20 23 9C     JSR  $9C23
70FF: 8E F6 37     STX  $37F6
7102: 8E F7 37     STX  $37F7
7105: 8E FA 37     STX  $37FA
7108: 8E FB 37     STX  $37FB
710B: A9 01        LDA  #$01
710D: 85 61        STA  $61
710F: 85 4B        STA  $4B
7111: 4C 8A 89     JMP  $898A
7114: 20 72 8A     JSR  $8A72
7117: A2 00        LDX  #$00
7119: BD 0C C6     LDA  $C60C,X
711C: D0 03        BNE  $7121
711E: 20 9C 8F     JSR  $8F9C
7121: A5 6D        LDA  $6D
7123: D0 1C        BNE  $7141
7125: A5 6E        LDA  $6E
7127: D0 18        BNE  $7141
7129: AD 91 D8     LDA  $D891
712C: 29 07        AND  #$07
712E: C9 07        CMP  #$07
7130: F0 05        BEQ  $7137
7132: A9 07        LDA  #$07
7134: 20 18 BB     JSR  $BB18
7137: AD 91 78     LDA  $7891
713A: C9 07        CMP  #$07
713C: F0 03        BEQ  $7141
713E: 20 30 A1     JSR  $A130
7141: 4C 8A 89     JMP  $898A
7144: A5 36        LDA  $36
7146: D0 05        BNE  $714D
7148: A9 0D        LDA  #$0D
714A: 20 AA B4     JSR  $B4AA
714D: E6 16        INC  $16
714F: E6 16        INC  $16
7151: A5 16        LDA  $16
7153: C9 64        CMP  #$64
7155: 90 06        BCC  $715D
7157: A9 00        LDA  #$00
7159: 85 16        STA  $16
715B: E6 17        INC  $17
715D: 60           RTS  
715E: A9 01        LDA  #$01
7160: 8D 19 D0     STA  $D019
7163: 68           PLA  
7164: A8           TAY  
7165: 68           PLA  
7166: AA           TAX  
7167: 68           PLA  
7168: 40           RTI  
7169: A9 05        LDA  #$05
716B: 85 32        STA  $32
716D: A9 DC        LDA  #$DC
716F: 85 31        STA  $31
7171: 4C B6 89     JMP  $89B6
7174: 85 31        STA  $31
7176: C9 BC        CMP  #$BC
7178: B0 EF        BCS  $7169
717A: A9 00        LDA  #$00
717C: 85 32        STA  $32
717E: 06 31        ASL  $31
7180: 26 32        ROL  $32
7182: 06 31        ASL  $31
7184: 26 32        ROL  $32
7186: 06 31        ASL  $31
7188: 26 32        ROL  $32
718A: 20 44 A0     JSR  $A044
718D: 60           RTS  
718E: A5 68        LDA  $68
7190: D0 05        BNE  $7197
7192: A9 0B        LDA  #$0B
7194: 8D 21 D0     STA  $D021
7197: AD 18 D0     LDA  $D018
719A: 29 0F        AND  #$0F
719C: 48           PHA  
719D: A5 68        LDA  $68
719F: F0 05        BEQ  $71A6
71A1: 68           PLA  
71A2: 09 B0        ORA  #$B0
71A4: D0 03        BNE  $71A9
71A6: 68           PLA  
71A7: 09 E0        ORA  #$E0
71A9: 8D 18 D0     STA  $D018
71AC: AD 16 D0     LDA  $D016
71AF: 05 1E        ORA  $1E
71B1: 8D 16 D0     STA  $D016
71B4: A5 37        LDA  $37
71B6: C9 02        CMP  #$02
71B8: D0 05        BNE  $71BF
71BA: AD F4 37     LDA  $37F4
71BD: F0 1E        BEQ  $71DD
71BF: AD 49 37     LDA  $3749
71C2: D0 19        BNE  $71DD
71C4: A5 61        LDA  $61
71C6: F0 15        BEQ  $71DD
71C8: A2 01        LDX  #$01
71CA: A5 4C        LDA  $4C
71CC: F0 02        BEQ  $71D0
71CE: A2 00        LDX  #$00
71D0: A5 4E        LDA  $4E
71D2: 86 80        STX  $80
71D4: 45 80        EOR  $80
71D6: A8           TAY  
71D7: 20 23 9C     JSR  $9C23
71DA: CA           DEX  
71DB: 10 F3        BPL  $71D0
71DD: A9 7A        LDA  #$7A
71DF: 8D 12 D0     STA  $D012
71E2: A9 02        LDA  #$02
71E4: 85 18        STA  $18
71E6: A9 01        LDA  #$01
71E8: 8D 19 D0     STA  $D019
71EB: A5 69        LDA  $69
71ED: F0 0A        BEQ  $71F9
71EF: C6 6A        DEC  $6A
71F1: D0 06        BNE  $71F9
71F3: A9 3C        LDA  #$3C
71F5: 85 6A        STA  $6A
71F7: C6 69        DEC  $69
71F9: A5 68        LDA  $68
71FB: F0 0F        BEQ  $720C
71FD: 20 41 B5     JSR  $B541
7200: A9 00        LDA  #$00
7202: 85 18        STA  $18
7204: 8D 21 D0     STA  $D021
7207: A9 F8        LDA  #$F8
7209: 8D 12 D0     STA  $D012
720C: 60           RTS  
720D: A9 0C        LDA  #$0C
720F: 8D 21 D0     STA  $D021
7212: A9 01        LDA  #$01
7214: 8D 23 D0     STA  $D023
7217: AD 16 D0     LDA  $D016
721A: 29 F8        AND  #$F8
721C: 05 1F        ORA  $1F
721E: 8D 16 D0     STA  $D016
7221: A9 03        LDA  #$03
7223: 85 18        STA  $18
7225: A9 90        LDA  #$90
7227: 8D 12 D0     STA  $D012
722A: A5 37        LDA  $37
722C: C9 04        CMP  #$04
722E: D0 05        BNE  $7235
7230: A9 88        LDA  #$88
7232: 8D 12 D0     STA  $D012
7235: A9 01        LDA  #$01
7237: 8D 19 D0     STA  $D019
723A: A5 37        LDA  $37
723C: C9 01        CMP  #$01
723E: D0 05        BNE  $7245
7240: A9 8F        LDA  #$8F
7242: 8D 12 D0     STA  $D012
7245: 60           RTS  
7246: AD 16 D0     LDA  $D016
7249: 29 F8        AND  #$F8
724B: 05 20        ORA  $20
724D: 8D 16 D0     STA  $D016
7250: A9 05        LDA  #$05
7252: 85 18        STA  $18
7254: A9 B8        LDA  #$B8
7256: 8D 12 D0     STA  $D012
7259: A9 01        LDA  #$01
725B: 8D 19 D0     STA  $D019
725E: AD 18 D0     LDA  $D018
7261: 29 F1        AND  #$F1
7263: 09 0C        ORA  #$0C
7265: 8D 18 D0     STA  $D018
7268: A9 05        LDA  #$05
726A: 8D 21 D0     STA  $D021
726D: A9 09        LDA  #$09
726F: 8D 22 D0     STA  $D022
7272: A9 0C        LDA  #$0C
7274: 8D 23 D0     STA  $D023
7277: 60           RTS  
7278: AD 4C 37     LDA  $374C
727B: D0 01        BNE  $727E
727D: 60           RTS  
727E: 20 49 BC     JSR  $BC49
7281: 60           RTS  
7282: 4C 25 8C     JMP  $8C25
7285: A5 18        LDA  $18
7287: D0 F9        BNE  $7282
7289: 20 1F A2     JSR  $A21F
728C: 20 A4 8A     JSR  $8AA4
728F: A9 00        LDA  #$00
7291: 8D 21 D0     STA  $D021
7294: 8D 23 D0     STA  $D023
7297: A9 0A        LDA  #$0A
7299: 8D 22 D0     STA  $D022
729C: AD 16 D0     LDA  $D016
729F: 29 F8        AND  #$F8
72A1: 8D 16 D0     STA  $D016
72A4: AD 18 D0     LDA  $D018
72A7: 29 F1        AND  #$F1
72A9: 09 02        ORA  #$02
72AB: 8D 18 D0     STA  $D018
72AE: A5 4F        LDA  $4F
72B0: F0 0A        BEQ  $72BC
72B2: AD 18 D0     LDA  $D018
72B5: 29 0F        AND  #$0F
72B7: 09 B0        ORA  #$B0
72B9: 8D 18 D0     STA  $D018
72BC: A9 01        LDA  #$01
72BE: 8D 19 D0     STA  $D019
72C1: 85 18        STA  $18
72C3: A5 37        LDA  $37
72C5: C9 05        CMP  #$05
72C7: F0 15        BEQ  $72DE
72C9: A9 1B        LDA  #$1B
72CB: 85 40        STA  $40
72CD: A9 04        LDA  #$04
72CF: 85 30        STA  $30
72D1: A9 DF        LDA  #$DF
72D3: 85 2E        STA  $2E
72D5: A9 7B        LDA  #$7B
72D7: 85 2F        STA  $2F
72D9: A5 2A        LDA  $2A
72DB: 20 A0 89     JSR  $89A0
72DE: A5 37        LDA  $37
72E0: C9 01        CMP  #$01
72E2: D0 2D        BNE  $7311
72E4: A5 1C        LDA  $1C
72E6: C9 C4        CMP  #$C4
72E8: 90 27        BCC  $7311
72EA: AD 00 37     LDA  $3700
72ED: D0 22        BNE  $7311
72EF: A5 49        LDA  $49
72F1: D0 1E        BNE  $7311
72F3: A9 01        LDA  #$01
72F5: 85 3C        STA  $3C
72F7: A2 07        LDX  #$07
72F9: 8E F4 37     STX  $37F4
72FC: E8           INX  
72FD: 8E F6 37     STX  $37F6
7300: A2 11        LDX  #$11
7302: 8E F8 37     STX  $37F8
7305: E8           INX  
7306: 8E FA 37     STX  $37FA
7309: A9 7C        LDA  #$7C
730B: 85 38        STA  $38
730D: A9 A4        LDA  #$A4
730F: 85 39        STA  $39
7311: A5 37        LDA  $37
7313: C9 01        CMP  #$01
7315: D0 06        BNE  $731D
7317: 20 C9 9A     JSR  $9AC9
731A: 4C 11 8C     JMP  $8C11
731D: A5 37        LDA  $37
731F: C9 04        CMP  #$04
7321: D0 37        BNE  $735A
7323: AD 02 37     LDA  $3702
7326: F0 03        BEQ  $732B
7328: 4C 11 8C     JMP  $8C11
732B: A5 2A        LDA  $2A
732D: C9 BD        CMP  #$BD
732F: 90 1B        BCC  $734C
7331: A9 FF        LDA  #$FF
7333: 85 4B        STA  $4B
7335: A9 01        LDA  #$01
7337: 8D 02 37     STA  $3702
733A: AD D4 37     LDA  $37D4
733D: 8D D8 37     STA  $37D8
7340: AD E4 37     LDA  $37E4
7343: 18           CLC  
7344: 69 15        ADC  #$15
7346: 8D E8 37     STA  $37E8
7349: 4C 14 8C     JMP  $8C14
734C: 20 AB CF     JSR  $CFAB
734F: 01 BF        ORA  ($BF,X)
7351: AD 02 37     LDA  $3702
7354: D0 DD        BNE  $7333
7356: 20 0D C1     JSR  $C10D
7359: 4C 11 8C     JMP  $8C11
735C: A5 37        LDA  $37
735E: C9 05        CMP  #$05
7360: D0 4C        BNE  $73AE
7362: A5 34        LDA  $34
7364: F0 4E        BEQ  $73B4
7366: A5 5A        LDA  $5A
7368: C9 01        CMP  #$01
736A: D0 0B        BNE  $7377
736C: A5 55        LDA  $55
736E: 30 07        BMI  $7377
7370: A9 02        LDA  #$02
7372: 85 5A        STA  $5A
7374: 20 2E C4     JSR  $C42E
7377: AD 0E C6     LDA  $C60E
737A: F0 13        BEQ  $738F
737C: AD EC 37     LDA  $37EC
737F: C9 A0        CMP  #$A0
7381: B0 0F        BCS  $7392
7383: EE EC 37     INC  $37EC
7386: EE EC 37     INC  $37EC
7389: EE DC 37     INC  $37DC
738C: 4C BC 8B     JMP  $8BBC
738F: 20 4D C4     JSR  $C44D
7392: A5 5A        LDA  $5A
7394: D0 1E        BNE  $73B4
7396: A5 1D        LDA  $1D
7398: 29 FE        AND  #$FE
739A: D0 0A        BNE  $73A6
739C: A9 01        LDA  #$01
739E: 85 5A        STA  $5A
73A0: 20 00 C4     JSR  $C400
73A3: 4C DE 8B     JMP  $8BDE
73A6: 38           SEC  
73A7: E9 02        SBC  #$02
73A9: 85 1D        STA  $1D
73AB: 4C DE 8B     JMP  $8BDE
73AE: 20 09 A6     JSR  $A609
73B1: 4C 11 8C     JMP  $8C11
73B4: AD 1E D0     LDA  $D01E
73B7: AD 48 37     LDA  $3748
73BA: F0 2E        BEQ  $73EA
73BC: A5 34        LDA  $34
73BE: D0 27        BNE  $73E7
73C0: A9 07        LDA  #$07
73C2: 85 12        STA  $12
73C4: A9 22        LDA  #$22
73C6: 85 13        STA  $13
73C8: A2 00        LDX  #$00
73CA: 20 7E A1     JSR  $A17E
73CD: 20 9C 8F     JSR  $8F9C
73D0: 20 D8 C2     JSR  $C2D8
73D3: A5 2A        LDA  $2A
73D5: C9 78        CMP  #$78
73D7: B0 11        BCS  $73EA
73D9: E6 2A        INC  $2A
73DB: A5 2A        LDA  $2A
73DD: C9 01        CMP  #$01
73DF: D0 09        BNE  $73EA
73E1: 20 6B 95     JSR  $956B
73E4: 4C 14 8C     JMP  $8C14
73E7: 20 39 AD     JSR  $AD39
73EA: A9 61        LDA  #$61
73EC: 8D 12 D0     STA  $D012
73EF: 4C 8A 89     JMP  $898A
73F2: 4C C4 8D     JMP  $8DC4
73F5: 4C DB 8C     JMP  $8CDB
73F8: 4C 5C 8D     JMP  $8D5C
73FB: A5 18        LDA  $18
73FD: C9 01        CMP  #$01
73FF: F0 F4        BEQ  $73F5
7401: C9 02        CMP  #$02
7403: F0 F3        BEQ  $73F8
7405: C9 05        CMP  #$05
7407: F0 E9        BEQ  $73F2
7409: AC 12 D0     LDY  $D012
740C: C8           INY  
740D: 84 81        STY  $81
740F: AD 12 D0     LDA  $D012
7412: C5 81        CMP  $81
7414: D0 F9        BNE  $740F
7416: 20 72 8A     JSR  $8A72
7419: A5 37        LDA  $37
741B: C9 05        CMP  #$05
741D: F0 03        BEQ  $7422
741F: 20 A7 A2     JSR  $A2A7
7422: AD 40 37     LDA  $3740
7425: F0 07        BEQ  $742E
7427: 8D 02 37     STA  $3702
742A: A9 FF        LDA  #$FF
742C: 85 4B        STA  $4B
742E: A2 00        LDX  #$00
7430: 20 AC 9B     JSR  $9BAC
7433: A5 37        LDA  $37
7435: C9 01        CMP  #$01
7437: D0 21        BNE  $745A
7439: A9 00        LDA  #$00
743B: 8D 21 D0     STA  $D021
743E: A9 0F        LDA  #$0F
7440: 8D 23 D0     STA  $D023
7443: 20 B0 91     JSR  $91B0
7446: A5 49        LDA  $49
7448: F0 35        BEQ  $747F
744A: 30 33        BMI  $747F
744C: A9 C0        LDA  #$C0
744E: 38           SEC  
744F: ED E4 37     SBC  $37E4
7452: 85 D0        STA  $D0
7454: 20 C5 B0     JSR  $B0C5
7457: 4C A9 8C     JMP  $8CA9
745A: C9 05        CMP  #$05
745C: D0 03        BNE  $7461
745E: 20 B0 91     JSR  $91B0
7461: A5 4B        LDA  $4B
7463: D0 10        BNE  $7475
7465: 85 4B        STA  $4B
7467: A5 34        LDA  $34
7469: F0 0A        BEQ  $7475
746B: A5 3E        LDA  $3E
746D: C5 3F        CMP  $3F
746F: D0 04        BNE  $7475
7471: A9 01        LDA  #$01
7473: 85 4B        STA  $4B
7475: A9 02        LDA  #$02
7477: 8D 22 D0     STA  $D022
747A: A9 00        LDA  #$00
747C: 8D 23 D0     STA  $D023
747F: A5 37        LDA  $37
7481: C9 04        CMP  #$04
7483: D0 0D        BNE  $7492
7485: A9 05        LDA  #$05
7487: 8D 21 D0     STA  $D021
748A: A9 06        LDA  #$06
748C: 8D 22 D0     STA  $D022
748F: 20 6E 8D     JSR  $8D6E
7492: A9 05        LDA  #$05
7494: 85 18        STA  $18
7496: A9 EB        LDA  #$EB
7498: 8D 12 D0     STA  $D012
749B: AD 11 D0     LDA  $D011
749E: 29 7F        AND  #$7F
74A0: 8D 11 D0     STA  $D011
74A3: 20 24 94     JSR  $9424
74A6: 20 7C 94     JSR  $947C
74A9: A9 01        LDA  #$01
74AB: 8D 19 D0     STA  $D019
74AE: 4C 8A 89     JMP  $898A
74B1: 20 BA 89     JSR  $89BA
74B4: A5 4B        LDA  $4B
74B6: D0 03        BNE  $74BB
74B8: 20 79 89     JSR  $8979
74BB: A5 37        LDA  $37
74BD: C9 04        CMP  #$04
74BF: D0 07        BNE  $74C8
74C1: AD D4 37     LDA  $37D4
74C4: C9 90        CMP  #$90
74C6: F0 07        BEQ  $74CF
74C8: AD F4 37     LDA  $37F4
74CB: C9 62        CMP  #$62
74CD: D0 49        BNE  $7518
74CF: A5 23        LDA  $23
74D1: D0 14        BNE  $74E7
74D3: A5 17        LDA  $17
74D5: C9 03        CMP  #$03
74D7: D0 56        BNE  $752F
74D9: E6 23        INC  $23
74DB: A9 03        LDA  #$03
74DD: 20 AA B4     JSR  $B4AA
74E0: A9 00        LDA  #$00
74E2: 85 4B        STA  $4B
74E4: 4C 59 8D     JMP  $8D59
74E7: C9 02        CMP  #$02
74E9: F0 1E        BEQ  $7509
74EB: A5 17        LDA  $17
74ED: C9 0C        CMP  #$0C
74EF: D0 3E        BNE  $752F
74F1: A5 37        LDA  $37
74F3: C9 04        CMP  #$04
74F5: 30 08        BMI  $74FF
74F7: A9 01        LDA  #$01
74F9: 8D 48 37     STA  $3748
74FC: 4C 59 8D     JMP  $8D59
74FF: E6 23        INC  $23
7501: A9 04        LDA  #$04
7503: 20 AA B4     JSR  $B4AA
7506: 4C 59 8D     JMP  $8D59
7509: C9 03        CMP  #$03
750B: F0 22        BEQ  $752F
750D: A5 17        LDA  $17
750F: C9 11        CMP  #$11
7511: D0 1C        BNE  $752F
7513: E6 23        INC  $23
7515: 4C 4C 8D     JMP  $8D4C
7518: A5 34        LDA  $34
751A: D0 13        BNE  $752F
751C: A5 17        LDA  $17
751E: C9 27        CMP  #$27
7520: D0 0D        BNE  $752F
7522: 20 CA 99     JSR  $99CA
7525: A9 FF        LDA  #$FF
7527: 85 4B        STA  $4B
7529: A9 00        LDA  #$00
752B: 85 16        STA  $16
752D: 85 17        STA  $17
752F: 4C 8A 89     JMP  $898A
7532: 20 39 8A     JSR  $8A39
7535: A5 37        LDA  $37
7537: C9 04        CMP  #$04
7539: D0 03        BNE  $753E
753B: 4C 8A 89     JMP  $898A
753E: 20 6E 8D     JSR  $8D6E
7541: 4C 8A 89     JMP  $898A
7544: 20 42 9B     JSR  $9B42
7547: A5 4E        LDA  $4E
7549: 29 01        AND  #$01
754B: D0 0F        BNE  $755C
754D: A9 CF        LDA  #$CF
754F: 01 BF        ORA  ($BF,X)
7551: 85 80        STA  $80
7553: A9 DF        LDA  #$DF
7555: 85 82        STA  $82
7557: A9 01        LDA  #$01
7559: 85 21        STA  $21
755B: 4C 92 8D     JMP  $8D92
755E: A9 FB        LDA  #$FB
7560: 85 80        STA  $80
7562: A9 FD        LDA  #$FD
7564: 85 82        STA  $82
7566: A9 00        LDA  #$00
7568: 85 21        STA  $21
756A: A5 37        LDA  $37
756C: C9 02        CMP  #$02
756E: D0 08        BNE  $7578
7570: A9 B8        LDA  #$B8
7572: 8D 12 D0     STA  $D012
7575: 4C A9 8D     JMP  $8DA9
7578: C9 05        CMP  #$05
757A: D0 0E        BNE  $758A
757C: A9 9E        LDA  #$9E
757E: 8D 12 D0     STA  $D012
7581: A2 00        LDX  #$00
7583: 20 F7 8D     JSR  $8DF7
7586: 20 7D 9E     JSR  $9E7D
7589: 60           RTS  
758A: A5 37        LDA  $37
758C: C9 04        CMP  #$04
758E: F0 06        BEQ  $7596
7590: A5 1C        LDA  $1C
7592: C9 C4        CMP  #$C4
7594: 90 EB        BCC  $7581
7596: A2 00        LDX  #$00
7598: 20 7D 9E     JSR  $9E7D
759B: 60           RTS  
759C: AD 16 D0     LDA  $D016
759F: 29 F8        AND  #$F8
75A1: 8D 16 D0     STA  $D016
75A4: A5 37        LDA  $37
75A6: C9 05        CMP  #$05
75A8: F0 0F        BEQ  $75B9
75AA: A9 00        LDA  #$00
75AC: 8D 21 D0     STA  $D021
75AF: A9 06        LDA  #$06
75B1: 8D 22 D0     STA  $D022
75B4: A9 07        LDA  #$07
75B6: 8D 23 D0     STA  $D023
75B9: A0 00        LDY  #$00
75BB: 20 25 8F     JSR  $8F25
75BE: A9 FA        LDA  #$FA
75C0: 8D 12 D0     STA  $D012
75C3: A9 00        LDA  #$00
75C5: 85 18        STA  $18
75C7: A9 01        LDA  #$01
75C9: 8D 19 D0     STA  $D019
75CC: 4C 8A 89     JMP  $898A
75CF: A5 4B        LDA  $4B
75D1: D0 57        BNE  $762A
75D3: B5 2A        LDA  $2A,X
75D5: F0 53        BEQ  $762A
75D7: C9 0F        CMP  #$0F
75D9: B0 04        BCS  $75DF
75DB: A9 01        LDA  #$01
75DD: 95 22        STA  $22,X
75DF: B5 2C        LDA  $2C,X
75E1: C9 13        CMP  #$13
75E3: B0 05        BCS  $75EA
75E5: F6 2C        INC  $2C,X
75E7: 4C 52 8E     JMP  $8E52
75EA: A5 37        LDA  $37
75EC: C9 02        CMP  #$02
75EE: D0 04        BNE  $75F4
75F0: A5 34        LDA  $34
75F2: D0 2F        BNE  $7623
75F4: BD 00 37     LDA  $3700,X
75F7: D0 31        BNE  $762A
75F9: BD F8 37     LDA  $37F8,X
75FC: C9 6C        CMP  #$6C
75FE: D0 20        BNE  $7620
7600: BD D8 37     LDA  $37D8,X
7603: 38           SEC  
7604: E9 11        SBC  #$11
7606: 9D D8 37     STA  $37D8,X
7609: BD D4 37     LDA  $37D4,X
760C: 38           SEC  
760D: E9 30        SBC  #$30
760F: 9D D4 37     STA  $37D4,X
7612: BD E4 37     LDA  $37E4,X
7615: 38           SEC  
7616: E9 15        SBC  #$15
7618: 9D E4 37     STA  $37E4,X
761B: 9D E6 37     STA  $37E6,X
761E: A0 09        LDY  #$09
7620: 20 6B 95     JSR  $956B
7623: B5 2A        LDA  $2A,X
7625: CF           ???  
7626: 03           ???  
7627: 4A           LSR  
7628: 95 2C        STA  $2C,X
762A: A5 37        LDA  $37
762C: C9 01        CMP  #$01
762E: F0 70        BEQ  $76A0
7630: C9 02        CMP  #$02
7632: F0 6C        BEQ  $76A0
7634: C9 05        CMP  #$05
7636: F0 68        BEQ  $76A0
7638: C9 04        CMP  #$04
763A: F0 64        BEQ  $76A0
763C: BD 0E C6     LDA  $C60E,X
763F: F0 04        BEQ  $7645
7641: 20 F6 B2     JSR  $B2F6
7644: 60           RTS  
7645: B5 1C        LDA  $1C,X
7647: C9 24        CMP  #$24
7649: F0 41        BEQ  $768C
764B: BD F8 37     LDA  $37F8,X
764E: C9 66        CMP  #$66
7650: F0 37        BEQ  $7689
7652: C9 6A        CMP  #$6A
7654: D0 33        BNE  $7689
7656: DE 08 C6     DEC  $C608,X
7659: D0 31        BNE  $768C
765B: A9 1E        LDA  #$1E
765D: 95 2A        STA  $2A,X
765F: BD D8 37     LDA  $37D8,X
7662: 38           SEC  
7663: E9 08        SBC  #$08
7665: 9D D8 37     STA  $37D8,X
7668: BD E6 37     LDA  $37E6,X
766B: 38           SEC  
766C: E9 09        SBC  #$09
766E: 9D E6 37     STA  $37E6,X
7671: BD D6 37     LDA  $37D6,X
7674: 18           CLC  
7675: 69 02        ADC  #$02
7677: 9D D6 37     STA  $37D6,X
767A: A9 00        LDA  #$00
767C: 9D 00 37     STA  $3700,X
767F: A9 01        LDA  #$01
7681: 95 22        STA  $22,X
7683: 20 6B 95     JSR  $956B
7686: 4C B4 8E     JMP  $8EB4
7689: 20 1F B1     JSR  $B11F
768C: B5 1C        LDA  $1C,X
768E: C9 24        CMP  #$24
7690: D0 0E        BNE  $76A0
7692: BD F4 37     LDA  $37F4,X
7695: C9 64        CMP  #$64
7697: F0 07        BEQ  $76A0
7699: C9 68        CMP  #$68
769B: F0 03        BEQ  $76A0
769D: 20 6E B2     JSR  $B26E
76A0: A5 4C        LDA  $4C
76A2: D0 10        BNE  $76B4
76A4: A5 17        LDA  $17
76A6: C9 03        CMP  #$03
76A8: D0 0A        BNE  $76B4
76AA: A0 06        LDY  #$06
76AC: A9 00        LDA  #$00
76AE: 99 B8 7A     STA  $7AB8,Y
76B1: 88           DEY  
76B2: 10 FA        BPL  $76AE
76B4: 60           RTS  
76B5: 86 89        STX  $89
76B7: A9 0F        LDA  #$0F
76B9: 95 2A        STA  $2A,X
76BB: A9 01        LDA  #$01
76BD: 95 22        STA  $22,X
76BF: 20 9C 8F     JSR  $8F9C
76C2: 20 AD 93     JSR  $93AD
76C5: A6 89        LDX  $89
76C7: A9 00        LDA  #$00
76C9: 95 2A        STA  $2A,X
76CB: 95 22        STA  $22,X
76CD: DE 0C C6     DEC  $C60C,X
76D0: 60           RTS  
76D1: A9 1B        LDA  #$1B
76D3: 85 40        STA  $40
76D5: A9 04        LDA  #$04
76D7: 85 30        STA  $30
76D9: A5 36        LDA  $36
76DB: F0 0D        BEQ  $76EA
76DD: A9 AD        LDA  #$AD
76DF: 85 2E        STA  $2E
76E1: A9 7A        LDA  #$7A
76E3: 85 2F        STA  $2F
76E5: A5 2A        LDA  $2A
76E7: 4C 1C 8F     JMP  $8F1C
76EA: A9 C5        LDA  #$C5
76EC: 85 2E        STA  $2E
76EE: A9 7A        LDA  #$7A
76F0: 85 2F        STA  $2F
76F2: A5 2B        LDA  $2B
76F4: 20 A0 89     JSR  $89A0
76F7: 60           RTS  
76F8: A5 18        LDA  $18
76FA: 29 01        AND  #$01
76FC: A8           TAY  
76FD: B9 B0 37     LDA  $37B0,Y
7700: 8D 25 D0     STA  $D025
7703: B9 B2 37     LDA  $37B2,Y
7706: 8D 26 D0     STA  $D026
7709: B9 B4 37     LDA  $37B4,Y
770C: 8D 10 D0     STA  $D010
770F: B9 B6 37     LDA  $37B6,Y
7712: 8D 15 D0     STA  $D015
7715: B9 B8 37     LDA  $37B8,Y
7718: 8D 17 D0     STA  $D017
771B: B9 BA 37     LDA  $37BA,Y
771E: 8D 1D D0     STA  $D01D
7721: AD BC 37     LDA  $37BC
7724: 8D 1C D0     STA  $D01C
7727: A2 00        LDX  #$00
7729: B9 C0 37     LDA  $37C0,Y
772C: 9D 27 D0     STA  $D027,X
772F: B9 F0 37     LDA  $37F0,Y
7732: 9D F8 7B     STA  $7BF8,X
7735: 8A           TXA  
7736: 0A           ASL  
7737: AA           TAX  
7738: B9 E0 37     LDA  $37E0,Y
773B: 9D 01 D0     STA  $D001,X
773E: B9 D0 37     LDA  $37D0,Y
7741: 9D 00 D0     STA  $D000,X
7744: 8A           TXA  
7745: 4A           LSR  
7746: AA           TAX  
7747: C8           INY  
7748: C8           INY  
7749: E8           INX  
774A: E0 08        CPX  #$08
774C: D0 DB        BNE  $7729
774E: 60           RTS  
774F: B5 2A        LDA  $2A,X
7751: 4A           LSR  
7752: 18           CLC  
7753: 69 20        ADC  #$20
7755: 9D D4 37     STA  $37D4,X
7758: 9D D8 37     STA  $37D8,X
775B: 18           CLC  
775C: 69 18        ADC  #$18
775E: 9D D6 37     STA  $37D6,X
7761: 9D DA 37     STA  $37DA,X
7764: A5 37        LDA  $37
7766: C9 02        CMP  #$02
7768: D0 09        BNE  $7773
776A: B5 2A        LDA  $2A,X
776C: 4A           LSR  
776D: 18           CLC  
776E: 69 18        ADC  #$18
7770: 8D D0 37     STA  $37D0
7773: 60           RTS  
7774: A5 4B        LDA  $4B
7776: D0 FB        BNE  $7773
7778: A0 00        LDY  #$00
777A: B5 1C        LDA  $1C,X
777C: C9 24        CMP  #$24
777E: F0 41        BEQ  $77C1
7780: 98           TYA  
7781: 85 80        STA  $80
7783: 0A           ASL  
7784: 85 81        STA  $81
7786: 8A           TXA  
7787: 18           CLC  
7788: 65 81        ADC  $81
778A: 85 81        STA  $81
778C: A4 81        LDY  $81
778E: B9 F0 37     LDA  $37F0,Y
7791: C9 1D        CMP  #$1D
7793: 90 25        BCC  $77BA
7795: B5 22        LDA  $22,X
7797: F0 21        BEQ  $77BA
7799: B9 D0 37     LDA  $37D0,Y
779C: C9 10        CMP  #$10
779E: 90 22        BCC  $77C2
77A0: A4 81        LDY  $81
77A2: B9 D0 37     LDA  $37D0,Y
77A5: 38           SEC  
77A6: F5 22        SBC  $22,X
77A8: 08           PHP  
77A9: 99 D0 37     STA  $37D0,Y
77AC: A4 80        LDY  $80
77AE: 28           PLP  
77AF: B0 09        BCS  $77BA
77B1: BD B4 37     LDA  $37B4,X
77B4: 39 C7 1A     AND  $1AC7,Y
77B7: 9D B4 37     STA  $37B4,X
77BA: A4 80        LDY  $80
77BC: C8           INY  
77BD: C0 08        CPY  #$08
77BF: D0 CF        BNE  $7790
77C1: 01 BF        ORA  ($BF,X)
77C3: 60           RTS  
77C4: A4 80        LDY  $80
77C6: BD B4 37     LDA  $37B4,X
77C9: 39 CF 01     AND  $01CF,Y
77CC: BF           ???  
77CD: 1A           ???  
77CE: F0 03        BEQ  $77D3
77D0: 4C C8 8F     JMP  $8FC8
77D3: A4 81        LDY  $81
77D5: A9 00        LDA  #$00
77D7: 99 F0 37     STA  $37F0,Y
77DA: A4 80        LDY  $80
77DC: 4C E2 8F     JMP  $8FE2
77DF: A5 4B        LDA  $4B
77E1: D0 62        BNE  $7845
77E3: BD 00 37     LDA  $3700,X
77E6: D0 5D        BNE  $7845
77E8: A5 37        LDA  $37
77EA: C9 03        CMP  #$03
77EC: D0 45        BNE  $7833
77EE: BD B4 37     LDA  $37B4,X
77F1: 29 20        AND  #$20
77F3: D0 3E        BNE  $7833
77F5: BD DA 37     LDA  $37DA,X
77F8: 18           CLC  
77F9: 69 13        ADC  #$13
77FB: 29 F0        AND  #$F0
77FD: 85 80        STA  $80
77FF: BD FC 37     LDA  $37FC,X
7802: C9 40        CMP  #$40
7804: D0 10        BNE  $7816
7806: BD B4 37     LDA  $37B4,X
7809: 29 40        AND  #$40
780B: D0 09        BNE  $7816
780D: BD DC 37     LDA  $37DC,X
7810: 29 F0        AND  #$F0
7812: C5 80        CMP  $80
7814: F0 17        BEQ  $782D
7816: BD FE 37     LDA  $37FE,X
7819: C9 40        CMP  #$40
781B: D0 16        BNE  $7833
781D: BD B4 37     LDA  $37B4,X
7820: 29 80        AND  #$80
7822: D0 0F        BNE  $7833
7824: BD DE 37     LDA  $37DE,X
7827: 29 F0        AND  #$F0
7829: C5 80        CMP  $80
782B: D0 06        BNE  $7833
782D: B5 34        LDA  $34,X
782F: D0 02        BNE  $7833
7831: F6 34        INC  $34,X
7833: BD 05 37     LDA  $3705,X
7836: F0 0D        BEQ  $7845
7838: BD 03 37     LDA  $3703,X
783B: F0 09        BEQ  $7846
783D: DE 03 37     DEC  $3703,X
7840: A0 00        LDY  #$00
7842: 20 B6 9F     JSR  $9FB6
7845: 60           RTS  
7846: 20 15 A0     JSR  $A015
7849: 8A           TXA  
784A: 49 01        EOR  #$01
784C: A8           TAY  
784D: B9 2A 00     LDA  $002A,Y
7850: 4A           LSR  
7851: 69 10        ADC  #$10
7853: 85 81        STA  $81
7855: B5 1C        LDA  $1C,X
7857: 38           SEC  
7858: E9 2A        SBC  #$2A
785A: 4A           LSR  
785B: 4A           LSR  
785C: 85 80        STA  $80
785E: 4A           LSR  
785F: 4A           LSR  
7860: 65 81        ADC  $81
7862: 85 81        STA  $81
7864: B9 1C 00     LDA  $001C,Y
7867: 38           SEC  
7868: E9 2A        SBC  #$2A
786A: 4A           LSR  
786B: 4A           LSR  
786C: 38           SEC  
786D: E5 80        SBC  $80
786F: 18           CLC  
7870: 69 80        ADC  #$80
7872: C9 7D        CMP  #$7D
7874: B0 04        BCS  $787A
7876: A9 00        LDA  #$00
7878: F0 16        BEQ  $7890
787A: C9 80        CMP  #$80
787C: 90 06        BCC  $7884
787E: 38           SEC  
787F: E9 80        SBC  #$80
7881: 0A           ASL  
7882: D0 03        BNE  $7887
7884: 38           SEC  
7885: E9 80        SBC  #$80
7887: 18           CLC  
7888: 65 81        ADC  $81
788A: C9 92        CMP  #$92
788C: 90 02        BCC  $7890
788E: A9 92        LDA  #$92
7890: 85 80        STA  $80
7892: A9 92        LDA  #$92
7894: 38           SEC  
7895: E5 80        SBC  $80
7897: CF           ???  
7898: 03           ???  
7899: 4A           LSR  
789A: C9 03        CMP  #$03
789C: B0 02        BCS  $78A0
789E: A9 03        LDA  #$03
78A0: 85 80        STA  $80
78A2: 38           SEC  
78A3: FD 05 37     SBC  $3705,X
78A6: 30 0D        BMI  $78B5
78A8: C9 05        CMP  #$05
78AA: 90 14        BCC  $78C0
78AC: BD 05 37     LDA  $3705,X
78AF: 69 05        ADC  #$05
78B1: 85 80        STA  $80
78B3: D0 0B        BNE  $78C0
78B5: C9 FE        CMP  #$FE
78B7: B0 07        BCS  $78C0
78B9: BD 05 37     LDA  $3705,X
78BC: E9 02        SBC  #$02
78BE: 85 80        STA  $80
78C0: A5 80        LDA  $80
78C2: 9D 03 37     STA  $3703,X
78C5: 9D 05 37     STA  $3705,X
78C8: 60           RTS  
78C9: A0 00        LDY  #$00
78CB: 91 10        STA  ($10),Y
78CD: C8           INY  
78CE: D0 FB        BNE  $78CB
78D0: E6 11        INC  $11
78D2: CA           DEX  
78D3: D0 F6        BNE  $78CB
78D5: 60           RTS  
78D6: A0 00        LDY  #$00
78D8: 84 80        STY  $80
78DA: B1 12        LDA  ($12),Y
78DC: 91 10        STA  ($10),Y
78DE: E6 12        INC  $12
78E0: D0 02        BNE  $78E4
78E2: E6 13        INC  $13
78E4: E6 10        INC  $10
78E6: D0 02        BNE  $78EA
78E8: E6 11        INC  $11
78EA: E6 80        INC  $80
78EC: D0 EC        BNE  $78DA
78EE: CA           DEX  
78EF: F0 03        BEQ  $78F4
78F1: 4C FE 90     JMP  $90FE
78F4: 60           RTS  
78F5: A0 00        LDY  #$00
78F7: B1 12        LDA  ($12),Y
78F9: C5 19        CMP  $19
78FB: F0 11        BEQ  $790E
78FD: 91 10        STA  ($10),Y
78FF: E6 10        INC  $10
7901: D0 02        BNE  $7905
7903: E6 11        INC  $11
7905: E6 12        INC  $12
7907: D0 02        BNE  $790B
7909: E6 13        INC  $13
790B: 4C 1B 91     JMP  $911B
790E: 60           RTS  
790F: A0 00        LDY  #$00
7911: B1 12        LDA  ($12),Y
7913: C9 FF        CMP  #$FF
7915: F0 17        BEQ  $792E
7917: B1 12        LDA  ($12),Y
7919: 30 14        BMI  $792F
791B: A0 00        LDY  #$00
791D: 91 10        STA  ($10),Y
791F: E6 10        INC  $10
7921: D0 02        BNE  $7925
7923: E6 11        INC  $11
7925: E6 12        INC  $12
7927: D0 02        BNE  $792B
7929: E6 13        INC  $13
792B: 4C 35 91     JMP  $9135
792E: 60           RTS  
792F: 29 7F        AND  #$7F
7931: AA           TAX  
7932: E6 12        INC  $12
7934: D0 02        BNE  $7938
7936: E6 13        INC  $13
7938: B1 12        LDA  ($12),Y
793A: 91 10        STA  ($10),Y
793C: E6 10        INC  $10
793E: D0 02        BNE  $7942
7940: E6 11        INC  $11
7942: CA           DEX  
7943: D0 F5        BNE  $793A
7945: 4C 49 91     JMP  $9149
7948: A0 00        LDY  #$00
794A: B1 12        LDA  ($12),Y
794C: C9 FF        CMP  #$FF
794E: F0 3B        BEQ  $798B
7950: 85 80        STA  $80
7952: E6 12        INC  $12
7954: D0 02        BNE  $7958
7956: E6 13        INC  $13
7958: B1 12        LDA  ($12),Y
795A: 85 81        STA  $81
795C: E6 12        INC  $12
795E: D0 02        BNE  $7962
7960: E6 13        INC  $13
7962: A2 00        LDX  #$00
7964: B1 12        LDA  ($12),Y
7966: 91 10        STA  ($10),Y
7968: E6 12        INC  $12
796A: D0 02        BNE  $796E
796C: E6 13        INC  $13
796E: E6 10        INC  $10
7970: D0 02        BNE  $7974
7972: E6 11        INC  $11
7974: E8           INX  
7975: E4 81        CPX  $81
7977: D0 EB        BNE  $7964
7979: C6 80        DEC  $80
797B: F0 CB        BEQ  $7948
797D: A5 12        LDA  $12
797F: 38           SEC  
7980: E5 81        SBC  $81
7982: B0 02        BCS  $7986
7984: C6 13        DEC  $13
7986: 85 12        STA  $12
7988: 4C 86 91     JMP  $9186
798B: 60           RTS  
798C: A5 3E        LDA  $3E
798E: 20 F2 91     JSR  $91F2
7991: A9 00        LDA  #$00
7993: 85 10        STA  $10
7995: A9 7C        LDA  #$7C
7997: 85 11        STA  $11
7999: A9 83        LDA  #$83
799B: 8D 02 7D     STA  $7D02
799E: 20 1E 92     JSR  $921E
79A1: 60           RTS  
79A2: A5 48        LDA  $48
79A4: 20 F2 91     JSR  $91F2
79A7: A9 40        LDA  #$40
79A9: 85 10        STA  $10
79AB: A9 7C        LDA  #$7C
79AD: 85 11        STA  $11
79AF: A9 81        LDA  #$81
79B1: 8D 02 7D     STA  $7D02
79B4: 20 1E 92     JSR  $921E
79B7: 60           RTS  
79B8: A5 47        LDA  $47
79BA: 20 F2 91     JSR  $91F2
79BD: A9 80        LDA  #$80
79BF: 85 10        STA  $10
79C1: A9 7C        LDA  #$7C
79C3: 85 11        STA  $11
79C5: A9 00        LDA  #$00
79C7: 8D 02 7D     STA  $7D02
79CA: 20 1E 92     JSR  $921E
79CD: 60           RTS  
79CE: A2 00        LDX  #$00
79D0: 38           SEC  
79D1: E9 0A        SBC  #$0A
79D3: 30 03        BMI  $79D8
79D5: E8           INX  
79D6: 10 F8        BPL  $79D0
79D8: 18           CLC  
79D9: 69 0A        ADC  #$0A
79DB: 85 80        STA  $80
79DD: 8A           TXA  
79DE: 18           CLC  
79DF: 69 1B        ADC  #$1B
79E1: 8D 00 7D     STA  $7D00
79E4: A5 80        LDA  $80
79E6: 18           CLC  
79E7: 69 1B        ADC  #$1B
79E9: 8D 01 7D     STA  $7D01
79EC: A9 FF        LDA  #$FF
79EE: 8D 03 7D     STA  $7D03
79F1: A9 00        LDA  #$00
79F3: 85 12        STA  $12
79F5: A9 7D        LDA  #$7D
79F7: 85 13        STA  $13
79F9: 60           RTS  
79FA: A9 00        LDA  #$00
79FC: A8           TAY  
79FD: 85 80        STA  $80
79FF: 85 82        STA  $82
7A01: A9 00        LDA  #$00
7A03: 85 84        STA  $84
7A05: A9 48        LDA  #$48
7A07: 85 81        STA  $81
7A09: B1 12        LDA  ($12),Y
7A0B: C9 FF        CMP  #$FF
7A0D: F0 49        BEQ  $7A58
7A0F: 84 83        STY  $83
7A11: A0 03        LDY  #$03
7A13: 0A           ASL  
7A14: 26 84        ROL  $84
7A16: 88           DEY  
7A17: D0 FA        BNE  $7A13
7A19: A8           TAY  
7A1A: A5 84        LDA  $84
7A1C: 18           CLC  
7A1D: 65 81        ADC  $81
7A1F: 85 81        STA  $81
7A21: A2 08        LDX  #$08
7A23: 84 84        STY  $84
7A25: B1 80        LDA  ($80),Y
7A27: A4 82        LDY  $82
7A29: 91 10        STA  ($10),Y
7A2B: E6 82        INC  $82
7A2D: E6 82        INC  $82
7A2F: E6 82        INC  $82
7A31: E6 84        INC  $84
7A33: A4 84        LDY  $84
7A35: CA           DEX  
7A36: D0 ED        BNE  $7A25
7A38: E6 83        INC  $83
7A3A: A5 83        LDA  $83
7A3C: 85 82        STA  $82
7A3E: C9 03        CMP  #$03
7A40: 90 12        BCC  $7A54
7A42: 38           SEC  
7A43: E9 03        SBC  #$03
7A45: 85 82        STA  $82
7A47: D0 0B        BNE  $7A54
7A49: A5 10        LDA  $10
7A4B: 18           CLC  
7A4C: 69 40        ADC  #$40
7A4E: 90 02        BCC  $7A52
7A50: E6 11        INC  $11
7A52: 85 10        STA  $10
7A54: A4 83        LDY  $83
7A56: 10 A9        BPL  $7A01
7A58: 60           RTS  
7A59: A0 00        LDY  #$00
7A5B: B1 79        LDA  ($79),Y
7A5D: C9 FF        CMP  #$FF
7A5F: F0 17        BEQ  $7A78
7A61: B1 79        LDA  ($79),Y
7A63: 30 14        BMI  $7A79
7A65: A0 00        LDY  #$00
7A67: 91 7B        STA  ($7B),Y
7A69: E6 7B        INC  $7B
7A6B: D0 02        BNE  $7A6F
7A6D: E6 7C        INC  $7C
7A6F: E6 79        INC  $79
7A71: D0 02        BNE  $7A75
7A73: E6 7A        INC  $7A
7A75: 4C 7F 92     JMP  $927F
7A78: 60           RTS  
7A79: 29 7F        AND  #$7F
7A7B: AA           TAX  
7A7C: E6 79        INC  $79
7A7E: D0 02        BNE  $7A82
7A80: E6 7A        INC  $7A
7A82: B1 79        LDA  ($79),Y
7A84: 91 7B        STA  ($7B),Y
7A86: E6 7B        INC  $7B
7A88: D0 02        BNE  $7A8C
7A8A: E6 7C        INC  $7C
7A8C: CA           DEX  
7A8D: D0 F5        BNE  $7A84
7A8F: 4C 93 92     JMP  $9293
7A92: 48           PHA  
7A93: A9 3C        LDA  #$3C
7A95: 85 6A        STA  $6A
7A97: 68           PLA  
7A98: 85 69        STA  $69
7A9A: A5 69        LDA  $69
7A9C: D0 FC        BNE  $7A9A
7A9E: 60           RTS  
7A9F: 48           PHA  
7AA0: E8           INX  
7AA1: 8A           TXA  
7AA2: A2 03        LDX  #$03
7AA4: DD B8 36     CMP  $36B8,X
7AA7: F0 03        BEQ  $7AAC
7AA9: CA           DEX  
7AAA: 10 F8        BPL  $7AA4
7AAC: A9 00        LDA  #$00
7AAE: 18           CLC  
7AAF: 69 28        ADC  #$28
7AB1: CA           DEX  
7AB2: 10 FB        BPL  $7AAF
7AB4: AA           TAX  
7AB5: 68           PLA  
7AB6: 9D 06 78     STA  $7806,X
7AB9: 60           RTS  
7ABA: A5 3E        LDA  $3E
7ABC: 85 70        STA  $70
7ABE: 20 12 93     JSR  $9312
7AC1: A0 02        LDY  #$02
7AC3: 20 71 93     JSR  $9371
7AC6: A0 4B        LDY  #$4B
7AC8: D0 1E        BNE  $7AE8
7ACA: A5 3E        LDA  $3E
7ACC: 85 70        STA  $70
7ACE: 20 12 93     JSR  $9312
7AD1: A0 86        LDY  #$86
7AD3: D0 13        BNE  $7AE8
7AD5: A5 3E        LDA  $3E
7AD7: CF           ???  
7AD8: 03           ???  
7AD9: 4A           LSR  
7ADA: 38           SEC  
7ADB: E5 3E        SBC  $3E
7ADD: 49 FF        EOR  #$FF
7ADF: 69 09        ADC  #$09
7AE1: 85 70        STA  $70
7AE3: 20 12 93     JSR  $9312
7AE6: A0 B3        LDY  #$B3
7AE8: 20 47 93     JSR  $9347
7AEB: 4C 8B 93     JMP  $938B
7AEE: A2 04        LDX  #$04
7AF0: A9 00        LDA  #$00
7AF2: 95 71        STA  $71,X
7AF4: CA           DEX  
7AF5: 10 FB        BPL  $7AF2
7AF7: A5 2A        LDA  $2A
7AF9: 85 75        STA  $75
7AFB: A4 2A        LDY  $2A
7AFD: 20 47 93     JSR  $9347
7B00: A6 70        LDX  $70
7B02: E0 16        CPX  #$16
7B04: B0 02        BCS  $7B08
7B06: A2 16        LDX  #$16
7B08: E0 4E        CPX  #$4E
7B0A: 90 02        BCC  $7B0E
7B0C: A2 4D        LDX  #$4D
7B0E: 86 70        STX  $70
7B10: BC 2C 18     LDY  $182C,X
7B13: 20 47 93     JSR  $9347
7B16: A9 5A        LDA  #$5A
7B18: 38           SEC  
7B19: E5 70        SBC  $70
7B1B: AA           TAX  
7B1C: BC 2C 18     LDY  $182C,X
7B1F: 20 47 93     JSR  $9347
7B22: 60           RTS  
7B23: A2 04        LDX  #$04
7B25: B5 71        LDA  $71,X
7B27: 95 76        STA  $76,X
7B29: CA           DEX  
7B2A: 10 F9        BPL  $7B25
7B2C: 98           TYA  
7B2D: C9 00        CMP  #$00
7B2F: D0 01        BNE  $7B32
7B31: C8           INY  
7B32: 98           TYA  
7B33: C9 01        CMP  #$01
7B35: D0 01        BNE  $7B38
7B37: 60           RTS  
7B38: 88           DEY  
7B39: 18           CLC  
7B3A: 08           PHP  
7B3B: A2 04        LDX  #$04
7B3D: B5 71        LDA  $71,X
7B3F: 28           PLP  
7B40: 75 76        ADC  $76,X
7B42: 95 71        STA  $71,X
7B44: 08           PHP  
7B45: CA           DEX  
7B46: 10 F5        BPL  $7B3D
7B48: 28           PLP  
7B49: 88           DEY  
7B4A: D0 ED        BNE  $7B39
7B4C: 60           RTS  
7B4D: 98           TYA  
7B4E: C9 01        CMP  #$01
7B50: B0 01        BCS  $7B53
7B52: 60           RTS  
7B53: A2 00        LDX  #$00
7B55: 18           CLC  
7B56: 76 71        ROR  $71,X
7B58: 08           PHP  
7B59: E8           INX  
7B5A: E0 05        CPX  #$05
7B5C: B0 04        BCS  $7B62
7B5E: 28           PLP  
7B5F: 4C 7A 93     JMP  $937A
7B62: 28           PLP  
7B63: 88           DEY  
7B64: D0 ED        BNE  $7B53
7B66: 60           RTS  
7B67: A2 01        LDX  #$01
7B69: B5 71        LDA  $71,X
7B6B: 95 76        STA  $76,X
7B6D: CA           DEX  
7B6E: 10 F9        BPL  $7B69
7B70: E8           INX  
7B71: A5 77        LDA  $77
7B73: C9 64        CMP  #$64
7B75: 90 09        BCC  $7B80
7B77: 38           SEC  
7B78: E9 64        SBC  #$64
7B7A: 85 77        STA  $77
7B7C: E8           INX  
7B7D: 4C 95 93     JMP  $9395
7B80: C6 76        DEC  $76
7B82: 10 F3        BPL  $7B77
7B84: 86 42        STX  $42
7B86: 85 41        STA  $41
7B88: 60           RTS  
7B89: B5 22        LDA  $22,X
7B8B: F0 4B        BEQ  $7BD8
7B8D: B5 1C        LDA  $1C,X
7B8F: C9 24        CMP  #$24
7B91: F0 45        BEQ  $7BD8
7B93: B5 20        LDA  $20,X
7B95: D5 1A        CMP  $1A,X
7B97: D0 0F        BNE  $7BA8
7B99: B5 2A        LDA  $2A,X
7B9B: D0 05        BNE  $7BA2
7B9D: 95 22        STA  $22,X
7B9F: 4C AD 93     JMP  $93AD
7BA2: 20 12 95     JSR  $9512
7BA5: 4C D4 93     JMP  $93D4
7BA8: 38           SEC  
7BA9: F5 22        SBC  $22,X
7BAB: 95 20        STA  $20,X
7BAD: 4C FC 93     JMP  $93FC
7BB0: E0 00        CPX  #$00
7BB2: D0 25        BNE  $7BD9
7BB4: A9 01        LDA  #$01
7BB6: 85 5D        STA  $5D
7BB8: A0 27        LDY  #$27
7BBA: A6 1C        LDX  $1C
7BBC: BD 00 E2     LDA  $E200,X
7BBF: 99 08 7A     STA  $7A08,Y
7BC2: BD 00 E3     LDA  $E300,X
7BC5: 99 30 7A     STA  $7A30,Y
7BC8: BD 00 E4     LDA  $E400,X
7BCB: 99 58 7A     STA  $7A58,Y
7BCE: BD 00 E5     LDA  $E500,X
7BD1: 99 80 7A     STA  $7A80,Y
7BD4: CA           DEX  
7BD5: 88           DEY  
7BD6: 10 E4        BPL  $7BBC
7BD8: 60           RTS  
7BD9: A6 1D        LDX  $1D
7BDB: A0 27        LDY  #$27
7BDD: E0 24        CPX  #$24
7BDF: D0 02        BNE  $7BE3
7BE1: 86 1B        STX  $1B
7BE3: BD 00 E2     LDA  $E200,X
7BE6: 99 48 7B     STA  $7B48,Y
7BE9: BD 00 E3     LDA  $E300,X
7BEC: 99 70 7B     STA  $7B70,Y
7BEF: BD 00 E4     LDA  $E400,X
7BF2: 99 98 7B     STA  $7B98,Y
7BF5: BD 00 E5     LDA  $E500,X
7BF8: 99 C0 7B     STA  $7BC0,Y
7BFB: CA           DEX  
7BFC: 88           DEY  
7BFD: 10 E4        BPL  $7BE3
7BFF: 60           RTS  
7C00: A5 36        LDA  $36
7C02: F0 FB        BEQ  $7BFF
7C04: A5 5E        LDA  $5E
7C06: F0 F7        BEQ  $7BFF
7C08: A9 00        LDA  #$00
7C0A: 85 5E        STA  $5E
7C0C: A5 1E        LDA  $1E
7C0E: C9 01        CMP  #$01
7C10: D0 07        BNE  $7C19
7C12: A9 07        LDA  #$07
7C14: 85 1E        STA  $1E
7C16: 4C 44 94     JMP  $9444
7C19: C6 1E        DEC  $1E
7C1B: C6 1E        DEC  $1E
7C1D: 4C 7B 94     JMP  $947B
7C20: A2 01        LDX  #$01
7C22: AD F0 78     LDA  $78F0
7C25: 85 80        STA  $80
7C27: AD 18 79     LDA  $7918
7C2A: 85 81        STA  $81
7C2C: AD 40 79     LDA  $7940
7C2F: 85 82        STA  $82
7C31: BD F0 78     LDA  $78F0,X
7C34: 9D EF 78     STA  $78EF,X
7C37: BD 18 79     LDA  $7918,X
7C3A: 9D 17 79     STA  $7917,X
7C3D: BD 40 79     LDA  $7940,X
7C40: 9D 3F 79     STA  $793F,X
7C43: E8           INX  
7C44: E0 28        CPX  #$28
7C46: D0 E9        BNE  $7C31
7C48: A5 80        LDA  $80
7C4A: 8D 17 79     STA  $7917
7C4D: A5 81        LDA  $81
7C4F: 8D 3F 79     STA  $793F
7C52: A5 82        LDA  $82
7C54: 8D 67 79     STA  $7967
7C57: 60           RTS  
7C58: 20 41 B5     JSR  $B541
7C5B: A5 36        LDA  $36
7C5D: D0 F8        BNE  $7C57
7C5F: A5 5D        LDA  $5D
7C61: F0 F4        BEQ  $7C57
7C63: A9 00        LDA  #$00
7C65: 85 5D        STA  $5D
7C67: A5 37        LDA  $37
7C69: C9 02        CMP  #$02
7C6B: F0 50        BEQ  $7CBD
7C6D: C9 05        CMP  #$05
7C6F: F0 4C        BEQ  $7CBD
7C71: A5 1F        LDA  $1F
7C73: D0 07        BNE  $7C7C
7C75: A9 07        LDA  #$07
7C77: 85 1F        STA  $1F
7C79: 4C A5 94     JMP  $94A5
7C7C: C6 1F        DEC  $1F
7C7E: 4C E0 94     JMP  $94E0
7C81: A2 01        LDX  #$01
7C83: AD 68 79     LDA  $7968
7C86: 85 82        STA  $82
7C88: AD 90 79     LDA  $7990
7C8B: 85 80        STA  $80
7C8D: AD B8 79     LDA  $79B8
7C90: 85 81        STA  $81
7C92: BD 68 79     LDA  $7968,X
7C95: 9D 67 79     STA  $7967,X
7C98: BD 90 79     LDA  $7990,X
7C9B: 9D 8F 79     STA  $798F,X
7C9E: BD B8 79     LDA  $79B8,X
7CA1: 9D B7 79     STA  $79B7,X
7CA4: E8           INX  
7CA5: E0 28        CPX  #$28
7CA7: D0 E9        BNE  $7C92
7CA9: A5 82        LDA  $82
7CAB: 8D 8F 79     STA  $798F
7CAE: A5 80        LDA  $80
7CB0: 8D B7 79     STA  $79B7
7CB3: A5 81        LDA  $81
7CB5: 8D DF 79     STA  $79DF
7CB8: A9 01        LDA  #$01
7CBA: 85 5E        STA  $5E
7CBC: 60           RTS  
7CBD: A5 1F        LDA  $1F
7CBF: C9 01        CMP  #$01
7CC1: D0 07        BNE  $7CCA
7CC3: A9 07        LDA  #$07
7CC5: 85 1F        STA  $1F
7CC7: 4C F6 94     JMP  $94F6
7CCA: 38           SEC  
7CCB: E9 02        SBC  #$02
7CCD: 85 1F        STA  $1F
7CCF: 4C 11 95     JMP  $9511
7CD2: A2 01        LDX  #$01
7CD4: AD E0 79     LDA  $79E0
7CD7: 85 82        STA  $82
7CD9: BD E0 79     LDA  $79E0,X
7CDC: 9D DF 79     STA  $79DF,X
7CDF: E8           INX  
7CE0: E0 28        CPX  #$28
7CE2: D0 F5        BNE  $7CD9
7CE4: A5 82        LDA  $82
7CE6: 8D 07 7A     STA  $7A07
7CE9: A9 01        LDA  #$01
7CEB: 85 5E        STA  $5E
7CED: 60           RTS  
7CEE: 38           SEC  
7CEF: E9 38        SBC  #$38
7CF1: B0 02        BCS  $7CF5
7CF3: A9 00        LDA  #$00
7CF5: CF           ???  
7CF6: 05 4A        ORA  $4A
7CF8: 18           CLC  
7CF9: 69 01        ADC  #$01
7CFB: A8           TAY  
7CFC: B9 DF 17     LDA  $17DF,Y
7CFF: 95 22        STA  $22,X
7D01: B5 20        LDA  $20,X
7D03: 09 08        ORA  #$08
7D05: 38           SEC  
7D06: F5 22        SBC  $22,X
7D08: 10 FB        BPL  $7D05
7D0A: 18           CLC  
7D0B: 75 22        ADC  $22,X
7D0D: 95 1A        STA  $1A,X
7D0F: A5 37        LDA  $37
7D11: C9 02        CMP  #$02
7D13: D0 09        BNE  $7D1E
7D15: E6 1C        INC  $1C
7D17: D0 02        BNE  $7D1B
7D19: E6 1D        INC  $1D
7D1B: 4C 46 95     JMP  $9546
7D1E: F6 1C        INC  $1C,X
7D20: B5 20        LDA  $20,X
7D22: 09 08        ORA  #$08
7D24: 38           SEC  
7D25: F5 22        SBC  $22,X
7D27: 29 07        AND  #$07
7D29: 95 20        STA  $20,X
7D2B: 60           RTS  
7D2C: B5 34        LDA  $34,X
7D2E: F0 14        BEQ  $7D44
7D30: A9 19        LDA  #$19
7D32: 9D F4 37     STA  $37F4,X
7D35: A9 1A        LDA  #$1A
7D37: 9D F6 37     STA  $37F6,X
7D3A: A9 1B        LDA  #$1B
7D3C: 9D F8 37     STA  $37F8,X
7D3F: A9 1C        LDA  #$1C
7D41: 9D FA 37     STA  $37FA,X
7D44: 60           RTS  
7D45: A5 4B        LDA  $4B
7D47: D0 FB        BNE  $7D44
7D49: B5 1C        LDA  $1C,X
7D4B: C9 24        CMP  #$24
7D4D: F0 1A        BEQ  $7D69
7D4F: 20 77 8F     JSR  $8F77
7D52: A5 34        LDA  $34
7D54: D0 13        BNE  $7D69
7D56: 20 CA 99     JSR  $99CA
7D59: BD BA 37     LDA  $37BA,X
7D5C: 29 C3        AND  #$C3
7D5E: 9D BA 37     STA  $37BA,X
7D61: BD BC 37     LDA  $37BC,X
7D64: 09 3C        ORA  #$3C
7D66: 9D BC 37     STA  $37BC,X
7D69: B5 24        LDA  $24,X
7D6B: C9 0B        CMP  #$0B
7D6D: D0 0C        BNE  $7D7B
7D6F: A9 00        LDA  #$00
7D71: 95 24        STA  $24,X
7D73: A9 00        LDA  #$00
7D75: 20 AA B4     JSR  $B4AA
7D78: 4C AC 95     JMP  $95AC
7D7B: C9 06        CMP  #$06
7D7D: D0 05        BNE  $7D84
7D7F: A9 00        LDA  #$00
7D81: 20 AA B4     JSR  $B4AA
7D84: F6 24        INC  $24,X
7D86: B4 24        LDY  $24,X
7D88: A5 37        LDA  $37
7D8A: C9 02        CMP  #$02
7D8C: D0 1C        BNE  $7DAA
7D8E: AD E4 37     LDA  $37E4
7D91: 38           SEC  
7D92: E9 15        SBC  #$15
7D94: 8D E0 37     STA  $37E0
7D97: A9 4A        LDA  #$4A
7D99: 8D F0 37     STA  $37F0
7D9C: A9 45        LDA  #$45
7D9E: 9D F4 37     STA  $37F4,X
7DA1: B9 7D 18     LDA  $187D,Y
7DA4: 9D F6 37     STA  $37F6,X
7DA7: 4C DC 95     JMP  $95DC
7DAA: B9 89 18     LDA  $1889,Y
7DAD: 9D F4 37     STA  $37F4,X
7DB0: B9 95 18     LDA  $1895,Y
7DB3: 9D F6 37     STA  $37F6,X
7DB6: B9 A1 18     LDA  $18A1,Y
7DB9: 9D F8 37     STA  $37F8,X
7DBC: B9 AD 18     LDA  $18AD,Y
7DBF: 9D FA 37     STA  $37FA,X
7DC2: A5 4C        LDA  $4C
7DC4: F0 08        BEQ  $7DCE
7DC6: A4 4E        LDY  $4E
7DC8: B9 9F 1B     LDA  $1B9F,Y
7DCB: 8D C6 37     STA  $37C6
7DCE: 60           RTS  
7DCF: A9 DA        LDA  #$DA
7DD1: 85 3A        STA  $3A
7DD3: A9 87        LDA  #$87
7DD5: 85 3B        STA  $3B
7DD7: A9 7F        LDA  #$7F
7DD9: 8D 0E C6     STA  $C60E
7DDC: 8D 0F C6     STA  $C60F
7DDF: A9 01        LDA  #$01
7DE1: 8D 00 37     STA  $3700
7DE4: 8D 01 37     STA  $3701
7DE7: 20 19 A3     JSR  $A319
7DEA: A9 35        LDA  #$35
7DEC: 85 1C        STA  $1C
7DEE: 85 1D        STA  $1D
7DF0: A9 00        LDA  #$00
7DF2: 85 25        STA  $25
7DF4: 85 29        STA  $29
7DF6: 85 2B        STA  $2B
7DF8: 85 23        STA  $23
7DFA: 85 35        STA  $35
7DFC: 85 1A        STA  $1A
7DFE: 85 1B        STA  $1B
7E00: 85 5C        STA  $5C
7E02: 85 3E        STA  $3E
7E04: 85 3F        STA  $3F
7E06: 85 6D        STA  $6D
7E08: 85 6E        STA  $6E
7E0A: A9 07        LDA  #$07
7E0C: 85 21        STA  $21
7E0E: 85 1F        STA  $1F
7E10: 85 1E        STA  $1E
7E12: 20 B6 97     JSR  $97B6
7E15: A9 C2        LDA  #$C2
7E17: 85 12        STA  $12
7E19: A9 18        LDA  #$18
7E1B: 85 13        STA  $13
7E1D: A9 A8        LDA  #$A8
7E1F: 85 10        STA  $10
7E21: A9 7A        LDA  #$7A
7E23: 85 11        STA  $11
7E25: 20 33 91     JSR  $9133
7E28: A9 CF        LDA  #$CF
7E2A: 01 BF        ORA  ($BF,X)
7E2C: 85 12        STA  $12
7E2E: A9 18        LDA  #$18
7E30: 85 13        STA  $13
7E32: A9 A8        LDA  #$A8
7E34: 85 10        STA  $10
7E36: A9 DA        LDA  #$DA
7E38: 85 11        STA  $11
7E3A: 20 33 91     JSR  $9133
7E3D: A9 1C        LDA  #$1C
7E3F: 85 12        STA  $12
7E41: A9 19        LDA  #$19
7E43: 85 13        STA  $13
7E45: A9 00        LDA  #$00
7E47: 85 10        STA  $10
7E49: A9 E3        LDA  #$E3
7E4B: 85 11        STA  $11
7E4D: 20 6C 91     JSR  $916C
7E50: 20 33 91     JSR  $9133
7E53: A9 C5        LDA  #$C5
7E55: 85 12        STA  $12
7E57: A9 18        LDA  #$18
7E59: 85 13        STA  $13
7E5B: A9 E0        LDA  #$E0
7E5D: 85 10        STA  $10
7E5F: A9 79        LDA  #$79
7E61: 85 11        STA  $11
7E63: 20 33 91     JSR  $9133
7E66: A9 C8        LDA  #$C8
7E68: 85 12        STA  $12
7E6A: A9 18        LDA  #$18
7E6C: 85 13        STA  $13
7E6E: A9 D0        LDA  #$D0
7E70: 85 10        STA  $10
7E72: A9 7A        LDA  #$7A
7E74: 85 11        STA  $11
7E76: 20 33 91     JSR  $9133
7E79: A9 2F        LDA  #$2F
7E7B: 85 12        STA  $12
7E7D: A9 19        LDA  #$19
7E7F: 85 13        STA  $13
7E81: A9 E0        LDA  #$E0
7E83: 85 10        STA  $10
7E85: A9 D9        LDA  #$D9
7E87: 85 11        STA  $11
7E89: 20 33 91     JSR  $9133
7E8C: A9 34        LDA  #$34
7E8E: 85 12        STA  $12
7E90: A9 19        LDA  #$19
7E92: 85 13        STA  $13
7E94: A9 D0        LDA  #$D0
7E96: 85 10        STA  $10
7E98: A9 DA        LDA  #$DA
7E9A: 85 11        STA  $11
7E9C: 20 33 91     JSR  $9133
7E9F: A9 46        LDA  #$46
7EA1: 8D 14 E3     STA  $E314
7EA4: A9 47        LDA  #$47
7EA6: 8D 14 E4     STA  $E414
7EA9: A9 45        LDA  #$45
7EAB: 8D 15 E4     STA  $E415
7EAE: A9 44        LDA  #$44
7EB0: 8D 15 E5     STA  $E515
7EB3: A2 01        LDX  #$01
7EB5: 20 6B 95     JSR  $956B
7EB8: A2 00        LDX  #$00
7EBA: 20 6B 95     JSR  $956B
7EBD: A9 62        LDA  #$62
7EBF: 8D F4 37     STA  $37F4
7EC2: 8D F5 37     STA  $37F5
7EC5: A9 63        LDA  #$63
7EC7: 8D F8 37     STA  $37F8
7ECA: 8D F9 37     STA  $37F9
7ECD: A9 00        LDA  #$00
7ECF: 8D F6 37     STA  $37F6
7ED2: 8D F7 37     STA  $37F7
7ED5: 8D FA 37     STA  $37FA
7ED8: 8D FB 37     STA  $37FB
7EDB: 85 16        STA  $16
7EDD: 85 17        STA  $17
7EDF: 20 94 98     JSR  $9894
7EE2: 20 30 A1     JSR  $A130
7EE5: A9 07        LDA  #$07
7EE7: 20 AA B4     JSR  $B4AA
7EEA: A5 37        LDA  $37
7EEC: F0 03        BEQ  $7EF1
7EEE: 4C 18 97     JMP  $9718
7EF1: 4C 79 97     JMP  $9779
7EF4: A9 F2        LDA  #$F2
7EF6: 85 12        STA  $12
7EF8: A9 18        LDA  #$18
7EFA: 85 13        STA  $13
7EFC: A9 00        LDA  #$00
7EFE: 85 10        STA  $10
7F00: A9 E2        LDA  #$E2
7F02: 85 11        STA  $11
7F04: 20 33 91     JSR  $9133
7F07: A9 55        LDA  #$55
7F09: 85 12        STA  $12
7F0B: A9 19        LDA  #$19
7F0D: 85 13        STA  $13
7F0F: A9 96        LDA  #$96
7F11: 85 10        STA  $10
7F13: A9 79        LDA  #$79
7F15: 85 11        STA  $11
7F17: 20 33 91     JSR  $9133
7F1A: A9 38        LDA  #$38
7F1C: 85 38        STA  $38
7F1E: A9 A0        LDA  #$A0
7F20: 85 39        STA  $39
7F22: A2 00        LDX  #$00
7F24: 20 D4 93     JSR  $93D4
7F27: 20 FD 93     JSR  $93FD
7F2A: 20 03 98     JSR  $9803
7F2D: 20 B2 BB     JSR  $BBB2
7F30: A2 01        LDX  #$01
7F32: A9 40        LDA  #$40
7F34: 9D FC 37     STA  $37FC,X
7F37: 9D B8 37     STA  $37B8,X
7F3A: 9D B4 37     STA  $37B4,X
7F3D: A9 01        LDA  #$01
7F3F: 9D CC 37     STA  $37CC,X
7F42: A9 20        LDA  #$20
7F44: 9D DC 37     STA  $37DC,X
7F47: A9 D0        LDA  #$D0
7F49: 8D ED 37     STA  $37ED
7F4C: A9 90        LDA  #$90
7F4E: 8D EC 37     STA  $37EC
7F51: CA           DEX  
7F52: 10 DE        BPL  $7F32
7F54: 60           RTS  
7F55: A9 CD        LDA  #$CD
7F57: 85 12        STA  $12
7F59: A9 18        LDA  #$18
7F5B: 85 13        STA  $13
7F5D: A9 00        LDA  #$00
7F5F: 85 10        STA  $10
7F61: A9 E2        LDA  #$E2
7F63: 85 11        STA  $11
7F65: 20 33 91     JSR  $9133
7F68: A9 3B        LDA  #$3B
7F6A: 85 12        STA  $12
7F6C: A9 19        LDA  #$19
7F6E: 85 13        STA  $13
7F70: A9 90        LDA  #$90
7F72: 85 10        STA  $10
7F74: A9 79        LDA  #$79
7F76: 85 11        STA  $11
7F78: 20 33 91     JSR  $9133
7F7B: A9 AC        LDA  #$AC
7F7D: 85 38        STA  $38
7F7F: A9 9F        LDA  #$9F
7F81: 85 39        STA  $39
7F83: A2 00        LDX  #$00
7F85: 20 D4 93     JSR  $93D4
7F88: 20 FD 93     JSR  $93FD
7F8B: 20 03 98     JSR  $9803
7F8E: 20 B2 BB     JSR  $BBB2
7F91: 60           RTS  
7F92: A9 BC        LDA  #$BC
7F94: 85 12        STA  $12
7F96: A9 18        LDA  #$18
7F98: 85 13        STA  $13
7F9A: A9 68        LDA  #$68
7F9C: 85 10        STA  $10
7F9E: A9 79        LDA  #$79
7FA0: 85 11        STA  $11
7FA2: 20 33 91     JSR  $9133
7FA5: A9 B9        LDA  #$B9
7FA7: 85 12        STA  $12
7FA9: A9 18        LDA  #$18
7FAB: 85 13        STA  $13
7FAD: A9 68        LDA  #$68
7FAF: 85 10        STA  $10
7FB1: A9 D9        LDA  #$D9
7FB3: 85 11        STA  $11
7FB5: 20 33 91     JSR  $9133
7FB8: A9 75        LDA  #$75
7FBA: 85 12        STA  $12
7FBC: A9 19        LDA  #$19
7FBE: 85 13        STA  $13
7FC0: A9 F0        LDA  #$F0
7FC2: 85 10        STA  $10
7FC4: A9 78        LDA  #$78
7FC6: 85 11        STA  $11
7FC8: 20 6C 91     JSR  $916C
7FCB: A9 9A        LDA  #$9A
7FCD: 85 12        STA  $12
7FCF: A9 19        LDA  #$19
7FD1: 85 13        STA  $13
7FD3: A9 F0        LDA  #$F0
7FD5: 85 10        STA  $10
7FD7: A9 D8        LDA  #$D8
7FD9: 85 11        STA  $11
7FDB: 20 6C 91     JSR  $916C
7FDE: 60           RTS  
7FDF: 86 80        STX  $80
7FE1: A0 00        LDY  #$00
7FE3: 84 81        STY  $81
7FE5: A6 4E        LDX  $4E
7FE7: BD 80 36     LDA  $3680,X
7FEA: D0 0D        BNE  $7FF9
7FEC: A9 19        LDA  #$19
7FEE: 85 12        STA  $12
7FF0: A9 21        LDA  #$21
7FF2: 85 13        STA  $13
7FF4: E6 81        INC  $81
7FF6: 4C 25 98     JMP  $9825
7FF9: A9 10        LDA  #$10
7FFB: 85 12        STA  $12
7FFD: A9 21        LDA  #$21
7FFF: 85 13        STA  $13
8001: A9 6C        LDA  #$6C
8003: 85 10        STA  $10
8005: A9 7A        LDA  #$7A
8007: 85 11        STA  $11
8009: 20 33 91     JSR  $9133
800C: A9 10        LDA  #$10
800E: 85 12        STA  $12
8010: A9 21        LDA  #$21
8012: 85 13        STA  $13
8014: A9 AC        LDA  #$AC
8016: 85 10        STA  $10
8018: A9 7B        LDA  #$7B
801A: 85 11        STA  $11
801C: 20 33 91     JSR  $9133
801F: A5 4E        LDA  $4E
8021: 18           CLC  
8022: 69 1B        ADC  #$1B
8024: 8D B3 7B     STA  $7BB3
8027: A4 81        LDY  $81
8029: C0 00        CPY  #$00
802B: D0 06        BNE  $8033
802D: AA           TAX  
802E: E8           INX  
802F: 8A           TXA  
8030: 8D 73 7A     STA  $7A73
8033: A0 07        LDY  #$07
8035: A9 00        LDA  #$00
8037: 99 AC DB     STA  $DBAC,Y
803A: 99 6C DA     STA  $DA6C,Y
803D: 88           DEY  
803E: 10 F7        BPL  $8037
8040: A6 80        LDX  $80
8042: 60           RTS  
8043: 86 80        STX  $80
8045: AE 02 37     LDX  $3702
8048: A9 D8        LDA  #$D8
804A: 85 11        STA  $11
804C: A9 39        LDA  #$39
804E: CA           DEX  
804F: F0 06        BEQ  $8057
8051: 18           CLC  
8052: 69 28        ADC  #$28
8054: 4C 72 98     JMP  $9872
8057: 85 10        STA  $10
8059: AE 02 37     LDX  $3702
805C: CA           DEX  
805D: BD 16 C6     LDA  $C616,X
8060: C9 03        CMP  #$03
8062: D0 03        BNE  $8067
8064: 20 B5 98     JSR  $98B5
8067: A8           TAY  
8068: 88           DEY  
8069: A9 02        LDA  #$02
806B: 91 10        STA  ($10),Y
806D: A6 80        LDX  $80
806F: 60           RTS  
8070: 8A           TXA  
8071: 48           PHA  
8072: A9 78        LDA  #$78
8074: 85 7C        STA  $7C
8076: A9 67        LDA  #$67
8078: 85 7B        STA  $7B
807A: A0 0D        LDY  #$0D
807C: A9 00        LDA  #$00
807E: 91 7B        STA  ($7B),Y
8080: 88           DEY  
8081: 10 FB        BPL  $807E
8083: A5 7B        LDA  $7B
8085: 18           CLC  
8086: 69 28        ADC  #$28
8088: 85 7B        STA  $7B
808A: C9 DF        CMP  #$DF
808C: D0 EC        BNE  $807A
808E: 68           PLA  
808F: AA           TAX  
8090: 60           RTS  
8091: 85 81        STA  $81
8093: A5 10        LDA  $10
8095: 85 82        STA  $82
8097: A5 11        LDA  $11
8099: 85 83        STA  $83
809B: 20 94 98     JSR  $9894
809E: A9 10        LDA  #$10
80A0: 85 12        STA  $12
80A2: A9 21        LDA  #$21
80A4: 85 13        STA  $13
80A6: A9 92        LDA  #$92
80A8: 85 10        STA  $10
80AA: A9 78        LDA  #$78
80AC: 85 11        STA  $11
80AE: 20 33 91     JSR  $9133
80B1: A9 BB        LDA  #$BB
80B3: 85 12        STA  $12
80B5: A9 1C        LDA  #$1C
80B7: 85 13        STA  $13
80B9: A9 B9        LDA  #$B9
80BB: 85 10        STA  $10
80BD: A9 78        LDA  #$78
80BF: 85 11        STA  $11
80C1: 20 33 91     JSR  $9133
80C4: 20 F6 B4     JSR  $B4F6
80C7: A4 4E        LDY  $4E
80C9: B9 9F 1B     LDA  $1B9F,Y
80CC: 20 18 BB     JSR  $BB18
80CF: AD 02 37     LDA  $3702
80D2: 18           CLC  
80D3: 69 1B        ADC  #$1B
80D5: 8D 9A 78     STA  $789A
80D8: A5 62        LDA  $62
80DA: F0 05        BEQ  $80E1
80DC: E6 61        INC  $61
80DE: 4C 14 99     JMP  $9914
80E1: A6 6F        LDX  $6F
80E3: E8           INX  
80E4: 86 62        STX  $62
80E6: A6 4E        LDX  $4E
80E8: A9 01        LDA  #$01
80EA: 9D 08 37     STA  $3708,X
80ED: 20 56 B9     JSR  $B956
80F0: A5 82        LDA  $82
80F2: 85 10        STA  $10
80F4: A5 83        LDA  $83
80F6: 85 11        STA  $11
80F8: A5 81        LDA  $81
80FA: 85 6D        STA  $6D
80FC: 60           RTS  
80FD: A9 67        LDA  #$67
80FF: 85 7B        STA  $7B
8101: A9 D8        LDA  #$D8
8103: 85 7C        STA  $7C
8105: A2 02        LDX  #$02
8107: A5 89        LDA  $89
8109: A0 07        LDY  #$07
810B: 91 7B        STA  ($7B),Y
810D: 88           DEY  
810E: 10 FB        BPL  $810B
8110: A5 7B        LDA  $7B
8112: 18           CLC  
8113: 69 28        ADC  #$28
8115: 85 7B        STA  $7B
8117: CA           DEX  
8118: 10 ED        BPL  $8107
811A: 60           RTS  
811B: A9 77        LDA  #$77
811D: 85 79        STA  $79
811F: A9 1B        LDA  #$1B
8121: 85 7A        STA  $7A
8123: A9 67        LDA  #$67
8125: 85 7B        STA  $7B
8127: A9 78        LDA  #$78
8129: 85 7C        STA  $7C
812B: 20 7D 92     JSR  $927D
812E: A9 84        LDA  #$84
8130: 85 79        STA  $79
8132: A9 1B        LDA  #$1B
8134: 85 7A        STA  $7A
8136: A9 8F        LDA  #$8F
8138: 85 7B        STA  $7B
813A: A9 78        LDA  #$78
813C: 85 7C        STA  $7C
813E: 20 7D 92     JSR  $927D
8141: A9 91        LDA  #$91
8143: 85 79        STA  $79
8145: A9 1B        LDA  #$1B
8147: 85 7A        STA  $7A
8149: A9 B7        LDA  #$B7
814B: 85 7B        STA  $7B
814D: A9 78        LDA  #$78
814F: 85 7C        STA  $7C
8151: 20 7D 92     JSR  $927D
8154: A9 01        LDA  #$01
8156: 85 89        STA  $89
8158: 20 21 99     JSR  $9921
815B: A9 78        LDA  #$78
815D: 85 7C        STA  $7C
815F: A9 48        LDA  #$48
8161: 18           CLC  
8162: A6 4D        LDX  $4D
8164: F0 3F        BEQ  $81A5
8166: CA           DEX  
8167: 69 28        ADC  #$28
8169: CA           DEX  
816A: 10 FB        BPL  $8167
816C: 85 7B        STA  $7B
816E: A5 4E        LDA  $4E
8170: 0A           ASL  
8171: 85 74        STA  $74
8173: A4 4D        LDY  $4D
8175: 88           DEY  
8176: 98           TYA  
8177: CF           ???  
8178: 03           ???  
8179: 0A           ASL  
817A: 65 74        ADC  $74
817C: AA           TAX  
817D: BD 84 36     LDA  $3684,X
8180: 85 79        STA  $79
8182: BD 85 36     LDA  $3685,X
8185: 85 7A        STA  $7A
8187: A9 00        LDA  #$00
8189: 85 74        STA  $74
818B: 86 70        STX  $70
818D: 84 71        STY  $71
818F: 20 DC AB     JSR  $ABDC
8192: A4 71        LDY  $71
8194: A6 70        LDX  $70
8196: 8A           TXA  
8197: 38           SEC  
8198: E9 08        SBC  #$08
819A: AA           TAX  
819B: A5 7B        LDA  $7B
819D: 38           SEC  
819E: E9 28        SBC  #$28
81A0: 85 7B        STA  $7B
81A2: 88           DEY  
81A3: 10 D8        BPL  $817D
81A5: 60           RTS  
81A6: BD D4 37     LDA  $37D4,X
81A9: 18           CLC  
81AA: 69 18        ADC  #$18
81AC: 9D D6 37     STA  $37D6,X
81AF: 9D DA 37     STA  $37DA,X
81B2: BD E4 37     LDA  $37E4,X
81B5: 9D E6 37     STA  $37E6,X
81B8: 18           CLC  
81B9: 69 15        ADC  #$15
81BB: 9D E8 37     STA  $37E8,X
81BE: 9D EA 37     STA  $37EA,X
81C1: 60           RTS  
81C2: 20 19 A3     JSR  $A319
81C5: A9 B1        LDA  #$B1
81C7: 85 3A        STA  $3A
81C9: A9 8A        LDA  #$8A
81CB: 85 3B        STA  $3B
81CD: A9 AC        LDA  #$AC
81CF: 85 38        STA  $38
81D1: A9 9F        LDA  #$9F
81D3: 85 39        STA  $39
81D5: A9 FA        LDA  #$FA
81D7: 85 12        STA  $12
81D9: A9 0C        LDA  #$0C
81DB: 85 13        STA  $13
81DD: A9 00        LDA  #$00
81DF: 85 10        STA  $10
81E1: A9 72        LDA  #$72
81E3: 85 11        STA  $11
81E5: A9 DD        LDA  #$DD
81E7: 85 19        STA  $19
81E9: 20 19 91     JSR  $9119
81EC: A4 4E        LDY  $4E
81EE: B9 9F 1B     LDA  $1B9F,Y
81F1: 8D C4 37     STA  $37C4
81F4: 8D C6 37     STA  $37C6
81F7: A9 58        LDA  #$58
81F9: 85 1C        STA  $1C
81FB: A9 A9        LDA  #$A9
81FD: 8D E4 37     STA  $37E4
8200: 20 29 9E     JSR  $9E29
8203: A9 07        LDA  #$07
8205: 85 12        STA  $12
8207: A9 1A        LDA  #$1A
8209: 85 13        STA  $13
820B: A9 E0        LDA  #$E0
820D: 85 10        STA  $10
820F: A9 79        LDA  #$79
8211: 85 11        STA  $11
8213: 20 33 91     JSR  $9133
8216: A9 0C        LDA  #$0C
8218: 85 12        STA  $12
821A: A9 1A        LDA  #$1A
821C: 85 13        STA  $13
821E: A9 00        LDA  #$00
8220: 85 10        STA  $10
8222: A9 E7        LDA  #$E7
8224: 85 11        STA  $11
8226: 20 33 91     JSR  $9133
8229: A9 3D        LDA  #$3D
822B: 85 12        STA  $12
822D: A9 1A        LDA  #$1A
822F: 85 13        STA  $13
8231: A9 00        LDA  #$00
8233: 85 10        STA  $10
8235: A9 EA        LDA  #$EA
8237: 85 11        STA  $11
8239: 20 6C 91     JSR  $916C
823C: A9 9E        LDA  #$9E
823E: 85 12        STA  $12
8240: A9 1A        LDA  #$1A
8242: 85 13        STA  $13
8244: A9 E0        LDA  #$E0
8246: 85 10        STA  $10
8248: A9 D9        LDA  #$D9
824A: 85 11        STA  $11
824C: 20 33 91     JSR  $9133
824F: A9 AB        LDA  #$AB
8251: 85 12        STA  $12
8253: A9 1A        LDA  #$1A
8255: 85 13        STA  $13
8257: A9 90        LDA  #$90
8259: 85 10        STA  $10
825B: A9 79        LDA  #$79
825D: 85 11        STA  $11
825F: 20 33 91     JSR  $9133
8262: 20 DA A6     JSR  $A6DA
8265: A9 46        LDA  #$46
8267: 8D C1 EB     STA  $EBC1
826A: A9 47        LDA  #$47
826C: 8D C1 EC     STA  $ECC1
826F: A9 45        LDA  #$45
8271: 8D C2 EC     STA  $ECC2
8274: A9 44        LDA  #$44
8276: 8D C2 ED     STA  $EDC2
8279: A9 AC        LDA  #$AC
827B: 85 38        STA  $38
827D: A9 9F        LDA  #$9F
827F: 85 39        STA  $39
8281: A9 02        LDA  #$02
8283: 85 52        STA  $52
8285: A9 00        LDA  #$00
8287: 8D 00 37     STA  $3700
828A: 8D 01 37     STA  $3701
828D: 8D 02 37     STA  $3702
8290: 8D 03 37     STA  $3703
8293: 85 23        STA  $23
8295: 20 3F 99     JSR  $993F
8298: 20 FF 9A     JSR  $9AFF
829B: A5 4D        LDA  $4D
829D: D0 05        BNE  $82A4
829F: A9 07        LDA  #$07
82A1: 20 AA B4     JSR  $B4AA
82A4: 60           RTS  
82A5: A5 4B        LDA  $4B
82A7: D0 FB        BNE  $82A4
82A9: A5 34        LDA  $34
82AB: D0 F7        BNE  $82A4
82AD: AD 00 37     LDA  $3700
82B0: D0 F2        BNE  $82A4
82B2: A5 22        LDA  $22
82B4: F0 EE        BEQ  $82A4
82B6: A5 20        LDA  $20
82B8: C5 1A        CMP  $1A
82BA: D0 09        BNE  $82C5
82BC: A5 2A        LDA  $2A
82BE: D0 08        BNE  $82C8
82C0: 85 22        STA  $22
82C2: 4C C8 9A     JMP  $9AC8
82C5: 4C 83 A6     JMP  $A683
82C8: A5 49        LDA  $49
82CA: F0 08        BEQ  $82D4
82CC: A2 00        LDX  #$00
82CE: 20 35 95     JSR  $9535
82D1: 4C FF 9A     JMP  $9AFF
82D4: A2 00        LDX  #$00
82D6: A5 2A        LDA  $2A
82D8: 20 12 95     JSR  $9512
82DB: A0 27        LDY  #$27
82DD: A6 1C        LDX  $1C
82DF: BD 00 E7     LDA  $E700,X
82E2: 99 30 7A     STA  $7A30,Y
82E5: BD 00 E8     LDA  $E800,X
82E8: 99 58 7A     STA  $7A58,Y
82EB: BD 00 E9     LDA  $E900,X
82EE: 99 80 7A     STA  $7A80,Y
82F1: BD 00 EA     LDA  $EA00,X
82F4: 99 A8 7A     STA  $7AA8,Y
82F7: BD 00 EB     LDA  $EB00,X
82FA: 99 D0 7A     STA  $7AD0,Y
82FD: BD 00 EC     LDA  $EC00,X
8300: 99 F8 7A     STA  $7AF8,Y
8303: BD 00 ED     LDA  $ED00,X
8306: 99 20 7B     STA  $7B20,Y
8309: BD 00 EE     LDA  $EE00,X
830C: 99 48 7B     STA  $7B48,Y
830F: BD 00 EF     LDA  $EF00,X
8312: 99 70 7B     STA  $7B70,Y
8315: CA           DEX  
8316: 88           DEY  
8317: 10 C6        BPL  $82DF
8319: A9 01        LDA  #$01
831B: 85 5D        STA  $5D
831D: 60           RTS  
831E: A5 49        LDA  $49
8320: D0 38        BNE  $835A
8322: A5 4B        LDA  $4B
8324: D0 34        BNE  $835A
8326: AD D6 37     LDA  $37D6
8329: 38           SEC  
832A: E9 38        SBC  #$38
832C: CF           ???  
832D: 03           ???  
832E: 4A           LSR  
832F: 18           CLC  
8330: 65 1C        ADC  $1C
8332: 85 80        STA  $80
8334: A6 37        LDX  $37
8336: E0 01        CPX  #$01
8338: D0 21        BNE  $835B
833A: C9 E5        CMP  #$E5
833C: D0 05        BNE  $8343
833E: A9 01        LDA  #$01
8340: 8D 02 37     STA  $3702
8343: A5 80        LDA  $80
8345: C9 EB        CMP  #$EB
8347: D0 11        BNE  $835A
8349: A9 01        LDA  #$01
834B: 8D 00 37     STA  $3700
834E: A9 FF        LDA  #$FF
8350: 85 4B        STA  $4B
8352: A9 AC        LDA  #$AC
8354: 85 38        STA  $38
8356: A9 9F        LDA  #$9F
8358: 85 39        STA  $39
835A: 60           RTS  
835B: E0 05        CPX  #$05
835D: F0 19        BEQ  $8378
835F: C9 70        CMP  #$70
8361: D0 09        BNE  $836C
8363: A9 01        LDA  #$01
8365: 85 4B        STA  $4B
8367: A9 1E        LDA  #$1E
8369: 8D 40 37     STA  $3740
836C: A5 80        LDA  $80
836E: C9 68        CMP  #$68
8370: D0 05        BNE  $8377
8372: A9 01        LDA  #$01
8374: 8D 02 37     STA  $3702
8377: 60           RTS  
8378: C9 90        CMP  #$90
837A: D0 0B        BNE  $8387
837C: A9 01        LDA  #$01
837E: 8D 02 37     STA  $3702
8381: 85 61        STA  $61
8383: A9 FF        LDA  #$FF
8385: 85 4B        STA  $4B
8387: 60           RTS  
8388: BD 00 37     LDA  $3700,X
838B: F0 CD        BEQ  $835A
838D: C9 02        CMP  #$02
838F: F0 C9        BEQ  $835A
8391: FE 00 37     INC  $3700,X
8394: BD D4 37     LDA  $37D4,X
8397: 18           CLC  
8398: 69 18        ADC  #$18
839A: 9D D8 37     STA  $37D8,X
839D: 18           CLC  
839E: 69 18        ADC  #$18
83A0: 9D D6 37     STA  $37D6,X
83A3: 18           CLC  
83A4: 69 18        ADC  #$18
83A6: 9D D4 37     STA  $37D4,X
83A9: BD E4 37     LDA  $37E4,X
83AC: 18           CLC  
83AD: 69 15        ADC  #$15
83AF: 9D E4 37     STA  $37E4,X
83B2: 9D E6 37     STA  $37E6,X
83B5: A9 68        LDA  #$68
83B7: 9D F4 37     STA  $37F4,X
83BA: A9 67        LDA  #$67
83BC: 9D F6 37     STA  $37F6,X
83BF: A9 66        LDA  #$66
83C1: 9D F8 37     STA  $37F8,X
83C4: A9 00        LDA  #$00
83C6: 9D FA 37     STA  $37FA,X
83C9: A9 AC        LDA  #$AC
83CB: 85 38        STA  $38
83CD: A9 9F        LDA  #$9F
83CF: 85 39        STA  $39
83D1: A9 01        LDA  #$01
83D3: 20 AA B4     JSR  $B4AA
83D6: 60           RTS  
83D7: C9 A0        CMP  #$A0
83D9: 90 1E        BCC  $83F9
83DB: 20 16 9C     JSR  $9C16
83DE: BD F4 37     LDA  $37F4,X
83E1: 49 0E        EOR  #$0E
83E3: 9D F4 37     STA  $37F4,X
83E6: 18           CLC  
83E7: 69 01        ADC  #$01
83E9: 9D F6 37     STA  $37F6,X
83EC: A9 80        LDA  #$80
83EE: 9D 40 37     STA  $3740,X
83F1: 60           RTS  
83F2: 20 14 BD     JSR  $BD14
83F5: 20 07 BD     JSR  $BD07
83F8: 60           RTS  
83F9: FE 40 37     INC  $3740,X
83FC: 4C 16 9C     JMP  $9C16
83FF: A5 4B        LDA  $4B
8401: F0 50        BEQ  $8453
8403: BD 40 37     LDA  $3740,X
8406: 30 CF        BMI  $83D7
8408: 01 CF        ORA  ($CF,X)
840A: F0 49        BEQ  $8455
840C: C9 1E        CMP  #$1E
840E: D0 42        BNE  $8452
8410: A9 01        LDA  #$01
8412: 9D 40 37     STA  $3740,X
8415: A9 00        LDA  #$00
8417: 9D F6 37     STA  $37F6,X
841A: 20 07 BD     JSR  $BD07
841D: BD D4 37     LDA  $37D4,X
8420: 9D D8 37     STA  $37D8,X
8423: BD F4 37     LDA  $37F4,X
8426: C9 55        CMP  #$55
8428: F0 0B        BEQ  $8435
842A: C9 53        CMP  #$53
842C: F0 07        BEQ  $8435
842E: A9 53        LDA  #$53
8430: 85 80        STA  $80
8432: 4C 5B 9C     JMP  $9C5B
8435: A9 52        LDA  #$52
8437: 85 80        STA  $80
8439: B9 BC 36     LDA  $36BC,Y
843C: 30 05        BMI  $8443
843E: A9 00        LDA  #$00
8440: 4C 69 9C     JMP  $9C69
8443: A5 4D        LDA  $4D
8445: 29 02        AND  #$02
8447: 18           CLC  
8448: 65 80        ADC  $80
844A: 9D F4 37     STA  $37F4,X
844D: A9 5A        LDA  #$5A
844F: 9D F8 37     STA  $37F8,X
8452: FE 40 37     INC  $3740,X
8455: 60           RTS  
8456: 60           RTS  
8457: 4C 4C 9D     JMP  $9D4C
845A: A9 01        LDA  #$01
845C: 85 61        STA  $61
845E: 60           RTS  
845F: A5 37        LDA  $37
8461: C9 01        CMP  #$01
8463: F0 F2        BEQ  $8457
8465: C9 05        CMP  #$05
8467: F0 F1        BEQ  $845A
8469: C9 04        CMP  #$04
846B: D0 4A        BNE  $84B7
846D: 20 81 C0     JSR  $C081
8470: A5 42        LDA  $42
8472: 85 48        STA  $48
8474: A5 41        LDA  $41
8476: 85 47        STA  $47
8478: A9 70        LDA  #$70
847A: 8D F6 37     STA  $37F6
847D: A9 06        LDA  #$06
847F: 8D C6 37     STA  $37C6
8482: AD D2 37     LDA  $37D2
8485: CF           ???  
8486: 04           ???  
8487: 4A           LSR  
8488: 38           SEC  
8489: E9 04        SBC  #$04
848B: 30 0E        BMI  $849B
848D: AA           TAX  
848E: BD 7A 17     LDA  $177A,X
8491: CD E2 37     CMP  $37E2
8494: 90 05        BCC  $849B
8496: A9 01        LDA  #$01
8498: 8D 02 37     STA  $3702
849B: AD D2 37     LDA  $37D2
849E: 8D D6 37     STA  $37D6
84A1: AD E2 37     LDA  $37E2
84A4: 8D E6 37     STA  $37E6
84A7: AD B4 37     LDA  $37B4
84AA: 29 03        AND  #$03
84AC: F0 05        BEQ  $84B3
84AE: A9 08        LDA  #$08
84B0: 8D B4 37     STA  $37B4
84B3: 4C 4C 9D     JMP  $9D4C
84B6: A5 1C        LDA  $1C
84B8: 46 1D        LSR  $1D
84BA: 6A           ROR  
84BB: 38           SEC  
84BC: E9 2C        SBC  #$2C
84BE: C9 B0        CMP  #$B0
84C0: B0 24        BCS  $84E6
84C2: 85 80        STA  $80
84C4: 4A           LSR  
84C5: 4A           LSR  
84C6: 85 81        STA  $81
84C8: 4A           LSR  
84C9: 4A           LSR  
84CA: 18           CLC  
84CB: 65 80        ADC  $80
84CD: 65 81        ADC  $81
84CF: 4A           LSR  
84D0: 85 48        STA  $48
84D2: A5 2A        LDA  $2A
84D4: 4A           LSR  
84D5: 85 47        STA  $47
84D7: A9 F0        LDA  #$F0
84D9: 38           SEC  
84DA: ED D0 37     SBC  $37D0
84DD: CF           ???  
84DE: 03           ???  
84DF: 4A           LSR  
84E0: 85 80        STA  $80
84E2: A5 48        LDA  $48
84E4: 10 05        BPL  $84EB
84E6: A9 01        LDA  #$01
84E8: 8D 02 37     STA  $3702
84EB: A5 37        LDA  $37
84ED: C9 02        CMP  #$02
84EF: D0 18        BNE  $8509
84F1: AD F6 37     LDA  $37F6
84F4: C9 73        CMP  #$73
84F6: D0 11        BNE  $8509
84F8: AD E6 37     LDA  $37E6
84FB: 8D E8 37     STA  $37E8
84FE: AD D6 37     LDA  $37D6
8501: 8D D8 37     STA  $37D8
8504: A9 73        LDA  #$73
8506: 8D F8 37     STA  $37F8
8509: AD E0 37     LDA  $37E0
850C: 8D E6 37     STA  $37E6
850F: AD D0 37     LDA  $37D0
8512: 8D D6 37     STA  $37D6
8515: AD F4 37     LDA  $37F4
8518: F0 0F        BEQ  $8529
851A: AD 49 37     LDA  $3749
851D: D0 0A        BNE  $8529
851F: A9 62        LDA  #$62
8521: 8D F4 37     STA  $37F4
8524: A9 63        LDA  #$63
8526: 8D F8 37     STA  $37F8
8529: A9 71        LDA  #$71
852B: 8D FA 37     STA  $37FA
852E: A9 F1        LDA  #$F1
8530: 8D F0 37     STA  $37F0
8533: A9 F2        LDA  #$F2
8535: 8D F2 37     STA  $37F2
8538: A9 03        LDA  #$03
853A: 8D CA 37     STA  $37CA
853D: A9 01        LDA  #$01
853F: 8D C2 37     STA  $37C2
8542: 8D C0 37     STA  $37C0
8545: A9 90        LDA  #$90
8547: 8D EA 37     STA  $37EA
854A: 18           CLC  
854B: 69 05        ADC  #$05
854D: 8D E2 37     STA  $37E2
8550: 8D E0 37     STA  $37E0
8553: A9 E0        LDA  #$E0
8555: 8D DA 37     STA  $37DA
8558: 18           CLC  
8559: 69 04        ADC  #$04
855B: 8D D0 37     STA  $37D0
855E: 18           CLC  
855F: 69 18        ADC  #$18
8561: 8D D2 37     STA  $37D2
8564: A9 00        LDA  #$00
8566: 8D B8 37     STA  $37B8
8569: A5 37        LDA  $37
856B: C9 02        CMP  #$02
856D: D0 35        BNE  $85A4
856F: A5 48        LDA  $48
8571: 85 42        STA  $42
8573: A5 47        LDA  $47
8575: 85 41        STA  $41
8577: 20 15 B9     JSR  $B915
857A: F0 0F        BEQ  $858B
857C: AD 02 37     LDA  $3702
857F: D0 0A        BNE  $858B
8581: A9 0C        LDA  #$0C
8583: 20 AA B4     JSR  $B4AA
8586: A9 01        LDA  #$01
8588: 8D 4C 37     STA  $374C
858B: A9 4D        LDA  #$4D
858D: 8D F6 37     STA  $37F6
8590: A9 07        LDA  #$07
8592: 8D C6 37     STA  $37C6
8595: A9 08        LDA  #$08
8597: 8D B8 37     STA  $37B8
859A: A9 28        LDA  #$28
859C: 8D BA 37     STA  $37BA
859F: A9 B4        LDA  #$B4
85A1: 4C CE 9D     JMP  $9DCE
85A4: A9 20        LDA  #$20
85A6: 8D BA 37     STA  $37BA
85A9: A9 BC        LDA  #$BC
85AB: 8D BC 37     STA  $37BC
85AE: AD 02 37     LDA  $3702
85B1: D0 0F        BNE  $85C2
85B3: A5 48        LDA  $48
85B5: F0 0B        BEQ  $85C2
85B7: 20 DC 91     JSR  $91DC
85BA: 20 C6 91     JSR  $91C6
85BD: A9 01        LDA  #$01
85BF: 85 61        STA  $61
85C1: 60           RTS  
85C2: A9 00        LDA  #$00
85C4: 85 48        STA  $48
85C6: 85 42        STA  $42
85C8: 85 47        STA  $47
85CA: 85 41        STA  $41
85CC: A9 02        LDA  #$02
85CE: 20 AA B4     JSR  $B4AA
85D1: A5 4B        LDA  $4B
85D3: 10 E8        BPL  $85BD
85D5: AD 00 37     LDA  $3700
85D8: D0 E3        BNE  $85BD
85DA: AD 40 37     LDA  $3740
85DD: D0 DE        BNE  $85BD
85DF: A9 62        LDA  #$62
85E1: 8D F4 37     STA  $37F4
85E4: A9 63        LDA  #$63
85E6: 8D F8 37     STA  $37F8
85E9: A9 00        LDA  #$00
85EB: 8D F6 37     STA  $37F6
85EE: 78           SEI  
85EF: A9 40        LDA  #$40
85F1: 85 10        STA  $10
85F3: A9 7C        LDA  #$7C
85F5: 85 11        STA  $11
85F7: A9 D9        LDA  #$D9
85F9: 85 12        STA  $12
85FB: A9 17        LDA  #$17
85FD: 85 13        STA  $13
85FF: 20 1E 92     JSR  $921E
8602: 58           CLI  
8603: 4C E0 9D     JMP  $9DE0
8606: 18           CLC  
8607: 69 20        ADC  #$20
8609: 8D E6 37     STA  $37E6
860C: 8D EA 37     STA  $37EA
860F: 38           SEC  
8610: E9 0B        SBC  #$0B
8612: 8D E8 37     STA  $37E8
8615: A9 C0        LDA  #$C0
8617: 8D D6 37     STA  $37D6
861A: A9 F0        LDA  #$F0
861C: 8D DA 37     STA  $37DA
861F: A9 01        LDA  #$01
8621: 8D C6 37     STA  $37C6
8624: 8D CA 37     STA  $37CA
8627: A9 62        LDA  #$62
8629: 8D F4 37     STA  $37F4
862C: A9 63        LDA  #$63
862E: 8D F8 37     STA  $37F8
8631: A9 F1        LDA  #$F1
8633: 8D F6 37     STA  $37F6
8636: A9 F2        LDA  #$F2
8638: 8D FA 37     STA  $37FA
863B: A9 28        LDA  #$28
863D: 8D BA 37     STA  $37BA
8640: A9 D7        LDA  #$D7
8642: 8D BC 37     STA  $37BC
8645: A9 D3        LDA  #$D3
8647: 85 12        STA  $12
8649: A9 17        LDA  #$17
864B: 85 13        STA  $13
864D: A9 40        LDA  #$40
864F: 85 10        STA  $10
8651: A9 7C        LDA  #$7C
8653: 85 11        STA  $11
8655: 20 1E 92     JSR  $921E
8658: 60           RTS  
8659: 60           RTS  
865A: A5 4F        LDA  $4F
865C: F0 14        BEQ  $8672
865E: AD 0C 37     LDA  $370C
8661: F0 0F        BEQ  $8672
8663: CE 0D 37     DEC  $370D
8666: D0 0A        BNE  $8672
8668: CE 0C 37     DEC  $370C
866B: D0 05        BNE  $8672
866D: A9 0B        LDA  #$0B
866F: 8D 11 D0     STA  $D011
8672: A9 FE        LDA  #$FE
8674: 8D 00 DC     STA  $DC00
8677: AD 01 DC     LDA  $DC01
867A: C9 DF        CMP  #$DF
867C: D0 0C        BNE  $868A
867E: 78           SEI  
867F: A2 FF        LDX  #$FF
8681: 9A           TXS  
8682: A9 1B        LDA  #$1B
8684: 8D 11 D0     STA  $D011
8687: 4C 0D 81     JMP  $810D
868A: C9 CF        CMP  #$CF
868C: 01 BF        ORA  ($BF,X)
868E: D0 22        BNE  $86B2
8690: A5 4F        LDA  $4F
8692: 08           PHP  
8693: 09 01        ORA  #$01
8695: 85 4F        STA  $4F
8697: 28           PLP  
8698: D0 38        BNE  $86D2
869A: 85 4B        STA  $4B
869C: 8A           TXA  
869D: 48           PHA  
869E: A2 03        LDX  #$03
86A0: 20 77 A2     JSR  $A277
86A3: 68           PLA  
86A4: AA           TAX  
86A5: A9 90        LDA  #$90
86A7: 8D 0D 37     STA  $370D
86AA: A9 7E        LDA  #$7E
86AC: 8D 0C 37     STA  $370C
86AF: 4C F3 9E     JMP  $9EF3
86B2: A5 4F        LDA  $4F
86B4: 29 01        AND  #$01
86B6: F0 1A        BEQ  $86D2
86B8: A5 4F        LDA  $4F
86BA: 49 03        EOR  #$03
86BC: 85 4F        STA  $4F
86BE: D0 12        BNE  $86D2
86C0: A9 00        LDA  #$00
86C2: 85 4B        STA  $4B
86C4: 8A           TXA  
86C5: 48           PHA  
86C6: A2 07        LDX  #$07
86C8: 20 77 A2     JSR  $A277
86CB: 68           PLA  
86CC: AA           TAX  
86CD: A9 1B        LDA  #$1B
86CF: 8D 11 D0     STA  $D011
86D2: A5 34        LDA  $34
86D4: F0 06        BEQ  $86DC
86D6: A5 37        LDA  $37
86D8: C9 05        CMP  #$05
86DA: F0 04        BEQ  $86E0
86DC: A5 4B        LDA  $4B
86DE: D0 3A        BNE  $871A
86E0: BD 00 37     LDA  $3700,X
86E3: D0 35        BNE  $871A
86E5: AD 07 37     LDA  $3707
86E8: D0 33        BNE  $871D
86EA: A5 82        LDA  $82
86EC: 8D 00 DC     STA  $DC00
86EF: AD 01 DC     LDA  $DC01
86F2: 85 82        STA  $82
86F4: 29 20        AND  #$20
86F6: F0 04        BEQ  $86FC
86F8: A9 EF        LDA  #$EF
86FA: D0 3C        BNE  $8738
86FC: A5 82        LDA  $82
86FE: 29 40        AND  #$40
8700: F0 04        BEQ  $8706
8702: A9 F8        LDA  #$F8
8704: D0 32        BNE  $8738
8706: A5 80        LDA  $80
8708: 8D 00 DC     STA  $DC00
870B: AD 01 DC     LDA  $DC01
870E: 29 40        AND  #$40
8710: F0 04        BEQ  $8716
8712: A9 F8        LDA  #$F8
8714: D0 22        BNE  $8738
8716: A9 FF        LDA  #$FF
8718: D0 1E        BNE  $8738
871A: 4C 7C 9E     JMP  $9E7C
871D: A5 4C        LDA  $4C
871F: F0 0F        BEQ  $8730
8721: A6 21        LDX  $21
8723: A9 FF        LDA  #$FF
8725: 8D 00 DC     STA  $DC00
8728: BD 00 DC     LDA  $DC00,X
872B: A2 00        LDX  #$00
872D: 4C 59 9F     JMP  $9F59
8730: A9 FF        LDA  #$FF
8732: 8D 00 DC     STA  $DC00
8735: BD 00 DC     LDA  $DC00,X
8738: A0 00        LDY  #$00
873A: 85 80        STA  $80
873C: 29 0C        AND  #$0C
873E: C9 0C        CMP  #$0C
8740: F0 0C        BEQ  $874E
8742: B5 26        LDA  $26,X
8744: 29 0C        AND  #$0C
8746: C9 0C        CMP  #$0C
8748: D0 04        BNE  $874E
874A: 20 15 A0     JSR  $A015
874D: C8           INY  
874E: BD F4 37     LDA  $37F4,X
8751: C9 62        CMP  #$62
8753: F0 36        BEQ  $878B
8755: A5 80        LDA  $80
8757: 29 10        AND  #$10
8759: D0 30        BNE  $878B
875B: A5 37        LDA  $37
875D: C9 05        CMP  #$05
875F: F0 14        BEQ  $8775
8761: C9 03        CMP  #$03
8763: D0 06        BNE  $876B
8765: B5 26        LDA  $26,X
8767: 29 10        AND  #$10
8769: F0 20        BEQ  $878B
876B: B5 34        LDA  $34,X
876D: F0 06        BEQ  $8775
876F: A5 3E        LDA  $3E
8771: C5 3F        CMP  $3F
8773: F0 16        BEQ  $878B
8775: 20 0E A0     JSR  $A00E
8778: A5 37        LDA  $37
877A: C9 05        CMP  #$05
877C: F0 0A        BEQ  $8788
877E: A5 3E        LDA  $3E
8780: C9 50        CMP  #$50
8782: F0 07        BEQ  $878B
8784: A9 00        LDA  #$00
8786: 85 3F        STA  $3F
8788: 6C 38 00     JMP  ($0038)
878B: B5 26        LDA  $26,X
878D: 29 10        AND  #$10
878F: D0 04        BNE  $8795
8791: A5 3E        LDA  $3E
8793: 85 3F        STA  $3F
8795: A5 3C        LDA  $3C
8797: D0 54        BNE  $87ED
8799: A5 37        LDA  $37
879B: C9 04        CMP  #$04
879D: 10 4E        BPL  $87ED
879F: B5 2A        LDA  $2A,X
87A1: F0 4A        BEQ  $87ED
87A3: C0 00        CPY  #$00
87A5: D0 46        BNE  $87ED
87A7: 18           CLC  
87A8: 69 32        ADC  #$32
87AA: 48           PHA  
87AB: A5 37        LDA  $37
87AD: D0 0F        BNE  $87BE
87AF: 68           PLA  
87B0: 18           CLC  
87B1: 69 28        ADC  #$28
87B3: 90 0A        BCC  $87BF
87B5: D6 2A        DEC  $2A,X
87B7: A9 FF        LDA  #$FF
87B9: 85 81        STA  $81
87BB: 4C E0 9F     JMP  $9FE0
87BE: 68           PLA  
87BF: 85 81        STA  $81
87C1: B5 28        LDA  $28,X
87C3: 38           SEC  
87C4: E5 81        SBC  $81
87C6: B0 02        BCS  $87CA
87C8: D6 2A        DEC  $2A,X
87CA: 95 28        STA  $28,X
87CC: B5 2A        LDA  $2A,X
87CE: C9 05        CMP  #$05
87D0: B0 11        BCS  $87E3
87D2: A9 00        LDA  #$00
87D4: 95 28        STA  $28,X
87D6: 95 2A        STA  $2A,X
87D8: 4C 0E A0     JMP  $A00E
87DB: A9 01        LDA  #$01
87DD: 8D 48 37     STA  $3748
87E0: 4C 0E A0     JMP  $A00E
87E3: B5 2A        LDA  $2A,X
87E5: C9 CA        CMP  #$CA
87E7: 90 04        BCC  $87ED
87E9: A9 C8        LDA  #$C8
87EB: 95 2A        STA  $2A,X
87ED: A5 80        LDA  $80
87EF: 29 1C        AND  #$1C
87F1: 95 26        STA  $26,X
87F3: 60           RTS  
87F4: A5 3C        LDA  $3C
87F6: D0 1E        BNE  $8816
87F8: B5 34        LDA  $34,X
87FA: D0 1A        BNE  $8816
87FC: A5 37        LDA  $37
87FE: C9 04        CMP  #$04
8800: 10 D9        BPL  $87DB
8802: B5 2A        LDA  $2A,X
8804: 85 81        STA  $81
8806: 18           CLC  
8807: 69 0C        ADC  #$0C
8809: 46 81        LSR  $81
880B: 46 81        LSR  $81
880D: 46 81        LSR  $81
880F: 46 81        LSR  $81
8811: 38           SEC  
8812: E5 81        SBC  $81
8814: 95 2A        STA  $2A,X
8816: 60           RTS  
8817: B5 34        LDA  $34,X
8819: D0 05        BNE  $8820
881B: F6 34        INC  $34,X
881D: 4C 04 A0     JMP  $A004
8820: 4C 0E A0     JMP  $A00E
8823: A9 00        LDA  #$00
8825: 85 83        STA  $83
8827: 85 84        STA  $84
8829: 85 82        STA  $82
882B: 85 81        STA  $81
882D: 85 80        STA  $80
882F: A5 30        LDA  $30
8831: C9 05        CMP  #$05
8833: 90 4D        BCC  $8882
8835: A5 33        LDA  $33
8837: D0 0E        BNE  $8847
8839: A5 32        LDA  $32
883B: C9 27        CMP  #$27
883D: 90 23        BCC  $8862
883F: D0 06        BNE  $8847
8841: A5 31        LDA  $31
8843: C9 10        CMP  #$10
8845: 90 1B        BCC  $8862
8847: 38           SEC  
8848: A5 31        LDA  $31
884A: E9 10        SBC  #$10
884C: 85 31        STA  $31
884E: B0 02        BCS  $8852
8850: C6 32        DEC  $32
8852: A5 32        LDA  $32
8854: 38           SEC  
8855: E9 27        SBC  #$27
8857: 85 32        STA  $32
8859: B0 02        BCS  $885D
885B: C6 33        DEC  $33
885D: E6 80        INC  $80
885F: 4C 56 A0     JMP  $A056
8862: A2 00        LDX  #$00
8864: A5 80        LDA  $80
8866: C9 0A        CMP  #$0A
8868: 90 07        BCC  $8871
886A: 38           SEC  
886B: E9 0A        SBC  #$0A
886D: E8           INX  
886E: 4C 87 A0     JMP  $A087
8871: 86 83        STX  $83
8873: 85 84        STA  $84
8875: 20 17 A1     JSR  $A117
8878: A5 84        LDA  $84
887A: 85 83        STA  $83
887C: 20 17 A1     JSR  $A117
887F: 4C A7 A0     JMP  $A0A7
8882: C9 04        CMP  #$04
8884: 90 2E        BCC  $88B4
8886: A2 00        LDX  #$00
8888: A5 32        LDA  $32
888A: C9 03        CMP  #$03
888C: 90 1E        BCC  $88AC
888E: D0 06        BNE  $8896
8890: A5 31        LDA  $31
8892: C9 E8        CMP  #$E8
8894: 90 16        BCC  $88AC
8896: 38           SEC  
8897: A5 31        LDA  $31
8899: E9 E8        SBC  #$E8
889B: 85 31        STA  $31
889D: B0 02        BCS  $88A1
889F: C6 32        DEC  $32
88A1: A5 32        LDA  $32
88A3: 38           SEC  
88A4: E9 03        SBC  #$03
88A6: 85 32        STA  $32
88A8: E8           INX  
88A9: 4C A9 A0     JMP  $A0A9
88AC: 86 83        STX  $83
88AE: 20 17 A1     JSR  $A117
88B1: 4C D9 A0     JMP  $A0D9
88B4: C9 03        CMP  #$03
88B6: 90 20        BCC  $88D8
88B8: A2 00        LDX  #$00
88BA: A5 32        LDA  $32
88BC: D0 06        BNE  $88C4
88BE: A5 31        LDA  $31
88C0: C9 64        CMP  #$64
88C2: 90 0F        BCC  $88D3
88C4: 38           SEC  
88C5: A5 31        LDA  $31
88C7: E9 64        SBC  #$64
88C9: 85 31        STA  $31
88CB: B0 02        BCS  $88CF
88CD: C6 32        DEC  $32
88CF: E8           INX  
88D0: 4C DB A0     JMP  $A0DB
88D3: 86 83        STX  $83
88D5: 20 17 A1     JSR  $A117
88D8: A2 00        LDX  #$00
88DA: A5 31        LDA  $31
88DC: C9 0A        CMP  #$0A
88DE: 90 07        BCC  $88E7
88E0: 38           SEC  
88E1: E9 0A        SBC  #$0A
88E3: E8           INX  
88E4: 4C FD A0     JMP  $A0FD
88E7: 86 83        STX  $83
88E9: 85 84        STA  $84
88EB: 20 17 A1     JSR  $A117
88EE: A5 84        LDA  $84
88F0: 85 83        STA  $83
88F2: 20 17 A1     JSR  $A117
88F5: 60           RTS  
88F6: A5 83        LDA  $83
88F8: D0 09        BNE  $8903
88FA: A4 82        LDY  $82
88FC: D0 05        BNE  $8903
88FE: A5 40        LDA  $40
8900: 4C 29 A1     JMP  $A129
8903: 18           CLC  
8904: 69 1B        ADC  #$1B
8906: E6 82        INC  $82
8908: A4 81        LDY  $81
890A: 91 2E        STA  ($2E),Y
890C: E6 81        INC  $81
890E: 60           RTS  
890F: A9 04        LDA  #$04
8911: 85 80        STA  $80
8913: A2 00        LDX  #$00
8915: A0 00        LDY  #$00
8917: 84 81        STY  $81
8919: B5 16        LDA  $16,X
891B: C9 0A        CMP  #$0A
891D: 90 07        BCC  $8926
891F: 38           SEC  
8920: E9 0A        SBC  #$0A
8922: C8           INY  
8923: 4C 3C A1     JMP  $A13C
8926: 20 5C A1     JSR  $A15C
8929: C6 80        DEC  $80
892B: E8           INX  
892C: E0 02        CPX  #$02
892E: D0 E5        BNE  $8915
8930: A9 76        LDA  #$76
8932: 8D 93 78     STA  $7893
8935: A9 77        LDA  #$77
8937: 8D BB 78     STA  $78BB
893A: 60           RTS  
893B: 85 82        STA  $82
893D: 98           TYA  
893E: 48           PHA  
893F: A5 82        LDA  $82
8941: A4 80        LDY  $80
8943: 18           CLC  
8944: 69 62        ADC  #$62
8946: 99 91 78     STA  $7891,Y
8949: 18           CLC  
894A: 69 0A        ADC  #$0A
894C: 99 B9 78     STA  $78B9,Y
894F: C6 80        DEC  $80
8951: A5 81        LDA  $81
8953: F0 01        BEQ  $8956
8955: 60           RTS  
8956: 68           PLA  
8957: E6 81        INC  $81
8959: 4C 62 A1     JMP  $A162
895C: 60           RTS  
895D: A0 00        LDY  #$00
895F: B1 12        LDA  ($12),Y
8961: F0 F9        BEQ  $895C
8963: D5 1C        CMP  $1C,X
8965: F0 08        BEQ  $896F
8967: 98           TYA  
8968: 18           CLC  
8969: 69 08        ADC  #$08
896B: A8           TAY  
896C: 4C 80 A1     JMP  $A180
896F: 86 80        STX  $80
8971: C8           INY  
8972: B1 12        LDA  ($12),Y
8974: 18           CLC  
8975: 65 80        ADC  $80
8977: AA           TAX  
8978: C8           INY  
8979: B1 12        LDA  ($12),Y
897B: 85 81        STA  $81
897D: C8           INY  
897E: B1 12        LDA  ($12),Y
8980: 9D D0 37     STA  $37D0,X
8983: C8           INY  
8984: BD 20 1B     LDA  $1B20,X
8987: 18           CLC  
8988: 71 12        ADC  ($12),Y
898A: 9D E0 37     STA  $37E0,X
898D: C8           INY  
898E: B1 12        LDA  ($12),Y
8990: 9D C0 37     STA  $37C0,X
8993: C8           INY  
8994: B1 12        LDA  ($12),Y
8996: 9D F0 37     STA  $37F0,X
8999: C8           INY  
899A: B1 12        LDA  ($12),Y
899C: 10 14        BPL  $89B2
899E: 29 07        AND  #$07
89A0: AA           TAX  
89A1: BD CF 01     LDA  $01CF,X
89A4: BF           ???  
89A5: 1A           ???  
89A6: 85 82        STA  $82
89A8: BD C7 1A     LDA  $1AC7,X
89AB: 85 84        STA  $84
89AD: A9 FF        LDA  #$FF
89AF: 85 83        STA  $83
89B1: 4C DF A1     JMP  $A1DF
89B4: AA           TAX  
89B5: BD C7 1A     LDA  $1AC7,X
89B8: 85 83        STA  $83
89BA: 85 84        STA  $84
89BC: A9 00        LDA  #$00
89BE: 85 82        STA  $82
89C0: C8           INY  
89C1: A6 81        LDX  $81
89C3: 30 24        BMI  $89E9
89C5: BD CF 01     LDA  $01CF,X
89C8: BF           ???  
89C9: 1A           ???  
89CA: 85 81        STA  $81
89CC: A6 80        LDX  $80
89CE: BD B4 37     LDA  $37B4,X
89D1: 05 81        ORA  $81
89D3: 9D B4 37     STA  $37B4,X
89D6: BD B8 37     LDA  $37B8,X
89D9: 25 83        AND  $83
89DB: 05 82        ORA  $82
89DD: 9D B8 37     STA  $37B8,X
89E0: BD BA 37     LDA  $37BA,X
89E3: 25 84        AND  $84
89E5: 9D BA 37     STA  $37BA,X
89E8: 4C 80 A1     JMP  $A180
89EB: 8A           TXA  
89EC: 29 0F        AND  #$0F
89EE: AA           TAX  
89EF: BD C7 1A     LDA  $1AC7,X
89F2: 85 81        STA  $81
89F4: A6 80        LDX  $80
89F6: BD B4 37     LDA  $37B4,X
89F9: 25 81        AND  $81
89FB: 9D B4 37     STA  $37B4,X
89FE: 4C 80 A1     JMP  $A180
8A01: 60           RTS  
8A02: A5 36        LDA  $36
8A04: F0 05        BEQ  $8A0B
8A06: A9 00        LDA  #$00
8A08: 85 36        STA  $36
8A0A: 60           RTS  
8A0B: A9 01        LDA  #$01
8A0D: 85 36        STA  $36
8A0F: 60           RTS  
8A10: B5 34        LDA  $34,X
8A12: F0 ED        BEQ  $8A01
8A14: 30 1E        BMI  $8A34
8A16: C9 14        CMP  #$14
8A18: B0 1A        BCS  $8A34
8A1A: 29 01        AND  #$01
8A1C: F0 13        BEQ  $8A31
8A1E: DE E4 37     DEC  $37E4,X
8A21: DE E6 37     DEC  $37E6,X
8A24: DE E8 37     DEC  $37E8,X
8A27: DE EA 37     DEC  $37EA,X
8A2A: B5 2A        LDA  $2A,X
8A2C: 18           CLC  
8A2D: 69 01        ADC  #$01
8A2F: 95 2A        STA  $2A,X
8A31: F6 34        INC  $34,X
8A33: 60           RTS  
8A34: 29 01        AND  #$01
8A36: D0 12        BNE  $8A4A
8A38: FE E4 37     INC  $37E4,X
8A3B: FE E6 37     INC  $37E6,X
8A3E: FE E8 37     INC  $37E8,X
8A41: FE EA 37     INC  $37EA,X
8A44: B5 34        LDA  $34,X
8A46: 09 80        ORA  #$80
8A48: 95 34        STA  $34,X
8A4A: D6 34        DEC  $34,X
8A4C: B5 34        LDA  $34,X
8A4E: C9 80        CMP  #$80
8A50: D0 07        BNE  $8A59
8A52: A9 00        LDA  #$00
8A54: 95 34        STA  $34,X
8A56: 20 6B 95     JSR  $956B
8A59: 60           RTS  
8A5A: A9 A7        LDA  #$A7
8A5C: 85 79        STA  $79
8A5E: A9 D8        LDA  #$D8
8A60: 85 7A        STA  $7A
8A62: BC B4 36     LDY  $36B4,X
8A65: B9 9E 1B     LDA  $1B9E,Y
8A68: 85 70        STA  $70
8A6A: A0 08        LDY  #$08
8A6C: A5 70        LDA  $70
8A6E: 91 79        STA  ($79),Y
8A70: 88           DEY  
8A71: 10 F9        BPL  $8A6C
8A73: A5 79        LDA  $79
8A75: 38           SEC  
8A76: E9 28        SBC  #$28
8A78: C9 FF        CMP  #$FF
8A7A: D0 02        BNE  $8A7E
8A7C: C6 7A        DEC  $7A
8A7E: 85 79        STA  $79
8A80: CA           DEX  
8A81: E0 03        CPX  #$03
8A83: F0 04        BEQ  $8A89
8A85: E0 00        CPX  #$00
8A87: 10 D9        BPL  $8A62
8A89: 60           RTS  
8A8A: A5 2A        LDA  $2A
8A8C: 85 84        STA  $84
8A8E: A4 37        LDY  $37
8A90: C0 04        CPY  #$04
8A92: D0 10        BNE  $8AA4
8A94: A5 2A        LDA  $2A
8A96: C9 BD        CMP  #$BD
8A98: 90 04        BCC  $8A9E
8A9A: A9 BC        LDA  #$BC
8A9C: 85 2A        STA  $2A
8A9E: 38           SEC  
8A9F: E9 7D        SBC  #$7D
8AA1: 0A           ASL  
8AA2: 85 2A        STA  $2A
8AA4: A5 2A        LDA  $2A
8AA6: CF           ???  
8AA7: 04           ???  
8AA8: 4A           LSR  
8AA9: 85 80        STA  $80
8AAB: CF           ???  
8AAC: 04           ???  
8AAD: 0A           ASL  
8AAE: 85 81        STA  $81
8AB0: A5 2A        LDA  $2A
8AB2: 38           SEC  
8AB3: E5 81        SBC  $81
8AB5: 4A           LSR  
8AB6: 4A           LSR  
8AB7: 85 82        STA  $82
8AB9: A9 0B        LDA  #$0B
8ABB: A4 37        LDY  $37
8ABD: C0 04        CPY  #$04
8ABF: D0 02        BNE  $8AC3
8AC1: A9 07        LDA  #$07
8AC3: 38           SEC  
8AC4: E5 80        SBC  $80
8AC6: 85 83        STA  $83
8AC8: A6 80        LDX  $80
8ACA: E8           INX  
8ACB: A5 82        LDA  $82
8ACD: 18           CLC  
8ACE: 69 30        ADC  #$30
8AD0: 9D C6 7B     STA  $7BC6,X
8AD3: CA           DEX  
8AD4: F0 1F        BEQ  $8AF5
8AD6: A9 33        LDA  #$33
8AD8: 9D C6 7B     STA  $7BC6,X
8ADB: CA           DEX  
8ADC: D0 F8        BNE  $8AD6
8ADE: A9 30        LDA  #$30
8AE0: A2 0C        LDX  #$0C
8AE2: A4 37        LDY  $37
8AE4: C0 04        CPY  #$04
8AE6: D0 02        BNE  $8AEA
8AE8: A2 08        LDX  #$08
8AEA: A4 83        LDY  $83
8AEC: F0 07        BEQ  $8AF5
8AEE: 9D C6 7B     STA  $7BC6,X
8AF1: CA           DEX  
8AF2: 88           DEY  
8AF3: D0 F9        BNE  $8AEE
8AF5: A5 84        LDA  $84
8AF7: 85 2A        STA  $2A
8AF9: 60           RTS  
8AFA: A9 00        LDA  #$00
8AFC: 85 5D        STA  $5D
8AFE: 85 5E        STA  $5E
8B00: 85 1C        STA  $1C
8B02: 85 1D        STA  $1D
8B04: 85 24        STA  $24
8B06: 85 2C        STA  $2C
8B08: 85 28        STA  $28
8B0A: 85 2A        STA  $2A
8B0C: 85 22        STA  $22
8B0E: 85 34        STA  $34
8B10: 85 1A        STA  $1A
8B12: 85 3C        STA  $3C
8B14: 85 3F        STA  $3F
8B16: 85 49        STA  $49
8B18: 85 5C        STA  $5C
8B1A: 85 4B        STA  $4B
8B1C: 8D 40 37     STA  $3740
8B1F: 85 4F        STA  $4F
8B21: 85 58        STA  $58
8B23: 85 59        STA  $59
8B25: 85 16        STA  $16
8B27: 85 17        STA  $17
8B29: 8D 12 C6     STA  $C612
8B2C: 8D 13 C6     STA  $C613
8B2F: 8D 4C 37     STA  $374C
8B32: 8D 49 37     STA  $3749
8B35: 85 5A        STA  $5A
8B37: A9 27        LDA  #$27
8B39: 8D 14 C6     STA  $C614
8B3C: 8D 15 C6     STA  $C615
8B3F: A9 E5        LDA  #$E5
8B41: 85 12        STA  $12
8B43: A9 17        LDA  #$17
8B45: 85 13        STA  $13
8B47: A9 B0        LDA  #$B0
8B49: 85 10        STA  $10
8B4B: A9 37        LDA  #$37
8B4D: 85 11        STA  $11
8B4F: A9 83        LDA  #$83
8B51: 85 19        STA  $19
8B53: 20 19 91     JSR  $9119
8B56: A9 14        LDA  #$14
8B58: 85 3E        STA  $3E
8B5A: A9 07        LDA  #$07
8B5C: 85 20        STA  $20
8B5E: 85 1F        STA  $1F
8B60: 85 1E        STA  $1E
8B62: 20 B6 97     JSR  $97B6
8B65: A9 FA        LDA  #$FA
8B67: 85 12        STA  $12
8B69: A9 0C        LDA  #$0C
8B6B: 85 13        STA  $13
8B6D: A9 00        LDA  #$00
8B6F: 85 10        STA  $10
8B71: A9 72        LDA  #$72
8B73: 85 11        STA  $11
8B75: A9 DD        LDA  #$DD
8B77: 85 19        STA  $19
8B79: 20 19 91     JSR  $9119
8B7C: A9 1A        LDA  #$1A
8B7E: 85 12        STA  $12
8B80: A9 0E        LDA  #$0E
8B82: 85 13        STA  $13
8B84: A9 80        LDA  #$80
8B86: 85 10        STA  $10
8B88: A9 71        LDA  #$71
8B8A: 85 11        STA  $11
8B8C: 20 19 91     JSR  $9119
8B8F: A2 00        LDX  #$00
8B91: 20 6B 95     JSR  $956B
8B94: A9 AC        LDA  #$AC
8B96: 85 38        STA  $38
8B98: A9 9F        LDA  #$9F
8B9A: 85 39        STA  $39
8B9C: 20 88 AB     JSR  $AB88
8B9F: 20 9E AB     JSR  $AB9E
8BA2: 20 F6 B4     JSR  $B4F6
8BA5: 60           RTS  
8BA6: 20 19 A3     JSR  $A319
8BA9: A9 A3        LDA  #$A3
8BAB: 85 12        STA  $12
8BAD: A9 1B        LDA  #$1B
8BAF: 85 13        STA  $13
8BB1: A9 00        LDA  #$00
8BB3: 85 10        STA  $10
8BB5: A9 E0        LDA  #$E0
8BB7: 85 11        STA  $11
8BB9: 20 33 91     JSR  $9133
8BBC: A9 FF        LDA  #$FF
8BBE: 85 12        STA  $12
8BC0: A9 1B        LDA  #$1B
8BC2: 85 13        STA  $13
8BC4: A9 68        LDA  #$68
8BC6: 85 10        STA  $10
8BC8: A9 D9        LDA  #$D9
8BCA: 85 11        STA  $11
8BCC: 20 33 91     JSR  $9133
8BCF: 20 8B A6     JSR  $A68B
8BD2: A9 B1        LDA  #$B1
8BD4: 85 3A        STA  $3A
8BD6: A9 8A        LDA  #$8A
8BD8: 85 3B        STA  $3B
8BDA: A9 0C        LDA  #$0C
8BDC: 85 12        STA  $12
8BDE: A9 1C        LDA  #$1C
8BE0: 85 13        STA  $13
8BE2: A9 68        LDA  #$68
8BE4: 85 10        STA  $10
8BE6: A9 79        LDA  #$79
8BE8: 85 11        STA  $11
8BEA: 20 33 91     JSR  $9133
8BED: A4 4E        LDY  $4E
8BEF: B9 9F 1B     LDA  $1B9F,Y
8BF2: 8D C4 37     STA  $37C4
8BF5: 8D C6 37     STA  $37C6
8BF8: A9 93        LDA  #$93
8BFA: 8D E4 37     STA  $37E4
8BFD: 20 29 9E     JSR  $9E29
8C00: A9 4B        LDA  #$4B
8C02: 8D F0 37     STA  $37F0
8C05: AD D4 37     LDA  $37D4
8C08: 8D D0 37     STA  $37D0
8C0B: AD E4 37     LDA  $37E4
8C0E: 38           SEC  
8C0F: E9 05        SBC  #$05
8C11: 8D E0 37     STA  $37E0
8C14: AD E8 37     LDA  $37E8
8C17: 8D EA 37     STA  $37EA
8C1A: 8D E6 37     STA  $37E6
8C1D: A9 01        LDA  #$01
8C1F: 8D B8 37     STA  $37B8
8C22: A9 29        LDA  #$29
8C24: 8D BA 37     STA  $37BA
8C27: A9 96        LDA  #$96
8C29: 8D BC 37     STA  $37BC
8C2C: A9 07        LDA  #$07
8C2E: 8D C0 37     STA  $37C0
8C31: A9 7C        LDA  #$7C
8C33: 85 38        STA  $38
8C35: A9 A4        LDA  #$A4
8C37: 85 39        STA  $39
8C39: A9 06        LDA  #$06
8C3B: 85 52        STA  $52
8C3D: A9 00        LDA  #$00
8C3F: 8D 00 37     STA  $3700
8C42: 8D 01 37     STA  $3701
8C45: 8D 02 37     STA  $3702
8C48: 8D 03 37     STA  $3703
8C4B: 85 23        STA  $23
8C4D: 20 3F 99     JSR  $993F
8C50: A5 4D        LDA  $4D
8C52: D0 05        BNE  $8C59
8C54: A9 07        LDA  #$07
8C56: 20 AA B4     JSR  $B4AA
8C59: 4C DA A6     JMP  $A6DA
8C5C: 60           RTS  
8C5D: A9 00        LDA  #$00
8C5F: 8D 48 37     STA  $3748
8C62: A9 01        LDA  #$01
8C64: 85 34        STA  $34
8C66: A5 3E        LDA  $3E
8C68: C9 50        CMP  #$50
8C6A: F0 F0        BEQ  $8C5C
8C6C: A5 37        LDA  $37
8C6E: C9 01        CMP  #$01
8C70: F0 18        BEQ  $8C8A
8C72: C9 04        CMP  #$04
8C74: D0 05        BNE  $8C7B
8C76: AD 49 37     LDA  $3749
8C79: F0 E1        BEQ  $8C5C
8C7B: A9 00        LDA  #$00
8C7D: 85 32        STA  $32
8C7F: A9 00        LDA  #$00
8C81: 85 33        STA  $33
8C83: E6 3E        INC  $3E
8C85: 20 B0 91     JSR  $91B0
8C88: C6 3E        DEC  $3E
8C8A: A5 2A        LDA  $2A
8C8C: C9 0F        CMP  #$0F
8C8E: B0 04        BCS  $8C94
8C90: A9 0F        LDA  #$0F
8C92: 85 2A        STA  $2A
8C94: A9 F0        LDA  #$F0
8C96: 8D FC 37     STA  $37FC
8C99: AD D8 37     LDA  $37D8
8C9C: 18           CLC  
8C9D: 69 34        ADC  #$34
8C9F: 8D DC 37     STA  $37DC
8CA2: AD E8 37     LDA  $37E8
8CA5: 18           CLC  
8CA6: 69 20        ADC  #$20
8CA8: 8D EC 37     STA  $37EC
8CAB: AD BC 37     LDA  $37BC
8CAE: 29 CF        AND  #$CF
8CB0: 01 BF        ORA  ($BF,X)
8CB2: 8D BC 37     STA  $37BC
8CB5: A9 01        LDA  #$01
8CB7: 8D CC 37     STA  $37CC
8CBA: AD FE 37     LDA  $37FE
8CBD: C9 71        CMP  #$71
8CBF: F0 1C        BEQ  $8CDD
8CC1: A9 03        LDA  #$03
8CC3: 8D CE 37     STA  $37CE
8CC6: A9 71        LDA  #$71
8CC8: 8D FE 37     STA  $37FE
8CCB: AD D6 37     LDA  $37D6
8CCE: 18           CLC  
8CCF: 69 18        ADC  #$18
8CD1: 8D DE 37     STA  $37DE
8CD4: AD E8 37     LDA  $37E8
8CD7: 18           CLC  
8CD8: 69 1B        ADC  #$1B
8CDA: 8D EE 37     STA  $37EE
8CDD: A5 37        LDA  $37
8CDF: C9 04        CMP  #$04
8CE1: D0 16        BNE  $8CF9
8CE3: A9 BC        LDA  #$BC
8CE5: 8D EE 37     STA  $37EE
8CE8: 18           CLC  
8CE9: 69 05        ADC  #$05
8CEB: 8D EC 37     STA  $37EC
8CEE: A9 48        LDA  #$48
8CF0: 8D DE 37     STA  $37DE
8CF3: 18           CLC  
8CF4: 69 03        ADC  #$03
8CF6: 8D DC 37     STA  $37DC
8CF9: E6 3E        INC  $3E
8CFB: 60           RTS  
8CFC: A5 49        LDA  $49
8CFE: D0 FB        BNE  $8CFB
8D00: A5 4B        LDA  $4B
8D02: 10 0A        BPL  $8D0E
8D04: 85 49        STA  $49
8D06: A9 01        LDA  #$01
8D08: 8D 02 37     STA  $3702
8D0B: 4C 3A A5     JMP  $A53A
8D0E: A5 34        LDA  $34
8D10: F0 E9        BEQ  $8CFB
8D12: AD 12 D0     LDA  $D012
8D15: 30 E4        BMI  $8CFB
8D17: A5 3E        LDA  $3E
8D19: C5 3F        CMP  $3F
8D1B: D0 DE        BNE  $8CFB
8D1D: A5 37        LDA  $37
8D1F: C9 01        CMP  #$01
8D21: F0 1C        BEQ  $8D3F
8D23: C9 05        CMP  #$05
8D25: D0 07        BNE  $8D2E
8D27: A9 01        LDA  #$01
8D29: 85 49        STA  $49
8D2B: 4C 18 A5     JMP  $A518
8D2E: 20 F9 92     JSR  $92F9
8D31: A9 68        LDA  #$68
8D33: 85 70        STA  $70
8D35: 78           SEI  
8D36: A9 06        LDA  #$06
8D38: 20 AA B4     JSR  $B4AA
8D3B: 58           CLI  
8D3C: 4C E6 A5     JMP  $A5E6
8D3F: 20 DE 92     JSR  $92DE
8D42: A9 E4        LDA  #$E4
8D44: 85 70        STA  $70
8D46: 4C 6A A5     JMP  $A56A
8D49: A9 98        LDA  #$98
8D4B: 85 70        STA  $70
8D4D: AD D4 37     LDA  $37D4
8D50: 38           SEC  
8D51: E9 20        SBC  #$20
8D53: CF           ???  
8D54: 03           ???  
8D55: 4A           LSR  
8D56: 18           CLC  
8D57: 65 1C        ADC  $1C
8D59: 85 71        STA  $71
8D5B: A5 70        LDA  $70
8D5D: 38           SEC  
8D5E: E5 71        SBC  $71
8D60: 85 72        STA  $72
8D62: 4A           LSR  
8D63: 4A           LSR  
8D64: 85 73        STA  $73
8D66: A5 42        LDA  $42
8D68: 38           SEC  
8D69: E5 73        SBC  $73
8D6B: 85 48        STA  $48
8D6D: B0 03        BCS  $8D72
8D6F: 4C E6 A5     JMP  $A5E6
8D72: A5 73        LDA  $73
8D74: 0A           ASL  
8D75: 0A           ASL  
8D76: 85 73        STA  $73
8D78: A5 72        LDA  $72
8D7A: 38           SEC  
8D7B: E5 73        SBC  $73
8D7D: CF           ???  
8D7E: 04           ???  
8D7F: 0A           ASL  
8D80: 85 73        STA  $73
8D82: A5 41        LDA  $41
8D84: 38           SEC  
8D85: E5 73        SBC  $73
8D87: B0 0D        BCS  $8D96
8D89: 48           PHA  
8D8A: C6 48        DEC  $48
8D8C: 10 04        BPL  $8D92
8D8E: 68           PLA  
8D8F: 4C E6 A5     JMP  $A5E6
8D92: 68           PLA  
8D93: 38           SEC  
8D94: E9 9C        SBC  #$9C
8D96: AE 02 37     LDX  $3702
8D99: D0 2D        BNE  $8DC8
8D9B: 85 47        STA  $47
8D9D: 78           SEI  
8D9E: A5 42        LDA  $42
8DA0: CF           ???  
8DA1: 04           ???  
8DA2: 0A           ASL  
8DA3: 85 58        STA  $58
8DA5: 06 58        ASL  $58
8DA7: 26 59        ROL  $59
8DA9: A5 41        LDA  $41
8DAB: 18           CLC  
8DAC: 69 32        ADC  #$32
8DAE: 4A           LSR  
8DAF: 18           CLC  
8DB0: 65 58        ADC  $58
8DB2: 90 02        BCC  $8DB6
8DB4: E6 59        INC  $59
8DB6: 85 58        STA  $58
8DB8: AC 00 37     LDY  $3700
8DBB: D0 04        BNE  $8DC1
8DBD: 78           SEI  
8DBE: 20 5C AC     JSR  $AC5C
8DC1: 58           CLI  
8DC2: A9 01        LDA  #$01
8DC4: 85 49        STA  $49
8DC6: 60           RTS  
8DC7: 78           SEI  
8DC8: A9 40        LDA  #$40
8DCA: 85 10        STA  $10
8DCC: A9 7C        LDA  #$7C
8DCE: 85 11        STA  $11
8DD0: A9 D9        LDA  #$D9
8DD2: 85 12        STA  $12
8DD4: A9 17        LDA  #$17
8DD6: 85 13        STA  $13
8DD8: 20 1E 92     JSR  $921E
8DDB: 58           CLI  
8DDC: A9 00        LDA  #$00
8DDE: 85 48        STA  $48
8DE0: A6 37        LDX  $37
8DE2: E0 04        CPX  #$04
8DE4: F0 D7        BEQ  $8DBD
8DE6: 4C B9 A5     JMP  $A5B9
8DE9: 60           RTS  
8DEA: A5 4B        LDA  $4B
8DEC: D0 FB        BNE  $8DE9
8DEE: A5 34        LDA  $34
8DF0: F0 49        BEQ  $8E3B
8DF2: A5 49        LDA  $49
8DF4: D0 45        BNE  $8E3B
8DF6: A2 04        LDX  #$04
8DF8: AD F4 37     LDA  $37F4
8DFB: F0 18        BEQ  $8E15
8DFD: A9 4E        LDA  #$4E
8DFF: 8D F4 37     STA  $37F4
8E02: A9 4F        LDA  #$4F
8E04: 8D F6 37     STA  $37F6
8E07: A9 50        LDA  #$50
8E09: 8D F8 37     STA  $37F8
8E0C: A9 51        LDA  #$51
8E0E: 8D FA 37     STA  $37FA
8E11: A5 34        LDA  $34
8E13: D0 D4        BNE  $8DE9
8E15: BD F0 37     LDA  $37F0,X
8E18: F0 10        BEQ  $8E2A
8E1A: BD D0 37     LDA  $37D0,X
8E1D: 38           SEC  
8E1E: E5 22        SBC  $22
8E20: 9D D0 37     STA  $37D0,X
8E23: 10 05        BPL  $8E2A
8E25: A9 00        LDA  #$00
8E27: 9D F0 37     STA  $37F0,X
8E2A: E8           INX  
8E2B: E8           INX  
8E2C: E0 0C        CPX  #$0C
8E2E: D0 E5        BNE  $8E15
8E30: A5 1D        LDA  $1D
8E32: F0 07        BEQ  $8E3B
8E34: A5 1C        LDA  $1C
8E36: C9 78        CMP  #$78
8E38: F0 AF        BEQ  $8DE9
8E3A: 60           RTS  
8E3B: A5 22        LDA  $22
8E3D: F0 AA        BEQ  $8DE9
8E3F: A5 20        LDA  $20
8E41: C5 1A        CMP  $1A
8E43: D0 1F        BNE  $8E64
8E45: A5 2A        LDA  $2A
8E47: D0 05        BNE  $8E4E
8E49: 85 22        STA  $22
8E4B: 4C 5A A6     JMP  $A65A
8E4E: A5 49        LDA  $49
8E50: F0 08        BEQ  $8E5A
8E52: A2 00        LDX  #$00
8E54: 20 35 95     JSR  $9535
8E57: 4C 8B A6     JMP  $A68B
8E5A: A2 00        LDX  #$00
8E5C: A5 2A        LDA  $2A
8E5E: 20 12 95     JSR  $9512
8E61: 4C 8B A6     JMP  $A68B
8E64: 38           SEC  
8E65: E5 22        SBC  $22
8E67: 29 07        AND  #$07
8E69: 85 20        STA  $20
8E6B: 60           RTS  
8E6C: A9 00        LDA  #$00
8E6E: 85 12        STA  $12
8E70: A9 E0        LDA  #$E0
8E72: 85 13        STA  $13
8E74: A5 12        LDA  $12
8E76: 18           CLC  
8E77: 65 1C        ADC  $1C
8E79: 85 12        STA  $12
8E7B: A5 13        LDA  $13
8E7D: 65 1D        ADC  $1D
8E7F: 85 13        STA  $13
8E81: A0 27        LDY  #$27
8E83: B1 12        LDA  ($12),Y
8E85: 99 A8 7A     STA  $7AA8,Y
8E88: E6 13        INC  $13
8E8A: E6 13        INC  $13
8E8C: B1 12        LDA  ($12),Y
8E8E: 99 D0 7A     STA  $7AD0,Y
8E91: 99 F8 7A     STA  $7AF8,Y
8E94: 99 20 7B     STA  $7B20,Y
8E97: E6 13        INC  $13
8E99: E6 13        INC  $13
8E9B: B1 12        LDA  ($12),Y
8E9D: 99 48 7B     STA  $7B48,Y
8EA0: E6 13        INC  $13
8EA2: E6 13        INC  $13
8EA4: B1 12        LDA  ($12),Y
8EA6: 99 70 7B     STA  $7B70,Y
8EA9: A5 13        LDA  $13
8EAB: 38           SEC  
8EAC: E9 06        SBC  #$06
8EAE: 85 13        STA  $13
8EB0: 88           DEY  
8EB1: 30 03        BMI  $8EB6
8EB3: 4C A2 A6     JMP  $A6A2
8EB6: A9 01        LDA  #$01
8EB8: 85 5D        STA  $5D
8EBA: 60           RTS  
8EBB: A9 3E        LDA  #$3E
8EBD: 85 12        STA  $12
8EBF: A9 1C        LDA  #$1C
8EC1: 85 13        STA  $13
8EC3: A9 98        LDA  #$98
8EC5: 85 10        STA  $10
8EC7: A9 DB        LDA  #$DB
8EC9: 85 11        STA  $11
8ECB: 20 33 91     JSR  $9133
8ECE: A5 37        LDA  $37
8ED0: C9 04        CMP  #$04
8ED2: D0 0B        BNE  $8EDF
8ED4: A9 5B        LDA  #$5B
8ED6: 85 12        STA  $12
8ED8: A9 1C        LDA  #$1C
8EDA: 85 13        STA  $13
8EDC: 4C 06 A7     JMP  $A706
8EDF: A9 49        LDA  #$49
8EE1: 85 12        STA  $12
8EE3: A9 1C        LDA  #$1C
8EE5: 85 13        STA  $13
8EE7: A9 98        LDA  #$98
8EE9: 85 10        STA  $10
8EEB: A9 7B        LDA  #$7B
8EED: 85 11        STA  $11
8EEF: 20 33 91     JSR  $9133
8EF2: 60           RTS  
8EF3: A2 04        LDX  #$04
8EF5: A9 00        LDA  #$00
8EF7: A9 00        LDA  #$00
8EF9: 85 10        STA  $10
8EFB: A9 78        LDA  #$78
8EFD: 85 11        STA  $11
8EFF: 20 ED 90     JSR  $90ED
8F02: A9 DC        LDA  #$DC
8F04: 85 12        STA  $12
8F06: A9 10        LDA  #$10
8F08: 85 13        STA  $13
8F0A: A9 00        LDA  #$00
8F0C: 85 10        STA  $10
8F0E: A9 48        LDA  #$48
8F10: 85 11        STA  $11
8F12: A9 DD        LDA  #$DD
8F14: 85 19        STA  $19
8F16: 20 19 91     JSR  $9119
8F19: A9 DD        LDA  #$DD
8F1B: 85 12        STA  $12
8F1D: A9 14        LDA  #$14
8F1F: 85 13        STA  $13
8F21: A9 FF        LDA  #$FF
8F23: 85 10        STA  $10
8F25: A9 77        LDA  #$77
8F27: 85 11        STA  $11
8F29: 20 33 91     JSR  $9133
8F2C: A9 00        LDA  #$00
8F2E: 8D 21 D0     STA  $D021
8F31: A9 06        LDA  #$06
8F33: 8D 22 D0     STA  $D022
8F36: A9 01        LDA  #$01
8F38: 8D 23 D0     STA  $D023
8F3B: A9 00        LDA  #$00
8F3D: 85 10        STA  $10
8F3F: A9 D8        LDA  #$D8
8F41: 85 11        STA  $11
8F43: A2 03        LDX  #$03
8F45: A9 0A        LDA  #$0A
8F47: 20 ED 90     JSR  $90ED
8F4A: A9 58        LDA  #$58
8F4C: 85 10        STA  $10
8F4E: A9 7A        LDA  #$7A
8F50: 85 11        STA  $11
8F52: A2 02        LDX  #$02
8F54: A9 00        LDA  #$00
8F56: 20 ED 90     JSR  $90ED
8F59: A2 07        LDX  #$07
8F5B: A9 80        LDA  #$80
8F5D: 85 81        STA  $81
8F5F: A9 DA        LDA  #$DA
8F61: 85 82        STA  $82
8F63: 8A           TXA  
8F64: A0 28        LDY  #$28
8F66: 91 81        STA  ($81),Y
8F68: 88           DEY  
8F69: 10 FB        BPL  $8F66
8F6B: CA           DEX  
8F6C: F0 0E        BEQ  $8F7C
8F6E: A5 81        LDA  $81
8F70: 18           CLC  
8F71: 69 28        ADC  #$28
8F73: 85 81        STA  $81
8F75: 90 EC        BCC  $8F63
8F77: E6 82        INC  $82
8F79: 4C 82 A7     JMP  $A782
8F7C: A9 50        LDA  #$50
8F7E: 85 81        STA  $81
8F80: A9 DB        LDA  #$DB
8F82: 85 82        STA  $82
8F84: A0 67        LDY  #$67
8F86: A9 01        LDA  #$01
8F88: 91 81        STA  ($81),Y
8F8A: 88           DEY  
8F8B: D0 FB        BNE  $8F88
8F8D: A9 FF        LDA  #$FF
8F8F: 85 19        STA  $19
8F91: A9 A9        LDA  #$A9
8F93: 85 12        STA  $12
8F95: A9 16        LDA  #$16
8F97: 85 13        STA  $13
8F99: A9 52        LDA  #$52
8F9B: 85 10        STA  $10
8F9D: A9 7B        LDA  #$7B
8F9F: 85 11        STA  $11
8FA1: 20 19 91     JSR  $9119
8FA4: A9 FF        LDA  #$FF
8FA6: 85 19        STA  $19
8FA8: A9 80        LDA  #$80
8FAA: 85 12        STA  $12
8FAC: A9 16        LDA  #$16
8FAE: 85 13        STA  $13
8FB0: A9 7A        LDA  #$7A
8FB2: 85 10        STA  $10
8FB4: A9 7B        LDA  #$7B
8FB6: 85 11        STA  $11
8FB8: 20 19 91     JSR  $9119
8FBB: A9 95        LDA  #$95
8FBD: 85 12        STA  $12
8FBF: A9 16        LDA  #$16
8FC1: 85 13        STA  $13
8FC3: A9 A2        LDA  #$A2
8FC5: 85 10        STA  $10
8FC7: A9 7B        LDA  #$7B
8FC9: 85 11        STA  $11
8FCB: 20 19 91     JSR  $9119
8FCE: A9 9B        LDA  #$9B
8FD0: 8D 14 03     STA  $0314
8FD3: A9 A8        LDA  #$A8
8FD5: 8D 15 03     STA  $0315
8FD8: A9 AA        LDA  #$AA
8FDA: 8D 12 D0     STA  $D012
8FDD: A9 83        LDA  #$83
8FDF: 85 89        STA  $89
8FE1: A9 7A        LDA  #$7A
8FE3: 85 8A        STA  $8A
8FE5: A9 00        LDA  #$00
8FE7: 85 6B        STA  $6B
8FE9: 85 18        STA  $18
8FEB: 85 80        STA  $80
8FED: 58           CLI  
8FEE: 60           RTS  
8FEF: A9 AC        LDA  #$AC
8FF1: 85 10        STA  $10
8FF3: A9 7A        LDA  #$7A
8FF5: 85 11        STA  $11
8FF7: A9 B9        LDA  #$B9
8FF9: 85 12        STA  $12
8FFB: A9 16        LDA  #$16
8FFD: 85 13        STA  $13
8FFF: 20 33 91     JSR  $9133
9002: A9 FC        LDA  #$FC
9004: 85 10        STA  $10
9006: A9 7A        LDA  #$7A
9008: 85 11        STA  $11
900A: A9 C7        LDA  #$C7
900C: 85 12        STA  $12
900E: A9 16        LDA  #$16
9010: 85 13        STA  $13
9012: 20 33 91     JSR  $9133
9015: A9 4C        LDA  #$4C
9017: 85 10        STA  $10
9019: A9 7B        LDA  #$7B
901B: 85 11        STA  $11
901D: A9 D1        LDA  #$D1
901F: 85 12        STA  $12
9021: A9 16        LDA  #$16
9023: 85 13        STA  $13
9025: 20 33 91     JSR  $9133
9028: A9 9C        LDA  #$9C
902A: 85 10        STA  $10
902C: A9 7B        LDA  #$7B
902E: 85 11        STA  $11
9030: A9 DC        LDA  #$DC
9032: 85 12        STA  $12
9034: A9 16        LDA  #$16
9036: 85 13        STA  $13
9038: 20 33 91     JSR  $9133
903B: A0 0A        LDY  #$0A
903D: A9 04        LDA  #$04
903F: 99 4C DB     STA  $DB4C,Y
9042: 88           DEY  
9043: 10 FA        BPL  $903F
9045: A9 FF        LDA  #$FF
9047: 8D 01 C6     STA  $C601
904A: 8D 02 C6     STA  $C602
904D: A9 00        LDA  #$00
904F: 8D 00 C6     STA  $C600
9052: 60           RTS  
9053: A9 AC        LDA  #$AC
9055: 85 10        STA  $10
9057: A9 7A        LDA  #$7A
9059: 85 11        STA  $11
905B: A0 0F        LDY  #$0F
905D: A9 00        LDA  #$00
905F: 91 10        STA  ($10),Y
9061: 88           DEY  
9062: 10 FB        BPL  $905F
9064: A5 10        LDA  $10
9066: C9 9C        CMP  #$9C
9068: F0 0C        BEQ  $9076
906A: 18           CLC  
906B: 69 50        ADC  #$50
906D: 85 10        STA  $10
906F: 90 EA        BCC  $905B
9071: E6 11        INC  $11
9073: 4C 7A A8     JMP  $A87A
9076: A9 00        LDA  #$00
9078: 8D 01 C6     STA  $C601
907B: 60           RTS  
907C: D8           CLD  
907D: AD 0D DC     LDA  $DC0D
9080: 29 01        AND  #$01
9082: D0 20        BNE  $90A4
9084: AD 19 D0     LDA  $D019
9087: 29 01        AND  #$01
9089: D0 03        BNE  $908E
908B: 4C 8A 89     JMP  $898A
908E: A5 18        LDA  $18
9090: F0 27        BEQ  $90B9
9092: A9 FE        LDA  #$FE
9094: 8D 00 DC     STA  $DC00
9097: AD 01 DC     LDA  $DC01
909A: C9 EF        CMP  #$EF
909C: D0 03        BNE  $90A1
909E: 4C AF AA     JMP  $AAAF
90A1: 4C 88 AA     JMP  $AA88
90A4: 4C 8A 89     JMP  $898A
90A7: D8           CLD  
90A8: AD 0D DC     LDA  $DC0D
90AB: 29 01        AND  #$01
90AD: D0 F5        BNE  $90A4
90AF: AD 19 D0     LDA  $D019
90B2: 29 01        AND  #$01
90B4: D0 03        BNE  $90B9
90B6: 4C 8A 89     JMP  $898A
90B9: A5 18        LDA  $18
90BB: D0 16        BNE  $90D3
90BD: A9 EC        LDA  #$EC
90BF: 8D 18 D0     STA  $D018
90C2: A9 01        LDA  #$01
90C4: 85 18        STA  $18
90C6: A9 FE        LDA  #$FE
90C8: 8D 12 D0     STA  $D012
90CB: A9 01        LDA  #$01
90CD: 8D 19 D0     STA  $D019
90D0: 4C 8A 89     JMP  $898A
90D3: AD 01 C6     LDA  $C601
90D6: F0 08        BEQ  $90E0
90D8: CE 02 C6     DEC  $C602
90DB: D0 03        BNE  $90E0
90DD: 20 72 A8     JSR  $A872
90E0: A9 FE        LDA  #$FE
90E2: 8D 00 DC     STA  $DC00
90E5: AD 01 DC     LDA  $DC01
90E8: C9 FF        CMP  #$FF
90EA: D0 07        BNE  $90F3
90EC: A2 00        LDX  #$00
90EE: 86 6B        STX  $6B
90F0: 4C 88 AA     JMP  $AA88
90F3: AD 11 D0     LDA  $D011
90F6: 09 10        ORA  #$10
90F8: 8D 11 D0     STA  $D011
90FB: A9 00        LDA  #$00
90FD: 85 6E        STA  $6E
90FF: AD 01 DC     LDA  $DC01
9102: C9 CF        CMP  #$CF
9104: 01 BF        ORA  ($BF,X)
9106: F0 1D        BEQ  $9125
9108: A0 00        LDY  #$00
910A: 8C 00 C6     STY  $C600
910D: C9 DF        CMP  #$DF
910F: F0 4D        BEQ  $915E
9111: C9 EF        CMP  #$EF
9113: D0 0D        BNE  $9122
9115: A5 6B        LDA  $6B
9117: D0 09        BNE  $9122
9119: 78           SEI  
911A: A9 1B        LDA  #$1B
911C: 8D 11 D0     STA  $D011
911F: 4C 3A 81     JMP  $813A
9122: 4C 88 AA     JMP  $AA88
9125: A5 6B        LDA  $6B
9127: F0 03        BEQ  $912C
9129: 4C 88 AA     JMP  $AA88
912C: A5 6C        LDA  $6C
912E: C9 03        CMP  #$03
9130: D0 08        BNE  $913A
9132: EE 00 C6     INC  $C600
9135: 10 03        BPL  $913A
9137: 20 0E A8     JSR  $A80E
913A: A9 00        LDA  #$00
913C: A8           TAY  
913D: 91 89        STA  ($89),Y
913F: A5 89        LDA  $89
9141: C9 73        CMP  #$73
9143: D0 09        BNE  $914E
9145: A9 83        LDA  #$83
9147: 85 89        STA  $89
9149: C6 8A        DEC  $8A
914B: 4C 74 A9     JMP  $A974
914E: 18           CLC  
914F: 69 50        ADC  #$50
9151: 85 89        STA  $89
9153: 90 02        BCC  $9157
9155: E6 8A        INC  $8A
9157: A9 7D        LDA  #$7D
9159: 91 89        STA  ($89),Y
915B: 4C 84 AA     JMP  $AA84
915E: A5 6B        LDA  $6B
9160: F0 03        BEQ  $9165
9162: 4C 88 AA     JMP  $AA88
9165: A5 89        LDA  $89
9167: C9 83        CMP  #$83
9169: D0 7A        BNE  $91E5
916B: A5 6C        LDA  $6C
916D: D0 18        BNE  $9187
916F: A9 49        LDA  #$49
9171: 85 12        STA  $12
9173: A9 17        LDA  #$17
9175: 85 13        STA  $13
9177: A9 9C        LDA  #$9C
9179: 85 10        STA  $10
917B: A9 7A        LDA  #$7A
917D: 85 11        STA  $11
917F: 20 33 91     JSR  $9133
9182: E6 6C        INC  $6C
9184: 4C 84 AA     JMP  $AA84
9187: C9 01        CMP  #$01
9189: D0 1C        BNE  $91A7
918B: A9 52        LDA  #$52
918D: 85 12        STA  $12
918F: A9 17        LDA  #$17
9191: 85 13        STA  $13
9193: A9 9C        LDA  #$9C
9195: 85 10        STA  $10
9197: A9 7A        LDA  #$7A
9199: 85 11        STA  $11
919B: A9 FF        LDA  #$FF
919D: 85 19        STA  $19
919F: 20 33 91     JSR  $9133
91A2: E6 6C        INC  $6C
91A4: 4C 84 AA     JMP  $AA84
91A7: C9 02        CMP  #$02
91A9: D0 1C        BNE  $91C7
91AB: A9 5E        LDA  #$5E
91AD: 85 12        STA  $12
91AF: A9 17        LDA  #$17
91B1: 85 13        STA  $13
91B3: A9 9C        LDA  #$9C
91B5: 85 10        STA  $10
91B7: A9 7A        LDA  #$7A
91B9: 85 11        STA  $11
91BB: A9 FF        LDA  #$FF
91BD: 85 19        STA  $19
91BF: 20 33 91     JSR  $9133
91C2: E6 6C        INC  $6C
91C4: 4C 84 AA     JMP  $AA84
91C7: A9 42        LDA  #$42
91C9: 85 12        STA  $12
91CB: A9 17        LDA  #$17
91CD: 85 13        STA  $13
91CF: A9 9C        LDA  #$9C
91D1: 85 10        STA  $10
91D3: A9 7A        LDA  #$7A
91D5: 85 11        STA  $11
91D7: A9 FF        LDA  #$FF
91D9: 85 19        STA  $19
91DB: 20 33 91     JSR  $9133
91DE: A9 00        LDA  #$00
91E0: 85 6C        STA  $6C
91E2: 4C 84 AA     JMP  $AA84
91E5: C9 D3        CMP  #$D3
91E7: D0 29        BNE  $9212
91E9: AD EF 7A     LDA  $7AEF
91EC: C9 1F        CMP  #$1F
91EE: F0 08        BEQ  $91F8
91F0: EE EF 7A     INC  $7AEF
91F3: E6 63        INC  $63
91F5: 4C 24 AA     JMP  $AA24
91F8: CE EF 7A     DEC  $7AEF
91FB: CE EF 7A     DEC  $7AEF
91FE: CE EF 7A     DEC  $7AEF
9201: C6 63        DEC  $63
9203: C6 63        DEC  $63
9205: C6 63        DEC  $63
9207: AD EF 7A     LDA  $7AEF
920A: 38           SEC  
920B: E9 1C        SBC  #$1C
920D: 85 37        STA  $37
920F: 4C 84 AA     JMP  $AA84
9212: C9 23        CMP  #$23
9214: D0 17        BNE  $922D
9216: AD 3F 7B     LDA  $7B3F
9219: C9 1C        CMP  #$1C
921B: F0 08        BEQ  $9225
921D: CE 3F 7B     DEC  $7B3F
9220: C6 64        DEC  $64
9222: 4C 84 AA     JMP  $AA84
9225: EE 3F 7B     INC  $7B3F
9228: E6 64        INC  $64
922A: 4C 84 AA     JMP  $AA84
922D: AD 75 7B     LDA  $7B75
9230: C9 0B        CMP  #$0B
9232: D0 1B        BNE  $924F
9234: A9 71        LDA  #$71
9236: 85 12        STA  $12
9238: A9 17        LDA  #$17
923A: 85 13        STA  $13
923C: A9 75        LDA  #$75
923E: 85 10        STA  $10
9240: A9 7B        LDA  #$7B
9242: 85 11        STA  $11
9244: 20 33 91     JSR  $9133
9247: A9 01        LDA  #$01
9249: 8D 07 37     STA  $3707
924C: 4C 84 AA     JMP  $AA84
924F: A9 68        LDA  #$68
9251: 85 12        STA  $12
9253: A9 17        LDA  #$17
9255: 85 13        STA  $13
9257: A9 75        LDA  #$75
9259: 85 10        STA  $10
925B: A9 7B        LDA  #$7B
925D: 85 11        STA  $11
925F: 20 33 91     JSR  $9133
9262: A9 00        LDA  #$00
9264: 8D 07 37     STA  $3707
9267: A9 01        LDA  #$01
9269: 85 6B        STA  $6B
926B: A9 00        LDA  #$00
926D: 85 18        STA  $18
926F: A9 E2        LDA  #$E2
9271: 8D 18 D0     STA  $D018
9274: A9 01        LDA  #$01
9276: 8D 19 D0     STA  $D019
9279: A9 AA        LDA  #$AA
927B: 8D 12 D0     STA  $D012
927E: E6 6D        INC  $6D
9280: D0 1E        BNE  $92A0
9282: A5 6E        LDA  $6E
9284: 18           CLC  
9285: 69 04        ADC  #$04
9287: 85 6E        STA  $6E
9289: 10 15        BPL  $92A0
928B: A5 80        LDA  $80
928D: D0 09        BNE  $9298
928F: 20 C0 AA     JSR  $AAC0
9292: 20 C0 AA     JSR  $AAC0
9295: 4C BD AA     JMP  $AABD
9298: AD 11 D0     LDA  $D011
929B: 29 6F        AND  #$6F
929D: 8D 11 D0     STA  $D011
92A0: 4C 8A 89     JMP  $898A
92A3: A9 FF        LDA  #$FF
92A5: 85 10        STA  $10
92A7: A9 7A        LDA  #$7A
92A9: 85 11        STA  $11
92AB: A2 01        LDX  #$01
92AD: A9 00        LDA  #$00
92AF: 20 ED 90     JSR  $90ED
92B2: A9 E8        LDA  #$E8
92B4: 85 12        STA  $12
92B6: A9 16        LDA  #$16
92B8: 85 13        STA  $13
92BA: A9 80        LDA  #$80
92BC: 85 10        STA  $10
92BE: A9 7A        LDA  #$7A
92C0: 85 11        STA  $11
92C2: 20 33 91     JSR  $9133
92C5: A5 6C        LDA  $6C
92C7: D0 0B        BNE  $92D4
92C9: A9 42        LDA  #$42
92CB: 85 12        STA  $12
92CD: A9 17        LDA  #$17
92CF: 85 13        STA  $13
92D1: 4C 17 AB     JMP  $AB17
92D4: C9 01        CMP  #$01
92D6: D0 0B        BNE  $92E3
92D8: A9 49        LDA  #$49
92DA: 85 12        STA  $12
92DC: A9 17        LDA  #$17
92DE: 85 13        STA  $13
92E0: 4C 17 AB     JMP  $AB17
92E3: C9 02        CMP  #$02
92E5: D0 0B        BNE  $92F2
92E7: A9 52        LDA  #$52
92E9: 85 12        STA  $12
92EB: A9 17        LDA  #$17
92ED: 85 13        STA  $13
92EF: 4C 17 AB     JMP  $AB17
92F2: A9 5E        LDA  #$5E
92F4: 85 12        STA  $12
92F6: A9 17        LDA  #$17
92F8: 85 13        STA  $13
92FA: A9 9C        LDA  #$9C
92FC: 85 10        STA  $10
92FE: A9 7A        LDA  #$7A
9300: 85 11        STA  $11
9302: A9 FF        LDA  #$FF
9304: 85 19        STA  $19
9306: 20 33 91     JSR  $9133
9309: A5 63        LDA  $63
930B: 18           CLC  
930C: 69 1C        ADC  #$1C
930E: 8D EF 7A     STA  $7AEF
9311: A5 64        LDA  $64
9313: 18           CLC  
9314: 69 1B        ADC  #$1B
9316: 8D 3F 7B     STA  $7B3F
9319: AD 07 37     LDA  $3707
931C: D0 0B        BNE  $9329
931E: A9 68        LDA  #$68
9320: 85 12        STA  $12
9322: A9 17        LDA  #$17
9324: 85 13        STA  $13
9326: 4C 4E AB     JMP  $AB4E
9329: A9 71        LDA  #$71
932B: 85 12        STA  $12
932D: A9 17        LDA  #$17
932F: 85 13        STA  $13
9331: A9 75        LDA  #$75
9333: 85 10        STA  $10
9335: A9 7B        LDA  #$7B
9337: 85 11        STA  $11
9339: 20 33 91     JSR  $9133
933C: A9 C6        LDA  #$C6
933E: 8D 14 03     STA  $0314
9341: A9 A8        LDA  #$A8
9343: 8D 15 03     STA  $0315
9346: A9 01        LDA  #$01
9348: 85 80        STA  $80
934A: 85 6B        STA  $6B
934C: A9 1E        LDA  #$1E
934E: 85 6E        STA  $6E
9350: 60           RTS  
9351: A2 44        LDX  #$44
9353: A0 0A        LDY  #$0A
9355: BD AF 19     LDA  $19AF,X
9358: 99 00 36     STA  $3600,Y
935B: BD B0 19     LDA  $19B0,X
935E: 99 01 36     STA  $3601,Y
9361: 8A           TXA  
9362: 38           SEC  
9363: E9 0C        SBC  #$0C
9365: AA           TAX  
9366: 88           DEY  
9367: 88           DEY  
9368: 10 EB        BPL  $9355
936A: 60           RTS  
936B: A5 37        LDA  $37
936D: 0A           ASL  
936E: A8           TAY  
936F: B9 00 36     LDA  $3600,Y
9372: 85 79        STA  $79
9374: B9 01 36     LDA  $3601,Y
9377: 85 7A        STA  $7A
9379: A9 19        LDA  #$19
937B: 85 8A        STA  $8A
937D: 20 C1 AB     JSR  $ABC1
9380: 60           RTS  
9381: A5 37        LDA  $37
9383: 0A           ASL  
9384: 0A           ASL  
9385: 85 80        STA  $80
9387: 0A           ASL  
9388: 65 80        ADC  $80
938A: 85 80        STA  $80
938C: A5 6C        LDA  $6C
938E: 0A           ASL  
938F: 65 80        ADC  $80
9391: A8           TAY  
9392: B9 AF 19     LDA  $19AF,Y
9395: 85 79        STA  $79
9397: B9 B0 19     LDA  $19B0,Y
939A: 85 7A        STA  $7A
939C: A9 48        LDA  #$48
939E: 85 8A        STA  $8A
93A0: 20 C1 AB     JSR  $ABC1
93A3: 60           RTS  
93A4: A9 00        LDA  #$00
93A6: 85 74        STA  $74
93A8: A9 78        LDA  #$78
93AA: 85 7C        STA  $7C
93AC: A5 8A        LDA  $8A
93AE: 85 7B        STA  $7B
93B0: 20 DC AB     JSR  $ABDC
93B3: A9 6C        LDA  #$6C
93B5: 85 7C        STA  $7C
93B7: A5 8A        LDA  $8A
93B9: 85 7B        STA  $7B
93BB: 20 DC AB     JSR  $ABDC
93BE: 60           RTS  
93BF: A5 74        LDA  $74
93C1: D0 04        BNE  $93C7
93C3: A5 79        LDA  $79
93C5: F0 6C        BEQ  $9433
93C7: A5 37        LDA  $37
93C9: F0 08        BEQ  $93D3
93CB: C9 03        CMP  #$03
93CD: F0 04        BEQ  $93D3
93CF: A9 81        LDA  #$81
93D1: D0 02        BNE  $93D5
93D3: A9 82        LDA  #$82
93D5: 85 8C        STA  $8C
93D7: 86 88        STX  $88
93D9: 08           PHP  
93DA: 78           SEI  
93DB: A5 79        LDA  $79
93DD: 85 31        STA  $31
93DF: A9 00        LDA  #$00
93E1: 85 32        STA  $32
93E3: A9 00        LDA  #$00
93E5: 85 33        STA  $33
93E7: A9 1B        LDA  #$1B
93E9: 85 40        STA  $40
93EB: A9 02        LDA  #$02
93ED: 85 30        STA  $30
93EF: A5 7C        LDA  $7C
93F1: 85 2F        STA  $2F
93F3: A5 7B        LDA  $7B
93F5: 85 2E        STA  $2E
93F7: 20 44 A0     JSR  $A044
93FA: A0 02        LDY  #$02
93FC: A5 8C        LDA  $8C
93FE: 91 2E        STA  ($2E),Y
9400: A5 2E        LDA  $2E
9402: 18           CLC  
9403: 69 03        ADC  #$03
9405: 85 2E        STA  $2E
9407: A5 7A        LDA  $7A
9409: 85 31        STA  $31
940B: 20 44 A0     JSR  $A044
940E: 28           PLP  
940F: A5 7C        LDA  $7C
9411: 85 72        STA  $72
9413: A9 D8        LDA  #$D8
9415: 85 7C        STA  $7C
9417: A9 01        LDA  #$01
9419: A0 04        LDY  #$04
941B: 91 7B        STA  ($7B),Y
941D: 88           DEY  
941E: 10 FB        BPL  $941B
9420: A5 74        LDA  $74
9422: D0 04        BNE  $9428
9424: A5 79        LDA  $79
9426: F0 06        BEQ  $942E
9428: A0 02        LDY  #$02
942A: A9 05        LDA  #$05
942C: 91 7B        STA  ($7B),Y
942E: A5 72        LDA  $72
9430: 85 7C        STA  $7C
9432: 60           RTS  
9433: A0 03        LDY  #$03
9435: B9 22 21     LDA  $2122,Y
9438: 91 7B        STA  ($7B),Y
943A: 88           DEY  
943B: 10 F8        BPL  $9435
943D: 30 D0        BMI  $940F
943F: A5 3E        LDA  $3E
9441: 38           SEC  
9442: E9 0A        SBC  #$0A
9444: AA           TAX  
9445: BD 6D 1C     LDA  $1C6D,X
9448: 85 84        STA  $84
944A: A5 2A        LDA  $2A
944C: 85 80        STA  $80
944E: 20 0E AD     JSR  $AD0E
9451: A5 83        LDA  $83
9453: 85 50        STA  $50
9455: A9 52        LDA  #$52
9457: 38           SEC  
9458: E5 3E        SBC  $3E
945A: AA           TAX  
945B: BD 6D 1C     LDA  $1C6D,X
945E: 85 84        STA  $84
9460: A5 2A        LDA  $2A
9462: 85 80        STA  $80
9464: 20 0E AD     JSR  $AD0E
9467: A5 83        LDA  $83
9469: 85 51        STA  $51
946B: A9 FF        LDA  #$FF
946D: 85 55        STA  $55
946F: A9 00        LDA  #$00
9471: 85 56        STA  $56
9473: A5 37        LDA  $37
9475: C9 01        CMP  #$01
9477: F0 2C        BEQ  $94A5
9479: C9 04        CMP  #$04
947B: F0 0F        BEQ  $948C
947D: AD E4 37     LDA  $37E4
9480: 18           CLC  
9481: 69 0A        ADC  #$0A
9483: 85 57        STA  $57
9485: A5 51        LDA  $51
9487: 0A           ASL  
9488: 0A           ASL  
9489: 85 51        STA  $51
948B: 60           RTS  
948C: A5 51        LDA  $51
948E: 4A           LSR  
948F: 85 51        STA  $51
9491: 4A           LSR  
9492: 18           CLC  
9493: 65 51        ADC  $51
9495: 85 51        STA  $51
9497: AD 4B 37     LDA  $374B
949A: A5 51        LDA  $51
949C: C9 15        CMP  #$15
949E: 90 04        BCC  $94A4
94A0: A9 15        LDA  #$15
94A2: 85 51        STA  $51
94A4: 60           RTS  
94A5: A9 6F        LDA  #$6F
94A7: 8D F6 37     STA  $37F6
94AA: A5 4B        LDA  $4B
94AC: 30 3E        BMI  $94EC
94AE: AD D6 37     LDA  $37D6
94B1: 8D D4 37     STA  $37D4
94B4: AD DA 37     LDA  $37DA
94B7: 8D D6 37     STA  $37D6
94BA: AD EA 37     LDA  $37EA
94BD: 18           CLC  
94BE: 69 10        ADC  #$10
94C0: 8D E6 37     STA  $37E6
94C3: AD E4 37     LDA  $37E4
94C6: 18           CLC  
94C7: 69 10        ADC  #$10
94C9: 85 57        STA  $57
94CB: A9 00        LDA  #$00
94CD: 8D FA 37     STA  $37FA
94D0: A9 5B        LDA  #$5B
94D2: 8D F4 37     STA  $37F4
94D5: A9 5C        LDA  #$5C
94D7: 8D F8 37     STA  $37F8
94DA: AD D8 37     LDA  $37D8
94DD: 18           CLC  
94DE: 69 18        ADC  #$18
94E0: 8D D8 37     STA  $37D8
94E3: A5 58        LDA  $58
94E5: 85 5B        STA  $5B
94E7: A5 59        LDA  $59
94E9: 4A           LSR  
94EA: 66 5B        ROR  $5B
94EC: A9 00        LDA  #$00
94EE: 85 5A        STA  $5A
94F0: 60           RTS  
94F1: 38           SEC  
94F2: E9 0E        SBC  #$0E
94F4: 4A           LSR  
94F5: 4A           LSR  
94F6: 85 80        STA  $80
94F8: A9 00        LDA  #$00
94FA: 85 82        STA  $82
94FC: 85 83        STA  $83
94FE: 85 81        STA  $81
9500: A2 08        LDX  #$08
9502: 46 84        LSR  $84
9504: 90 0D        BCC  $9513
9506: 18           CLC  
9507: A5 82        LDA  $82
9509: 65 80        ADC  $80
950B: 85 82        STA  $82
950D: A5 83        LDA  $83
950F: 65 81        ADC  $81
9511: 85 83        STA  $83
9513: 06 80        ASL  $80
9515: 26 81        ROL  $81
9517: CA           DEX  
9518: D0 E8        BNE  $9502
951A: 60           RTS  
951B: 60           RTS  
951C: A5 4B        LDA  $4B
951E: 10 16        BPL  $9536
9520: A5 49        LDA  $49
9522: 30 F7        BMI  $951B
9524: A9 FF        LDA  #$FF
9526: 85 49        STA  $49
9528: A2 00        LDX  #$00
952A: A5 37        LDA  $37
952C: C9 04        CMP  #$04
952E: F0 03        BEQ  $9533
9530: 20 6B 95     JSR  $956B
9533: 20 81 9C     JSR  $9C81
9536: A5 49        LDA  $49
9538: 30 E1        BMI  $951B
953A: F0 DF        BEQ  $951B
953C: C6 52        DEC  $52
953E: D0 29        BNE  $9569
9540: A4 37        LDY  $37
9542: B9 B5 1C     LDA  $1CB5,Y
9545: 85 52        STA  $52
9547: 18           CLC  
9548: A5 50        LDA  $50
954A: 65 55        ADC  $55
954C: 85 50        STA  $50
954E: A5 55        LDA  $55
9550: 49 FF        EOR  #$FF
9552: 85 7F        STA  $7F
9554: 38           SEC  
9555: A5 50        LDA  $50
9557: E5 7F        SBC  $7F
9559: 85 50        STA  $50
955B: C9 FF        CMP  #$FF
955D: D0 0A        BNE  $9569
955F: A9 00        LDA  #$00
9561: 85 50        STA  $50
9563: A5 55        LDA  $55
9565: 49 FF        EOR  #$FF
9567: 85 55        STA  $55
9569: A5 37        LDA  $37
956B: C9 04        CMP  #$04
956D: F0 28        BEQ  $9597
956F: C9 05        CMP  #$05
9571: F0 24        BEQ  $9597
9573: A5 50        LDA  $50
9575: CF           ???  
9576: 03           ???  
9577: 4A           LSR  
9578: C9 02        CMP  #$02
957A: 90 02        BCC  $957E
957C: A9 02        LDA  #$02
957E: 85 80        STA  $80
9580: A5 55        LDA  $55
9582: 10 0B        BPL  $958F
9584: 45 80        EOR  $80
9586: 18           CLC  
9587: 69 4C        ADC  #$4C
9589: 8D F0 37     STA  $37F0
958C: 4C B4 AD     JMP  $ADB4
958F: A5 80        LDA  $80
9591: 18           CLC  
9592: 69 4B        ADC  #$4B
9594: 8D F0 37     STA  $37F0
9597: A5 55        LDA  $55
9599: 0A           ASL  
959A: 08           PHP  
959B: 18           CLC  
959C: A5 53        LDA  $53
959E: 65 50        ADC  $50
95A0: 85 53        STA  $53
95A2: CF           ???  
95A3: 05 4A        ORA  $4A
95A5: 45 55        EOR  $55
95A7: 85 82        STA  $82
95A9: A5 37        LDA  $37
95AB: C9 01        CMP  #$01
95AD: F0 28        BEQ  $95D7
95AF: C9 05        CMP  #$05
95B1: F0 24        BEQ  $95D7
95B3: A5 82        LDA  $82
95B5: 28           PLP  
95B6: 6D E0 37     ADC  $37E0
95B9: C9 18        CMP  #$18
95BB: B0 08        BCS  $95C5
95BD: 48           PHA  
95BE: 20 53 B0     JSR  $B053
95C1: 68           PLA  
95C2: 4C 1F AE     JMP  $AE1F
95C5: 48           PHA  
95C6: AD F6 37     LDA  $37F6
95C9: C9 73        CMP  #$73
95CB: D0 03        BNE  $95D0
95CD: 20 53 B0     JSR  $B053
95D0: 68           PLA  
95D1: 8D E0 37     STA  $37E0
95D4: 4C 1F AE     JMP  $AE1F
95D7: A5 82        LDA  $82
95D9: 28           PLP  
95DA: 6D E8 37     ADC  $37E8
95DD: C9 28        CMP  #$28
95DF: 90 2D        BCC  $960E
95E1: 85 80        STA  $80
95E3: 38           SEC  
95E4: ED E8 37     SBC  $37E8
95E7: 85 81        STA  $81
95E9: A5 80        LDA  $80
95EB: 8D E8 37     STA  $37E8
95EE: AD EA 37     LDA  $37EA
95F1: 18           CLC  
95F2: 65 81        ADC  $81
95F4: 8D EA 37     STA  $37EA
95F7: AD E4 37     LDA  $37E4
95FA: 18           CLC  
95FB: 65 81        ADC  $81
95FD: 8D E4 37     STA  $37E4
9600: A6 37        LDX  $37
9602: E0 04        CPX  #$04
9604: D0 0B        BNE  $9611
9606: AE E2 37     LDX  $37E2
9609: EC E0 37     CPX  $37E0
960C: 90 07        BCC  $9615
960E: 4C 90 AE     JMP  $AE90
9611: C5 57        CMP  $57
9613: 90 F9        BCC  $960E
9615: A9 FE        LDA  #$FE
9617: 85 49        STA  $49
9619: 20 81 9C     JSR  $9C81
961C: A9 00        LDA  #$00
961E: 85 D0        STA  $D0
9620: 20 C5 B0     JSR  $B0C5
9623: A5 37        LDA  $37
9625: C9 01        CMP  #$01
9627: D0 03        BNE  $962C
9629: 20 31 B0     JSR  $B031
962C: A5 37        LDA  $37
962E: C9 05        CMP  #$05
9630: D0 38        BNE  $966A
9632: A9 10        LDA  #$10
9634: AC 02 37     LDY  $3702
9637: D0 29        BNE  $9662
9639: AD F0 37     LDA  $37F0
963C: D0 08        BNE  $9646
963E: A9 01        LDA  #$01
9640: 8D 02 37     STA  $3702
9643: 4C 4B AE     JMP  $AE4B
9646: AD B4 37     LDA  $37B4
9649: 6A           ROR  
964A: AD D0 37     LDA  $37D0
964D: 6A           ROR  
964E: 85 80        STA  $80
9650: AD D8 37     LDA  $37D8
9653: 4A           LSR  
9654: C5 80        CMP  $80
9656: B0 08        BCS  $9660
9658: A9 01        LDA  #$01
965A: 8D 02 37     STA  $3702
965D: 4C 4B AE     JMP  $AE4B
9660: A9 11        LDA  #$11
9662: 78           SEI  
9663: 20 AA B4     JSR  $B4AA
9666: 58           CLI  
9667: 4C 90 AE     JMP  $AE90
966A: 78           SEI  
966B: A9 01        LDA  #$01
966D: 20 AA B4     JSR  $B4AA
9670: 58           CLI  
9671: A5 37        LDA  $37
9673: C9 05        CMP  #$05
9675: D0 03        BNE  $967A
9677: 20 A0 B0     JSR  $B0A0
967A: A5 53        LDA  $53
967C: 29 1F        AND  #$1F
967E: 85 53        STA  $53
9680: 4C C4 AE     JMP  $AEC4
9683: 4C 4B AF     JMP  $AF4B
9686: AD D4 37     LDA  $37D4
9689: 18           CLC  
968A: 65 22        ADC  $22
968C: 8D D4 37     STA  $37D4
968F: AD D8 37     LDA  $37D8
9692: 18           CLC  
9693: 65 22        ADC  $22
9695: 8D D8 37     STA  $37D8
9698: AD DA 37     LDA  $37DA
969B: 18           CLC  
969C: 65 22        ADC  $22
969E: 8D DA 37     STA  $37DA
96A1: 28           PLP  
96A2: 4C 4B AF     JMP  $AF4B
96A5: A5 49        LDA  $49
96A7: 30 DA        BMI  $9683
96A9: C9 55        CMP  #$55
96AB: F0 D6        BEQ  $9683
96AD: A5 56        LDA  $56
96AF: 0A           ASL  
96B0: 08           PHP  
96B1: 18           CLC  
96B2: A5 54        LDA  $54
96B4: 65 51        ADC  $51
96B6: 85 54        STA  $54
96B8: CF           ???  
96B9: 04           ???  
96BA: 4A           LSR  
96BB: 85 22        STA  $22
96BD: A6 37        LDX  $37
96BF: E0 05        CPX  #$05
96C1: F0 C2        BEQ  $9685
96C3: C9 00        CMP  #$00
96C5: F0 0E        BEQ  $96D5
96C7: A5 20        LDA  $20
96C9: 38           SEC  
96CA: E5 22        SBC  $22
96CC: 10 FB        BPL  $96C9
96CE: 18           CLC  
96CF: 65 22        ADC  $22
96D1: 29 07        AND  #$07
96D3: 85 1A        STA  $1A
96D5: A5 37        LDA  $37
96D7: C9 01        CMP  #$01
96D9: D0 3C        BNE  $9717
96DB: A5 58        LDA  $58
96DD: 38           SEC  
96DE: E5 22        SBC  $22
96E0: B0 02        BCS  $96E4
96E2: C6 59        DEC  $59
96E4: 85 58        STA  $58
96E6: 20 F2 AF     JSR  $AFF2
96E9: A5 59        LDA  $59
96EB: 10 04        BPL  $96F1
96ED: A9 55        LDA  #$55
96EF: 85 49        STA  $49
96F1: 28           PLP  
96F2: A5 22        LDA  $22
96F4: 18           CLC  
96F5: 6D D4 37     ADC  $37D4
96F8: C9 F0        CMP  #$F0
96FA: 90 03        BCC  $96FF
96FC: 4C 9F AF     JMP  $AF9F
96FF: 8D D4 37     STA  $37D4
9702: AD DA 37     LDA  $37DA
9705: 18           CLC  
9706: 65 22        ADC  $22
9708: 8D DA 37     STA  $37DA
970B: AD D8 37     LDA  $37D8
970E: 18           CLC  
970F: 65 22        ADC  $22
9711: 8D D8 37     STA  $37D8
9714: 4C 4B AF     JMP  $AF4B
9717: A4 37        LDY  $37
9719: C0 04        CPY  #$04
971B: F0 15        BEQ  $9732
971D: 28           PLP  
971E: A5 22        LDA  $22
9720: 18           CLC  
9721: 6D D0 37     ADC  $37D0
9724: C9 F0        CMP  #$F0
9726: B0 57        BCS  $977F
9728: 8D D0 37     STA  $37D0
972B: A5 54        LDA  $54
972D: 29 0F        AND  #$0F
972F: 85 54        STA  $54
9731: 60           RTS  
9732: A9 07        LDA  #$07
9734: 85 80        STA  $80
9736: AD 4B 37     LDA  $374B
9739: C9 01        CMP  #$01
973B: D0 0A        BNE  $9747
973D: A5 3E        LDA  $3E
973F: CF           ???  
9740: 03           ???  
9741: 4A           LSR  
9742: 18           CLC  
9743: 69 04        ADC  #$04
9745: 85 80        STA  $80
9747: 28           PLP  
9748: AD D0 37     LDA  $37D0
974B: 18           CLC  
974C: 65 22        ADC  $22
974E: 8D D0 37     STA  $37D0
9751: 8D D2 37     STA  $37D2
9754: 90 08        BCC  $975E
9756: AD B4 37     LDA  $37B4
9759: 09 03        ORA  #$03
975B: 8D B4 37     STA  $37B4
975E: CE 4A 37     DEC  $374A
9761: D0 19        BNE  $977C
9763: A5 80        LDA  $80
9765: 8D 4A 37     STA  $374A
9768: AD E2 37     LDA  $37E2
976B: 18           CLC  
976C: 6D 4B 37     ADC  $374B
976F: 8D E2 37     STA  $37E2
9772: AD E0 37     LDA  $37E0
9775: 18           CLC  
9776: 6D 4B 37     ADC  $374B
9779: 8D E0 37     STA  $37E0
977C: 4C 4B AF     JMP  $AF4B
977F: A5 37        LDA  $37
9781: C9 02        CMP  #$02
9783: F0 18        BEQ  $979D
9785: 20 D6 9A     JSR  $9AD6
9788: AD D6 37     LDA  $37D6
978B: 38           SEC  
978C: E5 22        SBC  $22
978E: 8D D6 37     STA  $37D6
9791: C9 08        CMP  #$08
9793: B0 96        BCS  $972B
9795: A9 00        LDA  #$00
9797: 8D F6 37     STA  $37F6
979A: 4C 4B AF     JMP  $AF4B
979D: 20 5A A6     JSR  $A65A
97A0: AD F4 37     LDA  $37F4
97A3: F0 86        BEQ  $972B
97A5: AD D4 37     LDA  $37D4
97A8: 38           SEC  
97A9: E5 22        SBC  $22
97AB: C9 08        CMP  #$08
97AD: 90 12        BCC  $97C1
97AF: 8D D4 37     STA  $37D4
97B2: 8D D8 37     STA  $37D8
97B5: 18           CLC  
97B6: 69 18        ADC  #$18
97B8: 8D D6 37     STA  $37D6
97BB: 8D DA 37     STA  $37DA
97BE: 4C 4B AF     JMP  $AF4B
97C1: A9 00        LDA  #$00
97C3: 8D F4 37     STA  $37F4
97C6: 8D F6 37     STA  $37F6
97C9: 8D F8 37     STA  $37F8
97CC: 8D FA 37     STA  $37FA
97CF: 4C 4B AF     JMP  $AF4B
97D2: A5 61        LDA  $61
97D4: D0 3A        BNE  $9810
97D6: A5 59        LDA  $59
97D8: D0 36        BNE  $9810
97DA: A5 5A        LDA  $5A
97DC: D0 32        BNE  $9810
97DE: A5 58        LDA  $58
97E0: C5 5B        CMP  $5B
97E2: B0 2C        BCS  $9810
97E4: A9 01        LDA  #$01
97E6: 85 5A        STA  $5A
97E8: AD D4 37     LDA  $37D4
97EB: 18           CLC  
97EC: 69 0F        ADC  #$0F
97EE: 8D DA 37     STA  $37DA
97F1: 38           SEC  
97F2: E9 17        SBC  #$17
97F4: 8D D8 37     STA  $37D8
97F7: A0 5D        LDY  #$5D
97F9: 8C F4 37     STY  $37F4
97FC: C8           INY  
97FD: 8C F8 37     STY  $37F8
9800: C8           INY  
9801: 8C FA 37     STY  $37FA
9804: AD E4 37     LDA  $37E4
9807: 18           CLC  
9808: 69 0B        ADC  #$0B
980A: 8D E8 37     STA  $37E8
980D: 8D EA 37     STA  $37EA
9810: 60           RTS  
9811: A5 5A        LDA  $5A
9813: C9 02        CMP  #$02
9815: F0 F9        BEQ  $9810
9817: E6 5A        INC  $5A
9819: AD D4 37     LDA  $37D4
981C: 8D D8 37     STA  $37D8
981F: A9 60        LDA  #$60
9821: 8D F4 37     STA  $37F4
9824: A9 61        LDA  #$61
9826: 8D F8 37     STA  $37F8
9829: AD E4 37     LDA  $37E4
982C: 18           CLC  
982D: 69 0A        ADC  #$0A
982F: 8D E8 37     STA  $37E8
9832: 60           RTS  
9833: AD 02 37     LDA  $3702
9836: D0 47        BNE  $987F
9838: A5 49        LDA  $49
983A: C9 55        CMP  #$55
983C: F0 09        BEQ  $9847
983E: 78           SEI  
983F: A9 0B        LDA  #$0B
9841: 20 AA B4     JSR  $B4AA
9844: E6 60        INC  $60
9846: 58           CLI  
9847: A9 55        LDA  #$55
9849: 85 49        STA  $49
984B: A9 73        LDA  #$73
984D: 8D F6 37     STA  $37F6
9850: A9 01        LDA  #$01
9852: 8D C6 37     STA  $37C6
9855: AD D0 37     LDA  $37D0
9858: 18           CLC  
9859: 69 04        ADC  #$04
985B: 8D D6 37     STA  $37D6
985E: AD E0 37     LDA  $37E0
9861: 18           CLC  
9862: 69 0B        ADC  #$0B
9864: 8D E6 37     STA  $37E6
9867: A9 4D        LDA  #$4D
9869: 8D F0 37     STA  $37F0
986C: A5 55        LDA  $55
986E: 10 0F        BPL  $987F
9870: A9 00        LDA  #$00
9872: 85 55        STA  $55
9874: 85 50        STA  $50
9876: A9 01        LDA  #$01
9878: 85 52        STA  $52
987A: A9 21        LDA  #$21
987C: 8D E0 37     STA  $37E0
987F: 60           RTS  
9880: A5 55        LDA  $55
9882: 30 FB        BMI  $987F
9884: AD F0 37     LDA  $37F0
9887: C9 8C        CMP  #$8C
9889: F0 03        BEQ  $988E
988B: 4C C4 B0     JMP  $B0C4
988E: AD B4 37     LDA  $37B4
9891: 6A           ROR  
9892: AD D0 37     LDA  $37D0
9895: 6A           ROR  
9896: 85 80        STA  $80
9898: AD D8 37     LDA  $37D8
989B: 4A           LSR  
989C: C5 80        CMP  $80
989E: 90 04        BCC  $98A4
98A0: A9 90        LDA  #$90
98A2: 85 57        STA  $57
98A4: 60           RTS  
98A5: A5 D0        LDA  $D0
98A7: 4A           LSR  
98A8: 85 D2        STA  $D2
98AA: A9 04        LDA  #$04
98AC: 85 D1        STA  $D1
98AE: A9 07        LDA  #$07
98B0: 85 D3        STA  $D3
98B2: A9 08        LDA  #$08
98B4: 8D 03 D4     STA  $D403
98B7: 8D 0A D4     STA  $D40A
98BA: A9 00        LDA  #$00
98BC: 8D 05 D4     STA  $D405
98BF: 8D 0C D4     STA  $D40C
98C2: A9 70        LDA  #$70
98C4: 8D 06 D4     STA  $D406
98C7: 8D 0D D4     STA  $D40D
98CA: A9 41        LDA  #$41
98CC: 8D 04 D4     STA  $D404
98CF: 8D 0B D4     STA  $D40B
98D2: A9 0F        LDA  #$0F
98D4: 8D 18 D4     STA  $D418
98D7: A5 D1        LDA  $D1
98D9: 8D 00 D4     STA  $D400
98DC: A5 D2        LDA  $D2
98DE: 8D 01 D4     STA  $D401
98E1: A5 D3        LDA  $D3
98E3: 8D 07 D4     STA  $D407
98E6: C6 D2        DEC  $D2
98E8: A5 D2        LDA  $D2
98EA: 8D 08 D4     STA  $D408
98ED: A5 D0        LDA  $D0
98EF: 4A           LSR  
98F0: D0 04        BNE  $98F6
98F2: A9 40        LDA  #$40
98F4: D0 02        BNE  $98F8
98F6: A9 41        LDA  #$41
98F8: 8D 04 D4     STA  $D404
98FB: 8D 0B D4     STA  $D40B
98FE: 60           RTS  
98FF: BD F8 37     LDA  $37F8,X
9902: C9 66        CMP  #$66
9904: D0 03        BNE  $9909
9906: 4C 21 B2     JMP  $B221
9909: E4 36        CPX  $36
990B: F0 03        BEQ  $9910
990D: 4C FD B1     JMP  $B1FD
9910: A9 00        LDA  #$00
9912: 85 80        STA  $80
9914: BD B4 37     LDA  $37B4,X
9917: 29 40        AND  #$40
9919: F0 03        BEQ  $991E
991B: 4C F9 B1     JMP  $B1F9
991E: BD FC 37     LDA  $37FC,X
9921: C9 41        CMP  #$41
9923: D0 03        BNE  $9928
9925: 4C F9 B1     JMP  $B1F9
9928: 85 83        STA  $83
992A: BD DC 37     LDA  $37DC,X
992D: 85 81        STA  $81
992F: BD EC 37     LDA  $37EC,X
9932: 85 82        STA  $82
9934: BD DA 37     LDA  $37DA,X
9937: 18           CLC  
9938: 69 0A        ADC  #$0A
993A: C5 81        CMP  $81
993C: B0 03        BCS  $9941
993E: 4C F9 B1     JMP  $B1F9
9941: B5 34        LDA  $34,X
9943: D0 32        BNE  $9977
9945: A5 81        LDA  $81
9947: 18           CLC  
9948: 69 08        ADC  #$08
994A: DD D8 37     CMP  $37D8,X
994D: B0 03        BCS  $9952
994F: 4C F9 B1     JMP  $B1F9
9952: BD D4 37     LDA  $37D4,X
9955: 38           SEC  
9956: E9 23        SBC  #$23
9958: B0 02        BCS  $995C
995A: A9 00        LDA  #$00
995C: 9D 0C C6     STA  $C60C,X
995F: A9 01        LDA  #$01
9961: 9D 00 37     STA  $3700,X
9964: 20 AC 9B     JSR  $9BAC
9967: A9 40        LDA  #$40
9969: 9D 0A C6     STA  $C60A,X
996C: A9 38        LDA  #$38
996E: 85 38        STA  $38
9970: A9 A0        LDA  #$A0
9972: 85 39        STA  $39
9974: 4C AB B1     JMP  $B1AB
9977: A5 81        LDA  $81
9979: 18           CLC  
997A: 69 0E        ADC  #$0E
997C: DD D8 37     CMP  $37D8,X
997F: 90 58        BCC  $99D9
9981: BD EA 37     LDA  $37EA,X
9984: 38           SEC  
9985: E9 0B        SBC  #$0B
9987: C5 82        CMP  $82
9989: 90 4E        BCC  $99D9
998B: B5 2A        LDA  $2A,X
998D: F0 04        BEQ  $9993
998F: D6 2A        DEC  $2A,X
9991: D6 2A        DEC  $2A,X
9993: E6 83        INC  $83
9995: A5 80        LDA  $80
9997: D0 21        BNE  $99BA
9999: A5 83        LDA  $83
999B: 9D FC 37     STA  $37FC,X
999E: BD BA 37     LDA  $37BA,X
99A1: 09 40        ORA  #$40
99A3: 9D BA 37     STA  $37BA,X
99A6: BD B8 37     LDA  $37B8,X
99A9: 29 CF        AND  #$CF
99AB: 01 BF        ORA  ($BF,X)
99AD: 9D B8 37     STA  $37B8,X
99B0: BD EC 37     LDA  $37EC,X
99B3: 18           CLC  
99B4: 69 11        ADC  #$11
99B6: 9D EC 37     STA  $37EC,X
99B9: 4C F9 B1     JMP  $B1F9
99BC: A5 83        LDA  $83
99BE: 9D FE 37     STA  $37FE,X
99C1: BD BA 37     LDA  $37BA,X
99C4: 09 80        ORA  #$80
99C6: 9D BA 37     STA  $37BA,X
99C9: BD B8 37     LDA  $37B8,X
99CC: 29 7F        AND  #$7F
99CE: 9D B8 37     STA  $37B8,X
99D1: BD EE 37     LDA  $37EE,X
99D4: 18           CLC  
99D5: 69 11        ADC  #$11
99D7: 9D EE 37     STA  $37EE,X
99DA: 60           RTS  
99DB: A5 80        LDA  $80
99DD: F0 05        BEQ  $99E4
99DF: A9 00        LDA  #$00
99E1: 85 80        STA  $80
99E3: 60           RTS  
99E4: E6 80        INC  $80
99E6: BD B4 37     LDA  $37B4,X
99E9: 29 80        AND  #$80
99EB: D0 F2        BNE  $99DF
99ED: BD FE 37     LDA  $37FE,X
99F0: C9 41        CMP  #$41
99F2: F0 EB        BEQ  $99DF
99F4: 85 83        STA  $83
99F6: BD DE 37     LDA  $37DE,X
99F9: 85 81        STA  $81
99FB: BD EE 37     LDA  $37EE,X
99FE: 85 82        STA  $82
9A00: 4C 54 B1     JMP  $B154
9A03: DE 0A C6     DEC  $C60A,X
9A06: F0 01        BEQ  $9A09
9A08: 60           RTS  
9A09: BD D6 37     LDA  $37D6,X
9A0C: 38           SEC  
9A0D: E9 12        SBC  #$12
9A0F: 9D D6 37     STA  $37D6,X
9A12: 38           SEC  
9A13: E9 16        SBC  #$16
9A15: 9D D8 37     STA  $37D8,X
9A18: 38           SEC  
9A19: E9 08        SBC  #$08
9A1B: 9D D4 37     STA  $37D4,X
9A1E: BD E4 37     LDA  $37E4,X
9A21: 38           SEC  
9A22: E9 15        SBC  #$15
9A24: 9D E4 37     STA  $37E4,X
9A27: 18           CLC  
9A28: 69 09        ADC  #$09
9A2A: 9D E6 37     STA  $37E6,X
9A2D: A9 6A        LDA  #$6A
9A2F: 9D F8 37     STA  $37F8,X
9A32: A9 6B        LDA  #$6B
9A34: 9D FA 37     STA  $37FA,X
9A37: A9 69        LDA  #$69
9A39: 9D F6 37     STA  $37F6,X
9A3C: A9 00        LDA  #$00
9A3E: 9D F4 37     STA  $37F4,X
9A41: BD D8 37     LDA  $37D8,X
9A44: 18           CLC  
9A45: 69 18        ADC  #$18
9A47: 9D DA 37     STA  $37DA,X
9A4A: A9 10        LDA  #$10
9A4C: 9D 08 C6     STA  $C608,X
9A4F: 60           RTS  
9A50: BD D4 37     LDA  $37D4,X
9A53: 18           CLC  
9A54: 75 22        ADC  $22,X
9A56: 9D D4 37     STA  $37D4,X
9A59: 9D D8 37     STA  $37D8,X
9A5C: 90 08        BCC  $9A66
9A5E: BD B4 37     LDA  $37B4,X
9A61: 09 14        ORA  #$14
9A63: 9D B4 37     STA  $37B4,X
9A66: BD D4 37     LDA  $37D4,X
9A69: 18           CLC  
9A6A: 69 18        ADC  #$18
9A6C: 9D D6 37     STA  $37D6,X
9A6F: 9D DA 37     STA  $37DA,X
9A72: 90 08        BCC  $9A7C
9A74: BD B4 37     LDA  $37B4,X
9A77: 09 28        ORA  #$28
9A79: 9D B4 37     STA  $37B4,X
9A7C: BD D6 37     LDA  $37D6,X
9A7F: C9 D5        CMP  #$D5
9A81: 90 2F        BCC  $9AB2
9A83: A9 44        LDA  #$44
9A85: D5 6D        CMP  $6D,X
9A87: F0 29        BEQ  $9AB2
9A89: 9D F0 37     STA  $37F0,X
9A8C: 9D FC 37     STA  $37FC,X
9A8F: 95 6D        STA  $6D,X
9A91: A5 16        LDA  $16
9A93: 9D 12 C6     STA  $C612,X
9A96: A5 17        LDA  $17
9A98: 9D 14 C6     STA  $C614,X
9A9B: E0 00        CPX  #$00
9A9D: D0 06        BNE  $9AA5
9A9F: AD F1 37     LDA  $37F1
9AA2: 4C C6 B2     JMP  $B2C6
9AA5: AD F0 37     LDA  $37F0
9AA8: C9 44        CMP  #$44
9AAA: D0 06        BNE  $9AB2
9AAC: A9 00        LDA  #$00
9AAE: 85 5C        STA  $5C
9AB0: E6 61        INC  $61
9AB2: BD B4 37     LDA  $37B4,X
9AB5: 29 08        AND  #$08
9AB7: F0 1E        BEQ  $9AD7
9AB9: BD D6 37     LDA  $37D6,X
9ABC: C9 30        CMP  #$30
9ABE: 90 17        BCC  $9AD7
9AC0: A9 64        LDA  #$64
9AC2: 9D F4 37     STA  $37F4,X
9AC5: A9 65        LDA  #$65
9AC7: 9D F8 37     STA  $37F8,X
9ACA: A9 00        LDA  #$00
9ACC: 9D F6 37     STA  $37F6,X
9ACF: 9D FA 37     STA  $37FA,X
9AD2: A9 01        LDA  #$01
9AD4: 9D 00 37     STA  $3700,X
9AD7: 60           RTS  
9AD8: BD 00 37     LDA  $3700,X
9ADB: F0 64        BEQ  $9B41
9ADD: C9 02        CMP  #$02
9ADF: D0 03        BNE  $9AE4
9AE1: 4C 0E B4     JMP  $B40E
9AE4: DE 0E C6     DEC  $C60E,X
9AE7: F0 01        BEQ  $9AEA
9AE9: 60           RTS  
9AEA: BD D8 37     LDA  $37D8,X
9AED: 18           CLC  
9AEE: 69 11        ADC  #$11
9AF0: 9D D8 37     STA  $37D8,X
9AF3: A9 6C        LDA  #$6C
9AF5: 9D F8 37     STA  $37F8,X
9AF8: A9 6D        LDA  #$6D
9AFA: 9D F6 37     STA  $37F6,X
9AFD: A9 6E        LDA  #$6E
9AFF: 9D F4 37     STA  $37F4,X
9B02: BD D4 37     LDA  $37D4,X
9B05: 18           CLC  
9B06: 69 30        ADC  #$30
9B08: 9D D4 37     STA  $37D4,X
9B0B: BD E4 37     LDA  $37E4,X
9B0E: 18           CLC  
9B0F: 69 15        ADC  #$15
9B11: 9D E4 37     STA  $37E4,X
9B14: 9D E6 37     STA  $37E6,X
9B17: A9 00        LDA  #$00
9B19: 9D FA 37     STA  $37FA,X
9B1C: 9D 00 37     STA  $3700,X
9B1F: 85 6D        STA  $6D
9B21: A9 7F        LDA  #$7F
9B23: 9D 0E C6     STA  $C60E,X
9B26: 20 94 98     JSR  $9894
9B29: 86 80        STX  $80
9B2B: A9 F0        LDA  #$F0
9B2D: 85 12        STA  $12
9B2F: A9 1C        LDA  #$1C
9B31: 85 13        STA  $13
9B33: A9 B8        LDA  #$B8
9B35: 85 10        STA  $10
9B37: A9 7A        LDA  #$7A
9B39: 85 11        STA  $11
9B3B: 20 33 91     JSR  $9133
9B3E: A6 80        LDX  $80
9B40: 60           RTS  
9B41: BD F8 37     LDA  $37F8,X
9B44: C9 6C        CMP  #$6C
9B46: D0 52        BNE  $9B9A
9B48: DE 0E C6     DEC  $C60E,X
9B4B: D0 2E        BNE  $9B7B
9B4D: A9 01        LDA  #$01
9B4F: 85 5C        STA  $5C
9B51: A9 05        LDA  #$05
9B53: 20 AA B4     JSR  $B4AA
9B56: A9 10        LDA  #$10
9B58: 8D 05 37     STA  $3705
9B5B: 8D 06 37     STA  $3706
9B5E: 20 DF BA     JSR  $BADF
9B61: 20 02 BB     JSR  $BB02
9B64: 86 80        STX  $80
9B66: A9 B8        LDA  #$B8
9B68: 85 10        STA  $10
9B6A: A9 7A        LDA  #$7A
9B6C: 85 11        STA  $11
9B6E: A9 00        LDA  #$00
9B70: 85 12        STA  $12
9B72: A9 1D        LDA  #$1D
9B74: 85 13        STA  $13
9B76: 20 33 91     JSR  $9133
9B79: A6 80        LDX  $80
9B7B: AD 0E C6     LDA  $C60E
9B7E: C9 30        CMP  #$30
9B80: D0 17        BNE  $9B99
9B82: 86 80        STX  $80
9B84: A9 B8        LDA  #$B8
9B86: 85 10        STA  $10
9B88: A9 7A        LDA  #$7A
9B8A: 85 11        STA  $11
9B8C: A9 F8        LDA  #$F8
9B8E: 85 12        STA  $12
9B90: A9 1C        LDA  #$1C
9B92: 85 13        STA  $13
9B94: 20 33 91     JSR  $9133
9B97: A6 80        LDX  $80
9B99: 60           RTS  
9B9A: 86 6F        STX  $6F
9B9C: A9 02        LDA  #$02
9B9E: 20 AA B4     JSR  $B4AA
9BA1: A9 02        LDA  #$02
9BA3: 8D 00 37     STA  $3700
9BA6: 8D 01 37     STA  $3701
9BA9: 85 4B        STA  $4B
9BAB: A9 7F        LDA  #$7F
9BAD: 8D 0E C6     STA  $C60E
9BB0: A9 00        LDA  #$00
9BB2: 85 22        STA  $22
9BB4: 85 23        STA  $23
9BB6: E0 00        CPX  #$00
9BB8: D0 15        BNE  $9BCF
9BBA: A0 0B        LDY  #$0B
9BBC: A9 00        LDA  #$00
9BBE: 99 6C DA     STA  $DA6C,Y
9BC1: 88           DEY  
9BC2: 10 FA        BPL  $9BBE
9BC4: A9 6C        LDA  #$6C
9BC6: 85 10        STA  $10
9BC8: A9 7A        LDA  #$7A
9BCA: 85 11        STA  $11
9BCC: 4C FF B3     JMP  $B3FF
9BCF: A0 0B        LDY  #$0B
9BD1: A9 00        LDA  #$00
9BD3: 99 AC DB     STA  $DBAC,Y
9BD6: 88           DEY  
9BD7: 10 FA        BPL  $9BD3
9BD9: A9 AC        LDA  #$AC
9BDB: 85 10        STA  $10
9BDD: A9 7B        LDA  #$7B
9BDF: 85 11        STA  $11
9BE1: A9 6C        LDA  #$6C
9BE3: 85 12        STA  $12
9BE5: A9 B4        LDA  #$B4
9BE7: 85 13        STA  $13
9BE9: 20 33 91     JSR  $9133
9BEC: 20 56 B4     JSR  $B456
9BEF: 60           RTS  
9BF0: CE 0E C6     DEC  $C60E
9BF3: F0 01        BEQ  $9BF6
9BF5: 60           RTS  
9BF6: A9 01        LDA  #$01
9BF8: 8D 00 37     STA  $3700
9BFB: 8D 01 37     STA  $3701
9BFE: A0 06        LDY  #$06
9C00: A9 00        LDA  #$00
9C02: 99 91 7A     STA  $7A91,Y
9C05: 88           DEY  
9C06: 10 FA        BPL  $9C02
9C08: 86 80        STX  $80
9C0A: A2 01        LDX  #$01
9C0C: BD F8 37     LDA  $37F8,X
9C0F: C9 6C        CMP  #$6C
9C11: D0 1B        BNE  $9C2E
9C13: BD D8 37     LDA  $37D8,X
9C16: 38           SEC  
9C17: E9 11        SBC  #$11
9C19: 9D D8 37     STA  $37D8,X
9C1C: BD D4 37     LDA  $37D4,X
9C1F: 38           SEC  
9C20: E9 30        SBC  #$30
9C22: 9D D4 37     STA  $37D4,X
9C25: BD E4 37     LDA  $37E4,X
9C28: 38           SEC  
9C29: E9 15        SBC  #$15
9C2B: 9D E4 37     STA  $37E4,X
9C2E: CA           DEX  
9C2F: 10 DB        BPL  $9C0C
9C31: A9 00        LDA  #$00
9C33: 85 4B        STA  $4B
9C35: 4C 79 B4     JMP  $B479
9C38: A5 4E        LDA  $4E
9C3A: 8D 02 37     STA  $3702
9C3D: E0 01        CPX  #$01
9C3F: F0 03        BEQ  $9C44
9C41: EE 02 37     INC  $3702
9C44: 8A           TXA  
9C45: AE 02 37     LDX  $3702
9C48: CA           DEX  
9C49: FE 16 C6     INC  $C616,X
9C4C: AA           TAX  
9C4D: 60           RTS  
9C4E: 06 0C        ASL  $0C
9C50: 19 09 0E     ORA  $0E09,Y
9C53: 07           ???  
9C54: 00           BRK  
9C55: 13           ???  
9C56: 14           ???  
9C57: 01 12        ORA  ($12,X)
9C59: 14           ???  
9C5A: FF           ???  
9C5B: AE 10 C6     LDX  $C610
9C5E: 9A           TXS  
9C5F: AD 11 D0     LDA  $D011
9C62: 29 6F        AND  #$6F
9C64: 8D 11 D0     STA  $D011
9C67: A5 37        LDA  $37
9C69: C9 04        CMP  #$04
9C6B: F0 09        BEQ  $9C76
9C6D: 20 F5 95     JSR  $95F5
9C70: 20 67 98     JSR  $9867
9C73: 4C 9A B4     JMP  $B49A
9C76: 20 C0 CF     JSR  $CFC0
9C79: 01 BF        ORA  ($BF,X)
9C7B: EE 49 37     INC  $3749
9C7E: AD 11 D0     LDA  $D011
9C81: 09 10        ORA  #$10
9C83: 29 7F        AND  #$7F
9C85: 8D 11 D0     STA  $D011
9C88: 68           PLA  
9C89: A8           TAY  
9C8A: 68           PLA  
9C8B: AA           TAX  
9C8C: 68           PLA  
9C8D: 40           RTI  
9C8E: 85 85        STA  $85
9C90: 86 86        STX  $86
9C92: 84 87        STY  $87
9C94: 18           CLC  
9C95: A5 85        LDA  $85
9C97: 4A           LSR  
9C98: 08           PHP  
9C99: AA           TAX  
9C9A: BD 37 0C     LDA  $0C37,X
9C9D: 28           PLP  
9C9E: B0 04        BCS  $9CA4
9CA0: CF           ???  
9CA1: 04           ???  
9CA2: 4A           LSR  
9CA3: 29 0F        AND  #$0F
9CA5: 48           PHA  
9CA6: 29 03        AND  #$03
9CA8: 0A           ASL  
9CA9: 85 88        STA  $88
9CAB: 68           PLA  
9CAC: 4A           LSR  
9CAD: 29 06        AND  #$06
9CAF: 85 89        STA  $89
9CB1: A6 85        LDX  $85
9CB3: BC 40 0C     LDY  $0C40,X
9CB6: A6 89        LDX  $89
9CB8: B9 52 0C     LDA  $0C52,Y
9CBB: 95 E9        STA  $E9,X
9CBD: 8A           TXA  
9CBE: 29 01        AND  #$01
9CC0: F0 0C        BEQ  $9CCE
9CC2: 8A           TXA  
9CC3: 4A           LSR  
9CC4: AA           TAX  
9CC5: A9 01        LDA  #$01
9CC7: 95 F4        STA  $F4,X
9CC9: 8A           TXA  
9CCA: 0A           ASL  
9CCB: 09 01        ORA  #$01
9CCD: AA           TAX  
9CCE: E8           INX  
9CCF: C8           INY  
9CD0: C6 88        DEC  $88
9CD2: D0 E4        BNE  $9CB8
9CD4: A6 86        LDX  $86
9CD6: A4 87        LDY  $87
9CD8: 60           RTS  
9CD9: A9 00        LDA  #$00
9CDB: 8D 04 D4     STA  $D404
9CDE: 8D 0B D4     STA  $D40B
9CE1: 8D 12 D4     STA  $D412
9CE4: 85 EA        STA  $EA
9CE6: 85 EC        STA  $EC
9CE8: 85 EE        STA  $EE
9CEA: 60           RTS  
9CEB: A9 08        LDA  #$08
9CED: 85 E0        STA  $E0
9CEF: A2 00        LDX  #$00
9CF1: BD 13 0C     LDA  $0C13,X
9CF4: 85 E1        STA  $E1
9CF6: BD 14 0C     LDA  $0C14,X
9CF9: 85 E2        STA  $E2
9CFB: A4 E0        LDY  $E0
9CFD: 88           DEY  
9CFE: F0 07        BEQ  $9D07
9D00: 46 E2        LSR  $E2
9D02: 66 E1        ROR  $E1
9D04: 4C 1A B5     JMP  $B51A
9D07: A4 E0        LDY  $E0
9D09: 8A           TXA  
9D0A: 18           CLC  
9D0B: 79 2B 0C     ADC  $0C2B,Y
9D0E: A8           TAY  
9D0F: A5 E2        LDA  $E2
9D11: 99 01 7F     STA  $7F01,Y
9D14: A5 E1        LDA  $E1
9D16: 99 00 7F     STA  $7F00,Y
9D19: E8           INX  
9D1A: E8           INX  
9D1B: E0 18        CPX  #$18
9D1D: 90 D2        BCC  $9CF1
9D1F: C6 E0        DEC  $E0
9D21: D0 CC        BNE  $9CEF
9D23: 60           RTS  
9D24: A2 02        LDX  #$02
9D26: A0 04        LDY  #$04
9D28: 8A           TXA  
9D29: 48           PHA  
9D2A: 98           TYA  
9D2B: 48           PHA  
9D2C: 84 F2        STY  $F2
9D2E: 86 F3        STX  $F3
9D30: BD 34 0C     LDA  $0C34,X
9D33: 85 F7        STA  $F7
9D35: A4 F2        LDY  $F2
9D37: A6 F3        LDX  $F3
9D39: B9 EA 00     LDA  $00EA,Y
9D3C: F0 4F        BEQ  $9D8D
9D3E: B5 F4        LDA  $F4,X
9D40: F0 14        BEQ  $9D56
9D42: D6 F4        DEC  $F4,X
9D44: D0 47        BNE  $9D8D
9D46: B5 E3        LDA  $E3,X
9D48: D0 43        BNE  $9D8D
9D4A: B5 FC        LDA  $FC,X
9D4C: 29 FE        AND  #$FE
9D4E: A4 F7        LDY  $F7
9D50: 99 04 D4     STA  $D404,Y
9D53: 4C AA B5     JMP  $B5AA
9D56: 20 4A B6     JSR  $B64A
9D59: 85 FB        STA  $FB
9D5B: C9 FF        CMP  #$FF
9D5D: D0 15        BNE  $9D74
9D5F: A9 00        LDA  #$00
9D61: A4 F2        LDY  $F2
9D63: A6 F3        LDX  $F3
9D65: 99 EA 00     STA  $00EA,Y
9D68: B5 FC        LDA  $FC,X
9D6A: 29 FE        AND  #$FE
9D6C: A4 F7        LDY  $F7
9D6E: 99 04 D4     STA  $D404,Y
9D71: 4C AA B5     JMP  $B5AA
9D74: C9 C0        CMP  #$C0
9D76: B0 03        BCS  $9D7B
9D78: 4C 10 B6     JMP  $B610
9D7B: 38           SEC  
9D7C: E9 C0        SBC  #$C0
9D7E: 0A           ASL  
9D7F: A8           TAY  
9D80: B9 07 0C     LDA  $0C07,Y
9D83: 85 F0        STA  $F0
9D85: B9 08 0C     LDA  $0C08,Y
9D88: 85 F1        STA  $F1
9D8A: 6C F0 00     JMP  ($00F0)
9D8D: 68           PLA  
9D8E: A8           TAY  
9D8F: 68           PLA  
9D90: AA           TAX  
9D91: 88           DEY  
9D92: 88           DEY  
9D93: CA           DEX  
9D94: 10 92        BPL  $9D28
9D96: 60           RTS  
9D97: 20 4A B6     JSR  $B64A
9D9A: A6 F3        LDX  $F3
9D9C: 95 FC        STA  $FC,X
9D9E: A4 F7        LDY  $F7
9DA0: 99 04 D4     STA  $D404,Y
9DA3: 4C 73 B5     JMP  $B573
9DA6: A4 F7        LDY  $F7
9DA8: A9 00        LDA  #$00
9DAA: 99 02 D4     STA  $D402,Y
9DAD: A9 08        LDA  #$08
9DAF: 99 03 D4     STA  $D403,Y
9DB2: 4C 73 B5     JMP  $B573
9DB5: 20 4A B6     JSR  $B64A
9DB8: A4 F7        LDY  $F7
9DBA: 99 05 D4     STA  $D405,Y
9DBD: 20 4A B6     JSR  $B64A
9DC0: 99 06 D4     STA  $D406,Y
9DC3: 4C 73 B5     JMP  $B573
9DC6: 20 4A B6     JSR  $B64A
9DC9: 8D 18 D4     STA  $D418
9DCC: 4C 73 B5     JMP  $B573
9DCF: 20 4A B6     JSR  $B64A
9DD2: A4 F3        LDY  $F3
9DD4: 18           CLC  
9DD5: 69 01        ADC  #$01
9DD7: 99 F8 00     STA  $00F8,Y
9DDA: 4C 73 B5     JMP  $B573
9DDD: 20 4A B6     JSR  $B64A
9DE0: A8           TAY  
9DE1: 20 4A B6     JSR  $B64A
9DE4: A6 F3        LDX  $F3
9DE6: D6 F8        DEC  $F8,X
9DE8: F0 06        BEQ  $9DF0
9DEA: A6 F2        LDX  $F2
9DEC: 95 EA        STA  $EA,X
9DEE: 94 E9        STY  $E9,X
9DF0: 4C 73 B5     JMP  $B573
9DF3: 0A           ASL  
9DF4: AA           TAX  
9DF5: A4 F7        LDY  $F7
9DF7: A5 FB        LDA  $FB
9DF9: C9 60        CMP  #$60
9DFB: D0 09        BNE  $9E06
9DFD: A6 F3        LDX  $F3
9DFF: B5 FC        LDA  $FC,X
9E01: 29 FE        AND  #$FE
9E03: 4C 35 B6     JMP  $B635
9E06: BD 00 7F     LDA  $7F00,X
9E09: 99 00 D4     STA  $D400,Y
9E0C: BD 01 7F     LDA  $7F01,X
9E0F: 99 01 D4     STA  $D401,Y
9E12: A6 F3        LDX  $F3
9E14: B5 FC        LDA  $FC,X
9E16: 09 01        ORA  #$01
9E18: 99 04 D4     STA  $D404,Y
9E1B: 20 4A B6     JSR  $B64A
9E1E: A6 F3        LDX  $F3
9E20: 48           PHA  
9E21: 29 80        AND  #$80
9E23: 95 E3        STA  $E3,X
9E25: 68           PLA  
9E26: 29 7F        AND  #$7F
9E28: 95 F4        STA  $F4,X
9E2A: 4C AA B5     JMP  $B5AA
9E2D: A6 F2        LDX  $F2
9E2F: A1 E9        LDA  ($E9,X)
9E31: 48           PHA  
9E32: B5 E9        LDA  $E9,X
9E34: 18           CLC  
9E35: 69 01        ADC  #$01
9E37: 95 E9        STA  $E9,X
9E39: B5 EA        LDA  $EA,X
9E3B: 69 00        ADC  #$00
9E3D: 95 EA        STA  $EA,X
9E3F: 68           PLA  
9E40: 60           RTS  
9E41: A0 14        LDY  #$14
9E43: A9 00        LDA  #$00
9E45: 99 A4 36     STA  $36A4,Y
9E48: 88           DEY  
9E49: 10 FA        BPL  $9E45
9E4B: 60           RTS  
9E4C: A9 A4        LDA  #$A4
9E4E: 85 79        STA  $79
9E50: A9 36        LDA  #$36
9E52: 85 7A        STA  $7A
9E54: A9 B4        LDA  #$B4
9E56: 85 7B        STA  $7B
9E58: A9 36        LDA  #$36
9E5A: 85 7C        STA  $7C
9E5C: A0 02        LDY  #$02
9E5E: A6 63        LDX  $63
9E60: 20 04 B7     JSR  $B704
9E63: A9 6C        LDA  #$6C
9E65: 85 7C        STA  $7C
9E67: A9 36        LDA  #$36
9E69: 85 7B        STA  $7B
9E6B: A9 2F        LDA  #$2F
9E6D: 85 2E        STA  $2E
9E6F: A9 6C        LDA  #$6C
9E71: 85 2F        STA  $2F
9E73: A9 1B        LDA  #$1B
9E75: 85 40        STA  $40
9E77: A9 06        LDA  #$06
9E79: 85 30        STA  $30
9E7B: A6 63        LDX  $63
9E7D: 86 71        STX  $71
9E7F: A0 00        LDY  #$00
9E81: 84 70        STY  $70
9E83: 18           CLC  
9E84: A4 70        LDY  $70
9E86: A9 7E        LDA  #$7E
9E88: 91 7B        STA  ($7B),Y
9E8A: C8           INY  
9E8B: B9 B3 36     LDA  $36B3,Y
9E8E: 48           PHA  
9E8F: 69 1B        ADC  #$1B
9E91: 91 7B        STA  ($7B),Y
9E93: B9 7F 36     LDA  $367F,Y
9E96: C8           INY  
9E97: C8           INY  
9E98: 18           CLC  
9E99: 69 1B        ADC  #$1B
9E9B: 91 7B        STA  ($7B),Y
9E9D: A9 7D        LDA  #$7D
9E9F: C8           INY  
9EA0: 91 7B        STA  ($7B),Y
9EA2: 68           PLA  
9EA3: 38           SEC  
9EA4: E9 01        SBC  #$01
9EA6: 0A           ASL  
9EA7: 0A           ASL  
9EA8: A8           TAY  
9EA9: B9 A5 36     LDA  $36A5,Y
9EAC: 85 33        STA  $33
9EAE: B9 A6 36     LDA  $36A6,Y
9EB1: 85 32        STA  $32
9EB3: B9 A7 36     LDA  $36A7,Y
9EB6: 85 31        STA  $31
9EB8: 08           PHP  
9EB9: 78           SEI  
9EBA: 20 44 A0     JSR  $A044
9EBD: 28           PLP  
9EBE: A4 70        LDY  $70
9EC0: BE B4 36     LDX  $36B4,Y
9EC3: CA           DEX  
9EC4: A0 00        LDY  #$00
9EC6: B1 2E        LDA  ($2E),Y
9EC8: DD 50 37     CMP  $3750,X
9ECB: 90 06        BCC  $9ED3
9ECD: FE 50 37     INC  $3750,X
9ED0: FE 80 36     INC  $3680,X
9ED3: A5 2E        LDA  $2E
9ED5: 18           CLC  
9ED6: 69 28        ADC  #$28
9ED8: 85 2E        STA  $2E
9EDA: A5 7B        LDA  $7B
9EDC: 69 27        ADC  #$27
9EDE: 85 7B        STA  $7B
9EE0: E6 70        INC  $70
9EE2: C6 71        DEC  $71
9EE4: 10 9E        BPL  $9E84
9EE6: 60           RTS  
9EE7: 86 75        STX  $75
9EE9: 84 73        STY  $73
9EEB: 98           TYA  
9EEC: 29 7F        AND  #$7F
9EEE: 85 74        STA  $74
9EF0: A4 75        LDY  $75
9EF2: 98           TYA  
9EF3: 99 10 37     STA  $3710,Y
9EF6: 88           DEY  
9EF7: 10 F9        BPL  $9EF2
9EF9: A9 00        LDA  #$00
9EFB: 85 71        STA  $71
9EFD: A4 75        LDY  $75
9EFF: 84 70        STY  $70
9F01: A4 70        LDY  $70
9F03: B9 10 37     LDA  $3710,Y
9F06: 20 82 B7     JSR  $B782
9F09: 85 76        STA  $76
9F0B: 88           DEY  
9F0C: 30 45        BMI  $9F53
9F0E: 84 70        STY  $70
9F10: B9 10 37     LDA  $3710,Y
9F13: 20 82 B7     JSR  $B782
9F16: 85 77        STA  $77
9F18: A9 01        LDA  #$01
9F1A: 20 82 B7     JSR  $B782
9F1D: 85 72        STA  $72
9F1F: A4 76        LDY  $76
9F21: B1 79        LDA  ($79),Y
9F23: A4 77        LDY  $77
9F25: D1 79        CMP  ($79),Y
9F27: D0 0A        BNE  $9F33
9F29: E6 76        INC  $76
9F2B: E6 77        INC  $77
9F2D: C6 72        DEC  $72
9F2F: D0 EE        BNE  $9F1F
9F31: F0 CE        BEQ  $9F01
9F33: 08           PHP  
9F34: A5 73        LDA  $73
9F36: 30 05        BMI  $9F3D
9F38: 28           PLP  
9F39: B0 05        BCS  $9F40
9F3B: 90 C4        BCC  $9F01
9F3D: 28           PLP  
9F3E: B0 C1        BCS  $9F01
9F40: A4 70        LDY  $70
9F42: BE 10 37     LDX  $3710,Y
9F45: B9 11 37     LDA  $3711,Y
9F48: 99 10 37     STA  $3710,Y
9F4B: 8A           TXA  
9F4C: 99 11 37     STA  $3711,Y
9F4F: E6 71        INC  $71
9F51: 10 AE        BPL  $9F01
9F53: A5 71        LDA  $71
9F55: D0 A2        BNE  $9EF9
9F57: A4 75        LDY  $75
9F59: B9 10 37     LDA  $3710,Y
9F5C: 18           CLC  
9F5D: 69 01        ADC  #$01
9F5F: 91 7B        STA  ($7B),Y
9F61: 88           DEY  
9F62: 10 F5        BPL  $9F59
9F64: 60           RTS  
9F65: A6 74        LDX  $74
9F67: F0 04        BEQ  $9F6D
9F69: 0A           ASL  
9F6A: CA           DEX  
9F6B: D0 FC        BNE  $9F69
9F6D: 60           RTS  
9F6E: A4 4E        LDY  $4E
9F70: B9 BC 36     LDA  $36BC,Y
9F73: F0 02        BEQ  $9F77
9F75: 10 03        BPL  $9F7A
9F77: 4C B8 B8     JMP  $B8B8
9F7A: A5 41        LDA  $41
9F7C: 85 70        STA  $70
9F7E: A9 00        LDA  #$00
9F80: 85 72        STA  $72
9F82: A2 64        LDX  #$64
9F84: A5 37        LDA  $37
9F86: C9 02        CMP  #$02
9F88: F0 04        BEQ  $9F8E
9F8A: C9 04        CMP  #$04
9F8C: D0 11        BNE  $9F9F
9F8E: A2 0A        LDX  #$0A
9F90: A5 70        LDA  $70
9F92: A0 00        LDY  #$00
9F94: 84 70        STY  $70
9F96: 38           SEC  
9F97: E9 0A        SBC  #$0A
9F99: 90 04        BCC  $9F9F
9F9B: E6 70        INC  $70
9F9D: 10 F8        BPL  $9F97
9F9F: 86 73        STX  $73
9FA1: A5 70        LDA  $70
9FA3: A6 42        LDX  $42
9FA5: 18           CLC  
9FA6: 65 73        ADC  $73
9FA8: 90 02        BCC  $9FAC
9FAA: E6 72        INC  $72
9FAC: CA           DEX  
9FAD: D0 F6        BNE  $9FA5
9FAF: 85 73        STA  $73
9FB1: A5 37        LDA  $37
9FB3: D0 13        BNE  $9FC8
9FB5: A9 14        LDA  #$14
9FB7: 85 74        STA  $74
9FB9: A9 05        LDA  #$05
9FBB: 85 75        STA  $75
9FBD: A9 4C        LDA  #$4C
9FBF: 85 76        STA  $76
9FC1: A9 04        LDA  #$04
9FC3: 85 77        STA  $77
9FC5: 4C F9 B7     JMP  $B7F9
9FC8: C9 03        CMP  #$03
9FCA: D0 52        BNE  $A01E
9FCC: A9 46        LDA  #$46
9FCE: 85 74        STA  $74
9FD0: A9 05        LDA  #$05
9FD2: 85 75        STA  $75
9FD4: A9 14        LDA  #$14
9FD6: 85 76        STA  $76
9FD8: A9 05        LDA  #$05
9FDA: 85 77        STA  $77
9FDC: A5 74        LDA  $74
9FDE: 38           SEC  
9FDF: E5 73        SBC  $73
9FE1: 85 71        STA  $71
9FE3: A5 75        LDA  $75
9FE5: E5 72        SBC  $72
9FE7: 85 70        STA  $70
9FE9: B0 06        BCS  $9FF1
9FEB: A9 00        LDA  #$00
9FED: 85 70        STA  $70
9FEF: 85 71        STA  $71
9FF1: A5 37        LDA  $37
9FF3: D0 04        BNE  $9FF9
9FF5: 06 71        ASL  $71
9FF7: 26 70        ROL  $70
9FF9: A5 76        LDA  $76
9FFB: 38           SEC  
9FFC: E5 73        SBC  $73
9FFE: 85 73        STA  $73
A000: A5 77        LDA  $77
A002: E5 72        SBC  $72
A004: 85 72        STA  $72
A006: B0 06        BCS  $A00E
A008: A9 00        LDA  #$00
A00A: 85 72        STA  $72
A00C: 85 73        STA  $73
A00E: 18           CLC  
A00F: A5 71        LDA  $71
A011: 65 73        ADC  $73
A013: 85 73        STA  $73
A015: A5 70        LDA  $70
A017: 65 72        ADC  $72
A019: 85 72        STA  $72
A01B: 4C 76 B8     JMP  $B876
A01E: C9 01        CMP  #$01
A020: D0 0B        BNE  $A02D
A022: A9 BC        LDA  #$BC
A024: 85 74        STA  $74
A026: A9 02        LDA  #$02
A028: 85 75        STA  $75
A02A: 4C 61 B8     JMP  $B861
A02D: C9 02        CMP  #$02
A02F: D0 0B        BNE  $A03C
A031: A9 D5        LDA  #$D5
A033: 85 74        STA  $74
A035: A9 02        LDA  #$02
A037: 85 75        STA  $75
A039: 4C 61 B8     JMP  $B861
A03C: A9 02        LDA  #$02
A03E: 85 74        STA  $74
A040: A9 03        LDA  #$03
A042: 85 75        STA  $75
A044: 38           SEC  
A045: A5 73        LDA  $73
A047: E5 74        SBC  $74
A049: 85 73        STA  $73
A04B: A5 72        LDA  $72
A04D: E5 75        SBC  $75
A04F: 85 72        STA  $72
A051: B0 06        BCS  $A059
A053: A9 00        LDA  #$00
A055: 85 72        STA  $72
A057: 85 73        STA  $73
A059: 06 73        ASL  $73
A05B: 26 72        ROL  $72
A05D: A5 73        LDA  $73
A05F: 85 71        STA  $71
A061: A5 72        LDA  $72
A063: 85 70        STA  $70
A065: 06 73        ASL  $73
A067: 26 72        ROL  $72
A069: 06 73        ASL  $73
A06B: 26 72        ROL  $72
A06D: 18           CLC  
A06E: A5 71        LDA  $71
A070: 65 73        ADC  $73
A072: 85 73        STA  $73
A074: A5 70        LDA  $70
A076: 65 72        ADC  $72
A078: 85 72        STA  $72
A07A: A5 4C        LDA  $4C
A07C: F0 04        BEQ  $A082
A07E: 06 73        ASL  $73
A080: 26 72        ROL  $72
A082: A5 4E        LDA  $4E
A084: 0A           ASL  
A085: 0A           ASL  
A086: AA           TAX  
A087: 20 C8 B8     JSR  $B8C8
A08A: A5 37        LDA  $37
A08C: 0A           ASL  
A08D: A8           TAY  
A08E: B9 F3 20     LDA  $20F3,Y
A091: 85 72        STA  $72
A093: B9 F4 20     LDA  $20F4,Y
A096: 85 73        STA  $73
A098: 20 C8 B8     JSR  $B8C8
A09B: A5 60        LDA  $60
A09D: F0 0B        BEQ  $A0AA
A09F: A9 E8        LDA  #$E8
A0A1: 85 73        STA  $73
A0A3: A9 03        LDA  #$03
A0A5: 85 72        STA  $72
A0A7: 20 C8 B8     JSR  $B8C8
A0AA: 60           RTS  
A0AB: 18           CLC  
A0AC: BD A7 36     LDA  $36A7,X
A0AF: 65 73        ADC  $73
A0B1: 9D A7 36     STA  $36A7,X
A0B4: BD A6 36     LDA  $36A6,X
A0B7: 65 72        ADC  $72
A0B9: 9D A6 36     STA  $36A6,X
A0BC: 90 03        BCC  $A0C1
A0BE: FE A5 36     INC  $36A5,X
A0C1: BD A5 36     LDA  $36A5,X
A0C4: C9 0F        CMP  #$0F
A0C6: 90 2F        BCC  $A0F7
A0C8: C9 10        CMP  #$10
A0CA: B0 12        BCS  $A0DE
A0CC: BD A6 36     LDA  $36A6,X
A0CF: C9 42        CMP  #$42
A0D1: 90 24        BCC  $A0F7
A0D3: C9 43        CMP  #$43
A0D5: B0 07        BCS  $A0DE
A0D7: BD A7 36     LDA  $36A7,X
A0DA: C9 40        CMP  #$40
A0DC: 90 19        BCC  $A0F7
A0DE: BD A7 36     LDA  $36A7,X
A0E1: 38           SEC  
A0E2: E9 40        SBC  #$40
A0E4: 9D A7 36     STA  $36A7,X
A0E7: BD A6 36     LDA  $36A6,X
A0EA: E9 42        SBC  #$42
A0EC: 9D A6 36     STA  $36A6,X
A0EF: BD A5 36     LDA  $36A5,X
A0F2: E9 0F        SBC  #$0F
A0F4: 9D A5 36     STA  $36A5,X
A0F7: 60           RTS  
A0F8: A5 37        LDA  $37
A0FA: 0A           ASL  
A0FB: 0A           ASL  
A0FC: 85 72        STA  $72
A0FE: 0A           ASL  
A0FF: 65 72        ADC  $72
A101: 85 72        STA  $72
A103: A5 6C        LDA  $6C
A105: 0A           ASL  
A106: 65 72        ADC  $72
A108: A8           TAY  
A109: A5 4C        LDA  $4C
A10B: F0 14        BEQ  $A121
A10D: B9 AF 19     LDA  $19AF,Y
A110: C5 42        CMP  $42
A112: 90 22        BCC  $A136
A114: D0 1D        BNE  $A133
A116: B9 B0 19     LDA  $19B0,Y
A119: C5 41        CMP  $41
A11B: 90 19        BCC  $A136
A11D: F0 17        BEQ  $A136
A11F: D0 12        BNE  $A133
A121: B9 AF 19     LDA  $19AF,Y
A124: C5 42        CMP  $42
A126: F0 04        BEQ  $A12C
A128: B0 0C        BCS  $A136
A12A: 90 07        BCC  $A133
A12C: B9 B0 19     LDA  $19B0,Y
A12F: C5 41        CMP  $41
A131: B0 03        BCS  $A136
A133: A9 00        LDA  #$00
A135: 60           RTS  
A136: A9 01        LDA  #$01
A138: 60           RTS  
A139: A9 B8        LDA  #$B8
A13B: 85 7B        STA  $7B
A13D: A9 36        LDA  #$36
A13F: 85 7C        STA  $7C
A141: A9 9C        LDA  #$9C
A143: 85 79        STA  $79
A145: A9 36        LDA  #$36
A147: 85 7A        STA  $7A
A149: A5 4C        LDA  $4C
A14B: D0 04        BNE  $A151
A14D: A0 81        LDY  #$81
A14F: D0 02        BNE  $A153
A151: A0 01        LDY  #$01
A153: A6 63        LDX  $63
A155: A5 4C        LDA  $4C
A157: D0 04        BNE  $A15D
A159: 8A           TXA  
A15A: 09 01        ORA  #$01
A15C: AA           TAX  
A15D: 86 78        STX  $78
A15F: 20 04 B7     JSR  $B704
A162: A4 78        LDY  $78
A164: B9 BC 36     LDA  $36BC,Y
A167: 30 06        BMI  $A16F
A169: A9 7F        LDA  #$7F
A16B: A2 03        LDX  #$03
A16D: D0 04        BNE  $A173
A16F: A9 80        LDA  #$80
A171: A2 02        LDX  #$02
A173: 85 71        STA  $71
A175: 86 73        STX  $73
A177: A2 03        LDX  #$03
A179: C8           INY  
A17A: 98           TYA  
A17B: 88           DEY  
A17C: DD B8 36     CMP  $36B8,X
A17F: F0 03        BEQ  $A184
A181: CA           DEX  
A182: 10 F8        BPL  $A17C
A184: A9 78        LDA  #$78
A186: 85 7C        STA  $7C
A188: A9 07        LDA  #$07
A18A: 18           CLC  
A18B: 69 28        ADC  #$28
A18D: CA           DEX  
A18E: 10 FB        BPL  $A18B
A190: 85 7B        STA  $7B
A192: 84 78        STY  $78
A194: B9 08 37     LDA  $3708,Y
A197: D0 10        BNE  $A1A9
A199: 98           TYA  
A19A: 18           CLC  
A19B: 69 1C        ADC  #$1C
A19D: 48           PHA  
A19E: A9 10        LDA  #$10
A1A0: 85 79        STA  $79
A1A2: A9 21        LDA  #$21
A1A4: 85 7A        STA  $7A
A1A6: 4C D1 B9     JMP  $B9D1
A1A9: A9 00        LDA  #$00
A1AB: 48           PHA  
A1AC: A9 19        LDA  #$19
A1AE: 85 79        STA  $79
A1B0: A9 21        LDA  #$21
A1B2: 85 7A        STA  $7A
A1B4: 20 7D 92     JSR  $927D
A1B7: 68           PLA  
A1B8: AA           TAX  
A1B9: A0 00        LDY  #$00
A1BB: 8A           TXA  
A1BC: 91 7B        STA  ($7B),Y
A1BE: E6 7B        INC  $7B
A1C0: E6 7B        INC  $7B
A1C2: A4 78        LDY  $78
A1C4: B9 BC 36     LDA  $36BC,Y
A1C7: F0 24        BEQ  $A1ED
A1C9: 98           TYA  
A1CA: 0A           ASL  
A1CB: A8           TAY  
A1CC: B9 9C 36     LDA  $369C,Y
A1CF: 85 79        STA  $79
A1D1: B9 9D 36     LDA  $369D,Y
A1D4: 85 7A        STA  $7A
A1D6: A9 01        LDA  #$01
A1D8: 85 74        STA  $74
A1DA: 20 DC AB     JSR  $ABDC
A1DD: A0 05        LDY  #$05
A1DF: A5 71        LDA  $71
A1E1: 91 7B        STA  ($7B),Y
A1E3: A9 D8        LDA  #$D8
A1E5: 85 7C        STA  $7C
A1E7: A5 73        LDA  $73
A1E9: 91 7B        STA  ($7B),Y
A1EB: A4 78        LDY  $78
A1ED: 88           DEY  
A1EE: 30 03        BMI  $A1F3
A1F0: 4C 81 B9     JMP  $B981
A1F3: A2 07        LDX  #$07
A1F5: 20 77 A2     JSR  $A277
A1F8: 60           RTS  
A1F9: A2 1F        LDX  #$1F
A1FB: A9 00        LDA  #$00
A1FD: A4 4C        LDY  $4C
A1FF: D0 02        BNE  $A203
A201: A9 28        LDA  #$28
A203: 9D 84 36     STA  $3684,X
A206: CA           DEX  
A207: 10 FA        BPL  $A203
A209: A2 03        LDX  #$03
A20B: A9 00        LDA  #$00
A20D: 9D BC 36     STA  $36BC,X
A210: 9D 08 37     STA  $3708,X
A213: CA           DEX  
A214: 10 F7        BPL  $A20D
A216: A2 04        LDX  #$04
A218: A9 00        LDA  #$00
A21A: 9D B8 36     STA  $36B8,X
A21D: CA           DEX  
A21E: 10 FA        BPL  $A21A
A220: A5 63        LDA  $63
A222: A6 4C        LDX  $4C
A224: D0 02        BNE  $A228
A226: 09 01        ORA  #$01
A228: AA           TAX  
A229: E8           INX  
A22A: 8A           TXA  
A22B: CA           DEX  
A22C: 9D B8 36     STA  $36B8,X
A22F: E0 00        CPX  #$00
A231: D0 F7        BNE  $A22A
A233: 60           RTS  
A234: 20 94 98     JSR  $9894
A237: A9 FF        LDA  #$FF
A239: 85 79        STA  $79
A23B: A9 20        LDA  #$20
A23D: 85 7A        STA  $7A
A23F: A9 91        LDA  #$91
A241: 85 7B        STA  $7B
A243: A9 78        LDA  #$78
A245: 85 7C        STA  $7C
A247: 20 7D 92     JSR  $927D
A24A: A9 09        LDA  #$09
A24C: 85 79        STA  $79
A24E: A9 21        LDA  #$21
A250: 85 7A        STA  $7A
A252: A9 B9        LDA  #$B9
A254: 85 7B        STA  $7B
A256: A9 78        LDA  #$78
A258: 85 7C        STA  $7C
A25A: 20 7D 92     JSR  $927D
A25D: A5 4E        LDA  $4E
A25F: 18           CLC  
A260: 69 1C        ADC  #$1C
A262: 8D C1 78     STA  $78C1
A265: A4 4E        LDY  $4E
A267: C8           INY  
A268: B9 9E 1B     LDA  $1B9E,Y
A26B: 20 18 BB     JSR  $BB18
A26E: 85 6D        STA  $6D
A270: A9 09        LDA  #$09
A272: 20 AA B4     JSR  $B4AA
A275: 60           RTS  
A276: 20 6D 84     JSR  $846D
A279: A9 0A        LDA  #$0A
A27B: 20 AA B4     JSR  $B4AA
A27E: 20 AB BE     JSR  $BEAB
A281: A9 68        LDA  #$68
A283: 85 10        STA  $10
A285: A9 6D        LDA  #$6D
A287: 85 11        STA  $11
A289: A9 26        LDA  #$26
A28B: 85 12        STA  $12
A28D: A9 21        LDA  #$21
A28F: 85 13        STA  $13
A291: 20 33 91     JSR  $9133
A294: A9 68        LDA  #$68
A296: 85 10        STA  $10
A298: A9 D9        LDA  #$D9
A29A: 85 11        STA  $11
A29C: A9 75        LDA  #$75
A29E: 85 12        STA  $12
A2A0: A9 21        LDA  #$21
A2A2: 85 13        STA  $13
A2A4: 20 33 91     JSR  $9133
A2A7: A9 01        LDA  #$01
A2A9: 85 68        STA  $68
A2AB: 85 6F        STA  $6F
A2AD: 20 88 AB     JSR  $AB88
A2B0: 20 77 84     JSR  $8477
A2B3: A9 05        LDA  #$05
A2B5: 20 B6 92     JSR  $92B6
A2B8: A9 0B        LDA  #$0B
A2BA: 8D 11 D0     STA  $D011
A2BD: A9 00        LDA  #$00
A2BF: 85 68        STA  $68
A2C1: 60           RTS  
A2C2: A9 00        LDA  #$00
A2C4: A0 02        LDY  #$02
A2C6: 86 80        STX  $80
A2C8: A6 4E        LDX  $4E
A2CA: E0 02        CPX  #$02
A2CC: B0 0B        BCS  $A2D9
A2CE: 99 39 78     STA  $7839,Y
A2D1: 99 61 78     STA  $7861,Y
A2D4: 88           DEY  
A2D5: 10 F7        BPL  $A2CE
A2D7: 30 09        BMI  $A2E2
A2D9: 99 89 78     STA  $7889,Y
A2DC: 99 B1 78     STA  $78B1,Y
A2DF: 88           DEY  
A2E0: 10 F7        BPL  $A2D9
A2E2: A6 80        LDX  $80
A2E4: 60           RTS  
A2E5: A0 09        LDY  #$09
A2E7: A9 41        LDA  #$41
A2E9: 99 AC 7B     STA  $7BAC,Y
A2EC: 99 6C 7A     STA  $7A6C,Y
A2EF: A9 09        LDA  #$09
A2F1: 99 AC DB     STA  $DBAC,Y
A2F4: 99 6C DA     STA  $DA6C,Y
A2F7: 88           DEY  
A2F8: 10 ED        BPL  $A2E7
A2FA: 60           RTS  
A2FB: A0 0C        LDY  #$0C
A2FD: 99 91 D8     STA  $D891,Y
A300: 99 B9 D8     STA  $D8B9,Y
A303: 88           DEY  
A304: 10 F7        BPL  $A2FD
A306: 60           RTS  
A307: A9 00        LDA  #$00
A309: 8D 0A C6     STA  $C60A
A30C: 8D 0B C6     STA  $C60B
A30F: 8D 09 C6     STA  $C609
A312: 8D 08 C6     STA  $C608
A315: 8D 0C C6     STA  $C60C
A318: 8D 0D C6     STA  $C60D
A31B: 8D 16 C6     STA  $C616
A31E: 8D 17 C6     STA  $C617
A321: 8D 18 C6     STA  $C618
A324: 8D 19 C6     STA  $C619
A327: A9 01        LDA  #$01
A329: 8D 00 37     STA  $3700
A32C: 8D 01 37     STA  $3701
A32F: A9 7F        LDA  #$7F
A331: 8D 0E C6     STA  $C60E
A334: 8D 0F C6     STA  $C60F
A337: A2 01        LDX  #$01
A339: A9 62        LDA  #$62
A33B: 9D F4 37     STA  $37F4,X
A33E: A9 63        LDA  #$63
A340: 9D F8 37     STA  $37F8,X
A343: A9 00        LDA  #$00
A345: 9D FA 37     STA  $37FA,X
A348: 9D F6 37     STA  $37F6,X
A34B: CA           DEX  
A34C: 10 EB        BPL  $A339
A34E: A9 78        LDA  #$78
A350: 85 11        STA  $11
A352: A9 D8        LDA  #$D8
A354: 85 13        STA  $13
A356: A5 4E        LDA  $4E
A358: 85 80        STA  $80
A35A: A2 00        LDX  #$00
A35C: A0 00        LDY  #$00
A35E: B9 B8 36     LDA  $36B8,Y
A361: C5 80        CMP  $80
A363: F0 08        BEQ  $A36D
A365: C8           INY  
A366: C0 04        CPY  #$04
A368: F0 21        BEQ  $A38B
A36A: 4C 7B BB     JMP  $BB7B
A36D: A9 39        LDA  #$39
A36F: C0 00        CPY  #$00
A371: F0 07        BEQ  $A37A
A373: 18           CLC  
A374: 69 28        ADC  #$28
A376: 88           DEY  
A377: 4C 8C BB     JMP  $BB8C
A37A: 85 10        STA  $10
A37C: 85 12        STA  $12
A37E: A0 02        LDY  #$02
A380: A9 84        LDA  #$84
A382: 91 10        STA  ($10),Y
A384: A9 01        LDA  #$01
A386: 91 12        STA  ($12),Y
A388: 88           DEY  
A389: 10 F5        BPL  $A380
A38B: E0 01        CPX  #$01
A38D: F0 06        BEQ  $A395
A38F: E8           INX  
A390: E6 80        INC  $80
A392: 4C 79 BB     JMP  $BB79
A395: A2 6B        LDX  #$6B
A397: A0 03        LDY  #$03
A399: 8A           TXA  
A39A: 99 CA 7A     STA  $7ACA,Y
A39D: 99 B2 7A     STA  $7AB2,Y
A3A0: A9 07        LDA  #$07
A3A2: 99 CA DA     STA  $DACA,Y
A3A5: 99 B2 DA     STA  $DAB2,Y
A3A8: CA           DEX  
A3A9: 88           DEY  
A3AA: 10 ED        BPL  $A399
A3AC: A4 4E        LDY  $4E
A3AE: B9 9E 1B     LDA  $1B9E,Y
A3B1: 8D C1 DA     STA  $DAC1
A3B4: 8D C2 DA     STA  $DAC2
A3B7: 8D C3 DA     STA  $DAC3
A3BA: 8D C5 37     STA  $37C5
A3BD: 8D C7 37     STA  $37C7
A3C0: 98           TYA  
A3C1: 18           CLC  
A3C2: 69 1B        ADC  #$1B
A3C4: 8D C1 7A     STA  $7AC1
A3C7: C8           INY  
A3C8: B9 9E 1B     LDA  $1B9E,Y
A3CB: 8D A9 DA     STA  $DAA9
A3CE: 8D AA DA     STA  $DAAA
A3D1: 8D AB DA     STA  $DAAB
A3D4: 8D C4 37     STA  $37C4
A3D7: 8D C6 37     STA  $37C6
A3DA: 98           TYA  
A3DB: 18           CLC  
A3DC: 69 1B        ADC  #$1B
A3DE: 8D A9 7A     STA  $7AA9
A3E1: A0 01        LDY  #$01
A3E3: A9 10        LDA  #$10
A3E5: 99 AA 7A     STA  $7AAA,Y
A3E8: 99 C2 7A     STA  $7AC2,Y
A3EB: C9 15        CMP  #$15
A3ED: F0 06        BEQ  $A3F5
A3EF: A9 15        LDA  #$15
A3F1: 88           DEY  
A3F2: 4C 02 BC     JMP  $BC02
A3F5: 60           RTS  
A3F6: A9 00        LDA  #$00
A3F8: 85 70        STA  $70
A3FA: C0 00        CPY  #$00
A3FC: 10 06        BPL  $A404
A3FE: E6 70        INC  $70
A400: 98           TYA  
A401: 29 7F        AND  #$7F
A403: A8           TAY  
A404: B1 7B        LDA  ($7B),Y
A406: C5 79        CMP  $79
A408: F0 03        BEQ  $A40D
A40A: 4C 32 BC     JMP  $BC32
A40D: C8           INY  
A40E: B1 7B        LDA  ($7B),Y
A410: 88           DEY  
A411: C5 7A        CMP  $7A
A413: F0 16        BEQ  $A42B
A415: 08           PHP  
A416: A5 70        LDA  $70
A418: D0 05        BNE  $A41F
A41A: 28           PLP  
A41B: 90 05        BCC  $A422
A41D: B0 0C        BCS  $A42B
A41F: 28           PLP  
A420: 90 09        BCC  $A42B
A422: A5 79        LDA  $79
A424: 91 7B        STA  ($7B),Y
A426: C8           INY  
A427: A5 7A        LDA  $7A
A429: 91 7B        STA  ($7B),Y
A42B: 60           RTS  
A42C: A0 78        LDY  #$78
A42E: A5 6A        LDA  $6A
A430: 29 03        AND  #$03
A432: D0 24        BNE  $A458
A434: A5 36        LDA  $36
A436: D0 0B        BNE  $A443
A438: A9 F0        LDA  #$F0
A43A: 85 81        STA  $81
A43C: A9 D8        LDA  #$D8
A43E: 85 82        STA  $82
A440: 4C 68 BC     JMP  $BC68
A443: A9 EF        LDA  #$EF
A445: 85 81        STA  $81
A447: A9 D8        LDA  #$D8
A449: 85 82        STA  $82
A44B: B1 81        LDA  ($81),Y
A44D: 18           CLC  
A44E: 69 01        ADC  #$01
A450: 09 08        ORA  #$08
A452: 91 81        STA  ($81),Y
A454: 88           DEY  
A455: 88           DEY  
A456: 10 F3        BPL  $A44B
A458: 60           RTS  
A459: A5 3E        LDA  $3E
A45B: F0 1F        BEQ  $A47C
A45D: A9 06        LDA  #$06
A45F: 8D CA 37     STA  $37CA
A462: AD DA 37     LDA  $37DA
A465: 38           SEC  
A466: E9 01        SBC  #$01
A468: 8D DA 37     STA  $37DA
A46B: D0 0F        BNE  $A47C
A46D: AD B4 37     LDA  $37B4
A470: 29 20        AND  #$20
A472: F0 09        BEQ  $A47D
A474: AD B4 37     LDA  $37B4
A477: 29 DF        AND  #$DF
A479: 8D B4 37     STA  $37B4
A47C: 60           RTS  
A47D: 8D FA 37     STA  $37FA
A480: 60           RTS  
A481: A2 01        LDX  #$01
A483: A5 4C        LDA  $4C
A485: F0 12        BEQ  $A499
A487: A2 00        LDX  #$00
A489: A5 48        LDA  $48
A48B: 85 42        STA  $42
A48D: A5 47        LDA  $47
A48F: 85 41        STA  $41
A491: BD 02 37     LDA  $3702,X
A494: D0 4C        BNE  $A4E2
A496: 4C C4 BC     JMP  $BCC4
A499: BD 12 C6     LDA  $C612,X
A49C: D0 02        BNE  $A4A0
A49E: A9 28        LDA  #$28
A4A0: 85 41        STA  $41
A4A2: BD 14 C6     LDA  $C614,X
A4A5: 85 42        STA  $42
A4A7: 20 15 B9     JSR  $B915
A4AA: F0 36        BEQ  $A4E2
A4AC: A5 37        LDA  $37
A4AE: C9 02        CMP  #$02
A4B0: F0 22        BEQ  $A4D4
A4B2: C9 04        CMP  #$04
A4B4: D0 07        BNE  $A4BD
A4B6: AD 49 37     LDA  $3749
A4B9: 30 02        BMI  $A4BD
A4BB: D0 17        BNE  $A4D4
A4BD: A9 9E        LDA  #$9E
A4BF: 9D 40 37     STA  $3740,X
A4C2: 20 16 9C     JSR  $9C16
A4C5: A9 57        LDA  #$57
A4C7: 9D F6 37     STA  $37F6,X
A4CA: A9 56        LDA  #$56
A4CC: 9D F4 37     STA  $37F4,X
A4CF: A9 5A        LDA  #$5A
A4D1: 9D F8 37     STA  $37F8,X
A4D4: A9 0C        LDA  #$0C
A4D6: 20 AA B4     JSR  $B4AA
A4D9: A9 01        LDA  #$01
A4DB: 8D 4C 37     STA  $374C
A4DE: CA           DEX  
A4DF: 10 B8        BPL  $A499
A4E1: 60           RTS  
A4E2: A9 1C        LDA  #$1C
A4E4: 9D 40 37     STA  $3740,X
A4E7: 4C FB BC     JMP  $BCFB
A4EA: BD E8 37     LDA  $37E8,X
A4ED: 38           SEC  
A4EE: E9 15        SBC  #$15
A4F0: 9D E6 37     STA  $37E6,X
A4F3: 9D E4 37     STA  $37E4,X
A4F6: 60           RTS  
A4F7: BD D8 37     LDA  $37D8,X
A4FA: 38           SEC  
A4FB: E9 09        SBC  #$09
A4FD: 9D D4 37     STA  $37D4,X
A500: 18           CLC  
A501: 69 18        ADC  #$18
A503: 9D D6 37     STA  $37D6,X
A506: 60           RTS  
A507: 20 6D 84     JSR  $846D
A50A: A5 70        LDA  $70
A50C: F0 15        BEQ  $A523
A50E: A2 03        LDX  #$03
A510: BD BC 36     LDA  $36BC,X
A513: 30 05        BMI  $A51A
A515: F0 03        BEQ  $A51A
A517: 4C 3B BD     JMP  $BD3B
A51A: CA           DEX  
A51B: 10 F3        BPL  $A510
A51D: 60           RTS  
A51E: BD 08 37     LDA  $3708,X
A521: D0 F7        BNE  $A51A
A523: 20 AB BE     JSR  $BEAB
A526: A9 01        LDA  #$01
A528: 85 68        STA  $68
A52A: A5 70        LDA  $70
A52C: D0 08        BNE  $A536
A52E: 20 58 BE     JSR  $BE58
A531: A9 10        LDA  #$10
A533: 4C 61 BD     JMP  $BD61
A536: A5 63        LDA  $63
A538: F0 15        BEQ  $A54F
A53A: A9 0E        LDA  #$0E
A53C: 20 AA B4     JSR  $B4AA
A53F: 20 71 BD     JSR  $BD71
A542: A9 08        LDA  #$08
A544: 48           PHA  
A545: 20 77 84     JSR  $8477
A548: 68           PLA  
A549: 20 B6 92     JSR  $92B6
A54C: 20 6D 84     JSR  $846D
A54F: A9 00        LDA  #$00
A551: 85 68        STA  $68
A553: 60           RTS  
A554: A2 03        LDX  #$03
A556: BD B8 36     LDA  $36B8,X
A559: 9D C0 36     STA  $36C0,X
A55C: CA           DEX  
A55D: 10 F7        BPL  $A556
A55F: 20 37 BE     JSR  $BE37
A562: A9 C8        LDA  #$C8
A564: 85 12        STA  $12
A566: A9 1C        LDA  #$1C
A568: 85 13        STA  $13
A56A: A9 0D        LDA  #$0D
A56C: 85 10        STA  $10
A56E: A9 6E        LDA  #$6E
A570: 85 11        STA  $11
A572: 20 33 91     JSR  $9133
A575: 20 E2 BD     JSR  $BDE2
A578: 20 0D BE     JSR  $BE0D
A57B: C6 70        DEC  $70
A57D: D0 01        BNE  $A580
A57F: 60           RTS  
A580: 20 A1 BD     JSR  $BDA1
A583: 60           RTS  
A584: A9 62        LDA  #$62
A586: 85 10        STA  $10
A588: A9 6E        LDA  #$6E
A58A: 85 11        STA  $11
A58C: A2 00        LDX  #$00
A58E: 86 71        STX  $71
A590: 86 72        STX  $72
A592: E4 63        CPX  $63
A594: F0 2E        BEQ  $A5C4
A596: A0 00        LDY  #$00
A598: BD D6 1C     LDA  $1CD6,X
A59B: 91 10        STA  ($10),Y
A59D: E8           INX  
A59E: C8           INY  
A59F: A5 71        LDA  $71
A5A1: 18           CLC  
A5A2: 69 01        ADC  #$01
A5A4: 85 71        STA  $71
A5A6: C9 03        CMP  #$03
A5A8: 90 EE        BCC  $A598
A5AA: A9 00        LDA  #$00
A5AC: 85 71        STA  $71
A5AE: E6 72        INC  $72
A5B0: A5 72        LDA  $72
A5B2: C5 63        CMP  $63
A5B4: B0 0E        BCS  $A5C4
A5B6: A5 10        LDA  $10
A5B8: 18           CLC  
A5B9: 69 50        ADC  #$50
A5BB: 90 02        BCC  $A5BF
A5BD: E6 11        INC  $11
A5BF: 85 10        STA  $10
A5C1: 4C B3 BD     JMP  $BDB3
A5C4: 60           RTS  
A5C5: A2 00        LDX  #$00
A5C7: 86 74        STX  $74
A5C9: A9 1C        LDA  #$1C
A5CB: 85 10        STA  $10
A5CD: A9 6E        LDA  #$6E
A5CF: 85 11        STA  $11
A5D1: A9 10        LDA  #$10
A5D3: 85 12        STA  $12
A5D5: A9 21        LDA  #$21
A5D7: 85 13        STA  $13
A5D9: 20 33 91     JSR  $9133
A5DC: A5 10        LDA  $10
A5DE: 18           CLC  
A5DF: 69 48        ADC  #$48
A5E1: 90 02        BCC  $A5E5
A5E3: E6 11        INC  $11
A5E5: 85 10        STA  $10
A5E7: E6 74        INC  $74
A5E9: A5 74        LDA  $74
A5EB: C5 70        CMP  $70
A5ED: 90 E2        BCC  $A5D1
A5EF: 60           RTS  
A5F0: A6 63        LDX  $63
A5F2: E8           INX  
A5F3: 86 75        STX  $75
A5F5: A2 00        LDX  #$00
A5F7: A0 00        LDY  #$00
A5F9: A9 24        LDA  #$24
A5FB: 85 10        STA  $10
A5FD: A9 6E        LDA  #$6E
A5FF: 85 11        STA  $11
A601: BD C0 36     LDA  $36C0,X
A604: 18           CLC  
A605: 69 1B        ADC  #$1B
A607: 91 10        STA  ($10),Y
A609: A5 10        LDA  $10
A60B: 18           CLC  
A60C: 69 50        ADC  #$50
A60E: 90 02        BCC  $A612
A610: E6 11        INC  $11
A612: 85 10        STA  $10
A614: E8           INX  
A615: E4 75        CPX  $75
A617: 90 E8        BCC  $A601
A619: 60           RTS  
A61A: A2 00        LDX  #$00
A61C: 86 70        STX  $70
A61E: 86 72        STX  $72
A620: A0 FF        LDY  #$FF
A622: C8           INY  
A623: C0 04        CPY  #$04
A625: F0 13        BEQ  $A63A
A627: B9 C0 36     LDA  $36C0,Y
A62A: F0 0E        BEQ  $A63A
A62C: E6 72        INC  $72
A62E: AA           TAX  
A62F: CA           DEX  
A630: BD 08 37     LDA  $3708,X
A633: D0 ED        BNE  $A622
A635: E6 70        INC  $70
A637: 4C 3F BE     JMP  $BE3F
A63A: 60           RTS  
A63B: A2 03        LDX  #$03
A63D: BD 80 36     LDA  $3680,X
A640: D0 1D        BNE  $A65F
A642: CA           DEX  
A643: 10 F8        BPL  $A63D
A645: A9 14        LDA  #$14
A647: 85 10        STA  $10
A649: A9 6E        LDA  #$6E
A64B: 85 11        STA  $11
A64D: A9 AD        LDA  #$AD
A64F: 85 12        STA  $12
A651: A9 17        LDA  #$17
A653: 85 13        STA  $13
A655: 20 33 91     JSR  $9133
A658: A5 63        LDA  $63
A65A: D0 16        BNE  $A672
A65C: 4C 0D 81     JMP  $810D
A65F: A9 0C        LDA  #$0C
A661: 85 10        STA  $10
A663: A9 6E        LDA  #$6E
A665: 85 11        STA  $11
A667: A9 E0        LDA  #$E0
A669: 85 12        STA  $12
A66B: A9 1C        LDA  #$1C
A66D: 85 13        STA  $13
A66F: 20 33 91     JSR  $9133
A672: A2 03        LDX  #$03
A674: BD B4 36     LDA  $36B4,X
A677: 9D C0 36     STA  $36C0,X
A67A: CA           DEX  
A67B: 10 F7        BPL  $A674
A67D: 20 37 BE     JSR  $BE37
A680: A5 72        LDA  $72
A682: 85 70        STA  $70
A684: 20 0D BE     JSR  $BE0D
A687: 20 E2 BD     JSR  $BDE2
A68A: 20 A1 BD     JSR  $BDA1
A68D: 60           RTS  
A68E: A9 1B        LDA  #$1B
A690: 8D 11 D0     STA  $D011
A693: A9 00        LDA  #$00
A695: 8D 21 D0     STA  $D021
A698: A9 E0        LDA  #$E0
A69A: 85 10        STA  $10
A69C: A9 D9        LDA  #$D9
A69E: 85 11        STA  $11
A6A0: A9 C8        LDA  #$C8
A6A2: 85 12        STA  $12
A6A4: A9 17        LDA  #$17
A6A6: 85 13        STA  $13
A6A8: 20 33 91     JSR  $9133
A6AB: A9 F0        LDA  #$F0
A6AD: 85 10        STA  $10
A6AF: A9 6C        LDA  #$6C
A6B1: 85 11        STA  $11
A6B3: A9 B9        LDA  #$B9
A6B5: 85 12        STA  $12
A6B7: A9 17        LDA  #$17
A6B9: 85 13        STA  $13
A6BB: 20 33 91     JSR  $9133
A6BE: 60           RTS  
A6BF: 20 19 A3     JSR  $A319
A6C2: 20 DA A6     JSR  $A6DA
A6C5: A9 B1        LDA  #$B1
A6C7: 85 3A        STA  $3A
A6C9: A9 8A        LDA  #$8A
A6CB: 85 3B        STA  $3B
A6CD: A9 AC        LDA  #$AC
A6CF: 85 38        STA  $38
A6D1: A9 9F        LDA  #$9F
A6D3: 85 39        STA  $39
A6D5: A9 92        LDA  #$92
A6D7: 85 12        STA  $12
A6D9: A9 1E        LDA  #$1E
A6DB: 85 13        STA  $13
A6DD: A9 AC        LDA  #$AC
A6DF: 85 38        STA  $38
A6E1: A9 9F        LDA  #$9F
A6E3: 85 39        STA  $39
A6E5: A9 00        LDA  #$00
A6E7: 85 10        STA  $10
A6E9: A9 72        LDA  #$72
A6EB: 85 11        STA  $11
A6ED: A9 DD        LDA  #$DD
A6EF: 85 19        STA  $19
A6F1: 20 19 91     JSR  $9119
A6F4: A4 4E        LDY  $4E
A6F6: B9 9F 1B     LDA  $1B9F,Y
A6F9: 18           CLC  
A6FA: 8D C4 37     STA  $37C4
A6FD: A9 06        LDA  #$06
A6FF: 8D C6 37     STA  $37C6
A702: A9 A2        LDA  #$A2
A704: 85 12        STA  $12
A706: A9 17        LDA  #$17
A708: 85 13        STA  $13
A70A: A9 B8        LDA  #$B8
A70C: 85 10        STA  $10
A70E: A9 D9        LDA  #$D9
A710: 85 11        STA  $11
A712: 20 33 91     JSR  $9133
A715: 20 3F 99     JSR  $993F
A718: A9 00        LDA  #$00
A71A: 8D 00 37     STA  $3700
A71D: 8D 01 37     STA  $3701
A720: 8D 02 37     STA  $3702
A723: 8D 03 37     STA  $3703
A726: 8D 34 C6     STA  $C634
A729: 8D 30 C6     STA  $C630
A72C: 8D F8 37     STA  $37F8
A72F: 8D FA 37     STA  $37FA
A732: 8D 48 37     STA  $3748
A735: 8D 49 37     STA  $3749
A738: 85 48        STA  $48
A73A: 85 47        STA  $47
A73C: 85 42        STA  $42
A73E: 85 41        STA  $41
A740: A9 01        LDA  #$01
A742: 85 12        STA  $12
A744: A9 1E        LDA  #$1E
A746: 85 13        STA  $13
A748: A9 B8        LDA  #$B8
A74A: 85 10        STA  $10
A74C: A9 79        LDA  #$79
A74E: 85 11        STA  $11
A750: 20 33 91     JSR  $9133
A753: A9 90        LDA  #$90
A755: 8D D4 37     STA  $37D4
A758: A9 A8        LDA  #$A8
A75A: 8D D6 37     STA  $37D6
A75D: A9 B8        LDA  #$B8
A75F: 8D E6 37     STA  $37E6
A762: A9 B0        LDA  #$B0
A764: 8D E4 37     STA  $37E4
A767: A9 7C        LDA  #$7C
A769: 8D F4 37     STA  $37F4
A76C: A9 84        LDA  #$84
A76E: 8D F6 37     STA  $37F6
A771: A9 12        LDA  #$12
A773: 8D 32 C6     STA  $C632
A776: 8D 33 C6     STA  $C633
A779: A9 0E        LDA  #$0E
A77B: 8D 34 C6     STA  $C634
A77E: A9 7D        LDA  #$7D
A780: 85 2A        STA  $2A
A782: A5 4D        LDA  $4D
A784: D0 05        BNE  $A78B
A786: A9 07        LDA  #$07
A788: 20 AA B4     JSR  $B4AA
A78B: A9 00        LDA  #$00
A78D: 60           RTS  
A78E: A5 34        LDA  $34
A790: F0 10        BEQ  $A7A2
A792: AD 49 37     LDA  $3749
A795: D0 0B        BNE  $A7A2
A797: 20 35 C0     JSR  $C035
A79A: AD 02 37     LDA  $3702
A79D: D0 03        BNE  $A7A2
A79F: 4C 79 B4     JMP  $B479
A7A2: 60           RTS  
A7A3: A9 07        LDA  #$07
A7A5: 85 12        STA  $12
A7A7: A9 1D        LDA  #$1D
A7A9: 85 13        STA  $13
A7AB: A9 B8        LDA  #$B8
A7AD: 85 10        STA  $10
A7AF: A9 79        LDA  #$79
A7B1: 85 11        STA  $11
A7B3: 20 33 91     JSR  $9133
A7B6: A9 06        LDA  #$06
A7B8: 8D C0 37     STA  $37C0
A7BB: A9 00        LDA  #$00
A7BD: 8D C2 37     STA  $37C2
A7C0: 8D F6 37     STA  $37F6
A7C3: A9 74        LDA  #$74
A7C5: 8D F4 37     STA  $37F4
A7C8: A9 70        LDA  #$70
A7CA: 8D F0 37     STA  $37F0
A7CD: 8D F2 37     STA  $37F2
A7D0: A9 A2        LDA  #$A2
A7D2: 85 12        STA  $12
A7D4: A9 17        LDA  #$17
A7D6: 85 13        STA  $13
A7D8: A9 B8        LDA  #$B8
A7DA: 85 10        STA  $10
A7DC: A9 D9        LDA  #$D9
A7DE: 85 11        STA  $11
A7E0: 20 33 91     JSR  $9133
A7E3: EE 49 37     INC  $3749
A7E6: A9 30        LDA  #$30
A7E8: 8D D4 37     STA  $37D4
A7EB: A9 28        LDA  #$28
A7ED: 8D D0 37     STA  $37D0
A7F0: 8D D2 37     STA  $37D2
A7F3: A9 AD        LDA  #$AD
A7F5: 8D E4 37     STA  $37E4
A7F8: 8D E0 37     STA  $37E0
A7FB: 18           CLC  
A7FC: 69 05        ADC  #$05
A7FE: 8D E2 37     STA  $37E2
A801: 20 E8 C0     JSR  $C0E8
A804: 60           RTS  
A805: 18           CLC  
A806: 69 85        ADC  #$85
A808: 8D 4B 37     STA  $374B
A80B: F0 0A        BEQ  $A817
A80D: 49 FE        EOR  #$FE
A80F: 8D 4B 37     STA  $374B
A812: A9 0F        LDA  #$0F
A814: 8D 4A 37     STA  $374A
A817: 60           RTS  
A818: AD F4 37     LDA  $37F4
A81B: C9 7A        CMP  #$7A
A81D: B0 E6        BCS  $A805
A81F: A9 7A        LDA  #$7A
A821: 38           SEC  
A822: ED F4 37     SBC  $37F4
A825: AA           TAX  
A826: BD 96 17     LDA  $1796,X
A829: AC F4 37     LDY  $37F4
A82C: C0 78        CPY  #$78
A82E: F0 03        BEQ  $A833
A830: 6D 30 C6     ADC  $C630
A833: 8D DE 37     STA  $37DE
A836: 8A           TXA  
A837: 18           CLC  
A838: 69 06        ADC  #$06
A83A: AA           TAX  
A83B: BD 96 17     LDA  $1796,X
A83E: 8D EE 37     STA  $37EE
A841: A9 01        LDA  #$01
A843: 8D 02 37     STA  $3702
A846: A9 AC        LDA  #$AC
A848: 85 38        STA  $38
A84A: A9 9F        LDA  #$9F
A84C: 85 39        STA  $39
A84E: AD F6 37     LDA  $37F6
A851: 8D FE 37     STA  $37FE
A854: A9 00        LDA  #$00
A856: 8D FC 37     STA  $37FC
A859: 8D F6 37     STA  $37F6
A85C: 85 34        STA  $34
A85E: A9 06        LDA  #$06
A860: 8D CE 37     STA  $37CE
A863: 60           RTS  
A864: A9 00        LDA  #$00
A866: 85 42        STA  $42
A868: 85 41        STA  $41
A86A: 85 48        STA  $48
A86C: 85 47        STA  $47
A86E: AD B4 37     LDA  $37B4
A871: 18           CLC  
A872: 6A           ROR  
A873: 6E D0 37     ROR  $37D0
A876: AD D0 37     LDA  $37D0
A879: 38           SEC  
A87A: E9 29        SBC  #$29
A87C: 85 80        STA  $80
A87E: AD E0 37     LDA  $37E0
A881: 38           SEC  
A882: E9 B5        SBC  #$B5
A884: B0 02        BCS  $A888
A886: 49 FF        EOR  #$FF
A888: C9 0A        CMP  #$0A
A88A: 90 03        BCC  $A88F
A88C: 38           SEC  
A88D: E9 0A        SBC  #$0A
A88F: 18           CLC  
A890: 6A           ROR  
A891: 65 80        ADC  $80
A893: 85 80        STA  $80
A895: C9 18        CMP  #$18
A897: 90 11        BCC  $A8AA
A899: 38           SEC  
A89A: E9 18        SBC  #$18
A89C: 85 80        STA  $80
A89E: A5 42        LDA  $42
A8A0: 18           CLC  
A8A1: 69 14        ADC  #$14
A8A3: 85 42        STA  $42
A8A5: A5 80        LDA  $80
A8A7: 4C B2 C0     JMP  $C0B2
A8AA: 4A           LSR  
A8AB: 85 81        STA  $81
A8AD: 4A           LSR  
A8AE: 18           CLC  
A8AF: 65 81        ADC  $81
A8B1: 85 81        STA  $81
A8B3: 4A           LSR  
A8B4: 4A           LSR  
A8B5: 65 81        ADC  $81
A8B7: 18           CLC  
A8B8: 65 42        ADC  $42
A8BA: 85 42        STA  $42
A8BC: C9 63        CMP  #$63
A8BE: 90 04        BCC  $A8C4
A8C0: A9 63        LDA  #$63
A8C2: 85 42        STA  $42
A8C4: A5 2A        LDA  $2A
A8C6: 18           CLC  
A8C7: 6A           ROR  
A8C8: 85 41        STA  $41
A8CA: 60           RTS  
A8CB: A9 01        LDA  #$01
A8CD: 8D D4 D9     STA  $D9D4
A8D0: 8D D5 D9     STA  $D9D5
A8D3: 8D DA D9     STA  $D9DA
A8D6: 8D DB D9     STA  $D9DB
A8D9: 8D DC D9     STA  $D9DC
A8DC: 8D F7 D9     STA  $D9F7
A8DF: 8D F8 D9     STA  $D9F8
A8E2: 8D 19 DA     STA  $DA19
A8E5: 8D 1A DA     STA  $DA1A
A8E8: 8D 3B DA     STA  $DA3B
A8EB: 8D 3C DA     STA  $DA3C
A8EE: 60           RTS  
A8EF: 60           RTS  
A8F0: A5 4B        LDA  $4B
A8F2: D0 FB        BNE  $A8EF
A8F4: AD 48 37     LDA  $3748
A8F7: F0 F6        BEQ  $A8EF
A8F9: CE 32 C6     DEC  $C632
A8FC: F0 01        BEQ  $A8FF
A8FE: 60           RTS  
A8FF: A9 7C        LDA  #$7C
A901: 85 38        STA  $38
A903: A9 A4        LDA  #$A4
A905: 85 39        STA  $39
A907: E6 2A        INC  $2A
A909: A5 2A        LDA  $2A
A90B: C9 BD        CMP  #$BD
A90D: B0 4C        BCS  $A95B
A90F: EE F6 37     INC  $37F6
A912: EE F4 37     INC  $37F4
A915: AD F4 37     LDA  $37F4
A918: C9 7A        CMP  #$7A
A91A: D0 0D        BNE  $A929
A91C: A9 02        LDA  #$02
A91E: 8D C6 37     STA  $37C6
A921: A9 06        LDA  #$06
A923: 20 AA B4     JSR  $B4AA
A926: 4C 58 C1     JMP  $C158
A929: C9 7B        CMP  #$7B
A92B: D0 08        BNE  $A935
A92D: A9 06        LDA  #$06
A92F: 8D C6 37     STA  $37C6
A932: 4C 58 C1     JMP  $C158
A935: EE D4 37     INC  $37D4
A938: EE 30 C6     INC  $C630
A93B: C9 7D        CMP  #$7D
A93D: D0 19        BNE  $A958
A93F: 8D F6 37     STA  $37F6
A942: A9 00        LDA  #$00
A944: 8D 34 C6     STA  $C634
A947: A9 75        LDA  #$75
A949: 8D F4 37     STA  $37F4
A94C: C6 2A        DEC  $2A
A94E: AC 33 C6     LDY  $C633
A951: 88           DEY  
A952: 88           DEY  
A953: F0 03        BEQ  $A958
A955: 8C 33 C6     STY  $C633
A958: 20 7F C1     JSR  $C17F
A95B: AD 33 C6     LDA  $C633
A95E: 8D 32 C6     STA  $C632
A961: 60           RTS  
A962: AE 34 C6     LDX  $C634
A965: BD 86 17     LDA  $1786,X
A968: 18           CLC  
A969: 6D 30 C6     ADC  $C630
A96C: 8D D6 37     STA  $37D6
A96F: E8           INX  
A970: BD 86 17     LDA  $1786,X
A973: 8D E6 37     STA  $37E6
A976: EE 34 C6     INC  $C634
A979: EE 34 C6     INC  $C634
A97C: 60           RTS  
A97D: A9 85        LDA  #$85
A97F: 85 12        STA  $12
A981: A9 21        LDA  #$21
A983: 85 13        STA  $13
A985: A9 B9        LDA  #$B9
A987: 85 10        STA  $10
A989: A9 78        LDA  #$78
A98B: 85 11        STA  $11
A98D: 20 33 91     JSR  $9133
A990: A6 4E        LDX  $4E
A992: A9 84        LDA  #$84
A994: 8D CF 01     STA  $01CF
A997: BF           ???  
A998: 78           SEI  
A999: 8D C0 78     STA  $78C0
A99C: 8D C1 78     STA  $78C1
A99F: A0 00        LDY  #$00
A9A1: A9 01        LDA  #$01
A9A3: 85 70        STA  $70
A9A5: 20 CA C1     JSR  $C1CA
A9A8: 20 CA C1     JSR  $C1CA
A9AB: 20 CA C1     JSR  $C1CA
A9AE: 60           RTS  
A9AF: BD 16 C6     LDA  $C616,X
A9B2: C5 70        CMP  $70
A9B4: 90 04        BCC  $A9BA
A9B6: A9 02        LDA  #$02
A9B8: D0 02        BNE  $A9BC
A9BA: A9 01        LDA  #$01
A9BC: 99 CF 01     STA  $01CF,Y
A9BF: BF           ???  
A9C0: D8           CLD  
A9C1: C8           INY  
A9C2: E6 70        INC  $70
A9C4: 60           RTS  
A9C5: A9 01        LDA  #$01
A9C7: 85 89        STA  $89
A9C9: 20 21 99     JSR  $9921
A9CC: A9 7E        LDA  #$7E
A9CE: 85 12        STA  $12
A9D0: A9 21        LDA  #$21
A9D2: 85 13        STA  $13
A9D4: A9 90        LDA  #$90
A9D6: 85 10        STA  $10
A9D8: A9 78        LDA  #$78
A9DA: 85 11        STA  $11
A9DC: 20 33 91     JSR  $9133
A9DF: A5 42        LDA  $42
A9E1: 85 79        STA  $79
A9E3: A5 41        LDA  $41
A9E5: 85 7A        STA  $7A
A9E7: A9 97        LDA  #$97
A9E9: 85 7B        STA  $7B
A9EB: A9 78        LDA  #$78
A9ED: 85 7C        STA  $7C
A9EF: 20 DC AB     JSR  $ABDC
A9F2: 60           RTS  
A9F3: 20 19 A3     JSR  $A319
A9F6: A9 B1        LDA  #$B1
A9F8: 85 3A        STA  $3A
A9FA: A9 8A        LDA  #$8A
A9FC: 85 3B        STA  $3B
A9FE: A9 D3        LDA  #$D3
AA00: 85 12        STA  $12
AA02: A9 21        LDA  #$21
AA04: 85 13        STA  $13
AA06: A9 A8        LDA  #$A8
AA08: 85 10        STA  $10
AA0A: A9 7A        LDA  #$7A
AA0C: 85 11        STA  $11
AA0E: 20 33 91     JSR  $9133
AA11: A9 B1        LDA  #$B1
AA13: 85 12        STA  $12
AA15: A9 21        LDA  #$21
AA17: 85 13        STA  $13
AA19: A9 68        LDA  #$68
AA1B: 85 10        STA  $10
AA1D: A9 79        LDA  #$79
AA1F: 85 11        STA  $11
AA21: 20 33 91     JSR  $9133
AA24: A9 DC        LDA  #$DC
AA26: 85 12        STA  $12
AA28: A9 21        LDA  #$21
AA2A: 85 13        STA  $13
AA2C: A9 68        LDA  #$68
AA2E: 85 10        STA  $10
AA30: A9 D9        LDA  #$D9
AA32: 85 11        STA  $11
AA34: 20 33 91     JSR  $9133
AA37: A9 E9        LDA  #$E9
AA39: 85 12        STA  $12
AA3B: A9 21        LDA  #$21
AA3D: 85 13        STA  $13
AA3F: A9 00        LDA  #$00
AA41: 85 10        STA  $10
AA43: A9 E0        LDA  #$E0
AA45: 85 11        STA  $11
AA47: 20 33 91     JSR  $9133
AA4A: A4 4E        LDY  $4E
AA4C: B9 9F 1B     LDA  $1B9F,Y
AA4F: 8D C4 37     STA  $37C4
AA52: 8D C6 37     STA  $37C6
AA55: A9 00        LDA  #$00
AA57: 85 1C        STA  $1C
AA59: 8D 48 37     STA  $3748
AA5C: 85 50        STA  $50
AA5E: 85 51        STA  $51
AA60: 8D 02 37     STA  $3702
AA63: 8D 00 37     STA  $3700
AA66: 8D 0E C6     STA  $C60E
AA69: A9 FF        LDA  #$FF
AA6B: 8D 67 72     STA  $7267
AA6E: 8D 66 72     STA  $7266
AA71: A9 93        LDA  #$93
AA73: 8D E4 37     STA  $37E4
AA76: 20 29 9E     JSR  $9E29
AA79: A9 34        LDA  #$34
AA7B: 85 38        STA  $38
AA7D: A9 C3        LDA  #$C3
AA7F: 85 39        STA  $39
AA81: 20 DE C1     JSR  $C1DE
AA84: 20 9A C1     JSR  $C19A
AA87: A5 41        LDA  $41
AA89: 4A           LSR  
AA8A: 85 80        STA  $80
AA8C: AD 0B 22     LDA  $220B
AA8F: 38           SEC  
AA90: E9 05        SBC  #$05
AA92: E5 80        SBC  $80
AA94: 8D 13 22     STA  $2213
AA97: 8D 1B 22     STA  $221B
AA9A: CE 1B 22     DEC  $221B
AA9D: CE 1B 22     DEC  $221B
AAA0: A9 5B        LDA  #$5B
AAA2: 85 3E        STA  $3E
AAA4: A4 4E        LDY  $4E
AAA6: B9 84 36     LDA  $3684,Y
AAA9: D0 05        BNE  $AAB0
AAAB: A9 07        LDA  #$07
AAAD: 20 AA B4     JSR  $B4AA
AAB0: A9 05        LDA  #$05
AAB2: 8D BA 1C     STA  $1CBA
AAB5: 85 52        STA  $52
AAB7: A9 FF        LDA  #$FF
AAB9: 85 55        STA  $55
AABB: AD 1E D0     LDA  $D01E
AABE: 60           RTS  
AABF: A5 4B        LDA  $4B
AAC1: D0 FB        BNE  $AABE
AAC3: A5 22        LDA  $22
AAC5: F0 F7        BEQ  $AABE
AAC7: A5 20        LDA  $20
AAC9: C5 1A        CMP  $1A
AACB: D0 46        BNE  $AB13
AACD: A5 2A        LDA  $2A
AACF: D0 05        BNE  $AAD6
AAD1: 85 22        STA  $22
AAD3: 4C D7 C2     JMP  $C2D7
AAD6: A2 00        LDX  #$00
AAD8: A5 2A        LDA  $2A
AADA: 20 12 95     JSR  $9512
AADD: A9 01        LDA  #$01
AADF: 85 5D        STA  $5D
AAE1: A5 1C        LDA  $1C
AAE3: C9 40        CMP  #$40
AAE5: 90 D7        BCC  $AABE
AAE7: A9 00        LDA  #$00
AAE9: 85 12        STA  $12
AAEB: A9 E0        LDA  #$E0
AAED: 85 13        STA  $13
AAEF: A5 12        LDA  $12
AAF1: 18           CLC  
AAF2: 65 1C        ADC  $1C
AAF4: 85 12        STA  $12
AAF6: A0 27        LDY  #$27
AAF8: B1 12        LDA  ($12),Y
AAFA: 99 30 7A     STA  $7A30,Y
AAFD: E6 13        INC  $13
AAFF: B1 12        LDA  ($12),Y
AB01: 99 58 7A     STA  $7A58,Y
AB04: E6 13        INC  $13
AB06: B1 12        LDA  ($12),Y
AB08: 99 80 7A     STA  $7A80,Y
AB0B: C6 13        DEC  $13
AB0D: C6 13        DEC  $13
AB0F: 88           DEY  
AB10: 10 E6        BPL  $AAF8
AB12: 60           RTS  
AB13: 38           SEC  
AB14: E5 22        SBC  $22
AB16: 29 07        AND  #$07
AB18: 85 20        STA  $20
AB1A: 60           RTS  
AB1B: A5 2A        LDA  $2A
AB1D: C9 15        CMP  #$15
AB1F: 90 F9        BCC  $AB1A
AB21: A5 61        LDA  $61
AB23: D0 F5        BNE  $AB1A
AB25: A9 01        LDA  #$01
AB27: 85 3C        STA  $3C
AB29: 8D 48 37     STA  $3748
AB2C: A5 3E        LDA  $3E
AB2E: C9 14        CMP  #$14
AB30: F0 02        BEQ  $AB34
AB32: C6 3E        DEC  $3E
AB34: A5 2A        LDA  $2A
AB36: 09 01        ORA  #$01
AB38: 85 2A        STA  $2A
AB3A: A9 F0        LDA  #$F0
AB3C: 8D F6 37     STA  $37F6
AB3F: A9 43        LDA  #$43
AB41: 8D D6 37     STA  $37D6
AB44: A9 CD        LDA  #$CD
AB46: 8D E6 37     STA  $37E6
AB49: A9 01        LDA  #$01
AB4B: 8D C6 37     STA  $37C6
AB4E: A9 03        LDA  #$03
AB50: 8D CE 37     STA  $37CE
AB53: A9 71        LDA  #$71
AB55: 8D FE 37     STA  $37FE
AB58: A9 40        LDA  #$40
AB5A: 8D DE 37     STA  $37DE
AB5D: A9 C8        LDA  #$C8
AB5F: 8D EE 37     STA  $37EE
AB62: AD BC 37     LDA  $37BC
AB65: 29 F7        AND  #$F7
AB67: 8D BC 37     STA  $37BC
AB6A: A5 5A        LDA  $5A
AB6C: D0 0F        BNE  $AB7D
AB6E: A9 85        LDA  #$85
AB70: 8D F4 37     STA  $37F4
AB73: A9 86        LDA  #$86
AB75: 8D F8 37     STA  $37F8
AB78: A9 00        LDA  #$00
AB7A: 8D FA 37     STA  $37FA
AB7D: A5 34        LDA  $34
AB7F: D0 1E        BNE  $AB9F
AB81: A5 2A        LDA  $2A
AB83: 85 1D        STA  $1D
AB85: A9 FB        LDA  #$FB
AB87: 85 84        STA  $84
AB89: A5 2A        LDA  $2A
AB8B: 85 80        STA  $80
AB8D: 20 0E AD     JSR  $AD0E
AB90: A5 83        LDA  $83
AB92: 85 50        STA  $50
AB94: A5 34        LDA  $34
AB96: D0 0A        BNE  $ABA2
AB98: A9 A5        LDA  #$A5
AB9A: 85 57        STA  $57
AB9C: 4C BB C3     JMP  $C3BB
AB9F: 4C C2 C3     JMP  $C3C2
ABA2: A9 01        LDA  #$01
ABA4: 85 34        STA  $34
ABA6: 85 4B        STA  $4B
ABA8: 60           RTS  
ABA9: A9 52        LDA  #$52
ABAB: 38           SEC  
ABAC: E5 3E        SBC  $3E
ABAE: A8           TAY  
ABAF: B9 6D 1C     LDA  $1C6D,Y
ABB2: 85 84        STA  $84
ABB4: A5 1D        LDA  $1D
ABB6: 85 80        STA  $80
ABB8: 20 0E AD     JSR  $AD0E
ABBB: A5 83        LDA  $83
ABBD: 18           CLC  
ABBE: 69 03        ADC  #$03
ABC0: CF           ???  
ABC1: 03           ???  
ABC2: 4A           LSR  
ABC3: 85 80        STA  $80
ABC5: 4A           LSR  
ABC6: 18           CLC  
ABC7: 65 80        ADC  $80
ABC9: 85 51        STA  $51
ABCB: A5 3E        LDA  $3E
ABCD: 4A           LSR  
ABCE: 18           CLC  
ABCF: 69 19        ADC  #$19
ABD1: CF           ???  
ABD2: 04           ???  
ABD3: 4A           LSR  
ABD4: 85 80        STA  $80
ABD6: 4A           LSR  
ABD7: 18           CLC  
ABD8: 65 80        ADC  $80
ABDA: 09 01        ORA  #$01
ABDC: C9 06        CMP  #$06
ABDE: B0 B3        BCS  $AB93
ABE0: 8D BA 1C     STA  $1CBA
ABE3: 4C AD C3     JMP  $C3AD
ABE6: A9 88        LDA  #$88
ABE8: 8D F4 37     STA  $37F4
ABEB: A9 87        LDA  #$87
ABED: 8D F8 37     STA  $37F8
ABF0: A9 89        LDA  #$89
ABF2: 8D FA 37     STA  $37FA
ABF5: AD D4 37     LDA  $37D4
ABF8: 38           SEC  
ABF9: E9 18        SBC  #$18
ABFB: 8D D8 37     STA  $37D8
ABFE: 18           CLC  
ABFF: 69 30        ADC  #$30
AC01: 8D DA 37     STA  $37DA
AC04: AD E4 37     LDA  $37E4
AC07: 18           CLC  
AC08: 69 09        ADC  #$09
AC0A: 8D E8 37     STA  $37E8
AC0D: 38           SEC  
AC0E: E9 0B        SBC  #$0B
AC10: 8D EA 37     STA  $37EA
AC13: 60           RTS  
AC14: A9 00        LDA  #$00
AC16: 8D FA 37     STA  $37FA
AC19: A9 8A        LDA  #$8A
AC1B: 8D F8 37     STA  $37F8
AC1E: A9 8B        LDA  #$8B
AC20: 8D F4 37     STA  $37F4
AC23: AD E4 37     LDA  $37E4
AC26: 8D E8 37     STA  $37E8
AC29: AD D4 37     LDA  $37D4
AC2C: 38           SEC  
AC2D: E9 18        SBC  #$18
AC2F: 8D D8 37     STA  $37D8
AC32: 60           RTS  
AC33: A5 61        LDA  $61
AC35: D0 20        BNE  $AC57
AC37: AD 1E D0     LDA  $D01E
AC3A: 29 04        AND  #$04
AC3C: F0 19        BEQ  $AC57
AC3E: A9 8E        LDA  #$8E
AC40: 8D FC 37     STA  $37FC
AC43: A9 8D        LDA  #$8D
AC45: 8D F2 37     STA  $37F2
AC48: A5 57        LDA  $57
AC4A: 8D 0E C6     STA  $C60E
AC4D: A9 0F        LDA  #$0F
AC4F: 20 AA B4     JSR  $B4AA
AC52: A9 01        LDA  #$01
AC54: 8D 02 37     STA  $3702
AC57: 60           RTS  
AC58: 58           CLI  
AC59: A7           ???  
AC5A: 58           CLI  
AC5B: A7           ???  
AC5C: 58           CLI  
AC5D: A7           ???  
AC5E: 58           CLI  
AC5F: A7           ???  
AC60: 58           CLI  
AC61: FF           ???  
AC62: 58           CLI  
AC63: A7           ???  
AC64: 58           CLI  
AC65: A7           ???  
AC66: 00           BRK  
AC67: FF           ???  
AC68: 00           BRK  
AC69: FF           ???  
AC6A: 00           BRK  
AC6B: FF           ???  
AC6C: 00           BRK  
AC6D: FF           ???  
AC6E: 00           BRK  
AC6F: FF           ???  
AC70: 00           BRK  
AC71: FF           ???  
AC72: 00           BRK  
AC73: FF           ???  
AC74: 00           BRK  
AC75: F7           ???  
AC76: A5 FF        LDA  $FF
AC78: 00           BRK  
AC79: FF           ???  
AC7A: 00           BRK  
AC7B: FF           ???  
AC7C: 00           BRK  
AC7D: FF           ???  
AC7E: 00           BRK  
AC7F: FD 00 F7     SBC  $F700,X
AC82: 00           BRK  
AC83: FF           ???  
AC84: 00           BRK  
AC85: FF           ???  
AC86: 00           BRK  
AC87: FF           ???  
AC88: 00           BRK  
AC89: FF           ???  
AC8A: 00           BRK  
AC8B: FF           ???  
AC8C: 00           BRK  
AC8D: FF           ???  
AC8E: 00           BRK  
AC8F: FF           ???  
AC90: 00           BRK  
AC91: FF           ???  
AC92: 00           BRK  
AC93: FF           ???  
AC94: 00           BRK  
AC95: FF           ???  
AC96: 00           BRK  
AC97: FF           ???  
AC98: 00           BRK  
AC99: FF           ???  
AC9A: 00           BRK  
AC9B: FF           ???  
AC9C: 00           BRK  
AC9D: FF           ???  
AC9E: 00           BRK  
AC9F: FF           ???  
ACA0: 00           BRK  
ACA1: BB           ???  
ACA2: D9 FF 58     CMP  $58FF,Y
ACA5: B7           ???  
ACA6: 00           BRK  
ACA7: FF           ???  
ACA8: 00           BRK  
ACA9: FF           ???  
ACAA: 00           BRK  
ACAB: FF           ???  
ACAC: 00           BRK  
ACAD: FF           ???  
ACAE: 00           BRK  
ACAF: FF           ???  
ACB0: 00           BRK  
ACB1: FF           ???  
ACB2: 00           BRK  
ACB3: FF           ???  
ACB4: 00           BRK  
ACB5: FF           ???  
ACB6: 00           BRK  
ACB7: FF           ???  
ACB8: 00           BRK  
ACB9: FF           ???  
ACBA: 00           BRK  
ACBB: FF           ???  
ACBC: 00           BRK  
ACBD: FF           ???  
ACBE: 00           BRK  
ACBF: FF           ???  
ACC0: 00           BRK  
ACC1: FF           ???  
ACC2: 00           BRK  
ACC3: FF           ???  
ACC4: 00           BRK  
ACC5: FF           ???  
ACC6: 00           BRK  
ACC7: FF           ???  
ACC8: 00           BRK  
ACC9: FF           ???  
ACCA: 00           BRK  
ACCB: FF           ???  
ACCC: 00           BRK  
ACCD: FF           ???  
ACCE: 00           BRK  
ACCF: FF           ???  
ACD0: 00           BRK  
ACD1: FF           ???  
ACD2: 00           BRK  
ACD3: FF           ???  
ACD4: 00           BRK  
ACD5: FF           ???  
ACD6: 00           BRK  
ACD7: FF           ???  
ACD8: 00           BRK  
ACD9: FF           ???  
ACDA: 00           BRK  
ACDB: FF           ???  
ACDC: 00           BRK  
ACDD: FF           ???  
ACDE: 00           BRK  
ACDF: FF           ???  
ACE0: 00           BRK  
ACE1: FF           ???  
ACE2: CF           ???  
ACE3: 05 58        ORA  $58
ACE5: A7           ???  
ACE6: 58           CLI  
ACE7: A7           ???  
ACE8: 58           CLI  
ACE9: A7           ???  
ACEA: 58           CLI  
ACEB: A7           ???  
ACEC: 58           CLI  
ACED: A7           ???  
ACEE: 58           CLI  
ACEF: A7           ???  
ACF0: 58           CLI  
ACF1: A7           ???  
ACF2: 58           CLI  
ACF3: FF           ???  
ACF4: 58           CLI  
ACF5: A7           ???  
ACF6: 58           CLI  
ACF7: A7           ???  
ACF8: 58           CLI  
ACF9: A7           ???  
ACFA: 58           CLI  
ACFB: A7           ???  
ACFC: 58           CLI  
ACFD: A7           ???  
ACFE: 58           CLI  
ACFF: FF           ???  
AD00: 58           CLI  
AD01: A7           ???  
AD02: 58           CLI  
AD03: A7           ???  
AD04: 58           CLI  
AD05: A7           ???  
AD06: 58           CLI  
AD07: A7           ???  
AD08: 58           CLI  
AD09: A7           ???  
AD0A: 58           CLI  
AD0B: A7           ???  
AD0C: 58           CLI  
AD0D: A7           ???  
AD0E: 58           CLI  
AD0F: A7           ???  
AD10: 58           CLI  
AD11: A7           ???  
AD12: 58           CLI  
AD13: A7           ???  
AD14: 58           CLI  
AD15: A7           ???  
AD16: 58           CLI  
AD17: A7           ???  
AD18: 58           CLI  
AD19: A7           ???  
AD1A: 58           CLI  
AD1B: A7           ???  
AD1C: 58           CLI  
AD1D: A7           ???  
AD1E: DB           ???  
AD1F: FF           ???  
AD20: 58           CLI  
AD21: A7           ???  
AD22: 58           CLI  
AD23: 6C 58 A7     JMP  ($A758)
AD26: 58           CLI  
AD27: A7           ???  
AD28: 58           CLI  
AD29: A7           ???  
AD2A: 58           CLI  
AD2B: A7           ???  
AD2C: 58           CLI  
AD2D: A7           ???  
AD2E: 58           CLI  
AD2F: A7           ???  
AD30: 58           CLI  
AD31: A7           ???  
AD32: 58           CLI  
AD33: A7           ???  
AD34: 58           CLI  
AD35: A7           ???  
AD36: 58           CLI  
AD37: A7           ???  
AD38: 58           CLI  
AD39: A7           ???  
AD3A: 58           CLI  
AD3B: A7           ???  
AD3C: 58           CLI  
AD3D: A7           ???  
AD3E: 58           CLI  
AD3F: A7           ???  
AD40: 58           CLI  
AD41: A7           ???  
AD42: 58           CLI  
AD43: A7           ???  
AD44: 58           CLI  
AD45: A7           ???  
AD46: 58           CLI  
AD47: A7           ???  
AD48: 58           CLI  
AD49: A7           ???  
AD4A: 58           CLI  
AD4B: A7           ???  
AD4C: 58           CLI  
AD4D: A7           ???  
AD4E: 58           CLI  
AD4F: A7           ???  
AD50: 58           CLI  
AD51: A7           ???  
AD52: 58           CLI  
AD53: A7           ???  
AD54: 58           CLI  
AD55: A7           ???  
AD56: 58           CLI  
AD57: A7           ???  
AD58: 58           CLI  
AD59: A7           ???  
AD5A: 58           CLI  
AD5B: A7           ???  
AD5C: 58           CLI  
AD5D: A7           ???  
AD5E: 58           CLI  
AD5F: FF           ???  
AD60: 58           CLI  
AD61: A7           ???  
AD62: 58           CLI  
AD63: A7           ???  
AD64: 00           BRK  
AD65: FF           ???  
AD66: 00           BRK  
AD67: FF           ???  
AD68: 00           BRK  
AD69: FF           ???  
AD6A: 00           BRK  
AD6B: FF           ???  
AD6C: 00           BRK  
AD6D: FF           ???  
AD6E: 00           BRK  
AD6F: FF           ???  
AD70: 00           BRK  
AD71: FF           ???  
AD72: 00           BRK  
AD73: FF           ???  
AD74: A5 FF        LDA  $FF
AD76: 00           BRK  
AD77: FF           ???  
AD78: 00           BRK  
AD79: FF           ???  
AD7A: 00           BRK  
AD7B: FF           ???  
AD7C: 00           BRK  
AD7D: FD 00 FF     SBC  $FF00,X
AD80: 00           BRK  
AD81: FF           ???  
AD82: 00           BRK  
AD83: FF           ???  
AD84: 00           BRK  
AD85: FF           ???  
AD86: 00           BRK  
AD87: FF           ???  
AD88: 00           BRK  
AD89: FF           ???  
AD8A: 00           BRK  
AD8B: FF           ???  
AD8C: 00           BRK  
AD8D: FF           ???  
AD8E: 00           BRK  
AD8F: FF           ???  
AD90: 00           BRK  
AD91: FF           ???  
AD92: 00           BRK  
AD93: FF           ???  
AD94: 00           BRK  
AD95: FF           ???  
AD96: 00           BRK  
AD97: FF           ???  
AD98: 00           BRK  
AD99: FF           ???  
AD9A: 00           BRK  
AD9B: FF           ???  
AD9C: 00           BRK  
AD9D: FF           ???  
AD9E: 00           BRK  
AD9F: FB           ???  
ADA0: D9 FF 58     CMP  $58FF,Y
ADA3: FF           ???  
ADA4: 00           BRK  
ADA5: FF           ???  
ADA6: 00           BRK  
ADA7: FF           ???  
ADA8: 00           BRK  
ADA9: FF           ???  
ADAA: 00           BRK  
ADAB: FF           ???  
ADAC: 00           BRK  
ADAD: FF           ???  
ADAE: 00           BRK  
ADAF: FF           ???  
ADB0: 00           BRK  
ADB1: FF           ???  
ADB2: 00           BRK  
ADB3: FF           ???  
ADB4: 00           BRK  
ADB5: FF           ???  
ADB6: 00           BRK  
ADB7: FF           ???  
ADB8: 00           BRK  
ADB9: FF           ???  
ADBA: 00           BRK  
ADBB: FF           ???  
ADBC: 00           BRK  
ADBD: FF           ???  
ADBE: 00           BRK  
ADBF: FF           ???  
ADC0: 00           BRK  
ADC1: FF           ???  
ADC2: 00           BRK  
ADC3: FF           ???  
ADC4: 00           BRK  
ADC5: FF           ???  
ADC6: 00           BRK  
ADC7: FF           ???  
ADC8: 00           BRK  
ADC9: FF           ???  
ADCA: 00           BRK  
ADCB: FF           ???  
ADCC: 00           BRK  
ADCD: FF           ???  
ADCE: 00           BRK  
ADCF: FF           ???  
ADD0: 00           BRK  
ADD1: FF           ???  
ADD2: 00           BRK  
ADD3: FF           ???  
ADD4: 00           BRK  
ADD5: FF           ???  
ADD6: 00           BRK  
ADD7: FF           ???  
ADD8: 00           BRK  
ADD9: FF           ???  
ADDA: 00           BRK  
ADDB: FF           ???  
ADDC: 00           BRK  
ADDD: FF           ???  
ADDE: 00           BRK  
ADDF: FF           ???  
ADE0: CF           ???  
ADE1: 04           ???  
ADE2: 58           CLI  
ADE3: 18           CLC  
ADE4: 00           BRK  