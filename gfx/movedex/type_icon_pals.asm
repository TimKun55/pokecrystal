; The two middle colors of each type icon.
; entries correspond to types (see constants/type_constants.asm)
MovedexTypeIconPals:
	table_width 2 * COLOR_SIZE
; NORMAL
	RGB 25, 25, 27
	RGB 20, 20, 23
; FIGHTING
	RGB 28, 20, 15
	RGB 21, 14, 09
; FLYING
	RGB 30, 22, 17
	RGB 16, 14, 19
; POISON
	RGB 27, 22, 24
	RGB 21, 15, 23
; GROUND
	RGB 31, 20, 10
	RGB 26, 10, 06
; ROCK
	RGB 26, 21, 22
	RGB 15, 15, 18
; BUG
	RGB 20, 26, 16
	RGB 09, 20, 11
; GHOST
	RGB 15, 15, 15
	RGB 10, 11, 11
; STEEL
	RGB 22, 25, 28
	RGB 12, 16, 20
; FIRE
	RGB 31, 20, 10
	RGB 26, 10, 06
; WATER
	RGB 18, 20, 27
	RGB 11, 15, 23
; GRASS
	RGB 20, 26, 16
	RGB 09, 20, 11
; ELECTRIC
	RGB 31, 28, 14
	RGB 26, 20, 00
; PSYCHIC
	RGB 30, 22, 24
	RGB 28, 15, 21
; ICE
	RGB 21, 25, 29
	RGB 14, 19, 25
; DRAGON
	RGB 24, 20, 30
	RGB 11, 20, 30
; DARK
	RGB 19, 16, 15
	RGB 12, 09, 09
; FAIRY
	RGB 31, 22, 29
	RGB 29, 11, 21
	assert_table_length NUM_TYPES
