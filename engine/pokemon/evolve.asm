EvolvePokemon:
	ld hl, wEvolvableFlags
	xor a
	ld [hl], a
	ldh a, [hCurPartyMon]
	ld c, a
	ld b, SET_FLAG
	call EvoFlagAction
EvolveAfterBattle:
	xor a
	ld [wMonTriedToEvolve], a
	dec a
	ldh [hCurPartyMon], a
	push hl
	push bc
	push de
	ld hl, wPartyCount

	push hl

EvolveAfterBattle_MasterLoop:
	ld hl, hCurPartyMon
	inc [hl]

	pop hl

	inc hl
	ld a, [hl]
	cp $ff
	jp z, .ReturnToMap

	ld [wEvolutionOldSpecies], a

	push hl
	ldh a, [hCurPartyMon]
	ld c, a
	ld hl, wEvolvableFlags
	ld b, CHECK_FLAG
	call EvoFlagAction
	ld a, c
	and a
	jp z, EvolveAfterBattle_MasterLoop

	ld a, [wEvolutionOldSpecies]
	call GetSpeciesEvolutions

	push hl
	xor a
	ldh [hMonType], a
	predef CopyMonToTempMon
	pop hl

.loop
	ld a, [hli]
	and a
	jr z, EvolveAfterBattle_MasterLoop

	ld b, a

	cp EVOLVE_TRADE
	jp z, .trade

	ldh a, [hLinkMode]
	and a
	jp nz, .skip_method

	ld a, b
	cp EVOLVE_ITEM
	jp z, .item

	ld a, [wForceEvolution]
	and a
	jp nz, .skip_method

	ld a, b
	cp EVOLVE_LEVEL
	jp z, .level

	cp EVOLVE_HAPPINESS
	jr z, .happiness
	
	cp EVOLVE_HELD_LEVEL
	jp z, .held

	cp EVOLVE_MOVE
	jp z, .move

	cp EVOLVE_HELD_TIME
	jr z, .held_time

; EVOLVE_STAT
	ld a, [wTempMonLevel]
	cp [hl]
	jp c, .dont_evolve_1

	call IsMonHoldingEverstone
	jp z, .dont_evolve_1

	push hl
	ld de, wTempMonAttack
	ld hl, wTempMonDefense
	ld c, 2
	call CompareBytes
	ld a, ATK_EQ_DEF
	jr z, .got_tyrogue_evo
	ld a, ATK_LT_DEF
	jr c, .got_tyrogue_evo
	ld a, ATK_GT_DEF
.got_tyrogue_evo
	pop hl

	inc hl
	cp [hl]
	jp nz, .dont_evolve_2

	inc hl
	jp .proceed

.held_time
; The item can be an Everstone, so there is no check for one.
	ld a, [wTempMonItem]
	cp [hl]
	jp nz, .dont_evolve_1
	inc hl
	jr .check_time

.happiness
	ld a, [wTempMonHappiness]
	cp HAPPINESS_TO_EVOLVE
	jp c, .dont_evolve_2

	call IsMonHoldingEverstone
	jp z, .dont_evolve_2

.check_time
	ld a, [hli]
	cp TR_ANYTIME
	jp z, .proceed
	cp TR_MORNDAY
	jr z, .happiness_daylight

; TR_NITE
	ld a, [wTimeOfDay]
	cp NITE_F
	jp nz, .dont_evolve_3
	jp .proceed

.happiness_daylight
	ld a, [wTimeOfDay]
	cp NITE_F
	jp z, .dont_evolve_3
	jp .proceed

.trade
	ldh a, [hLinkMode]
	and a
	jp z, .dont_evolve_2

	call IsMonHoldingEverstone
	jp z, .dont_evolve_2

	ld a, [hli]
	ld b, a
	inc a
	jr z, .proceed

	ldh a, [hLinkMode]
; always check evolution

	ld a, [wTempMonItem]
	cp b
	jp nz, .dont_evolve_3

	xor a
	ld [wTempMonItem], a
	jr .proceed

.item
	ld a, [hli]
	ld b, a
	ldh a, [hCurItem]
	cp b
	jp nz, .dont_evolve_3

	ld a, [wForceEvolution]
	and a
	jp z, .dont_evolve_3
	ldh a, [hLinkMode]
	and a
	jp nz, .dont_evolve_3
	jr .proceed

.move
	ld a, [hli]
	push hl
	ld h, [hl]
	ld l, a
	get_move_id
	ld b, a
	ld hl, wTempMonMoves
rept NUM_MOVES
	ld a, [hli]
	cp b
	jr z, .move_proceed
endr
	pop hl
	inc hl
	jp .dont_evolve_3

