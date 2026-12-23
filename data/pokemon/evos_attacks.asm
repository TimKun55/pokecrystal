SECTION "Evolutions and Attacks", ROMX

; Evos+attacks data structure:
; - Evolution methods:
;    * dbbw EVOLVE_LEVEL, level, species
;    * dbbw EVOLVE_ITEM, used item, species
;    * dbbw EVOLVE_TRADE, held item (or -1 for none), species
;    * dbbw EVOLVE_HAPPINESS, TR_* constant (ANYTIME, MORNDAY, NITE), species
;    * dbww EVOLVE_MOVE, known move, species
;    * dbbbw EVOLVE_STAT, level, ATK_*_DEF constant (LT, GT, EQ), species
; - db 0 ; no more evolutions
; - Learnset (in increasing level order):
;    * dbw level, move
; - db 0 ; no more level-up moves

INCLUDE "data/pokemon/evolution_moves.asm"
INCLUDE "data/pokemon/evos_attacks_pointers.asm"
EvosAttacks::

BulbasaurEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, IVYSAUR
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

IvysaurEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, VENUSAUR
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

VenusaurEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 49, SOLARBEAM
	dbw 53, SLUDGE_BOMB
	dbw 57, GIGA_DRAIN
	dbw 62, GUNK_SHOT
	db 0 ; no more level-up moves

CharmanderEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, CHARMELEON
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

CharmeleonEvosAttacks:
	dbbw EVOLVE_LEVEL, 36, CHARIZARD
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

CharizardEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SquirtleEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, WARTORTLE
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

WartortleEvosAttacks:
	dbbw EVOLVE_LEVEL, 36, BLASTOISE
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

BlastoiseEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

CaterpieEvosAttacks:
	dbbw EVOLVE_LEVEL, 7, METAPOD
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, STRING_SHOT
	dbw 9, BUG_BITE
	db 0 ; no more level-up moves

MetapodEvosAttacks:
	dbbw EVOLVE_LEVEL, 10, BUTTERFREE
	db 0 ; no more evolutions
	dbw 1, HARDEN
	dbw 1, TACKLE
	dbw 1, STRING_SHOT
	dbw 11, BUG_BITE
	db 0 ; no more level-up moves

ButterfreeEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

WeedleEvosAttacks:
	dbbw EVOLVE_LEVEL, 7, KAKUNA
	db 0 ; no more evolutions
	dbw 1, POISON_STING
	dbw 1, STRING_SHOT
	dbw 9, BUG_BITE
	db 0 ; no more level-up moves

KakunaEvosAttacks:
	dbbw EVOLVE_LEVEL, 10, BEEDRILL
	db 0 ; no more evolutions
	dbw 1, HARDEN
	dbw 1, POISON_STING
	dbw 1, STRING_SHOT
	dbw 11, BUG_BITE
	db 0 ; no more level-up moves

BeedrillEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, POISON_STING
	dbw 1, STRING_SHOT
	dbw 1, FURY_STRIKES
	dbw 11, FURY_CUTTER
	dbw 14, FOCUS_ENERGY
	dbw 17, RAGE
	dbw 20, PURSUIT
	dbw 23, PIN_MISSILE
	dbw 26, SLUDGE
	dbw 29, AGILITY
	dbw 32, FEINT_ATTACK
	dbw 35, X_SCISSOR
	dbw 37, BUG_BUZZ
	dbw 40, AIR_SLASH
	dbw 43, SWORDS_DANCE
	dbw 46, POISON_JAB
	dbw 49, OUTRAGE
	db 0 ; no more level-up moves

PidgeyEvosAttacks:
	dbbw EVOLVE_LEVEL, 18, PIDGEOTTO
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 4, SAND_ATTACK
	dbw 8, GUST
	dbw 12, QUICK_ATTACK
	dbw 16, TWISTER
	dbw 20, AERIAL_ACE
	dbw 24, SWIFT
	dbw 28, AGILITY
	dbw 32, WING_ATTACK
	dbw 36, STEEL_WING
	dbw 40, MIRROR_MOVE
	dbw 44, AIR_SLASH
	dbw 48, HURRICANE
	db 0 ; no more level-up moves

PidgeottoEvosAttacks:
	dbbw EVOLVE_LEVEL, 36, PIDGEOT
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 4, SAND_ATTACK
	dbw 8, GUST
	dbw 12, QUICK_ATTACK
	dbw 16, TWISTER
	dbw 23, AERIAL_ACE
	dbw 27, SWIFT
	dbw 31, AGILITY
	dbw 37, WING_ATTACK
	dbw 42, STEEL_WING
	dbw 45, MIRROR_MOVE
	dbw 50, AIR_SLASH
	dbw 55, HURRICANE
	db 0 ; no more level-up moves

PidgeotEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 4, SAND_ATTACK
	dbw 8, GUST
	dbw 12, QUICK_ATTACK
	dbw 16, TWISTER
	dbw 23, AERIAL_ACE
	dbw 27, SWIFT
	dbw 31, AGILITY
	dbw 40, WING_ATTACK
	dbw 44, STEEL_WING
	dbw 49, MIRROR_MOVE
	dbw 54, AIR_SLASH
	dbw 58, HEAT_WAVE
	dbw 62, HURRICANE
	db 0 ; no more level-up moves

RattataEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, RATICATE
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 4, QUICK_ATTACK
	dbw 7, FOCUS_ENERGY
	dbw 10, BITE
	dbw 13, PURSUIT
	dbw 16, HYPER_FANG
	dbw 21, CRUNCH
	dbw 25, FEINT_ATTACK
	dbw 28, SUPER_FANG
	dbw 31, TAKE_DOWN
	dbw 34, COUNTER
	db 0 ; no more level-up moves

RaticateEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 4, QUICK_ATTACK
	dbw 7, FOCUS_ENERGY
	dbw 10, BITE
	dbw 13, PURSUIT
	dbw 16, HYPER_FANG
	dbw 19, SCARY_FACE
	dbw 24, CRUNCH
	dbw 29, FEINT_ATTACK
	dbw 34, SUPER_FANG
	dbw 39, TAKE_DOWN
	dbw 44, COUNTER
	db 0 ; no more level-up moves

SpearowEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, FEAROW
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

FearowEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

EkansEvosAttacks:
	dbbw EVOLVE_LEVEL, 22, ARBOK
	db 0 ; no more evolutions
	dbw 1, WRAP
	dbw 1, LEER
	dbw 4, POISON_STING
	dbw 8, BITE
	dbw 11, SCREECH
	dbw 14, PURSUIT
	dbw 17, ACID
	dbw 20, GLARE
	dbw 24, SLUDGE
	dbw 28, THIEF
	dbw 32, SLAM
	dbw 36, SLUDGE_BOMB
	dbw 40, HAZE
	dbw 44, GUNK_SHOT
	db 0 ; no more level-up moves

ArbokEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, WRAP
	dbw 1, LEER
	dbw 4, POISON_STING
	dbw 8, BITE
	dbw 11, SCREECH
	dbw 14, PURSUIT
	dbw 17, ACID
	dbw 20, GLARE
	dbw 21, CRUNCH
	dbw 26, SLUDGE
	dbw 31, THIEF
	dbw 35, SLAM
	dbw 40, SLUDGE_BOMB
	dbw 44, HAZE
	dbw 48, GUNK_SHOT
	db 0 ; no more level-up moves

PikachuEvosAttacks:
	dbbw EVOLVE_ITEM, THUNDERSTONE, RAICHU
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

RaichuEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, THUNDERSHOCK
	dbw 1, TAIL_WHIP
	dbw 1, QUICK_ATTACK
	dbw 1, THUNDERBOLT
	db 0 ; no more level-up moves

SandshrewEvosAttacks:
	dbbw EVOLVE_LEVEL, 22, SANDSLASH
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SandslashEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

NidoranFEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, NIDORINA
	db 0 ; no more evolutions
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
	dbw 37, POISON_JAB
	db 0 ; no more level-up moves

