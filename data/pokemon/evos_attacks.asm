; Evolutions share a bank with engine/pokemon/evolve.asm, and learnsets are split over
; two banks of their own. These macros end each kind of list and switch between the
; sections, so a species can keep both of its lists together here.
; Learnsets go to the section named by LEARNSETS, which changes partway down.
; Bit 15 of the pointer to a learnset is set if it is in the second bank.

MACRO end_evolutions
	assert !IN_LEARNSET, "end_learnset is missing before this species"
	DEF IN_LEARNSET = TRUE
	db 0
	dw Learnset\@ + LEARNSET_FLAG
	SECTION FRAGMENT "{LEARNSETS}", ROMX
Learnset\@:
ENDM

MACRO end_learnset
	assert IN_LEARNSET, "end_evolutions is missing from this species"
	DEF IN_LEARNSET = FALSE
	db 0
	SECTION FRAGMENT "Evolutions and Attacks", ROMX
ENDM

DEF IN_LEARNSET = FALSE
DEF LEARNSETS EQUS "Learnsets"
DEF LEARNSET_FLAG = 0


SECTION FRAGMENT "Evolutions and Attacks", ROMX

; Evos+attacks data structure:
; - Evolution methods:
;    * dbbw EVOLVE_LEVEL, level, species
;    * dbbw EVOLVE_ITEM, used item, species
;    * dbbw EVOLVE_TRADE, held item (or -1 for none), species
;    * dbbw EVOLVE_HAPPINESS, TR_* constant (ANYTIME, MORNDAY, NITE), species
;    * dbww EVOLVE_MOVE, known move, species
;    * dbbbw EVOLVE_STAT, level, ATK_*_DEF constant (LT, GT, EQ), species
;    * dbbbw EVOLVE_HELD_LEVEL, held item, level, species
;    * dbbbw EVOLVE_HELD_TIME, held item, TR_* constant (ANYTIME, MORNDAY, NITE), species
; - end_evolutions
; - Learnset (in increasing level order):
;    * dbw level, move
; - end_learnset

INCLUDE "data/pokemon/evolution_moves.asm"
INCLUDE "data/pokemon/evos_attacks_pointers.asm"
EvosAttacks::

BulbasaurEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, IVYSAUR
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 7, LEECH_SEED
	dbw 10, VINE_WHIP
	dbw 13, POISONPOWDER
	dbw 13, SLEEP_POWDER
	dbw 15, MUD_SLAP
	dbw 19, RAZOR_LEAF
	dbw 21, SWEET_SCENT
	dbw 25, TAKE_DOWN
	dbw 28, GROWTH
	dbw 31, ENERGY_BALL
	dbw 34, ANCIENTPOWER
	dbw 37, HEALINGLIGHT
	dbw 41, SOLARBEAM
	dbw 45, SLUDGE_BOMB
	dbw 48, GIGA_DRAIN
	end_learnset

IvysaurEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, VENUSAUR
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 7, LEECH_SEED
	dbw 10, VINE_WHIP
	dbw 13, POISONPOWDER
	dbw 13, SLEEP_POWDER
	dbw 15, MUD_SLAP
	dbw 21, RAZOR_LEAF
	dbw 24, SWEET_SCENT
	dbw 27, TAKE_DOWN
	dbw 30, GROWTH
	dbw 33, ENERGY_BALL
	dbw 37, ANCIENTPOWER
	dbw 41, HEALINGLIGHT
	dbw 45, SOLARBEAM
	dbw 49, SLUDGE_BOMB
	dbw 53, GIGA_DRAIN
	end_learnset

VenusaurEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 7, LEECH_SEED
	dbw 10, VINE_WHIP
	dbw 13, POISONPOWDER
	dbw 13, SLEEP_POWDER
	dbw 15, MUD_SLAP
	dbw 21, RAZOR_LEAF
	dbw 24, SWEET_SCENT
	dbw 27, TAKE_DOWN
	dbw 30, GROWTH
	dbw 31, PETAL_DANCE
	dbw 35, ENERGY_BALL
	dbw 40, ANCIENTPOWER
	dbw 44, HEALINGLIGHT
	dbw 47, EARTH_POWER
	dbw 50, SOLARBEAM
	dbw 54, SLUDGE_BOMB
	dbw 58, GIGA_DRAIN
	dbw 62, GUNK_SHOT
	end_learnset

CharmanderEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, CHARMELEON
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, GROWL
	dbw 7, EMBER
	dbw 10, SMOKESCREEN
	dbw 15, METAL_CLAW
	dbw 18, RAGE
	dbw 22, FIRE_SPIN
	dbw 25, SCARY_FACE
	dbw 28, FLAME_CHARGE
	dbw 34, SLASH
	dbw 37, FLAMETHROWER
	dbw 43, DRAGON_PULSE
	dbw 49, CRUNCH
	end_learnset

CharmeleonEvosAttacks:
	dbbw EVOLVE_LEVEL, 36, CHARIZARD
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, GROWL
	dbw 7, EMBER
	dbw 10, SMOKESCREEN
	dbw 15, METAL_CLAW
	dbw 19, RAGE
	dbw 24, FIRE_SPIN
	dbw 28, SCARY_FACE
	dbw 32, FLAME_CHARGE
	dbw 39, SLASH
	dbw 43, FLAMETHROWER
	dbw 50, DRAGON_PULSE
	dbw 54, CRUNCH
	end_learnset

CharizardEvosAttacks:
	end_evolutions
	dbw 1, AIR_SLASH
	dbw 1, DRAGONBREATH
	dbw 1, OUTRAGE
	dbw 1, SCRATCH
	dbw 1, GROWL
	dbw 7, EMBER
	dbw 10, SMOKESCREEN
	dbw 15, METAL_CLAW
	dbw 19, RAGE
	dbw 24, FIRE_SPIN
	dbw 28, SCARY_FACE
	dbw 32, FLAME_CHARGE
	dbw 35, WING_ATTACK
	dbw 41, SLASH
	dbw 47, FLAMETHROWER
	dbw 53, DRAGON_PULSE
	dbw 58, CRUNCH
	dbw 62, HEAT_WAVE
	end_learnset

SquirtleEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, WARTORTLE
	end_evolutions
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 7, WATER_GUN
	dbw 10, HARDEN
	dbw 13, AQUA_JET
	dbw 16, BITE
	dbw 19, RAPID_SPIN
	dbw 22, WATER_PULSE
	dbw 25, PROTECT
	dbw 28, AQUA_TAIL
	dbw 31, SLAM
	dbw 34, BUBBLEBEAM
	dbw 37, IRON_DEFENSE
	dbw 40, SCALD
	dbw 43, RAIN_DANCE
	dbw 49, HYDRO_PUMP
	end_learnset

WartortleEvosAttacks:
	dbbw EVOLVE_LEVEL, 36, BLASTOISE
	end_evolutions
	dbw 1, TACKLE
	dbw 4, TAIL_WHIP
	dbw 7, WATER_GUN
	dbw 10, HARDEN
	dbw 13, AQUA_JET
	dbw 16, BITE
	dbw 20, RAPID_SPIN
	dbw 24, WATER_PULSE
	dbw 28, PROTECT
	dbw 32, AQUA_TAIL
	dbw 37, SLAM
	dbw 40, BUBBLEBEAM
	dbw 44, IRON_DEFENSE
	dbw 46, SCALD
	dbw 50, RAIN_DANCE
	dbw 54, HYDRO_PUMP
	end_learnset

BlastoiseEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 4, TAIL_WHIP
	dbw 7, WATER_GUN
	dbw 10, HARDEN
	dbw 13, AQUA_JET
	dbw 16, BITE
	dbw 20, RAPID_SPIN
	dbw 24, WATER_PULSE
	dbw 28, PROTECT
	dbw 32, AQUA_TAIL
	dbw 35, FLASH_CANNON
	dbw 41, SLAM
	dbw 44, BUBBLEBEAM
	dbw 47, IRON_DEFENSE
	dbw 51, SCALD
	dbw 55, RAIN_DANCE
	dbw 59, HYDRO_PUMP
	dbw 62, IRON_BASH
	end_learnset

CaterpieEvosAttacks:
	dbbw EVOLVE_LEVEL, 7, METAPOD
	end_evolutions
	dbw 1, TACKLE
	dbw 1, STRING_SHOT
	dbw 9, BUG_BITE
	end_learnset

MetapodEvosAttacks:
	dbbw EVOLVE_LEVEL, 10, BUTTERFREE
	end_evolutions
	dbw 1, HARDEN
	dbw 1, TACKLE
	dbw 1, STRING_SHOT
	dbw 11, BUG_BITE
	end_learnset

ButterfreeEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, STRING_SHOT	
	dbw 1, GUST
	dbw 11, CONFUSION
	dbw 13, POISONPOWDER
	dbw 14, STUN_SPORE
	dbw 15, SLEEP_POWDER
	dbw 18, SUPERSONIC
	dbw 21, PSYBEAM
	dbw 24, SIGNAL_BEAM
	dbw 27, SAFEGUARD
	dbw 30, HYPNOSIS
	dbw 33, SILVER_WIND
	dbw 36, AIR_SLASH
	dbw 39, HEALINGLIGHT
	dbw 42, BUG_BUZZ
	dbw 45, PSYCHIC_M
	dbw 48, HURRICANE
	dbw 51, QUIVER_DANCE
	end_learnset

WeedleEvosAttacks:
	dbbw EVOLVE_LEVEL, 7, KAKUNA
	end_evolutions
	dbw 1, POISON_STING
	dbw 1, STRING_SHOT
	dbw 9, BUG_BITE
	end_learnset

KakunaEvosAttacks:
	dbbw EVOLVE_LEVEL, 10, BEEDRILL
	end_evolutions
	dbw 1, HARDEN
	dbw 1, POISON_STING
	dbw 1, STRING_SHOT
	dbw 11, BUG_BITE
	end_learnset

BeedrillEvosAttacks:
	end_evolutions
	dbw 1, POISON_STING
	dbw 1, STRING_SHOT
	dbw 1, FURY_STRIKES
	dbw 11, FURY_CUTTER
	dbw 14, FOCUS_ENERGY
	dbw 17, RAGE
	dbw 20, PURSUIT
	dbw 23, PIN_MISSILE
	dbw 26, SLUDGE
	dbw 28, CROSS_POISON
	dbw 29, AGILITY
	dbw 32, FEINT_ATTACK
	dbw 33, TOXIC_SPIKES
	dbw 35, X_SCISSOR
	dbw 37, BUG_BUZZ
	dbw 40, AIR_SLASH
	dbw 43, SWORDS_DANCE
	dbw 46, POISON_JAB
	dbw 49, OUTRAGE
	end_learnset

PidgeyEvosAttacks:
	dbbw EVOLVE_LEVEL, 18, PIDGEOTTO
	end_evolutions
	dbw 1, TACKLE
	dbw 4, SAND_ATTACK
	dbw 8, GUST
	dbw 12, QUICK_ATTACK
	dbw 16, TWISTER
	dbw 20, AERIAL_ACE
	dbw 24, SWIFT
	dbw 28, AGILITY
	dbw 30, ROOST
	dbw 32, WING_ATTACK
	dbw 36, STEEL_WING
	dbw 40, MIRROR_MOVE
	dbw 44, AIR_SLASH
	dbw 48, HURRICANE
	end_learnset

PidgeottoEvosAttacks:
	dbbw EVOLVE_LEVEL, 36, PIDGEOT
	end_evolutions
	dbw 1, TACKLE
	dbw 4, SAND_ATTACK
	dbw 8, GUST
	dbw 12, QUICK_ATTACK
	dbw 16, TWISTER
	dbw 23, AERIAL_ACE
	dbw 27, SWIFT
	dbw 31, AGILITY
	dbw 34, ROOST
	dbw 37, WING_ATTACK
	dbw 42, STEEL_WING
	dbw 45, MIRROR_MOVE
	dbw 50, AIR_SLASH
	dbw 55, HURRICANE
	end_learnset

PidgeotEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 4, SAND_ATTACK
	dbw 8, GUST
	dbw 12, QUICK_ATTACK
	dbw 16, TWISTER
	dbw 23, AERIAL_ACE
	dbw 27, SWIFT
	dbw 31, AGILITY
	dbw 36, ROOST
	dbw 40, WING_ATTACK
	dbw 44, STEEL_WING
	dbw 49, MIRROR_MOVE
	dbw 54, AIR_SLASH
	dbw 58, HEAT_WAVE
	dbw 62, HURRICANE
	dbw 66, BRAVE_BIRD
	end_learnset

RattataEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, RATICATE
	end_evolutions
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 4, QUICK_ATTACK
	dbw 7, FOCUS_ENERGY
	dbw 10, BITE
	dbw 13, PURSUIT
	dbw 16, HYPER_FANG
	dbw 19, THIEF
	dbw 21, CRUNCH
	dbw 25, FEINT_ATTACK
	dbw 28, SUPER_FANG
	dbw 31, TAKE_DOWN
	dbw 34, COUNTER
	end_learnset

RaticateEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 4, QUICK_ATTACK
	dbw 7, FOCUS_ENERGY
	dbw 10, BITE
	dbw 13, PURSUIT
	dbw 16, HYPER_FANG
	dbw 19, SCARY_FACE
	dbw 19, THIEF
	dbw 24, CRUNCH
	dbw 29, FEINT_ATTACK
	dbw 34, SUPER_FANG
	dbw 39, TAKE_DOWN
	dbw 44, COUNTER
	end_learnset

SpearowEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, FEAROW
	end_evolutions
	dbw 1, PECK
	dbw 1, GROWL
	dbw 4, LEER
	dbw 8, PURSUIT
	dbw 11, FURY_STRIKES
	dbw 15, AERIAL_ACE
	dbw 18, MIRROR_MOVE
	dbw 22, TAKE_DOWN
	dbw 25, AGILITY
	dbw 29, WING_ATTACK
	dbw 31, FOCUS_ENERGY
	dbw 37, DRILL_PECK
	end_learnset

FearowEvosAttacks:
	end_evolutions
	dbw 1, PECK
	dbw 1, GROWL
	dbw 4, LEER
	dbw 8, PURSUIT
	dbw 11, FURY_STRIKES
	dbw 15, AERIAL_ACE
	dbw 18, MIRROR_MOVE
	dbw 24, TAKE_DOWN
	dbw 28, AGILITY
	dbw 32, WING_ATTACK
	dbw 36, FOCUS_ENERGY
	dbw 41, DRILL_PECK
	dbw 46, HURRICANE
	end_learnset

EkansEvosAttacks:
	dbbw EVOLVE_LEVEL, 22, ARBOK
	end_evolutions
	dbw 1, WRAP
	dbw 1, LEER
	dbw 4, POISON_STING
	dbw 8, BITE
	dbw 11, SCREECH
	dbw 14, PURSUIT
	dbw 17, ACID
	dbw 20, GLARE
	dbw 22, CROSS_POISON
	dbw 24, SLUDGE
	dbw 28, THIEF
	dbw 32, SLAM
	dbw 36, SLUDGE_BOMB
	dbw 40, HAZE
	dbw 44, GUNK_SHOT
	end_learnset

ArbokEvosAttacks:
	end_evolutions
	dbw 1, WRAP
	dbw 1, LEER
	dbw 4, POISON_STING
	dbw 8, BITE
	dbw 11, SCREECH
	dbw 14, PURSUIT
	dbw 17, ACID
	dbw 20, GLARE
	dbw 21, CRUNCH
	dbw 23, CROSS_POISON
	dbw 26, SLUDGE
	dbw 31, THIEF
	dbw 35, SLAM
	dbw 40, SLUDGE_BOMB
	dbw 44, HAZE
	dbw 48, GUNK_SHOT
	end_learnset

PikachuEvosAttacks:
	dbbw EVOLVE_ITEM, THUNDERSTONE, RAICHU
	dbbw EVOLVE_ITEM, SUN_STONE, RAICHU_ALOLAN
	end_evolutions
	dbw 1, THUNDERSHOCK
	dbw 1, TAIL_WHIP
	dbw 5, CHARM
	dbw 7, THUNDER_WAVE
	dbw 10, QUICK_ATTACK
	dbw 14, DOUBLE_KICK
	dbw 18, DOUBLE_TEAM
	dbw 21, SLAM
	dbw 24, SPARK
	dbw 28, IRON_TAIL
	dbw 32, EXTREMESPEED
	dbw 36, THUNDERBOLT
	dbw 40, AGILITY
	dbw 44, LIGHT_SCREEN
	dbw 48, THUNDER
	dbw 52, WILD_CHARGE
	end_learnset

RaichuEvosAttacks:
	end_evolutions
	dbw 1, THUNDERSHOCK
	dbw 1, TAIL_WHIP
	dbw 1, QUICK_ATTACK
	dbw 1, THUNDERBOLT
	dbw 50, WILD_CHARGE
	end_learnset

SandshrewEvosAttacks:
	dbbw EVOLVE_LEVEL, 22, SANDSLASH
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, DEFENSE_CURL
	dbw 4, POISON_STING
	dbw 7, SAND_ATTACK
	dbw 10, RAPID_SPIN
	dbw 13, SAND_TOMB
	dbw 15, PIN_MISSILE
	dbw 18, FURY_STRIKES
	dbw 23, SWIFT
	dbw 27, MAGNITUDE
	dbw 30, METAL_CLAW
	dbw 34, DIG
	dbw 37, SLASH
	dbw 41, SANDSTORM
	dbw 45, EARTHQUAKE
	end_learnset

SandslashEvosAttacks:
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, DEFENSE_CURL
	dbw 4, POISON_STING
	dbw 7, SAND_ATTACK
	dbw 10, RAPID_SPIN
	dbw 13, SAND_TOMB
	dbw 15, PIN_MISSILE
	dbw 18, FURY_STRIKES
	dbw 25, SWIFT
	dbw 30, MAGNITUDE
	dbw 34, METAL_CLAW
	dbw 38, DIG
	dbw 42, SLASH
	dbw 47, SANDSTORM
	dbw 51, EARTHQUAKE
	end_learnset

NidoranFEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, NIDORINA
	end_evolutions
	dbw 1, GROWL
	dbw 1, TACKLE
	dbw 5, LEER
	dbw 9, SCRATCH
	dbw 12, POISON_STING
	dbw 15, DOUBLE_KICK
	dbw 21, FURY_STRIKES
	dbw 25, BITE
	dbw 29, CHARM
	dbw 32, CRUNCH
	dbw 35, TOXIC_SPIKES
	dbw 37, POISON_JAB
	end_learnset

NidorinaEvosAttacks:
	dbbw EVOLVE_ITEM, MOON_STONE, NIDOQUEEN
	end_evolutions
	dbw 1, GROWL
	dbw 1, TACKLE
	dbw 5, LEER
	dbw 9, SCRATCH
	dbw 12, POISON_STING
	dbw 15, DOUBLE_KICK
	dbw 23, FURY_STRIKES
	dbw 27, BITE
	dbw 33, CHARM
	dbw 37, CRUNCH
	dbw 40, TOXIC_SPIKES
	dbw 42, POISON_JAB
	end_learnset

NidoqueenEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, SCRATCH
	dbw 1, DOUBLE_KICK
	dbw 1, TAIL_WHIP
	dbw 23, SAND_TOMB
	dbw 28, BODY_SLAM
	dbw 33, MAGNITUDE
	dbw 37, CRUNCH
	dbw 44, STRENGTH
	dbw 48, EARTH_POWER
	dbw 51, EARTHQUAKE
	end_learnset

NidoranMEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, NIDORINO
	end_evolutions
	dbw 1, LEER
	dbw 1, TACKLE
	dbw 5, PECK
	dbw 9, FOCUS_ENERGY
	dbw 12, POISON_STING
	dbw 15, DOUBLE_KICK
	dbw 21, FURY_STRIKES
	dbw 25, HORN_ATTACK
	dbw 29, CHARM
	dbw 32, HEADBUTT
	dbw 35, TOXIC_SPIKES
	dbw 37, POISON_JAB
	dbw 41, MEGAHORN
	end_learnset

NidorinoEvosAttacks:
	dbbw EVOLVE_ITEM, MOON_STONE, NIDOKING
	end_evolutions
	dbw 1, LEER
	dbw 1, TACKLE
	dbw 5, PECK
	dbw 9, FOCUS_ENERGY
	dbw 12, POISON_STING
	dbw 15, DOUBLE_KICK
	dbw 23, FURY_STRIKES
	dbw 28, HORN_ATTACK
	dbw 33, CHARM
	dbw 37, HEADBUTT
	dbw 40, TOXIC_SPIKES
	dbw 42, POISON_JAB
	dbw 48, MEGAHORN
	end_learnset

NidokingEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HORN_ATTACK
	dbw 1, DOUBLE_KICK
	dbw 1, POISON_STING
	dbw 23, SAND_TOMB
	dbw 28, THRASH
	dbw 33, MAGNITUDE
	dbw 37, CRUNCH
	dbw 44, MEGAHORN
	dbw 48, EARTH_POWER
	dbw 51, EARTHQUAKE
	end_learnset

ClefairyEvosAttacks:
	dbbw EVOLVE_ITEM, MOON_STONE, CLEFABLE
	end_evolutions
	dbw 1, TACKLE
	dbw 1, CHARM
	dbw 1, DISARM_VOICE
	dbw 4, ENCORE
	dbw 8, SING
	dbw 11, DOUBLESLAP
	dbw 14, DEFENSE_CURL
	dbw 17, DRAIN_KISS
	dbw 20, MINIMIZE
	dbw 23, DIZZY_PUNCH
	dbw 26, REFLECT
	dbw 29, DAZZLINGLEAM
	dbw 33, METRONOME
	dbw 37, BODY_SLAM
	dbw 40, HEALINGLIGHT
	dbw 44, BELLY_DRUM
	dbw 48, MOONBLAST
	end_learnset

ClefableEvosAttacks:
	end_evolutions
	dbw 1, DOUBLESLAP
	dbw 1, DISARM_VOICE
	dbw 1, METRONOME
	dbw 1, HEALINGLIGHT
	end_learnset

VulpixEvosAttacks:
	dbbw EVOLVE_ITEM, FIRE_STONE, NINETALES
	end_evolutions
	dbw 1, EMBER
	dbw 1, TAIL_WHIP
	dbw 4, DISABLE
	dbw 9, QUICK_ATTACK
	dbw 12, CONFUSE_RAY
	dbw 16, FIRE_SPIN
	dbw 19, WILL_O_WISP
	dbw 23, HEX
	dbw 26, FLAME_WHEEL
	dbw 30, SAFEGUARD
	dbw 34, PSYBEAM
	dbw 38, DARK_PULSE
	dbw 42, SHADOW_BALL
	dbw 45, FLAMETHROWER
	dbw 49, OMINOUS_WIND
	dbw 53, FIRE_BLAST
	dbw 57, HEALINGLIGHT
	end_learnset

NinetalesEvosAttacks:
	end_evolutions
	dbw 1, WILL_O_WISP
	dbw 1, EMBER
	dbw 1, QUICK_ATTACK
	dbw 1, CONFUSE_RAY
	dbw 1, HEX
	dbw 50, FLAMETHROWER
	dbw 54, OMINOUS_WIND
	dbw 58, FIRE_BLAST
	dbw 62, HEALINGLIGHT
	end_learnset

JigglypuffEvosAttacks:
	dbbw EVOLVE_ITEM, MOON_STONE, WIGGLYTUFF
	end_evolutions
	dbw 1, SING
	dbw 3, DEFENSE_CURL
	dbw 6, TACKLE
	dbw 9, DISARM_VOICE
	dbw 12, DISABLE
	dbw 15, ROLLOUT
	dbw 19, DRAIN_KISS
	dbw 23, DOUBLESLAP
	dbw 27, DAZZLINGLEAM
	dbw 30, REST
	dbw 34, BODY_SLAM
	dbw 39, MOONBLAST
	dbw 42, HYPER_VOICE
	dbw 45, TAKE_DOWN
	dbw 49, PLAY_ROUGH
	end_learnset

WigglytuffEvosAttacks:
	end_evolutions
	dbw 1, MOONBLAST	
	dbw 1, SING
	dbw 1, DISARM_VOICE
	dbw 1, ROLLOUT
	dbw 1, DOUBLESLAP
	dbw 1, HYPER_VOICE
	end_learnset

ZubatEvosAttacks:
	dbbw EVOLVE_LEVEL, 22, GOLBAT
	end_evolutions
	dbw 1, LEECH_LIFE
	dbw 4, SUPERSONIC
	dbw 8, GUST
	dbw 12, BITE
	dbw 16, SLUDGE
	dbw 20, CONFUSE_RAY
	dbw 22, CROSS_POISON
	dbw 24, WING_ATTACK
	dbw 28, MEAN_LOOK
	dbw 32, AIR_SLASH
	dbw 36, ACROBATICS
	dbw 40, HAZE
	dbw 44, SLUDGE_BOMB
	end_learnset

GolbatEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, CROBAT
	end_evolutions
	dbw 1, SCREECH
	dbw 1, LEECH_LIFE
	dbw 4, SUPERSONIC
	dbw 8, GUST
	dbw 12, BITE
	dbw 16, SLUDGE
	dbw 20, CONFUSE_RAY
	dbw 23, CROSS_POISON
	dbw 26, WING_ATTACK
	dbw 31, MEAN_LOOK
	dbw 37, AIR_SLASH
	dbw 42, ACROBATICS
	dbw 48, HAZE
	dbw 52, SLUDGE_BOMB
	end_learnset

OddishEvosAttacks:
	dbbw EVOLVE_LEVEL, 21, GLOOM
	end_evolutions
	dbw 1, ABSORB
	dbw 1, GROWTH
	dbw 5, ACID
	dbw 9, SWEET_SCENT
	dbw 14, MEGA_DRAIN
	dbw 16, POISONPOWDER
	dbw 18, STUN_SPORE
	dbw 20, SLEEP_POWDER
	dbw 23, SLUDGE
	dbw 25, VENOSHOCK
	dbw 27, GIGA_DRAIN
	dbw 32, HEALINGLIGHT
	dbw 39, ENERGY_BALL
	dbw 45, PETAL_DANCE
	end_learnset

GloomEvosAttacks:
	dbbw EVOLVE_ITEM, LEAF_STONE, VILEPLUME
	dbbw EVOLVE_ITEM, SUN_STONE, BELLOSSOM
	end_evolutions
	dbw 1, ABSORB
	dbw 1, GROWTH
	dbw 5, ACID
	dbw 9, SWEET_SCENT
	dbw 14, MEGA_DRAIN
	dbw 16, POISONPOWDER
	dbw 18, STUN_SPORE
	dbw 20, SLEEP_POWDER
	dbw 26, SLUDGE
	dbw 29, VENOSHOCK
	dbw 31, GIGA_DRAIN
	dbw 35, HEALINGLIGHT
	dbw 44, ENERGY_BALL
	dbw 50, PETAL_DANCE
	end_learnset

VileplumeEvosAttacks:
	end_evolutions
	dbw 1, MEGA_DRAIN
	dbw 1, SLEEP_POWDER
	dbw 1, SLUDGE
	dbw 1, PETAL_DANCE
	end_learnset

ParasEvosAttacks:
	dbbw EVOLVE_LEVEL, 24, PARASECT
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, ABSORB
	dbw 5, LEECH_LIFE
	dbw 8, STUN_SPORE
	dbw 12, BUG_BITE
	dbw 15, MEGA_DRAIN
	dbw 19, POISONPOWDER
	dbw 22, SEED_BOMB
	dbw 25, SPORE
	dbw 28, SLASH
	dbw 31, GROWTH
	dbw 34, GIGA_DRAIN
	dbw 37, PAIN_SPLIT
	dbw 40, ENERGY_BALL
	dbw 44, X_SCISSOR
	dbw 48, HEALINGLIGHT
	end_learnset

ParasectEvosAttacks:
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, ABSORB
	dbw 5, LEECH_LIFE
	dbw 8, STUN_SPORE
	dbw 12, BUG_BITE
	dbw 15, MEGA_DRAIN
	dbw 19, POISONPOWDER
	dbw 22, SEED_BOMB
	dbw 23, FURY_CUTTER
	dbw 28, SPORE
	dbw 30, SHADOW_CLAW
	dbw 32, SLASH
	dbw 35, CURSE
	dbw 38, GIGA_DRAIN
	dbw 41, PAIN_SPLIT
	dbw 44, HEX
	dbw 48, ENERGY_BALL
	dbw 51, SHADOW_BALL
	dbw 54, X_SCISSOR
	dbw 58, HEALINGLIGHT
	dbw 61, POLTERGEIST
	end_learnset

