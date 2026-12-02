"The Count Ray Remembers. Four napkins, two interruptions, and a better way to check."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      mina-tin (village.fact "mina-soto-pocket-tin")
      gloves (village.fact "mina-soto-gloves")
      bottle (village.fact "mina-soto-water-bottle")
      chalk (village.fact "ray-soto-chalk-box")
      notebook (village.fact "ray-soto-notebook")
      pencil (village.fact "ray-soto-pencil")
      ray-tin (village.fact "ray-soto-pocket-tin")
      stitch (village.fact "maplefold-stitch")
      brush (village.fact "maplefold-stitch-brush")
      whistle (village.fact "maplefold-whistle")
      mina (village.one mina-tin.id "owner")
      ray (village.one chalk.id "owner")
      moss (village.one brush.id "owner")
      rin (village.fact "rin-dan")
      origin (village.one mina.id "home")
      home (village.one moss.id "home")
      maple (village.one origin.id "street")
      red (village.one home.id "street")
      desk "dan-napkin-table"
      hook "dan-stitch-hook"
      window "whistle-high-perch"
      cat-box "stitch-resting-box"
      basket "unsorted-napkin-basket"
      tray "checked-napkin-tray"
      tally "ray-four-napkin-tally"
      cue "chalk-ready-cue"
      counter "tin-paper-square"
      cloth-count 4
      linens (tuple (gfor n (range cloth-count) f"dan-napkin-{n}")))

