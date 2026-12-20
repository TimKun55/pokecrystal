MACRO fish_items
; item, rare item, rare item chance (% of hooked items)
	assert 0 <= (\3) && (\3) < 100, "rare item chance must be 0-99%"
	db ((\3) * 256 + 50) / 100, \2, \1
ENDM

FishItems:
; Items hooked by each rod (see FishGroups item chances in data/wild/fish.asm)
	fish_items PEARL,      NO_ITEM,          0 ; Old Rod
	fish_items BIG_PEARL,  NO_ITEM,          0 ; Good Rod
	fish_items BOTTLE_CAP, GOLD_BOTTLE_CAP, 30 ; Super Rod: 7% and 3% with a 10% item chance
