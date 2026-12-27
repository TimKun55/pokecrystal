	db 0 ; KLEAVOR, 339

	db  70, 135,  95,  85,  45,  70
	evs   0,   2,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db BUG, ROCK ; type
	db 25 ; catch rate
	db 200 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/kleavor/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, HYPER_BEAM, PROTECT, RAIN_DANCE, RETURN, ROCK_SMASH, DOUBLE_TEAM, SWIFT, DEFENSE_CURL, AERIAL_ACE, REST, ATTRACT, THIEF, FALSE_SWIPE, X_SCISSOR, GIGA_IMPACT, STONE_EDGE, CUT, FLY, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, SNORE, FURY_CUTTER, SILVER_WIND, NIGHT_SLASH, SWORDS_DANCE
	; end
