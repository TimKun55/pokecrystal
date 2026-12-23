GetNextTrainerDataByte:
	ld a, [wTrainerGroupBank]
	call GetFarByte
	inc hl
	ret

SkipTrainer::
; in: hl = a trainer's data in wTrainerGroupBank
; out: hl = the next trainer's data
; clobbers af
	push bc
.name
	call GetNextTrainerDataByte
	cp '@'
	jr nz, .name
	call GetNextTrainerDataByte
	ld b, a
	call GetTrainerMonLength
.mon
	call GetNextTrainerDataByte ; level, or -1 at the end
	inc a
	jr z, .end
	inc hl
	inc hl ; species
	bit TRAINERTYPE_NICKNAME_F, b
	jr z, .rest
.nickname
	call GetNextTrainerDataByte
	cp '@'
	jr nz, .nickname
.rest
	ld a, c
	sub 3 ; level and species
	add l
	ld l, a
	jr nc, .mon
	inc h
	jr .mon
.end
	pop bc
	ret

GetTrainerMonLength::
; in: b = TRAINERTYPE_* flags
; out: c = bytes per mon, not counting a nickname
; clobbers af
	ld c, 3 ; level and species
	bit TRAINERTYPE_DVS_F, b
	jr z, .no_dvs
	inc c
	inc c
	inc c
.no_dvs
	bit TRAINERTYPE_PERSONALITY_F, b
	jr z, .no_personality
	inc c
.no_personality
	bit TRAINERTYPE_ITEM_F, b
	jr z, .no_item
	inc c
.no_item
	bit TRAINERTYPE_MOVES_F, b
	jr z, .no_moves
	ld a, NUM_MOVES * 2
	add c
	ld c, a
.no_moves
	bit TRAINERTYPE_SHINY_F, b
	ret z
	inc c
	ret

ReadTrainerParty:
	ld a, [wInBattleTowerBattle]
	bit 0, a
	ret nz

	ldh a, [hLinkMode]
	and a
	ret nz

	ld hl, wOTPartyCount
	xor a
	ld [hli], a
	dec a
	ld [hl], a

	ld hl, wOTPartyMons
	ld bc, PARTYMON_STRUCT_LENGTH * PARTY_LENGTH
	xor a
	call ByteFill

	ld a, [wOtherTrainerClass]
	dec a
	ld c, a
	ld b, 0
	ld hl, TrainerGroups
	add hl, bc
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld [wTrainerGroupBank], a
	ld a, [hli]
	ld h, [hl]
	ld l, a

	ld a, [wOtherTrainerID]
	ld b, a
.skip_trainer
	dec b
	jr z, .got_trainer
	call SkipTrainer
	jr .skip_trainer
.got_trainer

.skip_name
	call GetNextTrainerDataByte
	cp '@'
	jr nz, .skip_name

	call GetNextTrainerDataByte
	ld [wOtherTrainerType], a
	ld d, h
	ld e, l
	call ReadTrainerPartyPieces
.done
	jp ComputeTrainerReward

ReadTrainerPartyPieces:
	ld h, d
	ld l, e

.loop
; end?
	call GetNextTrainerDataByte
	cp -1
	ret z

; level
	ldh [hCurPartyLevel], a

; species
	call GetNextTrainerDataByte
	ld c, a
	call GetNextTrainerDataByte
	push hl
	ld h, a
	ld l, c
	get_species_id
	pop hl
	ldh [hCurPartySpecies], a

; add to party
	ld a, OTPARTYMON
	ldh [hMonType], a
	push hl
	predef TryAddMonToParty
	pop hl

; nickname?
	ld a, [wOtherTrainerType]
	bit TRAINERTYPE_NICKNAME_F, a
	jr z, .no_nickname

	call GetNextTrainerDataByte
 	cp '@'
 	jr z, .no_nickname
 
 	push de
 
 	ld de, wStringBuffer2
 	ld [de], a
 	inc de
.copy_nickname
	call GetNextTrainerDataByte
	ld [de], a
	inc de
	cp '@'
	jr nz, .copy_nickname

	push hl
	ld a, [wOTPartyCount]
	dec a
	ld hl, wOTPartyMonNicknames
	ld bc, MON_NAME_LENGTH
	call AddNTimes
	ld d, h
	ld e, l
	ld hl, wStringBuffer2
	ld bc, MON_NAME_LENGTH
	call CopyBytes
	pop hl
	pop de
.no_nickname

; dvs?
	ld a, [wOtherTrainerType]
	bit TRAINERTYPE_DVS_F, a
	jr z, .no_dvs

	push hl
	ld a, [wOTPartyCount]
	dec a
	ld hl, wOTPartyMon1DVs
	call GetPartyLocation
	ld d, h
	ld e, l
	pop hl

	ld b, NUM_STATS / 2
.read_dv
	call GetNextTrainerDataByte
	ld [de], a
	inc de
	dec b
	jr nz, .read_dv
.no_dvs

; personality override?
; Only the high byte is used. A zero override keeps the generated gender/form.
; A nonzero override replaces the form bits while preserving generated gender.
	ld a, [wOtherTrainerType]
	bit TRAINERTYPE_PERSONALITY_F, a
	jr z, .no_personality
	call GetNextTrainerDataByte
	ld b, a
	and a
	jr z, .no_personality
	push hl
	push bc
	ld a, [wOTPartyCount]
	dec a
	ld hl, wOTPartyMon1Personality + 1
	call GetPartyLocation ; clobbers bc
	pop bc
	ld a, [hl]
	and GENDER_MASK
	or b
	ld [hl], a
	pop hl
