	object_const_def
	const ELMSLAB_ELM
	const ELMSLAB_ELMS_AIDE
	const ELMSLAB_LYRA
	const ELMSLAB_POKE_BALL1
	const ELMSLAB_POKE_BALL2
	const ELMSLAB_POKE_BALL3
	const ELMSLAB_OFFICER

ElmsLab_MapScripts:
	def_scene_scripts
	scene_script ElmsLabMeetElmScene, SCENE_ELMSLAB_MEET_ELM
	scene_script ElmsLabNoop1Scene,   SCENE_ELMSLAB_CANT_LEAVE
	scene_script ElmsLabNoop2Scene,   SCENE_ELMSLAB_NOOP
	scene_script ElmsLabNoop3Scene,   SCENE_ELMSLAB_MEET_OFFICER
	scene_script ElmsLabNoop4Scene,   SCENE_ELMSLAB_UNUSED
	scene_script ElmsLabNoop5Scene,   SCENE_ELMSLAB_AIDE_GIVES_POTION
	scene_const SCENE_ELMSLAB_LYRA_BATTLE

	def_callbacks
	callback MAPCALLBACK_OBJECTS, ElmsLabMoveElmCallback

ElmsLabMeetElmScene:
	sdefer ElmsLabWalkUpToElmScript
ElmsLabNoop1Scene:
	; fallthrough
ElmsLabNoop2Scene:
	; fallthrough
ElmsLabNoop3Scene:
	; fallthrough
ElmsLabNoop4Scene:
	; fallthrough
ElmsLabNoop5Scene:
	end

ElmsLabMoveElmCallback:
	checkscene
	iftrue .Skip ; not SCENE_ELMSLAB_MEET_ELM
	moveobject ELMSLAB_ELM, 3, 4
.Skip:
	endcallback

ElmsLabWalkUpToElmScript:
	follow PLAYER, ELMSLAB_LYRA
	applymovement PLAYER, ElmsLab_WalkUpToElmMovement
	stopfollow
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 15
	turnobject ELMSLAB_ELM, RIGHT
	opentext
	writetext ElmText_Intro
.MustSayYes:
	yesorno
	iftrue .ElmGetsEmail
	writetext ElmText_Refused
	sjump .MustSayYes

.ElmGetsEmail:
	writetext ElmText_Accepted
	promptbutton
	writetext ElmText_ResearchAmbitions
	waitbutton
	closetext
	playsound SFX_GLASS_TING
	pause 30
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 10
	turnobject ELMSLAB_ELM, DOWN
	opentext
	writetext ElmText_GotAnEmail
	waitbutton
	turnobject ELMSLAB_ELM, RIGHT
	writetext ElmText_MissionFromMrPokemon
	waitbutton
	closetext
	applymovement ELMSLAB_ELM, ElmsLab_ElmToDefaultPositionMovement1
	turnobject PLAYER, UP
	applymovement ELMSLAB_ELM, ElmsLab_ElmToDefaultPositionMovement2
	turnobject PLAYER, RIGHT
	opentext
	writetext ElmText_ChooseAPokemon
	waitbutton
	setscene SCENE_ELMSLAB_CANT_LEAVE
	closetext
	end

ProfElmScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_SS_TICKET_FROM_ELM
	iftrue ElmCheckMasterBall
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue ElmGiveTicketScript
ElmCheckMasterBall:
	checkevent EVENT_GOT_MASTER_BALL_FROM_ELM
	iftrue ElmCheckLuckyEgg
	checkflag ENGINE_RISINGBADGE
	iftrue ElmGiveMasterBallScript
ElmCheckLuckyEgg:
	checkevent EVENT_GOT_LUCKY_EGG_FROM_ELM
	iftrue ElmScript_CallYou
	checkevent EVENT_SHOWED_TOGEPI_TO_ELM
	iftrue ElmGiveLuckyEggScript
	checkevent EVENT_TOLD_ELM_ABOUT_TOGEPI_OVER_THE_PHONE
	iffalse ElmCheckTogepiEgg
	setmonval TOGEPI
	special FindPartyMonThatSpeciesYourTrainerID
	iftrue ShowElmTogepiScript
	setmonval TOGETIC
	special FindPartyMonThatSpeciesYourTrainerID
	iftrue ShowElmTogepiScript
	setmonval TOGEKISS
	special FindPartyMonThatSpeciesYourTrainerID
	iftrue ShowElmTogepiScript
	writetextend ElmThoughtEggHatchedText

ElmEggHatchedScript:
	setmonval TOGEPI
	special FindPartyMonThatSpeciesYourTrainerID
	iftrue ShowElmTogepiScript
	setmonval TOGETIC
	special FindPartyMonThatSpeciesYourTrainerID
	iftrue ShowElmTogepiScript
	sjump ElmCheckGotEggAgain

ElmCheckTogepiEgg:
	checkevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE
	iffalse ElmCheckGotEggAgain
	checkevent EVENT_TOGEPI_HATCHED
	iftrue ElmEggHatchedScript
ElmCheckGotEggAgain:
	checkevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE ; why are we checking it again?
	iftrue ElmWaitingEggHatchScript
	checkflag ENGINE_ZEPHYRBADGE
	iftrue ElmAideHasEggScript
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue ElmStudyingEggScript
	checkevent EVENT_GOT_MYSTERY_EGG_FROM_MR_POKEMON
	iftrue ElmAfterTheftScript
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue ElmDescribesMrPokemonScript
	writetextend ElmText_LetYourMonBattleIt

LabTryToLeaveScript:
	turnobject ELMSLAB_ELM, DOWN
	opentext
	writetext LabWhereGoingText
	waitbutton
	closetext
	applymovement PLAYER, ElmsLab_CantLeaveMovement
	end

CyndaquilPokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue LookAtElmPokeBallScript
	turnobject ELMSLAB_ELM, DOWN
	refreshscreen
	scall RollStarterShininessScript
	checkevent EVENT_STARTER_CYNDAQUIL_IS_SHINY
	callasm SetGiftShininess
	pokepic CYNDAQUIL
	cry CYNDAQUIL
	waitbutton
	closepokepic
	opentext
	writetext TakeCyndaquilText
	yesorno
	iffalse DidntChooseStarterScript
	disappear ELMSLAB_POKE_BALL1
	setevent EVENT_GOT_CYNDAQUIL_FROM_ELM
	writetext ChoseStarterText
	promptbutton
	waitsfx
	getmonname STRING_BUFFER_3, CYNDAQUIL
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	checkevent EVENT_STARTER_CYNDAQUIL_IS_SHINY
	callasm SetGiftShininess
	givepoke CYNDAQUIL, 5, ORAN_BERRY
	writetext LyraChoosesStarterText
	waitbutton
	closetext
	callasm ShowStarterFollower
	applymovement ELMSLAB_LYRA, LyraPicksChikoritaMovement
	pause 15
	disappear ELMSLAB_POKE_BALL3
	opentext
	writetext LyraReceivedChikoritaText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	writetext LyraNicknamedChikoritaText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraAfterChikoritaMovement
	readvar VAR_FACING
	ifequal RIGHT, ElmDirectionsScript
	applymovement PLAYER, AfterCyndaquilMovement
	sjump ElmDirectionsScript

TotodilePokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue LookAtElmPokeBallScript
	turnobject ELMSLAB_ELM, DOWN
	refreshscreen
	scall RollStarterShininessScript
	checkevent EVENT_STARTER_TOTODILE_IS_SHINY
	callasm SetGiftShininess
	pokepic TOTODILE
	cry TOTODILE
	waitbutton
	closepokepic
	opentext
	writetext TakeTotodileText
	yesorno
	iffalse DidntChooseStarterScript
	disappear ELMSLAB_POKE_BALL2
	setevent EVENT_GOT_TOTODILE_FROM_ELM
	writetext ChoseStarterText
	promptbutton
	waitsfx
	getmonname STRING_BUFFER_3, TOTODILE
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	checkevent EVENT_STARTER_TOTODILE_IS_SHINY
	callasm SetGiftShininess
	givepoke TOTODILE, 5, ORAN_BERRY
	writetext LyraChoosesStarterText
	waitbutton
	closetext
	callasm ShowStarterFollower
	applymovement ELMSLAB_LYRA, LyraPicksCyndaquilMovement
	pause 15
	disappear ELMSLAB_POKE_BALL1
	opentext
	writetext LyraReceivedCyndaquilText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	writetext LyraNicknamedCyndaquilText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraAfterCyndaquilMovement
	applymovement PLAYER, AfterTotodileMovement
	sjump ElmDirectionsScript

ChikoritaPokeBallScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue LookAtElmPokeBallScript
	turnobject ELMSLAB_ELM, DOWN
	refreshscreen
	scall RollStarterShininessScript
	checkevent EVENT_STARTER_CHIKORITA_IS_SHINY
	callasm SetGiftShininess
	pokepic CHIKORITA
	cry CHIKORITA
	waitbutton
	closepokepic
	opentext
	writetext TakeChikoritaText
	yesorno
	iffalse DidntChooseStarterScript
	disappear ELMSLAB_POKE_BALL3
	setevent EVENT_GOT_CHIKORITA_FROM_ELM
	writetext ChoseStarterText
	promptbutton
	waitsfx
	getmonname STRING_BUFFER_3, CHIKORITA
	writetext ReceivedStarterText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	checkevent EVENT_STARTER_CHIKORITA_IS_SHINY
	callasm SetGiftShininess
	givepoke CHIKORITA, 5, ORAN_BERRY
	writetext LyraChoosesStarterText
	waitbutton
	closetext
	callasm ShowStarterFollower
	applymovement ELMSLAB_LYRA, LyraPicksTotodileMovement
	pause 15
	disappear ELMSLAB_POKE_BALL2
	opentext
	writetext LyraReceivedTotodileText
	playsound SFX_CAUGHT_MON
	waitsfx
	promptbutton
	writetext LyraNicknamedTotodileText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraAfterTotodileMovement
	applymovement PLAYER, AfterChikoritaMovement
	sjump ElmDirectionsScript

RollStarterShininessScript:
; Roll once, so that looking again can't change the result.
	checkevent EVENT_ROLLED_STARTER_SHININESS
	iftrue .done
	setevent EVENT_ROLLED_STARTER_SHININESS
	callasm RollGiftShininess
	iffalse .totodile
	setevent EVENT_STARTER_CYNDAQUIL_IS_SHINY
.totodile
	callasm RollGiftShininess
	iffalse .chikorita
	setevent EVENT_STARTER_TOTODILE_IS_SHINY
.chikorita
	callasm RollGiftShininess
	iffalse .done
	setevent EVENT_STARTER_CHIKORITA_IS_SHINY
.done
	end

DidntChooseStarterScript:
	writetextend DidntChooseStarterText

ElmDirectionsScript:
	turnobject PLAYER, UP
	opentext
	writetext ElmDirectionsText1
	waitbutton
	closetext
	addcellnum PHONE_ELM
	opentext
	writetext GotElmsNumberText
	playsound SFX_REGISTER_PHONE_NUMBER
	waitsfx
	waitbutton
	closetext
	turnobject ELMSLAB_ELM, LEFT
	opentext
	writetext ElmDirectionsText2
	waitbutton
	closetext
	turnobject ELMSLAB_ELM, DOWN
	opentext
	writetext ElmDirectionsText3
	waitbutton
	closetext
	setevent EVENT_GOT_A_POKEMON_FROM_ELM
	setevent EVENT_RIVAL_CHERRYGROVE_CITY
	setscene SCENE_ELMSLAB_LYRA_BATTLE
	setmapscene NEW_BARK_TOWN, SCENE_NEWBARKTOWN_NOOP
	end

ElmDescribesMrPokemonScript:
	writetextend ElmDescribesMrPokemonText

LookAtElmPokeBallScript:
	opentext
	writetextend ElmPokeBallText

ElmsLabHealingMachine:
	opentext
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iftrue .CanHeal
	writetextend ElmsLabHealingMachineText1

.CanHeal:
	writetext ElmsLabHealingMachineText2
	yesorno
	iftrue ElmsLabHealingMachine_HealParty
	closetext
	end

ElmsLabHealingMachine_HealParty:
	callasm RecallPartyFollower
	special HealParty
	special SaveMusic
	playmusic MUSIC_NONE
	setval HEALMACHINE_ELMS_LAB
	special HealMachineAnim
	pause 30
	special RestoreMusic
	callasm ReleasePartyFollower
	closetext
	end

ElmAfterTheftDoneScript:
	waitbutton
	closetext
	end

