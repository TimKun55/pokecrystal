DisplayDexMonEvos:
	ld a, DEXENTRY_EVO
	ld [wPokedexEntryType], a
	call DisableSpriteUpdates
	callfar ClearSpriteAnims2
	farcall DexEvo_NextTiles
	farcall Pokedex_GetSelectedMon
	ld a, [wTempSpecies]
	ldh [hCurPartySpecies], a
	ldh [hCurSpecies], a
	ld [wTempMonSpecies], a
	farcall DexEvo_DrawFrame
	farcall InitPartyMenuOBPals ; before the palettes of the minis

	ld a, [wTempSpecies]
	ld [wCurDamage + 2], a
	callfar GetPreEvolution
	callfar GetPreEvolution
	ldh a, [hCurPartySpecies]
	ld [wTempSpecies], a
	ldh [hCurSpecies], a
	ld [wTempMonSpecies], a

	ld a, [wCurDamage]
	inc a
	call z, EVO_find_page

	ld de, .stage1_text
	hlcoord 6, 1
	call PlaceString

	ld a, [wCurDamage + 2]
	ld b, a
	ldh a, [hCurPartySpecies]
	cp b
	jr nz, .dont_arrow_stage1
	hlcoord 5, 2
	ld [hl], '→'
.dont_arrow_stage1	
	hlcoord 6, 2
	call EVO_sethlcoord

	; will be overwritten if we havent seen mon, and the option is enabled
	call GetPokemonName ; uses wNamedObjectIndex
IF EVO_HIDE_UNSEEN == TRUE
	call EVO_CheckSeenMon
	jr nz, .seen_1
	ld de, EVO_Unseen_Mon_text
.seen_1	
ENDC
	call PlaceString

	ld a, -1
	ld [wSummaryScreenFlags], a

	hlcoord 6, 2
	call EVO_sethlcoord
	call EVO_place_Mon_Types	

IF EVO_HIDE_UNSEEN == TRUE
	call EVO_CheckSeenMon
	jr z, .unseen_no_gfx_2
ENDC	
	call EVO_place_CaughtIcon
	call EVO_place_Mon_Icon
IF EVO_HIDE_UNSEEN == TRUE	
.unseen_no_gfx_2
ENDC

	xor a
	ld [wSummaryScreenFlags], a
	
	ldh a, [hCurPartySpecies]
	newfarcall GetSpeciesEvolutions
	ld a, BANK("Evolutions and Attacks")
	call GetFarByte ; if zero, no evos
	and a
	jr nz, .does_evo
	hlcoord 1, 4
	call EVO_place_line.got_coord
	hlcoord 3, 10 ; the middle of the space below the line
	ld de, .doesnt_evo_text
	call PlaceString
	hlcoord 5, 2
	ld [hl], ' '
	ret ; no Evos
.does_evo
	push hl
	push af ; manner of evo
	ld a, [wCurDamage]
	and a
	jr z, .normal_line
	; we're in a multi-page evo line
	pop hl ; dont need this value, just fix stack
	pop af ; dont need this value, just fix stack
	ld a, [wCurDamage] ; page num
	ld c, 3 ; evos per page
	call SimpleMultiply
	call EVO_set_multi_page_ptr
	ld a, d
	push hl ; manner of evo byte
	push af ; manner of evo
	ld a, [wCurDamage + 1] ; stage 2
	and a
	jr z, .normal_line
	hlcoord 6, 5
	ld de, .stage3_text
	call PlaceString
	ld b, 1 ; stage 3
	jr .cont
.normal_line
	hlcoord 6, 5
	ld de, .stage2_text
	call PlaceString
	ld b, 0 ; stage 2
.cont	
	hlcoord 6, 6
	call EVO_sethlcoord
	pop af ; manner of evo
	pop hl ; manner of EVO byte
	inc hl ; hl points to manner byte +1  
	
	ld c, 0 ; count
; get num of stage 2 evos
; MAIN LOOP START
.main_loop
	push bc ; count and stage
	push af ; manner of evo
	push hl ; manner of EVO byte + 1
	call EVO_place_line
	pop hl
	pop af
	push af
	push hl
