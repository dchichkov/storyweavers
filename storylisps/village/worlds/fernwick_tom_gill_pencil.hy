"Tom's wrong turn sends a drawing around a crate."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "tom-gill-pencil")
      tom (v.fact "tom-gill")
      mara (v.fact "mara-gill")
      home (v.fact "fernwick-25-school-brae")
      street (v.fact "school-brae")
      near-board "turn-drawing-near-board"
      far-board "turn-drawing-far-board"
      crate "turn-drawing-crate"
      patch "turn-drawing-patch"
      sheet "turn-drawing-sheet"
      counter "turn-drawing-counter"
      far-mark "turn-drawing-far-mark")

(assert (and (= (pencil.one "owner") tom.id)
             (= (pencil.one "kept-at") home.id)
             (= (pencil.attribute "base") "wood")))
(assert (and (pencil.allowed? "lend" tom.id)
             (pencil.allowed? "shift" tom.id)))
(assert (and (= (get tom.fields "pronouns") "he")
             (= (get mara.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (street.attribute "access") "open")
             (in "cress-lane" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("tom-gill-pencil" "tom-gill" "mara-gill"
                     "fernwick-25-school-brae" "school-brae"))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn counter-place [w]
  (at-item w counter))

(defn drawing-state [w]
  (cond
    (in "map-line" w.story)
      "Tom added the turn around the crate to his drawing. His first line is still there too."
    (in "game-turn" w.story)
      "Tom added a return line to the game. The first wrong line is still part of the drawing."
    (in "mistake" w.story)
      "Tom drew a line toward the near side of the crate. He has not added a way around it."
    True
      "Tom has a blank sheet ready for his drawing."))

(defn far-state [w]
  (if (in "circle" w.story)
    "You went around the crate with Mara and saw the mark on the far board."
    "The crate hides the far board from the drawing place. You have not seen its mark yet."))

(defn plan-state [w]
  (cond
    (in "map-end" w.story)
      "Tom has a map on the far board, with a turn added around the crate."
    (in "game-end" w.story)
      "Tom has a game on the crate, with the counter on its sheet."
    (in "map-line" w.story)
      "Tom has added the turn to the map; the sheet is on the far board."
    (in "game-counter" w.story)
      "The sheet and counter are on the crate for the game."
    (in "map-place" w.story)
      "The sheet is on the far board, but Tom has not drawn the new turn yet."
    (in "game-place" w.story)
      "The sheet is on the crate; the counter is still on the patch."
    (in "choose-map" w.story)
      "Tom chose a map. The sheet has not moved from the near board."
    (in "choose-game" w.story)
      "Tom chose a game. The sheet has not moved from the near board."
    (in "compare" w.story)
      "Tom is deciding whether to make a map or a game."
    True
      "Tom has not chosen a map or a game."))

(defn counter-history [w]
  (cond
    (in "game-counter" w.story)
      "The counter fell onto the patch, and you later moved it onto the sheet on the crate."
    (in "mistake" w.story)
      "The counter fell onto the patch when Tom made his wrong line."
    True
      "Tom brought a counter for his drawing."))

(setv story-type
  (connected-story
    "Tom's Turn Around the Crate"
    street.id
    "A little wooden counter jumps from Tom's hand and lands on his sheet as he reaches for his green pencil. ‘That's not where the turn goes!’ he says. Mara looks up from the other side of the board. A crate stands between their drawing place and a mark farther along the paved street. Tom wants to show a way past it, but his pencil is already moving."
    "Help Tom find the hidden turn, then make either a map or a game from his drawing."
    {"map-end" #("turn-map" "The map stays on the far board for Tom to use.")
     "game-end" #("turn-game" "The game stays on the crate, ready for another turn.")}
    #(
      (Beat "begin" "begin-drawing" tom.id
        "Tom catches the counter before it can roll off the sheet. ‘I wanted to draw the way to that board,’ he says softly, pointing past the crate. He has brought his own pencil from home, and he keeps it in his right hand. Mara wants a drawing that someone can follow without having to guess what is behind the crate."
        "Tom is trying to draw a route past the crate."
        :pattern "follow ?thing to the drawing")

      (Beat "mistake" "draw-wrong-turn" tom.id
        "Tom puts the counter beside the sheet and draws a quick line. His sleeve catches the little piece; it drops onto the clear patch with a sharp tick. ‘Oh. I drew the turn on this side,’ he says. From here the crate hides the far board, and his line runs straight toward its near face. He leaves the line where it is."
        "Tom drew toward the near face; the counter fell onto the patch."
        :after #("begin") :reveal #(#(counter patch))
        :pattern "watch ?thing draw the turn")

      (Beat "sight" "test-sight" mara.id
        "Mara bends until her eyes are close to the sheet. ‘I can see the crate, not the mark beyond it. A line that ends here won't tell me which way to turn.’ She points along Tom's line, then lifts her finger before it reaches the paper. Tom looks over the top of the crate and finds that he still can't see the board."
        "Mara found that the crate hides the far board."
        :after #("mistake") :pattern "test the view with ?thing")

      (Beat "circle" "circle-obstruction" mara.id
        "You walk around the crate with Mara. On the far side a small board lies flat, with a dark mark near one edge. The crate had hidden it from the drawing place. ‘There you are,’ Mara says. She points back toward Tom, who is still beside the near board. From here you can see both the mark and the way around the crate."
        "You and Mara saw the far board and its mark."
        :after #("sight")
        :reveal #(#(far-board street.id) #(far-mark far-board))
        :pattern "circle the crate with ?thing")

      (Beat "compare" "compare-turn" tom.id
        "You tell Tom what you saw and show him the way around the crate. He follows it with his finger in the air, then looks down at his line. ‘I thought the mark was near me. It isn't.’ He could add the real turn to make a map, or use the wrong line as part of a game. He likes both ideas."
        "Tom discovered why his first line led to the wrong side."
        :after #("circle") :pattern "show the hidden turn to ?thing")

      (Beat "choose-map" "choose-route-map" tom.id
        "‘A map,’ Tom says. ‘I want the next person to find that mark without my finger pointing the way.’ Mara likes the idea of leaving the first line showing, as long as the new one is easy to tell from it. Tom agrees. The sheet is still on the near board; choosing a map has not moved it."
        "Tom chose to make a map."
        :after #("compare") :group "drawing-choice"
        :pattern "choose the map with ?thing")

      (Beat "map-place" "carry-map-sheet" tom.id
        "You lift the sheet from the near board and carry it around the crate. Tom comes with you, holding his pencil clear of the paper. At his request you lay the sheet on the far board, beside the dark mark. A breeze lifts one corner, so Tom holds it flat with his free hand. The near board is empty."
        "You moved the sheet from the near board to the far board."
        :after #("choose-map") :reveal #(#(sheet far-board))
        :pattern "carry the map sheet with ?thing")

      (Beat "map-line" "draw-map-turn" tom.id
        "Tom draws a second line around the side of the crate and up to the mark. He makes the new line darker than the first, then adds a small arrow at the turn. ‘That one goes where I meant to go.’ He lifts his pencil and lets you trace the new line with a finger, without taking the pencil from him."
        "Tom added a darker route around the crate."
        :after #("map-place") :pattern "trace the map turn with ?thing")

      (Beat "map-test" "test-map-route" mara.id
        "Mara starts at the beginning of the new line and follows it with one finger. At the crate she stops, then takes the darker turn. Her finger reaches the mark. ‘I nearly followed the first line,’ she says, ‘but the arrow brought me around.’ Tom grins. He asks her to try it once more without his pointing."
        "Mara followed the darker line to the mark."
        :after #("map-line") :pattern "test the dark route with ?thing")

      (Beat "map-end" "finish-route-map" tom.id
        "Tom watches Mara follow the map again. This time she makes the turn without stopping, and he gives a little bow. He leaves the sheet on the far board beside the mark and keeps his pencil in his hand. ‘The wrong line can stay,’ he says. ‘Now I can see where I went wrong as well as where to go.’"
        "The map remains on the far board."
        :after #("map-test") :pattern "finish the route map with ?thing")

      (Beat "choose-game" "choose-turn-game" tom.id
        "‘A game,’ Tom says, looking at the counter on the patch. ‘The wrong line can be a place where you have to stop and find another way.’ Mara wants a turn too. Tom says the crate top would make a good playing place. For now the sheet remains on the near board, and the counter remains on the patch."
        "Tom chose to make a game."
        :after #("compare") :group "drawing-choice"
        :pattern "choose the turn game with ?thing")

      (Beat "game-place" "carry-game-sheet" tom.id
        "You lift the sheet from the near board and set it on top of the crate. Tom steadies one edge while you smooth the other. From the crate top he can see the patch where his counter fell. ‘The line can lead right to the side of the crate,’ he says. ‘Then the player has to find the turn.’"
        "You moved the sheet from the near board to the crate."
        :after #("choose-game") :reveal #(#(sheet crate))
        :pattern "carry the game sheet with ?thing")

      (Beat "game-counter" "set-game-counter" mara.id
        "You pick up the counter from the patch and set it on the sheet at the start of Tom's line. It makes a small wooden click against the crate top. Mara leans close. ‘Do I get a turn before Tom gives away the answer?’ she asks. Tom puts his pencil behind his ear for a moment and tells her to start."
        "You moved the counter from the patch onto the game sheet."
        :after #("game-place") :reveal #(#(counter crate))
        :pattern "set the game counter with ?thing")

      (Beat "game-turn" "draw-game-return" tom.id
        "Mara follows the line with the counter and stops where it meets the crate. Tom takes his pencil from behind his ear and draws a return line around the wrong turn. ‘Now you can come back and try again,’ he says. Mara moves the counter back to the start, then smiles at you. ‘Your turn next.’"
        "Tom added a return line; Mara returned the counter to the start."
        :after #("game-counter") :pattern "draw the game return with ?thing")

      (Beat "game-end" "finish-turn-game" tom.id
        "You guide the counter along Tom's line. At the wrong turn you take the return and reach the start again. Tom taps the crate beside the sheet. ‘Next time I'll add another way out,’ he says. Mara offers him the first turn of that game. The counter stays on the sheet, and Tom keeps his pencil."
        "The game and counter remain on the crate."
        :after #("game-turn") :pattern "finish the turn game with ?thing")

      (Beat "pencil-talk" "discuss-green-pencil" tom.id
        "Tom rolls the green pencil between his fingers. Its wood has a soft, plain finish, and its oval shape sits firmly in his hand. ‘I keep it at my desk when I'm home,’ he says. ‘I brought it out because I wanted to draw here.’ He is willing to talk about lending it, but has not offered it to anyone."
        "Tom described his pencil and why he brought it."
        :after #("begin") :pattern "discuss the green pencil with ?thing")

      (Beat "witness-talk" "recall-first-line" mara.id
        "‘I saw Tom draw toward the near face of the crate,’ Mara says. ‘He was looking for the mark, not trying to draw the crate itself.’ She makes a short line in the air to show what she saw earlier. Tom laughs. ‘It looked much farther away in my head.’ Mara says that is just why she wanted to see his drawing."
        "Mara recalled seeing Tom draw the first line."
        :after #("mistake") :pattern "recall the first line with ?thing")

      (Beat "crate-talk" "discuss-crate-view" mara.id
        "Mara stands beside the crate and holds a hand in front of one eye. ‘A small thing can hide a larger one if it is close enough,’ she says. She shifts her hand and looks past it. ‘Moving my head changes what I can see. It doesn't move the mark.’ Tom tries it with his own hand and laughs at the result."
        "Mara described how the crate hides the view."
        :after #("sight") :pattern "discuss the crate view with ?thing")

      (Beat "mark-talk" "recall-far-mark" mara.id
        "Mara describes the dark mark you saw on the far board: close to an edge, not in the middle. ‘When we went around, I could point from it back to Tom,’ she says. She traces the turn in the air rather than reaching for his sheet. Tom listens carefully. He says a mark at the edge gives his line a clear place to end."
        "Mara recalled the mark and the view back toward Tom."
        :after #("circle") :pattern "recall the far mark with ?thing")

      (Beat "ideas-talk" "weigh-drawing-ideas" tom.id
        "Tom rubs his chin. ‘A map could help someone find the mark. A game could make them stop at my mistake and try another way.’ He likes that the same line can be useful in either. Mara says she wants to follow whichever he makes, but she won't choose for him. Tom looks from the sheet to his little counter."
        "Tom considered what each drawing could do."
        :after #("compare") :pattern "weigh the drawing ideas with ?thing")

      (Beat "counter-talk" "recall-falling-counter" tom.id
        "Tom holds his sleeve back and shows you how it brushed the counter. ‘I was trying to draw too quickly. I heard it tick on the patch before I saw where it went.’ He gives his sleeve another careful look. Mara asks whether the little piece was broken. ‘Not a bit,’ Tom says, and shows her his empty hand."
        "Tom recalled how his sleeve knocked the counter down."
        :after #("mistake") :pattern "recall the falling counter with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {tom.id street.id mara.id street.id}
    :props {pencil.id tom.id
            near-board street.id
            far-board None
            crate street.id
            patch street.id
            sheet near-board
            counter tom.id
            far-mark None}
    :local {near-board (Entity "feature" "the near board" #("near board")
                          "A small board at the drawing place.")
            far-board (Entity "feature" "the far board" #("far board")
                         "A small board on the far side of the crate.")
            crate (Entity "feature" "the crate" #("crate")
                    "A wooden crate stands between the drawing place and the far board.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch of paving beside the near board.")
            sheet (Entity "feature" "the drawing sheet" #("sheet" "paper")
                    "Tom's sheet of paper is large enough for a line and a turn.")
            counter (Entity "feature" "the wooden counter" #("counter")
                      "A small wooden piece for following a line.")
            far-mark (Entity "feature" "the far mark" #("far mark" "mark")
                       "A dark mark near the edge of the far board.")}
    :details {street.id "The paved walk on School Brae runs past the drawing place. A crate hides the far board from the near one."
              home.id "Tom's home stands on School Brae."
              pencil.id "Tom's green wooden pencil has a plain, soft finish and an oval shape."}
    :aliases {tom.id #("tom") mara.id #("mara") pencil.id #("pencil")}
    :fixtures [pencil.id near-board far-board crate patch sheet counter far-mark]
    :open-holders {near-board "on" far-board "on" crate "on" patch "on"}
    :answers {"where is toms pencil" pencil-place
              "where is the sheet" sheet-place
              "where is the counter" counter-place
              "what is on the drawing" drawing-state
              "what is beyond the crate" far-state
              "what is tom making" plan-state
              "what happened to the counter" counter-history}
    :village v))

(setv common
  #("follow tom to the drawing"
    "watch tom draw the turn"
    "test the view with mara"
    "circle the crate with mara"
    "show the hidden turn to tom"))

(setv walkthroughs
  {"map-end"
     (+ common
        #("choose the map with tom"
          "carry the map sheet with tom"
          "trace the map turn with tom"
          "test the dark route with mara"
          "finish the route map with tom"))
   "game-end"
     (+ common
        #("choose the turn game with tom"
          "carry the game sheet with tom"
          "set the game counter with mara"
          "draw the game return with tom"
          "finish the turn game with tom"))})

(setv optional-walkthroughs
  {"map-end"
     (+ common
        #("discuss the green pencil with tom"
          "recall the first line with mara"
          "discuss the crate view with mara"
          "recall the far mark with mara"
          "weigh the drawing ideas with tom"
          "recall the falling counter with tom"
          "choose the map with tom"
          "carry the map sheet with tom"
          "trace the map turn with tom"
          "test the dark route with mara"
          "finish the route map with tom"))
   "game-end"
     (+ common
        #("discuss the green pencil with tom"
          "recall the first line with mara"
          "discuss the crate view with mara"
          "recall the far mark with mara"
          "weigh the drawing ideas with tom"
          "recall the falling counter with tom"
          "choose the turn game with tom"
          "carry the game sheet with tom"
          "set the game counter with mara"
          "draw the game return with tom"
          "finish the turn game with tom"))})
