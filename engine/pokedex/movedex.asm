; The Movedex: a list of every move seen in battle, with a data page for each.
; Opened from the Pokédex option screen.

DEF MOVEDEX_LIST_HEIGHT EQU 6
DEF MOVEDEX_MAGIC EQU $4d64

; move page tiles
DEF MOVEDEX_TYPE_TILE     EQU $00 ; 4 tiles
DEF MOVEDEX_TYPE_TILE_2   EQU $04 ; 4 tiles
DEF MOVEDEX_PREV_TILE     EQU $08 ; 3 tiles
DEF MOVEDEX_NEXT_TILE     EQU $0b ; 3 tiles
DEF MOVEDEX_FRAME_TILE    EQU $0e ; 11 tiles
DEF MOVEDEX_CATEGORY_TILE EQU $19 ; 6 tiles

; list tiles
DEF MOVEDEX_TRACK_TILE    EQU $1f
DEF MOVEDEX_SELECT_TILE   EQU $20 ; 3 tiles
DEF MOVEDEX_NUMBER_TILE   EQU $23 ; 4 tiles
DEF MOVEDEX_A_TO_Z_TILE   EQU $27 ; 4 tiles
DEF MOVEDEX_STATUS_TILE   EQU $2b ; 7 tiles
DEF MOVEDEX_LABEL_TILE    EQU $32 ; 16 tiles, 2 for each status index
DEF MOVEDEX_SORT_MODE_TILE EQU $42 ; 6 tiles
DEF MOVEDEX_UP_TILE       EQU $48
DEF MOVEDEX_DOWN_TILE     EQU $49
DEF MOVEDEX_SLIDER_TILE   EQU $3f ; in vTiles0; the dex's slider also uses it

DEF MOVEDEX_TRACK_HEIGHT  EQU 11 ; tiles, between the arrows

DEF NUM_MOVEDEX_STATUSES  EQU 11

Movedex_SetSeenCurrentMove::
; Mark the move being used as seen.
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	and a
	ret z
	cp CANNOT_MOVE
	ret z
	push af
	call Movedex_InitSaveData
	pop af
	get_move_index
	ld b, SET_FLAG
	jr Movedex_SeenFlagAction

Movedex_CheckSeenMove:
; Return nz if the move with index hl has been seen.
	ld b, CHECK_FLAG
	; fallthrough

Movedex_SeenFlagAction:
	ld d, h
	ld e, l
	dec de
	ld hl, wMovedexSeen
	jmp FlagAction

Movedex_InitSaveData:
; Saves from before the Movedex may have leftover data in its place.
	ld hl, wMovedexMagic
	ld a, [hli]
	cp LOW(MOVEDEX_MAGIC)
	jr nz, .init
	ld a, [hl]
	cp HIGH(MOVEDEX_MAGIC)
	ret z
.init
	ld hl, wMovedexSeen
	ld bc, wMovedexMagic - wMovedexSeen ; includes wMovedexSortMode
	xor a
	call ByteFill
	ld a, LOW(MOVEDEX_MAGIC)
	ld [hli], a
	ld [hl], HIGH(MOVEDEX_MAGIC)
	ret

Movedex::
	call Movedex_InitSaveData
	xor a
	ld [wMovedexListingStatuses], a
	call ClearSprites
	call ClearTilemap
	call LoadStandardFont
	call LoadFontsExtra
	call Movedex_LoadGFX
	call Movedex_LoadBasePalettes
	call Movedex_InitList

.list
	call Movedex_DrawListScreen
.list_loop
	call JoyTextDelay
	ldh a, [hJoyPressed]
	bit B_PAD_B, a
	jr nz, .exit
	bit B_PAD_A, a
	jr nz, .select_move
	bit B_PAD_SELECT, a
	jr nz, .change_order
	bit B_PAD_START, a
	jr nz, .statuses
	call Movedex_ListHandleDPad
	call DelayFrame
	jr .list_loop

.change_order
	ld hl, wMovedexSortMode
	ld a, [hl]
	xor 1
	ld [hl], a
	ld de, SFX_CHANGE_DEX_MODE
	call PlaySFX
	call Movedex_InitList
	jr .list

