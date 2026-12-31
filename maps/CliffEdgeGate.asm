	object_const_def
	const CLIFFEDGEGATE_RECEPTIONIST
	const CLIFFEDGEGATE_POKEFAN_M

CliffEdgeGate_MapScripts:
	def_scene_scripts

	def_callbacks

CliffEdgeGateReceptionist:
	jumptextfaceplayer CliffEdgeGateReceptionistText

CliffEdgeGatePokefanMScript:
	jumptextfaceplayer CliffEdgeGatePokefanMText

CliffEdgeGateReceptionistText:
	text "Route 47 is up the"
	line "stairs."

	para "The Safari Zone is"
	line "at the far end."
	done

CliffEdgeGatePokefanMText:
	text "I'd love to see"
	line "the Safari Zone…"

	para "But it's way up on"
	line "top of the cliffs!"

	para "Just looking at"
	line "those stairs makes"
	cont "my legs shake…"
	done

CliffEdgeGate_MapEvents:
	def_warp_events
	warp_event 21, 25, CIANWOOD_CITY, 10
	warp_event  3, 25, ROUTE_47, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event 17,  9, SPRITE_RECEPTIONIST, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_GREEN, OBJECTTYPE_SCRIPT, 0, CliffEdgeGateReceptionist, -1
	object_event 21,  9, SPRITE_POKEFAN_M, SPRITEMOVEDATA_STANDING_RIGHT, 0, 0, -1, -1, PAL_NPC_BLUE, OBJECTTYPE_SCRIPT, 0, CliffEdgeGatePokefanMScript, -1
