CalcMonStats:
; Calculates all 6 Stats of a mon
; b: Take into account EVs if TRUE
; 'c' counts from 1-6 and points with 'wBaseStats' to the base value
; hl is the path to the EVs
; de points to where the final stats will be saved

	ld c, STAT_HP - 1 ; first stat
.loop
	inc c
	call CalcMonStatC
	ldh a, [hMultiplicand + 1]
	ld [de], a
	inc de
	ldh a, [hMultiplicand + 2]
	ld [de], a
	inc de
	ld a, c
	cp STAT_SDEF ; last stat
	jr nz, .loop
	ret

CalcMonStatC:
; 'c' is 1-6 and points to the BaseStat
; 1: HP
; 2: Attack
; 3: Defense
; 4: Speed
; 5: SpAtk
; 6: SpDef
	push hl
	push de
	push bc
	ld a, b
	ld d, a
	push hl
	ld hl, wBaseStats
	dec hl ; has to be decreased, because 'c' begins with 1
	ld b, 0
	add hl, bc
	ld a, [hl]
	ld e, a
	pop hl
	push hl
	ld a, d
	and a
	jr z, .no_stat_exp
	add hl, bc
	ld a, [hl]
	ld b, a

.no_stat_exp
	pop hl
	push bc
	ld bc, MON_DVS - MON_HP_EV + 1
	add hl, bc ; hl points to DV byte 0 (MON_DVS)
	pop bc
	; Extract the DV for this stat (high nibble / low nibble of three bytes).
	; The layout is HP/Atk, Def/Spe, SpAtk/SpDef.
	; Save the DV-base pointer so the nature lookup below can reuse it.
	push hl
	ld a, c
	cp STAT_HP
	jr z, .HP
	cp STAT_ATK
	jr z, .Attack
	cp STAT_DEF
	jr z, .Defense
	cp STAT_SPD
	jr z, .Speed
	cp STAT_SATK
	jr z, .SpAtk
	; STAT_SDEF: low nibble of byte 2
	inc hl
	inc hl
	ld a, [hl]
	and $f
	jr .GotDV

.HP: ; high nibble of byte 0
	ld a, [hl]
	swap a
	jr .GotDV

.Attack: ; low nibble of byte 0
	ld a, [hl]
	jr .GotDV

.Defense: ; high nibble of byte 1
	inc hl
	ld a, [hl]
	swap a
	jr .GotDV

.Speed: ; low nibble of byte 1
	inc hl
	ld a, [hl]
	jr .GotDV

.SpAtk: ; high nibble of byte 2
	inc hl
	inc hl
	ld a, [hl]
	swap a

.GotDV:
	pop hl ; restore the pointer to MON_DVS
	and $f
	; Hyper Training: only real box/party structs pass b = TRUE.
	inc d
	dec d
	call nz, ApplyHyperTraining
	ld d, 0
	add e
	ld e, a
	jr nc, .no_overflow_1
	inc d

