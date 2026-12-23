MACRO add_stdscript
\1StdScript::
	dba \1
ENDM

StdScripts::
	add_stdscript PokecenterNurseScript
	add_stdscript DifficultBookshelfScript
	add_stdscript PictureBookshelfScript
	add_stdscript MagazineBookshelfScript
	add_stdscript TeamRocketOathScript
	add_stdscript IncenseBurnerScript
	add_stdscript MerchandiseShelfScript
	add_stdscript TownMapScript
	add_stdscript WindowScript
	add_stdscript TVScript
	add_stdscript HomepageScript ; unused
	add_stdscript Radio1Script
	add_stdscript Radio2Script
	add_stdscript TrashCanScript
	add_stdscript StrengthBoulderScript
	add_stdscript SmashRockScript
	add_stdscript GoldenrodRocketsScript
	add_stdscript RadioTowerRocketsScript
	add_stdscript ElevatorButtonScript
	add_stdscript DayToTextScript
	add_stdscript BugContestResultsWarpScript
	add_stdscript BugContestResultsScript
	add_stdscript InitializeEventsScript	
	add_stdscript AskNumber1MScript
	add_stdscript AskNumber2MScript
	add_stdscript RegisteredNumberMScript
	add_stdscript NumberAcceptedMScript
	add_stdscript NumberDeclinedMScript
	add_stdscript PhoneFullMScript
	add_stdscript RematchMScript
	add_stdscript GiftMScript
	add_stdscript PackFullMScript
	add_stdscript RematchGiftMScript
	add_stdscript AskNumber1FScript
	add_stdscript AskNumber2FScript
	add_stdscript RegisteredNumberFScript
	add_stdscript NumberAcceptedFScript
	add_stdscript NumberDeclinedFScript
	add_stdscript PhoneFullFScript
	add_stdscript RematchFScript
	add_stdscript GiftFScript
	add_stdscript PackFullFScript
	add_stdscript RematchGiftFScript
	add_stdscript GymStatue1Script
	add_stdscript GymStatue2Script
	add_stdscript GymStatue3Script
	add_stdscript ReceiveItemScript
	add_stdscript ReceiveTogepiEggScript
	add_stdscript PCScript
	add_stdscript GameCornerCoinVendorScript
	add_stdscript HappinessCheckScript
	add_stdscript PokecenterChanseyScript
	add_stdscript VendingMachineScript
	add_stdscript OverworldMonScript

PokecenterNurseScript:
	opentext
	checktime MORN
	iftrue .morn
	checktime DAY
	iftrue .day
	checktime EVE
	iftrue .eve
	checktime NITE
	iftrue .nite
	sjump .ok

.morn
	checkevent EVENT_GRAND_CHAMPION
	iftrue .morn_grandchamp
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue .morn_champion
	farwritetext NurseMornText
	promptbutton
	sjump .ok
.morn_grandchamp
	farwritetext NurseMornGrandChampText
	promptbutton
	sjump .ok
.morn_champion
	farwritetext NurseMornChampText
	promptbutton
	sjump .ok

.day
	checkevent EVENT_GRAND_CHAMPION
	iftrue .day_grandchamp
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue .day_champion
	farwritetext NurseDayText
	promptbutton
	sjump .ok
.day_grandchamp
	farwritetext NurseDayGrandChampText
	promptbutton
	sjump .ok
.day_champion
	farwritetext NurseDayChampText
	promptbutton
	sjump .ok

.eve
	checkevent EVENT_GRAND_CHAMPION
	iftrue .eve_grandchamp
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue .eve_champion
	farwritetext NurseEveText
	promptbutton
	sjump .ok
.eve_grandchamp
	farwritetext NurseEveGrandChampText
	promptbutton
	sjump .ok
.eve_champion
	farwritetext NurseEveChampText
	promptbutton
	sjump .ok

.nite
	checkevent EVENT_GRAND_CHAMPION
	iftrue .nite_grandchamp
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue .nite_champion
	farwritetext NurseNiteText
	promptbutton
	sjump .ok

.nite_grandchamp
	farwritetext NurseNiteGrandChampText
	promptbutton
	sjump .ok

.nite_champion
	farwritetext NurseNiteChampText
	promptbutton
.ok
	checkevent EVENT_WELCOMED_TO_POKE_CENTER
	iftrue .ContinueNurse
	farwritetext NurseCenterWelcomeText
	promptbutton
	setevent EVENT_WELCOMED_TO_POKE_CENTER

.ContinueNurse
	farwritetext NurseAskHealText
	yesorno
	iffalse .done

	farwritetext NurseTakePokemonText
	callasm RecallPartyFollower
	pause 20
	turnobject LAST_TALKED, LEFT
	pause 10
	special HealParty
	special SaveMusic
	playmusic MUSIC_NONE
	setval HEALMACHINE_POKECENTER
	special HealMachineAnim
	pause 30
	special RestoreMusic
	callasm ReleasePartyFollower
	turnobject LAST_TALKED, DOWN
	pause 10

	checkphonecall ; elm already called about pokerus
	iftrue .no
	checkflag ENGINE_CAUGHT_POKERUS
	iftrue .no
	special CheckPokerus
	iftrue .pokerus
.no

	farwritetext NurseReturnPokemonText
	pause 20

.done
	farwritetext NurseGoodbyeText

	turnobject LAST_TALKED, UP
	pause 10
	turnobject LAST_TALKED, DOWN
	pause 10

	waitbutton
	closetext
	end

.pokerus
	farwritetext NursePokerusText
	waitbutton
	closetext
	setflag ENGINE_CAUGHT_POKERUS
	specialphonecall SPECIALCALL_POKERUS
	end

DifficultBookshelfScript:
	farjumptext DifficultBookshelfText

PictureBookshelfScript:
	farjumptext PictureBookshelfText

MagazineBookshelfScript:
	farjumptext MagazineBookshelfText

TeamRocketOathScript:
	farjumptext TeamRocketOathText

IncenseBurnerScript:
	farjumptext IncenseBurnerText

MerchandiseShelfScript:
	farjumptext MerchandiseShelfText

TownMapScript:
	opentext
	farwritetext LookTownMapText
	waitbutton
	special OverworldTownMap
	closetext
	end

WindowScript:
	farjumptext WindowText

TVScript:
	opentext
	readvar VAR_WEEKDAY
	ifequal SUNDAY, .GrannyStreamScaries
	ifequal MONDAY, .GrannyStream
	ifequal WEDNESDAY, .GrannyStream
	ifequal THURSDAY, .GrannyStream
	farwritetext TVText
	waitbutton
	closetext
	end

