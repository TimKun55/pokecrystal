	db 0 ; SALAMENCE, 262

	db  95, 135,  80, 100, 110,  80
	evs   0,   3,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db DRAGON, FLYING ; type
	db 45 ; catch rate
	db 218 ; base exp
	db NO_ITEM, DRAGON_FANG ; items
	db GENDER_F50 ; gender ratio
	db 4 ; step cycles to hatch
	INCBIN "gfx/pokemon/salamence/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_DRAGON, EGG_DRAGON ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, HEADBUTT, ROCK_SMASH, MUD_SLAP, ROAR, DRAGONBREATH, ROCK_TOMB, FLAMETHROWER, FIRE_BLAST, FURY_CUTTER, CUT, STRENGTH, BODY_SLAM, AERIAL_ACE, ZEN_HEADBUTT, FLY, STEEL_WING, SWIFT, IRON_TAIL, EARTHQUAKE, BULLDOZE, STONE_EDGE, HYPER_BEAM, GIGA_IMPACT, AQUA_TAIL, ACROBATICS
	; end
