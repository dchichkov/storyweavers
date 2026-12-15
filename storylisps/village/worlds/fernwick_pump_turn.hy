"A pump loan and a practical test outside Fernwick Bike Shed."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) shed (v.fact "fernwick-bike-shed") hill (v.one shed.id "street")
 beth (v.one shed.id "stewards") ewan (v.fact "ewan-knox") sam (v.fact "sam-flint")
 shelf (v.fact "fernwick-bike-shed-pump-shelf") slip (v.fact "fernwick-bike-shed-pump-shelf-stock-slip")
 chain (v.fact "fernwick-bike-shed-chain-tray") scoop (v.fact "fernwick-bike-shed-chain-tray-sorting-scoop")
 rack (v.fact "fernwick-bike-shed-winter-rack") peg (v.fact "fernwick-bike-shed-winter-rack-rack-peg")
 board (v.fact "fernwick-bike-shed-kit-inventory-board")
 pump "shed-loan-pump" wheel "shed-practice-wheel" card "shed-loan-card" mat "shed-practice-mat" mark "shed-height-mark")
(assert (= (get shed.fields "access") "staff"))
(assert (shed.allowed? "manage" beth.id))
(assert (in sam.id (shed.targets "workers")))
(assert (in beth.id (ewan.targets "parent")))
(for [room [shelf chain rack]] (assert (= (room.one "building") shed.id)))
(for [item [slip scoop peg board]] (assert (= (item.one "owner") shed.id))
 (assert (item.allowed? "shift" beth.id)) (assert (not (item.allowed? "take" ewan.id))))
