; The Option, Colours, Search and Unown pages of the Pokedex, in the style of Polished Crystal.
;
; They use vTilemap0 like the entry, with BG tiles from vTiles3 instead of vTiles2,
; so the grid stays intact in VRAM and can be shown again at once. The Unown page only
; replaces the tiles of Slowpoke, since the Option page is shown before and after it.
; Each page is drawn to wDexPageMap, and shown in a single VBlank.
;
; The lines of text are in adjacent rows of the BG map. DexMenu_LCD spreads them out by
; changing the vertical scroll, which shows an empty row as often as needed.

INCLUDE "gfx/pokedex/menu_tiles.asm"

DEF DEXMENU_TILE_SLOWPOKE EQU $40
DEF NUM_DEXMENU_SLOWPOKE_TILES EQU $2f ; 5 frames of 3x3 tiles, with 16 tiles to a row
; The last tile of the first row is the left arrow next to the types, for DEXMENUROW_VALUE in menu.tilemap.
	assert DEXMENU_TILE_SLOWPOKE + 15 == $4f

; Until the page is drawn, its buffer holds the tiles to copy to VRAM and their list.
DEF DEXMENU_COPY_LIST EQUS "(wDexPageMap + 96 tiles)"
DEF DEXMENU_COPY_LIST_LENGTH EQU 2 * 6 + 1

DEF DEXMENU_ROW_WIDTH EQU SCREEN_WIDTH + 1

; Tiles of the Unown page. The letters are in bank 0, after the objects of the grid.
; The two pictures are here, and in the set of picture tiles that the grid isn't using.
DEF DEXUNOWN_TILE_PIC     EQU $24
DEF DEXUNOWN_TILE_LETTERS EQU $53
	assert DEXUNOWN_TILE_PIC >= NUM_DEXMENU_TILES
	assert DEXUNOWN_TILE_PIC + 7 * 7 <= DEXUNOWN_FIRST_TILE
	assert DEXUNOWN_TILE_LETTERS + NUM_UNOWN <= ' '

DEF DEXUNOWN_COLS EQU 7

; Type icons of the Search page, in the place of the picture of the Unown page.
; There are two sets, for the types that are on screen and the next ones.
DEF DEXSEARCH_TILE_TYPES_1 EQU $24
DEF DEXSEARCH_TILE_TYPES_2 EQU DEXSEARCH_TILE_TYPES_1 + 2 * 4
	assert DEXSEARCH_TILE_TYPES_1 >= NUM_DEXMENU_TILES
	assert DEXSEARCH_TILE_TYPES_2 + 2 * 4 <= DEXMENU_TILE_SLOWPOKE

; First rows of the entries in the BG map
DEF DEXOPTION_ROW EQU 4
DEF DEXCOLOR_ROW  EQU 3
DEF DEXOPTION_TEXT_ROW EQU 13 ; two rows

; OAM coordinates of Slowpoke
DEF DEXSEARCH_SLOWPOKE_X EQU 76
DEF DEXSEARCH_SLOWPOKE_Y EQU 34

MACRO dexmenu_coord
; register, x, y in wDexPageMap
	ld \1, wDexPageMap + (\3) * TILEMAP_WIDTH + (\2)
ENDM

MACRO dexmenu_text
; x, y, text
	dw wDexPageMap + (\2) * TILEMAP_WIDTH + (\1)
	db \3, "@"
ENDM

MACRO dexmenu_split
; line on screen, line of the BG map to show from there on
	db (\1) - 1, LOW((\2) - (\1))
ENDM

MACRO dexmenu_entries
; number of entries, height of each, line of the first one, its row in the BG map
; The row above the first one has to be empty.
	for n, 1, \1
		if (\2) > TILE_WIDTH
			dexmenu_split (\3) + (n - 1) * (\2) + TILE_WIDTH, ((\4) - 1) * TILE_WIDTH
		endc
		dexmenu_split (\3) + n * (\2), ((\4) + n) * TILE_WIDTH
	endr
ENDM

DexMenu_OpenOption::
	call DexMenu_Open
DexMenu_DrawOption::
; Draw the options, and the description of the selected one.
	ld a, [wDexArrowCursorPosIndex]
	ld hl, DexOptionDescriptions
	call DexMenu_GetPointer
	jr DexMenu_ShowOption

DexMenu_ShowChangingModes::
	ld hl, DexOptionChangingModes
	; fallthrough

DexMenu_ShowOption:
; Show the options with the two lines of text at hl.
	push hl
; Unown Mode is listed below the Movedex, so it shows the Movedex too.
	ld b, 6
	ld a, [wUnlockedUnownMode]
	and a
	jr nz, .got_number
	dec b
	ld a, [wStatusFlags]
	bit STATUSFLAGS_MOVEDEX_F, a
	jr nz, .got_number
	dec b
.got_number
	ld a, b
	ld [wDexMenuEntries], a

	call DexMenu_HideObjects
	ld hl, DexOptionPage
	call DexMenu_DrawPage
	pop hl
	dexmenu_coord de, 2, DEXOPTION_TEXT_ROW
	call DexMenu_PlaceLines

	ld hl, DexOptionNames
	dexmenu_coord de, 2, DEXOPTION_ROW
	ld a, [wDexMenuEntries]
	ld b, a