.GrannyStreamScaries:
	farwritetext GrannyStreamScariesText
	waitbutton
	closetext
	end

.GrannyStream:
	farwritetext GrannyStreamText
	waitbutton
	closetext
	end

HomepageScript:
	farjumptext HomepageText

Radio1Script:
	opentext
	setval MAPRADIO_POKEMON_CHANNEL
	special MapRadio
	closetext
	end

Radio2Script:
; Lucky Channel
	opentext
	setval MAPRADIO_LUCKY_CHANNEL
	special MapRadio
	closetext
	end

TrashCanScript:
	farjumptext TrashCanText

PCScript:
	opentext
	special PokemonCenterPC
	closetext
	end

ElevatorButtonScript:
	playsound SFX_READ_TEXT_2
	pause 15
	playsound SFX_ELEVATOR_END
	end

StrengthBoulderScript:
	farsjump AskStrengthScript

SmashRockScript:
	farsjump AskRockSmashScript

DayToTextScript:
	readvar VAR_WEEKDAY
	ifequal MONDAY, .Monday
	ifequal TUESDAY, .Tuesday
	ifequal WEDNESDAY, .Wednesday
	ifequal THURSDAY, .Thursday
	ifequal FRIDAY, .Friday
	ifequal SATURDAY, .Saturday
	getstring STRING_BUFFER_3, .SundayText
	end
.Monday:
	getstring STRING_BUFFER_3, .MondayText
	end
.Tuesday:
	getstring STRING_BUFFER_3, .TuesdayText
	end
.Wednesday:
	getstring STRING_BUFFER_3, .WednesdayText
	end
.Thursday:
	getstring STRING_BUFFER_3, .ThursdayText
	end
.Friday:
	getstring STRING_BUFFER_3, .FridayText
	end
.Saturday:
	getstring STRING_BUFFER_3, .SaturdayText
	end
.SundayText:
	db "Sunday@"
.MondayText:
	db "Monday@"
.TuesdayText:
	db "Tuesday@"
.WednesdayText:
	db "Wednesday@"
.ThursdayText:
	db "Thursday@"
.FridayText:
	db "Friday@"
.SaturdayText:
	db "Saturday@"

GoldenrodRocketsScript:
	clearevent EVENT_GOLDENROD_CITY_ROCKET_TAKEOVER
	end

RadioTowerRocketsScript:
	setflag ENGINE_ROCKETS_IN_RADIO_TOWER
	setevent EVENT_GOLDENROD_CITY_CIVILIANS
	setevent EVENT_RADIO_TOWER_BLACKBELT_BLOCKS_STAIRS
	clearevent EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	clearevent EVENT_USED_THE_CARD_KEY_IN_THE_RADIO_TOWER
	setevent EVENT_MAHOGANY_TOWN_HIKER_BLOCKS_EAST
	specialphonecall SPECIALCALL_WEIRDBROADCAST
	setmapscene MAHOGANY_TOWN, SCENE_MAHOGANYTOWN_NOOP
	end

BugContestResultsWarpScript:
	special ClearBGPalettes
	scall BugContestResults_CopyContestantsToResults
	setevent EVENT_ROUTE_36_NATIONAL_PARK_GATE_OFFICER_CONTEST_DAY
	clearevent EVENT_ROUTE_36_NATIONAL_PARK_GATE_OFFICER_NOT_CONTEST_DAY
	setevent EVENT_WARPED_FROM_ROUTE_35_NATIONAL_PARK_GATE
	warp ROUTE_36_NATIONAL_PARK_GATE, 0, 4
	applymovement PLAYER, Movement_ContestResults_WalkAfterWarp

BugContestResultsScript:
	clearflag ENGINE_BUG_CONTEST_TIMER
	clearevent EVENT_WARPED_FROM_ROUTE_35_NATIONAL_PARK_GATE
	clearevent EVENT_CONTEST_OFFICER_HAS_SUN_STONE
	clearevent EVENT_CONTEST_OFFICER_HAS_EVERSTONE
	clearevent EVENT_CONTEST_OFFICER_HAS_SITRUS_BERRY
	clearevent EVENT_CONTEST_OFFICER_HAS_ORAN_BERRY
	opentext
	farwritetext ContestResults_ReadyToJudgeText
	waitbutton
	special BugContestJudging
	getnum STRING_BUFFER_3
	ifequal 1, BugContestResults_FirstPlace
	ifequal 2, BugContestResults_SecondPlace
	ifequal 3, BugContestResults_ThirdPlace
	farwritetext ContestResults_ConsolationPrizeText
	promptbutton
	waitsfx
	verbosegiveitem ORAN_BERRY
	iffalse BugContestResults_NoRoomForBerry

BugContestResults_DidNotWin:
	farwritetext ContestResults_DidNotWinText
	promptbutton
	sjump BugContestResults_FinishUp

BugContestResults_ReturnAfterWinnersPrize:
	farwritetext ContestResults_JoinUsNextTimeText
	promptbutton

BugContestResults_FinishUp:
	checkevent EVENT_LEFT_MONS_WITH_CONTEST_OFFICER
	iffalse BugContestResults_DidNotLeaveMons
	farwritetext ContestResults_ReturnPartyText
	waitbutton
	special ContestReturnMons
BugContestResults_DidNotLeaveMons:
	special CheckPartyFullAfterContest
	ifequal BUGCONTEST_CAUGHT_MON, BugContestResults_CleanUp
	ifequal BUGCONTEST_NO_CATCH, BugContestResults_CleanUp
	; BUGCONTEST_BOXED_MON
	farwritetext ContestResults_PartyFullText
	waitbutton
