; The Movedex's status condition pages.
; The first five have a label in battle; the rest end when the battle does.
; Conditions that share a move's name are explained by that move instead.
; Each has a name, then up to 6 lines of 18 characters.

MovedexStatuses:
	table_width 2
	dw .Sleep
	dw .Poison
	dw .Burn
	dw .Frostbite
	dw .Paralysis
	dw .Confusion
	dw .Infatuation
	dw .Flinching
	dw .Trapped
	dw .NoEscape
	dw .Identified
	assert_table_length NUM_MOVEDEX_STATUSES

.Sleep:
	db   "Sleep@"
	db   "Can't move for 1-6"
	next "turns. Only Snore"
	next "and Sleep Talk can"
	next "be used.@"

.Poison:
	db   "Poison@"
	db   "Loses 1/8 of max"
	next "HP every turn."
	next "Bad poison starts"
	next "at 1/16 and grows."
	next "Poison and Steel-"
	next "types are immune.@"

.Burn:
	db   "Burn@"
	db   "Halves Atk, and"
	next "takes 1/8 of max"
	next "HP every turn."
	next "Fire-types are"
	next "immune.@"

.Frostbite:
	db   "Frostbite@"
	db   "Halves SpAtk, and"
	next "takes 1/8 of max"
	next "HP every turn."
	next "No effect on Ice-"
	next "types, or in sun."
	next "Fire may cure it.@"

.Paralysis:
	db   "Paralysis@"
	db   "Speed falls to 1/4"
	next "of normal."
	next "1 in 4 turns are"
	next "lost.@"

.Confusion:
	db   "Confusion@"
	db   "Lasts 1-4 turns."
	next "1 in 3 chance each"
	next "turn of hurting"
	next "itself instead of"
	next "moving. Ends when"
	next "switched out.@"

.Infatuation:
	db   "Infatuation@"
	db   "Can't attack half"
	next "of the time. Needs"
	next "opposite genders."
	next "Ends when either"
	next "one switches out.@"

.Flinching:
	db   "Flinching@"
	db   "Can't move for the"
	next "rest of the turn."
	next "Only happens when"
	next "hit before moving,"
	next "and not asleep.@"

.Trapped:
	db   "Trapped@"
	db   "Loses 1/16 of max"
	next "HP each turn, and"
	next "can't escape or"
	next "switch out."
	next "Lasts 2-5 turns or"
	next "until Rapid Spin.@"

.NoEscape:
	db   "No Escape@"
	db   "Can't run away or"
	next "switch out."
	next "Lasts until the"
	next "one that caused it"
	next "leaves.@"

.Identified:
	db   "Identified@"
	db   "Evasion boosts are"
	next "ignored. Normal"
	next "and Fighting moves"
	next "can hit Ghosts."
	next "Ends when switched"
	next "out.@"
