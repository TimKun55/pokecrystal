; Overworld rain, snow/hail, sandstorm, and sunny shimmer effects
; Weather uses free OAM entries from the end so map objects keep priority.

UpdateOverworldWeatherFrame::
	call CheckWeatherReroll
	call DoOverworldWeather
	call SunShimmerFrame
	call RainLightningStep
	jp WeatherFadeStep

CheckWeatherReroll:
; The timer is decremented once per in-game second in GameTimer.
	ld a, [wWeatherRerollSeconds + 1]
	and a
	ret nz
	ld a, [wWeatherRerollSeconds]
	and a
	ret nz
	ld a, [wScriptRunning]
	and a
	ret nz
	ld a, [wWeatherFlags]
	and (1 << WEATHER_PAUSED_F) | (1 << WEATHER_FADE_ACTIVE_F)
	ret nz
	ld a, [wEnvironment]
	cp ROUTE
	jr z, .outdoor
	cp TOWN
	ret nz
.outdoor
	farjp RerollMapWeather

GetTableMapWeather:
; Pick a weather from the current map's weighted pool. Repeated entries set
; weights. Returns it in a with carry set, or nc if no entry matches.
; The same pool is used at all times; sun is cleared at evening/night by
; GetGroupWeather unless the Ho-Oh condition set the permanent-sun flag.
	ld hl, MapWeatherTable
.find_map
	ld a, [hli]
	cp -1
	jr z, .not_listed
	ld b, a
	ld a, [hli]
	ld c, a
	ld a, [wMapGroup]
	cp b
	jr nz, .next_map
	ld a, [wMapNumber]
	cp c
	jr z, .found
.next_map
	call .SkipList
	jr .find_map

.not_listed
	xor a
	ld [wWeatherCondition], a
	and a
	ret

.found
	ld a, [hli] ; condition byte
	ld c, a ; remember it for the condition signature
	ld b, a
	push hl
	call CheckMapWeatherCondition
	pop hl
	jr c, .condition_met
	call .SkipList
	jr .find_map

.condition_met
	ld a, c
	ld [wWeatherCondition], a
	; Legendary pools always roll as listed. Ordinary pools follow the
	; weather sanity rule (see HandleMapDefaultWeather.RollMapWeather).
	and a ; MAPWEATHER_COND_NONE?
	jr nz, .roll_pool
	ld a, [wWeatherChain]
	and a
	call nz, .CarryWeather
	ret c
.roll_pool
	push hl
	ld c, 0
.count
	ld a, [hli]
	cp -1
	jr z, .counted
	inc c
	jr .count
.counted
	pop hl
	push hl
	; Random lives in ROM0, so call it directly. farcall restores the return
	; value in a with c, which would always select the first pool entry.
	call Random
	pop hl
.modulo
	sub c
	jr nc, .modulo
	add c
	ld e, a
	ld d, 0
	add hl, de
	ld a, [hl]
	scf
	ret

.SkipList:
	ld a, [hli]
	cp -1
	jr nz, .SkipList
	ret

.CarryWeather:
; a = carried weather (not WEATHER_NONE), hl = pool. If the pool can be
; clear, return carry with 50% a / 50% clear, or clear if it can't roll a.
; Otherwise return nc with hl unchanged.
	ld b, a
	ld d, 0 ; bit 0: pool has a, bit 1: pool has clear
	push hl
.scan
	ld a, [hli]
	cp -1
	jr z, .scanned
	and a ; WEATHER_NONE
	jr nz, .not_clear
	set 1, d
	jr .scan
.not_clear
	cp b
	jr nz, .scan
	set 0, d
	jr .scan
.scanned
	pop hl
	bit 1, d
	jr z, .no_carry
	bit 0, d
	jr z, .carry_clear
	call Random ; preserves bc, de and hl
	add a ; carry 50%
	ld a, b
	ret c
.carry_clear
	xor a ; WEATHER_NONE
	scf
	ret
.no_carry
	and a
	ret

CheckMapWeatherConditionSignature:
; Return this map's active condition id in a (carry set if listed) without
; rolling any weather. Also sets the permanent-sun flag for Ho-Oh.
	ld hl, MapWeatherTable
.find_map
	ld a, [hli]
	cp -1
	jr z, .not_listed
	ld b, a
	ld a, [hli]
	ld c, a
	ld a, [wMapGroup]
	cp b
	jr nz, .next_map
	ld a, [wMapNumber]
	cp c
	jr z, .found
.next_map
	call GetTableMapWeather.SkipList
	jr .find_map

.not_listed
	xor a
	and a
	ret

.found
	ld a, [hli] ; condition id
	ld c, a
	ld b, a
	push hl
	call CheckMapWeatherCondition
	pop hl
	jr c, .condition_met
	call GetTableMapWeather.SkipList
	jr .find_map

.condition_met
	ld a, c
	scf
	ret

CheckMapWeatherCondition:
; b: condition id. Carry set if the condition is met.
	ld a, b
	and a
	jr z, .always
	cp MAPWEATHER_COND_HO_OH
	jr z, .ho_oh
	cp MAPWEATHER_COND_LAKE_MON
	jr z, .lake_mon
	cp MAPWEATHER_COND_ARTICUNO
	jr z, .articuno
	cp MAPWEATHER_COND_ZAPDOS
	jr z, .zapdos
	cp MAPWEATHER_COND_MOLTRES
	jr z, .moltres
	cp MAPWEATHER_COND_LUGIA
	jr z, .lugia
	cp MAPWEATHER_COND_EXACT
	jr z, .always
	and a
	ret

.always
	scf
	ret

.ho_oh
; EVENT_TIN_TOWER_ROOF_HO_OH is clear while the callback has made Ho-Oh
; visible, which also requires the Rainbow Wing and an unfought Ho-Oh.
	ld b, CHECK_FLAG
	ld de, EVENT_TIN_TOWER_ROOF_HO_OH
	farcall EventFlagAction
	jr nz, .not_met
	ld hl, wWeatherFlags
	set WEATHER_PERMANENT_SUN_F, [hl]
	jr .met

.lake_mon
	ld b, CHECK_FLAG
	ld de, EVENT_LAKE_OF_RAGE_RED_GYARADOS
	farcall EventFlagAction
	jr z, .met
	ld de, EVENT_LAKE_OF_RAGE_RAIKOU
	farcall EventFlagAction
	jr z, .met
	jr .not_met

.articuno
	ld b, CHECK_FLAG
	ld de, EVENT_ARTICUNO_NEST_ARTICUNO
	farcall EventFlagAction
	jr z, .met
	jr .not_met

.zapdos
	ld b, CHECK_FLAG
	ld de, EVENT_ZAPDOS_NEST_ZAPDOS
	farcall EventFlagAction
	jr z, .met
	jr .not_met

.moltres
	ld b, CHECK_FLAG
	ld de, EVENT_MOLTRES_NEST_MOLTRES
	farcall EventFlagAction
	jr nz, .not_met
	; permanent sun only on the nest map
	ld a, [wMapGroup]
	cp GROUP_CINNABAR_MOLTRES_NEST
	jr nz, .met
	ld a, [wMapNumber]
	cp MAP_CINNABAR_MOLTRES_NEST
	jr nz, .met
	ld hl, wWeatherFlags
	set WEATHER_PERMANENT_SUN_F, [hl]
	jr .met

.lugia
	ld b, CHECK_FLAG
	ld de, EVENT_WHIRL_ISLAND_LUGIA_CHAMBER_LUGIA
	farcall EventFlagAction
	jr z, .met
	jr .not_met

.met
	scf
	ret

.not_met
	and a
	ret

; Entry: group, map, condition, then one weather list ended by -1.
MapWeatherTable:
; Route 33 / Azalea Town / Route 34: 50% rain, 50% clear.
	db GROUP_ROUTE_33, MAP_ROUTE_33
	db MAPWEATHER_COND_NONE
	db WEATHER_RAIN, WEATHER_NONE, -1

	db GROUP_AZALEA_TOWN, MAP_AZALEA_TOWN
	db MAPWEATHER_COND_NONE
	db WEATHER_RAIN, WEATHER_NONE, -1

	db GROUP_ROUTE_34, MAP_ROUTE_34
	db MAPWEATHER_COND_NONE
	db WEATHER_RAIN, WEATHER_NONE, -1

; Tin Tower Roof: permanent sun while Ho-Oh is present.
	db GROUP_TIN_TOWER_ROOF, MAP_TIN_TOWER_ROOF
	db MAPWEATHER_COND_HO_OH
	db WEATHER_SUN, -1

; Route 43 / Lake of Rage: rain while either Lake monster is present,
; otherwise 60% rain / 40% clear.
	db GROUP_ROUTE_43, MAP_ROUTE_43
	db MAPWEATHER_COND_LAKE_MON
	db WEATHER_RAIN, -1

	db GROUP_ROUTE_43, MAP_ROUTE_43
	db MAPWEATHER_COND_NONE
	db WEATHER_RAIN, WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_NONE, WEATHER_NONE
	db -1

	db GROUP_LAKE_OF_RAGE, MAP_LAKE_OF_RAGE
	db MAPWEATHER_COND_LAKE_MON
	db WEATHER_RAIN, -1

	db GROUP_LAKE_OF_RAGE, MAP_LAKE_OF_RAGE
	db MAPWEATHER_COND_NONE
	db WEATHER_RAIN, WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_NONE, WEATHER_NONE
	db -1

; Route 44: 30% rain / 30% sun / 30% clear / 10% hail.
	db GROUP_ROUTE_44, MAP_ROUTE_44
	db MAPWEATHER_COND_NONE
	db WEATHER_RAIN, WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_SUN, WEATHER_SUN, WEATHER_SUN
	db WEATHER_NONE, WEATHER_NONE, WEATHER_NONE
	db WEATHER_HAIL
	db -1

