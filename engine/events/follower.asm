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
	; Back where it was caught: a 50% chance of the home line, otherwise
	; the usual location and generic lines.
	call FollowerCaughtHere
	jr nc, .not_home
	call Random
	rrca
	ld hl, FollowerHomeInteraction
	jr c, .got_interaction
.not_home
	call .location
.got_interaction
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
	push hl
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
	ld c, a
	ld a, [hli]
	ld b, a
	or c
	jr z, .type
	push hl
	ld a, [wFollowerSpecies]
	get_species_index
	ld a, l
	cp c
	jr nz, .different
	ld a, h
	cp b
.different
	pop hl
	jr z, .match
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
.next
	pop hl
.skip
	ld de, 7
	add hl, de
	ld a, [hl]
	and a
	jr nz, .loop
	ld hl, DefaultInteraction
	ret
.match
	pop bc
	inc hl
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ret

; Set carry if the follower was caught in the wild or hatched by the
; player (not a gift or trade) at the current landmark, and has been
; away since. Elm's starters are gifts, but New Bark Town still counts
; as their home.
FollowerCaughtHere:
	newfarcall FindPartyFollower
	ld hl, MON_CAUGHTDATA
	add hl, de
	ld a, [hli]
	bit CAUGHT_AWAY_F, a
	jr z, .no
	and CAUGHT_VERB_MASK
	jr z, .verb_ok ; MON_CAUGHT is 0
	cp MON_HATCHED
	jr z, .verb_ok
	cp MON_GIFT
	jr nz, .no
	ld a, [hl]
	and CAUGHT_LOCATION_MASK
	cp LANDMARK_NEW_BARK_TOWN
	jr nz, .no
	push hl
	ld a, [wFollowerSpecies]
	ld hl, .Starters
	call IsSpeciesInArray
	pop hl
	jr nc, .no
.verb_ok
	ld a, [hl]
	and CAUGHT_LOCATION_MASK
	ret z
	ld b, a
	ld a, [wCurLandmark]
	call GetCaughtLandmark
	cp b
	jr nz, .no
	; A link trade keeps the other player's caught data.
	ld hl, MON_ID
	add hl, de
	ld a, [wPlayerID]
	cp [hl]
	jr nz, .no
	inc hl
	ld a, [wPlayerID + 1]
	cp [hl]
	jr nz, .no
	scf
	ret

.no
	and a
	ret

.Starters:
	dw CHIKORITA, BAYLEEF, MEGANIUM
	dw CYNDAQUIL, QUILAVA, TYPHLOSION
	dw TOTODILE, CROCONAW, FERALIGATR
	dw -1

; Set CAUGHT_AWAY_F on each party mon whose caught location is not
; wCurLandmark. Gates (-1) and special maps (0) do not count as leaving.
; Preserves de.
MarkPartyAwayFromHome:
	ld a, [wCurLandmark]
	and a
	ret z
	inc a
	ret z
	dec a
	call GetCaughtLandmark
	ld c, a
	ld a, [wPartyCount]
	and a
	ret z
	ld b, a
	push de
	ld hl, wPartyMon1CaughtLocation
	ld de, PARTYMON_STRUCT_LENGTH
.loop
	ld a, [hl]
	and CAUGHT_LOCATION_MASK
	cp c
	jr z, .next
	dec hl
	assert MON_CAUGHTLOCATION - 1 == MON_CAUGHTTIME
	set CAUGHT_AWAY_F, [hl]
	inc hl
.next
	add hl, de
	dec b
	jr nz, .loop
	pop de
	ret

FollowerHomeInteraction:
	callasm FollowerHop
	random 2
	iftrue .interaction2
	jumptext .Text1

.interaction2
	jumptext .Text2

.Text1
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "happy to be back"
	cont "home!"
	done

.Text2
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "looking around"
	cont "fondly."

	para "It must remember"
	line "this place!"
	done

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

MACRO follower_interaction
	db \1, \2
	dw \3
	db \4
	dw \5
ENDM

