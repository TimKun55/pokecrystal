; HM moves can't be forgotten

IsHM::
; Return carry if TM/HM number a is an HM.
	cp HM01
	jr c, .NotHM
	cp MT01
	ret ; carry if below the tutor moves
.NotHM:
	and a
	ret

IsHMMove::
	ld hl, .HMMoves
	ld de, 1
	jp IsInArray

.HMMoves:
	db CUT
	db FLY
	db SURF
	db STRENGTH
	db FLASH
	db WATERFALL
	db WHIRLPOOL
	db -1 ; end