.statuses
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	call Movedex_StatusList
if DEF(_DEBUG)
	ldh a, [hJoyPressed] ; from leaving the status list
	bit B_PAD_START, a
	jr z, .list
	call Movedex_DrawListScreen
	call ClearSprites ; the slider would cover the menu
	farcall DebugMovedexMenu
; rebuild the list without moving the cursor
	call Movedex_GetScrollOffset
	push hl
	ld a, [wMovedexCursor]
	push af
	call Movedex_InitList
	pop af
	ld [wMovedexCursor], a
	pop hl
	call Movedex_SetScrollOffset
endc
	jr .list

.select_move
	call Movedex_GetSelectedMove
	jr z, .unseen
	call Movedex_CheckSeenMove
	jr z, .unseen
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	call Movedex_DataPage
	jr .list

.unseen
	call DelayFrame
	jr .list_loop

.exit
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	xor a
	ldh [hBGMapMode], a
	call ClearSprites
	call ClearPalettes
; Let VBlank apply the white palettes before the dex turns the LCD off to
; reload its tiles, or the old colors show for a frame when it's back on.
	jmp DelayFrame

Movedex_InitList:
; Build the list for the current order in wDexOrder.
	xor a
	ld hl, wMovedexScrollOffset
	ld [hli], a
	ld [hli], a
	ld [hl], a ; wMovedexCursor
	ldh a, [rWBK]
	push af
	ld a, BANK(wDexOrder)
	ldh [rWBK], a
	ld hl, wDexOrder
	ld bc, MAX_ATTACKS * 2
	xor a
	call ByteFill
	pop af
	ldh [rWBK], a
	ld a, [wMovedexSortMode]
	and a
	jr nz, .a_to_z

; By number: every move up to the last one seen, and at least one full page.
	ld de, 0
if DEF(_DEBUG)
	ld bc, NUM_ATTACKS ; list everything, so that any move can be unlocked
else
	ld bc, MOVEDEX_LIST_HEIGHT
endc
.number_loop
	ld h, d
	ld l, e
	inc de
	call Movedex_SetListedMove
	ld h, d
	ld l, e
	push de
	push bc
	call Movedex_CheckSeenMove
	pop bc
	pop de
	jr z, .number_next
	ld a, c
	sub e
	ld a, b
	sbc d
	jr nc, .number_next
	ld b, d
	ld c, e
.number_next
	ld a, e
	cp LOW(NUM_ATTACKS)
	jr nz, .number_loop
	ld a, d
	cp HIGH(NUM_ATTACKS)
	jr nz, .number_loop
	jr .set_end

; A to Z: only the moves that have been seen.
.a_to_z
	ld de, MovedexAlphabeticalOrder
	ld bc, 0
.a_to_z_loop
	ld a, [de]
	inc de
	ld l, a
	ld a, [de]
	inc de
	ld h, a
	or l
	jr z, .set_end
	push de
	push bc
	push hl
	call Movedex_CheckSeenMove
	pop de
	pop bc
	jr z, .a_to_z_next
	ld h, b
	ld l, c
	call Movedex_SetListedMove
	inc bc
.a_to_z_next
	pop de
	jr .a_to_z_loop

.set_end
	ld hl, wMovedexListingEnd
	ld a, c
	ld [hli], a
	ld [hl], b
	ret

Movedex_SetListedMove:
; Put index de at position hl of the list. Preserves bc and de.
	add hl, hl
	push bc
	ld bc, wDexOrder
	add hl, bc
	pop bc
	ldh a, [rWBK]
	push af
	ld a, BANK(wDexOrder)
	ldh [rWBK], a
	ld a, e
	ld [hli], a
	ld [hl], d
	pop af
	ldh [rWBK], a
	ret

Movedex_GetSelectedPosition:
; Return the position of the cursor in the list in hl.
	call Movedex_GetScrollOffset
	ld a, [wMovedexCursor]
	ld e, a
	ld d, 0
	add hl, de
	ret

