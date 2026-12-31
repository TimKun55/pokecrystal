	object_const_def
	const CLIFFCAVE_HIKER
	const CLIFFCAVE_ROCK1
	const CLIFFCAVE_ROCK2

CliffCave_MapScripts:
	def_scene_scripts

	def_callbacks

CliffCaveHikerScript:
	jumptextfaceplayer CliffCaveHikerText

CliffCaveRock:
	jumpstd SmashRockScript

CliffCaveHiddenUltraBall:
	hiddenitem ULTRA_BALL, EVENT_CLIFF_CAVE_HIDDEN_ULTRA_BALL

CliffCaveHikerText:
	text "Lost? It's easy to"
	line "do in here."

	para "Up the ladder is"
	line "the clifftop, and"
	cont "the way to the"
	cont "Safari Zone."

	para "Down the ladder is"
	line "the shore. Bring a"
	cont "#mon that can"
	cont "swim!"
	done

CliffCave_MapEvents:
	def_warp_events
	warp_event  9,  9, ROUTE_47, 2
	warp_event  7, 21, ROUTE_47, 3
	warp_event  7, 37, ROUTE_47, 4
	warp_event  5,  3, CLIFF_CAVE, 5
	warp_event  5, 19, CLIFF_CAVE, 4
	warp_event  9, 19, CLIFF_CAVE, 7
	warp_event  9, 31, CLIFF_CAVE, 6

	def_coord_events

	def_bg_events
	bg_event 11,  9, BGEVENT_ITEM, CliffCaveHiddenUltraBall

	def_object_events
	object_event  7, 19, SPRITE_HIKER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CliffCaveHikerScript, -1
	object_event  6, 30, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CliffCaveRock, -1
	object_event 10, 33, SPRITE_ROCK, SPRITEMOVEDATA_SMASHABLE_ROCK, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, CliffCaveRock, -1
