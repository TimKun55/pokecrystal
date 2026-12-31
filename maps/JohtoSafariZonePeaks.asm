	object_const_def
	const JOHTOSAFARIZONEPEAKS_LASS
	const JOHTOSAFARIZONEPEAKS_GRAMPS
	const JOHTOSAFARIZONEPEAKS_POKE_BALL1
	const JOHTOSAFARIZONEPEAKS_POKE_BALL2

JohtoSafariZonePeaks_MapScripts:
	def_scene_scripts

	def_callbacks

JohtoSafariZonePeaksLassScript:
	jumptextfaceplayer JohtoSafariZonePeaksLassText

JohtoSafariZonePeaksGrampsScript:
	jumptextfaceplayer JohtoSafariZonePeaksGrampsText

JohtoSafariZonePeaksIceStone:
	itemball ICE_STONE

JohtoSafariZonePeaksIron:
	itemball IRON

JohtoSafariZonePeaksHiddenStarPiece:
	hiddenitem STAR_PIECE, EVENT_JOHTO_SAFARI_ZONE_PEAKS_HIDDEN_STAR_PIECE

JohtoSafariZonePeaksUpperSign:
	jumptext JohtoSafariZonePeaksUpperSignText

JohtoSafariZonePeaksLowerSign:
	jumptext JohtoSafariZonePeaksLowerSignText

JohtoSafariZonePeaksLassText:
	text "Watch out! That"
	line "Geodude gave me a"
	cont "shock!"
	done

JohtoSafariZonePeaksGrampsText:
	text "I walked up here"
	line "every winter as a"
	cont "boy."

	para "The view is worth"
	line "the cold."
	done

JohtoSafariZonePeaksUpperSignText:
	text "Johto Safari Zone"
	line "Snowy Peaks"

	para "West: Marshland"
	done

JohtoSafariZonePeaksLowerSignText:
	text "Johto Safari Zone"
	line "Snowy Peaks"

	para "West: Plains"
	done

JohtoSafariZonePeaks_MapEvents:
	def_warp_events
	warp_event  8, 38, JOHTO_SAFARI_ZONE_PLAINS, 3
	warp_event  8, 39, JOHTO_SAFARI_ZONE_PLAINS, 4
	warp_event  6, 24, JOHTO_SAFARI_ZONE_MARSHLAND, 5
	warp_event  6, 25, JOHTO_SAFARI_ZONE_MARSHLAND, 6

	def_coord_events

	def_bg_events
	bg_event  8, 24, BGEVENT_READ, JohtoSafariZonePeaksUpperSign
	bg_event 10, 38, BGEVENT_READ, JohtoSafariZonePeaksLowerSign
	bg_event 10, 33, BGEVENT_ITEM, JohtoSafariZonePeaksHiddenStarPiece

	def_object_events
	object_event 12, 40, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZonePeaksLassScript, -1
	object_event 30,  4, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_UP, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZonePeaksGrampsScript, -1
	object_event 32,  5, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, JohtoSafariZonePeaksIceStone, EVENT_JOHTO_SAFARI_ZONE_PEAKS_ICE_STONE
	object_event  5, 13, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, JohtoSafariZonePeaksIron, EVENT_JOHTO_SAFARI_ZONE_PEAKS_IRON