.no_personality
; item?
	ld a, [wOtherTrainerType]
	bit TRAINERTYPE_ITEM_F, a
	jr z, .no_item

	push hl
	ld a, [wOTPartyCount]
	dec a
	ld hl, wOTPartyMon1Item
	call GetPartyLocation
	ld d, h
	ld e, l
	pop hl

	call GetNextTrainerDataByte
	ld [de], a
.no_item

; moves?
	ld a, [wOtherTrainerType]
	bit TRAINERTYPE_MOVES_F, a
	jr z, .no_moves

	push hl
	ld a, [wOTPartyCount]
	dec a
	ld hl, wOTPartyMon1Moves
	call GetPartyLocation
	ld d, h
	ld e, l
	pop hl

	ld b, NUM_MOVES
.copy_moves
	call GetNextTrainerDataByte
	ld c, a
	call GetNextTrainerDataByte
	push hl
	ld h, a
	ld l, c
	get_move_id
	pop hl
	ld [de], a
	inc de
	dec b
	jr nz, .copy_moves

	push hl

	ld a, [wOTPartyCount]
	dec a
	ld hl, wOTPartyMon1
	call GetPartyLocation
	ld d, h
	ld e, l
	ld hl, MON_PP
	add hl, de

	push hl
	ld hl, MON_MOVES
	add hl, de
	pop de

	ld b, NUM_MOVES
.copy_pp
	ld a, [hli]
	and a
	jr z, .copied_pp

	push hl
	push bc
	ld hl, Moves + MOVE_PP - MOVE_LENGTH
	ld bc, MOVE_LENGTH
	call AddMoveTimes
	ld a, BANK(Moves)
	call GetFarByte
	pop bc
	pop hl

	ld [de], a
	inc de
	dec b
	jr nz, .copy_pp
.copied_pp

	pop hl
.no_moves

; shiny override?
	ld a, [wOtherTrainerType]
	bit TRAINERTYPE_SHINY_F, a
	jr z, .no_shiny
	call GetNextTrainerDataByte
	and a
	jr z, .no_shiny
	push hl
	ld a, [wOTPartyCount]
	dec a
	ld hl, wOTPartyMon1Personality
	call GetPartyLocation
	ld a, [hl]
	or SHINY_MASK
	ld [hl], a
	pop hl
.no_shiny

; Custom DVs affect stats, so recalculate them after TryAddMonToParty
	ld a, [wOtherTrainerType]
	and TRAINERTYPE_DVS
	jr z, .no_stat_recalc

	push hl

	ld a, [wOTPartyCount]
	dec a
	ld hl, wOTPartyMon1MaxHP
	call GetPartyLocation
	ld d, h
	ld e, l

	ld a, [wOTPartyCount]
	dec a
	ld hl, wOTPartyMon1EVs - 1
	call GetPartyLocation

; recalculate stats
	ld b, TRUE
	push de
	predef CalcMonStats
	pop hl

; copy max HP to current HP
	inc hl
	ld c, [hl]
	dec hl
	ld b, [hl]
	dec hl
	ld [hl], c
	dec hl
	ld [hl], b

	pop hl
.no_stat_recalc

	jp .loop

ComputeTrainerReward:
	ld hl, hProduct
	xor a
	ld [hli], a
	ld [hli], a ; hMultiplicand + 0
	ld [hli], a ; hMultiplicand + 1
	ld a, [wEnemyTrainerBaseReward]
	ld [hli], a ; hMultiplicand + 2
	ldh a, [hCurPartyLevel]
	ld [hl], a ; hMultiplier
	call Multiply
	ld hl, wBattleReward
	xor a
	ld [hli], a
	ldh a, [hProduct + 2]
	ld [hli], a
	ldh a, [hProduct + 3]
	ld [hl], a
	ret

Battle_GetTrainerName::
	ld a, [wInBattleTowerBattle]
	bit 0, a
	ld hl, wOTPlayerName
	ld a, BANK(Battle_GetTrainerName)
	ld [wTrainerGroupBank], a
	jp nz, CopyTrainerName

	ld a, [wOtherTrainerID]
	ld b, a
	ld a, [wOtherTrainerClass]
	ld c, a

GetTrainerName::
	dec c
	push bc
	ld b, 0
	ld hl, TrainerGroups
	add hl, bc
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld [wTrainerGroupBank], a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop bc

.loop
	dec b
	jr z, CopyTrainerName

	call SkipTrainer
	jr .loop

CopyTrainerName:
	ld de, wStringBuffer1
	push de
	ld bc, NAME_LENGTH
	ld a, [wTrainerGroupBank]
	call FarCopyBytes
	pop de
	ret

IncompleteCopyNameFunction: ; unreferenced
; Copy of CopyTrainerName but without "call CopyBytes"
	ld de, wStringBuffer1
	push de
	ld bc, NAME_LENGTH
	pop de
	ret

INCLUDE "data/trainers/party_pointers.asm"

SetTrainerBattleLevel:
	ld a, 255
	ldh [hCurPartyLevel], a

	ld a, [wInBattleTowerBattle]
	bit 0, a
	ret nz

	ldh a, [hLinkMode]
	and a
	ret nz

	ld a, [wOtherTrainerClass]
	dec a
	ld c, a
	ld b, 0
	ld hl, TrainerGroups
	add hl, bc
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld [wTrainerGroupBank], a
	ld a, [hli]
	ld h, [hl]
	ld l, a

	ld a, [wOtherTrainerID]
	ld b, a
.skip_trainer
	dec b
	jr z, .skip_name
	call SkipTrainer
	jr .skip_trainer

.skip_name
	call GetNextTrainerDataByte
	cp '@'
	jr nz, .skip_name

	inc hl ; trainer type
	call GetNextTrainerDataByte
	ldh [hCurPartyLevel], a
	ret
