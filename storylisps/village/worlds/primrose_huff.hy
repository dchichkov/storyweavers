"Zo's Arrow and Huff's Slow Turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      huff (v.fact "primrose-huff")
      dian (v.fact "dian-webb")
      zo (v.fact "zo-webb")
      home (v.fact "primrose-25-violet-row")
      street (v.fact "violet-row"))

(assert (= (huff.one "owner") dian.id))
(assert (= (huff.attribute "play") "chase"))
(assert (and (= (get dian.fields "pronouns") "she")
             (= (get zo.fields "pronouns") "they")))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("primrose-huff" "dian-webb" "zo-webb"
                     "primrose-25-violet-row" "violet-row")
      board "huff-arrow-board"
      drawing "huff-arrow-drawing"
      loop "huff-arrow-loop"
      counter "huff-arrow-counter"
      ledge "huff-arrow-ledge"
      arrow "huff-arrow-paper-arrow"
      square "huff-arrow-game-square"
      patch "huff-arrow-patch"
      stone "huff-arrow-stone"
      card "huff-arrow-spare-card")

(defn counter-place [w] (at-item w counter))
(defn drawing-place [w] (at-item w drawing))
(defn arrow-place [w] (at-item w arrow))
(defn huff-place [w] (at-item w huff.id))

(defn prediction-state [w]
  (cond
    (in "trace-line" w.story)
      "You predicted that the arrow would lead to the house mark. The counter followed it into the loop instead."
    (in "predict-bend" w.story)
      "You predicted that the arrow would lead to the house mark. You haven't followed the line yet."
    True
      "You haven't made a prediction about the arrow yet."))

(defn line-state [w]
  (cond
    (in "map-test" w.story)
      "The first line led into the loop. You later moved the counter along the new paper arrow."
    (in "game-test" w.story)
      "The first line led into the loop. The game has since taken the counter to the patch."
    (in "trace-line" w.story)
      "The arrow led the counter into the loop, not to the house mark."
    True
      "The arrow hasn't been followed with the counter yet."))

(defn plan-state [w]
  (cond
    (in "map-test" w.story)
      "Dian and Zo have tried the new arrow on the map."
    (in "map-move" w.story)
      "The map is on the ledge with its new arrow. The counter hasn't followed that arrow yet."
    (in "map-edit" w.story)
      "Zo has added a paper arrow. The drawing is still on the board."
    (in "choose-map" w.story)
      "You chose to make a map. The drawing and counter haven't moved because of that choice."
    (in "game-test" w.story)
      "Zo's game took the counter from the game square to the patch."
    (in "game-move" w.story)
      "The counter is on Zo's game square; it hasn't reached the patch yet."
    (in "game-mark" w.story)
      "Zo has made a game square, but the counter is still in the loop."
    (in "choose-game" w.story)
      "You chose to make a game. The drawing and counter haven't moved because of that choice."
    (in "compare-ideas" w.story)
      "Dian wants a clear map; Zo wants to make a game of the loop. You haven't chosen."
    True
      "No plan for the drawing has been chosen."))

(defn drawing-state [w]
  (cond
    (in "map-edit" w.story)
      "The drawing has its first loop and a separate paper arrow for the route."
    (in "trace-line" w.story)
      "The drawing has a loop where Zo meant the line to turn toward the house mark."
    True
      "The drawing has a house mark and an arrow at a bend. Zo is not sure where the arrow goes."))

