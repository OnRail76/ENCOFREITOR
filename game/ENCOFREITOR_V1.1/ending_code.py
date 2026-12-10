# Endings only after successful final level. Two direct SCRs, native score tiles, reveal punchline and fanfare.
L('final_ending');zero('audio_left');C('clear_end_maps');la('collect_mode');R('or a');J('ending_collect','nz');lh('ending_scr0');J('ending_screen');L('ending_collect');lh('ending_scr1');L('ending_screen');C('ending_render');C('ending_hide');C('ending_prepare');lhm('score');setv('record_row',22);C('draw_record');C('ending_director_label');C('present');zero('ending_step');L('ending_song');la('ending_step');R('ld l,a','ld h,0');addradd('ending_notes');R('ld a,(hl)');sa('audio_period');zero('audio_step');setv('audio_left',4);setv('ending_hold',6);L('ending_note_wait');R('halt');C('audio_tick');decv('ending_hold');J('ending_note_wait','nz');incv('ending_step');cp(4);J('ending_song_next','nz');C('ending_animation');L('ending_song_next');la('ending_step');cp(8);J('ending_song','c');C('ending_reveal');C('release_fire');L('ending_wait');R('halt');C('keys');la('fire');R('or a');J('ending_wait','z');C('release_fire');J('title')
L('clear_end_maps');clear_map();lh('old_map');R('ld (hl),0');ld('old_map');R('inc de');lc(767);R('ldir');ret()
L('ending_hide');imm(0);J('ending_punch_color');L('ending_reveal');imm(70);L('ending_punch_color');sa(0x5800+19*32);lh(0x5800+19*32);ld(0x5800+19*32+1);lc(63);R('ldir');ret()
data('ending_notes',[96,76,64,48,57,48,38,32]);data('ending_step',[0]);data('ending_hold',[0])

L('ending_render');shm('ending_map_ptr');lh(0);shm('ending_cell');L('ending_tile_loop');lhm('ending_map_ptr');R('ld a,(hl)','inc hl');shm('ending_map_ptr');sa('ending_id');R('ld l,a','ld h,0','add hl,hl','add hl,hl','add hl,hl');ld('ending_pixels');R('add hl,de');R('push hl');lhm('ending_cell');R('add hl,hl');ld('cell_lut');R('add hl,de','ld e,(hl)','inc hl','ld d,(hl)','ex de,hl','pop de')
for j in range(8):
 R('ld a,(de)','ld (hl),a')
 if j<7:R('inc de','inc h')
la('ending_id');R('ld l,a','ld h,0');ld('ending_attrs');R('add hl,de','ld a,(hl)','push af');lhm('ending_cell');ld(0x5800);R('add hl,de','pop af','ld (hl),a');lhm('ending_cell');R('inc hl');shm('ending_cell');R('ld a,h');cp(3);J('ending_tile_loop','c');ret()
data('ending_cell',[0,0]);data('ending_map_ptr',[0,0]);data('ending_id',[0])

# At the midpoint of the fanfare the building lights up, or the worker enters his room.
L('ending_prepare');la('collect_mode');R('or a');J('ending_home_prepare','nz');imm(6);J('ending_window_color');L('ending_home_prepare');R('xor a');
for y,x in [(13,19),(14,19),(15,19)]:sa(0x5800+y*32+x)
for y,x,n in [(10,22,4),(11,21,7)]:
 a=0x5800+y*32+x;sa(a);lh(a);ld(a+1);lc(n-1);R('ldir')
ret()
L('ending_animation');la('collect_mode');R('or a');J('ending_home_enter','nz');imm(70);J('ending_window_color');L('ending_home_enter');R('xor a')
for y in (15,16):
 for x in (3,4):sa(0x5800+y*32+x)
for y,c in [(13,70),(14,69),(15,71)]:imm(c);sa(0x5800+y*32+19)
for y,x,n,c in [(10,22,4,70),(11,21,7,69)]:
 a=0x5800+y*32+x;imm(c);sa(a);lh(a);ld(a+1);lc(n-1);R('ldir')
ret()
L('ending_window_color')
for y in (6,8,10,12,14):
 a=0x5800+y*32+11;sa(a);lh(a);ld(a+1);lc(9);R('ldir')
ret()

L('ending_director_label');la('selected');R('ld b,a');la('god');R('or b');ret('z');lh('ending_director_text');ld(0x6800+3*32);lc(32);R('ldir');ret()
data('ending_director_text',b'FINAL - PRUEBA DIRECTOR'.center(32))
