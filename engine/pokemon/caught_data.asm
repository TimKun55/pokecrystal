CheckPartyFullAfterContest:
	ld a, [wContestMonSpecies]
	and a
	jp z, .DidntCatchAnything
	ldh [hCurPartySpecies], a
	ldh [hCurSpecies], a
	call GetBaseData
	ld hl, wPartyCount
	ld a, [hl]
	cp PARTY_LENGTH
	jp nc, .TryAddToBox
	inc a
	ld [hl], a
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [wContestMonSpecies]
	ld [hli], a
	ldh [hCurSpecies], a
	ld a, -1
	ld [hl], a
	ld hl, wPartyMon1Species
	ld a, [wPartyCount]
	dec a
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld d, h
	ld e, l
	ld hl, wContestMon
	ld bc, PARTYMON_STRUCT_LENGTH
	call CopyBytes
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMonOTs
	call SkipNames
	ld d, h
	ld e, l
	ld hl, wPlayerName
	call CopyBytes
	ldh a, [hCurPartySpecies]
	ld [wNamedObjectIndex], a
	call GetPokemonName
	ld hl, wStringBuffer1
	ld de, wMonOrItemNameBuffer
	ld bc, MON_NAME_LENGTH
	call CopyBytes
	call GiveANickname_YesNo
	jr c, .Party_SkipNickname
	ld a, [wPartyCount]
	dec a
	ldh [hCurPartyMon], a
	xor a
	ldh [hMonType], a
	ld de, wMonOrItemNameBuffer
	callfar InitNickname

.Party_SkipNickname:
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMonNicknames
	call SkipNames
	ld d, h
	ld e, l
	ld hl, wMonOrItemNameBuffer
	call CopyBytes
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMon1Level
	call GetPartyLocation
	ld a, [hl]
	ldh [hCurPartyLevel], a
	call SetCaughtData
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMon1CaughtLocation
	call GetPartyLocation
	ld a, [hl]
	and CAUGHT_GENDER_MASK
	ld b, LANDMARK_NATIONAL_PARK
	or b
	ld [hl], a
	xor a
	ld [wContestMonSpecies], a
	and a ; BUGCONTEST_CAUGHT_MON
	ldh [hScriptVar], a
	ret

.TryAddToBox:
	newfarcall NewStorageBoxPointer
	jr c, .BoxFull
	push bc
	xor a
	ldh [hCurPartyMon], a
	ld hl, wContestMon
	ld de, wBufferMon
	ld bc, PARTYMON_STRUCT_LENGTH
	call CopyBytes
	ld hl, wPlayerName
	ld de, wBufferMonOT
	ld bc, NAME_LENGTH
	call CopyBytes
	ldh a, [hCurPartySpecies]
	ld [wBufferMonAltSpecies], a
	ld [wNamedObjectIndex], a
	call GetPokemonName
	pop bc
	ld a, b
	ld [wBufferMonBox], a
	ld a, c
	ld [wBufferMonSlot], a
	newfarcall UpdateStorageBoxMonFromTemp
	call GiveANickname_YesNo
	ld hl, wStringBuffer1
	jr c, .Box_SkipNickname
	ld a, BUFFERMON
	ldh [hMonType], a
	ld de, wMonOrItemNameBuffer
	callfar InitNickname
	ld hl, wMonOrItemNameBuffer

.Box_SkipNickname:
	ld de, wBufferMonNickname
	ld bc, MON_NAME_LENGTH
	call CopyBytes
	newfarcall UpdateStorageBoxMonFromTemp

.BoxFull:
	ld a, [wBufferMonLevel]
	ldh [hCurPartyLevel], a
	call SetBoxMonCaughtData
	ld hl, wBufferMonCaughtLocation
	ld a, [hl]
	and CAUGHT_GENDER_MASK
	ld b, LANDMARK_NATIONAL_PARK
	or b
	ld [hl], a
	newfarcall UpdateStorageBoxMonFromTemp
	xor a
	ld [wContestMon], a
	ld a, BUGCONTEST_BOXED_MON
	ldh [hScriptVar], a
	ret

.DidntCatchAnything:
	ld a, BUGCONTEST_NO_CATCH
	ldh [hScriptVar], a
	ret

GiveANickname_YesNo:
	ld hl, CaughtAskNicknameText
	call PrintText
	jp YesNoBox

CaughtAskNicknameText:
	text_far _CaughtAskNicknameText
	text_end

SetCaughtData:
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMon1CaughtBall
	call GetPartyLocation
	call SetCaughtBall
SetBoxmonOrEggmonCaughtData:
	ld de, MON_CAUGHTLEVEL - MON_CAUGHTBALL
	add hl, de
	ldh a, [hCurPartyLevel]
	ld [hl], a
	ld de, MON_CAUGHTDATA - MON_CAUGHTLEVEL
	add hl, de
	ld a, [wTimeOfDay]
	inc a
	rrca
	rrca
	and CAUGHT_TIME_MASK
	ld [hli], a
	call GetCaughtLocationLandmark
	ld b, a
	ld a, [wPlayerGender]
	rrca ; shift bit 0 (PLAYERGENDER_FEMALE_F) to bit 7 (CAUGHT_GENDER_MASK)
	or b
	ld [hl], a
	ret

