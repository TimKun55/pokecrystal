ClearSavedObjPals::
	xor a
	ld [wUsedObjectPals], a
	ld hl, wLoadedObjPal0
	ld bc, wNeededPalIndex - wLoadedObjPal0
	ld a, -1
	jp ByteFill

DisableDynPalUpdates::
	ld hl, wPalFlags
	set DISABLE_DYN_PAL_F, [hl]
	ret

EnableDynPalUpdatesNoApply::
	push hl
	ld hl, wPalFlags
	set NO_DYN_PAL_APPLY_F, [hl]
	res DISABLE_DYN_PAL_F, [hl]
	pop hl
	jr CheckForUsedObjPals

EnableDynPalUpdates::
	ld hl, wPalFlags
	res DISABLE_DYN_PAL_F, [hl]
	; fallthrough to manually run CheckForUsedObjPals

CheckForUsedObjPals::
	push hl
	push de
	push bc
	push af

	ld hl, wPalFlags
	bit DISABLE_DYN_PAL_F, [hl]
	jp nz, PopAFBCDEHL

	; reset all wUsedObjectPals bits
	xor a
	ld [wUsedObjectPals], a

	; Reserve the weather's object palette slot so the allocator
	; never hands it out.
	ld a, [wWeatherPalSlot]
	cp NUM_OVERWORLD_OBJ_PALETTES
	jr nc, .no_weather_pal
	ld b, a
	inc b
	ld a, 1
.weather_shift
	dec b
	jr z, .weather_mask_done
	add a, a
	jr .weather_shift
.weather_mask_done
	ld [wUsedObjectPals], a
	ld a, [wWeatherPalSlot]
	ld c, a
	ld b, 0
	ld hl, wLoadedObjPal0
	add hl, bc
	ld [hl], -1
.no_weather_pal

	call HoldRoute34Pals

	; Scan for active objects first and mark those pals still in use.
	ld hl, wPalFlags
	set SCAN_OBJECTS_FIRST_F, [hl]
	call ScanObjectStructPals

	; Scan for active objects that still need pals loaded
	ld hl, wPalFlags
	res SCAN_OBJECTS_FIRST_F, [hl]
	call ScanObjectStructPals
	call AllocateFollowerPalette

	; If this flag was set, it's time to reset it
	ld hl, wPalFlags
	res NO_DYN_PAL_APPLY_F, [hl]
	jp PopAFBCDEHL

; Give map objects and weather first choice, and never evict an NPC to
; draw the follower. It stays hidden while every slot is taken.
; Use the same slot whenever it's free: OAM refers to the old one until the
; next sprite update, so moving would flash the wrong colors.
AllocateFollowerPalette:
	xor a
	ld [wHeldObjectPals], a
	ld a, [wFollowerSpecies]
	and a
	ret z
	ld a, [wPlayerState]
	and a
	ret nz
	ld a, [wUsedObjectPals]
	inc a
	jr z, .no_slot_free
	; Hold every other slot, so MarkUsedPal tries the preferred one first.
	ld a, ~(1 << FOLLOWER_PAL_SLOT) & $ff
	ld [wHeldObjectPals], a
	ld a, PAL_OW_FOLLOWER
	ld [wNeededPalIndex], a
	call MarkUsedPal
	ld [wFollowerPalette], a
	; Now hold only the follower's slot, so map objects avoid it.
	ld c, a
	inc c
	ld a, 1
.shift
	dec c
	jr z, .got_bit
	add a
	jr .shift
.got_bit
	ld [wHeldObjectPals], a
	; Is the follower showing an emote? It keeps the player's palette if
	; every slot is used. It can borrow an off-screen Day Care mon's slot.
	ld a, [wFollowerEmote]
	and a
	ret z
	call HoldRoute34Pals
	ld a, [wUsedObjectPals]
	inc a
	ret z
	ld a, PAL_OW_EMOTE_BLACK
	ld [wNeededPalIndex], a
	call MarkUsedPal
	inc a
	ld [wFollowerEmote], a
	ret
.no_slot_free
	dec a
	ld [wFollowerPalette], a
	ret

; Reload the follower's slot after its ball starts or ends, so it shows the
; Poke Ball or the species colours. Change nothing if another sprite has it.
RefreshFollowerPal::
	ld a, [wFollowerPalette]
	cp NUM_OVERWORLD_OBJ_PALETTES
	ret nc
	ld c, a
	ld b, 0
	ld hl, wLoadedObjPal0
	add hl, bc
	ld a, [hl]
	cp PAL_OW_FOLLOWER
	ret nz
	ld a, [wPalFlags]
	bit DISABLE_DYN_PAL_F, a
	jr z, .load
	; Load it when updates resume.
	ld [hl], -1
	ret
.load
	ld a, PAL_OW_FOLLOWER
	ld [wNeededPalIndex], a
	ld a, c
	ld hl, wOBPals1
	ld bc, 1 palettes
	call AddNTimes
	ld d, h
	ld e, l
	jp CopySpritePal

