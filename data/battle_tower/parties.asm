BattleTowerMons:
; 10 groups (one per floor level) of 21 mons (BATTLETOWER_NUM_UNIQUE_MON).
; Compact rows store only species, item, moves, EVs, DVs, personality,
; happiness and level. Stats, PP, OT/caught data and status are derived at load.
	table_width BATTLETOWER_MON_STRUCT_LENGTH

; BattleTowerMons group 1

	dw JOLTEON
	db LUM_BERRY
	dw THUNDERBOLT, HYPER_BEAM, SHADOW_BALL, ROAR
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 13, 11, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw ESPEON
	db LEFTOVERS
	dw MUD_SLAP, PSYCHIC_M, CALM_MIND, TOXIC
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 13, 15, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw UMBREON
	db SITRUS_BERRY
	dw SHADOW_BALL, IRON_TAIL, MUD_SLAP, TOXIC
	db 252, 0, 0, 0, 6, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 11, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CAREFUL, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw WOBBUFFET
	db FOCUS_BAND
	dw COUNTER, MIRROR_COAT, SAFEGUARD, DESTINY_BOND
	db 252, 6, 0, 0, 0, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 7, 15, 13, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CALM, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw KANGASKHAN
	db LUM_BERRY
	dw REVERSAL, HYPER_BEAM, EARTHQUAKE, ATTRACT
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 5, 14, 15, 12, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw CORSOLA
	db SCOPE_LENS
	dw SURF, PSYCHIC_M, RECOVER, ANCIENTPOWER
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 15, 14, 15, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw MILTANK
	db SITRUS_BERRY
	dw BLIZZARD, EARTHQUAKE, HYPER_BEAM, TOXIC
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 11, 11, 13, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw AERODACTYL
	db LEFTOVERS
	dw HYPER_BEAM, SUPERSONIC, EARTHQUAKE, BITE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 11, 15, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw LAPRAS
	db LUM_BERRY
	dw BLIZZARD, SURF, THUNDERBOLT, PSYCHIC_M
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw SNEASEL
	db SITRUS_BERRY
	dw SLASH, FEINT_ATTACK, SURF, BLIZZARD
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 11, 11, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw PORYGON2
	db BRIGHTPOWDER
	dw PSYCHIC_M, BLIZZARD, HYPER_BEAM, TRI_ATTACK
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 11, 13, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw MISDREAVUS
	db FOCUS_BAND
	dw DRAIN_KISS, MEAN_LOOK, PAIN_SPLIT, SHADOW_BALL
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 15, 13, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw HOUNDOUR
	db SITRUS_BERRY
	dw FEINT_ATTACK, SOLARBEAM, ROAR, SUNNY_DAY
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw GIRAFARIG
	db KINGS_ROCK
	dw PSYBEAM, MUD_SLAP, SHADOW_BALL, AGILITY
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 13, 15, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw BLISSEY
	db QUICK_CLAW
	dw HEADBUTT, SOLARBEAM, ROLLOUT, STRENGTH
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 12, 13, 15, 12, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw SNORLAX
	db LUM_BERRY
	dw HEADBUTT, PROTECT, SNORE, SURF
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 15, 15, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw EXEGGUTOR
	db KINGS_ROCK
	dw TOXIC, GIGA_DRAIN, THIEF, CONFUSION
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 10, 15, 14, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw HERACROSS
	db SITRUS_BERRY
	dw REVERSAL, ENDURE, COUNTER, ROCK_SMASH
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 7, 15, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 10 ; Level

	dw UNOWN
	db ORAN_BERRY
	dw HIDDEN_POWER, OMINOUS_WIND, 0, 0
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 15, 15, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, UNOWN_Z ; nature/form
	db 0 ; Happiness
	db 10 ; Level

	dw TAUROS
	db KINGS_ROCK
	dw HEADBUTT, SWAGGER, TAIL_WHIP, ICY_WIND
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 6, 5, 5, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 0 ; Happiness
	db 10 ; Level

	dw MR__MIME
	db QUICK_CLAW
	dw TOXIC, BULK_UP, FIRE_PUNCH, HEADBUTT
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 7, 3, 6, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 10 ; Level


