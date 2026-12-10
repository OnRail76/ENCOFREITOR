# Extension GRIT: modes share the native compositor, keyboard, actor tiles and audio.
# Mode 0 campaign interlude, 1 independent crane challenge, 2 independent Stacker.
mt_texts={}; mt_dests={}
def mt(y,x,t):
 if t not in mt_texts:mt_texts[t]='mini_text_'+str(len(mt_texts))
 dest=f'mini_dest_{y}_{x}';mt_dests[dest]=y*32+x
 lh(mt_texts[t]);ld(dest);lc(len(t));R('ldir')
def clear_map():
 lh('new_map');R('ld (hl),0');ld('new_map');R('inc de');lc(767);R('ldir')
def addmini(n):ld(n);C('mini_add')
def tileline(row,start,end,t,label):
 setv('line_x',start);L(label);la('line_x');R('ld e,a',f'ld d,{row}');imm(t);C('put_cell');incv('line_x');cp(end);J(label,'c')
L('main_menu');zero('mode_sel');C('invalidate');L('main_redraw');clear_map();mt(5,2,'ELIGE MODO DE JUEGO');mt(8,4,'01 ARCADE - 24 OBRAS');mt(10,4,'02 LA GRUA ASESINA');mt(12,4,'03 A DESTAJO');mt(14,4,'04 RECOGE Y LARGATE');mt(18,3,'RECORD GRUA:');lhm('record_killer');setv('record_row',18);C('draw_record');mt(19,3,'RECORD STACK:');lhm('record_stack');setv('record_row',19);C('draw_record');mt(21,2,'Q/A SELECT   FUEGO START');mt(23,5,'2026 TONY C. WARE');la('mode_sel');R('add a,a');add(8);R('ld d,a','ld e,2');imm(ord('>'));C('put_cell');C('present');C('menu_logo_draw');L('main_wait');R('halt');C('keys');la('fire');R('or a');J('main_start','nz');la('dy');cp(255);J('main_prev','z');cp(1);J('main_next','z');J('main_wait');L('main_prev');la('mode_sel');R('or a');J('main_prev_wrap','z');decv('mode_sel');J('main_release');L('main_prev_wrap');setv('mode_sel',3);J('main_release');L('main_next');incv('mode_sel');cp(4);J('main_release','c');zero('mode_sel');L('main_release');C('menu_release');J('main_redraw');L('main_start');C('menu_release');la('mode_sel');R('or a');J('start_arcade','z');cp(3);J('start_collect','z');sa('mini_mode');zero('score');zero('score_hi');setv('lives',3);zero('variant'); # A clobbered: reload
la('mini_mode');cp(1);J('start_killer','z');J('start_stack');L('start_collect');setv('collect_mode',1);J('start_arcade_common');L('start_arcade');zero('collect_mode');L('start_arcade_common');C('new_game');J('loop')
L('campaign_bonus');zero('mini_mode');la('level');R('rrca','rrca');andi(7);sa('variant');J('start_stack')
L('mini_init');zero('mini_tick');zero('mini_latch');zero('mini_pending');zero('mini_end');zero('mini_flash');zero('audio_left');setv('tune_tick',24);zero('subtime');setv('mini_x',3);setv('mini_dir',1);C('invalidate');la(0x5c78);sa('last_frames');ret()
L('start_killer');C('mini_init');setv('time',60);zero('hits');zero('escaped');zero('streak');zero('best_streak');zero('mini_hits');
for i in range(5):zero(f'w{i}x');setv(f'w{i}wait',i*9);zero(f'w{i}stun')
J('mini_loop')
L('start_stack');C('mini_init');zero('stack_n');zero('perfect_run');zero('mini_clear');zero('time');C('stack_setup');J('mini_loop')
# Geometry: width of the moving piece is limited by the previous supporting interval.
# Pyramid cuts width by 2 per layer; twin tower alternates left/right.
L('stack_setup');la('variant');R('ld l,a','ld h,0');addradd('stack_widths');R('ld a,(hl)');sa('left_w');sa('right_w');la('variant');R('ld l,a','ld h,0');addradd('stack_lefts');R('ld a,(hl)');sa('left_x');setv('right_x',21);C('stack_target');ret()
L('stack_target');la('variant');cp(3);J('stack_single','nz');la('stack_n');andi(1);J('stack_single','z');copyv('right_x','support_x');copyv('right_w','support_w');J('stack_target_ready');L('stack_single');copyv('left_x','support_x');copyv('left_w','support_w');L('stack_target_ready');copyv('support_w','piece_w');la('variant');cp(2);ret('nz');la('support_w');cp(3);ret('c');sub(2);sa('piece_w');ret()
L('mini_loop');C('sync');C('keys');la('escape');R('or a');J('mini_no_escape','z');la('mini_mode');R('or a');J('title','nz');L('mini_no_escape');incv('mini_tick');la('mini_mode');cp(1);J('mini_stack_update','nz');C('killer_clock');la('mini_end');R('or a');J('mini_finish','nz');C('workers_update');J('mini_move');L('mini_stack_update');L('mini_move');C('mini_crane');C('mini_compose');C('present');C('mini_tune');C('audio_tick');la('mini_end');R('or a');J('mini_loop','z');J('mini_finish')
# Clock on ROM frames. No god mode in score challenges.
L('killer_clock');la('elapsed');R('ld b,a');la('subtime');R('add a,b');L('killer_seconds');cp(50);J('killer_clock_store','c');sub(50);R('push af');decv('time');J('killer_clock_alive','nz');setv('mini_end',1);R('pop af');R('xor a');sa('subtime');ret();L('killer_clock_alive');R('pop af');J('killer_seconds');L('killer_clock_store');sa('subtime');ret()
# Auto crane, moving once per two logical frames in slow variants; faster later.
L('mini_crane');la('mini_flash');R('or a');J('mini_no_flash','z');decv('mini_flash');L('mini_no_flash');la('fire');R('or a');J('mini_fire_release','z');la('mini_latch');R('or a');J('mini_travel','nz');setv('mini_latch',1);la('mini_pending');R('or a');J('mini_travel','nz');setv('mini_pending',8);C('motor_sfx');ret();L('mini_fire_release');zero('mini_latch');L('mini_travel');la('mini_pending');R('or a');J('mini_slide','z');decv('mini_pending');ret('nz');setv('mini_flash',5);copyv('mini_x','flash_x');setv('flash_tile',ids['impact_a']);la('mini_mode');cp(1);J('mini_killer_contact','z');la('stack_n');C('stack_row');sa('flash_y');J('stack_hit');L('mini_killer_contact');setv('flash_y',20);J('killer_hit');L('mini_slide');la('mini_mode');cp(1);J('mini_slow','z');la('variant');cp(4);J('mini_not_final','nz');la('stack_n');cp(3);J('mini_fast','nc');J('mini_slow');L('mini_not_final');cp(3);J('mini_fast','nc');R('or a');J('mini_slow','nz');la('mini_tick');andi(3);ret('nz');J('mini_fast');L('mini_slow');la('mini_tick');andi(1);ret('nz');L('mini_fast');la('mini_dir');R('ld b,a');la('mini_x');R('add a,b');sa('mini_x');cp(3);J('mini_reverse_right','c');la('mini_mode');cp(1);J('mini_killer_bound','z');la('piece_w');R('ld b,a');la('mini_x');R('add a,b');cp(30);J('mini_reverse_left','nc');ret();L('mini_killer_bound');la('mini_x');cp(28);ret('c');L('mini_reverse_left');setv('mini_dir',255);ret();L('mini_reverse_right');setv('mini_x',3);setv('mini_dir',1);ret()
# Stacker overlap is [max(left),min(right)). Zero overlap ends the bonus.
L('stack_hit');la('mini_x');R('ld b,a');la('support_x');R('cp b');J('stack_left','nc');R('ld a,b');L('stack_left');sa('placed_x');la('mini_x');R('ld b,a');la('piece_w');R('add a,b');R('ld c,a');la('support_x');R('ld b,a');la('support_w');R('add a,b');R('cp c');J('stack_right','c');R('ld a,c');L('stack_right');R('ld b,a');la('placed_x');R('ld c,a','ld a,b');X('sub c',0x91);J('stack_fail','c');J('stack_fail','z');sa('placed_w');cmpv('piece_w');J('stack_partial','nz');la('variant');cp(2);J('stack_perfect','nz');la('piece_w');cmpv('support_w');J('stack_perfect','z');la('support_x');add(1);cmpv('placed_x');J('stack_partial','nz');L('stack_perfect');setv('flash_tile',ids['mark']);addmini(500);incv('perfect_run');cp(5);J('stack_scored','nz');addmini(2500);zero('perfect_run');J('stack_scored');L('stack_partial');addmini(250);zero('perfect_run');L('stack_scored');C('clonk');la('stack_n');R('ld l,a','ld h,0');addradd('stack_xs');la('placed_x');R('ld (hl),a');la('stack_n');R('ld l,a','ld h,0');addradd('stack_ws');la('placed_w');R('ld (hl),a');la('variant');cp(3);J('stack_update_left','nz');la('stack_n');andi(1);J('stack_update_left','z');copyv('placed_x','right_x');copyv('placed_w','right_w');J('stack_advance');L('stack_update_left');copyv('placed_x','left_x');copyv('placed_w','left_w');L('stack_advance');incv('stack_n');la('variant');R('ld l,a','ld h,0');addradd('stack_counts');R('ld a,(hl)');cmpv('stack_n');J('stack_done','z');C('stack_target');ret();L('stack_fail');setv('flash_tile',ids['warning']);C('plof');setv('mini_end',1);ret();L('stack_done');setv('mini_clear',1);setv('mini_end',1);ret()
# Saturating score: preserve 16-bit Arcade format, avoid wrap in score modes.
L('mini_add');lhm('score');R('add hl,de');J('mini_add_ok','nc');lh(65535);L('mini_add_ok');shm('score');ret()
# Five simultaneous worker slots, shared actor renderer; each has a different rhythm.
L('workers_update')
for i in range(5):C(f'worker_{i}')
ret()
for i,mask in enumerate([3,3,1,1,7]):
 x=f'w{i}x';d=f'w{i}dir';w=f'w{i}wait';st=f'w{i}stun';p=f'worker_{i}'
 L(p);la(st);R('or a');J(p+'_active','z');decv(st);ret('nz');zero(x);setv(w,9+i*3);ret()
 L(p+'_active');la(x);R('or a');J(p+'_move','nz');la(w);R('or a');J(p+'_spawn','z');decv(w);ret()
 L(p+'_spawn');la('mini_tick');andi(8);J(p+'_right','z');setv(x,29);setv(d,255);ret();L(p+'_right');setv(x,2);setv(d,1);ret()
 L(p+'_move');la('time');cp(30);J(p+'_slow','nc');la('mini_tick');andi(mask>>1);J(p+'_step','z');ret();L(p+'_slow');la('mini_tick');andi(mask);ret('nz');L(p+'_step')
 if i in (1,4):
  la('mini_tick');andi(31 if i==1 else 15);J(p+'_keep','nz');la(d);X('xor 254',0xee,254);sa(d);L(p+'_keep')
 if i==4:
  la('mini_tick');andi(32);ret('nz')
 la(d);R('ld b,a');la(x);R('add a,b');sa(x);cp(2);J(p+'_escaped','c');cp(30);ret('c');L(p+'_escaped');zero(x);setv(w,6+i*5);incv('escaped');ret()
