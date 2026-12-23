; Debug ROM only: START in the Movedex's status list opens a menu to unlock moves.

DebugMovedexMenu::
	ld hl, .MenuHeader
	call GetMenu2
	ret c
	dec a
	jr z, .this_move
	dec a
	jr z, .this_page
	dec a
	jr z, .all_moves

; clear all
	xor a
	ld hl, wMovedexScrollOffset
	ld [hli], a
	ld [hli], a
	ld [hl], a ; wMovedexCursor
	ld hl, wMovedexSeen
	ld bc, wMovedexSeenEnd - wMovedexSeen
	jmp ByteFill

.this_move
	ld a, [wMovedexCursor]
	call .GetListedMove
	jr .SetSeen

.this_page
	ld c, 0
.page_loop
	push bc
	ld a, c
	call .GetListedMove
	call .SetSeen
	pop bc
	inc c
	ld a, c
	cp MOVEDEX_LIST_HEIGHT
	jr nz, .page_loop
	ret

.all_moves
	ld hl, NUM_ATTACKS
.all_loop
	push hl
	call .SetSeen
	pop hl
	dec hl
	ld a, h
	or l
	jr nz, .all_loop
	ret

.GetListedMove:
; Return the index of the move on row a of the list in hl, or 0 if the row is empty.
	ld e, a
	ld d, 0
	ld hl, wMovedexScrollOffset
	ld a, [hli]
	ld h, [hl]
	ld l, a
	add hl, de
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
	ret

.SetSeen:
	ld a, h
	or l
	ret z
	ld d, h
	ld e, l
	dec de
	ld hl, wMovedexSeen
	ld b, SET_FLAG
	jmp FlagAction

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 5, 4, 18, 13
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR
	db 4 ; items
	db "This Move@"
	db "This Page@"
	db "All Moves@"
	db "Clear All@"
