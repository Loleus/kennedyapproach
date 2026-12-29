3800: 3C 66 6E     NOP  $6E66,X
3803: 6E 60 62     ROR  $6260
3806: 3C 00 18     NOP  $1800,X
3809: 3C 66 7E     NOP  $7E66,X
380C: 66 66        ROR  $66
380E: 66 00        ROR  $00
3810: 7C 66 66     NOP  $6666,X
3813: 7C 66 66     NOP  $6666,X
3816: 7C 00 3C     NOP  $3C00,X
3819: 66 60        ROR  $60
381B: 60           RTS  
381C: 60           RTS  
381D: 66 3C        ROR  $3C
381F: 00           BRK  
3820: 78           SEI  
3821: 6C 66 66     JMP  ($6666)
3824: 66 6C        ROR  $6C
3826: 78           SEI  
3827: 00           BRK  
3828: 7E 60 60     ROR  $6060,X
382B: 78           SEI  
382C: 60           RTS  
382D: 60           RTS  
382E: 7E 00 7E     ROR  $7E00,X
3831: 60           RTS  
3832: 60           RTS  
3833: 78           SEI  
3834: 60           RTS  
3835: 60           RTS  
3836: 60           RTS  
3837: 00           BRK  
3838: 3C 66 60     NOP  $6066,X
383B: 6E 66 66     ROR  $6666
383E: 3C 00 66     NOP  $6600,X
3841: 66 66        ROR  $66
3843: 7E 66 66     ROR  $6666,X
3846: 66 00        ROR  $00
3848: 3C 18 18     NOP  $1818,X
384B: 18           CLC  
384C: 18           CLC  
384D: 18           CLC  
384E: 3C 00 1E     NOP  $1E00,X
3851: 0C 0C 0C     NOP  $0C0C
3854: 0C 6C 38     NOP  $386C
3857: 00           BRK  
3858: 66 6C        ROR  $6C
385A: 78           SEI  
385B: 70 78        BVS  $38D5
385D: 6C 66 00     JMP  ($0066)
3860: 60           RTS  
3861: 60           RTS  
3862: 60           RTS  
3863: 60           RTS  
3864: 60           RTS  
3865: 60           RTS  
3866: 7E 00 63     ROR  $6300,X
3869: 77 7F        RRA  $7F,X
386B: 6B 63        ARR  #$63
386D: 63 63        RRA  ($63,X)
386F: 00           BRK  
3870: 66 76        ROR  $76
3872: 7E 7E 6E     ROR  $6E7E,X
3875: 66 66        ROR  $66
3877: 00           BRK  
3878: 3C 66 66     NOP  $6666,X
387B: 66 66        ROR  $66
387D: 66 3C        ROR  $3C
387F: 00           BRK  
3880: 7C 66 66     NOP  $6666,X
3883: 7C 60 60     NOP  $6060,X
3886: 60           RTS  
3887: 00           BRK  
3888: 3C 66 66     NOP  $6666,X
388B: 66 66        ROR  $66
388D: 3C 0E 00     NOP  $000E,X
3890: 7C 66 66     NOP  $6666,X
3893: 7C 78 6C     NOP  $6C78,X
3896: 66 00        ROR  $00
3898: 3C 66 60     NOP  $6066,X
389B: 3C 06 66     NOP  $6606,X
389E: 3C 00 7E     NOP  $7E00,X
38A1: 18           CLC  
38A2: 18           CLC  
38A3: 18           CLC  
38A4: 18           CLC  
38A5: 18           CLC  
38A6: 18           CLC  
38A7: 00           BRK  
38A8: 66 66        ROR  $66
38AA: 66 66        ROR  $66
38AC: 66 66        ROR  $66
38AE: 3C 00 66     NOP  $6600,X
38B1: 66 66        ROR  $66
38B3: 66 66        ROR  $66
38B5: 3C 18 00     NOP  $0018,X
38B8: 63 63        RRA  ($63,X)
38BA: 63 6B        RRA  ($6B,X)
38BC: 7F 77 63     RRA  $6377,X
38BF: 00           BRK  
38C0: 66 66        ROR  $66
38C2: 3C 18 3C     NOP  $3C18,X
38C5: 66 66        ROR  $66
38C7: 00           BRK  
38C8: 66 66        ROR  $66
38CA: 66 3C        ROR  $3C
38CC: 18           CLC  
38CD: 18           CLC  
38CE: 18           CLC  
38CF: 00           BRK  
38D0: 7E 06 0C     ROR  $0C06,X
38D3: 18           CLC  
38D4: 30 60        BMI  $3936
38D6: 7E 00 00     ROR  $0000,X
38D9: 01 01        ORA  ($01,X)
38DB: 01 01        ORA  ($01,X)
38DD: 01 01        ORA  ($01,X)
38DF: 01 07        ORA  ($07,X)
38E1: 07 07        SLO  $07
38E3: 0E 0E 0E     ASL  $0E0E
38E6: 1C 11 E0     NOP  $E011,X
38E9: E0 E0        CPX  #$E0
38EB: E0 70        CPX  #$70
38ED: 70 38        BVS  $3927
38EF: 0C 00 18     NOP  $1800
38F2: 3C 7E 18     NOP  $187E,X
38F5: 18           CLC  
38F6: 18           CLC  
38F7: 18           CLC  
38F8: 00           BRK  
38F9: 10 30        BPL  $392B
38FB: 7F 7F 30     RRA  $307F,X
38FE: 10 00        BPL  $3900
3900: 00           BRK  
3901: 00           BRK  
3902: 00           BRK  
3903: 00           BRK  
3904: 00           BRK  
3905: 00           BRK  
3906: 00           BRK  
3907: 00           BRK  
3908: 18           CLC  
3909: 18           CLC  
390A: 18           CLC  
390B: 18           CLC  
390C: 00           BRK  
390D: 00           BRK  
390E: 18           CLC  
390F: 00           BRK  
3910: 66 66        ROR  $66
3912: 66 00        ROR  $00
3914: 00           BRK  
3915: 00           BRK  
3916: 00           BRK  
3917: 00           BRK  
3918: 66 66        ROR  $66
391A: FF 66 FF     ISB  $FF66,X
391D: 66 66        ROR  $66
391F: 00           BRK  
3920: 18           CLC  
3921: 3E 60 3C     ROL  $3C60,X
3924: 06 7C        ASL  $7C
3926: 18           CLC  
3927: 00           BRK  
3928: 62           JAM  
3929: 66 0C        ROR  $0C
392B: 18           CLC  
392C: 30 66        BMI  $3994
392E: 46 00        LSR  $00
3930: 3C 66 3C     NOP  $3C66,X
3933: 38           SEC  
3934: 67 66        RRA  $66
3936: 3F 00 06     RLA  $0600,X
3939: 0C 18 00     NOP  $0018
393C: 00           BRK  
393D: 00           BRK  
393E: 00           BRK  
393F: 00           BRK  
3940: 0C 18 30     NOP  $3018
3943: 30 30        BMI  $3975
3945: 18           CLC  
3946: 0C 00 30     NOP  $3000
3949: 18           CLC  
394A: 0C 0C 0C     NOP  $0C0C
394D: 18           CLC  
394E: 30 00        BMI  $3950
3950: 00           BRK  
3951: 66 3C        ROR  $3C
3953: FF 3C 66     ISB  $663C,X
3956: 00           BRK  
3957: 00           BRK  
3958: 00           BRK  
3959: 18           CLC  
395A: 18           CLC  
395B: 7E 18 18     ROR  $1818,X
395E: 00           BRK  
395F: 00           BRK  
3960: 00           BRK  
3961: 00           BRK  
3962: 00           BRK  
3963: 00           BRK  
3964: 00           BRK  
3965: 18           CLC  
3966: 18           CLC  
3967: 30 00        BMI  $3969
3969: 00           BRK  
396A: 00           BRK  
396B: 7E 00 00     ROR  $0000,X
396E: 00           BRK  
396F: 00           BRK  
3970: 00           BRK  
3971: 00           BRK  
3972: 00           BRK  
3973: 00           BRK  
3974: 00           BRK  
3975: 18           CLC  
3976: 18           CLC  
3977: 00           BRK  
3978: 00           BRK  
3979: 00           BRK  
397A: 00           BRK  
397B: FF 00 00     ISB  $0000,X
397E: 00           BRK  
397F: 00           BRK  
3980: 3C 66 6E     NOP  $6E66,X
3983: 76 66        ROR  $66,X
3985: 66 3C        ROR  $3C
3987: 00           BRK  
3988: 18           CLC  
3989: 18           CLC  
398A: 38           SEC  
398B: 18           CLC  
398C: 18           CLC  
398D: 18           CLC  
398E: 7E 00 3C     ROR  $3C00,X
3991: 66 06        ROR  $06
3993: 0C 30 60     NOP  $6030
3996: 7E 00 3C     ROR  $3C00,X
3999: 66 06        ROR  $06
399B: 1C 06 66     NOP  $6606,X
399E: 3C 00 06     NOP  $0600,X
39A1: 0E 1E 66     ASL  $661E
39A4: 7F 06 06     RRA  $0606,X
39A7: 00           BRK  
39A8: 7E 60 7C     ROR  $7C60,X
39AB: 06 06        ASL  $06
39AD: 66 3C        ROR  $3C
39AF: 00           BRK  
39B0: 3C 66 60     NOP  $6066,X
39B3: 7C 66 66     NOP  $6666,X
39B6: 3C 00 7E     NOP  $7E00,X
39B9: 66 0C        ROR  $0C
39BB: 18           CLC  
39BC: 18           CLC  
39BD: 18           CLC  
39BE: 18           CLC  
39BF: 00           BRK  
39C0: 3C 66 66     NOP  $6666,X
39C3: 3C 66 66     NOP  $6666,X
39C6: 3C 00 3C     NOP  $3C00,X
39C9: 66 66        ROR  $66
39CB: 3E 06 66     ROL  $6606,X
39CE: 3C 00 00     NOP  $0000,X
39D1: 00           BRK  
39D2: 18           CLC  
39D3: 00           BRK  
39D4: 00           BRK  
39D5: 18           CLC  
39D6: 00           BRK  
39D7: 00           BRK  
39D8: 00           BRK  
39D9: 00           BRK  
39DA: 18           CLC  
39DB: 00           BRK  
39DC: 00           BRK  
39DD: 18           CLC  
39DE: 18           CLC  
39DF: 30 0E        BMI  $39EF
39E1: 18           CLC  
39E2: 30 60        BMI  $3A44
39E4: 30 18        BMI  $39FE
39E6: 0E 00 00     ASL  $0000
39E9: 00           BRK  
39EA: 7E 00 7E     ROR  $7E00,X
39ED: 00           BRK  
39EE: 00           BRK  
39EF: 00           BRK  
39F0: 70 18        BVS  $3A0A
39F2: 0C 06 0C     NOP  $0C06
39F5: 18           CLC  
39F6: 70 00        BVS  $39F8
39F8: 3C 66 06     NOP  $0666,X
39FB: 0C 18 00     NOP  $0018
39FE: 18           CLC  
39FF: 00           BRK  
3A00: 00           BRK  
3A01: 7C 7C 7C     NOP  $7C7C,X
3A04: 7D 7F 7F     ADC  $7F7F,X
3A07: 7F 00 3E     RRA  $3E00,X
3A0A: 7C F8 F0     NOP  $F0F8,X
3A0D: E0 C0        CPX  #$C0
3A0F: 80 7F        NOP  #$7F
3A11: 7F 7F 7D     RRA  $7D7F,X
3A14: 7C 7C 7C     NOP  $7C7C,X
3A17: 00           BRK  
3A18: 80 C0        NOP  #$C0
3A1A: E0 F0        CPX  #$F0
3A1C: F8           SED  
3A1D: 7C 3E 00     NOP  $003E,X
3A20: 00           BRK  
3A21: 7F 7F 7F     RRA  $7F7F,X
3A24: 7C 7C 7F     NOP  $7F7C,X
3A27: 7F 00 FE     RRA  $FE00,X
3A2A: FE FE 00     INC  $00FE,X
3A2D: 00           BRK  
3A2E: FE FE 7F     INC  $7FFE,X
3A31: 7C 7C 7C     NOP  $7C7C,X
3A34: 7F 7F 7F     RRA  $7F7F,X
3A37: 00           BRK  
3A38: FE 00 00     INC  $0000,X
3A3B: 00           BRK  
3A3C: FE FE FE     INC  $FEFE,X
3A3F: 00           BRK  
3A40: 00           BRK  
3A41: 7C 7E 7F     NOP  $7F7E,X
3A44: 7F 7F 7F     RRA  $7F7F,X
3A47: 7F 00 3E     RRA  $3E00,X
3A4A: 3E 3E BE     ROL  $BE3E,X
3A4D: FE FE FE     INC  $FEFE,X
3A50: 7C 7C 7C     NOP  $7C7C,X
3A53: 7C 7C 7C     NOP  $7C7C,X
3A56: 7C 00 FE     NOP  $FE00,X
3A59: 7E 3E 3E     ROR  $3E3E,X
3A5C: 3E 3E 3E     ROL  $3E3E,X
3A5F: 00           BRK  
3A60: 00           BRK  
3A61: 7F 7F 7F     RRA  $7F7F,X
3A64: 7C 7C 7C     NOP  $7C7C,X
3A67: 7C 00 F0     NOP  $F000,X
3A6A: FC FE 7E     NOP  $7EFE,X
3A6D: 3E 3E 3E     ROL  $3E3E,X
3A70: 7C 7C 7C     NOP  $7C7C,X
3A73: 7C 7F 7F     NOP  $7F7F,X
3A76: 7F 00 3E     RRA  $3E00,X
3A79: 3E 3E 7E     ROL  $7E3E,X
3A7C: FE FC F0     INC  $F0FC,X
3A7F: 00           BRK  
3A80: 0F 3F 7C     SLO  $7C3F
3A83: 78           SEI  
3A84: 7C 3F 0F     NOP  $0F3F,X
3A87: 00           BRK  
3A88: F0 FC        BEQ  $3A86
3A8A: 3E 1E 3E     ROL  $3E1E,X
3A8D: FC F0 00     NOP  $00F0,X
3A90: 03 0F        SLO  ($0F,X)
3A92: 03 03        SLO  ($03,X)
3A94: 03 7F        SLO  ($7F,X)
3A96: 7F 00 E0     RRA  $E000,X
3A99: E0 E0        CPX  #$E0
3A9B: E0 E0        CPX  #$E0
3A9D: FE FE 00     INC  $00FE,X
3AA0: 7F 7F 00     RRA  $007F,X
3AA3: 3F 7C 7F     RLA  $7F7C,X
3AA6: 7F 00 FC     RRA  $FC00,X
3AA9: FE 3E FC     INC  $FC3E,X
3AAC: 00           BRK  
3AAD: FE FE 00     INC  $00FE,X
3AB0: 3F 7F 00     RLA  $007F,X
3AB3: 3F 00 7F     RLA  $7F00,X
3AB6: 3F 00 FC     RLA  $FC00,X
3AB9: FE 3E FC     INC  $FC3E,X
3ABC: 3E FE FC     ROL  $FCFE,X
3ABF: 00           BRK  
3AC0: 7C 7C 7C     NOP  $7C7C,X
3AC3: 7F 00 00     RRA  $0000,X
3AC6: 00           BRK  
3AC7: 00           BRK  
3AC8: F8           SED  
3AC9: F8           SED  
3ACA: F8           SED  
3ACB: FE F8 F8     INC  $F8F8,X
3ACE: F8           SED  
3ACF: 00           BRK  
3AD0: 7F 7F 78     RRA  $787F,X
3AD3: 7F 00 7F     RRA  $7F00,X
3AD6: 3F 00 FC     RLA  $FC00,X
3AD9: FE 00 FC     INC  $FC00,X
3ADC: 1E FE FC     ASL  $FCFE,X
3ADF: 00           BRK  
3AE0: 0F 3F 78     SLO  $783F
3AE3: 7F 78 3F     RRA  $3F78,X
3AE6: 0F 00 F0     SLO  $F000
3AE9: FC 00 FC     NOP  $FC00,X
3AEC: 1E FE F8     ASL  $F8FE,X
3AEF: 00           BRK  
3AF0: 7F 7F 7C     RRA  $7C7F,X
3AF3: 00           BRK  
3AF4: 01 03        ORA  ($03,X)
3AF6: 07 00        SLO  $00
3AF8: FE FC 78     INC  $78FC,X
3AFB: F0 E0        BEQ  $3ADD
3AFD: C0 80        CPY  #$80
3AFF: 00           BRK  
3B00: 1F 3F 3C     SLO  $3C3F,X
3B03: 1F 3C 3F     SLO  $3F3C,X
3B06: 1F 00 F8     SLO  $F800,X
3B09: FC 3C F8     NOP  $F83C,X
3B0C: 3C FC F8     NOP  $F8FC,X
3B0F: 00           BRK  
3B10: 1F 7F 78     SLO  $787F,X
3B13: 3F 00 3F     RLA  $3F00,X
3B16: 0F 00 F0     SLO  $F000
3B19: FC 1E FE     NOP  $FE1E,X
3B1C: 1E FC F0     ASL  $F0FC,X
3B1F: 00           BRK  
3B20: 00           BRK  
3B21: F8           SED  
3B22: 7C 3E 1F     NOP  $1F3E,X
3B25: 0F 07 07     SLO  $0707
3B28: 00           BRK  
3B29: 3E 7C F8     ROL  $F87C,X
3B2C: F0 E0        BEQ  $3B0E
3B2E: C0 C0        CPY  #$C0
3B30: 07 07        SLO  $07
3B32: 07 07        SLO  $07
3B34: 07 07        SLO  $07
3B36: 07 00        SLO  $00
3B38: C0 C0        CPY  #$C0
3B3A: C0 C0        CPY  #$C0
3B3C: C0 C0        CPY  #$C0
3B3E: C0 00        CPY  #$00
3B40: 00           BRK  
3B41: 0F 3F 7F     SLO  $7F3F
3B44: 7E 7C 7C     ROR  $7C7C,X
3B47: 7F 00 F0     RRA  $F000,X
3B4A: FC FE 7E     NOP  $7EFE,X
3B4D: 3E 3E FE     ROL  $FE3E,X
3B50: 7F 7F 7C     RRA  $7C7F,X
3B53: 7C 7C 7C     NOP  $7C7C,X
3B56: 7C 00 FE     NOP  $FE00,X
3B59: FE 3E 3E     INC  $3E3E,X
3B5C: 3E 3E 3E     ROL  $3E3E,X
3B5F: 00           BRK  
3B60: 00           BRK  
3B61: 3F 3F 3F     RLA  $3F3F,X
3B64: 3F 3E 3E     RLA  $3E3E,X
3B67: 3F 00 F0     RLA  $F000,X
3B6A: FC FE 7E     NOP  $7EFE,X
3B6D: 3E 3E FE     ROL  $FE3E,X
3B70: 3F 3F 3E     RLA  $3E3F,X
3B73: 3E 3E 3E     ROL  $3E3E,X
3B76: 3E 00 FC     ROL  $FC00,X
3B79: F0 00        BEQ  $3B7B
3B7B: 00           BRK  
3B7C: 00           BRK  
3B7D: 00           BRK  
3B7E: 00           BRK  
3B7F: 00           BRK  
3B80: 00           BRK  
3B81: 3F 3F 3F     RLA  $3F3F,X
3B84: 3F 3E 3E     RLA  $3E3E,X
3B87: 3F 00 F0     RLA  $F000,X
3B8A: FC FE 7E     NOP  $7EFE,X
3B8D: 3E 3E FE     ROL  $FE3E,X
3B90: 3F 3F 3F     RLA  $3F3F,X
3B93: 3E 3E 3E     ROL  $3E3E,X
3B96: 3E 00 FC     ROL  $FC00,X
3B99: F0 F0        BEQ  $3B8B
3B9B: F8           SED  
3B9C: 7C 3E 1F     NOP  $1F3E,X
3B9F: 00           BRK  
3BA0: 00           BRK  
3BA1: 0F 3F 7F     SLO  $7F3F
3BA4: 7E 7C 7C     ROR  $7C7C,X
3BA7: 7C 00 F0     NOP  $F000,X
3BAA: FC FE 7E     NOP  $7EFE,X
3BAD: 3E 3E 3E     ROL  $3E3E,X
3BB0: 7C 7C 7C     NOP  $7C7C,X
3BB3: 7E 7F 3F     ROR  $3F7F,X
3BB6: 0F 00 3E     SLO  $3E00
3BB9: 3E 3E 7E     ROL  $7E3E,X
3BBC: FE FC F0     INC  $F0FC,X
3BBF: 00           BRK  
3BC0: 00           BRK  
3BC1: 0F 3F 7F     SLO  $7F3F
3BC4: 7E 7C 7C     ROR  $7C7C,X
3BC7: 7C 00 F0     NOP  $F000,X
3BCA: FC FE 7E     NOP  $7EFE,X
3BCD: 3E 00 00     ROL  $0000,X
3BD0: 7C 7C 7C     NOP  $7C7C,X
3BD3: 7E 7F 3F     ROR  $3F7F,X
3BD6: 0F 00 00     SLO  $0000
3BD9: 00           BRK  
3BDA: 3E 7E FE     ROL  $FE7E,X
3BDD: FC F0 00     NOP  $00F0,X
3BE0: 0F 0F 0F     SLO  $0F0F
3BE3: 0F 00 00     SLO  $0000
3BE6: 00           BRK  
3BE7: 00           BRK  
3BE8: 18           CLC  
3BE9: 18           CLC  
3BEA: 18           CLC  
3BEB: F8           SED  
3BEC: F8           SED  
3BED: 00           BRK  
3BEE: 00           BRK  
3BEF: 00           BRK  
3BF0: F0 F0        BEQ  $3BE2
3BF2: F0 F0        BEQ  $3BE4
3BF4: 00           BRK  
3BF5: 00           BRK  
3BF6: 00           BRK  
3BF7: 00           BRK  
3BF8: F0 F0        BEQ  $3BEA
3BFA: F0 F0        BEQ  $3BEC
3BFC: 0F 0F 0F     SLO  $0F0F
3BFF: 0F 00 7C     SLO  $7C00
3C02: 7C 7C 7D     NOP  $7D7C,X
3C05: 7F 7F 7F     RRA  $7F7F,X
3C08: 00           BRK  
3C09: 3E 7C F8     ROL  $F87C,X
3C0C: F0 E0        BEQ  $3BEE
3C0E: C0 80        CPY  #$80
3C10: 00           BRK  
3C11: 7F 7F 7F     RRA  $7F7F,X
3C14: 7C 7C 7F     NOP  $7F7C,X
3C17: 7F 00 FE     RRA  $FE00,X
3C1A: FE FE 00     INC  $00FE,X
3C1D: 00           BRK  
3C1E: FE FE 00     INC  $00FE,X
3C21: 7C 7E 7F     NOP  $7F7E,X
3C24: 7F 7F 7F     RRA  $7F7F,X
3C27: 7F 00 3E     RRA  $3E00,X
3C2A: 3E 3E BE     ROL  $BE3E,X
3C2D: FE FE FE     INC  $FEFE,X
3C30: 00           BRK  
3C31: 7F 7F 7F     RRA  $7F7F,X
3C34: 7C 7C 7C     NOP  $7C7C,X
3C37: 7C 00 F0     NOP  $F000,X
3C3A: FC FE 7E     NOP  $7EFE,X
3C3D: 3E 3E 3E     ROL  $3E3E,X
3C40: 00           BRK  
3C41: F8           SED  
3C42: 7C 3E 1F     NOP  $1F3E,X
3C45: 0F 07 07     SLO  $0707
3C48: 00           BRK  
3C49: 3E 7C F8     ROL  $F87C,X
3C4C: F0 E0        BEQ  $3C2E
3C4E: C0 C0        CPY  #$C0
3C50: 00           BRK  
3C51: 0F 3F 7F     SLO  $7F3F
3C54: 7E 7C 7C     ROR  $7C7C,X
3C57: 7F 00 F0     RRA  $F000,X
3C5A: FC FE 7E     NOP  $7EFE,X
3C5D: 3E 3E FE     ROL  $FE3E,X
3C60: 00           BRK  
3C61: 3F 3F 3F     RLA  $3F3F,X
3C64: 3E 3E 3E     ROL  $3E3E,X
3C67: 3F 00 F0     RLA  $F000,X
3C6A: FC FE 3E     NOP  $3EFE,X
3C6D: 3E 3E FE     ROL  $FE3E,X
3C70: 00           BRK  
3C71: 3F 3F 3F     RLA  $3F3F,X
3C74: 3E 3E 3E     ROL  $3E3E,X
3C77: 3F 00 F0     RLA  $F000,X
3C7A: FC FE 3E     NOP  $3EFE,X
3C7D: 3E 3E FE     ROL  $FE3E,X
3C80: 7F 7F 7F     RRA  $7F7F,X
3C83: 7D 7C 7C     ADC  $7C7C,X
3C86: 7C 00 80     NOP  $8000,X
3C89: C0 E0        CPY  #$E0
3C8B: F0 F8        BEQ  $3C85
3C8D: 7C 3E 00     NOP  $003E,X
3C90: 7F 7C 7C     RRA  $7C7C,X
3C93: 7C 7F 7F     NOP  $7F7F,X
3C96: 7F 00 FE     RRA  $FE00,X
3C99: 00           BRK  
3C9A: 00           BRK  
3C9B: 00           BRK  
3C9C: FE FE FE     INC  $FEFE,X
3C9F: 00           BRK  
3CA0: 7C 7C 7C     NOP  $7C7C,X
3CA3: 7C 7C 7C     NOP  $7C7C,X
3CA6: 7C 00 FE     NOP  $FE00,X
3CA9: 7E 3E 3E     ROR  $3E3E,X
3CAC: 3E 3E 3E     ROL  $3E3E,X
3CAF: 00           BRK  
3CB0: 7C 7C 7C     NOP  $7C7C,X
3CB3: 7C 7F 7F     NOP  $7F7F,X
3CB6: 7F 00 3E     RRA  $3E00,X
3CB9: 3E 3E 7E     ROL  $7E3E,X
3CBC: FE FC F0     INC  $F0FC,X
3CBF: 00           BRK  
3CC0: 07 07        SLO  $07
3CC2: 07 07        SLO  $07
3CC4: 07 07        SLO  $07
3CC6: 07 00        SLO  $00
3CC8: C0 C0        CPY  #$C0
3CCA: C0 C0        CPY  #$C0
3CCC: C0 C0        CPY  #$C0
3CCE: C0 00        CPY  #$00
3CD0: 7F 7F 7C     RRA  $7C7F,X
3CD3: 7C 7C 7C     NOP  $7C7C,X
3CD6: 7C 00 FE     NOP  $FE00,X
3CD9: FE 3E 3E     INC  $3E3E,X
3CDC: 3E 3E 3E     ROL  $3E3E,X
3CDF: 00           BRK  
3CE0: 3F 3F 3E     RLA  $3E3F,X
3CE3: 3E 3E 3E     ROL  $3E3E,X
3CE6: 3E 00 FC     ROL  $FC00,X
3CE9: F0 00        BEQ  $3CEB
3CEB: 00           BRK  
3CEC: 00           BRK  
3CED: 00           BRK  
3CEE: 00           BRK  
3CEF: 00           BRK  
3CF0: 3F 3F 3F     RLA  $3F3F,X
3CF3: 3E 3E 3E     ROL  $3E3E,X
3CF6: 3E 00 FC     ROL  $FC00,X
3CF9: F0 F0        BEQ  $3CEB
3CFB: F8           SED  
3CFC: 7C 3E 1F     NOP  $1F3E,X
3CFF: 00           BRK  
3D00: 00           BRK  
3D01: 00           BRK  
3D02: 00           BRK  
3D03: 00           BRK  
3D04: 00           BRK  
3D05: 00           BRK  
3D06: 00           BRK  
3D07: FF 00 F0     ISB  $F000,X
3D0A: FC FE 7E     NOP  $7EFE,X
3D0D: 3E 3E 3E     ROL  $3E3E,X
3D10: 00           BRK  
3D11: 0F 3F 7F     SLO  $7F3F
3D14: 7E 7C 7C     ROR  $7C7C,X
3D17: 7C 00 F0     NOP  $F000,X
3D1A: FC FE 7E     NOP  $7EFE,X
3D1D: 3E 00 00     ROL  $0000,X
3D20: 00           BRK  
3D21: 0F 3F 7F     SLO  $7F3F
3D24: 7E 7C 7C     ROR  $7C7C,X
3D27: 7C 00 F0     NOP  $F000,X
3D2A: FC FE 7E     NOP  $7EFE,X
3D2D: 3E 00 00     ROL  $0000,X
3D30: 00           BRK  
3D31: 7C 7C 7C     NOP  $7C7C,X
3D34: 7C 7C 7F     NOP  $7F7C,X
3D37: 7F 00 3E     RRA  $3E00,X
3D3A: 3E 3E 3E     ROL  $3E3E,X
3D3D: 3E FE FE     ROL  $FEFE,X
3D40: 00           BRK  
3D41: 00           BRK  
3D42: 00           BRK  
3D43: 00           BRK  
3D44: FF 00 00     ISB  $0000,X
3D47: 00           BRK  
3D48: 00           BRK  
3D49: 00           BRK  
3D4A: 00           BRK  
3D4B: 00           BRK  
3D4C: 07 08        SLO  $08
3D4E: 08           PHP  
3D4F: 08           PHP  
3D50: 00           BRK  
3D51: 00           BRK  
3D52: 00           BRK  
3D53: 00           BRK  
3D54: F0 08        BEQ  $3D5E
3D56: 08           PHP  
3D57: 08           PHP  
3D58: 00           BRK  
3D59: 00           BRK  
3D5A: 00           BRK  
3D5B: 60           RTS  
3D5C: 60           RTS  
3D5D: 60           RTS  
3D5E: 7E 66 00     ROR  $0066,X
3D61: 00           BRK  
3D62: 00           BRK  
3D63: 00           BRK  
3D64: 00           BRK  
3D65: 00           BRK  
3D66: 33 33        RLA  ($33),Y
3D68: 66 66        ROR  $66
3D6A: 66 00        ROR  $00
3D6C: 00           BRK  
3D6D: 00           BRK  
3D6E: 00           BRK  
3D6F: 00           BRK  
3D70: AF BF BE     LAX  $BEBF
3D73: BF BE BF     LAX  $BFBE,Y
3D76: AF AA FE     LAX  $FEAA
3D79: FF AA FE     ISB  $FEAA,X
3D7C: AA           TAX  
3D7D: FF FE AA     ISB  $AAFE,X
3D80: 7C 7C 7C     NOP  $7C7C,X
3D83: 7E 7F 3F     ROR  $3F7F,X
3D86: 0F 00 3E     SLO  $3E00
3D89: 3E 3E 7E     ROL  $7E3E,X
3D8C: FE FC F0     INC  $F0FC,X
3D8F: 00           BRK  
3D90: 7C 7C 7C     NOP  $7C7C,X
3D93: 7E 7F 3F     ROR  $3F7F,X
3D96: 0F 00 00     SLO  $0000
3D99: 00           BRK  
3D9A: 3E 7E FE     ROL  $FE7E,X
3D9D: FC F0 00     NOP  $00F0,X
3DA0: 7C 7C 7C     NOP  $7C7C,X
3DA3: 7E 7F 3F     ROR  $3F7F,X
3DA6: 0F 00 00     SLO  $0000
3DA9: 00           BRK  
3DAA: 3E 7E FE     ROL  $FE7E,X
3DAD: FC F0 00     NOP  $00F0,X
3DB0: 7F 7C 7C     RRA  $7C7C,X
3DB3: 7C 7C 7C     NOP  $7C7C,X
3DB6: 7C 00 FE     NOP  $FE00,X
3DB9: 3E 3E 3E     ROL  $3E3E,X
3DBC: 3E 3E 3E     ROL  $3E3E,X
3DBF: 00           BRK  
3DC0: 08           PHP  
3DC1: 08           PHP  
3DC2: 08           PHP  
3DC3: 08           PHP  
3DC4: 08           PHP  
3DC5: 08           PHP  
3DC6: 08           PHP  
3DC7: 08           PHP  
3DC8: 08           PHP  
3DC9: 08           PHP  
3DCA: 08           PHP  
3DCB: 08           PHP  
3DCC: 07 00        SLO  $00
3DCE: 00           BRK  
3DCF: 00           BRK  
3DD0: 08           PHP  
3DD1: 08           PHP  
3DD2: 08           PHP  
3DD3: 08           PHP  
3DD4: F0 00        BEQ  $3DD6
3DD6: 00           BRK  
3DD7: 00           BRK  
3DD8: 66 66        ROR  $66
3DDA: 7E 00 00     ROR  $0000,X
3DDD: 00           BRK  
3DDE: 00           BRK  
3DDF: 00           BRK  
3DE0: 33 33        RLA  ($33),Y
3DE2: 3F 03 03     RLA  $0303,X
3DE5: 3F 00 00     RLA  $0000,X
3DE8: 00           BRK  
3DE9: 00           BRK  
3DEA: 00           BRK  
3DEB: 00           BRK  
3DEC: 00           BRK  
3DED: 00           BRK  
3DEE: 00           BRK  
3DEF: 00           BRK  
3DF0: BE BE BF     LDX  $BFBE,Y
3DF3: AF AB AB     LAX  $ABAB
3DF6: AB AA        LAX  #$AA
3DF8: BE BE FE     LDX  $FEBE,Y
3DFB: FA           NOP  
3DFC: EA           NOP  
3DFD: EA           NOP  
3DFE: EA           NOP  
3DFF: AA           TAX  
3E00: 0F 3F 7C     SLO  $7C3F
3E03: 7F 7C 7C     RRA  $7C7C,X
3E06: 7C 00 F0     NOP  $F000,X
3E09: FC 3E FE     NOP  $FE3E,X
3E0C: 3E 3E 3E     ROL  $3E3E,X
3E0F: 00           BRK  
3E10: 7F 7F 7C     RRA  $7C7F,X
3E13: 7F 7C 7F     RRA  $7F7C,X
3E16: 7F 00 FC     RRA  $FC00,X
3E19: FE 3E FC     INC  $FC3E,X
3E1C: 3E FE FC     ROL  $FCFE,X
3E1F: 00           BRK  
3E20: 0F 3F 7C     SLO  $7C3F
3E23: 7C 7C 3F     NOP  $3F7C,X
3E26: 0F 00 F0     SLO  $F000
3E29: FC 3E 00     NOP  $003E,X
3E2C: 3E FC F0     ROL  $F0FC,X
3E2F: 00           BRK  
3E30: 7F 7F 7C     RRA  $7C7F,X
3E33: 7C 7C 7F     NOP  $7F7C,X
3E36: 7F 00 F0     RRA  $F000,X
3E39: FC 3E 1E     NOP  $1E3E,X
3E3C: 3E FC F0     ROL  $F0FC,X
3E3F: 00           BRK  
3E40: 7F 7F 7C     RRA  $7C7F,X
3E43: 7F 7C 7F     RRA  $7F7C,X
3E46: 7F 00 FE     RRA  $FE00,X
3E49: FE 00 FC     INC  $FC00,X
3E4C: 00           BRK  
3E4D: FE FE 00     INC  $00FE,X
3E50: 7F 7F 7C     RRA  $7C7F,X
3E53: 7F 7C 7C     RRA  $7C7C,X
3E56: 7C 00 FE     NOP  $FE00,X
3E59: FE 00 FC     INC  $FC00,X
3E5C: 00           BRK  
3E5D: 00           BRK  
3E5E: 00           BRK  
3E5F: 00           BRK  
3E60: 0F 3F 7C     SLO  $7C3F
3E63: 7C 7C 3F     NOP  $3F7C,X
3E66: 0F 00 F8     SLO  $F800
3E69: FE 00 FE     INC  $FE00,X
3E6C: 06 FE        ASL  $FE
3E6E: FC 00 7C     NOP  $7C00,X
3E71: 7C 7C 7F     NOP  $7F7C,X
3E74: 7C 7C 7C     NOP  $7C7C,X
3E77: 00           BRK  
3E78: 3E 3E 3E     ROL  $3E3E,X
3E7B: FE 3E 3E     INC  $3E3E,X
3E7E: 3E 00 3F     ROL  $3F00,X
3E81: 3F 03 03     RLA  $0303,X
3E84: 03 3F        SLO  ($3F,X)
3E86: 3F 00 FC     RLA  $FC00,X
3E89: FC C0 C0     NOP  $C0C0,X
3E8C: C0 FC        CPY  #$FC
3E8E: FC 00 00     NOP  $0000,X
3E91: 00           BRK  
3E92: 00           BRK  
3E93: 00           BRK  
3E94: 7C 3F 0F     NOP  $0F3F,X
3E97: 00           BRK  
3E98: 3E 3E 3E     ROL  $3E3E,X
3E9B: 3E 3E FC     ROL  $FC3E,X
3E9E: F0 00        BEQ  $3EA0
3EA0: 7C 7C 7C     NOP  $7C7C,X
3EA3: 7F 7F 7C     RRA  $7C7F,X
3EA6: 7C 00 3E     NOP  $3E00,X
3EA9: 78           SEI  
3EAA: E0 C0        CPX  #$C0
3EAC: E0 78        CPX  #$78
3EAE: 3E 00 7C     ROL  $7C00,X
3EB1: 7C 7C 7C     NOP  $7C7C,X
3EB4: 7C 7F 7F     NOP  $7F7F,X
3EB7: 00           BRK  
3EB8: 00           BRK  
3EB9: 00           BRK  
3EBA: 00           BRK  
3EBB: 00           BRK  
3EBC: 00           BRK  
3EBD: FE FE 00     INC  $00FE,X
3EC0: 78           SEI  
3EC1: 7E 7F 79     ROR  $797F,X
3EC4: 78           SEI  
3EC5: 78           SEI  
3EC6: 78           SEI  
3EC7: 00           BRK  
3EC8: 1E 7E FE     ASL  $FE7E,X
3ECB: 9E 1E 1E     SHX  $1E1E,Y
3ECE: 1E 00 7C     ASL  $7C00,X
3ED1: 7E 7F 79     ROR  $797F,X
3ED4: 78           SEI  
3ED5: 78           SEI  
3ED6: 78           SEI  
3ED7: 00           BRK  
3ED8: 1E 1E 1E     ASL  $1E1E,X
3EDB: 9E FE 7E     SHX  $7EFE,Y
3EDE: 3E 00 0F     ROL  $0F00,X
3EE1: 3F 7C 78     RLA  $787C,X
3EE4: 7C 3F 0F     NOP  $0F3F,X
3EE7: 00           BRK  
3EE8: F0 FC        BEQ  $3EE6
3EEA: 3E 1E 3E     ROL  $3E1E,X
3EED: FC F0 00     NOP  $00F0,X
3EF0: 7F 7F 7C     RRA  $7C7F,X
3EF3: 7F 7C 7C     RRA  $7C7C,X
3EF6: 7C 00 FC     NOP  $FC00,X
3EF9: FE 0E FC     INC  $FC0E,X
3EFC: 00           BRK  
3EFD: 00           BRK  
3EFE: 00           BRK  
3EFF: 00           BRK  
3F00: 0F 3F 7C     SLO  $7C3F
3F03: 78           SEI  
3F04: 7C 3F 0F     NOP  $0F3F,X
3F07: 00           BRK  
3F08: F0 FC        BEQ  $3F06
3F0A: 1E CE FE     ASL  $FECE,X
3F0D: FC EE 00     NOP  $00EE,X
3F10: 7F 7F 7C     RRA  $7C7F,X
3F13: 7F 7F 7C     RRA  $7C7F,X
3F16: 7C 00 FC     NOP  $FC00,X
3F19: FE 0E FC     INC  $FC0E,X
3F1C: F0 78        BEQ  $3F96
3F1E: 3E 00 3F     ROL  $3F00,X
3F21: 7F 78 3F     RRA  $3F78,X
3F24: 00           BRK  
3F25: 7F 7F 00     RRA  $007F,X
3F28: FE FE 00     INC  $00FE,X
3F2B: FC 1E FE     NOP  $FE1E,X
3F2E: FC 00 7F     NOP  $7F00,X
3F31: 7F 03 03     RRA  $0303,X
3F34: 03 03        SLO  ($03,X)
3F36: 03 00        SLO  ($00,X)
3F38: FE FE C0     INC  $C0FE,X
3F3B: C0 C0        CPY  #$C0
3F3D: C0 C0        CPY  #$C0
3F3F: 00           BRK  
3F40: 7C 7C 7C     NOP  $7C7C,X
3F43: 7C 7C 3F     NOP  $3F7C,X
3F46: 0F 00 3E     SLO  $3E00
3F49: 3E 3E 3E     ROL  $3E3E,X
3F4C: 3E FC F0     ROL  $F0FC,X
3F4F: 00           BRK  
3F50: 78           SEI  
3F51: 78           SEI  
3F52: 78           SEI  
3F53: 3C 1E 0F     NOP  $0F1E,X
3F56: 07 00        SLO  $00
3F58: 1E 1E 1E     ASL  $1E1E,X
3F5B: 3C 78 F0     NOP  $F078,X
3F5E: E0 00        CPX  #$00
3F60: 78           SEI  
3F61: 78           SEI  
3F62: 78           SEI  
3F63: 79 7F 7E     ADC  $7E7F,Y
3F66: 78           SEI  
3F67: 00           BRK  
3F68: 1E 1E 1E     ASL  $1E1E,X
3F6B: 9E FE 7E     SHX  $7EFE,Y
3F6E: 1E 00 78     ASL  $7800,X
3F71: 1E 07 03     ASL  $0307,X
3F74: 07 1E        SLO  $1E
3F76: 7C 00 3E     NOP  $3E00,X
3F79: 78           SEI  
3F7A: E0 C0        CPX  #$C0
3F7C: E0 78        CPX  #$78
3F7E: 3E 00 F8     ROL  $F800,X
3F81: 3E 0F 03     ROL  $030F,X
3F84: 03 03        SLO  ($03,X)
3F86: 03 00        SLO  ($00,X)
3F88: 1F 7C F0     SLO  $F07C,X
3F8B: C0 C0        CPY  #$C0
3F8D: C0 C0        CPY  #$C0
3F8F: 00           BRK  
3F90: 7F 7F 01     RRA  $017F,X
3F93: 07 1F        SLO  $1F
3F95: 7F 7F 00     RRA  $007F,X
3F98: FE FE F8     INC  $F8FE,X
3F9B: E0 80        CPX  #$80
3F9D: FE FE 00     INC  $00FE,X
3FA0: 04 04        NOP  $04
3FA2: 04 0C        NOP  $0C
3FA4: 0C 0C 0C     NOP  $0C0C
3FA7: 1C 20 20     NOP  $2020,X
3FAA: 20 30 30     JSR  $3030
3FAD: 30 30        BMI  $3FDF
3FAF: 38           SEC  
3FB0: 18           CLC  
3FB1: 18           CLC  
3FB2: 38           SEC  
3FB3: 30 33        BMI  $3FE8
3FB5: 61 60        ADC  ($60,X)
3FB7: 80 18        NOP  #$18
3FB9: 18           CLC  
3FBA: 1C 0C CC     NOP  $CC0C,X
3FBD: 86 06        STX  $06
3FBF: 01 10        ORA  ($10,X)
3FC1: 18           CLC  
3FC2: 0C 0C 0E     NOP  $0E0C
3FC5: 06 07        ASL  $07
3FC7: 07 00        SLO  $00
3FC9: 00           BRK  
3FCA: 00           BRK  
3FCB: 00           BRK  
3FCC: 00           BRK  
3FCD: 00           BRK  
3FCE: 00           BRK  
3FCF: 00           BRK  
3FD0: 07 07        SLO  $07
3FD2: 07 0E        SLO  $0E
3FD4: 0E 0E 1C     ASL  $1C0E
3FD7: 11 00        ORA  ($00),Y
3FD9: 00           BRK  
3FDA: 00           BRK  
3FDB: 00           BRK  
3FDC: 00           BRK  
3FDD: 78           SEI  
3FDE: CC 02 01     CPY  $0102
3FE1: 00           BRK  
3FE2: 00           BRK  
3FE3: FF FF 00     ISB  $00FF,X
3FE6: 00           BRK  
3FE7: 01 C0        ORA  ($C0,X)
3FE9: 70 1C        BVS  $4007
3FEB: FF FF 1C     ISB  $1CFF,X
3FEE: 70 C0        BVS  $3FB0
3FF0: 00           BRK  
3FF1: 00           BRK  
3FF2: 00           BRK  
3FF3: 7E 00 00     ROR  $0000,X
3FF6: 00           BRK  
3FF7: 00           BRK  
3FF8: 00           BRK  
3FF9: 00           BRK  
3FFA: 00           BRK  
3FFB: 00           BRK  
3FFC: 00           BRK  
3FFD: 00           BRK  
3FFE: 00           BRK  
3FFF: 00           BRK  
