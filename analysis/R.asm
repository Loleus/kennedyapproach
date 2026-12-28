D800: 0C           ???  
D801: 0C           ???  
D802: 0C           ???  
D803: 0C           ???  
D804: 0C           ???  
D805: 0C           ???  
D806: 0C           ???  
D807: 0C           ???  
D808: 0C           ???  
D809: 0C           ???  
D80A: 9C           ???  
D80B: 0C           ???  
D80C: 1C           ???  
D80D: 0C           ???  
D80E: 0C           ???  
D80F: 9C           ???  
D810: 0C           ???  
D811: 0C           ???  
D812: 1C           ???  
D813: 0C           ???  
D814: 0C           ???  
D815: 0C           ???  
D816: 0C           ???  
D817: 0C           ???  
D818: 0C           ???  
D819: 0C           ???  
D81A: 0C           ???  
D81B: 0C           ???  
D81C: 0C           ???  
D81D: 0C           ???  
D81E: 0C           ???  
D81F: 0C           ???  
D820: 10 00        BPL  $D822
D822: 00           BRK  
D823: 00           BRK  
D824: 00           BRK  
D825: 10 00        BPL  $D827
D827: 00           BRK  
D828: 00           BRK  
D829: 06 06        ASL  $06
D82B: 06 06        ASL  $06
D82D: 06 06        ASL  $06
D82F: 06 06        ASL  $06
D831: 06 96        ASL  $96
D833: 06 06        ASL  $06
D835: 96 06        STX  $06,Y
D837: 06 06        ASL  $06
D839: 06 06        ASL  $06
D83B: 06 06        ASL  $06
D83D: 06 06        ASL  $06
D83F: 06 06        ASL  $06
D841: 06 06        ASL  $06
D843: 06 06        ASL  $06
D845: 06 06        ASL  $06
D847: 86 06        STX  $06
D849: 06 06        ASL  $06
D84B: 16 06        ASL  $06,X
D84D: 06 16        ASL  $16
D84F: 00           BRK  
D850: 00           BRK  
D851: 06 0E        ASL  $0E
D853: 1E 0E 1E     ASL  $1E0E,X
D856: 0E 0E 0E     ASL  $0E0E
D859: 2E 9E 0E     ROL  $0E9E
D85C: 0E 0E 0E     ASL  $0E0E
D85F: 9E           ???  
D860: 0E 0E 06     ASL  $060E
D863: 0E 0E 9E     ASL  $9E0E
D866: 0E 0E 0E     ASL  $0E0E
D869: 0E 0E 0E     ASL  $0E0E
D86C: 0E 0E 0E     ASL  $0E0E
D86F: 0E 1E 0E     ASL  $0E1E
D872: 0E 1E 0E     ASL  $0E1E
D875: 1E 06 00     ASL  $0006,X
D878: 90 06        BCC  $D880
D87A: 00           BRK  
D87B: 94 0E        STY  $0E,X
D87D: 0E 9E 0E     ASL  $0E9E
D880: 1E 0E 0E     ASL  $0E0E,X
D883: 0E 0E 1E     ASL  $1E0E
D886: 0E 0E 0E     ASL  $0E0E
D889: 0E 0E 0E     ASL  $0E0E
D88C: 0E 1E 0E     ASL  $0E1E
D88F: 0E 2E 0E     ASL  $0E2E
D892: 0E 0E 0E     ASL  $0E0E
D895: 0E 0E 0E     ASL  $0E0E
D898: 0E 0E 9E     ASL  $9E0E
D89B: 9E           ???  
D89C: 0E 90 06     ASL  $0690
D89F: 90 00        BCC  $D8A1
D8A1: 06 00        ASL  $00
D8A3: 00           BRK  
D8A4: 00           BRK  
D8A5: 00           BRK  
D8A6: 00           BRK  
D8A7: 00           BRK  
D8A8: 00           BRK  
D8A9: 80           ???  
D8AA: 80           ???  
D8AB: 80           ???  
D8AC: 00           BRK  
D8AD: 80           ???  
D8AE: 00           BRK  
D8AF: 80           ???  
D8B0: 00           BRK  
D8B1: 1E 1E 1E     ASL  $1E1E,X
D8B4: 1E 1E 1E     ASL  $1E1E,X
D8B7: 1E 1E 80     ASL  $801E,X
D8BA: 90 90        BCC  $D84C
D8BC: 90 90        BCC  $D84E
D8BE: 00           BRK  
D8BF: 90 00        BCC  $D8C1
D8C1: 00           BRK  
D8C2: 00           BRK  
D8C3: 00           BRK  
D8C4: 00           BRK  
D8C5: 00           BRK  
D8C6: 06 00        ASL  $00
D8C8: 00           BRK  
D8C9: 06 00        ASL  $00
D8CB: 00           BRK  
D8CC: 00           BRK  
D8CD: 00           BRK  
D8CE: 00           BRK  
D8CF: 00           BRK  
D8D0: 00           BRK  
D8D1: 00           BRK  
D8D2: 00           BRK  
D8D3: 00           BRK  
D8D4: 00           BRK  
D8D5: 00           BRK  
D8D6: 00           BRK  
D8D7: 00           BRK  
D8D8: 04           ???  
D8D9: 0E 0E 1E     ASL  $1E0E
D8DC: 0E 00 00     ASL  $0000
D8DF: 00           BRK  
D8E0: 00           BRK  
D8E1: 00           BRK  
D8E2: 00           BRK  
D8E3: 00           BRK  
D8E4: 00           BRK  
D8E5: 00           BRK  
D8E6: 00           BRK  
D8E7: 00           BRK  
D8E8: 00           BRK  
D8E9: 00           BRK  
D8EA: 00           BRK  
D8EB: 00           BRK  
D8EC: 00           BRK  
D8ED: 00           BRK  
D8EE: 06 00        ASL  $00
D8F0: 00           BRK  
D8F1: 06 00        ASL  $00
D8F3: 00           BRK  
D8F4: 00           BRK  
D8F5: 00           BRK  
D8F6: 00           BRK  
D8F7: 00           BRK  
D8F8: 0E 1E 1E     ASL  $1E1E
D8FB: 0E 0E 0E     ASL  $0E0E
D8FE: 0E 0E 0E     ASL  $0E0E
D901: 0E 0E 0E     ASL  $0E0E
D904: 0E 0E 0E     ASL  $0E0E
D907: 0E 0E 0E     ASL  $0E0E
D90A: 0E 0E 0E     ASL  $0E0E
D90D: 0E 00 00     ASL  $0000
D910: 00           BRK  
D911: 00           BRK  
D912: 00           BRK  
D913: 00           BRK  
D914: 00           BRK  
D915: 00           BRK  
D916: 06 00        ASL  $00
D918: 00           BRK  
D919: 06 06        ASL  $06
D91B: 06 06        ASL  $06
D91D: 06 06        ASL  $06
D91F: 06 06        ASL  $06
D921: 06 06        ASL  $06
D923: 06 06        ASL  $06
D925: 06 06        ASL  $06
D927: 06 06        ASL  $06
D929: 06 06        ASL  $06
D92B: 06 06        ASL  $06
D92D: 06 06        ASL  $06
D92F: 06 06        ASL  $06
D931: 06 06        ASL  $06
D933: 06 06        ASL  $06
D935: 06 06        ASL  $06
D937: 06 06        ASL  $06
D939: 06 06        ASL  $06
D93B: 06 06        ASL  $06
D93D: 06 06        ASL  $06
D93F: 00           BRK  
D940: 00           BRK  
D941: 00           BRK  
D942: 00           BRK  
D943: 00           BRK  
D944: 00           BRK  
D945: 00           BRK  
D946: 00           BRK  
D947: 00           BRK  
D948: 00           BRK  
D949: 00           BRK  
D94A: 00           BRK  
D94B: 00           BRK  
D94C: 00           BRK  
D94D: 00           BRK  
D94E: 00           BRK  
D94F: 00           BRK  
D950: 00           BRK  
D951: 00           BRK  
D952: 00           BRK  
D953: 00           BRK  
D954: 00           BRK  
D955: 00           BRK  
D956: 10 00        BPL  $D958
D958: 90 00        BCC  $D95A
D95A: 00           BRK  
D95B: 90 00        BCC  $D95D
D95D: 00           BRK  
D95E: 90 00        BCC  $D960
D960: 00           BRK  
D961: 00           BRK  
D962: 00           BRK  
D963: 00           BRK  
D964: 00           BRK  
D965: 00           BRK  
D966: 00           BRK  
D967: 00           BRK  
D968: 00           BRK  
D969: 00           BRK  
D96A: 80           ???  
D96B: 00           BRK  
D96C: 00           BRK  
D96D: 80           ???  
D96E: 00           BRK  
D96F: 00           BRK  
D970: 05 0B        ORA  $0B
D972: 0B           ???  
D973: 0B           ???  
D974: 0B           ???  
D975: 0B           ???  
D976: 0B           ???  
D977: 0B           ???  
D978: 0B           ???  
D979: 8B           ???  
D97A: 0B           ???  
D97B: 0B           ???  
D97C: 0B           ???  
D97D: 0B           ???  
D97E: 9B           ???  
D97F: 0B           ???  
D980: 0B           ???  
D981: 1B           ???  
D982: 0B           ???  
D983: 0B           ???  
D984: 0B           ???  
D985: 0B           ???  
D986: 1B           ???  
D987: 00           BRK  
D988: 00           BRK  
D989: 80           ???  
D98A: 00           BRK  
D98B: 80           ???  
D98C: 00           BRK  
D98D: 00           BRK  
D98E: 80           ???  
D98F: 00           BRK  
D990: 00           BRK  
D991: 00           BRK  
D992: 00           BRK  
D993: 00           BRK  
D994: 0C           ???  
D995: 0C           ???  
D996: 0C           ???  
D997: 0C           ???  
D998: 1C           ???  
D999: 0C           ???  
D99A: 0C           ???  
D99B: 0C           ???  
D99C: 9C           ???  
D99D: 0C           ???  
D99E: 0C           ???  
D99F: DC           ???  
D9A0: 0C           ???  
D9A1: 0C           ???  
D9A2: 0C           ???  
D9A3: 0C           ???  
D9A4: 1C           ???  
D9A5: 0C           ???  
D9A6: 0C           ???  
D9A7: 0C           ???  
D9A8: 0C           ???  
D9A9: 0C           ???  
D9AA: 0C           ???  
D9AB: 0C           ???  
D9AC: 9C           ???  
D9AD: 0C           ???  
D9AE: 0C           ???  
D9AF: 9C           ???  
D9B0: 0C           ???  
D9B1: 0C           ???  
D9B2: 0C           ???  
D9B3: 05 09        ORA  $09
D9B5: 00           BRK  
D9B6: 00           BRK  
D9B7: 00           BRK  
D9B8: 00           BRK  
D9B9: 00           BRK  
D9BA: 00           BRK  
D9BB: 00           BRK  
D9BC: 05 95        ORA  $95
D9BE: 05 05        ORA  $05
D9C0: 15 05        ORA  $05,X
D9C2: 05 05        ORA  $05
D9C4: 05 05        ORA  $05
D9C6: 05 05        ORA  $05
D9C8: 05 05        ORA  $05
D9CA: 05 05        ORA  $05
D9CC: 05 05        ORA  $05
D9CE: 05 05        ORA  $05
D9D0: 05 05        ORA  $05
D9D2: 05 05        ORA  $05
D9D4: 05 05        ORA  $05
D9D6: 05 05        ORA  $05
D9D8: 05 05        ORA  $05
D9DA: 15 05        ORA  $05,X
D9DC: 00           BRK  
D9DD: 00           BRK  
D9DE: 00           BRK  
D9DF: 00           BRK  
D9E0: 00           BRK  
D9E1: 00           BRK  
D9E2: 00           BRK  
D9E3: 00           BRK  
D9E4: 00           BRK  
D9E5: 05 05        ORA  $05
D9E7: 15 05        ORA  $05,X
D9E9: 05 05        ORA  $05
D9EB: 05 05        ORA  $05
D9ED: 05 05        ORA  $05
D9EF: 05 05        ORA  $05
D9F1: 05 05        ORA  $05
D9F3: 05 05        ORA  $05
D9F5: 05 05        ORA  $05
D9F7: 05 05        ORA  $05
D9F9: 05 05        ORA  $05
D9FB: 05 05        ORA  $05
D9FD: 05 05        ORA  $05
D9FF: 05 05        ORA  $05
DA01: 05 05        ORA  $05
DA03: 00           BRK  
DA04: 00           BRK  
DA05: 00           BRK  
DA06: 00           BRK  
DA07: 00           BRK  
DA08: 00           BRK  
DA09: 00           BRK  
DA0A: 00           BRK  
DA0B: 00           BRK  
DA0C: 00           BRK  
DA0D: 00           BRK  
DA0E: 00           BRK  
DA0F: 00           BRK  
DA10: 05 05        ORA  $05
DA12: 05 05        ORA  $05
DA14: 05 05        ORA  $05
DA16: 05 05        ORA  $05
DA18: 05 05        ORA  $05
DA1A: 05 05        ORA  $05
DA1C: 05 05        ORA  $05
DA1E: 05 05        ORA  $05
DA20: 05 05        ORA  $05
DA22: 05 05        ORA  $05
DA24: 05 05        ORA  $05
DA26: 05 05        ORA  $05
DA28: 00           BRK  
DA29: 00           BRK  
DA2A: 00           BRK  
DA2B: 00           BRK  
DA2C: 00           BRK  
DA2D: 00           BRK  
DA2E: 00           BRK  
DA2F: 00           BRK  
DA30: 00           BRK  
DA31: 00           BRK  
DA32: 00           BRK  
DA33: 00           BRK  
DA34: 00           BRK  
DA35: 00           BRK  
DA36: 00           BRK  
DA37: 00           BRK  
DA38: 00           BRK  
DA39: 00           BRK  
DA3A: 05 05        ORA  $05
DA3C: 05 05        ORA  $05
DA3E: 05 05        ORA  $05
DA40: 05 05        ORA  $05
DA42: 00           BRK  
DA43: 15 05        ORA  $05,X
DA45: 05 05        ORA  $05
DA47: 05 05        ORA  $05
DA49: 05 05        ORA  $05
DA4B: 05 05        ORA  $05
DA4D: 05 05        ORA  $05
DA4F: 00           BRK  
DA50: 00           BRK  
DA51: 00           BRK  
DA52: 00           BRK  
DA53: 10 00        BPL  $DA55
DA55: 00           BRK  
DA56: 00           BRK  
DA57: 00           BRK  
DA58: 00           BRK  
DA59: 90 00        BCC  $DA5B
DA5B: 90 00        BCC  $DA5D
DA5D: 80           ???  
DA5E: 90 80        BCC  $D9E0
DA60: 00           BRK  
DA61: 00           BRK  
DA62: 1B           ???  
DA63: 1B           ???  
DA64: 1B           ???  
DA65: 1B           ???  
DA66: 1B           ???  
DA67: 1B           ???  
DA68: 8B           ???  
DA69: 9B           ???  
DA6A: 8B           ???  
DA6B: 9B           ???  
DA6C: 8B           ???  
DA6D: 8B           ???  
DA6E: 9B           ???  
DA6F: 9B           ???  
DA70: 1B           ???  
DA71: 1B           ???  
DA72: 1B           ???  
DA73: 1B           ???  
DA74: 00           BRK  
DA75: 00           BRK  
DA76: 00           BRK  
DA77: 00           BRK  
DA78: 00           BRK  
DA79: 00           BRK  
DA7A: 00           BRK  
DA7B: 00           BRK  
DA7C: 00           BRK  
DA7D: 00           BRK  
DA7E: 00           BRK  
DA7F: 00           BRK  
DA80: 0C           ???  
DA81: 0C           ???  
DA82: 1C           ???  
DA83: 0C           ???  
DA84: 0C           ???  
DA85: 0C           ???  
DA86: 0C           ???  
DA87: 1C           ???  
DA88: 1C           ???  
DA89: 0C           ???  
DA8A: 80           ???  
DA8B: 00           BRK  
DA8C: 00           BRK  
DA8D: 00           BRK  
DA8E: 00           BRK  
DA8F: 00           BRK  
DA90: 00           BRK  
DA91: 00           BRK  
DA92: 00           BRK  
DA93: 00           BRK  
DA94: 00           BRK  
DA95: 00           BRK  
DA96: 00           BRK  
DA97: 00           BRK  
DA98: 90 00        BCC  $DA9A
DA9A: 00           BRK  
DA9B: 90 00        BCC  $DA9D
DA9D: 0C           ???  
DA9E: 0C           ???  
DA9F: 0C           ???  
DAA0: 1C           ???  
DAA1: 0C           ???  
DAA2: 0C           ???  
DAA3: 1C           ???  
DAA4: 0C           ???  
DAA5: 1C           ???  
DAA6: 0C           ???  
DAA7: 0C           ???  
DAA8: 00           BRK  
DAA9: 00           BRK  
DAAA: 00           BRK  
DAAB: 00           BRK  
DAAC: 00           BRK  
DAAD: 00           BRK  
DAAE: 10 00        BPL  $DAB0
DAB0: 00           BRK  
DAB1: 80           ???  
DAB2: 00           BRK  
DAB3: 00           BRK  
DAB4: 00           BRK  
DAB5: 80           ???  
DAB6: 00           BRK  
DAB7: 80           ???  
DAB8: 00           BRK  
DAB9: 00           BRK  
DABA: 00           BRK  
DABB: 00           BRK  
DABC: 00           BRK  
DABD: 10 00        BPL  $DABF
DABF: 00           BRK  
DAC0: 00           BRK  
DAC1: 00           BRK  
DAC2: 90 00        BCC  $DAC4
DAC4: 00           BRK  
DAC5: 90 00        BCC  $DAC7
DAC7: 00           BRK  
DAC8: 00           BRK  
DAC9: 00           BRK  
DACA: 00           BRK  
DACB: 00           BRK  
DACC: 00           BRK  
DACD: 00           BRK  
DACE: 00           BRK  
DACF: 00           BRK  
DAD0: 00           BRK  
DAD1: 00           BRK  
DAD2: 00           BRK  
DAD3: 00           BRK  
DAD4: 00           BRK  
DAD5: 00           BRK  
DAD6: 00           BRK  
DAD7: 00           BRK  
DAD8: 00           BRK  
DAD9: 02           ???  
DADA: 00           BRK  
DADB: 80           ???  
DADC: 80           ???  
DADD: 80           ???  
DADE: 00           BRK  
DADF: 80           ???  
DAE0: 00           BRK  
DAE1: 00           BRK  
DAE2: 00           BRK  
DAE3: 00           BRK  
DAE4: 10 00        BPL  $DAE6
DAE6: 00           BRK  
DAE7: 00           BRK  
DAE8: 00           BRK  
DAE9: 00           BRK  
DAEA: 00           BRK  
DAEB: 80           ???  
DAEC: 90 80        BCC  $DA6E
DAEE: 00           BRK  
DAEF: 90 00        BCC  $DAF1
DAF1: 00           BRK  
DAF2: 00           BRK  
DAF3: 00           BRK  
DAF4: 00           BRK  
DAF5: 00           BRK  
DAF6: 00           BRK  
DAF7: 00           BRK  
DAF8: 00           BRK  
DAF9: 00           BRK  
DAFA: 00           BRK  
DAFB: 00           BRK  
DAFC: 00           BRK  
DAFD: 00           BRK  
DAFE: 00           BRK  
DAFF: 00           BRK  
DB00: 80           ???  
DB01: 00           BRK  
DB02: 00           BRK  
DB03: 80           ???  
DB04: 00           BRK  
DB05: 80           ???  
DB06: 00           BRK  
DB07: 80           ???  
DB08: 00           BRK  
DB09: 00           BRK  
DB0A: 00           BRK  
DB0B: 00           BRK  
DB0C: 00           BRK  
DB0D: 00           BRK  
DB0E: 00           BRK  
DB0F: 00           BRK  
DB10: 90 00        BCC  $DB12
DB12: 00           BRK  
DB13: 00           BRK  
DB14: 80           ???  
DB15: 00           BRK  
DB16: 00           BRK  
DB17: 00           BRK  
DB18: 00           BRK  
DB19: 00           BRK  
DB1A: 00           BRK  
DB1B: 00           BRK  
DB1C: 00           BRK  
DB1D: 00           BRK  
DB1E: 00           BRK  
DB1F: 00           BRK  
DB20: 1E 1E 8E     ASL  $8E1E,X
DB23: 0E 0E 1E     ASL  $1E0E
DB26: 0E 0E 8E     ASL  $8E0E
DB29: 0E 1E 0E     ASL  $0E1E
DB2C: 0E 0E 1E     ASL  $1E0E
DB2F: 0E 0E 0E     ASL  $0E0E
DB32: 0E 0E 0E     ASL  $0E0E
DB35: 0E 1E 0E     ASL  $0E1E
DB38: 0E 9E 0E     ASL  $0E9E
DB3B: 9E           ???  
DB3C: 0E 0E 9E     ASL  $9E0E
DB3F: 0E 1E 0E     ASL  $0E1E
DB42: 0E 0E 1E     ASL  $1E0E
DB45: 0E 0E 00     ASL  $000E
DB48: 1E 0E 0E     ASL  $0E0E,X
DB4B: 0E 0E 1E     ASL  $1E0E
DB4E: 0E 0E 0E     ASL  $0E0E
DB51: 0E 0E 0E     ASL  $0E0E
DB54: 0E 0E 0E     ASL  $0E0E
DB57: 0E 0E 1E     ASL  $1E0E
DB5A: 0E 1E 0E     ASL  $0E1E
DB5D: 0E 1E 2E     ASL  $2E1E
DB60: 0E 0E 0E     ASL  $0E0E
DB63: 0E 9E 0E     ASL  $0E9E
DB66: 9E           ???  
DB67: 0E 0E 1E     ASL  $1E0E
DB6A: 2E 0E 1E     ROL  $1E0E
DB6D: 0E 0E 1E     ASL  $1E0E
DB70: 0C           ???  
DB71: 0C           ???  
DB72: 0C           ???  
DB73: 0C           ???  
DB74: 0C           ???  
DB75: 0C           ???  
DB76: 0C           ???  
DB77: 0C           ???  
DB78: 0C           ???  
DB79: 9C           ???  
DB7A: 0C           ???  
DB7B: 0C           ???  
DB7C: 9C           ???  
DB7D: 0C           ???  
DB7E: 9C           ???  
DB7F: 0C           ???  
DB80: 0C           ???  
DB81: 1C           ???  
DB82: 0C           ???  
DB83: 1C           ???  
DB84: 1C           ???  
DB85: 1C           ???  
DB86: 1C           ???  
DB87: 1C           ???  
DB88: 1C           ???  
DB89: 9C           ???  
DB8A: 1C           ???  
DB8B: 9C           ???  
DB8C: 1C           ???  
DB8D: 9C           ???  
DB8E: 9C           ???  
DB8F: 9C           ???  
DB90: 1C           ???  
DB91: 1C           ???  
DB92: 1C           ???  
DB93: 1C           ???  
DB94: 1C           ???  
DB95: 1C           ???  
DB96: 1C           ???  
DB97: 1C           ???  
DB98: 1C           ???  
DB99: 1C           ???  
DB9A: 1C           ???  
DB9B: 0C           ???  
DB9C: 1C           ???  
DB9D: 1C           ???  
DB9E: 1C           ???  
DB9F: 1C           ???  
DBA0: 1C           ???  
DBA1: 8C 0C 0C     STY  $0C0C
DBA4: 0C           ???  
DBA5: 8C 0C 9C     STY  $9C0C
DBA8: 1C           ???  
DBA9: 1C           ???  
DBAA: 1C           ???  
DBAB: 0C           ???  
DBAC: 1C           ???  
DBAD: 1C           ???  
DBAE: 1C           ???  
DBAF: 1C           ???  
DBB0: 1C           ???  
DBB1: 9C           ???  
DBB2: 1C           ???  
DBB3: 0C           ???  
DBB4: 1C           ???  
DBB5: 9C           ???  
DBB6: 9C           ???  
DBB7: 9C           ???  
DBB8: 1C           ???  
DBB9: 1C           ???  
DBBA: 1C           ???  
DBBB: 0C           ???  
DBBC: 1C           ???  
DBBD: 1C           ???  
DBBE: 1C           ???  
DBBF: 0C           ???  
DBC0: 0C           ???  
DBC1: 0C           ???  
DBC2: 0C           ???  
DBC3: 1C           ???  
DBC4: 0C           ???  
DBC5: 1C           ???  
DBC6: 0C           ???  
DBC7: 0C           ???  
DBC8: 0C           ???  
DBC9: 0C           ???  
DBCA: 9C           ???  
DBCB: 0C           ???  
DBCC: 0C           ???  
DBCD: 9C           ???  
DBCE: 1C           ???  
DBCF: 0C           ???  
DBD0: 0C           ???  
DBD1: 0C           ???  
DBD2: 2C 0C 0C     BIT  $0C0C
DBD5: 0C           ???  
DBD6: 0C           ???  
DBD7: 2C 0C 0C     BIT  $0C0C
DBDA: 0C           ???  
DBDB: 0C           ???  
DBDC: 0C           ???  
DBDD: 9C           ???  
DBDE: 0C           ???  
DBDF: 9C           ???  
DBE0: 1C           ???  
DBE1: 0C           ???  
DBE2: 1C           ???  
DBE3: 1C           ???  
DBE4: 0C           ???  
DBE5: 1C           ???  
DBE6: 0C           ???  
DBE7: 1C           ???  
DBE8: 00           BRK  
DBE9: 00           BRK  
DBEA: FF           ???  
DBEB: FF           ???  
DBEC: 00           BRK  
DBED: 00           BRK  
DBEE: FF           ???  
DBEF: FF           ???  
DBF0: 00           BRK  
DBF1: 00           BRK  
DBF2: FF           ???  
DBF3: FF           ???  
DBF4: 00           BRK  
DBF5: 00           BRK  
DBF6: FF           ???  
DBF7: FF           ???  
DBF8: 00           BRK  
DBF9: 00           BRK  
DBFA: FF           ???  
DBFB: FF           ???  
DBFC: 00           BRK  
DBFD: 00           BRK  
DBFE: FF           ???  
DBFF: FF           ???  