PhoneScript_AnswerPhone_Male:
PhoneScript_AnswerPhone_Female:
	checktime DAY
	iftrue .Day
	checktime EVE | NITE
	iftrue .Nite
	phonetext .MornTexts
	promptbutton
	end

.Day:
	phonetext .DayTexts
	promptbutton
	end

.Nite:
	phonetext .NiteTexts
	promptbutton
	end

.MornTexts:
	table_width 3
	dba JackAnswerPhoneText
	dba BeverlyAnswerPhoneText
	dba HueyAnswerPhoneText
	dba JackAnswerPhoneText ; unused, no contact
	dba JackAnswerPhoneText ; unused, no contact
	dba GavenAnswerPhoneText
	dba BethAnswerPhoneText
	dba JoseAnswerPhoneText
	dba ReenaAnswerPhoneText
	dba JoeyAnswerPhoneText
	dba WadeAnswerPhoneText
	dba RalphAnswerPhoneText
	dba LizAnswerPhoneText
	dba AnthonyAnswerPhoneText
	dba ToddAnswerPhoneText
	dba GinaAnswerPhoneText
	dba IrwinAnswerPhoneText
	dba ArnieAnswerPhoneText
	dba AlanAnswerPhoneText
	dba JackAnswerPhoneText ; unused, no contact
	dba DanaAnswerPhoneText
	dba ChadAnswerPhoneText
	dba DerekAnswerPhoneText
	dba TullyAnswerPhoneText
	dba BrentAnswerPhoneText
	dba TiffanyAnswerPhoneText
	dba VanceAnswerPhoneText
	dba WiltonAnswerPhoneText
	dba KenjiAnswerPhoneText
	dba ParryAnswerPhoneText
	dba ErinAnswerPhoneText
	assert_table_length NUM_PHONE_TRAINERS

.DayTexts:
	table_width 3
	dba JackAnswerPhoneDayText
	dba BeverlyAnswerPhoneDayText
	dba HueyAnswerPhoneDayText
	dba JackAnswerPhoneDayText ; unused, no contact
	dba JackAnswerPhoneDayText ; unused, no contact
	dba GavenAnswerPhoneDayText
	dba BethAnswerPhoneDayText
	dba JoseAnswerPhoneDayText
	dba ReenaAnswerPhoneDayText
	dba JoeyAnswerPhoneDayText
	dba WadeAnswerPhoneDayText
	dba RalphAnswerPhoneDayText
	dba LizAnswerPhoneDayText
	dba AnthonyAnswerPhoneDayText
	dba ToddAnswerPhoneDayText
	dba GinaAnswerPhoneDayText
	dba IrwinAnswerPhoneDayText
	dba ArnieAnswerPhoneDayText
	dba AlanAnswerPhoneDayText
	dba JackAnswerPhoneDayText ; unused, no contact
	dba DanaAnswerPhoneDayText
	dba ChadAnswerPhoneDayText
	dba DerekAnswerPhoneDayText
	dba TullyAnswerPhoneDayText
	dba BrentAnswerPhoneDayText
	dba TiffanyAnswerPhoneDayText
	dba VanceAnswerPhoneDayText
	dba WiltonAnswerPhoneDayText
	dba KenjiAnswerPhoneDayText
	dba ParryAnswerPhoneDayText
	dba ErinAnswerPhoneDayText
	assert_table_length NUM_PHONE_TRAINERS

.NiteTexts:
	table_width 3
	dba JackAnswerPhoneNiteText
	dba BeverlyAnswerPhoneNiteText
	dba HueyAnswerPhoneNiteText
	dba JackAnswerPhoneNiteText ; unused, no contact
	dba JackAnswerPhoneNiteText ; unused, no contact
	dba GavenAnswerPhoneNiteText
	dba BethAnswerPhoneNiteText
	dba JoseAnswerPhoneNiteText
	dba ReenaAnswerPhoneNiteText
	dba JoeyAnswerPhoneNiteText
	dba WadeAnswerPhoneNiteText
	dba RalphAnswerPhoneNiteText
	dba LizAnswerPhoneNiteText
	dba AnthonyAnswerPhoneNiteText
	dba ToddAnswerPhoneNiteText
	dba GinaAnswerPhoneNiteText
	dba IrwinAnswerPhoneNiteText
	dba ArnieAnswerPhoneNiteText
	dba AlanAnswerPhoneNiteText
	dba JackAnswerPhoneNiteText ; unused, no contact
	dba DanaAnswerPhoneNiteText
	dba ChadAnswerPhoneNiteText
	dba DerekAnswerPhoneNiteText
	dba TullyAnswerPhoneNiteText
	dba BrentAnswerPhoneNiteText
	dba TiffanyAnswerPhoneNiteText
	dba VanceAnswerPhoneNiteText
	dba WiltonAnswerPhoneNiteText
	dba KenjiAnswerPhoneNiteText
	dba ParryAnswerPhoneNiteText
	dba ErinAnswerPhoneNiteText
	assert_table_length NUM_PHONE_TRAINERS

PhoneScript_GreetPhone_Male:
PhoneScript_GreetPhone_Female:
	checktime DAY
	iftrue .Day
	checktime EVE | NITE
	iftrue .Nite
	phonetext .MornTexts
	promptbutton
	end

.Day:
	phonetext .DayTexts
	promptbutton
	end

.Nite:
	phonetext .NiteTexts
	promptbutton
	end

