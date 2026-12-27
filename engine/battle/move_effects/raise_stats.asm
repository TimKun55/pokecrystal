BattleCommand_RaiseStats:
; Raise each of the stats listed for the move's effect.
	ld a, BATTLE_VARS_MOVE_EFFECT
	call GetBattleVar
	ld hl, .HoneClaws
	cp EFFECT_HONE_CLAWS
	jr z, .got_stats
	ld hl, .DragonDance
	cp EFFECT_DRAGON_DANCE
	jr z, .got_stats
	ld hl, .QuiverDance
.got_stats

	ld de, wPlayerStatLevels
	ldh a, [hBattleTurn]
	and a
	jr z, .got_levels
	ld de, wEnemyStatLevels
.got_levels

; If no stats can be increased, don't.
	push hl
.check_loop
	ld a, [hli]
	cp -1
	jr z, .cantraise
	push hl
	ld l, a
	ld h, 0
	add hl, de
	ld a, [hl]
	pop hl
	cp MAX_STAT_LEVEL
	jr nc, .check_loop

	ld a, $1
	ld [wBattleAnimParam], a
	call AnimateCurrentMove
	pop hl

.raise_loop
	ld a, [hli]
	cp -1
	ret z
	push hl
	ld b, a
	call BattleCommand_StatUp
	call BattleCommand_StatUpMessage
	call ResetMiss
	pop hl
	jr .raise_loop

.cantraise
	pop hl
	call AnimateFailedMove
	ld hl, StatsCantRiseAnymoreText
	jmp StdBattleTextbox

.HoneClaws:
	db ATTACK, ACCURACY, -1
.DragonDance:
	db ATTACK, SPEED, -1
.QuiverDance:
	db SP_ATTACK, SP_DEFENSE, SPEED, -1
