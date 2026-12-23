; Keep the trailing Pokémon independent of map object IDs, NPC follow
; scripts and saved object structs. VRAM bank 0 starts with the last
; three NPC graphics slots. The weather tiles live above this range.
DEF FOLLOWER_TILE EQU (NUM_OBJECT_STRUCTS - FIRST_VRAM1_OBJECT_STRUCT) * 12
DEF FOLLOWER_BALL_TILE EQU FOLLOWER_TILE + 24
DEF FOLLOWER_OUTLINE_TILE EQU FOLLOWER_BALL_TILE + 12
assert FOLLOWER_OUTLINE_TILE + 24 <= OVERWORLD_WEATHER_TILE
; VRAM bank 1 tiles that emotes and the jump shadow are loaded to (see
; data/sprites/emotes.asm).
DEF FOLLOWER_EMOTE_TILE EQU $f8
DEF FOLLOWER_SHADOW_TILE EQU $fc
DEF FOLLOWER_BUFFER EQUS "wDecompressScratch + 2 * BG_MAP_WIDTH * BG_MAP_HEIGHT"
DEF FOLLOWER_MASK_BUFFER EQUS "FOLLOWER_BUFFER + 24 tiles"

InitPartyFollower::
	ldh a, [hMapEntryMethod]
	cp MAPSETUP_CONNECTION
	ret z
	cp MAPSETUP_RELOADMAP
	ret z
	cp MAPSETUP_SUBMENU
	ret z
	xor a
	ld hl, wPartyFollower
	ld bc, wPartyFollowerEnd - wPartyFollower
	call ByteFill
	ldh a, [hMapEntryMethod]
	cp MAPSETUP_FLY
	jr z, .in_ball
	cp MAPSETUP_FALL
	ret nz
.in_ball
	ld a, 1
	ld [wFollowerInBall], a
	ret

; Return the selected conscious non-Egg in a and its party struct in de.
; Set z if none, nz if found.
; No automatic fallback to another party member.
FindPartyFollower::
	ld a, [wSelectedFollower]
	and a
	ret z
	dec a
	ld hl, wPartyCount
	cp [hl]
	jr nc, .none
	ld c, a
	ld b, 0
	ld hl, wPartySpecies
	add hl, bc
	ld a, [hl]
	dec a
	cp MAX_SPECIES_ID
	jr nc, .none
	ld a, c
	ld hl, wPartyMon1
	ld bc, PARTYMON_STRUCT_LENGTH
	call AddNTimes
	ld d, h
	ld e, l
	ld bc, MON_HP
	add hl, bc
	ld a, [hli]
	or [hl]
	jr z, .none
	ld a, [de]
	and a
	ret
.none
	xor a
	ret

; Map graphics and menu returns can both replace the object tiles.
LoadPartyFollower::
	call FindPartyFollower
	ld [wFollowerSpecies], a
	and a
	jp z, HidePartyFollower
	push de
	ld hl, MON_DVS
	add hl, de
	ld b, h
	ld c, l
	newfarcall GetMonNormalOrShinyPalettePointer ; a = species
	ld de, wFollowerColors
	ld bc, 2 * COLOR_SIZE
	call CopyBytes
	pop de
; Force PAL_OW_FOLLOWER to be rebuilt in case the species changed.
	ld hl, wLoadedObjPal0
	ld b, NUM_OVERWORLD_OBJ_PALETTES
.invalidate_pal
	ld a, [hl]
	cp PAL_OW_FOLLOWER
	jr nz, .next_pal
	ld [hl], -1
.next_pal
	inc hl
	dec b
	jr nz, .invalidate_pal

	ld a, [wFollowerSpecies]
	cp_species UNOWN
	jr nz, .normal
	ld hl, MON_FORM
	add hl, de
	ld a, [hl]
	and FORM_MASK
	dec a ; forms are 1-based
	cp NUM_UNOWN
	jr c, .letter
	xor a
.letter
	ld e, a
	ld d, 0
	ld hl, UnownFollowerGraphics
	jr .lookup
