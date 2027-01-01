LoadMonBaseTypePal:
	; destination address of Palette and Slot is passed in 'de'
	; Type Index (already fixed/adjusted if a Special Type) is passed in 'c'
	ld hl, TypeIconPals ; pointer to the Type Colors designated in gfx\types_cats_status_pals.asm
	ld a, c ; c is the Type Index
	add a
	ld c, a
	ld b, 0
	add hl, bc
	ld bc, 2
	jp FarCopyColorWRAM

LoadSingleBlackPal:
	; Destination address of the Palette and Slot is passed in 'de'
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	xor a ; the color black is $0000
	ld [de], a
	inc de
	ld [de], a
	inc de

	pop af
	ldh [rWBK], a
	ret

LoadDexTypePals:
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld a, $ff ; white
	ld [de], a
	inc de
	ld [de], a
	inc de
	pop af
	ldh [rWBK], a	

	ld hl, TypeIconPals
	ld a, b
	add a
	push bc
	ld c, a
	ld b, 0
	add hl, bc
	ld bc, 2
	push de
	call FarCopyColorWRAM
	pop de

	ld hl, TypeIconPals
	pop bc
	ld a, c
	add a
	ld c, a
	ld b, 0
	add hl, bc
	inc de
	inc de
	ld bc, 2
	push de
	call FarCopyColorWRAM
	pop de
	inc de
	inc de

	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld a, $ff ; white
	ld [de], a
	inc de
	ld [de], a
	inc de
	pop af
	ldh [rWBK], a
	ret

CheckShininess:
; Check if a mon is shiny from the personality word in its DV/personality block.
; bc points at the start of the mon's DV block.
; Return carry if shiny.

	ld h, b
	ld l, c
rept MON_PERSONALITY - MON_DVS
	inc hl
endr
	ld a, [hl]
	and SHINY_MASK
	jr z, .not_shiny

; shiny
	scf
	ret

.not_shiny
	and a
	ret
	
LoadCPaletteBytesFromHLIntoDE:
	; Loads the number of Palettes passed in 'c' when called
	; Source address is 'hl'
	; Destination address is 'de'
	ldh a, [rWBK]
	push af
	ld a, BANK("GBC Video")
	ldh [rWBK], a
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	pop af
	ldh [rWBK], a
	ret

InitPartyMenuStatusPals:
	ld hl, StatusIconPals
	ld c, $1 ; PSN Index
	ld b, 0
	add hl, bc
	add hl, bc
	ld de, wBGPals1 palette 4 + 2 ; Color 2 of Palette 4 (Light Gray Pixels)
	ld bc, 2 ; 1 Color (2 bytes)
	call FarCopyColorWRAM

	ld hl, StatusIconPals
	ld c, $2 ; PAR Index
	ld b, 0
	add hl, bc
	add hl, bc
	ld de, wBGPals1 palette 5 + 2 ; Color 2 of Palette 5 (Light Gray Pixels)
	ld bc, 2 ; 1 Color (2 bytes)
	call FarCopyColorWRAM

	ld hl, StatusIconPals
	ld c, $3 ; SLP Index
	ld b, 0
	add hl, bc
	add hl, bc
 	ld de, wBGPals1 palette 6 + 2 ; Color 2 of Palette 6 (Light Gray Pixels)
	ld bc, 2 ; 1 Color (2 bytes)
	call FarCopyColorWRAM

	ld hl, StatusIconPals
	ld c, $4 ; BRN Index
	ld b, 0
	add hl, bc
	add hl, bc
	ld de, wBGPals1 palette 4 + 4 ; Color 3 of Palette 4 (Dark Gray Pixels)
	ld bc, 2 ; 1 Color (2 bytes)
	call FarCopyColorWRAM

	ld hl, StatusIconPals
	ld c, $5 ; FRZ Index
	ld b, 0
	add hl, bc
	add hl, bc
	ld de, wBGPals1 palette 5 + 4 ; Color 3 of Palette 5 (Dark Gray Pixels)
	ld bc, 2 ; 1 Color (2 bytes)
	jp FarCopyColorWRAM