.loop
	push bc
	call DexMenu_PlaceLine
	pop bc
	dec b
	jr nz, .loop

	ld b, DEXOPTION_ROW
	call DexMenu_PlaceCursor
	ld a, [wDexMenuEntries]
	sub 4
	ld hl, DexOptionSplits
	call DexMenu_GetPointer
	jmp DexMenu_ShowPage

DexMenu_OpenColors::
	call DexMenu_Open
DexMenu_DrawColors::
	call DexMenu_HideObjects
	ld a, NUM_DEXCOLORS
	ld [wDexMenuEntries], a
	ld hl, DexColorsPage
	call DexMenu_DrawPage

; the balls, two for each palette
	dexmenu_coord hl, 11, DEXCOLOR_ROW
	ld b, 0
.loop
	push hl
	ld a, b
	and 1
	xor 1
	add DEXMENU_TILE_BALL
	ld [hl], a
	ld de, DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH
	add hl, de
	ld a, b
	srl a
	add OAM_BANK1 | 3
	ld [hl], a
	pop hl
	ld de, TILEMAP_WIDTH
	add hl, de
	inc b
	ld a, b
	cp NUM_DEXCOLORS
	jr nz, .loop

	ld b, DEXCOLOR_ROW
	call DexMenu_PlaceCursor
	ld hl, DexColorsSplits
	jmp DexMenu_ShowPage

DexMenu_OpenSearch::
	call DexMenu_Open
	ld hl, DexSearchCopyList
	call DexMenu_CopyTiles
DexMenu_DrawSearch::
	ld a, 4
	ld [wDexMenuEntries], a
	xor a
	ld [wDexSearchSlowpokeFrame], a
	inc a
	ldh [hOAMUpdate], a ; don't show it before the page
	call DexMenu_DrawSlowpoke
	call DexMenu_LoadTypes
	ld hl, DexSearchPage
	call DexMenu_DrawPage
	call DexMenu_PlaceTypes
	ld a, [wDexArrowCursorPosIndex]
	ld hl, .CursorCoords
	call DexMenu_GetPointer
	ld [hl], '▶'
	ld hl, DexSearchSplits
	jr DexMenu_ShowSearchPage

.CursorCoords:
	dw wDexPageMap +  7 * TILEMAP_WIDTH + 1 ; type 1
	dw wDexPageMap +  9 * TILEMAP_WIDTH + 1 ; type 2
	dw wDexPageMap + 12 * TILEMAP_WIDTH + 1 ; begin search
	dw wDexPageMap + 14 * TILEMAP_WIDTH + 1 ; cancel

DexMenu_ShowTypeNotFound::
; Slowpoke stays on screen.
	ld hl, DexSearchMessagePage
	call DexMenu_DrawPage
	call DexMenu_PlaceTypes
	ld hl, DexSearchMessageSplits
	; fallthrough

DexMenu_ShowSearchPage:
; Show the page with the splits at hl and the colours of the types.
	push hl
	call DexMenu_ResetWRAMBank
	call DexMenu_LoadPalettes
	ld hl, wBGPals2 palette 3 + 1 * COLOR_SIZE
	ld a, [wDexSearchMonType1]
	call .SetTypeColor
	ld a, [wDexSearchMonType2]
	call .SetTypeColor
	ld bc, $7fff
	call DexMenu_SetColor
	pop hl
	jmp DexMenu_ShowPageWithPalettes

.SetTypeColor:
	push hl
	and a
	call nz, DexMenu_GetTypeColor
	pop hl
	jmp DexMenu_SetColor

DexMenu_LoadTypes:
; Load the icons of the types to search to the tiles that aren't on screen.
	call DexMenu_WaitJob
	call DexMenu_SetWRAMBank
	ld a, [wDexSearchMonType1]
	ld hl, TypeLightIconGFX
	ld de, wDexGridSearchTypeTiles
	call DexMenu_GetTypeIcon
	ld a, [wDexSearchMonType2]
	ld hl, TypeDarkIconGFX
	ld de, wDexGridSearchTypeTiles + 4 tiles
	and a
	call nz, DexMenu_GetTypeIcon
	ld hl, wDexUnownSide
	ld a, [hl]
	xor 1
	ld [hl], a
	ld hl, DexSearchTypesCopyList1
	jmp z, DexMenu_CopyTiles
	ld hl, DexSearchTypesCopyList2
	jmp DexMenu_CopyTiles

DexMenu_ConvertType:
; a = type constant of type a on the search screen
	push hl
	dec a
	ld c, a
	ld b, 0
	ld hl, PokedexTypeSearchConversionTable
	add hl, bc
	ld a, BANK(PokedexTypeSearchConversionTable)
	call GetFarByte
	and TYPE_MASK
	pop hl
	ret

DexMenu_GetTypeIcon:
; Copy the icon of type a on the search screen from the ones at hl to de.
	push de
	call DexMenu_ConvertType
	ld bc, 4 tiles
	call AddNTimes
	pop de
	ld a, BANK(TypeLightIconGFX)
	ld bc, 4 tiles
	jmp FarCopyBytes

