Marts:
; entries correspond to MART_* constants (see constants/mart_constants.asm)
	table_width 2
	dw MartCherrygrove
	dw MartCherrygroveDex
	dw MartViolet
	dw MartAzalea
	dw MartCianwood
	dw MartGoldenrod2F1
	dw MartGoldenrod2F2
	dw MartGoldenrod3F
	dw MartGoldenrod4F
	dw MartGoldenrod5F
	dw MartOlivine
	dw MartEcruteak
	dw MartMahogany1
	dw MartMahogany2
	dw MartBlackthorn
	dw MartBlackthornMadam
	dw MartLeagueGate
	dw MartViridian
	dw MartPewter
	dw MartCerulean
	dw MartLavender
	dw MartVermilion
	dw MartCeladon2F1
	dw MartCeladon2F2
	dw MartCeladon3F
	dw MartCeladon4F
	dw MartCeladon5F1
	dw MartCeladon5F2
	dw MartFuchsia
	dw MartSaffron
	dw MartMtMoon
	dw MartIndigoPlateau
	dw MartUnderground
	dw MartJohtoSafariZoneGate
	dw MartBattleTower1
	dw MartBattleTower2
	dw MartBattleTower3
	assert_table_length NUM_MARTS

MartCherrygrove:
	db 4 ; # items
	db POTION
	db ANTIDOTE
	db PARLYZ_HEAL
	db AWAKENING
	db -1 ; end

MartCherrygroveDex:
	db 5 ; # items
	db POKE_BALL
	db POTION
	db ANTIDOTE
	db PARLYZ_HEAL
	db AWAKENING
	db -1 ; end

MartViolet:
	db 10 ; # items
	db POKE_BALL
	db DUSK_BALL
	db POTION
	db ESCAPE_ROPE
	db ANTIDOTE
	db PARLYZ_HEAL
	db AWAKENING
	db X_ATTACK
	db X_SPEED
	db EON_MAIL
	db -1 ; end

MartAzalea:
	db 10 ; # items
	db CHARCOAL
	db POKE_BALL
	db POTION
	db SUPER_POTION
	db ESCAPE_ROPE
	db REPEL
	db ANTIDOTE
	db PARLYZ_HEAL
	db LEAF_STONE
	db LOVELY_MAIL
	db -1 ; end

MartCianwood:
	db 6 ; # items
	db NET_BALL
	db POTION
	db SUPER_POTION
	db HYPER_POTION
	db FULL_HEAL
	db REVIVE
	db -1 ; end

MartGoldenrod2F1:
	db 9 ; # items
	db POTION
	db SUPER_POTION
	db ANTIDOTE
	db PARLYZ_HEAL
	db AWAKENING
	db BURN_HEAL
	db ICE_HEAL
	db FULL_HEAL
	db REVIVE
	db -1 ; end

MartGoldenrod2F2:
	db 9 ; # items
	db POKE_BALL
	db GREAT_BALL
	db DUSK_BALL
	db ESCAPE_ROPE
	db REPEL
	db POKE_DOLL
	db FLOWER_MAIL
	db MORPH_MAIL
	db DESTINY_KNOT
	db -1 ; end

MartGoldenrod3F:
	db 8 ; # items
	db X_SPEED
	db X_SP_ATK
	db X_SP_DEF
	db X_DEFEND
	db X_ATTACK
	db DIRE_HIT
	db GUARD_SPEC
	db X_ACCURACY
	db -1 ; end

MartGoldenrod4F:
	db 6 ; # items
	db HP_UP
	db PROTEIN
	db IRON
	db CALCIUM
	db ZINC
	db CARBOS
	db -1 ; end

MartGoldenrod5F:
	db 6 ; # items
	db FIRE_STONE
	db WATER_STONE
	db LEAF_STONE
	db THUNDERSTONE
	db ICE_STONE
	db SUN_STONE
	db -1 ; end

