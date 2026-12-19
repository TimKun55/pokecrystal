	object_const_def
	const SAFARIZONEWESTRESTHOUSE2_FAT_GUY

SafariZoneWestRestHouse2_MapScripts:
	def_scene_scripts

	def_callbacks
	
SafariZoneWestRestHouse2FatGuy:
	faceplayer
	opentext
	checkevent EVENT_GOT_GOLD_CAPS_FROM_SAFARI_ZONE_GUY
	iftrue .GotGoldCaps
	writetext SafariZoneWestRestHouse2FatGuyText
	promptbutton
	verbosegiveitem GOLD_BOTTLE_CAP, 3
	iffalse .NoRoom
	setevent EVENT_GOT_GOLD_CAPS_FROM_SAFARI_ZONE_GUY
.GotGoldCaps:
	writetextend SafariZoneWestRestHouse2FatGuyAfterText

.NoRoom:
	closetext
	end

SafariZoneWestRestHouse2PokemonJournalScript:
	jumpstd DifficultBookshelfScript
	
SafariZoneWestRestHouse2FatGuyText:
	text "Hi there!"
	line "As a reward for"
	cont "reaching this"
	cont "Rest House, have"
	cont "this HM as a"
	cont "reward!"

	para "… … …"
	
	para "Wait, you've"
	line "already got one?"
	
	para "Hmm… Then how"
	line "about these"
	cont "instead?"
	done

SafariZoneWestRestHouse2FatGuyAfterText:
	text "Show those Gold"
	line "Caps to Mr. Hyper"

	para "upstairs in any"
	line "#mon Center!"
	done
	
SafariZoneWestRestHouse2_MapEvents:

	def_warp_events
	warp_event  2,  7, SAFARI_ZONE_WEST, 8
	warp_event  3,  7, SAFARI_ZONE_WEST, 8

	def_coord_events

	def_bg_events
	bg_event  4,  1, BGEVENT_READ, SafariZoneWestRestHouse2PokemonJournalScript
	bg_event  5,  1, BGEVENT_READ, SafariZoneWestRestHouse2PokemonJournalScript
	bg_event  6,  1, BGEVENT_READ, SafariZoneWestRestHouse2PokemonJournalScript
	bg_event  7,  1, BGEVENT_READ, SafariZoneWestRestHouse2PokemonJournalScript

	def_object_events
	object_event  2,  4, SPRITE_FAT_GUY, SPRITEMOVEDATA_STANDING_DOWN, 1, 1, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, SafariZoneWestRestHouse2FatGuy, -1
	