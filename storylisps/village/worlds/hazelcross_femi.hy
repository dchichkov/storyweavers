"Femi and Deniz choose how to show a paper door."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item play-connected])
(setv village (Village) femi (village.fact "femi-blake") deniz (village.fact "deniz-lowe")
      oded (village.fact "oded-lowe") shop (village.fact "hazel-stage-store") step (village.fact "hazel-stage-store-loading-step")
      mat (village.fact "hazel-stage-store-loading-step-grip-mat") street (village.one shop.id "street")
      door "femi-paper-door" board "femi-door-board" fold "femi-door-fold" card "femi-door-card")
(assert (= (get femi.fields "role") "carpenter"))
(assert (shop.allowed? "manage" femi.id))
(assert (in deniz.id (shop.targets "workers")))
(assert (= (get shop.fields "access") "staff"))
(assert (= (get step.fields "access") "public"))
(assert (= (mat.one "owner") shop.id))
(assert (in deniz.id (oded.targets "parent")))
(setv entry-room street.id anchor-facts #("femi-blake" "deniz-lowe" "oded-lowe" "hazel-stage-store" "hazel-stage-store-loading-step" "hazel-stage-store-loading-step-grip-mat" "hazel-crescent"))
(defn outcome [w]
 (cond (in "stand-finished" w.story) "Femi folded a foot so the paper door stands. The fold leaves a crease."
       (in "flat-finished" w.story) "Femi kept the door flat on the board. Oded turns the board to show the other side."
       True "The group has not finished the paper door display."))
(defn first-look [w] (if (in "test-flat" w.story) "The flat paper door falls without support. The group has not called the paper broken." "The paper door has not yet been tested."))
(setv story-type
 (connected-story "The Door for Two Sides" street.id
  "Outside Hazel Stage Store, Femi has a paper door for Oded's story. Deniz wants people to see both sides; Oded wants to turn the door himself. The store is for staff, so Femi brings the work to the public Loading Step. The group can fold a foot to stand the door, or keep it flat on a board."
  "Test the paper, choose a display, and let Oded show how it works."
  {"stand-finished" #("standing-door" "The paper door stands on a folded foot.") "flat-finished" #("flat-door" "The door stays flat on a board for turning.")}
  #((Beat "heard" "ask-door" femi.id
      "Femi holds up the paper door. ‘Oded has a story for each side. Deniz wants both visible, and I don't want to cut the paper without asking.’ Deniz says Femi manages the stage store and can bring the work outside. The Loading Step is public; the store itself is staff space. Oded asks to try the door, not just watch."
      "Femi offered to bring the door outside and include Oded in the test." :pattern "ask ?thing about the paper door")
    (Beat "move" "walk-step" femi.id
      "Femi brings the door and a separate board to the public Loading Step. Deniz and Oded follow. The grip mat belongs to the store; Femi can manage the store, but the test leaves the mat where it is. Deniz sets the board beside the door, away from the public path."
      "The work is at the public step, with the store mat left in place." :after #("heard") :reveal #(#(femi.id step.id) #(deniz.id step.id) #(oded.id step.id) #(door step.id) #(board step.id) #(card step.id)) :pattern "walk to the step with ?thing")
    (Beat "test-flat" "test-flat" door
      "Oded tries to stand the flat paper on its bottom edge. It falls onto the board. ‘The picture is not broken,’ he says. Femi nods. ‘It needs support if it is to stand.’ Deniz turns it over on the board and can see the other side. They have not folded or cut the paper yet."
      "The flat paper falls without support but can be turned on the board." :after #("move") :pattern "test the flat ?thing")
    (Beat "ask-store-detail" "ask-store-detail" femi.id
      "Femi says he manages the stage store and Deniz works there. The store is for staff, so he brought the paper and board outside. Oded and the visitor can work at the public Loading Step without entering. Femi will take the store things back when the group has finished."
      "Femi brought the work outside the staff store." :after #("test-flat") :pattern "ask ?thing about the store")
    (Beat "ask-mat-detail" "ask-mat-detail" femi.id
      "Femi points to the grip mat at the public step. It belongs to the store and stays where it is. Deniz finds a place for the board that does not cover it. Oded walks past the work and checks that a person can still use the step. No one needs to move the mat for the display."
      "The store mat stays in place and clear." :after #("test-flat") :pattern "ask ?thing about the step mat")
    (Beat "ask-story-detail" "ask-story-detail" oded.id
      "Oded says one side of the door is where a person knocks. The other side is where someone answers. He wants to turn the paper himself when he changes sides. Deniz asks if both stories must be told at the same speed. Oded says no; he will say when he is ready to turn."
      "Oded wants to turn the door at his own pace." :after #("test-flat") :pattern "ask ?thing about the two sides")
    (Beat "ask-paper-detail" "ask-paper-detail" femi.id
      "Femi lays the paper flat and points to its thin bottom edge. It falls when they try to stand it without support. “That does not make the picture wrong,” he says. “It tells us what the paper does.” Oded tries lifting it from the board and putting it down without bending it."
      "Flat paper needs support to stand." :after #("test-flat") :pattern "ask ?thing about flat paper")
    (Beat "ask-fold-detail" "ask-fold-detail" femi.id
      "Femi folds a spare strip and opens it again. The paper stays in one piece, but a line remains. Oded asks if his picture would be folded through the middle. Femi points to the blank lower edge instead and promises to check both sides before making a fold. The actual door remains flat for now."
      "A foot can use a blank edge, but its crease remains." :after #("test-flat") :pattern "ask ?thing about a folded foot")
    (Beat "ask-board-detail" "ask-board-detail" deniz.id
      "Deniz says a board lets Oded turn the flat sheet without folding it. The board needs room and must stay with the paper during the display. Oded checks that he can reach both edges. Femi asks him not to carry it across the path while telling the story; they can set a clear place first."
      "A board supports flat paper but uses space." :after #("test-flat") :pattern "ask ?thing about the board")
    (Beat "ask-view-detail" "ask-view-detail" deniz.id
      "Deniz stands where a listener might stand and asks Oded to show each picture. The first view is clear; when Oded turns the board, Deniz steps to the side rather than reaching over it. They agree that Oded can say when the turn happens. The group can test the chosen display from both sides."
      "Deniz will wait for Oded to turn the display." :after #("test-flat") :pattern "ask ?thing about seeing both sides")
    (Beat "ask-reach-detail" "ask-reach-detail" oded.id
      "Oded puts his hands beside the board and finds he can reach the near edges without covering the pictures. Femi asks whether the standing foot would be reachable too. Oded wants to try it before agreeing. Deniz moves an unused sheet away so his hands have room."
      "Oded wants to test his own reach to either display." :after #("test-flat") :pattern "ask ?thing about reaching")
    (Beat "ask-cut-detail" "ask-cut-detail" femi.id
      "Femi says the group does not need to cut the paper to test either idea. Oded asks whether a fold is also a change. Femi shows the line in the spare strip. “Yes. It keeps one piece, but leaves this mark.” Oded wants to decide before the actual door is folded."
      "The test needs no cut, but a fold still changes paper." :after #("test-flat") :pattern "ask ?thing about cutting")
    (Beat "ask-wind-detail" "ask-wind-detail" deniz.id
      "A little air moves the loose paper at the step. Deniz places a hand beside it while Femi clears the work area. They will not claim either support works in every wind. Oded asks to set the chosen display down and watch it before telling the full story."
      "Oded will check the chosen display before the story." :after #("test-flat") :pattern "ask ?thing about the air")
    (Beat "ask-record-detail" "ask-record-detail" oded.id
      "Oded wants the card to name how the door is held: folded foot or flat board. He does not want it to say both were used in the finished display. Deniz writes the two choices on scrap and leaves the result card blank. Femi will help read it after the test."
      "The card will name the chosen support." :after #("test-flat") :pattern "ask ?thing what the card says")
    (Beat "ask-time-detail" "ask-time-detail" femi.id
      "Femi needs the board for another job later. If the door stands on its own foot, the board is free; if Oded keeps it flat, the board stays with the display for now. Deniz says either can work if Femi knows before leaving. Oded takes the time he needs to choose."
      "A flat display uses the board; a folded foot frees it." :after #("test-flat") :pattern "ask ?thing about the next job")
    (Beat "ask-again-detail" "ask-again-detail" oded.id
      "Oded asks whether a flat door can be folded on another day. Femi says yes, if Oded still wants the crease. If they fold it today, opening it again will not remove the line. Deniz offers a separate piece of paper for a future test instead of making a promise about this one."
      "A future choice remains possible, but a crease cannot be undone." :after #("test-flat") :pattern "ask ?thing about another day")
    (Beat "ask-owner-detail" "ask-owner-detail" oded.id
      "Oded says he wants to turn the door himself. Femi can make the agreed fold, and Deniz can watch from the listener’s place, but neither should turn the story over before Oded is ready. They agree to wait for his word and leave the board within reach."
      "Oded controls when the story changes sides." :after #("test-flat") :pattern "ask ?thing who moves the paper")
    (Beat "choice" "ask-choice" oded.id
      "Oded can ask Femi to fold a foot at the bottom, making the door stand with a crease. Or he can keep the sheet flat on the board and turn the board to show each side. The flat version needs the board and uses more table space; the standing version changes the paper. Oded chooses what to try."
      "Oded can choose a creased standing door or a flat door on a board." :after #("test-flat") :pattern "ask ?thing how to show both sides")
    (Beat "stand-choice" "choose-stand" oded.id
      "Oded chooses the standing door. Femi marks a short foot on a blank lower edge and asks Oded to check that it will not cover either picture. Deniz holds the paper while Oded looks at both sides. Oded agrees to a crease, and Femi folds the lower edge back."
      "Oded chose a fold after checking both pictures." :after #("choice") :group "display" :reveal #(#(fold step.id)) :pattern "choose the standing door with ?thing")
    (Beat "stand-test" "test-stand" oded.id
      "Oded sets the folded door upright and turns it carefully by the foot. Both sides can be seen. The door rocks once but stays up. Femi asks him to lift and replace it; Oded does. Deniz notes that the foot is now part of the paper and cannot be made uncreased again."
      "Oded turned and replaced the standing door." :after #("stand-choice") :pattern "test the standing door with ?thing")
    (Beat "stand-finished" "finish-stand" femi.id
      "Femi leaves the door standing on its folded foot. Oded tells the first side of his story, then turns it for the second. Deniz records ‘folded foot’ on the card. The crease remains, but the board is free for another job. The group leaves the store mat and public path clear."
      "Oded showed both sides of the standing door; the board is free." :after #("stand-test") :reveal #(#(door fold) #(card deniz.id) #(board femi.id)) :pattern "finish the standing door with ?thing")
    (Beat "flat-choice" "choose-flat" oded.id
      "Oded chooses to keep the paper flat. Femi places it on the board without a fold. Deniz checks that Oded can reach the board's edges without putting a hand over the picture. The board will be needed for this display and cannot be used for another job at the same time."
      "Oded chose a flat door on the separate board." :after #("choice") :group "display" :reveal #(#(door board)) :pattern "choose the flat door with ?thing")
    (Beat "flat-test" "test-board" oded.id
      "Oded turns the board to show the first side, then turns it again. He keeps the paper flat and says when he wants Deniz to wait. Femi checks the board does not reach over the public path. The paper has no new crease, but Oded needs the board to turn it this way."
      "Oded showed both sides on the board without folding the paper." :after #("flat-choice") :pattern "practice the flat board with ?thing")
    (Beat "flat-finished" "finish-flat" femi.id
      "Femi leaves the paper door on the board. Oded tells the first part, turns the board, and tells the second. Deniz writes ‘flat on board’ on the card. The paper stays uncreased; the board remains in use and will need to travel with it if Oded wants the same display elsewhere."
      "The flat door remains on the board, which is needed for the display." :after #("flat-test") :reveal #(#(door board) #(card deniz.id)) :pattern "finish the flat door with ?thing"))
  :rooms [street.id step.id] :cast {femi.id street.id deniz.id street.id oded.id street.id}
  :props {mat.id None door None board None fold None card None}
  :local {door (Entity "item" "the paper door" #("door" "paper") "A paper door with a picture on each side.") board (Entity "feature" "the door board" #("board") "A separate board for showing flat paper.") fold (Entity "feature" "the folded foot" #("foot") "A fold at the bottom of the paper door.") card (Entity "item" "the door card" #("card") "A record of the chosen display.")}
  :fixtures [mat.id door board fold card] :open-holders {board "on" fold "on" door "on"} :aliases {femi.id #("femi") deniz.id #("deniz") oded.id #("oded")}
  :answers {"how is the door shown" outcome "what happened to the flat paper" first-look "where is the door" (fn [w] (at-item w door)) "where is the door card" (fn [w] (at-item w card))} :village village))
(setv walkthroughs {"stand-finished" #("ask femi about the paper door" "walk to the step with femi" "go to loading step" "test the flat door" "ask oded how to show both sides" "choose the standing door with oded" "test the standing door with oded" "finish the standing door with femi")
 "flat-finished" #("ask femi about the paper door" "walk to the step with femi" "go to loading step" "test the flat door" "ask oded how to show both sides" "choose the flat door with oded" "practice the flat board with oded" "finish the flat door with femi")})
(setv optional-walkthroughs {"flat-finished" #("ask femi about the paper door" "walk to the step with femi" "go to loading step" "test the flat door" "ask femi about the store" "ask femi about the step mat" "ask oded about the two sides" "ask femi about flat paper" "ask femi about a folded foot" "ask deniz about the board" "ask deniz about seeing both sides" "ask oded about reaching" "ask femi about cutting" "ask deniz about the air" "ask oded what the card says" "ask femi about the next job" "ask oded about another day" "ask oded who moves the paper" "ask oded how to show both sides" "choose the flat door with oded" "practice the flat board with oded" "finish the flat door with femi")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
