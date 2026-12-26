	db 0 ; SNEASLER, 341

	db  80, 130,  60, 120,  40,  80
	evs   0,   1,   0,   1,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db POISON, FIGHTING ; type
	db 45 ; catch rate
	db 199 ; base exp
	db NO_ITEM, QUICK_CLAW ; items
	db GENDER_F50 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/sneasler/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm DYNAMICPUNCH, CURSE, CALM_MIND, TOXIC, HIDDEN_POWER, SUNNY_DAY, PROTECT, RAIN_DANCE, IRON_TAIL, RETURN, DIG, SHADOW_BALL, ROCK_SMASH, DOUBLE_TEAM, SLUDGE_BOMB, SWIFT, AERIAL_ACE, REST, ATTRACT, THIEF, FALSE_SWIPE, X_SCISSOR, DRAIN_PUNCH, POISON_JAB, CUT, SURF, STRENGTH, WHIRLPOOL, DEFENSE_CURL, DREAM_EATER, ENDURE, FIRE_PUNCH, HEADBUTT, ICE_PUNCH, SLEEP_TALK, SWAGGER, SNORE, MUD_SLAP, FURY_CUTTER, NIGHTMARE, GROWTH_PUNCH
	; end
