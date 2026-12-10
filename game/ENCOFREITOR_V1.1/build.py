from pathlib import Path
import sys,struct,json
from PIL import Image
P=Path(__file__).resolve().parent
sys.path.insert(0,str(P/'engine'))
import emitter as em
from emitter import *
from formats import screen_addr,tap_block,read_tap
em.ORG=0x8000
# Reuse GRIT's actual keyboard, tile draw and differential presenter generators.
original=(P/'engine/build_demo.py').read_text()
def addradd(n): ld(n);R('add hl,de')
def rr(s):
 if s=='cp (hl)':E(s,0xbe)
 else:R(s)
def X(s,*v):E(s,*v)
def pollrow(port,bitno,label,var,val):
 lc(port);R('in a,(c)');bit(bitno);J(label,'nz');setv(var,val);L(label)
def cmpv(n):R('ld b,a');la(n);R('cp b')
def at(y,x,t):R(f'ld d,{y}',f'ld e,{x}');imm(t);C('put_cell')
def addscore(n):lhm('score');ld(n);R('add hl,de');shm('score')
def penalty(n):la('time');cp(n+1);J('pen_min_'+str(n),'c');sub(n);J('pen_save_'+str(n));L('pen_min_'+str(n));imm(1);L('pen_save_'+str(n));sa('time')
# tiles: actual atlas bitmap pieces, plus high contrast construction tiles.
im=Image.open(P/'assets/zx_sheet.png').convert('RGBA'); manifest=json.loads((P/'assets/manifest.json').read_text()); bank=bytearray((P/'engine/glyphs.bin').read_bytes()); attrs=[71]*128; attrs[0]=0
ids={}; nextid=1
for name in ['player_idle','player_walk1','player_walk2','player_climb','player_carry','player_jump','panel','pillar','rebar','slab','ladder','crane_mast','crane_jib','trolley','target','bucket','helmet','ground']:
 a=next(x for x in manifest if x['platform']=='zx' and x['id']==name); tileids=[]
 for yy in (0,8):
  for xx in (0,8):
   # use white opaque pixels, black and transparent become paper
   tile=bytes(sum((1<<(7-i)) for i in range(8) if (lambda p:p[3]>0 and p[0]>127)(im.getpixel((a['x']+xx+i,a['y']+yy+j)))) for j in range(8))
   if nextid==32:nextid=96
   # reserve ASCII 32..95
   if nextid>=128:bank.extend(bytes(8));attrs.append(71)
   bank[nextid*8:nextid*8+8]=tile; attrs[nextid]= (70 if name.startswith('player') or name in ('panel','ladder','crane_mast','crane_jib','trolley','target','helmet') else 71);tileids.append(nextid);nextid+=1
 ids[name]=tileids
# IDs above 127 valid byte indices; append helper patterns
for name,rows,col in [('floor',[255,255,170,85,0,0,0,0],71),('pillar_simple',[60,36,36,36,36,36,36,60],70),('ladder_simple',[66,126,66,66,126,66,66,66],70),('mast',[129,195,165,153,153,165,195,129],70),('jib',[255,129,165,153,165,129,255,0],70),('wire',[24]*8,71),('hook_simple',[24,24,24,24,60,36,60,0],70),('mark',[0,0,0,0,129,66,36,24],68),('stock',[0,0,126,0,126,0,126,0],70),('exit',[126,66,90,90,90,66,126,0],68),('trolley_simple',[60,126,255,126,60,24,0,0],70),('bucket_simple',[24,60,126,126,126,60,24,0],70),('boss_head',[60,126,255,60,42,60,24,0],71),('boss_body',[60,126,219,126,60,36,102,0],69),('warning',[24,24,24,24,24,0,24,0],66),('brick',[0,0,126,66,126,66,126,0],66),('impact_a',[129,36,24,90,24,36,129,0],70),('impact_b',[0,129,36,0,36,129,0,0],71)]:
 ids[name]=nextid;bank.extend(bytes(rows));attrs.append(col);nextid+=1
# Native tiles from the definitive art bank.
char_data=(P/'assets/characters_tiles.bin').read_bytes()
char_index={a['id']:a['offset'] for a in json.loads((P/'assets/characters.json').read_text())}
# Original atlas protagonist restored; mirrored tiles in the same 2x2 ordering.
def append_sprite(name, raw, colour):
 global nextid
 ids[name]=nextid;bank.extend(raw);attrs.extend([colour]*4);nextid+=4
def mirror(raw):
 rev=lambda x:int(f'{x:08b}'[::-1],2)
 return bytes(rev(v) for i in (1,0,3,2) for v in raw[i*8:i*8+8])
for name in ['player_idle','player_walk1','player_walk2','player_carry','player_jump','player_climb']:
 raw=b''.join(bank[t*8:t*8+8] for t in ids[name]);append_sprite(name+'_l',mirror(raw),70)
for name in ['foreman_idle','foreman_walk1','foreman_walk2','foreman_down','labourer_walk1','labourer_walk2','labourer_down']:
 off=char_index[name+'_r'];raw=char_data[off:off+32];colour=71 if name.startswith('foreman') else 69
 append_sprite(name+'_r',raw,colour);append_sprite(name+'_l',mirror(raw),colour)
for name,rows,col in [('spark_a',[0,36,24,126,60,24,36,0],70),('spark_b',[0,66,36,24,126,24,66,0],71),('flame_a',[16,48,52,126,90,126,102,60],66),('flame_b',[8,40,44,126,90,126,102,60],70),('ufo',[0,24,60,126,255,90,60,0],69),('shot',[24,24,24,24,24,24,24,24],70)]:
 ids[name]=nextid;bank.extend(bytes(rows));attrs.append(col);nextid+=1
bank[32*8:96*8]=(P/'assets/font_hud.bin').read_bytes()
for name,rows in [('death_a',[129,66,36,255,255,36,66,129]),('death_b',[36,129,24,90,90,24,129,36])]:
 ids[name]=nextid;bank.extend(bytes(rows));attrs.append(66);nextid+=1
