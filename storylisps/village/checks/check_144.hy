"The Pocket for a Note. Erin helps Ron decide how much of his riddle to leave showing."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      erin-mat (village.fact "maplefold-29-maple-drive-doormat")
      stamp (village.fact "erin-muir-stamp")
      erin-satchel (village.fact "erin-muir-satchel")
      gloves (village.fact "erin-muir-gloves")
      erin-bag (village.fact "erin-muir-cloth-bag")
      ron-mat (village.fact "maplefold-31-red-sill-doormat")
      case (village.fact "ron-ford-needle-case")
      pencil (village.fact "ron-ford-pencil")
      ron-bag (village.fact "ron-ford-cloth-bag")
      ron-satchel (village.fact "ron-ford-satchel")
      erin (village.one stamp.id "owner")
      ron (village.one case.id "owner")
      home (village.one erin.id "home")
      ron-home (village.one ron.id "home")
      maple (village.one home.id "street")
      red (village.one ron-home.id "street")
      period "autumn-afternoon"
      erin-hook "erins-note-hook"
      ron-hook "rons-note-hook"
      ron-shelf "rons-needle-shelf"
      ron-desk "rons-riddle-desk"
      erin-table "erins-small-reading-table"
      rail "rons-gate-rail"
      cloth "spare-cloth-for-a-note"
      fixed "rons-open-note-pocket"
      behind "rons-closed-answer-pocket"
      travel "rons-folded-note-pocket"
      opening "rons-riddle-opening"
      answer "rons-folded-riddle-answer"
      invite-mark "read-me-symbol")