ElmAfterTheftScript:
	writetext ElmAfterTheftText1
	checkitem MYSTERY_EGG
	iffalse ElmAfterTheftDoneScript
	promptbutton
	writetext ElmAfterTheftText2
	waitbutton
	takeitem MYSTERY_EGG
	scall ElmJumpBackScript1
	writetext ElmAfterTheftText3
	waitbutton
	scall ElmJumpBackScript2
	writetext ElmAfterTheftText4
	promptbutton
	writetext ElmAfterTheftText5
	promptbutton
	setevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	clearevent EVENT_LYRA_ROUTE_29
	setmapscene ROUTE_29, SCENE_ROUTE29_CATCH_TUTORIAL
	clearevent EVENT_ROUTE_30_YOUNGSTER_JOEY
	setevent EVENT_ROUTE_30_BATTLE
	writetext ElmAfterTheftText6
	waitbutton
	closetext
	scall ElmUpgradesPokedexScript
	opentext
	writetext ElmHereYouGoText
	promptbutton
	writetext ElmsLab_GetMovedexText
	playsound SFX_ITEM
	waitsfx
	setflag ENGINE_MOVEDEX
	promptbutton
	writetextend ElmMovedexText

ElmUpgradesPokedexScript:
; Elm takes the Pokedex to his desk, walking around the player, and back.
	readvar VAR_FACING
	ifequal RIGHT, .PlayerOnLeft
	ifequal LEFT, .PlayerOnRight
	ifequal DOWN, .PlayerAbove
	applymovement ELMSLAB_ELM, ElmsLab_ElmToDeskMovement1
	turnobject PLAYER, LEFT
	scall .UseDesk
	applymovement ELMSLAB_ELM, ElmsLab_ElmFromDeskMovement1
	turnobject PLAYER, UP
	turnobject ELMSLAB_ELM, DOWN
	end

.PlayerOnLeft:
	applymovement ELMSLAB_ELM, ElmsLab_ElmToDeskMovement2
	turnobject PLAYER, DOWN
	scall .UseDesk
	applymovement ELMSLAB_ELM, ElmsLab_ElmFromDeskMovement2
	turnobject PLAYER, RIGHT
	turnobject ELMSLAB_ELM, LEFT
	end

.PlayerAbove:
	applymovement ELMSLAB_ELM, ElmsLab_ElmToDeskMovement1
	turnobject PLAYER, LEFT
	scall .UseDesk
	applymovement ELMSLAB_ELM, ElmsLab_ElmFromDeskMovement1
	turnobject PLAYER, DOWN
	turnobject ELMSLAB_ELM, UP
	end

.PlayerOnRight:
	applymovement ELMSLAB_ELM, ElmsLab_ElmToDeskMovement1
	scall .UseDesk
	applymovement ELMSLAB_ELM, ElmsLab_ElmFromDeskMovement1
	end ; already facing right

.UseDesk:
	pause 15
	playsound SFX_TWO_PC_BEEPS
	waitsfx
	pause 15
	playsound SFX_2_BOOPS
	waitsfx
	pause 15
	playsound SFX_CHOOSE_PC_OPTION
	waitsfx
	pause 15
	end

ElmStudyingEggScript:
	writetextend ElmStudyingEggText

ElmAideHasEggScript:
	writetextend ElmAideHasEggText

ElmWaitingEggHatchScript:
	writetextend ElmWaitingEggHatchText

ShowElmTogepiScript:
	writetext ShowElmTogepiText1
	waitbutton
	closetext
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 15
	setevent EVENT_SHOWED_TOGEPI_TO_ELM
	opentext
	writetext ShowElmTogepiText2
	promptbutton
	writetext ShowElmTogepiText3
	promptbutton
ElmGiveLuckyEggScript:
	writetext ElmGiveLuckyEggText1
	promptbutton
	verbosegiveitem LUCKY_EGG
	iffalse ElmScript_NoRoomForLuckyEgg
	setevent EVENT_GOT_LUCKY_EGG_FROM_ELM	
	writetextend ElmGiveLuckyEggText2

ElmScript_CallYou:
	writetext ElmText_CallYou
	waitbutton
ElmScript_NoRoomForLuckyEgg:
	closetext
	end

ElmGiveMasterBallScript:
	writetext ElmGiveMasterBallText1
	promptbutton
	verbosegiveitem MASTER_BALL
	iffalse .notdone
	setevent EVENT_GOT_MASTER_BALL_FROM_ELM
	writetext ElmGiveMasterBallText2
	waitbutton
.notdone
	closetext
	end

ElmGiveTicketScript:
	writetext ElmGiveTicketText1
	promptbutton
	writetext ElmGiveTicketText2
	waitbutton
	closetext
	showemote EMOTE_SHOCK, ELMSLAB_ELM, 15
	special FadeOutMusic
	pause 10
	readvar VAR_FACING
	ifequal UP, .Shortest
	ifequal DOWN, .Longest
	disappear ELMSLAB_LYRA
	moveobject ELMSLAB_LYRA, 4, 7
	scall .LyraEntryShort
	scall .LyraAnnouncesGymChallenge
	turnobject PLAYER, RIGHT
	sjump .Continue

.Longest
	disappear ELMSLAB_LYRA
	moveobject ELMSLAB_LYRA, 4, 6
	appear ELMSLAB_LYRA
	applymovement ELMSLAB_LYRA, LyraRunsInMoreMovement
	turnobject ELMSLAB_ELM, UP
	turnobject ELMSLAB_LYRA, RIGHT
	turnobject PLAYER, LEFT
	scall .LyraAnnouncesGymChallenge
	turnobject PLAYER, DOWN
	sjump .Continue

.Shortest
	disappear ELMSLAB_LYRA
	moveobject ELMSLAB_LYRA, 5, 8
	scall .LyraEntryShort
	scall .LyraAnnouncesGymChallenge
	turnobject PLAYER, UP

.Continue
	faceplayer
	playmusic MUSIC_PROF_ELM
	opentext
	writetext ElmAfterTicketText
	promptbutton
	closetext
	setevent EVENT_LYRA_IN_HER_ROOM
	setevent EVENT_GOT_SS_TICKET_FROM_ELM
	end

.LyraAnnouncesGymChallenge
	playmusic MUSIC_LYRA_ENCOUNTER
	opentext
	writetext LyraAnnouncesGymChallengeText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraLeavesMovement
	disappear ELMSLAB_LYRA
	pause 10
	end

.LyraEntryShort
	appear ELMSLAB_LYRA
	applymovement ELMSLAB_LYRA, LyraRunsInMovement
	turnobject ELMSLAB_ELM, DOWN
	turnobject ELMSLAB_LYRA, UP
	turnobject PLAYER, DOWN
	end

ElmJumpBackScript1:
	closetext
	readvar VAR_FACING
	ifequal DOWN, ElmJumpDownScript
	ifequal UP, ElmJumpUpScript
	ifequal LEFT, ElmJumpLeftScript
	ifequal RIGHT, ElmJumpRightScript
	end