VenonatEvosAttacks:
	dbbw EVOLVE_LEVEL, 31, VENOMOTH
	end_evolutions
	dbw 1, TACKLE
	dbw 1, DISABLE
	dbw 1, FORESIGHT
	dbw 5, SUPERSONIC
	dbw 10, CONFUSION
	dbw 14, LEECH_LIFE
	dbw 17, POISONPOWDER
	dbw 20, BUG_BITE
	dbw 23, PSYBEAM
	dbw 26, STUN_SPORE
	dbw 29, SLEEP_POWDER
	dbw 33, SIGNAL_BEAM
	dbw 36, ZEN_HEADBUTT
	dbw 41, BUG_BUZZ
	dbw 45, PSYCHIC_M
	end_learnset

VenomothEvosAttacks:
	end_evolutions
	dbw 1, SILVER_WIND
	dbw 1, TACKLE
	dbw 1, DISABLE
	dbw 1, FORESIGHT
	dbw 5, SUPERSONIC
	dbw 10, CONFUSION
	dbw 14, LEECH_LIFE
	dbw 17, POISONPOWDER
	dbw 20, BUG_BITE
	dbw 23, PSYBEAM
	dbw 26, STUN_SPORE
	dbw 29, SLEEP_POWDER
	dbw 30, GUST
	dbw 35, SIGNAL_BEAM
	dbw 40, ZEN_HEADBUTT
	dbw 45, BUG_BUZZ
	dbw 50, PSYCHIC_M
	end_learnset

DiglettEvosAttacks:
	dbbw EVOLVE_LEVEL, 26, DUGTRIO
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, SAND_ATTACK
	dbw 5, GROWL
	dbw 9, SAND_TOMB
	dbw 14, PURSUIT
	dbw 17, BULLDOZE
	dbw 20, ANCIENTPOWER
	dbw 22, SUCKER_PUNCH
	dbw 24, MAGNITUDE
	dbw 27, METAL_CLAW
	dbw 31, DIG
	dbw 35, SLASH
	dbw 39, NIGHT_SLASH
	dbw 43, EARTHQUAKE
	end_learnset

DugtrioEvosAttacks:
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, SAND_ATTACK
	dbw 5, GROWL
	dbw 9, SAND_TOMB
	dbw 14, PURSUIT
	dbw 17, BULLDOZE
	dbw 20, ANCIENTPOWER
	dbw 22, SUCKER_PUNCH
	dbw 24, MAGNITUDE
	dbw 25, TRI_ATTACK
	dbw 30, METAL_CLAW
	dbw 35, DIG
	dbw 41, SLASH
	dbw 47, NIGHT_SLASH
	dbw 53, EARTHQUAKE
	end_learnset

MeowthEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, PERSIAN
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, GROWL
	dbw 6, BITE
	dbw 9, FURY_STRIKES	
	dbw 12, SCREECH
	dbw 15, PURSUIT
	dbw 18, BULK_UP
	dbw 21, PAY_DAY
	dbw 25, SLASH
	dbw 30, NASTY_PLOT
	dbw 34, CHARM
	dbw 38, SLAM
	dbw 42, PLAY_ROUGH
	dbw 48, NIGHT_SLASH
	end_learnset

PersianEvosAttacks:
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, GROWL
	dbw 6, BITE
	dbw 9, FURY_STRIKES	
	dbw 12, SCREECH
	dbw 15, PURSUIT
	dbw 18, BULK_UP
	dbw 21, PAY_DAY
	dbw 25, SLASH
	dbw 27, SWIFT
	dbw 32, NASTY_PLOT
	dbw 36, CHARM
	dbw 39, POWER_GEM
	dbw 42, SLAM
	dbw 48, PLAY_ROUGH
	dbw 52, NIGHT_SLASH
	end_learnset

PsyduckEvosAttacks:
	dbbw EVOLVE_LEVEL, 33, GOLDUCK
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, TAIL_WHIP
	dbw 5, WATER_GUN
	dbw 8, CONFUSION
	dbw 11, FURY_STRIKES
	dbw 14, DISABLE
	dbw 17, WATER_PULSE
	dbw 20, SCREECH
	dbw 23, ZEN_HEADBUTT
	dbw 26, RAIN_DANCE
	dbw 29, AQUA_TAIL
	dbw 32, SLASH
	dbw 38, NASTY_PLOT
	dbw 42, HYDRO_PUMP
	end_learnset

GolduckEvosAttacks:
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, TAIL_WHIP
	dbw 5, WATER_GUN
	dbw 8, CONFUSION
	dbw 11, FURY_STRIKES
	dbw 14, DISABLE
	dbw 17, WATER_PULSE
	dbw 20, SCREECH
	dbw 23, ZEN_HEADBUTT
	dbw 26, RAIN_DANCE
	dbw 29, AQUA_TAIL
	dbw 32, SLASH
	dbw 32, AQUA_JET
	dbw 35, PSYBEAM
	dbw 40, NASTY_PLOT
	dbw 43, POWER_GEM
	dbw 45, AMNESIA
	dbw 48, HYDRO_PUMP
	dbw 52, PSYCHIC_M
	end_learnset

MankeyEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, PRIMEAPE
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 1, LOW_KICK
	dbw 5, FURY_STRIKES
	dbw 10, KARATE_CHOP
	dbw 14, PURSUIT
	dbw 18, SEISMIC_TOSS
	dbw 22, SWAGGER
	dbw 25, CROSS_CHOP
	dbw 30, REVERSAL
	dbw 33, FEINT_ATTACK
	dbw 36, THRASH
	dbw 40, SCREECH
	dbw 44, OUTRAGE
	dbw 48, MEGA_PUNCH
	dbw 52, CLOSE_COMBAT
	end_learnset

PrimeapeEvosAttacks:
	dbww EVOLVE_MOVE, OUTRAGE, ANNIHILAPE
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 1, LOW_KICK
	dbw 5, FURY_STRIKES
	dbw 10, KARATE_CHOP
	dbw 14, PURSUIT
	dbw 18, SEISMIC_TOSS
	dbw 22, SWAGGER
	dbw 25, CROSS_CHOP
	dbw 27, RAGE
	dbw 31, REVERSAL
	dbw 35, FEINT_ATTACK
	dbw 39, THRASH
	dbw 44, SCREECH
	dbw 48, OUTRAGE
	dbw 53, MEGA_PUNCH
	dbw 58, CLOSE_COMBAT
	end_learnset

GrowlitheEvosAttacks:
	dbbw EVOLVE_ITEM, FIRE_STONE, ARCANINE
	end_evolutions
	dbw 1, ROAR
	dbw 1, GROWL
	dbw 1, BITE
	dbw 6, EMBER
	dbw 9, LEER
	dbw 12, BULK_UP
	dbw 15, FIRE_SPIN
	dbw 17, SAFEGUARD
	dbw 20, REVERSAL
	dbw 23, DOUBLE_KICK
	dbw 26, FLAME_WHEEL
	dbw 29, AGILITY
	dbw 32, FLAME_CHARGE
	dbw 35, THRASH
	dbw 37, FLAMETHROWER
	dbw 40, CRUNCH
	dbw 43, OUTRAGE
	dbw 46, PLAY_ROUGH
	dbw 49, HEAT_WAVE
	dbw 52, FLARE_BLITZ
	end_learnset

ArcanineEvosAttacks:
	end_evolutions
	dbw 1, TAKE_DOWN
	dbw 1, FLAME_WHEEL
	dbw 1, PLAY_ROUGH
	dbw 1, EXTREMESPEED
	dbw 1, FLAME_CHARGE
	dbw 50, FLAMETHROWER
	dbw 55, FLARE_BLITZ
	end_learnset

PoliwagEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, POLIWHIRL
	end_evolutions
	dbw 1, SWEET_KISS
	dbw 1, TACKLE
	dbw 1, WATER_GUN
	dbw 5, HYPNOSIS
	dbw 8, DOUBLESLAP
	dbw 12, AQUA_JET
	dbw 15, MUD_SLAP
	dbw 19, BUBBLEBEAM
	dbw 24, RAIN_DANCE
	dbw 28, BODY_SLAM
	dbw 32, BELLY_DRUM
	dbw 36, HYDRO_PUMP
	end_learnset

PoliwhirlEvosAttacks:
	dbbw EVOLVE_ITEM, WATER_STONE, POLIWRATH
	dbbw EVOLVE_ITEM, KINGS_ROCK, POLITOED
	end_evolutions
	dbw 1, SWEET_KISS
	dbw 1, TACKLE
	dbw 1, WATER_GUN
	dbw 5, HYPNOSIS
	dbw 8, DOUBLESLAP
	dbw 12, AQUA_JET
	dbw 15, MUD_SLAP
	dbw 19, BUBBLEBEAM
	dbw 24, RAIN_DANCE
	dbw 29, MEGA_PUNCH
	dbw 35, BODY_SLAM
	dbw 40, BELLY_DRUM
	dbw 46, HYDRO_PUMP
	end_learnset

PoliwrathEvosAttacks:
	end_evolutions
	dbw 1, BULK_UP
	dbw 1, AQUA_JET
	dbw 1, HYPNOSIS
	dbw 1, DOUBLESLAP
	dbw 1, KARATE_CHOP
	dbw 30, MACH_PUNCH
	dbw 35, GROWTH_PUNCH
	dbw 40, VITAL_THROW
	dbw 45, CROSS_CHOP
	dbw 50, LOCK_ON
	dbw 55, DYNAMICPUNCH
	dbw 60, CLOSE_COMBAT
	end_learnset

AbraEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, KADABRA
	end_evolutions
	dbw 1, TELEPORT
	end_learnset

KadabraEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, ALAKAZAM
	end_evolutions
	dbw 1, TELEPORT
	dbw 1, CONFUSION
	dbw 18, DISABLE
	dbw 21, PSYBEAM
	dbw 23, REFLECT
	dbw 26, ZEN_HEADBUTT
	dbw 29, LIGHT_SCREEN
	dbw 32, RECOVER
	dbw 35, BARRIER
	dbw 38, BATON_PASS
	dbw 41, CONFUSE_RAY
	dbw 44, PSYCHIC_M
	dbw 47, FUTURE_SIGHT
	end_learnset

AlakazamEvosAttacks:
	end_evolutions
	dbw 1, TELEPORT
	dbw 1, CONFUSION
	dbw 18, DISABLE
	dbw 21, PSYBEAM
	dbw 23, REFLECT
	dbw 26, ZEN_HEADBUTT
	dbw 29, LIGHT_SCREEN
	dbw 32, RECOVER
	dbw 35, BARRIER
	dbw 38, BATON_PASS
	dbw 45, CONFUSE_RAY
	dbw 51, PSYCHIC_M
	dbw 57, FUTURE_SIGHT
	end_learnset

MachopEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, MACHOKE
	end_evolutions
	dbw 1, LOW_KICK
	dbw 1, LEER
	dbw 7, KARATE_CHOP
	dbw 10, FOCUS_ENERGY
	dbw 13, SEISMIC_TOSS
	dbw 16, MACH_PUNCH
	dbw 19, FORESIGHT
	dbw 21, KNOCK_OFF
	dbw 23, BULK_UP
	dbw 26, REVERSAL
	dbw 31, VITAL_THROW
	dbw 35, SCARY_FACE
	dbw 39, DRAIN_PUNCH
	dbw 43, CROSS_CHOP
	dbw 47, DYNAMICPUNCH
	end_learnset

MachokeEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, MACHAMP
	end_evolutions
	dbw 1, LOW_KICK
	dbw 1, LEER
	dbw 7, KARATE_CHOP
	dbw 10, FOCUS_ENERGY
	dbw 13, SEISMIC_TOSS
	dbw 16, MACH_PUNCH
	dbw 19, FORESIGHT
	dbw 21, KNOCK_OFF
	dbw 23, BULK_UP
	dbw 26, REVERSAL
	dbw 34, VITAL_THROW
	dbw 39, SCARY_FACE 
	dbw 43, DRAIN_PUNCH 
	dbw 47, MEGA_PUNCH
	dbw 52, CROSS_CHOP
	dbw 58, DYNAMICPUNCH
	end_learnset

MachampEvosAttacks:
	end_evolutions
	dbw 1, LOW_KICK
	dbw 1, LEER
	dbw 7, KARATE_CHOP
	dbw 10, FOCUS_ENERGY
	dbw 13, SEISMIC_TOSS
	dbw 16, MACH_PUNCH
	dbw 19, FORESIGHT
	dbw 21, KNOCK_OFF
	dbw 23, BULK_UP
	dbw 26, REVERSAL
	dbw 34, VITAL_THROW
	dbw 39, SCARY_FACE
	dbw 39, STRENGTH
	dbw 45, DRAIN_PUNCH 
	dbw 49, MEGA_PUNCH
	dbw 55, CROSS_CHOP
	dbw 61, DYNAMICPUNCH
	dbw 66, CLOSE_COMBAT
	end_learnset

BellsproutEvosAttacks:
	dbbw EVOLVE_LEVEL, 21, WEEPINBELL
	end_evolutions
	dbw 1, VINE_WHIP
	dbw 6, GROWTH
	dbw 11, WRAP
	dbw 14, SLEEP_POWDER
	dbw 16, POISONPOWDER
	dbw 18, STUN_SPORE
	dbw 22, ACID
	dbw 25, RAZOR_LEAF
	dbw 29, SWEET_SCENT
	dbw 32, ENERGY_BALL
	dbw 34, SEED_BOMB
	dbw 36, HEALINGLIGHT
	dbw 40, SLAM
	dbw 44, POISON_JAB
	end_learnset

WeepinbellEvosAttacks:
	dbbw EVOLVE_ITEM, LEAF_STONE, VICTREEBEL
	end_evolutions
	dbw 1, VINE_WHIP
	dbw 6, GROWTH
	dbw 11, WRAP
	dbw 14, SLEEP_POWDER
	dbw 16, POISONPOWDER
	dbw 18, STUN_SPORE
	dbw 23, ACID
	dbw 27, RAZOR_LEAF
	dbw 32, SWEET_SCENT
	dbw 35, SEED_BOMB
	dbw 38, ENERGY_BALL
	dbw 42, HEALINGLIGHT
	dbw 46, SLAM
	dbw 50, POISON_JAB
	end_learnset

VictreebelEvosAttacks:
	end_evolutions
	dbw 1, HEALINGLIGHT
	dbw 1, VINE_WHIP
	dbw 1, SLEEP_POWDER
	dbw 1, SWEET_SCENT
	dbw 1, RAZOR_LEAF
	dbw 50, POWER_WHIP
	end_learnset

TentacoolEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, TENTACRUEL
	end_evolutions
	dbw 1, POISON_STING
	dbw 5, SUPERSONIC
	dbw 9, WATER_GUN
	dbw 13, CONSTRICT
	dbw 15, TOXIC_SPIKES
	dbw 17, ACID
	dbw 20, WRAP
	dbw 23, HEX
	dbw 26, BUBBLEBEAM
	dbw 29, SLUDGE
	dbw 31, VENOSHOCK
	dbw 32, BARRIER
	dbw 35, WATER_PULSE
	dbw 39, SCREECH
	dbw 43, POISON_JAB
	dbw 49, HYDRO_PUMP
	end_learnset

TentacruelEvosAttacks:
	end_evolutions
	dbw 1, POISON_STING
	dbw 5, SUPERSONIC
	dbw 9, WATER_GUN
	dbw 13, CONSTRICT
	dbw 15, TOXIC_SPIKES
	dbw 17, ACID
	dbw 20, WRAP
	dbw 23, HEX
	dbw 26, BUBBLEBEAM
	dbw 29, SLUDGE
	dbw 32, VENOSHOCK
	dbw 35, BARRIER
	dbw 39, WATER_PULSE
	dbw 43, SCREECH
	dbw 49, POISON_JAB
	dbw 53, HYDRO_PUMP
	end_learnset

GeodudeEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, GRAVELER
	end_evolutions
	dbw 1, TACKLE
	dbw 1, DEFENSE_CURL
	dbw 4, MUD_SLAP
	dbw 7, RAPID_SPIN
	dbw 10, ROLLOUT
	dbw 14, MAGNITUDE
	dbw 17, ROCK_THROW
	dbw 20, BULLDOZE
	dbw 23, ROCK_BLAST
	dbw 27, ANCIENTPOWER
	dbw 30, SANDSTORM
	dbw 33, ROCK_SLIDE
	dbw 36, IRON_DEFENSE
	dbw 39, EARTHQUAKE
	dbw 42, EXPLOSION
	dbw 45, STONE_EDGE
	end_learnset

GravelerEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, GOLEM
	end_evolutions
	dbw 1, TACKLE
	dbw 1, DEFENSE_CURL
	dbw 4, MUD_SLAP
	dbw 7, RAPID_SPIN
	dbw 10, ROLLOUT
	dbw 14, MAGNITUDE
	dbw 17, ROCK_THROW
	dbw 20, BULLDOZE
	dbw 23, ROCK_BLAST
	dbw 28, ANCIENTPOWER
	dbw 32, SANDSTORM
	dbw 37, ROCK_SLIDE
	dbw 41, EARTHQUAKE
	dbw 46, EXPLOSION
	dbw 50, STONE_EDGE
	end_learnset

GolemEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, DEFENSE_CURL
	dbw 4, MUD_SLAP
	dbw 7, RAPID_SPIN
	dbw 10, ROLLOUT
	dbw 14, MAGNITUDE
	dbw 17, ROCK_THROW
	dbw 20, BULLDOZE
	dbw 23, ROCK_BLAST
	dbw 28, ANCIENTPOWER
	dbw 32, SANDSTORM
	dbw 37, ROCK_SLIDE
	dbw 44, EARTHQUAKE
	dbw 50, EXPLOSION
	dbw 56, STONE_EDGE
	end_learnset

PonytaEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, RAPIDASH
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 4, TAIL_WHIP
	dbw 9, EMBER
	dbw 13, LOW_KICK
	dbw 17, FIRE_SPIN
	dbw 21, DOUBLE_KICK
	dbw 25, STOMP
	dbw 29, TAKE_DOWN
	dbw 32, FLAME_CHARGE
	dbw 35, HI_JUMP_KICK
	dbw 38, AGILITY
	dbw 41, FLAMETHROWER
	dbw 45, EXTREMESPEED
	dbw 49, FIRE_BLAST
	dbw 53, FLARE_BLITZ
	end_learnset

RapidashEvosAttacks:
	end_evolutions
	dbw 1, POISON_JAB
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 4, TAIL_WHIP
	dbw 9, EMBER
	dbw 13, LOW_KICK
	dbw 17, FIRE_SPIN
	dbw 21, DOUBLE_KICK
	dbw 25, STOMP
	dbw 29, TAKE_DOWN
	dbw 32, FLAME_CHARGE
	dbw 35, HI_JUMP_KICK
	dbw 38, AGILITY
	dbw 39, MEGAHORN
	dbw 43, FURY_STRIKES
	dbw 47, FLAMETHROWER
	dbw 51, EXTREMESPEED
	dbw 53, FIRE_BLAST
	dbw 57, FLARE_BLITZ
	end_learnset

SlowpokeEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, SLOWBRO
	dbbw EVOLVE_ITEM, KINGS_ROCK, SLOWKING
	end_evolutions
	dbw 1, CURSE
	dbw 1, TACKLE
	dbw 4, GROWL
	dbw 7, WATER_GUN
	dbw 10, CONFUSION
	dbw 13, DISABLE
	dbw 16, HEADBUTT
	dbw 20, WATER_PULSE
	dbw 24, PSYBEAM
	dbw 28, ZEN_HEADBUTT
	dbw 31, AMNESIA
	dbw 37, SURF
	dbw 41, RAIN_DANCE
	dbw 48, PSYCHIC_M
	end_learnset

SlowbroEvosAttacks:
	end_evolutions
	dbw 1, CURSE
	dbw 1, TACKLE
	dbw 4, GROWL
	dbw 7, WATER_GUN
	dbw 10, CONFUSION
	dbw 13, DISABLE
	dbw 16, HEADBUTT
	dbw 20, WATER_PULSE
	dbw 24, PSYBEAM
	dbw 28, ZEN_HEADBUTT
	dbw 31, AMNESIA
	dbw 31, HARDEN
	dbw 39, POWER_GEM
	dbw 43, SURF
	dbw 47, RAIN_DANCE
	dbw 54, PSYCHIC_M
	end_learnset

MagnemiteEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, MAGNETON
	end_evolutions
	dbw 1, SUPERSONIC
	dbw 1, TACKLE
	dbw 5, THUNDERSHOCK
	dbw 8, THUNDER_WAVE
	dbw 11, FLASH
	dbw 14, LIGHT_SCREEN
	dbw 17, SONICBOOM
	dbw 20, SPARK
	dbw 24, SWIFT
	dbw 27, SCREECH
	dbw 29, MIRROR_SHOT
	dbw 31, CHARGE_BEAM
	dbw 34, AGILITY
	dbw 37, THUNDERBOLT
	dbw 40, LOCK_ON
	dbw 43, IRON_BASH
	dbw 46, ZAP_CANNON
	dbw 49, FLASH_CANNON
	end_learnset

MagnetonEvosAttacks:
	dbbw EVOLVE_ITEM, THUNDERSTONE, MAGNEZONE
	end_evolutions
	dbw 1, SUPERSONIC
	dbw 1, TACKLE
	dbw 5, THUNDERSHOCK
	dbw 8, THUNDER_WAVE
	dbw 11, FLASH
	dbw 14, LIGHT_SCREEN
	dbw 17, SONICBOOM
	dbw 20, SPARK
	dbw 24, SWIFT
	dbw 27, SCREECH
	dbw 29, TRI_ATTACK
	dbw 31, MIRROR_SHOT
	dbw 34, CHARGE_BEAM
	dbw 37, AGILITY
	dbw 41, THUNDERBOLT
	dbw 44, LOCK_ON
	dbw 47, IRON_BASH
	dbw 51, ZAP_CANNON
	dbw 55, FLASH_CANNON
	end_learnset

FarfetchDEvosAttacks:
	end_evolutions
	dbw 1, POISON_JAB
	dbw 1, BATON_PASS
	dbw 1, PECK
	dbw 1, MUD_SLAP
	dbw 1, LEER
	dbw 5, FURY_STRIKES
	dbw 10, AERIAL_ACE
	dbw 13, KNOCK_OFF
	dbw 15, RAZOR_LEAF
	dbw 20, WING_ATTACK
	dbw 25, SWORDS_DANCE
	dbw 30, AGILITY
	dbw 34, SLASH
	dbw 38, NIGHT_SLASH
	dbw 42, AIR_SLASH
	dbw 46, FALSE_SWIPE
	dbw 50, ACROBATICS
	dbw 54, HURRICANE
	dbw 58, BRAVE_BIRD
	end_learnset

DoduoEvosAttacks:
	dbbw EVOLVE_LEVEL, 31, DODRIO
	end_evolutions
	dbw 1, PECK
	dbw 1, GROWL
	dbw 6, QUICK_ATTACK
	dbw 8, RAGE
	dbw 11, FURY_STRIKES
	dbw 15, PURSUIT
	dbw 19, BATON_PASS
	dbw 22, DOUBLE_KICK
	dbw 26, AGILITY
	dbw 29, DOUBLE_TEAM
	dbw 33, SWORDS_DANCE
	dbw 40, THRASH
	dbw 43, DRILL_PECK
	dbw 47, REVERSAL
	dbw 50, HI_JUMP_KICK
	dbw 54, BRAVE_BIRD
	end_learnset

DodrioEvosAttacks:
	end_evolutions
	dbw 1, BULLDOZE
	dbw 1, PECK
	dbw 1, GROWL
	dbw 6, QUICK_ATTACK
	dbw 8, RAGE
	dbw 11, FURY_STRIKES
	dbw 15, PURSUIT
	dbw 19, BATON_PASS
	dbw 22, DOUBLE_KICK
	dbw 26, AGILITY
	dbw 29, DOUBLE_TEAM
	dbw 30, TRI_ATTACK
	dbw 36, SWORDS_DANCE
	dbw 43, LOW_KICK
	dbw 47, DRILL_PECK
	dbw 52, REVERSAL
	dbw 56, HI_JUMP_KICK
	dbw 60, BRAVE_BIRD
	dbw 64, CLOSE_COMBAT
	end_learnset

SeelEvosAttacks:
	dbbw EVOLVE_LEVEL, 34, DEWGONG
	end_evolutions
	dbw 1, HEADBUTT
	dbw 3, GROWL
	dbw 7, WATER_GUN
	dbw 11, ICY_WIND
	dbw 16, RAIN_DANCE
	dbw 17, ICE_SHARD
	dbw 20, AQUA_JET
	dbw 24, AURORA_BEAM
	dbw 27, REST
	dbw 31, BUBBLEBEAM
	dbw 35, TAKE_DOWN
	dbw 37, DIVE
	dbw 39, ICE_BEAM
	dbw 42, AQUA_TAIL
	dbw 44, SAFEGUARD
	dbw 48, HAIL
	end_learnset

DewgongEvosAttacks:
	end_evolutions
	dbw 1, SIGNAL_BEAM
	dbw 1, HEADBUTT
	dbw 3, GROWL
	dbw 7, WATER_GUN
	dbw 11, ICY_WIND
	dbw 16, RAIN_DANCE
	dbw 17, ICE_SHARD
	dbw 20, AQUA_JET
	dbw 24, AURORA_BEAM
	dbw 27, REST
	dbw 31, BUBBLEBEAM
	dbw 33, ICICLE_SPEAR
	dbw 37, DIVE
	dbw 39, TAKE_DOWN
	dbw 44, ICE_BEAM
	dbw 48, AQUA_TAIL
	dbw 52, SAFEGUARD
	dbw 56, HAIL
	dbw 60, WATERFALL
	dbw 64, MEGAHORN
	end_learnset

GrimerEvosAttacks:
	dbbw EVOLVE_LEVEL, 38, MUK
	end_evolutions
	dbw 1, TACKLE
	dbw 1, SMOG
	dbw 4, HARDEN
	dbw 8, MUD_SLAP
	dbw 11, DISABLE
	dbw 15, PURSUIT
	dbw 18, SLUDGE
	dbw 21, MINIMIZE
	dbw 24, TOXIC
	dbw 27, VENOSHOCK
	dbw 30, SCREECH
	dbw 33, SLUDGE_BOMB
	dbw 36, PAIN_SPLIT
	dbw 39, BARRIER
	dbw 42, GUNK_SHOT
	dbw 45, DRAIN_PUNCH
	end_learnset

MukEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, SMOG
	dbw 4, HARDEN
	dbw 8, MUD_SLAP
	dbw 11, DISABLE
	dbw 15, PURSUIT
	dbw 18, SLUDGE
	dbw 21, MINIMIZE
	dbw 24, TOXIC
	dbw 27, VENOSHOCK
	dbw 30, SCREECH
	dbw 33, SLUDGE_BOMB
	dbw 36, PAIN_SPLIT
	dbw 42, BARRIER
	dbw 50, GUNK_SHOT
	dbw 58, DRAIN_PUNCH
	end_learnset

ShellderEvosAttacks:
	dbbw EVOLVE_ITEM, WATER_STONE, CLOYSTER
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HARDEN
	dbw 5, WATER_GUN
	dbw 8, SUPERSONIC
	dbw 13, ICICLE_SPEAR
	dbw 17, PROTECT
	dbw 20, LEER
	dbw 25, ICE_SHARD
	dbw 28, BUBBLEBEAM
	dbw 32, AURORA_BEAM
	dbw 38, WHIRLPOOL
	dbw 43, IRON_DEFENSE
	dbw 48, ICE_BEAM
	dbw 53, HYDRO_PUMP
	end_learnset

CloysterEvosAttacks:
	end_evolutions
	dbw 1, HYDRO_PUMP
	dbw 1, IRON_DEFENSE
	dbw 1, HARDEN
	dbw 1, SUPERSONIC
	dbw 1, AURORA_BEAM
	dbw 1, PROTECT
	dbw 28, ICICLE_SPEAR
	dbw 32, SPIKES
	dbw 40, ICICLE_CRASH
	end_learnset

GastlyEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, HAUNTER
	end_evolutions
	dbw 1, HYPNOSIS
	dbw 1, LICK
	dbw 7, SPITE
	dbw 10, SMOG
	dbw 13, MEAN_LOOK
	dbw 16, CURSE
	dbw 20, NIGHT_SHADE
	dbw 24, CONFUSE_RAY
	dbw 28, SLUDGE
	dbw 32, DARK_PULSE
	dbw 36, DREAM_EATER
	dbw 39, DESTINY_BOND
	dbw 42, HEX
	end_learnset

HaunterEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, GENGAR
	end_evolutions
	dbw 1, HYPNOSIS
	dbw 1, LICK
	dbw 7, SPITE
	dbw 10, SMOG
	dbw 13, MEAN_LOOK
	dbw 16, CURSE
	dbw 20, NIGHT_SHADE
	dbw 24, CONFUSE_RAY
	dbw 29, SLUDGE
	dbw 34, DARK_PULSE
	dbw 39, DREAM_EATER
	dbw 43, DESTINY_BOND
	dbw 47, HEX
	dbw 52, SLUDGE_BOMB
	end_learnset

