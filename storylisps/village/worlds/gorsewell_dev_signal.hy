"Wait for the Answer"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])

(setv village (Village)
      dev (village.fact "dev-patel") pump (village.fact "gorse-pump-house") lou (village.one pump.id "stewards")
      forecourt (village.fact "gorse-pump-house-gravel-forecourt") marker (village.fact "gorse-pump-house-gravel-forecourt-location-marker")
      meera (village.fact "meera-patel") kiran (village.fact "kiran-patel") gorse (village.one pump.id "street")
      block "passing-block" tap-card "tap-game-card" hand-card "hand-game-card")
(assert (= "engineer" (get dev.fields "role")))
(assert (= pump.id (dev.one "works-at")))
(assert (= "staff" (get pump.fields "access")))
(assert (= "public" (get forecourt.fields "access")))
(assert (= "outside" (get forecourt.fields "setting")))
(assert (= pump.id (forecourt.one "building") (marker.one "owner")))
(assert (= (get (village.initial-placement marker.id) 0) forecourt.id))
(assert (pump.allowed? "manage" lou.id))
(assert (marker.allowed? "shift" lou.id))
(assert (in dev.id (meera.targets "parent")))
(assert (in dev.id (kiran.targets "parent")))
(defn signal-answer [w]
  (cond (in "finish-tap" w.story) "The three-pass game uses a tap, a wait and a spoken ready answer." (in "finish-hand" w.story) "The three-pass game uses a raised hand, a wait and a nod." (in "choose-tap" w.story) "The group chose a tap followed by a spoken answer." (in "choose-hand" w.story) "The group chose a raised hand followed by a nod." True "The group has not chosen a signal."))
(defn miss-answer [w]
  (cond (in "test-hand" w.story) "A raised hand can be missed when a player looks away; the sender waits for a nod." (in "ask-kiran" w.story) "Kiran missed a tap during a passing cart; Meera waited." True "The group has not tested a missed signal."))
(defn pass-answer [w]
  (cond (in "ask-count" w.story) "A pass counts only when the receiver has the block." True "The group has not defined a completed pass."))
(defn path-answer [w]
  (cond (in "ask-path" w.story) "Dev checked that a person can pass the game on the forecourt." True "The path past the game has not been checked."))