.no_overflow_1
	; de = (base + DV) * 2 + 1  (Polished's modern IV scaling)
	sla e
	rl d
	inc e
	srl b
	srl b
	ld a, b
	add e
	jr nc, .no_overflow_2
	inc d

.no_overflow_2
	ldh [hMultiplicand + 2], a
	ld a, d
	ldh [hMultiplicand + 1], a
	xor a
	ldh [hMultiplicand + 0], a
	ldh a, [hCurPartyLevel]
	ldh [hMultiplier], a
	call Multiply
	ldh a, [hProduct + 1]
	ldh [hDividend + 0], a
	ldh a, [hProduct + 2]
	ldh [hDividend + 1], a
	ldh a, [hProduct + 3]
	ldh [hDividend + 2], a
	ld a, 100
	ldh [hDivisor], a
	ld a, 3
	ld b, a
	call Divide
	ld a, c
	cp STAT_HP
	ld a, STAT_MIN_NORMAL
	jr nz, .not_hp
	ldh a, [hCurPartyLevel]
	ld b, a
	ldh a, [hQuotient + 3]
	add b
	ldh [hMultiplicand + 2], a
	jr nc, .no_overflow_3
	ldh a, [hQuotient + 2]
	inc a
	ldh [hMultiplicand + 1], a

.no_overflow_3
	ld a, STAT_MIN_HP

.not_hp
	ld b, a
	ldh a, [hQuotient + 3]
	add b
	ldh [hMultiplicand + 2], a
	jr nc, .no_overflow_4
	ldh a, [hQuotient + 2]
	inc a
	ldh [hMultiplicand + 1], a

.no_overflow_4
	; Natures never affect HP. GetNatureStatMultiplier already returns neutral
	; for STAT_HP, so skip the redundant multiply/divide entirely.
	ld a, c
	cp STAT_HP
	jr z, .clamp_stat

	; Apply the nature multiplier (9/10/11) before clamping, so a maxed
	; stat can never end up above MAX_STAT_VALUE.
	xor a
	ldh [hMultiplicand + 0], a
	; A Mint only counts for real box and party structs, which pass b = TRUE.
	; That b is the high byte of the bc pushed on entry, now on top of the stack.
	push hl
	ld hl, sp + 3
	ld a, [hl]
	pop hl
	and a
	jr z, .own_nature
	call GetStatNature
	jr .got_nature
.own_nature
	call GetOwnNature
.got_nature
	call GetNatureStatMultiplier
	ldh [hMultiplier], a
	call Multiply
	ldh a, [hProduct + 1]
	ldh [hDividend + 0], a
	ldh a, [hProduct + 2]
	ldh [hDividend + 1], a
	ldh a, [hProduct + 3]
	ldh [hDividend + 2], a
	ld a, 10
	ldh [hDivisor], a
	ld a, 3
	ld b, a
	call Divide
	ldh a, [hQuotient + 2]
	ldh [hMultiplicand + 1], a
	ldh a, [hQuotient + 3]
	ldh [hMultiplicand + 2], a

.clamp_stat
	; Clamp to MAX_STAT_VALUE using this fork's hQuotient offsets (+2 high, +3 low).
	ldh a, [hQuotient + 2]
	cp HIGH(MAX_STAT_VALUE + 1) + 1
	jr nc, .max_stat
	cp HIGH(MAX_STAT_VALUE + 1)
	jr c, .stat_value_okay
	ldh a, [hQuotient + 3]
	cp LOW(MAX_STAT_VALUE + 1)
	jr c, .stat_value_okay

.max_stat
	ld a, HIGH(MAX_STAT_VALUE)
	ldh [hMultiplicand + 1], a
	ld a, LOW(MAX_STAT_VALUE)
	ldh [hMultiplicand + 2], a

.stat_value_okay
	pop bc
	pop de
	pop hl
	ret

ApplyHyperTraining:
; a = DV of stat c (STAT_HP to STAT_SDEF), hl = DV block of a box or
; party struct. Returns a = 15 if stat c is Hyper Trained.
; Preserves bc, de and hl.
	push hl
	push bc
	ld b, a
	call GetHyperTrainingFlags
.loop
	add a
	dec c
	jr nz, .loop
	ld a, b
	pop bc
	pop hl
	ret nc
	ld a, $f
	ret

GetHyperTrainingFlags::
; hl = DV block of a box or party struct.
; Returns a = flags, bit 7 HP down to bit 2 Sp.Def. Clobbers hl.
	push de
	ld de, MON_NATURE - MON_DVS
	add hl, de
	ld a, [hli] ; nature byte: bits 6-5 = HP, Atk
	and HYPER_TRAIN_PERSONALITY_MASK
	add a
	ld e, a
	ld a, [hl] ; form byte: bits 6-5 = Def, Spe
	and HYPER_TRAIN_PERSONALITY_MASK
	rrca
	or e
	push af
	ld de, MON_CAUGHTTIME - MON_FORM
	add hl, de
	pop de
	ld a, [hl] ; CaughtTime: bits 1-0 = Sp.Atk, Sp.Def
	and HYPER_TRAIN_CAUGHTTIME_MASK
	add a
	add a
	or d
	pop de
	ret

GetStatNature::
; hl = DV block of a box or party struct.
; Returns a = the nature its stats use: its Mint's, if it has one.
; Preserves bc, de and hl.
	call GetMintNature
	and a
	jr z, GetOwnNature
	dec a
	ret

GetOwnNature::
; hl = DV block. Returns a = the nature it was born with.
; Preserves bc, de and hl.
	push hl
	push de
	ld de, MON_NATURE - MON_DVS
	add hl, de
	ld a, [hl]
	and NATURE_MASK
	pop de
	pop hl
	ret

GetMintNature::
; hl = DV block of a box or party struct.
; Returns a = 0 if it has no Mint, else the Mint's nature + 1.
; Preserves bc, de and hl.
	push de
	push hl
	ld de, MON_CAUGHTTIME - MON_DVS
	add hl, de
	ld a, [hl]
	and MINT_CAUGHTTIME_MASK ; bit 2 holds Mint bit 1
	rrca
	ld e, a
	pop hl
	push hl
	dec hl
	ld a, [hld] ; CaughtLevel: bit 7 holds Mint bit 0
	rlca
	and 1
	or e
	ld e, a
	ld a, [hl] ; CaughtBall: bits 7-5 hold Mint bits 4-2
	and MINT_CAUGHTBALL_MASK
	rrca
	rrca
	rrca
	or e
	pop hl
	pop de
	ret

SetMintNature::
; hl = DV block of a box or party struct, a = 0 for no Mint, else nature + 1.
; Preserves bc, de and hl.
	push bc
	push hl
	ld b, a
	dec hl
	rrca ; Mint bit 0 to bit 7
	and MINT_CAUGHTLEVEL_MASK
	ld c, a
	ld a, [hl]
	and CAUGHT_LEVEL_MASK
	or c
	ld [hld], a
	ld a, b
	rlca ; Mint bits 4-2 to bits 7-5
	rlca
	rlca
	and MINT_CAUGHTBALL_MASK
	ld c, a
	ld a, [hl]
	and CAUGHT_BALL_MASK
	or c
	ld [hl], a
	pop hl
	push hl
	push de
	ld de, MON_CAUGHTTIME - MON_DVS
	add hl, de
	pop de
	ld a, b
	add a ; Mint bit 1 to bit 2
	and MINT_CAUGHTTIME_MASK
	ld c, a
	ld a, [hl]
	and LOW(~MINT_CAUGHTTIME_MASK)
	or c
	ld [hl], a
	pop hl
	pop bc
	ret

GetNatureStatMultiplier::
; a contains the nature (0-24, masked)
; c is 1-6 according to the stat (STAT_HP to STAT_SDEF)
; returns a = 9 if lowered, 11 if raised, 10 if neutral
	push de
	ld d, a
	ld a, c
	cp STAT_HP
	jr z, .neutral
	ld a, d
	and NATURE_MASK
	cp NO_NATURE
	jr z, .neutral
	push bc
	ld b, a
	call GetNature ; defined below in this file
	ld a, b
	pop bc
	cp NO_NATURE
	jr z, .neutral
	ld d, STAT_HP
.loop
	inc d
	sub 5
	jr nc, .loop
	add 7 ; Atk-SDef is 2-6, not 0-4
	cp c
	jr z, .penalty
	ld a, d
	cp c
	jr z, .bonus
.neutral
	ld a, 10
	pop de
	ret
.bonus
	ld a, 11
	pop de
	ret
.penalty
	; Neutral natures (divisible by 6) raise and lower the same stat,
	; but +10% -10% isn't neutral (the result is 99%), so skip them.
	cp d
	jr z, .neutral
	ld a, 9
	pop de
	ret

GetNatureArrowStats::
; a = masked nature (0..24, or NO_NATURE)
; returns b = raised stat, c = lowered stat; both 0 if the nature is neutral.
; Calls GetNatureStatMultiplier for the five battle stats so the displayed
; arrows always match the actual stat calculation.
	push de
	ld d, a
	ld e, STAT_ATK
	ld b, 0
	ld c, 0
.loop
	ld a, d
	push bc
	ld c, e
	call GetNatureStatMultiplier
	pop bc
	cp 11
	jr z, .raised
	cp 9
	jr z, .lowered
	jr .next
.raised
	ld b, e
	jr .next
.lowered
	ld c, e
.next
	inc e
	ld a, e
	cp STAT_SDEF + 1
	jr nz, .loop
	pop de
	ret

GetNature::
; 'b' contains the nature to check
; returns nature in b (this fork has no NATURES_OPT toggle, so identity)
	ld a, b
	and NATURE_MASK
	cp NUM_NATURES
	jr c, .okay
	ld a, NO_NATURE
.okay
	ld b, a
	ret
