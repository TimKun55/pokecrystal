_BattleCommand_GyroBallPower:
; Return a power of 25 * target's Speed / user's Speed in d, from 1 to 150.
; Preserve the stats in bc and the level in e.
	push bc
	push de
	ld hl, wBattleMonSpeed
	ld de, wEnemyMonSpeed
	ldh a, [hBattleTurn]
	and a
	jr z, .got_speeds
	ld hl, wEnemyMonSpeed
	ld de, wBattleMonSpeed
.got_speeds
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ld h, d
	ld l, e
	ld a, [hli]
	ld d, a
	ld e, [hl]

; The divisor is one byte, so scale both Speeds down until the user's fits.
.scale
	ld a, b
	and a
	jr z, .scaled
	srl b
	rr c
	srl d
	rr e
	jr .scale
.scaled
	or c
	jr nz, .not_zero
	inc c
.not_zero

	xor a
	ldh [hMultiplicand + 0], a
	ld a, d
	ldh [hMultiplicand + 1], a
	ld a, e
	ldh [hMultiplicand + 2], a
	ld a, 25
	ldh [hMultiplier], a
	call Multiply
	ld a, c
	ldh [hDivisor], a
	ld b, 4
	call Divide

	ldh a, [hQuotient + 2]
	and a
	jr nz, .max
	ldh a, [hQuotient + 3]
	and a
	jr z, .min
	cp 150
	jr c, .done
.max
	ld a, 150
	jr .done
.min
	inc a
.done
	pop de
	ld d, a
	pop bc
	ret
