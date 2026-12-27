	db 0 ; GROWLITHE_HISUIAN, 331

	db  60,  75,  45,  55,  65,  50
	evs   0,   1,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db FIRE, ROCK ; type
	db 190 ; catch rate
	db 91 ; base exp
	db ASPEAR_BERRY, ASPEAR_BERRY ; items
	db GENDER_F25 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/growlithe_hisuian/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm CURSE, ROAR, TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, IRON_TAIL, RETURN, DIG, ROCK_SMASH, DOUBLE_TEAM, FLAMETHROWER, FIRE_BLAST, SWIFT, AERIAL_ACE, FLAME_CHARGE, REST, ATTRACT, THIEF, FIRE_PUNCH, STONE_EDGE, ROCK_BLAST, STRENGTH, BODY_SLAM, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, SNORE, DRAGONBREATH, HEAT_WAVE, PLAY_ROUGH
	; end
