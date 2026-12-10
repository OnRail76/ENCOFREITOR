ORG $8000
collect_ram equ $7100
new_map equ $6800
old_map equ $6b00
status_dest equ $6ae0
mini_dest_5_2 equ $68a2
mini_dest_8_4 equ $6904
mini_dest_10_4 equ $6944
mini_dest_12_4 equ $6984
mini_dest_14_4 equ $69c4
mini_dest_18_3 equ $6a43
mini_dest_19_3 equ $6a63
mini_dest_21_2 equ $6aa2
mini_dest_23_5 equ $6ae5
mini_dest_2_9 equ $6849
mini_dest_23_0 equ $6ae0
mini_dest_23_9 equ $6ae9
mini_dest_23_20 equ $6af4
mini_dest_0_13 equ $680d
mini_dest_23_18 equ $6af2
mini_dest_0_25 equ $6819
mini_dest_1_25 equ $6839
mini_dest_1_13 equ $682d
mini_dest_11_7 equ $6967
mini_dest_10_9 equ $6949
mini_dest_12_5 equ $6985
mini_dest_14_3 equ $69c3
mini_dest_16_6 equ $6a06
variant_name_dest equ $6844
hud_score_0 equ $6820
hud_score_1 equ $6821
hud_score_2 equ $6822
hud_score_3 equ $6823
hud_score_4 equ $6824
hud_time_0 equ $682d
hud_time_1 equ $682e
hud_time_2 equ $682f
hud_lives equ $683a
shift_glyph_a equ $ca65
shift_glyph_b equ $ca95
background equ $6e00
patch1_0 equ $e56f
patch1_1 equ $e592
patch1_2 equ $e59f
patch1_3 equ $e5a6
patch2_1 equ $e570
patch2_2 equ $e57d
patch2_3 equ $e584
patch3_0 equ $e56f
patch3_4 equ $e570
patch3_5 equ $e57d
patch3_6 equ $e584
patch3_7 equ $e592
patch3_8 equ $e59f
patch3_9 equ $e5a6
patch3_10 equ $e5b4
patch3_11 equ $e5c1
patch3_12 equ $e5c8
patch3_13 equ $e645
patch3_14 equ $e652
patch3_16 equ $e5d6
patch3_17 equ $e5e3
patch3_18 equ $e5ea
patch4_0 equ $e56f
patch4_1 equ $e667
patch4_2 equ $e674
patch5_1 equ $e667
patch5_2 equ $e674
patch5_3 equ $e67b
patch5_4 equ $e570
patch5_5 equ $e57d
patch5_6 equ $e584
patch5_7 equ $e601
patch5_8 equ $e60e
patch5_9 equ $e615
patch5_16 equ $e6a5
patch5_17 equ $e6b2
patch5_18 equ $e6b9
patch5_19 equ $e6c7
patch5_20 equ $e6d4
patch6_1 equ $e601
patch6_2 equ $e60e
patch6_4 equ $e592
patch6_5 equ $e59f
patch6_6 equ $e5a6
patch6_7 equ $e570
patch6_8 equ $e57d
patch6_9 equ $e584
patch6_10 equ $e645
patch6_11 equ $e652
patch6_12 equ $e689
patch6_13 equ $e623
patch6_14 equ $e630
patch7_1 equ $e592
patch7_2 equ $e59f
patch7_3 equ $e5a6
patch7_4 equ $e623
patch7_5 equ $e630
patch7_6 equ $e79f
patch7_7 equ $e5b4
patch7_8 equ $e5c1
patch7_10 equ $e645
patch7_11 equ $e652
patch7_12 equ $e659
patch7_13 equ $e5d6
patch7_14 equ $e5e3
patch7_15 equ $e5ea
patch7_16 equ $e7ad
patch7_17 equ $e7ba
patch7_18 equ $e7c1
patch8_0 equ $e56f
patch8_1 equ $e601
patch8_2 equ $e60e
patch8_3 equ $e791
patch8_4 equ $e623
patch8_5 equ $e630
patch8_6 equ $e637
patch8_7 equ $e7ad
patch8_8 equ $e7ba
patch8_9 equ $e7c1
patch9_1 equ $e667
patch9_2 equ $e674
patch9_3 equ $e67b
patch9_4 equ $e570
patch9_5 equ $e57d
patch9_6 equ $e584
patch9_7 equ $e601
patch9_8 equ $e60e
patch9_9 equ $e615
patch9_10 equ $e718
patch9_11 equ $e725
patch9_12 equ $e72c
patch9_13 equ $e73a
patch9_14 equ $e747
patch9_15 equ $e74e
patch9_16 equ $e645
patch9_17 equ $e652
patch9_18 equ $e689
patch9_19 equ $e6a5
patch9_20 equ $e6b2
patch9_22 equ $e76a
patch9_23 equ $e777
patch10_1 equ $e667
patch10_2 equ $e674
patch10_3 equ $e697
patch10_4 equ $e718
patch10_5 equ $e725
patch10_7 equ $e73a
patch10_8 equ $e747
patch10_10 equ $e6a5
patch10_11 equ $e6b2
patch10_12 equ $e855
patch10_13 equ $e6c7
patch10_14 equ $e6d4
patch10_15 equ $e6db
patch10_19 equ $e5d6
patch10_20 equ $e5e3
patch10_22 equ $e7ad
patch10_23 equ $e7ba
patch10_25 equ $e76a
patch10_26 equ $e777
patch10_27 equ $e77e
patch11_0 equ $e56f
patch11_1 equ $e667
patch11_2 equ $e674
patch11_3 equ $e67b
patch11_4 equ $e570
patch11_5 equ $e57d
patch11_6 equ $e584
patch11_7 equ $e592
patch11_8 equ $e59f
patch11_9 equ $e5a6
patch11_10 equ $e601
patch11_11 equ $e60e
patch11_12 equ $e791
patch11_13 equ $e5b4
patch11_14 equ $e5c1
patch11_15 equ $e5c8
patch11_16 equ $e645
patch11_17 equ $e652
patch11_18 equ $e689
patch11_19 equ $e896
patch11_20 equ $e8a3
patch11_21 equ $e8aa
patch11_22 equ $e5d6
patch11_23 equ $e5e3
patch11_24 equ $e8b8
patch11_25 equ $e7e6
patch11_26 equ $e7f3
patch11_27 equ $e7fa
patch12_1 equ $e570
patch12_2 equ $e57d
patch12_4 equ $e645
patch12_5 equ $e652
patch12_6 equ $e689
patch12_7 equ $e896
patch12_8 equ $e8a3
patch12_13 equ $e7e6
patch12_14 equ $e7f3
patch12_15 equ $e7fa
patch13_1 equ $e667
patch13_2 equ $e674
patch13_4 equ $e601
patch13_5 equ $e60e
patch13_7 equ $e623
patch13_8 equ $e630
patch13_9 equ $e79f
patch13_10 equ $e645
patch13_11 equ $e652
patch13_12 equ $e689
patch13_13 equ $e6a5
patch13_14 equ $e6b2
patch13_15 equ $e855
patch13_16 equ $e896
patch13_17 equ $e8a3
patch13_18 equ $e8aa
patch13_19 equ $e7ad
patch13_20 equ $e7ba
patch13_21 equ $e7c1
patch13_22 equ $e808
patch13_23 equ $e815
patch14_0 equ $e56f
patch14_1 equ $e667
patch14_2 equ $e674
patch14_3 equ $e697
patch14_4 equ $e570
patch14_5 equ $e57d
patch14_7 equ $e592
patch14_8 equ $e59f
patch14_10 equ $e601
patch14_11 equ $e60e
patch14_12 equ $e615
patch14_13 equ $e718
patch14_14 equ $e725
patch14_15 equ $e72c
patch15_1 equ $e601
patch15_2 equ $e60e
patch15_3 equ $e934
patch15_4 equ $e570
patch15_5 equ $e57d
patch15_6 equ $e8e5
patch15_7 equ $e645
patch15_8 equ $e652
patch15_9 equ $e659
patch15_10 equ $e623
patch15_11 equ $e630
patch15_12 equ $e637
patch15_13 equ $e7ad
patch15_14 equ $e7ba
patch15_15 equ $e8c6
patch15_16 equ $e5d6
patch15_17 equ $e5e3
patch15_18 equ $e8b8
patch15_19 equ $e896
patch15_20 equ $e8a3
patch15_21 equ $e8aa
patch15_22 equ $e8f8
patch15_23 equ $e905
patch15_25 equ $e808
patch15_26 equ $e815
patch15_27 equ $e81c
patch16_1 equ $e667
patch16_2 equ $e674
patch16_3 equ $e92f
patch16_4 equ $e718
patch16_5 equ $e725
patch16_7 equ $e73a
patch16_8 equ $e747
patch16_9 equ $e888
patch16_10 equ $e6a5
patch16_11 equ $e6b2
patch16_12 equ $e855
patch16_13 equ $e6c7
patch16_14 equ $e6d4
patch16_15 equ $e6db
patch16_16 equ $e76a
patch16_17 equ $e777
patch16_18 equ $e863
patch16_22 equ $e6e9
patch16_23 equ $e6f6
patch17_1 equ $e592
patch17_2 equ $e59f
patch17_4 equ $e5b4
patch17_5 equ $e5c1
patch17_6 equ $e5c8
patch17_7 equ $e7ad
patch17_8 equ $e7ba
patch17_9 equ $e8c6
patch17_10 equ $e5d6
patch17_11 equ $e5e3
patch17_12 equ $e8b8
patch17_13 equ $e896
patch17_14 equ $e8a3
patch17_15 equ $e8aa
patch17_16 equ $e6c7
patch17_17 equ $e6d4
patch17_18 equ $e6db
patch17_19 equ $e8f8
patch17_20 equ $e905
patch17_21 equ $e980
patch17_22 equ $e7e6
patch17_23 equ $e7f3
patch17_25 equ $e808
patch17_26 equ $e815
patch17_27 equ $e939
patch17_28 equ $e9a8
patch17_29 equ $e9b5
patch17_30 equ $e9bc
patch18_1 equ $e667
patch18_2 equ $e674
patch18_3 equ $e92f
patch18_4 equ $e570
patch18_5 equ $e57d
patch18_6 equ $e8e5
patch18_7 equ $e5b4
patch18_8 equ $e5c1
patch18_9 equ $e7d8
patch18_10 equ $e645
patch18_11 equ $e652
patch18_12 equ $e659
patch18_13 equ $e5d6
patch18_14 equ $e5e3
patch18_15 equ $e8b8
patch18_16 equ $e7ad
patch18_17 equ $e7ba
patch18_18 equ $e8c6
patch18_19 equ $e9a8
patch18_20 equ $e9b5
patch18_21 equ $e9bc
patch18_22 equ $e808
patch18_23 equ $e815
patch18_24 equ $e939
patch18_25 equ $e9fa
patch18_26 equ $ea07
patch19_1 equ $e667
patch19_2 equ $e674
patch19_3 equ $e92f
patch19_4 equ $e570
patch19_5 equ $e57d
patch19_6 equ $e8e5
patch19_7 equ $e601
patch19_8 equ $e60e
patch19_9 equ $e934
patch19_10 equ $e718
patch19_11 equ $e725
patch19_12 equ $e9a3
patch19_13 equ $e73a
patch19_14 equ $e747
patch19_15 equ $e74e
patch19_16 equ $e6a5
patch19_17 equ $e6b2
patch19_18 equ $e6b9
patch19_19 equ $e6c7
patch19_20 equ $e6d4
patch19_21 equ $e75c
patch19_22 equ $e76a
patch19_23 equ $e777
patch19_24 equ $e77e
patch19_25 equ $e9a8
patch19_26 equ $e9b5
patch19_28 equ $e808
patch19_29 equ $e815
patch19_30 equ $e81c
patch19_31 equ $e8f8
patch19_32 equ $e905
patch19_33 equ $e980
patch19_34 equ $e6e9
patch19_35 equ $e6f6
patch19_36 equ $e6fd
patch19_37 equ $e82a
patch19_38 equ $e837
patch20_1 equ $e601
patch20_2 equ $e60e
patch20_3 equ $e934
patch20_4 equ $e592
patch20_5 equ $e59f
patch20_6 equ $ea31
patch20_7 equ $e570
patch20_8 equ $e57d
patch20_9 equ $e8e5
patch20_10 equ $e645
patch20_11 equ $e652
patch20_12 equ $e689
patch20_13 equ $e5b4
patch20_14 equ $e5c1
patch20_15 equ $e5c8
patch20_16 equ $e623
patch20_17 equ $e630
patch20_18 equ $e637
patch20_19 equ $e5d6
patch20_20 equ $e5e3
patch20_21 equ $e8b8
patch20_22 equ $e7e6
patch20_23 equ $e7f3
patch20_24 equ $ea36
patch21_1 equ $e667
patch21_2 equ $e674
patch21_3 equ $e92f
patch21_4 equ $e592
patch21_5 equ $e59f
patch21_6 equ $ea31
patch21_7 equ $e718
patch21_8 equ $e725
patch21_9 equ $e9a3
patch21_10 equ $e73a
patch21_11 equ $e747
patch21_12 equ $e74e
patch21_13 equ $e5b4
patch21_14 equ $e5c1
patch21_15 equ $e7d8
patch21_16 equ $e6a5
patch21_17 equ $e6b2
patch21_18 equ $e855
patch21_19 equ $e6c7
patch21_20 equ $e6d4
patch21_21 equ $e75c
patch21_22 equ $e896
patch21_23 equ $e8a3
patch21_24 equ $e8ea
patch21_25 equ $e5d6
patch21_26 equ $e5e3
patch21_27 equ $e5ea
patch21_28 equ $e7ad
patch21_29 equ $e7ba
patch21_30 equ $e7c1
patch21_31 equ $e76a
patch21_32 equ $e777
patch21_33 equ $e863
patch21_34 equ $e9a8
patch21_35 equ $e9b5
patch21_36 equ $ea78
patch21_37 equ $e7e6
patch21_38 equ $e7f3
patch21_39 equ $ea36
patch21_40 equ $e6e9
patch21_41 equ $e6f6
patch21_42 equ $e9ca
patch22_1 equ $e667
patch22_2 equ $e674
patch22_3 equ $e92f
patch22_4 equ $e570
patch22_5 equ $e57d
patch22_6 equ $e8e5
patch22_7 equ $e592
patch22_8 equ $e59f
patch22_9 equ $ea31
patch22_10 equ $e718
patch22_11 equ $e725
patch22_12 equ $e9a3
patch22_13 equ $e73a
patch22_14 equ $e747
patch22_15 equ $e888
patch22_16 equ $e623
patch22_17 equ $e630
patch22_18 equ $e79f
patch22_19 equ $e5b4
patch22_20 equ $e5c1
patch22_21 equ $e7d8
patch22_22 equ $e6a5
patch22_23 equ $e6b2
patch22_24 equ $e855
patch22_25 equ $e6c7
patch22_26 equ $e6d4
patch22_27 equ $e6db
patch22_28 equ $e896
patch22_29 equ $e8a3
patch22_30 equ $e8aa
patch22_31 equ $e5d6
patch22_32 equ $e5e3
patch22_33 equ $e8b8
patch22_34 equ $e76a
patch22_35 equ $e777
patch22_36 equ $e863
patch22_37 equ $e9a8
patch22_38 equ $e9b5
patch22_39 equ $e9bc
patch22_40 equ $e808
patch22_41 equ $e815
patch22_42 equ $e939
patch22_43 equ $e7e6
patch22_44 equ $e7f3
patch22_45 equ $ea36
patch22_46 equ $eaa9
patch22_47 equ $eab6
patch22_48 equ $eabd
patch23_1 equ $e667
patch23_2 equ $e674
patch23_3 equ $e92f
patch23_4 equ $e592
patch23_5 equ $e59f
patch23_6 equ $ea31
patch23_7 equ $e718
patch23_8 equ $e725
patch23_9 equ $e9a3
patch23_10 equ $e73a
patch23_11 equ $e747
patch23_12 equ $e74e
patch23_13 equ $e623
patch23_14 equ $e630
patch23_15 equ $e637
patch23_16 equ $e5b4
patch23_17 equ $e5c1
patch23_18 equ $e5c8
patch23_19 equ $e645
patch23_20 equ $e652
patch23_21 equ $e689
patch23_22 equ $e6a5
patch23_23 equ $e6b2
patch23_24 equ $e855
patch23_25 equ $e896
patch23_26 equ $e8a3
patch23_27 equ $e8aa
patch23_28 equ $e7ad
patch23_29 equ $e7ba
patch23_30 equ $e7c1
patch23_31 equ $e808
patch23_32 equ $e815
patch23_33 equ $e939
patch23_34 equ $e7e6
patch23_35 equ $e7f3
patch23_36 equ $ea36
patch23_37 equ $e8f8
patch23_38 equ $e905
patch23_39 equ $e980
patch23_40 equ $eaa9
patch23_41 equ $eab6
entry:
    di
    ld sp,$7ff0
    ld iy,$5c3a
    im 1
    ei
    xor a
    ld (joymode),a
    xor a
    out ($fe),a
title:
    xor a
    ld (collect_mode),a
    xor a
    ld (death_flash),a
    xor a
    ld (god),a
    xor a
    ld (selected),a
    xor a
    ld (title_code),a
    xor a
    ld (title_down),a
    ld a,240
    ld (state),a
    call unpack_title
    call release_fire
    jp title_wait
unpack_title:
    ld hl,title_scr
unpack_screen:
    ld de,16384
title_unpack_next:
    ld a,(hl)
    or a
    ret z
    ld b,a
    inc hl
    ld a,(hl)
    inc hl
title_unpack_run:
    ld (de),a
    inc de
    dec b
    jp nz,title_unpack_run
    jp title_unpack_next
title_wait:
    halt
    call keys
    ld a,(dy)
    cp 1
    jp nz,title_up
    ld a,(title_down)
    or a
    jp nz,title_fire
    ld a,1
    ld (title_down),a
    ld a,(title_code)
    cp 2
    jp nc,title_fire
    ld a,(title_code)
    inc a
    ld (title_code),a
    jp title_fire
title_up:
    xor a
    ld (title_down),a
title_fire:
    ld a,(fire)
    or a
    jp z,title_wait
    ld a,(title_code)
    cp 2
    jp nc,test_menu
    ld a,(dy)
    cp 1
    jp z,test_menu
    call release_fire
    jp main_menu
test_menu:
    call menu_release
    ld a,1
    ld (god),a
    call invalidate
menu_redraw:
    ld hl,test_map
    ld de,new_map
    ld bc,768
    ldir
    ld a,(selected)
    add a,1
    ld b,48
menu_tens:
    cp 10
    jp c,menu_digits
    sub 10
    inc b
    jp menu_tens
menu_digits:
    ld (phase_units),a
    ld a,b
    ld d,10
    ld e,15
    call put_cell
    ld a,(phase_units)
    add a,48
    ld d,10
    ld e,16
    call put_cell
    ld a,(god)
    add a,48
    ld d,13
    ld e,17
    call put_cell
    ld a,(collect_mode)
    add a,48
    ld d,15
    ld e,18
    call put_cell
    call present
menu_wait:
    halt
    call keys
    ld a,(fire)
    or a
    jp nz,menu_start
    ld a,(dy)
    cp 255
    jp z,menu_inc
    cp 1
    jp z,menu_dec
    ld bc,32766
    in a,(c)
    bit 2,a
    jp z,menu_toggle_collect
    ld a,(dx)
    or a
    jp z,menu_wait
    ld a,(god)
    xor 1
    ld (god),a
    jp menu_again
menu_toggle_collect:
    ld a,(collect_mode)
    xor 1
    ld (collect_mode),a
menu_m_release:
    halt
    ld bc,32766
    in a,(c)
    bit 2,a
    jp z,menu_m_release
    jp menu_again
menu_inc:
    ld a,(selected)
    inc a
    ld (selected),a
    cp 24
    jp c,menu_again
    xor a
    ld (selected),a
    jp menu_again
menu_dec:
    ld a,(selected)
    or a
    jp z,menu_wrap
    ld a,(selected)
    dec a
    ld (selected),a
    jp menu_again
menu_wrap:
    ld a,23
    ld (selected),a
menu_again:
    call menu_release
    jp menu_redraw
menu_start:
    call menu_release
    ld a,(selected)
    ld (level),a
    call reset_level
    jp loop
menu_release:
    halt
    call keys
    ld a,(fire)
    or a
    jp nz,menu_release
    ld a,(dx)
    or a
    jp nz,menu_release
    ld a,(dy)
    or a
    jp nz,menu_release
    ret 
loop:
    call sync
    call keys
    ld a,(god)
    or a
    jp z,no_skip
    ld a,(escape)
    or a
    jp nz,skip_phase
    ld bc,32766
    in a,(c)
    bit 3,a
    jp nz,no_skip
skip_phase:
    ld a,241
    ld (state),a
no_skip:
    call clock
    ld a,(state)
    cp 240
    jp nc,end_state
    call input_edges
    ld a,(collect_mode)
    or a
    jp nz,loop_no_crane
    call crane
loop_no_crane:
    call refresh_bg
    call lift_update
    call move_player
    ld a,(collect_mode)
    or a
    jp nz,loop_collect
    call action
    call defense
    jp loop_hazards
loop_collect:
    call collect_pick
loop_hazards:
    call hazards
    call peon_update
    call spark_update
    call flame_update
    call ufo_update
    call check_exit
    call compose
    call present
    call hud_colors
    call audio_tick
    jp loop
end_state:
    ld a,(state)
    cp 241
    jp nz,ordinary_end
    ld a,(level)
    cp 23
    jp z,final_ending
ordinary_end:
    call compose
    call present
    ld a,(state)
    cp 242
    jp z,game_over
    call release_fire
win_wait:
    halt
    call keys
    ld a,(fire)
    or a
    jp z,win_wait
    call release_fire
    ld a,(level)
    cp 23
    jp nc,title
    ld a,(collect_mode)
    or a
    jp nz,campaign_advance
    ld a,(god)
    or a
    jp nz,campaign_advance
    ld a,(level)
    and 3
    cp 3
    jp z,campaign_bonus
campaign_advance:
    ld a,(level)
    inc a
    ld (level),a
    ld hl,(score)
    ld (saved_score),hl
    ld a,(lives)
    ld (saved_lives),a
    call reset_level
    ld hl,(saved_score)
    ld (score),hl
    ld a,(saved_lives)
    ld (lives),a
    jp loop
game_over:
    ld b,150
over_wait:
    halt
    dec b
    jp nz,over_wait
    jp title
new_game:
    xor a
    ld (level),a
reset_level:
    xor a
    ld (death_flash),a
    ld a,1
    ld (facing),a
    ld a,255
    ld (cached_state),a
    ld a,255
    ld (cached_level),a
    xor a
    ld (down_latch),a
    xor a
    ld (down_edge),a
    xor a
    ld (jump_edge),a
    xor a
    ld (spark_tick),a
    ld a,255
    ld (spark_x),a
    ld a,50
    ld (spark_wait),a
    ld a,255
    ld (spark_dir),a
    ld a,27
    ld (flame_x),a
    ld a,0
    ld (ufo_x),a
    xor a
    ld (ufo_active),a
    xor a
    ld (shot_active),a
    xor a
    ld (alien_tick),a
    xor a
    ld (defensive),a
    xor a
    ld (boss_stun),a
    xor a
    ld (peon_stun),a
    xor a
    ld (peon_cd),a
    ld a,(level)
    ld l,a
    ld h,0
    ld de,peon_start
    add hl,de
    ld a,(hl)
    ld (peon_x),a
    ld a,255
    ld (peon_dir),a
    xor a
    ld (def_cd),a
    xor a
    ld (auto_changed),a
    xor a
    ld (state),a
    call load_level
    xor a
    ld (carry),a
    xor a
    ld (latch),a
    xor a
    ld (jump),a
    xor a
    ld (fall),a
    xor a
    ld (jump_shift),a
    xor a
    ld (jump_tick),a
    xor a
    ld (grace),a
    xor a
    ld (subtime),a
    xor a
    ld (motion),a
    xor a
    ld (pending),a
    xor a
    ld (curing),a
    xor a
    ld (drop),a
    xor a
    ld (up_latch),a
    xor a
    ld (score),a
    xor a
    ld (score_hi),a
    xor a
    ld (impact),a
    xor a
    ld (hazard_tick),a
    xor a
    ld (boss_cd),a
    xor a
    ld (brick_phase),a
    xor a
    ld (audio_left),a
    ld a,27
    ld (boss_x),a
    ld a,255
    ld (boss_dir),a
    ld a,18
    ld (brick_x),a
    ld a,6
    ld (brick_y),a
    ld a,(level)
    ld l,a
    ld h,0
    ld de,time_table
    add hl,de
    ld a,(hl)
    ld (time),a
    ld a,3
    ld (lives),a
    ld a,(start_x)
    ld (px),a
    ld a,22
    ld (py),a
    ld a,40
    ld (cx),a
    ld a,2
    ld (dir),a
    call collect_init
    call invalidate
    call compose
    call present
    call hud_colors
    ld a,(23672)
    ld (last_frames),a
    ret 
invalidate:
    ld hl,old_map
    ld (hl),255
    ld de,old_map
    inc de
    ld bc,767
    ldir
    ret 
keys:
    xor a
    ld (dx),a
    xor a
    ld (dy),a
    xor a
    ld (fire),a
    xor a
    ld (escape),a
    ld bc,64510
    in a,(c)
    bit 0,a
    jp nz,kq
    ld a,255
    ld (dy),a
kq:
    ld bc,65022
    in a,(c)
    bit 0,a
    jp nz,ka
    ld a,1
    ld (dy),a
ka:
    ld bc,57342
    in a,(c)
    bit 1,a
    jp nz,ko
    ld a,255
    ld (dx),a
ko:
    ld bc,57342
    in a,(c)
    bit 0,a
    jp nz,kp
    ld a,1
    ld (dx),a
kp:
    ld bc,32766
    in a,(c)
    bit 0,a
    jp nz,ks
    ld a,1
    ld (fire),a
ks:
    ld bc,65278
    in a,(c)
    bit 2,a
    jp nz,kx
    ld a,1
    ld (escape),a
kx:
    ld bc,31
    in a,(c)
    ld c,a
    and 224
    ret nz
    ld a,c
    bit 4,a
    jp z,joy_no_fire
    ld a,1
    ld (joymode),a
    ld a,1
    ld (fire),a
joy_no_fire:
    ld a,(joymode)
    or a
    ret z
    ld a,c
    bit 0,a
    jp z,joy_r
    ld a,1
    ld (dx),a
joy_r:
    ld a,c
    bit 1,a
    jp z,joy_l
    ld a,255
    ld (dx),a
joy_l:
    ld a,c
    bit 2,a
    jp z,joy_d
    ld a,1
    ld (dy),a
joy_d:
    ld a,c
    bit 3,a
    ret z
    ld a,255
    ld (dy),a
    ret 
release_fire:
    halt
    call keys
    ld a,(fire)
    or a
    jp nz,release_fire
    ret 
sync:
    ld hl,23672
sync_wait:
    ld a,(last_frames)
    ld b,a
    ld a,(hl)
    sub b
    cp 2
    jp nc,sync_done
    halt
    jp sync_wait
sync_done:
    ld (elapsed),a
    ld a,(hl)
    ld (last_frames),a
    ret 
clock:
    ld a,(god)
    or a
    jp z,clock_normal
    ld a,200
    ld (time),a
clock_normal:
    ld a,(state)
    cp 240
    ret nc
    ld a,(elapsed)
    ld b,a
    ld a,(subtime)
    add a,b
clock_second:
    cp 50
    jp c,clock_store
    sub 50
    push af
    ld a,(time)
    or a
    jp z,clock_expired
    ld a,(time)
    dec a
    ld (time),a
    jp nz,clock_nonzero
clock_expired:
    ld a,45
    ld (time),a
    call lose_life
clock_nonzero:
    pop af
    jp clock_second
clock_store:
    ld (subtime),a
    ld a,(grace)
    or a
    ret z
    ld b,a
    ld a,(elapsed)
    ld c,a
    ld a,b
    sub c
    jp nc,grace_ok
    xor a
grace_ok:
    ld (grace),a
    ret 
lose_life:
    ld a,(state)
    cp 240
    ret nc
    ld a,(god)
    or a
    ret nz
    ld a,(lives)
    or a
    ret z
    dec a
    ld (lives),a
    call death_fx
    ld a,(lives)
    or a
    jp z,lost_final
god_respawn:
    ld a,255
    ld (spark_x),a
    ld a,50
    ld (spark_wait),a
    ld a,100
    ld (grace),a
    xor a
    ld (impact),a
    xor a
    ld (brick_phase),a
    xor a
    ld (hazard_tick),a
    xor a
    ld (carry),a
    xor a
    ld (pending),a
    xor a
    ld (defensive),a
    xor a
    ld (curing),a
    xor a
    ld (drop),a
    xor a
    ld (jump),a
    xor a
    ld (fall),a
    xor a
    ld (jump_shift),a
    xor a
    ld (jump_tick),a
    ld a,(start_x)
    ld (px),a
    ld a,22
    ld (py),a
    ret 
lost_final:
    ld a,242
    ld (state),a
    ret 
crane:
    ld a,(curing)
    or a
    jp z,crane_not_curing
    ld a,(curing)
    dec a
    ld (curing),a
    ret 
crane_not_curing:
    ld a,(pending)
    or a
    jp z,crane_travel
    ld a,(pending)
    dec a
    ld (pending),a
    call crane_contacts
    ld a,(pending)
    or a
    ret nz
    call resolve_drop
    ret 
crane_travel:
    ld a,(dir)
    ld b,a
    ld a,(cx)
    add a,b
    ld (cx),a
    cp 224
    jp nc,crane_left
    cp 41
    ret nc
    ld a,2
    ld (dir),a
    ret 
crane_left:
    ld a,254
    ld (dir),a
    ret 
compare_limit:
    ld b,a
    ld a,(stage_limit)
    ld c,a
    ld a,b
    cp c
    ret 
