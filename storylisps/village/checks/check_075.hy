"The Lesson for Two. Mara and Joan take a closer look at a paper bridge assignment."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      fox-home (village.fact "fernwick-31-cress-lane")
      joan (village.fact "joan-fox")
      annex (village.fact "fernwick-school-annex")
      projects (village.fact "fernwick-school-annex-projects-shelf")
      stock-slip (village.fact "fernwick-school-annex-projects-shelf-stock-slip")
      yard (village.fact "fernwick-school-annex-stone-yard")
      yard-marker (village.fact "fernwick-school-annex-stone-yard-location-marker")
      lobby (village.fact "fernwick-school-annex-dry-lobby")
      lobby-marker (village.fact "fernwick-school-annex-dry-lobby-location-marker")
      paper-table (village.fact "fernwick-school-annex-paper-table")
      hal (village.one annex.id "stewards")
      mara (village.one annex.id "workers")
      lane (village.one fox-home.id "street")
      fern (village.one annex.id "street")
      count-ledge "annex-stock-count-ledge"
      yard-post "stone-yard-test-post"
      lobby-hook "dry-lobby-notice-hook"
      left-mat "first-bridge-mat"
      right-mat "second-bridge-mat"
      shared-mat "shared-bridge-mat"
      instructions "bridge-instructions"
      role-card "bridge-turn-card"
      stock-size (get stock-slip.fields "count")
      panels (tuple (gfor n (range stock-size) f"bridge-panel-{n}")))

(assert (= (joan.one "home") fox-home.id))
(assert (= (get joan.fields "age") 70))
(assert (in hal.id (joan.targets "neighbor")))
(assert (= (mara.one "works-at") annex.id))
(assert (= (get annex.fields "access") "staff"))
(assert (= (get yard.fields "access") "public"))
(assert (= (get lobby.fields "access") "staff"))
(assert (in fern.id (lane.targets "joins")))
(assert (= stock-size 4))
(for [place [projects yard lobby paper-table]]
  (assert (= (place.one "building") annex.id)))
