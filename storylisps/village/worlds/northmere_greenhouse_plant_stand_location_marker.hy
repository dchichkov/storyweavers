"A blue fruit and a place to wait."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      marker (v.fact "northmere-greenhouse-plant-stand-location-marker")
      greenhouse (v.fact "northmere-greenhouse")
      stand (v.fact "northmere-greenhouse-plant-stand")
      lane (v.fact "northmere-lane")
      pavel (v.fact "pavel-cruz")
      bea (v.fact "bea-cruz"))

(assert (= (marker.one "owner") greenhouse.id))
(assert (and (marker.allowed? "shift" pavel.id)
             (marker.allowed? "lend" pavel.id)
             (= (marker.attribute "loan") "ask")))
(assert (and (= (get greenhouse.fields "access") "staff")
             (= (get stand.fields "setting") "inside")))
(assert (and (= (get pavel.fields "pronouns") "he")
             (= (get bea.fields "pronouns") "she")))
(assert (and (= (lane.attribute "access") "open")
             (= (marker.one "kept-at") stand.id)))

(setv entry-room lane.id
      anchor-facts #("northmere-greenhouse-plant-stand-location-marker"
                     "northmere-greenhouse" "northmere-greenhouse-plant-stand"
                     "northmere-lane" "pavel-cruz" "bea-cruz")
      patch "blue-fruit-patch"
      board "blue-fruit-board"
      drawing "blue-fruit-drawing"
      card "blue-fruit-card")

(defn marker-place [w] (at-item w marker.id))
(defn drawing-place [w] (at-item w drawing))

(defn joke-state [w]
  (if (in "hear-joke" w.story)
    "Bea told Pavel that the greenhouse had grown a blue fruit. Her drawing was the joke."
    "Bea has a joke for Pavel, but she has not told you about it yet."))

(defn paper-state [w]
  (cond
    (in "turn-end" w.story) "Bea has the drawing in her hand."
    (in "trade-drawing" w.story) "Bea has the drawing; the two of you have taken turns holding it."
    (in "set-card" w.story) "The card is on the drawing. The drawing is on the board."
    (in "hold-corner" w.story) "You are holding a corner of the drawing on the board."
    (in "rescue-drawing" w.story) "The drawing is on the board again."
    (in "try-corner" w.story) "The drawing slipped onto the patch beside the lane."
    (in "catch-drawing" w.story) "The drawing is on the board."
    True "The drawing has blown onto the patch beside the lane."))

(defn card-state [w]
  (cond
    (in "rest-marker" w.story) "The marker rests on the folded card, which is on the drawing."
    (in "set-card" w.story) "The folded card is on the drawing; the marker is not on it yet."
    (in "fold-card" w.story) "You folded the card, but have not placed it on the drawing."
    True "A flat piece of card is on the board."))

(defn choice-state [w]
  (cond
    (in "choose-turns" w.story) "You and Bea chose to take turns holding the drawing."
    (in "choose-card" w.story) "You and Bea chose to make a support from the card."
    (in "weigh-plans" w.story) "The two plans are ready to choose."
    True "Nobody has chosen a plan yet."))

(defn mistake-state [w]
  (if (in "try-corner" w.story)
    "Bea thought the drawing would stay flat beside the marker. Its corner lifted and the drawing slipped off the board."
    "Bea has not yet tried leaving the drawing beside the marker."))

