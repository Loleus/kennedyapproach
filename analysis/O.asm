6000: A8           TAY  
6001: FC           ???  
6002: 88           DEY  
6003: CC A8 FC     CPY  $FCA8
6006: 88           DEY  
6007: CC 88 CC     CPY  $CC88
600A: A0 F0        LDY  #$F0
600C: 88           DEY  
600D: CC A0 F0     CPY  $F0A0
6010: 88           DEY  
6011: CC A0 F0     CPY  $F0A0
6014: A8           TAY  
6015: FC           ???  
6016: 88           DEY  
6017: CC 80 C0     CPY  $C080
601A: 88           DEY  
601B: CC A8 FC     CPY  $FCA8
601E: A0 F0        LDY  #$F0
6020: 88           DEY  
6021: CC 88 CC     CPY  $CC88
6024: 88           DEY  
6025: CC A0 F0     CPY  $F0A0
6028: A8           TAY  
6029: FC           ???  
602A: 80           ???  
602B: C0 A0        CPY  #$A0
602D: F0 80        BEQ  $5FAF
602F: C0 A8        CPY  #$A8
6031: FC           ???  
6032: A8           TAY  
6033: FC           ???  
6034: 80           ???  
6035: C0 A0        CPY  #$A0
6037: F0 80        BEQ  $5FB9
6039: C0 80        CPY  #$80
603B: C0 A8        CPY  #$A8
603D: FC           ???  
603E: 80           ???  
603F: C0 88        CPY  #$88
6041: CC 88 CC     CPY  $CC88
6044: A8           TAY  
6045: FC           ???  
6046: 88           DEY  
6047: CC 88 CC     CPY  $CC88
604A: A8           TAY  
604B: FC           ???  
604C: 88           DEY  
604D: CC 88 CC     CPY  $CC88
6050: A8           TAY  
6051: FC           ???  
6052: 20 30 20     JSR  $2030
6055: 30 20        BMI  $6077
6057: 30 A8        BMI  $6001
6059: FC           ???  
605A: 08           PHP  
605B: 0C           ???  
605C: 08           PHP  
605D: 0C           ???  
605E: 08           PHP  
605F: 0C           ???  
6060: 88           DEY  
6061: CC A8 FC     CPY  $FCA8
6064: 88           DEY  
6065: CC 88 CC     CPY  $CC88
6068: A0 F0        LDY  #$F0
606A: 88           DEY  
606B: CC 88 CC     CPY  $CC88
606E: 80           ???  
606F: C0 80        CPY  #$80
6071: C0 80        CPY  #$80
6073: C0 80        CPY  #$80
6075: C0 A8        CPY  #$A8
6077: FC           ???  
6078: 88           DEY  
6079: CC A8 FC     CPY  $FCA8
607C: 88           DEY  
607D: CC 88 CC     CPY  $CC88
6080: 88           DEY  
6081: CC A0 F0     CPY  $F0A0
6084: 88           DEY  
6085: CC 88 CC     CPY  $CC88
6088: 88           DEY  
6089: CC 88 CC     CPY  $CC88
608C: A8           TAY  
608D: FC           ???  
608E: 88           DEY  
608F: CC 88 CC     CPY  $CC88
6092: 88           DEY  
6093: CC A8 FC     CPY  $FCA8
6096: A8           TAY  
6097: FC           ???  
6098: 88           DEY  
6099: CC A8 FC     CPY  $FCA8
609C: 80           ???  
609D: C0 80        CPY  #$80
609F: C0 A8        CPY  #$A8
60A1: FC           ???  
60A2: 88           DEY  
60A3: CC A8 FC     CPY  $FCA8
60A6: A0 F0        LDY  #$F0
60A8: 28           PLP  
60A9: 3C           ???  
60AA: A8           TAY  
60AB: FC           ???  
60AC: 88           DEY  
60AD: CC A8 FC     CPY  $FCA8
60B0: A0 F0        LDY  #$F0
60B2: 88           DEY  
60B3: CC A8 FC     CPY  $FCA8
60B6: 80           ???  
60B7: C0 A8        CPY  #$A8
60B9: FC           ???  
60BA: 08           PHP  
60BB: 0C           ???  
60BC: A8           TAY  
60BD: FC           ???  
60BE: A8           TAY  
60BF: FC           ???  
60C0: 20 30 20     JSR  $2030
60C3: 30 20        BMI  $60E5
60C5: 30 20        BMI  $60E7
60C7: 30 88        BMI  $6051
60C9: CC 88 CC     CPY  $CC88
60CC: 88           DEY  
60CD: CC 88 CC     CPY  $CC88
60D0: A8           TAY  
60D1: FC           ???  
60D2: 88           DEY  
60D3: CC 88 CC     CPY  $CC88
60D6: 88           DEY  
60D7: CC A8 FC     CPY  $FCA8
60DA: 20 30 88     JSR  $8830
60DD: CC 88 CC     CPY  $CC88
60E0: A8           TAY  
60E1: FC           ???  
60E2: A8           TAY  
60E3: FC           ???  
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
60FB: FC           ???  
60FC: 08           PHP  
60FD: 0C           ???  
60FE: 20 30 80     JSR  $8030
6101: C0 A8        CPY  #$A8
6103: FC           ???  