; get Species	
	cp EVOLVE_STAT ; the first one with an extra byte
	jr c, .no_extra_1
	inc hl
.no_extra_1
	inc hl ; species byte
	ld a, BANK("Evolutions and Attacks")
	call GetFarWord ; species
	get_species_id
	ld [wNamedObjectIndex], a

	; will be overwritten if we havent seen mon, and the option is enabled
	call GetPokemonName ; uses wNamedObjectIndex
IF EVO_HIDE_UNSEEN == TRUE
	call EVO_CheckSeenMon
	jr nz, .seen_2
	ld de, EVO_Unseen_Mon_text
.seen_2	
ENDC
	call EVO_gethlcoord
	call PlaceString

	push af ; manner of evo
	push bc ; count and stage
	ld a, [wCurDamage + 2]
	ld b, a
	ld a, [wNamedObjectIndex]
	cp b
	jr nz, .dont_print_arrow
	dec hl
	ld [hl], '→'
	inc hl
.dont_print_arrow
	pop bc ; count and stage
	pop af ; manner of evo

	call EVO_place_Mon_Types
IF EVO_HIDE_UNSEEN == TRUE
	push af
	push bc
	call EVO_CheckSeenMon
	jr z, .unseen_no_gfx_1
ENDC
	call EVO_place_CaughtIcon
	call EVO_place_Mon_Icon
IF EVO_HIDE_UNSEEN == TRUE
.unseen_no_gfx_1
	pop bc
	pop af
ENDC
	call EVO_inchlcoord
; done printing species
	pop hl ; manner of evo byte +1
	pop af ; manner of evo
	push hl ; manner of evo byte +1
	push af ; manner of evo
; print evo info
	call EVO_place_method
	pop af ; manner of evo
	pop hl ; manner of evo byte +1
; get Next EVO Manner or 0	
	cp EVOLVE_STAT ; the first one with an extra byte
	jr c, .no_extra_2
	inc hl
.no_extra_2
	inc hl ; species
	inc hl
	inc hl ; points to next evo manner or 0
	ld a, BANK(EvosAttacksPointers)
	call GetFarByte
	pop bc ; previous count
	inc c ; current count
	inc hl ; if there's a next EVO entry, points to Evo +1 now
	push af ; manner of next evo
	ld a, c
	ld [wSummaryScreenFlags], a ; current page slot counter
	call EVO_go_to_slot
	pop af ; manner of next evo 
	and a ; checks if evo left in stage
	jr z, .done_stage

	push af
	ld a, c ; ld a, [wSummaryScreenFlags]
	cp 3
	jmp z, .exit_early_print_cont
	pop af
	jmp .main_loop
.done_stage
	xor a
	cp b
	jr nz, .done ; we were in stage 3
.done_stage2
	ld a, c ; count of stage 2
	cp 3
	jr nc, .done ; the page is full
	push bc ; count and stage
	ldh a, [hCurPartySpecies] ; stage 1 evo
	newfarcall GetSpeciesEvolutions
; Find the stage 2 mon that evolves, which is not always the first one.
.next_stage2
	ld a, BANK("Evolutions and Attacks")
	call GetFarByte ; manner of stage 1 evo ; if zero, no evos left
	and a
	jr z, .no_stage3
	cp EVOLVE_STAT ; the first one with an extra byte
	jr c, .no_extra_3
	inc hl
.no_extra_3
	inc hl
	inc hl ; species byte
	push hl
	ld a, BANK("Evolutions and Attacks")
	call GetFarWord ; stage 2 species
	ld b, h
	ld c, l
	ld hl, EvosAttacksPointers - 2
	add hl, bc
	add hl, bc
	ld a, BANK(EvosAttacksPointers)
	call GetFarWord
	ld a, BANK("Evolutions and Attacks")
	call GetFarByte ; manner of stage 2 evo ; if zero, no evos
	pop bc ; species byte
	and a
	jr nz, .got_stage3
	ld h, b
	ld l, c
	inc hl
	inc hl ; next evo manner or 0
	jr .next_stage2
