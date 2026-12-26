	db 0 ; ARON, 254

	db  50,  70, 100,  30,  40,  40
	evs   0,   0,   1,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db STEEL, ROCK ; type
	db 180 ; catch rate
	db 66 ; base exp
	db NO_ITEM, HARD_STONE ; items
	db GENDER_F50 ; gender ratio
	db 3 ; step cycles to hatch
	INCBIN "gfx/pokemon/aron/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_MONSTER, EGG_MONSTER ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, HEADBUTT, ROLLOUT, ROAR, ROCK_SMASH, MUD_SLAP, IRON_TAIL, EARTHQUAKE, DIG, BULLDOZE, SANDSTORM, ROCK_TOMB, STONE_EDGE, ROCK_BLAST, DEFENSE_CURL, FURY_CUTTER, CUT, STRENGTH, BODY_SLAM, IRON_DEFENSE, WATER_PULSE, AERIAL_ACE
	; end