DexMenu_GetTypeColor:
; bc = colour of type a on the search screen
	call DexMenu_ConvertType
	ld c, a
	ld b, 0
	ld hl, TypeIconPals
	add hl, bc
	add hl, bc
	ld a, BANK(TypeIconPals)
	call GetFarWord
	ld b, h
	ld c, l
	ret

DexMenu_AnimateSlowpoke::
; 5 rounds of 5 frames
	ld b, 5 * 5
.loop
	push bc
	call DexMenu_DrawSlowpoke
	ld c, 7
	call DelayFrames
	ld hl, wDexSearchSlowpokeFrame
	inc [hl]
	ld a, [hl]
	sub 5
	jr nz, .next
	ld [hl], a
.next
	pop bc
	dec b
	jr nz, .loop
	call DexMenu_DrawSlowpoke
	ld c, 32
	jmp DelayFrames

DexMenu_OpenUnown::
; This is only opened from the Option page.
	call DexMenu_WaitJob
	call DexMenu_SetWRAMBank
	ld hl, DexUnownFrameGFX
	ld de, wDexPageMap
	ld bc, NUM_DEXUNOWN_TILES tiles
	call CopyBytes
	ld a, BANK(UnownFont)
	ld hl, UnownFont
	ld bc, NUM_UNOWN tiles
	call FarCopyBytes
	ld hl, DexUnownCopyList
	call DexMenu_CopyTiles
	xor a
	ld [wDexCurUnownIndex], a
	; fallthrough

DexMenu_DrawUnown::
; Draw the forms that have been caught in the order that they were, and the selected one.
	ld a, [wDexCurUnownIndex]
	call .GetForm
	call .LoadPic
	call .DrawCursor
	ld hl, DexUnownPage
	call DexMenu_DrawPage

; the picture
	call .GetPicTile
	dexmenu_coord hl, 1, 1
	ld de, TILEMAP_WIDTH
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

; the letters
	dexmenu_coord hl, 4, 10
	xor a
.letter_row
	ld b, DEXUNOWN_COLS
.letter
	ld c, a
	push hl
	call .GetForm
	pop hl
	jr z, .got_letters
	call .PlaceLetter
	inc hl
	inc hl
	ld a, c
	inc a
	cp NUM_UNOWN
	ld c, a
	jr z, .got_letters
	dec b
	jr nz, .letter
	ld de, 2 * TILEMAP_WIDTH - 2 * DEXUNOWN_COLS
	add hl, de
	jr .letter_row
.got_letters
	ld a, c
	ld [wDexUnownCount], a

; the name and the word
	ld a, [wDexCurUnownIndex]
	call .GetForm
	dexmenu_coord hl, 16, 3
	call .PlaceLetter
	ld hl, UnownWords
	call DexMenu_GetPointer
	call DexMenu_SetWRAMBank
	dexmenu_coord de, 10, 5
.word
	ld a, [hli]
	cp -1
	jr z, .got_word
	add DEXUNOWN_TILE_LETTERS - FIRST_UNOWN_CHAR
	ld [de], a
	inc de
	jr .word
.got_word
	call .LoadPalettes
	ld hl, DexSearchSplits
	jmp DexMenu_ShowPageWithPalettes

.GetForm:
; a = Unown form a on the list, or 0 with z
	ld hl, wUnownDex
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	call DexMenu_ResetWRAMBank
	ld a, [hl]
	and a
	ret

.PlaceLetter:
; Place the letter of form a at hl. Preserves a.
	push af
	call DexMenu_SetWRAMBank
	pop af
	add DEXUNOWN_TILE_LETTERS - 1
	ld [hl], a
	sub DEXUNOWN_TILE_LETTERS - 1
	ret

.GetPicTile:
; a = first tile of the current picture
	ld a, [wDexUnownSide]
	and a
	ld a, DEXUNOWN_TILE_PIC
	ret nz
	ld a, [wDexGridInfoSide]
	and a
	ld a, DEXGRID_TILE_PIC_1
	ret z
	ld a, DEXGRID_TILE_PIC_2
	ret

.LoadPic:
; Load the picture of form a to the tiles that aren't on screen.
	ld b, a
	ld hl, wUnownLetter
	ld a, [hl]
	push af
	ld [hl], b
	load_species_id UNOWN
	ldh [hCurPartySpecies], a
	ldh [hCurSpecies], a
	call GetBaseData
	farcall PrepareFrontpic
	call DexMenu_SetWRAMBank
	ld hl, sPaddedEnemyFrontpic
	ld de, wDexGridPicTiles
	ld bc, 7 * 7 tiles
	call CopyBytes
	call CloseSRAM
	call DexMenu_ResetWRAMBank
	pop af
	ld [wUnownLetter], a

	ld hl, wDexUnownSide
	ld a, [hl]
	xor 1
	ld [hl], a
	call .GetPicTile
	swap a
	ld b, a
	call DexMenu_SetWRAMBank
	ld hl, DEXMENU_COPY_LIST
	ld a, 7 * 7
	ld [hli], a
	ld a, 1
	ld [hli], a
	ld a, LOW(wDexGridPicTiles)
	ld [hli], a
	ld a, HIGH(wDexGridPicTiles)
	ld [hli], a
	ld a, b
	and $f0
	ld [hli], a
	ld a, b
	and $f
	add HIGH(vTiles0)
	ld [hli], a
	ld [hl], 0
	jmp DexMenu_CopyWRAMList

