if DEF(_DEBUG)
SetDebugAnimationBattle:
	ld a, BATTLETYPE_DEBUG
	ld [wBattleType], a
	ret

DebugMoveAnimationTable:
	db ABSORB
	db ACID
	db ACROBATICS
	db AERIAL_ACE
	db AEROBLAST
	db AGILITY
	db AIR_SLASH
	db AMNESIA
	db ANCIENTPOWER
	db AQUA_JET
	db AQUA_TAIL
	db ATTRACT
	db AURORA_BEAM
	db BARRIER
	db BATON_PASS
	db BEAT_UP
	db BELLY_DRUM
	db BIDE
	db BITE
	db BLIZZARD
	db BODY_SLAM
	db BONE_CLUB
	db BUBBLEBEAM
	db BUG_BITE
	db BUG_BUZZ
	db BULK_UP
	db BULLDOZE
	db CALM_MIND
	db CHARGE_BEAM
	db CHARM
	db CONFUSE_RAY
	db CONFUSION
	db CONSTRICT
	db CONVERSION
	db COTTON_SPORE
	db COUNTER
	db CROSS_CHOP
	db CRUNCH
	db CURSE
	db CUT
	db DARK_PULSE
	db DAZZLINGLEAM
	db DEFENSE_CURL
	db DESTINY_BOND
	db DIG
	db DISABLE
	db DISARM_VOICE
	db DIZZY_PUNCH
	db DOUBLESLAP
	db DOUBLE_KICK
	db DOUBLE_TEAM
	db DRAGONBREATH
	db DRAGON_PULSE
	db DRAGON_RAGE
	db DRAIN_KISS
	db DRAIN_PUNCH
	db DREAM_EATER
	db DRILL_PECK
	db DYNAMICPUNCH
	db EARTHQUAKE
	db EMBER
	db ENCORE
	db ENDURE
	db ENERGY_BALL
	db EXPLOSION
	db EXTREMESPEED
	db FALSE_SWIPE
	db FEINT_ATTACK
	db FIRE_BLAST
	db FIRE_PUNCH
	db FIRE_SPIN
	db FLAMETHROWER
	db FLAME_CHARGE
	db FLAME_WHEEL
	db FLASH
	db FLASH_CANNON
	db FLY
	db FOCUS_BLAST
	db FOCUS_ENERGY
	db FORESIGHT
	db FRESH_SNACK
	db FURY_CUTTER
	db FURY_STRIKES
	db FUTURE_SIGHT
	db GIGA_DRAIN
	db GIGA_IMPACT
	db GLARE
	db GROWL
	db GROWTH
	db GROWTH_PUNCH
	db GUNK_SHOT
	db GUST
	db HAIL
	db HARDEN
	db HAZE
	db HEADBUTT
	db HEALINGLIGHT
	db HEAL_BELL
	db HEAT_WAVE
	db HEX
	db HIDDEN_POWER
	db HI_JUMP_KICK
	db HORN_ATTACK
	db HURRICANE
	db HYDRO_PUMP
	db HYPER_BEAM
	db HYPER_FANG
	db HYPNOSIS
	db ICE_BEAM
	db ICE_PUNCH
	db ICICLE_CRASH
	db ICICLE_SPEAR
	db ICY_WIND
	db IRON_BASH
	db IRON_DEFENSE
	db IRON_TAIL
	db KARATE_CHOP
	db LEECH_LIFE
	db LEECH_SEED
	db LEER
	db LICK
	db LIGHT_SCREEN
	db LOCK_ON
	db LOW_KICK
	db MACH_PUNCH
	db MAGNITUDE
	db MEAN_LOOK
	db MEGAHORN
	db MEGA_DRAIN
	db MEGA_KICK
	db MEGA_PUNCH
	db METAL_CLAW
	db METRONOME
	db MIMIC
	db MINIMIZE
	db MIRROR_COAT
	db MIRROR_MOVE
	db MIST
	db MOONBLAST
	db MUD_SLAP
	db NASTY_PLOT
	db NIGHTMARE
	db NIGHT_SHADE
	db NIGHT_SLASH
	db OMINOUS_WIND
	db OUTRAGE
	db PAIN_SPLIT
	db PAY_DAY
	db PECK
	db PETAL_DANCE
	db PIN_MISSILE
	db PLAY_ROUGH
	db POISONPOWDER
	db POISON_JAB
	db POISON_STING
	db POWDER_SNOW
	db PRESENT
	db PROTECT
	db PSYBEAM
	db PSYCHIC_M
	db PURSUIT
	db QUICK_ATTACK
	db RAGE
	db RAIN_DANCE
	db RAPID_SPIN
	db RAZOR_LEAF
	db RECOVER
	db REFLECT
	db REST
	db RETURN
	db REVERSAL
	db ROAR
	db ROCK_BLAST
	db ROCK_SLIDE
	db ROCK_SMASH
	db ROCK_THROW
	db ROCK_TOMB
	db ROLLOUT
	db SACRED_FIRE
	db SAFEGUARD
	db SANDSTORM
	db SAND_ATTACK
	db SAND_TOMB
	db SCALD
	db SCARY_FACE
	db SCRATCH
	db SCREECH
	db SEISMIC_TOSS
	db SHADOW_BALL
	db SIGNAL_BEAM
	db SILVER_WIND
	db SING
	db SKETCH
	db SLAM
	db SLASH
	db SLEEP_POWDER
	db SLEEP_TALK
	db SLUDGE
	db SLUDGE_BOMB
	db SMOG
	db SMOKESCREEN
	db SNORE
	db SOLARBEAM
	db SONICBOOM
	db SPARK
	db SPIKES
	db SPITE
	db SPLASH
	db SPORE
	db STEEL_WING
	db STOMP
	db STONE_EDGE
	db STRENGTH
	db STRING_SHOT
	db STRUGGLE
	db STUN_SPORE
	db SUBSTITUTE
	db SUNNY_DAY
	db SUPERSONIC
	db SUPER_FANG
	db SURF
	db SWAGGER
	db SWEET_KISS
	db SWEET_SCENT
	db SWIFT
	db SWORDS_DANCE
	db TACKLE
	db TAIL_WHIP
	db TAKE_DOWN
	db TELEPORT
	db THIEF
	db THRASH
	db THUNDER
	db THUNDERBOLT
	db THUNDERPUNCH
	db THUNDERSHOCK
	db THUNDER_WAVE
	db TOXIC
	db TRANSFORM
	db TRIPLE_KICK
	db TRI_ATTACK
	db TWISTER
	db VINE_WHIP
	db VITAL_THROW
	db WATERFALL
	db WATER_GUN
	db WATER_PULSE
	db WHIRLPOOL
	db WILL_O_WISP
	db WING_ATTACK
	db WRAP
	db X_SCISSOR
	db ZAP_CANNON
	db ZEN_HEADBUTT
	db NO_MOVE

DisplayUsedMoveText:
	ld a, [wBattleType]
	cp BATTLETYPE_DEBUG
	jmp nz, .show_text
	xor a
	ld [wBattleType], a
	ldh a, [hBattleTurn]
	push af
	ld de, DebugMoveAnimationTable
.next_move
	ld a, [de]
	inc de
	and a
	jr z, .done
	ld b, a
	push de
	xor a
	call .play_move
	ld a, 1
	call .play_move
	pop de
	jr .next_move
.done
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
	cp DIG
	jr z, .first_phase
	cp EXPLOSION
	jr z, .first_phase
	cp FLY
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
