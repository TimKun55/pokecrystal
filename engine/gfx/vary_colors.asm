; Each mon's light and dark colours are nudged by its DVs:
; light red/green/blue by HP/Atk/Def, dark red/green/blue by Spe/SAt/SDf.
; Turned off by NO_COLOR_VARY in wOptions2.

_GetMonNormalOrShinyPalettePointer::
; [wMonPalBuffer] = species, bc = DV-block pointer (3 DV bytes, then
; personality). Copies the species' normal or shiny colours to wMonPalBuffer,
; varies them by the DVs unless it is EGG, and returns hl = wMonPalBuffer.
; Preserves bc and de. Reached only through GetMonNormalOrShinyPalettePointer.
	ld a, [wMonPalBuffer]
	push de
	push bc
	push af
	; e = personality low byte, which holds the shiny bit
	ld h, b
	ld l, c
rept MON_SHINY - MON_DVS
	inc hl
endr
	ld e, [hl]
	get_species_index
	add hl, hl
	add hl, hl
	add hl, hl ; 2 palettes of 2 colours per species
	ld bc, PokemonPalettes
	bit SHINY_F, e
	jr z, .got_palette
	ld bc, PokemonPalettes + 2 * COLOR_SIZE
.got_palette
	add hl, bc
	ld de, wMonPalBuffer
	ld bc, 2 * COLOR_SIZE
	ld a, BANK(PokemonPalettes)
	call FarCopyBytes
	pop af
	pop bc
	pop de
	ld hl, wMonPalBuffer
	cp EGG
	ret z ; eggs keep their normal or shiny colours
	cp_species SMEARGLE
	jr z, VarySmeargleColors
	; fallthrough

VaryColorsByDVs:
; hl = light and dark colours (gggr:rrrr, 0bbb:bbgg each), bc = DV bytes
; (hhhh:aaaa, dddd:ssss, pppp:qqqq). Preserves bc, de and hl.
	ld a, [wOptions2]
	bit NO_COLOR_VARY, a
	ret nz
	push bc
	push de
	push hl

; light red ~ HP
	ld a, [bc]
	swap a
	and $f
	ld e, a
	call VaryRedByDV
; light green ~ Atk
	ld a, [bc]
	and $f
	ld e, a
	call VaryGreenByDV
	inc bc
; light blue ~ Def
	ld a, [bc]
	swap a
	and $f
	ld e, a
	call VaryBlueByDV

	inc hl
	inc hl
	jr VaryDarkColorByDVs

VarySmeargleColors:
; As VaryColorsByDVs, but the dark colour is first replaced by a paint colour
; picked by (AtkDV & %11) << 2 | (DefDV & %11). The light colour stays as is.
	ld a, [wOptions2]
	bit NO_COLOR_VARY, a
	ret nz
	push bc
	push de
	push hl
	ld a, [bc]
	and %11
	add a
	add a
	ld e, a
	inc bc
	ld a, [bc]
	swap a
	and %11
	or e
	add a ; * COLOR_SIZE
	ld e, a
	ld d, 0
	push hl
	ld hl, SmearglePaintColors
	add hl, de
	ld a, [hli]
	ld e, a
	ld d, [hl]
	pop hl
	inc hl
	inc hl
	ld [hl], e
	inc hl
	ld [hl], d
	dec hl
	; fallthrough

VaryDarkColorByDVs:
; hl = dark colour, bc = DefSpe DV byte; pops what VaryColorsByDVs pushed.
; dark red ~ Spe
	ld a, [bc]
	and $f
	ld e, a
	call VaryRedByDV
	inc bc
; dark green ~ SAt
	ld a, [bc]
	swap a
	and $f
	ld e, a
	call VaryGreenByDV
; dark blue ~ SDf
	ld a, [bc]
	and $f
	ld e, a
	call VaryBlueByDV

	pop hl
	pop de
	pop bc
	ret

SmearglePaintColors:
INCLUDE "gfx/pokemon/smeargle/paints.pal"
	assert @ - SmearglePaintColors == 16 * COLOR_SIZE

GetColorChannelVariedByDV:
; d = channel (0-31), e = DV nibble
; a <- d + (e & %11) - (e >> 2), with %0010 = +4 and %1000 = -4;
; a result outside 0-31 is moved 5 back inside.
	ld a, e
	cp %0010
	jr z, .plus4
	cp %1000
	jr z, .minus4
	and %11
	add d
	srl e
	srl e
	sub e
.floor
	jr c, .up
.ceil
	cp 32
	ret c
	sub 5
	ret

.up
	add 5
	ret

.plus4
	ld a, d
	add 4
	jr .ceil

.minus4
	ld a, d
	sub 4
	jr .floor

VaryRedByDV:
; hl = colour, e = DV
	ld a, [hl]
	and %00011111
	ld d, a
	call GetColorChannelVariedByDV
	ld d, a
	ld a, [hl]
	and %11100000
	or d
	ld [hl], a
	ret

VaryGreenByDV:
; hl = colour, e = DV
	ld a, [hli]
	and %11100000
	srl a
	swap a
	ld d, a ; 00000ggg
	ld a, [hld]
	and %00000011
	swap a
	srl a
	or d
	ld d, a ; 000GGggg
	call GetColorChannelVariedByDV
	add a
	swap a
	ld d, a
	and %11100000
	ld e, a
	ld a, d
	and %00000011
	ld d, a
	ld a, [hl]
	and %00011111
	or e
	ld [hli], a
	ld a, [hl]
	and %11111100
	or d
	ld [hld], a
	ret

VaryBlueByDV:
; hl = colour, e = DV
	inc hl
	ld a, [hl]
	and %01111100
	srl a
	srl a
	ld d, a
	call GetColorChannelVariedByDV
	add a
	add a
	ld d, a
	ld a, [hl]
	and %10000011
	or d
	ld [hld], a
	ret
