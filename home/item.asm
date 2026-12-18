DoItemEffect::
	farjp _DoItemEffect

CheckTossableItem::
	push hl
	push de
	push bc
	farcall _CheckTossableItem
	jp PopBCDEHL

TossItem::
	push hl
	push de
	push bc
	ldh a, [hROMBank]
	push af
	ld a, BANK(_TossItem)
	rst Bankswitch

	call _TossItem

	pop bc
	ld a, b
	rst Bankswitch
	jp PopBCDEHL

ReceiveItem::
	push bc
	ldh a, [hROMBank]
	push af
	ld a, BANK(_ReceiveItem)
	rst Bankswitch
	push hl
	push de

	call _ReceiveItem

	pop de
	pop hl
	pop bc
	ld a, b
	rst Bankswitch
	pop bc
	ret

ItemIsMail_a::
	push hl
	push de
	push bc
	ld d, a
	newfarcall ItemIsMail
	jp PopBCDEHL

CheckItem::
	push hl
	push de
	push bc
	ldh a, [hROMBank]
	push af
	ld a, BANK(_CheckItem)
	rst Bankswitch

	call _CheckItem

	pop bc
	ld a, b
	rst Bankswitch
	jp PopBCDEHL

; wTMsHMs[n - 1] is TRUE if TM/HM number n is owned.
; It stays within one page, so only the low byte of the address is computed.
	assert HIGH(wTMsHMs - 1) == HIGH(wTMsHMs + NUM_TMS + NUM_HMS - 1), \
		"wTMsHMs must not cross a page boundary"

CheckTMHM::
; Return carry, nz and a = TRUE if TM/HM number a is owned,
; else no carry, z and a = FALSE.
; Preserves bc, de and hl.
	push hl
	ld h, HIGH(wTMsHMs)
	add LOW(wTMsHMs - 1)
	ld l, a
	ld a, [hl]
	pop hl
	and a
	ret z
	scf
	ret

ReceiveTMHM::
; Mark TM/HM number a as owned. Clobbers hl.
	ld h, HIGH(wTMsHMs)
	add LOW(wTMsHMs - 1)
	ld l, a
	ld [hl], TRUE
	ret
