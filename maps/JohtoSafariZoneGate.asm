	object_const_def
	const JOHTOSAFARIZONEGATE_TEACHER
	const JOHTOSAFARIZONEGATE_BUTTERFREE
	const JOHTOSAFARIZONEGATE_GRAMPS
	const JOHTOSAFARIZONEGATE_POKEFAN_F
	const JOHTOSAFARIZONEGATE_KANGASKHAN
	const JOHTOSAFARIZONEGATE_YOUNGSTER
	const JOHTOSAFARIZONEGATE_MACHOP
	const JOHTOSAFARIZONEGATE_GENTLEMAN
	const JOHTOSAFARIZONEGATE_JIGGLYPUFF
	const JOHTOSAFARIZONEGATE_TWIN
	const JOHTOSAFARIZONEGATE_SUPER_NERD
	const JOHTOSAFARIZONEGATE_BEAUTY
	const JOHTOSAFARIZONEGATE_SLOWPOKE

JohtoSafariZoneGate_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_NEWMAP, JohtoSafariZoneGateFlypointCallback

JohtoSafariZoneGateFlypointCallback:
	setflag ENGINE_FLYPOINT_JOHTO_SAFARI_ZONE
	endcallback

JohtoSafariZoneGateSign:
	jumptext JohtoSafariZoneGateSignText

JohtoSafariZoneGateTeacherScript:
	faceplayer
	opentext
	pokemart MARTTYPE_STANDARD, MART_JOHTO_SAFARI_ZONE_GATE
	closetext
	end

JohtoSafariZoneGateButterfreeScript:
	overworldmon BUTTERFREE

JohtoSafariZoneGateGrampsScript:
	faceplayer
	opentext
	pokemart MARTTYPE_STANDARD, MART_GOLDENROD_4F
	closetext
	end

JohtoSafariZoneGatePokefanFScript:
	jumptextfaceplayer JohtoSafariZoneGatePokefanFText

JohtoSafariZoneGateKangaskhanScript:
	overworldmon KANGASKHAN

JohtoSafariZoneGateYoungsterScript:
	jumptextfaceplayer JohtoSafariZoneGateYoungsterText

JohtoSafariZoneGateMachopScript:
	overworldmon MACHOP

JohtoSafariZoneGateGentlemanScript:
	jumptextfaceplayer JohtoSafariZoneGateGentlemanText

JohtoSafariZoneGateJigglypuffScript:
	overworldmon JIGGLYPUFF

JohtoSafariZoneGateTwinScript:
	jumptextfaceplayer JohtoSafariZoneGateTwinText

JohtoSafariZoneGateSuperNerdScript:
	jumptextfaceplayer JohtoSafariZoneGateSuperNerdText

JohtoSafariZoneGateBeautyScript:
	jumptextfaceplayer JohtoSafariZoneGateBeautyText

JohtoSafariZoneGateSlowpokeScript:
	overworldmon SLOWPOKE

JohtoSafariZoneGateHiddenTinyMushroom1:
	hiddenitem TINYMUSHROOM, EVENT_JOHTO_SAFARI_ZONE_GATE_HIDDEN_TINYMUSHROOM_1

JohtoSafariZoneGateHiddenTinyMushroom2:
	hiddenitem TINYMUSHROOM, EVENT_JOHTO_SAFARI_ZONE_GATE_HIDDEN_TINYMUSHROOM_2

JohtoSafariZoneGateHiddenTinyMushroom3:
	hiddenitem TINYMUSHROOM, EVENT_JOHTO_SAFARI_ZONE_GATE_HIDDEN_TINYMUSHROOM_3

JohtoSafariZoneGateSignText:
	text "Safari Zone"
	done

JohtoSafariZoneGatePokefanFText:
	text "My stall is empty,"
	line "so we're showing"
	cont "off instead!"

	para "Kangaskhan lets no"
	line "one near her baby."

	para "She only lets me"
	line "hold it on rainy"
	cont "days."
	done

JohtoSafariZoneGateYoungsterText:
	text "We carried all the"
	line "stalls up here."

	para "OK, Machop carried"
	line "them. I pointed."
	done

JohtoSafariZoneGateGentlemanText:
	text "I came from Kanto"
	line "for the opening."

	para "My Jigglypuff sang"
	line "on the way, so I"
	cont "slept through the"
	cont "whole trip!"
	done

JohtoSafariZoneGateTwinText:
	text "I'm not lost! Mom"
	line "said to wait by"
	cont "the path."

	para "This is a path,"
	line "right?"
	done

JohtoSafariZoneGateSuperNerdText:
	text "Every area of the"
	line "Safari Zone is"
	cont "different."

	para "Some #mon in"
	line "there don't look"
	cont "like the ones we"
	cont "know!"
	done

JohtoSafariZoneGateBeautyText:
	text "We've been here"
	line "since dawn, before"
	cont "the gate opened."

	para "Slowpoke thinks we"
	line "only just got"
	cont "here."
	done

JohtoSafariZoneGate_MapEvents:
	def_warp_events
	warp_event  7, 11, JOHTO_SAFARI_ZONE_GATE_POKECENTER_1F, 1
	warp_event  8, 11, JOHTO_SAFARI_ZONE_GATE_POKECENTER_1F, 2
	warp_event 13,  5, JOHTO_SAFARI_ZONE_ENTRANCE, 1

	def_coord_events

	def_bg_events
	bg_event 12,  6, BGEVENT_READ, JohtoSafariZoneGateSign
	bg_event 10,  9, BGEVENT_ITEM, JohtoSafariZoneGateHiddenTinyMushroom1
	bg_event  5, 15, BGEVENT_ITEM, JohtoSafariZoneGateHiddenTinyMushroom2
	bg_event 22,  9, BGEVENT_ITEM, JohtoSafariZoneGateHiddenTinyMushroom3

	def_object_events
	object_event  7, 17, SPRITE_TEACHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateTeacherScript, -1
	object_event  8, 17, SPRITE_BUTTERFREE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateButterfreeScript, -1
	object_event 19, 17, SPRITE_GRAMPS, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateGrampsScript, -1
	object_event 19,  9, SPRITE_POKEFAN_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGatePokefanFScript, -1
	object_event 20,  9, SPRITE_KANGASKHAN, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BROWN, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateKangaskhanScript, -1
	object_event 19, 13, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateYoungsterScript, -1
	object_event 20, 13, SPRITE_MACHOP, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_EMOTE_GRAY, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateMachopScript, -1
	object_event  6,  6, SPRITE_GENTLEMAN, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateGentlemanScript, -1
	object_event  5,  6, SPRITE_JIGGLYPUFF, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateJigglypuffScript, -1
	object_event 11, 14, SPRITE_TWIN, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateTwinScript, -1
	object_event 16, 15, SPRITE_SUPER_NERD, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateSuperNerdScript, -1
	object_event 20, 19, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateBeautyScript, -1
	object_event 21, 19, SPRITE_SLOWPOKE, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGateSlowpokeScript, -1
