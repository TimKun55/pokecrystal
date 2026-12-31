CaughtBallItems:
; Caught ball number -> ball item id.
	table_width 1
	db NO_ITEM      ; CAUGHT_BALL_NONE
	db MASTER_BALL  ; CAUGHT_MASTER_BALL
	db ULTRA_BALL   ; CAUGHT_ULTRA_BALL
	db LEVEL_BALL   ; CAUGHT_LEVEL_BALL
	db GREAT_BALL   ; CAUGHT_GREAT_BALL
	db POKE_BALL    ; CAUGHT_POKE_BALL
	db LURE_BALL    ; CAUGHT_LURE_BALL
	db MOON_BALL    ; CAUGHT_MOON_BALL
	db FRIEND_BALL  ; CAUGHT_FRIEND_BALL
	db FAST_BALL    ; CAUGHT_FAST_BALL
	db HEAVY_BALL   ; CAUGHT_HEAVY_BALL
	db LOVE_BALL    ; CAUGHT_LOVE_BALL
	db NET_BALL     ; CAUGHT_NET_BALL
	db DUSK_BALL    ; CAUGHT_DUSK_BALL
	db PREMIER_BALL ; CAUGHT_PREMIER_BALL
	db PARK_BALL    ; CAUGHT_PARK_BALL
	db SAFARI_BALL  ; CAUGHT_SAFARI_BALL
	assert_table_length NUM_CAUGHT_BALLS

CaughtBallItemToNumber::
; a = item id. Returns a = its caught ball number, or CAUGHT_BALL_DEFAULT if
; it isn't a catchable ball. Preserves bc, de and hl.
	push hl
	push bc
	ld b, a
	ld hl, CaughtBallItems + 1
	ld c, CAUGHT_BALL_NONE + 1
.loop
	ld a, [hli]
	cp b
	jr z, .found
	inc c
	ld a, c
	cp NUM_CAUGHT_BALLS
	jr nz, .loop
	ld c, CAUGHT_BALL_DEFAULT
.found
	ld a, c
	pop bc
	pop hl
	ret

CaughtBallNumberToItem::
; a = a CaughtBall byte. Returns a = the ball's item id, or POKE_BALL if it
; holds no valid ball. Preserves bc, de and hl.
	and CAUGHT_BALL_MASK
	jr z, .default
	cp NUM_CAUGHT_BALLS
	jr nc, .default
	push hl
	add LOW(CaughtBallItems)
	ld l, a
	adc HIGH(CaughtBallItems)
	sub l
	ld h, a
	ld a, [hl]
	pop hl
	ret
.default
	ld a, POKE_BALL
	ret
