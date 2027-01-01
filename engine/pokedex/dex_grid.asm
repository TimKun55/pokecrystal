; The main screen of the Pokedex: a grid of minis below the selected Pokemon.
; The layout and frame art are from Polished Crystal.
;
; The list has DEXGRID_COLS entries to a row, and DEXGRID_ROWS rows are shown.
; Row n of the list always uses slot n % DEXGRID_SLOTS in VRAM, so scrolling by
; one row only has to draw the new one, into the slot that isn't on screen.
;
; The rows share palettes, which DexGrid_LCD replaces above each of them.
; VRAM is only written by DexGrid_Interrupt, one job at a time.
;
; Each page of the Pokedex has VRAM of its own, so the next one can be prepared
; out of sight and shown at once, without turning the screen white:
; - The grid uses vTilemap1, with BG tiles from vTiles2 (bank 0 up to $3f) and vTiles1.
; - The entry uses vTilemap0, with the font and the picture, types and footprint of
;   the grid. Its own tiles are bank 0 vTiles2 from $40 on and bank 1 vTiles1 from $ee on.
; - The Evo and Pics pages use vTilemap1, with BG tiles from vTiles0 instead of vTiles2.
;   They only replace tiles of the grid, which DexGrid_Reopen loads again.
; - The Option, Colours, Search and Unown pages use vTilemap0, with most tiles in vTiles3.
;   See dex_menu.asm.
; Search results are shown by the grid itself.

DEF DEXGRID_COLS  EQU 5
DEF DEXGRID_ROWS  EQU 3
DEF DEXGRID_SLOTS EQU 4 ; power of 2, above DEXGRID_ROWS

DEF DEXGRID_MAP_HEIGHT EQU 19

; y coordinates on screen
DEF DEXGRID_TOP_Y      EQU 64
DEF DEXGRID_ROW_HEIGHT EQU 24
DEF DEXGRID_BAR_Y      EQU 69
DEF DEXGRID_BAR_RANGE  EQU 55

; Tiles in VRAM bank 1, as drawn from the BG map
DEF DEXGRID_TILE_MINIS      EQU $00 ; 8 for each slot
DEF DEXGRID_TILE_SCROLL_END EQU $22
DEF DEXGRID_TILE_STRIPS     EQU $23 ; 19 for each slot
DEF DEXGRID_TILE_INFO_1     EQU $70
DEF DEXGRID_TILE_PIC_1      EQU $80
DEF DEXGRID_TILE_PIC_2      EQU $b1
DEF DEXGRID_TILE_INFO_2     EQU $e2

; Tiles of DexGridFrameGFX that the grid doesn't use, for the types that were searched
DEF DEXGRID_TILE_TYPE_1 EQU $1c
DEF DEXGRID_TILE_TYPE_2 EQU $2a

; Tiles in VRAM bank 0, as drawn by objects. The minis use 12 for each slot.
DEF DEXGRID_OBJ_CURSOR_TOP    EQU $30
DEF DEXGRID_OBJ_CURSOR_BOTTOM EQU $32
DEF DEXGRID_OBJ_CURSOR_EDGE   EQU $34
DEF DEXGRID_OBJ_SCROLLBAR     EQU $36
DEF DEXGRID_OBJ_BALL          EQU $38
DEF DEXGRID_OBJ_NUMERO        EQU $3a
DEF DEXGRID_OBJ_PERIOD        EQU $3c
DEF DEXGRID_OBJ_DIGITS        EQU $3e

; Jobs for DexGrid_Interrupt
	const_def 1
	const DEXGRIDJOB_ROW         ; the tiles of a row
	const DEXGRIDJOB_INFO        ; the tiles of the selected Pokemon
	const DEXGRIDJOB_COMMIT      ; the BG map and the objects
	const DEXGRIDJOB_COMMIT_PALS ; the same and the palettes
	const DEXGRIDJOB_OPEN        ; the same, and switch the screen to the grid
	const DEXGRIDJOB_COPY        ; the tiles listed at wDexCopyList
	const DEXGRIDJOB_EVO_TYPES   ; the type icons of the Evo page
	const DEXGRIDJOB_PAGE        ; wDexPageMap, and switch the screen to it

MACRO dexgrid_map
; Point hl to a tile in the copy of the BG map.
	ld hl, wDexGridTilemap + (\2) * TILEMAP_WIDTH + (\1)
ENDM

MACRO dexgrid_load_pal
; index register, palette
; Mode 2 follows HBlank, so there is time for this even at the end of it.
	ld a, BGPI_AUTOINC | (\2) * PAL_SIZE + COLOR_SIZE
	ldh [\1], a
	ld c, LOW(\1) + 1
.wait\@
	ldh a, [rSTAT]
	and STAT_MODE
	jr nz, .wait\@
	rept 3 * COLOR_SIZE
		ld a, [hli]
		ldh [c], a
	endr
ENDM

DexGrid_Open::
; Show the grid, with the list position of the other screens selected.
	call DexGrid_Prepare
	call DexGrid_Reopen

; This is still well above the first interrupt.
	ld a, DEXGRID_TOP_Y - 1
	jr DexGrid_SetLCDInterrupt

DexGrid_Prepare::
; Turn the screen white and get everything ready that DexGrid_Reopen doesn't draw.
	call ClearPalettes
	call ClearSprites
	ld a, $a7
	ldh [hWX], a
	ld a, SCREEN_HEIGHT_PX
	ldh [hWY], a
	call DelayFrame

	call DexGrid_Init
	call DexGrid_GetListPosition

	call DexEntry_LoadTiles
	ld a, 1
	ldh [rVBK], a
	ld de, DexGridScrollEndGFX
	ld hl, vTiles2 tile DEXGRID_TILE_SCROLL_END
	lb bc, BANK(DexGridScrollEndGFX), 1
	call Request2bpp
	xor a
	ldh [rVBK], a

	ld a, 4
	ldh [hSCY], a
	call DexGrid_LoadTilemap
	jmp DexGrid_DrawInfo

DexGrid_LoadTilemap::
; Reset the copy of the BG map, with the numbers of seen and caught Pokemon.
	call DexGrid_SetWRAMBank
	ld hl, DexGridTilemap
	ld de, wDexGridTilemap
	ld bc, DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH
	call CopyBytes
	call DexGrid_ResetWRAMBank

	ld hl, wPokedexSeen
	ld b, wEndPokedexSeen - wPokedexSeen
	ld de, wDexGridTilemap + 7 * TILEMAP_WIDTH + 11
	call DexGrid_PrintCount
	ld hl, wPokedexCaught
	ld b, wEndPokedexCaught - wPokedexCaught
	ld de, wDexGridTilemap + 7 * TILEMAP_WIDTH + 17
	jmp DexGrid_PrintCount

DexGrid_SetLCDInterrupt:
; Call DexGrid_LCD at line a.
	ld hl, rIE
	res B_IE_STAT, [hl]
	ldh [rLYC], a
	ld a, LOW(LCDDexGrid)
	ldh [hFunctionTargetLo], a
	ld a, HIGH(LCDDexGrid)
	ldh [hFunctionTargetHi], a
	ld a, JP_INSTRUCTION
	ldh [hFunctionInstruction], a
	ld a, STAT_LYC
	ldh [rSTAT], a
	ldh a, [rIF]
	res B_IF_STAT, a
	ldh [rIF], a
	set B_IE_STAT, [hl]
	ret

