_BattleCommand_Thief:
	ldh a, [hBattleTurn]
	and a
	jr nz, .enemy

; The player needs to be able to steal an item.

	call .playeritem
	ld a, [hl]
	and a
	ret nz

; An item that was knocked off is still in the party struct.

	ld a, [de]
	and a
	ret nz

; The enemy needs to have an item to steal.

	call .enemyitem
	ld a, [hl]
	and a
	ret z

; Can't steal mail.

	ld [wNamedObjectIndex], a
	ld d, a
	farcall ItemIsMail
	ret c

	ld a, [wEffectFailed]
	and a
	ret nz

	ldh a, [hLinkMode]
	and a
	jr z, .stealenemyitem

	ld a, [wBattleMode]
	dec a
	ret z

.stealenemyitem
	call .enemyitem
	xor a
	ld [hl], a
	ld [de], a

	call .playeritem
	ld a, [wNamedObjectIndex]
	ld [hl], a
	ld [de], a
	jr .stole

.enemy

; The enemy can't already have an item.

	call .enemyitem
	ld a, [hl]
	and a
	ret nz

; A stolen item that was knocked off is still in the party struct.

	ld a, [wCurOTMon]
	call GetItemFlag
	ld hl, wEnemyKnockedOffItems
	and [hl]
	ret nz

; The player must have an item to steal.

	call .playeritem
	ld a, [hl]
	and a
	ret z

; Can't steal mail!

	ld [wNamedObjectIndex], a
	ld d, a
	farcall ItemIsMail
	ret c

	ld a, [wEffectFailed]
	and a
	ret nz

; If the enemy steals your item, you pick it up after the battle
; if it wasn't used up and the thief was knocked out.

	call .playeritem
	xor a
	ld [hl], a
	ld [de], a

	call .enemyitem
	ld a, [wNamedObjectIndex]
	ld [hl], a
	ld [de], a

; Nothing is kept after a link battle or in the Battle Tower.

	ldh a, [hLinkMode]
	and a
	jr nz, .stole
	ld a, [wInBattleTowerBattle]
	bit 0, a
	jr nz, .stole
	ld a, [wCurOTMon]
	call GetItemFlag
	ld hl, wStolenItems
	or [hl]
	ld [hl], a

.stole
	ld a, [wNamedObjectIndex]
	cp CHOICE_BAND
	jr z, .handle_choice_item
	cp CHOICE_SPECS
	jr nz, .not_choice_item

.handle_choice_item
	ldh a, [hBattleTurn]
	and a
	jr nz, .enemy_stole_player_choice_item

; Player stole enemy's Choice item
	ld hl, wEnemySubStatus5
	res SUBSTATUS_ENCORED, [hl]
	jr .not_choice_item

.enemy_stole_player_choice_item
	ld hl, wPlayerSubStatus5
	res SUBSTATUS_ENCORED, [hl]

.not_choice_item
	call UpdateMachoBraceSpeed
	call GetItemName
	ld hl, StoleText
	jp StdBattleTextbox

.playeritem
	ld a, MON_ITEM
	call BattlePartyAttr
	ld d, h
	ld e, l
	ld hl, wBattleMonItem
	ret

.enemyitem
	ld a, MON_ITEM
	call OTPartyAttr
	ld d, h
	ld e, l
	ld hl, wEnemyMonItem
	ret
