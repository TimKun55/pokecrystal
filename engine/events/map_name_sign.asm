DEF POPUP_MAP_FRAME_START EQU $c0
DEF NUM_SIGN_TILES        EQU 8
DEF POPUP_MAP_FRAME_SPACE EQU POPUP_MAP_FRAME_START + NUM_SIGN_TILES

; wLandmarkSignTimer
DEF MAPSIGNSTAGE_1_SLIDEOLD EQU $63
DEF MAPSIGNSTAGE_2_LOADGFX  EQU $57
DEF MAPSIGNSTAGE_3_SLIDEIN  EQU $54
DEF MAPSIGNSTAGE_4_VISIBLE  EQU $48
DEF MAPSIGNSTAGE_5_SLIDEOUT EQU $0c

InitMapNameSign::
	xor a
	ldh [hBGMapMode], a
	ld a, [wMapGroup]
	ld b, a
	ld a, [wMapNumber]
	ld c, a
	call GetWorldMapLocation
	ld [wCurLandmark], a
	call .CheckNationalParkGate
	jr z, .gate

	call GetMapEnvironment
	cp GATE
	jr nz, .not_gate

.gate
	ld a, -1
	ld [wCurLandmark], a

.not_gate
	ld hl, wEnteredMapFromContinue
	bit 1, [hl]
	res 1, [hl]
	jr nz, .dont_do_map_sign

	call .CheckMovingWithinLandmark
	jr z, .dont_do_map_sign
	ld a, [wCurLandmark]
	ld [wPrevLandmark], a

	call .CheckSpecialMap
	jr z, .dont_do_map_sign

; Landmark sign timer: descends $63-$00
; $63-$57: Sliding out (old sign)
; $56-$55: Loading new graphics
; $54-$48: Sliding in
; $47-$0c: Remains visible
; $0b-$00: Sliding out
	ld a, [wLandmarkSignTimer]
	and a
	jr nz, .sign_in_progress_with_palette
	; A warp can zero the timer without hiding the window. Hide the old
	; sign now so it cannot show over the new map while the timer restarts.
	ld a, SCREEN_HEIGHT_PX
	ldh [rWY], a
	ldh [hWY], a
	xor a
	jr .sign_in_progress
.sign_in_progress_with_palette
	; Keep the outgoing sign's palette while any part of its animation is
	; still visible. Map setup overwrites PAL_BG_TEXT before this point.
	push af
	call .RestorePrevSignPalette
	pop af
.sign_in_progress
	sub MAPSIGNSTAGE_2_LOADGFX
	jr nc, .stage_1_sliding_out
	add MAPSIGNSTAGE_2_LOADGFX
	cp MAPSIGNSTAGE_5_SLIDEOUT
	jr c, .stage_1_sliding_out
	sub MAPSIGNSTAGE_4_VISIBLE
	jr c, .stage_4_visible
	cp MAPSIGNSTAGE_5_SLIDEOUT
	jr c, .stage_3_sliding_in
	; was in stage 2, loading new graphics; just reload them again
	ld a, MAPSIGNSTAGE_2_LOADGFX
	jr .value_ok

.stage_1_sliding_out
	add MAPSIGNSTAGE_2_LOADGFX
	jr .value_ok

.stage_3_sliding_in
	cpl
	add MAPSIGNSTAGE_1_SLIDEOLD + 1 ; a = MAPSIGNSTAGE_1_SLIDEOLD - a
	jr .value_ok

.stage_4_visible
	ld a, MAPSIGNSTAGE_1_SLIDEOLD
.value_ok
	ld [wLandmarkSignTimer], a
	ret

.RestorePrevSignPalette:
	ld hl, wPrevSignPals
	ld de, wBGPals1 palette PAL_BG_TEXT
	ld bc, 1 palettes
	call FarCopyColorWRAM
	ld hl, wPrevSignPals
	ld de, wBGPals2 palette PAL_BG_TEXT
	ld bc, 1 palettes
	call FarCopyColorWRAM
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

.dont_do_map_sign
	ld a, [wCurLandmark]
	ld [wPrevLandmark], a
	ld a, $90
	ldh [rWY], a
	ldh [hWY], a
	ld a, RETI_INSTRUCTION
	ldh [hFunctionInstruction], a
	xor a
	ldh [hLCDCPointer], a
	ret

.CheckMovingWithinLandmark:
	ld a, [wCurLandmark]
	ld c, a
	ld a, [wPrevLandmark]
	cp c
	ret z
	cp LANDMARK_SPECIAL
	ret

