Signs:
	table_width 2
	dw WoodSignGFX
	dw CitySignGFX
	dw ForestSignGFX
	dw CaveSignGFX
	dw RouteSignGFX
	dw WaterSignGFX
	dw BuildingSignGFX
	assert_table_length NUM_SIGNS

WoodSignGFX:
INCBIN "gfx/signs/wood.2bpp.lz"

CitySignGFX:
INCBIN "gfx/signs/city.2bpp.lz"

ForestSignGFX:
INCBIN "gfx/signs/forest.2bpp.lz"

CaveSignGFX:
INCBIN "gfx/signs/cave.2bpp.lz"

RouteSignGFX:
INCBIN "gfx/signs/route.2bpp.lz"

WaterSignGFX:
INCBIN "gfx/signs/water.2bpp.lz"

BuildingSignGFX:
INCBIN "gfx/signs/building.2bpp.lz"

SignPals:
	table_width 1 palettes
INCLUDE "gfx/signs/signs.pal"
	assert_table_length NUM_SIGNS
