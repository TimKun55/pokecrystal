; These routines read learnsets directly, so they must share a bank with "Learnsets".

LearnLevelMoves:
	ld a, [wTempSpecies]
	ldh [hCurPartySpecies], a
	newfarcall GetSpeciesLearnset

.find_move
	ld a, [hli]
	and a
	jr z, .done

	ld b, a
	ldh a, [hCurPartyLevel]
	cp b
	ld a, [hli]
	jr nz, .next_move

	push hl
	ld h, [hl]
	ld l, a
	get_move_id
	ld d, a
	ld hl, wPartyMon1Moves
	ldh a, [hCurPartyMon]
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes

	ld b, NUM_MOVES
.check_move
	ld a, [hli]
	cp d
	jr z, .has_move
	dec b
	jr nz, .check_move
	jr .learn
.has_move

	pop hl
.next_move
	inc hl
	jr .find_move

.learn
	ld a, d
	ld [wPutativeTMHMMove], a
	ld [wNamedObjectIndex], a
	call GetMoveName
	call CopyName1
	predef LearnMove
	pop hl
	jr .next_move

.done
	ldh a, [hCurPartySpecies]
	ld [wTempSpecies], a
	ret

FillMoves:
; Fill in moves at de for hCurPartySpecies at hCurPartyLevel

	push hl
	push de
	push bc
	ldh a, [hCurPartySpecies]
	newfarcall GetSpeciesLearnset
	jr .GetLevel

.NextMove:
	pop de
.GetMove:
	inc hl
	inc hl
.GetLevel:
	ld a, [hli]
	and a
	jr z, .done
	ld b, a
	ldh a, [hCurPartyLevel]
	cp b
	jr c, .done
	ld a, [wSkipMovesBeforeLevelUp]
	and a
	jr z, .CheckMove
	ld a, [wPrevPartyLevel]
	cp b
	jr nc, .GetMove

.CheckMove:
	push hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	get_move_id
	pop hl
	ld b, a
	push de
	ld c, NUM_MOVES
.CheckRepeat:
	ld a, [de]
	inc de
	cp b
	jr z, .NextMove
	dec c
	jr nz, .CheckRepeat
	pop de
	push de
	ld c, NUM_MOVES
.CheckSlot:
	ld a, [de]
	and a
	jr z, .LearnMove
	inc de
	dec c
	jr nz, .CheckSlot
	pop de
	push de
	push hl
	ld h, d
	ld l, e
	call ShiftMoves
	ld a, [wEvolutionOldSpecies]
	and a
	jr z, .ShiftedMove
	push de
	push bc
	ld bc, wPartyMon1PP - (wPartyMon1Moves + NUM_MOVES - 1)
	add hl, bc
	pop bc
	ld d, h
	ld e, l
	call ShiftMoves
	pop de

.ShiftedMove:
	pop hl

.LearnMove:
	ld a, b
	ld [de], a
	ld a, [wEvolutionOldSpecies]
	and a
	jr z, .NextMove
	push hl
	ld hl, MON_PP - MON_MOVES
	add hl, de
	push hl
	ld a, b
	ld hl, Moves + MOVE_PP - MOVE_LENGTH
	ld bc, MOVE_LENGTH
	call AddMoveTimes
	ld a, BANK(Moves)
	call GetFarByte
	pop hl
	ld [hl], a
	pop hl
	jr .NextMove

.done
	pop bc
	pop de
	pop hl
	ret

ShiftMoves:
	ld c, NUM_MOVES - 1
.loop
	inc de
	ld a, [de]
	ld [hli], a
	dec c
	jr nz, .loop
	ret

IsLevelUpMove::
; in: a = move ID, hCurPartySpecies
; out: carry if the species learns the move by level; a = the level, or 0
	push hl
	push de
	push bc
	get_move_index
	ld b, h
	ld c, l
	ldh a, [hCurPartySpecies]
	newfarcall GetSpeciesLearnset
.loop
	ld a, [hli]
	and a
	jr z, .done
	ld d, a
	ld a, [hli]
	cp c
	ld a, [hli]
	jr nz, .loop
	cp b
	jr nz, .loop
	ld a, d
	scf
.done
	pop bc
	pop de
	pop hl
	ret
