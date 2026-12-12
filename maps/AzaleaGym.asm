	object_const_def
	const AZALEAGYM_BUGSY
	const AZALEAGYM_SCYTHER
	const AZALEAGYM_BUG_CATCHER1
	const AZALEAGYM_BUG_CATCHER2
	const AZALEAGYM_BUG_CATCHER3
	const AZALEAGYM_TWIN1
	const AZALEAGYM_TWIN2
	const AZALEAGYM_BUG_MANIAC
	const AZALEAGYM_GYM_GUIDE
	const AZALEAGYM_SPINARAK_CART1 ; the cart being ridden; see AzaleaGymTakeCart
	const AZALEAGYM_SPINARAK_CART2
	const AZALEAGYM_SPINARAK_CART3
	const AZALEAGYM_SPINARAK_CART4
DEF AZALEAGYM_LAST_CART EQU const_value - 1

AzaleaGym_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, AzaleaGymEnterCallback
	callback MAPCALLBACK_TILES, AzaleaGymRopesCallback

; Walking in resets the levers. Runs on warps only, not after a battle or
; on Continue, and before the tiles callback draws the ropes.
AzaleaGymEnterCallback:
	clearevent EVENT_AZALEA_GYM_BLUE_LEVER
	clearevent EVENT_AZALEA_GYM_RED_LEVER
	endcallback

AzaleaGymRopesCallback:
	scall AzaleaGymUpdateRopes
	endcallback

; Draws each lever and its rope as pulled (grey) or not, from its event.
AzaleaGymUpdateRopes:
	checkevent EVENT_AZALEA_GYM_BLUE_LEVER
	iftrue .blue_pulled
	changeblock  4,  6, $47 ; blue lever
	changeblock 10,  6, $43 ; blue lever
	changeblock 10, 14, $f2 ; blue lever
	changeblock  8, 10, $37 ; blue rope
	changeblock 10, 10, $38 ; blue rope
	changeblock 12, 10, $39 ; blue rope
	sjump .red

.blue_pulled:
	changeblock  4,  6, $48 ; pulled blue lever
	changeblock 10,  6, $44 ; pulled blue lever
	changeblock 10, 14, $f3 ; pulled blue lever
	changeblock  8, 10, $40 ; grey blue rope
	changeblock 10, 10, $41 ; grey blue rope
	changeblock 12, 10, $42 ; grey blue rope
.red:
	checkevent EVENT_AZALEA_GYM_RED_LEVER
	iftrue .red_pulled
	changeblock  2, 14, $45 ; red lever
	changeblock  4,  8, $33 ; red rope
	changeblock  6,  8, $34 ; red rope
	changeblock  8,  8, $35 ; red rope
	end

.red_pulled:
	changeblock  2, 14, $46 ; pulled red lever
	changeblock  4,  8, $3d ; grey red rope
	changeblock  6,  8, $3e ; grey red rope
	changeblock  8,  8, $3f ; grey red rope
	end

AzaleaGymBugsyScript:
	faceplayer
	opentext
	readvar VAR_BADGES
	ifequal 16, .BugsyScript_16Badges
	checkevent EVENT_BEAT_ELITE_FOUR
	iftrue .BugsyScript_Rematch
	checkevent EVENT_BEAT_BUGSY
	iftrue .FightDone
	writetext BugsyText_INeverLose
	waitbutton
	closetext
	winlosstext BugsyText_ResearchIncomplete, 0
	loadtrainer BUGSY, BUGSY1
	startbattle
	reloadmapafterbattle
	setevent EVENT_BEAT_BUGSY
	opentext
	writetext Text_ReceivedHiveBadge
	playsound SFX_GET_BADGE
	waitsfx
	setflag ENGINE_HIVEBADGE
	readvar VAR_BADGES
	scall AzaleaGymActivateRockets