# Two alternating six-tile banks for subcell vertical rendering.
shiftbase=nextid;bank.extend(bytes(96));attrs.extend([70]*12);nextid+=12
assert len(bank)==nextid*8 and len(attrs)==nextid and nextid<256,(len(bank),nextid)
for i in range(32,96):attrs[i]=71
from blueprints import BLUEPRINTS
from collections import deque
FLOOR=ids['floor']; LAD=ids['ladder_simple']; SCAFF=ids['slab'][0]
# Use a dedicated scaffold tile with visibly distinct cyan cross-bracing, reusing an unused atlas slot.
bank[SCAFF*8:SCAFF*8+8]=bytes([255,129,66,36,24,36,66,129]);attrs[SCAFF]=69
# Separate elevator platform tile, uses an otherwise unused atlas tile.
LIFT=ids['ground'][0];bank[LIFT*8:LIFT*8+8]=bytes([255,129,165,153,129,255,0,0]);attrs[LIFT]=67
centres=[6,11,16,21,26]
# Build order and access geometry; the five possible tiers are separated by 3 character rows.
levels=[];levelmaps=[];layouts=[]
for li,(name,rows,style,haslift) in enumerate(BLUEPRINTS):
 modules=[];scaffold=set();static_ladders=set();dynamic_ladders=[];lift=None
 # Each occupied tier has its own access footprint. Scaffold is used only where no completed module supports it.
 supports={22:set(range(2,30))}
 for f,row in enumerate(rows):
  y=22-3*f;active=[centres[i] for i,c in enumerate(row) if c=='1'];below=supports.get(y,set())
  # Temporary floor below overhanging structures. Distinct from concrete in the rendered map.
  for x in active:
   for xx in range(x-2,x+3):
    if xx not in below:scaffold.add((xx,y));below.add(xx)
  # Bridge only enough of an empty bay to leave a jumpable gap (1--3 cells), not a full deck.
  if f:
   for a,bx in zip(sorted(below),sorted(below)[1:]):
    if bx-a>4:
     for xx in range(a+1,bx-3):scaffold.add((xx,y));below.add(xx)
  supports[y]=below
  # Alternate order within the floor; on split maps, alternate the first side.
  if (style=='right') != bool(f%2):active=active[::-1]
  # Material storage on varied levels: upper stores can be on the previous floor, requiring actual transport.
  sx=min(below) if (f+li)%2==0 else max(below)
  sx=max(2,min(29,sx));sy=y
  if f and (li+f)%3==0:sy=y+3;sx=min(supports[sy]) if (li+f)%2 else max(supports[sy]);sx=max(2,min(29,sx))
  # First module for a tier contains an access ladder; selected lift phases have no ladders on the first tier.
  above=set()
  for j,x in enumerate(active):
   # Use one ladder per module except on lift-only entry tier, leaving independent connections.
   ladder=(x-2 if (li+f+j)%2==0 else x+2) if not (haslift and f==0) else 0
   modules.append((x,y,sx,sy,ladder));above.update(range(x-2,x+3))
  supports[y-3]=above
 # Add small scaffold landings across empty bays on every upper row, and dedicated lift shaft with landings.
 if haslift:
  # Use right or left side; the lift stops at each relevant height and is the only access to the first upper tier.
  lx=29 if li%2==0 else 3;top=22-3*len(rows);lift=(lx,top,22)
  for f in range(1,len(rows)+1):
   y=22-3*f;deck=supports[y]
   edge=max(deck) if lx==29 else min(deck)
   # Keep a gap of 2 cells at the shaft entrance, requiring a short jump only if the shaft is remote.
   if lx==29:
    for xx in range(edge+1,28):scaffold.add((xx,y));deck.add(xx)
   else:
    for xx in range(5,edge):scaffold.add((xx,y));deck.add(xx)
  # Upper tier scaffold storage positions remain accessible even if the lift is elsewhere.
 # Ensure gaps at the top are jumpable where exit traversal requires them.
 for y,deck in supports.items():
  if y==22:continue
  for a,bx in zip(sorted(deck),sorted(deck)[1:]):
   if bx-a>4:
    for xx in range(a+1,bx-3):scaffold.add((xx,y))
 # Exit on a completed top module, away from ladder edge.
 ey=22-3*len(rows);ex=next(x for x,y,*_ in reversed(modules) if y==ey+3)
 # At least one target and material storage position per module. Visual overlays are not part of collision map.
 level={'name':name,'rows':rows,'modules':modules,'scaffold':sorted(scaffold),'lift':lift,'exit':[ex,ey],'time':min(250,80+len(modules)*12+li*2),'start':3 if li%2==0 else 28}
 levels.append(level);layouts.append(modules)
 def buildmap(stage):
  g=[[0]*32 for _ in range(24)]
  def text(y,x,t):g[y][x:x+len(t)]=map(ord,t)
  text(0,0,'PUNTOS       TIEMPO      VIDAS');text(1,0,'00000        117          3');text(23,0,'PANEL: VE AL ALMACEN')
  for x in range(32):g[22][x]=FLOOR
  for y in range(3,22):g[y][1]=ids['mast']
  for x in range(1,30):g[3][x]=ids['jib']
  for x,y in scaffold:g[y][x]=SCAFF
  # Built geometry only; no invisible solid tiles.
  for mi,(x,y,sx,sy,lad) in enumerate(modules):
   st=stage-mi*3
   if st>=1:
    for xx in (x-2,x+2):
     for yy in (y-2,y-1):g[yy][xx]=ids['pillar_simple']
   if st>=2:
    for xx in (x-2,x+2):g[y-3][xx]=ids['pillar_simple']
   if st>=3:
    for xx in range(x-2,x+3):g[y-3][xx]=FLOOR
  for mi,(x,y,sx,sy,lad) in enumerate(modules):
   if stage>=mi*3+3 and lad:
    for yy in range(y-3,y):g[yy][lad]=LAD
  return g
 levelmaps.append([buildmap(st) for st in range(len(modules)*3+1)])
# End screens, separate from the variable construction state.
maps={}
for state,title,lines in [(240,'ENCOFREITOR',[(10,'PULSA FUEGO')]),(241,'OBRA TERMINADA',[(10,'PULSA FUEGO PARA SEGUIR')]),(242,'ESTAS DESPEDIDO',[(10,'GAME OVER')])]:
 g=[[0]*32 for _ in range(24)]
 for y,t in [(3,title)]+lines:x=(32-len(t))//2;g[y][x:x+len(t)]=map(ord,t)
 maps[state]=g

