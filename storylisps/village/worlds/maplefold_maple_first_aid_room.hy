"An arrow, a folding board, and two ways to hold it."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hall (v.fact "maple-first-aid-room")
      road (v.fact "maple-drive")
      sami (v.fact "sami-park")
      lise (v.fact "lise-clay")
      step (v.fact "maple-first-aid-room-waiting-step")
      mat "maple-arrow-mat"
      board "maple-arrow-board"
      wrong "maple-arrow-road-edge"
      right "maple-arrow-door-edge"
      arrow "maple-arrow-card"
      support "maple-arrow-support"
      strip "maple-arrow-name-strip")

(assert (= (get hall.fields "access") "public"))
(assert (hall.allowed? "manage" sami.id))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get sami.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")
             (in sami.id (lise.targets "neighbor"))))
(assert (and (= (get step.fields "setting") "outside")
             (= (step.one "building") hall.id)))

(setv entry-room road.id
      anchor-facts #("maple-first-aid-room" "maple-drive" "sami-park"
                     "lise-clay" "maple-first-aid-room-waiting-step"))

(defn board-place [w]
  (if (= (.get w.positions board) sami.id)
    "Sami is holding the board. Its face is not visible from outside his hands."
    (at-item w board)))

(defn arrow-state [w]
  (cond
    (not (in "try-arrow" w.story))
      "The arrow card has not been placed on the board."
    (not (in "turn-arrow" w.story))
      "Lise put the arrow at the road edge. From the street it points away from the entrance."
    (= (.get w.positions board) sami.id)
      "The arrow is at the door edge, but the board's face is hidden while Sami holds it."
    True
      "The arrow is at the door edge and points toward the entrance."))

(defn lise-plan [w]
  (cond
    (in "test-paving" w.story)
      "Lise saw the card wobble on the mat, then found a flat place on the paving. She now thinks a support could work there."
    (in "ask-corner" w.story)
      "Lise is against a support on the mat: she saw its corner wobble."
    (in "sight-door" w.story)
      "Lise wants to see whether the board can stand, but has not tested a support."
    True
      "Lise has not yet settled on a way to hold the board."))

(defn board-work [w]
  (cond
    (in "support-mark" w.story)
      "Lise marked the name strip while the board stood on the folded card."
    (in "turn-mark" w.story)
      "Lise marked the name strip while Sami held the board."
    (in "support-board" w.story)
      "The board is on the folded card; the name strip is not marked yet."
    (in "lift-board" w.story)
      "Sami is holding the board for Lise; the name strip is not marked yet."
    (in "choose-support" w.story)
      "The support is the plan, but the board has not been lifted onto it."
    (in "choose-turns" w.story)
      "Taking turns is the plan, but Sami has not lifted the board."
    True
      "The name strip has not been marked."))

(defn support-state [w]
  (cond
    (in "support-board" w.story)
      "The folded card supports the board on the paving."
    (in "fold-card" w.story)
      "The card is folded on the paving. It is not holding the board yet."
    (in "test-paving" w.story)
      "The card is flat on the mat; Lise has found a place to fold it."
    True
      "A piece of stiff card lies flat on the mat."))

(defn mistake-state [w]
  (cond
    (in "turn-arrow" w.story)
      "Lise first placed the arrow at the road edge. You moved it to the door edge after Sami checked the view."
    (in "sight-door" w.story)
      "Sami saw that the arrow points away from the entrance. It is still at the road edge."
    (in "try-arrow" w.story)
      "Lise has placed the arrow at the road edge; nobody has checked it from the street yet."
    True
      "Lise has not placed the arrow card yet."))

