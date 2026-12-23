Fish:
; Using a fishing rod.
; Fish for monsters with rod e in encounter group d.
; Return monster d at level e, or item e with d = 0, or de = 0 for nothing.

	push af
	push bc
	push hl

	ld b, e
	call GetFishGroupIndex

	ld hl, FishGroups
rept FISHGROUP_DATA_LENGTH
	add hl, de
endr
	call .Fish

	pop hl
	pop bc
	pop af
	ret

.Fish:
; Fish for monsters with rod b from encounter data in FishGroup at hl.
; Return monster d at level e.

	call Random
	cp [hl]
	jr nc, .no_bite

	; Get encounter data by rod:
	; 0: Old
	; 1: Good
	; 2: Super
	inc hl
	ld e, b
	ld d, 0
	add hl, de
	add hl, de
	ld a, [hli]
	ld h, [hl]
	ld l, a

	; Compare the encounter chance to select a Pokemon.
	call Random
.loop
	cp [hl]
	jr z, .ok
	jr c, .ok
	inc hl
	inc hl
	inc hl
	inc hl
	jr .loop
.ok
	inc hl

	; Species 0 reads from a time-based encounter table.
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	or e
	call z, .TimeEncounter

	push hl
	ld h, d
	ld l, e
	get_species_id
	pop hl
	ld d, a
	ld e, [hl]
	ret

.no_bite
	; A roll between the bite chance and the item chance hooks an item.
	ld e, FISHGROUP_ITEM_CHANCE ; d = 0 from GetFishGroupIndex
	add hl, de
	cp [hl]
	jr nc, .nothing

	; Each rod hooks its own item, or sometimes its rarer one.
	ld a, b
	ld e, a
	add a
	add e ; FishItems entries are 3 bytes
	ld e, a ; d = 0 from FISHGROUP_ITEM_CHANCE
	ld hl, FishItems
	add hl, de
	call Random
	cp [hl] ; rare item chance
	inc hl
	jr c, .got_item
	inc hl
.got_item
	ld e, [hl]
	ret

.nothing
	ld e, d ; de = 0
	ret

.TimeEncounter:
	; The level byte is repurposed as the index for the new table.
	ld e, [hl]
	ld d, 0
	ld hl, TimeFishGroups
rept 6
	add hl, de
endr

	ld a, [wTimeOfDay]
	maskbits NUM_DAYTIMES
	cp NITE_F
	jr c, .time_species
	inc hl
	inc hl
	inc hl

.time_species
	ld a, [hli]
	ld e, a
	ld a, [hli]
	ld d, a
	ret

GetFishGroupIndex:
; Return the index of fishgroup d in de.

	ld a, d
	cp FISHGROUP_QWILFISH
	jr z, .qwilfish
	cp FISHGROUP_REMORAID
	jr z, .remoraid

.done
	dec d
	ld e, d
	ld d, 0
	ret

.qwilfish
	ld a, [wFishingSwarmFlag]
	cp FISHSWARM_QWILFISH
	jr nz, .done
	ld d, FISHGROUP_QWILFISH_SWARM
	jr .done

.remoraid
	ld a, [wFishingSwarmFlag]
	cp FISHSWARM_REMORAID
	jr nz, .done
	ld d, FISHGROUP_REMORAID_SWARM
	jr .done

INCLUDE "data/wild/fish.asm"

INCLUDE "data/items/fish_items.asm"
