BattleCommand_SuckerPunch:
; Fails unless the opponent is about to use a damaging move.

; Switching and using an item count as going first.
	call CheckOpponentWentFirst
	jr nz, .fail

	ld a, BATTLE_VARS_SUBSTATUS4_OPP
	call GetBattleVar
	bit SUBSTATUS_RECHARGE, a
	jr nz, .fail

	ld hl, wCurEnemyMove
	ldh a, [hBattleTurn]
	and a
	jr z, .got_move
	ld hl, wCurPlayerMove
.got_move
	ld a, [hl]
	and a
	jr z, .fail
	cp CANNOT_MOVE
	jr z, .fail
	ld hl, Moves + MOVE_POWER - MOVE_LENGTH
	call GetMoveAttr
	and a
	ret nz

.fail
	call ResetDamage
	ld a, 1
	ld [wAttackMissed], a
	call FailMove
	jmp EndMoveEffect