.normal
	get_species_index
	ld d, h
	ld e, l
	ld hl, FollowerGraphics - 3
.lookup
	add hl, de
	add hl, de
	add hl, de
	ldh a, [rVBK]
	push af
	xor a
	ldh [rVBK], a
	ldh a, [rWBK]
	push af
	ld a, BANK(wDecompressScratch)
	ldh [rWBK], a
	ld a, [hli]
	ld b, a
	ld a, [hli]
	ld h, [hl]
	ld l, a
	ld a, b
	ld de, FOLLOWER_BUFFER ; the mask follows in FOLLOWER_MASK_BUFFER
	call FarDecompress
	call SplitFollowerOutline
	ld de, FOLLOWER_MASK_BUFFER
	ld hl, vTiles0 tile FOLLOWER_OUTLINE_TILE
	lb bc, BANK(LoadPartyFollower), 24
	call Get2bpp
	ld de, FOLLOWER_BUFFER
	ld hl, vTiles0 tile FOLLOWER_TILE
	lb bc, BANK(LoadPartyFollower), 24
	call Get2bpp
	pop af
	ldh [rWBK], a
	ld de, .Ball
	ld hl, vTiles0 tile FOLLOWER_BALL_TILE
	lb bc, BANK(LoadPartyFollower), 12
	call Get2bpp
	pop af
	ldh [rVBK], a
	farjp CheckForUsedObjPals

	align 4
.Ball:
	INCBIN "gfx/followers/ball.2bpp"

; A follower has four colours: white, light, dark and black. Black
; is moved to an outline layer, which is drawn with the player's palette.
; The rest become colours 1-3 of the follower's own palette.
; Input: FOLLOWER_BUFFER has the sprite (light, dark, black), and
; FOLLOWER_MASK_BUFFER its mask, which is white where the sprite is clear.
; Output: FOLLOWER_BUFFER has the white, light and dark pixels, and
; FOLLOWER_MASK_BUFFER the outline.
SplitFollowerOutline:
	ld hl, FOLLOWER_BUFFER
	ld de, FOLLOWER_MASK_BUFFER
.loop
	ld a, [de]
	ld b, a
	inc de
	ld a, [de]
	or b
	ld b, a ; mask
	dec de
	ld a, [hli]
	ld c, a ; sprite low plane
	ld a, [hl] ; sprite high plane
	or b
	ld b, a
	ld a, c
	cpl
	and b
	ld b, a ; white or dark
	ld a, [hl]
	and c ; black
	ld [de], a
	inc de
	ld [de], a
	inc de
	ld a, [hl]
	xor c ; light or dark
	ld [hld], a
	ld a, b
	ld [hli], a
	inc hl
	ld a, l
	cp LOW(FOLLOWER_MASK_BUFFER)
	jr nz, .loop
	ld a, h
	cp HIGH(FOLLOWER_MASK_BUFFER)
	jr nz, .loop
	ret

HidePartyFollower::
	ld a, [wFollowerBallTimer]
	push af
	xor a
	ld hl, wFollowerBallTimer
	ld bc, wPartyFollowerEnd - wFollowerBallTimer
	call ByteFill
	pop af
	and a
	ret z
	farjp RefreshFollowerPal

; Advance once per overworld tick, never during extra menu redraws.
StepPartyFollower::
	ld a, [wPlayerState]
	cp PLAYER_BIKE
	jp z, .bike
	cp PLAYER_SURF
	ret z
	cp PLAYER_SURF_PIKA
	ret z
	ld hl, wFollowerBallTimer
	ld a, [hl]
	and a
	jr z, .ball_done
	dec [hl]
	jr nz, .ball_done
	ld a, [wFollowerVisible]
	and a
	call z, HidePartyFollower
	farcall RefreshFollowerPal
.ball_done
	ld a, [wFollowerStowed]
	and a
	jr z, .step
	cp FOLLOWER_STOWED_SCRIPT
	ret nz
