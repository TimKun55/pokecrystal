; move ids
; indexes for:
; - Moves (see data/moves/moves.asm)
; - MoveNames (see data/moves/names.asm)
; - MoveDescriptions (see data/moves/descriptions.asm)
; - BattleAnimations (see data/moves/animations.asm)
; - MovedexDescriptions (see data/moves/movedex_descriptions.asm)
; sorted by type, then status moves by name, then attacks by power
	const_def
	const NO_MOVE      ; 00
; Normal
	const ATTRACT      ; 01
	const BATON_PASS   ; 02
	const BELLY_DRUM   ; 03
	const CONVERSION   ; 04
	const DEFENSE_CURL ; 05
	const DISABLE      ; 06
	const DOUBLE_TEAM  ; 07
	const ENCORE       ; 08
	const ENDURE       ; 09
	const FOCUS_ENERGY ; 0a
	const FORESIGHT    ; 0b
	const FRESH_SNACK  ; 0c
	const GLARE        ; 0d
	const GROWL        ; 0e
	const GROWTH       ; 0f
	const HARDEN       ; 10
	const HEAL_BELL    ; 11
	const HEALINGLIGHT ; 12
	const LEER         ; 13
	const LOCK_ON      ; 14
	const MEAN_LOOK    ; 15
	const METRONOME    ; 16
	const MIMIC        ; 17
	const MINIMIZE     ; 18
	const PAIN_SPLIT   ; 19
	const PROTECT      ; 1a
	const RECOVER      ; 1b
	const ROAR         ; 1c
	const SAFEGUARD    ; 1d
	const SCARY_FACE   ; 1e
	const SCREECH      ; 1f
	const SING         ; 20
	const SKETCH       ; 21
	const SLEEP_TALK   ; 22
	const SMOKESCREEN  ; 23
	const SPLASH       ; 24
	const SUBSTITUTE   ; 25
	const SUPERSONIC   ; 26
	const SWAGGER      ; 27
	const SWEET_SCENT  ; 28
	const SWORDS_DANCE ; 29
	const TAIL_WHIP    ; 2a
	const TRANSFORM    ; 2b
	const BIDE         ; 2c
	const PRESENT      ; 2d
	const RETURN       ; 2e
	const REVERSAL     ; 2f
	const SUPER_FANG   ; 30
	const DOUBLESLAP   ; 31
	const WRAP         ; 32
	const FURY_STRIKES ; 33
	const RAGE         ; 34
	const SONICBOOM    ; 35
	const CONSTRICT    ; 36
	const FALSE_SWIPE  ; 37
	const PAY_DAY      ; 38
	const QUICK_ATTACK ; 39
	const SCRATCH      ; 3a
	const TACKLE       ; 3b
	const RAPID_SPIN   ; 3c
	const STRUGGLE     ; 3d
	const HIDDEN_POWER ; 3e
	const SNORE        ; 3f
	const SWIFT        ; 40
	const HORN_ATTACK  ; 41
	const STOMP        ; 42
	const DIZZY_PUNCH  ; 43
	const HEADBUTT     ; 44
	const SLASH        ; 45
	const EXTREMESPEED ; 46
	const HYPER_FANG   ; 47
	const SLAM         ; 48
	const TRI_ATTACK   ; 49
	const BODY_SLAM    ; 4a
	const TAKE_DOWN    ; 4b
	const THRASH       ; 4c
	const MEGA_KICK    ; 4d
	const MEGA_PUNCH   ; 4e
	const GIGA_IMPACT  ; 4f
	const HYPER_BEAM   ; 50
	const EXPLOSION    ; 51
; Fighting
	const BULK_UP      ; 52
	const COUNTER      ; 53
	const SEISMIC_TOSS ; 54
	const TRIPLE_KICK  ; 55
	const DOUBLE_KICK  ; 56
	const GROWTH_PUNCH ; 57
	const MACH_PUNCH   ; 58
	const ROCK_SMASH   ; 59
	const KARATE_CHOP  ; 5a
	const LOW_KICK     ; 5b
	const STRENGTH     ; 5c
	const VITAL_THROW  ; 5d
	const DRAIN_PUNCH  ; 5e
	const CROSS_CHOP   ; 5f
	const DYNAMICPUNCH ; 60
	const HI_JUMP_KICK ; 61
	const FOCUS_BLAST  ; 62
