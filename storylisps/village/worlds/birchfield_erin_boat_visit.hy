"Erin and Mae choose who travels in a small boat story."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv v (Village) boat (v.fact "erin-cole-toy-boat") erin (v.one boat.id "owner") home (v.one boat.id "kept-at") road (v.one home.id "street") mae (v.one erin.id "parent") danny (v.fact "danny-bell") pavilion (v.fact "kite-field-pavilion") table "erin-boat-story-table" home-place "erin-boat-home-place" guest-place "erin-boat-guest-place" boat-start "erin-boat-start" visitor-piece "erin-boat-visitor-piece" visitor-start "erin-boat-visitor-start" turn-card "erin-boat-turn-card" practice "erin-boat-practice-piece" note "erin-boat-story-note")
(assert (= (get home.fields "access") "family"))
(assert (= (get pavilion.fields "access") "public"))
(assert (= (boat.one "owner") erin.id))
(assert (boat.allowed? "shift" erin.id))
(assert (in erin.id (mae.targets "child")))
(assert (pavilion.allowed? "manage" danny.id))
(setv entry-room road.id anchor-facts #("erin-cole-toy-boat" "erin-cole" "mae-cole" "birchfield-23-kite-rise" "kite-rise" "kite-field-pavilion" "danny-bell"))
(defn boat-place [w] (at-item w boat.id))
(defn rule-answer [w] (cond (in "choose-boat" w.story) "Erin and Mae agreed that Erin's boat will visit the guest place." (in "choose-guest" w.story) "Erin and Mae agreed that the guest piece will visit the boat at home." (in "plans" w.story) "Erin and Mae are choosing whether the boat or the guest will travel." True "Erin and Mae have not yet agreed who will travel."))
(defn turn-answer [w] (cond (in "boat-play" w.story) "Erin moved her boat to the guest place; the guest piece stayed there." (in "guest-play" w.story) "Mae moved the guest piece to the boat's home place; Erin's boat stayed there." (in "write-boat" w.story) "Erin wrote BOAT on the turn card; the boat has not yet made the visit." (in "write-guest" w.story) "Erin wrote GUEST on the turn card; the guest piece has not yet made the visit." (in "choose-boat" w.story) "Erin chose the boat's visit; the turn card is still blank and the boat has not yet moved." (in "choose-guest" w.story) "Erin chose the visit by the guest; the turn card is still blank and neither piece has moved." True "No story visit has been chosen or played."))
(defn practice-answer [w] (cond (in "practice-done" w.story) "Danny moved the separate practice piece between the two places and returned it; Erin's boat was not moved during that check." (in "practice-move" w.story) "Danny's separate practice piece is at the guest place; it has not yet been returned." True "The separate practice piece has not yet made its check."))
(setv story-type (connected-story "Who Visits the Boat?" road.id
 "Erin wants her toy boat in a story with Mae. She imagines the boat making a visit; Mae suggests a visitor could come to the boat instead. At a public table Danny helps them try the two places with a separate practice piece. Erin decides which visit to play, and Mae agrees before either story piece moves."
 "Check the two places, agree who visits, and play the chosen turn."
 {"boat-end" #("boat-visits-guest" "Erin moves her boat to the guest place.") "guest-end" #("guest-visits-boat" "Mae moves the guest piece to Erin's boat.")}
 #((Beat "ask-erin" "ask-erin" erin.id
 "On Kite Rise, Erin holds her own toy boat. 'It can go to a visit,' she says, and points across the street. She wants to tell a little story with Mae, but has not decided where the boat will start. Erin's family home is private; she brought the boat outside herself."
 "Erin wants her boat to take part in a visit story." :pattern "ask ?thing about the boat")
 (Beat "ask-mae" "ask-mae" mae.id
 "Mae says she likes Erin's idea. 'A visitor could also come to the boat,' she suggests. 'Then we could keep the boat at home while someone else travels.' Erin says both sound possible, but she wants to choose what happens to her own boat. Mae agrees to ask before moving it."
 "Mae offered a second way to tell the visit story." :after #("ask-erin") :pattern "ask ?thing about the visit")
 (Beat "ask-danny" "ask-danny" danny.id
 "Danny manages the public Kite Field Pavilion. He offers a clear table for Erin's small story and a separate paper piece for checking the places. 'We can keep the public path clear,' he says. 'The practice piece is not Erin's boat and will not decide which story she chooses.'"
 "Danny offered a public table and a separate practice piece." :after #("ask-mae") :pattern "ask ?thing about a table")
 (Beat "visit" "visit" danny.id
 "Danny invites Erin, Mae and you to the public pavilion table. Erin keeps her boat; Mae carries a separate guest piece. The family home is not part of the invitation. Danny says he can show a way between two paper places before they play."
 "The group went to the public pavilion." :after #("ask-danny") :reveal #(#(erin.id pavilion.id) #(mae.id pavilion.id) #(danny.id pavilion.id)) :pattern "visit the pavilion with ?thing")
 (Beat "set-out" "set-out" mae.id
 "Mae sets a table inside the public pavilion with two separate paper places: home and guest. Erin places her boat at home; Mae puts the guest piece at the guest place. Danny sets a separate practice piece beside them and a blank turn card on the table. Neither story visit has happened."
 "Erin and Mae set their story pieces at separate places." :after #("visit") :reveal #(#(table pavilion.id) #(home-place table) #(guest-place table) #(boat-start home-place) #(visitor-start guest-place) #(boat.id boat-start) #(visitor-piece visitor-start) #(practice table) #(turn-card table)) :pattern "set out the story places with ?thing")
 (Beat "check-places" "check-places" erin.id
 "Erin points to her boat at home and Mae's guest piece at the guest place. Danny asks whether the blank turn card is a story move. Erin says no: it will say who travels after she chooses. The boat stays where Erin put it and the guest piece stays with Mae's place."
 "Erin checked the two starting places and the blank card." :after #("set-out") :pattern "check the story places with ?thing")
 (Beat "practice-move" "practice-move" danny.id
 "Danny puts the separate practice piece at the home place, then moves it to the guest place. He leaves it there for the group to inspect. Erin's boat is still at its own home place and Mae's guest piece remains at the guest place; this is not their chosen turn."
 "Danny moved the separate practice piece to the guest place." :after #("check-places") :reveal #(#(practice guest-place)) :pattern "move the practice piece with ?thing")
 (Beat "practice-done" "practice-done" danny.id
 "Danny returns his practice piece to the table. Erin says she saw how one thing could move between the places. Mae points out that the other story could move the guest instead. Neither suggestion changes the boat's position or decides the rule."
 "Danny returned the practice piece after the check." :after #("practice-move") :reveal #(#(practice table)) :pattern "return the practice piece with ?thing")
 (Beat "plans" "plans" mae.id
 "Mae asks Erin what the visit should mean. If Erin moves the boat to the guest, Mae can welcome it there. If Mae moves the guest to the boat, Erin can welcome the guest at home. Both use the same two places but make a different thing travel. Erin says she will choose; Mae agrees to play the chosen part."
 "Erin and Mae compared the boat's visit with the visit by the guest." :after #("practice-done") :pattern "discuss the two visits with ?thing")
 (Beat "choose-boat" "choose-boat" erin.id
 "Erin chooses the boat's visit. 'My boat goes to you,' she tells Mae. Mae agrees to keep the guest at its place and welcome the boat. The card is still blank and the boat remains at home; a decision is not the move itself."
 "Erin chose the boat's visit and Mae agreed." :after #("plans") :group "choice" :pattern "choose the boats visit with ?thing")
 (Beat "write-boat" "write-boat" erin.id
 "Erin writes BOAT on the separate turn card and leaves it on the table. Mae reads the word and confirms that the boat is the thing that will travel. The boat is still at home until Erin moves it; writing is not the visit."
 "Erin wrote BOAT on the turn card." :after #("choose-boat") :pattern "write boat on the card with ?thing")
 (Beat "boat-play" "boat-play" erin.id
 "Erin moves her own toy boat from home to the guest place. Mae keeps the guest piece there and says, 'Welcome, boat.' Erin laughs and points to the BOAT card. The visitor can see both pieces at the guest place; the boat was moved by its owner."
 "Erin moved the boat to Mae's guest." :after #("write-boat") :reveal #(#(boat.id guest-place)) :pattern "move the boat to the guest with ?thing")
 (Beat "boat-end" "boat-end" mae.id
 "Mae and Erin look at the guest place together. Erin's boat and Mae's guest piece are there, and the turn card says BOAT. Mae thanks Erin for saying which part she wanted. Danny leaves the separate practice piece on the table for the next visit."
 "The boat's visit is complete at the guest place." :after #("boat-play") :reveal #(#(note table)) :pattern "finish the boats visit with ?thing")
 (Beat "choose-guest" "choose-guest" erin.id
 "Erin chooses the visit by the guest. 'You come to my boat,' she tells Mae. Mae agrees to move only her separate guest piece and to leave Erin's boat at home. The turn card is still blank and neither piece has moved."
 "Erin chose the visit by the guest and Mae agreed." :after #("plans") :group "choice" :pattern "choose the guests visit with ?thing")
 (Beat "write-guest" "write-guest" erin.id
 "Erin writes GUEST on the separate turn card and leaves it on the table. Mae reads the word and confirms that her guest piece will travel. The guest piece remains at its starting place until Mae moves it; writing is not the visit."
 "Erin wrote GUEST on the turn card." :after #("choose-guest") :pattern "write guest on the card with ?thing")
 (Beat "guest-play" "guest-play" mae.id
 "Mae moves her guest piece from the guest place to the boat's home place. Erin keeps her own boat there and says, 'Welcome to my boat.' The visitor can see both pieces at home. Mae did not move Erin's boat; the GUEST card records which piece moved."
 "Mae moved the guest piece to Erin's boat." :after #("write-guest") :reveal #(#(visitor-piece home-place)) :pattern "move the guest to the boat with ?thing")
 (Beat "guest-end" "guest-end" erin.id
 "Erin and Mae look at the home place together. Erin's boat and Mae's guest piece are there, and the turn card says GUEST. Erin thanks Mae for coming to the boat. Danny leaves his separate practice piece on the table for the next visit."
 "The visit by the guest is complete at the boat's home place." :after #("guest-play") :reveal #(#(note table)) :pattern "finish the guests visit with ?thing")
 (Beat "detail-boat" "detail-boat" erin.id "Erin says the toy boat is hers. She placed it at home and has not lent it. Mae may move her own guest piece, but needs Erin's agreement before moving the boat." "Erin explained control of her boat." :after #("set-out") :pattern "ask ?thing who moves the boat")
 (Beat "detail-practice" "detail-practice" danny.id "Danny says his separate practice piece moved from home to guest and returned to the table. Erin's boat did not move during that check. A practice move is not a choice for the story." "Danny explained the separate check." :after #("practice-done") :pattern "ask ?thing about the practice piece")
 (Beat "detail-home" "detail-home" erin.id "Erin says the paper home is where she put her boat. If the guest visits, the boat can stay there. If the boat visits, it goes to the guest place after she chooses." "Erin explained the home place." :after #("practice-done") :pattern "ask ?thing about the home place")
 (Beat "detail-guest" "detail-guest" mae.id "Mae says the guest piece is separate from Erin's boat. She can move it to the home place if Erin chooses that story, or leave it at the guest place to welcome the boat." "Mae explained the guest piece." :after #("practice-done") :pattern "ask ?thing about the guest piece")
 (Beat "detail-choice" "detail-choice" erin.id "Erin says the two stories use the same places but a different thing travels. She wants to choose the move for her own boat and tell Mae before the turn begins." "Erin compared the two visits." :after #("plans") :pattern "ask ?thing what the choice changes")
 (Beat "detail-card" "detail-card" mae.id "Mae says the turn card is separate from both story pieces. It can name the thing that will travel, but writing on it does not itself move a piece." "Mae explained the turn card." :after #("plans") :pattern "ask ?thing about the turn card")
 ) :rooms [road.id pavilion.id home.id] :closed [home.id] :cast {erin.id road.id mae.id road.id danny.id road.id} :props {boat.id erin.id table None home-place None guest-place None boat-start None visitor-piece None visitor-start None turn-card None practice None note None}
 :local {table (Entity "feature" "the public story table" #("table") "A table at the public pavilion.") home-place (Entity "feature" "the home place" #("home place") "The paper place Erin chose for the boat's start.") guest-place (Entity "feature" "the guest place" #("guest place") "The paper place where Mae's guest begins.") boat-start (Entity "feature" "the boat start" #("boat start") "The place where Erin set her boat.") visitor-start (Entity "feature" "the guest start" #("guest start") "The place where Mae set her guest piece.") visitor-piece (Entity "feature" "Mae's guest piece" #("guest piece") "A separate piece for Mae's guest.") turn-card (Entity "feature" "the turn card" #("turn card" "card") "A separate card for the chosen moving piece.") practice (Entity "feature" "the practice piece" #("practice piece") "Danny's separate paper practice piece.") note (Entity "feature" "the story note" #("story note") "A note of the chosen visit.")}
 :fixtures [boat.id table home-place guest-place boat-start visitor-piece visitor-start turn-card practice note] :open-holders {table "on" home-place "on" guest-place "on" boat-start "on" visitor-start "on"} :aliases {erin.id #("erin") mae.id #("mae") danny.id #("danny") boat.id #("toy boat" "boat")}
 :answers {"where is erins boat" boat-place "what did erin and mae agree" rule-answer "what happened in the story turn" turn-answer "what did the practice show" practice-answer "where is the guest piece" (fn [w] (at-item w visitor-piece)) "where is the turn card" (fn [w] (at-item w turn-card))} :village v))
(defclass ErinBoatVisit [story-type]
 (defn play-beat [self beat]
  (cond
   (= beat.id "detail-boat") (.play-beat (super) (beat._replace :reply (+ "Erin says the boat is hers and she has not lent it. " (boat-place self))))
   (= beat.id "detail-home") (.play-beat (super) (beat._replace :reply (+ "Erin says home is where her boat began. " (turn-answer self))))
   (= beat.id "detail-guest") (.play-beat (super) (beat._replace :reply (+ "Mae says the guest piece is separate from Erin's boat. " (turn-answer self))))
   (= beat.id "detail-choice") (.play-beat (super) (beat._replace :reply (+ (rule-answer self) " " (turn-answer self))))
   (= beat.id "detail-card") (.play-beat (super) (beat._replace :reply (+ "Mae says writing a card does not itself move a piece. " (turn-answer self))))
   True (.play-beat (super) beat)))
 (defn description [self item] (cond (= item boat.id) (+ "Erin's own toy boat. " (boat-place self)) (= item turn-card) (cond (in "write-boat" self.story) "The turn card says BOAT." (in "write-guest" self.story) "The turn card says GUEST." True "The turn card is blank.") (= item note) (turn-answer self) True (.description (super) item))))
(setv story-type ErinBoatVisit)
(setv walkthroughs {"boat-end" #("ask erin about the boat" "ask mae about the visit" "ask danny about a table" "visit the pavilion with danny" "go to kite field pavilion" "set out the story places with mae" "check the story places with erin" "move the practice piece with danny" "return the practice piece with danny" "discuss the two visits with mae" "choose the boats visit with erin" "write boat on the card with erin" "move the boat to the guest with erin" "finish the boats visit with mae") "guest-end" #("ask erin about the boat" "ask mae about the visit" "ask danny about a table" "visit the pavilion with danny" "go to kite field pavilion" "set out the story places with mae" "check the story places with erin" "move the practice piece with danny" "return the practice piece with danny" "discuss the two visits with mae" "choose the guests visit with erin" "write guest on the card with erin" "move the guest to the boat with mae" "finish the guests visit with erin")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
