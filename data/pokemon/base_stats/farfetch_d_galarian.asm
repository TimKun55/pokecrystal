	db 0 ; FARFETCH_D_GALARIAN, 319

	db  52,  95,  55,  55,  58,  62
	evs   0,   1,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db FIGHTING, FIGHTING ; type
	db 45 ; catch rate
	db 94 ; base exp
	db LEEK, LEEK ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/farfetch_d_galarian/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_FLYING, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, RETURN, ROCK_SMASH, DOUBLE_TEAM, REST, ATTRACT, THIEF, STEEL_WING, POISON_JAB, CUT, FLY, BODY_SLAM, FEINT_ATTACK, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, SNORE, MUD_SLAP, HEAT_WAVE, NIGHT_SLASH, SWORDS_DANCE
	; end
