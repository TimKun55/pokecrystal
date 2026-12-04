RunMapSetupScript::
	ldh a, [hMapEntryMethod]
	and $f
	dec a
	ld c, a
	ld b, 0
	ld hl, MapSetupScripts
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld h, [hl]
	ld l, a
	call ReadMapSetupScript
	ret

INCLUDE "data/maps/setup_scripts.asm"

ReadMapSetupScript:
.loop
	ld a, [hli]
	cp -1 ; end?
	ret z

	push hl

	ld c, a
	ld b, 0
	ld hl, MapSetupCommands
	add hl, bc
	add hl, bc
	add hl, bc

	; bank
	ld b, [hl]
	inc hl

	; address
	ld a, [hli]
	ld h, [hl]
	ld l, a

	; Bit 7 of the bank indicates a parameter.
	; This is left unused.
	bit 7, b
	jr z, .go

	pop de
	ld a, [de]
	ld c, a
	inc de
	push de

.go
	ld a, b
	and $7f
	rst FarCall

	pop hl
	jr .loop

INCLUDE "data/maps/setup_script_pointers.asm"

EnableTextAcceleration:
	xor a
	ld [wDisableTextAcceleration], a
	ret

ActivateMapAnims:
	ld a, TRUE
	ldh [hMapAnims], a
	ret

SuspendMapAnims:
	xor a ; FALSE
	ldh [hMapAnims], a
	ret

LoadMapObjects:
	ld a, MAPCALLBACK_OBJECTS
	call RunMapCallback
	; Object callbacks can reveal or hide legendaries, so re-check the
	; map weather now that their event flags reflect the current state.
	call HandleMapDefaultWeather
	farcall LoadObjectMasks
	farcall InitializeVisibleSprites
	; Map callbacks can override the default weather.
	newfarcall SetCurrentWeather
	newfarcall SelectWeatherObjPalette
	farjp LoadWeatherGraphics

; Conditional weighted pools live in the weather bank.

; Re-roll on a new outdoor map and every WEATHER_REROLL_SECONDS of in-game
; time spent in the same area. Building visits retain the outdoor roll.
HandleMapDefaultWeather:
	ld a, [wMapGroup]
	ld b, a
	ld a, [wMapNumber]
	ld c, a
	call GetMapEnvironment
	cp ROUTE
	jr z, .outdoor
	cp TOWN
	jr z, .outdoor
	; Legendary chambers that keep overworld weather
	ld a, [wMapGroup]
	cp GROUP_CINNABAR_MOLTRES_NEST
	jr nz, .check_dungeons
	ld a, [wMapNumber]
	cp MAP_CINNABAR_MOLTRES_NEST
	jr z, .outdoor
	cp MAP_SEAFOAM_ISLANDS_B4F
	jr z, .outdoor
.check_dungeons
	ld a, [wMapGroup]
	cp GROUP_WHIRL_ISLAND_LUGIA_CHAMBER
	jr nz, .not_weather_map
	ld a, [wMapNumber]
	cp MAP_WHIRL_ISLAND_LUGIA_CHAMBER
	jr z, .outdoor
.not_weather_map
	ld a, WEATHER_NONE
	jp .done

.outdoor
	ld a, [wMapGroup]
	ld hl, wLastWeatherMapGroup
	cp [hl]
	jr nz, .roll
	ld a, [wMapNumber]
	ld hl, wLastWeatherMapNumber
	cp [hl]
	jr z, .same_map

.roll
	ld a, [wMapGroup]
	ld [wLastWeatherMapGroup], a
	ld a, [wMapNumber]
	ld [wLastWeatherMapNumber], a
	call .RollMapWeather
	ld a, WEATHER_REROLL_SECONDS & $ff
	ld [wWeatherRerollSeconds], a
	ld a, WEATHER_REROLL_SECONDS >> 8
	ld [wWeatherRerollSeconds + 1], a
	jr .same_map