DecodeMoveTypeCategory:
; Decode a raw MOVE_TYPE byte, in which the category is packed into
; the top 2 bits and the type into the low 6 bits (see type_constants.asm).
; input:  a = raw MOVE_TYPE byte
; output: b = category index (0 = PHYSICAL, 1 = SPECIAL, 2 = STATUS)
;         c = type index (0 = NORMAL .. 17 = FAIRY)
; clobbers: a
	push af
	and ~TYPE_MASK
	swap a
	srl a
	srl a
	dec a
	ld b, a
	pop af
	and TYPE_MASK
	ld c, a
	ret

GetMoveTypeCategory:
; Decode the MOVE_TYPE byte of a move.
; input:  c = move ID. Passed in c, not a, because farcall
;         overwrites a (and hl) with the bank/address, while
;         FarCall preserves bc and de.
; output: b = category index, c = type index (see DecodeMoveTypeCategory)
; clobbers: a, hl, bc
	ld a, c
	ld hl, Moves + MOVE_TYPE - MOVE_LENGTH
	ld bc, MOVE_LENGTH
	call AddMoveTimes
	ld a, BANK(Moves)
	call GetFarByte
	jp DecodeMoveTypeCategory

GetBattleMoveTypeCategory:
; Decode the MOVE_TYPE byte of wPlayerMoveStruct, applying the
; Hidden Power override: for Hidden Power, the displayed type is the
; DV-derived type (see GetHiddenPowerType), not the stored NORMAL type.
; output: b = category index, c = display type index
; clobbers: a, de
	call .Decode
	ld a, [wPlayerMoveStruct + MOVE_ANIM]
	cp_move HIDDEN_POWER
	ret nz
	push bc
	ld de, wBattleMonDVs
	farcall GetHiddenPowerType ; type returned in b (and a)
	ld a, b
	pop bc
	ld c, a
	ret

.Decode:
	ld a, [wPlayerMoveStruct + MOVE_TYPE]
	jp DecodeMoveTypeCategory

LoadCategoryIconPalette:
; Load the 2 colors of category b into the palette at de (color 1).
; Preserves bc and de.
	ld hl, CategoryIconPals
	ld a, b
	add a ; doubles the Category Index
	add a ; quadruples the Category Index (entries are 4 bytes: 2 colors)
	push bc
	ld c, a
	ld b, 0
	add hl, bc
	ld bc, 4 ; 2 colors (4 bytes)
	push de
	call FarCopyColorWRAM
	pop de
	pop bc
	ret

LoadTypeIconPalette:
; Load the 1 color of type c into the palette at de (color 1).
; Preserves bc and de.
	ld hl, TypeIconPals
	ld a, c
	add a ; doubles the index (entries are 2 bytes: 1 color)
	push bc
	ld c, a
	ld b, 0
	add hl, bc
	ld bc, 2 ; 1 color (2 bytes)
	push de
	call FarCopyColorWRAM
	pop de
	pop bc
	ret

LoadCategoryAndTypePals:
; Load a category + type icon palette into the palette at de (color 1):
; the category colors at color 1-2, the type color at color 3. Color 0
; (white) is left untouched, so the caller must ensure it is set.
; input: b = category index, c = type index, de = palette + 2
	call LoadCategoryIconPalette
	inc de
	inc de
	inc de
	inc de ; skip the 2 category colors, now at color 3
	jp LoadTypeIconPalette

LoadBattleCategoryAndTypePals:
	call GetBattleMoveTypeCategory ; b = category, c = display type
	; Ensure color 0 of palette 5 is white (1bpp type icon background).
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld a, LOW(PALRGB_WHITE)
	ld de, wBGPals1 palette 5
	ld [de], a
	inc de
	ld a, HIGH(PALRGB_WHITE)
	ld [de], a
	pop af
	ldh [rWBK], a
	ld de, wBGPals1 palette 5 + 2
	jp LoadCategoryAndTypePals
	
LoadEnemyBattleCGBLayoutStatusIconPalette:
	ld bc, 0	
	farcall Enemy_CheckToxicStatus
	jr nc, .check_status_nottoxic
	ld c, 7
.check_status_nottoxic
	ld a, 7
	cp c ; checking if we are Toxic'd
	jr z, .enemy_gotstatus ; yes, we are toxic
	ld de, wEnemyMonStatus
	predef GetStatusConditionIndex
	ld a, d
	and a
	ret z ; .no_status
	cp $6 ; faint
	ret z
