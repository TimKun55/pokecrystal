; hLinkMode
	const_def
	const LINK_NULL        ; 0
	const LINK_TRADECENTER ; 1
	const LINK_COLOSSEUM   ; 2

; wChosenCableClubRoom
	const_def
	const CABLECLUBROOM_NULL        ; 0
	const CABLECLUBROOM_TRADECENTER ; 1
	const CABLECLUBROOM_COLOSSEUM   ; 2

; hSerialReceive high nybbles
DEF SERIAL_TRADECENTER EQU $70
DEF SERIAL_BATTLE      EQU $80

DEF ESTABLISH_CONNECTION_WITH_INTERNAL_CLOCK EQU $01
DEF ESTABLISH_CONNECTION_WITH_EXTERNAL_CLOCK EQU $02

; hSerialConnectionStatus
DEF USING_EXTERNAL_CLOCK       EQU $01
DEF USING_INTERNAL_CLOCK       EQU $02
DEF CONNECTION_NOT_ESTABLISHED EQU $ff

; length of a patch list
DEF SERIAL_PATCH_LIST_LENGTH          EQU 200
; size of the patch area (offsets into this area may not have special values)
DEF SERIAL_PATCH_DATA_SIZE            EQU $fc
; signals the start of an array of bytes transferred over the link cable
DEF SERIAL_PREAMBLE_BYTE              EQU $fd
; this byte is used when there is no data to send
DEF SERIAL_NO_DATA_BYTE               EQU $fe
; signals the end of one part of a patch list (there are two parts) for player/enemy party data
DEF SERIAL_PATCH_LIST_PART_TERMINATOR EQU $ff
; used to replace SERIAL_NO_DATA_BYTE
DEF SERIAL_PATCH_REPLACEMENT_BYTE     EQU $ff
; $1d and $1e replace SERIAL_PREAMBLE_BYTE and SERIAL_NO_DATA_BYTE in names ("7" and "8")
DEF SERIAL_NAME_REPLACEMENT_BYTE      EQU $1d

DEF SERIAL_PREAMBLE_LENGTH       EQU 6
DEF SERIAL_RN_PREAMBLE_LENGTH    EQU 7
DEF SERIAL_PATCH_PREAMBLE_LENGTH EQU 3
DEF SERIAL_RNS_LENGTH            EQU 10

DEF SERIAL_PADDING_LENGTH EQU 3

DEF SERIAL_MAIL_PREAMBLE_BYTE    EQU $20
DEF SERIAL_MAIL_PREAMBLE_LENGTH  EQU 5
; used to replace SERIAL_NO_DATA_BYTE
DEF SERIAL_MAIL_REPLACEMENT_BYTE EQU $21

; timeout duration after exchanging a byte
DEF SERIAL_LINK_BYTE_TIMEOUT EQU $5000

; Both games must send the same value (0 to 15) before they can enter a room.
; Change it whenever the format of the link data changes, so versions of the ROM
; that would misread each other cannot connect. It was 6 before 16-bit species,
; 7 before 16-bit moves, 8 before 46 species changed number, 9 before the 7 baby
; species were added, 10 before Ambipom, Lickilicky, Leafeon and Glaceon were,
; 11 before the 19 species from Sableye to Golurk were, 12 before the Alolan forms
; were, 13 before the Galarian forms were, 14 before the Hisuian and Paldean
; forms and the 10 species from Swablu to Volcarona were, and 15 before the 27
; moves from Double-Edge to Aura Sphere were. It is sent in 4 bits, so after 15 it
; went back to 4. Never use 5, which the games send first, or 6 to 15 again.
DEF LINK_VERSION EQU 4

; Each byte of the species list that is sent has the high byte of the species in
; its low bits, then bit 8 of each move, then a bit that marks an Egg.
DEF LINK_MOVES_F EQU 3 ; to 6
DEF LINK_EGG_F   EQU 7