.no_stage3
	pop bc
	jr .done
.got_stage3
	pop bc ; count and stage
	; stage 2 mon does evolve
	push hl ; manner of evo byte
	push af ; manner of evo
	; print Stage 3:
	call EVO_gethlcoord
	ld de, -SCREEN_WIDTH
	add hl, de
	ld de, .stage3_text
	inc b
	push bc
	call PlaceString
	pop bc
	pop af ; manner of evo
	pop hl ; manner of evo byte
	inc hl ; manner of evo byte +1
	jmp .main_loop
.done
	xor a
	ld [wPokedexEvoStage2], a
	ld [wPokedexEvoStage3], a
	ld a, [wCurDamage]
	and a
	jr nz, .done_multi
	ld a, [wSummaryScreenFlags]
	cp 1
	jr nz, .not_single
.not_single
	xor a
	ld [wSummaryScreenFlags], a
	ret
.done_multi
	ld a, b
	inc a
	ld [wSummaryScreenFlags], a
	ld a, -1
	ld [wCurDamage + 1], a
	ret

.stage1_text:
	db $6b, $6c, $6d, "1@"
.stage2_text:
	db $6b, $6c, $6d, "2@"
.stage3_text:
	db $6b, $6c, $6d, "3@"
.doesnt_evo_text:
	db "Does Not Evolve@"
.exit_early_print_cont
	pop af
	ld a, b ; current stage, 0 = stage 2, 1 = stage 3
	ld [wCurDamage + 1], a
	ret

EVO_go_to_slot:
; Start at the name of slot a, whatever the size of the text in the last slot.
	push hl
	push bc
	hlcoord 6, 6
	ld bc, 4 * SCREEN_WIDTH
	call AddNTimes
	call EVO_sethlcoord
	pop bc
	pop hl
	ret

EVO_sethlcoord:
	push af
	ld a, h
	ld [wPokedexEvoStage2], a
	ld a, l
	ld [wPokedexEvoStage3], a
	pop af
	ret
EVO_gethlcoord::
	push af
	ld a, [wPokedexEvoStage2]
	ld h, a
	ld a, [wPokedexEvoStage3]
	ld l, a
	pop af
	ret	
EVO_inchlcoord:
	push af
	push bc
	ld a, [wPokedexEvoStage2]
	ld h, a
	ld a, [wPokedexEvoStage3]
	ld l, a
	push hl
	ld b, 0
	ld c, SCREEN_WIDTH
	add hl, bc
	ld a, h
	ld [wPokedexEvoStage2], a
	ld a, l
	ld [wPokedexEvoStage3], a
	pop hl
	pop bc
	pop af
	ret

EVO_place_line:
; Separate the slot at the current coordinate from the one above it.
	call EVO_gethlcoord
	ld de, -(2 * SCREEN_WIDTH + 5)
	add hl, de
.got_coord
	ld bc, SCREEN_WIDTH - 1
	ld a, DEXEVO_TILE_DOTS
	jmp ByteFill

EVO_place_method:
; Print how to evolve, on one line of up to 14 characters.
; a = EVOLVE_* constant, hl = the bytes after it
	ld b, a
	ld a, BANK("Evolutions and Attacks")
	call GetFarByte
	ld c, a ; first parameter
	ld a, b
	cp EVOLVE_LEVEL
	jr z, EVO_level
	cp EVOLVE_ITEM
	jr z, EVO_item
	cp EVOLVE_HAPPINESS
	jr z, EVO_happiness
	cp EVOLVE_MOVE
	jmp z, EVO_move
IF DEF(EVOLVE_HELD_TIME)
	cp EVOLVE_HELD_TIME
	jmp z, EVO_held_time
ENDC
	cp EVOLVE_STAT
	jr z, EVO_stats
	cp EVOLVE_TRADE
	jr z, EVO_trade
IF DEF(EVOLVE_HELD)
	cp EVOLVE_HELD
	jr z, EVO_held
