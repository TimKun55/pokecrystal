PrintMoveDescription:
	push hl
	ldh a, [hCurSpecies]
	get_move_index
	ld b, h
	ld c, l
	ld hl, MoveDescriptions - 2
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld e, a
	ld d, [hl]
	pop hl
	jp PlaceString

INCLUDE "data/moves/descriptions.asm"
