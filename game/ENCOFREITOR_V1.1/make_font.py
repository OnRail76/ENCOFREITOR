"""Hand-drawn native 8x8 bitmap typography, inspired by the approved concept.
All rows are MSB first. ASCII 32..95 remains the GRIT tile ABI.
"""
from pathlib import Path
from PIL import Image,ImageDraw
from engine.formats import screen_addr
P=Path(__file__).parent
# 7-bit design, 7 scanlines, last scanline blank for line spacing.
# Double-pixel stems, open counters, distinct I/1, O/0, B/8, S/5.
patterns={
'A':'1c 36 63 63 7f 63 63','B':'7e 63 63 7e 63 63 7e','C':'3e 63 60 60 60 63 3e','D':'7c 66 63 63 63 66 7c','E':'7f 60 60 7c 60 60 7f','F':'7f 60 60 7c 60 60 60','G':'3e 63 60 6f 63 63 3f','H':'63 63 63 7f 63 63 63','I':'3e 0c 0c 0c 0c 0c 3e','J':'0f 03 03 03 63 63 3e','K':'63 66 6c 78 6c 66 63','L':'60 60 60 60 60 60 7f','M':'63 77 7f 6b 63 63 63','N':'63 73 7b 6f 67 63 63','O':'3e 63 63 63 63 63 3e','P':'7e 63 63 7e 60 60 60','Q':'3e 63 63 63 6b 66 3b','R':'7e 63 63 7e 6c 66 63','S':'3f 60 60 3e 03 03 7e','T':'7f 0c 0c 0c 0c 0c 0c','U':'63 63 63 63 63 63 3e','V':'63 63 63 63 36 36 1c','W':'63 63 63 6b 7f 77 63','X':'63 36 1c 1c 1c 36 63','Y':'63 63 36 1c 0c 0c 0c','Z':'7f 03 06 0c 18 30 7f',
'0':'3e 63 67 6b 73 63 3e','1':'0c 1c 0c 0c 0c 0c 3f','2':'3e 63 03 0e 38 60 7f','3':'7e 03 03 1e 03 03 7e','4':'06 0e 1e 36 7f 06 06','5':'7f 60 60 7e 03 63 3e','6':'1e 30 60 7e 63 63 3e','7':'7f 03 06 0c 18 18 18','8':'3e 63 63 3e 63 63 3e','9':'3e 63 63 3f 03 06 3c',
' ':'00 00 00 00 00 00 00','!':'0c 0c 0c 0c 0c 00 0c','?':'3e 63 03 0e 0c 00 0c',':':'00 0c 0c 00 0c 0c 00','.':'00 00 00 00 00 0c 0c',',':'00 00 00 00 0c 0c 18','-':'00 00 00 3e 00 00 00','/':'03 06 06 0c 18 30 60','>':'30 18 0c 06 0c 18 30','<':'06 0c 18 30 18 0c 06','+':'00 0c 0c 3f 0c 0c 00','=':'00 00 3f 00 3f 00 00','_':'00 00 00 00 00 00 7f','(':'06 0c 18 18 18 0c 06',')':'30 18 0c 0c 0c 18 30','*':'00 36 1c 7f 1c 36 00',"'":'0c 0c 18 00 00 00 00','"':'36 36 24 00 00 00 00','#':'36 36 7f 36 7f 36 36','%':'63 66 0c 18 30 66 46','&':'38 6c 38 76 63 66 3b','@':'3e 63 6f 6b 6f 60 3e','$':'0c 3f 6c 3e 1b 7e 0c','[':'1e 18 18 18 18 18 1e',']':'3c 0c 0c 0c 0c 0c 3c','\\':'60 30 30 18 0c 06 03','^':'08 1c 36 63 00 00 00',
}
patterns[";"]="00 0c 0c 00 0c 0c 18"
assert set(patterns)==set(map(chr,range(32,96)))
# Heavy display: horizontal bars doubled on the 8th scanline, all glyphs still 8x8.
rows={c:[int(v,16)<<1 for v in s.split()] for c,s in patterns.items()}
hud={c:bytes(r+[0]) for c,r in rows.items()}
heavy={c:bytes([r[0]]+r) for c,r in rows.items()}
for name,font in [('font_hud',hud),('font_industrial',heavy)]:
 (P/'assets'/f'{name}.bin').write_bytes(b''.join(font[chr(i)] for i in range(32,96)))
 im=Image.new('RGB',(16*8,4*8));d=ImageDraw.Draw(im)
 for i in range(64):
  for y,v in enumerate(font[chr(32+i)]):
   for x in range(8):
    if v&(128>>x):d.point((i%16*8+x,i//16*8+y),fill=(255,255,255) if name=='font_hud' else (255,255,0))
 im.resize((768,192),Image.Resampling.NEAREST).save(P/'assets'/f'{name}.png')
def bitmap(text,font):
 im=Image.new('1',(8*len(text),8));d=ImageDraw.Draw(im)
 for i,c in enumerate(text):
  for y,v in enumerate(font[c]):
   for x in range(8):
    if v&(128>>x):d.point((i*8+x,y),fill=1)
 return im
# Retain the original SCR illustration, stripes and attributes. Replace text in place.
# Keep original title source so regeneration is idempotent.
orig=P/'assets/title_original.scr'
if not orig.exists():orig.write_bytes((P/'assets/title.scr').read_bytes())
scr=bytearray(orig.read_bytes())
def write_region(im,x,y,w,h,colour):
 assert x%8==y%8==w%8==h%8==0
 for j in range(h):
  for i in range(w//8):
   scr[screen_addr(y+j,x//8+i)-0x4000]=sum((128>>k) for k in range(8) if im.getpixel((i*8+k,j)))
 for j in range(y//8,(y+h)//8):
  for i in range(x//8,(x+w)//8):scr[6144+j*32+i]=colour

def line(text,y,colour):
 im=Image.new('1',(256,8));s=bitmap(text,hud);im.paste(s,((256-s.width)//2,0));write_region(im,0,y,256,8,colour)
# Full-width heavyweight display lettering, each glyph individually spaced.
im=Image.new('1',(256,24));text='ENCOFREITOR';w=19;gap=2;x=(256-(len(text)*w+(len(text)-1)*gap))//2
for c in text:
 g=bitmap(c,heavy).crop((0,0,7,8)).resize((w,21),Image.Resampling.NEAREST);im.paste(g,(x,0));x+=w+gap
write_region(im,0,24,256,24,70)
for y,t,c in [(48,'CONSTRUYE. ENCOFRA.',71),(56,'COLOCA. REPITE.',71),(128,'EL UNICO VIDEOJUEGO EN EL QUE',71),(136,'SALES DE TRABAJAR PARA',71),(144,'SEGUIR TRABAJANDO.',71),(160,'PULSA FUEGO',70),(176,'2026 TONY C. WARE',69)]:line(t,y,c)
(P/'assets/title.scr').write_bytes(scr)
# Menu logo: 22 bytes per scanline, 16 scanlines. Stored in row-major order.
logo=bitmap('ENCOFREITOR',heavy).resize((176,16),Image.Resampling.NEAREST)
(P/'assets/menu_logo.bin').write_bytes(logo.tobytes())
