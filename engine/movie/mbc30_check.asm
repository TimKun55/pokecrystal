CheckMBC30::
; The game is 4 MB with a 64 KB save, so it needs an MBC30. Emulators and flash
; carts that treat it as a 2 MB MBC3 read bank $7f instead of bank $ff.
; Returns if the marker in bank $ff is there. If not, shows a message forever,
; without touching the save. Everything used here must be below bank $80.
	ld a, BANK(MBC30Marker)
	ld hl, MBC30Marker
	call GetFarWord
	ld a, h
	cp HIGH(MBC30_MARKER)
	jr nz, .unsupported
	ld a, l
	cp LOW(MBC30_MARKER)
	ret z

.unsupported
	call ClearBGPalettes
	ld a, HIGH(vTilemap0)
	ldh [hBGMapAddress + 1], a
	xor a ; LOW(vTilemap0)
	ldh [hBGMapAddress], a
	call LoadStandardFont
.loop
	ld de, .Page1
	call .ShowPage
	ld de, .Page2
	call .ShowPage
	jr .loop

.ShowPage:
; Show the page at de until A is pressed.
	push de
	call ClearTilemap
	pop de
	hlcoord 1, 1
	call PlaceString
	call WaitBGMap
	ld b, CGB_GENERIC
	call GetCGBLayout
	call SetDefaultBGPAndOBP
.wait
	call DelayFrame
	call GetJoypad
	ldh a, [hJoyPressed]
	and PAD_A
	jr z, .wait
	ret

.Page1:
	db   "This emulator or"
	next "flash cart does"
	next "not support 4 MB"
	next "games with MBC30."
	next ""
	next "Please switch to"
	next "one that does."
	next ""
	next "A: Next page@"

.Page2:
	db   "SameBoy, mGBA and"
	next "BGB support it."
	next ""
	next "In RetroArch, use"
	next "the SameBoy or"
	next "mGBA core."
	next ""
	next ""
	next "A: Previous page@"
