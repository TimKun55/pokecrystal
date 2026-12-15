Phone_GenericCall_Male:
Phone_GenericCall_Female:
	special RandomPhoneMon
	random 2
	ifequal 0, .Bragging
	farscall PhoneScript_Generic_Male
	sjump Phone_FoundAMon_Male

.Bragging:
	sjump Phone_BraggingCall_Male

Phone_BraggingCall_Male:
Phone_BraggingCall_Female:
	scall Phone_WhosBragging_Male
	sjump Phone_FoundAMon_Male

Phone_FoundAMon_Male:
Phone_FoundAMon_Female:
	special RandomPhoneWildMon
	random 2
	ifequal 0, .GotAway
	scall Phone_WhoDefeatedMon_Male
	sjump PhoneScript_HangUpText_Male

.GotAway:
	sjump Phone_GotAwayCall_Male

Phone_GotAwayCall_Male:
Phone_GotAwayCall_Female:
	scall Phone_WhoLostAMon_Male
	sjump PhoneScript_HangUpText_Male

Phone_WhosBragging_Male:
Phone_WhosBragging_Female:
	phonetext .Texts
	promptbutton
	end

.Texts:
	table_width 3
	dba JackIntelligenceKeepsRisingText
	dba BeverlyMadeMonEvenCuterText
	dba JackIntelligenceKeepsRisingText ; unused, PHONE_SAILOR_HUEY never uses this
	dba JackIntelligenceKeepsRisingText ; unused, no contact
	dba JackIntelligenceKeepsRisingText ; unused, no contact
	dba GavenMonGreaterThanImaginedText
	dba BethExhilaratingRideText
	dba JoseMonsLeekHasADeliciousAromaText
	dba ReenaMonsIsAPerfectMatchText
	dba JoeyMonLookingSharperText
	dba WadeAreYourMonGrowingText
	dba RalphNeglectingKidsText
	dba LizMonAlwaysWantsToNuzzleText
	dba AnthonyMonAteSomeBerriesText
	dba ToddLooksCuteLikeMeText
	dba GinaGettingInSyncWithMonText
	dba JackIntelligenceKeepsRisingText ; unused, PHONE_JUGGLER_IRWIN never uses this
	dba ArnieMonIsSoCuteText
	dba AlanGettingStrongerText
	dba JackIntelligenceKeepsRisingText ; unused, no contact
	dba DanaTakingPhotosText
	dba ChadObservingWildText
	dba DerekCheekPinchingText
	dba TullyMonHasGrownText
	dba BrentRareTradeText
	dba TiffanyMonIsAdorableText
	dba VanceMonHasBecomeTougherText
	dba WiltonMonHasGrownText
	dba JackIntelligenceKeepsRisingText ; unused, PHONE_BLACKBELT_KENJI never uses this
	dba ParryNothingCanMatchText
	dba ErinMonIsMuchStrongerText
	assert_table_length NUM_PHONE_TRAINERS

Phone_WhoDefeatedMon_Male:
Phone_WhoDefeatedMon_Female:
	phonetext .Texts
	promptbutton
	end

.Texts:
	table_width 3
	dba JackDefeatedMonText
	dba BeverlyDefeatedMonText
	dba JackDefeatedMonText ; unused, PHONE_SAILOR_HUEY never uses this
	dba JackDefeatedMonText ; unused, no contact
	dba JackDefeatedMonText ; unused, no contact
	dba GavenDefeatedMonText
	dba BethDefeatedMonText
	dba JoseDefeatedMonText
	dba ReenaDefeatedMonText
	dba JoeyDefeatedMonText
	dba WadeDefeatedMonText
	dba RalphDefeatedMonText
	dba LizDefeatedMonText
	dba AnthonyDefeatedMonText
	dba ToddDefeatedMonText
	dba GinaDefeatedMonText
	dba JackDefeatedMonText ; unused, PHONE_JUGGLER_IRWIN never uses this
	dba ArnieDefeatedMonText
	dba AlanDefeatedMonText
	dba JackDefeatedMonText ; unused, no contact
	dba DanaDefeatedMonText
	dba ChadDefeatedMonText
	dba DerekDefeatedMonText
	dba TullyDefeatedMonText
	dba BrentDefeatedMonText
	dba TiffanyDefeatedMonText
	dba VanceDefeatedMonText
	dba WiltonDefeatedMonText
	dba JackDefeatedMonText ; unused, PHONE_BLACKBELT_KENJI never uses this
	dba ParryDefeatedMonText
	dba ErinDefeatedMonText
	assert_table_length NUM_PHONE_TRAINERS

