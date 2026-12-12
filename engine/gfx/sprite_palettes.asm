CopyBGGreenToOBPal7:
; Some overworld effects (Fly leaves, Cut leaves, Cut trees, Headbutt trees)
; have hard-coded OB palette 7 in their OAM data.
	ld a, PAL_OW_COPY_BG_GREEN
	ld c, a
	; fallthrough
CopySpritePalToOBPal7:
	ld a, c
	ld [wNeededPalIndex], a
	ld [wLoadedObjPal7], a
	ld de, wOBPals1 palette 7
	; fallthrough
CopySpritePal::
	push af
	push bc
	push hl
	push de
	; The follower starts from the time-of-day white (or the darkness
	; palette), then takes its species colours. While its ball is shown,
	; the slot has the overworld Poke Ball colours instead.
	ld a, [wNeededPalIndex]
	cp PAL_OW_FOLLOWER
	jr nz, .got_index
	ld a, [wFollowerBallTimer]
	and a
	ld a, PAL_OW_POKE_BALL
	jr nz, .got_index
	ld a, PAL_OW_FOLLOWER_WHITE
.got_index
	call GetSpritePalSource
	pop de
	push de
	push af
	ld bc, 1 palettes
	call FarCopyColorWRAM
	pop af
	; HL must point at the destination palette for ApplyWeatherTint; this is
	; the saved DE value popped back into HL.
	pop hl
	jr c, .weather_tint
	ld a, [wNeededPalIndex]
	cp PAL_OW_FOLLOWER
	jr nz, .not_follower
	ld a, [wFollowerBallTimer]
	and a
	jr nz, .weather_tint
	push hl
	call LoadFollowerSpeciesColors
	pop hl
	jr .weather_tint
.not_follower
	; Dynamic object palettes can be reloaded after the map's weather tint.
	; BG-copy palettes already contain that tint.
	cp FIRST_COPY_BG_PAL
	jr nc, .skip_weather_tint
.weather_tint
	ld c, 1
	newfarcall ApplyWeatherTint

.skip_weather_tint
	ld hl, wPalFlags
	bit NO_DYN_PAL_APPLY_F, [hl]
	jr nz, .skip_apply
	call ApplyOBPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
.skip_apply
	pop hl
	pop bc
	pop af
	ret

; Reload the Day Care mon's colors in OBJ palette slot c.
ReloadDayCareMonPal:
	push af
	push bc
	push hl
	ld a, c
	push af
	newfarcall LoadDayCareMonPal
	pop af
	ld hl, wOBPals1
	ld bc, 1 palettes
	call AddNTimes
	jr CopySpritePal.weather_tint ; pops hl, bc and af

; a = OW palette index; return its source palette in hl.
; Carry if it is a darkness palette.
GetSpritePalSource:
	ld c, a
	sub FIRST_COPY_BG_PAL
	jr c, .not_copy_bg
	ld hl, wBGPals1
	jr .add

.not_copy_bg
	push bc
	call GetMapTimeOfDay
	pop bc
	or ~IN_DARKNESS
	inc a
	jr nz, .not_darkness
	ld a, [wStatusFlags]
	bit 2, a ; Flash
	jr nz, .not_darkness
	ld a, [wPalFlags]
	bit USE_DAYTIME_PAL_F, a
	jr nz, .not_darkness
	ld a, c
	cp NUM_OW_TIME_OF_DAY_PALS
	jr nc, .not_darkness
	ld hl, DarknessOBPalette
	call .add
	scf
	ret

.not_darkness
	ld a, c
	sub NUM_OW_TIME_OF_DAY_PALS
	jr c, .time_of_day_pal
	ld hl, SingleObjectPals
	jr .add

.time_of_day_pal
	push bc
	call GetSpritePalDaytime
	ld hl, MapObjectPals
	ld bc, NUM_OW_TIME_OF_DAY_PALS palettes
	call AddNTimes
	pop bc
	ld a, c
.add
	ld bc, 1 palettes
	call AddNTimes
	and a
	ret

GetSpritePalDaytime:
	ld a, [wPalFlags]
	bit USE_DAYTIME_PAL_F, a
	ld a, DAY_F
	ret nz
	ld a, [wTimeOfDayPal]
	maskbits NUM_DAYTIMES
	ret

; Add the follower's two colours, as for the party minis, after the white in
; the follower palette at hl. Its black is drawn with the player's palette.
LoadFollowerSpeciesColors:
	call GetSpritePalDaytime
	push af
	ld de, 2 * COLOR_SIZE
	add hl, de
	push hl
	; wFollowerColors is in WRAMX bank 1: stage it in WRAM0 first
	ld hl, wFollowerColors
	ld de, wMonPalBuffer
	ld bc, 2 * COLOR_SIZE
	call CopyBytes
	pop de
	ldh a, [rWBK]
	push af
	ld a, BANK(wOBPals1)
	ldh [rWBK], a
	push de
	ld hl, wMonPalBuffer
	ld bc, 2 * COLOR_SIZE
	call CopyBytes
	pop hl
	pop bc ; WRAM bank
	pop af ; daytime
	push bc
	cp NITE_F
	call z, .Nite
	pop af
	ldh [rWBK], a
	ret

.Nite:
; Darken the species' colours like the NPC palettes:
; red * 9/16, green * 7/16, blue * 7/8.
	ld b, 2
.nite_loop
	push bc
	ld a, [hli]
	ld e, a ; gggrrrrr
	ld a, [hld]
	ld d, a ; 0bbbbbgg
	; green
	and %11
	ld c, a
	ld a, e
	and %11100000
	or c
	rlca
	rlca
	rlca
	ld c, a
	add a
	add a
	add a
	sub c
	swap a
	and %1111
	ld b, a
	; red
	ld a, e
	and %11111
	ld c, a
	add a
	add a
	add a
	add c
	rra
	rrca
	rrca
	rrca
	and %11111
	ld e, a
	; blue
	ld a, d
	rrca
	rrca
	and %11111
	ld c, a
	add a
	add a
	add a
	sub c
	rrca
	and %01111100
	ld d, a
	; pack
	ld a, b
	swap a
	add a
	and %11100000
	or e
	ld [hli], a
	ld a, b
	rrca
	rrca
	rrca
	and %11
	or d
	ld [hli], a
	pop bc
	dec b
	jr nz, .nite_loop
	ret

ApplyOBPals:
	; Keep the white lightning flash intact if a sprite palette is loaded
	; during it. CancelRainLightning rebuilds wOBPals2 from wOBPals1.
	ld a, [wWeatherFlags]
	bit WEATHER_LIGHTNING_F, a
	ret nz
	ld hl, wOBPals1
	ld de, wOBPals2
	ld bc, 8 palettes
	ld a, BANK(wGBCPalettes)
	jp FarCopyColorWRAM

MapObjectPals:
	table_width 1 palettes, MapObjectPals
INCLUDE "gfx/overworld/npc_sprites.pal"
	assert_table_length NUM_OW_TIME_OF_DAY_PALS * NUM_DAYTIMES ; morn, day, nite, eve

SingleObjectPals:
	table_width 1 palettes, SingleObjectPals
INCLUDE "gfx/overworld/npc_single_object.pal"
	assert_table_length NUM_OW_INDIVIDUAL_PALS

DarknessOBPalette:
	table_width 1 palettes, DarknessOBPalette
INCLUDE "gfx/overworld/npc_sprites_darkness.pal"
	assert_table_length NUM_OW_TIME_OF_DAY_PALS + NUM_OW_INDIVIDUAL_PALS