.DrawCursor:
	call DexMenu_HideObjects
	ld a, [wDexCurUnownIndex]
	ld b, 91 - 16
.cursor_row
	ld c, a
	ld a, b
	add 16
	ld b, a
	ld a, c
	sub DEXUNOWN_COLS
	jr nc, .cursor_row
	ld a, c
	swap a
	add 35
	ld c, a
; four corners around the letter
	ld hl, wShadowOAM
	ld d, OAM_BANK1
	call .CursorObject
	inc c
	ld d, OAM_BANK1 | OAM_XFLIP
	call .CursorObject
	inc b
	ld d, OAM_BANK1 | OAM_XFLIP | OAM_YFLIP
	call .CursorObject
	dec c
	ld d, OAM_BANK1 | OAM_YFLIP
.CursorObject:
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, DEXUNOWN_TILE_CURSOR
	ld [hli], a
	ld a, d
	ld [hli], a
	ret

.LoadPalettes:
	call DexMenu_ResetWRAMBank
	ld hl, DexUnownPalettes
	ld de, wBGPals2 palette 2
	ld bc, 2 palettes
	call FarCopyColorWRAM
	ld hl, DexUnownPalettes.cursor
	ld de, wOBPals2
	ld bc, 1 palettes
	call FarCopyColorWRAM
	ld hl, wBGPals2 palette 6
	ld bc, $7fff
	call DexMenu_SetColor
	ld de, PokemonPalettes + UNOWN * 4 * COLOR_SIZE
	call .CopyColor
	call .CopyColor
	ld bc, 0
	jmp DexMenu_SetColor

.CopyColor:
	push hl
	ld h, d
	ld l, e
	ld a, BANK(PokemonPalettes)
	call GetFarWord
	ld b, h
	ld c, l
	pop hl
	inc de
	inc de
	jmp DexMenu_SetColor

INCLUDE "data/pokemon/unown_words.asm"

DexUnownPalettes:
; 2: bricks
	RGB 31, 30, 21, 25, 24, 15, 31, 31, 31, 00, 00, 00
; 3: boxes and text
	RGB 31, 31, 31, 31, 30, 21, 16, 14, 07, 00, 00, 00
.cursor
	RGB 31, 31, 31, 07, 16, 26, 31, 31, 31, 00, 00, 00

DexUnownPage:
	db DEXENTRY_SCROLL ; hSCY
	db DEXMENUROW_UNOWN + 0, DEXMENUROW_UNOWN + 1, DEXMENUROW_UNOWN + 2, DEXMENUROW_UNOWN + 3, DEXMENUROW_UNOWN + 4
	db DEXMENUROW_UNOWN + 5, DEXMENUROW_UNOWN + 6, DEXMENUROW_UNOWN + 1, DEXMENUROW_UNOWN + 7, DEXMENUROW_UNOWN + 8
	db DEXMENUROW_UNOWN + 9, DEXMENUROW_UNOWN + 10, DEXMENUROW_UNOWN + 9, DEXMENUROW_UNOWN + 11, DEXMENUROW_UNOWN + 9
	db DEXMENUROW_UNOWN + 9, DEXMENUROW_UNOWN + 12, DEXMENUROW_UNOWN + 13, DEXMENUROW_UNOWN + 14
	dexmenu_text 10, 3, "Unown"
	dw 0

DexMenu_DrawResultsBox::
; Replace the numbers of seen and caught Pokemon on the grid with the number of
; search results and the types.
	ld hl, wDexGridTypeColors + 2 * COLOR_SIZE ; white text
	ld a, LOW(PALRGB_WHITE)
	ld [hli], a
	ld [hl], HIGH(PALRGB_WHITE)
	hlcoord 1, 0
	ld a, ' ' ; PrintNum skips these
	ld [hld], a
	ld [hl], a
	push hl
	ld a, [wDexSearchResultCount]
	ld c, a
	ld a, [wDexSearchResultCount + 1]
	ld b, a
	call PrintSetBitCount
	pop hl
	call DexMenu_WaitJob
	call DexMenu_SetWRAMBank
	ld de, wDexGridTilemap + 6 * TILEMAP_WIDTH + 17
	ld bc, 3
	call CopyBytes
	ld hl, .Results
	ld de, wDexGridTilemap + 6 * TILEMAP_WIDTH + 9
	call DexMenu_PlaceString
	ld hl, wDexGridTilemap + 7 * TILEMAP_WIDTH + 9
	ld a, ' '
	ld bc, 11
	call ByteFill
