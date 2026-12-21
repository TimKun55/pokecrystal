; Implements the CGB half of the layout dispatch.
; The SGB equivalent was removed along with SGB support.

CheckCGB:
	ldh a, [hCGB]
	and a
	ret

LoadCGBLayout:
	ld a, b
	cp CGB_DEFAULT
	jr nz, .not_default
	ld a, [wDefaultCGBLayout]
.not_default
	cp CGB_PARTY_MENU_HP_BARS
	jp z, CGB_ApplyPartyMenuHPPals
	call ResetBGPals
	ld l, a
	ld h, 0
	add hl, hl
	ld de, CGBLayoutJumptable
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld de, .done
	push de
	jp hl
.done:
	ret

CGBLayoutJumptable:
; entries correspond to CGB_* constants (see constants/cgb_constants.asm)
	table_width 2
	dw _CGB_BattleGrayscale
	dw _CGB_BattleColors
	dw _CGB_PokegearPals
	dw _CGB_SummaryScreenHPPals
	dw _CGB_Pokedex
	dw _CGB_Pokedex_EvoPage
	dw _CGB_Pokedex_PicsPage
	dw _CGB_SlotMachine
	dw _CGB_Diploma
	dw _CGB_MapPals
	dw _CGB_PartyMenu
	dw _CGB_Evolution
	dw _CGB_Generic
	dw _CGB_MoveList
 	dw _CGB_PokedexSearchOption
	dw _CGB_PackPals
	dw _CGB_TrainerCard
	dw _CGB_TrainerCardJohto
	dw _CGB_TrainerCardKanto
	dw _CGB_PokedexUnownMode
	dw _CGB_BillsPC
	dw _CGB_UnownPuzzle
	dw _CGB_GamefreakLogo
	dw _CGB_PlayerOrMonFrontpicPals
	dw _CGB_TrainerOrMonFrontpicPals
	dw _CGB_IntroPals
	dw _CGB_IntroGenderPals
	dw _CGB_NamingScreen
	dw _CGB_BuyMenu
	dw _CGB_Plain
	dw _CGB_EggSummaryScreen
	dw _CGB_MusicPlayer
	dw _CGB_PCItemStorage
	assert_table_length NUM_CGB_LAYOUTS

_CGB_BattleGrayscale:
	ld hl, PalPacket_BattleGrayscale
	ld de, wBGPals1
	ld c, 4
	call CopyPalettes
	ld hl, PalPacket_BattleGrayscale
	ld de, wBGPals1 palette PAL_BATTLE_BG_EXP
	ld c, 4
	call CopyPalettes
	ld hl, PalPacket_BattleGrayscale
	ld de, wOBPals1
	ld c, 2
	call CopyPalettes
	jp _CGB_FinishBattleScreenLayout

SetDefaultBattlePalette:
	ldh a, [rWBK]
	push af
	ld a, BANK(wTempBattleMonSpecies)
	ldh [rWBK], a
	call .do_it
	pop af
	ldh [rWBK], a
	ret

.do_it
	ld a, b
	and a ; PAL_BATTLE_BG_PLAYER
	jr z, SetBattlePal_Player
	dec a ; PAL_BATTLE_BG_ENEMY
	jr z, SetBattlePal_Enemy
	dec a ; PAL_BATTLE_BG_ENEMY_HP
	jr z, SetBattlePal_EnemyHP
	dec a ; PAL_BATTLE_BG_PLAYER_HP
	jr z, SetBattlePal_PlayerHP
	dec a ; PAL_BATTLE_BG_EXP
	jr z, SetBattlePal_Gender
	dec a ; PAL_BATTLE_BG_5 (unused)
	jr z, SetBattlePal_Player
	dec a ; PAL_BATTLE_BG_6 (unused)
	jr z, SetBattlePal_Player
	dec a ; PAL_BATTLE_BG_TEXT
	jr z, SetBattlePal_Text
	dec a ; PAL_BATTLE_OB_ENEMY
	jr z, SetBattlePal_Enemy
	dec a ; PAL_BATTLE_OB_PLAYER
	jr z, SetBattlePal_Player

	; At this point, a is 1-6. Load a battle object pal.
	ld hl, BattleObjectPals - 1 palettes
	ld bc, 1 palettes
	call AddNTimes
	; FarCopyColorWRAM selects the correct WRAM bank and balances the
	; bank pushed by SetDefaultBattlePalette's wrapper.
	jmp FarCopyColorWRAM

SetBattlePal_Player:
	call GetBattlemonBackpicPalettePointer
	jp LoadPalette_White_Col1_Col2_Black

SetBattlePal_Enemy:
	call GetEnemyFrontpicPalettePointer
	jp LoadPalette_White_Col1_Col2_Black

SetBattlePal_EnemyHP:
	ld a, [wEnemyHPPal]
	jr SetBattlePal_HP

SetBattlePal_PlayerHP:
	ld a, [wPlayerHPPal]
	; fallthrough
SetBattlePal_HP:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld bc, HPBarPals
	add hl, bc
	jp LoadPalette_White_Col1_Col2_Black

SetBattlePal_Gender:
	ld hl, GenderPalette
	jp LoadPalette_White_Col1_Col2_Black

SetBattlePal_Text:
	ld hl, PartyMenuBGPalette
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	jp FarCopyWRAM

_CGB_FinishBattleScreenLayout:
	call _CGB_FinishBattleScreenLayoutNoAttrmap
	jp ApplyAttrmap

_CGB_BattleColors:
	call _CGB_BattleColorsNoAttrmap
	jp ApplyAttrmap

LoadBattleColorsNoAttrmap::
; CGB_BATTLE_COLORS without ApplyAttrmap, for callers that copy the
; attrmap together with the tilemap and palettes in one VBlank.
; ApplyAttrmap's 2-frame copy would otherwise recolor the MoveInfoBox
; icon tiles (still in VRAM) with the text palette before they're replaced.
	call ResetBGPals
_CGB_BattleColorsNoAttrmap:
	ld de, wBGPals1
	call SetBattlePal_Player
	call SetBattlePal_Enemy
	call SetBattlePal_EnemyHP
	call SetBattlePal_PlayerHP
	call SetBattlePal_Gender
	; Palette 5 is reserved for the MoveInfoBox type/category icons,
	; which now sit over textbox tiles (rows 13-14), not over the
	; backsprite. Initialise it to the text palette, so that textbox
	; tiles sharing its attrmap entry (e.g. the no-PP message) are
	; not tinted by the icon colors.
	; LoadBattleCategoryAndTypePals overwrites it on cursor movement.
	call SetBattlePal_Text
	ld de, wOBPals1
	call SetBattlePal_Enemy
	call SetBattlePal_Player
	
	call LoadPlayerBattleCGBLayoutStatusIconPalette
	call LoadEnemyBattleCGBLayoutStatusIconPalette

	ld a, CGB_BATTLE_COLORS
	ld [wDefaultCGBLayout], a
	call ApplyPals
	; fallthrough
