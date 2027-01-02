if DEF(_DEBUG)
SetDebugAnimationBattle:
	ld a, BATTLETYPE_DEBUG
	ld [wBattleType], a
	ret

DebugMoveAnimationTable:
	dw ABSORB
	dw ACID
	dw ACROBATICS
	dw AERIAL_ACE
	dw AEROBLAST
	dw AGILITY
	dw AIR_SLASH
	dw AMNESIA
	dw ANCIENTPOWER
	dw AQUA_JET
	dw AQUA_TAIL
	dw ASTONISH
	dw ATTRACT
	dw AURA_SPHERE
	dw AURORA_BEAM
	dw BARRIER
	dw BATON_PASS
	dw BEAT_UP
	dw BELLY_DRUM
	dw BIDE
	dw BITE
	dw BLIZZARD
	dw BODY_SLAM
	dw BONEMERANG
	dw BONE_CLUB
	dw BRAVE_BIRD
	dw BREAK_SWIPE
	dw BUBBLEBEAM
	dw BUG_BITE
	dw BUG_BUZZ
	dw BULK_UP
	dw BULLDOZE
	dw CALM_MIND
	dw CHARGE_BEAM
	dw CHARM
	dw CLOSE_COMBAT
	dw CONFUSE_RAY
	dw CONFUSION
	dw CONSTRICT
	dw CONVERSION
	dw COTTON_SPORE
	dw COUNTER
	dw CROSS_CHOP
	dw CROSS_POISON
	dw CRUNCH
	dw CURSE
	dw CUT
	dw DARK_LARIAT
	dw DARK_PULSE
	dw DAZZLINGLEAM
	dw DEFENSE_CURL
	dw DESTINY_BOND
	dw DIG
	dw DISABLE
	dw DISARM_VOICE
	dw DIVE
	dw DIZZY_PUNCH
	dw DOUBLESLAP
	dw DOUBLE_EDGE
	dw DOUBLE_KICK
	dw DOUBLE_TEAM
	dw DRAGONBREATH
	dw DRAGON_CLAW
	dw DRAGON_DANCE
	dw DRAGON_PULSE
	dw DRAGON_RAGE
	dw DRAGON_RUSH
	dw DRAIN_KISS
	dw DRAIN_PUNCH
	dw DREAM_EATER
	dw DRILL_PECK
	dw DUAL_WINGBEAT
	dw DYNAMICPUNCH
	dw EARTHQUAKE
	dw EARTH_POWER
	dw EMBER
	dw ENCORE
	dw ENDURE
	dw ENERGY_BALL
	dw EXPLOSION
	dw EXTRASENSORY
	dw EXTREMESPEED
	dw FALSE_SWIPE
	dw FEINT_ATTACK
	dw FIRE_BLAST
	dw FIRE_PUNCH
	dw FIRE_SPIN
	dw FLAMETHROWER
	dw FLAME_CHARGE
	dw FLAME_WHEEL
	dw FLARE_BLITZ
	dw FLASH
	dw FLASH_CANNON
	dw FLY
	dw FOCUS_BLAST
	dw FOCUS_ENERGY
	dw FORESIGHT
	dw FRESH_SNACK
	dw FURY_CUTTER
	dw FURY_STRIKES
	dw FUTURE_SIGHT
	dw GIGA_DRAIN
	dw GIGA_IMPACT
	dw GLARE
	dw GROWL
	dw GROWTH
	dw GROWTH_PUNCH
	dw GUNK_SHOT
	dw GUST
	dw GYRO_BALL
	dw HAIL
	dw HARDEN
	dw HAZE
	dw HEADBUTT
	dw HEALINGLIGHT
	dw HEAL_BELL
	dw HEAT_WAVE
	dw HEX
	dw HIDDEN_POWER
	dw HI_JUMP_KICK
	dw HONE_CLAWS
	dw HORN_ATTACK
	dw HURRICANE
	dw HYDRO_PUMP
	dw HYPER_BEAM
	dw HYPER_FANG
	dw HYPER_VOICE
	dw HYPNOSIS
	dw ICE_BEAM
	dw ICE_PUNCH
	dw ICE_SHARD
	dw ICICLE_CRASH
	dw ICICLE_SPEAR
	dw ICY_WIND
	dw IRON_BASH
	dw IRON_DEFENSE
	dw IRON_HEAD
	dw IRON_TAIL
	dw KARATE_CHOP
	dw KNOCK_OFF
	dw LEECH_LIFE
	dw LEECH_SEED
	dw LEER
	dw LICK
	dw LIGHT_SCREEN
	dw LOCK_ON
	dw LOW_KICK
	dw MACH_PUNCH
	dw MAGNITUDE
	dw MEAN_LOOK
	dw MEGAHORN
	dw MEGA_DRAIN
	dw MEGA_KICK
	dw MEGA_PUNCH
	dw METAL_CLAW
	dw METRONOME
	dw MIMIC
	dw MINIMIZE
	dw MIRROR_COAT
	dw MIRROR_MOVE
	dw MIRROR_SHOT
	dw MIST
	dw MOONBLAST
	dw MUD_SLAP
	dw NASTY_PLOT
	dw NIGHTMARE
	dw NIGHT_DAZE
	dw NIGHT_SHADE
	dw NIGHT_SLASH
	dw OMINOUS_WIND
	dw OUTRAGE
	dw PAIN_SPLIT
	dw PAY_DAY
	dw PECK
	dw PERISH_SONG
	dw PETAL_DANCE
	dw PIN_MISSILE
	dw PLAY_ROUGH
	dw POISONPOWDER
	dw POISON_JAB
	dw POISON_STING
	dw POLTERGEIST
	dw POWDER_SNOW
	dw POWER_GEM
	dw POWER_WHIP
	dw PRESENT
	dw PROTECT
	dw PSYBEAM
	dw PSYCHIC_M
	dw PSYCHO_CUT
	dw PURSUIT
	dw QUICK_ATTACK
	dw QUIVER_DANCE
	dw RAGE
	dw RAIN_DANCE
	dw RAPID_SPIN
	dw RAZOR_LEAF
	dw RECOVER
	dw REFLECT
	dw REST
	dw RETURN
	dw REVERSAL
	dw ROAR
	dw ROCK_BLAST
	dw ROCK_SLIDE
	dw ROCK_SMASH
	dw ROCK_THROW
	dw ROCK_TOMB
	dw ROLLOUT
	dw ROOST
	dw SACRED_FIRE
	dw SAFEGUARD
	dw SANDSTORM
	dw SAND_ATTACK
	dw SAND_TOMB
	dw SCALD
	dw SCARY_FACE
	dw SCRATCH
	dw SCREECH
	dw SEED_BOMB
	dw SEISMIC_TOSS
	dw SHADOW_BALL
	dw SHADOW_CLAW
	dw SHADOW_PUNCH
	dw SIGNAL_BEAM
	dw SILVER_WIND
	dw SING
	dw SKETCH
	dw SLAM
	dw SLASH
	dw SLEEP_POWDER
	dw SLEEP_TALK
	dw SLUDGE
	dw SLUDGE_BOMB
	dw SMOG
	dw SMOKESCREEN
	dw SNARL
	dw SNORE
	dw SOLARBEAM
	dw SONICBOOM
	dw SPARK
	dw SPIKES
	dw SPIRIT_BREAK
	dw SPITE
	dw SPLASH
	dw SPORE
	dw STEEL_WING
	dw STOMP
	dw STONE_EDGE
	dw STRENGTH
	dw STRING_SHOT
	dw STRUGGLE
	dw STUN_SPORE
	dw SUBSTITUTE
	dw SUCKER_PUNCH
	dw SUNNY_DAY
	dw SUPERSONIC
	dw SUPER_FANG
	dw SURF
	dw SWAGGER
	dw SWEET_KISS
	dw SWEET_SCENT
	dw SWIFT
	dw SWORDS_DANCE
	dw TACKLE
	dw TAIL_WHIP
	dw TAKE_DOWN
	dw TELEPORT
	dw THIEF
	dw THRASH
	dw THUNDER
	dw THUNDERBOLT
	dw THUNDERPUNCH
	dw THUNDERSHOCK
	dw THUNDER_WAVE
	dw TOXIC
	dw TOXIC_SPIKES
	dw TRANSFORM
	dw TRIPLE_KICK
	dw TRI_ATTACK
	dw TWISTER
	dw VENOSHOCK
	dw VINE_WHIP
	dw VITAL_THROW
	dw WATERFALL
	dw WATER_GUN
	dw WATER_PULSE
	dw WHIRLPOOL
	dw WILD_CHARGE
	dw WILL_O_WISP
	dw WING_ATTACK
	dw WRAP
	dw X_SCISSOR
	dw ZAP_CANNON
	dw ZEN_HEADBUTT
	dw NO_MOVE

