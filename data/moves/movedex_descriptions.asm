; Longer move descriptions for the Movedex's move page. A move with no entry here
; uses its description from data/moves/descriptions.asm instead.
; Names from data/moves/movedex_statuses.asm are capitalized as key words.
; Each page has up to 3 lines of 18 characters. The last page ends in "@", then db 0.

MovedexDescriptions:
; entries correspond to move ids (see constants/move_constants.asm)
	table_width 2
	dw MovedexAttractText ; ATTRACT
	dw MovedexBatonPassText ; BATON_PASS
	dw MovedexBellyDrumText ; BELLY_DRUM
	dw MovedexConversionText ; CONVERSION
	dw MovedexDefenseCurlText ; DEFENSE_CURL
	dw MovedexDisableText ; DISABLE
	dw 0 ; DOUBLE_TEAM
	dw MovedexEncoreText ; ENCORE
	dw MovedexEndureText ; ENDURE
	dw MovedexFocusEnergyText ; FOCUS_ENERGY
	dw MovedexForesightText ; FORESIGHT
	dw 0 ; FRESH_SNACK
	dw MovedexStunSporeText ; GLARE
	dw 0 ; GROWL
	dw MovedexGrowthText ; GROWTH
	dw 0 ; HARDEN
	dw MovedexHealBellText ; HEAL_BELL
	dw 0 ; HEALINGLIGHT
	dw 0 ; LEER
	dw MovedexLockOnText ; LOCK_ON
	dw MovedexMeanLookText ; MEAN_LOOK
	dw MovedexMetronomeText ; METRONOME
	dw MovedexMimicText ; MIMIC
	dw MovedexMinimizeText ; MINIMIZE
	dw MovedexPainSplitText ; PAIN_SPLIT
	dw MovedexProtectText ; PROTECT
	dw 0 ; RECOVER
	dw MovedexRoarText ; ROAR
	dw MovedexSafeguardText ; SAFEGUARD
	dw 0 ; SCARY_FACE
	dw 0 ; SCREECH
	dw MovedexSingText ; SING
	dw MovedexSketchText ; SKETCH
	dw MovedexSleepTalkText ; SLEEP_TALK
	dw 0 ; SMOKESCREEN
	dw 0 ; SPLASH
	dw MovedexSubstituteText ; SUBSTITUTE
	dw MovedexSupersonicText ; SUPERSONIC
	dw MovedexSwaggerText ; SWAGGER
	dw 0 ; SWEET_SCENT
	dw 0 ; SWORDS_DANCE
	dw 0 ; TAIL_WHIP
	dw MovedexTransformText ; TRANSFORM
	dw MovedexBideText ; BIDE
	dw MovedexPresentText ; PRESENT
	dw MovedexReturnText ; RETURN
	dw MovedexReversalText ; REVERSAL
	dw 0 ; SUPER_FANG
	dw MovedexDoubleslapText ; DOUBLESLAP
	dw MovedexWrapText ; WRAP
	dw MovedexDoubleslapText ; FURY_STRIKES
	dw MovedexRageText ; RAGE
	dw 0 ; SONICBOOM
	dw 0 ; CONSTRICT
	dw 0 ; FALSE_SWIPE
	dw MovedexPayDayText ; PAY_DAY
	dw 0 ; QUICK_ATTACK
	dw 0 ; SCRATCH
	dw 0 ; TACKLE
	dw MovedexRapidSpinText ; RAPID_SPIN
	dw MovedexStruggleText ; STRUGGLE
	dw MovedexHiddenPowerText ; HIDDEN_POWER
	dw MovedexSnoreText ; SNORE
	dw 0 ; SWIFT
	dw 0 ; HORN_ATTACK
	dw MovedexStompText ; STOMP
	dw MovedexConfuseHitText ; DIZZY_PUNCH
	dw MovedexFlinchText ; HEADBUTT
	dw MovedexKarateChopText ; SLASH
	dw 0 ; EXTREMESPEED
	dw MovedexFlinchText ; HYPER_FANG
	dw 0 ; SLAM
	dw MovedexTriAttackText ; TRI_ATTACK
	dw MovedexParalyzeHitText ; BODY_SLAM
	dw MovedexTakeDownText ; TAKE_DOWN
	dw MovedexThrashText ; THRASH
	dw 0 ; MEGA_KICK
	dw 0 ; MEGA_PUNCH
	dw 0 ; GIGA_IMPACT
	dw 0 ; HYPER_BEAM
	dw MovedexExplosionText ; EXPLOSION
	dw 0 ; BULK_UP
	dw MovedexCounterText ; COUNTER
	dw 0 ; SEISMIC_TOSS
	dw MovedexTripleKickText ; TRIPLE_KICK
	dw 0 ; DOUBLE_KICK
	dw 0 ; GROWTH_PUNCH
	dw 0 ; MACH_PUNCH
	dw 0 ; ROCK_SMASH
	dw MovedexKarateChopText ; KARATE_CHOP
	dw MovedexFlinchText ; LOW_KICK
	dw MovedexFlinchText ; STRENGTH
	dw MovedexVitalThrowText ; VITAL_THROW
	dw 0 ; DRAIN_PUNCH
	dw MovedexKarateChopText ; CROSS_CHOP
	dw MovedexDynamicpunchText ; DYNAMICPUNCH
	dw MovedexHiJumpKickText ; HI_JUMP_KICK
	dw 0 ; FOCUS_BLAST
	dw MovedexMirrorMoveText ; MIRROR_MOVE
	dw 0 ; PECK
	dw MovedexGustText ; GUST
	dw MovedexAcrobaticsText ; ACROBATICS
	dw 0 ; AERIAL_ACE
	dw MovedexFlinchText ; AIR_SLASH
	dw 0 ; WING_ATTACK
	dw 0 ; DRILL_PECK
	dw MovedexKarateChopText ; AEROBLAST
	dw MovedexFlyText ; FLY
	dw MovedexHurricaneText ; HURRICANE
	dw MovedexPoisonpowderText ; POISONPOWDER
	dw MovedexToxicText ; TOXIC
	dw MovedexPoisonHitText ; POISON_STING
	dw MovedexSmogText ; SMOG
	dw 0 ; ACID
	dw MovedexSludgeText ; SLUDGE
	dw MovedexPoisonHitText ; POISON_JAB
	dw MovedexPoisonHitText ; SLUDGE_BOMB
	dw MovedexPoisonHitText ; GUNK_SHOT
	dw 0 ; SAND_ATTACK
	dw MovedexSpikesText ; SPIKES
	dw MovedexMagnitudeText ; MAGNITUDE
	dw 0 ; MUD_SLAP
	dw MovedexVortexText ; SAND_TOMB
	dw 0 ; BULLDOZE
	dw MovedexFlinchText ; BONE_CLUB
	dw MovedexDigText ; DIG
	dw MovedexEarthquakeText ; EARTHQUAKE
	dw MovedexSandstormText ; SANDSTORM
	dw MovedexDoubleslapText ; ROCK_BLAST
	dw MovedexRolloutText ; ROLLOUT
	dw 0 ; ROCK_THROW
	dw 0 ; ANCIENTPOWER
	dw 0 ; ROCK_TOMB
	dw MovedexFlinchText ; ROCK_SLIDE
	dw MovedexKarateChopText ; STONE_EDGE
	dw 0 ; STRING_SHOT
	dw MovedexDoubleslapText ; PIN_MISSILE
	dw MovedexFuryCutterText ; FURY_CUTTER
	dw 0 ; LEECH_LIFE
	dw MovedexBugBiteText ; BUG_BITE
	dw 0 ; SILVER_WIND
	dw MovedexSignalBeamText ; SIGNAL_BEAM
	dw 0 ; X_SCISSOR
	dw 0 ; BUG_BUZZ
	dw 0 ; MEGAHORN
	dw MovedexConfuseRayText ; CONFUSE_RAY
	dw MovedexCurseText ; CURSE
	dw MovedexDestinyBondText ; DESTINY_BOND
	dw MovedexNightmareText ; NIGHTMARE
	dw MovedexSpiteText ; SPITE
	dw 0 ; NIGHT_SHADE
	dw MovedexParalyzeHitText ; LICK
	dw 0 ; OMINOUS_WIND
	dw MovedexHexText ; HEX
	dw 0 ; SHADOW_BALL
	dw 0 ; IRON_DEFENSE
	dw 0 ; FLASH
	dw 0 ; CUT
	dw 0 ; METAL_CLAW
	dw 0 ; STEEL_WING
	dw 0 ; FLASH_CANNON
	dw 0 ; IRON_BASH
	dw 0 ; IRON_TAIL
	dw MovedexSunnyDayText ; SUNNY_DAY
	dw MovedexWillOWispText ; WILL_O_WISP
	dw MovedexVortexText ; FIRE_SPIN
	dw MovedexBurnHitText ; EMBER
	dw 0 ; FLAME_CHARGE
	dw MovedexFlameWheelText ; FLAME_WHEEL
	dw MovedexFirePunchText ; FIRE_PUNCH
	dw MovedexBurnHitText ; FLAMETHROWER
	dw MovedexFlameWheelText ; HEAT_WAVE
	dw MovedexFlameWheelText ; SACRED_FIRE
	dw MovedexBurnHitText ; FIRE_BLAST
	dw MovedexRainDanceText ; RAIN_DANCE
	dw MovedexVortexText ; WHIRLPOOL
	dw 0 ; AQUA_JET
	dw 0 ; WATER_GUN
	dw MovedexConfuseHitText ; WATER_PULSE
	dw 0 ; BUBBLEBEAM
	dw MovedexBurnHitText ; SCALD
	dw MovedexFlinchText ; WATERFALL
	dw 0 ; AQUA_TAIL
	dw 0 ; SURF
	dw 0 ; HYDRO_PUMP
	dw 0 ; COTTON_SPORE
	dw MovedexLeechSeedText ; LEECH_SEED
	dw MovedexSingText ; SLEEP_POWDER
	dw MovedexSingText ; SPORE
	dw MovedexStunSporeText ; STUN_SPORE
	dw 0 ; ABSORB
	dw 0 ; VINE_WHIP
	dw 0 ; MEGA_DRAIN
	dw MovedexKarateChopText ; RAZOR_LEAF
	dw 0 ; GIGA_DRAIN
	dw 0 ; ENERGY_BALL
	dw MovedexThrashText ; PETAL_DANCE
	dw MovedexSolarbeamText ; SOLARBEAM
	dw MovedexThunderWaveText ; THUNDER_WAVE
	dw MovedexParalyzeHitText ; THUNDERSHOCK
	dw 0 ; CHARGE_BEAM
	dw MovedexParalyzeHitText ; SPARK
	dw MovedexThunderpunchText ; THUNDERPUNCH
	dw MovedexParalyzeHitText ; THUNDERBOLT
	dw MovedexZapCannonText ; ZAP_CANNON
	dw MovedexThunderText ; THUNDER
	dw 0 ; AGILITY
	dw 0 ; AMNESIA
	dw 0 ; BARRIER
	dw 0 ; CALM_MIND
	dw MovedexSingText ; HYPNOSIS
	dw MovedexLightScreenText ; LIGHT_SCREEN
	dw MovedexReflectText ; REFLECT
	dw MovedexRestText ; REST
	dw MovedexTeleportText ; TELEPORT
	dw MovedexMirrorCoatText ; MIRROR_COAT
	dw MovedexConfuseHitText ; CONFUSION
	dw MovedexConfuseHitText ; PSYBEAM
	dw MovedexFlinchText ; ZEN_HEADBUTT
	dw 0 ; PSYCHIC_M
	dw MovedexDreamEaterText ; DREAM_EATER
	dw MovedexFutureSightText ; FUTURE_SIGHT
	dw MovedexHailText ; HAIL
	dw MovedexHazeText ; HAZE
	dw MovedexMistText ; MIST
	dw MovedexDoubleslapText ; ICICLE_SPEAR
	dw MovedexFrostbiteHitText ; POWDER_SNOW
	dw 0 ; ICY_WIND
	dw 0 ; AURORA_BEAM
	dw MovedexIcePunchText ; ICE_PUNCH
	dw MovedexFlinchText ; ICICLE_CRASH
	dw MovedexFrostbiteHitText ; ICE_BEAM
	dw MovedexBlizzardText ; BLIZZARD
	dw 0 ; DRAGON_RAGE
	dw MovedexTwisterText ; TWISTER
	dw MovedexDragonbreathText ; DRAGONBREATH
	dw 0 ; DRAGON_PULSE
	dw MovedexThrashText ; OUTRAGE
	dw 0 ; NASTY_PLOT
	dw MovedexBeatUpText ; BEAT_UP
	dw MovedexPursuitText ; PURSUIT
	dw MovedexThiefText ; THIEF
	dw MovedexFlinchText ; BITE
	dw 0 ; FEINT_ATTACK
	dw MovedexKarateChopText ; NIGHT_SLASH
	dw 0 ; CRUNCH
	dw MovedexFlinchText ; DARK_PULSE
	dw 0 ; CHARM
	dw MovedexConfuseRayText ; SWEET_KISS
	dw 0 ; DISARM_VOICE
	dw 0 ; DRAIN_KISS
	dw 0 ; DAZZLINGLEAM
	dw 0 ; MOONBLAST
	dw 0 ; PLAY_ROUGH
	dw MovedexTakeDownText ; DOUBLE_EDGE
	dw MovedexPerishSongText ; PERISH_SONG
	dw MovedexCloseCombatText ; CLOSE_COMBAT
	dw MovedexBraveBirdText ; BRAVE_BIRD
	dw 0 ; ROOST
	dw MovedexVenoshockText ; VENOSHOCK
	dw MovedexToxicSpikesText ; TOXIC_SPIKES
	dw 0 ; EARTH_POWER
	dw 0 ; BONEMERANG
	dw 0 ; POWER_GEM
	dw MovedexFlinchText ; ASTONISH
	dw MovedexKarateChopText ; SHADOW_CLAW
	dw MovedexFlinchText ; IRON_HEAD
	dw MovedexGyroBallText ; GYRO_BALL
	dw MovedexFlareBlitzText ; FLARE_BLITZ
	dw MovedexDiveText ; DIVE
	dw 0 ; POWER_WHIP
	dw MovedexWildChargeText ; WILD_CHARGE
	dw MovedexFlinchText ; EXTRASENSORY
	dw 0 ; ICE_SHARD
	dw MovedexSuckerPunchText ; SUCKER_PUNCH
	dw MovedexKnockOffText ; KNOCK_OFF
	dw 0 ; HONE_CLAWS
	dw 0 ; DRAGON_DANCE
	dw 0 ; DRAGON_CLAW
	dw 0 ; QUIVER_DANCE
	dw 0 ; AURA_SPHERE
	dw 0 ; SNARL
	dw MovedexKarateChopText ; PSYCHO_CUT
	dw 0 ; SPIRIT_BREAK
	dw 0 ; MIRROR_SHOT
	dw 0 ; SEED_BOMB
	dw MovedexCrossPoisonText ; CROSS_POISON
	dw 0 ; BREAK_SWIPE
	dw MovedexDragonRushText ; DRAGON_RUSH
	dw 0 ; SHADOW_PUNCH
	dw 0 ; POLTERGEIST
	dw 0 ; NIGHT_DAZE
	dw 0 ; DARK_LARIAT
	dw 0 ; HYPER_VOICE
	dw 0 ; DUAL_WINGBEAT
	assert_table_length NUM_ATTACKS