bg_cell:
    ld l,d
    ld h,0
    add hl,hl
    add hl,hl
    add hl,hl
    add hl,hl
    add hl,hl
    ld b,0
    ld c,e
    add hl,bc
    ld de,background
    add hl,de
    ld a,(hl)
    ret 
support:
    ld a,(py)
    cp 23
    jp nc,support_no
    ld d,a
    ld a,(px)
    ld e,a
    call bg_cell
    cp 137
    jp z,support_yes
    cp 101
    jp z,support_yes
    cp 139
    jp z,support_yes
    call on_lift
    ret 
support_yes:
    ld a,1
    ret 
support_no:
    xor a
    ret 
ladder_up_check:
    ld a,(py)
    cp 6
    jp c,support_no
    sub 1
    ld d,a
    ld a,(px)
    ld e,a
    call bg_cell
    cp 139
    jp z,support_yes
    jp support_no
ladder_down_check:
    ld a,(py)
    cp 22
    jp nc,support_no
    ld d,a
    ld a,(px)
    ld e,a
    call bg_cell
    cp 139
    jp z,support_yes
    jp support_no
stock_x:
    call metadata
    ld a,(sx)
    ret 
load_level:
    ld a,(level)
    ld l,a
    ld h,0
    add hl,hl
    ld de,level_info
    add hl,de
    ld e,(hl)
    inc hl
    ld d,(hl)
    ex de,hl
    ld a,(hl)
    inc hl
    ld (stage_limit),a
    ld a,(hl)
    inc hl
    ld (exit_x),a
    ld a,(hl)
    inc hl
    ld (exit_y),a
    ld a,(hl)
    inc hl
    ld (start_x),a
    ld a,(hl)
    inc hl
    ld (lift_x),a
    ld a,(hl)
    inc hl
    ld (lift_top),a
    ld a,(hl)
    ld (lift_bottom),a
    ld (lift_y),a
    ld a,255
    ld (lift_dir),a
    ld a,24
    ld (lift_wait),a
    xor a
    ld (lift_tick),a
    ret 
on_lift:
    ld a,(lift_x)
    or a
    jp z,support_no
    ld b,a
    ld a,(px)
    sub b
    add a,1
    cp 3
    jp nc,support_no
    ld a,(lift_y)
    ld b,a
    ld a,(py)
    cp b
    jp z,support_yes
    jp support_no
lift_update:
    ld a,(lift_x)
    or a
    ret z
    ld a,(lift_wait)
    or a
    jp z,lift_move_tick
    ld a,(lift_wait)
    dec a
    ld (lift_wait),a
    ret 
lift_move_tick:
    ld a,(lift_tick)
    inc a
    ld (lift_tick),a
    cp 6
    ret c
    xor a
    ld (lift_tick),a
    xor a
    ld (lift_rider),a
    ld a,(jump)
    or a
    jp nz,lift_step
    call on_lift
    or a
    jp z,lift_step
    ld a,1
    ld (lift_rider),a
lift_step:
    ld a,(lift_dir)
    ld b,a
    ld a,(lift_y)
    add a,b
    ld (lift_y),a
    ld b,a
    ld a,(lift_top)
    cp b
    jp z,lift_at_top
    ld a,(lift_y)
    ld b,a
    ld a,(lift_bottom)
    cp b
    jp z,lift_at_bottom
    ld a,(lift_y)
    cp 19
    jp z,lift_pause
    cp 16
    jp z,lift_pause
    cp 13
    jp z,lift_pause
    cp 10
    jp z,lift_pause
    jp lift_carry
lift_pause:
    ld a,24
    ld (lift_wait),a
    jp lift_carry
lift_at_top:
    ld a,1
    ld (lift_dir),a
    ld a,30
    ld (lift_wait),a
    jp lift_carry
lift_at_bottom:
    ld a,255
    ld (lift_dir),a
    ld a,30
    ld (lift_wait),a
lift_carry:
    ld a,(lift_rider)
    or a
    ret z
    ld a,(lift_y)
    ld (py),a
    ld a,(lift_y)
    ld (fall_origin),a
    xor a
    ld (fall),a
    ret 
input_edges:
    xor a
    ld (down_edge),a
    xor a
    ld (jump_edge),a
    ld a,(fire)
    or a
    jp z,jump_release
    ld a,(up_latch)
    or a
    jp nz,jump_edge_done
    ld a,1
    ld (up_latch),a
    ld a,1
    ld (jump_edge),a
    jp jump_edge_done
jump_release:
    xor a
    ld (up_latch),a
jump_edge_done:
    ld a,(dy)
    cp 1
    jp nz,down_release
    ld a,(down_latch)
    or a
    ret nz
    ld a,1
    ld (down_latch),a
    call ladder_down_check
    or a
    ret nz
down_allowed:
    ld a,(jump)
    or a
    ret nz
    call support
    or a
    ret z
    ld a,1
    ld (down_edge),a
    ret 
down_release:
    xor a
    ld (down_latch),a
    ret 
move_player:
    ld a,(dx)
    or a
    jp z,facing_keep
    ld (facing),a
facing_keep:
    ld a,(jump)
    or a
    jp nz,jump_input_done
    ld a,(fall)
    or a
    jp nz,jump_input_done
    ld a,(py)
    ld (fall_origin),a
    ld a,(jump_edge)
    or a
    jp z,jump_input_done
    call support
    or a
    jp z,jump_input_done
    ld a,(py)
    ld (jump_origin),a
    ld a,1
    ld (jump),a
    xor a
    ld (jump_tick),a
jump_input_done:
    ld a,(motion)
    inc a
    ld (motion),a
    ld a,(motion)
    cp 3
    jp c,move_vertical
    xor a
    ld (motion),a
    ld a,(dy)
    or a
    jp z,horizontal
    ld a,(jump)
    or a
    jp nz,horizontal
    ld a,(dy)
    cp 255
    jp nz,ladder_down
    call ladder_up_check
    or a
    jp z,horizontal
    ld a,(py)
    dec a
    ld (py),a
    xor a
    ld (fall),a
    ret 
ladder_down:
    call ladder_down_check
    or a
    jp z,horizontal
    ld a,(py)
    inc a
    ld (py),a
    xor a
    ld (fall),a
    ret 
horizontal:
    ld a,(dx)
    ld b,a
    ld a,(px)
    add a,b
    cp 2
    jp c,horizontal_done
    cp 30
    jp nc,horizontal_done
    ld (px),a
horizontal_done:
move_vertical:
    ld a,(jump)
    or a
    jp z,gravity
    ld a,(jump_tick)
    ld l,a
    ld h,0
    ld de,jump_arc
    add hl,de
    ld a,(hl)
    ld (jump_height),a
    and 7
    ld (jump_shift),a
    ld a,(jump_height)
    rrca
    rrca
    rrca
    and 31
    ld b,a
    ld a,(jump_origin)
    sub b
    ld (py),a
    ld a,(jump_tick)
    inc a
    ld (jump_tick),a
    cp 17
    ret c
    xor a
    ld (jump),a
    xor a
    ld (jump_tick),a
    xor a
    ld (jump_shift),a
    jp gravity_support
gravity:
    ld a,(motion)
    or a
    ret nz
gravity_support:
    call support
    or a
    jp z,gravity_fall
    ld a,(fall)
    or a
    jp z,gravity_land
    ld a,(fall_origin)
    ld b,a
    ld a,(py)
    sub b
    cp 6
    jp nc,fall_death
gravity_land:
    xor a
    ld (fall),a
    ret 
gravity_fall:
    ld a,(py)
    inc a
    ld (py),a
    ld a,(fall)
    inc a
    ld (fall),a
    ld a,(py)
    cp 23
    ret c
fall_death:
    ld a,(grace)
    or a
    jp z,fall_hurt
    ld a,(start_x)
    ld (px),a
    ld a,22
    ld (py),a
    xor a
    ld (fall),a
    xor a
    ld (jump),a
    xor a
    ld (jump_shift),a
    ret 
fall_hurt:
    ld a,(god)
    or a
    jp nz,god_respawn
    call lose_life
    ret 
metadata:
    ld a,(state)
    call compare_limit
    jp c,metadata_active
    ld a,(stage_limit)
    sub 1
metadata_active:
    ld b,0
metadata_div:
    cp 3
    jp c,metadata_remainder
    sub 3
    inc b
    jp metadata_div
metadata_remainder:
    ld (kind),a
    ld a,b
    add a,a
    add a,a
    ld e,a
    ld d,0
    push de
    ld a,(level)
    ld l,a
    ld h,0
    add hl,hl
    ld de,module_ptrs
    add hl,de
    ld e,(hl)
    inc hl
    ld d,(hl)
    ex de,hl
    pop de
    add hl,de
    ld a,(hl)
    inc hl
    ld (tx),a
    ld a,(hl)
    inc hl
    ld (ty),a
    ld a,(hl)
    inc hl
    ld (sx),a
    ld a,(hl)
    ld (sy),a
    ret 
action:
    xor a
    ld (auto_changed),a
    ld a,(down_edge)
    ld (fire_edge),a
action_stage:
    ld a,(jump)
    or a
    ret nz
    ld a,(fall)
    or a
    ret nz
    ld a,(state)
    call compare_limit
    ret nc
    call metadata
    ld a,(kind)
    or a
    jp nz,action_crane_height
    ld a,(carry)
    or a
    jp nz,install
    ld a,(py)
    ld b,a
    ld a,(sy)
    cp b
    ret nz
    ld a,(sx)
    ld b,a
    ld a,(px)
    sub b
    add a,1
    cp 3
    ret nc
    ld a,1
    ld (carry),a
    ld a,1
    ld (auto_changed),a
    call pickup_sfx
    ret 
install:
    ld a,(py)
    ld b,a
    ld a,(ty)
    cp b
    ret nz
    call near_target
    or a
    ret z
    xor a
    ld (carry),a
    ld a,1
    ld (auto_changed),a
    call mark_impact
    ld a,(state)
    inc a
    ld (state),a
    ld hl,(score)
    ld de,100
    add hl,de
    ld (score),hl
    call crunch
    ret 
action_crane_height:
    ld a,(py)
    ld b,a
    ld a,(ty)
    cp b
    ret nz
action_crane:
    ld a,(fire_edge)
    or a
    ret z
    ld a,(pending)
    or a
    ret nz
    ld a,(curing)
    or a
    ret nz
    call near_target
    or a
    ret z
    xor a
    ld (defensive),a
    ld a,10
    ld (pending),a
    ld a,(cx)
    ld (drop),a
    call motor_sfx
    ret 
defense:
    ld a,(fire_edge)
    or a
    ret z
    ld a,(auto_changed)
    or a
    ret nz
    ld a,(pending)
    or a
    ret nz
    ld a,(curing)
    or a
    ret nz
    ld a,(def_cd)
    or a
    ret nz
    ld a,(state)
    cp 3
    ret c
    call compare_limit
    ret nc
    ld a,1
    ld (defensive),a
    ld a,(py)
    ld (defense_y),a
    ld a,10
    ld (pending),a
    ld a,(cx)
    ld (drop),a
    call motor_sfx
    ret 
stun_boss:
    ld a,(state)
    cp 3
    ret c
    call compare_limit
    ret nc
    ld a,(boss_stun)
    or a
    ret nz
    ld a,(drop)
    rrca
    rrca
    rrca
    and 31
    ld b,a
    ld a,(boss_x)
    sub b
    add a,0
    cp 2
    jp c,boss_hit_x
    cp 255
    ret nz
boss_hit_x:
    ld a,250
    ld (boss_stun),a
    ld a,(boss_x)
    ld (impact_x),a
    ld a,19
    ld (impact_y),a
    ld a,8
    ld (impact),a
    ld hl,(score)
    ld de,100
    add hl,de
    ld (score),hl
    call clonk
    ret 
crane_contacts:
    ld a,(pending)
    add a,a
    ld b,a
    ld a,27
    sub b
    ld b,a
    ld a,(defensive)
    or a
    jp z,contact_build_height
    ld a,(defense_y)
    jp contact_height
contact_build_height:
    push bc
    call metadata
    pop bc
    ld a,(ty)
contact_height:
    sub 1
    cp b
    jp c,contact_cap
    ld a,b
contact_cap:
    ld (contact_row),a
    cp 17
    jp c,contact_boss
    cp 19
    jp nc,contact_boss
    call stun_peon
contact_boss:
    ld a,(contact_row)
    cp 20
    ret c
    cp 22
    ret nc
    call stun_boss
    ret 
near_target:
    ld a,(tx)
    ld b,a
    ld a,(px)
    sub b
    cp 2
    jp c,near_yes
    cp 255
    jp z,near_yes
    xor a
    ret 
near_yes:
    ld a,1
    ret 
resolve_drop:
    ld a,(defensive)
    or a
    jp z,resolve_build
    xor a
    ld (defensive),a
    ld a,100
    ld (def_cd),a
    ret 
resolve_build:
    call metadata
    ld a,(tx)
    add a,a
    add a,a
    add a,a
    ld b,a
    ld a,(drop)
    sub b
    jp nc,drop_abs
    ld b,a
    xor a
    sub b
drop_abs:
    cp 9
    jp nc,drop_bad
    cp 3
    jp nc,drop_valid
    ld hl,(score)
    ld de,150
    add hl,de
    ld (score),hl
drop_valid:
    ld a,(kind)
    cp 1
    jp nz,drop_slab
    ld hl,(score)
    ld de,200
    add hl,de
    ld (score),hl
    ld a,12
    ld (curing),a
    jp drop_advance
drop_slab:
    ld hl,(score)
    ld de,300
    add hl,de
    ld (score),hl
    ld hl,(score)
    ld de,100
    add hl,de
    ld (score),hl
drop_advance:
    call mark_impact
    ld a,(state)
    inc a
    ld (state),a
    ld a,(kind)
    cp 1
    jp nz,drop_sound_crunch
    call plof
    ret 
drop_sound_crunch:
    call crunch
    ret 
drop_bad:
    cp 13
    jp nc,drop_far
    ld a,(time)
    cp 4
    jp c,pen_min_3
    sub 3
    jp pen_save_3
pen_min_3:
    ld a,1
pen_save_3:
    ld (time),a
    call miss_sfx
    ret 
drop_far:
    ld a,(time)
    cp 6
    jp c,pen_min_5
    sub 5
    jp pen_save_5
pen_min_5:
    ld a,1
pen_save_5:
    ld (time),a
    call miss_sfx
    ret 
peon_active:
    ld a,(level)
    cp 2
    jp c,peon_inactive
    ld a,(state)
    cp 3
    jp c,peon_inactive
    call hazard_limit
    jp nc,peon_inactive
    ld a,(peon_x)
    ld e,a
    ld d,19
    call bg_cell
    cp 137
    jp z,support_yes
    cp 101
    jp z,support_yes
    cp 139
    jp z,support_yes
peon_inactive:
    xor a
    ret 
stun_peon:
    call peon_active
    or a
    ret z
    ld a,(peon_stun)
    or a
    ret nz
    ld a,(drop)
    rrca
    rrca
    rrca
    and 31
    ld b,a
    ld a,(peon_x)
    sub b
    cp 2
    jp c,peon_hit_x
    cp 255
    ret nz
peon_hit_x:
    ld a,250
    ld (peon_stun),a
    ld a,(peon_x)
    ld (impact_x),a
    ld a,16
    ld (impact_y),a
    ld a,8
    ld (impact),a
    ld hl,(score)
    ld de,100
    add hl,de
    ld (score),hl
    call clonk
    ret 
peon_update:
    call peon_active
    or a
    ret z
    ld a,(peon_stun)
    or a
    jp z,peon_awake
    ld b,a
    ld a,(elapsed)
    ld c,a
    ld a,b
    sub c
    jp nc,peon_stun_save
    xor a
peon_stun_save:
    ld (peon_stun),a
    ret 
peon_awake:
    ld a,(peon_cd)
    or a
    jp z,peon_move
    ld a,(peon_cd)
    dec a
    ld (peon_cd),a
peon_move:
    ld a,(level)
    cp 14
    jp c,peon_slow
    ld a,(hazard_tick)
    and 3
    jp nz,peon_contact
    jp peon_step
peon_slow:
    ld a,(hazard_tick)
    and 7
    jp nz,peon_contact
peon_step:
    ld a,(peon_dir)
    ld b,a
    ld a,(peon_x)
    add a,b
    ld (peon_next),a
    ld a,(peon_next)
    ld e,a
    ld d,19
    call bg_cell
    cp 137
    jp z,peon_step_ok
    cp 101
    jp z,peon_step_ok
    cp 139
    jp nz,peon_reverse
peon_step_ok:
    ld a,(peon_next)
    ld (peon_x),a
    jp peon_contact
peon_reverse:
    ld a,(peon_dir)
    ld b,a
    xor a
    sub b
    ld (peon_dir),a
peon_contact:
    ld a,(peon_cd)
    or a
    ret nz
    ld a,(grace)
    or a
    ret nz
    ld a,(py)
    cp 19
    ret nz
    ld a,(peon_x)
    ld b,a
    ld a,(px)
    cp b
    ret nz
    ld a,(collect_mode)
    or a
    jp nz,lose_life
    ld a,25
    ld (peon_cd),a
    ld a,(peon_dir)
    ld b,a
    ld a,(px)
    add a,b
    add a,b
    cp 2
    ret c
    cp 30
    ret nc
    ld (px),a
    call miss_sfx
    ret 
spark_active:
    ld a,(level)
    cp 3
    jp c,spark_inactive
    ld a,(state)
    cp 3
    jp c,spark_inactive
    call hazard_limit
    jp nc,spark_inactive
    ld a,1
    ret 
spark_inactive:
    xor a
    ret 
spark_update:
    call spark_active
    or a
    ret z
    ld a,(spark_tick)
    inc a
    ld (spark_tick),a
    ld a,(spark_x)
    cp 32
    jp c,spark_in_flight
    ld a,(spark_wait)
    or a
    jp z,spark_spawn
    ld a,(spark_wait)
    dec a
    ld (spark_wait),a
    ret 
spark_spawn:
    ld a,(px)
    cp 16
    jp nc,spark_spawn_left
    ld a,31
    ld (spark_x),a
    ld a,255
    ld (spark_dir),a
    ret 
spark_spawn_left:
    xor a
    ld (spark_x),a
    ld a,1
    ld (spark_dir),a
    ret 
spark_in_flight:
    ld a,(spark_tick)
    and 3
    jp nz,spark_contact
    ld a,(spark_dir)
    ld b,a
    ld a,(spark_x)
    add a,b
    ld (spark_x),a
    cp 32
    jp c,spark_contact
    ld a,255
    ld (spark_x),a
    ld a,40
    ld (spark_wait),a
    ret 
spark_contact:
    ld a,(grace)
    or a
    ret nz
    ld a,(py)
    cp 22
    ret nz
    ld a,(spark_x)
    ld b,a
    ld a,(px)
    sub b
    add a,1
    cp 3
    ret nc
    call lose_life
    ret 
flame_active:
    ld a,(level)
    cp 10
    jp c,flame_inactive
    ld a,(state)
    cp 3
    jp c,flame_inactive
    call hazard_limit
    jp nc,flame_inactive
    ld a,1
    ret 
flame_inactive:
    xor a
    ret 
flame_update:
    call flame_active
    or a
    ret z
    ld a,(spark_tick)
    and 15
    jp nz,flame_contact
    ld a,(px)
    ld b,a
    ld a,(flame_x)
    cp b
    jp z,flame_contact
    jp c,flame_right
    ld a,(flame_x)
    dec a
    ld (flame_x),a
    jp flame_contact
flame_right:
    ld a,(flame_x)
    inc a
    ld (flame_x),a
flame_contact:
    ld a,(grace)
    or a
    ret nz
    ld a,(py)
    cp 22
    ret nz
    ld a,(flame_x)
    ld b,a
    ld a,(px)
    sub b
    cp 2
    ret nc
    call lose_life
    ret 
ufo_update:
    ld a,(level)
    cp 20
    ret c
    ld a,(state)
    cp 3
    ret c
    call hazard_limit
    ret nc
    ld a,(alien_tick)
    inc a
    ld (alien_tick),a
    ld a,(ufo_active)
    or a
    jp nz,ufo_move
    ld a,(alien_tick)
    and 127
    jp nz,shot_update
    ld a,1
    ld (ufo_active),a
    ld a,2
    ld (ufo_x),a
    xor a
    ld (ufo_fired),a
    call motor_sfx
    jp shot_update
ufo_move:
    ld a,(alien_tick)
    and 3
    jp nz,ufo_fire
    ld a,(ufo_x)
    inc a
    ld (ufo_x),a
    cp 30
    jp c,ufo_fire
    xor a
    ld (ufo_active),a
    jp shot_update
ufo_fire:
    ld a,(ufo_fired)
    or a
    jp nz,shot_update
    ld a,(shot_active)
    or a
    jp nz,shot_update
    ld a,(ufo_x)
    ld b,a
    ld a,(px)
    cp b
    jp nz,shot_update
    ld a,1
    ld (ufo_fired),a
    ld a,1
    ld (shot_active),a
    ld a,(ufo_x)
    ld (shot_x),a
    ld a,5
    ld (shot_y),a
    call miss_sfx
shot_update:
    ld a,(shot_active)
    or a
    ret z
    ld a,(alien_tick)
    and 1
    jp nz,shot_contact
    ld a,(shot_y)
    inc a
    ld (shot_y),a
    cp 23
    jp nc,shot_end
shot_contact:
    ld a,(grace)
    or a
    ret nz
    ld a,(shot_x)
    ld b,a
    ld a,(px)
    sub b
    cp 2
    ret nc
    ld a,(shot_y)
    ld b,a
    ld a,(py)
    sub b
    sub 1
    cp 2
    ret nc
    xor a
    ld (shot_active),a
    call lose_life
    ret 
shot_end:
    xor a
    ld (shot_active),a
    ret 
check_exit:
    ld a,(collect_mode)
    or a
    jp z,exit_normal
    ld a,(collect_left)
    or a
    ret nz
exit_normal:
    ld a,(jump)
    or a
    ret nz
    ld a,(fall)
    or a
    ret nz
    ld a,(state)
    call compare_limit
    ret nz
    ld a,(py)
    ld b,a
    ld a,(exit_y)
    cp b
    ret nz
    ld a,(exit_x)
    ld b,a
    ld a,(px)
    sub b
    add a,1
    cp 3
    ret nc
    ld hl,(score)
    ld de,1000
    add hl,de
    ld (score),hl
    ld a,(time)
    ld b,a
bonus_loop:
    ld a,b
    or a
    jp z,bonus_done
    push bc
    ld hl,(score)
    ld de,10
    add hl,de
    ld (score),hl
    pop bc
    dec b
    jp bonus_loop
bonus_done:
    ld a,241
    ld (state),a
    ret 
mark_impact:
    ld a,(tx)
    ld (impact_x),a
    ld a,(ty)
    sub 3
    ld (impact_y),a
    ld a,8
    ld (impact),a
    ret 
hazards:
    ld a,(def_cd)
    or a
    jp z,def_cd_done
    ld b,a
    ld a,(elapsed)
    ld c,a
    ld a,b
    sub c
    jp nc,def_cd_store
    xor a
def_cd_store:
    ld (def_cd),a
def_cd_done:
    ld a,(impact)
    or a
    jp z,hazard_no_impact
    ld a,(impact)
    dec a
    ld (impact),a
hazard_no_impact:
    ld a,(state)
    cp 3
    ret c
    call hazard_limit
    ret nc
    ld a,(boss_stun)
    or a
    jp z,boss_awake
    ld b,a
    ld a,(elapsed)
    ld c,a
    ld a,b
    sub c
    jp nc,boss_stun_store
    xor a
boss_stun_store:
    ld (boss_stun),a
    ld a,(hazard_tick)
    inc a
    ld (hazard_tick),a
    jp brick_update
boss_awake:
    ld a,(boss_cd)
    or a
    jp z,boss_no_cd
    ld a,(boss_cd)
    dec a
    ld (boss_cd),a
boss_no_cd:
    ld a,(hazard_tick)
    inc a
    ld (hazard_tick),a
    ld a,(level)
    cp 19
    jp c,boss_slow
    ld a,(hazard_tick)
    and 3
    jp nz,boss_collision
    jp boss_step
boss_slow:
    ld a,(hazard_tick)
    and 7
    jp nz,boss_collision
boss_step:
    ld a,(boss_dir)
    ld b,a
    ld a,(boss_x)
    add a,b
    ld (boss_x),a
    cp 8
    jp z,boss_right
    cp 28
    jp nz,boss_collision
    ld a,255
    ld (boss_dir),a
    jp boss_collision
boss_right:
    ld a,1
    ld (boss_dir),a
boss_collision:
    ld a,(boss_cd)
    or a
    jp nz,brick_update
    ld a,(grace)
    or a
    jp nz,brick_update
    ld a,(py)
    cp 22
    jp nz,brick_update
    ld a,(boss_x)
    ld b,a
    ld a,(px)
    cp b
    jp nz,brick_update
    ld a,(collect_mode)
    or a
    jp nz,lose_life
    ld a,100
    ld (boss_cd),a
    ld a,(time)
    cp 5
    jp c,boss_min
    sub 4
    jp boss_time
boss_min:
    ld a,1
boss_time:
    ld (time),a
    call miss_sfx
brick_update:
    ld a,(state)
    cp 6
    ret c
    ld a,(brick_phase)
    or a
    jp z,brick_wait
    cp 1
    jp nz,brick_fall
    ld a,(hazard_tick)
    and 31
    ret nz
    ld a,2
    ld (brick_phase),a
    ld a,6
    ld (brick_y),a
    ret 
brick_wait:
    ld a,(hazard_tick)
    and 63
    ret nz
    ld a,1
    ld (brick_phase),a
    ld a,(brick_x)
    cp 18
    jp nz,brick_lane_a
    ld a,24
    ld (brick_x),a
    ret 
brick_lane_a:
    ld a,18
    ld (brick_x),a
    ret 
brick_fall:
    ld a,(hazard_tick)
    and 1
    jp nz,brick_collision
    ld a,(brick_y)
    inc a
    ld (brick_y),a
    ld a,(brick_y)
    cp 19
    jp nc,brick_done
brick_collision:
    ld a,(grace)
    or a
    ret nz
    ld a,(brick_x)
    ld b,a
    ld a,(px)
    cp b
    ret nz
    ld a,(py)
    sub 1
    ld b,a
    ld a,(brick_y)
    cp b
    jp z,brick_hit
    ld a,(py)
    sub 2
    ld b,a
    ld a,(brick_y)
    cp b
    ret nz
brick_hit:
    xor a
    ld (brick_phase),a
    call lose_life
    ret 
brick_done:
    xor a
    ld (brick_phase),a
    ret 
put_cell:
    push af
    ld a,d
    cp 24
    jp nc,put_invalid
    ld a,e
    cp 32
    jp nc,put_invalid
    ld l,d
    ld h,0
    add hl,hl
    add hl,hl
    add hl,hl
    add hl,hl
    add hl,hl
    ld b,0
    ld c,e
    add hl,bc
    ld de,new_map
    add hl,de
    pop af
    ld (hl),a
    ret 
put_invalid:
    pop af
    ret 
compose:
    ld a,(state)
    cp 240
    jp c,compose_play
    sub 240
    ld l,a
    ld h,0
    add hl,hl
    ld de,map_ptrs
    add hl,de
    ld e,(hl)
    inc hl
    ld d,(hl)
    ex de,hl
    ld de,new_map
unpack_map_next:
    ld a,(hl)
    or a
    ret z
    ld b,a
    inc hl
    ld a,(hl)
    inc hl
unpack_map_run:
    ld (de),a
    inc de
    dec b
    jp nz,unpack_map_run
    jp unpack_map_next
compose_play:
    call refresh_bg
    jp copy_bg
refresh_bg:
    ld a,(state)
    cp 240
    ret nc
    ld a,(level)
    ld b,a
    ld a,(cached_level)
    cp b
    jp nz,rebuild_bg
    ld a,(state)
    ld b,a
    ld a,(cached_state)
    cp b
    ret z
rebuild_bg:
    ld a,(level)
    ld (cached_level),a
    ld a,(state)
    ld (cached_state),a
    ld hl,base_map
    ld de,background
    ld bc,768
    ldir
    xor a
    ld (patch_stage),a
patch_next:
    ld a,(level)
    ld l,a
    ld h,0
    add hl,hl
    ld de,level_patch_ptrs
    add hl,de
    ld e,(hl)
    inc hl
    ld d,(hl)
    ex de,hl
    push hl
    ld a,(patch_stage)
    ld l,a
    ld h,0
    add hl,hl
    pop de
    add hl,de
    ld e,(hl)
    inc hl
    ld d,(hl)
    ex de,hl
patch_cell:
    ld a,(hl)
    cp 255
    jp z,patch_done
    ld b,a
    and 3
    ld d,a
    inc hl
    ld e,(hl)
    inc hl
    ld a,(hl)
    inc hl
    push hl
    push af
    ld l,e
    ld h,d
    ld de,background
    add hl,de
    pop af
    ld (hl),a
    ld a,b
    and 128
    jp nz,patch_single
    pop de
    push de
    ld a,(de)
    ld b,a
    inc de
    push de
    ld a,(hl)
patch_run:
    inc hl
    ld (hl),a
    dec b
    jp nz,patch_run
    pop hl
    pop de
    jp patch_cell
patch_single:
    pop hl
    jp patch_cell
patch_done:
    ld a,(patch_stage)
    ld b,a
    ld a,(state)
    cp b
    ret z
    ld a,(patch_stage)
    inc a
    ld (patch_stage),a
    jp patch_next
copy_bg:
    ld hl,background
    ld de,new_map
    ld bc,768
    ldir
    ld d,2
    ld e,25
    ld a,70
    call put_cell
    ld d,2
    ld e,26
    ld a,65
    call put_cell
    ld d,2
    ld e,27
    ld a,83
    call put_cell
    ld d,2
    ld e,28
    ld a,69
    call put_cell
    ld a,(level)
    add a,1
    ld b,48
phase_tens:
    cp 10
    jp c,phase_digits
    sub 10
    inc b
    jp phase_tens