_CGB_FinishBattleScreenLayoutNoAttrmap:
	call InitPartyMenuBGPal7
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
	ld a, PAL_BATTLE_BG_ENEMY_HP
	call ByteFill
	hlcoord 0, 4, wAttrmap
	lb bc, 8, 10
	ld a, PAL_BATTLE_BG_PLAYER
	call FillBoxCGB
	hlcoord 10, 0, wAttrmap
	lb bc, 7, 10
	ld a, PAL_BATTLE_BG_ENEMY
	call FillBoxCGB
	hlcoord 0, 0, wAttrmap
	lb bc, 4, 10
	ld a, PAL_BATTLE_BG_ENEMY_HP
	call FillBoxCGB
	hlcoord 1, 1, wAttrmap
	ld a, PAL_BATTLE_BG_EXP
	ld [hl], a
	hlcoord 8, 1, wAttrmap
	ld a, PAL_BATTLE_BG_EXP
	ld [hl], a
	hlcoord 10, 7, wAttrmap
	lb bc, 5, 10
	ld a, PAL_BATTLE_BG_PLAYER_HP
	call FillBoxCGB
	hlcoord 12, 11, wAttrmap
	lb bc, 1, 7
	ld a, PAL_BATTLE_BG_EXP
	call FillBoxCGB
	hlcoord 18, 8, wAttrmap
	ld a, PAL_BATTLE_BG_EXP
	ld [hl], a
	hlcoord 0, 12, wAttrmap
	ld bc, 6 * SCREEN_WIDTH
	ld a, PAL_BATTLE_BG_TEXT
	call ByteFill

; status icons
	; enemy
	hlcoord 2, 1, wAttrmap
	lb bc, 1, 2
	ld a, $6
	call FillBoxCGB
	; player's
	hlcoord 11, 8, wAttrmap
	lb bc, 1, 2
	ld a, $6
	call FillBoxCGB

; Move Type and Category icons: palette 5. These tiles sit over textbox
; tiles, so they default to the text palette (BG7) here. MoveInfoBox
; switches them to BG5 while the box is open and ParsePlayerAction
; restores BG7 on close; leaving them as BG7 by default means later
; GetCGBLayout calls do not re-assert BG5 (and thus do not expose them
; to animation palette changes) while the box is closed.
; 	(no attrmap fill; rows 12-17 already initialised to BG7 above)

.done
	ld hl, BattleObjectPals
	ld de, wOBPals1 palette PAL_BATTLE_OB_GRAY
	ld bc, 6 palettes
	ld a, BANK(wOBPals1)
	jp FarCopyWRAM

InitPartyMenuBGPal7:
	ld hl, PartyMenuBGPalette
	ld de, wBGPals1 palette 7
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	jmp FarCopyWRAM

InitPartyMenuBGPal0:
	ld hl, PartyMenuGenderPalette
	ld de, wBGPals1 palette 0
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	jmp FarCopyWRAM

_CGB_PokegearPals:
	ld a, [wPlayerGender]
	bit PLAYERGENDER_FEMALE_F, a
	jr z, .male
	ld hl, FemalePokegearPals
	jr .got_pals

.male
	ld hl, MalePokegearPals
.got_pals
	ld de, wBGPals1
	ld bc, 8 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	ld hl, PokegearOBPals
	ld de, wOBPals1
	ld bc, 2 palettes
	call FarCopyColorWRAM
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

_CGB_SummaryScreenHPPals:
	ld de, wBGPals1
	ld a, [wCurHPPal]
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld bc, HPBarPals
	add hl, bc
	call LoadPalette_White_Col1_Col2_Black ; hp palette, palette 0
	ldh a, [hCurPartySpecies]
	ld bc, wTempMonDVs
	call GetPlayerOrMonPalettePointer
	call LoadPalette_White_Col1_Col2_Black ; mon palette, palette 1
	ld hl, ExpBarPalette
	call LoadPalette_White_Col1_Col2_Black ; exp palette, palette 2
	ld hl, GenderPalette
	call LoadPalette_White_Col1_Col2_Black ; gender palette, palette 3

	ld a, [wTempMonCaughtBall]
	newfarcall CaughtBallNumberToItem
	ld b, a
	call LoadSummaryScreenBallPalette
	ld a, [wTempMonItem]
	call LoadSummaryScreenItemIconPalette

	ld de, wBGPals1 palette 6
	ld hl, .Palette6White
	call LoadPalette_White_Col1_Col2_Black ; box frame palette, palette 6

	call LoadSummaryScreenStatusIconPalette

; Load Pokemon's Type Palette(s)
	call GetBaseData
	ld a, [wBaseType1]
	ld c, a ; farcall will clobber a for the bank
	farcall GetMonTypeIndex
; load the 1st type pal
	; type index is already in c
	ld de, wBGPals1 palette 7 + 2 ; slot 2 of pal 7, byte 1
	call LoadMonBaseTypePal

	ld a, [wBaseType1]
	ld b, a
	ld a, [wBaseType2]
	cp b
	jr z, .palettes_done
	ld c, a ; farcall will clobber a for the bank
	farcall GetMonTypeIndex
; load the 2nd type pal
	; type index is already in c
	ld de, wBGPals1 palette 7 + 4 ; slot 3 of pal 7, byte 1
	call LoadMonBaseTypePal
.palettes_done
	call WipeAttrmap

	hlcoord 0, 0, wAttrmap ; fontpic
	lb bc, 9, 7
	ld a, $1 ; mon palette
	call FillBoxCGB

	hlcoord 7, 0, wAttrmap ; top right strip of screen
	lb bc, 1, 13
	ld a, $1 ; mon palette
	call FillBoxCGB

	hlcoord 0, 13, wAttrmap ; bottom box and exp bar
	lb bc, 5, SCREEN_WIDTH
	ld a, $2 ; exp palette
	call FillBoxCGB

	hlcoord 7, 2, wAttrmap ; top of right-hand box
	lb bc, 10, 1
	ld a, $6
	call FillBoxCGB

	hlcoord 7, 1, wAttrmap ; left side of right-hand box
	ld bc, 13
	ld a, $6
	call ByteFill

	hlcoord 8, 11, wAttrmap ; bottom of right-hand box
	ld bc, 12
	ld a, $6
	call ByteFill

	hlcoord 8, 2, wAttrmap ; right box and hp bar
	lb bc, 9, 12
	ld a, $0 
	call FillBoxCGB

	hlcoord 1, 11, wAttrmap ; top of page label
	ld bc, 5
	ld a, $6
	call ByteFill

	hlcoord 0, 12, wAttrmap ; top of bottom box
	ld bc, SCREEN_WIDTH
	ld a, $6
	call ByteFill

	hlcoord 2, 11, wAttrmap ; page label name
	lb bc, 2, 3
	ld a, $2
	call FillBoxCGB

	ld a, $6 | OAM_XFLIP ; page label right side
	hlcoord 5, 11, wAttrmap
	lb bc, 2, 1 ; rows 11-12
	call FillBoxCGB

	hlcoord 0, 9, wAttrmap ; pokerus icon
	ld bc, 1
	ld a, $3
	call ByteFill

	hlcoord 5, 9, wAttrmap ; gender icon
	ld bc, 1
	ld a, $3
	call ByteFill

	hlcoord 16, 6, wAttrmap ; caught ball icon
	lb bc, 3, 3
	ld a, $4
	call FillBoxCGB

; mon status
	hlcoord 12, 0, wAttrmap
	lb bc, 1, 2 ; 1 Tile in HEIGHT, 2 Tiles in WIDTH 
	ld a, $6 ; mon base type light/dark pals
	call FillBoxCGB

; mon type(s) 
	hlcoord 8, 7, wAttrmap
	lb bc, 1, 8 ; 1 Tile in HEIGHT, 8 Tiles in WIDTH 
	ld a, $7 ; mon base type light/dark pals
	call FillBoxCGB