(assert (= (v.initial-placement slip.id) #(shelf.id "shelf")))
(assert (= (v.initial-placement board.id) #(shed.id "hook")))

(defn loan-answer [w]
 (cond (in "lend-pump" w.story) "Beth has lent the practice pump to Ewan until the agreed return; its loan card is with the shed's board."
       (in "return-pump" w.story) "Beth returned the practice pump to Pump Shelf after the lesson; Ewan has a paper guide to use later."
       (in "share-pump" w.story) "Beth keeps the pump at the shed for a shared lesson; Ewan and Sam take turns using it there."
       True "Beth has not yet decided how the practice pump will be used."))
(defn count-answer [w]
 (cond (in "lend-pump" w.story) (+ "The stock slip listed " (str (get slip.fields "count")) " items before the loan; Beth records one practice pump out separately.")
       (in "return-pump" w.story) "The practice pump is back on the shelf and the loan card is closed."
       (in "share-pump" w.story) "The practice pump remains at the shed for the shared lesson; no loan is recorded."
       True "The stock slip is still on Pump Shelf; Beth has not recorded a loan."))
(defn fit-answer [w]
 (if (in "test-height" w.story) "Ewan can hold the practice pump steady with one foot and reach its handle at the lower mark without leaning across the wheel." "Ewan has not yet tested the lower handle position."))
(setv story-type
 (connected-story "The Pump Between Turns" hill.id
  (+ "Ewan is outside " (get shed.fields "address") " with a practice wheel and a question. He wants to learn to use a pump without asking someone to hold it every time. Beth manages the bike shed, but its rooms are for staff. She can bring out a practice pump and decide whether it may be lent. Sam is finishing a job nearby and would like a turn too. Ewan says, ‘I don't mind sharing. I do mind starting again every time somebody takes it from my hands.’")
  "Help Beth test a pump with Ewan and Sam, then agree on a loan or a shared lesson."
  {"lend-pump" #("a-loan-with-a-return" "Ewan takes the pump by its handle and reads the return time back to Beth. Sam keeps the practice wheel at the shed. Ewan has a chance to practice at his own pace, and Beth knows when the pump is due back.")
   "return-pump" #("a-guide-for-later" "Beth returns the pump to its shelf. Ewan folds the guide into his pocket and points to the lower mark. He can remember the steps without needing to keep the tool today.")
   "share-pump" #("two-turns-at-the-shed" "Sam waits while Ewan finishes the full movement and sets the handle down. Ewan then passes the pump over. Neither has to interrupt a half-finished turn to make the sharing fair.")}
  #((Beat "ask-ewan" "ask-about-pump" ewan.id
     "‘I can push the handle,’ Ewan says. ‘When I try to hold the pump steady too, it moves and I have to start again.’ Sam offers to stand on the base. Ewan thanks him but says he wants to find a way to do that part himself. Beth asks them to test with a practice wheel outside, where she can watch and keep the staff door clear. ‘Then we can decide whether a loan is useful,’ she says."
     "Ewan wants a steady base he can manage himself, while Sam also wants a turn." :pattern "ask ?thing about the pump")
    (Beat "ask-beth" "ask-about-access" beth.id
     (+ "Beth points to the door of " shed.name ". ‘The shed is a staff workroom. Please wait here; I can bring out the pump and show you the record.’ She checks the inventory board on its hook and the stock slip at Pump Shelf. The slip lists " (str (get slip.fields "count")) " items. Beth says the number is a starting count, not permission to take one. Ewan waits outside while she brings a practice pump and wheel to the clear space.")
     "Beth checks the staff-only stock and brings out a practice pump herself." :after #("ask-ewan") :reveal #(#(pump hill.id) #(wheel hill.id) #(mat hill.id)) :pattern "ask ?thing about access")
    (Beat "check-stock" "ask-about-stock" beth.id
     (+ "Beth reads the " (slip.attribute "hue" "spring-morning") " stock slip from the shelf, then returns it to its place. ‘There are " (str (get slip.fields "count")) " listed. If this pump leaves, I'll put a separate loan card on the board; I won't change the starting list without saying why.’ Sam asks whether a practice session at the door needs a loan entry. ‘Not if the pump stays here and I am responsible for putting it back,’ Beth says.")
     "The stock list stays on Pump Shelf; a separate card records any loan." :after #("ask-beth") :pattern "ask ?thing about the stock")
    (Beat "check-base" "test-pump-base" pump
     "Ewan puts the pump on the mat and presses the handle. The base moves when he shifts his weight. Sam reaches for it, but Ewan asks him to wait. He places one foot on the broad part of the base and tries again. This time the pump stays still, although the handle is too high for him to pull without leaning. Beth asks whether the mat is clear of the door. You move its edge aside and leave space for staff to pass."
     "Ewan steadies the pump base with one foot but cannot yet reach the high handle comfortably." :after #("check-stock") :pattern "test the base of ?thing")
    (Beat "test-height" "test-handle-height" ewan.id
     "Beth sets a lower starting mark on a separate paper strip. Ewan puts his foot on the base, brings the handle to the mark, and tries a full push while standing beside the practice wheel. He can reach without leaning over it. Sam watches his foot rather than grabbing the pump. ‘Tell me when you want help,’ he says. Ewan completes the movement and says, ‘That was the first time it stayed where I put it.’"
     "The lower mark lets Ewan reach the handle while holding the base steady with his foot." :after #("check-base") :reveal #(#(mark hill.id)) :pattern "test the handle height with ?thing")
    (Beat "practice-turn" "practice-full-turn" ewan.id
     "Ewan asks to finish three slow movements before Sam tries. Sam agrees and counts quietly only when Ewan asks him to. On the second push the pump shifts; Ewan stops, puts his foot back on the base, and starts that movement again. Beth says stopping is the right way to keep control. After the third push Ewan lowers the handle and tells Sam, ‘Now you can have it.’ Sam waits for those words before taking a turn."
     "Ewan completes a full turn and signals before Sam takes the pump." :after #("test-height") :pattern "practice a full turn with ?thing")
    (Beat "ask-chain" "ask-about-chain-tray" beth.id
     (+ "Beth shows you the " (scoop.attribute "base" "spring-morning") " sorting scoop at Chain Tray from the doorway. The tray and scoop are for staff, and Ewan does not reach inside. Sam explains that the scoop helps keep small parts together while work is in progress. ‘The pump needs its own place too,’ Ewan says. Beth agrees: a tool left across the door would interrupt the next job even if its lesson was finished.")
     "Beth keeps the staff chain tray and scoop in place; the pump needs a clear storage place." :after #("practice-turn") :pattern "ask ?thing about the chain tray")
    (Beat "ask-rack" "ask-about-rack" beth.id
     "Beth points to the winter rack and its peg inside the shed. She may shift the peg, but explains that it belongs to the shed and marks an existing place. ‘We won't borrow a space without recording what we put there,’ she says. Sam looks at the outside mat. ‘A lesson can stay here while we are using it; after that the pump goes back to its shelf or out on an agreed loan.’ Beth leaves the peg where it belongs."
     "The rack peg stays in its staff place; the pump needs either a return or an agreed loan." :after #("practice-turn") :pattern "ask ?thing about the rack")
    (Beat "make-guide" "make-a-guide" ewan.id
     "Ewan draws a foot on the base and a line for the lower handle mark. Sam tries the steps from the drawing without being told. He puts his foot too near the edge, and Ewan adds a second line to show the broad part. Beth checks that the guide says to stop if the pump moves. ‘A drawing cannot hold it for you,’ she says, ‘but it can remind you what to check.’ Ewan folds the guide so the first step is on the outside."
     "Ewan makes a guide showing foot placement, handle height, and when to stop." :after #("practice-turn") :reveal #(#(card hill.id)) :pattern "make a guide with ?thing")
    (Beat "discuss-loan" "discuss-the-options" beth.id
     "Beth asks whether Ewan wants to borrow the pump, return it and keep his guide, or share another lesson at the shed. Ewan says a loan would let him practice without hurrying, but he can also wait if someone else needs it. Sam says a shared lesson would give him a turn too, provided each person finishes before passing the handle. Beth points to the board. ‘If the pump goes out, I need a name and a return time. Otherwise I am putting it back when we finish.’"
     "Beth offers an explicit timed loan, a return with a guide, or a shared lesson at the shed." :after #("practice-turn") :pattern "discuss the options with ?thing")
    (Beat "agree-return" "agree-on-return-time" beth.id
     "Ewan asks to take the practice pump home until tomorrow afternoon. Beth checks the board and says that time is free. She writes his name, the pump, and the return time on a separate loan card. Ewan reads it back. ‘If I cannot bring it then, I'll tell you before the time,’ he says. Beth agrees and leaves the stock slip unchanged. The card will stay with the inventory board while the pump is out."
     "Beth agrees to lend the pump to Ewan until tomorrow afternoon and records the loan separately." :after #("discuss-loan") :reveal #(#(card hill.id)) :pattern "agree on a return time with ?thing")
    (Beat "try-sam" "practice-sharing" sam.id
     "Sam puts one foot on the base and asks Ewan to say when his turn is finished. Ewan completes a movement, lowers the handle, and passes it to him. Sam does three movements, then returns the handle to the low position before passing it back. Beth points to the clear door: ‘That is a lesson that can stay here without blocking anyone.’ The two agree that waiting for a complete movement is part of the turn."
     "Sam and Ewan practice complete turns without interrupting each other." :after #("discuss-loan") :pattern "practice sharing with ?thing")
    (Beat "lend-pump" "accept-pump-loan" beth.id
     "Beth hands the practice pump to Ewan and puts the loan card with the inventory board inside. Ewan carries the pump by its handle rather than dragging it through the doorway. He repeats tomorrow afternoon as the return time. Sam stays with the practice wheel and asks Ewan to show him the guide when the pump comes back. Beth keeps the stock slip on Pump Shelf so the next worker can see the starting count and the separate loan."
     "Beth lends Ewan the pump until tomorrow afternoon and records the loan with the board." :after #("agree-return") :group "pump-plan" :reveal #(#(pump ewan.id) #(card board.id)) :pattern "accept the pump loan from ?thing")
    (Beat "return-pump" "return-practice-pump" beth.id
     "Ewan decides he would rather try again with Beth present. He gives her the pump and keeps the folded guide. Beth checks the handle and base, carries the pump through the staff door, and returns it to Pump Shelf. She closes the unused loan card and leaves the stock list where it was. Ewan points to the foot in his drawing and tells Sam what helped. No one has to remember a return time because the tool is already back."
     "Beth returns the pump to Pump Shelf; Ewan keeps his guide." :after #("discuss-loan" "make-guide") :group "pump-plan" :reveal #(#(pump shelf.id) #(card ewan.id)) :pattern "return the practice pump to ?thing")
    (Beat "share-pump" "set-shared-lesson" sam.id
     "Ewan and Sam set the practice wheel on the mat outside the staff door. Ewan takes one full turn while Sam watches the base. He lowers the handle and says ‘your turn’ before passing it. Sam completes his movements, then returns it to Ewan. Beth remains responsible for the pump and will put it back when the lesson ends. The door and the chain tray remain clear for the shed's work."
     "Ewan and Sam share complete turns outside; Beth keeps responsibility for returning the pump." :after #("discuss-loan" "try-sam") :group "pump-plan" :reveal #(#(pump hill.id) #(wheel hill.id)) :pattern "set a shared lesson with ?thing"))
  :rooms [hill.id shed.id shelf.id chain.id rack.id] :closed [shed.id shelf.id chain.id rack.id]
  :cast {beth.id hill.id ewan.id hill.id sam.id hill.id}
  :props {slip.id None scoop.id None peg.id None board.id None pump None wheel None card None mat None mark None}
  :local {pump (Entity "item" "the practice pump" #("pump") "Beth brought this pump outside and controls any loan.") wheel (Entity "feature" "the practice wheel" #("wheel") "A wheel for learning the pump movement.") card (Entity "item" "the practice card" #("card") "A separate card for a guide or an agreed loan.") mat (Entity "feature" "the practice mat" #("mat") "The mat stays clear of the staff doorway.") mark (Entity "feature" "the lower handle mark" #("mark") "A paper mark for a comfortable starting height.")}
  :fixtures [slip.id scoop.id peg.id board.id pump card]
  :aliases {beth.id #("beth") ewan.id #("ewan") sam.id #("sam") slip.id #("stock slip") scoop.id #("sorting scoop") peg.id #("rack peg") board.id #("inventory board")}
  :answers {"what happened to the pump" loan-answer "what does the stock record show" count-answer "what height worked" fit-answer "where is the practice pump" (fn [w] (at-item w pump)) "where is the stock slip" (fn [w] (at-item w slip.id))}
  :village v))
(setv entry-room hill.id anchor-facts #("fernwick-bike-shed" "fernwick-bike-shed-pump-shelf-stock-slip" "fernwick-bike-shed-chain-tray-sorting-scoop" "fernwick-bike-shed-winter-rack-rack-peg" "fernwick-bike-shed-kit-inventory-board" "beth-knox" "ewan-knox" "sam-flint"))
(setv walkthroughs {"lend-pump" #("Ask Ewan Knox about the pump." "Ask Beth Knox about access." "Ask Beth Knox about the stock." "Test the base of the practice pump." "Test the handle height with Ewan Knox." "Practice a full turn with Ewan Knox." "Discuss the options with Beth Knox." "Agree on a return time with Beth Knox." "Accept the pump loan from Beth Knox.")
 "return-pump" #("Ask Ewan Knox about the pump." "Ask Beth Knox about access." "Ask Beth Knox about the stock." "Test the base of the practice pump." "Test the handle height with Ewan Knox." "Practice a full turn with Ewan Knox." "Discuss the options with Beth Knox." "Make a guide with Ewan Knox." "Return the practice pump to Beth Knox.")
 "share-pump" #("Ask Ewan Knox about the pump." "Ask Beth Knox about access." "Ask Beth Knox about the stock." "Test the base of the practice pump." "Test the handle height with Ewan Knox." "Practice a full turn with Ewan Knox." "Discuss the options with Beth Knox." "Practice sharing with Sam Flint." "Set a shared lesson with Sam Flint.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