phase_digits:
    ld (phase_units),a
    ld a,b
    ld d,2
    ld e,29
    call put_cell
    ld a,(phase_units)
    add a,48
    ld d,2
    ld e,30
    call put_cell
    ld a,(lift_x)
    or a
    jp z,lift_draw_done
    ld a,(lift_x)
    add a,-1
    ld e,a
    ld a,(lift_y)
    ld d,a
    ld a,133
    call put_cell
    ld a,(lift_x)
    add a,0
    ld e,a
    ld a,(lift_y)
    ld d,a
    ld a,133
    call put_cell
    ld a,(lift_x)
    add a,1
    ld e,a
    ld a,(lift_y)
    ld d,a
    ld a,133
    call put_cell
lift_draw_done:
    ld a,(collect_mode)
    or a
    jp z,draw_build_markers
    call collect_draw
    ld a,(collect_left)
    or a
    jp nz,collect_no_exit
    ld a,(exit_x)
    ld e,a
    ld a,(exit_y)
    sub 1
    ld d,a
    ld a,146
    call put_cell
collect_no_exit:
    jp draw_hazard_actors
draw_build_markers:
    ld a,(state)
    call compare_limit
    jp z,draw_exit_marker
    call metadata
    ld a,(sx)
    ld e,a
    ld a,(sy)
    sub 1
    ld d,a
    ld a,145
    call put_cell
    ld a,(tx)
    ld e,a
    ld a,(ty)
    sub 1
    ld d,a
    ld a,144
    call put_cell
    jp marker_done
draw_exit_marker:
    ld a,(exit_x)
    ld e,a
    ld a,(exit_y)
    sub 1
    ld d,a
    ld a,146
    call put_cell
marker_done:
    ld a,(state)
    call compare_limit
    jp z,status_exit
    call metadata
    ld a,(pending)
    or a
    jp nz,status_drop
    ld a,(curing)
    or a
    jp nz,status_cure
    ld a,(kind)
    cp 0
    jp nz,status_crane
    ld a,(carry)
    or a
    jp nz,status_carry
    ld hl,msg_stock
    jp status_copy
status_carry:
    ld hl,msg_panel
    jp status_copy
status_crane:
    cp 1
    jp nz,status_slab
    ld hl,msg_concrete
    jp status_copy
status_slab:
    ld hl,msg_slab
    jp status_copy
status_exit:
    ld hl,msg_exit
    jp status_copy
status_drop:
    ld hl,msg_drop
    jp status_copy
status_cure:
    ld hl,msg_cure
status_copy:
    ld de,new_map
    ld de,new_map+736
    ld bc,32
    ldir
    ld a,(cx)
    rrca
    rrca
    rrca
    and 31
    ld (col),a
    ld a,(col)
    ld e,a
    ld d,3
    ld a,147
    call put_cell
    ld a,(pending)
    or a
    jp z,crane_idle_anim
    add a,a
    ld b,a
    ld a,27
    sub b
    ld b,a
    ld a,(defensive)
    or a
    jp z,crane_build_height
    ld a,(defense_y)
    jp crane_height_ready
crane_build_height:
    ld a,(ty)
crane_height_ready:
    sub 1
    cp b
    jp c,crane_cap
    ld a,b
crane_cap:
    ld (hook_row),a
    jp crane_hook_ready
crane_idle_anim:
    ld a,7
    ld (hook_row),a
crane_hook_ready:
    ld a,4
    ld (wire_row),a
crane_wire_loop:
    ld a,(wire_row)
    ld b,a
    ld a,(hook_row)
    cp b
    jp z,crane_wire_done
    ld a,(col)
    ld e,a
    ld d,b
    ld a,142
    call put_cell
    ld a,(wire_row)
    inc a
    ld (wire_row),a
    jp crane_wire_loop
crane_wire_done:
    ld a,(col)
    ld e,a
    ld a,(hook_row)
    ld d,a
    ld a,(pending)
    or a
    jp z,crane_draw_hook
    ld a,148
    call put_cell
    jp crane_draw_done
crane_draw_hook:
    ld a,143
    call put_cell
crane_draw_done:
draw_hazard_actors:
    ld a,(state)
    cp 3
    jp c,draw_impact
    call hazard_limit
    jp nc,draw_impact
    ld a,(boss_x)
    ld (actor_x),a
    ld a,22
    ld (actor_y),a
    ld a,(boss_stun)
    or a
    jp z,boss_walk
    jp boss_down
boss_walk:
    ld a,(hazard_tick)
    and 8
    jp nz,boss_walk2
    jp boss_walk1
boss_walk1:
    ld a,(boss_dir)
    cp 255
    jp nz,boss_walk1_right
    ld a,191
    jp boss_pose_draw
boss_walk1_right:
    ld a,187
    jp boss_pose_draw
boss_walk2:
    ld a,(boss_dir)
    cp 255
    jp nz,boss_walk2_right
    ld a,199
    jp boss_pose_draw
boss_walk2_right:
    ld a,195
    jp boss_pose_draw
boss_down:
    ld a,(boss_dir)
    cp 255
    jp nz,boss_down_right
    ld a,207
    jp boss_pose_draw
boss_down_right:
    ld a,203
    jp boss_pose_draw
boss_pose_draw:
    call draw_actor
    ld a,(boss_stun)
    or a
    jp z,boss_draw_done
    ld a,(boss_x)
    ld e,a
    ld d,19
    ld a,153
    call put_cell
boss_draw_done:
    call peon_active
    or a
    jp z,peon_draw_done
    ld a,(peon_x)
    ld (actor_x),a
    ld a,19
    ld (actor_y),a
    ld a,(peon_stun)
    or a
    jp z,peon_walk
    jp peon_down
peon_walk:
    ld a,(hazard_tick)
    and 8
    jp nz,peon_walk2
    jp peon_walk1
peon_walk1:
    ld a,(peon_dir)
    cp 255
    jp nz,peon_walk1_right
    ld a,215
    jp peon_pose_draw
peon_walk1_right:
    ld a,211
    jp peon_pose_draw
peon_walk2:
    ld a,(peon_dir)
    cp 255
    jp nz,peon_walk2_right
    ld a,223
    jp peon_pose_draw
peon_walk2_right:
    ld a,219
    jp peon_pose_draw
peon_down:
    ld a,(peon_dir)
    cp 255
    jp nz,peon_down_right
    ld a,231
    jp peon_pose_draw
peon_down_right:
    ld a,227
    jp peon_pose_draw
peon_pose_draw:
    call draw_actor
    ld a,(peon_stun)
    or a
    jp z,peon_draw_done
    ld a,(peon_x)
    ld e,a
    ld d,16
    ld a,153
    call put_cell
peon_draw_done:
    ld a,(brick_phase)
    or a
    jp z,draw_impact
    cp 1
    jp nz,draw_brick
    ld a,(brick_x)
    ld e,a
    ld d,5
    ld a,151
    call put_cell
    jp draw_impact
draw_brick:
    ld a,(brick_x)
    ld e,a
    ld a,(brick_y)
    ld d,a
    ld a,152
    call put_cell
draw_impact:
    ld a,(impact)
    or a
    jp z,draw_effect_done
    and 1
    jp z,impact_even
    ld a,153
    jp impact_tile
impact_even:
    ld a,154
impact_tile:
    ld (effect_tile),a
    ld a,(impact_x)
    ld e,a
    ld a,(impact_y)
    ld d,a
    ld a,(effect_tile)
    call put_cell
draw_effect_done:
    call spark_active
    or a
    jp z,draw_spark_done
    ld a,(spark_x)
    cp 32
    jp nc,draw_spark_done
    ld a,(spark_tick)
    and 2
    jp nz,spark_frame_b
    ld a,235
    jp spark_frame_ready
spark_frame_b:
    ld a,236
spark_frame_ready:
    ld (effect_tile),a
    ld a,(spark_x)
    ld e,a
    ld d,21
    ld a,(effect_tile)
    call put_cell
draw_spark_done:
    call flame_active
    or a
    jp z,draw_flame_done
    ld a,(spark_tick)
    and 4
    jp nz,flame_frame_b
    ld a,237
    jp flame_frame_ready
flame_frame_b:
    ld a,238
flame_frame_ready:
    ld (effect_tile),a
    ld a,(flame_x)
    ld e,a
    ld d,21
    ld a,(effect_tile)
    call put_cell
draw_flame_done:
    ld a,(ufo_active)
    or a
    jp z,draw_ufo_done
    ld a,(ufo_x)
    ld e,a
    ld d,4
    ld a,239
    call put_cell
draw_ufo_done:
    ld a,(shot_active)
    or a
    jp z,draw_shot_done
    ld a,(shot_x)
    ld e,a
    ld a,(shot_y)
    ld d,a
    ld a,240
    call put_cell
draw_shot_done:
    ld a,(death_flash)
    or a
    jp nz,death_draw
    ld a,(grace)
    and 8
    jp nz,player_drawn
    ld a,(carry)
    or a
    jp nz,pose_carry
    ld a,(jump)
    or a
    jp nz,pose_jump
    ld a,(dx)
    or a
    jp z,pose_idle
    ld a,(motion)
    and 1
    jp nz,pose_walk2
    jp pose_walk1
pose_walk1:
    ld a,(facing)
    cp 255
    jp nz,pose_walk1_right
    ld a,159
    jp pose_done
pose_walk1_right:
    ld a,5
    jp pose_done
pose_walk2:
    ld a,(facing)
    cp 255
    jp nz,pose_walk2_right
    ld a,163
    jp pose_done
pose_walk2_right:
    ld a,9
    jp pose_done
pose_idle:
    ld a,(facing)
    cp 255
    jp nz,pose_idle_right
    ld a,155
    jp pose_done
pose_idle_right:
    ld a,1
    jp pose_done
pose_carry:
    ld a,(facing)
    cp 255
    jp nz,pose_carry_right
    ld a,167
    jp pose_done
pose_carry_right:
    ld a,17
    jp pose_done
pose_jump:
    ld a,(facing)
    cp 255
    jp nz,pose_jump_right
    ld a,171
    jp pose_done
pose_jump_right:
    ld a,21
    jp pose_done
pose_done:
    ld (pose),a
    ld a,(jump_shift)
    or a
    jp z,player_aligned
    ld a,(carry)
    or a
    jp z,shift_jump
    ld a,2
    jp shift_face
shift_jump:
    xor a
shift_face:
    ld b,a
    ld a,(facing)
    cp 255
    jp nz,shift_right
    inc b
shift_right:
    ld a,b
    add a,a
    add a,a
    add a,a
    ld b,a
    ld a,(jump_shift)
    add a,b
    ld l,a
    ld h,0
    add hl,hl
    ld de,shift_ptrs
    add hl,de
    ld e,(hl)
    inc hl
    ld d,(hl)
    ex de,hl
    ld a,(shift_bank)
    or a
    jp nz,shift_use_a
    ld a,1
    ld (shift_bank),a
    ld de,shift_glyph_b
    ld a,249
    jp shift_copy
shift_use_a:
    xor a
    ld (shift_bank),a
    ld de,shift_glyph_a
    ld a,243
shift_copy:
    ld (pose),a
    ld bc,48
    ldir
    ld a,(px)
    sub 1
    ld e,a
    ld a,(py)
    sub 3
    ld d,a
    ld a,(pose)
    add a,0
    call put_cell
    ld a,(px)
    sub 0
    ld e,a
    ld a,(py)
    sub 3
    ld d,a
    ld a,(pose)
    add a,1
    call put_cell
    ld a,(px)
    sub 1
    ld e,a
    ld a,(py)
    sub 2
    ld d,a
    ld a,(pose)
    add a,2
    call put_cell
    ld a,(px)
    sub 0
    ld e,a
    ld a,(py)
    sub 2
    ld d,a
    ld a,(pose)
    add a,3
    call put_cell
    ld a,(px)
    sub 1
    ld e,a
    ld a,(py)
    sub 1
    ld d,a
    ld a,(pose)
    add a,4
    call put_cell
    ld a,(px)
    sub 0
    ld e,a
    ld a,(py)
    sub 1
    ld d,a
    ld a,(pose)
    add a,5
    call put_cell
    jp player_drawn
player_aligned:
    ld a,(px)
    sub 1
    ld e,a
    ld a,(py)
    sub 2
    ld d,a
    ld a,(pose)
    add a,0
    call put_cell
    ld a,(px)
    sub 0
    ld e,a
    ld a,(py)
    sub 2
    ld d,a
    ld a,(pose)
    add a,1
    call put_cell
    ld a,(px)
    sub 1
    ld e,a
    ld a,(py)
    sub 1
    ld d,a
    ld a,(pose)
    add a,2
    call put_cell
    ld a,(px)
    sub 0
    ld e,a
    ld a,(py)
    sub 1
    ld d,a
    ld a,(pose)
    add a,3
    call put_cell
    jp player_drawn
death_draw:
    call draw_death
    jp player_drawn
player_drawn:
    call draw_hud
    ret 
draw_hud:
    ld hl,(score)
    ld b,48
digit_score_0:
    ld de,10000
    or a
    sbc hl,de
    jp c,digit_end_score_0
    inc b
    jp digit_score_0
digit_end_score_0:
    add hl,de
    ld a,b
    ld (hud_score_0),a
    ld b,48
digit_score_1:
    ld de,1000
    or a
    sbc hl,de
    jp c,digit_end_score_1
    inc b
    jp digit_score_1
digit_end_score_1:
    add hl,de
    ld a,b
    ld (hud_score_1),a
    ld b,48
digit_score_2:
    ld de,100
    or a
    sbc hl,de
    jp c,digit_end_score_2
    inc b
    jp digit_score_2
digit_end_score_2:
    add hl,de
    ld a,b
    ld (hud_score_2),a
    ld b,48
digit_score_3:
    ld de,10
    or a
    sbc hl,de
    jp c,digit_end_score_3
    inc b
    jp digit_score_3
digit_end_score_3:
    add hl,de
    ld a,b
    ld (hud_score_3),a
    ld b,48
digit_score_4:
    ld de,1
    or a
    sbc hl,de
    jp c,digit_end_score_4
    inc b
    jp digit_score_4
digit_end_score_4:
    add hl,de
    ld a,b
    ld (hud_score_4),a
    ld a,(time)
    ld l,a
    ld h,0
    ld b,48
digit_time_0:
    ld de,100
    or a
    sbc hl,de
    jp c,digit_end_time_0
    inc b
    jp digit_time_0
digit_end_time_0:
    add hl,de
    ld a,b
    ld (hud_time_0),a
    ld b,48
digit_time_1:
    ld de,10
    or a
    sbc hl,de
    jp c,digit_end_time_1
    inc b
    jp digit_time_1
digit_end_time_1:
    add hl,de
    ld a,b
    ld (hud_time_1),a
    ld b,48
digit_time_2:
    ld de,1
    or a
    sbc hl,de
    jp c,digit_end_time_2
    inc b
    jp digit_time_2
digit_end_time_2:
    add hl,de
    ld a,b
    ld (hud_time_2),a
    ld a,(lives)
    add a,48
    ld (hud_lives),a
    ret 
present:
    ld hl,new_map
    ld de,old_map
    ld bc,768
present_loop:
    ld a,(de)
    cp (hl)
    jp z,present_next
    ld a,(hl)
    ld (de),a
    push bc
    push de
    push hl
    push af
    ld de,new_map
    or a
    sbc hl,de
    push hl
    add hl,hl
    ld de,cell_lut
    add hl,de
    ld e,(hl)
    inc hl
    ld d,(hl)
    ex de,hl
    pop bc
    pop af
    push af
    push bc
    call draw_tile
    pop hl
    pop af
    push hl
    ld l,a
    ld h,0
    ld de,attrs
    add hl,de
    ld a,(hl)
    pop hl
    ld de,22528
    add hl,de
    ld (hl),a
    pop hl
    pop de
    pop bc
present_next:
    inc hl
    inc de
    dec bc
    ld a,b
    or c
    jp nz,present_loop
    ret 
draw_tile:
    push hl
    ld l,a
    ld h,0
    add hl,hl
    add hl,hl
    add hl,hl
    ld de,glyphs
    add hl,de
    ex de,hl
    pop hl
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    ret 
beep:
    ld a,16
    out ($fe),a
    ld b,24
beep_wait:
    dec b
    jp nz,beep_wait
    xor a
    out ($fe),a
    ret 
boom:
    ld c,4
boom_loop:
    push bc
    call beep
    pop bc
    dec c
    jp nz,boom_loop
    ret 
pickup_sfx:
    ld a,(audio_left)
    or a
    ret nz
    ld a,35
    ld (audio_period),a
    ld a,4
    ld (audio_step),a
    ld a,2
    ld (audio_left),a
    ret 
motor_sfx:
    ld a,(audio_left)
    or a
    ret nz
    ld a,45
    ld (audio_period),a
    ld a,3
    ld (audio_step),a
    ld a,3
    ld (audio_left),a
    ret 
crunch:
    ld a,38
    ld (audio_period),a
    ld a,9
    ld (audio_step),a
    ld a,5
    ld (audio_left),a
    ret 
plof:
    ld a,65
    ld (audio_period),a
    ld a,12
    ld (audio_step),a
    ld a,6
    ld (audio_left),a
    ret 
clonk:
    ld a,24
    ld (audio_period),a
    ld a,17
    ld (audio_step),a
    ld a,5
    ld (audio_left),a
    ret 
miss_sfx:
    ld a,(audio_left)
    cp 4
    ret nc
    ld a,95
    ld (audio_period),a
    ld a,5
    ld (audio_step),a
    ld a,3
    ld (audio_left),a
    ret 
audio_tick:
    ld a,(audio_left)
    or a
    ret z
    ld a,(audio_left)
    dec a
    ld (audio_left),a
    ld c,28
audio_pulse:
    ld a,16
    out ($fe),a
    ld a,(audio_period)
    ld b,a
audio_high:
    dec b
    jp nz,audio_high
    xor a
    out ($fe),a
    ld a,(audio_period)
    ld b,a
audio_low:
    dec b
    jp nz,audio_low
    dec c
    jp nz,audio_pulse
    ld a,(audio_step)
    ld b,a
    ld a,(audio_period)
    add a,b
    ld (audio_period),a
    ret 
draw_actor:
    ld (actor_pose),a
    ld a,(actor_x)
    sub 1
    ld e,a
    ld a,(actor_y)
    sub 2
    ld d,a
    ld a,(actor_pose)
    add a,0
    call put_cell
    ld a,(actor_x)
    sub 0
    ld e,a
    ld a,(actor_y)
    sub 2
    ld d,a
    ld a,(actor_pose)
    add a,1
    call put_cell
    ld a,(actor_x)
    sub 1
    ld e,a
    ld a,(actor_y)
    sub 1
    ld d,a
    ld a,(actor_pose)
    add a,2
    call put_cell
    ld a,(actor_x)
    sub 0
    ld e,a
    ld a,(actor_y)
    sub 1
    ld d,a
    ld a,(actor_pose)
    add a,3
    call put_cell
    ret 
main_menu:
    xor a
    ld (mode_sel),a
    call invalidate
main_redraw:
    ld hl,new_map
    ld (hl),0
    ld de,new_map
    inc de
    ld bc,767
    ldir
    ld hl,mini_text_0
    ld de,mini_dest_5_2
    ld bc,19
    ldir
    ld hl,mini_text_1
    ld de,mini_dest_8_4
    ld bc,20
    ldir
    ld hl,mini_text_2
    ld de,mini_dest_10_4
    ld bc,18
    ldir
    ld hl,mini_text_3
    ld de,mini_dest_12_4
    ld bc,12
    ldir
    ld hl,mini_text_4
    ld de,mini_dest_14_4
    ld bc,19
    ldir
    ld hl,mini_text_5
    ld de,mini_dest_18_3
    ld bc,12
    ldir
    ld hl,(record_killer)
    ld a,18
    ld (record_row),a
    call draw_record
    ld hl,mini_text_6
    ld de,mini_dest_19_3
    ld bc,13
    ldir
    ld hl,(record_stack)
    ld a,19
    ld (record_row),a
    call draw_record
    ld hl,mini_text_7
    ld de,mini_dest_21_2
    ld bc,24
    ldir
    ld hl,mini_text_8
    ld de,mini_dest_23_5
    ld bc,17
    ldir
    ld a,(mode_sel)
    add a,a
    add a,8
    ld d,a
    ld e,2
    ld a,62
    call put_cell
    call present
    call menu_logo_draw
main_wait:
    halt
    call keys
    ld a,(fire)
    or a
    jp nz,main_start
    ld a,(dy)
    cp 255
    jp z,main_prev
    cp 1
    jp z,main_next
    jp main_wait
main_prev:
    ld a,(mode_sel)
    or a
    jp z,main_prev_wrap
    ld a,(mode_sel)
    dec a
    ld (mode_sel),a
    jp main_release
main_prev_wrap:
    ld a,3
    ld (mode_sel),a
    jp main_release
main_next:
    ld a,(mode_sel)
    inc a
    ld (mode_sel),a
    cp 4
    jp c,main_release
    xor a
    ld (mode_sel),a
main_release:
    call menu_release
    jp main_redraw
main_start:
    call menu_release
    ld a,(mode_sel)
    or a
    jp z,start_arcade
    cp 3
    jp z,start_collect
    ld (mini_mode),a
    xor a
    ld (score),a
    xor a
    ld (score_hi),a
    ld a,3
    ld (lives),a
    xor a
    ld (variant),a
    ld a,(mini_mode)
    cp 1
    jp z,start_killer
    jp start_stack
start_collect:
    ld a,1
    ld (collect_mode),a
    jp start_arcade_common
start_arcade:
    xor a
    ld (collect_mode),a
start_arcade_common:
    call new_game
    jp loop
campaign_bonus:
    xor a
    ld (mini_mode),a
    ld a,(level)
    rrca
    rrca
    and 7
    ld (variant),a
    jp start_stack
mini_init:
    xor a
    ld (mini_tick),a
    xor a
    ld (mini_latch),a
    xor a
    ld (mini_pending),a
    xor a
    ld (mini_end),a
    xor a
    ld (mini_flash),a
    xor a
    ld (audio_left),a
    ld a,24
    ld (tune_tick),a
    xor a
    ld (subtime),a
    ld a,3
    ld (mini_x),a
    ld a,1
    ld (mini_dir),a
    call invalidate
    ld a,(23672)
    ld (last_frames),a
    ret 
start_killer:
    call mini_init
    ld a,60
    ld (time),a
    xor a
    ld (hits),a
    xor a
    ld (escaped),a
    xor a
    ld (streak),a
    xor a
    ld (best_streak),a
    xor a
    ld (mini_hits),a
    xor a
    ld (w0x),a
    ld a,0
    ld (w0wait),a
    xor a
    ld (w0stun),a
    xor a
    ld (w1x),a
    ld a,9
    ld (w1wait),a
    xor a
    ld (w1stun),a
    xor a
    ld (w2x),a
    ld a,18
    ld (w2wait),a
    xor a
    ld (w2stun),a
    xor a
    ld (w3x),a
    ld a,27
    ld (w3wait),a
    xor a
    ld (w3stun),a
    xor a
    ld (w4x),a
    ld a,36
    ld (w4wait),a
    xor a
    ld (w4stun),a
    jp mini_loop
start_stack:
    call mini_init
    xor a
    ld (stack_n),a
    xor a
    ld (perfect_run),a
    xor a
    ld (mini_clear),a
    xor a
    ld (time),a
    call stack_setup
    jp mini_loop
stack_setup:
    ld a,(variant)
    ld l,a
    ld h,0
    ld de,stack_widths
    add hl,de
    ld a,(hl)
    ld (left_w),a
    ld (right_w),a
    ld a,(variant)
    ld l,a
    ld h,0
    ld de,stack_lefts
    add hl,de
    ld a,(hl)
    ld (left_x),a
    ld a,21
    ld (right_x),a
    call stack_target
    ret 
stack_target:
    ld a,(variant)
    cp 3
    jp nz,stack_single
    ld a,(stack_n)
    and 1
    jp z,stack_single
    ld a,(right_x)
    ld (support_x),a
    ld a,(right_w)
    ld (support_w),a
    jp stack_target_ready
stack_single:
    ld a,(left_x)
    ld (support_x),a
    ld a,(left_w)
    ld (support_w),a
stack_target_ready:
    ld a,(support_w)
    ld (piece_w),a
    ld a,(variant)
    cp 2
    ret nz
    ld a,(support_w)
    cp 3
    ret c
    sub 2
    ld (piece_w),a
    ret 
mini_loop:
    call sync
    call keys
    ld a,(escape)
    or a
    jp z,mini_no_escape
    ld a,(mini_mode)
    or a
    jp nz,title
mini_no_escape:
    ld a,(mini_tick)
    inc a
    ld (mini_tick),a
    ld a,(mini_mode)
    cp 1
    jp nz,mini_stack_update
    call killer_clock
    ld a,(mini_end)
    or a
    jp nz,mini_finish
    call workers_update
    jp mini_move
mini_stack_update:
mini_move:
    call mini_crane
    call mini_compose
    call present
    call mini_tune
    call audio_tick
    ld a,(mini_end)
    or a
    jp z,mini_loop
    jp mini_finish
killer_clock:
    ld a,(elapsed)
    ld b,a
    ld a,(subtime)
    add a,b
killer_seconds:
    cp 50
    jp c,killer_clock_store
    sub 50
    push af
    ld a,(time)
    dec a
    ld (time),a
    jp nz,killer_clock_alive
    ld a,1
    ld (mini_end),a
    pop af
    xor a
    ld (subtime),a
    ret 
killer_clock_alive:
    pop af
    jp killer_seconds
killer_clock_store:
    ld (subtime),a
    ret 
mini_crane:
    ld a,(mini_flash)
    or a
    jp z,mini_no_flash
    ld a,(mini_flash)
    dec a
    ld (mini_flash),a
mini_no_flash:
    ld a,(fire)
    or a
    jp z,mini_fire_release
    ld a,(mini_latch)
    or a
    jp nz,mini_travel
    ld a,1
    ld (mini_latch),a
    ld a,(mini_pending)
    or a
    jp nz,mini_travel
    ld a,8
    ld (mini_pending),a
    call motor_sfx
    ret 
mini_fire_release:
    xor a
    ld (mini_latch),a
mini_travel:
    ld a,(mini_pending)
    or a
    jp z,mini_slide
    ld a,(mini_pending)
    dec a
    ld (mini_pending),a
    ret nz
    ld a,5
    ld (mini_flash),a
    ld a,(mini_x)
    ld (flash_x),a
    ld a,153
    ld (flash_tile),a
    ld a,(mini_mode)
    cp 1
    jp z,mini_killer_contact
    ld a,(stack_n)
    call stack_row
    ld (flash_y),a
    jp stack_hit
mini_killer_contact:
    ld a,20
    ld (flash_y),a
    jp killer_hit
mini_slide:
    ld a,(mini_mode)
    cp 1
    jp z,mini_slow
    ld a,(variant)
    cp 4
    jp nz,mini_not_final
    ld a,(stack_n)
    cp 3
    jp nc,mini_fast
    jp mini_slow
mini_not_final:
    cp 3
    jp nc,mini_fast
    or a
    jp nz,mini_slow
    ld a,(mini_tick)
    and 3
    ret nz
    jp mini_fast
mini_slow:
    ld a,(mini_tick)
    and 1
    ret nz
mini_fast:
    ld a,(mini_dir)
    ld b,a
    ld a,(mini_x)
    add a,b
    ld (mini_x),a
    cp 3
    jp c,mini_reverse_right
    ld a,(mini_mode)
    cp 1
    jp z,mini_killer_bound
    ld a,(piece_w)
    ld b,a
    ld a,(mini_x)
    add a,b
    cp 30
    jp nc,mini_reverse_left
    ret 
mini_killer_bound:
    ld a,(mini_x)
    cp 28
    ret c
mini_reverse_left:
    ld a,255
    ld (mini_dir),a
    ret 
mini_reverse_right:
    ld a,3
    ld (mini_x),a
    ld a,1
    ld (mini_dir),a
    ret 
stack_hit:
    ld a,(mini_x)
    ld b,a
    ld a,(support_x)
    cp b
    jp nc,stack_left
    ld a,b
stack_left:
    ld (placed_x),a
    ld a,(mini_x)
    ld b,a
    ld a,(piece_w)
    add a,b
    ld c,a
    ld a,(support_x)
    ld b,a
    ld a,(support_w)
    add a,b
    cp c
    jp c,stack_right
    ld a,c
stack_right:
    ld b,a
    ld a,(placed_x)
    ld c,a
    ld a,b
    sub c
    jp c,stack_fail
    jp z,stack_fail
    ld (placed_w),a
    ld b,a
    ld a,(piece_w)
    cp b
    jp nz,stack_partial
    ld a,(variant)
    cp 2
    jp nz,stack_perfect
    ld a,(piece_w)
    ld b,a
    ld a,(support_w)
    cp b
    jp z,stack_perfect
    ld a,(support_x)
    add a,1
    ld b,a
    ld a,(placed_x)
    cp b
    jp nz,stack_partial
stack_perfect:
    ld a,144
    ld (flash_tile),a
    ld de,500
    call mini_add
    ld a,(perfect_run)
    inc a
    ld (perfect_run),a
    cp 5
    jp nz,stack_scored
    ld de,2500
    call mini_add
    xor a
    ld (perfect_run),a
    jp stack_scored
stack_partial:
    ld de,250
    call mini_add
    xor a
    ld (perfect_run),a
stack_scored:
    call clonk
    ld a,(stack_n)
    ld l,a
    ld h,0
    ld de,stack_xs
    add hl,de
    ld a,(placed_x)
    ld (hl),a
    ld a,(stack_n)
    ld l,a
    ld h,0
    ld de,stack_ws
    add hl,de
    ld a,(placed_w)
    ld (hl),a
    ld a,(variant)
    cp 3
    jp nz,stack_update_left
    ld a,(stack_n)
    and 1
    jp z,stack_update_left
    ld a,(placed_x)
    ld (right_x),a
    ld a,(placed_w)
    ld (right_w),a
    jp stack_advance