; Keep a closing ball in place if the player moves.
	ld a, [wFollowerBallTimer]
	and a
	call nz, HoldFollowerPosition
	ld a, [wScriptMode]
	and a ; SCRIPT_OFF?
	ret nz
	ld a, [wObjectFollow_Leader]
	and a ; still leading an NPC?
	ret z
; Come out of the ball on the tile the player next vacates.
	xor a ; FOLLOWER_OUT
	ld [wFollowerStowed], a
	inc a
	ld [wFollowerInBall], a
.step
	ld a, [wFollowerTrailActive]
	and a
	jp nz, StepFollowerTrail
	ld a, [wPlayerStepFlags]
	bit PLAYERSTEP_CONTINUE_F, a
	jp z, .stationary
	bit PLAYERSTEP_START_F, a
	call nz, .start
	ld a, [wFollowerVisible]
	and a
	ret z

	ld a, [wPlayerStepFlags]
	bit PLAYERSTEP_START_F, a
	jr z, .move
	ld a, [wFollowerDistance]
	cp FOLLOWER_JUMPING
	jr z, .jump
	cp FOLLOWER_BEHIND
	jr nz, .move
; A script moving the player back onto the follower recalls it.
	ld a, [wScriptMode]
	and a ; SCRIPT_OFF?
	jr z, .move
	ld a, [wFollowerDirection]
	xor 1 ; opposite direction
	ld hl, wPlayerStepDirection
	cp [hl]
	jr nz, .move
	jmp .ball_for_script
.jump
	call StartFollowerJump
	jp StepFollowerTrail.player_stop
.move
; Move toward the player's previous tile at the player's pixel speed.
; During the second half of a ledge jump stay on the takeoff tile.
	ld a, [wPlayerStepVectorX]
	ld b, a
	ld hl, wFollowerOffsetX
	ld a, [hl]
	sub b
	ld [hli], a
	ld a, [wPlayerStepVectorY]
	ld c, a
	ld a, [hl]
	sub c
	ld [hl], a
	ld a, b
	or c
	bit 7, a
	jr z, .positive
	cpl
	inc a
.positive
	ld b, a
	ld hl, wFollowerProgress
	add [hl]
	ld [hl], a
	ld a, [wFollowerDistance]
	and a
	call nz, .move_axis
	ld a, [wPlayerStepFlags]
	bit PLAYERSTEP_STOP_F, a
	ret z
	xor a
	ld [wFollowerProgress], a
	ld a, [wPlayerStepDirection]
	ld [wFollowerDirection], a
	ld a, [wPlayerStepFlags]
	call SetFollowerStairs
	jr nz, .normal ; stairs are not a ledge jump
	ld hl, wFollowerJump
	ld a, [hl]
	and a
	ld [hl], 0
	jr z, .landed
	ld a, FOLLOWER_JUMPING
	jr .save
.landed
	ld a, [wPlayerStepFlags]
	bit PLAYERSTEP_MIDAIR_F, a
	jr z, .normal
	ld [hl], 1
	xor a ; FOLLOWER_WAITING
	jr .save
.normal
	ld a, FOLLOWER_BEHIND
.save
	ld [wFollowerDistance], a
	jr .check_npc

; Move b pixels in the follower's direction, which wFollowerProgress
; already includes.
.move_axis
	ld e, b
	ld a, [wFollowerDirection]
	ld hl, wFollowerOffsetY
	cp LEFT
	jr c, .axis
	dec hl
.axis
	cp UP
	jr z, .negative
	cp LEFT
	jr nz, .apply
.negative
	xor a
	sub b
	ld b, a
.apply
	ld a, [hl]
	add b
	ld [hl], a
	ld a, [wFollowerStairs]
	and a
	ret z
; On stairs, also move a pixel up or down for every two across.
	ld c, a
	ld a, [wFollowerProgress]
	ld b, a
	sub e
	srl a
	srl b
	sub b ; -pixels
	bit 7, c
	jr nz, .up
	cpl
	inc a
