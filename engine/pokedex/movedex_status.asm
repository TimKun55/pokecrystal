Movedex_StatusList:
; List the status conditions, and open the selected one's page with A.
; This borrows the move list's variables, then sets them up again.
	call Movedex_GetScrollOffset
	push hl
	ld a, [wMovedexCursor]
	push af

	ld a, TRUE
	ld [wMovedexListingStatuses], a
	ld de, 0
.fill_list
	ld h, d
	ld l, e
	inc de
	call Movedex_SetListedMove
	ld a, e
	cp NUM_MOVEDEX_STATUSES
	jr nz, .fill_list
	ld hl, wMovedexListingEnd
	ld [hli], a
	xor a
	ld [hl], a
	ld h, a
	ld l, a
	call Movedex_SetScrollOffset
	xor a
	ld [wMovedexCursor], a

.list
	xor a
	ldh [hBGMapMode], a
	call Movedex_ClearAttrmap
	call Movedex_DrawFrame
	hlcoord 1, 1
	ld de, .TitleString
	call PlaceString
if DEF(_DEBUG)
	hlcoord 2, 2
	ld de, .DebugString
	call PlaceString
endc
	call Movedex_UpdateList

.loop
	call JoyTextDelay
	ldh a, [hJoyPressed]
	bit B_PAD_A, a
	jr nz, .open
	and PAD_B | PAD_START
	jr nz, .return
	call Movedex_ListHandleDPad
	call DelayFrame
	jr .loop

.open
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	call .ShowPage
	jr .list

.return
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	xor a
	ld [wMovedexListingStatuses], a
	call Movedex_InitList
	pop af
	ld [wMovedexCursor], a
	pop hl
	jmp Movedex_SetScrollOffset

.ShowPage:
; Left and right go to the previous and next condition.
	xor a
	ldh [hBGMapMode], a
	call Movedex_ClearAttrmap
	call Movedex_DrawFrame
	call Movedex_GetSelectedMove
	ld a, l
	push af
	call Movedex_GetStatusText
	hlcoord 1, 1
	call PlaceString
	inc de
	hlcoord 1, 4
	call PlaceString
	pop af
	push af
	call .PlaceLabel
	pop af
	push af
	dec a
	call nz, Movedex_PlacePrevPrompt
	pop af
	cp NUM_MOVEDEX_STATUSES
	call nz, Movedex_PlaceNextPrompt
	call DelayFrame
	call ClearSprites ; hide the list's slider
	call Movedex_UpdateScreen

.page_loop
	call JoyTextDelay
	ldh a, [hJoyPressed]
	bit B_PAD_B, a
	jr nz, .close
	ldh a, [hJoyLast]
	bit B_PAD_LEFT, a
	ld c, -1
	jr nz, .change_page
	bit B_PAD_RIGHT, a
	ld c, 1
	jr nz, .change_page
.page_wait
	call DelayFrame
	jr .page_loop

.change_page
	call Movedex_GetSelectedMove
	ld a, l
	dec a
	add c
	cp NUM_MOVEDEX_STATUSES
	jr nc, .page_wait ; also catches going below 0
	ld l, a
	ld h, 0
	call Movedex_SelectEntry
	jr .ShowPage

.close
	ld de, SFX_READ_TEXT_2
	jmp PlaySFX

.PlaceLabel:
; Show the battle label of condition a in the top right, if it has one.
	cp .LabelsEnd - .Labels + 1
	ret nc
	dec a
	ld e, a
	ld d, 0
	ld hl, .Labels
	add hl, de
	ld a, [hl]
	push af
	ld c, a
	ld de, wBGPals1 palette 6 + COLOR_SIZE
	farcall LoadStatusIconPalette
	pop af
	push af
	add a ; 2 tiles each
	add MOVEDEX_LABEL_TILE
	hlcoord 17, 1
	ld [hli], a
	inc a
	ld [hl], a
	hlcoord 17, 1, wAttrmap
	ld a, 6
	ld [hli], a
	ld [hl], a
	pop af
	dec a ; poison?
	ret nz

; Poison also has a label for bad poison.
	ld c, 7
	ld de, wBGPals1 palette 5 + COLOR_SIZE
	farcall LoadStatusIconPalette
	hlcoord 14, 1
	ld a, MOVEDEX_LABEL_TILE + 7 * 2
	ld [hli], a
	inc a
	ld [hl], a
	hlcoord 14, 1, wAttrmap
	ld a, 5
	ld [hli], a
	ld [hl], a
	ret

.Labels:
; indexes into StatusIconBattleGFX and StatusIconPals
; The conditions after these have no label.
	db 3 ; sleep
	db 1 ; poison
	db 4 ; burn
	db 5 ; frostbite
	db 2 ; paralysis
.LabelsEnd:

.TitleString:
	db "Status Conditions@"
if DEF(_DEBUG)
.DebugString:
	db "START/Unlock@"
endc

Movedex_GetStatusText:
; Return the name of status condition a in de. Its description follows the "@".
	dec a
	add a
	ld e, a
	ld d, 0
	ld hl, MovedexStatuses
	add hl, de
	ld a, [hli]
	ld d, [hl]
	ld e, a
	ret
