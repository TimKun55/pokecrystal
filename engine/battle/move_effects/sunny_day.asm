BattleCommand_StartSun:
	ld b, WEATHER_SUN
	ld hl, SunGotBrightText
	jr StartWeather
