# Fourth mode and death feedback; all routines assembled by GRIT emitter.
# Plan collection points from the same walk/ladder/jump/lift graph as campaign routes.
import heapq,itertools
route_src=(P/'test_routes.py').read_text()
exec(route_src[route_src.index('def astar('):route_src.index('# Verify every compiled patch')].replace(' in solid',' in {FLOOR,SCAFF,LAD}').replace('==L:', '==LAD:').replace('==L and','==LAD and'))
collect_points=[]
for i,(level,ms) in enumerate(zip(levels,levelmaps)):
 g=ms[-1]; start=(level['start'],22); end=tuple(level['exit']); lift=level['lift']
 candidates=[(x,y) for y in range(7,23) for x in range(2,30) if g[y][x] in {FLOOR,SCAFF,LAD} and g[y-1][x] not in {LAD,FLOOR,SCAFF} and (x,y) not in (start,end)]
 # Require both access from start and an onward path to exit. Prioritize each built module.
 reachable=[]
 for pt in candidates:
  try: astar(g,start,pt,lift);astar(g,pt,end,lift)
  except AssertionError:continue
  reachable.append(pt)
 chosen=[]
 def choose(pt):
  if pt in reachable and pt not in chosen and len(chosen)<16:chosen.append(pt)
 for x,y,*_ in level['modules']:choose((x,y-3))
 # One point on each accessible tier, then spread horizontally and vertically.
 for y in sorted({p[1] for p in reachable}):
  if not any(p[1]==y for p in chosen):
   opts=[p for p in reachable if p[1]==y];choose(max(opts,key=lambda p:min((abs(p[0]-q[0])+abs(p[1]-q[1]) for q in chosen),default=100)))
 goal=max(len(chosen),min(16,6+i//2))
 while len(chosen)<goal:
  opts=[p for p in reachable if p not in chosen]
  if not opts:break
  choose(max(opts,key=lambda p:min((abs(p[0]-q[0])+2*abs(p[1]-q[1]) for q in chosen),default=100)))
 assert chosen and len(chosen)<=16,(i,chosen)
 collect_points.append(chosen)
(P/'collect_points.json').write_text(json.dumps(collect_points,indent=2))
labels['collect_ram']=0x7100
for n in ('collect_mode','collect_left','death_flash','death_hold'):data(n,[0])
L('hazard_limit');R('push af');la('collect_mode');R('or a');J('hazard_limit_normal','z');R('pop af');X('scf',0x37);ret();L('hazard_limit_normal');R('pop af');J('compare_limit')
L('collect_init');la('collect_mode');R('or a');ret('z');copyv('stage_limit','state');la('level');lookup('collect_ptrs');R('ld a,(hl)','inc hl');sa('collect_left');ld('collect_ram');lc(33);R('ldir');ret()
L('collect_pick');la('jump');R('or a');ret('nz');la('fall');R('or a');ret('nz');C('support');R('or a');ret('z');lh('collect_ram');L('pick_loop');R('ld a,(hl)');cp(255);ret('z');R('ld b,a');la('px');R('cp b');J('pick_skip','nz');R('inc hl','ld b,(hl)');la('py');R('cp b');J('pick_next','nz');R('dec hl','ld (hl),0');decv('collect_left');ld(150);C('mini_add');C('pickup_sfx');ret();L('pick_skip');R('inc hl');L('pick_next');R('inc hl');J('pick_loop')
L('collect_draw');lh('collect_ram');L('collect_draw_loop');R('ld a,(hl)');cp(255);J('collect_status','z');R('ld e,a','inc hl','ld a,(hl)','dec a','ld d,a','inc hl','ld a,e','or a');J('collect_draw_loop','z');R('push hl');imm(ids['stock']);C('put_cell');R('pop hl');J('collect_draw_loop')
L('collect_status');lh('collect_msg');ld('status_dest');lc(32);R('ldir');la('collect_left');R('or a');J('collect_status_count','nz');lh('collect_exit_msg');ld('status_dest');lc(32);R('ldir');ret();L('collect_status_count');la('collect_left');R('ld d,23','ld e,11');C('mini_number');ret()
data('collect_msg',b'MATERIALES:000   RECOGE TODOS   '[:32].ljust(32));data('collect_exit_msg',b'TODO RECOGIDO! VE A LA SALIDA'.ljust(32))
L('collect_ptrs');[DW(f'collect{i}') for i in range(len(collect_points))]
for i,pts in enumerate(collect_points):data(f'collect{i}',bytes([len(pts)]+[v for pt in pts for v in pt]+[255]).ljust(34,b'\xff'))
# Red lives and urgency, only after gameplay render, not on menus.
L('hud_colors');la('state');cp(240);ret('nc');la('death_flash');cp(1);imm(66);J('hud_lives_red','nz');imm(87);L('hud_lives_red')
for off in range(25,30):sa(0x5800+off)
sa(0x5800+32+26);la('time');cp(10);imm(71);J('hud_time_ok','nc');imm(66);L('hud_time_ok')
for off in range(13,16):sa(0x5800+32+off)
ret()
L('draw_death');la('death_flash');cp(1);J('death_second','nz');imm(ids['death_a']);J('death_tile');L('death_second');imm(ids['death_b']);L('death_tile');sa('effect_tile')
for i in range(4):
 la('px');sub(1-i%2);R('ld e,a');la('py');sub(2-i//2);R('ld d,a');la('effect_tile');C('put_cell')
ret()
L('death_fx');setv('death_flash',1);setv('audio_period',35);setv('audio_step',17);setv('audio_left',10);C('death_frame');setv('death_flash',2);C('death_frame');zero('death_flash');zero('audio_left');C('invalidate');R('xor a');X('out ($fe),a',0xd3,0xfe);la(0x5c78);sa('last_frames');ret()
L('death_frame');C('compose');lh('death_msg');ld('status_dest');lc(32);R('ldir');C('present');C('hud_colors');lh(0x5ae0);X('ld (hl),66',0x36,66);ld(0x5ae1);lc(31);R('ldir');setv('death_hold',18);L('death_wait');R('halt');C('audio_tick');la('death_flash');cp(1);imm(0);J('death_border','nz');imm(2);L('death_border');X('out ($fe),a',0xd3,0xfe);decv('death_hold');J('death_wait','nz');ret()
data('death_msg',b'ACCIDENTE! -1 VIDA'.center(32))
