LoadSpecialMapPalette:
	call GetMapTimeOfDay
	bit IN_DARKNESS_F, a
	jr z, .not_dark
	ld a, [wStatusFlags]
	bit STATUSFLAGS_FLASH_F, a
	jp z, .darkness

.not_dark
	ld a, [wMapGroup]
    cp GROUP_OLIVINE_POKECENTER_1F
    jr nz, .continue1
    ld a, [wMapNumber]
    cp MAP_OLIVINE_GYM
    jp z, .olivine_violet_gym_palette

.continue1
    ld a, [wMapGroup]
    cp GROUP_MAHOGANY_RED_GYARADOS_SPEECH_HOUSE
    jr nz, .continue2
    ld a, [wMapNumber]
    cp MAP_MAHOGANY_GYM
    jp z, .mahogany_gym_palette

.continue2
    cp GROUP_SPROUT_TOWER_1F
    jr nz, .continue3
    ld a, [wMapNumber]
    cp MAP_ILEX_FOREST
    jp z, .forest_palette
    cp MAP_VIRIDIAN_FOREST
    jp z, .forest_palette
    cp MAP_CERULEAN_CAVE_1F
    jp z, .cavevolcano_palette
	cp MAP_CERULEAN_CAVE_2F
    jp z, .cavevolcano_palette
    cp MAP_CERULEAN_CAVE_B1F
    jp z, .cavevolcano_palette

.continue3
	cp GROUP_ROUTE_35
    jr nz, .continue4
    ld a, [wMapNumber]
    cp MAP_ECRUTEAK_GYM
    jp z, .ecruteak_gym_palette
	cp MAP_BELLCHIME_TRAIL
    jp z, .bellchime_palette

.continue4
	cp GROUP_BLACKTHORN_GYM_1F
    jr nz, .continue5
    ld a, [wMapNumber]
    cp MAP_BLACKTHORN_GYM_1F
    jp z, .blackthorn_gym_palette

.continue5
	cp GROUP_CINNABAR_POKECENTER_1F
    jr nz, .continue6
    ld a, [wMapNumber]
    cp MAP_CINNABAR_VOLCANO_1F
    jp z, .cavevolcano_palette
    cp MAP_CINNABAR_VOLCANO_2F
    jp z, .cavevolcano_palette

.continue6
	cp GROUP_AZALEA_POKECENTER_1F
    jr nz, .continue7
    ld a, [wMapNumber]
    cp MAP_CHARCOAL_KILN
    jp z, .charcoalkiln_palette

.continue7
	cp GROUP_ROUTE_34
    jr nz, .continue8
    ld a, [wMapNumber]
    cp MAP_GOLDENROD_GAME_CORNER
    jp z, .gym_palette

.continue8
	cp GROUP_ROUTE_6
    jr nz, .continue9
    ld a, [wMapNumber]
    cp MAP_VERMILION_GYM
    jp z, .gym_palette

.continue9
	cp GROUP_OLIVINE_PORT
    jr nz, .continue10
    ld a, [wMapNumber]
    cp MAP_FARAWAY_ISLAND_OUTSIDE
    jp z, .faraway_palette
	cp MAP_FARAWAY_ISLAND_INSIDE
    jp z, .faraway_palette

.continue10
    cp GROUP_ROUTE_23
    jr nz, .continue11
    ld a, [wMapNumber]
    cp MAP_WILLS_ROOM
    jp z, .elite_four_palette
    cp MAP_KARENS_ROOM
    jp z, .elite_four_palette

.continue11
    cp GROUP_CELADON_CITY
    jr nz, .continue12
    ld a, [wMapNumber]
    cp MAP_CELADON_GAME_CORNER
    jp z, .gym_palette
    cp MAP_CELADON_GAME_CORNER_PRIZE_ROOM
    jp z, .gym_palette
    cp MAP_CELADON_GYM
    jp z, .gym_palette
    cp MAP_CELADON_HOTEL_POOL
    jp z, .cerulean_gym_palette

.continue12
    cp GROUP_ROUTE_40
    jr nz, .continue13
    ld a, [wMapNumber]
    cp MAP_CIANWOOD_GYM
    jp z, .cianwood_gym_palette

.continue13
    cp GROUP_VIRIDIAN_CITY
    jr nz, .continue14
    ld a, [wMapNumber]
    cp MAP_VIRIDIAN_GYM
    jp z, .viridian_gym_palette

.continue14
    cp GROUP_SAFFRON_CITY
    jr nz, .continue15
    ld a, [wMapNumber]
    cp MAP_SAFFRON_GYM
    jp z, .saffron_gym_palette
	cp MAP_SILPH_CO_1F
    jp z, .silph_co_palette

.continue15
    cp GROUP_CERULEAN_GYM_BADGE_SPEECH_HOUSE
    jr nz, .continue16
    ld a, [wMapNumber]
    cp MAP_CERULEAN_GYM
    jp z, .cerulean_gym_palette

