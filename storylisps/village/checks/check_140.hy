"The Rows Between the Rope. Rin wants the skipping rope back before the pattern disappears."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      scoop (village.fact "maplefold-whistle-seed-scoop")
      mat (village.fact "maplefold-23-red-sill-doormat")
      dibber (village.fact "moss-dan-sowing-dibber")
      book (village.fact "moss-dan-notebook")
      moss-gloves (village.fact "moss-dan-gloves")
      satchel (village.fact "moss-dan-satchel")
      rope (village.fact "rin-dan-jump-rope")
      bottle (village.fact "rin-dan-water-bottle")
      tin (village.fact "rin-dan-pocket-tin")
      gloves (village.fact "rin-dan-gloves")
      moss (village.one dibber.id "owner")
      rin (village.one rope.id "owner")
      whistle (village.one scoop.id "used-with")
      home (village.one mat.id "kept-at")
      red (village.one home.id "street")
      feeding-shelf "whistle-seed-shelf"
      perch "whistle-garden-window-perch"
      bench "dan-garden-bench"
      bed "dan-two-row-garden-bed"
      play "dan-flat-skipping-space"
      spare "dan-unplanted-soil"
      measure "rin-width-stick"
      first-row "first-garden-row"
      second-row "second-garden-row"
      first-seed "first-row-seeds"
      second-seed "second-row-seeds"
      card "moss-row-template")

