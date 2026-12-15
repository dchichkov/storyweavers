"The gray marker and the wet edge."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "school-brae-kiosk-overhang-location-marker")
      kiosk (v.fact "school-brae-kiosk")
      overhang (v.fact "school-brae-kiosk-overhang")
      road (v.fact "cress-lane")
      ava (v.fact "ava-watt")
      beth (v.fact "beth-knox")
      joan (v.fact "joan-fox"))

(assert (= (marker.one "owner") kiosk.id))
(assert (and (= (marker.one "kept-at") overhang.id)
             (= (marker.attribute "base") "wood")
             (= (marker.attribute "shape") "oval")
             (= (marker.attribute "mark") "none")))
(assert (and (marker.allowed? "lend" ava.id)
             (marker.allowed? "shift" ava.id)))
(assert (and (= (get ava.fields "pronouns") "she")
             (= (get beth.fields "pronouns") "she")
             (= (get joan.fields "pronouns") "she")))
(assert (and (= (get overhang.fields "access") "public")
             (= (get (get overhang.slots "shelf") "access") "keeper")
             (= (road.attribute "access") "open")
             (= (kiosk.one "street") road.id)
             (in overhang.id (road.targets "places"))))

(setv entry-room road.id
      anchor-facts #("school-brae-kiosk-overhang-location-marker"
                     "school-brae-kiosk" "school-brae-kiosk-overhang"
                     "cress-lane" "ava-watt" "beth-knox" "joan-fox")
      shelf "wet-edge-shelf"
      board "wet-edge-board"
      patch "wet-edge-patch"
      rack "wet-edge-rack"
      sheet "wet-edge-sheet"
      strip "wet-edge-strip")

(defn marker-place [w] (at-item w marker.id))
(defn sheet-place [w] (at-item w sheet))
(defn strip-place [w] (at-item w strip))

(defn cause-state [w]
  (cond
    (in "compare" w.story)
      "The dry strip moved in the wind. The damp sheet caught on the board in a separate hand test. That does not show that water pushed the sheet."
    (in "water-test" w.story)
      "The dry strip moved in the wind, and the damp sheet caught when you drew it across the board. The three have not yet compared the tests."
    (in "wind-test" w.story)
      "The wind moved a dry strip across the dry part of the board. The damp sheet has not yet had its hand test."
    (in "slip" w.story)
      "The sheet moved off the board into the wet patch. Joan guessed that the water drew it there; that guess has not yet been tested."
    True "The sheet has not yet moved off the board, and nobody has tested what might move it."))

(defn loan-state [w]
  (cond
    (in "visitor-end" w.story)
      (+ "Ava lent the marker to you for the dry sheet. " (at-item w marker.id))
    (in "joan-end" w.story)
      (+ "Ava lent the marker to Joan for the sheet she is holding. " (at-item w marker.id))
    (in "choose-visitor" w.story)
      (+ "Ava has agreed to lend the marker to you, but has not handed it over yet. " (at-item w marker.id))
    (in "choose-joan" w.story)
      (+ "Ava has agreed to lend the marker to Joan, but has not handed it over yet. " (at-item w marker.id))
    (in "request-marker" w.story)
      (+ "Ava brought the marker from its shelf. She has not decided whom to lend it to. " (at-item w marker.id))
    True (+ "Ava has not yet brought the marker from its keeper shelf. " (at-item w marker.id))))

(defn sheet-plan [w]
  (cond
    (in "visitor-end" w.story)
      "The sheet was set on the rack to dry, and Ava lent you the marker."
    (in "joan-end" w.story)
      "Joan took the sheet in her hand, and Ava lent her the marker."
    (in "rack-sheet" w.story)
      "You set the sheet on the rack. Ava has not yet handed you the marker."
    (in "joan-sheet" w.story)
      "Joan took the sheet in her hand. Ava has not yet handed her the marker."
    (in "choose-visitor" w.story)
      "The plan is to set the sheet on the rack and lend you the marker. Neither move has happened yet."
    (in "choose-joan" w.story)
      "The plan is for Joan to hold the sheet and borrow the marker. Neither move has happened yet."
    True "No one has chosen where to settle the sheet or whom to lend the marker to."))

