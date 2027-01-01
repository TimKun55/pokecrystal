; The entry, Evo and Pics pages of the Pokedex, in the style of Polished Crystal.
; See dex_grid.asm for their VRAM.
;
; Most functions here take the page in e.

	const_def
	const DEXPAGE_ENTRY     ; an entry opened from the list
	const DEXPAGE_NEW_ENTRY ; a newly caught Pokemon, without buttons or menu
	const DEXPAGE_EVO
	const DEXPAGE_EVO_NEXT  ; Evo page with another page after it
	const DEXPAGE_PICS
	assert DEXPAGE_ENTRY == FALSE && DEXPAGE_NEW_ENTRY == TRUE

INCLUDE "gfx/pokedex/entry_tiles.asm"

; Tiles in VRAM bank 1, as drawn from the BG map
DEF DEXENTRY_TILE_PAGE_A   EQU $ee ; right half of the A button
DEF DEXENTRY_TILE_PAGE_P   EQU $ef
DEF DEXENTRY_TILE_PAGE_1   EQU $f0
DEF DEXENTRY_TILE_PAGE_A_L EQU $fa ; left half
DEF DEXENTRY_TILE_LINE     EQU $fb
DEF DEXENTRY_TILE_ARROWS   EQU $fc ; 3 tiles, used by buttons.tilemap
DEF NUM_DEXENTRY_PAGE_TILES EQU 17
	assert DEXENTRY_TILE_PAGE_A + NUM_DEXENTRY_PAGE_TILES == DEXENTRY_TILE_ARROWS + 3

; The two sets of type icons on the Evo page. One is on screen while the next page
; is drawn with the other. The same goes for the minis.
DEF DEXEVO_TILE_TYPES_1 EQU $20
DEF DEXEVO_TILE_TYPES_2 EQU $40
DEF DEXEVO_OBJ_MINIS_1  EQU $00
DEF DEXEVO_OBJ_MINIS_2  EQU $28
DEF DEXEVO_PAL_ICONS    EQU 6 ; balls, heart, sun and moon
	assert NUM_DEXEVO_TILES <= DEXEVO_TILE_TYPES_1

; Tiles of the Pics page in VRAM bank 0. The picture is in bank 1.
DEF DEXPICS_TILE_BACKPIC EQU $50
DEF DEXPICS_OBJ_MINI     EQU $74
	assert DEXPICS_FIRST_TILE + NUM_DEXPICS_TILES <= DEXPICS_TILE_BACKPIC

; The page is scrolled by the same amount as the grid, so the picture and the
; name stay in place when an entry is opened. Below DEXENTRY_BOTTOM_Y, the BG is
; scrolled by DEXENTRY_SKIP more pixels, to fit the two rows with the buttons.
DEF DEXENTRY_SCROLL   EQU 4
DEF DEXENTRY_SKIP     EQU 4
DEF DEXENTRY_BOTTOM_Y EQU 124 ; above every line used by the grid

DexEntry_StartScroll::
	ld a, DEXENTRY_SCROLL
	ldh [hSCX], a
	ldh [hSCY], a
	ld a, DEXENTRY_BOTTOM_Y - 1
	jmp DexGrid_SetLCDInterrupt

DexEntry_StopScroll::
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	jmp DexGrid_ResetLCDInterrupt

DexEntry_LCD:
; a = LYC, carry flag clear
	push bc
	lb bc, DEXENTRY_SCROLL + DEXENTRY_SKIP, SCREEN_HEIGHT_PX - 1
	jr z, .got_scroll
	lb bc, DEXENTRY_SCROLL, DEXENTRY_BOTTOM_Y - 1
.got_scroll
	ldh a, [rSTAT]
	and STAT_MODE
	jr nz, .got_scroll
	ld a, b
	ldh [rSCY], a
	ld a, c
	ldh [rLYC], a
	pop bc
	ret

DexEntry_GetBottomRow:
; hl = tiles and attributes of the bottom row of page e
	ld h, e
	ld l, 0
