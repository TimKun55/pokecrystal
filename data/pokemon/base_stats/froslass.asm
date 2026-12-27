	db 0 ; FROSLASS, 355

	db  70,  80,  70, 110,  80,  70
	evs   0,   0,   0,   2,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db ICE, GHOST ; type
	db 75 ; catch rate
	db 168 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/froslass/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FAIRY, EGG_MINERAL ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, HEADBUTT, SHADOW_BALL, ICE_BEAM, DRAIN_KISS, BLIZZARD, ICY_WIND, HAIL, ICE_PUNCH, WATER_PULSE, BODY_SLAM, FLASH, ROLLOUT, THUNDERBOLT, THUNDER, PSYCHIC_M, DREAM_EATER, NIGHTMARE, THUNDERPUNCH, THIEF, HYPER_BEAM, GIGA_IMPACT, DRAIN_PUNCH, CALM_MIND
	; end
