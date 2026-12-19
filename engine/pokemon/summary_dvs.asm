SummaryScreen_PrintDVs:
; Show the six stored DVs directly. They are packed as
; byte 0: HP/Atk, byte 1: Def/Spe, byte 2: Sp.Atk/Sp.Def.
; Display them in the same order as the EV page:
; row 14: HP, Spe
; row 15: Atk, Def
; row 16: SpA, SpD
; A natural 15 gets a star; a Hyper Trained stat gets an H.

	ld hl, wTempMonDVs
	call GetHyperTrainingFlags
	and a
	jr z, .no_hyper_tile
	ld de, SummaryScreenPageTilesGFX + HYPER_TRAINED_SHEET_TILE tiles
	ld hl, vTiles2 tile HYPER_TRAINED_TILE
	lb bc, BANK(SummaryScreenPageTilesGFX), 1
	call Request2bpp
.no_hyper_tile

	hlcoord 2, 14
	ld de, .DVHPstring
	call PlaceString
	hlcoord 11, 14
	ld de, .DVSpestring
	call PlaceString
	hlcoord 2, 15
	ld de, .DVAtkstring
	call PlaceString
	hlcoord 11, 15
	ld de, .DVDefstring
	call PlaceString
	hlcoord 2, 16
	ld de, .DVSpAstring
	call PlaceString
	hlcoord 11, 16
	ld de, .DVSpDstring
	call PlaceString

	ld a, [wTempMonDVs]
	swap a
	ld c, STAT_HP
	hlcoord 6, 14
	call .PrintDV
	ld a, [wTempMonDVs + 1]
	ld c, STAT_SPD
	hlcoord 15, 14
	call .PrintDV

	ld a, [wTempMonDVs]
	ld c, STAT_ATK
	hlcoord 6, 15
	call .PrintDV
	ld a, [wTempMonDVs + 1]
	swap a
	ld c, STAT_DEF
	hlcoord 15, 15
	call .PrintDV

	ld a, [wTempMonDVs + 2]
	swap a
	ld c, STAT_SATK
	hlcoord 6, 16
	call .PrintDV
	ld a, [wTempMonDVs + 2]
	ld c, STAT_SDEF
	hlcoord 15, 16
	; fallthrough

.PrintDV:
; a = packed DV byte (DV in the low nibble), c = stat, hl = tilemap destination
	and $f
	ld [wPokedexStatus], a
	push bc
	ld de, wPokedexStatus
	lb bc, PRINTNUM_LEADINGZEROS | 1, 2 ; bytes, digits
	call PrintNum
	pop bc
	; PrintNum leaves hl just past the two digits, where the marker goes.
	ld a, [wPokedexStatus]
	cp 15
	ld a, DV_STAR_TILE
	jr z, .place_marker
	push hl
	ld hl, wTempMonDVs
	ld a, [wPokedexStatus]
	call ApplyHyperTraining
	pop hl
	cp 15
	ret nz
	ld a, HYPER_TRAINED_TILE
.place_marker
	ld [hl], a
	ret

.DVHPstring:
	db "HP :@"
.DVAtkstring:
	db "Atk:@"
.DVDefstring:
	db "Def:@"
.DVSpestring:
	db "Spe:@"
.DVSpAstring:
	db "SpA:@"
.DVSpDstring:
	db "SpD:@"
