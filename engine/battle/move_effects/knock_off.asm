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

; The party is restored after a link battle, and the other game sees no item there.
	ldh a, [hLinkMode]
	and a
	jr z, .keep_item
	ld a, MON_ITEM
	call BattlePartyAttr
	ld [hl], 0
	jr .player_done

.keep_item
; The player's item stays in the party struct, so it's back after the battle.
; Mark it so that InitBattleMon doesn't bring it back before then.
	ld a, [wCurBattleMon]
	call GetItemFlag
	ld hl, wKnockedOffItems
	or [hl]
	ld [hl], a
.player_done
	ld hl, wPlayerSubStatus5
	jr .check_choice_item

.enemy_lost_item
	push hl
	ld a, [wCurOTMon]
	call GetItemFlag
	ld hl, wStolenItems
	and [hl]
	jr z, .not_stolen
; The player's stolen item stays there too. See PickUpStolenItems.
	ld hl, wEnemyKnockedOffItems
	or [hl]
	ld [hl], a
	jr .enemy_done

.not_stolen
	ld a, MON_ITEM
	call OTPartyAttr
	ld [hl], 0
.enemy_done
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

	call UpdateMachoBraceSpeed
	call GetItemName
	ld hl, KnockedOffText
	jmp StdBattleTextbox

UpdateMachoBraceSpeed:
; If the item that was taken is a Macho Brace, work out both sides' stats again.
	ld a, [wNamedObjectIndex]
	cp MACHO_BRACE
	ret nz
	call .other_side
.other_side
	ldh a, [hBattleTurn]
	xor 1
	ldh [hBattleTurn], a
	farjp CalcUserStats

GetItemFlag:
; Return the bit for party member a, as used in wKnockedOffItems.
; Clobbers b.
	ld b, a
	inc b
	xor a
	scf
.loop
	rla
	dec b
	jr nz, .loop
	ret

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