.FightDone:
	checkevent EVENT_GOT_TM49_FURY_CUTTER
	iftrue .GotFuryCutter
	setevent EVENT_BEAT_TWINS_AMY_AND_MAY
	setevent EVENT_BEAT_BUG_CATCHER_BENNY
	setevent EVENT_BEAT_BUG_CATCHER_AL
	setevent EVENT_BEAT_BUG_CATCHER_JOSH
	writetext BugsyText_HiveBadgeSpeech
	promptbutton
	verbosegiveitem TM_FURY_CUTTER
	setevent EVENT_GOT_TM49_FURY_CUTTER
	writetextend BugsyText_FuryCutterSpeech

.GotFuryCutter:
	writetextend BugsyText_BugMonsAreDeep
	
.BugsyScript_16Badges
	checkflag ENGINE_DAILY_BUGSY_REMATCH
	iftrue .skip_rematch
	writetext Bugsy16IntroText
	yesorno
	iffalse .EndRematch
	closetext
	winlosstext BugsyWinLossRematchText, 0
	loadtrainer BUGSY, BUGSY3
	startbattle
	reloadmapafterbattle
	setflag ENGINE_DAILY_BUGSY_REMATCH
	opentext
	writetextend Bugsy16AfterBattleText

.BugsyScript_Rematch
	checkflag ENGINE_DAILY_BUGSY_REMATCH
	iftrue .skip_rematch
	writetext BugsyRematchIntroText
	yesorno
	iffalse .EndRematch
	closetext
	winlosstext BugsyWinLossRematchText, 0
	loadtrainer BUGSY, BUGSY2
	startbattle
	reloadmapafterbattle
	setflag ENGINE_DAILY_BUGSY_REMATCH
	opentext
	writetextend BugsyRematchAfterBattleText

.skip_rematch
	writetextend BugsyComeBackTomorrowText

.EndRematch
	writetextend BugsyNextTimeText

AzaleaGymScyther:
	overworldmon SCYTHER

AzaleaGymActivateRockets:
	ifequal 7, .RadioTowerRockets
	ifequal 6, .GoldenrodRockets
	end

.GoldenrodRockets:
	jumpstd GoldenrodRocketsScript

.RadioTowerRockets:
	jumpstd RadioTowerRocketsScript

TrainerTwinsAmyandmay1:
	trainer TWINS, AMYANDMAY1, EVENT_BEAT_TWINS_AMY_AND_MAY, TwinsAmyandmay1SeenText, TwinsAmyandmayBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	jumptext TwinsAmyandmay1AfterBattleText

TrainerTwinsAmyandmay2:
	trainer TWINS, AMYANDMAY2, EVENT_BEAT_TWINS_AMY_AND_MAY, TwinsAmyandmay2SeenText, TwinsAmyandmayBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	jumptext TwinsAmyandmay2AfterBattleText

TrainerBugCatcherBenny:
	trainer BUG_CATCHER, BUG_CATCHER_BENNY, EVENT_BEAT_BUG_CATCHER_BENNY, BugCatcherBennySeenText, BugCatcherBennyBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	jumptext BugCatcherBennyAfterBattleText

TrainerBugCatcherAl:
	trainer BUG_CATCHER, AL, EVENT_BEAT_BUG_CATCHER_AL, BugCatcherAlSeenText, BugCatcherAlBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	jumptext BugCatcherAlAfterBattleText

TrainerBugCatcherJosh:
	trainer BUG_CATCHER, JOSH, EVENT_BEAT_BUG_CATCHER_JOSH, BugCatcherJoshSeenText, BugCatcherJoshBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	jumptext BugCatcherJoshAfterBattleText
	
TrainerBugManiacXander:
	trainer BUG_MANIAC, XANDER, EVENT_BEAT_BUG_MANIAC_XANDER, BugManiacXanderSeenText, BugManiacXanderBeatenText, 0, .AfterScript

.AfterScript:
	endifjustbattled
	jumptext BugManiacXanderAfterBattleText

AzaleaGymGuideScript:
	faceplayer
	checkevent EVENT_BEAT_BUGSY
	iftrue .AzaleaGymGuideWinScript
	opentext
	writetextend AzaleaGymGuideText

.AzaleaGymGuideWinScript:
	jumptext AzaleaGymGuideWinText

