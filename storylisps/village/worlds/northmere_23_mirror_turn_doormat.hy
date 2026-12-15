"An oval sends a drawing around the bend."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "northmere-23-mirror-turn-doormat")
      home (v.fact "northmere-23-mirror-turn")
      street (v.fact "mirror-turn")
      bryn (v.fact "bryn-lake")
      nell (v.fact "nell-lake")
      orla (v.fact "orla-finn"))

(assert (= (mat.attribute "base") "coir"))
(assert (and (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" bryn.id))))
(assert (= (get home.fields "access") "family"))
(assert (and (= (get bryn.fields "pronouns") "they")
             (= (get nell.fields "pronouns") "she")
             (= (get orla.fields "pronouns") "she")
             (< (get nell.fields "age") (get bryn.fields "age"))))
(assert (and (= (street.attribute "access") "open")
             (in home.id (street.targets "buildings"))
             (in orla.id (bryn.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("northmere-23-mirror-turn-doormat"
                     "northmere-23-mirror-turn"
                     "mirror-turn"
                     "bryn-lake"
                     "nell-lake"
                     "orla-finn")
      drawing "oval-route-drawing"
      board "oval-route-board"
      patch "oval-route-patch"
      stand "oval-route-stand"
      tray "oval-route-tray"
      stone "oval-route-stone"
      pencil "oval-route-pencil")

(defn drawing-place [w]
  (at-item w drawing))

(defn stone-place [w]
  (at-item w stone))

(defn arrow-state [w]
  (cond
    (in "map-mark" w.story)
      "The wrong arrow is crossed out. The new arrow on the map points around the bend."
    (in "game-trace" w.story)
      "The fold hides the wrong arrow. A new line on the outside makes the game route."
    (in "trace-bend" w.story)
      "The old arrow is still on the drawing. You followed the bend with a finger, not a pencil."
    (in "nell-corrects" w.story)
      "Nell has shown why the arrow points the wrong way. Nobody has changed it yet."
    True
      "Bryn's arrow points away from the bend they meant to draw."))

(defn nell-notice [w]
  (cond
    (in "nell-corrects" w.story)
      "Nell noticed that both ends of the oval are round. The mat itself has no arrow to follow."
    (in "test-arrow" w.story)
      "Orla followed the drawn arrow toward the sign. Nell is looking at the oval."
    True
      "Nell has not yet explained what she noticed about the oval."))

(defn plan-state [w]
  (cond
    (in "map-choice" w.story)
      "You chose to make a map with Bryn."
    (in "game-choice" w.story)
      "You chose to make Nell's folding game."
    (in "offer-plans" w.story)
      "Bryn has offered a map and Nell has offered a folding game. You have not chosen."
    True
      "There is no plan for the drawing yet."))

(defn test-state [w]
  (cond
    (in "rescue-drawing" w.story)
      "Orla's test sent the sheet onto the patch. You have brought it back to the board."
    (in "test-arrow" w.story)
      "Orla tried the arrow toward the sign, and the sheet blew onto the patch."
    (in "brace-sheet" w.story)
      "The sheet is weighted, but Orla has not tried the arrow."
    True
      "Orla has not tried the arrow."))

(setv story-type
  (connected-story
    "Nell and the Backward Oval"
    street.id
    "A sheet snaps against a board on Mirror Turn. Bryn has drawn an oval for the doormat at home and an arrow for the way around the street. Orla follows the arrow with her eyes and turns toward the cream sign. ‘That isn't the bend,’ Nell says. Another puff of air lifts the corner of the sheet. Bryn reaches for a stone, but the sheet is slipping."
    "Save the drawing, discover Nell's correction, and make either a map or a folding game."
    {"map-end" #("oval-map" "The corrected map stays on the stand, held by the stone.")
     "game-end" #("oval-game" "Nell keeps the folded game in her hands.")}
    #(
      (Beat "brace-sheet" "brace-sheet" bryn.id
        "You catch the corner before it can lift again. Bryn finds a small stone beside their board and sets it over the edge of the sheet. ‘There. I thought I could draw the way for Nell to follow,’ they say. Orla bends over the arrow. Nell keeps a finger near the oval, waiting for the paper to stop moving."
        "You caught the sheet and Bryn weighted it."
        :reveal #(#(stone board))
        :pattern "steady the sheet with ?thing")

      (Beat "test-arrow" "test-arrow" orla.id
        "Orla lifts the sheet to read the arrow and takes a few steps toward the cream sign. ‘This way?’ she asks. The wind catches the paper before Bryn can answer. It slips from her hands and lands on a clear patch beside the path. The stone remains on the board. Nell shakes her head; the bend is the other way."
        "Orla followed the wrong arrow and the sheet blew onto the patch."
        :after #("brace-sheet")
        :reveal #(#(drawing patch))
        :pattern "test the arrow with ?thing")

      (Beat "nell-corrects" "nell-corrects" nell.id
        "‘Both ends are round,’ Nell says, holding out her hands to show them. ‘The mat doesn't point.’ Bryn had used one end of the drawn oval as if it were an arrow, then drawn the street going the wrong way. Orla looks from the sign to the bend. ‘I followed the pencil, not the street,’ she says."
        "Nell corrected Bryn's use of the oval as a direction."
        :after #("test-arrow")
        :pattern "hear the correction from ?thing")

      (Beat "rescue-drawing" "rescue-drawing" drawing
        "You lift the sheet from the patch and slide it back onto Bryn's board, under the stone. A little grit falls from one corner. The oval and its wrong arrow are still clear; nothing on the drawing has been rubbed out. ‘Good catch,’ says Orla. Nell leans in, but keeps her hands away while you settle the paper."
        "You returned the original sheet to the board."
        :after #("nell-corrects")
        :reveal #(#(drawing board))
        :pattern "rescue the ?thing")

      (Beat "mat-memory" "mat-memory" bryn.id
        "Bryn remembers the mat just inside their home: green coir, an oval with a round edge and no mark on its plain face. ‘I made the oval from memory,’ they say. ‘Then I gave it a front on the paper, although it doesn't have one.’ Nell nods. The mat stays at home; the drawing is what everyone can work on outside."
        "Bryn described the unmarked mat from memory."
        :after #("rescue-drawing")
        :pattern "remember the mat with ?thing")

      (Beat "trace-bend" "trace-bend" drawing
        "You run a finger from the drawn oval toward the real bend, without making a new mark. Bryn puts a pencil on the board for you to use later. Orla follows your finger, then looks up the street. ‘That turn fits what I can see,’ she says. Nell taps the board once, pleased that the line has somewhere to go."
        "You followed the bend without changing the arrow."
        :after #("mat-memory")
        :reveal #(#(pencil board))
        :pattern "trace the bend on the ?thing")

      (Beat "offer-plans" "offer-plans" nell.id
        "‘Make it a game,’ Nell says. She folds her hands together, then opens them like a little book. Bryn has another idea: cross out the wrong arrow and make a map that can stand up beside the board. Orla likes both. The pencil rests on the board; neither plan has changed the sheet yet. Nell waits for you to choose."
        "Nell offered a folding game and Bryn offered a map."
        :after #("trace-bend")
        :pattern "hear the ideas from ?thing")

      (Beat "map-choice" "map-choice" bryn.id
        "You choose Bryn's map. Their quick smile comes back. ‘Let's show the turn plainly,’ they say. Nell wants the old arrow left where it can be seen, so anyone looking at the map can see what went wrong. Bryn agrees to cross it out rather than cover it. The drawing and stone remain on the board for now."
        "You chose the map without moving the sheet."
        :after #("offer-plans") :group "drawing-choice"
        :pattern "choose the map with ?thing")

      (Beat "map-move" "map-move" drawing
        "You lift the stone, carry the sheet to the small map stand Bryn brought, and lay the stone over one corner. The paper stays open on the stand instead of the board. Bryn holds the stand while you settle it. ‘Now the others can see it standing up,’ they say. The wrong arrow is still there, waiting for the pencil."
        "You moved the sheet and stone to the map stand."
        :after #("map-choice")
        :reveal #(#(drawing stand) #(stone stand))
        :pattern "set the map on the stand with the ?thing")

      (Beat "map-mark" "map-mark" drawing
        "With Bryn's pencil you cross out the wrong arrow and draw a new one around the bend. The old line is still visible beneath the cross. Nell checks the oval first, then follows the new arrow with one small finger. ‘That way,’ she says. Orla looks up from the sheet and turns toward the bend this time."
        "You crossed out the old arrow and drew the map route."
        :after #("map-move")
        :pattern "mark the new arrow on the ?thing")

      (Beat "map-turn" "map-turn" bryn.id
        "Bryn turns the stand a little so the map faces the people gathered on the path. You hold the stone while they turn it; the sheet stays on the stand. Orla reads the crossed arrow and the new one without lifting the paper. ‘I can see the mistake as well as the way,’ she says. Nell grins at the two arrows."
        "Bryn turned the stand so the map can be read."
        :after #("map-mark")
        :pattern "turn the map toward the path with ?thing")

      (Beat "map-end" "map-end" orla.id
        "Orla follows the new arrow with her eyes and points toward the bend, not the sign. ‘I won't pick it up this time,’ she says, and Bryn laughs. Nell gives the stand a careful look from below. The stone holds the corrected sheet open. Bryn leaves the pencil on the board and stands beside Nell to read the map with her."
        "The corrected map remains visible on the stand."
        :after #("map-turn")
        :pattern "finish the map beside ?thing")

      (Beat "game-choice" "game-choice" nell.id
        "You choose Nell's folding game. She puts her palms together again. ‘Open, turn, open,’ she says, showing you how a player might find the way. Bryn wants to make sure the bend is still part of it; Nell says it can be the surprise inside. The sheet remains flat on the board, with the stone holding its corner."
        "You chose the folding game without moving the sheet."
        :after #("offer-plans") :group "drawing-choice"
        :pattern "choose the game with ?thing")

      (Beat "game-fold" "game-fold" drawing
        "You take the sheet from under the stone and fold it once, hiding the wrong arrow inside. Then you place it on the little tray Bryn brought. The stone stays on the board. Nell presses the fold with one finger while you hold the paper still. ‘Like a door,’ she says, and opens it just enough to see the old arrow."
        "You folded the sheet and moved it to the tray."
        :after #("game-choice")
        :reveal #(#(drawing tray))
        :pattern "fold the game on the ?thing")

      (Beat "game-trace" "game-trace" drawing
        "You use the pencil to draw a line on the outside of the fold. It starts at a small oval and bends toward the edge. Nell follows the line with her finger, opens the paper, and finds the old arrow inside. ‘A wrong turn!’ she says. Bryn follows her finger back to the outside and finds the bend again."
        "You drew the game route on the outside of the folded sheet."
        :after #("game-fold")
        :pattern "draw the game path on the ?thing")

      (Beat "game-give" "game-give" nell.id
        "You lift the folded sheet from the tray and give it to Nell. She holds it in both hands, keeping the fold shut while Orla guesses which way the line will turn. Orla points toward the sign. Nell opens the paper, shows her the old arrow, and says, ‘That's the wrong one!’ Orla makes a very surprised face."
        "You gave the folded game to Nell."
        :after #("game-trace")
        :reveal #(#(drawing nell.id))
        :pattern "give the game to ?thing")

      (Beat "game-end" "game-end" bryn.id
        "Bryn asks for another turn. Nell shuts the fold and holds it low enough for them to see the outside line. They follow it to the bend, then wait for her to open the paper. ‘I nearly went toward the sign again,’ they admit. Nell keeps the game in her hands, ready to show the surprise to Orla once more."
        "Nell holds the folded game for another turn."
        :after #("game-give")
        :pattern "play the last turn with ?thing")

      (Beat "orla-witness" "orla-witness" orla.id
        "‘I saw an arrow and thought I knew what it meant,’ Orla says. She points toward the cream sign, where she first started to go. ‘Then the paper went off before I could ask Bryn.’ She gives Nell a small bow. ‘You were already looking at the oval. I was looking at the end of my nose.’"
        "Orla described her earlier attempt."
        :after #("nell-corrects")
        :pattern "ask ?thing what she saw")

      (Beat "bryn-mat" "bryn-mat" bryn.id
        "Bryn holds their hands apart to show the size of the mat. ‘It's good for wiping boots,’ they say. ‘I know it has no mark, but when I drew it I made one end stand for the way out.’ They turn their hands around. Both ends of the shape they make look much the same. Nell laughs and turns her hands around too."
        "Bryn explained the shape they remembered."
        :after #("mat-memory")
        :pattern "ask ?thing about the oval")

      (Beat "nell-rules" "nell-rules" nell.id
        "Nell shows the game with her empty hands. ‘You follow here, then open, then say which way,’ she explains. Orla asks what happens if she chooses the wrong way. Nell thinks for a moment. ‘You get another turn.’ Bryn asks if a map can have another turn too. ‘A map can have a look,’ Nell says."
        "Nell explained how a folding game could work."
        :after #("offer-plans")
        :pattern "ask ?thing about the game")

      (Beat "orla-sign" "orla-sign" orla.id
        "Orla glances at the cream sign. ‘It makes a good thing to notice, even when it isn't the turn,’ she says. She points from the sign toward the bend without walking away. Nell copies her, then points the other way and waits. Orla makes the wrong turn with her finger on purpose, and Nell catches her at once."
        "Orla and Nell played with the two directions."
        :after #("nell-corrects")
        :pattern "compare the sign with ?thing")
     )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {bryn.id street.id nell.id street.id orla.id street.id}
    :props {mat.id home.id
            drawing board
            board street.id
            patch street.id
            stand street.id
            tray street.id
            stone None
            pencil bryn.id}
    :local {
      drawing (Entity "item" "street drawing" #("drawing" "sheet")
        "A sheet with Bryn's oval and an arrow. It is the sheet everyone is working on.")
      board (Entity "feature" "drawing board" #("board")
        "Bryn brought this board to support the sheet.")
      patch (Entity "feature" "clear patch" #("patch")
        "A clear patch beside the paved path.")
      stand (Entity "feature" "map stand" #("stand")
        "A small stand Bryn brought for showing a sheet.")
      tray (Entity "feature" "game tray" #("tray")
        "A little tray Bryn brought along.")
      stone (Entity "feature" "small stone" #("stone")
        "A small stone, heavy enough to hold a corner of paper.")
      pencil (Entity "feature" "drawing pencil" #("pencil")
        "A pencil Bryn brought for the drawing.")}
    :fixtures [mat.id drawing board patch stand tray stone pencil]
    :open-holders {board "on" patch "on" stand "on" tray "on"}
    :aliases {bryn.id #("bryn") nell.id #("nell") orla.id #("orla")
              mat.id #("doormat" "mat")}
    :answers {"where is the drawing" drawing-place
              "where is the stone" stone-place
              "what happened to the arrow" arrow-state
              "what did nell notice" nell-notice
              "which plan was chosen" plan-state
              "what happened when orla tried" test-state}
    :village v))

(setv q "where is the drawing"
      common #("steady the sheet with bryn" q
               "test the arrow with orla" q
               "hear the correction from nell" q
               "rescue the drawing" q
               "remember the mat with bryn" q
               "trace the bend on the drawing" q
               "hear the ideas from nell" q)
      map-route #("choose the map with bryn" q
                  "set the map on the stand with the drawing" q
                  "mark the new arrow on the drawing" q
                  "turn the map toward the path with bryn" q
                  "finish the map beside orla")
      game-route #("choose the game with nell" q
                   "fold the game on the drawing" q
                   "draw the game path on the drawing" q
                   "give the game to nell" q
                   "play the last turn with bryn")
      extras #("ask orla what she saw" q
               "ask bryn about the oval" q
               "ask nell about the game" q
               "compare the sign with orla" q))

(setv walkthroughs
  {"map-end" (+ common map-route)
   "game-end" (+ common game-route)})

(setv optional-walkthroughs
  {"map-end" (+ common extras map-route)
   "game-end" (+ common extras game-route)})
