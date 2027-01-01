NewPokedexEntry:
	ldh a, [hMapAnims]
	push af
	xor a
	ld [wPokedexShinyToggle], a
	ld [wPokedexEntryPageNum], a

	ldh [hMapAnims], a
	call LowVolume
	call ClearBGPalettes
	call ClearTilemap
	call UpdateSprites
	call ClearSprites
	ldh a, [hSCX]
	push af
	ld a, [wPokedexStatus]
	push af
	xor a
	ldh [hSCY], a
	ld [wPokedexStatus], a
	farcall _NewPokedexEntry
	call WaitPressAorB_BlinkCursor
	ld a, 1 ; page 2
	ld [wPokedexStatus], a
	farcall DisplayDexEntry
	call WaitPressAorB_BlinkCursor
	pop af
	ld [wPokedexStatus], a
	call MaxVolume
	; call RotateThreePalettesRight
	ld c, 15
	call FadeToWhite
	farcall DexEntry_StopScroll
	pop af
	ldh [hSCX], a
	call .ReturnFromDexRegistration
	pop af
	ldh [hMapAnims], a
	ret

.ReturnFromDexRegistration:
	call ClearTilemap
	call LoadFontsExtra
	call LoadStandardFont
	ld de, vTiles2
	predef GetMonFrontpic
	farcall Pokedex_PlaceFrontpicTopLeftCorner
	call WaitBGMap2
	farcall GetEnemyMonDVs
	ld de, wTempMonDVs
	ld bc, MON_PERSONALITY - MON_DVS + 2 ; 3 DVs + 2 personality bytes
	call CopyBytes
	ld b, CGB_TRAINER_OR_MON_FRONTPIC_PALS
	call GetCGBLayout
	jmp SetDefaultBGPAndOBP