; trainer gender icon
	hlcoord 19, 9, wAttrmap
	ld bc, 1
	ld a, $3 ; gender palette
	call ByteFill

; item icon
	hlcoord 2, 8, wAttrmap
	lb bc, 3, 3
	ld a, $5 ; item palette
	call FillBoxCGB

; Friendship Heart
	hlcoord 9, 4, wAttrmap
	ld bc, 1
	ld a, $3 ; gender palette
	call ByteFill

	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

.Palette6White
	db $ff, $ff, $ff, $ff

CopySummaryItemPalette:
	ldh a, [rSVBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rSVBK], a
	ld a, LOW(PALRGB_WHITE)
	ld [de], a
	inc de
	ld a, HIGH(PALRGB_WHITE)
	ld [de], a
	inc de
	ld c, 2 * COLOR_SIZE
.copy_loop
	ld a, b
	call GetFarByte ; preserves hl
	ld [de], a
	inc de
	inc hl
	dec c
	jr nz, .copy_loop
	xor a ; black
	ld [de], a
	inc de
	ld [de], a
	pop af
	ldh [rSVBK], a
	ret

LoadSummaryScreenBallPalette:
	ld hl, BallColors
.pal_scan
	ld a, BANK(BallColors)
	call GetFarByte ; a = this entry's item id; it preserves hl
	cp b
	jr z, .pal_found
	inc a
	jr z, .pal_default ; hit the -1 terminator
	ld de, 1 + 2 * COLOR_SIZE
	add hl, de
	jr .pal_scan
.pal_default
	ld hl, BallColors
	ld b, POKE_BALL
	jr .pal_scan
.pal_found
	inc hl
	ld b, BANK(BallColors) ; a is overwritten on entry to the copier
	ld de, wBGPals1 palette 4
	jr CopySummaryItemPalette

LoadSummaryScreenItemIconPalette:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld bc, ItemIconPalettes
	add hl, bc
	ld b, BANK(ItemIconPalettes) ; a is overwritten on entry to the copier
	ld de, wBGPals1 palette 5
	jr CopySummaryItemPalette

SummaryScreenPals:
INCLUDE "gfx/summary/summary.pal"

_CGB_Pokedex:
	ld de, wBGPals1
	; ld a, PREDEFPAL_POKEDEX
	call CheckPokedexColor
	call GetPredefPal
	call LoadHLPaletteIntoDE ; dex interface palette
	ldh a, [hCurPartySpecies]
	cp $ff
	jr nz, .is_pokemon
	ld hl, PokedexQuestionMarkPalette
	call LoadHLPaletteIntoDE ; green question mark palette
	jr .got_palette

.is_pokemon
	call GetMonPalettePointer
	ld a, [wPokedexShinyToggle]
	bit 0, a
	jr z, .not_shiny
	inc hl
	inc hl
	inc hl
	inc hl
.not_shiny
	call LoadPalette_White_Col1_Col2_Black ; mon palette

; time of day icons for Area Page
	ld a, BANK(wBGPals1)
	ld hl, PokedexTimeOfDayIconPalette
	ld de, wBGPals1 palette 2
	ld bc, 1 palettes
	call FarCopyWRAM

; black background for Pal 7
	ld de, wBGPals1 palette 7 ; First color slot of Pal 7	
	call LoadSingleBlackPal ; loads black into slot 1 of pal 7, since it is normally white
							; but pokedex has black background
; mon type 1	
	ld a, [wTempSpecies]
	ldh [hCurSpecies], a	
	call GetBaseData
	ld a, [wBaseType1]
	
IF SWAP_DARK_GHOST_TYPES == TRUE
	cp GHOST
	jr nz, .check_dark
	ld a, DARK
	jr .done1
.check_dark
	cp DARK
	jr nz, .done1
	ld a, GHOST
.done1
ENDC

	ld c, a ; farcall will clobber a for the bank
	predef GetMonTypeIndex

IF USE_GEN3_STYLE_TYPE_GFX == TRUE
; load the 1st type pal 
	; type index is already in c
	ld de, wBGPals1 palette 7 + 2 ; slot 2 of pal 7
	farcall LoadMonBaseTypePal	; loads type color into slot 2 of pal 7
ENDC

; mon type 2
	ld a, [wBaseType2]
	ld c, a ; farcall will clobber a for the bank
	ld a, [wBaseType1]
	cp c
	jr z, .same_type

IF SWAP_DARK_GHOST_TYPES == TRUE
	ld a, c
	cp GHOST
	jr nz, .check_dark2
	ld a, DARK
	jr .done2
.check_dark2
	cp DARK
	jr nz, .done2
	ld a, GHOST
.done2
	ld c, a	
ENDC
	
	predef GetMonTypeIndex

IF USE_GEN3_STYLE_TYPE_GFX == TRUE
; load the 2nd type pal 
	; type index is already in c
	ld de, wBGPals1 palette 7 + 4 ; slot 3 of pal 7
	farcall LoadMonBaseTypePal ; loads type color into slot 3 of pal 7
	jr .got_palette
ENDC

.same_type
IF USE_GEN3_STYLE_TYPE_GFX == TRUE
	ld de, wBGPals1 palette 7 + 4 ; slot 3 of pal 7
	call LoadSingleBlackPal
ENDC

.got_palette
	call WipeAttrmap
	hlcoord 1, 1, wAttrmap
	lb bc, 7, 7
	ld a, $1 ; green question mark palette
	call FillBoxCGB

IF USE_GEN3_STYLE_TYPE_GFX == TRUE
; mon base types
	hlcoord 9, 4, wAttrmap
	lb bc, 1, 8
	ld a, 7 | OAM_BANK1 ; mon base type pals ; VRAM 1
	call FillBoxCGB
ENDC

	call InitPartyMenuOBPals
	ld hl, PokedexCursorPalette
	ld de, wOBPals1 palette 7 ; green cursor palette
	ld bc, 1 palettes
	ld a, BANK(wOBPals1)
	call FarCopyWRAM

; category enclosure + page nums + A >
	hlcoord 18, 5, wAttrmap
	ld bc, 2
	ld a, 0 | OAM_BANK1 ; dex pal PREDEFPAL_POKEDEX
	call ByteFill
	hlcoord 18, 7, wAttrmap
	ld bc, 2
	ld a, 0 | OAM_BANK1 ; dex pal PREDEFPAL_POKEDEX
	call ByteFill

	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

_CGB_Pokedex_EvoPage:
	call WipeAttrmap

	ld de, wBGPals1
	; ld a, PREDEFPAL_POKEDEX
	call CheckPokedexColor
	call GetPredefPal
	call LoadHLPaletteIntoDE ; dex interface palette

	ld de, wBGPals1 palette 6
	ld a, PREDEFPAL_POKEDEX
	call GetPredefPal
	call LoadHLPaletteIntoDE ; dex interface palette	

; main screen within border, vram 1
	hlcoord 1, 1, wAttrmap
	lb bc, 16, 19
	ld a, 0 | OAM_BANK1 ; VRAM 1
	call FillBoxCGB

IF USE_GEN3_STYLE_TYPE_GFX == TRUE
; mon slot 1 types
	hlcoord 16, 2, wAttrmap
	lb bc, 2, 4
	ld a, 1 | OAM_BANK1 ; VRAM 1
	call FillBoxCGB
; mon slot 2 types
	hlcoord 16, 5, wAttrmap
	lb bc, 2, 4
	ld a, 2 | OAM_BANK1 ; VRAM 1
	call FillBoxCGB
