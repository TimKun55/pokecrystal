	db 0 ; EXEGGUTOR_ALOLAN, 312

	db  95, 105,  85,  45, 125,  75
	evs   0,   0,   0,   0,   2,   0
	;   hp  atk  def  spd  sat  sdf

	db GRASS, DRAGON ; type
	db 45 ; catch rate
	db 212 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/exeggutor_alolan/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_PLANT, EGG_PLANT ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, HYPER_BEAM, PROTECT, GIGA_DRAIN, BULLDOZE, SOLARBEAM, EARTHQUAKE, RETURN, PSYCHIC_M, ROCK_SMASH, DOUBLE_TEAM, FLAMETHROWER, SLUDGE_BOMB, REST, ATTRACT, THIEF, ENERGY_BALL, GIGA_IMPACT, FLASH, STRENGTH, DREAM_EATER, ENDURE, HEADBUTT, ROLLOUT, SLEEP_TALK, SWAGGER, ZEN_HEADBUTT, SNORE, MEGA_DRAIN, SLUDGE, NIGHTMARE, DRAGONBREATH
	; end