AzaleaGymStatue:
	checkflag ENGINE_HIVEBADGE
	iftrue .Beaten
	jumpstd GymStatue1Script
.Beaten:
	gettrainername STRING_BUFFER_4, BUGSY, BUGSY1
	readvar VAR_BADGES
	ifgreater 9, .LyraToo
	jumpstd GymStatue2Script
.LyraToo
	jumpstd GymStatue3Script

AzaleaGymBlueLever:
	opentext
	writetext AzaleaGymBlueLeverText
	waitbutton
	closetext
	checkevent EVENT_AZALEA_GYM_BLUE_LEVER
	iftrue .reset
	setevent EVENT_AZALEA_GYM_BLUE_LEVER
	sjump AzaleaGymPullLever

.reset:
	clearevent EVENT_AZALEA_GYM_BLUE_LEVER
	sjump AzaleaGymPullLever

AzaleaGymRedLever:
	opentext
	writetext AzaleaGymRedLeverText
	waitbutton
	closetext
	checkevent EVENT_AZALEA_GYM_RED_LEVER
	iftrue .reset
	setevent EVENT_AZALEA_GYM_RED_LEVER
	sjump AzaleaGymPullLever

.reset:
	clearevent EVENT_AZALEA_GYM_RED_LEVER
	; fallthrough

AzaleaGymPullLever:
	pause 15
	playsound SFX_STRENGTH
	scall AzaleaGymUpdateRopes
	reloadmappart
	end

; Spinarak carts can be walked onto. Stepping on a rope end boards the cart
; there, or if there is none, the last cart ridden comes to the player.
; The cart carries them along the rope and stays on the far rope end.
AzaleaGymBoardCartScript:
	callasm RecallPartyFollower
	callasm AzaleaGymTakeCart
	iftrue .board
	disappear AZALEAGYM_SPINARAK_CART1
	appear AZALEAGYM_SPINARAK_CART1
.board
	applymovement PLAYER, AzaleaGymBoardCartMovement
	loadmem wFollowInSync, TRUE
	follow PLAYER, AZALEAGYM_SPINARAK_CART1
	end

AzaleaGymLeaveCartDownScript:
	stopfollow
	loadmem wFollowInSync, FALSE
	writeobjectxy AZALEAGYM_SPINARAK_CART1
	applymovement PLAYER, AzaleaGymLeaveCartDownMovement
	callasm RecallPartyFollowerForRide
	end

AzaleaGymLeaveCartUpScript:
	stopfollow
	loadmem wFollowInSync, FALSE
	writeobjectxy AZALEAGYM_SPINARAK_CART1
	applymovement PLAYER, AzaleaGymLeaveCartUpMovement
	callasm RecallPartyFollowerForRide
	end

; CART1 is always the cart being ridden. If another cart is on the player's
; tile, it swaps places with CART1; the carts look the same, so nothing
; visibly changes. Otherwise CART1 is moved to the player.
; Returns hScriptVar TRUE if a cart was already on the player's tile.
AzaleaGymTakeCart:
	ld a, [wPlayerMapX]
	ld d, a
	ld a, [wPlayerMapY]
	ld e, a
	ld hl, wMapObjects + (AZALEAGYM_SPINARAK_CART1 - 1) * MAPOBJECT_LENGTH
	ld b, AZALEAGYM_LAST_CART - AZALEAGYM_SPINARAK_CART1 + 1
.find
	push hl
	inc hl
	inc hl
	assert MAPOBJECT_Y_COORD == 2 && MAPOBJECT_X_COORD == 3
	ld a, [hli]
	cp e
	jr nz, .next
	ld a, [hl]
	cp d
	jr z, .found
.next
	pop hl
	ld a, MAPOBJECT_LENGTH
	add l
	ld l, a
	adc h
	sub l
	ld h, a
	dec b
	jr nz, .find

	ld hl, wMapObjects + (AZALEAGYM_SPINARAK_CART1 - 1) * MAPOBJECT_LENGTH + MAPOBJECT_Y_COORD
	ld a, e
	ld [hli], a
	ld [hl], d
	xor a ; FALSE
	ldh [hScriptVar], a
	ret

