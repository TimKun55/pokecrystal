	db 0 ; SANDSLASH_ALOLAN, 300

	db  75, 100, 120,  65,  25,  65
	evs   0,   0,   2,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db ICE, STEEL ; type
	db 90 ; catch rate
	db 163 ; base exp
	db NO_ITEM, QUICK_CLAW ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/sandslash_alolan/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_FAST ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm DYNAMICPUNCH, CURSE, TOXIC, HAIL, HIDDEN_POWER, SUNNY_DAY, ICE_BEAM, BLIZZARD, HYPER_BEAM, PROTECT, BULLDOZE, IRON_TAIL, EARTHQUAKE, RETURN, DIG, ROCK_SMASH, DOUBLE_TEAM, SWIFT, AERIAL_ACE, REST, ATTRACT, THIEF, FOCUS_BLAST, X_SCISSOR, ICICLE_SPEAR, POISON_JAB, GIGA_IMPACT, CUT, STRENGTH, BODY_SLAM, DEFENSE_CURL, ENDURE, HEADBUTT, ICE_PUNCH, ROLLOUT, SLEEP_TALK, SWAGGER, SNORE, ROCK_TOMB, FURY_CUTTER, NIGHT_SLASH, SWORDS_DANCE
	; end