MovedexKarateChopText:
	db   "Lands critical"
	next "hits 1 in 4 times,"
	next "not 1 in 15.@"
	db 0

MovedexCrossPoisonText:
	db   "A slash that may"
	next "cause Poison."

	page "Lands critical"
	next "hits 1 in 4 times,"
	next "not 1 in 15.@"
	db 0

MovedexDoubleslapText:
	db   "Hits 2-5 times."
	next "2 or 3 hits are"
	next "the most common.@"
	db 0

MovedexPayDayText:
	db   "Throws coins worth"
	next "5 times the user's"
	next "level."

	page "The money is given"
	next "after the battle.@"
	db 0

MovedexBlizzardText:
	db   "An attack that may"
	next "cause Frostbite."

	page "Never misses while"
	next "it is hailing.@"
	db 0

MovedexGustText:
	db   "Whips up a strong"
	next "gust of wind."

	page "Hits foes using"
	next "Fly, for double"
	next "the damage.@"
	db 0

MovedexFlyText:
	db   "Flies up on turn 1"
	next "and strikes on"
	next "turn 2."

	page "Most moves miss"
	next "the user while it"
	next "is in the air."

	page "Thunder, Gust,"
	next "Twister and"
	next "Hurricane can hit.@"
	db 0

MovedexStompText:
	db   "Stomps on the foe."
	next "May cause"
	next "Flinching."

	page "Does double damage"
	next "to a foe that has"
	next "used Minimize.@"
	db 0