NidorinaEvosAttacks:
	dbbw EVOLVE_ITEM, MOON_STONE, NIDOQUEEN
	db 0 ; no more evolutions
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
	dbw 42, POISON_JAB
	db 0 ; no more level-up moves

NidoqueenEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, SCRATCH
	dbw 1, DOUBLE_KICK
	dbw 1, TAIL_WHIP
	dbw 23, SAND_TOMB
	dbw 28, BODY_SLAM
	dbw 33, MAGNITUDE
	dbw 37, CRUNCH
	dbw 44, STRENGTH
	dbw 51, EARTHQUAKE
	db 0 ; no more level-up moves

NidoranMEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, NIDORINO
	db 0 ; no more evolutions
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
	dbw 37, POISON_JAB
	dbw 41, MEGAHORN
	db 0 ; no more level-up moves

NidorinoEvosAttacks:
	dbbw EVOLVE_ITEM, MOON_STONE, NIDOKING
	db 0 ; no more evolutions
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
	dbw 42, POISON_JAB
	dbw 48, MEGAHORN
	db 0 ; no more level-up moves

NidokingEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, HORN_ATTACK
	dbw 1, DOUBLE_KICK
	dbw 1, POISON_STING
	dbw 23, SAND_TOMB
	dbw 28, THRASH
	dbw 33, MAGNITUDE
	dbw 37, CRUNCH
	dbw 44, MEGAHORN
	dbw 51, EARTHQUAKE
	db 0 ; no more level-up moves

ClefairyEvosAttacks:
	dbbw EVOLVE_ITEM, MOON_STONE, CLEFABLE
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

ClefableEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, DOUBLESLAP
	dbw 1, DISARM_VOICE
	dbw 1, METRONOME
	dbw 1, HEALINGLIGHT
	db 0 ; no more level-up moves

VulpixEvosAttacks:
	dbbw EVOLVE_ITEM, FIRE_STONE, NINETALES
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

NinetalesEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, WILL_O_WISP
	dbw 1, EMBER
	dbw 1, QUICK_ATTACK
	dbw 1, CONFUSE_RAY
	dbw 1, HEX
	dbw 50, FLAMETHROWER
	dbw 54, OMINOUS_WIND
	dbw 58, FIRE_BLAST
	dbw 62, HEALINGLIGHT
	db 0 ; no more level-up moves

JigglypuffEvosAttacks:
	dbbw EVOLVE_ITEM, MOON_STONE, WIGGLYTUFF
	db 0 ; no more evolutions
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
	dbw 45, TAKE_DOWN
	dbw 49, PLAY_ROUGH
	db 0 ; no more level-up moves

WigglytuffEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, MOONBLAST	
	dbw 1, SING
	dbw 1, DISARM_VOICE
	dbw 1, ROLLOUT
	dbw 1, DOUBLESLAP
	db 0 ; no more level-up moves

ZubatEvosAttacks:
	dbbw EVOLVE_LEVEL, 22, GOLBAT
	db 0 ; no more evolutions
	dbw 1, LEECH_LIFE
	dbw 4, SUPERSONIC
	dbw 8, GUST
	dbw 12, BITE
	dbw 16, SLUDGE
	dbw 20, CONFUSE_RAY
	dbw 24, WING_ATTACK
	dbw 28, MEAN_LOOK
	dbw 32, AIR_SLASH
	dbw 36, ACROBATICS
	dbw 40, HAZE
	dbw 44, SLUDGE_BOMB
	db 0 ; no more level-up moves

GolbatEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, CROBAT
	db 0 ; no more evolutions
	dbw 1, SCREECH
	dbw 1, LEECH_LIFE
	dbw 4, SUPERSONIC
	dbw 8, GUST
	dbw 12, BITE
	dbw 16, SLUDGE
	dbw 20, CONFUSE_RAY
	dbw 26, WING_ATTACK
	dbw 31, MEAN_LOOK
	dbw 37, AIR_SLASH
	dbw 42, ACROBATICS
	dbw 48, HAZE
	dbw 52, SLUDGE_BOMB
	db 0 ; no more level-up moves

OddishEvosAttacks:
	dbbw EVOLVE_LEVEL, 21, GLOOM
	db 0 ; no more evolutions
	dbw 1, ABSORB
	dbw 1, GROWTH
	dbw 5, ACID
	dbw 9, SWEET_SCENT
	dbw 14, MEGA_DRAIN
	dbw 16, POISONPOWDER
	dbw 18, STUN_SPORE
	dbw 20, SLEEP_POWDER
	dbw 23, SLUDGE
	dbw 27, GIGA_DRAIN
	dbw 32, HEALINGLIGHT
	dbw 39, ENERGY_BALL
	dbw 45, PETAL_DANCE
	db 0 ; no more level-up moves

GloomEvosAttacks:
	dbbw EVOLVE_ITEM, LEAF_STONE, VILEPLUME
	dbbw EVOLVE_ITEM, SUN_STONE, BELLOSSOM
	db 0 ; no more evolutions
	dbw 1, ABSORB
	dbw 1, GROWTH
	dbw 5, ACID
	dbw 9, SWEET_SCENT
	dbw 14, MEGA_DRAIN
	dbw 16, POISONPOWDER
	dbw 18, STUN_SPORE
	dbw 20, SLEEP_POWDER
	dbw 26, SLUDGE
	dbw 31, GIGA_DRAIN
	dbw 35, HEALINGLIGHT
	dbw 44, ENERGY_BALL
	dbw 50, PETAL_DANCE
	db 0 ; no more level-up moves

VileplumeEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, MEGA_DRAIN
	dbw 1, SLEEP_POWDER
	dbw 1, SLUDGE
	dbw 1, PETAL_DANCE
	db 0 ; no more level-up moves

ParasEvosAttacks:
	dbbw EVOLVE_LEVEL, 24, PARASECT
	db 0 ; no more evolutions
	dbw 1, SCRATCH
	dbw 1, ABSORB
	dbw 5, LEECH_LIFE
	dbw 8, STUN_SPORE
	dbw 12, BUG_BITE
	dbw 15, MEGA_DRAIN
	dbw 19, POISONPOWDER
	dbw 25, SPORE
	dbw 28, SLASH
	dbw 31, GROWTH
	dbw 34, GIGA_DRAIN
	dbw 37, PAIN_SPLIT
	dbw 40, ENERGY_BALL
	dbw 44, X_SCISSOR
	dbw 48, HEALINGLIGHT
	db 0 ; no more level-up moves

ParasectEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, SCRATCH
	dbw 1, ABSORB
	dbw 5, LEECH_LIFE
	dbw 8, STUN_SPORE
	dbw 12, BUG_BITE
	dbw 15, MEGA_DRAIN
	dbw 19, POISONPOWDER
	dbw 23, FURY_CUTTER
	dbw 28, SPORE
	dbw 32, SLASH
	dbw 35, CURSE
	dbw 38, GIGA_DRAIN
	dbw 41, PAIN_SPLIT
	dbw 44, HEX
	dbw 48, ENERGY_BALL
	dbw 51, SHADOW_BALL
	dbw 54, X_SCISSOR
	dbw 58, HEALINGLIGHT
	db 0 ; no more level-up moves

VenonatEvosAttacks:
	dbbw EVOLVE_LEVEL, 31, VENOMOTH
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

VenomothEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

DiglettEvosAttacks:
	dbbw EVOLVE_LEVEL, 26, DUGTRIO
	db 0 ; no more evolutions
	dbw 1, SCRATCH
	dbw 1, SAND_ATTACK
	dbw 5, GROWL
	dbw 9, SAND_TOMB
	dbw 14, PURSUIT
	dbw 17, BULLDOZE
	dbw 20, ANCIENTPOWER
	dbw 24, MAGNITUDE
	dbw 27, METAL_CLAW
	dbw 31, DIG
	dbw 35, SLASH
	dbw 39, NIGHT_SLASH
	dbw 43, EARTHQUAKE
	db 0 ; no more level-up moves

DugtrioEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, SCRATCH
	dbw 1, SAND_ATTACK
	dbw 5, GROWL
	dbw 9, SAND_TOMB
	dbw 14, PURSUIT
	dbw 17, BULLDOZE
	dbw 20, ANCIENTPOWER
	dbw 24, MAGNITUDE
	dbw 25, TRI_ATTACK
	dbw 30, METAL_CLAW
	dbw 35, DIG
	dbw 41, SLASH
	dbw 47, NIGHT_SLASH
	dbw 53, EARTHQUAKE
	db 0 ; no more level-up moves

MeowthEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, PERSIAN
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

PersianEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 42, SLAM
	dbw 48, PLAY_ROUGH
	dbw 52, NIGHT_SLASH
	db 0 ; no more level-up moves

PsyduckEvosAttacks:
	dbbw EVOLVE_LEVEL, 33, GOLDUCK
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

GolduckEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 45, AMNESIA
	dbw 48, HYDRO_PUMP
	dbw 52, PSYCHIC_M
	db 0 ; no more level-up moves

MankeyEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, PRIMEAPE
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

PrimeapeEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

GrowlitheEvosAttacks:
	dbbw EVOLVE_ITEM, FIRE_STONE, ARCANINE
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

ArcanineEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TAKE_DOWN
	dbw 1, FLAME_WHEEL
	dbw 1, PLAY_ROUGH
	dbw 1, EXTREMESPEED
	dbw 1, FLAME_CHARGE
	dbw 50, FLAMETHROWER
	db 0 ; no more level-up moves

PoliwagEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, POLIWHIRL
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

PoliwhirlEvosAttacks:
	dbbw EVOLVE_ITEM, WATER_STONE, POLIWRATH
	dbbw EVOLVE_ITEM, KINGS_ROCK, POLITOED
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

PoliwrathEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

AbraEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, KADABRA
	db 0 ; no more evolutions
	dbw 1, TELEPORT
	db 0 ; no more level-up moves

KadabraEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, ALAKAZAM
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

AlakazamEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

MachopEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, MACHOKE
	db 0 ; no more evolutions
	dbw 1, LOW_KICK
	dbw 1, LEER
	dbw 7, KARATE_CHOP
	dbw 10, FOCUS_ENERGY
	dbw 13, SEISMIC_TOSS
	dbw 16, MACH_PUNCH
	dbw 19, FORESIGHT
	dbw 23, BULK_UP
	dbw 26, REVERSAL
	dbw 31, VITAL_THROW
	dbw 35, SCARY_FACE
	dbw 39, DRAIN_PUNCH
	dbw 43, CROSS_CHOP
	dbw 47, DYNAMICPUNCH
	db 0 ; no more level-up moves

MachokeEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, MACHAMP
	db 0 ; no more evolutions
	dbw 1, LOW_KICK
	dbw 1, LEER
	dbw 7, KARATE_CHOP
	dbw 10, FOCUS_ENERGY
	dbw 13, SEISMIC_TOSS
	dbw 16, MACH_PUNCH
	dbw 19, FORESIGHT
	dbw 23, BULK_UP
	dbw 26, REVERSAL
	dbw 34, VITAL_THROW
	dbw 39, SCARY_FACE 
	dbw 43, DRAIN_PUNCH 
	dbw 47, MEGA_PUNCH
	dbw 52, CROSS_CHOP
	dbw 58, DYNAMICPUNCH
	db 0 ; no more level-up moves

MachampEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, LOW_KICK
	dbw 1, LEER
	dbw 7, KARATE_CHOP
	dbw 10, FOCUS_ENERGY
	dbw 13, SEISMIC_TOSS
	dbw 16, MACH_PUNCH
	dbw 19, FORESIGHT
	dbw 23, BULK_UP
	dbw 26, REVERSAL
	dbw 34, VITAL_THROW
	dbw 39, SCARY_FACE
	dbw 39, STRENGTH
	dbw 45, DRAIN_PUNCH 
	dbw 49, MEGA_PUNCH
	dbw 55, CROSS_CHOP
	dbw 61, DYNAMICPUNCH
	db 0 ; no more level-up moves

BellsproutEvosAttacks:
	dbbw EVOLVE_LEVEL, 21, WEEPINBELL
	db 0 ; no more evolutions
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
	dbw 36, HEALINGLIGHT
	dbw 40, SLAM
	dbw 44, POISON_JAB
	db 0 ; no more level-up moves

WeepinbellEvosAttacks:
	dbbw EVOLVE_ITEM, LEAF_STONE, VICTREEBEL
	db 0 ; no more evolutions
	dbw 1, VINE_WHIP
	dbw 6, GROWTH
	dbw 11, WRAP
	dbw 14, SLEEP_POWDER
	dbw 16, POISONPOWDER
	dbw 18, STUN_SPORE
	dbw 23, ACID
	dbw 27, RAZOR_LEAF
	dbw 32, SWEET_SCENT
	dbw 38, ENERGY_BALL
	dbw 42, HEALINGLIGHT
	dbw 46, SLAM
	dbw 50, POISON_JAB
	db 0 ; no more level-up moves

VictreebelEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, HEALINGLIGHT
	dbw 1, VINE_WHIP
	dbw 1, SLEEP_POWDER
	dbw 1, SWEET_SCENT
	dbw 1, RAZOR_LEAF
	db 0 ; no more level-up moves

TentacoolEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, TENTACRUEL
	db 0 ; no more evolutions
	dbw 1, POISON_STING
	dbw 5, SUPERSONIC
	dbw 9, WATER_GUN
	dbw 13, CONSTRICT
	dbw 17, ACID
	dbw 20, WRAP
	dbw 23, HEX
	dbw 26, BUBBLEBEAM
	dbw 29, SLUDGE
	dbw 32, BARRIER
	dbw 35, WATER_PULSE
	dbw 39, SCREECH
	dbw 43, POISON_JAB
	dbw 49, HYDRO_PUMP
	db 0 ; no more level-up moves

TentacruelEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, POISON_STING
	dbw 5, SUPERSONIC
	dbw 9, WATER_GUN
	dbw 13, CONSTRICT
	dbw 17, ACID
	dbw 20, WRAP
	dbw 23, HEX
	dbw 26, BUBBLEBEAM
	dbw 29, SLUDGE
	dbw 35, BARRIER
	dbw 39, WATER_PULSE
	dbw 43, SCREECH
	dbw 49, POISON_JAB
	dbw 53, HYDRO_PUMP
	db 0 ; no more level-up moves

GeodudeEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, GRAVELER
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

GravelerEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, GOLEM
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

GolemEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

PonytaEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, RAPIDASH
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

RapidashEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SlowpokeEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, SLOWBRO
	dbbw EVOLVE_ITEM, KINGS_ROCK, SLOWKING
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SlowbroEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 43, SURF
	dbw 47, RAIN_DANCE
	dbw 54, PSYCHIC_M
	db 0 ; no more level-up moves

MagnemiteEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, MAGNETON
	db 0 ; no more evolutions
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
	dbw 31, CHARGE_BEAM
	dbw 34, AGILITY
	dbw 37, THUNDERBOLT
	dbw 40, LOCK_ON
	dbw 43, IRON_BASH
	dbw 46, ZAP_CANNON
	dbw 49, FLASH_CANNON
	db 0 ; no more level-up moves

MagnetonEvosAttacks:
	dbbw EVOLVE_ITEM, THUNDERSTONE, MAGNEZONE
	db 0 ; no more evolutions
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
	dbw 34, CHARGE_BEAM
	dbw 37, AGILITY
	dbw 41, THUNDERBOLT
	dbw 44, LOCK_ON
	dbw 47, IRON_BASH
	dbw 51, ZAP_CANNON
	dbw 55, FLASH_CANNON
	db 0 ; no more level-up moves

FarfetchDEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, POISON_JAB
	dbw 1, BATON_PASS
	dbw 1, PECK
	dbw 1, MUD_SLAP
	dbw 1, LEER
	dbw 5, FURY_STRIKES
	dbw 10, AERIAL_ACE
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
	db 0 ; no more level-up moves