BugContestResults_CleanUp:
	closetext
	setscene SCENE_ROUTE36NATIONALPARKGATE_NOOP
	setmapscene ROUTE_35_NATIONAL_PARK_GATE, SCENE_ROUTE35NATIONALPARKGATE_NOOP
	setevent EVENT_BUG_CATCHING_CONTESTANT_1A
	setevent EVENT_BUG_CATCHING_CONTESTANT_2A
	setevent EVENT_BUG_CATCHING_CONTESTANT_3A
	setevent EVENT_BUG_CATCHING_CONTESTANT_4A
	setevent EVENT_BUG_CATCHING_CONTESTANT_5A
	setevent EVENT_BUG_CATCHING_CONTESTANT_6A
	setevent EVENT_BUG_CATCHING_CONTESTANT_7A
	setevent EVENT_BUG_CATCHING_CONTESTANT_8A
	setevent EVENT_BUG_CATCHING_CONTESTANT_9A
	setevent EVENT_BUG_CATCHING_CONTESTANT_10A
	setevent EVENT_BUG_CATCHING_CONTESTANT_1B
	setevent EVENT_BUG_CATCHING_CONTESTANT_2B
	setevent EVENT_BUG_CATCHING_CONTESTANT_3B
	setevent EVENT_BUG_CATCHING_CONTESTANT_4B
	setevent EVENT_BUG_CATCHING_CONTESTANT_5B
	setevent EVENT_BUG_CATCHING_CONTESTANT_6B
	setevent EVENT_BUG_CATCHING_CONTESTANT_7B
	setevent EVENT_BUG_CATCHING_CONTESTANT_8B
	setevent EVENT_BUG_CATCHING_CONTESTANT_9B
	setevent EVENT_BUG_CATCHING_CONTESTANT_10B
	setflag ENGINE_DAILY_BUG_CONTEST
	special PlayMapMusic
	end

BugContestResults_FirstPlace:
	setevent EVENT_TEMPORARY_UNTIL_MAP_RELOAD_1
	getitemname STRING_BUFFER_4, SUN_STONE
	farwritetext ContestResults_PlayerWonAPrizeText
	waitbutton
	verbosegiveitem SUN_STONE
	iffalse BugContestResults_NoRoomForSunStone
	sjump BugContestResults_ReturnAfterWinnersPrize

BugContestResults_SecondPlace:
	getitemname STRING_BUFFER_4, EVERSTONE
	farwritetext ContestResults_PlayerWonAPrizeText
	waitbutton
	verbosegiveitem EVERSTONE
	iffalse BugContestResults_NoRoomForEverstone
	sjump BugContestResults_ReturnAfterWinnersPrize

BugContestResults_ThirdPlace:
	getitemname STRING_BUFFER_4, SITRUS_BERRY
	farwritetext ContestResults_PlayerWonAPrizeText
	waitbutton
	verbosegiveitem SITRUS_BERRY
	iffalse BugContestResults_NoRoomForGoldBerry
	sjump BugContestResults_ReturnAfterWinnersPrize

BugContestResults_NoRoomForSunStone:
	farwritetext BugContestPrizeNoRoomText
	promptbutton
	setevent EVENT_CONTEST_OFFICER_HAS_SUN_STONE
	sjump BugContestResults_ReturnAfterWinnersPrize

BugContestResults_NoRoomForEverstone:
	farwritetext BugContestPrizeNoRoomText
	promptbutton
	setevent EVENT_CONTEST_OFFICER_HAS_EVERSTONE
	sjump BugContestResults_ReturnAfterWinnersPrize

BugContestResults_NoRoomForGoldBerry:
	farwritetext BugContestPrizeNoRoomText
	promptbutton
	setevent EVENT_CONTEST_OFFICER_HAS_SITRUS_BERRY
	sjump BugContestResults_ReturnAfterWinnersPrize

BugContestResults_NoRoomForBerry:
	farwritetext BugContestPrizeNoRoomText
	promptbutton
	setevent EVENT_CONTEST_OFFICER_HAS_ORAN_BERRY
	sjump BugContestResults_DidNotWin

BugContestResults_CopyContestantsToResults:
	checkevent EVENT_BUG_CATCHING_CONTESTANT_1A
	iftrue .skip1
	clearevent EVENT_BUG_CATCHING_CONTESTANT_1B
.skip1
	checkevent EVENT_BUG_CATCHING_CONTESTANT_2A
	iftrue .skip2
	clearevent EVENT_BUG_CATCHING_CONTESTANT_2B
.skip2
	checkevent EVENT_BUG_CATCHING_CONTESTANT_3A
	iftrue .skip3
	clearevent EVENT_BUG_CATCHING_CONTESTANT_3B
.skip3
	checkevent EVENT_BUG_CATCHING_CONTESTANT_4A
	iftrue .skip4
	clearevent EVENT_BUG_CATCHING_CONTESTANT_4B
.skip4
	checkevent EVENT_BUG_CATCHING_CONTESTANT_5A
	iftrue .skip5
	clearevent EVENT_BUG_CATCHING_CONTESTANT_5B
.skip5
	checkevent EVENT_BUG_CATCHING_CONTESTANT_6A
	iftrue .skip6
	clearevent EVENT_BUG_CATCHING_CONTESTANT_6B
.skip6
	checkevent EVENT_BUG_CATCHING_CONTESTANT_7A
	iftrue .skip7
	clearevent EVENT_BUG_CATCHING_CONTESTANT_7B
.skip7
	checkevent EVENT_BUG_CATCHING_CONTESTANT_8A
	iftrue .skip8
	clearevent EVENT_BUG_CATCHING_CONTESTANT_8B
.skip8
	checkevent EVENT_BUG_CATCHING_CONTESTANT_9A
	iftrue .skip9
	clearevent EVENT_BUG_CATCHING_CONTESTANT_9B
.skip9
	checkevent EVENT_BUG_CATCHING_CONTESTANT_10A
	iftrue .skip10
	clearevent EVENT_BUG_CATCHING_CONTESTANT_10B
.skip10
	end
	
