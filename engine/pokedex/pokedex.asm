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
	ld a, 7
	ld [wDexListingHeight], a
	farcall DexGrid_Open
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
	farjp DexGrid_Update

.a
	call Pokedex_GetSelectedMon
	and a
	ret z
	call Pokedex_CheckSeen
	ret z
	ld a, DEXSTATE_DEX_ENTRY_SCR
	ld [wJumptableIndex], a
	ld a, DEXSTATE_MAIN_SCR
	ld [wPrevDexEntryJumptableIndex], a
	ret

.select
	ld a, DEXSTATE_OPTION_SCR
	ld [wJumptableIndex], a
	ret

.start
	ld a, DEXSTATE_SEARCH_SCR
	ld [wJumptableIndex], a
	ret

.b
	farcall DexGrid_Close
	farcall DexGrid_RestoreMap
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
; Draw everything out of sight, then show it at once.
	call Pokedex_GetSelectedMon
	call Pokedex_SetPrevDexEntry
	call Pokedex_DrawDexEntryScreenBG
	call Pokedex_InitArrowCursor
	farcall DisplayDexEntry
	call Pokedex_ShowDexEntry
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
	jmp nz, Area_Page_map ; show the encounter location on the map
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
	farcall DexGrid_Reopen
	ld a, [wPrevDexEntryJumptableIndex]
	assert DEXSTATE_MAIN_SCR + 1 == DEXSTATE_UPDATE_MAIN_SCR
	assert DEXSTATE_SEARCH_RESULTS_SCR + 1 == DEXSTATE_UPDATE_SEARCH_RESULTS_SCR
	inc a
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
	ld e, DEXPAGE_ENTRY
	farcall DexEntry_LoadLayout
	call Pokedex_RestoreAreaTodIcons
	farcall ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a

	; add or remove shiny icon
	hlcoord 16, 2
	ld a, [hl]
	cp '<DEX_⁂>'
	jr z, .shinyicon_set
	ld [hl], '<DEX_⁂>'
	jr .done
.shinyicon_set
	ld [hl], ' '
.done
	call Pokedex_PlayShininessSFX
	jmp WaitSFX

Pokedex_toggle_shininess_Pics:
	call Pokedex_toggle_shininess1
; refresh palettes
	call Pokedex_GetSelectedMon
	farcall DexPics_LoadLayout
	farcall Pokedex_ReapplyPicsMini

	; add or remove shiny icon
	hlcoord 14, 12
	ld a, [hl]
	cp DEXPICS_TILE_SHINY
	jr z, .shinyicon_set
	ld [hl], DEXPICS_TILE_SHINY
	jr .done
.shinyicon_set
	ld [hl], ' '
.done
; Don't wait for the sound, which would stop the animation.
	jr Pokedex_PlayShininessSFX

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

Pokedex_PlayShininessSFX:
; Stay silent during a cry, which the sound would cut short.
	ld hl, wChannel5Flags1
	ld de, CHANNEL_STRUCT_LENGTH
	ld b, NUM_CHANNELS - NUM_MUSIC_CHANS
.channel_loop
	ld a, [hl]
	cpl
	and 1 << SOUND_CHANNEL_ON | 1 << SOUND_CRY
	ret z
	add hl, de
	dec b
	jr nz, .channel_loop

; play sound based on setting
	ld de, SFX_BUMP
	ld a, [wPokedexShinyToggle]
	bit 0, a
	jr z, .got_sound
	ld de, SFX_SHINE
.got_sound
	jmp PlaySFX

Pokedex_ReinitDexEntryScreen:
; Redraw the entry after changing the selected mon.
	xor a
	ldh [hBGMapMode], a
	farcall DexEntry_ChangeMon
	call Pokedex_RedrawDexEntry
	ld hl, wJumptableIndex
	dec [hl]
	ret