# start IM1 with ROM system variables intact; stack below code and above BASIC.
L('entry');R('di');W('ld sp,$7ff0',0x31,0x7ff0);X('ld iy,$5c3a',0xfd,0x21,0x3a,0x5c);R('im 1','ei');zero('joymode');R('xor a');X('out ($fe),a',0xd3,0xfe)
L('title');zero('collect_mode');zero('death_flash');zero('god');zero('selected');zero('title_code');zero('title_down');setv('state',240);C('unpack_title');C('release_fire');J('title_wait')
L('unpack_title');lh('title_scr');L('unpack_screen');ld(0x4000);L('title_unpack_next');R('ld a,(hl)','or a');ret('z');R('ld b,a','inc hl','ld a,(hl)','inc hl');L('title_unpack_run');R('ld (de),a','inc de','dec b');J('title_unpack_run','nz');J('title_unpack_next');L('title_wait');R('halt');C('keys');la('dy');cp(1);J('title_up','nz');la('title_down');R('or a');J('title_fire','nz');setv('title_down',1);la('title_code');cp(2);J('title_fire','nc');incv('title_code');J('title_fire');L('title_up');zero('title_down');L('title_fire');la('fire');R('or a');J('title_wait','z');la('title_code');cp(2);J('test_menu','nc');la('dy');cp(1);J('test_menu','z');C('release_fire');J('main_menu')
L('test_menu');C('menu_release');setv('god',1);C('invalidate');L('menu_redraw');lh('test_map');ld('new_map');lc(768);R('ldir');la('selected');add(1);R('ld b,48');L('menu_tens');cp(10);J('menu_digits','c');sub(10);R('inc b');J('menu_tens');L('menu_digits');sa('phase_units');R('ld a,b','ld d,10','ld e,15');C('put_cell');la('phase_units');add(48);R('ld d,10','ld e,16');C('put_cell');la('god');add(48);R('ld d,13','ld e,17');C('put_cell');la('collect_mode');add(48);R('ld d,15','ld e,18');C('put_cell');C('present');L('menu_wait');R('halt');C('keys');la('fire');R('or a');J('menu_start','nz');la('dy');cp(255);J('menu_inc','z');cp(1);J('menu_dec','z');lc(0x7ffe);R('in a,(c)');bit(2);J('menu_toggle_collect','z');la('dx');R('or a');J('menu_wait','z');la('god');X('xor 1',0xee,1);sa('god');J('menu_again');L('menu_toggle_collect');la('collect_mode');X('xor 1',0xee,1);sa('collect_mode');L('menu_m_release');R('halt');lc(0x7ffe);R('in a,(c)');bit(2);J('menu_m_release','z');J('menu_again');L('menu_inc');incv('selected');cp(len(levels));J('menu_again','c');zero('selected');J('menu_again');L('menu_dec');la('selected');R('or a');J('menu_wrap','z');decv('selected');J('menu_again');L('menu_wrap');setv('selected',len(levels)-1);L('menu_again');C('menu_release');J('menu_redraw');L('menu_start');C('menu_release');copyv('selected','level');C('reset_level');J('loop');L('menu_release');R('halt');C('keys');la('fire');R('or a');J('menu_release','nz');la('dx');R('or a');J('menu_release','nz');la('dy');R('or a');J('menu_release','nz');ret()
L('loop');C('sync');C('keys');la('god');R('or a');J('no_skip','z');la('escape');R('or a');J('skip_phase','nz');lc(0x7ffe);R('in a,(c)');bit(3);J('no_skip','nz');L('skip_phase');setv('state',241);L('no_skip');C('clock');la('state');cp(240);J('end_state','nc');C('input_edges');la('collect_mode');R('or a');J('loop_no_crane','nz');C('crane');L('loop_no_crane');C('refresh_bg');C('lift_update');C('move_player');la('collect_mode');R('or a');J('loop_collect','nz');C('action');C('defense');J('loop_hazards');L('loop_collect');C('collect_pick');L('loop_hazards');C('hazards');C('peon_update');C('spark_update');C('flame_update');C('ufo_update');C('check_exit');C('compose');C('present');C('hud_colors');C('audio_tick');J('loop')
L('end_state');la('state');cp(241);J('ordinary_end','nz');la('level');cp(len(layouts)-1);J('final_ending','z');L('ordinary_end');C('compose');C('present');la('state');cp(242);J('game_over','z');C('release_fire');L('win_wait');R('halt');C('keys');la('fire');R('or a');J('win_wait','z');C('release_fire');la('level');cp(len(layouts)-1);J('title','nc');la('collect_mode');R('or a');J('campaign_advance','nz');la('god');R('or a');J('campaign_advance','nz');la('level');andi(3);cp(3);J('campaign_bonus','z');L('campaign_advance');incv('level');lhm('score');shm('saved_score');copyv('lives','saved_lives');C('reset_level');lhm('saved_score');shm('score');copyv('saved_lives','lives');J('loop');L('game_over');R('ld b,150');L('over_wait');R('halt','dec b');J('over_wait','nz');J('title')
L('new_game');zero('level');L('reset_level');zero('death_flash');setv('facing',1);setv('cached_state',255);setv('cached_level',255);zero('down_latch');zero('down_edge');zero('jump_edge');zero('spark_tick');setv('spark_x',255);setv('spark_wait',50);setv('spark_dir',255);setv('flame_x',27);setv('ufo_x',0);zero('ufo_active');zero('shot_active');zero('alien_tick');zero('defensive');zero('boss_stun');zero('peon_stun');zero('peon_cd');la('level');R('ld l,a','ld h,0');addradd('peon_start');R('ld a,(hl)');sa('peon_x');setv('peon_dir',255);zero('def_cd');zero('auto_changed');zero('state');C('load_level');zero('carry');zero('latch');zero('jump');zero('fall');zero('jump_shift');zero('jump_tick');zero('grace');zero('subtime');zero('motion');zero('pending');zero('curing');zero('drop');zero('up_latch');zero('score');zero('score_hi');zero('impact');zero('hazard_tick');zero('boss_cd');zero('brick_phase');zero('audio_left');setv('boss_x',27);setv('boss_dir',255);setv('brick_x',18);setv('brick_y',6);la('level');R('ld l,a','ld h,0');addradd('time_table');R('ld a,(hl)');sa('time');setv('lives',3);copyv('start_x','px');setv('py',22);setv('cx',40);setv('dir',2);C('collect_init');C('invalidate');C('compose');C('present');C('hud_colors');la(0x5c78);sa('last_frames');ret()
L('invalidate');lh('old_map');R('ld (hl),255');ld('old_map');R('inc de');lc(767);R('ldir');ret()
# native GRIT keyboard and fire-release. escape unused.
exec(original[original.index("L('keys');"):original.index('# Setup native VRAM')])
# frame synchronization based on Claymore ROM FRAMES source; measured elapsed IRQs.
L('sync');lh(0x5c78);L('sync_wait');la('last_frames');R('ld b,a','ld a,(hl)','sub b');cp(2);J('sync_done','nc');R('halt');J('sync_wait');L('sync_done');sa('elapsed');R('ld a,(hl)');sa('last_frames');ret()
L('clock');la('god');R('or a');J('clock_normal','z');setv('time',200);L('clock_normal');la('state');cp(240);ret('nc');la('elapsed');R('ld b,a');la('subtime');R('add a,b');L('clock_second');cp(50);J('clock_store','c');sub(50);R('push af');la('time');R('or a');J('clock_expired','z');decv('time');J('clock_nonzero','nz');L('clock_expired');setv('time',45);C('lose_life');L('clock_nonzero');R('pop af');J('clock_second');L('clock_store');sa('subtime');la('grace');R('or a');ret('z');R('ld b,a');la('elapsed');R('ld c,a','ld a,b');X('sub c',0x91);J('grace_ok','nc');R('xor a');L('grace_ok');sa('grace');ret()
L('lose_life');la('state');cp(240);ret('nc');la('god');R('or a');ret('nz');la('lives');R('or a');ret('z');R('dec a');sa('lives');C('death_fx');la('lives');R('or a');J('lost_final','z');L('god_respawn');setv('spark_x',255);setv('spark_wait',50);setv('grace',100);zero('impact');zero('brick_phase');zero('hazard_tick');zero('carry');zero('pending');zero('defensive');zero('curing');zero('drop');zero('jump');zero('fall');zero('jump_shift');zero('jump_tick');copyv('start_x','px');setv('py',22);ret();L('lost_final');setv('state',242);ret()
# crane travel 2px per logical update, reversed at 224, 40. freeze on drop.
L('crane');la('curing');R('or a');J('crane_not_curing','z');decv('curing');ret();L('crane_not_curing');la('pending');R('or a');J('crane_travel','z');decv('pending');C('crane_contacts');la('pending');R('or a');ret('nz');C('resolve_drop');ret();L('crane_travel');la('dir');R('ld b,a');la('cx');R('add a,b');sa('cx');cp(224);J('crane_left','nc');cp(41);ret('nc');setv('dir',2);ret();L('crane_left');setv('dir',254);ret()
# Collision reads the terrain map, never visual actors, cable or markers.
L('compare_limit');R('ld b,a');la('stage_limit');R('ld c,a','ld a,b','cp c');ret()
L('bg_cell');R('ld l,d','ld h,0','add hl,hl','add hl,hl','add hl,hl','add hl,hl','add hl,hl','ld b,0','ld c,e','add hl,bc');addradd('background');R('ld a,(hl)');ret()
L('support');la('py');cp(23);J('support_no','nc');R('ld d,a');la('px');R('ld e,a');C('bg_cell');cp(FLOOR);J('support_yes','z');cp(SCAFF);J('support_yes','z');cp(LAD);J('support_yes','z');C('on_lift');ret()
L('support_yes');imm(1);ret();L('support_no');R('xor a');ret()
L('ladder_up_check');la('py');cp(6);J('support_no','c');sub(1);R('ld d,a');la('px');R('ld e,a');C('bg_cell');cp(LAD);J('support_yes','z');J('support_no')
L('ladder_down_check');la('py');cp(22);J('support_no','nc');R('ld d,a');la('px');R('ld e,a');C('bg_cell');cp(LAD);J('support_yes','z');J('support_no')
L('stock_x');C('metadata');la('sx');ret()
L('load_level');la('level');lookup('level_info');R('ld a,(hl)','inc hl');sa('stage_limit');R('ld a,(hl)','inc hl');sa('exit_x');R('ld a,(hl)','inc hl');sa('exit_y');R('ld a,(hl)','inc hl');sa('start_x');R('ld a,(hl)','inc hl');sa('lift_x');R('ld a,(hl)','inc hl');sa('lift_top');R('ld a,(hl)');sa('lift_bottom');sa('lift_y');setv('lift_dir',255);setv('lift_wait',24);zero('lift_tick');ret()
L('on_lift');la('lift_x');R('or a');J('support_no','z');R('ld b,a');la('px');R('sub b');add(1);cp(3);J('support_no','nc');la('lift_y');cmpv('py');J('support_yes','z');J('support_no')
L('lift_update');la('lift_x');R('or a');ret('z');la('lift_wait');R('or a');J('lift_move_tick','z');decv('lift_wait');ret()
L('lift_move_tick');incv('lift_tick');cp(6);ret('c');zero('lift_tick');zero('lift_rider');la('jump');R('or a');J('lift_step','nz');C('on_lift');R('or a');J('lift_step','z');setv('lift_rider',1)
L('lift_step');la('lift_dir');R('ld b,a');la('lift_y');R('add a,b');sa('lift_y');cmpv('lift_top');J('lift_at_top','z');la('lift_y');cmpv('lift_bottom');J('lift_at_bottom','z');la('lift_y');cp(19);J('lift_pause','z');cp(16);J('lift_pause','z');cp(13);J('lift_pause','z');cp(10);J('lift_pause','z');J('lift_carry');L('lift_pause');setv('lift_wait',24);J('lift_carry')
L('lift_at_top');setv('lift_dir',1);setv('lift_wait',30);J('lift_carry');L('lift_at_bottom');setv('lift_dir',255);setv('lift_wait',30)
L('lift_carry');la('lift_rider');R('or a');ret('z');copyv('lift_y','py');copyv('lift_y','fall_origin');zero('fall');ret()

