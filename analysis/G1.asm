973A: 41 35        EOR  ($35,X)
973C: 2C 32 35     BIT  $3532
973F: 35 3A        AND  $3A,X
9741: 9E 4B 45     SHX  $454B,Y
9744: 52           JAM  
9745: 4E 45 4C     LSR  $4C45
9748: 00           BRK  
9749: 0C 0D 4F     NOP  $4F0D
974C: 4C 8E 00     JMP  $008E
974F: 00           BRK  
9750: 00           BRK  
9751: 46 24        LSR  $24
9753: 29 3A        AND  #$3A
9755: 97 41        SAX  $41,Y
9757: 31 2C        AND  ($2C),Y
9759: 36 32        ROL  $32,X
975B: 3A           NOP  
975C: 97 41        SAX  $41,Y
975E: 32           JAM  
975F: 2C 33 3A     BIT  $3A33
9762: 97 41        SAX  $41,Y
9764: 34 2C        NOP  $2C,X
9766: 31 38        AND  ($38),Y
9768: 39 3A 97     AND  $973A,Y
976B: 41 35        EOR  ($35,X)
976D: 2C 32 35     BIT  $3532
9770: 35 3A        AND  $3A,X
9772: 9E 4B 45     SHX  $454B,Y
9775: 52           JAM  
9776: 4E 45 4C     LSR  $4C45
9779: 00           BRK  
977A: 1B 0D 4F     SLO  $4F0D,Y
977D: 4C 8E 00     JMP  $008E
9780: 00           BRK  
9781: 00           BRK  
9782: 00           BRK  
9783: FF          .BYTE $FF
9784: FF          .BYTE $FF
