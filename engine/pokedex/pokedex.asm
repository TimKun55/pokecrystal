; Pokedex_RunJumptable.Jumptable indexes
	const_def
	const DEXSTATE_MAIN_SCR
	const DEXSTATE_UPDATE_MAIN_SCR
	const DEXSTATE_DEX_ENTRY_SCR
	const DEXSTATE_UPDATE_DEX_ENTRY_SCR
	const DEXSTATE_REINIT_DEX_ENTRY_SCR
	const DEXSTATE_SEARCH_SCR
	const DEXSTATE_UPDATE_SEARCH_SCR
	const DEXSTATE_OPTION_SCR
	const DEXSTATE_UPDATE_OPTION_SCR
	const DEXSTATE_SEARCH_RESULTS_SCR
	const DEXSTATE_UPDATE_SEARCH_RESULTS_SCR
	const DEXSTATE_UNOWN_MODE
	const DEXSTATE_UPDATE_UNOWN_MODE
	const DEXSTATE_COLOR_OPTION
	const DEXSTATE_UPDATE_COLOR_OPTION	
	const DEXSTATE_EXIT

EXPORT DEF POKEDEX_SCX EQU 5

Pokedex:
	ldh a, [hWX]
	ld l, a
	ldh a, [hWY]
	ld h, a
	push hl
	ldh a, [hSCX]
	push af
	ld hl, wOptions
	ld a, [hl]
	push af
	set NO_TEXT_SCROLL, [hl]
	ld a, [wStateFlags]
	push af
	xor a
	ld [wStateFlags], a
	ldh a, [hInMenu]
	push af
	ld a, $1
	ldh [hInMenu], a

	xor a
	ldh [hMapAnims], a
	call InitPokedex
	call DelayFrame

.main
	call JoyTextDelay
	ld a, [wJumptableIndex]
	bit 7, a
	jr nz, .exit
	call Pokedex_RunJumptable
	call DelayFrame
	jr .main

.exit
	ld de, SFX_READ_TEXT_2
	call PlaySFX
	call WaitSFX
	call ClearSprites
	ld a, [wCurDexMode]
	ld [wLastDexMode], a

	xor a
	ld [wPokedexShinyToggle], a
	
	pop af
	ldh [hInMenu], a
	pop af
	ld [wStateFlags], a
	pop af
	ld [wOptions], a
	pop af
	ldh [hSCX], a
	pop hl
	ld a, l
	ldh [hWX], a
	ld a, h
	ldh [hWY], a
	ret

InitPokedex:
; The palettes are white from here until the main screen is drawn,
; so there's no need to wait for the cleared tilemap to go out.
	call ClearPalettes
	call ClearSprites
	hlcoord 0, 0
	ld a, ' '
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	call ByteFill
	call Pokedex_LoadAllGFX

	ld hl, wPokedexDataStart
	ld bc, wPokedexDataEnd - wPokedexDataStart
	xor a
	call ByteFill

	xor a
	ld [wJumptableIndex], a
	ld [wPrevDexEntryJumptableIndex], a
	ld [wPrevDexEntryBackup], a
	ld [wPrevDexEntryBackup + 1], a

	call Pokedex_CheckUnlockedUnownMode

	ld a, [wLastDexMode]
	ld [wCurDexMode], a

	call Pokedex_OrderMonsByMode
	call Pokedex_InitCursorPosition
	call Pokedex_GetLandmark
	farcall DrawDexEntryScreenRightEdge
	jmp Pokedex_ResetBGMapMode

Pokedex_CheckUnlockedUnownMode:
	ld a, [wStatusFlags]
	bit STATUSFLAGS_UNOWN_DEX_F, a
	jr nz, .unlocked

	xor a
	ld [wUnlockedUnownMode], a
	ret

.unlocked
	ld a, TRUE
	ld [wUnlockedUnownMode], a
	ret

Pokedex_InitCursorPosition:
; Select the last viewed entry, or the top of the list if it isn't there.
	ld hl, wPrevDexEntry
	ld a, [hli]
	ld d, [hl]
	ld e, a
	or d
	ret z
	ld hl, wDexListingEnd
	ld a, [hli]
	or [hl]
	ret z

	ld bc, 0
.loop
	call Pokedex_GetOrderIndex
	ld a, l
	cp e
	jr nz, .next
	ld a, h
	cp d
	jr z, .found
.next
	inc bc
	ld hl, wDexListingEnd
	ld a, [hli]
	cp c
	jr nz, .loop
	ld a, [hl]
	cp b
	jr nz, .loop
	ret

.found
; scroll as far as the last page at most
	ld hl, wDexListingEnd
	ld a, [hli]
	ld d, [hl]
	sub 7
	ld e, a
	jr nc, .got_last_page
	dec d
	bit 7, d
	jr z, .got_last_page
	ld de, 0
.got_last_page
	ld a, c
	sub e
	ld l, a
	ld a, b
	sbc d
	jr nc, .last_page
	ld d, b
	ld e, c
	ld l, 0
.last_page
	ld a, l
	ld [wDexListingCursor], a
	ld hl, wDexListingScrollOffset
	ld a, e
	ld [hli], a
	ld [hl], d
	ret

Pokedex_SetPrevDexEntry:
; Remember the species in a as the last viewed entry.
	get_species_index
	ld a, l
	ld [wPrevDexEntry], a
	ld a, h
	ld [wPrevDexEntry + 1], a
	ret

Pokedex_GetLandmark:
	ld a, [wMapGroup]
	ld b, a
	ld a, [wMapNumber]
	ld c, a
	call GetWorldMapLocation

	cp LANDMARK_SPECIAL
	jr nz, .load

	ld a, [wBackupMapGroup]
	ld b, a
	ld a, [wBackupMapNumber]
	ld c, a
	call GetWorldMapLocation

.load
	ld [wDexCurLocation], a
	ret

Pokedex_RunJumptable:
	ld a, [wJumptableIndex]
	ld hl, .Jumptable
	call Pokedex_LoadPointer
	jp hl

.Jumptable:
; entries correspond to DEXSTATE_* constants
	dw Pokedex_InitMainScreen
	dw Pokedex_UpdateMainScreen
	dw Pokedex_InitDexEntryScreen
	dw Pokedex_UpdateDexEntryScreen
	dw Pokedex_ReinitDexEntryScreen
	dw Pokedex_InitSearchScreen
	dw Pokedex_UpdateSearchScreen
	dw Pokedex_InitOptionScreen
	dw Pokedex_UpdateOptionScreen
	dw Pokedex_InitSearchResultsScreen
	dw Pokedex_UpdateSearchResultsScreen
	dw Pokedex_InitUnownMode
	dw Pokedex_UpdateUnownMode
	dw Pokedex_InitColorOption
	dw Pokedex_UpdateColorOption	
	dw Pokedex_Exit

Pokedex_IncrementDexPointer:
	ld hl, wJumptableIndex
	inc [hl]
	ret

Pokedex_Exit:
	ld hl, wJumptableIndex
	set 7, [hl]
	ret

Pokedex_InitMainScreen:
	xor a
	ldh [hBGMapMode], a
	call ClearSprites
	xor a
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
	call ByteFill
	farcall DrawPokedexListWindow
	hlcoord 0, 17
	ld de, String_START_SEARCH
	call Pokedex_PlaceString
	ld a, 7
	ld [wDexListingHeight], a
	call Pokedex_PrintListing
	call Pokedex_SetBGMapMode_3ifDMG_4ifCGB
	call Pokedex_ResetBGMapMode
	call Pokedex_DrawMainScreenBG
	ld a, POKEDEX_SCX
	ldh [hSCX], a

	ld a, [wCurDexMode]
	cp DEXMODE_NATIONAL
	ld a, $4a
	jr z, .okay
	ld a, $47
.okay
	ldh [hWX], a
	xor a
	ldh [hWY], a
	call WaitBGMap

	call Pokedex_ResetBGMapMode
	ld a, -1
	ldh [hCurPartySpecies], a
	ld a, CGB_POKEDEX
	call Pokedex_GetCGBLayout
	call Pokedex_UpdateCursorOAM
	farcall DrawPokedexListWindow
	hlcoord 0, 17
	ld de, String_START_SEARCH
	call Pokedex_PlaceString
	ld a, 7
	ld [wDexListingHeight], a
	call Pokedex_PrintListing
	jr Pokedex_IncrementDexPointer

Pokedex_UpdateMainScreen:
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_B
	jr nz, .b
	ld a, [hl]
	and PAD_A
	jr nz, .a
	ld a, [hl]
	and PAD_SELECT
	jr nz, .select
	ld a, [hl]
	and PAD_START
	jr nz, .start
	call Pokedex_ListingHandleDPadInput
	ret nc
	call Pokedex_UpdateCursorOAM
	xor a
	ldh [hBGMapMode], a
	call Pokedex_PrintListing
	call Pokedex_SetBGMapMode3
	jmp Pokedex_ResetBGMapMode

.a
	call Pokedex_GetSelectedMon
	call Pokedex_CheckSeen
	ret z
	ld a, DEXSTATE_DEX_ENTRY_SCR
	ld [wJumptableIndex], a
	ld a, DEXSTATE_MAIN_SCR
	ld [wPrevDexEntryJumptableIndex], a
	ret

.select
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_OPTION_SCR
	ld [wJumptableIndex], a
	xor a
	ldh [hSCX], a
	ld a, $a7
	ldh [hWX], a
	jmp DelayFrame

.start
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_SEARCH_SCR
	ld [wJumptableIndex], a
	xor a
	ldh [hSCX], a
	ld a, $a7
	ldh [hWX], a
	jmp DelayFrame

.b
	ld a, DEXSTATE_EXIT
	ld [wJumptableIndex], a
	ret

Pokedex_InitDexEntryScreen:
	call LowVolume
	xor a ; page 1
	ld [wPokedexStatus], a ; moves machines index
	ld [wPokedexEntryPageNum], a
	ld [wPokedexEntryType], a
	ld [wPokedexEvoStage2], a
	ld [wPokedexEvoStage3], a
	ldh [hBGMapMode], a
	call ClearSprites
; Same ordering as Pokedex_InitMainScreen / Pokedex_InitOptionScreen: draw
; everything into the WRAM shadow, swap the palette, then let WaitBGMap push the
; whole tilemap.
	call Pokedex_GetSelectedMon
	ldh [hCurPartySpecies], a
	call Pokedex_LoadCurrentFootprint
	call Pokedex_DrawDexEntryScreenBG
	call Pokedex_InitArrowCursor
	call Pokedex_GetSelectedMon
	call Pokedex_SetPrevDexEntry
	call Pokedex_DrawFootprint
	farcall DisplayDexEntry
	call Pokedex_GetSelectedMon
	ldh [hCurPartySpecies], a
	ld a, CGB_POKEDEX
	call Pokedex_GetCGBLayout
	call WaitBGMap
	ld a, $a7
	ldh [hWX], a
	ldh a, [hCurPartySpecies]
	call PlayMonCry
	jmp Pokedex_IncrementDexPointer

Pokedex_UpdateDexEntryScreen:
	ld de, DexEntryScreen_ArrowCursorData
	call Pokedex_MoveArrowCursor
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_B
	jr nz, .return_to_prev_screen
	ld a, [hl]
	and PAD_A
	jr nz, .do_menu_action
	ld a, [hl] ;
	and PAD_START ;
	jp nz, Area_Page_map ; show the encounter location on the map
	ld a, [hl]
	and PAD_SELECT ;
	call nz, Pokedex_toggle_shininess_Entry
	call Pokedex_NextOrPreviousDexEntry
	ret nc
	jmp Pokedex_IncrementDexPointer

.do_menu_action
	ld a, [wDexArrowCursorPosIndex]
	ld hl, DexEntryScreen_MenuActionJumptable
	call Pokedex_LoadPointer
	jp hl

.return_to_prev_screen
	ld a, [wLastVolume]
	and a
	jr z, .max_volume
	ld a, MAX_VOLUME
	ld [wLastVolume], a
.max_volume
	call MaxVolume
	ld a, [wPrevDexEntryJumptableIndex]
	ld [wJumptableIndex], a
	ret

Pokedex_Page:
	call Pokedex_GetSelectedMon
	call Pokedex_SetPrevDexEntry
	farjp DisplayDexEntry

Pokedex_toggle_shininess_Entry:
	call Pokedex_toggle_shininess1
; refresh palettes
	call Pokedex_GetSelectedMon ; the Area page reuses wTempSpecies
	ldh [hCurPartySpecies], a
	ld a, CGB_POKEDEX
	call Pokedex_GetCGBLayout
	call Pokedex_RestoreAreaTodIcons

	; add or remove shiny icon
	hlcoord 8, 1
	ld a, [hl]
	cp '<DEX_⁂>'
	jr z, .shinyicon_set
	ld [hl], '<DEX_⁂>'
	jr .done
.shinyicon_set
	ld [hl], ' '
.done	
	jr Pokedex_toggle_shininess2

Pokedex_toggle_shininess_Pics:
	call Pokedex_toggle_shininess1
; refresh palettes
	ld a, CGB_POKEDEX_PICS
	call Pokedex_GetCGBLayout

	; add or remove shiny icon
	hlcoord 4, 11 ; 1, 9 ; 9, 7 ; 0, 9
	ld a, [hl]
	cp '<DEX_⁂>'
	jr z, .shinyicon_set
	ld [hl], '<DEX_⁂>'
	jr .done
.shinyicon_set
	ld [hl], ' '
.done	
	xor a
	ldh [hObjectStructIndex], a
	farcall Pokedex_ReapplyPicsMini
	jr Pokedex_toggle_shininess2

Pokedex_toggle_shininess1:
; toggle the current shininess setting
	ld hl, wPokedexShinyToggle
	bit 0, [hl]
	jr z, .set
	; already set, so clear it
	res 0, [hl]
	ret
	; jr .update_palettes
.set ; bit is not set, so set it
	set 0, [hl]
	ret
Pokedex_toggle_shininess2:
; play sound based on setting
	ld de, SFX_BUMP
	ld a, [wPokedexShinyToggle]
	bit 0, a
	jr z, .got_sound
	ld de, SFX_SHINE