GengarEvosAttacks:
	end_evolutions
	dbw 1, HYPNOSIS
	dbw 1, LICK
	dbw 7, SPITE
	dbw 10, SMOG
	dbw 13, MEAN_LOOK
	dbw 16, CURSE
	dbw 20, NIGHT_SHADE
	dbw 24, CONFUSE_RAY
	dbw 29, SLUDGE
	dbw 34, DARK_PULSE
	dbw 39, DREAM_EATER
	dbw 45, DESTINY_BOND
	dbw 50, HEX
	dbw 55, SLUDGE_BOMB
	end_learnset

OnixEvosAttacks:
	dbbw EVOLVE_ITEM, METAL_COAT, STEELIX
	end_evolutions
	dbw 1, TACKLE
	dbw 1, SCREECH
	dbw 5, WRAP
	dbw 8, HARDEN
	dbw 11, ROCK_THROW
	dbw 14, SAND_TOMB
	dbw 17, RAGE
	dbw 20, MAGNITUDE
	dbw 24, ROCK_TOMB
	dbw 27, BULLDOZE
	dbw 32, SANDSTORM
	dbw 36, ROCK_SLIDE
	dbw 40, SLAM
	dbw 44, DRAGONBREATH
	dbw 48, STONE_EDGE
	end_learnset

DrowzeeEvosAttacks:
	dbbw EVOLVE_LEVEL, 26, HYPNO
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HYPNOSIS
	dbw 4, DISABLE
	dbw 7, CONFUSION
	dbw 10, PURSUIT
	dbw 13, HEADBUTT
	dbw 16, SMOG
	dbw 19, THIEF
	dbw 21, PSYBEAM
	dbw 24, BARRIER
	dbw 28, FEINT_ATTACK
	dbw 33, ZEN_HEADBUTT
	dbw 36, BELLY_DRUM
	dbw 39, DREAM_EATER
	dbw 42, PSYCHIC_M
	dbw 45, NASTY_PLOT
	dbw 48, FUTURE_SIGHT
	dbw 51, DARK_PULSE
	end_learnset

HypnoEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HYPNOSIS
	dbw 4, DISABLE
	dbw 7, CONFUSION
	dbw 10, PURSUIT
	dbw 13, HEADBUTT
	dbw 16, SMOG
	dbw 19, THIEF
	dbw 21, PSYBEAM
	dbw 24, BARRIER
	dbw 28, FEINT_ATTACK
	dbw 36, ZEN_HEADBUTT
	dbw 40, BELLY_DRUM
	dbw 44, DREAM_EATER
	dbw 48, PSYCHIC_M
	dbw 52, NASTY_PLOT
	dbw 56, FUTURE_SIGHT
	dbw 60, DARK_PULSE
	dbw 64, NIGHT_DAZE
	end_learnset

KrabbyEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, KINGLER
	end_evolutions
	dbw 1, AQUA_JET
	dbw 1, LEER
	dbw 4, SCRATCH
	dbw 10, HARDEN
	dbw 14, METAL_CLAW
	dbw 18, MUD_SLAP
	dbw 24, BUBBLEBEAM
	dbw 27, STOMP
	dbw 31, PROTECT
	dbw 34, SLAM
	dbw 41, WATERFALL
	dbw 48, X_SCISSOR
	dbw 53, REVERSAL
	end_learnset

KinglerEvosAttacks:
	end_evolutions
	dbw 1, AQUA_JET
	dbw 1, LEER
	dbw 4, SCRATCH
	dbw 10, HARDEN
	dbw 14, METAL_CLAW
	dbw 18, MUD_SLAP
	dbw 24, BUBBLEBEAM
	dbw 27, STOMP
	dbw 34, PROTECT
	dbw 38, SLAM
	dbw 45, WATERFALL
	dbw 52, X_SCISSOR
	dbw 58, REVERSAL
	end_learnset

VoltorbEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, ELECTRODE
	end_evolutions
	dbw 1, TACKLE
	dbw 4, THUNDERSHOCK
	dbw 9, SCREECH
	dbw 14, SONICBOOM
	dbw 19, CHARGE_BEAM
	dbw 23, ROLLOUT
	dbw 27, SPARK
	dbw 30, LIGHT_SCREEN
	dbw 33, THUNDERBOLT
	dbw 37, SWIFT
	dbw 41, EXPLOSION
	dbw 44, MIRROR_COAT
	dbw 49, THUNDER
	end_learnset

ElectrodeEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 4, THUNDERSHOCK
	dbw 9, SCREECH
	dbw 14, SONICBOOM
	dbw 19, CHARGE_BEAM
	dbw 23, ROLLOUT
	dbw 27, SPARK
	dbw 30, LIGHT_SCREEN
	dbw 34, THUNDERBOLT
	dbw 40, SWIFT
	dbw 45, EXPLOSION
	dbw 50, MIRROR_COAT
	dbw 55, THUNDER
	end_learnset

ExeggcuteEvosAttacks:
	dbbw EVOLVE_ITEM, LEAF_STONE, EXEGGUTOR
	dbbw EVOLVE_ITEM, SUN_STONE, EXEGGUTOR_ALOLAN
	end_evolutions
	dbw 1, TACKLE
	dbw 1, ABSORB
	dbw 1, HYPNOSIS
	dbw 6, REFLECT
	dbw 11, LEECH_SEED
	dbw 16, CONFUSION
	dbw 19, STUN_SPORE
	dbw 21, POISONPOWDER
	dbw 23, SLEEP_POWDER
	dbw 26, MEGA_DRAIN
	dbw 30, PSYBEAM
	dbw 33, ANCIENTPOWER
	dbw 37, HEALINGLIGHT
	dbw 40, ENERGY_BALL
	dbw 43, PSYCHIC_M
	dbw 47, SOLARBEAM
	end_learnset

ExeggutorEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, ABSORB
	dbw 1, HYPNOSIS
	dbw 1, CONFUSION
	dbw 1, STOMP
	dbw 33, ZEN_HEADBUTT
	dbw 37, ANCIENTPOWER
	dbw 43, ENERGY_BALL
	dbw 47, PSYCHIC_M
	dbw 53, FUTURE_SIGHT
	dbw 57, PETAL_DANCE
	end_learnset

CuboneEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, MAROWAK
	dbbw EVOLVE_ITEM, SUN_STONE, MAROWAK_ALOLAN
	end_evolutions
	dbw 1, TACKLE
	dbw 1, MUD_SLAP
	dbw 1, GROWL
	dbw 5, TAIL_WHIP
	dbw 9, FOCUS_ENERGY
	dbw 13, HEADBUTT
	dbw 17, MAGNITUDE
	dbw 21, BULLDOZE
	dbw 25, RAGE
	dbw 29, BONE_CLUB
	dbw 31, BONEMERANG
	dbw 33, FALSE_SWIPE
	dbw 37, THRASH
	dbw 41, EARTHQUAKE
	dbw 46, TAKE_DOWN
	end_learnset

MarowakEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, MUD_SLAP
	dbw 1, GROWL
	dbw 5, TAIL_WHIP
	dbw 9, FOCUS_ENERGY
	dbw 13, HEADBUTT
	dbw 17, MAGNITUDE
	dbw 21, BULLDOZE
	dbw 25, RAGE
	dbw 32, BONE_CLUB
	dbw 34, BONEMERANG
	dbw 36, FALSE_SWIPE
	dbw 41, THRASH
	dbw 46, EARTHQUAKE
	dbw 52, TAKE_DOWN
	end_learnset

HitmonleeEvosAttacks:
	end_evolutions
	dbw 1, DOUBLE_KICK
	dbw 1, BULK_UP
	dbw 1, PURSUIT
	dbw 1, LOW_KICK
	dbw 19, DOUBLE_KICK
	dbw 23, BULK_UP
	dbw 26, LOCK_ON
	dbw 29, FOCUS_ENERGY
	dbw 32, MEGA_KICK
	dbw 35, FORESIGHT
	dbw 38, LOW_KICK
	dbw 43, ENDURE
	dbw 46, HI_JUMP_KICK
	dbw 49, REVERSAL
	dbw 53, FOCUS_BLAST
	dbw 57, CLOSE_COMBAT
	end_learnset

HitmonchanEvosAttacks:
	end_evolutions
	dbw 1, GROWTH_PUNCH
	dbw 1, BULK_UP
	dbw 1, PURSUIT
	dbw 19, GROWTH_PUNCH
	dbw 23, BULK_UP
	dbw 26, MACH_PUNCH
	dbw 29, THUNDERPUNCH
	dbw 32, ICE_PUNCH
	dbw 35, FIRE_PUNCH
	dbw 37, PURSUIT
	dbw 43, MEGA_PUNCH
	dbw 46, PROTECT
	dbw 49, DRAIN_PUNCH
	dbw 53, FOCUS_BLAST
	dbw 57, CLOSE_COMBAT
	end_learnset

LickitungEvosAttacks:
	dbww EVOLVE_MOVE, ROLLOUT, LICKILICKY
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LICK
	dbw 1, DEFENSE_CURL
	dbw 7, ROLLOUT
	dbw 12, SUPERSONIC
	dbw 15, WRAP
	dbw 19, DISABLE
	dbw 23, HEADBUTT
	dbw 27, SCREECH
	dbw 30, STOMP
	dbw 33, ZEN_HEADBUTT
	dbw 37, SLAM
	dbw 42, BELLY_DRUM
	dbw 46, BODY_SLAM
	dbw 50, GIGA_IMPACT
	dbw 53, POWER_WHIP
	end_learnset

KoffingEvosAttacks:
	dbbw EVOLVE_LEVEL, 35, WEEZING
	dbbw EVOLVE_ITEM, SUN_STONE, WEEZING_GALARIAN
	end_evolutions
	dbw 1, TACKLE
	dbw 4, SMOG
	dbw 7, SMOKESCREEN
	dbw 12, THIEF
	dbw 17, WILL_O_WISP
	dbw 21, SLUDGE
	dbw 25, HAZE
	dbw 30, SLUDGE_BOMB
	dbw 33, TOXIC_SPIKES
	dbw 36, DESTINY_BOND
	dbw 41, EXPLOSION
	dbw 45, GUNK_SHOT
	end_learnset

WeezingEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 4, SMOG
	dbw 7, SMOKESCREEN
	dbw 12, THIEF
	dbw 17, WILL_O_WISP
	dbw 21, SLUDGE
	dbw 25, HAZE
	dbw 30, SLUDGE_BOMB
	dbw 35, TOXIC_SPIKES
	dbw 38, DESTINY_BOND
	dbw 44, EXPLOSION
	dbw 51, GUNK_SHOT
	dbw 57, HEAT_WAVE
	end_learnset

RhyhornEvosAttacks:
	dbbw EVOLVE_LEVEL, 42, RHYDON
	end_evolutions
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 6, HORN_ATTACK
	dbw 10, ROCK_THROW
	dbw 14, MAGNITUDE
	dbw 18, FURY_STRIKES
	dbw 22, STOMP
	dbw 26, SCARY_FACE
	dbw 30, BULLDOZE
	dbw 34, ROCK_TOMB
	dbw 38, TAKE_DOWN
	dbw 44, ROCK_SLIDE
	dbw 50, EARTHQUAKE
	end_learnset

RhydonEvosAttacks:
	dbww EVOLVE_MOVE, ROCK_BLAST, RHYPERIOR
	end_evolutions
	dbw 1, ROCK_BLAST
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 6, HORN_ATTACK
	dbw 10, ROCK_THROW
	dbw 14, MAGNITUDE
	dbw 18, FURY_STRIKES
	dbw 22, STOMP
	dbw 26, SCARY_FACE
	dbw 30, BULLDOZE
	dbw 34, ROCK_TOMB
	dbw 38, TAKE_DOWN
	dbw 48, ROCK_SLIDE
	dbw 54, EARTHQUAKE
	dbw 58, MEGAHORN
	dbw 63, STONE_EDGE
	end_learnset

ChanseyEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, BLISSEY
	end_evolutions
	dbw 1, TACKLE
	dbw 4, GROWL
	dbw 7, TAIL_WHIP
	dbw 10, DISARM_VOICE
	dbw 13, FRESH_SNACK
	dbw 17, DOUBLESLAP
	dbw 23, MINIMIZE
	dbw 29, SING
	dbw 34, BODY_SLAM
	dbw 38, DAZZLINGLEAM
	dbw 43, DEFENSE_CURL
	dbw 49, LIGHT_SCREEN
	dbw 57, GIGA_IMPACT
	end_learnset

TangelaEvosAttacks:
	dbww EVOLVE_MOVE, ANCIENTPOWER, TANGROWTH
	end_evolutions
	dbw 1, CONSTRICT
	dbw 4, SLEEP_POWDER
	dbw 7, ABSORB
	dbw 10, WRAP
	dbw 13, POISONPOWDER
	dbw 15, VINE_WHIP
	dbw 18, GROWTH
	dbw 21, MEGA_DRAIN
	dbw 24, STUN_SPORE
	dbw 27, HEALINGLIGHT
	dbw 28, KNOCK_OFF
	dbw 30, SLAM
	dbw 33, GIGA_DRAIN
	dbw 37, ANCIENTPOWER
	dbw 40, BODY_SLAM
	dbw 45, ENERGY_BALL
	dbw 49, POWER_WHIP
	end_learnset

KangaskhanEvosAttacks:
	end_evolutions
	dbw 1, DIZZY_PUNCH
	dbw 1, LEER
	dbw 7, LOW_KICK
	dbw 11, BITE
	dbw 15, HEADBUTT
	dbw 19, DOUBLE_KICK
	dbw 23, RAGE
	dbw 27, TAKE_DOWN
	dbw 31, MACH_PUNCH
	dbw 35, ENDURE
	dbw 38, CRUNCH
	dbw 42, OUTRAGE
	dbw 46, MEGA_PUNCH
	dbw 48, SUCKER_PUNCH
	dbw 50, REVERSAL
	end_learnset

HorseaEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, SEADRA
	end_evolutions
	dbw 1, WATER_GUN
	dbw 4, SMOKESCREEN
	dbw 7, LEER
	dbw 10, AQUA_JET
	dbw 14, TWISTER
	dbw 18, FOCUS_ENERGY
	dbw 22, BUBBLEBEAM
	dbw 26, DRAGONBREATH
	dbw 30, WATER_PULSE
	dbw 34, AGILITY
	dbw 38, RAIN_DANCE
	dbw 42, HYDRO_PUMP
	dbw 45, DRAGON_DANCE
	dbw 48, DRAGON_PULSE
	end_learnset

SeadraEvosAttacks:
	dbbw EVOLVE_ITEM, DRAGON_SCALE, KINGDRA
	end_evolutions
	dbw 1, WATER_GUN
	dbw 4, SMOKESCREEN
	dbw 7, LEER
	dbw 10, AQUA_JET
	dbw 14, TWISTER
	dbw 18, FOCUS_ENERGY
	dbw 22, BUBBLEBEAM
	dbw 26, DRAGONBREATH
	dbw 30, WATER_PULSE
	dbw 36, AGILITY
	dbw 40, RAIN_DANCE
	dbw 45, HYDRO_PUMP
	dbw 48, DRAGON_DANCE
	dbw 51, DRAGON_PULSE
	end_learnset

GoldeenEvosAttacks:
	dbbw EVOLVE_LEVEL, 33, SEAKING
	end_evolutions
	dbw 1, PECK
	dbw 1, TAIL_WHIP
	dbw 5, SUPERSONIC
	dbw 10, WATER_GUN
	dbw 15, HORN_ATTACK
	dbw 20, REVERSAL
	dbw 25, WATER_PULSE
	dbw 29, FURY_STRIKES
	dbw 38, WATERFALL
	dbw 43, BODY_SLAM
	dbw 48, MEGAHORN
	dbw 52, AGILITY
	end_learnset

SeakingEvosAttacks:
	end_evolutions
	dbw 1, PECK
	dbw 1, TAIL_WHIP
	dbw 5, SUPERSONIC
	dbw 10, WATER_GUN
	dbw 15, HORN_ATTACK
	dbw 20, REVERSAL
	dbw 25, WATER_PULSE
	dbw 29, FURY_STRIKES
	dbw 32, POISON_JAB
	dbw 41, WATERFALL
	dbw 49, BODY_SLAM
	dbw 54, MEGAHORN
	dbw 61, AGILITY
	end_learnset

StaryuEvosAttacks:
	dbbw EVOLVE_ITEM, WATER_STONE, STARMIE
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HARDEN
	dbw 7, WATER_GUN
	dbw 12, RAPID_SPIN
	dbw 15, SWIFT
	dbw 18, BUBBLEBEAM
	dbw 21, CONFUSE_RAY
	dbw 24, RECOVER
	dbw 27, MINIMIZE
	dbw 30, REFLECT
	dbw 34, DAZZLINGLEAM
	dbw 37, LIGHT_SCREEN
	dbw 39, POWER_GEM
	dbw 41, PSYCHIC_M
	dbw 45, HYDRO_PUMP
	end_learnset

StarmieEvosAttacks:
	end_evolutions
	dbw 1, RAPID_SPIN
	dbw 1, RECOVER
	dbw 1, PSYBEAM
	dbw 1, BUBBLEBEAM
	dbw 40, POWER_GEM
	dbw 44, LIGHT_SCREEN
	dbw 50, TRI_ATTACK
	end_learnset

MrMimeEvosAttacks:
	end_evolutions
	dbw 1, BARRIER
	dbw 1, CONFUSION
	dbw 10, DISARM_VOICE
	dbw 14, SUBSTITUTE
	dbw 18, DOUBLESLAP
	dbw 21, LIGHT_SCREEN
	dbw 21, REFLECT
	dbw 25, DRAIN_KISS
	dbw 30, ENCORE
	dbw 34, PSYBEAM
	dbw 38, DAZZLINGLEAM
	dbw 42, ZEN_HEADBUTT
	dbw 46, BATON_PASS
	dbw 50, SAFEGUARD
	dbw 54, MOONBLAST
	dbw 58, PSYCHIC_M
	end_learnset

ScytherEvosAttacks:
	dbbw EVOLVE_ITEM, METAL_COAT, SCIZOR
	dbbw EVOLVE_ITEM, HARD_STONE, KLEAVOR
	end_evolutions
	dbw 1, QUICK_ATTACK
	dbw 1, LEER
	dbw 5, FOCUS_ENERGY
	dbw 9, PURSUIT
	dbw 12, FALSE_SWIPE
	dbw 16, WING_ATTACK
	dbw 20, AGILITY
	dbw 24, BUG_BITE
	dbw 28, AERIAL_ACE
	dbw 32, SLASH
	dbw 34, PSYCHO_CUT
	dbw 36, NIGHT_SLASH
	dbw 40, SWORDS_DANCE
	dbw 44, DOUBLE_TEAM
	dbw 48, AIR_SLASH
	dbw 52, X_SCISSOR
	dbw 56, CLOSE_COMBAT
	end_learnset

JynxEvosAttacks:
	end_evolutions
	dbw 1, PETAL_DANCE
	dbw 1, TACKLE
	dbw 1, LICK
	dbw 1, CONFUSION
	dbw 6, SING
	dbw 9, SCREECH
	dbw 13, POWDER_SNOW
	dbw 16, DOUBLESLAP
	dbw 19, ICY_WIND
	dbw 22, METRONOME
	dbw 25, DRAIN_KISS
	dbw 28, ICE_PUNCH
	dbw 31, MEAN_LOOK
	dbw 34, PSYBEAM
	dbw 37, BODY_SLAM
	dbw 40, HAIL
	dbw 44, HYPER_VOICE
	dbw 48, NASTY_PLOT
	dbw 52, PSYCHIC_M
	dbw 56, BLIZZARD
	dbw 60, PERISH_SONG
	end_learnset

ElectabuzzEvosAttacks:
	dbbw EVOLVE_ITEM, THUNDERSTONE, ELECTIVIRE
	end_evolutions
	dbw 1, QUICK_ATTACK
	dbw 1, LEER
	dbw 1, THUNDERSHOCK
	dbw 6, DOUBLE_KICK
	dbw 9, THUNDER_WAVE		
	dbw 12, LOW_KICK
	dbw 15, SWIFT
	dbw 18, MACH_PUNCH
	dbw 21, SPARK
	dbw 24, GROWTH_PUNCH
	dbw 27, LIGHT_SCREEN
	dbw 30, THUNDERPUNCH
	dbw 33, VITAL_THROW
	dbw 36, CHARGE_BEAM
	dbw 39, SCREECH
	dbw 42, CROSS_CHOP
	dbw 45, THUNDERBOLT
	dbw 48, FOCUS_BLAST
	dbw 51, THUNDER
	dbw 54, WILD_CHARGE
	end_learnset

MagmarEvosAttacks:
	dbbw EVOLVE_ITEM, FIRE_STONE, MAGMORTAR
	end_evolutions
	dbw 1, EMBER
	dbw 1, LEER
	dbw 6, SMOG
	dbw 9, SMOKESCREEN
	dbw 12, ACID
	dbw 15, PURSUIT
	dbw 18, FIRE_SPIN
	dbw 21, SLUDGE
	dbw 24, FLAME_WHEEL
	dbw 27, CONFUSE_RAY
	dbw 30, FIRE_PUNCH
	dbw 33, FEINT_ATTACK
	dbw 36, POISON_JAB 
	dbw 39, FLAME_CHARGE
	dbw 42, SUNNY_DAY
	dbw 45, FLAMETHROWER
	dbw 48, GUNK_SHOT
	dbw 51, FIRE_BLAST
	end_learnset

PinsirEvosAttacks:
	end_evolutions
	dbw 1, FOCUS_ENERGY
	dbw 1, TACKLE
	dbw 4, WRAP
	dbw 8, BUG_BITE
	dbw 12, SEISMIC_TOSS
	dbw 15, HARDEN
	dbw 18, RAGE
	dbw 21, ROCK_THROW
	dbw 24, VITAL_THROW
	dbw 28, X_SCISSOR
	dbw 33, FEINT_ATTACK
	dbw 38, FOCUS_BLAST
	dbw 44, MEGAHORN
	dbw 50, SWORDS_DANCE
	dbw 56, CLOSE_COMBAT
	end_learnset

TaurosEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 4, TAIL_WHIP
	dbw 7, RAGE
	dbw 10, HORN_ATTACK
	dbw 13, SCARY_FACE
	dbw 17, PURSUIT
	dbw 20, QUICK_ATTACK
	dbw 24, REST
	dbw 28, FOCUS_ENERGY
	dbw 33, SWAGGER
	dbw 38, ZEN_HEADBUTT
	dbw 41, THRASH
	dbw 45, TAKE_DOWN
	dbw 50, MEGAHORN
	dbw 54, GIGA_IMPACT
	dbw 58, OUTRAGE
	dbw 62, DOUBLE_EDGE
	end_learnset

MagikarpEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, GYARADOS
	end_evolutions
	dbw 1, SPLASH
	dbw 10, TACKLE
	dbw 30, REVERSAL
	end_learnset

GyaradosEvosAttacks:
	end_evolutions
	dbw 1, WATERFALL
	dbw 1, THRASH
	dbw 1, BITE
	dbw 22, LEER
	dbw 25, WATER_PULSE
	dbw 27, DRAGON_RAGE
	dbw 30, GUST
	dbw 33, TWISTER
	dbw 36, AQUA_TAIL
	dbw 39, SCARY_FACE
	dbw 42, RAIN_DANCE
	dbw 45, CRUNCH
	dbw 47, DRAGON_DANCE
	dbw 48, DRAGON_PULSE
	dbw 51, HYPER_BEAM
	dbw 54, HYDRO_PUMP
	dbw 57, HURRICANE
	dbw 60, OUTRAGE
	end_learnset

LaprasEvosAttacks:
	end_evolutions
	dbw 1, ANCIENTPOWER
	dbw 1, WATER_GUN
	dbw 1, GROWL
	dbw 1, SING
	dbw 4, BITE
	dbw 8, MIST
	dbw 10, ICE_SHARD
	dbw 12, ICY_WIND
	dbw 16, BODY_SLAM
	dbw 20, CONFUSE_RAY
	dbw 24, WATER_PULSE
	dbw 28, FUTURE_SIGHT
	dbw 30, PERISH_SONG
	dbw 32, ICE_BEAM
	dbw 36, RAIN_DANCE
	dbw 40, SAFEGUARD
	dbw 44, HYDRO_PUMP
	dbw 48, DRAGON_PULSE
	dbw 52, BLIZZARD
	end_learnset

DittoEvosAttacks:
	end_evolutions
	dbw 1, TRANSFORM
	end_learnset

EeveeEvosAttacks:
	dbbw EVOLVE_ITEM, WATER_STONE, VAPOREON
	dbbw EVOLVE_ITEM, THUNDERSTONE, JOLTEON
	dbbw EVOLVE_ITEM, FIRE_STONE, FLAREON
	dbbw EVOLVE_ITEM, SUN_STONE, ESPEON
	dbbw EVOLVE_ITEM, MOON_STONE, UMBREON
	dbbw EVOLVE_ITEM, LEAF_STONE, LEAFEON
	dbbw EVOLVE_ITEM, ICE_STONE, GLACEON
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, SYLVEON
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 1, TAIL_WHIP
	dbw 4, SAND_ATTACK
	dbw 7, DOUBLE_KICK
	dbw 10, SWIFT
	dbw 13, QUICK_ATTACK
	dbw 16, MUD_SLAP
	dbw 20, BITE
	dbw 23, CHARM
	dbw 27, BODY_SLAM
	dbw 31, SLAM
	dbw 34, BATON_PASS
	dbw 38, TAKE_DOWN
	dbw 42, REVERSAL
	dbw 45, DOUBLE_EDGE
	end_learnset

VaporeonEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 1, TAIL_WHIP
	dbw 4, SAND_ATTACK
	dbw 7, DOUBLE_KICK
	dbw 10, SWIFT
	dbw 13, QUICK_ATTACK
	dbw 16, WATER_GUN
	dbw 20, AURORA_BEAM
	dbw 25, RECOVER
	dbw 30, AQUA_TAIL
	dbw 36, HAZE
	dbw 42, BUBBLEBEAM
	dbw 47, BARRIER
	dbw 52, HYDRO_PUMP
	end_learnset

JolteonEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 1, TAIL_WHIP
	dbw 4, SAND_ATTACK
	dbw 7, DOUBLE_KICK
	dbw 10, SWIFT
	dbw 13, QUICK_ATTACK
	dbw 16, THUNDERSHOCK
	dbw 20, LIGHT_SCREEN
	dbw 25, PIN_MISSILE
	dbw 30, CHARGE_BEAM
	dbw 36, AGILITY
	dbw 42, THUNDER_WAVE
	dbw 47, THUNDERBOLT
	dbw 52, THUNDER
	end_learnset

FlareonEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 1, TAIL_WHIP
	dbw 4, SAND_ATTACK
	dbw 7, DOUBLE_KICK
	dbw 10, SWIFT
	dbw 13, QUICK_ATTACK
	dbw 16, EMBER
	dbw 20, FIRE_SPIN
	dbw 25, BITE
	dbw 30, FLAME_CHARGE
	dbw 36, SMOG
	dbw 42, FLAMETHROWER
	dbw 47, SLAM
	dbw 52, FIRE_BLAST
	dbw 57, FLARE_BLITZ
	end_learnset

PorygonEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, PORYGON2
	end_evolutions
	dbw 1, FLASH_CANNON
	dbw 1, CONVERSION
	dbw 1, TACKLE
	dbw 6, THUNDERSHOCK
	dbw 10, CONFUSION
	dbw 14, AGILITY
	dbw 17, RECOVER
	dbw 21, CHARGE_BEAM
	dbw 25, PSYBEAM
	dbw 28, BARRIER
	dbw 31, SIGNAL_BEAM
	dbw 35, AURORA_BEAM
	dbw 38, THUNDERBOLT
	dbw 41, TRI_ATTACK
	dbw 45, LOCK_ON
	dbw 50, ZAP_CANNON
	end_learnset

OmanyteEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, OMASTAR
	end_evolutions
	dbw 1, CONSTRICT
	dbw 1, HARDEN
	dbw 4, WATER_GUN
	dbw 8, MUD_SLAP
	dbw 12, LEER
	dbw 16, ROCK_THROW
	dbw 20, BITE
	dbw 24, BUBBLEBEAM
	dbw 28, ROCK_BLAST
	dbw 32, ROLLOUT
	dbw 36, PROTECT
	dbw 41, ANCIENTPOWER
	dbw 43, POWER_GEM
	dbw 45, HYDRO_PUMP
	dbw 49, STONE_EDGE
	end_learnset

