Pokepic::
; Show wCurPartySpecies. bc = DV-block pointer to check for shininess.
	push bc
	ld hl, PokepicMenuHeader
	call CopyMenuHeader
	call MenuBox
	call UpdateSprites
	call ApplyTilemap
	pop bc
	ld de, wBGPals1 palette PAL_BG_TEXT color 1
	farcall LoadPokemonPalette
	call UpdateTimePals
	xor a
	ldh [hBGMapMode], a
	ld a, [wCurPartySpecies]
	ld [wCurSpecies], a
	call GetBaseData
	ld de, vTiles1
	predef GetMonFrontpic
_Displaypic:
	ld a, [wMenuBorderTopCoord]
	inc a
	ld b, a
	ld a, [wMenuBorderLeftCoord]
	inc a
	ld c, a
	call Coord2Tile
	ld a, $80
	ldh [hGraphicStartTile], a
	lb bc, 7, 7
	predef PlaceGraphic
	call WaitBGMap
	ret

Trainerpic::
	ld hl, PokepicMenuHeader
	call CopyMenuHeader
	call MenuBox
	call UpdateSprites
	call ApplyTilemap
	ld de, wBGPals1 palette PAL_BG_TEXT color 1
	farcall LoadTrainerPalette
	call UpdateTimePals
	xor a
	ldh [hBGMapMode], a
	ld a, [wTrainerClass]
	ld de, vTiles1
	farcall GetTrainerPic
	jr _Displaypic

Paintingpic::
	farcall LoadPaintingPalette
	call UpdateTimePals
	ld de, PaintingFrameGFX
	ld hl, vTiles0 tile ('┌' - 3)
	lb bc, BANK(PaintingFrameGFX), 9
	call Get2bpp
	ld hl, PaintingpicMenuHeader
	call CopyMenuHeader
	call MenuBox
	hlcoord 9, 12
	ld a, '┌' - 3
	ld [hli], a
	inc a
	ld [hli], a
	inc a
	ld [hl], a
	call UpdateSprites
	call ApplyTilemap
	ld de, wBGPals1 palette PAL_BG_TEXT color 1
	xor a
	ldh [hBGMapMode], a
	ld a, [wTrainerClass]
	ld de, vTiles1
	farcall GetPaintingPic
	jp _Displaypic

ClosePokepic::
	ld hl, PokepicMenuHeader
	call CopyMenuHeader
	call ClearMenuBoxInterior
	call WaitBGMap
	; Only the text palette was changed. Reloading the map's palettes would
	; move objects to other slots and flash the wrong colors.
	newfarcall LoadOW_BGPal7
	xor a
	ldh [hBGMapMode], a
	call LoadOverworldTilemapAndAttrmapPals
	; Show the map and the sprites that the picture covered in the same frame.
	ld a, TRUE
	ldh [hOAMUpdate], a
	call UpdateSprites
	ld b, 1 << 2 | 3 ; clear hOAMUpdate, keep any pending palette update
	newfarcall _SafeCopyTilemapAtOnce
	; Loading the font can delay VBlank until the screen is being drawn, when
	; updating OAM would glitch the sprites at the top.
	ld a, TRUE
	ldh [hOAMUpdate], a
	call LoadStandardFont
	xor a
	ldh [hOAMUpdate], a
	ret

ClosePaintingpic::
	ld hl, PaintingpicMenuHeader
	call CopyMenuHeader
	call ClearMenuBoxInterior
	call WaitBGMap
	call GetMemCGBLayout
	xor a
	ldh [hBGMapMode], a
	call LoadOverworldTilemapAndAttrmapPals
	call CopyTilemapAtOnce
	call UpdateSprites
	call LoadStandardFont
	ret

PokepicMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 6, 4, 14, 13
	dw NULL
	db 1 ; default option

PaintingpicMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 6, 4, 14, 12
	dw NULL
	db 1 ; default option

PaintingFrameGFX:
INCBIN "gfx/frames/painting.2bpp"