.up
	ld hl, wFollowerOffsetY
	add [hl]
	ld [hl], a
	ret

.bike
	ld a, [wFollowerVisible]
	ld hl, wFollowerBallTimer
	or [hl]
	ret z
	jp HidePartyFollower

.stationary
	ld a, [wFollowerVisible]
	and a
	ret z
	ld a, [wFollowerCheckNPC]
	and a
	ret z
.check_npc
	xor a
	ld [wFollowerCheckNPC], a
	ldh [hMapObjectIndex], a
	ld a, [wFollowerOffsetX]
	swap a
	ld hl, wPlayerMapX
	call .coordinate
	ld d, a
	ld a, [wFollowerOffsetY]
	swap a
	inc hl
	call .coordinate
	ld e, a
	farcall IsNPCAtCoord
	ret nc
	ld a, [wFollowerVisible]
	and a
	jp z, HidePartyFollower
	ld a, [wScriptMode]
	and a ; SCRIPT_OFF?
	jp z, HidePartyFollower
; An NPC or the player is moving onto the follower during a script.
; Return to the ball, and stay there until the script ends.
.ball_for_script
	ld a, FOLLOWER_STOWED_SCRIPT
	ld [wFollowerStowed], a
	xor a
	ld [wFollowerVisible], a
	ld a, FOLLOWER_BALL_FRAMES
	ld [wFollowerBallTimer], a
	farjp RefreshFollowerPal

.coordinate
	and $f
	cp 8
	jr c, .offset
	or $f0
.offset
	add [hl]
	ret

.start
; Stay hidden during the automatic step off a door, staircase or cave
; warp, then appear on the tile the player vacates on the next step.
	ld hl, wFollowerSkipStep
	ld a, [hl]
	ld [hl], 0
	and a
	ret nz
	ld a, [wFollowerJump]
	and a
	ret nz
	call FindPartyFollower
	ld hl, wFollowerSpecies
	cp [hl]
	call nz, LoadPartyFollower
	ld a, [wFollowerSpecies]
	and a
	ret z
	ld a, [wPlayerLastTile]
	call GetTilePermission
	cp WATER_TILE
	jr z, .water
	ld a, [wPlayerLastTile]
	call CheckSuperTallGrassTile
	jr z, .grass
	call CheckGrassTile
	ld a, 0
	jr c, .ground
.grass
	ld a, PRIORITY
.ground
	ld b, a
	ld a, [wFollowerVisible]
	and a
	ld a, b
	ld [wFollowerGrass], a
	ret nz
	push af
	call HidePartyFollower
	pop af
	ld [wFollowerGrass], a
	ld hl, wFollowerInBall
	ld a, [hl]
	and a
	jr z, .appear
	ld [hl], 0
	ld a, FOLLOWER_BALL_FRAMES
	ld [wFollowerBallTimer], a
.appear
	ld a, [wPlayerStepDirection]
	ld [wFollowerDirection], a
	ld a, 1
	ld [wFollowerVisible], a
	farcall CheckForUsedObjPals
	ld a, [wFollowerBallTimer]
	and a
	ret z
	farjp RefreshFollowerPal
.water
	ld a, 1
	ld [wFollowerInBall], a
	ld a, [wFollowerVisible]
	and a
	ret z
	xor a
	ld [wFollowerVisible], a
	ld a, FOLLOWER_BALL_FRAMES
	ld [wFollowerBallTimer], a
	farjp RefreshFollowerPal

