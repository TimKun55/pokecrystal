_HandlePlayerStep::
	ld a, [wPlayerStepFlags]
	add a, a
	jr c, .update_overworld_map ; starting step
	add a, a
	jr c, .update_player_coords ; finishing step
	add a, a
	jr c, .finish ; ongoing step
	ret

.update_overworld_map
	ld a, [wPlayerStepFlags]
	ld b, 4
	bit PLAYERSTEP_STAIRS_END_F, a
	jr nz, .got_count ; already loaded by the first tile of the stairs
	and PLAYERSTEP_STAIRS_MASK
	jr z, .update_map
	ld b, 9 ; also run the stairs updates in HandlePlayerStep
.update_map
	push bc
	call UpdateOverworldMap
	pop bc
.got_count
	ld a, b
	ld [wHandlePlayerStep], a
	jr .finish

.update_player_coords
	call UpdatePlayerCoords
.finish
	call HandlePlayerStep
	ld a, [wPlayerStepVectorX]
	ld d, a
	ld a, [wPlayerStepVectorY]
	ld e, a
	ld a, [wPlayerBGMapOffsetX]
	sub d
	ld [wPlayerBGMapOffsetX], a
	ld a, [wPlayerBGMapOffsetY]
	sub e
	ld [wPlayerBGMapOffsetY], a
	ret

ScrollScreen::
	ld a, [wPlayerStepVectorX]
	ld d, a
	ld a, [wPlayerStepVectorY]
	ld e, a
	ldh a, [hSCX]
	add d
	ldh [hSCX], a
	ldh a, [hSCY]
	add e
	ldh [hSCY], a
	ret

HandlePlayerStep:
	ld hl, wHandlePlayerStep
	ld a, [hl]
	and a
	ret z
	dec [hl]
	jp z, GetMovementPermissions
	sub 2
	jp z, BufferScreen
	sub 3
	ret c
	cp 4
	ret z

; The camera moves diagonally on stairs, over two columns and a row. The
; first column was loaded when the step started. Load the row in two parts
; and then the second column, one per frame. Each is loaded from a map
; position where it spans the whole area that will be visible.
	ld b, a
	ldh a, [hBGMapUpdate]
	and a
	jr z, .ready
	inc [hl] ; the last one has not been copied yet, so try again next frame
	ret
.ready
	ld a, b
	and a
	jp z, LoadOverworldTilemap
	dec a
	jr z, .column
	dec a
	jr z, .second_row
; One back across, and one up or down.
	ld a, [wPlayerStepDirection]
	xor 1 ; opposite direction
	call ScrollOverworldMap
	call GetStairsYDirection
	call ScrollOverworldMap
	jr .load_row
.second_row
; Two across, to the landing.
	ld a, [wPlayerStepDirection]
	call ScrollOverworldMap
	ld a, [wPlayerStepDirection]
	call ScrollOverworldMap
.load_row
	call LoadOverworldTilemap
	call GetStairsYDirection
	jr LoadMapEdge
.column
; Load it from the row that the stairs started on, then return.
	call GetStairsYDirection
	xor 1 ; opposite direction
	call ScrollOverworldMap
	call LoadOverworldTilemap
	ld a, [wPlayerStepDirection]
	call LoadMapEdge
	call GetStairsYDirection
	jr ScrollOverworldMap

GetStairsYDirection:
	ld a, [wPlayerStepFlags]
	and PLAYERSTEP_STAIRS_UP
	assert PLAYERSTEP_STAIRS_UP == UP << 1 && DOWN == 0
	rrca
	ret

UpdatePlayerCoords:
	ld hl, wPlayerStepFlags
	bit PLAYERSTEP_STAIRS_END_F, [hl]
	jr z, .one_direction
	call GetStairsYDirection
	call .update
.one_direction
	ld a, [wPlayerStepDirection]
.update
	ld hl, wYCoord
	cp LEFT
	jr c, .got_coord
	ld hl, wXCoord