MovedexTakeDownText:
	db   "A reckless tackle."

	page "The user loses 1/4"
	next "of the damage it"
	next "deals.@"
	db 0

MovedexWildChargeText:
	db   "A charged tackle."

	page "The user loses 1/4"
	next "of the damage it"
	next "deals.@"
	db 0

MovedexThrashText:
	db   "Attacks for 2-3"
	next "turns in a row."

	page "The user can't stop"
	next "until it's over."

	page "This leaves it"
	next "with Confusion.@"
	db 0

MovedexRoarText:
	db   "Moves last. Drives"
	next "the foe away."

	page "Ends a battle with"
	next "a wild #mon."

	page "In other battles,"
	next "the foe is forced"
	next "to switch.@"
	db 0

MovedexDisableText:
	db   "Stops the foe from"
	next "using the move it"
	next "used last."

	page "It lasts for up to"
	next "7 turns."

	page "Switching out also"
	next "ends it.@"
	db 0

MovedexMistText:
	db   "Stops foes from"
	next "lowering stats."

	page "It lasts 5 turns,"
	next "even if the user"
	next "switches out.@"
	db 0

MovedexCounterText:
	db   "Moves last. Hits"
	next "back with double"
	next "the damage taken."

	page "Only works against"
	next "physical moves.@"
	db 0

