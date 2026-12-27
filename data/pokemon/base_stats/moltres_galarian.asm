	db 0 ; MOLTRES_GALARIAN, 324

	db  90,  85,  90,  90, 100, 125
	evs   0,   0,   0,   0,   0,   3
	;   hp  atk  def  spd  sat  sdf

	db DARK, FLYING ; type
	db 3 ; catch rate
	db 217 ; base exp
	db NO_ITEM, LUM_BERRY ; items
	db GENDER_UNKNOWN ; gender ratio
	db 80 ; step cycles to hatch
	INCBIN "gfx/pokemon/moltres_galarian/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm CURSE, ROAR, TOXIC, HIDDEN_POWER, HEX, HYPER_BEAM, PROTECT, RETURN, SHADOW_BALL, DOUBLE_TEAM, SWIFT, AERIAL_ACE, REST, THIEF, STEEL_WING, FEINT_ATTACK, DARK_PULSE, NIGHT_SLASH, GIGA_IMPACT, FLY, NASTY_PLOT, ENDURE, SLEEP_TALK, SWAGGER, SNORE, MUD_SLAP, HURRICANE, AIR_SLASH
	; end
