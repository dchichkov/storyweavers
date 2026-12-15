"Mottle Waits for the Scoop"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) mottle (village.fact "birchfield-mottle") scoop (village.fact "birchfield-mottle-feed-scoop") anwar (village.one mottle.id "owner") home (village.one mottle.id "home") fold (village.one home.id "street") naji (village.fact "naji-hess") yard "mottle-feed-yard" bowl "mottle-feed-place" note "mottle-feed-note")
(assert (= "hen" (get mottle.fields "species")))
(assert (= anwar.id (scoop.one "owner")))
(assert (= mottle.id (scoop.one "used-with")))
(assert (= home.id (get (village.initial-placement scoop.id) 0)))
(assert (scoop.allowed? "shift" anwar.id))
(defn result-answer [w] (cond (in "finish-call" w.story) "Anwar called Mottle to the feed place, waited, and returned the scoop; Naji kept the note." (in "finish-wait" w.story) "Anwar set the feed down and waited for Mottle to approach; Naji kept the note." True "The family has not chosen how to begin this feed."))
(defn scoop-answer [w] (if (or (in "finish-call" w.story) (in "finish-wait" w.story)) "Anwar returned Mottle's feed scoop to its shelf at home." "Anwar handles Mottle's feed scoop; the visitor has not been offered it."))
(defn observation-answer [w] (if (in "watch-mottle" w.story) "Mottle paused near the yard while Anwar held the scoop; the family allowed time before approaching." "The family has not yet watched Mottle at the yard."))
(setv story-type
 (connected-story "Mottle Waits for the Scoop" fold.id
 "At the gate on Lime Fold, Anwar and Naji are about to feed Mottle in the closed yard. Naji wants to help, but the hen has paused away from the feed place. Anwar can call from the usual spot or put the feed down and wait; either way, he wants to let Mottle approach without a crowd at the gate."
 "Watch Mottle and agree how Anwar will begin the feed."
 {"finish-call" #("finish-call" "Anwar calls and waits for Mottle to approach the feed.") "finish-wait" #("finish-wait" "Anwar sets down feed and waits for Mottle to approach.")}
 #((Beat "ask-anwar" "ask-anwar" anwar.id
    "Anwar brings Mottle's feed scoop from its shelf at home and stands by the yard gate. ‘Mottle is my hen,’ he says. ‘I will handle the feed and close the gate. Please watch with Naji from this side so there is room for her to move.’ He holds the scoop himself; he has not offered it to the visitor."
    "Anwar kept responsibility for the hen, the feed scoop, and the yard gate." :pattern "ask ?thing about mottle" :reveal #(#(scoop.id anwar.id) #(mottle.id yard) #(bowl yard)))
   (Beat "ask-naji" "ask-naji" naji.id
    "Naji points through the gate. ‘Mottle has stopped over there. I want her to eat, but if everyone calls at once I cannot tell what she is doing,’ he says. Anwar suggests watching before deciding whether to call. Naji agrees to keep the path to the feed place clear and tell Anwar what he sees, without going into the yard."
    "Naji will watch from outside and leave the feed path clear." :pattern "ask ?thing about the feed" :after #("ask-anwar"))
   (Beat "watch-mottle" "watch-mottle" naji.id
    "Mottle stands in the closed yard and looks toward the familiar scoop. She takes a few steps, then pauses again. Naji notices the pause and says so. Anwar waits instead of moving toward her. ‘A pause tells us to give her time,’ he says. ‘It does not tell us everything she wants.’ Mottle has room to turn away from the gate."
    "Naji saw Mottle pause and Anwar gave her room and time." :pattern "watch mottle with ?thing" :after #("ask-naji"))
   (Beat "check-place" "check-place" anwar.id
    "Anwar checks the feed place inside the yard and the gate between it and the street. The place is clear and the gate can close behind him. He shows Naji where he will stand while Mottle approaches, away from the path she can use. Naji remains outside. Anwar says the amount is the hen's usual feed, not an extra portion for the game."
    "Anwar checked the closed feed place and planned to keep Mottle's path clear." :pattern "check the feed place with ?thing" :after #("watch-mottle"))
   (Beat "compare" "compare" naji.id
    "Naji asks whether Anwar will call Mottle or set the feed down quietly. Anwar says both are possible: he can use one familiar call and wait, or leave the feed in its place and wait for her to notice. In either plan he stays responsible for the scoop and gate. They will not chase Mottle or add feed to hurry her."
    "Anwar offered a familiar call or a quiet wait, with no chasing or extra feed." :pattern "compare the two starts with ?thing" :after #("check-place"))
   (Beat "agree-watch" "agree-watch" anwar.id
    "Anwar asks Naji to notice what Mottle actually does after the chosen start. If she pauses, they wait; if she turns away, they leave her space and Anwar can check again. Naji writes a short note headed ‘today’ rather than promising that the same start will work every time. Anwar agrees to put the scoop back after this feed."
    "The family agreed to watch Mottle's response and record only today's result." :pattern "agree what to watch with ?thing" :after #("compare") :reveal #(#(note naji.id)))
   (Beat "choose-call" "choose-call" anwar.id
    "You ask Anwar to use the familiar call. He enters the yard with the usual feed, closes the gate, and gives one quiet call from the feed place. Naji watches from outside without calling over him. Mottle turns toward Anwar, then pauses. He waits where he is instead of giving another call immediately."
    "Anwar gave one familiar call and waited when Mottle paused." :pattern "choose the call with ?thing" :after #("agree-watch") :group "plan")
   (Beat "finish-call" "finish-call" naji.id
    "Mottle walks to the feed place after the pause. Anwar puts down the usual feed and steps back; Naji writes that she approached after one call and a wait. Once Anwar has checked the gate, he returns the scoop to its shelf at home. The note describes this feed, not a rule that Mottle must always respond at once."
    "Mottle approached after one call and a wait; Anwar returned the scoop." :pattern "finish the call plan with ?thing" :after #("choose-call") :group "ending" :reveal #(#(mottle.id bowl) #(scoop.id home.id)))
   (Beat "choose-wait" "choose-wait" anwar.id
    "You ask Anwar to put the feed down and wait. He enters the yard, closes the gate, and sets the usual feed at its place without calling. Naji watches from outside. Mottle looks toward the feed and pauses; Anwar steps away from her path and gives her time to decide whether to approach."
    "Anwar set down the usual feed and waited quietly away from Mottle's path." :pattern "choose the quiet wait with ?thing" :after #("agree-watch") :group "plan")
   (Beat "finish-wait" "finish-wait" naji.id
    "Mottle walks to the feed place after the pause. Anwar stays back while she begins to eat, and Naji writes that she approached after the feed was set down and the group waited. Anwar checks the gate and returns the scoop to its shelf at home. The note records this feed, not a promise about every future wait."
    "Mottle approached the set feed after a quiet wait; Anwar returned the scoop." :pattern "finish the quiet plan with ?thing" :after #("choose-wait") :group "ending" :reveal #(#(mottle.id bowl) #(scoop.id home.id)))
   (Beat "ask-hen" "ask-hen" anwar.id
    "You ask whether Mottle is used to Naji standing by the gate. Anwar says Naji is familiar to her, but he still gives her room when she pauses. Naji moves back a little so the gate and the feed path stay clear. Anwar asks the visitor to watch from the same side. A familiar person being nearby is not a reason to crowd the hen."
    "Anwar and Naji gave Mottle space even though Naji is familiar to her." :pattern "ask ?thing about familiar people" :after #("ask-anwar"))
   (Beat "ask-gate" "ask-gate" anwar.id
    "Anwar points out that the gate needs to be closed whenever he is inside with Mottle. Naji can watch from the street side without holding the gate open. Anwar will open and close it himself when he takes in the feed. The visitor's job is to leave the entrance clear, not to follow him into the yard."
    "Anwar will handle the gate and the group will watch from outside." :pattern "ask ?thing about the gate" :after #("ask-naji"))
   (Beat "ask-pause" "ask-pause" naji.id
    "Naji describes exactly what he saw: Mottle walked a few steps toward the scoop and then stopped. He does not say that the stop proves she is afraid or that she has finished eating. Anwar thanks him for separating the movement from a guess about its meaning. They can give her time and watch what she does next."
    "Naji described Mottle's steps and pause without claiming to know why she stopped." :pattern "ask ?thing what the pause means" :after #("watch-mottle"))
   (Beat "ask-distance" "ask-distance" anwar.id
    "Anwar shows you the space between the gate and the feed place. He plans to step away after putting feed down, leaving Mottle a clear approach and room to turn. Naji asks whether the group should move closer to see. Anwar says they can watch from this side of the gate; a closer view is not worth blocking her path."
    "Anwar chose a position away from Mottle's path to the feed place." :pattern "ask ?thing about space to approach" :after #("check-place"))
   (Beat "ask-amount" "ask-amount" anwar.id
    "You ask if a second scoop would make Mottle come sooner. Anwar says he has prepared her usual feed and will not add more for the lesson. He keeps the scoop in his own hand and checks the amount before entering the yard. Naji agrees that their task is to watch her response, not change her feed to produce a quicker result."
    "Anwar kept the usual feed amount and did not add a second scoop." :pattern "ask ?thing about more feed" :after #("check-place"))
   (Beat "ask-call" "ask-call" naji.id
    "Naji offers to call Mottle with Anwar. Anwar asks him to let one familiar voice give the call, if the group chooses it. With several voices at once, it would be harder to notice what happened after the first call. Naji agrees to watch and keep his own voice quiet. The alternative is to set down the feed without calling."
    "Naji will let Anwar give one familiar call if that plan is chosen." :pattern "ask ?thing about calling together" :after #("compare"))
   (Beat "ask-away" "ask-away" anwar.id
    "You ask what the family will do if Mottle turns away. ‘We wait and leave her room,’ Anwar says. He can check the feed place and her response again without chasing her. Naji says he will write what happened rather than claim she came to the feed when she did not. Either choice begins a feed; neither requires a particular response from the hen."
    "Anwar will give Mottle space if she turns away, and Naji will record what happened." :pattern "ask ?thing if mottle turns away" :after #("compare"))
   (Beat "ask-note" "ask-note" naji.id
    "Naji shows you the heading on his note: today, the chosen start, and what Mottle did afterward. He leaves the last part blank until after the feed. Anwar points out that a future day could be different. Naji agrees that a note is useful because it records an observation, not because it predicts the hen's next choice."
    "Naji left the outcome blank until he could observe it." :pattern "ask ?thing about the note" :after #("agree-watch"))
   (Beat "ask-help" "ask-help" naji.id
    "Naji asks whether watching really counts as helping. Anwar says a careful description lets him know what Naji noticed while Anwar handles the gate and scoop. Naji practices saying ‘Mottle took steps and paused’ rather than ‘Mottle wants the feed now.’ Anwar agrees that the first sentence can be checked by another person looking at her."
    "Naji practiced reporting a visible action instead of guessing what Mottle wants." :pattern "ask ?thing about helping" :after #("agree-watch"))
   (Beat "ask-shelf" "ask-shelf" anwar.id
    "Anwar says the scoop normally rests on its shelf at home. After the feed he will return it there, so it is ready the next time he needs it. Naji asks whether he can take it away to play. Anwar says not today; the scoop is feed equipment, and watching the hen does not require handling it."
    "Anwar will return the feed scoop to its home shelf." :pattern "ask ?thing about the shelf" :after #("agree-watch"))
   (Beat "ask-quiet" "ask-quiet" naji.id
    "Naji and the visitor practice standing quietly at the gate while Anwar waits by the feed place. Naji notices that he can still see the hen without leaning over the gate. He steps back to the agreed place and asks the visitor to leave the entrance clear too. This is a practice of the group's position, not a test of whether Mottle will come."
    "Naji practiced watching from outside without leaning over the gate." :pattern "ask ?thing about watching quietly" :after #("agree-watch"))
   (Beat "ask-finish" "ask-finish" anwar.id
    "Anwar describes the order after Mottle approaches: let her reach the feed, keep the gate closed, and return the scoop to its shelf when he is finished with it. Naji can add the observed result to the note. If Mottle does not approach, Anwar will check again rather than ask Naji to write a result that has not happened."
    "Anwar planned to check the gate, return the scoop, and record only an observed result." :pattern "ask ?thing about the finish" :after #("agree-watch"))
   (Beat "ask-change" "ask-change" naji.id
    "Naji asks whether the group can change its plan if Mottle stays away. Anwar says yes: they can pause, look again, and decide what she needs without forcing the first choice to work. The two starts are offers of time and space, not instructions that Mottle must follow. Naji adds a space on the note for any change."
    "Naji can record a change of plan if Mottle does not approach." :pattern "ask ?thing about changing the plan" :after #("agree-watch"))
   (Beat "ask-scoop" "ask-scoop" anwar.id
    "You ask to borrow the scoop for another animal. Anwar says the scoop is his and is used with Mottle. He can decide whether to lend it, but today he needs it for the hen's feed. He will return it to its shelf afterward. Naji does not take it either; watching and describing what happens is a separate job."
    "Anwar retained Mottle's scoop and will return it after feeding." :pattern "ask ?thing about the scoop" :after #("ask-anwar")))
 :rooms [fold.id home.id] :cast {anwar.id fold.id naji.id fold.id}
 :props {mottle.id yard scoop.id None yard fold.id bowl yard note None}
 :local {yard (Entity "feature" "the closed hen yard" #("yard") "Mottle has room to move inside while the group watches from the gate.") bowl (Entity "feature" "the feed place" #("feed place") "Anwar sets Mottle's usual feed here inside the yard.") note (Entity "feature" "Naji's feed note" #("note") "A note about what Mottle did during this feed.")}
 :fixtures [mottle.id scoop.id yard bowl note] :closed [home.id] :aliases {anwar.id #("anwar") naji.id #("naji")}
 :answers {"how did mottle approach the feed" result-answer "where is mottle's scoop" scoop-answer "what did the family observe" observation-answer} :village village))
(setv entry-room fold.id anchor-facts #("birchfield-mottle" "birchfield-mottle-feed-scoop" "birchfield-25-lime-fold" "lime-fold" "anwar-hess" "naji-hess")
 walkthroughs {"finish-call" #("ask anwar about mottle" "ask naji about the feed" "watch mottle with naji" "check the feed place with anwar" "compare the two starts with naji" "agree what to watch with anwar" "choose the call with anwar" "finish the call plan with naji") "finish-wait" #("ask anwar about mottle" "ask naji about the feed" "watch mottle with naji" "check the feed place with anwar" "compare the two starts with naji" "agree what to watch with anwar" "choose the quiet wait with anwar" "finish the quiet plan with naji")})
(setv optional-walkthroughs {"finish-call" #("ask anwar about mottle" "ask anwar about the scoop" "ask anwar about familiar people" "ask naji about the feed" "ask anwar about the gate" "watch mottle with naji" "ask naji what the pause means" "check the feed place with anwar" "ask anwar about space to approach" "ask anwar about more feed" "compare the two starts with naji" "ask naji about calling together" "ask anwar if mottle turns away" "agree what to watch with anwar" "ask naji about the note" "ask naji about helping" "ask anwar about the shelf" "ask naji about watching quietly" "ask anwar about the finish" "ask naji about changing the plan" "choose the call with anwar" "finish the call plan with naji")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
