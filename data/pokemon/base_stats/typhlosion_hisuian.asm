	db 0 ; TYPHLOSION_HISUIAN, 335

	db  73,  84,  78,  95, 119,  85
	evs   0,   0,   0,   0,   3,   0
	;   hp  atk  def  spd  sat  sdf

	db FIRE, GHOST ; type
	db 45 ; catch rate
	db 209 ; base exp
	db NO_ITEM, SITRUS_BERRY ; items
	db GENDER_F12_5 ; gender ratio
	db 2 ; step cycles to hatch
	INCBIN "gfx/pokemon/typhlosion_hisuian/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_MEDIUM_SLOW ; growth rate
	dn EGG_GROUND, EGG_GROUND ; egg groups

	; tm/hm learnset
	tmhm DYNAMICPUNCH, CURSE, ROAR, TOXIC, HIDDEN_POWER, SUNNY_DAY, HYPER_BEAM, PROTECT, SOLARBEAM, IRON_TAIL, RETURN, SHADOW_BALL, ROCK_SMASH, DOUBLE_TEAM, FLAMETHROWER, FIRE_BLAST, SWIFT, AERIAL_ACE, FLAME_CHARGE, REST, ATTRACT, FOCUS_BLAST, DARK_PULSE, GIGA_IMPACT, CUT, STRENGTH, BODY_SLAM, DEFENSE_CURL, ENDURE, FIRE_PUNCH, HEADBUTT, ROLLOUT, SLEEP_TALK, SWAGGER, THUNDERPUNCH, HEX, SNORE, ROCK_TOMB, MUD_SLAP, HEAT_WAVE, FURY_CUTTER, GROWTH_PUNCH, PLAY_ROUGH
	; end
