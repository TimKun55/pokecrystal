; Use real map objects first, then the Pokémon on the tile facing the
; player. No map object number is needed for dialogue or movement.
TryTalkToFollower::
	ld a, [wPlayerState]
	and a
	ret nz
	ld a, [wFollowerVisible]
	and a
	ret z
	ld a, [wFollowerPalette]
	inc a
	ret z
	ld a, [wFollowerDistance]
	dec a ; FOLLOWER_BEHIND
	ret nz
	ld a, [wPlayerDirection]
	rrca
	rrca
	and 3
	xor 1
	ld hl, wFollowerDirection
	cp [hl]
	jr nz, .no
	newfarcall FindPartyFollower
	jr z, .no
	ld hl, wFollowerSpecies
	cp [hl]
	jr nz, .no
	ld hl, MON_STATUS
	add hl, de
	ld b, [hl]
	ld hl, SleepInteraction
	ld a, b
	and SLP_MASK
	jr nz, .run
	ld hl, PoisonInteraction
	bit PSN, b
	jr nz, .run
	ld hl, BurnInteraction
	bit BRN, b
	jr nz, .run
	ld hl, FrozenInteraction
	bit FRZ, b
	jr nz, .run
	ld hl, ParalyzeInteraction
	bit PAR, b
	jr nz, .run
	ld a, [wFollowerSpecies]
	ldh [hCurSpecies], a
	call GetBaseData
	call .location
	; FollowerTalkScript jumps to the interaction after the greeting.
	assert wScriptTextBank + 1 == wScriptTextAddr
	ld a, BANK(TryTalkToFollower)
	ld [wScriptTextBank], a
	ld a, l
	ld [wScriptTextAddr], a
	ld a, h
	ld [wScriptTextAddr + 1], a
	ld hl, FollowerTalkScript
.run
	ld a, BANK(TryTalkToFollower)
	jp CallScript
.no
	xor a
	ret

.location
	ld hl, FollowerInteractions
.loop
	ld a, [wCurLandmark]
	cp [hl]
	jr nz, .skip
	inc hl
	ld a, [hli]
	and a
	jr z, .species
	ld b, a
	ld a, [wMapNumber]
	cp b
	jr nz, .next
.species
	ld a, [hli]
	and a
	jr z, .type
	ld b, a
	ld a, [wFollowerSpecies]
	cp b
	jr z, .match
	dec hl
	jr .next
.type
	ld a, [hl]
	ld b, a
	ld a, [wBaseType1]
	cp b
	jr z, .match
	ld a, [wBaseType2]
	cp b
	jr z, .match
	dec hl
.next
	dec hl
	dec hl
.skip
	ld de, 6
	add hl, de
	ld a, [hl]
	and a
	jr nz, .loop
	ld hl, DefaultInteraction
	ret
.match
	inc hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

FollowerTalkScript:
	callasm FollowerGreeting
	callasm FollowerPickupRoll
	iftrue FollowerFoundItemScript
	memjump wScriptTextBank

DEF FOLLOWER_PICKUP_STEPS EQU 128

; Talking gives a 4% roll once every FOLLOWER_PICKUP_STEPS steps.
; A miss still uses up the roll. Sets hScriptVar to TRUE on a find.
FollowerPickupRoll:
	ld hl, wFollowerPickupSteps
	ld a, [hl]
	and a
	jr nz, .none
	ld [hl], FOLLOWER_PICKUP_STEPS
	ld a, 25
	call RandomRange
	and a
	ld a, TRUE
	jr z, .done
.none
	xor a
.done
	ldh [hScriptVar], a
	ret

; Status afflictions use their own scripts, so only a healthy follower
; reaches this. Held items do not block it.
FollowerFoundItemScript:
	opentext
	writetext .text
	yesorno
	iffalse .done
	callasm GetFollowerPickupItem
	verbosegiveitem ITEM_FROM_MEM
.done
	closetext
	end

.text
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "to have found"
	cont "something."

	para "Take it?"
	done

; Pick an item from the Pickup table by the follower's level.
; Each 10-level band starts one item further along FollowerPickupItems.
GetFollowerPickupItem:
	newfarcall FindPartyFollower
	ld hl, MON_LEVEL
	add hl, de
	ld a, [hl]
	dec a
	ld c, -1
.band
	inc c
	sub 10
	jr nc, .band
	ld a, c
	cp 10
	jr c, .got_band
	ld c, 9
.got_band
	ld a, 100
	call RandomRange
	ld hl, .thresholds
