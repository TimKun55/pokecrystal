	const_def
	const DEXENTRY_LORE      ; 0 ; bit 0, $1
	const DEXENTRY_BASESTATS ; 1 ; bit 1, $2
	const DEXENTRY_LVLUP     ; 2 ; bit 2, $4
	const DEXENTRY_FIELD     ; 3 ; bit 3, $8
	const DEXENTRY_EGG		 ; 4 ; bit 4, $10, 16
	const DEXENTRY_TMS       ; 5 ; bit 5, $20, 32
	; const DEXENTRY_HMS       ; bit 6, $40, 64
	const DEXENTRY_MTS       ; 6 ;bit 7, $80, 128
	const DEXENTRY_EVO		 ; 7
	const DEXENTRY_PICS      ; 8
	const DEXENTRY_AREA_NONE	;  9
	const DEXENTRY_AREA_GRASS_JOHTO   ; 10 / A
	const DEXENTRY_AREA_GRASS_KANTO   ; 11 / B
	const DEXENTRY_AREA_GRASS_SWARM   ; 12 / C
	const DEXENTRY_AREA_SURF_JOHTO    ; 13 / D
	const DEXENTRY_AREA_SURF_KANTO    ; 14 / E
	const DEXENTRY_AREA_SURF_SWARM   ; 15 / F
	const DEXENTRY_AREA_RODS    ; 16 / 0x10
	const DEXENTRY_AREA_TREES_COMMON   ; 17 / 0x11
	const DEXENTRY_AREA_TREES_RARE   ; 18 / 0x12
	const DEXENTRY_AREA_ROCKSMASH   ; 19 / 0x13
	const DEXENTRY_AREA_CONTEST ; 20 / 0x14
	const DEXENTRY_AREA_ROAMING ; 21 / 0x15
	const DEXENTRY_AREA_CASINO ; 22 / 0x16
	const DEXENTRY_AREA_NPCTRADES ; 23 / 0x17
	const DEXENTRY_AREA_EVENTWILDMONS ; 24 / 0x18
	const DEXENTRY_AREA_GIFTMONS ; 25 / 0x19
	
EXPORT DEXENTRY_LORE
EXPORT DEXENTRY_BASESTATS
EXPORT DEXENTRY_LVLUP
EXPORT DEXENTRY_FIELD
EXPORT DEXENTRY_EGG
EXPORT DEXENTRY_TMS
; EXPORT DEXENTRY_HMS
EXPORT DEXENTRY_MTS
EXPORT DEXENTRY_EVO		 ; 7
EXPORT DEXENTRY_PICS      ; 8

EXPORT DEXENTRY_AREA_GRASS_JOHTO
EXPORT DEXENTRY_AREA_GRASS_KANTO
EXPORT DEXENTRY_AREA_GRASS_SWARM

EXPORT DEXENTRY_AREA_SURF_JOHTO
EXPORT DEXENTRY_AREA_SURF_KANTO
EXPORT DEXENTRY_AREA_SURF_SWARM

EXPORT DEXENTRY_AREA_RODS
EXPORT DEXENTRY_AREA_TREES_COMMON
EXPORT DEXENTRY_AREA_TREES_RARE
EXPORT DEXENTRY_AREA_ROCKSMASH
EXPORT DEXENTRY_AREA_CONTEST
EXPORT DEXENTRY_AREA_ROAMING
EXPORT DEXENTRY_AREA_CASINO
EXPORT DEXENTRY_AREA_NPCTRADES
EXPORT DEXENTRY_AREA_EVENTWILDMONS
EXPORT DEXENTRY_AREA_GIFTMONS

EXPORT DEXENTRY_AREA_NONE

DEF NUM_FIELD_MOVES EQU 14 

HandlePageNumReset:
	ld b, a
	ld a, [wPokedexEntryType]
	cp b
	ret z
	ld a, b
	ld [wPokedexEntryType], a
	xor a
	ld [wPokedexEntryPageNum], a
	ret

DisplayDexEntry:
	ld a, [wPokedexEntryType]
	and a
	jr nz, .next
	ld a, DEXENTRY_LORE
	call HandlePageNumReset
	hlcoord 16, 2
	ld a, [wPokedexShinyToggle]
	bit 0, a
	jr z, .not_shiny
	ld [hl], '<DEX_⁂>'
	jr .next
.not_shiny
	ld [hl], ' '	
.next
	ld a, DEXENTRY_LORE
	call HandlePageNumReset
	call Pokedex_Clearbox
; take away page num and A press since we're assuming we haven't seen the mon
; will re-print if we have, later
	call UncaughtMon_Info_Erase_PageNum

	ld a, [wTempSpecies]
	ld b, a
	call GetDexEntryPointer
	ld a, b
	push af

    push bc
    hlcoord 9, 6
    ld a, ' '
    ld bc, 11
    call ByteFill
    pop bc
	
    pop af
    push af
	hlcoord 9, 6
	call PlaceFarString ; dex species nickname
	push bc ; bank?
	push de ; dex entry ptr
	hlcoord 9, 7
	ld de, String_pokemon
	call PlaceString
	pop de ; dex entry ptr
	pop bc ; bank?
	ld h, b
	ld l, c
	push de ; dex entry ptr
	ld a, [wTempSpecies]
	call CheckCaughtMon
	pop hl ; dex entry ptr
	pop bc ; bank?
	jmp z, UncaughtMon_Info_Erase_PageNum ; ret z ; leave if we havent caught
