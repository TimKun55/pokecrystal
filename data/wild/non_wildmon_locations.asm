MACRO casinomon
; species, coins needed
	dw \1
	dw \2
ENDM

MACRO specialencounter
; species, event flag, map, hint
	dw \1
	dw \2
	map_id \3
	dw \4
ENDM

CasinoMons::
; usually 3 per region, but not a hard coded limit
	; region map ; 2 bytes (group/ID)
	; species, coins (2 bytes)

	; johto, from maps\goldenrodgamecorner.asm
	map_id GOLDENROD_GAME_CORNER
	casinomon ABRA, GOLDENRODGAMECORNER_ABRA_COINS
	casinomon CUBONE, GOLDENRODGAMECORNER_CUBONE_COINS
	casinomon WOBBUFFET, GOLDENRODGAMECORNER_WOBBUFFET_COINS 
	dw -1
	; kanto, from maps\celadongamecornerprizeroom.asm
	map_id CELADON_GAME_CORNER_PRIZE_ROOM
	casinomon PORYGON, CELADONGAMECORNERPRIZEROOM_PORYGON_COINS 
	casinomon PORYGON2, CELADONGAMECORNERPRIZEROOM_PORYGON2_COINS 
	casinomon PORYGON_Z, CELADONGAMECORNERPRIZEROOM_PORYGON_Z_COINS 
	dw -1

NPCTradeMons_Locations::
; corresponds to NPCTrades:: in data\events\npc_trades.asm
	table_width 2 ; map is 2 bytes
	map_id VIOLET_KYLES_HOUSE           ; MAPGROUP_VIOLET,      MAP_VIOLET_KYLES_HOUSE
	map_id AZALEA_POKECENTER_1F         ; MAPGROUP_AZALEA,      MAP_AZALEA_POKECENTER_1F
	map_id GOLDENROD_DEPT_STORE_5F      ; MAPGROUP_GOLDENROD,   MAP_GOLDENROD_DEPT_STORE_5F
	map_id GOLDENROD_UNDERGROUND        ; MAPGROUP_GOLDENROD,   MAP_GOLDENROD_UNDERGROUND
	map_id GOLDENROD_POKECENTER_1F      ; MAPGROUP_GOLDENROD,   MAP_GOLDENROD_POKECENTER_1F
	map_id GOLDENROD_POKECENTER_1F      ; MAPGROUP_GOLDENROD,   MAP_GOLDENROD_POKECENTER_1F
	map_id GOLDENROD_POKECENTER_1F      ; MAPGROUP_GOLDENROD,   MAP_GOLDENROD_POKECENTER_1F	
	map_id ECRUTEAK_ITEMFINDER_HOUSE	; MAPGROUP_ECRUTEAK,    MAP_ECRUTEAK_ITEMFINDER_HOUSE
	map_id OLIVINE_TIMS_HOUSE           ; MAPGROUP_OLIVINE,     MAP_OLIVINE_TIMS_HOUSE 
	map_id CIANWOOD_POKECENTER_1F       ; MAPGROUP_CIANWOOD,    MAP_CIANWOOD_POKECENTER_1F
	map_id BLACKTHORN_EMYS_HOUSE        ; MAPGROUP_BLACKTHORN,  MAP_BLACKTHORN_EMYS_HOUSE
	map_id PEWTER_POKECENTER_1F         ; MAPGROUP_PEWTER,      MAP_PEWTER_POKECENTER_1F
	map_id ROUTE_14                     ; MAPGROUP_FUCHSIA,     MAP_ROUTE_14
	map_id POWER_PLANT                  ; MAPGROUP_CERULEAN,    MAP_POWER_PLANT
	assert_table_length NUM_NPC_TRADES

