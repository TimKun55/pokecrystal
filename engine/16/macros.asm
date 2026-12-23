MACRO conversion_table_store
; \1: label prefix, \2: constant prefix, \3: garbage collection routine
; in: hl = index
; out: a = ID
; clobbers f, hl
	ld a, l
	cp \2_MINIMUM_RESERVED_INDEX
	jr c, .not_reserved
	inc h
	ret z
	dec h
.not_reserved
	or h
	ret z

	push bc
	push de
	ld d, h
	ld e, l
	ldh a, [rWBK]
	push af
	ld a, BANK(\1)
	ldh [rWBK], a

	ld a, e
	xor d
	and \2_CACHE_SIZE - 1
	add LOW(\1EntryCache)
	ld l, a
	ld h, HIGH(\1EntryCache)
	ld a, [hl]
	and a
	jr z, .cache_miss
	ld c, a
	add a
	ld l, a
	adc HIGH(\1)
	sub l
	ld h, a
	ld a, [hli]
	cp e
	jr nz, .cache_miss
	ld a, [hl]
	cp d
	jr z, .done

.cache_miss
	ld b, FALSE ; not a new ID
	ld hl, \1Entries
.search_loop
	rept 4
		ld a, [hli]
		cp e
		ld a, [hli]
		jr nz, :+
		cp d
		jr z, .found
	:
	endr
	ld a, l
	cp LOW(\1EntriesEnd)
	jr nz, .search_loop
	ld a, h
	cp HIGH(\1EntriesEnd)
	jr nz, .search_loop

	call .allocate
	ld b, TRUE
	ld a, e
	ld [hli], a
	ld a, d
	ld [hli], a
	push hl
	ld hl, \1UsedSlots
	inc [hl]
	pop hl

.found
; hl is past the entry. ID = offset / 2 - 1
	ld a, h
	sub HIGH(\1)
	rra
	ld a, l
	rra
	dec a
	ld c, a

	ld a, e
	xor d
	and \2_CACHE_SIZE - 1
	add LOW(\1EntryCache)
	ld l, a
	ld h, HIGH(\1EntryCache)
	ld [hl], c

	dec b
	jr nz, .done
	ld hl, \1LastAllocatedIndex
	ld a, [hl]
	inc a
	and \2_SAVED_RECENT_INDEXES - 1
	ld [hl], a
	add LOW(\1LastAllocated)
	ld l, a
	ld h, HIGH(\1LastAllocated)
	ld [hl], c

.done
	pop af
	ldh [rWBK], a
	ld a, c
	pop de
	pop bc
	ret

.allocate
; Return a free entry in hl, looking after the latest allocation first.
	ld a, [\1UsedSlots]
	cp \2_ENTRIES
	call nc, \3
	ld a, [\1LastAllocatedIndex]
	add LOW(\1LastAllocated)
	ld l, a
	ld h, HIGH(\1LastAllocated)
	ld a, [hl]
.next_slot
	cp \2_ENTRIES
	jr c, .no_wrap
	xor a
.no_wrap
	inc a
	ld c, a
	add a
	ld l, a
	adc HIGH(\1)
	sub l
	ld h, a
	ld a, [hli]
	or [hl]
	ld a, c
	jr nz, .next_slot
	dec hl
	ret
ENDM

MACRO conversion_table_collect_garbage
; \1: label prefix, \2: constant prefix, \3: list of id_roots
; Free every ID that is not stored in a root, cached, locked or recently allocated.
; clobbers af, bc, hl
	push de
	ldh a, [rWBK]
	push af
	ld a, BANK(\1)
	ldh [rWBK], a
	ld hl, \1EntryCache
	ld de, \3
	call MarkUsedIDs
	ld a, BANK(\1)
	ldh [rWBK], a

	ld hl, \1Entries
	ld de, wConversionTableBitmap
	lb bc, 1, 0 ; ID, used entries
	ld a, [de]
	rrca ; there is no ID 0
	ld [de], a
.sweep_loop
	ld a, [de]
	rrca
	ld [de], a
	jr c, .keep
	xor a
	ld [hli], a
	ld [hl], a
	jr .next
.keep
	ld a, [hli]
	or [hl]
	jr z, .next
	inc c
.next
	inc hl
	inc b
	ld a, b
	and 7
	jr nz, .same_byte
	inc e
.same_byte
	ld a, b
	cp \2_ENTRIES + 1
	jr nz, .sweep_loop
	ld a, c
	ld [\1UsedSlots], a
	pop af
	ldh [rWBK], a
	pop de
	ret
ENDM

MACRO conversion_table_lock
; \1: label prefix, \2: constant prefix
; in: a = ID, l = position
	ld h, a
	ld a, l
	cp \2_LOCKED_ENTRIES
	ccf
	ld a, h
	ret c
	ldh a, [rWBK]
	push af
	ld a, BANK(\1)
	ldh [rWBK], a
	ld a, l
	add LOW(\1LockedEntries)
	ld l, a
	ld a, h
	ld h, HIGH(\1LockedEntries)
	ld [hl], a
	ld h, a
	pop af
	ldh [rWBK], a
	ld a, h
	ret
ENDM

MACRO conversion_table_get_locked
; \1: label prefix
; in: a = position
; out: a = ID
	push hl
	add LOW(\1LockedEntries)
	ld l, a
	ldh a, [rWBK]
	push af
	ld a, BANK(\1)
	ldh [rWBK], a
	ld h, HIGH(\1LockedEntries)
	ld l, [hl]
	pop af
	ldh [rWBK], a
	ld a, l
	pop hl
	ret
ENDM

DEF ___id_root_offset = 0

MACRO id_root
; address, count (default 1), distance (default 1)
	if _NARG > 1
		DEF ___id_root_count = \2
	else
		DEF ___id_root_count = 1
	endc
	db BANK(\1) + (BANK(\1) == 0) ; WRAM0 and HRAM are bank 0
	dw \1 + ___id_root_offset
	db ___id_root_count
	if _NARG > 2
		db \3
	else
		db 1
	endc
	DEF ___id_root_total += ___id_root_count
ENDM

MACRO move_roots
; first mon's moves, mon count (default 1), distance between mons
	if _NARG > 1
		for ___id_root_offset, NUM_MOVES
			id_root \1, \2, \3
		endr
		DEF ___id_root_offset = 0
	else
		id_root \1, NUM_MOVES
	endc
ENDM

MACRO id_roots_end
; \1: constant prefix
	db 0
; Garbage collection must always free something, or allocating would never end.
	assert ___id_root_total + \1_CACHE_SIZE + \1_LOCKED_ENTRIES + \1_SAVED_RECENT_INDEXES < \1_ENTRIES, \
		"\1: every entry could be in use"
ENDM