.got_sound
	call PlaySFX
	jmp WaitSFX

Pokedex_ReinitDexEntryScreen:
; Reinitialize the Pokédex entry screen after changing the selected mon.
	call Pokedex_BlackOutBG
; grab the newly selected mon and load its tiles before drawing anything.
	call Pokedex_GetSelectedMon
	call Pokedex_SetPrevDexEntry
	call Pokedex_LoadCurrentFootprint
	call Pokedex_LoadSelectedMonTiles
	call Pokedex_DrawDexEntryScreenBG

	ld a, [wPokedexEntryType]
	cp DEXENTRY_PICS
	jr c, .not_area
	; find first area entry or none?
	xor a
	ld [wPokedexEntryPageNum], a
	ld a, DEXENTRY_PICS
	ld [wPokedexEntryType], a
	call Area_Page
	jr .cont
.not_area
	ld a, [wPokedexEntryType]
	cp DEXENTRY_PICS
	jr nz, .evo
	xor a
	ld [wPokedexEntryPageNum], a
	call Pics_Page
	jr .cont	
.evo
	ld a, [wPokedexEntryType]
	cp DEXENTRY_EVO
	jr nz, .lore
.evo2
	xor a
	ld [wPokedexEntryPageNum], a
	call Evos_Page
	jr .cont

.lore
	cp DEXENTRY_LORE
	jr nz, .basestats_check
	xor a
	ld [wPokedexEntryPageNum], a
	farcall DisplayDexEntry
	jr .cont
.basestats_check
	; so we can preserve the place for easy swithing when comparing base stats
	; since each mon will have the same number and layout of base stats
	ld a, [wPokedexEntryType]
	cp DEXENTRY_BASESTATS
	jr nz, .moves
	
	; dec page, since it's auto inc'd after printing
	ld a, [wPokedexEntryPageNum]
	dec a
	cp $ff ; were we on the max page? would have page num turned to 0, -1 is $ff	
	jr nz, .basestats
	ld a, POKEDEX_STATSPAGE_MAX_PAGE_NUM - 1 ; 3 for vanilla, 4 for EVs.	
.basestats
	ld [wPokedexEntryPageNum], a
	farcall DisplayDexMonStats
	jr .cont

; if not lore or base stats, it's moves
.moves
	; for moves, we can have different numbers of pages.
	; but we can at least keep them on the first move page of the category they were in
	; roll back category if page is 0
	; since it auto inc's category and xors page num after printing last page of move category
	ld a, [wPokedexEntryPageNum]
	and a
	jr nz, .moves_done
; .rollbackcategory
	ld a, [wPokedexEntryType]
	dec a ; make sure the order of the consts is right!!!
	ld [wPokedexEntryType], a
	cp DEXENTRY_BASESTATS
	jr nz, .moves_done
	; if a is now DEXENTRY_BASESTATS, we know we were in LVLUP moves category
	; meaning, the last actuall printed category was for the last const, DEXENTRY_MTS 
	ld a, DEXENTRY_MTS
	ld [wPokedexEntryType], a
.moves_done
	xor a
	ld [wPokedexEntryPageNum], a
	ld [wPokedexStatus], a ; moves machines index
	farcall DisplayDexMonMoves
.cont
	call Pokedex_DrawFootprint
	call Pokedex_LoadSelectedMonTiles
	hlcoord 8, 1
	ld a, [wPokedexShinyToggle]
	bit 0, a
	jr z, .not_shiny
	ld [hl], '<DEX_⁂>'
	jr .shiny_done
.not_shiny
	ld [hl], ' '
.shiny_done
	call WaitBGMap
	call Pokedex_GetSelectedMon
	ldh [hCurPartySpecies], a
	ld a, CGB_POKEDEX
	call Pokedex_GetCGBLayout
	call Pokedex_RestoreAreaTodIcons
	ldh a, [hCurPartySpecies]
	call PlayMonCry
	ld hl, wJumptableIndex
	dec [hl]
	ld a, [wLastDexMode]
	cp -2
	jp z, Pokedex_Handle_Reinit_Evo
	ret

Pokedex_Handle_Reinit_Evo:
	ld a, [wCurDexMode]
	ld [wLastDexMode], a
	jp Pokedex_IncrementDexPointer
	ret

Pokedex_RestoreAreaTodIcons:
; _CGB_Pokedex starts by wiping the whole attrmap. Any screen that redisplays 
; the Area page (Evo, Pics, the map view, the shiny toggle) has to put them 
; back once the dex palette has been reloaded. Does nothing when we aren't on an Area page.
	ld a, [wPokedexEntryType]
	cp DEXENTRY_AREA_NONE
	ret c
	farcall Set_area_tod_icon_attrs
	farjp ApplyAttrmap

DexEntryScreen_ArrowCursorData:
	db PAD_RIGHT | PAD_LEFT, 6
	dwcoord 1, 17  ; INFO
	dwcoord 4, 17  ; STAT
	dwcoord 7, 17  ; MOVES
	dwcoord 11, 17 ; AREA
	dwcoord 14, 17 ; EVO
	dwcoord 17, 17 ; PICS

DexEntryScreen_MenuActionJumptable:
	dw Pokedex_Page
	dw BaseStat_Page
	dw Moves_Page
	dw Area_Page
	dw Evos_Page
	dw Pics_Page ; .SpriteAnim

BaseStat_Page:
	call Pokedex_GetSelectedMon
	farjp DisplayDexMonStats

Moves_Page:
	call Pokedex_GetSelectedMon
	farcall DisplayDexMonMoves
	ldh a, [hCurPartySpecies]
	ldh [hCurSpecies], a
	ld [wTempSpecies], a
	ld [wTempMonSpecies], a
	ret

Area_Page:
	ld a, [wPrevDexEntryJumptableIndex] ; same ram as wSummaryScreenFlags
	push af
	call Pokedex_GetSelectedMon
	xor a
	ldh [hBGMapMode], a
	farcall Pokedex_DetailedArea
	farcall ApplyAttrmap
	call WaitBGMap
	pop af
	ld [wPrevDexEntryJumptableIndex], a ; same ram as wSummaryScreenFlags
	ret

Area_Page_map:
	ld a, [wPrevDexEntryJumptableIndex] ; same ram as wSummaryScreenFlags
	push af
	call LoadTilemapToTempTilemap
	call Pokedex_BlackOutBG
	xor a
	ldh [hSCX], a
	call DelayFrame
	ld a, $7
	ldh [hWX], a
	ld a, $90
	ldh [hWY], a
	call Pokedex_GetSelectedMon
	ld a, [wDexCurLocation]
	ld e, a
	predef Pokedex_GetArea
	call Pokedex_BlackOutBG
    call Pokedex_LoadGFX
    call Pokedex_LoadAnyFootprint    
	call DelayFrame
	xor a
	ldh [hBGMapMode], a
	ld a, $90
	ldh [hWY], a
	ld a, POKEDEX_SCX
	ldh [hSCX], a
	call DelayFrame
; load the tiles before the redisplay:
	call Pokedex_LoadSelectedMonTiles
	call Pokedex_RedisplayDexEntry
	call WaitBGMap
	call Pokedex_GetSelectedMon
	ldh [hCurPartySpecies], a
	ld a, CGB_POKEDEX
	call Pokedex_GetCGBLayout
	call Pokedex_RestoreAreaTodIcons
	pop af
	ld [wPrevDexEntryJumptableIndex], a ; same ram as wSummaryScreenFlags
	ret

Evos_Page:
	ld a, [wPrevDexEntryJumptableIndex] ; same ram as wSummaryScreenFlags
	ld b, a
	ld a, [wPokedexEntryType]
	ld c, a
	ld a, [wPokedexEntryPageNum]
	ld d, a
	push bc
	push de

	xor a
	ld [wSummaryScreenFlags], a
	ld a, [wLastDexMode]
	cp -1
	jr z, .handle_recursed
	cp -2
	jr z, .skip
	ld a, [wCurDexMode]
	ld [wLastDexMode], a
	jr .skip
.handle_recursed
	ld a, -2
	ld [wLastDexMode], a
.skip
	call LoadTilemapToTempTilemap
	call Pokedex_BlackOutBG
	xor a
	ldh [hBGMapMode], a
	ld [wCurDamage], a
	ld [wCurDamage + 1], a
	hlcoord 0, 0
	lb bc, SCREEN_HEIGHT, SCREEN_WIDTH
	call ClearBox
	call WaitBGMap
	xor a
	ldh [hBGMapMode], a
	farcall HDMATransferTilemapToWRAMBank3

	ld a, $1
	ldh [rVBK], a
	ld de, Pokedex_ExtraTiles ; tile 19
	ld hl, vTiles2 tile $62
	lb bc, BANK(Pokedex_ExtraTiles), 27 ; 30 ; 10
	call Request2bpp
	call Pokedex_LoadInversedFont
	ld a, $0
	ldh [rVBK], a
	call DelayFrame

	ld a, CGB_POKEDEX_EVO
	call Pokedex_GetCGBLayout
; Set the "full redraw" flag here.
	xor a
	ld [wCurDamage + 2], a
	.nextpage_jump
	xor a
	ldh [hBGMapMode], a
	call ClearSprites
	call Pokedex_GetSelectedMon
	ldh [hCurPartySpecies], a
	push af
	farcall DisplayDexMonEvos
; The order of these matters.
	call WaitBGMap
	call DelayFrame
	call DelayFrame
	farcall _CGB_Pokedex_EvoPage_PalsOnly
	pop af
	ldh [hCurPartySpecies], a 
	ld [wTempSpecies], a
	ldh [hCurSpecies], a
	ld [wTempMonSpecies], a
	ld a, DEXENTRY_EVO
	ld [wPokedexEntryType], a
.evopage_loop
	callfar PlaySpriteAnimations
	call JoyTextDelay
	ld hl, hJoyPressed
	ld a, [hl]
	bit B_BUTTON_F, a
	jr nz, .evo_exit
	ld a, [wSummaryScreenFlags] ; page/continue evo line flag
	and a
	jr z, .no_second_page
	ld hl, hJoyPressed
	ld a, [hl]
	bit A_BUTTON_F, a
	jp nz, .flip_page
.no_second_page
	ld hl, hJoyLast
	ld a, [hl]
	and D_UP
	jr nz, .up_or_down_pressed
	ld a, [hl]
	and D_DOWN
	jr nz, .up_or_down_pressed
	call DelayFrame
	jr .evopage_loop
.up_or_down_pressed
	call Pokedex_NextOrPreviousDexEntry
	jr nc, .evopage_loop
	ld a, -1
	ld [wLastDexMode], a
.evo_exit
	call Pokedex_BlackOutBG
	call DelayFrame
	xor a
	ldh [hBGMapMode], a
	call ClearSprites
	call Pokedex_LoadCurrentFootprint
	call Pokedex_DrawFootprint
	call Pokedex_LoadPageNums
	ld a, $90
	ldh [hWY], a
	ld a, POKEDEX_SCX
	ldh [hSCX], a
	farcall DrawDexEntryScreenRightEdge
	call DelayFrame
; load the tiles before the redisplay
	call Pokedex_LoadSelectedMonTiles
	call Pokedex_RedisplayDexEntry
	pop de
	pop bc
	ld a, b
	ld [wPrevDexEntryJumptableIndex], a ; same ram as wSummaryScreenFlags
	ld a, c
	ld [wPokedexEntryType], a
	ld a, d
	ld [wPokedexEntryPageNum], a
	ld a, [wLastDexMode]
	cp -1
	jp z, Evos_Page
	cp -2
	jp z, Pokedex_ReinitDexEntryScreen

	hlcoord 8, 1
	ld a, [wPokedexShinyToggle]
	bit 0, a
	jr z, .not_shiny
	ld [hl], '<DEX_⁂>'
	jr .shiny_done
.not_shiny
	ld [hl], ' '
.shiny_done	
	call WaitBGMap
; stay black until the whole map is in VRAM, then bring the colours up on the
; finished screen - loading the palette earlier lit the Evo page back up for
; the frames the map push was still running
	call Pokedex_GetSelectedMon
	ldh [hCurPartySpecies], a
	ld a, CGB_POKEDEX
	call Pokedex_GetCGBLayout
	jmp Pokedex_RestoreAreaTodIcons

.flip_page
; Flipping to the next set of four only changes the slots, so tell
; DisplayDexMonEvos to redraw those and leave the border alone. wCurDamage + 2 is
; free here - DisplayDexMonEvos overwrites it with the species once it has
; finished the stage 1 row.
	ld a, TRUE
	ld [wCurDamage + 2], a
	ld a, [wCurDamage + 1]
	cp -1
	jp nz, .inc_evopage; .nextpage_jump
	xor a
	ld [wCurDamage], a
	jp .nextpage_jump
.inc_evopage
	ld a, [wCurDamage]
	inc a
	ld [wCurDamage], a
	jp .nextpage_jump

; SpriteAnim:
Pics_Page:
	ld a, [wPrevDexEntryJumptableIndex] ; same ram as wSummaryScreenFlags
	ld b, a
	ld a, [wPokedexEntryType]
	ld c, a
	ld a, [wPokedexEntryPageNum]
	ld d, a
	push bc
	push de
	ld a, [wLastDexMode]
	cp -1
	jr z, .handle_recursed
	cp -2
	jr z, .skip
	ld a, [wCurDexMode]
	ld [wLastDexMode], a
	jr .skip
.handle_recursed
	ld a, -2
	ld [wLastDexMode], a
.skip
	call LoadTilemapToTempTilemap
	hlcoord 0, 0
	lb bc, SCREEN_HEIGHT, SCREEN_WIDTH
	call ClearBox	
	call Pokedex_BlackOutBG