.found
; Swap the struct id, sprite and coords with CART1's.
	pop hl
	ld de, wMapObjects + (AZALEAGYM_SPINARAK_CART1 - 1) * MAPOBJECT_LENGTH
	assert MAPOBJECT_OBJECT_STRUCT_ID == 0
	ld c, MAPOBJECT_X_COORD + 1
.swap
	ld a, [de]
	ld b, [hl]
	ld [hli], a
	ld a, b
	ld [de], a
	inc de
	dec c
	jr nz, .swap

; Point each loaded cart's object struct back at its map object.
	ld a, AZALEAGYM_SPINARAK_CART1 - 1
.relink
	push af
	call GetMapObject
	ld a, [bc]
	cp -1
	jr z, .not_loaded
	call GetObjectStruct
	ld hl, OBJECT_MAP_OBJECT_INDEX
	add hl, bc
	pop af
	ld [hl], a
	push af
.not_loaded
	pop af
	inc a
	cp AZALEAGYM_LAST_CART
	jr nz, .relink
	ld a, TRUE
	ldh [hScriptVar], a
	ret

AzaleaGymPit1AScript:
	scall AzaleaGymBoardCartScript
	applymovement PLAYER, AzaleaGymPit1AMovement
	sjump AzaleaGymLeaveCartDownScript

AzaleaGymPit1BScript:
	scall AzaleaGymBoardCartScript
	applymovement PLAYER, AzaleaGymPit1BMovement
	sjump AzaleaGymLeaveCartDownScript

AzaleaGymPit1CScript:
	scall AzaleaGymBoardCartScript
	applymovement PLAYER, AzaleaGymPit1CMovement
	sjump AzaleaGymLeaveCartDownScript

AzaleaGymPit1DScript:
	scall AzaleaGymBoardCartScript
	applymovement PLAYER, AzaleaGymPit1DMovement
	sjump AzaleaGymLeaveCartUpScript

AzaleaGymPit1EScript:
	scall AzaleaGymBoardCartScript
	applymovement PLAYER, AzaleaGymPit1EMovement
	sjump AzaleaGymLeaveCartUpScript

AzaleaGymPit1FScript:
	scall AzaleaGymBoardCartScript
	applymovement PLAYER, AzaleaGymPit1FMovement
	sjump AzaleaGymLeaveCartUpScript

AzaleaGymPit2AScript:
	scall AzaleaGymBoardCartScript
	checkevent EVENT_AZALEA_GYM_BLUE_LEVER
	iftrue .Pit2ANoBlue
	applymovement PLAYER, AzaleaGymPit2AMovement
	sjump AzaleaGymLeaveCartDownScript

.Pit2ANoBlue:
	applymovement PLAYER, AzaleaGymPit2ANoBlueMovement
	sjump AzaleaGymLeaveCartDownScript

AzaleaGymPit2BScript:
	scall AzaleaGymBoardCartScript
	checkevent EVENT_AZALEA_GYM_BLUE_LEVER
	iftrue .Pit2BNoBlue
	applymovement PLAYER, AzaleaGymPit2BMovement
	sjump AzaleaGymLeaveCartDownScript

.Pit2BNoBlue:
	applymovement PLAYER, AzaleaGymPit2BNoBlueMovement
	sjump AzaleaGymLeaveCartDownScript

AzaleaGymPit2CScript:
	scall AzaleaGymBoardCartScript
	applymovement PLAYER, AzaleaGymPit2CMovement
	sjump AzaleaGymLeaveCartDownScript

AzaleaGymPit2DScript:
	scall AzaleaGymBoardCartScript
	checkevent EVENT_AZALEA_GYM_RED_LEVER
	iftrue .Pit2DNoRed
	applymovement PLAYER, AzaleaGymPit2DMovement
	sjump AzaleaGymLeaveCartUpScript

.Pit2DNoRed:
	applymovement PLAYER, AzaleaGymPit2DNoRedMovement
	sjump AzaleaGymLeaveCartUpScript

