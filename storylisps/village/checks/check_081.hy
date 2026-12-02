"The Garden That Fits. Lena and Ivy try two ways to leave room on the front path."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      book (village.fact "hal-amin-notebook")
      shopping-bag (village.fact "hal-amin-cloth-bag")
      gloves (village.fact "hal-amin-gloves")
      labels (village.fact "lena-amin-plant-labels")
      tin (village.fact "lena-amin-pocket-tin")
      pencil (village.fact "lena-amin-pencil")
      lena-hat (village.fact "lena-amin-rain-hat")
      chalk (village.fact "ivy-amin-chalk-box")
      ivy-hat (village.fact "ivy-amin-rain-hat")
      ivy-bag (village.fact "ivy-amin-cloth-bag")
      hal (village.one book.id "owner")
      lena (village.one labels.id "owner")
      ivy (village.one chalk.id "owner")
      home (village.one hal.id "home")
      period "spring-morning"
      hook "amin-front-hook"
      shelf "amin-project-shelf"
      desk "hal-planting-desk"
      paving "inside-of-the-front-path"
      box "long-garden-trough"
      first-pot "left-small-pot"
      second-pot "right-small-pot"
      wall-end "wall-end-of-garden"
      gate-end "far-end-of-chalk-gate"
      gate "ivy-chalk-gate"
      left "garden-seed-one"
      middle "garden-seed-two"
      right "garden-seed-three"
      notes "lena-planting-record"
      first-tag "garden-label-one"
      second-tag "garden-label-two"
      third-tag "garden-label-three")

