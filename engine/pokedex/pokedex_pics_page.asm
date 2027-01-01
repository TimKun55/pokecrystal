Pokedex_PlaceFrontpic:
; Load and place the picture without the other frames of its animation.
	farcall Pokedex_SetUnownLetter
	farcall PrepareFrontpic
	ld a, 1
	ldh [rVBK], a
	ld de, sPaddedEnemyFrontpic
	lb bc, BANK(@), 7 * 7
	farcall WaitLYCBeforeHDMA
	ld hl, vTiles3
	call Get2bpp
	call CloseSRAM
	xor a
	ldh [rVBK], a
Pokedex_PlaceFrontpicGraphic:
	hlcoord 1, 1
	xor a
	ldh [hGraphicStartTile], a
	lb bc, 7, 7
	predef_jump PlaceGraphic

Pokedex_StartFrontpicAnim:
	ld a, [wTempSpecies]
	ldh [hCurPartySpecies], a
	xor a
	ld [wBoxAlignment], a
; Load all frames to VRAM bank 1, since bank 0 has the tiles of the page there.
	ld a, 1
	ldh [rVBK], a
	ld de, vTiles3
	predef GetAnimatedFrontpic
	hlcoord 1, 1
	ld d, $0
	ld e, ANIM_MON_MENU
	predef LoadMonAnimation
	ld hl, wSummaryScreenFlags
	set 6, [hl]
	ret

Pokedex_StepFrontpicAnim:
; Show the next step of the animation, if it is still going, and wait for one frame.
	ld hl, wSummaryScreenFlags
	bit 6, [hl]
	jmp z, DelayFrame
	farcall CheckPokeAnimFinished
	jr z, .finish
	farcall SetUpPokeAnim
; Show the top half of wTilemap in the next VBlank. Unlike
; HDMATransferTilemapToWRAMBank3, this keeps the column to the right of it.
	xor a
	ldh [hBGMapHalf], a
	ld a, 5
	ldh [hBGMapMode], a
	call DelayFrame
	xor a
	ldh [hBGMapMode], a
	ret

.finish
; PokeAnim_Finish would show the picture from VRAM bank 0, and clear the column
; to the right of wTilemap.
	ld hl, wSummaryScreenFlags
	res 6, [hl]
	xor a
	ldh [hBGMapMode], a
	call Pokedex_PlaceFrontpicGraphic
	ld e, DEXPAGE_PICS
	farjp DexEntry_Show

Pokedex_PlaceBackPic:
	farcall Pokedex_SetUnownLetter
	ld de, vTiles0 tile DEXPICS_TILE_BACKPIC
	predef GetMonBackpic
	ld a, DEXPICS_TILE_BACKPIC
	ldh [hGraphicStartTile], a
	lb bc, 6, 6
	hlcoord 13, 2
	predef_jump PlaceGraphic

Pokedex_place_Mon_Icon:
	push af
	push bc
	push de
	push hl

; load the icon sprite
	ld a, DEXPICS_OBJ_MINI
	ld [wCurIconTile], a
	ld a, 11
	ld [wSummaryScreenFlags], a
	xor a
	ldh [hObjectStructIndex], a
	ld hl, LoadMenuMonIcon
	ld a, BANK(LoadMenuMonIcon)
	ld e, MONICON_DEX
	rst FarCall
	pop hl
	pop de
	pop bc
	pop af
	ret

Dex_Pics_DrawBorder:
	farcall DexPics_DrawFrame
	ld a, [wTempSpecies]
	call CheckCaughtMon
	jr z, .caught_ball_done
	hlcoord 13, 12
	ld [hl], DEXPICS_TILE_BALL
.caught_ball_done
	ld a, [wPokedexShinyToggle]
	bit 0, a
	ret z
	hlcoord 14, 12
	ld [hl], DEXPICS_TILE_SHINY
	ret
