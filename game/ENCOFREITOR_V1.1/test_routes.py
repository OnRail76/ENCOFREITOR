"""Routes using actual compiled Z80 instructions, with hazards/clock disabled.
Find a path on each evolving terrain, then execute walk, ladder, jump and lift via normal movement routines.
No teleportation or state forcing inside the construction playthroughs.
"""
from pathlib import Path
import sys,json,heapq,itertools
P=Path(__file__).parent;sys.path.insert(0,str(P/'engine'))
import cpu_model as cm
cm.sy=json.loads((P/'symbols.json').read_text());cm.code=(P/'ENCOFREITOR.bin').read_bytes();cm.org=0x8000
D=json.loads((P/'levels.json').read_text());levels=D['levels'];maps=D['maps'];F=D['tiles']['floor'];S=D['tiles']['scaffold'];L=D['tiles']['ladder'];solid={F,S,L}
c=cm.EngineCPU();c.rununtil('title_wait');assert c.screen()==(P/'assets/title.scr').read_bytes();c.keys={'space'};c.rununtil('release_fire');c.keys=set();c.rununtil('main_wait');c.keys={'space'};c.rununtil('menu_release');c.keys=set();c.rununtil('loop')

def astar(g,start,goal,lift):
 def supported(x,y):return 2<=x<=29 and 5<=y<=22 and g[y][x] in solid
 def edges(p):
  x,y=p
  for d in (-1,1):
   if supported(x+d,y):yield (x+d,y),('walk',d),3
   # jump to a reachable same-height surface; 17 logic ticks, 5 cell worst-case reach
   for n in range(2,6):
    xx=x+d*n
    if supported(xx,y) and any(not supported(x+d*k,y) for k in range(1,n)):
     yield (xx,y),('jump',d),19
  if y>5 and g[y-1][x]==L:yield (x,y-1),('ladder',-1),3
  if y<22 and g[y][x]==L and supported(x,y+1):yield (x,y+1),('ladder',1),3
  if lift:
   lx,top,bot=lift;land=lx-2 if lx>16 else lx+2
   if x==land and top<=y<=bot and (22-y)%3==0:
    for yy in range(top,bot+1,3):
     if yy!=y and supported(land,yy):yield (land,yy),('lift',lx),90+abs(yy-y)*12
 # Dijkstra; if player is in lift shaft, route disembark specially in caller
 if start==goal:return []
 q=[(0,0,start)];seen={start:0};parent={};serial=itertools.count(1)
 while q:
  cost,_,p=heapq.heappop(q)
  if cost!=seen[p]:continue
  if p==goal:
   out=[]
   while p!=start:
    prev,act=parent[p];out.append((p,act));p=prev
   return out[::-1]
  for n,a,w in edges(p):
   nc=cost+w
   if nc<seen.get(n,10**9):seen[n]=nc;parent[n]=(p,a);heapq.heappush(q,(nc,next(serial),n))
 raise AssertionError(('route',start,goal,sorted(seen),lift))

# Verify every compiled patch matches its authored reference map.
for i,l in enumerate(levels):
 c.setv('level',i);c.call('reset_level')
 for st,g in enumerate(maps[i]):
  c.setv('state',st);c.call('refresh_bg');bg=c.m[cm.sy['background']:cm.sy['background']+768];assert bg==bytes(sum(g,[])),(i+1,st)
print('PASS: all',sum(len(m) for m in maps),'decoded terrain states',flush=True)
assert len({bytes(sum(m[-1],[])) for m in maps})==24
print('PASS: 24 unique completed structures',flush=True)

for i,l in enumerate(levels):
 c.setv('level',i);c.setv('god',1);c.call('reset_level');ticks=0;jumps=0;lifts=0;climbs=0
 def tick(dx=0,dy=0,fire=0):
  global ticks
  for k,v in [('dx',dx%256),('dy',dy%256),('fire',fire)]:c.setv(k,v)
  for routine in ('input_edges','crane','refresh_bg','lift_update','move_player','action','defense','check_exit'):c.call(routine)
  ticks+=1
 def pos():return c.v('px'),c.v('py')
 def waituntil(pred,n=800):
  for _ in range(n):
   if pred():return
   tick()
  raise AssertionError(('wait',i+1,pos(),c.v('lift_y'),c.v('state')))
 def move_step(dest,d,dy=0):
  for _ in range(12):
   if pos()==dest:return
   tick(dx=d,dy=dy)
  raise AssertionError(('step',i+1,pos(),dest,c.v('state'),d,dy,c.v('fall')))
 def travel(goal):
  global jumps,lifts,climbs
  g=maps[i][min(c.v('state'),len(maps[i])-1)]
  path=astar(g,pos(),goal,l['lift'])
  for dest,(kind,d) in path:
   if c.v('state')==241:return
   if kind=='walk':move_step(dest,d)
   elif kind=='ladder':
    move_step(dest,0,d);climbs+=1
   elif kind=='jump':
    tick();tick(d,fire=1);jumps+=1
    for _ in range(22):
     if not c.v('jump'):break
     tick(0 if pos()[0]==dest[0] else d)
    assert pos()==dest and not c.v('fall'),('jump',i+1,pos(),dest,c.v('state'))
   elif kind=='lift':
    sx,sy=pos();lx=d;step=1 if lx>sx else -1
    # Wait until lift is at landing and has enough dwell time to enter.
    waituntil(lambda:c.v('lift_y')==sy and c.v('lift_wait')>=7)
    move_step((sx+step,sy),step)
    waituntil(lambda:c.v('lift_y')==dest[1] and c.v('lift_wait')>=7)
    assert pos()==(sx+step,dest[1]),('lift rider',i+1,pos(),dest,c.v('lift_y'))
    move_step(dest,-step);lifts+=1
  assert pos()==goal or c.v('state')==241,(i+1,'travel',pos(),goal)
 def drop(x):
  before=c.v('state')
  waituntil(lambda:not c.v('curing') and not c.v('pending') and abs(c.v('cx')+(2 if c.v('dir')==2 else -2)-8*x)<=2)
  tick(dy=1);tick()
  waituntil(lambda:c.v('state')==before+1,32)
  waituntil(lambda:not c.v('curing'),20)
 for mi,(x,y,sx,sy,lad) in enumerate(l['modules']):
  st=mi*3
  if c.v('state')==st and not c.v('carry'):
   travel((sx,sy));tick()
  assert c.v('carry') or c.v('state')==st+1,(i+1,'stock',mi,pos(),(sx,sy),c.v('state'))
  travel((x,y));tick()
  assert not c.v('carry') and c.v('state')==st+1,(i+1,'panel',mi,pos(),c.v('state'))
  drop(x);drop(x)
 travel(tuple(l['exit']));tick() if c.v('state')!=241 else None
 assert c.v('state')==241,(i+1,'exit',c.v('state'),pos())
 print(f"PASS {i+1:02d} {l['name']}: {len(l['modules'])} modules, {len(l['rows'])} tiers, {jumps} jumps, {climbs} ladder steps, {lifts} lift trips, {ticks} updates",flush=True)
print('PASS: all 24 construction routes through compiled Z80 routines (hazards and timer omitted)',flush=True)