DexGrid_Init:
; There is nothing in VRAM yet. Start the jobs of DexGrid_Interrupt.
	xor a
	ld [wDexGridJob], a
	ld [wDexGridInfoSide], a
	inc a
	ld [wDexGridDirty], a
	ld a, 4
	ld [wDexPageSCY], a
	ld a, JP_INSTRUCTION
	ldh [hVBlankHookFunction], a
	ld a, LOW(DexGridInterrupt)
	ldh [hVBlankHookFunction + 1], a
	ld a, HIGH(DexGridInterrupt)
	ldh [hVBlankHookFunction + 2], a
	ret

DexGrid_Reopen::
; Show the grid at the current position, instead of the page on screen.
	xor a
	ldh [hBGMapMode], a
	call DexGrid_WaitJob
	ld a, [wDexGridDirty]
	and a
	jr z, .got_tiles
	xor a
	ld [wDexGridDirty], a
	dec a
	ld hl, wDexGridSlotRows
	assert DEXGRID_SLOTS == 4
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld hl, DexGridCopyList
	call DexGrid_CopyTiles
.got_tiles

	ld a, [wDexGridTop]
	ld b, DEXGRID_ROWS
.row_loop
	push af
	push bc
	call DexGrid_GetSlotRow
	cp [hl]
	call nz, DexGrid_DrawRow
	pop bc
	pop af
	inc a
	dec b
	jr nz, .row_loop

	call DexGrid_SetRowTiles
	call DexGrid_DrawObjects
	call DexGrid_LoadPalettes
	ld hl, wDexGridInfoPals
	ld de, wBGPals2 palette 6
	ld bc, 2 palettes
	call FarCopyColorWRAM
	ld a, LCDC_BG_MAP | LCDC_OBJ_SIZE
	ld [wDexPageLCDC], a
	ld a, 4
	ld [wDexPageSCX], a
	ld a, DEXGRID_TOP_Y - 1
	ld [wDexPageLYC], a
	ld a, DEXGRIDJOB_OPEN
	call DexGrid_StartJob
	jmp DexGrid_WaitJob

DexGrid_GetSlotRow:
; hl = where the row in the slot of row a is kept. Preserves a.
	ld c, a
	and DEXGRID_SLOTS - 1
	add LOW(wDexGridSlotRows)
	ld l, a
	adc HIGH(wDexGridSlotRows)
	sub l
	ld h, a
	ld a, c
	ret

DexGrid_CopyTiles:
; Copy the tiles in the list at hl to VRAM. They have to fit in a single VBlank.
	call DexGrid_WaitJob
	ld a, l
	ld [wDexCopyList], a
	ld a, h
	ld [wDexCopyList + 1], a
	ld a, DEXGRIDJOB_COPY
	call DexGrid_StartJob
	jmp DexGrid_WaitJob

DexGrid_RestoreMap::
; The buffers of the grid replaced the blocks of the current tileset.
	ld a, [wMapTileset]
	cpl
	ldh [hDecompressedTileset], a
	farjp DecompressMetatiles

DexGrid_ResetLCDInterrupt:
	ld hl, rIE
	res B_IE_STAT, [hl]
	ld a, RETI_INSTRUCTION
	ldh [hFunctionInstruction], a
	ld a, LOW(LCDGeneric)
	ldh [hFunctionTargetLo], a
	ld a, HIGH(LCDGeneric)
	ldh [hFunctionTargetHi], a
	ld a, STAT_MODE_0
	ldh [rSTAT], a
	set B_IE_STAT, [hl]
	ret

DexGrid_Close::
; Turn the screen white and undo the special setup of the grid.
	call DexGrid_WaitJob
	call ClearSprites
	call ClearPalettes
	call DelayFrame

	call DexGrid_ResetLCDInterrupt
	ldh a, [rLCDC]
	and ~(LCDC_BG_MAP | LCDC_BLOCKS | LCDC_OBJ_SIZE)
	ldh [rLCDC], a
	xor a
	ldh [hVBlankHookFunction], a
	ldh [hSCX], a
	ldh [hSCY], a
	ldh [hWY], a
	jmp DelayFrame

DexGrid_Update::
; Handle the D-pad.
	ldh a, [hJoyLast]
	and PAD_CTRL_PAD
	ret z
	call DexGrid_MoveCursor
	ret nc

	ld a, [wDexGridTop]
	ld b, a
	ld a, [wDexGridRow]
	cp b
	jr c, .scroll_up
	sub DEXGRID_ROWS - 1
	jr c, .no_scroll
	cp b
	jr z, .no_scroll
	jr c, .no_scroll
.scroll_up
; The new row is the one with the cursor.
	ld [wDexGridTop], a
	ld a, [wDexGridRow]
	call DexGrid_DrawRow
	call DexGrid_SetRowTiles
	call DexGrid_DrawObjects
	ld a, DEXGRIDJOB_COMMIT
	call DexGrid_StartJob
	jr .moved

.no_scroll
	call DexGrid_WaitJob
	call DexGrid_DrawObjects
	xor a
	ldh [hOAMUpdate], a

.moved
	call DexGrid_SetListPosition
	call DexGrid_DrawInfo
	ld a, DEXGRIDJOB_COMMIT_PALS
	jmp DexGrid_StartJob

DexGrid_MoveCursor:
; Move the cursor by the D-pad buttons in a. Return carry if it moved.
	ld hl, wDexGridRow
	ld b, [hl]
	inc hl
	assert wDexGridRow + 1 == wDexGridCol
	ld c, [hl]
	ld hl, wDexGridEndRow
	bit B_PAD_RIGHT, a
	jr nz, .right
	bit B_PAD_LEFT, a
	jr nz, .left
	bit B_PAD_UP, a
	jr nz, .up

; down
	ld a, b
	cp [hl]
	jr nc, .stay
	inc b
	ld a, b
	cp [hl]
	jr nz, .move
; the last row can be shorter
	ld a, [wDexGridEndCol]
	cp c
	jr nc, .move
	ld c, a
	jr .move

.up
	ld a, b
	and a
	ret z
	dec b
	jr .move

.left
	ld a, b
	or c
	ret z
	dec c
	bit 7, c
	jr z, .move
	ld c, DEXGRID_COLS - 1
	dec b
	jr .move

.right
	ld a, b
	cp [hl]
	jr nz, .not_last_row
	ld a, [wDexGridEndCol]
	cp c
	jr z, .stay
.not_last_row
	inc c
	ld a, c
	cp DEXGRID_COLS
	jr nz, .move
	ld c, 0
	inc b
.move
	ld hl, wDexGridRow
	ld a, b
	ld [hli], a
	ld [hl], c
	scf
	ret

.stay
	and a
	ret

