	db 0 ; SABLEYE, 253

	db  50,  75,  75,  50,  65,  65
	evs   0,   1,   1,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db DARK, GHOST ; type
	db 45 ; catch rate
	db 133 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/sableye/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_HUMANSHAPE, EGG_HUMANSHAPE ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, HEADBUTT, DYNAMICPUNCH, ICE_PUNCH, FIRE_PUNCH, THUNDERPUNCH, ROCK_SMASH, MUD_SLAP, SHADOW_BALL, NIGHTMARE, DREAM_EATER, THIEF, DIG, FURY_CUTTER, CUT, AERIAL_ACE, FEINT_ATTACK, DARK_PULSE, CALM_MIND, FLASH, ROCK_TOMB, PSYCHIC_M, WATER_PULSE, POISON_JAB, BODY_SLAM, NASTY_PLOT, GROWTH_PUNCH, ZEN_HEADBUTT, HEX, NIGHT_SLASH
	; end
