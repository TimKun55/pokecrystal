	object_const_def
	const JOHTOSAFARIZONEPLAINS_GENTLEMAN
	const JOHTOSAFARIZONEPLAINS_YOUNGSTER
	const JOHTOSAFARIZONEPLAINS_POKE_BALL1
	const JOHTOSAFARIZONEPLAINS_POKE_BALL2

JohtoSafariZonePlains_MapScripts:
	def_scene_scripts

	def_callbacks

JohtoSafariZonePlainsGentlemanScript:
	jumptextfaceplayer JohtoSafariZonePlainsGentlemanText

JohtoSafariZonePlainsYoungsterScript:
	jumptextfaceplayer JohtoSafariZonePlainsYoungsterText

JohtoSafariZonePlainsRareCandy:
	itemball RARE_CANDY

JohtoSafariZonePlainsZinc:
	itemball ZINC

JohtoSafariZonePlainsHiddenRevive:
	hiddenitem REVIVE, EVENT_JOHTO_SAFARI_ZONE_PLAINS_HIDDEN_REVIVE

JohtoSafariZonePlainsMainSign:
	jumptext JohtoSafariZonePlainsMainSignText

JohtoSafariZonePlainsWestSign:
	jumptext JohtoSafariZonePlainsWestSignText

JohtoSafariZonePlainsGentlemanText:
	text "A Ponyta with no"
	line "flames! Its mane"
	cont "looks like clouds."
	done

JohtoSafariZonePlainsYoungsterText:
	text "You can see all of"
	line "the Plains from up"
	cont "here!"
	done

JohtoSafariZonePlainsMainSignText:
	text "Johto Safari Zone"
	line "Wide Plains"

	para "North: Marshland"
	line "West: Desert"
	cont "East: Snowy Peaks"
	done

JohtoSafariZonePlainsWestSignText:
	text "Johto Safari Zone"
	line "Wide Plains"

	para "West: Desert"
	done

JohtoSafariZonePlains_MapEvents:
	def_warp_events
	warp_event 18, 25, JOHTO_SAFARI_ZONE_ENTRANCE, 3
	warp_event 19, 25, JOHTO_SAFARI_ZONE_ENTRANCE, 4
	warp_event 33, 10, JOHTO_SAFARI_ZONE_PEAKS, 1
	warp_event 33, 11, JOHTO_SAFARI_ZONE_PEAKS, 2
	warp_event  4, 14, JOHTO_SAFARI_ZONE_DESERT, 1
	warp_event  4, 15, JOHTO_SAFARI_ZONE_DESERT, 2
	warp_event 14,  4, JOHTO_SAFARI_ZONE_MARSHLAND, 3
	warp_event 15,  4, JOHTO_SAFARI_ZONE_MARSHLAND, 4

	def_coord_events

	def_bg_events
	bg_event 18, 22, BGEVENT_READ, JohtoSafariZonePlainsMainSign
	bg_event  6, 12, BGEVENT_READ, JohtoSafariZonePlainsWestSign
	bg_event 30, 17, BGEVENT_ITEM, JohtoSafariZonePlainsHiddenRevive

	def_object_events
	object_event 21, 23, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZonePlainsGentlemanScript, -1
	object_event 25,  8, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZonePlainsYoungsterScript, -1
	object_event 30,  7, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, JohtoSafariZonePlainsRareCandy, EVENT_JOHTO_SAFARI_ZONE_PLAINS_RARE_CANDY
	object_event  5, 20, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, JohtoSafariZonePlainsZinc, EVENT_JOHTO_SAFARI_ZONE_PLAINS_ZINC