AzaleaGymPit2EScript:
	scall AzaleaGymBoardCartScript
	checkevent EVENT_AZALEA_GYM_BLUE_LEVER
	iftrue .Pit2ENoBlue
	checkevent EVENT_AZALEA_GYM_RED_LEVER
	iftrue .Pit2ENoRed
	applymovement PLAYER, AzaleaGymPit2EMovement
	sjump AzaleaGymLeaveCartUpScript

.Pit2ENoBlue:
	applymovement PLAYER, AzaleaGymPit2ENoBlueMovement
	sjump AzaleaGymLeaveCartUpScript

.Pit2ENoRed:
	applymovement PLAYER, AzaleaGymPit2ENoRedMovement
	sjump AzaleaGymLeaveCartUpScript

AzaleaGymBoardCartMovement:
	fix_facing
	set_sliding
	step_end

AzaleaGymLeaveCartDownMovement:
	remove_sliding
	remove_fixed_facing
	step DOWN
	step_end

AzaleaGymLeaveCartUpMovement:
	remove_sliding
	remove_fixed_facing
	step UP
	step_end

; Ride paths: the step off the far rope end is in the LeaveCart movements.

AzaleaGymPit1AMovement:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step_end

AzaleaGymPit1BMovement:
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

AzaleaGymPit1CMovement:
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step_end

AzaleaGymPit1DMovement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step_end

AzaleaGymPit1EMovement:
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step_end

AzaleaGymPit1FMovement:
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

AzaleaGymPit2AMovement:
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

AzaleaGymPit2ANoBlueMovement:
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step DOWN
	step_end

AzaleaGymPit2BMovement:
	step DOWN
	step DOWN
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step DOWN
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

AzaleaGymPit2BNoBlueMovement:
	step DOWN
	step DOWN
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step DOWN
	step_end

AzaleaGymPit2CMovement:
	step DOWN
	step DOWN
	step DOWN
	step DOWN
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step DOWN
	step_end

AzaleaGymPit2DMovement:
	step UP
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step_end

AzaleaGymPit2DNoRedMovement:
	step UP
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step UP
	step UP
	step_end

AzaleaGymPit2EMovement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step_end

AzaleaGymPit2ENoBlueMovement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step UP
	step UP
	step UP
	step_end

AzaleaGymPit2ENoRedMovement:
	step UP
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step RIGHT
	step UP
	step UP
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step LEFT
	step UP
	step UP
	step_end

BugsyText_INeverLose:
	ntag " Bugsy "
	text "I'm Bugsy!"
	line "I never lose when"
	cont "it comes to bug"
	cont "#mon."

	para "My research is"
	line "going to make me"
	cont "the authority on"
	cont "bug #mon!"

	para "Let me demonstrate"
	line "what I've learned"
	cont "from my studies."
	done

BugsyText_ResearchIncomplete:
	ntag " Bugsy "
	text "Whoa, amazing!"
	line "You're an expert"
	cont "on #mon!"

	para "My research isn't"
	line "complete yet."

	para "OK, you win. Take"
	line "this Badge."
	done

Text_ReceivedHiveBadge:
	text "<PLAYER> received"
	line "the HiveBadge."
	done

BugsyText_HiveBadgeSpeech:
	ntag " Bugsy "
	text "Do you know the"
	line "benefits of the"
	cont "HiveBadge?"

	para "If you have it,"
	line "#mon up to L30"
	cont "will obey you,"
	cont "even traded ones."

	para "#mon will be"
	line "able to use Cut"
	cont "outside of battle"
	cont "too."

	para "Here, I also want"
	line "you to have this."
	done

BugsyText_FuryCutterSpeech:
	ntag " Bugsy "
	text "TM49 contains"
	line "Fury Cutter."

	para "If you don't miss,"
	line "it gets stronger"
	cont "every turn."

	para "The longer your"
	line "battle goes, the"
	cont "better it gets."

	para "Isn't that great?"
	line "I discovered it!"
	done

