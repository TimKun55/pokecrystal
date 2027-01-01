LoadQuestionMarkPic:
	ld hl, .QuestionMarkLZ
	ld de, sScratch
	jmp Decompress

.QuestionMarkLZ:
INCBIN "gfx/pokedex/question_mark.2bpp.lz"
