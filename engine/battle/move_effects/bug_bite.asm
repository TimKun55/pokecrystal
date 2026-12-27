_BattleCommand_BugBite:
; Eat the target's Berry. The user gets its effect, whatever its HP is.

; effectchance fails if a substitute took the hit.
	ld a, [wAttackMissed]
	ld b, a
	ld a, [wEffectFailed]
	or b
	ret nz

	ldh a, [hBattleTurn]
	and a
	ld a, MON_ITEM
	jr nz, .player_item
	call OTPartyAttr
	ld de, wEnemyMonItem
	jr .got_item
.player_item
	call BattlePartyAttr
	ld de, wBattleMonItem
.got_item
	ld a, [de]
	and a
	ret z

	push hl
	push de
	ld b, a
	ldh a, [hCurItem]
	push af
	ld a, b
	ldh [hCurItem], a
	push bc
	farcall CheckItemPocket
	pop bc
	pop af
	ldh [hCurItem], a
	pop de
	pop hl
	ld a, [wItemAttributeValue]
	cp BERRIES
	ret nz

; It's eaten for good, like a Berry the holder uses.
	xor a
	ld [hl], a
	ld [de], a

	push bc
	ld a, b
	ld [wNamedObjectIndex], a
	call GetItemName
	ld hl, AteBerryText
	call StdBattleTextbox
	pop bc

	ldh a, [hBattleTurn]
	push af
	push bc
	farcall GetItemHeldEffect
; The routines for held items use the item on the opponent.
	call .SwitchTurn
	call .UseBerry
	pop bc
	jr nc, .done
	push hl
	ld a, b
	ld [wNamedObjectIndex], a
	call GetItemName
	pop hl
	call StdBattleTextbox
.done
	pop af
	ldh [hBattleTurn], a
	ret

.SwitchTurn:
	ldh a, [hBattleTurn]
	xor 1
	ldh [hBattleTurn], a
	ret

.UseBerry:
; Use the Berry with held effect b and parameter c.
; Return carry if it did something, with the text to print in hl.
	ld a, b
	cp HELD_BERRY
	jr z, .restore_hp
	cp HELD_RESTORE_PP
	jr z, .restore_pp
	cp HELD_HEAL_CONFUSION
	jr z, .heal_confusion

	push bc
	farcall HealOpponentStatus
	pop bc
	ld hl, RecoveredUsingText
	jr nz, .show
; A Lum Berry also heals confusion on its own.
	ld a, b
	cp HELD_HEAL_STATUS
	jr nz, .no_effect

.heal_confusion
	ld a, BATTLE_VARS_SUBSTATUS3_OPP
	call GetBattleVarAddr
	bit SUBSTATUS_CONFUSED, [hl]
	jr z, .no_effect
	res SUBSTATUS_CONFUSED, [hl]
	ld hl, BattleText_ItemHealedConfusion
.show
	push hl
	call .Animate
	farcall RefreshBattleHuds
	pop hl
	scf
	ret

.no_effect
	and a
	ret

.restore_hp
	ld hl, wBattleMonHP
	ldh a, [hBattleTurn]
	and a
	jr nz, .got_hp
	ld hl, wEnemyMonHP
.got_hp
	ld a, [hli]
	ld d, a
	ld a, [hli]
	ld e, a
	ld a, [hli]
	cp d
	jr nz, .not_full
	ld a, [hl]
	cp e
	jr z, .no_effect
.not_full
	push bc
	call .Animate
	pop bc
	ld b, 0
	farcall RestoreHP
	ld hl, RecoveredUsingText
	scf
	ret

.restore_pp
	call .SwitchTurn
	ld b, 0 ; a move that has none left goes first
	call FindMoveToRestorePP
	jr c, .found_move
	inc b
	call FindMoveToRestorePP
	ret nc
.found_move
	ld a, [hl]
	and PP_MASK
	add 5
	cp d
	jr c, .got_pp
	ld a, d
.got_pp
	ld b, a
	ld a, [hl]
	and PP_UP_MASK
	or b
	ld [hl], a
	ld b, a
	call RestorePartyMonPP
	call .SwitchTurn
	call .Animate
	call .SwitchTurn
	ld hl, BattleText_UserRecoveredPPUsing
	scf
	ret

.Animate:
	farcall EmptyBattleTextbox
	ld a, 1 ; eating a Berry
	ld [wBattleAnimParam], a
	farjp PlayHeldItemAnim

FindMoveToRestorePP:
; Find the user's first move with no PP, or if b is 1, the first one missing any.
; Return carry if there is one, with its slot in c, its maximum PP in d and
; the address of its PP in hl.
	ld c, 0
.loop
	ld hl, wBattleMonMoves
	ldh a, [hBattleTurn]
	and a
	jr z, .got_moves
	ld hl, wEnemyMonMoves
.got_moves
	ld d, 0
	ld e, c
	add hl, de
	ld a, [hl]
	and a
	ret z

	assert wBattleMonPP - wBattleMonMoves == wEnemyMonPP - wEnemyMonMoves
	ld de, wBattleMonPP - wBattleMonMoves
	add hl, de
	call .GetMaxPP
	ld a, [hl]
	and PP_MASK
	jr z, .found
	bit 0, b
	jr z, .next
	cp d
	ret c
.next
	inc c
	ld a, c
	cp NUM_MOVES
	jr c, .loop
	ret

.found
	scf
	ret

.GetMaxPP:
; Return the maximum PP in d of move a, whose PP is at hl. Same sums as ComputeMaxPP.
	push hl
	push bc
	ld hl, Moves + MOVE_PP - MOVE_LENGTH
	ld bc, MOVE_LENGTH
	call AddMoveTimes
	ld a, BANK(Moves)
	call GetFarByte
	pop bc
	pop hl
	ld d, a
	ld e, -1
.divide
	inc e
	sub 5
	jr nc, .divide
	ld a, e
	cp 8
	jr c, .got_step
	ld e, 7
.got_step
	ld a, [hl]
	and PP_UP_MASK
	rlca
	rlca
	ret z
.add_step
	push af
	ld a, d
	add e
	ld d, a
	pop af
	dec a
	jr nz, .add_step
	ret

RestorePartyMonPP:
; Copy PP value b of the user's move c, whose battle PP is at hl, to its party struct.
	ld a, BATTLE_VARS_SUBSTATUS5
	push hl
	call GetBattleVar
	pop hl
	bit SUBSTATUS_TRANSFORMED, a
	ret nz

	ld de, wBattleMonMoves - wBattleMonPP
	add hl, de
	ld e, [hl]
	ldh a, [hBattleTurn]
	and a
	ld a, MON_MOVES
	jr z, .player
	ld a, [wBattleMode]
	dec a
	jr z, .wild
	ld a, MON_MOVES
	call OTPartyAttr
	jr .got_moves
.player
	call BattlePartyAttr
.got_moves
	ld a, e
	ld de, MON_PP - MON_MOVES
	jr .check
.wild
	ld a, e
	ld hl, wWildMonMoves
	ld de, wWildMonPP - wWildMonMoves
.check
; A move learned with Mimic isn't in the party struct.
	push bc
	ld b, 0
	add hl, bc
	pop bc
	cp [hl]
	ret nz
	add hl, de
	ld [hl], b
	ret
