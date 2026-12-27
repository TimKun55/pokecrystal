	object_const_def
	const PLAYERSHOUSE2F_CONSOLE
	const PLAYERSHOUSE2F_DOLL_1
	const PLAYERSHOUSE2F_DOLL_2
	const PLAYERSHOUSE2F_BIG_DOLL
if DEF(_DEBUG)
	const PLAYERSHOUSE2F_TEST_MON_REGULAR
	const PLAYERSHOUSE2F_TEST_MON_SHINY
	const PLAYERSHOUSE2F_DEBUG_OPTIONS
endc

PlayersHouse2F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, PlayersHouse2FInitializeRoomCallback
	callback MAPCALLBACK_TILES, PlayersHouse2FSetUpTileDecorationsCallback

PlayersHouse2FInitializeRoomCallback:
	special ToggleDecorationsVisibility
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_8
	checkevent EVENT_INITIALIZED_EVENTS
	iftrue .SkipInitialization
	jumpstd InitializeEventsScript
	endcallback

.SkipInitialization:
	endcallback

PlayersHouse2FSetUpTileDecorationsCallback:
	special ToggleMaptileDecorations
	endcallback

	db 0, 0, 0 ; unused

PlayersHouseDoll1Script::
	describedecoration DECODESC_LEFT_DOLL

PlayersHouseDoll2Script:
	describedecoration DECODESC_RIGHT_DOLL

PlayersHouseBigDollScript:
	describedecoration DECODESC_BIG_DOLL

PlayersHouseGameConsoleScript:
	describedecoration DECODESC_CONSOLE

PlayersHousePosterScript:
	conditional_event EVENT_PLAYERS_ROOM_POSTER, .Script

.Script:
	describedecoration DECODESC_POSTER

PlayersHouseRadioScript:
if DEF(_DEBUG)
	farsjump DebugRadioSetup
endc
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue .NormalRadio
	checkevent EVENT_LISTENED_TO_INITIAL_RADIO
	iftrue .AbbreviatedRadio
	playmusic MUSIC_POKEMON_TALK
	opentext
	writetext PlayersRadioText1
	pause 45
	writetext PlayersRadioText2
	pause 45
	writetext PlayersRadioText3
	pause 45
	musicfadeout MUSIC_NEW_BARK_TOWN, 16
	writetext PlayersRadioText4
	pause 45
	closetext
	setevent EVENT_LISTENED_TO_INITIAL_RADIO
	end

.NormalRadio:
	jumpstd Radio1Script

.AbbreviatedRadio:
	opentext
	writetext PlayersRadioText4
	pause 45
	closetext
	end

PlayersHouseBookshelfScript:
	jumpstd PictureBookshelfScript

PlayersHousePCScript:
	opentext
	special PlayersHousePC
	iftrue .Warp
	closetext
	end
.Warp:
	warp NONE, 0, 0
	end

PlayersRadioText1:
	text "Prof.Oak's #mon"
	line "Talk! Please tune"
	cont "in next time!"
	done

PlayersRadioText2:
	text "#mon Channel!"
	done

PlayersRadioText3:
	text "This is DJ Mary,"
	line "your co-host!"
	done

PlayersRadioText4:
	text "#mon!"
	line "#mon Channel…"
	done

if DEF(_DEBUG)
RegularMonScript:
	faceplayer
	special HealParty
	loadwildmon MAGIKARP, 10
	startbattle
	reloadmap
	special HealParty
	end

ShinyMonScript:
	faceplayer
	special HealParty
	loadwildmon MAGIKARP, 10
	loadvar VAR_BATTLETYPE, BATTLETYPE_FORCESHINY
	startbattle
	reloadmap
	special HealParty
	end

DebugOptions:
	opentext
	writetext DebugOptionsText
	loadmenu .MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .AllBadges
	ifequal 2, .FillPokedex
	ifequal 3, .ViewAnimations
	ifequal 4, .ViewNewMoves
	closetext
	end

.MenuHeader:
	db MENU_BACKUP_TILES
	menu_coords 0, 0, 19, 9
	dw .MenuData
	db 1
.MenuData:
	db STATICMENU_CURSOR | STATICMENU_WRAP
	db 4
	db "All Badges@"
	db "Complete #dex@"
	db "Move Animations@"
	db "New Moves@"

.AllBadges:
	setflag ENGINE_ZEPHYRBADGE
	setflag ENGINE_HIVEBADGE
	setflag ENGINE_PLAINBADGE
	setflag ENGINE_FOGBADGE
	setflag ENGINE_STORMBADGE
	setflag ENGINE_MINERALBADGE
	setflag ENGINE_GLACIERBADGE
	setflag ENGINE_RISINGBADGE
	setflag ENGINE_THUNDERBADGE
	setflag ENGINE_MARSHBADGE
	setflag ENGINE_CASCADEBADGE
	setflag ENGINE_RAINBOWBADGE
	setflag ENGINE_SOULBADGE
	setflag ENGINE_BOULDERBADGE
	setflag ENGINE_VOLCANOBADGE
	setflag ENGINE_EARTHBADGE
	closetext
	end

.FillPokedex:
	special FillPokedex
	closetext
	end

.ViewAnimations:
	writetext DebugAnimationsText
	yesorno
	iffalse .Done
	closetext
	special SetDebugAnimationBattle
	loadwildmon HOOTHOOT, 5
	startbattle
	reloadmap
	end

.ViewNewMoves:
	writetext DebugNewMovesText
	yesorno
	iffalse .Done
	closetext
	loadwildmon HOOTHOOT, 5
	loadvar VAR_BATTLETYPE, BATTLETYPE_DEBUG_NEW_MOVES
	startbattle
	reloadmap
	end
.Done:
	closetext
	end

DebugOptionsText:
	text "Debug options."
	done

DebugAnimationsText:
	text "Play every move's"
	line "animation?"
	done

DebugNewMovesText:
	text "Play the new"
	line "moves' animations?"
	done
endc

PlayersHouse2F_MapEvents:

	def_warp_events
	warp_event  7,  0, PLAYERS_HOUSE_1F, 3

	def_coord_events

	def_bg_events
	bg_event  2,  1, BGEVENT_UP, PlayersHousePCScript
	bg_event  3,  1, BGEVENT_READ, PlayersHouseRadioScript
	bg_event  5,  1, BGEVENT_READ, PlayersHouseBookshelfScript
	bg_event  6,  0, BGEVENT_IFSET, PlayersHousePosterScript

	def_object_events
	object_event  4,  2, SPRITE_CONSOLE, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PlayersHouseGameConsoleScript, EVENT_PLAYERS_HOUSE_2F_CONSOLE
	object_event  4,  4, SPRITE_DOLL_1, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PlayersHouseDoll1Script, EVENT_PLAYERS_HOUSE_2F_DOLL_1
	object_event  5,  4, SPRITE_DOLL_2, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PlayersHouseDoll2Script, EVENT_PLAYERS_HOUSE_2F_DOLL_2
	object_event  0,  1, SPRITE_BIG_DOLL, SPRITEMOVEDATA_BIGDOLL, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, PlayersHouseBigDollScript, EVENT_PLAYERS_HOUSE_2F_BIG_DOLL
if DEF(_DEBUG)
	object_event  3,  5, SPRITE_MAGIKARP, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, RegularMonScript, -1
	object_event  2,  5, SPRITE_MAGIKARP, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ShinyMonScript, -1
	object_event  7,  5, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STILL, 0, 0, -1, -1, PAL_NPC_TEAL, OBJECTTYPE_SCRIPT, 0, DebugOptions, -1
endc
