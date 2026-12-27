	db 0 ; HAXORUS, 358

	db  76, 147,  90,  97,  60,  70
	evs   0,   3,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db DRAGON, DRAGON ; type
	db 45 ; catch rate
	db 243 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F50 ; gender ratio
	db 4 ; step cycles to hatch
	INCBIN "gfx/pokemon/haxorus/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_MONSTER, EGG_DRAGON ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, HEADBUTT, ROCK_SMASH, MUD_SLAP, ROAR, DRAGONBREATH, DIG, ROCK_TOMB, FURY_CUTTER, CUT, STRENGTH, IRON_TAIL, POISON_JAB, AERIAL_ACE, FALSE_SWIPE, X_SCISSOR, EARTHQUAKE, BULLDOZE, STONE_EDGE, SURF, FOCUS_BLAST, HYPER_BEAM, GIGA_IMPACT, AQUA_TAIL, SWORDS_DANCE
	; end