Movedex_GetScrollOffset:
	ld hl, wMovedexScrollOffset
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

Movedex_SetScrollOffset:
	ld a, l
	ld [wMovedexScrollOffset], a
	ld a, h
	ld [wMovedexScrollOffset + 1], a
	ret

Movedex_GetSelectedMove:
; Return the index of the selected move in hl, or 0 and z if there is none.
	call Movedex_GetSelectedPosition
	; fallthrough

Movedex_GetListedMove:
; Return the index at position hl of the list in hl, or 0 and z if there is none.
; Preserves bc.
	add hl, hl
	ld de, wDexOrder
	add hl, de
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

Movedex_ListHandleDPad:
	ldh a, [hJoyLast]
	bit B_PAD_UP, a
	jr nz, .up
	bit B_PAD_DOWN, a
	jr nz, .down
	bit B_PAD_LEFT, a
	jr nz, .left
	bit B_PAD_RIGHT, a
	ret z

; right: next page
	call .GetMaxScroll
	call Movedex_GetScrollOffset
	ld a, l
	cp c
	jr nz, .page_down
	ld a, h
	cp b
	ret z
.page_down
	ld de, MOVEDEX_LIST_HEIGHT
	add hl, de
	ld a, l
	sub c
	ld a, h
	sbc b
	jr c, .scroll
	ld h, b
	ld l, c
	jr .scroll

.left
	call Movedex_GetScrollOffset
	ld a, h
	or l
	ret z
	ld de, -MOVEDEX_LIST_HEIGHT
	add hl, de
	jr c, .scroll
	ld hl, 0
.scroll
	call Movedex_SetScrollOffset
	jr Movedex_UpdateList

.up
	ld hl, wMovedexCursor
	ld a, [hl]
	and a
	jr z, .scroll_up
	ld c, -1
	jr .move_cursor

.scroll_up
	call Movedex_GetScrollOffset
	ld a, h
	or l
	ret z
	dec hl
	jr .scroll

.down
	call Movedex_GetSelectedPosition
	inc hl
	ld a, [wMovedexListingEnd]
	ld c, a
	ld a, [wMovedexListingEnd + 1]
	ld b, a
	ld a, l
	sub c
	ld a, h
	sbc b
	ret nc
	ld a, [wMovedexCursor]
	cp MOVEDEX_LIST_HEIGHT - 1
	jr nc, .scroll_down
	ld c, 1
	; fallthrough

.move_cursor
	xor a
	ldh [hBGMapMode], a
	push bc
	ld a, ' '
	call Movedex_PlaceCursorTile
	pop bc
	ld hl, wMovedexCursor
	ld a, [hl]
	add c
	ld [hl], a
	ld a, '▶'
	call Movedex_PlaceCursorTile
	jr Movedex_ShowList

.scroll_down
	call Movedex_GetScrollOffset
	inc hl
	jr .scroll

.GetMaxScroll:
; Return the last valid scroll offset in bc.
	ld a, [wMovedexListingEnd]
	sub MOVEDEX_LIST_HEIGHT
	ld c, a
	ld a, [wMovedexListingEnd + 1]
	sbc 0
	ld b, a
	ret nc
	ld bc, 0
	ret

Movedex_UpdateList:
	xor a
	ldh [hBGMapMode], a
	call Movedex_PrintList
	; fallthrough

Movedex_ShowList:
	call DelayFrame
	call Movedex_PlaceSlider
	jmp Movedex_UpdateScreen

Movedex_PlaceCursorTile:
; Place tile a at the cursor's position.
	ld e, a
	ld a, [wMovedexCursor]
	; fallthrough

Movedex_PlaceListTile:
; Place tile e to the left of row a of a list.
	hlcoord 1, 4
	ld bc, 2 * SCREEN_WIDTH
	call AddNTimes
	ld [hl], e
	ret

Movedex_CheckCanScroll:
; Return carry if the whole list fits on the screen.
	ld a, [wMovedexListingEnd]
	sub MOVEDEX_LIST_HEIGHT + 1
	ld a, [wMovedexListingEnd + 1]
	sbc 0
	ret

