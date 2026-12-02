"The Labels Before the Rain. Bea plans how two people will check the same marks."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      bottle (village.fact "pavel-cruz-water-bottle")
      pavel-gloves (village.fact "pavel-cruz-gloves")
      notebook (village.fact "pavel-cruz-notebook")
      pad (village.fact "celia-cruz-route-pad")
      celia-bag (village.fact "celia-cruz-satchel")
      pencil (village.fact "celia-cruz-pencil")
      tin (village.fact "celia-cruz-pocket-tin")
      labels (village.fact "bea-cruz-plant-labels")
      bea-bag (village.fact "bea-cruz-satchel")
      bea-gloves (village.fact "bea-cruz-gloves")
      pavel (village.one notebook.id "owner")
      celia (village.one pad.id "owner")
      bea (village.one labels.id "owner")
      home (village.one bea.id "home")
      greenhouse (village.one pavel.id "works-at")
      lane (village.one greenhouse.id "street")
      period "spring-afternoon"
      round-height 2
      square-height 3
      hook "cruz-rain-plan-hook"
      shelf "cruz-label-shelf"
      desk "celias-route-desk"
      ledge "cruz-outdoor-ledge"
      table "cruz-indoor-table"
      near-tray "tray-with-round-mark"
      far-tray "tray-with-square-mark"
      round-label "round-tray-label"
      square-label "square-tray-label"
      baseline "pavels-first-measure"
      plan "celias-checked-route-line"
      same-shift "two-observers-one-sheet"
      home-copy "beas-home-check"
      away-copy "pavels-greenhouse-check")

