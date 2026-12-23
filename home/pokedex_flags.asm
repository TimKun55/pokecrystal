CountSetBits::
; Count the number of set bits in b bytes starting from hl.
; Return in bc, and up to 255 in a and [wNumSetBits].
	ld de, 0
.next
	ld a, [hli]
	ld c, a
.count
	srl c
	jr nc, .not_set
	inc de
.not_set
	jr nz, .count
	dec b
	jr nz, .next

	ld b, d
	ld c, e
	ld a, d
	and a
	ld a, e
	jr z, .got_count
	ld a, 255
.got_count
	ld [wNumSetBits], a
	ret

PrintSetBitCount::
; Print bc as a three-digit number at hl.
	ld d, b
	ld b, c
	ld c, d
	push bc ; big-endian
	push hl
	ld hl, sp + 2
	ld d, h
	ld e, l
	pop hl
	lb bc, 2, 3
	call PrintNum
	pop bc
	ret

GetWeekday::
	ld a, [wCurDay]
.mod
	sub 7
	jr nc, .mod
	add 7
	ret

; These take a species ID in a.

SetSeenAndCaughtMon::
	push af
	ld hl, wPokedexCaught
	ld b, SET_FLAG
	call PokedexFlagAction
	pop af
	; fallthrough

SetSeenMon::
	ld hl, wPokedexSeen
	ld b, SET_FLAG
	jr PokedexFlagAction

CheckCaughtMon::
	ld hl, wPokedexCaught
	ld b, CHECK_FLAG
	jr PokedexFlagAction

CheckSeenMon::
	ld hl, wPokedexSeen
	ld b, CHECK_FLAG
	; fallthrough

PokedexFlagAction::
; Perform action b on species a in flag array hl. Return the flag in a, c and z.
; Preserves de.
	push de
	push hl
	get_species_index
	dec hl
	ld d, h
	ld e, l
	pop hl
	call FlagAction
	pop de
	ld a, c
	and a
	ret