Movedex_PlaceSlider:
; Show how far down the list the cursor is, if the list can scroll.
	call Movedex_CheckCanScroll
	jmp c, ClearSprites

; b = entry * (track height - 1 tile) / last entry, in pixels
	call Movedex_GetSelectedPosition
	ld b, h
	ld c, l
	ld hl, 0
	assert MAX_ATTACKS * (MOVEDEX_TRACK_HEIGHT - 1) * TILE_WIDTH < $10000
	ld a, (MOVEDEX_TRACK_HEIGHT - 1) * TILE_WIDTH
	call AddNTimes
	ld a, [wMovedexListingEnd]
	ld e, a
	ld a, [wMovedexListingEnd + 1]
	ld d, a
	dec de
	ld b, -1
.divide
	inc b
	ld a, l
	sub e
	ld l, a
	ld a, h
	sbc d
	ld h, a
	jr nc, .divide

	ld hl, wShadowOAMSprite00
	ld a, b
	add 4 * TILE_WIDTH + OAM_Y_OFS
	ld [hli], a ; y
	ld a, 18 * TILE_WIDTH + OAM_X_OFS
	ld [hli], a ; x
	ld a, MOVEDEX_SLIDER_TILE
	ld [hli], a ; tile id
	ld [hl], 0 ; attributes
	ret

Movedex_DrawListScreen:
	xor a
	ldh [hBGMapMode], a
	call Movedex_ClearAttrmap
	call Movedex_DrawFrame
	hlcoord 1, 1
	ld de, .MovedexString
	call PlaceString
	hlcoord 11, 1
	ld de, .SeenString
	call PlaceString

; This icon on the divider shows the current order.
	hlcoord 8, 2
	ld a, [wMovedexSortMode]
	and a
	ld a, MOVEDEX_SORT_MODE_TILE
	jr z, .got_icon
	ld a, MOVEDEX_SORT_MODE_TILE + 3
.got_icon
	ld c, 3
	call Movedex_PlaceTileRow

	ld hl, wMovedexSeen
	ld b, wMovedexSeenEnd - wMovedexSeen
	call CountSetBits
	hlcoord 16, 1
	call PrintSetBitCount

	hlcoord 1, 17
	ld a, MOVEDEX_STATUS_TILE
	ld c, 7
	call Movedex_PlaceTileRow
; This prompt names the order that SELECT switches to.
	hlcoord 12, 17
	ld a, MOVEDEX_SELECT_TILE
	ld c, 3
	call Movedex_PlaceTileRow
	ld a, [wMovedexSortMode]
	and a
	ld a, MOVEDEX_A_TO_Z_TILE
	jr z, .got_prompt
	ld a, MOVEDEX_NUMBER_TILE
.got_prompt
	ld c, 4
	call Movedex_PlaceTileRow
	jmp Movedex_UpdateList

.MovedexString:
	db "Movedex@"
.SeenString:
	db "Seen@"

Movedex_PrintList:
	hlcoord 1, 3
	lb bc, 13, 18
	call ClearBox

	hlcoord 2, 4
	ld c, 0
.loop
	push bc
	push hl
	call Movedex_GetScrollOffset
	ld b, 0
	add hl, bc
	call Movedex_GetListedMove
	ld d, h
	ld e, l
	pop hl
	push hl
	call nz, .PrintEntry
	pop hl
	ld bc, 2 * SCREEN_WIDTH
	add hl, bc
	pop bc
	inc c
	ld a, c
	cp MOVEDEX_LIST_HEIGHT
	jr nz, .loop

	ld a, '▶'
	call Movedex_PlaceCursorTile

; Draw the slider's track and arrows, if the list can scroll.
	call Movedex_CheckCanScroll
	ret c
	hlcoord 18, 3
	ld [hl], MOVEDEX_UP_TILE
	ld de, SCREEN_WIDTH
	add hl, de
	ld b, MOVEDEX_TRACK_HEIGHT
