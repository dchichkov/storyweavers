"Two honest accounts remain distinct while a movable stool tests a present view."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story play-connected at-item])
(setv v (Village) stool (v.fact "kingfisher-bird-hide-spare-stool") hide (v.one stool.id "building") road (v.one hide.id "street") marker (v.fact "kingfisher-bird-hide-spare-stool-location-marker") salma (v.one hide.id "stewards") fia (v.fact "fia-saab") rami (v.fact "rami-saab") left "stool-views-left" right "stool-views-right" seat "stool-views-seat" board "stool-views-board" screen "stool-views-screen" model "stool-views-model" fia-note "stool-views-fia-note" rami-note "stool-views-rami-note" first-note "stool-views-first-note" second-note "stool-views-second-note" limit-note "stool-views-limit-note" question-note "stool-views-question-note")
(assert (= "public" (get hide.fields "access")))
(assert (= "public" (get stool.fields "access")))
(assert (hide.allowed? "manage" salma.id))
(assert (= hide.id (marker.one "owner")))
(assert (= stool.id (marker.one "kept-at")))
(assert (marker.allowed? "shift" salma.id))
(assert (not (marker.allowed? "take" fia.id)))
(assert (in fia.id (salma.targets "child")))
(assert (in rami.id (salma.targets "child")))
(defn accounts [w] (cond (in "write-rami" w.story) "Fia's card records that she saw a bird at the left opening. Rami's card records that he saw no bird at the right opening. Neither account says what the other opening showed." (in "write-fia" w.story) "Fia's card records a bird at the left opening. Rami has not yet put his own account on a card." True "The two accounts have not yet been written on their separate cards."))
(defn current-view [w] (cond (= (.get w.positions seat) right) "The stool is at the checked right place. From there Fia can see the right opening of the present model, where there is no paper bird; the screen blocks the left opening." (= (.get w.positions seat) left) "The stool is at the checked left place. From there Fia can see the present paper bird at the left opening; the screen blocks the right opening." True "Salma has not yet set the stool at either test place."))
(defn plan-answer [w] (cond (in "finish-limits" w.story) "Fia and Rami kept both accounts and added each child's own view limit to a separate note. The stool remains at the left test place." (in "finish-question" w.story) "Fia and Rami kept both accounts and wrote a future question on a separate card. The stool remains at the right test place." (in "choose-limits" w.story) "Fia chose to add each view limit; the separate limit note is not yet written." (in "choose-question" w.story) "Rami chose a question for another visit; the question card is not yet written." True "The children have not yet chosen how to leave the accounts for another reader."))
(setv base (connected-story "Two Views from the Stool" road.id
 "At the public Bird Hide, Fia and Rami remember different parts of a bird visit. Fia saw a bird at the left opening; Rami saw no bird at the right opening. Their mother Salma helps them keep both accounts while a paper model and the spare stool test how a present view can be limited by position. The test does not change or prove the earlier sighting."
 "Write each account, check the stool at two places, and leave either the view limits or a question for another visit."
 {"finish-limits" #("finish-limits" "Both original accounts remain with a separate note about their view limits.") "finish-question" #("finish-question" "Both original accounts remain with a separate question for a future visit.")}
 #(
 (Beat "ask-salma" "ask-salma" salma.id
 "Salma manages the public Bird Hide on Leat Road. Her children Fia and Rami are talking about something they saw during an earlier visit. Fia says, ‘There was a bird at the left opening.’ Rami says, ‘There was no bird at the right opening.’ Both remember looking at the same time, but neither could see the entire bank from their own place. Salma asks them to keep their own words."
 "Fia and Rami report different parts of an earlier view." :pattern "ask ?thing about the accounts")
 (Beat "ask-fia" "ask-fia" fia.id
 "Fia remembers a bird at the left opening. She cannot say whether Rami's right opening was empty, because reeds blocked that part from where she sat. ‘I saw what I saw,’ she says. ‘I did not see his side.’ Salma agrees that a clear account can include what the observer could not see. Fia wants a reader to understand that her words do not cover the whole bank."
 "Fia saw a bird at the left opening, but could not see the right opening." :after #("ask-salma") :pattern "ask ?thing about her view")
 (Beat "ask-rami" "ask-rami" rami.id
 "Rami remembers no bird at the right opening when he looked. From his place the reeds blocked Fia's left opening. ‘I thought she meant the whole bank,’ he says. Fia answers that she meant the left opening only. They agree that their reports sound different when the place is left out, but neither child has to give up a real observation."
 "Rami saw no bird at the right opening, but could not see the left opening." :after #("ask-fia") :pattern "ask ?thing about his view")
 (Beat "visit" "visit" salma.id
 "Salma invites the children to the public spare stool inside the hide. The stool's location marker belongs to the hide and is kept at the spare stool. Salma may shift or lend the marker; the children may not take it. For this check she places a separate movable stool seat and a little model board where everyone can see them. The marker stays at its canonical place."
 "The public spare stool is ready for Salma's supervised test." :after #("ask-rami") :pattern "visit the spare stool with ?thing" :reveal #(#(salma.id stool.id) #(fia.id stool.id) #(rami.id stool.id) #(left stool.id) #(right stool.id) #(board stool.id) #(screen board) #(seat stool.id)))
 (Beat "write-fia" "write-fia" fia.id
 "Fia writes BIRD AT LEFT OPENING on her own card and puts it on the board. She adds that this was her earlier view, not a report of today's model. Salma asks her to leave space around the words, so another note can be placed beside them without covering the account. Fia says the card should stay even if the present test looks different."
 "Fia's separate card records her earlier left view." :after #("visit") :pattern "write fias account with ?thing" :reveal #(#(fia-note board)))
 (Beat "write-rami" "write-rami" rami.id
 "Rami writes NO BIRD AT RIGHT OPENING on his own card and places it beside Fia's. He is careful not to add ‘none anywhere’; he did not see the left opening. Fia reads the card aloud and says it describes what Rami told her. The two cards now preserve two partial accounts without turning one child's words into the other's."
 "Rami's separate card records his earlier right view." :after #("write-fia") :pattern "write ramis account with ?thing" :reveal #(#(rami-note board)))
 (Beat "set-model" "set-model" salma.id
 "Salma puts a paper bird at the left opening of a separate model board. A small upright screen stands between the two openings; the right opening is empty. ‘This is a model we can inspect now,’ she says. ‘It is not the bird from your visit.’ The children can see its arrangement before trying the seated views. They agree not to use the model as proof of where any real bird went."
 "The present paper bird is at the left model opening; the right is empty." :after #("write-rami") :pattern "set the model with ?thing" :reveal #(#(model board)))
 (Beat "set-left" "set-left" salma.id
 "With Salma's permission Fia helps set the spare stool seat at the left test place, clear of the hide entrance. She sits and looks through the left opening. The paper bird is visible there, while the upright screen blocks the right opening from this seat. Rami writes LEFT: BIRD SEEN, RIGHT HIDDEN on a separate test note. The note describes only the present model."
 "The checked left seat shows the present paper bird, not the right opening." :after #("set-model") :pattern "check the left seat with ?thing" :reveal #(#(seat left) #(fia.id left) #(first-note board)))
 (Beat "set-right" "set-right" salma.id
 "Fia stands while Salma shifts the movable stool seat to the right test place, still clear of the entrance. Fia sits again. Now she sees the empty right opening; the upright screen blocks the left opening and its paper bird from her seat. Rami writes RIGHT: NO BIRD SEEN, LEFT HIDDEN on a second test note. The paper bird itself has not moved."
 "The checked right seat shows the empty model opening, not the paper bird." :after #("set-left") :pattern "check the right seat with ?thing" :reveal #(#(seat right) #(fia.id right) #(second-note board)))
 (Beat "compare" "compare" rami.id
 "Rami compares the two present test notes with the unchanged model. At the left seat Fia saw the paper bird; at the right seat she did not see it, because that part was hidden. Neither test says what happened on the earlier visit. Fia points to the two original cards: each still says what the child who wrote it actually saw. Salma says the children can help a future reader without pretending to settle an unseen part."
 "The present test shows a view limit without changing either earlier account." :after #("set-right") :pattern "compare the two views with ?thing")
 (Beat "discuss" "discuss" salma.id
 "Salma asks what should remain beside the two account cards. Fia suggests a separate note saying which opening each child could not see. Rami suggests a question for a later visit: can two observers arrange places where both openings are in view at once? The first helps a reader interpret the existing words; the second leaves a practical question for another day. Both cards will remain unchanged."
 "The children can add view limits or leave a question for a later visit." :after #("compare") :pattern "discuss the account cards with ?thing")
 (Beat "choose-limits" "choose-limits" fia.id
 "Fia chooses the view-limit note. She asks Rami to confirm his own limit, and he says he could not see the left opening from his earlier place. She confirms that she could not see the right. Salma moves the seat back to the checked left place for Fia. The separate note has not yet been written, and the two original cards remain on the board."
 "Fia chose to record each child's view limit." :after #("discuss") :group "choice" :pattern "choose the view limits with ?thing" :reveal #(#(seat left) #(fia.id left)))
 (Beat "finish-limits" "finish-limits" fia.id
 "Fia and Rami write LEFT OBSERVER COULD NOT SEE RIGHT; RIGHT OBSERVER COULD NOT SEE LEFT on a separate note. They place it below the two original cards without covering either. Fia sits at the checked left place and can see the present paper bird again. Salma reads the three notes together: the new note explains what was visible; it does not change either remembered observation."
 "Both original cards remain with a separate view-limit note." :after #("choose-limits") :group "ending" :pattern "finish the view limits with ?thing" :reveal #(#(limit-note board)))
 (Beat "choose-question" "choose-question" rami.id
 "Rami chooses to leave a question for another visit. He wants to know whether two places can be found from which both openings are visible at once, before anyone records another sighting. Salma says that is a future check, not an answer today. The stool remains at the checked right place, and the paper bird remains behind the model screen."
 "Rami chose a question for a future view check." :after #("discuss") :group "choice" :pattern "choose the future question with ?thing")
 (Beat "finish-question" "finish-question" rami.id
 "Rami writes CAN BOTH OPENINGS BE SEEN AT ONCE FROM TWO PLACES? on a separate question card. Fia sets it below the two unchanged account cards. They leave it as a question, without inventing an answer or claiming the earlier bird's path. The stool remains at the right test place; from it the present model's left bird is hidden. Salma thanks both children for keeping their own observations."
 "Both original cards remain with a separate future question." :after #("choose-question") :group "ending" :pattern "finish the future question with ?thing" :reveal #(#(question-note board)))
 (Beat "ask-marker" "ask-marker" fia.id
 "Fia points out the hide's spare-stool location marker. It belongs to the hide and is kept here. Salma can shift or lend it, but Fia cannot take it. Their movable test seat, model, and paper cards are separate from the marker, which remains in its own place."
 "The hide's marker remains at the spare stool." :after #("visit") :pattern "ask ?thing about the stool marker")
 (Beat "ask-first" "ask-first" rami.id
 "Rami recalls the first model test. From the checked left seat, Fia saw the paper bird and could not see the right opening. That was a present model, not a new sighting of the earlier bird. Moving the stool afterward did not change what she saw from that first seat."
 "The left-seat result remains a record of the first present test." :after #("set-left") :pattern "ask ?thing about the first test")
 (Beat "ask-past" "ask-past" salma.id
 "Salma points to the two original cards. Fia reported a bird at the left opening; Rami reported no bird at the right opening. The model showed that different partial views can be possible, but cannot establish the past bird's path or fill the parts neither child saw. Both cards retain the actual words each child chose."
 "The model does not settle the earlier unseen parts." :after #("compare") :pattern "ask ?thing about the earlier bird")
 ) :rooms [road.id hide.id stool.id] :cast {salma.id road.id fia.id road.id rami.id road.id} :props {marker.id stool.id left None right None seat None board None screen None model None fia-note None rami-note None first-note None second-note None limit-note None question-note None}
 :local {left (Entity "feature" "left test place" #("left place") "The checked place from which the left model opening is visible.") right (Entity "feature" "right test place" #("right place") "The checked place from which the right model opening is visible.") seat (Entity "feature" "movable stool seat" #("stool seat") "The spare stool seat Salma shifts between two checked places.") board (Entity "feature" "model and note board" #("model board" "board") "A separate board holds the model and each child's notes.") screen (Entity "feature" "model screen" #("model screen") "The upright model screen separates the two openings.") model (Entity "item" "paper model bird" #("paper bird") "The paper bird at the left opening of the present model.") fia-note (Entity "item" "Fia's account card" #("fias card") "BIRD AT LEFT OPENING: Fia's earlier observation.") rami-note (Entity "item" "Rami's account card" #("ramis card") "NO BIRD AT RIGHT OPENING: Rami's earlier observation.") first-note (Entity "item" "left view test note" #("left note") "LEFT: BIRD SEEN, RIGHT HIDDEN in the present model test.") second-note (Entity "item" "right view test note" #("right note") "RIGHT: NO BIRD SEEN, LEFT HIDDEN in the present model test.") limit-note (Entity "item" "view limits note" #("limits note") "LEFT OBSERVER COULD NOT SEE RIGHT; RIGHT OBSERVER COULD NOT SEE LEFT.") question-note (Entity "item" "future view question" #("question card") "CAN BOTH OPENINGS BE SEEN AT ONCE FROM TWO PLACES?")}
 :fixtures [marker.id left right seat board screen model fia-note rami-note first-note second-note limit-note question-note] :open-holders {left "on" right "on" board "on"} :aliases {salma.id #("salma") fia.id #("fia") rami.id #("rami") marker.id #("stool marker")} :answers {"accounts" accounts "view" current-view "plan" plan-answer "where is stool seat" (fn [w] (at-item w seat))} :village v))
(defclass StoolViews [base]
 (defn here? [self id]
  (if (and (= id model) (= (.get self.positions seat) right)) False (.here? (super) id))))
(setv story-type StoolViews entry-room road.id anchor-facts #("kingfisher-bird-hide-spare-stool" "kingfisher-bird-hide-spare-stool-location-marker" "kingfisher-bird-hide" "leat-road" "salma-saab" "fia-saab" "rami-saab"))
(setv common #("ask salma about the accounts" "ask fia about her view" "ask rami about his view" "visit the spare stool with salma" "go to kingfisher bird hide" "go to spare stool" "write fias account with fia" "write ramis account with rami" "set the model with salma" "check the left seat with salma" "check the right seat with salma" "compare the two views with rami" "discuss the account cards with salma"))
(setv walkthroughs {"finish-limits" (+ common #("choose the view limits with fia" "finish the view limits with fia")) "finish-question" (+ common #("choose the future question with rami" "finish the future question with rami"))})
(setv optional-walkthroughs {"finish-limits" (+ common #("ask fia about the stool marker" "ask rami about the first test" "ask salma about the earlier bird" "choose the view limits with fia" "finish the view limits with fia"))})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
