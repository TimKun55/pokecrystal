GetUnownLetter:
; Return Unown letter in wUnownLetter based on the stored form at hl.
; hl points at the start of the mon's DV block.

rept MON_FORM - MON_DVS
	inc hl
endr
	ld a, [hl]
	and FORM_MASK
	jr z, .invalid
	cp NUM_UNOWN + 1
	jr c, .valid
.invalid
	; mons without a form byte still need a printable letter
	ld a, UNOWN_A
.valid
	ld [wUnownLetter], a
	ret

GetMonFrontpic:
	ldh a, [hCurPartySpecies]
	ldh [hCurSpecies], a
	call IsAPokemon
	ret c
	ldh a, [rWBK]
	push af
	call _GetFrontpic
	pop af
	ldh [rWBK], a
	jp CloseSRAM

GetAnimatedFrontpic:
	ldh a, [hCurPartySpecies]
	ldh [hCurSpecies], a
	call IsAPokemon
	ret c
	ldh a, [rWBK]
	push af
	xor a
	ldh [hBGMapMode], a
	call _GetFrontpic
	ld a, BANK(vTiles3)
	ldh [rVBK], a
	call GetAnimatedEnemyFrontpic
	xor a
	ldh [rVBK], a
	pop af
	ldh [rWBK], a
	jp CloseSRAM

PrepareFrontpic:
	ldh a, [rWBK]
	push af
	call _PrepareFrontpic
	pop af
	ldh [rWBK], a
	ret

_PrepareFrontpic:
	ld a, BANK(sEnemyFrontpicTileCount)
	call OpenSRAM
	push de
	call GetBaseData
	ld a, [wBasePicSize]
	and $f
	ld b, a
	push bc
	call GetFrontpicPointer
	ld a, BANK(wDecompressScratch)
	ldh [rWBK], a
	ld a, b
	ld de, wDecompressScratch
	call FarDecompress
	; Save decompressed size
	swap e
	swap d
	ld a, d
	and $f0
	or e
	ld [sEnemyFrontpicTileCount], a	
	pop bc
	ld hl, sPaddedEnemyFrontpic
	ld de, wDecompressScratch
	call PadFrontpic
	pop hl
	push hl
	ld de, sPaddedEnemyFrontpic
	ld c, 7 * 7
	ldh a, [hROMBank]
	pop hl
	ret

_GetFrontpic:
	call _PrepareFrontpic
	push hl
	call GetPic2bpp
	pop hl
	ret

GetFrontpicPointer:
	ldh a, [hCurPartySpecies]
	cp_species UNOWN
	jr z, .unown
	ld hl, PokemonPicPointers - 6
	ld d, BANK(PokemonPicPointers)
	ld bc, 6
	call AddSpeciesTimes
	jr .ok
.unown
	ld hl, UnownPicPointers
	ld a, [wUnownLetter]
	ld d, BANK(UnownPicPointers)
	dec a
	ld bc, 6
	call AddNTimes
.ok
	ld a, d
	call GetFarByte
	push af
	inc hl
	ld a, d
	call GetFarWord
	pop bc
	ret

WaitLYCBeforeHDMA::
; SafeHDMATransfer keeps interrupts disabled while it copies c tiles, 3 to a line.
; If an LYC interrupt is in use, wait until the copy won't delay it.
	push de
	push bc
	ldh a, [rSTAT]
	and STAT_LYC
	jr z, .done
	ldh a, [rLCDC]
	add a ; is the LCD on?
	jr nc, .done
	srl c
	inc c
	inc c
	inc c
.wait
	ldh a, [rLY]
	ld d, a
	ldh a, [rLYC]
	sub d
	jr c, .done
	cp c
	jr c, .wait
.done
	pop bc
	pop de
	ret

GetPic2bpp:
	call WaitLYCBeforeHDMA
	jp Get2bpp