DebugNewMoveAnimationTable:
	dw ASTONISH
	dw AURA_SPHERE
	dw BONEMERANG
	dw BRAVE_BIRD
	dw BREAK_SWIPE
	dw CLOSE_COMBAT
	dw CROSS_POISON
	dw DARK_LARIAT
	dw DIVE
	dw DOUBLE_EDGE
	dw DRAGON_CLAW
	dw DRAGON_DANCE
	dw DRAGON_RUSH
	dw DUAL_WINGBEAT
	dw EARTH_POWER
	dw EXTRASENSORY
	dw FLARE_BLITZ
	dw GYRO_BALL
	dw HONE_CLAWS
	dw HYPER_VOICE
	dw ICE_SHARD
	dw IRON_HEAD
	dw KNOCK_OFF
	dw MIRROR_SHOT
	dw NIGHT_DAZE
	dw PERISH_SONG
	dw POLTERGEIST
	dw POWER_GEM
	dw POWER_WHIP
	dw PSYCHO_CUT
	dw QUIVER_DANCE
	dw ROOST
	dw SEED_BOMB
	dw SHADOW_CLAW
	dw SHADOW_PUNCH
	dw SNARL
	dw SPIRIT_BREAK
	dw SUCKER_PUNCH
	dw TOXIC_SPIKES
	dw VENOSHOCK
	dw WILD_CHARGE
	dw NO_MOVE

