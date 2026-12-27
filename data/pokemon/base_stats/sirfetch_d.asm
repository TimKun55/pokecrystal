	db 0 ; SIRFETCH_D, 329

	db  62, 135,  95,  65,  68,  82
	evs   0,   2,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db FIGHTING, FIGHTING ; type
	db 45 ; catch rate
	db 178 ; base exp
	db LEEK, LEEK ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/sirfetch_d/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, RETURN, ROCK_SMASH, DOUBLE_TEAM, REST, ATTRACT, THIEF, STEEL_WING, POISON_JAB, GIGA_IMPACT, CUT, FLY, BODY_SLAM, FEINT_ATTACK, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, SNORE, MUD_SLAP, HEAT_WAVE, NIGHT_SLASH, SWORDS_DANCE
	; end