; Blackthorn City: 30% rain / 25% sun / 30% clear / 5% hail / 10% sandstorm.
	db GROUP_BLACKTHORN_CITY, MAP_BLACKTHORN_CITY
	db MAPWEATHER_COND_NONE
	db WEATHER_RAIN, WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_RAIN, WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_SUN, WEATHER_SUN, WEATHER_SUN
	db WEATHER_SUN, WEATHER_SUN
	db WEATHER_NONE, WEATHER_NONE, WEATHER_NONE
	db WEATHER_NONE, WEATHER_NONE, WEATHER_NONE
	db WEATHER_HAIL
	db WEATHER_SANDSTORM, WEATHER_SANDSTORM
	db -1

; Route 45: permanent sandstorm.
	db GROUP_ROUTE_45, MAP_ROUTE_45
	db MAPWEATHER_COND_NONE
	db WEATHER_SANDSTORM, -1

; Route 46: 20% rain / 20% sun / 20% clear / 40% sandstorm.
	db GROUP_ROUTE_46, MAP_ROUTE_46
	db MAPWEATHER_COND_NONE
	db WEATHER_RAIN
	db WEATHER_SUN
	db WEATHER_NONE
	db WEATHER_SANDSTORM, WEATHER_SANDSTORM
	db -1

; Mt Silver Peak: 10% rain / 10% sun / 20% clear / 60% hail.
	db GROUP_MT_SILVER_PEAK, MAP_MT_SILVER_PEAK
	db MAPWEATHER_COND_NONE
	db WEATHER_RAIN
	db WEATHER_SUN
	db WEATHER_NONE, WEATHER_NONE
	db WEATHER_HAIL, WEATHER_HAIL, WEATHER_HAIL
	db WEATHER_HAIL, WEATHER_HAIL, WEATHER_HAIL
	db -1

; Route 20: custom hail pool while Articuno is present, otherwise default.
	db GROUP_ROUTE_20, MAP_ROUTE_20
	db MAPWEATHER_COND_ARTICUNO
	db WEATHER_RAIN, WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_SUN, WEATHER_SUN, WEATHER_SUN
	db WEATHER_NONE, WEATHER_NONE, WEATHER_NONE
	db WEATHER_HAIL, WEATHER_HAIL, WEATHER_HAIL
	db WEATHER_HAIL, WEATHER_HAIL, WEATHER_HAIL
	db WEATHER_HAIL, WEATHER_HAIL, WEATHER_HAIL
	db WEATHER_HAIL, WEATHER_HAIL
	db -1

; Cinnabar Island: custom sun pool while Moltres is present, else default.
	db GROUP_CINNABAR_ISLAND, MAP_CINNABAR_ISLAND
	db MAPWEATHER_COND_MOLTRES
	db WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_SUN, WEATHER_SUN, WEATHER_SUN
	db WEATHER_SUN, WEATHER_SUN, WEATHER_SUN
	db WEATHER_SUN, WEATHER_SUN, WEATHER_SUN
	db WEATHER_SUN, WEATHER_SUN
	db WEATHER_NONE, WEATHER_NONE, WEATHER_NONE
	db WEATHER_NONE, WEATHER_NONE, WEATHER_NONE
	db WEATHER_NONE
	db -1

; Route 4: custom rain pool while Zapdos is present, otherwise default.
	db GROUP_ROUTE_4, MAP_ROUTE_4
	db MAPWEATHER_COND_ZAPDOS
	db WEATHER_RAIN, WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_RAIN, WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_RAIN, WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_SUN, WEATHER_SUN
	db WEATHER_NONE, WEATHER_NONE, WEATHER_NONE
	db WEATHER_NONE, WEATHER_NONE, WEATHER_NONE
	db WEATHER_NONE
	db -1

; Zapdos' Nest: permanent rain while Zapdos is present.
	db GROUP_ROUTE_4_ZAPDOS_NEST, MAP_ROUTE_4_ZAPDOS_NEST
	db MAPWEATHER_COND_ZAPDOS
	db WEATHER_RAIN, -1

; Cinnabar Moltres Nest: permanent sun while Moltres is present.
	db GROUP_CINNABAR_MOLTRES_NEST, MAP_CINNABAR_MOLTRES_NEST
	db MAPWEATHER_COND_MOLTRES
	db WEATHER_SUN, -1

; Seafoam Islands B4F: permanent hail while Articuno is present.
	db GROUP_SEAFOAM_ISLANDS_B4F, MAP_SEAFOAM_ISLANDS_B4F
	db MAPWEATHER_COND_ARTICUNO
	db WEATHER_HAIL, -1

; Whirl Island Lugia Chamber: permanent rain while Lugia is present.
	db GROUP_WHIRL_ISLAND_LUGIA_CHAMBER, MAP_WHIRL_ISLAND_LUGIA_CHAMBER
	db MAPWEATHER_COND_LUGIA
	db WEATHER_RAIN, -1

; Johto Safari Zone: 80% sandstorm / rain / hail and 20% clear in the Desert /
; Marshland / Peaks, 20% sun and 80% clear in the Plains.
	db GROUP_JOHTO_SAFARI_ZONE_DESERT, MAP_JOHTO_SAFARI_ZONE_DESERT
	db MAPWEATHER_COND_EXACT
	db WEATHER_SANDSTORM, WEATHER_SANDSTORM, WEATHER_SANDSTORM, WEATHER_SANDSTORM
	db WEATHER_NONE
	db -1

	db GROUP_JOHTO_SAFARI_ZONE_MARSHLAND, MAP_JOHTO_SAFARI_ZONE_MARSHLAND
	db MAPWEATHER_COND_EXACT
	db WEATHER_RAIN, WEATHER_RAIN, WEATHER_RAIN, WEATHER_RAIN
	db WEATHER_NONE
	db -1

	db GROUP_JOHTO_SAFARI_ZONE_PEAKS, MAP_JOHTO_SAFARI_ZONE_PEAKS
	db MAPWEATHER_COND_EXACT
	db WEATHER_HAIL, WEATHER_HAIL, WEATHER_HAIL, WEATHER_HAIL
	db WEATHER_NONE
	db -1

	db GROUP_JOHTO_SAFARI_ZONE_PLAINS, MAP_JOHTO_SAFARI_ZONE_PLAINS
	db MAPWEATHER_COND_EXACT
	db WEATHER_SUN
	db WEATHER_NONE, WEATHER_NONE, WEATHER_NONE, WEATHER_NONE
	db -1

	db -1 ; end

DoOverworldWeather::
; Preserves bc, de, and hl
	push hl
	push de
	push bc

	call GetActiveOverworldWeather
	ld b, a
	ld a, [wOverworldWeatherCooldown]
	or b
	jr z, .done ; no weather and nothing left falling
	call ClearReservedWeatherSprites

	ld hl, wWeatherFlags
	bit WEATHER_PAUSED_F, [hl]
	jr nz, .done

	; Run weather at 30 fps.
	ld a, [wOverworldWeatherTimer]
	and 1
	jr z, .done

	; Starting a step redraws the map, and that plus a weather tick in the
	; same frame doesn't fit: the walk stutters. When the next frame will
	; probably start a step (the player just finished one, or is standing
	; with the d-pad held), skip this frame without advancing the timer so
	; the tick runs on the next frame instead. Never skip twice in a row,
	; or the weather would freeze while walking into a wall.
	bit WEATHER_SKIPPED_FRAME_F, [hl]
	res WEATHER_SKIPPED_FRAME_F, [hl]
	jr nz, .no_skip
	ld a, [wPlayerStepFlags]
	bit PLAYERSTEP_STOP_F, a
	jr nz, .skip
	and a
	jr nz, .no_skip
	ldh a, [hJoyDown]
	and WEATHER_D_PAD
	jr z, .no_skip
.skip
	set WEATHER_SKIPPED_FRAME_F, [hl]
	jr .skip_frame

.no_skip
	ld a, [wWeatherPalSlot]
	cp NUM_OVERWORLD_OBJ_PALETTES
	jr nc, .no_palette

	call EnsureWeatherObjectPalette

	ld a, [wOverworldWeatherCooldown]
	and a
	jr nz, .on_cooldown

	call GetOverworldWeatherType
	ld hl, .SpawnAndFall
	call JumpTable
	jr .done

.on_cooldown
	; Let the old particles finish falling.
	dec a
	ld [wOverworldWeatherCooldown], a
	jr z, .cooldown_over
	ld a, [wPreviousFieldWeather]
	call TranslateFieldWeatherToOverworld
	ld hl, .FallOnly
	call JumpTable
	jr .done

.cooldown_over
	call ClearWeatherSprites
	ld a, [wFieldWeather]
	ld [wPreviousFieldWeather], a
	call LoadWeatherGraphics
	call EnsureWeatherObjectPalette
	jr .done

.no_palette
	; The allocator already cleared the old particles.
	ld a, [wFieldWeather]
	ld [wPreviousFieldWeather], a
	xor a
	ld [wOverworldWeatherCooldown], a

.done
	ld hl, wOverworldWeatherTimer
	inc [hl]
.skip_frame
	pop bc
	pop de
	pop hl
	ret

.SpawnAndFall:
	table_width 2
	dw DoNothing
	dw DoOverworldRain
	dw DoOverworldSnow
	dw DoOverworldSandstorm
	dw DoOverworldCherryBlossoms
	assert_table_length NUM_OVERWORLD_WEATHER_TYPES

