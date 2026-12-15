"One Counter in the Wind"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      ring (v.fact "nora-vale-key-ring")
      nora (v.fact "nora-vale")
      kit (v.fact "kit-vale")
      home (v.fact "four-wren-lane")
      lane (v.fact "wren-lane")
      start-pad "vale-contest-start-pad"
      open-pad "vale-contest-open-pad"
      tray "vale-contest-shelter-tray"
      counter "vale-contest-paper-counter")

(assert (and (= (get nora.fields "pronouns") "she")
             (= (get kit.fields "pronouns") "he")))
(assert (and (= (ring.attribute "base") "steel")
             (= (ring.one "owner") nora.id)
             (ring.allowed? "lend" nora.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (lane.attribute "access") "open")
             (in "alder-close" (lane.targets "joins"))))
(assert (in kit.id (nora.targets "child")))

(setv entry-room lane.id
      anchor-facts #("nora-vale-key-ring" "nora-vale" "kit-vale"
                     "four-wren-lane" "wren-lane"))

(defn counter-place [w]
  (at-item w counter))

(defn ring-place [w]
  (at-item w ring.id))

(defn trial-score [w]
  (cond
    (in "find-error" w.story)
    "Kit first counted three taps as three counters. You found the same blue dot each time: there was one counter."
    (in "tally-trial" w.story)
    "Kit has called the three taps three counters. Nobody has checked that count yet."
    (in "send-trial" w.story)
    "The counter made three taps on the open pad. Kit has not called a score yet."
    True
    "The trial has not been sent yet."))

(defn game-rule [w]
  (if (in "agree-rule" w.story)
    "One counter landing in a marked place gets one point. If the points are equal, a counter that stays still for Nora's count of three wins the tie. The count happens before a ring is added."
    "The players have not agreed on the final rule yet."))

(defn final-score [w]
  (cond
    (in "watch-shelter" w.story)
    "The counter landed in the sheltered tray: one point. It stayed still for Nora's count of three. Under the old way of counting, its single tap would have looked worse than three."
    (in "watch-open" w.story)
    "The counter landed on the open pad: one point. It lifted in the breeze during Nora's count, before the ring was added. Its three taps would have looked better under the old count."
    (in "slide-shelter" w.story)
    "The counter has landed in the sheltered tray. Nora has not counted its stillness yet."
    (in "slide-open" w.story)
    "The counter has landed on the open pad. Nora has not counted its stillness yet."
    True
    "The final counter has not landed yet."))

(defn ring-plan [w]
  (cond
    (in "lend-ring" w.story)
    "Nora lent her ring to the game. She kept it in her hand until it was needed. "
    (in "offer-ring" w.story)
    "Nora offered to lend her ring to the game, but has not yet lent it. "
    True
    "Nora has not offered her ring to the game yet. "))

(defn ring-answer [w]
  (+ (ring-plan w) (ring-place w)))