DexGrid_UpdateListPosition:
; Follow the list position of the other screens, but only scroll if needed.
	ld a, [wDexGridTop]
	push af
	call DexGrid_GetListPosition
	pop bc
	ld a, [wDexGridRow]
	sub b
	cp DEXGRID_ROWS
	ret nc
	ld a, b
	ld [wDexGridTop], a
	ret

DexGrid_GetListPosition:
; Set the cursor and the first row from the list position of the other screens.
	ld hl, wDexListingEnd
	ld a, [hli]
	ld h, [hl]
	ld l, a
	or h
	jr z, .got_end
	dec hl
.got_end
	push hl
	call .Divide
	ld hl, wDexGridEndRow
	ld a, b
	ld [hli], a
	assert wDexGridEndRow + 1 == wDexGridEndCol
	ld [hl], c
	pop de

	ld hl, wDexListingScrollOffset
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, [wDexListingCursor]
	ld c, a
	ld b, 0
	add hl, bc
; stay on the list
	ld a, e
	sub l
	ld a, d
	sbc h
	jr nc, .got_position
	ld h, d
	ld l, e
.got_position
	call .Divide
	ld hl, wDexGridRow
	ld a, b
	ld [hli], a
	ld [hl], c

; Put the cursor in the middle row if possible.
	and a
	jr z, .got_top
	dec a
	ld b, a
	ld a, [wDexGridEndRow]
	sub DEXGRID_ROWS - 1
	jr nc, .got_last_top
	xor a
.got_last_top
	cp b
	jr c, .got_top
	ld a, b
.got_top
	ld [wDexGridTop], a
	ret

.Divide:
; b = hl / DEXGRID_COLS, c = hl % DEXGRID_COLS
	ld b, -1
	ld de, -DEXGRID_COLS
.loop
	inc b
	add hl, de
	jr c, .loop
	ld a, l
	add DEXGRID_COLS
	ld c, a
	ret

DexGrid_SetListPosition:
; Select the Pokemon at the cursor for the other screens, which use pages of 7.
	ld hl, wDexGridRow
	ld a, [hli]
	ld c, [hl]
	call DexGrid_GetPosition ; bc

; de = the last offset
	ld hl, wDexListingEnd
	ld a, [hli]
	ld d, [hl]
	sub 7
	ld e, a
	jr nc, .got_last_offset
	dec d
	bit 7, d
	jr z, .got_last_offset
	ld de, 0
.got_last_offset
	ld a, c
	sub e
	ld l, a
	ld a, b
	sbc d
	jr nc, .got_offset
	ld d, b
	ld e, c
	ld l, 0
.got_offset
	ld a, l
	ld [wDexListingCursor], a
	ld hl, wDexListingScrollOffset
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

DexGrid_GetPosition:
; bc = the list position of row a, column c
	ld l, a
	ld h, 0
	ld d, h
	ld e, l
	add hl, hl
	add hl, hl
	add hl, de
	ld b, 0
	add hl, bc
	ld b, h
	ld c, l
	ret

DexGrid_GetSelectedIndex:
; hl = the species index at the cursor, or 0 with z
	ld hl, wDexGridRow
	ld a, [hli]
	ld c, [hl]
DexGrid_GetIndex:
; hl = the species index in row a, column c, or 0 with z
	call DexGrid_GetPosition
	ld hl, wDexOrder
	add hl, bc
	add hl, bc
	ldh a, [rWBK]
	push af
	ld a, BANK(wDexOrder)
	ldh [rWBK], a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop af
	ldh [rWBK], a
	ld a, h
	or l
	ret

DexGrid_CheckFlag:
; Return nz if species index hl is set in the flags at de. Preserves hl.
	push hl
	dec hl
	push de
	ld d, h
	ld e, l
	pop hl
	ld b, CHECK_FLAG
	call FlagAction
	pop hl
	ld a, c
	and a
	ret

DexGrid_GetDigits:
; Write the number of species index hl to wDexGridDigits as a string of three digits.
	push hl
	push de
	push bc
	ld bc, wDexGridDigits
	call DexGrid_WriteNumber
	pop bc
	pop de
	pop hl
	ret

DexGrid_GetSpeciesNumber::
; Write the number of wTempSpecies to wStringBuffer1, and return it in de.
	ld a, [wTempSpecies]
	get_species_index
	ld bc, wStringBuffer1
	push bc
	call DexGrid_WriteNumber
	pop de
	ret

DexGrid_WriteNumber:
; Write the number of species index hl to bc as a string of three digits. This is its
; position in JohtoPokedexOrder in Johto mode, and the species index in other modes.
	ld a, [wLastDexMode]
	assert DEXMODE_JOHTO == 0
	and a
	jr nz, .got_number
	add hl, hl
	ld de, JohtoPokedexNumbers
	add hl, de
	ld a, BANK(JohtoPokedexNumbers)
	call GetFarWord
.got_number
	ld de, -100
	call .Digit
	ld de, -10
	call .Digit
	ld a, l
	add '0'
	ld [bc], a
	inc bc
	ld a, '@'
	ld [bc], a
	ret

.Digit:
	ld a, '0' - 1
.loop
	inc a
	add hl, de
	jr c, .loop
	ld [bc], a
	inc bc
; undo the last step
	ld a, l
	sub e
	ld l, a
	ld a, h
	sbc d
	ld h, a
	ret

DexGrid_SetWRAMBank:
	ld a, BANK(wDexGridTilemap)
	ldh [rWBK], a
	ret

DexGrid_ResetWRAMBank:
	ld a, 1
	ldh [rWBK], a
	ret

DexGrid_PrintCount:
; Print the number of set bits in the b bytes at hl to de in the BG map copy.
	push de
	call CountSetBits
	hlcoord 1, 0
	ld a, ' ' ; PrintNum skips these
	ld [hld], a
	ld [hl], a
	push hl
	call PrintSetBitCount
	pop hl
	pop de
	call DexGrid_SetWRAMBank
	ld bc, 3
	call CopyBytes
	jr DexGrid_ResetWRAMBank

DexGrid_StartJob:
; Leave job a to the next VBlank.
	push af
	call DexGrid_WaitJob
	pop af
	ld [wDexGridJob], a
	ret

DexGrid_WaitJob:
	ld a, [wDexGridJob]
	and a
	ret z
	call DelayFrame
	jr DexGrid_WaitJob

DexGrid_DrawRow:
; Draw row a of the list, and put its tiles in VRAM.
	ld [wDexGridDrawRow], a
	call DexGrid_GetSlotRow
	ld [hl], a
	call DexGrid_WaitJob
	call DexGrid_SetWRAMBank
	ld hl, wDexGridStripTiles
	ld bc, wDexGridPicTiles - wDexGridStripTiles
	xor a
	call ByteFill
	call DexGrid_ResetWRAMBank

	xor a
.loop
	ld [wDexGridDrawCol], a
	call .DrawCell
	ld a, [wDexGridDrawCol]
	inc a
	cp DEXGRID_COLS
	jr nz, .loop

; PlaceVWFString only keeps black pixels, so the lines come last.
	call DexGrid_SetWRAMBank
	ld hl, wDexGridStripTiles
	ld de, DexGridStripGFX
	ld bc, 19 tiles
