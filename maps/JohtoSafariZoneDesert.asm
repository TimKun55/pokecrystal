	object_const_def
	const JOHTOSAFARIZONEDESERT_HIKER
	const JOHTOSAFARIZONEDESERT_COOLTRAINER_F
	const JOHTOSAFARIZONEDESERT_POKE_BALL1
	const JOHTOSAFARIZONEDESERT_POKE_BALL2

JohtoSafariZoneDesert_MapScripts:
	def_scene_scripts

	def_callbacks

JohtoSafariZoneDesertHikerScript:
	jumptextfaceplayer JohtoSafariZoneDesertHikerText

JohtoSafariZoneDesertCooltrainerFScript:
	jumptextfaceplayer JohtoSafariZoneDesertCooltrainerFText

JohtoSafariZoneDesertBrightpowder:
	itemball BRIGHTPOWDER

JohtoSafariZoneDesertMaxEther:
	itemball MAX_ETHER

JohtoSafariZoneDesertHiddenThickClub:
	hiddenitem THICK_CLUB, EVENT_JOHTO_SAFARI_ZONE_DESERT_HIDDEN_THICK_CLUB

JohtoSafariZoneDesertEastSign:
	jumptext JohtoSafariZoneDesertEastSignText

JohtoSafariZoneDesertNorthSign:
	jumptext JohtoSafariZoneDesertNorthSignText

JohtoSafariZoneDesertHikerText:
	text "I got sand in my"
	line "boots."

	para "I'd swear the"
	line "Diglett here have"
	cont "hair!"
	done

JohtoSafariZoneDesertCooltrainerFText:
	text "The Tauros here"
	line "are fire-type."

	para "They like the"
	line "heat more than"
	cont "I do!"
	done

JohtoSafariZoneDesertEastSignText:
	text "Johto Safari Zone"
	line "Dry Desert"

	para "North: Marshland"
	line "East: Plains"
	done

JohtoSafariZoneDesertNorthSignText:
	text "Johto Safari Zone"
	line "Dry Desert"

	para "North: Marshland"
	done

JohtoSafariZoneDesert_MapEvents:
	def_warp_events
	warp_event 37, 26, JOHTO_SAFARI_ZONE_PLAINS, 5
	warp_event 37, 27, JOHTO_SAFARI_ZONE_PLAINS, 6
	warp_event 28,  8, JOHTO_SAFARI_ZONE_MARSHLAND, 1
	warp_event 29,  8, JOHTO_SAFARI_ZONE_MARSHLAND, 2

	def_coord_events

	def_bg_events
	bg_event 34, 26, BGEVENT_READ, JohtoSafariZoneDesertEastSign
	bg_event 26, 10, BGEVENT_READ, JohtoSafariZoneDesertNorthSign
	bg_event  5, 29, BGEVENT_ITEM, JohtoSafariZoneDesertHiddenThickClub

	def_object_events
	object_event 33, 28, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneDesertHikerScript, -1
	object_event 15, 11, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneDesertCooltrainerFScript, -1
	object_event 32, 22, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, JohtoSafariZoneDesertBrightpowder, EVENT_JOHTO_SAFARI_ZONE_DESERT_BRIGHTPOWDER
	object_event  9, 21, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, JohtoSafariZoneDesertMaxEther, EVENT_JOHTO_SAFARI_ZONE_DESERT_MAX_ETHER