L('killer_hit');zero('mini_hits');zero('hit_value');zero('hit_value_hi')
for i,points in enumerate([100,250,500,1000,750]):
 x=f'w{i}x';st=f'w{i}stun';n=f'hit_{i}'
 la(st);R('or a');J(n,'nz');la(x);R('or a');J(n,'z');R('ld b,a');la('mini_x');R('sub b');add(1);cp(4);J(n,'nc');setv(st,5);incv('mini_hits');incv('hits');lhm('hit_value');ld(points);R('add hl,de');shm('hit_value');L(n)
la('mini_hits');R('or a');J('killer_miss','z');incv('streak');la('streak');R('ld b,a');la('best_streak');R('cp b');J('killer_best','nc');R('ld a,b');sa('best_streak');L('killer_best');la('streak');cp(10);J('killer_x5','nc');cp(5);J('killer_x3','nc');cp(3);J('killer_x2','nc');imm(1);J('killer_mult');L('killer_x5');imm(5);J('killer_mult');L('killer_x3');imm(3);J('killer_mult');L('killer_x2');imm(2);L('killer_mult');sa('multiplier');L('killer_add_loop');lhm('hit_value');R('ex de,hl');C('mini_add');decv('multiplier');J('killer_add_loop','nz');la('mini_hits');cp(2);J('killer_sound','c');addmini(1000);L('killer_sound');C('clonk');ret();L('killer_miss');setv('flash_tile',ids['warning']);zero('streak');C('miss_sfx');ret()
# Render from a shared 768-byte blank scene with crane and ground, then draw actors and blocks.
L('mini_compose');lh('mini_base');ld('new_map');lc(768);R('ldir');la('mini_mode');cp(1);J('mini_draw_stack','nz');mt(2,9,'GRUA ASESINA');mt(23,0,'KO:');mt(23,9,'FUGAS:');mt(23,20,'RACHA:');
for n,x in [('hits',3),('escaped',15),('streak',26)]:
 la(n);R('ld d,23',f'ld e,{x}');C('mini_number')