Pokedex_RedrawDexEntry:
; Show the page that was open last for the selected mon, whose tiles are in VRAM.
	call Pokedex_GetSelectedMon
	call Pokedex_SetPrevDexEntry
	call Pokedex_DrawDexEntryScreenBG

	ld a, [wPokedexEntryType]
	cp DEXENTRY_PICS
	jr c, .not_area
	; find first area entry or none?
	xor a
	ld [wPokedexEntryPageNum], a
	ld a, DEXENTRY_PICS
	ld [wPokedexEntryType], a
	call Area_DrawPage
	jr Pokedex_ShowDexEntry
.not_area
	cp DEXENTRY_LORE
	jr nz, .basestats_check
	xor a
	ld [wPokedexEntryPageNum], a
	farcall DisplayDexEntry
	jr Pokedex_ShowDexEntry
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
	jr Pokedex_ShowDexEntry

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
	; fallthrough

Pokedex_ShowDexEntry:
; Switch the screen to the entry that has been drawn, and play the cry.
	call Pokedex_ShowDexEntrySilently
	ldh a, [hCurPartySpecies]
	jmp PlayMonCry

Pokedex_ShowDexEntrySilently:
	hlcoord 16, 2
	ld [hl], ' '
	ld a, [wPokedexShinyToggle]
	bit 0, a
	jr z, .not_shiny
	ld [hl], '<DEX_⁂>'
.not_shiny
	call Pokedex_GetSelectedMon
	ldh [hCurPartySpecies], a
	ld e, DEXPAGE_ENTRY
	farcall DexEntry_LoadLayout
	call Pokedex_RestoreAreaTodIcons
; hide the sprites at the same time as the last page
	ld a, TRUE
	ldh [hOAMUpdate], a
	call ClearSprites
	ld e, DEXPAGE_ENTRY
	farcall DexEntry_Show
	ld a, 1
	ldh [hBGMapMode], a
	ret

Pokedex_RestoreAreaTodIcons:
; DexEntry_LoadLayout replaces the whole attrmap, so the Area page has to put
; these back. Does nothing when we aren't on an Area page.
	ld a, [wPokedexEntryType]
	cp DEXENTRY_AREA_NONE
	ret c
	farjp Set_area_tod_icon_attrs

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
	xor a
	ldh [hBGMapMode], a
	call Area_DrawPage
	farcall ApplyAttrmap
	jmp WaitBGMap

Area_DrawPage:
	ld a, [wPrevDexEntryJumptableIndex] ; same ram as wSummaryScreenFlags
	push af
	call Pokedex_GetSelectedMon
	farcall Pokedex_DetailedArea
	pop af
	ld [wPrevDexEntryJumptableIndex], a ; same ram as wSummaryScreenFlags
	ret

Area_Page_map:
	ld a, [wPrevDexEntryJumptableIndex] ; same ram as wSummaryScreenFlags
	push af
	call LoadTilemapToTempTilemap
	xor a
	ldh [hBGMapMode], a
	call Pokedex_BlackOutBG
	farcall DexEntry_StopScroll
	call LoadStandardFont ; the Evo page replaces some of it
	ld a, $7
	ldh [hWX], a
	ld a, $90
	ldh [hWY], a
	call Pokedex_GetSelectedMon
	ld a, [wDexCurLocation]
	ld e, a
	predef Pokedex_GetArea
	call Pokedex_BlackOutBG
	xor a
	ldh [hBGMapMode], a
	ld a, $a7
	ldh [hWX], a
	ld a, SCREEN_HEIGHT_PX
	ldh [hWY], a
	ld a, TRUE
	ld [wDexGridDirty], a
	farcall DexEntry_LoadTiles
	farcall DexEntry_StartScroll
	call Pokedex_RedisplayDexEntry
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

	call LoadTilemapToTempTilemap
	farcall DexEvo_Open
	xor a
	ldh [hBGMapMode], a
	ld [wSummaryScreenFlags], a
	ld [wDexEntryStale], a
.first_page
	ld a, -1 ; the page that has the selected mon
	ld [wCurDamage], a
	xor a
	ld [wCurDamage + 1], a

