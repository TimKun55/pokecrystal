	db 0 ; DIGLETT_ALOLAN, 303

	db  10,  55,  30,  90,  35,  45
	evs   0,   0,   0,   1,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db GROUND, STEEL ; type
	db 255 ; catch rate
	db 81 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/diglett_alolan/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, BULLDOZE, EARTHQUAKE, RETURN, DIG, ROCK_SMASH, DOUBLE_TEAM, SLUDGE_BOMB, SANDSTORM, AERIAL_ACE, REST, ATTRACT, THIEF, CUT, BODY_SLAM, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, SNORE, ROCK_TOMB, MUD_SLAP, FEINT_ATTACK, ROCK_BLAST, NIGHT_SLASH, SAND_TOMB
	; end
