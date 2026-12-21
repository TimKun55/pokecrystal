SortPocketMenu:
; Ask how to sort the pocket that the scrolling menu is showing, and sort it.
	ld a, [wMenuData_ScrollingMenuItemFormat]
	push af
; VerticalMenu overwrites wMenuData, so save the pocket's address.
	ld hl, wMenuData_ItemsPointerAddr
	ld a, [hli]
	ld h, [hl]
	ld l, a
	push hl
	call PlaceHollowCursor
	ld hl, .SortItemsHowText
	call PrintText
	ld hl, .MenuHeader
	call LoadMenuHeader
	call VerticalMenu
	call ExitMenu
	pop hl
	pop bc
	ret c

	ld a, [wMenuCursorY]
	ld de, ItemTypeOrder
	dec a
	jr z, .sort
	ld de, ItemNameOrder
	dec a
	ret nz ; Quit
.sort
	inc hl ; skip the item count
	call SortPocket
	ld hl, .SortCompleteText
	call PrintText
	ld de, SFX_TALLY
	call WaitPlaySFX
	ld c, 30
	jmp DelayFrames

.MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 10, 5, SCREEN_WIDTH - 1, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR | STATICMENU_NO_TOP_SPACING ; flags
	db 3 ; items
	db "By Type@"
	db "By Name@"
	db "Quit@"

.SortItemsHowText:
	text "How do you want"
	line "to sort items?"
	done

.SortCompleteText:
	text "Sorting complete!"
	done

SortPocket:
; Sort the pocket entries at hl into the order of the item list at de.
; b = entry size: 1 for just an item, 2 for an item and its quantity.
; Items missing from the list are left at the end.
	assert SCROLLINGMENU_ITEMS_NORMAL == 1
	assert SCROLLINGMENU_ITEMS_QUANTITY == 2
.next_item
; hl = where the next sorted entry goes
	ld a, [hl]
	inc a
	ret z ; nothing left to sort
	ld a, [de]
	cp -1
	ret z
	inc de
	ld c, a
	push de
	ld d, h
	ld e, l
.scan
	ld a, [de]
	cp -1
	jr z, .scanned
	cp c
	jr z, .found
	ld a, b
	add e
	ld e, a
	jr nc, .scan
	inc d
	jr .scan

.found
; Move the entry at de to hl, and the entries between them up by one place, by
; rotating the bytes from hl to the end of the entry once per byte in an entry.
	push bc
	ld a, b
	dec a
	add e
	ld e, a
	jr nc, .rotate
	inc d
.rotate
	push hl
	ld a, [de]
.shift
	ld c, [hl]
	ld [hl], a
	ld a, l
	cp e
	jr nz, .next_byte
	ld a, h
	cp d
	jr z, .shifted
.next_byte
	ld a, c
	inc hl
	jr .shift

.shifted
	pop hl
	dec b
	jr nz, .rotate
	pop bc
	inc de
	ld a, b
	add l
	ld l, a
	jr nc, .scan
	inc h
	jr .scan

.scanned
	pop de
	jr .next_item

INCLUDE "data/items/sorting_order.asm"
INCLUDE "data/items/name_order.asm"