(assert (= (get whistle.fields "species") "finch"))
(assert (= (whistle.one "owner") moss.id))
(assert (= (whistle.one "home") (rin.one "home") (moss.one "home") home.id))
(assert (= (rin.one "parent") moss.id))
(assert (= (get rin.fields "age") 5))
(assert (= (get moss.fields "role") "gardener"))
(for [[item owner slot use] [[scoop moss "shelf" "feed"] [mat home "floor" "wipe"]
                            [dibber moss "hook" "plant"] [book moss "desk" "record"]
                            [moss-gloves moss "hook" "warm"] [satchel moss "hook" "carry"]
                            [rope rin "hook" "skip"] [bottle rin "shelf" "drink"]
                            [tin rin "shelf" "keep"] [gloves rin "hook" "warm"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (= (get item.fields "use") use)))

(defn planting-answer [world]
  (cond
    (and (= (.get world.positions first-seed) first-row)
         (= (.get world.positions second-seed) second-row)
         (= (.get world.positions measure) bed))
      "Moss sowed two rows and left Rin's width stick at the bed. The flat skipping space alongside is clear."
    (and (= (.get world.positions card) book.id)
         (= (.get world.positions measure) satchel.id)
         (= (.get world.positions first-seed) (.get world.positions second-seed) satchel.id))
      "The marked stick is in the satchel and its starting point is in Moss's notebook. They can lay the rows again later. The whole practice space is clear now."
    True "Rin and Moss haven't finished deciding how to save the layout."))

(defn bird-answer [world]
  (if (and (= (.get world.positions scoop.id) feeding-shelf)
           (= (.get world.positions whistle.id) perch)
           (in "get-ready-for-the-yard" world.story))
    "Moss filled Whistle's dish with its own scoop and put the scoop back. The finch stayed at the window perch."
    "Moss is getting Whistle's breakfast ready."))

(setv RowsBetweenTheRope
  (connected-story
    "The Rows Between the Rope" home.id
    "You're Rin Dan. Moss has put two little marks in the dirt for planting. They look fine from the step, then go crooked when you stand at the other end. You hold your skipping rope out between your hands. “Mine can go straight.” Moss says they'd like to borrow it. You want it back while there is still room to skip."
    "Help Moss set out two straight rows and get your skipping rope and play space back."
    {"plant-and-clear" #("two-rows-and-a-skip" "You skip from the step to the edge of the stick. Moss watches your last turn carefully. One handle goes over the planted side for a moment, but neither of your boots has to.")
     "save-the-template" #("the-whole-yard-for-now" "You make one great swing to the empty edge where the second row would have been. Then you take two steps back to see if you can do it again. Moss sits down beside the closed satchel to watch.")}
    #((Beat "get-ready-for-the-yard" "ask-when-to-lay-the-rope" moss.id
        "Moss picks up Whistle's seed scoop, fills the finch's dish, and puts the scoop back on the shelf. You wipe your damp shoes on the mat while they find their satchel. They put the dibber and their notebook in it and pull on gloves. “I can take the rope if you keep the two ends where you want them.”"
        "Moss fed Whistle before packing their own outdoor tools."
        :reveal #(#(satchel.id moss.id) #(dibber.id satchel.id) #(book.id satchel.id)
                   #(moss-gloves.id moss.id) #(whistle.id perch))
        :pattern "ask ?thing when they can lay the rope")
      (Beat "show-the-straight-line" "lay-out-the-skip-rope" rope.id
        "You have a drink and put your bottle on the bench. Then you put on your gloves and bring the rope to the bare patch. Moss holds the near end while you pull the other handle level with the edge of the bed. Now both of you can point to the same line."
        "Rin lent the skipping rope as a trial straightedge."
        :after #("get-ready-for-the-yard")
        :reveal #(#(rope.id bed) #(bottle.id bench) #(gloves.id "pack"))
        :pattern "lay ?thing along the first row")
      (Beat "measure-once-together" "mark-the-width-between-rows" moss.id
        "From your tin you take the flat wooden label you were saving. Moss puts it across the rope so it reaches the next mark. You make one line at each end of that width while Moss copies the starting corner into the notebook. “Now we don't have to leave your rope down to remember where the other row goes.”"
        "Rin and Moss turned the rope layout into a physical width stick and a record of the starting corner."
        :after #("show-the-straight-line")
        :reveal #(#(measure bed) #(book.id bench) #(tin.id bench))
        :pattern "measure the second row with ?thing")
      (Beat "choose-to-sow-now" "ask-to-plant-before-playing" moss.id
        "“Can you do it now if I hold it once more?” Moss takes out the dibber, points its tip beside the rope, and makes the little holes. Then you lift the rope and set the stick across to line up the second row. Moss copies that row with the same tool. You bring the rope handles back together."
        "Moss made planting holes in both rows as Rin finished using the rope."
        :after #("measure-once-together") :group "garden-plan"
        :reveal #(#(dibber.id moss.id) #(first-row bed) #(second-row bed) #(rope.id "pack"))
        :pattern "lay out the two planted rows with ?thing")
      (Beat "plant-and-clear" "finish-the-two-rows" moss.id
        "Moss drops seed into both rows and closes the little holes over. You put the width stick at the end of the bed so nobody has to step into it to find the line. They pack the dibber back in their satchel. You take the rope back to the flat side and try one slow turn there."
        "Moss sowed both rows and protected the planted side. Rin took back the rope and tested the clear strip."
        :after #("choose-to-sow-now") :carry #(rope.id)
        :reveal #(#(first-seed first-row) #(second-seed second-row) #(dibber.id satchel.id) #(rope.id play))
        :pattern "finish planting before skipping with ?thing")
      (Beat "write-the-template" "choose-the-dry-plan" moss.id
        "“Let me have the whole space first.” Moss draws the corner and both ends of the marked stick on a card for their notebook. You hold the stick against the drawing to check where to put it back. Neither row has a hole in it yet. Moss slides the stick in their satchel beside the seeds and reaches for the rope."
        "Moss preserved the layout on a card and with Rin's width stick without planting the rows."
        :after #("measure-once-together") :group "garden-plan"
        :reveal #(#(card book.id) #(book.id satchel.id) #(measure satchel.id) #(rope.id "pack"))
        :pattern "make the layout card with ?thing")
      (Beat "save-the-template" "test-the-whole-play-space" play
        "You hold the rope with one foot on the straight line it had made. Then you move your foot and take a skip straight across the empty patch. Moss puts the closed satchel on the bench. “I can put it all back after you're done.” You can go right to the far edge this time."
        "Rin tested the whole play space with the unplanted plan put away."
        :after #("write-the-template") :carry #(rope.id)
        :reveal #(#(rope.id play) #(satchel.id bench)) :pattern "skip across ?thing"))
    :rooms [home.id red.id]
    :cast {moss.id home.id whistle.id home.id}
    :props {scoop.id feeding-shelf mat.id None dibber.id None book.id None moss-gloves.id None satchel.id None
            rope.id None bottle.id None tin.id None gloves.id None feeding-shelf home.id perch home.id
            bench home.id bed home.id play home.id spare home.id measure tin.id first-row None second-row None
            first-seed satchel.id second-seed satchel.id card None}
    :local {feeding-shelf (Entity "feature" "the finch shelf" #("shelf") "The scoop has its dry spot.")
            perch (Entity "feature" "the window perch" #("perch") "Whistle can see the garden from here.")
            bench (Entity "feature" "the garden bench" #("bench") "A bottle and a satchel can stay out of the soil here.")
            bed (Entity "feature" "the seed bed" #("bed") "Two narrow rows fit in this part of the patch.")
            play (Entity "feature" "the flat skipping space" #("space") "Rin can test a full turn with the rope.")
            spare (Entity "feature" "the bare patch" #("patch") "It is clear until Moss makes the holes.")
            measure (Entity "item" "Rin's width stick" #("stick") "Two marks keep the gap between the rows.")
            first-row (Entity "feature" "the first row" #("first row") "A line of little planting holes.")
            second-row (Entity "feature" "the second row" #("second row") "It runs parallel with the first.")
            first-seed (Entity "item" "the seed for the first row" #("seed") "Enough for the first small row.")
            second-seed (Entity "item" "the seed for the second row" #("seed") "Enough for the second small row.")
            card (Entity "item" "the row layout card" #("card") "A drawing of the start and the space between the rows.")}
    :open-holders {feeding-shelf "on" perch "on" bench "on" bed "in" play "on" first-row "in" second-row "in"
                   satchel.id "in" book.id "in" tin.id "in"}
    :fixtures [scoop.id mat.id dibber.id book.id moss-gloves.id satchel.id rope.id bottle.id tin.id gloves.id
               measure first-seed second-seed card]
    :details {home.id "The front garden and the flat strip sit beside the door at 23 Red Sill."}
    :answers {"what happened to the rows" planting-answer
              "has whistle been fed" bird-answer
              "where is the skipping rope" (fn [world] (at-item world rope.id))
              "where is rin's width stick" (fn [world] (at-item world measure))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check RowsBetweenTheRope
    {"plant-and-clear" [["What happened to the rows?" "Moss sowed two rows"]
                        ["Has Whistle been fed?" "filled Whistle's dish with its own scoop"]
                        ["Where is the skipping rope?" "on the flat skipping space"]
                        ["Where is Rin's width stick?" "in the seed bed"]]
     "save-the-template" [["What happened to the rows?" "The whole practice space is clear now"]
                          ["Has Whistle been fed?" "the window perch"]
                          ["Where is the skipping rope?" "on the flat skipping space"]
                          ["Where is Rin's width stick?" "in Moss's satchel"]]}))
