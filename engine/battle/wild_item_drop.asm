HandleWildItemDrop:
; After a won battle, pick up the item held by a wild Pokemon that was knocked out.
; Stolen and consumed items have already been cleared from wEnemyMonItem.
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
	ret z

	ldh [hCurItem], a
	ld [wNamedObjectIndex], a
	call GetItemName
	ld hl, .DroppedItemText
	call BattleTextbox

	ld a, 1
	ld [wItemQuantityChange], a
	ld hl, wNumItems
	call ReceiveItem
	ld hl, .PickedUpItemText
	jr c, .print
	ld hl, .NoRoomText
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

.PickedUpItemText:
	text "<PLAYER> picked up"
	line "the @"
	text_ram wStringBuffer1
	text "!@"
	sound_item
	text_promptbutton
	text_end

.NoRoomText:
	text "But there's no"
	line "room for it in"
	cont "the bag!"
	prompt
