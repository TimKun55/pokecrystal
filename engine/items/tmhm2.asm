CanLearnTMHMMove:
	ldh a, [hCurPartySpecies]
	ldh [hCurSpecies], a
	call GetBaseData
	ld a, [wPutativeTMHMMove]
	get_move_index
	push de
	ld d, h
	ld e, l
	ld hl, TMHMMoves
	ld c, 0
.loop
	ld a, [hli]
	ld b, a
	or [hl]
	jr z, .end
	ld a, [hli]
	cp d
	jr nz, .next
	ld a, b
	cp e
	jr z, .found
.next
	inc c
	jr .loop

.found
	ld hl, wBaseTMHM
	ld b, CHECK_FLAG
	ld d, 0
	predef SmallFarFlagAction
	pop de
	ret

.end
	pop de
	ld c, 0
	ret

GetTMHMMove:
	ld a, [wTempTMHM]
	dec a
	ld hl, TMHMMoves
	ld b, 0
	ld c, a
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	get_move_id
	ld [wTempTMHM], a
	ret

INCLUDE "data/moves/tmhm_moves.asm"