; Walking ledges take 32 ticks; running ledges take 16 without snapping.
; Queue completed player steps while airborne so turns are replayed in
; order. Once landed, walk faster through the backlog, then resume sync.
StepFollowerTrail:
	ld a, [wPlayerStepFlags]
	bit PLAYERSTEP_START_F, a
	jr z, .player_stop
	call StepPartyFollower.start
	ld a, [wFollowerVisible]
	and a
	ret z
	ld a, [wFollowerPendingDistance]
	and a
	jr z, .player_stop
	ld b, a
	ld a, [wFollowerTrailCount]
	cp FOLLOWER_TRAIL_SIZE
	jp nc, HidePartyFollower
	ld c, a
	ld hl, wFollowerTrailCount
	inc [hl]
	ld a, [wFollowerTrailRead]
	add c
	and FOLLOWER_TRAIL_SIZE - 1
	ld c, a
	ld a, b
	dec a
	add a
	add a
	ld hl, wFollowerPendingDirection
	or [hl]
	ld b, 0
	ld hl, wFollowerTrail
	add hl, bc
	ld [hl], a
	xor a
	ld [wFollowerPendingDistance], a
.player_stop
	ld a, [wPlayerStepFlags]
	bit PLAYERSTEP_STOP_F, a
	jr z, .scroll
	ld b, a
	and PLAYERSTEP_STAIRS_MASK
	ld a, FOLLOWER_BEHIND
	jr nz, .pending ; stairs are not a ledge jump
	bit PLAYERSTEP_MIDAIR_F, b
	jr z, .player_landed
	ld a, 1
	ld [wFollowerJump], a
	xor a
	jr .pending
.player_landed
; The follower takes the ledge on the player's next step.
	ld hl, wFollowerJump
	ld a, [hl]
	ld [hl], 0
	inc a ; FOLLOWER_BEHIND or FOLLOWER_JUMPING
.pending
	ld [wFollowerPendingDistance], a
	ld a, [wPlayerStepFlags]
	and PLAYERSTEP_STAIRS_MASK
	add a
	add a
	ld hl, wPlayerStepDirection
	or [hl]
	ld [wFollowerPendingDirection], a
.scroll
	call HoldFollowerPosition
	ld a, [wFollowerTrailLength]
	and a
	jr nz, .advance
	ld hl, wFollowerTrailCount
	ld a, [hl]
	and a
	jr z, .idle
	dec [hl]
	ld a, [wFollowerTrailRead]
	ld c, a
	inc a
	and FOLLOWER_TRAIL_SIZE - 1
	ld [wFollowerTrailRead], a
	ld b, 0
	ld hl, wFollowerTrail
	add hl, bc
	ld a, [hl]
	call SetFollowerTrailDirection
	bit 2, [hl]
	ld a, 16
	ld b, FOLLOWER_CATCHING_UP ; not ready for interaction
	jr z, .begin
	call StartFollowerJump
	jr .advance
.begin
	ld [wFollowerTrailLength], a
	ld a, b
	ld [wFollowerDistance], a
.advance
	ld a, [wFollowerJumpSpeed]
	ld b, a
	ld a, [wFollowerDistance]
	cp FOLLOWER_JUMPING
	jr z, .progress
; Catch up one pixel per tick faster than the player, at least two.
	ld a, [wPlayerStepVectorX]
	ld hl, wPlayerStepVectorY
	or [hl]
	bit 7, a
	jr z, .speed
	cpl
	inc a
.speed
	inc a
	cp 2
	jr nc, .walk_speed
	ld a, 2
.walk_speed
	ld b, a
	ld a, [wFollowerTrailLength]
	ld hl, wFollowerProgress
	sub [hl]
	cp b
	jr nc, .progress
	ld b, a
.progress
	ld hl, wFollowerProgress
	ld a, [hl]
	add b
	ld [hl], a
	call StepPartyFollower.move_axis
	ld a, [wFollowerTrailLength]
	ld hl, wFollowerProgress
	cp [hl]
	ret nz
	xor a
	ld [hl], a
	ld [wFollowerTrailLength], a
	ld [wFollowerDistance], a
.idle
	ld a, [wFollowerTrailCount]
	and a
	ret nz
	ld a, [wPlayerStepFlags]
	bit PLAYERSTEP_CONTINUE_F, a
	jr z, .handoff
	bit PLAYERSTEP_STOP_F, a
	ret z
