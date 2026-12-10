from pathlib import Path
import sys,json,heapq,itertools
P=Path(__file__).parent;sys.path.insert(0,str(P/'engine'))
import cpu_model as cm
cm.sy=json.loads((P/'symbols.json').read_text());cm.code=(P/'ENCOFREITOR.bin').read_bytes();cm.org=0x8000
D=json.loads((P/'levels.json').read_text());levels=D['levels'];maps=D['maps'];F=D['tiles']['floor'];S=D['tiles']['scaffold'];L=D['tiles']['ladder'];solid={F,S,L};points=json.loads((P/'collect_points.json').read_text())
c=cm.EngineCPU();c.rununtil('title_wait');c.keys={'space'};c.rununtil('release_fire');c.keys=set();c.rununtil('main_wait')
for _ in range(3):
 c.keys={'a'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('main_wait')
assert c.v('mode_sel')==3
c.keys={'space'};c.step();c.rununtil('menu_release');c.keys=set();c.rununtil('loop');assert c.v('collect_mode')==1 and c.v('state')==c.v('stage_limit') and c.v('collect_left')==len(points[0]);print('PASS: fourth mode menu and completed terrain',flush=True)
# Use the actual routes helper for all collection positions.
s=(P/'test_routes.py').read_text();exec(s[s.index('def astar('):s.index('# Verify every compiled patch')])
for i,l in enumerate(levels):
 c.setv('level',i);c.setv('god',1);c.call('reset_level');ticks=0;jumps=0;lifts=0;climbs=0
 def tick(dx=0,dy=0,fire=0):
  global ticks
  for k,v in [('dx',dx%256),('dy',dy%256),('fire',fire)]:c.setv(k,v)
  for routine in ('input_edges','refresh_bg','lift_update','move_player','collect_pick'):c.call(routine)
  ticks+=1
 # reuse actual movement tests from campaign, including lift timing and jumps
 exec(''.join(line[1:]+'\n' if line.startswith(' ') else line+'\n' for line in s[s.index(' def pos()'):s.index(' def drop(x)')].splitlines()))
 # choose nearest by route length; collect incidental pickups along the way
 while c.v('collect_left'):
  ram=cm.sy['collect_ram'];remaining=[tuple(c.m[ram+k:ram+k+2]) for k in range(0,2*len(points[i]),2) if c.m[ram+k]]
  assert len(remaining)==c.v('collect_left')
  target=min(remaining,key=lambda p:len(astar(maps[i][-1],pos(),p,l['lift'])))
  travel(target);tick()
  assert c.v('collect_left')<len(remaining),(i,target,pos())
 travel(tuple(l['exit']));tick();c.call('check_exit');assert c.v('state')==241,(i,pos())
 print(f'PASS {i+1:02d}: {len(points[i])} materials, {jumps} jumps, {lifts} lift trips, {ticks} updates',flush=True)
print('PASS: all collection routes through compiled Z80 (clock and hazards omitted)',flush=True)
