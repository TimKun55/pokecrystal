DEF MANIA_OT_ID EQU 00518

GiveShuckle:
; Adding to the party.
	xor a ; PARTYMON
	ldh [hMonType], a

; Level 30 Shuckle.
	load_species_id SHUCKLE
	ldh [hCurPartySpecies], a
	ld a, 30
	ldh [hCurPartyLevel], a

	predef TryAddMonToParty
	jr nc, .NotGiven

; Caught data.
	ld b, CAUGHT_BY_UNKNOWN
	ld c, MON_GIFT
	farcall SetGiftPartyMonCaughtData

; Holding a Berry Juice.
	ld bc, PARTYMON_STRUCT_LENGTH
	ld a, [wPartyCount]
	dec a
	push af
	push bc
	ld hl, wPartyMon1Item
	call AddNTimes
	ld [hl], BERRY_JUICE
	pop bc
	pop af

; OT ID.
	ld hl, wPartyMon1ID
	call AddNTimes
	ld a, HIGH(MANIA_OT_ID)
	ld [hli], a
	ld [hl], LOW(MANIA_OT_ID)

; Nickname.
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMonNicknames
	call SkipNames
	ld de, SpecialShuckleNickname
	call CopyName2

; OT.
	ld a, [wPartyCount]
	dec a
	ld hl, wPartyMonOTs
	call SkipNames
	ld de, SpecialShuckleOT
	call CopyName2

; Engine flag for this event.
	ld hl, wDailyFlags1
	set DAILYFLAGS1_GOT_SHUCKIE_TODAY_F, [hl]
	ld a, 1
	ldh [hScriptVar], a
	ret

.NotGiven:
	xor a
	ldh [hScriptVar], a
	ret

SpecialShuckleOT:
	db "Mania@"

SpecialShuckleNickname:
	db "Shuckie@"

ReturnShuckie:
	farcall SelectMonFromParty
	jr c, .refused

	ldh a, [hCurPartySpecies]
	cp_species SHUCKLE
	jr nz, .DontReturn

	ldh a, [hCurPartyMon]
	ld hl, wPartyMon1ID
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes

; OT ID
	ld a, [hli]
	cp HIGH(MANIA_OT_ID)
	jr nz, .DontReturn
	ld a, [hl]
	cp LOW(MANIA_OT_ID)
	jr nz, .DontReturn

; OT
	ldh a, [hCurPartyMon]
	ld hl, wPartyMonOTs
	call SkipNames
	ld de, SpecialShuckleOT
.CheckOT:
	ld a, [de]
	cp [hl]
	jr nz, .DontReturn
	cp '@'
	jr z, .done
	inc de
	inc hl
	jr .CheckOT

.done
	farcall CheckCurPartyMonFainted
	jr c, .fainted
	ldh a, [hCurPartyMon]
	ld hl, wPartyMon1Happiness
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld a, [hl]
	cp 150
	ld a, SHUCKIE_HAPPY
	jr nc, .HappyToStayWithYou
	xor a ; REMOVE_PARTY
	ld [wPokemonWithdrawDepositParameter], a
	callfar RemoveMonFromParty
	ld a, SHUCKIE_RETURNED
.HappyToStayWithYou:
	ldh [hScriptVar], a
	ret

.refused
	ld a, SHUCKIE_REFUSED
	ldh [hScriptVar], a
	ret

.DontReturn:
	xor a ; SHUCKIE_WRONG_MON
	ldh [hScriptVar], a
	ret

.fainted
	ld a, SHUCKIE_FAINTED
	ldh [hScriptVar], a
	ret
