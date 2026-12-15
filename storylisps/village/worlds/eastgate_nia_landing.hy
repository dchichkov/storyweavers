"Nia's Landing Without a Push"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "gravel-cross") home (village.fact "eastgate-27-gravel-cross") nia (village.fact "nia-gray") bina (village.fact "bina-gray") meg (village.fact "meg-gray") boat (village.fact "nia-gray-toy-boat") tray "nia-landing-tray" start "nia-landing-start" left "nia-landing-left" right "nia-landing-right" fan "nia-landing-fan" card-left "nia-left-note" card-right "nia-right-note")
(assert (= road.id (home.one "street")))
(assert (= "family" (get home.fields "access")))
(assert (= nia.id (boat.one "owner")))
(assert (= "float" (get boat.fields "use")))
(assert (= home.id (boat.one "kept-at")))
(assert (boat.allowed? "shift" nia.id))
(assert (in bina.id (nia.targets "parent")))
(assert (in meg.id (nia.targets "parent")))
(defn boat-answer [w] (cond (= (.get w.positions boat.id) left) "Nia's boat is at the left landing." (= (.get w.positions boat.id) right) "Nia's boat is at the right landing." (= (.get w.positions boat.id) start) "Nia's boat is at the start of the test tray." True "Nia has her toy boat before the launch."))
(defn plan-answer [w] (cond (= (.get w.positions boat.id) left) "Nia aimed toward the left landing before release and let the boat arrive without touching it again." (= (.get w.positions boat.id) right) "Nia released toward the middle and used the fan to guide the boat to the right landing without touching it." True "Nia has not chosen a landing plan."))
(defn rule-answer [w] "Nia owns and moves the toy boat. For this game she may set it at the start but will not touch it again until it reaches a landing.")
(setv story-type (connected-story "Nia's Landing Without a Push" road.id
 "Outside their home on Gravel Cross, Nia has a shallow tray of water and two paper landing places for her toy boat. She wants a new game: once she releases the boat, nobody may touch it until it reaches a landing. Bina and Meg help her try two ways to make the trip."
 "Try the no-touch rule and let Nia choose a landing plan."
 {"finish-left" #("finish-left" "Nia aims at the left landing before release.") "finish-right" #("finish-right" "Nia uses a fan to guide the released boat to the right landing.")}
 #(
 (Beat "ask-nia" "ask-nia" nia.id
 "Nia brings her wooden toy boat outside and sets it beside a shallow water tray. ‘I want to choose a landing, but I do not want anyone to push the boat after I let go,’ she says. Bina points to two separate paper landing places at the tray edge. Meg offers a small fan that can move air over the water. Nia keeps her own boat and agrees to test before choosing."
 "Nia owns the boat and proposes no touching it after release until a landing." :pattern "ask ?thing about the boat" :reveal #(#(boat.id nia.id)))
 (Beat "ask-bina" "ask-bina" bina.id
 "Bina marks a start at one edge of the tray and places the two landing cards at the other. She keeps the tray on a steady board away from the public path. ‘You can aim the boat at the left place before you release it,’ she tells Nia. ‘Or you can start toward the middle and try Meg's fan to guide it right.’ Nia says she wants to see what the fan does without a hand on the boat."
 "Bina offers an aimed launch or a fan-guided launch to different landing places." :pattern "ask ?thing about the landing places" :after #("ask-nia"))
 (Beat "test-float" "test-float" nia.id
 "Nia sets her boat gently on the still water and lets go near the start. It floats. She waits before taking it back at the tray edge; Bina does not touch the boat while it is moving. Meg says the game needs a clear end to each trial: the boat must reach an edge or Nia can call a stop and take back her own boat. Nia returns it to the start for the next test."
 "The boat floats in the tray; Nia can stop a trial and take back her own boat." :pattern "test the float with ?thing" :after #("ask-bina") :reveal #(#(boat.id start)))
 (Beat "test-fan" "test-fan" meg.id
 "Meg shows the fan over a clear patch of water, then asks Nia before using it near the boat. Nia agrees. Meg makes one gentle movement of air behind the floating boat; it moves toward the tray edge without the fan touching it. Nia takes back her boat at the edge and sets it back at the start. Bina says one fan movement worked here, but they should watch the actual launch rather than assume every puff will do the same."
 "A gentle fan movement moved the boat without touching it; Nia took it back at the edge." :pattern "test the fan with ?thing" :after #("test-float") :reveal #(#(boat.id start)))
 (Beat "ask-choice" "ask-choice" nia.id
 "Nia compares the two plans. For the left landing she can aim before releasing the boat and then keep hands away. For the right landing she can release toward the middle and use the fan without touching the boat. Meg says Nia can stop either trial if it goes elsewhere. Bina asks which landing Nia wants to try; the boat belongs to Nia and the choice is hers."
 "Nia can aim before release or use the fan after release, with no touching until a landing." :pattern "ask ?thing about the two plans" :after #("test-fan"))
 (Beat "choose-left" "choose-left" nia.id
 "Nia aims her boat at the left landing while holding it at the start. She releases it and keeps her hands above the table. The boat crosses the short tray and reaches the left paper landing. Bina points out that no one touched it on the way. Nia takes back her boat at the landing and places it beside the left card; Meg writes that the direction was set before release."
 "Nia's aimed launch reaches the left landing without a further touch." :pattern "choose the left landing with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(boat.id left) #(card-left left)))
 (Beat "choose-right" "choose-right" nia.id
 "Nia releases her boat toward the middle and keeps her hands away. She uses Meg's fan to move air behind it without touching the boat. The boat reaches the right paper landing. Bina points out that the fan changed the moving boat's path while the no-touch rule held. Nia takes back her boat at the landing and places it beside the right card; Meg writes that the fan was used."
 "Nia's fan-guided launch reaches the right landing without a boat touch." :pattern "choose the right landing with ?thing" :after #("ask-choice") :group "choice" :reveal #(#(boat.id right) #(card-right right)))
 (Beat "finish-left" "finish-left" bina.id
 "Bina reads the left card: Nia aimed before release, the boat reached the left landing, and no one touched it during the crossing. Nia shows where the boat arrived and keeps it there for the moment. Meg says a later launch may move differently if the water or aim changes. The note records this trial rather than a promise that every launch will follow the same path."
 "The boat remains at the left landing with a note of the aimed launch." :pattern "finish the left landing with ?thing" :after #("choose-left") :group "ending")
 (Beat "finish-right" "finish-right" bina.id
 "Bina reads the right card: Nia released toward the middle, used the fan without touching the boat, and reached the right landing. Nia shows where it arrived and keeps it there for the moment. Meg says a later fan movement may have a different effect. The note records this trial rather than a promise that every launch will follow the same path."
 "The boat remains at the right landing with a note of the fan-guided launch." :pattern "finish the right landing with ?thing" :after #("choose-right") :group "ending")
 (Beat "ask-home" "ask-home" bina.id
 "You ask whether another boat is inside. Bina says the family home is private and Nia brought her own boat outside for this game. Nia may lend it if she wants, but she has chosen to set and take it back herself today. Meg can offer the fan without taking control of the boat. The group leaves the path clear around the tray."
 "Nia handles her own boat outside while the family home stays private." :pattern "ask ?thing about the home" :after #("ask-nia"))
 (Beat "ask-stop" "ask-stop" nia.id
 "Nia asks what happens if the boat drifts away from the chosen landing. Bina says Nia can call stop and take it back at the edge, then decide whether to try again. No one has to reach into moving water to force the result. Meg agrees that stopping does not make Nia lose her boat or her turn. The group will say where it actually reaches."
 "Nia can stop a trial and take back her boat without treating another landing as the chosen result." :pattern "ask ?thing about stopping" :after #("test-float"))
 (Beat "ask-fan" "ask-fan" meg.id
 "Meg holds the fan above the tray without touching the water or boat. Nia asks to try it herself if she chooses that plan. Meg agrees and shows a gentle movement of air. Bina says the fan is a way to move the boat after release while keeping the no-touch rule, but it does not guarantee a particular landing. Nia puts the fan beside the tray until the choice."
 "Meg offers Nia the fan and explains that its effect must be observed." :pattern "ask ?thing about the fan" :after #("test-float"))
 (Beat "ask-start" "ask-start" nia.id
 "Nia points to the marked start at the edge of the tray. She can set her boat there and aim before letting go. Bina asks whether that first touch breaks the rule. ‘No,’ Nia says. ‘The rule begins when I release it.’ Meg agrees to keep the fan away until Nia says which plan she wants. The tray remains steady and the two landing cards stay at the far edge."
 "Nia may set and aim her boat before the no-touch part begins." :pattern "ask ?thing about the start" :after #("ask-bina"))
 (Beat "ask-water" "ask-water" bina.id
 "Bina checks the shallow tray is steady on the board and away from the public path. Nia watches the water settle before setting down the boat. Meg asks whether the group should move the tray to guide the boat. Nia says no: the tray will stay in place, and she can either aim before release or use the fan afterward. Bina agrees that both plans should use the same tray."
 "The tray stays steady for both plans and the water is allowed to settle." :pattern "ask ?thing about the water" :after #("ask-bina"))
 (Beat "ask-edge" "ask-edge" nia.id
 "Nia points to the tray edge as a place where she can end a test that does not reach its intended landing. Meg asks whether someone else should grab the boat while it is moving. Nia says she will call stop and take her own boat back at the edge. Bina repeats that the group should report where it really arrived, rather than move the card to make the result look right."
 "Nia can stop and take her boat back at the edge if it misses the chosen place." :pattern "ask ?thing about the edge" :after #("test-float"))
 (Beat "ask-air" "ask-air" meg.id
 "Meg moves a little air with the fan across the water without a boat in its path. Nia watches the surface move. Meg says the fan does not hold or pull the boat; it can only move the air and water around it. Nia asks to try a gentle movement near her boat. Meg agrees to wait until Nia has set it and given permission, and to stop when Nia asks."
 "Meg shows a gentle fan movement before trying it near Nia's boat." :pattern "ask ?thing about the air" :after #("test-float"))
 (Beat "ask-return" "ask-return" bina.id
 "Bina asks who brings the boat back after the fan trial. Nia says she will take it herself after it reaches the edge, then set it at the start. Meg agrees not to touch it during the moving part. The group can compare the two landing plans only after the water has settled again. The fan remains beside the tray until Nia chooses it."
 "Nia takes her own boat back after the trial and waits for still water." :pattern "ask ?thing about taking the boat back" :after #("test-fan"))
 (Beat "ask-choice-limit" "ask-choice-limit" meg.id
 "Meg compares the two plans without promising either result. Aimed left, the direction is set before release; for the right plan, Nia uses the fan after release without touching the boat. Bina asks if the first plan allows a stop. Nia says she can still stop either trial. Meg agrees that the final note should name the actual landing and the method used."
 "Both plans allow Nia to stop; the note will name the actual method and landing." :pattern "ask ?thing about the difference" :after #("ask-choice"))
 (Beat "ask-rule" "ask-rule" bina.id
 "Bina repeats Nia's rule: she may set the boat at the start, and nobody touches it again until it reaches a landing or Nia stops the trial. Meg asks whether touching the fan counts as touching the boat. Nia says no, as long as the fan stays away from the boat. Everyone agrees to name the actual landing and leave Nia in charge of taking back her toy."
 "The fan may be used without touching the boat; Nia controls the stop and taking it back." :pattern "ask ?thing about the rule" :after #("test-fan")))
 :rooms [road.id] :cast {nia.id road.id bina.id road.id meg.id road.id} :props {boat.id nia.id tray road.id start tray left tray right tray fan road.id card-left None card-right None}
 :local {tray (Entity "feature" "shallow water tray" #("tray") "A shallow tray on a steady board for Nia's boat.") start (Entity "feature" "boat start" #("start") "The marked start at one edge of the tray.") left (Entity "feature" "left landing" #("left landing") "One paper landing at the far edge of the tray.") right (Entity "feature" "right landing" #("right landing") "The other paper landing at the far edge of the tray.") fan (Entity "feature" "small fan" #("fan") "Meg's small fan can move air without touching the boat.") card-left (Entity "item" "aimed launch note" #("note") "Nia aimed before release and the boat reached the left landing without a further touch.") card-right (Entity "item" "fan launch note" #("note") "Nia used the fan after release and the boat reached the right landing without a touch.")}
 :fixtures [tray start left right fan card-left card-right] :open-holders {tray "in" start "on" left "on" right "on"} :aliases {nia.id #("nia") bina.id #("bina") meg.id #("meg") boat.id #("boat")}
 :answers {"boat" boat-answer "plan" plan-answer "rule" rule-answer} :village village))
(setv entry-room road.id anchor-facts #("gravel-cross" "eastgate-27-gravel-cross" "nia-gray" "bina-gray" "meg-gray" "nia-gray-toy-boat") walkthroughs {"finish-left" #("ask nia about the boat" "ask bina about the landing places" "ask nia about the start" "ask bina about the water" "test the float with nia" "test the fan with meg" "ask nia about the two plans" "choose the left landing with nia" "finish the left landing with bina") "finish-right" #("ask nia about the boat" "ask bina about the landing places" "ask nia about the start" "ask bina about the water" "test the float with nia" "test the fan with meg" "ask nia about the two plans" "ask meg about the difference" "choose the right landing with nia" "finish the right landing with bina")})
(setv optional-walkthroughs {"finish-right" #("ask nia about the boat" "ask bina about the home" "ask bina about the landing places" "ask nia about the start" "ask bina about the water" "test the float with nia" "ask nia about stopping" "ask nia about the edge" "ask meg about the fan" "ask meg about the air" "test the fan with meg" "ask bina about the rule" "ask bina about taking the boat back" "ask nia about the two plans" "ask meg about the difference" "choose the right landing with nia" "finish the right landing with bina")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
