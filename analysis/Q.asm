02A7: 00           BRK  
02A8: 01 02        ORA  ($02,X)
02AA: A0 00        LDY  #$00
02AC: 00           BRK  
02AD: 00           BRK  
02AE: 00           BRK  
02AF: 03           ???  
02B0: F0 00        BEQ  $02B2
02B2: 00           BRK  
02B3: 00           BRK  
02B4: 00           BRK  
02B5: 4E 00 BE     LSR  $BE00
02B8: 00           BRK  
02B9: C0 05        CPY  #$05
02BB: 00           BRK  
02BC: 92           ???  
02BD: BC E6 10     LDY  $10E6,X
02C0: 3A           ???  
02C1: 64           ???  
02C2: 8E B8 E2     STX  $E2B8
02C5: 0C           ???  
02C6: 36 60        ROL  $60,X
02C8: 8A           TXA  
02C9: B4 DE        LDY  $DE,X
02CB: 08           PHP  
02CC: 32           ???  
02CD: 5C           ???  
02CE: 86 B0        STX  $B0
02D0: DA           ???  
02D1: 04           ???  
02D2: 2E 58 82     ROL  $8258
02D5: AC D6 00     LDY  $00D6
02D8: 2A           ROL  
02D9: 54           ???  
02DA: 7E A8 D2     ROR  $D2A8,X
02DD: 59 59 59     EOR  $5959,Y
02E0: 5A           ???  
02E1: 5A           ???  
02E2: 5A           ???  
02E3: 5A           ???  
02E4: 5A           ???  
02E5: 5A           ???  
02E6: 5B           ???  
02E7: 5B           ???  
02E8: 5B           ???  
02E9: 5B           ???  
02EA: 5B           ???  
02EB: 5B           ???  
02EC: 5C           ???  
02ED: 5C           ???  
02EE: 5C           ???  
02EF: 5C           ???  
02F0: 5C           ???  
02F1: 5C           ???  
02F2: 5D 5D 5D     EOR  $5D5D,X
02F5: 5D 5D 5D     EOR  $5D5D,X
02F8: 5E 5E 5E     LSR  $5E5E,X
02FB: 5E 5E 5E     LSR  $5E5E,X
02FE: 00           BRK  
02FF: 00           BRK  