L('input_edges');zero('down_edge');zero('jump_edge');la('fire');R('or a');J('jump_release','z');la('up_latch');R('or a');J('jump_edge_done','nz');setv('up_latch',1);setv('jump_edge',1);J('jump_edge_done');L('jump_release');zero('up_latch');L('jump_edge_done');la('dy');cp(1);J('down_release','nz');la('down_latch');R('or a');ret('nz');setv('down_latch',1);C('ladder_down_check');R('or a');ret('nz');L('down_allowed');la('jump');R('or a');ret('nz');C('support');R('or a');ret('z');setv('down_edge',1);ret();L('down_release');zero('down_latch');ret()
# movement one 8px step every three updates. Ladder aligned x3, climbing floors 22->19->16.
arc=[5,9,13,16,19,21,23,24,24,23,21,19,16,13,9,5,0]
# Pixel-height jump arc, sampled on every logical update. Logical support is disabled
# until the arc returns to its launch height. Higher decks cannot catch a jump.
L('move_player');la('dx');R('or a');J('facing_keep','z');sa('facing');L('facing_keep');la('jump');R('or a');J('jump_input_done','nz');la('fall');R('or a');J('jump_input_done','nz');copyv('py','fall_origin');la('jump_edge');R('or a');J('jump_input_done','z');C('support');R('or a');J('jump_input_done','z');copyv('py','jump_origin');setv('jump',1);zero('jump_tick')
L('jump_input_done');incv('motion');la('motion');cp(3);J('move_vertical','c');zero('motion');la('dy');R('or a');J('horizontal','z');la('jump');R('or a');J('horizontal','nz');la('dy');cp(255);J('ladder_down','nz');C('ladder_up_check');R('or a');J('horizontal','z');decv('py');zero('fall');ret();L('ladder_down');C('ladder_down_check');R('or a');J('horizontal','z');incv('py');zero('fall');ret()
L('horizontal');la('dx');R('ld b,a');la('px');R('add a,b');cp(2);J('horizontal_done','c');cp(30);J('horizontal_done','nc');sa('px');L('horizontal_done');L('move_vertical');la('jump');R('or a');J('gravity','z');la('jump_tick');R('ld l,a','ld h,0');addradd('jump_arc');R('ld a,(hl)');sa('jump_height');andi(7);sa('jump_shift');la('jump_height');R('rrca','rrca','rrca');andi(31);R('ld b,a');la('jump_origin');R('sub b');sa('py');incv('jump_tick');cp(len(arc));ret('c');zero('jump');zero('jump_tick');zero('jump_shift');J('gravity_support')
L('gravity');la('motion');R('or a');ret('nz');
L('gravity_support');C('support');R('or a');J('gravity_fall','z');la('fall');R('or a');J('gravity_land','z');la('fall_origin');R('ld b,a');la('py');R('sub b');cp(6);J('fall_death','nc');L('gravity_land');zero('fall');ret()
L('gravity_fall');incv('py');incv('fall');la('py');cp(23);ret('c');L('fall_death');la('grace');R('or a');J('fall_hurt','z');copyv('start_x','px');setv('py',22);zero('fall');zero('jump');zero('jump_shift');ret();L('fall_hurt');la('god');R('or a');J('god_respawn','nz');C('lose_life');ret()
# state metadata arrays: expected foot row, target x and required action 0 panel / 1 concrete / 2 slab.
L('metadata');la('state');C('compare_limit');J('metadata_active','c');la('stage_limit');sub(1);L('metadata_active');R('ld b,0');L('metadata_div');cp(3);J('metadata_remainder','c');sub(3);R('inc b');J('metadata_div');L('metadata_remainder');sa('kind');R('ld a,b','add a,a','add a,a','ld e,a','ld d,0','push de');la('level');lookup('module_ptrs');R('pop de','add hl,de','ld a,(hl)','inc hl');sa('tx');R('ld a,(hl)','inc hl');sa('ty');R('ld a,(hl)','inc hl');sa('sx');R('ld a,(hl)');sa('sy');ret()
# Automatic panel handling; fire edge tracked every frame, including outside crane stages.
L('action');zero('auto_changed');copyv('down_edge','fire_edge');L('action_stage');la('jump');R('or a');ret('nz');la('fall');R('or a');ret('nz');la('state');C('compare_limit');ret('nc');C('metadata');la('kind');R('or a');J('action_crane_height','nz');la('carry');R('or a');J('install','nz');la('py');cmpv('sy');ret('nz');la('sx');R('ld b,a');la('px');R('sub b');add(1);cp(3);ret('nc');setv('carry',1);setv('auto_changed',1);C('pickup_sfx');ret();L('install');la('py');cmpv('ty');ret('nz');C('near_target');R('or a');ret('z');zero('carry');setv('auto_changed',1);C('mark_impact');incv('state');addscore(100);C('crunch');ret();L('action_crane_height');la('py');cmpv('ty');ret('nz');L('action_crane');la('fire_edge');R('or a');ret('z');la('pending');R('or a');ret('nz');la('curing');R('or a');ret('nz');C('near_target');R('or a');ret('z');zero('defensive');setv('pending',10);copyv('cx','drop');C('motor_sfx');ret()
L('defense');la('fire_edge');R('or a');ret('z');la('auto_changed');R('or a');ret('nz');la('pending');R('or a');ret('nz');la('curing');R('or a');ret('nz');la('def_cd');R('or a');ret('nz');la('state');cp(3);ret('c');C('compare_limit');ret('nc');setv('defensive',1);copyv('py','defense_y');setv('pending',10);copyv('cx','drop');C('motor_sfx');ret()
L('stun_boss');la('state');cp(3);ret('c');C('compare_limit');ret('nc');la('boss_stun');R('or a');ret('nz');la('drop');R('rrca','rrca','rrca');andi(31);R('ld b,a');la('boss_x');R('sub b');add(0);cp(2);J('boss_hit_x','c');cp(255);ret('nz');L('boss_hit_x');setv('boss_stun',250);copyv('boss_x','impact_x');setv('impact_y',19);setv('impact',8);addscore(100);C('clonk');ret()
L('crane_contacts');la('pending');R('add a,a','ld b,a');imm(27);R('sub b');R('ld b,a');la('defensive');R('or a');J('contact_build_height','z');la('defense_y');J('contact_height');L('contact_build_height');R('push bc');C('metadata');R('pop bc');la('ty');L('contact_height');sub(1);R('cp b');J('contact_cap','c');R('ld a,b');L('contact_cap');sa('contact_row');cp(17);J('contact_boss','c');cp(19);J('contact_boss','nc');C('stun_peon');L('contact_boss');la('contact_row');cp(20);ret('c');cp(22);ret('nc');C('stun_boss');ret()
L('near_target');la('tx');R('ld b,a');la('px');R('sub b');cp(2);J('near_yes','c');cp(255);J('near_yes','z');R('xor a');ret();L('near_yes');imm(1);ret()
L('resolve_drop');la('defensive');R('or a');J('resolve_build','z');zero('defensive');setv('def_cd',100);ret();L('resolve_build');C('metadata');la('tx');R('add a,a','add a,a','add a,a','ld b,a');la('drop');R('sub b');J('drop_abs','nc');R('ld b,a','xor a','sub b');L('drop_abs');cp(9);J('drop_bad','nc');cp(3);J('drop_valid','nc');addscore(150);L('drop_valid');la('kind');cp(1);J('drop_slab','nz');addscore(200);setv('curing',12);J('drop_advance');L('drop_slab');addscore(300);addscore(100);L('drop_advance');C('mark_impact');incv('state');la('kind');cp(1);J('drop_sound_crunch','nz');C('plof');ret();L('drop_sound_crunch');C('crunch');ret();L('drop_bad');cp(13);J('drop_far','nc');penalty(3);C('miss_sfx');ret();L('drop_far');penalty(5);C('miss_sfx');ret()
# Upper-floor labourer: deterministic patrol, harmless while stunned.
L('peon_active');la('level');cp(2);J('peon_inactive','c');la('state');cp(3);J('peon_inactive','c');C('hazard_limit');J('peon_inactive','nc');la('peon_x');R('ld e,a','ld d,19');C('bg_cell');cp(FLOOR);J('support_yes','z');cp(SCAFF);J('support_yes','z');cp(LAD);J('support_yes','z');L('peon_inactive');R('xor a');ret()
L('stun_peon');C('peon_active');R('or a');ret('z');la('peon_stun');R('or a');ret('nz');la('drop');R('rrca','rrca','rrca');andi(31);R('ld b,a');la('peon_x');R('sub b');cp(2);J('peon_hit_x','c');cp(255);ret('nz');L('peon_hit_x');setv('peon_stun',250);copyv('peon_x','impact_x');setv('impact_y',16);setv('impact',8);addscore(100);C('clonk');ret()
L('peon_update');C('peon_active');R('or a');ret('z');la('peon_stun');R('or a');J('peon_awake','z');R('ld b,a');la('elapsed');R('ld c,a','ld a,b');X('sub c',0x91);J('peon_stun_save','nc');R('xor a');L('peon_stun_save');sa('peon_stun');ret()
L('peon_awake');la('peon_cd');R('or a');J('peon_move','z');decv('peon_cd');L('peon_move');la('level');cp(14);J('peon_slow','c');la('hazard_tick');andi(3);J('peon_contact','nz');J('peon_step');L('peon_slow');la('hazard_tick');andi(7);J('peon_contact','nz');L('peon_step');la('peon_dir');R('ld b,a');la('peon_x');R('add a,b');sa('peon_next');la('peon_next');R('ld e,a','ld d,19');C('bg_cell');cp(FLOOR);J('peon_step_ok','z');cp(SCAFF);J('peon_step_ok','z');cp(LAD);J('peon_reverse','nz');L('peon_step_ok');copyv('peon_next','peon_x');J('peon_contact');L('peon_reverse');la('peon_dir');R('ld b,a','xor a','sub b');sa('peon_dir');
L('peon_contact');la('peon_cd');R('or a');ret('nz');la('grace');R('or a');ret('nz');la('py');cp(19);ret('nz');la('peon_x');cmpv('px');ret('nz');la('collect_mode');R('or a');J('lose_life','nz');setv('peon_cd',25);la('peon_dir');R('ld b,a');la('px');R('add a,b','add a,b');cp(2);ret('c');cp(30);ret('nc');sa('px');C('miss_sfx');ret()
# New hazards, introduced in test levels 4/5/6. Ground-based prototypes.
L('spark_active');la('level');cp(3);J('spark_inactive','c');la('state');cp(3);J('spark_inactive','c');C('hazard_limit');J('spark_inactive','nc');imm(1);ret();L('spark_inactive');R('xor a');ret()
# Sparks enter at the edge farthest from the player, cross the entire ground row,
# and leave without bouncing. 255 = offscreen. Wait is in logical updates.
L('spark_update');C('spark_active');R('or a');ret('z');incv('spark_tick');la('spark_x');cp(32);J('spark_in_flight','c');la('spark_wait');R('or a');J('spark_spawn','z');decv('spark_wait');ret()
L('spark_spawn');la('px');cp(16);J('spark_spawn_left','nc');setv('spark_x',31);setv('spark_dir',255);ret();L('spark_spawn_left');zero('spark_x');setv('spark_dir',1);ret()
L('spark_in_flight');la('spark_tick');andi(3);J('spark_contact','nz');la('spark_dir');R('ld b,a');la('spark_x');R('add a,b');sa('spark_x');cp(32);J('spark_contact','c');setv('spark_x',255);setv('spark_wait',40);ret()
L('spark_contact');la('grace');R('or a');ret('nz');la('py');cp(22);ret('nz');la('spark_x');R('ld b,a');la('px');R('sub b');add(1);cp(3);ret('nc');C('lose_life');ret()
L('flame_active');la('level');cp(10);J('flame_inactive','c');la('state');cp(3);J('flame_inactive','c');C('hazard_limit');J('flame_inactive','nc');imm(1);ret();L('flame_inactive');R('xor a');ret()
L('flame_update');C('flame_active');R('or a');ret('z');la('spark_tick');andi(15);J('flame_contact','nz');la('px');R('ld b,a');la('flame_x');R('cp b');J('flame_contact','z');J('flame_right','c');decv('flame_x');J('flame_contact');L('flame_right');incv('flame_x');L('flame_contact');la('grace');R('or a');ret('nz');la('py');cp(22);ret('nz');la('flame_x');R('ld b,a');la('px');R('sub b');cp(2);ret('nc');C('lose_life');ret()
L('ufo_update');la('level');cp(20);ret('c');la('state');cp(3);ret('c');C('hazard_limit');ret('nc');incv('alien_tick');la('ufo_active');R('or a');J('ufo_move','nz');la('alien_tick');andi(127);J('shot_update','nz');setv('ufo_active',1);setv('ufo_x',2);zero('ufo_fired');C('motor_sfx');J('shot_update');L('ufo_move');la('alien_tick');andi(3);J('ufo_fire','nz');incv('ufo_x');cp(30);J('ufo_fire','c');zero('ufo_active');J('shot_update');L('ufo_fire');la('ufo_fired');R('or a');J('shot_update','nz');la('shot_active');R('or a');J('shot_update','nz');la('ufo_x');cmpv('px');J('shot_update','nz');setv('ufo_fired',1);setv('shot_active',1);copyv('ufo_x','shot_x');setv('shot_y',5);C('miss_sfx');L('shot_update');la('shot_active');R('or a');ret('z');la('alien_tick');andi(1);J('shot_contact','nz');incv('shot_y');cp(23);J('shot_end','nc');L('shot_contact');la('grace');R('or a');ret('nz');la('shot_x');R('ld b,a');la('px');R('sub b');cp(2);ret('nc');la('shot_y');R('ld b,a');la('py');R('sub b');sub(1);cp(2);ret('nc');zero('shot_active');C('lose_life');ret();L('shot_end');zero('shot_active');ret()
L('check_exit');la('collect_mode');R('or a');J('exit_normal','z');la('collect_left');R('or a');ret('nz');L('exit_normal');la('jump');R('or a');ret('nz');la('fall');R('or a');ret('nz');la('state');C('compare_limit');ret('nz');la('py');cmpv('exit_y');ret('nz');la('exit_x');R('ld b,a');la('px');R('sub b');add(1);cp(3);ret('nc');addscore(1000);# remaining seconds bonus 10 per second
la('time');R('ld b,a');L('bonus_loop');R('ld a,b','or a');J('bonus_done','z');R('push bc');addscore(10);R('pop bc','dec b');J('bonus_loop');L('bonus_done');setv('state',241);ret()
# visual work feedback, independent from construction state
L('mark_impact');copyv('tx','impact_x');la('ty');sub(3);sa('impact_y');setv('impact',8);ret()
L('hazards');la('def_cd');R('or a');J('def_cd_done','z');R('ld b,a');la('elapsed');R('ld c,a','ld a,b');X('sub c',0x91);J('def_cd_store','nc');R('xor a');L('def_cd_store');sa('def_cd');L('def_cd_done');la('impact');R('or a');J('hazard_no_impact','z');decv('impact');L('hazard_no_impact');la('state');cp(3);ret('c');C('hazard_limit');ret('nc')
la('boss_stun');R('or a');J('boss_awake','z');R('ld b,a');la('elapsed');R('ld c,a','ld a,b');X('sub c',0x91);J('boss_stun_store','nc');R('xor a');L('boss_stun_store');sa('boss_stun');incv('hazard_tick');J('brick_update');L('boss_awake');la('boss_cd');R('or a');J('boss_no_cd','z');decv('boss_cd');L('boss_no_cd');incv('hazard_tick');la('level');cp(19);J('boss_slow','c');la('hazard_tick');andi(3);J('boss_collision','nz');J('boss_step');L('boss_slow');la('hazard_tick');andi(7);J('boss_collision','nz');L('boss_step');la('boss_dir');R('ld b,a');la('boss_x');R('add a,b');sa('boss_x');cp(8);J('boss_right','z');cp(28);J('boss_collision','nz');setv('boss_dir',255);J('boss_collision');L('boss_right');setv('boss_dir',1)
L('boss_collision');la('boss_cd');R('or a');J('brick_update','nz');la('grace');R('or a');J('brick_update','nz');la('py');cp(22);J('brick_update','nz');la('boss_x');cmpv('px');J('brick_update','nz');la('collect_mode');R('or a');J('lose_life','nz');setv('boss_cd',100);la('time');cp(5);J('boss_min','c');sub(4);J('boss_time');L('boss_min');imm(1);L('boss_time');sa('time');C('miss_sfx')
L('brick_update');la('state');cp(6);ret('c');la('brick_phase');R('or a');J('brick_wait','z');cp(1);J('brick_fall','nz');la('hazard_tick');andi(31);ret('nz');setv('brick_phase',2);setv('brick_y',6);ret()
L('brick_wait');la('hazard_tick');andi(63);ret('nz');setv('brick_phase',1);# alternate target between two lanes, away from ladder
la('brick_x');cp(18);J('brick_lane_a','nz');setv('brick_x',24);ret();L('brick_lane_a');setv('brick_x',18);ret()
L('brick_fall');la('hazard_tick');andi(1);J('brick_collision','nz');incv('brick_y');la('brick_y');cp(19);J('brick_done','nc');L('brick_collision');la('grace');R('or a');ret('nz');la('brick_x');cmpv('px');ret('nz');la('py');sub(1);cmpv('brick_y');J('brick_hit','z');la('py');sub(2);cmpv('brick_y');ret('nz');L('brick_hit');zero('brick_phase');C('lose_life');ret();L('brick_done');zero('brick_phase');ret()
# map compositor reuses GRIT layout and tile renderer (32-wide extension).
L('put_cell');R('push af','ld a,d');cp(24);J('put_invalid','nc');R('ld a,e');cp(32);J('put_invalid','nc');R('ld l,d','ld h,0','add hl,hl','add hl,hl','add hl,hl','add hl,hl','add hl,hl','ld b,0','ld c,e','add hl,bc');addradd('new_map');R('pop af','ld (hl),a');ret();L('put_invalid');R('pop af');ret()
L('compose');la('state');cp(240);J('compose_play','c');sub(240);lookup('map_ptrs');ld('new_map');L('unpack_map_next');R('ld a,(hl)','or a');ret('z');R('ld b,a','inc hl','ld a,(hl)','inc hl');L('unpack_map_run');R('ld (de),a','inc de','dec b');J('unpack_map_run','nz');J('unpack_map_next')
L('compose_play');C('refresh_bg');J('copy_bg');L('refresh_bg');la('state');cp(240);ret('nc');la('level');cmpv('cached_level');J('rebuild_bg','nz');la('state');cmpv('cached_state');ret('z')
L('rebuild_bg');copyv('level','cached_level');copyv('state','cached_state');lh('base_map');ld('background');lc(768);R('ldir');zero('patch_stage')
L('patch_next');la('level');lookup('level_patch_ptrs');R('push hl');la('patch_stage');R('ld l,a','ld h,0','add hl,hl','pop de','add hl,de','ld e,(hl)','inc hl','ld d,(hl)','ex de,hl')
L('patch_cell');R('ld a,(hl)');cp(255);J('patch_done','z');R('ld b,a');andi(3);R('ld d,a','inc hl','ld e,(hl)','inc hl','ld a,(hl)','inc hl','push hl','push af','ld l,e','ld h,d');addradd('background');R('pop af','ld (hl),a');R('ld a,b');andi(128);J('patch_single','nz');R('pop de','push de','ld a,(de)','ld b,a','inc de','push de','ld a,(hl)');L('patch_run');R('inc hl','ld (hl),a','dec b');J('patch_run','nz');R('pop hl','pop de');J('patch_cell');L('patch_single');R('pop hl');J('patch_cell')
L('patch_done');la('patch_stage');cmpv('state');ret('z');incv('patch_stage');J('patch_next')
L('copy_bg');lh('background');ld('new_map');lc(768);R('ldir');at(2,25,ord('F'));at(2,26,ord('A'));at(2,27,ord('S'));at(2,28,ord('E'));la('level');add(1);R('ld b,48');L('phase_tens');cp(10);J('phase_digits','c');sub(10);R('inc b');J('phase_tens');L('phase_digits');sa('phase_units');R('ld a,b','ld d,2','ld e,29');C('put_cell');la('phase_units');add(48);R('ld d,2','ld e,30');C('put_cell')
# Draw lift and active objective markers without contaminating collision terrain.
la('lift_x');R('or a');J('lift_draw_done','z')
for offset in (-1,0,1):
 la('lift_x');add(offset);R('ld e,a');la('lift_y');R('ld d,a');imm(LIFT);C('put_cell')