OmastarEvosAttacks:
	end_evolutions
	dbw 1, CONSTRICT
	dbw 1, HARDEN
	dbw 4, WATER_GUN
	dbw 8, MUD_SLAP
	dbw 12, LEER
	dbw 16, ROCK_THROW
	dbw 20, BITE
	dbw 24, BUBBLEBEAM
	dbw 28, ROCK_BLAST
	dbw 32, ROLLOUT
	dbw 36, PROTECT 
	dbw 39, ICICLE_SPEAR
	dbw 44, ANCIENTPOWER
	dbw 48, POWER_GEM
	dbw 51, HYDRO_PUMP
	dbw 54, EARTH_POWER
	dbw 57, STONE_EDGE
	dbw 61, CRUNCH
	end_learnset

KabutoEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, KABUTOPS
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, HARDEN
	dbw 4, ABSORB
	dbw 8, MUD_SLAP
	dbw 12, LEER
	dbw 16, ROCK_THROW
	dbw 20, ENDURE
	dbw 24, METAL_CLAW
	dbw 28, ROCK_BLAST
	dbw 32, AQUA_JET
	dbw 36, MEGA_DRAIN
	dbw 41, SCREECH
	dbw 45, ANCIENTPOWER
	dbw 49, GIGA_DRAIN
	dbw 53, STONE_EDGE
	end_learnset

KabutopsEvosAttacks:
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, HARDEN
	dbw 4, ABSORB
	dbw 8, MUD_SLAP
	dbw 12, LEER
	dbw 16, ROCK_THROW
	dbw 20, ENDURE
	dbw 24, METAL_CLAW
	dbw 28, ROCK_BLAST
	dbw 32, AQUA_JET
	dbw 36, MEGA_DRAIN
	dbw 39, SLASH
	dbw 45, SCREECH
	dbw 49, ANCIENTPOWER
	dbw 53, GIGA_DRAIN
	dbw 57, STONE_EDGE
	dbw 61, NIGHT_SLASH
	end_learnset

AerodactylEvosAttacks:
	end_evolutions
	dbw 1, DRAGONBREATH
	dbw 1, DRAGON_RAGE
	dbw 5, AGILITY
	dbw 10, BITE
	dbw 15, ROCK_THROW
	dbw 20, SUPERSONIC
	dbw 25, WING_ATTACK
	dbw 30, ROCK_SLIDE
	dbw 36, SCARY_FACE
	dbw 42, TAKE_DOWN
	dbw 45, DUAL_WINGBEAT
	dbw 48, ANCIENTPOWER 
	dbw 54, IRON_BASH
	dbw 59, HYPER_BEAM
	dbw 64, STONE_EDGE
	end_learnset

SnorlaxEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 4, DEFENSE_CURL
	dbw 8, AMNESIA
	dbw 12, LICK
	dbw 17, RAGE
	dbw 21, TAKE_DOWN
	dbw 25, ROLLOUT
	dbw 29, HEADBUTT
	dbw 32, REST
	dbw 34, SNORE
	dbw 37, BODY_SLAM
	dbw 41, BELLY_DRUM
	dbw 46, ZEN_HEADBUTT
	dbw 50, OUTRAGE
	dbw 57, CRUNCH
	dbw 62, GIGA_IMPACT
	end_learnset

ArticunoEvosAttacks:
	end_evolutions
	dbw 1, GUST
	dbw 1, POWDER_SNOW
	dbw 9, MIST
	dbw 14, SAFEGUARD
	dbw 19, AERIAL_ACE
	dbw 24, ICY_WIND
	dbw 29, AGILITY
	dbw 34, LOCK_ON
	dbw 39, AURORA_BEAM
	dbw 44, WING_ATTACK
	dbw 49, ICICLE_SPEAR
	dbw 54, AIR_SLASH
	dbw 59, ICE_BEAM
	dbw 64, REFLECT
	dbw 69, ACROBATICS
	dbw 74, BLIZZARD
	dbw 79, HAIL
	dbw 85, ROOST
	dbw 90, AEROBLAST
	end_learnset

ZapdosEvosAttacks:
	end_evolutions
	dbw 1, PECK
	dbw 1, THUNDERSHOCK
	dbw 9, THUNDER_WAVE
	dbw 14, SAFEGUARD
	dbw 19, AERIAL_ACE
	dbw 24, SPARK
	dbw 29, AGILITY
	dbw 34, PROTECT
	dbw 39, CHARGE_BEAM
	dbw 44, WING_ATTACK
	dbw 49, DRILL_PECK
	dbw 54, AIR_SLASH
	dbw 59, THUNDERBOLT
	dbw 64, LIGHT_SCREEN
	dbw 69, ACROBATICS
	dbw 74, THUNDER
	dbw 79, RAIN_DANCE
	dbw 85, ROOST
	dbw 90, AEROBLAST
	end_learnset

MoltresEvosAttacks:
	end_evolutions
	dbw 1, GUST
	dbw 1, EMBER
	dbw 9, WILL_O_WISP
	dbw 14, SAFEGUARD
	dbw 19, AERIAL_ACE
	dbw 24, FIRE_SPIN
	dbw 29, AGILITY
	dbw 34, ENDURE
	dbw 39, FLAME_WHEEL
	dbw 44, WING_ATTACK
	dbw 49, HEAT_WAVE
	dbw 54, AIR_SLASH
	dbw 59, FLAMETHROWER
	dbw 64, NASTY_PLOT
	dbw 69, ACROBATICS
	dbw 74, FIRE_BLAST
	dbw 79, SUNNY_DAY
	dbw 85, ROOST
	dbw 90, AEROBLAST
	end_learnset

DratiniEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, DRAGONAIR
	end_evolutions
	dbw 1, WRAP
	dbw 1, LEER
	dbw 7, THUNDER_WAVE
	dbw 12, TWISTER
	dbw 16, AQUA_JET
	dbw 21, DRAGON_RAGE
	dbw 23, BREAK_SWIPE
	dbw 25, SLAM
	dbw 29, AQUA_TAIL
	dbw 33, AGILITY
	dbw 37, SAFEGUARD
	dbw 43, DRAGON_PULSE
	dbw 49, HYPER_BEAM
	dbw 51, DRAGON_DANCE
	dbw 55, OUTRAGE
	end_learnset

DragonairEvosAttacks:
	dbbw EVOLVE_LEVEL, 55, DRAGONITE
	end_evolutions
	dbw 1, WRAP
	dbw 1, LEER
	dbw 7, THUNDER_WAVE
	dbw 12, TWISTER
	dbw 16, AQUA_JET
	dbw 21, DRAGON_RAGE
	dbw 23, BREAK_SWIPE
	dbw 25, SLAM
	dbw 29, AQUA_TAIL
	dbw 36, AGILITY
	dbw 41, SAFEGUARD
	dbw 47, DRAGON_PULSE
	dbw 53, HYPER_BEAM
	dbw 57, DRAGON_DANCE
	dbw 60, OUTRAGE
	end_learnset

DragoniteEvosAttacks:
	end_evolutions
	dbw 1, WRAP
	dbw 1, LEER
	dbw 7, THUNDER_WAVE
	dbw 12, TWISTER
	dbw 16, AQUA_JET
	dbw 21, DRAGON_RAGE
	dbw 23, BREAK_SWIPE
	dbw 25, SLAM
	dbw 29, AQUA_TAIL
	dbw 36, AGILITY
	dbw 41, SAFEGUARD
	dbw 47, DRAGON_PULSE
	dbw 53, HYPER_BEAM
	dbw 54, AERIAL_ACE
	dbw 56, DUAL_WINGBEAT
	dbw 58, DRAGON_DANCE
	dbw 61, DRAGON_CLAW
	dbw 65, HURRICANE
	dbw 67, DRAGON_RUSH
	dbw 70, OUTRAGE
	end_learnset

MewtwoEvosAttacks:
	end_evolutions
	dbw 1, CONFUSION
	dbw 1, DISABLE
	dbw 11, BARRIER
	dbw 22, SWIFT
	dbw 33, CALM_MIND
	dbw 44, FUTURE_SIGHT
	dbw 50, PSYCHO_CUT
	dbw 55, MIST
	dbw 60, AURA_SPHERE
	dbw 66, PSYCHIC_M
	dbw 77, AMNESIA
	dbw 88, RECOVER
	dbw 99, SAFEGUARD
	end_learnset

MewEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, CONFUSION
	dbw 10, TRANSFORM
	dbw 20, MEGA_PUNCH
	dbw 30, METRONOME
	dbw 40, PSYCHIC_M
	dbw 50, ANCIENTPOWER
	dbw 60, FUTURE_SIGHT
	dbw 70, NASTY_PLOT
	dbw 80, AURA_SPHERE
	end_learnset

; The learnsets from here on are in the second bank.
REDEF LEARNSETS EQUS "Learnsets 2"
DEF LEARNSET_FLAG = 1 << 15

ChikoritaEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, BAYLEEF
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 6, RAZOR_LEAF
	dbw 9, POISONPOWDER
	dbw 12, HEALINGLIGHT
	dbw 15, SLEEP_POWDER
	dbw 17, REFLECT
	dbw 20, DISARM_VOICE
	dbw 24, ENERGY_BALL
	dbw 28, ANCIENTPOWER
	dbw 31, LIGHT_SCREEN
	dbw 34, BODY_SLAM
	dbw 39, SAFEGUARD
	dbw 42, GIGA_DRAIN
	dbw 45, OUTRAGE
	dbw 48, SOLARBEAM
	dbw 51, MOONBLAST
	end_learnset

BayleefEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, MEGANIUM
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 6, RAZOR_LEAF
	dbw 9, POISONPOWDER
	dbw 12, HEALINGLIGHT
	dbw 15, SLEEP_POWDER
	dbw 18, REFLECT
	dbw 22, DISARM_VOICE
	dbw 26, ENERGY_BALL
	dbw 30, ANCIENTPOWER
	dbw 36, LIGHT_SCREEN
	dbw 40, BODY_SLAM
	dbw 43, SAFEGUARD
	dbw 47, GIGA_DRAIN
	dbw 51, OUTRAGE
	dbw 55, SOLARBEAM
	dbw 59, MOONBLAST
	end_learnset

MeganiumEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 6, RAZOR_LEAF
	dbw 9, POISONPOWDER
	dbw 12, HEALINGLIGHT
	dbw 15, SLEEP_POWDER
	dbw 18, REFLECT
	dbw 22, DISARM_VOICE
	dbw 26, ENERGY_BALL
	dbw 30, ANCIENTPOWER
	dbw 31, DRAGONBREATH
	dbw 37, LIGHT_SCREEN
	dbw 43, BODY_SLAM
	dbw 45, SAFEGUARD
	dbw 47, EARTH_POWER
	dbw 49, GIGA_DRAIN
	dbw 53, OUTRAGE
	dbw 57, SOLARBEAM
	dbw 62, MOONBLAST
	end_learnset

CyndaquilEvosAttacks:
	dbbw EVOLVE_LEVEL, 14, QUILAVA
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LEER
	dbw 6, EMBER
	dbw 10, SMOKESCREEN
	dbw 13, QUICK_ATTACK
	dbw 16, DEFENSE_CURL
	dbw 19, FLAME_WHEEL
	dbw 23, SWIFT
	dbw 27, FLAME_CHARGE
	dbw 31, DIG
	dbw 37, REVERSAL
	dbw 40, FLAMETHROWER
	dbw 46, ROLLOUT
	dbw 49, TAKE_DOWN
	dbw 55, EARTHQUAKE
	dbw 58, FIRE_BLAST
	end_learnset

QuilavaEvosAttacks:
	dbbw EVOLVE_LEVEL, 36, TYPHLOSION
	dbbw EVOLVE_ITEM, SUN_STONE, TYPHLOSION_HISUIAN
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LEER
	dbw 6, EMBER
	dbw 10, SMOKESCREEN
	dbw 13, QUICK_ATTACK
	dbw 18, DEFENSE_CURL
	dbw 22, FLAME_WHEEL
	dbw 26, SWIFT
	dbw 30, FLAME_CHARGE
	dbw 34, DIG
	dbw 38, REVERSAL
	dbw 42, FLAMETHROWER
	dbw 46, ROLLOUT
	dbw 50, TAKE_DOWN
	dbw 54, EARTHQUAKE
	dbw 59, FIRE_BLAST
	end_learnset

TyphlosionEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LEER
	dbw 6, EMBER
	dbw 10, SMOKESCREEN
	dbw 13, QUICK_ATTACK
	dbw 18, DEFENSE_CURL
	dbw 22, FLAME_WHEEL
	dbw 26, SWIFT
	dbw 30, FLAME_CHARGE
	dbw 34, DIG
	dbw 35, SHADOW_BALL
	dbw 40, REVERSAL
	dbw 47, FLAMETHROWER
	dbw 51, ROLLOUT
	dbw 54, TAKE_DOWN
	dbw 58, EARTHQUAKE
	dbw 62, FIRE_BLAST
	end_learnset

TotodileEvosAttacks:
	dbbw EVOLVE_LEVEL, 18, CROCONAW
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 6, WATER_GUN
	dbw 9, RAGE
	dbw 12, BITE
	dbw 15, SCARY_FACE
	dbw 19, METAL_CLAW
	dbw 22, REVERSAL
	dbw 25, SCALD
	dbw 28, CRUNCH
	dbw 34, ANCIENTPOWER
	dbw 37, SLASH
	dbw 41, SCREECH
	dbw 44, AQUA_TAIL
	dbw 48, THRASH
	dbw 52, DRAGON_PULSE
	dbw 56, HYDRO_PUMP
	end_learnset

CroconawEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, FERALIGATR
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 6, WATER_GUN
	dbw 9, RAGE
	dbw 12, BITE
	dbw 15, SCARY_FACE
	dbw 21, METAL_CLAW
	dbw 24, REVERSAL
	dbw 27, SCALD
	dbw 31, CRUNCH
	dbw 36, ANCIENTPOWER
	dbw 40, SLASH
	dbw 44, SCREECH
	dbw 47, AQUA_TAIL
	dbw 51, THRASH
	dbw 55, DRAGON_PULSE
	dbw 59, HYDRO_PUMP
	end_learnset

FeraligatrEvosAttacks:
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 6, WATER_GUN
	dbw 9, RAGE
	dbw 12, BITE
	dbw 15, SCARY_FACE
	dbw 21, METAL_CLAW
	dbw 24, REVERSAL
	dbw 27, SCALD
	dbw 29, NIGHT_SLASH
	dbw 34, CRUNCH
	dbw 38, ANCIENTPOWER
	dbw 43, SLASH
	dbw 46, SCREECH
	dbw 50, AQUA_TAIL
	dbw 53, THRASH
	dbw 58, DRAGON_PULSE
	dbw 62, HYDRO_PUMP
	end_learnset

SentretEvosAttacks:
	dbbw EVOLVE_LEVEL, 15, FURRET
	end_evolutions
	dbw 1, TACKLE
	dbw 4, DEFENSE_CURL
	dbw 7, QUICK_ATTACK
	dbw 10, FORESIGHT
	dbw 13, FURY_STRIKES
	dbw 16, DIZZY_PUNCH
	dbw 19, SUPER_FANG
	dbw 23, HEADBUTT
	dbw 26, REST
	dbw 30, SLAM
	dbw 34, AMNESIA
	dbw 38, SLASH
	dbw 42, BATON_PASS
	dbw 46, BODY_SLAM
	end_learnset

FurretEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 4, DEFENSE_CURL
	dbw 7, QUICK_ATTACK
	dbw 10, FORESIGHT
	dbw 13, FURY_STRIKES
	dbw 14, AGILITY
	dbw 17, DIZZY_PUNCH
	dbw 21, SUPER_FANG
	dbw 25, HEADBUTT
	dbw 28, REST
	dbw 33, SLAM
	dbw 37, AMNESIA
	dbw 41, SLASH
	dbw 46, BATON_PASS
	dbw 52, BODY_SLAM
	end_learnset

HoothootEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, NOCTOWL
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 4, FORESIGHT
	dbw 7, PECK
	dbw 10, HYPNOSIS
	dbw 13, CONFUSION
	dbw 16, GUST
	dbw 19, ZEN_HEADBUTT
	dbw 22, REFLECT
	dbw 25, TAKE_DOWN
	dbw 28, AIR_SLASH
	dbw 31, PSYCHIC_M
	dbw 34, WING_ATTACK
	dbw 36, ROOST
	dbw 38, DREAM_EATER
	dbw 42, MOONBLAST
	dbw 46, HURRICANE
	end_learnset

NoctowlEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 4, FORESIGHT
	dbw 7, PECK
	dbw 10, HYPNOSIS
	dbw 13, CONFUSION
	dbw 16, GUST
	dbw 19, ZEN_HEADBUTT
	dbw 19, NIGHT_SHADE
	dbw 25, REFLECT
	dbw 29, TAKE_DOWN
	dbw 33, AIR_SLASH
	dbw 37, PSYCHIC_M
	dbw 39, ROOST
	dbw 41, WING_ATTACK
	dbw 44, DREAM_EATER
	dbw 48, OMINOUS_WIND
	dbw 52, MOONBLAST
	dbw 56, HURRICANE
	end_learnset

LedybaEvosAttacks:
	dbbw EVOLVE_LEVEL, 18, LEDIAN
	end_evolutions
	dbw 1, TACKLE
	dbw 5, GUST
	dbw 8, SUPERSONIC
	dbw 12, DIZZY_PUNCH
	dbw 15, LIGHT_SCREEN
	dbw 15, REFLECT
	dbw 15, SAFEGUARD
	dbw 18, MACH_PUNCH	
	dbw 23, BATON_PASS
	dbw 26, SILVER_WIND
	dbw 30, SWIFT
	dbw 34, ACROBATICS
	dbw 37, BUG_BUZZ
	dbw 42, AIR_SLASH
	end_learnset

LedianEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 5, GUST
	dbw 8, SUPERSONIC
	dbw 12, DIZZY_PUNCH
	dbw 15, LIGHT_SCREEN
	dbw 15, REFLECT
	dbw 15, SAFEGUARD
	dbw 17, NASTY_PLOT
	dbw 18, MACH_PUNCH
	dbw 25, BATON_PASS
	dbw 28, MEGA_PUNCH
	dbw 32, SILVER_WIND
	dbw 36, SWIFT
	dbw 40, ACROBATICS
	dbw 44, BUG_BUZZ
	dbw 48, AIR_SLASH
	end_learnset

SpinarakEvosAttacks:
	dbbw EVOLVE_LEVEL, 22, ARIADOS
	end_evolutions
	dbw 1, POISON_STING
	dbw 1, STRING_SHOT
	dbw 4, SCARY_FACE
	dbw 7, CONSTRICT
	dbw 10, LEECH_LIFE
	dbw 13, GROWTH
	dbw 16, PURSUIT
	dbw 19, NIGHT_SHADE
	dbw 23, FURY_STRIKES
	dbw 26, BUG_BITE
	dbw 27, SUCKER_PUNCH
	dbw 29, AGILITY
	dbw 32, FEINT_ATTACK
	dbw 35, POISON_JAB
	dbw 38, X_SCISSOR
	dbw 41, PSYCHIC_M
	dbw 44, NIGHT_SLASH
	end_learnset

AriadosEvosAttacks:
	end_evolutions
	dbw 1, POISON_STING
	dbw 1, STRING_SHOT
	dbw 4, SCARY_FACE
	dbw 7, CONSTRICT
	dbw 10, LEECH_LIFE
	dbw 13, GROWTH
	dbw 16, PURSUIT
	dbw 19, NIGHT_SHADE
	dbw 21, SWORDS_DANCE
	dbw 25, FURY_STRIKES
	dbw 29, BUG_BITE
	dbw 31, SUCKER_PUNCH
	dbw 32, AGILITY
	dbw 36, FEINT_ATTACK
	dbw 40, POISON_JAB
	dbw 45, X_SCISSOR
	dbw 50, PSYCHIC_M
	dbw 55, NIGHT_SLASH
	end_learnset

CrobatEvosAttacks:
	end_evolutions
	dbw 1, X_SCISSOR
	dbw 1, SCREECH
	dbw 1, LEECH_LIFE
	dbw 4, SUPERSONIC
	dbw 8, GUST
	dbw 12, BITE
	dbw 16, SLUDGE
	dbw 20, CONFUSE_RAY
	dbw 23, CROSS_POISON
	dbw 26, WING_ATTACK
	dbw 31, MEAN_LOOK
	dbw 37, AIR_SLASH
	dbw 42, ACROBATICS
	dbw 48, HAZE
	dbw 52, SLUDGE_BOMB
	dbw 57, BRAVE_BIRD
	end_learnset

ChinchouEvosAttacks:
	dbbw EVOLVE_LEVEL, 27, LANTURN
	end_evolutions
	dbw 1, WATER_GUN
	dbw 1, SUPERSONIC
	dbw 5, THUNDER_WAVE
	dbw 8, THUNDERSHOCK
	dbw 13, BUBBLEBEAM
	dbw 17, CONFUSE_RAY		
	dbw 20, SPARK
	dbw 23, SIGNAL_BEAM
	dbw 26, REVERSAL
	dbw 31, THUNDERBOLT
	dbw 34, RECOVER
	dbw 37, TAKE_DOWN
	dbw 40, HYDRO_PUMP
	dbw 44, LIGHT_SCREEN
	end_learnset

LanturnEvosAttacks:
	end_evolutions
	dbw 1, WATER_GUN
	dbw 1, SUPERSONIC
	dbw 5, THUNDER_WAVE
	dbw 8, THUNDERSHOCK
	dbw 13, BUBBLEBEAM
	dbw 17, CONFUSE_RAY		
	dbw 20, SPARK
	dbw 23, SIGNAL_BEAM
	dbw 26, REVERSAL
	dbw 32, THUNDERBOLT
	dbw 36, RECOVER
	dbw 40, TAKE_DOWN
	dbw 44, HYDRO_PUMP
	dbw 49, LIGHT_SCREEN
	end_learnset

PichuEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, PIKACHU
	end_evolutions
	dbw 1, THUNDERSHOCK
	dbw 1, CHARM
	dbw 6, TAIL_WHIP
	dbw 8, THUNDER_WAVE
	dbw 11, SWEET_KISS
	dbw 16, NASTY_PLOT
	end_learnset

CleffaEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, CLEFAIRY
	end_evolutions
	dbw 1, TACKLE
	dbw 1, CHARM
	dbw 4, ENCORE
	dbw 8, SING
	dbw 12, DISARM_VOICE
	dbw 13, SWEET_KISS
	dbw 16, DRAIN_KISS
	end_learnset

IgglybuffEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, JIGGLYPUFF
	end_evolutions
	dbw 1, TACKLE
	dbw 1, SING
	dbw 4, CHARM
	dbw 9, DEFENSE_CURL
	dbw 12, DISARM_VOICE
	dbw 14, SWEET_KISS
	dbw 16, DISABLE
	end_learnset

TogepiEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, TOGETIC
	end_evolutions
	dbw 1, GROWL
	dbw 1, TACKLE
	dbw 5, CHARM
	dbw 10, DISARM_VOICE
	dbw 14, SWEET_KISS
	dbw 18, DRAIN_KISS
	dbw 22, METRONOME
	dbw 26, FRESH_SNACK
	dbw 30, DAZZLINGLEAM
	dbw 34, SAFEGUARD
	dbw 38, BODY_SLAM
	dbw 42, MOONBLAST
	end_learnset

TogeticEvosAttacks:
	dbbw EVOLVE_ITEM, SUN_STONE, TOGEKISS
	end_evolutions
	dbw 1, GROWL
	dbw 1, TACKLE
	dbw 5, CHARM
	dbw 10, DISARM_VOICE
	dbw 14, SWEET_KISS
	dbw 18, DRAIN_KISS
	dbw 22, METRONOME
	dbw 26, FRESH_SNACK
	dbw 30, DAZZLINGLEAM
	dbw 35, WING_ATTACK
	dbw 40, BODY_SLAM
	dbw 45, ANCIENTPOWER
	dbw 50, MOONBLAST
	dbw 55, BATON_PASS
	end_learnset

NatuEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, XATU
	end_evolutions
	dbw 1, TELEPORT
	dbw 1, PECK
	dbw 1, LEER
	dbw 6, NIGHT_SHADE
	dbw 10, CONFUSION
	dbw 14, GUST
	dbw 17, HYPNOSIS
	dbw 20, PSYBEAM
	dbw 23, WING_ATTACK
	dbw 28, FUTURE_SIGHT
	dbw 32, CONFUSE_RAY
	dbw 34, ROOST
	dbw 36, OMINOUS_WIND
	dbw 40, PSYCHIC_M
	end_learnset

XatuEvosAttacks:
	end_evolutions
	dbw 1, TELEPORT
	dbw 1, PECK
	dbw 1, LEER
	dbw 6, NIGHT_SHADE
	dbw 10, CONFUSION
	dbw 14, GUST
	dbw 17, HYPNOSIS
	dbw 20, PSYBEAM
	dbw 23, WING_ATTACK
	dbw 24, AIR_SLASH
	dbw 32, FUTURE_SIGHT
	dbw 35, ROOST
	dbw 38, CONFUSE_RAY
	dbw 44, OMINOUS_WIND
	dbw 50, PSYCHIC_M
	end_learnset

MareepEvosAttacks:
	dbbw EVOLVE_LEVEL, 15, FLAAFFY
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 4, THUNDER_WAVE
	dbw 8, THUNDERSHOCK
	dbw 11, MUD_SLAP
	dbw 14, CHARGE_BEAM
	dbw 17, COTTON_SPORE
	dbw 21, SPARK
	dbw 26, TAKE_DOWN
	dbw 30, THUNDERBOLT
	dbw 33, SAFEGUARD
	dbw 36, DAZZLINGLEAM
	dbw 39, LIGHT_SCREEN
	dbw 42, THUNDER
	end_learnset

FlaaffyEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, AMPHAROS
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 4, THUNDER_WAVE
	dbw 8, THUNDERSHOCK
	dbw 11, MUD_SLAP
	dbw 14, CHARGE_BEAM
	dbw 18, COTTON_SPORE
	dbw 23, SPARK
	dbw 28, TAKE_DOWN
	dbw 32, THUNDERBOLT
	dbw 36, SAFEGUARD
	dbw 40, DAZZLINGLEAM
	dbw 44, LIGHT_SCREEN
	dbw 48, THUNDER
	end_learnset

AmpharosEvosAttacks:
	end_evolutions
	dbw 1, MOONBLAST
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 4, THUNDER_WAVE
	dbw 8, THUNDERSHOCK
	dbw 11, MUD_SLAP
	dbw 14, CHARGE_BEAM
	dbw 18, COTTON_SPORE
	dbw 23, SPARK
	dbw 28, TAKE_DOWN
	dbw 29, THUNDERPUNCH
	dbw 35, THUNDERBOLT
	dbw 39, SAFEGUARD
	dbw 43, DRAGONBREATH
	dbw 47, DAZZLINGLEAM
	dbw 50, POWER_GEM
	dbw 52, LIGHT_SCREEN
	dbw 56, THUNDER
	dbw 60, DRAGON_PULSE
	end_learnset

BellossomEvosAttacks:
	end_evolutions
	dbw 1, GROWTH
	dbw 1, SLEEP_POWDER
	dbw 1, MEGA_DRAIN
	dbw 1, ACID
	dbw 30, DRAIN_KISS
	dbw 35, GIGA_DRAIN
	dbw 40, DAZZLINGLEAM
	dbw 45, ENERGY_BALL
	dbw 50, MOONBLAST
	dbw 55, SOLARBEAM
	dbw 60, QUIVER_DANCE
	end_learnset

MarillEvosAttacks:
	dbbw EVOLVE_LEVEL, 18, AZUMARILL
	end_evolutions
	dbw 1, TACKLE
	dbw 3, DEFENSE_CURL
	dbw 6, TAIL_WHIP
	dbw 10, WATER_GUN
	dbw 13, ROLLOUT
	dbw 16, AQUA_JET
	dbw 19, DRAIN_KISS
	dbw 22, BUBBLEBEAM
	dbw 24, SPIRIT_BREAK
	dbw 25, DAZZLINGLEAM
	dbw 28, TAKE_DOWN
	dbw 31, RAIN_DANCE
	dbw 34, AQUA_TAIL
	dbw 38, PLAY_ROUGH
	dbw 42, HYDRO_PUMP
	end_learnset

AzumarillEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 3, DEFENSE_CURL
	dbw 6, TAIL_WHIP
	dbw 10, WATER_GUN
	dbw 13, ROLLOUT
	dbw 16, AQUA_JET
	dbw 20, DRAIN_KISS
	dbw 24, SPIRIT_BREAK
	dbw 25, BUBBLEBEAM
	dbw 28, DAZZLINGLEAM
	dbw 32, TAKE_DOWN
	dbw 36, RAIN_DANCE
	dbw 40, AQUA_TAIL
	dbw 46, PLAY_ROUGH
	dbw 50, HYDRO_PUMP
	end_learnset

