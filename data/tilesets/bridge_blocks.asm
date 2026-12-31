; Blocks of TILESET_JOHTO_7 with bridge tiles in them.
; Bridge tiles have a copy 4 tiles later without the lightest color,
; which is drawn over the player when surfing.
BridgeBlocks:
; block, which tiles are a bridge (top two rows, bottom two rows)
	db $17, %11111111, %11111111
	db $24, %00000000, %00110011
	db $25, %00000000, %11001100
	db $26, %00110011, %00110011
	db $27, %11001100, %11001100
	db $28, %00110011, %00110011
	db $29, %11001100, %11001100
	db $2a, %00110011, %00110011
	db $2b, %11001100, %11001100
	db $2e, %11111111, %11111111
	db $2f, %11111111, %11111111
	db -1 ; end