(setv story-type
 (connected-story "Wait for the Answer" forecourt.id
 "On the public Gravel Forecourt, Dev, Meera and Kiran are making a passing game. They need a signal that starts a turn without making either player reach before the other is ready. They can test a soft tap and a raised hand while keeping the pump house and the public path clear."
 "Test the two signals and choose one for three passes."
 {"finish-tap" #("finish-tap" "Three passes use a tap and a spoken answer.") "finish-hand" #("finish-hand" "Three passes use a raised hand and a nod.")}
 #(
  (Beat "ask-dev" "ask-dev" dev.id
   "Dev is outside the pump house with Meera and Kiran. They want to practice passing a small block back and forth without both reaching at once. ‘A turn needs a clear beginning,’ Dev says. ‘We can use a soft tap that a player hears, or a raised hand that a player sees. The pump equipment stays inside; this is our own game on the public forecourt.’ He asks the children to try both signals before choosing one."
   "Dev offers a tap or a raised hand to begin each passing turn." :pattern "ask ?thing about the passing game")
  (Beat "ask-meera" "ask-meera" meera.id
   "Meera puts the block on the low table between two clear places. ‘If I reach before Kiran is ready, we both have a hand over it,’ she says. Kiran asks if the signal means take the block at once. ‘It means I'm ready to pass. You can still say wait,’ Meera replies. They agree that the person receiving the block must be ready too. Dev suggests testing what happens when a signal is missed."
   "Meera wants each pass to begin only when both people are ready." :pattern "ask ?thing about the block" :after #("ask-dev"))
  (Beat "ask-kiran" "ask-kiran" kiran.id
   "Kiran looks toward the road while Meera taps the table once. Kiran does not hear it over a passing cart. Meera keeps the block instead of passing into an empty hand. Dev asks what the group knows. ‘The tap happened, but I didn't answer,’ Kiran says. They try again after the cart passes; this time Kiran hears and holds out a hand. The test shows why the sender must wait for an answer."
   "Kiran missed one tap during a passing cart; Meera waited rather than passing." :pattern "test a missed tap with ?thing" :after #("ask-meera"))
  (Beat "test-hand" "test-hand" dev.id
   "Dev raises one hand while Kiran looks at the road. Kiran misses that signal too. When Kiran turns back, Dev raises it again and waits for a nod. ‘A hand can be missed when someone is looking away, just as a tap can be missed in noise,’ he says. Meera asks what to do instead of guessing. They agree that the sender repeats the chosen signal and waits for the other player to answer before moving the block."
   "Dev showed that both a tap and a hand can be missed; an answer is needed." :pattern "test the raised hand with ?thing" :after #("ask-kiran"))
  (Beat "ask-repeat" "ask-repeat" kiran.id
   "Kiran asks Meera to repeat a signal after they deliberately look away. Meera raises her hand, waits, then says Kiran's name to get their attention before raising it again. Kiran looks and nods. Dev asks whether the name itself was the passing signal. ‘No, the hand was. The name helped me know to look,’ Kiran says. They agree that checking for attention does not count as a completed pass. The block stays on the table throughout the practice."
   "Kiran and Meera separated getting attention from the signal to begin a pass." :pattern "ask ?thing about a repeated signal" :after #("test-hand"))
  (Beat "ask-rest" "ask-rest" dev.id
   "Dev asks each player where the block should rest between turns. Meera points to the middle of the low table, where neither player needs to stretch over the other. Kiran tries reaching it from their own place. Both can touch an edge without moving their chair into the public path. Dev says the table is a resting place, not a point for the first hand to reach it. They leave the block there until the group chooses a signal."
   "Dev helped the players find a resting place for the block between turns." :pattern "ask ?thing where the block rests" :after #("test-hand"))
  (Beat "choose-tap" "choose-tap" meera.id
   "Meera chooses the soft tap for the first game. Kiran will answer by saying ready, then Meera will pass the block. Dev will watch the public path and ask the players to pause if someone needs through. This early choice makes sound the turn signal; the players will not treat a raised hand as the start of a turn in this game. If a tap is missed, Meera will wait and offer it again."
   "The group chose a tap followed by a spoken ready answer." :pattern "choose the tap with ?thing" :after #("test-hand") :group "signal")
  (Beat "choose-hand" "choose-hand" meera.id
   "Meera chooses the raised hand for the first game. Kiran will answer with a nod, then Meera will pass the block. Dev will watch the public path and ask the players to pause if someone needs through. This early choice makes the visible hand the turn signal; the players will not treat a table tap as the start of a turn in this game. If a hand is missed, Meera will wait and offer it again."
   "The group chose a raised hand followed by a nod." :pattern "choose the raised hand with ?thing" :after #("test-hand") :group "signal")
  (Beat "play-tap" "play-tap" kiran.id
   "Meera taps once and waits. Kiran says ‘ready’ and holds out a hand. Meera passes the block, then Kiran taps and waits for her answer before returning it. They complete three passes this way. When a person walks past, Dev asks them to pause; they keep the block still until the path is clear. The game uses a sound, but the answer is what tells each sender the other person is ready."
   "Meera and Kiran completed three passes with taps and spoken answers." :pattern "play the tap game with ?thing" :after #("choose-tap"))
  (Beat "play-hand" "play-hand" kiran.id
   "Meera raises a hand and waits. Kiran nods and holds out a hand. Meera passes the block, then Kiran raises a hand and waits for her nod before returning it. They complete three passes this way. When a person walks past, Dev asks them to pause; they keep the block still until the path is clear. The game can be played without a tap, but each player must look to see the other's signal and answer."
   "Meera and Kiran completed three passes with hands and nods." :pattern "play the hand game with ?thing" :after #("choose-hand"))
  (Beat "finish-tap" "finish-tap" dev.id
   "Dev puts the block back on the table after the third pass. Kiran says the tap worked when they waited to answer, and Meera says the cart showed why a missed sound needs another offer. They leave a small card saying TAP, WAIT, READY beside the block for the next players. The game needs a sound a player can hear and a way to answer; it does not assume every tap will be heard."
   "The three-pass tap game ends with a TAP WAIT READY card for the next players." :pattern "finish the tap game with ?thing" :after #("play-tap") :group "ending" :reveal #(#(tap-card forecourt.id)))
  (Beat "finish-hand" "finish-hand" dev.id
   "Dev puts the block back on the table after the third pass. Kiran says the raised hand worked when they looked and gave a nod; Meera says the first missed hand showed why a sender must wait. They leave a small card saying HAND, WAIT, NOD beside the block for the next players. The game can be quiet, but it needs each player to look for the signal and the answer."
   "The three-pass hand game ends with a HAND WAIT NOD card for the next players." :pattern "finish the hand game with ?thing" :after #("play-hand") :group "ending" :reveal #(#(hand-card forecourt.id)))
  (Beat "ask-pump" "ask-pump" dev.id
   "You ask whether the tap means the pump is starting. Dev says no: the group is tapping its own table for a game. He works at the pump house, but the equipment and its controls remain inside for staff. Lou manages the building and has not asked the players to handle them. Meera moves the block away from the door, and Dev checks that the public forecourt is still clear for someone waiting there."
   "Dev kept the game tap separate from the staff pump equipment." :pattern "ask ?thing about the pump" :after #("ask-dev"))
  (Beat "ask-ready" "ask-ready" meera.id
   "You ask whether saying ready commits Kiran to take the block even if they change their mind. Meera says no. ‘They can say wait, and I keep it until they are ready again.’ Kiran practices saying wait after a tap, and Meera keeps both hands on the block. When Kiran says ready, Meera offers it. The answer is a chance to agree, not a rule that makes someone take a turn."
   "Meera will keep the block if Kiran says wait instead of ready." :pattern "ask ?thing about saying wait" :after #("ask-meera"))
  (Beat "ask-noise" "ask-noise" kiran.id
   "Kiran asks Dev to tap while you make a soft sound from the path. The tap is harder to notice until the sound stops. Dev does not make it louder and louder; he waits and offers it again. ‘A missed tap tells me to check, not to hurry the other person,’ he says. Kiran practices asking for another tap. The group has learned something about the sound plan before choosing it."
   "Dev practiced offering a missed tap again after nearby noise." :pattern "ask ?thing about the noise" :after #("ask-kiran"))
  (Beat "ask-view" "ask-view" kiran.id
   "Kiran puts a hand at shoulder height and asks whether Meera can see it from her place. She can, but when Kiran holds it below the table edge she cannot. Dev suggests holding the hand where the other player can see without reaching across the block. They try that and leave the block still. A visible signal needs a clear view as well as a person ready to use it."
   "Kiran found a hand position that Meera can see from her place." :pattern "ask ?thing about seeing the hand" :after #("test-hand"))
  (Beat "ask-path" "ask-path" dev.id
   "Dev walks the route a passer would take across the Gravel Forecourt. The low table is at one side, and a person can go past without stepping between the players. Meera pulls her chair in slightly. Kiran asks whether they must stop if a passer uses the far side. Dev says the group can pause whenever anyone needs room and then check both players are ready before starting again. The game has no right to block the public path."
   "Dev checked a clear route past the game on the public forecourt." :pattern "ask ?thing about the path" :after #("test-hand"))
  (Beat "ask-count" "ask-count" meera.id
   "Meera asks whether a pass counts when she lets go or when Kiran has the block. Kiran says the pass is complete only when the receiver has it. They practice with the block resting on the table: Meera offers, Kiran takes the weight, and only then does Meera let go. Dev counts one. Returning it the same way will count as the next pass. The count records completed moves, not tries."
   "The group will count a pass only after the receiver has the block." :pattern "ask ?thing what counts as a pass" :after #("test-hand"))
  (Beat "ask-three" "ask-three" kiran.id
   "Kiran asks why the game has three passes. Dev says three gives each player a turn sending and receiving, with one extra chance to see the first signal again. They can stop sooner if a player wants to, and another group can choose a different number. Meera repeats the count: offer, answer, pass; then the roles change. The number is a plan for this round, not a score a player must reach."
   "The group planned three passes and may stop sooner if a player wants." :pattern "ask ?thing about three passes" :after #("test-hand"))
  (Beat "ask-next" "ask-next" dev.id
   "You ask what the next players should do if they cannot hear the tap or see the hand. Dev says the card is a starting plan, not a demand that everyone use it. They can agree on another signal and test the answer before moving the block. Kiran offers to show the missed-signal test rather than simply tell them which choice is best. Meera agrees that a useful game leaves room for a different pair of players."
   "Dev will let later players agree and test a different signal if needed." :pattern "ask ?thing about the next players" :after #("test-hand")))
 :rooms [forecourt.id gorse.id]
 :cast {dev.id forecourt.id meera.id forecourt.id kiran.id forecourt.id}
 :props {marker.id None block forecourt.id tap-card None hand-card None}
 :local {block (Entity "feature" "the passing block" #("block") "A small block for the passing game.") tap-card (Entity "feature" "the tap card" #("tap card") "The tap, wait and ready sequence.") hand-card (Entity "feature" "the hand card" #("hand card") "The hand, wait and nod sequence.")}
 :fixtures [marker.id block tap-card hand-card]
 :aliases {dev.id #("dev") meera.id #("meera") kiran.id #("kiran")}
 :answers {"signal" signal-answer "miss" miss-answer "pass" pass-answer "path" path-answer}
 :village village))
(setv entry-room forecourt.id anchor-facts #("dev-patel" "gorse-pump-house" "gorse-pump-house-gravel-forecourt" "gorse-pump-house-gravel-forecourt-location-marker" "lou-hart" "meera-patel" "kiran-patel")
 walkthroughs {"finish-tap" #("ask dev about the passing game" "ask meera about the block" "test a missed tap with kiran" "test the raised hand with dev" "choose the tap with meera" "play the tap game with kiran" "finish the tap game with dev") "finish-hand" #("ask dev about the passing game" "ask meera about the block" "test a missed tap with kiran" "test the raised hand with dev" "choose the raised hand with meera" "play the hand game with kiran" "finish the hand game with dev")})
(setv optional-walkthroughs {"finish-hand" #("ask dev about the passing game" "ask dev about the pump" "ask meera about the block" "ask meera about saying wait" "test a missed tap with kiran" "ask kiran about the noise" "test the raised hand with dev" "ask kiran about seeing the hand" "ask dev about the path" "ask meera what counts as a pass" "ask kiran about three passes" "ask dev about the next players" "ask kiran about a repeated signal" "ask dev where the block rests" "choose the raised hand with meera" "play the hand game with kiran" "finish the hand game with dev")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