; BattleTowerMons group 2

	dw UMBREON
	db LEFTOVERS
	dw PROTECT, TOXIC, MUD_SLAP, ATTRACT
	db 252, 0, 0, 0, 6, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 6, 12, 15, 11, 12, 12 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CAREFUL, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw STARMIE
	db SITRUS_BERRY
	dw RECOVER, PSYCHIC_M, SURF, CALM_MIND
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 11, 13, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw GYARADOS
	db LUM_BERRY
	dw HYPER_BEAM, DRAGON_RAGE, THUNDERBOLT, FIRE_BLAST
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 15, 10, 15, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw STEELIX
	db SITRUS_BERRY
	dw ROAR, IRON_TAIL, SWAGGER, EARTHQUAKE
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 15, 15, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw ALAKAZAM
	db BERRY_JUICE
	dw PSYCHIC_M, CALM_MIND, TOXIC, CHARGE_BEAM
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw ARCANINE
	db BRIGHTPOWDER
	dw FLAMETHROWER, ROAR, HYPER_BEAM, IRON_TAIL
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 11, 15, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw HERACROSS
	db FOCUS_BAND
	dw ENDURE, REVERSAL, MEGAHORN, EARTHQUAKE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 15, 13, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw EXEGGUTOR
	db LEFTOVERS
	dw HYPER_BEAM, PSYCHIC_M, TOXIC, DREAM_EATER
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw AERODACTYL
	db SITRUS_BERRY
	dw REST, HYPER_BEAM, EARTHQUAKE, DRAGON_RAGE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 11, 11, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw BLISSEY
	db BRIGHTPOWDER
	dw PSYCHIC_M, DAZZLINGLEAM, FRESH_SNACK, COUNTER
	db 252, 6, 0, 0, 0, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 11, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CALM, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw LAPRAS
	db SITRUS_BERRY
	dw PSYCHIC_M, THUNDERBOLT, BLIZZARD, CONFUSE_RAY
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 15, 14, 13, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw PIKACHU
	db LIGHT_BALL
	dw THUNDERBOLT, THUNDER_WAVE, STRENGTH, TOXIC
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 10, 15, 12, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw SCIZOR
	db FOCUS_BAND
	dw STEEL_WING, SLASH, TOXIC, SANDSTORM
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw HITMONCHAN
	db SITRUS_BERRY
	dw THUNDERPUNCH, ICE_PUNCH, FIRE_PUNCH, MEGA_PUNCH
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 11, 15, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw TAUROS
	db BRIGHTPOWDER
	dw THUNDERBOLT, EARTHQUAKE, HYPER_BEAM, BLIZZARD
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 11, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw AZUMARILL
	db MYSTIC_WATER
	dw SURF, BLIZZARD, ATTRACT, RAIN_DANCE
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 13, 15, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw MILTANK
	db KINGS_ROCK
	dw EARTHQUAKE, THUNDER, ATTRACT, SURF
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 15, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw WIGGLYTUFF
	db SITRUS_BERRY
	dw HYPER_BEAM, BLIZZARD, FIRE_BLAST, ATTRACT
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 6, 12, 7, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 20 ; Level

	dw WIGGLYTUFF
	db PINK_BOW
	dw PSYCHIC_M, SWAGGER, MUD_SLAP, HEADBUTT
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 12, 7, 7, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 0 ; Happiness
	db 20 ; Level

	dw NIDOKING
	db ORAN_BERRY
	dw BLIZZARD, EARTHQUAKE, SURF, THUNDERPUNCH
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 8, 5, 6, 4, 6, 6 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 0 ; Happiness
	db 20 ; Level

	dw QUAGSIRE
	db QUICK_CLAW
	dw AMNESIA, EARTHQUAKE, SURF, RAIN_DANCE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 5, 5, 4, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 20 ; Level