.got_coord
	assert DOWN == 0 && UP == 1 && LEFT == 2 && RIGHT == 3
	and a
	jr z, .increase
	cp RIGHT
	jr z, .increase
	dec [hl]
	ret
.increase
	inc [hl]
	ret

UpdateOverworldMap:
	ld a, [wPlayerStepDirection]
	call ScrollOverworldMap
	call LoadOverworldTilemap
	ld a, [wPlayerStepDirection]
	; fallthrough

LoadMapEdge:
; Load the edge of the map in direction a.
	and a
	jp z, ScrollMapDown
	dec a
	jp z, ScrollMapUp
	dec a
	jp z, ScrollMapLeft
	jmp ScrollMapRight

ScrollOverworldMap:
; Move the map position one tile in direction a.
	and a
	jr z, .ScrollOverworldMapDown
	dec a
	jr z, .ScrollOverworldMapUp
	dec a
	jr z, .ScrollOverworldMapLeft
	jmp .ScrollOverworldMapRight

.ScrollOverworldMapDown:
	ld a, [wBGMapAnchor]
	add 2 * TILEMAP_WIDTH
	ld [wBGMapAnchor], a
	jr nc, .not_overflowed
	ld a, [wBGMapAnchor + 1]
	inc a
	and %11
	or HIGH(vTilemap0)
	ld [wBGMapAnchor + 1], a
.not_overflowed
	ld hl, wPlayerMetatileY
	inc [hl]
	ld a, [hl]
	cp 2 ; was 1
	jr nz, .done_down
	ld [hl], 0
	call .ScrollMapDataDown
.done_down
	ret

.ScrollMapDataDown:
	ld hl, wOverworldMapAnchor
	ld a, [wMapWidth]
	add 3 * 2 ; surrounding tiles
	add [hl]
	ld [hli], a
	ret nc
	inc [hl]
	ret

.ScrollOverworldMapUp:
	ld a, [wBGMapAnchor]
	sub 2 * TILEMAP_WIDTH
	ld [wBGMapAnchor], a
	jr nc, .not_underflowed
	ld a, [wBGMapAnchor + 1]
	dec a
	and %11
	or HIGH(vTilemap0)
	ld [wBGMapAnchor + 1], a
.not_underflowed
	ld hl, wPlayerMetatileY
	dec [hl]
	ld a, [hl]
	cp -1 ; was 0
	jr nz, .done_up
	ld [hl], $1
	call .ScrollMapDataUp
.done_up
	ret

.ScrollMapDataUp:
	ld hl, wOverworldMapAnchor
	ld a, [wMapWidth]
	add 3 * 2 ; surrounding tiles
	ld b, a
	ld a, [hl]
	sub b
	ld [hli], a
	ret nc
	dec [hl]
	ret

.ScrollOverworldMapLeft:
	ld a, [wBGMapAnchor]
	ld e, a
	and $e0
	ld d, a
	ld a, e
	sub $2
	and $1f
	or d
	ld [wBGMapAnchor], a
	ld hl, wPlayerMetatileX
	dec [hl]
	ld a, [hl]
	cp -1
	jr nz, .done_left
	ld [hl], 1
	call .ScrollMapDataLeft
.done_left
	ret

.ScrollMapDataLeft:
	ld hl, wOverworldMapAnchor
	ld a, [hl]
	sub 1
	ld [hli], a
	ret nc
	dec [hl]
	ret

.ScrollOverworldMapRight:
	ld a, [wBGMapAnchor]
	ld e, a
	and $e0
	ld d, a
	ld a, e
	add $2
	and $1f
	or d
	ld [wBGMapAnchor], a
	ld hl, wPlayerMetatileX
	inc [hl]
	ld a, [hl]
	cp 2
	jr nz, .done_right
	ld [hl], 0
	call .ScrollMapDataRight
.done_right
	ret

.ScrollMapDataRight:
	ld hl, wOverworldMapAnchor
	ld a, [hl]
	add 1
	ld [hli], a
	ret nc
	inc [hl]
	ret