.handoff
	ld a, [wFollowerPendingDistance]
	and a
	ret z
	ld [wFollowerDistance], a
	ld a, [wFollowerPendingDirection]
	call SetFollowerTrailDirection
	xor a
	ld hl, wFollowerTrailActive
	ld bc, wPartyFollowerEnd - wFollowerTrailActive
	call ByteFill
	jp StepPartyFollower.check_npc

; Set the direction and stairs from a wFollowerTrail entry in a.
; Preserves hl.
SetFollowerTrailDirection:
	ld c, a
	and 3
	ld [wFollowerDirection], a
	ld a, c
	srl a
	srl a
	; fallthrough

; Set the stairs from the wPlayerStepFlags bits in a. Return nz if there
; are any. Preserves hl.
SetFollowerStairs:
	and PLAYERSTEP_STAIRS_MASK
	jr z, .done
	assert PLAYERSTEP_STAIRS_UP == 2 && PLAYERSTEP_STAIRS_DOWN == 4
	sub 3 ; -1 or 1
.done
	ld [wFollowerStairs], a
	and a
	ret

; Keep the follower on its map position while the player steps.
HoldFollowerPosition:
	ld a, [wPlayerStepVectorX]
	ld hl, wFollowerOffsetX
	ld b, a
	ld a, [hl]
	sub b
	ld [hli], a
	ld a, [wPlayerStepVectorY]
	ld b, a
	ld a, [hl]
	sub b
	ld [hl], a
	ret

; Keep the chosen speed for the entire arc, even if running is released.
StartFollowerJump:
	ld a, 1
	ld [wFollowerTrailActive], a
	ld a, [wPlayerRunning]
	and a
	ld a, 1
	jr z, .speed
	inc a
.speed
	ld [wFollowerJumpSpeed], a
	ld a, 32
	ld [wFollowerTrailLength], a
	ld a, FOLLOWER_JUMPING
	ld [wFollowerDistance], a
	xor a
	ld [wFollowerProgress], a
	ld de, SFX_JUMP_OVER_LEDGE
	jp PlaySFX

; An NPC following the player walks the follower's trail, so keep the
; follower in its ball until the script ends.
StowPartyFollowerForScript::
	ld a, [wFollowerStowed]
	and a
	ret nz
	call RecallPartyFollower
	ld a, FOLLOWER_STOWED_SCRIPT
	ld [wFollowerStowed], a
	ret

RecallPartyFollowerForRide::
	call RecallPartyFollower
	xor a
	ld [wFollowerStowed], a
	inc a
	ld [wFollowerInBall], a
	ret

; The ball sheet is open, half-open, closed. Reverse it for recalls.
RecallPartyFollower::
	ld a, [wFollowerVisible]
	and a
	ret z
	xor a
	ld [wFollowerVisible], a
	inc a
	ld [wFollowerStowed], a
	jr AnimateFollowerBall

ReleasePartyFollower::
	call LoadPartyFollower
	ld a, [wFollowerStowed]
	and a
	ret z
	xor a
	ld [wFollowerStowed], a
	ld a, [wFollowerSpecies]
	and a
	ret z
	jr OpenFollowerBall

ShowStarterFollower::
	ld a, [wPartyCount]
	cp 1
	ret nz
	ld [wSelectedFollower], a
	call LoadPartyFollower
	call HidePartyFollower
	ld a, [wPlayerDirection]
	rrca
	rrca
	and 3
	xor 1
	ld [wFollowerDirection], a
	ld hl, wFollowerOffsetY
	cp LEFT
	jr c, .axis
	dec hl
.axis
	cp UP
	jr z, .positive
	cp LEFT
	jr z, .positive
	ld [hl], -16
	jr .done
.positive
	ld [hl], 16
.done
	ld a, FOLLOWER_BEHIND
	ld [wFollowerDistance], a
OpenFollowerBall:
	ld a, 1
	ld [wFollowerVisible], a
AnimateFollowerBall:
	ld a, FOLLOWER_BALL_FRAMES
	ld [wFollowerBallTimer], a
	farcall RefreshFollowerPal
