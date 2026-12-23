SECTION "Indirection Home", ROM0

LoadIndirectPointer::
; Find an entry of an indirect_table.
; in: a:hl = table, bc = index
; out: a:hl = entry, b = a, z if there is none
; clobbers c
	push de
	ld d, a
	ldh a, [hROMBank]
	push af
	ld a, d
	rst Bankswitch
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	add a
	jr nc, .loop
; The table starts at index 1.
	res 7, d
	ld a, b
	or c
	jr z, .null
	dec bc
	jr .loop

.next
	inc hl
	inc hl
	inc hl
	cpl
	inc a
	add c
	ld c, a
	jr c, .loop
	dec b
.loop
; de = entry size, bc = index left
	ld a, [hli]
	and a
	jr z, .null
	inc b
	dec b
	jr nz, .next
	cp c
	jr c, .next
	jr z, .next

	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	or h
	jr z, .done
	ld a, c
	ld c, e
	ld e, b
	ld b, d
	call AddNTimes
	ld b, e
	jr .done

.null
	ld hl, 0
	ld b, h
.done
	pop af
	rst Bankswitch
	pop de
	ld a, h
	or l
	ld a, b
	ret