.line_loop
	ld a, [de]
	inc de
	or [hl]
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, .line_loop
	call DexGrid_ResetWRAMBank

	ld a, [wDexGridDrawRow]
	and DEXGRID_SLOTS - 1
	ld [wDexGridJobSlot], a
	ld a, DEXGRIDJOB_ROW
	jr DexGrid_StartJob

.DrawCell:
; Leave it empty past the end of the list.
	ld a, [wDexGridDrawCol]
	ld c, a
	ld a, [wDexGridDrawRow]
	ld b, a
	ld a, [wDexGridEndRow]
	cp b
	ret c
	jr nz, .on_list
	ld a, [wDexGridEndCol]
	cp c
	ret c
.on_list
	ld a, b
	call DexGrid_GetIndex
	ret z
	call DexGrid_GetDigits
	push hl
	ld a, [wDexGridDrawCol]
	ld c, a
	ld b, 0
	ld hl, .NumberOffsets
	add hl, bc
	ld c, [hl]
	call DexGrid_SetWRAMBank
	ld hl, wDexGridStripTiles
	ld de, wDexGridDigits
	call PlaceVWFString
	call DexGrid_ResetWRAMBank
	pop hl

	ld de, wPokedexSeen
	call DexGrid_CheckFlag
	ret z
	ld de, wPokedexCaught
	call DexGrid_CheckFlag
	ld [wDexGridDrawCaught], a
	call nz, .DrawBall
	push hl
	call .DrawMini
	pop hl
	jmp .SetPalette

.NumberOffsets:
; pixels from the left of the row
for n, DEXGRID_COLS
	db 14 + n * 30
endr

.DrawBall:
	push hl
	ld a, [wDexGridDrawCol]
	add a
	swap a ; * 2 tiles
	ld c, a
	ld b, 0
	ld hl, DexGridBallGFX
	add hl, bc
	push hl
	ld a, [wDexGridDrawCol]
	ld c, a
	ld hl, .BallTiles
	add hl, bc
	ld l, [hl]
	ld h, 0
rept 4
	add hl, hl
endr
	ld bc, wDexGridStripTiles
	add hl, bc
	pop de
	call DexGrid_SetWRAMBank
	ld b, 2 tiles
.ball_loop
	ld a, [de]
	inc de
	or [hl]
	ld [hli], a
	dec b
	jr nz, .ball_loop
	call DexGrid_ResetWRAMBank
	pop hl
	ret

.BallTiles:
; the balls are 4 pixels from the left of their cell, at 30 * n
for n, DEXGRID_COLS
	db (4 + n * 30) / TILE_WIDTH
endr

.DrawMini:
	ld de, MiniIconPointers
	ld a, l
	cp LOW(UNOWN)
	jr nz, .not_unown
	ld a, h
	cp HIGH(UNOWN)
	jr nz, .not_unown
	ld a, [wFirstUnownSeen]
	and a
	jr nz, .got_letter
	inc a
.got_letter
	ld l, a
	ld h, 0
	ld de, MiniUnownPointers
.not_unown
	assert BANK(MiniIconPointers) == BANK(MiniUnownPointers)
	ld b, h
	ld c, l
	add hl, hl
	add hl, bc
	add hl, de
	push hl
	ld a, BANK(MiniIconPointers)
	call GetFarByte
	pop hl
	push af
	inc hl
	ld a, BANK(MiniIconPointers)
	call GetFarWord
	push hl
	ld a, [wDexGridDrawCol]
	ld c, a
	ld b, 0
	ld hl, .MiniBuffers
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	ld e, a
	call DexGrid_SetWRAMBank
	pop hl
	pop af
	push de
	ld bc, 4 tiles
	call FarCopyBytes
	pop hl

; The objects are two tiles tall, so their tiles go down first.
	ld a, [wDexGridDrawCol]
	and a
	jr z, .got_mini
	cp DEXGRID_COLS - 1
	jr z, .got_mini
	ld de, 1 tiles
	add hl, de
	ld d, h
	ld e, l
	ld bc, 1 tiles
	add hl, bc
	ld b, 1 tiles
.swap_loop
	ld c, [hl]
	ld a, [de]
	ld [hli], a
	ld a, c
	ld [de], a
	inc de
	dec b
	jr nz, .swap_loop
.got_mini
	jmp DexGrid_ResetWRAMBank

.MiniBuffers:
	dw wDexGridBGMiniTiles
	dw wDexGridObjMiniTiles
	dw wDexGridObjMiniTiles + 4 tiles
	dw wDexGridObjMiniTiles + 8 tiles
	dw wDexGridBGMiniTiles + 4 tiles

.SetPalette:
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, PokemonPalettes
	add hl, de
	push hl
	ld a, [wDexGridDrawRow]
	and DEXGRID_SLOTS - 1
	call DexGrid_GetSlotPals
	ld a, [wDexGridDrawCol]
	add a
	ld c, a
	add a
	add c ; * 6
	ld c, a
	ld b, 0
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	call .CopyColor
	call .CopyColor
	ld bc, 0
	jr .StoreColor

.CopyColor:
	push hl
	ld a, BANK(PokemonPalettes)
	call GetFarWord
	ld b, h
	ld c, l
	pop hl
	inc hl
	inc hl
.StoreColor:
; Those that haven't been caught are pale.
	ld a, [wDexGridDrawCaught]
	and a
	jr nz, .got_color
	push hl
	push de
	farcall ApplyWhiteTransparency
	pop de
	pop hl
.got_color
	ld a, c
	ld [de], a
	inc de
	ld a, b
	ld [de], a
	inc de
	ret

DexGrid_GetFootprint:
; Write the footprint of species index hl to de.
rept 5
	add hl, hl
endr
	ld bc, Footprints - 4 * TILE_1BPP_SIZE
	add hl, bc
	ld b, 4 * TILE_1BPP_SIZE
.loop
	ld a, BANK(Footprints)
	call GetFarByte
	inc hl
	cpl ; they are white on black
	ld [de], a
	inc de
	ld [de], a
	inc de
	dec b
	jr nz, .loop
	ret

DexGrid_GetSlotPals:
; hl = the palettes of slot a. Preserves bc.
	add a
	add LOW(.Pointers)
	ld l, a
	adc HIGH(.Pointers)
	sub l
	ld h, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

.Pointers:
for n, DEXGRID_SLOTS
	dw wDexGridPals + n * DEXGRID_COLS * 3 * COLOR_SIZE
endr

DexGrid_SetRowTiles:
; Point the BG map copy to the slots of the rows on screen.
	call DexGrid_WaitJob
	call DexGrid_SetWRAMBank
	dexgrid_map 0, 9
	ld a, [wDexGridTop]
	ld b, DEXGRID_ROWS
.loop
	push af
	push bc
	push hl
	and DEXGRID_SLOTS - 1
	ld b, a
	ld c, a
	swap a ; * 16
	add b
	add b
	add b ; * 19
	add DEXGRID_TILE_STRIPS
	ld b, 19
