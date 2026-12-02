"The Pattern in the Comb, a Primrose household job salvaged after a measurement."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      tari (village.fact "tari-day")
      will (village.fact "will-day")
      abel (village.fact "abel-nunn")
      pencil (village.fact "tari-day-pencil")
      satchel (village.fact "tari-day-satchel")
      comb (village.fact "will-day-paint-comb")
      bag (village.fact "will-day-cloth-bag")
      keys (village.fact "will-day-key-ring")
      tin (village.fact "will-day-pocket-tin")
      dust (village.fact "primrose-dust")
      brush (village.fact "primrose-dust-brush")
      mat (village.fact "primrose-29-primrose-road-doormat")
      ruler (village.fact "abel-nunn-pocket-ruler")
      day-home (village.one tari.id "home")
      abel-home (village.one abel.id "home")
      rose (village.one day-home.id "street")
      primrose (village.one abel-home.id "street")
      sample "day-painted-strip"
      test "day-known-repeat-strip"
      offcut "day-wide-gap-offcut"
      locator "day-short-pattern-guide"
      crease "day-wide-gap-fold"
      kitchen "day-clear-table"
      shelf "day-shelf-edge"
      tray "day-entry-paper-tray"
      worktop "abel-outside-worktop"
      cat-seat "dust-familiar-seat")