GetCaughtLocationLandmark:
	ld a, [wMapGroup]
	ld b, a
	ld a, [wMapNumber]
	ld c, a
	cp MAP_POKECENTER_2F
	jr nz, .notPokecenter2F
	ld a, b
	cp GROUP_POKECENTER_2F
	jr nz, .notPokecenter2F

	ld a, [wBackupMapGroup]
	ld b, a
	ld a, [wBackupMapNumber]
	ld c, a
.notPokecenter2F:
	jp GetWorldMapLocation

SetBoxMonCaughtData:
	ld hl, wBufferMonCaughtBall
	call SetCaughtBall
	call SetBoxmonOrEggmonCaughtData
	farjp UpdateStorageBoxMonFromTemp

; givepoke without an OT: the player's own data, but marked as a gift.
SetGivenPartyMonCaughtData:
	call SetCaughtData
	jr MarkCaughtDataGift

SetGivenBoxMonCaughtData:
	ld hl, wBufferMonCaughtBall
	call SetCaughtBall
	call SetBoxmonOrEggmonCaughtData
	call MarkCaughtDataGift
	farjp UpdateStorageBoxMonFromTemp

MarkCaughtDataGift:
; hl points just past the CaughtTime byte.
	dec hl
	ld a, [hl]
	or MON_GIFT
	ld [hl], a
	ret

SetGiftBoxMonCaughtData:
	ld hl, wBufferMonCaughtBall
	call SetGiftMonCaughtData
	farjp UpdateStorageBoxMonFromTemp

SetGiftPartyMonCaughtData:
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMon1CaughtBall
	push bc
	call GetPartyLocation
	pop bc
SetGiftMonCaughtData:
	ld a, CAUGHT_BALL_DEFAULT
	ld [hl], a
	ld de, MON_CAUGHTLEVEL - MON_CAUGHTBALL
	add hl, de
	ldh a, [hCurPartyLevel]
	ld [hl], a
	ld de, MON_CAUGHTDATA - MON_CAUGHTLEVEL
	add hl, de
	ld a, [wTimeOfDay]
	inc a
	rrca
	rrca
	and CAUGHT_TIME_MASK
	or c
	ld [hli], a
	ld a, b
	and CAUGHT_BY_GIRL
	rrca ; bit 0 to bit 7 (CAUGHT_GENDER_MASK)
	ld e, a
	call GetCaughtLocationLandmark
	or e
	ld [hl], a
	ret

SetEggMonCaughtData:
	ldh a, [hCurPartyMon]
	ld hl, wPartyMon1CaughtBall
	call GetPartyLocation
	push hl
	; An egg was not thrown in a ball; hCurItem is whatever the player last
	; had selected in the bag, so it must not be recorded here.
	ld a, CAUGHT_BALL_DEFAULT
	ld [hl], a
	ldh a, [hCurPartyLevel]
	push af
	ld a, CAUGHT_EGG_LEVEL
	ldh [hCurPartyLevel], a
	call SetBoxmonOrEggmonCaughtData
	pop af
	ldh [hCurPartyLevel], a
	pop hl
	ld de, MON_CAUGHTDATA - MON_CAUGHTBALL
	add hl, de
	ld a, [hl]
	or MON_HATCHED
	ld [hl], a
	ret

SetCaughtBall:
; Records hCurItem as the ball the mon was caught with, or CAUGHT_BALL_DEFAULT
; if hCurItem isn't a ball. hl points at the mon's CaughtBall byte.
	ldh a, [hCurItem]
	call NormalizeCaughtBall
	ld [hl], a
	ret

GetCaughtBall:
; hl points at a mon's CaughtBall byte.
; Returns a in a, defaulting to CAUGHT_BALL_DEFAULT if it isn't a ball.
	ld a, [hl]
	jp NormalizeCaughtBall

NormalizeCaughtBall:
; Input: a = a candidate ball item id.
; Output: a = a valid ball item id, or CAUGHT_BALL_DEFAULT if the candidate
; isn't a ball. Also the tail of GetCaughtBall, so `a` must be the raw byte.
; Clobbers b and c, and wItemAttributeValue. Preserves hCurItem.
	ld b, a
	ld c, a
	and a
	jr z, .default ; NO_ITEM
	cp NUM_ITEMS + 1
	jr nc, .default ; past the end of the item table
	ldh a, [hCurItem]
	push af ; hCurItem must survive: callers read it after this (FRIEND_BALL)
	ld a, b
	ldh [hCurItem], a
	ld a, ITEMATTR_POCKET
	newfarcall GetItemAttr ; returns the pocket in a; newfarcall preserves bc
	cp BALL
	jr nz, .not_ball
	ld a, b
	jr .result
.not_ball
	ld a, CAUGHT_BALL_DEFAULT
.result
	ld c, a
	pop af
	ldh [hCurItem], a
	ld a, c
	ret
.default
	ld a, CAUGHT_BALL_DEFAULT
	ret
