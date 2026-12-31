; these blocks all use COLL_CUT_TREE in one quadrant
CutTreeBlockPointers:
; tileset, block list pointer
	dbw TILESET_JOHTO,        .johto
	dbw TILESET_JOHTO_2,      .johto_2
	dbw TILESET_JOHTO_3,      .johto_3
	dbw TILESET_JOHTO_7,      .johto_7
	dbw TILESET_JOHTO_MODERN, .johto_modern
	dbw TILESET_INDIGO,       .indigo
	dbw TILESET_KANTO,        .kanto
	dbw TILESET_KANTO_2,      .kanto_2
	dbw TILESET_KANTO_3,      .kanto_3
	dbw TILESET_KANTO_4,      .kanto_4
	dbw TILESET_KANTO_5,      .kanto_5
	dbw TILESET_KANTO_6,      .kanto_6
	dbw TILESET_PARK,         .park
	dbw TILESET_SAFARI,       .safari
	dbw TILESET_FOREST,       .forest
	db -1 ; end

.johto:
; facing block, replacement block, animation
	db $03, $02, 1 ; grass
	db $c0, $d9, 0 ; tree
	db -1 ; end

.johto_2
.johto_3
.johto_modern
.kanto:
.kanto_2
.kanto_3
.kanto_4
.kanto_5
.kanto_6
; facing block, replacement block, animation
	db $03, $02, 1 ; grass
	db -1 ; end

.johto_7
; facing block, replacement block, animation
	db $03, $02, 1 ; grass
	db -1 ; end

.indigo
; facing block, replacement block, animation
	db $03, $02, 1 ; grass
	db $61, $88, 1 ; grass
	db $62, $64, 1 ; grass
	db -1 ; end

.park:
; facing block, replacement block, animation
	db $12, $03, 1 ; grass (NationalPark)
	db $03, $04, 1 ; grass (NationalPark)
	db -1 ; end

.safari:
; facing block, replacement block, animation
	db $01, $02, 1 ; grass (SafariZone)
	db $04, $01, 1 ; grass (SafariZone)
	db $20, $1c, 1 ; grass (SafariZone)
	db $21, $1d, 1 ; grass (SafariZone)
	db $22, $1e, 1 ; grass (SafariZone)
	db $23, $1f, 1 ; grass (SafariZone)
	db $24, $02, 1 ; grass (SafariZone)
	db $25, $02, 1 ; grass (SafariZone)
	db $26, $24, 1 ; grass (SafariZone)
	db $27, $25, 1 ; grass (SafariZone)
	db $28, $02, 1 ; grass (SafariZone)
	db $29, $02, 1 ; grass (SafariZone)
	db $2a, $28, 1 ; grass (SafariZone)
	db $2b, $29, 1 ; grass (SafariZone)
	db $46, $23, 1 ; grass (SafariZone)
	db -1 ; end

.forest:
; facing block, replacement block, animation
	db $1f, $42, 0 ; tree (IlexForest)
	db $02, $01, 1 ; grass (IlexForest)
	db $32, $0d, 1 ; grass (IlexForest)
	db $33, $12, 1 ; grass (IlexForest)
	db $36, $15, 1 ; grass (IlexForest)
	db $37, $16, 1 ; grass (IlexForest)
	db $5c, $74, 1 ; grass (ViridianForest)
	db $61, $75, 1 ; grass (ViridianForest)
	db $65, $62, 1 ; grass (ViridianForest)
	db $66, $60, 1 ; grass (ViridianForest)
	db $67, $58, 1 ; grass (ViridianForest)
	db $68, $59, 1 ; grass (ViridianForest)
	db -1 ; end


; these blocks all use COLL_WHIRLPOOL in one quadrant
WhirlpoolBlockPointers:
	dbw TILESET_JOHTO,   .johto
	dbw TILESET_JOHTO_3, .johto_3
	dbw TILESET_JOHTO_PEAK, .johto_peak
	db -1 ; end

.johto:
; facing block, replacement block, animation
	db $23, $26, 0
	db $9f, $21, 0
	db -1 ; end

.johto_3
; facing block, replacement block, animation
	db $23, $26, 0
	db -1 ; end

.johto_peak
; facing block, replacement block, animation
	db $2e, $30, 0
	db $2f, $30, 0
	db -1 ; end