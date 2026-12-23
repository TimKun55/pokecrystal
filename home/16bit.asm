; ID: 8-bit value used in RAM. Index: the species' or move's true 16-bit number.
; See constants/16_bit_translation_constants.asm.

SECTION "16-bit Home", ROM0

GetPokemonIndexFromID::
; in: a = ID
; out: hl = index, or 0 if invalid
; clobbers af
	ld l, a
	ld h, $ff
	cp MON_TABLE_MINIMUM_RESERVED_INDEX
	ret nc
	inc h
	and a
	ret z
	cp MON_TABLE_ENTRIES + 1
	ld l, h
	ret nc
	add a
	ld l, a
	adc HIGH(wPokemonIndexTable)
	jr ReadIndexFromTable

GetMoveIndexFromID::
; in: a = ID
; out: hl = index, or 0 if invalid
; clobbers af
	ld l, a
	ld h, $ff
	cp MOVE_TABLE_MINIMUM_RESERVED_INDEX
	ret nc
	inc h
	and a
	ret z
	cp MOVE_TABLE_ENTRIES + 1
	ld l, h
	ret nc
	add a
	ld l, a
	adc HIGH(wMoveIndexTable)
	; fallthrough

ReadIndexFromTable:
	assert BANK(wPokemonIndexTable) == BANK(wMoveIndexTable)
	assert LOW(wPokemonIndexTable) == 0 && LOW(wMoveIndexTable) == 0
	sub l
	ld h, a
	ldh a, [rWBK]
	push af
	ld a, BANK(wMoveIndexTable)
	ldh [rWBK], a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop af
	ldh [rWBK], a
	ret

GetPokemonIDFromIndex::
; in: hl = index
; out: a = ID
; clobbers f, hl
	ldh a, [hROMBank]
	push af
	ld a, BANK(_GetPokemonIDFromIndex)
	rst Bankswitch
	call _GetPokemonIDFromIndex
	jr ReturnID

GetMoveIDFromIndex::
; in: hl = index
; out: a = ID
; clobbers f, hl
	ldh a, [hROMBank]
	push af
	ld a, BANK(_GetMoveIDFromIndex)
	rst Bankswitch
	call _GetMoveIDFromIndex
	; fallthrough

ReturnID:
	ld l, a
	pop af
	rst Bankswitch
	ld a, l
	ret


SECTION "Species Times Home", ROM0

AddMoveTimes::
; Like AddSpeciesTimes, for move a.
	push de
	push bc
	ld d, h
	ld e, l
	get_move_index
	jr AddSpeciesTimes.loop

AddSpeciesTimes::
; Add bc * the index of species a to hl. Preserves bc and de.
; Table rows start at index 1, so pass the table's address minus one row.
	push de
	push bc
	ld d, h
	ld e, l
	get_species_index
.loop
	srl h
	rr l
	jr nc, .next
	ld a, e
	add c
	ld e, a
	ld a, d
	adc b
	ld d, a
.next
	sla c
	rl b
	ld a, h
	or l
	jr nz, .loop
	ld h, d
	ld l, e
	pop bc
	pop de
	ret


SECTION "Compare Species Home", ROM0

CompareMove::
; Like CompareSpecies, for moves. Called through rst $20 by cp_move.
	push hl
	push de
	push bc
	ld b, a
	get_move_index
	jr CompareSpecies.got_index

CompareSpecies::
; in: a = ID, followed by a dw index in the code
; out: z if they are the same species
; Preserves everything else.
	push hl
	push de
	push bc
	ld b, a
	get_species_index
.got_index
	ld d, h
	ld e, l
	ld hl, sp + 6
	ld a, [hl]
	add 2
	ld [hli], a
	ld c, a
	ld a, [hl]
	adc 0
	ld [hl], a
	ld h, a
	ld l, c
	dec hl
	ld a, [hld]
	xor d
	ld c, a
	ld a, [hl]
	xor e
	or c
	ld a, b
	pop bc
	pop de
	pop hl
	ret

IsMoveInArray::
; Like IsSpeciesInArray, for moves.
	push hl
	get_move_index
	jr IsSpeciesInArray.got_index

IsSpeciesInArray::
; in: a = ID, hl = list of dw indexes ending in -1
; out: carry if it is in the list
; clobbers af, bc, hl
	push hl
	get_species_index
.got_index
	ld b, h
	ld c, l
	pop hl
.loop
	ld a, [hli]
	cp c
	ld a, [hli]
	jr nz, .next
	cp b
	jr nz, .next
	cp $ff ; no carry if CANNOT_MOVE matched the end of the list
	ret
.next
	inc a
	jr nz, .loop
	and a
	ret


SECTION "16-bit Lock Home", ROM0

; Lock*ID: protect an ID from garbage collection.
; in: a = ID, or 0 to unlock; l = LOCKED_*_ID_* position
; out: carry if the position is invalid
; clobbers hl
LockPokemonID::
	farjp _LockPokemonID

LockMoveID::
	farjp _LockMoveID

; GetLocked*ID
; in: a = position
; out: a = ID
; clobbers f
GetLockedPokemonID::
	farjp _GetLockedPokemonID

GetLockedMoveID::
	farjp _GetLockedMoveID
