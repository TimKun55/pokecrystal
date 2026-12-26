	db 0 ; ARTICUNO_GALARIAN, 322

	db  90,  85,  85,  95, 125, 100
	evs   0,   0,   0,   0,   3,   0
	;   hp  atk  def  spd  sat  sdf

	db PSYCHIC_TYPE, FLYING ; type
	db 3 ; catch rate
	db 215 ; base exp
	db NO_ITEM, LUM_BERRY ; items
	db GENDER_UNKNOWN ; gender ratio
	db 80 ; step cycles to hatch
	INCBIN "gfx/pokemon/articuno_galarian/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm CURSE, CALM_MIND, ROAR, TOXIC, HIDDEN_POWER, HYPER_BEAM, PROTECT, RETURN, PSYCHIC_M, SHADOW_BALL, DOUBLE_TEAM, SWIFT, AERIAL_ACE, REST, STEEL_WING, DAZZLINGLEAM, GIGA_IMPACT, FLY, DREAM_EATER, ENDURE, SLEEP_TALK, SWAGGER, SNORE, MUD_SLAP, HURRICANE, SIGNAL_BEAM, AIR_SLASH
	; end