MovedexLeechSeedText:
	db   "Plants a seed that"
	next "saps 1/8 of max HP"
	next "each turn."

	page "The user regains"
	next "the HP lost."

	page "No effect on"
	next "Grass-types."

	page "Ends on switching"
	next "out, or by using"
	next "Rapid Spin.@"
	db 0

MovedexGrowthText:
	db   "Makes body grow."
	next "SpAtk and Atk ▲1."

	page "In strong sun, it"
	next "raises them by 2"
	next "instead.@"
	db 0

MovedexSolarbeamText:
	db   "Takes in light on"
	next "turn 1, and fires"
	next "on turn 2."

	page "Fires right away"
	next "in strong sun."

	page "Does half damage"
	next "in rain or hail.@"
	db 0

MovedexThunderWaveText:
	db   "A move that causes"
	next "Paralysis."

	page "No effect on"
	next "Ground-types.@"
	db 0

MovedexThunderText:
	db   "May cause"
	next "Paralysis. Can hit"
	next "a foe using Fly."

	page "Never misses in"
	next "rain. Accuracy is"
	next "50<%> in strong sun.@"
	db 0

MovedexEarthquakeText:
	db   "Shakes the ground."
	next "No effect on"
	next "Flying-types."

	page "Hits foes using"
	next "Dig, for double"
	next "the damage.@"
	db 0