.enemy_gotstatus
	ld d, a
LoadEnemyStatusIconPalette:
	ld a, [wEnemySubStatus2]
	ld de, wEnemyMonStatus
	farcall GetStatusConditionIndex ; status cond. index returned in 'd'
	ld hl, StatusIconPals ; from gfx\types_cats_status_pals.asm
	ld c, d
	ld b, 0
	add hl, bc ; add the index twice because file is list of colors 2 bytes each
	add hl, bc
	ld de, wBGPals1 palette 6 + 4 ; slot 3 of Palette 6
	ld bc, 2 ; two bytes, 1 color
	jp FarCopyColorWRAM
	
LoadPlayerBattleCGBLayoutStatusIconPalette:
	ld bc, 0	
	farcall Player_CheckToxicStatus
	jr nc, .check_status_nottoxic
	ld c, 7
.check_status_nottoxic
	ld a, 7
	cp c ; checking if we are Toxic'd
	jr z, .player_gotstatus ; yes, we are toxic
	ld de, wBattleMonStatus
	farcall GetStatusConditionIndex
	ld a, d
	and a
	ret z ; .no_status
	cp $6 ; faint
	ret z
.player_gotstatus
	ld d, a
	jp LoadPlayerStatusIconPalette
LoadSummaryScreenStatusIconPalette:
	ld de, wTempMonStatus
	predef GetStatusConditionIndex
	; index is in 'd'
LoadPlayerStatusIconPalette:
	; given: Status condition index in 'd'
	ld c, d
	ld de, wBGPals1 palette 6 + 2 ; slot 2 of pal 6
LoadStatusIconPalette:
	; given: Status condition index in 'c', destination in 'de'
	ld hl, StatusIconPals
	ld b, 0
	add hl, bc ; pointers are 2 bytes long, so double the index to point at the right color
	add hl, bc
	ld bc, 2 ; number of bytes of the color, 2 bytes per slot
	jp FarCopyColorWRAM

Unused_CheckShininess:
; Return carry if the DVs at hl are all 10 or higher.

; Attack
	ld a, [hl]
	cp 10 << 4
	jr c, .not_shiny

; Defense
	ld a, [hli]
	and %1111
	cp 10
	jr c, .not_shiny

; Speed
	ld a, [hl]
	cp 10 << 4
	jr c, .not_shiny

; Special
	ld a, [hl]
	and %1111
	cp 10
	jr c, .not_shiny

; shiny
	scf
	ret

.not_shiny
	and a
	ret

InitPartyMenuPalettes:
	ld hl, PalPacket_PartyMenu
	call CopyFourPalettes

	ld hl, PartyMenuGenderPalette
	ld de, wBGPals1 palette 0
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM
	
	call InitPartyMenuOBPals
	call InitPartyMenuMonPals
	jmp WipeAttrmap

LoadTrainerClassPaletteAsNthBGPal:
	ld a, [wTrainerClass]
	call GetTrainerPalettePointer
	ld a, e
	jr LoadNthMiddleBGPal

LoadMonPaletteAsNthBGPal:
	ldh a, [hCurPartySpecies]
	call _GetMonPalettePointer
	ld a, e
	bit 7, a
	jr z, LoadNthMiddleBGPal
	and $7f
	inc hl
	inc hl
	inc hl
	inc hl

LoadNthMiddleBGPal:
	push hl
	ld hl, wBGPals1
	ld de, 1 palettes
.loop
	and a
	jr z, .got_addr
	add hl, de
	dec a
	jr .loop

.got_addr
	ld e, l
	ld d, h
	pop hl
	jmp LoadPalette_White_Col1_Col2_Black

;ApplyMonOrTrainerPals:
;	call CheckCGB
;	ret z
;	ld a, e
;	and a
;	jr z, .get_trainer
;	ld a, [hCurPartySpecies]
;	call GetMonPalettePointer
;	jr .load_palettes
;
;.get_trainer
;	ld a, [wTrainerClass]
;	call GetTrainerPalettePointer
;
;.load_palettes
;	ld de, wBGPals1
;	call LoadPalette_White_Col1_Col2_Black
;	call WipeAttrmap
;	call ApplyAttrmap
;	call ApplyPals
;	ret
;
ApplyHPBarPals:
	ld a, [wWhichHPBar]
	and a
	jr z, .Enemy
	cp $1
	jr z, .Player
	cp $2
	jr z, .PartyMenu
	ret

