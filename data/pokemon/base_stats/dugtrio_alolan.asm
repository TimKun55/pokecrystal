	db 0 ; DUGTRIO_ALOLAN, 304

	db  35, 100,  60, 110,  50,  70
	evs   0,   0,   0,   2,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db GROUND, STEEL ; type
	db 50 ; catch rate
	db 153 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/dugtrio_alolan/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, HYPER_BEAM, PROTECT, BULLDOZE, EARTHQUAKE, RETURN, DIG, ROCK_SMASH, DOUBLE_TEAM, SLUDGE_BOMB, SANDSTORM, AERIAL_ACE, REST, ATTRACT, THIEF, GIGA_IMPACT, STONE_EDGE, CUT, BODY_SLAM, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, SNORE, ROCK_TOMB, MUD_SLAP, FEINT_ATTACK, ROCK_BLAST, NIGHT_SLASH, SAND_TOMB
	; end