(setv story-type
  (connected-story
    "Sami's Arrow in the Air"
    road.id
    "A board slips sideways in Sami Park's hands outside the Maple First Aid Room. Its loose arrow card taps against his coat. Lise Clay reaches for one end, but the other is already dipping toward the paving. Sami wants a clear arrow for people coming along Maple Drive. Lise wants a steady surface to mark the room's name. They could use another pair of hands."
    "Help Sami and Lise make a clear arrow, then find a way for Lise to mark the board."
    {"turns-end" #("board-on-mat" "The marked board rests on the mat outside the room.")
     "support-end" #("board-on-support" "The marked board stands on its card support outside the room.")}
    #(
      (Beat "catch-board" "catch-board" sami.id
        "You catch the dipping end before it reaches the paving. ‘That's quicker than I was,’ Sami says, with a bright laugh. Together you lower the board onto a mat by the waiting step. Lise takes the loose arrow card from his coat and holds it ready. A piece of stiff card lies beside the board. The low step and the wooden rail are just behind you."
        "You and Sami lowered the board onto the mat."
        :reveal #(#(board mat) #(arrow lise.id))
        :pattern "catch the board with ?thing")

      (Beat "try-arrow" "try-arrow" lise.id
        "Lise sets the arrow card at the edge nearest the road. ‘There. People coming along here will see it first.’ She steps back, then bends to look along the board. The arrow is easy to see from where she stands, but she hasn't looked at it from the street. Sami no longer laughs and is looking from the card to the door."
        "Lise placed the arrow at the road edge."
        :after #("catch-board")
        :reveal #(#(arrow wrong))
        :pattern "try the arrow with ?thing")

      (Beat "sight-door" "sight-door" sami.id
        "You stand beside Sami on the street and sight along the arrow. It points away from the entrance. ‘Oh,’ says Lise. ‘I looked at the card, not where it led.’ Sami wants to take turns holding the board while she writes. Lise taps its edge. ‘I'd rather make it stand. Then both hands are free.’ The arrow has not moved."
        "Sami saw that the first arrow position points away from the entrance."
        :after #("try-arrow")
        :pattern "sight the doorway with ?thing")

      (Beat "ask-corner" "ask-corner" lise.id
        "Lise presses a corner of the stiff card against the mat. It rocks over the raised edge of the mat. ‘No, not a stand there,’ she says. ‘The board would go with it.’ Sami offers to hold the board instead. Lise still wants both hands free, but she won't set a support on a rocking corner. She lets the card lie flat again."
        "Lise rejected a support on the rocking edge of the mat."
        :after #("sight-door")
        :pattern "ask ?thing about the corner")

      (Beat "test-paving" "test-paving" lise.id
        "You slide your hand across the paving beside the mat. Lise presses the card there, first at one corner and then at the other. It stays flat. ‘I thought the card was at fault,’ she says. ‘It was the edge under it.’ She puts the card back on the mat. She would now try a folded support on the paving, though taking turns would work too."
        "The paving gave Lise a reason to think again about the support."
        :after #("ask-corner")
        :pattern "test the paving with ?thing")

      (Beat "turn-arrow" "turn-arrow" sami.id
        "At Sami's suggestion, you move the arrow card to the other edge of the board, turning it toward the wooden door. You both step back to the street. ‘That way,’ he says, pointing along the card to the entrance. Lise squints from beside him and nods. The card stays on the board; the name strip still needs writing."
        "You moved the arrow to the door edge."
        :after #("sight-door")
        :reveal #(#(arrow right))
        :pattern "turn the arrow with ?thing")

      (Beat "compare" "compare-plans" sami.id
        "Sami lifts one hand as if holding the board. ‘I can hold it while Lise writes, then we can set it down.’ Lise folds her hands like a little roof. ‘Or we can fold the card and stand the board on it here.’ You have seen the flat paving and the rocking mat edge. Neither plan has moved the board yet."
        "Sami and Lise described two ways to hold the board."
        :after #("test-paving" "turn-arrow")
        :pattern "compare the ways with ?thing")

      (Beat "choose-turns" "choose-turns" sami.id
        "You ask Sami and Lise to take turns with the board. Sami spreads his hands at its ends. ‘I'll hold; you write,’ he says. Lise has her name strip ready, and you can help guide the board back down when she finishes. For now the board remains on the mat, with its arrow at the door edge."
        "You chose to take turns; the board remains on the mat."
        :after #("compare")
        :group "holding-choice"
        :pattern "choose taking turns with ?thing")

      (Beat "lift-board" "lift-board" sami.id
        "You help Sami lift the board by its ends. He takes its weight and holds the face toward Lise, who brings her pencil close. ‘A little higher, please,’ she says. Sami raises his hands, and she can reach without bending over the mat. From your side you can see his hands and the back of the board, not its face."
        "Sami holds the board for Lise."
        :after #("choose-turns")
        :reveal #(#(board sami.id))
        :pattern "lift the board with ?thing")

      (Beat "turn-mark" "turn-mark" lise.id
        "Lise writes the room's name on a strip and fixes it to the face of the board. Her pencil makes a dry sound against the card. Sami keeps his hands at the ends, away from her writing. ‘Done. You can lower it now,’ she says. The arrow and the strip are on the face she can see; Sami still holds the board."
        "Lise marked and fixed the name strip while Sami held the board."
        :after #("lift-board")
        :reveal #(#(strip board))
        :pattern "mark the held board with ?thing")

      (Beat "rest-board" "rest-board" sami.id
        "You guide one end as Sami lowers the board back onto the mat. Its marked face is visible again, with the arrow at the door edge and the name strip beside it. Lise reads the name aloud and brushes a little pencil dust from her hand. Sami opens and closes his fingers. ‘Good to have a turn at resting too.’"
        "You and Sami returned the marked board to the mat."
        :after #("turn-mark")
        :reveal #(#(board mat))
        :pattern "rest the board with ?thing")

      (Beat "turns-end" "finish-turns" lise.id
        "Lise looks from the board on the mat to the entrance. ‘The arrow can be seen from here, and I didn't have to write while it moved.’ Sami stands beside the step, opening and closing his hands once more. He grins at you. ‘You caught it before I dropped it, and you helped me get it down again.’ The board stays on the mat."
        "The marked board remains on the mat."
        :after #("rest-board")
        :pattern "finish the turns with ?thing")

      (Beat "choose-support" "choose-support" lise.id
        "You ask Lise to make the support. She picks out the flat place with her toe. ‘Not on that raised edge,’ she says, with a smile at her earlier mistake. Sami offers to hold the board only while you set it in place. The board is still on the mat, and the stiff card is still flat beside it."
        "You chose a folded support; the board remains on the mat."
        :after #("compare")
        :group "holding-choice"
        :pattern "choose a support with ?thing")

      (Beat "fold-card" "fold-card" lise.id
        "You hold the stiff card while Lise folds it along the middle. She opens the two sides into a low, wide support and sets it on the flat paving you found. It stands without rocking when she presses each end. ‘Now let's see it with the board,’ she says. The board is still on the mat, not yet on the support."
        "You and Lise folded the card and set it on the paving."
        :after #("choose-support")
        :reveal #(#(support road.id))
        :pattern "fold the card with ?thing")

      (Beat "support-board" "support-board" sami.id
        "You lift one end of the board while Sami lifts the other. Together you set it across the folded card. Lise watches the ends and asks for a small shift until the board sits over the middle. Sami lets go. The card holds, and the arrow remains at the door edge. Lise has both hands free for the name strip."
        "You and Sami set the board on the folded card."
        :after #("fold-card")
        :reveal #(#(board support))
        :pattern "raise the board with ?thing")

      (Beat "support-mark" "support-mark" lise.id
        "Lise writes the room's name on a strip, using one hand to steady the paper and the other for her pencil. She fixes the strip to the board beside the arrow. Sami watches the folded card beneath it. ‘Still standing,’ he says. Lise smiles without looking up until she has pressed down the last corner of the strip."
        "Lise marked and fixed the name strip on the supported board."
        :after #("support-board")
        :reveal #(#(strip board))
        :pattern "mark the raised board with ?thing")

      (Beat "support-end" "finish-support" sami.id
        "Sami walks a few steps along the street, then turns back. ‘I can read it from here.’ Lise looks beneath the board at the folded card on the paving. ‘And I can use both hands,’ she says. You leave the marked board standing on the support, with its arrow pointing toward the entrance and its name strip in view."
        "The marked board remains on the folded support."
        :after #("support-mark")
        :pattern "finish the support with ?thing")

      (Beat "why-board" "ask-purpose" sami.id
        "Sami points toward the entrance. ‘I want people coming along the drive to see where to turn. The board is ours to use for today; it doesn't need to be fixed to the wall.’ He looks at the wide window, then back at the board. ‘A clear arrow and the room's name will do more than a lot of little words.’"
        "Sami explained why he wants the board."
        :after #("catch-board")
        :pattern "ask ?thing why the board")

      (Beat "lise-writing" "ask-writing" lise.id
        "Lise rubs her pencil between her fingers. ‘If the board keeps moving, my letters will go up and down like a road over hills. I want the name easy to read.’ She holds out the narrow strip so you can see the space she has for the words. ‘I can make the letters big enough if I keep them close together.’"
        "Lise explained what she wants from a steady board."
        :after #("catch-board")
        :pattern "ask ?thing about writing")

      (Beat "sami-view" "ask-view" sami.id
        "Sami points to the place on the street where you stood together. ‘From there I could see the first arrow point away from the door. Lise could see the card from beside the board, but that wasn't the same view.’ He takes a step aside to give you room to stand there too. The doorway is beyond the low step."
        "Sami described the view that showed the arrow's first mistake."
        :after #("sight-door")
        :pattern "ask ?thing about the view")

      (Beat "lise-card" "ask-card" lise.id
        "Lise runs a finger along the fold line in the stiff card. ‘It has two broad sides. Folded open, it could hold the board above the paving. Flat, it won't do that.’ She glances at the mat and then at the paving beside it. ‘Where the bottom sits matters as much as the fold.’ She leaves the card where it is."
        "Lise explained how the card could make a support."
        :after #("test-paving")
        :pattern "ask ?thing about the card")

      (Beat "sami-hands" "ask-hands" sami.id
        "Sami holds out his hands, palms up. ‘I don't mind holding the board for a short while. I do want Lise to tell me before she needs it higher or lower.’ He looks at you. ‘And if we use the card instead, another pair of hands will help us set the board across it without knocking the fold flat.’"
        "Sami described where another pair of hands would help."
        :after #("compare")
        :pattern "ask ?thing about hands")
    )
    :rooms [road.id hall.id]
    :cast {sami.id road.id lise.id road.id}
    :props {mat road.id board sami.id wrong board right board
            arrow None support mat strip None}
    :local {
      mat (Entity "feature" "the board mat" #("board mat" "mat")
            "A mat beside the waiting step, with a slightly raised edge.")
      board (Entity "feature" "the folding board" #("board" "folding board")
              "A board with room for an arrow card and a name strip.")
      wrong (Entity "feature" "the road edge" #("road edge")
              "The edge of the board nearest the street.")
      right (Entity "feature" "the door edge" #("door edge")
              "The edge of the board nearest the entrance.")
      arrow (Entity "feature" "the arrow card" #("arrow" "arrow card")
              "A card with a broad painted arrow.")
      support (Entity "feature" "the stiff card" #("card" "stiff card" "support")
                "A piece of stiff card with a line across its middle.")
      strip (Entity "feature" "the name strip" #("name strip" "strip")
              "A narrow strip with room for the name of the room.")}
    :fixtures [mat board wrong right arrow support strip]
    :open-holders {mat "on" board "on" wrong "on" right "on" support "on"}
    :aliases {sami.id #("sami") lise.id #("lise")}
    :answers {"where is the board" board-place
              "where is the arrow" (fn [w] (at-item w arrow))
              "which way does the arrow point" arrow-state
              "what does lise think" lise-plan
              "what is happening to the board" board-work
              "where is the support" support-state
              "what happened to the arrow" mistake-state
              "where is the name strip" (fn [w] (at-item w strip))}
    :village v))

(setv common
  #("catch the board with sami"
    "try the arrow with lise"
    "sight the doorway with sami"
    "ask lise about the corner"
    "test the paving with lise"
    "turn the arrow with sami"
    "compare the ways with sami"))

(setv turns
  #("choose taking turns with sami"
    "lift the board with sami"
    "mark the held board with lise"
    "rest the board with sami"
    "finish the turns with lise"))

(setv supported
  #("choose a support with lise"
    "fold the card with lise"
    "raise the board with sami"
    "mark the raised board with lise"
    "finish the support with sami"))

(setv walkthroughs
  {"turns-end" (+ common turns)
   "support-end" (+ common supported)})

(setv optional-walkthroughs
  {"turns-end"
    (+ #("catch the board with sami"
         "ask sami why the board"
         "ask lise about writing"
         "try the arrow with lise"
         "sight the doorway with sami"
         "ask sami about the view"
         "ask lise about the corner"
         "test the paving with lise"
         "ask lise about the card"
         "turn the arrow with sami"
         "compare the ways with sami"
         "ask sami about hands")
       turns)
   "support-end"
    (+ #("catch the board with sami"
         "ask lise about writing"
         "try the arrow with lise"
         "sight the doorway with sami"
         "ask sami about the view"
         "ask lise about the corner"
         "test the paving with lise"
         "ask lise about the card"
         "turn the arrow with sami"
         "compare the ways with sami"
         "ask sami about hands")
       supported)})
