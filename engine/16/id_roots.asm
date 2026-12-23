; Every place in RAM that can hold a species or move ID.
; An ID kept anywhere else must be locked, or it can be reused for something else.
; Values that are not IDs are harmless here.

DEF ___id_root_total = 0
PokemonIDRoots:
	id_root wPartyMon1Species, PARTY_LENGTH, PARTYMON_STRUCT_LENGTH
	id_root wOTPartyMon1Species, PARTY_LENGTH, PARTYMON_STRUCT_LENGTH
	id_root wBreedMon1Species, 2, wBreedMon2Species - wBreedMon1Species
	id_root wEggMonSpecies
	id_root wRoamMon1Species, 3, wRoamMon2Species - wRoamMon1Species
	id_root wBugContestFirstPlaceMon, 4, wBugContestSecondPlaceMon - wBugContestFirstPlaceMon
	id_root wBugContestSecondPartySpecies
	id_root wContestMonSpecies
	id_root wBufferMonSpecies
	id_root wBufferMonAltSpecies
	id_root wTempMonSpecies
	id_root wOddEggSpecies
	id_root wBattleMonSpecies
	id_root wEnemyMonSpecies
	id_root wTempEnemyMonSpecies, 2 ; and wTempBattleMonSpecies
	id_root wTempWildMonSpecies
	id_root wBT_OTTempMon1Species, BATTLETOWER_PARTY_LENGTH, wBT_OTTempMon2 - wBT_OTTempMon1
	id_root wBT_OTMon1Species, BATTLETOWER_PARTY_LENGTH, wBT_OTMon2 - wBT_OTMon1
	id_root wEvolutionOldSpecies, 2 ; and wEvolutionNewSpecies
	id_root wPlayerTrademonSpecies
	id_root wOTTrademonSpecies
	id_root wLinkTradeSendmonSpecies, 2 ; and wLinkTradeGetmonSpecies
	id_root wOverworldMoveSpecies
	id_root wFollowerSpecies
	id_root wPokeAnimSpecies
	id_root wPokeAnimSpeciesOrUnown
	id_root wNamedObjectIndex ; and wTempSpecies, wTempIconSpecies
	id_root hCurPartySpecies
	id_root hCurSpecies
	id_root hScriptVar
	id_roots_end MON_TABLE

DEF ___id_root_total = 0
MoveIDRoots:
	move_roots wPartyMon1Moves, PARTY_LENGTH, PARTYMON_STRUCT_LENGTH
	move_roots wOTPartyMon1Moves, PARTY_LENGTH, PARTYMON_STRUCT_LENGTH
	move_roots wBreedMon1Moves, 2, wBreedMon2Moves - wBreedMon1Moves
	move_roots wEggMonMoves
	move_roots wContestMonMoves
	move_roots wBufferMonMoves
	move_roots wTempMonMoves
	move_roots wOddEggMoves
	move_roots wBattleMonMoves
	move_roots wEnemyMonMoves
	move_roots wWildMonMoves
	move_roots wPlayerUsedMoves
	move_roots wListMoves_MoveIndicesBuffer

	move_roots wBT_OTTempMon1Moves, BATTLETOWER_PARTY_LENGTH, wBT_OTTempMon2 - wBT_OTTempMon1
	move_roots wBT_OTMon1Moves, BATTLETOWER_PARTY_LENGTH, wBT_OTMon2 - wBT_OTMon1
	id_root wPlayerMoveStructAnimation
	id_root wEnemyMoveStructAnimation
	id_root wUnusedPlayerLockedMove
	id_root wCurPlayerMove, 2 ; and wCurEnemyMove
	id_root wDisabledMove, 2 ; and wEnemyDisabledMove
	id_root wLastPlayerCounterMove, 2 ; and wLastEnemyCounterMove
	id_root wLastPlayerMove, 2 ; and wLastEnemyMove
	id_root wPlayerTrappingMove, 2 ; and wEnemyTrappingMove
	id_root wPutativeTMHMMove
	DEF ___id_root_offset = 1
	id_root wd002, 32 ; move reminder's list
	DEF ___id_root_offset = 0
	id_root wNamedObjectIndex
	id_root hCurSpecies
	id_root hScriptVar
	id_roots_end MOVE_TABLE