.move_proceed
	pop hl
	inc hl
	jr .check_everstone

.held
	push hl
	ldh a, [hCurPartyMon]
	ld hl, wPartyMon1Item
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld a, [hl]
	ld b, a
	pop hl
	ld a, [hli]
	cp b
	jp nz, .dont_evolve_2

.level
	ld a, [hli]
	ld b, a
	ld a, [wTempMonLevel]
	cp b
	jp c, .dont_evolve_3
.check_everstone
	call IsMonHoldingEverstone
	jp z, .dont_evolve_3

.proceed
	ld a, [wTempMonLevel]
	ldh [hCurPartyLevel], a
	ld a, $1
	ld [wMonTriedToEvolve], a

	push hl

	ld a, [hli]
	ld h, [hl]
	ld l, a
	get_species_id
	ld [wEvolutionNewSpecies], a
	ldh a, [hCurPartyMon]
	ld hl, wPartyMonNicknames
	call GetNickname
	call CopyName1
	ld hl, EvolvingText
	call PrintText

	ld c, 50
	call DelayFrames

	xor a
	ldh [hBGMapMode], a
	hlcoord 0, 0
	lb bc, 12, 20
	call ClearBox

	ld a, $1
	ldh [hBGMapMode], a
	call ClearSprites

	farcall EvolutionAnimation

	push af
	call ClearSprites
	pop af
	jp c, CancelEvolution

	ld hl, CongratulationsYourPokemonText
	call PrintText

	pop hl

	ld a, [hli]
	ld h, [hl]
	ld l, a
	get_species_id
	ldh [hCurSpecies], a
	ld [wTempMonSpecies], a
	ld [wEvolutionNewSpecies], a
	ld [wNamedObjectIndex], a
	call GetPokemonName

	push hl
	ld hl, EvolvedIntoText
	call PrintTextboxText

	ld de, MUSIC_NONE
	call PlayMusic
	ld de, SFX_CAUGHT_MON
	call PlaySFX
	call WaitSFX

	ld c, 40
	call DelayFrames

	call ClearTilemap
	call UpdateSpeciesNameIfNotNicknamed
	call GetBaseData

	ld hl, wTempMonExp + 2
	ld de, wTempMonMaxHP
	ld b, TRUE
	predef CalcMonStats

	ldh a, [hCurPartyMon]
	ld hl, wPartyMons
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld e, l
	ld d, h
	ld bc, MON_MAXHP
	add hl, bc
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ld hl, wTempMonMaxHP + 1
	ld a, [hld]
	sub c
	ld c, a
	ld a, [hl]
	sbc b
	ld b, a
	ld hl, wTempMonHP + 1
	ld a, [hl]
	add c
	ld [hld], a
	ld a, [hl]
	adc b
	ld [hl], a

	ld hl, wTempMonSpecies
	ld bc, PARTYMON_STRUCT_LENGTH
	call CopyBytes

	ldh a, [hCurSpecies]
	ld [wTempSpecies], a
	xor a
	ldh [hMonType], a
	call LearnEvolutionMove
	newfarcall LearnLevelMoves
	ld a, [wTempSpecies]
	call SetSeenAndCaughtMon

	ld a, [wTempSpecies]
	cp_species UNOWN
	jr nz, .skip_unown

	ld hl, wTempMonDVs
	predef GetUnownLetter
	callfar UpdateUnownDex

.skip_unown
	pop de
	pop hl
	ld a, [wTempMonSpecies]
	ld [hl], a
	push hl
	ld l, e
	ld h, d
	jp EvolveAfterBattle_MasterLoop

.skip_method
	ld a, b
	call SkipEvolutionParameters
	jr .dont_evolve_3

.dont_evolve_1
	inc hl
.dont_evolve_2
	inc hl
.dont_evolve_3
	inc hl
	inc hl
	jp .loop

.UnusedReturnToMap: ; unreferenced
	pop hl
.ReturnToMap:
	pop de
	pop bc
	pop hl
	ldh a, [hLinkMode]
	and a
	ret nz
	ld a, [wBattleMode]
	and a
	ret nz
	ld a, [wMonTriedToEvolve]
	and a
	call nz, RestartMapMusic
	ret
	
LearnEvolutionMove:
	ld a, [wTempSpecies]
	ldh [hCurPartySpecies], a
	get_species_index
	ld b, h
	ld c, l
	ld hl, EvolutionMoves - 2
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	or h
	ret z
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
	ret z
	dec b
	jr nz, .check_move

	ld a, d
	ld [wPutativeTMHMMove], a
	ld [wNamedObjectIndex], a
	call GetMoveName
	call CopyName1
	predef LearnMove
	ldh a, [hCurPartySpecies]
	ld [wTempSpecies], a
	ret

