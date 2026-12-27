_BattleCommand_KnockOffBoost:
; 1.5x damage if the target has an item that can be knocked off.
	call GetKnockOffItem
	ret z
	ld hl, wCurDamage
	ld a, [hli]
	ld b, a
	ld c, [hl]
	ld d, b
	ld e, c
	srl b
	rr c
	ld a, c
	add e
	ld c, a
	ld a, b
	adc d
	jr nc, .no_overflow
	ld a, $ff
	ld c, a
.no_overflow
	ld [hl], c
	dec hl
	ld [hl], a
	ret

_BattleCommand_KnockOff:
; effectchance fails if a substitute took the hit.
	ld a, [wAttackMissed]
	ld b, a
	ld a, [wEffectFailed]
	or b
	ret nz

	call GetKnockOffItem
	ret z
	ld [hl], 0
	ld [wNamedObjectIndex], a

	ld hl, wEnemySubStatus5
	ldh a, [hBattleTurn]
	and a
	jr z, .enemy_lost_item

; The player's item stays in the party struct, so it's back after the battle.
; Mark it so that InitBattleMon doesn't bring it back before then.
	ld a, [wCurBattleMon]
	ld c, a
	ld b, 0
	ld hl, .Masks
	add hl, bc
	ld a, [wKnockedOffItems]
	or [hl]
	ld [wKnockedOffItems], a
	ld hl, wPlayerSubStatus5
	jr .check_choice_item

.enemy_lost_item
	push hl
	ld a, MON_ITEM
	call OTPartyAttr
	ld [hl], 0
	pop hl

.check_choice_item
	ld a, [wNamedObjectIndex]
	cp CHOICE_BAND
	jr z, .unlock
	cp CHOICE_SPECS
	jr nz, .not_choice_item
.unlock
	res SUBSTATUS_ENCORED, [hl]
.not_choice_item

	call GetItemName
	ld hl, KnockedOffText
	jmp StdBattleTextbox

.Masks:
	table_width 1
for x, PARTY_LENGTH
	db 1 << x
endr
	assert_table_length PARTY_LENGTH

GetKnockOffItem:
; Return the target's item in a and its address in hl.
; Return z if it has none, or if it's Mail.
	ld hl, wEnemyMonItem
	ldh a, [hBattleTurn]
	and a
	jr z, .got_item
	ld hl, wBattleMonItem
.got_item
	ld a, [hl]
	and a
	ret z
	push hl
	ld d, a
	farcall ItemIsMail
	pop hl
	jr c, .mail
	ld a, [hl]
	and a
	ret

.mail
	xor a
	ret
