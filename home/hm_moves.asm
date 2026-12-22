IsHM::
; Return carry if TM/HM number a is an HM.
	cp HM01
	jr c, .NotHM
	cp MT01
	ret ; carry if below the tutor moves
.NotHM:
	and a
	ret
