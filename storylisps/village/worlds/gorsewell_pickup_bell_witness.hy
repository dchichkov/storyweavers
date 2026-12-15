"A witness chooses where to watch a practice fold without entering a staff shed."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) pickup (v.fact "whitepath-parcel-shed-pickup-bell") shop (v.one pickup.id "building") road (v.one shop.id "street") marker (v.fact "whitepath-parcel-shed-pickup-bell-location-marker") osman (v.one shop.id "stewards") sena (v.fact "sena-yildiz") eva (v.fact "eva-piper") near "pickup-witness-near" cover "pickup-witness-cover" screen "pickup-witness-screen" work "pickup-witness-work" cover-table "pickup-witness-cover-table" bell "pickup-witness-staff-bell" card "pickup-witness-card" mark "pickup-witness-mark" fold "pickup-witness-fold" sound-note "pickup-witness-sound-note" near-note "pickup-witness-near-note" cover-note "pickup-witness-cover-note")
(assert (= "staff" (get pickup.fields "access")))
(assert (= "staff" (get shop.fields "access")))
(assert (shop.allowed? "manage" osman.id))
(assert (= shop.id (marker.one "owner")))
(assert (= pickup.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" osman.id))
(assert (not (marker.allowed? "take" sena.id)))
(assert (in sena.id (osman.targets "child")))
(assert (in eva.id (osman.targets "neighbor")))
(defn view-answer [w] (cond (and (= (.get w.positions eva.id) cover) (= (.get w.positions card) cover-table)) "Eva is at the covered table with the actual practice card; she can see it there." (= (.get w.positions eva.id) cover) "Eva is at the covered waiting place; the separate screen blocks her view of the work board and card." (= (.get w.positions eva.id) near) "Eva is at the checked near place, where she can see the work board and practice card." True "Eva has not yet checked either waiting place."))
(defn sound-answer [w] (cond (in "return-outside" w.story) "Osman rang the staff bell once; Sena heard it outside. Osman has returned, and that practice sound did not prove a card was folded." (in "ring-bell" w.story) "Osman rang the staff bell once and Sena heard it outside; Osman has not yet returned from the staff place." True "The staff bell has not yet been tested for this practice."))
(defn result-answer [w] (cond (in "finish-near" w.story) "Eva watched Osman fold the marked practice card at the work board from the checked near place." (in "finish-cover" w.story) "Osman carried the marked practice card to the covered table and Eva watched him fold it there." (in "fold-near" w.story) "Osman folded the practice card at the work board while Eva watched from near; the witness note remains." (in "fold-cover" w.story) "Osman folded the practice card at the covered table while Eva watched; the witness note remains." (in "bring-cover" w.story) "The marked practice card is at Eva's covered table; it has not yet been folded." (in "choose-cover" w.story) "Eva chose to wait under cover; the card remains at the work board behind the screen." (in "choose-near" w.story) "Eva chose the near place; the card is still open on the work board." True "Eva has not yet chosen where to witness the practice fold."))
(setv base (connected-story "Where Eva Can Watch" road.id
 "At Whitepath Parcel Shed, Osman wants a witness for a separate paper-fold practice, not a parcel pickup. Eva cannot enter the staff Pickup Bell place. A screen hides the public work board from a covered waiting place, while a near place has a clear view. Eva can watch at the near place or stay under cover while Osman brings the actual card to her."
 "Check the staff bell and both public views, then let Eva choose where to witness the actual fold."
 {"finish-near" #("finish-near" "Eva watches the fold from the checked near place.") "finish-cover" #("finish-cover" "Osman brings the card to Eva and folds it at the covered table.")}
 #(
 (Beat "ask-osman" "ask-osman" osman.id
 "Osman manages the staff Whitepath Parcel Shed at 46 Whitepath. He has a separate marked paper card for a folding practice and asks his neighbor Eva to witness which face is folded in. ‘The Pickup Bell place is inside for staff,’ he says. ‘You need not enter it or agree to receive a parcel. I can bring the practice outside.’ His child Sena offers to help check what Eva can hear and see."
 "Osman asks Eva to witness a practice fold outside the staff shed." :pattern "ask ?thing about the witness")
 (Beat "ask-eva" "ask-eva" eva.id
 "Eva says she is willing to witness the actual paper fold, provided she can see it. A bell may tell her someone is ready, but it cannot show which face went inside. She wants a clear choice: stand at a near place with a view, or remain at a covered place where she would need Osman to bring the card. She will not enter the staff shed."
 "Eva will witness only a fold she can actually see." :after #("ask-osman") :pattern "ask ?thing about watching")
 (Beat "ask-sena" "ask-sena" sena.id
 "Sena says a separate screen stands between the covered waiting place and the outside work board. A nearer place has a view around it but less cover. ‘We can check both places before Eva decides,’ she says. Osman agrees to test the staff bell himself and come back outside; its sound will be a readiness test, not evidence that the card has been folded."
 "Sena proposes checking the bell and both public views." :after #("ask-eva") :pattern "ask ?thing about the waiting places")
 (Beat "ask-marker" "ask-marker" osman.id
 "Osman identifies the Pickup Bell location marker as belonging to the parcel shed and kept at the staff Pickup Bell place. He may take, shift or lend the marker; Sena may not take it. The marker stays inside. The separate practice card, screen and outside tables are not the marker, and no visitor may enter to fetch it."
 "The shed marker stays at the staff Pickup Bell place." :after #("ask-sena") :pattern "ask ?thing about the pickup marker")
 (Beat "set-practice" "set-practice" osman.id
 "Osman sets an outside work board, a near waiting place, a covered waiting place with its own little table, and a separate screen between the covered place and work board. He places the actual practice card face up on the work board; a red mark is on its visible face. He keeps the card separate from any parcel or pickup record. Eva and Sena wait at the near place for the first view check."
 "The marked practice card is open at the work board; Eva waits near." :after #("ask-marker") :pattern "set the witness practice with ?thing" :reveal #(#(near road.id) #(cover road.id) #(screen road.id) #(work road.id) #(cover-table cover) #(card work) #(mark card) #(eva.id near) #(sena.id near) #(bell pickup.id)))
 (Beat "check-near" "check-near" eva.id
 "Eva looks from the near place. She can see the work board, the open practice card and its red mark. Sena confirms the screen does not block this particular view. Eva says seeing the face before a fold would let her identify which face Osman folds inside. They leave the card open and do not yet make the real practice fold."
 "Eva can see the open marked card from the near place." :after #("set-practice") :pattern "check the near view with ?thing")
 (Beat "check-cover" "check-cover" eva.id
 "Eva and Sena move to the covered place. From here the separate screen blocks Eva's view of the work board and its card. She can see the covered table beside her but cannot tell what happens to a card left behind the screen. Sena agrees that a clear bell sound would not make the hidden fold visible. Eva remains under cover for the next sound check."
 "From cover Eva cannot see the card at the work board." :after #("check-near") :pattern "check the covered view with ?thing" :reveal #(#(eva.id cover) #(sena.id cover)))
 (Beat "go-staff" "go-staff" osman.id
 "Osman enters his own staff Pickup Bell place while Eva, Sena and the visitor remain outside. The location marker stays there. He leaves the actual practice card open on the outside work board, behind the screen from Eva's covered position. He has not yet rung the staff bell, and nobody has folded the card."
 "Osman is at the staff bell place; the others remain outside." :after #("check-cover") :pattern "send osman to the staff bell with ?thing" :reveal #(#(osman.id pickup.id)))
 (Beat "ring-bell" "ring-bell" sena.id
 "Osman rings the separate staff bell once from inside. Sena hears the sound from the covered place and tells Eva, ‘That was one ring.’ The screen still blocks their view of the outside work board and marked card. Eva says the sound may announce readiness, but it cannot tell her which face is folded. Osman is still at the staff place; the card remains open."
 "Sena heard one staff bell ring from the covered place." :after #("go-staff") :pattern "hear the staff bell with ?thing" :reveal #(#(sound-note cover-table)))
 (Beat "return-outside" "return-outside" sena.id
 "Osman returns from the staff Pickup Bell place to the public side on Whitepath. The staff marker and bell stay inside. Eva and Sena remain at the covered place; the practice card is still open at the work board behind the screen. Sena repeats that the bell test told her about the sound, not about any later fold."
 "Osman is outside again; the practice card is still open." :after #("ring-bell") :pattern "welcome osman outside with ?thing" :reveal #(#(osman.id road.id)))
 (Beat "compare" "compare" eva.id
 "Eva compares what she actually checked. The near place showed the marked card at the work board. The covered place blocked her view of that board, though Sena heard one bell from there. If Eva stays under cover, Osman can bring the actual card to her covered table before folding it. If she moves near, he can fold it at the work board while she watches. Both plans let Eva see the face before the fold."
 "Eva can watch near or ask Osman to bring the card under cover." :after #("return-outside") :pattern "compare the witness places with ?thing")
 (Beat "choose-near" "choose-near" eva.id
 "Eva chooses the near place. She and Sena move there together, and the actual open card remains at the work board in their clear view. Osman asks Eva to point out the red face before he folds; she says she can see it. The card has not yet been folded, and the staff bell will not replace her observation."
 "Eva chose the near view; the marked card remains open." :after #("compare") :group "choice" :pattern "choose the near witness place with ?thing" :reveal #(#(eva.id near) #(sena.id near)))
 (Beat "fold-near" "fold-near" osman.id
 "Eva points to the red mark on the actual open card from the checked near place. Osman folds that face inward at the work board while Eva watches. He leaves the folded card there for inspection; the red mark is now inside and no longer visible. Sena says Eva saw the folding action, not merely a bell signal. Eva has not yet written her witness note."
 "Eva saw the marked face folded inward at the work board." :after #("choose-near") :pattern "fold the watched card near with ?thing" :reveal #(#(fold card)))
 (Beat "finish-near" "finish-near" eva.id
 "Eva writes SAW RED FACE FOLDED IN AT WORK BOARD on a separate witness note. She places it beside the actual folded card at the work board. The card remains there; Eva and Sena remain at the near place. Osman thanks Eva for describing only what she watched. The note records a practice fold, not a parcel pickup or permission to enter the shed."
 "The folded card and Eva's near-view note remain at the work board." :after #("fold-near") :group "ending" :pattern "finish the near witness note with ?thing" :reveal #(#(near-note work)))
 (Beat "choose-cover" "choose-cover" eva.id
 "Eva chooses to remain at the covered waiting place. The actual card is still open at the work board behind the screen, so she cannot yet see it or witness its fold. Osman agrees to bring it to the covered table before doing anything to it. Sena stays beside Eva. The bell has already been heard, but no fold has occurred."
 "Eva chose cover; the open card is still hidden at the work board." :after #("compare") :group "choice" :pattern "choose the covered witness place with ?thing")
 (Beat "bring-cover" "bring-cover" osman.id
 "Osman lifts the actual still-open practice card from the work board and carries it to Eva's covered table, marked face up. Eva points to the red mark beside her, now visible despite the screen. Osman leaves it open for inspection before folding. The work board is empty, the staff marker remains inside, and the bell sound has not been treated as evidence of a fold."
 "The actual open marked card is at Eva's covered table." :after #("choose-cover") :pattern "bring the card under cover with ?thing" :reveal #(#(card cover-table)))
 (Beat "fold-cover" "fold-cover" osman.id
 "Eva points to the red mark on the actual open card at the covered table. Osman folds that face inward beside her while she watches. He leaves the folded card there for inspection; the red mark is now inside and no longer visible. Sena says Eva saw the folding action, not merely a bell signal. Eva has not yet written her witness note."
 "Eva saw the marked face folded inward at the covered table." :after #("bring-cover") :pattern "fold the watched card under cover with ?thing" :reveal #(#(fold card)))
 (Beat "finish-cover" "finish-cover" eva.id
 "Eva writes SAW RED FACE FOLDED IN AT COVERED TABLE on a separate witness note. She places it beside the actual folded card at her table. The card and note remain under cover; Eva and Sena remain there. Osman thanks Eva for describing only what she watched. The note records a practice fold, not a parcel pickup or permission to enter the shed."
 "The folded card and Eva's note remain at the covered table." :after #("fold-cover") :group "ending" :pattern "finish the covered witness note with ?thing" :reveal #(#(cover-note cover-table)))
 (Beat "ask-bell" "ask-bell" sena.id
 "Sena recalls hearing one ring while Osman was at the staff Pickup Bell place and she was under cover. She did not see the card at the work board from there. A bell can announce a sound or a readiness signal, but it does not show which side of a card has been folded. The marker and staff bell remain inside."
 "Sena heard one bell but did not see the work board from cover." :after #("return-outside") :pattern "ask ?thing about the bell test")
 (Beat "ask-view" "ask-view" eva.id
 "Eva recalls the two view checks: from near she saw the open marked card at the work board, while the screen blocked that board from the covered place. Bringing the actual card to her table is a separate action. She says a witness should describe what she could see at the time, not what a bell might suggest happened."
 "The near and covered checks gave Eva different views of the work board." :after #("compare") :pattern "ask ?thing about the view checks")
 ) :rooms [road.id shop.id pickup.id] :closed [shop.id pickup.id] :cast {osman.id road.id sena.id road.id eva.id road.id} :props {marker.id pickup.id near None cover None screen None work None cover-table None bell None card None mark None fold None sound-note None near-note None cover-note None}
 :local {near (Entity "feature" "near witness place" #("near place") "The public place with a view of the work board.") cover (Entity "feature" "covered witness place" #("covered place") "The public covered place behind the separate screen.") screen (Entity "feature" "witness view screen" #("view screen" "screen") "The screen blocks the work board from the covered place.") work (Entity "feature" "outside practice work board" #("work board") "The board where the open practice card begins.") cover-table (Entity "feature" "covered witness table" #("covered table") "The table beside Eva at the covered place.") bell (Entity "feature" "staff pickup practice bell" #("staff bell") "A bell Osman rings at the staff Pickup Bell place.") card (Entity "feature" "marked practice card" #("practice card") "The separate paper card for the watched folding practice.") mark (Entity "item" "red practice mark" #("red mark") "The red mark on the face to be folded inward.") fold (Entity "item" "folded card edge" #("card fold") "The fold closing the marked face inside the practice card.") sound-note (Entity "item" "bell sound check note" #("sound note") "SENA HEARD ONE BELL FROM COVER.") near-note (Entity "item" "near witness note" #("witness note") "SAW RED FACE FOLDED IN AT WORK BOARD.") cover-note (Entity "item" "covered witness note" #("witness note") "SAW RED FACE FOLDED IN AT COVERED TABLE.")}
 :fixtures [marker.id near cover screen work cover-table bell card mark fold sound-note near-note cover-note] :open-holders {near "on" cover "on" work "on" cover-table "on" card "on"} :aliases {osman.id #("osman") sena.id #("sena") eva.id #("eva") marker.id #("pickup marker")} :answers {"view" view-answer "sound" sound-answer "result" result-answer "where is card" (fn [w] (at-item w card))} :village v))
(defclass PickupWitness [base]
 (defn here? [self id]
  (if (or (and (= id mark) (in "fold-near" self.story)) (and (= id mark) (in "fold-cover" self.story)) (and (= (.get self.positions eva.id) cover) (= (.get self.positions card) work) (in id #(work card mark fold)))) False (.here? (super) id))))
(setv story-type PickupWitness entry-room road.id anchor-facts #("whitepath-parcel-shed-pickup-bell" "whitepath-parcel-shed-pickup-bell-location-marker" "whitepath-parcel-shed" "whitepath" "osman-yildiz" "sena-yildiz" "eva-piper"))
(setv common #("ask osman about the witness" "ask eva about watching" "ask sena about the waiting places" "ask osman about the pickup marker" "set the witness practice with osman" "check the near view with eva" "check the covered view with eva" "send osman to the staff bell with osman" "hear the staff bell with sena" "welcome osman outside with sena" "compare the witness places with eva"))
(setv walkthroughs {"finish-near" (+ common #("choose the near witness place with eva" "fold the watched card near with osman" "finish the near witness note with eva")) "finish-cover" (+ common #("choose the covered witness place with eva" "bring the card under cover with osman" "fold the watched card under cover with osman" "finish the covered witness note with eva"))})
(setv optional-walkthroughs {"finish-near" (+ common #("ask sena about the bell test" "ask eva about the view checks" "choose the near witness place with eva" "fold the watched card near with osman" "finish the near witness note with eva"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
