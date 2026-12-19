HyperTrain:
; Mr. Hyper's training. hScriptVar in: FALSE = Bottle Cap (one stat of the
; player's choice), TRUE = Gold Bottle Cap (every stat not yet at 15).
; hScriptVar out: TRUE if a stat was trained, FALSE if cancelled or refused.
	ldh a, [hScriptVar]
	push af
	farcall SelectMonFromParty
	jr nc, .chose_mon
	pop af
	jr .cancel

.pop_refuse
	pop af
.refuse
	call PrintText
.cancel
	xor a ; FALSE
	ldh [hScriptVar], a
	ret

.chose_mon
	ldh a, [hCurPartySpecies]
	cp EGG
	ld hl, .EggText
	jr z, .pop_refuse
	call GetCurNickname
	pop af
	and a
	jr nz, .gold

	ld a, 1 ; cursor on HP
.choose_stat
	push af
	ld hl, .WhichStatText
	call PrintText
	ld hl, .MenuHeader
	call LoadMenuHeader
	pop af
	ld [wMenuCursorPosition], a
	call _2DMenu
	push af
	call CloseWindow
	pop af
	jr c, .cancel
	; column 1 is HP/Atk/Def, column 2 is Spe/SAt/SDf
	ld a, [wMenuCursorY]
	ld c, a
	ld a, [wMenuCursorX]
	ld e, a
	dec a
	ld a, c
	jr z, .got_stat
	add STAT_SPD - STAT_HP
.got_stat
	ld b, a
	; e = cursor position, (row - 1) * 2 + column
	ld a, c
	add a
	add e
	sub 2
	ld e, a
	ld c, b
	call .GetDVBlock
	call IsStatMaxed
	jr nz, .train_one
	; already at its peak: say so and pick again
	ld a, e
	push af
	ld hl, .AlreadyMaxedText
	call PrintText
	pop af
	jr .choose_stat

.train_one
	call SetHyperTrainingFlag
	jr .trained

.gold
	call .GetDVBlock
	ld e, 0 ; stats trained
	ld c, STAT_HP
.gold_loop
	call IsStatMaxed
	jr z, .gold_next
	call SetHyperTrainingFlag
	inc e
.gold_next
	inc c
	ld a, c
	cp STAT_SDEF + 1
	jr nz, .gold_loop
	ld a, e
	and a
	ld hl, .AllMaxedText
	jr z, .refuse

.trained
	call RecalcHyperTrainedStats
	ld a, TRUE
	ldh [hScriptVar], a
	ret

.GetDVBlock:
	ld a, MON_DVS
	jmp GetPartyParamLocation

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 4, SCREEN_WIDTH - 1, 11
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR | STATICMENU_WRAP ; flags
	dn 3, 2 ; rows, columns
	db 9 ; spacing
	dba .Strings
	dbw BANK(@), NULL

.Strings:
	db "HP@"
	db "Speed@"
	db "Attack@"
	db "Sp.Atk@"
	db "Defense@"
	db "Sp.Def@"

.WhichStatText:
	text "Train which of"
	line "@"
	text_ram wStringBuffer1
	text "'s stats?"
	done

.EggText:
	text "An Egg? I can't"
	line "train that yet!"
	prompt

.AlreadyMaxedText:
	text "Oh no… @"
	text_ram wStringBuffer1
	text_start
	line "is already at its"
	cont "peak in that stat!"
	prompt

.AllMaxedText:
	text "Oh no… @"
	text_ram wStringBuffer1
	text_start
	line "is already at its"
	cont "peak in every stat!"
	prompt

IsStatMaxed:
; hl = DV block of a party mon, c = stat (STAT_HP to STAT_SDEF).
; Returns z if stat c already counts as 15 (a natural 15 or Hyper Trained).
; Preserves bc, de and hl.
	call GetDVForStat
	call ApplyHyperTraining
	cp $f
	ret

GetDVForStat:
; hl = DV block, c = stat (STAT_HP to STAT_SDEF). Returns a = DV.
; Layout: HP/Atk, Def/Spe, SAt/SDf, high nibble first. Preserves bc, de and hl.
	push hl
	ld a, c
	dec a
	srl a ; a = byte, carry = low nibble
	push af
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	pop af
	ld a, [hl]
	jr c, .low
	swap a
.low
	and $f
	pop hl
	ret

SetHyperTrainingFlag:
; hl = DV block of a box or party struct, c = stat (STAT_HP to STAT_SDEF).
; Preserves bc, de and hl.
	push hl
	push bc
	push hl
	ld b, 0
	ld hl, .Bits - 2
	add hl, bc
	add hl, bc
	ld a, [hli] ; offset from the DV block
	ld b, [hl]  ; flag bit
	pop hl
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	ld a, [hl]
	or b
	ld [hl], a
	pop bc
	pop hl
	ret

.Bits:
	db MON_NATURE - MON_DVS,     %01000000 ; HP
	db MON_NATURE - MON_DVS,     %00100000 ; Atk
	db MON_FORM - MON_DVS,       %01000000 ; Def
	db MON_FORM - MON_DVS,       %00100000 ; Spe
	db MON_CAUGHTTIME - MON_DVS, %00000010 ; Sp.Atk
	db MON_CAUGHTTIME - MON_DVS, %00000001 ; Sp.Def
	assert @ - .Bits == NUM_STATS * 2

RecalcHyperTrainedStats:
; Recalculate party mon hCurPartyMon's stats, raising its current HP by the
; Max HP gained. A fainted mon stays fainted.
	ld a, MON_SPECIES
	call GetPartyParamLocation
	ld a, [hl]
	ldh [hCurSpecies], a
	call GetBaseData
	ld a, MON_LEVEL
	call GetPartyParamLocation
	ld a, [hl]
	ldh [hCurPartyLevel], a
	ld a, MON_MAXHP
	call GetPartyParamLocation
	ld b, [hl]
	inc hl
	ld c, [hl]
	dec hl
	push bc ; old Max HP
	ld d, h
	ld e, l
	ld a, MON_EVS - 1
	call GetPartyParamLocation
	ld b, TRUE
	call CalcMonStats
	pop bc
	ld a, MON_HP
	call GetPartyParamLocation
	ld a, [hli]
	or [hl]
	ret z
	inc hl
	ld a, [hli]
	ld d, a
	ld a, [hl] ; de = new Max HP
	sub c
	ld c, a
	ld a, d
	sbc b
	ld b, a ; bc = Max HP gained
	dec hl
	dec hl ; low byte of HP
	ld a, [hl]
	add c
	ld [hld], a
	ld a, [hl]
	adc b
	ld [hl], a
	ret