.CheckSpecialMap:
; These landmarks do not get pop-up signs.
	cp -1
	ret z
	cp LANDMARK_SPECIAL ; redundant check
	ret z
	cp LANDMARK_RADIO_TOWER
	ret z
	cp LANDMARK_LAV_RADIO_TOWER
	ret z
	cp LANDMARK_UNDERGROUND_PATH
	ret z
	cp LANDMARK_POWER_PLANT
	ret z
	ld a, 1
	and a
	ret

.CheckNationalParkGate:
	ld a, [wMapGroup]
	cp GROUP_ROUTE_35_NATIONAL_PARK_GATE
	ret nz
	ld a, [wMapNumber]
	cp MAP_ROUTE_35_NATIONAL_PARK_GATE
	ret z
	cp MAP_ROUTE_36_NATIONAL_PARK_GATE
	ret

PlaceMapNameSign::
	; Sign is slightly delayed to move it away from the map connection setup
	ld hl, wLandmarkSignTimer
	ld a, [hl]
	and a
	jr z, .stage_5_sliding_out
	dec [hl]
	sub MAPSIGNSTAGE_2_LOADGFX
	jr nc, .stage_5_sliding_out
	add MAPSIGNSTAGE_2_LOADGFX
	cp MAPSIGNSTAGE_2_LOADGFX - 1
	ret nc
	sub MAPSIGNSTAGE_3_SLIDEIN
	jr c, .graphics_ok
	jr nz, LoadMapNameSignGFX
	push hl
	call InitMapNameFrame
	call PlaceMapNameCenterAlign
	farcall HDMATransfer_OnlyTopFourRows
	pop hl

.graphics_ok
	ld a, [hl]
	cp MAPSIGNSTAGE_4_VISIBLE
	jr nc, .stage_3_sliding_in
	cp MAPSIGNSTAGE_5_SLIDEOUT
	jr c, .stage_5_sliding_out
	ld a, SCREEN_HEIGHT_PX - 3 * TILE_WIDTH
	jr .got_value

.stage_3_sliding_in
	sub MAPSIGNSTAGE_4_VISIBLE
	add a
	add SCREEN_HEIGHT_PX - 3 * TILE_WIDTH
	jr .got_value

.stage_5_sliding_out
	add a
	cpl
	add SCREEN_HEIGHT_PX + 1 ; a = SCREEN_HEIGHT_PX - 2 * old a
.got_value
	ldh [rWY], a
	ldh [hWY], a
	sub SCREEN_HEIGHT_PX
	ret nz
	ldh [hLCDCPointer], a
	ret

LoadMapNameSignGFX::
	; Hide the sign before replacing its tiles or palette.
	ld a, SCREEN_HEIGHT_PX
	ldh [rWY], a
	ldh [hWY], a

	; Decompress the sign frame into SRAM, append a zero tile after it, then
	; upload all nine tiles with one VBlank-safe request.  This avoids both a
	; per-sign blank asset and a second VRAM transfer.
	ld hl, Signs
	ld bc, 2
	ld a, [wSign]
	call AddNTimes
	ld a, [hli]
	ld h, [hl]
	ld l, a

	ld a, BANK(sScratch)
	call OpenSRAM
	ld de, sScratch
	ld a, BANK(Signs)
	call FarDecompress

	ld hl, sScratch + NUM_SIGN_TILES * TILE_SIZE
	ld bc, TILE_SIZE
	xor a
	call ByteFill

	ld hl, vTiles0 tile POPUP_MAP_FRAME_START
	ld de, sScratch
	ld b, BANK(Signs)
	ld c, NUM_SIGN_TILES + 1
	call Request2bpp
	call CloseSRAM

	; Rewrite PAL_BG_TEXT from the selected sign on both CGB palettes.
	ld hl, SignPals
	ld bc, 1 palettes
	ld a, [wSign]
	call AddNTimes
	ld de, wBGPals1 palette PAL_BG_TEXT
	call FarCopyColorWRAM
	ld hl, wBGPals1 palette PAL_BG_TEXT
	ld de, wBGPals2 palette PAL_BG_TEXT
	ld bc, 1 palettes
	call FarCopyColorWRAM

	; Save it for the next visible-to-visible sign transition, where the
	; outgoing sign must keep these colors while it slides down.
	ld hl, wBGPals1 palette PAL_BG_TEXT
	ld de, wPrevSignPals
	ld bc, 1 palettes
	call FarCopyColorWRAM

	; During a weather fade the fade source must also use the new sign palette,
	; or the next fade tick lerps the map-name box away from its final colors.
	ld a, [wWeatherFlags]
	bit WEATHER_FADE_ACTIVE_F, a
	jr z, .no_fade
	ld hl, wBGPals1 palette PAL_BG_TEXT
	ld de, wWeatherFadeStartBGPals palette PAL_BG_TEXT
	ld bc, 1 palettes
	call FarCopyColorWRAM