.nextpage_jump
; Draw the page out of sight, then show it at once.
	ld a, TRUE
	ldh [hOAMUpdate], a
	call ClearSprites
	call Pokedex_GetSelectedMon
	ldh [hCurPartySpecies], a
	push af
	farcall DisplayDexMonEvos
	ld e, DEXPAGE_EVO
	ld a, [wSummaryScreenFlags] ; page/continue evo line flag
	and a
	jr z, .got_buttons
	ld e, DEXPAGE_EVO_NEXT
.got_buttons
	farcall DexEvo_Show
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
	jr nz, .flip_page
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
	ld a, TRUE
	ld [wDexEntryStale], a
	jr .first_page

.flip_page
; Go back to the first page after the last one, which has -1 here.
	ld a, [wCurDamage + 1]
	inc a
	jr z, .got_evopage
	ld a, [wCurDamage]
	inc a
.got_evopage
	ld [wCurDamage], a
	jr .nextpage_jump

.evo_exit
	ld a, [wDexEntryStale]
	and a
	jr z, Pokedex_ReturnToDexEntry
	farcall DexEntry_ChangeMon
	; fallthrough

Pokedex_ReturnToDexEntry:
; Go back from the Evo or Pics page, which has pushed the state of the entry.
	pop de
	pop bc
	ld a, b
	ld [wPrevDexEntryJumptableIndex], a ; same ram as wSummaryScreenFlags
	ld a, c
	ld [wPokedexEntryType], a
	ld a, d
	ld [wPokedexEntryPageNum], a
	ld a, [wDexEntryStale]
	and a
	jmp nz, Pokedex_RedrawDexEntry
	jmp Pokedex_RedisplayDexEntry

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

	call LoadTilemapToTempTilemap
	call DisableSpriteUpdates
	farcall DexPics_Open
	xor a
	ldh [hBGMapMode], a
	ld [wDexEntryStale], a

.draw_page
	ld a, TRUE
	ldh [hOAMUpdate], a
	call ClearSprites
	callfar ClearSpriteAnims2
	call Pokedex_GetSelectedMon
	ldh [hCurPartySpecies], a
	ldh [hCurSpecies], a
	ld [wTempMonSpecies], a
	call GetBaseData

	farcall Dex_Pics_DrawBorder
	hlcoord 7, 12
	ld a, DEXPICS_TILE_NO
	ld [hli], a
	ld [hl], $e8 ; .
	farcall DexGrid_GetSpeciesNumber
	hlcoord 9, 12
	call PlaceString
	hlcoord 7, 13
	call GetPokemonName
	call PlaceString
	farcall DexPics_LoadLayout

; Leave the boxes empty while the tiles of the last Pokemon are replaced.
	ld a, [wDexEntryStale]
	and a
	jr z, .load_pics
	ld e, DEXPAGE_PICS
	farcall DexEntry_Show
	ld a, TRUE
	ldh [hOAMUpdate], a
.load_pics
	farcall Pokedex_PlaceFrontpic
	farcall Pokedex_PlaceBackPic
	farcall InitPartyMenuOBPals ; before the palette of the mini
	farcall Pokedex_place_Mon_Icon
	callfar PlaySpriteAnimations
	ld e, DEXPAGE_PICS
	farcall DexEntry_Show
; The other frames of the animation can replace tiles of the entry.
	farcall Pokedex_StartFrontpicAnim
	xor a
	ld [wPokedexEntryType], a
.spritepage_loop
	callfar PlaySpriteAnimations
	farcall Pokedex_StepFrontpicAnim ; waits for the next frame
	call JoyTextDelay
	ld hl, hJoyPressed
	ld a, [hl]
	and PAD_SELECT ; toggle shininess
	jr nz, .toggle_shininess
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
	jr z, .spritepage_loop
.up_or_down_pressed
	call Pokedex_NextOrPreviousDexEntry
	jr nc, .spritepage_loop
	xor a
	ldh [hBGMapMode], a
	inc a
	ld [wDexEntryStale], a
	jmp .draw_page

