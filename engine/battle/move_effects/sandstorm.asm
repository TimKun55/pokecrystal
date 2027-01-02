BattleCommand_StartSandstorm:
	ld b, WEATHER_SANDSTORM
	ld hl, SandstormBrewedText
	jmp StartWeather