ElmJumpBackScript2:
	closetext
	readvar VAR_FACING
	ifequal DOWN, ElmJumpUpScript
	ifequal UP, ElmJumpDownScript
	ifequal LEFT, ElmJumpRightScript
	ifequal RIGHT, ElmJumpLeftScript
	end

ElmJumpUpScript:
	applymovement ELMSLAB_ELM, ElmJumpUpMovement
	opentext
	end

ElmJumpDownScript:
	applymovement ELMSLAB_ELM, ElmJumpDownMovement
	opentext
	end

ElmJumpLeftScript:
	applymovement ELMSLAB_ELM, ElmJumpLeftMovement
	opentext
	end

ElmJumpRightScript:
	applymovement ELMSLAB_ELM, ElmJumpRightMovement
	opentext
	end

LyraBattleScript:
	turnobject ELMSLAB_LYRA, DOWN
	playmusic MUSIC_LYRA_ENCOUNTER
	opentext
	writetext ElmsLabLyraPlayerWaitText
	waitbutton
	closetext
	turnobject PLAYER, UP
	opentext
	writetext ElmsLabLyraChallengeText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraBattleMovement
	turnobject PLAYER, RIGHT
	winlosstext ElmsLabLyraWinText, ElmsLabLyraLossText
	setlasttalked ELMSLAB_LYRA
	checkevent EVENT_GOT_TOTODILE_FROM_ELM
	iftrue .Totodile
	checkevent EVENT_GOT_CHIKORITA_FROM_ELM
	iftrue .Chikorita
	loadtrainer LYRA1, LYRA1_1_CHIKORITA
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	special DeleteSavedMusic
	playmusic MUSIC_LYRA_DEPARTURE
	iftrue .AfterYourDefeat
	sjump .AfterVictorious

.Totodile:
	loadtrainer LYRA1, LYRA1_1_CYNDAQUIL
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	special DeleteSavedMusic
	playmusic MUSIC_LYRA_DEPARTURE
	iftrue .AfterVictorious
	sjump .AfterYourDefeat

.Chikorita:
	loadtrainer LYRA1, LYRA1_1_TOTODILE
	loadvar VAR_BATTLETYPE, BATTLETYPE_CANLOSE
	startbattle
	dontrestartmapmusic
	reloadmap
	special DeleteSavedMusic
	playmusic MUSIC_LYRA_DEPARTURE
	iftrue .AfterVictorious
	sjump .AfterYourDefeat

.AfterVictorious:
	opentext
	writetext ElmsLabLyraText_YouWon
	waitbutton
	sjump .FinishLyra

.AfterYourDefeat:
	opentext
	writetext ElmsLabLyraText_YouLost
	waitbutton
.FinishLyra:
	turnobject ELMSLAB_LYRA, UP
	writetext ElmsLabLyraThankYouText
	waitbutton
	turnobject ELMSLAB_LYRA, LEFT
	writetext ElmsLabLyraSeeYouText
	waitbutton
	closetext
	turnobject PLAYER, DOWN
	applymovement ELMSLAB_LYRA, LyraLeavesMovement
	disappear ELMSLAB_LYRA
	setscene SCENE_ELMSLAB_AIDE_GIVES_POTION
	special HealParty
	playmapmusic
	end

AideScript_WalkPotion1:
	applymovement ELMSLAB_ELMS_AIDE, AideWalksRight1
	turnobject PLAYER, DOWN
	scall AideScript_GivePotion
	applymovement ELMSLAB_ELMS_AIDE, AideWalksLeft1
	end

AideScript_WalkPotion2:
	applymovement ELMSLAB_ELMS_AIDE, AideWalksRight2
	turnobject PLAYER, DOWN
	scall AideScript_GivePotion
	applymovement ELMSLAB_ELMS_AIDE, AideWalksLeft2
	end

AideScript_GivePotion:
	opentext
	writetext AideText_GiveYouPotion
	promptbutton
	verbosegiveitem POTION
	setscene SCENE_ELMSLAB_NOOP
	writetextend AideText_AlwaysBusy

ElmsAideScript:
	faceplayer
	opentext
	checkevent EVENT_GOT_TOGEPI_EGG_FROM_ELMS_AIDE
	iftrue AideScript_AfterTheft
	checkevent EVENT_GAVE_MYSTERY_EGG_TO_ELM
	iftrue AideScript_EggText
	checkevent EVENT_GOT_MYSTERY_EGG_FROM_MR_POKEMON
	iftrue AideScript_TheftTestimony
	writetextend AideText_AlwaysBusy

AideScript_TheftTestimony:
	writetextend AideText_TheftTestimony

AideScript_EggText:
	writetextend AideText_EggText

AideScript_AfterTheft:
	writetextend AideText_AfterTheft

MeetCopScript2:
	applymovement PLAYER, MeetCopScript2_StepLeft

MeetCopScript:
	applymovement PLAYER, MeetCopScript_WalkUp
CopScript:
	turnobject ELMSLAB_OFFICER, LEFT
	opentext
	writetext ElmsLabOfficerText1
	waitbutton
	closetext
	disappear ELMSLAB_LYRA
	moveobject ELMSLAB_LYRA, 5, 8
	appear ELMSLAB_LYRA
	applymovement ELMSLAB_LYRA, LyraRunsInMovement
	turnobject ELMSLAB_OFFICER, DOWN
	opentext
	writetext ElmsLabLyraTheftInnocentText
	promptbutton
	pause 10
	turnobject ELMSLAB_OFFICER, LEFT
	opentext
	writetext ElmsLabOfficerText2
	promptbutton
	special NameRival
	writetext ElmsLabOfficerText3
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraStepsAsideMovement
	applymovement ELMSLAB_OFFICER, OfficerLeavesMovement
	disappear ELMSLAB_OFFICER
	pause 10
	turnobject ELMSLAB_LYRA, UP
	turnobject PLAYER, DOWN
	opentext
	writetext ElmsLabLyraTheftGoodbyeText
	waitbutton
	closetext
	applymovement ELMSLAB_LYRA, LyraLeavesMovement
	disappear ELMSLAB_LYRA
	setscene SCENE_ELMSLAB_NOOP
	pause 10
	applymovement PLAYER, MeetCopScript_GiveEgg
	opentext
	sjump ElmAfterTheftScript

ElmsLabLyraScript:
	checkevent EVENT_GOT_A_POKEMON_FROM_ELM
	iffalse .WhichPokemon
	jumptextfaceplayer ElmsLabLyraGoodChoiceText

