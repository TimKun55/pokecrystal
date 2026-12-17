; What Elm sends to the PC for each Movedex milestone

ElmMovedexGifts:
; entries correspond to EVENT_ELM_MOVEDEX_* constants
	table_width 2
	dw .Seen50
	dw .Seen100
	dw .Seen150
	dw .Seen200
	dw .SeenAll
	dw .Normal
	dw .Fighting
	dw .Flying
	dw .Poison
	dw .Ground
	dw .Rock
	dw .Bug
	dw .Ghost
	dw .Steel
	dw .Fire
	dw .Water
	dw .Grass
	dw .Electric
	dw .Psychic
	dw .Ice
	dw .Dragon
	dw .Dark
	dw .Fairy
	assert_table_length NUM_ELM_MILESTONES

; number of items, then each item and its quantity
.Seen50:
	db 1
	db RARE_CANDY, 5

.Seen100:
	db 1
	db RARE_CANDY, 10

.Seen150:
	db 1
	db RARE_CANDY, 20

.Seen200:
	db 2
	db RARE_CANDY, 30
	db PP_UP, 5

.SeenAll:
	db 8
	db RARE_CANDY, 30
	db HP_UP, 10
	db PROTEIN, 10
	db IRON, 10
	db CARBOS, 10
	db CALCIUM, 10
	db ZINC, 10
	db PP_UP, 10

.Normal:
	db 2
	db PINK_BOW, 1
	db POMEG_BERRY, 20

.Fighting:
	db 2
	db BLACKBELT_I, 1
	db KELPSY_BERRY, 20

.Flying:
	db 2
	db SHARP_BEAK, 1
	db QUALOT_BERRY, 20

.Poison:
	db 2
	db POISON_BARB, 1
	db HONDEW_BERRY, 20

.Ground:
	db 2
	db SOFT_SAND, 1
	db GREPA_BERRY, 20

.Rock:
	db 2
	db HARD_STONE, 1
	db TAMATO_BERRY, 20

.Bug:
	db 2
	db SILVERPOWDER, 1
	db POMEG_BERRY, 20

.Ghost:
	db 2
	db SPELL_TAG, 1
	db KELPSY_BERRY, 20

.Steel:
	db 2
	db METAL_COAT, 1
	db QUALOT_BERRY, 20

.Fire:
	db 2
	db CHARCOAL, 1
	db HONDEW_BERRY, 20

.Water:
	db 2
	db MYSTIC_WATER, 1
	db GREPA_BERRY, 20

.Grass:
	db 2
	db MIRACLE_SEED, 1
	db TAMATO_BERRY, 20

.Electric:
	db 2
	db MAGNET, 1
	db POMEG_BERRY, 20

.Psychic:
	db 2
	db TWISTEDSPOON, 1
	db KELPSY_BERRY, 20

.Ice:
	db 2
	db NEVERMELTICE, 1
	db QUALOT_BERRY, 20

.Dragon:
	db 2
	db DRAGON_FANG, 1
	db HONDEW_BERRY, 20

.Dark:
	db 2
	db BLACKGLASSES, 1
	db GREPA_BERRY, 20

.Fairy:
	db 2
	db POLKADOT_BOW, 1
	db TAMATO_BERRY, 20