InitializeEventsScript:
	setevent EVENT_EARLS_ACADEMY_EARL
	setevent EVENT_RADIO_TOWER_ROCKET_TAKEOVER
	setevent EVENT_GOLDENROD_CITY_ROCKET_TAKEOVER
	setevent EVENT_RADIO_TOWER_CIVILIANS_AFTER
	setevent EVENT_ILEX_FOREST_APPRENTICE
	setevent EVENT_ILEX_FOREST_FARFETCHD
	setevent EVENT_ILEX_FOREST_CHARCOAL_MASTER
	setevent EVENT_MAHOGANY_MART_LANCE_AND_DRAGONITE
	setevent EVENT_TEAM_ROCKET_BASE_B2F_GRUNT_WITH_ARIANA
	setevent EVENT_TEAM_ROCKET_BASE_B2F_ARIANA
	setevent EVENT_TEAM_ROCKET_BASE_B2F_DRAGONITE
	setevent EVENT_RIVAL_TEAM_ROCKET_BASE
	setevent EVENT_BLACKTHORN_CITY_SUPER_NERD_DOES_NOT_BLOCK_GYM
	setevent EVENT_USED_THE_CARD_KEY_IN_THE_RADIO_TOWER
	setevent EVENT_RIVAL_CHERRYGROVE_CITY
	setevent EVENT_RIVAL_AZALEA_TOWN
	setevent EVENT_RIVAL_GOLDENROD_UNDERGROUND
	setevent EVENT_AZALEA_TOWN_SLOWPOKES
	setevent EVENT_KURTS_HOUSE_SLOWPOKE
	setevent EVENT_GUIDE_GENT_VISIBLE_IN_CHERRYGROVE
	setevent EVENT_ELMS_AIDE_IN_VIOLET_POKEMON_CENTER
	setevent EVENT_COP_IN_ELMS_LAB
	setevent EVENT_RUINS_OF_ALPH_OUTSIDE_SCIENTIST
	setevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_SCIENTIST
	setevent EVENT_BOULDER_IN_ICE_PATH_1A
	setevent EVENT_BOULDER_IN_ICE_PATH_2A
	setevent EVENT_BOULDER_IN_ICE_PATH_3A
	setevent EVENT_BOULDER_IN_ICE_PATH_4A
	setevent EVENT_ROUTE_30_YOUNGSTER_JOEY
	setevent EVENT_BUG_CATCHING_CONTESTANT_1A
	setevent EVENT_BUG_CATCHING_CONTESTANT_2A
	setevent EVENT_BUG_CATCHING_CONTESTANT_3A
	setevent EVENT_BUG_CATCHING_CONTESTANT_4A
	setevent EVENT_BUG_CATCHING_CONTESTANT_5A
	setevent EVENT_BUG_CATCHING_CONTESTANT_6A
	setevent EVENT_BUG_CATCHING_CONTESTANT_7A
	setevent EVENT_BUG_CATCHING_CONTESTANT_8A
	setevent EVENT_BUG_CATCHING_CONTESTANT_9A
	setevent EVENT_BUG_CATCHING_CONTESTANT_10A
	setevent EVENT_BUG_CATCHING_CONTESTANT_1B
	setevent EVENT_BUG_CATCHING_CONTESTANT_2B
	setevent EVENT_BUG_CATCHING_CONTESTANT_3B
	setevent EVENT_BUG_CATCHING_CONTESTANT_4B
	setevent EVENT_BUG_CATCHING_CONTESTANT_5B
	setevent EVENT_BUG_CATCHING_CONTESTANT_6B
	setevent EVENT_BUG_CATCHING_CONTESTANT_7B
	setevent EVENT_BUG_CATCHING_CONTESTANT_8B
	setevent EVENT_BUG_CATCHING_CONTESTANT_9B
	setevent EVENT_BUG_CATCHING_CONTESTANT_10B
	setevent EVENT_FAST_SHIP_1F_GENTLEMAN
	setevent EVENT_FAST_SHIP_B1F_SAILOR_GENERATOR_ROOM
	setevent EVENT_FAST_SHIP_CABINS_NNW_NNE_NE_SAILOR
	setevent EVENT_LAKE_OF_RAGE_CIVILIANS
	setevent EVENT_MAHOGANY_MART_OWNERS
	setevent EVENT_TIN_TOWER_ROOF_HO_OH
	setevent EVENT_WHIRL_ISLAND_LUGIA_CHAMBER_LUGIA
	setevent EVENT_PLAYERS_HOUSE_2F_CONSOLE
	setevent EVENT_PLAYERS_HOUSE_2F_DOLL_1
	setevent EVENT_PLAYERS_HOUSE_2F_DOLL_2
	setevent EVENT_PLAYERS_HOUSE_2F_BIG_DOLL
	setevent EVENT_DECO_BED_1
	setevent EVENT_DECO_POSTER_1
	setevent EVENT_GOLDENROD_TRAIN_STATION_GENTLEMAN
	setevent EVENT_OLIVINE_GYM_JASMINE
	setevent EVENT_BLACKTHORN_CITY_GRAMPS_NOT_BLOCKING_DRAGONS_DEN
	setevent EVENT_MET_BILL
	setevent EVENT_LAKE_OF_RAGE_LANCE
	setevent EVENT_GOLDENROD_DEPT_STORE_B1F_LAYOUT_1
	setevent EVENT_GOLDENROD_UNDERGROUND_WAREHOUSE_BLOCKED_OFF
	setevent EVENT_DRAGONS_DEN_CLAIR
	setevent EVENT_RIVAL_OLIVINE_CITY
	setevent EVENT_RIVAL_VICTORY_ROAD
	setevent EVENT_RIVAL_DRAGONS_DEN
	setevent EVENT_LANCES_ROOM_OAK_AND_MARY
	setevent EVENT_FAST_SHIP_CABINS_SE_SSE_CAPTAINS_CABIN_TWIN_1
	setevent EVENT_BURNED_TOWER_B1F_BEASTS_1
	setevent EVENT_RED_IN_MT_SILVER
	setevent EVENT_FAST_SHIP_PASSENGERS_EASTBOUND
	setevent EVENT_FAST_SHIP_PASSENGERS_WESTBOUND
	setevent EVENT_OLIVINE_PORT_PASSAGE_POKEFAN_M
	setevent EVENT_KURTS_HOUSE_KURT_2
	setevent EVENT_KURTS_HOUSE_GRANDDAUGHTER_2
	setevent EVENT_RANG_CLEAR_BELL_1
	setevent EVENT_FLORIA_AT_FLOWER_SHOP
	setevent EVENT_FLORIA_AT_SUDOWOODO
	setevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_HIKER
	setevent EVENT_RUINS_OF_ALPH_OUTSIDE_TOURIST_YOUNGSTERS
	setevent EVENT_DRAGON_SHRINE_CLAIR
	setevent EVENT_BATTLE_TOWER_BATTLE_ROOM_YOUNGSTER
	setevent EVENT_PLAYERS_NEIGHBORS_HOUSE_NEIGHBOR
	setevent EVENT_AZALEA_TOWN_KURT
	setevent EVENT_AZALEA_TOWN_KURT
	setevent EVENT_ILEX_FOREST_KURT
	setevent EVENT_ROUTE_34_ILEX_FOREST_GATE_TEACHER_IN_WALKWAY
	setevent EVENT_ILEX_FOREST_LASS
	setevent EVENT_GOLDENROD_SALE_OFF
	setevent EVENT_ECRUTEAK_CITY_GRAMPS
	setevent EVENT_EUSINE_IN_BURNED_TOWER
	setevent EVENT_PLAYERS_HOUSE_MUM_2
	setevent EVENT_WISE_TRIOS_ROOM_WISE_TRIO_2
	setevent EVENT_CIANWOOD_CITY_EUSINE
	setevent EVENT_TIN_TOWER_1F_EUSINE
	setevent EVENT_TIN_TOWER_1F_WISE_TRIO_1
	setevent EVENT_TIN_TOWER_1F_WISE_TRIO_2
	setevent EVENT_SET_WHEN_FOUGHT_HO_OH
	setevent EVENT_SAW_SUICUNE_ON_ROUTE_36
	setevent EVENT_SAW_SUICUNE_ON_ROUTE_42
	setevent EVENT_SAW_SUICUNE_AT_CIANWOOD_CITY
	setevent EVENT_BATTLE_TOWER_OPEN_CIVILIANS
	setflag ENGINE_ROCKET_SIGNAL_ON_CH20
	setflag ENGINE_ROCKETS_IN_MAHOGANY
	variablesprite SPRITE_FUCHSIA_GYM_1, SPRITE_JANINE
	variablesprite SPRITE_FUCHSIA_GYM_2, SPRITE_JANINE
	variablesprite SPRITE_FUCHSIA_GYM_3, SPRITE_JANINE
	variablesprite SPRITE_FUCHSIA_GYM_4, SPRITE_JANINE
	variablesprite SPRITE_COPYCAT, SPRITE_LASS
	variablesprite SPRITE_JANINE_IMPERSONATOR, SPRITE_LASS
	variablesprite SPRITE_FAKE_DIRECTOR, SPRITE_GENTLEMAN
	setevent EVENT_FOUND_MACHINE_PART_IN_CERULEAN_GYM
	setevent EVENT_CERULEAN_GYM_ROCKET
	setevent EVENT_ROUTE_24_ROCKET
	setevent EVENT_ROUTE_25_MISTY_BOYFRIEND
	setevent EVENT_TRAINERS_IN_CERULEAN_GYM
	setevent EVENT_COPYCATS_HOUSE_2F_DOLL
	setevent EVENT_VIRIDIAN_GYM_BLUE
	setevent EVENT_MT_MOON_SQUARE_CLEFAIRY
	setevent EVENT_SAFFRON_TRAIN_STATION_POPULATION
	setevent EVENT_INDIGO_PLATEAU_POKECENTER_RIVAL
	setevent EVENT_REPENTING_ROCKETS
	setevent EVENT_ROUTE_23_FALKNER
	setevent EVENT_ROUTE_23_BUGSY
	setevent EVENT_ROUTE_23_WHITNEY
	setevent EVENT_ROUTE_23_MORTY
	setevent EVENT_ROUTE_23_CHUCK
	setevent EVENT_ROUTE_23_JASMINE
	setevent EVENT_ROUTE_23_PRYCE
	setevent EVENT_ROUTE_23_CLAIR
	setevent EVENT_VIOLET_GYM_NOCTOWL
	setevent EVENT_MAHOGANY_GYM_MAMOSWINE
	setevent EVENT_ARTICUNO_NEST_ARTICUNO
	setevent EVENT_ZAPDOS_NEST_ZAPDOS
	setevent EVENT_MOLTRES_NEST_MOLTRES
	setevent EVENT_ILEX_FOREST_PINECO
	setevent EVENT_UNION_CAVE_B2F_WOOPER
	setevent EVENT_ROUTE_45_GLIGAR
	setevent EVENT_GS_BALL_CHAMBER_GS_BALL
	setevent EVENT_FUCHSIA_GYM_WEEZING
	setevent EVENT_LYRA_IN_HER_ROOM
	setevent EVENT_LYRA_NEW_BARK_TOWN
	setevent EVENT_LYRA_ROUTE_29
	setevent EVENT_LYRA_ROUTE_34
	setevent EVENT_LYRA_ROUTE_42
	setevent EVENT_INDIGO_PLATEAU_POKECENTER_LYRA
	setevent EVENT_GOLDENROD_BIKE_SHOP_CUSTOMERS
	setevent EVENT_GIOVANNI_AT_HOME
	setevent EVENT_SEAFOAM_GYM_MAGMORTAR
	setevent EVENT_SAW_RAIKOU_ON_ROUTE_38
	setevent EVENT_SAW_RAIKOU_ON_ROUTE_44
	setevent EVENT_SAW_RAIKOU_ON_ROUTE_43
	setevent EVENT_LAKE_OF_RAGE_RAIKOU
	setevent EVENT_SAW_ENTEI_ON_ROUTE_37
	setevent EVENT_SAW_ENTEI_ON_ROUTE_30
	setevent EVENT_BURNED_TOWER_B1F_ENTEI
	setevent EVENT_MOUNT_MOON_B2F_OLD_AMBER
	setevent EVENT_MOUNT_MOON_B2F_DOME_FOSSIL
	setevent EVENT_MOUNT_MOON_B2F_HELIX_FOSSIL
	setevent EVENT_RUINS_OF_ALPH_OUTSIDE_FOSSIL_SCIENTIST
	setevent EVENT_RUINS_OF_ALPH_RESEARCH_CENTER_FOSSIL_SCIENTIST
	setevent EVENT_POWER_PLANT_ELECTRICITY
	setevent EVENT_PLAYERS_HOUSE_1F_SILVER_TROPHY
	setevent EVENT_PLAYERS_HOUSE_1F_GOLD_TROPHY
	setevent EVENT_PLAYERS_HOUSE_1F_CRYSTAL_TROPHY
	setevent EVENT_ICE_PATH_1F_LANCE
	setevent EVENT_VERMILION_SAILORS_HOUSE_SAILOR
	setevent EVENT_VERMILION_SAILORS_HOUSE_SCIENTIST
	setevent EVENT_ZAPDOS_NEST_AGATHA
	setevent EVENT_SEAFOAM_ISLANDS_B4F_LORELEI
	setevent EVENT_LORELEI_LAPRAS
	setevent EVENT_CINNABAR_MOLTRES_NEST_BLAINE
	setevent EVENT_INITIALIZED_EVENTS
	endcallback