; Landmark, optional map number, species (0 checks either type), type, script.
; The scripts run after FollowerGreeting, which loads the nickname.
FollowerInteractions:
	table_width 7
	follower_interaction LANDMARK_ROUTE_29, 0, CHIKORITA, 0, BayleefRoute29Interaction
	follower_interaction LANDMARK_ROUTE_29, 0, BAYLEEF, 0, BayleefRoute29Interaction
	follower_interaction LANDMARK_ROUTE_29, 0, MEGANIUM, 0, BayleefRoute29Interaction
	follower_interaction LANDMARK_ROUTE_30, 0, TOTODILE, 0, CroconawRoute30Interaction
	follower_interaction LANDMARK_ROUTE_30, 0, CROCONAW, 0, CroconawRoute30Interaction
	follower_interaction LANDMARK_ROUTE_30, 0, FERALIGATR, 0, CroconawRoute30Interaction
	follower_interaction LANDMARK_ROUTE_31, 0, CYNDAQUIL, 0, QuilavaRoute31Interaction
	follower_interaction LANDMARK_ROUTE_31, 0, QUILAVA, 0, QuilavaRoute31Interaction
	follower_interaction LANDMARK_ROUTE_31, 0, TYPHLOSION, 0, QuilavaRoute31Interaction
	follower_interaction LANDMARK_DARK_CAVE, 0, 0, ICE, DarkCaveInteraction
	follower_interaction LANDMARK_SPROUT_TOWER, 0, BELLSPROUT, 0, BellsproutSproutTowerInteraction
	follower_interaction LANDMARK_RUINS_OF_ALPH, 0, UNOWN, 0, UnownRuinsOfAlphInteraction
	follower_interaction LANDMARK_AZALEA_TOWN, 0, 0, FIRE, AzaleaTownInteraction
	follower_interaction LANDMARK_SLOWPOKE_WELL, 0, SLOWPOKE, 0, SlowPokeWellInteraction
	follower_interaction LANDMARK_SLOWPOKE_WELL, 0, SLOWBRO, 0, SlowPokeWellInteraction
	follower_interaction LANDMARK_SLOWPOKE_WELL, 0, SLOWKING, 0, SlowPokeWellSlowkingInteraction
	follower_interaction LANDMARK_SLOWPOKE_WELL, 0, 0, FIRE, SlowPokeWellFireMonInteraction
	follower_interaction LANDMARK_SLOWPOKE_WELL, 0, 0, WATER, SlowPokeWellWaterMonInteraction
	follower_interaction LANDMARK_ILEX_FOREST, 0, CELEBI, 0, IlexForestCelebiInteraction
	follower_interaction LANDMARK_ILEX_FOREST, 0, FARFETCH_D, 0, IlexForestFarfetchdInteraction
	follower_interaction LANDMARK_ILEX_FOREST, 0, HERACROSS, 0, HeracrossInteraction
	follower_interaction LANDMARK_ROUTE_36, 0, SUDOWOODO, 0, Route36Interaction
	follower_interaction LANDMARK_GOLDENROD_CITY, MAP_GOLDENROD_GYM, CLEFAIRY, 0, GoldenrodGymInteraction
	follower_interaction LANDMARK_RADIO_TOWER, 0, 0, ELECTRIC, RadioTowerElectricInteraction
	follower_interaction LANDMARK_RADIO_TOWER, 0, 0, GHOST, RadioTowerGhostInteraction
	follower_interaction LANDMARK_NATIONAL_PARK, 0, 0, BUG, NationalParkInteraction
	follower_interaction LANDMARK_ECRUTEAK_CITY, MAP_DANCE_THEATER, BELLOSSOM, 0, DanceTheaterBellossomInteraction
	follower_interaction LANDMARK_BURNED_TOWER, 0, RAIKOU, 0, BurnedTowerLegendaryDogInteraction
	follower_interaction LANDMARK_BURNED_TOWER, 0, ENTEI, 0, BurnedTowerLegendaryDogInteraction
	follower_interaction LANDMARK_BURNED_TOWER, 0, SUICUNE, 0, BurnedTowerLegendaryDogInteraction
	follower_interaction LANDMARK_BURNED_TOWER, 0, HO_OH, 0, BurnedTowerHoOhInteraction
	follower_interaction LANDMARK_TIN_TOWER, 0, HO_OH, 0, TinTowerInteraction
	follower_interaction LANDMARK_ROUTE_38, 0, TAUROS, 0, Route38TaurosInteraction
	follower_interaction LANDMARK_ROUTE_39, 0, MILTANK, 0, Route39MiltankInteraction
	follower_interaction LANDMARK_LIGHTHOUSE, 0, AMPHAROS, 0, LighthouseInteraction
	follower_interaction LANDMARK_ROUTE_41, 0, POLIWAG, 0, PoliwhirlInteraction
	follower_interaction LANDMARK_ROUTE_41, 0, POLIWHIRL, 0, PoliwhirlInteraction
	follower_interaction LANDMARK_ROUTE_41, 0, POLIWRATH, 0, PoliwhirlInteraction
	follower_interaction LANDMARK_ROUTE_41, 0, POLITOED, 0, PoliwhirlInteraction
	follower_interaction LANDMARK_WHIRL_ISLANDS, 0, POLIWAG, 0, PoliwhirlInteraction
	follower_interaction LANDMARK_WHIRL_ISLANDS, 0, POLIWHIRL, 0, PoliwhirlInteraction
	follower_interaction LANDMARK_WHIRL_ISLANDS, 0, POLIWRATH, 0, PoliwhirlInteraction
	follower_interaction LANDMARK_WHIRL_ISLANDS, 0, POLITOED, 0, PoliwhirlInteraction
	follower_interaction LANDMARK_WHIRL_ISLANDS, 0, LUGIA, 0, WhirlIslandsLugiaInteraction
	follower_interaction LANDMARK_WHIRL_ISLANDS, 0, 0, WATER, WhirlIslandsWaterMonInteraction
	follower_interaction LANDMARK_ROUTE_45, 0, 0, ROCK, Route45Interaction
	follower_interaction LANDMARK_ROUTE_34, 0, DITTO, 0, Route34DittoInteraction
	follower_interaction LANDMARK_LAKE_OF_RAGE, 0, MAGIKARP, 0, LakeOfRageMagikarpInteraction
	follower_interaction LANDMARK_LAKE_OF_RAGE, 0, GYARADOS, 0, LakeOfRageGyradosInteraction
	follower_interaction LANDMARK_ICE_PATH, 0, 0, ICE, ColdIceMonInteraction
	follower_interaction LANDMARK_ICE_PATH, 0, 0, GRASS, ColdGrassMonInteraction
	follower_interaction LANDMARK_MAHOGANY_TOWN, MAP_MAHOGANY_GYM, 0, ICE, ColdIceMonInteraction
	follower_interaction LANDMARK_MAHOGANY_TOWN, MAP_MAHOGANY_GYM, 0, GRASS, ColdGrassMonInteraction
	follower_interaction LANDMARK_DRAGONS_DEN, 0, 0, DRAGON, DragonsDenInteraction
	follower_interaction LANDMARK_VICTORY_ROAD, 0, MEGANIUM, 0, VictoryRoadMeganiumInteraction
	follower_interaction LANDMARK_VICTORY_ROAD, 0, TYPHLOSION, 0, VictoryRoadTyphlosionInteraction
	follower_interaction LANDMARK_VICTORY_ROAD, 0, FERALIGATR, 0, VictoryRoadFeraligatrInteraction
	follower_interaction LANDMARK_ROUTE_1, 0, BULBASAUR, 0, Route1Interaction
	follower_interaction LANDMARK_ROUTE_1, 0, IVYSAUR, 0, Route1Interaction
	follower_interaction LANDMARK_ROUTE_1, 0, VENUSAUR, 0, Route1Interaction
	follower_interaction LANDMARK_ROUTE_2, 0, CHARMANDER, 0, Route2CharmeleonInteraction
	follower_interaction LANDMARK_ROUTE_2, 0, CHARMELEON, 0, Route2CharmeleonInteraction
	follower_interaction LANDMARK_ROUTE_2, 0, CHARIZARD, 0, Route2CharmeleonInteraction
	follower_interaction LANDMARK_ROUTE_2, 0, PIKACHU, 0, Route2PikachuInteraction
	follower_interaction LANDMARK_ROUTE_2, 0, RAICHU, 0, Route2PikachuInteraction
	follower_interaction LANDMARK_ROUTE_2, 0, HERACROSS, 0, HeracrossInteraction
	follower_interaction LANDMARK_ROUTE_3, 0, SQUIRTLE, 0, Route3Interaction
	follower_interaction LANDMARK_ROUTE_3, 0, WARTORTLE, 0, Route3Interaction
	follower_interaction LANDMARK_ROUTE_3, 0, BLASTOISE, 0, Route3BlastoiseInteraction
	follower_interaction LANDMARK_POWER_PLANT, 0, PIKACHU, 0, PowerPlantPikachuInteraction
	follower_interaction LANDMARK_POWER_PLANT, 0, RAICHU, 0, PowerPlantPikachuInteraction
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
	callasm FollowerPickGenericText
	iffalse .no_hop
	callasm FollowerHop