DoduoEvosAttacks:
	dbbw EVOLVE_LEVEL, 31, DODRIO
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

DodrioEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SeelEvosAttacks:
	dbbw EVOLVE_LEVEL, 34, DEWGONG
	db 0 ; no more evolutions
	dbw 1, HEADBUTT
	dbw 3, GROWL
	dbw 7, WATER_GUN
	dbw 11, ICY_WIND
	dbw 16, RAIN_DANCE
	dbw 20, AQUA_JET
	dbw 24, AURORA_BEAM
	dbw 27, REST
	dbw 31, BUBBLEBEAM
	dbw 35, TAKE_DOWN
	dbw 39, ICE_BEAM
	dbw 42, AQUA_TAIL
	dbw 44, SAFEGUARD
	dbw 48, HAIL
	db 0 ; no more level-up moves

DewgongEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, SIGNAL_BEAM
	dbw 1, HEADBUTT
	dbw 3, GROWL
	dbw 7, WATER_GUN
	dbw 11, ICY_WIND
	dbw 16, RAIN_DANCE
	dbw 20, AQUA_JET
	dbw 24, AURORA_BEAM
	dbw 27, REST
	dbw 31, BUBBLEBEAM
	dbw 33, ICICLE_SPEAR
	dbw 39, TAKE_DOWN
	dbw 44, ICE_BEAM
	dbw 48, AQUA_TAIL
	dbw 52, SAFEGUARD
	dbw 56, HAIL
	dbw 60, WATERFALL
	dbw 64, MEGAHORN
	db 0 ; no more level-up moves

GrimerEvosAttacks:
	dbbw EVOLVE_LEVEL, 38, MUK
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, SMOG
	dbw 4, HARDEN
	dbw 8, MUD_SLAP
	dbw 11, DISABLE
	dbw 15, PURSUIT
	dbw 18, SLUDGE
	dbw 21, MINIMIZE
	dbw 24, TOXIC
	dbw 27, FEINT_ATTACK
	dbw 30, SCREECH
	dbw 33, SLUDGE_BOMB
	dbw 36, THIEF
	dbw 39, BARRIER
	dbw 42, GUNK_SHOT
	dbw 45, DARK_PULSE
	db 0 ; no more level-up moves

MukEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, SMOG
	dbw 4, HARDEN
	dbw 8, MUD_SLAP
	dbw 11, DISABLE
	dbw 15, PURSUIT
	dbw 18, SLUDGE
	dbw 21, MINIMIZE
	dbw 24, TOXIC
	dbw 27, FEINT_ATTACK
	dbw 30, SCREECH
	dbw 33, SLUDGE_BOMB
	dbw 36, THIEF
	dbw 42, BARRIER
	dbw 50, GUNK_SHOT
	dbw 58, DARK_PULSE
	db 0 ; no more level-up moves

ShellderEvosAttacks:
	dbbw EVOLVE_ITEM, WATER_STONE, CLOYSTER
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, HARDEN
	dbw 5, WATER_GUN
	dbw 8, SUPERSONIC
	dbw 13, ICICLE_SPEAR
	dbw 17, PROTECT
	dbw 20, LEER
	dbw 28, BUBBLEBEAM
	dbw 32, AURORA_BEAM
	dbw 38, WHIRLPOOL
	dbw 43, IRON_DEFENSE
	dbw 48, ICE_BEAM
	dbw 53, HYDRO_PUMP
	db 0 ; no more level-up moves

CloysterEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, HYDRO_PUMP
	dbw 1, IRON_DEFENSE
	dbw 1, HARDEN
	dbw 1, SUPERSONIC
	dbw 1, AURORA_BEAM
	dbw 1, PROTECT
	dbw 28, ICICLE_SPEAR
	dbw 32, SPIKES
	dbw 40, ICICLE_CRASH
	db 0 ; no more level-up moves

GastlyEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, HAUNTER
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

HaunterEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, GENGAR
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

GengarEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

OnixEvosAttacks:
	dbbw EVOLVE_ITEM, METAL_COAT, STEELIX
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

DrowzeeEvosAttacks:
	dbbw EVOLVE_LEVEL, 26, HYPNO
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

HypnoEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

KrabbyEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, KINGLER
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

KinglerEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

VoltorbEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, ELECTRODE
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

ElectrodeEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

ExeggcuteEvosAttacks:
	dbbw EVOLVE_ITEM, LEAF_STONE, EXEGGUTOR
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

ExeggutorEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, ABSORB
	dbw 1, HYPNOSIS
	dbw 1, CONFUSION
	dbw 1, STOMP
	dbw 33, ZEN_HEADBUTT
	dbw 37, DRAGONBREATH
	dbw 43, ENERGY_BALL
	dbw 47, PSYCHIC_M
	dbw 53, DRAGON_PULSE
	dbw 57, PETAL_DANCE
	db 0 ; no more level-up moves

CuboneEvosAttacks:
	dbbw EVOLVE_LEVEL, 28, MAROWAK
	db 0 ; no more evolutions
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
	dbw 33, FALSE_SWIPE
	dbw 37, THRASH
	dbw 41, EARTHQUAKE
	dbw 46, TAKE_DOWN
	db 0 ; no more level-up moves

MarowakEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 36, FALSE_SWIPE
	dbw 41, THRASH
	dbw 46, EARTHQUAKE
	dbw 52, TAKE_DOWN
	db 0 ; no more level-up moves

HitmonleeEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

HitmonchanEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

LickitungEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

KoffingEvosAttacks:
	dbbw EVOLVE_LEVEL, 35, WEEZING
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 4, SMOG
	dbw 7, SMOKESCREEN
	dbw 12, THIEF
	dbw 17, WILL_O_WISP
	dbw 21, SLUDGE
	dbw 25, HAZE
	dbw 30, SLUDGE_BOMB
	dbw 36, DESTINY_BOND
	dbw 41, EXPLOSION
	dbw 45, GUNK_SHOT
	db 0 ; no more level-up moves

WeezingEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 4, SMOG
	dbw 7, SMOKESCREEN
	dbw 12, THIEF
	dbw 17, WILL_O_WISP
	dbw 21, SLUDGE
	dbw 25, HAZE
	dbw 30, SLUDGE_BOMB
	dbw 38, DESTINY_BOND
	dbw 44, EXPLOSION
	dbw 51, GUNK_SHOT
	dbw 57, HEAT_WAVE
	db 0 ; no more level-up moves

RhyhornEvosAttacks:
	dbbw EVOLVE_LEVEL, 42, RHYDON
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

RhydonEvosAttacks:
	dbww EVOLVE_MOVE, ROCK_BLAST, RHYPERIOR
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

ChanseyEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, BLISSEY
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

TangelaEvosAttacks:
	dbww EVOLVE_MOVE, ANCIENTPOWER, TANGROWTH
	db 0 ; no more evolutions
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
	dbw 30, SLAM
	dbw 33, GIGA_DRAIN
	dbw 37, ANCIENTPOWER
	dbw 40, BODY_SLAM
	dbw 45, ENERGY_BALL
	db 0 ; no more level-up moves

KangaskhanEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 50, REVERSAL
	db 0 ; no more level-up moves

HorseaEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, SEADRA
	db 0 ; no more evolutions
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
	dbw 48, DRAGON_PULSE
	db 0 ; no more level-up moves

SeadraEvosAttacks:
	dbbw EVOLVE_ITEM, DRAGON_SCALE, KINGDRA
	db 0 ; no more evolutions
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
	dbw 51, DRAGON_PULSE
	db 0 ; no more level-up moves

GoldeenEvosAttacks:
	dbbw EVOLVE_LEVEL, 33, SEAKING
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SeakingEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

StaryuEvosAttacks:
	dbbw EVOLVE_ITEM, WATER_STONE, STARMIE
	db 0 ; no more evolutions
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
	dbw 41, PSYCHIC_M
	dbw 45, HYDRO_PUMP
	db 0 ; no more level-up moves

StarmieEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, RAPID_SPIN
	dbw 1, RECOVER
	dbw 1, PSYBEAM
	dbw 1, BUBBLEBEAM
	dbw 44, LIGHT_SCREEN
	dbw 50, TRI_ATTACK
	db 0 ; no more level-up moves

MrMimeEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, BARRIER
	dbw 1, CONFUSION
	dbw 10, DISARM_VOICE
	dbw 14, SUBSTITUTE
	dbw 18, DOUBLESLAP
	dbw 21, LIGHT_SCREEN
	dbw 21, REFLECT
	dbw 24, DRAIN_KISS
	dbw 27, ENCORE
	dbw 30, PSYBEAM
	dbw 33, DAZZLINGLEAM
	dbw 37, ZEN_HEADBUTT
	dbw 41, BATON_PASS
	dbw 45, SAFEGUARD
	dbw 49, MOONBLAST
	dbw 53, PSYCHIC_M
	db 0 ; no more level-up moves

ScytherEvosAttacks:
	dbbw EVOLVE_ITEM, METAL_COAT, SCIZOR
	db 0 ; no more evolutions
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
	dbw 36, NIGHT_SLASH
	dbw 40, SWORDS_DANCE
	dbw 44, DOUBLE_TEAM
	dbw 48, AIR_SLASH
	dbw 52, X_SCISSOR
	db 0 ; no more level-up moves

JynxEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 38, BODY_SLAM
	dbw 42, HAIL
	dbw 46, NASTY_PLOT
	dbw 50, PSYCHIC_M
	dbw 54, BLIZZARD
	db 0 ; no more level-up moves

ElectabuzzEvosAttacks:
	dbbw EVOLVE_ITEM, THUNDERSTONE, ELECTIVIRE
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

MagmarEvosAttacks:
	dbbw EVOLVE_ITEM, FIRE_STONE, MAGMORTAR
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

PinsirEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

TaurosEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

MagikarpEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, GYARADOS
	db 0 ; no more evolutions
	dbw 1, SPLASH
	dbw 10, TACKLE
	dbw 30, REVERSAL
	db 0 ; no more level-up moves

GyaradosEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 48, DRAGON_PULSE
	dbw 51, HYPER_BEAM
	dbw 54, HYDRO_PUMP
	dbw 57, HURRICANE
	dbw 60, OUTRAGE
	db 0 ; no more level-up moves

LaprasEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, ANCIENTPOWER
	dbw 1, WATER_GUN
	dbw 1, GROWL
	dbw 1, SING
	dbw 4, BITE
	dbw 8, MIST
	dbw 12, ICY_WIND
	dbw 16, BODY_SLAM
	dbw 20, CONFUSE_RAY
	dbw 24, WATER_PULSE
	dbw 28, FUTURE_SIGHT
	dbw 32, ICE_BEAM
	dbw 36, RAIN_DANCE
	dbw 40, SAFEGUARD
	dbw 44, HYDRO_PUMP
	dbw 48, DRAGON_PULSE
	dbw 52, BLIZZARD
	db 0 ; no more level-up moves

DittoEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TRANSFORM
	db 0 ; no more level-up moves

EeveeEvosAttacks:
	dbbw EVOLVE_ITEM, WATER_STONE, VAPOREON
	dbbw EVOLVE_ITEM, THUNDERSTONE, JOLTEON
	dbbw EVOLVE_ITEM, FIRE_STONE, FLAREON
	dbbw EVOLVE_ITEM, SUN_STONE, ESPEON
	dbbw EVOLVE_ITEM, MOON_STONE, UMBREON
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, SYLVEON
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

VaporeonEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

JolteonEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

FlareonEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

PorygonEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, PORYGON2
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

OmanyteEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, OMASTAR
	db 0 ; no more evolutions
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
	dbw 45, HYDRO_PUMP
	dbw 49, STONE_EDGE
	db 0 ; no more level-up moves

OmastarEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 45, ANCIENTPOWER
	dbw 49, HYDRO_PUMP
	dbw 53, STONE_EDGE
	dbw 57, CRUNCH
	db 0 ; no more level-up moves

KabutoEvosAttacks:
	dbbw EVOLVE_LEVEL, 40, KABUTOPS
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

KabutopsEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

AerodactylEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 48, ANCIENTPOWER 
	dbw 54, IRON_BASH
	dbw 59, HYPER_BEAM
	dbw 64, STONE_EDGE
	db 0 ; no more level-up moves

SnorlaxEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

ArticunoEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 90, AEROBLAST
	db 0 ; no more level-up moves

ZapdosEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 90, AEROBLAST
	db 0 ; no more level-up moves

MoltresEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 90, AEROBLAST
	db 0 ; no more level-up moves

DratiniEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, DRAGONAIR
	db 0 ; no more evolutions
	dbw 1, WRAP
	dbw 1, LEER
	dbw 7, THUNDER_WAVE
	dbw 12, TWISTER
	dbw 16, AQUA_JET
	dbw 21, DRAGON_RAGE
	dbw 25, SLAM
	dbw 29, AQUA_TAIL
	dbw 33, AGILITY
	dbw 37, SAFEGUARD
	dbw 43, DRAGON_PULSE
	dbw 49, HYPER_BEAM
	dbw 55, OUTRAGE
	db 0 ; no more level-up moves

DragonairEvosAttacks:
	dbbw EVOLVE_LEVEL, 55, DRAGONITE
	db 0 ; no more evolutions
	dbw 1, WRAP
	dbw 1, LEER
	dbw 7, THUNDER_WAVE
	dbw 12, TWISTER
	dbw 16, AQUA_JET
	dbw 21, DRAGON_RAGE
	dbw 25, SLAM
	dbw 29, AQUA_TAIL
	dbw 36, AGILITY
	dbw 41, SAFEGUARD
	dbw 47, DRAGON_PULSE
	dbw 53, HYPER_BEAM
	dbw 60, OUTRAGE
	db 0 ; no more level-up moves

DragoniteEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, WRAP
	dbw 1, LEER
	dbw 7, THUNDER_WAVE
	dbw 12, TWISTER
	dbw 16, AQUA_JET
	dbw 21, DRAGON_RAGE
	dbw 25, SLAM
	dbw 29, AQUA_TAIL
	dbw 36, AGILITY
	dbw 41, SAFEGUARD
	dbw 47, DRAGON_PULSE
	dbw 53, HYPER_BEAM
	dbw 54, AERIAL_ACE
	dbw 65, HURRICANE
	dbw 70, OUTRAGE
	db 0 ; no more level-up moves

MewtwoEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, CONFUSION
	dbw 1, DISABLE
	dbw 11, BARRIER
	dbw 22, SWIFT
	dbw 33, CALM_MIND
	dbw 44, FUTURE_SIGHT
	dbw 55, MIST
	dbw 66, PSYCHIC_M
	dbw 77, AMNESIA
	dbw 88, RECOVER
	dbw 99, SAFEGUARD
	db 0 ; no more level-up moves

MewEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, CONFUSION
	dbw 10, TRANSFORM
	dbw 20, MEGA_PUNCH
	dbw 30, METRONOME
	dbw 40, PSYCHIC_M
	dbw 50, ANCIENTPOWER
	dbw 60, FUTURE_SIGHT
	dbw 70, NASTY_PLOT
	db 0 ; no more level-up moves

ChikoritaEvosAttacks:
	dbbw EVOLVE_LEVEL, 16, BAYLEEF
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

BayleefEvosAttacks:
	dbbw EVOLVE_LEVEL, 32, MEGANIUM
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

MeganiumEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 49, GIGA_DRAIN
	dbw 53, OUTRAGE
	dbw 57, SOLARBEAM
	dbw 62, MOONBLAST
	db 0 ; no more level-up moves

CyndaquilEvosAttacks:
	dbbw EVOLVE_LEVEL, 14, QUILAVA
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

QuilavaEvosAttacks:
	dbbw EVOLVE_LEVEL, 36, TYPHLOSION
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

TyphlosionEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

