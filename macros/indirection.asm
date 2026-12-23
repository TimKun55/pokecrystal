; Usage:
; Table:
;	indirect_table <entry size>, <first index> (0 or 1)
;	indirect_entries <last index>, <far label> (omit the label for no data)
;	(repeat as needed)
;	indirect_table_end
; Each label's data must be followed by a .IndirectEnd label.

DEF ___indirect_size = 0

MACRO indirect_table
	assert ___indirect_size == 0, "the previous indirect table has no end"
	assert (\1) > 0 && (\1) <= $7fff, "invalid indirect table entry size"
	assert (\2) == 0 || (\2) == 1, "an indirect table must start at 0 or 1"
	DEF ___indirect_size = \1
	DEF ___indirect_index = \2
	dw (\1) | ((\2) << 15)
ENDM

MACRO indirect_entries
	assert ___indirect_size != 0, "no indirect table has been started"
	assert (\1) >= ___indirect_index, "indirect table indexes must ascend"
	DEF ___indirect_left = (\1) + 1 - ___indirect_index
	DEF ___indirect_index = (\1) + 1
	DEF ___indirect_offset = 0
	if _NARG > 1
		assert \2.IndirectEnd - \2 == ___indirect_size * ___indirect_left, "\2 has the wrong length"
	endc
	rept (___indirect_left + $fe) / $ff
		if ___indirect_left > $ff
			DEF ___indirect_count = $ff
		else
			DEF ___indirect_count = ___indirect_left
		endc
		db ___indirect_count
		if _NARG > 1
			dbw BANK(\2), \2 + ___indirect_offset
		else
			db 0, 0, 0
		endc
		DEF ___indirect_offset += ___indirect_count * ___indirect_size
		DEF ___indirect_left -= ___indirect_count
	endr
ENDM

MACRO indirect_table_end
	assert ___indirect_size != 0, "no indirect table has been started"
	db 0
	DEF ___indirect_size = 0
ENDM