.slot
	cp [hl]
	jr c, .found
	inc hl
	inc c
	jr .slot
.found
	ld b, 0
	ld hl, FollowerPickupItems
	add hl, bc
	ld a, [hl]
	ldh [hScriptVar], a
	ret

.thresholds
	; 30%, 10% x6, 4% x2, 1% x2
	db 30, 40, 50, 60, 70, 80, 90, 94, 98, 99, 100

; Band n (levels 10n+1 to 10n+10) uses entries n to n + 10, so each
; item enters at 1% and climbs a slot per band.
FollowerPickupItems:
	db POTION       ; 30% at 1-10
	db ANTIDOTE     ; 30% at 11-20
	db SUPER_POTION ; 30% at 21-30
	db GREAT_BALL   ; 30% at 31-40
	db REPEL        ; 30% at 41-50
	db ESCAPE_ROPE  ; 30% at 51-60
	db FULL_HEAL    ; 30% at 61-70
	db HYPER_POTION ; 30% at 71-80
	db ULTRA_BALL   ; 30% at 81-90
	db REVIVE       ; 30% at 91-100
	db NUGGET
	db KINGS_ROCK
	db RARE_CANDY
	db ETHER
	db FULL_RESTORE
	db MAX_REVIVE
	db ELIXER
	db PP_UP
	db LEFTOVERS
	db MAX_ELIXER
	assert @ - FollowerPickupItems == 10 + 10

FollowerStatusGreeting:
	callasm ShowFollowerEmote
	callasm FollowerGreeting
	end

FollowerGreeting:
	call ReanchorMap
	ld a, [wSelectedFollower]
	dec a
	ld hl, wPartyMon1DVs
	call GetPartyLocation
	ld b, h
	ld c, l
	predef GetUnownLetter ; preserves bc
	ld a, [wFollowerSpecies]
	ldh [hCurPartySpecies], a
	farcall Pokepic
	ld a, [wFollowerSpecies]
	call PlayMonCry
	farcall ClosePokepic
	ld a, [wSelectedFollower]
	dec a
	ld hl, wPartyMonNicknames
	jp GetNickname

ShowFollowerEmote:
	ld a, [wPlayerPalette]
	and PALETTE_MASK
	inc a
	ld [wFollowerEmote], a
	newfarcall CheckForUsedObjPals ; use the emote palette if a slot is free
	call UpdateSprites
	ld c, 40
	call DelayFrames
	xor a
	ld [wFollowerEmote], a
	jp UpdateSprites

FollowerHop:
	ld hl, .heights
.loop
	ld a, [hli]
	ld [wFollowerHopHeight], a
	push hl
	call UpdateSprites
	ld c, 2
	call DelayFrames
	pop hl
	ld a, [wFollowerHopHeight]
	and a
	jr nz, .loop
	ret
.heights
	db 3, 5, 6, 5, 3, 0

FollowerSpin:
	ld a, [wFollowerDirection]
	push af
	ld hl, .directions
.loop
	ld a, [hli]
	cp -1
	jr z, .done
	ld [wFollowerDirection], a
	push hl
	call UpdateSprites
	ld c, 4
	call DelayFrames
	pop hl
	jr .loop
.done
	pop af
	ld [wFollowerDirection], a
	jp UpdateSprites
.directions
	db DOWN, LEFT, UP, RIGHT, DOWN, LEFT, UP, RIGHT, -1

