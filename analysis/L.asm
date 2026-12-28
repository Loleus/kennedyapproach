3800: 3C           ???  
3801: 66 6E        ROR  $6E
3803: 6E 60 62     ROR  $6260
3806: 3C           ???  
3807: 00           BRK  
3808: 18           CLC  
3809: 3C           ???  
380A: 66 7E        ROR  $7E
380C: 66 66        ROR  $66
380E: 66 00        ROR  $00
3810: 7C           ???  
3811: 66 66        ROR  $66
3813: 7C           ???  
3814: 66 66        ROR  $66
3816: 7C           ???  
3817: 00           BRK  
3818: 3C           ???  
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
3838: 3C           ???  
3839: 66 60        ROR  $60
383B: 6E 66 66     ROR  $6666
383E: 3C           ???  
383F: 00           BRK  
3840: 66 66        ROR  $66
3842: 66 7E        ROR  $7E
3844: 66 66        ROR  $66
3846: 66 00        ROR  $00
3848: 3C           ???  
3849: 18           CLC  
384A: 18           CLC  
384B: 18           CLC  
384C: 18           CLC  
384D: 18           CLC  
384E: 3C           ???  
384F: 00           BRK  
3850: 1E 0C 0C     ASL  $0C0C,X
3853: 0C           ???  
3854: 0C           ???  
3855: 6C 38 00     JMP  ($0038)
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
3869: 77           ???  
386A: 7F           ???  
386B: 6B           ???  
386C: 63           ???  
386D: 63           ???  
386E: 63           ???  
386F: 00           BRK  
3870: 66 76        ROR  $76
3872: 7E 7E 6E     ROR  $6E7E,X
3875: 66 66        ROR  $66
3877: 00           BRK  
3878: 3C           ???  
3879: 66 66        ROR  $66
387B: 66 66        ROR  $66
387D: 66 3C        ROR  $3C
387F: 00           BRK  
3880: 7C           ???  
3881: 66 66        ROR  $66
3883: 7C           ???  
3884: 60           RTS  
3885: 60           RTS  
3886: 60           RTS  
3887: 00           BRK  
3888: 3C           ???  
3889: 66 66        ROR  $66
388B: 66 66        ROR  $66
388D: 3C           ???  
388E: 0E 00 7C     ASL  $7C00
3891: 66 66        ROR  $66
3893: 7C           ???  
3894: 78           SEI  
3895: 6C 66 00     JMP  ($0066)
3898: 3C           ???  
3899: 66 60        ROR  $60
389B: 3C           ???  
389C: 06 66        ASL  $66
389E: 3C           ???  
389F: 00           BRK  
38A0: 7E 18 18     ROR  $1818,X
38A3: 18           CLC  
38A4: 18           CLC  
38A5: 18           CLC  
38A6: 18           CLC  
38A7: 00           BRK  
38A8: 66 66        ROR  $66
38AA: 66 66        ROR  $66
38AC: 66 66        ROR  $66
38AE: 3C           ???  
38AF: 00           BRK  
38B0: 66 66        ROR  $66
38B2: 66 66        ROR  $66
38B4: 66 3C        ROR  $3C
38B6: 18           CLC  
38B7: 00           BRK  
38B8: 63           ???  
38B9: 63           ???  
38BA: 63           ???  
38BB: 6B           ???  
38BC: 7F           ???  
38BD: 77           ???  
38BE: 63           ???  
38BF: 00           BRK  
38C0: 66 66        ROR  $66
38C2: 3C           ???  
38C3: 18           CLC  
38C4: 3C           ???  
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
38E1: 07           ???  
38E2: 07           ???  
38E3: 0E 0E 0E     ASL  $0E0E
38E6: 1C           ???  
38E7: 11 E0        ORA  ($E0),Y
38E9: E0 E0        CPX  #$E0
38EB: E0 70        CPX  #$70
38ED: 70 38        BVS  $3927
38EF: 0C           ???  
38F0: 00           BRK  
38F1: 18           CLC  
38F2: 3C           ???  
38F3: 7E 18 18     ROR  $1818,X
38F6: 18           CLC  
38F7: 18           CLC  
38F8: 00           BRK  
38F9: 10 30        BPL  $392B
38FB: 7F           ???  
38FC: 7F           ???  
38FD: 30 10        BMI  $390F
38FF: 00           BRK  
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
391A: FF           ???  
391B: 66 FF        ROR  $FF
391D: 66 66        ROR  $66
391F: 00           BRK  
3920: 18           CLC  
3921: 3E 60 3C     ROL  $3C60,X
3924: 06 7C        ASL  $7C
3926: 18           CLC  
3927: 00           BRK  
3928: 62           ???  
3929: 66 0C        ROR  $0C
392B: 18           CLC  
392C: 30 66        BMI  $3994
392E: 46 00        LSR  $00
3930: 3C           ???  
3931: 66 3C        ROR  $3C
3933: 38           SEC  
3934: 67           ???  
3935: 66 3F        ROR  $3F
3937: 00           BRK  
3938: 06 0C        ASL  $0C
393A: 18           CLC  
393B: 00           BRK  
393C: 00           BRK  
393D: 00           BRK  
393E: 00           BRK  
393F: 00           BRK  
3940: 0C           ???  
3941: 18           CLC  
3942: 30 30        BMI  $3974
3944: 30 18        BMI  $395E
3946: 0C           ???  
3947: 00           BRK  
3948: 30 18        BMI  $3962
394A: 0C           ???  
394B: 0C           ???  
394C: 0C           ???  
394D: 18           CLC  
394E: 30 00        BMI  $3950
3950: 00           BRK  
3951: 66 3C        ROR  $3C
3953: FF           ???  
3954: 3C           ???  
3955: 66 00        ROR  $00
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
397B: FF           ???  
397C: 00           BRK  
397D: 00           BRK  
397E: 00           BRK  
397F: 00           BRK  
3980: 3C           ???  
3981: 66 6E        ROR  $6E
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
3993: 0C           ???  
3994: 30 60        BMI  $39F6
3996: 7E 00 3C     ROR  $3C00,X
3999: 66 06        ROR  $06
399B: 1C           ???  
399C: 06 66        ASL  $66
399E: 3C           ???  
399F: 00           BRK  
39A0: 06 0E        ASL  $0E
39A2: 1E 66 7F     ASL  $7F66,X
39A5: 06 06        ASL  $06
39A7: 00           BRK  
39A8: 7E 60 7C     ROR  $7C60,X
39AB: 06 06        ASL  $06
39AD: 66 3C        ROR  $3C
39AF: 00           BRK  
39B0: 3C           ???  
39B1: 66 60        ROR  $60
39B3: 7C           ???  
39B4: 66 66        ROR  $66
39B6: 3C           ???  
39B7: 00           BRK  
39B8: 7E 66 0C     ROR  $0C66,X
39BB: 18           CLC  
39BC: 18           CLC  
39BD: 18           CLC  
39BE: 18           CLC  
39BF: 00           BRK  
39C0: 3C           ???  
39C1: 66 66        ROR  $66
39C3: 3C           ???  
39C4: 66 66        ROR  $66
39C6: 3C           ???  
39C7: 00           BRK  
39C8: 3C           ???  
39C9: 66 66        ROR  $66
39CB: 3E 06 66     ROL  $6606,X
39CE: 3C           ???  
39CF: 00           BRK  
39D0: 00           BRK  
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
39F2: 0C           ???  
39F3: 06 0C        ASL  $0C
39F5: 18           CLC  
39F6: 70 00        BVS  $39F8
39F8: 3C           ???  
39F9: 66 06        ROR  $06
39FB: 0C           ???  
39FC: 18           CLC  
39FD: 00           BRK  
39FE: 18           CLC  
39FF: 00           BRK  
3A00: 00           BRK  
3A01: 7C           ???  
3A02: 7C           ???  
3A03: 7C           ???  
3A04: 7D 7F 7F     ADC  $7F7F,X
3A07: 7F           ???  
3A08: 00           BRK  
3A09: 3E 7C F8     ROL  $F87C,X
3A0C: F0 E0        BEQ  $39EE
3A0E: C0 80        CPY  #$80
3A10: 7F           ???  
3A11: 7F           ???  
3A12: 7F           ???  
3A13: 7D 7C 7C     ADC  $7C7C,X
3A16: 7C           ???  
3A17: 00           BRK  
3A18: 80           ???  
3A19: C0 E0        CPY  #$E0
3A1B: F0 F8        BEQ  $3A15
3A1D: 7C           ???  
3A1E: 3E 00 00     ROL  $0000,X
3A21: 7F           ???  
3A22: 7F           ???  
3A23: 7F           ???  
3A24: 7C           ???  
3A25: 7C           ???  
3A26: 7F           ???  
3A27: 7F           ???  
3A28: 00           BRK  
3A29: FE FE FE     INC  $FEFE,X
3A2C: 00           BRK  
3A2D: 00           BRK  
3A2E: FE FE 7F     INC  $7FFE,X
3A31: 7C           ???  
3A32: 7C           ???  
3A33: 7C           ???  
3A34: 7F           ???  
3A35: 7F           ???  
3A36: 7F           ???  
3A37: 00           BRK  
3A38: FE 00 00     INC  $0000,X
3A3B: 00           BRK  
3A3C: FE FE FE     INC  $FEFE,X
3A3F: 00           BRK  
3A40: 00           BRK  
3A41: 7C           ???  
3A42: 7E 7F 7F     ROR  $7F7F,X
3A45: 7F           ???  
3A46: 7F           ???  
3A47: 7F           ???  
3A48: 00           BRK  
3A49: 3E 3E 3E     ROL  $3E3E,X
3A4C: BE FE FE     LDX  $FEFE,Y
3A4F: FE 7C 7C     INC  $7C7C,X
3A52: 7C           ???  
3A53: 7C           ???  
3A54: 7C           ???  
3A55: 7C           ???  
3A56: 7C           ???  
3A57: 00           BRK  
3A58: FE 7E 3E     INC  $3E7E,X
3A5B: 3E 3E 3E     ROL  $3E3E,X
3A5E: 3E 00 00     ROL  $0000,X
3A61: 7F           ???  
3A62: 7F           ???  
3A63: 7F           ???  
3A64: 7C           ???  
3A65: 7C           ???  
3A66: 7C           ???  
3A67: 7C           ???  
3A68: 00           BRK  
3A69: F0 FC        BEQ  $3A67
3A6B: FE 7E 3E     INC  $3E7E,X
3A6E: 3E 3E 7C     ROL  $7C3E,X
3A71: 7C           ???  
3A72: 7C           ???  
3A73: 7C           ???  
3A74: 7F           ???  
3A75: 7F           ???  
3A76: 7F           ???  
3A77: 00           BRK  
3A78: 3E 3E 3E     ROL  $3E3E,X
3A7B: 7E FE FC     ROR  $FCFE,X
3A7E: F0 00        BEQ  $3A80
3A80: 0F           ???  
3A81: 3F           ???  
3A82: 7C           ???  
3A83: 78           SEI  
3A84: 7C           ???  
3A85: 3F           ???  
3A86: 0F           ???  
3A87: 00           BRK  
3A88: F0 FC        BEQ  $3A86
3A8A: 3E 1E 3E     ROL  $3E1E,X
3A8D: FC           ???  
3A8E: F0 00        BEQ  $3A90
3A90: 03           ???  
3A91: 0F           ???  
3A92: 03           ???  
3A93: 03           ???  
3A94: 03           ???  
3A95: 7F           ???  
3A96: 7F           ???  
3A97: 00           BRK  
3A98: E0 E0        CPX  #$E0
3A9A: E0 E0        CPX  #$E0
3A9C: E0 FE        CPX  #$FE
3A9E: FE 00 7F     INC  $7F00,X
3AA1: 7F           ???  
3AA2: 00           BRK  
3AA3: 3F           ???  
3AA4: 7C           ???  
3AA5: 7F           ???  
3AA6: 7F           ???  
3AA7: 00           BRK  
3AA8: FC           ???  
3AA9: FE 3E FC     INC  $FC3E,X
3AAC: 00           BRK  
3AAD: FE FE 00     INC  $00FE,X
3AB0: 3F           ???  
3AB1: 7F           ???  
3AB2: 00           BRK  
3AB3: 3F           ???  
3AB4: 00           BRK  
3AB5: 7F           ???  
3AB6: 3F           ???  
3AB7: 00           BRK  
3AB8: FC           ???  
3AB9: FE 3E FC     INC  $FC3E,X
3ABC: 3E FE FC     ROL  $FCFE,X
3ABF: 00           BRK  
3AC0: 7C           ???  
3AC1: 7C           ???  
3AC2: 7C           ???  
3AC3: 7F           ???  
3AC4: 00           BRK  
3AC5: 00           BRK  
3AC6: 00           BRK  
3AC7: 00           BRK  
3AC8: F8           SED  
3AC9: F8           SED  
3ACA: F8           SED  
3ACB: FE F8 F8     INC  $F8F8,X
3ACE: F8           SED  
3ACF: 00           BRK  
3AD0: 7F           ???  
3AD1: 7F           ???  
3AD2: 78           SEI  
3AD3: 7F           ???  
3AD4: 00           BRK  
3AD5: 7F           ???  
3AD6: 3F           ???  
3AD7: 00           BRK  
3AD8: FC           ???  
3AD9: FE 00 FC     INC  $FC00,X
3ADC: 1E FE FC     ASL  $FCFE,X
3ADF: 00           BRK  
3AE0: 0F           ???  
3AE1: 3F           ???  
3AE2: 78           SEI  
3AE3: 7F           ???  
3AE4: 78           SEI  
3AE5: 3F           ???  
3AE6: 0F           ???  
3AE7: 00           BRK  
3AE8: F0 FC        BEQ  $3AE6
3AEA: 00           BRK  
3AEB: FC           ???  
3AEC: 1E FE F8     ASL  $F8FE,X
3AEF: 00           BRK  
3AF0: 7F           ???  
3AF1: 7F           ???  
3AF2: 7C           ???  
3AF3: 00           BRK  
3AF4: 01 03        ORA  ($03,X)
3AF6: 07           ???  
3AF7: 00           BRK  
3AF8: FE FC 78     INC  $78FC,X
3AFB: F0 E0        BEQ  $3ADD
3AFD: C0 80        CPY  #$80
3AFF: 00           BRK  
3B00: 1F           ???  
3B01: 3F           ???  
3B02: 3C           ???  
3B03: 1F           ???  
3B04: 3C           ???  
3B05: 3F           ???  
3B06: 1F           ???  
3B07: 00           BRK  
3B08: F8           SED  
3B09: FC           ???  
3B0A: 3C           ???  
3B0B: F8           SED  
3B0C: 3C           ???  
3B0D: FC           ???  
3B0E: F8           SED  
3B0F: 00           BRK  
3B10: 1F           ???  
3B11: 7F           ???  
3B12: 78           SEI  
3B13: 3F           ???  
3B14: 00           BRK  
3B15: 3F           ???  
3B16: 0F           ???  
3B17: 00           BRK  
3B18: F0 FC        BEQ  $3B16
3B1A: 1E FE 1E     ASL  $1EFE,X
3B1D: FC           ???  
3B1E: F0 00        BEQ  $3B20
3B20: 00           BRK  
3B21: F8           SED  
3B22: 7C           ???  
3B23: 3E 1F 0F     ROL  $0F1F,X
3B26: 07           ???  
3B27: 07           ???  
3B28: 00           BRK  
3B29: 3E 7C F8     ROL  $F87C,X
3B2C: F0 E0        BEQ  $3B0E
3B2E: C0 C0        CPY  #$C0
3B30: 07           ???  
3B31: 07           ???  
3B32: 07           ???  
3B33: 07           ???  
3B34: 07           ???  
3B35: 07           ???  
3B36: 07           ???  
3B37: 00           BRK  
3B38: C0 C0        CPY  #$C0
3B3A: C0 C0        CPY  #$C0
3B3C: C0 C0        CPY  #$C0
3B3E: C0 00        CPY  #$00
3B40: 00           BRK  
3B41: 0F           ???  
3B42: 3F           ???  
3B43: 7F           ???  
3B44: 7E 7C 7C     ROR  $7C7C,X
3B47: 7F           ???  
3B48: 00           BRK  
3B49: F0 FC        BEQ  $3B47
3B4B: FE 7E 3E     INC  $3E7E,X
3B4E: 3E FE 7F     ROL  $7FFE,X
3B51: 7F           ???  
3B52: 7C           ???  
3B53: 7C           ???  
3B54: 7C           ???  
3B55: 7C           ???  
3B56: 7C           ???  
3B57: 00           BRK  
3B58: FE FE 3E     INC  $3EFE,X
3B5B: 3E 3E 3E     ROL  $3E3E,X
3B5E: 3E 00 00     ROL  $0000,X
3B61: 3F           ???  
3B62: 3F           ???  
3B63: 3F           ???  
3B64: 3F           ???  
3B65: 3E 3E 3F     ROL  $3F3E,X
3B68: 00           BRK  
3B69: F0 FC        BEQ  $3B67
3B6B: FE 7E 3E     INC  $3E7E,X
3B6E: 3E FE 3F     ROL  $3FFE,X
3B71: 3F           ???  
3B72: 3E 3E 3E     ROL  $3E3E,X
3B75: 3E 3E 00     ROL  $003E,X
3B78: FC           ???  
3B79: F0 00        BEQ  $3B7B
3B7B: 00           BRK  
3B7C: 00           BRK  
3B7D: 00           BRK  
3B7E: 00           BRK  
3B7F: 00           BRK  
3B80: 00           BRK  
3B81: 3F           ???  
3B82: 3F           ???  
3B83: 3F           ???  
3B84: 3F           ???  
3B85: 3E 3E 3F     ROL  $3F3E,X
3B88: 00           BRK  
3B89: F0 FC        BEQ  $3B87
3B8B: FE 7E 3E     INC  $3E7E,X
3B8E: 3E FE 3F     ROL  $3FFE,X
3B91: 3F           ???  
3B92: 3F           ???  
3B93: 3E 3E 3E     ROL  $3E3E,X
3B96: 3E 00 FC     ROL  $FC00,X
3B99: F0 F0        BEQ  $3B8B
3B9B: F8           SED  
3B9C: 7C           ???  
3B9D: 3E 1F 00     ROL  $001F,X
3BA0: 00           BRK  
3BA1: 0F           ???  
3BA2: 3F           ???  
3BA3: 7F           ???  
3BA4: 7E 7C 7C     ROR  $7C7C,X
3BA7: 7C           ???  
3BA8: 00           BRK  
3BA9: F0 FC        BEQ  $3BA7
3BAB: FE 7E 3E     INC  $3E7E,X
3BAE: 3E 3E 7C     ROL  $7C3E,X
3BB1: 7C           ???  
3BB2: 7C           ???  
3BB3: 7E 7F 3F     ROR  $3F7F,X
3BB6: 0F           ???  
3BB7: 00           BRK  
3BB8: 3E 3E 3E     ROL  $3E3E,X
3BBB: 7E FE FC     ROR  $FCFE,X
3BBE: F0 00        BEQ  $3BC0
3BC0: 00           BRK  
3BC1: 0F           ???  
3BC2: 3F           ???  
3BC3: 7F           ???  
3BC4: 7E 7C 7C     ROR  $7C7C,X
3BC7: 7C           ???  
3BC8: 00           BRK  
3BC9: F0 FC        BEQ  $3BC7
3BCB: FE 7E 3E     INC  $3E7E,X
3BCE: 00           BRK  
3BCF: 00           BRK  
3BD0: 7C           ???  
3BD1: 7C           ???  
3BD2: 7C           ???  
3BD3: 7E 7F 3F     ROR  $3F7F,X
3BD6: 0F           ???  
3BD7: 00           BRK  
3BD8: 00           BRK  
3BD9: 00           BRK  
3BDA: 3E 7E FE     ROL  $FE7E,X
3BDD: FC           ???  
3BDE: F0 00        BEQ  $3BE0
3BE0: 0F           ???  
3BE1: 0F           ???  
3BE2: 0F           ???  
3BE3: 0F           ???  
3BE4: 00           BRK  
3BE5: 00           BRK  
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
3BFC: 0F           ???  
3BFD: 0F           ???  
3BFE: 0F           ???  
3BFF: 0F           ???  
3C00: 00           BRK  
3C01: 7C           ???  
3C02: 7C           ???  
3C03: 7C           ???  
3C04: 7D 7F 7F     ADC  $7F7F,X
3C07: 7F           ???  
3C08: 00           BRK  
3C09: 3E 7C F8     ROL  $F87C,X
3C0C: F0 E0        BEQ  $3BEE
3C0E: C0 80        CPY  #$80
3C10: 00           BRK  
3C11: 7F           ???  
3C12: 7F           ???  
3C13: 7F           ???  
3C14: 7C           ???  
3C15: 7C           ???  
3C16: 7F           ???  
3C17: 7F           ???  
3C18: 00           BRK  
3C19: FE FE FE     INC  $FEFE,X
3C1C: 00           BRK  
3C1D: 00           BRK  
3C1E: FE FE 00     INC  $00FE,X
3C21: 7C           ???  
3C22: 7E 7F 7F     ROR  $7F7F,X
3C25: 7F           ???  
3C26: 7F           ???  
3C27: 7F           ???  
3C28: 00           BRK  
3C29: 3E 3E 3E     ROL  $3E3E,X
3C2C: BE FE FE     LDX  $FEFE,Y
3C2F: FE 00 7F     INC  $7F00,X
3C32: 7F           ???  
3C33: 7F           ???  
3C34: 7C           ???  
3C35: 7C           ???  
3C36: 7C           ???  
3C37: 7C           ???  
3C38: 00           BRK  
3C39: F0 FC        BEQ  $3C37
3C3B: FE 7E 3E     INC  $3E7E,X
3C3E: 3E 3E 00     ROL  $003E,X
3C41: F8           SED  
3C42: 7C           ???  
3C43: 3E 1F 0F     ROL  $0F1F,X
3C46: 07           ???  
3C47: 07           ???  
3C48: 00           BRK  
3C49: 3E 7C F8     ROL  $F87C,X
3C4C: F0 E0        BEQ  $3C2E
3C4E: C0 C0        CPY  #$C0
3C50: 00           BRK  
3C51: 0F           ???  
3C52: 3F           ???  
3C53: 7F           ???  
3C54: 7E 7C 7C     ROR  $7C7C,X
3C57: 7F           ???  
3C58: 00           BRK  
3C59: F0 FC        BEQ  $3C57
3C5B: FE 7E 3E     INC  $3E7E,X
3C5E: 3E FE 00     ROL  $00FE,X
3C61: 3F           ???  
3C62: 3F           ???  
3C63: 3F           ???  
3C64: 3E 3E 3E     ROL  $3E3E,X
3C67: 3F           ???  
3C68: 00           BRK  
3C69: F0 FC        BEQ  $3C67
3C6B: FE 3E 3E     INC  $3E3E,X
3C6E: 3E FE 00     ROL  $00FE,X
3C71: 3F           ???  
3C72: 3F           ???  
3C73: 3F           ???  
3C74: 3E 3E 3E     ROL  $3E3E,X
3C77: 3F           ???  
3C78: 00           BRK  
3C79: F0 FC        BEQ  $3C77
3C7B: FE 3E 3E     INC  $3E3E,X
3C7E: 3E FE 7F     ROL  $7FFE,X
3C81: 7F           ???  
3C82: 7F           ???  
3C83: 7D 7C 7C     ADC  $7C7C,X
3C86: 7C           ???  
3C87: 00           BRK  
3C88: 80           ???  
3C89: C0 E0        CPY  #$E0
3C8B: F0 F8        BEQ  $3C85
3C8D: 7C           ???  
3C8E: 3E 00 7F     ROL  $7F00,X
3C91: 7C           ???  
3C92: 7C           ???  
3C93: 7C           ???  
3C94: 7F           ???  
3C95: 7F           ???  
3C96: 7F           ???  
3C97: 00           BRK  
3C98: FE 00 00     INC  $0000,X
3C9B: 00           BRK  
3C9C: FE FE FE     INC  $FEFE,X
3C9F: 00           BRK  
3CA0: 7C           ???  
3CA1: 7C           ???  
3CA2: 7C           ???  
3CA3: 7C           ???  
3CA4: 7C           ???  
3CA5: 7C           ???  
3CA6: 7C           ???  
3CA7: 00           BRK  
3CA8: FE 7E 3E     INC  $3E7E,X
3CAB: 3E 3E 3E     ROL  $3E3E,X
3CAE: 3E 00 7C     ROL  $7C00,X
3CB1: 7C           ???  
3CB2: 7C           ???  
3CB3: 7C           ???  
3CB4: 7F           ???  
3CB5: 7F           ???  
3CB6: 7F           ???  
3CB7: 00           BRK  
3CB8: 3E 3E 3E     ROL  $3E3E,X
3CBB: 7E FE FC     ROR  $FCFE,X
3CBE: F0 00        BEQ  $3CC0
3CC0: 07           ???  
3CC1: 07           ???  
3CC2: 07           ???  
3CC3: 07           ???  
3CC4: 07           ???  
3CC5: 07           ???  
3CC6: 07           ???  
3CC7: 00           BRK  
3CC8: C0 C0        CPY  #$C0
3CCA: C0 C0        CPY  #$C0
3CCC: C0 C0        CPY  #$C0
3CCE: C0 00        CPY  #$00
3CD0: 7F           ???  
3CD1: 7F           ???  
3CD2: 7C           ???  
3CD3: 7C           ???  
3CD4: 7C           ???  
3CD5: 7C           ???  
3CD6: 7C           ???  
3CD7: 00           BRK  
3CD8: FE FE 3E     INC  $3EFE,X
3CDB: 3E 3E 3E     ROL  $3E3E,X
3CDE: 3E 00 3F     ROL  $3F00,X
3CE1: 3F           ???  
3CE2: 3E 3E 3E     ROL  $3E3E,X
3CE5: 3E 3E 00     ROL  $003E,X
3CE8: FC           ???  
3CE9: F0 00        BEQ  $3CEB
3CEB: 00           BRK  
3CEC: 00           BRK  
3CED: 00           BRK  
3CEE: 00           BRK  
3CEF: 00           BRK  
3CF0: 3F           ???  
3CF1: 3F           ???  
3CF2: 3F           ???  
3CF3: 3E 3E 3E     ROL  $3E3E,X
3CF6: 3E 00 FC     ROL  $FC00,X
3CF9: F0 F0        BEQ  $3CEB
3CFB: F8           SED  
3CFC: 7C           ???  
3CFD: 3E 1F 00     ROL  $001F,X
3D00: 00           BRK  
3D01: 00           BRK  
3D02: 00           BRK  
3D03: 00           BRK  
3D04: 00           BRK  
3D05: 00           BRK  
3D06: 00           BRK  
3D07: FF           ???  
3D08: 00           BRK  
3D09: F0 FC        BEQ  $3D07
3D0B: FE 7E 3E     INC  $3E7E,X
3D0E: 3E 3E 00     ROL  $003E,X
3D11: 0F           ???  
3D12: 3F           ???  
3D13: 7F           ???  
3D14: 7E 7C 7C     ROR  $7C7C,X
3D17: 7C           ???  
3D18: 00           BRK  
3D19: F0 FC        BEQ  $3D17
3D1B: FE 7E 3E     INC  $3E7E,X
3D1E: 00           BRK  
3D1F: 00           BRK  
3D20: 00           BRK  
3D21: 0F           ???  
3D22: 3F           ???  
3D23: 7F           ???  
3D24: 7E 7C 7C     ROR  $7C7C,X
3D27: 7C           ???  
3D28: 00           BRK  
3D29: F0 FC        BEQ  $3D27
3D2B: FE 7E 3E     INC  $3E7E,X
3D2E: 00           BRK  
3D2F: 00           BRK  
3D30: 00           BRK  
3D31: 7C           ???  
3D32: 7C           ???  
3D33: 7C           ???  
3D34: 7C           ???  
3D35: 7C           ???  
3D36: 7F           ???  
3D37: 7F           ???  
3D38: 00           BRK  
3D39: 3E 3E 3E     ROL  $3E3E,X
3D3C: 3E 3E FE     ROL  $FE3E,X
3D3F: FE 00 00     INC  $0000,X
3D42: 00           BRK  
3D43: 00           BRK  
3D44: FF           ???  
3D45: 00           BRK  
3D46: 00           BRK  
3D47: 00           BRK  
3D48: 00           BRK  
3D49: 00           BRK  
3D4A: 00           BRK  
3D4B: 00           BRK  
3D4C: 07           ???  
3D4D: 08           PHP  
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
3D66: 33           ???  
3D67: 33           ???  
3D68: 66 66        ROR  $66
3D6A: 66 00        ROR  $00
3D6C: 00           BRK  
3D6D: 00           BRK  
3D6E: 00           BRK  
3D6F: 00           BRK  
3D70: AF           ???  
3D71: BF           ???  
3D72: BE BF BE     LDX  $BEBF,Y
3D75: BF           ???  
3D76: AF           ???  
3D77: AA           TAX  
3D78: FE FF AA     INC  $AAFF,X
3D7B: FE AA FF     INC  $FFAA,X
3D7E: FE AA 7C     INC  $7CAA,X
3D81: 7C           ???  
3D82: 7C           ???  
3D83: 7E 7F 3F     ROR  $3F7F,X
3D86: 0F           ???  
3D87: 00           BRK  
3D88: 3E 3E 3E     ROL  $3E3E,X
3D8B: 7E FE FC     ROR  $FCFE,X
3D8E: F0 00        BEQ  $3D90
3D90: 7C           ???  
3D91: 7C           ???  
3D92: 7C           ???  
3D93: 7E 7F 3F     ROR  $3F7F,X
3D96: 0F           ???  
3D97: 00           BRK  
3D98: 00           BRK  
3D99: 00           BRK  
3D9A: 3E 7E FE     ROL  $FE7E,X
3D9D: FC           ???  
3D9E: F0 00        BEQ  $3DA0
3DA0: 7C           ???  
3DA1: 7C           ???  
3DA2: 7C           ???  
3DA3: 7E 7F 3F     ROR  $3F7F,X
3DA6: 0F           ???  
3DA7: 00           BRK  
3DA8: 00           BRK  
3DA9: 00           BRK  
3DAA: 3E 7E FE     ROL  $FE7E,X
3DAD: FC           ???  
3DAE: F0 00        BEQ  $3DB0
3DB0: 7F           ???  
3DB1: 7C           ???  
3DB2: 7C           ???  
3DB3: 7C           ???  
3DB4: 7C           ???  
3DB5: 7C           ???  
3DB6: 7C           ???  
3DB7: 00           BRK  
3DB8: FE 3E 3E     INC  $3E3E,X
3DBB: 3E 3E 3E     ROL  $3E3E,X
3DBE: 3E 00 08     ROL  $0800,X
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
3DCC: 07           ???  
3DCD: 00           BRK  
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
3DE0: 33           ???  
3DE1: 33           ???  
3DE2: 3F           ???  
3DE3: 03           ???  
3DE4: 03           ???  
3DE5: 3F           ???  
3DE6: 00           BRK  
3DE7: 00           BRK  
3DE8: 00           BRK  
3DE9: 00           BRK  
3DEA: 00           BRK  
3DEB: 00           BRK  
3DEC: 00           BRK  
3DED: 00           BRK  
3DEE: 00           BRK  
3DEF: 00           BRK  
3DF0: BE BE BF     LDX  $BFBE,Y
3DF3: AF           ???  
3DF4: AB           ???  
3DF5: AB           ???  
3DF6: AB           ???  
3DF7: AA           TAX  
3DF8: BE BE FE     LDX  $FEBE,Y
3DFB: FA           ???  
3DFC: EA           NOP  
3DFD: EA           NOP  
3DFE: EA           NOP  
3DFF: AA           TAX  
3E00: 0F           ???  
3E01: 3F           ???  
3E02: 7C           ???  
3E03: 7F           ???  
3E04: 7C           ???  
3E05: 7C           ???  
3E06: 7C           ???  
3E07: 00           BRK  
3E08: F0 FC        BEQ  $3E06
3E0A: 3E FE 3E     ROL  $3EFE,X
3E0D: 3E 3E 00     ROL  $003E,X
3E10: 7F           ???  
3E11: 7F           ???  
3E12: 7C           ???  
3E13: 7F           ???  
3E14: 7C           ???  
3E15: 7F           ???  
3E16: 7F           ???  
3E17: 00           BRK  
3E18: FC           ???  
3E19: FE 3E FC     INC  $FC3E,X
3E1C: 3E FE FC     ROL  $FCFE,X
3E1F: 00           BRK  
3E20: 0F           ???  
3E21: 3F           ???  
3E22: 7C           ???  
3E23: 7C           ???  
3E24: 7C           ???  
3E25: 3F           ???  
3E26: 0F           ???  
3E27: 00           BRK  
3E28: F0 FC        BEQ  $3E26
3E2A: 3E 00 3E     ROL  $3E00,X
3E2D: FC           ???  
3E2E: F0 00        BEQ  $3E30
3E30: 7F           ???  
3E31: 7F           ???  
3E32: 7C           ???  
3E33: 7C           ???  
3E34: 7C           ???  
3E35: 7F           ???  
3E36: 7F           ???  
3E37: 00           BRK  
3E38: F0 FC        BEQ  $3E36
3E3A: 3E 1E 3E     ROL  $3E1E,X
3E3D: FC           ???  
3E3E: F0 00        BEQ  $3E40
3E40: 7F           ???  
3E41: 7F           ???  
3E42: 7C           ???  
3E43: 7F           ???  
3E44: 7C           ???  
3E45: 7F           ???  
3E46: 7F           ???  
3E47: 00           BRK  
3E48: FE FE 00     INC  $00FE,X
3E4B: FC           ???  
3E4C: 00           BRK  
3E4D: FE FE 00     INC  $00FE,X
3E50: 7F           ???  
3E51: 7F           ???  
3E52: 7C           ???  
3E53: 7F           ???  
3E54: 7C           ???  
3E55: 7C           ???  
3E56: 7C           ???  
3E57: 00           BRK  
3E58: FE FE 00     INC  $00FE,X
3E5B: FC           ???  
3E5C: 00           BRK  
3E5D: 00           BRK  
3E5E: 00           BRK  
3E5F: 00           BRK  
3E60: 0F           ???  
3E61: 3F           ???  
3E62: 7C           ???  
3E63: 7C           ???  
3E64: 7C           ???  
3E65: 3F           ???  
3E66: 0F           ???  
3E67: 00           BRK  
3E68: F8           SED  
3E69: FE 00 FE     INC  $FE00,X
3E6C: 06 FE        ASL  $FE
3E6E: FC           ???  
3E6F: 00           BRK  
3E70: 7C           ???  
3E71: 7C           ???  
3E72: 7C           ???  
3E73: 7F           ???  
3E74: 7C           ???  
3E75: 7C           ???  
3E76: 7C           ???  
3E77: 00           BRK  
3E78: 3E 3E 3E     ROL  $3E3E,X
3E7B: FE 3E 3E     INC  $3E3E,X
3E7E: 3E 00 3F     ROL  $3F00,X
3E81: 3F           ???  
3E82: 03           ???  
3E83: 03           ???  
3E84: 03           ???  
3E85: 3F           ???  
3E86: 3F           ???  
3E87: 00           BRK  
3E88: FC           ???  
3E89: FC           ???  
3E8A: C0 C0        CPY  #$C0
3E8C: C0 FC        CPY  #$FC
3E8E: FC           ???  
3E8F: 00           BRK  
3E90: 00           BRK  
3E91: 00           BRK  
3E92: 00           BRK  
3E93: 00           BRK  
3E94: 7C           ???  
3E95: 3F           ???  
3E96: 0F           ???  
3E97: 00           BRK  
3E98: 3E 3E 3E     ROL  $3E3E,X
3E9B: 3E 3E FC     ROL  $FC3E,X
3E9E: F0 00        BEQ  $3EA0
3EA0: 7C           ???  
3EA1: 7C           ???  
3EA2: 7C           ???  
3EA3: 7F           ???  
3EA4: 7F           ???  
3EA5: 7C           ???  
3EA6: 7C           ???  
3EA7: 00           BRK  
3EA8: 3E 78 E0     ROL  $E078,X
3EAB: C0 E0        CPY  #$E0
3EAD: 78           SEI  
3EAE: 3E 00 7C     ROL  $7C00,X
3EB1: 7C           ???  
3EB2: 7C           ???  
3EB3: 7C           ???  
3EB4: 7C           ???  
3EB5: 7F           ???  
3EB6: 7F           ???  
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
3ECB: 9E           ???  
3ECC: 1E 1E 1E     ASL  $1E1E,X
3ECF: 00           BRK  
3ED0: 7C           ???  
3ED1: 7E 7F 79     ROR  $797F,X
3ED4: 78           SEI  
3ED5: 78           SEI  
3ED6: 78           SEI  
3ED7: 00           BRK  
3ED8: 1E 1E 1E     ASL  $1E1E,X
3EDB: 9E           ???  
3EDC: FE 7E 3E     INC  $3E7E,X
3EDF: 00           BRK  
3EE0: 0F           ???  
3EE1: 3F           ???  
3EE2: 7C           ???  
3EE3: 78           SEI  
3EE4: 7C           ???  
3EE5: 3F           ???  
3EE6: 0F           ???  
3EE7: 00           BRK  
3EE8: F0 FC        BEQ  $3EE6
3EEA: 3E 1E 3E     ROL  $3E1E,X
3EED: FC           ???  
3EEE: F0 00        BEQ  $3EF0
3EF0: 7F           ???  
3EF1: 7F           ???  
3EF2: 7C           ???  
3EF3: 7F           ???  
3EF4: 7C           ???  
3EF5: 7C           ???  
3EF6: 7C           ???  
3EF7: 00           BRK  
3EF8: FC           ???  
3EF9: FE 0E FC     INC  $FC0E,X
3EFC: 00           BRK  
3EFD: 00           BRK  
3EFE: 00           BRK  
3EFF: 00           BRK  
3F00: 0F           ???  
3F01: 3F           ???  
3F02: 7C           ???  
3F03: 78           SEI  
3F04: 7C           ???  
3F05: 3F           ???  
3F06: 0F           ???  
3F07: 00           BRK  
3F08: F0 FC        BEQ  $3F06
3F0A: 1E CE FE     ASL  $FECE,X
3F0D: FC           ???  
3F0E: EE 00 7F     INC  $7F00
3F11: 7F           ???  
3F12: 7C           ???  
3F13: 7F           ???  
3F14: 7F           ???  
3F15: 7C           ???  
3F16: 7C           ???  
3F17: 00           BRK  
3F18: FC           ???  
3F19: FE 0E FC     INC  $FC0E,X
3F1C: F0 78        BEQ  $3F96
3F1E: 3E 00 3F     ROL  $3F00,X
3F21: 7F           ???  
3F22: 78           SEI  
3F23: 3F           ???  
3F24: 00           BRK  
3F25: 7F           ???  
3F26: 7F           ???  
3F27: 00           BRK  
3F28: FE FE 00     INC  $00FE,X
3F2B: FC           ???  
3F2C: 1E FE FC     ASL  $FCFE,X
3F2F: 00           BRK  
3F30: 7F           ???  
3F31: 7F           ???  
3F32: 03           ???  
3F33: 03           ???  
3F34: 03           ???  
3F35: 03           ???  
3F36: 03           ???  
3F37: 00           BRK  
3F38: FE FE C0     INC  $C0FE,X
3F3B: C0 C0        CPY  #$C0
3F3D: C0 C0        CPY  #$C0
3F3F: 00           BRK  
3F40: 7C           ???  
3F41: 7C           ???  
3F42: 7C           ???  
3F43: 7C           ???  
3F44: 7C           ???  
3F45: 3F           ???  
3F46: 0F           ???  
3F47: 00           BRK  
3F48: 3E 3E 3E     ROL  $3E3E,X
3F4B: 3E 3E FC     ROL  $FC3E,X
3F4E: F0 00        BEQ  $3F50
3F50: 78           SEI  
3F51: 78           SEI  
3F52: 78           SEI  
3F53: 3C           ???  
3F54: 1E 0F 07     ASL  $070F,X
3F57: 00           BRK  
3F58: 1E 1E 1E     ASL  $1E1E,X
3F5B: 3C           ???  
3F5C: 78           SEI  
3F5D: F0 E0        BEQ  $3F3F
3F5F: 00           BRK  
3F60: 78           SEI  
3F61: 78           SEI  
3F62: 78           SEI  
3F63: 79 7F 7E     ADC  $7E7F,Y
3F66: 78           SEI  
3F67: 00           BRK  
3F68: 1E 1E 1E     ASL  $1E1E,X
3F6B: 9E           ???  
3F6C: FE 7E 1E     INC  $1E7E,X
3F6F: 00           BRK  
3F70: 78           SEI  
3F71: 1E 07 03     ASL  $0307,X
3F74: 07           ???  
3F75: 1E 7C 00     ASL  $007C,X
3F78: 3E 78 E0     ROL  $E078,X
3F7B: C0 E0        CPY  #$E0
3F7D: 78           SEI  
3F7E: 3E 00 F8     ROL  $F800,X
3F81: 3E 0F 03     ROL  $030F,X
3F84: 03           ???  
3F85: 03           ???  
3F86: 03           ???  
3F87: 00           BRK  
3F88: 1F           ???  
3F89: 7C           ???  
3F8A: F0 C0        BEQ  $3F4C
3F8C: C0 C0        CPY  #$C0
3F8E: C0 00        CPY  #$00
3F90: 7F           ???  
3F91: 7F           ???  
3F92: 01 07        ORA  ($07,X)
3F94: 1F           ???  
3F95: 7F           ???  
3F96: 7F           ???  
3F97: 00           BRK  
3F98: FE FE F8     INC  $F8FE,X
3F9B: E0 80        CPX  #$80
3F9D: FE FE 00     INC  $00FE,X
3FA0: 04           ???  
3FA1: 04           ???  
3FA2: 04           ???  
3FA3: 0C           ???  
3FA4: 0C           ???  
3FA5: 0C           ???  
3FA6: 0C           ???  
3FA7: 1C           ???  
3FA8: 20 20 20     JSR  $2020
3FAB: 30 30        BMI  $3FDD
3FAD: 30 30        BMI  $3FDF
3FAF: 38           SEC  
3FB0: 18           CLC  
3FB1: 18           CLC  
3FB2: 38           SEC  
3FB3: 30 33        BMI  $3FE8
3FB5: 61 60        ADC  ($60,X)
3FB7: 80           ???  
3FB8: 18           CLC  
3FB9: 18           CLC  
3FBA: 1C           ???  
3FBB: 0C           ???  
3FBC: CC 86 06     CPY  $0686
3FBF: 01 10        ORA  ($10,X)
3FC1: 18           CLC  
3FC2: 0C           ???  
3FC3: 0C           ???  
3FC4: 0E 06 07     ASL  $0706
3FC7: 07           ???  
3FC8: 00           BRK  
3FC9: 00           BRK  
3FCA: 00           BRK  
3FCB: 00           BRK  
3FCC: 00           BRK  
3FCD: 00           BRK  
3FCE: 00           BRK  
3FCF: 00           BRK  
3FD0: 07           ???  
3FD1: 07           ???  
3FD2: 07           ???  
3FD3: 0E 0E 0E     ASL  $0E0E
3FD6: 1C           ???  
3FD7: 11 00        ORA  ($00),Y
3FD9: 00           BRK  
3FDA: 00           BRK  
3FDB: 00           BRK  
3FDC: 00           BRK  
3FDD: 78           SEI  
3FDE: CC 02 01     CPY  $0102
3FE1: 00           BRK  
3FE2: 00           BRK  
3FE3: FF           ???  
3FE4: FF           ???  
3FE5: 00           BRK  
3FE6: 00           BRK  
3FE7: 01 C0        ORA  ($C0,X)
3FE9: 70 1C        BVS  $4007
3FEB: FF           ???  
3FEC: FF           ???  
3FED: 1C           ???  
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