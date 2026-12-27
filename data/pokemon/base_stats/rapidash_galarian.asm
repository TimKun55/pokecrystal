	db 0 ; RAPIDASH_GALARIAN, 316

	db  65, 100,  70, 105,  80,  80
	evs   0,   0,   0,   2,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db PSYCHIC_TYPE, FAIRY ; type
	db 60 ; catch rate
	db 192 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/rapidash_galarian/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm CURSE, CALM_MIND, TOXIC, HIDDEN_POWER, HYPER_BEAM, PROTECT, IRON_TAIL, RETURN, PSYCHIC_M, DOUBLE_TEAM, SWIFT, REST, ATTRACT, GIGA_IMPACT, STRENGTH, DISARM_VOICE, DAZZLINGLEAM, MOONBLAST, BODY_SLAM, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, ZEN_HEADBUTT, SNORE, PLAY_ROUGH
	; end
