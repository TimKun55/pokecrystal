	object_const_def
	const BLACKTHORNMOVETUTORHOUSE_GRANNY
	const BLACKTHORNMOVETUTORHOUSE_YOUNGSTER
	const BLACKTHORNMOVETUTORHOUSE_GRAMPS

BlackthornMoveTutorHouse_MapScripts:
	def_scene_scripts

	def_callbacks

BlackthornMoveTutorScript:
	faceplayer
	opentext
	writetext BlackthornAskTeachAMoveText
	waitbutton
	special PlaceMoneyTopRight
	checkmoney YOUR_MONEY, 10000
	ifequal HAVE_LESS, .NotEnough
	writetext BlackthornAskYesNo
	yesorno
	iffalse .Refused
	writetext BlackthornMoveTutorWontRegretText
	waitbutton
.TutorLoop:
	writetext BlackthornMoveTutorWhichMoveText
	loadmenu .MoveMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .Acrobatics
	ifequal 2, .SignalBeam
	ifequal 3, .ZenHeadbutt
	sjump .Refused

.Acrobatics:
	setmoveval ACROBATICS
	writetext BlackthornMoveTutorMoveText
	special MoveTutor
	ifequal FALSE, .TeachMove
	sjump .TutorLoop

.SignalBeam:
	setmoveval SIGNAL_BEAM
	writetext BlackthornMoveTutorMoveText
	special MoveTutor
	ifequal FALSE, .TeachMove
	sjump .TutorLoop

.ZenHeadbutt:
	setmoveval ZEN_HEADBUTT
	writetext BlackthornMoveTutorMoveText
	special MoveTutor
	ifequal FALSE, .TeachMove
	sjump .TutorLoop
	
.Refused:
	writetextend BlackthornMoveTutorRefusalText
	
.NotEnough:
	writetextend BlackthornMoveTutorNotEnough

.TeachMove:
	writetext BlackthornMoveTutorPayment
	takemoney YOUR_MONEY, 10000
	waitbutton
	playsound SFX_TRANSACTION
	special PlaceMoneyTopRight
	writetextend BlackthornMoveTutorUseWisely
	
.MoveMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, 15, TEXTBOX_Y
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 4 ; items
	db "Acrobatics@"
	db "Signal Beam@"
	db "Zen Headbutt@"
	db "Cancel@"

BlackthornMoveTutor2Script:
	faceplayer
	opentext
	writetext BlackthornMoveTutor2AskTeachAMoveText
	waitbutton
	special PlaceMoneyTopRight
	checkmoney YOUR_MONEY, 15000
	ifequal HAVE_LESS, .NotEnough
	writetext BlackthornMoveTutor2AskYesNoText
	yesorno
	iffalse .Refused
.TutorLoop:
	writetext BlackthornMoveTutor2WhichMoveText
	loadmenu .MoveMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .NastyPlot
	ifequal 2, .SwordsDance
.Refused:
	writetextend BlackthornMoveTutor2RefusalText

.NastyPlot:
	setmoveval NASTY_PLOT
	sjump .ChooseMon

.SwordsDance:
	setmoveval SWORDS_DANCE
.ChooseMon:
	writetext BlackthornMoveTutorMoveText
	special MoveTutor
	ifequal FALSE, .TeachMove
	sjump .TutorLoop

.NotEnough:
	writetextend BlackthornMoveTutor2NotEnoughText

.TeachMove:
	writetext BlackthornMoveTutor2PaymentText
	takemoney YOUR_MONEY, 15000
	waitbutton
	playsound SFX_TRANSACTION
	special PlaceMoneyTopRight
	writetextend BlackthornMoveTutor2UseWiselyText

.MoveMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 4, 15, TEXTBOX_Y
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 3 ; items
	db "Nasty Plot@"
	db "Swords Dance@"
	db "Cancel@"

BlackthornMoveTutorHouseYoungster:
	jumptextfaceplayer BlackthornMoveTutorHouseYoungsterText

BlackthornAskTeachAMoveText:
	ntag " Move Tutor "
	text "Hello, dear."
	line "Have you come to"
	cont "learn a new move?"
	
	para "For ¥10,000, I can"
	line "teach your #mon"
	cont "one of three:"

	para "Acrobatics,"
	line "Signal Beam, or"
	cont "Zen Headbutt."
	done
	
BlackthornAskYesNo:
	ntag " Move Tutor "
	text "Should I teach"
	line "them a move, dear?"
	done

BlackthornMoveTutorRefusalText:
	ntag " Move Tutor "
	text "Come back if you"
	line "want a new move,"
	cont "dear."
	done

BlackthornMoveTutorWontRegretText:
	ntag " Move Tutor "
	text "Very good. You"
	line "won't regret it,"
	cont "dear."
	done

BlackthornMoveTutorWhichMoveText:
	ntag " Move Tutor "
	text "Which move should"
	line "I teach, dear?"
	done

BlackthornMoveTutorPayment:
	text "<PLAYER> gave the"
	line "Tutor ¥10,000."
	done
	
BlackthornMoveTutorNotEnough:
	ntag " Move Tutor "
	text "Ooh, I'm sorry,"
	line "dear, you don't"
	cont "have enough…"
	done

BlackthornMoveTutorUseWisely:
	ntag " Move Tutor "
	text "Bye-bye, dear."
	
	para "good luck on your"
	line "journey and stay"
	cont "safe out there."
	done

BlackthornMoveTutorMoveText:
	text_start
	done

BlackthornMoveTutor2AskTeachAMoveText:
	ntag " Move Tutor "
	text "Hohoho! I know a"
	line "thing or two about"
	cont "raw power."

	para "For ¥15,000, I can"
	line "teach your #mon"
	cont "one of two:"

	para "Nasty Plot or"
	line "Swords Dance."
	done

BlackthornMoveTutor2AskYesNoText:
	ntag " Move Tutor "
	text "Well, youngster?"
	line "Shall I teach one?"
	done

BlackthornMoveTutor2WhichMoveText:
	ntag " Move Tutor "
	text "Which move will"
	line "it be?"
	done

BlackthornMoveTutor2RefusalText:
	ntag " Move Tutor "
	text "Come back when you"
	line "want more power."
	done

BlackthornMoveTutor2PaymentText:
	text "<PLAYER> gave the"
	line "Tutor ¥15,000."
	done

BlackthornMoveTutor2NotEnoughText:
	ntag " Move Tutor "
	text "Hm, you can't"
	line "afford it."
	done

BlackthornMoveTutor2UseWiselyText:
	ntag " Move Tutor "
	text "Set up first, then"
	line "strike hard!"
	done

BlackthornMoveTutorHouseYoungsterText:
	text "Oh, I'm not a"
	line "Tutor, but I want"
	cont "to be like Granny"
	cont "when I grow up!"
	done

BlackthornMoveTutorHouse_MapEvents:

	def_warp_events
	warp_event  2,  7, BLACKTHORN_CITY, 9
	warp_event  3,  7, BLACKTHORN_CITY, 9

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  3, SPRITE_GRANNY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BlackthornMoveTutorScript, -1
	object_event  1,  3, SPRITE_YOUNGSTER, SPRITEMOVEDATA_WALK_UP_DOWN, 0, 2, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BlackthornMoveTutorHouseYoungster, -1
	object_event  2,  4, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, BlackthornMoveTutor2Script, -1
