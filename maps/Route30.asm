	object_const_def
	const ROUTE30_YOUNGSTER1
	const ROUTE30_YOUNGSTER2
	const ROUTE30_YOUNGSTER3
	const ROUTE30_BUG_CATCHER
	const ROUTE30_YOUNGSTER4
	const ROUTE30_RATTATA1
	const ROUTE30_RATTATA2
	const ROUTE30_FRUIT_TREE1
	const ROUTE30_FRUIT_TREE2
	const ROUTE30_COOLTRAINER_F
	const ROUTE30_POKE_BALL
	const ROUTE30_ENTEI

Route30_MapScripts:
	def_scene_scripts
	scene_script Route30Noop1Scene, SCENE_ROUTE30_NOOP
	scene_script Route30Noop2Scene, SCENE_ROUTE30_ENTEI

	def_callbacks

Route30Noop1Scene:
Route30Noop2Scene:
	end

Route30EnteiLeftScript:
	turnobject PLAYER, RIGHT
	showemote EMOTE_SHOCK, PLAYER, 15
	pause 15
	showemote EMOTE_SHOCK, ROUTE30_ENTEI, 15
	pause 15
	turnobject ROUTE30_ENTEI, LEFT
	pause 15
	showemote EMOTE_SHOCK, PLAYER, 15
	pause 15
	cry ENTEI
	waitsfx
	applymovement PLAYER, Route30PlayerMovement
	playsound SFX_WARP_FROM
	applymovement ROUTE30_ENTEI, Route30EnteiMovement
	disappear ROUTE30_ENTEI
	pause 10
	sjump Route30EnteiRightScript.FinishEntei

Route30EnteiRightScript:
	turnobject PLAYER, LEFT
	showemote EMOTE_SHOCK, PLAYER, 15
	pause 15
	showemote EMOTE_SHOCK, ROUTE30_ENTEI, 15
	pause 15
	turnobject ROUTE30_ENTEI, RIGHT
	pause 15
	showemote EMOTE_SHOCK, PLAYER, 15
	pause 15
	cry ENTEI
	waitsfx
	playsound SFX_WARP_FROM
	applymovement ROUTE30_ENTEI, Route30EnteiShortMovement
	disappear ROUTE30_ENTEI
	pause 10
; fallthrough
.FinishEntei
	setscene SCENE_ROUTE30_NOOP
	clearevent EVENT_SAW_ENTEI_ON_ROUTE_37
	checkevent EVENT_FOUGHT_SUICUNE
	iffalse .EnteiLoop
	setmapscene ROUTE_37, SCENE_ROUTE37_ENTEI2
	end

.EnteiLoop:
	setmapscene ROUTE_37, SCENE_ROUTE37_ENTEI1
	end

YoungsterJoey_ImportantBattleScript:
	waitsfx
	special SaveMusic
	playmusic MUSIC_JOHTO_TRAINER_BATTLE
	opentext
	writetext Text_UseTackle
	pause 30
	closetext
	playsound SFX_TACKLE
	applymovement ROUTE30_RATTATA2, Route30_JoeysRattataAttacksMovement
	opentext
	faceplayer
	writetext Text_ThisIsABigBattle
	waitbutton
	turnobject ROUTE30_YOUNGSTER1, UP
	closetext
	playsound SFX_TACKLE
	applymovement ROUTE30_RATTATA1, Route30_MikeysRattataAttacksMovement
	special RestoreMusic
	end

TrainerYoungsterJoey:
	trainer YOUNGSTER, JOEY1, EVENT_BEAT_YOUNGSTER_JOEY, YoungsterJoey1SeenText, YoungsterJoey1BeatenText, 0, .Script

.Script:
	loadvar VAR_CALLERID, PHONE_YOUNGSTER_JOEY
	opentext
	checkflag ENGINE_JOEY_READY_FOR_REMATCH
	iftrue .Rematch
	checkcellnum PHONE_YOUNGSTER_JOEY
	iftrue .NumberAccepted
	checkevent EVENT_JOEY_ASKED_FOR_PHONE_NUMBER
	iftrue .AskAgain
	writetext YoungsterJoey1AfterText
	promptbutton
	setevent EVENT_JOEY_ASKED_FOR_PHONE_NUMBER
	callstd AskNumber1MScript
	sjump .RequestNumber

.AskAgain:
	callstd AskNumber2MScript
.RequestNumber:
	askforphonenumber PHONE_YOUNGSTER_JOEY
	ifequal PHONE_CONTACTS_FULL, .PhoneFull
	ifequal PHONE_CONTACT_REFUSED, .NumberDeclined
	gettrainername STRING_BUFFER_3, YOUNGSTER, JOEY1
	callstd RegisteredNumberMScript
	sjump .NumberAccepted