.WhichPokemon
	jumptextfaceplayer ElmsLabLyraWhichPokemonText

ElmsLabWindow:
	opentext
	checkflag ENGINE_FLYPOINT_VIOLET
	iftrue .Normal
	checkevent EVENT_ELM_CALLED_ABOUT_STOLEN_POKEMON
	iftrue .BreakIn
	sjump .Normal

.BreakIn:
	writetextend ElmsLabWindowText2

.Normal:
	writetextend ElmsLabWindowText1

ElmsLabTravelTip1:
	jumptext ElmsLabTravelTip1Text

ElmsLabTravelTip2:
	jumptext ElmsLabTravelTip2Text

ElmsLabTravelTip3:
	jumptext ElmsLabTravelTip3Text

ElmsLabTravelTip4:
	jumptext ElmsLabTravelTip4Text

ElmsLabTrashcan:
	jumptext ElmsLabTrashcanText

ElmsLabPC:
	jumptext ElmsLabPCText

ElmsLabBookshelf:
	jumpstd DifficultBookshelfScript

ElmsLab_WalkUpToElmMovement:
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	step UP
	turn_head LEFT
	step_end

LyraPicksChikoritaMovement:
	step RIGHT
LyraPicksTotodileMovement:
	step RIGHT
LyraPicksCyndaquilMovement:
	step RIGHT
	step RIGHT
	step UP
	step_end

LyraAfterChikoritaMovement:
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	turn_head_up
	step_end

LyraAfterTotodileMovement:
	step DOWN
	step LEFT
	step LEFT
	turn_head_up
	step_end

LyraAfterCyndaquilMovement:
	step DOWN
	step LEFT
	turn_head_up
	step_end

LyraBattleMovement:
	step DOWN
	turn_head_left
	step_end

LyraLeavesMovement:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end
	
LyraRunsInMoreMovement:
	step UP
LyraRunsInMovement:
	step UP
	step UP
	step UP
	step UP
	step_end

LyraStepsAsideMovement:
	step LEFT
	turn_head RIGHT
	step_end

ElmsLab_CantLeaveMovement:
	step UP
	step_end

MeetCopScript2_StepLeft:
	step LEFT
	step_end

MeetCopScript_WalkUp:
	step UP
	step UP
	turn_head RIGHT
	step_end

MeetCopScript_GiveEgg:
	step RIGHT
	turn_head UP
	step_end

OfficerLeavesMovement:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step_end

AideWalksRight1:
	step RIGHT
	step RIGHT
	turn_head UP
	step_end

AideWalksRight2:
	step RIGHT
	step RIGHT
	step RIGHT
	turn_head UP
	step_end

AideWalksLeft1:
	step LEFT
	step LEFT
	turn_head DOWN
	step_end

AideWalksLeft2:
	step LEFT
	step LEFT
	step LEFT
	turn_head DOWN
	step_end

ElmJumpUpMovement:
	fix_facing
	big_step UP
	remove_fixed_facing
	step_end

ElmJumpDownMovement:
	fix_facing
	big_step DOWN
	remove_fixed_facing
	step_end

ElmJumpLeftMovement:
	fix_facing
	big_step LEFT
	remove_fixed_facing
	step_end

ElmJumpRightMovement:
	fix_facing
	big_step RIGHT
	remove_fixed_facing
	step_end

ElmsLab_ElmToDefaultPositionMovement1:
	step UP
	step_end

ElmsLab_ElmToDefaultPositionMovement2:
	step RIGHT
	step RIGHT
	step UP
	turn_head DOWN
	step_end

ElmsLab_ElmToDeskMovement1:
	step LEFT
	step DOWN
	step DOWN
	step LEFT
	turn_head DOWN
	step_end

ElmsLab_ElmToDeskMovement2:
	step DOWN
	step DOWN
	step LEFT
	step LEFT
	turn_head DOWN
	step_end

ElmsLab_ElmFromDeskMovement1:
	step RIGHT
	step UP
	step UP
	step RIGHT
	step_end

ElmsLab_ElmFromDeskMovement2:
	step RIGHT
	step RIGHT
	step UP
	step UP
	step_end
AfterCyndaquilMovement:
	step LEFT
	step UP
	turn_head UP
	step_end

AfterTotodileMovement:
	step LEFT
	step LEFT
	step UP
	turn_head UP
	step_end

AfterChikoritaMovement:
	step LEFT
	step LEFT
	step LEFT
	step UP
	turn_head UP
	step_end

ElmText_Intro:
	ntag " Elm "
	text "<PLAY_G>!"
	line "There you are!"
	
	para "Hello to you too,"
	line "Lyra."

	para "I needed to ask"
	line "you both a favor."

	para "You see…"

	para "I'm writing a"
	line "paper that I want"
	cont "to present at a"
	cont "conference."

	para "But there are some"
	line "things I don't"
	cont "quite understand"
	cont "yet."

	para "So!"

	para "I'd like you both"
	line "to raise a #mon"
	cont "that I recently"
	cont "caught."
	done

ElmText_Accepted:
	ntag " Elm "
	text "Thanks, <PLAY_G>!"

	para "You're a great"
	line "help!"
	done

ElmText_Refused:
	ntag " Elm "
	text "But… Please, I"
	line "need your help!"
	done

ElmText_ResearchAmbitions:
	ntag " Elm "
	text "When I announce my"
	line "findings, I'm sure"
	cont "we'll delve a bit"
	cont "deeper into the"
	cont "many mysteries of"
	cont "#mon."

	para "You can count on"
	line "it!"
	done

ElmText_GotAnEmail:
	ntag " Elm "
	text "Oh, hey! I got an"
	line "e-mail!"

	para "<……><……><……>"
	line "Hm… Uh-huh…"

	para "Okay…"
	done

ElmText_MissionFromMrPokemon:
	ntag " Elm "
	text "Hey, listen."

	para "I have an acquain-"
	line "tance called Mr."
	cont "#mon."

	para "He keeps finding"
	line "weird things and"
	cont "raving about his"
	cont "discoveries."

	para "Anyway, I just got"
	line "an e-mail from him"
	cont "saying that this"
	cont "time it's real."

	para "It's probably ano-"
	line "ther #mon Egg,"
	cont "but we're still"
	cont "so busy with our"
	cont "#mon research…"

	para "Wait!"

	para "I know!"

	para "<PLAY_G>, can you"
	line "go in our place?"
	done