stack_update_left:
    ld a,(placed_x)
    ld (left_x),a
    ld a,(placed_w)
    ld (left_w),a
stack_advance:
    ld a,(stack_n)
    inc a
    ld (stack_n),a
    ld a,(variant)
    ld l,a
    ld h,0
    ld de,stack_counts
    add hl,de
    ld a,(hl)
    ld b,a
    ld a,(stack_n)
    cp b
    jp z,stack_done
    call stack_target
    ret 
stack_fail:
    ld a,151
    ld (flash_tile),a
    call plof
    ld a,1
    ld (mini_end),a
    ret 
stack_done:
    ld a,1
    ld (mini_clear),a
    ld a,1
    ld (mini_end),a
    ret 
mini_add:
    ld hl,(score)
    add hl,de
    jp nc,mini_add_ok
    ld hl,65535
mini_add_ok:
    ld (score),hl
    ret 
workers_update:
    call worker_0
    call worker_1
    call worker_2
    call worker_3
    call worker_4
    ret 
worker_0:
    ld a,(w0stun)
    or a
    jp z,worker_0_active
    ld a,(w0stun)
    dec a
    ld (w0stun),a
    ret nz
    xor a
    ld (w0x),a
    ld a,9
    ld (w0wait),a
    ret 
worker_0_active:
    ld a,(w0x)
    or a
    jp nz,worker_0_move
    ld a,(w0wait)
    or a
    jp z,worker_0_spawn
    ld a,(w0wait)
    dec a
    ld (w0wait),a
    ret 
worker_0_spawn:
    ld a,(mini_tick)
    and 8
    jp z,worker_0_right
    ld a,29
    ld (w0x),a
    ld a,255
    ld (w0dir),a
    ret 
worker_0_right:
    ld a,2
    ld (w0x),a
    ld a,1
    ld (w0dir),a
    ret 
worker_0_move:
    ld a,(time)
    cp 30
    jp nc,worker_0_slow
    ld a,(mini_tick)
    and 1
    jp z,worker_0_step
    ret 
worker_0_slow:
    ld a,(mini_tick)
    and 3
    ret nz
worker_0_step:
    ld a,(w0dir)
    ld b,a
    ld a,(w0x)
    add a,b
    ld (w0x),a
    cp 2
    jp c,worker_0_escaped
    cp 30
    ret c
worker_0_escaped:
    xor a
    ld (w0x),a
    ld a,6
    ld (w0wait),a
    ld a,(escaped)
    inc a
    ld (escaped),a
    ret 
worker_1:
    ld a,(w1stun)
    or a
    jp z,worker_1_active
    ld a,(w1stun)
    dec a
    ld (w1stun),a
    ret nz
    xor a
    ld (w1x),a
    ld a,12
    ld (w1wait),a
    ret 
worker_1_active:
    ld a,(w1x)
    or a
    jp nz,worker_1_move
    ld a,(w1wait)
    or a
    jp z,worker_1_spawn
    ld a,(w1wait)
    dec a
    ld (w1wait),a
    ret 
worker_1_spawn:
    ld a,(mini_tick)
    and 8
    jp z,worker_1_right
    ld a,29
    ld (w1x),a
    ld a,255
    ld (w1dir),a
    ret 
worker_1_right:
    ld a,2
    ld (w1x),a
    ld a,1
    ld (w1dir),a
    ret 
worker_1_move:
    ld a,(time)
    cp 30
    jp nc,worker_1_slow
    ld a,(mini_tick)
    and 1
    jp z,worker_1_step
    ret 
worker_1_slow:
    ld a,(mini_tick)
    and 3
    ret nz
worker_1_step:
    ld a,(mini_tick)
    and 31
    jp nz,worker_1_keep
    ld a,(w1dir)
    xor 254
    ld (w1dir),a
worker_1_keep:
    ld a,(w1dir)
    ld b,a
    ld a,(w1x)
    add a,b
    ld (w1x),a
    cp 2
    jp c,worker_1_escaped
    cp 30
    ret c
worker_1_escaped:
    xor a
    ld (w1x),a
    ld a,11
    ld (w1wait),a
    ld a,(escaped)
    inc a
    ld (escaped),a
    ret 
worker_2:
    ld a,(w2stun)
    or a
    jp z,worker_2_active
    ld a,(w2stun)
    dec a
    ld (w2stun),a
    ret nz
    xor a
    ld (w2x),a
    ld a,15
    ld (w2wait),a
    ret 
worker_2_active:
    ld a,(w2x)
    or a
    jp nz,worker_2_move
    ld a,(w2wait)
    or a
    jp z,worker_2_spawn
    ld a,(w2wait)
    dec a
    ld (w2wait),a
    ret 
worker_2_spawn:
    ld a,(mini_tick)
    and 8
    jp z,worker_2_right
    ld a,29
    ld (w2x),a
    ld a,255
    ld (w2dir),a
    ret 
worker_2_right:
    ld a,2
    ld (w2x),a
    ld a,1
    ld (w2dir),a
    ret 
worker_2_move:
    ld a,(time)
    cp 30
    jp nc,worker_2_slow
    ld a,(mini_tick)
    and 0
    jp z,worker_2_step
    ret 
worker_2_slow:
    ld a,(mini_tick)
    and 1
    ret nz
worker_2_step:
    ld a,(w2dir)
    ld b,a
    ld a,(w2x)
    add a,b
    ld (w2x),a
    cp 2
    jp c,worker_2_escaped
    cp 30
    ret c
worker_2_escaped:
    xor a
    ld (w2x),a
    ld a,16
    ld (w2wait),a
    ld a,(escaped)
    inc a
    ld (escaped),a
    ret 
worker_3:
    ld a,(w3stun)
    or a
    jp z,worker_3_active
    ld a,(w3stun)
    dec a
    ld (w3stun),a
    ret nz
    xor a
    ld (w3x),a
    ld a,18
    ld (w3wait),a
    ret 
worker_3_active:
    ld a,(w3x)
    or a
    jp nz,worker_3_move
    ld a,(w3wait)
    or a
    jp z,worker_3_spawn
    ld a,(w3wait)
    dec a
    ld (w3wait),a
    ret 
worker_3_spawn:
    ld a,(mini_tick)
    and 8
    jp z,worker_3_right
    ld a,29
    ld (w3x),a
    ld a,255
    ld (w3dir),a
    ret 
worker_3_right:
    ld a,2
    ld (w3x),a
    ld a,1
    ld (w3dir),a
    ret 
worker_3_move:
    ld a,(time)
    cp 30
    jp nc,worker_3_slow
    ld a,(mini_tick)
    and 0
    jp z,worker_3_step
    ret 
worker_3_slow:
    ld a,(mini_tick)
    and 1
    ret nz
worker_3_step:
    ld a,(w3dir)
    ld b,a
    ld a,(w3x)
    add a,b
    ld (w3x),a
    cp 2
    jp c,worker_3_escaped
    cp 30
    ret c
worker_3_escaped:
    xor a
    ld (w3x),a
    ld a,21
    ld (w3wait),a
    ld a,(escaped)
    inc a
    ld (escaped),a
    ret 
worker_4:
    ld a,(w4stun)
    or a
    jp z,worker_4_active
    ld a,(w4stun)
    dec a
    ld (w4stun),a
    ret nz
    xor a
    ld (w4x),a
    ld a,21
    ld (w4wait),a
    ret 
worker_4_active:
    ld a,(w4x)
    or a
    jp nz,worker_4_move
    ld a,(w4wait)
    or a
    jp z,worker_4_spawn
    ld a,(w4wait)
    dec a
    ld (w4wait),a
    ret 
worker_4_spawn:
    ld a,(mini_tick)
    and 8
    jp z,worker_4_right
    ld a,29
    ld (w4x),a
    ld a,255
    ld (w4dir),a
    ret 
worker_4_right:
    ld a,2
    ld (w4x),a
    ld a,1
    ld (w4dir),a
    ret 
worker_4_move:
    ld a,(time)
    cp 30
    jp nc,worker_4_slow
    ld a,(mini_tick)
    and 3
    jp z,worker_4_step
    ret 
worker_4_slow:
    ld a,(mini_tick)
    and 7
    ret nz
worker_4_step:
    ld a,(mini_tick)
    and 15
    jp nz,worker_4_keep
    ld a,(w4dir)
    xor 254
    ld (w4dir),a
worker_4_keep:
    ld a,(mini_tick)
    and 32
    ret nz
    ld a,(w4dir)
    ld b,a
    ld a,(w4x)
    add a,b
    ld (w4x),a
    cp 2
    jp c,worker_4_escaped
    cp 30
    ret c
worker_4_escaped:
    xor a
    ld (w4x),a
    ld a,26
    ld (w4wait),a
    ld a,(escaped)
    inc a
    ld (escaped),a
    ret 
killer_hit:
    xor a
    ld (mini_hits),a
    xor a
    ld (hit_value),a
    xor a
    ld (hit_value_hi),a
    ld a,(w0stun)
    or a
    jp nz,hit_0
    ld a,(w0x)
    or a
    jp z,hit_0
    ld b,a
    ld a,(mini_x)
    sub b
    add a,1
    cp 4
    jp nc,hit_0
    ld a,5
    ld (w0stun),a
    ld a,(mini_hits)
    inc a
    ld (mini_hits),a
    ld a,(hits)
    inc a
    ld (hits),a
    ld hl,(hit_value)
    ld de,100
    add hl,de
    ld (hit_value),hl
hit_0:
    ld a,(w1stun)
    or a
    jp nz,hit_1
    ld a,(w1x)
    or a
    jp z,hit_1
    ld b,a
    ld a,(mini_x)
    sub b
    add a,1
    cp 4
    jp nc,hit_1
    ld a,5
    ld (w1stun),a
    ld a,(mini_hits)
    inc a
    ld (mini_hits),a
    ld a,(hits)
    inc a
    ld (hits),a
    ld hl,(hit_value)
    ld de,250
    add hl,de
    ld (hit_value),hl
hit_1:
    ld a,(w2stun)
    or a
    jp nz,hit_2
    ld a,(w2x)
    or a
    jp z,hit_2
    ld b,a
    ld a,(mini_x)
    sub b
    add a,1
    cp 4
    jp nc,hit_2
    ld a,5
    ld (w2stun),a
    ld a,(mini_hits)
    inc a
    ld (mini_hits),a
    ld a,(hits)
    inc a
    ld (hits),a
    ld hl,(hit_value)
    ld de,500
    add hl,de
    ld (hit_value),hl
hit_2:
    ld a,(w3stun)
    or a
    jp nz,hit_3
    ld a,(w3x)
    or a
    jp z,hit_3
    ld b,a
    ld a,(mini_x)
    sub b
    add a,1
    cp 4
    jp nc,hit_3
    ld a,5
    ld (w3stun),a
    ld a,(mini_hits)
    inc a
    ld (mini_hits),a
    ld a,(hits)
    inc a
    ld (hits),a
    ld hl,(hit_value)
    ld de,1000
    add hl,de
    ld (hit_value),hl
hit_3:
    ld a,(w4stun)
    or a
    jp nz,hit_4
    ld a,(w4x)
    or a
    jp z,hit_4
    ld b,a
    ld a,(mini_x)
    sub b
    add a,1
    cp 4
    jp nc,hit_4
    ld a,5
    ld (w4stun),a
    ld a,(mini_hits)
    inc a
    ld (mini_hits),a
    ld a,(hits)
    inc a
    ld (hits),a
    ld hl,(hit_value)
    ld de,750
    add hl,de
    ld (hit_value),hl
hit_4:
    ld a,(mini_hits)
    or a
    jp z,killer_miss
    ld a,(streak)
    inc a
    ld (streak),a
    ld a,(streak)
    ld b,a
    ld a,(best_streak)
    cp b
    jp nc,killer_best
    ld a,b
    ld (best_streak),a
killer_best:
    ld a,(streak)
    cp 10
    jp nc,killer_x5
    cp 5
    jp nc,killer_x3
    cp 3
    jp nc,killer_x2
    ld a,1
    jp killer_mult
killer_x5:
    ld a,5
    jp killer_mult
killer_x3:
    ld a,3
    jp killer_mult
killer_x2:
    ld a,2
killer_mult:
    ld (multiplier),a
killer_add_loop:
    ld hl,(hit_value)
    ex de,hl
    call mini_add
    ld a,(multiplier)
    dec a
    ld (multiplier),a
    jp nz,killer_add_loop
    ld a,(mini_hits)
    cp 2
    jp c,killer_sound
    ld de,1000
    call mini_add
killer_sound:
    call clonk
    ret 
killer_miss:
    ld a,151
    ld (flash_tile),a
    xor a
    ld (streak),a
    call miss_sfx
    ret 
mini_compose:
    ld hl,mini_base
    ld de,new_map
    ld bc,768
    ldir
    ld a,(mini_mode)
    cp 1
    jp nz,mini_draw_stack
    ld hl,mini_text_9
    ld de,mini_dest_2_9
    ld bc,12
    ldir
    ld hl,mini_text_10
    ld de,mini_dest_23_0
    ld bc,3
    ldir
    ld hl,mini_text_11
    ld de,mini_dest_23_9
    ld bc,6
    ldir
    ld hl,mini_text_12
    ld de,mini_dest_23_20
    ld bc,6
    ldir
    ld a,(hits)
    ld d,23
    ld e,3
    call mini_number
    ld a,(escaped)
    ld d,23
    ld e,15
    call mini_number
    ld a,(streak)
    ld d,23
    ld e,26
    call mini_number
    ld a,(w0x)
    or a
    jp z,draw_worker0_done
    ld (actor_x),a
    ld a,22
    ld (actor_y),a
    ld a,(w0stun)
    or a
    jp z,draw_worker0_live
    ld a,227
    jp draw_worker0_pose
draw_worker0_live:
    ld a,(w0dir)
    cp 1
    jp nz,draw_worker0_left
    ld a,(mini_tick)
    and 2
    jp nz,draw_worker0_right2
    ld a,211
    jp draw_worker0_pose
draw_worker0_right2:
    ld a,219
    jp draw_worker0_pose
draw_worker0_left:
    ld a,(mini_tick)
    and 2
    jp nz,draw_worker0_left2
    ld a,215
    jp draw_worker0_pose
draw_worker0_left2:
    ld a,223
draw_worker0_pose:
    call draw_actor
    ld a,(w0stun)
    or a
    jp z,draw_worker0_done
    ld a,(w0x)
    ld e,a
    ld d,19
    ld a,153
    call put_cell
draw_worker0_done:
    ld a,(w1x)
    or a
    jp z,draw_worker1_done
    ld (actor_x),a
    ld a,22
    ld (actor_y),a
    ld a,(w1stun)
    or a
    jp z,draw_worker1_live
    ld a,227
    jp draw_worker1_pose
draw_worker1_live:
    ld a,(w1dir)
    cp 1
    jp nz,draw_worker1_left
    ld a,(mini_tick)
    and 2
    jp nz,draw_worker1_right2
    ld a,211
    jp draw_worker1_pose
draw_worker1_right2:
    ld a,219
    jp draw_worker1_pose
draw_worker1_left:
    ld a,(mini_tick)
    and 2
    jp nz,draw_worker1_left2
    ld a,215
    jp draw_worker1_pose
draw_worker1_left2:
    ld a,223
draw_worker1_pose:
    call draw_actor
    ld a,(w1stun)
    or a
    jp z,draw_worker1_done
    ld a,(w1x)
    ld e,a
    ld d,19
    ld a,153
    call put_cell
draw_worker1_done:
    ld a,(w2x)
    or a
    jp z,draw_worker2_done
    ld (actor_x),a
    ld a,22
    ld (actor_y),a
    ld a,(w2stun)
    or a
    jp z,draw_worker2_live
    ld a,227
    jp draw_worker2_pose
draw_worker2_live:
    ld a,(w2dir)
    cp 1
    jp nz,draw_worker2_left
    ld a,(mini_tick)
    and 2
    jp nz,draw_worker2_right2
    ld a,211
    jp draw_worker2_pose
draw_worker2_right2:
    ld a,219
    jp draw_worker2_pose
draw_worker2_left:
    ld a,(mini_tick)
    and 2
    jp nz,draw_worker2_left2
    ld a,215
    jp draw_worker2_pose
draw_worker2_left2:
    ld a,223
draw_worker2_pose:
    call draw_actor
    ld a,(w2stun)
    or a
    jp z,draw_worker2_done
    ld a,(w2x)
    ld e,a
    ld d,19
    ld a,153
    call put_cell
draw_worker2_done:
    ld a,(w3x)
    or a
    jp z,draw_worker3_done
    ld (actor_x),a
    ld a,22
    ld (actor_y),a
    ld a,(w3stun)
    or a
    jp z,draw_worker3_live
    ld a,203
    jp draw_worker3_pose
draw_worker3_live:
    ld a,(w3dir)
    cp 1
    jp nz,draw_worker3_left
    ld a,(mini_tick)
    and 2
    jp nz,draw_worker3_right2
    ld a,187
    jp draw_worker3_pose
draw_worker3_right2:
    ld a,195
    jp draw_worker3_pose
draw_worker3_left:
    ld a,(mini_tick)
    and 2
    jp nz,draw_worker3_left2
    ld a,191
    jp draw_worker3_pose
draw_worker3_left2:
    ld a,199
draw_worker3_pose:
    call draw_actor
    ld a,(w3stun)
    or a
    jp z,draw_worker3_done
    ld a,(w3x)
    ld e,a
    ld d,19
    ld a,153
    call put_cell
draw_worker3_done:
    ld a,(w4x)
    or a
    jp z,draw_worker4_done
    ld (actor_x),a
    ld a,22
    ld (actor_y),a
    ld a,(w4stun)
    or a
    jp z,draw_worker4_live
    ld a,227
    jp draw_worker4_pose
draw_worker4_live:
    ld a,(w4dir)
    cp 1
    jp nz,draw_worker4_left
    ld a,(mini_tick)
    and 2
    jp nz,draw_worker4_right2
    ld a,211
    jp draw_worker4_pose
draw_worker4_right2:
    ld a,219
    jp draw_worker4_pose
draw_worker4_left:
    ld a,(mini_tick)
    and 2
    jp nz,draw_worker4_left2
    ld a,215
    jp draw_worker4_pose
draw_worker4_left2:
    ld a,223
draw_worker4_pose:
    call draw_actor
    ld a,(w4stun)
    or a
    jp z,draw_worker4_done
    ld a,(w4x)
    ld e,a
    ld d,19
    ld a,153
    call put_cell
draw_worker4_done:
    ld a,20
    ld (load_y),a
    ld a,3
    ld (load_w),a
    ld a,(mini_x)
    sub 1
    ld (load_x),a
    jp mini_draw_crane
mini_draw_stack:
    ld a,(variant)
    ld l,a
    ld h,0
    add hl,hl
    ld de,variant_names
    add hl,de
    ld e,(hl)
    inc hl
    ld d,(hl)
    ex de,hl
    ld de,variant_name_dest
    ld bc,24
    ldir
    ld hl,mini_text_13
    ld de,mini_dest_0_13
    ld bc,12
    ldir
    ld hl,mini_text_14
    ld de,mini_dest_23_0
    ld bc,13
    ldir
    ld hl,mini_text_15
    ld de,mini_dest_23_18
    ld bc,6
    ldir
    ld a,(variant)
    add a,1
    ld d,23
    ld e,24
    call mini_number
    ld a,(stack_n)
    ld d,23
    ld e,29
    call mini_number
    ld a,(variant)
    ld l,a
    ld h,0
    ld de,stack_lefts
    add hl,de
    ld a,(hl)
    ld (block_x),a
    ld a,(variant)
    ld l,a
    ld h,0
    ld de,stack_widths
    add hl,de
    ld a,(hl)
    ld (block_w),a
    ld a,21
    ld (block_y),a
    call draw_block
    ld a,(variant)
    cp 3
    jp nz,stack_draw_rows
    ld a,21
    ld (block_x),a
    call draw_block
stack_draw_rows:
    xor a
    ld (draw_i),a
stack_draw_next:
    ld a,(draw_i)
    ld b,a
    ld a,(stack_n)
    cp b
    jp z,stack_draw_done
    ld a,(draw_i)
    ld l,a
    ld h,0
    ld de,stack_xs
    add hl,de
    ld a,(hl)
    ld (block_x),a
    ld a,(draw_i)
    ld l,a
    ld h,0
    ld de,stack_ws
    add hl,de
    ld a,(hl)
    ld (block_w),a
    ld a,(draw_i)
    call stack_row
    ld (block_y),a
    call draw_block
    ld a,(draw_i)
    inc a
    ld (draw_i),a
    jp stack_draw_next
stack_draw_done:
    ld a,(stack_n)
    call stack_row
    ld (load_y),a
    ld a,(piece_w)
    ld (load_w),a
    ld a,(mini_x)
    ld (load_x),a
mini_draw_crane:
    ld a,(mini_x)
    ld e,a
    ld d,3
    ld a,147
    call put_cell
    ld a,7
    ld (hook_row),a
    ld a,(mini_pending)
    or a
    jp z,mini_hook_idle
    add a,a
    ld b,a
    ld a,(load_y)
    sub b
    cp 5
    jp c,mini_hook_floor
    ld (hook_row),a
    jp mini_hook_idle
mini_hook_floor:
    ld a,5
    ld (hook_row),a
mini_hook_idle:
    ld a,4
    ld (wire_row),a
mini_wire:
    ld a,(wire_row)
    ld b,a
    ld a,(hook_row)
    cp b
    jp z,mini_wire_done
    ld a,(mini_x)
    ld e,a
    ld a,(wire_row)
    ld d,a
    ld a,142
    call put_cell
    ld a,(wire_row)
    inc a
    ld (wire_row),a
    jp mini_wire
mini_wire_done:
    ld a,(load_x)
    ld (block_x),a
    ld a,(load_w)
    ld (block_w),a
    ld a,(hook_row)
    ld (block_y),a
    call draw_load
    ld a,(mini_flash)
    or a
    jp z,mini_hud
    ld a,(flash_x)
    ld e,a
    ld a,(flash_y)
    ld d,a
    ld a,(flash_tile)
    call put_cell
mini_hud:
    call draw_hud
    ld a,(mini_mode)
    or a
    ret z
    ld hl,mini_text_16
    ld de,mini_dest_0_25
    ld bc,7
    ldir
    ld hl,mini_text_16
    ld de,mini_dest_1_25
    ld bc,7
    ldir
    ld a,(mini_mode)
    cp 1
    ret z
    ld hl,mini_text_17
    ld de,mini_dest_1_13
    ld bc,3
    ldir
    ret 
stack_row:
    ld b,a
    ld a,(variant)
    cp 3
    ld a,b
    jp nz,stack_row_one
    rrca
    and 127
stack_row_one:
    ld b,a
    ld a,20
    sub b
    ret 
draw_load:
    ld a,148
    jp block_draw_common
draw_block:
    ld a,137
block_draw_common:
    ld (block_tile),a
    ld a,(block_x)
    ld (block_cursor),a
    ld a,(block_w)
    ld (block_left),a
block_draw_loop:
    ld a,(block_left)
    or a
    ret z
    ld a,(block_cursor)
    ld e,a
    ld a,(block_y)
    ld d,a
    ld a,(block_tile)
    call put_cell
    ld a,(block_cursor)
    inc a
    ld (block_cursor),a
    ld a,(block_left)
    dec a
    ld (block_left),a
    jp block_draw_loop
mini_number:
    ld (number_value),a
    ld a,d
    ld (number_y),a
    ld a,e
    ld (number_x),a
num_begin_100:
    ld b,48
    ld a,(number_value)
num_loop_100:
    cp 100
    jp c,num_done_100
    sub 100
    inc b
    jp num_loop_100
num_done_100:
    ld (number_value),a
    ld a,b
    push af
    ld a,(number_y)
    ld d,a
    ld a,(number_x)
    ld e,a
    pop af
    call put_cell
    ld a,(number_x)
    inc a
    ld (number_x),a
num_begin_10:
    ld b,48
    ld a,(number_value)
num_loop_10:
    cp 10
    jp c,num_done_10
    sub 10
    inc b
    jp num_loop_10
num_done_10:
    ld (number_value),a
    ld a,b
    push af
    ld a,(number_y)
    ld d,a
    ld a,(number_x)
    ld e,a
    pop af
    call put_cell
    ld a,(number_x)
    inc a
    ld (number_x),a
num_begin_1:
    ld b,48
    ld a,(number_value)
num_loop_1:
    cp 1
    jp c,num_done_1
    sub 1
    inc b
    jp num_loop_1
num_done_1:
    ld (number_value),a
    ld a,b
    push af
    ld a,(number_y)
    ld d,a
    ld a,(number_x)
    ld e,a
    pop af
    call put_cell
    ld a,(number_x)
    inc a
    ld (number_x),a
    ret 
mini_finish:
    call update_record
    call mini_compose
    ld a,(mini_mode)
    cp 1
    jp nz,mini_result_stack
    ld hl,mini_text_18
    ld de,mini_dest_11_7
    ld bc,14
    ldir
    jp mini_result
mini_result_stack:
    ld a,(mini_clear)
    or a
    jp z,mini_result_fail
    ld hl,mini_text_19
    ld de,mini_dest_10_4
    ld bc,20
    ldir
    ld a,(mini_mode)
    or a
    jp nz,mini_result
    ld a,(lives)
    cp 9
    jp nc,mini_result
    ld a,(lives)
    inc a
    ld (lives),a
    add a,48
    ld (hud_lives),a
    jp mini_result
mini_result_fail:
    ld hl,mini_text_20
    ld de,mini_dest_10_9
    ld bc,13
    ldir
mini_result:
    ld hl,mini_text_21
    ld de,mini_dest_12_5
    ld bc,20
    ldir
    ld a,(mini_mode)
    or a
    jp z,mini_result_present
    cp 1
    jp nz,mini_result_record_stack
    ld hl,mini_text_5
    ld de,mini_dest_14_3
    ld bc,12
    ldir
    ld hl,(record_killer)
    jp mini_result_record
mini_result_record_stack:
    ld hl,mini_text_6
    ld de,mini_dest_14_3
    ld bc,13
    ldir
    ld hl,(record_stack)
mini_result_record:
    ld a,14
    ld (record_row),a
    call draw_record
    ld a,(mini_mode)
    cp 1
    jp nz,mini_result_present
    ld hl,(score)
    ld de,10000
    or a
    sbc hl,de
    jp c,mini_rank_low
    ld hl,mini_text_22
    ld de,mini_dest_16_6
    ld bc,18
    ldir
    jp mini_result_present
mini_rank_low:
    ld hl,(score)
    ld de,3000
    or a
    sbc hl,de
    jp c,mini_rank_apprentice
    ld hl,mini_text_23
    ld de,mini_dest_16_6
    ld bc,15
    ldir
    jp mini_result_present
mini_rank_apprentice:
    ld hl,mini_text_24
    ld de,mini_dest_16_6
    ld bc,14
    ldir
mini_result_present:
    call present
    call audio_tick
    call menu_release
mini_result_wait:
    halt
    call audio_tick
    call keys
    ld a,(fire)
    or a
    jp z,mini_result_wait
    call menu_release
    ld a,(mini_mode)
    or a
    jp z,campaign_advance
    cp 1
    jp z,title
    ld a,(mini_clear)
    or a
    jp z,title
    ld a,(variant)
    inc a
    ld (variant),a
    cp 5
    jp c,start_stack
    xor a
    ld (variant),a
    jp start_stack
update_record:
    ld a,(mini_mode)
    or a
    ret z
    cp 1
    jp nz,record_stack_check
    ld hl,(record_killer)
    ex de,hl
    ld hl,(score)
    or a
    sbc hl,de
    ret c
    ld hl,(score)
    ld (record_killer),hl
    ret 
record_stack_check:
    ld hl,(record_stack)
    ex de,hl
    ld hl,(score)
    or a
    sbc hl,de
    ret c
    ld hl,(score)
    ld (record_stack),hl
    ret 
draw_record:
    ld b,48
rec_loop0:
    ld de,10000
    or a
    sbc hl,de
    jp c,rec_end0
    inc b
    jp rec_loop0
rec_end0:
    add hl,de
    push hl
    ld a,b
    push af
    ld a,(record_row)
    ld d,a
    ld e,17
    pop af
    call put_cell
    pop hl
    ld b,48
rec_loop1:
    ld de,1000
    or a
    sbc hl,de
    jp c,rec_end1
    inc b
    jp rec_loop1
rec_end1:
    add hl,de
    push hl
    ld a,b
    push af
    ld a,(record_row)
    ld d,a
    ld e,18
    pop af
    call put_cell
    pop hl
    ld b,48
rec_loop2:
    ld de,100
    or a
    sbc hl,de
    jp c,rec_end2
    inc b
    jp rec_loop2
rec_end2:
    add hl,de
    push hl
    ld a,b
    push af
    ld a,(record_row)
    ld d,a
    ld e,19
    pop af
    call put_cell
    pop hl
    ld b,48
rec_loop3:
    ld de,10
    or a
    sbc hl,de
    jp c,rec_end3
    inc b
    jp rec_loop3
rec_end3:
    add hl,de
    push hl
    ld a,b
    push af
    ld a,(record_row)
    ld d,a
    ld e,20
    pop af
    call put_cell
    pop hl
    ld b,48
rec_loop4:
    ld de,1
    or a
    sbc hl,de
    jp c,rec_end4
    inc b
    jp rec_loop4
rec_end4:
    add hl,de
    push hl
    ld a,b
    push af
    ld a,(record_row)
    ld d,a
    ld e,21
    pop af
    call put_cell
    pop hl
    ret 
mini_tune:
    ld a,(tune_tick)
    or a
    ret z
    ld a,(tune_tick)
    dec a
    ld (tune_tick),a
    and 3
    ret nz
    ld a,(audio_left)
    or a
    ret nz
    ld a,(tune_tick)
    rrca
    rrca
    and 7
    ld l,a
    ld h,0
    ld de,tune_notes
    add hl,de
    ld a,(hl)
    ld (audio_period),a
    ld a,0
    ld (audio_step),a
    ld a,3
    ld (audio_left),a
    ret 
