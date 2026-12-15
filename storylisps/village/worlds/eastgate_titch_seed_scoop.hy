"Rain at Titch's Scoop."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "eastgate-titch-seed-scoop")
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray")
      titch (v.fact "eastgate-titch")
      home (v.fact "eastgate-29-east-avenue")
      street (v.fact "east-avenue")
      crossing "gravel-cross"
      space "titch-rain-covered-space"
      board "titch-rain-board"
      curb "titch-rain-curb"
      box "titch-rain-box"
      bench "titch-rain-bench"
      rail "titch-rain-rail"
      roll "titch-rain-roll"
      tray "titch-rain-seed-tray"
      seedlings "titch-rain-seedlings")

(assert (and (= (get jem.fields "pronouns") "they")
             (= (get bina.fields "pronouns") "she")
             (= (get titch.fields "pronouns") "it")))
(assert (and (= (scoop.one "owner") jem.id)
             (scoop.allowed? "shift" jem.id)
             (= (scoop.attribute "base") "tin")))
(assert (and (= (titch.one "owner") jem.id)
             (= (get titch.fields "species") "finch")
             (= (scoop.one "used-with") titch.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (scoop.one "kept-at") home.id)))
(assert (and (= (street.attribute "access") "open")
             (in crossing (street.targets "joins"))
             (in bina.id (jem.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("eastgate-titch-seed-scoop" "jem-nash" "bina-gray"
                     "eastgate-titch" "eastgate-29-east-avenue"
                     "east-avenue" "gravel-cross"))

(defn tray-place [w] (at-item w tray))
(defn scoop-place [w] (at-item w scoop.id))
(defn box-place [w] (at-item w box))
(defn roll-place [w] (at-item w roll))

(defn prediction-state [w]
  (cond
    (in "test-board" w.story)
    "You expected the tray to stay. When Bina tipped the board, the tray slid to the curb."
    (in "predict-board" w.story)
    "You expect the tray to stay on the board when Bina tips it. You haven't tested that yet."
    True
    "You haven't made a prediction about the tray yet."))

(defn seedling-state [w]
  (cond
    (= (.get w.positions tray) bina.id)
    "The seedlings are still on the tray. Bina has the tray, and her hands hide it from view."
    (.here? w seedlings)
    "The seedlings are visible on the seed tray. Their leaves are bent but still attached."
    True
    "The seedlings are on the seed tray, but you can't see them from here."))

(defn shelter-state [w]
  (if (and (= (.get w.positions jem.id) space)
           (= (.get w.positions bina.id) space))
    "Jem and Bina have stepped into the covered space together."
    "Jem and Bina haven't both stepped into the covered space yet."))

(defn plan-state [w]
  (cond
    (in "choose-bench" w.story)
    "You chose the bench for the tray. That choice alone didn't move it."
    (in "choose-hands" w.story)
    "You chose to have Bina hold the tray. That choice alone didn't move it."
    True
    "You haven't chosen where the tray will rest."))

(setv story-type
  (connected-story
    "Rain at Titch's Scoop" street.id
    "A gust catches a board under a small canvas awning on East Avenue. A tray of young plants slides to its edge. Jem Nash catches the board with an elbow; Bina Gray catches her breath. Rain begins to tap the canvas. There is room for both of them under it, but only if the things at their feet can be moved."
    "Help Jem and Bina make room under the awning without losing the young plants."
    {"bench-end" #("tray-on-bench" "The plants rest on the bench while Jem and Bina stand under the canvas.")
     "hands-end" #("tray-in-hands" "Bina holds the tray under the canvas beside Jem.")}

    #((Beat "notice-gust" "notice-gust" jem.id
       "Jem catches the board before it tips any farther. A small brown scoop gleams in their hand, then they set it on the bench beside a roll of canvas. ‘That was close,’ they say in a low voice. ‘I brought Titch's scoop out from its shelf to wipe it. I didn't expect to be making room in a hurry.’ Rain ticks on the awning."
       "Jem set Titch's scoop on the bench."
       :reveal #(#(scoop.id bench))
       :pattern "call attention to the gust with ?thing")

      (Beat "predict-board" "predict-board" bina.id
       "Bina points at the board. ‘If I tip that end, I can get my hand under it,’ she says. You predict that the tray will stay where it is. She looks at the flat bottom and nods. ‘I thought so too. I'll tip it just a little.’ Jem puts a hand near the edge, ready to watch, but the board is still flat."
       "You predicted that the tray would stay on the board."
       :after #("notice-gust")
       :pattern "predict the tray will stay with ?thing")

      (Beat "test-board" "test-board" bina.id
       "Bina tips the board. The tray slides much faster than either of you expected, slips past Jem's hand and lands at the curb with a soft clack. The seedlings shake. Bina sets the board flat again and looks hard at the tray. ‘I was wrong about that,’ she says. ‘Please, let's not tip it again.’ Water is beginning to gather beside the curb."
       "The tray slid from the board to the curb."
       :after #("predict-board")
       :reveal #(#(tray curb))
       :pattern "test the board with ?thing")

      (Beat "rescue-tray" "rescue-tray" bina.id
       "Bina bends at the curb and lifts the tray level with both hands. A drop hangs from one leaf. She sets the tray on a low box just inside the awning and lets out a breath. The leaves are bent, but they are still attached. ‘I promised to bring these young plants along,’ she says. ‘I'd like them to arrive looking like plants.’"
       "Bina moved the tray from the curb to the box."
       :after #("test-board")
       :reveal #(#(tray box))
       :pattern "rescue the plants with ?thing")

      (Beat "shift-scoop" "shift-scoop" jem.id
       "You point to the scoop on the crowded bench. Jem picks up the light tin scoop by its firm grip and places it on the rail. Its round edge makes a quiet tap against the wood. ‘Mine to shift,’ they say with a smile. ‘Titch uses it for seed, and I want it dry before it goes back on the shelf.’ The canvas roll still takes up most of the bench."
       "Jem moved their scoop from the bench to the rail."
       :after #("rescue-tray")
       :reveal #(#(scoop.id rail))
       :pattern "ask ?thing to shift the scoop")

      (Beat "compare-places" "compare-places" bina.id
       "Bina holds her hands over the little leaves without touching them. ‘The box is in the way of our feet,’ she says. ‘We could clear the bench and set the tray there. Or I could hold it while you move the box out.’ Jem glances at the rain. ‘I'd like to get under that canvas with you before my sleeves are wet.’ Neither plan has moved the tray yet."
       "Bina offered the bench or her hands for the tray."
       :after #("shift-scoop")
       :pattern "weigh the two places with ?thing")

      (Beat "choose-bench" "choose-bench" bina.id
       "You choose the bench. Bina follows your pointing hand to the roll of canvas. ‘That will have to come off first,’ she says. Jem tests the rail with a fingertip and finds room beside the scoop. Bina stays beside the box, watching the plants. The tray remains exactly where she set it; choosing the bench has not lifted anything."
       "You chose the bench; the tray remains on the box."
       :after #("compare-places") :group "tray-plan"
       :pattern "choose the bench with ?thing")

      (Beat "move-roll" "move-roll" roll
       "You lift the roll of spare canvas from the bench. It is light but wider than you expected, and one end brushes your sleeve. Jem steadies the scoop while you rest the roll on the rail beside it. The bench is now clear. Bina keeps a hand near the tray on the box and waits for you to make space for her to lift it."
       "You moved the canvas roll from the bench to the rail."
       :after #("choose-bench")
       :reveal #(#(roll rail))
       :pattern "rest ?thing on the rail")

      (Beat "bench-tray" "bench-tray" tray
       "You lift the tray by its two short ends, keeping it level as Bina showed you. The soil gives a little under the stems, but nothing falls out. You set the tray on the clear bench, well back from its edge. Bina bends to see the leaves. ‘That's better than my board,’ she says. The box is empty now, though it still blocks the covered space."
       "You moved the tray from the box to the bench."
       :after #("move-roll")
       :reveal #(#(tray bench))
       :pattern "slide ?thing to the bench")

      (Beat "bench-box" "bench-box" box
       "You grip the empty box at its sides and slide it out to the curb. It makes a low scrape on the paving. Rain spots its top, but there is nothing on it now. Jem steps over to see the space you have cleared, and Bina checks that the tray is still level on the bench. Both can stand under the canvas without crowding the plants."
       "You moved the empty box from the covered space to the curb."
       :after #("bench-tray")
       :reveal #(#(box curb))
       :pattern "clear ?thing from the awning")

      (Beat "bench-end" "bench-end" bina.id
       "Bina steps under the canvas, and Jem joins her. She can see the young plants on the bench without having to hold them. A leaf jumps a little as the rain drums above it. ‘I can take them on when this eases,’ she says. Jem looks at the scoop on the rail and grins. ‘And I can finish wiping that without wearing the rain.’"
       "Jem and Bina took shelter; the tray stays on the bench."
       :after #("bench-box")
       :reveal #(#(jem.id space) #(bina.id space))
       :pattern "share the bench shelter with ?thing")

      (Beat "choose-hands" "choose-hands" bina.id
       "You choose Bina's hands. She spreads her fingers to show how she can support both ends of the tray. ‘I don't mind holding it for a little while,’ she says. ‘Then we can leave the roll where it is.’ Jem looks at the box beneath the tray. It will still have to move before there is space for two people under the canvas."
       "You chose Bina's hands; the tray remains on the box."
       :after #("compare-places") :group "tray-plan"
       :pattern "choose the holding plan with ?thing")

      (Beat "hand-tray" "hand-tray" bina.id
       "Bina lifts the tray from the box and draws it close. Her hands cup its sides, hiding the little plants as she holds it level. ‘I can feel how much it wants to tilt,’ she says. ‘I'll keep both hands here.’ The box is empty now. Jem waits beside the awning while you find a place for the box away from their feet."
       "Bina lifted the tray from the box and holds it."
       :after #("choose-hands")
       :reveal #(#(tray bina.id))
       :pattern "lift the plants with ?thing")

      (Beat "hand-box" "hand-box" box
       "You slide the empty box out to the curb. Its bottom scrapes over the paving, then stops beside the little line of water. Bina keeps the tray close while Jem looks at the space under the canvas. The roll is still on the bench, but the box no longer blocks the way in. ‘That's enough for us to stand,’ Jem says."
       "You moved the empty box to the curb while Bina held the tray."
       :after #("hand-tray")
       :reveal #(#(box curb))
       :pattern "shift ?thing beside the curb")

      (Beat "hand-settle" "hand-settle" bina.id
       "You offer Bina the clear side of the covered space. She turns slowly, keeping both hands around the tray, and steps under the canvas. Jem comes in beside her. The roll remains on the bench and the scoop rests on the rail. Bina cannot show you the leaves without changing her grip, so she keeps holding the tray as it is."
       "Bina and Jem stepped under the awning with Bina holding the tray."
       :after #("hand-box")
       :reveal #(#(bina.id space) #(jem.id space))
       :pattern "make room under canvas for ?thing")

      (Beat "hands-end" "hands-end" jem.id
       "Jem listens to the rain on the canvas and holds out a sleeve for Bina to see. ‘Only a little wet,’ they say. Bina laughs quietly, still holding the tray close. ‘When the rain eases, I'll want both hands for the next part of my walk.’ For now she stays beside Jem, and the plants travel no farther than her hands."
       "Bina keeps the tray in her hands while both people shelter."
       :after #("hand-settle")
       :pattern "wait out the rain with ?thing")

      (Beat "scoop-story" "scoop-story" jem.id
       "Jem tells you about the scoop in their low, easy voice. ‘It's Titch's seed scoop. The tin is light, and that round edge feels good in the hand.’ They had brought it out to wipe it, not to feed Titch in the street. ‘Titch is at home. It has a fine chirp, but I can't hear it over this rain.’"
       "Jem explained why they brought out Titch's scoop."
       :after #("notice-gust")
       :pattern "hear the scoop story from ?thing")

      (Beat "earlier-fall" "earlier-fall" bina.id
       "Bina holds a finger just above the place where the tray slid. ‘I saw the near edge go first,’ she says. ‘Then the whole thing followed. I thought a small tip would give me time to catch it, but it didn't.’ She gives a short laugh at herself. ‘Next time I'll get a hand under the tray before I move the board.’"
       "Bina described what she saw when the tray fell."
       :after #("test-board")
       :pattern "hear about the fall from ?thing")

      (Beat "plant-wish" "plant-wish" bina.id
       "Bina says the plants are young enough that a bent leaf worries her more than a little soil on her sleeve. ‘I want to bring them along as they are, not shake them about again.’ She rubs a spot of soil from one thumb. ‘I'm a painter, not a gardener. I can still tell when something small needs a steady hand.’"
       "Bina explained why she wants the young plants kept level."
       :after #("rescue-tray")
       :pattern "hear the plant wish from ?thing")

      (Beat "rain-sound" "rain-sound" jem.id
       "Jem tilts their head toward the awning. The rain has a quick, light sound there, quite different from the drops on the paving. ‘I was on my way back from the door when the canvas began to lift,’ they say. ‘Bina caught the other side. We didn't plan a visit, but here we are.’ Their quick smile returns."
       "Jem recalled how they and Bina caught the canvas."
       :after #("notice-gust")
       :pattern "listen to the rain with ?thing")

      (Beat "board-lesson" "board-lesson" bina.id
       "Bina points to the board without moving it. ‘It looked flat from where I stood. The tray looked steady too. I didn't think about how easily the bottom could slide.’ She presses her palms together, then lets one hand slip along the other. ‘That was what I missed.’ She looks toward you. ‘Thank you for watching the test with me.’"
       "Bina showed how the tray slipped along the board."
       :after #("test-board")
       :pattern "trace the slide with ?thing"))

    :rooms [street.id crossing home.id]
    :closed [home.id]
    :cast {jem.id street.id bina.id street.id}
    :props {scoop.id jem.id
            space street.id board space curb street.id box space
            bench space rail space roll bench tray board seedlings tray}
    :local {space (Entity "feature" "the covered space" #("covered space" "awning")
                          "A small space under a canvas awning, beside the public path.")
            board (Entity "feature" "the flat board" #("board")
                          "A flat board with a smooth top.")
            curb (Entity "feature" "the curb" #("curb")
                         "The low curb beside the paving.")
            box (Entity "feature" "the low box" #("box")
                        "A low box with a flat top.")
            bench (Entity "feature" "the small bench" #("bench")
                          "A small bench under the canvas.")
            rail (Entity "feature" "the awning rail" #("rail")
                         "A wooden rail along one side of the awning.")
            roll (Entity "feature" "the canvas roll" #("roll" "canvas roll")
                         "A roll of spare canvas.")
            tray (Entity "feature" "the seed tray" #("tray" "seed tray")
                         "A shallow tray with two short ends.")
            seedlings (Entity "feature" "the young plants" #("plants" "seedlings")
                              "Small plants with soft green leaves.")}
    :fixtures [scoop.id space board curb box bench rail roll tray seedlings]
    :open-holders {space "in" board "on" curb "on" box "on"
                   bench "on" rail "on" tray "on"}
    :aliases {jem.id #("jem") bina.id #("bina") scoop.id #("scoop" "seed scoop")}
    :answers {"where is the seed tray" tray-place
              "where is the scoop" scoop-place
              "where is the box" box-place
              "where is the canvas roll" roll-place
              "what was my prediction" prediction-state
              "what can i see of the plants" seedling-state
              "who is under the awning" shelter-state
              "which plan did i choose" plan-state}
    :village v))

(setv common
  #("call attention to the gust with jem"
    "where is the seed tray"
    "predict the tray will stay with bina"
    "where is the seed tray"
    "test the board with bina"
    "where is the seed tray"
    "rescue the plants with bina"
    "where is the seed tray"
    "ask jem to shift the scoop"
    "where is the seed tray"
    "weigh the two places with bina"))

(setv walkthroughs
  {"bench-end"
   (+ common
      #("choose the bench with bina"
        "where is the seed tray"
        "rest the canvas roll on the rail"
        "where is the seed tray"
        "slide the seed tray to the bench"
        "where is the seed tray"
        "clear the low box from the awning"
        "where is the seed tray"
        "share the bench shelter with bina"))
   "hands-end"
   (+ common
      #("choose the holding plan with bina"
        "where is the seed tray"
        "lift the plants with bina"
        "where is the seed tray"
        "shift the low box beside the curb"
        "where is the seed tray"
        "make room under canvas for bina"
        "where is the seed tray"
        "wait out the rain with jem"))})

(setv optional-walkthroughs
  {"bench-end"
   (+ common
      #("hear the scoop story from jem"
        "hear about the fall from bina"
        "hear the plant wish from bina"
        "listen to the rain with jem"
        "trace the slide with bina"
        "choose the bench with bina"
        "where is the seed tray"
        "rest the canvas roll on the rail"
        "where is the seed tray"
        "slide the seed tray to the bench"
        "where is the seed tray"
        "clear the low box from the awning"
        "where is the seed tray"
        "share the bench shelter with bina"))
   "hands-end"
   (+ common
      #("choose the holding plan with bina"
        "where is the seed tray"
        "lift the plants with bina"
        "where is the seed tray"
        "shift the low box beside the curb"
        "where is the seed tray"
        "make room under canvas for bina"
        "hear the scoop story from jem"
        "hear about the fall from bina"
        "hear the plant wish from bina"
        "listen to the rain with jem"
        "trace the slide with bina"
        "what can i see of the plants"
        "wait out the rain with jem"))})
