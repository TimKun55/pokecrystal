BattleCommand_Venoshock:
; Double the damage if the opponent is poisoned.
	ld a, BATTLE_VARS_STATUS_OPP
	call GetBattleVar
	bit PSN, a
	ret z
	jr DoubleDamage
