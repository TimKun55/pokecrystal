	db 0 ; FERROTHORN, 292

	db  74,  94, 131,  20,  54, 116
	evs   0,   0,   2,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db GRASS, STEEL ; type
	db 90 ; catch rate
	db 171 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/ferrothorn/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_PLANT, EGG_MINERAL ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, HEADBUTT, ROLLOUT, SANDSTORM, GIGA_DRAIN, SOLARBEAM, ENERGY_BALL, FLASH, DEFENSE_CURL, ROCK_SMASH, THUNDER, THUNDERBOLT, BULLDOZE, IRON_DEFENSE, POISON_JAB, CUT, STRENGTH, HYPER_BEAM, GIGA_IMPACT
	; end
