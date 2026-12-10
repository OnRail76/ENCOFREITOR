from pathlib import Path
import sys,json
from PIL import Image
P=Path(__file__).parent;sys.path.insert(0,str(P/'engine'))
import cpu_model as cm
from formats import screen_addr,read_tap
cm.sy=json.loads((P/'symbols.json').read_text());cm.code=(P/'ENCOFREITOR.bin').read_bytes();cm.org=0x8000
assert read_tap((P/'ENCOFREITOR_V1.1.tap').read_bytes())[-1][1]==cm.code

def render(c,name):
 m=c.screen();im=Image.new('RGB',(256,192));pix=im.load()
 for y in range(192):
  for x in range(256):
   a=m[6144+y//8*32+x//8];b=m[screen_addr(y,x//8)-0x4000];i=(a&7) if b&(128>>(x%8)) else ((a>>3)&7);v=255 if a&64 else 205;pix[x,y]=(v if i&2 else 0,v if i&4 else 0,v if i&1 else 0)
 im.resize((768,576),Image.Resampling.NEAREST).save(P/name)
for mode in (0,1):
 c=cm.EngineCPU();c.rununtil('title_wait');c.setv('level',23);c.setv('collect_mode',mode);c.call('reset_level');c.setv('state',c.v('stage_limit'));c.setv('collect_left',0);c.setv('px',c.v('exit_x'));c.setv('py',c.v('exit_y'));c.setv('time',0);c.m[cm.sy['score']:cm.sy['score']+2]=(12345).to_bytes(2,'little');c.call('check_exit');assert c.v('state')==241
 c.pc=cm.sy['end_state'];c.rununtil('ending_song');assert c.m[0x5800+19*32:0x5800+21*32]==bytes(64)
 assert c.m[cm.sy['new_map']+22*32+17:cm.sy['new_map']+22*32+22]==b'13345'
 render(c,f'FINAL_{mode}_ANTES.png');h=len(c.halt_times);c.rununtil('ending_wait');assert len(c.halt_times)-h>=48;assert c.m[0x5800+19*32:0x5800+21*32]==bytes([70]*64);assert any(v&16 for v in c.border)
 # Full bitmap should equal expected SCR except actual score; animation changes only attributes.
 scr=(P/f'FINAL_{mode}.scr').read_bytes();expected=bytearray(scr[:6144]);
 for y in range(176,184):
  off=screen_addr(y,17)-0x4000;expected[off:off+5]=c.screen()[off:off+5]
 assert c.screen()[:6144]==bytes(expected)
 render(c,'FINAL_ARCADE.png' if mode==0 else 'FINAL_RECOGE.png')
 c.keys={'space'};c.step();c.rununtil('release_fire');c.keys=set();c.rununtil('title_wait');assert c.screen()==(P/'assets/title.scr').read_bytes()
 print('PASS: final mode',mode,'native final screen, score 13345, reveal, beeper, return to title')
# Penultimate phase stays on ordinary progression; loss on final level not victory.
for lvl,st,dest in [(22,241,'win_wait'),(23,242,'game_over')]:
 c=cm.EngineCPU();c.rununtil('title_wait');c.setv('level',lvl);c.setv('state',st);c.pc=cm.sy['end_state'];c.rununtil(dest);print('PASS: ordinary screen',lvl,st,dest)
# Director shortcut must be distinguishable from a completed campaign.
c=cm.EngineCPU();c.rununtil('title_wait');c.setv('level',23);c.setv('god',1);c.setv('state',241);c.pc=cm.sy['end_state'];c.rununtil('ending_wait');assert b'FINAL - PRUEBA DIRECTOR' in bytes(c.m[cm.sy['new_map']+96:cm.sy['new_map']+128]);print('PASS: director preview explicitly labelled')
# Independent minigame results: three crane ranks, actual session record and stack record.
for mode,score,rank in [(1,1000,b'GRUISTA NOVATO'),(1,5000,b'GRUISTA EXPERTO'),(1,12000,b'MAESTRO DE LA GRUA'),(2,4500,b'')]:
 c=cm.EngineCPU();c.rununtil('title_wait');c.setv('mini_mode',mode);c.call('mini_init');c.setv('mini_end',1);c.setv('mini_clear',0);c.setv('time',0);c.m[cm.sy['score']:cm.sy['score']+2]=score.to_bytes(2,'little')
 if mode==2:c.call('stack_setup')
 c.pc=cm.sy['mini_finish'];c.rununtil('mini_result_wait');m=bytes(c.m[cm.sy['new_map']:cm.sy['new_map']+768]);assert m[14*32+17:14*32+22]==f'{score:05d}'.encode();assert rank in m
 if score==12000:render(c,'FINAL_GRUA.png')
 if mode==2:render(c,'FINAL_DESTAJO.png')
 print('PASS: result mode',mode,'score',score,'record and rank')