; the blackout only reaches the screen on the next palette update, so without
; this the tail of the previous page is still on screen for a frame.
	call DelayFrame
	farcall HDMATransferTilemapToWRAMBank3	
	call ClearSprites
	call DisableSpriteUpdates
	callfar ClearSpriteAnims2
	xor a
	ldh [hBGMapMode], a
	ldh [hSCX], a
	ld a, $7
	ldh [hWX], a
	ld a, $90
	ldh [hWY], a

	ld de, Pokedex_ExtraTiles tile 19
	ld hl, vTiles2 tile $6d
	lb bc, BANK(Pokedex_ExtraTiles), 11
	call Request2bpp

	ld de, Pokedex_PicsPageBorderTiles
	ld hl, vTiles2 tile $75
	lb bc, BANK(Pokedex_PicsPageBorderTiles), 8
	call Request2bpp

	ldh a, [hCurPartySpecies]
	ldh [hCurSpecies], a
	ld [wTempSpecies], a
	ld [wTempMonSpecies], a
	call GetBaseData
; the palette is applied at the end, just before WaitBGMap.
	call Pokedex_GetSelectedMon

	hlcoord 0, 0
	lb bc, SCREEN_HEIGHT, SCREEN_WIDTH
	call ClearBox	

	farcall Dex_Pics_DrawBorder

	hlcoord 8, 10
	ld a, $4d ; No
	ld [hli], a
	ld a, $e8 ; .
	ld [hli], a
	ld de, wTempSpecies

	call GetPokemonNumber
	hlcoord 10, 10
	call PlaceString

	hlcoord 6, 11 ; 2, 11 ; 1, 9
	call GetPokemonName
	call PlaceString
	xor a
	ld [wSummaryScreenFlags], a
	farcall Pokedex_PlaceAnimatedFrontpic
	farcall Pokedex_PlaceBackPic
; place the icon before the push.
	farcall Pokedex_place_Mon_Icon
	ld hl, wSummaryScreenFlags
	set 6, [hl]
	; palette last. hlcoord writes go straight to VRAM - WaitBGMap only waits
	; for vblank, it doesn't push - so Dex_Pics_DrawBorder puts the border
	; and the three pic-box interiors on screen the instant it runs.
	; Those interiors are filled with tile $7f, which only exists in VRAM bank 1
	; (Pokedex_LoadPageNums writes it there), so on the bank this page displays
	; they read as blank and show as three white boxes.
	; The frontpic, backpic and icon then cover them one at a time as their
	; tiles finish loading. Restoring the palette here rather than before the
	; border keeps the screen black until all three are in place.
	ld a, CGB_POKEDEX_PICS
	call Pokedex_GetCGBLayout
	farcall Pokedex_ReapplyPicsMini
	call WaitBGMap
	callfar PlaySpriteAnimations
	xor a
	ld [wPokedexEntryType], a
.spritepage_loop
	callfar PlaySpriteAnimations
	ld hl, wSummaryScreenFlags
	bit 6, [hl]
	jr z, .no_extra_icon_anim
	callfar PlaySpriteAnimations
.no_extra_icon_anim
	farcall Pokedex_StepFrontpicAnim
	call JoyTextDelay
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_SELECT ; toggle shininess
	jp nz, .toggle_shininess
	ld a, [hl]
	and PAD_START
	push hl
	call nz, .toCry
	pop hl
	ld a, [hl]
	bit B_BUTTON_F, a
	jr nz, .sprite_b
	ld hl, hJoyLast
	ld a, [hl]
	and D_UP
	jr nz, .up_or_down_pressed
	ld a, [hl]
	and D_DOWN
	jr nz, .up_or_down_pressed
	call DelayFrame
	jr .spritepage_loop
.up_or_down_pressed
	ld a, -1
	ld [wLastDexMode], a
	call Pokedex_NextOrPreviousDexEntry
	call Pokedex_GetSelectedMon
	ldh [hCurPartySpecies], a
	pop de
	pop bc
	ld a, b
	ld [wPrevDexEntryJumptableIndex], a ; same ram as wSummaryScreenFlags
	ld a, c
	ld [wPokedexEntryType], a
	ld a, d
	ld [wPokedexEntryPageNum], a
	jp Pics_Page
.sprite_b
	call Pokedex_BlackOutBG
	call DelayFrame
	xor a
	ldh [hBGMapMode], a
	call ClearSprites
; The screen is already black from the palette, so reload only the GFX that
; the Pics page overwrote and leave the LCD on. Pokedex_LoadAllGFX toggles the
; LCD repeatedly (white flashes) and reloads fonts with the LCD on (garbled).
	call Pokedex_LoadPageNums
	call Pokedex_LoadGFX ; restores vTiles2 $31-$7f, including the Pics border tiles
; The Pics backpic is loaded into VRAM bank 1 at vTiles0 tile $d0, overlapping
; the inverted font area. Evos_Page only reloads 36 of those 128 font tiles, so
; restore the full preload here. Get1bpp uses the VBlank-safe request path
; while the LCD is on; unlike Pokedex_InvertTiles it never writes VRAM directly.
	call Pokedex_PreloadEvoFont
	call Pokedex_LoadCurrentFootprint
	call Pokedex_DrawFootprint
	ld a, $90
	ldh [hWY], a
	ld a, POKEDEX_SCX
	ldh [hSCX], a
	farcall DrawDexEntryScreenRightEdge
	call DelayFrame
	call Pokedex_LoadSelectedMonTiles
	call Pokedex_RedisplayDexEntry
	pop de
	pop bc
	ld a, b
	ld [wPrevDexEntryJumptableIndex], a ; same ram as wSummaryScreenFlags
	ld a, c
	ld [wPokedexEntryType], a
	ld a, d
	ld [wPokedexEntryPageNum], a
	ld a, [wLastDexMode]
	cp -2
	jp z, Pokedex_ReinitDexEntryScreen
	hlcoord 8, 1
	ld a, [wPokedexShinyToggle]
	bit 0, a
	jr z, .not_shiny
	ld [hl], '<DEX_⁂>'
	jr .shiny_done
.not_shiny
	ld [hl], ' '
.shiny_done	
; Stay black until the map is fully in VRAM, so the Pics
; page can't flash back up while the push is still running.
; WaitBGMap can time out before both halves are pushed, so use the
; guaranteed one-frame tile-and-attribute copy instead.
	ld b, 3 ; tiles and attributes at once, keep any pending palette update
	farcall _SafeCopyTilemapAtOnce
	call Pokedex_GetSelectedMon
	ldh [hCurPartySpecies], a
	ld a, CGB_POKEDEX
	call Pokedex_GetCGBLayout
	jmp Pokedex_RestoreAreaTodIcons
.toggle_shininess:
	xor a
	ldh [hBGMapMode], a
	call Pokedex_toggle_shininess_Pics ; also sets the icon palette, before the SFX
	call WaitBGMap
	jp .spritepage_loop

.toCry:
	call Pokedex_GetSelectedMon
	ld a, [wTempSpecies]
	call GetCryIndex
	ld e, c
	ld d, b
	jmp PlayCry

Pokedex_RedisplayDexEntry:
	call Pokedex_DrawDexEntryScreenBG
	call Pokedex_GetSelectedMon
	call SafeLoadTempTilemapToTilemap
	jmp Pokedex_DrawFootprint

Pokedex_InitOptionScreen:
	xor a
	ldh [hBGMapMode], a
	call ClearSprites
	call Pokedex_DrawOptionScreenBG
	call Pokedex_InitArrowCursor
	ld [wDexArrowCursorPosIndex], a
	call Pokedex_DisplayModeDescription
	call WaitBGMap
	ld a, CGB_POKEDEX_SEARCH_OPTION
	call Pokedex_GetCGBLayout
	jmp Pokedex_IncrementDexPointer

Pokedex_UpdateOptionScreen:
	ld de, .ArrowCursorData
	ld a, [wUnlockedUnownMode]
	and a
	jr nz, .okay
	ld de, .NoUnownModeArrowCursorData
	ld a, [wStatusFlags]
	bit STATUSFLAGS_MOVEDEX_F, a
	jr nz, .okay
	ld de, .NoMovedexArrowCursorData
.okay
	call Pokedex_MoveArrowCursor
	call c, Pokedex_DisplayModeDescription
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_SELECT | PAD_B
	jr nz, .return_to_main_screen
	ld a, [hl]
	and PAD_A
	jr nz, .do_menu_action
	ret

.do_menu_action
	ld a, [wDexArrowCursorPosIndex]
	ld hl, .MenuActionJumptable
	call Pokedex_LoadPointer
	jp hl

.return_to_main_screen
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_MAIN_SCR
	ld [wJumptableIndex], a
	ret

.NoMovedexArrowCursorData:
	db PAD_UP | PAD_DOWN, 4
	dwcoord 2,  5 ; COLOR
	dwcoord 2,  6 ; ABC
	dwcoord 2,  7 ; JOHTO
	dwcoord 2,  8 ; NATIONAL

.NoUnownModeArrowCursorData:
	db PAD_UP | PAD_DOWN, 5
	dwcoord 2,  5 ; COLOR
	dwcoord 2,  6 ; ABC
	dwcoord 2,  7 ; JOHTO
	dwcoord 2,  8 ; NATIONAL
	dwcoord 2,  9 ; MOVEDEX

.ArrowCursorData:
	db PAD_UP | PAD_DOWN, 6
	dwcoord 2,  5 ; COLOR
	dwcoord 2,  6 ; ABC
	dwcoord 2,  7 ; JOHTO
	dwcoord 2,  8 ; NATIONAL
	dwcoord 2,  9 ; MOVEDEX
	dwcoord 2, 10 ; UNOWN

.MenuActionJumptable:
	dw .MenuAction_ColorOption
	dw .MenuAction_ABCMode
	dw .MenuAction_JohtoMode
	dw .MenuAction_NationalMode
	dw .MenuAction_Movedex
	dw .MenuAction_UnownMode

.MenuAction_JohtoMode:
	ld b, DEXMODE_JOHTO
	jr .ChangeMode

.MenuAction_NationalMode:
	ld b, DEXMODE_NATIONAL
	jr .ChangeMode

.MenuAction_ABCMode:
	ld b, DEXMODE_ABC

.ChangeMode:
	ld a, [wCurDexMode]
	cp b
	jr z, .skip_changing_mode ; Skip if new mode is same as current.

	ld a, b
	ld [wCurDexMode], a
	call Pokedex_OrderMonsByMode
	call Pokedex_DisplayChangingModesMessage
	xor a
	ld [wDexListingScrollOffset], a
	ld [wDexListingScrollOffset + 1], a
	ld [wDexListingCursor], a
	call Pokedex_InitCursorPosition

.skip_changing_mode
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_MAIN_SCR
	ld [wJumptableIndex], a
	ret

.MenuAction_ColorOption
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_COLOR_OPTION
	ld [wJumptableIndex], a
	ret

.MenuAction_Movedex:
	call Pokedex_BlackOutBG
	farcall Movedex
; The Movedex replaces the dex tiles and shares the variables of the list.
	call Pokedex_LoadAllGFX
	call Pokedex_OrderMonsByMode
	ld a, DEXSTATE_OPTION_SCR
	ld [wJumptableIndex], a
	ret

.MenuAction_UnownMode:
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_UNOWN_MODE
	ld [wJumptableIndex], a
	ret

Pokedex_InitSearchScreen:
	xor a
	ldh [hBGMapMode], a
	call ClearSprites
	call Pokedex_LoadSlowpokeGFX ; restoring our precious Slowpoke Sprite
	call Pokedex_DrawSearchScreenBG
	call Pokedex_InitArrowCursor
	ld a, NORMAL + 1
	ld [wDexSearchMonType1], a
	xor a
	ld [wDexSearchMonType2], a
	call Pokedex_PlaceSearchScreenTypeStrings
	xor a
	ld [wDexSearchSlowpokeFrame], a
	call WaitBGMap
	ld a, CGB_POKEDEX_SEARCH_OPTION
	call Pokedex_GetCGBLayout
	farcall DoDexSearchSlowpokeFrame
	jmp Pokedex_IncrementDexPointer

Pokedex_UpdateSearchScreen:
	ld de, .ArrowCursorData
	call Pokedex_MoveArrowCursor
	call Pokedex_UpdateSearchMonType
	call c, Pokedex_PlaceSearchScreenTypeStrings
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_START | PAD_B
	jr nz, .cancel
	ld a, [hl]
	and PAD_A
	jr nz, .do_menu_action
	ret

.do_menu_action
	ld a, [wDexArrowCursorPosIndex]
	ld hl, .MenuActionJumptable
	call Pokedex_LoadPointer
	jp hl

.cancel
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_MAIN_SCR
	ld [wJumptableIndex], a
	ret

.ArrowCursorData:
	db PAD_UP | PAD_DOWN, 4
	dwcoord 2, 5  ; TYPE 1
	dwcoord 2, 7  ; TYPE 2
	dwcoord 2, 13 ; BEGIN SEARCH
	dwcoord 2, 15 ; CANCEL

.MenuActionJumptable:
	dw .MenuAction_MonSearchType
	dw .MenuAction_MonSearchType
	dw .MenuAction_BeginSearch
	dw .MenuAction_Cancel

.MenuAction_MonSearchType:
	call Pokedex_NextSearchMonType
	jmp Pokedex_PlaceSearchScreenTypeStrings

.MenuAction_BeginSearch:
	call Pokedex_SearchForMons
	farcall AnimateDexSearchSlowpoke
	ld hl, wDexSearchResultCount
	ld a, [hli]
	or [hl]
	jr nz, .show_search_results

; No mon with matching types was found.
	call Pokedex_OrderMonsByMode
	call Pokedex_DisplayTypeNotFoundMessage
	xor a
	ldh [hBGMapMode], a
	call Pokedex_DrawSearchScreenBG
	call Pokedex_InitArrowCursor
	call Pokedex_PlaceSearchScreenTypeStrings
	jmp WaitBGMap

.show_search_results
	ld a, [hld]
	ld [wDexListingEnd + 1], a
	ld a, [hl]
	ld [wDexListingEnd], a
	ld hl, wDexListingScrollOffset
	ld a, [hli]
	ld [wDexListingScrollOffsetBackup], a
	ld a, [hl]
	ld [wDexListingScrollOffsetBackup + 1], a
	ld a, [wDexListingCursor]
	ld [wDexListingCursorBackup], a
	ld hl, wPrevDexEntry
	ld a, [hli]
	ld [wPrevDexEntryBackup], a
	ld a, [hl]
	ld [wPrevDexEntryBackup + 1], a
	xor a
	ld [wDexListingScrollOffset], a
	ld [wDexListingScrollOffset + 1], a
	ld [wDexListingCursor], a
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_SEARCH_RESULTS_SCR
	ld [wJumptableIndex], a
	ret