BugsyText_BugMonsAreDeep:
	ntag " Bugsy "
	text "Bug #mon are"
	line "deep. There are"
	cont "many mysteries to"
	cont "be explored."

	para "Study your favor-"
	line "ites thoroughly."
	done
	
BugsyRematchIntroText:
	ntag " Bugsy "
	text "Oh, <PLAYER>!"
	line "You're here!"
	
	para "Feel like having"
	line "a rematch?"
	done
	
BugsyWinLossRematchText:
	ntag " Bugsy "
	text "Aww, that's the"
	line "end of it…"
	done
	
BugsyRematchAfterBattleText:
	ntag " Bugsy "
	text "Woah, I thought"
	line "I had done enough"
	cont "research!"
	
	para "I need to do more!"
	
	para "Feel free to"
	line "come back for"
	cont "a rematch!"
	done
	
Bugsy16IntroText:
	ntag " Bugsy "
	text "It's <PLAYER>!"
	
	para "You've been doing"
	line "a lot of your own"
	cont "research, haven't"
	cont "you?"
	
	para "You've beaten all"
	line "the Kanto Gym"
	cont "Leaders!"
	
	para "I'm going to use"
	line "my strongest team"
	cont "against you!"
	
	para "Want a rematch?"
	done
	
Bugsy16AfterBattleText:
	ntag " Bugsy "
	text "Wow!"
	line "I learned a lot"
	cont "from that battle!"
	
	para "Feel free to"
	line "come back for"
	cont "a rematch!"
	done

BugsyComeBackTomorrowText:
	ntag " Bugsy "
	text "We just battled"
	line "today, come back"
	cont "tomorrow, ok?"
	done
	
BugsyNextTimeText:
	ntag " Bugsy "
	text "You can come"
	line "back anytime!"
	done

BugCatcherBennySeenText:
	text "Bug #mon evolve"
	line "young. So they get"

	para "stronger that much"
	line "faster."
	done

BugCatcherBennyBeatenText:
	ntag " Benny "
	text "Just evolving"
	line "isn't enough!"
	done

BugCatcherBennyAfterBattleText:
	ntag " Benny "
	text "#mon become"
	line "stronger if they"
	cont "evolve. Really!"
	done

BugCatcherAlSeenText:
	text "Bug #mon are"
	line "cool and tough!"

	para "I'll prove it to"
	line "you!"
	done

BugCatcherAlBeatenText:
	ntag " Al "
	text "You proved how"
	line "tough you are…"
	done

BugCatcherAlAfterBattleText:
	ntag " Al "
	text "They're so cool,"
	line "but most girls"

	para "don't like bug"
	line "#mon."

	para "I don't know why…"
	done

BugCatcherJoshSeenText:
	text "You saved all the"
	line "Slowpoke? Whew,"
	cont "you're mighty!"

	para "But my grown-up"
	line "#mon are pretty"
	cont "tough too!"
	done

BugCatcherJoshBeatenText:
	ntag " Josh "
	text "Urrgggh!"
	done

BugCatcherJoshAfterBattleText:
	ntag " Josh "
	text "I guess I should"
	line "teach them better"
	cont "moves…"
	done
	
BugManiacXanderSeenText:
	text "People tend to"
	line "think bug #mon"
	cont "are weak!"

	para "I love proving"
	line "them wrong!"
	done

BugManiacXanderBeatenText:
	ntag " Xander "
	text "Aahhhh!"
	done

BugManiacXanderAfterBattleText:
	ntag " Xander "
	text "They're not weak"
	line "but you're"
	cont "definitely strong!"
	done

TwinsAmyandmay1SeenText:
	ntag " Amy "
	text "Hi! Are you"
	line "challenging the"
	cont "Leader? No way!"
	done

TwinsAmyandmayBeatenText:
	ntag " Amy & May "
	text "Oh, double"
	line "goodness!"
	done

TwinsAmyandmay1AfterBattleText:
	ntag " Amy "
	text "You're really"
	line "strong!"
	done

TwinsAmyandmay2SeenText:
	ntag " May "
	text "You want to see"
	line "the Leader?"
	cont "We come first!"
	done

