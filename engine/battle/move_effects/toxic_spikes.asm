BattleCommand_ToxicSpikes:
	ld hl, wEnemyScreens
	ldh a, [hBattleTurn]
	and a
	jr z, .got_screens
	ld hl, wPlayerScreens
.got_screens

; The first use poisons, and the second badly poisons.

	bit SCREENS_TOXIC_SPIKES, [hl]
	set SCREENS_TOXIC_SPIKES, [hl]
	jr z, .laid

; Fails if both layers are already down!

	bit SCREENS_TOXIC_SPIKES_2, [hl]
	jmp nz, FailMove
	set SCREENS_TOXIC_SPIKES_2, [hl]

.laid
	call AnimateCurrentMove
	ld hl, ToxicSpikesText
	jmp StdBattleTextbox