.no_hop
	opentext
	repeattext -1, -1
	waitbutton
	closetext
	end

DEF FOLLOWER_TIER_LINES EQU 6
DEF FOLLOWER_WEATHER_GENERIC_LINES EQU 3
DEF FOLLOWER_WEATHER_TYPES EQU 3 ; liked types, then as many disliked types
DEF FOLLOWER_WEATHER_ENTRY_SIZE EQU FOLLOWER_WEATHER_TYPES * 2 + (2 + FOLLOWER_WEATHER_GENERIC_LINES) * 2

; Point wScriptText* at a generic line. Active weather gets a 50% chance
; of a weather line, otherwise the line comes from the friendship pool.
; Sets hScriptVar to TRUE when the follower should hop.
FollowerPickGenericText:
	ld a, [wFollowerSpecies]
	ldh [hCurSpecies], a
	call GetBaseData
	ld a, [wFieldWeather]
	cp WEATHER_CHERRY_BLOSSOMS
	jr nz, .not_blossoms
	ld a, WEATHER_HAIL + 1
.not_blossoms
	and a
	jr z, .friendship
	cp WEATHER_HAIL + 2
	jr nc, .friendship
	ld c, a
	call Random ; preserves bc
	rrca
	jr c, .friendship
	ld a, c
	dec a
	ld hl, FollowerWeatherLines
	ld bc, FOLLOWER_WEATHER_ENTRY_SIZE
	call AddNTimes
	; A follower with both a liked and a disliked type gets a generic line.
	ld d, h
	ld e, l
	call .MatchTypeList
	jr nz, .not_liked ; de now points at the disliked types
	ld a, l
	add FOLLOWER_WEATHER_TYPES
	ld e, a
	ld a, h
	adc 0
	ld d, a
	call .MatchTypeList
	jr nz, .liked
	jr .generic

