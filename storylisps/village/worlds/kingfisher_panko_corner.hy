"Panko's choice of resting place changes Niall's porch plan."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) panko (v.fact "kingfisher-panko") niall (v.one panko.id "owner")
 brush (v.fact "kingfisher-panko-brush") home (v.one panko.id "home") way (v.one home.id "street")
 mat-home (v.fact "kingfisher-29-kingfisher-way-doormat") zora (v.fact "zora-fay")
 zora-home (v.one zora.id "home") dock (v.one zora-home.id "street") zora-mat (v.fact "kingfisher-27-dock-end-doormat")
 bottle (v.fact "zora-fay-water-bottle") hat (v.fact "niall-price-rain-hat")
 box "panko-rest-box" cloth "panko-rest-cloth" card "panko-rest-card" board "panko-rest-board" seat "panko-rest-seat")
(assert (= (get panko.fields "species") "cat"))
(assert (= (brush.one "owner") niall.id))
(assert (= (brush.one "used-with") panko.id))
(assert (brush.allowed? "shift" niall.id))
(assert (not (brush.allowed? "take" zora.id)))
(assert (= (v.initial-placement brush.id) #(home.id "hook")))
(assert (in zora.id (niall.targets "neighbor")))
(assert (= (mat-home.one "owner") home.id))
(assert (= (zora-mat.one "owner") zora-home.id))
(assert (= (bottle.one "owner") zora.id))
(assert (= (hat.one "owner") niall.id))
(assert (in dock.id (way.targets "joins")))

(defn place-answer [w]
 (cond (in "box-by-door" w.story) "Panko rests in the open box to the side of Niall's doorway; the doormat and path stay clear."
       (in "move-the-work" w.story) "Panko keeps the chosen patch while Niall and Zora move their paper work to the street-side seat."
       (in "wait-for-panko" w.story) "Niall waits with the work packed away until Panko chooses to leave the doorway."
       True "Niall is still testing where Panko will settle."))
(defn cat-answer [w]
 (cond (in "box-by-door" w.story) "Panko is in the box beside the doorway, with a clear way out."
       (in "move-the-work" w.story) "Panko is at the sunny patch beside the doormat, away from the papers."
       (in "wait-for-panko" w.story) "Panko is at the doorway while Niall waits without moving the cat."
       True "Panko is near Niall while the resting places are tested."))
(defn brush-answer [w]
 (if (in "offer-brush" w.story) "Niall offered Panko's own brush; Panko approached, then left after a short brush. Niall stopped when the cat moved away." "Niall has not yet offered the brush."))
(setv story-type
 (connected-story "Panko Chooses the Corner" way.id
  (str "Niall is sorting copies on a small board outside his home when Panko sits squarely in the middle. The cat is warm in the sun and has no interest in a paper that Niall slides closer. Zora has come from Dock End to look at the copies with him. ‘I could lift Panko away,’ Niall says, ‘but I would rather find out whether another place is inviting.’ Zora points to the public path and asks where the board can go without blocking anyone.")
  "Help Niall offer Panko a choice of resting places and decide where the paper work can happen."
  {"box-by-door" #("a-box-with-a-way-out" "Panko steps into the open box, turns once, and settles. Niall and Zora use the board at the side. The cat can leave without passing through their work, and the doorway remains clear.")
   "move-the-work" #("the-sunny-patch-stays" "Panko stretches on the chosen patch while Niall and Zora carry the board to the seat. Zora reads the first copy aloud. They can work without needing the cat to give up a comfortable place.")
   "wait-for-panko" #("the-work-can-wait" "Niall closes the folder and sits nearby. Panko watches him for a moment and then closes both eyes. Zora says the copies will be just as useful when the cat decides to move.")}
  #((Beat "ask-niall" "ask-about-panko" niall.id
     (+ "‘Panko is " (str (get panko.fields "age")) ",’ Niall says. ‘Usually shy when there is a lot going on, but very sure about a sunny piece of paper.’ Zora stays at a distance and lets Panko look at her. The cat lifts its head, watches, and settles again. Niall does not assume the cat wants to be picked up. He asks you to watch the path while he finds another surface for the copies.")
     "Niall notices Panko's choice of the sunny papers and avoids forcing the cat to move." :pattern "ask ?thing about panko")
    (Beat "watch-panko" "observe-panko" panko.id
     (+ "Panko's " (panko.attribute "coat" "spring-morning") " coat is warm in the sun. The cat presses one paw on a paper corner when the breeze lifts it. Niall stops trying to slide the page out. ‘That is the part I need to copy,’ he says. ‘But the paw is telling me this is a good place to sit.’ Zora offers to wait while he moves the rest of the papers to a closed folder.")
     "Panko holds a paper corner with a paw; Niall protects the other pages without pulling that one away." :after #("ask-niall") :pattern "observe ?thing")
    (Beat "check-door" "check-door-mat" mat-home.id
     "The doormat belongs at Niall's home. It is not a work surface and cannot be shifted by Zora. You walk past with an empty folder while Niall marks the edge of the public path with a separate card. The door opens fully when the board is to one side, but not when the board lies across the mat. Panko stays at the paper corner. Niall agrees to keep both the mat and the route to the door clear."
     "Niall keeps the home doormat and the doorway clear while protecting the papers." :after #("watch-panko") :reveal #(#(card way.id) #(board way.id)) :pattern "check the doorway by ?thing")
    (Beat "ask-zora" "ask-about-space" zora.id
     "Zora says she has a short break before her next drive. ‘We can read at the seat by the street, or I can come back another time. Please don't move Panko just because I am here.’ She points along the route to her own door. A person with a bag needs to pass without stepping around a spread of paper. Niall folds the empty part of the board and agrees that any work space must leave the path open."
     "Zora offers a nearby work place or a later visit and asks Niall not to move Panko for her sake." :after #("check-door") :pattern "ask ?thing about space")
    (Beat "offer-brush" "offer-the-brush" niall.id
     (+ "Niall brings Panko's " (brush.attribute "hue" "spring-morning") " brush from its hook at home. It belongs to him and is used with Panko; he keeps it in his own hand. He holds it low and waits. Panko approaches, rubs against the brush twice, and steps away. Niall stops immediately. ‘That was an offer, not a way to make the cat go somewhere,’ he says. The papers remain closed while Panko looks back at the sunny patch.")
     "Niall offers Panko's own brush and stops as soon as the cat moves away." :after #("ask-zora") :reveal #(#(brush.id way.id)) :pattern "offer the brush with ?thing")
    (Beat "make-box" "prepare-open-box" niall.id
     "Niall puts a low open box to the side of the doorway, with its opening toward the clear floor. You place a folded cloth inside only after he checks it. Panko can see the box but does not have to enter it. Zora stands back rather than calling the cat. Niall checks that the box does not touch the doormat or block the way in. ‘If Panko ignores it, we choose another plan,’ he says."
     "Niall offers an open box beside the doorway, without blocking the mat or forcing Panko inside." :after #("offer-brush") :reveal #(#(box way.id) #(cloth box)) :pattern "prepare an open box with ?thing")
    (Beat "test-box" "watch-box-choice" panko.id
     "Panko walks to the box, sniffs its edge, and puts one paw inside. The cat steps back when a passerby approaches, then returns after the path is quiet. Niall leaves the opening clear and does not close the box. Panko turns inside once, sits for a moment, and comes back out. ‘That's useful,’ Zora says. ‘The box is a choice, not a place to shut the cat while we work.’"
     "Panko briefly enters and leaves the open box; the opening remains clear." :after #("make-box") :pattern "watch the box choice with ?thing")
    (Beat "check-zora-door" "check-neighbor-mat" zora-mat.id
     "At Zora's door on Dock End, the doormat belongs to her home and stays in place. Zora shows you how much room she needs to set down her bag and open the door. Niall's board would cover that space, so they do not move the work there. ‘We can use the seat on the street side instead,’ she says. You walk back along the connected streets, keeping the folder closed as people pass."
     "Zora's doormat and door need clear space; her doorstep is not a place to spread the papers." :after #("test-box") :pattern "check the neighbor door by ?thing")
    (Beat "test-seat" "test-street-seat" zora.id
     "Zora sits at the side seat while you set the closed board beside her. There is room for the two copies if one stays in the folder until it is needed. Niall walks past carrying his rain hat and checks that he does not have to step into the road. Zora reads one copy aloud, then closes it before opening the next. ‘We can work in a smaller space if we take turns with the pages,’ she says."
     "The side seat fits the work if the pages are opened one at a time and the path stays clear." :after #("test-box") :reveal #(#(seat way.id)) :pattern "test the street seat with ?thing")
    (Beat "ask-water" "ask-about-water" zora.id
     (+ "Zora's " (bottle.attribute "hue" "spring-morning") " water bottle belongs to her; Niall asks before moving it from the seat. She picks it up herself and leaves room for the folder. Niall checks that Panko has water at home and does not offer the cat Zora's bottle. ‘It is easy to make a new problem while solving the first one,’ Zora says. They agree that a clear seat is not an invitation to use someone else's things.")
     "Zora keeps control of her own bottle; the cat's water remains at home." :after #("test-seat") :pattern "ask ?thing about the water bottle")
    (Beat "test-wait" "try-waiting" niall.id
     "Niall closes the folder and sits where Panko can see him without being surrounded. Zora waits beside the seat. A few people pass; Panko lifts its head, then settles again on the sunny patch. After a quiet moment the cat stretches but does not leave. ‘Waiting may take longer than Zora's break,’ Niall says. Zora replies, ‘Then I can come back. The copies don't need an answer this minute.’"
     "A quiet wait leaves Panko free to stay; Zora can return if her break ends first." :after #("test-box") :pattern "try waiting with ?thing")
    (Beat "discuss-plan" "discuss-the-corner" niall.id
     "You review what happened: Panko tried the open box but came out, the papers fit at the side seat one at a time, and a quiet wait did not make the cat move. Niall says none of these is a command to Panko. ‘We can offer the box again, move our work, or put the papers away and wait.’ Zora says she will follow his choice and leave whenever her break ends, rather than make Panko's comfort into a deadline."
     "Niall can offer the box, move the work to the seat, or wait with the work packed away." :after #("test-box") :pattern "discuss the corner with ?thing")
    (Beat "box-by-door" "offer-box-again" niall.id
     "Niall leaves the open box to the side of the door with its folded cloth inside. He removes his hands and waits. Panko sniffs the edge, steps in, turns, and settles with the opening still clear. Only then does Niall collect the paper that had been under the cat's paw. Zora helps move the board beside the seat, leaving the home doormat and public path clear. If Panko leaves the box, Niall will let the cat choose another place."
     "Panko voluntarily settles in the open box; Niall moves the papers without blocking the path." :after #("discuss-plan") :group "corner-plan" :reveal #(#(panko.id box) #(board seat) #(niall.id way.id)) :pattern "offer the box again with ?thing")
    (Beat "move-the-work" "move-paper-work" zora.id
     "Panko returns to the sunny patch beside the doormat. Niall leaves the cat there and places the closed folder on the side seat. Zora opens one copy at a time, keeping her own water bottle in her hand. Niall checks that the doorway and path remain open, then joins her. They can finish the comparison without moving Panko or using Zora's doorstep."
     "Niall and Zora move the work to the side seat while Panko keeps the sunny patch." :after #("discuss-plan" "test-seat") :group "corner-plan" :reveal #(#(panko.id way.id) #(board seat) #(zora.id way.id)) :pattern "move the paper work with ?thing")
    (Beat "wait-for-panko" "put-work-away" niall.id
     "Niall puts the copies back in their folder and brings the board inside, leaving Panko at the doorway. Zora checks her time and agrees to return after her next drive. The open box remains at the side for Panko to use or ignore. Niall sits nearby without calling the cat. The work will wait; the cat does not have to leave a comfortable place on a visitor's schedule."
     "Niall puts the work away and waits while Panko stays at the doorway." :after #("discuss-plan" "test-wait") :group "corner-plan" :reveal #(#(board home.id) #(panko.id way.id) #(niall.id way.id)) :pattern "put the work away with ?thing"))
  :rooms [way.id home.id dock.id zora-home.id] :closed [home.id zora-home.id] :cast {niall.id way.id panko.id way.id zora.id way.id}
  :props {brush.id None mat-home.id way.id zora-mat.id dock.id bottle.id zora.id hat.id None box None cloth None card None board None seat way.id}
  :local {box (Entity "feature" "the open resting box" #("box") "A low box with an open way in and out.") cloth (Entity "item" "the folded resting cloth" #("cloth") "A folded cloth inside the box.") card (Entity "item" "the path card" #("path card") "A separate card marks the edge of the path.") board (Entity "item" "the paper board" #("board") "A board for Niall's copies, kept off the doormat.") seat (Entity "feature" "the street side seat" #("seat") "A place for one page at a time, clear of the path.")}
  :fixtures [brush.id mat-home.id zora-mat.id bottle.id hat.id cloth card board] :open-holders {box "in" seat "on"}
  :aliases {niall.id #("niall") panko.id #("panko") zora.id #("zora") brush.id #("panko brush") mat-home.id #("niall doormat") zora-mat.id #("zora doormat") bottle.id #("water bottle")}
  :answers {"where is the work" place-answer "where is panko" cat-answer "what happened with the brush" brush-answer "where is the paper board" (fn [w] (at-item w board)) "where is panko's brush" (fn [w] (at-item w brush.id))}
  :village v))
(setv entry-room way.id anchor-facts #("kingfisher-panko" "kingfisher-panko-brush" "niall-price" "kingfisher-29-kingfisher-way-doormat" "zora-fay" "kingfisher-27-dock-end-doormat" "zora-fay-water-bottle" "niall-price-rain-hat"))
(setv walkthroughs {"box-by-door" #("Ask Niall Price about panko." "Observe Panko." "Check the doorway by 29 Kingfisher Way doormat." "Ask Zora Fay about space." "Offer the brush with Niall Price." "Prepare an open box with Niall Price." "Watch the box choice with Panko." "Discuss the corner with Niall Price." "Offer the box again with Niall Price.")
 "move-the-work" #("Ask Niall Price about panko." "Observe Panko." "Check the doorway by 29 Kingfisher Way doormat." "Ask Zora Fay about space." "Offer the brush with Niall Price." "Prepare an open box with Niall Price." "Watch the box choice with Panko." "Discuss the corner with Niall Price." "Test the street seat with Zora Fay." "Move the paper work with Zora Fay.")
 "wait-for-panko" #("Ask Niall Price about panko." "Observe Panko." "Check the doorway by 29 Kingfisher Way doormat." "Ask Zora Fay about space." "Offer the brush with Niall Price." "Prepare an open box with Niall Price." "Watch the box choice with Panko." "Discuss the corner with Niall Price." "Try waiting with Niall Price." "Put the work away with Niall Price.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
