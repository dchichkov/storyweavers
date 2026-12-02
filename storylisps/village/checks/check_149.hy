"The Same Stitch Twice. Nell makes a row remember which way people walked."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      pin (village.fact "basin-sports-hut-gate-deck-gate-pin")
      peg (village.fact "basin-sports-hut-kit-score-peg")
      shop (village.fact "mirror-embroidery-shop")
      colors (village.fact "mirror-embroidery-shop-color-tray")
      scoop (village.fact "mirror-embroidery-shop-color-tray-sorting-scoop")
      frame (village.fact "mirror-embroidery-shop-sample-frame")
      marker (village.fact "mirror-embroidery-shop-sample-frame-location-marker")
      rail (village.fact "mirror-embroidery-shop-work-rail")
      clip (village.fact "mirror-embroidery-shop-work-rail-spring-clip")
      key (village.fact "mirror-embroidery-shop-kit-bench-key")
      hut (village.one peg.id "owner")
      deck (village.one pin.id "kept-at")
      celia (village.one hut.id "stewards")
      bryn (village.one shop.id "stewards")
      nell (village.one bryn.id "child")
      mirror (village.one hut.id "street")
      dock (village.one shop.id "street")
      latch "basin-deck-latch"
      peg-rail "basin-tally-notches"
      scoop-shelf "thread-scoop-shelf"
      marker-ledge "sample-frame-marker-edge"
      rail-edge "embroidery-work-edge"
      key-hook "embroidery-bench-key-hook"
      sketch "nell-gate-pencil-drawing"
      fabric "nell-four-row-fabric"
      parts (tuple (gfor row (range 4) column (range 3) f"stitch-{row}-{column}"))
      straight (tuple (gfor row (range 4) column (range 3) f"hole-{row}-{column}"))
      mirrored (tuple (gfor row (range 4) column (range 3)
                         f"hole-{row}-{(if (% row 2) (- 2 column) column)}")))

(assert (= (get nell.fields "age") 4))
(assert (= (nell.one "parent") bryn.id))
(assert (= (len parts) (get peg.fields "count") 12))
(assert (= (get hut.fields "access") (get deck.fields "access") "public"))
(assert (= (get shop.fields "access") "staff"))
(assert (in dock.id (mirror.targets "joins")))
(for [place [colors frame rail]]
  (assert (= (place.one "building") shop.id))
  (assert (= (get place.fields "access") "staff")))
(for [[item owner place slot use keeper] [[pin hut deck "shelf" "secure" celia]
                                         [peg hut hut "hook" "tally" celia]
                                         [scoop shop colors "shelf" "sort" bryn]
                                         [marker shop frame "shelf" "mark" bryn]
                                         [clip shop rail "shelf" "clip" bryn]
                                         [key shop shop "hook" "adjust" bryn]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use))
  (assert (in keeper.id (get item.permissions "shift"))))

(defn stitched-in? [world expected]
  (all (gfor [part slot] (zip parts expected) (= (.get world.positions part) slot))))

(defn repeat-answer [world]
  (cond
    (stitched-in? world straight)
      "All four rows say short, short, long. Nell picked the forward step as the repeat and Bryn stitched it four times."
    (stitched-in? world mirrored)
      "The rows change direction. Short, short, long on the walk out. Long, short, short on the way back."
    True "Nell is still deciding which part of the walk to stitch."))

(defn gate-answer [world]
  (if (and (= (.get world.positions pin.id) latch)
           (= (.get world.positions peg.id) peg-rail)
           (in "count-the-steps" world.story))
    "Celia secured the gate and counted 12 steps. Nell heard two short steps and one long one in each three-step group."
    "Celia hasn't counted a full sequence at the gate yet."))