rept 2
	srl h
	rr l
endr
	assert 2 * TILEMAP_WIDTH == $100 >> 2
	ld de, DexEntryBottomRow
	add hl, de
	ret

DexEntry_LoadTiles::
; Load the font and the tiles of the entry that don't depend on the Pokemon.
	call LoadStandardFont
	ld de, DexEntryFrameGFX
	ld hl, vTiles2 tile DEXENTRY_FIRST_TILE
	lb bc, BANK(DexEntryFrameGFX), $80 - DEXENTRY_FIRST_TILE
	call Get2bpp
	ld de, DexEntryMathGFX
	ld hl, vTiles1 tile ('─' - $80)
	lb bc, BANK(DexEntryMathGFX), 5
	call Get2bpp
	ld a, 1
	ldh [rVBK], a
	ld de, DexEntryPageGFX
	ld hl, vTiles4 tile (DEXENTRY_TILE_PAGE_A - $80)
	lb bc, BANK(DexEntryPageGFX), NUM_DEXENTRY_PAGE_TILES
	call Get2bpp
	ld de, DexEntryBlankTile
	ld hl, vTiles5 tile ' '
	lb bc, BANK(DexEntryBlankTile), 1
	call Get2bpp
	xor a
	ldh [rVBK], a
	ret

DexEntry_ChangeMon::
; Load the tiles of the selected Pokemon, out of sight if another one is shown.
; This also updates the grid, for when it is shown again.
	call DexGrid_UpdateListPosition
	jmp DexGrid_DrawInfo

DexEntry_ReloadMon::
; Load the tiles that a front pic animation can replace to where they were.
	ld hl, DexEntryPageCopyList
	call DexGrid_CopyTiles
	ld hl, wDexGridInfoSide
	ld a, [hl]
	xor 1
	ld [hl], a
	jr DexEntry_ChangeMon

DexEntry_LoadNewMon::
; Load the tiles of wTempSpecies without using the buffers of the grid, which
; would replace the blocks of the current tileset.
	ld de, DexEntryLinesGFX
	ld hl, vTiles2 tile DEXENTRY_TILE_NEW_LINES
	lb bc, BANK(DexEntryLinesGFX), 3
	call Get2bpp
	ld a, [wTempSpecies]
	ldh [hCurPartySpecies], a
	ldh [hCurSpecies], a
	call GetBaseData
	ld a, 1
	ldh [rVBK], a
	ld de, vTiles4 tile (DEXGRID_TILE_PIC_1 - $80)
	predef GetMonFrontpic

	ld a, 1
	ldh [rVBK], a
	ld a, [wBaseType1]
	ld hl, TypeLightIconGFX
	ld de, vTiles5 tile DEXGRID_TILE_INFO_1
	call .LoadType
	ld a, [wBaseType2]
	ld hl, TypeDarkIconGFX
	ld de, vTiles5 tile (DEXGRID_TILE_INFO_1 + 4)
	call .LoadType

	ld a, BANK(sScratch)
	call OpenSRAM
	ld a, [wTempSpecies]
	get_species_index
	ld de, sScratch
	call DexGrid_GetFootprint
	ld de, sScratch
	ld hl, vTiles5 tile (DEXGRID_TILE_INFO_1 + 8)
	lb bc, BANK(@), 4
	call Get2bpp
	call CloseSRAM
	xor a
	ldh [rVBK], a
	ret

.LoadType:
	push de
	and TYPE_MASK
	ld bc, 4 tiles
	call AddNTimes
	ld d, h
	ld e, l
	pop hl
	lb bc, BANK(TypeLightIconGFX), 4
	jmp Get2bpp

DexEntry_DrawFrame::
	push de
	ld hl, DexEntryTilemap
	decoord 0, 0
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	call CopyBytes
	pop de

; b, c = first tiles of the picture and of the types and footprint
	lb bc, DEXGRID_TILE_PIC_1, DEXGRID_TILE_INFO_1
	ld a, e
	and a
	jr nz, .got_side
	ld a, [wDexGridInfoSide]
	and a
	jr nz, .got_side
	lb bc, DEXGRID_TILE_PIC_2, DEXGRID_TILE_INFO_2
