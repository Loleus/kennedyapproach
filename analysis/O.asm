6000: A8           TAY  
6001: FC 88 CC     NOP  $CC88,X
6004: A8           TAY  
6005: FC 88 CC     NOP  $CC88,X
6008: 88           DEY  
6009: CC A0 F0     CPY  $F0A0
600C: 88           DEY  
600D: CC A0 F0     CPY  $F0A0
6010: 88           DEY  
6011: CC A0 F0     CPY  $F0A0
6014: A8           TAY  
6015: FC 88 CC     NOP  $CC88,X
6018: 80 C0        NOP  #$C0
601A: 88           DEY  
601B: CC A8 FC     CPY  $FCA8
601E: A0 F0        LDY  #$F0
6020: 88           DEY  
6021: CC 88 CC     CPY  $CC88
6024: 88           DEY  
6025: CC A0 F0     CPY  $F0A0
6028: A8           TAY  
6029: FC 80 C0     NOP  $C080,X
602C: A0 F0        LDY  #$F0
602E: 80 C0        NOP  #$C0
6030: A8           TAY  
6031: FC A8 FC     NOP  $FCA8,X
6034: 80 C0        NOP  #$C0
6036: A0 F0        LDY  #$F0
6038: 80 C0        NOP  #$C0
603A: 80 C0        NOP  #$C0
603C: A8           TAY  
603D: FC 80 C0     NOP  $C080,X
6040: 88           DEY  
6041: CC 88 CC     CPY  $CC88
6044: A8           TAY  
6045: FC 88 CC     NOP  $CC88,X
6048: 88           DEY  
6049: CC A8 FC     CPY  $FCA8
604C: 88           DEY  
604D: CC 88 CC     CPY  $CC88
6050: A8           TAY  
6051: FC 20 30     NOP  $3020,X
6054: 20 30 20     JSR  $2030
6057: 30 A8        BMI  $6001
6059: FC 08 0C     NOP  $0C08,X
605C: 08           PHP  
605D: 0C 08 0C     NOP  $0C08
6060: 88           DEY  
6061: CC A8 FC     CPY  $FCA8
6064: 88           DEY  
6065: CC 88 CC     CPY  $CC88
6068: A0 F0        LDY  #$F0
606A: 88           DEY  
606B: CC 88 CC     CPY  $CC88
606E: 80 C0        NOP  #$C0
6070: 80 C0        NOP  #$C0
6072: 80 C0        NOP  #$C0
6074: 80 C0        NOP  #$C0
6076: A8           TAY  
6077: FC 88 CC     NOP  $CC88,X
607A: A8           TAY  
607B: FC 88 CC     NOP  $CC88,X
607E: 88           DEY  
607F: CC 88 CC     CPY  $CC88
6082: A0 F0        LDY  #$F0
6084: 88           DEY  
6085: CC 88 CC     CPY  $CC88
6088: 88           DEY  
6089: CC 88 CC     CPY  $CC88
608C: A8           TAY  
608D: FC 88 CC     NOP  $CC88,X
6090: 88           DEY  
6091: CC 88 CC     CPY  $CC88
6094: A8           TAY  
6095: FC A8 FC     NOP  $FCA8,X
6098: 88           DEY  
6099: CC A8 FC     CPY  $FCA8
609C: 80 C0        NOP  #$C0
609E: 80 C0        NOP  #$C0
60A0: A8           TAY  
60A1: FC 88 CC     NOP  $CC88,X
60A4: A8           TAY  
60A5: FC A0 F0     NOP  $F0A0,X
60A8: 28           PLP  
60A9: 3C A8 FC     NOP  $FCA8,X
60AC: 88           DEY  
60AD: CC A8 FC     CPY  $FCA8
60B0: A0 F0        LDY  #$F0
60B2: 88           DEY  
60B3: CC A8 FC     CPY  $FCA8
60B6: 80 C0        NOP  #$C0
60B8: A8           TAY  
60B9: FC 08 0C     NOP  $0C08,X
60BC: A8           TAY  
60BD: FC A8 FC     NOP  $FCA8,X
60C0: 20 30 20     JSR  $2030
60C3: 30 20        BMI  $60E5
60C5: 30 20        BMI  $60E7
60C7: 30 88        BMI  $6051
60C9: CC 88 CC     CPY  $CC88
60CC: 88           DEY  
60CD: CC 88 CC     CPY  $CC88
60D0: A8           TAY  
60D1: FC 88 CC     NOP  $CC88,X
60D4: 88           DEY  
60D5: CC 88 CC     CPY  $CC88
60D8: A8           TAY  
60D9: FC 20 30     NOP  $3020,X
60DC: 88           DEY  
60DD: CC 88 CC     CPY  $CC88
60E0: A8           TAY  
60E1: FC A8 FC     NOP  $FCA8,X
60E4: 88           DEY  
60E5: CC 88 CC     CPY  $CC88
60E8: 88           DEY  
60E9: CC 20 30     CPY  $3020
60EC: 88           DEY  
60ED: CC 88 CC     CPY  $CC88
60F0: 88           DEY  
60F1: CC 88 CC     CPY  $CC88
60F4: 20 30 20     JSR  $2030
60F7: 30 20        BMI  $6119
60F9: 30 A8        BMI  $60A3
60FB: FC 08 0C     NOP  $0C08,X
60FE: 20 30 80     JSR  $8030
6101: C0 A8        CPY  #$A8
6103: FC          .BYTE $FC
