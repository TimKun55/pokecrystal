	object_const_def
	const MANIASHOUSE_ROCKER

ManiasHouse_MapScripts:
	def_scene_scripts

	def_callbacks

ManiaScript:
	faceplayer
	opentext
	checkevent EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	iftrue .default_postevent
	checkevent EVENT_GOT_SHUCKIE
	iftrue .alreadyhaveshuckie
	writetext ManiaText_AskLookAfterShuckle
	yesorno
	iffalse .refusetotakeshuckie
	special GiveShuckle
	iffalse .partyfull
	writetext ManiaText_TakeCareOfShuckle
	promptbutton
	waitsfx
	writetext ManiaText_GotShuckle
	playsound SFX_KEY_ITEM
	waitsfx
	closetext
	setevent EVENT_GOT_SHUCKIE
	end

.alreadyhaveshuckie
	checkflag ENGINE_GOT_SHUCKIE_TODAY
	iffalse .returnshuckie
	writetextend ManiaText_TakeCareOfShuckle

.partyfull
	writetextend ManiaText_PartyFull

.refusetotakeshuckie
	writetextend ManiaText_IfHeComesBack

.returnshuckie
	writetext ManiaText_CanIHaveMyMonBack
	yesorno
	iffalse .refused
	special ReturnShuckie
	ifequal SHUCKIE_WRONG_MON, .wrong
	ifequal SHUCKIE_REFUSED, .refused
	ifequal SHUCKIE_HAPPY, .superhappy
	ifequal SHUCKIE_FAINTED, .lastmon
	; SHUCKIE_RETURNED
	setevent EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	writetextend ManiaText_ThankYou

.wrong
	writetextend ManiaText_ShuckleNotThere

.lastmon
	writetextend ManiaText_ShuckleIsYourLastMon

.superhappy
	setevent EVENT_MANIA_TOOK_SHUCKIE_OR_LET_YOU_KEEP_HIM
	writetextend ManiaText_ShuckleLikesYou

.refused
	writetextend ManiaText_SameAsBeingRobbed

.default_postevent
	writetextend ManiaText_HappinessSpeech

ManiaText_AskLookAfterShuckle:
	ntag " Mania "
	text "I, I'm in shock!"

	para "A guy about your"
	line "age with piercing"
	cont "eyes and long hair"
	cont "came in."

	para "He scared me into"
	line "giving him my"
	cont "prized #mon!"

	para "I still have one"
	line "left, but what if"
	cont "he comes back?"

	para "You look strong."
	line "Could you look"
	cont "after my #mon"
	cont "for a while?"
	done

ManiaText_TakeCareOfShuckle:
	ntag " Mania "
	text "Oh, thank you!"

	para "Take good care of"
	line "it, please!"
	done

ManiaText_GotShuckle:
	text "<PLAYER> received a"
	line "#mon."
	done

ManiaText_PartyFull:
	text "Your #mon party"
	line "is full."
	done

ManiaText_IfHeComesBack:
	ntag " Mania "
	text "Oh, no… What'll"
	line "I do if he comes"
	cont "back?"
	done

ManiaText_CanIHaveMyMonBack:
	ntag " Mania "
	text "Hi! How's my #-"
	line "mon?"

	para "I think I'm safe"
	line "now, so may I have"
	cont "it back?"
	done

ManiaText_ThankYou:
	ntag " Mania "
	text "Thank you!"
	done

ManiaText_ShuckleNotThere:
	ntag " Mania "
	text "Hey, you don't"
	line "have my #mon"
	cont "with you."
	done

ManiaText_ShuckleLikesYou:
	ntag " Mania "
	text "My #mon has"
	line "come to like you."

	para "All right, you"
	line "should keep it."

	para "But promise to"
	line "be good to it!"
	done

ManiaText_SameAsBeingRobbed:
	ntag " Mania "
	text "Oh, no, no… That's"
	line "the same as being"
	cont "robbed."
	done

ManiaText_HappinessSpeech:
	ntag " Mania "
	text "For #mon, hap-"
	line "piness is being"
	cont "with a person who"
	cont "treats them well."
	done

ManiaText_ShuckleIsYourLastMon:
	ntag " Mania "
	text "If I take my #-"
	line "mon back, what are"
	cont "you going to use"
	cont "in battle?"
	done

ManiasHouse_MapEvents:

	def_warp_events
	warp_event  2,  7, CIANWOOD_CITY, 1
	warp_event  3,  7, CIANWOOD_CITY, 1

	def_coord_events

	def_bg_events

	def_object_events
	object_event  2,  4, SPRITE_ROCKER, SPRITEMOVEDATA_SPINRANDOM_SLOW, 0, 0, -1, -1, 0, OBJECTTYPE_SCRIPT, 0, ManiaScript, -1