.got_side
	push bc
	ld a, b
	hlcoord 1, 1
	ld de, SCREEN_WIDTH
	ld c, 7
.pic_column
	push hl
	ld b, 7
.pic_row
	ld [hl], a
	inc a
	add hl, de
	dec b
	jr nz, .pic_row
	pop hl
	inc hl
	dec c
	jr nz, .pic_column
	pop bc

	ld a, c
	hlcoord 9, 3
	call .Types
; the types are the same if there is only one
	push af
	ld a, [wBaseType1]
	ld b, a
	ld a, [wBaseType2]
	cp b
	jr z, .one_type
	pop af
	call .Types
	jr .footprint

.one_type
	pop af
	add 4
.footprint
	hlcoord 18, 2
	ld [hli], a
	inc a
	ld [hl], a
	inc a
	hlcoord 18, 3
	ld [hli], a
	inc a
	ld [hl], a
	ret

.Types:
rept 4
	ld [hli], a
	inc a
endr
	ret

DexEntry_HideButtons::
; Replace the menu with the lines of the background, like the row below it.
	ld e, DEXPAGE_NEW_ENTRY
	call DexEntry_GetBottomRow
	decoord 0, 17
	ld bc, SCREEN_WIDTH
	jmp CopyBytes

DexEntry_DrawBottomRow::
; Draw the buttons, in the row below wTilemap.
	call DexEntry_GetBottomRow
	ld d, h
	ld e, l
	ld hl, vTilemap0 + SCREEN_HEIGHT * TILEMAP_WIDTH
	push hl
	push de
	lb bc, BANK(DexEntryBottomRow), TILEMAP_WIDTH / TILE_SIZE
	call Request2bpp
	pop de
	ld hl, TILEMAP_WIDTH
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ld a, 1
	ldh [rVBK], a
	lb bc, BANK(DexEntryBottomRow), TILEMAP_WIDTH / TILE_SIZE
	call Request2bpp
	xor a
	ldh [rVBK], a
	ret

DexEntry_DrawRightEdge::
; Draw the column to the right of wTilemap, which is partly on screen due to
; DEXENTRY_SCROLL. This overwrites the other columns, so the screen has to be blank.
; Only for DEXPAGE_NEW_ENTRY: DexEntry_Show does this for the other pages.
	ld hl, DexEntryRightEdge
	decoord 19, 0
	ld bc, SCREEN_WIDTH
	call DexEntry_CopyColumn
	decoord 19, 0, wAttrmap
	call DexEntry_CopyColumn
	hlcoord 19, 17
	ld [hl], ' '
	hlcoord 19, 17, wAttrmap
	ld [hl], 0

	ld hl, hBGMapAddress
	inc [hl]
	ld b, 3 ; tiles and attributes at once
	farcall _SafeCopyTilemapAtOnce
	ld hl, hBGMapAddress
	dec [hl]
	ret

DexEntry_CopyColumn:
; Copy SCREEN_HEIGHT tiles from hl to a column at de, in a map that is bc wide.
	ld a, SCREEN_HEIGHT
.loop
	push af
	ld a, [hli]
	ld [de], a
	ld a, e
	add c
	ld e, a
	ld a, d
	adc b
	ld d, a
	pop af
	dec a
	jr nz, .loop
	ret

DexEntry_Show::
; Switch the screen to page e in a single VBlank, from wTilemap, wAttrmap, the
; palettes at wBGPals1 and wShadowOAM.
	push de
	call DexGrid_WaitJob
	ld hl, wBGPals1
	ld de, wBGPals2
	ld bc, 16 palettes
	call FarCopyColorWRAM
	pop de

	push de
	call DexGrid_SetWRAMBank
	hlcoord 0, 0
	ld de, wDexPageMap
	call .CopyMap
	hlcoord 0, 0, wAttrmap
	ld de, wDexPageMap + DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH
	call .CopyMap
	pop de