.track
	ld [hl], MOVEDEX_TRACK_TILE
	add hl, de
	dec b
	jr nz, .track
	ld [hl], MOVEDEX_DOWN_TILE
	ret

.PrintEntry:
; Print the number and name of move index de at hl, or the name of status condition e.
	ld a, [wMovedexListingStatuses]
	and a
	jr nz, .status
	push hl
	push de
	call Movedex_PrintNumber
	pop hl
	push hl
	call Movedex_CheckSeenMove
	pop hl
	ld de, .UnseenString
	jr z, .got_name
	get_move_id
	ld [wNamedObjectIndex], a
	call GetMoveName
.got_name
	pop hl
	ld bc, 4
	add hl, bc
	jmp PlaceString

.status
	push hl
	ld a, e
	call Movedex_GetStatusText
	pop hl
	inc hl
	jmp PlaceString

.UnseenString:
	db "-----@"

Movedex_PrintNumber:
; Print de as three digits at hl.
	ld a, d
	ld d, e
	ld e, a
	push de ; big-endian
	push hl
	ld hl, sp + 2
	ld d, h
	ld e, l
	pop hl
	lb bc, PRINTNUM_LEADINGZEROS | 2, 3
	call PrintNum
	pop de
	ret

Movedex_DataPage:
; Show the selected move. Left and right go to the previous and next seen move,
; and A turns the page of a long description.
	xor a
	ldh [hBGMapMode], a
	call Movedex_DrawFrame
	hlcoord 0, 9
	call Movedex_DrawDivider

.show_move
	call Movedex_PrintMoveData
.loop
	call JoyTextDelay
	ldh a, [hJoyPressed]
	bit B_PAD_B, a
	jr nz, .return
	bit B_PAD_A, a
	jr nz, .turn_page
	ldh a, [hJoyLast]
	bit B_PAD_LEFT, a
	jr nz, .previous
	bit B_PAD_RIGHT, a
	jr nz, .next
.wait
	call DelayFrame
	jr .loop

.previous
	ld c, -1
	jr .change_move
.next
	ld c, 1
.change_move
	call Movedex_FindSeenMove
	jr nc, .wait
	call Movedex_SelectEntry
	jr .show_move

.turn_page
	lda_coord 18, 16 ; page arrow
	cp ' '
	jr z, .wait ; only one page
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	xor a
	ldh [hBGMapMode], a
	call Movedex_PrintDescription
	call DelayFrame
	call Movedex_UpdateScreen
	jr .loop

.return
	ld de, SFX_READ_TEXT_2
	jmp PlaySFX

Movedex_LoadGFX:
; These go over dex tiles, which are reloaded on returning to the dex.
	ld de, MovedexPrevNextGFX
	ld hl, vTiles2 tile MOVEDEX_PREV_TILE
	lb bc, BANK(MovedexPrevNextGFX), 6
	call Request2bpp
	ld de, MovedexFrameGFX
	ld hl, vTiles2 tile MOVEDEX_FRAME_TILE
	lb bc, BANK(MovedexFrameGFX), 11
	call Request2bpp
	ld de, CategoryIconGFX
	ld hl, vTiles2 tile MOVEDEX_CATEGORY_TILE
	lb bc, BANK(CategoryIconGFX), 6
	call Request2bpp
	ld de, MovedexScrollBarGFX
	ld hl, vTiles2 tile MOVEDEX_TRACK_TILE
	lb bc, BANK(MovedexScrollBarGFX), 1
	call Request2bpp
	ld de, MovedexSortPromptGFX
	ld hl, vTiles2 tile MOVEDEX_SELECT_TILE
	lb bc, BANK(MovedexSortPromptGFX), 11
	call Request2bpp
	ld de, MovedexStatusPromptGFX
	ld hl, vTiles2 tile MOVEDEX_STATUS_TILE
	lb bc, BANK(MovedexStatusPromptGFX), 7
	call Request2bpp
	ld de, StatusIconBattleGFX
	ld hl, vTiles2 tile MOVEDEX_LABEL_TILE
	lb bc, BANK(StatusIconBattleGFX), 16
	call Request2bpp
	ld de, MovedexSortModeGFX
	ld hl, vTiles2 tile MOVEDEX_SORT_MODE_TILE
	lb bc, BANK(MovedexSortModeGFX), 6
	call Request2bpp
	ld de, MovedexScrollBarGFX + 2 tiles
	ld hl, vTiles2 tile MOVEDEX_UP_TILE
	lb bc, BANK(MovedexScrollBarGFX), 2
	call Request2bpp
	ld de, MovedexScrollBarGFX + 1 tiles
	ld hl, vTiles0 tile MOVEDEX_SLIDER_TILE
	lb bc, BANK(MovedexScrollBarGFX), 1
	jmp Request2bpp