L('lift_draw_done');la('collect_mode');R('or a');J('draw_build_markers','z');C('collect_draw');la('collect_left');R('or a');J('collect_no_exit','nz');la('exit_x');R('ld e,a');la('exit_y');sub(1);R('ld d,a');imm(ids['exit']);C('put_cell');L('collect_no_exit');J('draw_hazard_actors');L('draw_build_markers');la('state');C('compare_limit');J('draw_exit_marker','z');C('metadata');la('sx');R('ld e,a');la('sy');sub(1);R('ld d,a');imm(ids['stock']);C('put_cell');la('tx');R('ld e,a');la('ty');sub(1);R('ld d,a');imm(ids['mark']);C('put_cell');J('marker_done');L('draw_exit_marker');la('exit_x');R('ld e,a');la('exit_y');sub(1);R('ld d,a');imm(ids['exit']);C('put_cell');L('marker_done')
# replace status text according to stage, pending/curing.
la('state');C('compare_limit');J('status_exit','z');C('metadata');la('pending');R('or a');J('status_drop','nz');la('curing');R('or a');J('status_cure','nz');la('kind');cp(0);J('status_crane','nz');la('carry');R('or a');J('status_carry','nz');lh('msg_stock');J('status_copy');L('status_carry');lh('msg_panel');J('status_copy');L('status_crane');cp(1);J('status_slab','nz');lh('msg_concrete');J('status_copy');L('status_slab');lh('msg_slab');J('status_copy');L('status_exit');lh('msg_exit');J('status_copy');L('status_drop');lh('msg_drop');J('status_copy');L('status_cure');lh('msg_cure');L('status_copy');ld('new_map');# set DE to row 23 offset
W('ld de,new_map+736',0x11,'status_dest');lc(32);R('ldir')
# crane position with simple trolley and descending bucket animation while pending.
la('cx');R('rrca','rrca','rrca');andi(31);sa('col')
la('col');R('ld e,a','ld d,3');imm(ids['trolley_simple']);C('put_cell')
la('pending');R('or a');J('crane_idle_anim','z');R('add a,a','ld b,a');imm(27);R('sub b');R('ld b,a');la('defensive');R('or a');J('crane_build_height','z');la('defense_y');J('crane_height_ready');L('crane_build_height');la('ty');L('crane_height_ready');sub(1);R('cp b');J('crane_cap','c');R('ld a,b');L('crane_cap');sa('hook_row');J('crane_hook_ready')
L('crane_idle_anim');setv('hook_row',7)
L('crane_hook_ready');setv('wire_row',4)
L('crane_wire_loop');la('wire_row');R('ld b,a');la('hook_row');R('cp b');J('crane_wire_done','z');la('col');R('ld e,a','ld d,b');imm(ids['wire']);C('put_cell');incv('wire_row');J('crane_wire_loop')
L('crane_wire_done');la('col');R('ld e,a');la('hook_row');R('ld d,a');la('pending');R('or a');J('crane_draw_hook','z');imm(ids['bucket_simple']);C('put_cell');J('crane_draw_done')
L('crane_draw_hook');imm(ids['hook_simple']);C('put_cell')
L('crane_draw_done')
# foreman patrol and falling material warning; impact sparks
L('draw_hazard_actors');la('state');cp(3);J('draw_impact','c');C('hazard_limit');J('draw_impact','nc');copyv('boss_x','actor_x');setv('actor_y',22);la('boss_stun');R('or a');J('boss_walk','z');J('boss_down');L('boss_walk');la('hazard_tick');andi(8);J('boss_walk2','nz');J('boss_walk1')
for name in ('walk1','walk2','down'):
 L('boss_'+name);la('boss_dir');cp(255);J('boss_'+name+'_right','nz');imm(ids['foreman_'+name+'_l']);J('boss_pose_draw');L('boss_'+name+'_right');imm(ids['foreman_'+name+'_r']);J('boss_pose_draw')
