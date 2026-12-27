	db 0 ; SWABLU, 351

	db  45,  40,  60,  50,  40,  75
	evs   0,   0,   0,   0,   0,   1
	;   hp  atk  def  spd  sat  sdf

	db NORMAL, FLYING ; type
	db 255 ; catch rate
	db 62 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/swablu/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FLYING, EGG_DRAGON ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, FLY, STEEL_WING, AERIAL_ACE, SWIFT, THIEF, DREAM_EATER, ICE_BEAM, DISARM_VOICE, SOLARBEAM, DRAGONBREATH, ACROBATICS, MUD_SLAP, BODY_SLAM, DAZZLINGLEAM, MOONBLAST, HEAT_WAVE
	; end
