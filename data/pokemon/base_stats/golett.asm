	db 0 ; GOLETT, 293

	db  59,  74,  50,  35,  35,  50
	evs   0,   1,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db GROUND, GHOST ; type
	db 190 ; catch rate
	db 61 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_UNKNOWN ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/golett/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_MINERAL, EGG_MINERAL ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, HEADBUTT, DYNAMICPUNCH, ICE_PUNCH, FIRE_PUNCH, THUNDERPUNCH, ROLLOUT, ROCK_SMASH, MUD_SLAP, DEFENSE_CURL, EARTHQUAKE, BULLDOZE, ROCK_TOMB, STRENGTH, SHADOW_BALL, PSYCHIC_M, FLASH, ICY_WIND, THIEF, IRON_DEFENSE, GROWTH_PUNCH, DRAIN_PUNCH, FOCUS_BLAST, ICE_BEAM, HEX
	; end
