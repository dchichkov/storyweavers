"Two children plan projects around a shared family doorway."
(import sys)
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story play-connected])
(setv v (Village) home (v.fact "fernwick-21-fern-road") road (v.one home.id "street")
 hal (v.fact "hal-amin") ivy (v.fact "ivy-amin") lena (v.fact "lena-amin")
 mat (v.fact "fernwick-21-fern-road-doormat") chalk (v.fact "ivy-amin-chalk-box") labels (v.fact "lena-amin-plant-labels")
 twig (v.fact "fernwick-twig") hay (v.fact "fernwick-twig-hay-basket")
 library (v.fact "cress-steps-library") lane (v.one library.id "street") sam (v.one library.id "stewards")
 alcove (v.fact "cress-steps-library-picture-alcove") marker (v.fact "cress-steps-library-picture-alcove-location-marker")
 slot (v.fact "cress-steps-library-return-slot") slot-marker (v.fact "cress-steps-library-return-slot-location-marker")
 board "amin-two-projects-board" tray "amin-two-projects-tray" card "amin-two-projects-card" pot "amin-two-projects-pot" game "amin-two-projects-game")
(assert (= (get home.fields "access") "family"))
(for [person [hal ivy lena]] (assert (in person.id (home.targets "residents"))))
(assert (= (ivy.one "parent") hal.id)) (assert (= (lena.one "parent") hal.id))
(assert (= (twig.one "owner") hal.id)) (assert (= (hay.one "used-with") twig.id))
(assert (= (hay.one "owner") hal.id)) (assert (not (hay.allowed? "take" ivy.id)))
(assert (= (chalk.one "owner") ivy.id)) (assert (not (chalk.allowed? "take" lena.id)))
(assert (= (labels.one "owner") lena.id)) (assert (not (labels.allowed? "take" ivy.id)))
(assert (= (mat.one "owner") home.id)) (assert (not (mat.allowed? "shift" sam.id)))
(assert (= (get library.fields "access") "public")) (assert (library.allowed? "manage" sam.id))
(assert (in lane.id (road.targets "joins")))
(for [item [marker slot-marker]] (assert (= (item.one "owner") library.id)) (assert (item.allowed? "shift" sam.id)))

(defn plan-answer [w]
 (cond (in "take-turns" w.story) "Ivy and Lena use the home-side space in agreed turns; the other project waits in its own place."
       (in "split-places" w.story) "Ivy's game is at the library alcove while Lena's plant work stays by the family path."
       (in "save-for-later" w.story) "Lena finishes the plant labels first; Ivy keeps her chalk game for the agreed later turn."
       True "The family has not chosen how to fit both projects."))
(defn choice-answer [w]
 (cond (in "choose-turns" w.story) "Ivy and Lena chose to test taking turns in one place."
       (in "choose-places" w.story) "Ivy and Lena chose to test separate places for their projects."
       True "The children have not chosen which arrangement to test first."))
(defn tools-answer [w]
 (if (in "ask-tools" w.story) "Ivy controls her chalk box, Lena controls her plant labels, and Hal handles Twig's hay basket." "The family has not yet agreed who handles each item."))
