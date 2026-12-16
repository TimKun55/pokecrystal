MACRO movement
; handler, parameter passed to it in a
	db \2
	dw \1
ENDM

MovementPointers:
; entries correspond to movement_* constants (see macros/scripts/movement.asm)
	table_width 3
	movement TurnHead,                       OW_DOWN                 ; 00
	movement TurnHead,                       OW_UP                   ; 01
	movement TurnHead,                       OW_LEFT                 ; 02
	movement TurnHead,                       OW_RIGHT                ; 03
	movement TurnStep,                       OW_DOWN                 ; 04
	movement TurnStep,                       OW_UP                   ; 05
	movement TurnStep,                       OW_LEFT                 ; 06
	movement TurnStep,                       OW_RIGHT                ; 07
	movement WalkStep,                       STEP_SLOW << 2 | DOWN   ; 08
	movement WalkStep,                       STEP_SLOW << 2 | UP     ; 09
	movement WalkStep,                       STEP_SLOW << 2 | LEFT   ; 0a
	movement WalkStep,                       STEP_SLOW << 2 | RIGHT  ; 0b
	movement WalkStep,                       STEP_WALK << 2 | DOWN   ; 0c
	movement WalkStep,                       STEP_WALK << 2 | UP     ; 0d
	movement WalkStep,                       STEP_WALK << 2 | LEFT   ; 0e
	movement WalkStep,                       STEP_WALK << 2 | RIGHT  ; 0f
	movement RunStep,                        STEP_RUN << 2 | DOWN    ; 10
	movement RunStep,                        STEP_RUN << 2 | UP      ; 11
	movement RunStep,                        STEP_RUN << 2 | LEFT    ; 12
	movement RunStep,                        STEP_RUN << 2 | RIGHT   ; 13
	movement SlideStep,                      STEP_SLOW << 2 | DOWN   ; 14
	movement SlideStep,                      STEP_SLOW << 2 | UP     ; 15
	movement SlideStep,                      STEP_SLOW << 2 | LEFT   ; 16
	movement SlideStep,                      STEP_SLOW << 2 | RIGHT  ; 17
	movement SlideStep,                      STEP_WALK << 2 | DOWN   ; 18
	movement SlideStep,                      STEP_WALK << 2 | UP     ; 19
	movement SlideStep,                      STEP_WALK << 2 | LEFT   ; 1a
	movement SlideStep,                      STEP_WALK << 2 | RIGHT  ; 1b
	movement SlideStep,                      STEP_RUN << 2 | DOWN    ; 1c
	movement SlideStep,                      STEP_RUN << 2 | UP      ; 1d
	movement SlideStep,                      STEP_RUN << 2 | LEFT    ; 1e
	movement SlideStep,                      STEP_RUN << 2 | RIGHT   ; 1f
	movement TurningStep,                    STEP_SLOW << 2 | DOWN   ; 20
	movement TurningStep,                    STEP_SLOW << 2 | UP     ; 21
	movement TurningStep,                    STEP_SLOW << 2 | LEFT   ; 22
	movement TurningStep,                    STEP_SLOW << 2 | RIGHT  ; 23
	movement TurningStep,                    STEP_WALK << 2 | DOWN   ; 24
	movement TurningStep,                    STEP_WALK << 2 | UP     ; 25
	movement TurningStep,                    STEP_WALK << 2 | LEFT   ; 26
	movement TurningStep,                    STEP_WALK << 2 | RIGHT  ; 27
	movement SlideStep,                      STEP_RUN << 2 | DOWN    ; 28
	movement SlideStep,                      STEP_RUN << 2 | UP      ; 29
	movement SlideStep,                      STEP_RUN << 2 | LEFT    ; 2a
	movement SlideStep,                      STEP_RUN << 2 | RIGHT   ; 2b
	movement JumpStep,                       STEP_SLOW << 2 | DOWN   ; 2c
	movement JumpStep,                       STEP_SLOW << 2 | UP     ; 2d
	movement JumpStep,                       STEP_SLOW << 2 | LEFT   ; 2e
	movement JumpStep,                       STEP_SLOW << 2 | RIGHT  ; 2f
	movement JumpStep,                       STEP_WALK << 2 | DOWN   ; 30
	movement JumpStep,                       STEP_WALK << 2 | UP     ; 31
	movement JumpStep,                       STEP_WALK << 2 | LEFT   ; 32
	movement JumpStep,                       STEP_WALK << 2 | RIGHT  ; 33
	movement JumpStep,                       STEP_RUN << 2 | DOWN    ; 34
	movement JumpStep,                       STEP_RUN << 2 | UP      ; 35
	movement JumpStep,                       STEP_RUN << 2 | LEFT    ; 36
	movement JumpStep,                       STEP_RUN << 2 | RIGHT   ; 37
	movement Movement_remove_sliding,        0                       ; 38
	movement Movement_set_sliding,           0                       ; 39
	movement Movement_remove_fixed_facing,   0                       ; 3a
	movement Movement_fix_facing,            0                       ; 3b
	movement Movement_show_object,           0                       ; 3c
	movement Movement_hide_object,           0                       ; 3d
	movement Movement_step_sleep_common,     1                       ; 3e
	movement Movement_step_sleep_common,     2                       ; 3f
	movement Movement_step_sleep_common,     3                       ; 40
	movement Movement_step_sleep_common,     4                       ; 41
	movement Movement_step_sleep_common,     5                       ; 42
	movement Movement_step_sleep_common,     6                       ; 43
	movement Movement_step_sleep_common,     7                       ; 44
	movement Movement_step_sleep_common,     8                       ; 45
	movement Movement_step_sleep,            0                       ; 46
	movement Movement_step_end,              0                       ; 47
	movement Movement_step_wait_end,         0                       ; 48
	movement Movement_remove_object,         0                       ; 49
	movement Movement_step_loop,             0                       ; 4a
	movement Movement_stop,                  0                       ; 4b
	movement Movement_teleport_from,         0                       ; 4c
	movement Movement_teleport_to,           0                       ; 4d
	movement Movement_skyfall,               0                       ; 4e
	movement Movement_step_dig,              0                       ; 4f
	movement Movement_step_bump,             0                       ; 50
	movement Movement_fish_got_bite,         0                       ; 51
	movement Movement_fish_cast_rod,         0                       ; 52
	movement Movement_hide_emote,            0                       ; 53
	movement Movement_show_emote,            0                       ; 54
	movement Movement_step_shake,            0                       ; 55
	movement Movement_tree_shake,            0                       ; 56
	movement Movement_rock_smash,            0                       ; 57
	movement Movement_return_dig,            0                       ; 58
	movement Movement_skyfall_top,           0                       ; 59
	movement WalkStep,                       STEP_BIKE << 2 | DOWN   ; 5a
	movement WalkStep,                       STEP_BIKE << 2 | UP     ; 5b
	movement WalkStep,                       STEP_BIKE << 2 | LEFT   ; 5c
	movement WalkStep,                       STEP_BIKE << 2 | RIGHT  ; 5d
	movement StairsStep,                     STEP_WALK << 2 | DOWN   ; 5e
	movement StairsStep,                     STEP_WALK << 2 | UP     ; 5f
	movement StairsStep,                     STEP_WALK << 2 | LEFT   ; 60
	movement StairsStep,                     STEP_WALK << 2 | RIGHT  ; 61
	assert_table_length NUM_MOVEMENT_CMDS