; BattleTowerMons group 3

	dw JOLTEON
	db LUM_BERRY
	dw THUNDERBOLT, THUNDER_WAVE, ROAR, MUD_SLAP
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 11, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw POLIWRATH
	db BRIGHTPOWDER
	dw DOUBLE_TEAM, SURF, WATER_PULSE, FOCUS_BLAST
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 13, 15, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw STARMIE
	db LEFTOVERS
	dw THUNDER_WAVE, PSYCHIC_M, RECOVER, SURF
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 15, 15, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw JYNX
	db SITRUS_BERRY
	dw BLIZZARD, SING, DREAM_EATER, ATTRACT
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 12, 15, 11, 14, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw DUGTRIO
	db KINGS_ROCK
	dw EARTHQUAKE, SLUDGE_BOMB, SLASH, MUD_SLAP
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 15, 15, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw BELLOSSOM
	db BRIGHTPOWDER
	dw GIGA_DRAIN, SUNNY_DAY, SOLARBEAM, DOUBLE_TEAM
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 15, 13, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw BLISSEY
	db LEFTOVERS
	dw TOXIC, REFLECT, FRESH_SNACK, PROTECT
	db 252, 6, 0, 0, 0, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 11, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CALM, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw HOUNDOOM
	db CHARCOAL
	dw FLAMETHROWER, CRUNCH, SHADOW_BALL, DREAM_EATER
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw MACHAMP
	db LUM_BERRY
	dw CROSS_CHOP, ICE_PUNCH, EARTHQUAKE, FIRE_BLAST
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 13, 11, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw CROBAT
	db SITRUS_BERRY
	dw ATTRACT, CONFUSE_RAY, TOXIC, WING_ATTACK
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 6, 14, 15, 13, 12, 12 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw PORYGON2
	db BRIGHTPOWDER
	dw PSYCHIC_M, RECOVER, HYPER_BEAM, TRI_ATTACK
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 15, 13, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw MAROWAK
	db THICK_CLUB
	dw EARTHQUAKE, RETURN, HYPER_BEAM, BULLDOZE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 13, 14, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 255 ; Happiness
	db 30 ; Level

	dw ELECTRODE
	db BRIGHTPOWDER
	dw LIGHT_SCREEN, THUNDERBOLT, PROTECT, THUNDER
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 11, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw LAPRAS
	db LEFTOVERS
	dw RAIN_DANCE, WATER_GUN, ICY_WIND, STRENGTH
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw LANTURN
	db SITRUS_BERRY
	dw RAIN_DANCE, THUNDER, SURF, REVERSAL
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 13, 14, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw ESPEON
	db LUM_BERRY
	dw CONFUSION, SWIFT, TOXIC, CALM_MIND
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 15, 15, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw TENTACRUEL
	db KINGS_ROCK
	dw WRAP, TOXIC, SLUDGE_BOMB, BUBBLEBEAM
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 10, 15, 14, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw GENGAR
	db SITRUS_BERRY
	dw THIEF, LICK, NIGHT_SHADE, GIGA_DRAIN
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 7, 15, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 30 ; Level

	dw URSARING
	db SITRUS_BERRY
	dw HEADBUTT, PROTECT, ROAR, LEER
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 7, 7, 4, 5, 5 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 30 ; Level

	dw FARFETCH_D
	db LEEK
	dw SLASH, POISON_JAB, WING_ATTACK, SWORDS_DANCE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 6, 7, 7, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 30 ; Level

	dw PRIMEAPE
	db LUM_BERRY
	dw LOW_KICK, KARATE_CHOP, REVERSAL, FOCUS_ENERGY
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 7, 7, 6, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 30 ; Level


; BattleTowerMons group 4

	dw TAUROS
	db SITRUS_BERRY
	dw RETURN, HYPER_BEAM, EARTHQUAKE, IRON_TAIL
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 255 ; Happiness
	db 40 ; Level

	dw KINGDRA
	db LEFTOVERS
	dw SURF, DRAGONBREATH, HYPER_BEAM, BLIZZARD
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw SNORLAX
	db QUICK_CLAW
	dw ATTRACT, BODY_SLAM, BULK_UP, EARTHQUAKE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 13, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw LAPRAS
	db LEFTOVERS
	dw THUNDERBOLT, ICE_BEAM, CONFUSE_RAY, SURF
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw STEELIX
	db SITRUS_BERRY
	dw SANDSTORM, IRON_TAIL, EARTHQUAKE, TOXIC
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 15, 13, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw ALAKAZAM
	db KINGS_ROCK
	dw PSYCHIC_M, THUNDERPUNCH, RECOVER, FIRE_PUNCH
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw STARMIE
	db LEFTOVERS
	dw BLIZZARD, THUNDERBOLT, SURF, PSYCHIC_M
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 13, 11, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw WOBBUFFET
	db SITRUS_BERRY
	dw COUNTER, MIRROR_COAT, SAFEGUARD, DESTINY_BOND
	db 252, 6, 0, 0, 0, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 11, 15, 14, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CALM, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw GOLEM
	db FOCUS_BAND
	dw EXPLOSION, EARTHQUAKE, MEGA_PUNCH, ROCK_SLIDE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw SCIZOR
	db SCOPE_LENS
	dw SLASH, STEEL_WING, PURSUIT, HYPER_BEAM
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 11, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw DUGTRIO
	db KINGS_ROCK
	dw EARTHQUAKE, HYPER_BEAM, SLUDGE_BOMB, MUD_SLAP
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 15, 14, 11, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw SLOWBRO
	db LUM_BERRY
	dw SURF, PSYCHIC_M, EARTHQUAKE, BLIZZARD
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 11, 15, 12, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw PORYGON2
	db NO_ITEM
	dw CHARGE_BEAM, CONVERSION, PSYBEAM, THIEF
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 9, 11, 12, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw ARCANINE
	db CHARCOAL
	dw FLAME_CHARGE, LEER, BODY_SLAM, ROAR
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 15, 14, 11, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw FORRETRESS
	db LEFTOVERS
	dw RAPID_SPIN, PROTECT, TOXIC, SANDSTORM
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 15, 10, 7, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw OMASTAR
	db SITRUS_BERRY
	dw CURSE, WATER_GUN, ANCIENTPOWER, ROCK_SMASH
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 15, 15, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw CHARIZARD
	db KINGS_ROCK
	dw FIRE_SPIN, DRAGON_RAGE, FLY, SLASH
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 10, 15, 14, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw EXEGGUTOR
	db BRIGHTPOWDER
	dw ENERGY_BALL, STOMP, CALM_MIND, PSYCHIC_M
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 7, 14, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 40 ; Level

	dw HYPNO
	db BRIGHTPOWDER
	dw CONFUSION, THUNDERPUNCH, HEADBUTT, DISABLE
	db 252, 0, 0, 0, 6, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 7, 7, 7, 10, 10 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CAREFUL, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 40 ; Level

	dw MUK
	db QUICK_CLAW
	dw SCREECH, TOXIC, SLUDGE, HARDEN
	db 252, 0, 0, 0, 6, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 7, 5, 6, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CAREFUL, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 40 ; Level

	dw ELECTABUZZ
	db KINGS_ROCK
	dw LIGHT_SCREEN, THUNDERPUNCH, SWIFT, SNORE
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 6, 5, 7, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 0 ; Happiness
	db 40 ; Level


