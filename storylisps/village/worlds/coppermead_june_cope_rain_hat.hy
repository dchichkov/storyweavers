"A small rain test outside 23 Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "june-cope-rain-hat")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      home (v.fact "coppermead-23-bell-green")
      street (v.fact "bell-green")
      road (v.fact "copper-way")
      tray "cope-rain-tray"
      ledge "cope-rain-ledge"
      level "cope-rain-level-stand"
      slope "cope-rain-sloping-stand"
      first-note "cope-rain-first-note"
      left-strip "cope-rain-left-strip"
      right-strip "cope-rain-right-strip"
      cup "cope-rain-cup"
      bottle "cope-rain-bottle")

(assert (and (= (hat.one "owner") june.id)
             (hat.allowed? "shift" june.id)
             (hat.allowed? "lend" june.id)))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "edge") "round")
             (= (get hat.fields "use") "wear")))
(assert (and (= (get june.fields "pronouns") "she")
             (= (get lew.fields "pronouns") "he")
             (in june.id (lew.targets "parent"))))
(assert (and (= (street.attribute "access") "open")
             (in road.id (street.targets "joins"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("june-cope-rain-hat" "june-cope" "lew-cope"
                     "coppermead-23-bell-green" "bell-green" "copper-way"))

(defn hat-place [w]
  (at-item w hat.id))

(defn strip-places [w]
  (+ (at-item w left-strip) " " (at-item w right-strip)))

(defn first-note-state [w]
  (if (in "miss-cup" w.story)
    (+ "June's first drops missed the cup and marked Lew's note. "
       (at-item w first-note))
    "Lew has the first note. June has not tried to catch the drops yet."))

(defn agreement-state [w]
  (if (in "agree-shift" w.story)
    "June agreed that you may shift her hat between the stands for this test. She has not given it away."
    "June has not yet agreed to let you shift her hat."))

(defn prediction-state [w]
  (if (in "predict" w.story)
    "Lew predicted that a level hat would send the drops into one small spot. June thought the water might spread."
    "Lew has not yet made his prediction about the level hat."))

(defn test-state [w]
  (cond
    (in "tilt-pour" w.story)
      (if (in "save-strip" w.story)
        "The tilted test sent the six drops onto the left strip. The right strip stayed dry and is now on the ledge."
        "The tilted test sent the six drops onto the left strip. The right strip is still dry on the tray.")
    (in "level-pour" w.story)
      "In the level test, the six drops reached both strips. Both strips are still on the tray."
    (in "mount-tilt" w.story)
      "The hat is on the sloping stand. The fresh strips have not been tested yet."
    (in "mount-level" w.story)
      "The hat is on the level stand. The fresh strips have not been tested yet."
    (in "choose-tilt" w.story)
      "You chose the tilted test, but the hat has not been moved for it."
    (in "choose-level" w.story)
      "You chose the level test, but the hat has not been moved for it."
    (in "set-strips" w.story)
      "The fresh strips are on the tray, ready for one test."
    True "The fresh strips are not set out yet."))

(setv story-type
  (connected-story
    "June's Two Wet Marks"
    street.id
    "A drop runs off June's green rain hat and lands on Lew's note. ‘I didn't aim there,’ June says, holding the cap above a tray on Bell Green. Lew lifts the note by one corner. He wants to know where the next drops will go. Beside them are a cup, two small stands and a bottle of water. June looks at you. ‘Will you help us find out?’"
    "Predict where the water will go, then try one way of holding June's hat."
    {"level-end" #("two-wet-strips"
                   "The cap rests level above the tray. Both test strips show water, and Lew has a new question about the seam.")
     "tilt-end" #("one-dry-strip"
                  "The cap rests at an angle. One test strip is wet; the other is dry on the ledge.")}
    #(
      (Beat "miss-cup" "catch-first-drop" june.id
        "June holds her cap over the tray and tries to guide two drops into the cup. Lew puts his note beside it to mark where he expects the water to fall. The drops run along the round edge, miss the cup and spot the note instead. ‘Oh!’ June says. Lew lays the wet note on the tray. ‘Your hand was steady. The water wasn't.’"
        "The first drops missed the cup and marked Lew's note."
        :reveal #(#(first-note tray))
        :pattern "catch the first drops with ?thing")

      (Beat "predict" "predict-water" lew.id
        "Lew bends over the note with spots. ‘I thought the water would go straight down. If we hold the cap level and try again, I think it will make one small wet spot.’ June turns the cap so he can see the seam. ‘I think it may spread along there,’ she says. Lew grins at you. ‘One spot or two? Let's find out.’"
        "Lew predicted one small wet spot from a level cap."
        :after #("miss-cup")
        :pattern "predict the water with ?thing")

      (Beat "agree-shift" "agree-hat-shift" june.id
        "June feels the edge of her cap with a thumb. ‘It's nylon. A little clean water is all right, and I can wipe it afterward.’ She lets you shift it between the two stands for one test, but keeps the cap in her hand for now. ‘Please don't take it away. I want to see where the drops go too.’"
        "June agreed to a shift of her hat for the test."
        :after #("predict")
        :pattern "agree on the hat with ?thing")

      (Beat "set-strips" "set-test-strips" lew.id
        "You help Lew lay two fresh paper strips side by side on the tray, with a small gap between them. He moves the first note with spots onto the ledge so it won't be mistaken for a new result. ‘Left and right,’ he says, pointing. June holds the cap above the stands; neither fresh strip has any water on it yet."
        "The two fresh strips are on the tray and the first note is on the ledge."
        :after #("agree-shift")
        :reveal #(#(left-strip tray) #(right-strip tray) #(first-note ledge))
        :pattern "set the test strips with ?thing")

      (Beat "method" "settle-drop-method" june.id
        "June points to the small gap between the strips. The front of either stand will hold the cap over it. ‘Six drops, onto the same place by the seam,’ she says. ‘We'll keep the tray where it is. We can set the cap level or tilt it toward the left strip, but let's choose one for these papers.’ Lew holds the bottle ready."
        "June settled the place and number of drops for one test."
        :after #("set-strips")
        :pattern "settle the drop method with ?thing")

      (Beat "choose-level" "choose-level-test" lew.id
        "You choose the level stand. Lew gives a quick nod. ‘That's the one I guessed about. I still think we'll get one small spot.’ June holds the cap while you point out the stand. The cap has not moved onto it yet, and the two strips lie untouched on the tray. Lew keeps his fingers clear of the paper."
        "The level test was chosen; the hat has not moved."
        :after #("method") :group "stand-choice"
        :pattern "choose the level test with ?thing")

      (Beat "mount-level" "mount-level-cap" june.id
        "June passes you the cap for the agreed shift. You set it on the level stand, with its front edge above the gap between the strips. It rocks once, then rests. June checks the seam and gives a small nod. Lew crouches at the side of the tray. ‘Now we can see both papers without reaching under it,’ he says."
        "The hat was moved onto the level stand."
        :after #("choose-level")
        :reveal #(#(hat.id level))
        :pattern "mount the level cap with ?thing")

      (Beat "level-pour" "count-level-drops" lew.id
        "Lew counts while you tip six small drops from the bottle onto the cap by the seam. For a moment the water shines in one place. Then it runs along the edge in two thin lines. One drop lands on the left strip, then another on the right. Lew's mouth falls open. ‘Two spots! I was so sure about one.’"
        "The level test left water on both strips."
        :after #("mount-level")
        :pattern "count the level drops with ?thing")

      (Beat "trace-level" "trace-level-water" june.id
        "June points without touching the papers. ‘Look at the little trails from the seam to the edge. They parted there.’ Lew leans closer and sees a wet mark on each strip. ‘Less water on either one than I expected,’ he says, ‘but neither is dry.’ June smiles. ‘Your one spot was a good guess. Now we've seen what happened this time.’"
        "June and Lew followed the two wet marks from the level test."
        :after #("level-pour")
        :pattern "trace the level water with ?thing")

      (Beat "level-end" "finish-level-test" lew.id
        "Lew holds his hands beside the tray, careful not to cover either mark. ‘I want to draw those trails later,’ he says. ‘I wouldn't have known to look for two.’ June leaves the cap on the level stand for him to see. She reaches for the wiping cloth in her pocket, then waits while he takes one more look."
        "The level cap and both wet strips remain in place."
        :after #("trace-level")
        :pattern "finish the level test with ?thing")

      (Beat "choose-tilt" "choose-tilted-test" lew.id
        "You choose the sloping stand. Lew looks from it to the left strip. ‘That will make a bigger wet patch on one side, won't it?’ June says it may. He considers the other strip, then smiles. ‘All right. I want to see if the right one can stay dry.’ June still holds the cap; choosing has not moved it."
        "The tilted test was chosen; the hat has not moved."
        :after #("method") :group "stand-choice"
        :pattern "choose the tilted test with ?thing")

      (Beat "mount-tilt" "mount-tilted-cap" june.id
        "June passes you the cap for the agreed shift. You set it on the sloping stand with its lower edge above the left strip. The cap settles against the small raised side of the stand. Lew brings his eye down to the level of the tray. ‘The right paper is still under the edge,’ he says. ‘It isn't hidden away.’"
        "The hat was moved onto the sloping stand."
        :after #("choose-tilt")
        :reveal #(#(hat.id slope))
        :pattern "mount the tilted cap with ?thing")

      (Beat "tilt-pour" "count-tilted-drops" lew.id
        "Lew counts while you tip six small drops onto the cap by the seam. The water joins and runs down toward the lower edge. It lands on the left strip in a broad wet patch. Lew reaches toward the right strip, stops, and looks from its far end. ‘That one looks dry. The other one has more water on it than I wanted, though.’"
        "The tilted test made a broad wet patch on the left strip."
        :after #("mount-tilt")
        :pattern "count the tilted drops with ?thing")

      (Beat "save-strip" "save-dry-strip" lew.id
        "You lift the right strip by its dry end and place it on the ledge beside the first note. Lew turns it over: no water mark shows on either side. The left strip stays on the tray, with its broad patch easy to see. ‘A bigger mess there,’ he says, pointing left, ‘but this is the paper I wanted to save.’"
        "The dry right strip was moved to the ledge."
        :after #("tilt-pour")
        :reveal #(#(right-strip ledge))
        :pattern "save the dry strip with ?thing")

      (Beat "tilt-end" "finish-tilted-test" june.id
        "June studies the wet patch and the strip on the ledge. ‘I thought the larger patch would be a problem,’ she says. ‘But it left you a dry place to write.’ Lew picks up a pencil and holds it above the saved paper. ‘I'll use this side.’ June leaves the cap on the sloping stand while he begins."
        "The tilted cap remains on its stand and the dry strip on the ledge."
        :after #("save-strip")
        :pattern "finish the tilted test with ?thing")

      (Beat "edge-talk" "discuss-round-edge" june.id
        "June turns one hand in a small oval. ‘The edge goes all the way around. That doesn't mean every drop will take the same route.’ She says the gray trim makes the wet line easier for her to see against the green cap. ‘I nearly missed it when I was watching the cup. Lew was the one looking at the paper.’"
        "June described what she noticed about the edge of the cap."
        :after #("miss-cup")
        :pattern "discuss the round edge with ?thing")

      (Beat "first-witness" "hear-first-witness" lew.id
        "‘I saw two drops leave the edge,’ Lew says. He holds up two fingers, then lets them fall apart. ‘I didn't see all of their way across the cap. I was watching the cup because June said she'd try to catch them there.’ He laughs softly. ‘The note told me more than the cup did.’"
        "Lew described what he saw in the first attempt."
        :after #("miss-cup")
        :pattern "hear the first witness from ?thing")

      (Beat "seam-talk" "discuss-cap-seam" june.id
        "June draws a short line in the air. ‘The seam gives us a place to aim at each time. It doesn't tell us where the water has to go.’ She says she would rather watch the edge than guess from the top alone. Her voice is quiet, but she waits until Lew looks up before she finishes."
        "June explained why she chose the seam as a place to aim."
        :after #("agree-shift")
        :pattern "discuss the cap seam with ?thing")

      (Beat "paper-wish" "hear-paper-wish" lew.id
        "Lew rubs a finger over the dry back of his hand. ‘I want a piece of paper I can still write on. A little water on the other one doesn't trouble me as much.’ He gives June a sideways look. ‘You want to know where the water goes. I want to keep a note. We can both watch for that.’"
        "Lew explained why a dry piece of paper matters to him."
        :after #("miss-cup")
        :pattern "hear the paper wish from ?thing")

      (Beat "six-talk" "discuss-six-drops" lew.id
        "‘Six is enough to see, but not a whole bottle,’ Lew says. He taps six times on his knee, counting under his breath. ‘We have to count the drops we put on, not the marks we get out. One drop can join another before it falls.’ June nods at the bottle. ‘You count; I'll watch the edge.’"
        "Lew distinguished the drops added from the marks made."
        :after #("method")
        :pattern "discuss six drops with ?thing")

      (Beat "hat-care" "discuss-hat-care" june.id
        "June takes a soft cloth from her pocket and shows you one corner. ‘I'll wipe my cap after we're done. I use it for rain, but I don't want to leave it wet on its hook.’ She folds the cloth again. Lew asks whether he can feel the nylon later. ‘Ask me when we're finished,’ she says."
        "June described how she plans to care for her hat."
        :after #("agree-shift")
        :pattern "discuss hat care with ?thing")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {june.id street.id lew.id street.id}
    :props {hat.id june.id
            tray street.id ledge street.id
            level street.id slope street.id
            first-note lew.id left-strip None right-strip None
            cup street.id bottle street.id}
    :local {
      tray (Entity "feature" "the test tray" #("tray")
                   "A shallow tray with space for two strips of paper.")
      ledge (Entity "feature" "the dry ledge" #("ledge")
                    "A small dry ledge beside the tray.")
      level (Entity "feature" "the level stand" #("level stand")
                    "A stand that can hold the cap level above the tray.")
      slope (Entity "feature" "the sloping stand" #("sloping stand" "tilted stand")
                    "A stand with one raised side, beside the tray.")
      first-note (Entity "feature" "the first note" #("first note" "note")
                         "Lew's first piece of paper for watching the drops.")
      left-strip (Entity "feature" "the left strip" #("left strip")
                         "A narrow paper strip for the test.")
      right-strip (Entity "feature" "the right strip" #("right strip")
                          "A narrow paper strip for the test.")
      cup (Entity "feature" "the small cup" #("cup")
                  "A small cup beside the tray.")
      bottle (Entity "feature" "the water bottle" #("bottle")
                     "A bottle for adding small drops of water.")
      }
    :fixtures [hat.id tray ledge level slope first-note left-strip right-strip cup bottle]
    :open-holders {tray "on" ledge "on" level "on" slope "on"}
    :aliases {june.id #("june") lew.id #("lew") hat.id #("rain hat" "hat" "cap")}
    :answers {
      "where is the hat" hat-place
      "where are the test strips" strip-places
      "what happened to the first note" first-note-state
      "what has june agreed" agreement-state
      "what did lew predict" prediction-state
      "what happened in the test" test-state}
    :village v))

(setv questions
  #("where is the hat"
    "where are the test strips"
    "what happened to the first note"
    "what has june agreed"
    "what did lew predict"
    "what happened in the test"))

(setv common
  (+ #("catch the first drops with june")
     questions
     #("predict the water with lew"
       "agree on the hat with june")
     questions
     #("set the test strips with lew cope")
     questions
     #("settle the drop method with june")))

(setv level-route
  (+ #("choose the level test with lew")
     questions
     #("mount the level cap with june cope")
     questions
     #("count the level drops with lew")
     questions
     #("trace the level water with june"
       "finish the level test with lew")))

(setv tilt-route
  (+ #("choose the tilted test with lew")
     questions
     #("mount the tilted cap with june")
     questions
     #("count the tilted drops with lew")
     questions
     #("save the dry strip with lew")
     questions
     #("finish the tilted test with june")))

(setv walkthroughs
  {"level-end" (+ common level-route)
   "tilt-end" (+ common tilt-route)})

(setv optional-walkthroughs
  {"level-end"
   (+ common
      #("discuss the round edge with june"
        "hear the first witness from lew"
        "discuss the cap seam with june"
        "hear the paper wish from lew"
        "discuss six drops with lew"
        "discuss hat care with june"
        "go to copper way"
        "go to bell green")
      level-route)
   "tilt-end"
   (+ common
      #("hear the paper wish from lew"
        "discuss the cap seam with june"
        "discuss the round edge with june"
        "hear the first witness from lew"
        "discuss six drops with lew"
        "discuss hat care with june")
      tilt-route)})
