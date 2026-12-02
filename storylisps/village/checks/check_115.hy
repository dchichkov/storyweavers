"The Mark Made with a Dibber. Rosa and Femi test a guide in actual soil."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      femi-mat (village.fact "hazelcross-29-hazel-crescent-doormat")
      square (village.fact "femi-blake-square")
      satchel (village.fact "femi-blake-satchel")
      hat (village.fact "femi-blake-rain-hat")
      pencil (village.fact "femi-blake-pencil")
      rimmer (village.fact "hazelcross-rimmer")
      spoon (village.fact "hazelcross-rimmer-food-spoon")
      rosa-mat (village.fact "hazelcross-31-clock-lane-doormat")
      dibber (village.fact "rosa-dale-sowing-dibber")
      cloth-bag (village.fact "rosa-dale-cloth-bag")
      femi (village.one square.id "owner")
      rosa (village.one dibber.id "owner")
      home (village.one femi.id "home")
      rosa-home (village.one rosa.id "home")
      crescent (village.one home.id "street")
      clock (village.one rosa-home.id "street")
      period "spring-morning"
      hook "rosa-planting-hook"
      shelf "rosa-tank-shelf"
      tank "rimmers-tank"
      surface "rimmers-tank-surface"
      bed "rosas-short-window-box"
      second-bed "rosas-wide-sample-box"
      sample "rosas-first-dibber-mark"
      wooden-rule "femis-fixed-wooden-guide"
      card "rosas-adjustable-paper-guide"
      narrow "first-row-spacing"
      wide "alternate-wide-spacing")

