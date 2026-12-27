BattleCommand_CloseCombat:
; Lower the user's Defense and Sp. Def if the move hit.
	ld a, [wAttackMissed]
	and a
	ret nz
	ld a, DEFENSE
	call .lower
	ld a, SP_DEFENSE
.lower
	call LowerStat
	call BattleCommand_SwitchTurn
	call BattleCommand_StatDownMessage
	jmp BattleCommand_SwitchTurn
