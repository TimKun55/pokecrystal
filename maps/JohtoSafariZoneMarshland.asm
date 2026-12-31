	object_const_def
	const JOHTOSAFARIZONEMARSHLAND_FISHER
	const JOHTOSAFARIZONEMARSHLAND_BUG_CATCHER
	const JOHTOSAFARIZONEMARSHLAND_POKE_BALL1
	const JOHTOSAFARIZONEMARSHLAND_POKE_BALL2

JohtoSafariZoneMarshland_MapScripts:
	def_scene_scripts

	def_callbacks

JohtoSafariZoneMarshlandFisherScript:
	jumptextfaceplayer JohtoSafariZoneMarshlandFisherText

JohtoSafariZoneMarshlandBugCatcherScript:
	jumptextfaceplayer JohtoSafariZoneMarshlandBugCatcherText

JohtoSafariZoneMarshlandMaxElixer:
	itemball MAX_ELIXER

JohtoSafariZoneMarshlandCalcium:
	itemball CALCIUM

JohtoSafariZoneMarshlandHiddenBigMushroom:
	hiddenitem BIG_MUSHROOM, EVENT_JOHTO_SAFARI_ZONE_MARSHLAND_HIDDEN_BIG_MUSHROOM

JohtoSafariZoneMarshlandWestSign:
	jumptext JohtoSafariZoneMarshlandWestSignText

JohtoSafariZoneMarshlandSouthSign:
	jumptext JohtoSafariZoneMarshlandSouthSignText

JohtoSafariZoneMarshlandEastSign:
	jumptext JohtoSafariZoneMarshlandEastSignText

JohtoSafariZoneMarshlandFisherText:
	text "Shhh! Slowpoke"
	line "swim here."

	para "They're yellow and"
	line "pink, you know."
	done

JohtoSafariZoneMarshlandBugCatcherText:
	text "I came here for a"
	line "Yanma."

	para "They're so quick!"
	line "My socks are"
	cont "soaked, too."
	done

JohtoSafariZoneMarshlandWestSignText:
	text "Johto Safari Zone"
	line "Misty Marshland"

	para "South: Desert"
	done

JohtoSafariZoneMarshlandSouthSignText:
	text "Johto Safari Zone"
	line "Misty Marshland"

	para "South: Plains"
	done

JohtoSafariZoneMarshlandEastSignText:
	text "Johto Safari Zone"
	line "Misty Marshland"

	para "East: Snowy Peaks"
	done

JohtoSafariZoneMarshland_MapEvents:
	def_warp_events
	warp_event  8, 29, JOHTO_SAFARI_ZONE_DESERT, 3
	warp_event  9, 29, JOHTO_SAFARI_ZONE_DESERT, 4
	warp_event 26, 29, JOHTO_SAFARI_ZONE_PLAINS, 7
	warp_event 27, 29, JOHTO_SAFARI_ZONE_PLAINS, 8
	warp_event 35, 18, JOHTO_SAFARI_ZONE_PEAKS, 3
	warp_event 35, 19, JOHTO_SAFARI_ZONE_PEAKS, 4

	def_coord_events

	def_bg_events
	bg_event 10, 28, BGEVENT_READ, JohtoSafariZoneMarshlandWestSign
	bg_event 28, 26, BGEVENT_READ, JohtoSafariZoneMarshlandSouthSign
	bg_event 32, 16, BGEVENT_READ, JohtoSafariZoneMarshlandEastSign
	bg_event  2, 10, BGEVENT_ITEM, JohtoSafariZoneMarshlandHiddenBigMushroom

	def_object_events
	object_event 16, 26, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneMarshlandFisherScript, -1
	object_event 30, 15, SPRITE_BUG_CATCHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneMarshlandBugCatcherScript, -1
	object_event 24, 18, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, JohtoSafariZoneMarshlandMaxElixer, EVENT_JOHTO_SAFARI_ZONE_MARSHLAND_MAX_ELIXER
	object_event 21,  5, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, JohtoSafariZoneMarshlandCalcium, EVENT_JOHTO_SAFARI_ZONE_MARSHLAND_CALCIUM