.Rematch:
	callstd RematchMScript
	winlosstext YoungsterJoey1BeatenText, 0
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue .LoadFight4
	loadtrainer YOUNGSTER, JOEY4
	checkevent EVENT_CLEARED_RADIO_TOWER
	iftrue .StartBattle
	loadtrainer YOUNGSTER, JOEY3
	checkflag ENGINE_FLYPOINT_OLIVINE
	iftrue .StartBattle
	loadtrainer YOUNGSTER, JOEY2
	checkflag ENGINE_FLYPOINT_GOLDENROD
	iftrue .StartBattle
	loadtrainer YOUNGSTER, JOEY1

.StartBattle:
	startbattle
	reloadmapafterbattle
	clearflag ENGINE_JOEY_READY_FOR_REMATCH
	end

.LoadFight4:
	loadtrainer YOUNGSTER, JOEY5
	startbattle
	reloadmapafterbattle
	clearflag ENGINE_JOEY_READY_FOR_REMATCH
	checkevent EVENT_JOEY_HP_UP
	iftrue .GiveHPUp
	checkevent EVENT_GOT_HP_UP_FROM_JOEY
	iftrue .done
	callstd RematchGiftMScript
	verbosegiveitem HP_UP
	iffalse .PackFull
	setevent EVENT_GOT_HP_UP_FROM_JOEY
	sjump .NumberAccepted

.done
	end

.GiveHPUp:
	opentext
	writetext YoungsterJoeyText_GiveHPUpAfterBattle
	waitbutton
	verbosegiveitem HP_UP
	iffalse .PackFull
	clearevent EVENT_JOEY_HP_UP
	setevent EVENT_GOT_HP_UP_FROM_JOEY
	sjump .NumberAccepted

.NumberAccepted:
	jumpstd NumberAcceptedMScript

.NumberDeclined:
	jumpstd NumberDeclinedMScript

.PhoneFull:
	jumpstd PhoneFullMScript

.PackFull:
	setevent EVENT_JOEY_HP_UP
	jumpstd PackFullMScript

TrainerYoungsterMikey:
	trainer YOUNGSTER, MIKEY, EVENT_BEAT_YOUNGSTER_MIKEY, YoungsterMikeySeenText, YoungsterMikeyBeatenText, 0, .Script

.Script:
	endifjustbattled
	jumptext YoungsterMikeyAfterText

TrainerBugCatcherDon:
	trainer BUG_CATCHER, DON, EVENT_BEAT_BUG_CATCHER_DON, BugCatcherDonSeenText, BugCatcherDonBeatenText, 0, .Script

.Script:
	endifjustbattled
	jumptext BugCatcherDonAfterText

Route30YoungsterScript:
	faceplayer
	opentext
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue .CompletedEggQuest
	writetextend Route30YoungsterText_DirectionsToMrPokemonsHouse

.CompletedEggQuest:
	writetextend Route30YoungsterText_EveryoneIsBattling

Route30CooltrainerFScript:
	jumptextfaceplayer Route30CooltrainerFText

Route30Sign:
	jumptext Route30SignText

MrPokemonsHouseDirectionsSign:
	jumptext MrPokemonsHouseDirectionsSignText

MrPokemonsHouseSign:
	jumptext MrPokemonsHouseSignText

Route30TrainerTips:
	jumptext Route30TrainerTipsText

Route30Antidote:
	itemball ANTIDOTE

Route30OranTree:
	fruittree FRUITTREE_ROUTE_30_ORAN

Route30PechaTree:
	fruittree FRUITTREE_ROUTE_30_PECHA

Route30HiddenPotion:
	hiddenitem POTION, EVENT_ROUTE_30_HIDDEN_POTION

Route30_JoeysRattataAttacksMovement:
	fix_facing
	big_step UP
	big_step DOWN
	step_end

Route30_MikeysRattataAttacksMovement:
	fix_facing
	big_step DOWN
	big_step UP
	step_end

Route30PlayerMovement:
	fix_facing
	big_step LEFT
	remove_fixed_facing
	turn_head UP
	fix_facing
	big_step DOWN
	remove_fixed_facing
	step_end

Route30EnteiShortMovement:
	set_sliding
	fast_jump_step LEFT
	fast_jump_step LEFT
	remove_sliding
	step_end

Route30EnteiMovement:
	set_sliding
	fast_jump_step LEFT
	fast_jump_step LEFT
	fast_jump_step LEFT
	fast_jump_step UP
	fast_jump_step UP
	remove_sliding
	step_end

Text_UseTackle:
	text "Go, Rattata!"

	para "Tackle!"
	done

Text_ThisIsABigBattle:
	text "What? This is a"
	line "big battle!"
	cont "Leave me alone!"
	done

YoungsterJoey1SeenText:
	text "I just lost, so"
	line "I'm trying to find"
	cont "more #mon."

	para "Wait! You look"
	line "weak! Come on,"
	cont "let's battle!"
	done