; Landmark, optional map number, species (0 checks either type), type, script.
; The scripts run after FollowerGreeting, which loads the nickname.
FollowerInteractions:
	table_width 6
	db LANDMARK_ROUTE_29, 0, BAYLEEF, 0
	dw BayleefRoute29Interaction
	db LANDMARK_ROUTE_30, 0, CROCONAW, 0
	dw CroconawRoute30Interaction
	db LANDMARK_ROUTE_31, 0, QUILAVA, 0
	dw QuilavaRoute31Interaction
	db LANDMARK_DARK_CAVE, 0, 0, ICE
	dw DarkCaveInteraction
	db LANDMARK_SPROUT_TOWER, 0, BELLSPROUT, 0
	dw BellsproutSproutTowerInteraction
	db LANDMARK_RUINS_OF_ALPH, 0, UNOWN, 0
	dw UnownRuinsOfAlphInteraction
	db LANDMARK_AZALEA_TOWN, 0, 0, FIRE
	dw AzaleaTownInteraction
	db LANDMARK_SLOWPOKE_WELL, 0, SLOWPOKE, 0
	dw SlowPokeWellInteraction
	db LANDMARK_SLOWPOKE_WELL, 0, SLOWBRO, 0
	dw SlowPokeWellInteraction
	db LANDMARK_SLOWPOKE_WELL, 0, 0, FIRE
	dw SlowPokeWellFireMonInteraction
	db LANDMARK_SLOWPOKE_WELL, 0, 0, WATER
	dw SlowPokeWellWaterMonInteraction
	db LANDMARK_ILEX_FOREST, 0, CELEBI, 0
	dw IlexForestCelebiInteraction
	db LANDMARK_ILEX_FOREST, 0, HERACROSS, 0
	dw HeracrossInteraction
	db LANDMARK_ROUTE_36, 0, SUDOWOODO, 0
	dw Route36Interaction
	db LANDMARK_GOLDENROD_CITY, MAP_GOLDENROD_GYM, CLEFAIRY, 0
	dw GoldenrodGymInteraction
	db LANDMARK_RADIO_TOWER, 0, 0, ELECTRIC
	dw RadioTowerElectricInteraction
	db LANDMARK_RADIO_TOWER, 0, 0, GHOST
	dw RadioTowerGhostInteraction
	db LANDMARK_NATIONAL_PARK, 0, 0, BUG
	dw NationalParkInteraction
	db LANDMARK_ECRUTEAK_CITY, MAP_DANCE_THEATER, PIKACHU, 0
	dw DanceTheaterPikachuInteraction
	db LANDMARK_BURNED_TOWER, 0, RAIKOU, 0
	dw BurnedTowerLegendaryDogInteraction
	db LANDMARK_BURNED_TOWER, 0, ENTEI, 0
	dw BurnedTowerLegendaryDogInteraction
	db LANDMARK_BURNED_TOWER, 0, SUICUNE, 0
	dw BurnedTowerLegendaryDogInteraction
	db LANDMARK_BURNED_TOWER, 0, HO_OH, 0
	dw BurnedTowerHoOhInteraction
	db LANDMARK_TIN_TOWER, 0, HO_OH, 0
	dw TinTowerInteraction
	db LANDMARK_ROUTE_38, 0, TAUROS, 0
	dw Route38TaurosInteraction
	db LANDMARK_ROUTE_39, 0, MILTANK, 0
	dw Route39MiltankInteraction
	db LANDMARK_LIGHTHOUSE, 0, AMPHAROS, 0
	dw LighthouseInteraction
	db LANDMARK_ROUTE_41, 0, POLIWHIRL, 0
	dw PoliwhirlInteraction
	db LANDMARK_WHIRL_ISLANDS, 0, POLIWHIRL, 0
	dw PoliwhirlInteraction
	db LANDMARK_WHIRL_ISLANDS, 0, LUGIA, 0
	dw WhirlIslandsLugiaInteraction
	db LANDMARK_WHIRL_ISLANDS, 0, 0, WATER
	dw WhirlIslandsWaterMonInteraction
	db LANDMARK_ROUTE_45, 0, 0, ROCK
	dw Route45Interaction
	db LANDMARK_ROUTE_34, 0, DITTO, 0
	dw Route34DittoInteraction
	db LANDMARK_LAKE_OF_RAGE, 0, MAGIKARP, 0
	dw LakeOfRageMagikarpInteraction
	db LANDMARK_LAKE_OF_RAGE, 0, GYARADOS, 0
	dw LakeOfRageGyradosInteraction
	db LANDMARK_ICE_PATH, 0, 0, ICE
	dw ColdIceMonInteraction
	db LANDMARK_ICE_PATH, 0, 0, GRASS
	dw ColdGrassMonInteraction
	db LANDMARK_MAHOGANY_TOWN, MAP_MAHOGANY_GYM, 0, ICE
	dw ColdIceMonInteraction
	db LANDMARK_MAHOGANY_TOWN, MAP_MAHOGANY_GYM, 0, GRASS
	dw ColdGrassMonInteraction
	db LANDMARK_DRAGONS_DEN, 0, 0, DRAGON
	dw DragonsDenInteraction
	db LANDMARK_VICTORY_ROAD, 0, MEGANIUM, 0
	dw VictoryRoadMeganiumInteraction
	db LANDMARK_VICTORY_ROAD, 0, TYPHLOSION, 0
	dw VictoryRoadTyphlosionInteraction
	db LANDMARK_VICTORY_ROAD, 0, FERALIGATR, 0
	dw VictoryRoadFeraligatrInteraction
	db LANDMARK_ROUTE_1, 0, IVYSAUR, 0
	dw Route1Interaction
	db LANDMARK_ROUTE_2, 0, CHARMELEON, 0
	dw Route2CharmeleonInteraction
	db LANDMARK_ROUTE_2, 0, PIKACHU, 0
	dw Route2PikachuInteraction
	db LANDMARK_ROUTE_2, 0, RAICHU, 0
	dw Route2PikachuInteraction
	db LANDMARK_ROUTE_2, 0, HERACROSS, 0
	dw HeracrossInteraction
	db LANDMARK_ROUTE_3, 0, WARTORTLE, 0
	dw Route3Interaction
	db LANDMARK_POWER_PLANT, 0, PIKACHU, 0
	dw PowerPlantPikachuInteraction
	db LANDMARK_POWER_PLANT, 0, RAICHU, 0
	dw PowerPlantPikachuInteraction
	db 0 ; end