(for [[item place use] [[stock-slip projects "count"] [yard-marker yard "mark"] [lobby-marker lobby "mark"]]]
  (assert (= (item.one "owner") annex.id))
  (assert (= (village.initial-placement item.id) #(place.id "shelf")))
  (assert (= (get item.fields "use") use))
  (assert (in hal.id (get item.permissions "shift"))))

(defn lesson-answer [world]
  (cond
    (= (.get world.positions instructions) left-mat)
      "Each child gets the same two panels and builds a separate bridge. They will use the same gap and the same load to test them."
    (= (.get world.positions instructions) shared-mat)
      "Two children build one bridge from four panels. They switch the building and recording jobs after the first test."
    True "The lesson is still written for one child bringing card from home."))

(defn materials-answer [world]
  (setv left (sum (gfor panel panels (= (.get world.positions panel) left-mat)))
        right (sum (gfor panel panels (= (.get world.positions panel) right-mat)))
        shared (sum (gfor panel panels (= (.get world.positions panel) shared-mat))))
  (cond
    (= (+ left right) stock-size) f"{left} panels at the first mat and {right} at the second mat."
    (= shared stock-size) f"All {shared} panels are at the shared mat."
    True f"There are {stock-size} panels on the Projects Shelf."))

(defn dry-answer [world]
  (if (and (= (.get world.positions yard-marker.id) yard-post)
           (= (.get world.positions lobby-marker.id) lobby-hook))
    "The Stone Yard marker shows the outdoor gap. The one on the Dry Lobby hook points to level mats inside."
    "Hal hasn't put both of the test signs in place yet."))

(setv LessonForTwo
  (connected-story
    "The Lesson for Two" fox-home.id
    "You're Mara Gill, the Annex caretaker. On your way to check tomorrow's paper bridge assignment, you stop at 31 Cress Lane. Joan has clipped the notice to a piece of cardboard that came round a new kettle. “Bring a strong piece from home and see whose bridge will carry the most,” she reads. She puts her thumb through a weak patch in the box."
    "Set up a paper bridge lesson two children can do with the materials the Annex already has."
    {"set-out-two-bridges" #("two-bridges-one-test" "You push down once with the same wooden block at either mat. One of tomorrow's bridges might hold and the other might fold. No one will have to ask where to buy the better cardboard.")
     "set-out-one-bridge" #("change-hands-at-the-bridge" "Hal tries taking the pencil without getting up. You slide the card across to him, then take his place at the gap. Even at a rehearsal it takes him a second to let go of the bridge.")}
    #((Beat "read-the-assignment" "ask-what-the-paper-can-do" joan.id
        "Joan holds her kettle box across two thick books. You slide the thinner assignment notice across beside it. The notice bends under one finger. Joan folds it twice and tries again. “If you start out with thick card, you may never have to find out about that fold.” She smooths the notice and hands it back for you to take to Hal."
        "Joan showed that the material could change the result before anyone designed a bridge."
        :reveal #(#(instructions "pack")) :pattern "ask ?thing about the bridge assignment")
      (Beat "count-the-stock" "check-the-school-card" hal.id
        (+ "At the Projects Shelf, Hal points to the blank where a new parcel of card would go. He puts the stock slip down on the counting ledge. You count "
           (str stock-size) " stiff panels against it. They're all the same size. “Enough for two people, perhaps. Let's see where they can both make a fair test.”")
        "Hal confirmed the stock slip against the physical card and kept it on the counting ledge."
        :after #("read-the-assignment") :carry #(instructions)
        :reveal #(#(stock-slip.id count-ledge) #(hal.id yard.id))
        :pattern "ask ?thing to count the bridge stock")
      (Beat "test-the-stone-gap" "check-the-outdoor-gap" hal.id
        "Hal moves the Stone Yard marker down from its shelf and puts it on the post facing the two flattest stones. You set a scrap across the gap. It curls where the edge touches a wet stone. “We won't know if it was the fold that gave way or the end that got wet,” you say. Hal leaves the outdoor gap marked and takes you in to find a level place."
        "Hal posted the outdoor position and Mara discovered why it would give uneven results today."
        :after #("count-the-stock") :reveal #(#(yard-marker.id yard-post) #(hal.id lobby.id))
        :pattern "test the gap in the yard with ?thing")
      (Beat "find-the-dry-mats" "mark-the-inside-test" hal.id
        "In the Dry Lobby, Hal moves its marker from the shelf to the low notice hook so a child can find it. You take two small wooden blocks from the old exercise and set them side by side. The blocks sit flat here and the paper stays dry. You mark their distance on the back of the notice and take it to the Paper Table."
        "Hal marked the Dry Lobby and Mara recorded one level test distance for any bridge."
        :after #("test-the-stone-gap") :reveal #(#(lobby-marker.id lobby-hook) #(hal.id paper-table.id))
        :pattern "ask ?thing to mark the dry test")
      (Beat "offer-two-lessons" "rewrite-the-bridge-notice" hal.id
        "At the Paper Table, you cross out BRING YOUR OWN. “Two bridges with two panels each,” Hal says. “Same gap, same block to carry.” You set the two names side by side. “Or they could make one with four, write down what changes, then swap the pencil and the bridge.” Hal pushes the notice back. “Which job do you want each child to have first?”"
        "Mara and Hal agreed to use the Annex stock and chose between individual designs and a shared experiment."
        :after #("find-the-dry-mats") :carry #(instructions)
        :reveal #(#(role-card paper-table.id) #(hal.id lobby.id))
        :pattern "rewrite the lesson with ?thing")
      (Beat "set-out-two-bridges" "give-each-child-panels" hal.id
        "“Let them each make the fold their way first.” Hal helps you count two panels to each mat, and you pin the revised instructions under the first corner. You draw one line on both mats from block to block. They can compare the bridges afterward, once each child has had a turn on their own."
        "Mara set up two separately owned bridge designs with equal materials and a shared test."
        :after #("offer-two-lessons") :carry #(instructions) :group "lesson-choice"
        :reveal (+ #(#(instructions left-mat))
                   (tuple (gfor [panel mat] (zip panels [left-mat left-mat right-mat right-mat]) #(panel mat))))
        :pattern "ask ?thing to set up two separate bridges")
      (Beat "set-out-one-bridge" "make-the-shared-test" hal.id
        "“One bridge,” you say. “But after the first test, the one holding the pencil gets to fold and the builder writes.” Hal brings all four panels to the shared mat. You put down the notice and draw an arrow each way between FOLD and WRITE on the turn card so nobody has to ask when it is their go."
        "Mara set up one bridge with a written changeover so both children build and record."
        :after #("offer-two-lessons") :carry #(instructions) :group "lesson-choice"
        :reveal (+ #(#(instructions shared-mat) #(role-card shared-mat))
                   (tuple (gfor panel panels #(panel shared-mat))))
        :pattern "ask ?thing to set up one bridge for two"))
    :rooms [fox-home.id lane.id fern.id annex.id projects.id yard.id lobby.id paper-table.id]
    :cast {joan.id fox-home.id hal.id projects.id}
    :props (| {stock-slip.id None yard-marker.id None lobby-marker.id None count-ledge projects.id
               yard-post yard.id lobby-hook lobby.id left-mat lobby.id right-mat lobby.id shared-mat lobby.id
               instructions None role-card None}
              (dfor panel panels panel projects.id))
    :local (| {count-ledge (Entity "feature" "the counting ledge" #("ledge") "It holds the stock slip flat.")
               yard-post (Entity "feature" "the yard post" #("post") "Its marker can point out the gap in the stones.")
               lobby-hook (Entity "feature" "the low notice hook" #("hook") "Things hung here are in reach of the children.")
               left-mat (Entity "feature" "the first test mat" #() "The first pair of blocks can go here.")
               right-mat (Entity "feature" "the second test mat" #() "This mat has room for a separate bridge.")
               shared-mat (Entity "feature" "the shared test mat" #() "There is room on either side for partners.")
               instructions (Entity "item" "the bridge notice" #("notice") "The assignment instructions are written here.")
               role-card (Entity "item" "the turn card" #("turn card") "A card for saying who builds and who writes.")}
              (dfor [index panel] (enumerate panels 1)
                panel (Entity "item" f"card panel {index}" #() "A stiff card panel from the Projects Shelf.")))
    :open-holders {count-ledge "on" yard-post "on" lobby-hook "on" left-mat "on" right-mat "on" shared-mat "on"}
    :fixtures (+ [stock-slip.id yard-marker.id lobby-marker.id instructions role-card] (list panels))
    :details {fox-home.id "Joan has the assignment notice laid out at number 31."
              annex.id "Hal is supervising a lesson setup inside the School Annex."
              projects.id "The stiff panels are still stacked at the Projects Shelf."
              yard.id "In the Stone Yard the two flattest stones have a gap a short bridge could cross."
              lobby.id "The floor stays dry and the wooden test blocks sit level."
              paper-table.id "The Paper Table is clear for changes to tomorrow's lesson."}
    :answers {"what is tomorrow's bridge assignment" lesson-answer
              "where are the card panels" materials-answer
              "where are the test signs" dry-answer
              "where is the stock slip" (fn [world] (at-item world stock-slip.id))
              "where is the turn card" (fn [world] (at-item world role-card))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LessonForTwo
    {"set-out-two-bridges" [["What is tomorrow's bridge assignment?" "builds a separate bridge"]
                           ["Where are the card panels?" "2 panels at the first mat and 2 at the second mat"]
                           ["Where are the test signs?" "Dry Lobby hook points to level mats inside"]
                           ["Where is the stock slip?" "on the counting ledge"]]
     "set-out-one-bridge" [["What is tomorrow's bridge assignment?" "switch the building and recording jobs"]
                          ["Where are the card panels?" "All 4 panels are at the shared mat"]
                          ["Where are the test signs?" "Stone Yard marker shows the outdoor gap"]
                          ["Where is the turn card?" "on the shared test mat"]]}))
