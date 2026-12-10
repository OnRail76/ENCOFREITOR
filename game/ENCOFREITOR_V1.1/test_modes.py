from pathlib import Path
import sys,json
P=Path(__file__).parent;sys.path.insert(0,str(P/'engine'))
import cpu_model as cm
from formats import read_tap
cm.sy=json.loads((P/'symbols.json').read_text());cm.code=(P/'ENCOFREITOR.bin').read_bytes();cm.org=0x8000
assert read_tap((P/'ENCOFREITOR_V1.1.tap').read_bytes())[-1][1]==cm.code

def boot_menu():
 c=cm.EngineCPU();c.rununtil('title_wait');assert c.screen()==(P/'assets/title.scr').read_bytes();c.keys={'space'};c.rununtil('release_fire');c.keys=set();c.rununtil('main_wait');return c

def select(c,n):
 for _ in range(n):
  c.keys={'a'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('main_wait')
 assert c.v('mode_sel')==n
 c.keys={'space'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('loop' if n==0 else 'mini_loop')

def word(c,n):return int.from_bytes(c.m[cm.sy[n]:cm.sy[n]+2],'little')
def putword(c,n,v):c.m[cm.sy[n]:cm.sy[n]+2]=v.to_bytes(2,'little')

c=boot_menu();select(c,0);assert c.v('level')==0 and c.v('lives')==3
print('PASS: Arcade selection and boot')
c=boot_menu();select(c,1);assert c.v('time')==60 and c.v('mini_mode')==1
# Two simultaneous hits, no damage if worker already stunned; points and streak from compiled routine.
for i in range(5):c.setv(f'w{i}x',0)
c.setv('mini_x',13);c.setv('w0x',13);c.setv('w1x',14);c.call('killer_hit');assert c.v('hits')==2 and word(c,'score')==1350 and c.v('streak')==1
c.call('killer_hit');assert c.v('streak')==0 and word(c,'score')==1350
for k in range(3):
 c.setv('w0x',13);c.setv('w0stun',0);c.call('killer_hit')
assert c.v('streak')==3 and word(c,'score')==1750
# Edge escape and real second countdown.
c.setv('w0x',29);c.setv('w0dir',1);c.setv('w0stun',0);c.setv('mini_tick',0);c.call('worker_0');assert c.v('escaped')==1 and c.v('w0x')==0
c.setv('time',1);c.setv('subtime',48);c.setv('elapsed',2);c.call('killer_clock');assert c.v('mini_end')==1 and c.v('time')==0
c.call('update_record');assert word(c,'record_killer')==1750
c.call('mini_compose');c.call('present');print('PASS: crane hits, double hit, streak, escape, timer, record, render')
# Each bonus variant completes at exact alignment. Partial overlaps clip and miss ends.
c=boot_menu();select(c,2);assert c.v('mini_mode')==2
for variant,rows in enumerate([6,6,4,10,8]):
 c.setv('variant',variant);c.setv('stack_n',0);c.setv('mini_end',0);c.setv('mini_clear',0);c.setv('perfect_run',0);putword(c,'score',0);c.call('stack_setup')
 for k in range(rows):
  c.setv('mini_x',c.v('support_x')+(1 if variant==2 and c.v('support_w')>c.v('piece_w') else 0));c.call('stack_hit');assert c.v('stack_n')==k+1,(variant,k,c.v('stack_n'))
 assert c.v('mini_end')==1 and c.v('mini_clear')==1
 assert word(c,'score')==rows*500+(rows//5)*2500
 c.call('mini_compose');c.call('present');print('PASS: stack variant',variant+1,rows,'rows')
c.setv('variant',0);c.setv('stack_n',0);c.setv('mini_end',0);c.setv('mini_clear',0);putword(c,'score',0);c.call('stack_setup');c.setv('mini_x',14);c.call('stack_hit');assert c.v('placed_w')==4 and word(c,'score')==250 and c.v('piece_w')==4
c.setv('mini_x',3);c.call('stack_hit');assert c.v('mini_end')==1 and c.v('mini_clear')==0
print('PASS: clipping and miss')
# Real campaign transition, without modifying campaign's construction routines.
c=boot_menu();select(c,0);c.setv('level',3);c.setv('state',241);putword(c,'score',1000);c.setv('lives',3);c.rununtil('win_wait');c.keys={'space'};c.step();c.rununtil('release_fire');c.keys=set();c.rununtil('mini_loop');assert c.v('mini_mode')==0 and c.v('variant')==0
# Complete bonus using native routines and confirm result: progression, score and life retained.
for k in range(6):c.setv('mini_x',c.v('support_x'));c.call('stack_hit')
c.pc=cm.sy['mini_loop'];c.rununtil('mini_result_wait');assert c.v('lives')==4
c.keys={'space'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('loop');assert c.v('level')==4 and c.v('lives')==4 and word(c,'score')==6500
print('PASS: interlude after phase 4; returns to phase 5 with points and extra life')
# Remaining interludes: failed bonus returns to correct next phase with no life penalty.
for variant in range(1,5):
 c=boot_menu();select(c,0);c.setv('level',4*(variant+1)-1);c.setv('state',241);putword(c,'score',1234);c.setv('lives',3);c.rununtil('win_wait');c.keys={'space'};c.step();c.rununtil('release_fire');c.keys=set();c.rununtil('mini_loop');assert c.v('variant')==variant and c.v('mini_mode')==0
 c.setv('mini_x',3);c.call('stack_hit');assert c.v('mini_clear')==0 and c.v('mini_end')==1
 c.pc=cm.sy['mini_loop'];c.rununtil('mini_result_wait');c.keys={'space'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('loop');assert c.v('level')==4*(variant+1) and c.v('lives')==3 and word(c,'score')==1234
print('PASS: remaining four campaign bonuses, failure preserves lives and points')
# Actual fire edge and animated fall, no second trigger while holding FIRE.
c=boot_menu();select(c,1);c.setv('fire',1);c.call('mini_crane');assert c.v('mini_pending')==8
for k in range(8):c.call('mini_crane')
assert c.v('mini_pending')==0
c.call('mini_crane');assert c.v('mini_pending')==0
c.setv('fire',0);c.call('mini_crane');c.setv('fire',1);c.call('mini_crane');assert c.v('mini_pending')==8
print('PASS: FIRE edge and eight-step drop')