for i in range(5):
 n=f'draw_worker{i}';la(f'w{i}x');R('or a');J(n+'_done','z');sa('actor_x');setv('actor_y',22);la(f'w{i}stun');R('or a');J(n+'_live','z');imm(ids['foreman_down_r'] if i==3 else ids['labourer_down_r']);J(n+'_pose');L(n+'_live');la(f'w{i}dir');cp(1);J(n+'_left','nz');la('mini_tick');andi(2);J(n+'_right2','nz');imm(ids['foreman_walk1_r'] if i==3 else ids['labourer_walk1_r']);J(n+'_pose');L(n+'_right2');imm(ids['foreman_walk2_r'] if i==3 else ids['labourer_walk2_r']);J(n+'_pose');L(n+'_left');la('mini_tick');andi(2);J(n+'_left2','nz');imm(ids['foreman_walk1_l'] if i==3 else ids['labourer_walk1_l']);J(n+'_pose');L(n+'_left2');imm(ids['foreman_walk2_l'] if i==3 else ids['labourer_walk2_l']);L(n+'_pose');C('draw_actor');la(f'w{i}stun');R('or a');J(n+'_done','z');la(f'w{i}x');R('ld e,a','ld d,19');imm(ids['impact_a']);C('put_cell');L(n+'_done')