SudowoodoEvosAttacks:
	end_evolutions
	dbw 1, SUBSTITUTE
	dbw 1, REVERSAL
	dbw 6, LOW_KICK
	dbw 10, ROCK_THROW
	dbw 19, FEINT_ATTACK
	dbw 22, ANCIENTPOWER
	dbw 25, PROTECT
	dbw 28, ROCK_TOMB
	dbw 31, SAND_TOMB
	dbw 34, ROCK_SLIDE
	dbw 35, SUCKER_PUNCH
	dbw 37, COUNTER
	dbw 40, SLAM
	dbw 43, TAKE_DOWN
	dbw 46, IRON_DEFENSE
	dbw 49, STONE_EDGE
	dbw 52, BODY_SLAM
	dbw 55, IRON_BASH
	end_learnset

PolitoedEvosAttacks:
	end_evolutions
	dbw 1, WATER_GUN
	dbw 1, HYPNOSIS
	dbw 1, DOUBLESLAP
	dbw 1, SING
	dbw 30, RAIN_DANCE
	dbw 35, BUBBLEBEAM
	dbw 40, SWAGGER
	dbw 45, WATER_PULSE
	dbw 48, EARTH_POWER
	dbw 50, HYDRO_PUMP
	dbw 55, PERISH_SONG
	end_learnset

HoppipEvosAttacks:
	dbbw EVOLVE_LEVEL, 18, SKIPLOOM
	end_evolutions
	dbw 1, ABSORB
	dbw 4, HEALINGLIGHT
	dbw 7, TACKLE
	dbw 10, GUST
	dbw 13, POISONPOWDER
	dbw 15, LEECH_SEED
	dbw 17, SLEEP_POWDER
	dbw 20, MEGA_DRAIN
	dbw 24, COTTON_SPORE
	dbw 28, ACROBATICS
	dbw 32, GIGA_DRAIN
	dbw 36, ENERGY_BALL
	end_learnset

SkiploomEvosAttacks:
	dbbw EVOLVE_LEVEL, 27, JUMPLUFF
	end_evolutions
	dbw 1, ABSORB
	dbw 4, HEALINGLIGHT
	dbw 7, TACKLE
	dbw 10, GUST
	dbw 13, POISONPOWDER
	dbw 15, LEECH_SEED
	dbw 17, SLEEP_POWDER
	dbw 22, MEGA_DRAIN
	dbw 26, COTTON_SPORE
	dbw 31, ACROBATICS
	dbw 35, GIGA_DRAIN
	dbw 40, ENERGY_BALL
	end_learnset

JumpluffEvosAttacks:
	end_evolutions
	dbw 1, ABSORB
	dbw 4, HEALINGLIGHT
	dbw 7, TACKLE
	dbw 10, GUST
	dbw 13, POISONPOWDER
	dbw 15, LEECH_SEED
	dbw 17, SLEEP_POWDER
	dbw 22, MEGA_DRAIN
	dbw 26, COTTON_SPORE
	dbw 33, ACROBATICS
	dbw 37, GIGA_DRAIN
	dbw 43, ENERGY_BALL
	dbw 50, HURRICANE
	end_learnset

AipomEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, AMBIPOM
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, TAIL_WHIP
	dbw 4, SAND_ATTACK
	dbw 8, DOUBLESLAP
	dbw 12, BATON_PASS
	dbw 19, FURY_STRIKES
	dbw 24, ACROBATICS
	dbw 27, SWIFT
	dbw 31, KNOCK_OFF
	dbw 36, SCREECH
	dbw 46, AGILITY
	dbw 51, NASTY_PLOT
	end_learnset

SunkernEvosAttacks:
	dbbw EVOLVE_ITEM, SUN_STONE, SUNFLORA
	end_evolutions
	dbw 1, ABSORB
	dbw 1, GROWTH
	dbw 7, DEFENSE_CURL
	dbw 10, MEGA_DRAIN
	dbw 13, LEECH_SEED
	dbw 16, RAZOR_LEAF
	dbw 19, PROTECT
	dbw 22, GIGA_DRAIN
	dbw 25, SUNNY_DAY
	dbw 28, HEALINGLIGHT
	dbw 31, SOLARBEAM
	dbw 34, TAKE_DOWN
	dbw 37, ENERGY_BALL
	end_learnset

SunfloraEvosAttacks:
	end_evolutions
	dbw 1, ABSORB
	dbw 1, EMBER
	dbw 1, TACKLE
	dbw 1, GROWTH
	dbw 10, MEGA_DRAIN
	dbw 13, LEECH_SEED
	dbw 16, RAZOR_LEAF
	dbw 19, PROTECT
	dbw 22, GIGA_DRAIN
	dbw 25, SUNNY_DAY
	dbw 28, FLAME_CHARGE
	dbw 31, PETAL_DANCE
	dbw 34, FLAMETHROWER
	dbw 37, SOLARBEAM
	dbw 40, FIRE_BLAST
	dbw 43, ENERGY_BALL
	dbw 45, EARTH_POWER
	dbw 47, HEAT_WAVE
	end_learnset

YanmaEvosAttacks:
	dbww EVOLVE_MOVE, ANCIENTPOWER, YANMEGA
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LEECH_LIFE
	dbw 6, QUICK_ATTACK
	dbw 10, DOUBLE_TEAM
	dbw 14, SONICBOOM
	dbw 16, AERIAL_ACE
	dbw 20, BUG_BITE
	dbw 24, PROTECT
	dbw 28, TWISTER
	dbw 32, WING_ATTACK
	dbw 36, ANCIENTPOWER
	dbw 40, SILVER_WIND
	dbw 45, AIR_SLASH
	dbw 48, DRAGON_PULSE
	dbw 52, BUG_BUZZ
	dbw 56, HURRICANE
	end_learnset

WooperEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, QUAGSIRE
	end_evolutions
	dbw 1, WATER_GUN
	dbw 1, TAIL_WHIP
	dbw 5, MUD_SLAP
	dbw 9, SCARY_FACE
	dbw 12, MAGNITUDE
	dbw 15, HEADBUTT
	dbw 19, RECOVER
	dbw 22, AQUA_TAIL
	dbw 25, AMNESIA
	dbw 29, BULLDOZE
	dbw 32, RAIN_DANCE
	dbw 36, HYDRO_PUMP
	dbw 40, EARTHQUAKE
	end_learnset

QuagsireEvosAttacks:
	end_evolutions
	dbw 1, ANCIENTPOWER
	dbw 1, WATER_GUN
	dbw 1, TAIL_WHIP
	dbw 5, MUD_SLAP
	dbw 9, SCARY_FACE
	dbw 12, MAGNITUDE
	dbw 15, HEADBUTT
	dbw 19, RECOVER
	dbw 25, AQUA_TAIL
	dbw 30, AMNESIA
	dbw 34, BULLDOZE
	dbw 38, RAIN_DANCE
	dbw 42, HYDRO_PUMP
	dbw 46, EARTHQUAKE
	end_learnset

EspeonEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 5, SAND_ATTACK
	dbw 10, QUICK_ATTACK
	dbw 15, MUD_SLAP
	dbw 16, CONFUSION
	dbw 20, SWIFT
	dbw 25, BITE
	dbw 30, PSYBEAM
	dbw 36, HEALINGLIGHT
	dbw 39, POWER_GEM
	dbw 42, CALM_MIND
	dbw 47, PSYCHIC_M
	dbw 52, FUTURE_SIGHT
	end_learnset

UmbreonEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 5, SAND_ATTACK
	dbw 10, QUICK_ATTACK
	dbw 15, MUD_SLAP
	dbw 16, PURSUIT
	dbw 20, SWIFT
	dbw 25, BITE
	dbw 30, CONFUSE_RAY
	dbw 33, SNARL
	dbw 36, HEALINGLIGHT
	dbw 42, MEAN_LOOK
	dbw 47, SCREECH 
	dbw 52, FEINT_ATTACK
	dbw 57, NIGHT_DAZE
	end_learnset

MurkrowEvosAttacks:
	dbbw EVOLVE_ITEM, MOON_STONE, HONCHKROW
	end_evolutions
	dbw 1, PECK
	dbw 6, PURSUIT
	dbw 10, GUST
	dbw 14, HAZE
	dbw 18, NIGHT_SHADE
	dbw 22, AERIAL_ACE
	dbw 26, THIEF
	dbw 30, WING_ATTACK
	dbw 34, SWAGGER
	dbw 36, SNARL
	dbw 38, FEINT_ATTACK
	dbw 42, MEAN_LOOK
	dbw 46, OMINOUS_WIND
	dbw 50, NASTY_PLOT
	dbw 54, DRILL_PECK
	dbw 56, SUCKER_PUNCH
	dbw 58, NIGHT_SLASH
	dbw 60, NIGHT_DAZE
	dbw 62, HURRICANE
	end_learnset

SlowkingEvosAttacks:
	end_evolutions
	dbw 1, CURSE
	dbw 1, TACKLE
	dbw 4, GROWL
	dbw 7, WATER_GUN
	dbw 10, CONFUSION
	dbw 13, DISABLE
	dbw 16, HEADBUTT
	dbw 20, WATER_PULSE
	dbw 24, PSYBEAM
	dbw 28, ZEN_HEADBUTT
	dbw 31, AMNESIA
	dbw 36, HARDEN
	dbw 39, POWER_GEM
	dbw 41, SURF
	dbw 45, SWAGGER
	dbw 49, RAIN_DANCE
	dbw 54, PSYCHIC_M
	dbw 59, NASTY_PLOT
	end_learnset

MisdreavusEvosAttacks:
	dbbw EVOLVE_ITEM, SUN_STONE, MISMAGIUS
	end_evolutions
	dbw 1, GROWL
	dbw 1, CONFUSION
	dbw 5, LICK
	dbw 8, DISARM_VOICE
	dbw 12, CONFUSE_RAY
	dbw 15, MEAN_LOOK
	dbw 20, HEX
	dbw 24, OMINOUS_WIND
	dbw 28, PSYBEAM
	dbw 32, DAZZLINGLEAM
	dbw 36, DARK_PULSE
	dbw 42, PAIN_SPLIT
	dbw 46, SHADOW_BALL
	dbw 52, NASTY_PLOT
	dbw 56, PERISH_SONG
	end_learnset

UnownEvosAttacks:
	end_evolutions
	dbw 1, HIDDEN_POWER
	dbw 1, OMINOUS_WIND
	end_learnset

WobbuffetEvosAttacks:
	end_evolutions
	dbw 1, COUNTER
	dbw 1, MIRROR_COAT
	dbw 1, SAFEGUARD
	dbw 1, DESTINY_BOND
	end_learnset

GirafarigEvosAttacks:
	dbww EVOLVE_MOVE, ZEN_HEADBUTT, FARIGIRAF
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 1, CONFUSION
	dbw 10, PURSUIT
	dbw 14, STOMP
	dbw 17, PSYBEAM
	dbw 22, AGILITY
	dbw 28, BATON_PASS
	dbw 32, ZEN_HEADBUTT
	dbw 36, DAZZLINGLEAM
	dbw 40, CRUNCH
	dbw 43, HYPER_VOICE
	dbw 46, PSYCHIC_M
	dbw 51, NASTY_PLOT
	end_learnset

PinecoEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, FORRETRESS
	end_evolutions
	dbw 1, TACKLE
	dbw 1, PROTECT
	dbw 6, FOCUS_ENERGY
	dbw 9, BUG_BITE
	dbw 12, SUBSTITUTE
	dbw 17, RAPID_SPIN
	dbw 20, DEFENSE_CURL
	dbw 25, SPIKES
	dbw 31, TAKE_DOWN
	dbw 35, IRON_DEFENSE
	dbw 39, EARTHQUAKE
	dbw 43, BUG_BUZZ
	dbw 47, EXPLOSION
	end_learnset

ForretressEvosAttacks:
	end_evolutions
	dbw 1, FLASH_CANNON
	dbw 1, TACKLE
	dbw 1, PROTECT
	dbw 6, FOCUS_ENERGY
	dbw 9, BUG_BITE
	dbw 12, SUBSTITUTE
	dbw 17, RAPID_SPIN
	dbw 20, DEFENSE_CURL
	dbw 24, FLASH_CANNON
	dbw 25, SPIKES
	dbw 30, BIDE
	dbw 35, TAKE_DOWN
	dbw 39, IRON_DEFENSE
	dbw 44, EARTHQUAKE
	dbw 48, BUG_BUZZ
	dbw 52, EXPLOSION
	dbw 55, GYRO_BALL
	dbw 58, IRON_BASH
	end_learnset

DunsparceEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, DUDUNSPARCE
	end_evolutions
	dbw 1, RAGE
	dbw 1, DEFENSE_CURL
	dbw 6, ROLLOUT
	dbw 9, PURSUIT
	dbw 12, SCREECH
	dbw 15, MUD_SLAP
	dbw 18, ANCIENTPOWER
	dbw 21, DIG
	dbw 24, BULK_UP
	dbw 25, BREAK_SWIPE
	dbw 27, DRAGONBREATH
	dbw 30, SLAM
	dbw 33, GLARE
	dbw 36, BODY_SLAM
	dbw 39, AIR_SLASH
	dbw 43, EARTHQUAKE
	dbw 46, ENDURE
	dbw 49, GIGA_IMPACT
	dbw 52, DRAGON_PULSE
	end_learnset

GligarEvosAttacks:
	dbbbw EVOLVE_HELD_TIME, RAZOR_FANG, TR_NITE, GLISCOR
	end_evolutions
	dbw 1, POISON_STING
	dbw 4, MUD_SLAP
	dbw 8, HARDEN
	dbw 12, QUICK_ATTACK
	dbw 16, AERIAL_ACE
	dbw 20, SAND_TOMB
	dbw 24, FEINT_ATTACK
	dbw 28, BUG_BITE
	dbw 30, KNOCK_OFF
	dbw 32, ACROBATICS
	dbw 36, SLASH
	dbw 40, WING_ATTACK
	dbw 44, EARTHQUAKE
	dbw 50, X_SCISSOR
	dbw 55, SWORDS_DANCE
	end_learnset

SteelixEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, SCREECH
	dbw 5, WRAP
	dbw 8, HARDEN
	dbw 11, ROCK_THROW
	dbw 14, SAND_TOMB
	dbw 17, IRON_TAIL
	dbw 20, ROCK_TOMB
	dbw 24, MAGNITUDE
	dbw 27, BULLDOZE
	dbw 32, SANDSTORM
	dbw 34, IRON_HEAD
	dbw 36, ROCK_SLIDE
	dbw 40, SLAM
	dbw 44, DRAGONBREATH
	dbw 48, CRUNCH
	dbw 52, IRON_BASH
	dbw 56, STONE_EDGE
	dbw 60, GYRO_BALL
	end_learnset

SnubbullEvosAttacks:
	dbbw EVOLVE_LEVEL, 23, GRANBULL
	end_evolutions
	dbw 1, TACKLE
	dbw 1, SCARY_FACE
	dbw 4, TAIL_WHIP
	dbw 8, CHARM
	dbw 12, DISARM_VOICE
	dbw 16, BITE
	dbw 20, LICK
	dbw 24, DRAIN_KISS
	dbw 28, ROAR
	dbw 30, SPIRIT_BREAK
	dbw 32, RAGE
	dbw 36, DAZZLINGLEAM
	dbw 40, TAKE_DOWN
	dbw 44, CRUNCH
	dbw 48, PLAY_ROUGH
	end_learnset

GranbullEvosAttacks:
	end_evolutions
	dbw 1, BULK_UP
	dbw 1, TACKLE
	dbw 1, SCARY_FACE
	dbw 4, TAIL_WHIP
	dbw 8, CHARM
	dbw 12, DISARM_VOICE	
	dbw 16, BITE
	dbw 20, LICK
	dbw 22, KARATE_CHOP
	dbw 27, DRAIN_KISS
	dbw 31, ROAR
	dbw 33, SPIRIT_BREAK
	dbw 35, RAGE
	dbw 39, VITAL_THROW
	dbw 43, DAZZLINGLEAM
	dbw 47, DRAIN_PUNCH
	dbw 51, CRUNCH
	dbw 55, PLAY_ROUGH
	dbw 60, CROSS_CHOP
	dbw 64, CLOSE_COMBAT
	end_learnset

QwilfishEvosAttacks:
	end_evolutions
	dbw 1, SPIKES
	dbw 1, TACKLE
	dbw 1, POISON_STING
	dbw 7, WATER_GUN
	dbw 10, DEFENSE_CURL
	dbw 14, PIN_MISSILE
	dbw 18, BUBBLEBEAM
	dbw 22, SLUDGE
	dbw 24, TOXIC_SPIKES
	dbw 26, ROLLOUT
	dbw 30, TOXIC
	dbw 34, TAKE_DOWN
	dbw 38, POISON_JAB
	dbw 42, HYDRO_PUMP
	dbw 46, GUNK_SHOT
	dbw 50, AQUA_TAIL
	end_learnset

ScizorEvosAttacks:
	end_evolutions
	dbw 1, IRON_DEFENSE
	dbw 1, QUICK_ATTACK
	dbw 1, LEER
	dbw 5, FOCUS_ENERGY
	dbw 9, PURSUIT
	dbw 12, FALSE_SWIPE
	dbw 16, WING_ATTACK
	dbw 20, AGILITY
	dbw 24, BUG_BITE
	dbw 28, METAL_CLAW
	dbw 32, SLASH
	dbw 36, NIGHT_SLASH
	dbw 40, SWORDS_DANCE
	dbw 42, IRON_HEAD
	dbw 44, DOUBLE_TEAM
	dbw 48, AIR_SLASH
	dbw 52, X_SCISSOR
	dbw 56, IRON_BASH
	dbw 60, CLOSE_COMBAT
	end_learnset

ShuckleEvosAttacks:
	end_evolutions
	dbw 1, CONSTRICT
	dbw 1, HARDEN
	dbw 5, WRAP
	dbw 8, ROLLOUT
	dbw 12, ENCORE
	dbw 16, ROCK_THROW
	dbw 19, BIDE
	dbw 22, BUG_BITE
	dbw 28, SAFEGUARD
	dbw 32, GROWTH
	dbw 36, ROCK_SLIDE
	dbw 40, REST
	dbw 44, BUG_BUZZ
	dbw 50, STONE_EDGE
	end_learnset

HeracrossEvosAttacks:
	end_evolutions
	dbw 1, NIGHT_SLASH
	dbw 1, BULK_UP
	dbw 1, TACKLE
	dbw 1, LEER
	dbw 1, HORN_ATTACK
	dbw 1, ENDURE
	dbw 9, BUG_BITE
	dbw 13, FURY_STRIKES
	dbw 18, LOW_KICK
	dbw 23, AERIAL_ACE
	dbw 27, KARATE_CHOP
	dbw 31, SEISMIC_TOSS
	dbw 36, TAKE_DOWN
	dbw 40, CROSS_CHOP
	dbw 47, REVERSAL
	dbw 53, MEGAHORN
	dbw 58, CLOSE_COMBAT
	end_learnset

SneaselEvosAttacks:
	dbbbw EVOLVE_HELD_TIME, RAZOR_CLAW, TR_NITE, WEAVILE
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 5, POWDER_SNOW
	dbw 8, QUICK_ATTACK
	dbw 11, FURY_STRIKES
	dbw 14, FEINT_ATTACK
	dbw 16, ICE_SHARD
	dbw 18, ICY_WIND
	dbw 22, BEAT_UP
	dbw 25, METAL_CLAW
	dbw 28, AGILITY
	dbw 30, KNOCK_OFF
	dbw 32, SLASH
	dbw 35, HAIL
	dbw 38, ICE_BEAM
	dbw 41, NASTY_PLOT
	dbw 44, HEALINGLIGHT
	dbw 47, X_SCISSOR
	dbw 50, NIGHT_SLASH
	dbw 53, ICICLE_CRASH
	end_learnset

TeddiursaEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, URSARING
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 5, LICK
	dbw 9, FURY_STRIKES
	dbw 12, FOCUS_ENERGY
	dbw 15, FEINT_ATTACK
	dbw 18, THIEF
	dbw 22, BELLY_DRUM
	dbw 25, CHARM
	dbw 28, SLASH
	dbw 32, REST
	dbw 32, SNORE
	dbw 38, PLAY_ROUGH
	dbw 41, THRASH
	dbw 45, MEGA_PUNCH
	end_learnset

UrsaringEvosAttacks:
	dbbw EVOLVE_ITEM, MOON_STONE, URSALUNA
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 5, LICK
	dbw 9, FURY_STRIKES
	dbw 12, FOCUS_ENERGY
	dbw 15, FEINT_ATTACK
	dbw 18, THIEF
	dbw 22, BELLY_DRUM
	dbw 25, CHARM
	dbw 28, SLASH
	dbw 29, BODY_SLAM
	dbw 35, REST
	dbw 35, SNORE
	dbw 40, PLAY_ROUGH
	dbw 45, CRUNCH
	dbw 49, THRASH
	dbw 53, MEGA_PUNCH
	dbw 57, CROSS_CHOP
	dbw 61, CLOSE_COMBAT
	end_learnset

SlugmaEvosAttacks:
	dbbw EVOLVE_LEVEL, 29, MAGCARGO
	end_evolutions
	dbw 1, MUD_SLAP
	dbw 1, SMOG
	dbw 5, EMBER
	dbw 8, ROCK_THROW
	dbw 11, HARDEN
	dbw 15, FIRE_SPIN
	dbw 18, SMOKESCREEN
	dbw 22, ANCIENTPOWER
	dbw 25, FLAME_WHEEL
	dbw 28, ROCK_SLIDE
	dbw 32, FLAME_CHARGE
	dbw 35, AMNESIA
	dbw 38, BODY_SLAM
	dbw 41, FLAMETHROWER
	dbw 44, RECOVER
	dbw 48, HEAT_WAVE
	dbw 52, EARTH_POWER
	end_learnset

MagcargoEvosAttacks:
	end_evolutions
	dbw 1, MUD_SLAP
	dbw 1, SMOG
	dbw 5, EMBER
	dbw 8, ROCK_THROW
	dbw 11, HARDEN
	dbw 15, FIRE_SPIN
	dbw 18, SMOKESCREEN
	dbw 22, ANCIENTPOWER
	dbw 25, FLAME_WHEEL
	dbw 28, ROCK_SLIDE
	dbw 28, SANDSTORM
	dbw 33, FLAME_CHARGE
	dbw 37, AMNESIA
	dbw 42, BODY_SLAM
	dbw 46, FLAMETHROWER
	dbw 48, POWER_GEM
	dbw 50, ROCK_BLAST
	dbw 54, RECOVER
	dbw 59, HEAT_WAVE
	dbw 63, EARTH_POWER
	end_learnset

SwinubEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, PILOSWINE
	end_evolutions
	dbw 1, TACKLE
	dbw 1, FORESIGHT
	dbw 5, BITE
	dbw 8, POWDER_SNOW
	dbw 11, MUD_SLAP
	dbw 14, ENDURE
	dbw 16, ICE_SHARD
	dbw 18, MAGNITUDE
	dbw 21, ICY_WIND
	dbw 25, HAIL
	dbw 28, TAKE_DOWN
	dbw 35, BULLDOZE
	dbw 37, EARTHQUAKE
	dbw 41, BLIZZARD
	dbw 45, AMNESIA
	dbw 48, ICICLE_CRASH
	end_learnset

PiloswineEvosAttacks:
	dbww EVOLVE_MOVE, ANCIENTPOWER, MAMOSWINE
	end_evolutions
	dbw 1, ANCIENTPOWER
	dbw 1, PECK
	dbw 1, HORN_ATTACK
	dbw 1, FORESIGHT
	dbw 5, BITE
	dbw 8, POWDER_SNOW
	dbw 11, MUD_SLAP
	dbw 14, ENDURE
	dbw 16, ICE_SHARD
	dbw 18, MAGNITUDE
	dbw 21, ICY_WIND
	dbw 24, FURY_STRIKES
	dbw 25, HAIL
	dbw 28, TAKE_DOWN
	dbw 37, BULLDOZE
	dbw 41, EARTHQUAKE
	dbw 46, BLIZZARD
	dbw 52, AMNESIA
	dbw 58, ICICLE_CRASH
	end_learnset

CorsolaEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HARDEN
	dbw 4, WATER_GUN	
	dbw 8, ROLLOUT
	dbw 12, BUBBLEBEAM
	dbw 15, SAFEGUARD
	dbw 18, RECOVER
	dbw 21, CONFUSE_RAY
	dbw 25, ICICLE_SPEAR
	dbw 28, IRON_DEFENSE
	dbw 31, ROCK_BLAST
	dbw 35, SURF
	dbw 38, MIRROR_COAT
	dbw 41, ANCIENTPOWER
	dbw 44, POWER_GEM
	dbw 47, EARTH_POWER
	end_learnset

RemoraidEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, OCTILLERY
	end_evolutions
	dbw 1, WATER_GUN
	dbw 6, LOCK_ON
	dbw 10, PSYBEAM
	dbw 14, CHARGE_BEAM
	dbw 18, AURORA_BEAM
	dbw 22, BUBBLEBEAM
	dbw 27, FOCUS_ENERGY
	dbw 32, WATER_PULSE
	dbw 36, SIGNAL_BEAM
	dbw 40, ICE_BEAM
	dbw 44, GUNK_SHOT
	dbw 48, HYDRO_PUMP
	dbw 52, HYPER_BEAM
	end_learnset

OctilleryEvosAttacks:
	end_evolutions
	dbw 1, ROCK_BLAST
	dbw 1, WATER_GUN
	dbw 6, LOCK_ON
	dbw 10, PSYBEAM
	dbw 14, CHARGE_BEAM
	dbw 18, AURORA_BEAM
	dbw 22, BUBBLEBEAM
	dbw 30, FOCUS_ENERGY
	dbw 36, WATER_PULSE
	dbw 40, SIGNAL_BEAM
	dbw 42, SEED_BOMB
	dbw 44, ICE_BEAM
	dbw 48, GUNK_SHOT
	dbw 52, HYDRO_PUMP
	dbw 56, HYPER_BEAM
	end_learnset

DelibirdEvosAttacks:
	end_evolutions
	dbw 1, PRESENT
	dbw 4, METRONOME
	dbw 7, PECK
	dbw 10, PRESENT
	dbw 13, POWDER_SNOW
	dbw 17, GUST
	dbw 20, PRESENT
	dbw 23, ICY_WIND
	dbw 26, FRESH_SNACK
	dbw 30, PRESENT
	dbw 33, AERIAL_ACE
	dbw 37, AURORA_BEAM
	dbw 40, PRESENT
	dbw 43, BELLY_DRUM
	dbw 46, ICICLE_SPEAR
	dbw 50, PRESENT
	dbw 53, ACROBATICS
	dbw 56, ICE_BEAM
	dbw 60, PRESENT
	end_learnset

MantineEvosAttacks:
	end_evolutions
	dbw 1, SIGNAL_BEAM
	dbw 1, TACKLE
	dbw 1, WATER_GUN
	dbw 5, GUST
	dbw 9, SUPERSONIC
	dbw 14, BUBBLEBEAM
	dbw 17, CONFUSE_RAY
	dbw 20, AQUA_JET
	dbw 24, WING_ATTACK
	dbw 27, AGILITY
	dbw 33, AERIAL_ACE
	dbw 38, WATER_PULSE
	dbw 40, ROOST
	dbw 42, AIR_SLASH
	dbw 46, ACROBATICS
	dbw 50, TAKE_DOWN
	dbw 54, HYDRO_PUMP
	dbw 58, HURRICANE
	end_learnset

SkarmoryEvosAttacks:
	end_evolutions
	dbw 1, LEER
	dbw 1, PECK
	dbw 6, SAND_ATTACK
	dbw 10, SPIKES
	dbw 14, METAL_CLAW
	dbw 18, AERIAL_ACE
	dbw 22, FURY_STRIKES
	dbw 26, AGILITY
	dbw 30, WING_ATTACK
	dbw 34, STEEL_WING
	dbw 38, SLASH
	dbw 42, IRON_DEFENSE
	dbw 44, ROOST
	dbw 46, SCREECH
	dbw 50, NIGHT_SLASH
	dbw 54, DRILL_PECK
	dbw 58, IRON_BASH
	dbw 62, BRAVE_BIRD
	end_learnset

HoundourEvosAttacks:
	dbbw EVOLVE_LEVEL, 24, HOUNDOOM
	end_evolutions
	dbw 1, LEER
	dbw 1, EMBER
	dbw 5, ROAR
	dbw 9, SMOG
	dbw 12, WILL_O_WISP
	dbw 15, BITE
	dbw 18, FLAME_WHEEL
	dbw 21, PURSUIT
	dbw 25, FLAME_CHARGE
	dbw 28, SNARL
	dbw 30, FEINT_ATTACK
	dbw 34, FIRE_SPIN
	dbw 38, CRUNCH
	dbw 43, NASTY_PLOT
	dbw 47, FLAMETHROWER
	dbw 53, DARK_PULSE
	dbw 57, NIGHT_DAZE
	end_learnset