.sprite_b
; Show the first frame of the picture until the entry is ready.
	xor a
	ldh [hBGMapMode], a
	farcall Pokedex_PlaceFrontpicGraphic
	ld e, DEXPAGE_PICS
	farcall DexEntry_Show
	farcall DexEntry_ReloadMon
	jmp Pokedex_ReturnToDexEntry

.toggle_shininess:
	xor a
	ldh [hBGMapMode], a
	call Pokedex_toggle_shininess_Pics ; also sets the icon palette
	call WaitBGMap
	jr .spritepage_loop

.toCry:
	call Pokedex_GetSelectedMon
	ld a, [wTempSpecies]
	call GetCryIndex
	ld e, c
	ld d, b
	jmp PlayCry

Pokedex_RedisplayDexEntry:
; Show the entry as it was before it opened another page.
	call LoadTempTilemapToTilemap
	jmp Pokedex_ShowDexEntrySilently

Pokedex_InitOptionScreen:
	xor a
	ld [wDexArrowCursorPosIndex], a
	farcall DexMenu_OpenOption
	jmp Pokedex_IncrementDexPointer

Pokedex_UpdateOptionScreen:
	call Pokedex_MoveMenuCursor
	jr nc, .no_move
	farcall DexMenu_DrawOption
.no_move
	ldh a, [hJoyPressed]
	ld b, a
	and PAD_SELECT | PAD_B
	jr nz, Pokedex_ReturnToGrid
	bit B_PAD_A, b
	ret z
	ld a, [wDexArrowCursorPosIndex]
	ld hl, .MenuActionJumptable
	call Pokedex_LoadPointer
	jp hl

.MenuActionJumptable:
	dw .MenuAction_ColorOption
	dw .MenuAction_ABCMode
	dw .MenuAction_JohtoMode
	dw .MenuAction_NationalMode
	dw .MenuAction_Movedex
	dw .MenuAction_UnownMode

.MenuAction_ColorOption:
	ld a, DEXSTATE_COLOR_OPTION
	ld [wJumptableIndex], a
	ret

.MenuAction_Movedex:
	farcall DexGrid_Close
	farcall Movedex
; The Movedex shares the variables of the list.
	call Pokedex_OrderMonsByMode
	ld a, DEXSTATE_OPTION_SCR
	ld [wJumptableIndex], a
	ret

.MenuAction_UnownMode:
	ld a, DEXSTATE_UNOWN_MODE
	ld [wJumptableIndex], a
	ret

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
	jr z, Pokedex_ReturnToGrid ; Skip if new mode is same as current.

	ld a, b
	ld [wCurDexMode], a
	ld [wLastDexMode], a ; also used for the numbers
	call Pokedex_OrderMonsByMode
	farcall DexMenu_ShowChangingModes
	ld c, 64
	call DelayFrames
	ld de, SFX_CHANGE_DEX_MODE
	call PlaySFX
	ld c, 64
	call DelayFrames
	xor a
	ld [wDexListingScrollOffset], a
	ld [wDexListingScrollOffset + 1], a
	ld [wDexListingCursor], a
	call Pokedex_InitCursorPosition

; Draw the new list out of sight.
	call Pokedex_PrepareGrid
	; fallthrough

Pokedex_ReturnToGrid:
	farcall DexGrid_Reopen
	ld a, DEXSTATE_UPDATE_MAIN_SCR
	ld [wJumptableIndex], a
	ret

Pokedex_MoveMenuCursor:
; Move the cursor of the Option, Colours or Search page. Return carry if it moved.
	ld hl, wDexArrowCursorPosIndex
	ldh a, [hJoyLast]
	bit B_PAD_UP, a
	jr nz, .up
	bit B_PAD_DOWN, a
	jr z, .stay
	ld a, [wDexMenuEntries]
	dec a
	cp [hl]
	jr z, .stay
	inc [hl]
	scf
	ret

.up
	ld a, [hl]
	and a
	ret z
	dec [hl]
	scf
	ret

.stay
	and a
	ret

