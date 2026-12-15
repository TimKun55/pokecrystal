	object_const_def
	const ROUTE33_HIKER
	const ROUTE33_LASS
	const ROUTE33_FRUIT_TREE

Route33_MapScripts:
	def_scene_scripts

	def_callbacks

Route33LassScript:
	jumptextfaceplayer Route33LassText

TrainerHikerAnthony:
	trainer HIKER, ANTHONY1, EVENT_BEAT_HIKER_ANTHONY, HikerAnthonySeenText, HikerAnthonyBeatenText, 0, .Script

.Script:
	loadvar VAR_CALLERID, PHONE_HIKER_ANTHONY
	opentext
	checkflag ENGINE_ANTHONY_READY_FOR_REMATCH
	iftrue .Rematch
	checkcellnum PHONE_HIKER_ANTHONY
	iftrue .NumberAccepted
	checkevent EVENT_ANTHONY_ASKED_FOR_PHONE_NUMBER
	iftrue .AskAgain
	writetext HikerAnthonyAfterText
	promptbutton
	setevent EVENT_ANTHONY_ASKED_FOR_PHONE_NUMBER
	callstd AskNumber1MScript
	sjump .AskForPhoneNumber

.AskAgain:
	callstd AskNumber2MScript
.AskForPhoneNumber:
	askforphonenumber PHONE_HIKER_ANTHONY
	ifequal PHONE_CONTACTS_FULL, .PhoneFull
	ifequal PHONE_CONTACT_REFUSED, .NumberDeclined
	gettrainername STRING_BUFFER_3, HIKER, ANTHONY1
	callstd RegisteredNumberMScript
	sjump .NumberAccepted

.Rematch:
	callstd RematchMScript
	winlosstext HikerAnthonyBeatenText, 0
	loadtrainer HIKER, ANTHONY5
	checkevent EVENT_RESTORED_POWER_TO_KANTO
	iftrue .StartBattle
	loadtrainer HIKER, ANTHONY4
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue .StartBattle
	loadtrainer HIKER, ANTHONY3
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue .StartBattle
	loadtrainer HIKER, ANTHONY2
	checkflag ENGINE_FLYPOINT_OLIVINE
	iftrue .StartBattle
	loadtrainer HIKER, ANTHONY1

.StartBattle:
	startbattle
	reloadmapafterbattle
	clearflag ENGINE_ANTHONY_READY_FOR_REMATCH
	end

.NumberAccepted:
	jumpstd NumberAcceptedMScript

.NumberDeclined:
	jumpstd NumberDeclinedMScript

.PhoneFull:
	jumpstd PhoneFullMScript

Route33Sign:
	jumptext Route33SignText

Route33PechaTree:
	fruittree FRUITTREE_ROUTE_33_PECHA

HikerAnthonySeenText:
	text "I came through the"
	line "tunnel, but I"
	cont "still have plenty"
	cont "of energy left."
	done

HikerAnthonyBeatenText:
	ntag " Anthony "
	text "Whoa! You've got"
	line "more zip than me!"
	done

HikerAnthonyAfterText:
	ntag " Anthony "
	text "We Hikers are at"
	line "our best in the"
	cont "mountains."
	done

Route33LassText:
	text "Pant, pant…"

	para "I finally got"
	line "through that cave."

	para "It was much bigger"
	line "than I'd expected."

	para "I got too tired to"
	line "explore the whole"
	cont "thing, so I came"
	cont "outside."
	done

Route33SignText:
	text "Route 33"
	done

Route33_MapEvents:

	def_warp_events
	warp_event 12,  9, UNION_CAVE_1F, 3

	def_coord_events

	def_bg_events
	bg_event 11, 11, BGEVENT_READ, Route33Sign

	def_object_events
	object_event  6, 13, SPRITE_HIKER, SPRITEMOVEDATA_SPINRANDOM_FAST, 0, 0, -1, -1, 0, OBJECTTYPE_TRAINER, 2, TrainerHikerAnthony, -1
	object_event 13, 16, SPRITE_LASS, SPRITEMOVEDATA_WANDER, 1, 1, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, Route33LassScript, -1
	fruittree_event 14, 16, FRUITTREE_ROUTE_33_PECHA, PAL_NPC_PINK, Route33PechaTree