MartOlivine:
	db 10 ; # items
	db GREAT_BALL
	db NET_BALL
	db HYPER_POTION
	db ANTIDOTE
	db PARLYZ_HEAL
	db AWAKENING
	db ICE_HEAL
	db SUPER_REPEL
	db WATER_STONE
	db SURF_MAIL
	db -1 ; end

MartEcruteak:
	db 10 ; # items
	db POKE_BALL
	db GREAT_BALL
	db POTION
	db SUPER_POTION
	db ANTIDOTE
	db PARLYZ_HEAL
	db AWAKENING
	db BURN_HEAL
	db ICE_HEAL
	db REVIVE
	db -1 ; end

MartMahogany1:
	db 4 ; # items
	db TINYMUSHROOM
	db SLOWPOKETAIL
	db POKE_BALL
	db POTION
	db -1 ; end

MartMahogany2:
	db 10 ; # items
	db RAGECANDYBAR
	db GREAT_BALL
	db SUPER_POTION
	db HYPER_POTION
	db ANTIDOTE
	db PARLYZ_HEAL
	db SUPER_REPEL
	db REVIVE
	db FIRE_STONE
	db FLOWER_MAIL
	db -1 ; end

MartBlackthorn:
	db 10 ; # items
	db GREAT_BALL
	db ULTRA_BALL
	db DUSK_BALL
	db HYPER_POTION
	db MAX_POTION
	db FULL_HEAL
	db REVIVE
	db THUNDERSTONE
	db MAX_REPEL
	db X_ATTACK
	db -1 ; end
	
MartBlackthornMadam:
	db 6 ; # items
	db KINGS_ROCK
	db METAL_COAT
	db DRAGON_SCALE
	db UP_GRADE
	db RAZOR_FANG
	db RAZOR_CLAW
	db -1 ; end

MartLeagueGate:
	db 4 ; # items
	db HYPER_POTION
	db FULL_HEAL
	db REVIVE
	db SUPER_REPEL
	db -1 ; end

MartViridian:
	db 10 ; # items
	db GREAT_BALL
	db ULTRA_BALL
	db HYPER_POTION
	db FULL_HEAL
	db REVIVE
	db ANTIDOTE
	db PARLYZ_HEAL
	db AWAKENING
	db BURN_HEAL
	db FLOWER_MAIL
	db -1 ; end

MartPewter:
	db 8 ; # items
	db GREAT_BALL
	db DUSK_BALL
	db HYPER_POTION
	db REVIVE
	db SUPER_REPEL
	db FULL_HEAL
	db MOON_STONE
	db MUSIC_MAIL
	db -1 ; end

MartCerulean:
	db 10 ; # items
	db GREAT_BALL
	db ULTRA_BALL
	db NET_BALL
	db HYPER_POTION
	db SUPER_REPEL
	db FULL_HEAL
	db X_DEFEND
	db X_ATTACK
	db DIRE_HIT
	db SURF_MAIL
	db -1 ; end

MartLavender:
	db 9 ; # items
	db GREAT_BALL
	db DUSK_BALL
	db HYPER_POTION
	db MAX_REPEL
	db ANTIDOTE
	db PARLYZ_HEAL
	db AWAKENING
	db BURN_HEAL
	db EON_MAIL
	db -1 ; end

MartVermilion:
	db 8 ; # items
	db GREAT_BALL
	db ULTRA_BALL
	db HYPER_POTION
	db REVIVE
	db PARLYZ_HEAL
	db AWAKENING
	db BURN_HEAL
	db LITEBLUEMAIL
	db -1 ; end

MartCeladon2F1:
	db 8 ; # items
	db POTION
	db SUPER_POTION
	db HYPER_POTION
	db MAX_POTION
	db FULL_RESTORE
	db REVIVE
	db SUPER_REPEL
	db MAX_REPEL
	db -1 ; end

MartCeladon2F2:
	db 10 ; # items
	db POKE_BALL
	db GREAT_BALL
	db ULTRA_BALL
	db ESCAPE_ROPE
	db FULL_HEAL
	db ANTIDOTE
	db BURN_HEAL
	db ICE_HEAL
	db AWAKENING
	db PARLYZ_HEAL
	db -1 ; end