Movedex_DrawFrame:
; Draw the border, with a divider below the first line.
	hlcoord 0, 0
	ld de, .TopRow
	call Movedex_PlaceFrameRow
	ld b, SCREEN_HEIGHT - 2
.loop
	ld de, .BlankRow
	call Movedex_PlaceFrameRow
	dec b
	jr nz, .loop
	ld de, .BottomRow
	call Movedex_PlaceFrameRow
	hlcoord 0, 2
	jr Movedex_DrawDivider

.TopRow:
	db MOVEDEX_FRAME_TILE + 0, MOVEDEX_FRAME_TILE + 1, MOVEDEX_FRAME_TILE + 2
.BlankRow:
	db MOVEDEX_FRAME_TILE + 3, ' ', MOVEDEX_FRAME_TILE + 4
.BottomRow:
	db MOVEDEX_FRAME_TILE + 8, MOVEDEX_FRAME_TILE + 10, MOVEDEX_FRAME_TILE + 9

MovedexDividerRow:
	db MOVEDEX_FRAME_TILE + 5, MOVEDEX_FRAME_TILE + 7, MOVEDEX_FRAME_TILE + 6

Movedex_DrawDivider:
; Draw a divider on the row at hl.
	ld de, MovedexDividerRow
	; fallthrough

Movedex_PlaceFrameRow:
; Place a row made of a left, middle and right tile from de.
	ld a, [de]
	ld [hli], a
	inc de
	ld a, [de]
	ld c, SCREEN_WIDTH - 2
.middle
	ld [hli], a
	dec c
	jr nz, .middle
	inc de
	ld a, [de]
	ld [hli], a
	ret

Movedex_FindSeenMove:
; Step through the list by c (1 or -1) until a seen move is found.
; Return its position in hl with carry, or no carry if there are no more.
	call Movedex_GetSelectedPosition
.loop
	ld a, c
	ld e, a
	add a
	sbc a
	ld d, a
	add hl, de
	ld a, [wMovedexListingEnd]
	ld e, a
	ld a, [wMovedexListingEnd + 1]
	ld d, a
	ld a, l
	sub e
	ld a, h
	sbc d
	ret nc ; also catches going below 0
	push hl
	push bc
	call Movedex_GetListedMove
	call Movedex_CheckSeenMove
	pop bc
	pop hl
	jr z, .loop
	scf
	ret

Movedex_SelectEntry:
; Select entry hl of the list, scrolling if it's not visible.
	ld d, h
	ld e, l
	call Movedex_GetScrollOffset
	ld a, e
	sub l
	ld c, a
	ld a, d
	sbc h
	jr c, .above
	jr nz, .below
	ld a, c
	cp MOVEDEX_LIST_HEIGHT
	jr c, .got_cursor
.below
	ld hl, -(MOVEDEX_LIST_HEIGHT - 1)
	add hl, de
	call Movedex_SetScrollOffset
	ld a, MOVEDEX_LIST_HEIGHT - 1
	jr .got_cursor
.above
	ld h, d
	ld l, e
	call Movedex_SetScrollOffset
	xor a
.got_cursor
	ld [wMovedexCursor], a
	ret

Movedex_PrintMoveData:
	xor a
	ldh [hBGMapMode], a
	hlcoord 1, 1
	lb bc, 1, 18
	call ClearBox