(setv story-type
 (connected-story
  "Nora and the Three Taps"
  lane.id
  "A little paper counter skips off a pad on Wren Lane. ‘Three!’ Kit calls as it taps the paving, though there is only one blue dot in sight. Nora catches her key ring against her palm and laughs. A breeze is coming along the lane. Kit wants a final round of their game, and he wants you to send the counter."
  "Help Kit and Nora find a rule, then play the final counter."
  {"open-end" #("open-pad-finish"
                "The counter is on the open pad with Nora's ring on it. Kit can see its blue dot from both sides of the lane.")
   "shelter-end" #("sheltered-tray-finish"
                   "The counter is in the sheltered tray. Nora's ring rests beside it, and the counter stayed still without the ring.")}

  #((Beat "catch-counter" "catch-counter" counter
     "You catch the paper counter before it reaches the curb. It is a small square with a blue dot on one side and a crease across a corner. Kit holds out the start pad; you set the counter on it. ‘That was only the practice start,’ he says. Nora opens her hand again, her green key ring resting against her fingers."
     "You caught the counter and set it on the start pad."
     :reveal #(#(counter start-pad))
     :pattern "catch ?thing before it slides")

    (Beat "send-trial" "send-trial" counter
     "You flick the counter along the paving toward the open pad. Its corner hits the pad, lifts, hits again, and gives a third little tap before it settles. Kit follows each sound with a finger. Nora bends to see the blue dot. ‘A lively one,’ she says. The counter rests on the open pad, with its creased corner pointing toward the street."
     "The trial counter made three taps and landed on the open pad."
     :after #("catch-counter")
     :reveal #(#(counter open-pad))
     :pattern "send ?thing on the trial")

    (Beat "tally-trial" "tally-trial" kit.id
     "‘Three counters on the pad!’ Kit says, and holds up three fingers. ‘That's my best score.’ Nora looks from his fingers to the pad. She doesn't take a finger down for him. ‘Tell me what you counted,’ she says. Kit taps the air three times, as quick as the sounds were. He is pleased enough that he nearly starts another round at once."
     "Kit counted three taps as three counters."
     :after #("send-trial")
     :pattern "hear the trial score from ?thing")

    (Beat "find-error" "find-error" counter
     "You point to the blue dot, then trace the creased corner. There is one square on the pad, not three. Kit bends close and follows your finger. ‘Oh. I counted every time it hit.’ His hand stays in the air for a moment; then he folds two fingers down. Nora smiles. ‘You heard three things. We were trying to count something else.’"
     "You showed Kit that the three taps came from one counter."
     :after #("tally-trial")
     :pattern "trace the blue dot on ?thing")

    (Beat "reset-counter" "reset-counter" counter
     "You lift the counter from the open pad and put it back on the start pad. Kit smooths the creased corner with one finger, but the crease pops up again. ‘It can stay,’ he says. ‘I know which one it is now.’ Nora sets the two marked places within sight of the start. The open pad has a clear view; the tray has a low side against the breeze."
     "You returned the counter to the start pad."
     :after #("find-error")
     :reveal #(#(counter start-pad))
     :pattern "return ?thing to the start")

    (Beat "offer-ring" "offer-ring" nora.id
     "Nora turns her ring over in her palm. The green steel has a soft shine, and its edge is round. ‘I brought this out with me. I could lend it to our game if the paper needs a little weight,’ she says. Kit reaches toward it, then waits. Nora keeps hold of the ring while you all decide what the final round should count."
     "Nora offered her ring as a possible weight."
     :after #("find-error")
     :pattern "hear the weight idea from ?thing")

    (Beat "agree-rule" "agree-rule" kit.id
     "You suggest one point for a counter that lands in either marked place. Kit wants the taps to count; Nora wants a way to tell whether the paper will stay. You offer a tie rule: after landing, Nora counts to three without a weight on the paper. A counter that stays still wins the tie. Kit thinks, then nods. ‘One point first. Then the wait.’"
     "The players agreed to count a landing and use stillness to break a tie."
     :after #("reset-counter" "offer-ring")
     :pattern "settle the final rule with ?thing")

    (Beat "lend-ring" "lend-ring" nora.id
     "‘I'll lend my ring to the game,’ Nora says. ‘After the count, we can put it where it helps.’ She holds it up for Kit to see, then closes her fingers around it again. Nobody has moved the counter for the final round. Kit points to the open pad and then to the tray. ‘You get to choose where to send it,’ he tells you."
     "Nora lent her ring to the game and kept it in her hand for now."
     :after #("agree-rule")
     :pattern "accept the ring offer from ?thing")

    (Beat "choose-open" "choose-open" kit.id
     "You choose the open pad. Kit grins at the clear space around it. ‘From here we can both see the dot,’ he says, moving to the other side of the start pad. Nora looks along the lane; a light breeze lifts her cuff. The counter remains on the start pad. Kit holds his hand above it, then draws back so you can make the final send."
     "You chose the open pad; the counter has not moved."
     :after #("lend-ring")
     :group "final-place"
     :pattern "choose the open pad with ?thing")

    (Beat "slide-open" "slide-open" counter
     "You flick the counter toward the open pad. The creased corner catches first. Tap, tap, tap: it rises and falls twice and comes to rest inside the mark. Kit's three fingers start to rise again. He catches himself and holds up one instead. ‘One counter,’ he says, with a sideways look at Nora. The dot is clear to both of them across the lane."
     "The final counter made three taps and landed on the open pad."
     :after #("choose-open")
     :reveal #(#(counter open-pad))
     :pattern "send ?thing to the open pad")

    (Beat "watch-open" "watch-open" nora.id
     "Nora counts slowly. ‘One, two, three.’ At two, the breeze lifts the creased corner; at three, the counter turns a little on the pad. Kit watches his finger instead of pressing it down. ‘One point, but it didn't stay still,’ he says. He sounds disappointed, then looks across the lane and adds, ‘I can still see the dot from here.’"
     "The open counter got one point but moved during the count."
     :after #("slide-open")
     :pattern "count the open wait with ?thing")

    (Beat "weight-open" "weight-open" nora.id
     "You ask Nora to set the ring on the counter now that the count is over. She opens her hand and lowers the steel ring onto the blue dot's edge, leaving enough of the dot showing for Kit to find it. The paper stops turning. Kit walks to Nora's side and back again. He can see the mark from both places, and the counter stays on the open pad."
     "Nora placed her ring on the counter after the count."
     :after #("watch-open")
     :reveal #(#(ring.id counter))
     :pattern "ask ?thing to weight the open counter")

    (Beat "open-end" "finish-open" kit.id
     "Kit crouches beside the open pad, careful not to touch the ring. ‘Three taps sounded like three points,’ he says. ‘One point sounds smaller, but it's the right one.’ He stands on the other side again and spots the blue dot at once. Nora leaves her ring on the paper for the moment. The open pad gives them a clear view, even with the breeze."
     "The final counter remains visible on the open pad under Nora's ring."
     :after #("weight-open")
     :pattern "finish the open round with ?thing")

    (Beat "choose-shelter" "choose-shelter" kit.id
     "You choose the sheltered tray. Kit looks at its low side, then at the open pad. ‘It might only tap once in there,’ he says. Nora asks whether he wants to change the rule because of that. He shakes his head. The counter is still on the start pad, and the tray waits a little way ahead with its raised side facing the breeze."
     "You chose the sheltered tray; the counter has not moved."
     :after #("lend-ring")
     :group "final-place"
     :pattern "choose the sheltered tray with ?thing")

    (Beat "slide-shelter" "slide-shelter" counter
     "You give the counter a short flick. It slides into the tray with one soft tap against the low side and stops, blue dot up. Kit raises one finger. ‘One tap and one counter,’ he says. The sound is less lively than the three taps on the open pad. Nora bends down so she can see over the tray's side without putting a hand inside."
     "The final counter made one tap and landed in the sheltered tray."
     :after #("choose-shelter")
     :reveal #(#(counter tray))
     :pattern "send ?thing into the sheltered tray")

    (Beat "watch-shelter" "watch-shelter" nora.id
     "Nora counts, ‘One, two, three.’ The breeze brushes the outside of the tray, but the counter does not turn. Kit leans over the low side and checks the creased corner. ‘It stayed! That's the tie,’ he says. He taps the tray once with his finger, away from the paper. What sounded like the smaller result under his old count has kept its place."
     "The sheltered counter got one point and stayed still through the count."
     :after #("slide-shelter")
     :pattern "count the sheltered wait with ?thing")

    (Beat "place-shelter-ring" "place-shelter-ring" nora.id
     "You ask Nora to set her ring beside the counter in the tray. She puts it down with a small steel click, leaving a gap between ring and paper. ‘It didn't need the weight for the count,’ she says. ‘It's here if the breeze changes.’ Kit peers over the side again. He can see both the dot and the gap, although he has to come closer."
     "Nora placed her ring beside the counter in the sheltered tray."
     :after #("watch-shelter")
     :reveal #(#(ring.id tray))
     :pattern "ask ?thing to place the ring beside the counter")

    (Beat "shelter-end" "finish-shelter" kit.id
     "Kit brings his face level with the tray. ‘From back there I can't see all of it,’ he says. He takes one step closer and finds the blue dot. ‘But it stayed without the ring.’ Nora lets him point out the gap between the paper and the steel. He holds up one finger again, this time with a smile, and leaves the counter where it landed."
     "The counter remains sheltered, with Nora's ring beside it."
     :after #("place-shelter-ring")
     :pattern "finish the sheltered round with ?thing")

    (Beat "kit-taps" "hear-taps" kit.id
     "Kit taps three times on his knee, then holds out one hand. ‘I thought each sound meant another counter,’ he says. ‘I didn't see another blue dot. I just liked how fast the score rose.’ He tries the taps again, more slowly, and laughs at himself. Nora lets him finish. His first count was about the trial sounds, not about any later send."
     "Kit explained why he counted the trial taps."
     :after #("find-error")
     :pattern "ask ?thing about the three taps")

    (Beat "nora-ring" "hear-ring" nora.id
     "Nora opens her hand enough to show you the ring she brought out. ‘It's mine,’ she says. ‘I use it to unlock, so I want to know where it is when we're done.’ Its green surface does not shine, and the steel feels cool when she turns it against her thumb. She does not pass it over. Kit asks if it could hold paper still."
     "Nora showed her own ring and explained why she wants to keep track of it."
     :pattern "ask ?thing about the ring")

    (Beat "kit-places" "compare-places" kit.id
     "Kit points first toward the open pad, then toward the tray. ‘I can see the open one from farther away. The tray has that side to stop the breeze.’ He holds his hand up like a wall, leaving a gap at the top. ‘It's not a lid. You can still get the counter out.’ He seems to like that the two places ask for different sends."
     "Kit compared the clear view and the sheltered side."
     :after #("agree-rule")
     :pattern "compare the marked places with ?thing"))

  :rooms [lane.id home.id]
  :closed [home.id]
  :cast {nora.id lane.id kit.id lane.id}
  :props {ring.id nora.id
          start-pad lane.id
          open-pad lane.id
          tray lane.id
          counter lane.id}
  :local {start-pad (Entity "feature" "the start pad" #("start pad")
                            "A small flat pad marking where the paper starts.")
          open-pad (Entity "feature" "the open pad" #("open pad")
                           "A marked pad with a clear view from both sides.")
          tray (Entity "feature" "the sheltered tray" #("sheltered tray" "tray")
                       "A marked tray with a low side facing the breeze.")
          counter (Entity "feature" "the paper counter" #("counter" "paper counter")
                          "A small paper square with a blue dot and a creased corner.")}
  :fixtures [ring.id start-pad open-pad tray counter]
  :open-holders {start-pad "on" open-pad "on" tray "in" counter "on"}
  :aliases {nora.id #("nora") kit.id #("kit") ring.id #("key ring" "ring")}
  :answers {"where is the counter" counter-place
            "where is noras key ring" ring-answer
            "what was the trial score" trial-score
            "what is the final rule" game-rule
            "what is the final score" final-score}
  :village v))

