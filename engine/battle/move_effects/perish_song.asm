BattleCommand_PerishSong:
; Fails if both #mon already have a count.
	ld hl, wPlayerPerishCount
	ld de, wEnemyPerishCount
	ld a, [de]
	and a
	jr z, .set_enemy
	ld a, [hl]
	and a
	jmp nz, FailMove
	jr .set_player

.set_enemy
	ld a, 4
	ld [de], a
	ld a, [hl]
	and a
	jr nz, .done
.set_player
	ld [hl], 4

.done
	call AnimateCurrentMove
	ld hl, StartPerishText
	jmp StdBattleTextbox