Movement_teleport_from:
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_TELEPORT_FROM
	ret

Movement_teleport_to:
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_TELEPORT_TO
	ret

Movement_skyfall:
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_SKYFALL
	ret

Movement_skyfall_top:
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_SKYFALL_TOP
	ret

Movement_step_dig:
	call GetSpriteDirection
	rlca
	rlca
	ld hl, OBJECT_STEP_FRAME
	add hl, bc
	ld [hl], a
	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_SPIN
	call JumpMovementPointer
	ld hl, OBJECT_STEP_DURATION
	add hl, bc
	ld [hl], a
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_SLEEP
	ld hl, OBJECT_WALKING
	add hl, bc
	ld [hl], STANDING
	ret

Movement_return_dig:
	call GetSpriteDirection
	rlca
	rlca
	ld hl, OBJECT_STEP_FRAME
	add hl, bc
	ld [hl], a
	call JumpMovementPointer
	ld hl, OBJECT_STEP_DURATION
	add hl, bc
	ld [hl], a
	ld hl, OBJECT_WALKING
	add hl, bc
	ld [hl], STANDING
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_RETURN_DIG
	ret

Movement_fish_got_bite:
	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_FISHING
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_GOT_BITE
	ret

Movement_rock_smash:
	call JumpMovementPointer
	ld hl, OBJECT_STEP_DURATION
	add hl, bc
	ld [hl], a
	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_STAND
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_ROCK_SMASH
	ret