; the column to the right
	push de
	ld a, e
	cp DEXPAGE_PICS
	ld hl, DexPicsRightEdge
	jr z, .got_edge
	cp DEXPAGE_EVO
	ld hl, DexEntryRightEdge
	jr c, .got_edge
	ld hl, DexEvoRightEdge
.got_edge
	ld bc, TILEMAP_WIDTH
	ld de, wDexPageMap + SCREEN_WIDTH
	call DexEntry_CopyColumn
	ld de, wDexPageMap + DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH + SCREEN_WIDTH
	call DexEntry_CopyColumn
	pop de

; the buttons, in the row below
	push de
	call DexEntry_GetBottomRow
	ld de, wDexPageMap + SCREEN_HEIGHT * TILEMAP_WIDTH
	ld bc, TILEMAP_WIDTH
	call CopyBytes
	ld de, wDexPageMap + (DEXGRID_MAP_HEIGHT + SCREEN_HEIGHT) * TILEMAP_WIDTH
	ld bc, TILEMAP_WIDTH
	call CopyBytes
	call DexGrid_ResetWRAMBank
	pop de

	ld a, e
	cp DEXPAGE_EVO
	lb bc, 0, HIGH(vTilemap0)
	jr c, .got_map
	lb bc, LCDC_BG_MAP | LCDC_BLOCKS, HIGH(vTilemap1)
.got_map
	ld a, DEXENTRY_SCROLL
	ld [wDexPageSCX], a
	ld a, b
	ld [wDexPageLCDC], a
	ld a, c
	ldh [hBGMapAddress + 1], a
	ld a, DEXENTRY_BOTTOM_Y - 1
	ld [wDexPageLYC], a
	ld a, DEXGRIDJOB_PAGE
	call DexGrid_StartJob
	jmp DexGrid_WaitJob

.CopyMap:
	ld a, SCREEN_HEIGHT
.row
	push af
	ld bc, SCREEN_WIDTH
	call CopyBytes
	ld a, e
	add TILEMAP_WIDTH - SCREEN_WIDTH
	ld e, a
	adc d
	sub e
	ld d, a
	pop af
	dec a
	jr nz, .row
	ret

DexEntry_LoadLayout::
; Set the attributes and palettes for wTempSpecies.
	push de
	ld de, wBGPals1 palette 2
	call DexEntry_LoadIconPalette
	call DexEntry_LoadTextPalette
	ld de, wBGPals1 palette 3
	call DexEntry_LoadButtonPalettes
	call DexEntry_LoadMonPalette

	ld a, [wTempSpecies]
	ldh [hCurSpecies], a
	call GetBaseData
	ld bc, $7fff
	ld hl, wBGPals1 palette 7
	call DexGrid_SetColor
	ld hl, wBGPals1 palette 7 + 3 * COLOR_SIZE
	call DexGrid_SetColor
	ld a, [wBaseType1]
	and TYPE_MASK
	ld hl, wBGPals1 palette 7 + 1 * COLOR_SIZE
	call DexGrid_SetTypeColor
	ld a, [wBaseType2]
	and TYPE_MASK
	ld hl, wBGPals1 palette 7 + 2 * COLOR_SIZE
	call DexGrid_SetTypeColor

	ld hl, DexEntryAttrmap
	decoord 0, 0, wAttrmap
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	call CopyBytes
	pop de
	ld a, e
	and a
	ret z
	hlcoord 0, 17, wAttrmap
	ld bc, SCREEN_WIDTH
	xor a
	jmp ByteFill

DexEntry_LoadMonPalette:
; Load the normal or shiny palette of wTempSpecies to BG palette 1.
	ld bc, $7fff
	ld hl, wBGPals1 palette 1
	call DexGrid_SetColor
	ld bc, 0
	ld hl, wBGPals1 palette 1 + 3 * COLOR_SIZE
	call DexGrid_SetColor

	ld a, [wTempSpecies]
	get_species_index
	add hl, hl
	add hl, hl
	add hl, hl
	ld bc, PokemonPalettes
	add hl, bc
	ld a, [wPokedexShinyToggle]
	bit 0, a
	jr z, .not_shiny
	ld bc, 2 * COLOR_SIZE
	add hl, bc