(assert (= (get rosa.fields "role") "gardener"))
(assert (= (get femi.fields "role") "carpenter"))
(assert (in clock.id (crescent.targets "joins")))
(assert (= (rimmer.one "owner") rosa.id))
(assert (= (rimmer.one "home") rosa-home.id))
(assert (= (spoon.one "used-with") rimmer.id))
(assert (= (get rimmer.fields "species") "fish"))
(for [[item owner place slot] [[femi-mat home home "floor"] [square femi home "hook"]
                               [satchel femi home "hook"] [hat femi home "hook"] [pencil femi home "desk"]
                               [spoon rosa rosa-home "shelf"] [rosa-mat rosa-home rosa-home "floor"]
                               [dibber rosa rosa-home "hook"] [cloth-bag rosa rosa-home "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot))))
(assert (not (spoon.allowed? "take" femi.id)))
(assert (not (dibber.allowed? "take" femi.id)))
(assert (not (rosa-mat.allowed? "shift" rosa.id)))

(defn spacing-answer [world]
  (cond
    (and (= (.get world.positions wooden-rule) bed) (= (.get world.positions narrow) bed))
      "The short box has one row of four evenly spaced holes and a wooden guide to match."
    (and (= (.get world.positions card) cloth-bag.id)
         (= (.get world.positions narrow) bed) (= (.get world.positions wide) second-bed))
      "Rosa tested a narrow row and a wider row. Both spacings are marked on the folding guide."
    (= (.get world.positions sample) bed)
      "Rosa has made one trial hole. The next spacing is still to be decided."
    True "You haven't tried the first hole yet."))

(defn fish-answer [world]
  (if (and (= (.get world.positions rimmer.id) surface) (= (.get world.positions spoon.id) shelf))
    "Rosa fed Rimmer in its own tank and put the spoon back."
    "Rimmer is in the tank. Rosa hasn't put the morning flakes in yet."))

(setv MarkMadeWithADibber
  (connected-story
    "The Mark Made with a Dibber" home.id
    "You're Femi Blake. Rosa asked you to make a guide for planting a short box. Yesterday she showed you a row by drawing four holes on a scrap. Today, looking from one end of the box to the other, she has started to say things like this gap wants to be wider. You've brought a square, enough wood for a fixed guide, and enough paper to try her way."
    "Try Rosa's two box widths and make a guide she can use after the first hole."
    {"plant-the-even-row" #("four-holes-in-the-short-box" "Rosa makes the last mark without looking at you. “This part suits this box,” she says. She turns the guide over before leaving it where she'll see it tomorrow.")
     "try-the-changeable-guide" #("a-pattern-for-two-widths" "Rosa folds the long side down until the paper fits in her bag. Before it goes in she tries opening it at the wide marks with one hand. “That'll be my first job when I see another box.”")}
    #((Beat "pack-the-square" "pack-for-number-31" femi-mat.id
        (+ "There's still a little soil on the " (femi-mat.attribute "base" period) " mat from yesterday's visit. "
           "You wipe it to one side and take your square and pencil. You fetch the " (satchel.attribute "hue" period) " satchel from its hook. "
           "You pull on your rain hat at the door. The scrap of wood fits under the flap with the folded paper.")
        "Femi packed his square, pencil and satchel and put on his rain hat."
        :reveal #(#(square.id "pack") #(pencil.id "pack") #(hat.id "pack") #(satchel.id "pack"))
        :pattern "pack the tools beside ?thing")
      (Beat "wait-for-the-flakes" "give-rosa-a-minute" rosa.id
        (+ "At number 31 you wipe your shoes on Rosa's " (rosa-mat.attribute "base" period) " mat. "
           "She tips a pinch of flakes from her " (spoon.attribute "base" period) " spoon into Rimmer's tank. "
           "The fish rises when the first flake touches. Rosa puts the spoon back and turns around. "
           "“The box is out here. Please don't put the square on the tank lid.”")
        "Rosa fed Rimmer in its tank, left the spoon on her shelf and brought Femi to the boxes."
        :after #("pack-the-square") :reveal #(#(rimmer.id surface) #(spoon.id shelf))
        :pattern "wait for ?thing to feed rimmer")
      (Beat "see-rosas-first-mark" "check-the-first-hole" dibber.id
        (+ "Rosa brings her " (cloth-bag.attribute "hue" period) " bag for scraps, then puts the "
           (dibber.attribute "base" period) " dibber into the soil once. “The first one is easy,” she says. "
           "You set the square along the short edge and put a little pencil tick on the trial board. "
           "She takes the dibber out without widening the hole.")
        "Rosa made a trial hole and Femi marked a straight line along the short box."
        :after #("wait-for-the-flakes") :carry #(square.id pencil.id)
        :reveal #(#(sample bed) #(cloth-bag.id rosa.id)) :pattern "measure the first mark made by ?thing")
      (Beat "compare-two-boxes" "test-a-spacing-on-both" rosa.id
        "You put your scrap in the short box first. The marks leave enough room for four places. In the wider box the last mark is a long way from the end. Rosa holds the pencil above that spare bit. “I can use a guide that stays here,” she says, “or one that tells me how far to move it over there.”"
        "Rosa and Femi compared a fixed guide for the short box with a folding guide for both widths."
        :after #("see-rosas-first-mark") :carry #(square.id pencil.id)
        :pattern "compare the box widths with ?thing")
      (Beat "cut-the-fixed-guide" "choose-the-even-four" rosa.id
        "You ask where Rosa wants to begin in the short box. She chooses the end by the wall so she can start the same way tomorrow. You mark four evenly spaced notches in the board and show her which side fits against the edge. She turns it around once before choosing the clearer side to face up."
        "Femi made a four-notch guide for the short box and Rosa chose its starting end."
        :after #("compare-two-boxes") :group "spacing"
        :reveal #(#(wooden-rule bed)) :pattern "make a fixed guide with ?thing")
      (Beat "plant-the-even-row" "test-the-four-notches" bed
        "Rosa presses the dibber down at each notch while you hold the board still. At the last hole she stops and counts again from the other end. You put the guide beside the four holes, and she hangs her dibber up."
        "Rosa made four evenly spaced holes and kept the fixed guide with the box."
        :after #("cut-the-fixed-guide") :reveal #(#(narrow bed) #(dibber.id hook))
        :pattern "test the fixed spacing in ?thing")
      (Beat "draw-a-folding-guide" "choose-the-two-spacings" rosa.id
        "Rosa holds the folded paper by the near end. You use the square and pencil to put the starting marks on one side, and Rosa puts a second set on the flap for the longer gap. The two sides will read separately when the paper opens."
        "Femi and Rosa made a folding guide with distinct narrow and wide marks."
        :after #("compare-two-boxes") :group "spacing" :carry #(square.id pencil.id)
        :reveal #(#(card "pack")) :pattern "draw both sets of marks with ?thing")
      (Beat "try-the-changeable-guide" "test-both-folds" second-bed
        "Rosa makes a short test row in one box, then opens the flap and makes a wider row in the other. At the end she tries holding the paper from the other side, so she'll know which mark to use if someone brings a box round backwards. She tucks the guide in her own bag and puts the dibber back."
        "Rosa tested both spacing patterns and kept the folded guide for the next box."
        :after #("draw-a-folding-guide") :carry #(card)
        :reveal #(#(narrow bed) #(wide second-bed) #(card cloth-bag.id) #(dibber.id hook))
        :pattern "test the folding guide in ?thing"))
    :rooms [home.id crescent.id clock.id rosa-home.id]
    :cast {rosa.id rosa-home.id rimmer.id tank}
    :props {femi-mat.id None square.id None satchel.id None hat.id None pencil.id None
            spoon.id shelf rosa-mat.id None dibber.id hook cloth-bag.id hook tank rosa-home.id
            surface tank shelf rosa-home.id hook rosa-home.id bed rosa-home.id second-bed rosa-home.id
            sample None wooden-rule None card None narrow None wide None}
    :local {hook (Entity "feature" "Rosa's planting hook" #("hook") "Her cloth bag and dibber hang beside the path.")
            shelf (Entity "feature" "the tank shelf" #("shelf") "The food spoon has a spot here.")
            tank (Entity "feature" "Rimmer's tank" #("tank") "The fish can swim out from the plants to feed.")
            surface (Entity "feature" "the surface inside the tank" #() "This is where the flakes land.")
            bed (Entity "feature" "the short window box" #("short box") "There is room to mark a row from one end.")
            second-bed (Entity "feature" "the wider box" #("wide box") "The board from the short window box doesn't reach the far end.")
            sample (Entity "feature" "the first dibber hole" #("trial hole") "A single mark helps set the start.")
            wooden-rule (Entity "item" "the four-notch wooden guide" #("board") "The four marks are equally spaced.")
            card (Entity "item" "the folding spacing guide" #("guide") "Two sets of marks, separated by a fold.")
            narrow (Entity "feature" "the short row of marks" #() "A narrow, even set of holes.")
            wide (Entity "feature" "the wider test row" #() "The holes use the second set of marks.")}
    :aliases {rosa.id #("rosa") dibber.id #("dibber")}
    :details {rosa-home.id "Rosa's doorstep at 31 Clock Lane opens onto a room with a tank. The two boxes sit just outside."}
    :fixtures [femi-mat.id square.id satchel.id hat.id pencil.id spoon.id rosa-mat.id dibber.id cloth-bag.id
               wooden-rule card]
    :open-holders {hook "on" shelf "on" tank "in" surface "on" bed "in" second-bed "in" cloth-bag.id "in"}
    :answers {"what spacing did rosa choose" spacing-answer
              "did rosa feed rimmer" fish-answer
              "where is the dibber" (fn [world] (at-item world dibber.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check MarkMadeWithADibber
    {"plant-the-even-row" [["What spacing did Rosa choose?" "four evenly spaced holes"]
                            ["Did Rosa feed Rimmer?" "fed Rimmer in its own tank"]
                            ["Where is the dibber?" "on Rosa's planting hook"]]
     "try-the-changeable-guide" [["What spacing did Rosa choose?" "a narrow row and a wider row"]
                                 ["Did Rosa feed Rimmer?" "fed Rimmer in its own tank"]
                                 ["Where is the dibber?" "on Rosa's planting hook"]]}))