DisplayUsedMoveText:
	ld a, [wBattleType]
	ld de, DebugMoveAnimationTable
	cp BATTLETYPE_DEBUG
	jr z, .play_table
	ld de, DebugNewMoveAnimationTable
	cp BATTLETYPE_DEBUG_NEW_MOVES
	jmp nz, .show_text
.play_table
	xor a
	ld [wBattleType], a
	ldh a, [hBattleTurn]
	push af
; Fly, Dig and Dive have already marked their user as out of sight, which
; makes the animations leave out the sprites that cover its picture.
	ld a, [wPlayerSubStatus3]
	push af
	ld a, [wEnemySubStatus3]
	push af
	xor a
	ld [wPlayerSubStatus3], a
	ld [wEnemySubStatus3], a
.next_move
	ld a, [de]
	inc de
	ld l, a
	ld a, [de]
	inc de
	ld h, a
	or l
	jr z, .done
	push de
	get_move_id
	ld b, a
	xor a
	call .play_move
	ld a, 1
	call .play_move
	pop de
	jr .next_move
.done
	pop af
	ld [wEnemySubStatus3], a
	pop af
	ld [wPlayerSubStatus3], a
	pop af
	ldh [hBattleTurn], a
	jr .show_text

.play_move
	ldh [hBattleTurn], a
	push bc
	ld a, BATTLE_VARS_MOVE
	call GetBattleVarAddr
	pop bc
	ld [hl], b
	push bc
	farcall UpdateMoveData
	call .show_text
	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	cp_move DIG
	jr z, .first_phase
	cp_move DIVE
	jr z, .first_phase
	cp_move EXPLOSION
	jr z, .first_phase
	cp_move FLY
	jr nz, .animate
.first_phase
	ld a, 1
	ld [wBattleAnimParam], a
	farcall AnimateCurrentMove
	xor a
	ld [wBattleAnimParam], a
.animate
	farcall AnimateCurrentMove
	call .restore_mons
	pop bc
	ret

.restore_mons
	farcall DropPlayerSub
	farcall DropEnemySub
	ldh a, [hBattleTurn]
	push af
	xor a
	ldh [hBattleTurn], a
	farcall AppearUser
	ld a, 1
	ldh [hBattleTurn], a
	farcall AppearUser
	pop af
	ldh [hBattleTurn], a
	ld b, CGB_BATTLE_COLORS
	call GetCGBLayout
	call SetDefaultBGPAndOBP
	call DelayFrame
	jmp WaitBGMap

.show_text
else
DisplayUsedMoveText:
endc
	ld hl, UsedMoveText
	call BattleTextbox
	jp WaitBGMap

UsedMoveText:
	text_far _ActorNameText
	text_asm

	ldh a, [hBattleTurn]
	and a
	jr nz, .start

	ld a, [wPlayerMoveStruct + MOVE_ANIM]
	call UpdateUsedMoves

.start
	ld a, BATTLE_VARS_LAST_MOVE
	call GetBattleVarAddr
	ld d, h
	ld e, l

	ld a, BATTLE_VARS_LAST_COUNTER_MOVE
	call GetBattleVarAddr

	ld a, BATTLE_VARS_MOVE_ANIM
	call GetBattleVar
	ld [wTempByteValue], a

	push hl
	farcall CheckUserIsCharging
	pop hl
	jr nz, .ok

	; update last move
	ld a, [wTempByteValue]
	ld [hl], a
	ld [de], a

.ok
	ld hl, UsedMoveInsteadText
	ret

UsedMoveInsteadText:
	text_far _UsedMoveText
	text_asm
; check obedience
	ld a, [wAlreadyDisobeyed]
	and a
	jr z, .GetMoveNameText
; print "instead,"
	ld hl, .UsedInsteadText
	ret

.UsedInsteadText:
	text_far _UsedInsteadText
	text_asm
.GetMoveNameText:
	ld hl, MoveNameText
	ret

MoveNameText:
	text_far _MoveNameText
	text_end

UpdateUsedMoves:
; append move a to wPlayerUsedMoves unless it has already been used

	push bc
; start of list
	ld hl, wPlayerUsedMoves
; get move id
	ld b, a
; next count
	ld c, NUM_MOVES

.loop
; get move from the list
	ld a, [hli]
; not used yet?
	and a
	jr z, .add
; already used?
	cp b
	jr z, .quit
; next byte
	dec c
	jr nz, .loop

; if the list is full and the move hasn't already been used
; shift the list back one byte, deleting the first move used
; this can occur with struggle or a new learned move
	ld hl, wPlayerUsedMoves + 1
; 1 = 2
	ld a, [hld]
	ld [hli], a
; 2 = 3
	inc hl
	ld a, [hld]
	ld [hli], a
; 3 = 4
	inc hl
	ld a, [hld]
	ld [hl], a
; 4 = new move
	ld a, b
	ld [wPlayerUsedMoves + 3], a
	jr .quit

.add
; go back to the byte we just inced from
	dec hl
; add the new move
	ld [hl], b

.quit
; list updated
	pop bc
	ret