tune_notes:
    db 38,48,57,38,64,76
tune_tick:
    db 0
flash_x:
    db 0
flash_y:
    db 0
flash_tile:
    db 0
record_killer:
    db 0
record_killer_hi:
    db 0
record_stack:
    db 0
record_stack_hi:
    db 0
record_row:
    db 0
mode_sel:
    db 0
mini_mode:
    db 0
variant:
    db 0
mini_tick:
    db 0
mini_latch:
    db 0
mini_pending:
    db 0
mini_end:
    db 0
mini_flash:
    db 0
mini_x:
    db 0
mini_dir:
    db 0
hits:
    db 0
escaped:
    db 0
streak:
    db 0
best_streak:
    db 0
mini_hits:
    db 0
hit_value:
    db 0
hit_value_hi:
    db 0
multiplier:
    db 0
stack_n:
    db 0
perfect_run:
    db 0
mini_clear:
    db 0
left_w:
    db 0
right_w:
    db 0
left_x:
    db 0
right_x:
    db 0
support_x:
    db 0
support_w:
    db 0
piece_w:
    db 0
placed_x:
    db 0
placed_w:
    db 0
load_x:
    db 0
load_y:
    db 0
load_w:
    db 0
block_x:
    db 0
block_y:
    db 0
block_w:
    db 0
block_tile:
    db 0
block_cursor:
    db 0
block_left:
    db 0
draw_i:
    db 0
number_value:
    db 0
number_y:
    db 0
number_x:
    db 0
w0x:
    db 0
w0dir:
    db 0
w0wait:
    db 0
w0stun:
    db 0
w1x:
    db 0
w1dir:
    db 0
w1wait:
    db 0
w1stun:
    db 0
w2x:
    db 0
w2dir:
    db 0
w2wait:
    db 0
w2stun:
    db 0
w3x:
    db 0
w3dir:
    db 0
w3wait:
    db 0
w3stun:
    db 0
w4x:
    db 0
w4dir:
    db 0
w4wait:
    db 0
w4stun:
    db 0
stack_xs:
    db 0,0,0,0,0,0,0,0,0,0,0,0
stack_ws:
    db 0,0,0,0,0,0,0,0,0,0,0,0
stack_widths:
    db 5,2,9,2,5
stack_lefts:
    db 13,15,11,7,13
stack_counts:
    db 6,6,4,10,8
mini_base:
    db 80,85,78,84,79,83,32,32,32,32,32,32,32,84,73,69,77,80,79,32,32,32,32,32
    db 32,86,73,68,65,83,0,0,48,48,48,48,48,32,32,32,32,32,32,32,32,48,54,48
    db 32,32,32,32,32,32,32,32,32,32,51,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141
    db 141,141,141,141,141,141,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,137,137,137,137,137,137,137,137,137,137,137,137,137,137,137,137
    db 137,137,137,137,137,137,137,137,137,137,137,137,137,137,137,137,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
mini_text_0:
    db 69,76,73,71,69,32,77,79,68,79,32,68,69,32,74,85,69,71,79
mini_text_1:
    db 48,49,32,65,82,67,65,68,69,32,45,32,50,52,32,79,66,82,65,83
mini_text_2:
    db 48,50,32,76,65,32,71,82,85,65,32,65,83,69,83,73,78,65
mini_text_3:
    db 48,51,32,65,32,68,69,83,84,65,74,79
mini_text_4:
    db 48,52,32,82,69,67,79,71,69,32,89,32,76,65,82,71,65,84,69
mini_text_5:
    db 82,69,67,79,82,68,32,71,82,85,65,58
mini_text_6:
    db 82,69,67,79,82,68,32,83,84,65,67,75,58
mini_text_7:
    db 81,47,65,32,83,69,76,69,67,84,32,32,32,70,85,69,71,79,32,83,84,65,82,84
mini_text_8:
    db 50,48,50,54,32,84,79,78,89,32,67,46,32,87,65,82,69
mini_text_9:
    db 71,82,85,65,32,65,83,69,83,73,78,65
mini_text_10:
    db 75,79,58
mini_text_11:
    db 70,85,71,65,83,58
mini_text_12:
    db 82,65,67,72,65,58
mini_text_13:
    db 32,32,32,32,32,32,32,32,32,32,32,32
mini_text_14:
    db 70,85,69,71,79,58,32,83,79,76,84,65,82
mini_text_15:
    db 78,73,86,69,76,58
mini_text_16:
    db 32,32,32,32,32,32,32
mini_text_17:
    db 32,32,32
mini_text_18:
    db 84,73,69,77,80,79,32,65,71,79,84,65,68,79
mini_text_19:
    db 67,79,66,82,65,83,32,72,79,82,65,83,32,69,88,84,82,65,83,33
mini_text_20:
    db 70,73,78,32,68,69,76,32,66,79,78,85,83
mini_text_21:
    db 70,85,69,71,79,32,80,65,82,65,32,67,79,78,84,73,78,85,65,82
mini_text_22:
    db 77,65,69,83,84,82,79,32,68,69,32,76,65,32,71,82,85,65
mini_text_23:
    db 71,82,85,73,83,84,65,32,69,88,80,69,82,84,79
mini_text_24:
    db 71,82,85,73,83,84,65,32,78,79,86,65,84,79
variant_names:
    dw variant_name0
    dw variant_name1
    dw variant_name2
    dw variant_name3
    dw variant_name4
variant_name0:
    db 32,32,65,80,73,76,65,77,73,69,78,84,79,32,67,76,65,83,73,67,79,32,32,32
variant_name1:
    db 32,32,32,69,76,32,80,73,76,65,82,32,80,69,82,70,69,67,84,79,32,32,32,32
variant_name2:
    db 32,32,32,32,32,32,76,65,32,80,73,82,65,77,73,68,69,32,32,32,32,32,32,32
variant_name3:
    db 32,32,32,32,68,79,66,76,69,32,69,78,67,79,70,82,65,68,79,32,32,32,32,32
variant_name4:
    db 32,32,76,65,32,84,79,82,82,69,32,68,69,76,32,77,73,76,76,79,78,32,32,32
menu_logo_draw:
    ld hl,menu_logo_data
    ld de,16453
    ld bc,22
    ldir
    ld de,16709
    ld bc,22
    ldir
    ld de,16965
    ld bc,22
    ldir
    ld de,17221
    ld bc,22
    ldir
    ld de,17477
    ld bc,22
    ldir
    ld de,17733
    ld bc,22
    ldir
    ld de,17989
    ld bc,22
    ldir
    ld de,18245
    ld bc,22
    ldir
    ld de,16485
    ld bc,22
    ldir
    ld de,16741
    ld bc,22
    ldir
    ld de,16997
    ld bc,22
    ldir
    ld de,17253
    ld bc,22
    ldir
    ld de,17509
    ld bc,22
    ldir
    ld de,17765
    ld bc,22
    ldir
    ld de,18021
    ld bc,22
    ldir
    ld de,18277
    ld bc,22
    ldir
    ld hl,22597
    ld (hl),70
    ld de,22598
    ld bc,21
    ldir
    ld hl,22629
    ld (hl),70
    ld de,22630
    ld bc,21
    ldir
    ret 
menu_logo_data:
    db 255,252,240,60,63,240,63,240,255,252,255,240,255,252,63,240,255,252,63,240,255,240,255,252
    db 240,60,63,240,63,240,255,252,255,240,255,252,63,240,255,252,63,240,255,240,255,252,240,60
    db 63,240,63,240,255,252,255,240,255,252,63,240,255,252,63,240,255,240,255,252,240,60,63,240
    db 63,240,255,252,255,240,255,252,63,240,255,252,63,240,255,240,240,0,252,60,240,60,240,60
    db 240,0,240,60,240,0,3,192,3,192,240,60,240,60,240,0,252,60,240,60,240,60,240,0
    db 240,60,240,0,3,192,3,192,240,60,240,60,240,0,255,60,240,0,240,60,240,0,240,60
    db 240,0,3,192,3,192,240,60,240,60,240,0,255,60,240,0,240,60,240,0,240,60,240,0
    db 3,192,3,192,240,60,240,60,255,192,243,252,240,0,240,60,255,192,255,240,255,192,3,192
    db 3,192,240,60,255,240,255,192,243,252,240,0,240,60,255,192,255,240,255,192,3,192,3,192
    db 240,60,255,240,240,0,240,252,240,0,240,60,240,0,243,192,240,0,3,192,3,192,240,60
    db 243,192,240,0,240,252,240,0,240,60,240,0,243,192,240,0,3,192,3,192,240,60,243,192
    db 240,0,240,60,240,60,240,60,240,0,240,240,240,0,3,192,3,192,240,60,240,240,240,0
    db 240,60,240,60,240,60,240,0,240,240,240,0,3,192,3,192,240,60,240,240,255,252,240,60
    db 63,240,63,240,240,0,240,60,255,252,63,240,3,192,63,240,240,60,255,252,240,60,63,240
    db 63,240,240,0,240,60,255,252,63,240,3,192,63,240,240,60
collect_mode:
    db 0
collect_left:
    db 0
death_flash:
    db 0
death_hold:
    db 0
hazard_limit:
    push af
    ld a,(collect_mode)
    or a
    jp z,hazard_limit_normal
    pop af
    scf
    ret 
hazard_limit_normal:
    pop af
    jp compare_limit
collect_init:
    ld a,(collect_mode)
    or a
    ret z
    ld a,(stage_limit)
    ld (state),a
    ld a,(level)
    ld l,a
    ld h,0
    add hl,hl
    ld de,collect_ptrs
    add hl,de
    ld e,(hl)
    inc hl
    ld d,(hl)
    ex de,hl
    ld a,(hl)
    inc hl
    ld (collect_left),a
    ld de,collect_ram
    ld bc,33
    ldir
    ret 
collect_pick:
    ld a,(jump)
    or a
    ret nz
    ld a,(fall)
    or a
    ret nz
    call support
    or a
    ret z
    ld hl,collect_ram
pick_loop:
    ld a,(hl)
    cp 255
    ret z
    ld b,a
    ld a,(px)
    cp b
    jp nz,pick_skip
    inc hl
    ld b,(hl)
    ld a,(py)
    cp b
    jp nz,pick_next
    dec hl
    ld (hl),0
    ld a,(collect_left)
    dec a
    ld (collect_left),a
    ld de,150
    call mini_add
    call pickup_sfx
    ret 
pick_skip:
    inc hl
pick_next:
    inc hl
    jp pick_loop
collect_draw:
    ld hl,collect_ram
collect_draw_loop:
    ld a,(hl)
    cp 255
    jp z,collect_status
    ld e,a
    inc hl
    ld a,(hl)
    dec a
    ld d,a
    inc hl
    ld a,e
    or a
    jp z,collect_draw_loop
    push hl
    ld a,145
    call put_cell
    pop hl
    jp collect_draw_loop
collect_status:
    ld hl,collect_msg
    ld de,status_dest
    ld bc,32
    ldir
    ld a,(collect_left)
    or a
    jp nz,collect_status_count
    ld hl,collect_exit_msg
    ld de,status_dest
    ld bc,32
    ldir
    ret 
collect_status_count:
    ld a,(collect_left)
    ld d,23
    ld e,11
    call mini_number
    ret 
collect_msg:
    db 77,65,84,69,82,73,65,76,69,83,58,48,48,48,32,32,32,82,69,67,79,71,69,32
    db 84,79,68,79,83,32,32,32
collect_exit_msg:
    db 84,79,68,79,32,82,69,67,79,71,73,68,79,33,32,86,69,32,65,32,76,65,32,83
    db 65,76,73,68,65,32,32,32
collect_ptrs:
    dw collect0
    dw collect1
    dw collect2
    dw collect3
    dw collect4
    dw collect5
    dw collect6
    dw collect7
    dw collect8
    dw collect9
    dw collect10
    dw collect11
    dw collect12
    dw collect13
    dw collect14
    dw collect15
    dw collect16
    dw collect17
    dw collect18
    dw collect19
    dw collect20
    dw collect21
    dw collect22
    dw collect23
collect0:
    db 6,11,19,29,22,2,22,17,22,18,19,10,22,255,255,255,255,255,255,255,255,255,255,255
    db 255,255,255,255,255,255,255,255,255,255
collect1:
    db 6,16,19,16,16,14,13,2,22,29,22,12,22,255,255,255,255,255,255,255,255,255,255,255
    db 255,255,255,255,255,255,255,255,255,255
collect2:
    db 7,11,19,21,19,21,16,2,22,29,22,16,22,9,16,255,255,255,255,255,255,255,255,255
    db 255,255,255,255,255,255,255,255,255,255
collect3:
    db 7,6,19,11,19,16,19,16,16,11,16,14,13,29,22,255,255,255,255,255,255,255,255,255
    db 255,255,255,255,255,255,255,255,255,255
collect4:
    db 8,6,19,6,16,6,13,4,10,29,22,14,22,2,22,21,22,255,255,255,255,255,255,255
    db 255,255,255,255,255,255,255,255,255,255
collect5:
    db 8,6,19,11,19,21,19,26,19,26,16,6,16,6,13,16,22,255,255,255,255,255,255,255
    db 255,255,255,255,255,255,255,255,255,255
collect6:
    db 9,21,19,16,19,11,19,11,16,21,16,19,13,2,22,29,22,13,22,255,255,255,255,255
    db 255,255,255,255,255,255,255,255,255,255
collect7:
    db 9,16,19,21,16,16,16,11,16,16,13,21,13,14,10,2,22,29,22,255,255,255,255,255
    db 255,255,255,255,255,255,255,255,255,255
collect8:
    db 10,21,19,21,16,21,13,21,10,19,7,2,22,29,22,14,22,22,22,8,22,255,255,255
    db 255,255,255,255,255,255,255,255,255,255
collect9:
    db 10,6,19,11,19,21,19,26,19,26,16,11,16,6,16,24,13,16,22,2,22,255,255,255
    db 255,255,255,255,255,255,255,255,255,255
collect10:
    db 11,6,19,26,19,26,16,6,16,6,13,11,13,16,13,21,13,14,22,2,22,17,19,255
    db 255,255,255,255,255,255,255,255,255,255
collect11:
    db 11,6,19,11,19,16,19,21,19,16,16,11,16,11,13,16,13,14,10,29,22,2,22,255
    db 255,255,255,255,255,255,255,255,255,255
collect12:
    db 12,11,19,11,16,11,13,11,10,29,22,27,10,2,22,25,16,17,22,21,13,21,19,19
    db 10,255,255,255,255,255,255,255,255,255
collect13:
    db 12,6,19,21,19,21,16,11,16,6,16,11,13,21,13,16,10,29,22,13,22,5,10,2
    db 22,255,255,255,255,255,255,255,255,255
collect14:
    db 13,6,19,11,19,16,19,21,19,29,22,2,22,18,22,28,19,9,22,22,22,24,19,5
    db 22,12,22,255,255,255,255,255,255,255
collect15:
    db 13,21,19,11,19,11,16,21,16,21,13,16,13,11,13,11,10,2,22,29,22,16,22,19
    db 10,9,22,255,255,255,255,255,255,255
collect16:
    db 14,6,19,26,19,26,16,6,16,6,13,26,13,26,10,6,10,6,7,16,22,19,7,16
    db 13,2,22,29,22,255,255,255,255,255
collect17:
    db 14,16,19,16,16,21,13,16,13,11,13,6,13,11,10,16,10,21,10,29,22,2,22,6
    db 19,12,22,8,16,255,255,255,255,255
collect18:
    db 15,6,19,11,19,16,16,11,16,16,13,21,13,26,10,21,10,24,7,29,22,23,19,17
    db 22,27,16,2,22,9,22,255,255,255
collect19:
    db 15,6,19,11,19,21,19,26,19,26,16,6,16,6,13,26,13,26,10,21,10,11,10,6
    db 10,16,7,16,22,16,16,255,255,255
collect20:
    db 16,21,19,16,19,11,19,11,16,16,16,21,16,16,13,16,10,27,7,2,22,29,22,27
    db 13,14,7,24,10,13,22,20,22,255
collect21:
    db 16,6,19,16,19,26,19,26,16,16,16,6,16,6,13,11,13,16,13,21,13,26,13,26
    db 10,16,10,11,22,21,22,2,22,255
collect22:
    db 16,6,19,11,19,16,19,26,19,26,16,21,16,16,16,6,16,6,13,11,13,16,13,26
    db 13,26,10,21,10,16,10,14,7,255
collect23:
    db 16,6,19,16,19,26,19,26,16,21,16,16,16,11,16,6,16,11,13,21,13,21,10,16
    db 10,11,10,5,7,2,22,21,22,255
hud_colors:
    ld a,(state)
    cp 240
    ret nc
    ld a,(death_flash)
    cp 1
    ld a,66
    jp nz,hud_lives_red
    ld a,87
hud_lives_red:
    ld (22553),a
    ld (22554),a
    ld (22555),a
    ld (22556),a
    ld (22557),a
    ld (22586),a
    ld a,(time)
    cp 10
    ld a,71
    jp nc,hud_time_ok
    ld a,66
hud_time_ok:
    ld (22573),a
    ld (22574),a
    ld (22575),a
    ret 
draw_death:
    ld a,(death_flash)
    cp 1
    jp nz,death_second
    ld a,241
    jp death_tile
death_second:
    ld a,242
death_tile:
    ld (effect_tile),a
    ld a,(px)
    sub 1
    ld e,a
    ld a,(py)
    sub 2
    ld d,a
    ld a,(effect_tile)
    call put_cell
    ld a,(px)
    sub 0
    ld e,a
    ld a,(py)
    sub 2
    ld d,a
    ld a,(effect_tile)
    call put_cell
    ld a,(px)
    sub 1
    ld e,a
    ld a,(py)
    sub 1
    ld d,a
    ld a,(effect_tile)
    call put_cell
    ld a,(px)
    sub 0
    ld e,a
    ld a,(py)
    sub 1
    ld d,a
    ld a,(effect_tile)
    call put_cell
    ret 
death_fx:
    ld a,1
    ld (death_flash),a
    ld a,35
    ld (audio_period),a
    ld a,17
    ld (audio_step),a
    ld a,10
    ld (audio_left),a
    call death_frame
    ld a,2
    ld (death_flash),a
    call death_frame
    xor a
    ld (death_flash),a
    xor a
    ld (audio_left),a
    call invalidate
    xor a
    out ($fe),a
    ld a,(23672)
    ld (last_frames),a
    ret 
death_frame:
    call compose
    ld hl,death_msg
    ld de,status_dest
    ld bc,32
    ldir
    call present
    call hud_colors
    ld hl,23264
    ld (hl),66
    ld de,23265
    ld bc,31
    ldir
    ld a,18
    ld (death_hold),a
death_wait:
    halt
    call audio_tick
    ld a,(death_flash)
    cp 1
    ld a,0
    jp nz,death_border
    ld a,2
death_border:
    out ($fe),a
    ld a,(death_hold)
    dec a
    ld (death_hold),a
    jp nz,death_wait
    ret 
death_msg:
    db 32,32,32,32,32,32,32,65,67,67,73,68,69,78,84,69,33,32,45,49,32,86,73,68
    db 65,32,32,32,32,32,32,32
final_ending:
    xor a
    ld (audio_left),a
    call clear_end_maps
    ld a,(collect_mode)
    or a
    jp nz,ending_collect
    ld hl,ending_scr0
    jp ending_screen
ending_collect:
    ld hl,ending_scr1
ending_screen:
    call ending_render
    call ending_hide
    call ending_prepare
    ld hl,(score)
    ld a,22
    ld (record_row),a
    call draw_record
    call ending_director_label
    call present
    xor a
    ld (ending_step),a
ending_song:
    ld a,(ending_step)
    ld l,a
    ld h,0
    ld de,ending_notes
    add hl,de
    ld a,(hl)
    ld (audio_period),a
    xor a
    ld (audio_step),a
    ld a,4
    ld (audio_left),a
    ld a,6
    ld (ending_hold),a
ending_note_wait:
    halt
    call audio_tick
    ld a,(ending_hold)
    dec a
    ld (ending_hold),a
    jp nz,ending_note_wait
    ld a,(ending_step)
    inc a
    ld (ending_step),a
    cp 4
    jp nz,ending_song_next
    call ending_animation
ending_song_next:
    ld a,(ending_step)
    cp 8
    jp c,ending_song
    call ending_reveal
    call release_fire
ending_wait:
    halt
    call keys
    ld a,(fire)
    or a
    jp z,ending_wait
    call release_fire
    jp title
clear_end_maps:
    ld hl,new_map
    ld (hl),0
    ld de,new_map
    inc de
    ld bc,767
    ldir
    ld hl,old_map
    ld (hl),0
    ld de,old_map
    inc de
    ld bc,767
    ldir
    ret 
ending_hide:
    ld a,0
    jp ending_punch_color
ending_reveal:
    ld a,70
ending_punch_color:
    ld (23136),a
    ld hl,23136
    ld de,23137
    ld bc,63
    ldir
    ret 
ending_notes:
    db 96,76,64,48,57,48,38,32
ending_step:
    db 0
ending_hold:
    db 0
ending_render:
    ld (ending_map_ptr),hl
    ld hl,0
    ld (ending_cell),hl
ending_tile_loop:
    ld hl,(ending_map_ptr)
    ld a,(hl)
    inc hl
    ld (ending_map_ptr),hl
    ld (ending_id),a
    ld l,a
    ld h,0
    add hl,hl
    add hl,hl
    add hl,hl
    ld de,ending_pixels
    add hl,de
    push hl
    ld hl,(ending_cell)
    add hl,hl
    ld de,cell_lut
    add hl,de
    ld e,(hl)
    inc hl
    ld d,(hl)
    ex de,hl
    pop de
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    inc de
    inc h
    ld a,(de)
    ld (hl),a
    ld a,(ending_id)
    ld l,a
    ld h,0
    ld de,ending_attrs
    add hl,de
    ld a,(hl)
    push af
    ld hl,(ending_cell)
    ld de,22528
    add hl,de
    pop af
    ld (hl),a
    ld hl,(ending_cell)
    inc hl
    ld (ending_cell),hl
    ld a,h
    cp 3
    jp c,ending_tile_loop
    ret 
ending_cell:
    db 0,0
ending_map_ptr:
    db 0,0
ending_id:
    db 0
ending_prepare:
    ld a,(collect_mode)
    or a
    jp nz,ending_home_prepare
    ld a,6
    jp ending_window_color
ending_home_prepare:
    xor a
    ld (22963),a
    ld (22995),a
    ld (23027),a
    ld (22870),a
    ld hl,22870
    ld de,22871
    ld bc,3
    ldir
    ld (22901),a
    ld hl,22901
    ld de,22902
    ld bc,6
    ldir
    ret 
ending_animation:
    ld a,(collect_mode)
    or a
    jp nz,ending_home_enter
    ld a,70
    jp ending_window_color
ending_home_enter:
    xor a
    ld (23011),a
    ld (23012),a
    ld (23043),a
    ld (23044),a
    ld a,70
    ld (22963),a
    ld a,69
    ld (22995),a
    ld a,71
    ld (23027),a
    ld a,70
    ld (22870),a
    ld hl,22870
    ld de,22871
    ld bc,3
    ldir
    ld a,69
    ld (22901),a
    ld hl,22901
    ld de,22902
    ld bc,6
    ldir
    ret 
ending_window_color:
    ld (22731),a
    ld hl,22731
    ld de,22732
    ld bc,9
    ldir
    ld (22795),a
    ld hl,22795
    ld de,22796
    ld bc,9
    ldir
    ld (22859),a
    ld hl,22859
    ld de,22860
    ld bc,9
    ldir
    ld (22923),a
    ld hl,22923
    ld de,22924
    ld bc,9
    ldir
    ld (22987),a
    ld hl,22987
    ld de,22988
    ld bc,9
    ldir
    ret 
ending_director_label:
    ld a,(selected)
    ld b,a
    ld a,(god)
    or b
    ret z
    ld hl,ending_director_text
    ld de,26720
    ld bc,32
    ldir
    ret 
ending_director_text:
    db 32,32,32,32,70,73,78,65,76,32,45,32,80,82,85,69,66,65,32,68,73,82,69,67
    db 84,79,82,32,32,32,32,32
state:
    db 0
carry:
    db 0
fire_edge:
    db 0
latch:
    db 0
jump:
    db 0
fall:
    db 0
grace:
    db 0
subtime:
    db 0
motion:
    db 0
pending:
    db 0
curing:
    db 0
drop:
    db 0
score:
    db 0
score_hi:
    db 0
time:
    db 0
lives:
    db 0
px:
    db 0
py:
    db 0
cx:
    db 0
dir:
    db 0
joymode:
    db 0
dx:
    db 0
dy:
    db 0
fire:
    db 0
escape:
    db 0
last_frames:
    db 0
elapsed:
    db 0
up_latch:
    db 0
ty:
    db 0
tx:
    db 0
kind:
    db 0
col:
    db 0
pose:
    db 0
hook_row:
    db 0
wire_row:
    db 0
impact:
    db 0
impact_x:
    db 0
impact_y:
    db 0
effect_tile:
    db 0
hazard_tick:
    db 0
boss_cd:
    db 0
boss_x:
    db 0
boss_dir:
    db 0
brick_phase:
    db 0
brick_x:
    db 0
brick_y:
    db 0
audio_left:
    db 0
audio_period:
    db 0
audio_step:
    db 0
level:
    db 0
saved_score:
    db 0
saved_score_hi:
    db 0
saved_lives:
    db 0
cached_state:
    db 0
cached_level:
    db 0
patch_stage:
    db 0
defensive:
    db 0
def_cd:
    db 0
boss_stun:
    db 0
auto_changed:
    db 0
peon_x:
    db 0
peon_dir:
    db 0
peon_cd:
    db 0
peon_stun:
    db 0
actor_x:
    db 0
actor_y:
    db 0
actor_pose:
    db 0
defense_y:
    db 0
facing:
    db 0
down_latch:
    db 0
down_edge:
    db 0
jump_edge:
    db 0
contact_row:
    db 0
spark_tick:
    db 0
spark_x:
    db 0
spark_dir:
    db 0
spark_wait:
    db 0
flame_x:
    db 0
alien_tick:
    db 0
ufo_x:
    db 0
ufo_active:
    db 0
ufo_fired:
    db 0
shot_active:
    db 0
shot_x:
    db 0
shot_y:
    db 0
jump_origin:
    db 0
jump_tick:
    db 0
jump_shift:
    db 0
jump_height:
    db 0
fall_origin:
    db 0
shift_bank:
    db 0
phase_units:
    db 0
god:
    db 0
selected:
    db 0
peon_next:
    db 0
title_code:
    db 0
title_down:
    db 0
stage_limit:
    db 0
exit_x:
    db 0
exit_y:
    db 0
start_x:
    db 0
sx:
    db 0
sy:
    db 0
lift_x:
    db 0
lift_top:
    db 0
lift_bottom:
    db 0
lift_y:
    db 0
lift_dir:
    db 0
lift_tick:
    db 0
lift_wait:
    db 0
lift_rider:
    db 0
msg_stock:
    db 80,65,78,69,76,58,32,86,69,32,65,76,32,65,76,77,65,67,69,78,32,32,32,32
    db 32,32,32,32,32,32,32,32
msg_panel:
    db 80,65,78,69,76,58,32,86,69,32,65,32,76,65,32,77,65,82,67,65,32,32,32,32
    db 32,32,32,32,32,32,32,32
msg_concrete:
    db 72,79,82,77,73,71,79,78,58,32,65,66,65,74,79,32,69,78,32,77,65,82,67,65
    db 32,32,32,32,32,32,32,32
msg_slab:
    db 70,79,82,74,65,68,79,58,32,65,66,65,74,79,32,69,78,32,77,65,82,67,65,32
    db 32,32,32,32,32,32,32,32
msg_exit:
    db 83,85,66,69,32,89,32,65,76,67,65,78,90,65,32,76,65,32,83,65,76,73,68,65
    db 32,32,32,32,32,32,32,32
msg_drop:
    db 66,65,74,65,78,68,79,32,67,65,82,71,65,46,46,46,32,32,32,32,32,32,32,32
    db 32,32,32,32,32,32,32,32
msg_cure:
    db 72,79,82,77,73,71,79,78,32,70,82,65,71,85,65,78,68,79,46,46,46,32,32,32
    db 32,32,32,32,32,32,32,32
level_info:
    dw info0
    dw info1
    dw info2
    dw info3
    dw info4
    dw info5
    dw info6
    dw info7
    dw info8
    dw info9
    dw info10
    dw info11
    dw info12
    dw info13
    dw info14
    dw info15
    dw info16
    dw info17
    dw info18
    dw info19
    dw info20
    dw info21
    dw info22
    dw info23
info0:
    db 6,16,19,3,0,0,0
info1:
    db 9,16,13,28,0,0,0
info2:
    db 12,11,16,3,0,0,0
info3:
    db 18,16,13,28,0,0,0
info4:
    db 12,6,10,3,0,0,0
info5:
    db 24,26,13,28,0,0,0
info6:
    db 18,21,13,3,0,0,0
info7:
    db 21,16,10,28,0,0,0
info8:
    db 15,21,7,3,0,0,0
info9:
    db 24,26,13,28,0,0,0
info10:
    db 27,26,13,3,0,0,0
info11:
    db 27,16,10,28,0,0,0
info12:
    db 15,16,10,3,29,10,22
info13:
    db 24,21,10,28,3,10,22
info14:
    db 15,26,19,3,0,0,0
info15:
    db 27,21,10,28,3,10,22
info16:
    db 30,26,7,3,29,7,22
info17:
    db 30,26,10,28,3,10,22
info18:
    db 27,26,7,3,29,7,22
info19:
    db 39,21,7,28,3,7,22
info20:
    db 27,16,7,3,29,7,22
info21:
    db 42,6,10,28,3,10,22
info22:
    db 48,16,7,3,29,7,22
info23:
    db 42,16,7,28,3,7,22