EventWildMons::
; BROKEN: replace map_id with -1 to hide location but keep hint
; specialencounter 	 SPECIES,   EVENT_FLAG,                         map_id, blurb string ptr
	specialencounter LAPRAS, 	-1, 								UNION_CAVE_B2F, FridayLapras_Str ; reoccurs every Friday
	specialencounter ELECTRODE, -1, 								TEAM_ROCKET_BASE_B2F, Trap_Electrode_Str ; keep location hidden
	specialencounter SUDOWOODO, EVENT_FOUGHT_SUDOWOODO, 			ROUTE_36, SudowoodoEvent_Str
	specialencounter GYARADOS, 	EVENT_LAKE_OF_RAGE_RED_GYARADOS, 	LAKE_OF_RAGE, ShinyGyarados_Str
	specialencounter VOLCARONA, EVENT_FOUGHT_VOLCARONA, 			MOUNT_MORTAR_1F_OUTSIDE, VolcaronaEvent_Str
	specialencounter SNORLAX, 	EVENT_FOUGHT_SNORLAX, 				ROUTE_11, SnorlaxEvent_Str
	specialencounter RAIKOU,	EVENT_FOUGHT_RAIKOU, 				LAKE_OF_RAGE, RaikouEvent_Str ; will not normally be seen by player w/o Dex Splash Page, may need new EVENT constant
	specialencounter ENTEI, 	EVENT_FOUGHT_ENTEI, 				BURNED_TOWER_B1F, EnteiEvent_Str ; will not normally be seen by player w/o Dex Splash Page, may need new EVENT constant
	specialencounter SUICUNE,	EVENT_FOUGHT_SUICUNE, 				TIN_TOWER_1F, SuicuneEvent_Str ; will not normally be seen by player w/o Dex Splash Page, may need new EVENT constant
	specialencounter CELEBI, 	EVENT_CELEBI_FATEFUL_ENCOUNTER, 	ILEX_FOREST, CelebiEvent_Str ; will not normally be seen by player w/o Dex Splash Page, may need new EVENT constant
	specialencounter LUGIA, 	EVENT_FOUGHT_LUGIA, 				WHIRL_ISLAND_LUGIA_CHAMBER, LugiaEvent_Str ; will not normally be seen by player w/o Dex Splash Page, may need new EVENT constant
	specialencounter HO_OH, 	EVENT_FOUGHT_HO_OH,  				TIN_TOWER_ROOF, HoOhEvent_Str ; will not normally be seen by player w/o Dex Splash Page, may need new EVENT constant
	specialencounter ARTICUNO, 	EVENT_FOUGHT_ARTICUNO, 				ROUTE_14, ArticunoEvent_Str ; will not normally be seen by player w/o Dex Splash Page, may need new EVENT constant
	specialencounter ZAPDOS, 	EVENT_FOUGHT_ZAPDOS, 				ROUTE_4, ZapdosEvent_Str ; will not normally be seen by player w/o Dex Splash Page, may need new EVENT constant
	specialencounter MOLTRES, 	EVENT_FOUGHT_MOLTRES, 				CINNABAR_ISLAND, MoltresEvent_Str ; will not normally be seen by player w/o Dex Splash Page, may need new EVENT constant
	specialencounter MEWTWO, 	EVENT_CERULEAN_CAVE_B1F_MEWTWO, 	CERULEAN_CAVE_B1F, MewtwoEvent_Str ; will not normally be seen by player w/o Dex Splash Page, may need new EVENT constant
	specialencounter MEW, 		EVENT_FARAWAY_ISLAND_MEW, 			FARAWAY_ISLAND_INSIDE, MewEvent_Str ; will not normally be seen by player w/o Dex Splash Page, may need new EVENT constant
	dw -1

; LoadWildMon Dex Hints, max 18 chars per line
FridayLapras_Str:
	db 	 "Appears every"
	next "Friday, lonely in"
	next "hidden sea cave.@"
Trap_Electrode_Str:
	db 	 "CAUTION:"
	next "Can be disguised"
	next "as an item.@"
SudowoodoEvent_Str:
	db 	 "Unassuming fake"
	next "tree. Vengeful if"
	next "watered. Lvl 20.@"
ShinyGyarados_Str:
	db 	 "Unique rampaging"
	next "Red Gyarados."
	next "Lvl 30.@"
VolcaronaEvent_Str:
	db 	 "A lone flame in a"
	next "dark mountain."
	next "Lvl 35.@"
SnorlaxEvent_Str:
	db 	 "Guaranteed to be"
	next "holding Leftovers."
	next "Lvl 60.@"
RaikouEvent_Str:
	db 	 "After the Bell."
	next "Rain and trees."
	next "Lvl 40.@"