.Enemy:
	ld de, wBGPals2 palette PAL_BATTLE_BG_ENEMY_HP color 1
	jr .okay

.Player:
	ld de, wBGPals2 palette PAL_BATTLE_BG_PLAYER_HP color 1

.okay
	ld l, c
	ld h, $0
	add hl, hl
	add hl, hl
	ld bc, HPBarPals
	add hl, bc
	ld bc, 4
	ld a, BANK(wBGPals2)
	call FarCopyWRAM
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

.PartyMenu:
	ld e, c
	inc e
	hlcoord 11, 1, wAttrmap
	ld bc, 2 * SCREEN_WIDTH
	ldh a, [hCurPartyMon]
.loop
	and a
	jr z, .done
	add hl, bc
	dec a
	jr .loop

.done
	lb bc, 2, 8
	ld a, e
	jmp FillBoxCGB

LoadSummaryScreenPals:
	call CheckCGB
	ret z
	ld hl, SummaryScreenPals
	ld b, 0
	add hl, bc
	add hl, bc
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld a, [hli] ; byte 1 of the summary screen page color
	ld [wBGPals1 palette 2], a ; into slot 1 byte 1 of pal 2
	ld [wBGPals1 palette 6 + 4], a ; into slot 2 byte 1 of pal 6
	ld a, [hl]
	ld [wBGPals1 palette 2 + 1], a ; into slot 1 byte 2 of pal 2
	ld [wBGPals1 palette 6 + 5], a ; into slot 2 byte 2 of pal 6

	xor a ; loading black into slot 4 of pal 6 and 7
	ld [wBGPals1 palette 6 + 6], a
	ld [wBGPals1 palette 6 + 7], a
	ld [wBGPals1 palette 7 + 6], a
	ld [wBGPals1 palette 7 + 7], a

	pop af
	ldh [rWBK], a
	call ApplyPals
	ld a, $1
	ret

LoadMailPalettes:
	ld l, e
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, .MailPals
	add hl, de
	ld de, wBGPals1
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM
	call ApplyPals
	call WipeAttrmap
	jmp ApplyAttrmap

.MailPals:
INCLUDE "gfx/mail/mail.pal"

INCLUDE "engine/gfx/cgb_layouts.asm"

CopyFourPalettes:
	ld de, wBGPals1
	ld c, 4

CopyPalettes:
.loop
	push bc
	ld a, [hli]
	push hl
	call GetPredefPal
	call LoadHLPaletteIntoDE
	pop hl
	pop bc
	dec c
	jr nz, .loop
	ret

GetPredefPal:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, PredefPals
	add hl, bc
	ret

LoadHLPaletteIntoDE:
	ld c, 1 palettes
LoadHLBytesIntoDE:
	ldh a, [rWBK]
	push af
	ld a, BANK(wOBPals1)
	ldh [rWBK], a
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop
	pop af
	ldh [rWBK], a
	ret

LoadPalette_White_Col1_Col2_Black:
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a

	ld a, LOW(PALRGB_WHITE)
	ld [de], a
	inc de
	ld a, HIGH(PALRGB_WHITE)
	ld [de], a
	inc de

	ld c, 2 * COLOR_SIZE
.loop
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .loop

	xor a
	ld [de], a
	inc de
	ld [de], a
	inc de

	pop af
	ldh [rWBK], a
	ret

ApplyWhiteTransparency:
; Blend the BGR555 colour in bc halfway towards white (31, 31, 31), so each
; channel becomes (channel >> 1) + 16.
	res 7, b ; clear the unused 16th colour bit
	res 2, b ; and blue's LSB, so the shifts can't bleed between channels
	ld a, c
	and LOW(palred 30 + palgreen 30 + palblue 30) ; ditto for red and green
	srl b
	rra ; the carry holds green's LSB, which belongs back at the top of a
	add LOW(palred 16 + palgreen 16 + palblue 16)
	ld c, a
	adc HIGH(palred 16 + palgreen 16 + palblue 16)
	add b ; fold the low byte's carry back into the high byte
	sub c
	ld b, a
	ret