MartCeladon3F:
	db 6 ; # items
	db FIRE_STONE
	db WATER_STONE
	db LEAF_STONE
	db THUNDERSTONE
	db ICE_STONE
	db MOON_STONE
	db -1 ; end

MartCeladon4F:
	db 9 ; # items
	db POKE_DOLL
	db FLOWER_MAIL
	db SURF_MAIL
	db LOVELY_MAIL
	db EON_MAIL
	db MORPH_MAIL
	db BLUESKY_MAIL
	db MUSIC_MAIL
	db MIRAGE_MAIL
	db -1 ; end

MartCeladon5F1:
	db 6 ; # items
	db HP_UP
	db PROTEIN
	db IRON
	db CALCIUM
	db ZINC
	db CARBOS
	db -1 ; end

MartCeladon5F2:
	db 8 ; # items
	db X_ACCURACY
	db GUARD_SPEC
	db DIRE_HIT
	db X_ATTACK
	db X_DEFEND
	db X_SPEED
	db X_SP_ATK
	db X_SP_DEF
	db -1 ; end

MartFuchsia:
	db 8 ; # items
	db GREAT_BALL
	db ULTRA_BALL
	db NET_BALL
	db HYPER_POTION
	db FULL_HEAL
	db MAX_REPEL
	db SUN_STONE
	db FLOWER_MAIL
	db -1 ; end

MartSaffron:
	db 10 ; # items
	db GREAT_BALL
	db ULTRA_BALL
	db HYPER_POTION
	db MAX_POTION
	db FULL_HEAL
	db X_ATTACK
	db X_DEFEND
	db X_SP_ATK
	db X_SP_DEF
	db MIRAGE_MAIL
	db -1 ; end

MartMtMoon:
	db 8 ; # items
	db POKE_BALL
	db POKE_DOLL
	db FRESH_WATER
	db SODA_POP
	db LEMONADE
	db REPEL
	db MOON_STONE
	db PORTRAITMAIL
	db -1 ; end

MartIndigoPlateau:
	db 7 ; # items
	db ULTRA_BALL
	db MAX_REPEL
	db HYPER_POTION
	db MAX_POTION
	db FULL_RESTORE
	db REVIVE
	db FULL_HEAL
	db -1 ; end

MartUnderground:
	db 4 ; # items
	db ENERGYPOWDER
	db ENERGY_ROOT
	db HEAL_POWDER
	db REVIVAL_HERB
	db -1 ; end

; BP marts (MARTTYPE_BP) list each item with its price in Battle Points.
MACRO bp_item
	assert 0 < (\2) && (\2) < 100, "BP prices must be 1-99"
	db \1, \2
ENDM

MartJohtoSafariZoneGate:
	db 5 ; # items
	db BLUESKY_MAIL
	db NET_BALL
	db DUSK_BALL
	db PARK_BALL
	db SAFARI_BALL
	db -1 ; end

MartBattleTower1:
	db 6 ; # items
	bp_item CHOICE_BAND,  40
	bp_item CHOICE_SPECS, 40
	bp_item WISE_GLASSES, 32
	bp_item MUSCLE_BAND,  32
	bp_item LIFE_ORB,     48
	bp_item LUCKY_EGG,    25
	db -1 ; end

MartBattleTower2:
	db 6 ; # items
	bp_item HP_UP,   1
	bp_item PROTEIN, 1
	bp_item IRON,    1
	bp_item CALCIUM, 1
	bp_item ZINC,    1
	bp_item CARBOS,  1
	db -1 ; end

MartBattleTower3:
	db 3 ; # items
	bp_item BOTTLE_CAP,      25
	bp_item GOLD_BOTTLE_CAP, 48
	bp_item MINT_LEAF,       25
	db -1 ; end

DefaultMart:
	db 2 ; # items
	db POKE_BALL
	db POTION
	db -1 ; end