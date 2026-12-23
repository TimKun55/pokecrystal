	object_const_def
	const MAHOGANYMOVETUTORHOUSE_BLACK_BELT
	const MAHOGANYMOVETUTORHOUSE_SUPER_NERD1
	const MAHOGANYMOVETUTORHOUSE_SUPER_NERD2

MahoganyMoveTutorHouse_MapScripts:
	def_scene_scripts

	def_callbacks

MahoganyMoveTutorScript:
	faceplayer
	opentext
	writetext AskTeachAMove1Text
	waitbutton
	special PlaceMoneyTopRight
	checkmoney YOUR_MONEY, 9000
	ifequal HAVE_LESS, .NotEnough
	writetext AskTeachAMoveTextYesNo
	yesorno
	iffalse .Refused
	writetext MahoganyMoveTutorWontRegretText
	waitbutton
.TutorLoop:
	writetext MahoganyMoveTutorWhichMoveShouldITeachText
	loadmenu .MoveMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .EnergyBall
	ifequal 2, .DarkPulse
	ifequal 3, .AirSlash
	sjump .Refused

.EnergyBall:
	setmoveval ENERGY_BALL
	writetext MahoganyMoveTutorMoveText
	special MoveTutor
	ifequal FALSE, .TeachMove
	sjump .TutorLoop

.DarkPulse:
	setmoveval DARK_PULSE
	writetext MahoganyMoveTutorMoveText
	special MoveTutor
	ifequal FALSE, .TeachMove
	sjump .TutorLoop

.AirSlash:
	setmoveval AIR_SLASH
	writetext MahoganyMoveTutorMoveText
	special MoveTutor
	ifequal FALSE, .TeachMove
	sjump .TutorLoop
	
.Refused:
	writetextend MahoganyMoveTutorRefusalText
	
.NotEnough:
	writetextend MahoganyMoveTutorNotEnough

.TeachMove:
	writetext MahoganyMoveTutor1Payment
	takemoney YOUR_MONEY, 9000
	waitbutton
	playsound SFX_TRANSACTION
	special PlaceMoneyTopRight
	writetextend MahoganyMoveTutor1TutorUseWisely
	
.MoveMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 2, 13, TEXTBOX_Y
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 4 ; items
	db "Energy Ball@"
	db "Dark Pulse@"
	db "Air Slash@"
	db "Cancel@"
	
MahoganyWeatherMoveTutor1:
	faceplayer
	opentext
	writetext AskTeachAMoveWeather1Text
	waitbutton
	special PlaceMoneyTopRight
	checkmoney YOUR_MONEY, 4000
	ifequal HAVE_LESS, .NotEnough
	writetext AskTeachAMoveTextYesNo
	yesorno
	iffalse .Refused
	writetext MahoganyMoveTutorWontRegretText
	waitbutton
.TutorLoop:
	writetext MahoganyMoveTutorWhichMoveShouldITeachText
	loadmenu .MoveMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .Hail
	ifequal 2, .Sandstorm
	sjump .Refused

.Hail:
	setmoveval HAIL
	writetext MahoganyMoveTutorMoveText
	special MoveTutor
	ifequal FALSE, .TeachMove
	sjump .TutorLoop

.Sandstorm:
	setmoveval SANDSTORM
	writetext MahoganyMoveTutorMoveText
	special MoveTutor
	ifequal FALSE, .TeachMove
	sjump .TutorLoop

.Refused:
	writetextend MahoganyMoveTutorRefusalText
	
.NotEnough:
	writetextend MahoganyMoveTutorNotEnough

.TeachMove:
	writetext MahoganyMoveTutorWeather1Payment
	takemoney YOUR_MONEY, 4000
	waitbutton
	playsound SFX_TRANSACTION
	special PlaceMoneyTopRight
	writetextend MahoganyMoveTutorWeatherTutorUseWisely
	
.MoveMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 4, 11, TEXTBOX_Y
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 3 ; items
	db "Hail@"
	db "Sandstorm@"
	db "Cancel@"

MahoganyWeatherMoveTutor2:
	faceplayer
	opentext
	writetext AskTeachAMoveWeather2Text
	waitbutton
	special PlaceMoneyTopRight
	checkmoney YOUR_MONEY, 3000
	ifequal HAVE_LESS, .NotEnough
	writetext AskTeachAMoveTextYesNo
	yesorno
	iffalse .Refused
	writetext MahoganyMoveTutorWontRegretText
	waitbutton
.TutorLoop:
	writetext MahoganyMoveTutorWhichMoveShouldITeachText
	loadmenu .MoveMenuHeader
	verticalmenu
	closewindow
	ifequal 1, .RainDance
	ifequal 2, .SunnyDay
	sjump .Refused

.RainDance:
	setmoveval RAIN_DANCE
	writetext MahoganyMoveTutorMoveText
	special MoveTutor
	ifequal FALSE, .TeachMove
	sjump .TutorLoop

.SunnyDay:
	setmoveval SUNNY_DAY
	writetext MahoganyMoveTutorMoveText
	special MoveTutor
	ifequal FALSE, .TeachMove
	sjump .TutorLoop

