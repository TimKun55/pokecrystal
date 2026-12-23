; Elm's normal phone call, followed by a check of the Movedex once he has
; given it to the player. Each milestone sends one gift to the player's PC.

	const_def
	const ELMGIFTS_ONE_ITEM
	const ELMGIFTS_MANY_ITEMS
	const ELMGIFTS_NONE_SENT
	const ELMGIFTS_SOME_SENT

; scratch space while working out the gifts
DEF ELM_INCOMPLETE_TYPES    EQUS "wStringBuffer5" ; flag_array NUM_TYPES
DEF ELM_MILESTONES_REACHED  EQUS "wStringBuffer5 + 3"
DEF ELM_GIFTS_HELD          EQUS "wStringBuffer5 + 4"
DEF ELM_ITEMS_SENT          EQUS "wStringBuffer5 + 5"
DEF ELM_MOVES_SEEN          EQUS "wStringBuffer5 + 6" ; big-endian
	assert NUM_TYPES <= 3 * 8

DEF NUM_ELM_COUNT_MILESTONES EQU EVENT_ELM_MOVEDEX_NORMAL - EVENT_ELM_MOVEDEX_50
DEF NUM_ELM_MILESTONES       EQU NUM_ELM_COUNT_MILESTONES + NUM_TYPES

ElmPhoneMovedexScript:
	readvar VAR_SPECIALPHONECALL
	ifequal SPECIALCALL_POKERUS, .NoCheck
	checkflag ENGINE_MOVEDEX
	iffalse .NoCheck
	farscall ElmPhoneCalleeScript
	promptbutton
	writetext ElmPhoneAskMovedexText
	yesorno
	iffalse .Declined
	callasm ElmCountMovedex
	writetext ElmPhoneMovedexCountText
	promptbutton
	ifequal 0, .Under50
	ifequal 1, .Over50
	ifequal 2, .Over100
	ifequal 3, .Over150
	ifequal 4, .Over200
	writetext ElmPhoneMovedexAllText
	sjump .Gifts

.Under50:
	writetext ElmPhoneMovedexUnder50Text
	sjump .Gifts

.Over50:
	writetext ElmPhoneMovedex50Text
	sjump .Gifts

.Over100:
	writetext ElmPhoneMovedex100Text
	sjump .Gifts

.Over150:
	writetext ElmPhoneMovedex150Text
	sjump .Gifts

.Over200:
	writetext ElmPhoneMovedex200Text
.Gifts:
	promptbutton
	callasm ElmSendMovedexGifts
	ifequal 0, .NoMilestone
	ifequal 1, .OneMilestone
	writetext ElmPhoneMilestonesText
	sjump .SendGifts

.OneMilestone:
	writetext ElmPhoneMilestoneText
.SendGifts:
	promptbutton
	callasm ElmGetGiftResult
	ifequal ELMGIFTS_NONE_SENT, .NoneSent
	ifequal ELMGIFTS_SOME_SENT, .SomeSent
	ifequal ELMGIFTS_MANY_ITEMS, .ManyItems
	writetext ElmPhoneGiftSentText
	end

.ManyItems:
	writetext ElmPhoneGiftsSentText
	end

.NoneSent:
	writetext ElmPhoneNoRoomText
	end

.SomeSent:
	writetext ElmPhoneSomeRoomText
	end

.NoMilestone:
	callasm ElmCountMovedex
	ifequal 5, .Complete
	writetext ElmPhoneNoMilestoneText
	end

.Complete:
	writetext ElmPhoneMovedexThanksText
	end

.Declined:
	writetext ElmPhoneMovedexDeclinedText
	end

.NoCheck:
	farsjump ElmPhoneCalleeScript

ElmCountMovedex:
; Put the number of moves seen in wStringBuffer3, and return how many of the
; count milestones it reaches in the script variable.
	farcall Movedex_InitSaveData
	call CountSeenMoves
	ld e, 0
	ld hl, ElmMovedexCounts
.loop
	call ElmCompareCount
	jr c, .done
	inc e
	jr .loop
.done
	ld a, e
	ldh [hScriptVar], a
	ld hl, wStringBuffer3
	ld de, ELM_MOVES_SEEN
	ld a, PRINTNUM_LEFTALIGN | 2
	; fallthrough

ElmPrintNumber:
; Print the number at de to the string buffer hl. a = PrintNum's flags and size.
	push af
	push hl
	ld a, '@'
	ld bc, 4
	call ByteFill
	pop hl
	pop bc
	ld c, 3
	jmp PrintNum

ElmCompareCount:
; Return carry if bc is below the word at hl. Moves hl to the next word.
	ld a, c
	sub [hl]
	inc hl
	ld a, b
	sbc [hl]
	inc hl
	ret

CountSeenMoves:
; Return the number of moves seen in bc and ELM_MOVES_SEEN.
	ld hl, wMovedexSeen
	ld b, wMovedexSeenEnd - wMovedexSeen
	call CountSetBits
	ld hl, ELM_MOVES_SEEN
	ld a, b
	ld [hli], a
	ld [hl], c
	ret

