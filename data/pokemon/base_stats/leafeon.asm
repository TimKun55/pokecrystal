	db 0 ; LEAFEON, 285

	db  65, 110, 130,  95,  60,  65
	evs  0,   0,   2,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db GRASS, GRASS ; type
	db 45 ; catch rate
	db 184 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F12_5 ; gender ratio
	db 3 ; step cycles to hatch
	INCBIN "gfx/pokemon/leafeon/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm HEADBUTT, CURSE, TOXIC, CALM_MIND, HIDDEN_POWER, SNORE, PROTECT, ENDURE, IRON_TAIL, RETURN, SHADOW_BALL, MUD_SLAP, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, SWIFT, REST, ATTRACT, MEGA_DRAIN, BODY_SLAM, SUNNY_DAY, RAIN_DANCE, ROAR, HYPER_BEAM, GIGA_IMPACT, GIGA_DRAIN, SOLARBEAM, ENERGY_BALL, FLASH, X_SCISSOR, AERIAL_ACE, SWORDS_DANCE
	; end
