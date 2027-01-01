; base data struct members (see data/pokemon/base_stats/*.asm)
rsreset
DEF BASE_DEX_NO      rb
DEF BASE_STATS       rb NUM_STATS
rsset BASE_STATS
DEF BASE_HP          rb
DEF BASE_ATK         rb
DEF BASE_DEF         rb
DEF BASE_SPD         rb
DEF BASE_SAT         rb
DEF BASE_SDF         rb
DEF BASE_EVS         rw
rsset BASE_EVS
DEF BASE_HP_ATK_DEF_SPD_EVS  rb
DEF BASE_SAT_SDF_EVS         rb
DEF BASE_TYPES       rw
rsset BASE_TYPES
DEF BASE_TYPE_1      rb
DEF BASE_TYPE_2      rb
DEF BASE_CATCH_RATE  rb
DEF BASE_EXP         rb
DEF BASE_ITEMS       rw
rsset BASE_ITEMS
DEF BASE_ITEM_1      rb
DEF BASE_ITEM_2      rb
DEF BASE_GENDER      rb
DEF BASE_EGG_STEPS   rb
DEF BASE_PIC_SIZE    rb
DEF BASE_FRONTPIC    rw
DEF BASE_BACKPIC     rw
DEF BASE_GROWTH_RATE rb
DEF BASE_EGG_GROUPS  rb
DEF BASE_TMHM        rb (NUM_TM_HM_TUTOR + 7) / 8
DEF BASE_DATA_SIZE EQU _RS

; gender ratio constants
DEF GENDER_F0      EQU   0 percent
DEF GENDER_F12_5   EQU  12 percent + 1
DEF GENDER_F25     EQU  25 percent
DEF GENDER_F50     EQU  50 percent
DEF GENDER_F75     EQU  75 percent
DEF GENDER_F100    EQU 100 percent - 1
DEF GENDER_UNKNOWN EQU -1

; wBaseGrowthRate values
; GrowthRates indexes (see data/growth_rates.asm)
	const_def
	const GROWTH_MEDIUM_FAST
	const GROWTH_SLIGHTLY_FAST
	const GROWTH_SLIGHTLY_SLOW
	const GROWTH_MEDIUM_SLOW
	const GROWTH_FAST
	const GROWTH_SLOW
DEF NUM_GROWTH_RATES EQU const_value

; wBaseEggGroups values
	const_def 1
	const EGG_MONSTER       ; 1
	const EGG_WATER_1       ; 2 (Amphibian)
	const EGG_BUG           ; 3
	const EGG_FLYING        ; 4
	const EGG_GROUND        ; 5 (Field)
	const EGG_FAIRY         ; 6
	const EGG_PLANT         ; 7 (Grass)
	const EGG_HUMANSHAPE    ; 8 (Human-Like)
	const EGG_WATER_3       ; 9 (Invertebrate)
	const EGG_MINERAL       ; a
	const EGG_INDETERMINATE ; b (Amorphous)
	const EGG_WATER_2       ; c (Fish)
	const EGG_DITTO         ; d
	const EGG_DRAGON        ; e
	const EGG_NONE          ; f (Undiscovered)

; party_struct members (see macros/ram.asm)
rsreset
DEF MON_SPECIES            rb
DEF MON_ITEM               rb
DEF MON_MOVES              rb NUM_MOVES
DEF MON_ID                 rw
DEF MON_EXP                rb 3
DEF MON_EVS                rb NUM_STATS
rsset MON_EVS
DEF MON_HP_EV              rb
DEF MON_ATK_EV             rb
DEF MON_DEF_EV             rb
DEF MON_SPD_EV             rb
DEF MON_SAT_EV             rb
DEF MON_SDF_EV             rb
DEF MON_CAUGHTBALL         rb
DEF MON_CAUGHTLEVEL        rb
DEF MON_DVS                rb NUM_STATS / 2
rsset MON_DVS
DEF MON_HP_ATK_DV          rb
DEF MON_DEF_SPE_DV         rb
DEF MON_SAT_SDF_DV         rb

DEF MON_PERSONALITY        rw
; low byte: bit 7 = shiny, bits 6-5 = hyper trained HP/Atk, bits 4-0 = nature
; high byte: bit 7 = gender, bits 6-5 = hyper trained Def/Spe, bits 4-0 = unown form
DEF MON_SHINY              EQU MON_PERSONALITY
DEF MON_NATURE             EQU MON_PERSONALITY
DEF MON_GENDER             EQU MON_PERSONALITY + 1
DEF MON_FORM               EQU MON_PERSONALITY + 1

assert MON_DVS == MON_CAUGHTLEVEL + 1

DEF MON_PP                 rb NUM_MOVES
assert MON_PP == MON_PERSONALITY + 2
DEF MON_HAPPINESS          rb
DEF MON_POKERUS            rb
; CaughtTime is a whole byte, but only its top four bits carry anything: 7-6
; are the time of day and 5-4 the verb, so the low four are what the level that
; used to share six bits with them gave up. That level has its own byte now, up
; by the DVs with the ball. MON_LEVEL has to keep its offset, and CaughtLocation
; is the same byte as CaughtGender, so the last rsset steps back to GENDER rather
; than on.
DEF MON_CAUGHTDATA         rb
DEF MON_CAUGHTTIME EQU MON_CAUGHTDATA
DEF MON_CAUGHTGENDER       rb
rsset MON_CAUGHTGENDER
DEF MON_CAUGHTLOCATION     rb
DEF MON_LEVEL              rb
assert MON_CAUGHTTIME == MON_CAUGHTDATA
assert MON_CAUGHTLOCATION == MON_CAUGHTGENDER
DEF BOXMON_STRUCT_LENGTH EQU _RS
DEF MON_STATUS             rb
                           rb_skip
DEF MON_HP                 rw
DEF MON_MAXHP              rw
DEF MON_STATS              rw NUM_BATTLE_STATS
rsset MON_STATS
DEF MON_ATK                rw
DEF MON_DEF                rw
DEF MON_SPD                rw
DEF MON_SAT                rw
DEF MON_SDF                rw
DEF PARTYMON_STRUCT_LENGTH EQU _RS

; savemon_struct members (see macros/wram.asm)
rsreset
DEF SAVEMON_SPECIES            rb
DEF SAVEMON_ITEM               rb
DEF SAVEMON_MOVES              rb NUM_MOVES
DEF SAVEMON_ID                 rw
DEF SAVEMON_EXP                rb 3
DEF SAVEMON_STAT_EXP           rw NUM_EXP_STATS
rsset SAVEMON_STAT_EXP
DEF SAVEMON_HP_EXP             rw
DEF SAVEMON_ATK_EXP            rw
DEF SAVEMON_DEF_EXP            rw
; SAVEMON_SPD_EXP and SAVEMON_SPC_EXP were never written or read; stats are
; derived from DVs and natures, and the union with box_struct means this space
; already overlaps the box's EVs and padding. Reuse its first byte for the ball so the
; field needs no encoding in EncodeBufferMon/DecodeBufferMon.
; Offset must stay identical to MON_CAUGHTBALL.
DEF SAVEMON_CAUGHTBALL         rb
DEF SAVEMON_CAUGHTLEVEL        rb
DEF SAVEMON_DVS                rb NUM_STATS / 2
rsset SAVEMON_DVS
DEF SAVEMON_HP_ATK_DV          rb
DEF SAVEMON_DEF_SPE_DV         rb
DEF SAVEMON_SAT_SDF_DV         rb

DEF SAVEMON_PERSONALITY        rw
DEF SAVEMON_SHINY              EQU SAVEMON_PERSONALITY
DEF SAVEMON_NATURE             EQU SAVEMON_PERSONALITY
DEF SAVEMON_GENDER             EQU SAVEMON_PERSONALITY + 1
DEF SAVEMON_FORM               EQU SAVEMON_PERSONALITY + 1

assert SAVEMON_DVS == SAVEMON_CAUGHTLEVEL + 1
assert SAVEMON_PERSONALITY == MON_PERSONALITY
; savemon_struct is identical to party_struct before this point
DEF SAVEMON_PP_UPS             rb
assert SAVEMON_PP_UPS == SAVEMON_PERSONALITY + 2
; savemon_struct is shifted from party_struct beyond this point
DEF SAVEMON_HAPPINESS          rb
DEF SAVEMON_PKRUS              rb
; As MON_*: the level has its own byte, the offsets below must not move, and
; CaughtLocation aliases CaughtGender.
DEF SAVEMON_CAUGHTDATA         rb
DEF SAVEMON_CAUGHTTIME EQU SAVEMON_CAUGHTDATA
DEF SAVEMON_CAUGHTGENDER       rb
rsset SAVEMON_CAUGHTGENDER
DEF SAVEMON_CAUGHTLOCATION     rb
DEF SAVEMON_LEVEL              rb
assert SAVEMON_CAUGHTTIME == SAVEMON_CAUGHTDATA
assert SAVEMON_CAUGHTLOCATION == SAVEMON_CAUGHTGENDER
; savemon_struct is different from party_struct beyond this point
DEF SAVEMON_ALTSPECIES         rb
DEF SAVEMON_NICKNAME           rb MON_NAME_LENGTH - 1
DEF SAVEMON_OT                 rb PLAYER_NAME_LENGTH - 1
DEF SAVEMON_STRUCT_LENGTH EQU _RS

; Struct layout asserts
assert BOXMON_STRUCT_LENGTH == 33
assert PARTYMON_STRUCT_LENGTH == 49
assert SAVEMON_STRUCT_LENGTH == 48

; SAVEMON_ALTSPECIES bit masks. The species and moves themselves hold the low bytes of their indexes.
DEF SAVEMON_EGG_MASK          EQU %10000000
DEF SAVEMON_MOVE1_HIGH_F      EQU 3 ; moves 2-4 follow
DEF SAVEMON_SPECIES_HIGH_MASK EQU %00000111
assert SAVEMON_EGG_MASK == 1 << (SAVEMON_MOVE1_HIGH_F + NUM_MOVES)
assert MON_PP == MON_PERSONALITY + 2

DEF NICKNAMED_MON_STRUCT_LENGTH EQU PARTYMON_STRUCT_LENGTH + MON_NAME_LENGTH

; personality bit masks
; low byte (shiny/nature)
DEF SHINY_MASK  EQU %10000000
DEF NATURE_MASK EQU %00011111
DEF SHINY_F     EQU 7 ; bit index for SHINY_MASK
; high byte (gender/unown form)
DEF GENDER_MASK EQU %10000000
DEF FORM_MASK   EQU %00011111
DEF GENDER_F    EQU 7 ; bit index for GENDER_MASK

; Hyper Training flags live in spare bits, so no struct grows:
; nature byte bits 6-5 = HP, Atk; form byte bits 6-5 = Def, Spe;
; CaughtTime bits 1-0 = Sp.Atk, Sp.Def. GetHyperTrainingFlags packs them
; into one byte, bit 7 HP down to bit 2 Sp.Def (bit 8 - stat).
DEF HYPER_TRAIN_PERSONALITY_MASK EQU %01100000
DEF HYPER_TRAIN_CAUGHTTIME_MASK  EQU %00000011
DEF HYPER_TRAIN_ALL_MASK         EQU %11111100
assert HYPER_TRAIN_PERSONALITY_MASK & (SHINY_MASK | NATURE_MASK) == 0
assert HYPER_TRAIN_PERSONALITY_MASK & (GENDER_MASK | FORM_MASK) == 0

; flags for GeneratePersonality
DEF PERSONALITY_FORCE_SHINY  EQU 1
DEF PERSONALITY_NEVER_SHINY  EQU 2
DEF PERSONALITY_FORCE_NATURE EQU 4 ; d = nature to use

; caught data

; CaughtTime is a whole byte but only the top two bits carry anything; the
; level that used to share its low six bits now has MON_CAUGHTLEVEL of its
; own, so the CAUGHT_LEVEL_MASK that used to live here is gone.
DEF CAUGHT_TIME_MASK  EQU %11000000

; The low six bits of CaughtTime went spare when the caught level got a byte of
; its own. Bits 5-4 now say how the mon arrived, which is what lets CaughtLocation
; hold a real place for gifts and trades instead of a sentinel standing in for
; one. The values are pre-shifted into their bits so a writer can `or c` straight
; into the time byte without a shift.
DEF CAUGHT_VERB_MASK  EQU %00110000
DEF MON_CAUGHT        EQU %00000000 ; wild
DEF MON_GIFT          EQU %00010000 ; handed to you
DEF MON_TRADE         EQU %00100000 ; received from an NPC in a trade
DEF MON_HATCHED       EQU %00110000 ; hatched from an egg
; Set once the mon has been in the party at a landmark other than where it
; was caught. Writers clear it by masking with CAUGHT_TIME_MASK.
DEF CAUGHT_AWAY_F     EQU 3
assert HYPER_TRAIN_CAUGHTTIME_MASK & (CAUGHT_TIME_MASK | CAUGHT_VERB_MASK | 1 << CAUGHT_AWAY_F) == 0

; CaughtBall holds a caught ball number in bits 4-0, not an item id, so bits
; 7-5 are free (see engine/pokemon/caught_ball.asm).
DEF CAUGHT_BALL_MASK EQU %00011111

; A Mint Leaf's nature is 5 bits in the caught bytes' spare bits: 0 = none,
; else nature + 1. Bits 4-2 are CaughtBall bits 7-5, bit 1 is CaughtTime bit 2
; and bit 0 is CaughtLevel bit 7 (see GetMintNature and SetMintNature).
DEF MINT_CAUGHTBALL_MASK  EQU %11100000
DEF MINT_CAUGHTTIME_MASK  EQU %00000100
DEF MINT_CAUGHTLEVEL_MASK EQU %10000000
DEF CAUGHT_LEVEL_MASK     EQU %01111111
assert MINT_CAUGHTBALL_MASK & CAUGHT_BALL_MASK == 0
assert MINT_CAUGHTTIME_MASK & (CAUGHT_TIME_MASK | CAUGHT_VERB_MASK | 1 << CAUGHT_AWAY_F | HYPER_TRAIN_CAUGHTTIME_MASK) == 0
assert MAX_LEVEL <= CAUGHT_LEVEL_MASK

; MintNature special results (FALSE if cancelled)
	const_def 1
	const MINT_CHANGED  ; 1: the Mint's nature now sets its stats
	const MINT_RESTORED ; 2: its own nature sets its stats again
	const_def
	const CAUGHT_BALL_NONE    ; 00
	const CAUGHT_MASTER_BALL  ; 01
	const CAUGHT_ULTRA_BALL   ; 02
	const CAUGHT_LEVEL_BALL   ; 03
	const CAUGHT_GREAT_BALL   ; 04
	const CAUGHT_POKE_BALL    ; 05
	const CAUGHT_LURE_BALL    ; 06
	const CAUGHT_MOON_BALL    ; 07
	const CAUGHT_FRIEND_BALL  ; 08
	const CAUGHT_FAST_BALL    ; 09
	const CAUGHT_HEAVY_BALL   ; 0a
	const CAUGHT_LOVE_BALL    ; 0b
	const CAUGHT_NET_BALL     ; 0c
	const CAUGHT_DUSK_BALL    ; 0d
	const CAUGHT_PREMIER_BALL ; 0e
	const CAUGHT_PARK_BALL    ; 0f
	const CAUGHT_SAFARI_BALL  ; 10
DEF NUM_CAUGHT_BALLS EQU const_value
assert NUM_CAUGHT_BALLS <= CAUGHT_BALL_MASK + 1

DEF CAUGHT_BALL_DEFAULT EQU CAUGHT_POKE_BALL

DEF CAUGHT_GENDER_MASK   EQU %10000000
DEF CAUGHT_LOCATION_MASK EQU %01111111

DEF CAUGHT_BY_UNKNOWN EQU 0
DEF CAUGHT_BY_GIRL    EQU 1
DEF CAUGHT_BY_BOY     EQU 2

DEF CAUGHT_EGG_LEVEL EQU 1

DEF MON_CRY_LENGTH EQU 6

; maximum number of party pokemon
DEF PARTY_LENGTH EQU 6

; boxes
DEF MONS_PER_BOX EQU 20

; 48-byte savemon entries no longer fit 174 per $2000 SRAM bank
; (174 * 48 = $20A0). 170 is the largest count that fits (170 * 48 = $1FE0).
DEF MONDB_ENTRIES    EQU 170 ; in each PokeDB bank
DEF NUM_POKEDB_BANKS EQU 3
DEF MIN_MONDB_SLACK  EQU 10
DEF NUM_BOXES        EQU (MONDB_ENTRIES * NUM_POKEDB_BANKS - MIN_MONDB_SLACK) / MONS_PER_BOX ; 25
; A box slot stores its PokeDB bank - 1 in 2 bits (Banks and BanksHi in newbox).
assert NUM_POKEDB_BANKS <= 4
assert NUM_BOXES < 100 ; for the default box names

; hall of fame
; hof_mon: species, id, dvs, personality, level, nicknames
DEF HOF_MON_LENGTH EQU 2 + 2 + 3 + 2 + 1 + (MON_NAME_LENGTH - 1) ; $14
; hall_of_fame: win count, party, terminator
DEF HOF_LENGTH EQU 1 + HOF_MON_LENGTH * PARTY_LENGTH + 1 ; $7a
DEF NUM_HOF_TEAMS EQU 29 ; 30 no longer fits in SRAM bank 1 with DVs stored

; evolution types (used in data/pokemon/evos_attacks.asm)
	const_def 1
	const EVOLVE_LEVEL
	const EVOLVE_ITEM
	const EVOLVE_TRADE
	const EVOLVE_HAPPINESS
; the ones from here on have two bytes before the species, not one
	const EVOLVE_STAT
	const EVOLVE_HELD_LEVEL
	const EVOLVE_MOVE
	const EVOLVE_HELD_TIME

; EVOLVE_HAPPINESS and EVOLVE_HELD_TIME triggers
	const_def 1
	const TR_ANYTIME
	const TR_MORNDAY
	const TR_NITE

; EVOLVE_STAT triggers
	const_def 1
	const ATK_GT_DEF
	const ATK_LT_DEF
	const ATK_EQ_DEF

; wild data

DEF NUM_GRASSMON EQU 7 ; data/wild/*_grass.asm table size
DEF NUM_WATERMON EQU 3 ; data/wild/*_water.asm table size

DEF WILDMON_LENGTH EQU 5 ; db chance, dw species, db min level, max level
DEF GRASS_WILDDATA_LENGTH EQU 2 + 3 + NUM_GRASSMON * WILDMON_LENGTH * 3
DEF WATER_WILDDATA_LENGTH EQU 2 + 1 + NUM_WATERMON * WILDMON_LENGTH
DEF FISHGROUP_ITEM_CHANCE EQU 1 + 2 * 3 ; offset of the item chance byte
DEF FISHGROUP_DATA_LENGTH EQU FISHGROUP_ITEM_CHANCE + 1

DEF NUM_ROAMMON_MAPS EQU 16 ; RoamMaps table size (see data/wild/roammon_maps.asm)
DEF NUM_ROAMMONS EQU 3 ; G/S is three, and wram still has 3 roamers
; but  Crystal only has 2. please change this if you want to use the 3rd

; treemon sets
; TreeMons indexes (see data/wild/treemons.asm)
	const_def
	const TREEMON_SET_NONE
	const TREEMON_SET_CANYON
	const TREEMON_SET_TOWN
	const TREEMON_SET_ROUTE
	const TREEMON_SET_KANTO
	const TREEMON_SET_LAKE
	const TREEMON_SET_FOREST
	; const TREEMON_SET_ROCK
DEF NUM_TREEMON_SETS EQU const_value

; treemon scores
	const_def
	const TREEMON_SCORE_BAD  ; 0
	const TREEMON_SCORE_GOOD ; 1
	const TREEMON_SCORE_RARE ; 2

; rock smash groups, for Nayru's pokedex
; const TREEMON_SET_ROCK is originally within NUM_TREEMON_SETS
	const_def
	const TREEMON_SET_ROCK_JOHTO
	const TREEMON_SET_ROCK_DARK_CAVE
	const TREEMON_SET_ROCK_RUINS
	const TREEMON_SET_ROCK_BURNED_TOWER
	const TREEMON_SET_ROCK_CIANWOOD
	const TREEMON_SET_ROCK_TOHJO
	const TREEMON_SET_ROCK_KANTO_EARLY
	const TREEMON_SET_ROCK_VICTORY_ROAD
	const TREEMON_SET_ROCK_KANTO_SHORE
	const TREEMON_SET_ROCK_KANTO
	const TREEMON_SET_ROCK_VERMILION
	const TREEMON_SET_ROCK_CLIFF_CAVE
DEF NUM_ROCKSMASH_SETS EQU const_value

; ChangeHappiness arguments (see data/events/happiness_changes.asm)
	const_def 1
	const HAPPINESS_GAINLEVEL         ; 01
	const HAPPINESS_USEDITEM          ; 02
	const HAPPINESS_USEDXITEM         ; 03
	const HAPPINESS_GYMBATTLE         ; 04
	const HAPPINESS_LEARNMOVE         ; 05
	const HAPPINESS_FAINTED           ; 06
	const HAPPINESS_POISONFAINT       ; 07
	const HAPPINESS_BEATENBYSTRONGFOE ; 08
	const HAPPINESS_OLDERCUT1         ; 09
	const HAPPINESS_OLDERCUT2         ; 0a
	const HAPPINESS_OLDERCUT3         ; 0b
	const HAPPINESS_YOUNGCUT1         ; 0c
	const HAPPINESS_YOUNGCUT2         ; 0d
	const HAPPINESS_YOUNGCUT3         ; 0e
	const HAPPINESS_BITTERPOWDER      ; 0f
	const HAPPINESS_ENERGYROOT        ; 10
	const HAPPINESS_REVIVALHERB       ; 11
	const HAPPINESS_GROOMING          ; 12
	const HAPPINESS_GAINLEVELATHOME   ; 13
	const HAPPINESS_USEDEVBERRY       ; 14
	const HAPPINESS_PHOTOGRAPH        ; 15
DEF NUM_HAPPINESS_CHANGES EQU const_value - 1

; significant happiness values
DEF BASE_HAPPINESS        EQU 70
DEF FRIEND_BALL_HAPPINESS EQU 200
DEF HAPPINESS_TO_EVOLVE   EQU 220
DEF HAPPINESS_THRESHOLD_1 EQU 100
DEF HAPPINESS_THRESHOLD_2 EQU 200

; PP
DEF PP_UP_MASK EQU %11000000
DEF PP_UP_ONE  EQU %01000000
DEF PP_MASK    EQU %00111111

; significant EV values
DEF MAX_EV EQU 252
DEF MAX_TOTAL_EV EQU 510
