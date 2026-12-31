MACRO newgroup
;\1: group id
	const_skip
	DEF MAPGROUP_\1 EQU const_value
	DEF CURRENT_NUM_MAPGROUP_MAPS EQUS "NUM_\1_MAPS"
	DEF __map_value__ = 1
ENDM

MACRO map_const
;\1: map id
;\2: width: in blocks
;\3: height: in blocks
	DEF GROUP_\1 EQU const_value
	DEF MAP_\1 EQU __map_value__
	DEF __map_value__ += 1
	DEF \1_WIDTH EQU \2
	DEF \1_HEIGHT EQU \3
ENDM

MACRO endgroup
	DEF {CURRENT_NUM_MAPGROUP_MAPS} EQU __map_value__ - 1
	PURGE CURRENT_NUM_MAPGROUP_MAPS
ENDM

; map group ids
; `newgroup` indexes are for:
; - MapGroupPointers (see data/maps/maps.asm)
; - MapGroupRoofs (see data/maps/roofs.asm)
; - OutdoorSprites (see data/maps/outdoor_sprites.asm)
; - RoofPals (see gfx/tilesets/roofs.pal)
; `map_const` indexes are for the sub-tables of MapGroupPointers (see data/maps/maps.asm)
; Each map also has associated data:
; - attributes (see data/maps/attributes.asm)
; - blocks (see data/maps/blocks.asm)
; - scripts and events (see data/maps/scripts.asm)
	const_def

	newgroup OLIVINE                                              ;  1
	map_const OLIVINE_POKECENTER_1F,                        6,  4 ;  1
	map_const OLIVINE_GYM,                                  7,  9 ;  2
	map_const OLIVINE_TIMS_HOUSE,                           4,  4 ;  3
	map_const OLIVINE_PUNISHMENT_SPEECH_HOUSE,              4,  4 ;  4
	map_const OLIVINE_GOOD_ROD_HOUSE,                       4,  4 ;  5
	map_const OLIVINE_CAFE,                                 5,  4 ;  6
	map_const OLIVINE_MART,                                 6,  4 ;  7
	map_const ROUTE_38_ECRUTEAK_GATE,                       5,  4 ;  8
	map_const ROUTE_39_BARN,                                7,  4 ;  9
	map_const ROUTE_39_FARMHOUSE,                           4,  4 ; 10
	map_const ROUTE_38,                                    19, 10 ; 11
	map_const ROUTE_39,                                    11, 19 ; 12
	map_const OLIVINE_CITY,                                21, 18 ; 13
	map_const OLIVINE_MOVE_TUTOR_HOUSE,                     4,  4 ; 14
	endgroup

	newgroup MAHOGANY                                             ;  2
	map_const MAHOGANY_RED_GYARADOS_SPEECH_HOUSE,           4,  4 ;  1
	map_const MAHOGANY_GYM,                                 9, 14 ;  2
	map_const MAHOGANY_POKECENTER_1F,                       6,  4 ;  3
	map_const ROUTE_42_ECRUTEAK_GATE,                       5,  4 ;  4
	map_const ROUTE_42,                                    30, 10 ;  5
	map_const ROUTE_44,                                    30,  9 ;  6
	map_const MAHOGANY_TOWN,                               10,  9 ;  7
	map_const MAHOGANY_MOVE_TUTOR_HOUSE,                    4,  4 ;  8
	endgroup

	newgroup DUNGEONS                                             ;  3
	map_const SPROUT_TOWER_1F,                              8,  8 ;  1
	map_const SPROUT_TOWER_2F,                              8,  8 ;  2
	map_const SPROUT_TOWER_3F,                              8,  8 ;  3
	map_const TIN_TOWER_1F,                                 8,  8 ;  4
	map_const TIN_TOWER_2F,                                 8,  8 ;  5
	map_const TIN_TOWER_3F,                                 8,  8 ;  6
	map_const TIN_TOWER_4F,                                 8,  8 ;  7
	map_const TIN_TOWER_5F,                                 8,  9 ;  8
	map_const TIN_TOWER_6F,                                 8,  8 ;  9
	map_const TIN_TOWER_7F,                                 8,  8 ; 10
	map_const TIN_TOWER_8F,                                 8,  8 ; 11
	map_const TIN_TOWER_9F,                                 8,  8 ; 12
	map_const BURNED_TOWER_1F,                              8,  8 ; 13
	map_const BURNED_TOWER_B1F,                            10,  9 ; 14
	map_const NATIONAL_PARK,                               21, 27 ; 15
	map_const NATIONAL_PARK_BUG_CONTEST,                   21, 27 ; 16
	map_const RADIO_TOWER_1F,                               9,  4 ; 17
	map_const RADIO_TOWER_2F,                               9,  4 ; 18
	map_const RADIO_TOWER_3F,                               9,  4 ; 19
	map_const RADIO_TOWER_4F,                               9,  4 ; 20
	map_const RADIO_TOWER_5F,                               9,  4 ; 21
	map_const RUINS_OF_ALPH_OUTSIDE,                       13, 22 ; 22
	map_const RUINS_OF_ALPH_HO_OH_CHAMBER,                  4,  5 ; 23
	map_const RUINS_OF_ALPH_KABUTO_CHAMBER,                 4,  5 ; 24
	map_const RUINS_OF_ALPH_OMANYTE_CHAMBER,                4,  5 ; 25
	map_const RUINS_OF_ALPH_AERODACTYL_CHAMBER,             4,  5 ; 26
	map_const RUINS_OF_ALPH_INNER_CHAMBER,                 10, 14 ; 27
	map_const RUINS_OF_ALPH_RESEARCH_CENTER,                4,  4 ; 28
	map_const RUINS_OF_ALPH_HO_OH_ITEM_ROOM,                4,  5 ; 29
	map_const RUINS_OF_ALPH_KABUTO_ITEM_ROOM,               4,  5 ; 30
	map_const RUINS_OF_ALPH_OMANYTE_ITEM_ROOM,              4,  5 ; 31
	map_const RUINS_OF_ALPH_AERODACTYL_ITEM_ROOM,           4,  5 ; 32
	map_const RUINS_OF_ALPH_HO_OH_WORD_ROOM,               10, 12 ; 33
	map_const RUINS_OF_ALPH_KABUTO_WORD_ROOM,              10,  7 ; 34
	map_const RUINS_OF_ALPH_OMANYTE_WORD_ROOM,             10,  8 ; 35
	map_const RUINS_OF_ALPH_AERODACTYL_WORD_ROOM,          10,  7 ; 36
	map_const UNION_CAVE_1F,                               13, 22 ; 37
	map_const UNION_CAVE_B1F,                              10, 18 ; 38
	map_const UNION_CAVE_B2F,                              12, 18 ; 39
	map_const SLOWPOKE_WELL_B1F,                           10,  9 ; 40
	map_const SLOWPOKE_WELL_B2F,                           10,  9 ; 41
	map_const OLIVINE_LIGHTHOUSE_1F,                       10,  9 ; 42
	map_const OLIVINE_LIGHTHOUSE_2F,                       10,  9 ; 43
	map_const OLIVINE_LIGHTHOUSE_3F,                        9,  9 ; 44
	map_const OLIVINE_LIGHTHOUSE_4F,                        9,  9 ; 45
	map_const OLIVINE_LIGHTHOUSE_5F,                        9,  9 ; 46
	map_const OLIVINE_LIGHTHOUSE_6F,                       10, 10 ; 47
	map_const MAHOGANY_MART_1F,                             4,  4 ; 48
	map_const TEAM_ROCKET_BASE_B1F,                        15,  9 ; 49
	map_const TEAM_ROCKET_BASE_B2F,                        15,  9 ; 50
	map_const TEAM_ROCKET_BASE_B3F,                        15,  9 ; 51
	map_const ILEX_FOREST,                                 17, 28 ; 52
	map_const GOLDENROD_UNDERGROUND,                       17, 18 ; 53
	map_const GOLDENROD_UNDERGROUND_SWITCH_ROOM,           14,  7 ; 54
	map_const GOLDENROD_DEPT_STORE_B1F,                    10,  9 ; 55
	map_const GOLDENROD_UNDERGROUND_WAREHOUSE,             10,  9 ; 56
	map_const MOUNT_MORTAR_1F_OUTSIDE,                     20, 18 ; 57
	map_const MOUNT_MORTAR_1F_INSIDE,                      20, 27 ; 58
	map_const MOUNT_MORTAR_2F_INSIDE,                      20, 18 ; 59
	map_const MOUNT_MORTAR_B1F,                            20, 18 ; 60
	map_const ICE_PATH_1F,                                 20, 15 ; 61
	map_const ICE_PATH_B1F,                                12, 20 ; 62
	map_const ICE_PATH_B2F_MAHOGANY_SIDE,                  12, 11 ; 63
	map_const ICE_PATH_B2F_BLACKTHORN_SIDE,                 7, 11 ; 64
	map_const ICE_PATH_B3F,                                11,  7 ; 65
	map_const WHIRL_ISLAND_NW,                              5,  9 ; 66
	map_const WHIRL_ISLAND_NE,                             10,  9 ; 67
	map_const WHIRL_ISLAND_SW,                             10,  9 ; 68
	map_const WHIRL_ISLAND_CAVE,                            5,  9 ; 69
	map_const WHIRL_ISLAND_SE,                              7,  8 ; 70
	map_const WHIRL_ISLAND_B1F,                            20, 18 ; 71
	map_const WHIRL_ISLAND_B2F,                            10, 18 ; 72
	map_const WHIRL_ISLAND_LUGIA_CHAMBER,                   9, 13 ; 73
	map_const MT_SILVER_ROOM_1,                            10, 18 ; 74
	map_const MT_SILVER_ROOM_2,                            15, 18 ; 75
	map_const MT_SILVER_ITEM_ROOMS,                        10,  9 ; 76
	map_const DARK_CAVE_VIOLET_ENTRANCE,                   22, 18 ; 77
	map_const DARK_CAVE_BLACKTHORN_ENTRANCE,               19, 16 ; 78
	map_const DRAGONS_DEN_1F,                               5,  4 ; 79
	map_const DRAGONS_DEN_B1F,                             20, 22 ; 80
	map_const DRAGON_SHRINE,                                5,  5 ; 81
	map_const TOHJO_FALLS,                                 21, 17 ; 82
	map_const DIGLETTS_CAVE,                               18, 21 ; 83
	map_const VIRIDIAN_FOREST,                             24, 22 ; 84
	map_const MOUNT_MOON_1F,                               15, 13 ; 85
	map_const UNDERGROUND_PATH,                             3, 14 ; 86
	map_const ROCK_TUNNEL_1F,                              15, 14 ; 87
	map_const ROCK_TUNNEL_B1F,                             15, 14 ; 88	
	map_const VICTORY_ROAD_1F,                             14, 18 ; 89
	map_const VICTORY_ROAD_2F,                             22, 11 ; 90
	map_const VICTORY_ROAD_3F,                             23, 12 ; 91
	map_const CERULEAN_CAVE_1F,                            17, 11 ; 92
	map_const CERULEAN_CAVE_2F,                            17, 11 ; 93	
	map_const CERULEAN_CAVE_B1F,                           17, 11 ; 94
	map_const RUINS_OF_ALPH_GS_BALL_CHAMBER,               10,  6 ; 95
	map_const RUINS_OF_ALPH_CAVE_ENTRANCE,                  6,  5 ; 96
	map_const SLOWPOKE_WELL_ENTRANCE,                       8,  9 ; 97
	map_const MOUNT_MOON_B1F,                              18, 16 ; 98
	map_const MOUNT_MOON_B2F,                              16, 20 ; 99
	map_const OLIVINE_LIGHTHOUSE_ELEVATOR,                  2,  2 ; 100
	map_const GOLDENROD_UNDERGROUND_ENTRANCES,              5, 12 ; 101
	endgroup

	newgroup ECRUTEAK                                             ;  4
	map_const ROUTE_35,                                    10, 18 ;  1
	map_const ROUTE_36,                                    31,  9 ;  2
	map_const ROUTE_37,                                    11,  9 ;  3
	map_const ECRUTEAK_TIN_TOWER_ENTRANCE,                 10,  9 ;  4
	map_const WISE_TRIOS_ROOM,                              4,  4 ;  5
	map_const ECRUTEAK_POKECENTER_1F,                       6,  4 ;  6
	map_const ECRUTEAK_LUGIA_SPEECH_HOUSE,                  4,  4 ;  7
	map_const DANCE_THEATER,                                6,  7 ;  8
	map_const ECRUTEAK_MART,                                6,  4 ;  9
	map_const ECRUTEAK_GYM,                                 9, 21 ; 10
	map_const ECRUTEAK_ITEMFINDER_HOUSE,                    4,  4 ; 11
	map_const ECRUTEAK_CITY,                               21, 20 ; 12
	map_const ECRUTEAK_FAIRY_FAMILY_HOUSE,                  4,  4 ; 13
	map_const ECRUTEAK_SWARM_HOUSE,                         4,  4 ; 14 	
	map_const ROUTE_35_GOLDENROD_GATE,                      4,  4 ; 15
	map_const ROUTE_35_NATIONAL_PARK_GATE,                  4,  4 ; 16
	map_const ROUTE_36_NATIONAL_PARK_GATE,                  5,  4 ; 17
	map_const ECRUTEAK_MOVE_TUTOR_HOUSE,                    4,  4 ; 18
	map_const BELLCHIME_TRAIL,                             13, 10 ; 19
	endgroup

	newgroup BLACKTHORN                                           ;  5
	map_const BLACKTHORN_GYM_1F,                            7, 13 ;  1
	map_const BLACKTHORN_GYM_2F,                            7, 10 ;  2
	map_const BLACKTHORN_DRAGON_SPEECH_HOUSE,               4,  4 ;  3
	map_const BLACKTHORN_EMYS_HOUSE,                        4,  4 ;  4
	map_const BLACKTHORN_MART,                              6,  4 ;  5
	map_const BLACKTHORN_POKECENTER_1F,                     6,  4 ;  6
	map_const ROUTE_45,                                    15, 45 ;  7
	map_const ROUTE_46,                                    10, 18 ;  8
	map_const BLACKTHORN_CITY,                             22, 18 ;  9
	map_const BLACKTHORN_MOVE_TUTOR_HOUSE,                  4,  4 ; 10	
	map_const MADAM_ITEMS_HOUSE,						    4,  4 ; 11
	endgroup

	newgroup CINNABAR                                             ;  6
	map_const CINNABAR_POKECENTER_1F,                       6,  4 ;  1
	map_const ROUTE_19_FUCHSIA_GATE,                        4,  4 ;  2
	map_const ROUTE_19,                                    10, 27 ;  3
	map_const ROUTE_20,                                    50,  9 ;  4
	map_const ROUTE_21,                                    10, 39 ;  5
	map_const CINNABAR_ISLAND,                             14, 12 ;  6
	map_const CINNABAR_VOLCANO_1F,                         10,  9 ;  7
	map_const CINNABAR_VOLCANO_2F,                         19, 14 ;  8
	map_const CINNABAR_MOLTRES_NEST,                       11, 11 ;  9
	map_const SEAFOAM_GYM,                                  9, 10 ; 10
	map_const SEAFOAM_ISLANDS_1F,                          11,  5 ; 11
	map_const SEAFOAM_ISLANDS_B1F,                         15,  9 ; 12
	map_const SEAFOAM_ISLANDS_B2F,                         15, 10 ; 13
	map_const SEAFOAM_ISLANDS_B3F,                         17, 10 ; 14
	map_const SEAFOAM_ISLANDS_B4F,                         20, 13 ; 15
	endgroup

	newgroup CERULEAN                                             ;  7
	map_const CERULEAN_GYM_BADGE_SPEECH_HOUSE,              4,  4 ;  1
	map_const CERULEAN_POLICE_STATION,                      4,  4 ;  2
	map_const CERULEAN_TRADE_SPEECH_HOUSE,                  4,  4 ;  3
	map_const CERULEAN_POKECENTER_1F,                       6,  4 ;  4
	map_const CERULEAN_GYM,                                10, 10 ;  5
	map_const CERULEAN_MART,                                6,  4 ;  6
	map_const ROUTE_10_POKECENTER_1F,                       6,  4 ;  7
	map_const POWER_PLANT,                                 10,  9 ;  8
	map_const BILLS_HOUSE,                                  4,  4 ;  9
	map_const ROUTE_4,                                     34, 10 ; 10
	map_const ROUTE_5,                                     14, 22 ; 11
	map_const ROUTE_9,                                     32, 11 ; 12
	map_const ROUTE_10_NORTH,                              11, 22 ; 13
	map_const ROUTE_24,                                    12,  9 ; 14
	map_const ROUTE_25,                                    32, 10 ; 15
	map_const CERULEAN_CITY,                               20, 18 ; 16
	map_const ROUTE_4_ZAPDOS_NEST,                         10, 13 ; 17
	map_const CERULEAN_EMPTY_HOUSE,                         4,  4 ; 18
	map_const CERULEAN_EMPTY_HOUSE_UNDERGROUND,            16,  4 ; 19
	endgroup

	newgroup AZALEA                                               ;  8
	map_const AZALEA_POKECENTER_1F,                         6,  4 ;  1
	map_const CHARCOAL_KILN,                                5,  4 ;  2
	map_const AZALEA_MART,                                  6,  4 ;  3
	map_const KURTS_HOUSE,                                  8,  4 ;  4
	map_const AZALEA_GYM,                                   9, 16 ;  5
	map_const ROUTE_33,                                    10, 10 ;  6
	map_const AZALEA_TOWN,                                 21, 10 ;  7
	map_const AZALEA_MOVE_TUTOR_HOUSE,                      4,  4 ;  8
	endgroup

	newgroup LAKE_OF_RAGE                                         ;  9
	map_const LAKE_OF_RAGE_HIDDEN_POWER_HOUSE,              4,  4 ;  1
	map_const LAKE_OF_RAGE_MAGIKARP_HOUSE,                  4,  4 ;  2
	map_const ROUTE_43_MAHOGANY_GATE,                       4,  4 ;  3
	map_const ROUTE_43_GATE,                                4,  4 ;  4
	map_const ROUTE_43,                                    10, 27 ;  5
	map_const LAKE_OF_RAGE,                                20, 18 ;  6
	endgroup

	newgroup VIOLET                                               ; 10
	map_const ROUTE_32,                                    12, 45 ;  1
	map_const VIOLET_CITY,                                 20, 21 ;  2
	map_const VIOLET_MART,                                  6,  4 ;  3
	map_const VIOLET_GYM,                                   7,  9 ;  4
	map_const EARLS_POKEMON_ACADEMY,                       15,  8 ;  5
	map_const VIOLET_NICKNAME_SPEECH_HOUSE,                 4,  4 ;  6
	map_const VIOLET_POKECENTER_1F,                         6,  4 ;  7
	map_const VIOLET_KYLES_HOUSE,                           4,  4 ;  8
	map_const VIOLET_PRIMOS_HOUSE,                          4,  4 ;  9
	map_const ROUTE_32_RUINS_OF_ALPH_GATE,                  5,  4 ; 10
	map_const ROUTE_32_POKECENTER_1F,                       6,  4 ; 11
	map_const ROUTE_36_RUINS_OF_ALPH_GATE,                  4,  4 ; 12
	map_const ROUTE_36_VIOLET_GATE,                         5,  4 ; 13
	map_const EARLS_POKEMON_ACADEMY_B1F,                    7,  7 ; 14
	map_const VIOLET_MOVE_TUTOR_HOUSE,                      4,  4 ; 15
	endgroup

	newgroup GOLDENROD                                            ; 11
	map_const ROUTE_34,                                    12, 27 ;  1
	map_const GOLDENROD_CITY,                              21, 18 ;  2
	map_const GOLDENROD_GYM,                               12, 10 ;  3
	map_const GOLDENROD_BIKE_SHOP,                          4,  4 ;  4
	map_const GOLDENROD_HAPPINESS_RATER,                    4,  4 ;  5
	map_const BILLS_FAMILYS_HOUSE,                          4,  4 ;  6
	map_const GOLDENROD_MAGNET_TRAIN_STATION,              10,  9 ;  7
	map_const GOLDENROD_FLOWER_SHOP,                        4,  4 ;  8
	map_const GOLDENROD_PP_SPEECH_HOUSE,                    4,  4 ;  9
	map_const GOLDENROD_NAME_RATER,                         4,  4 ; 10
	map_const GOLDENROD_DEPT_STORE_1F,                      8,  4 ; 11
	map_const GOLDENROD_DEPT_STORE_2F,                      8,  4 ; 12
	map_const GOLDENROD_DEPT_STORE_3F,                      8,  4 ; 13
	map_const GOLDENROD_DEPT_STORE_4F,                      8,  4 ; 14
	map_const GOLDENROD_DEPT_STORE_5F,                      8,  4 ; 15
	map_const GOLDENROD_DEPT_STORE_6F,                      8,  4 ; 16
	map_const GOLDENROD_DEPT_STORE_ELEVATOR,                2,  2 ; 17
	map_const GOLDENROD_DEPT_STORE_ROOF,                    9,  7 ; 18
	map_const GOLDENROD_GAME_CORNER,                       10,  7 ; 19
	map_const GOLDENROD_POKECENTER_1F,                      8,  4 ; 20
	map_const ILEX_FOREST_AZALEA_GATE,                      5,  4 ; 21
	map_const ROUTE_34_ILEX_FOREST_GATE,                    4,  4 ; 22
	map_const DAY_CARE,                                     4,  4 ; 23
	map_const GOLDENROD_HOME_DECO_STORE_1,                  4,  4 ; 24
	map_const GOLDENROD_HOME_DECO_STORE_2,                  4,  4 ; 25
	map_const GOLDENROD_HOME_DECO_STORE_3,                  4,  4 ; 26
	map_const GOLDENROD_HOME_DECO_STORE_4,                  4,  4 ; 27
	map_const GOLDENROD_FLOWER_SHOP_GARDEN,                 8,  9 ; 28
	map_const GOLDENROD_MOVE_TUTOR_HOUSE,                   4,  4 ; 29
	map_const GOLDENROD_ART_GALLERY,                       17, 14 ; 30
	map_const GOLDENROD_ART_GALLERY_EAST_WING,             11, 10 ; 31
	map_const GOLDENROD_ART_GALLERY_WEST_WING,             11, 10 ; 32
	endgroup

	newgroup VERMILION                                            ; 12
	map_const ROUTE_6,                                     15, 13 ;  1
	map_const ROUTE_11,                                    20, 11 ;  2
	map_const VERMILION_CITY,                              20, 19 ;  3
	map_const VERMILION_FISHING_SPEECH_HOUSE,               4,  4 ;  4
	map_const VERMILION_POKECENTER_1F,                      6,  4 ;  5
	map_const POKEMON_FAN_CLUB,                             5,  4 ;  6
	map_const VERMILION_MAGNET_TRAIN_SPEECH_HOUSE,          4,  4 ;  7
	map_const VERMILION_MART,                               6,  4 ;  8
	map_const VERMILION_DIGLETTS_CAVE_SPEECH_HOUSE,         4,  4 ;  9
	map_const VERMILION_GYM,                                7, 10 ; 10
	map_const ROUTE_6_SAFFRON_GATE,                         4,  4 ; 11
	map_const ROUTE_6_UNDERGROUND_PATH_ENTRANCE,            4,  4 ; 12
	map_const ROUTE_11_ROUTE_12_GATE,                       5,  4 ; 13
	map_const VERMILION_SAILORS_HOUSE,                      4,  4 ; 14
	endgroup

	newgroup PALLET                                               ; 13
	map_const ROUTE_1,                                     11, 18 ;  1
	map_const PALLET_TOWN,                                 10, 10 ;  2
	map_const REDS_HOUSE_1F,                                4,  4 ;  3
	map_const REDS_HOUSE_2F,                                4,  4 ;  4
	map_const BLUES_HOUSE,                                  4,  4 ;  5
	map_const OAKS_LAB,                                     5,  6 ;  6
	map_const ROUTE_1_VIRIDIAN_GATE,                        4,  4 ;  7
	endgroup

	newgroup PEWTER                                               ; 14
	map_const ROUTE_3,                                     35, 10 ;  1
	map_const PEWTER_CITY,                                 20, 19 ;  2
	map_const PEWTER_NIDORAN_SPEECH_HOUSE,                  4,  4 ;  3
	map_const PEWTER_GYM,                                   7, 11 ;  4
	map_const PEWTER_MART,                                  6,  4 ;  5
	map_const PEWTER_POKECENTER_1F,                         6,  4 ;  6
	map_const PEWTER_SNOOZE_SPEECH_HOUSE,                   4,  4 ;  7
	map_const ROUTE_3_POKECENTER_1F,                        6,  4 ;  8
	map_const PEWTER_MUSEUM_1F,                            15, 10 ;  9
	map_const PEWTER_MUSEUM_2F,                            10,  7 ; 10
	map_const PEWTER_BERRY_SPEECH_HOUSE,                    4,  4 ; 11
	endgroup

	newgroup FAST_SHIP                                            ; 15
	map_const OLIVINE_PORT,                                10, 15 ;  1
	map_const VERMILION_PORT,                              16, 13 ;  2
	map_const FAST_SHIP_1F,                                24,  7 ;  3
	map_const FAST_SHIP_CABINS_NNW_NNE_NE,                  4, 16 ;  4
	map_const FAST_SHIP_CABINS_SW_SSW_NW,                   4, 16 ;  5
	map_const FAST_SHIP_CABINS_SE_SSE_CAPTAINS_CABIN,       5, 17 ;  6
	map_const FAST_SHIP_B1F,                               20,  8 ;  7
	map_const OLIVINE_PORT_PASSAGE,                         5,  4 ;  8
	map_const VERMILION_PORT_PASSAGE,                       5,  4 ;  9
	map_const MOUNT_MOON_SQUARE,                           15,  9 ; 10
	map_const MOUNT_MOON_GIFT_SHOP,                         4,  4 ; 11
	map_const TIN_TOWER_ROOF,                               8, 11 ; 12
	map_const FARAWAY_ISLAND_OUTSIDE,                      17, 23 ; 13
	map_const FARAWAY_ISLAND_INSIDE,                       14, 12 ; 14
	endgroup

	newgroup INDIGO                                               ; 16
	map_const ROUTE_23,                                    10, 72 ;  1
	map_const INDIGO_PLATEAU_POKECENTER_1F,                11,  9 ;  2
	map_const WILLS_ROOM,                                   7, 11 ;  3
	map_const KOGAS_ROOM,                                   7, 11 ;  4
	map_const BRUNOS_ROOM,                                  7, 11 ;  5
	map_const KARENS_ROOM,                                  7, 11 ;  6
	map_const LANCES_ROOM,                                  5, 12 ;  7
	map_const HALL_OF_FAME,                                 5,  7 ;  8
	map_const INDIGO_PLATEAU,                              10, 12 ;  9
	endgroup

	newgroup FUCHSIA                                              ; 17
	map_const ROUTE_12,                                    10, 35 ;  1
	map_const ROUTE_12_SUPER_ROD_HOUSE,                     4,  4 ;  2
	map_const ROUTE_13,                                    30,  9 ;  3
	map_const ROUTE_14,                                    13, 20 ;  4
	map_const ROUTE_15,                                    25, 10 ;  5
	map_const ROUTE_16,                                    10, 16 ;  6
	map_const ROUTE_17,                                    10, 41 ;  7
	map_const ROUTE_18_WEST,                               12,  7 ;  8
	map_const ROUTE_18_EAST,                               11, 10 ;  9	
	map_const FUCHSIA_CITY,                                20, 18 ; 10
	map_const FUCHSIA_MART,                                 6,  4 ; 11
	map_const SAFARI_ZONE_FUCHSIA_GATE,                     6,  4 ; 12
	map_const FUCHSIA_GYM,                                  7, 10 ; 13
	map_const BILLS_OLDER_SISTERS_HOUSE,                    4,  4 ; 14
	map_const FUCHSIA_POKECENTER_1F,                        6,  4 ; 15
	map_const SAFARI_ZONE_WARDENS_HOME,                     5,  4 ; 16
	map_const ROUTE_15_FUCHSIA_GATE,                        5,  4 ; 17
	map_const ROUTE_16_FUCHSIA_SPEECH_HOUSE,                4,  4 ; 18
	map_const ROUTE_16_GATE,                                5,  4 ; 19
	map_const ROUTE_18_EAST_WEST_GATE,                      5,  4 ; 20
	map_const FUCHSIA_CINNABAR_HOUSE_1,                     4,  4 ; 21
	endgroup

	newgroup LAVENDER                                             ; 18
	map_const ROUTE_8,                                     20,  9 ;  1
	map_const ROUTE_10_SOUTH,                              12, 10 ;  2
	map_const LAVENDER_TOWN,                               12, 10 ;  3
	map_const LAVENDER_POKECENTER_1F,                       6,  4 ;  4
	map_const MR_FUJIS_HOUSE,                               5,  4 ;  5
	map_const LAVENDER_SPEECH_HOUSE,                        4,  4 ;  6
	map_const LAVENDER_NAME_RATER,                          4,  4 ;  7
	map_const LAVENDER_MART,                                6,  4 ;  8
	map_const SOUL_HOUSE,                                   5,  5 ;  9
	map_const LAV_RADIO_TOWER_1F,                          10,  4 ; 10
	map_const ROUTE_12_LAVENDER_GATE,                       4,  4 ; 11
	map_const ROUTE_8_SAFFRON_GATE,                         5,  4 ; 12
	endgroup

	newgroup SILVER                                               ; 19
	map_const ROUTE_28,                                    21,  9 ;  1
	map_const MT_SILVER_OUTSIDE,                           20, 15 ;  2
	map_const MT_SILVER_PEAK,                              16, 27 ;  3
	map_const MT_SILVER_POKECENTER_1F,                      6,  4 ;  4
	map_const ROUTE_28_STEEL_WING_HOUSE,                    4,  4 ;  5
	endgroup

	newgroup CABLE_CLUB                                           ; 20
	map_const POKECENTER_2F,                                8,  4 ;  1
	map_const TRADE_CENTER,                                 5,  4 ;  2
	map_const COLOSSEUM,                                    5,  4 ;  3
	endgroup

	newgroup CELADON                                              ; 21
	map_const ROUTE_7,                                     16,  9 ;  1
	map_const CELADON_CITY,                                22, 18 ;  2
	map_const CELADON_DEPT_STORE_1F,                        8,  4 ;  3
	map_const CELADON_DEPT_STORE_2F,                        8,  4 ;  4
	map_const CELADON_DEPT_STORE_3F,                        8,  4 ;  5
	map_const CELADON_DEPT_STORE_4F,                        8,  4 ;  6
	map_const CELADON_DEPT_STORE_5F,                        8,  4 ;  7
	map_const CELADON_DEPT_STORE_6F,                        8,  4 ;  8
	map_const CELADON_DEPT_STORE_ELEVATOR,                  2,  2 ;  9
	map_const CELADON_MANSION_1F,                           4,  5 ; 10
	map_const CELADON_MANSION_2F,                           4,  5 ; 11
	map_const CELADON_MANSION_3F,                           4,  5 ; 12
	map_const CELADON_MANSION_ROOF,                         4,  5 ; 13
	map_const CELADON_MANSION_ROOF_HOUSE,                   4,  4 ; 14
	map_const CELADON_POKECENTER_1F,                        6,  4 ; 15
	map_const CELADON_GAME_CORNER,                         10,  7 ; 16
	map_const CELADON_GAME_CORNER_PRIZE_ROOM,               4,  4 ; 17
	map_const CELADON_GYM,                                 17, 14 ; 18
	map_const CELADON_CAFE,                                 6,  4 ; 19
	map_const ROUTE_7_SAFFRON_GATE,                         5,  4 ; 20
	map_const CELADON_HOME_DECO_STORE_1F,                   6,  4 ; 21
	map_const CELADON_HOME_DECO_STORE_B1F,                  6,  4 ; 22
	map_const CELADON_HOME_DECO_STORE_B2F,                  5,  3 ; 23
	map_const CELADON_CURSE_HOUSE,                          4,  4 ; 24
	map_const CELADON_HOTEL_1F,                             9,  4 ; 25
	map_const CELADON_HOTEL_POOL,                           7,  4 ; 26
	map_const EUSINES_HOUSE,                                4,  4 ; 27
	map_const ROUTE_7_UNDERGROUND_PATH_ENTRANCE,            4,  4 ; 28
	map_const ROCKET_UNDERGROUND_TUNNEL,                   16,  7 ; 29
	map_const CELADON_ROCKET_HIDEOUT_B4F,                  13, 14 ; 30	
	endgroup

	newgroup CIANWOOD                                             ; 22
	map_const ROUTE_40,                                    10, 18 ;  1
	map_const ROUTE_41,                                    25, 27 ;  2
	map_const CIANWOOD_CITY,                               15, 27 ;  3
	map_const MANIAS_HOUSE,                                 4,  4 ;  4
	map_const CIANWOOD_GYM,                                 9,  9 ;  5
	map_const CIANWOOD_POKECENTER_1F,                       6,  4 ;  6
	map_const CIANWOOD_PHARMACY,                            4,  4 ;  7
	map_const CIANWOOD_LUGIA_SPEECH_HOUSE,                  4,  4 ;  8
	map_const CIANWOOD_BEASTS_HOUSE,                        4,  4 ;  9
	map_const CIANWOOD_MOVE_TUTOR_HOUSE,                    4,  4 ; 10
	map_const CIANWOOD_PHOTO_STUDIO,                        4,  4 ; 11
	endgroup

	newgroup VIRIDIAN                                             ; 23
	map_const ROUTE_2,                                     10, 36 ;  1
	map_const ROUTE_22,                                    20,  9 ;  2
	map_const ROUTE_26,                                    11, 54 ;  3
	map_const VIRIDIAN_CITY,                               20, 18 ;  4
	map_const VIRIDIAN_GYM,                                 7, 23 ;  5
	map_const VIRIDIAN_NICKNAME_SPEECH_HOUSE,               4,  4 ;  6
	map_const VIRIDIAN_TRAINER_SPEECH_HOUSE,                4,  4 ;  7
	map_const VIRIDIAN_WHITNEY_FAN_HOUSE,                   4,  4 ;  8
	map_const TRAINER_HOUSE_1F,                             5,  6 ;  9
	map_const TRAINER_HOUSE_B1F,                            5,  8 ; 10
	map_const VIRIDIAN_MART,                                6,  4 ; 11
	map_const VIRIDIAN_POKECENTER_1F,                       6,  4 ; 12
	map_const ROUTE_2_NUGGET_HOUSE,                         4,  4 ; 13
	map_const ROUTE_2_GATE,                                 4,  4 ; 14
	map_const ROUTE_2_VIRIDIAN_FOREST_GATE,                 4,  4 ; 15
	map_const VIRIDIAN_FOREST_ROUTE_2_GATE,                 4,  4 ; 16
	map_const VIRIDIAN_FOREST_HOUSE,                        4,  4 ; 17
	map_const POKEMON_LEAGUE_GATE,                         21, 16 ; 18
	map_const ROUTE_26_HEAL_HOUSE,                          4,  4 ; 19
	map_const DAY_OF_WEEK_SIBLINGS_HOUSE,                   4,  4 ; 20
	endgroup

	newgroup NEW_BARK                                             ; 24
	map_const ROUTE_27,                                    40, 10 ;  1
	map_const ROUTE_29,                                    29, 11 ;  2
	map_const NEW_BARK_TOWN,                               10, 10 ;  3
	map_const ELMS_LAB,                                     5,  6 ;  4
	map_const PLAYERS_HOUSE_1F,                             6,  4 ;  5
	map_const PLAYERS_HOUSE_2F,                             4,  3 ;  6
	map_const PLAYERS_NEIGHBORS_HOUSE,                      4,  4 ;  7
	map_const ELMS_HOUSE,                                   4,  4 ;  8
	map_const ROUTE_27_AERIAL_ACE_HOUSE,                    4,  4 ;  9
	map_const ROUTE_29_ROUTE_46_GATE,                       4,  4 ; 10
	map_const LYRAS_HOUSE_1F,                               6,  4 ; 11
	map_const LYRAS_HOUSE_2F,                               4,  3 ; 12
	endgroup

	newgroup SAFFRON                                              ; 25
	map_const SAFFRON_CITY,                                20, 20 ;  1
	map_const FIGHTING_DOJO,                                5,  7 ;  2
	map_const SAFFRON_GYM,                                 13,  9 ;  3
	map_const SAFFRON_MART,                                 6,  4 ;  4
	map_const SAFFRON_POKECENTER_1F,                        6,  4 ;  5
	map_const MR_PSYCHICS_HOUSE,                            4,  4 ;  6
	map_const SAFFRON_MAGNET_TRAIN_STATION,                10,  9 ;  7
	map_const SILPH_CO_1F,                                 11,  6 ;  8
	map_const COPYCATS_HOUSE_1F,                            4,  4 ;  9
	map_const COPYCATS_HOUSE_2F,                            4,  3 ; 10
	map_const ROUTE_5_UNDERGROUND_PATH_ENTRANCE,            4,  4 ; 11
	map_const ROUTE_5_SAFFRON_GATE,                         4,  4 ; 12
	map_const ROUTE_5_CLEANSE_TAG_HOUSE,                    4,  4 ; 13
	map_const SAFFRON_AVICULTURAL_SOCIETY_1F,               6,  5 ; 14
	map_const SAFFRON_AVICULTURAL_SOCIETY_2F,               6,  6 ; 15
	map_const SAFFRON_AVICULTURAL_SOCIETY_3F,               7,  8 ; 16	
	map_const SAFFRON_ODDISH_DOLL_HOUSE,                    4,  4 ; 17
	endgroup

	newgroup CHERRYGROVE                                          ; 26
	map_const ROUTE_30,                                    14, 27 ;  1
	map_const ROUTE_31,                                    21,  9 ;  2
	map_const CHERRYGROVE_CITY,                            21, 10 ;  3
	map_const CHERRYGROVE_MART,                             6,  4 ;  4
	map_const CHERRYGROVE_POKECENTER_1F,                    6,  4 ;  5
	map_const CHERRYGROVE_GYM_SPEECH_HOUSE,                 4,  4 ;  6
	map_const GUIDE_GENTS_HOUSE,                            4,  4 ;  7
	map_const CHERRYGROVE_EVOLUTION_SPEECH_HOUSE,           4,  4 ;  8
	map_const ROUTE_30_BERRY_HOUSE,                         4,  4 ;  9
	map_const MR_POKEMONS_HOUSE,                            4,  4 ; 10
	map_const ROUTE_31_VIOLET_GATE,                         5,  4 ; 11
	map_const CHERRYGROVE_MOVE_TUTOR_HOUSE,                 4,  4 ; 12
	endgroup
	
	newgroup SAFARI												  ; 27
	map_const SAFARI_ZONE_HUB,                             20, 17 ;  1
	map_const SAFARI_ZONE_EAST,                            18, 15 ;  2
	map_const SAFARI_ZONE_NORTH,                           24, 21 ;  3
	map_const SAFARI_ZONE_WEST,                            19, 16 ;  4
	map_const SAFARI_ZONE_HUB_REST_HOUSE,                   4,  4 ;  5
	map_const SAFARI_ZONE_EAST_REST_HOUSE,                  4,  4 ;  6
	map_const SAFARI_ZONE_NORTH_REST_HOUSE,                 4,  4 ;  7
	map_const SAFARI_ZONE_WEST_REST_HOUSE_1,                4,  4 ;  8
	map_const SAFARI_ZONE_WEST_REST_HOUSE_2,                4,  4 ;  9
	endgroup

	newgroup BATTLE_TOWER										  ; 28
	map_const BATTLE_TOWER_OUTSIDE,                        11, 13 ;  1
	map_const BATTLE_TOWER_1F,                             11,  8 ;  2
	map_const BATTLE_TOWER_2F,                             11,  5 ;  3
	map_const BATTLE_TOWER_BATTLE_ROOM,                     4,  4 ;  4
	map_const BATTLE_TOWER_ELEVATOR,                        2,  2 ;  5
	map_const BATTLE_TOWER_HALLWAY,                        11,  2 ;  6
	map_const ROUTE_40_BATTLE_TOWER_GATE,                   4,  4 ;  7
	endgroup

	newgroup JOHTO_SAFARI                                         ; 29
	map_const ROUTE_47,                                    37, 19 ;  1
	map_const ROUTE_48,                                    18, 10 ;  2
	map_const CLIFF_EDGE_GATE,                             16, 14 ;  3
	map_const CLIFF_CAVE,                                   7, 20 ;  4
	map_const JOHTO_SAFARI_ZONE_GATE,                      14, 11 ;  5
	map_const JOHTO_SAFARI_ZONE_GATE_POKECENTER_1F,         6,  4 ;  6
	map_const JOHTO_SAFARI_ZONE_ENTRANCE,                   6,  5 ;  7
	map_const JOHTO_SAFARI_ZONE_PEAKS,                     20, 24 ;  8
	map_const JOHTO_SAFARI_ZONE_PLAINS,                    20, 16 ;  9
	map_const JOHTO_SAFARI_ZONE_DESERT,                    22, 19 ; 10
	map_const JOHTO_SAFARI_ZONE_MARSHLAND,                 21, 17 ; 11
	endgroup

DEF NUM_MAP_GROUPS EQU const_value ; 29