; BattleTowerMons group 5

	dw KINGDRA
	db WISE_GLASSES
	dw SURF, HYPER_BEAM, BLIZZARD, DRAGONBREATH
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 13, 15, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw HOUNDOOM
	db LUM_BERRY
	dw REST, CRUNCH, DREAM_EATER, FLAMETHROWER
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 13, 15, 12, 12 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw SHUCKLE
	db LEFTOVERS
	dw SANDSTORM, REST, TOXIC, WRAP
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 12, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw SNORLAX
	db LEFTOVERS
	dw HYPER_BEAM, EARTHQUAKE, SURF, BULK_UP
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw LAPRAS
	db SITRUS_BERRY
	dw THUNDERBOLT, SURF, CONFUSE_RAY, BLIZZARD
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 13, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw JOLTEON
	db KINGS_ROCK
	dw THUNDERBOLT, THUNDER_WAVE, SHADOW_BALL, HIDDEN_POWER
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 13, 15, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw SCIZOR
	db LEFTOVERS
	dw GIGA_IMPACT, SLASH, AGILITY, METAL_CLAW
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 15, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw SLOWKING
	db CHESTO_BERRY
	dw REST, SURF, PSYCHIC_M, AMNESIA
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 15, 13, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 15 ; Happiness
	db 50 ; Level

	dw MACHAMP
	db SITRUS_BERRY
	dw CROSS_CHOP, EARTHQUAKE, FIRE_BLAST, THUNDERPUNCH
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 12, 15, 15, 14, 12, 12 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 13 ; Happiness
	db 50 ; Level

	dw STARMIE
	db SCOPE_LENS
	dw THUNDER_WAVE, RECOVER, THUNDERBOLT, SURF
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 15, 15, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw DUGTRIO
	db KINGS_ROCK
	dw EARTHQUAKE, SLASH, HYPER_BEAM, SLUDGE_BOMB
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 7, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw ELECTRODE
	db LUM_BERRY
	dw THUNDERBOLT, EXPLOSION, MIRROR_COAT, REST
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 7, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw AERODACTYL
	db KINGS_ROCK
	dw GIGA_IMPACT, EARTHQUAKE, ROCK_SLIDE, IRON_TAIL
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 13, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw CROBAT
	db LEFTOVERS
	dw CONFUSE_RAY, WING_ATTACK, SLUDGE_BOMB, TOXIC
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 15, 15, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw ZAPDOS
	db LIFE_ORB
	dw DRILL_PECK, THUNDERBOLT, THUNDER_WAVE, HYPER_BEAM
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 13, 13, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw SKARMORY
	db SITRUS_BERRY
	dw SANDSTORM, FLY, STEEL_WING, TOXIC
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 7, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw FORRETRESS
	db LEFTOVERS
	dw SANDSTORM, TOXIC, EXPLOSION, SWAGGER
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 12, 15, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw STEELIX
	db LUM_BERRY
	dw SANDSTORM, IRON_TAIL, REST, EARTHQUAKE
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 13, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level

	dw GIRAFARIG
	db SCOPE_LENS
	dw DREAM_EATER, CRUNCH, PSYCHIC_M, EARTHQUAKE
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 6, 4, 5, 5, 6, 6 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 50 ; Level

	dw GYARADOS
	db MUSCLE_BAND
	dw GIGA_IMPACT, AQUA_TAIL, RAIN_DANCE, OUTRAGE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 7, 5, 6, 5, 5 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 50 ; Level

	dw ARTICUNO
	db LIFE_ORB
	dw ICE_BEAM, AERIAL_ACE, WATER_PULSE, SIGNAL_BEAM
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 6, 4, 5, 5, 6, 6 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 0 ; Happiness
	db 50 ; Level