(assert (= (get ray.fields "age") 9))
(assert (= (get rin.fields "age") 5))
(assert (in mina.id (ray.targets "parent")))
(assert (= (rin.one "parent") moss.id))
(assert (= (stitch.one "home") (whistle.one "home") home.id))
(assert (= (stitch.one "owner") (whistle.one "owner") moss.id))
(assert (= (brush.one "used-with") stitch.id))
(assert (= (get stitch.fields "species") "cat"))
(assert (= (get whistle.fields "species") "finch"))
(assert (in red.id (maple.targets "joins")))
(for [[item owner place slot use] [[mina-tin mina origin "shelf" "keep"] [gloves mina origin "hook" "warm"]
                                   [bottle mina origin "shelf" "drink"] [chalk ray origin "shelf" "draw"]
                                   [notebook ray origin "desk" "record"] [pencil ray origin "desk" "write"]
                                   [ray-tin ray origin "shelf" "keep"] [brush moss home "hook" "groom"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use)))

(defn count-answer [world]
  (cond
    (and (= (.get world.positions tally) notebook.id)
         (= (.get world.positions notebook.id) rin.id)
         (all (gfor item linens (= (.get world.positions item) basket))))
      "Rin can check all four napkins against Ray's numbered pencil marks. Ray showed them how to count each folded edge once."
    (and (= (.get world.positions cue) tray)
         (all (gfor item linens (= (.get world.positions item) tray))))
      "Four napkins are on the chalk-marked ready tray. The basket is empty, so Ray can resume without remembering a number."
    True "The napkins still need a full check."))

(defn pets-answer [world]
  (if (and (= (.get world.positions stitch.id) cat-box)
           (= (.get world.positions whistle.id) window)
           (= (.get world.positions brush.id) hook))
    "Stitch settled in its box after Moss brushed it. Whistle stayed at the high perch."
    "Stitch hasn't settled away from the work yet."))

(setv CountRayRemembers
  (connected-story
    "The Count Ray Remembers" origin.id
    "You're Ray Soto. Mina needs to know how many of the lunch napkins have dry corners before she brings the bread out. You counted them yesterday for practice. Today they have to be carried over to Moss's house too. You say you'll remember how far you've got this time."
    "Finish checking the napkins and make the count easy to recover after an interruption."
    {"teach-the-count" #("rin-can-check-the-line" "Rin puts a finger on the fourth mark and says, “If you left now, I'd still see the last one.” You move your elbow off the page.")
     "finish-the-ready-tray" #("nothing-left-to-remember" "Moss asks you what number you got to. For a moment you can't think of it. You show them the empty basket and the ready tray. The bread can come out anyway.")}
    #((Beat "pack-the-check" "bring-a-counting-kit" mina.id
        "Mina has her gloves on to carry the basket through the cold yard. She takes a drink from her bottle and puts it down on the shelf. From her pocket tin she gives you a square of card she uses to hold her place in a list. You put it in your tin and gather your chalk box, notebook and pencil. “Use what helps. Tell me which one helped afterward.”"
        "Mina packed to go with Ray and lent a place card from her tin."
        :reveal #(#(counter ray-tin.id) #(chalk.id "pack") #(notebook.id "pack") #(pencil.id "pack")
                   #(ray-tin.id "pack") #(gloves.id mina.id) #(basket home.id) #(mina.id home.id))
        :pattern "ask ?thing what to take for the napkins")
      (Beat "lose-your-place" "start-the-napkin-check" moss.id
        "At 23 Red Sill you unfold one dry corner and put it back with the others. Whistle calls from its high perch as you begin the next. Stitch noses your elbow, then asks for more with its forehead. Moss takes the cat's brush off the hook and draws it along its back. Stitch climbs into its box. By then both the folded corners by your hand look like the one you've done."
        "Ray lost his place when Whistle called and Stitch came to the table. Moss settled the cat."
        :after #("pack-the-check") :carry #(ray-tin.id)
        :reveal #(#(stitch.id cat-box) #(whistle.id window) #(brush.id hook))
        :pattern "start the check with ?thing")
      (Beat "check-the-dry-corners" "ask-what-a-mark-means" mina.id
        "“I think it was two.” Mina opens your notebook instead of asking you to guess again. You begin from the left and touch the corner of each napkin before you mark it with the pencil. One, two, three, four. You move the square from your tin along the edge as you go. The corners are dry. “Which mark can someone else check?” Mina asks."
        "Ray restarted, checked each dry corner once, and paired pencil marks with the physical folds."
        :after #("lose-your-place") :carry #(notebook.id pencil.id)
        :reveal #(#(counter notebook.id) #(tally notebook.id))
        :pattern "match the corners to marks with ?thing")
      (Beat "practise-with-rin" "show-rin-the-pencil-marks" rin.id
        "Rin starts by touching the last one you touched. “I can't see if you counted that corner.” You turn the book to them and shade a separate square beside every mark so there's somewhere to put a finger down. You leave the napkins in one basket and let Rin start at the other end."
        "Ray made a check visible to another person without moving the napkins."
        :after #("check-the-dry-corners") :carry #(notebook.id) :group "remember-plan"
        :reveal #(#(notebook.id desk) #(pencil.id desk))
        :pattern "show ?thing how to check the count")
      (Beat "teach-the-count" "hand-over-the-check" rin.id
        "Rin touches a corner and then the first square. You start to say the next number and they stop you with one hand. They find the last square without you. You let them keep the notebook for the next check. The square of card goes back in your tin."
        "Rin independently checked the folds and kept Ray's notebook."
        :after #("practise-with-rin")
        :reveal #(#(notebook.id rin.id) #(counter ray-tin.id))
        :pattern "let ?thing make the check")
      (Beat "set-out-the-empty-tray" "make-the-chalk-ready-mark" mina.id
        "“What if we put each one somewhere new after we look?” You use your chalk box to mark READY across the tray and set it empty beside the napkin basket. Mina pushes the tray away from your notebook. “So you can see the difference even if you don't open the book.”"
        "Ray set up an empty checked tray, separate from the unsorted basket."
        :after #("check-the-dry-corners") :carry #(chalk.id) :group "remember-plan"
        :reveal #(#(cue tray) #(chalk.id desk) #(notebook.id desk))
        :pattern "ask ?thing to set up a ready tray")
      (Beat "finish-the-ready-tray" "move-each-checked-corner" tray
        "You look at a corner, then move that napkin to the chalk side. Whistle calls again before the last one. You look back and can see that one napkin is still in the basket. You check its corner and set it on the others. You never have to ask which one you put down."
        "Ray transferred all four dry napkins to the ready tray and recovered from a fresh interruption."
        :after #("set-out-the-empty-tray")
        :reveal (+ #(#(counter ray-tin.id)) (tuple (gfor cloth linens #(cloth tray))))
        :pattern "move the checked napkins to ?thing"))
    :rooms [origin.id maple.id red.id home.id]
    :cast {mina.id origin.id moss.id home.id rin.id home.id stitch.id home.id whistle.id window}
    :props (| {mina-tin.id None gloves.id None bottle.id None chalk.id None notebook.id None pencil.id None ray-tin.id None
               brush.id hook desk home.id hook home.id window home.id cat-box home.id basket origin.id tray home.id
               tally None cue None counter mina-tin.id}
              (dfor item linens item basket))
    :local (| {desk (Entity "feature" "the Dan table" #("table") "A notebook can lie open beside the basket.")
               hook (Entity "feature" "Stitch's brush hook" #("hook") "Moss hangs the brush here.")
               window (Entity "feature" "the high perch" #("perch") "Whistle can see the window from here.")
               cat-box (Entity "feature" "the resting box" #("box") "Stitch can stop for a groom and then settle here.")
               basket (Entity "feature" "the napkin basket" #("basket") "Napkins waiting to be checked go here.")
               tray (Entity "feature" "the ready tray" #("tray") "Ray can sort out the checked cloths here.")
               tally (Entity "item" "the pencil tally" #("tally") "One mark for each dry corner.")
               cue (Entity "item" "the chalk word READY" #("word") "The chalk labels the tray.")
               counter (Entity "item" "Mina's square of card" #("card") "It keeps your place in a row.")}
              (dfor [n item] (enumerate linens 1)
                item (Entity "feature" f"folded napkin {n}" #() "A lunch napkin with a dry corner.")))
    :open-holders {desk "on" hook "on" window "on" cat-box "in" basket "in" tray "on"
                   mina-tin.id "in" ray-tin.id "in" notebook.id "in"}
    :fixtures [mina-tin.id gloves.id bottle.id chalk.id notebook.id pencil.id ray-tin.id brush.id tally cue counter]
    :details {home.id "Moss has let you set out the napkins at 23 Red Sill."}
    :answers {"how can you check the count now" count-answer
              "where are stitch and whistle" pets-answer
              "where is the notebook" (fn [world] (at-item world notebook.id))
              "where is the place card" (fn [world] (at-item world counter))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check CountRayRemembers
    {"teach-the-count" [["How can you check the count now?" "Rin can check all four napkins"]
                        ["Where are Stitch and Whistle?" "Whistle stayed at the high perch"]
                        ["Where is the notebook?" "Rin Dan has Ray's notebook"]
                        ["Where is the place card?" "in Ray's pocket tin"]]
     "finish-the-ready-tray" [["How can you check the count now?" "Four napkins are on the chalk-marked ready tray"]
                             ["Where are Stitch and Whistle?" "Stitch settled in its box"]
                             ["Where is the notebook?" "on the Dan table"]
                             ["Where is the place card?" "in Ray's pocket tin"]]}))