HoundoomEvosAttacks:
	end_evolutions
	dbw 1, LEER
	dbw 1, EMBER
	dbw 5, ROAR
	dbw 9, SMOG
	dbw 12, WILL_O_WISP
	dbw 15, BITE
	dbw 18, FLAME_WHEEL
	dbw 21, PURSUIT
	dbw 26, FLAME_CHARGE
	dbw 29, SNARL
	dbw 32, FEINT_ATTACK
	dbw 37, FIRE_SPIN
	dbw 42, CRUNCH
	dbw 48, NASTY_PLOT
	dbw 53, FLAMETHROWER
	dbw 59, DARK_PULSE
	dbw 65, NIGHT_DAZE
	end_learnset

KingdraEvosAttacks:
	end_evolutions
	dbw 1, WATER_GUN
	dbw 4, SMOKESCREEN
	dbw 7, LEER
	dbw 10, AQUA_JET
	dbw 14, TWISTER
	dbw 18, FOCUS_ENERGY
	dbw 22, BUBBLEBEAM
	dbw 26, DRAGONBREATH
	dbw 30, WATER_PULSE
	dbw 36, AGILITY
	dbw 41, RAIN_DANCE
	dbw 48, HYDRO_PUMP
	dbw 52, DRAGON_DANCE
	dbw 56, DRAGON_PULSE
	dbw 62, OUTRAGE
	end_learnset

PhanpyEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, DONPHAN
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 1, DEFENSE_CURL
	dbw 6, REVERSAL
	dbw 9, ROLLOUT
	dbw 12, SAND_TOMB
	dbw 15, ENDURE
	dbw 18, MAGNITUDE
	dbw 22, SLAM
	dbw 28, BULLDOZE
	dbw 33, TAKE_DOWN 
	dbw 37, CHARM
	dbw 42, EARTHQUAKE
	end_learnset

DonphanEvosAttacks:
	end_evolutions
	dbw 1, HORN_ATTACK
	dbw 1, GROWL
	dbw 1, DEFENSE_CURL
	dbw 6, RAPID_SPIN
	dbw 9, ROLLOUT
	dbw 12, SAND_TOMB
	dbw 15, ENDURE
	dbw 18, MAGNITUDE
	dbw 22, SLAM
	dbw 24, FURY_STRIKES
	dbw 26, KNOCK_OFF
	dbw 28, FLASH
	dbw 31, BULLDOZE
	dbw 34, SCARY_FACE
	dbw 37, ROCK_TOMB
	dbw 41, FLASH_CANNON
	dbw 45, EARTHQUAKE
	dbw 49, IRON_BASH
	dbw 53, GIGA_IMPACT
	end_learnset

Porygon2EvosAttacks:
	dbbw EVOLVE_ITEM, UP_GRADE, PORYGON_Z
	end_evolutions
	dbw 1, FLASH_CANNON
	dbw 1, CONVERSION
	dbw 1, TACKLE
	dbw 6, THUNDERSHOCK
	dbw 10, CONFUSION
	dbw 14, AGILITY
	dbw 17, RECOVER
	dbw 21, CHARGE_BEAM
	dbw 25, PSYBEAM
	dbw 28, BARRIER
	dbw 34, SIGNAL_BEAM
	dbw 39, AURORA_BEAM
	dbw 43, THUNDERBOLT
	dbw 48, TRI_ATTACK
	dbw 52, LOCK_ON
	dbw 57, ZAP_CANNON
	dbw 61, HYPER_BEAM
	end_learnset

StantlerEvosAttacks:
	dbww EVOLVE_MOVE, ZEN_HEADBUTT, WYRDEER
	end_evolutions
	dbw 1, TACKLE
	dbw 4, LEER
	dbw 7, HORN_ATTACK
	dbw 10, HYPNOSIS
	dbw 13, STOMP
	dbw 16, SAND_ATTACK
	dbw 19, CONFUSION
	dbw 21, TAKE_DOWN
	dbw 24, CONFUSE_RAY
	dbw 27, NASTY_PLOT
	dbw 31, PSYBEAM
	dbw 35, BODY_SLAM
	dbw 40, ZEN_HEADBUTT
	dbw 45, PSYCHIC_M
	dbw 50, MEGAHORN
	end_learnset

SmeargleEvosAttacks:
	end_evolutions
	dbw 1, SKETCH
	dbw 11, SKETCH
	dbw 21, SKETCH
	dbw 31, SKETCH
	dbw 41, SKETCH
	dbw 51, SKETCH
	dbw 61, SKETCH
	dbw 71, SKETCH
	dbw 81, SKETCH
	dbw 91, SKETCH
	end_learnset

TyrogueEvosAttacks:
	dbbbw EVOLVE_STAT, 20, ATK_GT_DEF, HITMONLEE
	dbbbw EVOLVE_STAT, 20, ATK_LT_DEF, HITMONCHAN
	dbbbw EVOLVE_STAT, 20, ATK_EQ_DEF, HITMONTOP
	end_evolutions
	dbw 1, TACKLE
	dbw 1, FOCUS_ENERGY
	dbw 1, FORESIGHT
	end_learnset

HitmontopEvosAttacks:
	end_evolutions
	dbw 1, TRIPLE_KICK
	dbw 1, FOCUS_ENERGY
	dbw 1, PURSUIT
	dbw 1, QUICK_ATTACK
	dbw 19, TRIPLE_KICK
	dbw 23, BULK_UP
	dbw 26, RAPID_SPIN
	dbw 29, COUNTER
	dbw 32, QUICK_ATTACK
	dbw 35, PURSUIT
	dbw 38, FORESIGHT
	dbw 43, AGILITY
	dbw 46, PROTECT
	dbw 49, FOCUS_BLAST
	dbw 52, CLOSE_COMBAT
	end_learnset

SmoochumEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, JYNX
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LICK
	dbw 9, SWEET_KISS
	dbw 13, POWDER_SNOW
	dbw 21, CONFUSION
	dbw 25, SING
	dbw 28, ICE_PUNCH
	dbw 33, MEAN_LOOK
	dbw 37, PSYCHIC_M
	dbw 45, NASTY_PLOT
	dbw 49, BLIZZARD
	end_learnset

ElekidEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, ELECTABUZZ
	end_evolutions
	dbw 1, QUICK_ATTACK
	dbw 1, LEER
	dbw 5, THUNDERSHOCK
	dbw 8, LOW_KICK
	dbw 17, LIGHT_SCREEN
	dbw 20, THUNDER_WAVE
	dbw 25, SWIFT
	dbw 28, THUNDERPUNCH
	dbw 33, SCREECH
	dbw 41, THUNDERBOLT
	dbw 49, THUNDER
	end_learnset

MagbyEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, MAGMAR
	end_evolutions
	dbw 1, EMBER
	dbw 7, LEER
	dbw 13, SMOG
	dbw 16, FLAME_WHEEL
	dbw 25, SMOKESCREEN
	dbw 28, FIRE_PUNCH
	dbw 31, SUNNY_DAY
	dbw 37, FLAMETHROWER
	dbw 43, CONFUSE_RAY
	dbw 49, FIRE_BLAST
	end_learnset

MiltankEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 4, GROWL
	dbw 7, DEFENSE_CURL
	dbw 10, STOMP
	dbw 13, FRESH_SNACK
	dbw 17, DIZZY_PUNCH
	dbw 21, ZEN_HEADBUTT
	dbw 25, ROLLOUT
	dbw 30, BIDE
	dbw 35, HEADBUTT
	dbw 40, HEAL_BELL
	dbw 45, PLAY_ROUGH
	dbw 50, BODY_SLAM
	end_learnset

BlisseyEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 4, GROWL
	dbw 7, TAIL_WHIP
	dbw 10, DISARM_VOICE
	dbw 13, FRESH_SNACK
	dbw 17, DOUBLESLAP
	dbw 23, MINIMIZE
	dbw 29, SING
	dbw 34, BODY_SLAM
	dbw 38, DAZZLINGLEAM
	dbw 43, DEFENSE_CURL
	dbw 49, LIGHT_SCREEN
	dbw 57, GIGA_IMPACT
	end_learnset

RaikouEvosAttacks:
	end_evolutions
	dbw 1, BITE
	dbw 1, LEER
	dbw 9, THUNDERSHOCK
	dbw 14, ROAR
	dbw 19, THUNDER_WAVE
	dbw 24, QUICK_ATTACK
	dbw 29, PURSUIT
	dbw 34, REFLECT
	dbw 39, CHARGE_BEAM
	dbw 44, FEINT_ATTACK
	dbw 49, SPARK
	dbw 54, EXTREMESPEED
	dbw 59, CRUNCH
	dbw 64, THUNDERBOLT
	dbw 69, RAIN_DANCE
	dbw 74, FOCUS_BLAST
	dbw 79, HIDDEN_POWER
	dbw 84, AURA_SPHERE
	dbw 90, THUNDER
	end_learnset

EnteiEvosAttacks:
	end_evolutions
	dbw 1, BITE
	dbw 1, LEER
	dbw 9, EMBER
	dbw 14, ROAR
	dbw 19, FIRE_SPIN
	dbw 24, STOMP
	dbw 29, PURSUIT
	dbw 34, LIGHT_SCREEN
	dbw 39, FLAME_CHARGE
	dbw 44, SWAGGER
	dbw 49, FLAME_WHEEL
	dbw 54, EXTREMESPEED
	dbw 59, CRUNCH
	dbw 64, FLAMETHROWER
	dbw 69, SUNNY_DAY
	dbw 74, HEAT_WAVE
	dbw 79, HIDDEN_POWER
	dbw 84, FLARE_BLITZ
	dbw 90, SACRED_FIRE
	end_learnset

SuicuneEvosAttacks:
	end_evolutions
	dbw 1, BITE
	dbw 1, LEER
	dbw 9, BUBBLEBEAM
	dbw 14, ROAR
	dbw 19, GUST
	dbw 24, ICY_WIND
	dbw 29, PURSUIT
	dbw 34, LIGHT_SCREEN
	dbw 39, WATER_PULSE
	dbw 44, MIRROR_COAT
	dbw 49, AURORA_BEAM
	dbw 54, EXTREMESPEED
	dbw 59, ZEN_HEADBUTT
	dbw 64, ICE_BEAM
	dbw 69, RAIN_DANCE
	dbw 74, BLIZZARD
	dbw 79, HIDDEN_POWER
	dbw 90, HYDRO_PUMP
	end_learnset

LarvitarEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, PUPITAR
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LEER
	dbw 1, BITE
	dbw 5, ROCK_THROW
	dbw 9, SANDSTORM
	dbw 13, SCREECH
	dbw 17, RAGE
	dbw 21, SCARY_FACE
	dbw 24, ROCK_SLIDE
	dbw 28, THRASH
	dbw 32, DARK_PULSE
	dbw 36, CRUNCH
	dbw 40, EARTHQUAKE
	dbw 44, STONE_EDGE
	dbw 48, OUTRAGE
	dbw 52, GIGA_IMPACT
	end_learnset

PupitarEvosAttacks:
	dbbw EVOLVE_LEVEL, 55, TYRANITAR
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LEER
	dbw 1, BITE
	dbw 5, ROCK_THROW
	dbw 9, SANDSTORM
	dbw 13, SCREECH
	dbw 17, RAGE
	dbw 21, SCARY_FACE
	dbw 24, ROCK_SLIDE
	dbw 28, THRASH
	dbw 29, IRON_DEFENSE
	dbw 34, DARK_PULSE
	dbw 39, CRUNCH
	dbw 45, EARTHQUAKE
	dbw 51, STONE_EDGE
	dbw 57, OUTRAGE
	dbw 63, GIGA_IMPACT
	end_learnset

TyranitarEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LEER
	dbw 1, BITE
	dbw 5, ROCK_THROW
	dbw 9, SANDSTORM
	dbw 13, SCREECH
	dbw 17, RAGE
	dbw 21, SCARY_FACE
	dbw 24, ROCK_SLIDE
	dbw 28, THRASH
	dbw 29, IRON_DEFENSE
	dbw 34, DARK_PULSE
	dbw 39, CRUNCH
	dbw 45, EARTHQUAKE
	dbw 51, STONE_EDGE
	dbw 56, DARK_LARIAT
	dbw 60, OUTRAGE
	dbw 70, GIGA_IMPACT
	end_learnset

LugiaEvosAttacks:
	end_evolutions
	dbw 1, WING_ATTACK
	dbw 11, SAFEGUARD
	dbw 22, PSYBEAM
	dbw 33, RECOVER
	dbw 38, EXTRASENSORY
	dbw 44, HYDRO_PUMP
	dbw 55, AEROBLAST
	dbw 66, SWIFT
	dbw 77, PSYCHIC_M
	dbw 88, ANCIENTPOWER
	dbw 99, FUTURE_SIGHT
	end_learnset

HoOhEvosAttacks:
	end_evolutions
	dbw 1, WING_ATTACK
	dbw 11, SAFEGUARD
	dbw 22, FLAME_WHEEL
	dbw 33, RECOVER
	dbw 38, EXTRASENSORY
	dbw 44, FIRE_BLAST
	dbw 55, SACRED_FIRE
	dbw 60, BRAVE_BIRD
	dbw 66, SWIFT
	dbw 77, PSYCHIC_M
	dbw 82, FLARE_BLITZ
	dbw 88, ANCIENTPOWER
	dbw 99, FUTURE_SIGHT
	end_learnset

CelebiEvosAttacks:
	end_evolutions
	dbw 1, LEECH_SEED
	dbw 1, DISARM_VOICE
	dbw 1, RECOVER
	dbw 1, HEAL_BELL
	dbw 5, RAZOR_LEAF
	dbw 10, SAFEGUARD
	dbw 18, ENERGY_BALL
	dbw 27, ANCIENTPOWER
	dbw 36, BATON_PASS
	dbw 45, DRAIN_KISS
	dbw 54, GIGA_DRAIN
	dbw 63, DAZZLINGLEAM
	dbw 72, SPORE
	dbw 81, MOONBLAST
	dbw 86, PERISH_SONG
	dbw 90, PETAL_DANCE
	end_learnset

AzurillEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, MARILL
	end_evolutions
	dbw 1, SPLASH
	dbw 1, WATER_GUN
	dbw 3, DEFENSE_CURL
	dbw 6, TAIL_WHIP
	dbw 10, CHARM
	dbw 13, ROLLOUT
	dbw 16, SING
	dbw 20, BUBBLEBEAM
	end_learnset

SableyeEvosAttacks:
	end_evolutions
	dbw 1, LEER
	dbw 1, SCRATCH
	dbw 4, FORESIGHT
	dbw 8, NIGHT_SHADE
	dbw 11, LICK
	dbw 15, FURY_STRIKES
	dbw 22, PROTECT
	dbw 25, PURSUIT
	dbw 28, SHADOW_CLAW
	dbw 29, THIEF
	dbw 32, FEINT_ATTACK
	dbw 36, SUCKER_PUNCH
	dbw 39, HEX
	dbw 43, NIGHT_SLASH
	dbw 46, CONFUSE_RAY
	dbw 50, DARK_PULSE
	dbw 53, ZEN_HEADBUTT
	dbw 57, SHADOW_BALL
	dbw 60, MEAN_LOOK
	end_learnset

AronEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, LAIRON
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HARDEN
	dbw 4, MUD_SLAP
	dbw 8, HEADBUTT
	dbw 11, METAL_CLAW
	dbw 15, IRON_DEFENSE
	dbw 18, ROAR
	dbw 22, TAKE_DOWN
	dbw 25, ROCK_TOMB
	dbw 29, PROTECT
	dbw 32, SCREECH
	dbw 33, IRON_HEAD
	dbw 36, IRON_TAIL
	dbw 39, AGILITY
	dbw 43, IRON_BASH
	dbw 46, ROCK_SLIDE
	dbw 50, STONE_EDGE
	end_learnset

LaironEvosAttacks:
	dbbw EVOLVE_LEVEL, 42, AGGRON
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HARDEN
	dbw 4, MUD_SLAP
	dbw 8, HEADBUTT
	dbw 11, METAL_CLAW
	dbw 15, IRON_DEFENSE
	dbw 18, ROAR
	dbw 22, TAKE_DOWN
	dbw 25, ROCK_TOMB
	dbw 29, PROTECT
	dbw 34, SCREECH
	dbw 37, IRON_HEAD
	dbw 40, IRON_TAIL
	dbw 45, AGILITY
	dbw 51, IRON_BASH
	dbw 56, ROCK_SLIDE
	dbw 62, STONE_EDGE
	end_learnset

AggronEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HARDEN
	dbw 4, MUD_SLAP
	dbw 8, HEADBUTT
	dbw 11, METAL_CLAW
	dbw 15, IRON_DEFENSE
	dbw 18, ROAR
	dbw 22, TAKE_DOWN
	dbw 25, ROCK_TOMB
	dbw 29, PROTECT
	dbw 34, SCREECH
	dbw 37, IRON_HEAD
	dbw 40, IRON_TAIL
	dbw 48, AGILITY
	dbw 57, IRON_BASH
	dbw 65, ROCK_SLIDE
	dbw 74, STONE_EDGE
	end_learnset

DuskullEvosAttacks:
	dbbw EVOLVE_LEVEL, 37, DUSCLOPS
	end_evolutions
	dbw 1, LEER
	dbw 1, NIGHT_SHADE
	dbw 6, DISABLE
	dbw 9, FORESIGHT
	dbw 14, LICK
	dbw 17, CONFUSE_RAY
	dbw 22, SPITE
	dbw 25, PURSUIT
	dbw 30, CURSE
	dbw 33, WILL_O_WISP
	dbw 38, HEX
	dbw 41, MEAN_LOOK
	dbw 46, SHADOW_BALL
	dbw 49, FUTURE_SIGHT
	end_learnset

DusclopsEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_NITE, DUSKNOIR
	end_evolutions
	dbw 1, ICE_PUNCH
	dbw 1, FIRE_PUNCH
	dbw 1, THUNDERPUNCH
	dbw 1, WRAP
	dbw 1, LEER
	dbw 1, NIGHT_SHADE
	dbw 6, DISABLE
	dbw 9, FORESIGHT
	dbw 14, LICK
	dbw 17, CONFUSE_RAY
	dbw 22, SPITE
	dbw 25, PURSUIT
	dbw 30, CURSE
	dbw 33, WILL_O_WISP
	dbw 37, SHADOW_PUNCH
	dbw 40, SHADOW_CLAW
	dbw 42, HEX
	dbw 49, MEAN_LOOK
	dbw 54, POLTERGEIST
	dbw 58, SHADOW_BALL
	dbw 61, FUTURE_SIGHT
	end_learnset

WynautEvosAttacks:
	dbbw EVOLVE_LEVEL, 15, WOBBUFFET
	end_evolutions
	dbw 1, SPLASH
	dbw 1, CHARM
	dbw 1, ENCORE
	dbw 8, COUNTER
	dbw 10, MIRROR_COAT
	dbw 12, SAFEGUARD
	dbw 14, DESTINY_BOND
	end_learnset

BagonEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, SHELGON
	end_evolutions
	dbw 1, RAGE
	dbw 5, BITE
	dbw 10, LEER
	dbw 16, HEADBUTT
	dbw 20, FOCUS_ENERGY
	dbw 22, BREAK_SWIPE
	dbw 25, EMBER
	dbw 31, DRAGONBREATH
	dbw 35, ZEN_HEADBUTT
	dbw 37, DRAGON_CLAW
	dbw 40, SCARY_FACE
	dbw 46, CRUNCH
	dbw 50, DRAGON_PULSE
	dbw 52, DRAGON_RUSH
	dbw 55, OUTRAGE
	end_learnset

ShelgonEvosAttacks:
	dbbw EVOLVE_LEVEL, 50, SALAMENCE
	end_evolutions
	dbw 1, RAGE
	dbw 5, BITE
	dbw 10, LEER
	dbw 16, HEADBUTT
	dbw 20, FOCUS_ENERGY
	dbw 22, BREAK_SWIPE
	dbw 25, EMBER
	dbw 29, PROTECT
	dbw 32, DRAGONBREATH
	dbw 37, ZEN_HEADBUTT
	dbw 40, DRAGON_CLAW
	dbw 43, SCARY_FACE
	dbw 50, CRUNCH
	dbw 55, DRAGON_PULSE
	dbw 58, DRAGON_RUSH
	dbw 61, OUTRAGE
	end_learnset

SalamenceEvosAttacks:
	end_evolutions
	dbw 1, RAGE
	dbw 5, BITE
	dbw 10, LEER
	dbw 16, HEADBUTT
	dbw 20, FOCUS_ENERGY
	dbw 22, BREAK_SWIPE
	dbw 25, EMBER
	dbw 29, PROTECT
	dbw 32, DRAGONBREATH
	dbw 37, ZEN_HEADBUTT
	dbw 40, DRAGON_CLAW
	dbw 43, SCARY_FACE
	dbw 49, FLY
	dbw 53, CRUNCH
	dbw 55, DUAL_WINGBEAT
	dbw 57, DRAGON_DANCE
	dbw 61, DRAGON_PULSE
	dbw 65, DRAGON_RUSH
	dbw 70, OUTRAGE
	end_learnset

AmbipomEvosAttacks:
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, TAIL_WHIP
	dbw 4, SAND_ATTACK
	dbw 8, DOUBLESLAP
	dbw 12, BATON_PASS
	dbw 19, FURY_STRIKES
	dbw 24, ACROBATICS
	dbw 27, SWIFT
	dbw 31, KNOCK_OFF
	dbw 36, SCREECH
	dbw 46, AGILITY
	dbw 51, NASTY_PLOT
	end_learnset

MismagiusEvosAttacks:
	end_evolutions
	dbw 1, FLAMETHROWER
	dbw 1, NASTY_PLOT
	dbw 1, SHADOW_BALL
	dbw 1, DARK_PULSE
	dbw 1, DAZZLINGLEAM
	dbw 1, PAIN_SPLIT
	dbw 50, POWER_GEM
	end_learnset

HonchkrowEvosAttacks:
	end_evolutions
	dbw 1, DARK_PULSE
	dbw 1, HURRICANE
	dbw 1, NASTY_PLOT
	dbw 1, HAZE
	dbw 1, NIGHT_SLASH
	dbw 50, SUCKER_PUNCH
	dbw 60, BRAVE_BIRD
	dbw 66, DARK_PULSE
	end_learnset

BonslyEvosAttacks:
	dbww EVOLVE_MOVE, ROCK_THROW, SUDOWOODO
	end_evolutions
	dbw 1, CHARM
	dbw 1, SUBSTITUTE
	dbw 3, REVERSAL
	dbw 6, LOW_KICK
	dbw 10, LEER
	dbw 15, ROCK_THROW
	dbw 19, FEINT_ATTACK
	dbw 22, ANCIENTPOWER
	dbw 25, PROTECT
	dbw 28, ROCK_TOMB
	dbw 31, SAND_TOMB
	dbw 33, ROCK_SLIDE
	dbw 36, COUNTER
	dbw 40, TAKE_DOWN
	end_learnset

MimeJrEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, MR__MIME
	dbbw EVOLVE_ITEM, ICE_STONE, MR__MIME_GALARIAN
	end_evolutions
	dbw 1, TACKLE
	dbw 1, BARRIER
	dbw 1, CONFUSION
	dbw 6, CALM_MIND
	dbw 10, DISARM_VOICE
	dbw 14, SUBSTITUTE
	dbw 18, DOUBLESLAP
	dbw 21, LIGHT_SCREEN
	dbw 21, REFLECT
	dbw 24, DRAIN_KISS
	dbw 28, ENCORE
	dbw 32, PSYBEAM
	dbw 36, DAZZLINGLEAM
	dbw 40, BATON_PASS
	dbw 44, SAFEGUARD
	dbw 48, PSYCHIC_M
	end_learnset

HappinyEvosAttacks:
	dbbbw EVOLVE_HELD_TIME, EVERSTONE, TR_MORNDAY, CHANSEY
	end_evolutions
	dbw 1, TACKLE
	dbw 1, CHARM
	dbw 4, DEFENSE_CURL
	dbw 7, SWEET_KISS
	dbw 10, DISARM_VOICE
	dbw 13, FRESH_SNACK
	dbw 16, ROLLOUT
	dbw 23, MINIMIZE
	end_learnset

GibleEvosAttacks:
	dbbw EVOLVE_LEVEL, 24, GABITE
	end_evolutions
	dbw 1, TACKLE
	dbw 3, SAND_ATTACK
	dbw 7, DRAGON_RAGE
	dbw 13, SANDSTORM
	dbw 15, TAKE_DOWN
	dbw 19, SAND_TOMB
	dbw 22, BREAK_SWIPE
	dbw 25, SLASH
	dbw 27, DRAGONBREATH
	dbw 31, DIG
	dbw 33, DRAGON_CLAW
	dbw 37, DRAGON_PULSE
	dbw 41, DRAGON_RUSH
	dbw 44, OUTRAGE
	end_learnset

GabiteEvosAttacks:
	dbbw EVOLVE_LEVEL, 48, GARCHOMP
	end_evolutions
	dbw 1, TACKLE
	dbw 3, SAND_ATTACK
	dbw 7, DRAGON_RAGE
	dbw 13, SANDSTORM
	dbw 15, TAKE_DOWN
	dbw 19, SAND_TOMB
	dbw 22, BREAK_SWIPE
	dbw 28, SLASH
	dbw 33, DRAGONBREATH
	dbw 36, DRAGON_CLAW
	dbw 40, DIG
	dbw 49, DRAGON_PULSE
	dbw 52, DRAGON_RUSH
	dbw 56, OUTRAGE
	end_learnset

GarchompEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 3, SAND_ATTACK
	dbw 7, DRAGON_RAGE
	dbw 13, SANDSTORM
	dbw 15, TAKE_DOWN
	dbw 19, SAND_TOMB
	dbw 22, BREAK_SWIPE
	dbw 28, SLASH
	dbw 33, DRAGONBREATH
	dbw 36, DRAGON_CLAW
	dbw 40, DIG
	dbw 47, CRUNCH
	dbw 55, DRAGON_PULSE
	dbw 58, DRAGON_RUSH
	dbw 62, EARTHQUAKE
	dbw 68, OUTRAGE
	end_learnset

MunchlaxEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, SNORLAX
	end_evolutions
	dbw 1, METRONOME
	dbw 1, TACKLE
	dbw 4, DEFENSE_CURL
	dbw 8, AMNESIA
	dbw 12, LICK
	dbw 17, RAGE
	dbw 21, TAKE_DOWN
	dbw 25, ROLLOUT
	dbw 29, HEADBUTT
	dbw 32, REST
	dbw 34, SNORE
	dbw 41, BELLY_DRUM
	dbw 52, CRUNCH
	end_learnset

RioluEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_MORNDAY, LUCARIO
	end_evolutions
	dbw 1, QUICK_ATTACK
	dbw 1, FORESIGHT
	dbw 1, ENDURE
	dbw 6, COUNTER
	dbw 11, GROWTH_PUNCH
	dbw 15, LOW_KICK
	dbw 19, REVERSAL
	dbw 24, SCREECH
	dbw 29, MIMIC
	dbw 35, VITAL_THROW
	dbw 41, DRAIN_PUNCH
	dbw 47, NASTY_PLOT
	dbw 55, FOCUS_BLAST
	end_learnset

LucarioEvosAttacks:
	end_evolutions
	dbw 1, METAL_CLAW
	dbw 1, QUICK_ATTACK
	dbw 1, FORESIGHT
	dbw 6, COUNTER
	dbw 11, GROWTH_PUNCH
	dbw 15, SWORDS_DANCE
	dbw 19, SCREECH
	dbw 24, BONE_CLUB
	dbw 29, PROTECT
	dbw 33, DRAIN_PUNCH
	dbw 37, CALM_MIND
	dbw 42, FLASH_CANNON
	dbw 45, AURA_SPHERE
	dbw 47, FOCUS_BLAST
	dbw 51, CROSS_CHOP
	dbw 55, DRAGON_PULSE
	dbw 60, EXTREMESPEED
	end_learnset

MantykeEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, MANTINE
	end_evolutions
	dbw 1, TACKLE
	dbw 1, WATER_GUN
	dbw 5, GUST
	dbw 9, SUPERSONIC
	dbw 14, BUBBLEBEAM
	dbw 17, CONFUSE_RAY
	dbw 20, AQUA_JET
	dbw 24, WING_ATTACK
	dbw 27, AGILITY
	dbw 30, HEADBUTT
	dbw 33, AERIAL_ACE
	dbw 36, WATER_PULSE
	dbw 40, AIR_SLASH
	dbw 46, MIRROR_COAT
	dbw 52, HYDRO_PUMP
	end_learnset