.not_shiny
	push hl
	ld a, BANK(PokemonPalettes)
	call GetFarWord
	ld b, h
	ld c, l
	ld hl, wBGPals1 palette 1 + 1 * COLOR_SIZE
	call DexGrid_SetColor
	pop hl
	inc hl
	inc hl
	ld a, BANK(PokemonPalettes)
	call GetFarWord
	ld b, h
	ld c, l
	ld hl, wBGPals1 palette 1 + 2 * COLOR_SIZE
	jmp DexGrid_SetColor

DexEntry_LoadTextPalette:
	ld hl, DexEntryPalettes
	ld de, wBGPals1 palette 0
	ld bc, 1 palettes
	call FarCopyColorWRAM
	call DexGrid_GetColor
	ld hl, wBGPals1 palette 0 + 2 * COLOR_SIZE
	jmp DexGrid_SetColor

DexEntry_LoadIconPalette:
; Load the palette of the ball and the time of day icons to de.
	ld hl, DexEntryPalettes.icons
	ld bc, 1 palettes
	jmp FarCopyColorWRAM

DexEntry_LoadButtonPalettes:
; Load the two palettes of the buttons to de.
	push de
	ld hl, DexEntryPalettes.buttons
	ld bc, 2 palettes
	call FarCopyColorWRAM
	call DexGrid_GetColor
	pop hl
	push hl
	call DexGrid_SetColor
	pop hl
	ld de, 1 palettes + 2 * COLOR_SIZE
	add hl, de
	push hl
	call DexGrid_SetColor
	call DexGrid_GetDarkColor
	pop hl
	ld de, -2 * COLOR_SIZE
	add hl, de
	jmp DexGrid_SetColor

DexEvo_Open::
; Load the tiles of the Evo page, which replace some of the grid's.
	ld a, DEXEVO_TILE_TYPES_2
	ld [wDexEvoTypeTile], a
	ld hl, DexEvoCopyList
	jmp DexPics_Open.copy

DexEvo_NextTiles::
; Use the type icons and minis that aren't on screen, and clear the palettes of
; the types for the slots that stay empty.
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld hl, wBGPals1 palette 1
	ld bc, 4 palettes
	ld a, $ff
	call ByteFill
	call DexGrid_ResetWRAMBank
	ld a, [wDexEvoTypeTile]
	cp DEXEVO_TILE_TYPES_1
	lb bc, DEXEVO_TILE_TYPES_1, DEXEVO_OBJ_MINIS_1
	jr nz, .got_tiles
	lb bc, DEXEVO_TILE_TYPES_2, DEXEVO_OBJ_MINIS_2
.got_tiles
	ld a, b
	ld [wDexEvoTypeTile], a
	ld a, c
	ld [wCurIconTile], a
	ret

DexEvo_LoadTypeIcon::
; Copy the type icon at de to tile c of the ones on the Evo page.
	ld h, d
	ld l, e
	ld a, c
	swap a
	ld c, a
	and $f
	ld b, a
	ld a, c
	and $f0
	add LOW(wDexEvoTypeTiles)
	ld e, a
	ld a, b
	adc HIGH(wDexEvoTypeTiles)
	ld d, a
	call DexGrid_SetWRAMBank
	ld a, BANK(TypeLightIconGFX)
	ld bc, 4 tiles
	call FarCopyBytes
	jmp DexGrid_ResetWRAMBank

DexEvo_Show::
; Show the Evo page that DisplayDexMonEvos has drawn.
	push de
	ld a, DEXGRIDJOB_EVO_TYPES
	call DexGrid_StartJob
; Palettes 1 to 4 belong to the types.
	call DexEntry_LoadTextPalette
	ld de, wBGPals1 palette 5
	call DexEntry_LoadButtonPalettes
