from pathlib import Path
import sys,json
from PIL import Image,ImageDraw
P=Path(__file__).parent;sys.path.insert(0,str(P/'engine'))
import cpu_model as cm
cm.sy=json.loads((P/'symbols.json').read_text());cm.code=(P/'ENCOFREITOR.bin').read_bytes();cm.org=0x8000
D=json.loads((P/'levels.json').read_text());c=cm.EngineCPU();c.rununtil('title_wait');c.keys={'space'};c.rununtil('release_fire');c.keys=set();c.rununtil('main_wait');c.keys={'space'};c.rununtil('menu_release');c.keys=set();c.rununtil('loop')
pal=[(0,0,0),(0,0,205),(205,0,0),(205,0,205),(0,205,0),(0,205,205),(205,205,0),(205,205,205)]
for complete in (False,True,"collect"):
 sheet=Image.new('RGB',(4*266,6*218),(26,26,26));draw=ImageDraw.Draw(sheet)
 for i,l in enumerate(D['levels']):
  c.setv('collect_mode',int(complete=='collect'));c.setv('level',i);c.call('reset_level')
  if complete is True:c.setv('state',len(l['modules'])*3)
  c.call('compose');c.call('present');c.call('hud_colors');im=Image.new('RGB',(256,192));m=c.screen()
  for y in range(192):
   for x in range(256):
    a=m[6144+(y//8)*32+x//8];b=m[((y&192)<<5)+((y&7)<<8)+((y&56)<<2)+x//8];rgb=pal[(a&7) if b&(128>>(x%8)) else ((a>>3)&7)];im.putpixel((x,y),tuple(255 if v and a&64 else v for v in rgb))
  xx=(i%4)*266+5;yy=(i//4)*218+5;draw.text((xx,yy),f'{i+1:02d} {l["name"]}',fill=(255,220,110));sheet.paste(im,(xx,yy+16))
 sheet.save(P/('24_RECOLECCION.png' if complete=='collect' else '24_CONSTRUIDAS.png' if complete else '24_INICIO.png'))