FillBoxCGB:
.row
	push bc
	push hl
.col
	ld [hli], a
	dec c
	jr nz, .col
	pop hl
	ld bc, SCREEN_WIDTH
	add hl, bc
	pop bc
	dec b
	jr nz, .row
	ret

ResetBGPals:
	push af
	push bc
	push de
	push hl

	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a

	ld hl, wBGPals1
	ld c, 1 palettes
.loop
	ld a, $ff
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	xor a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	dec c
	jr nz, .loop

	pop af
	ldh [rWBK], a

	pop hl
	pop de
	pop bc
	pop af
	ret

WipeAttrmap:
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
	xor a
	jmp ByteFill

ApplyPals:
	ld hl, wBGPals1
	ld de, wBGPals2
	ld bc, 16 palettes
	ld a, BANK(wGBCPalettes)
	jmp FarCopyWRAM

ApplyAttrmap:
	ldh a, [rLCDC]
	bit B_LCDC_ENABLE, a
	jr z, .UpdateVBank1
	ldh a, [hBGMapMode]
	push af
	ld a, $2
	call WaitBGMapInMode
	pop af
	ldh [hBGMapMode], a
	ret

.UpdateVBank1:
	hlcoord 0, 0, wAttrmap
	debgcoord 0, 0 ; vAttrmap0
	ld b, SCREEN_HEIGHT
	ld a, $1
	ldh [rVBK], a
.row
	ld c, SCREEN_WIDTH
.col
	ld a, [hli]
	ld [de], a
	inc de
	dec c
	jr nz, .col
	ld a, TILEMAP_WIDTH - SCREEN_WIDTH
	add e
	jr nc, .okay
	inc d
.okay
	ld e, a
	dec b
	jr nz, .row
	ld a, $0
	ldh [rVBK], a
	ret

; CGB layout for CGB_PARTY_MENU_HP_BARS
CGB_ApplyPartyMenuHPPals:
	ld hl, wHPPals
	ld a, [wPalScratch]
	ld e, a
	ld d, 0
	add hl, de
	ld e, l
	ld d, h
	ld a, [de]
	inc a
	ld e, a
	hlcoord 11, 2, wAttrmap
	ld bc, 2 * SCREEN_WIDTH
	ld a, [wPalScratch]
.loop
	and a
	jr z, .done
	add hl, bc
	dec a
	jr .loop
.done
	lb bc, 2, 8
	ld a, e
	jmp FillBoxCGB

InitPartyMenuOBPals:
	ld hl, PartyMenuOBPals
	ld de, wOBPals1
	ld bc, 8 palettes
	ld a, BANK(wOBPals1)
	jmp FarCopyWRAM

InitPartyMenuMonPals:
	ld a, [wPartyCount]
	and a
	ret z
	ldh a, [hCurPartyMon]
	push af
	ld a, [wPartyCount]
	ld c, a
	ld b, 0
	ld de, wOBPals1 palette 2 + 2
.loop
	push bc
	push de
	ld a, b
	ldh [hCurPartyMon], a
	ld a, MON_DVS
	call GetPartyParamLocation
	ld b, h
	ld c, l
	ld hl, wPartySpecies ; the species list has EGG for eggs
	ldh a, [hCurPartyMon]
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	call GetMonNormalOrShinyPalettePointer
	ld bc, 4
	pop de
	push de
	ld a, BANK(wOBPals1)
	call FarCopyWRAM
	pop de
	pop bc
	ld hl, 8
	add hl, de
	ld d, h
	ld e, l
	inc b
	dec c
	jr nz, .loop
	pop af
	ldh [hCurPartyMon], a
	ret

GetStorageMonPalInBCDE::
; Returns the normal or shiny palette colors (shiny by personality) of
; wBufferMon in bcde.
	ld a, [wBufferMonAltSpecies]
	ld bc, wBufferMonDVs
	call GetMonNormalOrShinyPalettePointer
	ld a, [hli]
	ld c, a
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld e, a
	ld d, [hl]
	ret