; BattleTowerMons group 6

	dw KINGDRA
	db WISE_GLASSES
	dw DRAGON_PULSE, SURF, HYPER_BEAM, BLIZZARD
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw TYRANITAR
	db MUSCLE_BAND
	dw CRUNCH, EARTHQUAKE, ROCK_SLIDE, GIGA_IMPACT
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw HOUNDOOM
	db LUM_BERRY
	dw FLAMETHROWER, CRUNCH, DREAM_EATER, REST
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 11, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw PORYGON2
	db LEFTOVERS
	dw HYPER_BEAM, RECOVER, TOXIC, THUNDERBOLT
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 13, 13, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw MACHAMP
	db LIFE_ORB
	dw FIRE_PUNCH, DRAIN_PUNCH, THUNDERPUNCH, EARTHQUAKE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw ZAPDOS
	db LIFE_ORB
	dw HEAT_WAVE, AIR_SLASH, THUNDERBOLT, THUNDER_WAVE
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 13, 15, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw WOBBUFFET
	db SITRUS_BERRY
	dw COUNTER, MIRROR_COAT, DESTINY_BOND, SAFEGUARD
	db 252, 6, 0, 0, 0, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CALM, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw AERODACTYL
	db LEFTOVERS
	dw GIGA_IMPACT, ROCK_SLIDE, EARTHQUAKE, IRON_BASH
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 13, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw DRAGONITE
	db MUSCLE_BAND
	dw GIGA_IMPACT, ICE_BEAM, THUNDERBOLT, OUTRAGE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 13, 15, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw UMBREON
	db SITRUS_BERRY
	dw MUD_SLAP, HEALINGLIGHT, PSYCHIC_M, FEINT_ATTACK
	db 252, 0, 0, 0, 6, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CAREFUL, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw ARCANINE
	db CHARCOAL
	dw FLAMETHROWER, CRUNCH, EXTREMESPEED, IRON_TAIL
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw SKARMORY
	db LUM_BERRY
	dw STEEL_WING, FLY, TOXIC, PROTECT
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 11, 14, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw BLISSEY
	db LEFTOVERS
	dw FRESH_SNACK, TOXIC, PROTECT, PSYCHIC_M
	db 252, 6, 0, 0, 0, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 11, 12, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CALM, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw SNORLAX
	db LEFTOVERS
	dw ROCK_SLIDE, SURF, BODY_SLAM, EARTHQUAKE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 10, 15, 10, 15, 12, 12 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw HERACROSS
	db FOCUS_BAND
	dw REVERSAL, MEGAHORN, EARTHQUAKE, COUNTER
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 15, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw JYNX
	db LUM_BERRY
	dw BLIZZARD, PSYCHIC_M, SHADOW_BALL, DRAIN_KISS
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 15, 14, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw BLASTOISE
	db SCOPE_LENS
	dw AQUA_TAIL, IRON_BASH, RAPID_SPIN, BLIZZARD
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 10, 15, 14, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw RHYDON
	db QUICK_CLAW
	dw EARTHQUAKE, AQUA_TAIL, IRON_TAIL, ROCK_SLIDE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 11, 15, 10, 10 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 60 ; Level

	dw SANDSLASH
	db SCOPE_LENS
	dw EARTHQUAKE, SLASH, POISON_JAB, NIGHT_SLASH
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 11, 7, 6, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 0 ; Happiness
	db 60 ; Level

	dw PARASECT
	db LIFE_ORB
	dw SPORE, GIGA_DRAIN, HEX, SLUDGE_BOMB
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 3, 6, 6, 5, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 60 ; Level

	dw GOLEM
	db LIFE_ORB
	dw EXPLOSION, EARTHQUAKE, FIRE_PUNCH, ROCK_TOMB
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 7, 6, 5, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 60 ; Level


