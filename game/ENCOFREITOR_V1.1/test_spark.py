from pathlib import Path
import sys,json
P=Path(__file__).parent;sys.path.insert(0,str(P/'engine'))
import cpu_model as cm
cm.sy=json.loads((P/'symbols.json').read_text());cm.code=(P/'ENCOFREITOR.bin').read_bytes();cm.org=0x8000
c=cm.EngineCPU();c.rununtil('title_wait');c.setv('level',3);c.call('reset_level');c.setv('state',3)
assert c.v('spark_x')==255 and c.v('spark_wait')==50
# Both spawn sides: every valid player column, with distance at least 16 cells.
for px in range(2,30):
 c.setv('px',px);c.setv('spark_x',255);c.setv('spark_wait',0);c.setv('py',22);c.call('spark_update');x=c.v('spark_x');assert x in (0,31) and abs(x-px)>=16;assert c.v('spark_dir')==(1 if x==0 else 255)
print('PASS: far-edge spawning at all 28 player columns; >=128px clearance')
# Full crossing, no bounce; verify exact monotonically moving positions.
for start,direction in [(0,1),(31,-1)]:
 c.setv('spark_x',start);c.setv('spark_dir',direction&255);c.setv('spark_tick',0);c.setv('py',19)
 for i in range(1,33):
  for _ in range(4):c.call('spark_update')
  assert c.v('spark_x')==(start+i*direction if i<32 else 255),(i,c.v('spark_x'))
  assert c.v('spark_dir')==(direction&255)
 assert c.v('spark_wait')==40
 for _ in range(40):c.call('spark_update');assert c.v('spark_x')==255
 c.call('spark_update');assert c.v('spark_x') in (0,31)
print('PASS: full crossing both directions, no bounce, 40-update respawn interval')
# Collision: symmetric on ground, avoids contact above ground, no double penalty after respawn.
for dx in (-1,0,1):
 c.setv('god',0);c.setv('lives',3);c.setv('carry',1);c.setv('grace',0);c.setv('py',22);c.setv('px',15+dx);c.setv('spark_x',15);c.setv('spark_tick',0);c.call('spark_update')
 assert c.v('lives')==2 and c.v('carry')==0 and c.v('spark_x')==255 and c.v('spark_wait')==50
 c.call('spark_update');assert c.v('lives')==2
c.setv('grace',0);c.setv('py',21);c.setv('px',15);c.setv('spark_x',15);c.setv('spark_tick',0);c.call('spark_update');assert c.v('lives')==2
print('PASS: ground collision on both sides, jump clearance, material return, safe respawn')
