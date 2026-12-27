	db 0 ; TAUROS_PALDEAN_WATER, 345

	db  75, 110, 105, 100,  30,  70
	evs   0,   1,   0,   1,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db FIGHTING, WATER ; type
	db 45 ; catch rate
	db 211 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F0 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/tauros_paldean_water/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, ICE_BEAM, BLIZZARD, HYPER_BEAM, PROTECT, RAIN_DANCE, BULLDOZE, IRON_TAIL, EARTHQUAKE, RETURN, ROCK_SMASH, DOUBLE_TEAM, REST, ATTRACT, WATER_PULSE, GIGA_IMPACT, AQUA_TAIL, SURF, STRENGTH, WHIRLPOOL, BODY_SLAM, ENDURE, HEADBUTT, ICY_WIND, SLEEP_TALK, SWAGGER, ZEN_HEADBUTT, SNORE, ROCK_TOMB
	; end