.RollMapWeather:
; Weighted/conditional map pools live in the weather bank.
	ld hl, wWeatherFlags
	res WEATHER_PERMANENT_SUN_F, [hl]
	newfarcall GetTableMapWeather
	jr c, .save_group
	; Non-outdoor weather maps fall back to no weather, not the outdoor pool.
	call GetMapEnvironment
	cp ROUTE
	jr z, .outdoor_default
	cp TOWN
	jr z, .outdoor_default
	ld a, WEATHER_NONE
	jr .save_group
.outdoor_default
; Cherrygrove City: 35% rain, 65% cherry blossoms.
; Bellchime Trail: always cherry blossoms.
	ld a, [wMapGroup]
	cp MAPGROUP_CHERRYGROVE
	jr nz, .not_cherry_map
	ld a, [wMapNumber]
	cp MAP_CHERRYGROVE_CITY
	jr nz, .normal_roll
	call Random
	cp 35 percent
	jr c, .rain
	jr .blossoms
.not_cherry_map
	cp MAPGROUP_ECRUTEAK
	jr nz, .normal_roll
	ld a, [wMapNumber]
	cp MAP_BELLCHIME_TRAIL
	jr nz, .normal_roll
.blossoms
	ld a, WEATHER_CHERRY_BLOSSOMS
	jr .save_group
; Other outdoor maps: 35% rain, 35% sun, 30% clear.
.normal_roll
	call Random
	cp 35 percent
	jr c, .rain
	cp 70 percent
	jr c, .sun
	ld a, WEATHER_NONE
	jr .save_group

.rain
	ld a, WEATHER_RAIN
	jr .save_group

.sun
	ld a, WEATHER_SUN
.save_group
	ld [wGroupWeather], a
	ret

.same_map
; A legendary appearing or disappearing on this same map must replace the
; stored roll immediately. Check only the condition first so an unchanged
; map does not consume RNG.
	ld a, [wWeatherCondition]
	push af
	newfarcall CheckMapWeatherConditionSignature
	ld c, a ; current condition id
	pop af ; previous condition id
	ld b, a
	ld a, c
	cp b
	jr z, .same_condition
	call .RollMapWeather
	jr .condition_updated

.same_condition
	call .GetGroupWeather
	jr .done

.condition_updated
	call .GetGroupWeather
	jr .done

.GetGroupWeather:
	ld hl, wWeatherFlags
	bit WEATHER_PERMANENT_SUN_F, [hl]
	jr nz, .permanent
	ld a, [wGroupWeather]
	cp WEATHER_SUN
	ret nz
; Sun becomes clear weather at night and in the evening. NITE_F is
; ordered before EVE_F, so compare against NITE_F to catch both.
	ld a, [wTimeOfDay]
	cp NITE_F
	jr nc, .clear
	ld a, WEATHER_SUN
	ret

.clear
	ld a, WEATHER_NONE
	ret

.permanent
	ld a, [wGroupWeather]
	ret

.done
	ld [wFieldWeather], a
	ret

RerollMapWeather::
	call HandleMapDefaultWeather.RollMapWeather
	call HandleMapDefaultWeather.GetGroupWeather
	ld b, a
	ld a, [wFieldWeather]
	cp b
	jr z, .restart
	ld a, b
	push af
	newfarcall SaveWeatherFadeSource
	pop af
	ld [wFieldWeather], a
	newfarcall SetCurrentWeather
	newfarcall SelectWeatherObjPalette
	newfarcall LoadMapPals
	; Reload dynamic object palettes after the new map tint.
	; This also reserves the weather particle slot.
	newfarcall CheckForUsedObjPals
	newfarcall ApplyOBPals
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	newfarcall MapConnWeatherFade
.restart
	ld a, WEATHER_REROLL_SECONDS & $ff
	ld [wWeatherRerollSeconds], a
	ld a, WEATHER_REROLL_SECONDS >> 8
	ld [wWeatherRerollSeconds + 1], a
	ret

