"Room at the Pitch Gate"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.adventures.network [ItemView])
(import storylisps.village.connected [connected-story play-connected])
(setv v (Village) gate (v.fact "kite-field-pavilion-pitch-gate") pavilion (v.one gate.id "building") rise (v.one gate.id "street") danny (v.one pavilion.id "stewards") pin (v.fact "kite-field-pavilion-pitch-gate-gate-pin") oona (v.fact "oona-bell") lee (v.fact "lee-bell") outside "gate-outer-place" pitch "gate-pitch-place" coil "gate-carry-coil" line-end "gate-string-tip" board "gate-crossing-note" kite "gate-practice-kite")
(assert (= "public" (get gate.fields "access")))
(assert (pavilion.allowed? "manage" danny.id))
(assert (pin.allowed? "shift" danny.id))
(assert (= gate.id (get (v.initial-placement pin.id) 0)))
(assert (in oona.id (danny.targets "child")))
(assert (in lee.id (oona.targets "sibling")))
(defn crossing-answer [w] (cond (and (in "finish-together" w.story) (in "choose-keeper" w.story)) "Oona carried the kite and Lee carried the coil through together using the tested keeper." (in "finish-together" w.story) "Lee and Oona carried the loose coil together through the gate while Danny held the gate, then set it down on the pitch side." (in "finish-turns" w.story) "Lee carried the coil after Oona carried the practice kite through; Danny held the gate for each turn." True "The group has not completed a chosen crossing."))
(defn pin-answer [w] "The pavilion gate pin remains at Pitch Gate; Danny holds the gate during the crossing without taking the pin away.")
(defn who-answer [w] (cond (and (in "finish-together" w.story) (in "choose-keeper" w.story)) "Oona carried her kite while Lee carried the held coil; both are on the pitch side." (in "finish-together" w.story) "Both children carried the coil through together. Oona's separate practice kite stayed on the outer side." (in "finish-turns" w.story) "Oona took her practice kite through first, then Lee took the coil. Both are on the pitch side." True "The children are deciding how to take the coil through."))
(setv story-type (connected-story "Room at the Pitch Gate" rise.id
 "At the public Pitch Gate, Oona wants to take a practice kite onto the pitch while Lee has a separate coil of practice line. The gate has room for one careful turn at a time. Danny can hold it, but the children need to decide whether to carry the loose coil together or make separate trips with the kite and the coil."
 "Check the gate and the two objects, then play the agreed crossing."
 {"finish-together" #("finish-together" "The children carry the open coil together, leaving the kite outside for now.") "finish-turns" #("finish-turns" "The children take separate turns, bringing the practice kite and the coil through.")}
 #((Beat "ask-danny" "ask-danny" danny.id
  "Danny, the pavilion steward, points out the public Pitch Gate. ‘I'll hold the gate while the children cross; the pavilion pin stays at its place,’ he says. Oona has a small practice kite and Lee has a separate coil. Neither is flying a kite here, and no line is stretched across the gate. They can choose how to make room for one another."
  "Danny offered to hold the public gate while the children decide how to cross." :pattern "ask ?thing about the gate")
 (Beat "ask-oona" "ask-oona" oona.id
  "Oona wants her own practice kite on the pitch side. She can carry it herself if Lee takes the coil on a separate turn. She also offers to use both hands to help Lee with the loose coil; if she does that first, her kite must remain outside until a later trip. Danny asks her to say which task she wants before anyone moves."
  "Oona offered to help the coil or carry her separate practice kite." :pattern "ask ?thing about the kite" :after #("ask-danny"))
 (Beat "ask-lee" "ask-lee" lee.id
  "Lee holds a loose coil of practice line. He can gather it carefully in both hands for his own turn, or share the loose loops with Oona. ‘I don't want an end to drag through the gate,’ he says. They will not connect this coil to the kite during the crossing. Lee agrees to wait until Danny says the gate is held."
  "Lee described carrying the loose practice coil without dragging its end." :pattern "ask ?thing about the coil" :after #("ask-oona") :reveal #(#(danny.id gate.id) #(oona.id gate.id) #(lee.id gate.id)))
 (Beat "check-gate" "check-gate" danny.id
  "Danny shows the outer waiting place and the pitch side of the public gate. He points out the pavilion pin at its own place; he does not offer it to the visitor or remove it. There is room for a single careful crossing while he holds the gate. Everyone starts at the outer place and can wait clear of the opening."
  "Danny checked the gate, its pin, and separate outer and pitch places." :pattern "check the gate with ?thing" :after #("ask-lee") :reveal #(#(outside gate.id) #(pitch gate.id) #(board outside) #(kite outside) #(coil outside) #(line-end coil) #(danny.id outside) #(oona.id outside) #(lee.id outside) #(pin.id gate.id)))
 (Beat "check-kite" "check-kite" oona.id
  "Oona points to her practice kite at the outer place. It is separate from Lee's coil, and the two are not tied together. She checks that she can hold its frame close while walking through on her own. If she helps with the open coil first, the kite remains here for a later trip instead."
  "Oona checked her separate practice kite at the outer place." :pattern "check the kite with ?thing" :after #("check-gate"))
 (Beat "check-coil" "check-coil" lee.id
  "Lee gathers the loose coil and points out the free tip. He shows that with no keeper it takes both hands to keep the loops together for a short lift. Oona can help hold the other side, or Lee can use both hands himself on a separate turn. The group puts the coil back at the outer place before deciding."
  "Lee checked the loose coil and returned it to the outer place." :pattern "check the coil with ?thing" :after #("check-kite"))
 (Beat "agree-wait" "agree-wait" oona.id
  "Oona agrees to wait until Danny says he has the gate. Lee will wait clear of the opening while she takes a separate turn, and she will wait clear while he does. If they carry the coil together they will say ready to each other first. Either child can ask to stop before continuing."
  "Oona and Lee agreed on ready, waiting, and stopping if needed." :pattern "agree the wait with ?thing" :after #("check-coil"))
 (Beat "compare-plans" "compare-plans" danny.id
  "Danny compares two plans. In one, Oona and Lee hold the open coil together through the gate, while her kite remains outside for now. In the other, Oona takes the kite first and Lee brings the loose coil on the next turn, using both hands. Danny will hold the gate in either case; the gate pin stays where it belongs."
  "Danny compared a shared coil crossing with separate kite and coil turns." :pattern "compare the crossings with ?thing" :after #("agree-wait"))
 (Beat "choose-together" "choose-together" oona.id
  "Oona chooses to help Lee with the loose coil first. She leaves her kite at the outer place and takes one side of the coil. Lee holds the other side and checks the free tip is not on the ground. Danny says he is ready to hold the gate."
  "Oona chose a shared crossing for the coil, leaving her kite outside." :pattern "choose the shared coil with ?thing" :after #("compare-plans") :group "choice")
 (Beat "cross-together" "cross-together" lee.id
  "Danny holds the gate. Lee and Oona both say ready, then carry the open coil together through the gate to the pitch side. They set it down there without pulling its free end over the ground. Oona's separate kite remains at the outer place; Danny stays at the outer place while holding the gate."
  "Lee and Oona carried the coil together to the pitch side." :pattern "carry the coil together with ?thing" :after #("choose-together") :reveal #(#(lee.id pitch) #(oona.id pitch) #(coil pitch)))
 (Beat "finish-together" "finish-together" oona.id
  "Oona and Lee check their coil on the pitch side. Its loops are still loose and its tip is visible. Oona can return for her practice kite later, but it is still at the outer place now. Danny writes the actual crossing on the note at the outer place and keeps the pavilion pin at the gate."
  "The open coil reached the pitch side together; the kite remains outside." :pattern "finish the shared crossing with ?thing" :after #("cross-together") :group "ending")
 (Beat "choose-turns" "choose-turns" oona.id
  "Oona chooses separate turns: she will take her kite first, and Lee will then use both hands for the loose coil. Danny will hold the gate for each crossing. Lee stays clear with the coil until Oona reaches the pitch side and says the opening is free."
  "Oona chose separate turns for her kite and Lee's coil." :pattern "choose separate turns with ?thing" :after #("compare-plans") :group "choice")
 (Beat "carry-kite" "carry-kite" oona.id
  "Danny holds the gate as Oona takes the practice kite through to the pitch side and sets it down. She turns and tells Lee the opening is clear. Lee and the loose coil are still at the outer place. The kite was carried; it was not in the air or joined to the line."
  "Oona carried the practice kite to the pitch side first." :pattern "carry the kite through with ?thing" :after #("choose-turns") :reveal #(#(oona.id pitch) #(kite pitch)))
 (Beat "carry-coil" "carry-coil" lee.id
  "Danny keeps the gate held. Lee gathers the loose coil in both hands and carries it through after Oona's clear signal. He puts it down beside the kite on the pitch side. The free tip does not trail on the ground; no one needs to remove the pavilion pin."
  "Lee carried the loose coil to the pitch side after Oona's turn." :pattern "carry the coil through with ?thing" :after #("carry-kite") :reveal #(#(lee.id pitch) #(coil pitch)))
 (Beat "finish-turns" "finish-turns" oona.id
  "On the pitch side, Oona and Lee check the practice kite and the separate coil where they put them down. The line is still loose and not attached to the kite. Danny writes the two actual turns on the note at the outer place. His gate pin remains at its place."
  "The practice kite and separate coil reached the pitch side in two turns." :pattern "finish the separate crossing with ?thing" :after #("carry-coil") :group "ending")
 (Beat "ask-pin" "ask-pin" danny.id
  "Danny says the pin belongs to the pavilion and is kept at Pitch Gate. As steward he may move it, but there is no need to move it for this brief crossing: he will hold the gate himself. The visitor is not offered the pin, and the group will leave it at the gate."
  "Danny kept the pavilion pin at its place during the crossing." :pattern "ask ?thing about the pin" :after #("check-gate"))
 (Beat "ask-wait" "ask-wait" lee.id
  "Lee shows where he can wait with the coil without blocking the gate opening. Oona says she can wait at the pitch side after her turn and tell him when the opening is clear. If they share the coil they will begin together after Danny has a hand on the gate."
  "Lee identified a waiting place clear of the opening." :pattern "ask ?thing about waiting" :after #("agree-wait"))
 (Beat "ask-kite" "ask-kite" oona.id
  "Oona says her kite is a separate small practice frame, not a kite already in flight. She can carry it close without asking Lee to hold it. The choice to help with the coil means leaving the kite at the outer place for now, not pretending it went through with them."
  "Oona explained the real choice of helping with the coil." :pattern "ask ?thing about the frame" :after #("check-kite"))
 (Beat "ask-tip" "ask-tip" lee.id
  "Lee points to the free string tip. It is part of his practice coil and is not joined to Oona's frame. With the loose coil he will gather it in his hands for the walk, then set it down with the rest on the pitch side. He will not run a line across the gate."
  "Lee kept the practice string tip with its separate coil." :pattern "ask ?thing about the tip" :after #("check-coil"))
 (Beat "ask-after" "ask-after" danny.id
  "Danny says the note will describe what actually crossed. It will not say the kite is on the pitch if the children choose to carry only the coil. Nor will it say the kite was in the air: they are making a careful passage through a gate, not making a flight test."
  "Danny will write only the actual crossing on the note." :pattern "ask ?thing about the note" :after #("compare-plans")))
 :rooms [rise.id pavilion.id gate.id] :cast {danny.id rise.id oona.id rise.id lee.id rise.id}
 :props {pin.id gate.id outside None pitch None coil None line-end None board None kite None}
 :local {outside (Entity "feature" "the outer waiting place" #("outer place") "A waiting place outside the pitch gate.") pitch (Entity "feature" "the pitch side" #("pitch side") "The other side of the public pitch gate.") coil (Entity "feature" "Lee's practice coil" #("coil" "string") "A separate loose coil of practice kite line.") line-end (Entity "feature" "the free line tip" #("tip" "end") "The free tip of Lee's practice line.") board (Entity "feature" "Danny's crossing note" #("note") "A note for the actual gate crossing.") kite (Entity "feature" "Oona's practice kite" #("kite" "frame") "A small practice kite, separate from the coil.")}
 :fixtures [pin.id outside pitch coil line-end board kite] :open-holders {outside "on" pitch "on" coil "on"} :aliases {danny.id #("danny") oona.id #("oona") lee.id #("lee")}
 :answers {"what crossed the gate" crossing-answer "where is the gate pin" pin-answer "where is the kite" who-answer} :village v))
(defclass GateCrossing [story-type]
 (setv import-views {#("birchfield-string-keeper" "danny-spare-string-keeper") (ItemView "borrowed-keeper" (Entity "item" "Danny's spare string keeper" #("spare keeper" "keeper") "Danny's separate removable band; the gate coil needs its own fit check."))}
  beats (+ story-type.beats #((Beat "test-import" "test-import" lee.id
   "You offer Danny's spare keeper for Lee's actual coil. Lee wraps it around the loops, leaves the free tip showing, then gently lifts the coil and sets it back down. The loops stay together in this test. He opens the band and frees the tip again without changing the string. The visitor keeps the spare keeper for the chosen crossing."
   "Lee tested the spare keeper on the gate coil and opened it again." :pattern "test the spare keeper with ?thing" :after #("compare-plans") :carry #("borrowed-keeper"))
   (Beat "choose-keeper" "choose-keeper" oona.id
   "Oona suggests a shared crossing with the tested keeper. The visitor can close the band around Lee's coil with the tip showing and keep hold of it; Oona could then carry her separate kite while Lee carries the held coil. Danny says this option depends on the actual fit test, not just the bench result. They still need to choose the crossing."
   "Oona proposed carrying her kite while Lee carries the coil held by the tested keeper." :pattern "choose the keeper crossing with ?thing" :after #("test-import") :carry #("borrowed-keeper"))))
  answers (| story-type.answers {"how did the spare keeper help" (fn [w] (if (and (in "choose-keeper" w.story) (in "cross-together" w.story)) "Lee tested the spare with this coil; it held the loops so he could carry it while Oona carried her kite. The visitor keeps the keeper." "The spare keeper has not been chosen for the gate crossing."))}))
 (defn description [self item]
  (if (= item board)
   (cond (and (in "finish-together" self.story) (in "choose-keeper" self.story)) "Danny's note says Oona carried her kite and Lee carried his coil together, with the visitor holding Danny's tested spare keeper."
         (in "finish-together" self.story) "Danny's note says Oona and Lee carried the open coil together; the kite stayed at the outer place."
         (in "finish-turns" self.story) "Danny's note says Oona carried the kite first and Lee carried the loose coil on a separate turn."
         True "A note ready for the crossing that actually happens.")
   (.description (super) item)))
 (defn beat-blocker [self beat]
  (or (.beat-blocker (super) beat)
      (when (and (in beat.id #("test-import" "choose-keeper")) (or (in "choose-together" self.story) (in "choose-turns" self.story))) "The children have already chosen their crossing; the spare must be tested and proposed before that choice.")
      (when (and (in beat.id #("cross-together" "finish-together")) (in "choose-keeper" self.story) (not (self.carried? "borrowed-keeper"))) "Bring the tested spare keeper for this crossing.")))
 (defn play-beat [self beat]
  (if (and (in "choose-keeper" self.story) (= beat.id "choose-together"))
   (.play-beat (super) (beat._replace :reply "Oona chooses the shared crossing with the tested keeper. She takes her kite, Lee takes the held coil, and the visitor holds the keeper around it. Danny is ready to hold the gate." :reason "Oona chose a shared crossing for both kite and held coil."))
   (if (and (in "choose-keeper" self.story) (= beat.id "cross-together"))
   (.play-beat (super) (beat._replace :reply "Danny holds the gate. Oona carries her practice kite while Lee carries his coil, held together by the visitor's tested spare keeper. They say ready and cross together. Both set their separate objects on the pitch side; the visitor opens and keeps the keeper, leaving the coil loose again." :reason "The children carried both kite and coil together using the tested spare keeper." :reveal #(#(lee.id pitch) #(oona.id pitch) #(coil pitch) #(kite pitch))))
   (if (and (in "choose-keeper" self.story) (= beat.id "finish-together"))
    (.play-beat (super) (beat._replace :reply "Oona and Lee check both the kite and the separate coil on the pitch side. Danny's note at the outer place records their crossing with the tested spare keeper. The visitor keeps the keeper; the pavilion pin remains at the gate." :reason "Both kite and coil reached the pitch side with the tested keeper."))
    (.play-beat (super) beat))))))
(setv story-type GateCrossing entry-room rise.id anchor-facts #("kite-field-pavilion-pitch-gate" "kite-field-pavilion" "kite-rise" "danny-bell" "oona-bell" "lee-bell" "kite-field-pavilion-pitch-gate-gate-pin")
 walkthroughs {"finish-together" #("ask danny about the gate" "ask oona about the kite" "ask lee about the coil" "go to kite field pavilion" "go to pitch gate" "check the gate with danny" "check the kite with oona" "check the coil with lee" "agree the wait with oona" "compare the crossings with danny" "choose the shared coil with oona" "carry the coil together with lee" "finish the shared crossing with oona")
 "finish-turns" #("ask danny about the gate" "ask oona about the kite" "ask lee about the coil" "go to kite field pavilion" "go to pitch gate" "check the gate with danny" "check the kite with oona" "check the coil with lee" "agree the wait with oona" "compare the crossings with danny" "choose separate turns with oona" "carry the kite through with oona" "carry the coil through with lee" "finish the separate crossing with oona")})
(setv optional-walkthroughs {"finish-turns" #("ask danny about the gate" "ask oona about the kite" "ask lee about the coil" "go to kite field pavilion" "go to pitch gate" "check the gate with danny" "ask danny about the pin" "check the kite with oona" "ask oona about the frame" "check the coil with lee" "ask lee about the tip" "agree the wait with oona" "ask lee about waiting" "compare the crossings with danny" "ask danny about the note" "choose separate turns with oona" "carry the kite through with oona" "carry the coil through with lee" "finish the separate crossing with oona")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
