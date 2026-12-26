	db 0 ; ZAPDOS_GALARIAN, 323

	db  90, 125,  90, 100,  85,  90
	evs   0,   3,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db FIGHTING, FLYING ; type
	db 3 ; catch rate
	db 216 ; base exp
	db NO_ITEM, LUM_BERRY ; items
	db GENDER_UNKNOWN ; gender ratio
	db 80 ; step cycles to hatch
	INCBIN "gfx/pokemon/zapdos_galarian/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm CURSE, ROAR, TOXIC, HIDDEN_POWER, HYPER_BEAM, PROTECT, BULLDOZE, RETURN, ROCK_SMASH, DOUBLE_TEAM, SWIFT, AERIAL_ACE, REST, STEEL_WING, FALSE_SWIPE, GIGA_IMPACT, FLY, BODY_SLAM, ENDURE, SLEEP_TALK, SWAGGER, SNORE, MUD_SLAP, HEAT_WAVE, HURRICANE, SIGNAL_BEAM
	; end
