	object_const_def
	const ROUTE48_POKE_BALL
	const ROUTE48_LADY_MAE

Route48_MapScripts:
	def_scene_scripts

	def_callbacks

TrainerLadyMae:
	trainer LADY, MAE, EVENT_BEAT_LADY_MAE, LadyMaeSeenText, LadyMaeBeatenText, 0, .Script

.Script:
	endifjustbattled
	opentext
	writetext LadyMaeAfterBattleText
	waitbutton
	closetext
	checkevent EVENT_BEAT_LADY_KAT
	iffalse .end
	checkevent EVENT_BEAT_LADY_ADA
	iffalse .end
	setevent EVENT_BEAT_KAT_ADA_MAE
.end
	end

Route48Sign:
	jumptext Route48SignText

Route48Nugget:
	itemball NUGGET

LadyMaeSeenText:
	text "Hello there."
	line "I'm taking a quick"
	cont "break here."

	para "It's a long walk"
	line "to the Safari"
	cont "Zone!"

	para "Wait, you're a"
	line "trainer?"
	cont "Let's battle!"
	done

LadyMaeBeatenText:
	ntag " Mae "
	text "Wow!"
	done

LadyMaeAfterBattleText:
	ntag " Mae "
	text "You're powerful!"
	line "You should talk to"
	cont "my Dad in"
	cont "Ecruteak."
	done

Route48SignText:
	text "Route 48"
	line "Safari Zone ahead"
	done

Route48_MapEvents:
	def_warp_events

	def_coord_events

	def_bg_events
	bg_event 27,  9, BGEVENT_READ, Route48Sign

	def_object_events
	object_event  6, 11, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route48Nugget, EVENT_ROUTE_48_NUGGET
	object_event 25, 14, SPRITE_LADY, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 2, TrainerLadyMae, -1