MovedexDigText:
	db   "Burrows on turn 1"
	next "and strikes on"
	next "turn 2."

	page "Most moves miss"
	next "the user while it"
	next "is underground."

	page "Earthquake and"
	next "Magnitude hit it"
	next "for double damage.@"
	db 0

MovedexRageText:
	db   "Does more damage"
	next "each time the user"
	next "is hit."

	page "The bonus ends if"
	next "another move is"
	next "used.@"
	db 0

MovedexTeleportText:
	db   "Flees from a wild"
	next "#mon."

	page "Fails in trainer"
	next "battles.@"
	db 0

MovedexMimicText:
	db   "Copies the move"
	next "the foe used last."

	page "The copy has 5 PP"
	next "and lasts until"
	next "the user leaves.@"
	db 0

MovedexMinimizeText:
	db   "Shrinks the body."
	next "Eva ▲1."

	page "But Stomp will do"
	next "double damage to"
	next "the user.@"
	db 0

MovedexDefenseCurlText:
	db   "Curls up to hide"
	next "weakness. Def ▲1."

	page "Doubles Rollout's"
	next "damage until the"
	next "user leaves.@"
	db 0

MovedexLightScreenText:
	db   "Doubles SpDef with"
	next "a wall of light."

	page "It lasts 5 turns,"
	next "even if the user"
	next "switches out.@"
	db 0

MovedexReflectText:
	db   "Doubles Def with a"
	next "barrier."

	page "It lasts 5 turns,"
	next "even if the user"
	next "switches out.@"
	db 0

MovedexHazeText:
	db   "Resets the stat"
	next "changes of both"
	next "sides.@"
	db 0

MovedexFocusEnergyText:
	db   "Critical hits land"
	next "1 in 8 times, not"
	next "1 in 15.@"
	db 0

MovedexBideText:
	db   "Endures attacks"
	next "for 2-3 turns."

	page "Then hits back for"
	next "double the damage"
	next "it took.@"
	db 0

MovedexMetronomeText:
	db   "Uses a random move"
	next "that the user"
	next "doesn't know.@"
	db 0

MovedexMirrorMoveText:
	db   "Uses the move the"
	next "foe used last.@"
	db 0

MovedexAcrobaticsText:
	db   "Does double damage"
	next "if the user isn't"
	next "holding an item.@"
	db 0

MovedexHexText:
	db   "Does double damage"
	next "if the foe has a"
	next "status problem.@"
	db 0

MovedexVenoshockText:
	db   "Does double damage"
	next "to a foe with"
	next "Poison.@"
	db 0

MovedexHiJumpKickText:
	db   "If it misses, the"
	next "user crashes and"
	next "hurts itself."

	page "It loses 1/8 of"
	next "the damage it"
	next "would have done.@"
	db 0

MovedexDreamEaterText:
	db   "Only works on"
	next "Sleeping foes."

	page "The user regains"
	next "1/2 of the damage"
	next "done.@"
	db 0

MovedexHurricaneText:
	db   "A fierce storm"
	next "that may cause"
	next "Confusion."

	page "Never misses in"
	next "rain. Accuracy is"
	next "50<%> in strong sun."

	page "Hits foes using"
	next "Fly, for double"
	next "the damage.@"
	db 0

MovedexTransformText:
	db   "Turns the user"
	next "into the foe."

	page "It copies stats,"
	next "types and moves,"
	next "but not HP."

	page "Each copied move"
	next "has only 5 PP.@"
	db 0

MovedexExplosionText:
	db   "Does huge damage,"
	next "but makes the user"
	next "faint."

	page "The foe's Def is"
	next "halved for this"
	next "attack.@"
	db 0

MovedexRestText:
	db   "Restores all HP"
	next "and cures status"
	next "problems."

	page "The user then"
	next "falls to Sleep for"
	next "2 turns.@"
	db 0

