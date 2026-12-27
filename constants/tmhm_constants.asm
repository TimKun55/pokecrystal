; TM/HM/tutor numbers, starting at 1
; TMs and HMs are not items: owning one is a byte in wTMsHMs (0 or 1).
; indexes for:
; - TMHMMoves (see data/moves/tmhm_moves.asm)
; - wTMsHMs (TMs and HMs only, minus 1)
; - wBaseTMHM learnable flags (minus 1)

DEF __tmhm_value__ = 1

MACRO add_tmnum
	DEF \1_TMNUM EQU __tmhm_value__
	DEF __tmhm_value__ += 1
ENDM

MACRO add_tm
; Defines three constants:
; - TM_\1: the TM number, starting at 1
; - \1_TMNUM: the learnable TM/HM flag, starting at 1 (equal to TM_\1)
; - TM##_MOVE: alias for the move id, equal to the value of \1
	DEF TM_\1 EQU __tmhm_value__
	DEF TM{02d:__tmhm_value__}_MOVE = \1
	add_tmnum \1
ENDM

; see data/moves/tmhm_moves.asm for moves
DEF TM01 EQU __tmhm_value__
	add_tm DYNAMICPUNCH
	add_tm HEADBUTT
	add_tm CURSE
	add_tm ROLLOUT
	add_tm ROAR
	add_tm TOXIC
	add_tm ZAP_CANNON
	add_tm ROCK_SMASH
	add_tm CALM_MIND
	add_tm HIDDEN_POWER
	add_tm HEX
	add_tm SWEET_SCENT
	add_tm SNORE
	add_tm BLIZZARD
	add_tm HYPER_BEAM
	add_tm ICY_WIND
	add_tm PROTECT
	add_tm SCALD
	add_tm GIGA_DRAIN
	add_tm ENDURE
	add_tm ROCK_TOMB
	add_tm SOLARBEAM
	add_tm IRON_TAIL
	add_tm DRAGONBREATH
	add_tm THUNDER
	add_tm EARTHQUAKE
	add_tm RETURN
	add_tm DIG
	add_tm PSYCHIC_M
	add_tm SHADOW_BALL
	add_tm MUD_SLAP
	add_tm DOUBLE_TEAM
	add_tm ICE_PUNCH
	add_tm SWAGGER
	add_tm SLEEP_TALK
	add_tm SLUDGE_BOMB
	add_tm AERIAL_ACE
	add_tm FIRE_BLAST
	add_tm SWIFT
	add_tm DEFENSE_CURL
	add_tm THUNDERPUNCH
	add_tm DREAM_EATER
	add_tm HEAT_WAVE
	add_tm REST
	add_tm ATTRACT
	add_tm THIEF
	add_tm STEEL_WING
	add_tm FIRE_PUNCH
	add_tm FURY_CUTTER
	add_tm NIGHTMARE
	add_tm MEGA_DRAIN
	add_tm BODY_SLAM
	add_tm SLUDGE
	add_tm FEINT_ATTACK
	add_tm BULLDOZE
	add_tm CHARGE_BEAM
DEF NUM_TMS EQU __tmhm_value__ - 1

MACRO add_hm
; Defines three constants:
; - HM_\1: the HM number, starting at NUM_TMS + 1
; - \1_TMNUM: the learnable TM/HM flag (equal to HM_\1)
; - HM##_MOVE: alias for the move id, equal to the value of \1
	DEF HM_\1 EQU __tmhm_value__
	DEF HM_VALUE = __tmhm_value__ - NUM_TMS
	DEF HM{02d:HM_VALUE}_MOVE = \1
	add_tmnum \1
ENDM

DEF HM01 EQU __tmhm_value__
	add_hm CUT
	add_hm FLY
	add_hm SURF
	add_hm STRENGTH
	add_hm FLASH
	add_hm WHIRLPOOL
	add_hm WATERFALL
DEF NUM_HMS EQU __tmhm_value__ - NUM_TMS - 1

MACRO add_mt
; Defines two constants:
; - \1_TMNUM: the learnable TM/HM flag, starting at NUM_TMS + NUM_HMS + 1
; - MT##_MOVE: alias for the move id, equal to the value of \1
	DEF MT_VALUE = __tmhm_value__ - NUM_TMS - NUM_HMS
	DEF MT{02d:MT_VALUE}_MOVE = \1
	add_tmnum \1
ENDM

DEF MT01 EQU __tmhm_value__
	add_mt FLAMETHROWER
	add_mt THUNDERBOLT
	add_mt ICE_BEAM
	add_mt DISARM_VOICE
	add_mt DRAIN_KISS
	add_mt DAZZLINGLEAM
	add_mt MOONBLAST
	add_mt POISON_JAB
	add_mt SILVER_WIND
	add_mt STONE_EDGE
	add_mt NASTY_PLOT
	add_mt HURRICANE
	add_mt ENERGY_BALL
	add_mt ROCK_BLAST
	add_mt X_SCISSOR
	add_mt GUNK_SHOT
	add_mt ICICLE_SPEAR
	add_mt ACROBATICS
	add_mt DRAIN_PUNCH
	add_mt DARK_PULSE
	add_mt SIGNAL_BEAM
	add_mt NIGHT_SLASH
	add_mt FOCUS_BLAST
	add_mt GROWTH_PUNCH
	add_mt FLAME_CHARGE
	add_mt SAND_TOMB
	add_mt WATER_PULSE
	add_mt ZEN_HEADBUTT
	add_mt AIR_SLASH
	add_mt HAIL
	add_mt PLAY_ROUGH
	add_mt GIGA_IMPACT
	add_mt IRON_DEFENSE
	add_mt AQUA_TAIL
	add_mt FALSE_SWIPE
	add_mt RAIN_DANCE
	add_mt SUNNY_DAY
	add_mt SANDSTORM
	add_mt SWORDS_DANCE
DEF NUM_TUTORS = __tmhm_value__ - NUM_TMS - NUM_HMS - 1

DEF NUM_TM_HM_TUTOR EQU NUM_TMS + NUM_HMS + NUM_TUTORS
