	object_const_def
	const MOUNTMORTAR1FOUTSIDE_POKE_BALL1
	const MOUNTMORTAR1FOUTSIDE_POKE_BALL2
	const MOUNTMORTAR1FOUTSIDE_POKE_BALL3
	const MOUNTMORTAR1FOUTSIDE_VOLCARONA
	const MOUNTMORTAR1FOUTSIDE_RAZOR_FANG

MountMortar1FOutside_MapScripts:
	def_scene_scripts

	def_callbacks

MountMortar1FOutsideVolcarona:
	cry VOLCARONA
	pause 15
	loadwildmon VOLCARONA, 35
	startbattle
	iftrue .NotBeaten ; it stays if the player ran or lost
	disappear MOUNTMORTAR1FOUTSIDE_VOLCARONA
.NotBeaten:
	reloadmapafterbattle
	end

MountMortar1FOutsideEther:
	itemball ETHER

MountMortar1FOutsideRevive:
	itemball REVIVE
	
MountMortar1FOutsideTMRockTomb:
	tmhmball TM_ROCK_TOMB

MountMortar1FOutsideHiddenHyperPotion:
	hiddenitem HYPER_POTION, EVENT_MOUNT_MORTAR_1F_OUTSIDE_HIDDEN_HYPER_POTION

MountMortar1FOutsideRazorFang:
	itemball RAZOR_FANG

MountMortar1FOutside_MapEvents:

	def_warp_events
	warp_event  3, 33, ROUTE_42, 3
	warp_event 17, 33, ROUTE_42, 4
	warp_event 37, 33, ROUTE_42, 5
	warp_event 17,  5, MOUNT_MORTAR_2F_INSIDE, 1
	warp_event 11, 21, MOUNT_MORTAR_1F_INSIDE, 1
	warp_event 29, 21, MOUNT_MORTAR_1F_INSIDE, 2
	warp_event 17, 29, MOUNT_MORTAR_B1F, 2
	warp_event  7, 13, MOUNT_MORTAR_1F_INSIDE, 3
	warp_event 33, 13, MOUNT_MORTAR_1F_INSIDE, 4

	def_coord_events

	def_bg_events
	bg_event 25, 22, BGEVENT_ITEM, MountMortar1FOutsideHiddenHyperPotion

	def_object_events
	object_event 10, 12, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, MountMortar1FOutsideEther, EVENT_MOUNT_MORTAR_1F_OUTSIDE_ETHER
	object_event 31, 18, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, MountMortar1FOutsideRevive, EVENT_MOUNT_MORTAR_1F_OUTSIDE_REVIVE
	object_event 29,  8, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_TM_BALL, OBJECTTYPE_ITEMBALL, 0, MountMortar1FOutsideTMRockTomb, EVENT_MOUNT_MORTAR_1F_OUTSIDE_TM_ROCK_TOMB
	object_event 11, 15, SPRITE_VOLCARONA, SPRITEMOVEDATA_POKEMON, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, MountMortar1FOutsideVolcarona, EVENT_FOUGHT_VOLCARONA
	object_event 29, 28, SPRITE_BALL_BOOK_POKEDEX, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_ITEMBALL, 0, MountMortar1FOutsideRazorFang, EVENT_MOUNT_MORTAR_1F_OUTSIDE_RAZOR_FANG
