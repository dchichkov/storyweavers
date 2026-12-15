"Deniz and the children check the cafe tin marker after the tin moves."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) marker (v.fact "cross-piece-cafe-biscuit-tin-location-marker") tin (v.fact "cross-piece-cafe-biscuit-tin") cafe (v.one tin.id "building") road (v.one cafe.id "street") deniz (v.fact "deniz-lowe") oded (v.fact "oded-lowe") pio (v.fact "pio-kish"))
(assert (= (marker.one "owner") cafe.id))
(assert (= (marker.one "kept-at") tin.id))
(assert (marker.allowed? "shift" deniz.id))
(assert (not (marker.allowed? "take" pio.id)))
(assert (cafe.allowed? "manage" deniz.id))
(assert (= (get cafe.fields "access") "public"))
(assert (= (get tin.fields "access") "public"))
(assert (in oded.id (deniz.targets "child")))
(setv entry-room road.id anchor-facts #("cross-piece-cafe-biscuit-tin-location-marker" "cross-piece-cafe-biscuit-tin" "cross-piece-cafe" "cross-piece" "deniz-lowe" "oded-lowe" "pio-kish"))
(setv table "tin-place-table" old "tin-place-old" new "tin-place-new" label "tin-place-label" practice "tin-place-practice-tin" lid "tin-place-practice-lid" hidden "tin-place-practice-object" shown "tin-place-shown" closed "tin-place-closed" note "tin-place-note")
(defn marker-answer [w] (at-item w marker.id))
(defn practice-answer [w] (cond (in "close-practice" w.story) "The practice tin is closed; the small card inside cannot be seen now." (in "open-practice" w.story) "The practice tin is open and its small round card is visible." (in "prepare" w.story) "The separate practice tin is closed; its contents have not been shown." True "Deniz has not yet set out the separate practice tin."))
(defn pio-answer [w] (cond (in "close-practice" w.story) "Pio saw the small round card while the practice tin was open. He remembers it after closing, but cannot see it through the lid." (in "observe" w.story) "Pio saw the small round card, and it remains visible in the open practice tin." True "Pio has not yet reported seeing the practice contents of the tin."))
(defn plan-answer [w] (cond (in "return-tin" w.story) "Oded chose to return the cafe tin; it and its marker are back at the first place." (in "move-marker" w.story) "Oded chose the new place; Deniz moved the cafe marker beside the tin there." (in "choose-return" w.story) "Oded chose to return the cafe tin; it is still at the new place until Deniz moves it." (in "choose-new" w.story) "Oded chose to keep the cafe tin at the new place; the marker has not yet been moved beside it." True "Oded has not yet chosen where the cafe tin should wait."))
(setv story-type (connected-story "A Place for the Tin" road.id
 "Deniz tends the public Cross Piece Cafe. Its biscuit tin is empty for cleaning, and Deniz has moved it to a public table while the usual place is wiped. Oded wants visitors to recognize where the cafe tin is waiting. Pio helps with a separate covered practice tin, then Oded can choose whether to keep the cafe tin at its new place or return it to the first one."
 "Check what Pio sees through the practice, then carry out Oded's choice for the cafe tin and its marker."
 {"finish-new" #("tin-at-new-place" "The cafe tin and its own marker wait at the new place.") "finish-return" #("tin-at-first-place" "The cafe tin and its marker are back at the first place.")}
 #((Beat "ask" "ask-place" deniz.id
 "On Cross Piece, Oded asks Deniz where the cafe Biscuit Tin should wait while its usual place is wiped. Deniz tends the public cafe and says the actual tin is empty for cleaning. Pio offers to help check a place marker, but says he wants to know which tin is which before anyone moves the cafe's tag. Deniz agrees to show the children a separate practice first."
 "Deniz offered a separate practice about finding the cafe tin." :pattern "ask ?thing about the tin place")
 (Beat "prepare" "prepare-tins" deniz.id
 "Deniz brings Oded and Pio into the public cafe and sets up a table. The actual empty Biscuit Tin is at the first marked place with its own blue wooden location marker. Deniz may shift that cafe marker; the children and visitor may not take it. A separate closed practice tin holds a small card, hidden by its lid. The practice tin and its contents are not the cafe's biscuit tin or a promise of food."
 "The cafe tin and its marker are at the first place; the practice tin is closed." :after #("ask") :pattern "prepare the tin places with ?thing" :reveal #(#(deniz.id cafe.id) #(oded.id cafe.id) #(pio.id cafe.id) #(table cafe.id) #(old table) #(new table) #(tin.id old) #(marker.id tin.id) #(practice table) #(lid practice) #(closed practice) #(shown practice) #(hidden closed)))
 (Beat "open-practice" "open-practice" deniz.id
 "Deniz opens the separate practice tin and sets its lid beside it. A small round card is visible inside. The actual cafe Biscuit Tin remains empty at its first place; its own marker is still attached there. Pio has not yet reported what he saw. Deniz asks him to look before the practice tin is closed again."
 "The practice tin is open and its small card is visible." :after #("prepare") :pattern "open the practice tin with ?thing" :reveal #(#(lid table) #(hidden shown)))
 (Beat "observe" "observe-practice" pio.id
 "Pio looks into the open practice tin. ‘There is one small round card in here,’ he says. Oded sees the card too. Deniz says the group can remember what was actually visible, but should not say they can still see it through a lid after the tin is closed. The practice card is separate from the cafe's wooden location marker."
 "Pio reported the round card while the practice tin was open." :after #("open-practice") :pattern "ask ?thing what is in the practice tin")
 (Beat "close-practice" "close-practice" deniz.id
 "Deniz puts the lid back on the practice tin. Its little card is covered again. Pio says he remembers seeing a round card while it was open, although he cannot see it now. Oded points to the actual cafe Biscuit Tin and its wooden marker at the first place. A remembered object inside the practice tin is not the same thing as the cafe's location marker."
 "The practice tin is closed; Pio remembers its card from the open view." :after #("observe") :pattern "close the practice tin with ?thing" :reveal #(#(lid practice) #(hidden closed)))
 (Beat "move-tin" "move-tin" deniz.id
 "Deniz moves the actual empty cafe Biscuit Tin to the new place on the public table while its first place is wiped. They leave its blue wooden marker at the first place for the moment. Oded notices that the tag and the actual tin are now separated. Deniz asks what a visitor could safely infer from looking at the table before they agree on the next move."
 "The cafe tin is at the new place while its marker remains at the first." :after #("close-practice") :pattern "move the cafe tin with ?thing" :reveal #(#(tin.id new) #(marker.id old)))
 (Beat "check-gap" "check-gap" oded.id
 "Oded points to the cafe tin at the new place and its marker at the first. ‘I can see both, but the marker is not beside the tin,’ he says. Pio agrees; he does not claim the closed practice tin contains food or that its remembered card is visible. Deniz offers to put the marker beside the cafe tin, or bring the cafe tin back to its now-clean first place."
 "Oded checked the gap between the actual cafe tin and its marker." :after #("move-tin") :pattern "check the tin and marker with ?thing")
 (Beat "choose-new" "choose-new" oded.id
 "Oded chooses to keep the cafe tin at the new place for now. ‘There is room here, if the marker comes over too,’ he says. Deniz agrees to move the cafe's marker beside the actual tin. For the moment the tin is still at the new place and the marker is still at the first; a choice has not moved either one."
 "Oded chose the new place; the marker has not yet moved." :after #("check-gap") :group "plan" :pattern "choose the new tin place with ?thing")
 (Beat "move-marker" "move-marker" deniz.id
 "Deniz shifts the actual cafe-owned wooden marker from the first place to the new place beside the real Biscuit Tin. Oded checks that the tag and tin are together again. The separate practice tin remains closed, and Pio's memory of its round card does not make the card visible through its lid."
 "The cafe marker is beside the real tin at the new place." :after #("choose-new") :pattern "move the cafe marker with ?thing" :reveal #(#(marker.id new)))
 (Beat "finish-new" "finish-new" pio.id
 "Pio points to the cafe tin and its wooden marker at the new place. He can tell Oded where they are without taking either one. The separate practice tin remains closed. Pio says he remembers its round card from the earlier look, but cannot see it now. Deniz keeps control of the cafe marker."
 "The cafe tin and marker wait together at the new place." :after #("move-marker") :pattern "finish the new tin place with ?thing")
 (Beat "choose-return" "choose-return" oded.id
 "Oded chooses the first place now that it has been wiped. ‘The marker is already there, so let's bring the cafe tin back to it,’ he says. Deniz agrees. The tin remains at the new place and the marker remains at the first until Deniz actually moves the tin. The closed practice tin is not being moved."
 "Oded chose to return the cafe tin; its position has not yet changed." :after #("check-gap") :group "plan" :pattern "choose the first tin place with ?thing")
 (Beat "return-tin" "return-tin" deniz.id
 "Deniz carries the actual empty cafe Biscuit Tin from the new place back to the first, beside its own blue wooden marker. Oded checks that both are together there. The separate practice tin stays closed on the table. Pio remembers seeing its card when the lid was open, but does not claim it is visible now."
 "The cafe tin is back beside its marker at the first place." :after #("choose-return") :pattern "return the cafe tin with ?thing" :reveal #(#(tin.id old)))
 (Beat "finish-return" "finish-return" pio.id
 "Pio points out the cafe tin and its marker at the first place. Oded says a visitor can now find the real tin where its marker waits. The separate practice tin remains closed. Deniz says the group used the earlier observation to talk about what can be seen and remembered without treating either tin as a promised biscuit."
 "The cafe tin and marker wait together at the first place." :after #("return-tin") :pattern "finish the first tin place with ?thing")
 (Beat "detail-cafe" "detail-cafe" deniz.id
 "Deniz tends the public Cross Piece Cafe. Its actual Biscuit Tin and wooden location marker belong to the cafe. Deniz may shift the marker for cafe work, but the children and visitor cannot take it. Coming to the public cafe lets everyone look and talk; it does not make the cafe's marker a gift. The cafe tin is empty for this cleaning practice."
 "Deniz described the public cafe and its marker." :after #("prepare") :pattern "ask ?thing about the cafe marker")
 (Beat "detail-memory" "detail-memory" pio.id
 "Pio says he saw the small round card while the separate practice tin was open. After Deniz closed the lid, he could still remember that observation but could not see the card through the closed tin. He does not say the practice card is the cafe's wooden marker or that either tin contains food. His memory is about the earlier open view."
 "Pio distinguished his memory from the closed view." :after #("close-practice") :pattern "ask ?thing what he remembers")
 (Beat "detail-practice" "detail-practice" deniz.id
 "Deniz says the small practice tin and its card are separate from the actual cafe Biscuit Tin and its location marker. The practice was a way to see and then cover an object, so Pio could say what he observed and what he remembers. The closed tin does not show its contents through the lid. It is not being used to serve food."
 "Deniz described the separate practice tin." :after #("close-practice") :pattern "ask ?thing about the practice tin")
 (Beat "detail-gap" "detail-gap" oded.id
 "Oded remembers checking the actual cafe tin at the new place while its wooden marker was still at the first. At that moment the two were separated. Deniz offered either to move the marker to the tin or return the tin to the marker. Oded wanted the group to do the chosen move rather than assume a choice alone had brought the two objects together."
 "Oded described the checked gap." :after #("check-gap") :pattern "ask ?thing about the marker gap")
 (Beat "detail-choice" "detail-choice" oded.id
 "Oded says both plans bring the cafe tin and its own marker together. Keeping the tin at the new place requires Deniz to shift the marker. Returning the tin puts it beside the marker already at the first place. The separate practice tin stays closed in either case. Oded chose only after seeing the real positions on the table."
 "Oded compared the two ways to bring tin and marker together." :after #("check-gap") :pattern "ask ?thing about the tin plans")
 (Beat "detail-tag" "detail-tag" deniz.id
 "Deniz says the blue wooden location marker belongs to the cafe and is kept at the Biscuit Tin. Deniz can shift it when the cafe tin needs a new place. A public table makes the tag visible, not free to take. The tag marks the place for the cafe tin; it is not the round card Pio saw inside the separate practice tin."
 "Deniz described the cafe job of the marker." :after #("prepare") :pattern "ask ?thing about the wooden tag")
 (Beat "detail-lid" "detail-lid" pio.id
 "Pio says the lid of the practice tin changed what he could see. With it open he saw the small round card; with it closed he could remember the earlier view but could not see the card. That did not make his memory disappear, and it did not give him a new view through the lid. The cafe tin and marker are separate objects on the table."
 "Pio described the open and closed views." :after #("close-practice") :pattern "ask ?thing about the lid")
 (Beat "detail-table" "detail-table" deniz.id
 "Deniz points to the first and new places on the public table. After checking the gap, the group chose a plan before Deniz moved the tin or marker again. The practice tin has its own separate place and does not need to move. Deniz manages the cafe objects while the children help check what is actually at each place."
 "Deniz described the separate table places." :after #("check-gap") :pattern "ask ?thing about the table places")
 (Beat "detail-empty" "detail-empty" oded.id
 "Oded says the actual cafe Biscuit Tin is empty for cleaning. The group is checking where that real tin and its marker should wait, not handing out food. The round card Pio saw is in a separate practice tin. Knowing where a marker is does not tell anyone that food have been put inside."
 "Oded described the empty cafe tin." :after #("prepare") :pattern "ask ?thing about the empty tin")
 (Beat "detail-help" "detail-help" pio.id
 "Pio says he can help by reporting what he actually saw and by checking positions with Oded. He is not taking the cafe marker. Deniz remains responsible for shifting it. The children can disagree about a place or ask for another check without inventing something hidden behind the practice lid."
 "Pio described how he can help." :after #("check-gap") :pattern "ask ?thing about helping")
 ) :rooms [road.id cafe.id] :cast {deniz.id road.id oded.id road.id pio.id road.id}
 :props {tin.id cafe.id marker.id tin.id table None old None new None label None practice None lid None hidden None shown None closed None note None}
 :local {tin.id (Entity "feature" "the cafe Biscuit Tin" #("cafe biscuit tin" "cafe tin") "The actual cafe tin, empty for cleaning.") table (Entity "feature" "the public tin table" #("tin table" "table") "A public table in Cross Piece Cafe.") old (Entity "feature" "the first tin place" #("first place") "The first place for the cafe tin and marker.") new (Entity "feature" "the new tin place" #("new place") "The new place for the cafe tin.") label (Entity "feature" "the place label" #("place label") "A separate label for the table.") practice (Entity "feature" "the practice tin" #("practice tin") "A separate tin for the covered-object practice.") lid (Entity "feature" "the practice lid" #("practice lid" "lid") "The lid for the separate practice tin.") hidden (Entity "feature" "the practice object" #("practice object") "A small round card inside the practice tin.") shown (Entity "feature" "the open tin place" #("open tin place") "The visible inside of the open practice tin.") closed (Entity "feature" "the closed tin place" #("closed tin place") "The covered inside of the closed practice tin.") note (Entity "feature" "the tin place note" #("tin note") "A note about the cafe tin place.")}
 :fixtures [tin.id marker.id table old new label practice lid hidden shown closed note] :open-holders {table "on" old "on" new "on" tin.id "on" practice "in" shown "in"} :aliases {marker.id #("cafe marker" "wooden tag") deniz.id #("deniz") oded.id #("oded") pio.id #("pio")}
 :answers {"where is the cafe marker" marker-answer "what can pio see in the practice tin" practice-answer "what does pio remember" pio-answer "what did oded choose" plan-answer "where is the cafe tin" (fn [w] (at-item w tin.id))} :village v))
(defclass TinMarkerPlace [story-type]
 (defn here? [self id] (cond (and (= id hidden) (= (.get self.positions hidden) closed)) False (and (= id closed) (in "open-practice" self.story) (not (in "close-practice" self.story))) False (and (= id shown) (not (in "open-practice" self.story))) False (and (= id shown) (in "close-practice" self.story)) False True (.here? (super) id)))
 (defn description [self id] (cond (and (= id practice) (in "close-practice" self.story)) "The separate practice tin is closed; its contents are hidden." (and (= id practice) (in "open-practice" self.story)) "The separate practice tin is open, with a small round card inside." (and (= id practice) (in "prepare" self.story)) "The separate practice tin is closed; its contents are hidden." True (.description (super) id))))
(setv story-type TinMarkerPlace)
(setv common #("ask deniz about the tin place" "prepare the tin places with deniz" "go to cross piece cafe" "open the practice tin with deniz" "ask pio what is in the practice tin" "close the practice tin with deniz" "move the cafe tin with deniz" "check the tin and marker with oded"))
(setv walkthroughs {"finish-new" (+ common #("choose the new tin place with oded" "move the cafe marker with deniz" "finish the new tin place with pio")) "finish-return" (+ common #("choose the first tin place with oded" "return the cafe tin with deniz" "finish the first tin place with pio"))})
(setv optional-walkthroughs {"finish-new" (+ common #("ask deniz about the cafe marker" "ask pio what he remembers" "ask deniz about the practice tin" "ask oded about the marker gap" "ask oded about the tin plans" "ask deniz about the wooden tag" "ask pio about the lid" "ask deniz about the table places" "ask oded about the empty tin" "ask pio about helping" "choose the new tin place with oded" "move the cafe marker with deniz" "finish the new tin place with pio"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