(setv story-type
  (connected-story
    "Huff and the Arrow That Came Back"
    street.id
    "A gust lifts the corner of Zo's drawing, and a blue counter rolls over a pencil arrow. ‘Wait,’ Zo says. ‘That arrow wasn't meant to come back!’ They catch the paper on a little board outside on Violet Row. Dian stands beside them with Huff on its red lead. The small dog watches the counter, its long tail moving slowly."
    "Predict where the line goes, follow it, and help Dian and Zo turn the mistake into something they can use."
    {"map-end" #("arrow-map" "The drawing stays on the ledge as a map, with the counter on its new arrow.")
     "game-end" #("loop-game" "The drawing stays on the board, while the counter rests on the patch from Zo's game.")}
    #(
      (Beat "ask-arrow" "ask-arrow" zo.id
        "Zo presses the drawing flat with one hand. A little house mark sits near one edge; a pencil line bends away from it and meets an arrow. ‘I drew a way home for Huff,’ they say, ‘but I made the turn without looking.’ Dian leans closer. Huff's brown eyes follow the blue counter as Zo leaves it at the start of the line."
        "Zo showed you the uncertain turn in their drawing."
        :pattern "ask ?thing about the arrow")

      (Beat "predict-bend" "predict-bend" zo.id
        "You point from the arrow toward the house mark. ‘I think it gets there,’ you say. Zo looks from your finger to the line and gives a doubtful smile. ‘Then let's make the counter go only where the pencil goes. No jumping over a gap, even if we want it to.’ Dian holds the board steady for you."
        "You predicted that the arrow would lead to the house mark."
        :after #("ask-arrow")
        :pattern "predict the bend with ?thing")

      (Beat "trace-line" "trace-line" zo.id
        "You slide the blue counter along the pencil line. At the arrow it turns, goes round, and comes back into a loop rather than reaching the house mark. ‘Oh!’ Zo says. ‘I thought I'd left a way out.’ Huff gives a short bark at the moving counter. Dian laughs quietly, and Zo leaves the counter in the loop."
        "The counter followed the mistaken line into the loop."
        :after #("predict-bend")
        :reveal #(#(counter loop))
        :pattern "trace the line with ?thing")

      (Beat "compare-ideas" "compare-ideas" dian.id
        "Dian studies the space between the loop and the house mark. ‘A clear arrow across there would make this useful as a map,’ she says. Zo taps the board. ‘Or the loop could be a place in a game. The counter could visit it and then go somewhere new.’ Dian smiles. ‘Both sound good. Which shall we try first?’"
        "Dian proposed a map and Zo proposed a game."
        :after #("trace-line")
        :pattern "compare the ideas with ?thing")

      (Beat "choose-map" "choose-map" dian.id
        "You choose Dian's map. She points to the gap without touching the drawing. ‘I'd like to see the way home at a glance,’ she says. Zo agrees to make an arrow that can sit over the pencil line, so the first loop will still be there to see. The drawing stays on the board, and the counter stays in the loop."
        "You chose the map; neither the drawing nor the counter moved."
        :after #("compare-ideas")
        :group "drawing-choice"
        :pattern "choose the map with ?thing")

      (Beat "map-edit" "map-edit" zo.id
        "Zo takes a small paper arrow from a pocket, turns it twice, and lays it across the gap on the drawing. Its point faces the house mark. ‘There. The old turn is still under it,’ they say. Dian bends close enough to see both lines. The blue counter remains in the loop, waiting for someone to try the new way."
        "Zo placed a paper arrow on the drawing."
        :after #("choose-map")
        :reveal #(#(arrow drawing))
        :pattern "make the paper arrow with ?thing")

      (Beat "map-move" "map-move" dian.id
        "Dian points to the little ledge beside the board. ‘Could you set it there? I can see it better against the light.’ You lift the drawing carefully by its edges and place it on the ledge. The loop, counter, and paper arrow go with it. Zo watches the arrow's point and grins when it still faces the house mark."
        "You moved the drawing and its contents to the ledge."
        :after #("map-edit")
        :reveal #(#(drawing ledge))
        :pattern "set the map on the ledge with ?thing")

      (Beat "map-test" "map-test" zo.id
        "You move the counter out of the loop and onto the paper arrow. This time the point leads your finger to the house mark. Zo makes a quiet sound of surprise. ‘It really does go home now.’ Dian looks from the mark to the street, then back. She likes that the first turn is still visible beside the new one."
        "You moved the counter onto the new arrow and followed it toward the house mark."
        :after #("map-move")
        :reveal #(#(counter arrow))
        :pattern "try the new arrow with ?thing")

      (Beat "map-end" "map-end" dian.id
        "Dian steps back from the ledge. ‘That's the turn I wanted,’ she says. Zo leaves the counter on the paper arrow, with the little house mark just beyond it. Huff turns its head toward Dian when she speaks. She keeps hold of its lead while Zo points out the old loop one last time, careful not to cover the new arrow."
        "The map remains on the ledge with the counter on the new arrow."
        :after #("map-test")
        :pattern "finish the map with ?thing")

      (Beat "choose-game" "choose-game" zo.id
        "You choose Zo's game. Their face lights up. ‘The loop can be Huff's turn, and the counter can find another place after it.’ Dian says she would still like a clear map another day, but she wants to see this first. The choice leaves the drawing on the board and the counter exactly where it stopped in the loop."
        "You chose the game; neither the drawing nor the counter moved."
        :after #("compare-ideas")
        :group "drawing-choice"
        :pattern "choose the game with ?thing")

      (Beat "game-mark" "game-mark" zo.id
        "Zo finds a small square of paper and draws a circle on it. They set it on the board beside the drawing. ‘This is the next place,’ they say. ‘First the counter gets out of the loop, then it stops here.’ Dian follows the space between the two papers with her finger, leaving the counter where it is."
        "Zo placed a game square beside the drawing."
        :after #("choose-game")
        :reveal #(#(square board))
        :pattern "make the game square with ?thing")

      (Beat "game-move" "game-move" zo.id
        "Zo holds the square still while you lift the blue counter from the loop and set it in the circle. ‘It got out!’ they say. Huff watches your hand, then looks up at Dian. She keeps the lead in her hand and gives the dog room beside her. Zo points from the square to a clear patch by the board."
        "You moved the counter from the loop to the game square."
        :after #("game-mark")
        :reveal #(#(counter square))
        :pattern "visit the game square with ?thing")

      (Beat "game-test" "game-test" zo.id
        "‘Now where will it land?’ Zo asks, pointing at the patch. You set the counter there. It comes to rest without rolling away. Zo crouches to see it from Huff's height and laughs. ‘The loop wasn't the end after all.’ Dian bends to look too. The drawing and game square remain on the board above the patch."
        "You moved the counter from the game square to the patch."
        :after #("game-move")
        :reveal #(#(counter patch))
        :pattern "send the counter to the patch with ?thing")

      (Beat "game-end" "game-end" dian.id
        "Dian looks at the counter on the patch. ‘I didn't see a game in that turn,’ she says. ‘I do now.’ Zo gives Huff a smile, then points out the loop on the drawing and the circle on the separate square. The counter stays where the game sent it. Huff stands beside Dian while she holds the lead."
        "The game ends with the counter on the patch and the drawing on the board."
        :after #("game-test")
        :pattern "finish the game with ?thing")

      (Beat "first-line" "first-line" zo.id
        "Zo puts a finger near the edge of the board. ‘I meant the line to pass the house mark, then turn back toward Huff,’ they say. ‘I drew the arrow first and didn't notice that I'd joined it to the wrong bit.’ They raise their shoulders slightly. ‘I like drawing the little turns best. Sometimes I miss the big one.’"
        "Zo explained the turn they first meant to draw."
        :after #("ask-arrow")
        :pattern "ask ?thing about the first line")

      (Beat "dian-route" "dian-route" dian.id
        "‘When I'm driving, I like a turn I can see before I reach it,’ Dian says. Her voice is quiet, but Zo hears and nods. ‘A line can look right when you know what you meant. Someone else may follow it another way.’ She asks Zo which way they meant to draw, and listens while they point in the air."
        "Dian explained why a clear turn matters to her."
        :after #("ask-arrow")
        :pattern "ask ?thing about a clear turn")

      (Beat "watch-huff" "watch-huff" dian.id
        "Huff's ears swing as it turns toward Dian's voice. She keeps its red lead in her hand. ‘It likes a chase,’ she says, ‘but this is a paper game, not a ball.’ Zo makes a slow circle in the air with one finger. Huff watches for a moment, then looks back at Dian, its tan feet close together."
        "Dian watched Huff while Zo made a slow circle."
        :after #("trace-line")
        :pattern "watch huff with ?thing")

      (Beat "ask-game" "ask-game" zo.id
        "‘A game doesn't have to go straight home,’ Zo says. ‘The loop could be a place to visit. We could make another place beside it, then see where the counter goes next.’ They spread two fingers over the board to show the space they mean. Dian says she likes being able to see where a turn starts and ends."
        "Zo described an idea for a game with more than one place."
        :after #("trace-line")
        :pattern "ask ?thing about a game")

      (Beat "set-stone" "set-stone" zo.id
        "Zo takes a smooth little stone from their pocket and offers it to you. You set it on the board, clear of the drawing. ‘It can hold a corner if the wind comes back,’ they say. For now it rests beside the paper instead. Huff gives it a quick look; Dian keeps the lead loose in her hand."
        "You set Zo's stone on the board, clear of the drawing."
        :after #("trace-line")
        :reveal #(#(stone board))
        :pattern "set the stone with ?thing")

      (Beat "fold-card" "fold-card" zo.id
        "Zo takes a spare card from a pocket and folds it once. You press the crease with a fingertip, then set the folded card on the board. ‘For another turn,’ Zo says. ‘I don't know what it will be yet.’ Dian smiles at the little card standing by itself. Nothing has been written on it."
        "You helped Zo fold a spare card and set it on the board."
        :after #("trace-line")
        :reveal #(#(card board))
        :pattern "fold the spare card with ?thing")

      (Beat "tell-prediction" "tell-prediction" dian.id
        "You tell Dian that you thought the first arrow would lead to the house mark. ‘So did I, at first,’ she says. ‘Then the counter came round into the loop.’ Zo laughs. ‘I made a turn that confused all of us, even me.’ Dian asks them to show her the turn they had meant, and Zo traces it in the air."
        "You and Dian compared your first prediction with the counter's trip into the loop."
        :after #("trace-line")
        :pattern "tell ?thing about the prediction")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {dian.id street.id zo.id street.id huff.id street.id}
    :props {board street.id
            drawing board
            loop drawing
            counter drawing
            ledge street.id
            arrow None
            square None
            patch street.id
            stone None
            card None}
    :local {
      board (Entity "feature" "the little board" #("board")
        "A little board gives Zo a flat place for drawing.")
      drawing (Entity "feature" "the drawing" #("drawing" "map")
        "Zo's drawing has pencil lines and a little house mark.")
      loop (Entity "feature" "the pencil loop" #("loop")
        "A pencil line makes a loop on the drawing.")
      counter (Entity "feature" "the blue counter" #("counter")
        "A small blue counter, easy to move with a fingertip.")
      ledge (Entity "feature" "the little ledge" #("ledge")
        "A low ledge beside the board has room for the drawing.")
      arrow (Entity "feature" "the paper arrow" #("paper arrow" "arrow")
        "A small paper arrow with a pointed end.")
      square (Entity "feature" "the game square" #("game square" "square")
        "A small paper square with a circle drawn on it.")
      patch (Entity "feature" "the clear patch" #("patch")
        "A clear patch beside the board.")
      stone (Entity "feature" "the smooth stone" #("stone")
        "A small smooth stone from Zo's pocket.")
      card (Entity "feature" "the spare card" #("card")
        "A spare card folded once, with nothing written on it.")}
    :fixtures [board drawing loop counter ledge arrow square patch stone card]
    :open-holders {board "on" drawing "on" loop "on" ledge "on"
                   arrow "on" square "on" patch "on"}
    :aliases {dian.id #("dian") zo.id #("zo") huff.id #("huff")}
    :answers {"where is the counter" counter-place
              "where is the drawing" drawing-place
              "where is the paper arrow" arrow-place
              "where is huff" huff-place
              "what did i predict" prediction-state
              "what did the line do" line-state
              "what is the plan" plan-state
              "what is on the drawing" drawing-state}
    :village v))

(setv common
  #("ask zo about the arrow"
    "where is the counter"
    "what did i predict"
    "predict the bend with zo"
    "what did i predict"
    "where is the counter"
    "trace the line with zo"
    "where is the counter"
    "what did the line do"
    "compare the ideas with dian"
    "what is the plan"))

(setv walkthroughs
  {"map-end"
   (+ common
      #("choose the map with dian"
        "what is the plan"
        "where is the paper arrow"
        "make the paper arrow with zo"
        "where is the paper arrow"
        "where is the drawing"
        "set the map on the ledge with dian"
        "where is the drawing"
        "where is the counter"
        "try the new arrow with zo"
        "where is the counter"
        "what did the line do"
        "finish the map with dian"))
   "game-end"
   (+ common
      #("choose the game with zo"
        "what is the plan"
        "where is the counter"
        "make the game square with zo"
        "where is the counter"
        "visit the game square with zo"
        "where is the counter"
        "send the counter to the patch with zo"
        "where is the counter"
        "what is the plan"
        "finish the game with dian"))})

(setv optional-walkthroughs
  {"map-end"
   (+ common
      #("ask zo about the first line"
        "ask dian about a clear turn"
        "watch huff with dian"
        "ask zo about a game"
        "set the stone with zo"
        "fold the spare card with zo"
        "tell dian about the prediction"
        "choose the map with dian"
        "make the paper arrow with zo"
        "where is the drawing"
        "set the map on the ledge with dian"
        "where is the drawing"
        "try the new arrow with zo"
        "where is the counter"
        "finish the map with dian"))
   "game-end"
   (+ common
      #("ask zo about the first line"
        "ask dian about a clear turn"
        "watch huff with dian"
        "ask zo about a game"
        "set the stone with zo"
        "fold the spare card with zo"
        "tell dian about the prediction"
        "choose the game with zo"
        "make the game square with zo"
        "where is the counter"
        "visit the game square with zo"
        "where is the counter"
        "send the counter to the patch with zo"
        "where is the counter"
        "finish the game with dian"))})