MovedexConversionText:
	db   "Changes the user's"
	next "type to match one"
	next "of its moves."

	page "The move is picked"
	next "at random.@"
	db 0

MovedexTriAttackText:
	db   "Fires 3 beams."

	page "May cause Burn,"
	next "Frostbite or"
	next "Paralysis.@"
	db 0

MovedexSubstituteText:
	db   "Uses 1/4 of max HP"
	next "to make a decoy."

	page "The decoy takes"
	next "hits until its HP"
	next "runs out.@"
	db 0

MovedexStruggleText:
	db   "Used when no other"
	next "move has any PP."

	page "Its damage ignores"
	next "type match-ups."

	page "The user loses 1/4"
	next "of the damage it"
	next "deals.@"
	db 0

MovedexSketchText:
	db   "Copies the move"
	next "the foe used last."

	page "It takes the place"
	next "of Sketch, and is"
	next "kept for good.@"
	db 0

MovedexTripleKickText:
	db   "Kicks 1-3 times."

	page "Each kick is"
	next "stronger than the"
	next "last: 10, 20, 30.@"
	db 0

MovedexThiefText:
	db   "Steals the foe's"
	next "held item."

	page "Only works if the"
	next "user isn't holding"
	next "an item already."

	page "Mail can't be"
	next "stolen.@"
	db 0

MovedexNightmareText:
	db   "Only works on"
	next "Sleeping foes."

	page "The foe loses 1/4"
	next "of max HP a turn"
	next "while Sleeping."

	page "Switching out also"
	next "ends it.@"
	db 0

MovedexFlameWheelText:
	db   "May cause Burn."

	page "Cures the user of"
	next "Frostbite.@"
	db 0

MovedexSnoreText:
	db   "Only works while"
	next "the user is"
	next "Sleeping."

	page "May cause"
	next "Flinching.@"
	db 0

MovedexCurseText:
	db   "Non-Ghosts: Atk ▲1"
	next "and Def ▲1, but"
	next "Speed ▼1."

	page "Ghosts: loses 1/2"
	next "of max HP to curse"
	next "the foe."

	page "The cursed foe"
	next "loses 1/4 of max"
	next "HP each turn."

	page "Switching out ends"
	next "the curse.@"
	db 0

MovedexReversalText:
	db   "Stronger the lower"
	next "the user's HP is."

	page "Power goes from 20"
	next "up to 200.@"
	db 0

MovedexSpiteText:
	db   "Cuts 2-5 PP from"
	next "the move the foe"
	next "used last.@"
	db 0

MovedexProtectText:
	db   "Moves first and"
	next "blocks all attacks"
	next "for the turn."

	page "The chance halves"
	next "each time it's used"
	next "in a row.@"
	db 0

MovedexBellyDrumText:
	db   "Raises Atk to the"
	next "max, for 1/2 of"
	next "max HP."

	page "Fails if HP is too"
	next "low.@"
	db 0

MovedexSpikesText:
	db   "Lays spikes around"
	next "the foe's side."

	page "A foe loses 1/8 of"
	next "max HP when it"
	next "switches in."

	page "No effect on"
	next "Flying-types.@"
	db 0

MovedexForesightText:
	db   "The foe becomes"
	next "Identified. Boosts"
	next "to Eva don't help."

	page "Lets Normal and"
	next "Fighting moves hit"
	next "Ghost-types.@"
	db 0

MovedexDestinyBondText:
	db   "If the user faints"
	next "to the foe's next"
	next "move, both faint.@"
	db 0

MovedexLockOnText:
	db   "The user's next"
	next "move is sure to"
	next "hit."

	page "It even hits foes"
	next "using Fly or Dig.@"
	db 0

MovedexSandstormText:
	db   "Whips up a storm"
	next "for 5 turns."

	page "It takes 1/16 of"
	next "max HP each turn."

	page "Rock, Ground and"
	next "Steel-types are"
	next "not hurt."

	page "Rock-types gain"
	next "50<%> SpDef.@"
	db 0

MovedexEndureText:
	db   "Moves first. The"
	next "user is left with"
	next "at least 1 HP."

	page "The chance halves"
	next "each time it's used"
	next "in a row.@"
	db 0

MovedexRolloutText:
	db   "Attacks for 5"
	next "turns, or until it"
	next "misses."

	page "Damage doubles"
	next "with each hit."

	page "It doubles again"
	next "if Defense Curl"
	next "was used first.@"
	db 0

MovedexFuryCutterText:
	db   "Damage doubles"
	next "with each hit in a"
	next "row, up to 8x."

	page "A miss or another"
	next "move resets it.@"
	db 0

MovedexMeanLookText:
	db   "Causes No Escape,"
	next "so the foe can't"
	next "flee or switch.@"
	db 0