.not_liked
	call .MatchTypeList
	jr z, .disliked
.generic
	push hl
	ld a, FOLLOWER_WEATHER_GENERIC_LINES
	call RandomRange
	pop hl
	add 2 ; skip the liked and disliked pointers
	ld b, FALSE
	jr .weather_line

.liked
	xor a
	ld b, TRUE
	jr .weather_line

.disliked
	ld a, 1
	ld b, FALSE
.weather_line
	add a
	add FOLLOWER_WEATHER_TYPES * 2 ; skip the type bytes
	ld e, a
	ld d, 0
	add hl, de
	jr .got_pointer

.friendship
	newfarcall FindPartyFollower
	ld hl, MON_HAPPINESS
	add hl, de
	ld a, [hl]
	ld hl, FollowerFriendshipLines
	ld de, FOLLOWER_TIER_LINES * 2
	ld b, FALSE
	cp 50
	jr c, .got_tier
	ld b, TRUE
	add hl, de
	cp 150
	jr c, .got_tier
	add hl, de
	cp 220
	jr c, .got_tier
	add hl, de
.got_tier
	push hl
	ld a, FOLLOWER_TIER_LINES
	call RandomRange ; preserves bc
	pop hl
	add a
	ld e, a
	ld d, 0
	add hl, de