Phone_WhoLostAMon_Male:
Phone_WhoLostAMon_Female:
	phonetext .Texts
	promptbutton
	end

.Texts:
	table_width 3
	dba JackLostAMonText
	dba BeverlyLostAMonText
	dba JackLostAMonText ; unused, PHONE_SAILOR_HUEY never uses this
	dba JackLostAMonText ; unused, no contact
	dba JackLostAMonText ; unused, no contact
	dba GavenLostAMonText
	dba BethLostAMonText
	dba JoseLostAMonText
	dba ReenaLostAMonText
	dba JoeyLostAMonText
	dba WadeLostAMonText
	dba RalphLostAMonText
	dba LizLostAMonText
	dba AnthonyLostAMonText
	dba ToddLostAMonText
	dba GinaLostAMonText
	dba JackLostAMonText ; unused, PHONE_JUGGLER_IRWIN never uses this
	dba ArnieLostAMonText
	dba AlanLostAMonText
	dba JackLostAMonText ; unused, no contact
	dba DanaLostAMonText
	dba ChadLostAMonText
	dba DerekLostAMonText
	dba TullyLostAMonText
	dba BrentLostAMonText
	dba TiffanyLostAMonText
	dba VanceLostAMonText
	dba WiltonLostAMonText
	dba JackLostAMonText ; unused, PHONE_BLACKBELT_KENJI never uses this
	dba ParryLostAMonText
	dba ErinLostAMonText
	assert_table_length NUM_PHONE_TRAINERS

PhoneScript_WantsToBattle_Male:
PhoneScript_WantsToBattle_Female:
	scall PhoneScript_RematchText_Male
	sjump PhoneScript_HangUpText_Male

PhoneScript_RematchText_Male:
PhoneScript_RematchText_Female:
	phonetext .Texts
	promptbutton
	end

.Texts:
	table_width 3
	dba JackBattleRematchText
	dba JackBattleRematchText ; unused, PHONE_POKEFAN_BEVERLY never uses this
	dba HueyBattleRematchText
	dba JackBattleRematchText ; unused, no contact
	dba JackBattleRematchText ; unused, no contact
	dba GavenBattleRematchText
	dba BethBattleRematchText
	dba JoseBattleRematchText
	dba ReenaBattleRematchText
	dba JoeyBattleRematchText
	dba WadeBattleRematchText
	dba RalphBattleRematchText
	dba LizBattleRematchText
	dba AnthonyBattleRematchText
	dba ToddBattleRematchText
	dba GinaBattleRematchText
	dba JackBattleRematchText ; unused, PHONE_JUGGLER_IRWIN never uses this
	dba ArnieBattleRematchText
	dba AlanBattleRematchText
	dba JackBattleRematchText ; unused, no contact
	dba DanaBattleRematchText
	dba ChadBattleRematchText
	dba JackBattleRematchText ; unused, PHONE_POKEFANM_DEREK never uses this
	dba TullyBattleRematchText
	dba BrentBattleRematchText
	dba TiffanyBattleRematchText
	dba VanceBattleRematchText
	dba WiltonBattleRematchText
	dba JackBattleRematchText ; unused, PHONE_BLACKBELT_KENJI never uses this
	dba ParryBattleRematchText
	dba ErinBattleRematchText
	assert_table_length NUM_PHONE_TRAINERS

LizWrongNumberScript:
	farwritetext LizWrongNumberText
	end

TiffanyItsAwful:
	farwritetext TiffanyItsAwfulText
	end

PhoneScript_HangUpText_Male:
PhoneScript_HangUpText_Female:
	phonetext .Texts
	end