ENDC
IF DEF(EVOLVE_HELD_LEVEL)
	cp EVOLVE_HELD_LEVEL
	jmp z, EVO_held_level
ENDC
	ret

EVO_level:
; Return the coordinate after the level in hl.
	call EVO_gethlcoord
	ld a, '<DEX_LV_VRAM1>' ; lvl icon
	ld [hli], a
	ld a, c
	ld [wTextDecimalByte], a
	ld de, wTextDecimalByte
	lb bc, PRINTNUM_LEFTALIGN | 1, 2
	jmp PrintNum

EVO_item:
	ld a, c
	call EVO_gethlcoord
EVO_place_item_name:
; Print the name of item a at hl.
	ld [wNamedObjectIndex], a
	push hl
	call GetItemName
	pop hl
	jmp PlaceString

EVO_trade:
	call EVO_gethlcoord
	ld a, c ; item or -1
	cp -1
	ld de, .trade_text
	jmp z, PlaceString
	ld [hl], $6f ; link cable
	inc hl
	jr EVO_place_item_name
.trade_text:
	db "Trade@"

EVO_happiness:
	call EVO_gethlcoord
; The heart, sun and moon have the same colors in every dex color.
	push hl
	ld de, wAttrmap - wTilemap
	add hl, de
	ld a, DEXEVO_PAL_ICONS
	ld [hli], a
	ld [hli], a
	ld [hl], a
	pop hl
	ld a, c
	ld de, .anytime_text
	cp TR_ANYTIME
	jr z, .got_text
	ld de, .sunup_text
	cp TR_MORNDAY
	jr z, .got_text
	ld de, .nite_text
.got_text
	jmp PlaceString
.anytime_text:
	db $6e, "@"
.sunup_text:
	db $6e, $71, $72, "@"
.nite_text:
	db $6e, $73, "@"

EVO_stats:
	push hl ; level
	call EVO_level
	pop de
	inc de ; ATK_*_DEF constant
	push hl
	ld h, d
	ld l, e
	ld a, BANK("Evolutions and Attacks")
	call GetFarByte
	pop hl
	ld de, .atk_eq_def_text
	cp ATK_EQ_DEF
	jr z, .got_text
	ld de, .atk_gt_def_text
	cp ATK_GT_DEF
	jr z, .got_text
	ld de, .atk_lt_def_text
.got_text
	jmp PlaceString
.atk_eq_def_text:
	db " ATK=DEF@"
.atk_gt_def_text:
	db " ATK>DEF@"
.atk_lt_def_text:
	db " ATK<DEF@"

EVO_move:
	ld a, BANK("Evolutions and Attacks")
	call GetFarWord
	get_move_id
	ld [wNamedObjectIndex], a
	call GetMoveName
	call EVO_gethlcoord
	jmp PlaceString

IF DEF(EVOLVE_HELD)
EVO_held:
	call EVO_gethlcoord
	ld a, '+'
	ld [hli], a
	ld a, c
	jr EVO_place_item_name
ENDC

IF DEF(EVOLVE_HELD_LEVEL)
EVO_held_level:
; There is room for 8 letters of the item.
	push bc ; item
	inc hl ; level
	ld a, BANK("Evolutions and Attacks")
	call GetFarByte
	ld c, a
	call EVO_level
	inc hl
	ld a, '+'
	ld [hli], a
	inc hl
	pop bc
	ld a, c
	jmp EVO_place_item_name
ENDC

IF DEF(EVOLVE_HELD_TIME)
EVO_held_time:
; The icons are at the end of the line, so there is room for 10 letters of
; the item, or 11 at night.
	push hl
	call EVO_gethlcoord
	push hl
	ld a, '+'
	ld [hli], a
	inc hl
	ld a, c
	call EVO_place_item_name
	pop bc ; start of the line
	pop hl
	inc hl ; TR_* constant
	ld a, BANK("Evolutions and Attacks")
	call GetFarByte
	cp TR_ANYTIME
	ret z
	ld d, a
	ld hl, 12 + wAttrmap - wTilemap
	add hl, bc
	ld a, DEXEVO_PAL_ICONS
	ld [hli], a
	ld [hl], a
	ld hl, 12
	add hl, bc
	ld a, d
	ld de, EVO_happiness.sunup_text + 1 ; without the heart
	cp TR_MORNDAY
	jr z, .got_text
	inc hl
	ld de, EVO_happiness.nite_text + 1
