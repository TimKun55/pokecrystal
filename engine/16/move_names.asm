_GetMoveName::
	push hl
	push bc
	ld a, MOVE_NAME
	ld [wNamedObjectType], a
	ld a, [wNamedObjectIndex]
	ldh [hCurSpecies], a
	get_move_index
	ld b, h
	ld c, l
	ld de, wStringBuffer1

; 0 and numbers past the last move have no name.
	dec bc
	ld a, c
	sub LOW(NUM_ATTACKS)
	ld a, b
	sbc HIGH(NUM_ATTACKS)
	ld hl, .UnknownName
	jr nc, .copy

	ld hl, MoveNames
	inc b
	inc c
	jr .next_name
.skip_name
	ld a, [hli]
	cp '@'
	jr nz, .skip_name
.next_name
	dec c
	jr nz, .skip_name
	dec b
	jr nz, .skip_name

.copy
	push de
	ld bc, MOVE_NAME_LENGTH
	call CopyBytes
	pop de
	pop bc
	pop hl
	ret

.UnknownName:
	db "?@"