Movement_fish_cast_rod:
	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_FISHING
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_FROM_MOVEMENT
	ret

Movement_step_loop:
	ld hl, OBJECT_MOVEMENT_INDEX
	add hl, bc
	ld [hl], $0
	jp ContinueReadingMovement

Movement_step_end:
	call RestoreDefaultMovement
	ld hl, OBJECT_MOVEMENT_TYPE
	add hl, bc
	ld [hl], a

	ld hl, OBJECT_MOVEMENT_INDEX
	add hl, bc
	ld [hl], $0

	ld hl, wStateFlags
	res SCRIPTED_MOVEMENT_STATE_F, [hl]

	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_FROM_MOVEMENT
	ret

Movement_step_wait_end:
	call RestoreDefaultMovement
	ld hl, OBJECT_MOVEMENT_TYPE
	add hl, bc
	ld [hl], a

	ld hl, OBJECT_MOVEMENT_INDEX
	add hl, bc
	ld [hl], $0

	call JumpMovementPointer
	ld hl, OBJECT_STEP_DURATION
	add hl, bc
	ld [hl], a

	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_SLEEP

	ld hl, wStateFlags
	res SCRIPTED_MOVEMENT_STATE_F, [hl]
	ret

Movement_remove_object:
	call DeleteMapObject
	ld hl, wObjectFollow_Leader
	ldh a, [hMapObjectIndex]
	cp [hl]
	jr nz, .not_leading
	ld [hl], -1

.not_leading
	ld hl, wStateFlags
	res SCRIPTED_MOVEMENT_STATE_F, [hl]
	ret

Movement_stop:
	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_STAND

	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_STANDING

	ld hl, wStateFlags
	res SCRIPTED_MOVEMENT_STATE_F, [hl]
	ret

Movement_step_sleep:
; parameters:
;	duration (DecimalParam)

	call JumpMovementPointer
Movement_step_sleep_common:
	ld hl, OBJECT_STEP_DURATION
	add hl, bc
	ld [hl], a

	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_SLEEP

	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_STAND

	ld hl, OBJECT_WALKING
	add hl, bc
	ld [hl], STANDING
	ret

Movement_step_bump:
	ld a, 1
	ld hl, OBJECT_STEP_DURATION
	add hl, bc
	ld [hl], a

	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_BUMP

	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_BUMP

	ld hl, OBJECT_WALKING
	add hl, bc
	ld [hl], STANDING
	ret

Movement_tree_shake:
	ld a, 24
	ld hl, OBJECT_STEP_DURATION
	add hl, bc
	ld [hl], a

	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_SLEEP

	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_WEIRD_TREE

	ld hl, OBJECT_WALKING
	add hl, bc
	ld [hl], STANDING
	ret

Movement_remove_sliding:
	ld hl, OBJECT_FLAGS1
	add hl, bc
	res SLIDING_F, [hl]
	jp ContinueReadingMovement

Movement_set_sliding:
	ld hl, OBJECT_FLAGS1
	add hl, bc
	set SLIDING_F, [hl]
	jp ContinueReadingMovement

Movement_remove_fixed_facing:
	ld hl, OBJECT_FLAGS1
	add hl, bc
	res FIXED_FACING_F, [hl]
	jp ContinueReadingMovement

Movement_fix_facing:
	ld hl, OBJECT_FLAGS1
	add hl, bc
	set FIXED_FACING_F, [hl]
	jp ContinueReadingMovement

Movement_show_object:
	ld hl, OBJECT_FLAGS1
	add hl, bc
	res INVISIBLE_F, [hl]
	jp ContinueReadingMovement

Movement_hide_object:
	ld hl, OBJECT_FLAGS1
	add hl, bc
	set INVISIBLE_F, [hl]
	jp ContinueReadingMovement

Movement_hide_emote:
	call DespawnEmote
	jp ContinueReadingMovement

Movement_show_emote:
	call SpawnEmote
	jp ContinueReadingMovement

Movement_step_shake:
; parameters:
;	displacement (DecimalParam)

	call JumpMovementPointer
	call ShakeScreen
	jp ContinueReadingMovement

