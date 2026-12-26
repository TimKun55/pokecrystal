	db 0 ; RIOLU, 273

	db  40,  70,  40,  60,  35,  40
	evs   0,   1,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db FIGHTING, FIGHTING ; type
	db 75 ; catch rate
	db 57 ; base exp
	db NO_ITEM, NO_ITEM ; items
	db GENDER_F12_5 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/riolu/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_NONE, EGG_NONE ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, HEADBUTT, DYNAMICPUNCH, ICE_PUNCH, FIRE_PUNCH, THUNDERPUNCH, ROCK_SMASH, MUD_SLAP, ROAR, IRON_TAIL, EARTHQUAKE, DIG, BULLDOZE, SWIFT, ROCK_TOMB, STRENGTH, SHADOW_BALL, BODY_SLAM, POISON_JAB, GROWTH_PUNCH, DRAIN_PUNCH, FOCUS_BLAST, ZEN_HEADBUTT, NASTY_PLOT
	; end
