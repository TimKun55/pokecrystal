SECTION "Scratch", SRAM

UNION
sScratch:: ds $60 tiles

NEXTU
sEnemyFrontpicTileCount:: db
	ds 15 ; 16-byte aligned, so Get2bpp can copy the pic with GDMA
sPaddedEnemyFrontpic:: ds 7 * 7 tiles
ENDU

SECTION "SRAM Bank 0", SRAM

sPartyMail::
; sPartyMon1Mail - sPartyMon6Mail
for n, 1, PARTY_LENGTH + 1
sPartyMon{d:n}Mail:: mailmsg sPartyMon{d:n}Mail
endr

sPartyMailBackup::
; sPartyMon1MailBackup - sPartyMon6MailBackup
for n, 1, PARTY_LENGTH + 1
sPartyMon{d:n}MailBackup:: mailmsg sPartyMon{d:n}MailBackup
endr

sMailboxCount:: db
sMailboxes::
; sMailbox1 - sMailbox10
for n, 1, MAILBOX_CAPACITY + 1
sMailbox{d:n}:: mailmsg sMailbox{d:n}
endr

sMailboxCountBackup:: db
sMailboxesBackup::
; sMailbox1Backup - sMailbox10Backup
for n, 1, MAILBOX_CAPACITY + 1
sMailbox{d:n}Backup:: mailmsg sMailbox{d:n}Backup
endr

	ds 78 ; unused (old mysterygift entries)

	ds $30

sRTCStatusFlags:: db
sSoftwareRTC:: ds 5 ; hRTCDayHi-hRTCSeconds, used when "Real Time Clock" is Off
	ds 2
sLuckyNumberDay:: db
sLuckyIDNumber::  dw


SECTION "Saved Move Index Tables", SRAM

sMoveIndexTable:: ds wMoveIndexTableEnd - wMoveIndexTable
sBackupMoveIndexTable:: ds wMoveIndexTableEnd - wMoveIndexTable


SECTION "Backup Save", SRAM

sBackupOptions:: ds wOptionsEnd - wOptions

sBackupCheckValue1:: db ; loaded with SAVE_CHECK_VALUE_1, used to check save corruption

sBackupGameData::
sBackupPlayerData::  ds wPlayerDataEnd - wPlayerData
sBackupCurMapData::  ds wCurMapDataEnd - wCurMapData
sBackupPokemonData:: ds wPokemonDataEnd - wPokemonData
sBackupGameDataEnd::
sBackupSurfingMinigameHiScoreSRAM:: dw

; sBackupMoveIndexTable is in "Saved Move Index Tables"
sBackupPokemonIndexTable:: ds wPokemonIndexTableEnd - wPokemonIndexTable
sBackupIndexTablesChecksum:: dw ; covers both tables

	ds $86

sBackupChecksum:: dw

sBackupCheckValue2:: db ; loaded with SAVE_CHECK_VALUE_2, used to check save corruption

sStackTop:: dw

if DEF(_DEBUG)
sRTCHaltCheckValue:: dw
sSkipBattle:: db
sDebugTimeCyclesSinceLastCall:: db
sOpenedInvalidSRAM:: db
sIsBugMon:: db
endc


SECTION "Save", SRAM

sOptions:: ds wOptionsEnd - wOptions

sCheckValue1:: db ; loaded with SAVE_CHECK_VALUE_1, used to check save corruption

sGameData::
sPlayerData::  ds wPlayerDataEnd - wPlayerData
sCurMapData::  ds wCurMapDataEnd - wCurMapData
sPokemonData:: ds wPokemonDataEnd - wPokemonData
sGameDataEnd::
sSurfingMinigameHiScoreSRAM:: dw

; sMoveIndexTable is in "Saved Move Index Tables"
sPokemonIndexTable:: ds wPokemonIndexTableEnd - wPokemonIndexTable
sIndexTablesChecksum:: dw ; covers both tables

	ds $86

sChecksum:: dw

sCheckValue2:: db ; loaded with SAVE_CHECK_VALUE_2, used to check save corruption


SECTION "Box Metadata", SRAM

for n, 1, NUM_BOXES + 1
sNewBox{d:n}:: newbox sNewBox{d:n}
endr
sNewBoxEnd::

for n, 1, NUM_BOXES + 1
sBackupNewBox{d:n}:: newbox sBackupNewBox{d:n}
endr
sBackupNewBoxEnd::

sWritingBackup:: db ; 1 if we're saving, anything else if not.

	ds $51


SECTION "Link Battle Data", SRAM

sLinkBattleStats::
sLinkBattleWins::   dw
sLinkBattleLosses:: dw
sLinkBattleDraws::  dw

sLinkBattleRecord::
; sLinkBattleRecord1 - sLinkBattleRecord5
for n, 1, NUM_LINK_BATTLE_RECORDS + 1
sLinkBattleRecord{d:n}:: link_battle_record sLinkBattleRecord{d:n}
endr
sLinkBattleStatsEnd::


SECTION "SRAM Hall of Fame", SRAM

sHallOfFame::
; sHallOfFame1 - sHallOfFame29
for n, 1, NUM_HOF_TEAMS + 1
sHallOfFame{d:n}:: hall_of_fame sHallOfFame{d:n}
endr
sHallOfFameEnd::
	assert sHallOfFameEnd - sHallOfFame == HOF_LENGTH * NUM_HOF_TEAMS


SECTION "SRAM Crystal Data", SRAM

db ; unused (sGSBallFlag)

sCrystalData:: ds wCrystalDataEnd - wCrystalData

db ; unused (sGSBallFlagBackup)


SECTION "SRAM Battle Tower", SRAM

; Battle Tower data must be in SRAM because you can save and leave between battles
sBattleTowerChallengeState::
; 0: normal
; 2: battle tower
	db

sNrOfBeatenBattleTowerTrainers:: db
sBTChoiceOfLevelGroup:: db
; Battle Tower trainers are saved here, so nobody appears more than once
sBTTrainers:: ds BATTLETOWER_STREAK_LENGTH
sBattleTowerSaveFileFlags:: db
sBattleTowerReward:: db

sBTMonOfTrainers::
; team of previous trainer
; sBTMonPrevTrainer1 - sBTMonPrevTrainer3
for n, 1, BATTLETOWER_PARTY_LENGTH + 1
sBTMonPrevTrainer{d:n}:: dw ; species index
endr
; team of preprevious trainer
; sBTMonPrevPrevTrainer1 - sBTMonPrevPrevTrainer3
for n, 1, BATTLETOWER_PARTY_LENGTH + 1
sBTMonPrevPrevTrainer{d:n}:: dw ; species index
endr


SECTION "PokeDB Bank 1", SRAM

sNewBoxMons1:: pokedb sNewBoxMons1, MONDB_ENTRIES


SECTION "PokeDB Bank 2", SRAM

sNewBoxMons2:: pokedb sNewBoxMons2, MONDB_ENTRIES


ENDSECTION