AskNumber1MScript:
	special RandomPhoneMon
AskNumber1FScript:
	phonetext .Texts
	end

.Texts:
	table_width 3
	dba JackAskNumber1Text
	dba BeverlyAskNumber1Text
	dba HueyAskNumber1Text
	dba JackAskNumber1Text ; unused, no contact
	dba JackAskNumber1Text ; unused, no contact
	dba GavenAskNumber1Text
	dba BethAskNumber1Text
	dba JoseAskNumber1Text
	dba ReenaAskNumber1Text
	dba JoeyAskNumber1Text
	dba WadeAskNumber1Text
	dba RalphAskNumber1Text
	dba LizAskNumber1Text
	dba AnthonyAskNumber1Text
	dba ToddAskNumber1Text
	dba GinaAskNumber1Text
	dba IrwinAskNumber1Text
	dba ArnieAskNumber1Text
	dba AlanAskNumber1Text
	dba JackAskNumber1Text ; unused, no contact
	dba DanaAskNumber1Text
	dba ChadAskNumber1Text
	dba DerekAskNumber1Text
	dba TullyAskNumber1Text
	dba BrentAskNumber1Text
	dba TiffanyAskNumber1Text
	dba VanceAskNumber1Text
	dba WiltonAskNumber1Text
	dba KenjiAskNumber1Text
	dba ParryAskNumber1Text
	dba ErinAskNumber1Text
	assert_table_length NUM_PHONE_TRAINERS

