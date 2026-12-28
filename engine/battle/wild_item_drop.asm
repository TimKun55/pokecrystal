HandleWildItemDrop:
; After a won battle, pick up the item held by a wild Pokemon that was knocked out.
; Items that the player stole or that were used up are no longer in wEnemyMonItem.
	ld a, [wBattleMode]
	dec a ; WILD_BATTLE
	ret nz
	; A caught Pokemon still has HP, and keeps its item.
	ld hl, wEnemyMonHP
	ld a, [hli]
	or [hl]
	ret nz
	ld a, [wEnemyMonItem]
	and a
	jr nz, .got_item
; It may have stolen the player's item and had it knocked off.
	ld a, [wEnemyKnockedOffItems]
	and a
	ret z
	ld a, [wOTPartyMon1Item]
.got_item

	ldh [hCurItem], a
	ld [wNamedObjectIndex], a
	call GetItemName
	ld hl, .DroppedItemText
	call BattleTextbox

	ld a, 1
	ld [wItemQuantityChange], a
	ld hl, wNumItems
	call ReceiveItem
	ld hl, PickedUpItemText
	jr c, .print
	ld hl, DroppedItemNoRoomText
.print
	jmp BattleTextbox

.DroppedItemText:
	text "Wild @"
	text_ram wEnemyMonNickname
	text_start
	line "dropped its"
	cont "@"
	text_ram wStringBuffer1
	text "!"
	prompt

PickUpStolenItems:
; After a trainer battle, pick up the items that opponents stole from the player.
; Each thief must have been knocked out, with the item not used up or stolen back.
	ld a, [wBattleMode]
	cp TRAINER_BATTLE
	ret nz
	ld c, 0
.loop
	ld a, [wStolenItems]
	and a
	ret z
	srl a
	ld [wStolenItems], a
	push bc
	call c, .check_thief
	pop bc
	inc c
	jr .loop

.check_thief
	ld a, c
	ld hl, wOTPartyMon1HP
	call GetPartyLocation
	ld a, [hli]
	or [hl]
	ret nz
	ld bc, MON_ITEM - (MON_HP + 1)
	add hl, bc
	ld a, [hl]
	and a
	ret z

	ldh [hCurItem], a
	ld [wNamedObjectIndex], a
	call GetItemName
	ld a, 1
	ld [wItemQuantityChange], a
	ld hl, wNumItems
	call ReceiveItem
	ld hl, PickedUpItemText
	jr c, .print
; It was the player's own item, so don't lose it because the bag is full.
	ld hl, wNumPCItems
	call ReceiveItem
	ld hl, .SentToPCText
	jr c, .print
	ld hl, .NoRoomText
.print
	jmp BattleTextbox

.SentToPCText:
	text "The bag is full."

	para "The @"
	text_ram wStringBuffer1
	text_start
	line "was sent to the"
	cont "PC."
	prompt

.NoRoomText:
	text "There's no room"
	line "for the"
	cont "@"
	text_ram wStringBuffer1
	text "!"
	prompt

PickedUpItemText:
	text "<PLAYER> picked up"
	line "the @"
	text_ram wStringBuffer1
	text "!@"
	sound_item
	text_promptbutton
	text_end

DroppedItemNoRoomText:
	text "But there's no"
	line "room for it in"
	cont "the bag!"
	prompt