(setv story-type
 (connected-story "Bea's Blue Fruit"
  lane.id
  "A blue fruit has grown at the greenhouse, Bea tells Pavel. He looks up so quickly that she laughs. It is only a drawing, and a puff of air has sent it onto the paving. Pavel has brought the small blue Plant Stand marker outside in his hand. Bea wants the drawing to stay where people can see it; Pavel wants the marker back on its shelf later."
  "Help Bea and Pavel find a way to keep the drawing and deal with the marker."
  {"turn-end" #("drawing-in-hand" "Bea holds her drawing while Pavel's marker is back at the Plant Stand.")
   "support-end" #("drawing-on-board" "The drawing stays on the board under the card and the blue marker.")}
  #(
    (Beat "catch-drawing" "catch-drawing" bea.id
     "You catch the drawing before its curling edge can turn it over again. Bea points to a little board beside the lane, and you lay the paper there. On one side is a round blue fruit with a very small leaf. On the other is an arrow. Pavel keeps his hand around the real blue marker and looks at the fruit."
     "You put Bea's drawing on the board."
     :reveal #(#(drawing board))
     :pattern "catch the drawing with ?thing")

    (Beat "hear-joke" "hear-joke" bea.id
     "‘I told him it had grown this morning,’ Bea says, trying not to smile. Pavel gives the drawing another look. ‘For a moment I thought I had missed a whole plant.’ Bea turns the paper enough to show him the arrow on its back. She wants to show both sides to people passing, not hide the fruit in her bag."
     "Bea explained the blue fruit joke."
     :after #("catch-drawing")
     :pattern "hear the joke from ?thing")

    (Beat "display-marker" "display-marker" pavel.id
     "Pavel opens his hand. The marker is a small blue oval of wood, with plain faces and a round edge. ‘This is for the Plant Stand, not a fruit,’ he says. He places it on the board beside Bea's drawing so she can compare the two blue colors. He wants it back at its usual shelf when they have finished."
     "Pavel placed the Plant Stand marker on the board."
     :after #("hear-joke")
     :reveal #(#(marker.id board))
     :pattern "display the marker with ?thing")

    (Beat "try-corner" "try-corner" bea.id
     "Bea smooths the drawing beside the marker and lets go. ‘There. The board is flat, so it will stay.’ A corner lifts at once. The paper slides off onto the patch beside the lane, leaving the marker behind. Bea blinks, then puts a hand over her mouth. ‘I didn't mean the fruit to roll away twice.’"
     "Bea's flat board idea failed; the drawing slipped onto the patch."
     :after #("display-marker")
     :reveal #(#(drawing patch))
     :pattern "try the corner with ?thing")

    (Beat "rescue-drawing" "rescue-drawing" bea.id
     "You lift the drawing from the patch and lay it on the board again, keeping a hand on its edge until Bea is ready. The paper gives a soft crackle beneath your fingers. The marker is still on the board. Bea studies the space between it and the paper. ‘Beside it isn't the same as on it,’ she says."
     "You recovered the drawing and laid it on the board."
     :after #("try-corner")
     :reveal #(#(drawing board))
     :pattern "rescue the drawing with ?thing")

    (Beat "weigh-plans" "weigh-plans" pavel.id
     "‘We could take turns holding it,’ Bea says. Pavel nods. ‘Then I can put the marker back inside.’ You point to a piece of card on the board. It could be folded into a support for the paper, with the marker resting on it. Pavel agrees to leave the marker outside for that plan. Neither plan has moved anything yet."
     "Pavel and Bea considered turns or a card support."
     :after #("rescue-drawing")
     :pattern "weigh the plans with ?thing")

    (Beat "choose-turns" "choose-turns" bea.id
     "‘Turns,’ Bea says when you offer to share the job. ‘I can hold the drawing while you rest, and you can hold it while I turn the page over.’ Pavel likes having his marker free to go back. For now the drawing and marker remain on the board. Bea holds out a hand, ready for the first change."
     "You chose turns; neither object moved."
     :after #("weigh-plans") :group "drawing-plan"
     :pattern "choose the turns with ?thing")

    (Beat "hold-corner" "hold-corner" bea.id
     "You press the corner of the drawing against the board. Bea gently lifts the other side, showing Pavel the arrow without letting the whole sheet go. ‘It points to the fruit when I turn it,’ she says. Pavel looks from the arrow to the fruit and laughs. The marker stays beside the paper; Bea is ready to take over your corner."
     "You held the drawing on the board."
     :after #("choose-turns")
     :pattern "hold the corner with ?thing")

    (Beat "trade-drawing" "trade-drawing" bea.id
     "Bea takes the drawing from the board as you lift your hand. She holds it by two corners, with the blue fruit facing Pavel. ‘Your turn is over,’ she says. The paper moves a little in the air, but it stays in her hands. The board is clear except for the card and the blue marker."
     "Bea took the drawing and holds it."
     :after #("hold-corner")
     :reveal #(#(drawing bea.id))
     :pattern "trade the drawing with ?thing")

    (Beat "return-marker" "return-marker" pavel.id
     "Pavel picks up his greenhouse marker from the board. While Bea holds her drawing, he takes the marker inside and returns it to its high shelf at the Plant Stand. He comes back out to the lane without it. ‘That's where I can find it for work,’ he says. Bea keeps both hands on her paper."
     "Pavel returned the marker to the Plant Stand shelf."
     :after #("trade-drawing")
     :reveal #(#(marker.id stand.id))
     :pattern "return the marker with ?thing")

    (Beat "turn-end" "turn-end" bea.id
     "Bea turns the drawing so you can see the arrow, then turns the blue fruit toward the lane again. She keeps hold of both corners. ‘Next time I'll give it roots,’ she says. Pavel suggests a pot as well, and she laughs. The marker is back inside; the drawing has not been left on the board."
     "Bea holds the drawing after Pavel returned the marker."
     :after #("return-marker")
     :pattern "finish the turns with ?thing")

    (Beat "choose-card" "choose-card" bea.id
     "Bea taps the piece of card. ‘Let's make it stand up a little. Then the marker can sit on it instead of covering the fruit.’ Pavel is willing to leave the marker with the drawing for now. The card is still flat, and the drawing and marker are still on the board. You have only chosen what to try."
     "You chose a card support; nothing moved."
     :after #("weigh-plans") :group "drawing-plan"
     :pattern "choose the card with ?thing")

    (Beat "fold-card" "fold-card" bea.id
     "You fold the card across the middle and press the crease with a thumb. Bea holds one edge while you open the fold just enough to make a low support. It rocks on the board until you flatten its ends. ‘A roof for a very small house,’ she says. The card is not on the drawing yet."
     "You folded the card into a low support."
     :after #("choose-card")
     :pattern "fold the card with ?thing")

    (Beat "set-card" "set-card" bea.id
     "You set the folded card across one edge of the drawing. Bea watches the little roof settle without covering the blue fruit. The paper stays on the board while your fingers are there, but the card is light. ‘It needs something on top,’ Bea says. Pavel reaches toward the marker; he has not moved it yet."
     "You placed the folded card on the drawing."
     :after #("fold-card")
     :reveal #(#(card drawing))
     :pattern "set the card with ?thing")

    (Beat "rest-marker" "rest-marker" pavel.id
     "Pavel lifts the blue marker and rests it across the folded card. You take your fingers away. The card holds its shape and presses the edge of the drawing against the board; the blue fruit remains visible. Bea blows gently toward the paper. Its free corner lifts, then settles. The marker stays on the card."
     "Pavel placed the marker on the card over the drawing."
     :after #("set-card")
     :reveal #(#(marker.id card))
     :pattern "rest the marker with ?thing")

    (Beat "support-end" "support-end" bea.id
     "Bea crouches to look along the board. ‘A blue fruit and a blue roof,’ she says. She decides to leave the arrow underneath for now so the fruit can face the lane. Pavel says he will take the marker back to its shelf later. For the moment it remains on the card, holding the drawing in place."
     "The supported drawing remains visible on the board."
     :after #("rest-marker")
     :pattern "finish the support with ?thing")

    (Beat "fruit-detail" "fruit-detail" bea.id
     "‘I made the leaf tiny so the fruit would look bigger,’ Bea says. She tells you she first showed Pavel the blue side and kept the arrow on the back for a surprise. ‘I was going to point at it and say it was ready to pick.’ Her low voice nearly gives way to another laugh."
     "Bea described how she made the fruit joke."
     :after #("hear-joke")
     :pattern "ask ?thing about the fruit")

    (Beat "marker-detail" "marker-detail" pavel.id
     "Pavel describes the little marker he brought out from the Plant Stand. Its faces are plain, and the wood has a soft blue finish. ‘It marks a place, not the name of a plant,’ he says. ‘Bea's fruit is much more exciting to look at.’ He smiles at her, then waits for her answer."
     "Pavel described the plain blue marker."
     :after #("display-marker")
     :pattern "ask ?thing about the blue oval")

    (Beat "wind-detail" "wind-detail" bea.id
     "Bea remembers the corner lifting when she let go of the drawing. ‘I was sure it would stay because the board was flat,’ she says. ‘I didn't think about the air getting under it.’ Pavel says he saw the paper slide away from the marker, not the marker slide with it. Bea nods at the difference."
     "Bea and Pavel recalled the paper slipping away from the marker."
     :after #("try-corner")
     :pattern "ask ?thing about the lifted corner")

    (Beat "shelf-detail" "shelf-detail" pavel.id
     "‘The place for the marker is the high shelf at the Plant Stand,’ Pavel says. He tells you that he brought it out himself for Bea to see. ‘I can return it when we are done with it. If we leave it here for a while, I want to know where to find it.’ Bea says the blue is easy to spot."
     "Pavel explained where the marker is usually kept."
     :after #("display-marker")
     :pattern "ask ?thing about the shelf")

    (Beat "arrow-detail" "arrow-detail" bea.id
     "Bea says the arrow is on the back of the fruit drawing. ‘I like that you have to turn it to see both,’ she says. ‘The arrow can point to the fruit, or the fruit can face out on its own.’ She traces an arrow in the air with one finger, then draws an imaginary round fruit beside it."
     "Bea explained the arrow on the back of her drawing."
     :after #("weigh-plans")
     :pattern "ask ?thing about the arrow")
   )
  :rooms [lane.id greenhouse.id stand.id]
  :closed [greenhouse.id stand.id]
  :cast {pavel.id lane.id bea.id lane.id}
  :props {marker.id pavel.id patch lane.id board lane.id
          drawing patch card board}
  :local {patch (Entity "feature" "the paving patch" #("patch")
                  "A clear patch beside the lane.")
          board (Entity "feature" "the little board" #("board")
                  "A little board beside the lane, with room for a sheet of paper.")
          drawing (Entity "feature" "Bea's drawing" #("drawing" "paper")
                    "A sheet of paper with a blue fruit on one side and an arrow on the other.")
          card (Entity "feature" "the piece of card" #("card")
                 "A small piece of card.")}
  :details {marker.id "A small, plain blue oval of wood with a round edge."}
  :aliases {pavel.id #("pavel") bea.id #("bea") marker.id #("marker" "blue marker")}
  :fixtures [marker.id patch board drawing card]
  :open-holders {patch "on" board "on" drawing "on" card "on"}
  :answers {"where is the marker" marker-place
            "where is the drawing" drawing-place
            "what is the joke" joke-state
            "how is the drawing held" paper-state
            "what is the card doing" card-state
            "which plan did they choose" choice-state
            "what went wrong" mistake-state}
  :village v))

(setv common
 #("catch the drawing with bea"
   "where is the drawing"
   "hear the joke from bea"
   "where is the marker"
   "display the marker with pavel"
   "where is the marker"
   "where is the drawing"
   "try the corner with bea"
   "where is the drawing"
   "what went wrong"
   "rescue the drawing with bea"
   "where is the drawing"
   "weigh the plans with pavel"))

