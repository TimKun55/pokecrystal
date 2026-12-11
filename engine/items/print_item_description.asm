PrintItemDescription:
; Print the description for item [hCurSpecies] at de.

	ldh a, [hCurSpecies]
	cp TM01
	jr c, .not_a_tm

	ldh [hCurItem], a
	push de
	farcall GetTMHMItemMove
	pop hl
	ld a, [wTempTMHM]
	ldh [hCurSpecies], a
	predef PrintMoveDescription
	ret

.not_a_tm
	push de
	ld hl, ItemDescriptions
	ldh a, [hCurSpecies]
	dec a
	ld c, a
	ld b, 0
	add hl, bc
	add hl, bc
	ld e, [hl]
	inc hl
	ld d, [hl]
	pop hl
	jp PlaceString

INCLUDE "data/items/descriptions.asm"