SeemsVeryHappyText:
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "to be very happy."
	done

ShookTheTowerText:
	text "@"
	text_ram wStringBuffer1
	text " shook"
	line "the tower with its"
	cont "voice!"
	done

HowledLoudlyText:
	text "@"
	text_ram wStringBuffer1
	text " howled"
	line "very loudly!"
	done

DancingHappilyText:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "dancing around"
	cont "happily!"
	done

DefaultInteraction:
	callasm FollowerHop
	jumptext .text

.text
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "happy to be with"
	cont "you!"
	done

SleepInteraction:
	loademote EMOTE_SLEEP
	scall FollowerStatusGreeting
	jumptext .text

.text:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "looking a little"
	cont "sleepy."
	done

PoisonInteraction:
	loademote EMOTE_SAD
	scall FollowerStatusGreeting
	jumptext .text

.text:
	text "@"
	text_ram wStringBuffer1
	text " looks"
	line "rather ill."
	done

BurnInteraction:
	loademote EMOTE_SHOCK
	scall FollowerStatusGreeting
	jumptext .text

.text:
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "to be in a little"
	cont "pain."
	done

FrozenInteraction:
	loademote EMOTE_SHOCK
	scall FollowerStatusGreeting
	jumptext .text

.text:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "covered in ice!"
	done

ParalyzeInteraction:
	loademote EMOTE_BOLT
	scall FollowerStatusGreeting
	jumptext .text

.text:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "looking a little"
	cont "sluggish."
	done

BayleefRoute29Interaction:
	random 2
	iftrue .interaction2
	jumptext .waving_leaf

.interaction2
	jumptext .leaf_twitch

.waving_leaf:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "waving its leaf"
	cont "around."
	done

.leaf_twitch:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "making its leaf"
	cont "twitch."
	done

CroconawRoute30Interaction:
	random 2
	iftrue .interaction2
	jumptext .moving_jaw

.interaction2
	jumptext .open_close_mouth

.moving_jaw:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "moving its jaw."
	done

.open_close_mouth:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "opening and"
	cont "closing its mouth."
	done

QuilavaRoute31Interaction:
	random 2
	iftrue .interaction2
	jumptext .blew_couple_fireballs

.interaction2
	jumptext .blew_a_fireball

.blew_couple_fireballs:
	text "@"
	text_ram wStringBuffer1
	text " blew"
	line "out a couple of"
	cont "fireballs."
	done

.blew_a_fireball:
	text "@"
	text_ram wStringBuffer1
	line "blew out a"
	cont "fireball…"
	done

DarkCaveInteraction:
	jumptext .DarkCaveText

.DarkCaveText:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "cheerful that it's"
	cont "become cold."
	done

BellsproutSproutTowerInteraction:
	random 2
	iftrue .interaction2
	jumptext .danced_as_pleased

.interaction2
	jumptext .danced_strange_manner

.danced_as_pleased:
	text "@"
	text_ram wStringBuffer1
	text " swayed"
	line "and danced around"
	cont "as it pleased."
	done

.danced_strange_manner:
	text "@"
	text_ram wStringBuffer1
	text " swayed"
	line "around, dancing in"
	cont "a strange manner."
	done

UnownRuinsOfAlphInteraction:
	random 5
	ifequal 1, .interaction2
	ifequal 2, .interaction3
	ifequal 3, .interaction4
	ifequal 4, .interaction5
	jumptext .StrangeSoundText

.interaction2
	callasm FollowerSpin
	jumptext .StartedSpinningText

.interaction3
	jumptext .GrowlingText

