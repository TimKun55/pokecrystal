	db 0 ; PONYTA_GALARIAN, 315

	db  50,  85,  55,  90,  65,  65
	evs   0,   0,   0,   1,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db PSYCHIC_TYPE, PSYCHIC_TYPE ; type
	db 190 ; catch rate
	db 152 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/ponyta_galarian/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm CURSE, CALM_MIND, TOXIC, HIDDEN_POWER, PROTECT, IRON_TAIL, RETURN, PSYCHIC_M, DOUBLE_TEAM, SWIFT, REST, ATTRACT, STRENGTH, DISARM_VOICE, DAZZLINGLEAM, MOONBLAST, BODY_SLAM, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, ZEN_HEADBUTT, SNORE, PLAY_ROUGH
	; end
