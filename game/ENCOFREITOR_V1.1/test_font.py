from pathlib import Path
import sys,json
from PIL import Image
P=Path(__file__).parent;sys.path.insert(0,str(P/'engine'))
import cpu_model as cm
from formats import screen_addr,read_tap
cm.sy=json.loads((P/'symbols.json').read_text());cm.code=(P/'ENCOFREITOR.bin').read_bytes();cm.org=0x8000
assert read_tap((P/'ENCOFREITOR_V1.1.tap').read_bytes())[-1][1]==cm.code
start=cm.sy['glyphs']-cm.org+32*8
assert cm.code[start:start+512]==(P/'assets/font_hud.bin').read_bytes()
assert len(set(cm.code[start+i*8:start+i*8+8] for i in range(64)))==64
c=cm.EngineCPU();c.rununtil('title_wait');assert c.screen()==(P/'assets/title.scr').read_bytes()
def render(name):
 m=c.screen();im=Image.new('RGB',(256,192));pix=im.load()
 for y in range(192):
  for x in range(256):
   a=m[6144+y//8*32+x//8];b=m[screen_addr(y,x//8)-0x4000];i=(a&7) if b&(128>>(x%8)) else ((a>>3)&7);v=255 if a&64 else 205;pix[x,y]=(v if i&2 else 0,v if i&4 else 0,v if i&1 else 0)
 im.resize((768,576),Image.Resampling.NEAREST).save(P/name)
render('TITULO.png')
c.keys={'space'};c.rununtil('release_fire');c.keys=set();c.rununtil('main_wait')
def check_logo():
 m=c.screen();raw=b''.join(m[screen_addr(y,5)-0x4000:screen_addr(y,5)-0x4000+22] for y in range(16,32));assert raw==(P/'assets/menu_logo.bin').read_bytes()
 for y in (2,3):assert m[6144+y*32+5:6144+y*32+27]==bytes([70]*22)
check_logo();render('MENU.png')
c.keys={'a'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('main_wait');check_logo()
c.keys={'q'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('main_wait');check_logo()
c.keys={'space'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('loop');render('ARCADE.png')
print('PASS: native ASCII bank (64 distinct glyphs), TAP, title SCR, menu logo, selection redraw, Arcade transition')
