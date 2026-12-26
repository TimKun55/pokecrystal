	db 0 ; MEOWTH_GALARIAN, 314

	db  50,  65,  55,  40,  40,  40
	evs   0,   1,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db STEEL, STEEL ; type
	db 255 ; catch rate
	db 69 ; base exp
	db NO_ITEM, NUGGET ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/meowth_galarian/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, RAIN_DANCE, IRON_TAIL, THUNDERBOLT, THUNDER, RETURN, DIG, SHADOW_BALL, DOUBLE_TEAM, REST, ATTRACT, THIEF, DARK_PULSE, FLASH, CUT, BODY_SLAM, ENDURE, HEADBUTT, SLEEP_TALK, SWAGGER, ZAP_CANNON, SNORE, MUD_SLAP, NIGHTMARE, FEINT_ATTACK, GUNK_SHOT, NIGHT_SLASH, PLAY_ROUGH
	; end
