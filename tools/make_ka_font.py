"""Build game/public/fonts/kennedy-approach.ttf from the recovered KA
menu charset (OPTIONS.charset in game/src/port/assets.ts, L.PRG @ $3800)
and the GLYPH char->screencode map. Each 8x8 bitmap cell becomes a
simple-glyph outline at 1000 upem, 1em advance; lowercase maps to the
uppercase forms, exactly as the charset renders on the C64. Only the
characters of the "Ported by" credit are baked in."""
import re, base64, struct, math, os
ROOT=os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ts=open(f'{ROOT}/game/src/port/assets.ts').read()
m=re.search(r'export const GLYPH[^=]*=\s*(\{.*?\});',ts,re.S)
GLYPH={k:int(v) for k,v in re.findall(r'"([^"]+)":\s*(\d+)',m.group(1))}
oi=ts.index('export const OPTIONS')
CS=base64.b64decode(re.search(r"charset:b64\('([^']+)'\)",ts[oi:]).group(1))
TEXT='Ported by LUKAMI (c)2026'  # chars baked into the webfont
chars=sorted(set(TEXT))
UPM=1000; PX=125
def rows_of(code):
    return [CS[code*8+r] if code*8+r < len(CS) else 0 for r in range(8)]
def contours(code):
    cons=[]
    for r,b in enumerate(rows_of(code)):
        y1=UPM-PX*r; y0=y1-PX; x=0
        while x<8:
            if b & (0x80>>x):
                x0=x
                while x<8 and (b & (0x80>>x)): x+=1
                cons.append([(x0*PX,y0),(x*PX,y0),(x*PX,y1),(x0*PX,y1)])
            else: x+=1
    return cons
def enc_glyph(cons):
    if not cons: return b''
    pts=[p for c in cons for p in c]
    ends=[]; n=0
    for c in cons: n+=len(c); ends.append(n-1)
    xs=[p[0] for p in pts]; ys=[p[1] for p in pts]
    out=struct.pack('>hhhhh',len(cons),min(xs),min(ys),max(xs),max(ys))
    out+=struct.pack('>'+'H'*len(ends),*ends)
    out+=struct.pack('>H',0)
    out+=bytes([1]*len(pts))
    px=0
    for x,y in pts: out+=struct.pack('>h',x-px); px=x
    py=0
    for x,y in pts: out+=struct.pack('>h',y-py); py=y
    return out
glyphs=[]; gid={}
box=[[(125,125),(875,125),(875,875),(125,875)]]
glyphs.append((enc_glyph(box),1000,125))
for ch in chars:
    cons=contours(GLYPH[ch.upper()])
    gid[ch]=len(glyphs)
    lsb=min([p[0] for c in cons for p in c],default=0)
    glyphs.append((enc_glyph(cons),1000,lsb))
num=len(glyphs)
glyf=b''; loca=[0]
for g,a,l in glyphs:
    glyf+=g; glyf+=b'\0'*((4-len(g)%4)%4); loca.append(len(glyf))
segs=sorted((ord(c),gid[c]) for c in chars)
endC=[s[0] for s in segs]; startC=endC[:]
idD=[(g-c)&0xFFFF for c,g in segs]; idR=[0]*len(segs)
endC.append(0xFFFF); startC.append(0xFFFF); idD.append(1); idR.append(0)
seg=len(startC); sr=1<<int(math.floor(math.log2(seg)))
cmap4=struct.pack('>14sHHHHHH'.replace('14s','H'),4,16+8*seg,0,seg*2,sr*2,int(math.log2(sr)),2*seg-sr*2)
cmap4=struct.pack('>HHHHHHH',4,16+8*seg,0,seg*2,sr*2,int(math.log2(sr)),2*seg-sr*2)
cmap4+=struct.pack('>'+'H'*seg,*endC)+struct.pack('>H',0)+struct.pack('>'+'H'*seg,*startC)
cmap4+=struct.pack('>'+'H'*seg,*idD)+struct.pack('>'+'H'*seg,*idR)
cmap=struct.pack('>HH',0,1)+struct.pack('>HHI',3,1,12)+cmap4
hmtx=b''.join(struct.pack('>Hh',a,l) for _,a,l in glyphs)
loca_t=struct.pack('>'+'I'*len(loca),*loca)
xs=[];ys=[]
for ch in chars:
    for c in contours(GLYPH[ch.upper()]):
        for x,y in c: xs.append(x); ys.append(y)