TwinsAmyandmay2AfterBattleText:
	ntag " Amy "
	text "Our bug #mon"
	line "lost! Oh, what"
	cont "a shame."
	done

AzaleaGymGuideText:
	text "Yo, challenger!"

	para "Bugsy's young, but"
	line "his knowledge of"
	cont "bug #mon is for"
	cont "real."

	para "It's going to be"
	line "tough without my"
	cont "advice."

	para "Let's see… Bug"
	line "#mon don't like"
	cont "fire."

	para "Flying-type moves"
	line "are super-effec-"
	cont "tive too."
	done

AzaleaGymGuideWinText:
	text "Well done! That"
	line "was a great clash"
	cont "of talented young"
	cont "trainers."

	para "With people like"
	line "you, the future of"
	cont "#mon is bright!"
	done
	
AzaleaGymBlueLeverText:
	text "It's a blue lever."
	
	para "<PLAYER> pushed"
	line "the lever."
	done

AzaleaGymRedLeverText:
	text "It's a red lever."
	
	para "<PLAYER> pushed"
	line "the lever."
	done

AzaleaGym_MapEvents:

	def_warp_events
	warp_event  8, 31, AZALEA_TOWN, 5
	warp_event  9, 31, AZALEA_TOWN, 5

	def_coord_events
	coord_event  4, 25, -1, AzaleaGymPit1DScript
	coord_event  8, 25, -1, AzaleaGymPit1EScript
	coord_event 13, 25, -1, AzaleaGymPit1FScript
	coord_event  4, 20, -1, AzaleaGymPit1AScript
	coord_event  8, 20, -1, AzaleaGymPit1BScript
	coord_event 13, 20, -1, AzaleaGymPit1CScript
	coord_event  4, 13, -1, AzaleaGymPit2DScript
	coord_event  8, 13, -1, AzaleaGymPit2EScript
	coord_event  4,  8, -1, AzaleaGymPit2AScript
	coord_event  8,  8, -1, AzaleaGymPit2BScript
	coord_event 13,  8, -1, AzaleaGymPit2CScript

	def_bg_events
	bg_event  7, 29, BGEVENT_READ, AzaleaGymStatue
	bg_event 10, 29, BGEVENT_READ, AzaleaGymStatue
	bg_event  5,  6, BGEVENT_READ, AzaleaGymBlueLever
	bg_event 10,  7, BGEVENT_READ, AzaleaGymBlueLever
	bg_event 10, 15, BGEVENT_READ, AzaleaGymBlueLever
	bg_event  3, 14, BGEVENT_READ, AzaleaGymRedLever

	def_object_events
	object_event  8,  4, SPRITE_BUGSY, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, AzaleaGymBugsyScript, -1
	object_event  9,  4, SPRITE_SCYTHER, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, AzaleaGymScyther, -1
	object_event  7, 17, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 3, TrainerBugCatcherBenny, -1
	object_event  4, 18, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerBugCatcherAl, -1
	object_event 13,  6, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_TRAINER, 1, TrainerBugCatcherJosh, -1
	object_event  3,  6, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsAmyandmay1, -1
	object_event  4,  6, SPRITE_TWIN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_TRAINER, 1, TrainerTwinsAmyandmay2, -1
	object_event 13, 18, SPRITE_BUG_MANIAC, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_TRAINER, 1, TrainerBugManiacXander, -1
	object_event 11, 29, SPRITE_GYM_GUIDE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, AzaleaGymGuideScript, -1
	object_event  4, 25, SPRITE_SPINARAK_CART, SPRITEMOVEDATA_SPINARAK_CART, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
	object_event  8, 25, SPRITE_SPINARAK_CART, SPRITEMOVEDATA_SPINARAK_CART, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
	object_event 13, 25, SPRITE_SPINARAK_CART, SPRITEMOVEDATA_SPINARAK_CART, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
	object_event  8, 13, SPRITE_SPINARAK_CART, SPRITEMOVEDATA_SPINARAK_CART, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, ObjectEvent, -1
