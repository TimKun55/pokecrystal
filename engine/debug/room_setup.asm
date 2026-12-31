DebugRadioSetup::
	opentext
	givepoke MEW, 49
	callasm DebugSetFirstMonMoves
	loadmem wPartyMon1PP + 0, 40
	loadmem wPartyMon1PP + 1, 35
	loadmem wPartyMon1PP + 2, 25
	loadmem wPartyMon1PP + 3, 5
	closetext
	callasm DebugGiveEachTM
	callasm DebugSelectFollower

	setflag ENGINE_FLYPOINT_PLAYERS_HOUSE
	setflag ENGINE_FLYPOINT_PALLET
	setflag ENGINE_FLYPOINT_VIRIDIAN
	setflag ENGINE_FLYPOINT_PEWTER
	setflag ENGINE_FLYPOINT_MT_MOON
	setflag ENGINE_FLYPOINT_CERULEAN
	setflag ENGINE_FLYPOINT_ROCK_TUNNEL
	setflag ENGINE_FLYPOINT_VERMILION
	setflag ENGINE_FLYPOINT_LAVENDER
	setflag ENGINE_FLYPOINT_SAFFRON
	setflag ENGINE_FLYPOINT_CELADON
	setflag ENGINE_FLYPOINT_FUCHSIA
	setflag ENGINE_FLYPOINT_CINNABAR
	setflag ENGINE_FLYPOINT_INDIGO_PLATEAU
	setflag ENGINE_FLYPOINT_NEW_BARK
	setflag ENGINE_FLYPOINT_CHERRYGROVE
	setflag ENGINE_FLYPOINT_VIOLET
	setflag ENGINE_FLYPOINT_AZALEA
	setflag ENGINE_FLYPOINT_CIANWOOD
	setflag ENGINE_FLYPOINT_GOLDENROD
	setflag ENGINE_FLYPOINT_OLIVINE
	setflag ENGINE_FLYPOINT_BATTLE_TOWER
	setflag ENGINE_FLYPOINT_ECRUTEAK
	setflag ENGINE_FLYPOINT_MAHOGANY
	setflag ENGINE_FLYPOINT_LAKE_OF_RAGE
	setflag ENGINE_FLYPOINT_BLACKTHORN
	setflag ENGINE_FLYPOINT_MT_SILVER
	setflag ENGINE_FLYPOINT_JOHTO_SAFARI_ZONE
	setflag ENGINE_POKEGEAR
	setflag ENGINE_PHONE_CARD
	setflag ENGINE_MAP_CARD
	setflag ENGINE_RADIO_CARD
	setflag ENGINE_EXPN_CARD
	setflag ENGINE_POKEDEX
	setflag ENGINE_MOVEDEX

	givemoney YOUR_MONEY, MAX_MONEY
	giveitem TYPE_CHART
	giveitem BICYCLE
	clearflag ENGINE_BIKE_SHOP_CALL_ENABLED
	setevent EVENT_GOT_BICYCLE
	giveitem COIN_CASE
	givecoins MAX_COINS
	giveitem OLD_ROD
	giveitem GOOD_ROD
	giveitem SUPER_ROD
	giveitem RARE_CANDY, MAX_ITEM_STACK
	giveitem MAX_REPEL, MAX_ITEM_STACK
	giveitem ESCAPE_ROPE, MAX_ITEM_STACK
	giveitem MASTER_BALL, MAX_ITEM_STACK
	giveitem POKE_BALL, MAX_ITEM_STACK
	giveitem GREAT_BALL, MAX_ITEM_STACK
	giveitem ULTRA_BALL, MAX_ITEM_STACK

	addcellnum PHONE_MUM
	setmapscene PLAYERS_HOUSE_1F, SCENE_PLAYERSHOUSE1F_NOOP
	setmapscene NEW_BARK_TOWN, SCENE_NEWBARKTOWN_NOOP
	setevent EVENT_PLAYERS_HOUSE_MUM_1
	clearevent EVENT_PLAYERS_HOUSE_MUM_2
	setevent EVENT_GOT_A_POKEMON_FROM_ELM
	setevent EVENT_LISTENED_TO_INITIAL_RADIO
	special HealParty
	warp NONE, 0, 0
	end

DebugGiveEachTM:
	ld hl, wTMsHMs
	ld b, NUM_TMS
	ld a, 1
.loop
	ld [hli], a
	dec b
	jr nz, .loop
	ret

; Like ShowStarterFollower: only when Mew is the sole party member.
; The warp at the end of DebugRadioSetup then shows it.
DebugSelectFollower:
	ld a, [wPartyCount]
	cp 1
	ret nz
	ld [wSelectedFollower], a
	ret

DebugSetFirstMonMoves:
	ld hl, .Moves
	ld de, wPartyMon1Moves
	ld b, NUM_MOVES
.loop
	ld a, [hli]
	push hl
	ld h, [hl]
	ld l, a
	get_move_id
	pop hl
	inc hl
	ld [de], a
	inc de
	dec b
	jr nz, .loop
	ret

.Moves:
	dw FLY, SURF, CUT, THUNDERBOLT