; mon slot 3 types
	hlcoord 16, 8, wAttrmap
	lb bc, 3, 4
	ld a, 3 | OAM_BANK1 ; VRAM 1
	call FillBoxCGB
; mon slot 4 types
	hlcoord 16, 12, wAttrmap
	lb bc, 3, 4
	ld a, 4 | OAM_BANK1 ; VRAM 1
	call FillBoxCGB
ENDC

; flip bottom row of sprite icon borders
	hlcoord 1, 4, wAttrmap
	ld bc, 4
	ld a, 0 | OAM_YFLIP | OAM_BANK1 ; VRAM 1
	call ByteFill
	hlcoord 1, 8, wAttrmap
	ld bc, 4
	call ByteFill	
	hlcoord 1, 12, wAttrmap
	ld bc, 4
	call ByteFill	
	hlcoord 1, 16, wAttrmap
	ld bc, 4
	call ByteFill				

	call InitPartyMenuOBPals
	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

_CGB_Pokedex_EvoPage_PalsOnly:
; The palette half of _CGB_Pokedex_EvoPage above, deliberately without the attrmap.
; For when the Evo page has blacked itself out mid-draw and needs its colours back
; once every row is in VRAM. Re-running the full layout instead re-applies
; wAttrmap, which is rebuilt from scratch by WipeAttrmap/FillBoxCGB and stamped
; back over the type icons' attributes that DisplayDexMonEvos writes straight
; into VRAM as it places each slot - they come out white.
	ld de, wBGPals1
	call CheckPokedexColor
	call GetPredefPal
	call LoadHLPaletteIntoDE ; dex interface palette
	ld de, wBGPals1 palette 6
	ld a, PREDEFPAL_POKEDEX
	call GetPredefPal
	call LoadHLPaletteIntoDE ; dex interface palette
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

_CGB_Pokedex_PicsPage:
	call WipeAttrmap
	ld de, wBGPals1
	; ld a, PREDEFPAL_POKEDEX
	call CheckPokedexColor
	call GetPredefPal
	call LoadHLPaletteIntoDE ; dex interface palette
; pokemon pals
	ldh a, [hCurPartySpecies]
	call GetMonPalettePointer
	ld a, [wPokedexShinyToggle]
	bit 0, a
	jr z, .not_shiny
	inc hl
	inc hl
	inc hl
	inc hl
.not_shiny
	call LoadPalette_White_Col1_Col2_Black ; mon palette
; secondary pokedex pal
	ld de, wBGPals1 palette 6
	ld a, PREDEFPAL_POKEDEX
	call GetPredefPal
	call LoadHLPaletteIntoDE ; dex interface palette	
	
	ld de, wBGPals1 palette 6
	call LoadSingleBlackPal
; black background
	ld de, wBGPals1 palette 7	
	call LoadSingleBlackPal

; animated front pic
	hlcoord 2, 2, wAttrmap
	lb bc, 7, 7
	ld a, 1 | OAM_BANK1 ; VRAM 1
	call FillBoxCGB

; ; back pic
	hlcoord 12, 2, wAttrmap
	lb bc, 6, 6
	ld a, 1 | OAM_BANK1 ; VRAM 1
	call FillBoxCGB

; sprite box border
	hlcoord 2, 14, wAttrmap
	lb bc, 2, 2
	ld a, 0 | OAM_BANK1 ; VRAM 1
	call FillBoxCGB

IF USING_INCREASED_SPRITE_ANIMATION == FALSE
; > CRY, set VRAM	
	hlcoord 14, 0, wAttrmap
	lb bc, 1, 2
	ld a, 0 | OAM_BANK1 ; VRAM 1
	call FillBoxCGB
ENDC

	call InitPartyMenuOBPals
	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

LoadMovedexPalettes:
; Load the current dex color's palette into every BG palette, then the
; first OBJ palette for the list's slider.
	call CheckPokedexColor
	call GetPredefPal
	ld de, wBGPals1
	ld b, 8 + 1
.loop
	push hl
	call LoadHLPaletteIntoDE
	pop hl
	dec b
	jr nz, .loop
	ret

CheckPokedexColor:
	ld a, [wCurPokedexColor]
	cp DEXCOLOR_BLUE
	jr nz, .Purple
	ld a, PREDEFPAL_POKEDEX_BLUE
	ret

.Purple
	cp DEXCOLOR_PURPLE
	jr nz, .Brown
	ld a, PREDEFPAL_RB_PURPLEMON
	ret

.Brown
	cp DEXCOLOR_BROWN
	jr nz, .Green
	ld a, PREDEFPAL_POKEDEX_BROWN
	ret

.Green
	cp DEXCOLOR_GREEN
	jr nz, .Pink
	ld a, PREDEFPAL_RB_GREENMON
	ret

.Pink
	cp DEXCOLOR_PINK
	jr nz, .Yellow
	ld a, PREDEFPAL_RB_PINKMON
	ret

.Yellow
	cp DEXCOLOR_YELLOW
	jr nz, .Cyan
	ld a, PREDEFPAL_RB_YELLOWMON
	ret

.Cyan
	cp DEXCOLOR_CYAN
	jr nz, .Gray
	ld a, PREDEFPAL_RB_CYANMON
	ret

.Gray
	cp DEXCOLOR_GRAY
	jr nz, .Red
	ld a, PREDEFPAL_POKEDEX_GRAY
	ret

.Red
	ld a, PREDEFPAL_POKEDEX
	ret

PokedexQuestionMarkPalette:
INCLUDE "gfx/pokedex/question_mark.pal"

PokedexCursorPalette:
INCLUDE "gfx/pokedex/cursor.pal"

PokedexTimeOfDayIconPalette:
INCLUDE "gfx/pokedex/time_of_day_icon.pal"

_CGB_BillsPC:
	newfarcall GetBoxTheme
BillsPC_PreviewTheme:
	; hl = BillsPC_ThemePals + a * 4 * 2
	ld h, 0
	ld l, a
	add hl, hl
	add hl, hl
	add hl, hl
	ld de, BillsPC_ThemePals
	add hl, de
	; Load palettes
	ld de, wBGPals1
	push hl
	ld c, 2 * 2
	call LoadHLBytesIntoDE
	pop hl
	ld c, 2 * 2
	call LoadHLBytesIntoDE
	push hl
	ld hl, wBGPals1 palette 0
	ld c, 1 * 2
	call LoadHLBytesIntoDE
	pop hl
	ld c, 2 * 2
	call LoadHLBytesIntoDE
	ld hl, BillsPC_WhitePalette
	call LoadHLPaletteIntoDE
	ld hl, wBGPals1 palette 0
	ld de, wBGPals1 palette 3
	ld c, 1 * 2
	call LoadHLBytesIntoDE
	
	ld hl, GenderPalette
	ld de, wBGPals1 palette 0 + 2 ; slot 2 of pal 0
	ld c, 4 ; 2 colors (4 bytes)
	call LoadCPaletteBytesFromHLIntoDE
	
	ld a, [wBillsPC_ApplyThemePals]
	and a
	jr nz, .apply_pals
	ld de, wOBPals1
	ld hl, PokegearOBPals
	ld c, 8 palettes
	call LoadHLBytesIntoDE
	ld de, wOBPals1 palette 1
	ld hl, BillsPC_CursorPalette
	push hl
	call LoadHLPaletteIntoDE
	pop hl
	call LoadHLPaletteIntoDE
	ld hl, BillsPC_PackPalette
	ld de, wOBPals1 palette 4
	call LoadHLPaletteIntoDE
	ld hl, BillsPC_WhitePalette
	ld de, wOBPals1 palette 6
	jp LoadHLPaletteIntoDE