; On Route 34, use the Day Care mons' slots only when the others are taken, and
; the weather's last of all, in case it starts to rain. The mons reload their
; colors if something borrowed their slots.
HoldRoute34Pals:
	ld hl, wHeldObjectPals
	ld a, [wMapGroup]
	cp GROUP_ROUTE_34
	ret nz
	ld a, [wMapNumber]
	cp MAP_ROUTE_34
	ret nz
	ld a, [hl]
	or DAY_CARE_PAL_SLOTS | 1 << PREFERRED_WEATHER_PAL_SLOT
	ld [hl], a
	ret

ScanObjectStructPals:
	ld de, wObjectStructs
	ld b, NUM_OBJECT_STRUCTS

.loop
	; Check if the object has a sprite
	ld hl, OBJECT_SPRITE
	add hl, de
	ld a, [hl]
	and a
	jr z, .skip

	; Day Care mons use fixed palette slots (loaded by color.asm);
	; exclude them from dynamic palette management.
	ld hl, OBJECT_SPRITE
	add hl, de
	ld a, [hl]
	cp SPRITE_DAY_CARE_MON_1
	jr z, .daycare_skip
	cp SPRITE_DAY_CARE_MON_2
	jr z, .daycare_skip

	; Look up the object's requested color palette
	ld hl, OBJECT_PAL_INDEX
	add hl, de
	ld a, [hl]
	ld [wNeededPalIndex], a

	; Mark the palette in use and/or load the palette
	call MarkUsedPal
	; Then load the return into OBJECT_PALETTE, which corresponds
	; to OBJ 0 - OBJ 7
	and PALETTE_MASK
	ld c, a
	ld hl, OBJECT_PALETTE
	add hl, de
	ld a, [hl]
	and ~PALETTE_MASK
	or c
	ld [hl], a

	jr .skip

.daycare_skip
	; Day Care mons use fixed palette slots; force OBJECT_PALETTE to the
	; fixed slot (independent of stale save data) and mark it as used.
	ld hl, OBJECT_SPRITE
	add hl, de
	ld a, [hl]
	cp SPRITE_DAY_CARE_MON_1
	ld a, DAY_CARE_MON_1_PAL_SLOT
	jr z, .slot1
	ld a, DAY_CARE_MON_2_PAL_SLOT
.slot1
	ld c, a ; b is the object counter
	ld hl, OBJECT_PALETTE
	add hl, de
	ld a, [hl]
	and ~PALETTE_MASK
	or c
	ld [hl], a
	; Did something borrow the slot while the mon was off screen? Take it back.
	; The second scan finds the borrower another slot.
	push bc
	push de
	ld b, 0
	ld hl, wLoadedObjPal0
	add hl, bc
	ld a, [hl]
	inc a
	ld [hl], -1
	call nz, ReloadDayCareMonPal
	pop de
	pop bc
	; mark as used
	inc c
	ld hl, wUsedObjectPals
	ld a, 1
.used_loop
	dec c
	jr z, .found_used
	rla
	jr .used_loop
.found_used
	or [hl]
	ld [hl], a

.skip
	dec b
	ret z

	ld hl, OBJECT_LENGTH
	add hl, de
	ld d, h
	ld e, l
	jr .loop

MarkUsedPal:
	push hl
	push de
	push bc

	; Check if pal is already loaded
	lb bc, 8, 0
	ld hl, wLoadedObjPal0
.loaded_loop
	cp [hl]
	jr z, .mark_in_use
	inc hl
	inc c
	dec b
	jr nz, .loaded_loop

	; If this is the first pass, we do not want to 
	; load any pals yet, just mark the still active pals
	ld hl, wPalFlags
	bit SCAN_OBJECTS_FIRST_F, [hl]
	jr nz, .done

	ld b, a
	push bc

	; Pal is not already loaded, find a empty pal slot
	; Only take a held slot when there are no others
	ld a, [wUsedObjectPals]
	ld e, a
	ld hl, wHeldObjectPals
	or [hl]
	cp $ff
	jr z, .search
	ld e, a
.search
	lb bc, 0, 8
	ld d, 1
.search_again
	ld a, d
	and e
	jr z, .found_empty
	ld a, d
	rla
	ld d, a
	inc b
	dec c
	jr nz, .search_again
.found_empty
	ld a, b
	pop bc

	; Save and remember what pal is loaded where
	ld c, a
	ld a, b
	ld b, 0
	ld hl, wLoadedObjPal0
	add hl, bc
	ld [hl], a

	; Copy the needed pal
	push bc
	ld a, c
	ld bc, 1 palettes
	ld hl, wOBPals1
	call AddNTimes
	ld d, h
	ld e, l
	call CopySpritePal
	pop bc

	; Set the corresponding bit in wUsedObjectPals
	; A set bit corresponds to a used pal slot
.mark_in_use
	push bc
	ld hl, wUsedObjectPals
	inc c
	ld a, 1
.used_loop
	dec c
	jr z, .found_used
	rla
	jr .used_loop
.found_used
	or [hl]
	ld [hl], a
	pop bc
	ld a, c

.done
	jp PopBCDEHL