(assert (in ron.id (erin.targets "neighbor")))
(assert (= (get erin.fields "role") "teacher"))
(assert (= (get ron.fields "group") "elder"))
(assert (in red.id (maple.targets "joins")))
(for [[item owner building slot] [[erin-mat home home "floor"] [stamp erin home "hook"]
                                  [erin-satchel erin home "hook"] [gloves erin home "hook"]
                                  [erin-bag erin home "hook"] [ron-mat ron-home ron-home "floor"]
                                  [case ron ron-home "shelf"] [pencil ron ron-home "desk"]
                                  [ron-bag ron ron-home "hook"] [ron-satchel ron ron-home "hook"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(building.id slot))))
(assert (not (case.allowed? "take" erin.id)))
(assert (not (ron-mat.allowed? "shift" ron.id)))

(defn riddle-answer [world]
  (cond
    (and (= (.get world.positions opening) fixed) (= (.get world.positions fixed) rail)
         (= (.get world.positions answer) behind) (in "read-only-the-open-line" world.story))
      "The first line can be read from beside Ron's gate. The answer is folded behind it."
    (and (= (.get world.positions answer) (.get world.positions opening) travel)
         (= (.get world.positions travel) ron-satchel.id) (in "read-the-folded-note-together" world.story))
      "Ron shared both lines at Erin's table and kept them together in his traveling pocket."
    True "Ron hasn't decided how he wants to share the two lines yet."))

(setv PocketForANote
  (connected-story
    "The Pocket for a Note" home.id
    "You're Erin Muir. Ron wrote a two-line riddle for your class. He wants somebody to try the first line without seeing the answer. Now he keeps folding it around the other way and missing which side he meant you to read. You have a stamp that can mark the opening line. Ron has some spare cloth and an idea about a pocket."
    "Help Ron test a note pocket that gives the reader time to answer."
    {"read-only-the-open-line" #("a-riddle-at-the-gate" "You stop by the opening line and try to think of an answer. Ron rests his hand on the back pocket. He waits until you say you're ready to hear it.")
     "read-the-folded-note-together" #("two-lines-at-one-table" "Ron puts the pocket away without folding the paper itself this time. “Now I know which side opens,” he says. You can see where he kept the pause.")}
    #((Beat "pack-for-rons-door" "take-your-mark-and-paper" erin-mat.id
        (+ "You wipe the damp off on the " (erin-mat.attribute "base" period) " mat before you step back for your things. "
           "The " (gloves.attribute "hue" period) " gloves go on. The paper goes in the satchel and the wood stamp in your cloth bag, where it can't put a dent in the page. "
           "It's a little leaf stamp. Ron says a leaf is a better sign for open here than an arrow that can point either way.")
        "Erin packed her paper and leaf stamp in different bags for Ron's visit."
        :reveal #(#(gloves.id "pack") #(erin-satchel.id "pack") #(erin-bag.id "pack") #(stamp.id erin-bag.id))
        :pattern "pack the riddle things beside ?thing")
      (Beat "hear-rons-first-line" "ask-which-side-to-show" ron-mat.id
        (+ "At number 31 you wipe your shoes on the " (ron-mat.attribute "base" period) " mat. "
           "Ron opens just enough of his paper to show the first line. What opens every morning and has no handle? "
           "You start to look for the answer. He puts one finger on the fold. “I want them to have time before that bit.”")
        "Ron showed the opening line and explained why he wanted the answer covered."
        :after #("pack-for-rons-door") :pattern "try the first line beside ?thing")
      (Beat "check-rons-sewing-kit" "find-the-spare-cloth" ron.id
        "Ron takes a needle from its case and threads it and finds a piece of cloth in his shopping bag. He sets his satchel alongside it to check how much the cloth could fold in. With his pencil he writes the answer on its own slip and turns the paper over. “I’ll give you the same chance as everybody else,” he says."
        "Ron set out his own sewing tools, cloth and satchel and wrote the answer separately."
        :after #("hear-rons-first-line")
        :reveal #(#(cloth ron-desk) #(opening ron-desk) #(answer ron-desk) #(case.id ron-shelf)
                  #(pencil.id ron-desk) #(ron-bag.id ron-hook) #(ron-satchel.id ron-desk))
        :pattern "compare the pocket cloth with ?thing")
      (Beat "stamp-the-first-line" "make-the-opening-mark" ron.id
        "You put the wood stamp beside Ron's first line and leave a small leaf on its margin. He turns the slip around and finds the mark by looking down at one corner. “If I make the pockets a different width, I could find the answer from the other side,” he says."
        "Erin stamped the opening slip, and Ron chose a cue that would keep it distinct from the answer."
        :after #("check-rons-sewing-kit") :carry #(erin-bag.id) :reveal #(#(invite-mark opening))
        :pattern "mark the opening line with ?thing")
      (Beat "assemble-the-gate-pocket" "make-a-front-and-back" ron.id
        "Ron says he's happy for someone to try the first line at the gate. You hold the cloth while he sews an open pocket across its front and a narrower one behind it. He puts the first line in the open one, leaf up. The answer goes behind. He hangs both on the rail and asks you to check from the pavement."
        "Ron installed a reading pocket at the gate and covered the answer in a different sleeve."
        :after #("stamp-the-first-line") :group "how-to-share"
        :reveal #(#(fixed rail) #(cloth fixed) #(behind fixed) #(opening fixed) #(answer behind))
        :pattern "make a gate pocket with ?thing")
      (Beat "read-only-the-open-line" "test-the-one-visible-line" rail
        "From outside the rail you can read the line about the handle. You try to catch the back of the answer without reaching through the gate. All you can see is the front slip and its leaf. “That leaves me the time to think,” you tell Ron. He leaves the answer in place."
        "Erin verified that the open line could be read while the second slip stayed covered."
        :after #("assemble-the-gate-pocket") :pattern "test the visible line at ?thing")
      (Beat "make-a-folded-pocket" "give-the-riddle-two-sides" ron.id
        "Ron asks if you could try the riddle at your table instead. He folds the cloth to make one covered place for the two slips and stitches the fold where it opens. You hold the first line above the answer while he puts them in. He puts the pocket inside his satchel and comes with you."
        "Ron made a traveling pocket and carried both slips to read with Erin."
        :after #("stamp-the-first-line") :group "how-to-share"
        :reveal #(#(travel ron-satchel.id) #(cloth travel) #(opening travel) #(answer travel)
                  #(ron-satchel.id ron.id) #(ron.id home.id))
        :pattern "make a traveling pocket with ?thing")
      (Beat "read-the-folded-note-together" "give-the-reader-the-pause" ron.id
        "At your table Ron takes the pocket out. He slides just the leaf-marked line toward you first. You say a window, then wait. He asks if you're ready, slides the other slip out, and lets you read it. It says the curtain. He puts both slips back in the same order and returns the pocket to his satchel."
        "Ron shared both slips with Erin and kept their order in his own pocket."
        :after #("make-a-folded-pocket") :pattern "read the two lines in order with ?thing"))
    :rooms [home.id maple.id red.id ron-home.id]
    :cast {ron.id ron-home.id}
    :props {erin-mat.id None stamp.id erin-hook erin-satchel.id erin-hook gloves.id erin-hook erin-bag.id erin-hook
            ron-mat.id None case.id ron-shelf pencil.id ron-desk ron-bag.id ron-hook ron-satchel.id ron-hook
            erin-hook home.id erin-table home.id ron-hook ron-home.id ron-shelf ron-home.id ron-desk ron-home.id
            rail ron-home.id cloth None fixed None behind None travel None opening None answer None invite-mark None}
    :local {erin-hook (Entity "feature" "Erin's hall hook" #() "The two bags are easy to find on the way out.")
            erin-table (Entity "feature" "Erin's reading table" #("table") "Two people can look at one note from here.")
            ron-hook (Entity "feature" "Ron's hall hook" #() "The cloth bag and satchel belong here.")
            ron-shelf (Entity "feature" "Ron's needle shelf" #() "A short shelf where he keeps his case.")
            ron-desk (Entity "feature" "Ron's desk" #("desk") "Room for a note and its second slip.")
            rail (Entity "feature" "Ron's gate rail" #("gate") "A note can be read from the path beside the rail.")
            cloth (Entity "item" "the pocket cloth" #() "A clean wide piece to sew or fold.")
            fixed (Entity "feature" "the open gate pocket" #("gate pocket") "The leaf on the first slip is on the exposed side.")
            behind (Entity "feature" "the covered back pocket" #("back pocket") "A narrower sleeve for the answer.")
            travel (Entity "item" "the covered traveling pocket" #("travel pocket") "Both slips fit under one cloth fold.")
            opening (Entity "item" "the riddle opening" #("opening") "What opens every morning and has no handle?")
            answer (Entity "item" "the folded answer" #("answer") "Ron can reveal it when the reader is ready.")
            invite-mark (Entity "feature" "the leaf mark" #("leaf") "A little stamped leaf marks the opening slip.")}
    :aliases {ron.id #("ron")}
    :details {ron-home.id "At 31 Red Sill, Ron has invited Erin up to his doorstep."}
    :fixtures [erin-mat.id stamp.id erin-satchel.id gloves.id erin-bag.id ron-mat.id case.id pencil.id
               ron-bag.id ron-satchel.id cloth travel opening answer]
    :open-holders {erin-hook "on" ron-hook "on" ron-shelf "on" ron-desk "on" rail "on" fixed "in"
                   erin-bag.id "in" ron-satchel.id "in" opening "on"}
    :answers {"how did ron share the riddle" riddle-answer
              "where is the answer slip" (fn [world] (at-item world answer))
              "where is the needle case" (fn [world] (at-item world case.id))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check PocketForANote
    {"read-only-the-open-line" [["How did Ron share the riddle?" "first line can be read from beside Ron's gate"]
                                 ["Where is the answer slip?" "with the covered back pocket"]
                                 ["Where is the needle case?" "on Ron's needle shelf"]]
     "read-the-folded-note-together" [["How did Ron share the riddle?" "Ron shared both lines at Erin's table"]
                                     ["Where is the answer slip?" "with the covered traveling pocket"]
                                     ["Where is the needle case?" "on Ron's needle shelf"]]}))