module_ptrs:
    dw modules0
    dw modules1
    dw modules2
    dw modules3
    dw modules4
    dw modules5
    dw modules6
    dw modules7
    dw modules8
    dw modules9
    dw modules10
    dw modules11
    dw modules12
    dw modules13
    dw modules14
    dw modules15
    dw modules16
    dw modules17
    dw modules18
    dw modules19
    dw modules20
    dw modules21
    dw modules22
    dw modules23
modules0:
    db 11,22,2,22,16,22,2,22
modules1:
    db 16,22,29,22,16,19,14,19,16,16,14,19
modules2:
    db 11,22,2,22,21,22,2,22,21,19,2,22,11,19,2,22
modules3:
    db 6,22,29,22,11,22,29,22,16,22,29,22,16,19,4,19,11,19,4,19,16,16,18,16
modules4:
    db 6,22,2,22,6,19,8,19,6,16,8,19,6,13,8,13
modules5:
    db 6,22,29,22,11,22,29,22,21,22,29,22,26,22,29,22,26,19,29,22,6,19,29,22
    db 6,16,28,16,26,16,28,16
modules6:
    db 21,22,2,22,16,22,2,22,11,22,2,22,11,19,23,19,21,19,23,19,21,16,9,16
modules7:
    db 16,22,29,22,21,19,9,19,16,19,9,19,11,19,9,19,16,16,9,19,21,16,9,19
    db 16,13,14,13
modules8:
    db 21,22,2,22,21,19,2,22,21,16,19,16,21,13,23,13,21,10,23,13
modules9:
    db 6,22,29,22,11,22,29,22,21,22,29,22,26,22,29,22,26,19,4,19,11,19,4,19
    db 6,19,4,19,26,16,28,16
modules10:
    db 6,22,2,22,26,22,2,22,26,19,28,19,6,19,28,19,6,16,28,19,11,16,28,19
    db 16,16,28,19,21,16,28,19,26,16,28,19
modules11:
    db 6,22,29,22,11,22,29,22,16,22,29,22,21,22,29,22,16,19,29,22,11,19,29,22
    db 11,16,18,16,16,16,18,16,16,13,9,13
modules12:
    db 11,22,2,22,11,19,13,19,11,16,9,16,11,13,9,16,16,13,9,16
modules13:
    db 6,22,29,22,21,22,29,22,21,19,4,19,11,19,4,19,6,19,4,19,11,16,4,19
    db 21,16,4,19,21,13,9,13
modules14:
    db 6,22,2,22,11,22,2,22,16,22,2,22,21,22,2,22,26,22,2,22
modules15:
    db 21,22,29,22,11,22,29,22,11,19,9,19,21,19,9,19,21,16,23,16,16,16,23,16
    db 11,16,23,16,11,13,23,16,21,13,23,16
modules16:
    db 6,22,2,22,26,22,2,22,26,19,28,19,6,19,28,19,6,16,28,19,26,16,28,19
    db 26,13,28,13,6,13,28,13,6,10,4,10,26,10,4,10
modules17:
    db 16,22,29,22,16,19,29,22,21,16,23,16,16,16,23,16,11,16,23,16,6,16,23,16
    db 11,13,4,13,16,13,4,13,21,13,4,13,26,13,4,13
modules18:
    db 6,22,2,22,11,22,2,22,16,19,18,19,11,19,18,19,16,16,9,16,21,16,9,16
    db 26,13,9,16,21,13,9,16,26,10,19,10
modules19:
    db 6,22,29,22,11,22,29,22,21,22,29,22,26,22,29,22,26,19,4,19,6,19,4,19
    db 6,16,4,19,26,16,4,19,26,13,4,13,21,13,4,13,11,13,4,13,6,13,4,13
    db 21,10,28,10
modules20:
    db 21,22,2,22,16,22,2,22,11,22,2,22,11,19,2,22,16,19,2,22,21,19,2,22
    db 16,16,9,16,16,13,18,13,16,10,18,13
modules21:
    db 6,22,29,22,16,22,29,22,26,22,29,22,26,19,4,19,16,19,4,19,6,19,4,19
    db 6,16,28,16,11,16,28,16,16,16,28,16,21,16,28,16,26,16,28,16,26,13,28,16
    db 16,13,28,16,6,13,28,16
modules22:
    db 6,22,2,22,11,22,2,22,16,22,2,22,26,22,2,22,26,19,28,19,21,19,28,19
    db 16,19,28,19,6,19,28,19,6,16,28,19,11,16,28,19,16,16,28,19,26,16,28,19
    db 26,13,28,13,21,13,28,13,16,13,28,13,16,10,14,10
modules23:
    db 6,22,29,22,16,22,29,22,26,22,29,22,26,19,29,22,21,19,29,22,16,19,29,22
    db 11,19,29,22,6,19,29,22,11,16,28,16,21,16,28,16,21,13,9,13,16,13,9,13
    db 11,13,9,13,16,10,9,13
time_table:
    db 104,118,132,158,136,186,164,178,156,194,208,210,164,202,168,218,232,234,224,250,228,250,250,250
peon_start:
    db 11,16,11,6,6,6,21,16,21,6,6,6,11,6,6,21,6,16,6,6,21,6,6,6
cell_lut:
    db 0,64,1,64,2,64,3,64,4,64,5,64,6,64,7,64,8,64,9,64,10,64,11,64
    db 12,64,13,64,14,64,15,64,16,64,17,64,18,64,19,64,20,64,21,64,22,64,23,64
    db 24,64,25,64,26,64,27,64,28,64,29,64,30,64,31,64,32,64,33,64,34,64,35,64
    db 36,64,37,64,38,64,39,64,40,64,41,64,42,64,43,64,44,64,45,64,46,64,47,64
    db 48,64,49,64,50,64,51,64,52,64,53,64,54,64,55,64,56,64,57,64,58,64,59,64
    db 60,64,61,64,62,64,63,64,64,64,65,64,66,64,67,64,68,64,69,64,70,64,71,64
    db 72,64,73,64,74,64,75,64,76,64,77,64,78,64,79,64,80,64,81,64,82,64,83,64
    db 84,64,85,64,86,64,87,64,88,64,89,64,90,64,91,64,92,64,93,64,94,64,95,64
    db 96,64,97,64,98,64,99,64,100,64,101,64,102,64,103,64,104,64,105,64,106,64,107,64
    db 108,64,109,64,110,64,111,64,112,64,113,64,114,64,115,64,116,64,117,64,118,64,119,64
    db 120,64,121,64,122,64,123,64,124,64,125,64,126,64,127,64,128,64,129,64,130,64,131,64
    db 132,64,133,64,134,64,135,64,136,64,137,64,138,64,139,64,140,64,141,64,142,64,143,64
    db 144,64,145,64,146,64,147,64,148,64,149,64,150,64,151,64,152,64,153,64,154,64,155,64
    db 156,64,157,64,158,64,159,64,160,64,161,64,162,64,163,64,164,64,165,64,166,64,167,64
    db 168,64,169,64,170,64,171,64,172,64,173,64,174,64,175,64,176,64,177,64,178,64,179,64
    db 180,64,181,64,182,64,183,64,184,64,185,64,186,64,187,64,188,64,189,64,190,64,191,64
    db 192,64,193,64,194,64,195,64,196,64,197,64,198,64,199,64,200,64,201,64,202,64,203,64
    db 204,64,205,64,206,64,207,64,208,64,209,64,210,64,211,64,212,64,213,64,214,64,215,64
    db 216,64,217,64,218,64,219,64,220,64,221,64,222,64,223,64,224,64,225,64,226,64,227,64
    db 228,64,229,64,230,64,231,64,232,64,233,64,234,64,235,64,236,64,237,64,238,64,239,64
    db 240,64,241,64,242,64,243,64,244,64,245,64,246,64,247,64,248,64,249,64,250,64,251,64
    db 252,64,253,64,254,64,255,64,0,72,1,72,2,72,3,72,4,72,5,72,6,72,7,72
    db 8,72,9,72,10,72,11,72,12,72,13,72,14,72,15,72,16,72,17,72,18,72,19,72
    db 20,72,21,72,22,72,23,72,24,72,25,72,26,72,27,72,28,72,29,72,30,72,31,72
    db 32,72,33,72,34,72,35,72,36,72,37,72,38,72,39,72,40,72,41,72,42,72,43,72
    db 44,72,45,72,46,72,47,72,48,72,49,72,50,72,51,72,52,72,53,72,54,72,55,72
    db 56,72,57,72,58,72,59,72,60,72,61,72,62,72,63,72,64,72,65,72,66,72,67,72
    db 68,72,69,72,70,72,71,72,72,72,73,72,74,72,75,72,76,72,77,72,78,72,79,72
    db 80,72,81,72,82,72,83,72,84,72,85,72,86,72,87,72,88,72,89,72,90,72,91,72
    db 92,72,93,72,94,72,95,72,96,72,97,72,98,72,99,72,100,72,101,72,102,72,103,72
    db 104,72,105,72,106,72,107,72,108,72,109,72,110,72,111,72,112,72,113,72,114,72,115,72
    db 116,72,117,72,118,72,119,72,120,72,121,72,122,72,123,72,124,72,125,72,126,72,127,72
    db 128,72,129,72,130,72,131,72,132,72,133,72,134,72,135,72,136,72,137,72,138,72,139,72
    db 140,72,141,72,142,72,143,72,144,72,145,72,146,72,147,72,148,72,149,72,150,72,151,72
    db 152,72,153,72,154,72,155,72,156,72,157,72,158,72,159,72,160,72,161,72,162,72,163,72
    db 164,72,165,72,166,72,167,72,168,72,169,72,170,72,171,72,172,72,173,72,174,72,175,72
    db 176,72,177,72,178,72,179,72,180,72,181,72,182,72,183,72,184,72,185,72,186,72,187,72
    db 188,72,189,72,190,72,191,72,192,72,193,72,194,72,195,72,196,72,197,72,198,72,199,72
    db 200,72,201,72,202,72,203,72,204,72,205,72,206,72,207,72,208,72,209,72,210,72,211,72
    db 212,72,213,72,214,72,215,72,216,72,217,72,218,72,219,72,220,72,221,72,222,72,223,72
    db 224,72,225,72,226,72,227,72,228,72,229,72,230,72,231,72,232,72,233,72,234,72,235,72
    db 236,72,237,72,238,72,239,72,240,72,241,72,242,72,243,72,244,72,245,72,246,72,247,72
    db 248,72,249,72,250,72,251,72,252,72,253,72,254,72,255,72,0,80,1,80,2,80,3,80
    db 4,80,5,80,6,80,7,80,8,80,9,80,10,80,11,80,12,80,13,80,14,80,15,80
    db 16,80,17,80,18,80,19,80,20,80,21,80,22,80,23,80,24,80,25,80,26,80,27,80
    db 28,80,29,80,30,80,31,80,32,80,33,80,34,80,35,80,36,80,37,80,38,80,39,80
    db 40,80,41,80,42,80,43,80,44,80,45,80,46,80,47,80,48,80,49,80,50,80,51,80
    db 52,80,53,80,54,80,55,80,56,80,57,80,58,80,59,80,60,80,61,80,62,80,63,80
    db 64,80,65,80,66,80,67,80,68,80,69,80,70,80,71,80,72,80,73,80,74,80,75,80
    db 76,80,77,80,78,80,79,80,80,80,81,80,82,80,83,80,84,80,85,80,86,80,87,80
    db 88,80,89,80,90,80,91,80,92,80,93,80,94,80,95,80,96,80,97,80,98,80,99,80
    db 100,80,101,80,102,80,103,80,104,80,105,80,106,80,107,80,108,80,109,80,110,80,111,80
    db 112,80,113,80,114,80,115,80,116,80,117,80,118,80,119,80,120,80,121,80,122,80,123,80
    db 124,80,125,80,126,80,127,80,128,80,129,80,130,80,131,80,132,80,133,80,134,80,135,80
    db 136,80,137,80,138,80,139,80,140,80,141,80,142,80,143,80,144,80,145,80,146,80,147,80
    db 148,80,149,80,150,80,151,80,152,80,153,80,154,80,155,80,156,80,157,80,158,80,159,80
    db 160,80,161,80,162,80,163,80,164,80,165,80,166,80,167,80,168,80,169,80,170,80,171,80
    db 172,80,173,80,174,80,175,80,176,80,177,80,178,80,179,80,180,80,181,80,182,80,183,80
    db 184,80,185,80,186,80,187,80,188,80,189,80,190,80,191,80,192,80,193,80,194,80,195,80
    db 196,80,197,80,198,80,199,80,200,80,201,80,202,80,203,80,204,80,205,80,206,80,207,80
    db 208,80,209,80,210,80,211,80,212,80,213,80,214,80,215,80,216,80,217,80,218,80,219,80
    db 220,80,221,80,222,80,223,80,224,80,225,80,226,80,227,80,228,80,229,80,230,80,231,80
    db 232,80,233,80,234,80,235,80,236,80,237,80,238,80,239,80,240,80,241,80,242,80,243,80
    db 244,80,245,80,246,80,247,80,248,80,249,80,250,80,251,80,252,80,253,80,254,80,255,80
glyphs:
    db 0,0,0,0,0,0,0,0,0,7,7,7,31,7,7,7,0,224,224,224,248,160,224,224
    db 31,31,31,7,0,0,0,7,252,252,224,224,0,0,0,112,0,7,7,7,31,7,7,7
    db 0,224,224,224,248,160,224,224,31,31,31,7,0,0,0,30,252,252,224,224,0,0,0,60
    db 0,7,7,7,31,7,7,7,0,224,224,224,248,160,224,224,31,31,31,7,0,0,0,1
    db 252,252,224,224,0,0,120,192,0,7,7,7,31,7,15,15,0,224,224,224,248,184,248,248
    db 15,15,15,7,0,0,0,15,248,248,224,192,0,0,56,0,0,7,7,7,31,7,7,7
    db 0,224,224,224,248,160,255,255,7,7,7,7,0,0,0,7,254,254,224,224,0,0,0,112
    db 0,7,7,7,31,7,15,15,0,224,224,224,248,184,248,248,15,15,15,7,0,0,0,15
    db 248,248,224,192,0,0,56,0,63,63,63,255,255,63,63,63,252,252,252,255,255,252,252,252
    db 63,63,63,255,255,63,63,63,252,252,252,255,255,252,252,252,15,15,15,15,15,15,15,15
    db 192,192,192,192,192,192,192,192,15,15,15,15,15,15,15,15,0,0,0,0,0,0,0,0
    db 24,24,24,24,24,0,24,0,108,108,72,0,0,0,0,0,108,108,254,108,254,108,108,0
    db 24,126,216,124,54,252,24,0,198,204,24,48,96,204,140,0,112,216,112,236,198,204,118,0
    db 24,24,48,0,0,0,0,0,12,24,48,48,48,24,12,0,96,48,24,24,24,48,96,0
    db 0,108,56,254,56,108,0,0,0,24,24,126,24,24,0,0,0,0,0,0,24,24,48,0
    db 0,0,0,124,0,0,0,0,0,0,0,0,0,24,24,0,6,12,12,24,48,96,192,0
    db 124,198,206,214,230,198,124,0,24,56,24,24,24,24,126,0,124,198,6,28,112,192,254,0
    db 252,6,6,60,6,6,252,0,12,28,60,108,254,12,12,0,254,192,192,252,6,198,124,0
    db 60,96,192,252,198,198,124,0,254,6,12,24,48,48,48,0,124,198,198,124,198,198,124,0
    db 124,198,198,126,6,12,120,0,0,24,24,0,24,24,0,0,0,24,24,0,24,24,48,0
    db 12,24,48,96,48,24,12,0,0,0,126,0,126,0,0,0,96,48,24,12,24,48,96,0
    db 124,198,6,28,24,0,24,0,124,198,222,214,222,192,124,0,56,108,198,198,254,198,198,0
    db 252,198,198,252,198,198,252,0,124,198,192,192,192,198,124,0,248,204,198,198,198,204,248,0
    db 254,192,192,248,192,192,254,0,254,192,192,248,192,192,192,0,124,198,192,222,198,198,126,0
    db 198,198,198,254,198,198,198,0,124,24,24,24,24,24,124,0,30,6,6,6,198,198,124,0
    db 198,204,216,240,216,204,198,0,192,192,192,192,192,192,254,0,198,238,254,214,198,198,198,0
    db 198,230,246,222,206,198,198,0,124,198,198,198,198,198,124,0,252,198,198,252,192,192,192,0
    db 124,198,198,198,214,204,118,0,252,198,198,252,216,204,198,0,126,192,192,124,6,6,252,0
    db 254,24,24,24,24,24,24,0,198,198,198,198,198,198,124,0,198,198,198,198,108,108,56,0
    db 198,198,198,214,254,238,198,0,198,108,56,56,56,108,198,0,198,198,108,56,24,24,24,0
    db 254,6,12,24,48,96,254,0,60,48,48,48,48,48,60,0,192,96,96,48,24,12,6,0
    db 120,24,24,24,24,24,120,0,16,56,108,198,0,0,0,0,0,0,0,0,0,0,254,0
    db 192,192,192,192,192,192,192,192,12,12,12,12,0,0,12,12,48,48,48,48,0,0,48,48
    db 12,12,12,0,0,12,12,12,48,48,48,0,0,48,48,48,255,129,66,36,24,36,66,129
    db 0,0,0,0,0,255,255,255,255,255,0,0,0,0,0,0,255,255,0,0,0,0,0,0
    db 24,24,31,31,24,24,24,31,24,24,248,248,24,24,24,248,31,24,24,24,31,31,24,24
    db 248,24,24,24,248,248,24,24,48,56,52,50,49,48,48,48,12,12,12,12,140,76,44,28
    db 48,48,48,48,49,54,56,48,12,28,108,140,12,12,12,12,0,0,255,255,64,32,16,8
    db 0,0,255,255,2,4,4,8,8,4,2,1,255,255,0,0,16,32,32,64,255,255,0,0
    db 0,14,14,63,63,63,63,63,0,56,56,252,252,252,252,252,1,1,1,1,1,1,1,1
    db 128,128,128,128,128,128,128,128,204,128,0,0,128,128,0,0,205,1,0,0,1,1,0,0
    db 128,128,0,0,128,128,0,204,1,1,0,0,1,1,0,204,0,0,0,0,31,31,15,15
    db 0,0,0,0,248,248,240,240,15,15,15,15,15,0,0,0,240,240,240,240,240,0,0,0
    db 0,0,0,0,15,15,15,15,0,0,0,0,240,240,240,240,15,63,63,7,7,7,0,0
    db 240,252,252,224,224,224,0,0,255,129,165,153,129,255,0,0,255,255,255,255,255,255,255,255
    db 255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,170,85,0,0,0,0
    db 60,36,36,36,36,36,36,60,66,126,66,66,126,66,66,66,129,195,165,153,153,165,195,129
    db 255,129,165,153,165,129,255,0,24,24,24,24,24,24,24,24,24,24,24,24,60,36,60,0
    db 0,0,0,0,129,66,36,24,0,0,126,0,126,0,126,0,126,66,90,90,90,66,126,0
    db 60,126,255,126,60,24,0,0,24,60,126,126,126,60,24,0,60,126,255,60,42,60,24,0
    db 60,126,219,126,60,36,102,0,24,24,24,24,24,0,24,0,0,0,126,66,126,66,126,0
    db 129,36,24,90,24,36,129,0,0,129,36,0,36,129,0,0,0,7,7,7,31,5,7,7
    db 0,224,224,224,248,224,224,224,63,63,7,7,0,0,0,14,248,248,248,224,0,0,0,224
    db 0,7,7,7,31,5,7,7,0,224,224,224,248,224,224,224,63,63,7,7,0,0,0,60
    db 248,248,248,224,0,0,0,120,0,7,7,7,31,5,7,7,0,224,224,224,248,224,224,224
    db 63,63,7,7,0,0,30,3,248,248,248,224,0,0,0,128,0,7,7,7,31,5,255,255
    db 0,224,224,224,248,224,224,224,127,127,7,7,0,0,0,14,224,224,224,224,0,0,0,224
    db 0,7,7,7,31,29,31,31,0,224,224,224,248,224,240,240,31,31,7,3,0,0,28,0
    db 240,240,240,224,0,0,0,240,0,7,7,7,31,29,31,31,0,224,224,224,248,224,240,240
    db 31,31,7,3,0,0,28,0,240,240,240,224,0,0,0,240,0,15,15,15,31,7,7,7
    db 0,224,224,224,248,208,240,224,7,6,7,7,6,6,6,6,254,178,254,242,126,96,96,96
    db 0,7,7,7,31,11,15,7,0,240,240,240,248,224,224,224,127,77,127,79,126,6,6,6
    db 224,96,224,224,96,96,96,96,0,15,15,15,31,7,7,7,0,224,224,224,248,208,240,224
    db 7,6,7,7,4,12,8,24,254,178,254,242,126,56,28,8,0,7,7,7,31,11,15,7
    db 0,240,240,240,248,224,224,224,127,77,127,79,126,28,56,16,224,96,224,224,32,48,16,24
    db 0,15,15,15,31,7,7,7,0,224,224,224,248,208,240,224,7,6,7,7,2,3,1,1
    db 254,178,254,242,126,192,192,128,0,7,7,7,31,11,15,7,0,240,240,240,248,224,224,224
    db 127,77,127,79,126,3,3,1,224,96,224,224,64,192,128,128,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,63,63,63,127,0,30,30,30,254,252,252,254
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,120,120,120,127,63,63,127
    db 0,0,0,0,252,252,252,254,7,6,7,7,15,7,7,7,224,224,224,224,248,208,240,255
    db 7,6,7,7,4,12,8,24,225,191,225,255,112,56,28,8,7,7,7,7,31,11,15,255
    db 224,96,224,224,240,224,224,224,135,253,135,255,14,28,56,16,224,96,224,224,32,48,16,24
    db 7,6,7,7,15,7,7,7,224,224,224,224,248,208,240,255,7,6,7,7,2,3,1,1
    db 225,191,225,255,96,192,192,128,7,7,7,7,31,11,15,255,224,96,224,224,240,224,224,224
    db 135,253,135,255,6,3,3,1,224,96,224,224,64,192,128,128,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,63,63,63,127,0,30,30,30,254,252,252,254
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,120,120,120,127,63,63,127
    db 0,0,0,0,252,252,252,254,0,36,24,126,60,24,36,0,0,66,36,24,126,24,66,0
    db 16,48,52,126,90,126,102,60,8,40,44,126,90,126,102,60,0,24,60,126,255,90,60,0
    db 24,24,24,24,24,24,24,24,129,66,36,255,255,36,66,129,36,129,24,90,90,24,129,36
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
attrs:
    db 0,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70
    db 70,70,70,70,70,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71
    db 71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71
    db 71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71
    db 71,71,71,71,71,69,71,71,71,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70
    db 70,70,70,70,70,71,71,71,71,70,70,70,70,67,71,71,71,71,70,70,70,70,71,70
    db 68,70,68,70,70,71,69,66,66,70,71,70,70,70,70,70,70,70,70,70,70,70,70,70
    db 70,70,70,70,70,70,70,70,70,70,70,71,71,71,71,71,71,71,71,71,71,71,71,71
    db 71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,71,69,69,69,69,69
    db 69,69,69,69,69,69,69,69,69,69,69,69,69,69,69,69,69,69,69,70,71,66,70,69
    db 70,66,66,70,70,70,70,70,70,70,70,70,70,70,70
jump_arc:
    db 5,9,13,16,19,21,23,24,24,23,21,19,16,13,9,5,0
shift_ptrs:
    dw shift_0_0
    dw shift_0_1
    dw shift_0_2
    dw shift_0_3
    dw shift_0_4
    dw shift_0_5
    dw shift_0_6
    dw shift_0_7
    dw shift_1_0
    dw shift_1_1
    dw shift_1_2
    dw shift_1_3
    dw shift_1_4
    dw shift_1_5
    dw shift_1_6
    dw shift_1_7
    dw shift_2_0
    dw shift_2_1
    dw shift_2_2
    dw shift_2_3
    dw shift_2_4
    dw shift_2_5
    dw shift_2_6
    dw shift_2_7
    dw shift_3_0
    dw shift_3_1
    dw shift_3_2
    dw shift_3_3
    dw shift_3_4
    dw shift_3_5
    dw shift_3_6
    dw shift_3_7
shift_0_0:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7,7,7,31,7,15,15
    db 0,224,224,224,248,184,248,248,15,15,15,7,0,0,0,15,248,248,224,192,0,0,56,0
shift_0_1:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7,7,7,31,7,15,15,15
    db 224,224,224,248,184,248,248,248,15,15,7,0,0,0,15,0,248,224,192,0,0,56,0,0
shift_0_2:
    db 0,0,0,0,0,0,0,7,0,0,0,0,0,0,0,224,7,7,31,7,15,15,15,15
    db 224,224,248,184,248,248,248,248,15,7,0,0,0,15,0,0,224,192,0,0,56,0,0,0
shift_0_3:
    db 0,0,0,0,0,0,7,7,0,0,0,0,0,0,224,224,7,31,7,15,15,15,15,15
    db 224,248,184,248,248,248,248,224,7,0,0,0,15,0,0,0,192,0,0,56,0,0,0,0
shift_0_4:
    db 0,0,0,0,0,7,7,7,0,0,0,0,0,224,224,224,31,7,15,15,15,15,15,7
    db 248,184,248,248,248,248,224,192,0,0,0,15,0,0,0,0,0,0,56,0,0,0,0,0
shift_0_5:
    db 0,0,0,0,7,7,7,31,0,0,0,0,224,224,224,248,7,15,15,15,15,15,7,0
    db 184,248,248,248,248,224,192,0,0,0,15,0,0,0,0,0,0,56,0,0,0,0,0,0
shift_0_6:
    db 0,0,0,7,7,7,31,7,0,0,0,224,224,224,248,184,15,15,15,15,15,7,0,0
    db 248,248,248,248,224,192,0,0,0,15,0,0,0,0,0,0,56,0,0,0,0,0,0,0
shift_0_7:
    db 0,0,7,7,7,31,7,15,0,0,224,224,224,248,184,248,15,15,15,15,7,0,0,0
    db 248,248,248,224,192,0,0,56,15,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
shift_1_0:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7,7,7,31,29,31,31
    db 0,224,224,224,248,224,240,240,31,31,7,3,0,0,28,0,240,240,240,224,0,0,0,240
shift_1_1:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7,7,7,31,29,31,31,31
    db 224,224,224,248,224,240,240,240,31,7,3,0,0,28,0,0,240,240,224,0,0,0,240,0
shift_1_2:
    db 0,0,0,0,0,0,0,7,0,0,0,0,0,0,0,224,7,7,31,29,31,31,31,31
    db 224,224,248,224,240,240,240,240,7,3,0,0,28,0,0,0,240,224,0,0,0,240,0,0
shift_1_3:
    db 0,0,0,0,0,0,7,7,0,0,0,0,0,0,224,224,7,31,29,31,31,31,31,7
    db 224,248,224,240,240,240,240,240,3,0,0,28,0,0,0,0,224,0,0,0,240,0,0,0
shift_1_4:
    db 0,0,0,0,0,7,7,7,0,0,0,0,0,224,224,224,31,29,31,31,31,31,7,3
    db 248,224,240,240,240,240,240,224,0,0,28,0,0,0,0,0,0,0,0,240,0,0,0,0
shift_1_5:
    db 0,0,0,0,7,7,7,31,0,0,0,0,224,224,224,248,29,31,31,31,31,7,3,0
    db 224,240,240,240,240,240,224,0,0,28,0,0,0,0,0,0,0,0,240,0,0,0,0,0
shift_1_6:
    db 0,0,0,7,7,7,31,29,0,0,0,224,224,224,248,224,31,31,31,31,7,3,0,0
    db 240,240,240,240,240,224,0,0,28,0,0,0,0,0,0,0,0,240,0,0,0,0,0,0
shift_1_7:
    db 0,0,7,7,7,31,29,31,0,0,224,224,224,248,224,240,31,31,31,7,3,0,0,28
    db 240,240,240,240,224,0,0,0,0,0,0,0,0,0,0,0,240,0,0,0,0,0,0,0
shift_2_0:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7,7,7,31,7,7,7
    db 0,224,224,224,248,160,255,255,7,7,7,7,0,0,0,7,254,254,224,224,0,0,0,112
shift_2_1:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7,7,7,31,7,7,7,7
    db 224,224,224,248,160,255,255,254,7,7,7,0,0,0,7,0,254,224,224,0,0,0,112,0
shift_2_2:
    db 0,0,0,0,0,0,0,7,0,0,0,0,0,0,0,224,7,7,31,7,7,7,7,7
    db 224,224,248,160,255,255,254,254,7,7,0,0,0,7,0,0,224,224,0,0,0,112,0,0
shift_2_3:
    db 0,0,0,0,0,0,7,7,0,0,0,0,0,0,224,224,7,31,7,7,7,7,7,7
    db 224,248,160,255,255,254,254,224,7,0,0,0,7,0,0,0,224,0,0,0,112,0,0,0
shift_2_4:
    db 0,0,0,0,0,7,7,7,0,0,0,0,0,224,224,224,31,7,7,7,7,7,7,7
    db 248,160,255,255,254,254,224,224,0,0,0,7,0,0,0,0,0,0,0,112,0,0,0,0
shift_2_5:
    db 0,0,0,0,7,7,7,31,0,0,0,0,224,224,224,248,7,7,7,7,7,7,7,0
    db 160,255,255,254,254,224,224,0,0,0,7,0,0,0,0,0,0,0,112,0,0,0,0,0
shift_2_6:
    db 0,0,0,7,7,7,31,7,0,0,0,224,224,224,248,160,7,7,7,7,7,7,0,0
    db 255,255,254,254,224,224,0,0,0,7,0,0,0,0,0,0,0,112,0,0,0,0,0,0
shift_2_7:
    db 0,0,7,7,7,31,7,7,0,0,224,224,224,248,160,255,7,7,7,7,7,0,0,0
    db 255,254,254,224,224,0,0,0,7,0,0,0,0,0,0,0,112,0,0,0,0,0,0,0