; the Select button does nothing here
	ld hl, .NoButton
	ld de, wDexGridTilemap + 18 * TILEMAP_WIDTH + 2
	ld bc, .NoButtonEnd - .NoButton
	call CopyBytes

	ld a, [wDexSearchMonType1]
	ld hl, TypeLightIconGFX
	ld de, wDexGridSearchTypeTiles
	call DexMenu_GetTypeIcon
	ld a, [wDexSearchMonType1]
	call DexMenu_GetTypeColor
	ld hl, wDexGridTypeColors
	ld a, c
	ld [hli], a
	ld [hl], b
	ld hl, wDexGridTilemap + 7 * TILEMAP_WIDTH + 10
	ld a, DEXGRID_TILE_TYPE_1
	call .PlaceType
	ld a, [wDexSearchMonType1]
	ld b, a
	ld a, [wDexSearchMonType2]
	and a
	jr z, .done
	cp b
	jr z, .done
	ld hl, TypeDarkIconGFX
	ld de, wDexGridSearchTypeTiles + 4 tiles
	call DexMenu_GetTypeIcon
	ld a, [wDexSearchMonType2]
	call DexMenu_GetTypeColor
	ld hl, wDexGridTypeColors + COLOR_SIZE
	ld a, c
	ld [hli], a
	ld [hl], b
	ld hl, wDexGridTilemap + 7 * TILEMAP_WIDTH + 14
	ld a, DEXGRID_TILE_TYPE_2
	call .PlaceType
.done
	jr DexMenu_ResetWRAMBank

.PlaceType:
rept 4
	ld [hli], a
	inc a
endr
	ret

.Results:
	db "Results/@"

.NoButton:
	db $00, $02, $00, $00, $00, $03, $00
.NoButtonEnd:

DexMenu_Open:
; Get the tiles of these pages into VRAM, out of sight if the grid is shown.
	xor a
	ldh [hBGMapMode], a
	ldh a, [hVBlankHookFunction]
	and a
	jr nz, .running
; This was opened from one of the other screens, which have replaced everything.
	newfarcall DexGrid_Prepare
	newfarcall DexEntry_StartScroll
.running
	call DexMenu_WaitJob
	call DexMenu_SetWRAMBank
	ld hl, DexMenuFrameGFX
	ld de, wDexPageMap
	ld bc, NUM_DEXMENU_TILES tiles
	call CopyBytes
IF USE_COMPRESSED_POKEDEX_GFX == FALSE
	ld a, BANK(PokedexSlowpokeGFX)
	ld hl, PokedexSlowpokeGFX
	ld bc, NUM_DEXMENU_SLOWPOKE_TILES tiles
	call FarCopyBytes
ELSE
	ld a, BANK(PokedexSlowpokeLZ)
	ld hl, PokedexSlowpokeLZ
	call FarDecompress
ENDC
	ld hl, DexMenuCopyList
	; fallthrough

DexMenu_CopyTiles:
; Copy the tiles in the list at hl to VRAM. The list is copied to WRAM, for
; DexGrid_Interrupt to read it.
	push hl
	call DexMenu_WaitJob
	pop hl
	call DexMenu_SetWRAMBank
	ld de, DEXMENU_COPY_LIST
	ld bc, DEXMENU_COPY_LIST_LENGTH
	call CopyBytes
DexMenu_CopyWRAMList:
; The list is at DEXMENU_COPY_LIST already.
	call DexMenu_ResetWRAMBank
	ld hl, wDexCopyList
	ld a, LOW(DEXMENU_COPY_LIST)
	ld [hli], a
	ld [hl], HIGH(DEXMENU_COPY_LIST)
	ld a, DEXGRIDJOB_COPY
	ld [wDexGridJob], a
	; fallthrough

DexMenu_WaitJob:
	ld a, [wDexGridJob]
	and a
	ret z
	call DelayFrame
	jr DexMenu_WaitJob

DexMenu_SetWRAMBank:
	ld a, BANK(wDexPageMap)
	ldh [rWBK], a
	ret

DexMenu_ResetWRAMBank:
	ld a, 1
	ldh [rWBK], a
	ret

DexMenu_GetPointer:
; hl = entry a of the table of pointers at hl
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

DexMenu_HideObjects:
; They stay on screen until the page is shown.
	ld a, TRUE
	ldh [hOAMUpdate], a
	jmp ClearSprites

DexMenu_DrawSlowpoke:
; Draw the current frame.
	ldh a, [hOAMUpdate]
	push af
	ld a, TRUE
	ldh [hOAMUpdate], a
	call ClearSprites
	ld a, [wDexSearchSlowpokeFrame]
	ld c, a
	add a
	add c
	add DEXMENU_TILE_SLOWPOKE
	ld e, a
	ld hl, wShadowOAM
	lb bc, DEXSEARCH_SLOWPOKE_Y, DEXSEARCH_SLOWPOKE_X
.loop
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	ld a, e
	ld [hli], a
	ld a, OAM_BANK1
	ld [hli], a
	inc e
	ld a, c
	add TILE_WIDTH
	ld c, a
	cp DEXSEARCH_SLOWPOKE_X + 3 * TILE_WIDTH
	jr nz, .loop
	ld c, DEXSEARCH_SLOWPOKE_X
	ld a, e
	add 16 - 3
	ld e, a
	ld a, b
	add TILE_WIDTH
	ld b, a
	cp DEXSEARCH_SLOWPOKE_Y + 3 * TILE_WIDTH
	jr nz, .loop
	pop af
	ldh [hOAMUpdate], a
	ret