setv('load_y',20);setv('load_w',3);la('mini_x');sub(1);sa('load_x');J('mini_draw_crane')
L('mini_draw_stack');la('variant');lookup('variant_names');ld('variant_name_dest');lc(24);R('ldir');mt(0,13,'            ');mt(23,0,'FUEGO: SOLTAR');mt(23,18,'NIVEL:');la('variant');add(1);R('ld d,23','ld e,24');C('mini_number');la('stack_n');R('ld d,23','ld e,29');C('mini_number')
# Base support fixed per variant, drawn at row 21. Built layers above, from stored actual intervals.
la('variant');R('ld l,a','ld h,0');addradd('stack_lefts');R('ld a,(hl)');sa('block_x');la('variant');R('ld l,a','ld h,0');addradd('stack_widths');R('ld a,(hl)');sa('block_w');setv('block_y',21);C('draw_block');la('variant');cp(3);J('stack_draw_rows','nz');setv('block_x',21);C('draw_block');L('stack_draw_rows');zero('draw_i');L('stack_draw_next');la('draw_i');cmpv('stack_n');J('stack_draw_done','z');la('draw_i');R('ld l,a','ld h,0');addradd('stack_xs');R('ld a,(hl)');sa('block_x');la('draw_i');R('ld l,a','ld h,0');addradd('stack_ws');R('ld a,(hl)');sa('block_w');la('draw_i');C('stack_row');sa('block_y');C('draw_block');incv('draw_i');J('stack_draw_next');L('stack_draw_done');la('stack_n');C('stack_row');sa('load_y');copyv('piece_w','load_w');copyv('mini_x','load_x')
L('mini_draw_crane');la('mini_x');R('ld e,a','ld d,3');imm(ids['trolley_simple']);C('put_cell');setv('hook_row',7);la('mini_pending');R('or a');J('mini_hook_idle','z');R('add a,a','ld b,a');la('load_y');R('sub b');cp(5);J('mini_hook_floor','c');sa('hook_row');J('mini_hook_idle');L('mini_hook_floor');setv('hook_row',5);L('mini_hook_idle');setv('wire_row',4);L('mini_wire');la('wire_row');cmpv('hook_row');J('mini_wire_done','z');la('mini_x');R('ld e,a');la('wire_row');R('ld d,a');imm(ids['wire']);C('put_cell');incv('wire_row');J('mini_wire');L('mini_wire_done');copyv('load_x','block_x');copyv('load_w','block_w');copyv('hook_row','block_y');C('draw_load');la('mini_flash');R('or a');J('mini_hud','z');la('flash_x');R('ld e,a');la('flash_y');R('ld d,a');la('flash_tile');C('put_cell');L('mini_hud');C('draw_hud');la('mini_mode');R('or a');ret('z');mt(0,25,'       ');mt(1,25,'       ');la('mini_mode');cp(1);ret('z');mt(1,13,'   ');ret()
L('stack_row');R('ld b,a');la('variant');cp(3);R('ld a,b');J('stack_row_one','nz');R('rrca');andi(127);L('stack_row_one');R('ld b,a');imm(20);R('sub b');ret()
# tile row writer keeps x/w unchanged for repeated base support.
L('draw_load');imm(ids['bucket_simple']);J('block_draw_common');L('draw_block');imm(FLOOR);L('block_draw_common');sa('block_tile');copyv('block_x','block_cursor');copyv('block_w','block_left');L('block_draw_loop');la('block_left');R('or a');ret('z');la('block_cursor');R('ld e,a');la('block_y');R('ld d,a');la('block_tile');C('put_cell');incv('block_cursor');decv('block_left');J('block_draw_loop')
# 3 digit counters, using local scratch because put_cell clobbers registers.
L('mini_number');sa('number_value');R('ld a,d');sa('number_y');R('ld a,e');sa('number_x');
for div in (100,10,1):
 L(f'num_begin_{div}');R('ld b,48');la('number_value');L(f'num_loop_{div}');cp(div);J(f'num_done_{div}','c');sub(div);R('inc b');J(f'num_loop_{div}');L(f'num_done_{div}');sa('number_value');R('ld a,b','push af');la('number_y');R('ld d,a');la('number_x');R('ld e,a','pop af');C('put_cell');incv('number_x')
