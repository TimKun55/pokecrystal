Script_AbortBugContest:
	checkflag ENGINE_BUG_CONTEST_TIMER
	iffalse .finish
	setflag ENGINE_DAILY_BUG_CONTEST
	special ContestReturnMons
.finish
	end

DEF TMHM_BALL EQU 2 ; hScriptVar from .TryReceiveItem for a TM/HM ball

FindItemInBallScript::
	callasm .TryReceiveItem
	iffalse .no_room
	disappear LAST_TALKED
	opentext
	writetext .FoundItemText
	playsound SFX_ITEM
	pause 60
	ifequal TMHM_BALL, .tmhm
	itemnotify
	closetext
	end

.tmhm
	callasm TMHMNotify
	closetext
	end

.no_room
	opentext
	writetext .FoundItemText
	waitbutton
	writetext .CantCarryItemText
	waitbutton
	closetext
	end

.FoundItemText:
	text_far _FoundItemText
	text_end

.CantCarryItemText:
	text_far _CantCarryItemText
	text_end

.TryReceiveItem:
	xor a
	ldh [hScriptVar], a
	ld a, [wItemBallItemID]
	and a ; NO_ITEM: TM/HM number in the quantity byte (see tmhmball)
	jr z, .tmhm_ball
	ld [wNamedObjectIndex], a
	call GetItemName
	ld hl, wStringBuffer3
	call CopyName2
	ld a, [wItemBallItemID]
	ldh [hCurItem], a
	ld a, [wItemBallQuantity]
	ld [wItemQuantityChange], a
	ld hl, wNumItems
	call ReceiveItem
	ret nc
	ld a, $1
	ldh [hScriptVar], a
	ret

.tmhm_ball
	ld a, [wItemBallQuantity]
	ldh [hCurItem], a ; for TMHMNotify
	ld [wNamedObjectIndex], a
	call ReceiveTMHM
	ld e, STRING_BUFFER_3
	farcall SetTMHMNameAndMove
	ld a, TMHM_BALL
	ldh [hScriptVar], a
	ret
