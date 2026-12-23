MACRO time_fishmon
; chance, TimeFishGroups entry to use
	dbwb \1, 0, \2
ENDM

MACRO time_fishgroup
; day species, level, nite species, level
	dwb \1, \2
	dwb \3, \4
ENDM

MACRO fishgroup
; bite chance, item chance, old rod, good rod, super rod
; The item chance follows the bite chance: a roll that misses the bite
; but lands within the next "item chance" hooks the rod's item instead.
	db \1
	dw \3, \4, \5
	assert (\1) + (\2) <= $ff, "fishgroup chances add up to more than 100%"
	db (\1) + (\2)
ENDM

FishGroups:
; entries correspond to FISHGROUP_* constants
	table_width FISHGROUP_DATA_LENGTH
	fishgroup 50 percent + 1, 10 percent, .Shore_Old,            .Shore_Good,            .Shore_Super
	fishgroup 50 percent + 1, 10 percent, .Ocean_Old,            .Ocean_Good,            .Ocean_Super
	fishgroup 50 percent + 1, 10 percent, .Lake_Old,             .Lake_Good,             .Lake_Super
	fishgroup 50 percent + 1, 10 percent, .Pond_Old,             .Pond_Good,             .Pond_Super
	fishgroup 50 percent + 1, 10 percent, .Dratini_Old,          .Dratini_Good,          .Dratini_Super
	fishgroup 50 percent + 1, 10 percent, .Qwilfish_Swarm_Old,   .Qwilfish_Swarm_Good,   .Qwilfish_Swarm_Super
	fishgroup 50 percent + 1, 10 percent, .Remoraid_Swarm_Old,   .Remoraid_Swarm_Good,   .Remoraid_Swarm_Super
	fishgroup 50 percent + 1, 10 percent, .Gyarados_Old,         .Gyarados_Good,         .Gyarados_Super
	fishgroup 50 percent + 1, 10 percent, .Dratini_2_Old,        .Dratini_2_Good,        .Dratini_2_Super
	fishgroup 50 percent + 1, 10 percent, .WhirlIslands_Old,     .WhirlIslands_Good,     .WhirlIslands_Super
	fishgroup 50 percent + 1, 10 percent, .Qwilfish_Old,         .Qwilfish_Good,         .Qwilfish_Super
	fishgroup 50 percent + 1, 10 percent, .Remoraid_Old,         .Remoraid_Good,         .Remoraid_Super
	fishgroup 50 percent + 1, 10 percent, .Qwilfish_NoSwarm_Old, .Qwilfish_NoSwarm_Good, .Qwilfish_NoSwarm_Super
	assert_table_length NUM_FISHGROUPS

.Shore_Old:
	dbwb  70 percent + 1, MAGIKARP,   10
	dbwb  85 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     KRABBY,     10
.Shore_Good:
	dbwb  35 percent,     MAGIKARP,   20
	dbwb  70 percent,     KRABBY,     20
	dbwb  90 percent + 1, KRABBY,     20
	time_fishmon 100 percent,     0
.Shore_Super:
	dbwb  40 percent,     KRABBY,     40
	time_fishmon  70 percent,     1
	dbwb  90 percent + 1, KRABBY,     40
	dbwb 100 percent,     KINGLER,    40

.Ocean_Old:
	dbwb  70 percent + 1, MAGIKARP,   10
	dbwb  85 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     TENTACOOL,  10
.Ocean_Good:
	dbwb  35 percent,     MAGIKARP,   20
	dbwb  70 percent,     TENTACOOL,  20
	dbwb  90 percent + 1, CHINCHOU,   20
	time_fishmon 100 percent,     2
.Ocean_Super:
	dbwb  40 percent,     CHINCHOU,   40
	time_fishmon  70 percent,     3
	dbwb  90 percent + 1, TENTACRUEL, 40
	dbwb 100 percent,     LANTURN,    40

.Lake_Old:
	dbwb  70 percent + 1, MAGIKARP,   10
	dbwb  85 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     CHINCHOU,   10
.Lake_Good:
	dbwb  35 percent,     MAGIKARP,   20
	dbwb  70 percent,     CHINCHOU,   20
	dbwb  90 percent + 1, CHINCHOU,   20
	time_fishmon 100 percent,     4
.Lake_Super:
	dbwb  40 percent,     CHINCHOU,   40
	time_fishmon  70 percent,     5
	dbwb  90 percent + 1, MAGIKARP,   40
	dbwb 100 percent,     LANTURN,   40

.Pond_Old:
	dbwb  70 percent + 1, MAGIKARP,   10
	dbwb  85 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     POLIWAG,    10
.Pond_Good:
	dbwb  35 percent,     MAGIKARP,   20
	dbwb  70 percent,     POLIWAG,    20
	dbwb  90 percent + 1, POLIWAG,    20
	time_fishmon 100 percent,     6
.Pond_Super:
	dbwb  40 percent,     POLIWAG,    40
	time_fishmon  70 percent,     7
	dbwb  90 percent + 1, MAGIKARP,   40
	dbwb 100 percent,     POLIWAG,    40