DexMenu_DrawPage:
; Draw the page at hl to wDexPageMap. Leaves its WRAM bank switched in.
	push hl
	call DexMenu_WaitJob
	pop hl
	ld a, [hli]
	ld [wDexPageSCY], a
	call DexMenu_SetWRAMBank
	ld de, wDexPageMap
	ld b, DEXGRID_MAP_HEIGHT
.row
	ld a, [hli]
	push hl
	push bc
	ld hl, DexMenuRows
	ld bc, 2 * DEXMENU_ROW_WIDTH
	call AddNTimes
	push de
	ld bc, DEXMENU_ROW_WIDTH
	call CopyBytes
	pop de
	push de
	ld a, e
	add LOW(DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH)
	ld e, a
	ld a, d
	adc HIGH(DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH)
	ld d, a
	ld bc, DEXMENU_ROW_WIDTH
	call CopyBytes
	pop de
	ld a, e
	add TILEMAP_WIDTH
	ld e, a
	adc d
	sub e
	ld d, a
	pop bc
	pop hl
	dec b
	jr nz, .row

.text
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	or e
	ret z
	call DexMenu_PlaceString
	jr .text

DexMenu_PlaceLines:
; Copy two strings from hl to the rows at de.
	call DexMenu_PlaceLine
	; fallthrough

DexMenu_PlaceLine:
; Copy the string at hl to de. Leaves de at the next row, and hl at the next string.
	push de
	call DexMenu_PlaceString
	pop de
	ld a, e
	add TILEMAP_WIDTH
	ld e, a
	ret nc
	inc d
	ret

DexMenu_PlaceString:
	ld a, [hli]
	cp '@'
	ret z
	ld [de], a
	inc de
	jr DexMenu_PlaceString

DexMenu_PlaceCursor:
; Place the cursor at the selected entry, with the first one in row b.
	ld a, [wDexArrowCursorPosIndex]
	add b
	dexmenu_coord hl, 1, 0
	ld bc, TILEMAP_WIDTH
	call AddNTimes
	ld [hl], '▶'
	ret

DexMenu_PlaceTypes:
; Place the icons of the types to search.
	ld a, [wDexUnownSide]
	and a
	ld b, DEXSEARCH_TILE_TYPES_1
	jr z, .got_tiles
	ld b, DEXSEARCH_TILE_TYPES_2
.got_tiles
	dexmenu_coord hl, 12, 7
	call .Icon ; there always is a first type
	dexmenu_coord hl, 12, 9
	ld a, [wDexSearchMonType2]
	and a
	jr nz, .Icon
	ld a, '-'
rept 4
	ld [hli], a
endr
	ret

.Icon:
; Place the 4 tiles from b on at hl. Leaves b at the next one.
	ld de, DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH
	ld c, 4
.loop
	ld [hl], b
	inc b
	push hl
	add hl, de
	ld [hl], OAM_BANK1 | 3
	pop hl
	inc hl
	dec c
	jr nz, .loop
	ret

DexMenu_ShowPage:
; Switch the screen to wDexPageMap in a single VBlank, with the splits at hl.
	call DexMenu_ResetWRAMBank
	push hl
	call DexMenu_LoadPalettes
	pop hl
DexMenu_ShowPageWithPalettes:
; The same, with the palettes that are at wBGPals2 and wOBPals2.
	ld a, [hli]
	ld [wDexPageLYC], a
; Copy them to the buffer that isn't in use.
	ld de, wDexSplits1
	ld a, [wDexPageSplits]
	cp e
	jr nz, .got_buffer
	ld de, wDexSplits2
.got_buffer
	push de
	ld bc, wDexSplits2 - wDexSplits1
	call CopyBytes
	ld a, LCDC_BLOCKS
	ld [wDexPageLCDC], a
	ld a, DEXENTRY_SCROLL
	ld [wDexPageSCX], a
	ld a, HIGH(vTilemap0)
	ldh [hBGMapAddress + 1], a
	pop de
; Neither interrupt may see only one of these two.
	di
	ld a, e
	ld [wDexPageSplits], a
	ld a, DEXGRIDJOB_PAGE
	ld [wDexGridJob], a
	ei
	call DexMenu_WaitJob
; the other pages all start with this one
	ld a, DEXENTRY_SCROLL
	ld [wDexPageSCY], a
	ret

DexMenu_LoadPalettes:
	ld hl, DexMenuPalettes
	ld de, wBGPals2
	ld bc, 3 palettes
	call FarCopyColorWRAM
	ld hl, DexSlowpokePalette
	ld de, wOBPals2
	ld bc, 1 palettes
	call FarCopyColorWRAM
	ld hl, PokemonPalettes + SLOWPOKE * 4 * COLOR_SIZE
	ld a, BANK(PokemonPalettes)
	call GetFarWord
	ld b, h
	ld c, l
	ld hl, wOBPals2 palette 0 + 2 * COLOR_SIZE
	call DexMenu_SetColor

	newfarcall DexGrid_GetColor
	ld hl, wBGPals2 palette 0 + 2 * COLOR_SIZE
	call DexMenu_SetColor
	ld hl, wBGPals2 palette 2
	call DexMenu_SetColor