head=struct.pack('>IIIIHHQQhhhhHHhhh',0x00010000,0x00010000,0,0x5F0F3CF5,0x0003,UPM,0,0,min(xs),min(ys),max(xs),max(ys),0,8,2,1,0)
assert len(head)==54,len(head)
hhea=struct.pack('>IhhhHhhh',0x00010000,1000,-250,0,1000,0,0,max(xs))+struct.pack('>hhh',1,0,0)+struct.pack('>hhhh',0,0,0,0)+struct.pack('>HH',0,num)
assert len(hhea)==36,len(hhea)
maxp=struct.pack('>I',0x00010000)+struct.pack('>14H',num,64,32,0,0,2,0,0,0,0,0,0,0,0)
assert len(maxp)==32
os2=struct.pack('>HhHHH',4,1000,400,5,0)
os2+=struct.pack('>8h',375,375,0,0,375,375,0,0)+struct.pack('>2h',250,500)
os2+=struct.pack('>h',0)+b'\x00'*10
os2+=struct.pack('>4I',0,0,0,0)+b'KA  '
os2+=struct.pack('>HHH',0x40,min(ord(c) for c in chars),max(ord(c) for c in chars))
os2+=struct.pack('>hhh',1000,-250,0)+struct.pack('>HH',1000,250)
os2+=struct.pack('>2I',0,0)
os2+=struct.pack('>hhHHH',0,0,0,0,0)
assert len(os2)==96,len(os2)
recs=[]; storage=b''
for nid,s in [(1,'Kennedy Approach'),(2,'Regular'),(4,'Kennedy Approach'),(6,'KennedyApproach')]:
    b=s.encode('utf-16-be'); recs.append((nid,len(b),len(storage))); storage+=b
name=struct.pack('>HHH',0,len(recs),6+12*len(recs))
for nid,l,o in recs: name+=struct.pack('>HHHHHH',3,1,0x0409,nid,l,o)
name+=storage
post=struct.pack('>IihhI',0x00030000,0,0,0,1)+struct.pack('>4I',0,0,0,0)
assert len(post)==32,len(post)
tables={'OS/2':os2,'cmap':cmap,'glyf':glyf,'head':head,'hhea':hhea,'hmtx':hmtx,'loca':loca_t,'maxp':maxp,'name':name,'post':post}
def csum(data):
    data=data+b'\0'*((4-len(data)%4)%4)
    return sum(struct.unpack('>'+'I'*(len(data)//4),data))&0xFFFFFFFF
tags=sorted(tables); nt=len(tags); sr2=1<<int(math.floor(math.log2(nt)))
header=struct.pack('>IHHHH',0x00010000,nt,sr2*16,int(math.log2(sr2)),nt*16-sr2*16)
off=len(header)+16*nt; entries=b''; body=b''; offs={}
for tag in tags:
    data=tables[tag]; offs[tag]=off
    entries+=tag.encode()+struct.pack('>III',csum(data),off,len(data))
    body+=data+b'\0'*((4-len(data)%4)%4); off+=len(data)+((4-len(data)%4)%4)
font=bytearray(header+entries+body)
adj=(0xB1B0AFBA-csum(bytes(font)))&0xFFFFFFFF
struct.pack_into('>I',font,offs['head']+8,adj)
out=f'{ROOT}/game/public/fonts/kennedy-approach.ttf'
open(out,'wb').write(bytes(font))
assert csum(bytes(font))==0xB1B0AFBA
print('OK',out,len(font),'bytes glyphs',num)
