	db 0 ; FARIGIRAF, 349

	db 120,  90,  70,  60, 110,  70
	evs   3,   0,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, PSYCHIC_TYPE ; type
	db 45 ; catch rate
	db 189 ; base exp
	db NO_ITEM, HONDEW_BERRY ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/farigiraf/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, CURSE, TOXIC, ZAP_CANNON, ROCK_SMASH, CALM_MIND, HIDDEN_POWER, SNORE, PROTECT, ENDURE, IRON_TAIL, THUNDER, EARTHQUAKE, RETURN, PSYCHIC_M, SHADOW_BALL, MUD_SLAP, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, SWIFT, DREAM_EATER, REST, ATTRACT, THIEF, NIGHTMARE, BODY_SLAM, BULLDOZE, CHARGE_BEAM, STRENGTH, THUNDERBOLT, DAZZLINGLEAM, NASTY_PLOT, ENERGY_BALL, SIGNAL_BEAM, ZEN_HEADBUTT, GIGA_IMPACT, SUNNY_DAY, RAIN_DANCE, DARK_PULSE, FLASH
	; end