shift_3_0:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7,7,7,31,5,255,255
    db 0,224,224,224,248,224,224,224,127,127,7,7,0,0,0,14,224,224,224,224,0,0,0,224
shift_3_1:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,7,7,7,31,5,255,255,127
    db 224,224,224,248,224,224,224,224,127,7,7,0,0,0,14,0,224,224,224,0,0,0,224,0
shift_3_2:
    db 0,0,0,0,0,0,0,7,0,0,0,0,0,0,0,224,7,7,31,5,255,255,127,127
    db 224,224,248,224,224,224,224,224,7,7,0,0,0,14,0,0,224,224,0,0,0,224,0,0
shift_3_3:
    db 0,0,0,0,0,0,7,7,0,0,0,0,0,0,224,224,7,31,5,255,255,127,127,7
    db 224,248,224,224,224,224,224,224,7,0,0,0,14,0,0,0,224,0,0,0,224,0,0,0
shift_3_4:
    db 0,0,0,0,0,7,7,7,0,0,0,0,0,224,224,224,31,5,255,255,127,127,7,7
    db 248,224,224,224,224,224,224,224,0,0,0,14,0,0,0,0,0,0,0,224,0,0,0,0
shift_3_5:
    db 0,0,0,0,7,7,7,31,0,0,0,0,224,224,224,248,5,255,255,127,127,7,7,0
    db 224,224,224,224,224,224,224,0,0,0,14,0,0,0,0,0,0,0,224,0,0,0,0,0
shift_3_6:
    db 0,0,0,7,7,7,31,5,0,0,0,224,224,224,248,224,255,255,127,127,7,7,0,0
    db 224,224,224,224,224,224,0,0,0,14,0,0,0,0,0,0,0,224,0,0,0,0,0,0
shift_3_7:
    db 0,0,7,7,7,31,5,255,0,0,224,224,224,248,224,224,255,127,127,7,7,0,0,0
    db 224,224,224,224,224,0,0,0,14,0,0,0,0,0,0,0,224,0,0,0,0,0,0,0
map_ptrs:
    dw map240
    dw map241
    dw map242
base_map:
    db 80,85,78,84,79,83,32,32,32,32,32,32,32,84,73,69,77,80,79,32,32,32,32,32
    db 32,86,73,68,65,83,0,0,48,48,48,48,48,32,32,32,32,32,32,32,32,49,49,55
    db 32,32,32,32,32,32,32,32,32,32,51,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141,141
    db 141,141,141,141,141,141,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,140,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,140,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,137,137,137,137,137,137,137,137,137,137,137,137,137,137,137,137
    db 137,137,137,137,137,137,137,137,137,137,137,137,137,137,137,137,80,65,78,69,76,58,32,86
    db 69,32,65,76,32,65,76,77,65,67,69,78,0,0,0,0,0,0,0,0,0,0,0,0
map240:
    db 106,0,1,69,1,78,1,67,1,79,1,70,1,82,1,69,1,73,1,84,1,79,1,82
    db 213,0,1,80,1,85,1,76,1,83,1,65,1,32,1,70,1,85,1,69,1,71,1,79
    db 255,0,172,0,0
map241:
    db 105,0,1,79,1,66,1,82,1,65,1,32,1,84,1,69,1,82,1,77,1,73,1,78
    db 1,65,1,68,1,65,205,0,1,80,1,85,1,76,1,83,1,65,1,32,1,70,1,85
    db 1,69,1,71,1,79,1,32,1,80,1,65,1,82,1,65,1,32,1,83,1,69,1,71
    db 1,85,1,73,1,82,255,0,166,0,0
map242:
    db 104,0,1,69,1,83,1,84,1,65,1,83,1,32,1,68,1,69,1,83,1,80,1,69
    db 1,68,1,73,1,68,1,79,212,0,1,71,1,65,1,77,1,69,1,32,1,79,1,86
    db 1,69,1,82,255,0,173,0,0
ending_scr0:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,1,1,1,1,2,3,4,5,6,5,7,8,2,9,10,11
    db 2,9,12,13,2,3,4,5,10,11,14,15,1,1,1,1,1,1,1,1,16,17,18,19
    db 18,20,21,22,23,24,25,19,16,22,21,22,16,17,18,19,25,19,26,27,1,1,1,1
    db 0,0,0,0,0,0,28,29,30,31,32,33,34,35,30,36,37,33,38,39,40,34,41,34
    db 35,0,0,0,0,0,0,0,0,0,42,42,42,42,42,42,42,42,42,42,42,42,42,42
    db 42,42,42,42,42,42,42,42,42,42,42,42,42,42,0,0,0,0,0,0,0,43,43,43
    db 43,43,43,43,43,43,43,43,43,43,43,43,43,43,43,43,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,44,0,0,0,0,45,46,47,46,46,47,46,46,47,46,46,45,0,0
    db 48,0,0,0,0,0,0,0,0,0,0,0,0,44,0,0,0,0,45,49,49,49,49,49
    db 49,49,49,49,49,45,0,0,48,0,0,0,0,0,0,0,0,0,0,0,0,44,0,0
    db 0,0,45,46,46,47,46,46,47,46,46,47,46,45,0,0,48,0,0,0,0,0,0,0
    db 0,0,0,0,0,44,0,0,0,0,45,49,49,49,49,49,49,49,49,49,49,45,0,0
    db 50,0,0,0,0,0,0,0,0,0,0,0,0,44,0,0,0,0,45,47,46,46,47,46
    db 46,47,46,46,47,45,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,44,0,0
    db 0,0,45,49,49,49,49,49,49,49,49,49,49,45,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,44,0,0,0,0,45,46,47,46,46,47,46,46,47,46,46,45,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,44,0,0,0,0,45,49,49,49,49,49
    db 49,49,49,49,49,45,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,44,0,0
    db 0,0,45,46,46,47,46,46,47,46,46,47,46,45,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,44,0,51,52,0,45,49,49,49,49,49,49,49,49,49,49,45,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,44,0,53,54,0,45,47,46,46,47,55
    db 55,47,46,46,47,45,0,0,0,0,0,0,0,0,0,0,0,0,0,56,56,56,56,56
    db 56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,0,0,0
    db 0,0,0,0,0,0,38,34,37,35,36,33,31,30,37,40,57,31,58,33,37,39,36,31
    db 33,0,0,0,0,0,0,0,0,0,0,0,0,0,59,60,61,60,1,62,63,64,63,64
    db 63,1,63,1,65,63,66,1,67,0,0,0,0,0,0,0,0,0,0,0,0,0,0,68
    db 69,64,69,62,70,66,1,70,68,71,63,1,70,72,71,63,73,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,74,75,76,77,78,79,80,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,81,75
    db 82,83,78,0,74,84,85,84,0,86,78,76,77,87,76,75,84,85,0,0,0,0,0,0
ending_scr1:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,1,2,9,7,8,2,9,1,1,2,3,88,89,4,5,1
    db 1,2,3,4,5,1,1,7,90,10,11,91,92,10,11,1,1,18,1,21,22,23,24,1
    db 1,18,1,93,94,18,19,1,1,16,17,18,19,1,1,21,95,25,19,96,22,25,19,1
    db 0,0,0,0,28,97,29,30,38,34,36,37,33,39,34,98,37,35,30,33,37,57,31,99
    db 39,41,31,35,0,0,0,0,0,0,42,42,42,42,42,42,42,42,42,42,42,42,42,42
    db 42,42,42,42,42,42,42,42,42,42,42,42,42,42,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,100,101,101,101,101,101,102,0,0
    db 0,0,103,103,103,103,103,103,103,103,103,103,103,103,0,0,0,0,0,0,0,0,100,101
    db 101,101,101,101,101,101,102,0,0,0,104,0,0,0,0,0,0,0,0,0,0,105,0,0
    db 0,0,0,0,0,100,101,101,101,101,101,101,101,101,101,102,0,0,104,0,106,107,107,107
    db 107,107,107,107,108,105,0,0,0,0,0,0,100,101,101,101,101,101,101,101,101,101,101,101
    db 102,0,104,0,109,0,69,64,110,70,0,0,111,105,0,0,0,0,0,0,0,112,112,112
    db 112,112,112,112,112,112,112,112,0,0,104,0,109,58,33,37,39,36,31,33,111,105,0,0
    db 0,0,0,0,0,112,112,113,113,113,112,112,112,112,112,112,0,0,104,0,114,115,115,115
    db 115,115,115,115,116,105,0,0,0,0,0,0,0,112,112,113,113,113,112,112,55,55,112,112
    db 0,0,104,117,0,0,0,118,119,120,121,0,0,105,0,0,0,0,0,0,0,112,112,112
    db 112,112,112,112,55,55,112,112,0,0,104,122,0,123,123,123,123,123,123,0,0,105,0,0
    db 0,0,0,51,52,112,112,112,112,112,112,112,55,55,112,112,0,0,104,124,56,56,56,56
    db 56,56,56,56,0,105,0,0,0,0,0,53,54,112,112,112,112,112,112,112,55,55,112,112
    db 0,0,104,0,0,48,0,0,0,0,48,0,0,105,0,0,0,0,56,56,56,56,56,56
    db 56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,56,0,0
    db 0,37,98,30,125,40,39,57,31,30,126,39,41,37,31,127,125,37,99,31,30,37,40,30
    db 37,98,30,128,125,37,0,0,0,0,0,0,0,66,63,65,69,66,1,61,69,1,68,71
    db 63,72,63,129,63,71,1,59,63,71,63,0,0,0,0,0,0,0,0,0,0,0,0,66
    db 69,130,131,132,71,1,68,71,63,72,63,129,63,64,61,70,60,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,74,75,76,77,78,79,80,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,81,75
    db 82,83,78,0,74,84,85,84,0,86,78,76,77,87,76,75,84,85,0,0,0,0,0,0
ending_pixels:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,255,255,240,240,240,240,255,255
    db 252,252,0,0,0,0,192,192,240,240,252,252,255,255,243,243,60,60,60,60,60,60,252,252
    db 240,240,240,240,240,240,255,255,63,63,240,240,240,240,240,240,240,240,60,60,60,60,60,60
    db 240,240,60,60,60,60,240,240,15,15,60,60,240,240,240,240,192,192,240,240,60,60,60,60
    db 240,240,240,240,240,240,240,240,60,60,60,60,60,60,60,60,3,3,3,3,3,3,3,3
    db 192,192,192,192,192,192,192,192,240,240,240,240,255,255,0,0,0,0,0,0,252,252,0,0
    db 240,240,240,240,240,240,0,0,252,252,60,60,60,60,0,0,60,60,60,60,60,60,0,0
    db 240,240,240,240,63,63,0,0,60,60,60,60,240,240,0,0,243,243,240,240,240,240,0,0
    db 192,192,240,240,60,60,0,0,255,255,240,240,240,240,0,0,3,3,0,0,3,3,0,0
    db 192,192,0,0,192,192,0,0,124,198,6,28,112,192,254,0,12,28,60,108,254,12,12,0
    db 0,0,0,0,0,0,0,0,124,198,198,198,198,198,124,0,252,198,198,252,198,198,252,0
    db 252,198,198,252,216,204,198,0,56,108,198,198,254,198,198,0,126,192,192,124,6,6,252,0
    db 254,24,24,24,24,24,24,0,254,192,192,248,192,192,254,0,198,238,254,214,198,198,198,0
    db 124,24,24,24,24,24,124,0,198,230,246,222,206,198,198,0,248,204,198,198,198,204,248,0
    db 0,0,0,255,255,0,0,0,255,129,165,153,165,129,255,0,129,195,165,153,153,165,195,129
    db 255,255,129,129,129,129,255,255,255,255,195,195,195,195,255,255,255,255,195,195,195,195,255,255
    db 24,24,24,24,24,24,24,24,255,255,0,0,0,0,0,0,24,60,126,126,126,60,24,0
    db 0,7,7,7,31,7,7,7,0,224,224,224,248,160,224,224,31,31,31,7,0,0,0,7
    db 252,252,224,224,0,0,0,112,255,129,129,129,129,129,129,129,255,255,170,85,0,0,0,0
    db 124,198,192,192,192,198,124,0,254,192,192,248,192,192,192,0,252,198,198,252,192,192,192,0
    db 0,0,0,0,0,24,24,0,248,204,198,198,198,204,248,0,198,238,254,214,198,198,198,0
    db 56,108,198,198,254,198,198,0,198,230,246,222,206,198,198,0,192,192,192,192,192,192,254,0
    db 126,192,192,124,6,6,252,0,254,6,12,24,48,48,48,0,254,24,24,24,24,24,24,0
    db 254,192,192,248,192,192,254,0,124,198,198,198,198,198,124,0,252,198,198,252,216,204,198,0
    db 252,198,198,252,198,198,252,0,24,24,24,24,24,0,24,0,252,198,198,252,192,192,192,0
    db 198,198,198,198,198,198,124,0,198,230,246,222,206,198,198,0,254,24,24,24,24,24,24,0
    db 124,198,198,198,198,198,124,0,126,192,192,124,6,6,252,0,0,24,24,0,24,24,0,0
    db 254,192,192,248,192,192,192,0,254,192,192,248,192,192,254,0,124,198,192,222,198,198,126,0
    db 56,108,198,198,254,198,198,0,252,198,198,252,216,204,198,0,124,198,192,192,192,198,124,0
    db 124,24,24,24,24,24,124,0,63,63,3,3,3,3,3,3,240,240,192,192,192,192,192,192
    db 240,240,60,60,0,0,0,0,63,63,240,240,240,240,63,63,252,252,0,0,0,0,240,240
    db 3,3,3,3,63,63,0,0,192,192,192,192,240,240,0,0,0,0,60,60,240,240,0,0
    db 0,0,0,0,255,255,0,0,254,6,12,24,48,48,48,0,192,192,192,192,192,192,254,0
    db 124,198,192,222,198,198,126,0,1,3,7,15,31,63,127,255,255,255,255,255,255,255,255,255
    db 128,192,224,240,248,252,254,255,255,0,0,0,0,0,0,0,128,128,128,128,128,128,128,128
    db 1,1,1,1,1,1,1,1,255,128,128,128,128,128,128,128,255,0,0,0,0,0,0,0
    db 255,1,1,1,1,1,1,1,128,128,128,128,128,128,128,128,124,198,192,192,192,198,124,0
    db 1,1,1,1,1,1,1,1,255,255,255,255,255,255,255,255,255,129,129,255,129,129,129,255
    db 128,128,128,128,128,128,128,255,0,0,0,0,0,0,0,255,1,1,1,1,1,1,1,255
    db 60,126,60,60,24,0,0,0,0,0,0,0,0,255,255,0,0,0,0,0,0,255,255,0
    db 0,0,0,0,0,255,255,0,0,0,0,0,0,255,255,0,24,60,126,60,28,30,0,0
    db 255,129,189,189,189,129,255,0,126,66,66,66,66,66,0,0,198,198,198,198,198,198,124,0
    db 198,198,198,198,108,108,56,0,30,6,6,6,198,198,124,0,124,198,198,198,214,204,118,0
    db 30,6,6,6,198,198,124,0,124,198,192,222,198,198,126,0,198,198,198,198,198,198,124,0
    db 124,24,24,24,24,24,124,0
ending_attrs:
    db 71,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70,70
    db 70,70,70,70,69,69,69,69,69,69,69,69,69,69,69,69,69,69,70,70,70,7,70,71
    db 71,7,70,70,70,69,69,69,71,69,69,70,70,70,70,70,70,70,70,70,70,70,70,70
    db 70,70,71,71,71,71,71,71,71,71,71,71,71,71,71,71,70,70,70,70,70,70,70,70
    db 70,69,69,69,66,66,66,69,69,69,71,71,71,71,70,71,7,70,71,71,71,70,66,70
    db 68,69,69,71,71,69,69,69,69,70,70,70,70
level_patch_ptrs:
    dw patchptr0
    dw patchptr1
    dw patchptr2
    dw patchptr3
    dw patchptr4
    dw patchptr5
    dw patchptr6
    dw patchptr7
    dw patchptr8
    dw patchptr9
    dw patchptr10
    dw patchptr11
    dw patchptr12
    dw patchptr13
    dw patchptr14
    dw patchptr15
    dw patchptr16
    dw patchptr17
    dw patchptr18
    dw patchptr19
    dw patchptr20
    dw patchptr21
    dw patchptr22
    dw patchptr23
patchptr0:
    dw patch0_0
    dw patch0_1
    dw patch0_2
    dw patch0_3
    dw patch0_4
    dw patch0_5
    dw patch0_6
patchptr1:
    dw patch1_0
    dw patch1_1
    dw patch1_2
    dw patch1_3
    dw patch1_4
    dw patch1_5
    dw patch1_6
    dw patch1_7
    dw patch1_8
    dw patch1_9
patchptr2:
    dw patch2_0
    dw patch2_1
    dw patch2_2
    dw patch2_3
    dw patch2_4
    dw patch2_5
    dw patch2_6
    dw patch2_7
    dw patch2_8
    dw patch2_9
    dw patch2_10
    dw patch2_11
    dw patch2_12
patchptr3:
    dw patch3_0
    dw patch3_1
    dw patch3_2
    dw patch3_3
    dw patch3_4
    dw patch3_5
    dw patch3_6
    dw patch3_7
    dw patch3_8
    dw patch3_9
    dw patch3_10
    dw patch3_11
    dw patch3_12
    dw patch3_13
    dw patch3_14
    dw patch3_15
    dw patch3_16
    dw patch3_17
    dw patch3_18
patchptr4:
    dw patch4_0
    dw patch4_1
    dw patch4_2
    dw patch4_3
    dw patch4_4
    dw patch4_5
    dw patch4_6
    dw patch4_7
    dw patch4_8
    dw patch4_9
    dw patch4_10
    dw patch4_11
    dw patch4_12
patchptr5:
    dw patch5_0
    dw patch5_1
    dw patch5_2
    dw patch5_3
    dw patch5_4
    dw patch5_5
    dw patch5_6
    dw patch5_7
    dw patch5_8
    dw patch5_9
    dw patch5_10
    dw patch5_11
    dw patch5_12
    dw patch5_13
    dw patch5_14
    dw patch5_15
    dw patch5_16
    dw patch5_17
    dw patch5_18
    dw patch5_19
    dw patch5_20
    dw patch5_21
    dw patch5_22
    dw patch5_23
    dw patch5_24
patchptr6:
    dw patch6_0
    dw patch6_1
    dw patch6_2
    dw patch6_3
    dw patch6_4
    dw patch6_5
    dw patch6_6
    dw patch6_7
    dw patch6_8
    dw patch6_9
    dw patch6_10
    dw patch6_11
    dw patch6_12
    dw patch6_13
    dw patch6_14
    dw patch6_15
    dw patch6_16
    dw patch6_17
    dw patch6_18
patchptr7:
    dw patch7_0
    dw patch7_1
    dw patch7_2
    dw patch7_3
    dw patch7_4
    dw patch7_5
    dw patch7_6
    dw patch7_7
    dw patch7_8
    dw patch7_9
    dw patch7_10
    dw patch7_11
    dw patch7_12
    dw patch7_13
    dw patch7_14
    dw patch7_15
    dw patch7_16
    dw patch7_17
    dw patch7_18
    dw patch7_19
    dw patch7_20
    dw patch7_21
patchptr8:
    dw patch8_0
    dw patch8_1
    dw patch8_2
    dw patch8_3
    dw patch8_4
    dw patch8_5
    dw patch8_6
    dw patch8_7
    dw patch8_8
    dw patch8_9
    dw patch8_10
    dw patch8_11
    dw patch8_12
    dw patch8_13
    dw patch8_14
    dw patch8_15
patchptr9:
    dw patch9_0
    dw patch9_1
    dw patch9_2
    dw patch9_3
    dw patch9_4
    dw patch9_5
    dw patch9_6
    dw patch9_7
    dw patch9_8
    dw patch9_9
    dw patch9_10
    dw patch9_11
    dw patch9_12
    dw patch9_13
    dw patch9_14
    dw patch9_15
    dw patch9_16
    dw patch9_17
    dw patch9_18
    dw patch9_19
    dw patch9_20
    dw patch9_21
    dw patch9_22
    dw patch9_23
    dw patch9_24
patchptr10:
    dw patch10_0
    dw patch10_1
    dw patch10_2
    dw patch10_3
    dw patch10_4
    dw patch10_5
    dw patch10_6
    dw patch10_7
    dw patch10_8
    dw patch10_9
    dw patch10_10
    dw patch10_11
    dw patch10_12
    dw patch10_13
    dw patch10_14
    dw patch10_15
    dw patch10_16
    dw patch10_17
    dw patch10_18
    dw patch10_19
    dw patch10_20
    dw patch10_21
    dw patch10_22
    dw patch10_23
    dw patch10_24
    dw patch10_25
    dw patch10_26
    dw patch10_27
patchptr11:
    dw patch11_0
    dw patch11_1
    dw patch11_2
    dw patch11_3
    dw patch11_4
    dw patch11_5
    dw patch11_6
    dw patch11_7
    dw patch11_8
    dw patch11_9
    dw patch11_10
    dw patch11_11
    dw patch11_12
    dw patch11_13
    dw patch11_14
    dw patch11_15
    dw patch11_16
    dw patch11_17
    dw patch11_18
    dw patch11_19
    dw patch11_20
    dw patch11_21
    dw patch11_22
    dw patch11_23
    dw patch11_24
    dw patch11_25
    dw patch11_26
    dw patch11_27
patchptr12:
    dw patch12_0
    dw patch12_1
    dw patch12_2
    dw patch12_3
    dw patch12_4
    dw patch12_5
    dw patch12_6
    dw patch12_7
    dw patch12_8
    dw patch12_9
    dw patch12_10
    dw patch12_11
    dw patch12_12
    dw patch12_13
    dw patch12_14
    dw patch12_15
patchptr13:
    dw patch13_0
    dw patch13_1
    dw patch13_2
    dw patch13_3
    dw patch13_4
    dw patch13_5
    dw patch13_6
    dw patch13_7
    dw patch13_8
    dw patch13_9
    dw patch13_10
    dw patch13_11
    dw patch13_12
    dw patch13_13
    dw patch13_14
    dw patch13_15
    dw patch13_16
    dw patch13_17
    dw patch13_18
    dw patch13_19
    dw patch13_20
    dw patch13_21
    dw patch13_22
    dw patch13_23
    dw patch13_24
patchptr14:
    dw patch14_0
    dw patch14_1
    dw patch14_2
    dw patch14_3
    dw patch14_4
    dw patch14_5
    dw patch14_6
    dw patch14_7
    dw patch14_8
    dw patch14_9
    dw patch14_10
    dw patch14_11
    dw patch14_12
    dw patch14_13
    dw patch14_14
    dw patch14_15
patchptr15:
    dw patch15_0
    dw patch15_1
    dw patch15_2
    dw patch15_3
    dw patch15_4
    dw patch15_5
    dw patch15_6
    dw patch15_7
    dw patch15_8
    dw patch15_9
    dw patch15_10
    dw patch15_11
    dw patch15_12
    dw patch15_13
    dw patch15_14
    dw patch15_15
    dw patch15_16
    dw patch15_17
    dw patch15_18
    dw patch15_19
    dw patch15_20
    dw patch15_21
    dw patch15_22
    dw patch15_23
    dw patch15_24
    dw patch15_25
    dw patch15_26
    dw patch15_27
patchptr16:
    dw patch16_0
    dw patch16_1
    dw patch16_2
    dw patch16_3
    dw patch16_4
    dw patch16_5
    dw patch16_6
    dw patch16_7
    dw patch16_8
    dw patch16_9
    dw patch16_10
    dw patch16_11
    dw patch16_12
    dw patch16_13
    dw patch16_14
    dw patch16_15
    dw patch16_16
    dw patch16_17
    dw patch16_18
    dw patch16_19
    dw patch16_20
    dw patch16_21
    dw patch16_22
    dw patch16_23
    dw patch16_24
    dw patch16_25
    dw patch16_26
    dw patch16_27
    dw patch16_28
    dw patch16_29
    dw patch16_30
patchptr17:
    dw patch17_0
    dw patch17_1
    dw patch17_2
    dw patch17_3
    dw patch17_4
    dw patch17_5
    dw patch17_6
    dw patch17_7
    dw patch17_8
    dw patch17_9
    dw patch17_10
    dw patch17_11
    dw patch17_12
    dw patch17_13
    dw patch17_14
    dw patch17_15
    dw patch17_16
    dw patch17_17
    dw patch17_18
    dw patch17_19
    dw patch17_20
    dw patch17_21
    dw patch17_22
    dw patch17_23
    dw patch17_24
    dw patch17_25
    dw patch17_26
    dw patch17_27
    dw patch17_28
    dw patch17_29
    dw patch17_30
patchptr18:
    dw patch18_0
    dw patch18_1
    dw patch18_2
    dw patch18_3
    dw patch18_4
    dw patch18_5
    dw patch18_6
    dw patch18_7
    dw patch18_8
    dw patch18_9
    dw patch18_10
    dw patch18_11
    dw patch18_12
    dw patch18_13
    dw patch18_14
    dw patch18_15
    dw patch18_16
    dw patch18_17
    dw patch18_18
    dw patch18_19
    dw patch18_20
    dw patch18_21
    dw patch18_22
    dw patch18_23
    dw patch18_24
    dw patch18_25
    dw patch18_26
    dw patch18_27
patchptr19:
    dw patch19_0
    dw patch19_1
    dw patch19_2
    dw patch19_3
    dw patch19_4
    dw patch19_5
    dw patch19_6
    dw patch19_7
    dw patch19_8
    dw patch19_9
    dw patch19_10
    dw patch19_11
    dw patch19_12
    dw patch19_13
    dw patch19_14
    dw patch19_15
    dw patch19_16
    dw patch19_17
    dw patch19_18
    dw patch19_19
    dw patch19_20
    dw patch19_21
    dw patch19_22
    dw patch19_23
    dw patch19_24
    dw patch19_25
    dw patch19_26
    dw patch19_27
    dw patch19_28
    dw patch19_29
    dw patch19_30
    dw patch19_31
    dw patch19_32
    dw patch19_33
    dw patch19_34
    dw patch19_35
    dw patch19_36
    dw patch19_37
    dw patch19_38
    dw patch19_39
patchptr20:
    dw patch20_0
    dw patch20_1
    dw patch20_2
    dw patch20_3
    dw patch20_4
    dw patch20_5
    dw patch20_6
    dw patch20_7
    dw patch20_8
    dw patch20_9
    dw patch20_10
    dw patch20_11
    dw patch20_12
    dw patch20_13
    dw patch20_14
    dw patch20_15
    dw patch20_16
    dw patch20_17
    dw patch20_18
    dw patch20_19
    dw patch20_20
    dw patch20_21
    dw patch20_22
    dw patch20_23
    dw patch20_24
    dw patch20_25
    dw patch20_26
    dw patch20_27
patchptr21:
    dw patch21_0
    dw patch21_1
    dw patch21_2
    dw patch21_3
    dw patch21_4
    dw patch21_5
    dw patch21_6
    dw patch21_7
    dw patch21_8
    dw patch21_9
    dw patch21_10
    dw patch21_11
    dw patch21_12
    dw patch21_13
    dw patch21_14
    dw patch21_15
    dw patch21_16
    dw patch21_17
    dw patch21_18
    dw patch21_19
    dw patch21_20
    dw patch21_21
    dw patch21_22
    dw patch21_23
    dw patch21_24
    dw patch21_25
    dw patch21_26
    dw patch21_27
    dw patch21_28
    dw patch21_29
    dw patch21_30
    dw patch21_31
    dw patch21_32
    dw patch21_33
    dw patch21_34
    dw patch21_35
    dw patch21_36
    dw patch21_37
    dw patch21_38
    dw patch21_39
    dw patch21_40
    dw patch21_41
    dw patch21_42
patchptr22:
    dw patch22_0
    dw patch22_1
    dw patch22_2
    dw patch22_3
    dw patch22_4
    dw patch22_5
    dw patch22_6
    dw patch22_7
    dw patch22_8
    dw patch22_9
    dw patch22_10
    dw patch22_11
    dw patch22_12
    dw patch22_13
    dw patch22_14
    dw patch22_15
    dw patch22_16
    dw patch22_17
    dw patch22_18
    dw patch22_19
    dw patch22_20
    dw patch22_21
    dw patch22_22
    dw patch22_23
    dw patch22_24
    dw patch22_25
    dw patch22_26
    dw patch22_27
    dw patch22_28
    dw patch22_29
    dw patch22_30
    dw patch22_31
    dw patch22_32
    dw patch22_33
    dw patch22_34
    dw patch22_35
    dw patch22_36
    dw patch22_37
    dw patch22_38
    dw patch22_39
    dw patch22_40
    dw patch22_41
    dw patch22_42
    dw patch22_43
    dw patch22_44
    dw patch22_45
    dw patch22_46
    dw patch22_47
    dw patch22_48
patchptr23:
    dw patch23_0
    dw patch23_1
    dw patch23_2
    dw patch23_3
    dw patch23_4
    dw patch23_5
    dw patch23_6
    dw patch23_7
    dw patch23_8
    dw patch23_9
    dw patch23_10
    dw patch23_11
    dw patch23_12
    dw patch23_13
    dw patch23_14
    dw patch23_15
    dw patch23_16
    dw patch23_17
    dw patch23_18
    dw patch23_19
    dw patch23_20
    dw patch23_21
    dw patch23_22
    dw patch23_23
    dw patch23_24
    dw patch23_25
    dw patch23_26
    dw patch23_27
    dw patch23_28
    dw patch23_29
    dw patch23_30
    dw patch23_31
    dw patch23_32
    dw patch23_33
    dw patch23_34
    dw patch23_35
    dw patch23_36
    dw patch23_37
    dw patch23_38
    dw patch23_39
    dw patch23_40
    dw patch23_41
    dw patch23_42
patch0_0:
    db 255
patch0_1:
    db 130,137,138,130,141,138,130,169,138,130,173,138,255
patch0_2:
    db 130,105,138,130,109,138,255