.MenuAction_Cancel:
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_MAIN_SCR
	ld [wJumptableIndex], a
	ret

Pokedex_InitSearchResultsScreen:
	xor a
	ldh [hBGMapMode], a
	xor a
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	call ByteFill
	call Pokedex_SetBGMapMode4
	call Pokedex_ResetBGMapMode
	farcall DrawPokedexSearchResultsWindow
	call Pokedex_PlaceSearchResultsTypeStrings
	ld a, 4
	ld [wDexListingHeight], a
	call Pokedex_PrintListing
	call Pokedex_SetBGMapMode3
	call Pokedex_ResetBGMapMode
	call Pokedex_DrawSearchResultsScreenBG
	ld a, POKEDEX_SCX
	ldh [hSCX], a
	ld a, $4a
	ldh [hWX], a
	xor a
	ldh [hWY], a
	call WaitBGMap
	call Pokedex_ResetBGMapMode
	farcall DrawPokedexSearchResultsWindow
	call Pokedex_PlaceSearchResultsTypeStrings
	call Pokedex_UpdateSearchResultsCursorOAM
	ld a, -1
	ldh [hCurPartySpecies], a
	ld a, CGB_POKEDEX
	call Pokedex_GetCGBLayout
	jmp Pokedex_IncrementDexPointer

Pokedex_UpdateSearchResultsScreen:
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_B
	jr nz, .return_to_search_screen
	ld a, [hl]
	and PAD_A
	jr nz, .go_to_dex_entry
	call Pokedex_ListingHandleDPadInput
	ret nc
	call Pokedex_UpdateSearchResultsCursorOAM
	xor a
	ldh [hBGMapMode], a
	call Pokedex_PrintListing
	call Pokedex_SetBGMapMode3
	jmp Pokedex_ResetBGMapMode

.go_to_dex_entry
	call Pokedex_GetSelectedMon
	call Pokedex_CheckSeen
	ret z
	ld a, DEXSTATE_DEX_ENTRY_SCR
	ld [wJumptableIndex], a
	ld a, DEXSTATE_SEARCH_RESULTS_SCR
	ld [wPrevDexEntryJumptableIndex], a
	ret

.return_to_search_screen
	ld hl, wDexListingScrollOffsetBackup
	ld a, [hli]
	ld [wDexListingScrollOffset], a
	ld a, [hl]
	ld [wDexListingScrollOffset + 1], a
	ld a, [wDexListingCursorBackup]
	ld [wDexListingCursor], a
	ld hl, wPrevDexEntryBackup
	ld a, [hli]
	ld [wPrevDexEntry], a
	ld a, [hl]
	ld [wPrevDexEntry + 1], a
	call Pokedex_BlackOutBG
	call ClearSprites
	call Pokedex_OrderMonsByMode
	ld a, DEXSTATE_SEARCH_SCR
	ld [wJumptableIndex], a
	xor a
	ldh [hSCX], a
	ld a, $a7
	ldh [hWX], a
	ret

Pokedex_InitUnownMode:
	call Pokedex_LoadUnownFont
	call Pokedex_DrawUnownModeBG
	xor a
	ld [wDexCurUnownIndex], a
	call Pokedex_LoadUnownFrontpicTiles
	call Pokedex_UnownModePlaceCursor
	farcall PrintUnownWord
	call WaitBGMap
	ld a, CGB_POKEDEX_UNOWN_MODE
	call Pokedex_GetCGBLayout
	jmp Pokedex_IncrementDexPointer

Pokedex_UpdateUnownMode:
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_A | PAD_B
	jr nz, .a_b
	jr Pokedex_UnownModeHandleDPadInput

.a_b
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_OPTION_SCR
	ld [wJumptableIndex], a
	call DelayFrame
	call Pokedex_CheckDMG
IF USE_COMPRESSED_POKEDEX_GFX == TRUE
	jr nz, .decompress
ELSE
	jp nz, Pokedex_LoadGFX
ENDC
	farcall LoadDMGPokedexGFX2
IF USE_COMPRESSED_POKEDEX_GFX == TRUE
	jr .done

.decompress
	ld hl, PokedexLZ
	ld de, vTiles2 tile $31
	lb bc, BANK(PokedexLZ), 58
	call DecompressRequest2bpp
.done
ENDC
	ret

Pokedex_UnownModeHandleDPadInput:
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_RIGHT
	jr nz, .right
	ld a, [hl]
	and PAD_LEFT
	jr nz, .left
	ret

.right
	ld a, [wDexUnownCount]
	ld e, a
	ld hl, wDexCurUnownIndex
	ld a, [hl]
	inc a
	cp e
	ret nc
	ld a, [hl]
	inc [hl]
	jr .update

.left
	ld hl, wDexCurUnownIndex
	ld a, [hl]
	and a
	ret z
	ld a, [hl]
	dec [hl]

.update
	push af
	xor a
	ldh [hBGMapMode], a
	pop af
	call Pokedex_UnownModeEraseCursor
	call Pokedex_LoadUnownFrontpicTiles
	call Pokedex_UnownModePlaceCursor
	farcall PrintUnownWord
	ld a, $1
	ldh [hBGMapMode], a
	call DelayFrame
	jmp DelayFrame

Pokedex_UnownModeEraseCursor:
	ld c, ' '
	jr Pokedex_UnownModeUpdateCursorGfx

Pokedex_UnownModePlaceCursor:
	ld a, [wDexCurUnownIndex]
	ld c, FIRST_UNOWN_CHAR + NUM_UNOWN ; diamond cursor

Pokedex_UnownModeUpdateCursorGfx:
	ld e, a
	ld d, 0
	ld hl, UnownModeLetterAndCursorCoords + 2
rept 4
	add hl, de
endr
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld [hl], c
	ret

Pokedex_NextOrPreviousDexEntry:
	ld a, [wDexListingCursor]
	ld [wBackupDexListingCursor], a
	ld hl, wDexListingScrollOffset
	ld a, [hli]
	ld [wBackupDexListingPage], a
	ld a, [hl]
	ld [wBackupDexListingPage + 1], a
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, .up
	ld a, [hl]
	and PAD_DOWN
	jr nz, .down
	and a
	ret

.up
	call Pokedex_ListingMoveCursorUp
	jr nc, .nope
	call Pokedex_GetSelectedMon
	call Pokedex_CheckSeen
	jr nz, .yep
	jr .up

.down
	call Pokedex_ListingMoveCursorDown
	jr nc, .nope
	call Pokedex_GetSelectedMon
	call Pokedex_CheckSeen
	jr nz, .yep
	jr .down

.yep
	scf
	ret

.nope
	ld a, [wBackupDexListingCursor]
	ld [wDexListingCursor], a
	ld hl, wBackupDexListingPage
	ld a, [hli]
	ld [wDexListingScrollOffset], a
	ld a, [hl]
	ld [wDexListingScrollOffset + 1], a
	and a
	ret

Pokedex_ListingHandleDPadInput:
; Handles D-pad input for a list of Pokémon.
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_UP
	jr nz, Pokedex_ListingMoveCursorUp
	ld a, [hl]
	and PAD_DOWN
	jr nz, Pokedex_ListingMoveCursorDown
; the rest only matters if the list is longer than a page
	ld a, [wDexListingHeight]
	ld d, a
	ld a, [wDexListingEnd + 1]
	and a
	jr nz, .has_pages
	ld a, [wDexListingEnd]
	ld e, a
	ld a, d
	cp e
	jmp nc, Pokedex_ListingPosStayedSame
.has_pages
	ld a, [hl]
	and PAD_LEFT
	jr nz, Pokedex_ListingMoveUpOnePage
	ld a, [hl]
	and PAD_RIGHT
	jr nz, Pokedex_ListingMoveDownOnePage
	jmp Pokedex_ListingPosStayedSame

Pokedex_ListingMoveCursorUp:
	ld hl, wDexListingCursor
	ld a, [hl]
	and a
	jr z, .try_scrolling
	dec [hl]
	jmp Pokedex_ListingPosChanged
.try_scrolling
	ld hl, wDexListingScrollOffset
	ld a, [hli]
	or [hl]
	jmp z, Pokedex_ListingPosStayedSame
	dec hl
	ld a, [hl]
	sub 1
	ld [hli], a
	jmp nc, Pokedex_ListingPosChanged
	dec [hl]
	jr Pokedex_ListingPosChanged

Pokedex_ListingMoveCursorDown:
	call Pokedex_GetListingPosition
	inc bc
	call Pokedex_CompareListingEnd
	jr nc, Pokedex_ListingPosStayedSame
	ld a, [wDexListingHeight]
	ld d, a
	ld hl, wDexListingCursor
	ld a, [hl]
	inc a
	cp d
	jr nc, .try_scrolling
	inc [hl]
	jr Pokedex_ListingPosChanged
.try_scrolling
	ld hl, wDexListingScrollOffset
	inc [hl]
	jr nz, Pokedex_ListingPosChanged
	inc hl
	inc [hl]
	jr Pokedex_ListingPosChanged

Pokedex_ListingMoveUpOnePage:
	ld hl, wDexListingScrollOffset
	ld a, [hli]
	or [hl]
	jr z, Pokedex_ListingPosStayedSame
	ld b, [hl]
	dec hl
	ld a, [hl]
	sub d
	ld c, a
	jr nc, .got_offset
	dec b
	bit 7, b
	jr z, .got_offset
; If we're already less than page away from the top, go to the top.
	ld bc, 0
.got_offset
	ld a, c
	ld [hli], a
	ld [hl], b
	jr Pokedex_ListingPosChanged

Pokedex_ListingMoveDownOnePage:
; When moving down a page, the return value always report a change in position.
	ld hl, wDexListingScrollOffset
	ld a, [hli]
	ld b, [hl]
	add d
	ld c, a
	jr nc, .no_carry
	inc b
.no_carry
	push bc ; one page down
	ld a, c
	add d
	ld c, a
	jr nc, .no_carry_2
	inc b
.no_carry_2
	call Pokedex_CompareListingEnd
	pop bc
	jr c, .got_offset
; The last page is less than a page away, so go there.
	ld hl, wDexListingEnd
	ld a, [hli]
	ld b, [hl]
	sub d
	ld c, a
	jr nc, .got_offset
	dec b
.got_offset
	ld hl, wDexListingScrollOffset
	ld a, c
	ld [hli], a
	ld [hl], b
	jr Pokedex_ListingPosChanged

Pokedex_CompareListingEnd:
; Return carry if position bc is in the list.
	ld hl, wDexListingEnd
	ld a, c
	sub [hl]
	inc hl
	ld a, b
	sbc [hl]
	ret

Pokedex_GetListingPosition:
; Return the position of the cursor in the list in bc.
	ld hl, wDexListingScrollOffset
	ld a, [hli]
	ld b, [hl]
	ld hl, wDexListingCursor
	add [hl]
	ld c, a
	ret nc
	inc b
	ret

Pokedex_ListingPosStayedSame:
	and a
	ret

Pokedex_ListingPosChanged:
	scf
	ret

Pokedex_FillColumn:
; Fills a column starting at hl, going downwards.
; b is the height of the column, and a is the tile it's filled with.
	push de
	ld de, SCREEN_WIDTH
.loop
	ld [hl], a
	add hl, de
	dec b
	jr nz, .loop
	pop de
	ret

Pokedex_DrawMainScreenBG:
; Draws the left sidebar and the bottom bar on the main screen.
	hlcoord 0, 17
	ld de, String_START_SEARCH
	call Pokedex_PlaceString
	ld a, $32
	hlcoord 0, 0
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	call ByteFill
	hlcoord 0, 0
	lb bc, 7, 7
	call Pokedex_PlaceBorder
	hlcoord 1, 10
	lb bc, 5, 5
	call Pokedex_PlaceBorder
	hlcoord 3, 11
	ld de, String_SEEN
	call Pokedex_PlaceString
	ld hl, wPokedexSeen
	ld b, wEndPokedexSeen - wPokedexSeen
	call CountSetBits
	hlcoord 3, 12
	call PrintSetBitCount
	hlcoord 3, 14
	ld de, String_OWN
	call Pokedex_PlaceString
	ld hl, wPokedexCaught
	ld b, wEndPokedexCaught - wPokedexCaught
	call CountSetBits
	hlcoord 3, 15
	call PrintSetBitCount
	hlcoord 0, 17
	ld de, String_SELECT_OPTION
	call Pokedex_PlaceString
	hlcoord 8, 1
	ld b, 7
	ld a, $54
	call Pokedex_FillColumn
	hlcoord 8, 9
	ld b, 7
	ld a, $54
	call Pokedex_FillColumn
	hlcoord 8, 0
	ld [hl], $59
	hlcoord 8, 8
	ld [hl], $53
;	hlcoord 8, 9
;	ld [hl], $54
	hlcoord 8, 16
	ld [hl], $5b
	jmp Pokedex_PlaceFrontpicTopLeftCorner

String_SEEN:
	db "Seen", -1
String_OWN:
	db "Own", -1
String_SELECT_OPTION:
	db $32, $3b, $48, $49, $43, $4a, $4b, $4c, $56 ; PAD_SELECT > OPTION
	; fallthrough
String_START_SEARCH:
	db $32, $32, $3b, $41, $42, $43, $44, $45, $46, $47, -1 ; PAD_START > SEARCH

Pokedex_DrawDexEntryScreenBG:
	hlcoord 0, 0
	lb bc, 15, 18
	call Pokedex_PlaceBorder
	hlcoord 19, 0
	ld [hl], $34
	hlcoord 19, 1
	ld a, ' '
	ld b, 15
	call Pokedex_FillColumn
	ld [hl], $39

; PAD_SELECT > SHINY and PAD_START > MAP.
	hlcoord 1, 0
	ld de, .ButtonBanner
	call Pokedex_PlaceString
