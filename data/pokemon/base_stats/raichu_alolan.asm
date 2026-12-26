	db 0 ; RAICHU_ALOLAN, 298

	db  60,  85,  50, 110,  95,  85
	evs   0,   0,   0,   3,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db ELECTRIC, PSYCHIC_TYPE ; type
	db 75 ; catch rate
	db 122 ; base exp
	db NO_ITEM, ORAN_BERRY ; items
	db GENDER_F50 ; gender ratio
	db 1 ; step cycles to hatch
	INCBIN "gfx/pokemon/raichu_alolan/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_FAIRY ; egg groups

	; tm/hm learnset
	tmhm DYNAMICPUNCH, CURSE, CALM_MIND, TOXIC, HIDDEN_POWER, HYPER_BEAM, PROTECT, RAIN_DANCE, IRON_TAIL, THUNDERBOLT, THUNDER, RETURN, DIG, PSYCHIC_M, ROCK_SMASH, DOUBLE_TEAM, SWIFT, REST, ATTRACT, THIEF, FOCUS_BLAST, GIGA_IMPACT, FLASH, SURF, STRENGTH, BODY_SLAM, DEFENSE_CURL, ENDURE, HEADBUTT, ROLLOUT, SLEEP_TALK, SWAGGER, THUNDERPUNCH, ZAP_CANNON, SNORE, MUD_SLAP, CHARGE_BEAM, DISARM_VOICE, DRAIN_KISS, SIGNAL_BEAM, PLAY_ROUGH
	; end