LoadMoveMenuMonPalette::
; e = species, bc = DV-block pointer
	ld a, e
	call GetMonNormalOrShinyPalettePointer
	ld bc, 4
	ld de, wOBPals1 palette 1 + 2
	ld a, BANK(wOBPals1)
	jp FarCopyWRAM

SetFirstOBJPalette::
; input: e must contain the offset of the selected palette from PartyMenuOBPals
	ld hl, PartyMenuOBPals
	ld d, 0
	add hl, de
	ld de, wOBPals1
	ld bc, 1 palettes
	ld a, BANK(wOBPals1)
	call FarCopyWRAM
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	jp ApplyPals

SetSecondOBJPalette::
; input: e must contain the offset of the selected palette from PartyMenuOBPals
	ld hl, PartyMenuOBPals
	ld d, 0
	add hl, de
	ld de, wOBPals1 palette 1
	ld bc, 1 palettes
	ld a, BANK(wOBPals1)
	call FarCopyWRAM
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	jp ApplyPals

GetBattlemonBackpicPalettePointer:
	push de
	farcall GetPartyMonDVs
	ld c, l
	ld b, h
	ld a, [wTempBattleMonSpecies]
	call GetPlayerOrMonPalettePointer
	pop de
	ret

GetEnemyFrontpicPalettePointer:
	push de
	farcall GetEnemyMonDVs
	ld c, l
	ld b, h
	ld a, [wTempEnemyMonSpecies]
	call GetFrontpicPalettePointer
	pop de
	ret

GetPlayerOrMonPalettePointer:
	and a
	jp nz, GetMonNormalOrShinyPalettePointer
	ld a, [wPlayerSpriteSetupFlags]
	bit PLAYERSPRITESETUP_FEMALE_TO_MALE_F, a
	jr nz, .male
	ld a, [wBattleType]
	cp BATTLETYPE_TUTORIAL
	jr z, .lyra
	ld a, [wPlayerGender]
	and a
	jr z, .male
	ld hl, KrisPalette
	ret

.male
	ld hl, PlayerPalette
	ret

.lyra
	ld hl, LyraPalette
	ret

GetFrontpicPalettePointer:
	and a
	jp nz, GetMonNormalOrShinyPalettePointer
	ld a, [wTrainerClass]

GetTrainerPalettePointer:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld bc, TrainerPalettes
	add hl, bc
	ret

GetPaintingPalettePointer:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, PaintingPalettes
	add hl, bc
	ret

GetMonPalettePointer:
	jr _GetMonPalettePointer

BattleObjectPals:
INCLUDE "gfx/battle_anims/battle_anims.pal"

_GetMonPalettePointer:
	get_species_index
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, PokemonPalettes
	add hl, bc
	ret

GetMonNormalOrShinyPalettePointer::
; a = species, bc = DV-block pointer. Returns hl = wMonPalBuffer, holding the
; normal or shiny colours varied by the DVs. Preserves bc and de.
; The far routine may sit in a bank above $7f, which farjp cannot reach,
; and farcall takes a, so the species goes through the buffer.
	ld [wMonPalBuffer], a
	farcall _GetMonNormalOrShinyPalettePointer
	ret

InitCGBPals::
	call CheckCGB
	ret z

; CGB only
	ld a, BANK(vTiles3)
	ldh [rVBK], a
	ld hl, STARTOF("VRAM1")
	ld bc, SIZEOF("VRAM1")
	xor a
	call ByteFill
	ld a, BANK(vTiles0)
	ldh [rVBK], a
	ld a, BGPI_AUTOINC
	ldh [rBGPI], a
	ld c, 4 palettes
.bgpals_loop
	ld a, LOW(PALRGB_WHITE)
	ldh [rBGPD], a
	ld a, HIGH(PALRGB_WHITE)
	ldh [rBGPD], a
	dec c
	jr nz, .bgpals_loop
	ld a, OBPI_AUTOINC
	ldh [rOBPI], a
	ld c, 4 palettes
.obpals_loop
	ld a, LOW(PALRGB_WHITE)
	ldh [rOBPD], a
	ld a, HIGH(PALRGB_WHITE)
	ldh [rOBPD], a
	dec c
	jr nz, .obpals_loop
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld hl, wBGPals1
	call .LoadWhitePals
	ld hl, wBGPals2
	call .LoadWhitePals
	pop af
	ldh [rWBK], a
	ret