(assert (= [38 40 59] (lfor person [tari will abel] (get person.fields "age"))))
(assert (= ["he" "he" "he"] (lfor person [tari will abel] (get person.fields "pronouns"))))
(assert (= day-home.id (will.one "home")))
(assert (in will.id (tari.targets "housemate")))
(assert (in abel.id (tari.targets "neighbor")))
(assert (= ["baker" "painter" "watchmaker"] (lfor person [tari will abel] (get person.fields "role"))))
(assert (= abel.id (dust.one "owner") (brush.one "owner")))
(assert (= abel-home.id (dust.one "home")))
(assert (= dust.id (brush.one "used-with")))
(assert (= "clean" (get comb.fields "use")))
(assert (= (village.initial-placement mat.id) #(abel-home.id "floor")))
(assert (not (mat.allowed? "shift" abel.id)))
(assert (in primrose.id (rose.targets "joins")))
(for [[owner item home slot] [[tari pencil day-home "desk"] [tari satchel day-home "hook"]
                              [will comb day-home "hook"] [will bag day-home "hook"] [will keys day-home "hook"]
                              [will tin day-home "shelf"] [abel brush abel-home "hook"] [abel ruler abel-home "hook"]]]
  (assert (= owner.id (item.one "owner")))
  (assert (= (village.initial-placement item.id) #(home.id slot)))
  (assert (item.allowed? "shift" owner.id)))

(defn pattern-answer [world]
  (cond
    (= (.get world.positions locator) shelf)
      "The even section is a short repeat guide fitted to the shelf edge. The wide-gap offcut is in Will's tin."
    (= (.get world.positions crease) sample)
      "The strip was folded at its wide gap to separate two groups of papers in the entry tray."
    (in "measured-gap" world.story)
      "Abel compared regular four-millimetre spaces with the one eight-millimetre gap."
    True "Tari and Will haven't measured the wide gap yet."))

(setv PatternInComb
  (connected-story
    "The Pattern in the Comb" day-home.id
    "You are Tari Day. Will has kept a streaky strip from cleaning his paint brush. You thought the stripe would make a good repeat along the front of the shelf where you both leave things on your way in. Halfway down the strip there's a large gap. Will wants to know if the comb made it or if the paper moved while he worked."
    "Find the cause of the wide gap. Use the strip as a repeat guide or give the gap a different job."
    {"keep-even-part" #("a-repeat-for-the-shelf" "Will lines up the end of the first group. You can see where the second will start without trying a mark on the shelf.")
     "use-the-wide-gap" #("a-fold-between-papers" "You draw out the note you need. The other stack stays where you left it, behind the wide fold.")}
    #((Beat "asked-about-cleaning" "read-cleaning-marks" will.id
         "Will sets his steel paint comb by the old test strip. “I wipe the teeth on scrap when I'm cleaning a brush. These are the little prints that came off. I moved the paper between passes.” You circle the wide space with your pencil so you can compare it without guessing where you saw it."
         "Will explained the marks came from wiping his comb while cleaning. Tari marked the doubtful gap."
         :reveal #(#(sample kitchen) #(comb.id kitchen) #(pencil.id "pack")) :pattern "ask ?thing what left the stripes")
      (Beat "packed-pattern-kit" "pack-kit" will.id
         "Will unlocks the outside cupboard with his key ring and takes out stiff dry scrap. He's got a few clips in his pocket tin, one with a paper tab still under it. He puts the scraps, clips and clean comb into his cloth bag. You slip the marked pattern into your own satchel so it doesn't get another crease on the way to Abel."
         "Will packed the clean comb and supplies in his own bag. Tari protected the old strip in his satchel."
         :after #("asked-about-cleaning")
         :reveal #(#(bag.id will.id) #(comb.id bag.id) #(tin.id bag.id) #(keys.id will.id) #(satchel.id "pack")
                   #(sample satchel.id) #(will.id primrose.id))
         :pattern "pack the two bags with ?thing")
      (Beat "waited-for-dust" "meet-by-mat" abel.id
         "At 29 Primrose Road, Abel wipes his shoes on the mat before he reaches for Dust's brush. He says he'll come out when Dust has settled. You wait to the side with Will. When Abel returns, the brush is back on its hook and Dust is curled on the familiar seat behind the inner door."
         "Abel brushed Dust indoors and came to the outside worktop after the cat settled."
         :after #("packed-pattern-kit") :reveal #(#(dust.id cat-seat) #(brush.id abel-home.id))
         :pattern "ask ?thing where to lay the paper")
      (Beat "measured-gap" "read-ruler" abel.id
         "Abel slips his pocket ruler under the edge of the strip at the worktop. Four millimetres between the regular lines. Four again. Eight across the wide bit. Will sets the dry comb against the first group; its teeth match the smaller spaces. Abel asks you to draw a line halfway across the big gap where one mark could have gone."
         "The comb matches the even spacings. The wide gap is twice the usual interval."
         :after #("waited-for-dust") :carry #(pencil.id)
         :reveal #(#(ruler.id worktop) #(sample worktop) #(comb.id worktop))
         :pattern "measure the gap with ?thing")
      (Beat "tried-the-slip" "try-new-start" worktop
         "On spare paper you mark one group using the clean comb as a ruler guide. Then you shift the paper one tooth farther before the second group. There's the wide gap again. Will says he'll mark the new start before he moves a strip next time. Abel says the mark you've already got might be useful if you want two piles of papers to stay apart."
         "Tari reproduced the doubled space by shifting the starting position one extra tooth. They have two ways to use the old strip."
         :after #("measured-gap") :carry #(pencil.id)
         :reveal #(#(test worktop) #(ruler.id abel-home.id) #(comb.id bag.id)
                   #(sample satchel.id) #(will.id day-home.id))
         :pattern "try the two starts at ?thing")

      (Beat "cut-even-guide" "choose-even-strip" will.id
         "Back at home, you ask Will to cut off the part with the wide gap. He clips that bit into his tin as a reminder. From the even side you cut one whole group and leave the rest on the table. You mark its beginning and end, then check where the next group could start."
         "The uneven section went in Will's tin. Tari marked a short guide with one repeat."
         :after #("tried-the-slip") :group "pattern-job" :carry #(pencil.id)
         :reveal #(#(sample kitchen) #(offcut tin.id) #(locator sample))
         :pattern "make a short repeat with ?thing")
      (Beat "keep-even-part" "fit-repeat-edge" shelf
         "You put the short strip against the shelf edge. Will lifts one end and sets it down again on the middle mark to see where the next group would go. It lines up. You clip it to the shelf guide where neither of you will confuse the wide gap with the new starting point. Will hangs his paint comb up again."
         "The short repeat guide fits the shelf and can be used again. The original comb returned to its hook."
         :after #("cut-even-guide")
         :reveal #(#(locator shelf) #(comb.id day-home.id) #(tin.id day-home.id) #(keys.id day-home.id))
         :pattern "test the repeat guide at ?thing")
      (Beat "made-separator" "choose-wide-fold" will.id
         "Back at home, you ask Will to leave the long strip whole. You fold a little ridge across the wide space. There's room to stand the two groups of marks up on either side of the fold. Will empties his clips from the tin and uses one to hold the folded card upright in the entry tray."
         "The wide gap became a divider between two places for papers."
         :after #("tried-the-slip") :group "pattern-job"
         :reveal #(#(crease sample) #(sample tray)) :pattern "turn the wide gap into a fold with ?thing")
      (Beat "use-the-wide-gap" "try-paper-stacks" tray
         "You put one stack of notes on each side. You pull one out from the near stack and the far one stays behind the ridge. Will takes the clean paint comb out of the cloth bag and hangs it on its hook. You leave your pencil by the tray so either of you can name the two groups when the next papers come in."
         "The whole strip divides two piles in the tray. The original comb went back on its hook."
         :after #("made-separator")
         :reveal #(#(pencil.id tray) #(comb.id day-home.id) #(tin.id day-home.id) #(keys.id day-home.id))
         :pattern "test both paper piles in ?thing"))
    :rooms [day-home.id rose.id primrose.id abel-home.id]
    :cast {will.id day-home.id abel.id primrose.id}
    :props {pencil.id None satchel.id None comb.id None bag.id None keys.id None tin.id None dust.id abel-home.id
            brush.id None mat.id None ruler.id None sample None test None offcut None locator None crease None
            kitchen day-home.id shelf day-home.id tray day-home.id worktop primrose.id cat-seat abel-home.id}
    :local {sample (Entity "item" "the original stripe strip" #("strip") "Several even lines and one space twice as wide.")
            test (Entity "item" "the test stripe strip" #("test strip") "The wide gap can be copied by moving the paper one extra tooth.")
            offcut (Entity "item" "the wide-gap offcut" #("offcut") "A piece of original paper with the wide gap.")
            locator (Entity "item" "the repeat guide" #("guide") "One complete group, with a mark for starting the next.")
            crease (Entity "feature" "the divider fold" #("fold") "The old wide space stands upright between two paper piles.")
            kitchen (Entity "feature" "the clear table" #("table") "A flat surface for working on the painted scrap.")
            shelf (Entity "feature" "the shelf edge" #("shelf edge") "A place to keep the guide until the next work on the border.")
            tray (Entity "feature" "the entry paper tray" #("tray") "Papers get dropped here on the way in.")
            worktop (Entity "feature" "Abel's outside worktop" #("worktop") "A flat place away from the mat at number 29.")
            cat-seat (Entity "feature" "Dust's familiar seat" #("cat seat") "Dust can rest inside here after being brushed.")}
    :aliases {will.id #("will") abel.id #("abel")}
    :fixtures [pencil.id satchel.id comb.id bag.id keys.id tin.id brush.id mat.id ruler.id sample]
    :closed [abel-home.id]
    :open-holders {satchel.id "in" bag.id "in" tin.id "in" kitchen "on" shelf "on" tray "in"
                   worktop "on" cat-seat "on" sample "on"}
    :answers {"what happened to the comb pattern" pattern-answer
              "where is the repeat guide" (fn [world] (at-item world locator))
              "where is the wide gap offcut" (fn [world] (at-item world offcut))
              "where is the original stripe" (fn [world] (at-item world sample))
              "where is the comb" (fn [world] (at-item world comb.id))
              "where is dust" (fn [world] (at-item world dust.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check PatternInComb
    {"keep-even-part" [["What happened to the comb pattern?" "short repeat guide fitted to the shelf edge"]
                       ["Where is the repeat guide?" "on the shelf edge"]
                       ["Where is the wide gap offcut?" "in Will's pocket tin"]
                       ["Where is the original stripe?" "on the clear table"]
                       ["Where is the comb?" "at 27 Rose Bend"]
                       ["Where is Dust?" "on Dust's familiar seat"]]
     "use-the-wide-gap" [["What happened to the comb pattern?" "folded at its wide gap"]
                         ["Where is the repeat guide?" "haven't found"]
                         ["Where is the wide gap offcut?" "haven't found"]
                         ["Where is the original stripe?" "in the entry paper tray"]
                         ["Where is the comb?" "at 27 Rose Bend"]
                         ["Where is Dust?" "on Dust's familiar seat"]]}))