.strip_loop
	ld [hli], a
	inc a
	dec b
	jr nz, .strip_loop
	pop hl
	push hl
	ld a, c
	add a
	add a
	add a
	assert DEXGRID_TILE_MINIS == 0
	ld bc, TILEMAP_WIDTH + 1
	call .Mini
	ld bc, TILEMAP_WIDTH + 16 - (2 * TILEMAP_WIDTH + 1)
	call .Mini
	pop hl
	ld bc, 3 * TILEMAP_WIDTH
	add hl, bc
	pop bc
	pop af
	inc a
	dec b
	jr nz, .loop
	jmp DexGrid_ResetWRAMBank

.Mini:
; Place four tiles from a on at hl + bc. Leaves hl at the start of the second row.
	add hl, bc
	ld [hli], a
	inc a
	ld [hld], a
	inc a
	ld bc, TILEMAP_WIDTH
	add hl, bc
	ld [hli], a
	inc a
	ld [hld], a
	inc a
	ret

DexGrid_DrawObjects:
; Draw all objects. They are shown with the next commit, or once hOAMUpdate is 0.
	call DexGrid_WaitJob
	ld a, TRUE
	ldh [hOAMUpdate], a

; b, c = OAM y, x of the cursor
	ld a, [wDexGridTop]
	ld b, a
	ld a, [wDexGridRow]
	sub b
	add a
	add a
	add a
	ld b, a
	add a
	add b ; * DEXGRID_ROW_HEIGHT
	add DEXGRID_TOP_Y + OAM_Y_OFS
	ld b, a
	ld a, [wDexGridCol]
	add a
	ld c, a
	swap a
	sub c ; * 30
	add 1 + OAM_X_OFS
	ld c, a

	ld hl, wShadowOAM
	ld de, .CursorObjects
	ld a, 8
.cursor_loop
	push af
	ld a, [de]
	inc de
	add b
	ld [hli], a
	ld a, [de]
	inc de
	add c
	ld [hli], a
	ld a, [de]
	inc de
	ld [hli], a
	ld a, [de]
	inc de
	ld [hli], a
	pop af
	dec a
	jr nz, .cursor_loop

; scroll bar
	push hl
	call .GetBarY
	pop hl
	ld [hli], a
	ld a, 152 + OAM_X_OFS
	ld [hli], a
	ld a, DEXGRID_OBJ_SCROLLBAR
	ld [hli], a
	ld a, 1
	ld [hli], a

; number and ball
	push hl
	call DexGrid_GetSelectedIndex
	call DexGrid_GetDigits
	ld a, h
	or l
	jr z, .no_ball
	ld de, wPokedexCaught
	call DexGrid_CheckFlag
	jr z, .no_ball
	ld b, OAM_Y_OFS
	jr .got_ball
.no_ball
	ld b, 0 ; off screen
.got_ball
	pop hl
	ld c, 69 + OAM_X_OFS
	ld a, DEXGRID_OBJ_BALL
	call .HeaderObject
	ld b, OAM_Y_OFS
	ld c, 77 + OAM_X_OFS
	ld a, DEXGRID_OBJ_NUMERO
	call .HeaderObject
	ld c, 85 + OAM_X_OFS
	ld a, DEXGRID_OBJ_PERIOD
	call .HeaderObject
	ld c, 93 + OAM_X_OFS
	ld de, wDexGridDigits
.digit_loop
	ld a, [de]
	inc de
	cp '@'
	jr z, .got_digits
	sub '0'
	add a
	add DEXGRID_OBJ_DIGITS
	call .HeaderObject
	ld a, c
	add 8
	ld c, a
	jr .digit_loop
.got_digits

; minis
	ld a, [wDexGridTop]
	ld b, DEXGRID_TOP_Y + 8 + OAM_Y_OFS
.mini_row
	push af
	and DEXGRID_SLOTS - 1
	add a
	add a
	ld c, a
	add a
	add c
	ld e, a ; * 12
	ld c, 38 + OAM_X_OFS
	ld d, 5
.mini
	call .MiniObject
	call .MiniObject
	ld a, c
	add 30 - 16
	ld c, a
	inc d
	bit 3, d
	jr z, .mini
	ld a, b
	add DEXGRID_ROW_HEIGHT
	ld b, a
	pop af
	inc a
	ld c, a
	ld a, b
	cp DEXGRID_TOP_Y + 8 + OAM_Y_OFS + DEXGRID_ROWS * DEXGRID_ROW_HEIGHT
	ld a, c
	jr nz, .mini_row
	ret

.MiniObject:
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	add 8
	ld c, a
	ld a, e
	ld [hli], a
	inc e
	inc e
	ld a, d
	ld [hli], a
	ret

.HeaderObject:
	push af
	ld a, b
	ld [hli], a
	ld a, c
	ld [hli], a
	pop af
	ld [hli], a
	ld a, 2
	ld [hli], a
	ret

.CursorObjects:
; y, x, tile, attributes
	db   0,  0, DEXGRID_OBJ_CURSOR_TOP,    0
	db   0, 23, DEXGRID_OBJ_CURSOR_TOP,    OAM_XFLIP
	db  16,  0, DEXGRID_OBJ_CURSOR_BOTTOM, 0
	db  16, 23, DEXGRID_OBJ_CURSOR_BOTTOM, OAM_XFLIP
	db -14,  8, DEXGRID_OBJ_CURSOR_EDGE,   0
	db -14, 15, DEXGRID_OBJ_CURSOR_EDGE,   0
	db  24,  8, DEXGRID_OBJ_CURSOR_EDGE,   OAM_YFLIP
	db  24, 15, DEXGRID_OBJ_CURSOR_EDGE,   OAM_YFLIP

.GetBarY:
; hl = first row * DEXGRID_BAR_RANGE
	ld a, [wDexGridEndRow]
	sub DEXGRID_ROWS - 1
	jr c, .top
	jr z, .top
	ld e, a
	ld a, [wDexGridTop]
	ld c, a
	ld b, 0
	ld hl, 0
	ld a, DEXGRID_BAR_RANGE
.multiply
	add hl, bc
	dec a
	jr nz, .multiply
; divide by the last possible first row
	xor a
	sub e
	ld e, a
	ld d, -1
	ld a, DEXGRID_BAR_Y + OAM_Y_OFS - 1
.divide
	inc a
	add hl, de
	jr c, .divide
	ret

.top
	ld a, DEXGRID_BAR_Y + OAM_Y_OFS
	ret

DexGrid_DrawInfo:
; Draw the picture, name, types and footprint of the selected Pokemon.
; The tiles go to VRAM out of sight, for the next commit to show them.
	call DexGrid_WaitJob
	call DexGrid_SetWRAMBank
	ld hl, wDexGridPicTiles
	ld bc, (7 * 7 + 8 + 4) tiles
	xor a
	call ByteFill
	dexgrid_map 9, 2
	ld bc, MON_NAME_LENGTH - 1
	ld a, ' '
	call ByteFill
	call DexGrid_ResetWRAMBank

	call DexGrid_GetSelectedIndex
	jr z, .unseen
	ld de, wPokedexSeen
	call DexGrid_CheckFlag
	jr nz, .seen
