"Reem makes the actual box marker visible from Faris's waiting place."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) box (v.fact "eastgate-parcel-room-lost-label-box") room (v.one box.id "building") road (v.one room.id "street") marker (v.fact "eastgate-parcel-room-lost-label-box-location-marker") reem (v.one room.id "stewards") faris (v.fact "faris-moss") upper "label-sight-upper" lower "label-sight-lower" front "label-sight-front" side "label-sight-side" screen "label-sight-screen" view "label-sight-waiting-place" table "label-sight-table" sample "label-sight-practice-card" note-a "label-sight-screen-note" note-b "label-sight-marker-note")
(assert (= "public" (get room.fields "access")))
(assert (= "public" (get box.fields "access")))
(assert (room.allowed? "manage" reem.id))
(assert (= room.id (marker.one "owner")))
(assert (= box.id (marker.one "kept-at")))
(assert (= #(box.id "shelf") (v.initial-placement marker.id)))
(assert (marker.allowed? "shift" reem.id))
(assert (marker.allowed? "lend" reem.id))
(assert (not (marker.allowed? "take" faris.id)))
(assert (in reem.id (faris.targets "parent")))
(defn marker-answer [w]
 (cond (= (.get w.positions marker.id) upper) "The original green marker is at the upper position on the Lost Label Box." (= (.get w.positions marker.id) lower) "The original green marker is at the lower position on the Lost Label Box." (= (.get w.positions marker.id) box.id) "The original green marker is at the Lost Label Box." True "The marker has not yet been set out for the sight check."))
(defn screen-answer [w]
 (cond (= (.get w.positions screen) front) "The separate practice screen is in front of the upper view of the box." (= (.get w.positions screen) side) "The separate practice screen is at the side of the box." True "The practice screen has not yet been set out."))
(defn view-answer [w]
 (cond (in "report-screen" w.story) "From the waiting place, Faris saw the upper green marker after Reem moved the screen aside." (in "report-marker" w.story) "From the waiting place, Faris saw the green marker at the lower position after Reem moved it." (or (in "move-screen" w.story) (in "move-marker" w.story)) "Reem changed the arrangement; Faris has not yet checked the final view." (in "report-low" w.story) "Faris could not see the upper marker from the waiting place, but saw the separate yellow practice card at the lower position." (in "check-blocked" w.story) "Faris reported that the screen covered the upper marker from his waiting place; the lower trial has not yet been checked." True "Faris has not yet checked the view from the waiting place."))
(defn plan-answer [w]
 (cond (in "finish-screen" w.story) "The screen is at the side and the original marker stays at the upper box position; Faris checked the view." (in "finish-marker" w.story) "The screen stays in front and the original marker is at the lower box position; Faris checked the view." (in "report-screen" w.story) "Faris saw the upper marker after the screen was moved; the final note remains." (in "report-marker" w.story) "Faris saw the lower marker with the screen still in front; the final note remains." (in "move-screen" w.story) "Reem moved the screen to the side; Faris has not yet checked from the waiting place." (in "move-marker" w.story) "Reem moved the original marker lower on the box; Faris has not yet checked from the waiting place." True "Reem has not chosen which change to leave in place."))
(setv base (connected-story "A Mark from the Waiting Place" road.id
 "Reem manages the public Eastgate Parcel Room. Its Lost Label Box has a green wooden location marker. Reem and Faris will check how a separate practice screen changes the view from a waiting place. The group can move the screen or change the position of the marker on the same box, and Faris will check the actual result."
 "Check the original view, test a lower position with a separate card, and let Faris check the chosen change."
 {"finish-screen" #("finish-screen" "The screen stays at the side and the marker stays at the upper box position.") "finish-marker" #("finish-marker" "The screen stays in front and the marker stays at the lower box position.")}
 #(
 (Beat "ask-reem" "ask-reem" reem.id
 "Reem works at and manages Eastgate Parcel Room on East Avenue. ‘The Lost Label Box has its own green location marker,’ she says. ‘I want to check whether someone waiting in one particular place can see that marker when a separate screen stands nearby.’ Her child Faris offers to stand at a waiting place and say what he actually sees. This is a view check, not an attempt to identify a loose label."
 "Reem proposes a check of the box marker from one waiting place." :pattern "ask ?thing about the marker")
 (Beat "ask-faris" "ask-faris" faris.id
 "Faris says he can stand at a marked waiting place and look toward the box. ‘I will tell you if I can see the green mark, not guess whether the box has gone,’ he says. Reem agrees and asks him to make the same check after any change. He will speak while the group is together; no one needs to infer his view from an unseen walk."
 "Faris will report what he sees from the same waiting place." :after #("ask-reem") :pattern "ask ?thing about the waiting view")
 (Beat "ask-room" "ask-room" reem.id
 "Reem says the Parcel Room and Lost Label Box are public. The marker belongs to the room and normally stays at the box. She may shift or lend it; Faris may not take it. She will handle the original green wooden marker herself. A separate paper screen and a yellow practice card can be moved for the test without changing a real parcel or label."
 "Reem will handle the original marker and keep it with the box." :after #("ask-faris") :pattern "ask ?thing about the box")
 (Beat "prepare" "prepare" reem.id
 "Reem brings the group to the public Lost Label Box. She places the actual green location marker at an upper position on that same box and sets a separate paper screen in front of the upper view. The box itself has not moved. A lower position on the box and a side place for the screen are clear. Faris stands beside Reem for now; neither has checked the waiting view yet."
 "Reem set the marker high on the box and a separate screen in front." :after #("ask-room") :pattern "prepare the view check with ?thing" :reveal #(#(reem.id box.id) #(faris.id box.id) #(upper box.id) #(lower box.id) #(front box.id) #(side box.id) #(view box.id) #(table box.id) #(marker.id upper) #(screen front) #(sample table)))
 (Beat "inspect-positions" "inspect-positions" reem.id
 "At the box, Reem points to the actual upper and lower positions. Both belong to this same box. The green marker is at the upper one, and the lower one is empty. The separate screen stands in front of the upper view; Reem can shift the marker or move the screen if a check gives them a reason. Faris sees both positions from beside the box."
 "Reem and Faris checked the two positions on the same box." :after #("prepare") :pattern "inspect both box positions with ?thing")
 (Beat "check-blocked" "check-blocked" faris.id
 "Faris walks to the marked waiting place and looks toward the actual box. ‘I can see the box, but the screen is over the upper part from here; I can't see the green marker,’ he tells Reem. Reem hears him from beside the box and leaves the screen and marker in place. Faris's report is about this view; it does not mean the marker or box has gone away."
 "Faris reported that the screen hides the upper marker from his view." :after #("inspect-positions") :pattern "check the first waiting view with ?thing" :reveal #(#(faris.id view)))
 (Beat "discuss-lower" "discuss-lower" reem.id
 "Reem asks whether a mark lower on the same box could be seen below the screen. Faris says he cannot tell until there is something at that position to look for. Reem offers a separate yellow practice card rather than moving the original marker before they have checked. The actual green marker stays at the upper position."
 "Reem proposes a separate card to check the lower view." :after #("check-blocked") :pattern "ask ?thing about the lower view")
 (Beat "place-sample" "place-sample" reem.id
 "Reem places the separate yellow practice card at the lower position on the box. It is not the room's green location marker and has no address on it. The original marker stays at the upper position behind the screen from Faris's view. Faris remains at the waiting place; he has not yet reported whether he can see the yellow card."
 "The yellow card is at the lower position before Faris checks it." :after #("discuss-lower") :pattern "place the lower practice card with ?thing" :reveal #(#(sample lower)))
 (Beat "report-low" "report-low" faris.id
 "From the same waiting place, Faris looks again. ‘I can see the yellow card below the screen,’ he tells Reem. ‘I still can't see the green marker up above it.’ Reem checks that he is talking about two different objects at two positions on the same box. The card stays low and the original marker stays high so the group can inspect them before clearing the trial."
 "Faris saw the lower yellow card while the upper marker stayed hidden from his view." :after #("place-sample") :pattern "check the lower practice card with ?thing")
 (Beat "clear-sample" "clear-sample" reem.id
 "Reem takes the yellow practice card from the lower position and returns it to the separate table. The green marker remains at the upper position, and the screen stays in front. Faris remains at the waiting place. ‘Now the lower place is available if we choose to use it,’ Reem says. The card's successful view was a trial, not a move of the original marker."
 "The practice card is clear and the original marker is still high." :after #("report-low") :pattern "clear the lower practice card with ?thing" :reveal #(#(sample table)))
 (Beat "discuss" "discuss" reem.id
 "Reem offers two changes. She can move the paper screen to the side and leave the green marker at its upper position. Or she can leave the screen where it is and shift the actual marker to the lower position that Faris just checked with the yellow card. Faris asks to check the result from his same waiting place after either change. Reem agrees; the box itself will remain where it is."
 "Reem offers to move the screen or move the original marker lower." :after #("clear-sample") :pattern "discuss the two view changes with ?thing")
 (Beat "move-screen" "move-screen" reem.id
 "Reem chooses to leave the original green marker at the upper box position and moves the separate screen to its side place. The box and marker have not moved. Faris remains at the waiting place and has not yet said what this changed arrangement looks like. The group can inspect the actual screen and marker before asking him to check."
 "The screen moved to the side; the upper marker stays on the box." :after #("discuss") :group "choice" :pattern "move the screen aside with ?thing" :reveal #(#(screen side)))
 (Beat "report-screen" "report-screen" faris.id
 "Faris looks from the same waiting place. ‘Now I can see the green marker at the upper part of the box,’ he tells Reem. She points to the screen at the side and checks that the actual marker is still in the upper position. Faris says this is what he sees from this place now; he does not claim every view in the room is clear."
 "Faris reported seeing the upper marker after the screen moved." :after #("move-screen") :pattern "check the cleared upper view with ?thing")
 (Beat "finish-screen" "finish-screen" reem.id
 "Reem writes SCREEN AT SIDE; UPPER MARKER SEEN FROM WAITING PLACE on a note beside the box. Faris reads it and agrees it records his own check. The original marker remains at the upper position of the Lost Label Box, the separate screen stays at the side, and the yellow practice card remains on the table. No one has taken the marker away."
 "The marker remains upper and Faris's checked view is recorded." :after #("report-screen") :pattern "finish the screen change with ?thing" :reveal #(#(note-a table)))
 (Beat "move-marker" "move-marker" reem.id
 "Reem chooses to leave the screen in front and shifts the original green marker from the upper position to the checked lower position on the same box. The yellow practice card remains on the separate table. Faris is still at the waiting place and has not yet reported this final view. Reem leaves the marker and screen in position for inspection before asking him."
 "The actual marker moved lower on the box; the screen remains in front." :after #("discuss") :group "choice" :pattern "move the marker lower with ?thing" :reveal #(#(marker.id lower)))
 (Beat "report-marker" "report-marker" faris.id
 "Faris looks from the same waiting place. ‘I can see the green marker below the screen now,’ he tells Reem. She checks that the actual marker is at the lower position on the same box and the separate yellow card is on the table. Faris says the earlier yellow-card trial helped them choose, but this report is about the green marker he can actually see now."
 "Faris reported seeing the actual lower marker below the screen." :after #("move-marker") :pattern "check the lower marker view with ?thing")
 (Beat "finish-marker" "finish-marker" reem.id
 "Reem writes LOWER MARKER SEEN BELOW SCREEN FROM WAITING PLACE on a note beside the box. Faris reads it and agrees it records his own check. The actual marker remains at the lower position of the Lost Label Box, the screen stays in front, and the separate yellow practice card remains on the table. The box has not moved."
 "The marker remains lower and Faris's checked view is recorded." :after #("report-marker") :pattern "finish the marker change with ?thing" :reveal #(#(note-b table)))
 (Beat "ask-owner-late" "ask-owner-late" reem.id
 "Reem says the green wooden location marker belongs to the Parcel Room and is kept at the Lost Label Box. She may shift or lend it; Faris may not take it. She has not offered it to the visitor. The separate yellow card and paper screen are practice materials, not the room's marker."
 "Reem explains who owns and may shift the original marker." :after #("prepare") :pattern "ask ?thing about marker ownership")
 (Beat "ask-first-late" "ask-first-late" faris.id
 "Faris recalls standing at the waiting place for the first check. He could see the box, but the paper screen covered the upper green marker from that view. ‘I did not say the box or marker was gone,’ he says. That was his first observation before Reem changed the arrangement."
 "Faris recalls his own first waiting-place report." :after #("check-blocked") :pattern "ask ?thing about the first view")
 (Beat "ask-screen-late" "ask-screen-late" reem.id
 "Reem says she set the separate paper screen in front of the upper view for this practice. Faris then stood at the waiting place and told her the screen covered the upper marker from there. ‘That is what he reported; it wasn't evidence that the marker had left the box,’ she says. The screen is not the green location marker."
 "Reem recalls placing the screen and hearing Faris's report." :after #("check-blocked") :pattern "ask ?thing about the practice screen")
 (Beat "ask-positions-late" "ask-positions-late" faris.id
 "Faris recalls standing beside the box while Reem showed him its upper and lower positions. Both are on the same Lost Label Box. Moving a marker between those positions does not move the box itself. He also saw a separate yellow card tried at the lower position later; that card is not the room's green marker."
 "Faris recalls the same box and the separate lower trial." :after #("report-low") :pattern "ask ?thing about the two positions")
 ) :rooms [road.id room.id box.id] :cast {reem.id road.id faris.id road.id}
 :props {marker.id box.id upper None lower None front None side None screen None view None table None sample None note-a None note-b None}
 :local {upper (Entity "feature" "upper box position" #("upper position") "The upper position on the Lost Label Box.") lower (Entity "feature" "lower box position" #("lower position") "The lower position on the same Lost Label Box.") front (Entity "feature" "screen front place" #("front place") "The place where the paper screen covers the upper waiting view.") side (Entity "feature" "screen side place" #("side place") "A separate side place for the paper screen.") screen (Entity "feature" "separate paper screen" #("screen" "paper screen") "A practice screen, separate from the room's green marker.") view (Entity "feature" "marked waiting place" #("waiting place") "The same marked place Faris uses for each view check.") table (Entity "feature" "practice work table" #("table" "work table") "A table beside the Lost Label Box for the practice card and notes.") sample (Entity "item" "yellow practice card" #("yellow card" "practice card") "A separate yellow card used to check the lower position.") note-a (Entity "item" "screen change note" #("screen note") "SCREEN AT SIDE; UPPER MARKER SEEN FROM WAITING PLACE.") note-b (Entity "item" "marker change note" #("marker note") "LOWER MARKER SEEN BELOW SCREEN FROM WAITING PLACE.")}
 :fixtures [marker.id upper lower front side screen view table sample note-a note-b] :open-holders {upper "on" lower "on" front "on" side "on" view "on" table "on"} :aliases {reem.id #("reem") faris.id #("faris") marker.id #("marker" "location marker")} :answers {"marker" marker-answer "screen" screen-answer "view" view-answer "plan" plan-answer "where is the marker" (fn [w] (at-item w marker.id))} :village v))
(setv story-type base entry-room road.id anchor-facts #("eastgate-parcel-room-lost-label-box-location-marker" "eastgate-parcel-room-lost-label-box" "eastgate-parcel-room" "east-avenue" "reem-moss" "faris-moss"))
(setv common #("ask reem about the marker" "ask faris about the waiting view" "ask reem about the box" "prepare the view check with reem" "go to eastgate parcel room" "go to lost label box" "inspect both box positions with reem" "check the first waiting view with faris" "ask reem about the lower view" "place the lower practice card with reem" "check the lower practice card with faris" "clear the lower practice card with reem" "discuss the two view changes with reem"))
(setv walkthroughs {"finish-screen" (+ common #("move the screen aside with reem" "check the cleared upper view with faris" "finish the screen change with reem")) "finish-marker" (+ common #("move the marker lower with reem" "check the lower marker view with faris" "finish the marker change with reem"))})
(setv optional-walkthroughs {"finish-screen" (+ common #("ask reem about marker ownership" "ask faris about the first view" "ask reem about the practice screen" "ask faris about the two positions" "move the screen aside with reem" "check the cleared upper view with faris" "finish the screen change with reem"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