.got_text
	jmp PlaceString
ENDC

EVO_place_Mon_Types:
	push af
	push bc
	push hl
	ldh a, [hCurSpecies]
	push af
	ldh a, [hCurPartySpecies]
	ld a, [wTempSpecies]
	ldh [hCurSpecies], a	
	call GetBaseData

IF EVO_HIDE_UNSEEN == TRUE
	call EVO_CheckSeenMon
	jr nz, .seen_done_1
	ld c, 18 ; index of ???
	jr .skip_to_unk_1
.seen_done_1
ENDC

; set up the palette based on the current mon slot
	ld a, [wBaseType1]

IF SWAP_DARK_GHOST_TYPES == TRUE
	call Evo_page_Swap_Dark_Ghost
ENDC
	ld c, a
	predef GetMonTypeIndex

IF EVO_HIDE_UNSEEN == TRUE
.skip_to_unk_1
ENDC	
	ld d, c
	ld a, [wBaseType2]
IF SWAP_DARK_GHOST_TYPES == TRUE
	call Evo_page_Swap_Dark_Ghost
ENDC
	ld c, a ; type 2
	predef GetMonTypeIndex
	ld b, d

IF EVO_HIDE_UNSEEN == TRUE
	push de
	push bc
	call EVO_CheckSeenMon
	jr nz, .seen_done_2
	pop bc
	pop de
	ld c, 18 ; index of ???
	jr .skip_to_unk_2
.seen_done_2
	pop bc
	pop de
.skip_to_unk_2
ENDC

IF USE_GEN3_STYLE_TYPE_GFX == TRUE
	call .determine_paladdr ; pal 1, 2, 3, or 4
	farcall LoadDexTypePals
ENDC

	ld a, [wBaseType1]

IF SWAP_DARK_GHOST_TYPES == TRUE
	call Evo_page_Swap_Dark_Ghost
ENDC

	ld c, a
	predef GetMonTypeIndex
	ld a, c

IF EVO_HIDE_UNSEEN == TRUE
	push af
	call EVO_CheckSeenMon
	jr nz, .seen_done_3
	pop af ; unload stack
	ld a, 18 ; index of ???
	jr .done_3
.seen_done_3
	pop af
.done_3
ENDC

IF USE_GEN3_STYLE_TYPE_GFX == TRUE
	ld hl, TypeLightIconGFX
	ld bc, 4 * TILE_SIZE
	call AddNTimes
	ld d, h
	ld e, l
	call .determine_mon_slot
	call .load_icon
ENDC

	call EVO_type_gethlcoord

IF USE_GEN3_STYLE_TYPE_GFX == TRUE
	ld a, c
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [hl], a
ELSE
; IF USE_GEN3_STYLE_TYPE_GFX == FALSE
	call DEX_EVO_NO_CUSTOM_GFX_PrintType_Short
ENDC

; 2nd Type
	ld a, [wBaseType1]
	ld b, a
	ld a, [wBaseType2]
	cp b
	jr z, .done

IF SWAP_DARK_GHOST_TYPES == TRUE
	call Evo_page_Swap_Dark_Ghost
ENDC

	ld c, a ; type 2
	predef GetMonTypeIndex
	ld a, c ; type 2

IF EVO_HIDE_UNSEEN == TRUE
	push af
	call EVO_CheckSeenMon
	jr nz, .seen_done_4
	pop af
	ld a, 18 ; index of ???
	jr .skip_to_unk_4
.seen_done_4
	pop af
.skip_to_unk_4
ENDC

