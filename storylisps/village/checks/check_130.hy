"The Fold Past the Border. Two neighbors try the same walk with different ways to record it."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [at-item connected-story])
(import storylisps.village.checks.replay [run-story-check])

(setv village (Village)
      pencil (village.fact "niall-price-pencil")
      mat (village.fact "kingfisher-31-leat-road-doormat")
      needle-case (village.fact "sue-hale-needle-case")
      hat (village.fact "sue-hale-rain-hat")
      tin (village.fact "sue-hale-pocket-tin")
      gloves (village.fact "sue-hale-gloves")
      maple (village.fact "maple-drive")
      red (village.fact "red-sill")
      acorn (village.fact "acorn-row")
      elm (village.fact "elm-turn")
      niall (village.one pencil.id "owner")
      sue (village.one needle-case.id "owner")
      origin (village.one niall.id "home")
      home (village.one mat.id "kept-at")
      kingfisher (village.one origin.id "street")
      leat (village.one home.id "street")
      dock (village.fact "dock-end")
      table "sue-hall-table"
      writing-board "niall-hard-writing-board"
      fold "sue-folded-walk-strip"
      counter "sue-flat-tin-counter"
      rise-note "red-sill-rise-mark"
      bend-note "elm-turn-bend-mark"
      result "acorn-row-observation")

(assert (= dock.district "kingfisher"))
(assert (= maple.district red.district acorn.district elm.district "maplefold"))
(assert (= (sue.one "home") home.id))
(assert (= (get niall.fields "role") "librarian"))
(assert (in sue.id (niall.targets "neighbor")))
(for [[left right] [[kingfisher leat] [kingfisher dock] [dock maple] [maple red] [red acorn] [acorn elm] [elm maple]]]
  (assert (in right.id (left.targets "joins")))
  (assert (in left.id (right.targets "joins"))))
