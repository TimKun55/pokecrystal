	db 0 ; WYRDEER, 338

	db 103, 105,  72,  65, 105,  75
	evs   0,   1,   0,   0,   1,   0
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, PSYCHIC_TYPE ; type
	db 25 ; catch rate
	db 200 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/wyrdeer/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, CURSE, ROAR, TOXIC, CALM_MIND, HIDDEN_POWER, SNORE, PROTECT, ENDURE, EARTHQUAKE, RETURN, PSYCHIC_M, MUD_SLAP, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, SWIFT, DREAM_EATER, REST, ATTRACT, THIEF, NIGHTMARE, BODY_SLAM, BULLDOZE, CHARGE_BEAM, FLASH, ENERGY_BALL, SIGNAL_BEAM, GIGA_IMPACT, SUNNY_DAY, RAIN_DANCE, THUNDERBOLT, NASTY_PLOT, ZEN_HEADBUTT, HAIL, SOLARBEAM, IRON_TAIL, THUNDER, SHADOW_BALL, ROLLOUT
	; end