WeavileEvosAttacks:
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 5, POWDER_SNOW
	dbw 8, QUICK_ATTACK
	dbw 11, FURY_STRIKES
	dbw 14, FEINT_ATTACK
	dbw 16, ICE_SHARD
	dbw 18, ICY_WIND
	dbw 22, BEAT_UP
	dbw 25, METAL_CLAW
	dbw 28, AGILITY
	dbw 30, KNOCK_OFF
	dbw 32, SLASH
	dbw 36, HAIL
	dbw 40, ICE_BEAM
	dbw 44, NASTY_PLOT
	dbw 48, HEALINGLIGHT
	dbw 52, X_SCISSOR
	dbw 56, NIGHT_SLASH
	dbw 60, ICICLE_CRASH
	dbw 64, DARK_LARIAT
	end_learnset

MagnezoneEvosAttacks:
	end_evolutions
	dbw 1, TRI_ATTACK
	dbw 1, SUPERSONIC
	dbw 1, TACKLE
	dbw 5, THUNDERSHOCK
	dbw 8, THUNDER_WAVE
	dbw 11, FLASH
	dbw 14, LIGHT_SCREEN
	dbw 17, SONICBOOM
	dbw 20, SPARK
	dbw 24, SWIFT
	dbw 27, SCREECH
	dbw 29, TRI_ATTACK
	dbw 31, MIRROR_SHOT
	dbw 34, CHARGE_BEAM
	dbw 37, AGILITY
	dbw 41, THUNDERBOLT
	dbw 44, LOCK_ON
	dbw 47, IRON_BASH
	dbw 51, ZAP_CANNON
	dbw 55, FLASH_CANNON
	end_learnset

LickilickyEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LICK
	dbw 1, DEFENSE_CURL
	dbw 7, ROLLOUT
	dbw 12, SUPERSONIC
	dbw 15, WRAP
	dbw 19, DISABLE
	dbw 23, HEADBUTT
	dbw 27, SCREECH
	dbw 30, STOMP
	dbw 33, ZEN_HEADBUTT
	dbw 37, SLAM
	dbw 42, BELLY_DRUM
	dbw 46, BODY_SLAM
	dbw 50, GIGA_IMPACT
	dbw 53, POWER_WHIP
	end_learnset

RhyperiorEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 6, HORN_ATTACK
	dbw 10, ROCK_THROW
	dbw 14, MAGNITUDE
	dbw 18, FURY_STRIKES
	dbw 22, STOMP
	dbw 26, SCARY_FACE
	dbw 30, BULLDOZE
	dbw 34, ROCK_TOMB
	dbw 38, TAKE_DOWN
	dbw 48, ROCK_SLIDE
	dbw 50, ROCK_BLAST
	dbw 56, EARTHQUAKE
	dbw 60, MEGAHORN
	dbw 64, STONE_EDGE
	end_learnset

TangrowthEvosAttacks:
	end_evolutions
	dbw 1, CONSTRICT
	dbw 4, SLEEP_POWDER
	dbw 7, ABSORB
	dbw 10, WRAP
	dbw 13, POISONPOWDER
	dbw 15, VINE_WHIP
	dbw 18, GROWTH
	dbw 21, MEGA_DRAIN
	dbw 24, STUN_SPORE
	dbw 27, HEALINGLIGHT
	dbw 28, KNOCK_OFF
	dbw 32, SLAM
	dbw 37, GIGA_DRAIN
	dbw 43, ANCIENTPOWER
	dbw 48, BODY_SLAM
	dbw 52, ENERGY_BALL
	dbw 56, POWER_WHIP
	end_learnset

ElectivireEvosAttacks:
	end_evolutions
	dbw 1, QUICK_ATTACK
	dbw 1, LEER
	dbw 1, THUNDERSHOCK
	dbw 6, DOUBLE_KICK
	dbw 9, THUNDER_WAVE		
	dbw 12, LOW_KICK
	dbw 15, SWIFT
	dbw 18, MACH_PUNCH
	dbw 21, SPARK
	dbw 24, GROWTH_PUNCH
	dbw 27, LIGHT_SCREEN
	dbw 30, THUNDERPUNCH
	dbw 33, VITAL_THROW
	dbw 36, CHARGE_BEAM
	dbw 39, SCREECH
	dbw 42, CROSS_CHOP
	dbw 45, THUNDERBOLT
	dbw 48, FOCUS_BLAST
	dbw 51, THUNDER
	dbw 54, WILD_CHARGE
	dbw 58, CLOSE_COMBAT
	end_learnset

MagmortarEvosAttacks:
	end_evolutions
	dbw 1, EMBER
	dbw 1, LEER
	dbw 6, SMOG
	dbw 9, SMOKESCREEN
	dbw 12, ACID
	dbw 15, PURSUIT
	dbw 18, FIRE_SPIN
	dbw 21, SLUDGE
	dbw 24, FLAME_WHEEL
	dbw 27, CONFUSE_RAY
	dbw 30, FIRE_PUNCH
	dbw 33, FEINT_ATTACK
	dbw 36, POISON_JAB 
	dbw 39, FLAME_CHARGE
	dbw 42, SUNNY_DAY
	dbw 45, FLAMETHROWER
	dbw 48, GUNK_SHOT
	dbw 51, FIRE_BLAST
	end_learnset

TogekissEvosAttacks:
	end_evolutions
	dbw 1, DISARM_VOICE
	dbw 1, FUTURE_SIGHT
	dbw 1, AIR_SLASH
	dbw 1, EXTREMESPEED
	dbw 1, HURRICANE
	dbw 1, FRESH_SNACK
	dbw 1, MOONBLAST
	dbw 50, AURA_SPHERE
	end_learnset

YanmegaEvosAttacks:
	end_evolutions
	dbw 1, ANCIENTPOWER
	dbw 1, TACKLE
	dbw 1, LEECH_LIFE
	dbw 6, QUICK_ATTACK
	dbw 10, DOUBLE_TEAM
	dbw 14, SONICBOOM
	dbw 16, AERIAL_ACE
	dbw 20, BUG_BITE
	dbw 24, PROTECT
	dbw 28, TWISTER
	dbw 32, WING_ATTACK
	dbw 36, ANCIENTPOWER
	dbw 42, SILVER_WIND
	dbw 47, AIR_SLASH
	dbw 53, DRAGON_PULSE
	dbw 58, BUG_BUZZ
	dbw 64, HURRICANE
	end_learnset

LeafeonEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 1, TAIL_WHIP
	dbw 4, SAND_ATTACK
	dbw 7, DOUBLE_KICK
	dbw 10, SWIFT
	dbw 13, QUICK_ATTACK
	dbw 16, RAZOR_LEAF
	dbw 20, LEECH_SEED
	dbw 25, SLASH
	dbw 28, SEED_BOMB
	dbw 30, MEGA_DRAIN
	dbw 36, HEALINGLIGHT
	dbw 42, X_SCISSOR
	dbw 47, SWORDS_DANCE
	dbw 52, ENERGY_BALL
	end_learnset

GlaceonEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 1, TAIL_WHIP
	dbw 4, SAND_ATTACK
	dbw 7, DOUBLE_KICK
	dbw 10, SWIFT
	dbw 13, QUICK_ATTACK
	dbw 16, POWDER_SNOW
	dbw 20, ICY_WIND
	dbw 25, BITE
	dbw 30, AURORA_BEAM
	dbw 36, BARRIER
	dbw 42, MIRROR_COAT
	dbw 47, ICE_BEAM
	dbw 52, BLIZZARD
	end_learnset

GliscorEvosAttacks:
	end_evolutions
	dbw 1, POISON_JAB
	dbw 1, POISON_STING
	dbw 4, MUD_SLAP
	dbw 8, HARDEN
	dbw 12, QUICK_ATTACK
	dbw 16, AERIAL_ACE
	dbw 20, SAND_TOMB
	dbw 24, FEINT_ATTACK
	dbw 28, BUG_BITE
	dbw 30, KNOCK_OFF
	dbw 32, ACROBATICS
	dbw 36, SLASH
	dbw 45, WING_ATTACK
	dbw 47, DUAL_WINGBEAT
	dbw 50, EARTHQUAKE
	dbw 55, X_SCISSOR
	dbw 60, SWORDS_DANCE
	end_learnset

MamoswineEvosAttacks:
	end_evolutions
	dbw 1, ANCIENTPOWER
	dbw 1, PECK
	dbw 1, HORN_ATTACK
	dbw 1, FORESIGHT
	dbw 5, BITE
	dbw 8, POWDER_SNOW
	dbw 11, MUD_SLAP
	dbw 14, ENDURE
	dbw 16, ICE_SHARD
	dbw 18, MAGNITUDE
	dbw 21, ICY_WIND
	dbw 25, HAIL
	dbw 28, TAKE_DOWN
	dbw 32, FURY_STRIKES
	dbw 37, BULLDOZE
	dbw 41, EARTHQUAKE
	dbw 47, BLIZZARD
	dbw 54, ICICLE_CRASH
	dbw 60, AMNESIA
	dbw 65, SCARY_FACE
	end_learnset

PorygonZEvosAttacks:
	end_evolutions
	dbw 1, FLASH_CANNON
	dbw 1, CONVERSION
	dbw 1, TACKLE
	dbw 6, THUNDERSHOCK
	dbw 10, CONFUSION
	dbw 14, AGILITY
	dbw 17, RECOVER
	dbw 21, CHARGE_BEAM
	dbw 25, PSYBEAM
	dbw 28, BARRIER
	dbw 34, SIGNAL_BEAM
	dbw 39, AURORA_BEAM
	dbw 43, THUNDERBOLT
	dbw 51, TRI_ATTACK
	dbw 56, LOCK_ON
	dbw 62, ZAP_CANNON
	dbw 66, HYPER_BEAM
	end_learnset

DusknoirEvosAttacks:
	end_evolutions
	dbw 1, ICE_PUNCH
	dbw 1, FIRE_PUNCH
	dbw 1, THUNDERPUNCH
	dbw 1, WRAP
	dbw 1, LEER
	dbw 1, NIGHT_SHADE
	dbw 6, DISABLE
	dbw 9, FORESIGHT
	dbw 14, LICK
	dbw 17, CONFUSE_RAY
	dbw 22, SPITE
	dbw 25, PURSUIT
	dbw 30, CURSE
	dbw 33, WILL_O_WISP
	dbw 37, SHADOW_PUNCH
	dbw 40, SHADOW_CLAW
	dbw 42, HEX
	dbw 49, MEAN_LOOK
	dbw 54, POLTERGEIST
	dbw 58, SHADOW_BALL
	dbw 61, FUTURE_SIGHT
	end_learnset

FerroseedEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, FERROTHORN
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HARDEN
	dbw 6, ROLLOUT
	dbw 9, CURSE
	dbw 14, METAL_CLAW
	dbw 18, PIN_MISSILE
	dbw 21, RAPID_SPIN
	dbw 24, GYRO_BALL
	dbw 26, IRON_DEFENSE
	dbw 30, FLASH
	dbw 35, LEECH_SEED
	dbw 38, RAZOR_LEAF
	dbw 43, IRON_BASH
	dbw 48, SEED_BOMB
	dbw 52, FLASH_CANNON
	dbw 55, EXPLOSION
	end_learnset

FerrothornEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HARDEN
	dbw 6, ROLLOUT
	dbw 9, CURSE
	dbw 14, METAL_CLAW
	dbw 18, PIN_MISSILE
	dbw 21, RAPID_SPIN
	dbw 24, GYRO_BALL
	dbw 26, IRON_DEFENSE
	dbw 30, FLASH
	dbw 35, LEECH_SEED
	dbw 38, RAZOR_LEAF
	dbw 46, IRON_BASH
	dbw 50, SEED_BOMB
	dbw 56, POWER_WHIP
	dbw 61, FLASH_CANNON
	dbw 67, EXPLOSION
	end_learnset

GolettEvosAttacks:
	dbbw EVOLVE_LEVEL, 43, GOLURK
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LICK
	dbw 1, DEFENSE_CURL
	dbw 5, MUD_SLAP
	dbw 9, ROLLOUT
	dbw 13, NIGHT_SHADE
	dbw 17, IRON_DEFENSE
	dbw 21, MEGA_PUNCH
	dbw 23, SHADOW_PUNCH
	dbw 25, MAGNITUDE
	dbw 28, SHADOW_CLAW
	dbw 30, DYNAMICPUNCH
	dbw 35, HEX
	dbw 40, CURSE
	dbw 45, EARTHQUAKE
	dbw 50, DRAIN_PUNCH
	dbw 55, SHADOW_BALL
	dbw 60, POLTERGEIST
	end_learnset

GolurkEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LICK
	dbw 1, DEFENSE_CURL
	dbw 5, MUD_SLAP
	dbw 9, ROLLOUT
	dbw 13, NIGHT_SHADE
	dbw 17, IRON_DEFENSE
	dbw 21, MEGA_PUNCH
	dbw 23, SHADOW_PUNCH
	dbw 25, MAGNITUDE
	dbw 28, SHADOW_CLAW
	dbw 30, DYNAMICPUNCH
	dbw 35, HEX
	dbw 40, CURSE
	dbw 42, IRON_BASH
	dbw 50, EARTHQUAKE
	dbw 60, DRAIN_PUNCH
	dbw 65, POLTERGEIST
	dbw 70, SHADOW_BALL
	end_learnset

SylveonEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 5, SAND_ATTACK
	dbw 10, QUICK_ATTACK
	dbw 15, MUD_SLAP
	dbw 16, DISARM_VOICE
	dbw 20, SWIFT
	dbw 25, DRAIN_KISS
	dbw 30, CHARM
	dbw 36, FRESH_SNACK
	dbw 42, DAZZLINGLEAM
	dbw 47, LIGHT_SCREEN 
	dbw 52, MOONBLAST
	end_learnset

RattataAlolanEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, RATICATE_ALOLAN
	end_evolutions
	dbw 1, TACKLE
	dbw 1, LEER
	dbw 4, QUICK_ATTACK
	dbw 7, FOCUS_ENERGY
	dbw 10, BITE
	dbw 13, PURSUIT
	dbw 16, HYPER_FANG
	dbw 19, THIEF
	dbw 22, CRUNCH
	dbw 25, FEINT_ATTACK
	dbw 28, SUPER_FANG
	dbw 31, TAKE_DOWN
	dbw 34, COUNTER
	dbw 37, SUCKER_PUNCH
	dbw 40, DOUBLE_EDGE
	end_learnset

RaticateAlolanEvosAttacks:
	end_evolutions
	dbw 1, SWORDS_DANCE
	dbw 1, TACKLE
	dbw 1, LEER
	dbw 4, QUICK_ATTACK
	dbw 7, FOCUS_ENERGY
	dbw 10, BITE
	dbw 13, PURSUIT
	dbw 16, HYPER_FANG
	dbw 19, THIEF
	dbw 19, SCARY_FACE
	dbw 24, CRUNCH
	dbw 29, FEINT_ATTACK
	dbw 34, SUPER_FANG
	dbw 39, TAKE_DOWN
	dbw 44, COUNTER
	dbw 49, SUCKER_PUNCH
	dbw 54, DOUBLE_EDGE
	end_learnset

RaichuAlolanEvosAttacks:
	end_evolutions
	dbw 1, THUNDERSHOCK
	dbw 1, LEER
	dbw 1, QUICK_ATTACK
	dbw 1, THUNDERBOLT
	dbw 1, PSYCHIC_M
	dbw 1, REVERSAL
	end_learnset

SandshrewAlolanEvosAttacks:
	dbbw EVOLVE_ITEM, ICE_STONE, SANDSLASH_ALOLAN
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, DEFENSE_CURL
	dbw 3, FOCUS_ENERGY
	dbw 5, ICY_WIND
	dbw 9, RAPID_SPIN
	dbw 11, PIN_MISSILE
	dbw 14, METAL_CLAW
	dbw 17, SWIFT
	dbw 20, FURY_STRIKES
	dbw 23, ROLLOUT
	dbw 26, SLASH
	dbw 30, IRON_HEAD
	dbw 34, GYRO_BALL
	dbw 38, SWORDS_DANCE
	dbw 42, HAIL
	dbw 46, BLIZZARD
	end_learnset

SandslashAlolanEvosAttacks:
	end_evolutions
	dbw 1, ICICLE_SPEAR
	dbw 1, COUNTER
	dbw 1, MIRROR_COAT
	dbw 1, ICICLE_CRASH
	dbw 1, SLASH
	dbw 1, DEFENSE_CURL
	dbw 1, ROLLOUT
	dbw 1, METAL_CLAW
	dbw 48, HAIL
	dbw 53, BLIZZARD
	end_learnset

VulpixAlolanEvosAttacks:
	dbbw EVOLVE_ITEM, ICE_STONE, NINETALES_ALOLAN
	end_evolutions
	dbw 1, ICY_WIND
	dbw 4, GROWL
	dbw 7, ROAR
	dbw 9, CHARM
	dbw 10, POWDER_SNOW
	dbw 12, CONFUSE_RAY
	dbw 15, DISARM_VOICE
	dbw 18, NIGHT_SHADE
	dbw 20, HAIL
	dbw 23, FEINT_ATTACK
	dbw 26, HEX
	dbw 28, AURORA_BEAM
	dbw 31, EXTRASENSORY
	dbw 34, SAFEGUARD
	dbw 36, ICE_BEAM
	dbw 39, HYPNOSIS
	dbw 42, BLIZZARD
	dbw 44, SHADOW_BALL
	dbw 47, DISABLE
	dbw 50, MOONBLAST
	dbw 53, HEALINGLIGHT
	end_learnset

NinetalesAlolanEvosAttacks:
	end_evolutions
	dbw 1, DAZZLINGLEAM
	dbw 1, NASTY_PLOT
	dbw 1, ICE_BEAM
	dbw 1, POWDER_SNOW
	dbw 1, CONFUSE_RAY
	dbw 1, SAFEGUARD
	end_learnset

DiglettAlolanEvosAttacks:
	dbbw EVOLVE_LEVEL, 26, DUGTRIO_ALOLAN
	end_evolutions
	dbw 1, MUD_SLAP
	dbw 1, METAL_CLAW
	dbw 1, CHARM
	dbw 4, GROWL
	dbw 7, ASTONISH
	dbw 10, AGILITY
	dbw 14, MAGNITUDE
	dbw 18, BULLDOZE
	dbw 22, FEINT_ATTACK
	dbw 25, ANCIENTPOWER
	dbw 28, EARTH_POWER
	dbw 31, DIG
	dbw 35, IRON_HEAD
	dbw 37, SUCKER_PUNCH
	dbw 39, EARTHQUAKE
	dbw 43, NIGHT_SLASH
	end_learnset

DugtrioAlolanEvosAttacks:
	end_evolutions
	dbw 1, MUD_SLAP
	dbw 1, METAL_CLAW
	dbw 1, CHARM
	dbw 4, GROWL
	dbw 7, ASTONISH
	dbw 10, AGILITY
	dbw 14, MAGNITUDE
	dbw 18, BULLDOZE
	dbw 22, FEINT_ATTACK
	dbw 25, ANCIENTPOWER
	dbw 25, TRI_ATTACK
	dbw 30, EARTH_POWER
	dbw 35, DIG
	dbw 41, IRON_HEAD
	dbw 44, SUCKER_PUNCH
	dbw 47, EARTHQUAKE
	dbw 53, NIGHT_SLASH
	end_learnset

MeowthAlolanEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, PERSIAN_ALOLAN
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, GROWL
	dbw 6, BITE
	dbw 9, LICK
	dbw 12, ASTONISH
	dbw 14, FURY_STRIKES
	dbw 17, SCREECH
	dbw 22, FEINT_ATTACK
	dbw 25, PURSUIT
	dbw 30, PAY_DAY
	dbw 33, SLASH
	dbw 38, NASTY_PLOT
	dbw 41, THIEF
	dbw 46, CHARM
	dbw 49, NIGHT_SLASH
	dbw 55, DARK_PULSE
	end_learnset

PersianAlolanEvosAttacks:
	end_evolutions
	dbw 1, BUBBLEBEAM
	dbw 1, PLAY_ROUGH
	dbw 1, SCRATCH
	dbw 1, GROWL
	dbw 6, BITE
	dbw 9, LICK
	dbw 12, ASTONISH
	dbw 14, FURY_STRIKES
	dbw 17, SCREECH
	dbw 22, FEINT_ATTACK
	dbw 25, PURSUIT
	dbw 27, SWIFT
	dbw 32, POWER_GEM
	dbw 37, SLASH
	dbw 44, NASTY_PLOT
	dbw 49, THIEF
	dbw 56, CHARM
	dbw 61, NIGHT_SLASH
	dbw 65, DARK_PULSE
	dbw 69, NIGHT_DAZE
	end_learnset

GeodudeAlolanEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, GRAVELER_ALOLAN
	end_evolutions
	dbw 1, TACKLE
	dbw 1, DEFENSE_CURL
	dbw 4, THUNDERSHOCK
	dbw 6, RAPID_SPIN
	dbw 10, ROLLOUT
	dbw 12, SPARK
	dbw 16, ROCK_THROW
	dbw 18, ANCIENTPOWER
	dbw 22, THUNDERPUNCH
	dbw 24, ROCK_BLAST
	dbw 28, SANDSTORM
	dbw 30, ROCK_SLIDE
	dbw 34, WILD_CHARGE
	dbw 36, EXPLOSION
	dbw 40, TAKE_DOWN
	dbw 42, STONE_EDGE
	dbw 46, DOUBLE_EDGE
	end_learnset

GravelerAlolanEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, GOLEM_ALOLAN
	end_evolutions
	dbw 1, TACKLE
	dbw 1, DEFENSE_CURL
	dbw 4, THUNDERSHOCK
	dbw 6, RAPID_SPIN
	dbw 10, ROLLOUT
	dbw 12, SPARK
	dbw 16, ROCK_THROW
	dbw 18, ANCIENTPOWER
	dbw 22, THUNDERPUNCH
	dbw 24, ROCK_BLAST
	dbw 30, SANDSTORM
	dbw 34, ROCK_SLIDE
	dbw 40, WILD_CHARGE
	dbw 44, EXPLOSION
	dbw 50, TAKE_DOWN
	dbw 54, STONE_EDGE
	dbw 60, DOUBLE_EDGE
	end_learnset

GolemAlolanEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, DEFENSE_CURL
	dbw 4, THUNDERSHOCK
	dbw 6, RAPID_SPIN
	dbw 10, ROLLOUT
	dbw 12, SPARK
	dbw 16, ROCK_THROW
	dbw 18, ANCIENTPOWER
	dbw 22, THUNDERPUNCH
	dbw 24, ROCK_BLAST
	dbw 30, SANDSTORM
	dbw 34, ROCK_SLIDE
	dbw 40, WILD_CHARGE
	dbw 44, EXPLOSION
	dbw 50, TAKE_DOWN
	dbw 54, STONE_EDGE
	dbw 60, GYRO_BALL
	dbw 66, DOUBLE_EDGE
	end_learnset

GrimerAlolanEvosAttacks:
	dbbw EVOLVE_LEVEL, 38, MUK_ALOLAN
	end_evolutions
	dbw 1, TACKLE
	dbw 1, ACID
	dbw 4, DEFENSE_CURL
	dbw 7, BITE
	dbw 12, DISABLE
	dbw 15, SLUDGE
	dbw 18, HAZE
	dbw 21, MINIMIZE
	dbw 26, FEINT_ATTACK
	dbw 29, KNOCK_OFF
	dbw 32, CRUNCH
	dbw 37, SCREECH
	dbw 40, GUNK_SHOT
	dbw 43, PAIN_SPLIT
	dbw 46, TOXIC_SPIKES
	dbw 49, DARK_LARIAT
	end_learnset

MukAlolanEvosAttacks:
	end_evolutions
	dbw 1, MOONBLAST
	dbw 1, TACKLE
	dbw 1, ACID
	dbw 4, DEFENSE_CURL
	dbw 7, BITE
	dbw 12, DISABLE
	dbw 15, SLUDGE
	dbw 18, HAZE
	dbw 21, MINIMIZE
	dbw 26, FEINT_ATTACK
	dbw 29, KNOCK_OFF
	dbw 32, CRUNCH
	dbw 37, SCREECH
	dbw 40, GUNK_SHOT
	dbw 46, PAIN_SPLIT
	dbw 49, DARK_LARIAT
	dbw 52, TOXIC_SPIKES
	end_learnset

ExeggutorAlolanEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, HYPNOSIS
	dbw 1, CONFUSION
	dbw 1, DRAGON_PULSE
	dbw 17, DRAGON_RAGE
	dbw 22, BREAK_SWIPE
	dbw 27, ZEN_HEADBUTT
	dbw 37, ENERGY_BALL
	dbw 47, OUTRAGE
	dbw 57, POWER_WHIP
	end_learnset

MarowakAlolanEvosAttacks:
	end_evolutions
	dbw 1, SWORDS_DANCE
	dbw 1, GROWL
	dbw 3, TACKLE
	dbw 7, ASTONISH
	dbw 11, FIRE_SPIN
	dbw 13, LEER
	dbw 17, HEX
	dbw 21, BONE_CLUB
	dbw 23, WILL_O_WISP
	dbw 27, SHADOW_CLAW
	dbw 30, BONEMERANG
	dbw 33, THRASH
	dbw 37, KNOCK_OFF
	dbw 43, ACROBATICS
	dbw 49, ROCK_SMASH
	dbw 53, FLARE_BLITZ
	dbw 59, PAIN_SPLIT
	dbw 62, POLTERGEIST
	dbw 65, OUTRAGE
	end_learnset

MeowthGalarianEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, PERRSERKER
	end_evolutions
	dbw 1, LICK
	dbw 1, GROWL
	dbw 4, HONE_CLAWS
	dbw 6, ASTONISH
	dbw 8, SCRATCH
	dbw 12, PAY_DAY
	dbw 16, METAL_CLAW
	dbw 20, PURSUIT
	dbw 24, SWAGGER
	dbw 29, FURY_STRIKES
	dbw 32, SCREECH
	dbw 36, SLASH
	dbw 40, CRUNCH
	dbw 44, THRASH
	end_learnset

PonytaGalarianEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, RAPIDASH_GALARIAN
	end_evolutions
	dbw 1, GROWL
	dbw 1, TACKLE
	dbw 4, LEER
	dbw 9, CONFUSION
	dbw 13, DISARM_VOICE
	dbw 17, STOMP
	dbw 21, HEALINGLIGHT
	dbw 25, PSYBEAM
	dbw 27, PSYCHO_CUT
	dbw 29, TAKE_DOWN
	dbw 33, DAZZLINGLEAM
	dbw 37, AGILITY
	dbw 41, PSYCHIC_M
	dbw 45, EXTREMESPEED
	dbw 49, MOONBLAST
	end_learnset

RapidashGalarianEvosAttacks:
	end_evolutions
	dbw 1, MEGAHORN
	dbw 1, GROWL
	dbw 1, TACKLE
	dbw 4, LEER
	dbw 9, CONFUSION
	dbw 13, DISARM_VOICE
	dbw 17, STOMP
	dbw 21, HEALINGLIGHT
	dbw 25, PSYBEAM
	dbw 27, PSYCHO_CUT
	dbw 29, TAKE_DOWN
	dbw 33, DAZZLINGLEAM
	dbw 37, AGILITY
	dbw 39, PLAY_ROUGH
	dbw 41, PSYCHIC_M
	dbw 45, EXTREMESPEED
	dbw 49, MOONBLAST
	end_learnset

SlowpokeGalarianEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, SLOWBRO_GALARIAN
	dbbw EVOLVE_ITEM, KINGS_ROCK, SLOWKING_GALARIAN
	end_evolutions
	dbw 1, CURSE
	dbw 1, TACKLE
	dbw 5, GROWL
	dbw 9, ACID
	dbw 14, CONFUSION
	dbw 19, DISABLE
	dbw 23, HEADBUTT
	dbw 28, WATER_PULSE
	dbw 32, ZEN_HEADBUTT
	dbw 36, SAFEGUARD
	dbw 41, AMNESIA
	dbw 45, PSYCHIC_M
	dbw 49, RAIN_DANCE
	dbw 54, BELLY_DRUM
	dbw 58, RECOVER
	end_learnset

SlowbroGalarianEvosAttacks:
	end_evolutions
	dbw 1, CURSE
	dbw 1, TACKLE
	dbw 5, GROWL
	dbw 9, ACID
	dbw 14, CONFUSION
	dbw 19, DISABLE
	dbw 23, HEADBUTT
	dbw 28, WATER_PULSE
	dbw 31, GUNK_SHOT
	dbw 32, ZEN_HEADBUTT
	dbw 36, SAFEGUARD
	dbw 39, POWER_GEM
	dbw 43, AMNESIA
	dbw 49, PSYCHIC_M
	dbw 55, RAIN_DANCE
	dbw 62, BELLY_DRUM
	dbw 68, RECOVER
	end_learnset