.apply_pals
	farjp BillsPC_SetPals

.GetMonPalette:
	ld bc, wTempMonDVs
	call GetPlayerOrMonPalettePointer
	call LoadPalette_White_Col1_Col2_Black
.GotPalette:
	call WipeAttrmap
	hlcoord 1, 4, wAttrmap
	lb bc, 7, 7
	ld a, $1 ; mon palette
	call FillBoxCGB
	call InitPartyMenuOBPals
	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

_CGB_PokedexUnownMode:
	ld de, wBGPals1
	call CheckPokedexColor
	call GetPredefPal
	call LoadHLPaletteIntoDE
	ldh a, [hCurPartySpecies]
	call GetMonPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	call WipeAttrmap
	hlcoord 6, 7, wAttrmap
	lb bc, 7, 7
	ld a, $1 ; mon palette
	call FillBoxCGB
	call InitPartyMenuOBPals
	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

_CGB_SlotMachine:
	ld hl, SlotMachinePals
	ld de, wBGPals1
	ld bc, 16 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM
	call WipeAttrmap
	hlcoord 0, 0, wAttrmap
	ld de, SlotMachine_Pal
	call _Load_SlotMachine_Pal
	hlcoord 0, 12, wAttrmap
	ld bc, 6 * SCREEN_WIDTH
	ld a, 7
	call ByteFill
	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

_Load_SlotMachine_Pal:
; RBY town map format
; couldn't do it the same way because
; running into space issues
.run
	ld a, [de]
	and a
	ret z
	ld b, a
	and $f
	ld c, a
	ld a, b
	swap a
	and $f
.run_loop
	ld [hli], a
	dec c
	jr nz, .run_loop
	inc de
	jr .run

SlotMachine_Pal:
	INCBIN "gfx/slots/slots_pal.rle"

_CGB_Diploma:
	ld hl, DiplomaPalettes
	ld de, wBGPals1
	ld bc, 8 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	call WipeAttrmap
	call ApplyAttrmap

	hlcoord 2, 0, wAttrmap
	lb bc, 2, 1
	ld a, $1 
	call FillBoxCGB
	call ApplyAttrmap

	hlcoord 17, 0, wAttrmap
	lb bc, 2, 1
	ld a, $1 
	call FillBoxCGB
	call ApplyAttrmap

	hlcoord 3, 0, wAttrmap
	lb bc, 2, 14
	ld a, $2 
	call FillBoxCGB
	call ApplyAttrmap
	
	hlcoord 1, 12, wAttrmap
	lb bc, 5, 9
	ld a, $3 
	call FillBoxCGB
	call ApplyAttrmap

	hlcoord 4, 14, wAttrmap
	lb bc, 1, 3
	ld a, $4 
	call FillBoxCGB
	call ApplyAttrmap

	hlcoord 3, 15, wAttrmap
	lb bc, 1, 5
	ld a, $4 
	call FillBoxCGB
	call ApplyAttrmap

	hlcoord 17, 15, wAttrmap
	lb bc, 2, 2
	ld a, $5 
	call FillBoxCGB
	call ApplyAttrmap

	hlcoord 5, 17, wAttrmap
	lb bc, 1, 10
	ld a, $6 
	call FillBoxCGB
	jmp ApplyAttrmap

_CGB_MapPals:
	call LoadMapPals
	ld a, CGB_MAPPALS
	ld [wDefaultCGBLayout], a
	ret

_CGB_PartyMenu:
	ld hl, PalPacket_PartyMenu
	call CopyFourPalettes
	call InitPartyMenuBGPal0
	call InitPartyMenuBGPal7	
	call InitPartyMenuOBPals
	call InitPartyMenuMonPals
	call InitPartyMenuStatusPals ; this is the new function added in engine\gfx\color.asm

	ld a, [wPartyCount]
	and a
	ret z
	ld c, a ; max number of Party Mons
	ld b, 0 ; how many checked so far
	hlcoord 3, 2, wAttrmap ; matches the new location specified in PlacePartyMonStatus, in party_menu.asm
.loop
	push bc ; party pokemon count (up to six) left, in 'c', number already done in 'b'
	push hl ; hlcoord 3, 2, wAttrmap, will become adjusted based on which Party member we're working on
	; checking for egg, skipping to next party mon if so
	ld a, LOW(wPartySpecies)
	add b
	ld e, a
	ld a, HIGH(wPartySpecies)
	adc 0
	ld d, a
	; 'de' now contains fully adjusted pointer to current Pokemon species in the Party
	ld a, [de] ; the species
	cp EGG
	jr z, .next

	; not an egg
	push hl ; which row we are printing on, based on hlcoord 3, 2, wAttrmap
	ld a, b ; number of Pokemon in Party checked so far
	ld bc, PARTYMON_STRUCT_LENGTH
	ld hl, wPartyMon1Status ; more pointer math to calc the pointer to Status Condition of the Party Mon
	call AddNTimes ; adds 'hl' to 'bc' number of times specified in 'a'
	ld e, l
	ld d, h
	farcall GetStatusConditionIndex ; expects the pointer in 'de'
	; returns Status Condition Index in 'd'
	ld a, d ; status condition index
	pop hl ; which row we are printing on, based on hlcoord 3, 2, wAttrmap
	and a
	jr z, .next ; Status is "OK", nothing else to be done for this Mon
	; get the right Pal for the status condition index, which is in 'a' 
	ld b, $1 ; PSN status index
	ld c, $4 ; PSN pal, includes Toxic, they use same pal
	cp b
	jr z, .done
	ld b, $2 ; PAR status index
	ld c, $5 ; PAR pal
	cp b
	jr z, .done
	ld b, $3 ; SLP status index
	ld c, $6 ; SLP pal
	cp b
	jr z, .done
	ld b, $4 ; BRN Status Index
	ld c, $4 ; BRN pal
	cp b
	jr z, .done
	ld b, $5 ; FRZ Status Index
	ld c, $5 ; FRZ pal
	cp b
	jr z, .done
	; if we are here, only status left is FNT
	ld c, $6 ; FNT pal
.done
	; hlcoord is already done and ready: hlcoord 3, 2, wAttrmap + (Party Mon Row x2)
	ld a, c ; the Status palette
	lb bc, 1, 2 ; box 1 Tile in HEIGHT, 2 Tiles in WIDTH.
	call FillBoxCGB
.next
	pop hl ; 
	ld de, SCREEN_WIDTH * 2 ; adjusts hl to two rows down
	add hl, de
	pop bc ; party pokemon count (up to six) left, in 'c', number already done in 'b'
	inc b ; number of Party Mons checked so far, used in various calculations
	dec c ; number of party mons left to check, stop when 0
	jr nz, .loop
	; done with all party pokemon
	jmp ApplyAttrmap

_CGB_Evolution:
	ld de, wBGPals1
	ld a, c
	and a
	jr z, .pokemon
	ld a, PREDEFPAL_BLACKOUT
	call GetPredefPal
	call LoadHLPaletteIntoDE
	jr .got_palette