MapSetup_DummyFunction: ; reserved map setup slot
	ret

ResetPlayerObjectAction:
	ld hl, wPlayerSpriteSetupFlags
	set PLAYERSPRITESETUP_RESET_ACTION_F, [hl]
	ret

SkipUpdateMapSprites:
	ld hl, wPlayerSpriteSetupFlags
	set PLAYERSPRITESETUP_SKIP_RELOAD_GFX_F, [hl]
	ret

CheckUpdatePlayerSprite:
	nop
	call .CheckForcedBiking
	jr c, .ok
	call .CheckSurfing
	jr c, .ok
	call .ResetSurfingOrBikingState
	jr c, .ok
	ret

.ok
	call UpdatePlayerSprite
	ret

.CheckForcedBiking:
	and a
	ld hl, wBikeFlags
	bit BIKEFLAGS_ALWAYS_ON_BIKE_F, [hl]
	ret z
	ld a, PLAYER_BIKE
	ld [wPlayerState], a
	scf
	ret

.ResetSurfingOrBikingState:
	ld a, [wPlayerState]
	cp PLAYER_NORMAL
	jr z, .nope
	cp PLAYER_SKATE
	jr z, .nope
	cp PLAYER_SURF
	jr z, .surfing
	cp PLAYER_SURF_PIKA
	jr z, .surfing
	call GetMapEnvironment
	cp INDOOR
	jr z, .no_biking
	cp DUNGEON
	jr z, .no_biking
	jr .nope
.no_biking
	ld a, [wPlayerState]
	cp PLAYER_BIKE
	jr nz, .nope
.surfing
	ld a, PLAYER_NORMAL
	ld [wPlayerState], a
	scf
	ret

.nope
	and a
	ret

.CheckSurfing:
	call CheckOnWater
	jr nz, .nope2
	ld a, [wPlayerState]
	cp PLAYER_SURF
	jr z, .is_surfing
	cp PLAYER_SURF_PIKA
	jr z, .is_surfing
	ld a, PLAYER_SURF
	ld [wPlayerState], a
.is_surfing
	scf
	ret

.nope2
	and a
	ret

FadeOutMapMusic:
	ld a, 6
	call SkipMusic
	ret

ApplyMapPalettes:
	farjp _UpdateTimePals

FadeMapMusicAndPalettes:
	ld e, LOW(MUSIC_NONE)
	ld a, [wMusicFadeID]
	ld d, HIGH(MUSIC_NONE)
	ld a, [wMusicFadeID + 1]
	ld a, $4
	ld [wMusicFade], a
	farjp FadeOutPalettes

ForceMapMusic:
	ld a, [wPlayerState]
	cp PLAYER_BIKE
	jr nz, .notbiking
	call MinVolume
	ld a, $88
	ld [wMusicFade], a
.notbiking
	call TryRestartMapMusic
	ret

BeginConnectionScroll:
; The connection strip is ready. Keep scrolling while the rest of map setup
; runs, but only when the destination uses the already loaded tileset.
	ldh a, [hDecompressedTileset]
	ld hl, wMapTileset
	cp [hl]
	ret nz
	ld a, $80
	ldh [hDelayFrameLY], a
	ret

DecompressMetatiles:
; Copy this tileset's tables into WRAM once, so the screen can be drawn from them.
	ldh a, [hDecompressedTileset]
	ld hl, wMapTileset
	cp [hl]
	ret z
	ld a, [hl]
	ldh [hDecompressedTileset], a

	ld hl, wTilesetBlocksBank
	ld c, BANK(wDecompressedMetatiles)
	ld de, wDecompressedMetatiles
	call .Load

	ld hl, wTilesetAttributesBank
	ld c, BANK(wDecompressedAttributes)
	ld de, wDecompressedAttributes

.Load:
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ldh a, [rSVBK]
	push af
	ld a, c
	ldh [rSVBK], a
	ld a, b
	call FarCopyTable
	pop af
	ldh [rSVBK], a
	ret
