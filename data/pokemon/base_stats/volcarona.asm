	db 0 ; VOLCARONA, 360

	db  85,  60,  65, 100, 135, 105
	evs   0,   0,   0,   0,   3,   0
	;   hp  atk  def  spd  sat  sdf

	db BUG, FIRE ; type
	db 15 ; catch rate
	db 248 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 4 ; step cycles to hatch
	INCBIN "gfx/pokemon/volcarona/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_BUG, EGG_BUG ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, FLAMETHROWER, SILVER_WIND, HURRICANE, FIRE_BLAST, FLAME_CHARGE, PSYCHIC_M, CALM_MIND, GIGA_DRAIN, SOLARBEAM, FURY_CUTTER, ACROBATICS, HEAT_WAVE, SIGNAL_BEAM, FLY, AERIAL_ACE, HYPER_BEAM, GIGA_IMPACT
	; end
