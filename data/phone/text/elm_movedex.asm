ElmPhoneAskMovedexText:
	text "Oh, that reminds"
	line "me. Shall I check"
	cont "your Movedex?"
	done

ElmPhoneMovedexDeclinedText:
	text "OK! Call me any"
	line "time you'd like me"
	cont "to check it."
	done

ElmPhoneMovedexCountText:
	text "Let's see…"

	para "You've seen @"
	text_ram wStringBuffer3
	text ""
	line "of the {d:NUM_ATTACKS} moves"
	cont "so far."
	done

ElmPhoneMovedexUnder50Text:
	text "Every battle is a"
	line "chance to see new"
	cont "moves. Keep going!"
	done

ElmPhoneMovedex50Text:
	text "That's a good"
	line "start! Lyra will"
	cont "be pleased."
	done

ElmPhoneMovedex100Text:
	text "It's really coming"
	line "along! So is our"
	cont "research."
	done

ElmPhoneMovedex150Text:
	text "That's more than"
	line "half of them! I'm"
	cont "impressed."
	done

ElmPhoneMovedex200Text:
	text "Amazing! There"
	line "can't be many left"
	cont "to find now."
	done

ElmPhoneMovedexAllText:
	text "That's every move"
	line "there is! You've"
	cont "completed it!"
	done

ElmPhoneMilestoneText:
	text "You've reached a"
	line "milestone!"
	done

ElmPhoneMilestonesText:
	text "You've reached"
	line "@"
	text_ram wStringBuffer4
	text " milestones"
	cont "at once!"
	done

ElmPhoneGiftSentText:
	text "I'll send a gift"
	line "to your PC."
	done

ElmPhoneGiftsSentText:
	text "I'll send the"
	line "gifts to your PC."
	done

ElmPhoneNoRoomText:
	text "I'd like to send"
	line "you something, but"
	cont "there's no room in"
	cont "your PC."

	para "Make some room and"
	line "call me again!"
	done

ElmPhoneSomeRoomText:
	text "I'll send what I"
	line "can to your PC,"
	cont "but it's almost"
	cont "full."

	para "Make some room and"
	line "call me again for"
	cont "the rest!"
	done

ElmPhoneNoMilestoneText:
	text "Call me again when"
	line "you've seen more"
	cont "moves!"
	done

ElmPhoneMovedexThanksText:
	text "Thank you for all"
	line "your help!"
	done