AskNumber2MScript:
	special RandomPhoneMon
AskNumber2FScript:
	phonetext .Texts
	end

.Texts:
	table_width 3
	dba JackAskNumber2Text
	dba BeverlyAskNumber2Text
	dba HueyAskNumber2Text
	dba JackAskNumber2Text ; unused, no contact
	dba JackAskNumber2Text ; unused, no contact
	dba GavenAskNumber2Text
	dba BethAskNumber2Text
	dba JoseAskNumber2Text
	dba ReenaAskNumber2Text
	dba JoeyAskNumber2Text
	dba WadeAskNumber2Text
	dba RalphAskNumber2Text
	dba LizAskNumber2Text
	dba AnthonyAskNumber2Text
	dba ToddAskNumber2Text
	dba GinaAskNumber2Text
	dba IrwinAskNumber2Text
	dba ArnieAskNumber2Text
	dba AlanAskNumber2Text
	dba JackAskNumber2Text ; unused, no contact
	dba DanaAskNumber2Text
	dba ChadAskNumber2Text
	dba DerekAskNumber2Text
	dba TullyAskNumber2Text
	dba BrentAskNumber2Text
	dba TiffanyAskNumber2Text
	dba VanceAskNumber2Text
	dba WiltonAskNumber2Text
	dba KenjiAskNumber2Text
	dba ParryAskNumber2Text
	dba ErinAskNumber2Text
	assert_table_length NUM_PHONE_TRAINERS

RegisteredNumberMScript:
RegisteredNumberFScript:
	farwritetext RegisteredNumberText
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	promptbutton
	end

NumberAcceptedMScript:
NumberAcceptedFScript:
	phonetext .Texts
	waitbutton
	closetext
	end

.Texts:
	table_width 3
	dba JackNumberAcceptedText
	dba BeverlyNumberAcceptedText
	dba HueyNumberAcceptedText
	dba JackNumberAcceptedText ; unused, no contact
	dba JackNumberAcceptedText ; unused, no contact
	dba GavenNumberAcceptedText
	dba BethNumberAcceptedText
	dba JoseNumberAcceptedText
	dba ReenaNumberAcceptedText
	dba JoeyNumberAcceptedText
	dba WadeNumberAcceptedText
	dba RalphNumberAcceptedText
	dba LizNumberAcceptedText
	dba AnthonyNumberAcceptedText
	dba ToddNumberAcceptedText
	dba GinaNumberAcceptedText
	dba IrwinNumberAcceptedText
	dba ArnieNumberAcceptedText
	dba AlanNumberAcceptedText
	dba JackNumberAcceptedText ; unused, no contact
	dba DanaNumberAcceptedText
	dba ChadNumberAcceptedText
	dba DerekNumberAcceptedText
	dba TullyNumberAcceptedText
	dba BrentNumberAcceptedText
	dba TiffanyNumberAcceptedText
	dba VanceNumberAcceptedText
	dba WiltonNumberAcceptedText
	dba KenjiNumberAcceptedText
	dba ParryNumberAcceptedText
	dba ErinNumberAcceptedText
	assert_table_length NUM_PHONE_TRAINERS

NumberDeclinedMScript:
NumberDeclinedFScript:
	phonetext .Texts
	waitbutton
	closetext
	end

.Texts:
	table_width 3
	dba JackNumberDeclinedText
	dba BeverlyNumberDeclinedText
	dba HueyNumberDeclinedText
	dba JackNumberDeclinedText ; unused, no contact
	dba JackNumberDeclinedText ; unused, no contact
	dba GavenNumberDeclinedText
	dba BethNumberDeclinedText
	dba JoseNumberDeclinedText
	dba ReenaNumberDeclinedText
	dba JoeyNumberDeclinedText
	dba WadeNumberDeclinedText
	dba RalphNumberDeclinedText
	dba LizNumberDeclinedText
	dba AnthonyNumberDeclinedText
	dba ToddNumberDeclinedText
	dba GinaNumberDeclinedText
	dba IrwinNumberDeclinedText
	dba ArnieNumberDeclinedText
	dba AlanNumberDeclinedText
	dba JackNumberDeclinedText ; unused, no contact
	dba DanaNumberDeclinedText
	dba ChadNumberDeclinedText
	dba DerekNumberDeclinedText
	dba TullyNumberDeclinedText
	dba BrentNumberDeclinedText
	dba TiffanyNumberDeclinedText
	dba VanceNumberDeclinedText
	dba WiltonNumberDeclinedText
	dba KenjiNumberDeclinedText
	dba ParryNumberDeclinedText
	dba ErinNumberDeclinedText
	assert_table_length NUM_PHONE_TRAINERS

PhoneFullMScript:
PhoneFullFScript:
	phonetext .Texts
	waitbutton
	closetext
	end

.Texts:
	table_width 3
	dba JackPhoneFullText
	dba BeverlyPhoneFullText
	dba HueyPhoneFullText
	dba JackPhoneFullText ; unused, no contact
	dba JackPhoneFullText ; unused, no contact
	dba GavenPhoneFullText
	dba BethPhoneFullText
	dba JosePhoneFullText
	dba ReenaPhoneFullText
	dba JoeyPhoneFullText
	dba WadePhoneFullText
	dba RalphPhoneFullText
	dba LizPhoneFullText
	dba AnthonyPhoneFullText
	dba ToddPhoneFullText
	dba GinaPhoneFullText
	dba IrwinPhoneFullText
	dba ArniePhoneFullText
	dba AlanPhoneFullText
	dba JackPhoneFullText ; unused, no contact
	dba DanaPhoneFullText
	dba ChadPhoneFullText
	dba DerekPhoneFullText
	dba TullyPhoneFullText
	dba BrentPhoneFullText
	dba TiffanyPhoneFullText
	dba VancePhoneFullText
	dba WiltonPhoneFullText
	dba KenjiPhoneFullText
	dba ParryPhoneFullText
	dba ErinPhoneFullText
	assert_table_length NUM_PHONE_TRAINERS