.continue16
    cp GROUP_ROUTE_32
    jr nz, .continue17
    ld a, [wMapNumber]
    cp MAP_VIOLET_GYM
    jp z, .olivine_violet_gym_palette

.continue17
	ld a, [wMapTileset]
	cp TILESET_BATTLE_TOWER_INSIDE
	jr z, .battle_tower_inside
	cp TILESET_ICE_PATH
	jr z, .ice_path
	cp TILESET_RADIO_TOWER
	jr z, .radio_tower
	cp TILESET_MANSION
	jr z, .mansion_mobile
	cp TILESET_POKECENTER
	jr z, .pokecenter
	cp TILESET_MART
	jr z, .mart
	cp TILESET_RUINS_OF_ALPH
	jr z, .ruins_of_alph
	cp TILESET_MUSEUM
	jr z, .museum
	cp TILESET_TOWER
	jr z, .tower
	cp TILESET_JOHTO_PEAK
	jmp z, .snow
	jp .do_nothing

.darkness
	call LoadDarknessPalette
	scf
	ret

.battle_tower_inside
	call LoadBattleTowerInsidePalette
	scf
	ret

.ice_path
	ld a, [wEnvironment]
	and $7
	cp INDOOR ; Hall of Fame
	jp z, .do_nothing
	call LoadIcePathPalette
	scf
	ret

.radio_tower
	call LoadRadioTowerPalette
	scf
	ret

.mansion_mobile
	call LoadMansionPalette
	scf
	ret
	
.pokecenter
	call LoadPokeCenterPalette
	scf
	ret

.mart
	call LoadMartPalette
	scf
	ret

.ruins_of_alph
	call LoadRuinsOfAlphPalette
	scf
	ret

.museum
	call LoadMuseumPalette
	scf
	ret	

.tower
	ld a, [wEnvironment]
	and $7
	cp ROUTE ; Tin Tower Roof
	jr z, .do_nothing
    ld a, [wMapNumber]
	cp MAP_BURNED_TOWER_1F
	jr z, .do_nothing
	call LoadTowerPalette
	scf
	ret

.gym_palette
	call LoadGymPalette
	scf
	ret

.viridian_gym_palette
	call LoadViridianGymPalette
	scf
	ret

.cianwood_gym_palette
	call LoadCianwoodGymPalette
	scf
	ret

.olivine_violet_gym_palette
	call LoadOlivineVioletGymPalette
	scf
	ret

.mahogany_gym_palette
	call LoadMahoganyGymPalette
	scf
	ret

.blackthorn_gym_palette
	call LoadBlackthornGymPalette
	scf
	ret

.ecruteak_gym_palette
	call LoadEcruteakGymPalette
	scf
	ret

.saffron_gym_palette
	call LoadSaffronGymPalette
	scf
	ret

.silph_co_palette
	call LoadSilphCoPalette
	scf
	ret

.cerulean_gym_palette
	call LoadCeruleanGymPalette
	scf
	ret

.bellchime_palette
	call LoadBellchimePalette
	scf
	ret

.faraway_palette
	call LoadFarawayPalette
	scf
	ret

.cavevolcano_palette
	call LoadCaveVolcanoPalette
	scf
	ret

.forest_palette
	call LoadForestPalette
	scf
	ret

.charcoalkiln_palette
	call LoadCharcoalKilnPalette
	scf
	ret

.elite_four_palette
	call LoadEliteFourPalette
	scf
	ret

.snow
	call LoadSnowPalette
	scf
	ret

.do_nothing
	and a
	ret

LoadDarknessPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, DarknessPalette
	ld bc, 8 palettes
	jp FarCopyWRAM

DarknessPalette:
INCLUDE "gfx/tilesets/darkness.pal"

LoadBattleTowerInsidePalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, BattleTowerInsidePalette
	ld bc, 8 palettes
	jmp FarCopyWRAM

BattleTowerInsidePalette:
INCLUDE "gfx/tilesets/battle_tower_inside.pal"

LoadIcePathPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, IcePathPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM

IcePathPalette:
INCLUDE "gfx/tilesets/ice_path.pal"

LoadRadioTowerPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, RadioTowerPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM

RadioTowerPalette:
INCLUDE "gfx/tilesets/radio_tower.pal"

LoadMansionPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, MansionPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM

MansionPalette:
INCLUDE "gfx/tilesets/mansion.pal"

LoadPokeCenterPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, PokeCenterPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
PokeCenterPalette:
INCLUDE "gfx/tilesets/pokecenter.pal"

LoadMartPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, MartPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
MartPalette:
INCLUDE "gfx/tilesets/mart.pal"

LoadRuinsOfAlphPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, RuinsOfAlphPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
RuinsOfAlphPalette:
INCLUDE "gfx/tilesets/ruins_of_alph.pal"

LoadMuseumPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, MuseumPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
MuseumPalette:
INCLUDE "gfx/tilesets/museum.pal"

LoadGymPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, GymPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM

GymPalette:
INCLUDE "gfx/tilesets/gym_palette.pal"	

LoadTowerPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, TowerPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM

TowerPalette:
INCLUDE "gfx/tilesets/tower_palette.pal"	

LoadFarawayPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, FarawayPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
FarawayPalette:
INCLUDE "gfx/tilesets/faraway_palette.pal"

LoadCaveVolcanoPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, CaveVolcanoPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
CaveVolcanoPalette:
INCLUDE "gfx/tilesets/cavevolcano_palette.pal"

LoadForestPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, ForestPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
ForestPalette:
INCLUDE "gfx/tilesets/forest_palette.pal"

LoadCharcoalKilnPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, CharcoalKilnPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
CharcoalKilnPalette:
INCLUDE "gfx/tilesets/charcoalkiln_palette.pal"

LoadViridianGymPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, ViridianGymPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
ViridianGymPalette:
INCLUDE "gfx/tilesets/viridian_gym_palette.pal"

LoadCianwoodGymPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, CianwoodGymPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
CianwoodGymPalette:
INCLUDE "gfx/tilesets/cianwood_gym_palette.pal"

LoadOlivineVioletGymPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, OlivineVioletGymPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
OlivineVioletGymPalette:
INCLUDE "gfx/tilesets/olivine_violet_gym_palette.pal"

LoadMahoganyGymPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, MahoganyGymPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
MahoganyGymPalette:
INCLUDE "gfx/tilesets/mahogany_gym_palette.pal"

LoadBlackthornGymPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, BlackthornGymPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
BlackthornGymPalette:
INCLUDE "gfx/tilesets/blackthorn_gym_palette.pal"

LoadEcruteakGymPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, EcruteakGymPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
EcruteakGymPalette:
INCLUDE "gfx/tilesets/ecruteak_gym_palette.pal"

LoadSaffronGymPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, SaffronGymPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
SaffronGymPalette:
INCLUDE "gfx/tilesets/saffron_gym_palette.pal"

LoadSilphCoPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, SilphCoPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
SilphCoPalette:
INCLUDE "gfx/tilesets/silph_co_palette.pal"

LoadCeruleanGymPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, CeruleanGymPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
CeruleanGymPalette:
INCLUDE "gfx/tilesets/cerulean_gym_palette.pal"

LoadEliteFourPalette:
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld hl, EliteFourPalette
	ld bc, 8 palettes
	jmp FarCopyWRAM
	
EliteFourPalette:
INCLUDE "gfx/tilesets/elite_four_palette.pal"

LoadBellchimePalette:
	ld a, [wTimeOfDay]
	maskbits NUM_DAYTIMES
	; Each time group contains 8 palettes (8 * 8 bytes = 64 bytes)
	ld bc, 8 palettes
	ld hl, BellchimePalette
	call AddNTimes ; hl = BellchimePalette + (wTimeOfDay * 64)

	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld bc, 8 palettes
	call FarCopyWRAM
	scf ; Set carry flag to signal a special palette was loaded
	ret

BellchimePalette:
; Morn (8 palettes)
INCLUDE "gfx/tilesets/bellchime_morn.pal"
; Day (8 palettes)
INCLUDE "gfx/tilesets/bellchime_day.pal"
; Nite (8 palettes)
INCLUDE "gfx/tilesets/bellchime_nite.pal"
; Eve (8 palettes)
INCLUDE "gfx/tilesets/bellchime_eve.pal"

LoadSnowPalette:
	ld a, [wTimeOfDayPal]
	maskbits NUM_DAYTIMES
	ld bc, 8 palettes
	ld hl, SnowPalette
	call AddNTimes
	ld a, BANK(wBGPals1)
	ld de, wBGPals1
	ld bc, 8 palettes
	jmp FarCopyWRAM

SnowPalette:
	table_width 8 palettes
INCLUDE "gfx/tilesets/snow.pal"
	assert_table_length NUM_DAYTIMES

LoadSpecialNPCPalette:
	call GetMapTimeOfDay
	bit IN_DARKNESS_F, a
	jr z, .do_nothing
	ld a, [wStatusFlags]
	bit STATUSFLAGS_FLASH_F, a
	jr nz, .do_nothing

;darkness
	call LoadNPCDarknessPalette
	scf
	ret

.do_nothing
	and a
	ret

LoadNPCDarknessPalette:
	ld a, BANK(wOBPals1)
	ld de, wOBPals1
	ld hl, NPCDarknessPalette
	ld bc, 8 palettes
	jp FarCopyWRAM

NPCDarknessPalette:
INCLUDE "gfx/overworld/npc_sprites_darkness.pal"
