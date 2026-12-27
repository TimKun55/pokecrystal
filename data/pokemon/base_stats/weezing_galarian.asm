	db 0 ; WEEZING_GALARIAN, 320

	db  65,  90, 120,  60,  85,  70
	evs   0,   0,   2,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db POISON, FAIRY ; type
	db 60 ; catch rate
	db 173 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/weezing_galarian/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_INDETERMINATE, EGG_INDETERMINATE ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, RAIN_DANCE, THUNDERBOLT, THUNDER, RETURN, SHADOW_BALL, DOUBLE_TEAM, FLAMETHROWER, SLUDGE_BOMB, FIRE_BLAST, REST, ATTRACT, THIEF, DAZZLINGLEAM, MOONBLAST, DARK_PULSE, PLAY_ROUGH, GIGA_IMPACT, FLASH, ENDURE, ROLLOUT, SLEEP_TALK, SWAGGER, ZAP_CANNON, SNORE, HEAT_WAVE, SLUDGE
	; end