YoungsterJoey1BeatenText:
	ntag " Joey "
	text "Ack! I lost again!"
	line "Doggone it!"
	done

YoungsterJoey1AfterText:
	ntag " Joey "
	text "Do I have to have"
	line "more #mon in"
	cont "order to battle"
	cont "better?"

	para "No! I'm sticking"
	line "with this one no"
	cont "matter what!"
	done

YoungsterMikeySeenText:
	text "You're a #mon"
	line "trainer, right?"

	para "Then you have to"
	line "battle!"
	done

YoungsterMikeyBeatenText:
	ntag " Mikey "
	text "That's strange."
	line "I won before."
	done

YoungsterMikeyAfterText:
	ntag " Mikey "
	text "Becoming a good"
	line "trainer is really"
	cont "tough."

	para "I'm going to bat-"
	line "tle other people"
	cont "to get better."
	done

BugCatcherDonSeenText:
	text "Instead of a bug"
	line "#mon, I found"
	cont "a trainer!"
	done

BugCatcherDonBeatenText:
	ntag " Don "
	text "Argh! You're too"
	line "strong!"
	done

BugCatcherDonAfterText:
	ntag " Don "
	text "I ran out of #"
	line "Balls while I was"
	cont "catching #mon."

	para "I should've bought"
	line "some more…"
	done

Route30YoungsterText_DirectionsToMrPokemonsHouse:
	text "Mr.#mon's"
	line "house? It's a bit"
	cont "farther ahead."
	done

Route30YoungsterText_EveryoneIsBattling:
	text "Everyone's having"
	line "fun battling!"
	cont "You should too!"
	done

Route30CooltrainerFText:
	text "I'm not a trainer."

	para "But if you look"
	line "one in the eyes,"
	cont "prepare to battle."
	done

Route30SignText:
	text "Route 30"

	para "Violet City -"
	line "Cherrygrove City"
	done

MrPokemonsHouseDirectionsSignText:
	text "Mr.#mon's House"
	line "straight ahead!"
	done

MrPokemonsHouseSignText:
	text "Mr.#mon's House"
	done

Route30TrainerTipsText:
	text "Trainer Tips"

	para "No stealing other"
	line "people's #mon!"

	para "# Balls are to"
	line "be thrown only at"
	cont "wild #mon!"
	done

YoungsterJoeyText_GiveHPUpAfterBattle:
	ntag " Joey "
	text "I lost again…"
	line "Gee, you're tough!"

	para "Oh yeah, I almost"
	line "forgot that I had"
	cont "to give you this."

	para "Use it to get even"
	line "tougher, OK?"

	para "I'm going to get"
	line "tougher too."
	done

Route30_MapEvents:

	def_warp_events
	warp_event  7, 39, ROUTE_30_BERRY_HOUSE, 1
	warp_event 17,  5, MR_POKEMONS_HOUSE, 1

	def_coord_events
	coord_event  6,  6, SCENE_ROUTE30_ENTEI, Route30EnteiLeftScript
	coord_event 10,  7, SCENE_ROUTE30_ENTEI, Route30EnteiRightScript

	def_bg_events
	bg_event  9, 43, BGEVENT_READ, Route30Sign
	bg_event 13, 29, BGEVENT_READ, MrPokemonsHouseDirectionsSign
	bg_event 15,  5, BGEVENT_READ, MrPokemonsHouseSign
	bg_event  3, 23, BGEVENT_READ, Route30TrainerTips
	bg_event 13,  9, BGEVENT_ITEM, Route30HiddenPotion

	def_object_events
	object_event  5, 26, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, YoungsterJoey_ImportantBattleScript, EVENT_ROUTE_30_BATTLE
	object_event  2, 28, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 3, TrainerYoungsterJoey, EVENT_ROUTE_30_YOUNGSTER_JOEY
	object_event  5, 23, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_TRAINER, 1, TrainerYoungsterMikey, -1
	object_event  1,  7, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBugCatcherDon, -1
	object_event  7, 30, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_LEFT_RIGHT, 1, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, Route30YoungsterScript, -1
	object_event  5, 24, SPRITE_RATTATA, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_ROUTE_30_BATTLE
	object_event  5, 25, SPRITE_RATTATA_BACK, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_PURPLE, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_ROUTE_30_BATTLE
	fruittree_event 5, 39, FRUITTREE_ROUTE_30_ORAN, PAL_NPC_BLUE, Route30OranTree
	fruittree_event 15,  9, FRUITTREE_ROUTE_30_PECHA, PAL_NPC_PINK, Route30PechaTree
	object_event  2, 13, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, Route30CooltrainerFScript, -1
	object_event  8, 35, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, Route30Antidote, EVENT_ROUTE_30_ANTIDOTE
	object_event  8,  6, SPRITE_ENTEI, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, ObjectEvent, EVENT_SAW_ENTEI_ON_ROUTE_30