.unseen
	call .DrawUnseen
	jr .got_info
.seen
	call .DrawSeen
.got_info
; Set the colours that are always the same, since the entry replaces them.
	ld bc, $7fff
	ld hl, wBGPals2 palette 6
	call DexGrid_SetColor
	ld hl, wBGPals2 palette 7
	call DexGrid_SetColor
	ld hl, wBGPals2 palette 7 + 3 * COLOR_SIZE
	call DexGrid_SetColor
	ld hl, wBGPals2 palette 6
	ld de, wDexGridInfoPals
	ld bc, 2 palettes
	ld a, BANK(wBGPals2)
	ldh [rWBK], a
	call CopyBytes
	call DexGrid_ResetWRAMBank

	ld a, DEXGRIDJOB_INFO
	call DexGrid_StartJob
	call DexGrid_WaitJob
	ld hl, wDexGridInfoSide
	ld a, [hl]
	xor 1
	ld [hl], a
	; the side that was just drawn is the other one
	ld b, DEXGRID_TILE_PIC_2
	ld c, DEXGRID_TILE_INFO_2
	jr z, .got_side
	ld b, DEXGRID_TILE_PIC_1
	ld c, DEXGRID_TILE_INFO_1
.got_side

	call DexGrid_SetWRAMBank
	push bc
	ld a, b
	dexgrid_map 1, 1
	ld c, 7
.pic_column
	push hl
	ld de, TILEMAP_WIDTH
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
	dexgrid_map 9, 4
	ld b, 8
.type
	ld [hli], a
	inc a
	dec b
	jr nz, .type
	dexgrid_map 18, 3
	ld [hli], a
	inc a
	ld [hl], a
	inc a
	dexgrid_map 18, 4
	ld [hli], a
	inc a
	ld [hl], a
	jmp DexGrid_ResetWRAMBank

.DrawUnseen:
	ld a, BANK(sScratch)
	call OpenSRAM
	farcall LoadQuestionMarkPic
	ld hl, sScratch
	call .CopyPic
	call DexGrid_SetWRAMBank
	dexgrid_map 9, 2
	ld a, '-'
	ld bc, 5
	call ByteFill
	call DexGrid_ResetWRAMBank
	ld hl, DexGridQuestionMarkPalette
	ld de, wBGPals2 palette 6
	ld bc, 1 palettes
	jmp FarCopyColorWRAM

.CopyPic:
	call DexGrid_SetWRAMBank
	ld de, wDexGridPicTiles
	ld bc, 7 * 7 tiles
	call CopyBytes
	call DexGrid_ResetWRAMBank
	jmp CloseSRAM

.DrawSeen:
	push hl
	ld de, wDexGridFootprintTiles
	call DexGrid_SetWRAMBank
	call DexGrid_GetFootprint
	call DexGrid_ResetWRAMBank

; palette
	pop hl
	push hl
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, PokemonPalettes
	add hl, de
	push hl
	ld a, BANK(PokemonPalettes)
	call GetFarWord
	ld b, h
	ld c, l
	ld hl, wBGPals2 palette 6 + 1 * COLOR_SIZE
	call DexGrid_SetColor
	pop hl
	inc hl
	inc hl
	ld a, BANK(PokemonPalettes)
	call GetFarWord
	ld b, h
	ld c, l
	ld hl, wBGPals2 palette 6 + 2 * COLOR_SIZE
	call DexGrid_SetColor
	ld bc, 0
	ld hl, wBGPals2 palette 6 + 3 * COLOR_SIZE
	call DexGrid_SetColor

; picture
	pop hl
	get_species_id
	ld [wTempSpecies], a
	ldh [hCurPartySpecies], a
	ldh [hCurSpecies], a
	ld a, [wFirstUnownSeen]
	ld [wUnownLetter], a
	farcall PrepareFrontpic
	ld hl, sPaddedEnemyFrontpic
	call .CopyPic

; name
	assert wTempSpecies == wNamedObjectIndex
	call GetPokemonName
	ld de, wStringBuffer1
	dexgrid_map 9, 2
.name_loop
	call DexGrid_ResetWRAMBank
	ld a, [de]
	inc de
	cp '@'
	jr z, .got_name
	ld b, a
	call DexGrid_SetWRAMBank
	ld a, b
	ld [hli], a
	jr .name_loop
.got_name

; types
	assert !SWAP_DARK_GHOST_TYPES
	assert BANK(TypeLightIconGFX) == BANK(TypeDarkIconGFX)
	ld a, [wBaseType1]
	ld hl, TypeLightIconGFX
	ld de, wDexGridTypeTiles
	ld bc, wBGPals2 palette 7 + 1 * COLOR_SIZE
	call .DrawType
	ld a, [wBaseType1]
	ld b, a
	ld a, [wBaseType2]
	cp b
	ret z
	ld hl, TypeDarkIconGFX
	ld de, wDexGridTypeTiles + 4 tiles
	ld bc, wBGPals2 palette 7 + 2 * COLOR_SIZE

.DrawType:
; Draw type a from the icons at hl to de, with its colour at bc.
	and TYPE_MASK
	push bc
	push af
	push de
	ld bc, 4 tiles
	call AddNTimes
	pop de
	call DexGrid_SetWRAMBank
	ld a, BANK(TypeLightIconGFX)
	ld bc, 4 tiles
	call FarCopyBytes
	call DexGrid_ResetWRAMBank
	pop af
	pop hl
DexGrid_SetTypeColor:
; Set the colour at hl to the one of type a.
	push hl
	ld c, a
	ld b, 0
	ld hl, TypeIconPals
	add hl, bc
	add hl, bc
	ld a, BANK(TypeIconPals)
	call GetFarWord
	ld b, h
	ld c, l
	pop hl
	; fallthrough

DexGrid_SetColor:
; Set the colour at hl in wBGPals2 or wOBPals2 to bc.
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals2)
	ldh [rWBK], a
	ld a, c
	ld [hli], a
	ld [hl], b
	pop af
	ldh [rWBK], a
	ret

DexGrid_GetDarkColor:
; bc = the darker shade of the color chosen in the options
	ld hl, DexGridDarkColors
	jr DexGrid_GetColor.got_table

DexGrid_GetColor:
; bc = the color chosen in the options
	ld hl, DexGridColors
.got_table
	ld a, [wCurPokedexColor]
	cp NUM_DEXCOLORS
	jr c, .valid_color
	xor a
.valid_color
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld b, [hl]
	ld c, a
	ret

DexGrid_LoadPalettes:
; Load the fixed palettes. Palettes 6 and 7 belong to the selected Pokemon.
	ld hl, DexGridBGPalettes
	ld de, wBGPals2
	ld bc, 6 palettes
	call FarCopyColorWRAM
	ld hl, wDexGridTypeColors
	ld de, wBGPals2 palette 5 + 1 * COLOR_SIZE
	ld bc, 3 * COLOR_SIZE
	call FarCopyColorWRAM
	ld hl, DexGridOBPalettes
	ld de, wOBPals2
	ld bc, 8 palettes
	call FarCopyColorWRAM

	call DexGrid_GetColor
	ld hl, wBGPals2 palette 0 + 2 * COLOR_SIZE
	call DexGrid_SetColor
	ld hl, wOBPals2 palette 0 + 2 * COLOR_SIZE
	call DexGrid_SetColor
	call DexGrid_GetDarkColor
	ld hl, wBGPals2 palette 1 + 3 * COLOR_SIZE
	call DexGrid_SetColor
	ld hl, wOBPals2 palette 1 + 2 * COLOR_SIZE
	jr DexGrid_SetColor