ret()
# End screens: score stays on HUD; a failed campaign bonus does not cost a life.
L('mini_finish');C('update_record');C('mini_compose');la('mini_mode');cp(1);J('mini_result_stack','nz');mt(11,7,'TIEMPO AGOTADO');J('mini_result');L('mini_result_stack');la('mini_clear');R('or a');J('mini_result_fail','z');mt(10,4,'COBRAS HORAS EXTRAS!');la('mini_mode');R('or a');J('mini_result','nz');la('lives');cp(9);J('mini_result','nc');incv('lives');add(48);sa('hud_lives');J('mini_result');L('mini_result_fail');mt(10,9,'FIN DEL BONUS');L('mini_result');mt(12,5,'FUEGO PARA CONTINUAR');la('mini_mode');R('or a');J('mini_result_present','z');cp(1);J('mini_result_record_stack','nz');mt(14,3,'RECORD GRUA:');lhm('record_killer');J('mini_result_record');L('mini_result_record_stack');mt(14,3,'RECORD STACK:');lhm('record_stack');L('mini_result_record');setv('record_row',14);C('draw_record');la('mini_mode');cp(1);J('mini_result_present','nz');lhm('score');ld(10000);R('or a','sbc hl,de');J('mini_rank_low','c');mt(16,6,'MAESTRO DE LA GRUA');J('mini_result_present');L('mini_rank_low');lhm('score');ld(3000);R('or a','sbc hl,de');J('mini_rank_apprentice','c');mt(16,6,'GRUISTA EXPERTO');J('mini_result_present');L('mini_rank_apprentice');mt(16,6,'GRUISTA NOVATO');L('mini_result_present');C('present');C('audio_tick');C('menu_release');L('mini_result_wait');R('halt');C('audio_tick');C('keys');la('fire');R('or a');J('mini_result_wait','z');C('menu_release');la('mini_mode');R('or a');J('campaign_advance','z');cp(1);J('title','z');la('mini_clear');R('or a');J('title','z');incv('variant');cp(5);J('start_stack','c');zero('variant');J('start_stack')
# Mode-specific session high scores, preserved between games until reset.
L('update_record');la('mini_mode');R('or a');ret('z');cp(1);J('record_stack_check','nz');lhm('record_killer');R('ex de,hl');lhm('score');R('or a','sbc hl,de');ret('c');lhm('score');shm('record_killer');ret();L('record_stack_check');lhm('record_stack');R('ex de,hl');lhm('score');R('or a','sbc hl,de');ret('c');lhm('score');shm('record_stack');ret()
L('draw_record')
for i,d in enumerate((10000,1000,100,10,1)):
 R('ld b,48');L(f'rec_loop{i}');ld(d);R('or a','sbc hl,de');J(f'rec_end{i}','c');R('inc b');J(f'rec_loop{i}');L(f'rec_end{i}');R('add hl,de','push hl','ld a,b','push af');la('record_row');R('ld d,a',f'ld e,{17+i}','pop af');C('put_cell');R('pop hl')