GetAnimatedEnemyFrontpic:
	push hl
	ld de, sPaddedEnemyFrontpic
	ld c, 7 * 7
	ldh a, [hROMBank]
	ld b, a
	call GetPic2bpp
	pop hl
	ld de, 7 * 7 tiles
	add hl, de
	push hl
	ld a, BANK(wBasePicSize)
	ld hl, wBasePicSize
	call GetFarWRAMByte
	pop hl
	and $f
	ld de, wDecompressScratch + 5 * 5 tiles
	ld c, 5 * 5
	cp 5
	jr z, .got_dims
	ld de, wDecompressScratch + 6 * 6 tiles
	ld c, 6 * 6
	cp 6
	jr z, .got_dims
	ld de, wDecompressScratch + 7 * 7 tiles
	ld c, 7 * 7
.got_dims
	; Get animation size (total tiles - base sprite size)
	ld a, [sEnemyFrontpicTileCount]
	sub c
	ret z ; Return if there are no animation tiles
	ld c, a
	push hl
	push bc
	call LoadFrontpicTiles
	pop bc
	pop hl
	ld de, wDecompressScratch
	ldh a, [hROMBank]
	ld b, a
	; If we can load it in a single pass, just do it
	ld a, c
	sub 128 - 7 * 7
	jr c, .finish
	; Otherwise, load the first part...
	inc a
	ld [sEnemyFrontpicTileCount], a
	ld c, 127 - 7 * 7
	call GetPic2bpp
	; ...then load the rest into vTiles4
	ld de, wDecompressScratch + (127 - 7 * 7) tiles
	ld hl, vTiles4
	ldh a, [hROMBank]
	ld b, a
	ld a, [sEnemyFrontpicTileCount]
	ld c, a
.finish
	jp GetPic2bpp

LoadFrontpicTiles:
	ld hl, wDecompressScratch
	swap c
	ld a, c
	and $f
	ld b, a
	ld a, c
	and $f0
	ld c, a
	push bc
	call LoadOrientedFrontpic
	pop bc
	ld a, c
	and a
	jr z, .handle_loop
	inc b
	jr .handle_loop
.loop
	push bc
	ld c, 0
	call LoadOrientedFrontpic
	pop bc
.handle_loop
	dec b
	jr nz, .loop
	ret

GetMonBackpic:
	ldh a, [hCurPartySpecies]
	call IsAPokemon
	ret c

	ldh a, [hCurPartySpecies]
	ld b, a
	ld a, [wUnownLetter]
	ld c, a
	ldh a, [rWBK]
	push af
	ld a, BANK(wDecompressScratch)
	ldh [rWBK], a
	push de

	ld a, b
	cp_species UNOWN
	jr z, .unown
	ld hl, PokemonPicPointers - 6
	ld d, BANK(PokemonPicPointers)
	ld bc, 6
	call AddSpeciesTimes
	jr .ok
.unown
	ld hl, UnownPicPointers
	ld a, c
	ld d, BANK(UnownPicPointers)
	dec a
	ld bc, 6
	call AddNTimes
.ok
	ld bc, 3
	add hl, bc
	ld a, d
	call GetFarByte
	push af
	inc hl
	ld a, d
	call GetFarWord
	ld de, wDecompressScratch
	pop af
	call FarDecompress
	ld hl, wDecompressScratch
	ld c, 6 * 6
	call FixBackpicAlignment
	pop hl
	ld de, wDecompressScratch
	ldh a, [hROMBank]
	ld b, a
	call GetPic2bpp
	pop af
	ldh [rWBK], a
	ret

GetTrainerPic:
	ld a, [wTrainerClass]
	and a
	ret z
	cp NUM_TRAINER_CLASSES + 1
	ret nc
	call WaitBGMap
	call _GetTrainerPic
	jp WaitBGMap

GetBattleTrainerPic:
; GetTrainerPic without its two WaitBGMaps (8 frames): at battle start the
; screen is black and InitBattleDisplay copies the whole tilemap anyway.
	ld a, [wTrainerClass]
	and a
	ret z
	cp NUM_TRAINER_CLASSES + 1
	ret nc
