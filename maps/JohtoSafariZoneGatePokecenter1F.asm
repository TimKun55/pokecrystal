	object_const_def
	const JOHTOSAFARIZONEGATEPOKECENTER1F_NURSE
	const JOHTOSAFARIZONEGATEPOKECENTER1F_CHANSEY
	const JOHTOSAFARIZONEGATEPOKECENTER1F_YOUNGSTER
	const JOHTOSAFARIZONEGATEPOKECENTER1F_FISHER
	const JOHTOSAFARIZONEGATEPOKECENTER1F_LASS

JohtoSafariZoneGatePokecenter1F_MapScripts:
	def_scene_scripts

	def_callbacks
	callback MAPCALLBACK_TILES, JohtoSafariZoneGatePokecenter1FNoDownStairsCallback

JohtoSafariZoneGatePokecenter1FNoDownStairsCallback:
	changeblock 10,  6, $01 ; regular floor
	endcallback

JohtoSafariZoneGatePokecenter1FNurseScript:
	jumpstd PokecenterNurseScript

JohtoSafariZoneGatePokecenter1FChanseyScript:
	jumpstd PokecenterChanseyScript

JohtoSafariZoneGatePokecenter1FYoungsterScript:
	jumptextfaceplayer JohtoSafariZoneGatePokecenter1FYoungsterText

JohtoSafariZoneGatePokecenter1FFisherScript:
	jumptextfaceplayer JohtoSafariZoneGatePokecenter1FFisherText

JohtoSafariZoneGatePokecenter1FLassScript:
	jumptextfaceplayer JohtoSafariZoneGatePokecenter1FLassText

JohtoSafariZoneGatePokecenter1FYoungsterText:
	text "I saw a Meowth in"
	line "the Desert."

	para "Then I saw another"
	line "one. It had a"
	cont "beard!"
	done

JohtoSafariZoneGatePokecenter1FFisherText:
	text "The ponds in the"
	line "Plains are full of"
	cont "Poliwag."

	para "The Peaks have"
	line "other fish. Brrr!"
	done

JohtoSafariZoneGatePokecenter1FLassText:
	text "I packed for a"
	line "sunny day out."

	para "Nobody told me"
	line "about the snow!"
	done

JohtoSafariZoneGatePokecenter1F_MapEvents:
	def_warp_events
	warp_event  5,  7, JOHTO_SAFARI_ZONE_GATE, 1
	warp_event  6,  7, JOHTO_SAFARI_ZONE_GATE, 2
	warp_event  0,  7, POKECENTER_2F, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  5,  1, SPRITE_NURSE, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGatePokecenter1FNurseScript, -1
	object_event  6,  1, SPRITE_CHANSEY, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGatePokecenter1FChanseyScript, -1
	object_event 10,  5, SPRITE_YOUNGSTER, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGatePokecenter1FYoungsterScript, -1
	object_event  9,  3, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGatePokecenter1FFisherScript, -1
	object_event  4,  5, SPRITE_LASS, SPRITEMOVEDATA_STANDING_LEFT, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, JohtoSafariZoneGatePokecenter1FLassScript, -1
