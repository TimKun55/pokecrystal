GetBridgeCollision::
; Get what the bridge collision a stands for, which differs for walking and surfing.
	sub HI_NYBBLE_BRIDGES
	add a
	ld c, a
	ld a, [wPlayerState]
	cp PLAYER_SURF
	jr z, .surfing
	cp PLAYER_SURF_PIKA
	jr nz, .walking
.surfing
	inc c
.walking
	ld b, 0
	ld hl, BridgeCollisions
	add hl, bc
	ld a, [hl]
	ret

INCLUDE "data/collision/bridge_collisions.asm"

RedrawBridges::
; Update the bridges on the screen after getting on or off the water.
	ld a, [wMapTileset]
	cp TILESET_JOHTO_7
	ret nz
	call UpdateBridges
	xor a
	ldh [hBGMapMode], a
	call LoadOverworldTilemapAndAttrmapPals
	farjp HDMATransferTilemapAndAttrmap_Overworld

; The copy of a bridge tile for surfing has this bit set.
DEF BRIDGE_TILE_SURF_F EQU 2

UpdateBridges:
; Draw bridges over the player when surfing, and under them otherwise.
	ld a, [wMapTileset]
	cp TILESET_JOHTO_7
	ret nz

	ld c, BG_PRIO
	ld a, [wPlayerState]
	cp PLAYER_SURF
	jr z, .got_attributes
	cp PLAYER_SURF_PIKA
	jr z, .got_attributes
	ld c, 0
.got_attributes

	ldh a, [rSVBK]
	push af
	assert LOW(wDecompressedMetatiles) == 0
	assert wDecompressedMetatiles == wDecompressedAttributes
	ld hl, BridgeBlocks
.block
	ld a, [hli]
	cp -1
	jr z, .done
; de = wDecompressedMetatiles + a * 16, the same address as in wDecompressedAttributes
	swap a
	ld e, a
	and $f
	add HIGH(wDecompressedMetatiles)
	ld d, a
	ld a, e
	and $f0
	ld e, a
.half
	ld b, [hl]
	inc hl
.tile
	sla b
	jr nc, .next
	ld a, BANK(wDecompressedMetatiles)
	ldh [rSVBK], a
	ld a, [de]
	res BRIDGE_TILE_SURF_F, a
	bit B_BG_PRIO, c
	jr z, .got_tile
	set BRIDGE_TILE_SURF_F, a
.got_tile
	ld [de], a
	ld a, BANK(wDecompressedAttributes)
	ldh [rSVBK], a
	ld a, [de]
	res B_BG_PRIO, a
	or c
	ld [de], a
.next
	inc e
	ld a, e
	and %111
	jr nz, .tile
	bit 3, e
	jr nz, .half
	jr .block

.done
	pop af
	ldh [rSVBK], a
	ret

INCLUDE "data/tilesets/bridge_blocks.asm"
