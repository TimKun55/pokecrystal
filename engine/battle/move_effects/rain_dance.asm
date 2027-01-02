BattleCommand_StartRain:
	ld b, WEATHER_RAIN
	ld hl, DownpourText
	; fallthrough

StartWeather:
; Start weather b for 5 turns and print the text at hl. Fails if it is already active.
	ld a, [wBattleWeather]
	cp b
	jr z, .failed

	ld a, b
	ld [wBattleWeather], a
	ld a, 5
	ld [wWeatherCount], a
	call AnimateCurrentMove ; preserves hl
	jmp StdBattleTextbox

.failed
	call AnimateFailedMove
	jmp PrintButItFailed
