MACRO spawn
; map, x, y
	map_id \1
	db \2, \3
ENDM

SpawnPoints:
; entries correspond to SPAWN_* constants
	table_width 4

if DEF(_DEBUG)
	spawn PLAYERS_HOUSE_2F,            3,  2
else
	spawn PLAYERS_HOUSE_2F,            3,  3
endc
	spawn VIRIDIAN_POKECENTER_1F,      5,  3

	spawn PALLET_TOWN,                 5,  8
	spawn VIRIDIAN_CITY,              23, 26
	spawn PEWTER_CITY,                13, 28
	spawn ROUTE_3,                    57,  6
	spawn CERULEAN_CITY,              19, 20
	spawn ROUTE_10_NORTH,              9,  4
	spawn VERMILION_CITY,              9,  6
	spawn LAVENDER_TOWN,               3,  6
	spawn SAFFRON_CITY,               11, 32
	spawn CELADON_CITY,               33, 10
	spawn FUCHSIA_CITY,               17, 28
	spawn CINNABAR_ISLAND,            11, 18
	spawn INDIGO_PLATEAU,              9,  6

	spawn NEW_BARK_TOWN,              15,  6
	spawn CHERRYGROVE_CITY,           29,  4
	spawn VIOLET_CITY,                31, 32
	spawn ROUTE_32,                   13, 74
	spawn AZALEA_TOWN,                17, 10
	spawn CIANWOOD_CITY,              23, 44
	spawn GOLDENROD_CITY,             17, 28
	spawn OLIVINE_CITY,               13, 22
	spawn BATTLE_TOWER_OUTSIDE,        9, 10
	spawn ECRUTEAK_CITY,              25, 32
	spawn MAHOGANY_TOWN,              15, 14
	spawn LAKE_OF_RAGE,               21, 29
	spawn BLACKTHORN_CITY,            25, 30
	spawn MT_SILVER_OUTSIDE,          23, 14
	spawn FAST_SHIP_CABINS_SW_SSW_NW,  6,  2
	spawn JOHTO_SAFARI_ZONE_GATE,      7, 12

	spawn N_A,                        -1, -1

	assert_table_length NUM_SPAWNS + 1
