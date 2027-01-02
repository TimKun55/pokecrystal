BattleCommand_StartHail:
	ld b, WEATHER_HAIL
	ld hl, ItStartedToHailText
	jmp StartWeather