ElmText_ChooseAPokemon:
	ntag " Elm "
	text "I want you to"
	line "raise one of the"
	cont "#mon contained"
	cont "in these Balls."

	para "You'll be that"
	line "#mon's first"
	cont "partner, <PLAY_G>!"

	para "Go on. Pick one!"
	done

ElmText_LetYourMonBattleIt:
	ntag " Elm "
	text "If a wild #mon"
	line "appears, let your"
	cont "#mon battle it!"
	done

LabWhereGoingText:
	ntag " Elm "
	text "Wait! Where are"
	line "you going?"
	done

TakeCyndaquilText:
	ntag " Elm "
	text "You'll take"
	line "Cyndaquil, the"
	cont "fire #mon?"
	done

TakeTotodileText:
	ntag " Elm "
	text "Do you want"
	line "Totodile, the"
	cont "water #mon?"
	done

TakeChikoritaText:
	ntag " Elm "
	text "So, you like"
	line "Chikorita, the"
	cont "grass #mon?"
	done

DidntChooseStarterText:
	ntag " Elm "
	text "Think it over"
	line "carefully."

	para "Your partner is"
	line "important."
	done

ChoseStarterText:
	ntag " Elm "
	text "I think that's a"
	line "great #mon too!"
	done

ReceivedStarterText:
	text "<PLAYER> received"
	line "@"
	text_ram wStringBuffer3
	text "!"
	done

ElmDirectionsText1:
	ntag " Elm "
	text "Mr.#mon lives a"
	line "little bit beyond"
	cont "Cherrygrove, the"
	cont "next city over."

	para "It's almost a"
	line "direct route"
	cont "there, so you"
	cont "can't miss it."

	para "But just in case,"
	line "here's my phone"
	cont "number. Call me if"
	cont "anything comes up!"
	done

ElmDirectionsText2:
	ntag " Elm "
	text "If your #mon is"
	line "hurt, you should"
	cont "heal it with this"
	cont "machine."

	para "Feel free to use"
	line "it anytime."
	done

ElmDirectionsText3:
	ntag " Elm "
	text "<PLAY_G>, I'm"
	line "counting on you!"
	done

GotElmsNumberText:
	text "<PLAYER> got Elm's"
	line "phone number."
	done

ElmDescribesMrPokemonText:
	ntag " Elm "
	text "Mr.#mon goes"
	line "everywhere and"
	cont "finds rarities."

	para "Too bad they're"
	line "just rare and"
	cont "not very useful…"
	done

ElmPokeBallText:
	text "It contains a"
	line "#mon caught by"
	cont "Prof.Elm."
	done

ElmsLabHealingMachineText1:
	text "I wonder what this"
	line "does?"
	done

ElmsLabHealingMachineText2:
	text "Would you like to"
	line "heal your #mon?"
	done

ElmAfterTheftText1:
	ntag " Elm "
	text "<PLAY_G>, this"
	line "is terrible…"

	para "Oh, yes, what was"
	line "Mr.#mon's big"
	cont "discovery?"
	done

ElmAfterTheftText2:
	text "<PLAYER> handed"
	line "the Mystery Egg to"
	cont "Prof.Elm."
	done

ElmAfterTheftText3:
	ntag " Elm "
	text "This?"
	done

ElmAfterTheftText4:
	ntag " Elm "
	text "But… This is just"
	line "a #mon Egg?"

	para "This Egg may be"
	line "something I've"
	cont "never seen…"
	
	para "Still, it's just"
	line "an Egg."
	
	para "Mr.#mon is"
	line "always fascinated"
	cont "by Eggs."
	
	para "Well, since he"
	line "gave it to us,"
	cont "we might as well"
	cont "find out what"
	cont "secret it holds."
	
	para "I'll keep it for a"
	line "while to find out"
	cont "about the Egg."
	done

ElmAfterTheftText5:
	ntag " Elm "
	text "What?!?"

	para "Prof.Oak gave you"
	line "a #dex?"

	para "<PLAY_G>, is that"
	line "true? Th-that's"
	cont "incredible!"

	para "He is superb at"
	line "seeing the poten-"
	cont "tial of people as"
	cont "trainers."

	para "Wow, <PLAY_G>. You"
	line "may have what it"
	cont "takes to become"
	cont "the Champion."

	para "You seem to be"
	line "getting on great"
	cont "with #mon too."

	para "You should take"
	line "the #mon Gym"
	cont "challenge."

	para "The closest Gym"
	line "would be the one"
	cont "in Violet City."
	done

ElmAfterTheftText6:
	ntag " Elm "
	text "…<PLAY_G>. The"
	line "road to the"
	cont "championship will"
	cont "be a long one."

	para "Maybe this could"
	line "help? I've been"
	cont "developing it with"
	cont "Lyra."

	para "Maybe you could"
	line "help us complete"
	cont "it, too?"

	para "Can I see your"
	line "#dex?"
	done

ElmHereYouGoText:
	ntag " Elm "
	text "Here you go!"
	done

ElmsLab_GetMovedexText:
	text "The #dex was"
	line "upgraded with the"
	cont "Movedex!"
	done

ElmMovedexText:
	ntag " Elm "
	text "The Movedex keeps"
	line "track of the moves"
	cont "you see in battle."

	para "You'll find it"
	line "under Option in"
	cont "your #dex."

	para "Before you leave,"
	line "make sure that you"
	cont "talk to your mum."
	done

ElmStudyingEggText:
	ntag " Elm "
	text "Don't give up!"
	line "I'll call if"
	cont "I learn anything"
	cont "about that Egg!"
	done

ElmAideHasEggText:
	ntag " Elm "
	text "<PLAY_G>?"
	line "Didn't you meet my"
	cont "assistant?"

	para "He should have met"
	line "you with the Egg"
	cont "at Violet City's"
	cont "#mon Center."

	para "You must have just"
	line "missed him. Try to"
	cont "catch him there."
	done

ElmWaitingEggHatchText:
	ntag " Elm "
	text "Hey, has that"
	line "Egg changed any?"
	done

ElmThoughtEggHatchedText:
	ntag " Elm "
	text "<PLAY_G>? I thought"
	line "the Egg hatched."

	para "Where is the"
	line "#mon?"
	done

ShowElmTogepiText1:
	ntag " Elm "
	text "<PLAY_G>, you"
	line "look great!"
	done

ShowElmTogepiText2:
	ntag " Elm "
	text "What?"
	line "That #mon!?!"
	done

ShowElmTogepiText3:
	ntag " Elm "
	text "The Egg hatched!"
	line "So, Togepi exclus-"
	cont "ively hatches from"
	cont "an Egg…"

	para "I wonder if more"
	line "#mon are only"
	cont "found from"
	cont "eggs, too…?"

	para "Wow, there's still"
	line "a lot of research"
	cont "to be done."
	done