TotodileEvosAttacks:
	dbbw EVOLVE_LEVEL, 18, CROCONAW
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

CroconawEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, FERALIGATR
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

FeraligatrEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SentretEvosAttacks:
	dbbw EVOLVE_LEVEL, 15, FURRET
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

FurretEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

HoothootEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, NOCTOWL
	db 0 ; no more evolutions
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
	dbw 38, DREAM_EATER
	dbw 42, MOONBLAST
	dbw 46, HURRICANE
	db 0 ; no more level-up moves

NoctowlEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 41, WING_ATTACK
	dbw 44, DREAM_EATER
	dbw 48, OMINOUS_WIND
	dbw 52, MOONBLAST
	dbw 56, HURRICANE
	db 0 ; no more level-up moves

LedybaEvosAttacks:
	dbbw EVOLVE_LEVEL, 18, LEDIAN
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

LedianEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SpinarakEvosAttacks:
	dbbw EVOLVE_LEVEL, 22, ARIADOS
	db 0 ; no more evolutions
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
	dbw 29, AGILITY
	dbw 32, FEINT_ATTACK
	dbw 35, POISON_JAB
	dbw 38, X_SCISSOR
	dbw 41, PSYCHIC_M
	dbw 44, NIGHT_SLASH
	db 0 ; no more level-up moves

AriadosEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 32, AGILITY
	dbw 36, FEINT_ATTACK
	dbw 40, POISON_JAB
	dbw 45, X_SCISSOR
	dbw 50, PSYCHIC_M
	dbw 55, NIGHT_SLASH
	db 0 ; no more level-up moves

CrobatEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, X_SCISSOR
	dbw 1, SCREECH
	dbw 1, LEECH_LIFE
	dbw 4, SUPERSONIC
	dbw 8, GUST
	dbw 12, BITE
	dbw 16, SLUDGE
	dbw 20, CONFUSE_RAY
	dbw 26, WING_ATTACK
	dbw 31, MEAN_LOOK
	dbw 37, AIR_SLASH
	dbw 42, ACROBATICS
	dbw 48, HAZE
	dbw 52, SLUDGE_BOMB
	db 0 ; no more level-up moves

ChinchouEvosAttacks:
	dbbw EVOLVE_LEVEL, 27, LANTURN
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

LanturnEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

PichuEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, PIKACHU
	db 0 ; no more evolutions
	dbw 1, THUNDERSHOCK
	dbw 1, CHARM
	dbw 6, TAIL_WHIP
	dbw 8, THUNDER_WAVE
	dbw 11, SWEET_KISS
	dbw 16, NASTY_PLOT
	db 0 ; no more level-up moves

CleffaEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, CLEFAIRY
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, CHARM
	dbw 4, ENCORE
	dbw 8, SING
	dbw 12, DISARM_VOICE
	dbw 13, SWEET_KISS
	dbw 16, DRAIN_KISS
	db 0 ; no more level-up moves

IgglybuffEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, JIGGLYPUFF
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, SING
	dbw 4, CHARM
	dbw 9, DEFENSE_CURL
	dbw 12, DISARM_VOICE
	dbw 14, SWEET_KISS
	dbw 16, DISABLE
	db 0 ; no more level-up moves

TogepiEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_ANYTIME, TOGETIC
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

TogeticEvosAttacks:
	dbbw EVOLVE_ITEM, SUN_STONE, TOGEKISS
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

NatuEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, XATU
	db 0 ; no more evolutions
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
	dbw 36, OMINOUS_WIND
	dbw 40, PSYCHIC_M
	db 0 ; no more level-up moves

XatuEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 38, CONFUSE_RAY
	dbw 44, OMINOUS_WIND
	dbw 50, PSYCHIC_M
	db 0 ; no more level-up moves

MareepEvosAttacks:
	dbbw EVOLVE_LEVEL, 15, FLAAFFY
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

FlaaffyEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, AMPHAROS
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

AmpharosEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 52, LIGHT_SCREEN
	dbw 56, THUNDER
	dbw 60, DRAGON_PULSE
	db 0 ; no more level-up moves

BellossomEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

MarillEvosAttacks:
	dbbw EVOLVE_LEVEL, 18, AZUMARILL
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 3, DEFENSE_CURL
	dbw 6, TAIL_WHIP
	dbw 10, WATER_GUN
	dbw 13, ROLLOUT
	dbw 16, AQUA_JET
	dbw 19, DRAIN_KISS
	dbw 22, BUBBLEBEAM
	dbw 25, DAZZLINGLEAM
	dbw 28, TAKE_DOWN
	dbw 31, RAIN_DANCE
	dbw 34, AQUA_TAIL
	dbw 38, PLAY_ROUGH
	dbw 42, HYDRO_PUMP
	db 0 ; no more level-up moves

AzumarillEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 3, DEFENSE_CURL
	dbw 6, TAIL_WHIP
	dbw 10, WATER_GUN
	dbw 13, ROLLOUT
	dbw 16, AQUA_JET
	dbw 20, DRAIN_KISS
	dbw 25, BUBBLEBEAM
	dbw 28, DAZZLINGLEAM
	dbw 32, TAKE_DOWN
	dbw 36, RAIN_DANCE
	dbw 40, AQUA_TAIL
	dbw 46, PLAY_ROUGH
	dbw 50, HYDRO_PUMP
	db 0 ; no more level-up moves

SudowoodoEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 37, COUNTER
	dbw 40, SLAM
	dbw 43, TAKE_DOWN
	dbw 46, IRON_DEFENSE
	dbw 49, STONE_EDGE
	dbw 52, BODY_SLAM
	dbw 55, IRON_BASH
	db 0 ; no more level-up moves

PolitoedEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, WATER_GUN
	dbw 1, HYPNOSIS
	dbw 1, DOUBLESLAP
	dbw 1, SING
	dbw 30, RAIN_DANCE
	dbw 35, BUBBLEBEAM
	dbw 40, SWAGGER
	dbw 45, WATER_PULSE
	dbw 50, HYDRO_PUMP
	db 0 ; no more level-up moves

HoppipEvosAttacks:
	dbbw EVOLVE_LEVEL, 18, SKIPLOOM
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SkiploomEvosAttacks:
	dbbw EVOLVE_LEVEL, 27, JUMPLUFF
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

JumpluffEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

AipomEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, SCRATCH
	dbw 1, TAIL_WHIP
	dbw 4, SAND_ATTACK
	dbw 8, DOUBLESLAP
	dbw 12, BATON_PASS
	dbw 19, FURY_STRIKES
	dbw 24, ACROBATICS
	dbw 27, SWIFT
	dbw 36, SCREECH
	dbw 46, AGILITY
	dbw 51, NASTY_PLOT
	db 0 ; no more level-up moves

SunkernEvosAttacks:
	dbbw EVOLVE_ITEM, SUN_STONE, SUNFLORA
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SunfloraEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 47, HEAT_WAVE
	db 0 ; no more level-up moves

YanmaEvosAttacks:
	dbww EVOLVE_MOVE, ANCIENTPOWER, YANMEGA
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

WooperEvosAttacks:
	dbbw EVOLVE_LEVEL, 20, QUAGSIRE
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

QuagsireEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

EspeonEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 42, CALM_MIND
	dbw 47, PSYCHIC_M
	dbw 52, FUTURE_SIGHT
	db 0 ; no more level-up moves

UmbreonEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, TAIL_WHIP
	dbw 5, SAND_ATTACK
	dbw 10, QUICK_ATTACK
	dbw 15, MUD_SLAP
	dbw 16, PURSUIT
	dbw 20, SWIFT
	dbw 25, BITE
	dbw 30, CONFUSE_RAY
	dbw 36, HEALINGLIGHT
	dbw 42, MEAN_LOOK
	dbw 47, SCREECH 
	dbw 52, FEINT_ATTACK
	db 0 ; no more level-up moves