.FallOnly:
	table_width 2
	dw DoNothing
	dw DoRainFall
	dw DoSnowFall
	dw DoSandFall
	dw DoCherryBlossomFall
	assert_table_length NUM_OVERWORLD_WEATHER_TYPES

GetActiveOverworldWeather:
; Use the previous weather during cooldown.
	ld a, [wOverworldWeatherCooldown]
	and a
	ld a, [wPreviousFieldWeather]
	jp nz, TranslateFieldWeatherToOverworld
	; fallthrough

GetOverworldWeatherType::
	ld a, [wFieldWeather]
	; fallthrough

TranslateFieldWeatherToOverworld:
	; Cherry blossoms are a particle-only weather.
	cp WEATHER_CHERRY_BLOSSOMS
	jr z, .blossoms
	cp WEATHER_HAIL + 1
	jr nc, .none
	push hl
	push de
	ld e, a
	ld d, 0
	ld hl, .FieldWeatherTypes
	add hl, de
	ld a, [hl]
	pop de
	pop hl
	and a
	ret
.none
	xor a
	ret

.blossoms
	ld a, OVERWORLD_WEATHER_CHERRY_BLOSSOMS
	and a ; nz
	ret

.FieldWeatherTypes:
	table_width 1
	db OVERWORLD_WEATHER_NONE      ; WEATHER_NONE
	db OVERWORLD_WEATHER_RAIN      ; WEATHER_RAIN
	db OVERWORLD_WEATHER_NONE      ; WEATHER_SUN
	db OVERWORLD_WEATHER_SANDSTORM ; WEATHER_SANDSTORM
	db OVERWORLD_WEATHER_SNOW      ; WEATHER_HAIL
	assert_table_length WEATHER_HAIL + 1

GetWeatherTint::
	ld a, [wFieldWeather]
	cp WEATHER_HAIL + 1
	jr nc, .none
	push hl
	push de
	ld e, a
	ld d, 0
	ld hl, .FieldWeatherTints
	add hl, de
	ld a, [hl]
	pop de
	pop hl
	and a
	ret
.none
	xor a
	ret

.FieldWeatherTints:
	table_width 1
	db WEATHER_TINT_NONE      ; WEATHER_NONE
	db WEATHER_TINT_RAIN      ; WEATHER_RAIN
	db WEATHER_TINT_SUN       ; WEATHER_SUN
	db WEATHER_TINT_SANDSTORM ; WEATHER_SANDSTORM
	db WEATHER_TINT_SNOW      ; WEATHER_HAIL
	assert_table_length WEATHER_HAIL + 1

; Battle handoff

FieldWeather::
; Start the current outdoor weather in battle when no automatic weather
; (or another battle effect) has already filled wBattleWeather.
	ld a, [wBattleWeather]
	cp WEATHER_NONE
	ret nz

	ld a, [wFieldWeather]
	cp WEATHER_HAIL + 1
	jr c, .known_weather
	xor a ; map-only weather is not a battle weather
.known_weather
	and a
	ret z

	ld [wBattleWeather], a
	ld a, 255
	ld [wWeatherCount], a
	ld a, [wBattleWeather]

	cp WEATHER_RAIN
	jr z, .rain
	cp WEATHER_SUN
	jr z, .sun
	cp WEATHER_SANDSTORM
	jr z, .sand
	cp WEATHER_HAIL
	ret nz

.hail
	ld de, ANIM_IN_HAIL
	newfarcall Call_PlayBattleAnim
	ld hl, FieldWeatherHailText
	jp StdBattleTextbox

.sand
	ld de, ANIM_IN_SANDSTORM
	newfarcall Call_PlayBattleAnim
	ld hl, FieldWeatherSandText
	jp StdBattleTextbox

.rain
	ld de, RAIN_DANCE
	newfarcall Call_PlayBattleAnim
	ld hl, FieldWeatherRainText
	jp StdBattleTextbox

.sun
	ld de, SUNNY_DAY
	newfarcall Call_PlayBattleAnim
	ld hl, FieldWeatherSunText
	jp StdBattleTextbox

; Map setup

SetCurrentWeather::
	call CancelRainLightning
	xor a
	ld [wRainLightningTimer], a
	ld [wRainLightningTimer + 1], a
	ld a, [wPreviousFieldWeather]
	ld b, a
	ld a, [wFieldWeather]
	cp b
	ret z ; same weather continues across the map change

	ld a, b
	call TranslateFieldWeatherToOverworld
	jr z, .start_now
	ld a, OVERWORLD_WEATHER_COOLDOWN
	ld [wOverworldWeatherCooldown], a
	ret

.start_now
	ld a, [wFieldWeather]
	ld [wPreviousFieldWeather], a
	xor a
	ld [wOverworldWeatherCooldown], a
	call LoadWeatherGraphics
	jp EnsureWeatherObjectPalette

ClearWeather::
	call CancelRainLightning
	call GetActiveOverworldWeather
	jr z, .no_particles
	call ClearWeatherSprites
.no_particles
	xor a
	ld [wWeatherFlags], a
	ld [wOverworldWeatherTimer], a
	ld [wOverworldWeatherCooldown], a
	ld [wWeatherFadeSteps], a
	ld [wWeatherFadeFrame], a
	ld [wRainLightningTimer], a
	ld [wRainLightningTimer + 1], a
	ld [wRainLightningHold], a
	ld [wPreviousFieldWeather], a
	ld [wPalTintWeather], a
	ld [wPrevPalTintWeather], a
	ld a, WEATHER_PAL_SLOT_NONE
	ld [wWeatherPalSlot], a
	ret

SetWeatherPaletteSlot::
; a = physical OBJ palette, or WEATHER_PAL_SLOT_NONE
	push bc
	cp NUM_OVERWORLD_OBJ_PALETTES
	jr c, .valid
	ld a, WEATHER_PAL_SLOT_NONE
.valid
	ld b, a
	ld a, [wWeatherPalSlot]
	cp b
	jr z, .done
	call ClearWeatherSprites
	ld a, b
	ld [wWeatherPalSlot], a
.done
	pop bc
	ret

SelectWeatherObjPalette::
; Pick a physical OBJ palette slot for the weather particles that no
; object is using. CheckForUsedObjPals reserves the slot afterwards,
; so the dynamic allocator will never hand it to an object.
	push bc
	push de
	push hl
	call GetActiveOverworldWeather
	jr nz, .active

.no_particles
	ld a, WEATHER_PAL_SLOT_NONE
	jr .select

.active
	; Keep the current slot across connections when possible.
	ld a, [wWeatherPalSlot]
	cp NUM_OVERWORLD_OBJ_PALETTES
	jr c, .select

	; Otherwise take the preferred slot, or the first one no object is using.
	ld a, [wUsedObjectPals]
	cpl ; free slots now have set bits
	and a
	jr z, .no_free_slot
	ld c, a
	ld a, PREFERRED_WEATHER_PAL_SLOT
	bit PREFERRED_WEATHER_PAL_SLOT, c
	jr nz, .select
	ld a, c
	and ~DAY_CARE_PAL_SLOTS & $ff ; leave the Day Care mons' slots until last
	jr nz, .got_free_slots
	ld a, c
.got_free_slots
	ld b, -1
.find_free_slot
	inc b
	rrca
	jr nc, .find_free_slot
	ld a, b
	jr .select

.no_free_slot
	; Every slot is in use; run without particles for now.
	ld a, WEATHER_PAL_SLOT_NONE

.select
	call SetWeatherPaletteSlot
	pop hl
	pop de
	pop bc
	ret

ClearReservedWeatherSprites:
; Clear weather from OAM reserved by another field effect.
	ld a, [wStateFlags]
	bit LAST_12_SPRITE_OAM_STRUCTS_RESERVED_F, a
	ret z
	push hl
	push bc
	ld hl, wShadowOAM + (OAM_COUNT - 12) * OBJ_SIZE
	ld b, 12
.loop
	call IsWeatherSprite
	jr nz, .next
	push bc
	ld b, OBJ_SIZE
	xor a
.clear
	ld [hli], a
	dec b
	jr nz, .clear
	pop bc
	ld a, l
	sub OBJ_SIZE
	ld l, a
.next
	ld a, l
	add OBJ_SIZE
	ld l, a
	dec b
	jr nz, .loop
	pop bc
	pop hl
	ret

ClearWeatherSprites::
	push hl
	push bc
	ld hl, wShadowOAM
	ld b, NUM_SPRITE_OAM_STRUCTS
.loop
	call IsWeatherSprite
	jr nz, .next
	push bc
	ld b, SPRITEOAMSTRUCT_LENGTH
	xor a
.clear
	ld [hli], a
	dec b
	jr nz, .clear
	pop bc
	ld a, l
	sub SPRITEOAMSTRUCT_LENGTH
	ld l, a
.next
	ld a, l
	add SPRITEOAMSTRUCT_LENGTH
	ld l, a
	dec b
	jr nz, .loop
	pop bc
	pop hl
	ret

PauseWeather::
	ld hl, wWeatherFlags
	set WEATHER_PAUSED_F, [hl]
	call ClearWeatherSprites
	jp CancelWeatherFade

ResumeWeather::
	ld hl, wWeatherFlags
	res WEATHER_PAUSED_F, [hl]
	ret

PrepareWeatherForFullScreen::
	call ClearWeatherSprites
	jp CancelWeatherFade

LoadWeatherGraphics::
; Load the active particle tiles into VRAM bank 0.
	call GetActiveOverworldWeather
	and a
	ret z
	push hl
	push de
	push bc
	ld c, a
	ld b, 0
	ld hl, WeatherGraphics - 3
	add hl, bc
	add hl, bc
	add hl, bc
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ld c, [hl]
	ld b, BANK(RainGFX)
	ld hl, vTiles0 tile OVERWORLD_WEATHER_TILE
	ldh a, [rVBK]
	push af
	xor a
	ldh [rVBK], a
	call Get2bpp
	pop af
	ldh [rVBK], a
	pop bc
	pop de
	pop hl
	ret