.Dratini_Old:
	dbwb  70 percent + 1, MAGIKARP,   10
	dbwb  85 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     MAGIKARP,   10
.Dratini_Good:
	dbwb  35 percent,     MAGIKARP,   20
	dbwb  70 percent,     MAGIKARP,   20
	dbwb  90 percent + 1, MAGIKARP,   20
	time_fishmon 100 percent,     8
.Dratini_Super:
	dbwb  40 percent,     MAGIKARP,   40
	time_fishmon  70 percent,     9
	dbwb  90 percent + 1, MAGIKARP,   40
	dbwb 100 percent,     DRAGONAIR,  40

.Qwilfish_Swarm_Old:
	dbwb  70 percent + 1, MAGIKARP,   5
	dbwb  85 percent + 1, MAGIKARP,   5
	dbwb 100 percent,     QWILFISH,   5
.Qwilfish_Swarm_Good:
	dbwb  35 percent,     MAGIKARP,   20
	dbwb  70 percent,     QWILFISH,   20
	dbwb  90 percent + 1, QWILFISH,   20
	time_fishmon 100 percent,     10
.Qwilfish_Swarm_Super:
	dbwb  40 percent,     QWILFISH,   40
	time_fishmon  70 percent,     11
	dbwb  90 percent + 1, QWILFISH,   40
	dbwb 100 percent,     QWILFISH,   40

.Remoraid_Swarm_Old:
	dbwb  70 percent + 1, MAGIKARP,   10
	dbwb  85 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     REMORAID,   10
.Remoraid_Swarm_Good:
	dbwb  35 percent,     MAGIKARP,   20
	dbwb  70 percent,     REMORAID,   20
	dbwb  90 percent + 1, REMORAID,   20
	time_fishmon 100 percent,     12
.Remoraid_Swarm_Super:
	dbwb  40 percent,     REMORAID,   40
	time_fishmon  70 percent,     13
	dbwb  90 percent + 1, REMORAID,   40
	dbwb 100 percent,     REMORAID,   40

.Gyarados_Old:
	dbwb  70 percent + 1, MAGIKARP,   10
	dbwb  85 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     MAGIKARP,   10
.Gyarados_Good:
	dbwb  35 percent,     MAGIKARP,   20
	dbwb  70 percent,     MAGIKARP,   20
	dbwb  90 percent + 1, MAGIKARP,   20
	time_fishmon 100 percent,     14
.Gyarados_Super:
	dbwb  40 percent,     MAGIKARP,   40
	time_fishmon  70 percent,     15
	dbwb  90 percent + 1, MAGIKARP,   40
	dbwb 100 percent,     MAGIKARP,   40

.Dratini_2_Old:
	dbwb  70 percent + 1, MAGIKARP,   10
	dbwb  85 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     MAGIKARP,   10
.Dratini_2_Good:
	dbwb  35 percent,     MAGIKARP,   10
	dbwb  70 percent,     MAGIKARP,   10
	dbwb  90 percent + 1, MAGIKARP,   10
	time_fishmon 100 percent,     16
.Dratini_2_Super:
	dbwb  40 percent,     MAGIKARP,   10
	time_fishmon  70 percent,     17
	dbwb  90 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     DRAGONAIR,  10

.WhirlIslands_Old:
	dbwb  70 percent + 1, MAGIKARP,   10
	dbwb  85 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     KRABBY,     10
.WhirlIslands_Good:
	dbwb  35 percent,     MAGIKARP,   20
	dbwb  70 percent,     KRABBY,     20
	dbwb  90 percent + 1, KRABBY,     20
	time_fishmon 100 percent,     18
.WhirlIslands_Super:
	dbwb  40 percent,     KRABBY,     40
	time_fishmon  70 percent,     19
	dbwb  90 percent + 1, KINGLER,    40
	dbwb 100 percent,     SEADRA,     40

.Qwilfish_NoSwarm_Old:
.Qwilfish_Old:
	dbwb  70 percent + 1, MAGIKARP,   10
	dbwb  85 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     TENTACOOL,  10
.Qwilfish_NoSwarm_Good:
.Qwilfish_Good:
	dbwb  35 percent,     MAGIKARP,   20
	dbwb  70 percent,     TENTACOOL,  20
	dbwb  90 percent + 1, TENTACOOL,  20
	time_fishmon 100 percent,     20
.Qwilfish_NoSwarm_Super:
.Qwilfish_Super:
	dbwb  40 percent,     TENTACOOL,  40
	time_fishmon  70 percent,     21
	dbwb  90 percent + 1, MAGIKARP,   40
	dbwb 100 percent,     QWILFISH,   40

.Remoraid_Old:
	dbwb  70 percent + 1, MAGIKARP,   10
	dbwb  85 percent + 1, MAGIKARP,   10
	dbwb 100 percent,     POLIWAG,    10
