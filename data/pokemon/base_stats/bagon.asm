	db 0 ; BAGON, 260

	db  45,  75,  60,  50,  40,  30
	evs   0,   1,   0,   0,   0,   0
	;   hp  atk  def  spd  sat  sdf

	db DRAGON, DRAGON ; type
	db 45 ; catch rate
	db 60 ; base exp
	db NO_ITEM, DRAGON_FANG ; items
	db GENDER_F50 ; gender ratio
	db 4 ; step cycles to hatch
	INCBIN "gfx/pokemon/bagon/front.dimensions"
	dw NULL, NULL ; unused (beta front/back pics)
	db GROWTH_SLOW ; growth rate
	dn EGG_DRAGON, EGG_DRAGON ; egg groups

	; tm/hm learnset
	tmhm CURSE, TOXIC, HIDDEN_POWER, SNORE, PROTECT, ENDURE, RETURN, DOUBLE_TEAM, SWAGGER, SLEEP_TALK, REST, SUNNY_DAY, RAIN_DANCE, ATTRACT, HEADBUTT, ROCK_SMASH, MUD_SLAP, ROAR, DRAGONBREATH, ROCK_TOMB, FLAMETHROWER, FIRE_BLAST, FURY_CUTTER, CUT, STRENGTH, BODY_SLAM, AERIAL_ACE, ZEN_HEADBUTT
	; end
