"""Native Spectrum ending screens, built from 8x8 bitmap cells and the approved font."""
from PIL import Image, ImageDraw
from itertools import groupby

def rle(raw):
 out=bytearray()
 for v,group in groupby(raw):
  n=len(list(group))
  while n:
   k=min(n,255);out.extend((k,v));n-=k
 out.append(0);return bytes(out)

def make_ending(mode,bank,ids):
 pix=Image.new('1',(256,192));d=ImageDraw.Draw(pix);attr=bytearray([71]*768)
 def tile(x,y,rows,c=71):
  attr[y*32+x]=c
  for j,v in enumerate(rows):
   for i in range(8):pix.putpixel((x*8+i,y*8+j),bool(v&(128>>i)))
 def glyph(x,y,ch,c=71):
  t=ord(ch);tile(x,y,bank[t*8:t*8+8],c)
 def text(y,t,c=71,x=None):
  if x is None:x=(32-len(t))//2
  for i,ch in enumerate(t):glyph(x+i,y,ch,c)
 def old(x,y,t,c=71):tile(x,y,bank[t*8:t*8+8],c)
 def shape(x,y,pattern,c):tile(x,y,[int(s,2) for s in pattern.split('/')],c)
 def solid(x,y,c):tile(x,y,[255]*8,c)
 def rule(y,c=70):
  for x in range(2,30):tile(x,y,[0,0,0,255,255,0,0,0],c)
 def worker(x,y):
  for j,t in enumerate(ids['player_idle']):old(x+j%2,y+j//2,t,70 if j<2 else 69)
 def big(y,t,c=70):
  x=(256-len(t)*16)//2
  for i,ch in enumerate(t):
   for j,v in enumerate(bank[ord(ch)*8:ord(ch)*8+8]):
    for k in range(8):
     if v&(128>>k):d.rectangle((x+i*16+k*2,y*8+j*2,x+i*16+k*2+1,y*8+j*2+1),fill=1)
  for xx in range(32):attr[y*32+xx]=c;attr[(y+1)*32+xx]=c
 if mode==0:
  big(1,'ENHORABUENA!');text(3,'24 OBRAS TERMINADAS',69);rule(4)
  # Crane and a completed five-storey building, lit windows.
  for y in range(6,17):old(5,y,ids['mast'],70)
  for x in range(5,24):old(x,5,ids['jib'],70)
  for y in range(6,9):old(24,y,ids['wire'],71)
  old(24,9,ids['bucket_simple'],70)
  for y in range(6,17):
   for x in range(10,22):
    if y%2==0 and 11<=x<=20:
     tile(x,y,[255,255,195,195,195,195,255,255],70 if (x+y)%3 else 71)
    else:tile(x,y,[255,255,129,129,129,129,255,255] if x in (10,21) else [255,255,0,0,0,0,0,0],7)
  for x in (15,16):tile(x,16,[255,129,129,129,129,129,129,129],69)
  worker(7,15)
  for x in range(3,29):old(x,17,ids['floor'],71)
  text(18,'MAESTRO ENCOFREITOR',69)
  text(19,'P.D. MANANA A LAS 7',70)
  text(20,'TENEMOS OTRA OBRA!',70)
 else:
  big(1,'POR FIN EN CASA');text(3,'274 MATERIALES RECOGIDOS',69);rule(4)
  # House and cutaway living room: roof, window, door, television, computer.
  for y in range(7,11):
   for x in range(4+(10-y),17-(10-y)):solid(x,y,66)
  # diagonal stepped roof borders and eaves
  for y in range(7,11):
   a=4+(10-y);z=16-(10-y)
   tile(a,y,[1,3,7,15,31,63,127,255],66)
   tile(z,y,[128,192,224,240,248,252,254,255],66)
  for y in range(11,17):
   for x in range(5,16):tile(x,y,[255]*8,7)
  for y in (12,13):
   for x in (7,8,9):tile(x,y,[255,129,129,255,129,129,129,255],70)
  for y in range(13,17):
   for x in (12,13):tile(x,y,[255,129,129,129,129,129,129,129],69)
  worker(3,15)
  # room wall, screen and rubber-key computer
  for x in range(18,30):tile(x,7,[255,0,0,0,0,0,0,0],69)
  for y in range(8,17):tile(18,y,[128]*8,69);tile(29,y,[1]*8,69)
  for x in range(20,29):
   for y in range(9,13):
    mask=128 if x==20 else 1 if x==28 else 0
    tile(x,y,[255]+[mask]*7 if y==9 else [mask]*7+[255] if y==12 else [mask]*8,71)
  text(10,'ENCO',70,22);text(11,'FREITOR',69,21)
  for x in range(21,27):tile(x,14,[255,129,189,189,189,129,255,0],71)
  for x,c in zip(range(23,27),(66,70,68,69)):tile(x,13,[0,0,0,0,0,255,255,0],c)
  for x in range(20,28):old(x,15,ids['floor'],71)
  for x in (21,26):tile(x,16,[24]*8,71)
  tile(19,13,[60,126,60,60,24,0,0,0],70);tile(19,14,[24,60,126,60,28,30,0,0],69);tile(19,15,[126,66,66,66,66,66,0,0],71)
  for x in range(2,30):old(x,17,ids['floor'],71)
  text(18,'EL UNICO VIDEOJUEGO EN EL QUE',69)
  text(19,'SALES DE TRABAJAR PARA',70)
  text(20,'SEGUIR TRABAJANDO.',70)
 text(22,'PUNTOS:      ',71,6);text(23,'FUEGO PARA CONTINUAR',71)
 # native bitmap ordering
 raw=bytearray(6144)
 for y in range(192):
  for x in range(32):
   raw[((y&192)<<5)+((y&7)<<8)+((y&56)<<2)+x]=sum((128>>i) for i in range(8) if pix.getpixel((x*8+i,y)))
 return bytes(raw)+bytes(attr)
