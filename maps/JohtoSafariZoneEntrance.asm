	object_const_def
	const JOHTOSAFARIZONEENTRANCE_OFFICER1
	const JOHTOSAFARIZONEENTRANCE_OFFICER2
	const JOHTOSAFARIZONEENTRANCE_RECEPTIONIST
	const JOHTOSAFARIZONEENTRANCE_GRAMPS
	const JOHTOSAFARIZONEENTRANCE_CHANSEY
	const JOHTOSAFARIZONEENTRANCE_SCIENTIST
	const JOHTOSAFARIZONEENTRANCE_LASS

JohtoSafariZoneEntrance_MapScripts:
	def_scene_scripts

	def_callbacks

JohtoSafariZoneEntranceOfficer1Script:
	jumptextfaceplayer JohtoSafariZoneEntranceOfficer1Text

JohtoSafariZoneEntranceOfficer2Script:
	jumptextfaceplayer JohtoSafariZoneEntranceOfficer2Text

JohtoSafariZoneEntranceReceptionistScript:
	jumptextfaceplayer JohtoSafariZoneEntranceReceptionistText

JohtoSafariZoneEntranceGrampsScript:
	jumptextfaceplayer JohtoSafariZoneEntranceGrampsText

JohtoSafariZoneEntranceChanseyScript:
	overworldmon CHANSEY

JohtoSafariZoneEntranceScientistScript:
	jumptextfaceplayer JohtoSafariZoneEntranceScientistText

JohtoSafariZoneEntranceLassScript:
	jumptextfaceplayer JohtoSafariZoneEntranceLassText

JohtoSafariZoneEntranceOfficer1Text:
	text "The Safari Zone is"
	line "open! Go right on"
	cont "through."

	para "Please be kind to"
	line "the #mon."
	done

JohtoSafariZoneEntranceOfficer2Text:
	text "The Plains come"
	line "first. The other"
	cont "areas lie beyond."

	para "Bring a #mon"
	line "that knows Surf to"
	cont "see it all."
	done

JohtoSafariZoneEntranceReceptionistText:
	text "Welcome to the"
	line "Safari Zone!"

	para "Entry is free."

	para "Bring your own"
	line "Balls, and stay as"
	cont "long as you like."
	done

JohtoSafariZoneEntranceGrampsText:
	text "I ran the Safari"
	line "Zone in Fuchsia"
	cont "City for years."

	para "I told my family I"
	line "was going on a"
	cont "vacation…"

	para "Then I saw this"
	line "valley, and here I"
	cont "am, starting over!"
	done

JohtoSafariZoneEntranceScientistText:
	text "Each area here has"
	line "its own habitat."

	para "We never change"
	line "them, so #mon"
	cont "can settle down."
	done

JohtoSafariZoneEntranceLassText:
	text "I came all this"
	line "way on foot, over"
	cont "those bridges!"

	para "I'm not moving"
	line "from this chair."
	done

JohtoSafariZoneEntrance_MapEvents:
	def_warp_events
	warp_event  5,  9, JOHTO_SAFARI_ZONE_GATE, 3
	warp_event  6,  9, JOHTO_SAFARI_ZONE_GATE, 3
	warp_event  5,  0, JOHTO_SAFARI_ZONE_PLAINS, 1
	warp_event  6,  0, JOHTO_SAFARI_ZONE_PLAINS, 2

	def_coord_events

	def_bg_events

	def_object_events
	object_event  4,  3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneEntranceOfficer1Script, -1
	object_event  7,  3, SPRITE_OFFICER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneEntranceOfficer2Script, -1
	object_event  2,  1, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneEntranceReceptionistScript, -1
	object_event  1,  7, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneEntranceGrampsScript, -1
	object_event  2,  7, SPRITE_CHANSEY, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneEntranceChanseyScript, -1
	object_event  8,  5, SPRITE_SCIENTIST, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneEntranceScientistScript, -1
	object_event 11,  6, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneEntranceLassScript, -1
