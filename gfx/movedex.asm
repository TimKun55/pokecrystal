; entries correspond to types (see constants/type_constants.asm)
MovedexTypeIconGFX:
	table_width 4 tiles
INCBIN "gfx/movedex/type_icons/normal.2bpp"
INCBIN "gfx/movedex/type_icons/fighting.2bpp"
INCBIN "gfx/movedex/type_icons/flying.2bpp"
INCBIN "gfx/movedex/type_icons/poison.2bpp"
INCBIN "gfx/movedex/type_icons/ground.2bpp"
INCBIN "gfx/movedex/type_icons/rock.2bpp"
INCBIN "gfx/movedex/type_icons/bug.2bpp"
INCBIN "gfx/movedex/type_icons/ghost.2bpp"
INCBIN "gfx/movedex/type_icons/steel.2bpp"
INCBIN "gfx/movedex/type_icons/fire.2bpp"
INCBIN "gfx/movedex/type_icons/water.2bpp"
INCBIN "gfx/movedex/type_icons/grass.2bpp"
INCBIN "gfx/movedex/type_icons/electric.2bpp"
INCBIN "gfx/movedex/type_icons/psychic.2bpp"
INCBIN "gfx/movedex/type_icons/ice.2bpp"
INCBIN "gfx/movedex/type_icons/dragon.2bpp"
INCBIN "gfx/movedex/type_icons/dark.2bpp"
INCBIN "gfx/movedex/type_icons/fairy.2bpp"
	assert_table_length NUM_TYPES

MovedexPrevNextGFX:
INCBIN "gfx/movedex/prev_next.2bpp"

MovedexFrameGFX:
INCBIN "gfx/movedex/frame.2bpp"

; track, slider (sprite), up arrow, down arrow
MovedexScrollBarGFX:
INCBIN "gfx/movedex/scroll_bar.2bpp"

; SELECT (3 tiles), number (4 tiles), A-Z (4 tiles)
MovedexSortPromptGFX:
INCBIN "gfx/movedex/num_az.2bpp"

; 123 (3 tiles), ABC (3 tiles)
MovedexSortModeGFX:
INCBIN "gfx/movedex/sort_mode.2bpp"