DexGrid_Interrupt::
; Carry tells the interrupts apart. The line can't, as VBlank can be handled so late
; that the next frame has begun.
	ldh a, [rLY]
	jr nc, .vblank
	cp LY_VBLANK
	ret nc
	jmp DexGrid_LCD

.vblank
; do the current job if there is enough time left
	sub LY_VBLANK
	cp 2
	ret nc
	ld a, [wDexGridJob]
	and a
	ret z
	ldh a, [rWBK]
	push af
	ldh a, [rVBK]
	push af
	call DexGrid_SetWRAMBank
	call .DoJob
	xor a
	ld [wDexGridJob], a
	pop af
	ldh [rVBK], a
	pop af
	ldh [rWBK], a
	ret

.DoJob:
	ld a, 1
	ldh [rVBK], a
	ld a, [wDexGridJob]
	dec a
	jmp z, .Row
	dec a
	jmp z, .Info
	sub DEXGRIDJOB_COPY - DEXGRIDJOB_INFO
	jmp z, .CopyList
	jr nc, .other_page
	assert DEXGRIDJOB_OPEN + 1 == DEXGRIDJOB_COPY
	inc a
	jr z, .Open

; commit
	inc a
	jr nz, .no_pals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
.no_pals
	xor a
	ldh [rVBK], a
	ldh [hOAMUpdate], a
.CopyMap:
	ld a, [wDexGridTop]
	ld [wDexGridLiveTop], a
	ld de, wDexGridTilemap
	ld hl, vTilemap1
	ld b, DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH / TILE_SIZE
	jmp .Copy

.Open:
	ld de, DexGridAttrmap
	ld hl, vTilemap1
	ld b, DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH / TILE_SIZE
	call .Copy
	xor a
	ldh [rVBK], a
	call .CopyMap
.SwitchScreen:
	ldh a, [rLCDC]
	and ~(LCDC_BG_MAP | LCDC_BLOCKS | LCDC_OBJ_SIZE)
	ld hl, wDexPageLCDC
	or [hl]
	ldh [rLCDC], a
	ld a, [wDexPageSCX]
	ldh [hSCX], a
	ld a, [wDexPageSCY]
	ldh [hSCY], a
	ld a, [wDexPageSplits]
	ld [wDexSplitPos], a
	ld a, [wDexPageLYC]
	ldh [rLYC], a
	ldh a, [rIF]
	res B_IF_STAT, a ; in case the last page's interrupt is late
	ldh [rIF], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	xor a
	ldh [hOAMUpdate], a
	ret

.other_page
	dec a
	jr z, .EvoTypes
; show wDexPageMap
	ld a, [wDexPageLCDC]
	bit B_LCDC_BG_MAP, a
	ld hl, vTilemap0
	jr z, .got_page_map
	ld hl, vTilemap1
.got_page_map
	push hl
	xor a
	ldh [rVBK], a
	ld de, wDexPageMap
	ld b, DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH / TILE_SIZE
	call .Copy
	pop hl
	ld a, 1
	ldh [rVBK], a
	ld b, DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH / TILE_SIZE
	call .Copy
	jr .SwitchScreen

.EvoTypes:
	ld a, [wDexEvoTypeTile]
	assert !((DEXEVO_TILE_TYPES_1 | DEXEVO_TILE_TYPES_2) & $f)
	swap a
	add HIGH(vTiles3)
	ld h, a
	ld l, LOW(vTiles3)
	ld de, wDexEvoTypeTiles
	ld b, 4 * 8
	jmp .Copy

.CopyList:
	ld hl, wDexCopyList
	ld a, [hli]
	ld h, [hl]
	ld l, a
.copy_loop
	ld a, [hli] ; number of tiles
	and a
	ret z
	ld b, a
	ld a, [hli]
	ldh [rVBK], a
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld a, [hli]
	push hl
	ld h, [hl]
	ld l, a
	call .Copy
	pop hl
	inc hl
	jr .copy_loop

.Row:
	ld a, [wDexGridJobSlot]
	add a
	ld c, a
	add a
	add c
	ld c, a
	ld b, 0
	ld hl, .SlotTiles
	add hl, bc
	ld de, wDexGridStripTiles
	ld b, 19
	call .CopyToPointer
	ld de, wDexGridBGMiniTiles
	ld b, 8
	call .CopyToPointer
	xor a
	ldh [rVBK], a
	ld b, 12
	assert wDexGridBGMiniTiles + 8 tiles == wDexGridObjMiniTiles
.CopyToPointer:
	ld a, [hli]
	push hl
	ld h, [hl]
	ld l, a
	call .Copy
	pop hl
	inc hl
	ret

.SlotTiles:
for n, DEXGRID_SLOTS
	dw vTiles5 tile (DEXGRID_TILE_STRIPS + n * 19)
	dw vTiles5 tile (DEXGRID_TILE_MINIS + n * 8)
	dw vTiles0 tile (n * 12)
endr

.Info:
	ld de, wDexGridPicTiles
	ld a, [wDexGridInfoSide]
	and a
	ld hl, vTiles4 tile (DEXGRID_TILE_PIC_1 - $80)
	jr z, .got_pic
	ld hl, vTiles4 tile (DEXGRID_TILE_PIC_2 - $80)
.got_pic
	push af
	ld b, 7 * 7
	call .Copy
	pop af
	ld hl, vTiles5 tile DEXGRID_TILE_INFO_1
	jr z, .got_info
	ld hl, vTiles4 tile (DEXGRID_TILE_INFO_2 - $80)
.got_info
	ld b, 8 + 4
	assert wDexGridPicTiles + 7 * 7 tiles == wDexGridTypeTiles
	assert wDexGridTypeTiles + 8 tiles == wDexGridFootprintTiles

.Copy:
; Copy b tiles from de to hl. Leaves de after them.
	ld a, d
	ldh [rVDMA_SRC_HIGH], a
	ld a, e
	ldh [rVDMA_SRC_LOW], a
	ld a, h
	ldh [rVDMA_DEST_HIGH], a
	ld a, l
	ldh [rVDMA_DEST_LOW], a
	ld a, b
	dec a
	ldh [rVDMA_LEN], a
	ld a, b
	swap a
	ld b, a
	and $f0
	add e
	ld e, a
	ld a, b
	adc d
	ld d, a
	ld a, b
	and $f0
	ld b, a
	ld a, d
	sub b
	ld d, a
	ret