EnteiEvent_Str:
	db 	 "After the Bell."
	next "Returns home."
	next "Lvl 40.@"
SuicuneEvent_Str:
	db 	 "Clear Bell is the"
	next "key to the hunt."
	next "Lvl 40.@"
CelebiEvent_Str:
	db   "Find all 26 to"
	next "find the GS Ball."
	next "Offer to Shrine.@"
LugiaEvent_Str:
	db 	 "Silver Wing, from"
	next "elder after Three"
	next "powerful Birds.@"
HoOhEvent_Str:
	db 	 "Rainbow Wing given"
	next "after Four trials"
	next "and Three Beasts.@"
ArticunoEvent_Str:
 	db 	 "Defeat a Prima."
 	next "Nest is South."
 	next "Lvl 70.@"
ZapdosEvent_Str:
 	db 	 "Defeat a Veteran."
 	next "Nest is North."
 	next "Lvl 70.@"
MoltresEvent_Str:
 	db 	 "Defeat a Leader."
 	next "Nest is South."
 	next "Lvl 70.@"
MewtwoEvent_Str:
 	db 	 "Secret entrance"
 	next "for Cave."
 	next "Lvl 85.@"
MewEvent_Str:
 	db 	 "Find a Map,"
 	next "sail Faraway."
 	next "Lvl 60.@"

GiftMons::
; replace map_id with -1 to hide location but keep hint
; species, EVENT_FLAG, map_id, blurb string ptr
	specialencounter SHUCKLE, 	 EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM, 	MANIAS_HOUSE, ShuckieEvent_Str ; EVENT_GOT_SHUCKIE / EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	specialencounter PORYGON,    EVENT_GOLDENROD_GAME_CORNER_GOT_PORYGON,       GOLDENROD_GAME_CORNER, PorygonEvent_Str
	specialencounter SPEAROW,    EVENT_GOT_KENYA, 								ROUTE_35_GOLDENROD_GATE, KenyaEvent_Str
	specialencounter DRATINI, 	 EVENT_GOT_DRATINI, 							DRAGON_SHRINE, ExtremespeedDratini_Str
	specialencounter EEVEE,	 	 EVENT_GOT_EEVEE, 								BILLS_FAMILYS_HOUSE, BillsEevee_Str
	specialencounter TYROGUE, 	 EVENT_GOT_TYROGUE_FROM_KIYO, 					MOUNT_MORTAR_1F_OUTSIDE, TyrogueEvent_Str
	specialencounter AERODACTYL, EVENT_GAVE_PEWTER_SCIENTIST_OLD_AMBER, 		PEWTER_MUSEUM_1F, OldAmberEvent_Str
	specialencounter KABUTO, 	 EVENT_GAVE_PEWTER_SCIENTIST_DOME_FOSSIL, 		PEWTER_MUSEUM_1F, DomeFossil_Str
	specialencounter OMANYTE, 	 EVENT_GAVE_PEWTER_SCIENTIST_HELIX_FOSSIL, 		PEWTER_MUSEUM_1F, HelixFossil_Str
	dw -1

; GivePoke Dex Hints, max 18 chars per line
ShuckieEvent_Str:
	db 	 "Happiness over 150"
	next "may inspire change"
	next "of heart, forever.@"
PorygonEvent_Str:
	db   "Lvl 15 - travelled"
	next "from Kanto. Need"
	next "6,000 coins.@"
KenyaEvent_Str:
	db 	 "Plucky bird"
	next "carrying mail"
	next "for Route 31.@"
ExtremespeedDratini_Str:
	db 	 "Extremespeed is"
	next "rewarded as a true"
	next "virtue reflection.@"
BillsEevee_Str:
	db 	 "Lvl 20 - Cute"
	next "#mon with un-"
	next "limited potential.@"
TyrogueEvent_Str:
	db 	 "Gift from Kiyo,"
	next "Karate Expert,"
	next "Training alone.@"
OldAmberEvent_Str:
 	db   "Dug up where the"
 	next "stars have fallen."
 	next "@"
DomeFossil_Str:
 	db   "Dug up where the"
 	next "stars have fallen."
 	next "@"
HelixFossil_Str:
 	db   "Dug up where the"
 	next "stars have fallen."
 	next "@"