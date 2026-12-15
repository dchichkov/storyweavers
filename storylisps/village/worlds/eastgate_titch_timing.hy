"Titch Before and After"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "east-avenue") home (village.fact "eastgate-29-east-avenue") titch (village.fact "eastgate-titch") scoop (village.fact "eastgate-titch-seed-scoop") jem (village.fact "jem-nash") bina (village.fact "bina-gray") ned (village.fact "ned-lloyd") cage "titch-timing-cage" near "titch-near-perch" far "titch-far-perch" board "titch-timing-board" early "titch-early-note" later "titch-later-note" now-note "titch-now-plan" wait-note "titch-wait-plan" doorway "titch-doorway-place")
(assert (= road.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= "finch" (get titch.fields "species")))
(assert (= jem.id (titch.one "owner")))
(assert (= home.id (titch.one "home")))
(assert (= jem.id (scoop.one "owner")))
(assert (= titch.id (scoop.one "used-with")))
(assert (scoop.allowed? "shift" jem.id))
(assert (in bina.id (jem.targets "neighbor")))
(assert (in ned.id (jem.targets "neighbor")))
(assert (= "startle" (titch.attribute "risk" "baseline")))
(defn observation-answer [w] (cond (in "watch-later" w.story) "Soon after the arrival Titch moved to the far perch; later, during a quiet approach, Titch stayed on the near perch." (in "watch-early" w.story) "Soon after the arrival Titch moved to the far perch; the later quiet approach has not been watched." True "The group has not yet compared the two moments."))
(defn plan-answer [w] (cond (in "finish-now" w.story) "Jem made the agreed quiet seed check after Titch settled; Titch stayed on the near perch." (in "finish-wait" w.story) "Jem postponed the seed check and left Titch on the near perch while the visitors moved away." True "Jem has not chosen when to make the seed check."))
(defn owner-answer [w] "Titch is Jem's finch. Jem owns and handles the seed scoop; the family home remains private.")
(setv story-type (connected-story "Titch Before and After" road.id
 "At Jem's open doorway on East Avenue, Bina and Ned have arrived while Titch is on a perch inside. Jem wants to check Titch's seed, but first asks the visitors to notice what the finch does soon after their arrival and after a quiet wait."
 "Compare the two moments, then choose when Jem will check the seed."
 {"finish-now" #("finish-now" "Jem checks the seed quietly after Titch settles.") "finish-wait" #("finish-wait" "Jem postpones the check and lets the visitors move away.")}
 #(
 (Beat "ask-jem" "ask-jem" jem.id
 "Jem welcomes Bina and Ned to the open doorway. ‘Titch is my finch,’ they say. ‘I need to check the seed, but the arrival made a sound. Let us watch before I approach the cage.’ Jem owns Titch's seed scoop and will handle it. Bina and Ned agree to remain at the offered doorway rather than enter the family home or reach toward the bird."
 "Jem will watch Titch before approaching with the seed scoop." :pattern "ask ?thing about titch")
 (Beat "ask-bina" "ask-bina" bina.id
 "Bina says she heard the door as she arrived and saw Titch flutter. ‘I cannot tell whether the door caused it,’ she says. Ned asks Jem to mark where Titch is now so they can compare later. Jem points to the near and far perches inside the cage and asks the group to describe only what they can see, not what they think the bird is feeling."
 "Bina heard the arrival and saw movement but does not claim the sound caused it." :pattern "ask ?thing about the arrival" :after #("ask-jem"))
 (Beat "watch-early" "watch-early" ned.id
 "Soon after the arrival, Ned sees Titch flutter from the near perch to the far perch. He says where the finch started and where it stopped. Jem writes the two places on an early note and keeps the scoop still. Bina asks if that proves every arrival will cause the same movement. Ned says no; this is one observation at one moment. The group waits quietly before looking again."
 "Soon after the arrival, Titch moved from the near perch to the far perch." :pattern "watch the first moment with ?thing" :after #("ask-bina") :reveal #(#(titch.id far) #(early board)))
 (Beat "wait-quiet" "wait-quiet" jem.id
 "Jem and the visitors wait quietly at the doorway. Titch returns to the near perch without anyone calling or reaching into the cage. Jem leaves the scoop where it is and asks Bina to tell them when the group is ready for a second observation. Ned points out that the time and the group's movement are both different now, so the next result should not be treated as a perfect test of one cause."
 "After a quiet wait Titch returned to the near perch; the scoop remains still." :pattern "wait quietly with ?thing" :after #("watch-early") :reveal #(#(titch.id near)))
 (Beat "watch-later" "watch-later" bina.id
 "Later, Jem approaches the cage slowly without the scoop and pauses. Titch stays on the near perch while Bina watches. Ned asks whether that means Titch will always stay there during an approach. ‘No,’ Jem says. ‘This is what we saw now.’ Jem writes a later note beside the first: early movement to the far perch; later still on the near perch during the quiet approach."
 "During the later quiet approach, Titch stayed on the near perch." :pattern "watch the later moment with ?thing" :after #("wait-quiet") :reveal #(#(later board)))
 (Beat "ask-choice" "ask-choice" jem.id
 "Jem compares the notes. They can make the seed check quietly now that Titch is settled, or wait until Bina and Ned have moved away from the doorway. Bina says she is happy to leave; Ned says he can wait for Jem's report. Neither observation guarantees the bird's next movement. Jem will watch Titch again and stop if the finch moves away during the check."
 "Jem can check quietly now or wait until the visitors move away." :pattern "ask ?thing about the timing" :after #("watch-later"))
 (Beat "choose-now" "choose-now" jem.id
 "Jem chooses the quiet check now. Bina and Ned remain still at the offered doorway. Jem picks up the seed scoop and approaches slowly, watching Titch. The finch stays on the near perch while Jem checks the seed and returns the scoop to its place. Jem puts a note on the board: the check happened after the quiet wait, not immediately on arrival."
 "Jem checks the seed after the wait while Titch stays on the near perch." :pattern "choose the quiet check with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(now-note board)))
 (Beat "choose-wait" "choose-wait" jem.id
 "Jem chooses to postpone the check until Bina and Ned have moved away. The visitors step back from the doorway, and Jem leaves the seed scoop in its place. Titch remains on the near perch. Jem writes a note that the check is still to be done; the family should not mistake a planned check for one that happened. Bina agrees to hear the result later if Jem wants to share it."
 "Jem postpones the seed check and the visitors move away from the doorway." :pattern "choose to wait with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(wait-note board) #(bina.id road.id) #(ned.id road.id)))
 (Beat "finish-now" "finish-now" jem.id
 "Jem reads the note with Bina and Ned. The seed was checked after the quiet wait, and Titch remained on the near perch during that check. The scoop is back in Jem's place; no visitor handled it. Ned says the two earlier notes show what changed in position, not a rule for every arrival. Jem agrees to watch Titch again on another day rather than predict a response from this visit."
 "Jem checked after the wait; Titch stayed on the near perch and the scoop was returned." :pattern "finish the quiet check with ?thing" :after #("choose-now") :group "ending")
 (Beat "finish-wait" "finish-wait" jem.id
 "Jem reads the waiting note from the doorway. Titch remains on the near perch, the scoop has not moved, and the seed check is still to come. Bina and Ned give Jem space by the entrance. Ned says the early and later notes are observations, not proof of why Titch moved. Jem agrees to make the check after the visitors leave and to watch the bird again then."
 "The check remains pending; Titch stays on the near perch and the scoop remains in place." :pattern "finish the waiting plan with ?thing" :after #("choose-wait") :group "ending")
 (Beat "ask-home" "ask-home" jem.id
 "You ask if you should fetch the scoop. Jem says the home is for family and they have offered only a view from the doorway. The scoop belongs to Jem and is kept at home for Titch. Jem will handle it when they choose to check. Bina says the visitors can help by describing what they see without entering or reaching toward the cage."
 "Jem handles the scoop and keeps the family home private." :pattern "ask ?thing about the doorway" :after #("ask-jem"))
 (Beat "ask-perches" "ask-perches" ned.id
 "Ned points to the near and far perches. He can see both from the offered doorway and does not need to open the cage. Jem asks him to name where Titch begins and ends rather than use a word like ‘nervous’ as if it were something directly visible. Ned agrees and watches for movement. Bina keeps the route to the doorway clear for anyone passing."
 "Ned can name both perch positions without opening the cage." :pattern "ask ?thing about the perches" :after #("ask-bina"))
 (Beat "ask-cause" "ask-cause" bina.id
 "Bina repeats the early observation: she heard the door and Ned saw Titch move. The two happened near each other in time, but the group did not establish a single cause. Jem says the doorway, the people, and the sound all changed around the arrival. They can use the observation to choose a quieter approach without claiming they know exactly why the finch moved."
 "The early movement followed an arrival but does not establish a single cause." :pattern "ask ?thing about the first movement" :after #("watch-early"))
 (Beat "ask-scoop" "ask-scoop" jem.id
 "Jem points to Titch's seed scoop and says it belongs to them and stays at home for the finch. They do not pick it up during the observations. Bina asks if the check will necessarily add seed. Jem says they will first look at what is there and do only what is needed. Ned agrees not to infer an amount from the sound of the scoop or from Titch's position."
 "Jem keeps the scoop still during the observations and will look before deciding what is needed." :pattern "ask ?thing about the scoop" :after #("ask-jem"))
 (Beat "ask-time" "ask-time" ned.id
 "Ned asks how the group will tell the two observations apart. Jem writes ‘soon after arrival’ on one note and leaves room for a later note after the quiet wait. Bina says a clock time is not necessary to describe this short sequence, but the order matters. Ned agrees to name the perch positions as well as when he watched. The first note stays on the board."
 "The notes will distinguish the moment soon after arrival from the later quiet approach." :pattern "ask ?thing about the time" :after #("watch-early"))
 (Beat "ask-wait" "ask-wait" bina.id
 "Bina asks whether the group should call Titch back to the near perch. Jem says no; the finch can choose where to perch while they wait. They keep the scoop still and leave the cage closed. Ned says they can record a return if they see one, or write that Titch remained far. The wait gives them another observation, not a way to make a particular result happen."
 "The group waits without calling Titch to a particular perch." :pattern "ask ?thing about waiting quietly" :after #("watch-early"))
 (Beat "ask-approach" "ask-approach" jem.id
 "Jem describes the later approach before making it: they will move slowly toward the cage and pause without taking the scoop. Bina will watch the near perch. Ned asks if Titch must remain there. ‘No,’ Jem says. ‘Tell me what happens, and I can stop if Titch moves away.’ The visitors remain at the doorway and leave Jem a clear path back."
 "Jem will pause during a slow approach and stop if Titch moves away." :pattern "ask ?thing about the approach" :after #("wait-quiet"))
 (Beat "ask-check" "ask-check" bina.id
 "Bina asks what she should do if Jem chooses to check now. Jem says Bina and Ned can remain still and watch from the offered place; Jem alone will handle the scoop. If the group chooses to wait instead, the visitors will move away and Jem will check later. Ned says he wants the note to distinguish a completed check from a plan. Jem agrees."
 "The note will distinguish a completed seed check from a later plan." :pattern "ask ?thing about the check" :after #("ask-choice"))
 (Beat "ask-later" "ask-later" ned.id
 "Ned compares the notes. In the first moment Titch moved from near to far. In the later moment the finch remained near while Jem approached slowly. He asks whether the two approaches were identical. Jem says no: time had passed, the visitors were quiet, and the scoop was not used. The notes describe two moments; they do not prove which difference mattered."
 "The moments were different in time and activity, so the comparison does not establish one cause." :pattern "ask ?thing about the two notes" :after #("watch-later")))
 :rooms [road.id] :cast {jem.id road.id bina.id doorway ned.id doorway titch.id near} :props {scoop.id cage cage road.id near cage far cage board road.id early None later None now-note None wait-note None doorway road.id}
 :local {doorway (Entity "feature" "offered doorway place" #("doorway") "The place from which Jem invited Bina and Ned to watch.") cage (Entity "feature" "Titch's cage" #("cage") "A cage visible from the offered doorway.") near (Entity "feature" "near perch" #("near perch") "The perch nearer the doorway view.") far (Entity "feature" "far perch" #("far perch") "The perch farther from the doorway view.") board (Entity "feature" "timing board" #("board") "A board for the two observations and chosen plan.") early (Entity "item" "early observation" #("early note") "Soon after the arrival Titch moved from near to far.") later (Entity "item" "later observation" #("later note") "After a quiet wait Titch stayed near during Jem's slow approach.") now-note (Entity "item" "quiet check note" #("plan") "Jem checked the seed after the quiet wait while Titch stayed near.") wait-note (Entity "item" "waiting check note" #("plan") "Jem postponed the seed check until the visitors moved away.")}
 :fixtures [scoop.id cage near far board early later now-note wait-note doorway] :open-holders {cage "in" near "on" far "on" board "on" doorway "on"} :aliases {jem.id #("jem") bina.id #("bina") ned.id #("ned") titch.id #("titch")}
 :answers {"observation" observation-answer "plan" plan-answer "owner" owner-answer} :village village))
(setv entry-room road.id anchor-facts #("east-avenue" "eastgate-29-east-avenue" "eastgate-titch" "eastgate-titch-seed-scoop" "jem-nash" "bina-gray" "ned-lloyd") walkthroughs {"finish-now" #("ask jem about titch" "ask bina about the arrival" "watch the first moment with ned" "wait quietly with jem" "watch the later moment with bina" "ask jem about the timing" "choose the quiet check with jem" "finish the quiet check with jem") "finish-wait" #("ask jem about titch" "ask bina about the arrival" "watch the first moment with ned" "wait quietly with jem" "watch the later moment with bina" "ask jem about the timing" "ask bina about the check" "choose to wait with jem" "finish the waiting plan with jem")})
(setv optional-walkthroughs {"finish-wait" #("ask jem about titch" "ask jem about the doorway" "ask jem about the scoop" "ask bina about the arrival" "ask ned about the perches" "watch the first moment with ned" "ask bina about the first movement" "ask ned about the time" "ask bina about waiting quietly" "wait quietly with jem" "ask jem about the approach" "watch the later moment with bina" "ask ned about the two notes" "ask jem about the timing" "ask bina about the check" "choose to wait with jem" "finish the waiting plan with jem")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