_GetTrainerPic:
	xor a
	ldh [hBGMapMode], a
	ld hl, TrainerPicPointers
	ld a, [wTrainerClass]
	dec a
	ld bc, 3
	call AddNTimes
	ldh a, [rWBK]
	push af
	ld a, BANK(wDecompressScratch)
	ldh [rWBK], a
	push de
	ld a, BANK(TrainerPicPointers)
	call GetFarByte
	push af
	inc hl
	ld a, BANK(TrainerPicPointers)
	call GetFarWord
	pop af
_Decompress7x7Pic:
	ld de, wDecompressScratch
	call FarDecompress
	pop hl
	ld de, wDecompressScratch
	ld c, 7 * 7
	ldh a, [hROMBank]
	ld b, a
	call Get2bpp
	pop af
	ldh [rWBK], a
	ld a, 1
	ldh [hBGMapMode], a
	ret

GetPaintingPic:
	ld a, [wTrainerClass]
	call WaitBGMap
	xor a
	ldh [hBGMapMode], a
	ld hl, PaintingPicPointers
	ld a, [wTrainerClass]
	ld bc, 3
	call AddNTimes
	ldh a, [rSVBK]
	push af
	ld a, BANK(wDecompressScratch)
	ldh [rSVBK], a
	push de
	ld a, BANK(PaintingPicPointers)
	call GetFarByte
	push af
	inc hl
	ld a, BANK(PaintingPicPointers)
	call GetFarWord
	pop af
	jr _Decompress7x7Pic

DecompressGet2bpp:
; Decompress lz data from b:hl to wDecompressScratch, then copy it to address de.

	ldh a, [rWBK]
	push af
	ld a, BANK(wDecompressScratch)
	ldh [rWBK], a

	push de
	push bc
	ld a, b
	ld de, wDecompressScratch
	call FarDecompress
	pop bc
	ld de, wDecompressScratch
	pop hl
	ldh a, [hROMBank]
	ld b, a
	call Get2bpp

	pop af
	ldh [rWBK], a
	ret

FixBackpicAlignment:
	push de
	push bc
	ld a, [wBoxAlignment]
	and a
	jr z, .keep_dims
	ld a, c
	cp 7 * 7
	ld de, 7 * 7 tiles
	jr z, .got_dims
	cp 6 * 6
	ld de, 6 * 6 tiles
	jr z, .got_dims
	ld de, 5 * 5 tiles

.got_dims
	ld a, [hl]
	ld b, 0
	ld c, 8
.loop
	rra
	rl b
	dec c
	jr nz, .loop
	ld a, b
	ld [hli], a
	dec de
	ld a, e
	or d
	jr nz, .got_dims

.keep_dims
	pop bc
	pop de
	ret

PadFrontpic:
; pads frontpic to fill 7x7 box
	ld a, b
	cp 6
	jr z, .six
	cp 5
	jr z, .five

.seven_loop
	ld c, 7 << 4
	call LoadOrientedFrontpic
	dec b
	jr nz, .seven_loop
	ret

.six
	ld c, 7 << 4
	xor a
	call .Fill
.six_loop
	ld c, (7 - 6) << 4
	xor a
	call .Fill
	ld c, 6 << 4
	call LoadOrientedFrontpic
	dec b
	jr nz, .six_loop
	ret

.five
	ld c, 7 << 4
	xor a
	call .Fill
.five_loop
	ld c, (7 - 5) << 4
	xor a
	call .Fill
	ld c, 5 << 4
	call LoadOrientedFrontpic
	dec b
	jr nz, .five_loop
	ld c, 7 << 4
	xor a
	jr .Fill

.Fill:
	ld [hli], a
	dec c
	jr nz, .Fill
	ret

LoadOrientedFrontpic:
	ld a, [wBoxAlignment]
	and a
	jr nz, .x_flip
.left_loop
	ld a, [de]
	inc de
	ld [hli], a
	dec c
	jr nz, .left_loop
	ret

.x_flip
	push bc
.right_loop
	ld a, [de]
	inc de
	ld b, a
	xor a
rept 8
	rr b
	rla
endr
	ld [hli], a
	dec c
	jr nz, .right_loop
	pop bc
	ret
