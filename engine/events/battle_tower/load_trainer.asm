LoadOpponentTrainerAndPokemon:
	ldh a, [rWBK]
	push af
	ld a, BANK(wBT_OTTrainer)
	ldh [rWBK], a

	; Fill wBT_OTTrainer with zeros
	xor a
	ld hl, wBT_OTTrainer
	ld bc, BATTLE_TOWER_STRUCT_LENGTH
	call ByteFill

	; Write $ff into the Item-Slots
	ld a, $ff
	ld [wBT_OTMon1Item], a
	ld [wBT_OTMon2Item], a
	ld [wBT_OTMon3Item], a

	; Set wBT_OTTrainer as start address to write the following data to
	ld de, wBT_OTTrainer

	ldh a, [hRandomAdd]
	ld b, a
.resample ; loop to find a random trainer
	call Random
	ldh a, [hRandomAdd]
	add b
	ld b, a ; b contains the nr of the trainer
	maskbits BATTLETOWER_NUM_UNIQUE_TRAINERS
	cp BATTLETOWER_NUM_UNIQUE_TRAINERS
	jr nc, .resample
	ld b, a

	ld a, BANK(sBTTrainers)
	call OpenSRAM

	ld c, BATTLETOWER_STREAK_LENGTH
	ld hl, sBTTrainers
.next_trainer
	ld a, [hli]
	cp b
	jr z, .resample
	dec c
	jr nz, .next_trainer ; c <= 7  initialise all 7 trainers?

	ld hl, sBTTrainers
	ld a, [sNrOfBeatenBattleTowerTrainers]
	ld c, a
	ld a, b
	ld b, 0
	add hl, bc
	ld [hl], a

	call CloseSRAM

	push af
; Copy name (10 bytes) and class (1 byte) of trainer
	ld hl, BattleTowerTrainers
	ld bc, NAME_LENGTH
	call AddNTimes
	ld bc, NAME_LENGTH
	call CopyBytes

	call LoadRandomBattleTowerMon
	pop af

	ld hl, BattleTowerTrainerData
	ld bc, BATTLETOWER_TRAINERDATALENGTH
	call AddNTimes
	ld bc, BATTLETOWER_TRAINERDATALENGTH
.copy_bt_trainer_data_loop
	ld a, BANK(BattleTowerTrainerData)
	call GetFarByte
	ld [de], a
	inc hl
	inc de
	dec bc
	ld a, b
	or c
	jr nz, .copy_bt_trainer_data_loop

	pop af
	ldh [rWBK], a

	ret

LoadRandomBattleTowerMon:
	ld c, BATTLETOWER_PARTY_LENGTH
.loop
	push bc
	ld a, BANK(sBTMonOfTrainers)
	call OpenSRAM

.FindARandomBattleTowerMon:
	; From Which LevelGroup are the mon loaded
	; a = 1..10
	ld a, [wBTChoiceOfLvlGroup]
	dec a
	ld hl, BattleTowerMons
	ld bc, BATTLETOWER_NUM_UNIQUE_MON * BATTLETOWER_MON_STRUCT_LENGTH
	call AddNTimes

	ldh a, [hRandomAdd]
	ld b, a
.resample
	call Random
	ldh a, [hRandomAdd]
	add b
	ld b, a
	maskbits BATTLETOWER_NUM_UNIQUE_MON
	cp BATTLETOWER_NUM_UNIQUE_MON
	jr nc, .resample
	; in register 'a' is the chosen mon of the LevelGroup

	; Check if mon was already loaded before
	; Check current and the 2 previous teams
	; includes check if item is double at the current team
	ld bc, BATTLETOWER_MON_STRUCT_LENGTH
	call AddNTimes
	push de
	push hl
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a ; de = species index
	ld c, [hl] ; item
	ld h, d
	ld l, e
	get_species_id
	ld b, a