.interaction4
	jumptext .NotMovingText

.interaction5
	jumptext .SingingText

.StrangeSoundText:
	text "A strange sound is"
	line "coming from"
	cont "@"
	text_ram wStringBuffer1
	text "…"
	done

.StartedSpinningText:
	text "@"
	text_ram wStringBuffer1
	text "…"
	line "started spinning"
	cont "around in circles."
	done

.GrowlingText:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "growling in a way"

	para "that sounds like"
	line "speech…"
	done

.NotMovingText:
	text "Your #mon"
	line "isn't moving."
	done

.SingingText:
	text "Your #mon"
	line "seems to be"
	cont "singing something?"
	done

AzaleaTownInteraction:
	jumptext .AzaleaTownText

.AzaleaTownText:
	text "Your #mon"
	line "is hot and"
	cont "cheerful!"
	done

SlowPokeWellInteraction:
	jumptext SeemsVeryHappyText

SlowPokeWellFireMonInteraction:
	random 2
	iftrue .interaction2
	jumptext .SlowPokeFireMonText1

.interaction2
	jumptext .SlowPokeFireMonText2

.SlowPokeFireMonText1:
	text "Your #mon"
	line "doesn't like"

	para "splashing around"
	line "on the ground."
	done

.SlowPokeFireMonText2
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "very unhappy to be"
	cont "wet…"
	done

SlowPokeWellWaterMonInteraction:
	jumptext .SlowPokeWellWaterMonText

.SlowPokeWellWaterMonText
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "very happy and is"
	cont "jumping around!"
	done

IlexForestCelebiInteraction:
	random 2
	iftrue .interaction2
	jumptext .Text1

.interaction2
	jumptext .Text2

.Text1
	text "@"
	text_ram wStringBuffer1
	text " danced"
	line "happily!"
	done


.Text2
	text "@"
	text_ram wStringBuffer1
	text " danced"
	line "beautifully!"
	done

HeracrossInteraction:
	jumptext .Text

.Text
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "clinging to the"
	cont "tree!"
	done

Route36Interaction:
	jumptext .Text

.Text
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "staying completely"
	cont "still…"

	para "It is imitating"
	line "a tree!"
	done

GoldenrodGymInteraction:
	random 2
	iftrue .interaction2
	jumptext SeemsVeryHappyText

.interaction2
	jumptext .Text2

.Text2
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "waggling a finger"
	cont "and dancing!"
	done

RadioTowerElectricInteraction:
	jumptext .Text

.Text
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "to be getting an"

	para "electrifying"
	line "feeling!"
	done

RadioTowerGhostInteraction:
	jumptext .Text

.Text
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "feeling alert"

	para "because of"
	line "something…"
	done

NationalParkInteraction:
	jumptext .Text

.Text
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "a little excited."
	done

DanceTheaterPikachuInteraction:
	jumptext .Text

.Text
	text "@"
	text_ram wStringBuffer1
	text " danced"
	line "along with the"
	cont "Kimono Girls!"
	done

BurnedTowerLegendaryDogInteraction:
	random 2
	iftrue .interaction2
	jumptext ShookTheTowerText

.interaction2
	jumptext HowledLoudlyText

BurnedTowerHoOhInteraction:
	jumptext ShookTheTowerText

TinTowerInteraction:
	random 2
	iftrue .interaction2
	jumptext ShookTheTowerText

.interaction2
	jumptext .LookingToSkyText

.LookingToSkyText
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "looking to the sky"
	cont "and shouting!"
	done

Route38TaurosInteraction:
	jumptext .Text

.Text
	text "@"
	text_ram wStringBuffer1
	line "suddenly roared!"
	done

Route39MiltankInteraction:
	random 2
	iftrue .interaction2
	jumptext .Text1

.interaction2
	jumptext SeemsVeryHappyText

.Text1
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "so happy, it"

	para "started rolling"
	line "around."
	done

LighthouseInteraction:
	jumptext .Text

.Text
	text "@"
	text_ram wStringBuffer1
	text ""
	line "sparkled in"

	para "concert with"
	line "Amphy!"
	done

PoliwhirlInteraction:
	jumptext .Text

.Text:
	text "@"
	text_ram wStringBuffer1
	text " swung"
	line "its belly around."
	done

WhirlIslandsLugiaInteraction:
	jumptext .Text

.Text:
	text "@"
	text_ram wStringBuffer1
	text " moved"
	line "its long body"

	para "and let out a"
	line "great big roar!"
	done