; Flying
	const MIRROR_MOVE  ; 63
	const PECK         ; 64
	const GUST         ; 65
	const ACROBATICS   ; 66
	const AERIAL_ACE   ; 67
	const AIR_SLASH    ; 68
	const WING_ATTACK  ; 69
	const DRILL_PECK   ; 6a
	const AEROBLAST    ; 6b
	const FLY          ; 6c
	const HURRICANE    ; 6d
; Poison
	const POISONPOWDER ; 6e
	const TOXIC        ; 6f
	const POISON_STING ; 70
	const SMOG         ; 71
	const ACID         ; 72
	const SLUDGE       ; 73
	const POISON_JAB   ; 74
	const SLUDGE_BOMB  ; 75
	const GUNK_SHOT    ; 76
; Ground
	const SAND_ATTACK  ; 77
	const SPIKES       ; 78
	const MAGNITUDE    ; 79
	const MUD_SLAP     ; 7a
	const SAND_TOMB    ; 7b
	const BULLDOZE     ; 7c
	const BONE_CLUB    ; 7d
	const DIG          ; 7e
	const EARTHQUAKE   ; 7f
; Rock
	const SANDSTORM    ; 80
	const ROCK_BLAST   ; 81
	const ROLLOUT      ; 82
	const ROCK_THROW   ; 83
	const ANCIENTPOWER ; 84
	const ROCK_TOMB    ; 85
	const ROCK_SLIDE   ; 86
	const STONE_EDGE   ; 87
; Bug
	const STRING_SHOT  ; 88
	const PIN_MISSILE  ; 89
	const FURY_CUTTER  ; 8a
	const LEECH_LIFE   ; 8b
	const BUG_BITE     ; 8c
	const SILVER_WIND  ; 8d
	const SIGNAL_BEAM  ; 8e
	const X_SCISSOR    ; 8f
	const BUG_BUZZ     ; 90
	const MEGAHORN     ; 91
; Ghost
	const CONFUSE_RAY  ; 92
	const CURSE        ; 93
	const DESTINY_BOND ; 94
	const NIGHTMARE    ; 95
	const SPITE        ; 96
	const NIGHT_SHADE  ; 97
	const LICK         ; 98
	const OMINOUS_WIND ; 99
	const HEX          ; 9a
	const SHADOW_BALL  ; 9b
; Steel
	const IRON_DEFENSE ; 9c
	const FLASH        ; 9d
	const CUT          ; 9e
	const METAL_CLAW   ; 9f
	const STEEL_WING   ; a0
	const FLASH_CANNON ; a1
	const IRON_BASH    ; a2
	const IRON_TAIL    ; a3
; Fire
	const SUNNY_DAY    ; a4
	const WILL_O_WISP  ; a5
	const FIRE_SPIN    ; a6
	const EMBER        ; a7
	const FLAME_CHARGE ; a8
	const FLAME_WHEEL  ; a9
	const FIRE_PUNCH   ; aa
	const FLAMETHROWER ; ab
	const HEAT_WAVE    ; ac
	const SACRED_FIRE  ; ad
	const FIRE_BLAST   ; ae
; Water
	const RAIN_DANCE   ; af
	const WHIRLPOOL    ; b0
	const AQUA_JET     ; b1
	const WATER_GUN    ; b2
	const WATER_PULSE  ; b3
	const BUBBLEBEAM   ; b4
	const SCALD        ; b5
	const WATERFALL    ; b6
	const AQUA_TAIL    ; b7
	const SURF         ; b8
	const HYDRO_PUMP   ; b9
; Grass
	const COTTON_SPORE ; ba
	const LEECH_SEED   ; bb
	const SLEEP_POWDER ; bc
	const SPORE        ; bd
	const STUN_SPORE   ; be
	const ABSORB       ; bf
	const VINE_WHIP    ; c0
	const MEGA_DRAIN   ; c1
	const RAZOR_LEAF   ; c2
	const GIGA_DRAIN   ; c3
	const ENERGY_BALL  ; c4
	const PETAL_DANCE  ; c5
	const SOLARBEAM    ; c6
; Electric
	const THUNDER_WAVE ; c7
	const THUNDERSHOCK ; c8
	const CHARGE_BEAM  ; c9
	const SPARK        ; ca
	const THUNDERPUNCH ; cb
	const THUNDERBOLT  ; cc
	const ZAP_CANNON   ; cd
	const THUNDER      ; ce
