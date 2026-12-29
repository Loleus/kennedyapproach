95A0: 00           BRK  
95A1: 47           ???  
95A2: 40           RTI  
95A3: 09 11        ORA  #$11
95A5: 47           ???  
95A6: FE 00 FF     INC  $FF00,X
95A9: FF           ???  
95AA: FF           ???  
95AB: FF           ???  
95AC: BE FF CB     LDX  $CBFF,Y
95AF: 7F           ???  
95B0: 78           SEI  
95B1: 78           SEI  
95B2: 40           RTI  
95B3: 07           ???  
95B4: 07           ???  
95B5: 01 00        ORA  ($00,X)
95B7: FF           ???  
95B8: FE FF FF     INC  $FFFF,X
95BB: FF           ???  
95BC: FF           ???  
95BD: FF           ???  
95BE: 08           PHP  
95BF: FF           ???  
95C0: FF           ???  
95C1: 08           PHP  
95C2: 00           BRK  
95C3: FF           ???  
95C4: FF           ???  
95C5: FF           ???  
95C6: 00           BRK  
95C7: FF           ???  
95C8: F7           ???  
95C9: FF           ???  
95CA: 00           BRK  
95CB: FF           ???  
95CC: FF           ???  
95CD: FF           ???  
95CE: FF           ???  
95CF: 00           BRK  
95D0: 01 88        ORA  ($88,X)
95D2: FF           ???  
95D3: 40           RTI  
95D4: FF           ???  
95D5: 00           BRK  
95D6: FD FF FF     SBC  $FFFF,X
95D9: FF           ???  
95DA: FF           ???  
95DB: FF           ???  
95DC: 00           BRK  
95DD: FC           ???  
95DE: 00           BRK  
95DF: 00           BRK  
95E0: FF           ???  
95E1: FF           ???  
95E2: 00           BRK  
95E3: 01 01        ORA  ($01,X)
95E5: 01 00        ORA  ($00,X)
95E7: FF           ???  
95E8: 00           BRK  
95E9: 01 01        ORA  ($01,X)
95EB: 01 00        ORA  ($00,X)
95ED: FF           ???  
95EE: FF           ???  
95EF: FF           ???  
95F0: 1A           ???  
95F1: 9A           TXS  
95F2: 9A           TXS  
95F3: 9A           TXS  
95F4: 72           ???  
95F5: 52           ???  
95F6: 02           ???  
95F7: 02           ???  
95F8: 02           ???  
95F9: 00           BRK  
95FA: 2A           ROL  
95FB: 72           ???  
95FC: 00           BRK  
95FD: 00           BRK  
95FE: 7A           ???  
95FF: 72           ???  
9600: 00           BRK  
9601: 00           BRK  
9602: 2C 44 64     BIT  $6444
9605: A4 C4        LDY  $C4
9607: C4 84        CPY  $84
9609: 64           ???  
960A: 44           ???  
960B: 00           BRK  
960C: 64           ???  
960D: 8C 00 00     STY  $0000
9610: 64           ???  
9611: A4 00        LDY  $00
9613: 00           BRK  
9614: 03           ???  
9615: 0E 10 02     ASL  $0210
9618: 0D 01 06     ORA  $0601
961B: 0C           ???  
961C: 13           ???  
961D: 00           BRK  
961E: 04           ???  
961F: 17           ???  
9620: 00           BRK  
9621: 00           BRK  
9622: 00           BRK  
9623: 06 00        ASL  $00
9625: 00           BRK  
9626: 76 FF        ROR  $FF,X
9628: 7F           ???  
9629: 03           ???  
962A: 2F           ???  
962B: 02           ???  
962C: 01 01        ORA  ($01,X)
962E: 1D 15 1C     ORA  $1C15,X
9631: 25 21        AND  $21
9633: 24 00        BIT  $00
9635: 00           BRK  
9636: 00           BRK  
9637: 01 01        ORA  ($01,X)
9639: 02           ???  
963A: 02           ???  
963B: 03           ???  
963C: 00           BRK  
963D: 04           ???  
963E: 09 03        ORA  #$03
9640: 08           PHP  
9641: 02           ???  
9642: 07           ???  
9643: 01 00        ORA  ($00,X)
9645: 05 00        ORA  $00
9647: 05 00        ORA  $00
9649: 05 00        ORA  $00
964B: 05 F7        ORA  $F7
964D: 77           ???  
964E: 00           BRK  
964F: 17           ???  
9650: 00           BRK  
9651: 00           BRK  
9652: 00           BRK  
9653: 00           BRK  
9654: 00           BRK  
9655: 00           BRK  
9656: BD 00 00     LDA  $0000,X
9659: BC 00 00     LDY  $0000,X
965C: 00           BRK  
965D: 00           BRK  
965E: 4D FF 00     EOR  $00FF
9661: FF           ???  
9662: 00           BRK  
9663: 7F           ???  
9664: 75 FF        ADC  $FF,X
9666: 02           ???  
9667: BC 00 FF     LDY  $FF00,X
966A: 00           BRK  
966B: 00           BRK  
966C: 00           BRK  
966D: 00           BRK  
966E: F7           ???  
966F: 3C           ???  
9670: 02           ???  
9671: 00           BRK  
9672: 00           BRK  
9673: FF           ???  
9674: 80           ???  
9675: 01 BF        ORA  ($BF,X)
9677: 00           BRK  
9678: 00           BRK  
9679: 00           BRK  
967A: 00           BRK  
967B: 00           BRK  
967C: 01 01        ORA  ($01,X)
967E: 00           BRK  
967F: BF           ???  
9680: FE 27 08     INC  $0827,X
9683: 00           BRK  
9684: 00           BRK  
9685: 02           ???  
9686: FF           ???  
9687: FF           ???  
9688: FF           ???  
9689: FF           ???  
968A: 44           ???  
968B: 00           BRK  
968C: FF           ???  
968D: B8           CLV  
968E: 00           BRK  
968F: 8A           TXA  
9690: FF           ???  
9691: C9 FF        CMP  #$FF
9693: FF           ???  
9694: FF           ???  
9695: FF           ???  
9696: FF           ???  
9697: FF           ???  
9698: FF           ???  
9699: FF           ???  
969A: FF           ???  
969B: FF           ???  
969C: FF           ???  
969D: FF           ???  
969E: FF           ???  
969F: 40           RTI  
96A0: FF           ???  
96A1: FF           ???  
96A2: FF           ???  
96A3: FF           ???  
96A4: 00           BRK  
96A5: BF           ???  
96A6: FE 00 FF     INC  $FF00,X
96A9: FF           ???  
96AA: FF           ???  
96AB: FF           ???  
96AC: BE FF CB     LDX  $CBFF,Y
96AF: 7F           ???  
96B0: FF           ???  
96B1: F7           ???  
96B2: FF           ???  
96B3: FF           ???  
96B4: 1B           ???  
96B5: 15 1A        ORA  $1A,X
96B7: 23           ???  
96B8: 21 22        AND  ($22,X)
96BA: 04           ???  
96BB: 01 06        ORA  ($06,X)
96BD: 0C           ???  
96BE: 11 13        ORA  ($13),Y
96C0: 15 0A        ORA  $0A,X
96C2: 0A           ASL  
96C3: 0B           ???  
96C4: 04           ???  
96C5: 05 02        ORA  $02
96C7: 0A           ASL  
96C8: 0A           ASL  
96C9: 0A           ASL  
96CA: 0B           ???  
96CB: 03           ???  
96CC: 01 0A        ORA  ($0A,X)
96CE: 0A           ASL  
96CF: 0B           ???  
96D0: 0B           ???  
96D1: 0B           ???  
96D2: 0A           ASL  
96D3: 0B           ???  
96D4: 0A           ASL  
96D5: 03           ???  
96D6: FD FF FF     SBC  $FFFF,X
96D9: FF           ???  
96DA: FF           ???  
96DB: FF           ???  
96DC: 00           BRK  
96DD: FC           ???  
96DE: 00           BRK  
96DF: 06 07        ASL  $07
96E1: 00           BRK  
96E2: 0B           ???  
96E3: 0B           ???  
96E4: 0A           ASL  
96E5: 08           PHP  
96E6: 00           BRK  
96E7: 0A           ASL  
96E8: 01 0B        ORA  ($0B,X)
96EA: 0A           ASL  
96EB: 01 02        ORA  ($02,X)
96ED: 05 06        ORA  $06
96EF: 0B           ???  
96F0: 04           ???  
96F1: 0A           ASL  
96F2: 0B           ???  
96F3: 0A           ASL  
96F4: FF           ???  
96F5: F7           ???  
96F6: FF           ???  
96F7: FF           ???  
96F8: 4F           ???  
96F9: FF           ???  
96FA: FF           ???  
96FB: 00           BRK  
96FC: FE 00 00     INC  $0000,X
96FF: 06 06        ASL  $06
9701: 05 00        ORA  $00
9703: 00           BRK  
9704: 00           BRK  
9705: 00           BRK  
9706: 06 00        ASL  $00
9708: 01 00        ORA  ($00,X)
970A: 00           BRK  
970B: 06 06        ASL  $06
970D: 06 00        ASL  $00
970F: 06 00        ASL  $00
9711: 07           ???  
9712: 00           BRK  
9713: EF           ???  
9714: 00           BRK  
9715: FF           ???  
9716: FF           ???  
9717: 00           BRK  
9718: BA           TSX  
9719: 43           ???  
971A: 21 00        AND  ($00,X)
971C: 00           BRK  
971D: 00           BRK  
971E: 01 01        ORA  ($01,X)
9720: FF           ???  
9721: 00           BRK  
9722: 00           BRK  
9723: 00           BRK  
9724: 00           BRK  
9725: 01 FF        ORA  ($FF,X)
9727: 00           BRK  
9728: 00           BRK  
9729: 00           BRK  
972A: 00           BRK  
972B: 00           BRK  
972C: 00           BRK  
972D: 00           BRK  
972E: 00           BRK  
972F: 01 00        ORA  ($00,X)
9731: 00           BRK  
9732: 00           BRK  
9733: FF           ???  
9734: 00           BRK  
9735: 00           BRK  
9736: 40           RTI  
9737: 00           BRK  
9738: 00           BRK  
9739: 00           BRK  
973A: BF           ???  
973B: F5 00        SBC  $00,X
973D: 02           ???  
973E: 02           ???  
973F: 75 36        ADC  $36,X
9741: 23           ???  
9742: 07           ???  
9743: F7           ???  
9744: FB           ???  
9745: 7F           ???  
9746: 0D FF 8B     ORA  $8BFF
9749: 33           ???  
974A: 1F           ???  
974B: BF           ???  
974C: F7           ???  
974D: 00           BRK  
974E: 00           BRK  
974F: 00           BRK  
9750: 64           ???  
9751: 00           BRK  
9752: 79 41 D1     ADC  $D141,Y
9755: 09 89        ORA  #$89
9757: F9 C9 42     SBC  $42C9,Y
975A: 8A           TXA  
975B: 82           ???  
975C: 8A           TXA  
975D: FD 2D 2C     SBC  $2C2D,X
9760: 20 24 24     JSR  $2424
9763: 28           PLP  
9764: 28           PLP  
9765: 01 07        ORA  ($07,X)
9767: 07           ???  
9768: 03           ???  
9769: 07           ???  
976A: 07           ???  
976B: 01 01        ORA  ($01,X)
976D: 10 F9        BPL  $9768
976F: 00           BRK  
9770: F8           SED  
9771: 06 06        ASL  $06
9773: 0B           ???  
9774: 0C           ???  