RematchMScript:
RematchFScript:
	phonetext .Texts
	waitbutton
	closetext
	end

.Texts:
	table_width 3
	dba JackRematchText
	dba BethRematchText ; unused, PHONE_POKEFAN_BEVERLY never uses this
	dba HueyRematchText
	dba JackRematchText ; unused, no contact
	dba JackRematchText ; unused, no contact
	dba GavenRematchText
	dba BethRematchText
	dba JoseRematchText
	dba ReenaRematchText
	dba JoeyRematchText
	dba WadeRematchText
	dba RalphRematchText
	dba LizRematchText
	dba AnthonyRematchText
	dba ToddRematchText
	dba GinaRematchText
	dba JackRematchText ; unused, PHONE_JUGGLER_IRWIN never uses this
	dba ArnieRematchText
	dba AlanRematchText
	dba JackRematchText ; unused, no contact
	dba DanaRematchText
	dba ChadRematchText
	dba JackRematchText ; unused, PHONE_POKEFANM_DEREK never uses this
	dba TullyRematchText
	dba BrentRematchText
	dba TiffanyRematchText
	dba VanceRematchText
	dba WiltonRematchText
	dba JackRematchText ; unused, PHONE_BLACKBELT_KENJI never uses this
	dba ParryRematchText
	dba ErinRematchText
	assert_table_length NUM_PHONE_TRAINERS

GiftMScript:
	readvar VAR_CALLERID
	ifequal PHONE_BIRDKEEPER_JOSE, .Jose
	ifequal PHONE_BUG_CATCHER_WADE, .Wade
	ifequal PHONE_SCHOOLBOY_ALAN, .Alan
	ifequal PHONE_POKEFANM_DEREK, .Derek
	ifequal PHONE_FISHER_TULLY, .Tully
	ifequal PHONE_FISHER_WILTON, .Wilton
	ifequal PHONE_BLACKBELT_KENJI, .Kenji

.Jose:
	farwritetext JoseGiftText
	promptbutton
	end
.Wade:
	farwritetext WadeGiftText
	promptbutton
	end
.Alan:
	farwritetext AlanGiftText
	promptbutton
	end
.Derek:
	farwritetext DerekGiftText
	promptbutton
	end
.Tully:
	farwritetext TullyGiftText
	promptbutton
	end
.Wilton:
	farwritetext WiltonGiftText
	promptbutton
	end
.Kenji:
	farwritetext KenjiGiftText
	promptbutton
	end

PackFullMScript:
PackFullFScript:
	phonetext .Texts
	waitbutton
	closetext
	end

.Texts:
	table_width 3
	dba HueyPackFullText ; unused, PHONE_SCHOOLBOY_JACK never uses this
	dba BeverlyPackFullText
	dba HueyPackFullText
	dba HueyPackFullText ; unused, no contact
	dba HueyPackFullText ; unused, no contact
	dba HueyPackFullText ; unused, PHONE_COOLTRAINERM_GAVEN never uses this
	dba BeverlyPackFullText ; unused, PHONE_COOLTRAINERF_BETH never uses this
	dba JosePackFullText
	dba BeverlyPackFullText ; unused, PHONE_COOLTRAINERF_REENA never uses this
	dba JoeyPackFullText
	dba WadePackFullText
	dba HueyPackFullText ; unused, PHONE_FISHER_RALPH never uses this
	dba BeverlyPackFullText ; unused, PHONE_PICNICKER_LIZ never uses this
	dba HueyPackFullText ; unused, PHONE_HIKER_ANTHONY never uses this
	dba HueyPackFullText ; unused, PHONE_CAMPER_TODD never uses this
	dba GinaPackFullText
	dba HueyPackFullText ; unused, PHONE_JUGGLER_IRWIN never uses this
	dba HueyPackFullText ; unused, PHONE_BUG_CATCHER_ARNIE never uses this
	dba AlanPackFullText
	dba HueyPackFullText ; unused, no contact
	dba DanaPackFullText
	dba HueyPackFullText ; unused, PHONE_SCHOOLBOY_CHAD never uses this
	dba DerekPackFullText
	dba TullyPackFullText
	dba HueyPackFullText ; unused, PHONE_POKEMANIAC_BRENT never uses this
	dba TiffanyPackFullText
	dba VancePackFullText
	dba WiltonPackFullText
	dba KenjiPackFullText
	dba ParryPackFullText
	dba ErinPackFullText
	assert_table_length NUM_PHONE_TRAINERS

RematchGiftMScript:
	opentext
	readvar VAR_CALLERID
	ifequal PHONE_SAILOR_HUEY, .Huey
	ifequal PHONE_YOUNGSTER_JOEY, .Joey
	ifequal PHONE_BIRDKEEPER_VANCE, .Vance
	ifequal PHONE_HIKER_PARRY, .Parry

.Huey:
	farwritetext HueyRematchGiftText
	promptbutton
	end
.Joey:
	farwritetext JoeyRematchGiftText
	promptbutton
	end
.Vance:
	farwritetext VanceRematchGiftText
	promptbutton
	end
.Parry:
	farwritetext ParryRematchGiftText
	promptbutton
	end

GiftFScript:
	readvar VAR_CALLERID
	ifequal PHONE_POKEFAN_BEVERLY, .Beverly
	ifequal PHONE_PICNICKER_GINA, .Gina
	ifequal PHONE_LASS_DANA, .Dana
	ifequal PHONE_PICNICKER_TIFFANY, .Tiffany

.Beverly:
	farwritetext BeverlyGiftText
	promptbutton
	end
.Gina:
	farwritetext GinaGiftText
	promptbutton
	end
.Dana:
	farwritetext DanaGiftText
	promptbutton
	end
.Tiffany:
	farwritetext TiffanyGiftText
	promptbutton
	end

RematchGiftFScript:
	readvar VAR_CALLERID
	ifequal PHONE_PICNICKER_ERIN, .Erin

.Erin:
	opentext
	farwritetext ErinRematchGiftText
	promptbutton
	end

GymStatue1Script:
	getcurlandmarkname STRING_BUFFER_3
	opentext
	farwritetext GymStatue_CityGymText
	waitbutton
	closetext
	end