ret()
# Short exclusive opening fanfare in six notes, non-blocking, uses existing beeper slices.
L('mini_tune');la('tune_tick');R('or a');ret('z');decv('tune_tick');andi(3);ret('nz');la('audio_left');R('or a');ret('nz');la('tune_tick');R('rrca','rrca');andi(7);R('ld l,a','ld h,0');addradd('tune_notes');R('ld a,(hl)');sa('audio_period');setv('audio_step',0);setv('audio_left',3);ret()
data('tune_notes',[38,48,57,38,64,76])
for n in ['tune_tick','flash_x','flash_y','flash_tile','record_killer','record_killer_hi','record_stack','record_stack_hi','record_row','mode_sel','mini_mode','variant','mini_tick','mini_latch','mini_pending','mini_end','mini_flash','mini_x','mini_dir','hits','escaped','streak','best_streak','mini_hits','hit_value','hit_value_hi','multiplier','stack_n','perfect_run','mini_clear','left_w','right_w','left_x','right_x','support_x','support_w','piece_w','placed_x','placed_w','load_x','load_y','load_w','block_x','block_y','block_w','block_tile','block_cursor','block_left','draw_i','number_value','number_y','number_x']+[f'w{i}{v}' for i in range(5) for v in ('x','dir','wait','stun')]:data(n,[0])
data('stack_xs',bytes(12));data('stack_ws',bytes(12));data('stack_widths',[5,2,9,2,5]);data('stack_lefts',[13,15,11,7,13]);data('stack_counts',[6,6,4,10,8])
g=[[0]*32 for _ in range(24)]
for y,x,t in [(0,0,'PUNTOS       TIEMPO      VIDAS'),(1,0,'00000        060          3')]:g[y][x:x+len(t)]=map(ord,t)
for x in range(32):g[22][x]=FLOOR
for y in range(3,22):g[y][1]=ids['mast']
for x in range(1,30):g[3][x]=ids['jib']
data('mini_base',bytes(v for row in g for v in row))

for t,n in mt_texts.items():data(n,t.encode())

L('variant_names');[DW(f'variant_name{i}') for i in range(5)]
for i,t in enumerate(['APILAMIENTO CLASICO','EL PILAR PERFECTO','LA PIRAMIDE','DOBLE ENCOFRADO','LA TORRE DEL MILLON']):data(f'variant_name{i}',t.center(24).encode())
mt_dests['variant_name_dest']=2*32+4

# Large title/menu display, independent of the 253 occupied tile IDs.
L('menu_logo_draw');lh('menu_logo_data')
for y in range(16,32):
 ld(screen_addr(y,5));lc(22);R('ldir')
for y in (2,3):
 lh(0x5800+y*32+5);X('ld (hl),70',0x36,70);ld(0x5800+y*32+6);lc(21);R('ldir')
ret();data('menu_logo_data',(P/'assets/menu_logo.bin').read_bytes())