.no_fade

	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

	assert BANK(wWeatherFadeStartBGPals) == BANK("GBC Video"), \
		"LoadMapNameSignGFX copies between wBGPals1 and wWeatherFadeStartBGPals"

InitMapNameFrame:
	call InitMapSignAttrmap
	call PlaceMapNameFrame
	ret

PlaceMapNameCenterAlign:
	ld a, [wCurLandmark]
	ld e, a
	farcall GetLandmarkName
	call .GetNameLength
	ld a, SCREEN_WIDTH
	sub c
	srl a
	ld b, 0
	ld c, a
	hlcoord 0, 1
	add hl, bc
	ld de, wStringBuffer1
.printloop
	ld a, [de]
	cp '@'
	ret z
	inc de
	cp '<WBR>'
	jr z, .printloop
	call .GetCompactTile
	ld [hli], a
	jr .printloop

; Translate original charmap codes to the compact font's VRAM tiles ($80-$bf).
.GetCompactTile:
	; Spaces, <BSP>, and unsupported codes are below the font range.
	cp OVERWORLD_FONT_START
	jr c, .blank
	cp $9a ; punctuation ($9a-$9f) was removed
	jr c, .uppercase ; $80-$99
	cp $a0
	jr c, .blank ; $9a-$9f
	cp $ba ; box-drawing blanks ($ba-$bf) were removed
	jr c, .lowercase ; $a0-$b9
	cp $d4 ; 's
	jr z, .apostrophe_s
	cp $e8 ; .
	jr z, .period
	cp $f6 ; 0
	jr c, .blank
	sub $f6
	add OVERWORLD_FONT_DIGITS
	ret
.uppercase
	ret
.lowercase
	sub $a0
	add OVERWORLD_FONT_LOWERCASE
	ret
.apostrophe_s
	ld a, OVERWORLD_FONT_APOSTROPHE_S
	ret
.period
	ld a, OVERWORLD_FONT_PERIOD
	ret
.blank
	ld a, POPUP_MAP_FRAME_SPACE
	ret

.GetNameLength:
	ld c, 0
	push hl
	ld hl, wStringBuffer1
.lengthloop
	ld a, [hli]
	cp '@'
	jr z, .stop
	cp '<WBR>'
	jr z, .lengthloop
	inc c
	jr .lengthloop
.stop
	pop hl
	ret

InitMapSignAttrmap:
	hlcoord 0, 0, wAttrmap
	ld a, PAL_BG_TEXT | OAM_PRIO
	ld bc, SCREEN_WIDTH - 1
	call ByteFill
	or OAM_XFLIP
	ld [hli], a
	and ~OAM_XFLIP
	ld [hli], a
	ld bc, SCREEN_WIDTH - 2
	call ByteFill
	or OAM_XFLIP
	ld [hli], a
	and ~OAM_XFLIP
	ld bc, SCREEN_WIDTH - 1
	call ByteFill
	or OAM_XFLIP
	ld [hl], a
	ret

PlaceMapNameFrame:
	hlcoord 0, 0
	; top left
	ld a, POPUP_MAP_FRAME_START
	ld [hli], a
	; top row
	inc a
	call .FillTopBottom
	; top right (flipped copy of the top left)
	dec a
	ld [hli], a
	; middle left
	ld a, POPUP_MAP_FRAME_START + 3
	ld [hli], a
	; clear the whole name row so no letters from the previous sign remain
	ld a, POPUP_MAP_FRAME_SPACE
	ld bc, SCREEN_WIDTH - 2
	call ByteFill
	; middle right (flipped copy of the middle left)
	ld a, POPUP_MAP_FRAME_START + 4
	ld [hli], a
	; bottom left
	inc a
	ld [hli], a
	; bottom row
	inc a
	call .FillTopBottom
	; bottom right (flipped copy of the bottom left)
	dec a
	ld [hl], a
	ret

.FillTopBottom:
	ld c, (SCREEN_WIDTH - 2) / 4 + 1
	jr .enterloop

.continueloop
	ld [hli], a
	ld [hli], a

.enterloop
	inc a
	ld [hli], a
	ld [hli], a
	dec a
	dec c
	jr nz, .continueloop
	ret

INCLUDE "gfx/signs.asm"
