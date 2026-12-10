from pathlib import Path
import runpy
from PIL import Image,ImageDraw
ns=runpy.run_path(str(Path(__file__).with_name('test_modes.py')))
boot=ns['boot_menu'];select=ns['select'];cm=ns['cm'];P=Path(__file__).parent
pal=[(0,0,0),(0,0,205),(205,0,0),(205,0,205),(0,205,0),(0,205,205),(205,205,0),(205,205,205)]
def render(c,name):
 m=c.screen();im=Image.new('RGB',(256,192));pix=im.load()
 for y in range(192):
  for x in range(256):
   a=m[6144+(y//8)*32+x//8];b=m[((y&192)<<5)+((y&7)<<8)+((y&56)<<2)+x//8];rgb=pal[(a&7) if b&(128>>(x%8)) else ((a>>3)&7)];pix[x,y]=tuple(255 if v and a&64 else v for v in rgb)
 im.resize((768,576),Image.Resampling.NEAREST).save(P/name)
def frame(c,keys=()):
 c.keys=set(keys);c.step();c.rununtil('mini_loop')
c=boot();render(c,'MENU.png');select(c,1)
for i in range(56):frame(c,('space',) if i==47 else ())
assert c.v('time')<60;render(c,'GRUA_ASESINA.png')
c=boot();select(c,2)
for k in range(2):
 c.setv('mini_x',c.v('support_x'));c.call('stack_hit');c.pc=cm.sy['mini_loop']
for i in range(10):frame(c)
render(c,'A_DESTAJO.png')
print('PASS: real minigame loop, rendering and live timer')