L('boss_pose_draw');C('draw_actor');la('boss_stun');R('or a');J('boss_draw_done','z');la('boss_x');R('ld e,a','ld d,19');imm(ids['impact_a']);C('put_cell');L('boss_draw_done')
C('peon_active');R('or a');J('peon_draw_done','z');copyv('peon_x','actor_x');setv('actor_y',19);la('peon_stun');R('or a');J('peon_walk','z');J('peon_down');L('peon_walk');la('hazard_tick');andi(8);J('peon_walk2','nz');J('peon_walk1')
for name in ('walk1','walk2','down'):
 L('peon_'+name);la('peon_dir');cp(255);J('peon_'+name+'_right','nz');imm(ids['labourer_'+name+'_l']);J('peon_pose_draw');L('peon_'+name+'_right');imm(ids['labourer_'+name+'_r']);J('peon_pose_draw')
L('peon_pose_draw');C('draw_actor');la('peon_stun');R('or a');J('peon_draw_done','z');la('peon_x');R('ld e,a','ld d,16');imm(ids['impact_a']);C('put_cell');L('peon_draw_done')
la('brick_phase');R('or a');J('draw_impact','z');cp(1);J('draw_brick','nz');la('brick_x');R('ld e,a','ld d,5');imm(ids['warning']);C('put_cell');J('draw_impact');L('draw_brick');la('brick_x');R('ld e,a');la('brick_y');R('ld d,a');imm(ids['brick']);C('put_cell')
L('draw_impact');la('impact');R('or a');J('draw_effect_done','z');andi(1);J('impact_even','z');imm(ids['impact_a']);J('impact_tile');L('impact_even');imm(ids['impact_b']);L('impact_tile');sa('effect_tile');la('impact_x');R('ld e,a');la('impact_y');R('ld d,a');la('effect_tile');C('put_cell');L('draw_effect_done')
C('spark_active');R('or a');J('draw_spark_done','z');la('spark_x');cp(32);J('draw_spark_done','nc');la('spark_tick');andi(2);J('spark_frame_b','nz');imm(ids['spark_a']);J('spark_frame_ready');L('spark_frame_b');imm(ids['spark_b']);L('spark_frame_ready');sa('effect_tile');la('spark_x');R('ld e,a','ld d,21');la('effect_tile');C('put_cell');L('draw_spark_done')
C('flame_active');R('or a');J('draw_flame_done','z');la('spark_tick');andi(4);J('flame_frame_b','nz');imm(ids['flame_a']);J('flame_frame_ready');L('flame_frame_b');imm(ids['flame_b']);L('flame_frame_ready');sa('effect_tile');la('flame_x');R('ld e,a','ld d,21');la('effect_tile');C('put_cell');L('draw_flame_done')
la('ufo_active');R('or a');J('draw_ufo_done','z');la('ufo_x');R('ld e,a','ld d,4');imm(ids['ufo']);C('put_cell');L('draw_ufo_done');la('shot_active');R('or a');J('draw_shot_done','z');la('shot_x');R('ld e,a');la('shot_y');R('ld d,a');imm(ids['shot']);C('put_cell');L('draw_shot_done')
# draw player 16x16; select pose by carry, jump, horizontal input.
la('death_flash');R('or a');J('death_draw','nz');la('grace');andi(8);J('player_drawn','nz');
la('carry');R('or a');J('pose_carry','nz');la('jump');R('or a');J('pose_jump','nz');la('dx');R('or a');J('pose_idle','z');la('motion');andi(1);J('pose_walk2','nz');J('pose_walk1')
for name in ('walk1','walk2','idle','carry','jump'):
 L('pose_'+name);la('facing');cp(255);J('pose_'+name+'_right','nz');imm(ids['player_'+name+'_l']);J('pose_done');L('pose_'+name+'_right');imm(ids['player_'+name][0]);J('pose_done')
