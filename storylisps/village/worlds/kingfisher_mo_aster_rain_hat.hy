"Mo Aster tests a drop on their rain hat."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "mo-aster-rain-hat")
      mo (v.fact "mo-aster")
      liv (v.fact "liv-aster")
      home (v.fact "kingfisher-23-leat-road")
      road (v.fact "leat-road")
      board "aster-drop-board"
      tray "aster-drop-tray"
      dropper "aster-drop-dropper"
      drop "aster-drop-water")

(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.one "owner") mo.id)))
(assert (hat.allowed? "shift" mo.id))
(assert (and (= (get mo.fields "pronouns") "they")
             (= (get liv.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))

(setv entry-room road.id
      anchor-facts #("mo-aster-rain-hat" "mo-aster" "liv-aster"
                     "kingfisher-23-leat-road" "leat-road"))

(defn hat-place [w]
  (at-item w hat.id))

(defn dropper-place [w]
  (at-item w dropper))

(defn prediction [w]
  (if (in "predict-curb" w.story)
    "You predicted that the next drop would travel toward the curb again."
    "You have not made a prediction about the next drop."))

(defn test-plan [w]
  (cond
    (in "choose-tilt" w.story)
      "You chose the sloping board. Mo can turn the hat so the low end faces away from the curb."
    (in "choose-level" w.story)
      "You chose the level tray. Mo can set the hat inside it with its opening up."
    (in "plan-test" w.story)
      "The sloping board and the level tray offer two different tests. You have not chosen one."
    True
      "You have not settled on a test yet."))

(defn drop-state [w]
  (cond
    (in "tilt-watch" w.story)
      "The test drop ran off the hat onto the sloping board, away from the curb."
    (in "tilt-release" w.story)
      "The test drop is on the hat. You have not watched where it goes yet."
    (in "level-wait" w.story)
      "The test drop stayed in the low part of the hat, with its opening up, during the wait."
    (in "level-release" w.story)
      "The test drop is on the inside of the hat. You have not waited to see what it does."
    True
      "There is no test drop yet. The earlier drop ran toward the curb."))

(defn first-drop [w]
  (if (in "notice-drop" w.story)
    "Mo saw the first drop follow the seam toward the curb and fall onto the paving. It is not the test drop."
    "A first drop has just run along the seam toward the curb and fallen onto the paving."))

(setv story-type
  (connected-story
    "Mo and the Drop That Changed Ends"
    road.id
    "A drop runs along the seam of Mo's cream rain hat and falls onto the paving toward the curb. Mo looks closely at the little wet spot. ‘I thought the seam would stop it!’ Liv crouches beside them, holding a shallow tray. Mo has a drop dispenser in one hand and the hat in the other. A short board rests at a slope nearby."
    "Make a prediction, then test the next drop with Mo."
    {"tilt-end" #("drop-ran" "The hat rests on the sloping board, and the test drop is on the board below it.")
     "level-end" #("drop-stayed" "The hat rests with its opening up in the level tray, with the test drop inside it.")}
    #((Beat "notice-drop" "notice-drop" mo.id
       "Mo points to the wet spot on the paving. ‘It went this way, right along here, and then off!’ They hold the hat up so you can see its seam. Liv says she saw the same drop, though she did not see it land on the hat. Mo had thought the seam would stop it. Now they want to know where another drop will go."
       "Mo noticed that the first drop passed along the seam."
       :pattern "ask ?thing about the drop")

      (Beat "predict-curb" "predict-curb" mo.id
       "You point toward the curb. ‘I think the next drop will go that way too.’ Mo follows your finger and gives a quick smile. ‘Even if we turn my hat?’ they ask. You say that is your prediction, not something you know yet. Liv keeps the tray level in her hands; nobody has moved the hat to either support."
       "The visitor predicted that the next drop would travel toward the curb."
       :after #("notice-drop")
       :pattern "predict the same end with ?thing")

      (Beat "lend-dropper" "lend-dropper" mo.id
       "Mo offers you the drop dispenser. ‘You can make the next drop. I want to move my hat myself.’ A little water is still inside the drop dispenser. You take it, and Mo keeps hold of the cream cap. Liv points out the narrow tip: one gentle press should give you a small drop rather than a splash across the whole hat."
       "Mo lent the drop dispenser while keeping their hat."
       :after #("predict-curb")
       :reveal #(#(dropper "pack"))
       :pattern "ask ?thing for the dropper")

      (Beat "plan-test" "plan-test" liv.id
       "Liv sets the tray on the paving. ‘We have two ways to try this,’ she says. ‘The board slopes down away from the curb. Or Mo could turn the hat opening up in the level tray.’ Mo looks from one to the other. ‘One drop,’ they say. ‘I want to see it, not just hear where it went.’ The hat is still in their hand."
       "Liv offered a sloping test and a level test."
       :after #("lend-dropper")
       :pattern "plan the test with ?thing")

      (Beat "choose-tilt" "choose-tilt" mo.id
       "You choose the sloping board. Mo points to its lower end, away from the curb. ‘I can turn the hat around before I set it there,’ they say. Liv agrees to watch from the side while you use the drop dispenser. Mo has not put the hat down yet; they wait until you are ready to see which way it faces."
       "The visitor chose the sloping board."
       :after #("plan-test") :group "test-choice"
       :pattern "choose the slope with ?thing")

      (Beat "tilt-set" "tilt-set" mo.id
       "Mo turns the hat around and sets it on the board, outside up. The board is higher at the curb end, so the hat now slopes down toward the house side. Mo keeps a finger beside the edge to stop it sliding. ‘The same seam, but not the same way round,’ they say. The little wet spot from the first drop is still on the paving."
       "Mo placed the turned hat on the sloping board."
       :after #("choose-tilt")
       :reveal #(#(hat.id board))
       :pattern "turn the hat with ?thing")

      (Beat "tilt-release" "tilt-release" hat.id
       "You hold the drop dispenser over the high end of the seam and press gently. One clear drop touches the nylon. It shines against the cream surface, small enough that Mo leans close to see it. ‘There!’ they say. Liv asks you to keep watching the drop rather than the wet spot left by the first one. Your hand is clear of the hat."
       "The visitor released a test drop onto the sloping hat."
       :after #("tilt-set") :carry #(dropper)
       :reveal #(#(drop hat.id))
       :pattern "release the tilted drop onto ?thing")

      (Beat "tilt-watch" "tilt-watch" mo.id
       "The drop runs down the seam, away from the curb. At the edge it slips off the hat and comes to rest on the board. Mo's mouth opens. ‘The other way!’ Liv points out the high end of the board. Your prediction was for the curb; this drop went the other way. Mo keeps their finger beside the hat, not on the water."
       "The test drop ran off the hat onto the board."
       :after #("tilt-release")
       :reveal #(#(drop board))
       :pattern "watch the slope with ?thing")

      (Beat "tilt-end" "tilt-end" mo.id
       "Mo looks from the drop on the board to the seam above it. ‘I thought the seam would stop the first one. Then you thought this one would go to the curb.’ They turn their hand over, showing the change in direction. Liv smiles. ‘We can see where this one went.’ Mo leaves the hat on the board for another look."
       "Mo left the hat on the sloping board."
       :after #("tilt-watch")
       :pattern "finish the slope test with ?thing")

      (Beat "choose-level" "choose-level" mo.id
       "You choose the level tray. Mo turns the hat in their hands but does not put it down yet. ‘Opening up, like a little bowl?’ they ask. Liv nods and points to the middle of the tray. You still have the drop dispenser, and Mo still has the hat. The next drop will have a different surface to meet from the first one."
       "The visitor chose the level tray."
       :after #("plan-test") :group "test-choice"
       :pattern "choose the level tray with ?thing")

      (Beat "level-set" "level-set" mo.id
       "Mo sets the hat opening up in the middle of the tray. Its soft sides make a shallow hollow, and the tray keeps it from rolling onto its edge. Liv crouches to bring her eyes level with the rim. ‘I can see inside from here,’ she says. Mo takes their hand away. The hat stays where they placed it."
       "Mo placed the hat with its opening up in the level tray."
       :after #("choose-level")
       :reveal #(#(hat.id tray))
       :pattern "settle the hat with ?thing")

      (Beat "level-release" "level-release" hat.id
       "You hold the drop dispenser just inside the rim and press once. A clear drop lands on the inner surface of the hat. Mo puts their hands on their knees and peers into the hollow. Liv watches too, without tipping the tray. The drop is small, but its bright edge shows against the cream nylon. Now there is something to wait for."
       "The visitor released a test drop into the hat with its opening up."
       :after #("level-set") :carry #(dropper)
       :reveal #(#(drop hat.id))
       :pattern "release the level drop onto ?thing")

      (Beat "level-wait" "level-wait" liv.id
       "You wait with Liv and Mo. The drop settles in the low part of the hollow; it does not run toward the curb. Mo tilts their head, then laughs. ‘It didn't go to either end!’ Liv says the hat is held differently this time. Mo looks at the seam again, with the drop still visible inside the cap with its opening up."
       "The test drop stayed in the hollow during the wait."
       :after #("level-release")
       :pattern "wait for the level drop with ?thing")

      (Beat "level-end" "level-end" mo.id
       "Mo keeps their hands beside the tray. ‘I want to see how long I can still see it,’ they say. Liv makes room for them to crouch closer. Your prediction was that the drop would travel toward the curb, but this one stayed in the hollow during your wait. The hat remains in the tray, opening up, with its small bright drop inside."
       "Mo left the hat with its opening up in the tray."
       :after #("level-wait")
       :pattern "finish the level test with ?thing")

      (Beat "first-witness" "first-witness" liv.id
       "‘I saw it running, not landing,’ Liv says. She traces a short line in the air toward the curb. ‘By the time I looked, the first drop was already on the seam.’ Mo says they saw it fall from the drop dispenser before that. Liv grins at them. ‘Then you saw a little more of the beginning than I did.’"
       "Liv described which part of the first drop she saw."
       :after #("notice-drop")
       :pattern "ask ?thing what she saw")

      (Beat "hat-detail" "hat-detail" mo.id
       "Mo tells you about the hat they brought outside. ‘It's mine. The edge goes all the way round, and it fits my hand here.’ They curl their fingers to show you the size without reaching for the hat. ‘It doesn't have a picture on it. I like the gray bit.’ Liv says the pale nylon is easy to see against the paving."
       "Mo described their small cream hat."
       :after #("notice-drop")
       :pattern "ask ?thing about the hat")

      (Beat "seam-detail" "seam-detail" liv.id
       "Liv draws two lines together with her fingers. ‘A seam joins parts of the hat,’ she says. ‘I saw the first drop follow it, but I wouldn't call it a wall.’ Mo presses their lips together, then smiles. ‘I called it a wall in my head.’ Liv says that was a good thing to tell the others, because now they know what surprised Mo."
       "Liv and Mo discussed the seam and Mo's first idea."
       :after #("notice-drop")
       :pattern "ask ?thing about the seam")

      (Beat "support-detail" "support-detail" liv.id
       "Liv points out the two supports without moving either one. The short board has a high end by the curb and a low end toward the house side. The shallow tray rests level on the paving. ‘The same drop dispenser can reach either,’ she says. Mo likes that the tray has a rim; Liv likes that the slope is easy to see."
       "Liv compared the board and the tray."
       :after #("plan-test")
       :pattern "compare the supports with ?thing")

      (Beat "drop-detail" "drop-detail" mo.id
       "‘A big splash would be hard to follow,’ Mo says. They hold up one finger. ‘One little drop. I can keep my eyes on that.’ Liv says that is why they brought the drop dispenser out with the hat. Mo remembers the first drop falling from its tip and says it was small too, though it made a clear spot on the paving."
       "Mo explained why they wanted one small drop."
       :after #("notice-drop")
       :pattern "ask ?thing about one drop")

      (Beat "hook-detail" "hook-detail" mo.id
       "Mo says they took their hat from its hook before coming outside. ‘I didn't want it left in the rain,’ they add, then laugh at the name rain hat. Liv says a hat can be brought out to look at as well as to wear. Mo likes being the person who decides where their own hat goes during the test."
       "Mo recalled bringing their hat from its hook."
       :after #("notice-drop")
       :pattern "ask ?thing where the hat came from")

      (Beat "direction-detail" "direction-detail" liv.id
       "Liv points toward the curb, then toward the house side of the path. ‘Those are the directions we can use,’ she says. ‘If we only say left, it changes when we turn around.’ Mo turns around once and tries it. ‘My left changed!’ Liv laughs. Neither of them needs to move the board or the tray to agree on the words."
       "Liv and Mo chose clear words for the two directions."
       :after #("notice-drop")
       :pattern "agree on directions with ?thing"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {mo.id road.id liv.id road.id}
    :props {hat.id mo.id
            board road.id
            tray road.id
            dropper mo.id
            drop None}
    :local {board (Entity "feature" "the sloping board" #("board")
                   "A short board slopes down from the curb end toward the house side.")
            tray (Entity "feature" "the level tray" #("tray")
                  "A shallow tray rests level on the paving.")
            dropper (Entity "item" "the dropper" #("dropper")
                     "A small drop dispenser with a narrow tip.")
            drop (Entity "feature" "the test drop" #("test drop")
                  "A small, clear drop of water.")}
    :fixtures [hat.id board tray drop]
    :open-holders {board "on" tray "in" hat.id "on"}
    :aliases {mo.id #("mo")
              liv.id #("liv")
              hat.id #("rain hat" "hat")}
    :answers {"where is mos hat" hat-place
              "where is the dropper" dropper-place
              "what did i predict" prediction
              "what is the test plan" test-plan
              "where is the test drop" drop-state
              "what happened to the first drop" first-drop}
    :village v))

(setv common
  #("ask mo about the drop"
    "what happened to the first drop"
    "where is mos hat"
    "where is the dropper"
    "predict the same end with mo"
    "what did i predict"
    "ask mo for the dropper"
    "where is the dropper"
    "plan the test with liv"
    "what is the test plan"))

(setv tilted
  #("choose the slope with mo"
    "what is the test plan"
    "where is mos hat"
    "turn the hat with mo"
    "where is mos hat"
    "where is the test drop"
    "release the tilted drop onto rain hat"
    "where is the test drop"
    "watch the slope with mo"
    "where is the test drop"
    "where is mos hat"
    "finish the slope test with mo"))

(setv level
  #("choose the level tray with mo"
    "what is the test plan"
    "where is mos hat"
    "settle the hat with mo"
    "where is mos hat"
    "where is the test drop"
    "release the level drop onto rain hat"
    "where is the test drop"
    "wait for the level drop with liv"
    "where is the test drop"
    "where is mos hat"
    "finish the level test with mo"))

(setv walkthroughs
  {"tilt-end" (+ common tilted)
   "level-end" (+ common level)})

(setv optional-walkthroughs
  {"tilt-end"
   (+ common
      #("ask liv what she saw"
        "ask mo about the hat"
        "ask liv about the seam"
        "compare the supports with liv"
        "ask mo about one drop"
        "ask mo where the hat came from"
        "agree on directions with liv")
      tilted)
   "level-end"
   (+ common
      #("ask mo where the hat came from"
        "ask liv what she saw"
        "agree on directions with liv"
        "compare the supports with liv")
      level)})