; Movedex_PlaceIcons still needs the old type icon's tiles.
	hlcoord 3, 3
	lb bc, 2, 16
	call ClearBox
	hlcoord 1, 5
	lb bc, 4, 18
	call ClearBox

	call Movedex_GetSelectedMove
	push hl
	get_move_id
	ld [wNamedObjectIndex], a
	call GetMoveName ; also sets hCurSpecies
	hlcoord 1, 1
	call PlaceString
	hlcoord 14, 1
	ld a, '№'
	ld [hli], a
	ld a, '.'
	ld [hli], a
	pop de
	call Movedex_PrintNumber

	xor a ; first page
	ld [wMovedexDescPage], a
	call Movedex_PrintDescription

	hlcoord 4, 3
	ld de, .TypeString
	call PlaceString
	hlcoord 1, 6
	ld de, .PowerPPString
	call PlaceString
	hlcoord 1, 8
	ld de, .AccuracyChanceString
	call PlaceString
	ldh a, [hCurSpecies]
	ld b, a
	hlcoord 10, 3
	predef PrintMoveType

	ldh a, [hCurSpecies]
	ld hl, Moves - MOVE_LENGTH
	ld bc, MOVE_LENGTH
	call AddMoveTimes
	ld de, wStringBuffer2
	ld a, BANK(Moves)
	call FarCopyBytes

	ld a, [wStringBuffer2 + MOVE_POWER]
	cp 1 ; used for moves with special damage
	jr nz, .got_power
	xor a
.got_power
	hlcoord 5, 6
	call .PrintValue

	hlcoord 15, 6
	ld a, [wStringBuffer2 + MOVE_PP]
	call .PrintValue

	hlcoord 15, 8
	ld a, [wStringBuffer2 + MOVE_CHANCE]
	call .PrintPercent

; Effects from EFFECT_MIRROR_MOVE on only use the accuracy value if they do
; damage, apart from EFFECT_ALWAYS_HIT.
	ld a, [wStringBuffer2 + MOVE_EFFECT]
	cp EFFECT_MIRROR_MOVE
	jr c, .use_accuracy
	sub EFFECT_ALWAYS_HIT
	jr z, .got_accuracy
	ld a, [wStringBuffer2 + MOVE_POWER]
	and a
	jr z, .got_accuracy
.use_accuracy
	ld a, [wStringBuffer2 + MOVE_ACC]
.got_accuracy
	hlcoord 5, 8
	call .PrintPercent
	call Movedex_PlacePrompts
	jmp Movedex_PlaceIcons

.PrintPercent:
; Print a / 255 as a percentage at hl, or "---" if it's 0.
	and a
	jr z, .PrintValue
	push hl
	ld hl, 0
	ld bc, 100
	call AddNTimes
	ld a, h
	inc a ; round up, as the values were rounded down
	pop hl
	call .PrintValue
	ld [hl], '<%>'
	ret

.PrintValue:
; Print a at hl, aligned to the right of 3 tiles, or "---" if it's 0.
	and a
	ld de, .NullString
	jmp z, PlaceString
	ld [wTempByteValue], a
	ld de, wTempByteValue
	lb bc, 1, 3
	jmp PrintNum

.TypeString:
	db "Type/@"
.PowerPPString:
	db "Pow:      PP :@"
.AccuracyChanceString:
	db "Acc:      Eff:@"
.NullString:
	db "---@"

Movedex_PlacePrompts:
; Show the prev and next prompts if there are moves to go to.
	hlcoord 1, 17
	ld bc, SCREEN_WIDTH - 2
	ld a, MOVEDEX_FRAME_TILE + 10
	call ByteFill
	ld c, -1
	call Movedex_FindSeenMove
	call c, Movedex_PlacePrevPrompt
	ld c, 1
	call Movedex_FindSeenMove
	ret nc
	; fallthrough

Movedex_PlaceNextPrompt:
	hlcoord 16, 17
	ld a, MOVEDEX_NEXT_TILE
	ld c, 3
	jr Movedex_PlaceTileRow