(setv SameStitchTwice
  (connected-story
    "The Same Stitch Twice" deck.id
    "You're Nell Lake. People at the Gate Deck make two little steps before the join in the boards, then one big step over it. When they come back, the big step gets there first. You ask Bryn if both can go on the little cloth they said you could help with."
    "Make an embroidery sample with the steps you heard at the gate."
    {"stitch-the-forward-repeat" #("the-long-one-last" "Bryn puts a finger at the start and waits while you say the first row. You turn the fabric a bit for the next row. It still sounds the way it did when everybody set out.")
     "stitch-the-return-rows" #("there-and-back-in-thread" "You can put two fingers beside the long stitches where the rows meet. “They've come back,” you tell Bryn. They wait for you to point to the place where they went out.")}
    #((Beat "secure-the-gate" "ask-about-the-join" celia.id
        "Celia takes the gate pin from the shelf and fits it into the latch so the gate won't swing across the boards. You stand with Bryn beside the marked edge. You can see the place people take their big step. “Don't follow. Let the feet come past you,” Bryn says."
        "Celia secured the gate while Nell and Bryn watched from the public side."
        :reveal #(#(pin.id latch) #(celia.id hut.id)) :pattern "ask ?thing to steady the gate")
      (Beat "count-the-steps" "ask-for-a-peg-count" celia.id
        "Celia brings the score peg off its hook and moves it along her tally board as you point to the steps. She stops at twelve. Bryn draws three little marks, the last one longer than the first two. Then they turn the paper round. “That's how they look when somebody comes back.” You take the drawing to Dock Leaf with them."
        "Celia tallied twelve steps and Bryn made a mark for the three-step phrase."
        :after #("secure-the-gate")
        :reveal #(#(peg.id peg-rail) #(sketch "pack") #(bryn.id colors.id))
        :pattern "ask ?thing to keep the count with the peg")
      (Beat "lay-out-two-colors" "sort-the-lengths" bryn.id
        "Bryn lets you into the embroidery shop with them. At Color Tray they scoop the pale wooden markers away from the deep blue ones. You put two pale ones beside a blue one. “Little, little, big.” Bryn puts two short strands beside the long one. Then they return the scoop and make room for your sketch."
        "Bryn sorted the colour markers and Nell matched two short stitches and one long one."
        :after #("count-the-steps") :carry #(sketch)
        :reveal #(#(scoop.id scoop-shelf) #(bryn.id frame.id))
        :pattern "sort the two lengths with ?thing")
      (Beat "prepare-the-sample-frame" "ask-for-four-rows" bryn.id
        "Bryn moves the Sample Frame marker down by a clear corner of the table. They fetch their bench key and turn the frame support so it won't tip away from you. You touch four empty rows without reaching for the needle. Bryn returns the key and takes the loose fabric to the Work Rail."
        "Bryn marked the clear side of the frame and adjusted it with their bench key."
        :after #("lay-out-two-colors")
        :reveal #(#(marker.id marker-ledge) #(key.id key-hook) #(fabric frame.id) #(bryn.id rail.id))
        :pattern "ask ?thing to set the frame for four rows")
      (Beat "clip-the-step-drawing" "try-turning-the-paper" bryn.id
        "Bryn sets the spring clip at the Work Rail and catches the top of your drawing under it. You can point at the three marks in order without holding the paper up. When Bryn turns it the other way, you start with the long one. “Which way shall we go for the next row?” they ask."
        "Nell tried the same marks in both directions on the clipped guide."
        :after #("prepare-the-sample-frame") :carry #(sketch)
        :reveal #(#(clip.id rail-edge) #(sketch clip.id) #(fabric rail-edge))
        :pattern "show the drawing both ways to ?thing")
      (Beat "stitch-the-forward-repeat" "help-copy-the-forward-row" bryn.id
        "“Little, little, big every time.” You put the two pale markers first in each row. Bryn follows with the thread, starting from the same end each time. You count four long blue stitches when they finish. All four are at the end you would step toward."
        "Nell set four identical forward rows and Bryn actually stitched the repeat."
        :after #("clip-the-step-drawing") :group "repeat-choice"
        :reveal (tuple (gfor [part slot] (zip parts straight) #(part slot)))
        :pattern "make the forward rows with ?thing")
      (Beat "stitch-the-return-rows" "help-turn-every-other-row" bryn.id
        "“Come back after each one.” You put the blue marker last on the first row and first on the next. Bryn stitches the pair, then you point for another pair. This time two long stitches face the way you set out and two face the way you come home."
        "Nell reversed every second row and Bryn stitched both outward-and-return pairs."
        :after #("clip-the-step-drawing") :group "repeat-choice"
        :reveal (tuple (gfor [part slot] (zip parts mirrored) #(part slot)))
        :pattern "make the rows go there and back with ?thing"))
    :rooms [hut.id deck.id mirror.id dock.id shop.id colors.id frame.id rail.id]
    :cast {celia.id deck.id bryn.id deck.id}
    :props (| {pin.id None peg.id None scoop.id scoop-shelf marker.id None clip.id None key.id key-hook
               latch deck.id peg-rail hut.id scoop-shelf colors.id marker-ledge frame.id rail-edge rail.id
               key-hook shop.id sketch None fabric None}
              (dfor slot straight slot fabric)
              (dfor part parts part None))
    :local (| {latch (Entity "feature" "the gate latch" #("latch") "The pin holds the gate steady.")
               peg-rail (Entity "feature" "the tally board" #("board") "Celia can move the peg along the notches.")
               scoop-shelf (Entity "feature" "the Color Tray shelf" #("shelf") "The scoop stays here once the markers are sorted.")
               marker-ledge (Entity "feature" "the clear frame corner" #("corner") "The marker leaves the fabric side clear.")
               rail-edge (Entity "feature" "the Work Rail edge" #("edge") "The sketch and fabric can sit beside each other.")
               key-hook (Entity "feature" "Bryn's key hook" #("hook") "The key is here after the support is set.")
               sketch (Entity "item" "the step drawing" #("drawing") "Two small marks and one long one. It can be turned.")
               fabric (Entity "feature" "the four-row fabric" #("fabric") "There are three stitch spaces in each row.")}
              (dfor slot straight slot (Entity "feature" "a stitch space" #() "Bryn can set one stitch here."))
              (dfor [index part] (enumerate parts)
                part (Entity "feature" (if (= (% index 3) 2) "a long blue stitch" "a short pale stitch") #()
                             "One marked step is stitched into the cloth.")))
    :open-holders {latch "in" peg-rail "on" scoop-shelf "on" marker-ledge "on" rail-edge "on"
                   key-hook "on" clip.id "in" fabric "in"}
    :fixtures [pin.id peg.id scoop.id marker.id clip.id key.id sketch]
    :details {deck.id "Celia can secure the gate and show you where to watch the steps."
              shop.id "Bryn is supervising your visit inside the staff shop at 44 Dock Leaf."}
    :answers {"how do the stitches repeat" repeat-answer
              "how did you count the gate steps" gate-answer
              "where is the step drawing" (fn [world] (at-item world sketch))
              "where is the bench key" (fn [world] (at-item world key.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check SameStitchTwice
    {"stitch-the-forward-repeat" [["How do the stitches repeat?" "All four rows say short, short, long"]
                                  ["How did you count the gate steps?" "Celia secured the gate and counted 12 steps"]
                                  ["Where is the step drawing?" "in Work Rail spring clip"]
                                  ["Where is the bench key?" "on Bryn's key hook"]]
     "stitch-the-return-rows" [["How do the stitches repeat?" "Long, short, short on the way back"]
                               ["How did you count the gate steps?" "in each three-step group"]
                               ["Where is the step drawing?" "in Work Rail spring clip"]
                               ["Where is the bench key?" "on Bryn's key hook"]]}))