IF USE_GEN3_STYLE_TYPE_GFX == TRUE
; load type 2 tiles
	ld hl, TypeDarkIconGFX ; DexTypeDarkIconGFX
	ld bc, 4 * TILE_SIZE
	call AddNTimes
	ld d, h
	ld e, l
	call .determine_mon_slot
	add 4
	call .load_icon
ENDC
	
	call EVO_type2_gethlcoord

IF USE_GEN3_STYLE_TYPE_GFX == TRUE
	ld a, c
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [hl], a
ELSE
; IF USE_GEN3_STYLE_TYPE_GFX == FALSE
	call DEX_EVO_NO_CUSTOM_GFX_PrintType_Short 
ENDC

.done
	pop af
	ldh [hCurSpecies], a
	pop hl
	pop bc
	pop af
	ret

IF USE_GEN3_STYLE_TYPE_GFX == TRUE
.determine_mon_slot:
; a = the first tile of this slot, from the first one of the page
	ld a, [wSummaryScreenFlags]
	inc a
	cp 3
	jr c, .got_slot
	ld a, 3
.got_slot
	add a
	add a
	add a
	ret

.load_icon:
; Load the icon at de to tile a. Return its tile in the BG map in c.
	ld c, a
	push bc
	farcall DexEvo_LoadTypeIcon
	pop bc
	ld a, [wDexEvoTypeTile]
	add c
	ld c, a
	ret

.determine_paladdr:
	ld a, [wSummaryScreenFlags]
	ld de, wBGPals1 palette 1 ; + 2
	cp -1
	ret z
	ld de, wBGPals1 palette 2 ; + 2
	and a
	ret z
	ld de, wBGPals1 palette 3 ; + 2
	cp 1
	ret z
	ld de, wBGPals1 palette 4 ; + 2
	ret
ENDC

EVO_type_gethlcoord:
; The types are above the name, with the last one at the right edge.
	push bc
	push af
	ld a, [wBaseType1]
	ld b, a
	ld a, [wBaseType2]
	cp b
	ld bc, 10 - SCREEN_WIDTH
	jr z, EVO_type2_gethlcoord.got_offset
	ld bc, 6 - SCREEN_WIDTH
	jr EVO_type2_gethlcoord.got_offset

EVO_type2_gethlcoord:
	push bc
	push af
	ld bc, 10 - SCREEN_WIDTH
.got_offset
	call EVO_gethlcoord
	add hl, bc
	pop af
	pop bc
	ret

EVO_place_Mon_Icon:
	push af
	push bc
	push de
	push hl
	ld a, [wSummaryScreenFlags]
	inc a
	ldh [hObjectStructIndex], a
	ld hl, LoadMenuMonIcon
	ld a, BANK(LoadMenuMonIcon)
	ld e, MONICON_DEX
	rst FarCall
	
	pop hl
	pop de
	pop bc
	pop af
	ret

EVO_find_page:
; Set the page to the one that has the selected mon,
; or to the first one if it is not a stage 2 mon.
	ld a, [wCurDamage + 2]
	get_species_index
	ld d, h
	ld e, l
	ldh a, [hCurPartySpecies] ; stage 1 evo
	newfarcall GetSpeciesEvolutions
	lb bc, 0, 3 ; page, evos left on it
.loop
	ld a, BANK("Evolutions and Attacks")
	call GetFarByte ; manner of evo ; if zero, no evos left
	and a
	jr z, .not_found
	cp EVOLVE_STAT ; the first one with an extra byte
	jr c, .no_extra
	inc hl
.no_extra
	inc hl
	inc hl ; species
	push hl
	ld a, BANK("Evolutions and Attacks")
	call GetFarWord
	ld a, l
	cp e
	jr nz, .next
	ld a, h
	cp d
.next
	pop hl
	jr z, .got_page
	inc hl
	inc hl ; next evo manner or 0
	dec c
	jr nz, .loop
	inc b
	ld c, 3
	jr .loop
.not_found
	ld b, a ; 0
.got_page
	ld a, b
	ld [wCurDamage], a
	ret

