RunMapSetupScript::
	newfarcall InitPartyFollower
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
	jmp ReadMapSetupScript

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
	; Buildings and gates keep the chain to the last outdoor map's weather;
	; caves, forests and dungeons break it.
	call GetMapEnvironment
	cp INDOOR
	jr z, .keep_chain
	cp GATE
	jr z, .keep_chain
	xor a ; WEATHER_NONE
	ld [wWeatherChain], a
.keep_chain
	ld a, WEATHER_NONE
	jr .done

.outdoor
	; Only walking in (doors, holes, connections) carries the last outdoor
	; map's weather over. Fly, Teleport, whiteout and scripted warps break it.
	ldh a, [hMapEntryMethod]
	cp MAPSETUP_DOOR
	jr z, .walked_in
	cp MAPSETUP_FALL
	jr z, .walked_in
	cp MAPSETUP_CONNECTION
	jr z, .walked_in
	xor a ; WEATHER_NONE
	ld [wWeatherChain], a
.walked_in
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
	; Back on this map (e.g. out of a building or cave): carry its weather on.
	ld a, [wGroupWeather]
	ld [wWeatherChain], a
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

.RollMapWeather:
; Weighted/conditional map pools live in the weather bank.
	ld hl, wWeatherFlags
	res WEATHER_PERMANENT_SUN_F, [hl]
	; Weather sanity: coming from weather W, a map that can roll both W and
	; clear has 50% W / 50% clear. A map that can be clear but not W is clear.
	; Clear (or a broken chain) rolls the map's normal pool.
	call .GetCarriedWeather
	ld [wWeatherChain], a
	; Clear skies until Lyra's catching tutorial on Route 29 is over (either
	; answer sets the flag); only Cherrygrove keeps its petals.
	ld b, CHECK_FLAG
	ld de, EVENT_LEARNED_TO_CATCH_POKEMON
	call EventFlagAction
	jr nz, .weather_unlocked
	ld a, [wMapGroup]
	cp MAPGROUP_CHERRYGROVE
	jr nz, .roll_clear
	ld a, [wMapNumber]
	cp MAP_CHERRYGROVE_CITY
	jr z, .blossoms
	jr .roll_clear
.weather_unlocked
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
	; Blossoms stand in for clear weather here.
	ld a, [wWeatherChain]
	cp WEATHER_RAIN
	jr z, .carry_rain
	and a
	jr nz, .blossoms
	call Random
	cp 35 percent
	jr c, .rain
	jr .blossoms
.carry_rain
	call Random
	add a ; carry 50%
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
	ld a, [wWeatherChain]
	cp WEATHER_RAIN
	jr z, .carry
	cp WEATHER_SUN
	jr z, .carry
	and a
	jr nz, .roll_clear ; sandstorm or hail can't happen here
	call Random
	cp 35 percent
	jr c, .rain
	cp 70 percent
	jr c, .sun
.roll_clear
	xor a ; WEATHER_NONE
	jr .save_group

.carry
	ld b, a
	call Random ; preserves bc
	add a ; carry 50%
	ld a, b
	jr nc, .roll_clear
	jr .save_group

.rain
	ld a, WEATHER_RAIN
	jr .save_group

.sun
	ld a, WEATHER_SUN
.save_group
	ld [wGroupWeather], a
	ld [wWeatherChain], a
	ret

.GetCarriedWeather:
; wWeatherChain as the player saw it: sun shows as clear in the evening
; and at night, and cherry blossoms are scenery, not weather.
	ld a, [wWeatherChain]
	cp WEATHER_CHERRY_BLOSSOMS
	jr z, .no_carry
	cp WEATHER_SUN
	ret nz
	ld a, [wTimeOfDay]
	cp NITE_F
	ld a, WEATHER_SUN
	ret c
.no_carry
	xor a ; WEATHER_NONE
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
	jmp UpdatePlayerSprite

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
	jmp SkipMusic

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
	jmp TryRestartMapMusic

DecompressMetatiles:
	call .Decompress
	jr UpdateBridges

.Decompress:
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