MACRO weather_gfx
	dw \1
	db \2
ENDM

WeatherGraphics:
	table_width 3
	weather_gfx RainGFX, 2
	weather_gfx SnowGFX, 1
	weather_gfx SandGFX, 1
	weather_gfx CherryBlossomGFX, 1
	assert_table_length NUM_OVERWORLD_WEATHER_TYPES - 1

GetWeatherObjectPalettePointer:
; a: OVERWORLD_WEATHER_*; returns hl
	dec a
	add a
	add a ; four times of day per weather
	ld b, a
	ld a, [wTimeOfDayPal]
	maskbits NUM_DAYTIMES
	add b
	add a
	add a
	add a ; one eight-byte CGB palette
	ld c, a
	ld b, 0
	ld hl, WeatherObjectPalettes
	add hl, bc
	ret

LoadWeatherObjectPalette::
	push af
	push bc
	push de
	push hl
	call GetActiveOverworldWeather
	jr z, .done
	ld c, a
	ld a, [wWeatherPalSlot]
	cp NUM_OVERWORLD_OBJ_PALETTES
	jr nc, .done
	push af
	ld a, c
	call GetWeatherObjectPalettePointer
	pop af
	add a
	add a
	add a
	add LOW(wOBPals1)
	ld e, a
	adc HIGH(wOBPals1)
	sub e
	ld d, a
	ldh a, [rSVBK]
	push af
	ld a, BANK(wOBPals1)
	ldh [rSVBK], a
	ld bc, 1 palettes
	call CopyBytes
	pop af
	ldh [rSVBK], a
.done
	pop hl
	pop de
	pop bc
	pop af
	ret

EnsureWeatherObjectPalette:
; Restore the particle palette after an object palette reload.
	call LoadWeatherObjectPalette
	call GetActiveOverworldWeather
	ret z
	ld a, [wWeatherFlags]
	and (1 << WEATHER_FADE_ACTIVE_F) | (1 << WEATHER_LIGHTNING_F)
	ret nz
	ld a, [wWeatherPalSlot]
	cp NUM_OVERWORLD_OBJ_PALETTES
	ret nc
	push hl
	push de
	push bc
	add a
	add a
	add a
	ld c, a
	ld b, 0
	ld hl, wOBPals1
	add hl, bc
	ld de, wOBPals2
	ld a, e
	add c
	ld e, a
	jr nc, .bank
	inc d
.bank
	ldh a, [rSVBK]
	push af
	ld a, BANK(wOBPals1)
	ldh [rSVBK], a
	push hl
	push de
	ld b, PAL_SIZE
.compare_loop
	ld a, [de]
	cp [hl]
	jr nz, .copy
	inc de
	inc hl
	dec b
	jr nz, .compare_loop
	pop de
	pop hl
	jr .restore_bank
.copy
	pop de
	pop hl
	ld bc, 1 palettes
	call CopyBytes
	ld a, TRUE
	ldh [hCGBPalUpdate], a
.restore_bank
	pop af
	ldh [rSVBK], a
	pop bc
	pop de
	pop hl
	ret

WeatherObjectPalettes:
	table_width PAL_SIZE
	assert NUM_DAYTIMES == 4
; rain
	RGB 28, 31, 16, 21, 21, 31, 16, 22, 31, 00, 00, 00 ; morn
	RGB 27, 31, 27, 21, 21, 31, 16, 22, 31, 00, 00, 00 ; day
	RGB 15, 14, 24, 16, 14, 19, 16, 16, 31, 00, 00, 00 ; nite
	RGB 31, 21, 14, 16, 14, 19, 16, 16, 31, 00, 00, 00 ; eve
; snow/hail
	RGB 28, 31, 16, 31, 31, 31, 31, 31, 31, 00, 00, 00 ; morn
	RGB 27, 31, 27, 31, 31, 31, 31, 31, 31, 00, 00, 00 ; day
	RGB 15, 14, 24, 24, 24, 31, 24, 24, 31, 00, 00, 00 ; nite
	RGB 31, 21, 14, 31, 31, 31, 31, 31, 31, 00, 00, 00 ; eve
; sandstorm
	RGB 28, 31, 16, 22, 19, 09, 11, 05, 00, 15, 09, 02 ; morn
	RGB 27, 31, 27, 22, 19, 09, 11, 05, 00, 15, 09, 02 ; day
	RGB 15, 14, 24, 16, 14, 10, 08, 04, 05, 10, 09, 09 ; nite
	RGB 31, 21, 14, 22, 19, 09, 11, 05, 00, 15, 09, 02 ; eve
; cherry blossoms (pink, like the pink NPC palette)
	RGB 28, 31, 16, 31, 22, 10, 31, 10, 11, 00, 00, 00 ; morn
	RGB 27, 31, 27, 31, 19, 10, 31, 10, 11, 00, 00, 00 ; day
	RGB 15, 14, 24, 16, 09, 09, 17, 07, 08, 00, 00, 00 ; nite
	RGB 31, 21, 14, 31, 19, 10, 31, 10, 11, 00, 00, 00 ; eve
	assert_table_length (NUM_OVERWORLD_WEATHER_TYPES - 1) * NUM_DAYTIMES

; OAM helpers

FillUnusedOAMPreservingWeather::
; Hide unused OAM without clearing weather particles.
	ld a, [wStateFlags]
	bit LAST_12_SPRITE_OAM_STRUCTS_RESERVED_F, a
	ld b, OAM_SIZE
	jr z, .got_boundary
	ld b, (OAM_COUNT - 12) * OBJ_SIZE
.got_boundary
	ldh a, [hUsedSpriteIndex]
	cp b
	ret nc
	ld l, a
	ld c, (OAM_COUNT - MAX_OVERWORLD_WEATHER_PARTICLES) * OBJ_SIZE
	ld a, b
	cp OAM_SIZE
	jr z, .got_start
	ld c, (OAM_COUNT - 12 - MAX_OVERWORLD_WEATHER_PARTICLES) * OBJ_SIZE
.got_start
	ld h, HIGH(wShadowOAM)
	ld de, OBJ_SIZE
.loop
	ld a, l
	cp c
	jr c, .hide
	call IsWeatherSprite
	jr z, .next
.hide
	ld [hl], OAM_YCOORD_HIDDEN
.next
	add hl, de
	ld a, b
	cp l
	jr nz, .loop
	; Keep the old OAM cleanup routine's return value in c.
	ld c, OAM_YCOORD_HIDDEN
	ret

IsWeatherSprite::
; hl = OAM entry; return z for a visible weather particle
	push bc
	ld a, [hl]
	and a
	jr z, .no
	cp OAM_YCOORD_HIDDEN
	jr nc, .no
	inc l
	inc l
	ld a, [hli]
	cp OVERWORLD_WEATHER_TILE
	jr z, .tile_ok
	cp OVERWORLD_RAIN_SPLASH_TILE
	jr nz, .no_back3
.tile_ok
	ld c, [hl]
	dec l
	dec l
	dec l
	ld a, [wWeatherPalSlot]
	cp c
	pop bc
	ret
.no_back3
	dec l
	dec l
	dec l
.no
	or 1 ; nz
	pop bc
	ret

ScanForEmptyOAM:
; Search backwards for free OAM. Returns carry if none is available.
	ldh a, [hUsedSpriteIndex]
	ld c, a
	ld a, [wStateFlags]
	bit LAST_12_SPRITE_OAM_STRUCTS_RESERVED_F, a
	ld l, OAM_SIZE - SPRITEOAMSTRUCT_LENGTH
	ld b, (OAM_COUNT - MAX_OVERWORLD_WEATHER_PARTICLES) * OBJ_SIZE
	jr z, .got_end
	ld l, (OAM_COUNT - 12) * OBJ_SIZE - SPRITEOAMSTRUCT_LENGTH
	ld b, (OAM_COUNT - 12 - MAX_OVERWORLD_WEATHER_PARTICLES) * OBJ_SIZE
.got_end
	ld a, c
	cp b
	jr nc, .got_start
	ld c, b
.got_start
	ld h, HIGH(wShadowOAM)
.loop
	ld a, l
	cp c
	jr c, .none
	ld a, [hl]
	and a
	ret z
	cp OAM_YCOORD_HIDDEN
	jr c, .used
	and a
	ret
.used
	ld a, l
	sub SPRITEOAMSTRUCT_LENGTH
	ld l, a
	jr nc, .loop
.none
	scf
	ret

SetWeatherParticle:
; hl = tile byte, a = tile ID
	ld [hli], a
	ld a, [wWeatherPalSlot]
	ld [hl], a
	ret

GetPlayerStepY:
; Ignore camera movement from screen shake.
	ld a, [wWeatherFlags]
	bit WEATHER_IGNORE_PLAYER_Y_F, a
	ld a, 0
	ret nz
	ld a, [wPlayerStepVectorY]
	ret

IsEvenSpriteIndex:
	ld a, e
	rra
	rra
	and 1
	ret

Despawn:
; de = OAM entry
	ld h, d
	ld l, e
	xor a
	ld [hli], a
	ld [hli], a
	ld [hli], a
	ld [hl], a
	ret

ForEachWeatherSprite:
; Call hl for each particle. de points to its OAM entry.
	ld de, wShadowOAM + (OAM_COUNT - MAX_OVERWORLD_WEATHER_PARTICLES) * OBJ_SIZE
	ld b, MAX_OVERWORLD_WEATHER_PARTICLES
	ld a, [wStateFlags]
	bit LAST_12_SPRITE_OAM_STRUCTS_RESERVED_F, a
	jr z, .loop
	ld de, wShadowOAM + (OAM_COUNT - 12 - MAX_OVERWORLD_WEATHER_PARTICLES) * OBJ_SIZE
