#!/usr/bin/env python3
"""Inventory extracted C64 PRGs: load address, size, strings, and 6502 density."""
from pathlib import Path
import hashlib,json,re
PRGS=sorted([p for p in Path('org_prg').iterdir() if p.is_file() and p.suffix.upper() in ('.PRG','.SEQ')])
def printable(b):
 out=[];s=''
 for x in b:
  if 32<=x<127:s+=chr(x)
  elif 0xc1<=x<=0xda:s+=chr(x-128)
  else:
   if len(s)>=4:out.append(s)
   s=''
 if len(s)>=4:out.append(s)
 return out
def main():
 rows=[]
 for p in PRGS:
  raw=p.read_bytes();load=int.from_bytes(raw[:2],'little');b=raw[2:];h=hashlib.sha256(raw).hexdigest();strings=printable(b)
  rows.append(dict(file=p.name,load=hex(load),end=hex(load+len(b)),payload_bytes=len(b),sha256=h,strings=strings[:30]))
 Path('analysis/prg_inventory.json').write_text(json.dumps(rows,indent=2))
 print(f'wrote analysis/prg_inventory.json ({len(rows)} files)')
if __name__=='__main__':main()
