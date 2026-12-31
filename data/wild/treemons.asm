TreeMons::
; entries correspond to TREEMON_SET_* constants
	table_width 2
	dw TreeMonSet_None
	dw TreeMonSet_Canyon
	dw TreeMonSet_Town
	dw TreeMonSet_Route
	dw TreeMonSet_Kanto
	dw TreeMonSet_Lake
	dw TreeMonSet_Forest
;	dw TreeMonSet_Rock
	assert_table_length NUM_TREEMON_SETS
;	dw TreeMonSet_None ; unused

RockSmashMons::
	; broke off from the above table, for nayru's pokedex
	; delineation was needed because there is no 'rare' table for rocksmash
	table_width 2
	dw TreeMonSet_RockJohto
	dw TreeMonSet_RockDarkCave
	dw TreeMonSet_RockRuins
	dw TreeMonSet_RockBurnedTower
	dw TreeMonSet_RockCianwood
	dw TreeMonSet_RockTohjo
	dw TreeMonSet_RockKantoEarly
	dw TreeMonSet_RockVictoryRoad
	dw TreeMonSet_RockKantoShore
	dw TreeMonSet_RockKanto
	dw TreeMonSet_RockVermilion
	dw TreeMonSet_RockCliffCave
	assert_table_length NUM_ROCKSMASH_SETS

TreeMonSet_None:
; The tables must be terminated. If not, the TreeMonSet_Canyon set is read.
; Two terminators, because every TreeMons set is a common table followed by a
; rare table, and the reader steps over the common terminator before the rare
; one.
	db -1 ; end of common
	db -1 ; end of rare

TreeMonSet_Canyon:
; common
	dbwb 50, PIDGEY,     10
	dbwb 15, PIDGEY,     10
	dbwb 15, SPEAROW,    10
	dbwb 10, AIPOM,      10
	dbwb  5, MANKEY,     10
	dbwb  5, MANKEY,     10
	db -1
; rare
	dbwb 50, PIDGEY,     10
	dbwb 15, HERACROSS,  10
	dbwb 15, HERACROSS,  10
	dbwb 10, AIPOM,      10
	dbwb  5, MANKEY,     10
	dbwb  5, MANKEY,     10
	db -1

TreeMonSet_Town:
; common
	dbwb 50, PIDGEY,     10
	dbwb 15, EKANS,      10
	dbwb 15, SPEAROW,    10
	dbwb 10, AIPOM,      10
	dbwb  5, MANKEY,     10
	dbwb  5, MANKEY,     10
	db -1
; rare
	dbwb 50, PIDGEY,     10
	dbwb 15, HERACROSS,  10
	dbwb 15, HERACROSS,  10
	dbwb 10, AIPOM,      10
	dbwb  5, MANKEY,     10
	dbwb  5, MANKEY,     10
	db -1

TreeMonSet_Route:
; common
	dbwb 50, HOOTHOOT,   10
	dbwb 15, SPINARAK,   10
	dbwb 15, LEDYBA,     10
	dbwb 10, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	db -1
; rare
	dbwb 50, HOOTHOOT,   10
	dbwb 15, PINECO,     10
	dbwb 15, PINECO,     10
	dbwb 10, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	db -1

TreeMonSet_Kanto:
; common
	dbwb 50, HOOTHOOT,   10
	dbwb 15, EKANS,      10
	dbwb 15, HOOTHOOT,   10
	dbwb 10, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	db -1
; rare
	dbwb 50, HOOTHOOT,   10
	dbwb 15, PINECO,     10
	dbwb 15, PINECO,     10
	dbwb 10, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	db -1

TreeMonSet_Lake:
; common
	dbwb 50, HOOTHOOT,   10
	dbwb 15, VENONAT,    10
	dbwb 15, HOOTHOOT,   10
	dbwb 10, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	db -1
; rare
	dbwb 50, HOOTHOOT,   10
	dbwb 15, PINECO,     10
	dbwb 15, PINECO,     10
	dbwb 10, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	dbwb  5, EXEGGCUTE,  10
	db -1

TreeMonSet_Forest:
; common
	dbwb 50, HOOTHOOT,   10
	dbwb 15, PINECO,     10
	dbwb 15, PINECO,     10
	dbwb 10, NOCTOWL,    10
	dbwb  5, BUTTERFREE, 10
	dbwb  5, BEEDRILL,   10
	db -1
; rare
	dbwb 50, HOOTHOOT,   10
	dbwb 15, CATERPIE,   10
	dbwb 15, WEEDLE,     10
	dbwb 10, HOOTHOOT,   10
	dbwb  5, METAPOD,    10
	dbwb  5, KAKUNA,     10
	db -1

; Rock smash sets dont have common/rare tables
; can have as many entries as you want as long as the % adds up to 100
; feel free to add new rock smash sets

TreeMonSet_RockJohto:
	dbwb 85, GEODUDE,    30
	dbwb 15, GRAVELER,   35
	db -1

TreeMonSet_RockDarkCave:
	dbwb 90, GEODUDE,    15
	dbwb 10, DUNSPARCE,  15
	db -1

TreeMonSet_RockRuins:
	dbwb 90, GEODUDE,    15
	dbwb 10, SHUCKLE,    15
	db -1

TreeMonSet_RockBurnedTower:
	dbwb 80, GEODUDE,    15
	dbwb 20, SLUGMA,     15
	db -1

TreeMonSet_RockCianwood:
	dbwb 60, KRABBY,     20
	dbwb 30, CORSOLA,    20
	dbwb 10, SHUCKLE,    20
	db -1

TreeMonSet_RockTohjo:
	dbwb 60, KINGLER,    35
	dbwb 30, GRAVELER,   35
	dbwb 10, SHUCKLE,    35
	db -1

TreeMonSet_RockKantoEarly:
	dbwb 60, KINGLER,    35
	dbwb 40, GRAVELER,   35
	db -1

TreeMonSet_RockVictoryRoad:
	dbwb 90, GRAVELER,   37
	dbwb 10, GRAVELER,   40
	db -1

TreeMonSet_RockKantoShore:
	dbwb 90, KINGLER,    50
	dbwb 10, CORSOLA,    50
	db -1

TreeMonSet_RockKanto:
	dbwb 90, GRAVELER,   55
	dbwb 10, GOLEM,      55
	db -1

TreeMonSet_RockVermilion:
	dbwb 60, KINGLER,    55
	dbwb 40, GRAVELER,   55
	db -1

TreeMonSet_RockCliffCave:
	dbwb 80, KRABBY,     27
	dbwb 20, KINGLER,    30
	db -1
