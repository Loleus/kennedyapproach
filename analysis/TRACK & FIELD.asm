0801: 25 08        AND  $08
0803: 0A           ASL  A
0804: 00           BRK  
0805: 9E 32 30     SHX  $3032,Y
0808: 38           SEC  
0809: 37 20        RLA  $20,X
080B: 20 20 20     JSR  $2020
080E: 20 54 52     JSR  $5254
0811: 41 43        EOR  ($43,X)
0813: 4B 20        ALR  #$20
0815: 26 20        ROL  $20
0817: 46 49        LSR  $49
0819: 45 4C        EOR  $4C
081B: 44 20        NOP  $20
081D: 20 20 20     JSR  $2020
0820: 20 37 55     JSR  $5537
0823: 50 00        BVC  $0825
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
0A42: 02           JAM  
0A43: 00           BRK  
0A44: 04 FF        NOP  $FF
0A46: 08           PHP  
0A47: 00           BRK  
0A48: 10 00        BPL  $0A4A
0A4A: 20 00 40     JSR  $4000
0A4D: 00           BRK  
0A4E: 80 00        NOP  #$00
0A50: 9E 50 52     SHX  $5250,Y
0A53: 45 53        EOR  $53
0A55: 45 4E        EOR  $4E
0A57: 54 53        NOP  $53,X
0A59: 1A           NOP  
0A5A: 34 4E        NOP  $4E,X
0A5C: 34 82        NOP  $82,X
0A5E: 34 B6        NOP  $B6,X
0A60: 34 E9        NOP  $E9,X
0A62: 34 1C        NOP  $1C,X
0A64: 34 4F        NOP  $4F,X
0A66: 34 84        NOP  $84,X
0A68: 34 E0        NOP  $E0,X
0A6A: 24 25        BIT  $25
0A6C: 26 24        ROL  $24
0A6E: 27 28        RLA  $28
0A70: 26 29        ROL  $29
0A72: 00           BRK  
0A73: FF 80 07     ISB  $0780,X
0A76: 00           BRK  
0A77: 70 18        BVS  $0A91
0A79: 00           BRK  
0A7A: 0C 20 00     NOP  $0020
0A7D: 02           JAM  
0A7E: 20 00 01     JSR  $0100
0A81: 40           RTI  
0A82: 03 E1        SLO  ($E1,X)
0A84: 40           RTI  
0A85: 0C 11 40     NOP  $4011
0A88: 10 0E        BPL  $0A98
0A8A: 80 20        NOP  #$20
0A8C: 00           BRK  
0A8D: 80 20        NOP  #$20
0A8F: 00           BRK  
0A90: 80 20        NOP  #$20
0A92: 00           BRK  
0A93: FF E0 00     ISB  $00E0,X
0A96: FF E0 00     ISB  $00E0,X
0A99: 7F F0 0E     RRA  $0EF0,X
0A9C: 7F FC 1F     RRA  $1FFC,X
0A9F: 7F FF FF     RRA  $FFFF,X
0AA2: 3F FF FF     RLA  $FFFF,X
0AA5: 3F FF FE     RLA  $FEFF,X
0AA8: 1F FF FC     SLO  $FCFF,X
0AAB: 07 FF        SLO  $FF
0AAD: F0 00        BEQ  $0AAF
0AAF: FF 80 00     ISB  $0080,X
0AB2: 3F FF F0     RLA  $F0FF,X
0AB5: 40           RTI  
0AB6: 00           BRK  
0AB7: 0C 80 00     NOP  $0080
0ABA: 02           JAM  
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
0ACC: 82 81        NOP  #$81
0ACE: FF 0C 80     ISB  $800C,X
0AD1: 00           BRK  
0AD2: 10 FF        BPL  $0AD3
0AD4: FF E0 FF     ISB  $FFE0,X
0AD7: FF E0 FF     ISB  $FFE0,X
0ADA: 7F F0 FF     RRA  $FFF0,X
0ADD: 3F F8 FF     RLA  $FFF8,X
0AE0: 1F FC FF     SLO  $FFFC,X
0AE3: 0F FE FF     SLO  $FFFE
0AE6: 07 FF        SLO  $FF
0AE8: FF 03 FF     ISB  $FF03,X
0AEB: FF 00 FF     ISB  $FF00,X
0AEE: 7E 00 3E     ROR  $3E00,X
0AF1: 00           BRK  
0AF2: 0F FF F0     SLO  $F0FF
0AF5: 30 00        BMI  $0AF7
0AF7: 0C 40 00     NOP  $0040
0AFA: 02           JAM  
0AFB: 80 FF        NOP  #$FF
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
0B0E: FF 81 80     ISB  $8081,X
0B11: 00           BRK  
0B12: 01 CF        ORA  ($CF,X)
0B14: 07 FF        SLO  $FF
0B16: 81 FF        STA  ($FF,X)
0B18: FF 00 FF     ISB  $FF00,X
0B1B: FF 00 FF     ISB  $FF00,X
0B1E: FF 00 FF     ISB  $FF00,X
0B21: FF 00 FF     ISB  $FF00,X
0B24: FF 00 FF     ISB  $FF00,X
0B27: FF 00 FF     ISB  $FF00,X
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
0B3E: 04 02        NOP  $02
0B40: 81 08        STA  ($08,X)
0B42: 02           JAM  
0B43: 81 10        STA  ($10,X)
0B45: 04 81        NOP  $81
0B47: 20 08 81     JSR  $8108
0B4A: 40           RTI  
0B4B: 10 81        BPL  $0ACE
0B4D: 80 20        NOP  #$20
0B4F: FF FF C0     ISB  $C0FF,X
0B52: FF FF C0     ISB  $C0FF,X
0B55: FF FF E0     ISB  $E0FF,X
0B58: FF 7F F0     ISB  $F07F,X
0B5B: FF 3F F8     ISB  $F83F,X
0B5E: FF 1F FC     ISB  $FC1F,X
0B61: FF 0F FE     ISB  $FE0F,X
0B64: FF 07 FF     ISB  $FF07,X
0B67: FF 03 FF     ISB  $FF03,X
0B6A: 7E 00 FE     ROR  $FE00,X
0B6D: 00           BRK  
0B6E: 3F 00 FC     RLA  $FC00,X
0B71: 40           RTI  
0B72: 81 02        STA  ($02,X)
0B74: 80 81        NOP  #$81
0B76: 01 80        ORA  ($80,X)
0B78: 42           JAM  
0B79: 01 80        ORA  ($80,X)
0B7B: 24 01        BIT  $01
0B7D: 80 18        NOP  #$18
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
0B90: 07 FF        SLO  $FF
0B92: 7E FF FF     ROR  $FFFF,X
0B95: 3C FF FF     NOP  $FFFF,X
0B98: 18           CLC  
0B99: FF FF 00     ISB  $00FF,X
0B9C: FF FF 00     ISB  $00FF,X
0B9F: FF FF 00     ISB  $00FF,X
0BA2: FF FF 00     ISB  $00FF,X
0BA5: FF 7E 00     ISB  $007E,X
0BA8: 7E 00 7E     ROR  $7E00,X
0BAB: 00           BRK  
0BAC: 7C 81 00     NOP  $0081,X
0BAF: 82 80        NOP  #$80
0BB1: 80 81        NOP  #$81
0BB3: 80 40        NOP  #$40
0BB5: 81 80        STA  ($80,X)
0BB7: 20 81 80     JSR  $8081
0BBA: 10 81        BPL  $0B3D
0BBC: 80 08        NOP  #$08
0BBE: 81 80        STA  ($80,X)
0BC0: 04 81        NOP  $81
0BC2: 80 02        NOP  #$02
0BC4: 81 80        STA  ($80,X)
0BC6: 01 81        ORA  ($81,X)
0BC8: 80 00        NOP  #$00
0BCA: 81 CF        STA  ($CF,X)
0BCC: 04 FF        NOP  $FF
0BCE: 7F FF FF     RRA  $FFFF,X
0BD1: 3F FF FF     RLA  $FFFF,X
0BD4: 1F FF FF     SLO  $FFFF,X
0BD7: 0F FF FF     SLO  $FFFF
0BDA: 07 FF        SLO  $FF
0BDC: FF 03 FF     ISB  $FF03,X
0BDF: FF 01 FF     ISB  $FF01,X
0BE2: FF 00 FF     ISB  $FF00,X
0BE5: 7E 00 7E     ROR  $7E00,X
0BE8: 1F C3 07     SLO  $07C3,X
0BEB: 08           PHP  
0BEC: 09 00        ORA  #$00
0BEE: C1 00        CMP  ($00,X)
0BF0: 2D 08 40     AND  $4008
0BF3: 43 0F        SRE  ($0F,X)
0BF5: 3E 0F 40     ROL  $400F,X
0BF8: 0F 45 0F     SLO  $0F45
0BFB: 43 0F        SRE  ($0F,X)
0BFD: 3E 0F 40     ROL  $400F,X
0C00: 0F 45 0F     SLO  $0F45
0C03: 43 0F        SRE  ($0F,X)
0C05: 3E 0F 40     ROL  $400F,X
0C08: 0F 43 07     SLO  $0743
0C0B: 45 07        EOR  $07
0C0D: C2 09        NOP  #$09
0C0F: FA           NOP  
0C10: 47 1F        SRE  $1F
0C12: FF C2 09     ISB  $09C2,X
0C15: 00           BRK  
0C16: C1 00        CMP  ($00,X)
0C18: 08           PHP  
0C19: C0 40        CPY  #$40
0C1B: 3E 0F 3B     ROL  $3B0F,X
0C1E: 0F 3C 0F     SLO  $0F3C
0C21: 40           RTI  
0C22: 0F 3E 0F     SLO  $0F3E
0C25: 3B 0F 3C     RLA  $3C0F,Y
0C28: 0F 40 0F     SLO  $0F40
0C2B: 3E 0F 3B     ROL  $3B0F,X
0C2E: 0F 3C 0F     SLO  $0F3C
0C31: 4A           LSR  A
0C32: 07 4C        SLO  $4C
0C34: 07 C2        SLO  $C2
0C36: 09 FA        ORA  #$FA
0C38: 4E 1F FF     LSR  $FF1F
0C3B: C2 0A        NOP  #$0A
0C3D: 00           BRK  
0C3E: C1 00        CMP  ($00,X)
0C40: 08           PHP  
0C41: C0 40        CPY  #$40
0C43: 26 0F        ROL  $0F
0C45: 1F 0F 1F     SLO  $1F0F,X
0C48: 0F 28 0F     SLO  $0F28
0C4B: 26 0F        ROL  $0F
0C4D: 1F 0F 1F     SLO  $1F0F,X
0C50: 0F 28 0F     SLO  $0F28
0C53: 26 0F        ROL  $0F
0C55: 1F 0F 1F     SLO  $1F0F,X
0C58: 0F 1F 07     SLO  $071F
0C5B: 21 07        AND  ($07,X)
0C5D: C2 0A        NOP  #$0A
0C5F: AA           TAX  
0C60: 2A           ROL  A
0C61: 1F FF C3     SLO  $C3FF,X
0C64: 0F C2 00     SLO  $00C2
0C67: F0 C0        BEQ  $0C29
0C69: 80 C4        NOP  #$C4
0C6B: 1D 30 81     ORA  $8130,X
0C6E: 30 81        BMI  $0BF1
0C70: 30 81        BMI  $0BF3
0C72: 31 81        AND  ($81),Y
0C74: 30 81        BMI  $0BF7
0C76: 30 81        BMI  $0BF9
0C78: 31 81        AND  ($81),Y
0C7A: C5 83        CMP  $83
0C7C: 08           PHP  
0C7D: FF C2 00     ISB  $00C2,X
0C80: 30 C1        BMI  $0C43
0C82: 00           BRK  
0C83: 08           PHP  
0C84: C0 40        CPY  #$40
0C86: C4 01        CPY  $01
0C88: 48           PHA  
0C89: 80 49        NOP  #$49
0C8B: 80 4A        NOP  #$4A
0C8D: 80 4C        NOP  #$4C
0C8F: 80 4D        NOP  #$4D
0C91: 80 4E        NOP  #$4E
0C93: 80 4F        NOP  #$4F
0C95: 80 50        NOP  #$50
0C97: 80 51        NOP  #$51
0C99: 84 50        STY  $50
0C9B: 81 4F        STA  ($4F,X)
0C9D: 81 4E        STA  ($4E,X)
0C9F: 80 4D        NOP  #$4D
0CA1: 80 4C        NOP  #$4C
0CA3: 80 4A        NOP  #$4A
0CA5: 80 48        NOP  #$48
0CA7: 80 60        NOP  #$60
0CA9: 1D 48 80     ORA  $8048,X
0CAC: 49 80        EOR  #$80
0CAE: 4A           LSR  A
0CAF: 80 4C        NOP  #$4C
0CB1: 80 4D        NOP  #$4D
0CB3: 80 4E        NOP  #$4E
0CB5: 80 4F        NOP  #$4F
0CB7: 80 50        NOP  #$50
0CB9: 80 51        NOP  #$51
0CBB: 82 50        NOP  #$50
0CBD: 81 4F        STA  ($4F,X)
0CBF: 82 4E        NOP  #$4E
0CC1: 80 4D        NOP  #$4D
0CC3: 80 4C        NOP  #$4C
0CC5: 80 4A        NOP  #$4A
0CC7: 80 48        NOP  #$48
0CC9: 80 60        NOP  #$60
0CCB: 09 48        ORA  #$48
0CCD: 80 49        NOP  #$49
0CCF: 80 4A        NOP  #$4A
0CD1: 80 4C        NOP  #$4C
0CD3: 80 4D        NOP  #$4D
0CD5: 80 4E        NOP  #$4E
0CD7: 80 4F        NOP  #$4F
0CD9: 80 50        NOP  #$50
0CDB: 80 51        NOP  #$51
0CDD: 86 50        STX  $50
0CDF: 82 4F        NOP  #$4F
0CE1: 81 4E        STA  ($4E,X)
0CE3: 80 4D        NOP  #$4D
0CE5: 80 4C        NOP  #$4C
0CE7: 80 4A        NOP  #$4A
0CE9: 80 48        NOP  #$48
0CEB: 80 60        NOP  #$60
0CED: 3B 48 80     RLA  $8048,Y
0CF0: 49 80        EOR  #$80
0CF2: 4A           LSR  A
0CF3: 80 4C        NOP  #$4C
0CF5: 80 4D        NOP  #$4D
0CF7: 80 4E        NOP  #$4E
0CF9: 80 4F        NOP  #$4F
0CFB: 80 50        NOP  #$50
0CFD: 80 51        NOP  #$51
0CFF: 81 50        STA  ($50,X)
0D01: 81 4F        STA  ($4F,X)
0D03: 80 4E        NOP  #$4E
0D05: 80 4D        NOP  #$4D
0D07: 80 4C        NOP  #$4C
0D09: 80 4A        NOP  #$4A
0D0B: 80 48        NOP  #$48
0D0D: 80 60        NOP  #$60
0D0F: 04 C5        NOP  $C5
0D11: 9F 08 FF     SHA  $FF08,Y
0D14: C3 0F        DCP  ($0F,X)
0D16: C2 00        NOP  #$00
0D18: 30 C0        BMI  $0CDA
0D1A: 80 5E        NOP  #$5E
0D1C: 00           BRK  
0D1D: 60           RTS  
0D1E: 01 FF        ORA  ($FF,X)
0D20: C3 0F        DCP  ($0F,X)
0D22: C2 00        NOP  #$00
0D24: B0 C0        BCS  $0CE6
0D26: 80 18        NOP  #$18
0D28: 00           BRK  
0D29: FF C3 0F     ISB  $0FC3,X
0D2C: C2 00        NOP  #$00
0D2E: F0 C0        BEQ  $0CF0
0D30: 80 0D        NOP  #$0D
0D32: 00           BRK  
0D33: 0C 00 0E     NOP  $0E00
0D36: 00           BRK  
0D37: 0F 00 FF     SLO  $FF00
0D3A: C3 0F        DCP  ($0F,X)
0D3C: C2 00        NOP  #$00
0D3E: F0 C0        BEQ  $0D00
0D40: 20 24 22     JSR  $2224
0D43: FF C2 00     ISB  $00C2,X
0D46: F0 C0        BEQ  $0D08
0D48: 20 25 22     JSR  $2225
0D4B: FF C3 0F     ISB  $0FC3,X
0D4E: C2 00        NOP  #$00
0D50: F0 C1        BEQ  $0D13
0D52: C0 40        CPY  #$40
0D54: 4D 27 FF     EOR  $FF27
0D57: C2 00        NOP  #$00
0D59: F0 C1        BEQ  $0D1C
0D5B: C0 40        CPY  #$40
0D5D: 40           RTI  
0D5E: 27 FF        RLA  $FF
0D60: C3 0F        DCP  ($0F,X)
0D62: C2 00        NOP  #$00
0D64: F0 C1        BEQ  $0D27
0D66: C0 40        CPY  #$40
0D68: C4 0C        CPY  $0C
0D6A: 40           RTI  
0D6B: 81 41        STA  ($41,X)
0D6D: 81 C5        STA  ($C5,X)
0D6F: 81 09        STA  ($09,X)
0D71: 60           RTS  
0D72: 13 C4        SLO  ($C4),Y
0D74: 0C 40 81     NOP  $8140
0D77: 41 81        EOR  ($81,X)
0D79: C5 8C        CMP  $8C
0D7B: 09 60        ORA  #$60
0D7D: 13 C4        SLO  ($C4),Y
0D7F: 0C 40 81     NOP  $8140
0D82: 41 81        EOR  ($81,X)
0D84: C5 97        CMP  $97
0D86: 09 FF        ORA  #$FF
0D88: C3 0F        DCP  ($0F,X)
0D8A: C2 00        NOP  #$00
0D8C: F8           SED  
0D8D: C0 80        CPY  #$80
0D8F: 18           CLC  
0D90: 80 24        NOP  #$24
0D92: 81 30        STA  ($30,X)
0D94: 80 18        NOP  #$18
0D96: 04 FF        NOP  $FF
0D98: C3 0F        DCP  ($0F,X)
0D9A: C2 89        NOP  #$89
0D9C: 00           BRK  
0D9D: C0 80        CPY  #$80
0D9F: 29 81        AND  #$81
0DA1: 2B 81        ANC  #$81
0DA3: 2D 81 2F     AND  $2F81
0DA6: 81 30        STA  ($30,X)
0DA8: 81 2F        STA  ($2F,X)
0DAA: 80 2D        NOP  #$2D
0DAC: 80 2B        NOP  #$2B
0DAE: 80 29        NOP  #$29
0DB0: 80 28        NOP  #$28
0DB2: 80 26        NOP  #$26
0DB4: 80 24        NOP  #$24
0DB6: 80 23        NOP  #$23
0DB8: 80 21        NOP  #$21
0DBA: 00           BRK  
0DBB: FF C3 0F     ISB  $0FC3,X
0DBE: C2 08        NOP  #$08
0DC0: 00           BRK  
0DC1: C1 C0        CMP  ($C0,X)
0DC3: 40           RTI  
0DC4: 1D 0A 21     ORA  $210A,X
0DC7: 0A           ASL  A
0DC8: 24 0A        BIT  $0A
0DCA: 29 0A        AND  #$0A
0DCC: 60           RTS  
0DCD: 02           JAM  
0DCE: 21 03        AND  ($03,X)
0DD0: 21 03        AND  ($03,X)
0DD2: 21 0A        AND  ($0A,X)
0DD4: 22           JAM  
0DD5: 0A           ASL  A
0DD6: 21 05        AND  ($05,X)
0DD8: 22           JAM  
0DD9: 05 24        ORA  $24
0DDB: 0A           ASL  A
0DDC: C2 00        NOP  #$00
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
0DEF: 0A           ASL  A
0DF0: C2 00        NOP  #$00
0DF2: 70 4D        BVS  $0E41
0DF4: 1D FF C2     ORA  $C2FF,X
0DF7: 08           PHP  
0DF8: 00           BRK  
0DF9: C1 C0        CMP  ($C0,X)
0DFB: 40           RTI  
0DFC: 35 0A        AND  $0A,X
0DFE: 39 0A 3C     AND  $3C0A,Y
0E01: 0A           ASL  A
0E02: 41 0A        EOR  ($0A,X)
0E04: 60           RTS  
0E05: 02           JAM  
0E06: 39 03 39     AND  $3903,Y
0E09: 03 39        SLO  ($39,X)
0E0B: 0A           ASL  A
0E0C: 3A           NOP  
0E0D: 0A           ASL  A
0E0E: 39 05 3A     AND  $3A05,Y
0E11: 05 3C        ORA  $3C
0E13: 0A           ASL  A
0E14: C2 00        NOP  #$00
0E16: 70 3C        BVS  $0E54
0E18: 1D FF C3     ORA  $C3FF,X
0E1B: 0F C2 00     SLO  $00C2
0E1E: 99 C1 C0     STA  $C0C1,Y
0E21: 40           RTI  
0E22: 60           RTS  
0E23: 1F 3A 1F     SLO  $1F3A,X
0E26: 3F 15 41     RLA  $4115,X
0E29: 15 43        ORA  $43,X
0E2B: 15 41        ORA  $41,X
0E2D: 3F 3E 5F     RLA  $5F3E,X
0E30: 3A           NOP  
0E31: 1F 3F 15     SLO  $153F,X
0E34: 41 15        EOR  ($15,X)
0E36: 43 15        SRE  ($15,X)
0E38: 41 5F        EOR  ($5F,X)
0E3A: 60           RTS  
0E3B: 3D 3A 1F     AND  $1F3A,X
0E3E: 3F 15 41     RLA  $4115,X
0E41: 15 43        ORA  $43,X
0E43: 15 41        ORA  $41,X
0E45: 3F 3E 5F     RLA  $5F3E,X
0E48: 3E 1F 3F     ROL  $3F1F,X
0E4B: 15 3E        ORA  $3E,X
0E4D: 15 3A        ORA  $3A,X
0E4F: 15 3A        ORA  $3A,X
0E51: 7F FF C2     RRA  $C2FF,X
0E54: 09 00        ORA  #$00
0E56: C1 C0        CMP  ($C0,X)
0E58: 20 C4 40     JSR  $40C4
0E5B: 22           JAM  
0E5C: 0F C5 72     SLO  $72C5
0E5F: 0A           ASL  A
0E60: FF C0 80     ISB  $80C0,X
0E63: C4 07        CPY  $07
0E65: C2 0A        NOP  #$0A
0E67: 00           BRK  
0E68: 5B 05 60     SRE  $6005,Y
0E6B: 09 C2        ORA  #$C2
0E6D: 09 00        ORA  #$00
0E6F: 5B 05 60     SRE  $6005,Y
0E72: 09 C2        ORA  #$C2
0E74: 08           PHP  
0E75: 00           BRK  
0E76: 5B 05 60     SRE  $6005,Y
0E79: 09 C2        ORA  #$C2
0E7B: 07 00        SLO  $00
0E7D: 5B 05 60     SRE  $6005,Y
0E80: 09 C2        ORA  #$C2
0E82: 06 00        ASL  $00
0E84: 5B 05 60     SRE  $6005,Y
0E87: 09 C2        ORA  #$C2
0E89: 05 00        ORA  $00
0E8B: 5B 05 60     SRE  $6005,Y
0E8E: 09 C2        ORA  #$C2
0E90: 04 00        NOP  $00
0E92: 5B 05 60     SRE  $6005,Y
0E95: 09 C2        ORA  #$C2
0E97: 08           PHP  
0E98: 00           BRK  
0E99: 5B 05 60     SRE  $6005,Y
0E9C: 09 C5        ORA  #$C5
0E9E: 7C 0A FF     NOP  $FF0A,X
0EA1: C3 0F        DCP  ($0F,X)
0EA3: C2 00        NOP  #$00
0EA5: F0 C1        BEQ  $0E68
0EA7: C0 40        CPY  #$40
0EA9: 34 05        NOP  $05,X
0EAB: 39 05 3D     AND  $3D05,Y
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
0ED2: 13 FF        SLO  ($FF),Y
0ED4: C3 0F        DCP  ($0F,X)
0ED6: C2 00        NOP  #$00
0ED8: F0 C1        BEQ  $0E9B
0EDA: C0 40        CPY  #$40
0EDC: 60           RTS  
0EDD: 17 1C        SLO  $1C,X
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
0EFF: 13 FF        SLO  ($FF),Y
0F01: C3 0F        DCP  ($0F,X)
0F03: C2 00        NOP  #$00
0F05: F0 C1        BEQ  $0EC8
0F07: C0 40        CPY  #$40
0F09: 37 01        RLA  $01,X
0F0B: 37 01        RLA  $01,X
0F0D: 37 04        RLA  $04,X
0F0F: 3A           NOP  
0F10: 01 3A        ORA  ($3A,X)
0F12: 01 3A        ORA  ($3A,X)
0F14: 04 3F        NOP  $3F
0F16: 01 3F        ORA  ($3F,X)
0F18: 01 3F        ORA  ($3F,X)
0F1A: 04 3A        NOP  $3A
0F1C: 01 3A        ORA  ($3A,X)
0F1E: 01 3A        ORA  ($3A,X)
0F20: 04 3F        NOP  $3F
0F22: 01 3F        ORA  ($3F,X)
0F24: 01 3F        ORA  ($3F,X)
0F26: 04 43        NOP  $43
0F28: 01 43        ORA  ($43,X)
0F2A: 01 43        ORA  ($43,X)
0F2C: 08           PHP  
0F2D: FF C2 00     ISB  $00C2,X
0F30: F0 C1        BEQ  $0EF3
0F32: C0 40        CPY  #$40
0F34: 33 01        RLA  ($01),Y
0F36: 33 01        RLA  ($01),Y
0F38: 33 04        RLA  ($04),Y
0F3A: 37 01        RLA  $01,X
0F3C: 37 01        RLA  $01,X
0F3E: 37 04        RLA  $04,X
0F40: 3A           NOP  
0F41: 01 3A        ORA  ($3A,X)
0F43: 01 3A        ORA  ($3A,X)
0F45: 04 37        NOP  $37
0F47: 01 37        ORA  ($37,X)
0F49: 01 37        ORA  ($37,X)
0F4B: 04 3A        NOP  $3A
0F4D: 01 3A        ORA  ($3A,X)
0F4F: 01 3A        ORA  ($3A,X)
0F51: 04 3F        NOP  $3F
0F53: 01 3F        ORA  ($3F,X)
0F55: 01 3F        ORA  ($3F,X)
0F57: 08           PHP  
0F58: FF C2 00     ISB  $00C2,X
0F5B: F0 C1        BEQ  $0F1E
0F5D: C0 40        CPY  #$40
0F5F: 2B 01        ANC  #$01
0F61: 2B 01        ANC  #$01
0F63: 2B 04        ANC  #$04
0F65: 2E 01 2E     ROL  $2E01
0F68: 01 2E        ORA  ($2E,X)
0F6A: 04 33        NOP  $33
0F6C: 01 33        ORA  ($33,X)
0F6E: 01 33        ORA  ($33,X)
0F70: 04 2E        NOP  $2E
0F72: 01 2E        ORA  ($2E,X)
0F74: 01 2E        ORA  ($2E,X)
0F76: 04 33        NOP  $33
0F78: 01 33        ORA  ($33,X)
0F7A: 01 33        ORA  ($33,X)
0F7C: 04 37        NOP  $37
0F7E: 01 37        ORA  ($37,X)
0F80: 01 37        ORA  ($37,X)
0F82: 08           PHP  
0F83: FF C3 0F     ISB  $0FC3,X
0F86: C2 00        NOP  #$00
0F88: F5 C1        SBC  $C1,X
0F8A: C0 40        CPY  #$40
0F8C: 32           JAM  
0F8D: 07 32        SLO  $32
0F8F: 07 32        SLO  $32
0F91: 07 37        SLO  $37
0F93: 07 60        SLO  $60
0F95: 05 37        ORA  $37
0F97: 07 3C        SLO  $3C
0F99: 07 3B        SLO  $3B
0F9B: 07 39        SLO  $39
0F9D: 07 3B        SLO  $3B
0F9F: 07 60        SLO  $60
0FA1: 05 37        ORA  $37
0FA3: 03 37        SLO  ($37,X)
0FA5: 03 37        SLO  ($37,X)
0FA7: 07 37        SLO  $37
0FA9: 07 37        SLO  $37
0FAB: 07 3A        SLO  $3A
0FAD: 07 60        SLO  $60
0FAF: 05 3A        ORA  $3A
0FB1: 07 43        SLO  $43
0FB3: 07 41        SLO  $41
0FB5: 07 3F        SLO  $3F
0FB7: 07 43        SLO  $43
0FB9: 13 FF        SLO  ($FF),Y
0FBB: C2 00        NOP  #$00
0FBD: F5 C1        SBC  $C1,X
0FBF: C0 40        CPY  #$40
0FC1: 2F 07 2F     RLA  $2F07
0FC4: 07 2F        SLO  $2F
0FC6: 07 32        SLO  $32
0FC8: 07 60        SLO  $60
0FCA: 05 32        ORA  $32
0FCC: 07 39        SLO  $39
0FCE: 07 37        SLO  $37
0FD0: 07 32        SLO  $32
0FD2: 07 37        SLO  $37
0FD4: 07 60        SLO  $60
0FD6: 05 33        ORA  $33
0FD8: 03 33        SLO  ($33,X)
0FDA: 03 33        SLO  ($33,X)
0FDC: 07 33        SLO  $33
0FDE: 07 33        SLO  $33
0FE0: 07 37        SLO  $37
0FE2: 07 60        SLO  $60
0FE4: 05 37        ORA  $37
0FE6: 07 3A        SLO  $3A
0FE8: 07 3A        SLO  $3A
0FEA: 07 3A        SLO  $3A
0FEC: 07 3E        SLO  $3E
0FEE: 13 FF        SLO  ($FF),Y
0FF0: B4 B5        LDY  $B5,X
0FF2: C3 B5        DCP  ($B5,X)
0FF4: D2           JAM  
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
100E: 8F E1 F8     SAX  $F8E1
1011: EE 2E FD     INC  $FD2E
1014: 00           BRK  
1015: A8           TAY  
1016: 90 78        BCC  $1090
1018: 60           RTS  
1019: 48           PHA  
101A: 30 18        BMI  $1034
101C: 00           BRK  
101D: 00           BRK  
101E: 07 0E        SLO  $0E
1020: 99 22 59     STA  $5922,Y
1023: 93 32        SHA  ($32),Y
1025: 23 21        RLA  ($21,X)
1027: 32           JAM  
1028: 22           JAM  
1029: 00           BRK  
102A: 02           JAM  
102B: 04 08        NOP  $08
102D: 0C 0E 10     NOP  $100E
1030: 12           JAM  
1031: 18           CLC  
1032: 1E 22 26     ASL  $2622,X
1035: 2C 30 32     BIT  $3230
1038: 38           SEC  
1039: 3C 40 37     NOP  $3740,X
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
1052: 0A           ASL  A
1053: 31 0A        AND  ($0A),Y
1055: 6A           ROR  A
1056: 0A           ASL  A
1057: 78           SEI  
1058: 0A           ASL  A
1059: B8           CLV  
105A: 0A           ASL  A
105B: EB 0A        SBC  #$0A
105D: 9B 0B D2     SHS  $D20B,Y
1060: 0B 18        ANC  #$18
1062: 0B 45        ANC  #$45
1064: 0B 70        ANC  #$70
1066: 0B 7A        ANC  #$7A
1068: 08           PHP  
1069: 95 08        STA  $08,X
106B: 2B 09        ANC  #$09
106D: 00           BRK  
106E: 08           PHP  
106F: 2A           ROL  A
1070: 08           PHP  
1071: 52           JAM  
1072: 08           PHP  
1073: 96 0C        STX  $0C,Y
1075: A1 0C        LDA  ($0C,X)
1077: AA           TAX  
1078: 0C CF 01     NOP  $01CF
107B: BF 0C D2     LAX  $D20C,Y
107E: 0C E7 0C     NOP  $0CE7
1081: C3 0F        DCP  ($0F,X)
1083: C2 08        NOP  #$08
1085: 00           BRK  
1086: C1 C0        CMP  ($C0,X)
1088: 20 50 04     JSR  $0450
108B: FF C2 08     ISB  $08C2,X
108E: 00           BRK  
108F: C1 C0        CMP  ($C0,X)
1091: 20 46 04     JSR  $0446
1094: FF C3 0F     ISB  $0FC3,X
1097: C2 08        NOP  #$08
1099: 00           BRK  
109A: C0 20        CPY  #$20
109C: 34 0C        NOP  $0C,X
109E: 60           RTS  
109F: 0C 32 05     NOP  $0532
10A2: 32           JAM  
10A3: 05 C2        ORA  $C2
10A5: 08           PHP  
10A6: 99 32 1D     STA  $1D32,Y
10A9: FF C2 08     ISB  $08C2,X
10AC: 00           BRK  
10AD: C0 20        CPY  #$20
10AF: 2F 0C 60     RLA  $600C
10B2: 0C 2D 05     NOP  $052D
10B5: 2D 05 C2     AND  $C205
10B8: 08           PHP  
10B9: 99 2D 1D     STA  $1D2D,Y
10BC: FF C3 0F     ISB  $0FC3,X
10BF: C2 08        NOP  #$08
10C1: 00           BRK  
10C2: C0 20        CPY  #$20
10C4: 32           JAM  
10C5: 0C 60 0C     NOP  $0C60
10C8: 34 05        NOP  $05,X
10CA: 34 05        NOP  $05,X
10CC: C2 08        NOP  #$08
10CE: 99 34 1D     STA  $1D34,Y
10D1: FF C2 08     ISB  $08C2,X
10D4: 00           BRK  
10D5: C0 20        CPY  #$20
10D7: 2D 0C 60     AND  $600C
10DA: 0C 2F 05     NOP  $052F
10DD: 2F 05 C2     RLA  $C205
10E0: 08           PHP  
10E1: 99 2F 1D     STA  $1D2F,Y
10E4: FF BF 08     ISB  $08BF,X
10E7: CF 0B 55     DCP  $550B
10EA: FF CF 05     ISB  $05CF,X
10ED: 55 45        EOR  $45,X
10EF: 55 FF        EOR  $FF,X
10F1: 55 54        EOR  $54,X
10F3: 55 55        EOR  $55,X
10F5: 5D 57 57     EOR  $5757,X
10F8: FF 55 55     ISB  $5555,X
10FB: 54 CF        NOP  $CF,X
10FD: 04 55        NOP  $55
10FF: D5 D5        CMP  $D5,X
1101: 75 75        ADC  $75,X
1103: 5D CF 03     EOR  $03CF,X
1106: 55 FF        EOR  $FF,X
1108: D5 75        CMP  $75,X
110A: 75 5D        ADC  $5D,X
110C: 5D 57 57     EOR  $5757,X
110F: CF 08 55     DCP  $5508
1112: FF CF 03     ISB  $03CF,X
1115: 55 15        EOR  $15,X
1117: 54 55        NOP  $55,X
1119: 55 FF        EOR  $FF,X
111B: 55 55        EOR  $55,X
111D: 45 55        EOR  $55
111F: 55 54        EOR  $54,X
1121: CF 03 55     DCP  $5503
1124: 15 55        ORA  $55,X
1126: 55 D5        EOR  $D5,X
1128: D5 CF        CMP  $CF,X
112A: 03 F5        SLO  ($F5,X)
112C: CF 03 75     DCP  $7503
112F: 55 55        EOR  $55,X
1131: 45 55        EOR  $55
1133: 55 54        EOR  $54,X
1135: 55 15        EOR  $15,X
1137: FF FF BF     ISB  $BFFF,X
113A: 06 55        ASL  $55
113C: FF CF 03     ISB  $03CF,X
113F: 55 FF        EOR  $FF,X
1141: 55 55        EOR  $55,X
1143: FF 55 FF     ISB  $FF55,X
1146: 55 55        EOR  $55,X
1148: FF 55 55     ISB  $5555,X
114B: CF 08 FF     DCP  $FF08
114E: 55 55        EOR  $55,X
1150: CF 06 FF     DCP  $FF06
1153: AA           TAX  
1154: AA           TAX  
1155: 9A           TXS  
1156: CF 04 AA     DCP  $AA04
1159: A9 00        LDA  #$00
115B: CF 07 AA     DCP  $AA07
115E: 00           BRK  
115F: CF 07 FF     DCP  $FF07
1162: 51 54        EOR  ($54),Y
1164: 54 FF        NOP  $FF,X
1166: CF 04 55     DCP  $5504
1169: CF 03 AA     DCP  $AA03
116C: 2A           ROL  A
116D: 2A           ROL  A
116E: 4A           LSR  A
116F: 4A           LSR  A
1170: 52           JAM  
1171: 52           JAM  
1172: 54 54        NOP  $54,X
1174: CF 05 55     DCP  $5505
1177: CF 08 AA     DCP  $AA08
117A: 55 D5        EOR  $D5,X
117C: D5 F5        CMP  $F5,X
117E: F5 FD        SBC  $FD,X
1180: FD FF 69     SBC  $69FF,X
1183: 69 CF        ADC  #$CF
1185: 06 EB        ASL  $EB
1187: FF CF 07     ISB  $07CF,X
118A: CF FF 00     DCP  $00FF
118D: CF 05 3C     DCP  $3C05
1190: 00           BRK  
1191: FF 00 FC     ISB  $FC00,X
1194: FC C0 FC     NOP  $FCC0,X
1197: FC 00 FF     NOP  $FF00,X
119A: CF 03 3C     DCP  $3C03
119D: 00           BRK  
119E: CF 03 FC     DCP  $FC03
11A1: FF 00 3F     ISB  $3F00,X
11A4: 3F 00 FC     RLA  $FC00,X
11A7: FC 00 FF     NOP  $FF00,X
11AA: CF 03 3F     DCP  $3F03
11AD: 00           BRK  
11AE: 3C 3C 00     NOP  $003C,X
11B1: FF 03 CF     ISB  $CF03,X
11B4: 06 F3        ASL  $F3
11B6: FF 00 3C     ISB  $3C00,X
11B9: 3C 00 3C     NOP  $3C00,X
11BC: 3C 00 FF     NOP  $FF00,X
11BF: 00           BRK  
11C0: 3C 3C 00     NOP  $003C,X
11C3: CF 03 FC     DCP  $FC03
11C6: CF 08 15     DCP  $1508
11C9: CF 08 25     DCP  $2508
11CC: CF 08 29     DCP  $2908
11CF: CF 08 2A     DCP  $2A08
11D2: 00           BRK  
11D3: 00           BRK  
11D4: 3B CF 03     RLA  $03CF,Y
11D7: 42           JAM  
11D8: 3A           NOP  
11D9: 00           BRK  
11DA: 01 01        ORA  ($01,X)
11DC: E2 A2        NOP  #$A2
11DE: A4 A4        LDY  $A4
11E0: A8           TAY  
11E1: 08           PHP  
11E2: 00           BRK  
11E3: 00           BRK  
11E4: 7B 42 7B     RRA  $7B42,Y
11E7: 0A           ASL  A
11E8: 7B BF 03     RRA  $03BF,Y
11EB: CE 10 90     DEC  $9010
11EE: 10 CE        BPL  $11BE
11F0: BF 03 CF     LAX  $CF03,Y
11F3: 0F FF BF     SLO  $BFFF
11F6: 07 CF        SLO  $CF
11F8: 08           PHP  
11F9: 03 CF        SLO  ($CF,X)
11FB: 08           PHP  
11FC: C0 00        CPY  #$00
11FE: 7E 7E 00     ROR  $007E,X
1201: 00           BRK  
1202: 7E 7E 00     ROR  $007E,X
1205: FF CF 07     ISB  $07CF,X
1208: 03 FF        SLO  ($FF,X)
120A: CF 07 C0     DCP  $C007
120D: DD 02 09     CMP  $0902,X
1210: 25 15        AND  $15
1212: 05 01        ORA  $01
1214: 0F 3F 80     SLO  $803F
1217: 60           RTS  
1218: 58           CLI  
1219: 54 50        NOP  $50,X
121B: 40           RTI  
121C: F0 FC        BEQ  $121A
121E: FF FF BF     ISB  $BFFF,X
1221: 06 0A        ASL  $0A
1223: 25 95        AND  $95
1225: 55 15        EOR  $15,X
1227: 05 3F        ORA  $3F
1229: FF 00 80     ISB  $8000,X
122C: 60           RTS  
122D: 50 40        BVC  $126F
122F: 00           BRK  
1230: C0 F0        CPY  #$F0
1232: 02           JAM  
1233: 09 05        ORA  #$05
1235: 05 01        ORA  $01
1237: CF 03 0F     DCP  $0F03
123A: 80 60        NOP  #$60
123C: 50 50        BVC  $128E
123E: 40           RTI  
123F: CF 03 F0     DCP  $F003
1242: 28           PLP  
1243: 96 55        STX  $55,Y
1245: 55 14        EOR  $14,X
1247: FF FF 3C     ISB  $3CFF,X
124A: 00           BRK  
124B: 08           PHP  
124C: 26 15        ROL  $15
124E: 15 04        ORA  $04,X
1250: 3F 3F FF     RLA  $FF3F,X
1253: 7D 7D BF     ADC  $BF7D,X
1256: 05 FF        ORA  $FF
1258: FF BF 06     ISB  $06BF,X
125B: CF 08 FF     DCP  $FF08
125E: BF 06 FF     LAX  $FF06,Y
1261: FF BF 04     ISB  $04BF,X
1264: 0A           ASL  A
1265: 25 15        AND  $15
1267: 15 85        ORA  $85,X
1269: 6F 5B 54     RRA  $545B
126C: 50 40        BVC  $12AE
126E: F0 FC        BEQ  $126C
1270: 0A           ASL  A
1271: E5 95        SBC  $95
1273: 55 15        EOR  $15,X
1275: 05 3F        ORA  $3F
1277: FF CF 05     ISB  $05CF,X
127A: AE CF 03     LDX  $03CF
127D: AF CF 05     LAX  $05CF
1280: FB EF EF     ISB  $EFEF,Y
1283: CF 01 BF     DCP  $BF01
1286: AA           TAX  
1287: AA           TAX  
1288: CF 03 FF     DCP  $FF03
128B: CF 03 FB     DCP  $FB03
128E: AA           TAX  
128F: AA           TAX  
1290: CF 03 FF     DCP  $FF03
1293: CF 03 AE     DCP  $AE03
1296: CF 03 AF     DCP  $AF03
1299: CF 03 FF     DCP  $FF03
129C: AA           TAX  
129D: AA           TAX  
129E: CF 01 BF     DCP  $BF01
12A1: CF 05 FF     DCP  $FF05
12A4: AA           TAX  
12A5: AA           TAX  
12A6: FE FA CF     INC  $CFFA,X
12A9: 04 FF        NOP  $FF
12AB: AA           TAX  
12AC: AA           TAX  
12AD: CF 05 FF     DCP  $FF05
12B0: CF 02 BF     DCP  $BF02
12B3: EF EB FA     ISB  $FAEB
12B6: CF 04 FF     DCP  $FF04
12B9: AA           TAX  
12BA: AA           TAX  
12BB: 15 15        ORA  $15,X
12BD: 04 3F        NOP  $3F
12BF: 3F CF 01     RLA  $01CF,X
12C2: BF 40 40     LAX  $4040,Y
12C5: BF 06 08     LAX  $0806,Y
12C8: 26 81        ROL  $81
12CA: 6F 5B 57     RRA  $575B
12CD: 50 40        BVC  $130F
12CF: F0 FC        BEQ  $12CD
12D1: 4A           LSR  A
12D2: E5 95        SBC  $95
12D4: 55 15        EOR  $15,X
12D6: 05 3F        ORA  $3F
12D8: FF BF 04     ISB  $04BF,X
12DB: 80 60        NOP  #$60
12DD: 50 50        BVC  $132F
12DF: 28           PLP  
12E0: 96 55        STX  $55,Y
12E2: 55 16        EOR  $16,X
12E4: 39 F5 F5     AND  $F5F5,Y
12E7: BF 03 28     LAX  $2803,Y
12EA: 96 55        STX  $55,Y
12EC: 55 14        EOR  $14,X
12EE: AA           TAX  
12EF: AA           TAX  
12F0: CF 05 FF     DCP  $FF05
12F3: FE AA AA     INC  $AAAA,X
12F6: CF 03 FF     DCP  $FF03
12F9: EB AA        SBC  #$AA
12FB: BE 00 00     LDX  $0000,Y
12FE: 3C CF 04     NOP  $04CF,X
1301: 42           JAM  
1302: BF 03 CF     LAX  $CF03,Y
1305: 05 08        ORA  $08
1307: BF 03 7C     LAX  $7C03,Y
130A: CF 04 02     DCP  $0204
130D: 3C 00 00     NOP  $0000,X
1310: 7C CF 04     NOP  $04CF,X
1313: 02           JAM  
1314: 3C 00 00     NOP  $0000,X
1317: CF 05 42     DCP  $4205
131A: 3C 00 00     NOP  $0000,X
131D: 3E CF 04     ROL  $04CF,X
1320: 40           RTI  
1321: 3C 00 00     NOP  $0000,X
1324: CF 05 40     DCP  $4005
1327: 3C 00 00     NOP  $0000,X
132A: 78           SEI  
132B: CF 04 04     DCP  $0404
132E: BF 03 3C     LAX  $3C03,Y
1331: CF 04 42     DCP  $4204
1334: 3C 00 00     NOP  $0000,X
1337: 3C CF 04     NOP  $04CF,X
133A: 42           JAM  
133B: 3C CF 05     NOP  $05CF,X
133E: 42           JAM  
133F: 3C 00 00     NOP  $0000,X
1342: CF 06 08     DCP  $0806
1345: 00           BRK  
1346: 00           BRK  
1347: CF 05 40     DCP  $4005
134A: 3E 00 00     ROL  $0000,X
134D: CF 05 02     DCP  $0205
1350: 7C 00 00     NOP  $0000,X
1353: CF 06 02     DCP  $0206
1356: 00           BRK  
1357: 00           BRK  
1358: CF 05 02     DCP  $0205
135B: 7C 00 00     NOP  $0000,X
135E: CF 05 42     DCP  $4205
1361: 3C 00 00     NOP  $0000,X
1364: CF 06 04     DCP  $0406
1367: 00           BRK  
1368: 00           BRK  
1369: CF 05 42     DCP  $4205
136C: 3C 00 00     NOP  $0000,X
136F: CF 06 02     DCP  $0206
1372: BF 07 0C     LAX  $0C07,Y
1375: BF 04 0C     LAX  $0C04,Y
1378: BF 05 CF     LAX  $CF05,Y
137B: 08           PHP  
137C: F8           SED  
137D: CF 08 3F     DCP  $3F08
1380: CF 04 F8     DCP  $F804
1383: CF 04 FF     DCP  $FF04
1386: CF 04 3F     DCP  $3F04
1389: CF 04 FF     DCP  $FF04
138C: BF 04 CF     LAX  $CF04,Y
138F: 04 FF        NOP  $FF
1391: 18           CLC  
1392: 1C FE FF     NOP  $FFFE,X
1395: FF FE 1C     ISB  $1CFE,X
1398: 18           CLC  
1399: 00           BRK  
139A: 28           PLP  
139B: 7C 28 7C     NOP  $7C28,X
139E: 28           PLP  
139F: 00           BRK  
13A0: 00           BRK  
13A1: 1C 22 49     NOP  $4922,X
13A4: 5D 49 22     EOR  $2249,X
13A7: 1C 00 41     NOP  $4100,X
13AA: 22           JAM  
13AB: 14 08        NOP  $08,X
13AD: 14 22        NOP  $22,X
13AF: 41 BF        EOR  ($BF,X)
13B1: 03 7C        SLO  ($7C,X)
13B3: CF 03 54     DCP  $5403
13B6: BF 04 DB     LAX  $DB04,Y
13B9: 92           JAM  
13BA: DA           NOP  
13BB: 52           JAM  
13BC: DB 00 C0     DCP  $C000,Y
13BF: C0 BF        CPY  #$BF
13C1: 06 38        ASL  $38
13C3: 7C CF 03     NOP  $03CF,X
13C6: FE 7C 38     INC  $387C,X
13C9: 00           BRK  
13CA: AA           TAX  
13CB: CF 07 FF     DCP  $FF07
13CE: AA           TAX  
13CF: CF 0F FE     DCP  $FE0F
13D2: DD BF 08     CMP  $08BF,X
13D5: 55 55        EOR  $55,X
13D7: 95 A9        STA  $A9,X
13D9: A5 95        LDA  $95
13DB: 65 55        ADC  $55
13DD: BF 03 0A     LAX  $0A03,Y
13E0: 05 0A        ORA  $0A
13E2: 16 15        ASL  $15,X
13E4: BF 03 AA     LAX  $AA03,Y
13E7: 95 A9        STA  $A9,X
13E9: A5 95        LDA  $95
13EB: 2A           ROL  A
13EC: CF 03 15     DCP  $1503
13EF: CF 04 55     DCP  $5504
13F2: 02           JAM  
13F3: CF 03 01     DCP  $0103
13F6: CF 04 05     DCP  $0504
13F9: AA           TAX  
13FA: CF 03 5A     DCP  $5A03
13FD: 58           CLI  
13FE: 68           PLA  
13FF: 68           PLA  
1400: A8           TAY  
1401: AA           TAX  
1402: CF 04 55     DCP  $5504
1405: CF 03 56     DCP  $5603
1408: CF 03 A0     DCP  $A003
140B: CF 04 80     DCP  $8004
140E: 00           BRK  
140F: CF 04 55     DCP  $5504
1412: CF 04 15     DCP  $1504
1415: CF 04 05     DCP  $0504
1418: CF 04 01     DCP  $0104
141B: A8           TAY  
141C: 68           PLA  
141D: 68           PLA  
141E: 58           CLI  
141F: CF 03 5A     DCP  $5A03
1422: 56 00        LSR  $00,X
1424: CF 04 80     DCP  $8004
1427: CF 04 A0     DCP  $A004
142A: 5A           NOP  
142B: CF 06 55     DCP  $5506
142E: AA           TAX  
142F: CF 07 55     DCP  $5507
1432: 00           BRK  
1433: 00           BRK  
1434: A0 68        LDY  #$68
1436: 58           CLI  
1437: 5A           NOP  
1438: 56 56        LSR  $56,X
143A: BF 03 AA     LAX  $AA03,Y
143D: 56 5A        LSR  $5A,X
143F: CF 04 56     DCP  $5604
1442: 5A           NOP  
1443: 58           CLI  
1444: 68           PLA  
1445: A0 00        LDY  #$00
1447: 00           BRK  
1448: AA           TAX  
1449: CF 04 55     DCP  $5504
144C: BF 06 CF     LAX  $CF06,Y
144F: 05 55        ORA  $55
1451: CF 04 15     DCP  $1504
1454: CF 04 55     DCP  $5504
1457: 00           BRK  
1458: CF 03 01     DCP  $0103
145B: CF 04 05     DCP  $0504
145E: 56 CF        LSR  $CF,X
1460: 03 5A        SLO  ($5A,X)
1462: 58           CLI  
1463: CF 03 68     DCP  $6803
1466: CF 05 55     DCP  $5505
1469: CF 03 56     DCP  $5603
146C: AA           TAX  
146D: CF 03 55     DCP  $5503
1470: CF 04 15     DCP  $1504
1473: 0A           ASL  A
1474: CF 03 05     DCP  $0503
1477: CF 04 01     DCP  $0104
147A: CF 07 55     DCP  $5507
147D: AA           TAX  
147E: 2A           ROL  A
147F: 2A           ROL  A
1480: 3F 3F CF     RLA  $CF3F,X
1483: 04 FF        NOP  $FF
1485: 02           JAM  
1486: 02           JAM  
1487: 03 03        SLO  ($03,X)
1489: CF 04 0F     DCP  $0F04
148C: AA           TAX  
148D: AA           TAX  
148E: CF 06 FF     DCP  $FF06
1491: AA           TAX  
1492: AA           TAX  
1493: FE FE FA     INC  $FAFE,X
1496: CF 03 F8     DCP  $F803
1499: CF 04 A0     DCP  $A004
149C: CF 04 80     DCP  $8004
149F: BF 04 CF     LAX  $CF04,Y
14A2: 04 80        NOP  $80
14A4: AA           TAX  
14A5: AA           TAX  
14A6: CF 06 FA     DCP  $FA06
14A9: CF 03 A0     DCP  $A003
14AC: F7 C7        ISB  $C7,X
14AE: C9 C2        CMP  #$C2
14B0: C0 54        CPY  #$54
14B2: 75 CF        ADC  $CF,X
14B4: 03 FD        SLO  ($FD,X)
14B6: FA           NOP  
14B7: E8           INX  
14B8: A0 AA        LDY  #$AA
14BA: AA           TAX  
14BB: FF FF CF     ISB  $CFFF,X
14BE: 04 3F        NOP  $3F
14C0: 0A           ASL  A
14C1: 0A           ASL  A
14C2: 0F 0F CF     SLO  $CF0F
14C5: 04 03        NOP  $03
14C7: AA           TAX  
14C8: AA           TAX  
14C9: EA           NOP  
14CA: CF 04 FA     DCP  $FA04
14CD: FE 00 02     INC  $0200,X
14D0: 0A           ASL  A
14D1: 3F CF 04     RLA  $04CF,X
14D4: FF BF 05     ISB  $05BF,X
14D7: 03 0F        SLO  ($0F,X)
14D9: 3F FE AA     RLA  $AAFE,X
14DC: AA           TAX  
14DD: FA           NOP  
14DE: E8           INX  
14DF: A0 80        LDY  #$80
14E1: 00           BRK  
14E2: A8           TAY  
14E3: A0 80        LDY  #$80
14E5: BF 05 CF     LAX  $CF05,Y
14E8: 04 A0        NOP  $A0
14EA: 80 83        NOP  #$83
14EC: 8F FF FF     SAX  $FFFF
14EF: AA           TAX  
14F0: AA           TAX  
14F1: CF 03 FF     DCP  $FF03
14F4: FE FA 00     INC  $00FA,X
14F7: 03 0E        SLO  ($0E,X)
14F9: 3E CF 04     ROL  $04CF,X
14FC: FE AA AA     INC  $AAAA,X
14FF: E0 A0        CPX  #$A0
1501: CF 04 80     DCP  $8004
1504: AA           TAX  
1505: AA           TAX  
1506: BF 09 80     LAX  $8009,Y
1509: 80 A0        NOP  #$A0
150B: E0 E0        CPX  #$E0
150D: A8           TAY  
150E: A8           TAY  
150F: F8           SED  
1510: F8           SED  
1511: FA           NOP  
1512: CF 03 FE     DCP  $FE03
1515: 80 A8        NOP  #$A8
1517: EA           NOP  
1518: FE CF 04     INC  $04CF,X
151B: FF BF 03     ISB  $03BF,X
151E: 03 0F        SLO  ($0F,X)
1520: 3F FF FF     RLA  $FFFF,X
1523: 02           JAM  
1524: BF 08 0A     LAX  $0A08,Y
1527: AF CF 05     LAX  $05CF
152A: FF 0A 0A     ISB  $0A0A,X
152D: 0F 0F CF     SLO  $CF0F
1530: 04 3F        NOP  $3F
1532: AA           TAX  
1533: AA           TAX  
1534: CF 06 FF     DCP  $FF06
1537: AA           TAX  
1538: AA           TAX  
1539: CF 03 FF     DCP  $FF03
153C: CF 03 3F     DCP  $3F03
153F: 2A           ROL  A
1540: 2A           ROL  A
1541: 3F CF 03     RLA  $03CF,X
1544: 0F 03 03     SLO  $0303
1547: A0 BA        LDY  #$BA
1549: CF 06 FF     DCP  $FF06
154C: 00           BRK  
154D: 00           BRK  
154E: 80 AA        NOP  #$AA
1550: FB CF 03     ISB  $03CF,Y
1553: FF CF 06     ISB  $06CF,X
1556: 55 D5        EOR  $D5,X
1558: FF AA AA     ISB  $AAAA,X
155B: FF FE FE     ISB  $FEFE,X
155E: FA           NOP  
155F: E8           INX  
1560: A0 BF        LDY  #$BF
1562: 04 C0        NOP  $C0
1564: CF 03 E0     DCP  $E003
1567: 80 80        NOP  #$80
1569: BF 06 AA     LAX  $AA06,Y
156C: AA           TAX  
156D: 0F 0F 03     SLO  $030F
1570: 03 00        SLO  ($00,X)
1572: 00           BRK  
1573: F0 BF        BEQ  $1534
1575: 07 A0        SLO  $A0
1577: 80 BF        NOP  #$BF
1579: 06 AA        ASL  $AA
157B: AA           TAX  
157C: FE FA F8     INC  $F8FA,X
157F: CF 05 E0     DCP  $E005
1582: CF 0A 80     DCP  $800A
1585: CF 04 E0     DCP  $E004
1588: 02           JAM  
1589: 0A           ASL  A
158A: 2F AF CF     RLA  $CFAF
158D: 03 FF        SLO  ($FF,X)
158F: FC BF 04     NOP  $04BF,X
1592: 0F 0F 3F     SLO  $3F0F
1595: 3F AA AA     RLA  $AAAA,X
1598: CF 06 FE     DCP  $FE06
159B: AA           TAX  
159C: AA           TAX  
159D: FA           NOP  
159E: F8           SED  
159F: F8           SED  
15A0: E8           INX  
15A1: E0 E0        CPX  #$E0
15A3: AA           TAX  
15A4: AA           TAX  
15A5: FF FE FA     ISB  $FAFE,X
15A8: E8           INX  
15A9: A0 80        LDY  #$80
15AB: AA           TAX  
15AC: AA           TAX  
15AD: CF 05 FF     DCP  $FF05
15B0: FA           NOP  
15B1: FF 3F CF     ISB  $CF3F,X
15B4: 03 0F        SLO  ($0F,X)
15B6: CF 03 03     DCP  $0303
15B9: 02           JAM  
15BA: 02           JAM  
15BB: 03 0F        SLO  ($0F,X)
15BD: 0F 3F FF     SLO  $FF3F
15C0: FF BF 07     ISB  $07BF,X
15C3: 03 02        SLO  ($02,X)
15C5: 02           JAM  
15C6: BF 06 AA     LAX  $AA06,Y
15C9: AA           TAX  
15CA: 3F 0F 0F     RLA  $0F0F,X
15CD: CF 03 03     DCP  $0303
15D0: CF 06 55     DCP  $5506
15D3: 56 A9        LSR  $A9,X
15D5: 2A           ROL  A
15D6: 15 CF        ORA  $CF,X
15D8: 03 55        SLO  ($55,X)
15DA: BF 0B 01     LAX  $010B,Y
15DD: 05 15        ORA  $15
15DF: 55 55        EOR  $55,X
15E1: 56 5A        LSR  $5A,X
15E3: A8           TAY  
15E4: A8           TAY  
15E5: 5A           NOP  
15E6: 56 55        LSR  $55,X
15E8: 55 15        EOR  $15,X
15EA: 05 01        ORA  $01
15EC: A0 A0        LDY  #$A0
15EE: BF 06 CF     LAX  $CF06,Y
15F1: 0E 55 CF     ASL  $CF55
15F4: 03 56        SLO  ($56,X)
15F6: 55 95        EOR  $95,X
15F8: A9 A5        LDA  #$A5
15FA: 95 65        STA  $65,X
15FC: 55 65        EOR  $65,X
15FE: 55 55        EOR  $55,X
1600: 5A           NOP  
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
1614: CF 04 55     DCP  $5504
1617: 5A           NOP  
1618: 56 55        LSR  $55,X
161A: 56 55        LSR  $55,X
161C: 56 5A        LSR  $5A,X
161E: 9A           TXS  
161F: AA           TAX  
1620: A8           TAY  
1621: A8           TAY  
1622: 68           PLA  
1623: 68           PLA  
1624: BF 03 AA     LAX  $AA03,Y
1627: 55 5A        EOR  $5A,X
1629: 56 55        LSR  $55,X
162B: BF 03 0A     LAX  $0A03,Y
162E: 09 25        ORA  #$25
1630: 19 15 CF     ORA  $CF15,Y
1633: 03 55        SLO  ($55,X)
1635: 5A           NOP  
1636: 56 55        LSR  $55,X
1638: 56 56        LSR  $56,X
163A: 55 55        EOR  $55,X
163C: 95 A9        STA  $A9,X
163E: A5 96        LDA  $96
1640: 66 56        ROR  $56
1642: 00           BRK  
1643: FF 55 BF     ISB  $BF55,X
1646: 03 FF        SLO  ($FF,X)
1648: 55 CF        EOR  $CF,X
164A: 03 01        SLO  ($01,X)
164C: 02           JAM  
164D: 06 05        ASL  $05
164F: 06 05        ASL  $05
1651: BF 03 FF     LAX  $FF03,Y
1654: 55 BF        EOR  $BF,X
1656: 0E 95 CF     ASL  $CF95
1659: 04 55        NOP  $55
165B: BF 03 AA     LAX  $AA03,Y
165E: 6A           ROR  A
165F: 59 66 55     EOR  $5566,Y
1662: BF 10 FF     LAX  $FF10,Y
1665: AA           TAX  
1666: 2A           ROL  A
1667: BF 05 FE     LAX  $FE05,Y
166A: AA           TAX  
166B: A8           TAY  
166C: BF 05 FF     LAX  $FF05,Y
166F: CF 03 AA     DCP  $AA03
1672: BF 04 EA     LAX  $EA04,Y
1675: AA           TAX  
1676: A8           TAY  
1677: A0 50        LDY  #$50
1679: BF 03 E0     LAX  $E003,Y
167C: CF 03 A0     DCP  $A003
167F: 50 BF        BVC  $1640
1681: 03 02        SLO  ($02,X)
1683: 0E 3F 3F     ASL  $3F3F
1686: FD F6 FA     SBC  $FAF6,X
1689: FA           NOP  
168A: AA           TAX  
168B: AA           TAX  
168C: 5F 6F AF     SRE  $AF6F,X
168F: CF 01 BF     DCP  $BF01
1692: FF FF 80     ISB  $80FF,X
1695: A0 CF        LDY  #$CF
1697: 03 F4        SLO  ($F4,X)
1699: D4 D0        NOP  $D0,X
169B: 50 AA        BVC  $1647
169D: AA           TAX  
169E: CF 06 FF     DCP  $FF06
16A1: BF 04 03     LAX  $0304,Y
16A4: 03 0F        SLO  ($0F,X)
16A6: 3F AD A4     RLA  $A4AD,X
16A9: F4 D0        NOP  $D0,X
16AB: 40           RTI  
16AC: 40           RTI  
16AD: 00           BRK  
16AE: 00           BRK  
16AF: 2A           ROL  A
16B0: AA           TAX  
16B1: CF 03 FF     DCP  $FF03
16B4: CF 03 FD     DCP  $FD03
16B7: BF 03 CF     LAX  $CF03,Y
16BA: 05 03        ORA  $03
16BC: FF FF 2F     ISB  $2FFF,X
16BF: 2A           ROL  A
16C0: 0A           ASL  A
16C1: BF 03 55     LAX  $5503,Y
16C4: FF FF AA     ISB  $AAFF,X
16C7: AA           TAX  
16C8: BF 03 AA     LAX  $AA03,Y
16CB: AA           TAX  
16CC: 5F 6F CF     SRE  $CF6F,X
16CF: 03 AB        SLO  ($AB,X)
16D1: AA           TAX  
16D2: 40           RTI  
16D3: 40           RTI  
16D4: D0 D0        BNE  $16A6
16D6: F4 F4        NOP  $F4,X
16D8: FD FD BF     SBC  $BFFD,X
16DB: 03 10        SLO  ($10,X)
16DD: 34 FD        NOP  $FD,X
16DF: D4 D0        NOP  $D0,X
16E1: CF 03 FF     DCP  $FF03
16E4: AA           TAX  
16E5: A8           TAY  
16E6: BF 03 D0     LAX  $D003,Y
16E9: D0 F4        BNE  $16DF
16EB: FD BF 04     SBC  $04BF,X
16EE: FF CF 03     ISB  $03CF,X
16F1: AA           TAX  
16F2: 55 BF        EOR  $BF,X
16F4: 03 DD        SLO  ($DD,X)
16F6: 00           BRK  
16F7: 00           BRK  
16F8: 02           JAM  
16F9: 03 5F        SLO  ($5F,X)
16FB: 03 5F        SLO  ($5F,X)
16FD: 03 5F        SLO  ($5F,X)
16FF: 03 10        SLO  ($10,X)
1701: 20 9E 00     JSR  $009E
1704: 5B 5A 59     SRE  $595A,Y
1707: 5A           NOP  
1708: 59 5A 59     EOR  $595A,Y
170B: 5A           NOP  
170C: 5E A1 00     LSR  $00A1,X
170F: 64 01        NOP  $01
1711: 61 08        ADC  ($08,X)
1713: A4 00        LDY  $00
1715: 5B 5D 5E     SRE  $5E5D,Y
1718: 00           BRK  
1719: 52           JAM  
171A: 12           JAM  
171B: 12           JAM  
171C: 55 0F        EOR  $0F,X
171E: 00           BRK  
171F: 00           BRK  
1720: 1B 1E 1D     SLO  $1D1E,Y
1723: 21 00        AND  ($00,X)
1725: 00           BRK  
1726: 33 35        RLA  ($35),Y
1728: 1D 32 30     ORA  $3032,X
172B: 00           BRK  
172C: 00           BRK  
172D: 1B 1E 00     SLO  $001E,Y
1730: 28           PLP  
1731: 2D CF 03     AND  $03CF
1734: 63 87        RRA  ($87,X)
1736: 00           BRK  
1737: 15 5D        ORA  $5D,X
1739: 62           JAM  
173A: 08           PHP  
173B: 60           RTS  
173C: 67 68        RRA  $68
173E: 67 54        RRA  $54
1740: 11 00        ORA  ($00),Y
1742: 1C 1D 1F     NOP  $1F1D,X
1745: 1D 21 00     ORA  $0021,X
1748: 36 43        ROL  $43,X
174A: 42           JAM  
174B: 34 40        NOP  $40,X
174D: 31 00        AND  ($00),Y
174F: 1C 1D 2B     NOP  $2B1D,X
1752: 27 2C        RLA  $2C
1754: 29 84        AND  #$84
1756: 65 86        ADC  $86
1758: 00           BRK  
1759: 04 0E        NOP  $0E
175B: 06 00        ASL  $00
175D: 04 06        NOP  $06
175F: 18           CLC  
1760: 0B BF        ANC  #$BF
1762: 03 1B        SLO  ($1B,X)
1764: CF 03 37     DCP  $3703
1767: 21 00        AND  ($00,X)
1769: 37 44        RLA  $44,X
176B: BF 05 1B     LAX  $1B05,Y
176E: 37 37        RLA  $37,X
1770: 21 2A        AND  ($2A,X)
1772: BF 0A 05     LAX  $050A,Y
1775: 0E 07 1F     ASL  $1F07
1778: 05 0E        ORA  $0E
177A: 1F 0A 0E     SLO  $0E0A,X
177D: 0C 00 1C     NOP  $1C00
1780: 1D 1F 00     ORA  $001F,X
1783: 37 21        RLA  $21,X
1785: 00           BRK  
1786: 38           SEC  
1787: 45 00        EOR  $00
1789: 00           BRK  
178A: 4D 49 1C     EOR  $1C49
178D: 1D 1F 37     ORA  $371F,X
1790: 21 CF        AND  ($CF,X)
1792: 04 65        NOP  $65
1794: BF 07 04     LAX  $0407,Y
1797: 0E 06 00     ASL  $0006
179A: 04 06        NOP  $06
179C: 00           BRK  
179D: 00           BRK  
179E: 18           CLC  
179F: 0B 00        ANC  #$00
17A1: 1B 1E 00     SLO  $001E,Y
17A4: 00           BRK  
17A5: 37 21        RLA  $21,X
17A7: 00           BRK  
17A8: 39 CF 03     AND  $03CF,Y
17AB: 37 4A        RLA  $4A,X
17AD: 42           JAM  
17AE: 1B 1E 00     SLO  $001E,Y
17B1: 37 21        RLA  $21,X
17B3: CF 06 63     DCP  $6306
17B6: BF 05 B2     LAX  $B205,Y
17B9: 00           BRK  
17BA: 1B 37 37     SLO  $3737,Y
17BD: 1E 00 00     ASL  $0000,X
17C0: 1B 1E 00     SLO  $001E,Y
17C3: 00           BRK  
17C4: 1B CF 03     SLO  $03CF,Y
17C7: 37 1E        RLA  $1E,X
17C9: 00           BRK  
17CA: 1B 1E BF     SLO  $BF1E,Y
17CD: 03 36        SLO  ($36,X)
17CF: 37 37        RLA  $37,X
17D1: 30 BF        BMI  $1792
17D3: 0E 1C 37     ASL  $371C
17D6: 2E 2F 56     ROL  $562F
17D9: 00           BRK  
17DA: 1C 1D 1F     NOP  $1F1D,X
17DD: 00           BRK  
17DE: 1C 1D 1F     NOP  $1F1D,X
17E1: 83 00        SAX  ($00,X)
17E3: 1C 1D 1F     NOP  $1F1D,X
17E6: 00           BRK  
17E7: 00           BRK  
17E8: 1C 1E 00     NOP  $001E,X
17EB: 50 31        BVC  $181E
17ED: 84 65        STY  $65
17EF: 85 00        STA  $00
17F1: 70 71        BVS  $1864
17F3: 72           JAM  
17F4: 00           BRK  
17F5: 00           BRK  
17F6: 1B 1D 1D     SLO  $1D1D,Y
17F9: 1E 00 00     ASL  $0000,X
17FC: 1B 1E 00     SLO  $001E,Y
17FF: 00           BRK  
1800: 1B 1D 1D     SLO  $1D1D,Y
1803: 1E 00 00     ASL  $0000,X
1806: 1B 1E 83     SLO  $831E,Y
1809: 00           BRK  
180A: 1B 1F 00     SLO  $001F,Y
180D: 4F 48 84     SRE  $8448
1810: 63 84        RRA  ($84,X)
1812: 00           BRK  
1813: 74 73        NOP  $73,X
1815: 75 00        ADC  $00,X
1817: 00           BRK  
1818: 1C 1D 2E     NOP  $2E1D,X
181B: 2F 56 00     RLA  $0056
181E: 1C 1D 1F     NOP  $1F1D,X
1821: 00           BRK  
1822: 1C 1D 1F     NOP  $1F1D,X
1825: 83 00        SAX  ($00,X)
1827: 1C 1D 1F     NOP  $1F1D,X
182A: 00           BRK  
182B: 00           BRK  
182C: 1C 1E 00     NOP  $001E,X
182F: 4E 4D 49     LSR  $494D
1832: 83 65        SAX  ($65,X)
1834: 84 00        STY  $00
1836: 77 76        RRA  $76,X
1838: 7A           NOP  
1839: 7B 7C 00     RRA  $007C,Y
183C: 1B 1E 84     SLO  $841E,Y
183F: 00           BRK  
1840: 1B 1E 00     SLO  $001E,Y
1843: 00           BRK  
1844: 1B 83 1D     SLO  $1D83,Y
1847: 1E 00 1B     ASL  $1B00,X
184A: 1D 1D 1E     ORA  $1E1D,X
184D: 00           BRK  
184E: 1B 1D 1D     SLO  $1D1D,Y
1851: 4B 4A        ALR  #$4A
1853: 83 63        SAX  ($63,X)
1855: 86 00        STX  $00
1857: 78           SEI  
1858: 79 7D 7E     ADC  $7E7D,Y
185B: 00           BRK  
185C: 7F 6F 84     RRA  $846F,X
185F: 00           BRK  
1860: 7F 6F 00     RRA  $006F,X
1863: 00           BRK  
1864: 84 7F        STY  $7F
1866: 6F 00 83     RRA  $8300
1869: 7F 6F 00     RRA  $006F,X
186C: 83 7F        SAX  ($7F,X)
186E: 6E 83 65     ROR  $6583
1871: 84 00        STY  $00
1873: FF 00 13     ISB  $1300,X
1876: 05 16        ORA  $16
1878: 05 0E        ORA  $0E
187A: 00           BRK  
187B: 15 10        ORA  $10,X
187D: 00           BRK  
187E: 00           BRK  
187F: 1C 24 23     NOP  $2324,X
1882: 20 BF 04     JSR  $04BF
1885: FF 00 00     ISB  $0000,X
1888: 08           PHP  
1889: 09 00        ORA  #$00
188B: 10 05        BPL  $1892
188D: 0B 0F        ANC  #$0F
188F: 00           BRK  
1890: 01 0E        ORA  ($0E,X)
1892: 04 00        NOP  $00
1894: 13 23        SLO  ($23),Y
1896: BF 04 FF     LAX  $FF04,Y
1899: 00           BRK  
189A: 02           JAM  
189B: 19 00 14     ORA  $1400,Y
189E: 09 07        ORA  #$07
18A0: 05 12        ORA  $12
18A2: 13 00        SLO  ($00),Y
18A4: 1C 24 23     NOP  $2324,X
18A7: 1E FF 03     ASL  $03FF,X
18AA: 0F 0E 16     SLO  $160E
18AD: 05 12        ORA  $12
18AF: 13 09        SLO  ($09),Y
18B1: 0F 0E 00     SLO  $000E
18B4: 02           JAM  
18B5: 19 FF 0A     ORA  $0AFF,Y
18B8: 0F 05 00     SLO  $0005
18BB: 13 09        SLO  ($09),Y
18BD: 0D 0B 0F     ORA  $0F0B
18C0: FF 04 01     ISB  $0104,X
18C3: 0E 00 04     ASL  $0400
18C6: 01 0E        ORA  ($0E,X)
18C8: 08           PHP  
18C9: 0F 06 FF     SLO  $FF06
18CC: 0D 01 14     ORA  $1401
18CF: 14 00        NOP  $00,X
18D1: 04 05        NOP  $05
18D3: 03 0B        SLO  ($0B,X)
18D5: 05 12        ORA  $12
18D7: FF BF 03     ISB  $03BF,X
18DA: 7D 00 0C     ADC  $0C00,X
18DD: 05 16        ORA  $16
18DF: 05 0C        ORA  $0C
18E1: 00           BRK  
18E2: 0F 06 00     SLO  $0006
18E5: 04 09        NOP  $09
18E7: 06 06        ASL  $06
18E9: 09 03        ORA  #$03
18EB: 15 0C        ORA  $0C,X
18ED: 14 19        NOP  $19,X
18EF: 84 00        STY  $00
18F1: 05 01        ORA  $01
18F3: 13 19        SLO  ($19),Y
18F5: B5 00        LDA  $00,X
18F7: 0E 15 0D     ASL  $0D15
18FA: 02           JAM  
18FB: 05 12        ORA  $12
18FD: 00           BRK  
18FE: 0F 06 00     SLO  $0006
1901: 10 0C        BPL  $190F
1903: 01 19        ORA  ($19,X)
1905: 05 12        ORA  $12
1907: 13 89        SLO  ($89),Y
1909: 00           BRK  
190A: 1C B5 00     NOP  $00B5,X
190D: 0E 15 0D     ASL  $0D15
1910: 02           JAM  
1911: 05 12        ORA  $12
1913: 00           BRK  
1914: 0F 06 00     SLO  $0006
1917: 10 01        BPL  $191A
1919: 12           JAM  
191A: 14 09        NOP  $09,X
191C: 03 09        SLO  ($09,X)
191E: 10 01        BPL  $1921
1920: 0E 14 13     ASL  $1314
1923: 84 00        STY  $00
1925: 1C B5 00     NOP  $00B5,X
1928: 0B 05        ANC  #$05
192A: 19 02 0F     ORA  $0F02,Y
192D: 01 12        ORA  ($12,X)
192F: 04 FF        NOP  $FF
1931: 05 01        ORA  $01
1933: 13 19        SLO  ($19),Y
1935: 89 00        NOP  #$00
1937: FF 0E 0F     ISB  $0F0E,X
193A: 12           JAM  
193B: 0D 01 0C     ORA  $0C01
193E: 87 00        SAX  $00
1940: FF 04 09     ISB  $0904,X
1943: 06 06        ASL  $06
1945: 09 03        ORA  #$03
1947: 15 0C        ORA  $0C,X
1949: 14 84        NOP  $84,X
194B: 00           BRK  
194C: FF 01 17     ISB  $1701,X
194F: 05 13        ORA  $13
1951: 0F 0D 05     SLO  $050D
1954: 86 00        STX  $00
1956: FF 0B 05     ISB  $050B,X
1959: 19 02 0F     ORA  $0F02,Y
195C: 01 12        ORA  ($12,X)
195E: 04 FF        NOP  $FF
1960: 11 15        ORA  ($15),Y
1962: 09 03        ORA  #$03
1964: 0B 13        ANC  #$13
1966: 08           PHP  
1967: 2E FF B4     ROL  $B4FF
196A: B0 AC        BCS  $1918
196C: AA           TAX  
196D: A8           TAY  
196E: A6 A4        LDX  $A4
1970: A2 A0        LDX  #$A0
1972: 9C 98 94     SHY  $9498,X
1975: A2 A3        LDX  #$A3
1977: 97 9D        SAX  $9D,Y
1979: 81 A2        STA  ($A2,X)
197B: 78           SEI  
197C: B9 82 BD     LDA  $BD82,Y
197F: 96 C2        STX  $C2,Y
1981: A3 BC        LAX  ($BC,X)
1983: A8           TAY  
1984: B8           CLV  
1985: 96 77        STX  $77,Y
1987: 72           JAM  
1988: 75 97        ADC  $97,X
198A: AF D0 D0     LAX  $D0D0
198D: B9 CF 03     LDA  $03CF,Y
1990: 98           TYA  
1991: FE 09 FE     INC  $FE09,X
1994: 09 FE        ORA  #$FE
1996: 09 E6        ORA  #$E6
1998: 09 A8        ORA  #$A8
199A: 08           PHP  
199B: FF 12 01     ISB  $0112,X
199E: 0E 0B 00     ASL  $000B
19A1: 09 13        ORA  #$13
19A3: FF 00 28     ISB  $2800,X
19A6: 50 78        BVC  $1A20
19A8: FE 00 FE     INC  $FE00,X
19AB: 00           BRK  
19AC: FE 00 FE     INC  $FE00,X
19AF: 00           BRK  
19B0: FE 00 FE     INC  $FE00,X
19B3: 00           BRK  
19B4: 84 00        STY  $00
19B6: FF FE 01     ISB  $01FE,X
19B9: FE 01 FE     INC  $FE01,X
19BC: 01 FE        ORA  ($FE,X)
19BE: 01 90        ORA  ($90,X)
19C0: 01 FF        ORA  ($FF,X)
19C2: 13 14        SLO  ($14),Y
19C4: 01 12        ORA  ($12,X)
19C6: 14 FF        NOP  $FF,X
19C8: 06 0F        ASL  $0F
19CA: 15 0C        ORA  $0C,X
19CC: 00           BRK  
19CD: FF 00 01     ISB  $0100,X
19D0: 02           JAM  
19D1: 04 08        NOP  $08
19D3: 08           PHP  
19D4: 0A           ASL  A
19D5: 0A           ASL  A
19D6: BF 04 FF     LAX  $FF04,Y
19D9: FF BF 04     ISB  $04BF,X
19DC: CF 04 FF     DCP  $FF04
19DF: BF 04 02     LAX  $0204,Y
19E2: 06 02        ASL  $02
19E4: 06 CF        ASL  $CF
19E6: 04 01        NOP  $01
19E8: BF 08 20     LAX  $2008,Y
19EB: 20 38 38     JSR  $3838
19EE: 20 20 38     JSR  $3820
19F1: 38           SEC  
19F2: BF 08 88     LAX  $8808,Y
19F5: C8           INY  
19F6: 88           DEY  
19F7: C8           INY  
19F8: 9D DD 9D     STA  $9DDD,X
19FB: DD BF 14     CMP  $14BF,X
19FE: 83 FC        SAX  ($FC,X)
1A00: FB FA F9     ISB  $F9FA,Y
1A03: F8           SED  
1A04: F7 F6        ISB  $F6,X
1A06: F5 F3        SBC  $F3,X
1A08: F2           JAM  
1A09: F1 EF        SBC  ($EF),Y
1A0B: ED EC EA     SBC  $EAEC
1A0E: E8           INX  
1A0F: E6 E4        INC  $E4
1A11: E2 E0        NOP  #$E0
1A13: DE DB D9     DEC  $D9DB,X
1A16: D7 D4        DCP  $D4,X
1A18: D2           JAM  
1A19: CF 01 CF     DCP  $CF01
1A1C: CC CA C7     CPY  $C7CA
1A1F: C4 C1        CPY  $C1
1A21: BE BB B8     LDX  $B8BB,Y
1A24: B5 B2        LDA  $B2,X
1A26: AF AB A8     LAX  $A8AB
1A29: A5 A1        LDA  $A1
1A2B: 9E 9A 96     SHX  $969A,Y
1A2E: 93 8F        SHA  ($8F),Y
1A30: 8B 88        ANE  #$88
1A32: 84 80        STY  $80
1A34: 7C 78 74     NOP  $7478,X
1A37: 70 6C        BVS  $1AA5
1A39: 68           PLA  
1A3A: 64 60        NOP  $60
1A3C: 5C 58 53     NOP  $5358,X
1A3F: 4F 4B 47     SRE  $474B
1A42: 42           JAM  
1A43: 3E 3A 35     ROL  $353A,X
1A46: 31 2C        AND  ($2C),Y
1A48: 46 46        LSR  $46
1A4A: 47 47        SRE  $47
1A4C: CF 04 48     DCP  $4804
1A4F: 47 47        SRE  $47
1A51: 46 46        LSR  $46
1A53: 01 03        ORA  ($03,X)
1A55: 05 07        ORA  $07
1A57: 09 0B        ORA  #$0B
1A59: 0B 09        ANC  #$09
1A5B: 07 05        SLO  $05
1A5D: 03 01        SLO  ($01,X)
1A5F: 02           JAM  
1A60: 04 06        NOP  $06
1A62: 08           PHP  
1A63: 0A           ASL  A
1A64: 0C 0C 0A     NOP  $0A0C
1A67: 08           PHP  
1A68: 06 04        ASL  $04
1A6A: 02           JAM  
1A6B: 0D 0F 11     ORA  $110F
1A6E: 13 15        SLO  ($15),Y
1A70: 17 0D        SLO  $0D,X
1A72: 0F 11 13     SLO  $1311
1A75: 15 17        ORA  $17,X
1A77: 0E 10 12     ASL  $1210
1A7A: 14 16        NOP  $16,X
1A7C: 18           CLC  
1A7D: 0E 10 12     ASL  $1210
1A80: 14 16        NOP  $16,X
1A82: 18           CLC  
1A83: F8           SED  
1A84: 00           BRK  
1A85: FF F8 00     ISB  $00F8,X
1A88: FF A8 01     ISB  $01A8,X
1A8B: FF A8 00     ISB  $00A8,X
1A8E: FF F8 00     ISB  $00F8,X
1A91: FF A8 4D     ISB  $4DA8,X
1A94: F8           SED  
1A95: 00           BRK  
1A96: FF AD 00     ISB  $00AD,X
1A99: 1C 1B 98     NOP  $981B,X
1A9C: 00           BRK  
1A9D: 1D 1B 98     ORA  $981B,X
1AA0: 00           BRK  
1AA1: 1E 1B 98     ASL  $981B,X
1AA4: 00           BRK  
1AA5: 1F 1B 98     SLO  $981B,X
1AA8: 00           BRK  
1AA9: 20 1B 98     JSR  $981B
1AAC: 00           BRK  
1AAD: 21 1B        AND  ($1B,X)
1AAF: 98           TYA  
1AB0: 00           BRK  
1AB1: 22           JAM  
1AB2: 1B 98 00     SLO  $0098,Y
1AB5: 23 1B        RLA  ($1B,X)
1AB7: 99 00 24     STA  $2400,Y
1ABA: 1B FF AB     SLO  $ABFF,Y
1ABD: 00           BRK  
1ABE: 1C 1B 96     NOP  $961B,X
1AC1: 00           BRK  
1AC2: 1D 1B 96     ORA  $961B,X
1AC5: 00           BRK  
1AC6: 1E 1B 96     ASL  $961B,X
1AC9: 00           BRK  
1ACA: 1F 1B 95     SLO  $951B,X
1ACD: 00           BRK  
1ACE: 20 1B 95     JSR  $951B
1AD1: 00           BRK  
1AD2: 21 1B        AND  ($1B,X)
1AD4: 95 00        STA  $00,X
1AD6: 22           JAM  
1AD7: 1B 95 00     SLO  $0095,Y
1ADA: 23 1B        RLA  ($1B,X)
1ADC: 95 00        STA  $00,X
1ADE: 24 1B        BIT  $1B
1AE0: 95 00        STA  $00,X
1AE2: 1C 1B 1B     NOP  $1B1B,X
1AE5: FF 40 04     ISB  $0440,X
1AE8: 42           JAM  
1AE9: 43 48        SRE  ($48,X)
1AEB: 49 40        EOR  #$40
1AED: 04 41        NOP  $41
1AEF: 4C 41 4A     JMP  $4A41
1AF2: 40           RTI  
1AF3: 04 48        NOP  $48
1AF5: 42           JAM  
1AF6: 49 43        EOR  #$43
1AF8: FF D0 01     ISB  $01D0,X
1AFB: F8           SED  
1AFC: 09 FF        ORA  #$FF
1AFE: A8           TAY  
1AFF: 00           BRK  
1B00: F8           SED  
1B01: 01 F8        ORA  ($F8,X)
1B03: 09 FF        ORA  #$FF
1B05: 1C 00 1B     NOP  $1B00,X
1B08: 00           BRK  
1B09: 1B 00 00     SLO  $0000,Y
1B0C: 0D 00 05     ORA  $0500
1B0F: 00           BRK  
1B10: 14 00        NOP  $00,X
1B12: 05 00        ORA  $00
1B14: 12           JAM  
1B15: 00           BRK  
1B16: 00           BRK  
1B17: 04 00        NOP  $00
1B19: 01 00        ORA  ($00,X)
1B1B: 13 00        SLO  ($00),Y
1B1D: 08           PHP  
1B1E: FF 1C 00     ISB  $001C,X
1B21: 1C 00 1B     NOP  $1B00,X
1B24: 00           BRK  
1B25: 00           BRK  
1B26: 0D 00 05     ORA  $0500
1B29: 00           BRK  
1B2A: 14 00        NOP  $00,X
1B2C: 05 00        ORA  $00
1B2E: 12           JAM  
1B2F: 00           BRK  
1B30: 00           BRK  
1B31: 08           PHP  
1B32: 00           BRK  
1B33: 15 00        ORA  $00,X
1B35: 12           JAM  
1B36: 00           BRK  
1B37: 04 00        NOP  $00
1B39: 0C 00 05     NOP  $0500
1B3C: 00           BRK  
1B3D: 13 FF        SLO  ($FF),Y
1B3F: 04 0A        NOP  $0A
1B41: 5F 00 5A     SRE  $5A00,X
1B44: 5F 48 48     SRE  $4848,X
1B47: 5F 48 48     SRE  $4848,X
1B4A: 00           BRK  
1B4B: 04 0A        NOP  $0A
1B4D: 49 4D        EOR  #$4D
1B4F: 59 49 5E     EOR  $5E49,Y
1B52: 5D 49 47     EOR  $4749,X
1B55: 45 46        EOR  $46
1B57: 04 0A        NOP  $0A
1B59: 40           RTI  
1B5A: 4E 00 40     LSR  $4000
1B5D: 5B 4F 44     SRE  $444F,Y
1B60: 47 00        SRE  $00
1B62: 47 FF        SRE  $FF
1B64: 0A           ASL  A
1B65: 08           PHP  
1B66: 08           PHP  
1B67: 09 0A        ORA  #$0A
1B69: 0B 0C        ANC  #$0C
1B6B: 0D 0E 0F     ORA  $0F0E
1B6E: 05 08        ORA  $08
1B70: 0A           ASL  A
1B71: 0A           ASL  A
1B72: 0E 0E 0F     ASL  $0F0E
1B75: 0F 09 09     SLO  $0909
1B78: FF 0D 32     ISB  $320D,X
1B7B: 0D 00 0C     ORA  $0C00
1B7E: 00           BRK  
1B7F: 0B 00        ANC  #$00
1B81: 0A           ASL  A
1B82: 32           JAM  
1B83: 0A           ASL  A
1B84: 00           BRK  
1B85: 06 32        ASL  $32
1B87: 07 00        SLO  $00
1B89: 07 32        SLO  $32
1B8B: 08           PHP  
1B8C: 00           BRK  
1B8D: 08           PHP  
1B8E: 32           JAM  
1B8F: 09 00        ORA  #$00
1B91: 46 00        LSR  $00
1B93: 48           PHA  
1B94: 32           JAM  
1B95: 4B 00        ALR  #$00
1B97: 50 00        BVC  $1B99
1B99: 55 00        EOR  $00,X
1B9B: 5A           NOP  
1B9C: 00           BRK  
1B9D: 0E 00 0D     ASL  $0D00
1BA0: 32           JAM  
1BA1: 0D 00 0C     ORA  $0C00
1BA4: 32           JAM  
1BA5: 0C 00 0B     NOP  $0B00
1BA8: 32           JAM  
1BA9: 4B 00        ALR  #$00
1BAB: 4D 00 4F     EOR  $4F00
1BAE: 00           BRK  
1BAF: 50 00        BVC  $1BB1
1BB1: 51 00        EOR  ($00),Y
1BB3: 52           JAM  
1BB4: 00           BRK  
1BB5: 02           JAM  
1BB6: 1E 02 23     ASL  $2302,X
1BB9: 02           JAM  
1BBA: 24 02        BIT  $02
1BBC: 25 02        AND  $02
1BBE: 26 02        ROL  $02
1BC0: 28           PLP  
1BC1: 0F 0A 05     SLO  $050A
1BC4: 05 CF        ORA  $CF
1BC6: 0C 01 A8     NOP  $A801
1BC9: 50 A8        BVC  $1B73
1BCB: 4F FF EE     SRE  $EEFF
1BCE: 4E E7 4E     LSR  $4EE7
1BD1: 50 5E        BVC  $1C31
1BD3: 83 50        SAX  ($50,X)
1BD5: 5F 83 50     SRE  $5083,X
1BD8: 60           RTS  
1BD9: 83 50        SAX  ($50,X)
1BDB: 61 83        ADC  ($83,X)
1BDD: 50 62        BVC  $1C41
1BDF: 83 50        SAX  ($50,X)
1BE1: 63 83        RRA  ($83,X)
1BE3: 50 5B        BVC  $1C40
1BE5: 5C 50 8F     NOP  $8F50,X
1BE8: 4E EE 51     LSR  $51EE
1BEB: EB 51        SBC  #$51
1BED: 5A           NOP  
1BEE: 87 51        SAX  $51
1BF0: 5A           NOP  
1BF1: 87 51        SAX  $51
1BF3: 5A           NOP  
1BF4: 96 51        STX  $51,Y
1BF6: EE 50 D8     INC  $D850
1BF9: 50 56        BVC  $1C51
1BFB: BD 53 FF     LDA  $FF53,X
1BFE: C6 01        DEC  $01
1C00: 50 01        BVC  $1C03
1C02: 06 57        ASL  $57
1C04: 56 58        LSR  $58,X
1C06: 58           CLI  
1C07: 52           JAM  
1C08: 52           JAM  
1C09: 0D 04 52     ORA  $5204
1C0C: 52           JAM  
1C0D: 58           CLI  
1C0E: 52           JAM  
1C0F: 31 04        AND  ($04),Y
1C11: 42           JAM  
1C12: 43 48        SRE  ($48,X)
1C14: 49 01        EOR  #$01
1C16: 08           PHP  
1C17: 42           JAM  
1C18: 43 48        SRE  ($48,X)
1C1A: 55 56        EOR  $56,X
1C1C: 52           JAM  
1C1D: 58           CLI  
1C1E: 52           JAM  
1C1F: 0D 04 58     ORA  $5804
1C22: 52           JAM  
1C23: 58           CLI  
1C24: 52           JAM  
1C25: 32           JAM  
1C26: 04 41        NOP  $41
1C28: 4C 41 4A     JMP  $4A41
1C2B: 01 04        ORA  ($04,X)
1C2D: 57 56        SRE  $56,X
1C2F: 58           CLI  
1C30: 58           CLI  
1C31: 0D 04 52     ORA  $5204
1C34: 52           JAM  
1C35: 58           CLI  
1C36: 52           JAM  
1C37: 32           JAM  
1C38: 04 48        NOP  $48
1C3A: 42           JAM  
1C3B: 49 43        EOR  #$43
1C3D: 01 04        ORA  ($04,X)
1C3F: 42           JAM  
1C40: 55 56        EOR  $56,X
1C42: 52           JAM  
1C43: 0D 04 58     ORA  $5804
1C46: 52           JAM  
1C47: 58           CLI  
1C48: 52           JAM  
1C49: C8           INY  
1C4A: 01 50        ORA  ($50,X)
1C4C: 01 04        ORA  ($04,X)
1C4E: 50 59        BVC  $1CA9
1C50: 57 56        SRE  $56,X
1C52: 0D 04 52     ORA  $5204
1C55: 58           CLI  
1C56: 58           CLI  
1C57: 52           JAM  
1C58: CC 01 50     CPY  $5001
1C5B: 37 01        RLA  $01,X
1C5D: 54 FF        NOP  $FF,X
1C5F: A8           TAY  
1C60: 0D D0 09     ORA  $09D0
1C63: F8           SED  
1C64: 0D F8 09     ORA  $09F8
1C67: D0 0D        BNE  $1C76
1C69: D0 01        BNE  $1C6C
1C6B: FF 8B 00     ISB  $008B,X
1C6E: 0C 00 0F     NOP  $0F00
1C71: 00           BRK  
1C72: 0E 00 07     ASL  $0700
1C75: BF 03 0A     LAX  $0A03,Y
1C78: 00           BRK  
1C79: 15 00        ORA  $00,X
1C7B: 0D 00 10     ORA  $1000
1C7E: FF 01 02     ISB  $0201,X
1C81: 04 08        NOP  $08
1C83: 10 20        BPL  $1CA5
1C85: 40           RTI  
1C86: 80 FE        NOP  #$FE
1C88: FD FB F7     SBC  $F7FB,X
1C8B: EF DF CF     ISB  $CFDF
1C8E: 01 BF        ORA  ($BF,X)
1C90: 7F 31 0C     RRA  $0C31,X
1C93: 06 50        ASL  $50
1C95: 90 01        BCC  $1C98
1C97: 40           RTI  
1C98: 86 4F        STX  $4F
1C9A: 0E 07 50     ASL  $5007
1C9D: 90 01        BCC  $1CA0
1C9F: 40           RTI  
1CA0: 87 69        SAX  $69
1CA2: 0C 06 50     NOP  $5006
1CA5: 90 01        BCC  $1CA8
1CA7: 40           RTI  
1CA8: 86 86        STX  $86
1CAA: 0E 07 50     ASL  $5007
1CAD: 90 01        BCC  $1CB0
1CAF: 40           RTI  
1CB0: 87 A5        SAX  $A5
1CB2: 0C 06 50     NOP  $5006
1CB5: 90 01        BCC  $1CB8
1CB7: 40           RTI  
1CB8: 86 C3        STX  $C3
1CBA: 0E 07 50     ASL  $5007
1CBD: 90 01        BCC  $1CC0
1CBF: 40           RTI  
1CC0: 87 E1        SAX  $E1
1CC2: 0C 06 50     NOP  $5006
1CC5: 90 01        BCC  $1CC8
1CC7: 40           RTI  
1CC8: 86 FF        STX  $FF
1CCA: 0E 07 50     ASL  $5007
1CCD: 90 01        BCC  $1CD0
1CCF: 40           RTI  
1CD0: 87 14        SAX  $14
1CD2: 0C 06 4D     NOP  $4D06
1CD5: 90 01        BCC  $1CD8
1CD7: 43 06        SRE  ($06,X)
1CD9: 17 00        SLO  $00,X
1CDB: 00           BRK  
1CDC: 4D A3 01     EOR  $01A3
1CDF: 42           JAM  
1CE0: BF 03 40     LAX  $4003,Y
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
1CF5: 17 0F        SLO  $0F,X
1CF7: 12           JAM  
1CF8: 0C 04 00     NOP  $0004
1CFB: 12           JAM  
1CFC: 05 03        ORA  $03
1CFE: 0F 12 04     SLO  $0412
1D01: 8E 00 79     STX  $7900
1D04: 00           BRK  
1D05: 00           BRK  
1D06: 78           SEI  
1D07: 1C 13 14     NOP  $1413,X
1D0A: 93 00        SHA  ($00),Y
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
1D2B: 1F 14 08     SLO  $0814,X
1D2E: A1 00        LDA  ($00,X)
1D30: 79 00 00     ADC  $0000,Y
1D33: 7A           NOP  
1D34: A4 7C        LDY  $7C
1D36: 7B FF 00     RRA  $00FF,Y
1D39: 1C 13 14     NOP  $1413,X
1D3C: 00           BRK  
1D3D: 14 12        NOP  $12,X
1D3F: 19 87 00     ORA  $0087,Y
1D42: 79 00 FF     ADC  $FF00,Y
1D45: 00           BRK  
1D46: 1D 0E 04     ORA  $040E,X
1D49: 00           BRK  
1D4A: 14 12        NOP  $12,X
1D4C: 19 87 00     ORA  $0087,Y
1D4F: 79 00 FF     ADC  $FF00,Y
1D52: 00           BRK  
1D53: 1E 12 04     ASL  $0412,X
1D56: 00           BRK  
1D57: 14 12        NOP  $12,X
1D59: 19 87 00     ORA  $0087,Y
1D5C: 79 00 FF     ADC  $FF00,Y
1D5F: 00           BRK  
1D60: 02           JAM  
1D61: 06 01        ASL  $01
1D63: 07 ED        SLO  $ED
1D65: 4F 50 FE     SRE  $FE50
1D68: 00           BRK  
1D69: FE 00 FE     INC  $FE00,X
1D6C: 00           BRK  
1D6D: 98           TYA  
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
1D8F: 1C 1B 9A     NOP  $9A1B,X
1D92: 00           BRK  
1D93: 1B 9F 00     SLO  $009F,Y
1D96: 1C 1B 9E     NOP  $9E1B,X
1D99: 00           BRK  
1D9A: 1D 1B 9E     ORA  $9E1B,X
1D9D: 00           BRK  
1D9E: 1E 1B 9E     ASL  $9E1B,X
1DA1: 00           BRK  
1DA2: 1F 1B 9E     SLO  $9E1B,X
1DA5: 00           BRK  
1DA6: 20 1B 9E     JSR  $9E1B
1DA9: 00           BRK  
1DAA: 21 1B        AND  ($1B,X)
1DAC: 9E 00 22     SHX  $2200,Y
1DAF: 1B 9E 00     SLO  $009E,Y
1DB2: 23 1B        RLA  ($1B,X)
1DB4: 9E 00 24     SHX  $2400,Y
1DB7: 1B 9E 00     SLO  $009E,Y
1DBA: 1C 1B 1B     NOP  $1B1B,X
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
1DCE: 4A           LSR  A
1DCF: A8           TAY  
1DD0: 00           BRK  
1DD1: A8           TAY  
1DD2: 4A           LSR  A
1DD3: 88           DEY  
1DD4: 00           BRK  
1DD5: 0A           ASL  A
1DD6: 00           BRK  
1DD7: 01 00        ORA  ($00,X)
1DD9: 16 00        ASL  $00,X
1DDB: 05 00        ORA  $00
1DDD: 0C 00 09     NOP  $0900
1DE0: 00           BRK  
1DE1: 0E BF 03     ASL  $03BF
1DE4: 14 00        NOP  $00,X
1DE6: 08           PHP  
1DE7: 00           BRK  
1DE8: 12           JAM  
1DE9: 00           BRK  
1DEA: 0F 00 17     SLO  $1700
1DED: 87 00        SAX  $00
1DEF: A8           TAY  
1DF0: 4C D0 00     JMP  $00D0
1DF3: A8           TAY  
1DF4: 4C FF 06     JMP  $06FF
1DF7: 00           BRK  
1DF8: 0F 00 15     SLO  $1500
1DFB: 00           BRK  
1DFC: 0C FF A8     NOP  $A8FF
1DFF: 00           BRK  
1E00: 87 01        SAX  $01
1E02: 90 09        BCC  $1E0D
1E04: 8C 01 85     STY  $8501
1E07: 07 FF        SLO  $FF
1E09: A8           TAY  
1E0A: 50 00        BVC  $1E0C
1E0C: 13 10        SLO  ($10),Y
1E0E: 05 05        ORA  $05
1E10: 04 3D        NOP  $3D
1E12: 8C 30 90     STY  $9030
1E15: 00           BRK  
1E16: 34 35        NOP  $35,X
1E18: 36 37        ROL  $37,X
1E1A: FF A8 50     ISB  $50A8,X
1E1D: 00           BRK  
1E1E: 13 10        SLO  ($10),Y
1E20: 05 05        ORA  $05
1E22: 04 3D        NOP  $3D
1E24: 88           DEY  
1E25: 30 94        BMI  $1DBB
1E27: 00           BRK  
1E28: 34 35        NOP  $35,X
1E2A: 36 37        ROL  $37,X
1E2C: FF 2C 30     ISB  $302C,X
1E2F: 35 39        AND  $39,X
1E31: 3D 41 46     AND  $4641,X
1E34: 4A           LSR  A
1E35: 4E 53 57     LSR  $5753
1E38: 5B 5F 63     SRE  $635F,Y
1E3B: 67 6B        RRA  $6B
1E3D: 6F 73 77     RRA  $7773
1E40: 7B 7F 83     RRA  $837F,Y
1E43: 87 8A        SAX  $8A
1E45: 8E 92 95     STX  $9592
1E48: 99 9C A0     STA  $A09C,Y
1E4B: A3 A7        LAX  ($A7,X)
1E4D: AA           TAX  
1E4E: AD B1 B4     LDA  $B4B1
1E51: B7 BA        LAX  $BA,Y
1E53: BD C0 C3     LDA  $C3C0,X
1E56: C6 C8        DEC  $C8
1E58: CB CE        SBX  #$CE
1E5A: D0 D3        BNE  $1E2F
1E5C: D5 D8        CMP  $D8,X
1E5E: DA           NOP  
1E5F: DC DF E1     NOP  $E1DF,X
1E62: E3 E5        ISB  ($E5,X)
1E64: E7 E8        ISB  $E8
1E66: EA           NOP  
1E67: EC EE EF     CPX  $EFEE
1E6A: F1 F2        SBC  ($F2),Y
1E6C: F3 F5        ISB  ($F5),Y
1E6E: F6 F7        DEC  $F7,X
1E70: F8           SED  
1E71: F9 FA FB     SBC  $FBFA,Y
1E74: FB 00 04     ISB  $0400,Y
1E77: 06 00        ASL  $00
1E79: 03 05        SLO  ($05,X)
1E7B: 04 09        NOP  $09
1E7D: 13 11        SLO  ($11),Y
1E7F: 15 01        ORA  $01,X
1E81: 0C 09 06     NOP  $0609
1E84: 09 05        ORA  #$05
1E86: 04 FF        NOP  $FF
1E88: 14 08        NOP  $08,X
1E8A: 05 00        ORA  $00
1E8C: 17 09        SLO  $09,X
1E8E: 0E 0E 05     ASL  $050E
1E91: 12           JAM  
1E92: 00           BRK  
1E93: 09 13        ORA  #$13
1E95: FF 1D 0E     ISB  $0E1D,X
1E98: 04 1E        NOP  $1E
1E9A: 12           JAM  
1E9B: 04 1F        NOP  $1F
1E9D: 14 08        NOP  $08,X
1E9F: FF 14 08     ISB  $0814,X
1EA2: 05 00        ORA  $00
1EA4: 03 08        SLO  ($08,X)
1EA6: 01 0D        ORA  ($0D,X)
1EA8: 10 09        BPL  $1EB3
1EAA: 0F 0E 00     SLO  $000E
1EAD: 09 13        ORA  #$13
1EAF: FF 00 00     ISB  $0000,X
1EB2: 0D 01 12     ORA  $1201
1EB5: 0B 00        ANC  #$00
1EB7: FF 07 05     ISB  $0507,X
1EBA: 14 00        NOP  $00,X
1EBC: 13 05        SLO  ($05),Y
1EBE: 14 FF        NOP  $FF,X
1EC0: 83 00        SAX  ($00,X)
1EC2: 07 0F        SLO  $0F
1EC4: 00           BRK  
1EC5: 00           BRK  
1EC6: FF 9C 00     ISB  $009C,X
1EC9: 23 1B        RLA  ($1B,X)
1ECB: 00           BRK  
1ECC: 00           BRK  
1ECD: 76 4D        ROR  $4D,X
1ECF: 1C 1B 1B     NOP  $1B1B,X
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
1EE7: 1F 1B 76     SLO  $761B,X
1EEA: 4D 5D 7D     EOR  $7D5D
1EED: 81 89        STA  ($89,X)
1EEF: 81 8A        STA  ($8A,X)
1EF1: 83 00        SAX  ($00,X)
1EF3: 81 87        STA  ($87,X)
1EF5: 86 00        STX  $00
1EF7: 81 83        STA  ($83,X)
1EF9: 84 00        STY  $00
1EFB: 54 CF        NOP  $CF,X
1EFD: 03 74        SLO  ($74,X)
1EFF: 73 86        RRA  ($86),Y
1F01: 00           BRK  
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
1F18: 83 00        SAX  ($00,X)
1F1A: 55 65        EOR  $65,X
1F1C: 70 70        BVS  $1F8E
1F1E: 72           JAM  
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
1F3A: 83 00        SAX  ($00,X)
1F3C: 56 64        LSR  $64,X
1F3E: 66 75        ROR  $75
1F40: 71 62        ADC  ($62),Y
1F42: 63 85        RRA  ($85,X)
1F44: 00           BRK  
1F45: 81 86        STA  ($86,X)
1F47: 85 00        STA  $00
1F49: 81 83        STA  ($83,X)
1F4B: 85 00        STA  $00
1F4D: 81 85        STA  ($85,X)
1F4F: 85 00        STA  $00
1F51: 81 83        STA  ($83,X)
1F53: 86 00        STX  $00
1F55: 81 84        STA  ($84,X)
1F57: 89 00        NOP  #$00
1F59: 60           RTS  
1F5A: 61 62        ADC  ($62,X)
1F5C: 63 81        RRA  ($81,X)
1F5E: 83 86        SAX  ($86,X)
1F60: 00           BRK  
1F61: 81 85        STA  ($85,X)
1F63: 85 00        STA  $00
1F65: 81 84        STA  ($84,X)
1F67: 85 00        STA  $00
1F69: 81 83        STA  ($83,X)
1F6B: 86 00        STX  $00
1F6D: 81 84        STA  ($84,X)
1F6F: 8D 00 60     STA  $6000
1F72: 61 62        ADC  ($62,X)
1F74: 63 00        RRA  ($00,X)
1F76: 00           BRK  
1F77: 81 85        STA  ($85,X)
1F79: 85 00        STA  $00
1F7B: 81 83        STA  ($83,X)
1F7D: 86 00        STX  $00
1F7F: 81 84        STA  ($84,X)
1F81: 85 00        STA  $00
1F83: 81 87        STA  ($87,X)
1F85: 92           JAM  
1F86: 00           BRK  
1F87: 60           RTS  
1F88: 61 62        ADC  ($62,X)
1F8A: 63 83        RRA  ($83,X)
1F8C: 00           BRK  
1F8D: 81 83        STA  ($83,X)
1F8F: 86 00        STX  $00
1F91: 81 85        STA  ($85,X)
1F93: 86 00        STX  $00
1F95: 81 85        STA  ($85,X)
1F97: 96 00        STX  $00,Y
1F99: 60           RTS  
1F9A: 61 81        ADC  ($81,X)
1F9C: 80 63        NOP  #$63
1F9E: 85 00        STA  $00
1FA0: 81 85        STA  ($85,X)
1FA2: 86 00        STX  $00
1FA4: 81 87        STA  ($87,X)
1FA6: 9B 00 60     SHS  $6000,Y
1FA9: 61 62        ADC  ($62,X)
1FAB: 63 81        RRA  ($81,X)
1FAD: 85 87        STA  $87
1FAF: 00           BRK  
1FB0: 81 84        STA  ($84,X)
1FB2: 9F 00 60     SHA  $6000,Y
1FB5: 61 62        ADC  ($62,X)
1FB7: 63 83        RRA  ($83,X)
1FB9: 00           BRK  
1FBA: 81 85        STA  ($85,X)
1FBC: 85 00        STA  $00
1FBE: A8           TAY  
1FBF: 38           SEC  
1FC0: FF B2 00     ISB  $00B2,X
1FC3: 43 90        SRE  ($90,X)
1FC5: 40           RTI  
1FC6: 89 00        NOP  #$00
1FC8: 50 51        BVC  $201B
1FCA: 52           JAM  
1FCB: 53 8A        SRE  ($8A),Y
1FCD: 00           BRK  
1FCE: 41 83        EOR  ($83,X)
1FD0: 00           BRK  
1FD1: 4A           LSR  A
1FD2: 49 48        EOR  #$48
1FD4: 47 47        SRE  $47
1FD6: 58           CLI  
1FD7: 59 5A 8A     EOR  $8A5A,Y
1FDA: 00           BRK  
1FDB: 50 51        BVC  $202E
1FDD: 52           JAM  
1FDE: 53 8E        SRE  ($8E),Y
1FE0: 00           BRK  
1FE1: 41 00        EOR  ($00,X)
1FE3: 00           BRK  
1FE4: 4C 4B 86     JMP  $864B
1FE7: 47 5B        SRE  $5B
1FE9: 5C 85 00     NOP  $0085,X
1FEC: 50 51        BVC  $203F
1FEE: 52           JAM  
1FEF: 53 92        SRE  ($92),Y
1FF1: 00           BRK  
1FF2: 41 00        EOR  ($00,X)
1FF4: 4E 8A 47     LSR  $478A
1FF7: 5E 50 51     LSR  $5150,X
1FFA: 52           JAM  
1FFB: 53 96        SRE  ($96),Y
1FFD: 00           BRK  
1FFE: 41 00        EOR  ($00,X)
2000: 4F 8A 47     SRE  $478A
2003: 5F 9A 00     SRE  $009A,X
2006: 41 00        EOR  ($00,X)
2008: 77 8A        RRA  $8A,X
200A: 47 57        SRE  $57
200C: 9A           TXS  
200D: 00           BRK  
200E: 41 00        EOR  ($00,X)
2010: 7F 8A 47     RRA  $478A,X
2013: 6F 9A 00     RRA  $009A
2016: 41 00        EOR  ($00,X)
2018: 7E 8A 47     ROR  $478A,X
201B: 6E 60 61     ROR  $6160
201E: 62           JAM  
201F: 63 96        RRA  ($96,X)
2021: 00           BRK  
2022: 41 00        EOR  ($00,X)
2024: 00           BRK  
2025: 7C 7B 86     NOP  $867B,X
2028: 47 6B        SRE  $6B
202A: 6C 85 00     JMP  ($0085)
202D: 60           RTS  
202E: 61 62        ADC  ($62,X)
2030: 63 92        RRA  ($92,X)
2032: 00           BRK  
2033: 41 83        EOR  ($83,X)
2035: 00           BRK  
2036: 7A           NOP  
2037: 79 78 47     ADC  $4778,Y
203A: 47 68        SRE  $68
203C: 69 6A        ADC  #$6A
203E: 8A           TXA  
203F: 00           BRK  
2040: 60           RTS  
2041: 61 62        ADC  ($62,X)
2043: 63 8E        RRA  ($8E,X)
2045: 00           BRK  
2046: 44 90        NOP  $90
2048: 40           RTI  
2049: 89 00        NOP  #$00
204B: 60           RTS  
204C: 61 62        ADC  ($62,X)
204E: 63 A8        RRA  ($A8,X)
2050: 38           SEC  
2051: FF BF 03     ISB  $03BF,X
2054: CF 03 55     DCP  $5503
2057: 00           BRK  
2058: 00           BRK  
2059: CF 08 50     DCP  $5008
205C: BF 03 CF     LAX  $CF03,Y
205F: 03 55        SLO  ($55,X)
2061: 05 05        ORA  $05
2063: BF 03 CF     LAX  $CF03,Y
2066: 03 55        SLO  ($55,X)
2068: CF 05 50     DCP  $5005
206B: CF 03 55     DCP  $5503
206E: 00           BRK  
206F: 00           BRK  
2070: CF 0B 05     DCP  $050B
2073: CF 03 55     DCP  $5503
2076: 00           BRK  
2077: 00           BRK  
2078: CF 08 FF     DCP  $FF08
207B: 03 CF        SLO  ($CF,X)
207D: 07 FF        SLO  $FF
207F: 00           BRK  
2080: 00           BRK  
2081: 0F 0F CF     SLO  $CF0F
2084: 04 FF        NOP  $FF
2086: BF 06 0F     LAX  $0F06,Y
2089: 0F 3F CF     SLO  $CF3F
208C: 07 FF        SLO  $FF
208E: 00           BRK  
208F: 00           BRK  
2090: 03 03        SLO  ($03,X)
2092: 0F 0F 3F     SLO  $3F0F
2095: 3F BF 06     RLA  $06BF,X
2098: FF BF 04     ISB  $04BF,X
209B: CF 03 03     DCP  $0303
209E: CF 05 0F     DCP  $0F05
20A1: CF 05 3F     DCP  $3F05
20A4: BF 06 0F     LAX  $0F06,Y
20A7: F0 BF        BEQ  $2068
20A9: 04 0F        NOP  $0F
20AB: F0 BF        BEQ  $206C
20AD: 04 0F        NOP  $0F
20AF: F0 BF        BEQ  $2070
20B1: 04 0F        NOP  $0F
20B3: F0 BF        BEQ  $2074
20B5: 08           PHP  
20B6: 15 14        ORA  $14,X
20B8: 17 14        SLO  $14,X
20BA: 11 1D        ORA  ($1D),Y
20BC: 11 1D        ORA  ($1D),Y
20BE: 13 10        SLO  ($10),Y
20C0: 1C 13 10     NOP  $1013,X
20C3: 17 07        SLO  $07,X
20C5: 07 04        SLO  $04
20C7: 04 01        NOP  $01
20C9: 01 00        ORA  ($00,X)
20CB: 00           BRK  
20CC: CF 08 FC     DCP  $FC08
20CF: C0 CF        CPY  #$CF
20D1: 07 FF        SLO  $FF
20D3: 00           BRK  
20D4: 00           BRK  
20D5: F0 F0        BEQ  $20C7
20D7: CF 04 FF     DCP  $FF04
20DA: BF 06 F0     LAX  $F006,Y
20DD: F0 FC        BEQ  $20DB
20DF: CF 07 FF     DCP  $FF07
20E2: 00           BRK  
20E3: 00           BRK  
20E4: C0 C0        CPY  #$C0
20E6: F0 F0        BEQ  $20D8
20E8: FC FC BF     NOP  $BFFC,X
20EB: 05 FF        ORA  $FF
20ED: BF 05 CF     LAX  $CF05,Y
20F0: 03 C0        SLO  ($C0,X)
20F2: CF 05 F0     DCP  $F005
20F5: CF 05 FC     DCP  $FC05
20F8: F0 0F        BEQ  $2109
20FA: BF 08 F0     LAX  $F008,Y
20FD: 0F BF 08     SLO  $08BF
2100: F0 0F        BEQ  $2111
2102: BF 08 F0     LAX  $F008,Y
2105: 0F 4C 73     SLO  $734C
2108: CF 03 43     DCP  $4303
210B: 4C 70 55     JMP  $5570
210E: 30 0C        BMI  $211C
2110: 55 43        EOR  $43,X
2112: 4C 70 40     JMP  $4070
2115: 57 3F        SRE  $3F,X
2117: CF 05 FF     DCP  $FF05
211A: 3F 55 CF     RLA  $CF55,X
211D: 06 FF        ASL  $FF
211F: 3F 55 CF     RLA  $CF55,X
2122: 07 FF        SLO  $FF
2124: C0 CF        CPY  #$CF
2126: 04 FF        NOP  $FF
2128: F0 F0        BEQ  $211A
212A: 00           BRK  
212B: 00           BRK  
212C: F0 F0        BEQ  $211E
212E: BF 06 CF     LAX  $CF06,Y
2131: 07 FF        SLO  $FF
2133: CF 03 FC     DCP  $FC03
2136: F0 F0        BEQ  $2128
2138: C0 C0        CPY  #$C0
213A: BF 06 FF     LAX  $FF06,Y
213D: BF 03 F0     LAX  $F003,Y
2140: F0 CF        BEQ  $2111
2142: 03 C0        SLO  ($C0,X)
2144: BF 03 CF     LAX  $CF03,Y
2147: 05 FC        ORA  $FC
2149: CF 03 F0     DCP  $F003
214C: 30 0C        BMI  $215A
214E: 55 03        EOR  $03,X
2150: 0C 30 C0     NOP  $C030
2153: 57 0D        SRE  $0D,X
2155: 31 C1        AND  ($C1),Y
2157: 0D 31 C1     ORA  $C131
215A: 01 55        ORA  ($55,X)
215C: 40           RTI  
215D: 40           RTI  
215E: 55 41        EOR  $41,X
2160: 4D 71 C1     EOR  $C171
2163: 41 00        EOR  ($00,X)
2165: 00           BRK  
2166: CF 06 40     DCP  $4006
2169: 00           BRK  
216A: 00           BRK  
216B: 55 C0        EOR  $C0,X
216D: 30 0C        BMI  $217B
216F: 03 C0        SLO  ($C0,X)
2171: F0 FC        BEQ  $216F
2173: CF 03 FF     DCP  $FF03
2176: FC F3 55     NOP  $55F3,X
2179: BF 07 FF     LAX  $FF07,Y
217C: CF 08 3F     DCP  $3F08
217F: CF 07 FF     DCP  $FF07
2182: 03 CF        SLO  ($CF,X)
2184: 04 FF        NOP  $FF
2186: 0F 0F 00     SLO  $000F
2189: 00           BRK  
218A: 0F 0F BF     SLO  $BF0F
218D: 06 CF        ASL  $CF
218F: 07 FF        SLO  $FF
2191: CF 03 3F     DCP  $3F03
2194: 0F 0F 03     SLO  $030F
2197: 03 BF        SLO  ($BF,X)
2199: 05 FF        ORA  $FF
219B: BF 04 0F     LAX  $0F04,Y
219E: 0F CF 03     SLO  $03CF
21A1: 03 BF        SLO  ($BF,X)
21A3: 03 CF        SLO  ($CF,X)
21A5: 05 3F        ORA  $3F
21A7: CF 03 0F     DCP  $0F03
21AA: 0C 0C 00     NOP  $000C
21AD: 00           BRK  
21AE: F0 0F        BEQ  $21BF
21B0: BF 03 FF     LAX  $FF03,Y
21B3: BF 04 03     LAX  $0304,Y
21B6: 03 00        SLO  ($00,X)
21B8: 00           BRK  
21B9: 0C 0C 00     NOP  $000C
21BC: 00           BRK  
21BD: F0 0F        BEQ  $21CE
21BF: 00           BRK  
21C0: 00           BRK  
21C1: 0C 0C BF     NOP  $BF0C
21C4: 06 C0        ASL  $C0
21C6: C0 BF        CPY  #$BF
21C8: 06 30        ASL  $30
21CA: 30 BF        BMI  $218B
21CC: 08           PHP  
21CD: 30 30        BMI  $21FF
21CF: BF 04 03     LAX  $0304,Y
21D2: 03 BF        SLO  ($BF,X)
21D4: 04 C0        NOP  $C0
21D6: C0 BF        CPY  #$BF
21D8: 08           PHP  
21D9: FF BF 06     ISB  $06BF,X
21DC: FF BF 0A     ISB  $0ABF,X
21DF: 0C 0C 00     NOP  $000C
21E2: 00           BRK  
21E3: DD 0F A0     CMP  $A00F,X
21E6: 1F 40 1F     SLO  $1F40,X
21E9: 40           RTI  
21EA: 29 04        AND  #$04
21EC: 24 68        BIT  $68
21EE: 29 04        AND  #$04
21F0: 07 01        SLO  $01
21F2: 0D 05 00     ORA  $0005
21F5: 0F 16 05     SLO  $0516
21F8: 12           JAM  
21F9: FF 10 0C     ISB  $0C10,X
21FC: 01 19        ORA  ($19,X)
21FE: 05 12        ORA  $12
2200: FF 10 0C     ISB  $0C10,X
2203: 01 19        ORA  ($19,X)
2205: 05 12        ORA  $12
2207: 00           BRK  
2208: 7E FF 03     ROR  $03FF,X
220B: 0F 0D 10     SLO  $100D
220E: 15 14        ORA  $14,X
2210: 05 12        ORA  $12
2212: FF 06 0F     ISB  $0F06,X
2215: 15 0C        ORA  $0C,X
2217: FE 00 A8     INC  $A800,X
221A: 00           BRK  
221B: 9D 84 8B     STA  $8B84,X
221E: 00           BRK  
221F: 81 84        STA  ($84,X)
2221: 8B 00        ANE  #$00
2223: 07 12        SLO  $12
2225: 05 01        ORA  $01
2227: 14 8B        NOP  $8B,X
2229: 00           BRK  
222A: 81 84        STA  ($84,X)
222C: 8B 00        ANE  #$00
222E: 81 84        STA  ($84,X)
2230: 86 00        STX  $00
2232: 14 08        NOP  $08,X
2234: 09 13        ORA  #$13
2236: 00           BRK  
2237: 09 13        ORA  #$13
2239: 00           BRK  
223A: 14 08        NOP  $08,X
223C: 05 00        ORA  $00
223E: 1C 13 14     NOP  $1413,X
2241: 86 00        STX  $00
2243: 81 84        STA  ($84,X)
2245: 8B 00        ANE  #$00
2247: 81 84        STA  ($84,X)
2249: 88           DEY  
224A: 00           BRK  
224B: 09 0E        ORA  #$0E
224D: 00           BRK  
224E: 14 08        NOP  $08,X
2250: 05 00        ORA  $00
2252: 17 0F        SLO  $0F,X
2254: 12           JAM  
2255: 0C 04 87     NOP  $8704
2258: 00           BRK  
2259: 81 84        STA  ($84,X)
225B: 8B 00        ANE  #$00
225D: 9D 84 FE     STA  $FE84,X
2260: 00           BRK  
2261: FE 00 A1     INC  $A100,X
2264: 00           BRK  
2265: FF FE 00     ISB  $00FE,X
2268: A8           TAY  
2269: 00           BRK  
226A: FE 07 FE     INC  $FE07,X
226D: 07 FF        SLO  $FF
226F: 08           PHP  
2270: 05 09        ORA  $09
2272: 07 08        SLO  $08
2274: 14 FF        NOP  $FF,X
2276: 06 01        ASL  $01
2278: 15 0C        ORA  $0C,X
227A: 14 FF        NOP  $FF,X
227C: 02           JAM  
227D: 0F 02 19     SLO  $1902
2280: 02           JAM  
2281: 1E 02 23     ASL  $2302,X
2284: 02           JAM  
2285: 24 02        BIT  $02
2287: 25 02        AND  $02
2289: 26 02        ROL  $02
228B: 27 02        RLA  $02
228D: 28           PLP  
228E: 02           JAM  
228F: 29 02        AND  #$02
2291: 2A           ROL  A
2292: 02           JAM  
2293: 2B 02        ANC  #$02
2295: 2C 02 2D     BIT  $2D02
2298: 02           JAM  
2299: 2E 02 2F     ROL  $2F02
229C: 02           JAM  
229D: 30 02        BMI  $22A1
229F: 31 02        AND  ($02),Y
22A1: 32           JAM  
22A2: A8           TAY  
22A3: 4A           LSR  A
22A4: A8           TAY  
22A5: 00           BRK  
22A6: A8           TAY  
22A7: 4A           LSR  A
22A8: 8C 00 08     STY  $0800
22AB: 00           BRK  
22AC: 09 00        ORA  #$00
22AE: 07 00        SLO  $00
22B0: 08           PHP  
22B1: BF 03 0A     LAX  $0A03,Y
22B4: 00           BRK  
22B5: 15 00        ORA  $00,X
22B7: 0D 00 10     ORA  $1000
22BA: 8B 00        ANE  #$00
22BC: A8           TAY  
22BD: 4C D0 58     JMP  $58D0
22C0: A8           TAY  
22C1: 58           CLI  
22C2: FF A8 4F     ISB  $4FA8,X
22C5: F8           SED  
22C6: 4E A8 42     LSR  $42A8
22C9: F8           SED  
22CA: 00           BRK  
22CB: FF F8 00     ISB  $00F8,X
22CE: D0 00        BNE  $22D0
22D0: F8           SED  
22D1: 09 F8        ORA  #$F8
22D3: 09 D0        ORA  #$D0
22D5: 09 F8        ORA  #$F8
22D7: 01 FF        ORA  ($FF,X)
22D9: F8           SED  
22DA: 58           CLI  
22DB: 9C 58 73     SHY  $7358,X
22DE: 89 6E        NOP  #$6E
22E0: 72           JAM  
22E1: E1 58        SBC  ($58,X)
22E3: F8           SED  
22E4: 58           CLI  
22E5: 9C 58 70     SHY  $7058,X
22E8: 89 00        NOP  #$00
22EA: 6F E1 58     RRA  $58E1
22ED: F8           SED  
22EE: 58           CLI  
22EF: 9C 58 70     SHY  $7058,X
22F2: 89 00        NOP  #$00
22F4: 6F E1 58     RRA  $58E1
22F7: 69 00        ADC  #$00
22F9: 00           BRK  
22FA: 52           JAM  
22FB: 94 01        STY  $01,X
22FD: 8C 80 69     STY  $6980
2300: 02           JAM  
2301: 01 54        ORA  ($54,X)
2303: 94 01        STY  $01,X
2305: 90 81        BCC  $2288
2307: 69 0C        ADC  #$0C
2309: 06 54        ASL  $54
230B: 94 01        STY  $01,X
230D: 91 86        STA  ($86),Y
230F: 00           BRK  
2310: 58           CLI  
2311: A7 58        LAX  $58
2313: A7 58        LAX  $58
2315: A7 58        LAX  $58
2317: A7 58        LAX  $58
2319: A7 58        LAX  $58
231B: A7 58        LAX  $58
231D: A7 58        LAX  $58
231F: A7 58        LAX  $58
2321: A7 58        LAX  $58
2323: A7 58        LAX  $58
2325: A7 58        LAX  $58
2327: A7 58        LAX  $58
2329: A7 5A        LAX  $5A
232B: FF 58 87     ISB  $8758,X
232E: 58           CLI  
232F: 6C 58 A7     JMP  ($A758)
2332: 58           CLI  
2333: A7 58        LAX  $58
2335: A7 58        LAX  $58
2337: A7 58        LAX  $58
2339: A7 58        LAX  $58
233B: A7 58        LAX  $58
233D: A7 58        LAX  $58
233F: A7 58        LAX  $58
2341: A7 58        LAX  $58
2343: A7 58        LAX  $58
2345: A7 58        LAX  $58
2347: A7 58        LAX  $58
2349: A7 58        LAX  $58
234B: A7 58        LAX  $58
234D: A7 58        LAX  $58
234F: A7 58        LAX  $58
2351: A7 58        LAX  $58
2353: A7 58        LAX  $58
2355: A7 58        LAX  $58
2357: A7 58        LAX  $58
2359: A7 58        LAX  $58
235B: A7 58        LAX  $58
235D: A7 58        LAX  $58
235F: A7 58        LAX  $58
2361: A7 58        LAX  $58
2363: A7 58        LAX  $58
2365: A7 58        LAX  $58
2367: A7 58        LAX  $58
2369: A7 58        LAX  $58
236B: FF 58 A7     ISB  $A758,X
236E: 58           CLI  
236F: A7 00        LAX  $00
2371: FF 00 FF     ISB  $FF00,X
2374: 00           BRK  
2375: FF 00 FF     ISB  $FF00,X
2378: 00           BRK  
2379: FF 00 FF     ISB  $FF00,X
237C: 00           BRK  
237D: FF 00 FF     ISB  $FF00,X
2380: A5 FF        LDA  $FF
2382: 00           BRK  
2383: FF 00 FF     ISB  $FF00,X
2386: 00           BRK  
2387: FF 00 F9     ISB  $F900,X
238A: 00           BRK  
238B: FF 00 FF     ISB  $FF00,X
238E: 00           BRK  
238F: FF 00 FF     ISB  $FF00,X
2392: 00           BRK  
2393: FF 00 FF     ISB  $FF00,X
2396: 00           BRK  
2397: FF 00 FF     ISB  $FF00,X
239A: 00           BRK  
239B: FF 00 FF     ISB  $FF00,X
239E: 00           BRK  
239F: FF 00 FF     ISB  $FF00,X
23A2: 00           BRK  
23A3: FF 00 FF     ISB  $FF00,X
23A6: 00           BRK  
23A7: FF 00 FF     ISB  $FF00,X
23AA: 00           BRK  
23AB: BB D9 FF     LAS  $FFD9,Y
23AE: 58           CLI  
23AF: FF 00 FF     ISB  $FF00,X
23B2: 00           BRK  
23B3: FF 00 FF     ISB  $FF00,X
23B6: 00           BRK  
23B7: FF 00 FF     ISB  $FF00,X
23BA: 00           BRK  
23BB: FF 00 FF     ISB  $FF00,X
23BE: 00           BRK  
23BF: FF 00 FF     ISB  $FF00,X
23C2: 00           BRK  
23C3: FF 00 FF     ISB  $FF00,X
23C6: 00           BRK  
23C7: FF 00 FF     ISB  $FF00,X
23CA: 00           BRK  
23CB: FF 00 FF     ISB  $FF00,X
23CE: 00           BRK  
23CF: FF 00 FF     ISB  $FF00,X
23D2: 00           BRK  
23D3: FF 00 FF     ISB  $FF00,X
23D6: 00           BRK  
23D7: FF 00 FF     ISB  $FF00,X
23DA: 00           BRK  
23DB: FF 00 FF     ISB  $FF00,X
23DE: 00           BRK  
23DF: FF 00 FF     ISB  $FF00,X
23E2: 00           BRK  
23E3: FF 00 FF     ISB  $FF00,X
23E6: 00           BRK  
23E7: FF 00 FF     ISB  $FF00,X
23EA: 00           BRK  
23EB: FF CF 04     ISB  $04CF,X
23EE: 58           CLI  
23EF: 48           PHA  
23F0: A7 58        LAX  $58
23F2: A7 58        LAX  $58
23F4: A7 58        LAX  $58
23F6: A7 58        LAX  $58
23F8: A7 58        LAX  $58
23FA: A7 58        LAX  $58
23FC: A7 58        LAX  $58
23FE: FF 58 A7     ISB  $A758,X
2401: 58           CLI  
2402: A7 58        LAX  $58
2404: A7 58        LAX  $58
2406: A7 58        LAX  $58
2408: A7 58        LAX  $58
240A: FF 58 A7     ISB  $A758,X
240D: 58           CLI  
240E: A7 58        LAX  $58
2410: A7 58        LAX  $58
2412: A7 58        LAX  $58
2414: A7 58        LAX  $58
2416: A7 58        LAX  $58
2418: A7 58        LAX  $58
241A: A7 58        LAX  $58
241C: A7 58        LAX  $58
241E: A7 58        LAX  $58
2420: A7 58        LAX  $58
2422: A7 58        LAX  $58
2424: A7 58        LAX  $58
2426: A7 58        LAX  $58
2428: A7 DB        LAX  $DB
242A: FF 50 87     ISB  $8750,X
242D: 58           CLI  
242E: 6C 58 A7     JMP  ($A758)
2431: 58           CLI  
2432: A7 58        LAX  $58
2434: A7 58        LAX  $58
2436: A7 58        LAX  $58
2438: A7 58        LAX  $58
243A: A7 58        LAX  $58
243C: A7 58        LAX  $58
243E: A7 58        LAX  $58
2440: A7 58        LAX  $58
2442: A7 58        LAX  $58
2444: A7 58        LAX  $58
2446: A7 58        LAX  $58
2448: A7 58        LAX  $58
244A: A7 58        LAX  $58
244C: A7 58        LAX  $58
244E: A7 58        LAX  $58
2450: A7 58        LAX  $58
2452: A7 58        LAX  $58
2454: A7 58        LAX  $58
2456: A7 58        LAX  $58
2458: A7 58        LAX  $58
245A: A7 58        LAX  $58
245C: A7 58        LAX  $58
245E: A7 58        LAX  $58
2460: A7 58        LAX  $58
2462: A7 58        LAX  $58
2464: A7 58        LAX  $58
2466: A7 58        LAX  $58
2468: A7 58        LAX  $58
246A: FF 50 A7     ISB  $A750,X
246D: 58           CLI  
246E: A7 00        LAX  $00
2470: FF 00 FF     ISB  $FF00,X
2473: 00           BRK  
2474: FF 00 FF     ISB  $FF00,X
2477: 00           BRK  
2478: FF 00 FF     ISB  $FF00,X
247B: 00           BRK  
247C: FF 00 F7     ISB  $F700,X
247F: A5 FF        LDA  $FF
2481: 00           BRK  
2482: FF 00 FF     ISB  $FF00,X
2485: 00           BRK  
2486: FF 00 FD     ISB  $FD00,X
2489: 00           BRK  
248A: F7 00        ISB  $00,X
248C: FF 00 FF     ISB  $FF00,X
248F: 00           BRK  
2490: FF 00 FF     ISB  $FF00,X
2493: 00           BRK  
2494: FF 00 FF     ISB  $FF00,X
2497: 00           BRK  
2498: FF 00 FF     ISB  $FF00,X
249B: 00           BRK  
249C: FF 00 FF     ISB  $FF00,X
249F: 00           BRK  
24A0: FF 00 FF     ISB  $FF00,X
24A3: 00           BRK  
24A4: FF 00 FF     ISB  $FF00,X
24A7: 00           BRK  
24A8: FF 00 FB     ISB  $FB00,X
24AB: D9 FF 58     CMP  $58FF,Y
24AE: F7 00        ISB  $00,X
24B0: FF 00 FF     ISB  $FF00,X
24B3: 00           BRK  
24B4: FF 00 FF     ISB  $FF00,X
24B7: 00           BRK  
24B8: FF 00 FF     ISB  $FF00,X
24BB: 00           BRK  
24BC: FF 00 FF     ISB  $FF00,X
24BF: 00           BRK  
24C0: FF 00 FF     ISB  $FF00,X
24C3: 00           BRK  
24C4: FF 00 FF     ISB  $FF00,X
24C7: 00           BRK  
24C8: FF 00 FF     ISB  $FF00,X
24CB: 00           BRK  
24CC: FF 00 FF     ISB  $FF00,X
24CF: 00           BRK  
24D0: FF 00 FF     ISB  $FF00,X
24D3: 00           BRK  
24D4: FF 00 FF     ISB  $FF00,X
24D7: 00           BRK  
24D8: FF 00 FF     ISB  $FF00,X
24DB: 00           BRK  
24DC: FF 00 FF     ISB  $FF00,X
24DF: 00           BRK  
24E0: FF 00 FF     ISB  $FF00,X
24E3: 00           BRK  
24E4: FF 00 FF     ISB  $FF00,X
24E7: 00           BRK  
24E8: FF 00 FF     ISB  $FF00,X
24EB: CF 05 58     DCP  $5805
24EE: A7 58        LAX  $58
24F0: A7 58        LAX  $58
24F2: A7 58        LAX  $58
24F4: A7 58        LAX  $58
24F6: A7 58        LAX  $58
24F8: A7 58        LAX  $58
24FA: A7 58        LAX  $58
24FC: FF 58 A7     ISB  $A758,X
24FF: 58           CLI  
2500: A7 58        LAX  $58
2502: A7 58        LAX  $58
2504: A7 58        LAX  $58
2506: A7 58        LAX  $58
2508: FF 58 A7     ISB  $A758,X
250B: 58           CLI  
250C: A7 58        LAX  $58
250E: A7 58        LAX  $58
2510: A7 58        LAX  $58
2512: A7 58        LAX  $58
2514: A7 58        LAX  $58
2516: A7 58        LAX  $58
2518: A7 58        LAX  $58
251A: A7 58        LAX  $58
251C: A7 58        LAX  $58
251E: A7 58        LAX  $58
2520: A7 58        LAX  $58
2522: A7 58        LAX  $58
2524: A7 58        LAX  $58
2526: A7 DF        LAX  $DF
2528: FF 58 87     ISB  $8758,X
252B: 58           CLI  
252C: 6C 58 A7     JMP  ($A758)
252F: 58           CLI  
2530: A7 58        LAX  $58
2532: A7 58        LAX  $58
2534: A7 58        LAX  $58
2536: A7 58        LAX  $58
2538: A7 58        LAX  $58
253A: A7 58        LAX  $58
253C: A7 58        LAX  $58
253E: A7 58        LAX  $58
2540: A7 58        LAX  $58
2542: A7 58        LAX  $58
2544: A7 58        LAX  $58
2546: A7 58        LAX  $58
2548: A7 58        LAX  $58
254A: A7 58        LAX  $58
254C: A7 58        LAX  $58
254E: A7 58        LAX  $58
2550: A7 58        LAX  $58
2552: A7 58        LAX  $58
2554: A7 58        LAX  $58
2556: A7 58        LAX  $58
2558: A7 58        LAX  $58
255A: A7 58        LAX  $58
255C: A7 58        LAX  $58
255E: A7 58        LAX  $58
2560: A7 58        LAX  $58
2562: A7 58        LAX  $58
2564: A7 58        LAX  $58
2566: A7 58        LAX  $58
2568: FF 58 A7     ISB  $A758,X
256B: 58           CLI  
256C: A7 10        LAX  $10
256E: FF 00 FF     ISB  $FF00,X
2571: 00           BRK  
2572: FF 00 FF     ISB  $FF00,X
2575: 00           BRK  
2576: FF 00 FF     ISB  $FF00,X
2579: 00           BRK  
257A: FF 00 FF     ISB  $FF00,X
257D: A5 FF        LDA  $FF
257F: 00           BRK  
2580: FF 00 FF     ISB  $FF00,X
2583: 00           BRK  
2584: FF 00 FD     ISB  $FD00,X
2587: 00           BRK  
2588: FF 00 FF     ISB  $FF00,X
258B: 00           BRK  
258C: FF 00 FF     ISB  $FF00,X
258F: 00           BRK  
2590: FF 00 FF     ISB  $FF00,X
2593: 00           BRK  
2594: FF 00 FF     ISB  $FF00,X
2597: 00           BRK  
2598: FF 00 FF     ISB  $FF00,X
259B: 00           BRK  
259C: FF 00 FF     ISB  $FF00,X
259F: 00           BRK  
25A0: FF 00 FF     ISB  $FF00,X
25A3: 00           BRK  
25A4: FF 00 FF     ISB  $FF00,X
25A7: 00           BRK  
25A8: BB D9 FF     LAS  $FFD9,Y
25AB: 58           CLI  
25AC: FF 00 FF     ISB  $FF00,X
25AF: 00           BRK  
25B0: FF 00 FF     ISB  $FF00,X
25B3: 00           BRK  
25B4: FF 00 FF     ISB  $FF00,X
25B7: 00           BRK  
25B8: FF 00 FF     ISB  $FF00,X
25BB: 00           BRK  
25BC: FF 00 FF     ISB  $FF00,X
25BF: 00           BRK  
25C0: FF 00 FF     ISB  $FF00,X
25C3: 00           BRK  
25C4: FF 00 FF     ISB  $FF00,X
25C7: 00           BRK  
25C8: FF 00 FF     ISB  $FF00,X
25CB: 00           BRK  
25CC: FF 00 FF     ISB  $FF00,X
25CF: 00           BRK  
25D0: FF 00 FF     ISB  $FF00,X
25D3: 00           BRK  
25D4: FF 00 FF     ISB  $FF00,X
25D7: 00           BRK  
25D8: FF 00 FF     ISB  $FF00,X
25DB: 00           BRK  
25DC: FF 00 FF     ISB  $FF00,X
25DF: 00           BRK  
25E0: FF 00 FF     ISB  $FF00,X
25E3: 00           BRK  
25E4: FF 00 FF     ISB  $FF00,X
25E7: 00           BRK  
25E8: FF CF 05     ISB  $05CF,X
25EB: 58           CLI  
25EC: A7 58        LAX  $58
25EE: A7 58        LAX  $58
25F0: A7 58        LAX  $58
25F2: A7 58        LAX  $58
25F4: A7 58        LAX  $58
25F6: A7 58        LAX  $58
25F8: A7 58        LAX  $58
25FA: FF 58 A7     ISB  $A758,X
25FD: 58           CLI  
25FE: A7 58        LAX  $58
2600: A7 58        LAX  $58
2602: A7 58        LAX  $58
2604: A7 58        LAX  $58
2606: FF 58 A7     ISB  $A758,X
2609: 58           CLI  
260A: A7 58        LAX  $58
260C: A7 58        LAX  $58
260E: A7 58        LAX  $58
2610: A7 58        LAX  $58
2612: A7 58        LAX  $58
2614: A7 58        LAX  $58
2616: A7 58        LAX  $58
2618: A7 58        LAX  $58
261A: A7 58        LAX  $58
261C: A7 58        LAX  $58
261E: A7 58        LAX  $58
2620: A7 58        LAX  $58
2622: A7 58        LAX  $58
2624: A7 5E        LAX  $5E
2626: FF 50 87     ISB  $8750,X
2629: 58           CLI  
262A: 6C 58 A7     JMP  ($A758)
262D: 58           CLI  
262E: A7 58        LAX  $58
2630: A7 58        LAX  $58
2632: A7 58        LAX  $58
2634: A7 58        LAX  $58
2636: A7 58        LAX  $58
2638: A7 58        LAX  $58
263A: A7 58        LAX  $58
263C: A7 58        LAX  $58
263E: A7 58        LAX  $58
2640: A7 58        LAX  $58
2642: A7 58        LAX  $58
2644: A7 58        LAX  $58
2646: A7 58        LAX  $58
2648: A7 58        LAX  $58
264A: A7 58        LAX  $58
264C: A7 58        LAX  $58
264E: A7 58        LAX  $58
2650: A7 58        LAX  $58
2652: A7 58        LAX  $58
2654: A7 58        LAX  $58
2656: A7 58        LAX  $58
2658: A7 58        LAX  $58
265A: A7 58        LAX  $58
265C: A7 58        LAX  $58
265E: A7 58        LAX  $58
2660: A7 58        LAX  $58
2662: A7 58        LAX  $58
2664: A7 58        LAX  $58
2666: FF 50 A7     ISB  $A750,X
2669: 58           CLI  
266A: A7 00        LAX  $00
266C: FF 00 FF     ISB  $FF00,X
266F: 00           BRK  
2670: FF 00 FF     ISB  $FF00,X
2673: 00           BRK  
2674: FF 00 FF     ISB  $FF00,X
2677: 00           BRK  
2678: FF 00 FF     ISB  $FF00,X
267B: A5 FF        LDA  $FF
267D: 00           BRK  
267E: FF 00 FF     ISB  $FF00,X
2681: 00           BRK  
2682: FF 00 FD     ISB  $FD00,X
2685: 00           BRK  
2686: FF 00 FF     ISB  $FF00,X
2689: 00           BRK  
268A: FF 00 FF     ISB  $FF00,X
268D: 00           BRK  
268E: FF 00 FF     ISB  $FF00,X
2691: 00           BRK  
2692: FF 00 FF     ISB  $FF00,X
2695: 00           BRK  
2696: FF 00 FF     ISB  $FF00,X
2699: 00           BRK  
269A: FF 00 FF     ISB  $FF00,X
269D: 00           BRK  
269E: FF 00 FF     ISB  $FF00,X
26A1: 00           BRK  
26A2: FF 00 FF     ISB  $FF00,X
26A5: 00           BRK  
26A6: FB D9 FF     ISB  $FFD9,Y
26A9: 58           CLI  
26AA: FF 00 FF     ISB  $FF00,X
26AD: 00           BRK  
26AE: FF 00 FF     ISB  $FF00,X
26B1: 00           BRK  
26B2: FF 00 FF     ISB  $FF00,X
26B5: 00           BRK  
26B6: FF 00 FF     ISB  $FF00,X
26B9: 00           BRK  
26BA: FF 00 FF     ISB  $FF00,X
26BD: 00           BRK  
26BE: FF 00 FF     ISB  $FF00,X
26C1: 00           BRK  
26C2: FF 00 FF     ISB  $FF00,X
26C5: 00           BRK  
26C6: FF 00 FF     ISB  $FF00,X
26C9: 00           BRK  
26CA: FF 00 FF     ISB  $FF00,X
26CD: 00           BRK  
26CE: FF 00 FF     ISB  $FF00,X
26D1: 00           BRK  
26D2: FF 00 FF     ISB  $FF00,X
26D5: 00           BRK  
26D6: FF 00 FF     ISB  $FF00,X
26D9: 00           BRK  
26DA: FF 00 FF     ISB  $FF00,X
26DD: 00           BRK  
26DE: FF 00 FF     ISB  $FF00,X
26E1: 00           BRK  
26E2: FF 00 FF     ISB  $FF00,X
26E5: 00           BRK  
26E6: FF CF 05     ISB  $05CF,X
26E9: 58           CLI  
26EA: A7 58        LAX  $58
26EC: A7 58        LAX  $58
26EE: A7 58        LAX  $58
26F0: A7 58        LAX  $58
26F2: A7 58        LAX  $58
26F4: A7 58        LAX  $58
26F6: A7 58        LAX  $58
26F8: FF 58 A7     ISB  $A758,X
26FB: 58           CLI  
26FC: A7 58        LAX  $58
26FE: A7 58        LAX  $58
2700: A7 58        LAX  $58
2702: A7 58        LAX  $58
2704: FF 58 A7     ISB  $A758,X
2707: 58           CLI  
2708: A7 58        LAX  $58
270A: A7 58        LAX  $58
270C: A7 58        LAX  $58
270E: A7 58        LAX  $58
2710: A7 58        LAX  $58
2712: A7 58        LAX  $58
2714: A7 58        LAX  $58
2716: A7 58        LAX  $58
2718: A7 58        LAX  $58
271A: A7 58        LAX  $58
271C: A7 58        LAX  $58
271E: A7 58        LAX  $58
2720: A7 58        LAX  $58
2722: A7 5B        LAX  $5B
2724: FF 58 87     ISB  $8758,X
2727: 58           CLI  
2728: 6C 58 A7     JMP  ($A758)
272B: 58           CLI  
272C: A7 58        LAX  $58
272E: A7 58        LAX  $58
2730: A7 58        LAX  $58
2732: A7 58        LAX  $58
2734: A7 58        LAX  $58
2736: A7 58        LAX  $58
2738: A7 58        LAX  $58
273A: A7 58        LAX  $58
273C: A7 58        LAX  $58
273E: A7 58        LAX  $58
2740: A7 58        LAX  $58
2742: A7 58        LAX  $58
2744: A7 58        LAX  $58
2746: A7 58        LAX  $58
2748: A7 58        LAX  $58
274A: A7 58        LAX  $58
274C: A7 58        LAX  $58
274E: A7 58        LAX  $58
2750: A7 58        LAX  $58
2752: A7 58        LAX  $58
2754: A7 58        LAX  $58
2756: A7 58        LAX  $58
2758: A7 58        LAX  $58
275A: A7 58        LAX  $58
275C: A7 58        LAX  $58
275E: A7 58        LAX  $58
2760: A7 58        LAX  $58
2762: A7 58        LAX  $58
2764: FF 58 A7     ISB  $A758,X
2767: 58           CLI  
2768: A7 10        LAX  $10
276A: FF 00 FF     ISB  $FF00,X
276D: 00           BRK  
276E: FF 00 FF     ISB  $FF00,X
2771: 00           BRK  
2772: FF 00 FF     ISB  $FF00,X
2775: 00           BRK  
2776: FF 00 FF     ISB  $FF00,X
2779: A5 FF        LDA  $FF
277B: 00           BRK  
277C: FF 00 FF     ISB  $FF00,X
277F: 00           BRK  
2780: FF 00 FD     ISB  $FD00,X
2783: 00           BRK  
2784: FF 00 FF     ISB  $FF00,X
2787: 00           BRK  
2788: FF 00 FF     ISB  $FF00,X
278B: 00           BRK  
278C: FF 00 FF     ISB  $FF00,X
278F: 00           BRK  
2790: FF 00 FF     ISB  $FF00,X
2793: 00           BRK  
2794: FF 00 FF     ISB  $FF00,X
2797: 00           BRK  
2798: FF 00 FF     ISB  $FF00,X
279B: 00           BRK  
279C: FF 00 FF     ISB  $FF00,X
279F: 00           BRK  
27A0: FF 00 FF     ISB  $FF00,X
27A3: 00           BRK  
27A4: BB D9 FF     LAS  $FFD9,Y
27A7: 58           CLI  
27A8: FF 00 FF     ISB  $FF00,X
27AB: 00           BRK  
27AC: FF 00 FF     ISB  $FF00,X
27AF: 00           BRK  
27B0: FF 00 FF     ISB  $FF00,X
27B3: 00           BRK  
27B4: FF 00 FF     ISB  $FF00,X
27B7: 00           BRK  
27B8: FF 00 FF     ISB  $FF00,X
27BB: 00           BRK  
27BC: FF 00 FF     ISB  $FF00,X
27BF: 00           BRK  
27C0: FF 00 FF     ISB  $FF00,X
27C3: 00           BRK  
27C4: FF 00 FF     ISB  $FF00,X
27C7: 00           BRK  
27C8: FF 00 FF     ISB  $FF00,X
27CB: 00           BRK  
27CC: FF 00 FF     ISB  $FF00,X
27CF: 00           BRK  
27D0: FF 00 FF     ISB  $FF00,X
27D3: 00           BRK  
27D4: FF 00 FF     ISB  $FF00,X
27D7: 00           BRK  
27D8: FF 00 FF     ISB  $FF00,X
27DB: 00           BRK  
27DC: FF 00 FF     ISB  $FF00,X
27DF: 00           BRK  
27E0: FF 00 FF     ISB  $FF00,X
27E3: 00           BRK  
27E4: FF CF 05     ISB  $05CF,X
27E7: 58           CLI  
27E8: A7 58        LAX  $58
27EA: A7 58        LAX  $58
27EC: A7 58        LAX  $58
27EE: A7 58        LAX  $58
27F0: A7 58        LAX  $58
27F2: A7 58        LAX  $58
27F4: A7 58        LAX  $58
27F6: FF 58 A7     ISB  $A758,X
27F9: 58           CLI  
27FA: A7 58        LAX  $58
27FC: A7 58        LAX  $58
27FE: A7 58        LAX  $58
2800: A7 58        LAX  $58
2802: FF 58 A7     ISB  $A758,X
2805: 58           CLI  
2806: A7 58        LAX  $58
2808: A7 58        LAX  $58
280A: A7 58        LAX  $58
280C: A7 58        LAX  $58
280E: A7 58        LAX  $58
2810: A7 58        LAX  $58
2812: A7 58        LAX  $58
2814: A7 58        LAX  $58
2816: A7 58        LAX  $58
2818: A7 58        LAX  $58
281A: A7 58        LAX  $58
281C: A7 58        LAX  $58
281E: A7 58        LAX  $58
2820: A7 DB        LAX  $DB
2822: FF 50 87     ISB  $8750,X
2825: 58           CLI  
2826: 6C 58 A7     JMP  ($A758)
2829: 58           CLI  
282A: A7 58        LAX  $58
282C: A7 58        LAX  $58
282E: A7 58        LAX  $58
2830: A7 58        LAX  $58
2832: A7 58        LAX  $58
2834: A7 58        LAX  $58
2836: A7 58        LAX  $58
2838: A7 58        LAX  $58
283A: A7 58        LAX  $58
283C: A7 58        LAX  $58
283E: A7 58        LAX  $58
2840: A7 58        LAX  $58
2842: A7 58        LAX  $58
2844: A7 58        LAX  $58
2846: A7 58        LAX  $58
2848: A7 58        LAX  $58
284A: A7 58        LAX  $58
284C: A7 58        LAX  $58
284E: A7 58        LAX  $58
2850: A7 58        LAX  $58
2852: A7 58        LAX  $58
2854: A7 58        LAX  $58
2856: A7 58        LAX  $58
2858: A7 58        LAX  $58
285A: A7 58        LAX  $58
285C: A7 58        LAX  $58
285E: A7 58        LAX  $58
2860: A7 58        LAX  $58
2862: FF 50 A7     ISB  $A750,X
2865: 58           CLI  
2866: A7 00        LAX  $00
2868: FF 00 FF     ISB  $FF00,X
286B: 00           BRK  
286C: FF 00 FF     ISB  $FF00,X
286F: 00           BRK  
2870: FF 00 FF     ISB  $FF00,X
2873: 00           BRK  
2874: FF 00 FF     ISB  $FF00,X
2877: A5 FF        LDA  $FF
2879: 00           BRK  
287A: FF 00 FF     ISB  $FF00,X
287D: 00           BRK  
287E: FF 00 FD     ISB  $FD00,X
2881: 00           BRK  
2882: FF 00 FF     ISB  $FF00,X
2885: 00           BRK  
2886: FF 00 FF     ISB  $FF00,X
2889: 00           BRK  
288A: FF 00 FF     ISB  $FF00,X
288D: 00           BRK  
288E: FF 00 FF     ISB  $FF00,X
2891: 00           BRK  
2892: FF 00 FF     ISB  $FF00,X
2895: 00           BRK  
2896: FF 00 FF     ISB  $FF00,X
2899: 00           BRK  
289A: FF 00 FF     ISB  $FF00,X
289D: 00           BRK  
289E: FF 00 FF     ISB  $FF00,X
28A1: 00           BRK  
28A2: FB D9 FF     ISB  $FFD9,Y
28A5: 58           CLI  
28A6: FF 00 FF     ISB  $FF00,X
28A9: 00           BRK  
28AA: FF 00 FF     ISB  $FF00,X
28AD: 00           BRK  
28AE: FF 00 FF     ISB  $FF00,X
28B1: 00           BRK  
28B2: FF 00 FF     ISB  $FF00,X
28B5: 00           BRK  
28B6: FF 00 FF     ISB  $FF00,X
28B9: 00           BRK  
28BA: FF 00 FF     ISB  $FF00,X
28BD: 00           BRK  
28BE: FF 00 FF     ISB  $FF00,X
28C1: 00           BRK  
28C2: FF 00 FF     ISB  $FF00,X
28C5: 00           BRK  
28C6: FF 00 FF     ISB  $FF00,X
28C9: 00           BRK  
28CA: FF 00 FF     ISB  $FF00,X
28CD: 00           BRK  
28CE: FF 00 FF     ISB  $FF00,X
28D1: 00           BRK  
28D2: FF 00 FF     ISB  $FF00,X
28D5: 00           BRK  
28D6: FF 00 FF     ISB  $FF00,X
28D9: 00           BRK  
28DA: FF 00 FF     ISB  $FF00,X
28DD: 00           BRK  
28DE: FF 00 FF     ISB  $FF00,X
28E1: 00           BRK  
28E2: FF CF 05     ISB  $05CF,X
28E5: 58           CLI  
28E6: A7 58        LAX  $58
28E8: A7 58        LAX  $58
28EA: A7 58        LAX  $58
28EC: A7 58        LAX  $58
28EE: A7 58        LAX  $58
28F0: A7 58        LAX  $58
28F2: A7 58        LAX  $58
28F4: FF 58 A7     ISB  $A758,X
28F7: 58           CLI  
28F8: A7 58        LAX  $58
28FA: A7 58        LAX  $58
28FC: A7 58        LAX  $58
28FE: A7 58        LAX  $58
2900: FF 58 A7     ISB  $A758,X
2903: 58           CLI  
2904: A7 58        LAX  $58
2906: A7 58        LAX  $58
2908: A7 58        LAX  $58
290A: A7 58        LAX  $58
290C: A7 58        LAX  $58
290E: A7 58        LAX  $58
2910: A7 58        LAX  $58
2912: A7 58        LAX  $58
2914: A7 58        LAX  $58
2916: A7 58        LAX  $58
2918: A7 58        LAX  $58
291A: A7 58        LAX  $58
291C: A7 58        LAX  $58
291E: A7 D9        LAX  $D9
2920: FF 58 87     ISB  $8758,X
2923: 58           CLI  
2924: 6C 58 A7     JMP  ($A758)
2927: 58           CLI  
2928: A7 58        LAX  $58
292A: A7 58        LAX  $58
292C: A7 58        LAX  $58
292E: A7 58        LAX  $58
2930: A7 58        LAX  $58
2932: A7 58        LAX  $58
2934: A7 58        LAX  $58
2936: A7 58        LAX  $58
2938: A7 58        LAX  $58
293A: A7 58        LAX  $58
293C: A7 58        LAX  $58
293E: A7 58        LAX  $58
2940: A7 58        LAX  $58
2942: A7 58        LAX  $58
2944: A7 58        LAX  $58
2946: A7 58        LAX  $58
2948: A7 58        LAX  $58
294A: A7 58        LAX  $58
294C: A7 58        LAX  $58
294E: A7 58        LAX  $58
2950: A7 58        LAX  $58
2952: A7 58        LAX  $58
2954: A7 58        LAX  $58
2956: A7 58        LAX  $58
2958: A7 58        LAX  $58
295A: A7 58        LAX  $58
295C: A7 58        LAX  $58
295E: A7 58        LAX  $58
2960: FF 58 A7     ISB  $A758,X
2963: 58           CLI  
2964: A7 00        LAX  $00
2966: FF 00 FF     ISB  $FF00,X
2969: 00           BRK  
296A: FF 00 FF     ISB  $FF00,X
296D: 00           BRK  
296E: FF 00 FF     ISB  $FF00,X
2971: 00           BRK  
2972: FF 00 FF     ISB  $FF00,X
2975: A5 FF        LDA  $FF
2977: 00           BRK  
2978: FF 00 FF     ISB  $FF00,X
297B: 00           BRK  
297C: FF 00 FD     ISB  $FD00,X
297F: 00           BRK  
2980: FF 00 FF     ISB  $FF00,X
2983: 00           BRK  
2984: FF 00 FF     ISB  $FF00,X
2987: 00           BRK  
2988: FF 00 FF     ISB  $FF00,X
298B: 00           BRK  
298C: FF 00 FF     ISB  $FF00,X
298F: 00           BRK  
2990: FF 00 FF     ISB  $FF00,X
2993: 00           BRK  
2994: FF 00 FF     ISB  $FF00,X
2997: 00           BRK  
2998: FF 00 FF     ISB  $FF00,X
299B: 00           BRK  
299C: FF 00 FF     ISB  $FF00,X
299F: 00           BRK  
29A0: FB D9 FF     ISB  $FFD9,Y
29A3: 58           CLI  
29A4: FF 00 FF     ISB  $FF00,X
29A7: 00           BRK  
29A8: FF 00 FF     ISB  $FF00,X
29AB: 00           BRK  
29AC: FF 00 FF     ISB  $FF00,X
29AF: 00           BRK  
29B0: FF 00 FF     ISB  $FF00,X
29B3: 00           BRK  
29B4: FF 00 FF     ISB  $FF00,X
29B7: 00           BRK  
29B8: FF 00 FF     ISB  $FF00,X
29BB: 00           BRK  
29BC: FF 00 FF     ISB  $FF00,X
29BF: 00           BRK  
29C0: FF 00 FF     ISB  $FF00,X
29C3: 00           BRK  
29C4: FF 00 FF     ISB  $FF00,X
29C7: 00           BRK  
29C8: FF 00 FF     ISB  $FF00,X
29CB: 00           BRK  
29CC: FF 00 FF     ISB  $FF00,X
29CF: 00           BRK  
29D0: FF 00 FF     ISB  $FF00,X
29D3: 00           BRK  
29D4: FF 00 FF     ISB  $FF00,X
29D7: 00           BRK  
29D8: FF 00 FF     ISB  $FF00,X
29DB: 00           BRK  
29DC: FF 00 FF     ISB  $FF00,X
29DF: 00           BRK  
29E0: FF CF 05     ISB  $05CF,X
29E3: 58           CLI  
29E4: A7 58        LAX  $58
29E6: A7 58        LAX  $58
29E8: A7 58        LAX  $58
29EA: A7 58        LAX  $58
29EC: A7 58        LAX  $58
29EE: A7 58        LAX  $58
29F0: A7 58        LAX  $58
29F2: FF 58 A7     ISB  $A758,X
29F5: 58           CLI  
29F6: A7 58        LAX  $58
29F8: A7 58        LAX  $58
29FA: A7 58        LAX  $58
29FC: A7 58        LAX  $58
29FE: FF 58 A7     ISB  $A758,X
2A01: 58           CLI  
2A02: A7 58        LAX  $58
2A04: A7 58        LAX  $58
2A06: A7 58        LAX  $58
2A08: A7 58        LAX  $58
2A0A: A7 58        LAX  $58
2A0C: A7 58        LAX  $58
2A0E: A7 58        LAX  $58
2A10: A7 58        LAX  $58
2A12: A7 58        LAX  $58
2A14: A7 58        LAX  $58
2A16: A7 58        LAX  $58
2A18: A7 58        LAX  $58
2A1A: A7 58        LAX  $58
2A1C: A7 5B        LAX  $5B
2A1E: FF 50 A7     ISB  $A750,X
2A21: 58           CLI  
2A22: 6C 58 A7     JMP  ($A758)
2A25: 58           CLI  
2A26: A7 58        LAX  $58
2A28: A7 58        LAX  $58
2A2A: A7 58        LAX  $58
2A2C: A7 58        LAX  $58
2A2E: A7 58        LAX  $58
2A30: A7 58        LAX  $58
2A32: A7 58        LAX  $58
2A34: A7 58        LAX  $58
2A36: A7 58        LAX  $58
2A38: A7 58        LAX  $58
2A3A: A7 58        LAX  $58
2A3C: A7 58        LAX  $58
2A3E: A7 58        LAX  $58
2A40: A7 58        LAX  $58
2A42: A7 58        LAX  $58
2A44: A7 58        LAX  $58
2A46: A7 58        LAX  $58
2A48: A7 58        LAX  $58
2A4A: A7 58        LAX  $58
2A4C: A7 58        LAX  $58
2A4E: A7 58        LAX  $58
2A50: A7 58        LAX  $58
2A52: A7 58        LAX  $58
2A54: A7 58        LAX  $58
2A56: A7 58        LAX  $58
2A58: A7 58        LAX  $58
2A5A: A7 58        LAX  $58
2A5C: A7 58        LAX  $58
2A5E: FF 50 A7     ISB  $A750,X
2A61: 58           CLI  
2A62: A7 00        LAX  $00
2A64: FF 00 FF     ISB  $FF00,X
2A67: 00           BRK  
2A68: FF 00 FF     ISB  $FF00,X
2A6B: 00           BRK  
2A6C: FF 00 FF     ISB  $FF00,X
2A6F: 00           BRK  
2A70: FF 00 FF     ISB  $FF00,X
2A73: A5 FF        LDA  $FF
2A75: 00           BRK  
2A76: FF 00 FF     ISB  $FF00,X
2A79: 00           BRK  
2A7A: FF 00 FD     ISB  $FD00,X
2A7D: 00           BRK  
2A7E: FF 00 FF     ISB  $FF00,X
2A81: 00           BRK  
2A82: FF 00 FF     ISB  $FF00,X
2A85: 00           BRK  
2A86: FF 00 FF     ISB  $FF00,X
2A89: 00           BRK  
2A8A: FF 00 FF     ISB  $FF00,X
2A8D: 00           BRK  
2A8E: FF 00 FF     ISB  $FF00,X
2A91: 00           BRK  
2A92: FF 00 FF     ISB  $FF00,X
2A95: 00           BRK  
2A96: FF 00 FF     ISB  $FF00,X
2A99: 00           BRK  
2A9A: FF 00 FF     ISB  $FF00,X
2A9D: 00           BRK  
2A9E: BB D9 FF     LAS  $FFD9,Y
2AA1: 58           CLI  
2AA2: FF 00 FF     ISB  $FF00,X
2AA5: 00           BRK  
2AA6: FF 00 FF     ISB  $FF00,X
2AA9: 00           BRK  
2AAA: FF 00 FF     ISB  $FF00,X
2AAD: 00           BRK  
2AAE: FF 00 FF     ISB  $FF00,X
2AB1: 00           BRK  
2AB2: FF 00 FF     ISB  $FF00,X
2AB5: 00           BRK  
2AB6: FF 00 FF     ISB  $FF00,X
2AB9: 00           BRK  
2ABA: FF 00 FF     ISB  $FF00,X
2ABD: 00           BRK  
2ABE: FF 00 FF     ISB  $FF00,X
2AC1: 00           BRK  
2AC2: FF 00 FF     ISB  $FF00,X
2AC5: 00           BRK  
2AC6: FF 00 FF     ISB  $FF00,X
2AC9: 00           BRK  
2ACA: FF 00 FF     ISB  $FF00,X
2ACD: 00           BRK  
2ACE: FF 00 FF     ISB  $FF00,X
2AD1: 00           BRK  
2AD2: FF 00 FF     ISB  $FF00,X
2AD5: 00           BRK  
2AD6: FF 00 FF     ISB  $FF00,X
2AD9: 00           BRK  
2ADA: FF 00 FF     ISB  $FF00,X
2ADD: 00           BRK  
2ADE: FF 58 78     ISB  $7858,X
2AE1: CF 03 58     DCP  $5803
2AE4: A7 58        LAX  $58
2AE6: A7 58        LAX  $58
2AE8: A7 58        LAX  $58
2AEA: A7 58        LAX  $58
2AEC: A7 58        LAX  $58
2AEE: A7 58        LAX  $58
2AF0: A7 58        LAX  $58
2AF2: FF 58 A7     ISB  $A758,X
2AF5: 58           CLI  
2AF6: A7 58        LAX  $58
2AF8: A7 58        LAX  $58
2AFA: A7 58        LAX  $58
2AFC: A7 58        LAX  $58
2AFE: FF 58 A7     ISB  $A758,X
2B01: 58           CLI  
2B02: A7 58        LAX  $58
2B04: A7 58        LAX  $58
2B06: A7 58        LAX  $58
2B08: A7 58        LAX  $58
2B0A: A7 58        LAX  $58
2B0C: A7 58        LAX  $58
2B0E: A7 58        LAX  $58
2B10: A7 58        LAX  $58
2B12: A7 58        LAX  $58
2B14: A7 58        LAX  $58
2B16: A7 58        LAX  $58
2B18: A7 58        LAX  $58
2B1A: A7 58        LAX  $58
2B1C: A7 D9        LAX  $D9
2B1E: FF 58 87     ISB  $8758,X
2B21: 58           CLI  
2B22: 6C 58 A7     JMP  ($A758)
2B25: 58           CLI  
2B26: A7 58        LAX  $58
2B28: A7 58        LAX  $58
2B2A: A7 58        LAX  $58
2B2C: A7 58        LAX  $58
2B2E: A7 58        LAX  $58
2B30: A7 58        LAX  $58
2B32: A7 58        LAX  $58
2B34: A7 58        LAX  $58
2B36: A7 58        LAX  $58
2B38: A7 58        LAX  $58
2B3A: A7 58        LAX  $58
2B3C: A7 58        LAX  $58
2B3E: A7 58        LAX  $58
2B40: A7 58        LAX  $58
2B42: A7 58        LAX  $58
2B44: A7 58        LAX  $58
2B46: A7 58        LAX  $58
2B48: A7 58        LAX  $58
2B4A: A7 58        LAX  $58
2B4C: A7 58        LAX  $58
2B4E: A7 58        LAX  $58
2B50: A7 58        LAX  $58
2B52: A7 58        LAX  $58
2B54: A7 58        LAX  $58
2B56: A7 58        LAX  $58
2B58: A7 58        LAX  $58
2B5A: A7 58        LAX  $58
2B5C: A7 58        LAX  $58
2B5E: FF 58 A7     ISB  $A758,X
2B61: 58           CLI  
2B62: A7 00        LAX  $00
2B64: FF 00 FF     ISB  $FF00,X
2B67: 00           BRK  
2B68: FF 00 FF     ISB  $FF00,X
2B6B: 00           BRK  
2B6C: FF 00 FF     ISB  $FF00,X
2B6F: 00           BRK  
2B70: FF 00 FF     ISB  $FF00,X
2B73: A5 FF        LDA  $FF
2B75: 00           BRK  
2B76: FF 00 FF     ISB  $FF00,X
2B79: 00           BRK  
2B7A: FF 00 FD     ISB  $FD00,X
2B7D: 00           BRK  
2B7E: FF 00 FF     ISB  $FF00,X
2B81: 00           BRK  
2B82: FF 00 FF     ISB  $FF00,X
2B85: 00           BRK  
2B86: FF 00 FF     ISB  $FF00,X
2B89: 00           BRK  
2B8A: FF 00 FF     ISB  $FF00,X
2B8D: 00           BRK  
2B8E: FF 00 FF     ISB  $FF00,X
2B91: 00           BRK  
2B92: FF 00 FF     ISB  $FF00,X
2B95: 00           BRK  
2B96: FF 00 FF     ISB  $FF00,X
2B99: 00           BRK  
2B9A: FF 00 FF     ISB  $FF00,X
2B9D: 00           BRK  
2B9E: FB D9 FF     ISB  $FFD9,Y
2BA1: 58           CLI  
2BA2: FF 00 FF     ISB  $FF00,X
2BA5: 00           BRK  
2BA6: FF 00 FF     ISB  $FF00,X
2BA9: 00           BRK  
2BAA: FF 00 FF     ISB  $FF00,X
2BAD: 00           BRK  
2BAE: FF 00 FF     ISB  $FF00,X
2BB1: 00           BRK  
2BB2: FF 00 FF     ISB  $FF00,X
2BB5: 00           BRK  
2BB6: FF 00 FF     ISB  $FF00,X
2BB9: 00           BRK  
2BBA: FF 00 FF     ISB  $FF00,X
2BBD: 00           BRK  
2BBE: FF 00 FF     ISB  $FF00,X
2BC1: 00           BRK  
2BC2: FF 00 FF     ISB  $FF00,X
2BC5: 00           BRK  
2BC6: FF 00 FF     ISB  $FF00,X
2BC9: 00           BRK  
2BCA: FF 00 FF     ISB  $FF00,X
2BCD: 00           BRK  
2BCE: FF 00 FF     ISB  $FF00,X
2BD1: 00           BRK  
2BD2: FF 00 FF     ISB  $FF00,X
2BD5: 00           BRK  
2BD6: FF 00 FF     ISB  $FF00,X
2BD9: 00           BRK  
2BDA: FF 00 FF     ISB  $FF00,X
2BDD: 00           BRK  
2BDE: FF CF 05     ISB  $05CF,X
2BE1: 58           CLI  
2BE2: A7 58        LAX  $58
2BE4: A7 58        LAX  $58
2BE6: A7 58        LAX  $58
2BE8: A7 58        LAX  $58
2BEA: A7 58        LAX  $58
2BEC: A7 58        LAX  $58
2BEE: A7 58        LAX  $58
2BF0: FF 58 A7     ISB  $A758,X
2BF3: 58           CLI  
2BF4: A7 58        LAX  $58
2BF6: A7 58        LAX  $58
2BF8: A7 58        LAX  $58
2BFA: A7 58        LAX  $58
2BFC: FF 58 A7     ISB  $A758,X
2BFF: 58           CLI  
2C00: A7 58        LAX  $58
2C02: A7 58        LAX  $58
2C04: A7 58        LAX  $58
2C06: A7 58        LAX  $58
2C08: A7 58        LAX  $58
2C0A: A7 58        LAX  $58
2C0C: A7 58        LAX  $58
2C0E: A7 58        LAX  $58
2C10: A7 58        LAX  $58
2C12: A7 58        LAX  $58
2C14: A7 58        LAX  $58
2C16: A7 58        LAX  $58
2C18: A7 58        LAX  $58
2C1A: A7 5E        LAX  $5E
2C1C: FF 58 87     ISB  $8758,X
2C1F: 58           CLI  
2C20: 6C 58 A7     JMP  ($A758)
2C23: 58           CLI  
2C24: A7 58        LAX  $58
2C26: A7 58        LAX  $58
2C28: A7 58        LAX  $58
2C2A: A7 58        LAX  $58
2C2C: A7 58        LAX  $58
2C2E: A7 58        LAX  $58
2C30: A7 58        LAX  $58
2C32: A7 58        LAX  $58
2C34: A7 58        LAX  $58
2C36: A7 58        LAX  $58
2C38: A7 58        LAX  $58
2C3A: A7 58        LAX  $58
2C3C: A7 58        LAX  $58
2C3E: A7 58        LAX  $58
2C40: A7 58        LAX  $58
2C42: A7 58        LAX  $58
2C44: A7 58        LAX  $58
2C46: A7 58        LAX  $58
2C48: A7 58        LAX  $58
2C4A: A7 58        LAX  $58
2C4C: A7 58        LAX  $58
2C4E: A7 58        LAX  $58
2C50: A7 58        LAX  $58
2C52: A7 58        LAX  $58
2C54: A7 58        LAX  $58
2C56: A7 58        LAX  $58
2C58: A7 58        LAX  $58
2C5A: A7 58        LAX  $58
2C5C: FF 58 A7     ISB  $A758,X
2C5F: 58           CLI  
2C60: A7 00        LAX  $00
2C62: FF 00 FF     ISB  $FF00,X
2C65: 00           BRK  
2C66: FF 00 FF     ISB  $FF00,X
2C69: 00           BRK  
2C6A: FF 00 FF     ISB  $FF00,X
2C6D: 00           BRK  
2C6E: FF 00 FF     ISB  $FF00,X
2C71: A5 FF        LDA  $FF
2C73: 00           BRK  
2C74: FF 00 FF     ISB  $FF00,X
2C77: 00           BRK  
2C78: FF 00 FD     ISB  $FD00,X
2C7B: 00           BRK  
2C7C: FF 00 FF     ISB  $FF00,X
2C7F: 00           BRK  
2C80: FF 00 FF     ISB  $FF00,X
2C83: 00           BRK  
2C84: FF 00 FF     ISB  $FF00,X
2C87: 00           BRK  
2C88: FF 00 FF     ISB  $FF00,X
2C8B: 00           BRK  
2C8C: FF 00 FF     ISB  $FF00,X
2C8F: 00           BRK  
2C90: FF 00 FF     ISB  $FF00,X
2C93: 00           BRK  
2C94: FF 00 FF     ISB  $FF00,X
2C97: 00           BRK  
2C98: FF 00 FF     ISB  $FF00,X
2C9B: 00           BRK  
2C9C: FB D9 FF     ISB  $FFD9,Y
2C9F: 58           CLI  
2CA0: F7 00        ISB  $00,X
2CA2: FF 00 FF     ISB  $FF00,X
2CA5: 00           BRK  
2CA6: FF 00 FF     ISB  $FF00,X
2CA9: 00           BRK  
2CAA: FF 00 FF     ISB  $FF00,X
2CAD: 00           BRK  
2CAE: FF 00 FF     ISB  $FF00,X
2CB1: 00           BRK  
2CB2: FF 00 FF     ISB  $FF00,X
2CB5: 00           BRK  
2CB6: FF 00 FF     ISB  $FF00,X
2CB9: 00           BRK  
2CBA: FF 00 FF     ISB  $FF00,X
2CBD: 00           BRK  
2CBE: FF 00 FF     ISB  $FF00,X
2CC1: 00           BRK  
2CC2: FF 00 FF     ISB  $FF00,X
2CC5: 00           BRK  
2CC6: FF 00 FF     ISB  $FF00,X
2CC9: 00           BRK  
2CCA: FF 00 FF     ISB  $FF00,X
2CCD: 00           BRK  
2CCE: FF 00 FF     ISB  $FF00,X
2CD1: 00           BRK  
2CD2: FF 00 FF     ISB  $FF00,X
2CD5: 00           BRK  
2CD6: FF 00 FF     ISB  $FF00,X
2CD9: 00           BRK  
2CDA: FF 00 FF     ISB  $FF00,X
2CDD: CF 05 58     DCP  $5805
2CE0: A7 58        LAX  $58
2CE2: A7 58        LAX  $58
2CE4: A7 58        LAX  $58
2CE6: A7 58        LAX  $58
2CE8: A7 58        LAX  $58
2CEA: A7 58        LAX  $58
2CEC: A7 58        LAX  $58
2CEE: FF 58 A7     ISB  $A758,X
2CF1: 58           CLI  
2CF2: A7 58        LAX  $58
2CF4: A7 58        LAX  $58
2CF6: A7 58        LAX  $58
2CF8: A7 58        LAX  $58
2CFA: FF 58 A7     ISB  $A758,X
2CFD: 58           CLI  
2CFE: A7 58        LAX  $58
2D00: A7 58        LAX  $58
2D02: A7 58        LAX  $58
2D04: A7 58        LAX  $58
2D06: A7 58        LAX  $58
2D08: A7 58        LAX  $58
2D0A: A7 58        LAX  $58
2D0C: A7 58        LAX  $58
2D0E: A7 58        LAX  $58
2D10: A7 58        LAX  $58
2D12: A7 58        LAX  $58
2D14: A7 58        LAX  $58
2D16: A7 58        LAX  $58
2D18: A7 FB        LAX  $FB
2D1A: FF 58 87     ISB  $8758,X
2D1D: 58           CLI  
2D1E: 6C 58 A7     JMP  ($A758)
2D21: 58           CLI  
2D22: A7 58        LAX  $58
2D24: A7 58        LAX  $58
2D26: A7 58        LAX  $58
2D28: A7 58        LAX  $58
2D2A: A7 58        LAX  $58
2D2C: A7 58        LAX  $58
2D2E: A7 58        LAX  $58
2D30: A7 58        LAX  $58
2D32: A7 58        LAX  $58
2D34: A7 58        LAX  $58
2D36: A7 58        LAX  $58
2D38: A7 58        LAX  $58
2D3A: A7 58        LAX  $58
2D3C: A7 58        LAX  $58
2D3E: A7 58        LAX  $58
2D40: A7 58        LAX  $58
2D42: A7 58        LAX  $58
2D44: A7 58        LAX  $58
2D46: A7 58        LAX  $58
2D48: A7 58        LAX  $58
2D4A: A7 58        LAX  $58
2D4C: A7 58        LAX  $58
2D4E: A7 58        LAX  $58
2D50: A7 58        LAX  $58
2D52: A7 58        LAX  $58
2D54: A7 58        LAX  $58
2D56: A7 58        LAX  $58
2D58: A7 58        LAX  $58
2D5A: FF 58 A7     ISB  $A758,X
2D5D: 58           CLI  
2D5E: A7 00        LAX  $00
2D60: FF 00 FF     ISB  $FF00,X
2D63: 00           BRK  
2D64: FF 00 FF     ISB  $FF00,X
2D67: 00           BRK  
2D68: FF 00 FF     ISB  $FF00,X
2D6B: 00           BRK  
2D6C: FF 00 FF     ISB  $FF00,X
2D6F: A5 FF        LDA  $FF
2D71: 00           BRK  
2D72: FF 00 FF     ISB  $FF00,X
2D75: 00           BRK  
2D76: FF 00 FD     ISB  $FD00,X
2D79: 00           BRK  
2D7A: FF 00 FF     ISB  $FF00,X
2D7D: 00           BRK  
2D7E: FF 00 FF     ISB  $FF00,X
2D81: 00           BRK  
2D82: FF 00 FF     ISB  $FF00,X
2D85: 00           BRK  
2D86: FF 00 FF     ISB  $FF00,X
2D89: 00           BRK  
2D8A: FF 00 FF     ISB  $FF00,X
2D8D: 00           BRK  
2D8E: FF 00 FF     ISB  $FF00,X
2D91: 00           BRK  
2D92: FF 00 FF     ISB  $FF00,X
2D95: 00           BRK  
2D96: FF 00 FF     ISB  $FF00,X
2D99: 00           BRK  
2D9A: FB D9 FF     ISB  $FFD9,Y
2D9D: 58           CLI  
2D9E: FF 00 FF     ISB  $FF00,X
2DA1: 00           BRK  
2DA2: FF 00 FF     ISB  $FF00,X
2DA5: 00           BRK  
2DA6: FF 00 FF     ISB  $FF00,X
2DA9: 00           BRK  
2DAA: FF 00 FF     ISB  $FF00,X
2DAD: 00           BRK  
2DAE: FF 00 FF     ISB  $FF00,X
2DB1: 00           BRK  
2DB2: FF 00 FF     ISB  $FF00,X
2DB5: 00           BRK  
2DB6: FF 00 FF     ISB  $FF00,X
2DB9: 00           BRK  
2DBA: FF 00 FF     ISB  $FF00,X
2DBD: 00           BRK  
2DBE: FF 00 FF     ISB  $FF00,X
2DC1: 00           BRK  
2DC2: FF 00 FF     ISB  $FF00,X
2DC5: 00           BRK  
2DC6: FF 00 FF     ISB  $FF00,X
2DC9: 00           BRK  
2DCA: FF 00 FF     ISB  $FF00,X
2DCD: 00           BRK  
2DCE: FF 00 FF     ISB  $FF00,X
2DD1: 00           BRK  
2DD2: FF 00 FF     ISB  $FF00,X
2DD5: 00           BRK  
2DD6: FF 00 FF     ISB  $FF00,X
2DD9: 00           BRK  
2DDA: FF CF 04     ISB  $04CF,X
2DDD: 58           CLI  
2DDE: 48           PHA  
2DDF: A7 58        LAX  $58
2DE1: A7 58        LAX  $58
2DE3: A7 58        LAX  $58
2DE5: A7 58        LAX  $58
2DE7: A7 58        LAX  $58
2DE9: A7 58        LAX  $58
2DEB: A7 58        LAX  $58
2DED: FF 58 A7     ISB  $A758,X
2DF0: 58           CLI  
2DF1: A7 58        LAX  $58
2DF3: A7 58        LAX  $58
2DF5: A7 58        LAX  $58
2DF7: A7 58        LAX  $58
2DF9: FF 58 A7     ISB  $A758,X
2DFC: 58           CLI  
2DFD: A7 58        LAX  $58
2DFF: A7 58        LAX  $58
2E01: A7 58        LAX  $58
2E03: A7 58        LAX  $58
2E05: A7 58        LAX  $58
2E07: A7 58        LAX  $58
2E09: A7 58        LAX  $58
2E0B: A7 58        LAX  $58
2E0D: A7 58        LAX  $58
2E0F: A7 58        LAX  $58
2E11: A7 58        LAX  $58
2E13: A7 58        LAX  $58
2E15: A7 58        LAX  $58
2E17: A7 7F        LAX  $7F
2E19: FF 50 A7     ISB  $A750,X
2E1C: 58           CLI  
2E1D: 6C 58 A7     JMP  ($A758)
2E20: 58           CLI  
2E21: A7 58        LAX  $58
2E23: A7 58        LAX  $58
2E25: A7 58        LAX  $58
2E27: A7 58        LAX  $58
2E29: A7 58        LAX  $58
2E2B: A7 58        LAX  $58
2E2D: A7 58        LAX  $58
2E2F: A7 58        LAX  $58
2E31: A7 58        LAX  $58
2E33: A7 58        LAX  $58
2E35: A7 58        LAX  $58
2E37: A7 58        LAX  $58
2E39: A7 58        LAX  $58
2E3B: A7 58        LAX  $58
2E3D: A7 58        LAX  $58
2E3F: A7 58        LAX  $58
2E41: A7 58        LAX  $58
2E43: A7 58        LAX  $58
2E45: A7 58        LAX  $58
2E47: A7 58        LAX  $58
2E49: A7 58        LAX  $58
2E4B: A7 58        LAX  $58
2E4D: A7 58        LAX  $58
2E4F: A7 58        LAX  $58
2E51: A7 58        LAX  $58
2E53: A7 58        LAX  $58
2E55: A7 58        LAX  $58
2E57: A7 58        LAX  $58
2E59: FF 50 A7     ISB  $A750,X
2E5C: 58           CLI  
2E5D: A7 10        LAX  $10
2E5F: FF 00 FF     ISB  $FF00,X
2E62: 00           BRK  
2E63: FF 00 FF     ISB  $FF00,X
2E66: 00           BRK  
2E67: FF 00 FF     ISB  $FF00,X
2E6A: 00           BRK  
2E6B: FF 00 FF     ISB  $FF00,X
2E6E: A5 FF        LDA  $FF
2E70: 00           BRK  
2E71: FF 00 FF     ISB  $FF00,X
2E74: 00           BRK  
2E75: FF 00 FD     ISB  $FD00,X
2E78: 00           BRK  
2E79: FF 00 FF     ISB  $FF00,X
2E7C: 00           BRK  
2E7D: FF 00 FF     ISB  $FF00,X
2E80: 00           BRK  
2E81: FF 00 FF     ISB  $FF00,X
2E84: 00           BRK  
2E85: FF 00 FF     ISB  $FF00,X
2E88: 00           BRK  
2E89: FF 00 FF     ISB  $FF00,X
2E8C: 00           BRK  
2E8D: FF 00 FF     ISB  $FF00,X
2E90: 00           BRK  
2E91: FF 00 FF     ISB  $FF00,X
2E94: 00           BRK  
2E95: FF 00 FF     ISB  $FF00,X
2E98: 00           BRK  
2E99: FB D9 FF     ISB  $FFD9,Y
2E9C: 58           CLI  
2E9D: FF 00 FF     ISB  $FF00,X
2EA0: 00           BRK  
2EA1: FF 00 FF     ISB  $FF00,X
2EA4: 00           BRK  
2EA5: FF 00 FF     ISB  $FF00,X
2EA8: 00           BRK  
2EA9: FF 00 FF     ISB  $FF00,X
2EAC: 00           BRK  
2EAD: FF 00 FF     ISB  $FF00,X
2EB0: 00           BRK  
2EB1: FF 00 FF     ISB  $FF00,X
2EB4: 00           BRK  
2EB5: FF 00 FF     ISB  $FF00,X
2EB8: 00           BRK  
2EB9: FF 00 FF     ISB  $FF00,X
2EBC: 00           BRK  
2EBD: FF 00 FF     ISB  $FF00,X
2EC0: 00           BRK  
2EC1: FF 00 FF     ISB  $FF00,X
2EC4: 00           BRK  
2EC5: FF 00 FF     ISB  $FF00,X
2EC8: 00           BRK  
2EC9: FF 00 FF     ISB  $FF00,X
2ECC: 00           BRK  
2ECD: FF 00 FF     ISB  $FF00,X
2ED0: 00           BRK  
2ED1: FF 00 FF     ISB  $FF00,X
2ED4: 00           BRK  
2ED5: FF 00 FF     ISB  $FF00,X
2ED8: 00           BRK  
2ED9: FF 58 78     ISB  $7858,X
2EDC: 58           CLI  
2EDD: 58           CLI  
2EDE: 48           PHA  
2EDF: A7 58        LAX  $58
2EE1: A7 58        LAX  $58
2EE3: A7 58        LAX  $58
2EE5: A7 58        LAX  $58
2EE7: A7 58        LAX  $58
2EE9: A7 58        LAX  $58
2EEB: A7 58        LAX  $58
2EED: FF 58 A7     ISB  $A758,X
2EF0: 58           CLI  
2EF1: A7 58        LAX  $58
2EF3: A7 58        LAX  $58
2EF5: A7 58        LAX  $58
2EF7: A7 58        LAX  $58
2EF9: FF 58 A7     ISB  $A758,X
2EFC: 58           CLI  
2EFD: A7 58        LAX  $58
2EFF: A7 58        LAX  $58
2F01: A7 58        LAX  $58
2F03: A7 58        LAX  $58
2F05: A7 58        LAX  $58
2F07: A7 58        LAX  $58
2F09: A7 58        LAX  $58
2F0B: A7 58        LAX  $58
2F0D: A7 58        LAX  $58
2F0F: A7 58        LAX  $58
2F11: A7 58        LAX  $58
2F13: A7 58        LAX  $58
2F15: A7 58        LAX  $58
2F17: A7 FE        LAX  $FE
2F19: FF 58 87     ISB  $8758,X
2F1C: 58           CLI  
2F1D: 6C 58 A7     JMP  ($A758)
2F20: 58           CLI  
2F21: A7 58        LAX  $58
2F23: A7 58        LAX  $58
2F25: A7 58        LAX  $58
2F27: A7 58        LAX  $58
2F29: A7 58        LAX  $58
2F2B: A7 58        LAX  $58
2F2D: A7 58        LAX  $58
2F2F: A7 58        LAX  $58
2F31: A7 58        LAX  $58
2F33: A7 58        LAX  $58
2F35: A7 58        LAX  $58
2F37: A7 58        LAX  $58
2F39: A7 58        LAX  $58
2F3B: A7 58        LAX  $58
2F3D: A7 58        LAX  $58
2F3F: A7 58        LAX  $58
2F41: A7 58        LAX  $58
2F43: A7 58        LAX  $58
2F45: A7 58        LAX  $58
2F47: A7 58        LAX  $58
2F49: A7 58        LAX  $58
2F4B: A7 58        LAX  $58
2F4D: A7 58        LAX  $58
2F4F: A7 58        LAX  $58
2F51: A7 58        LAX  $58
2F53: A7 58        LAX  $58
2F55: A7 58        LAX  $58
2F57: A7 58        LAX  $58
2F59: FF 58 A7     ISB  $A758,X
2F5C: 58           CLI  
2F5D: A7 00        LAX  $00
2F5F: FF 00 FF     ISB  $FF00,X
2F62: 00           BRK  
2F63: FF 00 FF     ISB  $FF00,X
2F66: 00           BRK  
2F67: FF 00 FF     ISB  $FF00,X
2F6A: 00           BRK  
2F6B: FF 00 F7     ISB  $F700,X
2F6E: A5 FF        LDA  $FF
2F70: 00           BRK  
2F71: FF 00 FF     ISB  $FF00,X
2F74: 00           BRK  
2F75: FF 00 FD     ISB  $FD00,X
2F78: 00           BRK  
2F79: F7 00        ISB  $00,X
2F7B: FF 00 FF     ISB  $FF00,X
2F7E: 00           BRK  
2F7F: FF 00 FF     ISB  $FF00,X
2F82: 00           BRK  
2F83: FF 00 FF     ISB  $FF00,X
2F86: 00           BRK  
2F87: FF 00 FF     ISB  $FF00,X
2F8A: 00           BRK  
2F8B: FF 00 FF     ISB  $FF00,X
2F8E: 00           BRK  
2F8F: FF 00 FF     ISB  $FF00,X
2F92: 00           BRK  
2F93: FF 00 FF     ISB  $FF00,X
2F96: 00           BRK  
2F97: FF 00 BB     ISB  $BB00,X
2F9A: D9 FF 58     CMP  $58FF,Y
2F9D: F7 00        ISB  $00,X
2F9F: FF 00 FF     ISB  $FF00,X
2FA2: 00           BRK  
2FA3: FF 00 FF     ISB  $FF00,X
2FA6: 00           BRK  
2FA7: FF 00 FF     ISB  $FF00,X
2FAA: 00           BRK  
2FAB: FF 00 FF     ISB  $FF00,X
2FAE: 00           BRK  
2FAF: FF 00 FF     ISB  $FF00,X
2FB2: 00           BRK  
2FB3: FF 00 FF     ISB  $FF00,X
2FB6: 00           BRK  
2FB7: FF 00 FF     ISB  $FF00,X
2FBA: 00           BRK  
2FBB: FF 00 FF     ISB  $FF00,X
2FBE: 00           BRK  
2FBF: FF 00 FF     ISB  $FF00,X
2FC2: 00           BRK  
2FC3: FF 00 FF     ISB  $FF00,X
2FC6: 00           BRK  
2FC7: FF 00 FF     ISB  $FF00,X
2FCA: 00           BRK  
2FCB: FF 00 FF     ISB  $FF00,X
2FCE: 00           BRK  
2FCF: FF 00 FF     ISB  $FF00,X
2FD2: 00           BRK  
2FD3: FF 00 FF     ISB  $FF00,X
2FD6: 00           BRK  
2FD7: FF 00 FF     ISB  $FF00,X
2FDA: CF 05 58     DCP  $5805
2FDD: A7 58        LAX  $58
2FDF: A7 58        LAX  $58
2FE1: A7 58        LAX  $58
2FE3: A7 58        LAX  $58
2FE5: A7 58        LAX  $58
2FE7: A7 58        LAX  $58
2FE9: A7 58        LAX  $58
2FEB: FF 58 A7     ISB  $A758,X
2FEE: 58           CLI  
2FEF: A7 58        LAX  $58
2FF1: A7 58        LAX  $58
2FF3: A7 58        LAX  $58
2FF5: A7 58        LAX  $58
2FF7: FF 58 A7     ISB  $A758,X
2FFA: 58           CLI  
2FFB: A7 58        LAX  $58
2FFD: A7 58        LAX  $58
2FFF: A7 58        LAX  $58
3001: A7 58        LAX  $58
3003: A7 58        LAX  $58
3005: A7 58        LAX  $58
3007: A7 58        LAX  $58
3009: A7 58        LAX  $58
300B: A7 58        LAX  $58
300D: A7 58        LAX  $58
300F: A7 58        LAX  $58
3011: A7 58        LAX  $58
3013: A7 58        LAX  $58
3015: A7 DA        LAX  $DA
3017: FF 50 87     ISB  $8750,X
301A: 58           CLI  
301B: 6C 58 A7     JMP  ($A758)
301E: 58           CLI  
301F: A7 58        LAX  $58
3021: A7 58        LAX  $58
3023: A7 58        LAX  $58
3025: A7 58        LAX  $58
3027: A7 58        LAX  $58
3029: A7 58        LAX  $58
302B: A7 58        LAX  $58
302D: A7 58        LAX  $58
302F: A7 58        LAX  $58
3031: A7 58        LAX  $58
3033: A7 58        LAX  $58
3035: A7 58        LAX  $58
3037: A7 58        LAX  $58
3039: A7 58        LAX  $58
303B: A7 58        LAX  $58
303D: A7 58        LAX  $58
303F: A7 58        LAX  $58
3041: A7 58        LAX  $58
3043: A7 58        LAX  $58
3045: A7 58        LAX  $58
3047: A7 58        LAX  $58
3049: A7 58        LAX  $58
304B: A7 58        LAX  $58
304D: A7 58        LAX  $58
304F: A7 58        LAX  $58
3051: A7 58        LAX  $58
3053: A7 58        LAX  $58
3055: A7 58        LAX  $58
3057: FF 50 A7     ISB  $A750,X
305A: 58           CLI  
305B: A7 00        LAX  $00
305D: FF 00 FF     ISB  $FF00,X
3060: 00           BRK  
3061: FF 00 FF     ISB  $FF00,X
3064: 00           BRK  
3065: FF 00 FF     ISB  $FF00,X
3068: 00           BRK  
3069: FF 00 FF     ISB  $FF00,X
306C: A5 FF        LDA  $FF
306E: 00           BRK  
306F: FF 00 FF     ISB  $FF00,X
3072: 00           BRK  
3073: FF 00 F9     ISB  $F900,X
3076: 00           BRK  
3077: FF 00 FF     ISB  $FF00,X
307A: 00           BRK  
307B: FF 00 FF     ISB  $FF00,X
307E: 00           BRK  
307F: FF 00 FF     ISB  $FF00,X
3082: 00           BRK  
3083: FF 00 FF     ISB  $FF00,X
3086: 00           BRK  
3087: FF 00 FF     ISB  $FF00,X
308A: 00           BRK  
308B: FF 00 FF     ISB  $FF00,X
308E: 00           BRK  
308F: FF 00 FF     ISB  $FF00,X
3092: 00           BRK  
3093: FF 00 FF     ISB  $FF00,X
3096: 00           BRK  
3097: FB D9 FF     ISB  $FFD9,Y
309A: 58           CLI  
309B: FF 00 FF     ISB  $FF00,X
309E: 00           BRK  
309F: FF 00 FF     ISB  $FF00,X
30A2: 00           BRK  
30A3: FF 00 FF     ISB  $FF00,X
30A6: 00           BRK  
30A7: FF 00 FF     ISB  $FF00,X
30AA: 00           BRK  
30AB: FF 00 FF     ISB  $FF00,X
30AE: 00           BRK  
30AF: FF 00 FF     ISB  $FF00,X
30B2: 00           BRK  
30B3: FF 00 FF     ISB  $FF00,X
30B6: 00           BRK  
30B7: FF 00 FF     ISB  $FF00,X
30BA: 00           BRK  
30BB: FF 00 FF     ISB  $FF00,X
30BE: 00           BRK  
30BF: FF 00 FF     ISB  $FF00,X
30C2: 00           BRK  
30C3: FF 00 FF     ISB  $FF00,X
30C6: 00           BRK  
30C7: FF 00 FF     ISB  $FF00,X
30CA: 00           BRK  
30CB: FF 00 FF     ISB  $FF00,X
30CE: 00           BRK  
30CF: FF 00 FF     ISB  $FF00,X
30D2: 00           BRK  
30D3: FF 00 FF     ISB  $FF00,X
30D6: 00           BRK  
30D7: FF CF 05     ISB  $05CF,X
30DA: 58           CLI  
30DB: A7 58        LAX  $58
30DD: A7 58        LAX  $58
30DF: A7 58        LAX  $58
30E1: A7 58        LAX  $58
30E3: A7 58        LAX  $58
30E5: A7 58        LAX  $58
30E7: A7 58        LAX  $58
30E9: FF 58 A7     ISB  $A758,X
30EC: 58           CLI  
30ED: A7 58        LAX  $58
30EF: A7 58        LAX  $58
30F1: A7 58        LAX  $58
30F3: A7 58        LAX  $58
30F5: FF 58 A7     ISB  $A758,X
30F8: 58           CLI  
30F9: A7 58        LAX  $58
30FB: A7 58        LAX  $58
30FD: A7 58        LAX  $58
30FF: A7 58        LAX  $58
3101: A7 58        LAX  $58
3103: A7 58        LAX  $58
3105: A7 58        LAX  $58
3107: A7 58        LAX  $58
3109: A7 58        LAX  $58
310B: A7 58        LAX  $58
310D: A7 58        LAX  $58
310F: A7 58        LAX  $58
3111: A7 58        LAX  $58
3113: A7 5B        LAX  $5B
3115: FF 58 87     ISB  $8758,X
3118: 58           CLI  
3119: 6C 58 A7     JMP  ($A758)
311C: 58           CLI  
311D: A7 58        LAX  $58
311F: A7 58        LAX  $58
3121: A7 58        LAX  $58
3123: A7 58        LAX  $58
3125: A7 58        LAX  $58
3127: A7 58        LAX  $58
3129: A7 58        LAX  $58
312B: A7 58        LAX  $58
312D: A7 58        LAX  $58
312F: A7 58        LAX  $58
3131: A7 58        LAX  $58
3133: A7 58        LAX  $58
3135: A7 58        LAX  $58
3137: A7 58        LAX  $58
3139: A7 58        LAX  $58
313B: A7 58        LAX  $58
313D: A7 58        LAX  $58
313F: A7 58        LAX  $58
3141: A7 58        LAX  $58
3143: A7 58        LAX  $58
3145: A7 58        LAX  $58
3147: A7 58        LAX  $58
3149: A7 58        LAX  $58
314B: A7 58        LAX  $58
314D: A7 58        LAX  $58
314F: A7 58        LAX  $58
3151: A7 58        LAX  $58
3153: A7 58        LAX  $58
3155: FF 58 A7     ISB  $A758,X
3158: 58           CLI  
3159: A7 00        LAX  $00
315B: FF 00 FF     ISB  $FF00,X
315E: 00           BRK  
315F: FF 00 FF     ISB  $FF00,X
3162: 00           BRK  
3163: FF 00 FF     ISB  $FF00,X
3166: 00           BRK  
3167: FF 00 FF     ISB  $FF00,X
316A: A5 FF        LDA  $FF
316C: 00           BRK  
316D: FF 00 FF     ISB  $FF00,X
3170: 00           BRK  
3171: FF 00 F9     ISB  $F900,X
3174: 00           BRK  
3175: FF 00 FF     ISB  $FF00,X
3178: 00           BRK  
3179: FF 00 FF     ISB  $FF00,X
317C: 00           BRK  
317D: FF 00 FF     ISB  $FF00,X
3180: 00           BRK  
3181: FF 00 FF     ISB  $FF00,X
3184: 00           BRK  
3185: FF 00 FF     ISB  $FF00,X
3188: 00           BRK  
3189: FF 00 FF     ISB  $FF00,X
318C: 00           BRK  
318D: FF 00 FF     ISB  $FF00,X
3190: 00           BRK  
3191: FF 00 FF     ISB  $FF00,X
3194: 00           BRK  
3195: FB D9 FF     ISB  $FFD9,Y
3198: 58           CLI  
3199: FF 00 FF     ISB  $FF00,X
319C: 00           BRK  
319D: FF 00 FF     ISB  $FF00,X
31A0: 00           BRK  
31A1: FF 00 FF     ISB  $FF00,X
31A4: 00           BRK  
31A5: FF 00 FF     ISB  $FF00,X
31A8: 00           BRK  
31A9: FF 00 FF     ISB  $FF00,X
31AC: 00           BRK  
31AD: FF 00 FF     ISB  $FF00,X
31B0: 00           BRK  
31B1: FF 00 FF     ISB  $FF00,X
31B4: 00           BRK  
31B5: FF 00 FF     ISB  $FF00,X
31B8: 00           BRK  
31B9: FF 00 FF     ISB  $FF00,X
31BC: 00           BRK  
31BD: FF 00 FF     ISB  $FF00,X
31C0: 00           BRK  
31C1: FF 00 FF     ISB  $FF00,X
31C4: 00           BRK  
31C5: FF 00 FF     ISB  $FF00,X
31C8: 00           BRK  
31C9: FF 00 FF     ISB  $FF00,X
31CC: 00           BRK  
31CD: FF 00 FF     ISB  $FF00,X
31D0: 00           BRK  
31D1: FF 00 FF     ISB  $FF00,X
31D4: 00           BRK  
31D5: FF CF 05     ISB  $05CF,X
31D8: 58           CLI  
31D9: A7 58        LAX  $58
31DB: A7 58        LAX  $58
31DD: A7 58        LAX  $58
31DF: A7 58        LAX  $58
31E1: A7 58        LAX  $58
31E3: A7 58        LAX  $58
31E5: A7 58        LAX  $58
31E7: FF 58 A7     ISB  $A758,X
31EA: 58           CLI  
31EB: A7 58        LAX  $58
31ED: A7 58        LAX  $58
31EF: A7 58        LAX  $58
31F1: A7 58        LAX  $58
31F3: FF 58 A7     ISB  $A758,X
31F6: 58           CLI  
31F7: A7 58        LAX  $58
31F9: A7 58        LAX  $58
31FB: A7 58        LAX  $58
31FD: A7 58        LAX  $58
31FF: A7 58        LAX  $58
3201: A7 58        LAX  $58
3203: A7 58        LAX  $58
3205: A7 58        LAX  $58
3207: A7 58        LAX  $58
3209: A7 58        LAX  $58
320B: A7 58        LAX  $58
320D: A7 58        LAX  $58
320F: A7 58        LAX  $58
3211: A7 FF        LAX  $FF
3213: FF 50 87     ISB  $8750,X
3216: 58           CLI  
3217: 6C 58 A7     JMP  ($A758)
321A: 58           CLI  
321B: A7 58        LAX  $58
321D: A7 58        LAX  $58
321F: A7 58        LAX  $58
3221: A7 58        LAX  $58
3223: A7 58        LAX  $58
3225: A7 58        LAX  $58
3227: A7 58        LAX  $58
3229: A7 58        LAX  $58
322B: A7 58        LAX  $58
322D: A7 58        LAX  $58
322F: A7 58        LAX  $58
3231: A7 58        LAX  $58
3233: A7 58        LAX  $58
3235: A7 58        LAX  $58
3237: A7 58        LAX  $58
3239: A7 58        LAX  $58
323B: A7 58        LAX  $58
323D: A7 58        LAX  $58
323F: A7 58        LAX  $58
3241: A7 58        LAX  $58
3243: A7 58        LAX  $58
3245: A7 58        LAX  $58
3247: A7 58        LAX  $58
3249: A7 58        LAX  $58
324B: A7 58        LAX  $58
324D: A7 58        LAX  $58
324F: A7 58        LAX  $58
3251: A7 58        LAX  $58
3253: FF 50 A7     ISB  $A750,X
3256: 58           CLI  
3257: A7 00        LAX  $00
3259: FF 00 FF     ISB  $FF00,X
325C: 00           BRK  
325D: FF 00 FF     ISB  $FF00,X
3260: 00           BRK  
3261: FF 00 FF     ISB  $FF00,X
3264: 00           BRK  
3265: FF 00 FF     ISB  $FF00,X
3268: A5 FF        LDA  $FF
326A: 00           BRK  
326B: FF 00 FF     ISB  $FF00,X
326E: 00           BRK  
326F: FF 00 FD     ISB  $FD00,X
3272: 00           BRK  
3273: FF 00 FF     ISB  $FF00,X
3276: 00           BRK  
3277: FF 00 FF     ISB  $FF00,X
327A: 00           BRK  
327B: FF 00 FF     ISB  $FF00,X
327E: 00           BRK  
327F: FF 00 FF     ISB  $FF00,X
3282: 00           BRK  
3283: FF 00 FF     ISB  $FF00,X
3286: 00           BRK  
3287: FF 00 FF     ISB  $FF00,X
328A: 00           BRK  
328B: FF 00 FF     ISB  $FF00,X
328E: 00           BRK  
328F: FF 00 FF     ISB  $FF00,X
3292: 00           BRK  
3293: FB D9 FF     ISB  $FFD9,Y
3296: 58           CLI  
3297: F7 00        ISB  $00,X
3299: FF 00 FF     ISB  $FF00,X
329C: 00           BRK  
329D: FF 00 FF     ISB  $FF00,X
32A0: 00           BRK  
32A1: FF 00 FF     ISB  $FF00,X
32A4: 00           BRK  
32A5: FF 00 FF     ISB  $FF00,X
32A8: 00           BRK  
32A9: FF 00 FF     ISB  $FF00,X
32AC: 00           BRK  
32AD: FF 00 FF     ISB  $FF00,X
32B0: 00           BRK  
32B1: FF 00 FF     ISB  $FF00,X
32B4: 00           BRK  
32B5: FF 00 FF     ISB  $FF00,X
32B8: 00           BRK  
32B9: FF 00 FF     ISB  $FF00,X
32BC: 00           BRK  
32BD: FF 00 FF     ISB  $FF00,X
32C0: 00           BRK  
32C1: FF 00 FF     ISB  $FF00,X
32C4: 00           BRK  
32C5: FF 00 FF     ISB  $FF00,X
32C8: 00           BRK  
32C9: FF 00 FF     ISB  $FF00,X
32CC: 00           BRK  
32CD: FF 00 FF     ISB  $FF00,X
32D0: 00           BRK  
32D1: FF 00 EF     ISB  $EF00,X
32D4: CF 05 58     DCP  $5805
32D7: A7 58        LAX  $58
32D9: A7 58        LAX  $58
32DB: A7 58        LAX  $58
32DD: A7 58        LAX  $58
32DF: A7 58        LAX  $58
32E1: A7 58        LAX  $58
32E3: A7 58        LAX  $58
32E5: FF 58 A7     ISB  $A758,X
32E8: 58           CLI  
32E9: A7 58        LAX  $58
32EB: A7 58        LAX  $58
32ED: A7 58        LAX  $58
32EF: A7 58        LAX  $58
32F1: FF 58 A7     ISB  $A758,X
32F4: 58           CLI  
32F5: A7 58        LAX  $58
32F7: A7 58        LAX  $58
32F9: A7 58        LAX  $58
32FB: A7 58        LAX  $58
32FD: A7 58        LAX  $58
32FF: A7 58        LAX  $58
3301: A7 58        LAX  $58
3303: A7 58        LAX  $58
3305: A7 58        LAX  $58
3307: A7 58        LAX  $58
3309: A7 58        LAX  $58
330B: A7 58        LAX  $58
330D: A7 58        LAX  $58
330F: A7 DD        LAX  $DD
3311: FF 58 87     ISB  $8758,X
3314: 58           CLI  
3315: 6C 58 A7     JMP  ($A758)
3318: 58           CLI  
3319: A7 58        LAX  $58
331B: A7 58        LAX  $58
331D: A7 58        LAX  $58
331F: A7 58        LAX  $58
3321: A7 58        LAX  $58
3323: A7 58        LAX  $58
3325: A7 58        LAX  $58
3327: A7 58        LAX  $58
3329: A7 58        LAX  $58
332B: A7 58        LAX  $58
332D: A7 58        LAX  $58
332F: A7 58        LAX  $58
3331: A7 58        LAX  $58
3333: A7 58        LAX  $58
3335: A7 58        LAX  $58
3337: A7 58        LAX  $58
3339: A7 58        LAX  $58
333B: A7 58        LAX  $58
333D: A7 58        LAX  $58
333F: A7 58        LAX  $58
3341: A7 58        LAX  $58
3343: A7 58        LAX  $58
3345: A7 58        LAX  $58
3347: A7 58        LAX  $58
3349: A7 58        LAX  $58
334B: A7 58        LAX  $58
334D: A7 58        LAX  $58
334F: A7 58        LAX  $58
3351: FF 58 A7     ISB  $A758,X
3354: 58           CLI  
3355: A7 10        LAX  $10
3357: FF 00 FF     ISB  $FF00,X
335A: 00           BRK  
335B: FF 00 FF     ISB  $FF00,X
335E: 00           BRK  
335F: FF 00 FF     ISB  $FF00,X
3362: 00           BRK  
3363: FF 00 FF     ISB  $FF00,X
3366: A5 FF        LDA  $FF
3368: 00           BRK  
3369: FF 00 FF     ISB  $FF00,X
336C: 00           BRK  
336D: FF 00 F9     ISB  $F900,X
3370: 00           BRK  
3371: FF 00 FF     ISB  $FF00,X
3374: 00           BRK  
3375: FF 00 FF     ISB  $FF00,X
3378: 00           BRK  
3379: FF 00 FF     ISB  $FF00,X
337C: 00           BRK  
337D: FF 00 FF     ISB  $FF00,X
3380: 00           BRK  
3381: FF 00 FF     ISB  $FF00,X
3384: 00           BRK  
3385: FF 00 FF     ISB  $FF00,X
3388: 00           BRK  
3389: FF 00 FF     ISB  $FF00,X
338C: 00           BRK  
338D: FF 00 FF     ISB  $FF00,X
3390: 00           BRK  
3391: FB D9 FF     ISB  $FFD9,Y
3394: 58           CLI  
3395: FF 00 FF     ISB  $FF00,X
3398: 00           BRK  
3399: FF 00 FF     ISB  $FF00,X
339C: 00           BRK  
339D: FF 00 FF     ISB  $FF00,X
33A0: 00           BRK  
33A1: FF 00 FF     ISB  $FF00,X
33A4: 00           BRK  
33A5: FF 00 FF     ISB  $FF00,X
33A8: 00           BRK  
33A9: FF 00 FF     ISB  $FF00,X
33AC: 00           BRK  
33AD: FF 00 FF     ISB  $FF00,X
33B0: 00           BRK  
33B1: FF 00 FF     ISB  $FF00,X
33B4: 00           BRK  
33B5: FF 00 FF     ISB  $FF00,X
33B8: 00           BRK  
33B9: FF 00 FF     ISB  $FF00,X
33BC: 00           BRK  
33BD: FF 00 FF     ISB  $FF00,X
33C0: 00           BRK  
33C1: FF 00 FF     ISB  $FF00,X
33C4: 00           BRK  
33C5: FF 00 FF     ISB  $FF00,X
33C8: 00           BRK  
33C9: FF 00 FF     ISB  $FF00,X
33CC: 00           BRK  
33CD: FF 00 FF     ISB  $FF00,X
33D0: 00           BRK  
33D1: FF CF 04     ISB  $04CF,X
33D4: 58           CLI  
33D5: 48           PHA  
33D6: A7 58        LAX  $58
33D8: A7 58        LAX  $58
33DA: A7 58        LAX  $58
33DC: A7 58        LAX  $58
33DE: A7 58        LAX  $58
33E0: A7 58        LAX  $58
33E2: A7 58        LAX  $58
33E4: FF 58 A7     ISB  $A758,X
33E7: 58           CLI  
33E8: A7 58        LAX  $58
33EA: A7 58        LAX  $58
33EC: A7 58        LAX  $58
33EE: A7 58        LAX  $58
33F0: FF 58 A7     ISB  $A758,X
33F3: 58           CLI  
33F4: A7 58        LAX  $58
33F6: A7 58        LAX  $58
33F8: A7 58        LAX  $58
33FA: A7 58        LAX  $58
33FC: A7 58        LAX  $58
33FE: A7 58        LAX  $58
3400: A7 58        LAX  $58
3402: A7 58        LAX  $58
3404: A7 58        LAX  $58
3406: A7 58        LAX  $58
3408: A7 58        LAX  $58
340A: A7 58        LAX  $58
340C: A7 58        LAX  $58
340E: A7 5D        LAX  $5D
3410: FF 50 87     ISB  $8750,X
3413: 58           CLI  
3414: 6C 58 A7     JMP  ($A758)
3417: 58           CLI  
3418: A7 58        LAX  $58
341A: A7 58        LAX  $58
341C: A7 58        LAX  $58
341E: A7 58        LAX  $58
3420: A7 58        LAX  $58
3422: A7 58        LAX  $58
3424: A7 58        LAX  $58
3426: A7 58        LAX  $58
3428: A7 58        LAX  $58
342A: A7 58        LAX  $58
342C: A7 58        LAX  $58
342E: A7 58        LAX  $58
3430: A7 58        LAX  $58
3432: A7 58        LAX  $58
3434: A7 58        LAX  $58
3436: A7 58        LAX  $58
3438: A7 58        LAX  $58
343A: A7 58        LAX  $58
343C: A7 58        LAX  $58
343E: A7 58        LAX  $58
3440: A7 58        LAX  $58
3442: A7 58        LAX  $58
3444: A7 58        LAX  $58
3446: A7 58        LAX  $58
3448: A7 58        LAX  $58
344A: A7 58        LAX  $58
344C: A7 58        LAX  $58
344E: A7 58        LAX  $58
3450: FF 50 A7     ISB  $A750,X
3453: 58           CLI  
3454: A7 00        LAX  $00
3456: FF 00 FF     ISB  $FF00,X
3459: 00           BRK  
345A: FF 00 FF     ISB  $FF00,X
345D: 00           BRK  
345E: FF 00 FF     ISB  $FF00,X
3461: 00           BRK  
3462: FF 00 FF     ISB  $FF00,X
3465: A5 FF        LDA  $FF
3467: 00           BRK  
3468: FF 00 FF     ISB  $FF00,X
346B: 00           BRK  
346C: FF 00 FD     ISB  $FD00,X
346F: 00           BRK  
3470: FF 00 FF     ISB  $FF00,X
3473: 00           BRK  
3474: FF 00 FF     ISB  $FF00,X
3477: 00           BRK  
3478: FF 00 FF     ISB  $FF00,X
347B: 00           BRK  
347C: FF 00 FF     ISB  $FF00,X
347F: 00           BRK  
3480: FF 00 FF     ISB  $FF00,X
3483: 00           BRK  
3484: FF 00 FF     ISB  $FF00,X
3487: 00           BRK  
3488: FF 00 FF     ISB  $FF00,X
348B: 00           BRK  
348C: FF 00 FF     ISB  $FF00,X
348F: 00           BRK  
3490: FB D9 FF     ISB  $FFD9,Y
3493: 58           CLI  
3494: F7 00        ISB  $00,X
3496: FF 00 FF     ISB  $FF00,X
3499: 00           BRK  
349A: FF 00 FF     ISB  $FF00,X
349D: 00           BRK  
349E: FF 00 FF     ISB  $FF00,X
34A1: 00           BRK  
34A2: FF 00 FF     ISB  $FF00,X
34A5: 00           BRK  
34A6: FF 00 FF     ISB  $FF00,X
34A9: 00           BRK  
34AA: FF 00 FF     ISB  $FF00,X
34AD: 00           BRK  
34AE: FF 00 FF     ISB  $FF00,X
34B1: 00           BRK  
34B2: FF 00 FF     ISB  $FF00,X
34B5: 00           BRK  
34B6: FF 00 FF     ISB  $FF00,X
34B9: 00           BRK  
34BA: FF 00 FF     ISB  $FF00,X
34BD: 00           BRK  
34BE: FF 00 FF     ISB  $FF00,X
34C1: 00           BRK  
34C2: FF 00 FF     ISB  $FF00,X
34C5: 00           BRK  
34C6: FF 00 FF     ISB  $FF00,X
34C9: 00           BRK  
34CA: FF 00 FF     ISB  $FF00,X
34CD: 00           BRK  
34CE: FF 00 FF     ISB  $FF00,X
34D1: CF 05 58     DCP  $5805
34D4: A7 58        LAX  $58
34D6: A7 58        LAX  $58
34D8: A7 58        LAX  $58
34DA: A7 58        LAX  $58
34DC: A7 58        LAX  $58
34DE: A7 58        LAX  $58
34E0: A7 58        LAX  $58
34E2: FF 58 A7     ISB  $A758,X
34E5: 58           CLI  
34E6: A7 58        LAX  $58
34E8: A7 58        LAX  $58
34EA: A7 58        LAX  $58
34EC: A7 58        LAX  $58
34EE: FF 58 A7     ISB  $A758,X
34F1: 58           CLI  
34F2: A7 58        LAX  $58
34F4: A7 58        LAX  $58
34F6: A7 58        LAX  $58
34F8: A7 58        LAX  $58
34FA: A7 58        LAX  $58
34FC: A7 58        LAX  $58
34FE: A7 58        LAX  $58
3500: A7 58        LAX  $58
3502: A7 58        LAX  $58
3504: A7 58        LAX  $58
3506: A7 58        LAX  $58
3508: A7 58        LAX  $58
350A: A7 58        LAX  $58
350C: A7 5F        LAX  $5F
350E: FF 50 87     ISB  $8750,X
3511: 58           CLI  
3512: 6C 58 A7     JMP  ($A758)
3515: 58           CLI  
3516: A7 58        LAX  $58
3518: A7 58        LAX  $58
351A: A7 58        LAX  $58
351C: A7 58        LAX  $58
351E: A7 58        LAX  $58
3520: A7 58        LAX  $58
3522: A7 58        LAX  $58
3524: A7 58        LAX  $58
3526: A7 58        LAX  $58
3528: A7 58        LAX  $58
352A: A7 58        LAX  $58
352C: A7 58        LAX  $58
352E: A7 58        LAX  $58
3530: A7 58        LAX  $58
3532: A7 58        LAX  $58
3534: A7 58        LAX  $58
3536: A7 58        LAX  $58
3538: A7 58        LAX  $58
353A: A7 58        LAX  $58
353C: A7 58        LAX  $58
353E: A7 58        LAX  $58
3540: A7 58        LAX  $58
3542: A7 58        LAX  $58
3544: A7 58        LAX  $58
3546: A7 58        LAX  $58
3548: A7 58        LAX  $58
354A: A7 58        LAX  $58
354C: A7 58        LAX  $58
354E: FF 50 A7     ISB  $A750,X
3551: 58           CLI  
3552: A7 10        LAX  $10
3554: FF 00 FF     ISB  $FF00,X
3557: 00           BRK  
3558: FF 00 FF     ISB  $FF00,X
355B: 00           BRK  
355C: FF 00 FF     ISB  $FF00,X
355F: 00           BRK  
3560: FF 00 FF     ISB  $FF00,X
3563: A5 FF        LDA  $FF
3565: 00           BRK  
3566: FF 00 FF     ISB  $FF00,X
3569: 00           BRK  
356A: FF 00 FD     ISB  $FD00,X
356D: 00           BRK  
356E: FF 00 FF     ISB  $FF00,X
3571: 00           BRK  
3572: FF 00 FF     ISB  $FF00,X
3575: 00           BRK  
3576: FF 00 FF     ISB  $FF00,X
3579: 00           BRK  
357A: FF 00 FF     ISB  $FF00,X
357D: 00           BRK  
357E: FF 00 FF     ISB  $FF00,X
3581: 00           BRK  
3582: FF 00 FF     ISB  $FF00,X
3585: 00           BRK  
3586: FF 00 FF     ISB  $FF00,X
3589: 00           BRK  
358A: FF 00 FF     ISB  $FF00,X
358D: 00           BRK  
358E: FB D9 FF     ISB  $FFD9,Y
3591: 58           CLI  
3592: FF 00 FF     ISB  $FF00,X
3595: 00           BRK  
3596: FF 00 FF     ISB  $FF00,X
3599: 00           BRK  
359A: FF 00 FF     ISB  $FF00,X
359D: 00           BRK  
359E: FF 00 FF     ISB  $FF00,X
35A1: 00           BRK  
35A2: FF 00 FF     ISB  $FF00,X
35A5: 00           BRK  
35A6: FF 00 FF     ISB  $FF00,X
35A9: 00           BRK  
35AA: FF 00 FF     ISB  $FF00,X
35AD: 00           BRK  
35AE: FF 00 FF     ISB  $FF00,X
35B1: 00           BRK  
35B2: FF 00 FF     ISB  $FF00,X
35B5: 00           BRK  
35B6: FF 00 FF     ISB  $FF00,X
35B9: 00           BRK  
35BA: FF 00 FF     ISB  $FF00,X
35BD: 00           BRK  
35BE: FF 00 FF     ISB  $FF00,X
35C1: 00           BRK  
35C2: FF 00 FF     ISB  $FF00,X
35C5: 00           BRK  
35C6: FF 00 FF     ISB  $FF00,X
35C9: 00           BRK  
35CA: FF 00 FF     ISB  $FF00,X
35CD: 00           BRK  
35CE: FF CF 05     ISB  $05CF,X
35D1: 58           CLI  
35D2: A7 58        LAX  $58
35D4: A7 58        LAX  $58
35D6: A7 58        LAX  $58
35D8: A7 58        LAX  $58
35DA: A7 58        LAX  $58
35DC: A7 58        LAX  $58
35DE: A7 58        LAX  $58
35E0: FF 58 A7     ISB  $A758,X
35E3: 58           CLI  
35E4: A7 58        LAX  $58
35E6: A7 58        LAX  $58
35E8: A7 58        LAX  $58
35EA: A7 58        LAX  $58
35EC: FF 58 A7     ISB  $A758,X
35EF: 58           CLI  
35F0: A7 58        LAX  $58
35F2: A7 58        LAX  $58
35F4: A7 58        LAX  $58
35F6: A7 58        LAX  $58
35F8: A7 58        LAX  $58
35FA: A7 58        LAX  $58
35FC: A7 58        LAX  $58
35FE: A7 58        LAX  $58
3600: A7 58        LAX  $58
3602: A7 58        LAX  $58
3604: A7 58        LAX  $58
3606: A7 58        LAX  $58
3608: A7 58        LAX  $58
360A: A7 5A        LAX  $5A
360C: FF 50 87     ISB  $8750,X
360F: 58           CLI  
3610: 6C 58 A7     JMP  ($A758)
3613: 58           CLI  
3614: A7 58        LAX  $58
3616: A7 58        LAX  $58
3618: A7 58        LAX  $58
361A: A7 58        LAX  $58
361C: A7 58        LAX  $58
361E: A7 58        LAX  $58
3620: A7 58        LAX  $58
3622: A7 58        LAX  $58
3624: A7 58        LAX  $58
3626: A7 58        LAX  $58
3628: A7 58        LAX  $58
362A: A7 58        LAX  $58
362C: A7 58        LAX  $58
362E: A7 58        LAX  $58
3630: A7 58        LAX  $58
3632: A7 58        LAX  $58
3634: A7 58        LAX  $58
3636: A7 58        LAX  $58
3638: A7 58        LAX  $58
363A: A7 58        LAX  $58
363C: A7 58        LAX  $58
363E: A7 58        LAX  $58
3640: A7 58        LAX  $58
3642: A7 58        LAX  $58
3644: A7 58        LAX  $58
3646: A7 58        LAX  $58
3648: A7 58        LAX  $58
364A: A7 58        LAX  $58
364C: FF 50 A7     ISB  $A750,X
364F: 58           CLI  
3650: A7 00        LAX  $00
3652: FF 00 FF     ISB  $FF00,X
3655: 00           BRK  
3656: FF 00 FF     ISB  $FF00,X
3659: 00           BRK  
365A: FF 00 FF     ISB  $FF00,X
365D: 00           BRK  
365E: FF 00 FF     ISB  $FF00,X
3661: A5 FF        LDA  $FF
3663: 00           BRK  
3664: FF 00 FF     ISB  $FF00,X
3667: 00           BRK  
3668: FF 00 FD     ISB  $FD00,X
366B: 00           BRK  
366C: FF 00 FF     ISB  $FF00,X
366F: 00           BRK  
3670: FF 00 FF     ISB  $FF00,X
3673: 00           BRK  
3674: FF 00 FF     ISB  $FF00,X
3677: 00           BRK  
3678: FF 00 FF     ISB  $FF00,X
367B: 00           BRK  
367C: FF 00 FF     ISB  $FF00,X
367F: 00           BRK  
3680: FF 00 FF     ISB  $FF00,X
3683: 00           BRK  
3684: FF 00 FF     ISB  $FF00,X
3687: 00           BRK  
3688: FF 00 FF     ISB  $FF00,X
368B: 00           BRK  
368C: FB D9 FF     ISB  $FFD9,Y
368F: 58           CLI  
3690: FF 00 FF     ISB  $FF00,X
3693: 00           BRK  
3694: FF 00 FF     ISB  $FF00,X
3697: 00           BRK  
3698: FF 00 FF     ISB  $FF00,X
369B: 00           BRK  
369C: FF 00 FF     ISB  $FF00,X
369F: 00           BRK  
36A0: FF 00 FF     ISB  $FF00,X
36A3: 00           BRK  
36A4: FF 00 FF     ISB  $FF00,X
36A7: 00           BRK  
36A8: FF 00 FF     ISB  $FF00,X
36AB: 00           BRK  
36AC: FF 00 FF     ISB  $FF00,X
36AF: 00           BRK  
36B0: FF 00 FF     ISB  $FF00,X
36B3: 00           BRK  
36B4: FF 00 FF     ISB  $FF00,X
36B7: 00           BRK  
36B8: FF 00 FF     ISB  $FF00,X
36BB: 00           BRK  
36BC: FF 00 FF     ISB  $FF00,X
36BF: 00           BRK  
36C0: FF 00 FF     ISB  $FF00,X
36C3: 00           BRK  
36C4: FF 00 FF     ISB  $FF00,X
36C7: 00           BRK  
36C8: FF 00 FF     ISB  $FF00,X
36CB: 00           BRK  
36CC: FF CF 05     ISB  $05CF,X
36CF: 58           CLI  
36D0: A7 58        LAX  $58
36D2: A7 58        LAX  $58
36D4: A7 58        LAX  $58
36D6: A7 58        LAX  $58
36D8: A7 58        LAX  $58
36DA: A7 58        LAX  $58
36DC: A7 58        LAX  $58
36DE: FF 58 A7     ISB  $A758,X
36E1: 58           CLI  
36E2: A7 58        LAX  $58
36E4: A7 58        LAX  $58
36E6: A7 58        LAX  $58
36E8: A7 58        LAX  $58
36EA: FF 58 A7     ISB  $A758,X
36ED: 58           CLI  
36EE: A7 58        LAX  $58
36F0: A7 58        LAX  $58
36F2: A7 58        LAX  $58
36F4: A7 58        LAX  $58
36F6: A7 58        LAX  $58
36F8: A7 58        LAX  $58
36FA: A7 58        LAX  $58
36FC: A7 58        LAX  $58
36FE: A7 58        LAX  $58
3700: A7 58        LAX  $58
3702: A7 58        LAX  $58
3704: A7 58        LAX  $58
3706: A7 58        LAX  $58
3708: A7 DA        LAX  $DA
370A: FF 58 87     ISB  $8758,X
370D: 58           CLI  
370E: 6C 58 A7     JMP  ($A758)
3711: 58           CLI  
3712: A7 58        LAX  $58
3714: A7 58        LAX  $58
3716: A7 58        LAX  $58
3718: A7 58        LAX  $58
371A: A7 58        LAX  $58
371C: A7 58        LAX  $58
371E: A7 58        LAX  $58
3720: A7 58        LAX  $58
3722: A7 58        LAX  $58
3724: A7 58        LAX  $58
3726: A7 58        LAX  $58
3728: A7 58        LAX  $58
372A: A7 58        LAX  $58
372C: A7 58        LAX  $58
372E: A7 58        LAX  $58
3730: A7 58        LAX  $58
3732: A7 58        LAX  $58
3734: A7 58        LAX  $58
3736: A7 58        LAX  $58
3738: A7 58        LAX  $58
373A: A7 58        LAX  $58
373C: A7 58        LAX  $58
373E: A7 58        LAX  $58
3740: A7 58        LAX  $58
3742: A7 58        LAX  $58
3744: A7 58        LAX  $58
3746: A7 58        LAX  $58
3748: A7 58        LAX  $58
374A: FF 58 A7     ISB  $A758,X
374D: 58           CLI  
374E: A7 10        LAX  $10
3750: FF 00 FF     ISB  $FF00,X
3753: 00           BRK  
3754: FF 00 FF     ISB  $FF00,X
3757: 00           BRK  
3758: FF 00 FF     ISB  $FF00,X
375B: 00           BRK  
375C: FF 00 FF     ISB  $FF00,X
375F: A5 FF        LDA  $FF
3761: 00           BRK  
3762: FF 00 FF     ISB  $FF00,X
3765: 00           BRK  
3766: FF 00 FD     ISB  $FD00,X
3769: 00           BRK  
376A: FF 00 FF     ISB  $FF00,X
376D: 00           BRK  
376E: FF 00 FF     ISB  $FF00,X
3771: 00           BRK  
3772: FF 00 FF     ISB  $FF00,X
3775: 00           BRK  
3776: FF 00 FF     ISB  $FF00,X
3779: 00           BRK  
377A: FF 00 FF     ISB  $FF00,X
377D: 00           BRK  
377E: FF 00 FF     ISB  $FF00,X
3781: 00           BRK  
3782: FF 00 FF     ISB  $FF00,X
3785: 00           BRK  
3786: FF 00 FF     ISB  $FF00,X
3789: 00           BRK  
378A: FB D9 FF     ISB  $FFD9,Y
378D: 58           CLI  
378E: FF 00 FF     ISB  $FF00,X
3791: 00           BRK  
3792: FF 00 FF     ISB  $FF00,X
3795: 00           BRK  
3796: FF 00 FF     ISB  $FF00,X
3799: 00           BRK  
379A: FF 00 FF     ISB  $FF00,X
379D: 00           BRK  
379E: FF 00 FF     ISB  $FF00,X
37A1: 00           BRK  
37A2: FF 00 FF     ISB  $FF00,X
37A5: 00           BRK  
37A6: FF 00 FF     ISB  $FF00,X
37A9: 00           BRK  
37AA: FF 00 FF     ISB  $FF00,X
37AD: 00           BRK  
37AE: FF 00 FF     ISB  $FF00,X
37B1: 00           BRK  
37B2: FF 00 FF     ISB  $FF00,X
37B5: 00           BRK  
37B6: FF 00 FF     ISB  $FF00,X
37B9: 00           BRK  
37BA: FF 00 FF     ISB  $FF00,X
37BD: 00           BRK  
37BE: FF 00 FF     ISB  $FF00,X
37C1: 00           BRK  
37C2: FF 00 FF     ISB  $FF00,X
37C5: 00           BRK  
37C6: FF 00 FF     ISB  $FF00,X
37C9: 00           BRK  
37CA: FF CF 04     ISB  $04CF,X
37CD: 58           CLI  
37CE: 00           BRK  
37CF: CD 58 A7     CMP  $A758
37D2: 58           CLI  
37D3: A7 58        LAX  $58
37D5: A7 58        LAX  $58
37D7: A7 58        LAX  $58
37D9: A7 58        LAX  $58
37DB: A7 58        LAX  $58
37DD: FF 58 A7     ISB  $A758,X
37E0: 58           CLI  
37E1: A7 58        LAX  $58
37E3: A7 58        LAX  $58
37E5: A7 58        LAX  $58
37E7: A7 58        LAX  $58
37E9: FF 58 A7     ISB  $A758,X
37EC: 58           CLI  
37ED: A7 58        LAX  $58
37EF: A7 58        LAX  $58
37F1: A7 58        LAX  $58
37F3: A7 58        LAX  $58
37F5: A7 58        LAX  $58
37F7: A7 58        LAX  $58
37F9: A7 58        LAX  $58
37FB: A7 58        LAX  $58
37FD: A7 58        LAX  $58
37FF: A7 58        LAX  $58
3801: A7 58        LAX  $58
3803: A7 58        LAX  $58
3805: A7 58        LAX  $58
3807: A7 DF        LAX  $DF
3809: FF 50 87     ISB  $8750,X
380C: 58           CLI  
380D: 6C 58 A7     JMP  ($A758)
3810: 58           CLI  
3811: A7 58        LAX  $58
3813: A7 58        LAX  $58
3815: A7 58        LAX  $58
3817: A7 58        LAX  $58
3819: A7 58        LAX  $58
381B: A7 58        LAX  $58
381D: A7 58        LAX  $58
381F: A7 58        LAX  $58
3821: A7 58        LAX  $58
3823: A7 58        LAX  $58
3825: A7 58        LAX  $58
3827: A7 58        LAX  $58
3829: A7 58        LAX  $58
382B: A7 58        LAX  $58
382D: A7 58        LAX  $58
382F: A7 58        LAX  $58
3831: A7 58        LAX  $58
3833: A7 58        LAX  $58
3835: A7 58        LAX  $58
3837: A7 58        LAX  $58
3839: A7 58        LAX  $58
383B: A7 58        LAX  $58
383D: A7 58        LAX  $58
383F: A7 58        LAX  $58
3841: A7 58        LAX  $58
3843: A7 58        LAX  $58
3845: A7 58        LAX  $58
3847: A7 58        LAX  $58
3849: FF 50 A7     ISB  $A750,X
384C: 58           CLI  
384D: A7 10        LAX  $10
384F: FF 00 FF     ISB  $FF00,X
3852: 00           BRK  
3853: FF 00 FF     ISB  $FF00,X
3856: 00           BRK  
3857: FF 00 FF     ISB  $FF00,X
385A: 00           BRK  
385B: FF 00 F7     ISB  $F700,X
385E: A5 FF        LDA  $FF
3860: 00           BRK  
3861: FF 00 FF     ISB  $FF00,X
3864: 00           BRK  
3865: FF 00 FD     ISB  $FD00,X
3868: 00           BRK  
3869: F7 00        ISB  $00,X
386B: FF 00 FF     ISB  $FF00,X
386E: 00           BRK  
386F: FF 00 FF     ISB  $FF00,X
3872: 00           BRK  
3873: FF 00 FF     ISB  $FF00,X
3876: 00           BRK  
3877: FF 00 FF     ISB  $FF00,X
387A: 00           BRK  
387B: FF 00 FF     ISB  $FF00,X
387E: 00           BRK  
387F: FF 00 FF     ISB  $FF00,X
3882: 00           BRK  
3883: FF 00 FF     ISB  $FF00,X
3886: 00           BRK  
3887: FF 00 FB     ISB  $FB00,X
388A: D9 FF 58     CMP  $58FF,Y
388D: F7 00        ISB  $00,X
388F: FF 00 FF     ISB  $FF00,X
3892: 00           BRK  
3893: FF 00 FF     ISB  $FF00,X
3896: 00           BRK  
3897: FF 00 FF     ISB  $FF00,X
389A: 00           BRK  
389B: FF 00 FF     ISB  $FF00,X
389E: 00           BRK  
389F: FF 00 FF     ISB  $FF00,X
38A2: 00           BRK  
38A3: FF 00 FF     ISB  $FF00,X
38A6: 00           BRK  
38A7: FF 00 FF     ISB  $FF00,X
38AA: 00           BRK  
38AB: FF 00 FF     ISB  $FF00,X
38AE: 00           BRK  
38AF: FF 00 FF     ISB  $FF00,X
38B2: 00           BRK  
38B3: FF 00 FF     ISB  $FF00,X
38B6: 00           BRK  
38B7: FF 00 FF     ISB  $FF00,X
38BA: 00           BRK  
38BB: FF 00 FF     ISB  $FF00,X
38BE: 00           BRK  
38BF: FF 00 FF     ISB  $FF00,X
38C2: 00           BRK  
38C3: FF 00 FF     ISB  $FF00,X
38C6: 00           BRK  
38C7: FF 00 FF     ISB  $FF00,X
38CA: CF 05 58     DCP  $5805
38CD: A7 58        LAX  $58
38CF: A7 58        LAX  $58
38D1: A7 58        LAX  $58
38D3: A7 58        LAX  $58
38D5: A7 58        LAX  $58
38D7: A7 58        LAX  $58
38D9: A7 58        LAX  $58
38DB: FF 58 A7     ISB  $A758,X
38DE: 58           CLI  
38DF: A7 58        LAX  $58
38E1: A7 58        LAX  $58
38E3: A7 58        LAX  $58
38E5: A7 58        LAX  $58
38E7: FF 58 A7     ISB  $A758,X
38EA: 58           CLI  
38EB: A7 58        LAX  $58
38ED: A7 58        LAX  $58
38EF: A7 58        LAX  $58
38F1: A7 58        LAX  $58
38F3: A7 58        LAX  $58
38F5: A7 58        LAX  $58
38F7: A7 58        LAX  $58
38F9: A7 58        LAX  $58
38FB: A7 58        LAX  $58
38FD: A7 58        LAX  $58
38FF: A7 58        LAX  $58
3901: A7 58        LAX  $58
3903: A7 58        LAX  $58
3905: A7 5B        LAX  $5B
3907: FF 58 87     ISB  $8758,X
390A: 58           CLI  
390B: 6C 58 A7     JMP  ($A758)
390E: 58           CLI  
390F: A7 58        LAX  $58
3911: A7 58        LAX  $58
3913: A7 58        LAX  $58
3915: A7 58        LAX  $58
3917: A7 58        LAX  $58
3919: A7 58        LAX  $58
391B: A7 58        LAX  $58
391D: A7 58        LAX  $58
391F: A7 58        LAX  $58
3921: A7 58        LAX  $58
3923: A7 58        LAX  $58
3925: A7 58        LAX  $58
3927: A7 58        LAX  $58
3929: A7 58        LAX  $58
392B: A7 58        LAX  $58
392D: A7 58        LAX  $58
392F: A7 58        LAX  $58
3931: A7 58        LAX  $58
3933: A7 58        LAX  $58
3935: A7 58        LAX  $58
3937: A7 58        LAX  $58
3939: A7 58        LAX  $58
393B: A7 58        LAX  $58
393D: A7 58        LAX  $58
393F: A7 58        LAX  $58
3941: A7 58        LAX  $58
3943: A7 58        LAX  $58
3945: A7 58        LAX  $58
3947: FF 58 A7     ISB  $A758,X
394A: 58           CLI  
394B: A7 00        LAX  $00
394D: FF 00 FF     ISB  $FF00,X
3950: 00           BRK  
3951: FF 00 FF     ISB  $FF00,X
3954: 00           BRK  
3955: FF 00 FF     ISB  $FF00,X
3958: 00           BRK  
3959: FF 00 FF     ISB  $FF00,X
395C: A5 FF        LDA  $FF
395E: 00           BRK  
395F: FF 00 FF     ISB  $FF00,X
3962: 00           BRK  
3963: FF 00 FD     ISB  $FD00,X
3966: 00           BRK  
3967: FF 00 FF     ISB  $FF00,X
396A: 00           BRK  
396B: FF 00 FF     ISB  $FF00,X
396E: 00           BRK  
396F: FF 00 FF     ISB  $FF00,X
3972: 00           BRK  
3973: FF 00 FF     ISB  $FF00,X
3976: 00           BRK  
3977: FF 00 FF     ISB  $FF00,X
397A: 00           BRK  
397B: FF 00 FF     ISB  $FF00,X
397E: 00           BRK  
397F: FF 00 FF     ISB  $FF00,X
3982: 00           BRK  
3983: FF 00 FF     ISB  $FF00,X
3986: 00           BRK  
3987: FB D9 FF     ISB  $FFD9,Y
398A: 58           CLI  
398B: FF 00 FF     ISB  $FF00,X
398E: 00           BRK  
398F: FF 00 FF     ISB  $FF00,X
3992: 00           BRK  
3993: FF 00 FF     ISB  $FF00,X
3996: 00           BRK  
3997: FF 00 FF     ISB  $FF00,X
399A: 00           BRK  
399B: FF 00 FF     ISB  $FF00,X
399E: 00           BRK  
399F: FF 00 FF     ISB  $FF00,X
39A2: 00           BRK  
39A3: FF 00 FF     ISB  $FF00,X
39A6: 00           BRK  
39A7: FF 00 FF     ISB  $FF00,X
39AA: 00           BRK  
39AB: FF 00 FF     ISB  $FF00,X
39AE: 00           BRK  
39AF: FF 00 FF     ISB  $FF00,X
39B2: 00           BRK  
39B3: FF 00 FF     ISB  $FF00,X
39B6: 00           BRK  
39B7: FF 00 FF     ISB  $FF00,X
39BA: 00           BRK  
39BB: FF 00 FF     ISB  $FF00,X
39BE: 00           BRK  
39BF: FF 00 FF     ISB  $FF00,X
39C2: 00           BRK  
39C3: FF 00 FF     ISB  $FF00,X
39C6: 00           BRK  
39C7: FF CF 05     ISB  $05CF,X
39CA: 58           CLI  
39CB: A7 58        LAX  $58
39CD: A7 58        LAX  $58
39CF: A7 58        LAX  $58
39D1: A7 58        LAX  $58
39D3: A7 58        LAX  $58
39D5: A7 58        LAX  $58
39D7: A7 58        LAX  $58
39D9: FF 58 A7     ISB  $A758,X
39DC: 58           CLI  
39DD: A7 58        LAX  $58
39DF: A7 58        LAX  $58
39E1: A7 58        LAX  $58
39E3: A7 58        LAX  $58
39E5: FF 58 A7     ISB  $A758,X
39E8: 58           CLI  
39E9: A7 58        LAX  $58
39EB: A7 58        LAX  $58
39ED: A7 58        LAX  $58
39EF: A7 58        LAX  $58
39F1: A7 58        LAX  $58
39F3: A7 58        LAX  $58
39F5: A7 58        LAX  $58
39F7: A7 58        LAX  $58
39F9: A7 58        LAX  $58
39FB: A7 58        LAX  $58
39FD: A7 58        LAX  $58
39FF: A7 58        LAX  $58
3A01: A7 58        LAX  $58
3A03: A7 5B        LAX  $5B
3A05: FF 58 87     ISB  $8758,X
3A08: 58           CLI  
3A09: 6C 58 A7     JMP  ($A758)
3A0C: 58           CLI  
3A0D: A7 58        LAX  $58
3A0F: A7 58        LAX  $58
3A11: A7 58        LAX  $58
3A13: A7 58        LAX  $58
3A15: A7 58        LAX  $58
3A17: A7 58        LAX  $58
3A19: A7 58        LAX  $58
3A1B: A7 58        LAX  $58
3A1D: A7 58        LAX  $58
3A1F: A7 58        LAX  $58
3A21: A7 58        LAX  $58
3A23: A7 58        LAX  $58
3A25: A7 58        LAX  $58
3A27: A7 58        LAX  $58
3A29: A7 58        LAX  $58
3A2B: A7 58        LAX  $58
3A2D: A7 58        LAX  $58
3A2F: A7 58        LAX  $58
3A31: A7 58        LAX  $58
3A33: A7 58        LAX  $58
3A35: A7 58        LAX  $58
3A37: A7 58        LAX  $58
3A39: A7 58        LAX  $58
3A3B: A7 58        LAX  $58
3A3D: A7 58        LAX  $58
3A3F: A7 58        LAX  $58
3A41: A7 58        LAX  $58
3A43: A7 58        LAX  $58
3A45: FF 58 A7     ISB  $A758,X
3A48: 58           CLI  
3A49: A7 10        LAX  $10
3A4B: FF 00 FF     ISB  $FF00,X
3A4E: 00           BRK  
3A4F: FF 00 FF     ISB  $FF00,X
3A52: 00           BRK  
3A53: FF 00 FF     ISB  $FF00,X
3A56: 00           BRK  
3A57: FF 00 FF     ISB  $FF00,X
3A5A: A5 FF        LDA  $FF
3A5C: 00           BRK  
3A5D: FF 00 FF     ISB  $FF00,X
3A60: 00           BRK  
3A61: FF 00 FD     ISB  $FD00,X
3A64: 00           BRK  
3A65: FF 00 FF     ISB  $FF00,X
3A68: 00           BRK  
3A69: FF 00 FF     ISB  $FF00,X
3A6C: 00           BRK  
3A6D: FF 00 FF     ISB  $FF00,X
3A70: 00           BRK  
3A71: FF 00 FF     ISB  $FF00,X
3A74: 00           BRK  
3A75: FF 00 FF     ISB  $FF00,X
3A78: 00           BRK  
3A79: FF 00 FF     ISB  $FF00,X
3A7C: 00           BRK  
3A7D: FF 00 FF     ISB  $FF00,X
3A80: 00           BRK  
3A81: FF 00 FF     ISB  $FF00,X
3A84: 00           BRK  
3A85: FB D9 FF     ISB  $FFD9,Y
3A88: 58           CLI  
3A89: FF 00 FF     ISB  $FF00,X
3A8C: 00           BRK  
3A8D: FF 00 FF     ISB  $FF00,X
3A90: 00           BRK  
3A91: FF 00 FF     ISB  $FF00,X
3A94: 00           BRK  
3A95: FF 00 FF     ISB  $FF00,X
3A98: 00           BRK  
3A99: FF 00 FF     ISB  $FF00,X
3A9C: 00           BRK  
3A9D: FF 00 FF     ISB  $FF00,X
3AA0: 00           BRK  
3AA1: FF 00 FF     ISB  $FF00,X
3AA4: 00           BRK  
3AA5: FF 00 FF     ISB  $FF00,X
3AA8: 00           BRK  
3AA9: FF 00 FF     ISB  $FF00,X
3AAC: 00           BRK  
3AAD: FF 00 FF     ISB  $FF00,X
3AB0: 00           BRK  
3AB1: FF 00 FF     ISB  $FF00,X
3AB4: 00           BRK  
3AB5: FF 00 FF     ISB  $FF00,X
3AB8: 00           BRK  
3AB9: FF 00 FF     ISB  $FF00,X
3ABC: 00           BRK  
3ABD: FF 00 FF     ISB  $FF00,X
3AC0: 00           BRK  
3AC1: FF 00 FF     ISB  $FF00,X
3AC4: 00           BRK  
3AC5: FF CF 05     ISB  $05CF,X
3AC8: 58           CLI  
3AC9: A7 58        LAX  $58
3ACB: A7 58        LAX  $58
3ACD: A7 58        LAX  $58
3ACF: A7 58        LAX  $58
3AD1: A7 58        LAX  $58
3AD3: A7 58        LAX  $58
3AD5: A7 58        LAX  $58
3AD7: FF 58 A7     ISB  $A758,X
3ADA: 58           CLI  
3ADB: A7 58        LAX  $58
3ADD: A7 58        LAX  $58
3ADF: A7 58        LAX  $58
3AE1: A7 58        LAX  $58
3AE3: FF 58 A7     ISB  $A758,X
3AE6: 58           CLI  
3AE7: A7 58        LAX  $58
3AE9: A7 58        LAX  $58
3AEB: A7 58        LAX  $58
3AED: A7 58        LAX  $58
3AEF: A7 58        LAX  $58
3AF1: A7 58        LAX  $58
3AF3: A7 58        LAX  $58
3AF5: A7 58        LAX  $58
3AF7: A7 58        LAX  $58
3AF9: A7 58        LAX  $58
3AFB: A7 58        LAX  $58
3AFD: A7 58        LAX  $58
3AFF: A7 58        LAX  $58
3B01: A7 58        LAX  $58
3B03: FF 58 87     ISB  $8758,X
3B06: 58           CLI  
3B07: 6C 58 A7     JMP  ($A758)
3B0A: 58           CLI  
3B0B: A7 58        LAX  $58
3B0D: A7 58        LAX  $58
3B0F: A7 58        LAX  $58
3B11: A7 58        LAX  $58
3B13: A7 58        LAX  $58
3B15: A7 58        LAX  $58
3B17: A7 58        LAX  $58
3B19: A7 58        LAX  $58
3B1B: A7 58        LAX  $58
3B1D: A7 58        LAX  $58
3B1F: A7 58        LAX  $58
3B21: A7 58        LAX  $58
3B23: A7 58        LAX  $58
3B25: A7 58        LAX  $58
3B27: A7 58        LAX  $58
3B29: A7 58        LAX  $58
3B2B: A7 58        LAX  $58
3B2D: A7 58        LAX  $58
3B2F: A7 58        LAX  $58
3B31: A7 58        LAX  $58
3B33: A7 58        LAX  $58
3B35: A7 58        LAX  $58
3B37: A7 58        LAX  $58
3B39: A7 58        LAX  $58
3B3B: A7 58        LAX  $58
3B3D: A7 58        LAX  $58
3B3F: A7 58        LAX  $58
3B41: A7 58        LAX  $58
3B43: FF 58 A7     ISB  $A758,X
3B46: 58           CLI  
3B47: A7 10        LAX  $10
3B49: FF 00 FF     ISB  $FF00,X
3B4C: 00           BRK  
3B4D: FF 00 FF     ISB  $FF00,X
3B50: 00           BRK  
3B51: FF 00 FF     ISB  $FF00,X
3B54: 00           BRK  
3B55: FF 00 FF     ISB  $FF00,X
3B58: A5 FF        LDA  $FF
3B5A: 00           BRK  
3B5B: FF 00 FF     ISB  $FF00,X
3B5E: 00           BRK  
3B5F: FF 00 F9     ISB  $F900,X
3B62: 00           BRK  
3B63: FF 00 FF     ISB  $FF00,X
3B66: 00           BRK  
3B67: FF 00 FF     ISB  $FF00,X
3B6A: 00           BRK  
3B6B: FF 00 FF     ISB  $FF00,X
3B6E: 00           BRK  
3B6F: FF 00 FF     ISB  $FF00,X
3B72: 00           BRK  
3B73: FF 00 FF     ISB  $FF00,X
3B76: 00           BRK  
3B77: FF 00 FF     ISB  $FF00,X
3B7A: 00           BRK  
3B7B: FF 00 FF     ISB  $FF00,X
3B7E: 00           BRK  
3B7F: FF 00 FF     ISB  $FF00,X
3B82: 00           BRK  
3B83: FB D9 FF     ISB  $FFD9,Y
3B86: 58           CLI  
3B87: FF 00 FF     ISB  $FF00,X
3B8A: 00           BRK  
3B8B: FF 00 FF     ISB  $FF00,X
3B8E: 00           BRK  
3B8F: FF 00 FF     ISB  $FF00,X
3B92: 00           BRK  
3B93: FF 00 FF     ISB  $FF00,X
3B96: 00           BRK  
3B97: FF 00 FF     ISB  $FF00,X
3B9A: 00           BRK  
3B9B: FF 00 FF     ISB  $FF00,X
3B9E: 00           BRK  
3B9F: FF 00 FF     ISB  $FF00,X
3BA2: 00           BRK  
3BA3: FF 00 FF     ISB  $FF00,X
3BA6: 00           BRK  
3BA7: FF 00 FF     ISB  $FF00,X
3BAA: 00           BRK  
3BAB: FF 00 FF     ISB  $FF00,X
3BAE: 00           BRK  
3BAF: FF 00 FF     ISB  $FF00,X
3BB2: 00           BRK  
3BB3: FF 00 FF     ISB  $FF00,X
3BB6: 00           BRK  
3BB7: FF 00 FF     ISB  $FF00,X
3BBA: 00           BRK  
3BBB: FF 00 FF     ISB  $FF00,X
3BBE: 00           BRK  
3BBF: FF 00 FF     ISB  $FF00,X
3BC2: 00           BRK  
3BC3: FF CF 04     ISB  $04CF,X
3BC6: 58           CLI  
3BC7: 48           PHA  
3BC8: A7 58        LAX  $58
3BCA: A7 58        LAX  $58
3BCC: A7 58        LAX  $58
3BCE: A7 58        LAX  $58
3BD0: A7 58        LAX  $58
3BD2: A7 58        LAX  $58
3BD4: A7 58        LAX  $58
3BD6: FF 58 A7     ISB  $A758,X
3BD9: 58           CLI  
3BDA: A7 58        LAX  $58
3BDC: A7 58        LAX  $58
3BDE: A7 58        LAX  $58
3BE0: A7 58        LAX  $58
3BE2: FF 58 A7     ISB  $A758,X
3BE5: 58           CLI  
3BE6: A7 58        LAX  $58
3BE8: A7 58        LAX  $58
3BEA: A7 58        LAX  $58
3BEC: A7 58        LAX  $58
3BEE: A7 58        LAX  $58
3BF0: A7 58        LAX  $58
3BF2: A7 58        LAX  $58
3BF4: A7 58        LAX  $58
3BF6: A7 58        LAX  $58
3BF8: A7 58        LAX  $58
3BFA: A7 58        LAX  $58
3BFC: A7 58        LAX  $58
3BFE: A7 58        LAX  $58
3C00: A7 DB        LAX  $DB
3C02: FF 50 87     ISB  $8750,X
3C05: 58           CLI  
3C06: 6C 58 A7     JMP  ($A758)
3C09: 58           CLI  
3C0A: A7 58        LAX  $58
3C0C: A7 58        LAX  $58
3C0E: A7 58        LAX  $58
3C10: A7 58        LAX  $58
3C12: A7 58        LAX  $58
3C14: A7 58        LAX  $58
3C16: A7 58        LAX  $58
3C18: A7 58        LAX  $58
3C1A: A7 58        LAX  $58
3C1C: A7 58        LAX  $58
3C1E: A7 58        LAX  $58
3C20: A7 58        LAX  $58
3C22: A7 58        LAX  $58
3C24: A7 58        LAX  $58
3C26: A7 58        LAX  $58
3C28: A7 58        LAX  $58
3C2A: A7 58        LAX  $58
3C2C: A7 58        LAX  $58
3C2E: A7 58        LAX  $58
3C30: A7 58        LAX  $58
3C32: A7 58        LAX  $58
3C34: A7 58        LAX  $58
3C36: A7 58        LAX  $58
3C38: A7 58        LAX  $58
3C3A: A7 58        LAX  $58
3C3C: A7 58        LAX  $58
3C3E: A7 58        LAX  $58
3C40: A7 58        LAX  $58
3C42: FF 50 A7     ISB  $A750,X
3C45: 58           CLI  
3C46: A7 00        LAX  $00
3C48: FF 00 FF     ISB  $FF00,X
3C4B: 00           BRK  
3C4C: FF 00 FF     ISB  $FF00,X
3C4F: 00           BRK  
3C50: FF 00 FF     ISB  $FF00,X
3C53: 00           BRK  
3C54: FF 00 FF     ISB  $FF00,X
3C57: A5 FF        LDA  $FF
3C59: 00           BRK  
3C5A: FF 00 FF     ISB  $FF00,X
3C5D: 00           BRK  
3C5E: FF 00 FD     ISB  $FD00,X
3C61: 00           BRK  
3C62: FF 00 FF     ISB  $FF00,X
3C65: 00           BRK  
3C66: FF 00 FF     ISB  $FF00,X
3C69: 00           BRK  
3C6A: FF 00 FF     ISB  $FF00,X
3C6D: 00           BRK  
3C6E: FF 00 FF     ISB  $FF00,X
3C71: 00           BRK  
3C72: FF 00 FF     ISB  $FF00,X
3C75: 00           BRK  
3C76: FF 00 FF     ISB  $FF00,X
3C79: 00           BRK  
3C7A: FF 00 FF     ISB  $FF00,X
3C7D: 00           BRK  
3C7E: FF 00 FF     ISB  $FF00,X
3C81: 00           BRK  
3C82: BB D9 FF     LAS  $FFD9,Y
3C85: 58           CLI  
3C86: FF 00 FF     ISB  $FF00,X
3C89: 00           BRK  
3C8A: FF 00 FF     ISB  $FF00,X
3C8D: 00           BRK  
3C8E: FF 00 FF     ISB  $FF00,X
3C91: 00           BRK  
3C92: FF 00 FF     ISB  $FF00,X
3C95: 00           BRK  
3C96: FF 00 FF     ISB  $FF00,X
3C99: 00           BRK  
3C9A: FF 00 FF     ISB  $FF00,X
3C9D: 00           BRK  
3C9E: FF 00 FF     ISB  $FF00,X
3CA1: 00           BRK  
3CA2: FF 00 FF     ISB  $FF00,X
3CA5: 00           BRK  
3CA6: FF 00 FF     ISB  $FF00,X
3CA9: 00           BRK  
3CAA: FF 00 FF     ISB  $FF00,X
3CAD: 00           BRK  
3CAE: FF 00 FF     ISB  $FF00,X
3CB1: 00           BRK  
3CB2: FF 00 FF     ISB  $FF00,X
3CB5: 00           BRK  
3CB6: FF 00 FF     ISB  $FF00,X
3CB9: 00           BRK  
3CBA: FF 00 FF     ISB  $FF00,X
3CBD: 00           BRK  
3CBE: FF 00 FF     ISB  $FF00,X
3CC1: 00           BRK  
3CC2: FF CF 04     ISB  $04CF,X
3CC5: 58           CLI  
3CC6: 48           PHA  
3CC7: A7 58        LAX  $58
3CC9: A7 58        LAX  $58
3CCB: A7 58        LAX  $58
3CCD: A7 58        LAX  $58
3CCF: A7 58        LAX  $58
3CD1: A7 58        LAX  $58
3CD3: A7 58        LAX  $58
3CD5: FF 58 A7     ISB  $A758,X
3CD8: 58           CLI  
3CD9: A7 58        LAX  $58
3CDB: A7 58        LAX  $58
3CDD: A7 58        LAX  $58
3CDF: A7 58        LAX  $58
3CE1: FF 58 A7     ISB  $A758,X
3CE4: 58           CLI  
3CE5: A7 58        LAX  $58
3CE7: A7 58        LAX  $58
3CE9: A7 58        LAX  $58
3CEB: A7 58        LAX  $58
3CED: A7 58        LAX  $58
3CEF: A7 58        LAX  $58
3CF1: A7 58        LAX  $58
3CF3: A7 58        LAX  $58
3CF5: A7 58        LAX  $58
3CF7: A7 58        LAX  $58
3CF9: A7 58        LAX  $58
3CFB: A7 58        LAX  $58
3CFD: A7 58        LAX  $58
3CFF: A7 D9        LAX  $D9
3D01: FF 58 87     ISB  $8758,X
3D04: 58           CLI  
3D05: 6C 58 A7     JMP  ($A758)
3D08: 58           CLI  
3D09: A7 58        LAX  $58
3D0B: A7 58        LAX  $58
3D0D: A7 58        LAX  $58
3D0F: A7 58        LAX  $58
3D11: A7 58        LAX  $58
3D13: A7 58        LAX  $58
3D15: A7 58        LAX  $58
3D17: A7 58        LAX  $58
3D19: A7 58        LAX  $58
3D1B: A7 58        LAX  $58
3D1D: A7 58        LAX  $58
3D1F: A7 58        LAX  $58
3D21: A7 58        LAX  $58
3D23: A7 58        LAX  $58
3D25: A7 58        LAX  $58
3D27: A7 58        LAX  $58
3D29: A7 58        LAX  $58
3D2B: A7 58        LAX  $58
3D2D: A7 58        LAX  $58
3D2F: A7 58        LAX  $58
3D31: A7 58        LAX  $58
3D33: A7 58        LAX  $58
3D35: A7 58        LAX  $58
3D37: A7 58        LAX  $58
3D39: A7 58        LAX  $58
3D3B: A7 58        LAX  $58
3D3D: A7 58        LAX  $58
3D3F: A7 58        LAX  $58
3D41: FF 58 A7     ISB  $A758,X
3D44: 58           CLI  
3D45: A7 10        LAX  $10
3D47: FF 00 FF     ISB  $FF00,X
3D4A: 00           BRK  
3D4B: FF 00 FF     ISB  $FF00,X
3D4E: 00           BRK  
3D4F: FF 00 FF     ISB  $FF00,X
3D52: 00           BRK  
3D53: FF 00 FF     ISB  $FF00,X
3D56: A5 FF        LDA  $FF
3D58: 00           BRK  
3D59: FF 00 FF     ISB  $FF00,X
3D5C: 00           BRK  
3D5D: FF 00 FD     ISB  $FD00,X
3D60: 00           BRK  
3D61: FF 00 FF     ISB  $FF00,X
3D64: 00           BRK  
3D65: FF 00 FF     ISB  $FF00,X
3D68: 00           BRK  
3D69: FF 00 FF     ISB  $FF00,X
3D6C: 00           BRK  
3D6D: FF 00 FF     ISB  $FF00,X
3D70: 00           BRK  
3D71: FF 00 FF     ISB  $FF00,X
3D74: 00           BRK  
3D75: FF 00 FF     ISB  $FF00,X
3D78: 00           BRK  
3D79: FF 00 FF     ISB  $FF00,X
3D7C: 00           BRK  
3D7D: FF 00 FF     ISB  $FF00,X
3D80: 00           BRK  
3D81: FB D9 FF     ISB  $FFD9,Y
3D84: 58           CLI  
3D85: FF 00 FF     ISB  $FF00,X
3D88: 00           BRK  
3D89: FF 00 FF     ISB  $FF00,X
3D8C: 00           BRK  
3D8D: FF 00 FF     ISB  $FF00,X
3D90: 00           BRK  
3D91: FF 00 FF     ISB  $FF00,X
3D94: 00           BRK  
3D95: FF 00 FF     ISB  $FF00,X
3D98: 00           BRK  
3D99: FF 00 FF     ISB  $FF00,X
3D9C: 00           BRK  
3D9D: FF 00 FF     ISB  $FF00,X
3DA0: 00           BRK  
3DA1: FF 00 FF     ISB  $FF00,X
3DA4: 00           BRK  
3DA5: FF 00 FF     ISB  $FF00,X
3DA8: 00           BRK  
3DA9: FF 00 FF     ISB  $FF00,X
3DAC: 00           BRK  
3DAD: FF 00 FF     ISB  $FF00,X
3DB0: 00           BRK  
3DB1: FF 00 FF     ISB  $FF00,X
3DB4: 00           BRK  
3DB5: FF 00 FF     ISB  $FF00,X
3DB8: 00           BRK  
3DB9: FF 00 FF     ISB  $FF00,X
3DBC: 00           BRK  
3DBD: FF 00 FF     ISB  $FF00,X
3DC0: 00           BRK  
3DC1: FF CF 04     ISB  $04CF,X
3DC4: 58           CLI  
3DC5: 48           PHA  
3DC6: A7 58        LAX  $58
3DC8: A7 58        LAX  $58
3DCA: A7 58        LAX  $58
3DCC: A7 58        LAX  $58
3DCE: A7 58        LAX  $58
3DD0: A7 58        LAX  $58
3DD2: A7 58        LAX  $58
3DD4: FF 58 A7     ISB  $A758,X
3DD7: 58           CLI  
3DD8: A7 58        LAX  $58
3DDA: A7 58        LAX  $58
3DDC: A7 58        LAX  $58
3DDE: A7 58        LAX  $58
3DE0: FF 58 A7     ISB  $A758,X
3DE3: 58           CLI  
3DE4: A7 58        LAX  $58
3DE6: A7 58        LAX  $58
3DE8: A7 58        LAX  $58
3DEA: A7 58        LAX  $58
3DEC: A7 58        LAX  $58
3DEE: A7 58        LAX  $58
3DF0: A7 58        LAX  $58
3DF2: A7 58        LAX  $58
3DF4: A7 58        LAX  $58
3DF6: A7 58        LAX  $58
3DF8: A7 58        LAX  $58
3DFA: A7 58        LAX  $58
3DFC: A7 58        LAX  $58
3DFE: A7 DD        LAX  $DD
3E00: FF 58 87     ISB  $8758,X
3E03: 58           CLI  
3E04: 6C 58 A7     JMP  ($A758)
3E07: 58           CLI  
3E08: A7 58        LAX  $58
3E0A: A7 58        LAX  $58
3E0C: A7 58        LAX  $58
3E0E: A7 58        LAX  $58
3E10: A7 58        LAX  $58
3E12: A7 58        LAX  $58
3E14: A7 58        LAX  $58
3E16: A7 58        LAX  $58
3E18: A7 58        LAX  $58
3E1A: A7 58        LAX  $58
3E1C: A7 58        LAX  $58
3E1E: A7 58        LAX  $58
3E20: A7 58        LAX  $58
3E22: A7 58        LAX  $58
3E24: A7 58        LAX  $58
3E26: A7 58        LAX  $58
3E28: A7 58        LAX  $58
3E2A: A7 58        LAX  $58
3E2C: A7 58        LAX  $58
3E2E: A7 58        LAX  $58
3E30: A7 58        LAX  $58
3E32: A7 58        LAX  $58
3E34: A7 58        LAX  $58
3E36: A7 58        LAX  $58
3E38: A7 58        LAX  $58
3E3A: A7 58        LAX  $58
3E3C: A7 58        LAX  $58
3E3E: A7 58        LAX  $58
3E40: FF 58 A7     ISB  $A758,X
3E43: 58           CLI  
3E44: A7 00        LAX  $00
3E46: FF 00 FF     ISB  $FF00,X
3E49: 00           BRK  
3E4A: FF 00 FF     ISB  $FF00,X
3E4D: 00           BRK  
3E4E: FF 00 FF     ISB  $FF00,X
3E51: 00           BRK  
3E52: FF 00 FF     ISB  $FF00,X
3E55: A5 FF        LDA  $FF
3E57: 00           BRK  
3E58: FF 00 FF     ISB  $FF00,X
3E5B: 00           BRK  
3E5C: FF 00 FD     ISB  $FD00,X
3E5F: 00           BRK  
3E60: FF 00 FF     ISB  $FF00,X
3E63: 00           BRK  
3E64: FF 00 FF     ISB  $FF00,X
3E67: 00           BRK  
3E68: FF 00 FF     ISB  $FF00,X
3E6B: 00           BRK  
3E6C: FF 00 FF     ISB  $FF00,X
3E6F: 00           BRK  
3E70: FF 00 FF     ISB  $FF00,X
3E73: 00           BRK  
3E74: FF 00 FF     ISB  $FF00,X
3E77: 00           BRK  
3E78: FF 00 FF     ISB  $FF00,X
3E7B: 00           BRK  
3E7C: FF 00 FF     ISB  $FF00,X
3E7F: 00           BRK  
3E80: BB D9 FF     LAS  $FFD9,Y
3E83: 58           CLI  
3E84: FF 00 FF     ISB  $FF00,X
3E87: 00           BRK  
3E88: FF 00 FF     ISB  $FF00,X
3E8B: 00           BRK  
3E8C: FF 00 FF     ISB  $FF00,X
3E8F: 00           BRK  
3E90: FF 00 FF     ISB  $FF00,X
3E93: 00           BRK  
3E94: FF 00 FF     ISB  $FF00,X
3E97: 00           BRK  
3E98: FF 00 FF     ISB  $FF00,X
3E9B: 00           BRK  
3E9C: FF 00 FF     ISB  $FF00,X
3E9F: 00           BRK  
3EA0: FF 00 FF     ISB  $FF00,X
3EA3: 00           BRK  
3EA4: FF 00 FF     ISB  $FF00,X
3EA7: 00           BRK  
3EA8: FF 00 FF     ISB  $FF00,X
3EAB: 00           BRK  
3EAC: FF 00 FF     ISB  $FF00,X
3EAF: 00           BRK  
3EB0: FF 00 FF     ISB  $FF00,X
3EB3: 00           BRK  
3EB4: FF 00 FF     ISB  $FF00,X
3EB7: 00           BRK  
3EB8: FF 00 FF     ISB  $FF00,X
3EBB: 00           BRK  
3EBC: FF 00 FF     ISB  $FF00,X
3EBF: 00           BRK  
3EC0: FF CF 05     ISB  $05CF,X
3EC3: 58           CLI  
3EC4: A7 58        LAX  $58
3EC6: A7 58        LAX  $58
3EC8: A7 58        LAX  $58
3ECA: A7 58        LAX  $58
3ECC: A7 58        LAX  $58
3ECE: A7 58        LAX  $58
3ED0: A7 58        LAX  $58
3ED2: FF 58 A7     ISB  $A758,X
3ED5: 58           CLI  
3ED6: A7 58        LAX  $58
3ED8: A7 58        LAX  $58
3EDA: A7 58        LAX  $58
3EDC: A7 58        LAX  $58
3EDE: FF 58 A7     ISB  $A758,X
3EE1: 58           CLI  
3EE2: A7 58        LAX  $58
3EE4: A7 58        LAX  $58
3EE6: A7 58        LAX  $58
3EE8: A7 58        LAX  $58
3EEA: A7 58        LAX  $58
3EEC: A7 58        LAX  $58
3EEE: A7 58        LAX  $58
3EF0: A7 58        LAX  $58
3EF2: A7 58        LAX  $58
3EF4: A7 58        LAX  $58
3EF6: A7 58        LAX  $58
3EF8: A7 58        LAX  $58
3EFA: A7 58        LAX  $58
3EFC: A7 DE        LAX  $DE
3EFE: FF 58 87     ISB  $8758,X
3F01: 58           CLI  
3F02: 6C 58 A7     JMP  ($A758)
3F05: 58           CLI  
3F06: A7 58        LAX  $58
3F08: A7 58        LAX  $58
3F0A: A7 58        LAX  $58
3F0C: A7 58        LAX  $58
3F0E: A7 58        LAX  $58
3F10: A7 58        LAX  $58
3F12: A7 58        LAX  $58
3F14: A7 58        LAX  $58
3F16: A7 58        LAX  $58
3F18: A7 58        LAX  $58
3F1A: A7 58        LAX  $58
3F1C: A7 58        LAX  $58
3F1E: A7 58        LAX  $58
3F20: A7 58        LAX  $58
3F22: A7 58        LAX  $58
3F24: A7 58        LAX  $58
3F26: A7 58        LAX  $58
3F28: A7 58        LAX  $58
3F2A: A7 58        LAX  $58
3F2C: A7 58        LAX  $58
3F2E: A7 58        LAX  $58
3F30: A7 58        LAX  $58
3F32: A7 58        LAX  $58
3F34: A7 58        LAX  $58
3F36: A7 58        LAX  $58
3F38: A7 58        LAX  $58
3F3A: A7 58        LAX  $58
3F3C: A7 58        LAX  $58
3F3E: FF 58 A7     ISB  $A758,X
3F41: 58           CLI  
3F42: A7 10        LAX  $10
3F44: FF 00 FF     ISB  $FF00,X
3F47: 00           BRK  
3F48: FF 00 FF     ISB  $FF00,X
3F4B: 00           BRK  
3F4C: FF 00 FF     ISB  $FF00,X
3F4F: 00           BRK  
3F50: FF 00 FF     ISB  $FF00,X
3F53: A5 FF        LDA  $FF
3F55: 00           BRK  
3F56: FF 00 FF     ISB  $FF00,X
3F59: 00           BRK  
3F5A: FF 00 FD     ISB  $FD00,X
3F5D: 00           BRK  
3F5E: FF 00 FF     ISB  $FF00,X
3F61: 00           BRK  
3F62: FF 00 FF     ISB  $FF00,X
3F65: 00           BRK  
3F66: FF 00 FF     ISB  $FF00,X
3F69: 00           BRK  
3F6A: FF 00 FF     ISB  $FF00,X
3F6D: 00           BRK  
3F6E: FF 00 FF     ISB  $FF00,X
3F71: 00           BRK  
3F72: FF 00 FF     ISB  $FF00,X
3F75: 00           BRK  
3F76: FF 00 FF     ISB  $FF00,X
3F79: 00           BRK  
3F7A: FF 00 FF     ISB  $FF00,X
3F7D: 00           BRK  
3F7E: BB D9 FF     LAS  $FFD9,Y
3F81: 58           CLI  
3F82: FF 00 FF     ISB  $FF00,X
3F85: 00           BRK  
3F86: FF 00 FF     ISB  $FF00,X
3F89: 00           BRK  
3F8A: FF 00 FF     ISB  $FF00,X
3F8D: 00           BRK  
3F8E: FF 00 FF     ISB  $FF00,X
3F91: 00           BRK  
3F92: FF 00 FF     ISB  $FF00,X
3F95: 00           BRK  
3F96: FF 00 FF     ISB  $FF00,X
3F99: 00           BRK  
3F9A: FF 00 FF     ISB  $FF00,X
3F9D: 00           BRK  
3F9E: FF 00 FF     ISB  $FF00,X
3FA1: 00           BRK  
3FA2: FF 00 FF     ISB  $FF00,X
3FA5: 00           BRK  
3FA6: FF 00 FF     ISB  $FF00,X
3FA9: 00           BRK  
3FAA: FF 00 FF     ISB  $FF00,X
3FAD: 00           BRK  
3FAE: FF 00 FF     ISB  $FF00,X
3FB1: 00           BRK  
3FB2: FF 00 FF     ISB  $FF00,X
3FB5: 00           BRK  
3FB6: FF 00 FF     ISB  $FF00,X
3FB9: 00           BRK  
3FBA: FF 00 FF     ISB  $FF00,X
3FBD: 00           BRK  
3FBE: FF CF 05     ISB  $05CF,X
3FC1: 58           CLI  
3FC2: A7 58        LAX  $58
3FC4: A7 58        LAX  $58
3FC6: A7 58        LAX  $58
3FC8: A7 58        LAX  $58
3FCA: A7 58        LAX  $58
3FCC: A7 58        LAX  $58
3FCE: A7 58        LAX  $58
3FD0: FF 58 A7     ISB  $A758,X
3FD3: 58           CLI  
3FD4: A7 58        LAX  $58
3FD6: A7 58        LAX  $58
3FD8: A7 58        LAX  $58
3FDA: A7 58        LAX  $58
3FDC: FF 58 A7     ISB  $A758,X
3FDF: 58           CLI  
3FE0: A7 58        LAX  $58
3FE2: A7 58        LAX  $58
3FE4: A7 58        LAX  $58
3FE6: A7 58        LAX  $58
3FE8: A7 58        LAX  $58
3FEA: A7 58        LAX  $58
3FEC: A7 58        LAX  $58
3FEE: A7 58        LAX  $58
3FF0: A7 58        LAX  $58
3FF2: A7 58        LAX  $58
3FF4: A7 58        LAX  $58
3FF6: A7 58        LAX  $58
3FF8: A7 58        LAX  $58
3FFA: A7 78        LAX  $78
3FFC: FF 50 A7     ISB  $A750,X
3FFF: 58           CLI  
4000: 6C 58 A7     JMP  ($A758)
4003: 58           CLI  
4004: A7 58        LAX  $58
4006: A7 58        LAX  $58
4008: A7 58        LAX  $58
400A: A7 58        LAX  $58
400C: A7 58        LAX  $58
400E: A7 58        LAX  $58
4010: A7 58        LAX  $58
4012: A7 58        LAX  $58
4014: A7 58        LAX  $58
4016: A7 58        LAX  $58
4018: A7 58        LAX  $58
401A: A7 58        LAX  $58
401C: A7 58        LAX  $58
401E: A7 58        LAX  $58
4020: A7 58        LAX  $58
4022: A7 58        LAX  $58
4024: A7 58        LAX  $58
4026: A7 58        LAX  $58
4028: A7 58        LAX  $58
402A: A7 58        LAX  $58
402C: A7 58        LAX  $58
402E: A7 58        LAX  $58
4030: A7 58        LAX  $58
4032: A7 58        LAX  $58
4034: A7 58        LAX  $58
4036: A7 58        LAX  $58
4038: A7 58        LAX  $58
403A: A7 58        LAX  $58
403C: FF 50 A7     ISB  $A750,X
403F: 58           CLI  
4040: A7 10        LAX  $10
4042: FF 00 FF     ISB  $FF00,X
4045: 00           BRK  
4046: FF 00 FF     ISB  $FF00,X
4049: 00           BRK  
404A: FF 00 FF     ISB  $FF00,X
404D: 00           BRK  
404E: FF 00 FF     ISB  $FF00,X
4051: A5 FF        LDA  $FF
4053: 00           BRK  
4054: FF 00 FF     ISB  $FF00,X
4057: 00           BRK  
4058: FF 00 F9     ISB  $F900,X
405B: 00           BRK  
405C: FF 00 FF     ISB  $FF00,X
405F: 00           BRK  
4060: FF 00 FF     ISB  $FF00,X
4063: 00           BRK  
4064: FF 00 FF     ISB  $FF00,X
4067: 00           BRK  
4068: FF 00 FF     ISB  $FF00,X
406B: 00           BRK  
406C: FF 00 FF     ISB  $FF00,X
406F: 00           BRK  
4070: FF 00 FF     ISB  $FF00,X
4073: 00           BRK  
4074: FF 00 FF     ISB  $FF00,X
4077: 00           BRK  
4078: FF 00 FF     ISB  $FF00,X
407B: 00           BRK  
407C: FB D9 FF     ISB  $FFD9,Y
407F: 58           CLI  
4080: FF 00 FF     ISB  $FF00,X
4083: 00           BRK  
4084: FF 00 FF     ISB  $FF00,X
4087: 00           BRK  
4088: FF 00 FF     ISB  $FF00,X
408B: 00           BRK  
408C: FF 00 FF     ISB  $FF00,X
408F: 00           BRK  
4090: FF 00 FF     ISB  $FF00,X
4093: 00           BRK  
4094: FF 00 FF     ISB  $FF00,X
4097: 00           BRK  
4098: FF 00 FF     ISB  $FF00,X
409B: 00           BRK  
409C: FF 00 FF     ISB  $FF00,X
409F: 00           BRK  
40A0: FF 00 FF     ISB  $FF00,X
40A3: 00           BRK  
40A4: FF 00 FF     ISB  $FF00,X
40A7: 00           BRK  
40A8: FF 00 FF     ISB  $FF00,X
40AB: 00           BRK  
40AC: FF 00 FF     ISB  $FF00,X
40AF: 00           BRK  
40B0: FF 00 FF     ISB  $FF00,X
40B3: 00           BRK  
40B4: FF 00 FF     ISB  $FF00,X
40B7: 00           BRK  
40B8: FF 00 FF     ISB  $FF00,X
40BB: 00           BRK  
40BC: FF CF 04     ISB  $04CF,X
40BF: 58           CLI  
40C0: BF 42 0F     LAX  $0F42,Y
40C3: 00           BRK  
40C4: 00           BRK  
40C5: 3F 00 00     RLA  $0000,X
40C8: FF 00 00     ISB  $0000,X
40CB: FF 00 00     ISB  $0000,X
40CE: F7 00        ISB  $00,X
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
40DF: 03 56        SLO  ($56,X)
40E1: 00           BRK  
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
40FD: 03 5F        SLO  ($5F,X)
40FF: 00           BRK  
4100: F0 00        BEQ  $4102
4102: 00           BRK  
4103: FC 00 00     NOP  $0000,X
4106: 5C 00 00     NOP  $0000,X
4109: 7C 00 00     NOP  $0000,X
410C: 57 00        SRE  $00,X
410E: 00           BRK  
410F: 75 00        ADC  $00,X
4111: 00           BRK  
4112: 7F 00 00     RRA  $0000,X
4115: 5C 00 00     NOP  $0000,X
4118: B0 00        BCS  $411A
411A: 00           BRK  
411B: B0 C0        BCS  $40DD
411D: 00           BRK  
411E: AC 70 00     LDY  $0070
4121: AF 50 00     LAX  $0050
4124: AF 70 00     LAX  $0070
4127: AD 70 00     LDA  $0070
412A: AD 70 00     LDA  $0070
412D: B5 C0        LDA  $C0,X
412F: 00           BRK  
4130: A7 00        LAX  $00
4132: 00           BRK  
4133: 97 00        SAX  $00,Y
4135: 00           BRK  
4136: 9C 00 00     SHY  $0000,X
4139: B0 00        BCS  $413B
413B: 00           BRK  
413C: F0 BF        BEQ  $40FD
413E: 05 0F        ORA  $0F
4140: 00           BRK  
4141: 00           BRK  
4142: 3F 00 00     RLA  $0000,X
4145: FF 00 00     ISB  $0000,X
4148: FF 00 00     ISB  $0000,X
414B: F7 00        ISB  $00,X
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
4162: 03 56        SLO  ($56,X)
4164: 00           BRK  
4165: 03 56        SLO  ($56,X)
4167: 00           BRK  
4168: 0D 5A 00     ORA  $005A
416B: 0D 7A 00     ORA  $007A
416E: 0D 6A 00     ORA  $006A
4171: 0D 5A 00     ORA  $005A
4174: 03 56        SLO  ($56,X)
4176: 00           BRK  
4177: 03 95        SLO  ($95,X)
4179: 00           BRK  
417A: 00           BRK  
417B: F5 00        SBC  $00,X
417D: F0 00        BEQ  $417F
417F: 00           BRK  
4180: FC 00 00     NOP  $0000,X
4183: 5C 00 00     NOP  $0000,X
4186: 7C 00 00     NOP  $0000,X
4189: 57 00        SRE  $00,X
418B: 00           BRK  
418C: 75 00        ADC  $00,X
418E: 00           BRK  
418F: 7F 00 00     RRA  $0000,X
4192: 5C 00 00     NOP  $0000,X
4195: B0 00        BCS  $4197
4197: 00           BRK  
4198: B0 00        BCS  $419A
419A: 00           BRK  
419B: AC 00 00     LDY  $0000
419E: AC F0 00     LDY  $00F0
41A1: AF 5C 00     LAX  $005C
41A4: AF 5C 00     LAX  $005C
41A7: AD 5C 00     LDA  $005C
41AA: B5 70        LDA  $70,X
41AC: 00           BRK  
41AD: A5 C0        LDA  $C0
41AF: 00           BRK  
41B0: 97 00        SAX  $00,Y
41B2: 00           BRK  
41B3: 9C 00 00     SHY  $0000,X
41B6: B0 00        BCS  $41B8
41B8: 00           BRK  
41B9: F0 BF        BEQ  $417A
41BB: 05 0F        ORA  $0F
41BD: 00           BRK  
41BE: 00           BRK  
41BF: 3F 00 00     RLA  $0000,X
41C2: FF 00 00     ISB  $0000,X
41C5: FF 00 00     ISB  $0000,X
41C8: F7 00        ISB  $00,X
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
41E5: 03 56        SLO  ($56,X)
41E7: 00           BRK  
41E8: 03 56        SLO  ($56,X)
41EA: 00           BRK  
41EB: 03 5A        SLO  ($5A,X)
41ED: 00           BRK  
41EE: 03 56        SLO  ($56,X)
41F0: 00           BRK  
41F1: 03 55        SLO  ($55,X)
41F3: 00           BRK  
41F4: 00           BRK  
41F5: D5 00        CMP  $00,X
41F7: 00           BRK  
41F8: FD 00 F0     SBC  $F000,X
41FB: 00           BRK  
41FC: 00           BRK  
41FD: FC 00 00     NOP  $0000,X
4200: 5C 00 00     NOP  $0000,X
4203: 7C 00 00     NOP  $0000,X
4206: 57 00        SRE  $00,X
4208: 00           BRK  
4209: 75 00        ADC  $00,X
420B: 00           BRK  
420C: 7F 00 00     RRA  $0000,X
420F: 5C 00 00     NOP  $0000,X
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
422D: CF 01 BF     DCP  $BF01
4230: 00           BRK  
4231: 00           BRK  
4232: A5 C0        LDA  $C0
4234: 00           BRK  
4235: 55 C0        EOR  $C0,X
4237: 00           BRK  
4238: 5F BF 05     SRE  $05BF,X
423B: 0F 00 00     SLO  $0000
423E: 3F 00 00     RLA  $0000,X
4241: FF 00 00     ISB  $0000,X
4244: FF 00 00     ISB  $0000,X
4247: F7 00        ISB  $00,X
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
4277: 3F 00 F0     RLA  $F000,X
427A: 00           BRK  
427B: 00           BRK  
427C: FC 00 00     NOP  $0000,X
427F: 5C 00 00     NOP  $0000,X
4282: 7C 00 00     NOP  $0000,X
4285: 57 00        SRE  $00,X
4287: 00           BRK  
4288: 75 00        ADC  $00,X
428A: 00           BRK  
428B: 7F 00 00     RRA  $0000,X
428E: 5C 00 00     NOP  $0000,X
4291: B0 00        BCS  $4293
4293: 00           BRK  
4294: B0 00        BCS  $4296
4296: 00           BRK  
4297: AC 00 00     LDY  $0000
429A: AC 00 00     LDY  $0000
429D: AC 00 00     LDY  $0000
42A0: AC 00 00     LDY  $0000
42A3: 6F C0 00     RRA  $00C0
42A6: 6D C0 00     ADC  $00C0
42A9: 65 C0        ADC  $C0
42AB: 00           BRK  
42AC: 55 C0        EOR  $C0,X
42AE: 00           BRK  
42AF: 57 00        SRE  $00,X
42B1: 00           BRK  
42B2: 7C 00 00     NOP  $0000,X
42B5: F0 BF        BEQ  $4276
42B7: 05 03        ORA  $03
42B9: 00           BRK  
42BA: 00           BRK  
42BB: 0F 00 00     SLO  $0000
42BE: 3F 00 00     RLA  $0000,X
42C1: 3F 00 00     RLA  $0000,X
42C4: 3D 00 00     AND  $0000,X
42C7: 3D 00 00     AND  $0000,X
42CA: 3D 00 00     AND  $0000,X
42CD: 0D 00 00     ORA  $0000
42D0: 0E 00 00     ASL  $0000
42D3: 39 00 00     AND  $0000,Y
42D6: E9 00        SBC  #$00
42D8: 03 69        SLO  ($69,X)
42DA: 00           BRK  
42DB: 03 69        SLO  ($69,X)
42DD: 00           BRK  
42DE: 0D 69 00     ORA  $0069
42E1: 0D 6A 00     ORA  $006A
42E4: 35 6A        AND  $6A,X
42E6: 00           BRK  
42E7: 35 EA        AND  $EA,X
42E9: 00           BRK  
42EA: 0D EA 00     ORA  $00EA
42ED: 03 EA        SLO  ($EA,X)
42EF: 00           BRK  
42F0: 00           BRK  
42F1: EA           NOP  
42F2: 00           BRK  
42F3: 00           BRK  
42F4: FF 00 FC     ISB  $FC00,X
42F7: 00           BRK  
42F8: 00           BRK  
42F9: FF 00 00     ISB  $0000,X
42FC: D7 00        DCP  $00,X
42FE: 00           BRK  
42FF: DF 00 00     DCP  $0000,X
4302: D5 C0        CMP  $C0,X
4304: 00           BRK  
4305: 5D 40 00     EOR  $0040,X
4308: 5F C0 00     SRE  $00C0,X
430B: 57 00        SRE  $00,X
430D: 00           BRK  
430E: B0 00        BCS  $4310
4310: 00           BRK  
4311: 6C 00 00     JMP  ($0000)
4314: 6C 00 00     JMP  ($0000)
4317: 5C F0 00     NOP  $00F0,X
431A: 5F 5C 00     SRE  $005C,X
431D: 5F 5C 00     SRE  $005C,X
4320: 5D 5C 00     EOR  $005C,X
4323: 55 70        EOR  $70,X
4325: 00           BRK  
4326: 55 C0        EOR  $C0,X
4328: 00           BRK  
4329: 57 00        SRE  $00,X
432B: 00           BRK  
432C: 5C 00 00     NOP  $0000,X
432F: B0 00        BCS  $4331
4331: 00           BRK  
4332: F0 BF        BEQ  $42F3
4334: 05 03        ORA  $03
4336: 00           BRK  
4337: 00           BRK  
4338: 0F 00 00     SLO  $0000
433B: 3F 00 00     RLA  $0000,X
433E: 3F 00 00     RLA  $0000,X
4341: 3D 00 00     AND  $0000,X
4344: 3D 00 00     AND  $0000,X
4347: 3D 00 00     AND  $0000,X
434A: 0D 00 00     ORA  $0000
434D: 3A           NOP  
434E: 00           BRK  
434F: 00           BRK  
4350: E9 00        SBC  #$00
4352: 03 69        SLO  ($69,X)
4354: 00           BRK  
4355: 03 69        SLO  ($69,X)
4357: 00           BRK  
4358: 0D 6A 00     ORA  $006A
435B: 0D 6A 00     ORA  $006A
435E: 35 EA        AND  $EA,X
4360: 00           BRK  
4361: 35 EA        AND  $EA,X
4363: 00           BRK  
4364: 0D EA 00     ORA  $00EA
4367: 0D 6A 00     ORA  $006A
436A: 03 AA        SLO  ($AA,X)
436C: 00           BRK  
436D: 00           BRK  
436E: AA           TAX  
436F: 00           BRK  
4370: 00           BRK  
4371: FF 00 FC     ISB  $FC00,X
4374: 00           BRK  
4375: 00           BRK  
4376: FF 00 00     ISB  $0000,X
4379: D7 00        DCP  $00,X
437B: 00           BRK  
437C: DF 00 00     DCP  $0000,X
437F: D5 C0        CMP  $C0,X
4381: 00           BRK  
4382: 5D 40 00     EOR  $0040,X
4385: 5F C0 00     SRE  $00C0,X
4388: 57 00        SRE  $00,X
438A: 00           BRK  
438B: B0 C0        BCS  $434D
438D: 00           BRK  
438E: 6F 70 00     RRA  $0070
4391: 6D 70 00     ADC  $0070
4394: 5D 70 00     EOR  $0070,X
4397: 5D C0 00     EOR  $00C0,X
439A: 5D C0 00     EOR  $00C0,X
439D: 5D C0 00     EOR  $00C0,X
43A0: 55 00        EOR  $00,X
43A2: 00           BRK  
43A3: 97 00        SAX  $00,Y
43A5: 00           BRK  
43A6: BC 00 00     LDY  $0000,X
43A9: B0 00        BCS  $43AB
43AB: 00           BRK  
43AC: B0 00        BCS  $43AE
43AE: 00           BRK  
43AF: F0 BF        BEQ  $4370
43B1: 03 30        SLO  ($30,X)
43B3: 03 AE        SLO  ($AE,X)
43B5: FC 03 AF     NOP  $AF03,X
43B8: EC 03 AB     CPX  $AB03
43BB: E7 0D        ISB  $0D
43BD: 6B E5        ARR  #$E5
43BF: CD 5B ED     CMP  $ED5B
43C2: CD 5C CD     CMP  $CD5C
43C5: 75 70        ADC  $70,X
43C7: 03 55        SLO  ($55,X)
43C9: C0 03        CPY  #$03
43CB: 55 00        EOR  $00,X
43CD: 03 57        SLO  ($57,X)
43CF: 00           BRK  
43D0: 00           BRK  
43D1: DC 00 00     NOP  $0000,X
43D4: 30 BF        BMI  $4395
43D6: 1D AC 00     ORA  $00AC,X
43D9: 00           BRK  
43DA: A7 C0        LAX  $C0
43DC: 00           BRK  
43DD: 95 70        STA  $70,X
43DF: 00           BRK  
43E0: 95 70        STA  $70,X
43E2: 00           BRK  
43E3: 55 5C        EOR  $5C,X
43E5: 00           BRK  
43E6: F5 5C        SBC  $5C,X
43E8: 00           BRK  
43E9: 0F 57 00     SLO  $0057
43EC: 00           BRK  
43ED: D7 00        DCP  $00,X
43EF: 00           BRK  
43F0: D5 0F        CMP  $0F,X
43F2: 00           BRK  
43F3: 35 FB        AND  $FB,X
43F5: 00           BRK  
43F6: 35 6B        AND  $6B,X
43F8: 00           BRK  
43F9: 0E AC 00     ASL  $00AC
43FC: 0E B0 00     ASL  $00B0
43FF: 03 C0        SLO  ($C0,X)
4401: BF 18 EB     LAX  $EB18,Y
4404: 00           BRK  
4405: 00           BRK  
4406: EB 00        SBC  #$00
4408: 00           BRK  
4409: EB 03        SBC  #$03
440B: F3 6A        ISB  ($6A),Y
440D: 0E B3 5A     ASL  $5AB3
4410: 3A           NOP  
4411: B3 57        LAX  ($57),Y
4413: 3F 5F 57     RLA  $575F,X
4416: 00           BRK  
4417: 5F 57 00     SRE  $0057,X
441A: 57 5C        SRE  $5C,X
441C: 00           BRK  
441D: D5 5C        CMP  $5C,X
441F: 00           BRK  
4420: 35 70        AND  $70,X
4422: 00           BRK  
4423: 35 70        AND  $70,X
4425: 00           BRK  
4426: 0D C0 00     ORA  $00C0
4429: 03 BF        SLO  ($BF,X)
442B: 17 B0        SLO  $B0,X
442D: 00           BRK  
442E: 00           BRK  
442F: AC 00 00     LDY  $0000
4432: 97 00        SAX  $00,Y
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
4444: 03 5C        SLO  ($5C,X)
4446: 00           BRK  
4447: 03 5C        SLO  ($5C,X)
4449: 00           BRK  
444A: 03 5C        SLO  ($5C,X)
444C: 00           BRK  
444D: 00           BRK  
444E: D7 F0        DCP  $F0,X
4450: 00           BRK  
4451: D7 B0        DCP  $B0,X
4453: 00           BRK  
4454: DA           NOP  
4455: C0 00        CPY  #$00
4457: EB 00        SBC  #$00
4459: 00           BRK  
445A: 3C BF 12     NOP  $12BF,X
445D: EC EB 03     CPX  $03EB
4460: AC EB 0E     LDY  $0EEB
4463: 97 EB        SAX  $EB,Y
4465: 0F D5 AA     SLO  $AAD5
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
447B: 03 70        SLO  ($70,X)
447D: 00           BRK  
447E: 03 C0        SLO  ($C0,X)
4480: 00           BRK  
4481: 00           BRK  
4482: 03 00        SLO  ($00,X)
4484: 00           BRK  
4485: 03 00        SLO  ($00,X)
4487: 00           BRK  
4488: 03 00        SLO  ($00,X)
448A: 00           BRK  
448B: 03 00        SLO  ($00,X)
448D: 00           BRK  
448E: 03 BF        SLO  ($BF,X)
4490: 0D B0 00     ORA  $00B0
4493: 00           BRK  
4494: B0 00        BCS  $4496
4496: 00           BRK  
4497: B0 00        BCS  $4499
4499: 00           BRK  
449A: B0 00        BCS  $449C
449C: 00           BRK  
449D: 5C 00 00     NOP  $0000,X
44A0: 5C 00 00     NOP  $0000,X
44A3: 5C 00 00     NOP  $0000,X
44A6: 5C 00 00     NOP  $0000,X
44A9: 57 00        SRE  $00,X
44AB: 00           BRK  
44AC: 57 00        SRE  $00,X
44AE: 00           BRK  
44AF: 57 00        SRE  $00,X
44B1: 00           BRK  
44B2: D7 00        DCP  $00,X
44B4: 00           BRK  
44B5: 57 00        SRE  $00,X
44B7: 00           BRK  
44B8: 57 00        SRE  $00,X
44BA: 00           BRK  
44BB: 5C 00 00     NOP  $0000,X
44BE: 5C 00 00     NOP  $0000,X
44C1: 5F 00 00     SRE  $0000,X
44C4: EA           NOP  
44C5: C0 00        CPY  #$00
44C7: EA           NOP  
44C8: C0 BF        CPY  #$BF
44CA: 0A           ASL  A
44CB: EB 00        SBC  #$00
44CD: 00           BRK  
44CE: EB 00        SBC  #$00
44D0: 00           BRK  
44D1: EB 00        SBC  #$00
44D3: 00           BRK  
44D4: EA           NOP  
44D5: 00           BRK  
44D6: 0C E9 00     NOP  $00E9
44D9: 3B 75 00     RLA  $0075,Y
44DC: 39 5D 00     AND  $005D,Y
44DF: 39 55 00     AND  $0055,Y
44E2: 3B 55 00     RLA  $0055,Y
44E5: 38           SEC  
44E6: D5 00        CMP  $00,X
44E8: 38           SEC  
44E9: 3F 00 30     RLA  $3000,X
44EC: 03 00        SLO  ($00,X)
44EE: 00           BRK  
44EF: 0D 00 00     ORA  $0000
44F2: 0D 00 00     ORA  $0000
44F5: 05 00        ORA  $00
44F7: 00           BRK  
44F8: 35 00        AND  $00,X
44FA: 00           BRK  
44FB: 35 00        AND  $00,X
44FD: 00           BRK  
44FE: 3A           NOP  
44FF: 00           BRK  
4500: 00           BRK  
4501: 3A           NOP  
4502: BF 07 B0     LAX  $B007,Y
4505: 00           BRK  
4506: 00           BRK  
4507: B0 00        BCS  $4509
4509: 00           BRK  
450A: A0 00        LDY  #$00
450C: 00           BRK  
450D: 9C 00 00     SHY  $0000,X
4510: 5C 00 00     NOP  $0000,X
4513: 5C 00 00     NOP  $0000,X
4516: 57 00        SRE  $00,X
4518: 00           BRK  
4519: 57 00        SRE  $00,X
451B: 00           BRK  
451C: 57 00        SRE  $00,X
451E: 00           BRK  
451F: 57 00        SRE  $00,X
4521: 00           BRK  
4522: 5C 00 00     NOP  $0000,X
4525: 5C 00 00     NOP  $0000,X
4528: 5C 00 00     NOP  $0000,X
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
453D: EB 00        SBC  #$00
453F: 00           BRK  
4540: EB 00        SBC  #$00
4542: 00           BRK  
4543: EB 00        SBC  #$00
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
4561: D7 00        DCP  $00,X
4563: 03 5C        SLO  ($5C,X)
4565: 00           BRK  
4566: 03 5C        SLO  ($5C,X)
4568: 00           BRK  
4569: 03 70        SLO  ($70,X)
456B: 00           BRK  
456C: 0C 70 00     NOP  $0070
456F: 0E AC 00     ASL  $00AC
4572: 0E AB BF     ASL  $BFAB
4575: 07 B0        SLO  $B0
4577: 00           BRK  
4578: 00           BRK  
4579: B0 00        BCS  $457B
457B: 00           BRK  
457C: 9C 00 00     SHY  $0000,X
457F: 9C 00 00     SHY  $0000,X
4582: 57 00        SRE  $00,X
4584: 00           BRK  
4585: 57 00        SRE  $00,X
4587: 00           BRK  
4588: 55 C0        EOR  $C0,X
458A: 00           BRK  
458B: 55 C0        EOR  $C0,X
458D: 00           BRK  
458E: 57 00        SRE  $00,X
4590: 00           BRK  
4591: 5C 00 00     NOP  $0000,X
4594: 70 00        BVS  $4596
4596: 00           BRK  
4597: C0 00        CPY  #$00
4599: 00           BRK  
459A: C0 BF        CPY  #$BF
459C: 1C 03 EB     NOP  $EB03,X
459F: 00           BRK  
45A0: 03 AB        SLO  ($AB,X)
45A2: 00           BRK  
45A3: 03 AB        SLO  ($AB,X)
45A5: 00           BRK  
45A6: 00           BRK  
45A7: EA           NOP  
45A8: 00           BRK  
45A9: 03 55        SLO  ($55,X)
45AB: 00           BRK  
45AC: 03 55        SLO  ($55,X)
45AE: 00           BRK  
45AF: 03 57        SLO  ($57,X)
45B1: 00           BRK  
45B2: 03 57        SLO  ($57,X)
45B4: 00           BRK  
45B5: 03 5C        SLO  ($5C,X)
45B7: 00           BRK  
45B8: 03 5C        SLO  ($5C,X)
45BA: 00           BRK  
45BB: 0D 5C 00     ORA  $005C
45BE: 35 7E        AND  $7E,X
45C0: 00           BRK  
45C1: D5 73        CMP  $73,X
45C3: 00           BRK  
45C4: D5 C0        CMP  $C0,X
45C6: 03 57        SLO  ($57,X)
45C8: 00           BRK  
45C9: 03 AC        SLO  ($AC,X)
45CB: 00           BRK  
45CC: 03 AC        SLO  ($AC,X)
45CE: 00           BRK  
45CF: 00           BRK  
45D0: EB 00        SBC  #$00
45D2: 00           BRK  
45D3: 3B BF 08     RLA  $08BF,Y
45D6: B0 00        BCS  $45D8
45D8: 00           BRK  
45D9: BC 00 00     LDY  $0000,X
45DC: A7 00        LAX  $00
45DE: 00           BRK  
45DF: 95 C0        STA  $C0,X
45E1: 00           BRK  
45E2: 55 C0        EOR  $C0,X
45E4: 00           BRK  
45E5: D5 C0        CMP  $C0,X
45E7: 00           BRK  
45E8: D7 00        DCP  $00,X
45EA: 00           BRK  
45EB: 57 00        SRE  $00,X
45ED: 00           BRK  
45EE: 5C 00 00     NOP  $0000,X
45F1: 5C 00 00     NOP  $0000,X
45F4: 70 00        BVS  $45F6
45F6: 00           BRK  
45F7: B0 00        BCS  $45F9
45F9: 00           BRK  
45FA: AC 00 00     LDY  $0000
45FD: EC 00 00     CPX  $0000
4600: 30 BF        BMI  $45C1
4602: 1D 0F 00     ORA  $000F,X
4605: 00           BRK  
4606: 3F 00 00     RLA  $0000,X
4609: FF 00 00     ISB  $0000,X
460C: FF 00 00     ISB  $0000,X
460F: F7 00        ISB  $00,X
4611: F0 F5        BEQ  $4608
4613: 03 5C        SLO  ($5C,X)
4615: F5 0D        SBC  $0D,X
4617: 55 35        EOR  $35,X
4619: 0D D6 2B     ORA  $2BD6
461C: 35 FA        AND  $FA,X
461E: AD 37 0E     LDA  $0E37
4621: AD 17 0E     LDA  $0E17
4624: A9 DC        LDA  #$DC
4626: 3A           NOP  
4627: AA           TAX  
4628: 5C 3A AA     NOP  $AA3A,X
462B: FC 3A AA     NOP  $AA3A,X
462E: 00           BRK  
462F: 3A           NOP  
4630: AB 00        LAX  #$00
4632: 3A           NOP  
4633: AC 00 EA     LDY  $EA00
4636: B0 00        BCS  $4638
4638: FE CF 01     INC  $01CF,X
463B: BF BF 07     LAX  $07BF,Y
463E: F0 00        BEQ  $4640
4640: 00           BRK  
4641: FC 00 00     NOP  $0000,X
4644: 5C 00 00     NOP  $0000,X
4647: 7C 00 00     NOP  $0000,X
464A: 57 00        SRE  $00,X
464C: 00           BRK  
464D: 75 00        ADC  $00,X
464F: 00           BRK  
4650: 7F 00 00     RRA  $0000,X
4653: 5C 00 00     NOP  $0000,X
4656: 70 00        BVS  $4658
4658: 00           BRK  
4659: FF 03 C0     ISB  $C003,X
465C: 55 FD        EOR  $FD,X
465E: 70 55        BVS  $46B5
4660: 55 70        EOR  $70,X
4662: 55 57        EOR  $57,X
4664: C0 3F        CPY  #$3F
4666: FC BF 0C     NOP  $0CBF,X
4669: 03 FF        SLO  ($FF,X)
466B: 00           BRK  
466C: 0F 00 00     SLO  $0000
466F: EB FE        SBC  #$FE
4671: 00           BRK  
4672: E5 57        SBC  $57
4674: 03 55        SLO  ($55,X)
4676: 55 35        EOR  $35,X
4678: 55 55        EOR  $55,X
467A: E5 55        SBC  $55
467C: 56 E9        LSR  $E9,X
467E: FF AF EB     ISB  $EBAF,X
4681: 00           BRK  
4682: F0 3C        BEQ  $46C0
4684: BF 2A 55     LAX  $552A,Y
4687: FF FB 55     ISB  $55FB,X
468A: 55 6B        EOR  $6B,X
468C: D5 55        CMP  $55,X
468E: 6C D7 57     JMP  ($57D7)
4691: EC 70 30     CPX  $3070
4694: 30 BF        BMI  $4655
4696: 31 58        AND  ($58),Y
4698: A7 58        LAX  $58
469A: A7 58        LAX  $58
469C: A7 58        LAX  $58
469E: A7 58        LAX  $58
46A0: A7 58        LAX  $58
46A2: A7 58        LAX  $58
46A4: A7 58        LAX  $58
46A6: A7 58        LAX  $58
46A8: A7 58        LAX  $58
46AA: A7 58        LAX  $58
46AC: A7 58        LAX  $58
46AE: A7 58        LAX  $58
46B0: A7 58        LAX  $58
46B2: A7 58        LAX  $58
46B4: A7 58        LAX  $58
46B6: A7 58        LAX  $58
46B8: A7 58        LAX  $58
46BA: A7 58        LAX  $58
46BC: A7 58        LAX  $58
46BE: A7 58        LAX  $58
46C0: A7 58        LAX  $58
46C2: A7 58        LAX  $58
46C4: A7 58        LAX  $58
46C6: A7 58        LAX  $58
46C8: A7 58        LAX  $58
46CA: A7 58        LAX  $58
46CC: A7 58        LAX  $58
46CE: A7 58        LAX  $58
46D0: A7 58        LAX  $58
46D2: FF 58 A7     ISB  $A758,X
46D5: 58           CLI  
46D6: A7 00        LAX  $00
46D8: FF 00 FF     ISB  $FF00,X
46DB: 00           BRK  
46DC: FF 00 FF     ISB  $FF00,X
46DF: 00           BRK  
46E0: FF 00 FF     ISB  $FF00,X
46E3: 00           BRK  
46E4: FF 00 FF     ISB  $FF00,X
46E7: A5 FF        LDA  $FF
46E9: 00           BRK  
46EA: FF 00 FF     ISB  $FF00,X
46ED: 00           BRK  
46EE: FF 00 FD     ISB  $FD00,X
46F1: 00           BRK  
46F2: FF 00 FF     ISB  $FF00,X
46F5: 00           BRK  
46F6: FF 00 FF     ISB  $FF00,X
46F9: 00           BRK  
46FA: FF 00 FF     ISB  $FF00,X
46FD: 00           BRK  
46FE: FF 00 FF     ISB  $FF00,X
4701: 00           BRK  
4702: FF 00 FF     ISB  $FF00,X
4705: 00           BRK  
4706: FF 00 FF     ISB  $FF00,X
4709: 00           BRK  
470A: FF 00 FF     ISB  $FF00,X
470D: 00           BRK  
470E: FF 00 FF     ISB  $FF00,X
4711: 00           BRK  
4712: BB D9 FF     LAS  $FFD9,Y
4715: 58           CLI  
4716: FF 00 FF     ISB  $FF00,X
4719: 00           BRK  
471A: FF 00 FF     ISB  $FF00,X
471D: 00           BRK  
471E: FF 00 FF     ISB  $FF00,X
4721: 00           BRK  
4722: FF 00 FF     ISB  $FF00,X
4725: 00           BRK  
4726: FF 00 FF     ISB  $FF00,X
4729: 00           BRK  
472A: FF 00 FF     ISB  $FF00,X
472D: 00           BRK  
472E: FF 00 FF     ISB  $FF00,X
4731: 00           BRK  
4732: FF 00 FF     ISB  $FF00,X
4735: 00           BRK  
4736: FF 00 FF     ISB  $FF00,X
4739: 00           BRK  
473A: FF 00 FF     ISB  $FF00,X
473D: 00           BRK  
473E: FF 00 FF     ISB  $FF00,X
4741: 00           BRK  
4742: FF 00 FF     ISB  $FF00,X
4745: 00           BRK  
4746: FF 00 FF     ISB  $FF00,X
4749: 00           BRK  
474A: FF 00 FF     ISB  $FF00,X
474D: 00           BRK  
474E: FF 00 FF     ISB  $FF00,X
4751: 00           BRK  
4752: FF CF 05     ISB  $05CF,X
4755: 58           CLI  
4756: A7 58        LAX  $58
4758: A7 58        LAX  $58
475A: A7 58        LAX  $58
475C: A7 58        LAX  $58
475E: A7 58        LAX  $58
4760: A7 58        LAX  $58
4762: A7 58        LAX  $58
4764: FF 58 A7     ISB  $A758,X
4767: 58           CLI  
4768: A7 58        LAX  $58
476A: A7 58        LAX  $58
476C: A7 58        LAX  $58
476E: A7 58        LAX  $58
4770: FF 58 A7     ISB  $A758,X
4773: 58           CLI  
4774: A7 58        LAX  $58
4776: A7 58        LAX  $58
4778: A7 58        LAX  $58
477A: A7 58        LAX  $58
477C: A7 58        LAX  $58
477E: A7 58        LAX  $58
4780: A7 58        LAX  $58
4782: A7 58        LAX  $58
4784: A7 58        LAX  $58
4786: A7 58        LAX  $58
4788: A7 58        LAX  $58
478A: A7 58        LAX  $58
478C: A7 58        LAX  $58
478E: A7 DF        LAX  $DF
4790: FF 58 87     ISB  $8758,X
4793: 58           CLI  
4794: 6C 58 A7     JMP  ($A758)
4797: 58           CLI  
4798: A7 58        LAX  $58
479A: A7 58        LAX  $58
479C: A7 58        LAX  $58
479E: A7 58        LAX  $58
47A0: A7 58        LAX  $58
47A2: A7 58        LAX  $58
47A4: A7 58        LAX  $58
47A6: A7 58        LAX  $58
47A8: A7 58        LAX  $58
47AA: A7 58        LAX  $58
47AC: A7 58        LAX  $58
47AE: A7 58        LAX  $58
47B0: A7 58        LAX  $58
47B2: A7 58        LAX  $58
47B4: A7 58        LAX  $58
47B6: A7 58        LAX  $58
47B8: A7 58        LAX  $58
47BA: A7 58        LAX  $58
47BC: A7 58        LAX  $58
47BE: A7 58        LAX  $58
47C0: A7 58        LAX  $58
47C2: A7 58        LAX  $58
47C4: A7 58        LAX  $58
47C6: A7 58        LAX  $58
47C8: A7 58        LAX  $58
47CA: A7 58        LAX  $58
47CC: A7 58        LAX  $58
47CE: A7 58        LAX  $58
47D0: FF 58 A7     ISB  $A758,X
47D3: 58           CLI  
47D4: A7 00        LAX  $00
47D6: FF 00 FF     ISB  $FF00,X
47D9: 00           BRK  
47DA: FF 00 FF     ISB  $FF00,X
47DD: 00           BRK  
47DE: FF 00 FF     ISB  $FF00,X
47E1: 00           BRK  
47E2: FF 00 FF     ISB  $FF00,X
47E5: A5 FF        LDA  $FF
47E7: 00           BRK  
47E8: FF 00 FF     ISB  $FF00,X
47EB: 00           BRK  
47EC: FF 00 FD     ISB  $FD00,X
47EF: 00           BRK  
47F0: FF 00 FF     ISB  $FF00,X
47F3: 00           BRK  
47F4: FF 00 FF     ISB  $FF00,X
47F7: 00           BRK  
47F8: FF 00 FF     ISB  $FF00,X
47FB: 00           BRK  
47FC: FF 00 FF     ISB  $FF00,X
47FF: 00           BRK  
4800: FF 00 FF     ISB  $FF00,X
4803: 00           BRK  
4804: FF 00 FF     ISB  $FF00,X
4807: 00           BRK  
4808: FF 00 FF     ISB  $FF00,X
480B: 00           BRK  
480C: FF 00 FF     ISB  $FF00,X
480F: 00           BRK  
4810: FB D9 FF     ISB  $FFD9,Y
4813: 58           CLI  
4814: F7 00        ISB  $00,X
4816: FF 00 FF     ISB  $FF00,X
4819: 00           BRK  
481A: FF 00 FF     ISB  $FF00,X
481D: 00           BRK  
481E: FF 00 FF     ISB  $FF00,X
4821: 00           BRK  
4822: FF 00 FF     ISB  $FF00,X
4825: 00           BRK  
4826: FF 00 FF     ISB  $FF00,X
4829: 00           BRK  
482A: FF 00 FF     ISB  $FF00,X
482D: 00           BRK  
482E: FF 00 FF     ISB  $FF00,X
4831: 00           BRK  
4832: FF 00 FF     ISB  $FF00,X
4835: 00           BRK  
4836: FF 00 FF     ISB  $FF00,X
4839: 00           BRK  
483A: FF 00 FF     ISB  $FF00,X
483D: 00           BRK  
483E: FF 00 FF     ISB  $FF00,X
4841: 00           BRK  
4842: FF 00 FF     ISB  $FF00,X
4845: 00           BRK  
4846: FF 00 FF     ISB  $FF00,X
4849: 00           BRK  
484A: FF 00 FF     ISB  $FF00,X
484D: 00           BRK  
484E: FF 00 EF     ISB  $EF00,X
4851: CF 04 58     DCP  $5804
4854: 48           PHA  
4855: A7 58        LAX  $58
4857: A7 58        LAX  $58
4859: A7 58        LAX  $58
485B: A7 58        LAX  $58
485D: A7 58        LAX  $58
485F: A7 58        LAX  $58
4861: A7 58        LAX  $58
4863: FF 58 A7     ISB  $A758,X
4866: 58           CLI  
4867: A7 58        LAX  $58
4869: A7 58        LAX  $58
486B: A7 58        LAX  $58
486D: A7 58        LAX  $58
486F: FF 58 A7     ISB  $A758,X
4872: 58           CLI  
4873: A7 58        LAX  $58
4875: A7 58        LAX  $58
4877: A7 58        LAX  $58
4879: A7 58        LAX  $58
487B: A7 58        LAX  $58
487D: A7 58        LAX  $58
487F: A7 58        LAX  $58
4881: A7 58        LAX  $58
4883: A7 58        LAX  $58
4885: A7 58        LAX  $58
4887: A7 58        LAX  $58
4889: A7 58        LAX  $58
488B: A7 58        LAX  $58
488D: A7 FF        LAX  $FF
488F: FF 58 A7     ISB  $A758,X
4892: 58           CLI  
4893: 6C 58 A7     JMP  ($A758)
4896: 58           CLI  
4897: A7 58        LAX  $58
4899: A7 58        LAX  $58
489B: A7 58        LAX  $58
489D: A7 58        LAX  $58
489F: A7 58        LAX  $58
48A1: A7 58        LAX  $58
48A3: A7 58        LAX  $58
48A5: A7 58        LAX  $58
48A7: A7 58        LAX  $58
48A9: A7 58        LAX  $58
48AB: A7 58        LAX  $58
48AD: A7 58        LAX  $58
48AF: A7 58        LAX  $58
48B1: A7 58        LAX  $58
48B3: A7 58        LAX  $58
48B5: A7 58        LAX  $58
48B7: A7 58        LAX  $58
48B9: A7 58        LAX  $58
48BB: A7 58        LAX  $58
48BD: A7 58        LAX  $58
48BF: A7 58        LAX  $58
48C1: A7 58        LAX  $58
48C3: A7 58        LAX  $58
48C5: A7 58        LAX  $58
48C7: A7 58        LAX  $58
48C9: A7 58        LAX  $58
48CB: A7 58        LAX  $58
48CD: A7 58        LAX  $58
48CF: FF 58 A7     ISB  $A758,X
48D2: 58           CLI  
48D3: A7 00        LAX  $00
48D5: FF 00 FF     ISB  $FF00,X
48D8: 00           BRK  
48D9: FF 00 FF     ISB  $FF00,X
48DC: 00           BRK  
48DD: FF 00 FF     ISB  $FF00,X
48E0: 00           BRK  
48E1: FF 00 FF     ISB  $FF00,X
48E4: A5 FF        LDA  $FF
48E6: 00           BRK  
48E7: FF 00 FF     ISB  $FF00,X
48EA: 00           BRK  
48EB: FF 00 FD     ISB  $FD00,X
48EE: 00           BRK  
48EF: FF 00 FF     ISB  $FF00,X
48F2: 00           BRK  
48F3: FF 00 FF     ISB  $FF00,X
48F6: 00           BRK  
48F7: FF 00 FF     ISB  $FF00,X
48FA: 00           BRK  
48FB: FF 00 FF     ISB  $FF00,X
48FE: 00           BRK  
48FF: FF 00 FF     ISB  $FF00,X
4902: 00           BRK  
4903: FF 00 FF     ISB  $FF00,X
4906: 00           BRK  
4907: FF 00 FF     ISB  $FF00,X
490A: 00           BRK  
490B: FF 00 FF     ISB  $FF00,X
490E: 00           BRK  
490F: BB D9 FF     LAS  $FFD9,Y
4912: 58           CLI  
4913: FF 00 FF     ISB  $FF00,X
4916: 00           BRK  
4917: FF 00 FF     ISB  $FF00,X
491A: 00           BRK  
491B: FF 00 FF     ISB  $FF00,X
491E: 00           BRK  
491F: FF 00 FF     ISB  $FF00,X
4922: 00           BRK  
4923: FF 00 FF     ISB  $FF00,X
4926: 00           BRK  
4927: FF 00 FF     ISB  $FF00,X
492A: 00           BRK  
492B: FF 00 FF     ISB  $FF00,X
492E: 00           BRK  
492F: FF 00 FF     ISB  $FF00,X
4932: 00           BRK  
4933: FF 00 FF     ISB  $FF00,X
4936: 00           BRK  
4937: FF 00 FF     ISB  $FF00,X
493A: 00           BRK  
493B: FF 00 FF     ISB  $FF00,X
493E: 00           BRK  
493F: FF 00 FF     ISB  $FF00,X
4942: 00           BRK  
4943: FF 00 FF     ISB  $FF00,X
4946: 00           BRK  
4947: FF 00 FF     ISB  $FF00,X
494A: 00           BRK  
494B: FF 00 FF     ISB  $FF00,X
494E: 00           BRK  
494F: FF 58 78     ISB  $7858,X
4952: 58           CLI  
4953: 58           CLI  
4954: 48           PHA  
4955: A7 58        LAX  $58
4957: A7 58        LAX  $58
4959: A7 58        LAX  $58
495B: A7 58        LAX  $58
495D: A7 58        LAX  $58
495F: A7 58        LAX  $58
4961: A7 58        LAX  $58
4963: FF 58 A7     ISB  $A758,X
4966: 58           CLI  
4967: A7 58        LAX  $58
4969: A7 58        LAX  $58
496B: A7 58        LAX  $58
496D: A7 58        LAX  $58
496F: FF 58 A7     ISB  $A758,X
4972: 58           CLI  
4973: A7 58        LAX  $58
4975: A7 58        LAX  $58
4977: A7 58        LAX  $58
4979: A7 58        LAX  $58
497B: A7 58        LAX  $58
497D: A7 58        LAX  $58
497F: A7 58        LAX  $58
4981: A7 58        LAX  $58
4983: A7 58        LAX  $58
4985: A7 58        LAX  $58
4987: A7 58        LAX  $58
4989: A7 58        LAX  $58
498B: A7 58        LAX  $58
498D: A7 DB        LAX  $DB
498F: FF 58 87     ISB  $8758,X
4992: 58           CLI  
4993: 6C 58 A7     JMP  ($A758)
4996: 58           CLI  
4997: A7 58        LAX  $58
4999: A7 58        LAX  $58
499B: A7 58        LAX  $58
499D: A7 58        LAX  $58
499F: A7 58        LAX  $58
49A1: A7 58        LAX  $58
49A3: A7 58        LAX  $58
49A5: A7 58        LAX  $58
49A7: A7 58        LAX  $58
49A9: A7 58        LAX  $58
49AB: A7 58        LAX  $58
49AD: A7 58        LAX  $58
49AF: A7 58        LAX  $58
49B1: A7 58        LAX  $58
49B3: A7 58        LAX  $58
49B5: A7 58        LAX  $58
49B7: A7 58        LAX  $58
49B9: A7 58        LAX  $58
49BB: A7 58        LAX  $58
49BD: A7 58        LAX  $58
49BF: A7 58        LAX  $58
49C1: A7 58        LAX  $58
49C3: A7 58        LAX  $58
49C5: A7 58        LAX  $58
49C7: A7 58        LAX  $58
49C9: A7 58        LAX  $58
49CB: A7 58        LAX  $58
49CD: A7 58        LAX  $58
49CF: FF 58 A7     ISB  $A758,X
49D2: 58           CLI  
49D3: A7 10        LAX  $10
49D5: FF 00 FF     ISB  $FF00,X
49D8: 00           BRK  
49D9: FF 00 FF     ISB  $FF00,X
49DC: 00           BRK  
49DD: FF 00 FF     ISB  $FF00,X
49E0: 00           BRK  
49E1: FF 00 F7     ISB  $F700,X
49E4: A5 FF        LDA  $FF
49E6: 00           BRK  
49E7: FF 00 FF     ISB  $FF00,X
49EA: 00           BRK  
49EB: FF 00 FD     ISB  $FD00,X
49EE: 00           BRK  
49EF: F7 00        ISB  $00,X
49F1: FF 00 FF     ISB  $FF00,X
49F4: 00           BRK  
49F5: FF 00 FF     ISB  $FF00,X
49F8: 00           BRK  
49F9: FF 00 FF     ISB  $FF00,X
49FC: 00           BRK  
49FD: FF 00 FF     ISB  $FF00,X
4A00: 00           BRK  
4A01: FF 00 FF     ISB  $FF00,X
4A04: 00           BRK  
4A05: FF 00 FF     ISB  $FF00,X
4A08: 00           BRK  
4A09: FF 00 FF     ISB  $FF00,X
4A0C: 00           BRK  
4A0D: FF 00 F3     ISB  $F300,X
4A10: D9 FF 58     CMP  $58FF,Y
4A13: F7 00        ISB  $00,X
4A15: FF 00 FF     ISB  $FF00,X
4A18: 00           BRK  
4A19: FF 00 FF     ISB  $FF00,X
4A1C: 00           BRK  
4A1D: FF 00 FF     ISB  $FF00,X
4A20: 00           BRK  
4A21: FF 00 FF     ISB  $FF00,X
4A24: 00           BRK  
4A25: FF 00 FF     ISB  $FF00,X
4A28: 00           BRK  
4A29: FF 00 FF     ISB  $FF00,X
4A2C: 00           BRK  
4A2D: FF 00 FF     ISB  $FF00,X
4A30: 00           BRK  
4A31: FF 00 FF     ISB  $FF00,X
4A34: 00           BRK  
4A35: FF 00 FF     ISB  $FF00,X
4A38: 00           BRK  
4A39: FF 00 FF     ISB  $FF00,X
4A3C: 00           BRK  
4A3D: FF 00 FF     ISB  $FF00,X
4A40: 00           BRK  
4A41: FF 00 FF     ISB  $FF00,X
4A44: 00           BRK  
4A45: FF 00 FF     ISB  $FF00,X
4A48: 00           BRK  
4A49: FF 00 FF     ISB  $FF00,X
4A4C: 00           BRK  
4A4D: FF 00 FF     ISB  $FF00,X
4A50: CF 05 58     DCP  $5805
4A53: A7 58        LAX  $58
4A55: A7 58        LAX  $58
4A57: A7 58        LAX  $58
4A59: A7 58        LAX  $58
4A5B: A7 58        LAX  $58
4A5D: A7 58        LAX  $58
4A5F: A7 58        LAX  $58
4A61: FF 58 A7     ISB  $A758,X
4A64: 58           CLI  
4A65: A7 58        LAX  $58
4A67: A7 58        LAX  $58
4A69: A7 58        LAX  $58
4A6B: A7 58        LAX  $58
4A6D: FF 58 A7     ISB  $A758,X
4A70: 58           CLI  
4A71: A7 58        LAX  $58
4A73: A7 58        LAX  $58
4A75: A7 58        LAX  $58
4A77: A7 58        LAX  $58
4A79: A7 58        LAX  $58
4A7B: A7 58        LAX  $58
4A7D: A7 58        LAX  $58
4A7F: A7 58        LAX  $58
4A81: A7 58        LAX  $58
4A83: A7 58        LAX  $58
4A85: A7 58        LAX  $58
4A87: A7 58        LAX  $58
4A89: A7 58        LAX  $58
4A8B: A7 7F        LAX  $7F
4A8D: FF 58 A7     ISB  $A758,X
4A90: 58           CLI  
4A91: 6C 58 A7     JMP  ($A758)
4A94: 58           CLI  
4A95: A7 58        LAX  $58
4A97: A7 58        LAX  $58
4A99: A7 58        LAX  $58
4A9B: A7 58        LAX  $58
4A9D: A7 58        LAX  $58
4A9F: A7 58        LAX  $58
4AA1: A7 58        LAX  $58
4AA3: A7 58        LAX  $58
4AA5: A7 58        LAX  $58
4AA7: A7 58        LAX  $58
4AA9: A7 58        LAX  $58
4AAB: A7 58        LAX  $58
4AAD: A7 58        LAX  $58
4AAF: A7 58        LAX  $58
4AB1: A7 58        LAX  $58
4AB3: A7 58        LAX  $58
4AB5: A7 58        LAX  $58
4AB7: A7 58        LAX  $58
4AB9: A7 58        LAX  $58
4ABB: A7 58        LAX  $58
4ABD: A7 58        LAX  $58
4ABF: A7 58        LAX  $58
4AC1: A7 58        LAX  $58
4AC3: A7 58        LAX  $58
4AC5: A7 58        LAX  $58
4AC7: A7 58        LAX  $58
4AC9: A7 58        LAX  $58
4ACB: A7 58        LAX  $58
4ACD: FF 58 A7     ISB  $A758,X
4AD0: 58           CLI  
4AD1: A7 10        LAX  $10
4AD3: FF 00 FF     ISB  $FF00,X
4AD6: 00           BRK  
4AD7: FF 00 FF     ISB  $FF00,X
4ADA: 00           BRK  
4ADB: FF 00 FF     ISB  $FF00,X
4ADE: 00           BRK  
4ADF: FF 00 FF     ISB  $FF00,X
4AE2: A5 FF        LDA  $FF
4AE4: 00           BRK  
4AE5: FF 00 FF     ISB  $FF00,X
4AE8: 00           BRK  
4AE9: FF 00 FD     ISB  $FD00,X
4AEC: 00           BRK  
4AED: FF 00 FF     ISB  $FF00,X
4AF0: 00           BRK  
4AF1: FF 00 FF     ISB  $FF00,X
4AF4: 00           BRK  
4AF5: FF 00 FF     ISB  $FF00,X
4AF8: 00           BRK  
4AF9: FF 00 FF     ISB  $FF00,X
4AFC: 00           BRK  
4AFD: FF 00 FF     ISB  $FF00,X
4B00: 00           BRK  
4B01: FF 00 FF     ISB  $FF00,X
4B04: 00           BRK  
4B05: FF 00 FF     ISB  $FF00,X
4B08: 00           BRK  
4B09: FF 00 FF     ISB  $FF00,X
4B0C: 00           BRK  
4B0D: FB D9 FF     ISB  $FFD9,Y
4B10: 58           CLI  
4B11: F7 00        ISB  $00,X
4B13: FF 00 FF     ISB  $FF00,X
4B16: 00           BRK  
4B17: FF 00 FF     ISB  $FF00,X
4B1A: 00           BRK  
4B1B: FF 00 FF     ISB  $FF00,X
4B1E: 00           BRK  
4B1F: FF 00 FF     ISB  $FF00,X
4B22: 00           BRK  
4B23: FF 00 FF     ISB  $FF00,X
4B26: 00           BRK  
4B27: FF 00 FF     ISB  $FF00,X
4B2A: 00           BRK  
4B2B: FF 00 FF     ISB  $FF00,X
4B2E: 00           BRK  
4B2F: FF 00 FF     ISB  $FF00,X
4B32: 00           BRK  
4B33: FF 00 FF     ISB  $FF00,X
4B36: 00           BRK  
4B37: FF 00 FF     ISB  $FF00,X
4B3A: 00           BRK  
4B3B: FF 00 FF     ISB  $FF00,X
4B3E: 00           BRK  
4B3F: FF 00 FF     ISB  $FF00,X
4B42: 00           BRK  
4B43: FF 00 FF     ISB  $FF00,X
4B46: 00           BRK  
4B47: FF 00 FF     ISB  $FF00,X
4B4A: 00           BRK  
4B4B: FF 00 FF     ISB  $FF00,X
4B4E: 58           CLI  
4B4F: 78           SEI  
4B50: CF 03 58     DCP  $5803
4B53: A7 58        LAX  $58
4B55: A7 58        LAX  $58
4B57: A7 58        LAX  $58
4B59: A7 58        LAX  $58
4B5B: A7 58        LAX  $58
4B5D: A7 58        LAX  $58
4B5F: A7 58        LAX  $58
4B61: FF 58 A7     ISB  $A758,X
4B64: 58           CLI  
4B65: A7 58        LAX  $58
4B67: A7 58        LAX  $58
4B69: A7 58        LAX  $58
4B6B: A7 58        LAX  $58
4B6D: FF 58 A7     ISB  $A758,X
4B70: 58           CLI  
4B71: A7 58        LAX  $58
4B73: A7 58        LAX  $58
4B75: A7 58        LAX  $58
4B77: A7 58        LAX  $58
4B79: A7 58        LAX  $58
4B7B: A7 58        LAX  $58
4B7D: A7 58        LAX  $58
4B7F: A7 58        LAX  $58
4B81: A7 58        LAX  $58
4B83: A7 58        LAX  $58
4B85: A7 58        LAX  $58
4B87: A7 58        LAX  $58
4B89: A7 58        LAX  $58
4B8B: A7 DD        LAX  $DD
4B8D: FF 58 87     ISB  $8758,X
4B90: 58           CLI  
4B91: 6C 58 A7     JMP  ($A758)
4B94: 58           CLI  
4B95: A7 58        LAX  $58
4B97: A7 58        LAX  $58
4B99: A7 58        LAX  $58
4B9B: A7 58        LAX  $58
4B9D: A7 58        LAX  $58
4B9F: A7 58        LAX  $58
4BA1: A7 58        LAX  $58
4BA3: A7 58        LAX  $58
4BA5: A7 58        LAX  $58
4BA7: A7 58        LAX  $58
4BA9: A7 58        LAX  $58
4BAB: A7 58        LAX  $58
4BAD: A7 58        LAX  $58
4BAF: A7 58        LAX  $58
4BB1: A7 58        LAX  $58
4BB3: A7 58        LAX  $58
4BB5: A7 58        LAX  $58
4BB7: A7 58        LAX  $58
4BB9: A7 58        LAX  $58
4BBB: A7 58        LAX  $58
4BBD: A7 58        LAX  $58
4BBF: A7 58        LAX  $58
4BC1: A7 58        LAX  $58
4BC3: A7 58        LAX  $58
4BC5: A7 58        LAX  $58
4BC7: A7 58        LAX  $58
4BC9: A7 58        LAX  $58
4BCB: A7 58        LAX  $58
4BCD: FF 58 A7     ISB  $A758,X
4BD0: 58           CLI  
4BD1: A7 10        LAX  $10
4BD3: FF 00 FF     ISB  $FF00,X
4BD6: 00           BRK  
4BD7: FF 00 FF     ISB  $FF00,X
4BDA: 00           BRK  
4BDB: FF 00 FF     ISB  $FF00,X
4BDE: 00           BRK  
4BDF: FF 00 FF     ISB  $FF00,X
4BE2: A5 FF        LDA  $FF
4BE4: 00           BRK  
4BE5: FF 00 FF     ISB  $FF00,X
4BE8: 00           BRK  
4BE9: FF 00 FD     ISB  $FD00,X
4BEC: 00           BRK  
4BED: FF 00 FF     ISB  $FF00,X
4BF0: 00           BRK  
4BF1: FF 00 FF     ISB  $FF00,X
4BF4: 00           BRK  
4BF5: FF 00 FF     ISB  $FF00,X
4BF8: 00           BRK  
4BF9: FF 00 FF     ISB  $FF00,X
4BFC: 00           BRK  
4BFD: FF 00 FF     ISB  $FF00,X
4C00: 00           BRK  
4C01: FF 00 FF     ISB  $FF00,X
4C04: 00           BRK  
4C05: FF 00 FF     ISB  $FF00,X
4C08: 00           BRK  
4C09: FF 00 FF     ISB  $FF00,X
4C0C: 00           BRK  
4C0D: BB D9 FF     LAS  $FFD9,Y
4C10: 58           CLI  
4C11: F7 00        ISB  $00,X
4C13: FF 00 FF     ISB  $FF00,X
4C16: 00           BRK  
4C17: FF 00 FF     ISB  $FF00,X
4C1A: 00           BRK  
4C1B: FF 00 FF     ISB  $FF00,X
4C1E: 00           BRK  
4C1F: FF 00 FF     ISB  $FF00,X
4C22: 00           BRK  
4C23: FF 00 FF     ISB  $FF00,X
4C26: 00           BRK  
4C27: FF 00 FF     ISB  $FF00,X
4C2A: 00           BRK  
4C2B: FF 00 FF     ISB  $FF00,X
4C2E: 00           BRK  
4C2F: FF 00 FF     ISB  $FF00,X
4C32: 00           BRK  
4C33: FF 00 FF     ISB  $FF00,X
4C36: 00           BRK  
4C37: FF 00 FF     ISB  $FF00,X
4C3A: 00           BRK  
4C3B: FF 00 FF     ISB  $FF00,X
4C3E: 00           BRK  
4C3F: FF 00 FF     ISB  $FF00,X
4C42: 00           BRK  
4C43: FF 00 FF     ISB  $FF00,X
4C46: 00           BRK  
4C47: FF 00 FF     ISB  $FF00,X
4C4A: 00           BRK  
4C4B: FF 00 FF     ISB  $FF00,X
4C4E: CF 04 58     DCP  $5804
4C51: 48           PHA  
4C52: A7 58        LAX  $58
4C54: A7 58        LAX  $58
4C56: A7 58        LAX  $58
4C58: A7 58        LAX  $58
4C5A: A7 58        LAX  $58
4C5C: A7 58        LAX  $58
4C5E: A7 58        LAX  $58
4C60: FF 58 A7     ISB  $A758,X
4C63: 58           CLI  
4C64: A7 58        LAX  $58
4C66: A7 58        LAX  $58
4C68: A7 58        LAX  $58
4C6A: A7 58        LAX  $58
4C6C: FF 58 A7     ISB  $A758,X
4C6F: 58           CLI  
4C70: A7 58        LAX  $58
4C72: A7 58        LAX  $58
4C74: A7 58        LAX  $58
4C76: A7 58        LAX  $58
4C78: A7 58        LAX  $58
4C7A: A7 58        LAX  $58
4C7C: A7 58        LAX  $58
4C7E: A7 58        LAX  $58
4C80: A7 58        LAX  $58
4C82: A7 58        LAX  $58
4C84: A7 58        LAX  $58
4C86: A7 58        LAX  $58
4C88: A7 58        LAX  $58
4C8A: A7 DF        LAX  $DF
4C8C: FF 58 87     ISB  $8758,X
4C8F: 58           CLI  
4C90: 6C 58 A7     JMP  ($A758)
4C93: 58           CLI  
4C94: A7 58        LAX  $58
4C96: A7 58        LAX  $58
4C98: A7 58        LAX  $58
4C9A: A7 58        LAX  $58
4C9C: A7 58        LAX  $58
4C9E: A7 58        LAX  $58
4CA0: A7 58        LAX  $58
4CA2: A7 58        LAX  $58
4CA4: A7 58        LAX  $58
4CA6: A7 58        LAX  $58
4CA8: A7 58        LAX  $58
4CAA: A7 58        LAX  $58
4CAC: A7 58        LAX  $58
4CAE: A7 58        LAX  $58
4CB0: A7 58        LAX  $58
4CB2: A7 58        LAX  $58
4CB4: A7 58        LAX  $58
4CB6: A7 58        LAX  $58
4CB8: A7 58        LAX  $58
4CBA: A7 58        LAX  $58
4CBC: A7 58        LAX  $58
4CBE: A7 58        LAX  $58
4CC0: A7 58        LAX  $58
4CC2: A7 58        LAX  $58
4CC4: A7 58        LAX  $58
4CC6: A7 58        LAX  $58
4CC8: A7 58        LAX  $58
4CCA: A7 58        LAX  $58
4CCC: FF 58 A7     ISB  $A758,X
4CCF: 58           CLI  
4CD0: A7 10        LAX  $10
4CD2: FF 00 FF     ISB  $FF00,X
4CD5: 00           BRK  
4CD6: FF 00 FF     ISB  $FF00,X
4CD9: 00           BRK  
4CDA: FF 00 FF     ISB  $FF00,X
4CDD: 00           BRK  
4CDE: FF 00 FF     ISB  $FF00,X
4CE1: A5 FF        LDA  $FF
4CE3: 00           BRK  
4CE4: FF 00 FF     ISB  $FF00,X
4CE7: 00           BRK  
4CE8: FF 00 F9     ISB  $F900,X
4CEB: 00           BRK  
4CEC: FF 00 FF     ISB  $FF00,X
4CEF: 00           BRK  
4CF0: FF 00 FF     ISB  $FF00,X
4CF3: 00           BRK  
4CF4: FF 00 FF     ISB  $FF00,X
4CF7: 00           BRK  
4CF8: FF 00 FF     ISB  $FF00,X
4CFB: 00           BRK  
4CFC: FF 00 FF     ISB  $FF00,X
4CFF: 00           BRK  
4D00: FF 00 FF     ISB  $FF00,X
4D03: 00           BRK  
4D04: FF 00 FF     ISB  $FF00,X
4D07: 00           BRK  
4D08: FF 00 FF     ISB  $FF00,X
4D0B: 00           BRK  
4D0C: FB D9 FF     ISB  $FFD9,Y
4D0F: 58           CLI  
4D10: F7 00        ISB  $00,X
4D12: FF 00 FF     ISB  $FF00,X
4D15: 00           BRK  
4D16: FF 00 FF     ISB  $FF00,X
4D19: 00           BRK  
4D1A: FF 00 FF     ISB  $FF00,X
4D1D: 00           BRK  
4D1E: FF 00 FF     ISB  $FF00,X
4D21: 00           BRK  
4D22: FF 00 FF     ISB  $FF00,X
4D25: 00           BRK  
4D26: FF 00 FF     ISB  $FF00,X
4D29: 00           BRK  
4D2A: FF 00 FF     ISB  $FF00,X
4D2D: 00           BRK  
4D2E: FF 00 FF     ISB  $FF00,X
4D31: 00           BRK  
4D32: FF 00 FF     ISB  $FF00,X
4D35: 00           BRK  
4D36: FF 00 FF     ISB  $FF00,X
4D39: 00           BRK  
4D3A: FF 00 FF     ISB  $FF00,X
4D3D: 00           BRK  
4D3E: FF 00 FF     ISB  $FF00,X
4D41: 00           BRK  
4D42: FF 00 FF     ISB  $FF00,X
4D45: 00           BRK  
4D46: FF 00 FF     ISB  $FF00,X
4D49: 00           BRK  
4D4A: FF 00 FF     ISB  $FF00,X
4D4D: CF 05 58     DCP  $5805
4D50: A7 58        LAX  $58
4D52: A7 58        LAX  $58
4D54: A7 58        LAX  $58
4D56: A7 58        LAX  $58
4D58: A7 58        LAX  $58
4D5A: A7 58        LAX  $58
4D5C: A7 58        LAX  $58
4D5E: FF 58 A7     ISB  $A758,X
4D61: 58           CLI  
4D62: A7 58        LAX  $58
4D64: A7 58        LAX  $58
4D66: A7 58        LAX  $58
4D68: A7 58        LAX  $58
4D6A: FF 58 A7     ISB  $A758,X
4D6D: 58           CLI  
4D6E: A7 58        LAX  $58
4D70: A7 58        LAX  $58
4D72: A7 58        LAX  $58
4D74: A7 58        LAX  $58
4D76: A7 58        LAX  $58
4D78: A7 58        LAX  $58
4D7A: A7 58        LAX  $58
4D7C: A7 58        LAX  $58
4D7E: A7 58        LAX  $58
4D80: A7 58        LAX  $58
4D82: A7 58        LAX  $58
4D84: A7 58        LAX  $58
4D86: A7 58        LAX  $58
4D88: A7 7C        LAX  $7C
4D8A: FF 58 87     ISB  $8758,X
4D8D: 58           CLI  
4D8E: 6C 58 A7     JMP  ($A758)
4D91: 58           CLI  
4D92: A7 58        LAX  $58
4D94: A7 58        LAX  $58
4D96: A7 58        LAX  $58
4D98: A7 58        LAX  $58
4D9A: A7 58        LAX  $58
4D9C: A7 58        LAX  $58
4D9E: A7 58        LAX  $58
4DA0: A7 58        LAX  $58
4DA2: A7 58        LAX  $58
4DA4: A7 58        LAX  $58
4DA6: A7 58        LAX  $58
4DA8: A7 58        LAX  $58
4DAA: A7 58        LAX  $58
4DAC: A7 58        LAX  $58
4DAE: A7 58        LAX  $58
4DB0: A7 58        LAX  $58
4DB2: A7 58        LAX  $58
4DB4: A7 58        LAX  $58
4DB6: A7 58        LAX  $58
4DB8: A7 58        LAX  $58
4DBA: A7 58        LAX  $58
4DBC: A7 58        LAX  $58
4DBE: A7 58        LAX  $58
4DC0: A7 58        LAX  $58
4DC2: A7 58        LAX  $58
4DC4: A7 58        LAX  $58
4DC6: A7 58        LAX  $58
4DC8: A7 58        LAX  $58
4DCA: FF 58 A7     ISB  $A758,X
4DCD: 58           CLI  
4DCE: A7 10        LAX  $10
4DD0: FF 00 FF     ISB  $FF00,X
4DD3: 00           BRK  
4DD4: FF 00 FF     ISB  $FF00,X
4DD7: 00           BRK  
4DD8: FF 00 FF     ISB  $FF00,X
4DDB: 00           BRK  
4DDC: FF 00 FF     ISB  $FF00,X
4DDF: A5 FF        LDA  $FF
4DE1: 00           BRK  
4DE2: FF 00 FF     ISB  $FF00,X
4DE5: 00           BRK  
4DE6: FF 00 FD     ISB  $FD00,X
4DE9: 00           BRK  
4DEA: FF 00 FF     ISB  $FF00,X
4DED: 00           BRK  
4DEE: FF 00 FF     ISB  $FF00,X
4DF1: 00           BRK  
4DF2: FF 00 FF     ISB  $FF00,X
4DF5: 00           BRK  
4DF6: FF 00 FF     ISB  $FF00,X
4DF9: 00           BRK  
4DFA: FF 00 FF     ISB  $FF00,X
4DFD: 00           BRK  
4DFE: FF 00 FF     ISB  $FF00,X
4E01: 00           BRK  
4E02: FF 00 FF     ISB  $FF00,X
4E05: 00           BRK  
4E06: FF 00 FF     ISB  $FF00,X
4E09: 00           BRK  
4E0A: FB D9 FF     ISB  $FFD9,Y
4E0D: 58           CLI  
4E0E: F7 00        ISB  $00,X
4E10: FF 00 FF     ISB  $FF00,X
4E13: 00           BRK  
4E14: FF 00 FF     ISB  $FF00,X
4E17: 00           BRK  
4E18: FF 00 FF     ISB  $FF00,X
4E1B: 00           BRK  
4E1C: FF 00 FF     ISB  $FF00,X
4E1F: 00           BRK  
4E20: FF 00 FF     ISB  $FF00,X
4E23: 00           BRK  
4E24: FF 00 FF     ISB  $FF00,X
4E27: 00           BRK  
4E28: FF 00 FF     ISB  $FF00,X
4E2B: 00           BRK  
4E2C: FF 00 FF     ISB  $FF00,X
4E2F: 00           BRK  
4E30: FF 00 FF     ISB  $FF00,X
4E33: 00           BRK  
4E34: FF 00 FF     ISB  $FF00,X
4E37: 00           BRK  
4E38: FF 00 FF     ISB  $FF00,X
4E3B: 00           BRK  
4E3C: FF 00 FF     ISB  $FF00,X
4E3F: 00           BRK  
4E40: FF 00 FF     ISB  $FF00,X
4E43: 00           BRK  
4E44: FF 00 FF     ISB  $FF00,X
4E47: 00           BRK  
4E48: FF 00 FF     ISB  $FF00,X
4E4B: CF 04 58     DCP  $5804
4E4E: 48           PHA  
4E4F: A7 58        LAX  $58
4E51: A7 58        LAX  $58
4E53: A7 58        LAX  $58
4E55: A7 58        LAX  $58
4E57: A7 58        LAX  $58
4E59: A7 58        LAX  $58
4E5B: A7 58        LAX  $58
4E5D: FF 58 A7     ISB  $A758,X
4E60: 58           CLI  
4E61: A7 58        LAX  $58
4E63: A7 58        LAX  $58
4E65: A7 58        LAX  $58
4E67: A7 58        LAX  $58
4E69: FF 58 A7     ISB  $A758,X
4E6C: 58           CLI  
4E6D: A7 58        LAX  $58
4E6F: A7 58        LAX  $58
4E71: A7 58        LAX  $58
4E73: A7 58        LAX  $58
4E75: A7 58        LAX  $58
4E77: A7 58        LAX  $58
4E79: A7 58        LAX  $58
4E7B: A7 58        LAX  $58
4E7D: A7 58        LAX  $58
4E7F: A7 58        LAX  $58
4E81: A7 58        LAX  $58
4E83: A7 58        LAX  $58
4E85: A7 58        LAX  $58
4E87: A7 5E        LAX  $5E
4E89: FF 58 87     ISB  $8758,X
4E8C: 58           CLI  
4E8D: 6C 58 A7     JMP  ($A758)
4E90: 58           CLI  
4E91: A7 58        LAX  $58
4E93: A7 58        LAX  $58
4E95: A7 58        LAX  $58
4E97: A7 58        LAX  $58
4E99: A7 58        LAX  $58
4E9B: A7 58        LAX  $58
4E9D: A7 58        LAX  $58
4E9F: A7 58        LAX  $58
4EA1: A7 58        LAX  $58
4EA3: A7 58        LAX  $58
4EA5: A7 58        LAX  $58
4EA7: A7 58        LAX  $58
4EA9: A7 58        LAX  $58
4EAB: A7 58        LAX  $58
4EAD: A7 58        LAX  $58
4EAF: A7 58        LAX  $58
4EB1: A7 58        LAX  $58
4EB3: A7 58        LAX  $58
4EB5: A7 58        LAX  $58
4EB7: A7 58        LAX  $58
4EB9: A7 58        LAX  $58
4EBB: A7 58        LAX  $58
4EBD: A7 58        LAX  $58
4EBF: A7 58        LAX  $58
4EC1: A7 58        LAX  $58
4EC3: A7 58        LAX  $58
4EC5: A7 58        LAX  $58
4EC7: A7 58        LAX  $58
4EC9: FF 58 A7     ISB  $A758,X
4ECC: 58           CLI  
4ECD: A7 00        LAX  $00
4ECF: FF 00 FF     ISB  $FF00,X
4ED2: 00           BRK  
4ED3: FF 00 FF     ISB  $FF00,X
4ED6: 00           BRK  
4ED7: FF 00 FF     ISB  $FF00,X
4EDA: 00           BRK  
4EDB: FF 00 FF     ISB  $FF00,X
4EDE: A5 FF        LDA  $FF
4EE0: 00           BRK  
4EE1: FF 00 FF     ISB  $FF00,X
4EE4: 00           BRK  
4EE5: FF 00 F9     ISB  $F900,X
4EE8: 00           BRK  
4EE9: FF 00 FF     ISB  $FF00,X
4EEC: 00           BRK  
4EED: FF 00 FF     ISB  $FF00,X
4EF0: 00           BRK  
4EF1: FF 00 FF     ISB  $FF00,X
4EF4: 00           BRK  
4EF5: FF 00 FF     ISB  $FF00,X
4EF8: 00           BRK  
4EF9: FF 00 FF     ISB  $FF00,X
4EFC: 00           BRK  
4EFD: FF 00 FF     ISB  $FF00,X
4F00: 00           BRK  
4F01: FF 00 FF     ISB  $FF00,X
4F04: 00           BRK  
4F05: FF 00 FF     ISB  $FF00,X
4F08: 00           BRK  
4F09: FB D9 FF     ISB  $FFD9,Y
4F0C: 58           CLI  
4F0D: F7 00        ISB  $00,X
4F0F: FF 00 FF     ISB  $FF00,X
4F12: 00           BRK  
4F13: FF 00 FF     ISB  $FF00,X
4F16: 00           BRK  
4F17: FF 00 FF     ISB  $FF00,X
4F1A: 00           BRK  
4F1B: FF 00 FF     ISB  $FF00,X
4F1E: 00           BRK  
4F1F: FF 00 FF     ISB  $FF00,X
4F22: 00           BRK  
4F23: FF 00 FF     ISB  $FF00,X
4F26: 00           BRK  
4F27: FF 00 FF     ISB  $FF00,X
4F2A: 00           BRK  
4F2B: FF 00 FF     ISB  $FF00,X
4F2E: 00           BRK  
4F2F: FF 00 FF     ISB  $FF00,X
4F32: 00           BRK  
4F33: FF 00 FF     ISB  $FF00,X
4F36: 00           BRK  
4F37: FF 00 FF     ISB  $FF00,X
4F3A: 00           BRK  
4F3B: FF 00 FF     ISB  $FF00,X
4F3E: 00           BRK  
4F3F: FF 00 FF     ISB  $FF00,X
4F42: 00           BRK  
4F43: FF 00 FF     ISB  $FF00,X
4F46: 00           BRK  
4F47: FF 00 FF     ISB  $FF00,X
4F4A: CF 04 58     DCP  $5804
4F4D: 00           BRK  
4F4E: 20 00 00     JSR  $0000
4F51: 28           PLP  
4F52: 00           BRK  
4F53: 00           BRK  
4F54: 2B 00        ANC  #$00
4F56: 00           BRK  
4F57: 3B 00 00     RLA  $0000,Y
4F5A: 33 80        RLA  ($80),Y
4F5C: 00           BRK  
4F5D: 33 B0        RLA  ($B0),Y
4F5F: 00           BRK  
4F60: 30 B0        BMI  $4F12
4F62: 00           BRK  
4F63: 30 38        BMI  $4F9D
4F65: 00           BRK  
4F66: 30 3A        BMI  $4FA2
4F68: 00           BRK  
4F69: 30 0A        BMI  $4F75
4F6B: FF F0 0A     ISB  $0AF0,X
4F6E: 00           BRK  
4F6F: 00           BRK  
4F70: 02           JAM  
4F71: 00           BRK  
4F72: 00           BRK  
4F73: 03 00        SLO  ($00,X)
4F75: 00           BRK  
4F76: 03 00        SLO  ($00,X)
4F78: 00           BRK  
4F79: 03 00        SLO  ($00,X)
4F7B: 00           BRK  
4F7C: 03 00        SLO  ($00,X)
4F7E: 00           BRK  
4F7F: 03 00        SLO  ($00,X)
4F81: 00           BRK  
4F82: 03 00        SLO  ($00,X)
4F84: 0F FF BF     SLO  $BFFF
4F87: 07 C0        SLO  $C0
4F89: 00           BRK  
4F8A: 00           BRK  
4F8B: C0 00        CPY  #$00
4F8D: 00           BRK  
4F8E: C0 00        CPY  #$00
4F90: 00           BRK  
4F91: C0 00        CPY  #$00
4F93: 00           BRK  
4F94: FF FE 80     ISB  $80FE,X
4F97: 00           BRK  
4F98: 02           JAM  
4F99: 80 00        NOP  #$00
4F9B: 02           JAM  
4F9C: 80 00        NOP  #$00
4F9E: 02           JAM  
4F9F: 80 00        NOP  #$00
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
4FBE: 0C 00 28     NOP  $2800
4FC1: 0C 00 28     NOP  $2800
4FC4: 0F FF E8     SLO  $E8FF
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
5006: 03 E0        SLO  ($E0,X)
5008: 00           BRK  
5009: 00           BRK  
500A: E0 00        CPX  #$00
500C: 00           BRK  
500D: C8           INY  
500E: 00           BRK  
500F: 00           BRK  
5010: C8           INY  
5011: 00           BRK  
5012: 00           BRK  
5013: C2 00        NOP  #$00
5015: 00           BRK  
5016: C2 00        NOP  #$00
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
5033: 80 C0        NOP  #$C0
5035: 00           BRK  
5036: 80 C0        NOP  #$C0
5038: 00           BRK  
5039: 20 C0 00     JSR  $00C0
503C: 20 C0 00     JSR  $00C0
503F: 08           PHP  
5040: C0 00        CPY  #$00
5042: 08           PHP  
5043: C0 00        CPY  #$00
5045: 02           JAM  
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
505F: C2 00        NOP  #$00
5061: 00           BRK  
5062: C2 00        NOP  #$00
5064: 00           BRK  
5065: C2 00        NOP  #$00
5067: 00           BRK  
5068: C2 00        NOP  #$00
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
5085: BF 04 0F     LAX  $0F04,Y
5088: 00           BRK  
5089: 00           BRK  
508A: 3F 00 00     RLA  $0000,X
508D: FF 00 00     ISB  $0000,X
5090: FF 00 00     ISB  $0000,X
5093: F7 00        ISB  $00,X
5095: 00           BRK  
5096: F5 00        SBC  $00,X
5098: 50 F5        BVC  $508F
509A: 00           BRK  
509B: 50 35        BVC  $50D2
509D: 00           BRK  
509E: DC 3A 00     NOP  $003A,X
50A1: 14 D6        NOP  $D6,X
50A3: 00           BRK  
50A4: 17 56        SLO  $56,X
50A6: 00           BRK  
50A7: 35 56        AND  $56,X
50A9: 00           BRK  
50AA: 05 5A        ORA  $5A
50AC: 00           BRK  
50AD: 0D 6A 00     ORA  $006A
50B0: 03 EA        SLO  ($EA,X)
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
50C3: FF 00 F0     ISB  $F000,X
50C6: 00           BRK  
50C7: 00           BRK  
50C8: FC 00 00     NOP  $0000,X
50CB: 5C 00 00     NOP  $0000,X
50CE: 7C 00 00     NOP  $0000,X
50D1: 57 00        SRE  $00,X
50D3: 00           BRK  
50D4: 75 00        ADC  $00,X
50D6: 00           BRK  
50D7: 7F 00 00     RRA  $0000,X
50DA: 5C 00 00     NOP  $0000,X
50DD: B0 00        BCS  $50DF
50DF: 00           BRK  
50E0: B0 00        BCS  $50E2
50E2: 00           BRK  
50E3: AC 00 00     LDY  $0000
50E6: AC 70 00     LDY  $0070
50E9: AC 50 00     LDY  $0050
50EC: AF 50 00     LAX  $0050
50EF: AD 70 00     LDA  $0070
50F2: AD C0 00     LDA  $00C0
50F5: B7 00        LAX  $00,Y
50F7: 00           BRK  
50F8: BC 00 00     LDY  $0000,X
50FB: B0 00        BCS  $50FD
50FD: 00           BRK  
50FE: B0 00        BCS  $5100
5100: 00           BRK  
5101: B0 BF        BCS  $50C2
5103: 03 F0        SLO  ($F0,X)
5105: 00           BRK  
5106: 00           BRK  
5107: FC 00 00     NOP  $0000,X
510A: 5C 00 00     NOP  $0000,X
510D: 7C 00 00     NOP  $0000,X
5110: 57 00        SRE  $00,X
5112: 00           BRK  
5113: 75 00        ADC  $00,X
5115: 00           BRK  
5116: 7F 00 00     RRA  $0000,X
5119: 5C 00 00     NOP  $0000,X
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
513A: B3 50        LAX  ($50),Y
513C: 00           BRK  
513D: B0 F0        BCS  $512F
513F: 00           BRK  
5140: F0 BF        BEQ  $5101
5142: 03 F0        SLO  ($F0,X)
5144: 00           BRK  
5145: 00           BRK  
5146: FC 00 00     NOP  $0000,X
5149: 5C 00 00     NOP  $0000,X
514C: 7C 00 00     NOP  $0000,X
514F: 57 00        SRE  $00,X
5151: 00           BRK  
5152: 75 00        ADC  $00,X
5154: 00           BRK  
5155: 7F 00 00     RRA  $0000,X
5158: 5C 00 00     NOP  $0000,X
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
5176: B7 00        LAX  $00,Y
5178: 00           BRK  
5179: B7 00        LAX  $00,Y
517B: 00           BRK  
517C: B7 00        LAX  $00,Y
517E: 00           BRK  
517F: FC BF 0B     NOP  $0BBF,X
5182: 01 00        ORA  ($00,X)
5184: 00           BRK  
5185: 02           JAM  
5186: 00           BRK  
5187: 00           BRK  
5188: 04 00        NOP  $00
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
5197: 80 00        NOP  #$00
5199: 01 00        ORA  ($00,X)
519B: 00           BRK  
519C: 02           JAM  
519D: 00           BRK  
519E: 00           BRK  
519F: 04 00        NOP  $00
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
51AE: 80 BF        NOP  #$BF
51B0: 25 06        AND  $06
51B2: 00           BRK  
51B3: 00           BRK  
51B4: 18           CLC  
51B5: 00           BRK  
51B6: 00           BRK  
51B7: E0 00        CPX  #$00
51B9: 03 00        SLO  ($00,X)
51BB: 00           BRK  
51BC: 1C 00 00     NOP  $0000,X
51BF: 60           RTS  
51C0: 00           BRK  
51C1: 03 80        SLO  ($80,X)
51C3: 00           BRK  
51C4: 0C 00 00     NOP  $0000
51C7: 30 00        BMI  $51C9
51C9: 00           BRK  
51CA: C0 BF        CPY  #$BF
51CC: 33 CF        RLA  ($CF),Y
51CE: 03 FF        SLO  ($FF,X)
51D0: BF 2B 80     LAX  $802B,Y
51D3: 00           BRK  
51D4: 00           BRK  
51D5: 60           RTS  
51D6: 00           BRK  
51D7: 00           BRK  
51D8: 18           CLC  
51D9: 00           BRK  
51DA: 00           BRK  
51DB: 07 BF        SLO  $BF
51DD: 03 C0        SLO  ($C0,X)
51DF: 00           BRK  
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
51EE: 0C 00 00     NOP  $0000
51F1: 03 BF        SLO  ($BF,X)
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
5203: 04 00        NOP  $00
5205: 00           BRK  
5206: 02           JAM  
5207: 00           BRK  
5208: 00           BRK  
5209: 01 BF        ORA  ($BF,X)
520B: 03 80        SLO  ($80,X)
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
521B: 04 00        NOP  $00
521D: 00           BRK  
521E: 02           JAM  
521F: 00           BRK  
5220: 00           BRK  
5221: 01 BF        ORA  ($BF,X)
5223: 31 05        AND  ($05),Y
5225: 00           BRK  
5226: 00           BRK  
5227: D6 00        DEC  $00,X
5229: 03 5A        SLO  ($5A,X)
522B: 00           BRK  
522C: 01 5A        ORA  ($5A,X)
522E: 00           BRK  
522F: 0D FA 00     ORA  $00FA
5232: 05 3A        ORA  $3A
5234: 00           BRK  
5235: 37 EA        RLA  $EA,X
5237: 00           BRK  
5238: 34 EA        NOP  $EA,X
523A: 00           BRK  
523B: 3F EA BF     RLA  $BFEA,X
523E: 0D 0F F0     ORA  $F00F
5241: 00           BRK  
5242: 3F FC 00     RLA  $00FC,X
5245: FF 5C 00     ISB  $005C,X
5248: FF 7C 00     ISB  $007C,X
524B: F7 57        ISB  $57,X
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
526E: D7 AC        DCP  $AC,X
5270: 00           BRK  
5271: 37 00        RLA  $00,X
5273: 00           BRK  
5274: 0C FF C0     NOP  $C0FF
5277: 00           BRK  
5278: EB B0        SBC  #$B0
527A: 03 AE        SLO  ($AE,X)
527C: AC 03 AE     LDY  $AE03
527F: 97 0D        SAX  $0D,Y
5281: BA           TSX  
5282: B5 75        LDA  $75,X
5284: 57 85        SRE  $85,X
5286: 55 5D        EOR  $5D,X
5288: CD 55 73     CMP  $7355
528B: 03 55        SLO  ($55,X)
528D: C3 00        DCP  ($00,X)
528F: D7 00        DCP  $00,X
5291: 00           BRK  
5292: 3C BF 20     NOP  $20BF,X
5295: F0 00        BEQ  $5297
5297: 0F B0 00     SLO  $00B0
529A: 00           BRK  
529B: B0 00        BCS  $529D
529D: 00           BRK  
529E: EC 00 00     CPX  $0000
52A1: DC 00 00     NOP  $0000,X
52A4: 5C 00 00     NOP  $0000,X
52A7: 5C 00 00     NOP  $0000,X
52AA: 54 00        NOP  $00,X
52AC: 00           BRK  
52AD: 57 00        SRE  $00,X
52AF: 00           BRK  
52B0: D7 00        DCP  $00,X
52B2: 00           BRK  
52B3: D5 00        CMP  $00,X
52B5: 00           BRK  
52B6: 35 00        AND  $00,X
52B8: 00           BRK  
52B9: 35 00        AND  $00,X
52BB: 00           BRK  
52BC: 17 00        SLO  $00,X
52BE: 00           BRK  
52BF: D7 00        DCP  $00,X
52C1: 00           BRK  
52C2: D4 00        NOP  $00,X
52C4: 00           BRK  
52C5: 14 00        NOP  $00,X
52C7: 00           BRK  
52C8: 1C 00 00     NOP  $0000,X
52CB: DC 00 00     NOP  $0000,X
52CE: EB 00        SBC  #$00
52D0: 00           BRK  
52D1: EA           NOP  
52D2: C0 BF        CPY  #$BF
52D4: 09 0F        ORA  #$0F
52D6: F0 00        BEQ  $52D8
52D8: 3F F4 00     RLA  $00F4,X
52DB: 15 D4        ORA  $D4,X
52DD: 00           BRK  
52DE: 37 D4        RLA  $D4,X
52E0: 00           BRK  
52E1: 15 D7        ORA  $D7,X
52E3: 00           BRK  
52E4: 5D 77 00     EOR  $0077,X
52E7: 3D 75 00     AND  $0075,X
52EA: 15 75        ORA  $75,X
52EC: 03 B5        SLO  ($B5,X)
52EE: A5 0D        LDA  $0D
52F0: AF 95 05     LAX  $0595
52F3: A5 95        LDA  $95
52F5: 35 AA        AND  $AA,X
52F7: B5 15        LDA  $15,X
52F9: AA           TAX  
52FA: AF 17 AA     LAX  $AA17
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
5312: 3F F0 00     RLA  $00F0,X
5315: 15 FC        ORA  $FC,X
5317: 00           BRK  
5318: 37 7C        RLA  $7C,X
531A: 00           BRK  
531B: 15 7C        ORA  $7C,X
531D: 00           BRK  
531E: 5D 75 00     EOR  $0075,X
5321: 3D 75 00     AND  $0075,X
5324: 15 57        ORA  $57,X
5326: 00           BRK  
5327: 05 75        ORA  $75
5329: 03 9F        SLO  ($9F,X)
532B: A5 0D        LDA  $0D
532D: A5 95        LDA  $95
532F: 05 A9        ORA  $A9
5331: 95 35        STA  $35,X
5333: AA           TAX  
5334: 95 15        STA  $15,X
5336: AA           TAX  
5337: A5 17        LDA  $17
5339: AA           TAX  
533A: AF 17 AA     LAX  $AA17
533D: AC 15 AA     LDY  $AA15
5340: AC 35 EA     LDY  $EA35
5343: A0 05        LDY  #$05
5345: EA           NOP  
5346: A0 0D        LDY  #$0D
5348: EA           NOP  
5349: B0 BF        BCS  $530A
534B: 08           PHP  
534C: 0F F0 00     SLO  $00F0
534F: 0F FC 00     SLO  $00FC
5352: 3F FC 00     RLA  $00FC,X
5355: 3F FC 00     RLA  $00FC,X
5358: 35 FC        AND  $FC,X
535A: 00           BRK  
535B: D5 FC        CMP  $FC,X
535D: 03 57        SLO  ($57,X)
535F: 70 0D        BVS  $536E
5361: 5D 70 05     EOR  $0570,X
5364: 75 E9        ADC  $E9,X
5366: 35 6F        AND  $6F,X
5368: 65 35        ADC  $35
536A: E5 65        SBC  $65
536C: 0F EA A5     SLO  $A5EA
536F: 00           BRK  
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
5382: 3A           NOP  
5383: A0 BF        LDY  #$BF
5385: 08           PHP  
5386: 0F F0 00     SLO  $00F0
5389: 0F FC 00     SLO  $00FC
538C: 3F FC 00     RLA  $00FC,X
538F: 3F FC 00     RLA  $00FC,X
5392: 3D 7C 00     AND  $007C,X
5395: D5 7C        CMP  $7C,X
5397: 03 57        SLO  ($57,X)
5399: 70 0D        BVS  $53A8
539B: 5F F0 0D     SRE  $0DF0,X
539E: 75 E9        ADC  $E9,X
53A0: 0D 6F 65     ORA  $656F
53A3: 03 E5        SLO  ($E5,X)
53A5: 65 00        ADC  $00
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
53BC: 3A           NOP  
53BD: A0 BF        LDY  #$BF
53BF: 06 0F        ASL  $0F
53C1: 00           BRK  
53C2: 00           BRK  
53C3: 3F 0F 00     RLA  $000F,X
53C6: 15 35        ORA  $35,X
53C8: 00           BRK  
53C9: 37 35        RLA  $35,X
53CB: 00           BRK  
53CC: 15 37        ORA  $37,X
53CE: 00           BRK  
53CF: 5D 35 00     EOR  $0035,X
53D2: 3D 0D C0     AND  $C00D,X
53D5: 15 0D        ORA  $0D,X
53D7: 7C 05 01     NOP  $0105,X
53DA: 55 9F        EOR  $9F,X
53DC: 03 55        SLO  ($55,X)
53DE: A5 03        LDA  $03
53E0: 55 A9        EOR  $A9,X
53E2: 00           BRK  
53E3: 3F AA 00     RLA  $00AA,X
53E6: 03 AA        SLO  ($AA,X)
53E8: 00           BRK  
53E9: 03 AA        SLO  ($AA,X)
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
53FA: BF 04 C0     LAX  $C004,Y
53FD: 00           BRK  
53FE: 00           BRK  
53FF: F0 00        BEQ  $5401
5401: 00           BRK  
5402: FC 00 00     NOP  $0000,X
5405: FC 00 F0     NOP  $F000,X
5408: DC 03 5C     NOP  $5C03,X
540B: 5C 03 5C     NOP  $5C03,X
540E: 5C 00 DC     NOP  $DC00,X
5411: 70 00        BVS  $5413
5413: 5C 70 03     NOP  $0370,X
5416: 5C 59 C3     NOP  $C359,X
5419: 70 59        BVS  $5474
541B: 7D 70 69     ADC  $6970,X
541E: 55 40        EOR  $40,X
5420: A9 55        LDA  #$55
5422: C0 AB        CPY  #$AB
5424: D7 00        DCP  $00,X
5426: AB 3C        LAX  #$3C
5428: 00           BRK  
5429: AB 00        LAX  #$00
542B: 00           BRK  
542C: A8           TAY  
542D: 00           BRK  
542E: 00           BRK  
542F: AC 00 00     LDY  $0000
5432: AC 00 00     LDY  $0000
5435: AC BF 0A     LDY  $0ABF
5438: F0 0F        BEQ  $5449
543A: 03 5C        SLO  ($5C,X)
543C: 3F 03 5C     RLA  $5C03,X
543F: 15 03        ORA  $03,X
5441: 70 37        BVS  $547A
5443: 01 70        ORA  ($70,X)
5445: 15 0D        ORA  $0D,X
5447: 40           RTI  
5448: 5D 0D 70     EOR  $700D,X
544B: 3D 0D 5F     AND  $5F0D,X
544E: 15 01        ORA  $01,X
5450: 55 B5        EOR  $B5,X
5452: 03 55        SLO  ($55,X)
5454: AF 00 F5     LAX  $F500
5457: A5 00        LDA  $00
5459: 0F AA 00     SLO  $00AA
545C: 03 AA        SLO  ($AA,X)
545E: 00           BRK  
545F: 03 AA        SLO  ($AA,X)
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
5470: BF 07 F0     LAX  $F007,Y
5473: 0F 00 FC     SLO  $FC00
5476: 35 C0        AND  $C0,X
5478: FC 35 C0     NOP  $C035,X
547B: FC 0D C0     NOP  $C00D,X
547E: DC 0D C0     NOP  $C00D,X
5481: 5C 0D 40     NOP  $400D,X
5484: 70 01        BVS  $5487
5486: 70 70        BVS  $54F8
5488: 0D 70 D9     ORA  $D970
548B: F5 70        SBC  $70,X
548D: 59 55 40     EOR  $4055,Y
5490: 69 55        ADC  #$55
5492: C0 A9        CPY  #$A9
5494: 5F 00 AB     SRE  $AB00,X
5497: F0 00        BEQ  $5499
5499: AB 00        LAX  #$00
549B: 00           BRK  
549C: AB 00        LAX  #$00
549E: 00           BRK  
549F: A8           TAY  
54A0: 00           BRK  
54A1: 00           BRK  
54A2: AC 00 00     LDY  $0000
54A5: AC 00 00     LDY  $0000
54A8: AC BF 04     LDY  $04BF
54AB: 3F F0 00     RLA  $00F0,X
54AE: EA           NOP  
54AF: AC 00 EA     LDY  $EA00
54B2: AC 00 EA     LDY  $EA00
54B5: AC 00 EA     LDY  $EA00
54B8: AC 00 AB     LDY  $AB00
54BB: AC 00 57     LDY  $5700
54BE: 5C 03 57     NOP  $5703,X
54C1: 5C 03 54     NOP  $5403,X
54C4: 5C 03 5C     NOP  $5C03,X
54C7: 5C 01 5C     NOP  $5C01,X
54CA: 5C 0D 50     NOP  $500D,X
54CD: 5C 0D 70     NOP  $700D,X
54D0: 54 0D        NOP  $0D,X
54D2: 70 D4        BVS  $54A8
54D4: 0D 50 DC     ORA  $DC50
54D7: 01 50        ORA  ($50,X)
54D9: DC 01 40     NOP  $4001,X
54DC: DC 0D 40     NOP  $400D,X
54DF: DC 0D C0     NOP  $C00D,X
54E2: DC 3A C0     NOP  $C03A,X
54E5: EB EA        SBC  #$EA
54E7: C0 EB        CPY  #$EB
54E9: 00           BRK  
54EA: F0 00        BEQ  $54EC
54EC: 00           BRK  
54ED: DF 00 00     DCP  $0000,X
54F0: D5 C0        CMP  $C0,X
54F2: 00           BRK  
54F3: 3D 73 F0     AND  $F073,X
54F6: 03 5F        SLO  ($5F,X)
54F8: FC 03 57     NOP  $5703,X
54FB: 5C 00 D7     NOP  $D700,X
54FE: 7C 00 35     NOP  $3500,X
5501: 57 00        SRE  $00,X
5503: 35 75        AND  $75,X
5505: 00           BRK  
5506: 35 7F        AND  $7F,X
5508: 00           BRK  
5509: 0D 5C 00     ORA  $005C
550C: 0D 6C 00     ORA  $006C
550F: 0D 6B 00     ORA  $006B
5512: 02           JAM  
5513: 6B 00        ARR  #$00
5515: 03 AB        SLO  ($AB,X)
5517: 00           BRK  
5518: 03 AB        SLO  ($AB,X)
551A: 00           BRK  
551B: 03 AB        SLO  ($AB,X)
551D: 00           BRK  
551E: 03 A8        SLO  ($A8,X)
5520: 00           BRK  
5521: 03 AC        SLO  ($AC,X)
5523: 00           BRK  
5524: 03 AC        SLO  ($AC,X)
5526: 00           BRK  
5527: 03 FC        SLO  ($FC,X)
5529: 00           BRK  
552A: 00           BRK  
552B: 0E AC 00     ASL  $00AC
552E: 0E AC 00     ASL  $00AC
5531: 0E AC 0C     ASL  $0CAC
5534: 0E AC 3B     ASL  $3BAC
5537: 0E AC 3A     ASL  $3AAC
553A: CD 5C E9     CMP  $E95C
553D: 75 5C        ADC  $5C,X
553F: EF 5D 50     ISB  $505D
5542: 30 55        BMI  $5599
5544: 70 00        BVS  $5546
5546: D5 40        CMP  $40,X
5548: 00           BRK  
5549: F5 C0        SBC  $C0,X
554B: 03 55        SLO  ($55,X)
554D: C0 0D        CPY  #$0D
554F: 5F 00 0D     SRE  $0D00,X
5552: 70 00        BVS  $5554
5554: 35 C0        AND  $C0,X
5556: 00           BRK  
5557: E7 00        ISB  $00
5559: 00           BRK  
555A: EC 00 00     CPX  $0000
555D: A0 00        LDY  #$00
555F: 00           BRK  
5560: B0 00        BCS  $5562
5562: 00           BRK  
5563: 80 00        NOP  #$00
5565: 00           BRK  
5566: C0 BF        CPY  #$BF
5568: 05 F0        ORA  $F0
556A: 00           BRK  
556B: 0F FC 00     SLO  $00FC
556E: 0F FF 00     SLO  $00FF
5571: 3F DF 00     RLA  $00DF,X
5574: FD DC 03     SBC  $03DC,X
5577: AB 55        LAX  #$55
5579: 0E A6 75     ASL  $75A6
557C: 3A           NOP  
557D: 95 5F        STA  $5F,X
557F: 3A           NOP  
5580: A5 70        LDA  $70
5582: EA           NOP  
5583: A9 5C        LDA  #$5C
5585: FA           NOP  
5586: CF 01 BF     DCP  $BF01
5589: 57 BF        SRE  $BF,X
558B: 20 EF C0     JSR  $C0EF
558E: 03 AA        SLO  ($AA,X)
5590: C0 03        CPY  #$03
5592: AA           TAX  
5593: 70 03        BVS  $5598
5595: A9 5C        LDA  #$5C
5597: 00           BRK  
5598: E9 57        SBC  #$57
559A: 00           BRK  
559B: 3D 55 00     AND  $0055,X
559E: 03 55        SLO  ($55,X)
55A0: 00           BRK  
55A1: 00           BRK  
55A2: F5 00        SBC  $00,X
55A4: 00           BRK  
55A5: 0F BF 25     SLO  $25BF
55A8: D5 C0        CMP  $C0,X
55AA: 00           BRK  
55AB: 05 70        ORA  $70
55AD: 00           BRK  
55AE: 03 5C        SLO  ($5C,X)
55B0: 00           BRK  
55B1: 00           BRK  
55B2: D7 00        DCP  $00,X
55B4: 00           BRK  
55B5: 3C 00 C0     NOP  $C000,X
55B8: 00           BRK  
55B9: 00           BRK  
55BA: 70 00        BVS  $55BC
55BC: 00           BRK  
55BD: 5C 0C 00     NOP  $000C,X
55C0: 57 38        SRE  $38,X
55C2: 00           BRK  
55C3: D5 EC        CMP  $EC,X
55C5: 00           BRK  
55C6: 35 A0        AND  $A0,X
55C8: 00           BRK  
55C9: 0F B0 00     SLO  $00B0
55CC: 00           BRK  
55CD: C0 BF        CPY  #$BF
55CF: 1C FC 00     NOP  $00FC,X
55D2: 03 FF        SLO  ($FF,X)
55D4: 00           BRK  
55D5: 0F FF 00     SLO  $00FF
55D8: 0D DC 00     ORA  $00DC
55DB: 0F 55 00     SLO  $0055
55DE: 3A           NOP  
55DF: 5D 00 E6     EOR  $E600,X
55E2: 5F 03 A5     SRE  $A503,X
55E5: D7 03        DCP  $03,X
55E7: 95 CD        STA  $CD,X
55E9: 0E A5 F5     ASL  $F5A5
55EC: 3A           NOP  
55ED: A5 77        LDA  $77
55EF: 3A           NOP  
55F0: AD 57 FA     LDA  $FA57
55F3: BD 5C BF     LDA  $BF5C,X
55F6: 19 3A A5     ORA  $A53A,Y
55F9: 77 3A        RRA  $3A,X
55FB: AD 57 FA     LDA  $FA57
55FE: BD 5C EF     LDA  $EF5C,X
5601: C3 70        DCP  ($70,X)
5603: EA           NOP  
5604: CF 01 BF     DCP  $BF01
5607: C0 EA        CPY  #$EA
5609: 95 C0        STA  $C0,X
560B: EA           NOP  
560C: 55 70        EOR  $70,X
560E: 3A           NOP  
560F: 55 70        EOR  $70,X
5611: 0F 35 70     SLO  $7035
5614: 00           BRK  
5615: D5 70        CMP  $70,X
5617: 00           BRK  
5618: 55 C0        EOR  $C0,X
561A: 03 97        SLO  ($97,X)
561C: 00           BRK  
561D: 03 9C        SLO  ($9C,X)
561F: 00           BRK  
5620: 03 EC        SLO  ($EC,X)
5622: 00           BRK  
5623: 00           BRK  
5624: EB BF        SBC  #$BF
5626: 1A           NOP  
5627: 0F F0 00     SLO  $00F0
562A: 3F FC 00     RLA  $00FC,X
562D: FF 5C 00     ISB  $005C,X
5630: FF 7C 00     ISB  $007C,X
5633: F7 57        ISB  $57,X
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
5661: 3A           NOP  
5662: 57 00        SRE  $00,X
5664: 3F 57 00     RLA  $0057,X
5667: EB 97        SBC  #$97
5669: 00           BRK  
566A: EB AC        SBC  #$AC
566C: 00           BRK  
566D: EE B0 00     INC  $00B0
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
56A1: 0F F0 00     SLO  $00F0
56A4: 3F FC 00     RLA  $00FC,X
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
56BF: 3A           NOP  
56C0: 5C 00 3A     NOP  $3A00,X
56C3: 5C 00 3A     NOP  $3A00,X
56C6: 5B 00 3A     SRE  $3A00,Y
56C9: 5B 00 3A     SRE  $3A00,Y
56CC: 5B 00 3A     SRE  $3A00,Y
56CF: 5B 00 39     SRE  $3900,Y
56D2: 5B 00 39     SRE  $3900,Y
56D5: 5B 00 35     SRE  $3500,Y
56D8: 6B 00        ARR  #$00
56DA: 00           BRK  
56DB: D5 AC        CMP  $AC,X
56DD: 00           BRK  
56DE: D5 FC        CMP  $FC,X
56E0: 00           BRK  
56E1: D6 EB        DEC  $EB,X
56E3: 00           BRK  
56E4: 3A           NOP  
56E5: EB 00        SBC  #$00
56E7: 0E BB 00     ASL  $00BB
56EA: 0E 6B 00     ASL  $006B
56ED: 0D 57 00     ORA  $0057
56F0: 0D 5C 00     ORA  $005C
56F3: 0D 5C 00     ORA  $005C
56F6: 0D 5C 00     ORA  $005C
56F9: 0D 70 00     ORA  $0070
56FC: 0D 70 00     ORA  $0070
56FF: 0D 70 00     ORA  $0070
5702: 03 5C        SLO  ($5C,X)
5704: 00           BRK  
5705: 03 5C        SLO  ($5C,X)
5707: 00           BRK  
5708: 03 5C        SLO  ($5C,X)
570A: 00           BRK  
570B: 03 5C        SLO  ($5C,X)
570D: 00           BRK  
570E: 03 5C        SLO  ($5C,X)
5710: 00           BRK  
5711: 03 70        SLO  ($70,X)
5713: 00           BRK  
5714: 0E B0 00     ASL  $00B0
5717: 3A           NOP  
5718: B0 BF        BCS  $56D9
571A: 07 0F        SLO  $0F
571C: 00           BRK  
571D: 00           BRK  
571E: 3B 00 00     RLA  $0000,Y
5721: 3B 00 00     RLA  $0000,Y
5724: EB 00        SBC  #$00
5726: 03 AC        SLO  ($AC,X)
5728: 00           BRK  
5729: 0D B0 00     ORA  $00B0
572C: 35 B0        AND  $B0,X
572E: 00           BRK  
572F: D7 F0        DCP  $F0,X
5731: 03 57        SLO  ($57,X)
5733: 00           BRK  
5734: 0D 5C 00     ORA  $005C
5737: 0D 5F 0F     ORA  $0F5F
573A: 0D 55 FA     ORA  $FA55
573D: 03 55        SLO  ($55,X)
573F: AA           TAX  
5740: 00           BRK  
5741: D5 AA        CMP  $AA,X
5743: 00           BRK  
5744: 37 A5        RLA  $A5,X
5746: 00           BRK  
5747: EF 95 00     ISB  $0095
574A: EB FD        SBC  #$FD
574C: 03 A5        SLO  ($A5,X)
574E: 55 03        EOR  $03,X
5750: B5 55        LDA  $55,X
5752: 03 CF        SLO  ($CF,X)
5754: 01 CF        ORA  ($CF,X)
5756: F5 BF        SBC  $BF,X
5758: 1B FF 00     SLO  $00FF,Y
575B: 03 FF        SLO  ($FF,X)
575D: 00           BRK  
575E: 03 FD        SLO  ($FD,X)
5760: 00           BRK  
5761: 0F 77 FF     SLO  $FF77
5764: FF 75 EA     ISB  $EA75,X
5767: AA           TAX  
5768: 57 EA        SRE  $EA,X
576A: AA           TAX  
576B: 97 EA        SAX  $EA,Y
576D: A9 95        LDA  #$95
576F: 6A           ROR  A
5770: A5 73        LDA  $73
5772: 5A           NOP  
5773: A5 5D        LDA  $5D
5775: 5F FD 55     SRE  $55FD,X
5778: 5C 03 55     NOP  $5503,X
577B: 70 00        BVS  $577D
577D: D7 BF        DCP  $BF,X
577F: 1C C0 00     NOP  $00C0,X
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
5792: DC 00 00     NOP  $0000,X
5795: 5C 00 00     NOP  $0000,X
5798: 70 00        BVS  $579A
579A: 00           BRK  
579B: 70 00        BVS  $579D
579D: 00           BRK  
579E: C0 BF        CPY  #$BF
57A0: 07 0F        SLO  $0F
57A2: F0 00        BEQ  $57A4
57A4: 3F FC 00     RLA  $00FC,X
57A7: FF 5C 00     ISB  $005C,X
57AA: FF 7C 00     ISB  $007C,X
57AD: F7 57        ISB  $57,X
57AF: 00           BRK  
57B0: F5 75        SBC  $75,X
57B2: 00           BRK  
57B3: F5 7F        SBC  $7F,X
57B5: 00           BRK  
57B6: 35 5C        AND  $5C,X
57B8: 00           BRK  
57B9: AA           TAX  
57BA: 5C 03 9A     NOP  $9A03,X
57BD: F0 0E        BEQ  $57CD
57BF: 56 C0        LSR  $C0,X
57C1: 3A           NOP  
57C2: 56 C0        LSR  $C0,X
57C4: 3A           NOP  
57C5: 5A           NOP  
57C6: 00           BRK  
57C7: E9 5B        SBC  #$5B
57C9: 00           BRK  
57CA: E9 5C        SBC  #$5C
57CC: 00           BRK  
57CD: EA           NOP  
57CE: 57 00        SRE  $00,X
57D0: AA           TAX  
57D1: D5 C0        CMP  $C0,X
57D3: FA           NOP  
57D4: BD 70 0F     LDA  $0F70,X
57D7: C3 5C        DCP  ($5C,X)
57D9: 00           BRK  
57DA: 00           BRK  
57DB: 5C 00 00     NOP  $0000,X
57DE: F0 BF        BEQ  $579F
57E0: 0F 03 00     SLO  $0003
57E3: 00           BRK  
57E4: 03 00        SLO  ($00,X)
57E6: 00           BRK  
57E7: 02           JAM  
57E8: 00           BRK  
57E9: 00           BRK  
57EA: 0E 00 00     ASL  $0000
57ED: 0E 00 00     ASL  $0000
57F0: 0E 00 00     ASL  $0000
57F3: 0E 00 00     ASL  $0000
57F6: 0F 00 00     SLO  $0000
57F9: 0D 00 00     ORA  $0000
57FC: 05 00        ORA  $00
57FE: 3C 35 00     NOP  $0035,X
5801: 29 75        AND  #$75
5803: 00           BRK  
5804: E9 57        SBC  #$57
5806: 00           BRK  
5807: EF 57 00     ISB  $0057
580A: B0 3C        BCS  $5848
580C: 00           BRK  
580D: C0 BF        CPY  #$BF
580F: 1A           NOP  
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
5825: C3 D7        DCP  ($D7,X)
5827: 00           BRK  
5828: C3 54        DCP  ($54,X)
582A: 00           BRK  
582B: 01 5C        ORA  ($5C,X)
582D: 00           BRK  
582E: 0D 70 00     ORA  $0070
5831: 35 C0        AND  $C0,X
5833: 00           BRK  
5834: 3A           NOP  
5835: B0 00        BCS  $5837
5837: 3A           NOP  
5838: AC BF 1D     LDY  $1DBF
583B: 03 A0        SLO  ($A0,X)
583D: 00           BRK  
583E: 03 AA        SLO  ($AA,X)
5840: 00           BRK  
5841: 03 AA        SLO  ($AA,X)
5843: 00           BRK  
5844: 03 AA        SLO  ($AA,X)
5846: 00           BRK  
5847: 03 AB        SLO  ($AB,X)
5849: FF 03 57     ISB  $5703,X
584C: DD 30 57     CMP  $5730,X
584F: 55 EC        EOR  $EC,X
5851: D7 5D        DCP  $5D,X
5853: E7 D7        ISB  $D7
5855: 51 E5        EOR  ($E5),Y
5857: 57 71        SRE  $71,X
5859: ED 5E AD     SBC  $AD5E
585C: E3 F2        ISB  ($F2,X)
585E: A9 BF        LDA  #$BF
5860: 06 0F        ASL  $0F
5862: 00           BRK  
5863: 00           BRK  
5864: 3F 03 FC     RLA  $FC03,X
5867: 3F 0E AB     RLA  $AB0E,X
586A: F5 3A        SBC  $3A,X
586C: AA           TAX  
586D: 97 EA        SAX  $EA,Y
586F: AF 95 EA     LAX  $EA95
5872: B5 75        LDA  $75,X
5874: FA           NOP  
5875: B5 F5        LDA  $F5,X
5877: 0F F5 C7     SLO  $C7F5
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
589C: 07 C0        SLO  $C0
589E: 00           BRK  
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
58B8: FF 00 00     ISB  $0000,X
58BB: 3C BF 39     NOP  $39BF,X
58BE: 28           PLP  
58BF: 00           BRK  
58C0: 00           BRK  
58C1: AA           TAX  
58C2: 00           BRK  
58C3: 00           BRK  
58C4: 28           PLP  
58C5: BF 3C 2A     LAX  $2A3C,Y
58C8: AA           TAX  
58C9: A8           TAY  
58CA: CF 03 AA     DCP  $AA03
58CD: CF 01 BF     DCP  $BF01
58D0: FF FE CF     ISB  $CFFE,X
58D3: 01 BF        ORA  ($BF,X)
58D5: FF FE CF     ISB  $CFFE,X
58D8: 01 BF        ORA  ($BF,X)
58DA: FF FE CF     ISB  $CFFE,X
58DD: 01 BF        ORA  ($BF,X)
58DF: FF FE CF     ISB  $CFFE,X
58E2: 01 BF        ORA  ($BF,X)
58E4: FF FE CF     ISB  $CFFE,X
58E7: 01 BF        ORA  ($BF,X)
58E9: FF FE CF     ISB  $CFFE,X
58EC: 01 BF        ORA  ($BF,X)
58EE: FF FE CF     ISB  $CFFE,X
58F1: 01 BF        ORA  ($BF,X)
58F3: FF FE CF     ISB  $CFFE,X
58F6: 01 BF        ORA  ($BF,X)
58F8: FF FE CF     ISB  $CFFE,X
58FB: 01 BF        ORA  ($BF,X)
58FD: FF FE CF     ISB  $CFFE,X
5900: 01 BF        ORA  ($BF,X)
5902: FF FE CF     ISB  $CFFE,X
5905: 01 BF        ORA  ($BF,X)
5907: FF FE CF     ISB  $CFFE,X
590A: 03 AA        SLO  ($AA,X)
590C: 2A           ROL  A
590D: AA           TAX  
590E: A8           TAY  
590F: BF 0D 0C     LAX  $0C0D,Y
5912: FF FC 3C     ISB  $3CFC,X
5915: CC CC 0C     CPY  $0CCC
5918: CC CC 0C     CPY  $0CCC
591B: CC CC 3F     CPY  $3FCC
591E: FF FC BF     ISB  $BFFC,X
5921: 04 0A        NOP  $0A
5923: 00           BRK  
5924: 00           BRK  
5925: 2A           ROL  A
5926: 80 02        NOP  #$02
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
5938: 80 01        NOP  #$01
593A: A5 80        LDA  $80
593C: 00           BRK  
593D: 56 80        LSR  $80,X
593F: 01 5A        ORA  ($5A,X)
5941: 80 01        NOP  #$01
5943: A9 80        LDA  #$80
5945: 00           BRK  
5946: A2 40        LDX  #$40
5948: 00           BRK  
5949: A2 80        LDX  #$80
594B: 02           JAM  
594C: AA           TAX  
594D: 80 00        NOP  #$00
594F: 0C FF FC     NOP  $FCFF
5952: 3C CC CC     NOP  $CCCC,X
5955: 0C CC CC     NOP  $CCCC
5958: 0C CC CC     NOP  $CCCC
595B: 3F FF FC     RLA  $FCFF,X
595E: 00           BRK  
595F: 11 00        ORA  ($00),Y
5961: 20 6A 42     JSR  $426A
5964: 28           PLP  
5965: 2A           ROL  A
5966: 0A           ASL  A
5967: 2A           ROL  A
5968: 19 2A 0A     ORA  $0A2A,Y
596B: 2A           ROL  A
596C: 28           PLP  
596D: 0A           ASL  A
596E: AA           TAX  
596F: A8           TAY  
5970: 02           JAM  
5971: AA           TAX  
5972: A0 02        LDY  #$02
5974: AA           TAX  
5975: A0 00        LDY  #$00
5977: AA           TAX  
5978: 80 00        NOP  #$00
597A: 2A           ROL  A
597B: 00           BRK  
597C: 00           BRK  
597D: 08           PHP  
597E: 00           BRK  
597F: 00           BRK  
5980: 08           PHP  
5981: 00           BRK  
5982: 00           BRK  
5983: 2A           ROL  A
5984: 00           BRK  
5985: 00           BRK  
5986: 2A           ROL  A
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
59A1: 54 00        NOP  $00,X
59A3: 00           BRK  
59A4: 44 BF        NOP  $BF
59A6: 2B 03        ANC  #$03
59A8: C0 00        CPY  #$00
59AA: 03 FC        SLO  ($FC,X)
59AC: 00           BRK  
59AD: 0D 77 00     ORA  $0077
59B0: 35 F7        AND  $F7,X
59B2: 03 57        SLO  ($57,X)
59B4: F7 01        ISB  $01,X
59B6: 5F B7 05     SRE  $05B7,X
59B9: 7A           NOP  
59BA: D7 35        DCP  $35,X
59BC: EA           NOP  
59BD: D4 15        NOP  $15,X
59BF: AA           TAX  
59C0: DC D7 AA     NOP  $AAD7,X
59C3: 5C D6 AB     NOP  $ABD6,X
59C6: 5C 3D 6B     NOP  $6B3D,X
59C9: 50 FF        BVC  $59CA
59CB: 6D 70 FF     ADC  $FF70
59CE: F5 70        SBC  $70,X
59D0: FF F5 40     ISB  $40F5,X
59D3: FF F5 C0     ISB  $C0F5,X
59D6: 3F FF 00     RLA  $00FF,X
59D9: 0F C0 BF     SLO  $BFC0
59DC: 0C FF C0     NOP  $C0FF
59DF: 03 DD        SLO  ($DD,X)
59E1: C0 03        CPY  #$03
59E3: 5D C0 0D     EOR  $0DC0,X
59E6: 7D 40 05     ADC  $0540,X
59E9: FB 70 35     ISB  $3570,Y
59EC: AA           TAX  
59ED: 50 36        BVC  $5A25
59EF: AB 5C        LAX  #$5C
59F1: 36 AA        ROL  $AA,X
59F3: 9C 36 AA     SHY  $AA36,X
59F6: 9C 35 AA     SHY  $AA35,X
59F9: 9C 35 AA     SHY  $AA35,X
59FC: 5C 0D 9A     NOP  $9A0D,X
59FF: 5C 03 56     NOP  $5603,X
5A02: 70 03        BVS  $5A07
5A04: FF 00 03     ISB  $0300,X
5A07: FF 00 03     ISB  $0300,X
5A0A: FF 00 03     ISB  $0300,X
5A0D: FF 00 00     ISB  $0000,X
5A10: FC BF 0B     NOP  $0BBF,X
5A13: 03 C0        SLO  ($C0,X)
5A15: 00           BRK  
5A16: 3F C0 00     RLA  $00C0,X
5A19: DD 70 00     CMP  $0070,X
5A1C: DF 5C 00     DCP  $005C,X
5A1F: DF D5 C0     DCP  $C0D5,X
5A22: DE F5 40     DEC  $40F5,X
5A25: D7 AD        DCP  $AD,X
5A27: 50 17        BVC  $5A40
5A29: AB 5C        LAX  #$5C
5A2B: 37 AA        RLA  $AA,X
5A2D: 54 35        NOP  $35,X
5A2F: AA           TAX  
5A30: D7 35        DCP  $35,X
5A32: EA           NOP  
5A33: 97 05        SAX  $05,Y
5A35: E9 7C        SBC  #$7C
5A37: 0D 79 FF     ORA  $FF79
5A3A: 0D 5F FF     ORA  $FF5F
5A3D: 00           BRK  
5A3E: 5F FF 00     SRE  $00FF,X
5A41: 5F FF 00     SRE  $00FF,X
5A44: FF FC 00     ISB  $00FC,X
5A47: 03 F0        SLO  ($F0,X)
5A49: BF 1D D5     LAX  $D51D,Y
5A4C: C0 00        CPY  #$00
5A4E: 55 70        EOR  $70,X
5A50: 03 5E        SLO  ($5E,X)
5A52: FC 0D 7A     NOP  $7A0D,X
5A55: FF 35 FA     ISB  $FA35,X
5A58: FF F5 EA     ISB  $EAF5,X
5A5B: 7F DF EA     RRA  $EADF,X
5A5E: 7F D7 AA     RRA  $AAD7,X
5A61: 7F C5 AA     RRA  $AAC5,X
5A64: FF FD 6A     ISB  $6AFD,X
5A67: CF 01 BF     DCP  $BF01
5A6A: 3F 5A 5C     RLA  $5C5A,X
5A6D: 03 55        SLO  ($55,X)
5A6F: 70 00        BVS  $5A71
5A71: D5 C0        CMP  $C0,X
5A73: 00           BRK  
5A74: 0F BF 0C     SLO  $0CBF
5A77: 03 F0        SLO  ($F0,X)
5A79: 00           BRK  
5A7A: FF FC 03     ISB  $03FC,X
5A7D: 5F FF 01     SRE  $01FF,X
5A80: 5F FF 0D     SRE  $0DFF,X
5A83: 5F FF 0D     SRE  $0DFF,X
5A86: 79 FF 05     ADC  $05FF,Y
5A89: E9 7C        SBC  #$7C
5A8B: 35 EA        AND  $EA,X
5A8D: 97 35        SAX  $35,Y
5A8F: AA           TAX  
5A90: D7 37        DCP  $37,X
5A92: AA           TAX  
5A93: 54 17        NOP  $17,X
5A95: AB 5C        LAX  #$5C
5A97: D7 AD        DCP  $AD,X
5A99: 50 DE        BVC  $5A79
5A9B: F5 40        SBC  $40,X
5A9D: DF D5 C0     DCP  $C0D5,X
5AA0: DF 5C 00     DCP  $005C,X
5AA3: DD 70 00     CMP  $0070,X
5AA6: 3F C0 00     RLA  $00C0,X
5AA9: 03 C0        SLO  ($C0,X)
5AAB: BF 0C FC     LAX  $FC0C,Y
5AAE: 00           BRK  
5AAF: 03 FF        SLO  ($FF,X)
5AB1: 00           BRK  
5AB2: 03 FF        SLO  ($FF,X)
5AB4: 00           BRK  
5AB5: 03 FF        SLO  ($FF,X)
5AB7: 00           BRK  
5AB8: 03 FF        SLO  ($FF,X)
5ABA: 00           BRK  
5ABB: 03 56        SLO  ($56,X)
5ABD: 70 0D        BVS  $5ACC
5ABF: 9A           TXS  
5AC0: 5C 35 AA     NOP  $AA35,X
5AC3: 5C 35 AA     NOP  $AA35,X
5AC6: 9C 36 AA     SHY  $AA36,X
5AC9: 9C 36 AA     SHY  $AA36,X
5ACC: 9C 36 AB     SHY  $AB36,X
5ACF: 5C 35 AA     NOP  $AA35,X
5AD2: 50 05        BVC  $5AD9
5AD4: FB 70 0D     ISB  $0D70,Y
5AD7: 7D 40 03     ADC  $0340,X
5ADA: 5D C0 03     EOR  $03C0,X
5ADD: DD C0 00     CMP  $00C0,X
5AE0: FF C0 BF     ISB  $BFC0,X
5AE3: 0A           ASL  A
5AE4: 0F C0 00     SLO  $00C0
5AE7: 3F FF 00     RLA  $00FF,X
5AEA: FF F5 00     ISB  $00F5,X
5AED: FF F5 00     ISB  $00F5,X
5AF0: FF F5 70     ISB  $70F5,X
5AF3: FF 6D 70     ISB  $706D,X
5AF6: 3D 6B 50     AND  $506B,X
5AF9: D6 AB        DEC  $AB,X
5AFB: 5C D7 AA     NOP  $AAD7,X
5AFE: 5C 15 AA     NOP  $AA15,X
5B01: DC 35 EA     NOP  $EA35,X
5B04: D4 05        NOP  $05,X
5B06: 7A           NOP  
5B07: D7 01        DCP  $01,X
5B09: 5F B7 03     SRE  $03B7,X
5B0C: 57 F7        SRE  $F7,X
5B0E: 00           BRK  
5B0F: 35 F7        AND  $F7,X
5B11: 00           BRK  
5B12: 0D 77 00     ORA  $0077
5B15: 03 FC        SLO  ($FC,X)
5B17: 00           BRK  
5B18: 03 C0        SLO  ($C0,X)
5B1A: BF 16 03     LAX  $0316,Y
5B1D: 57 00        SRE  $00,X
5B1F: 0D 55 00     ORA  $0055
5B22: 3F B5 C0     RLA  $C0B5,X
5B25: FF AD 70     ISB  $70AD,X
5B28: FF AF 5C     ISB  $5CAF,X
5B2B: FD AB 5F     SBC  $5FAB,X
5B2E: FD AB F7     SBC  $F7AB,X
5B31: FD AA D7     SBC  $D7AA,X
5B34: FF AA 53     ISB  $53AA,X
5B37: FE A9 7F     INC  $7FA9,X
5B3A: 35 A5        AND  $A5,X
5B3C: FC 0D 55     NOP  $550D,X
5B3F: C0 03        CPY  #$03
5B41: 57 00        SRE  $00,X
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
5B56: 80 00        NOP  #$00
5B58: 00           BRK  
5B59: 80 00        NOP  #$00
5B5B: 02           JAM  
5B5C: 00           BRK  
5B5D: 00           BRK  
5B5E: 02           JAM  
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
5B6D: 80 00        NOP  #$00
5B6F: 00           BRK  
5B70: 80 BF        NOP  #$BF
5B72: 15 0A        ORA  $0A,X
5B74: 00           BRK  
5B75: 00           BRK  
5B76: 25 80        AND  $80
5B78: 00           BRK  
5B79: 25 80        AND  $80
5B7B: 00           BRK  
5B7C: 2A           ROL  A
5B7D: 80 00        NOP  #$00
5B7F: 0A           ASL  A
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
5BAA: BF 09 28     LAX  $2809,Y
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
5BBB: 02           JAM  
5BBC: 00           BRK  
5BBD: 00           BRK  
5BBE: 02           JAM  
5BBF: BF 03 80     LAX  $8003,Y
5BC2: 00           BRK  
5BC3: 00           BRK  
5BC4: 80 00        NOP  #$00
5BC6: 00           BRK  
5BC7: 20 00 00     JSR  $0000
5BCA: 20 00 00     JSR  $0000
5BCD: 08           PHP  
5BCE: 00           BRK  
5BCF: 00           BRK  
5BD0: 08           PHP  
5BD1: 00           BRK  
5BD2: 00           BRK  
5BD3: 02           JAM  
5BD4: 00           BRK  
5BD5: 00           BRK  
5BD6: 02           JAM  
5BD7: BF 1A 28     LAX  $281A,Y
5BDA: 00           BRK  
5BDB: 00           BRK  
5BDC: 9A           TXS  
5BDD: 00           BRK  
5BDE: 00           BRK  
5BDF: 5A           NOP  
5BE0: CF 03 AA     DCP  $AA03
5BE3: 00           BRK  
5BE4: 00           BRK  
5BE5: 28           PLP  
5BE6: BF 40 02     LAX  $0240,Y
5BE9: 00           BRK  
5BEA: 00           BRK  
5BEB: 02           JAM  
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
5BFA: 80 00        NOP  #$00
5BFC: 00           BRK  
5BFD: 80 00        NOP  #$00
5BFF: 02           JAM  
5C00: 00           BRK  
5C01: 00           BRK  
5C02: 02           JAM  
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
5C12: BF 09 08     LAX  $0809,Y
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
5C3E: 0A           ASL  A
5C3F: 00           BRK  
5C40: 00           BRK  
5C41: 2A           ROL  A
5C42: 80 00        NOP  #$00
5C44: 25 80        AND  $80
5C46: 00           BRK  
5C47: 25 80        AND  $80
5C49: 00           BRK  
5C4A: 0A           ASL  A
5C4B: BF 15 80     LAX  $8015,Y
5C4E: 00           BRK  
5C4F: 00           BRK  
5C50: 80 00        NOP  #$00
5C52: 00           BRK  
5C53: 20 00 00     JSR  $0000
5C56: 20 00 00     JSR  $0000
5C59: 08           PHP  
5C5A: 00           BRK  
5C5B: 00           BRK  
5C5C: 08           PHP  
5C5D: 00           BRK  
5C5E: 00           BRK  
5C5F: 02           JAM  
5C60: 00           BRK  
5C61: 00           BRK  
5C62: 02           JAM  
5C63: BF 03 80     LAX  $8003,Y
5C66: 00           BRK  
5C67: 00           BRK  
5C68: 80 00        NOP  #$00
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
5C78: BF 0A 28     LAX  $280A,Y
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
5C87: BF 2F 0F     LAX  $0F2F,Y
5C8A: F0 03        BEQ  $5C8F
5C8C: 3F FC 0D     RLA  $0DFC,X
5C8F: 35 FF        AND  $FF,X
5C91: 05 3D        ORA  $3D
5C93: FF 37 D5     ISB  $D537,X
5C96: DF 37 5D     DCP  $5D37,X
5C99: 5F 14 FD     SRE  $FD14,X
5C9C: 5F 14 35     SRE  $3514,X
5C9F: 5C DC 3A     NOP  $3ADC,X
5CA2: AC D7 3A     LDY  $3AD7
5CA5: AC 35 A9     LDY  $A935
5CA8: 6C 0D A9     JMP  ($A90D)
5CAB: 60           RTS  
5CAC: 37 A5        RLA  $A5,X
5CAE: 70 35        BVS  $5CE5
5CB0: A5 70        LDA  $70
5CB2: 0D 55 80     ORA  $8055
5CB5: 03 55        SLO  ($55,X)
5CB7: 80 03        NOP  #$03
5CB9: 96 C0        STX  $C0,Y
5CBB: 03 AA        SLO  ($AA,X)
5CBD: C0 03        CPY  #$03
5CBF: AA           TAX  
5CC0: 00           BRK  
5CC1: 02           JAM  
5CC2: FF 00 00     ISB  $0000,X
5CC5: 02           JAM  
5CC6: BB 00 0E     LAS  $0E00,Y
5CC9: BB 00 0E     LAS  $0E00,Y
5CCC: EB 00        SBC  #$00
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
5CE0: D7 50        DCP  $50,X
5CE2: 00           BRK  
5CE3: D7 70        DCP  $70,X
5CE5: 00           BRK  
5CE6: 17 70        SLO  $70,X
5CE8: 00           BRK  
5CE9: 37 50        RLA  $50,X
5CEB: 00           BRK  
5CEC: 35 DC        AND  $DC,X
5CEE: 00           BRK  
5CEF: 05 DC        ORA  $DC
5CF1: 00           BRK  
5CF2: 0E 1B 00     ASL  $001B
5CF5: 0E EB 00     ASL  $00EB
5CF8: 0A           ASL  A
5CF9: EC 00 3B     CPX  $3B00
5CFC: B0 00        BCS  $5CFE
5CFE: 3C C0 BF     NOP  $BFC0,X
5D01: 07 0F        SLO  $0F
5D03: 00           BRK  
5D04: 00           BRK  
5D05: FB 00 FF     ISB  $FF00,Y
5D08: AB 03        LAX  #$03
5D0A: 5D AF 03     EOR  $03AF,X
5D0D: 75 FB        ADC  $FB,X
5D0F: 03 D5        SLO  ($D5,X)
5D11: 6B 00        ARR  #$00
5D13: 55 6C        EOR  $6C,X
5D15: 03 55        SLO  ($55,X)
5D17: F0 0D        BEQ  $5D26
5D19: 5F 00 0D     SRE  $0D00,X
5D1C: 7D C0 0D     ADC  $0DC0,X
5D1F: CE 80 0D     DEC  $0D80
5D22: 4E C0 0D     LSR  $0DC0
5D25: 7B 00 0D     RRA  $0D00,Y
5D28: 4C 00 0D     JMP  $0D00
5D2B: C0 00        CPY  #$00
5D2D: 0D C0 00     ORA  $00C0
5D30: 3A           NOP  
5D31: C0 00        CPY  #$00
5D33: EF 00 00     ISB  $0000
5D36: F0 BF        BEQ  $5CF7
5D38: 14 13        NOP  $13,X
5D3A: 00           BRK  
5D3B: 00           BRK  
5D3C: DF 00 01     DCP  $0100,X
5D3F: D7 03        DCP  $03,X
5D41: CD 57 3E     CMP  $3E57
5D44: BD 7F EA     LDA  $EA7F,X
5D47: AD FF AA     LDA  $AAFF
5D4A: AB 57        LAX  #$57
5D4C: AA           TAX  
5D4D: B5 55        LDA  $55,X
5D4F: AA           TAX  
5D50: D5 7D        CMP  $7D,X
5D52: AA           TAX  
5D53: D5 C3        CMP  $C3,X
5D55: AA           TAX  
5D56: 80 00        NOP  #$00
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
5D6A: 5C 00 00     NOP  $0000,X
5D6D: D4 BF        NOP  $BF,X
5D6F: 16 0F        ASL  $0F,X
5D71: 00           BRK  
5D72: 03 3B        SLO  ($3B,X)
5D74: 00           BRK  
5D75: 0E EC 0C     ASL  $0CEC
5D78: 3B EC 37     RLA  $37EC,Y
5D7B: 3B D4 37     RLA  $37D4,Y
5D7E: 35 F7        AND  $F7,X
5D80: 37 05        RLA  $05,X
5D82: 75 C5        ADC  $C5,X
5D84: 0D 5D 4D     ORA  $4D5D
5D87: 03 57        SLO  ($57,X)
5D89: 7D 00 D7     ADC  $D700,X
5D8C: 73 00        RRA  ($00),Y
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
5DA3: 03 AF        SLO  ($AF,X)
5DA5: 00           BRK  
5DA6: 03 AB        SLO  ($AB,X)
5DA8: 00           BRK  
5DA9: 00           BRK  
5DAA: EB 00        SBC  #$00
5DAC: 00           BRK  
5DAD: 3C BF 0B     NOP  $0BBF,X
5DB0: 0F 00 00     SLO  $0000
5DB3: 3F C0 00     RLA  $00C0,X
5DB6: 3F FC C0     RLA  $C0FC,X
5DB9: 37 F7        RLA  $F7,X
5DBB: C0 1D        CPY  #$1D
5DBD: F7 70        ISB  $70,X
5DBF: 55 F7        EOR  $F7,X
5DC1: 5C F5 D7     NOP  $D7F5,X
5DC4: 57 D7        SRE  $D7,X
5DC6: DC DE AB     NOP  $ABDE,X
5DC9: 5C 3A 95     NOP  $953A,X
5DCC: 70 EA        BVS  $5DB8
5DCE: 55 C0        EOR  $C0,X
5DD0: AA           TAX  
5DD1: 57 00        SRE  $00,X
5DD3: AA           TAX  
5DD4: BC 00 AA     LDY  $AA00,X
5DD7: B0 00        BCS  $5DD9
5DD9: AA           TAX  
5DDA: C0 00        CPY  #$00
5DDC: AF 00 00     LAX  $0000
5DDF: F0 BF        BEQ  $5DA0
5DE1: 06 02        ASL  $02
5DE3: 02           JAM  
5DE4: 00           BRK  
5DE5: 02           JAM  
5DE6: 02           JAM  
5DE7: 00           BRK  
5DE8: 02           JAM  
5DE9: 02           JAM  
5DEA: 00           BRK  
5DEB: 02           JAM  
5DEC: 02           JAM  
5DED: 00           BRK  
5DEE: 02           JAM  
5DEF: 02           JAM  
5DF0: 00           BRK  
5DF1: 02           JAM  
5DF2: 02           JAM  
5DF3: 00           BRK  
5DF4: 02           JAM  
5DF5: 02           JAM  
5DF6: 00           BRK  
5DF7: 02           JAM  
5DF8: 02           JAM  
5DF9: 00           BRK  
5DFA: 02           JAM  
5DFB: 02           JAM  
5DFC: 00           BRK  
5DFD: 02           JAM  
5DFE: 02           JAM  
5DFF: 00           BRK  
5E00: 02           JAM  
5E01: 02           JAM  
5E02: 00           BRK  
5E03: 02           JAM  
5E04: 02           JAM  
5E05: 00           BRK  
5E06: 02           JAM  
5E07: 02           JAM  
5E08: 00           BRK  
5E09: 03 02        SLO  ($02,X)
5E0B: 00           BRK  
5E0C: 02           JAM  
5E0D: 03 00        SLO  ($00,X)
5E0F: 03 02        SLO  ($02,X)
5E11: C0 02        CPY  #$02
5E13: CA           DEX  
5E14: B0 0A        BCS  $5E20
5E16: BA           TSX  
5E17: AC 2A AE     LDY  $AE2A
5E1A: A8           TAY  
5E1B: AA           TAX  
5E1C: A8           TAY  
5E1D: BF 05 02     LAX  $0205,Y
5E20: 02           JAM  
5E21: 00           BRK  
5E22: 02           JAM  
5E23: 02           JAM  
5E24: 00           BRK  
5E25: 02           JAM  
5E26: 02           JAM  
5E27: 00           BRK  
5E28: 02           JAM  
5E29: 02           JAM  
5E2A: 00           BRK  
5E2B: 02           JAM  
5E2C: 02           JAM  
5E2D: 00           BRK  
5E2E: 02           JAM  
5E2F: 02           JAM  
5E30: 00           BRK  
5E31: 02           JAM  
5E32: 02           JAM  
5E33: 00           BRK  
5E34: 02           JAM  
5E35: 02           JAM  
5E36: 00           BRK  
5E37: 02           JAM  
5E38: 02           JAM  
5E39: 00           BRK  
5E3A: 02           JAM  
5E3B: 02           JAM  
5E3C: 00           BRK  
5E3D: 02           JAM  
5E3E: 02           JAM  
5E3F: 00           BRK  
5E40: 02           JAM  
5E41: 02           JAM  
5E42: 00           BRK  
5E43: 02           JAM  
5E44: 02           JAM  
5E45: 00           BRK  
5E46: 02           JAM  
5E47: 02           JAM  
5E48: 00           BRK  
5E49: 02           JAM  
5E4A: 02           JAM  
5E4B: 00           BRK  
5E4C: 02           JAM  
5E4D: 02           JAM  
5E4E: 00           BRK  
5E4F: 02           JAM  
5E50: 02           JAM  
5E51: 00           BRK  
5E52: 02           JAM  
5E53: 02           JAM  
5E54: 00           BRK  
5E55: 02           JAM  
5E56: 02           JAM  
5E57: 00           BRK  
5E58: 02           JAM  
5E59: 02           JAM  
5E5A: 00           BRK  
5E5B: 02           JAM  
5E5C: 02           JAM  
5E5D: 00           BRK  
5E5E: 00           BRK  
5E5F: 02           JAM  
5E60: AA           TAX  
5E61: BF 4D 33     LAX  $334D,Y
5E64: FF F0 F3     ISB  $F3F0,X
5E67: 33 30        RLA  ($30),Y
5E69: 33 33        RLA  ($33),Y
5E6B: 30 33        BMI  $5EA0
5E6D: 33 30        RLA  ($30),Y
5E6F: FF FF F0     ISB  $F0FF,X
5E72: BF 06 02     LAX  $0206,Y
5E75: 20 00 09     JSR  $0900
5E78: 98           TYA  
5E79: 00           BRK  
5E7A: 27 76        RLA  $76
5E7C: 00           BRK  
5E7D: A9 9A        LDA  #$9A
5E7F: A0 AA        LDY  #$AA
5E81: AA           TAX  
5E82: 90 AA        BCC  $5E2E
5E84: AA           TAX  
5E85: A0 2A        LDY  #$2A
5E87: AA           TAX  
5E88: 80 0A        NOP  #$0A
5E8A: A8           TAY  
5E8B: 00           BRK  
5E8C: 0A           ASL  A
5E8D: A0 00        LDY  #$00
5E8F: 00           BRK  
5E90: 02           JAM  
5E91: 00           BRK  
5E92: 00           BRK  
5E93: 02           JAM  
5E94: 00           BRK  
5E95: 00           BRK  
5E96: 02           JAM  
5E97: 00           BRK  
5E98: 00           BRK  
5E99: 02           JAM  
5E9A: 00           BRK  
5E9B: 00           BRK  
5E9C: 02           JAM  
5E9D: 00           BRK  
5E9E: 00           BRK  
5E9F: 02           JAM  
5EA0: 00           BRK  
5EA1: 00           BRK  
5EA2: 02           JAM  
5EA3: 00           BRK  
5EA4: 00           BRK  
5EA5: 02           JAM  
5EA6: 00           BRK  
5EA7: 00           BRK  
5EA8: 02           JAM  
5EA9: 00           BRK  
5EAA: 00           BRK  
5EAB: 02           JAM  
5EAC: 00           BRK  
5EAD: 00           BRK  
5EAE: 02           JAM  
5EAF: 00           BRK  
5EB0: 00           BRK  
5EB1: 02           JAM  
5EB2: 00           BRK  
5EB3: 00           BRK  
5EB4: 02           JAM  
5EB5: 00           BRK  
5EB6: 00           BRK  
5EB7: 02           JAM  
5EB8: 00           BRK  
5EB9: 00           BRK  
5EBA: 02           JAM  
5EBB: 00           BRK  
5EBC: 00           BRK  
5EBD: 02           JAM  
5EBE: 00           BRK  
5EBF: 00           BRK  
5EC0: 02           JAM  
5EC1: 00           BRK  
5EC2: 00           BRK  
5EC3: 02           JAM  
5EC4: 00           BRK  
5EC5: 00           BRK  
5EC6: 02           JAM  
5EC7: 00           BRK  
5EC8: 00           BRK  
5EC9: 02           JAM  
5ECA: 00           BRK  
5ECB: 00           BRK  
5ECC: 02           JAM  
5ECD: BF 03 02     LAX  $0203,Y
5ED0: AA           TAX  
5ED1: 00           BRK  
5ED2: 00           BRK  
5ED3: 02           JAM  
5ED4: 00           BRK  
5ED5: 00           BRK  
5ED6: 02           JAM  
5ED7: 00           BRK  
5ED8: 00           BRK  
5ED9: 02           JAM  
5EDA: 00           BRK  
5EDB: 00           BRK  
5EDC: 02           JAM  
5EDD: 00           BRK  
5EDE: 00           BRK  
5EDF: 02           JAM  
5EE0: 00           BRK  
5EE1: 00           BRK  
5EE2: 02           JAM  
5EE3: 00           BRK  
5EE4: 00           BRK  
5EE5: 02           JAM  
5EE6: 00           BRK  
5EE7: 00           BRK  
5EE8: 02           JAM  
5EE9: 00           BRK  
5EEA: 00           BRK  
5EEB: 02           JAM  
5EEC: 00           BRK  
5EED: 00           BRK  
5EEE: 02           JAM  
5EEF: 00           BRK  
5EF0: 00           BRK  
5EF1: 02           JAM  
5EF2: 00           BRK  
5EF3: 00           BRK  
5EF4: 02           JAM  
5EF5: 00           BRK  
5EF6: 00           BRK  
5EF7: 02           JAM  
5EF8: 00           BRK  
5EF9: 00           BRK  
5EFA: 02           JAM  
5EFB: 00           BRK  
5EFC: 00           BRK  
5EFD: 02           JAM  
5EFE: 00           BRK  
5EFF: 00           BRK  
5F00: 02           JAM  
5F01: 00           BRK  
5F02: 00           BRK  
5F03: 02           JAM  
5F04: 00           BRK  
5F05: 00           BRK  
5F06: 02           JAM  
5F07: 00           BRK  
5F08: 00           BRK  
5F09: 02           JAM  
5F0A: 00           BRK  
5F0B: 00           BRK  
5F0C: 02           JAM  
5F0D: 00           BRK  
5F0E: 00           BRK  
5F0F: 02           JAM  
5F10: BB 5A 30     LAS  $305A,Y
5F13: 5F EE 05     SRE  $05EE,X
5F16: A8           TAY  
5F17: 00           BRK  
5F18: FF 00 FF     ISB  $FF00,X
5F1B: 00           BRK  
5F1C: FF 00 FF     ISB  $FF00,X
5F1F: A5 FF        LDA  $FF
5F21: 00           BRK  
5F22: FF 00 FF     ISB  $FF00,X
5F25: 00           BRK  
5F26: FF 00 FD     ISB  $FD00,X
5F29: 00           BRK  
5F2A: F7 00        ISB  $00,X
5F2C: FF 00 FF     ISB  $FF00,X
5F2F: 00           BRK  
5F30: FF 00 FF     ISB  $FF00,X
5F33: 00           BRK  
5F34: FF 00 FF     ISB  $FF00,X
5F37: 00           BRK  
5F38: FF 00 FF     ISB  $FF00,X
5F3B: 00           BRK  
5F3C: FF 00 FF     ISB  $FF00,X
5F3F: 00           BRK  
5F40: FF 00 FF     ISB  $FF00,X
5F43: 00           BRK  
5F44: FF 00 FF     ISB  $FF00,X
5F47: 00           BRK  
5F48: FF 00 BB     ISB  $BB00,X
5F4B: D9 FF 58     CMP  $58FF,Y
5F4E: F7 00        ISB  $00,X
5F50: FF 00 FF     ISB  $FF00,X
5F53: 00           BRK  
5F54: FF 00 FF     ISB  $FF00,X
5F57: 00           BRK  
5F58: FF 00 FF     ISB  $FF00,X
5F5B: 00           BRK  
5F5C: FF 00 FF     ISB  $FF00,X
5F5F: 00           BRK  
5F60: FF 00 FF     ISB  $FF00,X
5F63: 00           BRK  
5F64: FF 00 FF     ISB  $FF00,X
5F67: 00           BRK  
5F68: FF 00 FF     ISB  $FF00,X
5F6B: 00           BRK  
5F6C: FF 00 FF     ISB  $FF00,X
5F6F: 00           BRK  
5F70: FF 00 FF     ISB  $FF00,X
5F73: 00           BRK  
5F74: FF 00 FF     ISB  $FF00,X
5F77: 00           BRK  
5F78: FF 00 FF     ISB  $FF00,X
5F7B: 00           BRK  
5F7C: FF 00 FF     ISB  $FF00,X
5F7F: 00           BRK  
5F80: FF 00 FF     ISB  $FF00,X
5F83: 00           BRK  
5F84: FF 00 FF     ISB  $FF00,X
5F87: 00           BRK  
5F88: FF 00 FF     ISB  $FF00,X
5F8B: 58           CLI  
5F8C: 58           CLI  
5F8D: 02           JAM  
5F8E: 00           BRK  
5F8F: 00           BRK  
5F90: 02           JAM  
5F91: 00           BRK  
5F92: 00           BRK  
5F93: 02           JAM  
5F94: 00           BRK  
5F95: 00           BRK  
5F96: 02           JAM  
5F97: 00           BRK  
5F98: 00           BRK  
5F99: 02           JAM  
5F9A: 00           BRK  
5F9B: 00           BRK  
5F9C: 02           JAM  
5F9D: 00           BRK  
5F9E: 00           BRK  
5F9F: 02           JAM  
5FA0: 00           BRK  
5FA1: 00           BRK  
5FA2: 02           JAM  
5FA3: 00           BRK  
5FA4: 00           BRK  
5FA5: 02           JAM  
5FA6: 00           BRK  
5FA7: 00           BRK  
5FA8: 02           JAM  
5FA9: 00           BRK  
5FAA: 00           BRK  
5FAB: 02           JAM  
5FAC: 00           BRK  
5FAD: 00           BRK  
5FAE: 02           JAM  
5FAF: 00           BRK  
5FB0: 00           BRK  
5FB1: 02           JAM  
5FB2: 00           BRK  
5FB3: 00           BRK  
5FB4: 02           JAM  
5FB5: 00           BRK  
5FB6: 00           BRK  
5FB7: 02           JAM  
5FB8: 00           BRK  
5FB9: 00           BRK  
5FBA: 02           JAM  
5FBB: 00           BRK  
5FBC: 00           BRK  
5FBD: 02           JAM  
5FBE: 00           BRK  
5FBF: 00           BRK  
5FC0: 02           JAM  
5FC1: 00           BRK  
5FC2: 00           BRK  
5FC3: 02           JAM  
5FC4: BF 03 02     LAX  $0203,Y
5FC7: AA           TAX  
5FC8: 00           BRK  
5FC9: 00           BRK  
5FCA: 02           JAM  
5FCB: 00           BRK  
5FCC: 00           BRK  
5FCD: 02           JAM  
5FCE: 00           BRK  
5FCF: 00           BRK  
5FD0: 02           JAM  
5FD1: 00           BRK  
5FD2: 00           BRK  
5FD3: 02           JAM  
5FD4: 00           BRK  
5FD5: 00           BRK  
5FD6: 02           JAM  
5FD7: 00           BRK  
5FD8: 00           BRK  
5FD9: 02           JAM  
5FDA: 00           BRK  
5FDB: 00           BRK  
5FDC: 02           JAM  
5FDD: 00           BRK  
5FDE: 00           BRK  
5FDF: 02           JAM  
5FE0: 00           BRK  
5FE1: 00           BRK  
5FE2: 02           JAM  
5FE3: 00           BRK  
5FE4: 00           BRK  
5FE5: 02           JAM  
5FE6: 00           BRK  
5FE7: 00           BRK  
5FE8: 02           JAM  
5FE9: 00           BRK  
5FEA: 00           BRK  
5FEB: 02           JAM  
5FEC: 00           BRK  
5FED: 00           BRK  
5FEE: 02           JAM  
5FEF: 00           BRK  
5FF0: 00           BRK  
5FF1: 02           JAM  
5FF2: 00           BRK  
5FF3: 00           BRK  
5FF4: 02           JAM  
5FF5: 00           BRK  
5FF6: 00           BRK  
5FF7: 02           JAM  
5FF8: 00           BRK  
5FF9: 00           BRK  
5FFA: 02           JAM  
5FFB: 00           BRK  
5FFC: 00           BRK  
5FFD: 02           JAM  
5FFE: 00           BRK  
5FFF: 00           BRK  
6000: 02           JAM  
6001: 00           BRK  
6002: 00           BRK  
6003: 02           JAM  
6004: 00           BRK  
6005: 00           BRK  
6006: 02           JAM  
6007: BB 5A 30     LAS  $305A,Y
600A: 5F EE 05     SRE  $05EE,X
600D: A8           TAY  
600E: 00           BRK  
600F: FF 00 FF     ISB  $FF00,X
6012: 00           BRK  
6013: FF 00 FF     ISB  $FF00,X
6016: A5 FF        LDA  $FF
6018: 00           BRK  
6019: FF 00 FF     ISB  $FF00,X
601C: 00           BRK  
601D: FF 00 FD     ISB  $FD00,X
6020: 00           BRK  
6021: F7 00        ISB  $00,X
6023: FF 00 FF     ISB  $FF00,X
6026: 00           BRK  
6027: FF 00 FF     ISB  $FF00,X
602A: 00           BRK  
602B: FF 00 FF     ISB  $FF00,X
602E: 00           BRK  
602F: FF 00 FF     ISB  $FF00,X
6032: 00           BRK  
6033: FF 00 FF     ISB  $FF00,X
6036: 00           BRK  
6037: FF 00 FF     ISB  $FF00,X
603A: 00           BRK  
603B: FF 00 FF     ISB  $FF00,X
603E: 00           BRK  
603F: FF 00 BB     ISB  $BB00,X
6042: D9 FF 58     CMP  $58FF,Y
6045: F7 00        ISB  $00,X
6047: FF 00 FF     ISB  $FF00,X
604A: 00           BRK  
604B: FF 00 FF     ISB  $FF00,X
604E: 00           BRK  
604F: FF 00 FF     ISB  $FF00,X
6052: 00           BRK  
6053: FF 00 FF     ISB  $FF00,X
6056: 00           BRK  
6057: FF 00 FF     ISB  $FF00,X
605A: 00           BRK  
605B: FF 00 FF     ISB  $FF00,X
605E: 00           BRK  
605F: FF 00 FF     ISB  $FF00,X
6062: 00           BRK  
6063: FF 00 FF     ISB  $FF00,X
6066: 00           BRK  
6067: FF 00 FF     ISB  $FF00,X
606A: 00           BRK  
606B: FF 00 FF     ISB  $FF00,X
606E: 00           BRK  
606F: FF 00 FF     ISB  $FF00,X
6072: 00           BRK  
6073: FF 00 FF     ISB  $FF00,X
6076: 00           BRK  
6077: FF 00 FF     ISB  $FF00,X
607A: 00           BRK  
607B: FF 00 FF     ISB  $FF00,X
607E: 00           BRK  
607F: FF 00 FF     ISB  $FF00,X
6082: 58           CLI  
6083: 58           CLI  
6084: 02           JAM  
6085: 00           BRK  
6086: 00           BRK  
6087: 02           JAM  
6088: 00           BRK  
6089: 00           BRK  
608A: 02           JAM  
608B: 00           BRK  
608C: 00           BRK  
608D: 02           JAM  
608E: 00           BRK  
608F: 00           BRK  
6090: 02           JAM  
6091: 00           BRK  
6092: 00           BRK  
6093: 02           JAM  
6094: 00           BRK  
6095: 00           BRK  
6096: 02           JAM  
6097: 00           BRK  
6098: 00           BRK  
6099: 02           JAM  
609A: 00           BRK  
609B: 00           BRK  
609C: 02           JAM  
609D: 00           BRK  
609E: 00           BRK  
609F: 02           JAM  
60A0: 00           BRK  
60A1: 00           BRK  
60A2: 02           JAM  
60A3: 00           BRK  
60A4: 00           BRK  
60A5: 02           JAM  
60A6: 00           BRK  
60A7: 00           BRK  
60A8: 02           JAM  
60A9: 00           BRK  
60AA: 00           BRK  
60AB: 02           JAM  
60AC: 00           BRK  
60AD: 00           BRK  
60AE: 02           JAM  
60AF: 00           BRK  
60B0: 00           BRK  
60B1: 02           JAM  
60B2: 00           BRK  
60B3: 00           BRK  
60B4: 02           JAM  
60B5: 00           BRK  
60B6: 00           BRK  
60B7: 02           JAM  
60B8: 00           BRK  
60B9: 00           BRK  
60BA: 02           JAM  
60BB: BF 03 02     LAX  $0203,Y
60BE: AA           TAX  
60BF: 00           BRK  
60C0: 00           BRK  
60C1: 02           JAM  
60C2: 00           BRK  
60C3: 00           BRK  
60C4: 02           JAM  
60C5: 00           BRK  
60C6: 00           BRK  
60C7: 02           JAM  
60C8: 00           BRK  
60C9: 00           BRK  
60CA: 02           JAM  
60CB: 00           BRK  
60CC: 00           BRK  
60CD: 02           JAM  
60CE: 00           BRK  
60CF: 00           BRK  
60D0: 02           JAM  
60D1: 00           BRK  
60D2: 00           BRK  
60D3: 02           JAM  
60D4: 00           BRK  
60D5: 00           BRK  
60D6: 02           JAM  
60D7: 00           BRK  
60D8: 00           BRK  
60D9: 02           JAM  
60DA: 00           BRK  
60DB: 00           BRK  
60DC: 02           JAM  
60DD: 00           BRK  
60DE: 00           BRK  
60DF: 02           JAM  
60E0: 00           BRK  
60E1: 00           BRK  
60E2: 02           JAM  
60E3: 00           BRK  
60E4: 00           BRK  
60E5: 02           JAM  
60E6: 00           BRK  
60E7: 00           BRK  
60E8: 02           JAM  
60E9: 00           BRK  
60EA: 00           BRK  
60EB: 02           JAM  
60EC: 00           BRK  
60ED: 00           BRK  
60EE: 02           JAM  
60EF: 00           BRK  
60F0: 00           BRK  
60F1: 02           JAM  
60F2: 00           BRK  
60F3: 00           BRK  
60F4: 02           JAM  
60F5: 00           BRK  
60F6: 00           BRK  
60F7: 02           JAM  
60F8: 00           BRK  
60F9: 00           BRK  
60FA: 02           JAM  
60FB: 00           BRK  
60FC: 00           BRK  
60FD: 02           JAM  
60FE: BB 5A 30     LAS  $305A,Y
6101: 5F EE 05     SRE  $05EE,X
6104: A8           TAY  
6105: 00           BRK  
6106: FF 00 FF     ISB  $FF00,X
6109: 00           BRK  
610A: FF 00 FF     ISB  $FF00,X
610D: A5 FF        LDA  $FF
610F: 00           BRK  
6110: FF 00 FF     ISB  $FF00,X
6113: 00           BRK  
6114: FF 00 FD     ISB  $FD00,X
6117: 00           BRK  
6118: F7 00        ISB  $00,X
611A: FF 00 FF     ISB  $FF00,X
611D: 00           BRK  
611E: FF 00 FF     ISB  $FF00,X
6121: 00           BRK  
6122: FF 00 FF     ISB  $FF00,X
6125: 00           BRK  
6126: FF 00 FF     ISB  $FF00,X
6129: 00           BRK  
612A: FF 00 FF     ISB  $FF00,X
612D: 00           BRK  
612E: FF 00 FF     ISB  $FF00,X
6131: 00           BRK  
6132: FF 00 FF     ISB  $FF00,X
6135: 00           BRK  
6136: FF 00 BB     ISB  $BB00,X
6139: D9 FF 58     CMP  $58FF,Y
613C: F7 00        ISB  $00,X
613E: FF 00 FF     ISB  $FF00,X
6141: 00           BRK  
6142: FF 00 FF     ISB  $FF00,X
6145: 00           BRK  
6146: FF 00 FF     ISB  $FF00,X
6149: 00           BRK  
614A: FF 00 FF     ISB  $FF00,X
614D: 00           BRK  
614E: FF 00 FF     ISB  $FF00,X
6151: 00           BRK  
6152: FF 00 FF     ISB  $FF00,X
6155: 00           BRK  
6156: FF 00 FF     ISB  $FF00,X
6159: 00           BRK  
615A: FF 00 FF     ISB  $FF00,X
615D: 00           BRK  
615E: FF 00 FF     ISB  $FF00,X
6161: 00           BRK  
6162: FF 00 FF     ISB  $FF00,X
6165: 00           BRK  
6166: FF 00 FF     ISB  $FF00,X
6169: 00           BRK  
616A: FF 00 FF     ISB  $FF00,X
616D: 00           BRK  
616E: FF 00 FF     ISB  $FF00,X
6171: 00           BRK  
6172: FF 00 FF     ISB  $FF00,X
6175: 00           BRK  
6176: FF 00 FF     ISB  $FF00,X
6179: 58           CLI  
617A: 58           CLI  
617B: 02           JAM  
617C: 00           BRK  
617D: 00           BRK  
617E: 02           JAM  
617F: 00           BRK  
6180: 00           BRK  
6181: 02           JAM  
6182: 00           BRK  
6183: 00           BRK  
6184: 02           JAM  
6185: 00           BRK  
6186: 00           BRK  
6187: 02           JAM  
6188: 00           BRK  
6189: 00           BRK  
618A: 02           JAM  
618B: 00           BRK  
618C: 00           BRK  
618D: 02           JAM  
618E: 00           BRK  
618F: 00           BRK  
6190: 02           JAM  
6191: 00           BRK  
6192: 00           BRK  
6193: 02           JAM  
6194: 00           BRK  
6195: 00           BRK  
6196: 02           JAM  
6197: 00           BRK  
6198: 00           BRK  
6199: 02           JAM  
619A: 00           BRK  
619B: 00           BRK  
619C: 02           JAM  
619D: 00           BRK  
619E: 00           BRK  
619F: 02           JAM  
61A0: 00           BRK  
61A1: 00           BRK  
61A2: 02           JAM  
61A3: 00           BRK  
61A4: 00           BRK  
61A5: 02           JAM  
61A6: 00           BRK  
61A7: 00           BRK  
61A8: 02           JAM  
61A9: 00           BRK  
61AA: 00           BRK  
61AB: 02           JAM  
61AC: 00           BRK  
61AD: 00           BRK  
61AE: 02           JAM  
61AF: 00           BRK  
61B0: 00           BRK  
61B1: 02           JAM  
61B2: BF 03 02     LAX  $0203,Y
61B5: AA           TAX  
61B6: 00           BRK  
61B7: 00           BRK  
61B8: 02           JAM  
61B9: 00           BRK  
61BA: 00           BRK  
61BB: 02           JAM  
61BC: 00           BRK  
61BD: 00           BRK  
61BE: 02           JAM  
61BF: 00           BRK  
61C0: 00           BRK  
61C1: 02           JAM  
61C2: 00           BRK  
61C3: 00           BRK  
61C4: 02           JAM  
61C5: 00           BRK  
61C6: 00           BRK  
61C7: 02           JAM  
61C8: 00           BRK  
61C9: 00           BRK  
61CA: 02           JAM  
61CB: 00           BRK  
61CC: 00           BRK  
61CD: 02           JAM  
61CE: 00           BRK  
61CF: 00           BRK  
61D0: 02           JAM  
61D1: 00           BRK  
61D2: 00           BRK  
61D3: 02           JAM  
61D4: 00           BRK  
61D5: 00           BRK  
61D6: 02           JAM  
61D7: 00           BRK  
61D8: 00           BRK  
61D9: 02           JAM  
61DA: 00           BRK  
61DB: 00           BRK  
61DC: 02           JAM  
61DD: 00           BRK  
61DE: 00           BRK  
61DF: 02           JAM  
61E0: 00           BRK  
61E1: 00           BRK  
61E2: 02           JAM  
61E3: 00           BRK  
61E4: 00           BRK  
61E5: 02           JAM  
61E6: 00           BRK  
61E7: 00           BRK  
61E8: 02           JAM  
61E9: 00           BRK  
61EA: 00           BRK  
61EB: 02           JAM  
61EC: 00           BRK  
61ED: 00           BRK  
61EE: 02           JAM  
61EF: 00           BRK  
61F0: 00           BRK  
61F1: 02           JAM  
61F2: 00           BRK  
61F3: 00           BRK  
61F4: 02           JAM  
61F5: BB 5A 30     LAS  $305A,Y
61F8: 5F EE 05     SRE  $05EE,X
61FB: A8           TAY  
61FC: 00           BRK  
61FD: FF 00 FF     ISB  $FF00,X
6200: 00           BRK  
6201: FF 00 FF     ISB  $FF00,X
6204: A5 FF        LDA  $FF
6206: 00           BRK  
6207: FF 00 FF     ISB  $FF00,X
620A: 00           BRK  
620B: FF 00 FD     ISB  $FD00,X
620E: 00           BRK  
620F: F7 00        ISB  $00,X
6211: FF 00 FF     ISB  $FF00,X
6214: 00           BRK  
6215: FF 00 FF     ISB  $FF00,X
6218: 00           BRK  
6219: FF 00 FF     ISB  $FF00,X
621C: 00           BRK  
621D: FF 00 FF     ISB  $FF00,X
6220: 00           BRK  
6221: FF 00 FF     ISB  $FF00,X
6224: 00           BRK  
6225: FF 00 FF     ISB  $FF00,X
6228: 00           BRK  
6229: FF 00 FF     ISB  $FF00,X
622C: 00           BRK  
622D: FF 00 BB     ISB  $BB00,X
6230: D9 FF 58     CMP  $58FF,Y
6233: F7 00        ISB  $00,X
6235: FF 00 FF     ISB  $FF00,X
6238: 00           BRK  
6239: FF 00 FF     ISB  $FF00,X
623C: 00           BRK  
623D: FF 00 FF     ISB  $FF00,X
6240: 00           BRK  
6241: FF 00 FF     ISB  $FF00,X
6244: 00           BRK  
6245: FF 00 FF     ISB  $FF00,X
6248: 00           BRK  
6249: FF 00 FF     ISB  $FF00,X
624C: 00           BRK  
624D: FF 00 FF     ISB  $FF00,X
6250: 00           BRK  
6251: FF 00 FF     ISB  $FF00,X
6254: 00           BRK  
6255: FF 00 FF     ISB  $FF00,X
6258: 00           BRK  
6259: FF 00 FF     ISB  $FF00,X
625C: 00           BRK  
625D: FF 00 FF     ISB  $FF00,X
6260: 00           BRK  
6261: FF 00 FF     ISB  $FF00,X
6264: 00           BRK  
6265: FF 00 FF     ISB  $FF00,X
6268: 00           BRK  
6269: FF 00 FF     ISB  $FF00,X
626C: 00           BRK  
626D: FF 00 FF     ISB  $FF00,X
6270: 58           CLI  
6271: 58           CLI  
6272: 02           JAM  
6273: 00           BRK  
6274: 00           BRK  
6275: 02           JAM  
6276: 00           BRK  
6277: 00           BRK  
6278: 02           JAM  
6279: 00           BRK  
627A: 00           BRK  
627B: 02           JAM  
627C: 00           BRK  
627D: 00           BRK  
627E: 02           JAM  
627F: 00           BRK  
6280: 00           BRK  
6281: 02           JAM  
6282: 00           BRK  
6283: 00           BRK  
6284: 02           JAM  
6285: 00           BRK  
6286: 00           BRK  
6287: 02           JAM  
6288: 00           BRK  
6289: 00           BRK  
628A: 02           JAM  
628B: 00           BRK  
628C: 00           BRK  
628D: 02           JAM  
628E: 00           BRK  
628F: 00           BRK  
6290: 02           JAM  
6291: 00           BRK  
6292: 00           BRK  
6293: 02           JAM  
6294: 00           BRK  
6295: 00           BRK  
6296: 02           JAM  
6297: 00           BRK  
6298: 00           BRK  
6299: 02           JAM  
629A: 00           BRK  
629B: 00           BRK  
629C: 02           JAM  
629D: 00           BRK  
629E: 00           BRK  
629F: 02           JAM  
62A0: 00           BRK  
62A1: 00           BRK  
62A2: 02           JAM  
62A3: 00           BRK  
62A4: 00           BRK  
62A5: 02           JAM  
62A6: 00           BRK  
62A7: 00           BRK  
62A8: 02           JAM  
62A9: BF 03 02     LAX  $0203,Y
62AC: AA           TAX  
62AD: 00           BRK  
62AE: 00           BRK  
62AF: 02           JAM  
62B0: 00           BRK  
62B1: 00           BRK  
62B2: 02           JAM  
62B3: 00           BRK  
62B4: 00           BRK  
62B5: 02           JAM  
62B6: 00           BRK  
62B7: 00           BRK  
62B8: 02           JAM  
62B9: 00           BRK  
62BA: 00           BRK  
62BB: 02           JAM  
62BC: 00           BRK  
62BD: 00           BRK  
62BE: 02           JAM  
62BF: 00           BRK  
62C0: 00           BRK  
62C1: 02           JAM  
62C2: 00           BRK  
62C3: 00           BRK  
62C4: 02           JAM  
62C5: 00           BRK  
62C6: 00           BRK  
62C7: 02           JAM  
62C8: 00           BRK  
62C9: 00           BRK  
62CA: 02           JAM  
62CB: 00           BRK  
62CC: 00           BRK  
62CD: 02           JAM  
62CE: 00           BRK  
62CF: 00           BRK  
62D0: 02           JAM  
62D1: 00           BRK  
62D2: 00           BRK  
62D3: 02           JAM  
62D4: 00           BRK  
62D5: 00           BRK  
62D6: 02           JAM  
62D7: 00           BRK  
62D8: 00           BRK  
62D9: 02           JAM  
62DA: 00           BRK  
62DB: 00           BRK  
62DC: 02           JAM  
62DD: 00           BRK  
62DE: 00           BRK  
62DF: 02           JAM  
62E0: 00           BRK  
62E1: 00           BRK  
62E2: 02           JAM  
62E3: 00           BRK  
62E4: 00           BRK  
62E5: 02           JAM  
62E6: 00           BRK  
62E7: 00           BRK  
62E8: 02           JAM  
62E9: 00           BRK  
62EA: 00           BRK  
62EB: 02           JAM  
62EC: BB 5A 30     LAS  $305A,Y
62EF: 5F EE 05     SRE  $05EE,X
62F2: A8           TAY  
62F3: 00           BRK  
62F4: FF 00 FF     ISB  $FF00,X
62F7: 00           BRK  
62F8: FF 00 FF     ISB  $FF00,X
62FB: A5 FF        LDA  $FF
62FD: 00           BRK  
62FE: FF 00 FF     ISB  $FF00,X
6301: 00           BRK  
6302: FF 00 FD     ISB  $FD00,X
6305: 00           BRK  
6306: F7 00        ISB  $00,X
6308: FF 00 FF     ISB  $FF00,X
630B: 00           BRK  
630C: FF 00 FF     ISB  $FF00,X
630F: 00           BRK  
6310: FF 00 FF     ISB  $FF00,X
6313: 00           BRK  
6314: FF 00 FF     ISB  $FF00,X
6317: 00           BRK  
6318: FF 00 FF     ISB  $FF00,X
631B: 00           BRK  
631C: FF 00 FF     ISB  $FF00,X
631F: 00           BRK  
6320: FF 00 FF     ISB  $FF00,X
6323: 00           BRK  
6324: FF 00 BB     ISB  $BB00,X
6327: D9 FF 58     CMP  $58FF,Y
632A: F7 00        ISB  $00,X
632C: FF 00 FF     ISB  $FF00,X
632F: 00           BRK  
6330: FF 00 FF     ISB  $FF00,X
6333: 00           BRK  
6334: FF 00 FF     ISB  $FF00,X
6337: 00           BRK  
6338: FF 00 FF     ISB  $FF00,X
633B: 00           BRK  
633C: FF 00 FF     ISB  $FF00,X
633F: 00           BRK  
6340: FF 00 FF     ISB  $FF00,X
6343: 00           BRK  
6344: FF 00 FF     ISB  $FF00,X
6347: 00           BRK  
6348: FF 00 FF     ISB  $FF00,X
634B: 00           BRK  
634C: FF 00 FF     ISB  $FF00,X
634F: 00           BRK  
6350: FF 00 FF     ISB  $FF00,X
6353: 00           BRK  
6354: FF 00 FF     ISB  $FF00,X
6357: 00           BRK  
6358: FF 00 FF     ISB  $FF00,X
635B: 00           BRK  
635C: FF 00 FF     ISB  $FF00,X
635F: 00           BRK  
6360: FF 00 FF     ISB  $FF00,X
6363: 00           BRK  
6364: FF 00 FF     ISB  $FF00,X
6367: 58           CLI  
6368: 58           CLI  
6369: 02           JAM  
636A: 00           BRK  
636B: 00           BRK  
636C: 02           JAM  
636D: 00           BRK  
636E: 00           BRK  
636F: 02           JAM  
6370: 00           BRK  
6371: 00           BRK  
6372: 02           JAM  
6373: 00           BRK  
6374: 00           BRK  
6375: 02           JAM  
6376: 00           BRK  
6377: 00           BRK  
6378: 02           JAM  
6379: 00           BRK  
637A: 00           BRK  
637B: 02           JAM  
637C: 00           BRK  
637D: 00           BRK  
637E: 02           JAM  
637F: 00           BRK  
6380: 00           BRK  
6381: 02           JAM  
6382: 00           BRK  
6383: 00           BRK  
6384: 02           JAM  
6385: 00           BRK  
6386: 00           BRK  
6387: 02           JAM  
6388: 00           BRK  
6389: 00           BRK  
638A: 02           JAM  
638B: 00           BRK  
638C: 00           BRK  
638D: 02           JAM  
638E: 00           BRK  
638F: 00           BRK  
6390: 02           JAM  
6391: 00           BRK  
6392: 00           BRK  
6393: 02           JAM  
6394: 00           BRK  
6395: 00           BRK  
6396: 02           JAM  
6397: 00           BRK  
6398: 00           BRK  
6399: 02           JAM  
639A: 00           BRK  
639B: 00           BRK  
639C: 02           JAM  
639D: 00           BRK  
639E: 00           BRK  
639F: 02           JAM  
63A0: BF 03 02     LAX  $0203,Y
63A3: AA           TAX  
63A4: 00           BRK  
63A5: 00           BRK  
63A6: 02           JAM  
63A7: 00           BRK  
63A8: 00           BRK  
63A9: 02           JAM  
63AA: 00           BRK  
63AB: 00           BRK  
63AC: 02           JAM  
63AD: 00           BRK  
63AE: 00           BRK  
63AF: 02           JAM  
63B0: 00           BRK  
63B1: 00           BRK  
63B2: 02           JAM  
63B3: 00           BRK  
63B4: 00           BRK  
63B5: 02           JAM  
63B6: 00           BRK  
63B7: 00           BRK  
63B8: 02           JAM  
63B9: 00           BRK  
63BA: 00           BRK  
63BB: 02           JAM  
63BC: 00           BRK  
63BD: 00           BRK  
63BE: 02           JAM  
63BF: 00           BRK  
63C0: 00           BRK  
63C1: 02           JAM  
63C2: 00           BRK  
63C3: 00           BRK  
63C4: 02           JAM  
63C5: 00           BRK  
63C6: 00           BRK  
63C7: 02           JAM  
63C8: 00           BRK  
63C9: 00           BRK  
63CA: 02           JAM  
63CB: 00           BRK  
63CC: 00           BRK  
63CD: 02           JAM  
63CE: 00           BRK  
63CF: 00           BRK  
63D0: 02           JAM  
63D1: 00           BRK  
63D2: 00           BRK  
63D3: 02           JAM  
63D4: 00           BRK  
63D5: 00           BRK  
63D6: 02           JAM  
63D7: 00           BRK  
63D8: 00           BRK  
63D9: 02           JAM  
63DA: 00           BRK  
63DB: 00           BRK  
63DC: 02           JAM  
63DD: 00           BRK  
63DE: 00           BRK  
63DF: 02           JAM  
63E0: 00           BRK  
63E1: 00           BRK  
63E2: 02           JAM  
63E3: BB 5A 30     LAS  $305A,Y
63E6: 5F EE 05     SRE  $05EE,X
63E9: A8           TAY  
63EA: 00           BRK  
63EB: FF 00 FF     ISB  $FF00,X
63EE: 00           BRK  
63EF: FF 00 FF     ISB  $FF00,X
63F2: A5 FF        LDA  $FF
63F4: 00           BRK  
63F5: FF 00 FF     ISB  $FF00,X
63F8: 00           BRK  
63F9: FF 00 FD     ISB  $FD00,X
63FC: 00           BRK  
63FD: F7 00        ISB  $00,X
63FF: FF 00 FF     ISB  $FF00,X
6402: 00           BRK  
6403: FF 00 FF     ISB  $FF00,X
6406: 00           BRK  
6407: FF 00 FF     ISB  $FF00,X
640A: 00           BRK  
640B: FF 00 FF     ISB  $FF00,X
640E: 00           BRK  
640F: FF 00 FF     ISB  $FF00,X
6412: 00           BRK  
6413: FF 00 FF     ISB  $FF00,X
6416: 00           BRK  
6417: FF 00 FF     ISB  $FF00,X
641A: 00           BRK  
641B: FF 00 BB     ISB  $BB00,X
641E: D9 FF 58     CMP  $58FF,Y
6421: F7 00        ISB  $00,X
6423: FF 00 FF     ISB  $FF00,X
6426: 00           BRK  
6427: FF 00 FF     ISB  $FF00,X
642A: 00           BRK  
642B: FF 00 FF     ISB  $FF00,X
642E: 00           BRK  
642F: FF 00 FF     ISB  $FF00,X
6432: 00           BRK  
6433: FF 00 FF     ISB  $FF00,X
6436: 00           BRK  
6437: FF 00 FF     ISB  $FF00,X
643A: 00           BRK  
643B: FF 00 FF     ISB  $FF00,X
643E: 00           BRK  
643F: FF 00 FF     ISB  $FF00,X
6442: 00           BRK  
6443: FF 00 FF     ISB  $FF00,X
6446: 00           BRK  
6447: FF 00 FF     ISB  $FF00,X
644A: 00           BRK  
644B: FF 00 FF     ISB  $FF00,X
644E: 00           BRK  
644F: FF 00 FF     ISB  $FF00,X
6452: 00           BRK  
6453: FF 00 FF     ISB  $FF00,X
6456: 00           BRK  
6457: FF 00 FF     ISB  $FF00,X
645A: 00           BRK  
645B: FF 00 FF     ISB  $FF00,X
645E: CF 05 58     DCP  $5805
6461: A7 58        LAX  $58
6463: A7 58        LAX  $58
6465: A7 58        LAX  $58
6467: A7 58        LAX  $58
6469: A7 58        LAX  $58
646B: A7 58        LAX  $58
646D: A7 58        LAX  $58
646F: FF 58 A7     ISB  $A758,X
6472: 58           CLI  
6473: A7 58        LAX  $58
6475: A7 58        LAX  $58
6477: A7 58        LAX  $58
6479: A7 58        LAX  $58
647B: FF 58 A7     ISB  $A758,X
647E: 58           CLI  
647F: A7 58        LAX  $58
6481: A7 58        LAX  $58
6483: A7 58        LAX  $58
6485: A7 58        LAX  $58
6487: A7 58        LAX  $58
6489: A7 58        LAX  $58
648B: A7 58        LAX  $58
648D: A7 58        LAX  $58
648F: A7 58        LAX  $58
6491: A7 58        LAX  $58
6493: A7 58        LAX  $58
6495: A7 58        LAX  $58
6497: A7 58        LAX  $58
6499: A7 FF        LAX  $FF
649B: FF 50 A7     ISB  $A750,X
649E: 58           CLI  
649F: 6C 58 A7     JMP  ($A758)
64A2: 58           CLI  
64A3: A7 58        LAX  $58
64A5: A7 58        LAX  $58
64A7: A7 58        LAX  $58
64A9: A7 58        LAX  $58
64AB: A7 58        LAX  $58
64AD: A7 58        LAX  $58
64AF: A7 58        LAX  $58
64B1: A7 58        LAX  $58
64B3: A7 58        LAX  $58
64B5: A7 58        LAX  $58
64B7: A7 58        LAX  $58
64B9: A7 58        LAX  $58
64BB: A7 58        LAX  $58
64BD: A7 58        LAX  $58
64BF: A7 58        LAX  $58
64C1: A7 58        LAX  $58
64C3: A7 58        LAX  $58
64C5: A7 58        LAX  $58
64C7: A7 58        LAX  $58
64C9: A7 58        LAX  $58
64CB: A7 58        LAX  $58
64CD: A7 58        LAX  $58
64CF: A7 58        LAX  $58
64D1: A7 58        LAX  $58
64D3: A7 58        LAX  $58
64D5: A7 58        LAX  $58
64D7: A7 58        LAX  $58
64D9: A7 58        LAX  $58
64DB: FF 50 A7     ISB  $A750,X
64DE: 58           CLI  
64DF: A7 10        LAX  $10
64E1: FF 00 FF     ISB  $FF00,X
64E4: 00           BRK  
64E5: FF 00 FF     ISB  $FF00,X
64E8: 00           BRK  
64E9: FF 00 FF     ISB  $FF00,X
64EC: 00           BRK  
64ED: FF 00 FF     ISB  $FF00,X
64F0: A5 FF        LDA  $FF
64F2: 00           BRK  
64F3: FF 00 FF     ISB  $FF00,X
64F6: 00           BRK  
64F7: FF 00 FD     ISB  $FD00,X
64FA: 00           BRK  
64FB: FF 00 FF     ISB  $FF00,X
64FE: 00           BRK  
64FF: FF 00 FF     ISB  $FF00,X
6502: 00           BRK  
6503: FF 00 FF     ISB  $FF00,X
6506: 00           BRK  
6507: FF 00 FF     ISB  $FF00,X
650A: 00           BRK  
650B: FF 00 FF     ISB  $FF00,X
650E: 00           BRK  
650F: FF 00 FF     ISB  $FF00,X
6512: 00           BRK  
6513: FF 00 FF     ISB  $FF00,X
6516: 00           BRK  
6517: FF 00 FF     ISB  $FF00,X
651A: 00           BRK  
651B: FB D9 FF     ISB  $FFD9,Y
651E: 58           CLI  
651F: FF 00 FF     ISB  $FF00,X
6522: 00           BRK  
6523: FF 00 FF     ISB  $FF00,X
6526: 00           BRK  
6527: FF 00 FF     ISB  $FF00,X
652A: 00           BRK  
652B: FF 00 FF     ISB  $FF00,X
652E: 00           BRK  
652F: FF 00 FF     ISB  $FF00,X
6532: 00           BRK  
6533: FF 00 FF     ISB  $FF00,X
6536: 00           BRK  
6537: FF 00 FF     ISB  $FF00,X
653A: 00           BRK  
653B: FF 00 FF     ISB  $FF00,X
653E: 00           BRK  
653F: FF 00 FF     ISB  $FF00,X
6542: 00           BRK  
6543: FF 00 FF     ISB  $FF00,X
6546: 00           BRK  
6547: FF 00 FF     ISB  $FF00,X
654A: 00           BRK  
654B: FF 00 FF     ISB  $FF00,X
654E: 00           BRK  
654F: FF 00 FF     ISB  $FF00,X
6552: 00           BRK  
6553: FF 00 FF     ISB  $FF00,X
6556: 00           BRK  
6557: FF 00 FF     ISB  $FF00,X
655A: 00           BRK  
655B: FF 58 78     ISB  $7858,X
655E: CF 03 58     DCP  $5803
6561: A7 58        LAX  $58
6563: A7 58        LAX  $58
6565: A7 58        LAX  $58
6567: A7 58        LAX  $58
6569: A7 58        LAX  $58
656B: A7 58        LAX  $58
656D: A7 58        LAX  $58
656F: FF 58 A7     ISB  $A758,X
6572: 58           CLI  
6573: A7 58        LAX  $58
6575: A7 58        LAX  $58
6577: A7 58        LAX  $58
6579: A7 58        LAX  $58
657B: FF 58 A7     ISB  $A758,X
657E: 58           CLI  
657F: A7 58        LAX  $58
6581: A7 58        LAX  $58
6583: A7 58        LAX  $58
6585: A7 58        LAX  $58
6587: A7 58        LAX  $58
6589: A7 58        LAX  $58
658B: A7 58        LAX  $58
658D: A7 58        LAX  $58
658F: A7 58        LAX  $58
6591: A7 58        LAX  $58
6593: A7 58        LAX  $58
6595: A7 58        LAX  $58
6597: A7 58        LAX  $58
6599: A7 FF        LAX  $FF
659B: FF 58 A7     ISB  $A758,X
659E: 58           CLI  
659F: 6C 58 A7     JMP  ($A758)
65A2: 58           CLI  
65A3: A7 58        LAX  $58
65A5: A7 58        LAX  $58
65A7: A7 58        LAX  $58
65A9: A7 58        LAX  $58
65AB: A7 58        LAX  $58
65AD: A7 58        LAX  $58
65AF: A7 58        LAX  $58
65B1: A7 58        LAX  $58
65B3: A7 58        LAX  $58
65B5: A7 58        LAX  $58
65B7: A7 58        LAX  $58
65B9: A7 58        LAX  $58
65BB: A7 58        LAX  $58
65BD: A7 58        LAX  $58
65BF: A7 58        LAX  $58
65C1: A7 58        LAX  $58
65C3: A7 58        LAX  $58
65C5: A7 58        LAX  $58
65C7: A7 58        LAX  $58
65C9: A7 58        LAX  $58
65CB: A7 58        LAX  $58
65CD: A7 58        LAX  $58
65CF: A7 58        LAX  $58
65D1: A7 58        LAX  $58
65D3: A7 58        LAX  $58
65D5: A7 58        LAX  $58
65D7: A7 58        LAX  $58
65D9: A7 58        LAX  $58
65DB: FF 58 A7     ISB  $A758,X
65DE: 58           CLI  
65DF: A7 00        LAX  $00
65E1: FF 00 FF     ISB  $FF00,X
65E4: 00           BRK  
65E5: FF 00 FF     ISB  $FF00,X
65E8: 00           BRK  
65E9: FF 00 FF     ISB  $FF00,X
65EC: 00           BRK  
65ED: FF 00 FF     ISB  $FF00,X
65F0: A5 FF        LDA  $FF
65F2: 00           BRK  
65F3: FF 00 FF     ISB  $FF00,X
65F6: 00           BRK  
65F7: FF 00 FD     ISB  $FD00,X
65FA: 00           BRK  
65FB: FF 00 FF     ISB  $FF00,X
65FE: 00           BRK  
65FF: FF 00 FF     ISB  $FF00,X
6602: 00           BRK  
6603: FF 00 FF     ISB  $FF00,X
6606: 00           BRK  
6607: FF 00 FF     ISB  $FF00,X
660A: 00           BRK  
660B: FF 00 FF     ISB  $FF00,X
660E: 00           BRK  
660F: FF 00 FF     ISB  $FF00,X
6612: 00           BRK  
6613: FF 00 FF     ISB  $FF00,X
6616: 00           BRK  
6617: FF 00 FF     ISB  $FF00,X
661A: 00           BRK  
661B: BB D9 FF     LAS  $FFD9,Y
661E: 58           CLI  
661F: F7 00        ISB  $00,X
6621: FF 00 FF     ISB  $FF00,X
6624: 00           BRK  
6625: FF 00 FF     ISB  $FF00,X
6628: 00           BRK  
6629: FF 00 FF     ISB  $FF00,X
662C: 00           BRK  
662D: FF 00 FF     ISB  $FF00,X
6630: 00           BRK  
6631: FF 00 FF     ISB  $FF00,X
6634: 00           BRK  
6635: FF 00 FF     ISB  $FF00,X
6638: 00           BRK  
6639: FF 00 FF     ISB  $FF00,X
663C: 00           BRK  
663D: FF 00 FF     ISB  $FF00,X
6640: 00           BRK  
6641: FF 00 FF     ISB  $FF00,X
6644: 00           BRK  
6645: FF 00 FF     ISB  $FF00,X
6648: 00           BRK  
6649: FF 00 FF     ISB  $FF00,X
664C: 00           BRK  
664D: FF 00 FF     ISB  $FF00,X
6650: 00           BRK  
6651: FF 00 FF     ISB  $FF00,X
6654: 00           BRK  
6655: FF 00 FF     ISB  $FF00,X
6658: 00           BRK  
6659: FF 00 EF     ISB  $EF00,X
665C: 58           CLI  
665D: 78           SEI  
665E: CF 03 58     DCP  $5803
6661: A7 58        LAX  $58
6663: A7 58        LAX  $58
6665: A7 58        LAX  $58
6667: A7 58        LAX  $58
6669: A7 58        LAX  $58
666B: A7 58        LAX  $58
666D: A7 58        LAX  $58
666F: FF 58 A7     ISB  $A758,X
6672: 58           CLI  
6673: A7 58        LAX  $58
6675: A7 58        LAX  $58
6677: A7 58        LAX  $58
6679: A7 58        LAX  $58
667B: FF 58 A7     ISB  $A758,X
667E: 58           CLI  
667F: A7 58        LAX  $58
6681: A7 58        LAX  $58
6683: A7 58        LAX  $58
6685: A7 58        LAX  $58
6687: A7 58        LAX  $58
6689: A7 58        LAX  $58
668B: A7 58        LAX  $58
668D: A7 58        LAX  $58
668F: A7 58        LAX  $58
6691: A7 58        LAX  $58
6693: A7 58        LAX  $58
6695: A7 58        LAX  $58
6697: A7 58        LAX  $58
6699: A7 59        LAX  $59
669B: FF 58 A7     ISB  $A758,X
669E: 58           CLI  
669F: 6C 58 A7     JMP  ($A758)
66A2: 58           CLI  
66A3: A7 58        LAX  $58
66A5: A7 58        LAX  $58
66A7: A7 58        LAX  $58
66A9: A7 58        LAX  $58
66AB: A7 58        LAX  $58
66AD: A7 58        LAX  $58
66AF: A7 58        LAX  $58
66B1: A7 58        LAX  $58
66B3: A7 58        LAX  $58
66B5: A7 58        LAX  $58
66B7: A7 58        LAX  $58
66B9: A7 58        LAX  $58
66BB: A7 58        LAX  $58
66BD: A7 58        LAX  $58
66BF: A7 58        LAX  $58
66C1: A7 58        LAX  $58
66C3: A7 58        LAX  $58
66C5: A7 58        LAX  $58
66C7: A7 58        LAX  $58
66C9: A7 58        LAX  $58
66CB: A7 58        LAX  $58
66CD: A7 58        LAX  $58
66CF: A7 58        LAX  $58
66D1: A7 58        LAX  $58
66D3: A7 58        LAX  $58
66D5: A7 58        LAX  $58
66D7: A7 58        LAX  $58
66D9: A7 58        LAX  $58
66DB: FF 58 A7     ISB  $A758,X
66DE: 58           CLI  
66DF: A7 10        LAX  $10
66E1: FF 00 FF     ISB  $FF00,X
66E4: 00           BRK  
66E5: FF 00 FF     ISB  $FF00,X
66E8: 00           BRK  
66E9: FF 00 FF     ISB  $FF00,X
66EC: 00           BRK  
66ED: FF 00 FF     ISB  $FF00,X
66F0: A5 FF        LDA  $FF
66F2: 00           BRK  
66F3: FF 00 FF     ISB  $FF00,X
66F6: 00           BRK  
66F7: FF 00 FD     ISB  $FD00,X
66FA: 00           BRK  
66FB: FF 00 FF     ISB  $FF00,X
66FE: 00           BRK  
66FF: FF 00 FF     ISB  $FF00,X
6702: 00           BRK  
6703: FF 00 FF     ISB  $FF00,X
6706: 00           BRK  
6707: FF 00 FF     ISB  $FF00,X
670A: 00           BRK  
670B: FF 00 FF     ISB  $FF00,X
670E: 00           BRK  
670F: FF 00 FF     ISB  $FF00,X
6712: 00           BRK  
6713: FF 00 FF     ISB  $FF00,X
6716: 00           BRK  
6717: FF 00 FF     ISB  $FF00,X
671A: 00           BRK  
671B: B9 D9 FF     LDA  $FFD9,Y
671E: 58           CLI  
671F: FF 00 FF     ISB  $FF00,X
6722: 00           BRK  
6723: FF 00 FF     ISB  $FF00,X
6726: 00           BRK  
6727: FF 00 FF     ISB  $FF00,X
672A: 00           BRK  
672B: FF 00 FF     ISB  $FF00,X
672E: 00           BRK  
672F: FF 00 FF     ISB  $FF00,X
6732: 00           BRK  
6733: FF 00 FF     ISB  $FF00,X
6736: 00           BRK  
6737: FF 00 FF     ISB  $FF00,X
673A: 00           BRK  
673B: FF 00 FF     ISB  $FF00,X
673E: 00           BRK  
673F: FF 00 FF     ISB  $FF00,X
6742: 00           BRK  
6743: FF 00 FF     ISB  $FF00,X
6746: 00           BRK  
6747: FF 00 FF     ISB  $FF00,X
674A: 00           BRK  
674B: FF 00 FF     ISB  $FF00,X
674E: 00           BRK  
674F: FF 00 FF     ISB  $FF00,X
6752: 00           BRK  
6753: FF 00 FF     ISB  $FF00,X
6756: 00           BRK  
6757: FF 00 FF     ISB  $FF00,X
675A: 00           BRK  
675B: FF CF 04     ISB  $04CF,X
675E: 58           CLI  
675F: BF 00 BF     LAX  $BF00,Y
6762: 00           BRK  
6763: BF 28 A9     LAX  $A928,Y
6766: 00           BRK  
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
67B0: BF 00 BF     LAX  $BF00,Y
67B3: 00           BRK  
67B4: BF 00 BF     LAX  $BF00,Y
67B7: 00           BRK  
67B8: BF 00 BF     LAX  $BF00,Y
67BB: 00           BRK  
67BC: BF 00 BF     LAX  $BF00,Y
67BF: 00           BRK  
67C0: BF 00 BF     LAX  $BF00,Y
67C3: 00           BRK  
67C4: BF 00 BF     LAX  $BF00,Y
67C7: 00           BRK  
67C8: BF 00 BF     LAX  $BF00,Y
67CB: 00           BRK  
67CC: BF 00 BF     LAX  $BF00,Y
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
692B: 0A           ASL  A
692C: 0A           ASL  A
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
6A46: 0A           ASL  A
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
6A81: 0A           ASL  A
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
6ABB: 0A           ASL  A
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
6B48: 0A           ASL  A
6B49: 85 66        STA  $66
6B4B: A5 4D        LDA  $4D
6B4D: CF 03 0A     DCP  $0A03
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
6B7C: 0A           ASL  A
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
6BE1: 0A           ASL  A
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
6CD1: 0A           ASL  A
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
6D5D: 0A           ASL  A
6D5E: A8           TAY  
6D5F: 8A           TXA  
6D60: 0A           ASL  A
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
6D7C: 0A           ASL  A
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
6D9F: CF 03 C8     DCP  $C803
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
6F2E: CF 03 C8     DCP  $C803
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
75E5: F6 2C        DEC  $2C,X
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
7625: CF 03 4A     DCP  $4A03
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
7736: 0A           ASL  A
7737: AA           TAX  
7738: B9 E0 37     LDA  $37E0,Y
773B: 9D 01 D0     STA  $D001,X
773E: B9 D0 37     LDA  $37D0,Y
7741: 9D 00 D0     STA  $D000,X
7744: 8A           TXA  
7745: 4A           LSR  A
7746: AA           TAX  
7747: C8           INY  
7748: C8           INY  
7749: E8           INX  
774A: E0 08        CPX  #$08
774C: D0 DB        BNE  $7729
774E: 60           RTS  
774F: B5 2A        LDA  $2A,X
7751: 4A           LSR  A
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
776C: 4A           LSR  A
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
7783: 0A           ASL  A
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
77CC: BF 1A F0     LAX  $F01A,Y
77CF: 03 4C        SLO  ($4C,X)
77D1: C8           INY  
77D2: 8F A4 81     SAX  $81A4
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
7831: F6 34        DEC  $34,X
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
7850: 4A           LSR  A
7851: 69 10        ADC  #$10
7853: 85 81        STA  $81
7855: B5 1C        LDA  $1C,X
7857: 38           SEC  
7858: E9 2A        SBC  #$2A
785A: 4A           LSR  A
785B: 4A           LSR  A
785C: 85 80        STA  $80
785E: 4A           LSR  A
785F: 4A           LSR  A
7860: 65 81        ADC  $81
7862: 85 81        STA  $81
7864: B9 1C 00     LDA  $001C,Y
7867: 38           SEC  
7868: E9 2A        SBC  #$2A
786A: 4A           LSR  A
786B: 4A           LSR  A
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
7881: 0A           ASL  A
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
7897: CF 03 4A     DCP  $4A03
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
7A13: 0A           ASL  A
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
7AD7: CF 03 4A     DCP  $4A03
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
7CF5: CF 05 4A     DCP  $4A05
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
7D1E: F6 1C        DEC  $1C,X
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
7D84: F6 24        DEC  $24,X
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
8170: 0A           ASL  A
8171: 85 74        STA  $74
8173: A4 4D        LDY  $4D
8175: 88           DEY  
8176: 98           TYA  
8177: CF 03 0A     DCP  $0A03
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
832C: CF 03 4A     DCP  $4A03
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
8485: CF 04 4A     DCP  $4A04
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
84BA: 6A           ROR  A
84BB: 38           SEC  
84BC: E9 2C        SBC  #$2C
84BE: C9 B0        CMP  #$B0
84C0: B0 24        BCS  $84E6
84C2: 85 80        STA  $80
84C4: 4A           LSR  A
84C5: 4A           LSR  A
84C6: 85 81        STA  $81
84C8: 4A           LSR  A
84C9: 4A           LSR  A
84CA: 18           CLC  
84CB: 65 80        ADC  $80
84CD: 65 81        ADC  $81
84CF: 4A           LSR  A
84D0: 85 48        STA  $48
84D2: A5 2A        LDA  $2A
84D4: 4A           LSR  A
84D5: 85 47        STA  $47
84D7: A9 F0        LDA  #$F0
84D9: 38           SEC  
84DA: ED D0 37     SBC  $37D0
84DD: CF 03 4A     DCP  $4A03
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
881B: F6 34        DEC  $34,X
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
89A4: BF 1A 85     LAX  $851A,Y
89A7: 82 BD        NOP  #$BD
89A9: C7 1A        DCP  $1A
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
89C8: BF 1A 85     LAX  $851A,Y
89CB: 81 A6        STA  ($A6,X)
89CD: 80 BD        NOP  #$BD
89CF: B4 37        LDY  $37,X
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
8A31: F6 34        DEC  $34,X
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
8AA1: 0A           ASL  A
8AA2: 85 2A        STA  $2A
8AA4: A5 2A        LDA  $2A
8AA6: CF 04 4A     DCP  $4A04
8AA9: 85 80        STA  $80
8AAB: CF 04 0A     DCP  $0A04
8AAE: 85 81        STA  $81
8AB0: A5 2A        LDA  $2A
8AB2: 38           SEC  
8AB3: E5 81        SBC  $81
8AB5: 4A           LSR  A
8AB6: 4A           LSR  A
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
8D53: CF 03 4A     DCP  $4A03
8D56: 18           CLC  
8D57: 65 1C        ADC  $1C
8D59: 85 71        STA  $71
8D5B: A5 70        LDA  $70
8D5D: 38           SEC  
8D5E: E5 71        SBC  $71
8D60: 85 72        STA  $72
8D62: 4A           LSR  A
8D63: 4A           LSR  A
8D64: 85 73        STA  $73
8D66: A5 42        LDA  $42
8D68: 38           SEC  
8D69: E5 73        SBC  $73
8D6B: 85 48        STA  $48
8D6D: B0 03        BCS  $8D72
8D6F: 4C E6 A5     JMP  $A5E6
8D72: A5 73        LDA  $73
8D74: 0A           ASL  A
8D75: 0A           ASL  A
8D76: 85 73        STA  $73
8D78: A5 72        LDA  $72
8D7A: 38           SEC  
8D7B: E5 73        SBC  $73
8D7D: CF 04 0A     DCP  $0A04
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
8DA0: CF 04 0A     DCP  $0A04
8DA3: 85 58        STA  $58
8DA5: 06 58        ASL  $58
8DA7: 26 59        ROL  $59
8DA9: A5 41        LDA  $41
8DAB: 18           CLC  
8DAC: 69 32        ADC  #$32
8DAE: 4A           LSR  A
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
936D: 0A           ASL  A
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
9383: 0A           ASL  A
9384: 0A           ASL  A
9385: 85 80        STA  $80
9387: 0A           ASL  A
9388: 65 80        ADC  $80
938A: 85 80        STA  $80
938C: A5 6C        LDA  $6C
938E: 0A           ASL  A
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
9487: 0A           ASL  A
9488: 0A           ASL  A
9489: 85 51        STA  $51
948B: 60           RTS  
948C: A5 51        LDA  $51
948E: 4A           LSR  A
948F: 85 51        STA  $51
9491: 4A           LSR  A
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
94E9: 4A           LSR  A
94EA: 66 5B        ROR  $5B
94EC: A9 00        LDA  #$00
94EE: 85 5A        STA  $5A
94F0: 60           RTS  
94F1: 38           SEC  
94F2: E9 0E        SBC  #$0E
94F4: 4A           LSR  A
94F5: 4A           LSR  A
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
9575: CF 03 4A     DCP  $4A03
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
9599: 0A           ASL  A
959A: 08           PHP  
959B: 18           CLC  
959C: A5 53        LDA  $53
959E: 65 50        ADC  $50
95A0: 85 53        STA  $53
95A2: CF 05 4A     DCP  $4A05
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
9649: 6A           ROR  A
964A: AD D0 37     LDA  $37D0
964D: 6A           ROR  A
964E: 85 80        STA  $80
9650: AD D8 37     LDA  $37D8
9653: 4A           LSR  A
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
96AF: 0A           ASL  A
96B0: 08           PHP  
96B1: 18           CLC  
96B2: A5 54        LDA  $54
96B4: 65 51        ADC  $51
96B6: 85 54        STA  $54
96B8: CF 04 4A     DCP  $4A04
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
973F: CF 03 4A     DCP  $4A03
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
9891: 6A           ROR  A
9892: AD D0 37     LDA  $37D0
9895: 6A           ROR  A
9896: 85 80        STA  $80
9898: AD D8 37     LDA  $37D8
989B: 4A           LSR  A
989C: C5 80        CMP  $80
989E: 90 04        BCC  $98A4
98A0: A9 90        LDA  #$90
98A2: 85 57        STA  $57
98A4: 60           RTS  
98A5: A5 D0        LDA  $D0
98A7: 4A           LSR  A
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
98EF: 4A           LSR  A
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
9C53: 07 00        SLO  $00
9C55: 13 14        SLO  ($14),Y
9C57: 01 12        ORA  ($12,X)
9C59: 14 FF        NOP  $FF,X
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
9C97: 4A           LSR  A
9C98: 08           PHP  
9C99: AA           TAX  
9C9A: BD 37 0C     LDA  $0C37,X
9C9D: 28           PLP  
9C9E: B0 04        BCS  $9CA4
9CA0: CF 04 4A     DCP  $4A04
9CA3: 29 0F        AND  #$0F
9CA5: 48           PHA  
9CA6: 29 03        AND  #$03
9CA8: 0A           ASL  A
9CA9: 85 88        STA  $88
9CAB: 68           PLA  
9CAC: 4A           LSR  A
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
9CC3: 4A           LSR  A
9CC4: AA           TAX  
9CC5: A9 01        LDA  #$01
9CC7: 95 F4        STA  $F4,X
9CC9: 8A           TXA  
9CCA: 0A           ASL  A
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
9D7E: 0A           ASL  A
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
9DF3: 0A           ASL  A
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
9EA6: 0A           ASL  A
9EA7: 0A           ASL  A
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
9F69: 0A           ASL  A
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
A084: 0A           ASL  A
A085: 0A           ASL  A
A086: AA           TAX  
A087: 20 C8 B8     JSR  $B8C8
A08A: A5 37        LDA  $37
A08C: 0A           ASL  A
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
A0FA: 0A           ASL  A
A0FB: 0A           ASL  A
A0FC: 85 72        STA  $72
A0FE: 0A           ASL  A
A0FF: 65 72        ADC  $72
A101: 85 72        STA  $72
A103: A5 6C        LDA  $6C
A105: 0A           ASL  A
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
A1CA: 0A           ASL  A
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
A872: 6A           ROR  A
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
A890: 6A           ROR  A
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
A8AA: 4A           LSR  A
A8AB: 85 81        STA  $81
A8AD: 4A           LSR  A
A8AE: 18           CLC  
A8AF: 65 81        ADC  $81
A8B1: 85 81        STA  $81
A8B3: 4A           LSR  A
A8B4: 4A           LSR  A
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
A8C7: 6A           ROR  A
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
A997: BF 78 8D     LAX  $8D78,Y
A99A: C0 78        CPY  #$78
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
A9BF: BF D8 C8     LAX  $C8D8,Y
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
AA89: 4A           LSR  A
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
ABC0: CF 03 4A     DCP  $4A03
ABC3: 85 80        STA  $80
ABC5: 4A           LSR  A
ABC6: 18           CLC  
ABC7: 65 80        ADC  $80
ABC9: 85 51        STA  $51
ABCB: A5 3E        LDA  $3E
ABCD: 4A           LSR  A
ABCE: 18           CLC  
ABCF: 69 19        ADC  #$19
ABD1: CF 04 4A     DCP  $4A04
ABD4: 85 80        STA  $80
ABD6: 4A           LSR  A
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
AC59: A7 58        LAX  $58
AC5B: A7 58        LAX  $58
AC5D: A7 58        LAX  $58
AC5F: A7 58        LAX  $58
AC61: FF 58 A7     ISB  $A758,X
AC64: 58           CLI  
AC65: A7 00        LAX  $00
AC67: FF 00 FF     ISB  $FF00,X
AC6A: 00           BRK  
AC6B: FF 00 FF     ISB  $FF00,X
AC6E: 00           BRK  
AC6F: FF 00 FF     ISB  $FF00,X
AC72: 00           BRK  
AC73: FF 00 F7     ISB  $F700,X
AC76: A5 FF        LDA  $FF
AC78: 00           BRK  
AC79: FF 00 FF     ISB  $FF00,X
AC7C: 00           BRK  
AC7D: FF 00 FD     ISB  $FD00,X
AC80: 00           BRK  
AC81: F7 00        ISB  $00,X
AC83: FF 00 FF     ISB  $FF00,X
AC86: 00           BRK  
AC87: FF 00 FF     ISB  $FF00,X
AC8A: 00           BRK  
AC8B: FF 00 FF     ISB  $FF00,X
AC8E: 00           BRK  
AC8F: FF 00 FF     ISB  $FF00,X
AC92: 00           BRK  
AC93: FF 00 FF     ISB  $FF00,X
AC96: 00           BRK  
AC97: FF 00 FF     ISB  $FF00,X
AC9A: 00           BRK  
AC9B: FF 00 FF     ISB  $FF00,X
AC9E: 00           BRK  
AC9F: FF 00 BB     ISB  $BB00,X
ACA2: D9 FF 58     CMP  $58FF,Y
ACA5: B7 00        LAX  $00,Y
ACA7: FF 00 FF     ISB  $FF00,X
ACAA: 00           BRK  
ACAB: FF 00 FF     ISB  $FF00,X
ACAE: 00           BRK  
ACAF: FF 00 FF     ISB  $FF00,X
ACB2: 00           BRK  
ACB3: FF 00 FF     ISB  $FF00,X
ACB6: 00           BRK  
ACB7: FF 00 FF     ISB  $FF00,X
ACBA: 00           BRK  
ACBB: FF 00 FF     ISB  $FF00,X
ACBE: 00           BRK  
ACBF: FF 00 FF     ISB  $FF00,X
ACC2: 00           BRK  
ACC3: FF 00 FF     ISB  $FF00,X
ACC6: 00           BRK  
ACC7: FF 00 FF     ISB  $FF00,X
ACCA: 00           BRK  
ACCB: FF 00 FF     ISB  $FF00,X
ACCE: 00           BRK  
ACCF: FF 00 FF     ISB  $FF00,X
ACD2: 00           BRK  
ACD3: FF 00 FF     ISB  $FF00,X
ACD6: 00           BRK  
ACD7: FF 00 FF     ISB  $FF00,X
ACDA: 00           BRK  
ACDB: FF 00 FF     ISB  $FF00,X
ACDE: 00           BRK  
ACDF: FF 00 FF     ISB  $FF00,X
ACE2: CF 05 58     DCP  $5805
ACE5: A7 58        LAX  $58
ACE7: A7 58        LAX  $58
ACE9: A7 58        LAX  $58
ACEB: A7 58        LAX  $58
ACED: A7 58        LAX  $58
ACEF: A7 58        LAX  $58
ACF1: A7 58        LAX  $58
ACF3: FF 58 A7     ISB  $A758,X
ACF6: 58           CLI  
ACF7: A7 58        LAX  $58
ACF9: A7 58        LAX  $58
ACFB: A7 58        LAX  $58
ACFD: A7 58        LAX  $58
ACFF: FF 58 A7     ISB  $A758,X
AD02: 58           CLI  
AD03: A7 58        LAX  $58
AD05: A7 58        LAX  $58
AD07: A7 58        LAX  $58
AD09: A7 58        LAX  $58
AD0B: A7 58        LAX  $58
AD0D: A7 58        LAX  $58
AD0F: A7 58        LAX  $58
AD11: A7 58        LAX  $58
AD13: A7 58        LAX  $58
AD15: A7 58        LAX  $58
AD17: A7 58        LAX  $58
AD19: A7 58        LAX  $58
AD1B: A7 58        LAX  $58
AD1D: A7 DB        LAX  $DB
AD1F: FF 58 A7     ISB  $A758,X
AD22: 58           CLI  
AD23: 6C 58 A7     JMP  ($A758)
AD26: 58           CLI  
AD27: A7 58        LAX  $58
AD29: A7 58        LAX  $58
AD2B: A7 58        LAX  $58
AD2D: A7 58        LAX  $58
AD2F: A7 58        LAX  $58
AD31: A7 58        LAX  $58
AD33: A7 58        LAX  $58
AD35: A7 58        LAX  $58
AD37: A7 58        LAX  $58
AD39: A7 58        LAX  $58
AD3B: A7 58        LAX  $58
AD3D: A7 58        LAX  $58
AD3F: A7 58        LAX  $58
AD41: A7 58        LAX  $58
AD43: A7 58        LAX  $58
AD45: A7 58        LAX  $58
AD47: A7 58        LAX  $58
AD49: A7 58        LAX  $58
AD4B: A7 58        LAX  $58
AD4D: A7 58        LAX  $58
AD4F: A7 58        LAX  $58
AD51: A7 58        LAX  $58
AD53: A7 58        LAX  $58
AD55: A7 58        LAX  $58
AD57: A7 58        LAX  $58
AD59: A7 58        LAX  $58
AD5B: A7 58        LAX  $58
AD5D: A7 58        LAX  $58
AD5F: FF 58 A7     ISB  $A758,X
AD62: 58           CLI  
AD63: A7 00        LAX  $00
AD65: FF 00 FF     ISB  $FF00,X
AD68: 00           BRK  
AD69: FF 00 FF     ISB  $FF00,X
AD6C: 00           BRK  
AD6D: FF 00 FF     ISB  $FF00,X
AD70: 00           BRK  
AD71: FF 00 FF     ISB  $FF00,X
AD74: A5 FF        LDA  $FF
AD76: 00           BRK  
AD77: FF 00 FF     ISB  $FF00,X
AD7A: 00           BRK  
AD7B: FF 00 FD     ISB  $FD00,X
AD7E: 00           BRK  
AD7F: FF 00 FF     ISB  $FF00,X
AD82: 00           BRK  
AD83: FF 00 FF     ISB  $FF00,X
AD86: 00           BRK  
AD87: FF 00 FF     ISB  $FF00,X
AD8A: 00           BRK  
AD8B: FF 00 FF     ISB  $FF00,X
AD8E: 00           BRK  
AD8F: FF 00 FF     ISB  $FF00,X
AD92: 00           BRK  
AD93: FF 00 FF     ISB  $FF00,X
AD96: 00           BRK  
AD97: FF 00 FF     ISB  $FF00,X
AD9A: 00           BRK  
AD9B: FF 00 FF     ISB  $FF00,X
AD9E: 00           BRK  
AD9F: FB D9 FF     ISB  $FFD9,Y
ADA2: 58           CLI  
ADA3: FF 00 FF     ISB  $FF00,X
ADA6: 00           BRK  
ADA7: FF 00 FF     ISB  $FF00,X
ADAA: 00           BRK  
ADAB: FF 00 FF     ISB  $FF00,X
ADAE: 00           BRK  
ADAF: FF 00 FF     ISB  $FF00,X
ADB2: 00           BRK  
ADB3: FF 00 FF     ISB  $FF00,X
ADB6: 00           BRK  
ADB7: FF 00 FF     ISB  $FF00,X
ADBA: 00           BRK  
ADBB: FF 00 FF     ISB  $FF00,X
ADBE: 00           BRK  
ADBF: FF 00 FF     ISB  $FF00,X
ADC2: 00           BRK  
ADC3: FF 00 FF     ISB  $FF00,X
ADC6: 00           BRK  
ADC7: FF 00 FF     ISB  $FF00,X
ADCA: 00           BRK  
ADCB: FF 00 FF     ISB  $FF00,X
ADCE: 00           BRK  
ADCF: FF 00 FF     ISB  $FF00,X
ADD2: 00           BRK  
ADD3: FF 00 FF     ISB  $FF00,X
ADD6: 00           BRK  
ADD7: FF 00 FF     ISB  $FF00,X
ADDA: 00           BRK  
ADDB: FF 00 FF     ISB  $FF00,X
ADDE: 00           BRK  
ADDF: FF CF 04     ISB  $04CF,X
ADE2: 58           CLI  
ADE3: 18           CLC  
ADE4: 00           BRK  