for n, 1, BATTLETOWER_PARTY_LENGTH + 1
	ld a, [wBT_OTMon{d:n}]
	cp b
	jr z, .taken
	ld a, [wBT_OTMon{d:n}Item]
	cp c
	jr z, .taken
endr
	ld hl, sBTMonPrevTrainer1
	ld b, BATTLETOWER_PARTY_LENGTH * 2
.check_previous
	ld a, [hli]
	cp e
	ld a, [hli]
	jr nz, .different
	cp d
	jr z, .taken
.different
	dec b
	jr nz, .check_previous
	pop hl
	pop de
	jr .copy

.taken
	pop hl
	pop de
	jr .FindARandomBattleTowerMon

.copy
	; Copy only the compact fields into the already-zeroed OT party mon.
	; ID, EXP, PP, status, caught data and stored stats stay zero; PP and
	; stats are derived when the Battle Tower battle loads.
	ld a, [hli]
	push hl
	ld h, [hl]
	ld l, a
	get_species_id
	pop hl
	inc hl
	ld [de], a ; species
	inc de
	ld a, [hli]
	ld [de], a ; item
	inc de

	ld b, NUM_MOVES
.copy_moves
	ld a, [hli]
	push hl
	ld h, [hl]
	ld l, a
	get_move_id
	pop hl
	inc hl
	ld [de], a
	inc de
	dec b
	jr nz, .copy_moves

	rept MON_EVS - (MON_MOVES + NUM_MOVES)
	inc de ; ID and EXP
	endr
	ld b, NUM_STATS
.copy_evs
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copy_evs

	rept MON_DVS - (MON_EVS + NUM_STATS)
	inc de ; caught ball and level
	endr
	ld b, NUM_STATS / 2
.copy_dvs
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copy_dvs

	ld b, 2
.copy_personality
	ld a, [hli]
	ld [de], a
	inc de
	dec b
	jr nz, .copy_personality

	rept MON_HAPPINESS - (MON_PERSONALITY + 2)
	inc de ; PP
	endr
	ld a, [hli]
	ld [de], a ; happiness
	inc de

	rept MON_LEVEL - (MON_HAPPINESS + 1)
	inc de ; Pokerus and caught data
	endr
	ld a, [hli]
	ld [de], a ; level
	inc de

	; hl already points at the next compact row. Advance only de to
	; the next NICKNAMED_MON_STRUCT_LENGTH destination block.
	ld bc, NICKNAMED_MON_STRUCT_LENGTH - (MON_LEVEL + 1)
	push hl
	ld h, d
	ld l, e
	add hl, bc
	ld d, h
	ld e, l
	pop hl

	ld a, [wNamedObjectIndex]
	push af
	push de
	push hl ; preserve the source pointer to the next compact row
	ld hl, -NICKNAMED_MON_STRUCT_LENGTH
	add hl, de
	ld a, [hl]
	ld [wNamedObjectIndex], a
	ld bc, PARTYMON_STRUCT_LENGTH
	add hl, bc
	push hl
	call GetPokemonName
	ld h, d
	ld l, e
	pop de
	ld bc, MON_NAME_LENGTH
	call CopyBytes

	pop hl ; restore the source pointer to the next compact row
	pop de
	pop af
	ld [wNamedObjectIndex], a
	pop bc
	dec c
	jp nz, .loop

	ld hl, sBTMonPrevTrainer1
	ld de, sBTMonPrevPrevTrainer1
	ld bc, BATTLETOWER_PARTY_LENGTH * 2
	call CopyBytes
	ld de, sBTMonPrevTrainer1
	ld a, [wBT_OTMon1]
	call .StoreIndex
	ld a, [wBT_OTMon2]
	call .StoreIndex
	ld a, [wBT_OTMon3]
	call .StoreIndex
	jmp CloseSRAM

.StoreIndex:
	get_species_index
	ld a, l
	ld [de], a
	inc de
	ld a, h
	ld [de], a
	inc de
	ret

INCLUDE "data/battle_tower/classes.asm"

INCLUDE "data/battle_tower/parties.asm"
