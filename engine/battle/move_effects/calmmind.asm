BattleCommand_CalmMind:
	ld bc, wPlayerSAtkLevel
	ld a, [hBattleTurn]
	and a
	jr z, .tryraise
	ld bc, wEnemySAtkLevel

.tryraise
; If no stats can be increased, don't.
; Special Attack
	ld a, [bc]
	cp MAX_STAT_LEVEL
	jr c, .raise

; Special Defense
	inc bc
	ld a, [bc]
	cp MAX_STAT_LEVEL
	jr nc, .cantraise

.raise
; Raise Special Attack and Special Defense.

	ld a, $1
	ld [wBattleAnimParam], a
	call AnimateCurrentMove
	call BattleCommand_SpecialAttackUp
	call BattleCommand_StatUpMessage
	call ResetMiss
	call BattleCommand_SpecialDefenseUp
	jp BattleCommand_StatUpMessage

.cantraise
; Can't raise either stat.
	call AnimateFailedMove
	ld hl, StatsCantRiseAnymoreText
	jp StdBattleTextbox