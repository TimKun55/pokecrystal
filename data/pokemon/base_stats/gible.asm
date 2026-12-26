	db 0 ; GIBLE, 269

	db  58,  70,  45,  42,  40,  45
	evs   0,   1,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db DRAGON, GROUND ; type
	db 45 ; catch rate
	db 60 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 4 ; step cycles to hatch
	INCBIN "gfx/pokemon/gible/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_MONSTER, EGG_DRAGON ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, HEADBUTT, ROCK_SMASH, MUD_SLAP, ROAR, DRAGONBREATH, EARTHQUAKE, DIG, BULLDOZE, SANDSTORM, ROCK_TOMB, STONE_EDGE, SAND_TOMB, IRON_TAIL, FLAMETHROWER, FIRE_BLAST, FURY_CUTTER, CUT, STRENGTH, SWIFT, BODY_SLAM, AERIAL_ACE
	; end
