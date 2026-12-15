"Reem Comes Back to the Line"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected])
(setv village (Village) road (village.fact "gravel-cross") shelter (village.fact "gravel-bus-shelter") line (village.fact "gravel-bus-shelter-queue-line") marker (village.fact "gravel-bus-shelter-queue-line-location-marker") bina (village.fact "bina-gray") reem (village.fact "reem-moss") lia (village.fact "lia-kent") first "reunion-first-place" middle "reunion-middle-place" back "reunion-back-place" board "reunion-plan-board" held "reunion-held-note" back-note "reunion-back-note" gift "bina-shelter-receipt-offer")
(assert (= road.id (shelter.one "street")))
(assert (= shelter.id (line.one "building")))
(assert (= "public" (get shelter.fields "access") (get line.fields "access")))
(assert (shelter.allowed? "manage" bina.id))
(assert (= line.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" bina.id))
(defn order-answer [w] (cond (in "finish-held" w.story) "Bina is first, Reem returned to the agreed middle place, and Lia is behind her." (in "finish-back" w.story) "Bina is first, Lia is next, and Reem returned at the back by agreement." (in "return-held" w.story) "Reem returned to the middle place Lia agreed to keep." (in "return-back" w.story) "Reem returned at the back after Lia moved forward." True "Reem is between Bina and Lia before the absence."))
(defn consent-answer [w] (cond (in "choose-held" w.story) "Lia agreed to keep Reem's place until the agreed call." (in "choose-back" w.story) "Reem agreed that Lia could advance and she would return at the back." True "No plan for the absence has been chosen."))
(defn offer-answer [w] (cond (in "offer-card" w.story) "Bina agreed to receive Reem's small parcel at the shelter after the Parcel Room closes; Reem accepted, and the offer is written on the carried card." True "Bina and Reem have not made a later parcel offer."))
(setv story-type (connected-story "Reem Comes Back to the Line" road.id
 "Outside Gravel Bus Shelter, Bina, Reem and Lia are waiting in that order. Reem needs to step outside for a moment to check a message. She wants to know what happens to her place and how the others will find her when the line moves."
 "Agree with everyone about the absence, then bring Reem back to the chosen place."
 {"finish-held" #("finish-held" "Reem returns to a place Lia agreed to keep.") "finish-back" #("finish-back" "Lia moves forward and Reem returns at the back by agreement.")}
 #(
 (Beat "ask-reem" "ask-reem" reem.id
 "Reem says a message needs a quick check outside the shelter. ‘I am between Bina and Lia,’ she says. ‘I do not want to leave and assume either of them has promised to hold my place.’ Lia can see Reem from near the doorway but wants a clear call if the line moves. Bina looks after the public shelter and invites the group to agree before Reem leaves."
 "Reem asks how her place will work before she steps away." :pattern "ask ?thing about stepping away")
 (Beat "enter-shelter" "enter-shelter" bina.id
 "Bina leads the group to the public queue line. She leaves its location marker where it belongs and points out the arrival order: Bina first, Reem next, Lia behind. The line is to one side of the entrance, so the doorway stays clear. Reem can check her message just outside and return when called. Lia asks whether she is being asked to hold the middle place or move forward; the answer will be agreed, not assumed."
 "Bina identifies the public line and the order before anyone leaves." :pattern "enter the shelter with ?thing" :after #("ask-reem") :reveal #(#(bina.id first) #(reem.id middle) #(lia.id back) #(board line.id)))
 (Beat "ask-lia" "ask-lia" lia.id
 "Lia says she can keep Reem's place until the agreed call, provided Reem stays close enough to return. She would also be happy to move forward if Reem prefers to join at the back. ‘Please tell me which we are doing before you go,’ Lia says. Reem thanks her for offering both possibilities and says Lia should not be left to explain a promise she did not make."
 "Lia offers to keep the middle place or move forward if Reem agrees." :pattern "ask ?thing about the place" :after #("enter-shelter"))
 (Beat "ask-bina" "ask-bina" bina.id
 "Bina suggests a clear call before the line moves. Reem will remain just outside the entrance; if Bina says ‘line moving,’ Reem will return immediately. If Reem cannot return when called, the group will ask again rather than hold the line without an agreement. Lia repeats the call and asks Reem to answer it. Reem agrees. This is a plan for this short absence, not a rule for every queue."
 "Bina, Reem, and Lia agree on a call and a nearby return." :pattern "ask ?thing about the call" :after #("ask-lia"))
 (Beat "choose-held" "choose-held" reem.id
 "Reem asks Lia to keep the middle place for the short check. Lia agrees and says she will explain the order to anyone who arrives. Bina repeats that she will call before the line moves. Reem steps outside, answers a practice call, and stays close. Lia remains behind the open middle place; neither woman has to rely on a promise no one said."
 "Lia agrees to keep Reem's middle place until the call." :pattern "choose the held place with ?thing" :after #("ask-bina") :group "choice" :reveal #(#(reem.id road.id) #(held board)))
 (Beat "choose-back" "choose-back" reem.id
 "Reem offers Lia the middle place and says she will join at the back when she returns. Lia accepts and steps forward. Bina repeats that she will call when the line moves; Reem answers and stays close outside. The order changes by their agreement, rather than because Reem's absence automatically erased a place."
 "Lia accepts the middle place and Reem agrees to return at the back." :pattern "choose the back place with ?thing" :after #("ask-bina") :group "choice" :reveal #(#(reem.id road.id) #(lia.id middle) #(back-note board)))
 (Beat "return-held" "return-held" reem.id
 "Bina says ‘line moving.’ Reem answers from outside, returns to the shelter, and takes the middle place Lia agreed to keep. Lia confirms that she remains behind Reem. The message check is complete, and no one needs to guess whether the open space was reserved. Bina reads the plan note once more before the group moves."
 "Reem returns to the middle place and Lia remains behind her." :pattern "return to the held place with ?thing" :after #("choose-held") :reveal #(#(reem.id middle)))
 (Beat "return-back" "return-back" reem.id
 "Bina says ‘line moving.’ Reem answers from outside, returns to the shelter, and joins behind Lia as agreed. Lia confirms that she accepted the middle place. The message check is complete, and no one needs to guess whether the old order still applies. Bina reads the plan note once more before the group moves."
 "Reem returns behind Lia after offering her the middle place." :pattern "return to the back place with ?thing" :after #("choose-back") :reveal #(#(reem.id back)))
 (Beat "finish-held" "finish-held" lia.id
 "Lia points to the order: Bina, Reem, Lia. Reem thanks her for keeping the middle place until the call. Bina says the promise worked because Lia agreed to it and Reem returned when called. The held-place note remains on the board as a record of this wait; a later group would need its own agreement."
 "The agreed held place brought Reem back with Bina and Lia in the original order." :pattern "finish the held plan with ?thing" :after #("return-held") :group "ending")
 (Beat "finish-back" "finish-back" lia.id
 "Lia points to the new order: Bina, Lia, Reem. Reem says she offered the place and chose to return behind Lia. Bina says the change worked because both people agreed before Reem left. The back-place note remains on the board as a record of this wait; a later group would need its own agreement."
 "The agreed change brought Reem back with Bina and Lia in the new order." :pattern "finish the back plan with ?thing" :after #("return-back") :group "ending")
 (Beat "ask-marker" "ask-marker" bina.id
 "You ask if moving the shelter's queue marker would show Reem's place. Bina says the marker belongs to the shelter and identifies the queue line, not a person's turn. She can shift it as steward if the space needs it, but the line is already clear. The group will use its own note and spoken agreement for today's order. Lia can keep the promise without taking the marker."
 "The shelter marker remains at the queue line; a separate note records today's agreement." :pattern "ask ?thing about the marker" :after #("enter-shelter"))
 (Beat "ask-newcomer" "ask-newcomer" lia.id
 "Lia asks what she should tell a new arrival while Reem is outside. If she agrees to hold the place, she can say someone is returning to the middle place by agreement. If Reem offers her the place, she can explain the new order instead. Reem asks Lia not to share the words in her message. Lia agrees; the order can be explained without saying why Reem stepped away."
 "Lia can explain the agreed order without sharing Reem's message." :pattern "ask ?thing about a new arrival" :after #("ask-lia"))
 (Beat "ask-return" "ask-return" reem.id
 "Reem points to the place just outside the entrance where she will check the message. She can hear Bina from there and will answer before coming back. Bina asks what happens if the check takes longer. Reem says she will tell them and ask for a new plan rather than assume the first promise lasts without limit. Lia agrees that a short, named return is easier to keep."
 "Reem stays near the entrance and will ask again if the check takes longer." :pattern "ask ?thing about returning" :after #("ask-bina"))
 (Beat "ask-before" "ask-before" lia.id
 "Lia points to the middle place and asks Reem to tell her before leaving which plan she wants. Reem says she will not assume Lia can wait indefinitely. Bina asks both to say their choice aloud so she can make the right call. Lia agrees to answer a question from someone newly arrived about the order without sharing Reem's message. The places remain unchanged while the group talks."
 "Lia wants a spoken agreement before Reem leaves the line." :pattern "ask ?thing about agreeing first" :after #("ask-lia"))
 (Beat "ask-near" "ask-near" bina.id
 "Bina checks the place just outside the entrance. Reem can stand there without blocking the door, and Bina can call from the line. Lia asks what to do if a person comes through while Reem is checking the message. Reem says she will step aside and keep the entrance clear. The plan is for a short absence at a named place, not an open promise to wait anywhere."
 "The agreed outside place leaves the entrance clear and remains within the call." :pattern "ask ?thing about the outside place" :after #("ask-bina"))
 (Beat "ask-call" "ask-call" lia.id
 "Lia practices hearing Bina say ‘line moving.’ Reem answers from the doorway and steps back to show she can hear, then returns to her place. Bina says the test does not mean a bus has arrived. Reem asks that the group use the same words for the real call. Lia agrees to look toward the doorway before the line moves, and Reem will answer when called."
 "The group practices a call and answer without claiming the bus has arrived." :pattern "ask ?thing to practice the call" :after #("ask-bina"))
 (Beat "ask-fair" "ask-fair" reem.id
 "Reem says she would rather offer Lia the place than have Lia think she must hold it. Lia replies that she can agree to keep it for this short check if Reem wants that. Neither has chosen yet. Bina repeats both options: Lia keeps the middle place until the call, or Lia accepts it and Reem returns behind her. Reem thanks them for treating the change as something people agree to."
 "Both place arrangements remain open until Reem and Lia agree." :pattern "ask ?thing about both plans" :after #("ask-bina"))
 (Beat "offer-card" "offer-card" bina.id
 "After Reem has returned, Bina says she can receive a small parcel for Reem at this shelter after the Parcel Room closes today. Reem accepts and repeats the place and time. Bina writes a separate card naming her offer and gives it to you for Reem at the Parcel Room on East Avenue. ‘It tells Reem what I agreed to,’ she says. ‘It does not give anyone a place in that room's queue or prove a parcel has been delivered.’"
 "Bina and Reem agree on a later shelter receipt; Bina gives you the written offer." :pattern "ask ?thing for the receipt offer" :after #("ask-bina") :reveal #(#(gift "pack")))
 )
 :rooms [road.id shelter.id line.id] :cast {bina.id road.id reem.id road.id lia.id road.id} :props {marker.id line.id first line.id middle line.id back line.id board None held None back-note None gift None}
 :local {first (Entity "feature" "first queue place" #("first place") "Bina's place at the front of this wait.") middle (Entity "feature" "middle queue place" #("middle place") "The middle place in this wait.") back (Entity "feature" "back queue place" #("back place") "The place behind the other two.") board (Entity "feature" "wait plan board" #("board") "A board for today's agreed order.") held (Entity "item" "held place note" #("note") "Lia agreed to keep Reem's middle place until Bina's call.") back-note (Entity "item" "back place note" #("note") "Reem offered Lia the middle place and agreed to return at the back.") gift (Entity "item" "Bina's shelter receipt offer" #("receipt offer") "Bina agreed to receive a small parcel for Reem at the shelter after the Parcel Room closes today. Reem accepted.")}
 :fixtures [marker.id first middle back board held back-note] :open-holders {first "on" middle "on" back "on" board "on"} :aliases {bina.id #("bina") reem.id #("reem") lia.id #("lia") line.id #("queue line")}
 :answers {"order" order-answer "consent" consent-answer "offer" offer-answer} :village village))
(defclass ShelterReunion [story-type]
 (defn beat-blocker [self beat] (or (.beat-blocker (super) beat) (when (and (= beat.id "offer-card") (not (or (in "return-held" self.story) (in "return-back" self.story)))) "Reunite Reem with the line before Bina makes the later offer.")))
 (defn toward-beat [self id] (if (and (= id "offer-card") (not (or (in "return-held" self.story) (in "return-back" self.story)))) (.toward-beat (super) (if (in "choose-back" self.story) "return-back" "return-held")) (.toward-beat (super) id))))
(setv story-type ShelterReunion entry-room road.id anchor-facts #("gravel-cross" "gravel-bus-shelter" "gravel-bus-shelter-queue-line" "gravel-bus-shelter-queue-line-location-marker" "bina-gray" "reem-moss" "lia-kent") walkthroughs {"finish-held" #("ask reem about stepping away" "enter the shelter with bina" "go to gravel bus shelter" "go to queue line" "ask lia about the place" "ask bina about the call" "choose the held place with reem" "go to gravel bus shelter" "go to gravel cross" "return to the held place with reem" "go to gravel bus shelter" "go to queue line" "finish the held plan with lia") "finish-back" #("ask reem about stepping away" "enter the shelter with bina" "go to gravel bus shelter" "go to queue line" "ask lia about the place" "ask bina about the call" "choose the back place with reem" "go to gravel bus shelter" "go to gravel cross" "return to the back place with reem" "go to gravel bus shelter" "go to queue line" "finish the back plan with lia")})
(setv optional-walkthroughs {"finish-held" #("ask reem about stepping away" "enter the shelter with bina" "go to gravel bus shelter" "go to queue line" "ask bina about the marker" "ask lia about the place" "ask lia about a new arrival" "ask bina about the call" "ask reem about returning" "ask lia about agreeing first" "ask bina about the outside place" "ask lia to practice the call" "ask reem about both plans" "choose the held place with reem" "go to gravel bus shelter" "go to gravel cross" "return to the held place with reem" "go to gravel bus shelter" "go to queue line" "ask bina for the receipt offer" "finish the held plan with lia")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