.LoadWhitePals:
	ld c, 8 palettes
.loop
	ld a, LOW(PALRGB_WHITE)
	ld [hli], a
	ld a, HIGH(PALRGB_WHITE)
	ld [hli], a
	dec c
	jr nz, .loop
	ret


; Palette packet data for the CGB layout engine
INCLUDE "engine/gfx/pal_packets.asm"

PredefPals:
	table_width PAL_SIZE
INCLUDE "gfx/predef.pal"
	assert_table_length NUM_PREDEF_PALS

InitCGBBorderStub:
; SGB support removed: kept as a predef stub for stable predef indices.
	ret

HPBarPals:
INCLUDE "gfx/battle/hp_bar.pal"

ExpBarPalette:
INCLUDE "gfx/battle/exp_bar.pal"

GenderPalette:
INCLUDE "gfx/battle/gender.pal"

EggSummaryPals:
INCLUDE "gfx/summary/egg_summary.pal"

INCLUDE "data/pokemon/palettes.asm"

INCLUDE "data/trainers/palettes.asm"

INCLUDE "data/paintings/palettes.asm"

ItemIconPalettes:
INCLUDE "gfx/items/items.pal"

TMHMTypeIconPals:
INCLUDE "gfx/tm_hm_types.pal"

LoadMapPals:
	; new map colors: the sunny shimmer's water copies are stale
	newfarcall SunShimmerResetWater
	farcall LoadSpecialMapPalette
	jr c, .got_pals

	; Which palette group is based on whether we're outside or inside
	ld a, [wEnvironment]
	maskbits NUM_ENVIRONMENTS + 1
	ld e, a
	ld d, 0
	ld hl, EnvironmentColorsPointers
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	; Futher refine by time of day
	ld a, [wTimeOfDayPal]
	maskbits NUM_DAYTIMES
	add a
	add a
	add a
	ld e, a
	ld d, 0
	add hl, de
	ld e, l
	ld d, h
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld hl, wBGPals1
	ld b, 8
.outer_loop
	ld a, [de] ; lookup index for TilesetBGPalette
	push de
	push hl
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, TilesetBGPalette
	add hl, de
	ld e, l
	ld d, h
	pop hl
	ld c, 1 palettes
.inner_loop
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .inner_loop
	pop de
	inc de
	dec b
	jr nz, .outer_loop
	pop af
	ldh [rWBK], a

.got_pals
	farcall ClearSavedObjPals

	farcall LoadSpecialNPCPalette

	ld a, [wEnvironment]
	cp TOWN
	jr z, .outside
	cp ROUTE
	jp nz, .finish
.outside
	; The snowy trees use the roof palette
	ld a, [wMapTileset]
	cp TILESET_JOHTO_PEAK
	jr z, .finish
	ld a, [wMapGroup]
	add a
	add a
	ld e, a
	ld d, 0
	ld hl, RoofPals
	add hl, de
	add hl, de
	add hl, de
	ld a, [wTimeOfDayPal]
	maskbits NUM_DAYTIMES
	cp NITE_F
	ld de, 4
	jr z, .nite
	jr c, .morn_day
; eve
	add hl, de
.nite
	add hl, de
.morn_day
	ld de, wBGPals1 palette PAL_BG_ROOF color 1
	ld bc, 4
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	; The arch in the Johto Safari Zone Gate stands on grass
	ld a, [wMapTileset]
	cp TILESET_JOHTO_7
	jr nz, .no_arch
	ld hl, wBGPals1 palette PAL_BG_GREEN color 0
	ld de, wBGPals1 palette PAL_BG_ROOF color 0
	ld bc, 2
	ld a, BANK(wBGPals1)
	call FarCopyWRAM
.no_arch

	; Day Care outdoor palettes
	ld a, [wMapGroup]
	cp GROUP_ROUTE_34
	jr nz, .finish

	ld a, [wMapNumber]
	cp MAP_ROUTE_34
	jr nz, .finish

	ld a, DAY_CARE_MON_1_PAL_SLOT
	call LoadDayCareMonPal
	ld a, DAY_CARE_MON_2_PAL_SLOT
	call LoadDayCareMonPal