L('pose_done');sa('pose');la('jump_shift');R('or a');J('player_aligned','z')
# Lookup pre-shifted original pose, copy to alternating tile bank. Only 12 tile IDs.
la('carry');R('or a');J('shift_jump','z');imm(2);J('shift_face');L('shift_jump');R('xor a');L('shift_face');R('ld b,a');la('facing');cp(255);J('shift_right','nz');R('inc b');L('shift_right');R('ld a,b','add a,a','add a,a','add a,a','ld b,a');la('jump_shift');R('add a,b');lookup('shift_ptrs');# toggle using explicit branch
la('shift_bank');R('or a');J('shift_use_a','nz');setv('shift_bank',1);ld('shift_glyph_b');imm(shiftbase+6);J('shift_copy');L('shift_use_a');zero('shift_bank');ld('shift_glyph_a');imm(shiftbase);L('shift_copy');sa('pose');lc(48);R('ldir')
for i in range(6):
 la('px');sub(1-i%2);R('ld e,a');la('py');sub(3-i//2);R('ld d,a');la('pose');add(i);C('put_cell')
J('player_drawn');L('player_aligned')
for i in range(4):
 la('px');sub(1-i%2);R('ld e,a');la('py');sub(2-i//2);R('ld d,a');la('pose');add(i);C('put_cell')
J('player_drawn');L('death_draw');C('draw_death');J('player_drawn');L('player_drawn');C('draw_hud');ret();L('draw_hud')
# HUD decimal via repeated 16-bit subtraction, output digits to map.
for src,offset,divisors in [('score',0,[10000,1000,100,10,1]),('time',13,[100,10,1])]:
 if src=='score':lhm(src)
 else:la(src);R('ld l,a','ld h,0')
 for i,d in enumerate(divisors):
  R('ld b,48');L(f'digit_{src}_{i}');ld(d);R('or a','sbc hl,de');J(f'digit_end_{src}_{i}','c');R('inc b');J(f'digit_{src}_{i}');L(f'digit_end_{src}_{i}');R('add hl,de','ld a,b');sa(f'hud_{src}_{i}')
la('lives');add(48);sa('hud_lives');ret()
# GRIT differential presenter: same scan and index LUT, extended to 768 cells and attrs.
L('present');lh('new_map');ld('old_map');lc(768);L('present_loop');R('ld a,(de)');rr('cp (hl)');J('present_next','z');R('ld a,(hl)','ld (de),a','push bc','push de','push hl','push af');ld('new_map');R('or a','sbc hl,de','push hl','add hl,hl');addradd('cell_lut');R('ld e,(hl)','inc hl','ld d,(hl)','ex de,hl','pop bc','pop af','push af','push bc');C('draw_tile');R('pop hl','pop af','push hl','ld l,a','ld h,0');addradd('attrs');R('ld a,(hl)','pop hl');ld(0x5800);R('add hl,de','ld (hl),a','pop hl','pop de','pop bc');L('present_next');R('inc hl','inc de');X('dec bc',0x0b);R('ld a,b','or c');J('present_loop','nz');ret()
exec(original[original.index("L('draw_tile');"):original.index('# variables and data')])
# Frame-sliced full-amplitude beeper. Each slice emits 28 square pulses;
# dec b / jp nz = 14T; per slice ~8-19ms depending on period.
# Queue lengths prioritize heavy impact over pickup and motor.
L('pickup_sfx');la('audio_left');R('or a');ret('nz');setv('audio_period',35);setv('audio_step',4);setv('audio_left',2);ret()
L('motor_sfx');la('audio_left');R('or a');ret('nz');setv('audio_period',45);setv('audio_step',3);setv('audio_left',3);ret()
L('crunch');setv('audio_period',38);setv('audio_step',9);setv('audio_left',5);ret()
L('plof');setv('audio_period',65);setv('audio_step',12);setv('audio_left',6);ret()
L('clonk');setv('audio_period',24);setv('audio_step',17);setv('audio_left',5);ret()
L('miss_sfx');la('audio_left');cp(4);ret('nc');setv('audio_period',95);setv('audio_step',5);setv('audio_left',3);ret()
L('audio_tick');la('audio_left');R('or a');ret('z');decv('audio_left');R('ld c,28');L('audio_pulse');imm(16);X('out ($fe),a',0xd3,0xfe);la('audio_period');R('ld b,a');L('audio_high');R('dec b');J('audio_high','nz');R('xor a');X('out ($fe),a',0xd3,0xfe);la('audio_period');R('ld b,a');L('audio_low');R('dec b');J('audio_low','nz');R('dec c');J('audio_pulse','nz');la('audio_step');R('ld b,a');la('audio_period');R('add a,b');sa('audio_period');ret()
L('draw_actor');sa('actor_pose')
for i in range(4):
 la('actor_x');sub(1-i%2);R('ld e,a');la('actor_y');sub(2-i//2);R('ld d,a');la('actor_pose');add(i);C('put_cell')
ret()
exec((P/'modes.py').read_text())
exec((P/'collect.py').read_text())
exec((P/'ending_code.py').read_text())
# data and aliases
for n in ['state','carry','fire_edge','latch','jump','fall','grace','subtime','motion','pending','curing','drop','score','score_hi','time','lives','px','py','cx','dir','joymode','dx','dy','fire','escape','last_frames','elapsed','up_latch','ty','tx','kind','col','pose','hook_row','wire_row','impact','impact_x','impact_y','effect_tile','hazard_tick','boss_cd','boss_x','boss_dir','brick_phase','brick_x','brick_y','audio_left','audio_period','audio_step','level','saved_score','saved_score_hi','saved_lives','cached_state','cached_level','patch_stage','defensive','def_cd','boss_stun','auto_changed','peon_x','peon_dir','peon_cd','peon_stun','actor_x','actor_y','actor_pose','defense_y','facing','down_latch','down_edge','jump_edge','contact_row','spark_tick','spark_x','spark_dir','spark_wait','flame_x','alien_tick','ufo_x','ufo_active','ufo_fired','shot_active','shot_x','shot_y','jump_origin','jump_tick','jump_shift','jump_height','fall_origin','shift_bank','phase_units','god','selected','peon_next','title_code','title_down','stage_limit','exit_x','exit_y','start_x','sx','sy','lift_x','lift_top','lift_bottom','lift_y','lift_dir','lift_tick','lift_wait','lift_rider']:data(n,[0])
for n,t in [('stock','PANEL: VE AL ALMACEN'),('panel','PANEL: VE A LA MARCA'),('concrete','HORMIGON: ABAJO EN MARCA'),('slab','FORJADO: ABAJO EN MARCA'),('exit','SUBE Y ALCANZA LA SALIDA'),('drop','BAJANDO CARGA...'),('cure','HORMIGON FRAGUANDO...')]:data('msg_'+n,t.ljust(32).encode())
L('level_info');[DW(f'info{i}') for i in range(len(levels))]
for i,l in enumerate(levels):data(f'info{i}',[len(l['modules'])*3,*l['exit'],l['start'],*(l['lift'] or (0,0,0))])
L('module_ptrs');[DW(f'modules{i}') for i in range(len(levels))]
for i,l in enumerate(levels):data(f'modules{i}',[v for m in l['modules'] for v in m[:4]])
data('time_table',[l['time'] for l in levels]);data('peon_start',[l['modules'][0][0] for l in levels])

labels['new_map']=0x6800;labels['old_map']=0x6b00;labels['status_dest']=labels['new_map']+736
for n,off in mt_dests.items():labels[n]=labels['new_map']+off
for src,off,count in [('score',0,5),('time',13,3)]:
 for i in range(count):labels[f'hud_{src}_{i}']=labels['new_map']+32+off+i
labels['hud_lives']=labels['new_map']+32+26
data('cell_lut',b''.join(struct.pack('<H',screen_addr(y*8,x)) for y in range(24) for x in range(32)))
data('glyphs',bank);labels['shift_glyph_a']=labels['glyphs']+shiftbase*8;labels['shift_glyph_b']=labels['shift_glyph_a']+48;data('attrs',attrs)
data('jump_arc',arc)
L('shift_ptrs')
for i in range(4):
 for off in range(8):DW(f'shift_{i}_{off}')
for i,name in enumerate(('player_jump','player_jump_l','player_carry','player_carry_l')):
 v=ids[name];start=v[0] if isinstance(v,list) else v
 raw=bank[start*8:start*8+32]
 for off in range(8):
  # visual foot at py*8-off: sprite starts 8-off pixels into 3-row span
  cols=[bytes(8-off)+raw[c*8:c*8+8]+raw[(c+2)*8:(c+2)*8+8]+bytes(off) for c in range(2)]
  data(f'shift_{i}_{off}',b''.join(cols[c][r*8:r*8+8] for r in range(3) for c in range(2)))

L('map_ptrs');[DW('map'+str(i)) for i in (240,241,242)]
flat=lambda g:bytes(v for row in g for v in row)
base=flat(levelmaps[0][0]);data('base_map',base);labels['background']=0x6e00
from endings import rle,make_ending
for i in (240,241,242):data('map'+str(i),rle(flat(maps[i])))
end_tiles=[];end_maps=[]
for i in (0,1):
 scr=make_ending(i,bank,ids);(P/f'FINAL_{i}.scr').write_bytes(scr)
 index=[]
 for y in range(24):
  for x in range(32):
   t=bytes(scr[screen_addr(y*8+j,x)-0x4000] for j in range(8))+bytes([scr[6144+y*32+x]])
   if t not in end_tiles:end_tiles.append(t)
   index.append(end_tiles.index(t))
 end_maps.append(bytes(index))
assert len(end_tiles)<256
for i,m in enumerate(end_maps):data(f'ending_scr{i}',m)
data('ending_pixels',b''.join(t[:8] for t in end_tiles));data('ending_attrs',[t[8] for t in end_tiles])
print('Ending tiles',len(end_tiles))
L('level_patch_ptrs');[DW(f'patchptr{l}') for l in range(len(layouts))]
for l in range(len(layouts)):
 L(f'patchptr{l}');[DW(f'patch{l}_{i}') for i in range(len(levelmaps[l]))]
seen={}
for l,ms in enumerate(levelmaps):
 prev=base
 for i,g in enumerate(ms):
  curr=flat(g);patch=bytearray();off=0
  while off<768:
   if prev[off]==curr[off]:off+=1;continue
   v=curr[off];end=off+1
   while end<768 and end-off<256 and prev[end]!=curr[end] and curr[end]==v:end+=1
   n=end-off
   if n>=2:patch.extend((off>>8,off&255,v,n-1))
   else:patch.extend((128|(off>>8),off&255,v))
   off=end
  patch.append(255);key=bytes(patch);name=f'patch{l}_{i}'
  if key in seen:labels[name]=labels[seen[key]]
  else:data(name,patch);seen[key]=name
  prev=curr
testmap=[[0]*32 for _ in range(24)]
for y,t in [(3,'ENCOFREITOR - MODO PRUEBAS'),(7,'Q/A ELIGE FASE'),(10,'FASE:          01'),(13,'GOD MODE:        1'),(15,'M: RECOGER MODO  '),(16,'O/P CAMBIA GOD MODE'),(18,'FUEGO PARA EMPEZAR'),(21,'N/X: SIGUIENTE EN GOD MODE')]:testmap[y][:len(t)]=map(ord,t)
data('test_map',flat(testmap))
import itertools
packed=bytearray()
for v,group in itertools.groupby((P/'assets/title.scr').read_bytes()):
 n=len(list(group))
 while n:k=min(n,255);packed.extend((k,v));n-=k
packed.append(0);data('title_scr',packed)
(P/'levels.json').write_text(json.dumps({'levels':levels,'maps':levelmaps,'tiles':{'floor':FLOOR,'scaffold':SCAFF,'ladder':LAD,'lift':LIFT}},separators=(',',':')))

for offset,n in fix:b[offset:offset+2]=struct.pack('<H',labels[n])
assert em.ORG+len(b)<0xff00,hex(em.ORG+len(b))
(P/'ENCOFREITOR.bin').write_bytes(b);(P/'symbols.json').write_text(json.dumps(labels,indent=2));(P/'ENCOFREITOR.asm').write_text('ORG $8000\n'+''.join(f'{n} equ ${a:04x}\n' for n,a in labels.items() if not any(x==n+':' for x in listing))+'\n'.join(listing)+'\n')
def num(n):return str(n).encode()+bytes([14,0,0,n&255,n>>8,0])
def header(t,n,l,p1,p2):return tap_block(0,bytes([t])+n.encode().ljust(10,b' ')[:10]+struct.pack('<HHH',l,p1,p2))
line=bytes([0xfd])+num(30719)+b':'+bytes([0xef])+b'""'+bytes([0xaf])+b':'+bytes([0xf9,0xc0])+num(em.ORG)+b'\r';program=b'\x00\x0a'+struct.pack('<H',len(line))+line
out=header(0,'ENCOFREITO',len(program),10,len(program))+tap_block(255,program)+header(3,'ENCOFREITO',len(b),em.ORG,0)+tap_block(255,b);assert len(read_tap(out))==4;(P/'ENCOFREITOR_V1.1.tap').write_bytes(out)
print(len(b),hex(em.ORG+len(b)),len(out))