(for [[item owner place slot use] [[pencil niall origin "desk" "write"] [mat home home "floor" "wipe"]
                                   [needle-case sue home "shelf" "store"] [hat sue home "hook" "wear"]
                                   [tin sue home "shelf" "keep"] [gloves sue home "hook" "warm"]]]
  (assert (= (item.one "owner") owner.id))
  (assert (= (village.initial-placement item.id) #(place.id slot)))
  (assert (= (get item.fields "use") use)))

(defn route-answer [world]
  (cond
    (and (= (.get world.positions rise-note) writing-board)
         (= (.get world.positions result) writing-board)
         (= (.get world.positions counter) writing-board))
      "Sue led from Maple Drive up Red Sill to Acorn Row. Niall wrote both marks on one stiff card so the changes could be seen side by side."
    (and (= (.get world.positions bend-note) fold)
         (= (.get world.positions result) fold)
         (= (.get world.positions fold) sue.id))
      "Niall led from Maple Drive round Elm Turn to Acorn Row. Sue held the fold, with one mark for each opening, and will show readers where to unfold it."
    True "Sue and Niall are still deciding how to take the notes."))

(defn border-answer [world]
  (if (in "step-onto-maple-drive" world.story)
    "Dock End in Kingfisher joins Maple Drive in Maplefold. You can start the loop toward Red Sill or Elm Turn."
    "Sue and Niall haven't crossed the border together yet."))

(setv FoldPastTheBorder
  (connected-story
    "The Fold Past the Border" origin.id
    "You're Niall Price. Last week the library's walking notes said, ‘A pleasant turn after the hill.’ Two readers came back asking which turn and which hill. Sue said she'd take you round the Maplefold loop herself. You've ruled a wide sheet so you can set two corners next to one another. She's asked you to bring your pencil and leave room to be surprised."
    "Cross into Maplefold and make a walking note someone can use outdoors."
    {"finish-the-stiff-notes" #("two-corners-side-by-side" "You look down at the short marks while Sue looks back up the real street. She points out that you wrote DOWN where your pencil had been pointing uphill. You leave the correction in view as well.")
     "finish-the-folded-notes" #("one-corner-at-a-time" "Sue closes the last fold and tries the beginning again. She shows you just one mark. You know exactly which way she means before she says the street name.")}
    #((Beat "pack-the-writing-board" "take-nialls-pencil" pencil.id
        "You take your pencil from the desk at 29 Kingfisher Way and tuck it under the clip on the writing board. You leave the top of the paper empty. Sue doesn't like a walk to begin with somebody telling her what the important part is."
        "Niall brought his pencil and an empty stiff board for the walk."
        :reveal #(#(pencil.id "pack") #(writing-board "pack")) :pattern "pack ?thing for the walk")
      (Beat "set-out-from-leat-road" "see-sues-fold" sue.id
        "At 31 Leat Road you wipe both soles on the mat. Sue finishes a loose stitch in the cloth back of a narrow folded strip, then slides the needle into its case. “Paper tears if you keep opening it with gloves.” She puts the case away and takes her little tin, gloves and rain hat. She meets you at Dock End with the folded strip."
        "Sue repaired the fold indoors, stored the needle safely, and set out in her own rain gear."
        :after #("pack-the-writing-board") :carry #(pencil.id)
        :reveal #(#(hat.id sue.id) #(gloves.id sue.id) #(tin.id sue.id) #(fold sue.id) #(sue.id dock.id))
        :pattern "ask ?thing what to bring")
      (Beat "find-the-district-edge" "compare-the-two-boards" sue.id
        "At Dock End, the wide sheet lifts first at the corner away from your pencil. Sue catches it with her gloved palm. From her tin she takes a little flat counter and slips it under the top clip. “This will keep the whole sheet put. Mine only needs one fold open at a time.” She points across to Maple Drive. “That's where Kingfisher ends and Maplefold starts.”"
        "Sue compared a weighted stiff sheet with a narrow strip that exposes one note at a time."
        :after #("set-out-from-leat-road") :carry #(writing-board)
        :reveal #(#(counter writing-board) #(sue.id maple.id)) :pattern "ask ?thing about the corner in the wind")
      (Beat "step-onto-maple-drive" "ask-about-the-two-turns" sue.id
        "You follow Sue onto Maple Drive. She shows you where Red Sill starts to rise and where Elm Turn bends the other way. “Either gets to Acorn Row. If I tell you the corners, you can write them all out. Or you can tell me from in front and I'll open one fold each time you stop.”"
        "Sue and Niall crossed the border on the real Dock End connection and found both ways to Acorn Row."
        :after #("find-the-district-edge") :pattern "ask ?thing which turns make the loop")
      (Beat "start-the-stiff-notes" "let-sue-lead" sue.id
        "You ask Sue to take the Red Sill side first. She starts uphill and waits until she can turn back without you mistaking it for the next corner. At the rise, she tells you to take your board out."
        "Sue led Niall to the first observation on Red Sill."
        :after #("step-onto-maple-drive") :group "walk-notes"
        :reveal #(#(sue.id red.id)) :pattern "ask ?thing to lead past red sill")
      (Beat "mark-the-rise" "set-down-the-first-mark" sue.id
        "Sue puts one foot higher than the other to show you how early the rise begins. You write RED SILL next to the mark before you follow her. The counter keeps the whole sheet flat enough for you to see where the second mark will go."
        "Niall wrote the Red Sill rise on the board while Sue led."
        :after #("start-the-stiff-notes") :carry #(writing-board pencil.id)
        :reveal #(#(rise-note writing-board) #(sue.id acorn.id)) :pattern "mark the rise with ?thing")
      (Beat "finish-the-stiff-notes" "put-both-marks-together" sue.id
        "At Acorn Row, the bend brings the two little lines you drew closer together. Sue holds your board from one side while you write BEND. You can see where the uphill bit stopped without having to turn the sheet. Sue says she'll use this one herself to take the group round next week."
        "Niall made a single side-by-side weatherproof reference for Sue's next guided walk."
        :after #("mark-the-rise") :carry #(writing-board pencil.id)
        :reveal #(#(result writing-board) #(writing-board sue.id)) :pattern "show both marks to ?thing")
      (Beat "start-the-pocket-notes" "take-the-elm-turn" sue.id
        "“Let me go in front this time.” You ask Sue to take your pencil. She keeps the folded strip in her palm and you head toward Elm Turn, where you can call back from the bend. She waits for you to say where the first fold belongs."
        "Niall led toward Elm Turn and lent Sue his pencil to make the compact notes."
        :after #("step-onto-maple-drive") :carry #(pencil.id) :group "walk-notes"
        :reveal #(#(pencil.id sue.id) #(sue.id elm.id)) :pattern "offer to lead ?thing around elm turn")
      (Beat "mark-the-bend" "call-the-elm-mark" sue.id
        "At Elm Turn you point just where the straight edge disappears around the corner. Sue opens one fold and draws a bent mark. “Don't tell me the next part yet. I can put this down with one glove without getting the paper wet.” She puts the pencil in her coat and follows you toward Acorn Row."
        "Sue made a single-use Elm Turn cue on the first fold."
        :after #("start-the-pocket-notes")
        :reveal #(#(bend-note fold) #(sue.id acorn.id)) :pattern "call out the bend for ?thing")
      (Beat "finish-the-folded-notes" "put-one-mark-on-each-fold" sue.id
        "At Acorn Row you ask Sue to open the next fold and leave the first one shut. She makes a little mark where you can see the beginning of Red Sill on the return side. Then she gives you the pencil back. This strip can go with each reader, so they have something to open after every turn."
        "Sue made a compact sequence of cues for readers walking the loop independently."
        :after #("mark-the-bend") :reveal #(#(result fold) #(pencil.id "pack"))
        :pattern "finish the pocket notes with ?thing"))
    :rooms [origin.id kingfisher.id leat.id home.id dock.id maple.id red.id elm.id acorn.id]
    :cast {sue.id home.id}
    :props {pencil.id None mat.id None needle-case.id None hat.id None tin.id None gloves.id None
            table home.id writing-board origin.id fold table counter tin.id rise-note None bend-note None result None}
    :local {table (Entity "feature" "Sue's hall table" #("table") "A stitch can be finished away from the mat.")
            writing-board (Entity "item" "the stiff writing board" #("board") "It can show a hill and a bend at once.")
            fold (Entity "item" "the narrow folded strip" #("strip") "A cloth back keeps the folds from tearing.")
            counter (Entity "item" "the flat counter" #("counter") "It fits under the writing board's clip.")
            rise-note (Entity "item" "the Red Sill rise mark" #("rise") "The climb begins before the next corner.")
            bend-note (Entity "item" "the Elm Turn bend mark" #("bend") "The straight edge gives out on the turn.")
            result (Entity "item" "the Acorn Row mark" #("mark") "A mark to make at the meeting of the two approaches.")}
    :open-holders {table "on" writing-board "on" fold "in" tin.id "in"}
    :fixtures [pencil.id mat.id needle-case.id hat.id tin.id gloves.id writing-board fold counter rise-note bend-note result]
    :details {home.id "Sue has invited you into 31 Leat Road to see her folded strip."
              dock.id "On this side of the junction you're still on Dock End."
              maple.id "Maple Drive joins Dock End and has turns toward Red Sill and Elm Turn."
              acorn.id "Acorn Row meets Red Sill on one side and Elm Turn on the other."}
    :answers {"how did you make the walking notes" route-answer
              "where does maplefold start" border-answer
              "where is sue's needle case" (fn [world] (at-item world needle-case.id))
              "where is the acorn row mark" (fn [world] (at-item world result))}
    :village village))

(when (= __name__ "__main__")
  (run-story-check FoldPastTheBorder
    {"finish-the-stiff-notes" [["How did you make the walking notes?" "Sue led from Maple Drive up Red Sill"]
                              ["Where does Maplefold start?" "Dock End in Kingfisher joins Maple Drive"]
                              ["Where is Sue's needle case?" "at 31 Leat Road"]
                              ["Where is the Acorn Row mark?" "on the stiff writing board"]]
     "finish-the-folded-notes" [["How did you make the walking notes?" "Niall led from Maple Drive round Elm Turn"]
                               ["Where does Maplefold start?" "toward Red Sill or Elm Turn"]
                               ["Where is Sue's needle case?" "at 31 Leat Road"]
                               ["Where is the Acorn Row mark?" "in the narrow folded strip"]]}))