(setv story-type
  (connected-story
    "Ava's Marker at the Wet Edge"
    road.id
    "A cup tips on Cress Lane, and a thin wet patch spreads beside a dry board. At the same moment a gust lifts the edge of Beth's sheet. She catches it against her coat. Joan reaches for the cup; Ava watches the sheet instead. Beth wants to show a drawing without losing it. The kiosk's overhang is nearby."
    "Find out what moved the sheet, then help Ava lend the kiosk marker for a useful next step."
    {"visitor-end" #("marker-to-visitor"
                     "The gray marker is in your hands. The sheet can dry on the rack while Beth keeps the drawing in view.")
     "joan-end" #("marker-to-joan"
                  "Joan has the gray marker and the sheet. She holds them separately while Beth looks at the drawing.")}
    #(
      (Beat "listen" "hear-the-drawing" beth.id
        "Beth holds the sheet against her coat until the gust passes. ‘It's a drawing of a little shelter,’ she says. ‘I want Joan to see the whole thing, not just the corner I can hold.’ Joan sets her cup upright and looks at the narrow wet patch. Ava points out a dry board beside it. Beth smiles, but keeps both hands on her sheet for now."
        "Beth wants Joan to see her drawing." :pattern "listen to ?thing")

      (Beat "lay-sheet" "spread-the-drawing" beth.id
        "At your suggestion, Beth lays the sheet flat on the dry board. Its dark lines show a low roof and a wide opening. Joan leans nearer, pleased to see the whole drawing at once. The wet patch is beside the board, not under it. Beth lets go of the paper to point out a small post, and Ava notices its free edge lifting."
        "Beth laid the sheet on the board." :after #("listen")
        :reveal #(#(sheet board)) :pattern "spread the drawing with ?thing")

      (Beat "slip" "watch-the-edge" beth.id
        "The free edge rises. The sheet slides off the board and lands partly in the wet patch before Beth can catch it. ‘Oh, I thought the water pulled it over,’ Joan says. Beth picks her hand up from the board, surprised; she had been pointing, not holding the paper. Ava watches the sheet settle. Its lower edge is wet, while the board still looks dry."
        "The sheet slid from the board into the wet patch." :after #("lay-sheet")
        :reveal #(#(sheet patch)) :pattern "watch the edge with ?thing")

      (Beat "notice-edge" "study-the-wet-edge" joan.id
        "Joan bends close without touching the sheet. ‘I saw the edge move toward the water,’ she says. ‘I didn't see what started it.’ The little line of water is still beside the board. Ava says the gust caught her sleeve just then, but she cannot say from that alone what moved the paper. Beth wants her drawing back where they can see it."
        "Joan separated what she saw from her guess." :after #("slip")
        :pattern "study the wet edge with ?thing")

      (Beat "lift-sheet" "lift-the-drawing" beth.id
        "You lift the sheet by its dry upper corners and set it back on the board. Beth steadies one corner while you let go. The lower edge has darkened, and a little water shines on the board beneath it. ‘We can still see the lines,’ she says, feeling better. Ava points to the dry strip of paper lying farther up the board."
        "You moved the damp sheet from the patch to the board." :after #("notice-edge")
        :reveal #(#(sheet board)) :pattern "lift the drawing with ?thing")

      (Beat "wind-test" "test-the-dry-strip" ava.id
        "Ava asks you to watch the dry strip on the dry part of the board. Nobody touches it. A gust lifts one end, and the strip slides across the board into the wet patch. ‘There,’ she says softly. ‘That one wasn't wet when it started.’ Joan gives a short laugh. ‘Then water wasn't needed to get that bit moving.’"
        "Wind moved the dry strip into the patch." :after #("lift-sheet")
        :reveal #(#(strip patch)) :pattern "test the dry strip with ?thing")

      (Beat "water-test" "test-the-damp-edge" beth.id
        "Beth holds the top of the sheet while you draw its damp edge a little way across the board. It catches rather than sliding as freely as the dry strip did. You leave the sheet on the board. ‘That feels different,’ Beth says. Joan touches the damp board with one fingertip, then wipes her hand on her coat. The drawing is still readable."
        "The damp edge caught during a separate hand test." :after #("wind-test")
        :pattern "test the damp edge with ?thing")

      (Beat "compare" "compare-the-movements" joan.id
        "Joan looks from the damp edge to the strip in the patch. ‘I was too quick,’ she says. ‘I saw where the sheet went and thought I knew why.’ The dry strip showed that wind could start paper moving; the hand test showed the damp edge catching on the board. Beth nods. ‘Now let's keep the drawing in sight while it dries.’"
        "Joan revised her guess after the two tests." :after #("water-test")
        :pattern "compare the movements with ?thing")

      (Beat "request-marker" "request-the-marker" ava.id
        "Ava says the kiosk has a small wooden marker kept on the high shelf under the overhang. She can shift it and lend it. She goes to the shelf and returns holding the gray oval. Its faces are plain, and its rounded edge looks smooth as she turns it in her hand. ‘It could help us keep a dry edge from lifting,’ she says."
        "Ava brought the kiosk marker from its shelf." :after #("compare")
        :reveal #(#(marker.id ava.id)) :pattern "request the marker from ?thing")

      (Beat "choose-visitor" "choose-the-rack" ava.id
        "You suggest setting the drawing on the rack and borrowing the marker for its dry upper edge. Beth likes being able to see it without holding it. Ava agrees to lend the marker to you once the sheet is settled. She keeps it in her hand for now. Joan points to the rack's open top; the sheet is still on the board."
        "The group chose the rack and a loan to the visitor." :after #("request-marker")
        :group "sheet-choice" :pattern "choose the rack with ?thing")

      (Beat "rack-sheet" "settle-the-sheet" beth.id
        "You and Beth lift the sheet by its dry corners and set it on the rack. The damp edge lies open to the air, and the drawing faces up. Beth keeps a fingertip on the dry top while Ava holds the marker ready. Joan can see the little post now. ‘That roof is lower than I thought,’ she says, and Beth grins."
        "You and Beth moved the sheet onto the rack." :after #("choose-visitor")
        :reveal #(#(sheet rack)) :pattern "settle the sheet with ?thing")

      (Beat "rack-check" "check-the-dry-top" ava.id
        "Ava looks at the sheet from beside the rack. ‘The top is dry enough for the marker,’ she says. ‘Leave the damp edge open.’ Beth keeps her fingertip where it is, so the top does not lift while you wait. Ava turns the small oval in her hand and offers it toward you, without letting go yet. Joan steps back to see the drawing."
        "Ava found a dry place for the marker." :after #("rack-sheet")
        :pattern "check the dry top with ?thing")

      (Beat "visitor-end" "receive-the-marker" ava.id
        "You hold out your hand, and Ava places the gray marker in it. The wood is light, with a firm grip and a rounded edge. ‘It's a loan,’ she says. Beth is still holding the dry top of the sheet on the rack; you can place the marker there when she lifts her finger. Joan traces the shelter's outline in the air."
        "Ava lent the actual marker to the visitor." :after #("rack-check")
        :reveal #(#(marker.id "pack")) :pattern "receive the marker from ?thing")

      (Beat "choose-joan" "choose-joans-hand" joan.id
        "Joan offers another plan. ‘I'll hold the drawing up by its dry top. I can borrow the marker and use it when Beth wants to point.’ Beth likes the idea of turning the drawing toward the light. Ava agrees to lend Joan the marker after Joan has the sheet. For now the sheet remains on the board, and Ava keeps the marker."
        "The group chose Joan's hand and a loan to Joan." :after #("request-marker")
        :group "sheet-choice" :pattern "choose the hand plan with ?thing")

      (Beat "joan-sheet" "raise-the-drawing" joan.id
        "Joan takes the sheet by its dry top corners and raises it clear of the board. The damp edge hangs down, away from her coat. Beth comes around to see the drawing in the softer light. ‘There, the little post is straight after all,’ Joan says. Ava holds the marker ready but does not yet pass it to her."
        "Joan moved the sheet from the board into her hands." :after #("choose-joan")
        :reveal #(#(sheet joan.id)) :pattern "raise the drawing with ?thing")

      (Beat "joan-check" "make-room-for-the-marker" joan.id
        "Joan brings the dry corners together in one hand without folding the drawing. With the other she makes a space for the marker. ‘I can hold both, but I won't press the wood onto the wet edge,’ she says. Beth points to the wide opening in the drawing. Ava waits until Joan has a firm grip before moving her own hand."
        "Joan freed one hand while keeping hold of the sheet." :after #("joan-sheet")
        :pattern "make room for the marker with ?thing")

      (Beat "joan-end" "pass-the-marker" ava.id
        "At your signal, Ava passes the gray marker into Joan's free hand. Joan feels its rounded edge with her thumb. She keeps it separate from the damp paper and holds the drawing up for Beth. ‘Show me where the rain goes,’ she says. Beth points above the little roof and begins to explain, while Ava watches the paper's free edge."
        "Ava lent the actual marker to Joan." :after #("joan-check")
        :reveal #(#(marker.id joan.id)) :pattern "pass the marker with ?thing")

      (Beat "cover-talk" "ask-about-the-shelf" ava.id
        "Ava points toward the overhang. ‘The shelf is high, and the marker is kept there under cover,’ she says. ‘It's the kiosk's, not mine, but I can lend it.’ She tells Joan how small it is. Joan asks whether it has writing on it. ‘No, both faces are plain,’ Ava says. Beth smiles at Joan's careful question."
        "Ava described the marker and its covered shelf." :after #("listen")
        :pattern "ask ?thing about the shelf")

      (Beat "witness-talk" "ask-about-the-fall" beth.id
        "Beth remembers the moment the sheet left the board. ‘I saw the edge lift before it went down,’ she says. ‘My hand was pointing at the post, so I didn't feel the start.’ She does not claim to have seen the air itself. Joan says she noticed the sheet reach the water, but missed that first lift. Beth shows her with a small movement of her hand."
        "Beth described the lift she saw earlier." :after #("slip")
        :pattern "ask ?thing about the fall")

      (Beat "joan-talk" "ask-about-the-cup" joan.id
        "Joan turns the empty cup in her hand. ‘I set it too close to my elbow,’ she says. ‘When I turned, over it went.’ She smiles at Beth. ‘I was ready to blame every bit of the trouble on that cup.’ The cup made the wet patch; Joan does not say that she saw it start the sheet moving. She sets the cup aside."
        "Joan explained how the cup made the wet patch." :after #("notice-edge")
        :pattern "ask ?thing about the cup")

      (Beat "drawing-talk" "ask-about-the-roof" beth.id
        "Beth describes the drawing she brought. ‘I wanted a low roof and a wide way in,’ she says. ‘The post is there to hold up the edge, not to shut anyone out.’ She had hoped Joan could see the whole page at once. ‘You can tell me if the opening looks wide enough. I'm still working on it.’ Joan considers the little lines."
        "Beth explained what she wants Joan to notice." :after #("compare")
        :pattern "ask ?thing about the roof")
      )
    :rooms [road.id overhang.id]
    :cast {ava.id road.id beth.id road.id joan.id road.id}
    :props {marker.id shelf shelf overhang.id
            board road.id patch road.id rack road.id
            sheet beth.id strip board}
    :local {shelf (Entity "feature" "the high shelf" #("shelf")
                    "A high keeper shelf under the kiosk overhang.")
            board (Entity "feature" "the board" #("board")
                    "A board beside the wet patch, with room for a sheet.")
            patch (Entity "feature" "the wet patch" #("patch")
                    "A narrow patch made by Joan's tipped cup.")
            rack (Entity "feature" "the open rack" #("rack")
                   "An open rack beside the board, with room for a sheet.")
            sheet (Entity "feature" "Beth's drawing" #("drawing" "sheet")
                    "A sheet showing a low shelter, a wide opening and a little post.")
            strip (Entity "feature" "the paper strip" #("strip")
                    "A small strip of paper, separate from Beth's drawing.")}
    :details {road.id "Cress Lane is paved. The kiosk overhang is nearby; a board and an open rack stand beside a small wet patch."
              overhang.id "The kiosk overhang has a high keeper shelf under cover."
              marker.id "A small, light, gray wooden oval with a rounded edge and plain faces."}
    :aliases {ava.id #("ava") beth.id #("beth") joan.id #("joan")
              marker.id #("marker" "gray marker")
              overhang.id #("overhang")}
    :fixtures [marker.id shelf board patch rack sheet strip]
    :open-holders {shelf "on" board "on" patch "on" rack "on"}
    :answers {"where is the marker" marker-place
              "where is the drawing" sheet-place
              "where is the strip" strip-place
              "what moved the paper" cause-state
              "who can borrow the marker" loan-state
              "what is the plan for the drawing" sheet-plan}
    :village v))

(setv common #("listen to beth"
               "spread the drawing with beth"
               "watch the edge with beth"
               "study the wet edge with joan"
               "lift the drawing with beth"
               "test the dry strip with ava"
               "test the damp edge with beth"
               "compare the movements with joan"
               "request the marker from ava"))

(setv walkthroughs
  {"visitor-end" (+ common #("choose the rack with ava"
                             "settle the sheet with beth"
                             "check the dry top with ava"
                             "receive the marker from ava"))
   "joan-end" (+ common #("choose the hand plan with joan"
                          "raise the drawing with joan"
                          "make room for the marker with joan"
                          "pass the marker with ava"))})

(setv optional-walkthroughs
  {"visitor-end" #("listen to beth"
                   "ask ava about the shelf"
                   "spread the drawing with beth"
                   "watch the edge with beth"
                   "ask beth about the fall"
                   "study the wet edge with joan"
                   "ask joan about the cup"
                   "lift the drawing with beth"
                   "test the dry strip with ava"
                   "test the damp edge with beth"
                   "compare the movements with joan"
                   "ask beth about the roof"
                   "request the marker from ava"
                   "choose the rack with ava"
                   "settle the sheet with beth"
                   "check the dry top with ava"
                   "receive the marker from ava")
   "joan-end" (+ common #("ask ava about the shelf"
                          "ask beth about the fall"
                          "ask joan about the cup"
                          "ask beth about the roof"
                          "choose the hand plan with joan"
                          "raise the drawing with joan"
                          "make room for the marker with joan"
                          "pass the marker with ava"))})
