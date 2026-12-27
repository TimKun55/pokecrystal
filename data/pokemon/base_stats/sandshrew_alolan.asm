	db 0 ; SANDSHREW_ALOLAN, 299

	db  50,  75,  90,  40,  10,  35
	evs   0,   0,   1,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db ICE, STEEL ; type
	db 255 ; catch rate
	db 93 ; base exp
	db NO_ITEM, QUICK_CLAW ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/sandshrew_alolan/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm DYNAMICPUNCH, CURSE, TOXIC, HAIL, HIDDEN_POWER, SUNNY_DAY, ICE_BEAM, BLIZZARD, ICY_WIND, PROTECT, BULLDOZE, IRON_TAIL, EARTHQUAKE, RETURN, DIG, ROCK_SMASH, DOUBLE_TEAM, SWIFT, AERIAL_ACE, REST, ATTRACT, THIEF, X_SCISSOR, POISON_JAB, CUT, STRENGTH, BODY_SLAM, DEFENSE_CURL, ENDURE, HEADBUTT, ICE_PUNCH, ROLLOUT, SLEEP_TALK, SWAGGER, SNORE, ROCK_TOMB, FURY_CUTTER, SWORDS_DANCE
	; end
