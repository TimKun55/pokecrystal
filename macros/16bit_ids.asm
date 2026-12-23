; Convert between IDs in RAM and 16-bit indexes.
; get_*_index: in a = ID, out hl = index
; get_*_id: in hl = index, out a = ID
; All clobber af and hl.

MACRO get_species_index
	if SPECIES_USE_ID_TABLES
		call GetPokemonIndexFromID
	else
		ld l, a
		ld h, 0
	endc
ENDM

MACRO get_species_id
	if SPECIES_USE_ID_TABLES
		call GetPokemonIDFromIndex
	else
		ld a, l
	endc
ENDM

MACRO load_species_id
; out: a = ID of species \1
; clobbers af, and hl when the ID tables are in use
	if SPECIES_USE_ID_TABLES
		ld hl, \1
		call GetPokemonIDFromIndex
	else
		ld a, \1
	endc
ENDM

MACRO cp_species
; in: a = ID
; out: z if it is species \1; carry has no meaning
; Preserves a and every other register.
	if SPECIES_USE_ID_TABLES
		call CompareSpecies
		dw \1
	else
		cp \1
	endc
ENDM

MACRO get_move_index
	if MOVES_USE_ID_TABLES
		call GetMoveIndexFromID
	else
		ld l, a
		ld h, 0
	endc
ENDM

MACRO get_move_id
	if MOVES_USE_ID_TABLES
		call GetMoveIDFromIndex
	else
		ld a, l
	endc
ENDM

MACRO load_move_id
; out: a = ID of move \1
; clobbers af, and hl when the ID tables are in use
	if MOVES_USE_ID_TABLES
		ld hl, \1
		call GetMoveIDFromIndex
	else
		ld a, \1
	endc
ENDM

MACRO cp_move
; in: a = ID
; out: z if it is move \1; carry has no meaning
; Preserves a and every other register.
	if MOVES_USE_ID_TABLES
		rst CompareMoveRst
		dw \1
	else
		cp \1
	endc
ENDM