WhirlIslandsWaterMonInteraction:
	jumptext .Text

.Text:
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "happy to be all"
	cont "wet!"
	done

Route45Interaction:
	jumptext .Text

.Text:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "looking at the"

	para "mountain as if"
	line "anticipating"
	cont "climbing it."
	done

Route34DittoInteraction:
	jumptext .Text

.Text:
	text "…Oh? @"
	text_ram wStringBuffer1
	line "looks just the"
	cont "same!"
	done

LakeOfRageMagikarpInteraction:
	jumptext .Text

.Text:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "leaping around"
	cont "more than usual!"
	done

LakeOfRageGyradosInteraction:
	jumptext HowledLoudlyText

ColdIceMonInteraction:
	random 4
	ifequal 1, .interaction2
	ifequal 2, .interaction3
	ifequal 3, .interaction4
	jumptext .ColdWindText

.interaction2
	jumptext .CheerfulColdText

.interaction3
	jumptext .CheeringHappyText

.interaction4
	jumptext SeemsVeryHappyText

.ColdWindText
	text "Woah! A cold wind"
	line "suddenly blew!"

	para "And now it looks"
	line "happy?"
	done

.CheerfulColdText
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "cheerful because"
	cont "of the cold!"
	done

.CheeringHappyText
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "cheering happily"

	para "because of the"
	line "cold!"
	done

ColdGrassMonInteraction:
	random 2
	iftrue .interaction2
	jumptext .Text1

.interaction2
	jumptext .Text2

.Text1
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "unhappy about the"
	cont "cold…"
	done

.Text2
	text "@"
	text_ram wStringBuffer1
	text " made"
	line "its body slightly"
	cont "smaller,"

	para "because of the"
	line "cold…"
	done

DragonsDenInteraction:
	random 5
	ifequal 1, .interaction2
	ifequal 2, .interaction3
	ifequal 3, .interaction4
	ifequal 4, .interaction5
	jumptext .SuddenlyBarkedText

.interaction2
	jumptext .LooksExcitedText

.interaction3
	jumptext .SuddenlyHowled

.interaction4
	jumptext .StaringText

.interaction5
	jumptext .GrowlingText

.SuddenlyBarkedText
	text "@"
	text_ram wStringBuffer1
	line "suddenly barked!"
	done

.LooksExcitedText
	text "@"
	text_ram wStringBuffer1
	line "looks excited!"
	done

.SuddenlyHowled
	text "@"
	text_ram wStringBuffer1
	line "suddenly howled!"
	done

.StaringText
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "staring into"
	cont "your eyes."
	done

.GrowlingText
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "growling softly."
	done

VictoryRoadMeganiumInteraction:
	jumptext .Text

.Text:
	text "@"
	text_ram wStringBuffer1
	text " turned"
	line "its head and let"

	para "out a fighting"
	line "yell!"
	done

VictoryRoadTyphlosionInteraction:
	jumptext .Text

.Text:
	text "@"
	text_ram wStringBuffer1
	line "emitted fire"
	cont "and shouted!"
	done

VictoryRoadFeraligatrInteraction:
	jumptext .Text

.Text:
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "swinging its arms"

	para "around and"
	line "shouting!"
	done

Route1Interaction:
	random 2
	iftrue .interaction2
	jumptext .Text1

.interaction2
	jumptext .Text2

.Text1:
	text "@"
	text_ram wStringBuffer1
	line "wiggled its vine!"
	done

.Text2:
	text "@"
	text_ram wStringBuffer1
	line "snapped its vine!"
	done

Route2CharmeleonInteraction:
	jumptext .Text

.Text:
	text "@"
	text_ram wStringBuffer1
	text " flared"
	line "its fiery tail!"
	done

Route2PikachuInteraction:
	jumptext DancingHappilyText

Route3Interaction:
	jumptext .Text

.Text:
	text "@"
	text_ram wStringBuffer1
	text " fell"
	line "down and got a"
	cont "little frustrated!"
	done

PowerPlantPikachuInteraction:
	random 3
	ifequal 1, .interaction2
	ifequal 2, .interaction3
	jumptext SeemsVeryHappyText

.interaction2
	jumptext .HadFunDancingText

.interaction3
	jumptext .IsSoHappyDanceText

.HadFunDancingText
	text "@"
	text_ram wStringBuffer1
	text " had"
	line "fun dancing a"
	cont "dance!"
	done

.IsSoHappyDanceText
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "so happy,"
	cont "it began to dance!"
	done