Pokedex_InitSearchScreen:
	xor a
	ld [wDexArrowCursorPosIndex], a
	ld [wDexSearchMonType2], a
	assert NORMAL == 0
	inc a
	ld [wDexSearchMonType1], a
	farcall DexMenu_OpenSearch
	jmp Pokedex_IncrementDexPointer

Pokedex_UpdateSearchScreen:
	call Pokedex_MoveMenuCursor
	jr c, .changed
	call Pokedex_UpdateSearchMonType
.changed
	jr nc, .no_change
	farcall DexMenu_DrawSearch
.no_change
	ldh a, [hJoyPressed]
	ld b, a
	and PAD_START | PAD_B
	jr nz, Pokedex_ReturnToGrid
	bit B_PAD_A, b
	ret z
	ld a, [wDexArrowCursorPosIndex]
	ld hl, .MenuActionJumptable
	call Pokedex_LoadPointer
	jp hl

.MenuActionJumptable:
	dw .MenuAction_MonSearchType
	dw .MenuAction_MonSearchType
	dw .MenuAction_BeginSearch
	dw Pokedex_ReturnToGrid

.MenuAction_MonSearchType:
	call Pokedex_NextSearchMonType
	farjp DexMenu_DrawSearch

.MenuAction_BeginSearch:
	call Pokedex_SearchForMons
	farcall DexMenu_AnimateSlowpoke
	ld hl, wDexSearchResultCount
	ld a, [hli]
	or [hl]
	jr nz, .show_search_results

; No mon with matching types was found.
	call Pokedex_OrderMonsByMode
	farcall DexMenu_ShowTypeNotFound
	ld c, $80
	call DelayFrames
	xor a
	ld [wDexArrowCursorPosIndex], a
	farjp DexMenu_DrawSearch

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
	ld a, DEXSTATE_SEARCH_RESULTS_SCR
	ld [wJumptableIndex], a
	ret

Pokedex_InitSearchResultsScreen:
; The grid shows the results, which are the list now.
	farcall DexMenu_DrawResultsBox
	call Pokedex_PrepareGrid
	farcall DexGrid_Reopen
	jmp Pokedex_IncrementDexPointer

Pokedex_PrepareGrid:
; Get the grid ready to show another list, out of sight.
	farcall DexGrid_GetListPosition
	ld a, TRUE
	ld [wDexGridDirty], a
	farjp DexGrid_DrawInfo

Pokedex_UpdateSearchResultsScreen:
	ldh a, [hJoyPressed]
	ld b, a
	and PAD_START | PAD_B
	jr nz, .return_to_search_screen
	bit B_PAD_A, b
	jr nz, .go_to_dex_entry
	farjp DexGrid_Update

.go_to_dex_entry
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
	call Pokedex_OrderMonsByMode
	ld a, DEXSTATE_SEARCH_SCR
	ld [wJumptableIndex], a
	call Pokedex_InitSearchScreen
	xor a ; the numbers are black
	ld hl, wDexGridTypeColors + 2 * COLOR_SIZE
	ld [hli], a
	ld [hl], a
	farcall DexGrid_LoadTilemap
	jr Pokedex_PrepareGrid

Pokedex_InitUnownMode:
	farcall DexMenu_OpenUnown
	jmp Pokedex_IncrementDexPointer

Pokedex_UpdateUnownMode:
	ldh a, [hJoyPressed]
	and PAD_A | PAD_B
	jr nz, .a_b
	ld a, [wDexUnownCount]
	ld b, a
	ld hl, wDexCurUnownIndex
	ldh a, [hJoyLast]
	bit B_PAD_RIGHT, a
	jr nz, .right
	bit B_PAD_LEFT, a
	jr nz, .left
	bit B_PAD_UP, a
	jr nz, .up
	bit B_PAD_DOWN, a
	ret z

; down
	ld a, [hl]
	add DEXUNOWN_COLS
	cp b
	jr c, .move
; the last row can be shorter
	dec b
	ld a, -DEXUNOWN_COLS