.got_pointer
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, BANK(@)
	ld [wScriptTextBank], a
	ld a, l
	ld [wScriptTextAddr], a
	ld a, h
	ld [wScriptTextAddr + 1], a
	ld a, b
	ldh [hScriptVar], a
	ret

; z if any of the FOLLOWER_WEATHER_TYPES types at de is one of the
; follower's. On nz, de points past the list.
.MatchTypeList:
	ld b, FOLLOWER_WEATHER_TYPES
.match_loop
	ld a, [de]
	inc de
	call .IsFollowerType
	ret z
	dec b
	jr nz, .match_loop
	inc b ; nz
	ret

; z if a is one of the follower's types. -1 never matches.
.IsFollowerType:
	ld c, a
	ld a, [wBaseType1]
	cp c
	ret z
	ld a, [wBaseType2]
	cp c
	ret

; Below 50, 50-149, 150-219, 220 and up. The lowest tier does not hop.
FollowerFriendshipLines:
	dw .Low1, .Low2, .Low3, .Low4, .Low5, .Low6
	dw .Mid1, .Mid2, .Mid3, .Mid4, .Mid5, .Mid6
	dw .High1, .High2, .High3, .High4, .High5, .High6
	dw .Max1, .Max2, .Max3, .Max4, .Max5, .Max6
	assert @ - FollowerFriendshipLines == 4 * FOLLOWER_TIER_LINES * 2

.Low1
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "glancing away from"
	cont "you."
	done

.Low2
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "keeping its"
	cont "distance…"
	done

.Low3
	text "@"
	text_ram wStringBuffer1
	text " doesn't"
	line "seem to want to"
	cont "be petted."
	done

.Low4
	text "@"
	text_ram wStringBuffer1
	text " turned"
	line "away with a huff."
	done

.Low5
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "watching you"
	cont "warily."
	done

.Low6
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "pretending not to"
	cont "notice you."
	done

.Mid1
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "happy to be with"
	cont "you!"
	done

.Mid2
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "looking around"
	cont "curiously."
	done

.Mid3
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "sniffing at your"
	cont "feet."
	done

.Mid4
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "to be in a good"
	cont "mood."
	done

.Mid5
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "waiting to see"
	cont "what you'll do."
	done

.Mid6
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "enjoying the walk."
	done

.High1
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "smiling at you!"
	done

.High2
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "nuzzling your"
	cont "hand."
	done

.High3
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "very happy to be"
	cont "with you!"
	done

.High4
	text "@"
	text_ram wStringBuffer1
	text " wants"
	line "to keep going!"
	done

.High5
	text "@"
	text_ram wStringBuffer1
	text " cried"
	line "out cheerfully!"
	done

.High6
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "walking in step"
	cont "with you."
	done

.Max1
	text "@"
	text_ram wStringBuffer1
	text " loves"
	line "you very much!"
	done

.Max2
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "gazing at you"
	cont "adoringly."
	done

.Max3
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "snuggling up to"
	cont "you happily!"
	done

.Max4
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "to trust you"
	cont "completely."
	done

.Max5
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "jumping for joy"
	cont "around you!"
	done

.Max6
	text "@"
	text_ram wStringBuffer1
	text " wants"
	line "to be with you"
	cont "forever!"
	done