; This page has no menu, so its palette is free for the icons.
	ld de, wBGPals1 palette DEXEVO_PAL_ICONS
	call DexEntry_LoadIconPalette
	callfar PlaySpriteAnimations
	pop de
	jmp DexEntry_Show

DexEvo_DrawFrame::
	ld hl, DexEvoTilemap
	decoord 0, 0
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	call CopyBytes
	assert DexEvoTilemap + SCREEN_WIDTH * SCREEN_HEIGHT == DexEvoAttrmap
	decoord 0, 0, wAttrmap
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	jmp CopyBytes

DexPics_Open::
; Load the tiles of the Pics page, which replace some of the grid's.
	ld hl, DexPicsCopyList
.copy
	ld a, TRUE
	ld [wDexGridDirty], a
	jmp DexGrid_CopyTiles

DexPics_DrawFrame::
	ld hl, DexPicsTilemap
	decoord 0, 0
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	jmp CopyBytes

DexPics_LoadLayout::
; Set the attributes, and the BG palettes for wTempSpecies.
	call DexEntry_LoadMonPalette
	call DexEntry_LoadTextPalette
	ld de, wBGPals1 palette 2
	call DexEntry_LoadIconPalette
	ld de, wBGPals1 palette 3
	call DexEntry_LoadButtonPalettes
	ld hl, DexPicsAttrmap
	decoord 0, 0, wAttrmap
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	jmp CopyBytes

DexMap_LoadPalettes::
; Load BG palette 0 for the header and the frame of the map: white, both shades of
; the color chosen in the options, and black. The lines of the header are objects.
	ld hl, DexEntryPalettes
	ld de, wBGPals1 palette 0
	ld bc, 1 palettes
	call FarCopyColorWRAM
	call DexGrid_GetColor
	ld hl, wBGPals1 palette 0 + 1 * COLOR_SIZE
	call DexGrid_SetColor
	call DexGrid_GetDarkColor
	ld hl, wBGPals1 palette 0 + 2 * COLOR_SIZE
	call DexGrid_SetColor
	ld bc, palred 23 + palgreen 23 + palblue 23
	ld hl, wOBPals1 palette PAL_DEXMAP_LINE + 3 * COLOR_SIZE
	jmp DexGrid_SetColor

DexEntryPalettes:
; 0: text and frame, also on the Evo and Pics pages. The third color depends on wCurPokedexColor.
	RGB 31, 31, 31, 23, 23, 23, 26, 10, 06, 00, 00, 00
.icons
; 2: ball, and time of day icons of the Area pages. DEXEVO_PAL_ICONS on the Evo page.
	RGB 31, 31, 31, 31, 20, 10, 26, 10, 06, 00, 00, 00
.buttons
; 3: buttons. The first color depends on wCurPokedexColor.
	RGB 26, 10, 06, 23, 23, 23, 31, 31, 31, 31, 31, 31
; 4: menu. The first color, and the third one for the cursor, depend on wCurPokedexColor.
	RGB 11, 14, 31, 23, 23, 23, 26, 10, 06, 31, 31, 31

; The maps of the pages are one tile wider than the screen, as it is scrolled by 4 pixels.
DexEntryTilemap:
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/entry.tilemap", y * (SCREEN_WIDTH + 1), SCREEN_WIDTH
endr
DexEntryAttrmap:
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/entry.attrmap", y * (SCREEN_WIDTH + 1), SCREEN_WIDTH
endr
DexEntryRightEdge: ; tiles, then attributes
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/entry.tilemap", y * (SCREEN_WIDTH + 1) + SCREEN_WIDTH, 1
endr
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/entry.attrmap", y * (SCREEN_WIDTH + 1) + SCREEN_WIDTH, 1
endr

DexEvoTilemap:
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/evo.tilemap", y * (SCREEN_WIDTH + 1), SCREEN_WIDTH
endr
DexEvoAttrmap:
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/evo.attrmap", y * (SCREEN_WIDTH + 1), SCREEN_WIDTH
endr
DexEvoRightEdge:
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/evo.tilemap", y * (SCREEN_WIDTH + 1) + SCREEN_WIDTH, 1
endr
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/evo.attrmap", y * (SCREEN_WIDTH + 1) + SCREEN_WIDTH, 1
endr