FarfetchDGalarianEvosAttacks:
	dbbbw EVOLVE_HELD_LEVEL, LEEK, 30, SIRFETCH_D
	end_evolutions
	dbw 1, PECK
	dbw 1, MUD_SLAP
	dbw 5, LEER
	dbw 10, QUICK_ATTACK
	dbw 15, ROCK_SMASH
	dbw 15, REVERSAL
	dbw 20, FEINT_ATTACK
	dbw 25, PROTECT
	dbw 30, THIEF
	dbw 33, KNOCK_OFF
	dbw 35, STEEL_WING
	dbw 40, NIGHT_SLASH
	dbw 45, SWORDS_DANCE
	dbw 50, BODY_SLAM
	dbw 55, POISON_JAB
	dbw 60, CLOSE_COMBAT
	dbw 65, BRAVE_BIRD
	end_learnset

WeezingGalarianEvosAttacks:
	end_evolutions
	dbw 1, SAFEGUARD
	dbw 1, TACKLE
	dbw 4, GUST
	dbw 7, SMOKESCREEN
	dbw 12, ENDURE
	dbw 15, WILL_O_WISP
	dbw 18, SCREECH
	dbw 23, RAGE
	dbw 26, HAZE
	dbw 29, GYRO_BALL
	dbw 34, PLAY_ROUGH
	dbw 40, EXPLOSION
	dbw 46, DESTINY_BOND
	dbw 51, PAIN_SPLIT
	dbw 57, MOONBLAST
	end_learnset

MrMimeGalarianEvosAttacks:
	dbbw EVOLVE_LEVEL, 42, MR__RIME
	end_evolutions
	dbw 1, BARRIER
	dbw 1, CONFUSION
	dbw 10, POWDER_SNOW
	dbw 14, SUBSTITUTE
	dbw 18, DOUBLE_KICK
	dbw 21, LIGHT_SCREEN
	dbw 21, REFLECT
	dbw 25, ICY_WIND
	dbw 30, ENCORE
	dbw 34, PSYBEAM
	dbw 38, AURORA_BEAM
	dbw 42, SUCKER_PUNCH
	dbw 46, BATON_PASS
	dbw 50, SAFEGUARD
	dbw 54, ICE_BEAM
	dbw 58, PSYCHIC_M
	end_learnset

ArticunoGalarianEvosAttacks:
	end_evolutions
	dbw 1, GUST
	dbw 1, CONFUSION
	dbw 1, LEER
	dbw 8, SAFEGUARD
	dbw 15, HYPNOSIS
	dbw 22, EXTRASENSORY
	dbw 29, ANCIENTPOWER
	dbw 36, AGILITY
	dbw 43, PSYCHIC_M
	dbw 50, AIR_SLASH
	dbw 57, DREAM_EATER
	dbw 64, REFLECT
	dbw 71, FUTURE_SIGHT
	dbw 78, BRAVE_BIRD
	dbw 85, RECOVER
	dbw 92, HURRICANE
	end_learnset

ZapdosGalarianEvosAttacks:
	end_evolutions
	dbw 1, PECK
	dbw 1, LOW_KICK
	dbw 1, LEER
	dbw 8, FOCUS_ENERGY
	dbw 15, PROTECT
	dbw 22, COUNTER
	dbw 29, ANCIENTPOWER
	dbw 36, AGILITY
	dbw 43, ROCK_SMASH
	dbw 50, DRILL_PECK
	dbw 57, BULK_UP
	dbw 64, LIGHT_SCREEN
	dbw 71, CLOSE_COMBAT
	dbw 78, BRAVE_BIRD
	dbw 85, HI_JUMP_KICK
	dbw 92, HURRICANE
	dbw 99, REVERSAL
	end_learnset

MoltresGalarianEvosAttacks:
	end_evolutions
	dbw 1, GUST
	dbw 1, PURSUIT
	dbw 1, LEER
	dbw 8, FEINT_ATTACK
	dbw 15, SAFEGUARD
	dbw 22, WING_ATTACK
	dbw 29, ANCIENTPOWER
	dbw 36, AGILITY
	dbw 43, SUCKER_PUNCH
	dbw 50, AIR_SLASH
	dbw 57, NASTY_PLOT
	dbw 64, DARK_PULSE
	dbw 71, HEX
	dbw 78, BRAVE_BIRD
	dbw 85, PAIN_SPLIT
	dbw 92, HURRICANE
	dbw 99, NIGHT_SLASH
	end_learnset

SlowkingGalarianEvosAttacks:
	end_evolutions
	dbw 1, HEX
	dbw 1, POWER_GEM
	dbw 1, HIDDEN_POWER
	dbw 1, CURSE
	dbw 1, TACKLE
	dbw 5, GROWL
	dbw 9, ACID
	dbw 14, CONFUSION
	dbw 19, DISABLE
	dbw 23, HEADBUTT
	dbw 28, WATER_PULSE
	dbw 32, ZEN_HEADBUTT
	dbw 36, NASTY_PLOT
	dbw 41, SWAGGER
	dbw 45, PSYCHIC_M
	dbw 49, RAIN_DANCE
	dbw 54, BELLY_DRUM
	dbw 58, RECOVER
	end_learnset

CorsolaGalarianEvosAttacks:
	dbbw EVOLVE_LEVEL, 38, CURSOLA
	end_evolutions
	dbw 1, TACKLE
	dbw 1, DEFENSE_CURL
	dbw 5, ASTONISH
	dbw 10, DISABLE
	dbw 15, HAZE
	dbw 20, ANCIENTPOWER
	dbw 25, HEX
	dbw 30, CURSE
	dbw 35, GIGA_DRAIN
	dbw 40, POWER_GEM
	dbw 45, NIGHT_SHADE
	dbw 50, HYDRO_PUMP
	dbw 55, MIRROR_COAT
	end_learnset

PerrserkerEvosAttacks:
	end_evolutions
	dbw 1, COUNTER
	dbw 1, PLAY_ROUGH
	dbw 1, LICK
	dbw 1, GROWL
	dbw 1, HONE_CLAWS
	dbw 1, SCRATCH
	dbw 6, ASTONISH
	dbw 12, PAY_DAY
	dbw 16, METAL_CLAW
	dbw 20, PURSUIT
	dbw 24, SWAGGER
	dbw 27, IRON_HEAD
	dbw 31, FURY_STRIKES
	dbw 36, SCREECH
	dbw 42, SLASH
	dbw 48, CRUNCH
	dbw 54, THRASH
	dbw 60, CLOSE_COMBAT
	end_learnset

CursolaEvosAttacks:
	end_evolutions
	dbw 1, PERISH_SONG
	dbw 1, TACKLE
	dbw 1, DEFENSE_CURL
	dbw 1, ASTONISH
	dbw 1, DISABLE
	dbw 15, HAZE
	dbw 20, ANCIENTPOWER
	dbw 25, HEX
	dbw 30, CURSE
	dbw 35, GIGA_DRAIN
	dbw 40, POWER_GEM
	dbw 45, NIGHT_SHADE
	dbw 50, HYDRO_PUMP
	dbw 55, MIRROR_COAT
	end_learnset

SirfetchDEvosAttacks:
	end_evolutions
	dbw 1, CUT
	dbw 1, QUICK_ATTACK
	dbw 1, PECK
	dbw 1, MUD_SLAP
	dbw 1, LEER
	dbw 15, ROCK_SMASH
	dbw 15, REVERSAL
	dbw 20, FEINT_ATTACK
	dbw 25, PROTECT
	dbw 29, COUNTER
	dbw 30, THIEF
	dbw 33, KNOCK_OFF
	dbw 35, STEEL_WING
	dbw 40, NIGHT_SLASH
	dbw 45, SWORDS_DANCE
	dbw 50, BODY_SLAM
	dbw 55, POISON_JAB
	dbw 60, CLOSE_COMBAT
	dbw 65, BRAVE_BIRD
	dbw 70, GIGA_IMPACT
	end_learnset

MrRimeEvosAttacks:
	end_evolutions
	dbw 1, BARRIER
	dbw 1, CONFUSION
	dbw 10, POWDER_SNOW
	dbw 14, SUBSTITUTE
	dbw 18, DOUBLE_KICK
	dbw 21, LIGHT_SCREEN
	dbw 21, REFLECT
	dbw 25, ICY_WIND
	dbw 30, ENCORE
	dbw 34, PSYBEAM
	dbw 38, AURORA_BEAM
	dbw 42, SUCKER_PUNCH
	dbw 46, BATON_PASS
	dbw 50, SAFEGUARD
	dbw 54, ICE_BEAM
	dbw 58, PSYCHIC_M
	end_learnset

GrowlitheHisuianEvosAttacks:
	dbbw EVOLVE_ITEM, FIRE_STONE, ARCANINE_HISUIAN
	end_evolutions
	dbw 1, GROWL
	dbw 1, BITE
	dbw 1, ROAR
	dbw 6, EMBER
	dbw 8, LEER
	dbw 10, SAFEGUARD
	dbw 12, BATON_PASS
	dbw 17, FIRE_SPIN
	dbw 19, REVERSAL
	dbw 21, ROCK_BLAST
	dbw 23, TAKE_DOWN
	dbw 28, FLAME_CHARGE
	dbw 30, AGILITY
	dbw 32, ROCK_SLIDE
	dbw 34, FLAMETHROWER
	dbw 39, CRUNCH
	dbw 41, POWER_GEM
	dbw 43, OUTRAGE
	dbw 45, PLAY_ROUGH
	dbw 49, FLARE_BLITZ
	end_learnset

ArcanineHisuianEvosAttacks:
	end_evolutions
	dbw 1, EXTREMESPEED
	dbw 1, BULK_UP
	dbw 1, GROWL
	dbw 1, BITE
	dbw 1, ROAR
	dbw 1, FLAME_CHARGE
	dbw 1, TAKE_DOWN
	dbw 50, FLARE_BLITZ
	end_learnset

VoltorbHisuianEvosAttacks:
	dbbw EVOLVE_ITEM, LEAF_STONE, ELECTRODE_HISUIAN
	end_evolutions
	dbw 1, TACKLE
	dbw 1, THUNDERSHOCK
	dbw 1, ABSORB
	dbw 4, SONICBOOM
	dbw 6, AGILITY
	dbw 9, SPARK
	dbw 11, ROLLOUT
	dbw 13, SCREECH
	dbw 16, THUNDER_WAVE
	dbw 20, SWIFT
	dbw 22, THUNDERBOLT
	dbw 26, ENERGY_BALL
	dbw 29, LIGHT_SCREEN
	dbw 34, EXPLOSION
	dbw 37, THUNDER
	dbw 41, SOLARBEAM
	dbw 46, GYRO_BALL
	dbw 48, MIRROR_COAT
	end_learnset

ElectrodeHisuianEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, THUNDERSHOCK
	dbw 1, ABSORB
	dbw 4, SONICBOOM
	dbw 6, AGILITY
	dbw 9, SPARK
	dbw 11, ROLLOUT
	dbw 13, SCREECH
	dbw 16, THUNDER_WAVE
	dbw 20, SWIFT
	dbw 22, THUNDERBOLT
	dbw 26, ENERGY_BALL
	dbw 29, LIGHT_SCREEN
	dbw 36, EXPLOSION
	dbw 41, THUNDER
	dbw 47, SOLARBEAM
	dbw 54, GYRO_BALL
	dbw 58, MIRROR_COAT
	end_learnset

TyphlosionHisuianEvosAttacks:
	end_evolutions
	dbw 1, SHADOW_CLAW
	dbw 1, ASTONISH
	dbw 1, TACKLE
	dbw 1, LEER
	dbw 6, SMOKESCREEN
	dbw 10, EMBER
	dbw 13, QUICK_ATTACK
	dbw 20, DEFENSE_CURL
	dbw 24, FLAME_CHARGE
	dbw 31, SWIFT
	dbw 35, HEX
	dbw 43, WILL_O_WISP
	dbw 48, FLAMETHROWER
	dbw 56, SHADOW_BALL
	dbw 61, ROLLOUT
	dbw 69, DOUBLE_EDGE
	dbw 74, DARK_PULSE
	dbw 81, FLARE_BLITZ
	end_learnset

QwilfishHisuianEvosAttacks:
	dbbw EVOLVE_LEVEL, 33, OVERQWIL
	end_evolutions
	dbw 1, AQUA_JET
	dbw 1, SPIKES
	dbw 1, TACKLE
	dbw 1, POISON_STING
	dbw 5, DEFENSE_CURL
	dbw 9, MINIMIZE
	dbw 13, PIN_MISSILE
	dbw 17, ROLLOUT
	dbw 21, TOXIC_SPIKES
	dbw 25, PAIN_SPLIT
	dbw 29, REVERSAL
	dbw 33, WATER_PULSE
	dbw 37, CRUNCH
	dbw 41, TAKE_DOWN
	dbw 45, AQUA_TAIL
	dbw 49, POISON_JAB
	dbw 53, DESTINY_BOND
	dbw 57, EXPLOSION
	dbw 61, DOUBLE_EDGE
	end_learnset

SneaselHisuianEvosAttacks:
	dbbbw EVOLVE_HELD_TIME, RAZOR_CLAW, TR_MORNDAY, SNEASLER
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 1, BITE
	dbw 8, QUICK_ATTACK
	dbw 10, FEINT_ATTACK
	dbw 14, LOW_KICK
	dbw 16, FURY_STRIKES
	dbw 18, ICE_SHARD
	dbw 20, AGILITY
	dbw 22, METAL_CLAW
	dbw 25, HONE_CLAWS
	dbw 28, POISON_JAB
	dbw 32, SCREECH
	dbw 35, SLASH
	dbw 40, SWORDS_DANCE
	dbw 44, X_SCISSOR
	dbw 47, CLOSE_COMBAT
	dbw 50, GUNK_SHOT
	end_learnset

KleavorEvosAttacks:
	end_evolutions
	dbw 1, ROCK_THROW
	dbw 1, QUICK_ATTACK
	dbw 1, LEER
	dbw 5, FOCUS_ENERGY
	dbw 9, PURSUIT
	dbw 13, FALSE_SWIPE
	dbw 17, AGILITY
	dbw 21, AERIAL_ACE
	dbw 25, BUG_BITE
	dbw 29, SLASH
	dbw 33, GLARE
	dbw 37, DEFENSE_CURL
	dbw 41, X_SCISSOR
	dbw 45, CRUNCH
	dbw 49, CLOSE_COMBAT
	dbw 50, STONE_EDGE
	dbw 57, SWORDS_DANCE
	end_learnset

UrsalunaEvosAttacks:
	end_evolutions
	dbw 1, BULLDOZE
	dbw 1, THIEF
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 1, LICK
	dbw 1, FOCUS_ENERGY
	dbw 8, FURY_STRIKES
	dbw 15, FEINT_ATTACK
	dbw 22, BELLY_DRUM
	dbw 25, PLAY_ROUGH
	dbw 29, SLASH
	dbw 38, SCARY_FACE
	dbw 47, REST
	dbw 49, CRUNCH
	dbw 57, EARTHQUAKE
	dbw 58, THRASH
	dbw 67, CLOSE_COMBAT
	dbw 76, DOUBLE_EDGE
	end_learnset

SneaslerEvosAttacks:
	end_evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 1, BITE
	dbw 8, QUICK_ATTACK
	dbw 10, FEINT_ATTACK
	dbw 14, LOW_KICK
	dbw 16, FURY_STRIKES
	dbw 18, ICE_SHARD
	dbw 20, AGILITY
	dbw 22, METAL_CLAW
	dbw 25, HONE_CLAWS
	dbw 28, POISON_JAB
	dbw 32, SCREECH
	dbw 35, SLASH
	dbw 40, SWORDS_DANCE
	dbw 44, X_SCISSOR
	dbw 47, CLOSE_COMBAT
	dbw 50, GUNK_SHOT
	end_learnset

OverqwilEvosAttacks:
	end_evolutions
	dbw 1, AQUA_JET
	dbw 1, SPIKES
	dbw 1, TACKLE
	dbw 1, POISON_STING
	dbw 5, DEFENSE_CURL
	dbw 9, MINIMIZE
	dbw 13, PIN_MISSILE
	dbw 17, ROLLOUT
	dbw 21, TOXIC_SPIKES
	dbw 25, PAIN_SPLIT
	dbw 29, REVERSAL
	dbw 33, WATER_PULSE
	dbw 37, CRUNCH
	dbw 41, TAKE_DOWN
	dbw 45, AQUA_TAIL
	dbw 49, POISON_JAB
	dbw 53, DESTINY_BOND
	dbw 57, EXPLOSION
	dbw 61, DOUBLE_EDGE
	end_learnset

TaurosPaldeanEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 3, LEER
	dbw 5, RAGE
	dbw 8, HEADBUTT
	dbw 11, SCARY_FACE
	dbw 15, PURSUIT
	dbw 19, REST
	dbw 24, DOUBLE_KICK
	dbw 29, FOCUS_ENERGY
	dbw 35, TAKE_DOWN
	dbw 41, ZEN_HEADBUTT
	dbw 48, SWAGGER
	dbw 55, THRASH
	dbw 63, DOUBLE_EDGE
	dbw 71, CLOSE_COMBAT
	dbw 80, OUTRAGE
	end_learnset

TaurosPaldeanFireEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 3, LEER
	dbw 5, RAGE
	dbw 8, HEADBUTT
	dbw 11, SCARY_FACE
	dbw 15, FLAME_CHARGE
	dbw 19, REST
	dbw 24, DOUBLE_KICK
	dbw 29, FOCUS_ENERGY
	dbw 35, TAKE_DOWN
	dbw 41, ZEN_HEADBUTT
	dbw 48, SWAGGER
	dbw 55, THRASH
	dbw 63, FLARE_BLITZ
	dbw 71, CLOSE_COMBAT
	dbw 80, OUTRAGE
	end_learnset

TaurosPaldeanWaterEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 3, LEER
	dbw 5, RAGE
	dbw 8, HEADBUTT
	dbw 11, SCARY_FACE
	dbw 15, AQUA_JET
	dbw 19, REST
	dbw 24, DOUBLE_KICK
	dbw 29, FOCUS_ENERGY
	dbw 35, TAKE_DOWN
	dbw 41, ZEN_HEADBUTT
	dbw 48, SWAGGER
	dbw 55, THRASH
	dbw 63, AQUA_TAIL
	dbw 71, CLOSE_COMBAT
	dbw 80, OUTRAGE
	end_learnset

WooperPaldeanEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, CLODSIRE
	end_evolutions
	dbw 1, MUD_SLAP
	dbw 1, LEER
	dbw 5, TACKLE
	dbw 9, POISON_STING
	dbw 15, HEADBUTT
	dbw 17, BULLDOZE
	dbw 19, RECOVER
	dbw 23, AMNESIA
	dbw 29, BELLY_DRUM
	dbw 33, EARTHQUAKE
	dbw 37, POISON_JAB
	dbw 43, TOXIC_SPIKES
	dbw 47, GUNK_SHOT
	end_learnset

ClodsireEvosAttacks:
	end_evolutions
	dbw 1, MUD_SLAP
	dbw 1, LEER
	dbw 5, TACKLE
	dbw 9, POISON_STING
	dbw 15, HEADBUTT
	dbw 17, BULLDOZE
	dbw 19, RECOVER
	dbw 19, MEGAHORN
	dbw 24, AMNESIA
	dbw 31, BELLY_DRUM
	dbw 36, EARTHQUAKE
	dbw 41, POISON_JAB
	dbw 48, TOXIC_SPIKES
	dbw 53, GUNK_SHOT
	end_learnset

WyrdeerEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 4, LEER
	dbw 7, HORN_ATTACK
	dbw 10, HYPNOSIS
	dbw 13, STOMP
	dbw 16, SAND_ATTACK
	dbw 19, CONFUSION
	dbw 21, TAKE_DOWN
	dbw 24, CONFUSE_RAY
	dbw 27, NASTY_PLOT
	dbw 31, PSYBEAM
	dbw 35, BODY_SLAM
	dbw 40, ZEN_HEADBUTT
	dbw 45, PSYCHIC_M
	dbw 50, MEGAHORN
	end_learnset

AnnihilapeEvosAttacks:
	end_evolutions
	dbw 1, SHADOW_CLAW
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 1, LOW_KICK
	dbw 5, FURY_STRIKES
	dbw 10, KARATE_CHOP
	dbw 14, PURSUIT
	dbw 18, SEISMIC_TOSS
	dbw 22, SWAGGER
	dbw 25, CROSS_CHOP
	dbw 27, RAGE
	dbw 31, REVERSAL
	dbw 35, FEINT_ATTACK
	dbw 37, SHADOW_PUNCH
	dbw 39, THRASH
	dbw 44, SCREECH
	dbw 48, OUTRAGE
	dbw 53, MEGA_PUNCH
	dbw 58, CLOSE_COMBAT
	dbw 62, POLTERGEIST
	end_learnset

FarigirafEvosAttacks:
	end_evolutions
	dbw 1, TACKLE
	dbw 1, GROWL
	dbw 1, CONFUSION
	dbw 10, PURSUIT
	dbw 14, STOMP
	dbw 17, PSYBEAM
	dbw 22, AGILITY
	dbw 28, BATON_PASS
	dbw 32, ZEN_HEADBUTT
	dbw 36, DAZZLINGLEAM
	dbw 40, CRUNCH
	dbw 43, HYPER_VOICE
	dbw 46, PSYCHIC_M
	dbw 51, NASTY_PLOT
	end_learnset

DudunsparceEvosAttacks:
	end_evolutions
	dbw 1, RAGE
	dbw 1, DEFENSE_CURL
	dbw 6, ROLLOUT
	dbw 9, PURSUIT
	dbw 12, SCREECH
	dbw 15, MUD_SLAP
	dbw 18, ANCIENTPOWER
	dbw 21, DIG
	dbw 24, BULK_UP
	dbw 25, BREAK_SWIPE
	dbw 27, DRAGONBREATH
	dbw 30, SLAM
	dbw 33, GLARE
	dbw 36, BODY_SLAM
	dbw 39, AIR_SLASH
	dbw 43, EARTHQUAKE
	dbw 46, ENDURE
	dbw 49, GIGA_IMPACT
	dbw 52, DRAGON_PULSE
	end_learnset

SwabluEvosAttacks:
	dbbw EVOLVE_LEVEL, 35, ALTARIA
	end_evolutions
	dbw 1, PECK
	dbw 1, GROWL
	dbw 5, SING
	dbw 9, SAFEGUARD
	dbw 11, DISARM_VOICE
	dbw 14, MIST
	dbw 17, SWIFT
	dbw 21, WING_ATTACK
	dbw 25, TAKE_DOWN
	dbw 30, MIRROR_MOVE
	dbw 34, COTTON_SPORE
	dbw 38, DRAGON_PULSE
	dbw 42, PERISH_SONG
	dbw 44, HYPER_VOICE
	dbw 46, MOONBLAST
	end_learnset

AltariaEvosAttacks:
	end_evolutions
	dbw 1, PECK
	dbw 1, GROWL
	dbw 5, SING
	dbw 9, SAFEGUARD
	dbw 11, DISARM_VOICE
	dbw 14, MIST
	dbw 21, WING_ATTACK
	dbw 25, TAKE_DOWN
	dbw 30, MIRROR_MOVE
	dbw 34, COTTON_SPORE
	dbw 34, DRAGONBREATH
	dbw 40, DRAGON_PULSE
	dbw 46, HYPER_VOICE
	dbw 52, MOONBLAST
	dbw 56, PERISH_SONG
	dbw 59, HURRICANE
	dbw 63, OUTRAGE
	end_learnset

SnoruntEvosAttacks:
	dbbw EVOLVE_LEVEL, 42, GLALIE
	dbbw EVOLVE_ITEM, ICE_STONE, FROSLASS
	end_evolutions
	dbw 1, POWDER_SNOW
	dbw 1, LEER
	dbw 5, DOUBLE_TEAM
	dbw 10, ICE_SHARD
	dbw 14, ICY_WIND
	dbw 19, BITE
	dbw 28, HEADBUTT
	dbw 32, PROTECT
	dbw 37, AURORA_BEAM
	dbw 41, CRUNCH
	dbw 46, BLIZZARD
	dbw 50, HAIL
	end_learnset

GlalieEvosAttacks:
	end_evolutions
	dbw 1, POWDER_SNOW
	dbw 1, LEER
	dbw 5, DOUBLE_TEAM
	dbw 10, ICE_SHARD
	dbw 14, ICY_WIND
	dbw 19, BITE
	dbw 28, HEADBUTT
	dbw 32, PROTECT
	dbw 37, AURORA_BEAM
	dbw 41, CRUNCH
	dbw 41, ICICLE_CRASH
	dbw 48, BLIZZARD
	dbw 54, HAIL
	end_learnset

FroslassEvosAttacks:
	end_evolutions
	dbw 1, OMINOUS_WIND
	dbw 1, POWDER_SNOW
	dbw 1, LEER
	dbw 5, DOUBLE_TEAM
	dbw 10, ICE_SHARD
	dbw 14, ICY_WIND
	dbw 19, LICK
	dbw 23, DRAIN_KISS
	dbw 28, WILL_O_WISP
	dbw 32, CONFUSE_RAY
	dbw 37, AURORA_BEAM
	dbw 42, SHADOW_BALL
	dbw 48, BLIZZARD
	dbw 54, HAIL
	dbw 61, DESTINY_BOND
	end_learnset

AxewEvosAttacks:
	dbbw EVOLVE_LEVEL, 38, FRAXURE
	end_evolutions
	dbw 1, SCRATCH
	dbw 4, LEER
	dbw 7, PURSUIT
	dbw 10, DRAGON_RAGE
	dbw 16, SCARY_FACE
	dbw 20, SLASH
	dbw 22, BREAK_SWIPE
	dbw 24, FALSE_SWIPE
	dbw 28, DRAGONBREATH
	dbw 32, DRAGON_CLAW
	dbw 36, DRAGON_DANCE
	dbw 41, DRAGON_PULSE
	dbw 46, SWORDS_DANCE
	dbw 51, DRAGON_RUSH
	dbw 56, OUTRAGE
	dbw 61, GIGA_IMPACT
	end_learnset

FraxureEvosAttacks:
	dbbw EVOLVE_LEVEL, 48, HAXORUS
	end_evolutions
	dbw 1, SCRATCH
	dbw 4, LEER
	dbw 7, PURSUIT
	dbw 10, DRAGON_RAGE
	dbw 16, SCARY_FACE
	dbw 20, SLASH
	dbw 22, BREAK_SWIPE
	dbw 24, FALSE_SWIPE
	dbw 28, DRAGONBREATH
	dbw 34, DRAGON_CLAW
	dbw 39, DRAGON_DANCE
	dbw 42, DRAGON_PULSE
	dbw 48, SWORDS_DANCE
	dbw 54, DRAGON_RUSH
	dbw 60, OUTRAGE
	dbw 66, GIGA_IMPACT
	end_learnset

HaxorusEvosAttacks:
	end_evolutions
	dbw 1, SCRATCH
	dbw 4, LEER
	dbw 7, PURSUIT
	dbw 10, DRAGON_RAGE
	dbw 16, SCARY_FACE
	dbw 20, SLASH
	dbw 22, BREAK_SWIPE
	dbw 24, FALSE_SWIPE
	dbw 28, DRAGONBREATH
	dbw 34, DRAGON_CLAW
	dbw 39, DRAGON_DANCE
	dbw 42, DRAGON_PULSE
	dbw 50, SWORDS_DANCE
	dbw 58, DRAGON_RUSH
	dbw 66, OUTRAGE
	dbw 74, GIGA_IMPACT
	end_learnset

LarvestaEvosAttacks:
	dbbw EVOLVE_LEVEL, 59, VOLCARONA
	end_evolutions
	dbw 1, EMBER
	dbw 1, STRING_SHOT
	dbw 10, ABSORB
	dbw 20, TAKE_DOWN
	dbw 25, LEECH_LIFE
	dbw 30, FLAME_CHARGE
	dbw 40, BUG_BITE
	dbw 50, FLAME_WHEEL
	dbw 55, FLARE_BLITZ
	dbw 60, BUG_BUZZ
	dbw 70, AMNESIA
	dbw 80, THRASH
	end_learnset

VolcaronaEvosAttacks:
	end_evolutions
	dbw 1, EMBER
	dbw 1, STRING_SHOT
	dbw 10, ABSORB
	dbw 20, GUST
	dbw 25, LEECH_LIFE
	dbw 30, FIRE_SPIN
	dbw 40, BUG_BITE
	dbw 45, FLAMETHROWER
	dbw 50, SILVER_WIND
	dbw 58, HEAT_WAVE
	dbw 59, QUIVER_DANCE
	dbw 70, BUG_BUZZ
	dbw 75, FIRE_BLAST
	dbw 80, HURRICANE
	end_learnset

	assert !IN_LEARNSET, "end_learnset is missing from the last species"