Movedex_PlacePrevPrompt:
	hlcoord 1, 17
	ld a, MOVEDEX_PREV_TILE
	ld c, 3
	; fallthrough

Movedex_PlaceTileRow:
; Place c tiles in a row at hl, counting up from a.
	ld [hli], a
	inc a
	dec c
	jr nz, Movedex_PlaceTileRow
	ret

Movedex_PlaceIcons:
; Load and place the type icon, category icon and category name
; of move hCurSpecies, then update the screen.
	ldh a, [hCurSpecies]
	ld c, a ; farcall clobbers a
	farcall GetMoveTypeCategory ; b = category, c = type
	push bc
	ld a, c
	ld hl, MovedexTypeIconPals
	ld bc, 2 * COLOR_SIZE
	call AddNTimes
	ld de, wBGPals1 palette 2 + COLOR_SIZE
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	pop bc
	push bc
	ld de, wBGPals1 palette 4 + COLOR_SIZE
	farcall LoadCategoryIconPalette ; preserves bc

; Load the type icon over the set of tiles that isn't on screen,
; so that the old icon stays intact until the screen is updated.
	ld a, c
	ld hl, MovedexTypeIconGFX
	ld bc, 4 tiles
	call AddNTimes
	ld d, h
	ld e, l
	hlcoord 1, 3
	ld a, [hl]
	cp MOVEDEX_TYPE_TILE
	ld hl, vTiles2 tile MOVEDEX_TYPE_TILE_2
	ld a, MOVEDEX_TYPE_TILE_2
	jr z, .got_type_tile
	ld hl, vTiles2 tile MOVEDEX_TYPE_TILE
	ld a, MOVEDEX_TYPE_TILE
.got_type_tile
	push af
	lb bc, BANK(MovedexTypeIconGFX), 4
	call Request2bpp
	pop af
	hlcoord 1, 3
	ld c, 2
	call Movedex_PlaceTileRow
	hlcoord 1, 4
	ld c, 2
	call Movedex_PlaceTileRow

	pop bc
	push bc
	ld a, b
	add a ; 2 tiles each
	add MOVEDEX_CATEGORY_TILE
	hlcoord 6, 4
	ld c, 2
	call Movedex_PlaceTileRow

	pop bc
	ld a, b
	ld hl, .CategoryNames
	ld bc, 9
	call AddNTimes
	ld d, h
	ld e, l
	hlcoord 10, 4
	call PlaceString

	hlcoord 1, 3, wAttrmap
	lb bc, 2, 2
	ld a, 2 ; type icon palette
	call FillBoxWithByte
	hlcoord 6, 4, wAttrmap
	ld a, 4 ; category icon palette
	ld [hli], a
	ld [hl], a
	call DelayFrame
	call ClearSprites ; hide the list's slider
	jr Movedex_UpdateScreen

.CategoryNames:
; 9 bytes each
	db "Physical@"
	db "Special@@"
	db "Status@@@"

Movedex_UpdateScreen:
; Show the tilemap, attrmap, palettes and sprites together in a single frame.
; Call DelayFrame before changing the sprites and coming here, so that
; a VBlank can't send the sprites or palettes early.
	ld a, %11100100
	call DmgToCgbBGPals
	ld a, 1 ; keep updating the tilemap afterwards
	ldh [hBGMapMode], a
	ld b, 3 ; include the pending palette update
	farcall _SafeCopyTilemapAtOnce
; That VBlank doesn't count down the delay for held buttons, so do it here.
	ld hl, wTextDelayFrames
	ld a, [hl]
	and a
	ret z
	dec [hl]
	ret

Movedex_ClearAttrmap:
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
	xor a
	jmp ByteFill

Movedex_LoadBasePalettes:
; The icons then replace the middle colors of palettes 2 and 4.
	farcall LoadMovedexPalettes
	ld a, %11100100
	jmp DmgToCgbObjPal0

INCLUDE "engine/pokedex/movedex_status.asm"

INCLUDE "data/moves/movedex_order.asm"

INCLUDE "gfx/movedex/type_icon_pals.asm"