.loop
	; skip empty and hidden slots without the full check
	ld a, [de]
	and a
	jr z, .next
	cp OAM_YCOORD_HIDDEN
	jr nc, .next
	push hl
	push bc
	ld h, d
	ld l, e
	call IsWeatherSprite
	pop bc
	pop hl
	jr nz, .next
	push hl
	push bc
	push de
	call _hl_
	pop de
	pop bc
	pop hl
.next
	ld a, e
	add SPRITEOAMSTRUCT_LENGTH
	ld e, a
	dec b
	jr nz, .loop
	ret

; Rain

TryRainLightning:
	call IsRainThunderstormMap
	jr c, .thunderstorm
	; Ordinary rain: 25% check once per weather timer wrap.
	ld a, [wOverworldWeatherTimer]
	cp RAIN_LIGHTNING_CHECK_FRAME
	ret nz
	call RainCanLightning
	ret nc
	call WeatherRandom
	cp RAIN_LIGHTNING_CHANCE
	ret nc
	jp RainLightning

.thunderstorm
	call RainCanLightning
	ret nc
	call TickRainLightningTimer
	ret nc
	; fallthrough

RainLightning:
; White flash of all BG and OBJ palettes. The display is rebuilt from wBGPals1/
; wOBPals1 afterwards, so dynamicallyreloaded NPC palettes are preserved.
	ldh a, [rSVBK]
	push af
	ld a, BANK(wBGPals2)
	ldh [rSVBK], a
	ld a, $ff
	ld hl, wBGPals2
	ld bc, 16 palettes
	call ByteFill
	pop af
	ldh [rSVBK], a
	ld a, RAIN_LIGHTNING_FLASH_FRAMES
	ld [wRainLightningHold], a
	ld hl, wWeatherFlags
	set WEATHER_LIGHTNING_F, [hl]
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ld de, SFX_THUNDER_OW
	jp PlaySFX

RainCanLightning:
	ld a, [wFieldWeather]
	cp WEATHER_RAIN
	jr nz, .no
	ldh a, [hCGB]
	and a
	jr z, .no
	ld a, [wWeatherFlags]
	and (1 << WEATHER_PAUSED_F) | (1 << WEATHER_FADE_ACTIVE_F) | (1 << WEATHER_IGNORE_PLAYER_Y_F) | (1 << WEATHER_LIGHTNING_F)
	jr nz, .no
	ld a, [wOverworldWeatherCooldown]
	and a
	jr nz, .no
	ld a, [wScriptRunning]
	and a
	jr nz, .no
	scf
	ret
.no
	and a
	ret

RainLightningStep:
	ld a, [wWeatherFlags]
	bit WEATHER_LIGHTNING_F, a
	ret z
	ld a, [wRainLightningHold]
	and a
	jr z, CancelRainLightning
	dec a
	ld [wRainLightningHold], a
	ret

