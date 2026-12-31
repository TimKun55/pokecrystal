; Landmarks indexes (see data/maps/landmarks.asm)
	const_def
	const LANDMARK_SPECIAL           ; 00

DEF JOHTO_LANDMARK EQU const_value
	const LANDMARK_NEW_BARK_TOWN     ; 01
	const LANDMARK_ROUTE_29          ; 02
	const LANDMARK_CHERRYGROVE_CITY  ; 03
	const LANDMARK_ROUTE_30          ; 04
	const LANDMARK_ROUTE_31          ; 05
	const LANDMARK_VIOLET_CITY       ; 06
	const LANDMARK_SPROUT_TOWER      ; 07
	const LANDMARK_ROUTE_32          ; 08
	const LANDMARK_RUINS_OF_ALPH     ; 09
	const LANDMARK_UNION_CAVE        ; 0a
	const LANDMARK_ROUTE_33          ; 0b
	const LANDMARK_SLOWPOKE_WELL     ; 0c
	const LANDMARK_AZALEA_TOWN       ; 0d
	const LANDMARK_ILEX_FOREST       ; 0e
	const LANDMARK_ROUTE_34          ; 0f
	const LANDMARK_GOLDENROD_CITY    ; 10
	const LANDMARK_RADIO_TOWER       ; 11
	const LANDMARK_ROUTE_35          ; 12
	const LANDMARK_NATIONAL_PARK     ; 13
	const LANDMARK_ROUTE_36          ; 14
	const LANDMARK_ROUTE_37          ; 15
	const LANDMARK_ECRUTEAK_CITY     ; 16
	const LANDMARK_TIN_TOWER         ; 17
	const LANDMARK_BURNED_TOWER      ; 18
	const LANDMARK_ROUTE_38          ; 19
	const LANDMARK_ROUTE_39          ; 1a
	const LANDMARK_OLIVINE_CITY      ; 1b
	const LANDMARK_LIGHTHOUSE        ; 1c
	const LANDMARK_BATTLE_TOWER      ; 1d
	const LANDMARK_ROUTE_40          ; 1e
	const LANDMARK_WHIRL_ISLANDS     ; 1f
	const LANDMARK_ROUTE_41          ; 20
	const LANDMARK_CIANWOOD_CITY     ; 21
	const LANDMARK_ROUTE_47          ; 22
	const LANDMARK_ROUTE_48          ; 23
	const LANDMARK_JOHTO_SAFARI_ZONE ; 24
	const LANDMARK_ROUTE_42          ; 25
	const LANDMARK_MT_MORTAR         ; 26
	const LANDMARK_MAHOGANY_TOWN     ; 27
	const LANDMARK_ROUTE_43          ; 28
	const LANDMARK_LAKE_OF_RAGE      ; 29
	const LANDMARK_ROUTE_44          ; 2a
	const LANDMARK_ICE_PATH          ; 2b
	const LANDMARK_BLACKTHORN_CITY   ; 2c
	const LANDMARK_DRAGONS_DEN       ; 2d
	const LANDMARK_ROUTE_45          ; 2e
	const LANDMARK_DARK_CAVE         ; 2f
	const LANDMARK_ROUTE_46          ; 30
	const LANDMARK_ROUTE_27          ; 31
	const LANDMARK_MT_SILVER         ; 32
DEF JOHTO_LANDMARK_LAST EQU const_value - 1

DEF KANTO_LANDMARK EQU const_value
	const LANDMARK_PALLET_TOWN       ; 33
	const LANDMARK_ROUTE_1           ; 34
	const LANDMARK_VIRIDIAN_CITY     ; 35
	const LANDMARK_ROUTE_2           ; 36
	const LANDMARK_VIRIDIAN_FOREST   ; 37
	const LANDMARK_PEWTER_CITY       ; 38
	const LANDMARK_ROUTE_3           ; 39
	const LANDMARK_MT_MOON           ; 3a
	const LANDMARK_ROUTE_4           ; 3b
	const LANDMARK_CERULEAN_CITY     ; 3c
	const LANDMARK_ROUTE_24          ; 3d
	const LANDMARK_ROUTE_25          ; 3e
	const LANDMARK_ROUTE_5           ; 3f
	const LANDMARK_UNDERGROUND_PATH  ; 40
	const LANDMARK_ROUTE_6           ; 41
	const LANDMARK_VERMILION_CITY    ; 42
	const LANDMARK_DIGLETTS_CAVE     ; 43
	const LANDMARK_ROUTE_7           ; 44
	const LANDMARK_ROUTE_8           ; 45
	const LANDMARK_ROUTE_9           ; 46
	const LANDMARK_ROCK_TUNNEL       ; 47
	const LANDMARK_ROUTE_10          ; 48
	const LANDMARK_POWER_PLANT       ; 49
	const LANDMARK_LAVENDER_TOWN     ; 4a
	const LANDMARK_LAV_RADIO_TOWER   ; 4b
	const LANDMARK_CELADON_CITY      ; 4c
	const LANDMARK_SAFFRON_CITY      ; 4d
	const LANDMARK_ROUTE_11          ; 4e
	const LANDMARK_ROUTE_12          ; 4f
	const LANDMARK_ROUTE_13          ; 50
	const LANDMARK_ROUTE_14          ; 51
	const LANDMARK_ROUTE_15          ; 52
	const LANDMARK_ROUTE_16          ; 53
	const LANDMARK_ROUTE_17          ; 54
	const LANDMARK_ROUTE_18          ; 55
	const LANDMARK_FUCHSIA_CITY      ; 56
	const LANDMARK_SAFARI_ZONE       ; 57
	const LANDMARK_ROUTE_19          ; 58
	const LANDMARK_ROUTE_20          ; 59
	const LANDMARK_SEAFOAM_ISLANDS   ; 5a
	const LANDMARK_CINNABAR_ISLAND   ; 5b
	const LANDMARK_ROUTE_21          ; 5c
	const LANDMARK_ROUTE_22          ; 5d
	const LANDMARK_TOHJO_FALLS       ; 5e
	const LANDMARK_ROUTE_26          ; 5f
	const LANDMARK_LEAGUE_GATE       ; 60
	const LANDMARK_ROUTE_23          ; 61
	const LANDMARK_VICTORY_ROAD      ; 62
	const LANDMARK_INDIGO_PLATEAU    ; 63
	const LANDMARK_ROUTE_28          ; 64
DEF KANTO_LANDMARK_LAST EQU const_value - 1

DEF OTHER_LANDMARK EQU const_value
	const LANDMARK_CERULEAN_CAVE     ; 65
	const LANDMARK_FAST_SHIP         ; 66
	const LANDMARK_FARAWAY_ISLAND    ; 67
	
DEF NUM_LANDMARKS EQU const_value

; Saved Pokemon keep the numbers from before Route 47 was added, so that the
; places in older saves stay right. These three are saved after all the others.
; See GetCaughtLandmark and GetCaughtLandmarkName.
DEF FIRST_ADDED_LANDMARK EQU LANDMARK_ROUTE_47
DEF NUM_ADDED_LANDMARKS EQU LANDMARK_JOHTO_SAFARI_ZONE + 1 - FIRST_ADDED_LANDMARK

; used in CaughtData
	const_def $7f, -1
	const LANDMARK_UNKNOWN   ; $7f  default and failsafe; never a real place
	const LANDMARK_GIFT      ; $7e
	const LANDMARK_TRADE     ; $7d

; Regions
	const_def
	const JOHTO_REGION ; 0
	const KANTO_REGION ; 1
DEF NUM_REGIONS EQU const_value