DexMenu_LCD:
; Set the vertical scroll for the lines below this one, on the pages of dex_menu.asm.
	push hl
	push bc
	ld a, [wDexSplitPos]
	ld l, a
	ld h, HIGH(wDexSplits1)
	assert HIGH(wDexSplits1) == HIGH(wDexMenuEntries)
	ld a, [hli]
	ld b, a
.wait
	ldh a, [rSTAT]
	and STAT_MODE
	jr nz, .wait
	ld a, b
	ldh [rSCY], a
	ld a, [hli]
	ld b, a
	ldh a, [rLYC]
	cp b
	ld a, b
	ldh [rLYC], a
	ld a, l
	jr c, .got_next
	ld a, [wDexPageSplits]
.got_next
	ld [wDexSplitPos], a
	pop bc
	pop hl
	ret

DexGrid_LCD:
	ldh a, [rLCDC]
	and LCDC_BG_MAP | LCDC_BLOCKS
	cp LCDC_BLOCKS
	jr z, DexMenu_LCD
	ldh a, [rLYC]
	cp DEXENTRY_BOTTOM_Y - 1
	jmp nc, DexEntry_LCD
; Load the palettes of a row of minis from the HBlank before it on.
; The minis of the row above it have just been drawn.
	push hl
	push bc
	ldh a, [rLYC]
	cp DEXGRID_TOP_Y - 1 + DEXGRID_ROW_HEIGHT
	ld bc, 1 << 8 | (DEXGRID_TOP_Y - 1 + 2 * DEXGRID_ROW_HEIGHT)
	jr z, .got_row
	ld bc, 2 << 8 | (DEXGRID_TOP_Y - 1)
	jr nc, .got_row

; The part above the grid is scrolled by 4 pixels.
.wait_scroll
	ldh a, [rSTAT]
	and STAT_MODE
	jr nz, .wait_scroll
	ldh [rSCX], a
	ld a, 8
	ldh [rSCY], a
	ld bc, 0 << 8 | (DEXGRID_TOP_Y - 1 + DEXGRID_ROW_HEIGHT)

.got_row
	ld a, c
	ldh [rLYC], a
	ld a, [wDexGridLiveTop]
	add b
	and DEXGRID_SLOTS - 1
	call DexGrid_GetSlotPals

	dexgrid_load_pal rBGPI, 2
	dexgrid_load_pal rOBPI, 5
	dexgrid_load_pal rOBPI, 6
	dexgrid_load_pal rOBPI, 7
	dexgrid_load_pal rBGPI, 3
	pop bc
	pop hl
	ret

DexGridBGPalettes:
; 0: frame. The third colour depends on wCurPokedexColor.
	RGB 31, 31, 31, 23, 23, 23, 26, 10, 06, 00, 00, 00
; 1: scroll bar. The fourth colour depends on wCurPokedexColor.
	RGB 31, 31, 31, 23, 23, 23, 00, 00, 00, 11, 14, 31
; 2, 3: minis
	RGB 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31
	RGB 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31
; 4: numbers and balls
	RGB 31, 31, 31, 23, 23, 23, 26, 10, 06, 00, 00, 00
; 5: number of seen Pokemon, or the types that were searched in wDexGridTypeColors
	RGB 31, 31, 31, 31, 31, 31, 31, 31, 31, 00, 00, 00

DexGridOBPalettes:
; 0: cursor. The third colour depends on wCurPokedexColor.
	RGB 31, 31, 31, 31, 31, 31, 26, 10, 06, 00, 00, 00
; 1: scroll bar. The third colour depends on wCurPokedexColor.
	RGB 31, 31, 31, 31, 31, 31, 11, 14, 31, 00, 00, 00
; 2: number and ball
	RGB 31, 31, 31, 31, 31, 31, 26, 10, 06, 00, 00, 00
; 3, 4: unused, 5 to 7: minis
rept 5
	RGB 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31
endr

DexGridColors:
; entries correspond to DEXCOLOR_* constants
	table_width COLOR_SIZE
	RGB 26, 10, 06 ; DEXCOLOR_RED, as in Polished Crystal
	RGB 08, 14, 28 ; DEXCOLOR_BLUE
	RGB 19, 09, 27 ; DEXCOLOR_PURPLE
	RGB 19, 12, 06 ; DEXCOLOR_BROWN
	RGB 07, 20, 08 ; DEXCOLOR_GREEN
	RGB 30, 13, 22 ; DEXCOLOR_PINK
	RGB 27, 21, 02 ; DEXCOLOR_YELLOW
	RGB 04, 21, 25 ; DEXCOLOR_CYAN
	RGB 15, 15, 15 ; DEXCOLOR_GRAY
	assert_table_length NUM_DEXCOLORS

DexGridDarkColors:
; for the scroll bar and the menu of the entry
	table_width COLOR_SIZE
	RGB 20, 04, 04 ; DEXCOLOR_RED, less orange than the normal one to not look brown
	RGB 04, 08, 15 ; DEXCOLOR_BLUE
	RGB 10, 05, 15 ; DEXCOLOR_PURPLE
	RGB 10, 07, 03 ; DEXCOLOR_BROWN
	RGB 04, 11, 04 ; DEXCOLOR_GREEN
	RGB 16, 07, 12 ; DEXCOLOR_PINK
	RGB 15, 12, 01 ; DEXCOLOR_YELLOW
	RGB 02, 12, 14 ; DEXCOLOR_CYAN
	RGB 08, 08, 08 ; DEXCOLOR_GRAY
	assert_table_length NUM_DEXCOLORS

DexGridQuestionMarkPalette:
	RGB 31, 31, 31, 23, 23, 23, 16, 16, 16, 00, 00, 00

DexGridStripGFX:
	INCBIN "gfx/pokedex/grid_strip.2bpp"
DexGridBallGFX:
	INCBIN "gfx/pokedex/grid_balls.2bpp"

; Aligned for GDMA.
	align 4
DexGridFrameGFX:
	INCBIN "gfx/pokedex/grid0.2bpp"
DexGridScrollEndGFX:
	INCBIN "gfx/pokedex/grid_scroll_end.2bpp"
DexGridObjectGFX:
	INCBIN "gfx/pokedex/grid_sprites.2bpp"
DexGridTilemap:
	INCBIN "gfx/pokedex/grid.tilemap"
	assert @ - DexGridTilemap == DEXGRID_MAP_HEIGHT * TILEMAP_WIDTH
DexGridAttrmap:
	INCBIN "gfx/pokedex/grid.attrmap"
	assert !(LOW(DexGridAttrmap) & $f)

MACRO dexcopy
; number of tiles, VRAM bank, source, destination
	db \1, \2
	dw \3, \4
	assert !(LOW(\3) & $f)
ENDM

DexGridCopyList:
	dexcopy 64, 0, DexGridFrameGFX, vTiles2
	dexcopy 34, 0, DexGridObjectGFX, vTiles0 tile DEXGRID_OBJ_CURSOR_TOP
	dexcopy 4, 0, wDexGridSearchTypeTiles, vTiles2 tile DEXGRID_TILE_TYPE_1
	dexcopy 4, 0, wDexGridSearchTypeTiles + 4 tiles, vTiles2 tile DEXGRID_TILE_TYPE_2
	db 0