; the colours to choose from, as the second and third colours of palettes 3 and up
	ld hl, wBGPals2 palette 3
	ld de, DexGridColors
	ld a, (NUM_DEXCOLORS + 1) / 2
.loop
	push af
	ld bc, $7fff
	call DexMenu_SetColor
	call .CopyColor
	call .CopyColor
	ld bc, 0
	call DexMenu_SetColor
	pop af
	dec a
	jr nz, .loop
	ret

.CopyColor:
	push hl
	ld h, d
	ld l, e
	ld a, BANK(DexGridColors)
	call GetFarWord
	ld b, h
	ld c, l
	pop hl
	inc de
	inc de
	; fallthrough

DexMenu_SetColor:
; Set the colour at hl to bc. Leaves hl at the next one.
	ld a, BANK(wBGPals2)
	ldh [rWBK], a
	ld a, c
	ld [hli], a
	ld a, b
	ld [hli], a
	jmp DexMenu_ResetWRAMBank

DexMenuPalettes:
; 0: text and frame. The third colour depends on wCurPokedexColor.
	RGB 31, 31, 31, 23, 23, 23, 26, 10, 06, 00, 00, 00
; 1: top of the description
	RGB 31, 31, 31, 23, 23, 23, 00, 00, 00, 11, 14, 31
; 2: title. The first colour depends on wCurPokedexColor. Palette 3 has the types on the Search page.
	RGB 26, 10, 06, 00, 00, 00, 00, 00, 00, 31, 31, 31

DexSlowpokePalette:
; The third colour is replaced by the first one of Slowpoke's own palette.
	RGB 31, 31, 31, 31, 27, 19, 31, 10, 17, 00, 00, 00

DexOptionPage:
	db 8 ; hSCY
	db DEXMENUROW_PAPER, DEXMENUROW_TOP, DEXMENUROW_TITLE
rept 8
	db DEXMENUROW_BLANK
endr
	db DEXMENUROW_MIDDLE, DEXMENUROW_TEXT, DEXMENUROW_TEXT, DEXMENUROW_TEXT, DEXMENUROW_TEXT_END
rept 3
	db DEXMENUROW_PAPER
endr
	dexmenu_text 1, 2, "Option"
	dw 0

DexOptionNames:
	db "Pokédex Colour@"
	db "A to Z Mode@"
	db "Johto Mode@"
	db "National Mode@"
	db "Movedex@"
	db "Unown Mode@"

DexOptionDescriptions:
	dw .Color
	dw .ABCMode
	dw .JohtoMode
	dw .NationalMode
	dw .Movedex
	dw .UnownMode

.Color:
	db "Change the colour@"
	db "of the Pokédex.@"

.ABCMode:
	db "<PK><MN> are listed@"
	db "alphabetically.@"

.JohtoMode:
	db "<PK><MN> are listed in@"
	db "regional order.@"

.NationalMode:
	db "<PK><MN> are listed in@"
	db "national order.@"

.Movedex:
	db "View the moves@"
	db "you have seen.@"

.UnownMode:
	db "Unown are listed@"
	db "in catching order.@"

DexOptionChangingModes:
	db "Changing modes.@"
	db "Please wait.@"

DexOptionSplits:
; by number of entries
	dw .Four
	dw .Five
	dw .Six

MACRO dexoption_splits
; number of entries, height of each
	dexmenu_entries \1, \2, 24, DEXOPTION_ROW
	dexmenu_split  89, 11 * TILE_WIDTH ; bottom of the options, top of the description
	dexmenu_split  97, 12 * TILE_WIDTH + 2
	dexmenu_split 111, 12 * TILE_WIDTH ; between the lines of the description
	dexmenu_split 119, 14 * TILE_WIDTH
	dexmenu_split 127, 12 * TILE_WIDTH + 3
	dexmenu_split 132, 15 * TILE_WIDTH + 4 ; bottom of the description
	dexmenu_split 144, 144 + 8
	db 24 + TILE_WIDTH - 1 ; back to the first one
ENDM

.Four:
	dexoption_splits 4, 16
.Five:
	dexoption_splits 5, 13
.Six:
	dexoption_splits 6, 10

DexColorsPage:
	db DEXENTRY_SCROLL ; hSCY
	db DEXMENUROW_TOP, DEXMENUROW_TITLE
rept 11
	db DEXMENUROW_BLANK
endr
	db DEXMENUROW_END
rept 5
	db DEXMENUROW_PAPER
endr
	dexmenu_text 1, 1, "Colours"
	dexmenu_text 2, DEXCOLOR_ROW + 0, "Red"
	dexmenu_text 2, DEXCOLOR_ROW + 1, "Blue"
	dexmenu_text 2, DEXCOLOR_ROW + 2, "Purple"
	dexmenu_text 2, DEXCOLOR_ROW + 3, "Brown"
	dexmenu_text 2, DEXCOLOR_ROW + 4, "Green"
	dexmenu_text 2, DEXCOLOR_ROW + 5, "Pink"
	dexmenu_text 2, DEXCOLOR_ROW + 6, "Yellow"
	dexmenu_text 2, DEXCOLOR_ROW + 7, "Cyan"
	dexmenu_text 2, DEXCOLOR_ROW + 8, "Grey"
	dw 0