.MornTexts:
	table_width 3
	dba JackGreetText
	dba BeverlyGreetText
	dba HueyGreetText
	dba JackGreetText ; unused, no contact
	dba JackGreetText ; unused, no contact
	dba GavenGreetText
	dba BethGreetText
	dba JoseGreetText
	dba ReenaGreetText
	dba JoeyGreetText
	dba WadeGreetText
	dba RalphGreetText
	dba LizGreetText
	dba AnthonyGreetText
	dba ToddGreetText
	dba GinaGreetText
	dba IrwinGreetText
	dba ArnieGreetText
	dba AlanGreetText
	dba JackGreetText ; unused, no contact
	dba DanaGreetText
	dba ChadGreetText
	dba DerekGreetText
	dba TullyGreetText
	dba BrentGreetText
	dba TiffanyGreetText
	dba VanceGreetText
	dba WiltonGreetText
	dba KenjiGreetText
	dba ParryGreetText
	dba ErinGreetText
	assert_table_length NUM_PHONE_TRAINERS

.DayTexts:
	table_width 3
	dba JackGreetDayText
	dba BeverlyGreetDayText
	dba HueyGreetDayText
	dba JackGreetDayText ; unused, no contact
	dba JackGreetDayText ; unused, no contact
	dba GavenGreetDayText
	dba BethGreetDayText
	dba JoseGreetDayText
	dba ReenaGreetDayText
	dba JoeyGreetDayText
	dba WadeGreetDayText
	dba RalphGreetDayText
	dba LizGreetDayText
	dba AnthonyGreetDayText
	dba ToddGreetDayText
	dba GinaGreetDayText
	dba IrwinGreetDayText
	dba ArnieGreetDayText
	dba AlanGreetDayText
	dba JackGreetDayText ; unused, no contact
	dba DanaGreetDayText
	dba ChadGreetDayText
	dba DerekGreetDayText
	dba TullyGreetDayText
	dba BrentGreetDayText
	dba TiffanyGreetDayText
	dba VanceGreetDayText
	dba WiltonGreetDayText
	dba KenjiGreetDayText
	dba ParryGreetDayText
	dba ErinGreetDayText
	assert_table_length NUM_PHONE_TRAINERS

.NiteTexts:
	table_width 3
	dba JackGreetNiteText
	dba BeverlyGreetNiteText
	dba HueyGreetNiteText
	dba JackGreetNiteText ; unused, no contact
	dba JackGreetNiteText ; unused, no contact
	dba GavenGreetNiteText
	dba BethGreetNiteText
	dba JoseGreetNiteText
	dba ReenaGreetNiteText
	dba JoeyGreetNiteText
	dba WadeGreetNiteText
	dba RalphGreetNiteText
	dba LizGreetNiteText
	dba AnthonyGreetNiteText
	dba ToddGreetNiteText
	dba GinaGreetNiteText
	dba IrwinGreetNiteText
	dba ArnieGreetNiteText
	dba AlanGreetNiteText
	dba JackGreetNiteText ; unused, no contact
	dba DanaGreetNiteText
	dba ChadGreetNiteText
	dba DerekGreetNiteText
	dba TullyGreetNiteText
	dba BrentGreetNiteText
	dba TiffanyGreetNiteText
	dba VanceGreetNiteText
	dba WiltonGreetNiteText
	dba KenjiGreetNiteText
	dba ParryGreetNiteText
	dba ErinGreetNiteText
	assert_table_length NUM_PHONE_TRAINERS

PhoneScript_Generic_Male:
PhoneScript_Generic_Female:
	phonetext .Texts
	promptbutton
	end

.Texts:
	table_width 3
	dba JackGenericText
	dba BeverlyGenericText
	dba JackGenericText ; unused, PHONE_SAILOR_HUEY never uses this
	dba JackGenericText ; unused, no contact
	dba JackGenericText ; unused, no contact
	dba GavenGenericText
	dba BethGenericText
	dba JoseGenericText
	dba ReenaGenericText
	dba JoeyGenericText
	dba WadeGenericText
	dba RalphGenericText
	dba LizGenericText
	dba AnthonyGenericText
	dba ToddGenericText
	dba GinaGenericText
	dba JackGenericText ; unused, PHONE_JUGGLER_IRWIN never uses this
	dba ArnieGenericText
	dba AlanGenericText
	dba JackGenericText ; unused, no contact
	dba DanaGenericText
	dba ChadGenericText
	dba DerekGenericText
	dba TullyGenericText
	dba BrentGenericText
	dba TiffanyGenericText
	dba VanceGenericText
	dba WiltonGenericText
	dba JackGenericText ; unused, PHONE_BLACKBELT_KENJI never uses this
	dba ParryGenericText
	dba ErinGenericText
	assert_table_length NUM_PHONE_TRAINERS

PhoneScript_MonFlavorText:
	special RandomPhoneMon
	random 2
	ifequal $0, .TooEnergetic
	farwritetext UnknownGenericText
	promptbutton
	farsjump PhoneScript_HangUpText_Male

.TooEnergetic:
	farsjump .unnecessary

.unnecessary
	farwritetext UnknownTougherThanEverText
	promptbutton
	farsjump PhoneScript_HangUpText_Male

GrandmaString: db "Grandma@"
GrandpaString: db "Grandpa@"
MumString: db "Mum@"
DadString: db "Dad@"
SisterString: db "Sister@"
BrotherString: db "Brother@"