.find_last_row
	add DEXUNOWN_COLS
	ld c, a
	add DEXUNOWN_COLS
	cp b
	ld a, c
	jr z, .find_last_row
	jr c, .find_last_row
	ld a, [hl]
	cp c
	ret nc
	ld a, b
	jr .move

.a_b
	ld a, DEXSTATE_OPTION_SCR
	ld [wJumptableIndex], a
	ret

.up
	ld a, [hl]
	sub DEXUNOWN_COLS
	ret c
	jr .move

.left
	ld a, [hl]
	and a
	ret z
	dec a
	jr .move

.right
	ld a, [hl]
	inc a
	cp b
	ret nc
.move
	ld [hl], a
	farjp DexMenu_DrawUnown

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

Pokedex_ListingMoveCursorUp:
	ld hl, wDexListingCursor
	ld a, [hl]
	and a
	jr z, .try_scrolling
	dec [hl]
	jr Pokedex_ListingPosChanged
.try_scrolling
	ld hl, wDexListingScrollOffset
	ld a, [hli]
	or [hl]
	jr z, Pokedex_ListingPosStayedSame
	dec hl
	ld a, [hl]
	sub 1
	ld [hli], a
	jr nc, Pokedex_ListingPosChanged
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

Pokedex_DrawNewDexEntryScreenBG:
	ld e, DEXPAGE_NEW_ENTRY
	call Pokedex_DrawDexEntryHeader
	farjp DexEntry_HideButtons

Pokedex_DrawDexEntryScreenBG:
	ld e, DEXPAGE_ENTRY
Pokedex_DrawDexEntryHeader:
	ld a, [wTempSpecies]
	ldh [hCurSpecies], a
	call GetBaseData
	farcall DexEntry_DrawFrame
; place species name
	call GetPokemonName
	hlcoord 9, 1
	call PlaceString
; Print dex number
	hlcoord 9, 2
	ld a, $4d ; No
	ld [hli], a
	ld [hl], $e8 ; .
	farcall DexGrid_GetSpeciesNumber
	hlcoord 11, 2
	call PlaceString
; Check to see if we caught it.  Get out of here if we haven't.
	ld a, [wTempSpecies]
	call CheckCaughtMon
	ret z
; place Caught ball icon
	hlcoord 15, 2
	ld [hl], DEXENTRY_TILE_BALL
	ret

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

_NewPokedexEntry:
	xor a
	ldh [hBGMapMode], a
	farcall DexEntry_StartScroll
	ld e, TRUE
	farcall DexEntry_DrawRightEdge
	ld e, TRUE
	farcall DexEntry_DrawBottomRow
	call Pokedex_ResetBGMapMode
	farcall DexEntry_LoadTiles
	farcall DexEntry_LoadNewMon
	call Pokedex_DrawNewDexEntryScreenBG
	farcall DisplayDexEntry
	call WaitBGMap
	ld a, CGB_POKEDEX_NEW_ENTRY
	call Pokedex_GetCGBLayout
	ldh a, [hCurPartySpecies]
	jmp PlayMonCry

Pokedex_ResetBGMapMode:
	xor a
	ldh [hBGMapMode], a
	ret

Pokedex_InitColorOption:
	ld a, [wCurPokedexColor]
	ld [wDexArrowCursorPosIndex], a
	farcall DexMenu_OpenColors
	jmp Pokedex_IncrementDexPointer

Pokedex_UpdateColorOption:
	call Pokedex_MoveMenuCursor
	jr nc, .no_move
	farcall DexMenu_DrawColors
.no_move
	ldh a, [hJoyPressed]
	ld b, a
	and PAD_SELECT | PAD_B
	jr nz, .return_to_options
	bit B_PAD_A, b
	ret z
; The entries correspond to DEXCOLOR_* constants.
	ld a, [wDexArrowCursorPosIndex]
	ld [wCurPokedexColor], a
	farjp DexMenu_DrawColors

.return_to_options
	ld a, DEXSTATE_OPTION_SCR
	ld [wJumptableIndex], a
	ret
