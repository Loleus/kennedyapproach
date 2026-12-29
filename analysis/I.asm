8000: 00           BRK  
8001: 00           BRK  
8002: 00           BRK  
8003: 00           BRK  
8004: 00           BRK  
8005: 00           BRK  
8006: 00           BRK  
8007: 00           BRK  
8008: 00           BRK  
8009: 00           BRK  
800A: 00           BRK  
800B: 00           BRK  
800C: 00           BRK  
800D: 00           BRK  
800E: 00           BRK  
800F: 00           BRK  
8010: AD 00 80     LDA  $8000
8013: 85 69        STA  $69
8015: AD 01 80     LDA  $8001
8018: 85 6A        STA  $6A
801A: AD 02 80     LDA  $8002
801D: 85 6B        STA  $6B
801F: AD 03 80     LDA  $8003
8022: 85 6C        STA  $6C
8024: 60           RTS  
8025: 20 10 80     JSR  $8010
8028: AD 00 80     LDA  $8000
802B: A0 00        LDY  #$00
802D: AE 05 80     LDX  $8005
8030: F0 0A        BEQ  $803C
8032: 91 6B        STA  ($6B),Y
8034: C8           INY  
8035: D0 FB        BNE  $8032
8037: E6 6C        INC  $6C
8039: CA           DEX  
803A: D0 F6        BNE  $8032
803C: AE 04 80     LDX  $8004
803F: F0 06        BEQ  $8047
8041: 91 6B        STA  ($6B),Y
8043: C8           INY  
8044: CA           DEX  
8045: D0 FA        BNE  $8041
8047: 60           RTS  
8048: 20 10 80     JSR  $8010
804B: A0 00        LDY  #$00
804D: AE 05 80     LDX  $8005
8050: F0 0E        BEQ  $8060
8052: B1 69        LDA  ($69),Y
8054: 91 6B        STA  ($6B),Y
8056: C8           INY  
8057: D0 F9        BNE  $8052
8059: E6 6A        INC  $6A
805B: E6 6C        INC  $6C
805D: CA           DEX  
805E: D0 F2        BNE  $8052
8060: AE 04 80     LDX  $8004
8063: F0 08        BEQ  $806D
8065: B1 69        LDA  ($69),Y
8067: 91 6B        STA  ($6B),Y
8069: C8           INY  
806A: CA           DEX  
806B: D0 F8        BNE  $8065
806D: 60           RTS  
806E: 20 10 80     JSR  $8010
8071: A0 00        LDY  #$00
8073: AE 04 80     LDX  $8004
8076: F0 17        BEQ  $808F
8078: B1 69        LDA  ($69),Y
807A: 91 6B        STA  ($6B),Y
807C: A5 69        LDA  $69
807E: D0 02        BNE  $8082
8080: C6 6A        DEC  $6A
8082: C6 69        DEC  $69
8084: A5 6B        LDA  $6B
8086: D0 02        BNE  $808A
8088: C6 6C        DEC  $6C
808A: C6 6B        DEC  $6B
808C: CA           DEX  
808D: D0 E9        BNE  $8078
808F: AD 05 80     LDA  $8005
8092: F0 06        BEQ  $809A
8094: CE 05 80     DEC  $8005
8097: 4C 78 80     JMP  $8078
809A: 60           RTS  
809B: AD 00 80     LDA  $8000
809E: AE 01 80     LDX  $8001
80A1: AC 02 80     LDY  $8002
80A4: 6E 03 80     ROR  $8003
80A7: 6C 04 80     JMP  ($8004)
80AA: A9 00        LDA  #$00
80AC: 8D 0F 80     STA  $800F
80AF: A9 BA        LDA  #$BA
80B1: 8D 11 03     STA  $0311
80B4: A9 80        LDA  #$80
80B6: 8D 12 03     STA  $0312
80B9: 60           RTS  
80BA: 20 D1 80     JSR  $80D1
80BD: AE 0F 80     LDX  $800F
80C0: 9D 01 80     STA  $8001,X
80C3: 98           TYA  
80C4: 9D 00 80     STA  $8000,X
80C7: E0 0C        CPX  #$0C
80C9: F0 05        BEQ  $80D0
80CB: E8           INX  
80CC: E8           INX  
80CD: 8E 0F 80     STX  $800F
80D0: 60           RTS  
80D1: 6C 03 00     JMP  ($0003)
80D4: A9 DF        LDA  #$DF
80D6: 8D 11 03     STA  $0311
80D9: A9 80        LDA  #$80
80DB: 8D 12 03     STA  $0312
80DE: 60           RTS  
80DF: 20 D1 80     JSR  $80D1
80E2: 8C E9 80     STY  $80E9
80E5: 8D EA 80     STA  $80EA
80E8: 20 00 00     JSR  $0000
80EB: 6C 05 00     JMP  ($0005)
80EE: 78           SEI  
80EF: A9 04        LDA  #$04
80F1: 85 01        STA  $01
80F3: 20 48 80     JSR  $8048
80F6: A9 07        LDA  #$07
80F8: 85 01        STA  $01
80FA: 58           CLI  
80FB: 60           RTS  
80FC: CB           ???  
80FD: FF           ???  
80FE: FF           ???  
80FF: EF           ???  