; Rain, sun, sandstorm, snow (WEATHER_HAIL), cherry blossoms.
; FOLLOWER_WEATHER_TYPES liked types, then as many disliked types (-1 for
; none), then the liked line, the disliked line and
; FOLLOWER_WEATHER_GENERIC_LINES generic lines.
FollowerWeatherLines:
	db WATER, GRASS, -1,    FIRE, GROUND, -1
	dw .RainLiked, .RainDisliked, .Rain1, .Rain2, .Rain3
	assert @ - FollowerWeatherLines == FOLLOWER_WEATHER_ENTRY_SIZE
	db FIRE, GRASS, -1,     ICE, WATER, -1
	dw .SunLiked, .SunDisliked, .Sun1, .Sun2, .Sun3
	db ROCK, GROUND, STEEL, -1, -1, -1
	dw .SandLiked, .Sand1, .Sand1, .Sand2, .Sand3
	db ICE, -1, -1,         FIRE, GRASS, -1
	dw .SnowLiked, .SnowDisliked, .Snow1, .Snow2, .Snow3
	db GRASS, -1, -1,       -1, -1, -1
	dw .BlossomLiked, .Blossom1, .Blossom1, .Blossom2, .Blossom3
	assert @ - FollowerWeatherLines == (WEATHER_HAIL + 1) * FOLLOWER_WEATHER_ENTRY_SIZE

.RainLiked
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "splashing happily"
	cont "in the puddles!"
	done

.RainDisliked
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "miserable in the"
	cont "rain…"
	done

.Rain1
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "shaking off the"
	cont "rain."
	done

.Rain2
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "trying to stay"
	cont "out of the rain."
	done

.Rain3
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "watching the rain"
	cont "fall."
	done

.SunLiked
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "soaking up the"
	cont "sun happily!"
	done

.SunDisliked
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "struggling in the"
	cont "heat…"
	done

.Sun1
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "squinting at the"
	cont "bright sun."
	done

.Sun2
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "basking in the"
	cont "sunshine."
	done

.Sun3
	text "@"
	text_ram wStringBuffer1
	text " seems"
	line "a little warm."
	done

.SandLiked
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "unbothered by the"
	cont "sandstorm."
	done

.Sand1
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "squinting against"
	cont "the sand."
	done

.Sand2
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "shielding its"
	cont "eyes from sand."
	done

.Sand3
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "covered in sand!"
	done

.SnowLiked
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "playing happily"
	cont "in the snow!"
	done

.SnowDisliked
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "huddling close to"
	cont "you for warmth."
	done

.Snow1
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "shivering a"
	cont "little."
	done

.Snow2
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "watching the snow"
	cont "fall."
	done

.Snow3
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "trying to catch"
	cont "snowflakes!"
	done

.BlossomLiked
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "dancing among the"
	cont "petals!"
	done

.Blossom1
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "watching the"
	cont "petals fall."
	done

.Blossom2
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "chasing the"
	cont "falling petals!"
	done

.Blossom3
	text "@"
	text_ram wStringBuffer1
	text " has a"
	line "petal on its"
	cont "head."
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
	text_start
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

SlowPokeWellSlowkingInteraction:
	jumptext .Text

.Text
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "watching over the"
	cont "Slowpoke wisely."
	done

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

IlexForestFarfetchdInteraction:
	callasm .CheckLeek
	iftrue .leek
	jumptext DancingHappilyText

.leek
	jumptext .LeekText

.CheckLeek:
	newfarcall FindPartyFollower
	ld hl, MON_ITEM
	add hl, de
	ld a, [hl]
	cp LEEK
	ld a, FALSE
	jr nz, .got_leek
	inc a ; TRUE
.got_leek
	ldh [hScriptVar], a
	ret

.LeekText
	text "@"
	text_ram wStringBuffer1
	text " is"
	line "happily waving"
	cont "the Leek around"
	para "and singing."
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

DanceTheaterBellossomInteraction:
	jumptext .Text

.Text
	text "@"
	text_ram wStringBuffer1
	text " danced"
	line "better than the"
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
	text_start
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
	text_start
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
	text_start
	line "suddenly barked!"
	done

.LooksExcitedText
	text "@"
	text_ram wStringBuffer1
	text_start
	line "looks excited!"
	done

.SuddenlyHowled
	text "@"
	text_ram wStringBuffer1
	text_start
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
	text_start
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
	text_start
	line "wiggled its vine!"
	done

.Text2:
	text "@"
	text_ram wStringBuffer1
	text_start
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

Route3BlastoiseInteraction:
	jumptext .Text

.Text:
	text "@"
	text_ram wStringBuffer1
	text " started"
	line "flexing its"
	cont "cannons."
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
