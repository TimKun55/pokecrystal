	db 0 ; ARCANINE_HISUIAN, 332

	db  95, 115,  80,  90,  95,  80
	evs   0,   2,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db FIRE, ROCK ; type
	db 75 ; catch rate
	db 213 ; base exp
	db ASPEAR_BERRY, ASPEAR_BERRY ; items
	db GENDER_F25 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/arcanine_hisuian/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm CURSE, ROAR, TOXIC, HIDDEN_POWER, SUNNY_DAY, HYPER_BEAM, PROTECT, BULLDOZE, SOLARBEAM, IRON_TAIL, RETURN, DIG, ROCK_SMASH, DOUBLE_TEAM, FLAMETHROWER, FIRE_BLAST, SWIFT, AERIAL_ACE, FLAME_CHARGE, REST, ATTRACT, THIEF, GIGA_IMPACT, STONE_EDGE, STRENGTH, BODY_SLAM, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, SNORE, DRAGONBREATH, HEAT_WAVE, PLAY_ROUGH
	; end
