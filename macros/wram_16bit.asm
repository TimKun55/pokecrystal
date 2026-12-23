MACRO wram_conversion_table
; \1: label prefix, \2: constant prefix
; The table must start at a multiple of $100.
	assert \2_ENTRIES < \2_MINIMUM_RESERVED_INDEX, "\1: entries and reserved IDs overlap"
	assert \2_ENTRIES % 4 == 0, "\1: entry count must be a multiple of 4"
	assert \2_CACHE_SIZE & (\2_CACHE_SIZE - 1) == 0, "\1: cache size must be a power of 2"
	assert \2_SAVED_RECENT_INDEXES & (\2_SAVED_RECENT_INDEXES - 1) == 0, "\1: recent ID count must be a power of 2"
\1::
\1UsedSlots:: db
\1LastAllocatedIndex:: db ; position in \1LastAllocated
\1Entries:: ds 2 * \2_ENTRIES
\1EntriesEnd::
; Everything after the entries ends exactly at the end of a page.
	DEF ___table_size = 2 + 2 * \2_ENTRIES + \2_CACHE_SIZE + \2_LOCKED_ENTRIES + \2_SAVED_RECENT_INDEXES
	ds LOW(-___table_size)
\1EntryCache:: ds \2_CACHE_SIZE
\1LockedEntries:: ds \2_LOCKED_ENTRIES
\1LastAllocated:: ds \2_SAVED_RECENT_INDEXES
\1End::
ENDM
