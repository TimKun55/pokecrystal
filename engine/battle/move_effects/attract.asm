BattleCommand_Attract:
	ld a, [wAttackMissed]
	and a
	jr nz, .failed
	call CheckOppositeGender
	jr c, .failed
	call CheckHiddenOpponent
	jr nz, .failed
	ld a, BATTLE_VARS_SUBSTATUS1_OPP
	call GetBattleVarAddr
	bit SUBSTATUS_IN_LOVE, [hl]
	jr nz, .failed

	set SUBSTATUS_IN_LOVE, [hl]

; Destiny Knot: when its holder falls in love, the Pokémon that caused it
; falls in love too. GetOpponentItem is side-neutral: here it is the target.
	call GetOpponentItem
	ld a, b
	cp HELD_DESTINY_KNOT
	jr nz, .no_destiny_knot
	ld a, BATTLE_VARS_SUBSTATUS1
	call GetBattleVarAddr
	set SUBSTATUS_IN_LOVE, [hl]
.no_destiny_knot

	call AnimateCurrentMove

; 'fell in love!'
	ld hl, FellInLoveText
	jp StdBattleTextbox

.failed
	jp FailMove

CheckOppositeGender:
	ld a, MON_SPECIES
	call BattlePartyAttr
	ld a, [hl]
	ldh [hCurPartySpecies], a

	ld a, [wCurBattleMon]
	ldh [hCurPartyMon], a
	xor a
	ldh [hMonType], a

	farcall GetGender
	jr c, .genderless_samegender

	ld b, 1
	jr nz, .got_gender
	dec b

.got_gender
	push bc
	ld a, [wTempEnemyMonSpecies]
	ldh [hCurPartySpecies], a
	ld hl, wEnemyMonPersonality
	ld a, [wEnemySubStatus5]
	bit SUBSTATUS_TRANSFORMED, a
	jr z, .not_transformed
	ld hl, wEnemyBackupPersonality
.not_transformed
	ld a, [hli]
	ld [wTempMonPersonality], a
	ld a, [hl]
	ld [wTempMonPersonality + 1], a
	ld a, TEMPMON
	ldh [hMonType], a
	farcall GetGender
	pop bc
	jr c, .genderless_samegender

	ld a, 1
	jr nz, .got_enemy_gender
	dec a

.got_enemy_gender
	xor b
	jr z, .genderless_samegender

	and a
	ret

.genderless_samegender
	scf
	ret
