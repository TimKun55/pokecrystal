PokemonNumbers::
	table_width 5
for n, 1, NUM_POKEMON + 1
	db "{03d:n}@@"
endr
	assert_table_length NUM_POKEMON