.loop
	call UpdateSprites
	call DelayFrame
	ld hl, wFollowerBallTimer
	dec [hl]
	jr nz, .loop
	farcall RefreshFollowerPal
	jp UpdateSprites

; Return the follower's OAM x in d and y in e.
GetFollowerScreenPosition:
	ld a, [wPlayerBGMapOffsetX]
	ld hl, wPlayerSpriteX
	add [hl]
	ld hl, wFollowerOffsetX
	add [hl]
	add 8
	ld d, a
	ld a, [wPlayerBGMapOffsetY]
	ld hl, wPlayerSpriteY
	add [hl]
	ld hl, wFollowerOffsetY
	add [hl]
	add 12
	ld e, a
	ret

; Draw the emote before any map object, so the player doesn't cover it.
DrawFollowerEmote::
	call GetFollowerScreenPosition
	sub 16
	ld e, a
	ld a, [wFollowerEmote]
	dec a
	or VRAM_BANK_1
	ld b, a
	ld a, FOLLOWER_EMOTE_TILE
	jp DrawPartyFollower.draw

; Draw immediately after the player so it has priority during overlaps.
; Each frame occupies four consecutive 8x8 tiles, in row-major order.
DrawPartyFollower::
	ld a, [wPlayerState]
	cp PLAYER_BIKE
	ret z
	ld a, [wPlayerFacing]
	cp STANDING
	ret z
	ld a, [wFollowerBallTimer]
	ld hl, wFollowerVisible
	or [hl]
	ret z
	call GetFollowerScreenPosition
	ld a, [wWindowStackSize]
	and a
	call nz, .covered
	ret c
	ld a, [wFollowerBallTimer]
	and a
	jr nz, .ball
; Stay hidden rather than use another sprite's colours.
	ld a, [wFollowerPalette]
	inc a
	ret z
	ld a, [wFollowerDistance]
	cp FOLLOWER_JUMPING
	jr nz, .pose
	ld a, [wFollowerProgress]
	and a
	jr z, .pose
	push de
	call .shadow
	pop de
	ld a, [wFollowerProgress]
	dec a
	ld c, a
	ld b, 0
	ld hl, .JumpYOffsets
	add hl, bc
	ld a, e
	add [hl]
	ld e, a
.pose
	ld hl, wFollowerHopHeight
	ld a, e
	sub [hl]
	ld e, a
	ld a, [wFollowerPalette]
	ld b, a
	ld a, [wFollowerDirection]
	cp RIGHT
	jr nz, .facing
	set OAM_X_FLIP, b
	ld a, LEFT
.facing
	add a
	add a
	add a
	add FOLLOWER_TILE
	ld hl, wFollowerProgress
	bit 3, [hl]
	jr z, .got_pose
	add 4
.got_pose
	ld c, a
; Draw the black outline with the player's palette, then the colours behind
; it in the same pose. Draw neither if there isn't room for both.
	ldh a, [hUsedSpriteIndex]
	cp LOW(wShadowOAMEnd) - 8 * SPRITEOAMSTRUCT_LENGTH + 1
	ret nc
	push bc
	push de
	ld a, [wPlayerPalette]
	xor b
	and PALETTE_MASK
	xor b
	ld b, a
	ld a, c
	add FOLLOWER_OUTLINE_TILE - FOLLOWER_TILE
	call .draw
	pop de
	pop bc
	ld a, c
	jr .draw
.ball
	dec a
	and $c
	ld hl, wFollowerVisible
	bit 0, [hl]
	jr nz, .opening
	cpl
	add 9
.opening
	add FOLLOWER_BALL_TILE
	ld c, a
; The follower's own slot has the Poke Ball colours while the ball is shown.
; Without one, borrow a red sprite's palette, or else the player's.
	ld a, [wFollowerPalette]
	cp NUM_OVERWORLD_OBJ_PALETTES
	jr nc, .no_slot
	ld b, a
	add LOW(wLoadedObjPal0)
	ld l, a
	adc HIGH(wLoadedObjPal0)
	sub l
	ld h, a
	ld a, [hl]
	cp PAL_OW_FOLLOWER
	jr z, .ball_color