(setv common
 #("ask nora about the ring"
   "where is the counter"
   "where is noras key ring"
   "catch counter before it slides"
   "where is the counter"
   "where is noras key ring"
   "send counter on the trial"
   "where is the counter"
   "where is noras key ring"
   "hear the trial score from kit"
   "trace the blue dot on counter"
   "return counter to the start"
   "where is the counter"
   "where is noras key ring"
   "hear the weight idea from nora"
   "settle the final rule with kit"
   "accept the ring offer from nora"))

(setv walkthroughs
 {"open-end"
  (+ common
     #("choose the open pad with kit"
       "where is the counter"
       "where is noras key ring"
       "send counter to the open pad"
       "where is the counter"
       "where is noras key ring"
       "count the open wait with nora"
       "where is the counter"
       "where is noras key ring"
       "ask nora to weight the open counter"
       "where is the counter"
       "where is noras key ring"
       "finish the open round with kit"))
  "shelter-end"
  (+ common
     #("choose the sheltered tray with kit"
       "where is the counter"
       "where is noras key ring"
       "send counter into the sheltered tray"
       "where is the counter"
       "where is noras key ring"
       "count the sheltered wait with nora"
       "where is the counter"
       "where is noras key ring"
       "ask nora to place the ring beside the counter"
       "where is the counter"
       "where is noras key ring"
       "finish the sheltered round with kit"))})

(setv optional-walkthroughs
 {"shelter-end"
  (+ common
     #("ask kit about the three taps"
       "compare the marked places with kit"
       "what was the trial score"
       "what is the final rule"
       "choose the sheltered tray with kit"
       "where is the counter"
       "where is noras key ring"
       "send counter into the sheltered tray"
       "where is the counter"
       "where is noras key ring"
       "count the sheltered wait with nora"
       "what is the final score"
       "where is the counter"
       "where is noras key ring"
       "ask nora to place the ring beside the counter"
       "where is the counter"
       "where is noras key ring"
       "finish the sheltered round with kit"))})