; clear the row for bottom menu
	hlcoord 1, 17
	ld bc, SCREEN_WIDTH - 2
	ld a, ' '
	call ByteFill
; erase the bottom half of screen where info will go
	lb bc, 8, SCREEN_WIDTH - 1 ; 8 tiles high, 19 tiles wide
	hlcoord 1, 8 
	call ClearBox
; horizonal skinny line ending in the page num tab
	hlcoord 1, 8
	ld bc, 19
	ld a, $55
	call ByteFill
; plain horizontal line
	hlcoord 8, 5
	ld a, $4e ; VRAM 1
	ld bc, 12
	call ByteFill
; place species name
	ld a, [wTempSpecies]
	ldh [hCurSpecies], a
	farcall DisplayDexMonType_CustomGFX
	call GetPokemonName
	hlcoord 9, 3
	call PlaceString ; mon species	
; .print_dex_num ; Print dex number
	hlcoord 10, 1
	ld a, $4d ; No
	ld [hli], a
	ld a, $e8 ; .
	ld [hli], a
	ld de, wTempSpecies

	call GetPokemonNumber
	hlcoord 12, 1
	call PlaceString
; up/down arrow indicators
	hlcoord 19, 0
	ld [hl], $3f
	hlcoord 19, 16
	ld [hl], $40
; place bottom row menu
	hlcoord 0, 17
	ld de, .MenuItems
	call Pokedex_PlaceString
	call Pokedex_PlaceFrontpicTopLeftCorner
; Check to see if we caught it.  Get out of here if we haven't.
	ld a, [wTempSpecies]
	call CheckCaughtMon
	ret z
; place Caught ball icon
	hlcoord 16, 1
	ld [hl], $4f ; pokeball icon
	ret

.ButtonBanner:
	db $57, \ ; text border - left
		$48, $49, $43, $44, $5f, $60, \ ; PAD_SELECT > SHINY
		$58, $34, $57, \ ; text border - right, top, text border - left
		$41, $42, $43, $5d, $5e, $7f, \ ; PAD_START > MAP
		$58, -1 ; new curved text border, right

.MenuItems:
	db $3b, " ", $79, $7a, " ", \ ; INFO
		$71, $72, " ", \ ; STATS
		$74, $75, $76, " ", \ ; MOVES
		$77, $78, " ", \ ; AREA
		$7d, $7e, \ ; EVO
		$31, $7b, $7c, -1 ; PICS

Pokedex_DrawNewDexEntryScreenBG:
	hlcoord 0, 0
	lb bc, 15, 18
	call Pokedex_PlaceBorder
	hlcoord 19, 0
	ld [hl], $34
	hlcoord 19, 1
	ld a, ' '
	ld b, 15
	call Pokedex_FillColumn
	ld [hl], $39

; clear the row for bottom menu
	hlcoord 1, 17
	ld bc, SCREEN_WIDTH - 2
	ld a, ' '
	call ByteFill
	ld c, 4
	call DelayFrames
; erase the bottom half of screen where info will go
	lb bc, 8, SCREEN_WIDTH - 1 ; 8 tiles high, 19 tiles wide
	hlcoord 1, 8 
	call ClearBox
; horizonal skinny line ending in the page num tab
	hlcoord 1, 8
	ld bc, 19
	ld a, $55
	call ByteFill
; plain horizontal line
	hlcoord 8, 5
	ld a, $4e ; VRAM 1
	ld bc, 12
	call ByteFill
; place species name
	ld a, [wTempSpecies]
	ldh [hCurSpecies], a
	farcall DisplayDexMonType_CustomGFX
	call GetPokemonName
	hlcoord 9, 3
	call PlaceString ; mon species	
; .print_dex_num ; Print dex number
	hlcoord 10, 1
	ld a, $4d ; No
	ld [hli], a
	ld a, $e8 ; .
	ld [hli], a
	ld de, wTempSpecies

	call GetPokemonNumber
	hlcoord 12, 1
	call PlaceString
	call Pokedex_PlaceFrontpicTopLeftCorner
; Check to see if we caught it.  Get out of here if we haven't.
	ld a, [wTempSpecies]
	call CheckCaughtMon
	ret z
; place Caught ball icon
	hlcoord 16, 1
	ld [hl], $4f ; pokeball icon
	ret

Pokedex_LoadTextboxSpaceGFX:
	nop
	push hl
	push de
	push bc
	push af
	call DelayFrame
	ldh a, [rVBK]
	push af
	ld a, $1
	ldh [rVBK], a
	ld de, TextboxSpaceGFX
	lb bc, BANK(TextboxSpaceGFX), 1
	ld hl, vTiles2 tile ' '
	call Get2bpp
	pop af
	ldh [rVBK], a
	pop af
	pop bc
	pop de
	pop hl
	ret

Pokedex_DrawOptionScreenBG:
	call Pokedex_FillBackgroundColor2
	hlcoord 0, 0
	lb bc, 1, 18
	call Pokedex_PlaceBorder
	hlcoord 0, 3
	lb bc, 7, 18
	call Pokedex_PlaceBorder
	hlcoord 0, 12
	lb bc, 4, 18
	call Pokedex_PlaceBorder
	hlcoord 7, 1
	ld de, .Title
	call PlaceString
	hlcoord 3, 5
	ld de, .Color
	call PlaceString	
	hlcoord 3, 6	
	ld de, .AtoZMode
	call PlaceString
	hlcoord 3, 7
	ld de, .JohtoMode
	call PlaceString
	hlcoord 3, 8
	ld de, .NationalMode
	call PlaceString
; Unown Mode is listed below the Movedex, so it shows the Movedex too.
	ld a, [wStatusFlags]
	and 1 << STATUSFLAGS_MOVEDEX_F | 1 << STATUSFLAGS_UNOWN_DEX_F
	ret z
	hlcoord 3, 9
	ld de, .Movedex
	call PlaceString
	ld a, [wUnlockedUnownMode]
	and a
	ret z
	hlcoord 3, 10
	ld de, .UnownMode
	jmp PlaceString

.Title:
	db "Option@"

.JohtoMode:
	db "Johto Mode@"

.NationalMode:
	db "National Mode@"

.AtoZMode:
	db "A to Z Mode@"
	
.Color:
	db "#dex Colour@"

.Movedex:
	db "Movedex@"

.UnownMode:
	db "Unown Mode@"

Pokedex_DrawColorScreenBG:
	call Pokedex_FillBackgroundColor2
	hlcoord 0, 0
	lb bc, 1, 18
	call Pokedex_PlaceBorder
	hlcoord 0, 3
	lb bc, 11, 18
	call Pokedex_PlaceBorder
	hlcoord 6, 1
	ld de, .Title
	call PlaceString
	hlcoord 6, 5
	ld de, .Red
	call Pokedex_PlaceString	
	hlcoord 6, 6
	ld de, .Blue
	call Pokedex_PlaceString
	hlcoord 6, 7
	ld de, .Purple
	call Pokedex_PlaceString
	hlcoord 6, 8
	ld de, .Brown
	call Pokedex_PlaceString
	hlcoord 6, 9
	ld de, .Green
	call Pokedex_PlaceString
	hlcoord 6, 10
	ld de, .Pink
	call Pokedex_PlaceString
	hlcoord 6, 11
	ld de, .Yellow
	call Pokedex_PlaceString
	hlcoord 6, 12
	ld de, .Cyan
	call Pokedex_PlaceString
	hlcoord 6, 13
	ld de, .Gray
	jp Pokedex_PlaceString

 .Title:
	db "Colours@"

 .Red
	db "Red    ", $4f, -1
	
 .Blue
	db "Blue   ", $4f, -1

 .Purple
	db "Purple ", $4f, -1

 .Brown
	db "Brown  ", $4f, -1

 .Green
	db "Green  ", $4f, -1	
	
 .Pink
	db "Pink   ", $4f, -1	
	
 .Yellow
	db "Yellow ", $4f, -1	
	
 .Cyan
	db "Cyan   ", $4f, -1
	
 .Gray
	db "Gray   ", $4f, -1	
	
 Pokedex_UpdateColorOption:
	ld de, .ArrowCursorData
	call Pokedex_MoveArrowCursor
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_SELECT | PAD_B
	jr nz, .return_to_main_screen
	ld a, [hl]
	and A_BUTTON
	jr nz, .do_menu_action
	ret
	
 .ArrowCursorData:
	db D_UP | D_DOWN, 9
	dwcoord 5,  5  ; Red
	dwcoord 5,  6  ; Blue
	dwcoord 5,  7  ; Purple
	dwcoord 5,  8  ; Brown
	dwcoord 5,  9  ; Green
	dwcoord 5,  10 ; Pink
	dwcoord 5,  11 ; Yellow	
	dwcoord 5,  12 ; Cyan
	dwcoord 5,  13 ; Gray
	
 .do_menu_action
	ld a, [wDexArrowCursorPosIndex]
	ld hl, .MenuActionJumptable
	call Pokedex_LoadPointer
	jp hl
	
 .return_to_main_screen
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_OPTION_SCR ; go back to options menu after selecting the color
	; ld a, DEXSTATE_MAIN_SCR ; do not go back to options menu, go to main screen
	ld [wJumptableIndex], a
	ret

 .MenuActionJumptable:
	dw .MenuAction_Red
	dw .MenuAction_Blue
	dw .MenuAction_Purple
	dw .MenuAction_Brown
	dw .MenuAction_Green
	dw .MenuAction_Pink
	dw .MenuAction_Yellow
	dw .MenuAction_Cyan
	dw .MenuAction_Gray
	
 .MenuAction_Red
	ld b, DEXCOLOR_RED
	jr .ChangeColor
	
 .MenuAction_Blue
	ld b, DEXCOLOR_BLUE
	jr .ChangeColor

 .MenuAction_Purple
	ld b, DEXCOLOR_PURPLE
	jr .ChangeColor
	
 .MenuAction_Brown
	ld b, DEXCOLOR_BROWN
	jr .ChangeColor

 .MenuAction_Green
	ld b, DEXCOLOR_GREEN
	jr .ChangeColor

 .MenuAction_Pink
	ld b, DEXCOLOR_PINK
	jr .ChangeColor
	
 .MenuAction_Yellow
	ld b, DEXCOLOR_YELLOW
	jr .ChangeColor
	
 .MenuAction_Cyan
	ld b, DEXCOLOR_CYAN
	jr .ChangeColor	
	
 .MenuAction_Gray
	ld b, DEXCOLOR_GRAY
	jr .ChangeColor	

 .ChangeColor:
	ld a, [wCurPokedexColor]
	cp b
	jr z, .skip_changing_color

	ld a, b
	ld [wCurPokedexColor], a
	
 .skip_changing_color
	call Pokedex_BlackOutBG
	ld a, DEXSTATE_COLOR_OPTION
	ld [wJumptableIndex], a
	ret
Pokedex_DrawSearchScreenBG:
	call Pokedex_FillBackgroundColor2
	hlcoord 0, 0
	lb bc, 1, 18
	call Pokedex_PlaceBorder
	hlcoord 0, 3
	lb bc, 13, 18
	call Pokedex_PlaceBorder
	hlcoord 7, 1
	ld de, .Title
	call PlaceString
	hlcoord 9, 5
	ld de, .TypeLeftRightArrows
	call Pokedex_PlaceString
	hlcoord 9, 7
	ld de, .TypeLeftRightArrows
	call Pokedex_PlaceString
	hlcoord 3, 5
	ld de, .Types
	call PlaceString
	hlcoord 3, 13
	ld de, .Menu
	jmp PlaceString

.Title:
	db "Search@"

.TypeLeftRightArrows:
	db $3d, "        ", $3e, -1

.Types:
	db   "Type 1"
	next "Type 2"
	db   "@"

.Menu:
	db   "Begin Search!"
	next "Cancel"
	db   "@"

Pokedex_DrawSearchResultsScreenBG:
	call Pokedex_FillBackgroundColor2
	hlcoord 0, 0
	lb bc, 7, 7
	call Pokedex_PlaceBorder
	hlcoord 0, 11
	lb bc, 5, 18
	call Pokedex_PlaceBorder
	hlcoord 1, 12
	ld de, .BottomWindowText
	call PlaceString
	ld hl, wDexSearchResultCount
	ld a, [hli]
	ld b, [hl]
	ld c, a
	hlcoord 1, 16
	call PrintSetBitCount
	hlcoord 8, 0
	ld [hl], $59
	hlcoord 8, 1
	ld b, 7
	ld a, $54
	call Pokedex_FillColumn
	hlcoord 8, 8
	ld [hl], $53
	hlcoord 8, 9
	ld [hl], $54
	hlcoord 8, 10
	ld [hl], $5b
	jmp Pokedex_PlaceFrontpicTopLeftCorner

.BottomWindowText:
	db   "Search Results"
	next "  Type"
	next "    Found!"
	db   "@"

Pokedex_PlaceSearchResultsTypeStrings:
	ld a, [wDexSearchMonType1]
	hlcoord 0, 14
	call Pokedex_PlaceTypeString
	ld a, [wDexSearchMonType1]
	ld b, a
	ld a, [wDexSearchMonType2]
	and a
	jr z, .done
	cp b
	jr z, .done
	hlcoord 2, 15
	call Pokedex_PlaceTypeString
	hlcoord 1, 15
	ld [hl], '/'
.done
	ret

Pokedex_DrawUnownModeBG:
	call Pokedex_FillBackgroundColor2
	hlcoord 2, 0
	lb bc, 1, 14
	call Pokedex_PlaceBorder
	hlcoord 2, 3
	lb bc, 10, 14
	call Pokedex_PlaceBorder
	hlcoord 2, 15
	lb bc, 1, 14
	call Pokedex_PlaceBorder
	hlcoord 5, 1
	ld de, .UnownMode
	call Pokedex_PlaceString
	hlcoord 3, 16
	ld [hl], $3d
	hlcoord 16, 16
	ld [hl], $3e
	hlcoord 6, 7
	call Pokedex_PlaceFrontpicAtHL
	ld de, 0
	ld b, 0
	ld c, NUM_UNOWN