; Psychic
	const AGILITY      ; cf
	const AMNESIA      ; d0
	const BARRIER      ; d1
	const CALM_MIND    ; d2
	const HYPNOSIS     ; d3
	const LIGHT_SCREEN ; d4
	const REFLECT      ; d5
	const REST         ; d6
	const TELEPORT     ; d7
	const MIRROR_COAT  ; d8
	const CONFUSION    ; d9
	const PSYBEAM      ; da
	const ZEN_HEADBUTT ; db
	const PSYCHIC_M    ; dc
	const DREAM_EATER  ; dd
	const FUTURE_SIGHT ; de
; Ice
	const HAIL         ; df
	const HAZE         ; e0
	const MIST         ; e1
	const ICICLE_SPEAR ; e2
	const POWDER_SNOW  ; e3
	const ICY_WIND     ; e4
	const AURORA_BEAM  ; e5
	const ICE_PUNCH    ; e6
	const ICICLE_CRASH ; e7
	const ICE_BEAM     ; e8
	const BLIZZARD     ; e9
; Dragon
	const DRAGON_RAGE  ; ea
	const TWISTER      ; eb
	const DRAGONBREATH ; ec
	const DRAGON_PULSE ; ed
	const OUTRAGE      ; ee
; Dark
	const NASTY_PLOT   ; ef
	const BEAT_UP      ; f0
	const PURSUIT      ; f1
	const THIEF        ; f2
	const BITE         ; f3
	const FEINT_ATTACK ; f4
	const NIGHT_SLASH  ; f5
	const CRUNCH       ; f6
	const DARK_PULSE   ; f7
; Fairy
	const CHARM        ; f8
	const SWEET_KISS   ; f9
	const DISARM_VOICE ; fa
	const DRAIN_KISS   ; fb
	const DAZZLINGLEAM ; fc
	const MOONBLAST    ; fd
	const PLAY_ROUGH   ; fe
DEF NUM_ATTACKS EQU const_value - 1

DEF CANNOT_MOVE EQU $ff

; Battle animations use the same constants as the moves up to this point.
; wFXAnimID holds them as words, and never a move ID.

	const ANIM_SWEET_SCENT_2     ; ff
	const ANIM_THROW_POKE_BALL   ; 100
	const ANIM_SEND_OUT_MON      ; 101
	const ANIM_RETURN_MON        ; 102
	const ANIM_CONFUSED          ; 103
	const ANIM_SLP               ; 104
	const ANIM_BRN               ; 105
	const ANIM_PSN               ; 106
	const ANIM_SAP               ; 107
	const ANIM_FRZ               ; 108
	const ANIM_PAR               ; 109
	const ANIM_IN_LOVE           ; 10a
	const ANIM_IN_SANDSTORM      ; 10b
	const ANIM_IN_NIGHTMARE      ; 10c
	const ANIM_IN_WHIRLPOOL      ; 10d
; battle anims
	const ANIM_MISS              ; 10e
	const ANIM_ENEMY_DAMAGE      ; 10f
	const ANIM_ENEMY_STAT_DOWN   ; 110
	const ANIM_PLAYER_STAT_DOWN  ; 111
	const ANIM_PLAYER_DAMAGE     ; 112
	const ANIM_WOBBLE            ; 113
	const ANIM_SHAKE             ; 114
	const ANIM_HIT_CONFUSION     ; 115
	const ANIM_IN_HAIL           ; 116
	const ANIM_STAT_UP           ; 117
	const ANIM_STAT_DOWN         ; 118
	const ANIM_HELD_ITEM_TRIGGER ; 119
DEF NUM_BATTLE_ANIMS EQU const_value - 1

; wNumHits uses offsets from ANIM_MISS
	const_def
	const BATTLEANIM_NONE
	const BATTLEANIM_ENEMY_DAMAGE
	const BATTLEANIM_ENEMY_STAT_DOWN
	const BATTLEANIM_PLAYER_STAT_DOWN
	const BATTLEANIM_PLAYER_DAMAGE
	const BATTLEANIM_WOBBLE
	const BATTLEANIM_SHAKE
	const BATTLEANIM_HIT_CONFUSION