ElmGiveLuckyEggText1:
	ntag " Elm "
	text "Thanks, <PLAY_G>!"
	line "You're helping"
	cont "unravel #mon"
	cont "mysteries for us!"

	para "I want you to have"
	line "this as a token of"
	cont "our appreciation."
	done
	
ElmGiveLuckyEggText2:
	ntag " Elm "
	text "That's a"
	line "Lucky Egg."

	para "It's a rare item"
	line "that wild Chansey"
	cont "can hold that"
	cont "boosts the Exp"
	cont "of the #mon"
	cont "holding it!"

	para "Give it to a #-"
	line "mon you want to"
	cont "level up fast."
	done

ElmText_CallYou:
	ntag " Elm "
	text "<PLAY_G>, I'll"
	line "call you if any-"
	cont "thing comes up."
	done

AideText_AfterTheft:
	text "…sigh… That"
	line "stolen #mon."

	para "I wonder how it's"
	line "doing."

	para "They say a #mon"
	line "raised by a bad"
	cont "person turns bad"
	cont "itself."
	done

ElmGiveMasterBallText1:
	ntag " Elm "
	text "Hi, <PLAY_G>!"
	line "Thanks to you, my"
	cont "research is going"
	cont "great!"

	para "Take this as a"
	line "token of my"
	cont "appreciation."
	done

ElmGiveMasterBallText2:
	ntag " Elm "
	text "The Master Ball is"
	line "the best!"

	para "It's the ultimate"
	line "Ball! It'll catch"
	cont "any #mon with-"
	cont "out fail."

	para "It's given only to"
	line "recognized #mon"
	cont "researchers."

	para "I think you can"
	line "make much better"
	cont "use of it than I"
	cont "can, <PLAY_G>!"
	done

ElmGiveTicketText1:
	ntag " Elm "
	text "<PLAY_G>!"
	line "There you are!"
	
	para "Congratulations on"
	line "becoming the"
	cont "new Champion!"
	
	para "You did it!"
	line "It seems like"
	cont "you just started"
	cont "your journey and"
	cont "now you're the"
	cont "Champ! I'm so"
	cont "proud of you!"
	
	para "Oh, I called be-"
	line "cause I have some-"
	cont "thing for you."

	para "See? It's an"
	line "S.S.Ticket"
	cont "symbol for your"
	cont "Trainer Card."

	para "Now you can travel"
	line "to Kanto and catch"
	cont "#mon there!"
	
	para "You can also take"
	line "on their Gyms."
	
	para "If you earn their"
	line "eight badges, the"
	cont "Elite Four will"
	cont "battle you with"
	cont "all of their"
	cont "strength and you"
	cont "will then become"
	cont "the Grand Champion"
	cont "if you beat them!"
	done

ElmGiveTicketText2:
	ntag " Elm "
	text "The ship departs"
	line "from Olivine City."

	para "But you knew that"
	line "already, <PLAY_G>."

	para "After all, you've"
	line "traveled all over"
	cont "with your #mon."
	done

LyraAnnouncesGymChallengeText:
	ntag " Lyra "
	text "There you are,"
	line "<PLAYER>!"

	para "I saw your battle"
	line "with the Champion"
	cont "on TV."

	para "You were incred-"
	line "ible!"

	para "It really inspired"
	line "me, <PLAYER>."

	para "Even if I can't"
	line "reach that level…"
	cont "I want to try."

	para "I want to see what"
	line "I'm capable of."

	para "Prof.Elm, I'm"
	line "sorry I can't keep"
	cont "helping out here."

	para "I'm going to"
	line "challenge all the"
	cont "Gyms in Johto and"
	cont "make it to the"
	cont "#mon League!"

	para "Wish me luck!"
	line "See you later!"
	done

ElmAfterTicketText:
	ntag " Elm "
	text "Well then,"
	line "<PLAYER>, you both"
	cont "have your own"
	cont "journeys now."

	para "I wonder if she'll"
	line "reach the League"
	cont "first?"

	para "Give my regards to"
	line "Prof.Oak in Kanto!"
	done

AideText_GiveYouPotion:
	ntag " Elm's Aide "
	text "<PLAY_G>, I want"
	line "you to have this"
	cont "for your errand."
	done

AideText_AlwaysBusy:
	ntag " Elm's Aide "
	text "There are only two"
	line "of us, so we're"
	cont "always busy."
	done

AideText_TheftTestimony:
	ntag " Elm's Aide "
	text "There was a loud"
	line "noise outside…"

	para "When we went to"
	line "look, someone"
	cont "stole a #mon."

	para "It's unbelievable"
	line "that anyone would"
	cont "do that!"

	para "…sigh… That"
	line "stolen #mon."

	para "I wonder how it's"
	line "doing."

	para "They say a #mon"
	line "raised by a bad"
	cont "person turns bad"
	cont "itself."
	done

AideText_EggText:
	ntag " Elm's Aide "
	text "I wonder what"
	line "will hatch from"
	cont "that Egg?"
	done

ElmsLabOfficerText1:
	ntag " Officer "
	text "I heard a #mon"
	line "was stolen here."

	para "Rule number one!"
	line "“The criminal will"
	cont "always return to"
	cont "the scene of the"
	cont "crime…”"

	para "Oh my… So you're"
	line "the thief?"
	done

ElmsLabOfficerText2:
	ntag " Officer "
	text "What?"

	para "You battled a"
	line "trainer like that?"

	para "Did you happen to"
	line "get his name?"
	done

ElmsLabOfficerText3:
	ntag " Officer "
	text "OK! So <RIVAL>"
	line "was his name."

	para "Thanks for helping"
	line "my investigation!"
	done

ElmsLabLyraWhichPokemonText:
	ntag " Lyra "
	text "Which #mon are"
	line "you going to pick,"
	cont "<PLAYER>?"
	done

LyraChoosesStarterText:
	ntag " Lyra "
	text "Then I'll pick"
	line "this one!"
	done

LyraReceivedChikoritaText:
	text "Lyra received"
	line "Chikorita!"
	done

LyraReceivedCyndaquilText:
	text "Lyra received"
	line "Cyndaquil!"
	done

LyraReceivedTotodileText:
	text "Lyra received"
	line "Totodile!"
	done

LyraNicknamedChikoritaText:
	ntag " Lyra "
	text "It's so cute!"
	line "I'll nickname it"
	cont "Chicory!"
	done