MovedexAttractText:
	db   "Causes Infatuation"
	next "in the opposite"
	next "gender.@"
	db 0

MovedexSleepTalkText:
	db   "Only works while"
	next "the user is"
	next "Sleeping."

	page "Uses one of its"
	next "other moves at"
	next "random.@"
	db 0

MovedexHealBellText:
	db   "Cures the status"
	next "problems of the"
	next "whole party.@"
	db 0

MovedexReturnText:
	db   "Stronger the more"
	next "the user likes its"
	next "trainer."

	page "Power goes up to"
	next "102.@"
	db 0

MovedexPresentText:
	db   "A gift of random"
	next "power: 40, 80 or"
	next "120."

	page "1 time in 5, it"
	next "restores 1/4 of"
	next "the foe's max HP.@"
	db 0

MovedexSafeguardText:
	db   "Protects the party"
	next "from status and"
	next "Confusion."

	page "It lasts 5 turns,"
	next "even if the user"
	next "switches out.@"
	db 0

MovedexPainSplitText:
	db   "Adds the HP of"
	next "both sides, then"
	next "splits it evenly.@"
	db 0

MovedexMagnitudeText:
	db   "A quake of random"
	next "strength, from 4"
	next "to 10."

	page "Power is between"
	next "10 and 150, and"
	next "most often 70."

	page "Hits foes using"
	next "Dig, for double"
	next "the damage.@"
	db 0

MovedexBatonPassText:
	db   "Switches out, and"
	next "passes on stat"
	next "changes."

	page "A decoy, Confusion"
	next "and other effects"
	next "are passed too.@"
	db 0

MovedexEncoreText:
	db   "Makes the foe keep"
	next "using the move it"
	next "used last."

	page "It lasts for 2-6"
	next "turns, or until PP"
	next "runs out."

	page "Switching out also"
	next "ends it.@"
	db 0

MovedexPursuitText:
	db   "Hits a foe that is"
	next "switching out, for"
	next "double damage.@"
	db 0

MovedexRapidSpinText:
	db   "Fast spinning"
	next "attack. Spd ▲1."

	page "Also removes"
	next "Spikes, Leech Seed"
	next "and Trapped.@"
	db 0

MovedexVitalThrowText:
	db   "Always goes last,"
	next "but never misses.@"
	db 0

MovedexHiddenPowerText:
	db   "The type depends"
	next "on the user's DVs."

	page "It can be any type"
	next "except Normal.@"
	db 0

MovedexTwisterText:
	db   "A tornado that may"
	next "cause Flinching."

	page "Hits foes using"
	next "Fly, for double"
	next "the damage.@"
	db 0

MovedexRainDanceText:
	db   "Makes it rain for"
	next "5 turns."

	page "Water moves do 50<%>"
	next "more damage. Fire"
	next "moves do half."

	page "Thunder and"
	next "Hurricane never"
	next "miss."

	page "Solar Beam does"
	next "half damage.@"
	db 0

MovedexSunnyDayText:
	db   "Brings strong sun"
	next "for 5 turns."

	page "Fire moves do 50<%>"
	next "more damage. Water"
	next "moves do half."

	page "Solar Beam fires"
	next "right away. Growth"
	next "is doubled."

	page "Thunder and"
	next "Hurricane drop to"
	next "50<%> accuracy."

	page "No one can get"
	next "Frostbite.@"
	db 0

MovedexMirrorCoatText:
	db   "Moves last. Hits"
	next "back with double"
	next "the damage taken."

	page "Only works against"
	next "special moves.@"
	db 0

MovedexFutureSightText:
	db   "Foresees an attack"
	next "that lands 2 turns"
	next "later."

	page "It ignores types,"
	next "so it can hit any"
	next "foe.@"
	db 0

MovedexBeatUpText:
	db   "Each healthy party"
	next "member joins in to"
	next "attack."

	page "Those who fainted"
	next "or have a status"
	next "problem sit out.@"
	db 0

MovedexHailText:
	db   "Makes it hail for"
	next "5 turns."

	page "All but Ice-types"
	next "lose 1/16 of max"
	next "HP each turn."

	page "Ice-types gain 50<%>"
	next "Def, and Blizzard"
	next "never misses."

	page "Solar Beam does"
	next "half damage.@"
	db 0

MovedexFlinchText:
	db   "An attack that may"
	next "cause Flinching.@"
	db 0

MovedexDragonRushText:
	db   "A wild charge. May"
	next "cause Flinching.@"
	db 0

MovedexConfuseHitText:
	db   "An attack that may"
	next "cause Confusion.@"
	db 0

MovedexWrapText:
	db   "Squeezes the foe."
	next "It is Trapped for"
	next "2-5 turns.@"
	db 0

MovedexVortexText:
	db   "Foe is Trapped in"
	next "a vortex for 2-5"
	next "turns.@"
	db 0

