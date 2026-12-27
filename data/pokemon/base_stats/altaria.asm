	db 0 ; ALTARIA, 352

	db  75,  70,  90,  80,  70, 105
	evs   0,   0,   0,   0,   0,   2
	;   hp  atk  def  spd  sat  sdf

	db DRAGON, FLYING ; type
	db 45 ; catch rate
	db 172 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/altaria/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_FLYING, EGG_DRAGON ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, FLY, STEEL_WING, AERIAL_ACE, SWIFT, THIEF, DREAM_EATER, ICE_BEAM, DISARM_VOICE, SOLARBEAM, DRAGONBREATH, ACROBATICS, MUD_SLAP, BODY_SLAM, DAZZLINGLEAM, MOONBLAST, HURRICANE, HEAT_WAVE, EARTHQUAKE, BULLDOZE, FLAMETHROWER, FIRE_BLAST, ROAR, IRON_TAIL, HYPER_BEAM, GIGA_IMPACT, ROCK_SMASH, STRENGTH, AQUA_TAIL
	; end