CancelRainLightning:
; Never leave a white flash behind when a menu, script, or map change
; interrupts the weather.
	ld a, [wWeatherFlags]
	bit WEATHER_LIGHTNING_F, a
	ret z
	push bc
	push de
	push hl
	ldh a, [rSVBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rSVBK], a
	ld hl, wBGPals1
	ld de, wBGPals2
	ld bc, 16 palettes
	call CopyBytes
	pop af
	ldh [rSVBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ld hl, wWeatherFlags
	res WEATHER_LIGHTNING_F, [hl]
	xor a
	ld [wRainLightningHold], a
	pop hl
	pop de
	pop bc
	ret

IsRainThunderstormMap:
; Carry set on maps that always flash while their legendary is present.
	ld a, [wMapGroup]
	cp GROUP_LAKE_OF_RAGE
	jr nz, .zapdos_nest
	ld a, [wMapNumber]
	cp MAP_LAKE_OF_RAGE
	jr nz, .no
	ld b, CHECK_FLAG
	ld de, EVENT_LAKE_OF_RAGE_RAIKOU
	farcall EventFlagAction
	jr z, .yes
	jr .no

.zapdos_nest
	ld a, [wMapGroup]
	cp GROUP_ROUTE_4_ZAPDOS_NEST
	jr nz, .no
	ld a, [wMapNumber]
	cp MAP_ROUTE_4_ZAPDOS_NEST
	jr nz, .no
	ld b, CHECK_FLAG
	ld de, EVENT_ZAPDOS_NEST_ZAPDOS
	farcall EventFlagAction
	jr z, .yes
.no
	and a
	ret
.yes
	scf
	ret

TickRainLightningTimer:
; Count down at 30 fps. Returns carry when it is time to flash.
	ld hl, wRainLightningTimer
	ld a, [hli]
	ld b, a
	ld a, [hl]
	or b
	jr z, .seed
	dec hl
	ld a, [hl]
	sub 1
	ld [hli], a
	ld a, [hl]
	sbc 0
	ld [hl], a
	or a
	jr nz, .not_due
	dec hl
	ld a, [hl]
	or a
	jr nz, .not_due
	call .seed
	scf
	ret
.not_due
	and a
	ret
.seed
	ld a, RAIN_LIGHTNING_STORM_RANGE
	call WeatherRandomRange
	add LOW(RAIN_LIGHTNING_STORM_MIN_TICKS)
	ld [wRainLightningTimer], a
	ld a, 0
	adc HIGH(RAIN_LIGHTNING_STORM_MIN_TICKS)
	ld [wRainLightningTimer + 1], a
	ret

DoOverworldRain:
	call TryRainLightning
rept 3
	call ScanForEmptyOAM
	jr c, .done_spawning
	call SpawnRainDrop
endr

.done_spawning
	; fallthrough
DoRainFall:
	ld hl, .Update
	call ForEachWeatherSprite

	; Splashes last four weather ticks.
	ld a, [wOverworldWeatherTimer]
	and %1110
	ret nz
	ld hl, .HideSplash
	jp ForEachWeatherSprite

.HideSplash:
	ld hl, SPRITEOAMSTRUCT_TILE_ID
	add hl, de
	ld a, [hl]
	cp RAINSPLASH_TILE
	ret nz
	jp Despawn

.Update:
	ld hl, SPRITEOAMSTRUCT_TILE_ID
	add hl, de
	ld a, [hl]
	cp RAINSPLASH_TILE
	jr z, .update_splash

	; 5% chance to splash.
	call WeatherRandom
	cp 5 percent
	jr nc, .fall
	ld [hl], RAINSPLASH_TILE
	ret

.fall
	; Offset movement so particles stay in place relative to the map.
	call GetPlayerStepY
	add a
	add a
	ld c, a
	ld a, [de]
	sub c
	ld c, a
	call IsEvenSpriteIndex
	add a
	add c
	add 8 ; minimum fall speed
	cp OAM_YCOORD_HIDDEN
	jp nc, Despawn
	ld [de], a

	ld a, [wPlayerStepVectorX]
	add a
	add a
	ld c, a
	ld h, d
	ld l, e
	inc l
	ld a, [hl]
	sub c
	ld c, a
	call IsEvenSpriteIndex
	add a
	ld b, a
	ld a, c
	sub b
	jp c, Despawn
	sub 4 ; minimum leftward drift
	jp c, Despawn
	ld [hl], a
	ret

.update_splash
	; Splashes only follow the camera.
	call GetPlayerStepY
	add a
	ld c, a
	ld a, [de]
	sub c
	cp OAM_YCOORD_HIDDEN
	jp nc, Despawn
	ld [de], a
	ld a, [wPlayerStepVectorX]
	add a
	ld c, a
	ld h, d
	ld l, e
	inc l
	ld a, [hl]
	sub c
	ld [hl], a
	ret

SpawnRainDrop:
; hl = free OAM entry
	; Enter from the top or right edge.
	call WeatherRandom
	and 1
	jr z, .from_right
	ld [hl], 1 ; y (just above the screen)
	inc l
	ld a, SCREEN_WIDTH_PX + 7
	call WeatherRandomRange
	add TILE_WIDTH
	ld [hli], a
	jr .finish
.from_right
	ld a, OAM_YCOORD_HIDDEN - 1
	call WeatherRandomRange
	inc a
	ld [hli], a
	ld [hl], SCREEN_WIDTH_PX + TILE_WIDTH
	inc l
.finish
	ld a, RAINDROP_TILE
	jp SetWeatherParticle

; Snow

DoOverworldSnow:
rept 2
	call ScanForEmptyOAM
	jr c, .done_spawning
	call SpawnSnowFlake
endr

.done_spawning
	; fallthrough
DoSnowFall:
	ld hl, .Update
	jp ForEachWeatherSprite

.Update:
	; Occasionally melt.
	call WeatherRandom
	cp 1 percent
	jr nc, .ok
	call WeatherRandom
	cp 10 percent
	jp c, Despawn
.ok
	jr DriftWeatherParticle

DriftWeatherParticle:
; Fall (faster for every other particle) and wiggle left; despawn at an edge.
	call GetPlayerStepY
	add a
	ld c, a
	ld a, [de]
	sub c
	ld c, a
	call IsEvenSpriteIndex
	add c
	add 2 ; minimum fall speed
	cp OAM_YCOORD_HIDDEN
	jp nc, Despawn
	ld [de], a

	; Wiggle left half the time.
	ld a, [wPlayerStepVectorX]
	add a
	ld c, a
	call WeatherRandom
	and 1
	jr nz, .no_wiggle
	inc c
.no_wiggle
	ld h, d
	ld l, e
	inc l
	ld a, [hl]
	sub c ; c is negative while walking left, so ignore the carry
	jp z, Despawn ; reached the left edge
	cp SCREEN_WIDTH_PX + 2 * TILE_WIDTH
	jp nc, Despawn ; off the right edge, or wrapped past the left edge
	ld [hl], a
	ret

SpawnSnowFlake:
; hl = free OAM entry
	; 40% chance to spawn.
	call WeatherRandom
	cp 40 percent
	ret nc
	; Enter from the right one-quarter of the time.
	call WeatherRandom
	and %11
	jr z, .from_right
	ld [hl], 1
	inc l
	ld a, SCREEN_WIDTH_PX + 7
	call WeatherRandomRange
	add TILE_WIDTH
	ld [hli], a
	jr .finish
.from_right
	ld a, OAM_YCOORD_HIDDEN - 1
	call WeatherRandomRange
	inc a
	ld [hli], a
	ld [hl], SCREEN_WIDTH_PX + TILE_WIDTH
	inc l
.finish
	ld a, SNOWFLAKE_TILE
	jp SetWeatherParticle

; Cherry blossoms
; Petals only enter from the top and right screen edges, then drift down
; like snow.

DoOverworldCherryBlossoms:
	call ScanForEmptyOAM
	jr c, DoCherryBlossomFall
	call SpawnCherryBlossom
	; fallthrough

DoCherryBlossomFall:
	ld hl, .Update
	jp ForEachWeatherSprite

.Update:
	; Each petal has a 1% chance per tick of despawning.
	call WeatherRandom
	cp 1 percent
	jp c, Despawn
	jr DriftWeatherParticle

SpawnCherryBlossom:
; hl = free OAM entry
	; 20% chance to spawn.
	call WeatherRandom
	cp 20 percent
	ret nc
	; Enter from the right one-quarter of the time, otherwise the top.
	call WeatherRandom
	and %11
	jr z, .from_right
	ld [hl], 1
	inc l
	ld a, SCREEN_WIDTH_PX + 7
	call WeatherRandomRange
	add TILE_WIDTH
	ld [hli], a
	jr .finish
.from_right
	ld a, OAM_YCOORD_HIDDEN - 1
	call WeatherRandomRange
	inc a
	ld [hli], a
	ld [hl], SCREEN_WIDTH_PX + TILE_WIDTH
	inc l
.finish
	ld a, CHERRYLEAF_TILE
	jp SetWeatherParticle

; Sandstorm

DoOverworldSandstorm:
rept 3
	call ScanForEmptyOAM
	jr c, .done_spawning
	call SpawnSandDrop
endr

.done_spawning
	; fallthrough
DoSandFall:
	ld hl, .Update
	jp ForEachWeatherSprite

.Update:
	; 5% chance to vanish.
	call WeatherRandom
	cp 5 percent
	jp c, Despawn

	; Blow up and left.
	call GetPlayerStepY
	add a
	add a
	ld c, a
	ld a, [de]
	sub c
	ld c, a
	call IsEvenSpriteIndex
	add a
	add c
	sub 4 ; minimum rise speed
	jp c, Despawn
	cp OAM_YCOORD_HIDDEN
	jp nc, Despawn
	and a
	jp z, Despawn
	ld [de], a

	ld a, [wPlayerStepVectorX]
	add a
	add a
	ld c, a
	ld h, d
	ld l, e
	inc l
	ld a, [hl]
	sub c
	ld c, a
	call IsEvenSpriteIndex
	add a
	ld b, a
	ld a, c
	sub b
	jp c, Despawn
	sub 12 ; minimum leftward speed
	jp c, Despawn
	ld [hl], a
	ret

SpawnSandDrop:
; hl = free OAM entry
	; Enter from the bottom or right edge.
	call WeatherRandom
	and 1
	jr z, .from_right
	ld [hl], SCREEN_HEIGHT_PX + TILE_WIDTH
	inc l
	ld a, SCREEN_WIDTH_PX + 7
	call WeatherRandomRange
	add TILE_WIDTH
	ld [hli], a
	jr .finish
.from_right
	ld a, OAM_YCOORD_HIDDEN - 1
	call WeatherRandomRange
	inc a
	ld [hli], a
	ld [hl], SCREEN_WIDTH_PX + TILE_WIDTH
	inc l
.finish
	ld a, SANDSTORM_TILE
	jp SetWeatherParticle

; Sunny overworld shimmer
; Brightness rises 1-5 then falls 4-0. Each step adds sun-shimmer deltas
; to the untouched map palettes (wBGPals1), a third of them per frame, so
; the displayed palettes (wBGPals2) never drift. Water color 0 is handled
; separately so the tile animation keeps showing the shimmered color.

; A full pulse is 120 frames (~2 seconds) instead of 30. Bit 7 of the
; timer is the skip flag, so the total must stay below 128.
DEF SUN_SHIMMER_STEP_FRAMES EQU 12
DEF SUN_SHIMMER_STEPS       EQU 10
DEF SUN_SHIMMER_FRAMES      EQU SUN_SHIMMER_STEP_FRAMES * SUN_SHIMMER_STEPS
DEF SUN_SHIMMER_SKIPPED_F   EQU 7
assert SUN_SHIMMER_FRAMES < 1 << SUN_SHIMMER_SKIPPED_F
assert BANK(wSunShimmerWaterActive) == BANK(wBGPals1)
assert BANK(wBGPals2) == BANK(wBGPals1)

SunShimmerFrame:
	ld a, [wWeatherFlags]
	and (1 << WEATHER_PAUSED_F) | (1 << WEATHER_FADE_ACTIVE_F)
	jr nz, .off
	ld a, [wFieldWeather]
	cp WEATHER_SUN
	jr nz, .off
	ldh a, [hCGB]
	and a
	ret z
	; Leave the palettes alone while a script runs; it may have faded out.
	ld a, [wScriptRunning]
	and a
	jr nz, .off

	; Like the weather particles: if a step will probably start next frame
	; (the map redraw is expensive), wait a frame. Never twice in a row.
	ld hl, wSunShimmerTimer
	bit SUN_SHIMMER_SKIPPED_F, [hl]
	res SUN_SHIMMER_SKIPPED_F, [hl]
	jr nz, .run
	ld a, [wPlayerStepFlags]
	bit PLAYERSTEP_STOP_F, a
	jr nz, .skip
	and a
	jr nz, .run
	ldh a, [hJoyDown]
	and WEATHER_D_PAD
	jr z, .run
.skip
	set SUN_SHIMMER_SKIPPED_F, [hl]
	ret

.run
	; step = timer / 3, part = timer % 3
	ld a, [hl]
	ld b, 0
.div
	cp SUN_SHIMMER_STEP_FRAMES
	jr c, .got_part
	sub SUN_SHIMMER_STEP_FRAMES
	inc b
	jr .div
.got_part
	ld c, a
	; level = step + 1 for steps 0-4, 9 - step for steps 5-9
	ld a, b
	cp SUN_SHIMMER_STEPS / 2
	jr nc, .going_down
	inc a
	jr .got_level
.going_down
	ld a, SUN_SHIMMER_STEPS - 1
	sub b
.got_level
	ld d, a
	call SunShimmerPart

	ld hl, wSunShimmerTimer
	inc [hl]
	ld a, [hl]
	cp SUN_SHIMMER_FRAMES
	ret c
	xor a
	ld [hl], a
	ret

.off
	xor a
	ld [wSunShimmerTimer], a
	ld a, [wSunShimmerLevel]
	and a
	ret z
	xor a
	ld [wSunShimmerLevel], a
	; fallthrough

; The water animation goes back to the plain map colors.
	ldh a, [rSVBK]
	push af
	ld a, BANK(wSunShimmerWaterActive)
	ldh [rSVBK], a
	xor a
	ld [wSunShimmerWaterActive], a
	pop af
	ldh [rSVBK], a
	ret

SunShimmerResetWater::
; Called when the map palettes are (re)loaded: the new map may not
; animate its water, and its colors are different.
	ldh a, [rSVBK]
	push af
	ld a, BANK(wWaterPalColor)
	ldh [rSVBK], a
	ld a, -1
	ld [wWaterPalColor], a
	xor a
	ld [wSunShimmerWaterActive], a
	pop af
	ldh [rSVBK], a
	ret

SunShimmerPart:
; c = part (0-2), d = brightness level (0-5)
; Part 0 rebuilds BG palettes 0-2, part 1 palettes 3-4 (with the water
; colors), part 2 palettes 5-6 and then uploads them.
	ld a, d
	add a
	add LOW(SunShimmerDeltas)
	ld l, a
	adc HIGH(SunShimmerDeltas)
	sub l
	ld h, a
	ld a, [hli]
	ld b, a ; red delta
	ld a, [hl]
	ld e, a ; green / blue delta

	; The level the water animation and the next part 0 see once this
	; pass is shown (WRAM bank 5, so before switching banks).
	ld a, c
	cp 2
	jr nz, .not_last_part
	ld a, d
	ld [wSunShimmerLevel], a
.not_last_part

	ldh a, [rSVBK]
	push af
	ld a, BANK(wBGPals1)
	ldh [rSVBK], a

	ld a, c
	and a
	jr z, .part0
	dec a
	jr z, .part1

	; part 2: palettes 5-6, then show the result
	ld a, 5
	ld c, 2
	call .Rebuild
	jr .upload

.part0
	xor a
	ld c, 3
	call .Rebuild
	jr .done

.part1
	ld a, 3
	ld c, 2
	call .Rebuild
	call .WaterColors
	jr .done

.upload
	ld a, TRUE
	ldh [hCGBPalUpdate], a
.done
	pop af
	ldh [rSVBK], a
	ret

.Rebuild:
; Copy c palettes starting at palette a from wBGPals1 to wBGPals2 and
; brighten them by b (red) / e (green and blue).
	push de
	ld l, a
	ld h, 0
	add hl, hl
	add hl, hl
	add hl, hl ; * PAL_SIZE
	push hl
	ld de, wBGPals1
	add hl, de
	pop de
	push hl
	ld hl, wBGPals2
	add hl, de
	ld d, h
	ld e, l
	pop hl
	ld a, c
	add a
	add a
	add a
	push bc
	ld c, a
	ld b, 0
	push de
	call CopyBytes
	pop hl ; first rebuilt color in wBGPals2
	pop bc
	pop de
	ld a, c
	add a
	add a ; colors
	ld c, a
.color
	call SunShimmerColor
	dec c
	jr nz, .color
	ret

.WaterColors:
; Shimmered copies of the water palette's colors 0-2 for the water
; animation, and the color it is currently showing as wBGPals2's color 0.
	push de
	ld hl, wBGPals1 palette PAL_BG_WATER
	ld de, wSunShimmerWaterColors
	push bc
	ld bc, 3 * PAL_COLOR_SIZE
	call CopyBytes
	pop bc
	pop de
	ld hl, wSunShimmerWaterColors
	ld c, 3
.water
	call SunShimmerColor
	dec c
	jr nz, .water
	ld a, TRUE
	ld [wSunShimmerWaterActive], a

	ld a, [wWaterPalColor]
	cp 3
	ret nc ; the water isn't animated
	add a
	add LOW(wSunShimmerWaterColors)
	ld l, a
	adc HIGH(wSunShimmerWaterColors)
	sub l
	ld h, a
	ld de, wBGPals2 palette PAL_BG_WATER
	ld a, [hli]
	ld [de], a
	inc de
	ld a, [hl]
	ld [de], a
	ret

SunShimmerColor:
; Brighten the RGB555 color at hl: red + b, green and blue + e, each
; capped at 31. hl advances to the next color. Clobbers a, d.
	; red
	ld a, [hl]
	and %00011111
	add b
	cp 32
	jr c, .red_ok
	ld a, 31
.red_ok
	ld d, a
	; green: %gggRRRRR %0BBBBBGG -> %000GGggg
	ld a, [hli]
	and %11100000
	push bc
	ld c, a
	ld a, [hl]
	and %00000011
	or c
	rlca
	rlca
	rlca
	add e
	cp 32
	jr c, .green_ok
	ld a, 31
.green_ok
	ld c, a
	; blue
	ld a, [hl]
	and %01111100
	rrca
	rrca
	add e
	cp 32
	jr c, .blue_ok
	ld a, 31
.blue_ok
	; high byte %0BBBBBGG
	rlca
	rlca
	ld b, a
	ld a, c
	rrca
	rrca
	rrca ; %gggxxxGG
	ld c, a
	and %00000011
	or b
	ld [hld], a
	; low byte %gggRRRRR
	ld a, c
	and %11100000
	or d
	ld [hli], a
	inc hl
	pop bc
	ret

SunShimmerDeltas:
; red, green and blue added at each brightness level
	db 0, 0
	db 1, 1
	db 2, 1
	db 3, 2
	db 4, 2
	db 5, 3

; Weather tint
; Each channel becomes min(31, (channel * multiplier + 8) / 16 + add).

ApplyMapWeatherPalettes::
; Leave the text palette unchanged.
	push af
	push bc
	push de
	push hl
	ld hl, wBGPals1
	ld c, PAL_BG_TEXT
	newfarcall ApplyWeatherTint
	ld hl, wOBPals1
	ld c, NUM_OVERWORLD_OBJ_PALETTES
	newfarcall ApplyWeatherTint
	call LoadWeatherObjectPalette
	pop hl
	pop de
	pop bc
	pop af
	ret

; For each weather tint and time of day: three 32-byte tables (red, green,
; blue) holding min(31, (channel * multiplier + 8) / 16 + add).
MACRO tint_channel_table ; multiplier, add
	FOR v, 32
		DEF tinted = ((v * (\1) + 8) >> 4) + (\2)
		IF tinted > 31
			DEF tinted = 31
		ENDC
		db tinted
	ENDR
ENDM

; red mult, red add, green mult, green add, blue mult, blue add
MACRO weather_tint
	tint_channel_table \1, \2
	tint_channel_table \3, \4
	tint_channel_table \5, \6
	ds 32 ; pad each row to 128 bytes
ENDM

; Map connection fade

SaveWeatherFadeSource::
; Save the displayed palettes before loading the connected map.
	push af
	push bc
	push de
	push hl
	call CancelRainLightning
	call GetWeatherTint
	ld [wPrevPalTintWeather], a
	ld [wPalTintWeather], a
	xor a
	ld [wWeatherFadeSteps], a
	ld [wWeatherFadeFrame], a
	ld hl, wWeatherFlags
	res WEATHER_FADE_ACTIVE_F, [hl]
	ldh a, [rSVBK]
	push af
	ld a, BANK(wBGPals2)
	ldh [rSVBK], a
	ld hl, wBGPals2
	ld de, wWeatherFadeStartPalettes
	ld bc, WEATHER_FADE_BUFFER_SIZE
	call CopyBytes
	pop af
	ldh [rSVBK], a
	pop hl
	pop de
	pop bc
	pop af
	ret

RecordMapPalsWeather::
	call GetWeatherTint
	ld [wPalTintWeather], a
	ret

MapConnWeatherFade::
; Local map setup applies the new palettes before InitMapNameSign, and calls
; this afterward. The displayed palettes already match the connected map, so
; an unchanged weather tint needs no palette copy here.
	call CancelRainLightning
	call RecordMapPalsWeather
	ld a, [wPrevPalTintWeather]
	ld b, a
	ld a, [wPalTintWeather]
	cp b
	jr nz, .fade
	jp CancelWeatherFade

.fade
	ld a, WEATHER_FADE_STEPS
	ld [wWeatherFadeSteps], a
	xor a
	ld [wWeatherFadeFrame], a
	ld hl, wWeatherFlags
	set WEATHER_FADE_ACTIVE_F, [hl]
	ldh a, [rSVBK]
	push af
	ld a, BANK(wBGPals2)
	ldh [rSVBK], a

	; Local map setup applied the connected map's palettes before this hook.
	; Restore the saved BG palettes now so the first fade tick does not
	; visibly jump back to the old weather tint.
	ld hl, wWeatherFadeStartBGPals
	ld de, wBGPals2
	ld bc, 8 palettes
	call CopyBytes

	; Keep the newly selected map sign palette steady across the fade.
	; The source table must match the target here too, or WeatherFadeStep
	; will animate the text palette from the outgoing sign colors.
	ld hl, wBGPals1 palette PAL_BG_TEXT
	ld de, wBGPals2 palette PAL_BG_TEXT
	ld bc, 1 palettes
	call CopyBytes
	ld hl, wBGPals1 palette PAL_BG_TEXT
	ld de, wWeatherFadeStartBGPals palette PAL_BG_TEXT
	ld bc, 1 palettes
	call CopyBytes

	; Apply the connected map's OBJ palettes immediately so map sprites
	; load at once instead of fading in. Only the BG palettes are lerped;
	; the fade's OBJ quarters (c = 2,3) are skipped in WeatherFadeStep.
	ld hl, wOBPals1
	ld de, wOBPals2
	ld bc, 8 palettes
	call CopyBytes
	pop af
	ldh [rSVBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	ret

CancelWeatherFade::
	call CancelRainLightning
	xor a
	ld [wWeatherFadeSteps], a
	ld [wWeatherFadeFrame], a
	ld hl, wWeatherFlags
	res WEATHER_FADE_ACTIVE_F, [hl]
	ret

WeatherFadeStep::
; Advance one of four palette quarters per frame. Only the first two
; quarters (BG palettes) are interpolated; the OBJ quarters are skipped.
	ld a, [wWeatherFlags]
	bit WEATHER_PAUSED_F, a
	ret nz
	bit WEATHER_FADE_ACTIVE_F, a
	ret z
	ld a, [wWeatherFadeSteps]
	and a
	jp z, .cancel
	push hl
	push de
	push bc
	ld b, a ; steps left (WEATHER_FADE_STEPS .. 1)

	ld a, [wWeatherFadeFrame]
	ld c, a
	inc a
	and %11
	ld [wWeatherFadeFrame], a
	; The fade covers wBGPals2's eight BG palettes in two 32-byte
	; quarters (c = 0,1). OBJ quarters (c = 2,3) still consume a frame
	; to preserve step timing, but palettes snap at fade start and need
	; no palette address math here.
	ld a, c
	cp 2
	jr nc, .skip_palette_work

	ld a, c
	swap a
	add a ; * 4 palettes (32 bytes)
	add LOW(wBGPals2)
	ld l, a
	adc HIGH(wBGPals2)
	sub l
	ld h, a

.skip_palette_work
	ld a, c
	cp %11 ; last quarter of the step?
	push af
	ldh a, [rSVBK]
	push af
	ld a, BANK(wBGPals2)
	ldh [rSVBK], a

	ld a, c
	cp 2 ; OBJ quarters are applied instantly, not faded
	jp nc, .stepped

	ld a, b
	dec a
	jp z, .last_step
	push hl
	ld a, WEATHER_FADE_STEPS
	sub b
	ld c, a
	ld b, 0
	ld hl, WeatherFadeProgress
	add hl, bc
	ld a, [hl]
	ldh [hWeatherFadeProgress], a
	pop hl

	ld c, 4 * NUM_PAL_COLORS
.color_loop
	push bc
	push hl
	ld bc, wWeatherFadeStartPalettes - wBGPals2
	add hl, bc
	ld a, [hli]
	ld e, a ; start low:  gggrrrrr
	ld d, [hl] ; start high: 0bbbbbgg
	pop hl
	push hl
	ld bc, wBGPals1 - wBGPals2
	add hl, bc
	ld a, [hli]
	ld c, a ; target low
	ld b, [hl] ; target high
	cp e
	jr nz, .lerp
	ld a, b
	cp d
	jp z, .store
.lerp

	; red
	ld a, c
	and %11111
	ld l, a
	ld a, e
	and %11111
	call LerpChannel
	push af

	; green
	ld a, b
	and %11
	add a
	add a
	add a
	ld l, a
	ld a, c
	swap a
	rrca
	and %111
	or l
	ld l, a
	ld a, d
	and %11
	add a
	add a
	add a
	ld h, a
	ld a, e
	swap a
	rrca
	and %111
	or h
	call LerpChannel
	push af

	; blue
	ld a, b
	rrca
	rrca
	and %11111
	ld l, a
	ld a, d
	rrca
	rrca
	and %11111
	call LerpChannel

	; repack
	add a
	add a
	ld d, a
	pop af ; green
	ld e, a
	rrca
	rrca
	rrca
	and %11
	or d
	ld d, a
	ld a, e
	and %111
	swap a
	add a
	ld e, a
	pop af ; red
	or e
	ld e, a

.store
	pop hl
	ld a, e
	ld [hli], a
	ld a, d
	ld [hli], a
	pop bc
	dec c
	jp nz, .color_loop
	jr .stepped

.last_step
	; Copy the target exactly on the final step.
	ld d, h
	ld e, l
	ld bc, wBGPals1 - wBGPals2
	add hl, bc
	ld bc, 4 palettes
	call CopyBytes

.stepped
	pop af
	ldh [rSVBK], a
	ld a, TRUE
	ldh [hCGBPalUpdate], a
	pop af
	jr nz, .done ; the rest of this step happens in the next frames
	ld hl, wWeatherFadeSteps
	dec [hl]
	jr nz, .done
	ld hl, wWeatherFlags
	res WEATHER_FADE_ACTIVE_F, [hl]
.done
	pop bc
	pop de
	pop hl
	ret

.cancel
	push hl
	ld hl, wWeatherFlags
	res WEATHER_FADE_ACTIVE_F, [hl]
	pop hl
	ret

WeatherFadeProgress:
for k, 1, WEATHER_FADE_STEPS
	db k * 256 / WEATHER_FADE_STEPS
endr
WeatherFadeProgressEnd:
	assert WeatherFadeProgressEnd - WeatherFadeProgress == WEATHER_FADE_STEPS - 1

LerpChannel:
; a = start channel, l = target channel
	cp l
	ret z
	ld h, a
	jr c, .up
	sub l
	call .Scale
	ld l, a
	ld a, h
	sub l
	ret
.up
	ld a, l
	sub h
	call .Scale
	add h
	ret

.Scale:
; a = (a * progress + 128) / 256
	push hl
	push de
	push bc
	ld c, a
	ldh a, [hWeatherFadeProgress]
	ld e, a
	ld d, 0
	ld hl, 128
.bits
	srl c
	jr nc, .no_add
	add hl, de
.no_add
	sla e
	rl d
	ld a, c
	and a
	jr nz, .bits
	ld a, h
	pop bc
	pop de
	pop hl
	ret



WeatherRandom:
; Cheap 16-bit xorshift (7, 9, 8) for weather particles: a few instructions
; instead of the save-backed Random, which up to 16 particles call several
; times per weather tick. Returns a. Preserves bc, de and hl.
	push hl
	ldh a, [hWeatherRandom]
	ld l, a
	ldh a, [hWeatherRandom + 1]
	ld h, a
	or l
	jr nz, .seeded
	ldh a, [rDIV]
	or 1
	ld l, a
.seeded
	ld a, h
	rra
	ld a, l
	rra
	xor h
	ld h, a
	ld a, l
	rra
	ld a, h
	rra
	xor l
	ld l, a
	xor h
	ld h, a
	ldh [hWeatherRandom + 1], a
	ld a, l
	ldh [hWeatherRandom], a
	xor h
	pop hl
	ret

WeatherRandomRange:
; Return a random number from 0 to a - 1 (a > 0). Preserves bc, de and hl.
	push bc
	ld c, a
	call WeatherRandom
.mod
	cp c
	jr c, .done
	sub c
	jr .mod
.done
	pop bc
	ret

SECTION "Weather Tint Tables", ROMX, ALIGN[8]

WeatherTintTables:
	table_width 128
; rain
	weather_tint 9, 2, 10, 1, 8, 4 ; morn
	weather_tint 10, 2, 10, 1, 9, 3 ; day
	weather_tint 10, 1, 10, 1, 9, 1 ; nite
	weather_tint 8, 2, 11, 0, 9, 3 ; eve
; snow
	weather_tint 12, 2, 12, 3, 12, 6 ; morn
	weather_tint 12, 2, 12, 3, 12, 6 ; day
	weather_tint 11, 1, 11, 1, 11, 3 ; nite
	weather_tint 12, 2, 12, 2, 12, 4 ; eve
; sandstorm
	weather_tint 11, 7, 10, 5,  8, 1 ; morn
	weather_tint 11, 7, 10, 5,  8, 1 ; day
	weather_tint 10, 3, 9, 2, 8, 0 ; nite
	weather_tint 11, 6, 10, 4,  8, 1 ; eve
; sun
	weather_tint 16, 2, 16, 2, 16, 1 ; morn
	weather_tint 16, 2, 16, 2, 16, 2 ; day
	weather_tint 16, 1, 16, 1, 16, 1 ; nite
	weather_tint 16, 2, 16, 1, 16, 0 ; eve
	assert_table_length (NUM_WEATHER_TINTS - 1) * NUM_DAYTIMES

; Read tint entries from the current ROM bank.
ApplyWeatherTint::
; hl = first palette, c = number of palettes
; Tints each color through precomputed per-channel tables (WeatherTintTables):
; this runs for every color of 15 palettes whenever map palettes are
; rebuilt (e.g. crossing into a connected map), so it has to be quick.
	push af
	push bc
	push de
	push hl
	ldh a, [rSVBK]
	push af

	ld a, BANK(wFieldWeather)
	ldh [rSVBK], a
	newfarcall GetWeatherTint
	jr z, .done
	; Table rows are 128 bytes (96 used), 128-byte aligned, so a row's address
	; is d = HIGH(WeatherTintTables) + row / 2, e = (row & 1) * $80, and
	; any entry in the row is just h = d, l = e | offset (no carry).
	dec a
	add a
	add a ; * NUM_DAYTIMES
	ld b, a
	ld a, [wTimeOfDayPal]
	maskbits NUM_DAYTIMES
	add b ; row
	srl a
	ld e, 0
	rr e ; (row & 1) * $80
	add HIGH(WeatherTintTables)
	ld d, a

	ld a, BANK(wBGPals1)
	ldh [rSVBK], a
	ld a, c
	add a
	add a ; 4 colors per palette
	ldh [hProduct + 2], a
.color_loop
	ld a, [hli]
	ld b, a ; b = low byte: gggrrrrr
	ld a, [hld]
	ld c, a ; c = high byte: 0bbbbbgg
	push hl
	ld h, d

	; red
	ld a, b
	and %11111
	or e
	ld l, a
	ld a, [hl]
	ldh [hProduct], a

	; green
	ld a, c
	and %11
	add a
	add a
	add a
	ld l, a
	ld a, b
	swap a
	rrca
	and %111
	or l
	add 32
	or e
	ld l, a
	ld a, [hl]
	ldh [hProduct + 1], a

	; blue
	ld a, c
	rrca
	rrca
	and %11111
	add 64
	or e
	ld l, a
	ld a, [hl]

	; high byte: 0bbbbbgg
	add a
	add a
	ld c, a
	ldh a, [hProduct + 1]
	ld b, a
	rrca
	rrca
	rrca
	and %11
	or c
	ld c, a
	; low byte: gggrrrrr
	ld a, b
	and %111
	swap a
	add a
	ld b, a
	ldh a, [hProduct]
	or b

	pop hl
	ld [hli], a
	ld a, c
	ld [hli], a
	ldh a, [hProduct + 2]
	dec a
	ldh [hProduct + 2], a
	jr nz, .color_loop

.done
	pop af
	ldh [rSVBK], a
	pop hl
	pop de
	pop bc
	pop af
	ret

SECTION "Overworld Weather GFX", ROMX, ALIGN[4]

RainGFX: INCBIN "gfx/overworld/rain_splash.2bpp"
RainGFXEnd:
	assert RainGFXEnd - RainGFX == 2 tiles
SnowGFX: INCBIN "gfx/overworld/snow.2bpp"
SnowGFXEnd:
	assert SnowGFXEnd - SnowGFX == 1 tiles
; The source PNG contains a second unused tile; the renderer uses the first.
SandGFX: INCBIN "gfx/overworld/sand.2bpp", 0, 1 tiles
SandGFXEnd:
	assert SandGFXEnd - SandGFX == 1 tiles
CherryBlossomGFX: INCBIN "gfx/overworld/cherry_blossom.2bpp"
CherryBlossomGFXEnd:
	assert CherryBlossomGFXEnd - CherryBlossomGFX == 1 tiles
	assert BANK(RainGFX) == BANK(SnowGFX) && BANK(RainGFX) == BANK(SandGFX) && BANK(RainGFX) == BANK(CherryBlossomGFX)