; BattleTowerMons group 7

	dw JOLTEON
	db LUM_BERRY
	dw THUNDERBOLT, HYPER_BEAM, SHADOW_BALL, ROAR
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 11, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw VAPOREON
	db LEFTOVERS
	dw BLIZZARD, SHADOW_BALL, SURF, MUD_SLAP
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 11, 15, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw UMBREON
	db SITRUS_BERRY
	dw FEINT_ATTACK, HEALINGLIGHT, MUD_SLAP, TOXIC
	db 252, 0, 0, 0, 6, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 13, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CAREFUL, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw BLISSEY
	db SITRUS_BERRY
	dw COUNTER, FRESH_SNACK, SHADOW_BALL, THUNDERBOLT
	db 252, 6, 0, 0, 0, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 15, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CALM, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw SNORLAX
	db LEFTOVERS
	dw ROCK_SLIDE, EARTHQUAKE, ZEN_HEADBUTT, GROWTH_PUNCH
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 13, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw HOUNDOOM
	db KINGS_ROCK
	dw DARK_PULSE, FLAMETHROWER, SHADOW_BALL, NASTY_PLOT
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 13, 12, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw TYRANITAR
	db LEFTOVERS
	dw EARTHQUAKE, CRUNCH, STONE_EDGE, GIGA_IMPACT
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 11, 13, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw ZAPDOS
	db LIFE_ORB
	dw THUNDERBOLT, AIR_SLASH, THUNDER_WAVE, HYPER_BEAM
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 11, 13, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw EXEGGUTOR
	db LUM_BERRY
	dw REST, EXPLOSION, PSYCHIC_M, GIGA_DRAIN
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw UMBREON
	db SITRUS_BERRY
	dw HEALINGLIGHT, FEINT_ATTACK, PSYCHIC_M, SHADOW_BALL
	db 252, 6, 0, 0, 0, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CALM, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw GYARADOS
	db MUSCLE_BAND
	dw AQUA_TAIL, CRUNCH, GIGA_IMPACT, BULLDOZE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 11, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw QUAGSIRE
	db LUM_BERRY
	dw EARTHQUAKE, SURF, SLUDGE_BOMB, IRON_TAIL
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 13, 14, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw URSARING
	db SCOPE_LENS
	dw SLASH, EARTHQUAKE, HYPER_BEAM, THUNDERPUNCH
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw MR__MIME
	db KINGS_ROCK
	dw REFLECT, FIRE_PUNCH, PSYCHIC_M, ENCORE
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 11, 13, 15, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw PRIMEAPE
	db QUICK_CLAW
	dw CROSS_CHOP, ICE_PUNCH, THUNDERPUNCH, ROCK_SLIDE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 11, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw GIRAFARIG
	db SITRUS_BERRY
	dw AGILITY, BATON_PASS, CRUNCH, EARTHQUAKE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 15, 14, 15, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw HITMONLEE
	db FOCUS_BAND
	dw REVERSAL, ENDURE, BODY_SLAM, MEGA_KICK
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 10, 15, 14, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw HERACROSS
	db BRIGHTPOWDER
	dw REVERSAL, ENDURE, MEGAHORN, EARTHQUAKE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 7, 15, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 70 ; Level

	dw VENUSAUR
	db BRIGHTPOWDER
	dw SUNNY_DAY, SOLARBEAM, HEALINGLIGHT, HYPER_BEAM
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 8, 7, 6, 4, 4, 4 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 0 ; Happiness
	db 70 ; Level

	dw CHARIZARD
	db SCOPE_LENS
	dw SLASH, EARTHQUAKE, HYPER_BEAM, FLAMETHROWER
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 8, 5, 6, 4, 4, 4 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 0 ; Happiness
	db 70 ; Level

	dw BLASTOISE
	db QUICK_CLAW
	dw HYDRO_PUMP, ICE_PUNCH, HYPER_BEAM, IRON_TAIL
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 8, 7, 6, 6, 4, 4 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 0 ; Happiness
	db 70 ; Level


; BattleTowerMons group 8

	dw JOLTEON
	db LUM_BERRY
	dw THUNDERBOLT, HYPER_BEAM, SHADOW_BALL, ROAR
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw SNORLAX
	db LEFTOVERS
	dw ZEN_HEADBUTT, BELLY_DRUM, GROWTH_PUNCH, EARTHQUAKE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 11, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw HOUNDOOM
	db CHESTO_BERRY
	dw REST, CRUNCH, FLAMETHROWER, SUNNY_DAY
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 13, 13, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw TAUROS
	db LIFE_ORB
	dw EARTHQUAKE, BODY_SLAM, IRON_TAIL, HYPER_BEAM
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 13, 13, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw LAPRAS
	db CHESTO_BERRY
	dw REST, SURF, CONFUSE_RAY, PSYCHIC_M
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 15, 13, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw TYRANITAR
	db LUM_BERRY
	dw REST, CRUNCH, EARTHQUAKE, ROCK_SLIDE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 15, 13, 11, 11 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw GENGAR
	db SITRUS_BERRY
	dw THUNDERBOLT, SHADOW_BALL, CONFUSE_RAY, THIEF
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 13, 14, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw FORRETRESS
	db LEFTOVERS
	dw IRON_BASH, TOXIC, EARTHQUAKE, SWAGGER
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw KINGDRA
	db CHESTO_BERRY
	dw REST, SURF, BLIZZARD, DRAGON_PULSE
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 11, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw DRAGONITE
	db SITRUS_BERRY
	dw THUNDER_WAVE, AQUA_TAIL, THUNDERBOLT, OUTRAGE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 13, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw PORYGON2
	db LIFE_ORB
	dw THUNDERBOLT, RECOVER, HYPER_BEAM, TRI_ATTACK
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 15, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw JYNX
	db QUICK_CLAW
	dw SING, BLIZZARD, DREAM_EATER, PSYCHIC_M
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 15, 13, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw MANTINE
	db SITRUS_BERRY
	dw SURF, CONFUSE_RAY, BLIZZARD, WING_ATTACK
	db 252, 6, 0, 0, 0, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 15, 13, 12, 12 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CALM, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw SKARMORY
	db QUICK_CLAW
	dw STEEL_WING, FLY, MUD_SLAP, TOXIC
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw MOLTRES
	db LIFE_ORB
	dw FLAMETHROWER, HURRICANE, STEEL_WING, HYPER_BEAM
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw AERODACTYL
	db LUM_BERRY
	dw HYPER_BEAM, REST, EARTHQUAKE, STONE_EDGE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 15, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw ELECTRODE
	db KINGS_ROCK
	dw THUNDERBOLT, EXPLOSION, MIRROR_COAT, TOXIC
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 15, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw DUGTRIO
	db SITRUS_BERRY
	dw SLASH, EARTHQUAKE, THIEF, MUD_SLAP
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 13, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 80 ; Level

	dw VICTREEBEL
	db QUICK_CLAW
	dw GIGA_DRAIN, SLUDGE_BOMB, HYPER_BEAM, TOXIC
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 5, 6, 5, 6, 5, 5 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 80 ; Level

	dw PINSIR
	db LIFE_ORB
	dw GIGA_IMPACT, X_SCISSOR, STRENGTH, TOXIC
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 8, 7, 4, 6, 4, 4 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 80 ; Level

	dw GRANBULL
	db BRIGHTPOWDER
	dw DRAIN_PUNCH, SHADOW_BALL, GIGA_IMPACT, THUNDERPUNCH
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 7, 6, 5, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 80 ; Level