patch0_3:
    db 130,105,139,2,106,137,3,130,137,139,130,169,139,255
patch0_4:
    db 130,142,138,130,146,138,130,174,138,130,178,138,255
patch0_5:
    db 130,110,138,130,114,138,255
patch0_6:
    db 2,110,137,3,130,114,139,130,146,139,130,178,139,255
patch1_4:
    db 130,46,138,130,50,138,130,78,138,130,82,138,255
patch1_5:
    db 130,14,138,130,18,138,255
patch1_6:
    db 130,14,139,2,15,137,3,130,46,139,130,78,139,255
patch1_7:
    db 129,206,138,129,210,138,129,238,138,129,242,138,255
patch1_8:
    db 129,174,138,129,178,138,255
patch1_9:
    db 1,174,137,3,129,178,139,129,210,139,129,242,139,255
patch2_0:
    db 2,14,101,1,2,110,101,1,255
patch2_4:
    db 130,147,138,130,151,138,130,179,138,130,183,138,255
patch2_5:
    db 130,115,138,130,119,138,255
patch2_6:
    db 2,115,137,3,130,119,139,130,151,139,130,183,139,255
patch2_7:
    db 130,51,138,130,55,138,130,83,138,130,87,138,255
patch2_8:
    db 130,19,138,130,23,138,255
patch2_9:
    db 2,19,137,3,130,23,139,130,55,139,130,87,139,255
patch2_10:
    db 130,41,138,130,45,138,130,73,138,130,77,138,255
patch2_11:
    db 130,9,138,130,13,138,255
patch2_12:
    db 130,9,139,2,10,137,3,130,41,139,130,73,139,255
patch3_1:
    db 130,132,138,130,136,138,130,164,138,130,168,138,255
patch3_2:
    db 130,100,138,130,104,138,255
patch3_3:
    db 2,100,137,3,130,104,139,130,136,139,130,168,139,255
patch3_15:
    db 2,9,137,3,130,13,139,130,45,139,130,77,139,255
patch4_3:
    db 130,100,139,2,101,137,3,130,132,139,130,164,139,255
patch4_4:
    db 130,36,138,130,40,138,130,68,138,130,72,138,255
patch4_5:
    db 130,4,138,130,8,138,255
patch4_6:
    db 2,4,137,3,130,8,139,130,40,139,130,72,139,255
patch4_7:
    db 129,196,138,129,200,138,129,228,138,129,232,138,255
patch4_8:
    db 129,164,138,129,168,138,255
patch4_9:
    db 129,164,139,1,165,137,3,129,196,139,129,228,139,255
patch4_10:
    db 129,100,138,129,104,138,129,132,138,129,136,138,255
patch4_11:
    db 129,68,138,129,72,138,255
patch4_12:
    db 1,68,137,3,129,72,139,129,104,139,129,136,139,255
patch5_0:
    db 1,169,101,11,2,9,101,11,2,110,101,1,255
patch5_10:
    db 130,152,138,130,156,138,130,184,138,130,188,138,255
patch5_11:
    db 130,120,138,130,124,138,255
patch5_12:
    db 130,120,139,2,121,137,3,130,152,139,130,184,139,255
patch5_13:
    db 130,56,138,130,60,138,130,88,138,130,92,138,255
patch5_14:
    db 130,24,138,130,28,138,255
patch5_15:
    db 130,24,139,2,25,137,3,130,56,139,130,88,139,255
patch5_21:
    db 1,164,137,3,129,168,139,129,200,139,129,232,139,255
patch5_22:
    db 129,216,138,129,220,138,129,248,138,129,252,138,255
patch5_23:
    db 129,184,138,129,188,138,255
patch5_24:
    db 129,184,139,1,185,137,3,129,216,139,129,248,139,255
patch6_0:
    db 2,14,101,1,255
patch6_3:
    db 130,115,139,2,116,137,3,130,147,139,130,179,139,255
patch6_15:
    db 130,19,139,2,20,137,3,130,51,139,130,83,139,255
patch6_16:
    db 129,211,138,129,215,138,129,243,138,129,247,138,255
patch6_17:
    db 129,179,138,129,183,138,255
patch6_18:
    db 129,179,139,1,180,137,3,129,211,139,129,243,139,255
patch7_0:
    db 2,105,101,4,2,115,101,4,255
patch7_9:
    db 2,14,137,3,130,18,139,130,50,139,130,82,139,255
patch7_19:
    db 129,110,138,129,114,138,129,142,138,129,146,138,255
patch7_20:
    db 129,78,138,129,82,138,255
patch7_21:
    db 129,78,139,1,79,137,3,129,110,139,129,142,139,255
patch8_10:
    db 129,115,138,129,119,138,129,147,138,129,151,138,255
patch8_11:
    db 129,83,138,129,87,138,255
patch8_12:
    db 1,83,137,3,129,87,139,129,119,139,129,151,139,255
patch8_13:
    db 129,19,138,129,23,138,129,51,138,129,55,138,255
patch8_14:
    db 128,243,138,128,247,138,255
patch8_15:
    db 128,243,139,0,244,137,3,129,19,139,129,51,139,255
patch9_0:
    db 2,14,101,6,2,110,101,1,255
patch9_21:
    db 130,4,139,2,5,137,3,130,36,139,130,68,139,255
patch9_24:
    db 1,184,137,3,129,188,139,129,220,139,129,252,139,255
patch10_0:
    db 2,9,101,14,2,105,101,11,255
patch10_6:
    db 2,120,137,3,130,124,139,130,156,139,130,188,139,255
patch10_9:
    db 2,24,137,3,130,28,139,130,60,139,130,92,139,255
patch10_16:
    db 129,201,138,129,205,138,129,233,138,129,237,138,255
patch10_17:
    db 129,169,138,129,173,138,255
patch10_18:
    db 1,169,137,3,129,173,139,129,205,139,129,237,139,255
patch10_21:
    db 129,174,139,1,175,137,3,129,206,139,129,238,139,255
patch10_24:
    db 1,179,137,3,129,183,139,129,215,139,129,247,139,255
patch12_0:
    db 1,83,101,8,1,174,101,13,2,14,101,13,2,110,101,13,255
patch12_3:
    db 2,105,137,4,255
patch12_9:
    db 129,169,139,1,170,137,3,129,201,139,129,233,139,255
patch12_10:
    db 129,105,138,129,109,138,129,137,138,129,141,138,255
patch12_11:
    db 129,73,138,129,77,138,255
patch12_12:
    db 1,73,137,3,129,77,139,129,109,139,129,141,139,255
patch13_0:
    db 1,69,101,13,1,165,101,3,1,174,101,1,2,14,101,1,2,105,101,6,255
patch13_3:
    db 2,100,137,4,255
patch13_6:
    db 2,115,137,4,255
patch13_24:
    db 129,83,139,1,84,137,3,129,115,139,129,147,139,255
patch14_6:
    db 2,105,137,3,130,109,139,130,141,139,130,173,139,255
patch14_9:
    db 130,110,139,2,111,137,3,130,142,139,130,174,139,255
patch15_0:
    db 1,69,101,3,1,78,101,1,1,165,101,3,2,5,101,3,2,14,101,4,2,101,101,3
    db 2,110,101,1,255
patch15_24:
    db 129,73,139,1,74,137,3,129,105,139,129,137,139,255
patch16_0:
    db 0,233,101,11,1,73,101,11,1,169,101,11,2,9,101,11,2,105,101,11,255
patch16_6:
    db 2,120,137,4,255
patch16_19:
    db 129,120,138,129,124,138,129,152,138,129,156,138,255
patch16_20:
    db 129,88,138,129,92,138,255
patch16_21:
    db 1,88,137,3,129,92,139,129,124,139,129,156,139,255
patch16_24:
    db 129,68,139,1,69,137,3,129,100,139,129,132,139,255
patch16_25:
    db 129,4,138,129,8,138,129,36,138,129,40,138,255
patch16_26:
    db 128,228,138,128,232,138,255
patch16_27:
    db 128,228,139,0,229,137,3,129,4,139,129,36,139,255
patch16_28:
    db 129,24,138,129,28,138,129,56,138,129,60,138,255
patch16_29:
    db 128,248,138,128,252,138,255
patch16_30:
    db 0,248,137,3,128,252,139,129,28,139,129,60,139,255
patch17_0:
    db 1,69,101,3,1,184,101,4,2,4,101,9,2,19,101,4,2,101,101,8,255
patch17_3:
    db 2,110,137,4,255
patch17_24:
    db 1,78,137,3,129,82,139,129,114,139,129,146,139,255
patch18_0:
    db 1,184,101,4,2,19,101,8,2,110,101,13,255
patch18_27:
    db 128,248,139,0,249,137,3,129,24,139,129,56,139,255
patch19_0:
    db 0,229,101,13,1,78,101,1,1,169,101,6,1,179,101,4,2,9,101,11,2,110,101,1
    db 255
patch19_27:
    db 129,88,139,1,89,137,3,129,120,139,129,152,139,255
patch19_39:
    db 0,243,137,3,128,247,139,129,23,139,129,55,139,255
patch20_0:
    db 0,243,101,8,1,83,101,8,1,179,101,8,2,24,101,3,2,120,101,3,255
patch20_25:
    db 129,14,138,129,18,138,129,46,138,129,50,138,255
patch20_26:
    db 128,238,138,128,242,138,255
patch20_27:
    db 128,238,139,0,239,137,3,129,14,139,129,46,139,255
patch21_0:
    db 1,73,101,1,1,83,101,1,2,9,101,4,2,19,101,4,2,105,101,1,2,115,101,1
    db 255
patch22_0:
    db 0,243,101,8,1,179,101,4,2,9,101,4,2,115,101,4,255
patch23_0:
    db 0,229,101,8,1,69,101,3,1,165,101,3,1,174,101,4,2,105,101,4,2,115,101,4
    db 255
patch23_42:
    db 0,238,137,3,128,242,139,129,18,139,129,50,139,255
test_map:
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 69,78,67,79,70,82,69,73,84,79,82,32,45,32,77,79,68,79,32,80,82,85,69,66
    db 65,83,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,81,47,65,32,69,76,73,71,69,32,70,65,83,69,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,70,65,83,69,58,32,32,32,32,32,32,32,32,32,32,48
    db 49,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,71,79,68,32,77,79,68,69,58,32,32,32,32,32,32,32
    db 32,49,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 77,58,32,82,69,67,79,71,69,82,32,77,79,68,79,32,32,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,79,47,80,32,67,65,77,66,73,65,32,71,79,68,32,77
    db 79,68,69,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 70,85,69,71,79,32,80,65,82,65,32,69,77,80,69,90,65,82,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 78,47,88,58,32,83,73,71,85,73,69,78,84,69,32,69,78,32,71,79,68,32,77,79
    db 68,69,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
    db 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
title_scr:
    db 33,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255
    db 1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255
    db 1,0,1,255,1,0,1,255,1,0,1,255,35,0,1,7,2,255,1,62,1,0,1,248
    db 1,63,1,254,1,1,1,255,1,240,1,127,1,255,1,243,1,255,1,252,1,31,1,255
    db 1,252,1,31,1,255,1,7,2,255,1,7,1,255,1,193,1,255,1,254,3,0,1,7
    db 1,192,1,0,1,63,1,248,1,249,1,240,1,0,1,15,1,128,1,62,1,124,1,0
    db 1,3,1,224,1,15,1,159,3,0,1,252,1,0,1,7,1,224,1,62,1,0,1,249
    db 1,240,1,7,1,192,2,0,1,7,1,192,1,0,1,62,1,0,1,249,1,240,1,7
    db 1,207,1,128,1,62,1,124,1,0,1,3,1,224,1,124,1,31,3,0,1,252,1,0
    db 1,7,1,224,1,62,1,0,1,249,1,240,1,62,8,0,1,7,1,199,1,204,1,103
    db 2,239,1,204,1,108,1,111,1,224,1,0,1,15,1,236,1,103,1,199,1,207,1,239
    db 1,195,1,128,15,0,1,7,1,199,1,204,1,7,1,199,1,195,1,128,1,0,1,15
    db 1,207,1,239,1,199,1,207,1,239,1,224,42,0,1,255,1,0,1,255,1,0,1,255
    db 1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255
    db 1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255
    db 35,0,1,7,2,255,1,62,1,0,1,248,1,63,1,254,1,1,1,255,1,240,1,127
    db 1,255,1,243,1,255,1,252,1,31,1,255,1,252,1,31,1,255,1,7,2,255,1,7
    db 1,255,1,193,1,255,1,254,3,0,1,7,1,192,1,0,1,63,1,248,1,249,1,240
    db 1,0,1,15,1,128,1,62,1,124,1,0,1,3,1,224,1,15,1,159,3,0,1,252
    db 1,0,1,7,1,224,1,62,1,0,1,249,1,240,1,7,1,192,2,0,1,7,1,192
    db 1,0,1,62,1,0,1,249,1,240,1,7,1,207,1,128,1,62,1,124,1,0,1,3
    db 1,224,1,124,1,31,3,0,1,252,1,0,1,7,1,224,1,62,1,0,1,249,1,240
    db 1,62,8,0,1,12,1,108,1,110,1,108,1,1,1,140,3,108,2,0,1,12,1,14
    db 3,108,1,12,1,102,1,192,15,0,1,12,2,108,1,12,1,108,1,102,1,192,1,0
    db 1,12,1,108,1,12,1,97,1,129,1,140,43,0,1,255,1,0,1,255,1,0,1,255
    db 1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255
    db 1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255
    db 35,0,1,7,2,255,1,62,1,0,1,248,1,63,1,254,1,1,1,255,1,240,1,127
    db 1,255,1,243,1,255,1,252,1,31,1,255,1,252,1,31,1,255,1,7,2,255,1,7
    db 1,255,1,193,1,255,1,254,3,0,1,7,1,192,1,0,1,63,1,248,1,249,1,240
    db 1,0,1,15,1,128,1,62,1,124,1,0,1,3,1,224,1,15,1,159,3,0,1,252
    db 1,0,1,7,1,224,1,62,1,0,1,249,1,240,1,7,1,192,2,0,1,7,2,255
    db 1,62,1,0,1,248,1,63,1,254,1,1,1,255,1,240,1,124,1,0,1,3,1,224
    db 1,15,1,159,1,255,1,252,1,31,1,255,1,0,1,7,1,224,1,7,1,255,1,193
    db 1,240,1,7,1,192,7,0,2,12,1,111,1,108,1,1,1,140,1,108,1,102,1,204
    db 2,0,1,12,1,15,1,108,1,12,1,108,1,12,1,108,1,96,15,0,2,12,1,108
    db 1,12,1,108,1,12,1,96,1,0,1,12,1,108,1,12,1,97,1,129,1,140,43,0
    db 1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0
    db 1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0
    db 1,255,1,0,1,255,1,0,1,255,35,0,1,7,2,255,1,62,1,0,1,248,1,63
    db 1,254,1,1,1,255,1,240,1,127,1,255,1,243,1,255,1,252,1,31,1,255,1,252
    db 1,31,1,255,1,7,2,255,1,7,1,255,1,193,1,255,1,254,3,0,1,7,1,255
    db 1,224,1,62,1,63,1,249,1,240,1,0,1,15,1,128,1,62,1,127,1,254,1,3
    db 1,255,1,252,1,31,1,255,1,128,1,0,1,252,1,0,1,7,1,224,1,62,1,0
    db 1,249,1,255,1,254,3,0,1,7,2,255,1,62,1,0,1,248,1,63,1,254,1,1
    db 1,255,1,240,1,124,1,0,1,3,1,224,1,15,1,159,1,255,1,252,1,31,1,255
    db 1,0,1,7,1,224,1,7,1,255,1,193,1,240,1,7,1,192,7,0,2,12,1,109
    db 1,231,1,193,1,143,1,204,1,99,1,143,1,128,1,0,1,15,1,141,1,236,1,12
    db 1,111,1,143,1,204,1,96,15,0,2,12,1,108,1,12,1,108,1,12,1,96,1,0
    db 1,15,1,207,1,143,1,193,1,129,1,143,1,128,42,0,1,255,1,0,1,255,1,0
    db 1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0
    db 1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0
    db 1,255,35,0,1,7,2,255,1,62,1,0,1,248,1,63,1,254,1,1,1,255,1,240
    db 1,127,1,255,1,243,1,255,1,252,1,31,1,255,1,252,1,31,1,255,1,7,2,255
    db 1,7,1,255,1,193,1,255,1,254,3,0,1,7,1,255,1,224,1,62,1,63,1,249
    db 1,240,1,0,1,15,1,128,1,62,1,127,1,254,1,3,1,255,1,252,1,31,1,255
    db 1,128,1,0,1,252,1,0,1,7,1,224,1,62,1,0,1,249,1,255,1,254,3,0
    db 1,7,2,255,1,62,1,0,1,248,1,63,1,254,1,1,1,255,1,240,1,124,1,0
    db 1,3,1,224,1,15,1,159,1,255,1,252,1,31,1,255,1,0,1,7,1,224,1,7
    db 1,255,1,193,1,240,1,7,1,192,7,0,2,12,1,108,1,224,1,97,1,141,1,140
    db 1,97,1,140,2,0,2,12,1,236,1,12,1,108,1,13,1,143,1,224,15,0,2,12
    db 1,108,1,12,1,108,1,15,1,224,1,0,1,13,1,140,1,12,1,1,1,129,1,140
    db 43,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255
    db 1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255
    db 1,0,1,255,1,0,1,255,1,0,1,255,35,0,1,7,1,192,1,0,1,63,1,192
    db 1,249,1,240,1,7,1,207,1,128,1,62,1,124,1,0,1,3,1,224,1,15,1,159
    db 3,0,1,252,1,0,1,7,1,224,1,62,1,0,1,249,1,240,1,7,1,192,2,0
    db 1,7,1,192,1,0,1,62,1,7,1,249,1,240,1,0,1,15,1,128,1,62,1,124
    db 1,0,1,3,1,227,1,240,1,31,3,0,1,252,1,0,1,7,1,224,1,62,1,0
    db 1,249,1,241,1,248,40,0,1,12,2,108,1,96,1,97,1,140,1,204,1,97,1,140
    db 1,1,1,128,2,12,3,108,1,12,1,204,1,97,1,128,14,0,1,12,2,108,1,12
    db 2,108,1,97,1,128,1,12,1,204,1,12,1,1,1,129,1,140,1,1,1,128,41,0
    db 1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0
    db 1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0
    db 1,255,1,0,1,255,1,0,1,255,35,0,1,7,1,192,1,0,1,63,1,192,1,249
    db 1,240,1,7,1,207,1,128,1,62,1,124,1,0,1,3,1,224,1,15,1,159,3,0
    db 1,252,1,0,1,7,1,224,1,62,1,0,1,249,1,240,1,7,1,192,2,0,1,7
    db 1,192,1,0,1,62,1,7,1,249,1,240,1,0,1,15,1,128,1,62,1,124,1,0
    db 1,3,1,227,1,240,1,31,3,0,1,252,1,0,1,7,1,224,1,62,1,0,1,249
    db 1,241,1,248,40,0,1,7,1,199,1,204,1,111,1,193,1,140,1,103,1,193,1,143
    db 1,225,1,128,1,15,1,236,1,103,1,199,1,204,1,12,1,108,1,97,1,128,14,0
    db 1,7,1,199,1,207,1,231,1,199,1,204,1,97,1,128,1,12,1,111,1,236,1,7
    db 1,193,1,143,1,225,1,128,41,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255
    db 1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255
    db 1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,1,0,1,255,35,0,1,7
    db 1,192,1,0,1,63,1,192,1,249,1,240,1,7,1,207,1,128,1,62,1,124,1,0
    db 1,3,1,224,1,15,1,159,3,0,1,252,1,0,1,7,1,224,1,62,1,0,1,249
    db 1,240,1,7,1,192,2,0,1,7,1,192,1,0,1,62,1,7,1,249,1,240,1,0
    db 1,15,1,128,1,62,1,124,1,0,1,3,1,227,1,240,1,31,3,0,1,252,1,0
    db 1,7,1,224,1,62,1,0,1,249,1,241,1,248,133,0,25,255,7,0,1,255,17,0
    db 1,1,13,0,1,255,17,0,1,1,13,0,1,255,8,0,3,255,6,0,1,1,13,0
    db 1,255,3,0,3,255,2,0,3,255,2,0,3,255,15,0,1,255,3,0,3,255,2,0
    db 3,255,2,0,3,255,4,0,3,255,72,0,1,195,24,193,7,0,1,195,17,0,1,1
    db 13,0,1,195,17,0,1,1,13,0,1,195,8,0,3,129,6,0,1,15,1,240,12,0
    db 1,195,3,0,3,129,2,0,3,129,2,0,3,129,15,0,1,195,3,0,3,129,2,0
    db 3,129,2,0,3,129,4,0,3,129,72,0,1,165,24,161,7,0,1,165,17,0,1,1
    db 13,0,1,165,17,0,1,1,13,0,1,165,8,0,3,129,6,0,1,8,1,16,12,0
    db 1,165,3,0,3,129,2,0,3,129,2,0,3,129,15,0,1,165,3,0,3,129,2,0
    db 3,129,2,0,3,129,4,0,3,129,72,0,1,153,24,145,7,0,1,153,17,0,1,1
    db 13,0,1,153,17,0,1,1,13,0,1,153,8,0,3,129,6,0,1,8,1,16,12,0
    db 1,153,3,0,3,129,2,0,3,129,2,0,3,129,15,0,1,153,3,0,3,129,2,0
    db 3,129,2,0,3,129,4,0,3,129,72,0,1,153,24,137,7,0,1,153,17,0,1,1
    db 13,0,1,153,17,0,1,1,13,0,1,153,8,0,3,129,6,0,1,8,1,16,12,0
    db 1,153,3,0,3,129,2,0,3,129,2,0,3,129,15,0,1,153,3,0,3,129,2,0
    db 3,129,2,0,3,129,4,0,3,129,72,0,1,165,24,133,7,0,1,165,17,0,1,1
    db 13,0,1,165,17,0,1,1,13,0,1,165,8,0,3,129,6,0,1,8,1,16,12,0
    db 1,165,3,0,3,129,2,0,3,129,2,0,3,129,15,0,1,165,3,0,3,129,2,0
    db 3,129,2,0,3,129,4,0,3,129,72,0,1,195,24,131,7,0,1,195,17,0,1,1
    db 13,0,1,195,17,0,1,1,13,0,1,195,8,0,3,129,6,0,1,8,1,16,12,0
    db 1,195,3,0,3,129,2,0,3,129,2,0,3,129,15,0,1,195,3,0,3,129,2,0
    db 3,129,2,0,3,129,4,0,3,129,72,0,25,255,7,0,1,255,17,0,1,1,13,0
    db 1,255,17,0,1,1,13,0,1,255,8,0,3,255,6,0,1,15,1,240,12,0,1,255
    db 3,0,3,255,2,0,3,255,2,0,3,255,15,0,1,255,3,0,3,255,2,0,3,255
    db 2,0,3,255,4,0,3,255,38,0,1,15,1,236,1,0,1,12,1,108,1,103,2,199
    db 1,192,1,12,1,103,1,207,1,143,1,231,1,193,1,236,1,111,1,231,1,199,1,192
    db 1,15,1,236,1,96,1,15,1,236,1,0,1,7,1,204,1,111,1,224,6,0,1,126
    db 1,56,1,192,1,254,1,126,1,0,1,248,1,254,1,0,1,254,1,252,1,56,1,252
    db 1,56,1,30,1,56,1,252,1,0,1,252,1,56,1,252,1,56,12,0,1,126,1,254
    db 1,124,1,198,1,124,1,252,1,0,1,254,1,252,1,56,1,252,1,56,1,30,1,56
    db 1,198,1,248,1,124,50,0,1,15,1,204,1,108,1,7,1,227,1,128,1,15,1,236
    db 1,111,1,231,1,199,1,192,49,0,1,7,2,199,1,195,1,192,1,15,1,231,1,204
    db 1,108,1,96,1,7,1,192,1,0,1,12,1,99,1,143,1,207,1,224,40,0,2,12
    db 1,0,1,12,1,110,1,97,1,140,1,108,1,96,1,12,1,97,1,140,1,204,1,12
    db 1,96,2,108,1,12,1,108,1,96,1,12,1,14,1,96,2,12,1,0,1,12,2,108
    db 7,0,1,192,1,108,3,192,1,0,1,204,1,192,1,0,1,24,1,198,1,108,1,198
    db 1,108,1,6,1,108,1,198,1,0,1,198,1,108,1,198,1,108,12,0,2,192,2,198
    db 1,24,1,198,1,0,1,24,1,198,1,108,1,198,1,108,1,6,1,108,1,230,1,204
    db 1,198,50,0,1,12,2,108,1,12,1,6,1,192,2,12,1,108,1,12,1,108,1,96
    db 49,0,1,12,2,108,1,102,1,0,1,1,1,140,1,110,1,108,1,96,1,12,1,96
    db 1,0,1,12,1,102,1,204,1,108,41,0,2,12,1,0,1,12,1,111,1,97,1,140
    db 1,12,1,96,1,12,1,97,1,140,1,108,1,12,1,96,2,108,2,12,1,96,1,12
    db 1,15,1,96,2,12,1,0,1,12,2,108,7,0,1,192,1,198,3,192,1,0,1,198
    db 1,192,1,0,1,24,4,198,1,6,2,198,1,0,4,198,12,0,3,192,1,198,1,24
    db 1,198,1,0,1,24,4,198,1,6,1,198,1,246,2,198,50,0,1,12,2,108,2,12
    db 1,96,2,12,1,108,2,12,1,96,50,0,1,108,1,224,1,108,1,0,1,1,1,140
    db 1,111,1,102,1,192,1,12,2,0,1,12,3,108,41,0,1,15,1,140,1,0,1,12
    db 1,109,1,225,1,140,1,12,1,96,1,12,1,97,1,140,1,111,1,140,1,96,1,108
    db 1,111,1,141,1,236,1,96,1,15,1,141,1,224,1,15,1,140,1,0,1,12,1,108
    db 1,111,1,128,6,0,1,124,1,198,1,192,1,248,1,124,1,0,1,198,1,248,1,0
    db 1,24,1,252,1,198,1,252,1,198,1,6,1,198,1,252,1,0,1,252,1,198,1,252
    db 1,198,12,0,1,124,1,248,1,222,1,198,1,24,1,252,1,0,1,24,1,252,1,198
    db 1,252,1,198,1,6,1,198,1,222,2,198,50,0,1,15,1,204,1,108,1,7,1,204
    db 1,96,1,15,1,140,1,111,1,141,1,236,1,96,49,0,1,1,1,205,1,97,1,207
    db 1,192,1,1,1,140,1,109,1,227,1,128,1,12,2,0,1,13,1,108,1,111,1,207
    db 1,128,40,0,2,12,1,0,1,12,1,108,1,225,1,140,1,12,1,96,1,6,1,193
    db 1,140,1,108,1,12,3,108,1,12,1,108,1,96,2,12,1,224,2,12,1,0,1,13
    db 2,108,7,0,1,6,1,254,2,192,1,6,1,0,1,198,1,192,1,0,1,24,1,216
    db 1,254,1,198,1,254,1,198,1,254,1,216,1,0,1,192,1,254,1,216,1,254,12,0
    db 1,6,1,192,2,198,1,24,1,216,1,0,1,24,1,216,1,254,1,198,1,254,1,198
    db 1,254,1,206,2,198,50,0,2,12,1,108,1,0,1,111,1,224,2,12,1,108,1,12
    db 1,108,1,96,49,0,1,7,1,14,1,103,1,12,1,96,1,1,1,140,1,108,1,225
    db 1,128,1,12,2,0,1,15,1,239,1,237,1,140,41,0,2,12,1,0,1,12,1,108
    db 1,97,1,140,1,108,1,96,1,6,1,193,1,140,1,204,1,12,3,108,1,12,1,108
    db 1,96,2,12,1,96,2,12,1,0,1,12,1,204,1,108,7,0,1,6,1,198,2,192
    db 1,6,1,0,1,204,1,192,1,0,1,24,1,204,5,198,1,204,1,0,1,192,1,198
    db 1,204,1,198,12,0,1,6,1,192,2,198,1,24,1,204,1,0,1,24,1,204,6,198
    db 1,204,1,198,1,24,49,0,2,12,1,108,1,0,1,108,1,96,2,12,1,108,1,12
    db 1,108,1,96,49,0,2,12,1,108,1,12,1,96,1,1,1,140,1,108,1,97,1,128
    db 1,12,1,97,1,128,1,14,1,236,1,108,1,204,41,0,1,15,1,239,1,224,1,7
    db 1,204,1,103,2,199,1,192,1,3,1,135,1,207,1,143,1,231,2,199,1,207,2,231
    db 1,192,1,15,1,236,1,96,1,15,1,239,1,224,1,7,1,103,1,207,1,224,6,0
    db 1,252,1,198,2,254,1,252,1,0,1,248,1,254,1,0,1,24,2,198,1,252,1,198
    db 1,124,2,198,1,0,1,192,3,198,12,0,1,252,1,254,1,126,2,124,1,198,1,0
    db 1,24,2,198,1,252,1,198,1,124,2,198,1,248,1,124,1,24,49,0,1,12,1,7
    db 1,207,1,239,1,204,1,96,1,12,1,7,1,207,2,231,1,192,49,0,1,15,1,231
    db 1,207,1,231,1,192,1,1,1,135,1,204,1,97,1,128,1,7,1,193,1,128,1,12
    db 2,108,1,111,1,224,255,0,73,0,30,70,33,0,96,70,64,71,35,0,25,70,7,0
    db 1,70,17,0,2,71,12,0,1,70,17,0,2,71,12,0,1,70,8,0,3,71,6,0
    db 2,71,12,0,1,70,3,0,3,71,2,0,3,71,2,0,3,71,15,0,1,70,3,0
    db 3,71,2,0,3,71,2,0,3,71,4,0,3,71,37,0,96,71,32,0,32,70,32,0
    db 32,69,32,0,0
