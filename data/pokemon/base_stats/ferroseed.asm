	db 0 ; FERROSEED, 291

	db  44,  50,  91,  10,  24,  86
	evs   0,   0,   1,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db GRASS, STEEL ; type
	db 255 ; catch rate
	db 61 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/ferroseed/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_PLANT, EGG_MINERAL ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, HEADBUTT, ROLLOUT, SANDSTORM, GIGA_DRAIN, SOLARBEAM, ENERGY_BALL, FLASH, DEFENSE_CURL, ROCK_SMASH, THUNDER, THUNDERBOLT, BULLDOZE, IRON_DEFENSE, POISON_JAB
	; end