EVO_set_multi_page_ptr:
; a = evos on the pages before this one
	ld c, a
	ld a, [wCurDamage + 1]
	; if we're continuing the stage 3 mons,
	; the stage 2 mon had one of those slots and isn't in the evo list
	and a
	jr nz, .start
	inc c
.start
	push bc
	ldh a, [hCurPartySpecies] ; stage 1 evo
	newfarcall GetSpeciesEvolutions
	ld a, [wCurDamage + 1]
	and a 
	call nz, .get_stage2
.loop
	ld a, BANK("Evolutions and Attacks")
	call GetFarByte ; manner of evo ; if zero, no evos
	ld d, a
	pop bc ; 4th entry, 7th entry, etc 
	dec c
	ld a, c
	and a
	ret z ; hl should be pointing at "espeon"'s manner of EVO byte ptr
	push bc
	; check for 0? shouldnt encounter 0
	ld a, d
	cp EVOLVE_STAT ; the first one with an extra byte
	jr c, .no_extra_4
	inc hl
.no_extra_4
	inc hl
	inc hl ; species
	inc hl
	inc hl ; next EVO manner byte
	jr .loop
.get_stage2:
	ld a, BANK("Evolutions and Attacks")
	call GetFarByte ; manner of evo ; if zero, no evos
	; check for 0? shouldnt encounter 0
	cp EVOLVE_STAT ; the first one with an extra byte
	jr c, .no_extra_5
	inc hl
.no_extra_5
	inc hl
	inc hl ; species byte
	ld a, BANK("Evolutions and Attacks")
	call GetFarWord ; stage 2 species
	ld b, h
	ld c, l
	ld hl, EvosAttacksPointers - 2
	add hl, bc
	add hl, bc
	ld a, BANK(EvosAttacksPointers)
	jmp GetFarWord	

EVO_place_CaughtIcon:
	push hl
	push de
	push bc
	push af
	ld a, [wTempSpecies]
	call CheckCaughtMon
	and a
	jr z, .done
	call EVO_gethlcoord
	ld de, -(SCREEN_WIDTH + 1)
	add hl, de
	ld [hl], DEXEVO_TILE_BALL
.done
	pop af
	pop bc
	pop de
	pop hl
	ret

IF SWAP_DARK_GHOST_TYPES == TRUE
Evo_page_Swap_Dark_Ghost:
	cp GHOST
	jr nz, .check_dark
	ld a, DARK
	jr .done
.check_dark
	cp DARK
	jr nz, .done
	ld a, GHOST
.done
	ret
ENDC

IF USE_GEN3_STYLE_TYPE_GFX == FALSE
DEX_EVO_NO_CUSTOM_GFX_PrintType_Short:
; Print type a at hl.
	push hl
IF EVO_HIDE_UNSEEN == TRUE	
	push af
	call EVO_CheckSeenMon
	jr nz, .seen
	pop af ; discarding
	ld a, 18 ; index of ???
	jr .done
.seen
	pop af
.done
ENDC
	ld hl, .Types
	ld bc, 4 ; since each entry is 4 bytes
	call AddNTimes
	ld d, h
	ld e, l
	pop hl
	inc hl
	jmp PlaceString

.Types
	db "NRM@"
	db "FIT@"
	db "FLY@"
	db "PSN@"
	db "GRD@"
	db "RCK@"
	db "BUG@"
	db "GHS@"
	db "STL@"
	db "FIR@"
	db "WAT@"
	db "GRS@"
	db "ELC@"
	db "PSY@"
	db "ICE@"
	db "DRG@"
	db "DRK@"
	db "FAI@"
	db "???@"
ENDC

IF EVO_HIDE_UNSEEN == TRUE
EVO_CheckSeenMon:
	push de
	push hl
	ld a, [wNamedObjectIndex]
	call CheckSeenMon
	pop hl
	pop de
	and a ; 0 means unseen, 1 is seen
	; jr nz, .seen_mon
	; ld de, .EVO_Unseen_Mon_text
; .seen_mon
	ret

EVO_Unseen_Mon_text:
	db "?????@"
ENDC