ElmMovedexCounts:
	table_width 2
	dw 50
	dw 100
	dw 150
	dw 200
	dw NUM_ATTACKS
	assert_table_length NUM_ELM_COUNT_MILESTONES
	dw -1 ; end

ElmSendMovedexGifts:
; Send a gift for each milestone that hasn't had one. Return the number of
; milestones in the script variable and wStringBuffer4. Gifts that don't fit
; in the PC are held until the next call.
	call CountSeenMoves
	call .FindIncompleteTypes
	xor a
	ld [ELM_MILESTONES_REACHED], a
	ld [ELM_GIFTS_HELD], a
	ld [ELM_ITEMS_SENT], a
	ld c, a
.loop
	push bc
	call .CheckMilestone
	pop bc
	jr nc, .next
	ld b, CHECK_FLAG
	call .GiftFlagAction
	jr nz, .next
	ld hl, ELM_MILESTONES_REACHED
	inc [hl]
	push bc
	call .SendGift
	pop bc
	jr c, .sent
	ld hl, ELM_GIFTS_HELD
	inc [hl]
	jr .next

.sent
	ld b, SET_FLAG
	call .GiftFlagAction
.next
	inc c
	ld a, c
	cp NUM_ELM_MILESTONES
	jr nz, .loop
	ld de, ELM_MILESTONES_REACHED
	ld a, [de]
	ldh [hScriptVar], a
	ld hl, wStringBuffer4
	ld a, PRINTNUM_LEFTALIGN | 1
	jr ElmPrintNumber

.GiftFlagAction:
; Perform action b on the event flag of milestone c. Preserves c.
	push bc
	ld a, b
	ld b, 0
	ld hl, EVENT_ELM_MOVEDEX_50
	add hl, bc
	ld d, h
	ld e, l
	ld b, a
	call EventFlagAction
	pop bc
	ret

.CheckMilestone:
; Return carry if milestone c has been reached.
	ld a, c
	sub NUM_ELM_COUNT_MILESTONES
	jr nc, .type
	ld b, 0
	ld hl, ElmMovedexCounts
	add hl, bc
	add hl, bc
	ld a, [ELM_MOVES_SEEN]
	ld b, a
	ld a, [ELM_MOVES_SEEN + 1]
	ld c, a
	call ElmCompareCount
	ccf
	ret

.type
	ld e, a
	ld d, 0
	ld hl, ELM_INCOMPLETE_TYPES
	ld b, CHECK_FLAG
	call FlagAction
	ret nz ; carry is clear
	scf
	ret

.FindIncompleteTypes:
; Flag each type that has a move that hasn't been seen.
	xor a
	ld hl, ELM_INCOMPLETE_TYPES
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ld hl, Moves + MOVE_TYPE
	ld b, a
	ld c, a
.move_loop
	push hl
	push bc
	ld d, b
	ld e, c
	ld hl, wMovedexSeen
	ld b, CHECK_FLAG
	call FlagAction
	pop bc
	pop hl
	jr nz, .seen
	ld a, BANK(Moves)
	call GetFarByte
	and TYPE_MASK
	push hl
	push bc
	ld e, a
	ld d, 0
	ld hl, ELM_INCOMPLETE_TYPES
	ld b, SET_FLAG
	call FlagAction
	pop bc
	pop hl
.seen
	ld de, MOVE_LENGTH
	add hl, de
	inc bc
	ld a, c
	cp LOW(NUM_ATTACKS)
	jr nz, .move_loop
	ld a, b
	cp HIGH(NUM_ATTACKS)
	jr nz, .move_loop
	ret

.SendGift:
; Send the gift for milestone c to the PC. Return carry if it was sent.
	ld b, 0
	ld hl, ElmMovedexGifts
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
; Each item needs one new slot at most, so nothing is sent unless it all fits.
	ld a, [wNumPCItems]
	add [hl]
	cp MAX_PC_ITEMS + 1
	ret nc
	ld a, [hli]
	ld b, a
	ld a, [ELM_ITEMS_SENT]
	add b
	ld [ELM_ITEMS_SENT], a
.item_loop
	ld a, [hli]
	ldh [hCurItem], a
	ld a, [hli]
	ld [wItemQuantityChange], a
	push hl
	ld hl, wNumPCItems
	call ReceiveItem
	pop hl
	dec b
	jr nz, .item_loop
	scf
	ret

ElmGetGiftResult:
; Return an ELMGIFTS_* constant in the script variable.
	ld a, [ELM_GIFTS_HELD]
	and a
	jr z, .all_sent
	ld hl, ELM_MILESTONES_REACHED
	cp [hl]
	ld a, ELMGIFTS_NONE_SENT
	jr z, .done
	ld a, ELMGIFTS_SOME_SENT
	jr .done

.all_sent
	ld a, [ELM_ITEMS_SENT]
	dec a
	jr z, .done ; ELMGIFTS_ONE_ITEM
	ld a, ELMGIFTS_MANY_ITEMS
.done
	ldh [hScriptVar], a
	ret

INCLUDE "data/events/elm_movedex_gifts.asm"
INCLUDE "data/phone/text/elm_movedex.asm"
