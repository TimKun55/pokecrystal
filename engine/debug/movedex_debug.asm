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
	ld [wMovedexScrollOffset], a
	ld [wMovedexCursor], a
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
	ld c, NUM_ATTACKS
.all_loop
	push bc
	ld a, c
	call .SetSeen
	pop bc
	dec c
	jr nz, .all_loop
	ret

.GetListedMove:
; Return the move on row a of the list in a, or 0 if the row is empty.
	ld hl, wMovedexScrollOffset
	add [hl]
	ld e, a
	ld d, 0
	ld hl, wPokedexOrder
	add hl, de
	ld a, [hl]
	ret

.SetSeen:
	and a
	ret z
	dec a
	ld e, a
	ld d, 0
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