.pokemon
	ld hl, wPartyMon1DVs
	ld bc, PARTYMON_STRUCT_LENGTH
	ldh a, [hCurPartyMon]
	call AddNTimes
	ld c, l
	ld b, h
	ld a, [wPlayerHPPal]
	call GetPlayerOrMonPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld hl, BattleObjectPals
	ld de, wOBPals1 palette PAL_BATTLE_OB_GRAY
	ld bc, 6 palettes
	ld a, BANK(wOBPals1)
	call FarCopyWRAM

.got_palette
	call WipeAttrmap
	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

_CGB_Generic:
	ld hl, DiplomaPalettes
	ld de, wBGPals1
	assert DiplomaPalettes + 8 palettes == PartyMenuOBPals
	ld bc, 16 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	ld hl, PalPacket_Generic
	call CopyFourPalettes
	call WipeAttrmap
	jmp ApplyAttrmap

_CGB_UnownPuzzle:
	ld hl, PalPacket_UnownPuzzle
	call CopyFourPalettes
	ld de, wOBPals1
	ld a, PREDEFPAL_UNOWN_PUZZLE
	call GetPredefPal
	call LoadHLPaletteIntoDE
	ldh a, [rWBK]
	push af
	ld a, BANK(wOBPals1)
	ldh [rWBK], a
	ld hl, wOBPals1
	ld a, LOW(palred 31 + palgreen 0 + palblue 0)
	ld [hli], a
	ld a, HIGH(palred 31 + palgreen 0 + palblue 0)
	ld [hl], a
	pop af
	ldh [rWBK], a
	call WipeAttrmap
	jmp ApplyAttrmap

_CGB_TrainerCard:
	ld de, wBGPals1
	xor a ; ETHAN
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld a, FALKNER ; KRIS
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black

	ld hl, MainCardPals
	ld de, wBGPals1 palette 2
	ld bc, 3 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	; fill screen with opposite-gender palette for the card border
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
	ld a, [wPlayerGender]
	and a
	ld a, $1 ; kris
	jr z, .got_gender
	ld a, $0 ; chris
.got_gender
	call ByteFill
	; fill trainer sprite area with same-gender palette
	hlcoord 14, 1, wAttrmap
	lb bc, 7, 5
	ld a, [wPlayerGender]
	and a
	ld a, $0 ; ethan
	jr z, .got_gender2
	ld a, $1 ; kris
.got_gender2
	call FillBoxCGB

	hlcoord 2, 15, wAttrmap
	lb bc, 2, 2
	ld a, $2
	call FillBoxCGB

	hlcoord 5, 15, wAttrmap
	lb bc, 2, 2
	ld a, $3
	call FillBoxCGB

	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

MainCardPals:
INCLUDE "gfx/trainer_card/main_card.pal"

_CGB_TrainerCardJohto:
	ld de, wBGPals1
	xor a ; ETHAN
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld a, FALKNER ; KRIS
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld a, BUGSY
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld a, WHITNEY
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld a, MORTY
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld a, CHUCK
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
;	ld a, JASMINE
;	call GetTrainerPalettePointer
;	call LoadPalette_White_Col1_Col2_Black
	ld a, PRYCE
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black

	ld hl, MainCardPals
	ld de, wBGPals1 palette 7
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	ld hl, .JohtoBadgePalettes
	ld bc, 8 palettes
	ld a, BANK(wOBPals1)
	call FarCopyWRAM

	; fill screen with opposite-gender palette for the card border
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
	ld a, [wPlayerGender]
	and a
	ld a, $1 ; kris
	jr z, .got_gender
	ld a, $0 ; ethan
.got_gender
	call ByteFill
	; fill trainer sprite area with same-gender palette
	hlcoord 14, 1, wAttrmap
	lb bc, 7, 5
	ld a, [wPlayerGender]
	and a
	ld a, $0 ; ethan
	jr z, .got_gender2
	ld a, $1 ; kris
.got_gender2
	call FillBoxCGB

;	hlcoord 1, 8, wAttrmap
;	lb bc, 1, SCREEN_WIDTH -2
;	ld a, $7
;	call FillBoxCGB

	hlcoord 3, 10, wAttrmap
	lb bc, 3, 3
	ld a, $1 ; falkner
	call FillBoxCGB
	hlcoord 7, 10, wAttrmap
	lb bc, 3, 3
	ld a, $2 ; bugsy
	call FillBoxCGB
	hlcoord 11, 10, wAttrmap
	lb bc, 3, 3
	ld a, $3 ; whitney
	call FillBoxCGB
	hlcoord 15, 10, wAttrmap
	lb bc, 3, 3
	ld a, $4 ; morty
	call FillBoxCGB
	hlcoord 3, 13, wAttrmap
	lb bc, 3, 3
	ld a, $5 ; chuck
	call FillBoxCGB
	hlcoord 7, 13, wAttrmap
	lb bc, 3, 3
	ld a, $5 ; jasmine
	call FillBoxCGB
	hlcoord 11, 13, wAttrmap
	lb bc, 3, 3
	ld a, $6 ; pryce
	call FillBoxCGB
	; clair uses kris's palette
;	ld a, [wPlayerGender]
;	and a
;	push af
;	jr z, .got_gender3
	hlcoord 15, 13, wAttrmap
	lb bc, 3, 3
	ld a, $1
	call FillBoxCGB
;.got_gender3
;	pop af
;	ld c, $0
;	jr nz, .got_gender4
;	inc c
;.got_gender4
;	ld a, c
;	hlcoord 18, 1, wAttrmap
;	ld [hl], a
	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

.JohtoBadgePalettes:
INCLUDE "gfx/trainer_card/johto_badges.pal"

_CGB_TrainerCardKanto:
 	ld de, wBGPals1
	xor a ; ETHAN & MISTY
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld a, FALKNER ; KRIS
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld a, LT_SURGE ; ERIKA
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld a, SABRINA
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld a, JANINE
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	ld a, BROCK
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black
;	ld a, BLAINE
;	call GetTrainerPalettePointer
;	call LoadPalette_White_Col1_Col2_Black
	ld a, BLUE
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black

	ld hl, MainCardPals
	ld de, wBGPals1 palette 7
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM
	
	ld hl, .KantoBadgePalettes
	ld bc, 8 palettes
	ld a, BANK(wOBPals1)
	call FarCopyWRAM
	
	; fill screen with opposite-gender palette for the card border
	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_AREA
	ld a, [wPlayerGender]
	and a
	ld a, $1 ; kris
	jr z, .got_gender
	ld a, $0 ; ethan
.got_gender
	call ByteFill
	; fill trainer sprite area with same-gender palette
	hlcoord 14, 1, wAttrmap
	lb bc, 7, 5
	ld a, [wPlayerGender]
	and a
	ld a, $0 ; ethan
	jr z, .got_gender2
	ld a, $1 ; kris
.got_gender2
	call FillBoxCGB

