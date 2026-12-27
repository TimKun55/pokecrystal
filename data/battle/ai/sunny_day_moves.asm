; AI_SMART encourages Sunny Day if it also knows these moves.

SunnyDayMoves:
; BUG: "Smart" AI does not encourage Sunny Day when it knows Solar Beam, Flame Wheel, or Moonlight during Sunny Day (see docs/bugs_and_glitches.md)
	dw FIRE_PUNCH
	dw FLAME_CHARGE
	dw EMBER
	dw FLAMETHROWER
	dw SOLARBEAM
	dw FIRE_SPIN
	dw FIRE_BLAST
	dw FLAME_WHEEL
	dw HEAT_WAVE
	dw SACRED_FIRE
	dw FLARE_BLITZ
	dw -1 ; end