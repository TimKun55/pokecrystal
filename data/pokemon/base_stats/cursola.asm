	db 0 ; CURSOLA, 328

	db  60,  95,  50,  30, 145, 130
	evs   0,   0,   0,   0,   2,   0
	;   hp  atk  def  spd  sat  sdf

	db GHOST, GHOST ; type
	db 30 ; catch rate
	db 196 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F75 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/cursola/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_WATER_1, EGG_WATER_3 ; egg groups

	; tm/hm learnset
	tmhm CURSE, CALM_MIND, TOXIC, HAIL, HIDDEN_POWER, HEX, SUNNY_DAY, ICE_BEAM, BLIZZARD, HYPER_BEAM, PROTECT, RAIN_DANCE, GIGA_DRAIN, BULLDOZE, EARTHQUAKE, RETURN, DIG, PSYCHIC_M, SHADOW_BALL, DOUBLE_TEAM, SANDSTORM, REST, ATTRACT, SCALD, WATER_PULSE, GIGA_IMPACT, STONE_EDGE, SURF, WHIRLPOOL, WATERFALL, BODY_SLAM, DEFENSE_CURL, ENDURE, HEADBUTT, ICY_WIND, ROLLOUT, SLEEP_TALK, SWAGGER, SNORE, MUD_SLAP, ICICLE_SPEAR, IRON_DEFENSE
	; end
