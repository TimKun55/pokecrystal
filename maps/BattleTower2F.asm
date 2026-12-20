	object_const_def
	const BATTLETOWER2F_CLERK1
	const BATTLETOWER2F_CLERK2
	const BATTLETOWER2F_CLERK3
	const BATTLETOWER2F_BEAUTY
	const BATTLETOWER2F_COOLTRAINER_F
	const BATTLETOWER2F_COOLTRAINER_M
	const BATTLETOWER2F_FISHER

BattleTower2F_MapScripts:
	def_scene_scripts

	def_callbacks

; The items and their BP prices are in data/items/marts.asm.
BattleTower2FClerk1:
	faceplayer
	opentext
	pokemart MARTTYPE_BP, MART_BATTLE_TOWER_1
	closetext
	end

BattleTower2FClerk2:
	faceplayer
	opentext
	pokemart MARTTYPE_BP, MART_BATTLE_TOWER_2
	closetext
	end

BattleTower2FClerk3:
	faceplayer
	opentext
	pokemart MARTTYPE_BP, MART_BATTLE_TOWER_3
	closetext
	end

BattleTower2FBeauty:
	jumptextfaceplayer BattleTower2FBeautyText

BattleTower2FCooltrainerF:
	jumptextfaceplayer BattleTower2FCooltrainerFText

BattleTower2FCooltrainerM:
	jumptextfaceplayer BattleTower2FCooltrainerMText

BattleTower2FFisher:
	jumptextfaceplayer BattleTower2FFisherText

BattleTower2FBeautyText:
	text "Hmm, Bands, Specs"
	line "and glasses…"
	
	para "So many stylish"
	line "choices!"
	done

BattleTower2FCooltrainerFText:
	text "I wonder if boost-"
	line "ing attacking"
	cont "power is worth"
	
	para "being locked into"
	line "using only one"
	cont "move…?"
	done

BattleTower2FCooltrainerMText:
	text "I'm saving up for"
	line "some Caps and"
	cont "Mints to help"
	
	para "my #mon be as"
	line "strong as they"
	cont "can be."
	done

BattleTower2FFisherText:
	text "Lucky Eggs are"
	line "a rare item to"
	cont "come across in"
	cont "the wild,"
	
	para "so, I'm saving up"
	line "to buy one here!"
	done

BattleTower2F_MapEvents:

	def_warp_events
	warp_event  1,  1, BATTLE_TOWER_1F, 4
	warp_event 20,  1, BATTLE_TOWER_1F, 5

	def_coord_events

	def_bg_events

	def_object_events
	object_event  9,  2, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FClerk1, -1
	object_event 11,  2, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FClerk2, -1
	object_event 12,  2, SPRITE_CLERK, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FClerk3, -1
	object_event  4,  6, SPRITE_BEAUTY, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FBeauty, -1
	object_event  9,  8, SPRITE_COOLTRAINER_F, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BattleTower2FCooltrainerF, -1
	object_event 19,  8, SPRITE_COOLTRAINER_M, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, PAL_NPC_RED, OBJECTTYPE_SCRIPT, 0, BattleTower2FCooltrainerM, -1
	object_event 16,  6, SPRITE_FISHER, SPRITEMOVEDATA_STANDING_DOWN, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, BattleTower2FFisher, -1