.Refused:
	writetextend MahoganyMoveTutorRefusalText
	
.NotEnough:
	writetextend MahoganyMoveTutorNotEnough

.TeachMove:
	writetext MahoganyMoveTutorWeather2Payment
	takemoney YOUR_MONEY, 3000
	waitbutton
	playsound SFX_TRANSACTION
	special PlaceMoneyTopRight
	writetextend MahoganyMoveTutorWeatherTutorUseWisely
	
.MoveMenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 4, 12, TEXTBOX_Y
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 3 ; items
	db "Rain Dance@"
	db "Sunny Day@"
	db "Cancel@"

TutorHouseBookshelfLeft:
	jumptext TutorHouseBookshelfLeftText

TutorHouseBookshelfRight:
	jumptext TutorHouseBookshelfRightText

AskTeachAMove1Text:
	ntag " Move Tutor "
	text "Hi there!"
	
	para "For ¥9,000, I can"
	line "teach your #mon"
	cont "amazing moves if"
	cont "you'd like:"
	
	para "Energy Ball,"
	line "Dark Pulse, or"
	cont "Air Slash."
	done
	
AskTeachAMoveTextYesNo:
	ntag " Move Tutor "
	text "Should I teach"
	line "them a move?"
	done

MahoganyMoveTutorRefusalText:
	ntag " Move Tutor "
	text "Come back if"
	line "you want to"
	cont "teach your"
	cont "#mon a new"
	cont "move!"
	done

MahoganyMoveTutorWontRegretText:
	ntag " Move Tutor "
	text "Great! You won't"
	line "regret it!"
	done

MahoganyMoveTutorWhichMoveShouldITeachText:
	ntag " Move Tutor "
	text "Which move should"
	line "I teach?"
	done

MahoganyMoveTutor1Payment:
	text "<PLAYER> gave the"
	line "Tutor ¥9,000."
	done
	
MahoganyMoveTutorNotEnough:
	ntag " Move Tutor "
	text "Ooh, sorry, you"
	line "don't have enough…"
	done

MahoganyMoveTutor1TutorUseWisely:
	ntag " Move Tutor "
	text "Use these wisely"
	line "to your advantage"
	cont "in battle."

	para "See ya and"
	line "good luck on"
	cont "your journey!"
	done

MahoganyMoveTutorMoveText:
	text_start
	done

AskTeachAMoveWeather1Text:
	ntag " Move Tutor "
	text "Hi there!"
	line "How's the weather?"
	
	para "I teach damaging"
	line "Weather Moves to"
	cont "#mon for"
	cont "¥4,000."
	done

AskTeachAMoveWeather2Text:
	ntag " Move Tutor "
	text "Hi there!"
	line "How's the weather?"
	
	para "I teach Weather"
	line "Moves to #mon"
	cont "for ¥3,000."
	done

MahoganyMoveTutorWeather1Payment:
	text "<PLAYER> gave the"
	line "Tutor ¥4,000."
	done

MahoganyMoveTutorWeather2Payment:
	text "<PLAYER> gave the"
	line "Tutor ¥3,000."
	done

MahoganyMoveTutorWeatherTutorUseWisely:
	ntag " Move Tutor "
	text "If you'd like to"
	line "learn more about"
	cont "these moves,"
	cont "check out our"
	cont "bookshelf!"

	para "Good luck"
	line "out there!"
	done

TutorHouseBookshelfLeftText:
	text "Rain Dance makes"
	line "Water moves stron-"
	cont "ger and Fire moves"
	cont "weaker."

	para "It gives Thunder"
	line "full accuracy, as"
	cont "well as Hurricane."

	para "It also weakens"
	line "Solarbeam."

	para "Sunny Day makes"
	line "Fire moves stron-"
	cont "ger and Water"
	cont "moves weaker."

	para "Solarbeam fires"
	line "off without a"
	cont "charge-up turn."
	done

TutorHouseBookshelfRightText:
	text "Sandstorm damages"
	line "all Types each"
	cont "turn except for"
	cont "Ground, Rock"
	cont "and Steel Types."

	para "Increases the"
	line "Special Defense of"
	cont "Rock Types by"
	cont "1.5x while active."

	para "Hail damages all"
	line "Types each turn"
	cont "except for"
	cont "Ice Types."

	para "Increases the"
	line "Defense of"
	cont "Ice Types by"
	cont "1.5x while active."

	para "It also weakens"
	line "Solarbeam."
	done

MahoganyMoveTutorHouse_MapEvents:

	def_warp_events
	warp_event  2,  7, MAHOGANY_TOWN, 8
	warp_event  3,  7, MAHOGANY_TOWN, 8

	def_coord_events

	def_bg_events
	bg_event  6,  1, BGEVENT_READ, TutorHouseBookshelfLeft
	bg_event  7,  1, BGEVENT_READ, TutorHouseBookshelfRight

	def_object_events
	object_event  2,  3, SPRITE_BLACK_BELT, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MahoganyMoveTutorScript, -1
	object_event  5,  3, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MahoganyWeatherMoveTutor1, -1
	object_event  5,  4, SPRITE_SUPER_NERD, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, MahoganyWeatherMoveTutor2, -1