(setv walkthroughs
 {"turn-end"
  (+ common
   #("choose the turns with bea"
     "which plan did they choose"
     "hold the corner with bea"
     "where is the drawing"
     "trade the drawing with bea"
     "where is the drawing"
     "where is the marker"
     "return the marker with pavel"
     "where is the marker"
     "finish the turns with bea"))
  "support-end"
  (+ common
   #("choose the card with bea"
     "which plan did they choose"
     "fold the card with bea"
     "what is the card doing"
     "set the card with bea"
     "what is the card doing"
     "where is the marker"
     "rest the marker with pavel"
     "where is the marker"
     "what is the card doing"
     "finish the support with bea"))})

(setv optional-walkthroughs
 {"turn-end"
  (+ common
   #("ask bea about the fruit"
     "ask pavel about the blue oval"
     "ask bea about the lifted corner"
     "ask pavel about the shelf"
     "ask bea about the arrow"
     "choose the turns with bea"
     "hold the corner with bea"
     "trade the drawing with bea"
     "return the marker with pavel"
     "how is the drawing held"
     "finish the turns with bea"))
  "support-end"
  (+ common
   #("ask bea about the fruit"
     "ask pavel about the blue oval"
     "ask bea about the lifted corner"
     "choose the card with bea"
     "fold the card with bea"
     "set the card with bea"
     "rest the marker with pavel"
     "ask pavel about the shelf"
     "ask bea about the arrow"
     "how is the drawing held"
     "finish the support with bea"))})