LyraNicknamedCyndaquilText:
	ntag " Lyra "
	text "It's so cute!"
	line "I'll nickname it"
	cont "Cinder!"
	done

LyraNicknamedTotodileText:
	ntag " Lyra "
	text "It's so cute!"
	line "I'll nickname it"
	cont "Toto!"
	done

ElmsLabLyraGoodChoiceText:
	ntag " Lyra "
	text "Your #mon"
	line "looks cute too!"
	done

ElmsLabLyraPlayerWaitText:
	ntag " Lyra "
	text "<PLAYER>!"
	line "Wait up!"
	done

ElmsLabLyraChallengeText:
	ntag " Lyra "
	text "Let's get to know"
	line "our #mon with"
	cont "a battle!"
	done

ElmsLabLyraWinText:
	ntag " Lyra "
	text "Good job,"
	line "<PLAYER>!"
	done

ElmsLabLyraLossText:
	ntag " Lyra "
	text "Yay! I won!"
	done

ElmsLabLyraText_YouWon:
ElmsLabLyraText_YouLost:
	ntag " Lyra "
	text "That was an"
	line "exciting battle!"
	done

ElmsLabLyraThankYouText:
	ntag " Lyra "
	text "Thank you for the"
	line "#mon, Prof."
	cont "Elm."
	done

ElmsLabLyraSeeYouText:
	ntag " Lyra "
	text "<PLAYER>, I'll"
	line "see you later!"

	para "Have fun on your"
	line "errand!"
	done

ElmsLabLyraTheftInnocentText:
	ntag " Lyra "
	text "Hold on!"
	line "<PLAYER> has noth-"
	cont "ing to do with it!"

	para "I saw a red-haired"
	line "boy spying on the"
	cont "building!"
	done

ElmsLabLyraTheftGoodbyeText:
	ntag " Lyra "
	text "<PLAYER>, I'm"
	line "glad he understood"

	para "that you're"
	line "innocent."

	para "I hope he makes"
	line "the thief return"
	cont "that #mon…"

	para "Well then, see"
	line "you later!"
	done

ElmsLabWindowText1:
	text "The window's open."

	para "A pleasant breeze"
	line "is blowing in."
	done

ElmsLabWindowText2:
	text "He broke in"
	line "through here!"
	done

ElmsLabTravelTip1Text:
	text "<PLAYER> opened a"
	line "book."

	para "Travel Tip 1:"

	para "Press START to"
	line "open the Menu."
	done

ElmsLabTravelTip2Text:
	text "<PLAYER> opened a"
	line "book."

	para "Travel Tip 2:"

	para "Record your trip"
	line "with Save!"
	done

ElmsLabTravelTip3Text:
	text "<PLAYER> opened a"
	line "book."

	para "Travel Tip 3:"

	para "Open your Pack and"
	line "press SELECT to"
	cont "move items."
	done

ElmsLabTravelTip4Text:
	text "<PLAYER> opened a"
	line "book."

	para "Travel Tip 4:"

	para "Check your #mon"
	line "moves. Press the"
	cont "A Button to switch"
	cont "moves."
	done

ElmsLabTrashcanText:
	text "The wrapper from"
	line "the snack Prof.Elm"
	cont "ate is in there…"
	done

ElmsLabPCText:
	text "Observations On"
	line "#mon Evolution"

	para "…It says on the"
	line "screen…"
	done

ElmsLab_MapEvents:

	def_warp_events
	warp_event  4, 11, NEW_BARK_TOWN, 1
	warp_event  5, 11, NEW_BARK_TOWN, 1

	def_coord_events
	coord_event  4,  6, SCENE_ELMSLAB_CANT_LEAVE, LabTryToLeaveScript
	coord_event  5,  6, SCENE_ELMSLAB_CANT_LEAVE, LabTryToLeaveScript
	coord_event  4,  5, SCENE_ELMSLAB_MEET_OFFICER, MeetCopScript
	coord_event  5,  5, SCENE_ELMSLAB_MEET_OFFICER, MeetCopScript2
	coord_event  4,  8, SCENE_ELMSLAB_AIDE_GIVES_POTION, AideScript_WalkPotion1
	coord_event  5,  8, SCENE_ELMSLAB_AIDE_GIVES_POTION, AideScript_WalkPotion2
	coord_event  4,  6, SCENE_ELMSLAB_LYRA_BATTLE, LyraBattleScript

	def_bg_events
	bg_event  2,  1, BGEVENT_READ, ElmsLabHealingMachine
	bg_event  6,  1, BGEVENT_READ, ElmsLabBookshelf
	bg_event  7,  1, BGEVENT_READ, ElmsLabBookshelf
	bg_event  8,  1, BGEVENT_READ, ElmsLabBookshelf
	bg_event  9,  1, BGEVENT_READ, ElmsLabBookshelf
	bg_event  0,  7, BGEVENT_READ, ElmsLabTravelTip1
	bg_event  1,  7, BGEVENT_READ, ElmsLabTravelTip2
	bg_event  2,  7, BGEVENT_READ, ElmsLabTravelTip3
	bg_event  3,  7, BGEVENT_READ, ElmsLabTravelTip4
	bg_event  6,  7, BGEVENT_READ, ElmsLabBookshelf
	bg_event  7,  7, BGEVENT_READ, ElmsLabBookshelf
	bg_event  8,  7, BGEVENT_READ, ElmsLabBookshelf
	bg_event  9,  7, BGEVENT_READ, ElmsLabBookshelf
	bg_event  9,  3, BGEVENT_READ, ElmsLabTrashcan
	bg_event  5,  0, BGEVENT_READ, ElmsLabWindow
	bg_event  3,  5, BGEVENT_DOWN, ElmsLabPC

	def_object_events
	object_event  5,  2, SPRITE_ELM, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ProfElmScript, -1
	object_event  2,  9, SPRITE_SCIENTIST, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, ElmsAideScript, EVENT_ELMS_AIDE_IN_LAB
	object_event  5, 11, SPRITE_LYRA, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ElmsLabLyraScript, EVENT_LYRA_IN_ELMS_LAB
	object_event  6,  3, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CyndaquilPokeBallScript, EVENT_CYNDAQUIL_POKEBALL_IN_ELMS_LAB
	object_event  7,  3, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, TotodilePokeBallScript, EVENT_TOTODILE_POKEBALL_IN_ELMS_LAB
	object_event  8,  3, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ChikoritaPokeBallScript, EVENT_CHIKORITA_POKEBALL_IN_ELMS_LAB
	object_event  5,  3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CopScript, EVENT_COP_IN_ELMS_LAB