;	hlcoord 1, 8, wAttrmap
;	lb bc, 1, SCREEN_WIDTH -2
;	ld a, $7
;	call FillBoxCGB

	hlcoord 3, 10, wAttrmap ; 11, 10, wAttrmap
	lb bc, 3, 3
	ld a, $2 ; lt.surge / erika
	call FillBoxCGB
	hlcoord 7, 10, wAttrmap ; 7, 13, wAttrmap
	lb bc, 3, 3	
	ld a, $3 ; sabrina / blaine
	call FillBoxCGB
	hlcoord 11, 10, wAttrmap ; 7, 10, wAttrmap
	lb bc, 3, 3	
	ld a, $0 ; misty / ethan
	call FillBoxCGB
	hlcoord 15, 10, wAttrmap
	lb bc, 3, 3	
	ld a, $2 ; erika / lt.surge
	call FillBoxCGB
	hlcoord 3, 13, wAttrmap
	lb bc, 3, 3	
	ld a, $4 ; janine
	call FillBoxCGB
	hlcoord 7, 13, wAttrmap
	lb bc, 3, 3
	ld a, $5 ; brock
	call FillBoxCGB
	hlcoord 11, 13, wAttrmap
	lb bc, 3, 3
	ld a, $5 ; blaine / sabrina
	call FillBoxCGB
	hlcoord 15, 13, wAttrmap
	lb bc, 3, 3
	ld a, $6 ; blue
	call FillBoxCGB
	; top-right corner still uses the border's palette
	ld a, [wPlayerGender]
	and a
	ld a, $1 ; kris
	jr z, .got_gender3
	ld a, $0 ; ethan
.got_gender3
	hlcoord 18, 1, wAttrmap
	ld [hl], a
	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

.KantoBadgePalettes:
INCLUDE "gfx/trainer_card/kanto_badges.pal"

_CGB_MoveList:
	ld de, wBGPals1
	ld a, PREDEFPAL_GOLDENROD
	call GetPredefPal
	call LoadHLPaletteIntoDE
	ld a, [wPlayerHPPal]
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld bc, HPBarPals
	add hl, bc
	call LoadPalette_White_Col1_Col2_Black
	call WipeAttrmap

; Category and Type Icon Pals
	ldh a, [hCurSpecies]
	ld c, a
	call GetMoveTypeCategory ; b = category, c = type
	push bc
	ld de, wBGPals1 palette 2 + 2 ; slot 2 of pal 2
	call LoadCategoryIconPalette
	pop bc

	ld de, wBGPals1 palette 2 + 6
	call LoadSingleBlackPal

	push bc ; LoadPalette_White_Col1_Col2_Black clobbers c (type)
	ld hl, GenderPalette
	call LoadPalette_White_Col1_Col2_Black ; PAL_BATTLE_BG_5
	pop bc

	ld de, wBGPals1 palette 4 + 2 ; slot 2 of palette 4
	call LoadTypeIconPalette

; Category tiles
	hlcoord 16, 12, wAttrmap
	ld bc, 2 ; area 1 Tile in HEIGHT, 8 Tiles in WIDTH
	ld a, $2 ; Palette 2
	call ByteFill

; Type tiles
	hlcoord 11, 12, wAttrmap
	ld bc, 4 ; area 1 Tile in HEIGHT, 8 Tiles in WIDTH
	ld a, $4 ; Palette 4
	call ByteFill

; Gender tile
	hlcoord 17, 0, wAttrmap
	ld bc, 1 ; area 1 Tile in HEIGHT, 8 Tiles in WIDTH
	ld a, $3 ; Palette 3
	call ByteFill

; fix left menu arrow, since we dont have left facing arrow
	hlcoord 1, 0, wAttrmap
	ld bc, 1 ; 1x1 Square
	xor a ; pal 0, default palette
	set 5, a ; flip on x axis
	call ByteFill	

	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

_CGB_PokedexSearchOption:
	ld de, wBGPals1
	call CheckPokedexColor
	call GetPredefPal
	call LoadHLPaletteIntoDE
	call WipeAttrmap
	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

_CGB_PackPals:
; pack pals
	ld a, [wBattleType]
	cp BATTLETYPE_TUTORIAL
	jr z, .tutorial_female

	ld a, [wPlayerGender]
	bit PLAYERGENDER_FEMALE_F, a
	jr z, .male

.tutorial_female
	ld hl, .KrisPackPals
	jr .got_gender

.male
	ld hl, .EthanPackPals

.got_gender
	ld de, wBGPals1
	ld bc, 5 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM
	call LoadRegisteredIconPalette
	call WipeAttrmap

	hlcoord 0, 0, wAttrmap ; ◀▶ Pocket ▼▲ Items
	lb bc, 1, 10
	ld a, $3
	call FillBoxCGB

	hlcoord 10, 0, wAttrmap ; SEL Move STA Sort
	lb bc, 1, 10
	ld a, $4
	call FillBoxCGB

	hlcoord 5, 2, wAttrmap ; "REG" icon, TM/HM numbers
	lb bc, 10, 2
	ld a, $6
	call FillBoxCGB

	hlcoord 7, 2, wAttrmap ; red arrow
	lb bc, 9, 1
	ld a, $1
	call FillBoxCGB

	hlcoord 0, 3, wAttrmap ; pocket picture
	lb bc, 4, 5
	ld a, $2
	call FillBoxCGB

	hlcoord 11, 13, wAttrmap ; move type icon
	lb bc, 1, 4
	ld a, $6
	call FillBoxWithByte
	hlcoord 15, 13, wAttrmap ; move category icon
	lb bc, 1, 3
	ld a, $5
	call FillBoxWithByte

	hlcoord 1, 8, wAttrmap ; item icon
	lb bc, 3, 3
	ld a, $7
	call FillBoxWithByte

	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

.EthanPackPals:
INCLUDE "gfx/pack/pack.pal"

.KrisPackPals:
INCLUDE "gfx/pack/pack_f.pal"

LoadRegisteredIconPalette:
; Load the "REG" icon's colors to BG palette 6, which the TM/HM pocket shares
; for its type icons. They show at the next palette update.
	ld hl, .Palette
	ld de, wBGPals1 palette 6
	ld bc, 1 palettes
	call FarCopyColorWRAM
	ld hl, .Palette
	ld de, wBGPals2 palette 6
	ld bc, 1 palettes
	jmp FarCopyColorWRAM

.Palette:
INCLUDE "gfx/pack/registered_icon.pal"


_CGB_GamefreakLogo:
	ld de, wBGPals1
	ld a, PREDEFPAL_GAMEFREAK_LOGO_BG
	call GetPredefPal
	call LoadHLPaletteIntoDE
	ld hl, .GamefreakDittoPalette
	ld de, wOBPals1
	call LoadHLPaletteIntoDE
	ld hl, .GamefreakDittoPalette
	ld de, wOBPals1 palette 1
	jmp LoadHLPaletteIntoDE

.GamefreakDittoPalette:
INCLUDE "gfx/splash/ditto.pal"

_CGB_PlayerOrMonFrontpicPals:
	ld de, wBGPals1
	ldh a, [hCurPartySpecies]
	ld bc, wTempMonDVs
	call GetPlayerOrMonPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	call WipeAttrmap
	call ApplyAttrmap
	jmp ApplyPals


_CGB_IntroPals:
	ld de, wBGPals1
	ldh a, [hCurPartySpecies]
	ld bc, wTempMonDVs
	call GetFrontpicPalettePointer
	call LoadPalette_White_Col1_Col2_Black

	ld hl, IntroGradientPalette
	ld de, wBGPals1 palette 1
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	call WipeAttrmap

	hlcoord 0, 0, wAttrmap
	lb bc, 3, 20
	ld a, $1
	call FillBoxWithByte
	call ApplyAttrmap
	jmp ApplyPals