UpdateSpeciesNameIfNotNicknamed:
	ldh a, [hCurSpecies]
	push af
	ld a, [wBaseDexNo]
	ld [wNamedObjectIndex], a
	call GetPokemonName
	pop af
	ldh [hCurSpecies], a
	ld hl, wStringBuffer1
	ld de, wStringBuffer2
.loop
	ld a, [de]
	inc de
	cp [hl]
	inc hl
	ret nz
	cp '@'
	jr nz, .loop

	ldh a, [hCurPartyMon]
	ld bc, MON_NAME_LENGTH
	ld hl, wPartyMonNicknames
	call AddNTimes
	push hl
	ldh a, [hCurSpecies]
	ld [wNamedObjectIndex], a
	call GetPokemonName
	ld hl, wStringBuffer1
	pop de
	ld bc, MON_NAME_LENGTH
	jp CopyBytes

CancelEvolution:
	ld hl, StoppedEvolvingText
	call PrintText
	call ClearTilemap
	pop hl
	jp EvolveAfterBattle_MasterLoop

IsMonHoldingEverstone:
	push hl
	ldh a, [hCurPartyMon]
	ld hl, wPartyMon1Item
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld a, [hl]
	cp EVERSTONE
	pop hl
	ret

CongratulationsYourPokemonText:
	text_far _CongratulationsYourPokemonText
	text_end

EvolvedIntoText:
	text_far _EvolvedIntoText
	text_end

StoppedEvolvingText:
	text_far _StoppedEvolvingText
	text_end

EvolvingText:
	text_far _EvolvingText
	text_end

EvoFlagAction:
	push de
	ld d, $0
	predef SmallFarFlagAction
	pop de
	ret

GetPreEvolution:
; Find the first mon to evolve into hCurPartySpecies.

; Return carry and the new species in hCurPartySpecies
; if a pre-evolution is found.

	push de
	ldh a, [hCurPartySpecies]
	get_species_index
	ld d, h
	ld e, l
	ld bc, 0
.loop ; For each Pokemon...
	ld hl, EvosAttacksPointers
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
.loop2 ; For each evolution...
	ld a, [hli]
	and a
	jr z, .no_evolve ; If we jump, this Pokemon does not evolve into hCurPartySpecies.
	call SkipEvolutionParameters
	ld a, [hli]
	cp e
	ld a, [hli]
	jr nz, .loop2
	cp d
	jr nz, .loop2

; found
	ld h, b
	ld l, c
	inc hl
	get_species_id
	ldh [hCurPartySpecies], a
	pop de
	scf
	ret

.no_evolve
	inc bc
	ld a, c
	sub LOW(NUM_POKEMON)
	ld a, b
	sbc HIGH(NUM_POKEMON)
	jr c, .loop
	pop de
	and a
	ret

GetSpeciesEvolutions::
; in: a = species ID
; out: hl = its evolutions, in this bank
; clobbers af
	push bc
	get_species_index
	ld b, h
	ld c, l
	ld hl, EvosAttacksPointers - 2
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop bc
	ret

GetSpeciesLearnset::
; in: a = species ID
; out: hl = its learnset, in the bank now in [wLearnsetBank]
; clobbers af
	call GetSpeciesEvolutions
.loop
	ld a, [hli]
	and a
	jr z, .done
	call SkipEvolutionParameters
	inc hl
	inc hl
	jr .loop

.done
; a pointer to the learnset follows the evolutions
	ld a, [hli]
	ld h, [hl]
	ld l, a
	bit 7, h ; set if it is in the second bank
	ld a, BANK("Learnsets")
	jr z, .got_bank
	res 7, h
	ld a, BANK("Learnsets 2")
.got_bank
	ld [wLearnsetBank], a
	ret

SkipEvolutionParameters:
; in: a = EVOLVE_* method, hl = what follows it
; out: hl = the species it evolves into
	inc hl
	cp EVOLVE_STAT ; the first one with an extra byte
	ret c
	inc hl
	ret

CanEvolveWithItem::
; in: a = species ID, c = item
; out: carry if using the item on it makes it evolve
; clobbers a
	push hl
	push bc
	call GetSpeciesEvolutions
.loop
	ld a, [hli]
	and a
	jr z, .done
	ld b, a
	cp EVOLVE_ITEM
	jr nz, .next
	ld a, [hl]
	cp c
	jr z, .yes
	ld a, b
.next
	call SkipEvolutionParameters
	inc hl
	inc hl
	jr .loop
.yes
	scf
.done
	pop bc
	pop hl
	ret