.loop
	ld hl, wUnownDex
	add hl, de
	ld a, [hl]
	and a
	jr z, .done
	push af
	ld hl, UnownModeLetterAndCursorCoords
rept 4
	add hl, de
endr
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop af
	add FIRST_UNOWN_CHAR - 1 ; Unown A
	ld [hl], a
	inc de
	inc b
	dec c
	jr nz, .loop
.done
	ld a, b
	ld [wDexUnownCount], a
	ret

.UnownMode
	db $54, $4d, $4e, $56, $4d, $7f, $4c, $4e, $43, $44, -1 ; "Unown Mode"

UnownModeLetterAndCursorCoords:
; entries correspond to Unown forms
;           letter, cursor
	dwcoord   4,13,   3,13 ; A
	dwcoord   4,12,   3,12 ; B
	dwcoord   4,11,   3,11 ; C
	dwcoord   4,10,   3,10 ; D
	dwcoord   4, 9,   3, 9 ; E
	dwcoord   4, 8,   3, 8 ; F
	dwcoord   4, 7,   3, 7 ; G
	dwcoord   4, 6,   3, 6 ; H
	dwcoord   4, 5,   3, 4 ; I
	dwcoord   5, 5,   5, 4 ; J
	dwcoord   6, 5,   6, 4 ; K
	dwcoord   7, 5,   7, 4 ; L
	dwcoord   8, 5,   8, 4 ; M
	dwcoord   9, 5,   9, 4 ; N
	dwcoord  10, 5,  10, 4 ; O
	dwcoord  11, 5,  11, 4 ; P
	dwcoord  12, 5,  12, 4 ; Q
	dwcoord  13, 5,  13, 4 ; R
	dwcoord  14, 5,  14, 4 ; S
	dwcoord  15, 5,  16, 4 ; T
	dwcoord  15, 6,  16, 6 ; U
	dwcoord  15, 7,  16, 7 ; V
	dwcoord  15, 8,  16, 8 ; W
	dwcoord  15, 9,  16, 9 ; X
	dwcoord  15,10,  16,10 ; Y
	dwcoord  15,11,  16,11 ; Z
	dwcoord  15,12,  16,12 ; !
	dwcoord  15,13,  16,13 ; ?

Pokedex_FillBackgroundColor2:
	hlcoord 0, 0
	ld a, $32
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	jmp ByteFill

Pokedex_PlaceFrontpicTopLeftCorner:
	hlcoord 1, 1
Pokedex_PlaceFrontpicAtHL:
	xor a
	ld b, $7
.row
	ld c, $7
	push af
	push hl
.col
	ld [hli], a
	add $7
	dec c
	jr nz, .col
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	pop af
	inc a
	dec b
	jr nz, .row
	ret

Pokedex_PlaceString:
.loop
	ld a, [de]
	cp -1
	ret z
	inc de
	ld [hli], a
	jr .loop

Pokedex_PlaceBorder:
	push hl
	ld a, $33
	ld [hli], a
	ld d, $34
	call .FillRow
	ld a, $35
	ld [hl], a
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
.loop
	push hl
	ld a, $36
	ld [hli], a
	ld d, $7f
	call .FillRow
	ld a, $37
	ld [hl], a
	pop hl
	ld de, SCREEN_WIDTH
	add hl, de
	dec b
	jr nz, .loop
	ld a, $38
	ld [hli], a
	ld d, $39
	call .FillRow
	ld a, $3a
	ld [hl], a
	ret

.FillRow:
	ld e, c
.row_loop
	ld a, e
	and a
	ret z
	ld a, d
	ld [hli], a
	dec e
	jr .row_loop

Pokedex_PrintListing:
; Prints the list of Pokémon on the main Pokédex screen.

; ; This check is completely useless.
; 	ld a, [wCurDexMode]
; 	cp DEXMODE_NATIONAL
; 	jr z, .okay
; 	ld c, 11
; 	jr .resume
; .okay
; 	ld c, 11
; ; End useless check

; .resume
	ld c, 11
; Clear (2 * [wDexListingHeight] + 1) by 11 box starting at 0,1
	hlcoord 0, 1
	ld a, [wDexListingHeight]
	add a
	inc a
	ld b, a
	ld a, ' '
	call Pokedex_FillBox

	ld hl, wDexListingScrollOffset
	ld a, [hli]
	ld b, [hl]
	ld c, a
	hlcoord 0, 2
	ld a, [wDexListingHeight]
.loop
	push af
	push bc
	push hl
	call Pokedex_GetOrderEntry
	ld [wTempSpecies], a ; also sets wNamedObjectIndex
	assert wTempSpecies == wNamedObjectIndex
	call .PrintEntry
	pop hl
	ld de, 2 * SCREEN_WIDTH
	add hl, de
	pop bc
	inc bc
	pop af
	dec a
	jr nz, .loop
	jmp Pokedex_LoadSelectedMonTiles

.PrintEntry:
; Prints one entry in the list of Pokémon on the main Pokédex screen.
	and a
	ret z
	call Pokedex_PrintNumberIfNationalMode
	call Pokedex_PlaceDefaultStringIfNotSeen
	ret c
	call Pokedex_PlaceCaughtSymbolIfCaught
	push hl
	call GetPokemonName
	pop hl
	jmp PlaceString

Pokedex_PrintNumberIfNationalMode:
	ld a, [wCurDexMode]
	cp DEXMODE_NATIONAL
	jr z, .printnum
	ret

.printnum
	push hl
	ld de, -SCREEN_WIDTH
	add hl, de

	push hl
	call GetPokemonNumber
	pop hl
	call PlaceString
	pop hl
	ret

Pokedex_PlaceCaughtSymbolIfCaught:
	call Pokedex_CheckCaught
	jr nz, .place_caught_symbol
	inc hl
	ret

.place_caught_symbol
	ld a, $4f
	ld [hli], a
	ret

Pokedex_PlaceDefaultStringIfNotSeen:
	call Pokedex_CheckSeen
	ret nz
	inc hl
	ld de, .NameNotSeen
	call PlaceString
	scf
	ret

.NameNotSeen:
	db "-----@"

Pokedex_DrawFootprint:
	hlcoord 18, 1
	ld a, $6d ; $62
	ld [hli], a
	inc a
	ld [hl], a
	hlcoord 18, 2
	ld a, $6f ; $64
	ld [hli], a
	inc a
	ld [hl], a
	ret

Pokedex_GetSelectedMon:
; Gets the species of the currently selected Pokémon. This corresponds to the
; position of the cursor in the main listing, but this function can be used
; on all Pokédex screens.
	push bc
	call Pokedex_GetListingPosition
	call Pokedex_GetOrderEntry
	ld [wTempSpecies], a
	pop bc
	ret

Pokedex_GetOrderEntry:
; Return the species ID at position bc of the list in a, or 0 and z if it's empty.
	push hl
	call Pokedex_GetOrderIndex
	ld a, h
	or l
	jr z, .empty
	get_species_id
	and a
.empty
	pop hl
	ret

Pokedex_GetOrderIndex:
; Return the species index at position bc of the list in hl.
	ld hl, wDexOrder
	add hl, bc
	add hl, bc
	ldh a, [rWBK]
	push af
	ld a, BANK(wDexOrder)
	ldh [rWBK], a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	pop af
	ldh [rWBK], a
	ret

Pokedex_SetOrderIndex:
; Put species index hl at position bc of the list.
	push de
	ld d, h
	ld e, l
	ld hl, wDexOrder
	add hl, bc
	add hl, bc
	ldh a, [rWBK]
	push af
	ld a, BANK(wDexOrder)
	ldh [rWBK], a
	ld a, e
	ld [hli], a
	ld [hl], d
	pop af
	ldh [rWBK], a
	pop de
	ret

Pokedex_ClearOrderFrom:
; Empty the list from position bc on.
.loop
	ld a, c
	sub LOW(NUM_POKEMON)
	ld a, b
	sbc HIGH(NUM_POKEMON)
	ret nc
	ld hl, 0
	call Pokedex_SetOrderIndex
	inc bc
	jr .loop

Pokedex_CheckSeenIndex:
; Return nz if species index hl has been seen. Preserves bc, de and hl.
	push bc
	push de
	push hl
	dec hl
	ld d, h
	ld e, l
	ld hl, wPokedexSeen
	ld b, CHECK_FLAG
	call FlagAction
	ld a, c
	and a
	pop hl
	pop de
	pop bc
	ret

Pokedex_CheckCaught:
	push de
	push hl
	ld a, [wTempSpecies]
	call CheckCaughtMon
	pop hl
	pop de
	ret

Pokedex_CheckSeen:
	push de
	push hl
	ld a, [wTempSpecies]
	call CheckSeenMon
; IF DEF(_DEBUG)
; 	ld a, 1 ; DEBUG, to unlock all unseen mon
; 	and a ; DEBUG, to unlock all unseen mon
; ENDC
	pop hl
	pop de
	ret

Pokedex_OrderMonsByMode:
	ld a, [wCurDexMode]
	ld hl, .Jumptable
	call Pokedex_LoadPointer
	jp hl

.Jumptable:
	dw .JohtoMode
	dw .NationalMode
	dw Pokedex_ABCMode

.JohtoMode:
	ld hl, JohtoPokedexOrder
	jr .do_dex

.NationalMode:
	ld hl, NationalPokedexOrder
.do_dex
	assert BANK(JohtoPokedexOrder) == BANK(NationalPokedexOrder)
	ldh a, [rWBK]
	push af
	ld a, BANK(wDexOrder)
	ldh [rWBK], a
	ld de, wDexOrder
	ld bc, NUM_POKEMON * 2
	ld a, BANK(JohtoPokedexOrder)
	call FarCopyBytes
	pop af
	ldh [rWBK], a

; The list ends at the last one seen.
	ld bc, NUM_POKEMON
.find_last_seen
	dec bc
	call Pokedex_GetOrderIndex
	call Pokedex_CheckSeenIndex
	jr nz, .found_last_seen
	ld a, b
	or c
	jr nz, .find_last_seen
	dec bc
.found_last_seen
	inc bc
	jr Pokedex_SetListingEnd

Pokedex_ABCMode:
	ld de, AlphabeticalPokedexOrder
	ld bc, 0
.loop
	ld h, d
	ld l, e
	ld a, BANK(AlphabeticalPokedexOrder)
	call GetFarWord
	call Pokedex_CheckSeenIndex
	jr z, .next
	call Pokedex_SetOrderIndex
	inc bc
.next
	inc de
	inc de
	ld a, e
	cp LOW(AlphabeticalPokedexOrder + NUM_POKEMON * 2)
	jr nz, .loop
	ld a, d
	cp HIGH(AlphabeticalPokedexOrder + NUM_POKEMON * 2)
	jr nz, .loop
	call Pokedex_SetListingEnd
	jmp Pokedex_ClearOrderFrom

Pokedex_SetListingEnd:
	ld hl, wDexListingEnd
	ld a, c
	ld [hli], a
	ld [hl], b
	ret

Pokedex_DisplayModeDescription:
	xor a
	ldh [hBGMapMode], a
	hlcoord 0, 12
	lb bc, 4, 18
	call Pokedex_PlaceBorder
	ld a, [wDexArrowCursorPosIndex]
	ld hl, .Modes
	call Pokedex_LoadPointer
	ld e, l
	ld d, h
	hlcoord 1, 14
	call PlaceString
	ld a, $1
	ldh [hBGMapMode], a
	ret

.Modes:
	dw .Color
	dw .ABCMode
	dw .JohtoMode
	dw .NationalMode
	dw .Movedex
	dw .UnownMode

.JohtoMode:
	db   "<PK><MN> are listed in"
	next "regional order.@"	

.NationalMode:
	db   "<PK><MN> are listed in"
	next "national order.@"

.ABCMode:
	db   "<PK><MN> are listed"
	next "alphabetically.@"

.Color
	db   "Change the color"
	next "of the border.@"

.Movedex:
	db   "View the moves"
	next "you have seen.@"

.UnownMode:
	db   "Unown are listed"
	next "in catching order.@"

Pokedex_DisplayChangingModesMessage:
	xor a
	ldh [hBGMapMode], a
	hlcoord 0, 12
	lb bc, 4, 18
	call Pokedex_PlaceBorder
	ld de, String_ChangingModesPleaseWait
	hlcoord 1, 14
	call PlaceString
	ld a, $1
	ldh [hBGMapMode], a
	ld c, 64
	call DelayFrames
	ld de, SFX_CHANGE_DEX_MODE
	call PlaySFX
	ld c, 64
	jmp DelayFrames

String_ChangingModesPleaseWait:
	db   "Changing modes."
	next "Please wait.@"

Pokedex_UpdateSearchMonType:
	ld a, [wDexArrowCursorPosIndex]
	cp 2
	jr nc, .no_change
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_LEFT
	jr nz, Pokedex_PrevSearchMonType
	ld a, [hl]
	and PAD_RIGHT
	jr nz, Pokedex_NextSearchMonType
.no_change
	and a
	ret

Pokedex_PrevSearchMonType:
	ld a, [wDexArrowCursorPosIndex]
	and a
	jr nz, .type2

	ld hl, wDexSearchMonType1
	ld a, [hl]
	cp 1
	jr z, .wrap_around
	dec [hl]
	jr .done

.type2
	ld hl, wDexSearchMonType2
	ld a, [hl]
	and a
	jr z, .wrap_around
	dec [hl]
	jr .done

.wrap_around
	ld [hl], NUM_TYPES

.done
	scf
	ret

Pokedex_NextSearchMonType:
	ld a, [wDexArrowCursorPosIndex]
	and a
	jr nz, .type2

	ld hl, wDexSearchMonType1
	ld a, [hl]
	cp NUM_TYPES
	jr nc, .type1_wrap_around
	inc [hl]
	jr .done
.type1_wrap_around
	ld [hl], 1
	jr .done

.type2
	ld hl, wDexSearchMonType2
	ld a, [hl]
	cp NUM_TYPES
	jr nc, .type2_wrap_around
	inc [hl]
	jr .done
.type2_wrap_around
	ld [hl], 0