; BattleTowerMons group 9

	dw UMBREON
	db LEFTOVERS
	dw NIGHT_SLASH, MUD_SLAP, IRON_TAIL, CONFUSE_RAY
	db 252, 0, 0, 0, 6, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CAREFUL, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw DRAGONITE
	db LIFE_ORB
	dw FIRE_PUNCH, GIGA_IMPACT, OUTRAGE, STEEL_WING
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw STARMIE
	db LEFTOVERS
	dw ICE_BEAM, THUNDERBOLT, SURF, PSYCHIC_M
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 15, 13, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw CLOYSTER
	db LEFTOVERS
	dw ICICLE_CRASH, POISON_JAB, SURF, BODY_SLAM
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 13, 11, 13, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw CROBAT
	db SITRUS_BERRY
	dw SLUDGE_BOMB, ACROBATICS, CONFUSE_RAY, X_SCISSOR
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 12, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw PORYGON2
	db QUICK_CLAW
	dw TOXIC, THUNDERBOLT, RECOVER, HYPER_BEAM
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw KINGDRA
	db LEFTOVERS
	dw DRAGON_PULSE, SURF, HYPER_BEAM, BLIZZARD
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 15, 13, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw TYRANITAR
	db QUICK_CLAW
	dw GIGA_IMPACT, CRUNCH, EARTHQUAKE, STONE_EDGE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 15, 13, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw LAPRAS
	db CHESTO_BERRY
	dw REST, SURF, THUNDERBOLT, ICE_BEAM
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 11, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw ESPEON
	db LIFE_ORB
	dw PSYCHIC_M, SHADOW_BALL, DRAIN_KISS, CALM_MIND
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw MACHAMP
	db LIFE_ORB
	dw CROSS_CHOP, DRAIN_PUNCH, STONE_EDGE, EARTHQUAKE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw SNORLAX
	db LIFE_ORB
	dw REST, SNORE, ZEN_HEADBUTT, BODY_SLAM
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 15, 14, 15, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw ARCANINE
	db CHESTO_BERRY
	dw SUNNY_DAY, FLAMETHROWER, EXTREMESPEED, REST
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 15, 13, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw BLISSEY
	db LEFTOVERS
	dw SOLARBEAM, SUNNY_DAY, FRESH_SNACK, FIRE_BLAST
	db 252, 6, 0, 0, 0, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 11, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CALM, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw HOUNDOOM
	db BRIGHTPOWDER
	dw FLAMETHROWER, DARK_PULSE, SUNNY_DAY, SOLARBEAM
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 11, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw SKARMORY
	db QUICK_CLAW
	dw SANDSTORM, STEEL_WING, TOXIC, RETURN
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 14, 15, 15, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 255 ; Happiness
	db 90 ; Level

	dw SHUCKLE
	db LEFTOVERS
	dw TOXIC, WRAP, PROTECT, ENCORE
	db 252, 0, 252, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 10, 15, 14, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db IMPISH, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw FLAREON
	db CHESTO_BERRY
	dw FLAME_CHARGE, BODY_SLAM, MUD_SLAP, DOUBLE_TEAM
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 15, 15, 7, 15, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 90 ; Level

	dw MILTANK
	db LEFTOVERS
	dw FRESH_SNACK, EARTHQUAKE, ATTRACT, BODY_SLAM
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 7, 4, 7, 5, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 90 ; Level

	dw TAUROS
	db LIFE_ORB
	dw MEGAHORN, GIGA_IMPACT, OUTRAGE, EARTHQUAKE
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 6, 6, 5, 7, 6, 6 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 0 ; Happiness
	db 90 ; Level

	dw MUK
	db QUICK_CLAW
	dw TOXIC, GUNK_SHOT, DRAIN_PUNCH, FEINT_ATTACK
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 8, 5, 4, 4, 4, 4 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 90 ; Level


