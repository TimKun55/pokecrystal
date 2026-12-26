	db 0 ; DUSKULL, 257

	db  20,  40,  90,  25,  30,  90
	evs   0,   0,   1,   0,   0,   1
	;   hp  atk  def  spd  sat  sdf

	db GHOST, GHOST ; type
	db 190 ; catch rate
	db 59 ; base exp
	db NO_ITEM, SPELL_TAG ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/duskull/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_FAST ; growth rate
	dn EGG_INDETERMINATE, EGG_INDETERMINATE ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, HEADBUTT, SHADOW_BALL, NIGHTMARE, DREAM_EATER, THIEF, ICE_BEAM, BLIZZARD, ICY_WIND, PSYCHIC_M, CALM_MIND, FLASH, DARK_PULSE, HEX
	; end
