DEF MINT_MENU_ROWS EQU 4

MintNature:
; The Mint Lady's special. hScriptVar out: FALSE if cancelled, else
; MINT_CHANGED or MINT_RESTORED. Leaves the nickname in wStringBuffer1 and
; the chosen nature's name in wStringBuffer2.
	call SelectMonFromParty
	jr c, .cancel
	ldh a, [hCurPartySpecies]
	cp EGG
	jr nz, .not_egg
	ld hl, .EggText
	call PrintText
.cancel
	xor a ; FALSE
	ldh [hScriptVar], a
	ret

.not_egg
	call GetCurNickname
	call LoadStandardMenuHeader
	xor a
	ld [wMenuScrollPosition], a
	inc a
.choose
	push af
	ld hl, .WhichNatureText
	call PrintText
	ld hl, .MenuHeader
	call CopyMenuHeader
	pop af
	ld [wMenuCursorPosition], a
	call InitScrollingMenu
	call UpdateSprites
	call ScrollingMenu
	ld a, [wMenuJoypad]
	cp PAD_B
	jr z, .close_cancel
	ld a, [wMenuSelection]
	cp -1 ; Cancel
	jr z, .close_cancel
	ld e, a ; chosen nature

	call .GetDVBlock
	newfarcall GetStatNature
	call .SameEffect
	jr nz, .new_effect
	ld hl, .AlreadyText
	call PrintText
	ld a, [wMenuCursorY]
	jr .choose

.new_effect
	; Choosing what its own nature does undoes the Mint.
	newfarcall GetOwnNature
	call .SameEffect
	jr z, .restore
	ld a, e
	inc a ; nature + 1
	ld d, MINT_CHANGED
	jr .got_mint
.restore
	xor a ; no Mint
	ld d, MINT_RESTORED
.got_mint
	newfarcall SetMintNature
	ld a, d
	ldh [hScriptVar], a
	ld b, e
	call GetNatureName
	call CopyName1 ; to wStringBuffer2
	newfarcall RecalcHyperTrainedStats
	jmp CloseWindow

.close_cancel
	call CloseWindow
	jr .cancel

.SameEffect:
; a, e = natures. Returns z if they raise and lower the same stats.
; Preserves de and hl.
	push de
	push hl
	newfarcall GetNatureArrowStats
	push bc
	ld a, e
	newfarcall GetNatureArrowStats
	pop hl
	ld a, b
	cp h
	jr nz, .done
	ld a, c
	cp l
.done
	pop hl
	pop de
	ret

.GetDVBlock:
	ld a, MON_DVS
	jmp GetPartyParamLocation

.MenuHeader:
	db MENU_BACKUP_TILES
	; InitScrollingMenu draws the frame one tile outside these coords.
	menu_coords 1, 1, SCREEN_WIDTH - 2, 1 + MINT_MENU_ROWS * 2
	dw .MenuData
	db 1 ; default option

.MenuData:
	db SCROLLINGMENU_DISPLAY_ARROWS ; flags
	db MINT_MENU_ROWS, 0 ; rows, columns
	db SCROLLINGMENU_ITEMS_NORMAL ; item format
	dba .Natures
	dba .PrintNature
	dba NULL
	dba NULL

.Natures:
	db NUM_NATURES
	for n, NUM_NATURES
		db n
	endr
	db -1

.PrintNature:
; de = tilemap position, wMenuSelection = nature.
; Prints its name, then what it raises and lowers: "Adamant +Atk -SpA".
	push de
	ld a, [wMenuSelection]
	ld b, a
	call GetNatureName
	pop hl
	push hl
	call PlaceString
	pop hl
	ld bc, 8
	add hl, bc
	ld a, [wMenuSelection]
	newfarcall GetNatureArrowStats
	ld a, b
	and a
	ld de, .NeutralString
	jmp z, PlaceString
	ld [hl], '+'
	inc hl
	call .PlaceStat
	inc hl
	inc hl
	inc hl
	inc hl
	ld [hl], '-'
	inc hl
	ld b, c
.PlaceStat:
; b = stat, hl = tilemap position. Preserves bc and hl.
	push bc
	push hl
	ld a, b
	sub STAT_ATK
	add a
	add a
	ld c, a
	ld b, 0
	ld hl, .StatNames
	add hl, bc
	ld d, h
	ld e, l
	pop hl
	push hl
	call PlaceString
	pop hl
	pop bc
	ret

.StatNames:
; 4 bytes each, in STAT_ATK to STAT_SDEF order
	db "Atk@"
	db "Def@"
	db "Spe@"
	db "SpA@"
	db "SpD@"

.NeutralString:
	db "Neutral@"

.WhichNatureText:
	text "Which nature for"
	line "@"
	text_ram wStringBuffer1
	text "?"
	done

.AlreadyText:
	text_ram wStringBuffer1
	text_start
	line "already has that"
	cont "nature's effect!"
	prompt

.EggText:
	text "An Egg can't eat"
	line "a Mint Leaf!"
	prompt
