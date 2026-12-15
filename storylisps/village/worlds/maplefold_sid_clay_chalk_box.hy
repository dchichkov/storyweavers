"Sid's Backward Arrow"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      box (v.fact "sid-clay-chalk-box")
      sid (v.fact "sid-clay")
      lise (v.fact "lise-clay")
      moss (v.fact "moss-dan")
      home (v.fact "maplefold-25-acorn-row")
      road (v.fact "acorn-row"))

(assert (= (box.one "owner") sid.id))
(assert (and (= (box.attribute "base") "card")
             (box.allowed? "lend" sid.id)
             (box.allowed? "shift" sid.id)))
(assert (and (= (get sid.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")
             (= (get moss.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "elm-turn" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("sid-clay-chalk-box" "sid-clay" "lise-clay"
                     "moss-dan" "maplefold-25-acorn-row" "acorn-row")
      board "back-arrow-board"
      ground "back-arrow-patch"
      sheet "back-arrow-sheet"
      route-mark "back-arrow-route-mark"
      game-mark "back-arrow-game-mark")

(defn sheet-place [w]
  (at-item w sheet))

(defn box-place [w]
  (at-item w box.id))

(defn arrow-state [w]
  (cond
    (in "draw-route" w.story)
    "The first arrow points back to Acorn Row. A second arrow now points from Acorn Row toward Elm Turn."
    (in "fold-game" w.story)
    "The first arrow points back to Acorn Row. The new squares make that backward arrow part of a game."
    (in "test-arrow" w.story)
    "Lise followed the arrow as drawn and found herself back at the Acorn Row label."
    True
    "Sid's arrow is on his sheet. He has not yet tested which label its point reaches."))

(defn sid-plan [w]
  (cond
    (in "route-end" w.story)
    "Sid's route is on the board, with a new arrow toward Elm Turn."
    (in "game-end" w.story)
    "Sid's game is on the patch, with the backward arrow as its surprise turn."
    (in "choose-route" w.story)
    "Sid chose a route drawing. He wants a new arrow that can be read from Acorn Row."
    (in "choose-game" w.story)
    "Sid chose a game. He wants the backward arrow to send a player back."
    (in "offer" w.story)
    "Sid has offered a route drawing or a game, and is waiting for a choice."
    True
    "Sid wants to make something from his drawing, but hasn't offered the two plans yet."))

(defn moss-witness [w]
  (cond
    (in "test-arrow" w.story)
    "Moss saw Lise follow the drawn arrow to the Acorn Row label, rather than to Elm Turn."
    (in "notice" w.story)
    "Moss saw that the arrow's point was near the Acorn Row label. They wanted Lise to test it."
    True
    "Moss hasn't yet said what they see in the drawing."))

(defn marks-state [w]
  (cond
    (in "draw-route" w.story)
    (+ "A new route arrow has been drawn. " (at-item w route-mark))
    (in "fold-game" w.story)
    (+ "The game squares have been made. " (at-item w game-mark))
    True
    "Neither the new route arrow nor the game squares has been made."))

(setv story-type
  (connected-story
    "Sid's Backward Arrow"
    road.id
    "Sid is halfway through drawing a route when his sheet lifts in the breeze. His chalk line has an arrow at one end, but the point seems to face the wrong name. He catches the sheet against his coat. Lise reaches for the small board beside him; Moss stops to see what the arrow is meant to show. Sid has his green chalk box in his other hand."
    "Help Sid test the arrow, then make either a route drawing or a game from the mistake."
    {"route-end" #("route-on-board"
                   "The route drawing stays on the board, where its new arrow can be read.")
     "game-end" #("game-on-patch"
                  "The folded game stays on the patch, ready for another turn.")}
    #(
      (Beat "steady" "steady-sheet" sid.id
        "You steady the board while Sid lays his sheet on it. The paper gives a dry little clap, then stays flat beneath his fingers. His green box remains in his other hand. ‘I was trying to show the way from here to Elm Turn,’ he says quietly. ‘I thought the point went that way. Does it?’ Lise bends close without touching the drawing."
        "Sid put the sheet on the board."
        :reveal #(#(sheet board))
        :pattern "steady the sheet with ?thing")

      (Beat "notice" "notice-point" moss.id
        "Moss follows the chalk line with a finger held just above it. ‘Wait. The point is by Acorn Row, isn't it?’ They look from the label to Sid, not at the street. ‘I was ready to follow it home to the start.’ Sid's quick smile goes away for a moment. Lise suggests testing the drawing before rubbing anything out."
        "Moss noticed where the point sits on the drawing."
        :after #("steady")
        :pattern "follow the line with ?thing")

      (Beat "test-arrow" "test-arrow" lise.id
        "Lise starts at the Elm Turn label and follows the line in the direction of its point. Her finger stops at Acorn Row. ‘There. I arrived where Sid meant to begin.’ Sid leans over her shoulder. ‘I drew it backward,’ he says. Moss gives a short laugh. ‘Good. I thought I had forgotten how arrows work.’"
        "Lise tested the arrow and reached the starting label."
        :after #("notice")
        :pattern "test the arrow with ?thing")

      (Beat "trace" "trace-bend" sid.id
        "You trace the line from Acorn Row toward Elm Turn, against the arrow. Sid watches your finger travel past the bend he drew. ‘That part still makes sense to me,’ he says. He doesn't rub out the mistake. Moss points out that the two street names really do join, even if the arrow on this sheet sends a reader the other way."
        "The visitor followed Sid's intended direction."
        :after #("test-arrow")
        :pattern "trace the bend with ?thing")

      (Beat "offer" "offer-plans" sid.id
        "Sid taps the edge of his chalk box. ‘We could add an arrow for the way to Elm Turn and leave the first one as a return. Or we could make a game where that arrow sends you back.’ Lise likes a drawing someone can read. Moss wants to try the surprise turn. Sid looks at you. ‘Which should we make first?’"
        "Sid offered a route drawing or a game."
        :after #("trace")
        :pattern "hear the plans from ?thing")

      (Beat "choose-route" "choose-route" sid.id
        "‘The route,’ you say. Sid nods. ‘Then the new arrow needs to start at Acorn Row. The old one can show the way back.’ Lise asks him to leave a little space between their points so they won't look like one thick mark. Sid agrees. The sheet is still on the board; nobody has lifted or added to it yet."
        "The visitor chose the route drawing."
        :after #("offer") :group "drawing-choice"
        :pattern "choose the route with ?thing")

      (Beat "route-lift" "lift-route" sid.id
        "You lift the sheet from the board and pass it to Sid. He holds it by two corners, with the drawing facing you. The board is bare now. ‘I can keep it still while you work,’ he says. His chalk box stays tucked against his side; he opens it himself and offers you a piece of chalk for the new line."
        "Sid holds the sheet for the route drawing."
        :after #("choose-route")
        :reveal #(#(sheet sid.id))
        :pattern "lift the route for ?thing")

      (Beat "draw-route" "draw-route" sid.id
        "Sid holds the sheet firm while you draw a second arrow beside the first. Its point faces the Elm Turn label. A little chalk dust settles on your finger. ‘Now go both ways with your finger,’ he says. You do, and each point leads to a different name. Sid takes back the chalk and closes his box with a soft click."
        "The visitor drew a second arrow toward Elm Turn."
        :after #("route-lift")
        :reveal #(#(route-mark sheet))
        :pattern "draw the return beside ?thing")

      (Beat "route-place" "place-route" sid.id
        "Sid lowers the sheet onto the board again. You hold one edge while he smooths the other. Both arrows are visible, with a strip of plain paper between them. Lise follows the new point toward Elm Turn, then the old one back to Acorn Row. ‘I like being able to turn around,’ she says. Sid moves his hands away."
        "Sid returned the route drawing to the board."
        :after #("draw-route")
        :reveal #(#(sheet board))
        :pattern "settle the route with ?thing")

      (Beat "route-end" "finish-route" moss.id
        "Moss reads the drawing from the board without touching it. Their finger travels through the air toward Elm Turn and back again. ‘I can get there and return without turning the sheet,’ they say. Sid grins. Lise steps aside so Moss can see both points. The sheet stays flat on the board, and Sid keeps his closed chalk box."
        "Moss read the completed route on the board."
        :after #("route-place")
        :pattern "read the route with ?thing")

      (Beat "choose-game" "choose-game" sid.id
        "‘Make it a game,’ you say. Moss looks pleased. Sid looks at the backward arrow again. ‘Then landing there means going back to the start. I can use the line for the way through.’ Lise asks where the game will sit while people play. Sid points to a clear patch beside the board. The sheet hasn't moved yet."
        "The visitor chose the game."
        :after #("offer") :group "drawing-choice"
        :pattern "choose the game with ?thing")

      (Beat "game-lift" "lift-game" sid.id
        "You lift the sheet from the board and pass it to Sid. He holds the corners apart so the old arrow is easy to see. The board is left bare. ‘We'll need places to land,’ he says. He opens his own chalk box and offers you a piece. Moss suggests squares, because a finger can stand in for a player."
        "Sid holds the sheet for the game."
        :after #("choose-game")
        :reveal #(#(sheet sid.id))
        :pattern "lift the game for ?thing")

      (Beat "fold-game" "fold-game" lise.id
        "With Sid holding the sheet, you fold and open it to make a row of squares along the line. Lise presses each crease with a finger. Sid adds a small chalk mark at the start, then puts the chalk back in his box. The backward arrow still points there. ‘A long way back for one wrong landing,’ Moss says, pleased."
        "The visitor made game squares around the backward arrow."
        :after #("game-lift")
        :reveal #(#(game-mark sheet))
        :pattern "fold the squares with ?thing")

      (Beat "game-place" "place-game" sid.id
        "Sid puts the folded sheet on the clear patch beside the board. You smooth the corners while he keeps the box out of the way. The creases leave small squares along the chalk line. Moss crouches beside the sheet and puts a finger at the start. Lise points to the backward arrow. ‘That one will send you right back.’"
        "Sid placed the game on the patch."
        :after #("fold-game")
        :reveal #(#(sheet ground))
        :pattern "settle the game with ?thing")

      (Beat "game-end" "finish-game" moss.id
        "Moss moves a finger from square to square, lands on the arrow and follows it back to the start. ‘Oh, that's mean,’ they say with a laugh. ‘Again.’ Sid offers them the first turn next time too. Lise crouches to see the creases. The game remains on the patch, its backward arrow still doing exactly the wrong thing for a route."
        "Moss played the surprise return on the patch."
        :after #("game-place")
        :pattern "play the first turn with ?thing")

      (Beat "box-detail" "describe-box" sid.id
        "Sid turns the closed box in his hands so you can see its green face and gray trim. The card has a rounded edge, and the box is light enough for him to hold against his side. ‘I brought it out to draw,’ he says. ‘If you need chalk, ask me. I can open it and give you a piece.’"
        "Sid showed his chalk box and offered chalk on request."
        :after #("steady")
        :pattern "ask ?thing about the chalk box")

      (Beat "arrow-detail" "recall-test" lise.id
        "Lise holds up one finger as if following the line again. ‘I began at the Elm Turn label because the point faced away from it. I ended at Acorn Row. That's what I saw on the sheet, not a walk I took along the street.’ She smiles at Sid. ‘You noticed the trouble as soon as we tried it.’"
        "Lise described the earlier test of the arrow."
        :after #("test-arrow")
        :pattern "ask ?thing about the arrow test")

      (Beat "road-detail" "name-joining" moss.id
        "‘Acorn Row joins Elm Turn,’ Moss says. ‘The names belong together on a drawing, even if a point goes the wrong way.’ They make a little turn with one hand. ‘I like seeing where I'm meant to start. If I only see a point, I might follow it back and wonder why I'm where I began.’"
        "Moss explained why the two street names belong together."
        :after #("notice")
        :pattern "ask ?thing about the street names")

      (Beat "chalk-detail" "remember-chalk" sid.id
        "‘The box lives on a shelf at home,’ Sid says. ‘I brought it out because I wanted a big chalk line, not a tiny pencil one.’ He rubs a little dust from his thumb. ‘I can see a chalk mistake from farther away too. I hadn't thought of that part.’ Moss says a big mistake is easier to share."
        "Sid explained why he brought the chalk box outside."
        :after #("steady")
        :pattern "ask ?thing why he brought chalk")

      (Beat "space-detail" "consider-space" lise.id
        "Lise holds her hands apart over the board. ‘Two arrows would need enough space for two clear points,’ she says. ‘Squares would need enough room for a finger to land.’ She brings her hands together. ‘Either can fit on one sheet if we keep the marks small.’ Sid looks at the paper, then at his chalk box."
        "Lise considered the space needed for either plan."
        :after #("trace")
        :pattern "consider the space with ?thing")

      (Beat "game-detail" "imagine-turn" moss.id
        "Moss taps one boot against the paving. ‘In my game, I'd be nearly there when the arrow sent me back. I'd make a great noise about it, then ask for another turn.’ Sid laughs. Lise says a finger could be the player, so nobody needs to find a piece. Moss holds up one finger. ‘This one is ready.’"
        "Moss imagined a game using a finger for a player."
        :after #("trace")
        :pattern "imagine a turn with ?thing")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {sid.id road.id lise.id road.id moss.id road.id}
    :props {box.id sid.id board road.id ground road.id sheet sid.id
            route-mark None game-mark None}
    :local {
      board (Entity "feature" "the drawing board" #("board")
                    "A small flat board with space for Sid's sheet.")
      ground (Entity "feature" "the clear patch" #("patch")
                     "A clear patch of paving beside the board.")
      sheet (Entity "item" "Sid's sheet" #("sheet" "paper")
                    "Sid's sheet has two street names and a chalk line with an arrow.")
      route-mark (Entity "feature" "the route arrow" #("route arrow")
                         "A second chalk arrow points toward the Elm Turn label.")
      game-mark (Entity "feature" "the game squares" #("squares")
                        "Folded squares follow the chalk line to the backward arrow.")}
    :fixtures [box.id board ground sheet route-mark game-mark]
    :open-holders {board "on" ground "on" sheet "on"}
    :aliases {sid.id #("sid") lise.id #("lise") moss.id #("moss")
              box.id #("chalk box" "box")}
    :answers {"where is the sheet" sheet-place
              "where is sids chalk box" box-place
              "what happened to the arrow" arrow-state
              "what does sid want to make" sid-plan
              "what did moss see" moss-witness
              "what marks have been made" marks-state}
    :village v))

(setv common
  #("steady the sheet with sid"
    "follow the line with moss"
    "test the arrow with lise"
    "trace the bend with sid"
    "hear the plans from sid"))

(setv walkthroughs
  {"route-end"
   (+ common #("choose the route with sid"
               "lift the route for sid"
               "draw the return beside sid"
               "settle the route with sid"
               "read the route with moss"))
   "game-end"
   (+ common #("choose the game with sid"
               "lift the game for sid"
               "fold the squares with lise"
               "settle the game with sid"
               "play the first turn with moss"))})

(setv optional-walkthroughs
  {"route-end"
   (+ common #("ask sid about the chalk box"
               "ask lise about the arrow test"
               "ask moss about the street names"
               "ask sid why he brought chalk"
               "consider the space with lise"
               "imagine a turn with moss"
               "choose the route with sid"
               "lift the route for sid"
               "draw the return beside sid"
               "settle the route with sid"
               "read the route with moss"))
   "game-end"
   (+ common #("ask sid about the chalk box"
               "ask lise about the arrow test"
               "ask moss about the street names"
               "ask sid why he brought chalk"
               "consider the space with lise"
               "imagine a turn with moss"
               "choose the game with sid"
               "lift the game for sid"
               "fold the squares with lise"
               "settle the game with sid"
               "play the first turn with moss"))})