.no_slot
	ld hl, wLoadedObjPal0
	ld b, 0
.find_red
	ld a, [hli]
	cp PAL_OW_RED
	jr z, .ball_color
	inc b
	bit 3, b
	jr z, .find_red
	ld a, [wPlayerPalette]
	and PALETTE_MASK
	ld b, a
.ball_color
	ld a, c
.draw
	ld c, a
	ldh a, [hUsedSpriteIndex]
	cp LOW(wShadowOAMEnd) - 4 * SPRITEOAMSTRUCT_LENGTH + 1
	ret nc
	ld l, a
	ld h, HIGH(wShadowOAM)
	call .row
	ld a, e
	add 8
	ld e, a
	bit B_OAM_BANK1, b ; only emotes are in bank 1, and grass doesn't cover them
	jr nz, .bottom
	ld a, [wFollowerGrass]
	or b
	ld b, a
.bottom
	call .row
	ld a, l
	ldh [hUsedSpriteIndex], a
	ret
.row
	ld a, e
	ld [hli], a
	ld a, d
	ld [hli], a
	ld a, c
	bit OAM_X_FLIP, b
	jr z, .left
	inc a
.left
	ld [hli], a
	ld a, b
	ld [hli], a
	ld a, e
	ld [hli], a
	ld a, d
	add 8
	ld [hli], a
	ld a, c
	bit OAM_X_FLIP, b
	jr nz, .right
	inc a
.right
	ld [hli], a
	ld a, b
	ld [hli], a
	inc c
	inc c
	ret

; Use the player's mirrored shadow tile at ground level. Its only opaque
; color is black, so it can share the player's palette.
.shadow
	ldh a, [hUsedSpriteIndex]
; Leave enough OAM for the follower's eight sprites as well as the shadow.
	cp LOW(wShadowOAMEnd) - 10 * SPRITEOAMSTRUCT_LENGTH + 1
	ret nc
	ld l, a
	ld h, HIGH(wShadowOAM)
	ld a, [wFollowerDirection]
	cp LEFT
	ld a, 14
	jr c, .shadow_y
	ld a, 12
.shadow_y
	add e
	ld e, a
	ld a, [wPlayerPalette]
	and PALETTE_MASK
	or VRAM_BANK_1
	ld b, a
	ld c, 2
.shadow_tile
	ld a, e
	ld [hli], a
	ld a, d
	ld [hli], a
	ld [hl], FOLLOWER_SHADOW_TILE
	inc hl
	ld a, b
	ld [hli], a
	xor X_FLIP
	ld b, a
	ld a, d
	add 8
	ld d, a
	dec c
	jr nz, .shadow_tile
	ld a, l
	ldh [hUsedSpriteIndex], a
	ret

.covered
	ld a, d
	sub 8
	srl a
	srl a
	srl a
	ld c, a
	ld a, e
	sub 12
	srl a
	srl a
	srl a
	ld b, a
	call Coord2Tile
	ld bc, SCREEN_WIDTH - 1
	ld a, [hli]
	cp FIRST_REGULAR_TEXT_CHAR
	jr nc, .hide
	ld a, [hl]
	cp FIRST_REGULAR_TEXT_CHAR
	jr nc, .hide
	add hl, bc
	ld a, [hli]
	cp FIRST_REGULAR_TEXT_CHAR
	jr nc, .hide
	ld a, [hl]
	cp FIRST_REGULAR_TEXT_CHAR
	ccf
	ret
.hide
	scf
	ret

; The player's full ledge arc, indexed by pixels traveled since takeoff.
.JumpYOffsets:
	db -4, -5, -6, -7, -8, -9, -10, -11, -11, -12, -12, -12, -12, -12, -12, -12
	db -11, -11, -10, -10, -9, -9, -8, -7, -7, -6, -5, -5, -4, -2, -1, 0
