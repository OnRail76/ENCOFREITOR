from pathlib import Path
import sys,json
from PIL import Image
P=Path(__file__).parent;sys.path.insert(0,str(P/'engine'))
import cpu_model as cm
from formats import screen_addr
cm.sy=json.loads((P/'symbols.json').read_text());cm.code=(P/'ENCOFREITOR.bin').read_bytes();cm.org=0x8000

def render(c,name):
 m=c.screen();im=Image.new('RGB',(256,192));pix=im.load()
 for y in range(192):
  for x in range(256):
   a=m[6144+y//8*32+x//8];b=m[screen_addr(y,x//8)-0x4000];i=(a&7) if b&(128>>(x%8)) else ((a>>3)&7);v=255 if a&64 else 205;pix[x,y]=(v if i&2 else 0,v if i&4 else 0,v if i&1 else 0)
 im.resize((768,576),Image.Resampling.NEAREST).save(P/name)
# Real input opens director, toggles collect and picks a phase.
c=cm.EngineCPU();c.rununtil('title_wait');c.keys={'a','space'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('menu_wait');assert c.v('god')==1
c.keys={'m'};c.step();c.rununtil('menu_m_release');c.keys=set();c.rununtil('menu_wait');assert c.v('collect_mode')==1
c.keys={'q'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('menu_wait');assert c.v('selected')==1
c.keys={'space'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('loop');assert c.v('level')==1 and c.v('collect_mode')==1
print('PASS: director M toggle and selected level in collection mode')
c.setv('god',0);c.setv('level',8);c.call('reset_level');assert c.v('collect_left')==10
render(c,'RECOGE_Y_LARGATE.png')
# Pick one real item, ensure it remains collected after death.
ram=cm.sy['collect_ram'];x,y=c.m[ram:ram+2];c.setv('px',x);c.setv('py',y);c.call('collect_pick');assert c.v('collect_left')==9
c.setv('px',16);c.setv('py',22);c.setv('carry',1);c.setv('grace',0);c.push(0x2222);c.pc=cm.sy['lose_life'];c.rununtil('death_wait');assert c.v('death_flash')==1 and c.v('lives')==2
assert c.m[0x5800+25:0x5800+30]==bytes([87]*5) and c.m[0x5ae0]==66
render(c,'ACCIDENTE.png');h=len(c.halt_times);c.rununtil(0x2222);assert len(c.halt_times)-h==36 and c.v('grace')==100 and c.v('collect_left')==9 and c.v('carry')==0
assert c.v('px')==c.v('start_x') and c.v('py')==22
# Nonzero audio pulses and border flash observed by the instruction-level model.
assert any(v&16 for v in c.border) and 2 in c.border
c.call('compose');c.call('present');c.call('hud_colors');assert c.m[0x5800+25:0x5800+30]==bytes([66]*5)
# Guard: cannot exit with materials left even standing at destination.
c.setv('px',c.v('exit_x'));c.setv('py',c.v('exit_y'));c.call('check_exit');assert c.v('state')==c.v('stage_limit')
# Exact last pickup opens exit, and advancing through normal win screen starts next collection level.
pts=json.loads((P/'collect_points.json').read_text())[8]
for k in range(len(pts)):
 x,y=c.m[ram+2*k:ram+2*k+2]
 if x:c.setv('px',x);c.setv('py',y);c.call('collect_pick')
assert c.v('collect_left')==0;c.setv('px',c.v('exit_x'));c.setv('py',c.v('exit_y'));c.call('check_exit');assert c.v('state')==241
c.pc=cm.sy['end_state'];c.rununtil('win_wait');c.keys={'space'};c.step();c.rununtil('release_fire');c.keys=set();c.rununtil('loop');assert c.v('level')==9 and c.v('collect_mode')==1 and c.v('lives')==2 and c.v('collect_left')==10
# Lethal foreman in collection, God mode still safe, final death goes to Game Over.
c.setv('py',22);c.setv('px',c.v('boss_x'));c.setv('grace',0);c.call('hazards');assert c.v('lives')==1
c.setv('god',1);c.call('lose_life');assert c.v('lives')==1
c.setv('god',0);c.call('lose_life');assert c.v('state')==242 and c.v('lives')==0
print('PASS: visible death, 36 HALTs, audio/border, red HUD, respawn, persistent materials, locked exit, next phase, enemy damage, god and game over')