_CGB_IntroGenderPals:
	ld de, wBGPals1 palette 0
	xor a ; ETHAN
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black

	ld hl, IntroGradientPalette
	ld bc, 1 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	ld a, FALKNER ; KRIS
	call GetTrainerPalettePointer
	call LoadPalette_White_Col1_Col2_Black

	call WipeAttrmap

	hlcoord 0, 0, wAttrmap
	lb bc, 3, 20
	ld a, $1
	call FillBoxWithByte

	hlcoord 11, 3, wAttrmap ; Kris' side
	lb bc, 8, 5 ; 8 tall to count the cursor
	ld a, $2
	call FillBoxWithByte

	call ApplyAttrmap
	jmp ApplyPals

IntroGradientPalette:
INCLUDE "gfx/new_game/intro_gradient.pal"

_CGB_NamingScreen:
	ld hl, NamingScreenPalettes
	ld de, wBGPals1
	ld bc, 2 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	call WipeAttrmap

	hlcoord 0, 0, wAttrmap
	lb bc, 6, 20
	ld a, $1
	call FillBoxWithByte

	hlcoord 0, 15, wAttrmap
	lb bc, 3, 20
	ld a, $1
	call FillBoxWithByte

; Gender tile
	hlcoord 1, 2, wAttrmap
	ld bc, 1
	ld a, $0
	call ByteFill

	call InitPartyMenuOBPals
	call ApplyAttrmap
	jmp ApplyPals

NamingScreenPalettes:
INCLUDE "gfx/naming_screen/naming_screen.pal"

_CGB_BuyMenu:
	ld hl, MartMenuPals
.ok
	ld de, wBGPals1
	ld bc, 3 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	call WipeAttrmap

	hlcoord 6, 4, wAttrmap
	lb bc, 7, 1
	ld a, $2
	call FillBoxWithByte

	hlcoord 1, 8, wAttrmap ; item icon
	lb bc, 3, 3
	ld a, $7
	call FillBoxWithByte

	call InitPartyMenuOBPals
	call ApplyAttrmap
	jmp ApplyPals

MartMenuPals:
INCLUDE "gfx/mart/mart.pal"

_CGB_PCItemStorage:
	ld hl, PCItemUIPals
	ld de, wBGPals1
	ld bc, 4 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	call WipeAttrmap

	; 5x5 area Withdraw Item graphic (BG1).
	hlcoord 0, 2, wAttrmap
	lb bc, 5, 5
	ld a, 1
	call FillBoxWithByte

	; 'Item' and ball overlap (BG2).
	hlcoord 1, 4, wAttrmap
	lb bc, 1, 3
	ld a, 2
	call FillBoxWithByte

	; ball icon (BG3).
	hlcoord 1, 5, wAttrmap
	lb bc, 2, 3
	ld a, 3
	call FillBoxWithByte

	; Item icon (BG7).
	hlcoord 1, 8, wAttrmap
	lb bc, 3, 3
	ld a, 7
	call FillBoxWithByte

	call ApplyAttrmap
	jmp ApplyPals

PCItemUIPals:
INCLUDE "gfx/pc/pc_item_ui.pal"

_CGB_TrainerOrMonFrontpicPals:
	ld de, wBGPals1
	ldh a, [hCurPartySpecies]
	ld bc, wTempMonDVs
	call GetFrontpicPalettePointer
	call LoadPalette_White_Col1_Col2_Black
	call WipeAttrmap
	call ApplyAttrmap
	jmp ApplyPals

LoadItemIconPalette:
	ldh a, [hCurItem]
LoadItemIconPaletteFromA:
	cp NUM_ITEMS + 1
	jr c, .ok
	xor a
.ok
	ld bc, ItemIconPalettes
LoadIconPalette:
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, bc
LoadIconPaletteFromHL:
	ld de, wBGPals1 palette 7 + 2
	ld bc, 4
	call FarCopyColorWRAM
	ld hl, BlackColor
	ld bc, 2
	jmp FarCopyColorWRAM

WhiteColor:
	RGB 31, 31, 31

BlackColor:
	RGB 00, 00, 00

LoadTMHMIconPalette:
	ld a, [wNamedObjectIndex]
	ld c, a
	call GetMoveTypeCategory ; b = category, c = type
	push bc
; Type Icon Pals
	ld de, wBGPals1 palette 6 + 2 ; slot 2 of palette 6
	call LoadTypeIconPalette

; Colour 0 of palette 6 = white (FarCopyColorWRAM clobbers bc)
	push bc
	ld hl, WhiteColor
	ld de, wBGPals1 palette 6
	ld bc, 2
	call FarCopyColorWRAM
	pop bc

; Category Icon Pals
	ld de, wBGPals1 palette 5 + 2 ; slot 2 of pal 5
	call LoadCategoryIconPalette
	pop bc

; TM Icon palette
	ld a, c ; type index (restored from the stack above)
	ld hl, TMHMTypeIconPals
	ld c, a
	ld b, 0
rept 4
	add hl, bc
endr
	ld de, wBGPals1 palette 7 + 2
	ld bc, 4
	call FarCopyColorWRAM
	ld hl, BlackColor
	ld bc, 2
	jmp FarCopyColorWRAM

_CGB_Plain:
	ld b, 8
	ld de, wBGPals1
.loop
	ld hl, Gen1DiplomaPalette
	call LoadHLPaletteIntoDE
	dec b
	jr nz, .loop

	; de == wOBPals1
	ld hl, PokegearOBPals
	ld c, 8 palettes
	call LoadHLBytesIntoDE

	call WipeAttrmap
	jp ApplyAttrmap

Gen1DiplomaPalette:
INCLUDE "gfx/diploma/plain.pal" ; todo: replace this polished port

PokegearOBPals:
INCLUDE "gfx/icons/icons.pal" ; todo: replace this polished port

_CGB_EggSummaryScreen:
	ld de, wBGPals1
	ld a, [wCurHPPal]
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	ld bc, HPBarPals
	add hl, bc
	call LoadPalette_White_Col1_Col2_Black ; hp palette, palette 0
	ldh a, [hCurPartySpecies]
	ld bc, wTempMonDVs
	call GetPlayerOrMonPalettePointer
	call LoadPalette_White_Col1_Col2_Black ; mon palette, palette 1

	ld hl, EggSummaryPals
	ld de, wBGPals1 palette 2
	ld bc, 3 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM

	call WipeAttrmap
	call ApplyAttrmap

	hlcoord 0, 0, wAttrmap
	lb bc, 9, 7
	ld a, $1 ; mon palette
	call FillBoxCGB

	hlcoord 8, 0, wAttrmap
	lb bc, 9, 12
	ld a, $2 
	call FillBoxCGB

	hlcoord 0, 9, wAttrmap
	lb bc, 1, 20
	ld a, $3 
	call FillBoxCGB

	hlcoord 0, 10, wAttrmap
	lb bc, 8, 20
	ld a, $4 
	call FillBoxCGB

	call ApplyAttrmap
	call ApplyPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

_CGB_MusicPlayer:
	ld hl, .MusicPlayerPalettes
	ld de, wBGPals1
	ld bc, 2 palettes
	ld a, BANK(wBGPals1)
	call FarCopyWRAM
	call ApplyPals
	call WipeAttrmap

	hlcoord 0, 0, wAttrmap
	ld bc, SCREEN_WIDTH * SCREEN_HEIGHT
	ld a, $0
	call ByteFill

	hlcoord 0, 0, wAttrmap
	lb bc, 3, 2
	ld a, $1
	call FillBoxCGB

	hlcoord 18, 0, wAttrmap
	lb bc, 3, 2
	ld a, $1
	call FillBoxCGB
	jmp ApplyAttrmap

.MusicPlayerPalettes:
INCLUDE "gfx/music_player/music_player.pal"