TurnHead:
	ld hl, OBJECT_DIRECTION
	add hl, bc
	ld [hl], a

	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_STAND

	ld hl, OBJECT_WALKING
	add hl, bc
	ld [hl], STANDING
	ret

TurnStep:
	ld hl, OBJECT_1D ; new facing
	add hl, bc
	ld [hl], a

	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_STEP

	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_TURN
	ret

RunStep:
	ld d, OBJECT_ACTION_RUN
	jr NormalStep

WalkStep:
	ld d, OBJECT_ACTION_STEP
	; fallthrough

NormalStep:
	push de
	call InitStep
	call UpdateTallGrassFlags
	ld hl, OBJECT_ACTION
	add hl, bc
	pop de
	ld [hl], d

	ld hl, OBJECT_TILE_COLLISION
	add hl, bc
	ld a, [hl]
	call CheckSuperTallGrassTile
	jr z, .shake_grass
	cp COLL_PUDDLE
	jr z, .splash_puddle

	call CheckGrassTile
	jr c, .skip_grass

.shake_grass
	call ShakeGrass
	jr .skip_grass

.splash_puddle
	call SplashPuddle
	; fallthrough

.skip_grass
	ld hl, wCenteredObject
	ldh a, [hMapObjectIndex]
	cp [hl]
	jr z, .player

	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_NPC_WALK
	ret

.player
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_PLAYER_WALK
	ld a, [wFollowInSync]
	and a
	ret z
	ld de, SFX_SQUEAK ; riding a Spinarak cart
	jmp PlaySFX

TurningStep:
	call InitStep
	call UpdateTallGrassFlags

	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_SPIN

	ld hl, wCenteredObject
	ldh a, [hMapObjectIndex]
	cp [hl]
	jr z, .player

	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_NPC_WALK
	ret

.player
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_PLAYER_WALK
	ret

SlideStep:
	call InitStep
	call UpdateTallGrassFlags

	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_STAND

	ld hl, wCenteredObject
	ldh a, [hMapObjectIndex]
	cp [hl]
	jr z, .player

	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_NPC_WALK
	ret

.player
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_PLAYER_WALK
	ret

JumpStep:
	call InitStep
	ld hl, OBJECT_JUMP_HEIGHT
	add hl, bc
	ld [hl], $0

	ld hl, OBJECT_FLAGS2
	add hl, bc
	res OVERHEAD_F, [hl]

	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_STEP

	call SpawnShadow

	ld hl, wCenteredObject
	ldh a, [hMapObjectIndex]
	cp [hl]
	jr z, .player

	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_NPC_JUMP
	ret

.player
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_PLAYER_JUMP
	ret

StairsStep:
; Climb two tiles, or one if this object is following another, as the
; leader queues a movement for each tile.
	call InitStep

	ld hl, OBJECT_LAST_TILE
	add hl, bc
	ld a, [hl]
	and $f0
	cp HI_NYBBLE_STAIRS
	ld e, 1
	jr nz, .start ; already halfway
; The tile being left tells whether the stairs go up or down.
; Middle tiles go the other way when climbing left.
	dec e
	ld d, [hl]
	bit STAIRS_MIDDLE_F, d
	jr z, .got_tile
	ld hl, OBJECT_WALKING
	add hl, bc
	assert LEFT & 1 == 0 && RIGHT & 1 == 1
	bit 0, [hl]
	jr nz, .got_tile
	ld a, d
	xor 1 << STAIRS_UP_F
	ld d, a
.got_tile
	bit STAIRS_UP_F, d
	ld a, 1
	jr z, .got_y_step
	ld a, -1
.got_y_step
	ld hl, OBJECT_1D
	add hl, bc
	ld [hl], a

.start
	ld hl, OBJECT_ACTION
	add hl, bc
	ld [hl], OBJECT_ACTION_STEP

	ld hl, OBJECT_STEP_INDEX
	add hl, bc
	ld [hl], e ; .Step1 or .Init2

	ld hl, wCenteredObject
	ldh a, [hMapObjectIndex]
	cp [hl]
	ld hl, OBJECT_STEP_TYPE
	add hl, bc
	ld [hl], STEP_TYPE_NPC_STAIRS
	ret nz
	assert STEP_TYPE_NPC_STAIRS + 1 == STEP_TYPE_PLAYER_STAIRS
	inc [hl]
	ld hl, OBJECT_STEP_INDEX
	add hl, bc
	sla [hl] ; .Init1 or .Init2
	ret