.Texts:
	table_width 3
	dba JackHangUpText
	dba BeverlyHangUpText
	dba HueyHangUpText
	dba JackHangUpText ; unused, no contact
	dba JackHangUpText ; unused, no contact
	dba GavenHangUpText
	dba BethHangUpText
	dba JoseHangUpText
	dba ReenaHangUpText
	dba JoeyHangUpText
	dba WadeHangUpText
	dba RalphHangUpText
	dba LizHangUpText
	dba AnthonyHangUpText
	dba ToddHangUpText
	dba GinaHangUpText
	dba IrwinHangUpText
	dba ArnieHangUpText
	dba AlanHangUpText
	dba JackHangUpText ; unused, no contact
	dba DanaHangUpText
	dba ChadHangUpText
	dba DerekHangUpText
	dba TullyHangUpText
	dba BrentHangUpText
	dba TiffanyHangUpText
	dba VanceHangUpText
	dba WiltonHangUpText
	dba KenjiHangUpText
	dba ParryHangUpText
	dba ErinHangUpText
	assert_table_length NUM_PHONE_TRAINERS

Phone_CheckIfUnseenRare_Male:
Phone_CheckIfUnseenRare_Female:
	scall PhoneScriptRareWildMon
	iffalse .HangUp
	sjump Phone_GenericCall_Male

.HangUp:
	sjump PhoneScript_HangUpText_Male

PhoneScriptRareWildMon:
	special RandomUnseenWildMon
	end

PhoneScript_BugCatchingContest:
	readvar VAR_CALLERID
	ifequal PHONE_BUG_CATCHER_WADE, .Wade
	ifequal PHONE_POKEFANM_DEREK, .Derek

.Wade:
	farwritetext WadeBugCatchingContestText
	promptbutton
	sjump PhoneScript_HangUpText_Male

.Derek:
	farwritetext DerekBugCatchingContestText
	promptbutton
	sjump PhoneScript_HangUpText_Male

IrwinRocketRumorScript:
	farwritetext IrwinRocketTakeoverRumorText
	promptbutton
	sjump PhoneScript_HangUpText_Male

GinaRocketRumorScript:
	farwritetext GinaRocketTakeoverRumorText
	promptbutton
	sjump PhoneScript_HangUpText_Female

PhoneScript_FoundItem_Male:
	readvar VAR_CALLERID
	ifequal PHONE_BIRDKEEPER_JOSE, .Jose
	ifequal PHONE_BUG_CATCHER_WADE, .Wade
	ifequal PHONE_SCHOOLBOY_ALAN, .Alan
	ifequal PHONE_POKEFANM_DEREK, .Derek
	ifequal PHONE_FISHER_TULLY, .Tully
	ifequal PHONE_FISHER_WILTON, .Wilton

.Jose:
	farwritetext JoseFoundItemText
	end

.Wade:
	farwritetext WadeFoundItemText
	end

.Alan:
	farwritetext AlanFoundItemText
	end

.Derek:
	farwritetext DerekFoundItemText
	end

.Tully:
	farwritetext TullyFoundItemText
	end

.Wilton:
	farwritetext WiltonFoundItemText
	end

PhoneScript_FoundItem_Female:
	readvar VAR_CALLERID
	ifequal PHONE_POKEFAN_BEVERLY, .Beverly
	ifequal PHONE_PICNICKER_GINA, .Gina
	ifequal PHONE_LASS_DANA, .Dana
	ifequal PHONE_PICNICKER_TIFFANY, .Tiffany

.Beverly:
	farwritetext BeverlyFoundItemText
	end

.Gina:
	farwritetext GinaFoundItemText
	end

.Dana:
	farwritetext DanaFoundItemText
	end

.Tiffany:
	farwritetext TiffanyFoundItemText
	end

ToddItemScript:
	farwritetext ToddDepartmentStoreBargainSaleText
	promptbutton
	sjump PhoneScript_HangUpText_Male

KenjiCallingPhoneScript:
	farwritetext KenjiRemainDedicatedText
	promptbutton
	sjump PhoneScript_HangUpText_Male