(assert (= (lena.one "parent") (ivy.one "parent") hal.id))
(assert (in ivy.id (lena.targets "sibling")))
(for [[item owner slot] [[book hal "desk"] [shopping-bag hal "hook"] [gloves hal "hook"]
                         [labels lena "shelf"] [tin lena "shelf"] [pencil lena "desk"]
                         [lena-hat lena "hook"] [chalk ivy "shelf"] [ivy-hat ivy "hook"]
                         [ivy-bag ivy "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (item.allowed? "shift" owner.id))
  (when (!= owner.id lena.id)
    (assert (not (item.allowed? "take" lena.id)))))

(defn seed-answer [world]
  (setv planted (len (lfor seed [left middle right]
                          :if (in (.get world.positions seed) [box first-pot second-pot])
                          seed)))
  (cond
    (= planted 3) "Three lots are in the long trough. All the seed has been sown."
    (and (= planted 2) (= (.get world.positions right) tin.id))
      "Two lots are in Ivy's pots. The third is dry in Lena's pocket tin."
    True "The three lots are still dry in the tin."))

(defn gate-answer [world]
  (setv place (.get world.positions gate))
  (cond
    (= place box) "Ivy redrew the gate on the low side of the long trough."
    (= place paving) "The gate is still on the paving, between the small pots."
    True "Ivy hasn't drawn the garden gate yet."))

(defn labels-answer [world]
  (cond
    (all (gfor item [first-tag second-tag third-tag] (= (.get world.positions item) box)))
      "The trough has three dates on the labels, one for each row."
    (and (= (.get world.positions first-tag) first-pot) (= (.get world.positions second-tag) second-pot))
      "Each pot has its own date label. The unused labels are beside Hal's notebook."
    True "Lena's labels haven't been set out yet."))

(setv GardenThatFits
  (connected-story
    "The Garden That Fits" home.id
    "You're Lena Amin. Ivy has asked you for seeds for her garden. She takes you to the front step to show you how far it goes. There are chalk walls, a gate where both feet have to be together, and an empty square the size of a dinner plate. Dad comes through with his shopping bag and has to turn round to get past the pot she balanced in the square."
    "Help Ivy make a real growing place without making Dad turn sideways on his own path."
    {"sow-three-in-the-trough" #("three-rows-and-a-tiny-gate" "Ivy pushes two fingers low through the new gate. “That's how you go in if you're small,” she says. When Dad walks in he has no reason to turn sideways, and no idea why both of you are looking at his feet.")
     "sow-two-in-the-pots" #("two-pots-and-a-seed-to-save" "Ivy stands in the old chalk gate with her feet together. Then she moves outside it to let Dad go by. “Can we keep that last bit of seed till I need a third door?” she asks. You tap the tin in your pocket.")}
    #((Beat "pack-your-garden-things" "take-your-garden-kit" tin.id
        (+ "You take your labels, pencil and pocket tin. There are three folded seed papers inside the tin and a bit of room if it gets too wet for the pencil. "
           "You tug your " (lena-hat.attribute "hue" period) " rain hat down when you step out. The sun hasn't reached the step yet.")
        "Lena took her hat and got three sealed seed papers ready in her own tin."
        :reveal #(#(labels.id "pack") #(tin.id "pack") #(pencil.id "pack") #(lena-hat.id "pack"))
        :pattern "pack the garden things around ?thing")
      (Beat "watch-ivy-draw" "lay-out-a-chalk-garden" ivy.id
        (+ "Ivy comes back in her " (ivy-hat.attribute "hue" period) " rain hat, with the chalk in her "
           (ivy-bag.attribute "hue" period) " cloth bag. “It needs a corner,” she says, and pulls a stick of chalk along one side of the square. "
           "She leaves two little breaks where she thinks a gate ought to go. You ask her to choose one. “This one. You must be able to open it from here.”")
        "Ivy drew her garden gate on the left of the path and carried her chalk in her own bag."
        :after #("pack-your-garden-things")
        :reveal #(#(ivy-hat.id ivy.id) #(ivy-bag.id ivy.id) #(chalk.id ivy-bag.id) #(gate paving))
        :pattern "draw the garden with ?thing")
      (Beat "try-dads-walk" "measure-the-path" hal.id
        (+ "Dad puts his " (gloves.attribute "base" period) " gloves in the cloth bag, on top of what he carried in. "
           "You ask him to go out and come back without looking down. The bag brushes the empty pot in the square. Ivy asks him to try carrying it in his other hand. "
           "It's the same. “We can lose a side of your square,” you say, “or put the soil in two places and let your gate carry on.”")
        "Hal tested the path with his bag. Lena worked out two layouts that kept the path clear."
        :after #("watch-ivy-draw")
        :reveal #(#(gloves.id shopping-bag.id) #(shopping-bag.id hal.id))
        :pattern "check the space with ?thing")
      (Beat "draw-the-two-plans" "record-two-garden-layouts" book.id
        (+ "You open Dad's " (book.attribute "hue" period) " notebook with his permission and draw three short lines along a trough. "
           "Ivy marks a gate at the low end. On the other half, you draw two real pots and the longer chalk garden between them. "
           "There's no room for a third pot if Dad has to carry the bag. Ivy studies the pots you drew. “But grass can go there if I make it green,” she says.")
        "Lena and Ivy drew the three-row trough and the two-pot chalk garden in Hal's notebook."
        :after #("try-dads-walk") :carry #(pencil.id) :reveal #(#(notes book.id))
        :pattern "draw both plans in ?thing")
      (Beat "make-a-small-gate" "small-enough-to-walk-past" ivy.id
        "“If it's a little gate, Dad's bag can go straight past,” you say. Ivy looks for an end of the trough she can reach. She props the chalk against the rim and copies the gap she chose. You put the empty pot on the shelf and wipe the chalk off the paving. She checks the new gate from a crouch."
        "Ivy redrew her gate on the low trough and Lena cleared the old chalk square from the path."
        :after #("draw-the-two-plans") :group "garden-layout"
        :reveal #(#(gate box) #(first-pot shelf)) :pattern "make a low gate with ?thing")
      (Beat "sow-three-in-the-trough" "sow-the-three-rows" box
        "You open all three seed papers over the soil. Ivy takes a long breath and dribbles each one down a different row. You write the date on three of your labels and press one into each row. At the new gate she points to a mark you would have called a bit of chalk and says that's where the first leaf will be."
        "Lena and Ivy sowed all three seed lots in separate rows and labeled the trough."
        :after #("make-a-small-gate") :carry #(labels.id tin.id pencil.id)
        :reveal #(#(left box) #(middle box) #(right box) #(labels.id desk) #(first-tag box) #(second-tag box) #(third-tag box))
        :pattern "sow the three rows in ?thing")
      (Beat "keep-the-big-gate" "set-up-two-small-pots" ivy.id
        "You set the first pot against the wall and wait until Ivy picks the place for the second. She points to the corner just inside the gate. You test Dad's walk again, holding your elbows where the bag would go. Both pots stay clear. Ivy brushes chalk down the old line between them. “I can still get right through,” she says."
        "Lena and Ivy kept the full chalk gate and found two pot sites outside the carrying path."
        :after #("draw-the-two-plans") :group "garden-layout"
        :reveal #(#(first-pot wall-end) #(second-pot gate-end)) :pattern "keep the chalk gate with ?thing")
      (Beat "sow-two-in-the-pots" "save-the-third-seed-paper" first-pot
        "Ivy tips one paper into each pot. She starts to reach for the third one. You show her the empty place on the notebook page where another pot would go if you moved the gate. She shuts the tin on the last paper herself. You put a dated label in each pot and lay the spares beside the notebook."
        "Lena and Ivy sowed two pots and saved the third seed lot for another day."
        :after #("keep-the-big-gate") :carry #(labels.id tin.id pencil.id)
        :reveal #(#(left first-pot) #(middle second-pot) #(labels.id desk) #(first-tag first-pot) #(second-tag second-pot))
        :pattern "sow the two pots beside ?thing"))
    :rooms [home.id]
    :cast {hal.id home.id ivy.id home.id}
    :props {book.id desk shopping-bag.id hook gloves.id hook labels.id shelf tin.id shelf pencil.id desk
            lena-hat.id hook chalk.id shelf ivy-hat.id hook ivy-bag.id hook hook home.id shelf home.id
            desk home.id paving home.id box paving first-pot paving second-pot shelf
            wall-end paving gate-end paving left tin.id middle tin.id right tin.id gate None notes None
            first-tag None second-tag None third-tag None}
    :local {hook (Entity "feature" "the front hook" #("hook") "The hats are low enough for both children to reach.")
            shelf (Entity "feature" "the project shelf" #("shelf") "There are clay pots beneath the wooden plant labels.")
            desk (Entity "feature" "the desk by the front door" #("desk") "Hal left the notebook open to a blank page.")
            paving (Entity "feature" "the paving beside the front step" #("paving") "A strip beside the wall can hold pots outside the walking line.")
            box (Entity "feature" "the long trough" #("trough") "You could fit three short lines of seed across it.")
            wall-end (Entity "feature" "the end along the wall" #("wall end") "The shopping bag swings clear of the wall here.")
            gate-end (Entity "feature" "the far side of the chalk gate" #("far side") "Ivy can put a pot here and still step inside the gate.")
            first-pot (Entity "feature" "the first pot" #("pot") "A small clay pot with a chipped rim.")
            second-pot (Entity "feature" "the second pot" #() "A small clay pot with a smooth rim.")
            gate (Entity "feature" "the chalk gate" #("gate") "Two little openings and a line in between.")
            left (Entity "item" "the first seed lot" #() "Enough seed for one short row or one pot.")
            middle (Entity "item" "the second seed lot" #() "Enough seed for one short row or one pot.")
            right (Entity "item" "the third seed lot" #() "Enough seed for one short row or one pot.")
            notes (Entity "item" "the two garden drawings" #("plans") "Three lines in a trough, and two pots beside a chalk gate.")
            first-tag (Entity "item" "the first date label" #() "A wooden label that records when the seeds went in.")
            second-tag (Entity "item" "the second date label" #() "A wooden label that records when the seeds went in.")
            third-tag (Entity "item" "the third date label" #() "A wooden label that records when the seeds went in.")}
    :aliases {hal.id #("hal" "dad") ivy.id #("ivy") tin.id #("seed tin") book.id #("notebook")}
    :details {home.id "The front room at 21 Fern Road opens onto the sheltered front step and its little strip of paving."}
    :fixtures [book.id shopping-bag.id gloves.id labels.id tin.id pencil.id lena-hat.id chalk.id ivy-hat.id
               ivy-bag.id left middle right notes first-tag second-tag third-tag]
    :open-holders {hook "on" shelf "on" desk "on" paving "on" box "in" first-pot "in" second-pot "in"
                   wall-end "on" gate-end "on" tin.id "in" shopping-bag.id "in" ivy-bag.id "in" book.id "in"}
    :answers {"how much seed did we sow" seed-answer
              "where is ivy's gate" gate-answer
              "where are the garden drawings" (fn [world] (at-item world notes True))
              "where are dad's gloves" (fn [world] (at-item world gloves.id True))
              "where are my plant labels" labels-answer}
    :village village))

(when (= __name__ "__main__")
  (run-story-check GardenThatFits
    {"sow-three-in-the-trough" [["How much seed did we sow?" "Three lots are in the long trough"]
                               ["Where is Ivy's gate?" "redrew the gate on the low side"]
                               ["Where are the garden drawings?" "in Hal's notebook"]
                               ["Where are Dad's gloves?" "in Hal's cloth bag"]
                               ["Where are my plant labels?" "one for each row"]]
     "sow-two-in-the-pots" [["How much seed did we sow?" "The third is dry"]
                           ["Where is Ivy's gate?" "still on the paving"]
                           ["Where are the garden drawings?" "in Hal's notebook"]
                           ["Where are Dad's gloves?" "in Hal's cloth bag"]
                           ["Where are my plant labels?" "Each pot has its own date label"]]}))