.done
	scf
	ret

Pokedex_PlaceSearchScreenTypeStrings:
	xor a
	ldh [hBGMapMode], a
	hlcoord 10, 4
	lb bc, 4, 8
	ld a, ' '
	call Pokedex_FillBox
	ld a, [wDexSearchMonType1]
	hlcoord 10, 5
	call Pokedex_PlaceTypeString
	ld a, [wDexSearchMonType2]
	hlcoord 10, 7
	call Pokedex_PlaceTypeString
	ld a, $1
	ldh [hBGMapMode], a
	ret

Pokedex_PlaceTypeString:
	push hl
	ld e, a
	ld d, 0
	ld hl, PokedexTypeSearchStrings
rept POKEDEX_TYPE_STRING_LENGTH
	add hl, de
endr
	ld e, l
	ld d, h
	pop hl
	jmp PlaceString

INCLUDE "data/types/search_strings.asm"

Pokedex_SearchForMons:
	ld a, [wDexSearchMonType2]
	and a
	call nz, .Search
	ld a, [wDexSearchMonType1]
	and a
	call nz, .Search
	ret

.Search:
	dec a
	ld e, a
	ld d, 0
	ld hl, PokedexTypeSearchConversionTable
	add hl, de
	ld a, [hl]
	ld [wDexConvertedMonType], a
	ld bc, 0 ; position in the list
	ld de, 0 ; results so far, which replace the start of the list
.loop
	call Pokedex_GetOrderIndex
	ld a, h
	or l
	jr z, .next_mon
	call Pokedex_CheckSeenIndex
	jr z, .next_mon
	push hl
	push de
	push bc
	get_species_id
	ldh [hCurSpecies], a
	call GetBaseData
	pop bc
	pop de
	ld a, [wDexConvertedMonType]
	ld h, a
	ld a, [wBaseType1]
	cp h
	jr z, .match_found
	ld a, [wBaseType2]
	cp h
.match_found
	pop hl
	jr nz, .next_mon
	push bc
	ld b, d
	ld c, e
	call Pokedex_SetOrderIndex
	pop bc
	inc de
.next_mon
	inc bc
	ld a, c
	sub LOW(NUM_POKEMON)
	ld a, b
	sbc HIGH(NUM_POKEMON)
	jr c, .loop

	ld b, d
	ld c, e
	ld hl, wDexSearchResultCount
	ld a, c
	ld [hli], a
	ld [hl], b
	jmp Pokedex_ClearOrderFrom

INCLUDE "data/types/search_types.asm"

Pokedex_DisplayTypeNotFoundMessage:
	xor a
	ldh [hBGMapMode], a
	hlcoord 0, 12
	lb bc, 4, 18
	call Pokedex_PlaceBorder
	ld de, .TypeNotFound
	hlcoord 1, 14
	call PlaceString
	ld a, $1
	ldh [hBGMapMode], a
	ld c, $80
	jmp DelayFrames

.TypeNotFound:
	db   "The specified type"
	next "was not found.@"

Pokedex_UpdateCursorOAM:
	ld a, [wCurDexMode]
	cp DEXMODE_NATIONAL
	jp z, Pokedex_PutNationalModeCursorOAM
	call Pokedex_PutJohtoModeABCModeCursorOAM
	jmp Pokedex_PutScrollbarOAM

Pokedex_PutNationalModeCursorOAM:
	ld hl, .CursorOAM
	ld a, [wDexListingCursor]
	or a
	jr nz, .okay
	ld hl, .CursorAtTopOAM
.okay
	jmp Pokedex_LoadCursorOAM

.CursorOAM:
	dbsprite  9,  3, -1,  0, $30, 7
	dbsprite  9,  2, -1,  0, $31, 7
	dbsprite 10,  2, -1,  0, $32, 7
	dbsprite 11,  2, -1,  0, $32, 7
	dbsprite 12,  2, -1,  0, $32, 7
	dbsprite 13,  2, -1,  0, $33, 7
	dbsprite 16,  2, -2,  0, $33, 7 | OAM_XFLIP
	dbsprite 17,  2, -2,  0, $32, 7 | OAM_XFLIP
	dbsprite 18,  2, -2,  0, $32, 7 | OAM_XFLIP
	dbsprite 19,  2, -2,  0, $32, 7 | OAM_XFLIP
	dbsprite 20,  2, -2,  0, $31, 7 | OAM_XFLIP
	dbsprite 20,  3, -2,  0, $30, 7 | OAM_XFLIP
	dbsprite  9,  4, -1,  0, $30, 7 | OAM_YFLIP
	dbsprite  9,  5, -1,  0, $31, 7 | OAM_YFLIP
	dbsprite 10,  5, -1,  0, $32, 7 | OAM_YFLIP
	dbsprite 11,  5, -1,  0, $32, 7 | OAM_YFLIP
	dbsprite 12,  5, -1,  0, $32, 7 | OAM_YFLIP
	dbsprite 13,  5, -1,  0, $33, 7 | OAM_YFLIP
	dbsprite 16,  5, -2,  0, $33, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 17,  5, -2,  0, $32, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 18,  5, -2,  0, $32, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 19,  5, -2,  0, $32, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 20,  5, -2,  0, $31, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 20,  4, -2,  0, $30, 7 | OAM_XFLIP | OAM_YFLIP
	db -1

.CursorAtTopOAM:
; OAM data for when the cursor is at the top of the list. The tiles at the top
; are cut off so they don't show up outside the list area.
	dbsprite  9,  3, -1,  0, $30, 7
	dbsprite  9,  2, -1,  0, $34, 7
	dbsprite 10,  2, -1,  0, $35, 7
	dbsprite 11,  2, -1,  0, $35, 7
	dbsprite 12,  2, -1,  0, $35, 7
	dbsprite 13,  2, -1,  0, $36, 7
	dbsprite 16,  2, -2,  0, $36, 7 | OAM_XFLIP
	dbsprite 17,  2, -2,  0, $35, 7 | OAM_XFLIP
	dbsprite 18,  2, -2,  0, $35, 7 | OAM_XFLIP
	dbsprite 19,  2, -2,  0, $35, 7 | OAM_XFLIP
	dbsprite 20,  2, -2,  0, $34, 7 | OAM_XFLIP
	dbsprite 20,  3, -2,  0, $30, 7 | OAM_XFLIP
	dbsprite  9,  4, -1,  0, $30, 7 | OAM_YFLIP
	dbsprite  9,  5, -1,  0, $31, 7 | OAM_YFLIP
	dbsprite 10,  5, -1,  0, $32, 7 | OAM_YFLIP
	dbsprite 11,  5, -1,  0, $32, 7 | OAM_YFLIP
	dbsprite 12,  5, -1,  0, $32, 7 | OAM_YFLIP
	dbsprite 13,  5, -1,  0, $33, 7 | OAM_YFLIP
	dbsprite 16,  5, -2,  0, $33, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 17,  5, -2,  0, $32, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 18,  5, -2,  0, $32, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 19,  5, -2,  0, $32, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 20,  5, -2,  0, $31, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 20,  4, -2,  0, $30, 7 | OAM_XFLIP | OAM_YFLIP
	db -1

Pokedex_PutJohtoModeABCModeCursorOAM:
	ld hl, .CursorOAM
	jmp Pokedex_LoadCursorOAM

.CursorOAM:
	dbsprite  9,  3, -1,  3, $30, 7
	dbsprite  9,  2, -1,  3, $31, 7
	dbsprite 10,  2, -1,  3, $32, 7
	dbsprite 11,  2, -1,  3, $32, 7
	dbsprite 12,  2, -1,  3, $33, 7
	dbsprite 16,  2,  0,  3, $33, 7 | OAM_XFLIP
	dbsprite 17,  2,  0,  3, $32, 7 | OAM_XFLIP
	dbsprite 18,  2,  0,  3, $32, 7 | OAM_XFLIP
	dbsprite 19,  2,  0,  3, $31, 7 | OAM_XFLIP
	dbsprite 19,  3,  0,  3, $30, 7 | OAM_XFLIP
	dbsprite  9,  4, -1,  3, $30, 7 | OAM_YFLIP
	dbsprite  9,  5, -1,  3, $31, 7 | OAM_YFLIP
	dbsprite 10,  5, -1,  3, $32, 7 | OAM_YFLIP
	dbsprite 11,  5, -1,  3, $32, 7 | OAM_YFLIP
	dbsprite 12,  5, -1,  3, $33, 7 | OAM_YFLIP
	dbsprite 16,  5,  0,  3, $33, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 17,  5,  0,  3, $32, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 18,  5,  0,  3, $32, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 19,  5,  0,  3, $31, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 19,  4,  0,  3, $30, 7 | OAM_XFLIP | OAM_YFLIP
	db -1

Pokedex_UpdateSearchResultsCursorOAM:
	ld a, [wCurDexMode]
	cp DEXMODE_NATIONAL
	jp z, Pokedex_PutNationalModeCursorOAM
	ld hl, .CursorOAM
	jr Pokedex_LoadCursorOAM

.CursorOAM:
	dbsprite  9,  3, -1,  3, $30, 7
	dbsprite  9,  2, -1,  3, $31, 7
	dbsprite 10,  2, -1,  3, $32, 7
	dbsprite 11,  2, -1,  3, $32, 7
	dbsprite 12,  2, -1,  3, $32, 7
	dbsprite 13,  2, -1,  3, $33, 7
	dbsprite 16,  2, -2,  3, $33, 7 | OAM_XFLIP
	dbsprite 17,  2, -2,  3, $32, 7 | OAM_XFLIP
	dbsprite 18,  2, -2,  3, $32, 7 | OAM_XFLIP
	dbsprite 19,  2, -2,  3, $32, 7 | OAM_XFLIP
	dbsprite 20,  2, -2,  3, $31, 7 | OAM_XFLIP
	dbsprite 20,  3, -2,  3, $30, 7 | OAM_XFLIP
	dbsprite  9,  4, -1,  3, $30, 7 | OAM_YFLIP
	dbsprite  9,  5, -1,  3, $31, 7 | OAM_YFLIP
	dbsprite 10,  5, -1,  3, $32, 7 | OAM_YFLIP
	dbsprite 11,  5, -1,  3, $32, 7 | OAM_YFLIP
	dbsprite 12,  5, -1,  3, $32, 7 | OAM_YFLIP
	dbsprite 13,  5, -1,  3, $33, 7 | OAM_YFLIP
	dbsprite 16,  5, -2,  3, $33, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 17,  5, -2,  3, $32, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 18,  5, -2,  3, $32, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 19,  5, -2,  3, $32, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 20,  5, -2,  3, $31, 7 | OAM_XFLIP | OAM_YFLIP
	dbsprite 20,  4, -2,  3, $30, 7 | OAM_XFLIP | OAM_YFLIP
	db -1

Pokedex_LoadCursorOAM:
	ld de, wShadowOAMSprite00
.loop
	ld a, [hl]
	cp -1
	ret z
	ld a, [wDexListingCursor]
	and $7
	swap a
	add [hl] ; y
	inc hl
	ld [de], a
	inc de
	ld a, [hli] ; x
	ld [de], a
	inc de
	ld a, [hli] ; tile id
	ld [de], a
	inc de
	ld a, [hli] ; attributes
	ld [de], a
	inc de
	jr .loop

Pokedex_PutScrollbarOAM:
; Writes the OAM data for the scrollbar in the new mode and ABC mode.
	push de
	call Pokedex_GetListingPosition
	push bc
	inc bc
	call Pokedex_CompareListingEnd
	pop bc
	jr nc, .max
	ld hl, 0
	ld a, 121 ; max y - min y
	call AddNTimes
	ld e, l
	ld d, h
	ld b, 0
	ld a, d
	or e
	jr z, .done
	ld hl, wDexListingEnd
	ld a, [hli]
	ld h, [hl]
	ld l, a
.loop
	ld a, e
	sub l
	ld e, a
	ld a, d
	sbc h
	ld d, a
	jr c, .done
	inc b
	jr .loop
.max
	ld b, 121 ; max y - min y
.done
	ld a, 20 ; min y
	add b
	pop hl
	ld [hli], a
	ld a, 161 ; x
	ld [hli], a
	ld a, $3f ; $0f ; tile id
	ld [hli], a
	ld [hl], 0 ; attributes
	ret

Pokedex_InitArrowCursor:
	xor a
	ld [wDexArrowCursorPosIndex], a
	ld [wDexArrowCursorDelayCounter], a
	ld [wDexArrowCursorBlinkCounter], a
	ret

Pokedex_MoveArrowCursor:
; bc = [de] - 1
	ld a, [de]
	ld b, a
	inc de
	ld a, [de]
	dec a
	ld c, a
	inc de
	call Pokedex_BlinkArrowCursor

	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_LEFT | PAD_UP
	and b
	jr nz, .move_left_or_up
	ld a, [hl]
	and PAD_RIGHT | PAD_DOWN
	and b
	jr nz, .move_right_or_down
	ld a, [hl]
	and PAD_SELECT
	and b
	jr nz, .select
	call Pokedex_ArrowCursorDelay
	jr c, .no_action
	ld hl, hJoyLast
	ld a, [hl]
	and PAD_LEFT | PAD_UP
	and b
	jr nz, .move_left_or_up
	ld a, [hl]
	and PAD_RIGHT | PAD_DOWN
	and b
	jr nz, .move_right_or_down
	jr .no_action

.move_left_or_up
	ld a, [wDexArrowCursorPosIndex]
	and a
	jr z, .no_action
	call Pokedex_GetArrowCursorPos
	ld [hl], ' '
	ld hl, wDexArrowCursorPosIndex
	dec [hl]
	jr .update_cursor_pos

.move_right_or_down
	ld a, [wDexArrowCursorPosIndex]
	cp c
	jr nc, .no_action
	call Pokedex_GetArrowCursorPos
	ld [hl], ' '
	ld hl, wDexArrowCursorPosIndex
	inc [hl]

.update_cursor_pos
	call Pokedex_GetArrowCursorPos
	ld [hl], 'DEX_▶'
	ld a, 12
	ld [wDexArrowCursorDelayCounter], a
	xor a
	ld [wDexArrowCursorBlinkCounter], a
	scf
	ret

