	object_const_def
	const ROUTE47_HIKER
	const ROUTE47_YOUNGSTER1
	const ROUTE47_COOLTRAINERM
	const ROUTE47_COOLTRAINERF
	const ROUTE47_YOUNGSTER2
	const ROUTE47_LASS
	const ROUTE47_POKE_BALL1
	const ROUTE47_POKE_BALL2
	const ROUTE47_POKE_BALL3
	const ROUTE47_POKE_BALL4

Route47_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerHikerDevin:
	trainer HIKER, DEVIN, EVENT_BEAT_HIKER_DEVIN, HikerDevinSeenText, HikerDevinBeatenText, 0, .Script

.Script:
	endifjustbattled
	jumptext HikerDevinAfterBattleText

TrainerCamperGrant:
	trainer CAMPER, CAMPER_GRANT, EVENT_BEAT_CAMPER_GRANT, CamperGrantSeenText, CamperGrantBeatenText, 0, .Script

.Script:
	endifjustbattled
	jumptext CamperGrantAfterBattleText

TrainerCooltrainermThom:
	trainer COOLTRAINERM, THOM, EVENT_BEAT_COOLTRAINERM_THOM, CooltrainermThomSeenText, CooltrainermThomBeatenText, 0, .Script

.Script:
	endifjustbattled
	jumptext CooltrainermThomAfterBattleText

TrainerCooltrainerfKae:
	trainer COOLTRAINERF, KAE, EVENT_BEAT_COOLTRAINERF_KAE, CooltrainerfKaeSeenText, CooltrainerfKaeBeatenText, 0, .Script

.Script:
	endifjustbattled
	jumptext CooltrainerfKaeAfterBattleText

TrainerYoungsterDuff:
	trainer YOUNGSTER, DUFF, EVENT_BEAT_YOUNGSTER_DUFF, YoungsterDuffSeenText, YoungsterDuffBeatenText, 0, .Script

.Script:
	endifjustbattled
	jumptext YoungsterDuffAfterBattleText

TrainerLassEda:
	trainer LASS, EDA, EVENT_BEAT_LASS_EDA, LassEdaSeenText, LassEdaBeatenText, 0, .Script

.Script:
	endifjustbattled
	jumptext LassEdaAfterBattleText

Route47Revive:
	itemball REVIVE

Route47SilverPowder:
	itemball SILVERPOWDER

Route47MaxRepel:
	itemball MAX_REPEL

Route47MysticWater:
	itemball MYSTIC_WATER

Route47HiddenPearl:
	hiddenitem PEARL, EVENT_ROUTE_47_HIDDEN_PEARL

Route47HiddenStardust:
	hiddenitem STARDUST, EVENT_ROUTE_47_HIDDEN_STARDUST

HikerDevinSeenText:
	text "You came through"
	line "the cave too?"

	para "Then you'll like"
	line "what I dug up!"
	done

HikerDevinBeatenText:
	ntag " Devin "
	text "Back underground"
	line "we go…"
	done

HikerDevinAfterBattleText:
	ntag " Devin "
	text "Dunsparce hide in"
	line "holes. I found"
	cont "mine by falling"
	cont "into one."
	done

CamperGrantSeenText:
	text "I pitched my tent"
	line "by the cliff."

	para "The view is great,"
	line "but nobody stops"
	cont "to battle!"
	done

CamperGrantBeatenText:
	ntag " Grant "
	text "Whoa! I nearly"
	line "fell off!"
	done

CamperGrantAfterBattleText:
	ntag " Grant "
	text "The wind up here"
	line "carried Jumpluff"
	cont "off once."

	para "It took all day to"
	line "float back."
	done

CooltrainermThomSeenText:
	text "Kae and I train in"
	line "this spot."

	para "I'm the fire!"
	done

CooltrainermThomBeatenText:
	ntag " Thom "
	text "Burned out!"
	done

CooltrainermThomAfterBattleText:
	ntag " Thom "
	text "Kae says I rush"
	line "into things."

	para "She's never wrong."
	line "Don't tell her I"
	cont "said that."
	done

CooltrainerfKaeSeenText:
	text "Thom and I train"
	line "in this spot."

	para "I'm the spark!"
	done

CooltrainerfKaeBeatenText:
	ntag " Kae "
	text "Short-circuited…"
	done

CooltrainerfKaeAfterBattleText:
	ntag " Kae "
	text "Thom gets fired up"
	line "too quickly."

	para "I'm here to keep"
	line "him grounded."
	done

YoungsterDuffSeenText:
	text "My Onix is as long"
	line "as this cliff is"
	cont "tall!"
	done

YoungsterDuffBeatenText:
	ntag " Duff "
	text "It crumbled!"
	done

YoungsterDuffAfterBattleText:
	ntag " Duff "
	text "OK, maybe the"
	line "cliff is a little"
	cont "taller."
	done

LassEdaSeenText:
	text "Duff thinks rocks"
	line "are tough."

	para "My Cloyster's"
	line "shell is tougher!"
	done

LassEdaBeatenText:
	ntag " Eda "
	text "Cracked open…"
	done

LassEdaAfterBattleText:
	ntag " Eda "
	text "Waves have hit"
	line "this cliff for"
	cont "ages."

	para "It's still here."
	line "I want to be that"
	cont "strong, too."
	done

Route47_MapEvents:
	def_warp_events
	warp_event 67, 21, CLIFF_EDGE_GATE, 2
	warp_event 52, 17, CLIFF_CAVE, 1
	warp_event 53, 21, CLIFF_CAVE, 2
	warp_event 53, 29, CLIFF_CAVE, 3

	def_coord_events

	def_bg_events
	bg_event 35, 32, BGEVENT_ITEM, Route47HiddenPearl
	bg_event  5, 32, BGEVENT_ITEM, Route47HiddenStardust

	def_object_events
	object_event 59, 26, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 4, TrainerHikerDevin, -1
	object_event 40, 22, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 3, TrainerCamperGrant, -1
	object_event 53, 18, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerCooltrainermThom, -1
	object_event 53, 19, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerCooltrainerfKae, -1
	object_event 27,  7, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerYoungsterDuff, -1
	object_event 28,  7, SPRITE_LASS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 1, TrainerLassEda, -1
	object_event 39, 28, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route47Revive, EVENT_ROUTE_47_REVIVE
	object_event 31, 20, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route47SilverPowder, EVENT_ROUTE_47_SILVERPOWDER
	object_event  7,  6, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route47MaxRepel, EVENT_ROUTE_47_MAX_REPEL
	object_event 11, 24, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route47MysticWater, EVENT_ROUTE_47_MYSTIC_WATER