; BattleTowerMons group 10

	dw HOUNDOOM
	db CHESTO_BERRY
	dw DARK_PULSE, FLAMETHROWER, NASTY_PLOT, REST
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 13, 13 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw MACHAMP
	db LIFE_ORB
	dw DRAIN_PUNCH, EARTHQUAKE, STONE_EDGE, THIEF
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw KINGDRA
	db CHOICE_SPECS
	dw SCALD, DRAGON_PULSE, ICE_BEAM, SLUDGE
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 15, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw JOLTEON
	db LUM_BERRY
	dw THUNDERBOLT, HYPER_BEAM, SHADOW_BALL, MUD_SLAP
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw TAUROS
	db LIFE_ORB
	dw GIGA_IMPACT, EARTHQUAKE, IRON_TAIL, ZEN_HEADBUTT
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw ARCANINE
	db LEFTOVERS
	dw FLAME_CHARGE, EXTREMESPEED, IRON_TAIL, PLAY_ROUGH
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 13, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw CHARIZARD
	db SCOPE_LENS
	dw FIRE_BLAST, HURRICANE, ANCIENTPOWER, DRAGON_PULSE
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 15, 14, 13, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw ELECTRODE
	db BRIGHTPOWDER
	dw THUNDER_WAVE, THUNDERBOLT, EXPLOSION, MIRROR_COAT
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 11, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw RHYDON
	db MUSCLE_BAND
	dw AQUA_TAIL, EARTHQUAKE, GIGA_IMPACT, STONE_EDGE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw STEELIX
	db LEFTOVERS
	dw EARTHQUAKE, GIGA_IMPACT, IRON_BASH, STONE_EDGE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 13, 13, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw FARFETCH_D
	db LEEK
	dw AERIAL_ACE, SLASH, POISON_JAB, NIGHT_SLASH
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 12, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw MISDREAVUS
	db FOCUS_BAND
	dw DRAIN_KISS, MEAN_LOOK, PAIN_SPLIT, SHADOW_BALL
	db 6, 0, 0, 252, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 11, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db TIMID, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw SNEASEL
	db MUSCLE_BAND
	dw NIGHT_SLASH, ICICLE_CRASH, X_SCISSOR, POISON_JAB
	db 6, 252, 0, 252, 0, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 13, 14, 15, 15 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db JOLLY, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw SCIZOR
	db QUICK_CLAW
	dw IRON_BASH, X_SCISSOR, SLASH, TOXIC
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 15, 11, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw BLISSEY
	db LEFTOVERS
	dw THUNDERBOLT, BLIZZARD, FIRE_BLAST, FRESH_SNACK
	db 252, 6, 0, 0, 0, 252 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 14, 13, 13, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db CALM, GENDER_MASK ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw PILOSWINE
	db MUSCLE_BAND
	dw STONE_EDGE, ICICLE_CRASH, GIGA_IMPACT, EARTHQUAKE
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 15, 14, 15, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw EXEGGUTOR
	db WISE_GLASSES
	dw PSYCHIC_M, TOXIC, SLUDGE_BOMB, GIGA_DRAIN
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 10, 15, 14, 15, 14, 14 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw OMASTAR
	db LEFTOVERS
	dw SURF, ANCIENTPOWER, BLIZZARD, TOXIC
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 13, 15, 11, 14, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, MALE ; nature/gender
	db 100 ; Happiness
	db 100 ; Level

	dw GOLEM
	db MUSCLE_BAND
	dw GROWTH_PUNCH, EARTHQUAKE, STONE_EDGE, FIRE_PUNCH
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 8, 7, 4, 4, 6, 6 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 100 ; Level

	dw HITMONCHAN
	db MUSCLE_BAND
	dw DRAIN_PUNCH, FIRE_PUNCH, THUNDERPUNCH, ICE_PUNCH
	db 252, 252, 0, 0, 6, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 6, 6, 7, 7, 6, 6 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db ADAMANT, MALE ; nature/gender
	db 0 ; Happiness
	db 100 ; Level

	dw LANTURN
	db SCOPE_LENS
	dw HYDRO_PUMP, RAIN_DANCE, ZAP_CANNON, SIGNAL_BEAM
	db 252, 6, 0, 0, 252, 0 ; EVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	dn 11, 7, 6, 5, 7, 7 ; DVs: HP, Atk, Def, Spe, Sp.Atk, Sp.Def
	db MODEST, GENDER_MASK ; nature/gender
	db 0 ; Happiness
	db 100 ; Level

	assert_table_length 10 * BATTLETOWER_NUM_UNIQUE_MON
