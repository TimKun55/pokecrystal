	db 0 ; HAPPINY, 268

	db 100,   5,   5,  30,  15,  65
	evs  1,   0,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, NORMAL ; type
	db 130 ; catch rate
	db 110 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F100 ; gender ratio
	db 4 ; step cycles to hatch
	INCBIN "gfx/pokemon/happiny/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, CURSE, ROLLOUT, TOXIC, CALM_MIND, HIDDEN_POWER, SNORE, ICY_WIND, PROTECT, ENDURE, SOLARBEAM, RETURN, SHADOW_BALL, MUD_SLAP, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, FIRE_BLAST, DEFENSE_CURL, DREAM_EATER, REST, ATTRACT, FLASH, FLAMETHROWER, DISARM_VOICE, DAZZLINGLEAM, WATER_PULSE, ZEN_HEADBUTT, SUNNY_DAY, RAIN_DANCE
	; end
