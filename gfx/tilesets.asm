MACRO tilecoll
; used in data/tilesets/*_collision.asm
	db COLL_\1, COLL_\2, COLL_\3, COLL_\4
ENDM


SECTION "Tileset Data 1", ROMX

TilesetKantoGFX::
INCBIN "gfx/tilesets/kanto.2bpp.lz"


TilesetKantoColl::
INCLUDE "data/tilesets/kanto_collision.asm"

Tileset0GFX::
TilesetJohtoGFX::
INCBIN "gfx/tilesets/johto.2bpp"


SECTION "Tileset Data 2", ROMX

TilesetPokecenterGFX::
INCBIN "gfx/tilesets/pokecenter.2bpp.lz"


TilesetPokecenterColl::
INCLUDE "data/tilesets/pokecenter_collision.asm"

TilesetPortGFX::
INCBIN "gfx/tilesets/port.2bpp.lz"

TilesetKantoHouseGFX::
INCBIN "gfx/tilesets/kanto_house.2bpp.lz"


TilesetKantoHouseColl::
INCLUDE "data/tilesets/kanto_house_collision.asm"

TilesetMansionGFX::
INCBIN "gfx/tilesets/mansion.2bpp.lz"


SECTION "Tileset Data 3", ROMX

TilesetTowerGFX::
INCBIN "gfx/tilesets/tower.2bpp.lz"


TilesetLabGFX::
INCBIN "gfx/tilesets/lab.2bpp.lz"


TilesetLabColl::
INCLUDE "data/tilesets/lab_collision.asm"

TilesetMartGFX::
INCBIN "gfx/tilesets/mart.2bpp.lz"


TilesetGameCornerGFX::
INCBIN "gfx/tilesets/game_corner.2bpp.lz"


SECTION "Tileset Data 4", ROMX


TilesetEFourChampionRoomColl::
INCLUDE "data/tilesets/e_four_champion_room_collision.asm"

TilesetParkGFX::
INCBIN "gfx/tilesets/park.2bpp.lz"


TilesetRadioTowerGFX::
INCBIN "gfx/tilesets/radio_tower.2bpp.lz"


TilesetRadioTowerColl::
INCLUDE "data/tilesets/radio_tower_collision.asm"

TilesetUndergroundGFX::
INCBIN "gfx/tilesets/underground.2bpp.lz"


TilesetUndergroundColl::
INCLUDE "data/tilesets/underground_collision.asm"


SECTION "Tileset Data 5", ROMX

TilesetBattleTowerInsideGFX::
INCBIN "gfx/tilesets/battle_tower_inside.2bpp.lz"


TilesetBattleTowerInsideColl::
INCLUDE "data/tilesets/battle_tower_inside_collision.asm"

TilesetJohtoModernGFX::
INCBIN "gfx/tilesets/johto_modern.2bpp"



SECTION "Tileset Data 6", ROMX

TilesetJohtoHouseGFX::
INCBIN "gfx/tilesets/johto_house.2bpp.lz"


TilesetJohtoHouseColl::
INCLUDE "data/tilesets/johto_house_collision.asm"


TilesetForestColl::
INCLUDE "data/tilesets/forest_collision.asm"



SECTION "Tileset Data 7", ROMX

TilesetRuinsOfAlphGFX::
TilesetHoOhWordRoomGFX::
TilesetKabutoWordRoomGFX::
TilesetOmanyteWordRoomGFX::
TilesetAerodactylWordRoomGFX::
INCBIN "gfx/tilesets/ruins_of_alph.2bpp.lz"


TilesetRuinsOfAlphColl::
INCLUDE "data/tilesets/ruins_of_alph_collision.asm"

TilesetBattleTowerOutsideGFX::
INCBIN "gfx/tilesets/battle_tower_outside.2bpp.lz"

TilesetCaveGFX::
INCBIN "gfx/tilesets/cave.2bpp.lz"


TilesetMansionColl::
INCLUDE "data/tilesets/mansion_collision.asm"



SECTION "Tileset Data 8", ROMX




TilesetJohto5Coll::
INCLUDE "data/tilesets/johto_5_collision.asm"


TilesetTraditionalHouseGFX::
INCBIN "gfx/tilesets/traditional_house.2bpp.lz"


SECTION "Tileset Data 9", ROMX








SECTION "Tileset Data 10", ROMX









SECTION "Tileset Data 11", ROMX






TilesetPlayersRoomColl::
INCLUDE "data/tilesets/players_room_collision.asm"

TilesetCaveColl::
INCLUDE "data/tilesets/cave_collision.asm"

TilesetJohtoModernColl::
INCLUDE "data/tilesets/johto_modern_collision.asm"


SECTION "Tileset Data 12", ROMX


TilesetJohto2Coll::
INCLUDE "data/tilesets/johto_2_collision.asm"





SECTION "Tileset Data 13", ROMX

TilesetJohto3GFX::
INCBIN "gfx/tilesets/johto_3.2bpp.lz"



TilesetJohto3Coll::
INCLUDE "data/tilesets/johto_3_collision.asm"


TilesetDarkCaveGFX::
INCBIN "gfx/tilesets/dark_cave.2bpp.lz"


SECTION "Tileset Data 14", ROMX



TilesetIcePathGFX::
INCBIN "gfx/tilesets/ice_path.2bpp.lz"

TilesetPlayersRoomGFX::
INCBIN "gfx/tilesets/players_room.2bpp.lz"


TilesetFacilityColl::
INCLUDE "data/tilesets/facility_collision.asm"

TilesetPortColl::
INCLUDE "data/tilesets/port_collision.asm"

TilesetTrainStationGFX::
INCBIN "gfx/tilesets/train_station.2bpp.lz"

TilesetTraditionalHouseColl::
INCLUDE "data/tilesets/traditional_house_collision.asm"


SECTION "Tileset Data 15", ROMX


TilesetKanto2GFX::
INCBIN "gfx/tilesets/kanto_2.2bpp.lz"



TilesetKanto2Coll::
INCLUDE "data/tilesets/kanto_2_collision.asm"

TilesetKanto3Coll::
INCLUDE "data/tilesets/kanto_3_collision.asm"


SECTION "Tileset Data 16", ROMX

TilesetKanto3GFX::
INCBIN "gfx/tilesets/kanto_3.2bpp.lz"



TilesetKanto4GFX::
INCBIN "gfx/tilesets/kanto_4.2bpp.lz"




SECTION "Tileset Data 17", ROMX



TilesetKanto4Coll::
INCLUDE "data/tilesets/kanto_4_collision.asm"


TilesetIndigoColl::
INCLUDE "data/tilesets/indigo_collision.asm"

TilesetIndigoGFX::
INCBIN "gfx/tilesets/indigo.2bpp.lz"



SECTION "Tileset Data 18", ROMX

TilesetForestGFX::
INCBIN "gfx/tilesets/forest.2bpp.lz"

TilesetTrainStationColl::
INCLUDE "data/tilesets/train_station_collision.asm"

Tileset0Coll::
TilesetJohtoColl::
INCLUDE "data/tilesets/johto_collision.asm"

TilesetLighthouseGFX::
INCBIN "gfx/tilesets/lighthouse.2bpp.lz"



TilesetDarkCaveColl::
INCLUDE "data/tilesets/dark_cave_collision.asm"


TilesetKanto5Coll::
INCLUDE "data/tilesets/kanto_5_collision.asm"


SECTION "Tileset Data 19", ROMX

TilesetKanto5GFX::
INCBIN "gfx/tilesets/kanto_5.2bpp.lz"



TilesetJohto4Coll::
INCLUDE "data/tilesets/johto_4_collision.asm"


TilesetJohto4GFX::
INCBIN "gfx/tilesets/johto_4.2bpp.lz"


SECTION "Tileset Data 20", ROMX

TilesetKanto6Coll::
INCLUDE "data/tilesets/kanto_6_collision.asm"


TilesetKanto6GFX::
INCBIN "gfx/tilesets/kanto_6.2bpp.lz"


TilesetBattleTowerOutsideColl::
INCLUDE "data/tilesets/battle_tower_outside_collision.asm"


TilesetJohto2GFX::
INCBIN "gfx/tilesets/johto_2.2bpp.lz"


SECTION "Tileset Data 21", ROMX

TilesetJohtoRuinsGFX::
INCBIN "gfx/tilesets/johto_ruins.2bpp.lz"


TilesetJohtoRuinsColl::
INCLUDE "data/tilesets/johto_ruins_collision.asm"



TilesetJohto5GFX::
INCBIN "gfx/tilesets/johto_5.2bpp.lz"

TilesetMuseumGFX::
INCBIN "gfx/tilesets/museum.2bpp.lz"


TilesetMuseumColl::
INCLUDE "data/tilesets/museum_collision.asm"


SECTION "Tileset Data 22", ROMX

TilesetKanto7GFX::
INCBIN "gfx/tilesets/kanto_7.2bpp.lz"


TilesetKanto7Coll::
INCLUDE "data/tilesets/kanto_7_collision.asm"


TilesetFacilityGFX::
INCBIN "gfx/tilesets/facility.2bpp.lz"

TilesetGameCornerColl::
INCLUDE "data/tilesets/game_corner_collision.asm"


SECTION "Tileset Data 23", ROMX

TilesetEFourChampionRoomGFX::
INCBIN "gfx/tilesets/e_four_champion_room.2bpp.lz"



TilesetTowerColl::
INCLUDE "data/tilesets/tower_collision.asm"

TilesetDecoStoreGFX::
INCBIN "gfx/tilesets/deco_store.2bpp.lz"



TilesetDecoStoreColl::
INCLUDE "data/tilesets/deco_store_collision.asm"

TilesetLighthouseColl::
INCLUDE "data/tilesets/lighthouse_collision.asm"

TilesetMartColl::
INCLUDE "data/tilesets/mart_collision.asm"



SECTION "Tileset Data 24", ROMX


TilesetFarawayGFX::
INCBIN "gfx/tilesets/faraway.2bpp.lz"



TilesetFarawayColl::
INCLUDE "data/tilesets/faraway_collision.asm"

TilesetGateGFX::
INCBIN "gfx/tilesets/gate.2bpp.lz"


TilesetGateColl::
INCLUDE "data/tilesets/gate_collision.asm"


SECTION "Tileset Data 25", ROMX



TilesetKanto8GFX::
INCBIN "gfx/tilesets/kanto_8.2bpp.lz"


TilesetKanto8Coll::
INCLUDE "data/tilesets/kanto_8_collision.asm"


TilesetJohtoPeakGFX::
INCBIN "gfx/tilesets/johto_peak.2bpp.lz"


TilesetJohtoPeakColl::
INCLUDE "data/tilesets/johto_peak_collision.asm"


TilesetParkColl::
INCLUDE "data/tilesets/park_collision.asm"

TilesetIcePathColl::
INCLUDE "data/tilesets/ice_path_collision.asm"


SECTION "Tileset Data 26", ROMX

TilesetGymJohtoGFX::
INCBIN "gfx/tilesets/gym_johto.2bpp.lz"


TilesetGymJohtoColl::
INCLUDE "data/tilesets/gym_johto_collision.asm"



SECTION "Tileset Data 27", ROMX


TilesetGymKantoGFX::
INCBIN "gfx/tilesets/gym_kanto.2bpp.lz"


TilesetGymKantoColl::
INCLUDE "data/tilesets/gym_kanto_collision.asm"




SECTION "Tileset Data 28", ROMX


TilesetJohto6GFX::
INCBIN "gfx/tilesets/johto_6.2bpp.lz"


TilesetJohto6Coll::
INCLUDE "data/tilesets/johto_6_collision.asm"


TilesetJohto7GFX::
INCBIN "gfx/tilesets/johto_7.2bpp.lz"


TilesetJohto7Coll::
INCLUDE "data/tilesets/johto_7_collision.asm"


TilesetSafariGFX::
INCBIN "gfx/tilesets/safari.2bpp.lz"


TilesetSafariColl::
INCLUDE "data/tilesets/safari_collision.asm"


SECTION "Tileset Tables 1", ROMX

TilesetKantoMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_metatiles.bin"
.end

TilesetPokecenterMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/pokecenter_metatiles.bin"
.end

TilesetKantoHouseMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_house_metatiles.bin"
.end

SECTION "Tileset Tables 2", ROMX

TilesetTowerMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/tower_metatiles.bin"
.end

TilesetLabMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/lab_metatiles.bin"
.end

TilesetMartMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/mart_metatiles.bin"
.end

TilesetEFourChampionRoomMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/e_four_champion_room_metatiles.bin"
.end

SECTION "Tileset Tables 3", ROMX

TilesetParkMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/park_metatiles.bin"
.end

TilesetRadioTowerMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/radio_tower_metatiles.bin"
.end

TilesetUndergroundMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/underground_metatiles.bin"
.end

TilesetBattleTowerInsideMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/battle_tower_inside_metatiles.bin"
.end

SECTION "Tileset Tables 4", ROMX

TilesetJohtoModernMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_modern_metatiles.bin"
.end

TilesetJohtoHouseMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_house_metatiles.bin"
.end

SECTION "Tileset Tables 5", ROMX

TilesetLighthouseMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/lighthouse_metatiles.bin"
.end

TilesetTrainStationMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/train_station_metatiles.bin"
.end

SECTION "Tileset Tables 6", ROMX

TilesetRuinsOfAlphMeta::
TilesetHoOhWordRoomMeta::
TilesetKabutoWordRoomMeta::
TilesetOmanyteWordRoomMeta::
TilesetAerodactylWordRoomMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/ruins_of_alph_metatiles.bin"
.end

TilesetFacilityMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/facility_metatiles.bin"
.end

TilesetMansionMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/mansion_metatiles.bin"
.end

SECTION "Tileset Tables 7", ROMX

TilesetCaveMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/cave_metatiles.bin"
.end

TilesetDarkCaveAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/dark_cave_attributes.bin"
.end

SECTION "Tileset Tables 8", ROMX

TilesetJohto5Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_5_metatiles.bin"
.end

TilesetJohto5Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_5_attributes.bin"
.end

SECTION "Tileset Tables 9", ROMX

Tileset0Attr::
TilesetJohtoAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_attributes.bin"
.end

TilesetJohtoModernAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_modern_attributes.bin"
.end

SECTION "Tileset Tables 10", ROMX

TilesetBattleTowerOutsideAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/battle_tower_outside_attributes.bin"
.end

TilesetJohtoHouseAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_house_attributes.bin"
.end

TilesetKantoHouseAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_house_attributes.bin"
.end

TilesetPokecenterAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/pokecenter_attributes.bin"
.end

SECTION "Tileset Tables 11", ROMX

TilesetFacilityAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/facility_attributes.bin"
.end

TilesetMartAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/mart_attributes.bin"
.end

TilesetMansionAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/mansion_attributes.bin"
.end

TilesetTraditionalHouseAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/traditional_house_attributes.bin"
.end

SECTION "Tileset Tables 12", ROMX

TilesetLighthouseAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/lighthouse_attributes.bin"
.end

TilesetPlayersRoomAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/players_room_attributes.bin"
.end

TilesetBattleTowerInsideAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/battle_tower_inside_attributes.bin"
.end

SECTION "Tileset Tables 13", ROMX

TilesetCaveAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/cave_attributes.bin"
.end

TilesetRuinsOfAlphAttr::
TilesetHoOhWordRoomAttr::
TilesetKabutoWordRoomAttr::
TilesetOmanyteWordRoomAttr::
TilesetAerodactylWordRoomAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/ruins_of_alph_attributes.bin"
.end

TilesetRadioTowerAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/radio_tower_attributes.bin"
.end

SECTION "Tileset Tables 14", ROMX

TilesetUndergroundAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/underground_attributes.bin"
.end

TilesetForestAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/forest_attributes.bin"
.end

TilesetJohto2Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_2_metatiles.bin"
.end

SECTION "Tileset Tables 15", ROMX

TilesetJohto2Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_2_attributes.bin"
.end

TilesetTraditionalHouseMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/traditional_house_metatiles.bin"
.end

TilesetGateAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/gate_attributes.bin"
.end

SECTION "Tileset Tables 16", ROMX

TilesetJohto3Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_3_attributes.bin"
.end

TilesetJohto3Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_3_metatiles.bin"
.end

SECTION "Tileset Tables 17", ROMX

TilesetIcePathAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/ice_path_attributes.bin"
.end

TilesetPortAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/port_attributes.bin"
.end

TilesetLabAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/lab_attributes.bin"
.end

SECTION "Tileset Tables 18", ROMX

TilesetKantoAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_attributes.bin"
.end

TilesetIndigoAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/indigo_attributes.bin"
.end

SECTION "Tileset Tables 19", ROMX

TilesetKanto2Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_2_attributes.bin"
.end

TilesetKanto2Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_2_metatiles.bin"
.end

SECTION "Tileset Tables 20", ROMX

TilesetKanto3Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_3_attributes.bin"
.end

TilesetKanto3Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_3_metatiles.bin"
.end

SECTION "Tileset Tables 21", ROMX

TilesetForestMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/forest_metatiles.bin"
.end

TilesetIcePathMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/ice_path_metatiles.bin"
.end

TilesetKanto4Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_4_attributes.bin"
.end

SECTION "Tileset Tables 22", ROMX

TilesetKanto4Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_4_metatiles.bin"
.end

TilesetParkAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/park_attributes.bin"
.end

SECTION "Tileset Tables 23", ROMX

TilesetIndigoMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/indigo_metatiles.bin"
.end

TilesetTowerAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/tower_attributes.bin"
.end

TilesetDarkCaveMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/dark_cave_metatiles.bin"
.end

SECTION "Tileset Tables 24", ROMX

TilesetKanto5Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_5_metatiles.bin"
.end

TilesetKanto5Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_5_attributes.bin"
.end

SECTION "Tileset Tables 25", ROMX

TilesetPlayersRoomMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/players_room_metatiles.bin"
.end

TilesetJohto4Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_4_metatiles.bin"
.end

TilesetKanto6Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_6_metatiles.bin"
.end

TilesetBattleTowerOutsideMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/battle_tower_outside_metatiles.bin"
.end

SECTION "Tileset Tables 26", ROMX

TilesetJohto4Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_4_attributes.bin"
.end

TilesetJohtoRuinsMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_ruins_metatiles.bin"
.end

TilesetJohtoRuinsAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_ruins_attributes.bin"
.end

SECTION "Tileset Tables 27", ROMX

TilesetTrainStationAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/train_station_attributes.bin"
.end

TilesetMuseumMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/museum_metatiles.bin"
.end

TilesetKanto7Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_7_metatiles.bin"
.end

SECTION "Tileset Tables 28", ROMX

TilesetKanto6Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_6_attributes.bin"
.end

TilesetEFourChampionRoomAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/e_four_champion_room_attributes.bin"
.end

TilesetGameCornerMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/game_corner_metatiles.bin"
.end

SECTION "Tileset Tables 29", ROMX

TilesetDecoStoreAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/deco_store_attributes.bin"
.end

TilesetDecoStoreMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/deco_store_metatiles.bin"
.end

TilesetGameCornerAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/game_corner_attributes.bin"
.end

TilesetKanto7Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_7_attributes.bin"
.end

SECTION "Tileset Tables 30", ROMX

TilesetFarawayAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/faraway_attributes.bin"
.end

TilesetFarawayMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/faraway_metatiles.bin"
.end

TilesetGateMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/gate_metatiles.bin"
.end

SECTION "Tileset Tables 31", ROMX

TilesetMuseumAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/museum_attributes.bin"
.end

TilesetPortMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/port_metatiles.bin"
.end

TilesetKanto8Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_8_metatiles.bin"
.end

SECTION "Tileset Tables 32", ROMX

TilesetKanto8Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/kanto_8_attributes.bin"
.end

TilesetJohtoPeakMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_peak_metatiles.bin"
.end

TilesetJohtoPeakAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_peak_attributes.bin"
.end

SECTION "Tileset Tables 33", ROMX

TilesetGymJohtoMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/gym_johto_metatiles.bin"
.end

TilesetGymJohtoAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/gym_johto_attributes.bin"
.end

SECTION "Tileset Tables 34", ROMX

TilesetGymKantoMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/gym_kanto_metatiles.bin"
.end

TilesetGymKantoAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/gym_kanto_attributes.bin"
.end

SECTION "Tileset Tables 35", ROMX

Tileset0Meta::
TilesetJohtoMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_metatiles.bin"
.end

TilesetJohto6Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_6_metatiles.bin"
.end

SECTION "Tileset Tables 36", ROMX

TilesetJohto6Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_6_attributes.bin"
.end

TilesetJohto7Meta::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_7_metatiles.bin"
.end

TilesetJohto7Attr::
    dw .end - .data
.data
INCBIN "data/tilesets/johto_7_attributes.bin"
.end

SECTION "Tileset Tables 37", ROMX

TilesetSafariMeta::
    dw .end - .data
.data
INCBIN "data/tilesets/safari_metatiles.bin"
.end

TilesetSafariAttr::
    dw .end - .data
.data
INCBIN "data/tilesets/safari_attributes.bin"
.end
