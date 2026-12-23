Movedex_PrintDescription::
; Print page wMovedexDescPage of the description of move hCurSpecies, and set
; wMovedexDescPage to the page to turn to next. An arrow is left at 18, 16
; only if there is more than one page.
	hlcoord 1, 10
	lb bc, 7, 18
	call ClearBox

	ldh a, [hCurSpecies]
	get_move_index
	ld b, h
	ld c, l
	ld hl, MovedexDescriptions - 2
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld d, [hl]
	ld e, a
	or d
	jr z, .short

; Find the page.
	ld a, [wMovedexDescPage]
	ld b, a
	inc b
	jr .next_page
.skip_page
	ld a, [de]
	inc de
	cp '@'
	jr nz, .skip_page
.next_page
	dec b
	jr nz, .skip_page

	hlcoord 1, 11
	call PlaceString
	inc de
	ld a, [de]
	ld hl, wMovedexDescPage
	and a
	jr z, .last_page
	inc [hl]
	ld a, MOVEDEX_DOWN_TILE
	ldcoord_a 18, 16
	ret

.last_page
	ld a, [hl]
	and a
	ret z ; only page
	ld [hl], 0
	ld a, MOVEDEX_UP_TILE
	ldcoord_a 18, 16
	ret

.short
; The second line of these always goes to the bottom of a textbox.
; Bring it up, to match the longer descriptions.
	hlcoord 1, 11
	predef PrintMoveDescription
	hlcoord 1, 16
	decoord 1, 13
	ld bc, SCREEN_WIDTH - 2
	call CopyBytes
	hlcoord 1, 16
	ld bc, SCREEN_WIDTH - 2
	ld a, ' '
	jmp ByteFill

INCLUDE "data/moves/movedex_statuses.asm"

INCLUDE "data/moves/movedex_descriptions.asm"

; START (3 tiles), status (4 tiles)
MovedexStatusPromptGFX:
INCBIN "gfx/movedex/status_prompt.2bpp"
