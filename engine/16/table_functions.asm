INCLUDE "engine/16/macros.asm"

ForceGarbageCollection::
	push bc
	push hl
	call PokemonTableGarbageCollection
	call MoveTableGarbageCollection
	pop hl
	pop bc
	ret

ResetIndexTables::
	ldh a, [rWBK]
	push af
	ld a, BANK(wPokemonIndexTable)
	ldh [rWBK], a
	assert wPokemonIndexTableEnd == wMoveIndexTable
	ld hl, wPokemonIndexTable
	ld bc, wMoveIndexTableEnd - wPokemonIndexTable
	xor a
	call ByteFill
	pop af
	ldh [rWBK], a
	ret

_GetPokemonIDFromIndex::
	conversion_table_store wPokemonIndexTable, MON_TABLE, PokemonTableGarbageCollection

PokemonTableGarbageCollection:
	conversion_table_collect_garbage wPokemonIndexTable, MON_TABLE, PokemonIDRoots

_LockPokemonID::
	conversion_table_lock wPokemonIndexTable, MON_TABLE

_GetLockedPokemonID::
	conversion_table_get_locked wPokemonIndexTable

_GetMoveIDFromIndex::
	conversion_table_store wMoveIndexTable, MOVE_TABLE, MoveTableGarbageCollection

MoveTableGarbageCollection:
	conversion_table_collect_garbage wMoveIndexTable, MOVE_TABLE, MoveIDRoots

_LockMoveID::
	conversion_table_lock wMoveIndexTable, MOVE_TABLE

_GetLockedMoveID::
	conversion_table_get_locked wMoveIndexTable

MarkUsedIDs:
; Set the bit in wConversionTableBitmap of every ID that must be kept.
; in: hl = the table's cache, which ends the page with the locked and recent IDs
;     de = list of id_roots
; clobbers all registers and rWBK
	push hl
	ld hl, wConversionTableBitmap
	ld c, wConversionTableBitmapEnd - wConversionTableBitmap
	xor a
.clear_loop
	ld [hli], a
	dec c
	jr nz, .clear_loop
	pop hl
.table_loop
	ld a, [hl]
	call .mark
	inc l
	jr nz, .table_loop

.root_loop
	ld a, [de]
	and a
	ret z
	ldh [rWBK], a
	inc de
	ld a, [de]
	inc de
	ld l, a
	ld a, [de]
	inc de
	ld h, a
	ld a, [de]
	inc de
	ld b, a
.id_loop
	ld a, [hl]
	call .mark
	ld a, [de]
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	dec b
	jr nz, .id_loop
	inc de
	jr .root_loop

.mark
; in: a = ID
; clobbers af, c
	push hl
	ld c, a
	rrca
	rrca
	rrca
	and $1f
	add LOW(wConversionTableBitmap)
	ld l, a
	ld h, HIGH(wConversionTableBitmap)
	ld a, c
	and 7
	inc a
	ld c, a
	xor a
	scf
.shift_loop
	rla
	dec c
	jr nz, .shift_loop
	or [hl]
	ld [hl], a
	pop hl
	ret

INCLUDE "engine/16/id_roots.asm"