.no_action
	and a
	ret

.select
	call Pokedex_GetArrowCursorPos
	ld [hl], ' '
	ld a, [wDexArrowCursorPosIndex]
	cp c
	jr c, .update
	ld a, -1
.update
	inc a
	ld [wDexArrowCursorPosIndex], a
	jr .update_cursor_pos

Pokedex_GetArrowCursorPos:
	ld a, [wDexArrowCursorPosIndex]
	add a
	ld l, a
	ld h, 0
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

Pokedex_BlinkArrowCursor:
	ld hl, wDexArrowCursorBlinkCounter
	ld a, [hl]
	inc [hl]
	and $8
	jr z, .blink_on
	call Pokedex_GetArrowCursorPos
	ld [hl], ' '
	ret

.blink_on
	call Pokedex_GetArrowCursorPos
	ld [hl], 'DEX_▶'
	ret

Pokedex_ArrowCursorDelay:
; Updates the delay counter set when moving the arrow cursor.
; Returns whether the delay is active in carry.
	ld hl, wDexArrowCursorDelayCounter
	ld a, [hl]
	and a
	ret z

	dec [hl]
	scf
	ret

Pokedex_FillBox:
	jp FillBoxWithByte

Pokedex_BlackOutBG:
	ldh a, [rWBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rWBK], a
	ld hl, wBGPals1
	ld bc, 8 palettes
	xor a
	call ByteFill
	pop af
	ldh [rWBK], a

Pokedex_ApplyPrintPals:
	ld a, $ff
	call DmgToCgbBGPals
	jmp DelayFrame

Pokedex_GetCGBLayout:
	ld b, a
	call GetCGBLayout

Pokedex_ApplyUsualPals:
; This applies the palettes used for most Pokédex screens.
	ld a, $e4
	jmp DmgToCgbBGPals

Pokedex_LoadPointer:
	ld e, a
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

Pokedex_LoadSelectedMonTiles:
; Loads the tiles of the currently selected Pokémon.
; Also preloads the entry screen's type icons, so that opening an entry doesn't
; stall on a live Request2bpp while it's on screen.
	call Pokedex_GetSelectedMon
	call Pokedex_CheckSeen
	jr z, .QuestionMark
	ld a, [wFirstUnownSeen]
	ld [wUnownLetter], a
	ld a, [wTempSpecies]
	ldh [hCurPartySpecies], a
	ldh [hCurSpecies], a ; GetBaseData and LoadDexTypeIconTiles both read this
	call GetBaseData
	ld de, vTiles2
	predef GetMonFrontpic
	farjp LoadDexTypeIconTiles

.QuestionMark:
	ld a, BANK(sScratch)
	call OpenSRAM
	farcall LoadQuestionMarkPic
	ld hl, vTiles2
	ld de, sScratch
	ld c, 7 * 7
	ldh a, [hROMBank]
	ld b, a
	call Get2bpp
	jmp CloseSRAM

Pokedex_LoadCurrentFootprint:
	call Pokedex_GetSelectedMon

Pokedex_LoadAnyFootprint:
	ld a, [wTempSpecies]
	ld hl, Footprints - 4 * TILE_1BPP_SIZE
	ld bc, 4 * TILE_1BPP_SIZE
	call AddSpeciesTimes

	ld e, l
	ld d, h
	ld hl, vTiles2 tile $6d ; $62 is vanilla location for footprints
	lb bc, BANK(Footprints), 4
	jmp Request1bpp

Pokedex_LoadAllGFX:
	call DisableLCD
	ld hl, vTiles2
	ld bc, $31 tiles
	; xor a
	ld a, $7f
	call ByteFill

	call Pokedex_LoadPageNums
	call Pokedex_LoadInvertedFont
	call Pokedex_PreloadEvoFont
	call LoadFontsExtra
	ld hl, vTiles2 tile $60
	ld bc, $20 tiles
	call Pokedex_InvertTiles

	call Pokedex_CheckDMG
	jr nz, .LoadCGBPokedex
	farcall LoadDMGPokedexGFX
	call Pokedex_Enable_LCD
	jr .LoadSlowpokePokedex
.LoadCGBPokedex
	call Pokedex_LoadGFX
.LoadSlowpokePokedex
	call Pokedex_LoadSlowpokeGFX

; copy cursor from Slowpoke GFX
	call DisableLCD
	ld hl, vTiles0 tile $3f
	ld de, vTiles0 tile 15
	lb bc, BANK(vTiles0), 1 ; tile
	call Get2bpp
	jr Pokedex_Enable_LCD

Pokedex_Enable_LCD:
	ld a, 6
	call SkipMusic
	jmp EnableLCD

Pokedex_LoadGFX:
IF USE_COMPRESSED_POKEDEX_GFX == FALSE
	call Pokedex_Enable_LCD
	ld de, PokedexGFX
	ld hl, vTiles2 tile $31
	lb bc, BANK(PokedexGFX), $4f
	call Request2bpp
ELSE
; IF USE_COMPRESSED_POKEDEX_GFX == TRUE
	call DisableLCD
	ld a, BANK(PokedexLZ)
	ld hl, PokedexLZ
	ld de, vTiles2 tile $31
	call FarDecompress
	call Pokedex_Enable_LCD
ENDC
	ret

Pokedex_LoadSlowpokeGFX:
IF USE_COMPRESSED_POKEDEX_GFX == FALSE
	ld de, PokedexSlowpokeGFX
	ld hl, vTiles0
	lb bc, BANK(PokedexSlowpokeGFX), $38
	call Request2bpp
ELSE
; IF USE_COMPRESSED_POKEDEX_GFX == TRUE
	call DisableLCD
	ld a, BANK(PokedexSlowpokeLZ)
	ld hl, PokedexSlowpokeLZ
	ld de, vTiles0
	call FarDecompress
	call Pokedex_Enable_LCD
ENDC
	ret

Pokedex_LoadPageNums:
; load pagenum tiles to vram1
; lcd needs to be enabled or it will crash !!!
	ldh a, [rLCDC]
	push af ; preserve the state of lcd for after we're done
	bit B_LCDC_ENABLE, a
	jr nz, .lcdalreadyon
	call EnableLCD

.lcdalreadyon
	ld a, $1
	ldh [rVBK], a
	ld de, Pokedex_PageNumTiles tile 0
	ld hl, vTiles2 tile $60
	lb bc, BANK(Pokedex_PageNumTiles), 14
	call Request2bpp
; plain line		
	ld de, Pokedex_PageNumTiles tile 13
	ld hl, vTiles2 tile $4e
	lb bc, BANK(Pokedex_PageNumTiles), 1
	call Request2bpp
; single black tile at vram1 $7f
	ld de, Pokedex_ExtraTiles tile 31
	ld hl, vTiles2 tile $7f
	lb bc, BANK(Pokedex_ExtraTiles), 1
	call Request2bpp
	ld de, Pokedex_ExtraTiles tile 38
	ld hl, vTiles2 tile $70
	lb bc, BANK(Pokedex_ExtraTiles), 7
	call Request2bpp

	ld a, $0
	ldh [rVBK], a
	pop af
	ldh [rLCDC], a
	ret

Pokedex_PreloadEvoFont:
	ld a, 1
	ldh [rVBK], a
	ld hl, vTiles1
	lb bc, BANK(FontNormalInversed), 128 ; $80 tiles
	call Pokedex_ChooseInversedFont
	ld a, BANK(FontNormalInversed) ; they're all in the same bank
	call Get1bpp
	ld a, $0
	ldh [rVBK], a
	ret

_GetInversedFontPointer::
	ld a, [wFontType]
	cp FONT_SERIF
	jr z, .serif
	cp FONT_MICR
	jr z, .micr
	cp FONT_SMALL
	jr z, .small
	ld de, FontNormalInversed
	ret

.serif
	ld de, FontSerifInversed
	ret

.micr
	ld de, FontMicrInversed
	ret

.small
	ld de, FontSmallInversed
	ret

Pokedex_ChooseInversedFont:
; de = the inverted font matching wFontType. Leaves hl and bc alone.
; GetInversedFontPointer is a farcall wrapper, so its macro clobbers hl;
; preserve the VRAM destination and tile count expected by the callers.
	push hl
	push bc
	call GetInversedFontPointer
	pop bc
	pop hl
	ret

Pokedex_LoadInversedFont:
	ld a, 1
	ldh [rVBK], a
	ld hl, vTiles1 tile $50
	lb bc, BANK(FontNormalInversed), 36 ; $d0-$f3
	call Pokedex_ChooseInversedFont
	ld hl, $50 tiles
	add hl, de
	ld a, BANK(FontNormalInversed) ; they're all in the same bank
	call Get1bpp

; the Evo page's own tiles, unchanged
	ld hl, vTiles0 tile $bb
	lb bc, BANK(Pokedex_MathTiles), 5 ; 5 tiles
	ld de, Pokedex_MathTiles
	ld a, BANK(Pokedex_MathTiles)
	call Get1bpp

	ld hl, vTiles0 tile $eb
	lb bc, BANK(Pokedex_RightArrow_Tile), 1 ; 1 tiles
	ld de, Pokedex_RightArrow_Tile
	ld a, BANK(Pokedex_RightArrow_Tile)
	call Get1bpp

	ld a, $0
	ldh [rVBK], a
	ret

Pokedex_LoadInvertedFont:
	call LoadStandardFont
	ld hl, vTiles1
	ld bc, $80 tiles

Pokedex_InvertTiles:
.loop
	ld a, [hl]
	xor $ff
	ld [hli], a
	dec bc
	ld a, b
	or c
	jr nz, .loop

	ld hl, vTiles0 tile $bb
	lb bc, BANK(Pokedex_MathTiles), 5 ; 5 tiles
	ld de, Pokedex_MathTiles
	ld a, BANK(Pokedex_MathTiles)
	jmp Get1bpp


Pokedex_CheckDMG:
	ldh a, [hCGB]
	or a
	ret nz
	ldh a, [hSGB]
	dec a
	ret

Pokedex_LoadUnownFont:
	ld a, BANK(sScratch)
	call OpenSRAM
	ld hl, UnownFont
	; sScratch + $188 was the address of sDecompressBuffer in pokegold
	ld de, sScratch + $188
	ld bc, 39 tiles
	ld a, BANK(UnownFont)
	call FarCopyBytes
	ld hl, sScratch + $188
	ld bc, (NUM_UNOWN + 1) tiles
	call Pokedex_InvertTiles
	ld de, sScratch + $188
	ld hl, vTiles2 tile FIRST_UNOWN_CHAR
	lb bc, BANK(Pokedex_LoadUnownFont), NUM_UNOWN + 1
	call Request2bpp
	jmp CloseSRAM

Pokedex_LoadUnownFrontpicTiles:
	ld a, [wUnownLetter]
	push af
	ld a, [wDexCurUnownIndex]
	ld e, a
	ld d, 0
	ld hl, wUnownDex
	add hl, de
	ld a, [hl]
	ld [wUnownLetter], a
	load_species_id UNOWN
	ldh [hCurPartySpecies], a
	call GetBaseData
	ld de, vTiles2 tile $00
	predef GetMonFrontpic
	pop af
	ld [wUnownLetter], a
	ret

_NewPokedexEntry:
	xor a
	ldh [hBGMapMode], a
	farcall DrawDexEntryScreenRightEdge
	call Pokedex_ResetBGMapMode
	call DisableLCD
	call LoadStandardFont
	call LoadFontsExtra
	call Pokedex_LoadAllGFX
	call Pokedex_LoadAnyFootprint
	ld a, [wTempSpecies]
	ldh [hCurPartySpecies], a
	call Pokedex_DrawNewDexEntryScreenBG
	call Pokedex_DrawFootprint
	hlcoord 0, 17
	ld [hl], $3b
	inc hl
	ld bc, 19
	ld a, ' '
	call ByteFill
	farcall DisplayDexEntry
	call EnableLCD
	call WaitBGMap
	call GetBaseData
	ld de, vTiles2
	predef GetMonFrontpic
; no listing preload on this path, so fetch the type icons now that the LCD is
; back on (Request2bpp needs it) - the screen isn't visible until further down
	ld a, [wTempSpecies]
	ldh [hCurSpecies], a
	farcall LoadDexTypeIconTiles
	ld a, CGB_POKEDEX
	call Pokedex_GetCGBLayout
	ldh a, [hCurPartySpecies]
	jmp PlayMonCry

Pokedex_SetBGMapMode3:
; Copy the tilemap to vBGMap1 (the list window) in one go
; instead of over 4 frames.
	ld b, 1 << 3 | 3 ; tiles only, keep any pending palette update
	jr Pokedex_CopyTilemapToBGMap1

Pokedex_SetBGMapMode4:
Pokedex_SetBGMapMode_3ifDMG_4ifCGB:
; Copy the attrmap and tilemap to vBGMap1 in one go
; instead of over 4 + 4 frames.
	ld b, 3 ; keep any pending palette update
	; fallthrough

Pokedex_CopyTilemapToBGMap1:
	ldh a, [hBGMapAddress]
	ld e, a
	ldh a, [hBGMapAddress + 1]
	ld d, a
	push de
	xor a
	ldh [hBGMapAddress], a
	ld a, HIGH(vTilemap1)
	ldh [hBGMapAddress + 1], a
	farcall _SafeCopyTilemapAtOnce
	pop de
	ld a, e
	ldh [hBGMapAddress], a
	ld a, d
	ldh [hBGMapAddress + 1], a
	ret

Pokedex_ResetBGMapMode:
	xor a
	ldh [hBGMapMode], a
	ret

Pokedex_InitColorOption:
	xor a
	ldh [hBGMapMode], a
	call ClearSprites
	call Pokedex_DrawColorScreenBG
	call Pokedex_InitArrowCursor
	ld a, [wCurPokedexColor]
	ld [wDexArrowCursorPosIndex], a
	call WaitBGMap
	ld a, CGB_POKEDEX_SEARCH_OPTION
	call Pokedex_GetCGBLayout
	jp Pokedex_IncrementDexPointer