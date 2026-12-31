; 16-bit species and move indexes are represented in RAM by temporary 8-bit IDs.
; Each table maps the IDs in use to their indexes.
; _ENTRIES: IDs 1 to _ENTRIES are table entries; must be a multiple of 4
; _LOCKED_ENTRIES: IDs protected from garbage collection by LockPokemonID and LockMoveID
; _CACHE_SIZE: recently used IDs, for faster lookups; must be a power of 2
; _SAVED_RECENT_INDEXES: recently allocated IDs; must be a power of 2
; _MINIMUM_RESERVED_INDEX: IDs from here on stand for index $ff00 + ID and use no entry

DEF MON_TABLE_ENTRIES                EQU 100
DEF MON_TABLE_LOCKED_ENTRIES         EQU 16
DEF MON_TABLE_CACHE_SIZE             EQU 16
DEF MON_TABLE_SAVED_RECENT_INDEXES   EQU 8
DEF MON_TABLE_MINIMUM_RESERVED_INDEX EQU EGG

DEF MOVE_TABLE_ENTRIES                EQU 228
DEF MOVE_TABLE_LOCKED_ENTRIES         EQU 16
DEF MOVE_TABLE_CACHE_SIZE             EQU 16
DEF MOVE_TABLE_SAVED_RECENT_INDEXES   EQU 16
DEF MOVE_TABLE_MINIMUM_RESERVED_INDEX EQU CANNOT_MOVE

; Whether RAM holds table IDs yet. While FALSE, an ID is the species' or move's own number.
DEF SPECIES_USE_ID_TABLES EQU TRUE
DEF MOVES_USE_ID_TABLES   EQU TRUE

; save file corruption check values
; Change these whenever older saves can no longer be loaded (99 and 127 before 16-bit indexes,
; 101 and 126 before the 13 removed species came back and 46 species changed number,
; 105 and 126 before the 7 baby species were added, 109 and 126 before the 4 evolutions
; Ambipom, Lickilicky, Leafeon and Glaceon were, 113 and 126 before the 19 species from
; Sableye to Golurk were, 117 and 126 before the PC had 25 boxes,
; 121 and 126 before the Ball pocket had 16 slots).
; They depend on the switches, as a save with IDs means nothing to a game without them.
DEF SAVE_CHECK_VALUE_1 EQU 124 + MOVES_USE_ID_TABLES + (1 - SPECIES_USE_ID_TABLES) * 2
DEF SAVE_CHECK_VALUE_2 EQU 126

; highest ID a Pokemon can have in RAM
if SPECIES_USE_ID_TABLES
DEF MAX_SPECIES_ID EQU MON_TABLE_ENTRIES
else
DEF MAX_SPECIES_ID EQU NUM_POKEMON
	assert NUM_POKEMON < EGG, "more species need SPECIES_USE_ID_TABLES"
endc

; limits of the save format
DEF MAX_POKEMON EQU 512 ; Pokedex flags
DEF MAX_ATTACKS EQU 511 ; Movedex flags, and 9 bits per move in boxes
	assert NUM_POKEMON <= MAX_POKEMON
	assert NUM_ATTACKS <= MAX_ATTACKS

; positions for LockPokemonID
	const_def
	const LOCKED_MON_ID_MAP_1
	const LOCKED_MON_ID_MAP_2
	const LOCKED_MON_ID_MAP_3
	const LOCKED_MON_ID_MAP_4
	const LOCKED_MON_ID_MAP_5
	const LOCKED_MON_ID_MAP_6
	const LOCKED_MON_ID_MAP_7
	const LOCKED_MON_ID_MAP_8
DEF NUM_MAP_LOCKED_MON_IDS EQU const_value - LOCKED_MON_ID_MAP_1
	const LOCKED_MON_ID_DEX_SELECTED
	const LOCKED_MON_ID_TRADE_SEND
	const LOCKED_MON_ID_TRADE_RECEIVE
	const LOCKED_MON_ID_CURRENT_MENU
	assert const_value <= MON_TABLE_LOCKED_ENTRIES, "too many locked species IDs"

; positions for LockMoveID
	const_def
	const LOCKED_MOVE_ID_SKETCH
	assert const_value <= MOVE_TABLE_LOCKED_ENTRIES, "too many locked move IDs"