MovedexSignalBeamText:
	db   "Fires a peculiar"
	next "ray. May cause"
	next "Confusion.@"
	db 0

MovedexSupersonicText:
	db   "Sound waves that"
	next "cause Confusion.@"
	db 0

MovedexConfuseRayText:
	db   "A move that causes"
	next "Confusion.@"
	db 0

MovedexSwaggerText:
	db   "Foe Atk ▲2, and"
	next "causes Confusion.@"
	db 0

MovedexDynamicpunchText:
	db   "Full power punch."
	next "Causes Confusion.@"
	db 0

MovedexFirePunchText:
	db   "A fiery punch. May"
	next "cause Burn.@"
	db 0

MovedexIcePunchText:
	db   "An icy punch. May"
	next "cause Frostbite.@"
	db 0

MovedexThunderpunchText:
	db   "An electric punch."
	next "May cause"
	next "Paralysis.@"
	db 0

MovedexParalyzeHitText:
	db   "An attack that may"
	next "cause Paralysis.@"
	db 0

MovedexPoisonHitText:
	db   "An attack that may"
	next "cause Poison.@"
	db 0

MovedexBurnHitText:
	db   "An attack that may"
	next "cause Burn.@"
	db 0

MovedexFrostbiteHitText:
	db   "An attack that may"
	next "cause Frostbite.@"
	db 0

MovedexSingText:
	db   "A move that causes"
	next "Sleep.@"
	db 0

MovedexPoisonpowderText:
	db   "A move that causes"
	next "Poison.@"
	db 0

MovedexStunSporeText:
	db   "A move that causes"
	next "Paralysis.@"
	db 0

MovedexWillOWispText:
	db   "A move that causes"
	next "Burn.@"
	db 0

MovedexToxicText:
	db   "Causes bad Poison,"
	next "with damage that"
	next "grows every turn.@"
	db 0

MovedexSmogText:
	db   "Discharges filthy"
	next "gases. May cause"
	next "Poison.@"
	db 0

MovedexSludgeText:
	db   "Unsanitary sludge."
	next "May cause Poison.@"
	db 0

MovedexZapCannonText:
	db   "Electric blast."
	next "Causes Paralysis.@"
	db 0

MovedexBugBiteText:
	db   "Eats a Berry that"
	next "the foe holds."

	page "The user gets the"
	next "Berry's effect.@"
	db 0

MovedexDragonbreathText:
	db   "A blast of breath."
	next "May cause"
	next "Paralysis.@"
	db 0

MovedexPerishSongText:
	db   "Every #mon that"
	next "hears it faints"
	next "after 3 turns."

	page "Switching out ends"
	next "the count. Baton"
	next "Pass keeps it.@"
	db 0

MovedexCloseCombatText:
	db   "Fights up close"
	next "without guarding."

	page "The user's Def and"
	next "SpDef fall by 1.@"
	db 0

MovedexBraveBirdText:
	db   "A reckless dive"
	next "from low altitude."

	page "The user loses 1/4"
	next "of the damage it"
	next "deals.@"
	db 0

MovedexToxicSpikesText:
	db   "Lays poison spikes"
	next "around the foe's"
	next "side."

	page "Causes Poison when"
	next "a foe switches in."

	page "Used twice, the"
	next "Poison gets worse"
	next "every turn."

	page "No effect on"
	next "Flying-types and"
	next "Steel-types."

	page "Poison-types clear"
	next "them away by"
	next "switching in.@"
	db 0

MovedexGyroBallText:
	db   "Spins to tackle"
	next "the foe."

	page "The slower the"
	next "user is than the"
	next "foe, the stronger."

	page "Its power ranges"
	next "from 1 to 150.@"
	db 0

MovedexFlareBlitzText:
	db   "A reckless tackle."
	next "May cause Burn."

	page "The user loses 1/4"
	next "of the damage it"
	next "deals."

	page "Cures the user of"
	next "Frostbite.@"
	db 0

MovedexDiveText:
	db   "Dives on turn 1"
	next "and strikes on"
	next "turn 2."

	page "Most moves miss"
	next "the user while it"
	next "is underwater."

	page "Surf and Whirlpool"
	next "hit it for double"
	next "damage.@"
	db 0

MovedexSuckerPunchText:
	db   "Moves first, but"
	next "only hits a foe"
	next "about to attack."

	page "Fails if the foe"
	next "moves first or"
	next "isn't attacking.@"
	db 0

MovedexKnockOffText:
	db   "Knocks away the"
	next "foe's held item."

	page "Does 1.5x damage"
	next "if the foe has an"
	next "item to lose."

	page "The item returns"
	next "when the battle"
	next "ends."

	page "Mail can't be"
	next "knocked off.@"
	db 0