DexColorsSplits:
	dexmenu_entries NUM_DEXCOLORS, 13, 20, DEXCOLOR_ROW
	dexmenu_split 144, 144 + DEXENTRY_SCROLL
	db 20 + TILE_WIDTH - 1

DexSearchPage:
	db DEXENTRY_SCROLL ; hSCY
	db DEXMENUROW_TOP, DEXMENUROW_TITLE
rept 5
	db DEXMENUROW_BLANK
endr
	db DEXMENUROW_VALUE, DEXMENUROW_BLANK, DEXMENUROW_VALUE
rept 8
	db DEXMENUROW_BLANK
endr
	db DEXMENUROW_END
	dexmenu_text 1, 1, "Search"
	dexmenu_text 2, 7, "Type 1:"
	dexmenu_text 2, 9, "Type 2:"
	dexmenu_text 2, 12, "Begin Search!"
	dexmenu_text 2, 14, "Cancel"
	dw 0

DexSearchSplits:
; The rows are where they belong already.
	dexmenu_split 144, 144 + DEXENTRY_SCROLL
	db 144 - 1

DexSearchMessagePage:
; The message covers the last option.
	db DEXENTRY_SCROLL ; hSCY
	db DEXMENUROW_TOP, DEXMENUROW_TITLE
rept 5
	db DEXMENUROW_BLANK
endr
	db DEXMENUROW_VALUE, DEXMENUROW_BLANK, DEXMENUROW_VALUE
rept 3
	db DEXMENUROW_BLANK
endr
	db DEXMENUROW_MIDDLE, DEXMENUROW_TEXT, DEXMENUROW_TEXT, DEXMENUROW_TEXT, DEXMENUROW_TEXT_END, DEXMENUROW_PAPER
	dexmenu_text 1, 1, "Search"
	dexmenu_text 2, 7, "Type 1:"
	dexmenu_text 2, 9, "Type 2:"
	dexmenu_text 2, 12, "Begin Search!"
	dexmenu_text 2, 15, "The specified type"
	dexmenu_text 2, 16, "was not found."
	dw 0

DexSearchMessageSplits:
	dexmenu_split 108, 14 * TILE_WIDTH + 5
	dexmenu_split 119, 14 * TILE_WIDTH ; between the lines
	dexmenu_split 124, 16 * TILE_WIDTH
	dexmenu_split 144, 144 + DEXENTRY_SCROLL
	db 108 - 1

DexMenuRows:
; tiles and attributes for each DEXMENUROW_* constant
for n, NUM_DEXMENU_ROWS
	INCBIN "gfx/pokedex/menu.tilemap", n * DEXMENU_ROW_WIDTH, DEXMENU_ROW_WIDTH
	INCBIN "gfx/pokedex/menu.attrmap", n * DEXMENU_ROW_WIDTH, DEXMENU_ROW_WIDTH
endr
	assert @ - DexMenuRows == NUM_DEXMENU_ROWS * 2 * DEXMENU_ROW_WIDTH

DexMenuFrameGFX:
	INCBIN "gfx/pokedex/menu_frame.2bpp"
	assert @ - DexMenuFrameGFX == NUM_DEXMENU_TILES tiles

; Lists of up to two entries, see DEXMENU_COPY_LIST_LENGTH
DexMenuCopyList:
	dexcopy NUM_DEXMENU_TILES, 1, wDexPageMap, vTiles3
	dexcopy 1, 0, wDexPageMap + DEXMENU_TILE_BLANK tiles, vTiles0 tile ' '
	db 0
	assert NUM_DEXMENU_TILES + $38 <= 96

DexSearchCopyList:
	dexcopy NUM_DEXMENU_SLOWPOKE_TILES, 1, wDexPageMap + NUM_DEXMENU_TILES tiles, vTiles3 tile DEXMENU_TILE_SLOWPOKE
	db 0

DexSearchTypesCopyList1:
	dexcopy 2 * 4, 1, wDexGridSearchTypeTiles, vTiles3 tile DEXSEARCH_TILE_TYPES_1
	db 0

DexSearchTypesCopyList2:
	dexcopy 2 * 4, 1, wDexGridSearchTypeTiles, vTiles3 tile DEXSEARCH_TILE_TYPES_2
	db 0

DexUnownCopyList:
	dexcopy NUM_DEXUNOWN_TILES, 1, wDexPageMap, vTiles3 tile DEXUNOWN_FIRST_TILE
	dexcopy NUM_UNOWN, 0, wDexPageMap + NUM_DEXUNOWN_TILES tiles, vTiles0 tile DEXUNOWN_TILE_LETTERS
	db 0
	assert NUM_DEXUNOWN_TILES + NUM_UNOWN <= 96

DexUnownFrameGFX:
	INCBIN "gfx/pokedex/unown_frame.2bpp"
	assert @ - DexUnownFrameGFX == NUM_DEXUNOWN_TILES tiles