MurkrowEvosAttacks:
	dbbw EVOLVE_ITEM, MOON_STONE, HONCHKROW
	db 0 ; no more evolutions
	dbw 1, PECK
	dbw 6, PURSUIT
	dbw 10, GUST
	dbw 14, HAZE
	dbw 18, NIGHT_SHADE
	dbw 22, AERIAL_ACE
	dbw 26, THIEF
	dbw 30, WING_ATTACK
	dbw 34, SWAGGER
	dbw 38, FEINT_ATTACK
	dbw 42, MEAN_LOOK
	dbw 46, OMINOUS_WIND
	dbw 50, NASTY_PLOT
	dbw 54, DRILL_PECK
	dbw 58, NIGHT_SLASH
	dbw 62, HURRICANE
	db 0 ; no more level-up moves

SlowkingEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 41, SURF
	dbw 45, SWAGGER
	dbw 49, RAIN_DANCE
	dbw 54, PSYCHIC_M
	dbw 59, NASTY_PLOT
	db 0 ; no more level-up moves

MisdreavusEvosAttacks:
	dbbw EVOLVE_ITEM, SUN_STONE, MISMAGIUS
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

UnownEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, HIDDEN_POWER
	dbw 1, OMINOUS_WIND
	db 0 ; no more level-up moves

WobbuffetEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, COUNTER
	dbw 1, MIRROR_COAT
	dbw 1, SAFEGUARD
	dbw 1, DESTINY_BOND
	db 0 ; no more level-up moves

GirafarigEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 46, PSYCHIC_M
	dbw 51, NASTY_PLOT
	db 0 ; no more level-up moves

PinecoEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, FORRETRESS
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

ForretressEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 58, IRON_BASH
	db 0 ; no more level-up moves

DunsparceEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, RAGE
	dbw 1, DEFENSE_CURL
	dbw 6, ROLLOUT
	dbw 9, PURSUIT
	dbw 12, SCREECH
	dbw 15, MUD_SLAP
	dbw 18, ANCIENTPOWER
	dbw 21, DIG
	dbw 24, BULK_UP
	dbw 27, DRAGONBREATH
	dbw 30, SLAM
	dbw 33, GLARE
	dbw 36, BODY_SLAM
	dbw 39, AIR_SLASH
	dbw 43, EARTHQUAKE
	dbw 46, ENDURE
	dbw 49, GIGA_IMPACT
	dbw 52, DRAGON_PULSE
	db 0 ; no more level-up moves

GligarEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_NITE, GLISCOR
	db 0 ; no more evolutions
	dbw 1, POISON_STING
	dbw 4, MUD_SLAP
	dbw 8, HARDEN
	dbw 12, QUICK_ATTACK
	dbw 16, AERIAL_ACE
	dbw 20, SAND_TOMB
	dbw 24, FEINT_ATTACK
	dbw 28, BUG_BITE
	dbw 32, ACROBATICS
	dbw 36, SLASH
	dbw 40, WING_ATTACK
	dbw 44, EARTHQUAKE
	dbw 50, X_SCISSOR
	dbw 55, SWORDS_DANCE
	db 0 ; no more level-up moves

SteelixEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 36, ROCK_SLIDE
	dbw 40, SLAM
	dbw 44, DRAGONBREATH
	dbw 48, CRUNCH
	dbw 52, IRON_BASH
	dbw 56, STONE_EDGE
	db 0 ; no more level-up moves

SnubbullEvosAttacks:
	dbbw EVOLVE_LEVEL, 23, GRANBULL
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, SCARY_FACE
	dbw 4, TAIL_WHIP
	dbw 8, CHARM
	dbw 12, DISARM_VOICE
	dbw 16, BITE
	dbw 20, LICK
	dbw 24, DRAIN_KISS
	dbw 28, ROAR
	dbw 32, RAGE
	dbw 36, DAZZLINGLEAM
	dbw 40, TAKE_DOWN
	dbw 44, CRUNCH
	dbw 48, PLAY_ROUGH
	db 0 ; no more level-up moves

GranbullEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 35, RAGE
	dbw 39, VITAL_THROW
	dbw 43, DAZZLINGLEAM
	dbw 47, DRAIN_PUNCH
	dbw 51, CRUNCH
	dbw 55, PLAY_ROUGH
	dbw 60, CROSS_CHOP
	db 0 ; no more level-up moves

QwilfishEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, SPIKES
	dbw 1, TACKLE
	dbw 1, POISON_STING
	dbw 7, WATER_GUN
	dbw 10, DEFENSE_CURL
	dbw 14, PIN_MISSILE
	dbw 18, BUBBLEBEAM
	dbw 22, SLUDGE
	dbw 26, ROLLOUT
	dbw 30, TOXIC
	dbw 34, TAKE_DOWN
	dbw 38, POISON_JAB
	dbw 42, HYDRO_PUMP
	dbw 46, GUNK_SHOT
	dbw 50, AQUA_TAIL
	db 0 ; no more level-up moves

ScizorEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 44, DOUBLE_TEAM
	dbw 48, AIR_SLASH
	dbw 52, X_SCISSOR
	dbw 56, IRON_BASH
	db 0 ; no more level-up moves

ShuckleEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

HeracrossEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SneaselEvosAttacks:
	dbbw EVOLVE_HAPPINESS, TR_NITE, WEAVILE
	db 0 ; no more evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 5, POWDER_SNOW
	dbw 8, QUICK_ATTACK
	dbw 11, FURY_STRIKES
	dbw 14, FEINT_ATTACK
	dbw 18, ICY_WIND
	dbw 22, BEAT_UP
	dbw 25, METAL_CLAW
	dbw 28, AGILITY
	dbw 32, SLASH
	dbw 35, HAIL
	dbw 38, ICE_BEAM
	dbw 41, NASTY_PLOT
	dbw 44, HEALINGLIGHT
	dbw 47, X_SCISSOR
	dbw 50, NIGHT_SLASH
	dbw 53, ICICLE_CRASH
	db 0 ; no more level-up moves

TeddiursaEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, URSARING
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

UrsaringEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 29, MAGNITUDE
	dbw 35, REST
	dbw 35, SNORE
	dbw 40, PLAY_ROUGH
	dbw 45, BULLDOZE
	dbw 49, THRASH
	dbw 53, MEGA_PUNCH
	dbw 57, EARTHQUAKE
	db 0 ; no more level-up moves

SlugmaEvosAttacks:
	dbbw EVOLVE_LEVEL, 29, MAGCARGO
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

MagcargoEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 50, ROCK_BLAST
	dbw 54, RECOVER
	dbw 59, HEAT_WAVE
	db 0 ; no more level-up moves

SwinubEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, PILOSWINE
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, FORESIGHT
	dbw 5, BITE
	dbw 8, POWDER_SNOW
	dbw 11, MUD_SLAP
	dbw 14, ENDURE
	dbw 18, MAGNITUDE
	dbw 21, ICY_WIND
	dbw 25, HAIL
	dbw 28, TAKE_DOWN
	dbw 35, BULLDOZE
	dbw 37, EARTHQUAKE
	dbw 41, BLIZZARD
	dbw 45, AMNESIA
	dbw 48, ICICLE_CRASH
	db 0 ; no more level-up moves

PiloswineEvosAttacks:
	dbww EVOLVE_MOVE, ANCIENTPOWER, MAMOSWINE
	db 0 ; no more evolutions
	dbw 1, ANCIENTPOWER
	dbw 1, PECK
	dbw 1, HORN_ATTACK
	dbw 1, FORESIGHT
	dbw 5, BITE
	dbw 8, POWDER_SNOW
	dbw 11, MUD_SLAP
	dbw 14, ENDURE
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
	db 0 ; no more level-up moves

CorsolaEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

RemoraidEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, OCTILLERY
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

OctilleryEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 44, ICE_BEAM
	dbw 48, GUNK_SHOT
	dbw 52, HYDRO_PUMP
	dbw 56, HYPER_BEAM
	db 0 ; no more level-up moves

DelibirdEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

MantineEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 42, AIR_SLASH
	dbw 46, ACROBATICS
	dbw 50, TAKE_DOWN
	dbw 54, HYDRO_PUMP
	dbw 58, HURRICANE
	db 0 ; no more level-up moves

SkarmoryEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 46, SCREECH
	dbw 50, NIGHT_SLASH
	dbw 54, DRILL_PECK
	dbw 58, IRON_BASH
	db 0 ; no more level-up moves

HoundourEvosAttacks:
	dbbw EVOLVE_LEVEL, 24, HOUNDOOM
	db 0 ; no more evolutions
	dbw 1, LEER
	dbw 1, EMBER
	dbw 5, ROAR
	dbw 9, SMOG
	dbw 12, WILL_O_WISP
	dbw 15, BITE
	dbw 18, FLAME_WHEEL
	dbw 21, PURSUIT
	dbw 25, FLAME_CHARGE
	dbw 30, FEINT_ATTACK
	dbw 34, FIRE_SPIN
	dbw 38, CRUNCH
	dbw 43, NASTY_PLOT
	dbw 47, FLAMETHROWER
	dbw 53, DARK_PULSE
	db 0 ; no more level-up moves

HoundoomEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, LEER
	dbw 1, EMBER
	dbw 5, ROAR
	dbw 9, SMOG
	dbw 12, WILL_O_WISP
	dbw 15, BITE
	dbw 18, FLAME_WHEEL
	dbw 21, PURSUIT
	dbw 26, FLAME_CHARGE
	dbw 32, FEINT_ATTACK
	dbw 37, FIRE_SPIN
	dbw 42, CRUNCH
	dbw 48, NASTY_PLOT
	dbw 53, FLAMETHROWER
	dbw 59, DARK_PULSE
	db 0 ; no more level-up moves

KingdraEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 56, DRAGON_PULSE
	db 0 ; no more level-up moves

PhanpyEvosAttacks:
	dbbw EVOLVE_LEVEL, 25, DONPHAN
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

DonphanEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 28, FLASH
	dbw 31, BULLDOZE
	dbw 34, SCARY_FACE
	dbw 37, ROCK_TOMB
	dbw 41, FLASH_CANNON
	dbw 45, EARTHQUAKE
	dbw 49, IRON_BASH
	dbw 53, GIGA_IMPACT
	db 0 ; no more level-up moves

Porygon2EvosAttacks:
	dbbw EVOLVE_ITEM, UP_GRADE, PORYGON_Z
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

StantlerEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SmeargleEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

TyrogueEvosAttacks:
	dbbbw EVOLVE_STAT, 20, ATK_GT_DEF, HITMONLEE
	dbbbw EVOLVE_STAT, 20, ATK_LT_DEF, HITMONCHAN
	dbbbw EVOLVE_STAT, 20, ATK_EQ_DEF, HITMONTOP
	db 0 ; no more evolutions
	dbw 1, TACKLE
	dbw 1, FOCUS_ENERGY
	dbw 1, FORESIGHT
	db 0 ; no more level-up moves

HitmontopEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SmoochumEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, JYNX
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

ElekidEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, ELECTABUZZ
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

MagbyEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, MAGMAR
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

MiltankEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

BlisseyEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

RaikouEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 90, THUNDER
	db 0 ; no more level-up moves

EnteiEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 90, SACRED_FIRE
	db 0 ; no more level-up moves

SuicuneEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

LarvitarEvosAttacks:
	dbbw EVOLVE_LEVEL, 30, PUPITAR
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

PupitarEvosAttacks:
	dbbw EVOLVE_LEVEL, 55, TYRANITAR
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

TyranitarEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 60, OUTRAGE
	dbw 70, GIGA_IMPACT
	db 0 ; no more level-up moves

LugiaEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, WING_ATTACK
	dbw 11, SAFEGUARD
	dbw 22, PSYBEAM
	dbw 33, RECOVER
	dbw 44, HYDRO_PUMP
	dbw 55, AEROBLAST
	dbw 66, SWIFT
	dbw 77, PSYCHIC_M
	dbw 88, ANCIENTPOWER
	dbw 99, FUTURE_SIGHT
	db 0 ; no more level-up moves

HoOhEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, WING_ATTACK
	dbw 11, SAFEGUARD
	dbw 22, FLAME_WHEEL
	dbw 33, RECOVER
	dbw 44, FIRE_BLAST
	dbw 55, SACRED_FIRE
	dbw 66, SWIFT
	dbw 77, PSYCHIC_M
	dbw 88, ANCIENTPOWER
	dbw 99, FUTURE_SIGHT
	db 0 ; no more level-up moves

CelebiEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 90, PETAL_DANCE
	db 0 ; no more level-up moves

MismagiusEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, FLAMETHROWER
	dbw 1, NASTY_PLOT
	dbw 1, SHADOW_BALL
	dbw 1, DARK_PULSE
	dbw 1, DAZZLINGLEAM
	dbw 1, PAIN_SPLIT
	db 0 ; no more level-up moves

HonchkrowEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, DARK_PULSE
	dbw 1, HURRICANE
	dbw 1, NASTY_PLOT
	dbw 1, HAZE
	dbw 1, NIGHT_SLASH
	dbw 66, DARK_PULSE
	db 0 ; no more level-up moves

WeavileEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, SCRATCH
	dbw 1, LEER
	dbw 5, POWDER_SNOW
	dbw 8, QUICK_ATTACK
	dbw 11, FURY_STRIKES
	dbw 14, FEINT_ATTACK
	dbw 18, ICY_WIND
	dbw 22, BEAT_UP
	dbw 25, METAL_CLAW
	dbw 28, AGILITY
	dbw 32, SLASH
	dbw 36, HAIL
	dbw 40, ICE_BEAM
	dbw 44, NASTY_PLOT
	dbw 48, HEALINGLIGHT
	dbw 52, X_SCISSOR
	dbw 56, NIGHT_SLASH
	dbw 60, ICICLE_CRASH
	db 0 ; no more level-up moves

MagnezoneEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 34, CHARGE_BEAM
	dbw 37, AGILITY
	dbw 41, THUNDERBOLT
	dbw 44, LOCK_ON
	dbw 47, IRON_BASH
	dbw 51, ZAP_CANNON
	dbw 55, FLASH_CANNON
	db 0 ; no more level-up moves

RhyperiorEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

TangrowthEvosAttacks:
	db 0 ; no more evolutions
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
	dbw 32, SLAM
	dbw 37, GIGA_DRAIN
	dbw 43, ANCIENTPOWER
	dbw 48, BODY_SLAM
	dbw 52, ENERGY_BALL
	db 0 ; no more level-up moves

ElectivireEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

MagmortarEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

TogekissEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, DISARM_VOICE
	dbw 1, FUTURE_SIGHT
	dbw 1, AIR_SLASH
	dbw 1, EXTREMESPEED
	dbw 1, HURRICANE
	dbw 1, FRESH_SNACK
	dbw 1, MOONBLAST
	db 0 ; no more level-up moves

YanmegaEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

GliscorEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, POISON_JAB
	dbw 1, POISON_STING
	dbw 4, MUD_SLAP
	dbw 8, HARDEN
	dbw 12, QUICK_ATTACK
	dbw 16, AERIAL_ACE
	dbw 20, SAND_TOMB
	dbw 24, FEINT_ATTACK
	dbw 28, BUG_BITE
	dbw 32, ACROBATICS
	dbw 36, SLASH
	dbw 45, WING_ATTACK
	dbw 50, EARTHQUAKE
	dbw 55, X_SCISSOR
	dbw 60, SWORDS_DANCE
	db 0 ; no more level-up moves

MamoswineEvosAttacks:
	db 0 ; no more evolutions
	dbw 1, ANCIENTPOWER
	dbw 1, PECK
	dbw 1, HORN_ATTACK
	dbw 1, FORESIGHT
	dbw 5, BITE
	dbw 8, POWDER_SNOW
	dbw 11, MUD_SLAP
	dbw 14, ENDURE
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
	db 0 ; no more level-up moves

PorygonZEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves

SylveonEvosAttacks:
	db 0 ; no more evolutions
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
	db 0 ; no more level-up moves
