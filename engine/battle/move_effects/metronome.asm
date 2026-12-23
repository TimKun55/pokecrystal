BattleCommand_Metronome:
	call ClearLastMove
	call CheckUserIsCharging
	jr nz, .charging

	ld a, [wBattleAnimParam]
	push af
	call BattleCommand_LowerSub
	pop af
	ld [wBattleAnimParam], a

.charging
	call LoadMoveAnim

.GetMove:
	ld b, 0
if HIGH(NUM_ATTACKS)
	assert HIGH(MAX_ATTACKS) == 1
	call BattleRandom
	and 1
	ld b, a
endc
	push bc
	call BattleRandom
	pop bc
	ld c, a

; No invalid moves.
	sub LOW(NUM_ATTACKS + 1)
	ld a, b
	sbc HIGH(NUM_ATTACKS + 1)
	jr nc, .GetMove

; None of the moves in MetronomeExcepts.
	ld h, b
	ld l, c
	get_move_id
	push af
	ld hl, MetronomeExcepts
	call IsMoveInArray
	pop bc
	jr c, .GetMove

; No moves the user already has.
	ld a, b
	call CheckUserMove
	jr z, .GetMove

	ld a, BATTLE_VARS_MOVE
	call GetBattleVarAddr
	ld [hl], b
	call UpdateMoveData
	jp ResetTurn

INCLUDE "data/moves/metronome_exception_moves.asm"
