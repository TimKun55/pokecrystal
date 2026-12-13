; Far calls to another bank

MACRO farcall ; bank, address
	ld a, BANK(\1)
	ld hl, \1
	rst FarCall
ENDM

MACRO newfarcall ; bank, address
	; We can't replace previous farcalls because it breaks saves...
	; Bit 7 of the bank byte marks a farjp, so targets must be below $80.
	assert BANK(\1) < $80, "newfarcall target \1 must be in a bank below $80"
	rst BetterFarCall
	dbw BANK(\1), \1
ENDM

MACRO farjp
	assert BANK(\1) < $80, "farjp target \1 must be in a bank below $80"
	rst BetterFarCall
	dbw BANK(\1) | $80, \1
ENDM

MACRO callfar ; address, bank
	ld hl, \1
	ld a, BANK(\1)
	rst FarCall
ENDM

MACRO homecall
	ldh a, [hROMBank]
	push af
	ld a, BANK(\1)
	rst Bankswitch
	call \1
	pop af
	rst Bankswitch
ENDM