(setv story-type
 (connected-story "Two Projects at Number 21" road.id
  (+ "Ivy wants to make a chalk game near " (get home.fields "address") ". Lena wants to check plant labels in the same patch of light. Hal needs the family doorway clear while he brings Twig's hay basket inside. The visitor stays on Fern Road; this is a family home, not a public room. Ivy and Lena agree that neither project has to disappear, but they need to decide whether to take turns in one space or find two places.")
  "Help Ivy and Lena choose how to test the space, then arrange both projects without blocking the doorway or Twig's care."
  {"take-turns" #("one-space-two-turns" "Ivy finishes a short chalk turn and gives Lena the agreed signal. Lena brings the plant tray into the light while Ivy's chalk waits in its own box. Both know when the space changes hands.")
   "split-places" #("two-projects-two-places" "Ivy shows the chalk game at the library alcove while Lena checks the plant labels by the family path. Neither has to stop midway to make room for the other.")
   "save-for-later" #("a-later-turn-kept" "Lena finishes the labels first. Ivy keeps the chalk and a card showing when her turn will begin. The game is delayed, but not forgotten or given away.")}
  #((Beat "ask-ivy" "ask-about-the-game" ivy.id
     "‘I want the line to be long enough for three jumps,’ Ivy says. Lena puts a plant tray in the same patch. ‘I need the light to read these,’ she says. Hal asks each to show where their work would go, without placing it yet. Ivy points from the gate toward the door; Lena points to the side of the path. The places overlap. Neither child has done anything wrong by asking for the same space."
     "Ivy's game and Lena's plant tray need overlapping space by the family path." :pattern "ask ?thing about the game")
    (Beat "ask-lena" "ask-about-labels" lena.id
     (+ "Lena's " (labels.attribute "hue" "spring-morning") " plant labels belong to her. She brought them from the family shelf and wants to compare each with its pot. Ivy asks to draw on one; Lena says no, but offers a separate scrap for a game mark. Ivy accepts. Hal says the labels can wait in Lena's tray while the family tests the path; nobody needs to put them on the doormat.")
     "Lena keeps control of her plant labels and offers Ivy a separate scrap." :after #("ask-ivy") :pattern "ask ?thing about the labels")
    (Beat "ask-tools" "ask-about-family-items" hal.id
     (+ "Ivy's " (chalk.attribute "hue" "spring-morning") " chalk box belongs to her; Lena asks before using a piece. Twig's hay basket belongs to Hal and is used with the family rabbit. Hal brings the basket from its shelf and handles the hay himself. The doormat stays at the family door. He says the visitor can help test the public approach without entering the home or taking the children's things.")
     "Ivy controls her chalk, Lena her labels, and Hal handles Twig's hay basket." :after #("ask-lena") :pattern "ask ?thing about the family items")
    (Beat "test-door" "test-the-door-path" mat.id
     "Hal opens the door while you stand on Fern Road. A board lying on the doormat would catch the door; a tray beside the path leaves it free. Ivy carries a chalk box to the side and Lena holds the tray there. Hal can bring Twig's hay basket inside without stepping over either project. ‘The mat is for the door,’ Ivy says. ‘Our work can have a different place.’ The mat stays on the floor."
     "The family doorway and doormat remain clear for Hal's hay routine." :after #("ask-tools") :reveal #(#(tray road.id) #(board road.id)) :pattern "test the door path by ?thing")
    (Beat "choose-turns" "choose-one-place" ivy.id
     "Ivy chooses to test one shared place with turns. Lena agrees if they can say when the place changes hands. Hal suggests a short first turn for the chalk game and a separate turn for the labels, with the other project kept out of the path. They set aside the two-place plan until they see whether the turn signal works. Ivy keeps the chalk box; Lena keeps her labels."
     "Ivy and Lena choose to test taking turns in one place." :after #("test-door") :group "first-choice" :pattern "choose one place with ?thing")
    (Beat "choose-places" "choose-two-places" lena.id
     "Lena chooses to test two places. She wants the plant work by the family path and asks whether Ivy would like another place for the game. Ivy says she will look at the library before deciding. Hal agrees to ask Sam about a temporary activity there; the family home remains private to visitors. The one-place turn plan is set aside for this first test."
     "The children choose to look for separate places for the two projects." :after #("test-door") :group "first-choice" :pattern "choose two places with ?thing")
    (Beat "mark-first-turn" "practice-one-turn" ivy.id
     "Ivy makes two short chalk marks on a separate board at the side of the path. She jumps between them, then puts the chalk back in her own box. Lena keeps the tray in her hands. Ivy says ‘your turn’ and moves the board clear; Lena puts the tray in the light. When Lena finishes checking one label, she says ‘your turn’ before lifting the tray. Neither has to guess whether the other is finished."
     "Ivy and Lena practice a named handoff between chalk and plant work." :after #("choose-turns") :reveal #(#(game road.id)) :pattern "practice one turn with ?thing")
    (Beat "test-wait" "test-the-wait" lena.id
     "Lena pretends that her label needs another moment when Ivy is ready for the board. Ivy asks rather than moving the tray. ‘One more,’ Lena says. Ivy waits at the side while a passerby uses the public path. Lena finishes, clears the tray, and answers ‘ready.’ Hal says the pause works because both children know who has the place and what answer they are waiting for."
     "The children test a short wait without taking the other person's space." :after #("mark-first-turn") :pattern "test the wait with ?thing")
    (Beat "ask-sam" "ask-about-alcove" sam.id
     (+ "Sam manages the public library at " (get library.fields "address") ". He offers Ivy the picture alcove for a short chalk-on-board game while Lena stays near home with Hal. ‘The library marker and return route must stay clear,’ he says. Ivy asks to see the space before agreeing. Sam walks with them along the connected streets; the visitor does not enter the family home.")
     "Sam offers a temporary library alcove game, if the return route stays clear." :after #("choose-places") :pattern "ask ?thing about the alcove")
    (Beat "check-alcove" "check-library-place" marker.id
     (+ "The " (marker.attribute "hue" "spring-morning") " picture-alcove marker belongs to the library and stays on its shelf. Ivy puts her separate board at the side and tries one short jump with her feet on the floor. Sam asks her to stop if someone needs the path. A visitor can pass while the board is at the side; the middle of the route is not available for a game. Ivy says the shorter line can still be fun.")
     "Ivy can use a small board at the alcove side without moving the library marker." :after #("ask-sam") :reveal #(#(game alcove.id) #(ivy.id alcove.id) #(sam.id alcove.id)) :pattern "check the library place by ?thing")
    (Beat "check-return" "check-return-slot" slot-marker.id
     "The return-slot marker stays on its shelf. Sam walks a book to the slot while Ivy lifts the separate game board. She waits until he has passed and then sets it back down at the side. ‘The person returning a book does not need to learn the game rule,’ Sam says. Ivy agrees that the player is responsible for pausing. The alcove test is useful only if the ordinary library work can continue."
     "Ivy can pause and lift her board so a library visitor can reach the return slot." :after #("check-alcove") :pattern "check the return slot by ?thing")
    (Beat "check-hay" "ask-about-twig" hal.id
     "Hal sets Twig's hay in the usual place inside the family home and returns the rabbit's basket to its shelf. The visitor remains outside, and neither child takes the basket as a game prop. Ivy asks if Twig must wait until the projects finish. ‘No,’ Hal says. ‘The clear doorway lets the care happen at its usual time.’ Lena checks that her tray is still beside, not on, the doormat."
     "Hal handles Twig's hay at its usual time because the doorway remains clear." :after #("test-door") :reveal #(#(hay.id home.id)) :pattern "ask ?thing about twig")
    (Beat "test-light" "check-the-plant-light" lena.id
     "Lena reads one plant label in the light beside the path and compares it with the pot on her separate tray. She turns the tray instead of asking Ivy to move the whole game. Hal approaches with the empty hay basket; Lena lifts the tray so he can pass. ‘I can finish one label, then move,’ she says. Ivy agrees that a turn can end at a clear point rather than in the middle of a label."
     "Lena can finish one label and clear the path for Hal before the next turn." :after #("test-door") :reveal #(#(pot road.id)) :pattern "check the plant light with ?thing")
    (Beat "write-later" "mark-a-later-turn" ivy.id
     "Ivy draws a chalk mark on a separate card and asks Hal to write the agreed time beside it. Lena reads the time back. Ivy keeps the card with her chalk box; it is not placed on a public sign. ‘Later is a real turn if we say when,’ she says. Hal agrees to tell her if their plan must change, rather than letting the card promise a time nobody can keep."
     "A separate card gives Ivy a named later turn while she keeps her chalk box." :after #("mark-first-turn" "test-light") :reveal #(#(card ivy.id)) :pattern "mark a later turn with ?thing")
    (Beat "discuss-projects" "discuss-the-projects" hal.id
     "Hal goes over the family plan with the children. One shared place needs a clear handoff and may make one project wait. Two places let both begin, but Ivy's game becomes smaller and Sam must be available at the library. Lena can also finish the labels first if Ivy has a real later time. Ivy asks that the chalk box stay hers in every plan; Lena says the same about her labels. Hal agrees that neither choice lends the other person's things."
     "The family compares a shared turn, separate places, and a specific later turn." :after #("test-door") :pattern "discuss the projects with ?thing")
    (Beat "take-turns" "use-one-place-in-turns" ivy.id
     "Ivy finishes a short chalk game on the separate board and says ‘your turn.’ Lena waits for the board to be lifted before putting her plant tray in the light. After one label, she clears the tray and tells Ivy the place is free. Hal carries Twig's hay without moving either child's things. The doorway and mat stay clear, and the children keep their own chalk and labels."
     "Ivy and Lena take named turns in the family-side space." :after #("discuss-projects" "test-wait" "check-hay") :group "result" :reveal #(#(game road.id) #(tray road.id) #(chalk.id ivy.id) #(labels.id lena.id)) :pattern "use one place in turns with ?thing")
    (Beat "split-places" "use-two-project-places" lena.id
     "Sam keeps Ivy's small chalk-on-board game at the side of the public alcove, with the return slot clear. Lena checks her labels by the family path with Hal nearby. Ivy stops and lifts the board for a visitor bringing back a book. Neither child needs the other's tool, and the smaller library game leaves Lena enough light to finish one label at home."
     "Ivy uses the library alcove while Lena works by the family path." :after #("discuss-projects" "check-return" "test-light") :group "result" :reveal #(#(ivy.id alcove.id) #(game alcove.id) #(lena.id road.id) #(labels.id lena.id) #(chalk.id ivy.id)) :pattern "use two project places with ?thing")
    (Beat "save-for-later" "keep-a-later-game" ivy.id
     "Lena uses the light first and checks her labels while Hal keeps the door clear for Twig's routine. Ivy keeps her chalk box and the card with the agreed later time. When Lena finishes a label she tells Ivy how much remains rather than moving the time silently. They will begin Ivy's game after the agreed handoff, with a chance to talk if anything changes."
     "Lena works first and Ivy keeps a specific later game time and her own chalk." :after #("discuss-projects" "write-later") :group "result" :reveal #(#(card ivy.id) #(chalk.id ivy.id) #(labels.id lena.id) #(tray road.id)) :pattern "keep a later game with ?thing"))
  :rooms [road.id home.id lane.id library.id alcove.id slot.id] :closed [home.id] :cast {hal.id road.id ivy.id road.id lena.id road.id twig.id home.id sam.id lane.id}
  :props {mat.id road.id chalk.id road.id labels.id road.id hay.id None marker.id None slot-marker.id None board None tray None card None pot None game None}
  :local {board (Entity "feature" "the separate game board" #("board") "A small board carries Ivy's chalk marks off the doormat.") tray (Entity "feature" "the plant tray" #("tray") "Lena keeps the labels and pot together.") card (Entity "item" "the later turn card" #("turn card") "A card names an agreed later time for Ivy's game.") pot (Entity "feature" "the plant pot" #("pot") "A pot for Lena to compare with its label.") game (Entity "feature" "the chalk game" #("game") "Short marks on a separate board can be lifted for a passerby.")}
  :fixtures [mat.id chalk.id labels.id hay.id marker.id slot-marker.id card] :open-holders {board "on" tray "on"}
  :aliases {hal.id #("hal") ivy.id #("ivy") lena.id #("lena") sam.id #("sam") mat.id #("doormat") chalk.id #("chalk box") labels.id #("plant labels") hay.id #("hay basket") marker.id #("alcove marker") slot-marker.id #("return marker")}
  :answers {"how are the projects arranged" plan-answer "what did the children choose first" choice-answer "who handles the family items" tools-answer "where is ivy's chalk box" (fn [w] (at-item w chalk.id)) "where is twig's hay basket" (fn [w] (at-item w hay.id))}
  :village v))
(setv entry-room road.id anchor-facts #("fernwick-21-fern-road" "fernwick-21-fern-road-doormat" "hal-amin" "ivy-amin" "lena-amin" "ivy-amin-chalk-box" "lena-amin-plant-labels" "fernwick-twig" "fernwick-twig-hay-basket" "cress-steps-library" "cress-steps-library-picture-alcove-location-marker" "cress-steps-library-return-slot-location-marker"))
(setv walkthroughs {"take-turns" #("Ask Ivy Amin about the game." "Ask Lena Amin about the labels." "Ask Hal Amin about the family items." "Test the door path by 21 Fern Road doormat." "Discuss the projects with Hal Amin." "Choose one place with Ivy Amin." "Practice one turn with Ivy Amin." "Test the wait with Lena Amin." "Ask Hal Amin about twig." "Use one place in turns with Ivy Amin.")
 "split-places" #("Ask Ivy Amin about the game." "Ask Lena Amin about the labels." "Ask Hal Amin about the family items." "Test the door path by 21 Fern Road doormat." "Discuss the projects with Hal Amin." "Choose two places with Lena Amin." "Go to Cress Lane." "Ask Sam Flint about the alcove." "Go to Cress Steps Library." "Go to Picture Alcove." "Check the library place by Picture Alcove location marker." "Go to Cress Steps Library." "Go to Return Slot." "Check the return slot by Return Slot location marker." "Go to Cress Steps Library." "Go to Cress Lane." "Go to Fern Road." "Check the plant light with Lena Amin." "Use two project places with Lena Amin.")
 "save-for-later" #("Ask Ivy Amin about the game." "Ask Lena Amin about the labels." "Ask Hal Amin about the family items." "Test the door path by 21 Fern Road doormat." "Discuss the projects with Hal Amin." "Choose one place with Ivy Amin." "Practice one turn with Ivy Amin." "Check the plant light with Lena Amin." "Mark a later turn with Ivy Amin." "Keep a later game with Ivy Amin.")})
(when (and (= __name__ "__main__") (in "--play" sys.argv)) (play-connected story-type))
