"Two Turns at the Cooling Rack"
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.rules [RuleError])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) rack (v.fact "primrose-cake-shop-cooling-rack") shop (v.one rack.id "building") road (v.one shop.id "street") sacha (v.one shop.id "stewards") tari (v.fact "tari-day") peg (v.fact "primrose-cake-shop-cooling-rack-rack-peg") rack-place "cooling-turn-rack-place" side "cooling-turn-side-place" start "cooling-turn-start-place" first-tray "cooling-turn-first-tray" second-tray "cooling-turn-second-tray" first "cooling-turn-first-cake" second "cooling-turn-second-cake" card "cooling-turn-card")
(assert (= "public" (get shop.fields "access"))) (assert (= "public" (get rack.fields "access")))
(assert (shop.allowed? "manage" sacha.id)) (assert (in tari.id (shop.targets "workers")))
(assert (= shop.id (peg.one "owner"))) (assert (= rack.id (get (v.initial-placement peg.id) 0)))
(defn places-answer [w] (cond (in "move-second" w.story) "The first tray is at the side place and the second tray is at the rack." (in "move-first" w.story) "The first tray is at the side place, the rack is empty, and the second tray remains at the start." (in "set-up" w.story) "The first tray is at the rack and the second tray is at its starting place." True "The trays have not yet been set out for this check."))
(defn card-answer [w] (cond (in "wait-second" w.story) "The card has two marks for separate short turns; first tray at side, second at rack." (in "choose-wait" w.story) "The card has one mark for the first turn; the first tray is at the rack and the second is waiting." (in "wait-first" w.story) "The card has one mark for the first tray's short turn; the second has not had a turn yet." True "The turn card has no turn marks yet."))
(defn meaning [w] "The marks record the order of short turns. They do not measure cake heat or establish that either cake is ready to eat.")
(setv base (connected-story "Two Turns at the Cooling Rack" road.id
 "Sacha and Tari have two separate cake trays and one clear rack place. Their turns matter at different times. They can keep the first cake in place and let the second wait, or move the first to a checked side place and give the second its own turn."
 "Check the actual places and leave the trays and turn card in agreement."
 {"finish-wait" #("finish-wait" "The first tray remains at the rack and the second waits at the start.") "finish-change" #("finish-change" "The first tray is at the side and the second has had a rack turn.")}
 #(
 (Beat "ask-sacha" "ask-sacha" sacha.id
  "Sacha manages the cake shop and points out the Cooling Rack. Two separate small cake trays have come from the oven on their own trays. Sacha wants the first cake to have a clear place now; Tari wants the same place for the second when its own turn comes. The shop peg belongs on its shelf and is not a visitor's tool."
  "Sacha manages the cake shop and points out the Cooling Rack." :pattern "ask ?thing about the cooling place")
 (Beat "ask-tari" "ask-tari" tari.id
  "Tari explains that each cake is on a separate tray, and each needs a turn in the clear place. He does not want to put one tray on top of the other. He asks Sacha whether there is another clear waiting place for a tray and whether moving the first cake would make the shared turn easier to see."
  "Tari explains that each cake is on a separate tray, and each needs a turn in the clear place." :pattern "ask ?thing about the two trays" :after #("ask-sacha"))
 (Beat "visit" "visit" sacha.id
  "Sacha invites the visitor to the public Cooling Rack inside the public cake shop. Tari will stay with the trays and Sacha will handle the shop peg. The group can look at the actual places and make a plan without claiming that a cake is ready to eat or has reached a particular heat."
  "Sacha invites the visitor to the public Cooling Rack inside the public cake shop." :pattern "visit the cooling rack with ?thing" :after #("ask-tari") :reveal #(#(sacha.id rack.id) #(tari.id rack.id)))
 (Beat "set-up" "set-up" sacha.id
  "Sacha sets the first tray with its cake at the marked rack place. Tari puts the second tray with its own cake at the separate starting place nearby. A clear side place and a blank turn card are also available. Each cake remains on its own tray; the shop peg remains at its shelf."
  "Sacha sets the first tray with its cake at the marked rack place." :pattern "set out the cake places with ?thing" :after #("visit") :reveal #(#(rack-place rack.id) #(side rack.id) #(start rack.id) #(first-tray rack-place) #(second-tray start) #(first first-tray) #(second second-tray) #(card rack.id)))
 (Beat "inspect-rack" "inspect-rack" tari.id
  "Tari points to the first cake on its tray at the rack place. There is room for that one tray there, but not for the second without overlapping the first. Sacha agrees that neither cake will be stacked. The second tray remains at its starting place while they check the side place."
  "Tari points to the first cake on its tray at the rack place." :pattern "check the rack place with ?thing" :after #("set-up"))
 (Beat "inspect-side" "inspect-side" sacha.id
  "Sacha checks the separate clear side place. A tray can rest flat there without covering the customer path or sitting on another tray. Tari confirms that it is a possible holding place, not another test of cake heat. The first tray is still at the rack and the second still waits at the start."
  "Sacha checks the separate clear side place." :pattern "check the side place with ?thing" :after #("inspect-rack"))
 (Beat "hear-sacha" "hear-sacha" sacha.id
  "Sacha says the first cake should keep its rack turn before any move. Sacha can mark a short agreed wait, then either leave the first tray where it is while the second waits or move the first to the checked side place so Tari can put the second at the rack. Sacha does not call a cake cool from the count alone."
  "Sacha says the first cake should keep its rack turn before any move." :pattern "ask ?thing about the first turn" :after #("inspect-side"))
 (Beat "hear-tari" "hear-tari" tari.id
  "Tari wants the second cake to have its own rack turn once the shared place is clear. If the first stays, the second stays at the starting place; if Sacha moves the first to the checked side place, Tari can actually move the second into the rack place. Both are acceptable to him, provided the turn card says what happened."
  "Tari wants the second cake to have its own rack turn once the shared place is clear." :pattern "ask ?thing about the second turn" :after #("hear-sacha"))
 (Beat "wait-first" "wait-first" sacha.id
  "Sacha and Tari watch the first cake remain at the rack for one agreed short turn. Sacha makes one mark on the turn card for that wait. The second cake has not yet had a rack turn and stays at its starting place. This count records the group's sequence, not a reading of food heat."
  "Sacha and Tari watch the first cake remain at the rack for one agreed short turn." :pattern "mark the first cake turn with ?thing" :after #("hear-tari"))
 (Beat "read-card" "read-card" tari.id
  "Tari reads the single mark aloud: the first tray had its short rack turn. The card does not say the second has been there. Sacha checks the actual places against the card: first at the rack, second at the start. The group can now decide whether to preserve that arrangement or exchange the places."
  "Tari reads the single mark aloud: the first tray had its short rack turn." :pattern "read the first turn card with ?thing" :after #("wait-first"))
 (Beat "discuss" "discuss" sacha.id
  "Sacha asks whether the next worker should see the first tray still at the rack, with the second waiting, or see the second tray take the now-cleared rack place. Tari prefers the second to get a turn but accepts a wait if Sacha needs the first to stay. The card must follow the real movements and must not claim either cake is ready."
  "Sacha asks whether the next worker should see the first tray still at the rack, with the second waiting, or see the second tray take the now-cleared rack place." :pattern "discuss the two rack plans with ?thing" :after #("read-card"))
 (Beat "choose-wait" "choose-wait" sacha.id
  "Sacha chooses to keep the first tray in the rack place for now. Tari agrees and leaves the second tray at the starting place. Sacha writes on the turn card: first at the rack; second waiting. The side place remains clear. Nothing on the card says the second has already had a turn."
  "Sacha chooses to keep the first tray in the rack place for now." :pattern "choose to keep the first cake with ?thing" :after #("discuss") :group "choice")
 (Beat "check-wait" "check-wait" tari.id
  "Tari checks the actual first tray at the rack and the actual second tray at its starting place. He reads the turn card and sees that it agrees. The clear side place remains available, but neither tray is moved there. Sacha says the next person can decide later when to change the turns."
  "Tari checks the actual first tray at the rack and the actual second tray at its starting place." :pattern "check the waiting cake with ?thing" :after #("choose-wait"))
 (Beat "finish-wait" "finish-wait" sacha.id
  "Sacha leaves the first cake on its own tray at the rack and the second on its own tray at the start. The card records which is waiting, and the checked side place remains clear. No transfer or later turn is claimed. The shop peg remains on its shelf for Sacha's work."
  "Sacha leaves the first cake on its own tray at the rack and the second on its own tray at the start." :pattern "finish the waiting turn with ?thing" :after #("check-wait") :group "ending")
 (Beat "choose-change" "choose-change" sacha.id
  "Sacha chooses to give the second cake its turn and agrees to move the first tray to the checked side place. Tari agrees to move the second only after the rack is clear. The card still records only the first turn until the trays have actually moved. Neither cake is placed on the other."
  "Sacha chooses to give the second cake its turn and agrees to move the first tray to the checked side place." :pattern "choose to change the rack turn with ?thing" :after #("discuss") :group "choice")
 (Beat "move-first" "move-first" sacha.id
  "Sacha lifts the first tray by its handles and places it flat at the checked side place. Its cake stays on the tray. The rack place is now empty; Tari's second tray is still at the starting place. The card has not yet been updated and does not claim that the second cake reached the rack."
  "Sacha lifts the first tray by its handles and places it flat at the checked side place." :pattern "move the first tray to the side with ?thing" :after #("choose-change") :reveal #(#(first-tray side)))
 (Beat "move-second" "move-second" tari.id
  "Tari moves the second tray from the starting place to the now-empty rack place. Its cake stays on its own tray. The first cake remains at the checked side place. Sacha can now record the actual change and the group can mark the second tray's separate short turn."
  "Tari moves the second tray from the starting place to the now-empty rack place." :pattern "move the second tray to the rack with ?thing" :after #("move-first") :reveal #(#(second-tray rack-place)))
 (Beat "wait-second" "wait-second" tari.id
  "Tari and Sacha watch the second tray remain at the rack for one agreed short turn. Tari adds a second mark to the card and writes: first at side, second at rack. The first tray remains at the side and the second remains at the rack. The two marks record two turns, not a heat or a promise of readiness."
  "Tari and Sacha watch the second tray remain at the rack for one agreed short turn." :pattern "mark the second cake turn with ?thing" :after #("move-second"))
 (Beat "finish-change" "finish-change" sacha.id
  "Sacha checks the first tray at the side, the second tray at the rack and the updated turn card. Tari points out each of the two separate marks. The first cake had the earlier rack turn and the second has now had its own short turn. Neither has been stacked, served, or said to be ready by the count."
  "Sacha checks the first tray at the side, the second tray at the rack and the updated turn card." :pattern "finish the changed rack turn with ?thing" :after #("wait-second") :group "ending")
 (Beat "ask-peg" "ask-peg" sacha.id
  "Sacha says the rack peg belongs to the cake shop and stays on its shelf. Sacha may move or lend it, but has not offered it here. Each cake rests on its own tray and the turn card is separate; none of those things gives the visitor permission to take the shop peg."
  "Sacha says the rack peg belongs to the cake shop and stays on its shelf." :pattern "ask ?thing about the rack peg" :after #("ask-sacha"))
 (Beat "ask-card" "ask-card" tari.id
  "Tari says the card has one mark for the first tray's agreed short turn. The first tray remains at the rack and the second remains at its start. If they change the arrangement, the card needs to follow the actual moves and the second turn, not run ahead of them."
  "Tari says the card has one mark for the first tray's agreed short turn." :pattern "ask ?thing about the turn card" :after #("read-card"))
 ) :rooms [road.id shop.id rack.id] :cast {sacha.id road.id tari.id road.id}
 :props {peg.id rack.id rack-place None side None start None first-tray None second-tray None first None second None card None}
 :local {rack-place (Entity "feature" "the clear rack place" #("rack place") "The single marked place for a tray at Cooling Rack.") side (Entity "feature" "the side place" #("side place") "A separate flat holding place for one tray.") start (Entity "feature" "the starting place" #("starting place") "The waiting place for the second tray.") first-tray (Entity "feature" "the first cake tray" #("first tray") "The separate tray holding the first cake.") second-tray (Entity "feature" "the second cake tray" #("second tray") "The separate tray holding the second cake.") first (Entity "feature" "the first cake" #("first cake") "The cake on the first tray.") second (Entity "feature" "the second cake" #("second cake") "The cake on the second tray.") card (Entity "feature" "the rack turn card" #("turn card") "A separate card for recording the agreed turns.")}
 :fixtures [peg.id rack-place side start first-tray second-tray first second card] :open-holders {rack-place "on" side "on" start "on" first-tray "on" second-tray "on"} :aliases {sacha.id #("sacha") tari.id #("tari") peg.id #("rack peg")} :answers {"where are the cake trays" places-answer "what does the turn card say" card-answer "what do the marks establish" meaning "where is the rack peg" (fn [w] (at-item w peg.id))} :village v))
(defclass CoolingTurns [base]
 (defn beat-blocker [self beat] (or (when (and (= beat.id "move-second") (not (in "move-first" self.story))) "First Sacha must clear the rack place by moving the first tray.") (.beat-blocker (super) beat)))
 (defn play-beat [self beat]
  (cond (and (= beat.id "ask-card") (in "wait-second" self.story)) (.play-beat (super) (beat._replace :reply (card-answer self)))
   (and (= beat.id "ask-card") (in "move-second" self.story)) (.play-beat (super) (beat._replace :reply "Tari says the second tray is now at the rack, but its short turn has not yet been marked on the card."))
   (and (= beat.id "ask-card") (in "move-first" self.story)) (.play-beat (super) (beat._replace :reply "Tari says the first tray is at the side and the second is still at the start. The card has only the first turn mark."))
   (and (= beat.id "ask-card") (in "choose-wait" self.story)) (.play-beat (super) (beat._replace :reply (card-answer self)))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item card) (card-answer self) (= item rack-place) (places-answer self) True (.description (super) item))))
(setv story-type CoolingTurns entry-room road.id anchor-facts #("primrose-cake-shop-cooling-rack" "primrose-cake-shop-cooling-rack-rack-peg" "primrose-cake-shop" "primrose-road" "sacha-noel" "tari-day")
 walkthroughs {"finish-wait" #("ask sacha about the cooling place" "ask tari about the two trays" "visit the cooling rack with sacha" "go to primrose cake shop" "go to cooling rack" "set out the cake places with sacha" "check the rack place with tari" "check the side place with sacha" "ask sacha about the first turn" "ask tari about the second turn" "mark the first cake turn with sacha" "read the first turn card with tari" "discuss the two rack plans with sacha" "choose to keep the first cake with sacha" "check the waiting cake with tari" "finish the waiting turn with sacha") "finish-change" #("ask sacha about the cooling place" "ask tari about the two trays" "visit the cooling rack with sacha" "go to primrose cake shop" "go to cooling rack" "set out the cake places with sacha" "check the rack place with tari" "check the side place with sacha" "ask sacha about the first turn" "ask tari about the second turn" "mark the first cake turn with sacha" "read the first turn card with tari" "discuss the two rack plans with sacha" "choose to change the rack turn with sacha" "move the first tray to the side with sacha" "move the second tray to the rack with tari" "mark the second cake turn with tari" "finish the changed rack turn with sacha")})
(setv optional-walkthroughs {"finish-change" #("ask sacha about the cooling place" "ask sacha about the rack peg" "ask tari about the two trays" "visit the cooling rack with sacha" "go to primrose cake shop" "go to cooling rack" "set out the cake places with sacha" "check the rack place with tari" "check the side place with sacha" "ask sacha about the first turn" "ask tari about the second turn" "mark the first cake turn with sacha" "read the first turn card with tari" "ask tari about the turn card" "discuss the two rack plans with sacha" "choose to change the rack turn with sacha" "move the first tray to the side with sacha" "move the second tray to the rack with tari" "mark the second cake turn with tari" "finish the changed rack turn with sacha")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