.Remoraid_Good:
	dbwb  35 percent,     MAGIKARP,   20
	dbwb  70 percent,     POLIWAG,    20
	dbwb  90 percent + 1, POLIWAG,    20
	time_fishmon 100 percent,     6
.Remoraid_Super:
	dbwb  40 percent,     POLIWAG,    40
	time_fishmon  70 percent,     7
	dbwb  90 percent + 1, MAGIKARP,   40
	dbwb 100 percent,     REMORAID,   40

TimeFishGroups:
	;  day              nite
	time_fishgroup CORSOLA,    20,  STARYU,     20 ; 0
	time_fishgroup CORSOLA,    40,  STARYU,     40 ; 1
	time_fishgroup SHELLDER,   20,  SHELLDER,   20 ; 2
	time_fishgroup SHELLDER,   40,  SHELLDER,   40 ; 3
	time_fishgroup CHINCHOU,   20,  CHINCHOU,   20 ; 4
	time_fishgroup CHINCHOU,   40,  CHINCHOU,   40 ; 5
	time_fishgroup POLIWAG,    20,  POLIWAG,    20 ; 6
	time_fishgroup POLIWAG,    40,  POLIWAG,    40 ; 7
	time_fishgroup DRATINI,    20,  DRATINI,    20 ; 8
	time_fishgroup DRATINI,    40,  DRATINI,    40 ; 9
	time_fishgroup QWILFISH,   20,  QWILFISH,   20 ; 10
	time_fishgroup QWILFISH,   40,  QWILFISH,   40 ; 11
	time_fishgroup REMORAID,   20,  REMORAID,   20 ; 12
	time_fishgroup REMORAID,   40,  REMORAID,   40 ; 13
	time_fishgroup GYARADOS,   20,  GYARADOS,   20 ; 14
	time_fishgroup GYARADOS,   40,  GYARADOS,   40 ; 15
	time_fishgroup DRATINI,    10,  DRATINI,    10 ; 16
	time_fishgroup DRATINI,    10,  DRATINI,    10 ; 17
	time_fishgroup HORSEA,     20,  HORSEA,     20 ; 18
	time_fishgroup HORSEA,     40,  HORSEA,     40 ; 19
	time_fishgroup TENTACOOL,  20,  TENTACOOL,  20 ; 20
	time_fishgroup TENTACOOL,  40,  TENTACOOL,  40 ; 21

FishGroups_Names::
	table_width 2
	dw Group1_Name
	dw Group2_Name
	dw Group3_Name
	dw Group4_Name
	dw Group5_Name
	dw Group6_Name
	dw Group7_Name
	dw Group8_Name
	dw Group9_Name
	dw Group10_Name
	dw Group11_Name
	dw Group12_Name
	dw Group13_Name
	assert_table_length NUM_FISHGROUPS ; (13, NONE is not included in the count)

; max length : 11 characters
Group1_Name:
	db " Shore@"
Group2_Name:
	db " Ocean@"
Group3_Name:
	db " Lake@"
Group4_Name:
	db " Pond@"
Group5_Name:
	db " Dratini@"
Group6_Name:
	db " Swarm 1@"
Group7_Name:
	db " Swarm 2@"
Group8_Name:
	db " Gyarados@"
Group9_Name:
	db " Route 45@"
	; db " DRATINI 2@"
Group10_Name:
	db " Whirl@"
Group11_Name:
	db " Qwilfish@"
Group12_Name:
	db " Remoraid@"
Group13_Name:
	db " Route 12@"
	; db " QWILFISH 2@"

GetFishGroupName:
; given fishing group num in 'a'
; return str ptr in 'de'
	dec a
	add a ; doubles the index since ptrs are 2 bytes
	ld hl, FishGroups_Names
	ld d, 0
	ld e, a
	add hl, de
	ld e, [hl]
	inc hl
	ld d, [hl]
	ret

GetMapsFishGroup::
	dec d ; map num
	dec e ; map group
	push de
	ld d, 0
	; 'e' is the map group
	ld hl, MapGroupPointers
	add hl, de ; since ptrs are 2 bytes, double the index
	add hl, de
	ld a, BANK(MapGroupPointers)
	call GetFarWord
	pop de
	ld a, d ; map num becomes the index, do the same as map group
	ld bc, MAP_LENGTH
	; hl is pointing to map group ptr
	call AddNTimes ;  Add bc * a to hl.
	; fish group is the very last byte in the entry
	ld bc, MAP_LENGTH - 1
	add hl, bc
	ld a, BANK(MapGroupPointers)
	call GetFarByte
	; ld a, [hl] ; fishing group
	cp FISHGROUP_NONE
	jr z, .fishgroup_none
	jr GetFishGroupName
	; ptr to fishgroup name is in de
.fishgroup_none
	xor a
	ld d, a
	ld e, a
	ret

; GetNextMapName_FishGroup:
; given: Fish group
; given: page number + num already printed
; calculate the map number of next map entry with that fishing group
; get map name based on map index
; return: map name ptr in 'de'