(assert (= (set (bea.targets "parent")) #{pavel.id celia.id}))
(assert (= (get celia.fields "role") "driver"))
(assert (= (home.one "street") lane.id))
(assert (greenhouse.allowed? "manage" pavel.id))
(assert (= (get greenhouse.fields "access") "staff"))
(for [[item owner slot] [[bottle pavel "shelf"] [pavel-gloves pavel "hook"] [notebook pavel "desk"]
                         [pad celia "desk"] [celia-bag celia "hook"] [pencil celia "desk"] [tin celia "shelf"]
                         [labels bea "shelf"] [bea-bag bea "hook"] [bea-gloves bea "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (when (!= owner.id bea.id) (assert (not (item.allowed? "take" bea.id)))))

(defn check-answer [world]
  (cond
    (and (= (.get world.positions near-tray) (.get world.positions far-tray) table)
         (= (.get world.positions same-shift) notebook.id))
      "Bea and Pavel checked both trays at the same table and wrote both readings on one sheet."
    (and (= (.get world.positions near-tray) table) (= (.get world.positions far-tray) greenhouse.id)
         (= (.get world.positions home-copy) (.get world.positions away-copy) pad.id))
      "Bea checked the round tray at home. Pavel checked the square tray at work. Celia brought the copies together."
    True "The starting marks are ready. The second checks haven't been compared yet."))

(defn levels-answer [world]
  (if (or (= (.get world.positions same-shift) notebook.id)
          (= (.get world.positions home-copy) (.get world.positions away-copy) pad.id))
    f"Round was {round-height} centimeters. Square was {square-height} centimeters, both from the bottom edge."
    "The second readings aren't together yet."))

(defn label-answer [world]
  (if (and (= (.get world.positions round-label) near-tray)
           (= (.get world.positions square-label) far-tray))
    "The round and square labels are still fixed to their respective trays."
    "Bea hasn't fixed the labels to the trays yet."))

(setv LabelsBeforeTheRain
  (connected-story
    "The Labels Before the Rain" home.id
    "You're Bea Cruz. You and Dad put one line on each plant tray after the water settled. You're going to see if you can both find the same lines later. Mum has offered to carry the checks on her way past the greenhouse. Now the clouds over Northmere Lane are low enough that you can't wait for the water to stay just where you left it."
    "Protect the trays, and test how you and Dad can still check each other's readings."
    {"check-the-pair-indoors" #("one-signed-sheet-before-the-rain" "Dad puts your initials first even though he wrote the first numbers. You look over the sheet when he slides it back. Neither number has shifted in the rain.")
     "compare-the-separated-copies" #("two-places-and-one-agreement" "Mum reads both names from her route pad. You can tell which one Dad wrote without looking at the handwriting. He's left the square beside his line.")}
    #((Beat "fix-the-two-labels" "get-ready-to-name-the-trays" labels.id
        (+ "You pull on your " (bea-gloves.attribute "hue" period) " gloves and take the labels from the shelf. "
           "You put a round symbol on one and a square on the other, then fix each to its tray. "
           "You take your own satchel too. One hand can hold the tray while the paper stays in the bag.")
        "Bea attached two separate labels before anyone moved the trays."
        :reveal #(#(round-label near-tray) #(square-label far-tray) #(bea-gloves.id "pack") #(bea-bag.id "pack"))
        :pattern "mark both trays with ?thing")
      (Beat "save-pavels-first-numbers" "check-the-starting-lines" pavel.id
        (+ "Dad takes off his " (pavel-gloves.attribute "base" period) " gloves and puts his water bottle on the edge of his notebook so the wind can't turn it. "
           f"He reads {round-height} centimeters by the round mark. You read {square-height} centimeters on the square side. "
           "You check that both numbers say how far up from the bottom he looked.")
        "Pavel and Bea recorded the original levels and common starting edge."
        :after #("fix-the-two-labels")
        :reveal #(#(bottle.id desk) #(pavel-gloves.id hook) #(baseline notebook.id))
        :pattern "read both starting marks with ?thing")
      (Beat "test-celias-route" "check-the-two-timing-options" celia.id
        "Mum draws two ways through the afternoon in her route pad with the red pencil. If you put both trays inside at home, you can check them together before she goes. If Dad takes one to the greenhouse now, she'll carry two slips between the doors in her pocket tin. She puts the tin in her satchel to check it fits upright."
        "Celia made a plan for a simultaneous check or two visits and packed her tin in her satchel."
        :after #("save-pavels-first-numbers")
        :reveal #(#(plan pad.id) #(tin.id celia-bag.id) #(celia-bag.id celia.id) #(pencil.id pad.id))
        :pattern "compare both schedules with ?thing")
      (Beat "shelter-the-pair" "take-both-trays-indoors" pavel.id
        "“We should put them where we can both see the bottom line,” you say. Dad takes the square tray, and you take the round one. Inside you put them on the same table and turn their labels toward the chair. Mum brings her pad over and waits while you check each one without looking at the first numbers."
        "Both trays went indoors together, protected from the weather and aligned to the same starting edge."
        :after #("test-celias-route") :group "check-method"
        :reveal #(#(near-tray table) #(far-tray table)) :pattern "bring both trays in with ?thing")
      (Beat "check-the-pair-indoors" "compare-two-readings-side-by-side" table
        "You read the round tray and Dad reads the square. Then you swap over. You both get the same two readings you had outside. You ask to write your initials yourself, and Dad leaves enough of the page uncovered for you to sign alongside him."
        "Bea and Pavel each checked both trays and recorded their agreement on one sheet."
        :after #("shelter-the-pair")
        :reveal #(#(same-shift notebook.id)) :pattern "compare the checked readings at ?thing")
      (Beat "divide-the-trays-between-doors" "give-the-greenhouse-one-check" pavel.id
        "Dad takes the square tray with its label and his notebook to the greenhouse. You move the round tray inside at home. Mum puts a blank slip for each in the tin. “Write the mark before the number,” she says. She waits at home so she can carry your slip when you've read it."
        "Pavel took the square tray to his workplace and Bea kept the round tray indoors."
        :after #("test-celias-route") :group "check-method"
        :reveal #(#(far-tray greenhouse.id) #(near-tray table) #(pavel.id greenhouse.id) #(notebook.id pavel.id))
        :pattern "send the square tray with ?thing")
      (Beat "make-the-home-copy" "read-the-round-tray" table
        "You look for the original bottom edge and write Round before you write the number. You put the folded copy in Mum's tin. She heads along Northmere Lane. Dad will bring his check to the greenhouse doorway so she won't have to go to his bench."
        "Bea checked the round tray and gave Celia a labeled reading to carry."
        :after #("divide-the-trays-between-doors")
        :reveal #(#(home-copy tin.id) #(celia.id lane.id)) :pattern "write the home reading at ?thing")
      (Beat "compare-the-separated-copies" "check-the-greenhouse-handoff" celia.id
        "At the greenhouse door Dad passes the square-marked reading over from inside. Mum takes yours out of the tin and lays it alongside his. Both readings match the starting numbers Dad brings out in his book. You watch her clip both into the route pad in the order she collected them."
        "Celia combined the independently checked readings at the public side of the greenhouse door."
        :after #("make-the-home-copy")
        :reveal #(#(home-copy pad.id) #(away-copy pad.id)) :pattern "compare both copies with ?thing"))
    :rooms [home.id lane.id greenhouse.id]
    :cast {pavel.id home.id celia.id home.id}
    :props {bottle.id shelf pavel-gloves.id hook notebook.id desk pad.id desk celia-bag.id hook
            pencil.id desk tin.id shelf labels.id shelf bea-bag.id hook bea-gloves.id hook hook home.id
            shelf home.id desk home.id ledge home.id table home.id near-tray ledge far-tray ledge
            round-label labels.id square-label labels.id baseline None plan None same-shift None
            home-copy None away-copy None}
    :local {hook (Entity "feature" "the Cruz hall hook" #() "Gloves and bags hang here.")
            shelf (Entity "feature" "the dry plant shelf" #("shelf") "The plant labels sit beside the capped bottle.")
            desk (Entity "feature" "the family desk" #("desk") "Celia can open her route pad next to Pavel's book.")
            ledge (Entity "feature" "the outdoor tray ledge" #() "The rain will reach this ledge first.")
            table (Entity "feature" "the indoor tray table" #("table") "Both trays can face the same way here.")
            near-tray (Entity "feature" "the first plant tray" #() "Bea can recognize it by the round label when it's attached.")
            far-tray (Entity "feature" "the second plant tray" #() "The square label will stay here if Pavel carries it away.")
            round-label (Entity "feature" "the round label" #() "Round.")
            square-label (Entity "feature" "the square label" #() "Square.")
            baseline (Entity "item" "the two starting readings" #("start") f"Round {round-height} cm, square {square-height} cm. Read from the bottom edge.")
            plan (Entity "item" "Celia's two plans" #() "Check both together, or collect one reading from each door.")
            same-shift (Entity "item" "the shared check sheet" #() f"Both readers saw round {round-height} cm and square {square-height} cm.")
            home-copy (Entity "item" "Bea's round-tray copy" #() f"Round. {round-height} cm from the bottom edge at home.")
            away-copy (Entity "item" "Pavel's square-tray copy" #() f"Square. {square-height} cm from the bottom edge at the greenhouse.")}
    :aliases {pavel.id #("pavel" "dad") celia.id #("celia" "mum") labels.id #("plant labels")}
    :details {lane.id "The Cruz home and the greenhouse entrance are both on Northmere Lane."}
    :fixtures [bottle.id pavel-gloves.id notebook.id pad.id celia-bag.id pencil.id tin.id labels.id bea-bag.id
               bea-gloves.id baseline plan same-shift home-copy away-copy]
    :closed [greenhouse.id]
    :open-holders {hook "on" shelf "on" desk "on" ledge "on" table "on" near-tray "on" far-tray "on"
                   labels.id "in" notebook.id "in" pad.id "in" tin.id "in" celia-bag.id "in"}
    :answers {"how did we check both trays" check-answer
              "are the tray labels still attached" label-answer
              "which levels did we agree on" levels-answer
              "where is the square tray" (fn [world] (at-item world far-tray))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check LabelsBeforeTheRain
    {"check-the-pair-indoors" [["How did we check both trays?" "wrote both readings on one sheet"]
                               ["Are the tray labels still attached?" "still fixed"]
                               ["Which levels did we agree on?" "Round was 2 centimeters. Square was 3 centimeters"]
                               ["Where is the square tray?" "on the indoor tray table"]]
     "compare-the-separated-copies" [["How did we check both trays?" "Celia brought the copies together"]
                                     ["Are the tray labels still attached?" "still fixed"]
                               ["Which levels did we agree on?" "Round was 2 centimeters. Square was 3 centimeters"]
                                     ["Where is the square tray?" "at Northmere Greenhouse"]]}))