.finish
	farjp ApplyMapWeatherPalettes

; Load the icon colors of the Day Care mon that uses OBJ palette slot a.
; Color 0 is transparent, so it isn't needed.
LoadDayCareMonPal:
	ld hl, wBreedMon1Species
	ld de, wOBPals1 palette DAY_CARE_MON_1_PAL_SLOT + COLOR_SIZE
	cp DAY_CARE_MON_1_PAL_SLOT
	jr z, .got_mon
	ld hl, wBreedMon2Species
	ld de, wOBPals1 palette DAY_CARE_MON_2_PAL_SLOT + COLOR_SIZE
.got_mon
	ld a, [hl]
	and a
	ret z
	ld b, a
	ldh a, [hCurPartySpecies]
	push af
	ld a, b
	ldh [hCurPartySpecies], a
	push de
	assert wBreedMon1DVs - wBreedMon1Species == wBreedMon2DVs - wBreedMon2Species
	ld de, wBreedMon1DVs - wBreedMon1Species
	add hl, de ; for the shiny check
	ld de, GetMenuMonIconPalette
	ld a, BANK(GetMenuMonIconPalette)
	call FarCall_de
	ld l, e
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, PartyMenuOBPals + COLOR_SIZE
	add hl, de
	pop de
	ld bc, 1 palettes - COLOR_SIZE
	call FarCopyColorWRAM
	pop af
	ldh [hCurPartySpecies], a
	ret

INCLUDE "gfx/type_pals.asm"

INCLUDE "data/maps/environment_colors.asm"

INCLUDE "gfx/types_cats_status_pals.asm"

PartyMenuBGPalette:
INCLUDE "gfx/summary/party_menu_bg.pal"

PartyMenuGenderPalette:
INCLUDE "gfx/summary/party_menu_gender.pal"

BillsPC_ThemePals:
	table_width COLOR_SIZE * 4
INCLUDE "gfx/pc/themes.pal"
	assert_table_length NUM_BILLS_PC_THEMES

BillsPC_CursorPalette:
	; middle colors are set dynamically
	RGB 31,31,31, 31,31,31, 00,00,00, 00,00,00
BillsPC_PackPalette:
	RGB 31,31,31, 31,31,31, 07,19,07, 00,00,00
BillsPC_WhitePalette:
	RGB 31,31,31, 31,31,31, 31,31,31, 31,31,31

TilesetBGPalette:
INCLUDE "gfx/tilesets/bg_tiles.pal"

RoofPals:
	table_width COLOR_SIZE * 3 * 2
INCLUDE "gfx/tilesets/roofs.pal"
	assert_table_length NUM_MAP_GROUPS + 1

DiplomaPalettes:
INCLUDE "gfx/diploma/diploma.pal"

PartyMenuOBPals:
INCLUDE "gfx/summary/party_menu_ob.pal"

MalePokegearPals:
INCLUDE "gfx/pokegear/pokegear.pal"

FemalePokegearPals:
INCLUDE "gfx/pokegear/pokegear_f.pal"

SlotMachinePals:
INCLUDE "gfx/slots/slots.pal"

LoadPokemonPalette:
; bc = DV-block pointer to check for shininess
	ldh a, [hCurPartySpecies]
	; hl = palette
	call GetMonNormalOrShinyPalettePointer
	; load palette into de (set by caller)
	ld bc, COLOR_SIZE * 2
	ld a, BANK(wBGPals1)
	jp FarCopyWRAM

LoadTrainerPalette:
	ld a, [wTrainerClass]
	; hl = palette
	call GetTrainerPalettePointer
	; load palette into de (set by caller)
	ld bc, COLOR_SIZE * 2
	ld a, BANK(wBGPals1)
	jp FarCopyWRAM

LoadPaintingPalette:
	ld a, [wTrainerClass]
	; hl = palette
	call GetPaintingPalettePointer
	; load palette into de (set by caller)
	ld a, BANK(wBGPals1)
	ld de, wBGPals1 palette PAL_BG_TEXT
	ld bc, 8
	jp FarCopyWRAM