DexPicsTilemap:
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/pics.tilemap", y * (SCREEN_WIDTH + 1), SCREEN_WIDTH
endr
DexPicsAttrmap:
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/pics.attrmap", y * (SCREEN_WIDTH + 1), SCREEN_WIDTH
endr
DexPicsRightEdge:
; These tiles cannot be flipped: the animation of the picture clears the attributes of
; this column (see PokeAnim_SetVBank1). That is why pics_frame.png has mirrored tiles.
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/pics.tilemap", y * (SCREEN_WIDTH + 1) + SCREEN_WIDTH, 1
endr
for y, SCREEN_HEIGHT
	INCBIN "gfx/pokedex/pics.attrmap", y * (SCREEN_WIDTH + 1) + SCREEN_WIDTH, 1
endr

	ds align[4]
DexEntryBottomRow: ; tiles and attributes for each DEXPAGE_* constant
for n, const_value
	INCBIN "gfx/pokedex/buttons.tilemap", n * TILEMAP_WIDTH, TILEMAP_WIDTH
	INCBIN "gfx/pokedex/buttons.attrmap", n * TILEMAP_WIDTH, TILEMAP_WIDTH
endr
	assert @ - DexEntryBottomRow == const_value * 2 * TILEMAP_WIDTH
DexEntryLinesGFX:
	INCBIN "gfx/pokedex/entry_lines.2bpp"

DexEntryFrameGFX:
	INCBIN "gfx/pokedex/entry_frame.2bpp", 0, (' ' - DEXENTRY_FIRST_TILE) tiles
DexEntryBlankTile:
	INCBIN "gfx/pokedex/entry_frame.2bpp", (' ' - DEXENTRY_FIRST_TILE) tiles
	assert @ - DexEntryFrameGFX == ($80 - DEXENTRY_FIRST_TILE) tiles
DexEntryPageGFX:
	INCBIN "gfx/pokedex/entry_pages.2bpp", 0, NUM_DEXENTRY_PAGE_TILES tiles
DexEntryMathGFX:
	INCBIN "gfx/pokedex/entry_pages.2bpp", NUM_DEXENTRY_PAGE_TILES tiles
DexEvoFrameGFX:
	INCBIN "gfx/pokedex/evo_frame.2bpp"
	assert @ - DexEvoFrameGFX == (NUM_DEXEVO_TILES + NUM_DEXEVO_GLYPHS) tiles
DexPicsFrameGFX:
	INCBIN "gfx/pokedex/pics_frame.2bpp"
	assert @ - DexPicsFrameGFX == NUM_DEXPICS_TILES tiles

DexEntryPageCopyList:
	dexcopy NUM_DEXENTRY_PAGE_TILES, 1, DexEntryPageGFX, vTiles4 tile (DEXENTRY_TILE_PAGE_A - $80)
	db 0

DexEvoCopyList:
	dexcopy NUM_DEXEVO_TILES, 1, DexEvoFrameGFX, vTiles3
	dexcopy NUM_DEXEVO_GLYPHS, 0, DexEvoFrameGFX + NUM_DEXEVO_TILES * TILE_SIZE, vTiles0 tile DEXEVO_FIRST_GLYPH
	dexcopy 1, 0, DexEntryBlankTile, vTiles0 tile ' '
	dexcopy 1, 1, DexEntryBlankTile, vTiles3 tile ' '
	db 0

DexPicsCopyList:
	dexcopy NUM_DEXPICS_TILES, 0, DexPicsFrameGFX, vTiles0 tile DEXPICS_FIRST_TILE
	dexcopy 1, 0, DexEntryBlankTile, vTiles0 tile ' '
	dexcopy 1, 1, DexEntryBlankTile, vTiles3 tile ' '
	db 0
