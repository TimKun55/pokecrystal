SECTION "HRAM", HRAM

hROMBankBackup:: db
hFarByte::
hTempBank:: db
hSRAMBank:: db

hRTCDayHi::   db
hRTCDayLo::   db
hRTCHours::   db
hRTCMinutes:: db
hRTCSeconds:: db

hWeatherRandom:: dw

; Addresses up to hSerialConnectionStatus ($ffcb) must not move:
; Voltorb Flip reads $ffa3 and $ffa4 directly, and the VC patch asserts $ffcb.
; Spare bytes before it hold single-byte variables only accessed with ldh.
hHours:: db
hDecompressedTileset:: db
hMinutes:: db
hMapAnims:: db
hSeconds:: db
hTileAnimFrame:: db

hLastTalked:: db

hVBlankCounter:: db

hWeatherFadeProgress:: db
hMapBorderBlock:: db

hROMBank:: db
hVBlank:: db
hMapEntryMethod:: db

hMenuReturn:: db
hSGB:: db

hJoypadReleased:: db
hJoypadPressed::  db
hJoypadDown::     db
hJoypadSum::      db
hJoyReleased::    db
hJoyPressed::     db
hJoyDown::        db
hJoyLast::        db

hInMenu:: db

hMapWidthPlus6:: db

hGraphicStartTile:: db
hMoveMon:: db

UNION
hMapObjectIndex:: db
hObjectStructIndex:: db
NEXTU
hConnectionStripLength:: db
hConnectedMapWidth:: db
ENDU

hEnemyMonSpeed:: dw

UNION
; math-related values

UNION
; inputs to Multiply
	ds 1
hMultiplicand:: ds 3
hMultiplier::   db
NEXTU
; result of Multiply
hProduct::      ds 4
NEXTU
; inputs to Divide
hDividend::     ds 4
hDivisor::      db
NEXTU
; results of Divide
hQuotient::     ds 4
hRemainder::    db
ENDU

hMathBuffer:: ds 5

NEXTU
; PrintNum scratch space
hPrintNumBuffer:: ds 10
ENDU

UNION
hUsedSpriteIndex:: db
hUsedSpriteTile::  db
NEXTU
hCurSpriteXCoord::   db
hCurSpriteYCoord::   db
hCurSpriteXPixel::   db
hCurSpriteYPixel::   db
hCurSpriteTile::     db
hCurSpriteOAMFlags:: db
ENDU

hMoneyTemp:: ds 3

hLCDCPointer::     db
hLYOverrideStart:: db
hLYOverrideEnd::   db

hDMATransfer:: db
hSerialReceivedNewData::     db
hSerialConnectionStatus::    db
hSerialIgnoringInitialData:: db
hSerialSend::                db
hSerialReceive::             db

hSCX::           db
hSCY::           db
hWX::            db
hWY::            db
hTilesPerCycle:: db
hBGMapMode::     db
hBGMapHalf:: ; used in newbox
hBGMapThird::    db
hBGMapAddress::  dw

hOAMUpdate:: db

hSPBuffer::  dw

hBGMapUpdate::    db
hBGMapTileCount:: db

hRandomAdd:: db
hRandomSub:: db

hBattleTurn::
; Which trainer's turn is it? 0: player, 1: opponent trainer
	db

hCGBPalUpdate:: db
hCGB::          db

hSystemBooted:: db

hFarCallSavedA:: db
hFarCallSavedHL::
hFarCallSavedL:: db
hFarCallSavedH:: db

hLCDInterruptFunction::
hFunctionInstruction:: db ; $c3 jp or $d9 reti
hFunctionTarget::
hFunctionTargetLo:: db
hFunctionTargetHi:: db

hDelayFrameLY:: db

hVBlankHookFunction::
	ds 1	; $00 [nop] (nothing)
			; $c3 [jp]
			; $c9 [ret]
	dw

hSurfingRedrawMode::   db
hSurfingRedrawDest::   dw
hSurfingVBCopySource:: dw
hSurfingVBCopyDest::   dw
hSurfingVBCopySize::   db
if DEF(_DEBUG)
hDebugRoomMenuPage:: ; the minigame can't run while this is in use
endc
hSurfingJoypadBuffer:: db
; Counts down once per VBlank and reloads to 2 whenever the minigame samples
; the held buttons, so input is polled once every three frames (Yellow's
; hFrameCounter use). It must not reuse hVBlankCounter: that is pokecrystal's
; frame clock, and overwriting it stalls DelayFrame.
hSurfingJoypadTimer:: db

; The most frequently accessed single-byte variables, moved from WRAM so
; every access can use ldh. Their whole WRAM bank is irrelevant here.
hCurPartySpecies:: db
hCurPartyMon:: db ; index of mon's party location (0-5)
hScriptVar:: db
hCurSpecies:: db
hCurItem:: db
hMonType:: db
hLinkMode:: db ; a LINK_* value for the link type
hCurPartyLevel:: db

ENDSECTION