; Get the height of the Pokemon.
	ldh a, [hCurPartySpecies]
	ldh [hCurSpecies], a
	inc hl
	ld a, b
	push af
	inc hl
	inc hl
	inc hl
	push hl
	ld a, [wPokedexEntryPageNum]
	and a ; check for page 2
	jr nz, .page2
; Page 1
	call Pokedex_PrintPageNum
	pop de
	inc de
	pop af
	hlcoord 2, 10
	push af
	call PlaceFarString
	pop bc
	jmp DexEntry_IncPageNum
; Page 2
.page2
	pop de
	inc de
	pop af
	hlcoord 2, 10
	push af
	call PlaceFarString
	pop bc
	push bc
	push de
	lb bc, 5, SCREEN_WIDTH - 1
	hlcoord 1, 10
	call ClearBox
	call Pokedex_PrintPageNum
	pop de
	inc de
	pop af
	hlcoord 2, 10
	call PlaceFarString
	xor a
	ld [wPokedexEntryPageNum], a
	ret
String_pokemon:
	db " #mon @"

GetDexEntryPointer:
; return dex entry pointer b:de
	push hl
	ld a, b
	get_species_index
	ld d, h
	ld e, l
	ld hl, PokedexDataPointerTable - 3
	add hl, de
	add hl, de
	add hl, de
	; b = bank
	ld a, [hli]
	ld b, a
	; de = address
	ld a, [hli]
	ld e, a
	ld d, [hl]
	pop hl
	ret

INCLUDE "data/pokemon/dex_entry_pointers.asm"
INCLUDE "engine/pokedex/pokedex_evolution_page.asm"
INCLUDE "engine/pokedex/pokedex_stats_page.asm"
INCLUDE "engine/pokedex/pokedex_pics_page.asm"
INCLUDE "engine/pokedex/pokedex_moves_page.asm"
INCLUDE "engine/pokedex/pokedex_area_page.asm"

Pokedex_Clearbox:
	lb bc, 7, SCREEN_WIDTH - 1
	hlcoord 1, 9
	jmp ClearBox

DexEntry_adjusthlcoord:
	; given: current printed lines in c
	push af
	push de
	ld a, 20
	; the num of moves already printed should still be in bc
	call SimpleMultiply ; uses c as the other number
	; result in a
	ld d, 0
	ld e, a
	add hl, de ; allows us to print on the proper row lol
	pop de
	pop af
	ret

DexEntry_IncPageNum:
	ld a, [wPokedexEntryPageNum]
	inc a
	ld [wPokedexEntryPageNum], a
	ret

Pokedex_PrintPageNum:
	push hl
; print A > indicator
	hlcoord 19, 4
	ld [hl], DEXENTRY_TILE_PAGE_A
	dec hl
	ld [hl], DEXENTRY_TILE_PAGE_A_L
; ; vertical line, right side	
; 	hlcoord 19, 6
; 	ld [hl], $6e	
; print page num
	ld a, [wPokedexEntryPageNum]
	; a = page num, starting with 0 as page 1
	hlcoord 18, 7
	ld [hl], DEXENTRY_TILE_PAGE_P
	inc hl
	cp 10 ; if we are past nine pages
	jr c, .checkdone
	ld a, 9
.checkdone
	add DEXENTRY_TILE_PAGE_1 ; this is how we get the page num tile
	ld [hl], a ; #
	pop hl
	ld a, [wPokedexEntryPageNum]
	ret

DexEntry_NextCategory:
	ld [wPokedexEntryType], a
	xor a
	ld [wPokedexEntryPageNum], a
	ld [wPokedexStatus], a
	ret

Print_Category_text:
	; given: hl is bottom str ptr, de is top string ptr
	; they all go at 9,6 and 9,7, all strings are 12 chars
	push bc
	push hl ; bottom str ptr
    hlcoord 9, 6
    ld a, ' '
    ld bc, 11
    call ByteFill
    hlcoord 9, 7
    ld a, ' '
    ld bc, 9
    call ByteFill  

	hlcoord 9, 6
	; de is already loaded
	call PlaceString
	hlcoord 9, 7
	pop de ; bottom string ptr
	call PlaceString
	pop bc
	ret

UncaughtMon_Info_Erase_PageNum:
; overwrite the A button with plain line
; erase page num
	hlcoord 18, 4
	ld bc, 2
	ld a, DEXENTRY_TILE_LINE ; category box border
	call ByteFill
	hlcoord 18, 7
	ld bc, 2
	ld a, ' ' ; category box border
	jmp ByteFill	