GymStatue2Script:
	getcurlandmarkname STRING_BUFFER_3
	opentext
	farwritetext GymStatue_CityGymText
	promptbutton
	farwritetext GymStatue_WinningTrainersText
	waitbutton
	closetext
	end

GymStatue3Script:
	getcurlandmarkname STRING_BUFFER_3
	opentext
	farwritetext GymStatue_CityGymText
	promptbutton
	farwritetext GymStatue_TwoWinningTrainersText
	waitbutton
	closetext
	end

ReceiveItemScript:
	waitsfx
	farwritetext ReceivedItemText
	playsound SFX_ITEM
	waitsfx
	end

ReceiveTogepiEggScript:
	waitsfx
	farwritetext ReceivedItemText
	playsound SFX_GET_EGG
	waitsfx
	end

GameCornerCoinVendorScript:
	faceplayer
	opentext
	farwritetext CoinVendor_WelcomeText
	promptbutton
	checkitem COIN_CASE
	iftrue CoinVendor_IntroScript
	farwritetext CoinVendor_NoCoinCaseText
	waitbutton
	closetext
	end

CoinVendor_IntroScript:
	farwritetext CoinVendor_IntroText

.loop
	special DisplayMoneyAndCoinBalance
	loadmenu .MenuHeader
	verticalmenu
	closewindow
	ifequal 1, .Buy50
	ifequal 2, .Buy500
	sjump .Cancel

.Buy50:
	checkcoins MAX_COINS - 50
	ifequal HAVE_MORE, .CoinCaseFull
	checkmoney YOUR_MONEY, 1000
	ifequal HAVE_LESS, .NotEnoughMoney
	givecoins 50
	takemoney YOUR_MONEY, 1000
	waitsfx
	playsound SFX_TRANSACTION
	farwritetext CoinVendor_Buy50CoinsText
	waitbutton
	sjump .loop

.Buy500:
	checkcoins MAX_COINS - 500
	ifequal HAVE_MORE, .CoinCaseFull
	checkmoney YOUR_MONEY, 10000
	ifequal HAVE_LESS, .NotEnoughMoney
	givecoins 500
	takemoney YOUR_MONEY, 10000
	waitsfx
	playsound SFX_TRANSACTION
	farwritetext CoinVendor_Buy500CoinsText
	waitbutton
	sjump .loop

.NotEnoughMoney:
	farwritetext CoinVendor_NotEnoughMoneyText
	waitbutton
	closetext
	end

.CoinCaseFull:
	farwritetext CoinVendor_CoinCaseFullText
	waitbutton
	closetext
	end

.Cancel:
	farwritetext CoinVendor_CancelText
	waitbutton
	closetext
	end

.MenuHeader:
	db MENU_BACKUP_TILES ; flags
	menu_coords 0, 4, 15, TEXTBOX_Y - 1
	dw .MenuData
	db 1 ; default option

.MenuData:
	db STATICMENU_CURSOR ; flags
	db 3 ; items
	db " 50 :  ¥1000@"
	db "500 : ¥10000@"
	db "Cancel@"

HappinessCheckScript:
	faceplayer
	opentext
	special GetFirstPokemonHappiness
	ifless 50, .Unhappy
	ifless 150, .KindaHappy
	farwritetext HappinessText3
	waitbutton
	closetext
	end

.KindaHappy:
	farwritetext HappinessText2
	waitbutton
	closetext
	end

.Unhappy:
	farwritetext HappinessText1
	waitbutton
	closetext
	end

Movement_ContestResults_WalkAfterWarp:
	step RIGHT
	step DOWN
	turn_head UP
	step_end
	
PokecenterChanseyScript:
	setmonval CHANSEY
	; fallthrough

OverworldMonScript:
; Show the picture of the species in hScriptVar while its cry plays.
	refreshscreen
	callasm ScriptVarPokepic
	cry 0
	waitbutton
	closepokepic
	closetext
	end

VendingMachineScript:
	opentext
	farwritetext VendingMachineText
.Start:
	special PlaceMoneyTopRight
	loadmenudata .MenuData
	verticalmenu
	closewindow
	if_equal $1, .FreshWater
	if_equal $2, .SodaPop
	if_equal $3, .Lemonade
	closetext
	end

.FreshWater:
	checkmoney $0, 200
	if_equal $2, .NotEnoughMoney
	giveitem FRESH_WATER
	iffalse .NotEnoughSpace
	takemoney $0, 200
	itemtotext FRESH_WATER, $0
	scall .VendItem
	random $20
	if_not_equal $0, .Start
	giveitem FRESH_WATER
	iffalse .Start
	itemtotext FRESH_WATER, $0
	jump .ExtraItem

.SodaPop:
	checkmoney $0, 300
	if_equal $2, .NotEnoughMoney
	giveitem SODA_POP
	iffalse .NotEnoughSpace
	takemoney $0, 300
	itemtotext SODA_POP, $0
	scall .VendItem
	random $20
	if_not_equal $0, .Start
	giveitem SODA_POP
	iffalse .Start
	itemtotext SODA_POP, $0
	jump .ExtraItem

.Lemonade:
	checkmoney $0, 350
	if_equal $2, .NotEnoughMoney
	giveitem LEMONADE
	iffalse .NotEnoughSpace
	takemoney $0, 350
	itemtotext LEMONADE, $0
	scall .VendItem
	random $20
	if_not_equal $0, .Start
	giveitem LEMONADE
	iffalse .Start
	itemtotext LEMONADE, $0
	jump .ExtraItem

.VendItem:
	pause 10
	playsound SFX_ENTER_DOOR
	farwritetext VendingMachineClangText
	buttonsound
	itemnotify
	end

.ExtraItem:
	pause 10
	playsound SFX_ENTER_DOOR
	farwritetext VendingMachineScoreText
	buttonsound
	itemnotify
	jump .Start

.NotEnoughMoney:
	farwritetext VendingMachineNoMoneyText
	waitbutton
	jump .Start

.NotEnoughSpace:
	farwritetext VendingMachineNoSpaceText
	waitbutton
	jump .Start

.MenuData:
	db $40 ; flags
	db 02, 00 ; start coords
	db 11, 19 ; end coords
	dw .MenuData2
	db 1 ; default option

.MenuData2:
	db $80 ; flags
	db 4 ; items
	db "Fresh Water  ¥200@"
	db "Soda Pop     ¥300@"
	db "Lemonade     ¥350@"
	db "Cancel@"
