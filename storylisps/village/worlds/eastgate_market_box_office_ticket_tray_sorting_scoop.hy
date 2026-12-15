"A crossed line outside the Market Box Office becomes a route or a game."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      scoop (v.fact "market-box-office-ticket-tray-sorting-scoop")
      office (v.fact "market-box-office")
      ticket-tray (v.fact "market-box-office-ticket-tray")
      street (v.fact "market-walk")
      jem (v.fact "jem-nash")
      bina (v.fact "bina-gray"))

(assert (and (= (scoop.attribute "base") "wood")
             (= (scoop.attribute "shape") "oval")
             (= (scoop.attribute "loan") "ask")))
(assert (and (= (scoop.one "owner") office.id)
             (= (scoop.one "kept-at") ticket-tray.id)
             (scoop.allowed? "shift" jem.id)))
(assert (and (= (get office.fields "access") "staff")
             (= (get ticket-tray.fields "setting") "inside")
             (= (get ticket-tray.fields "access") "staff")))
(assert (and (= (street.attribute "access") "open")
             (= (office.one "street") street.id)
             (= (ticket-tray.one "street") street.id)))
(assert (and (= (get jem.fields "pronouns") "they")
             (= (get bina.fields "pronouns") "she")
             (in bina.id (jem.targets "neighbor"))))

(setv entry-room street.id
      anchor-facts #("market-box-office-ticket-tray-sorting-scoop"
                     "market-box-office" "market-box-office-ticket-tray"
                     "market-walk" "jem-nash" "bina-gray")
      mat "crossed-line-mat"
      board "crossed-line-board"
      game-tray "crossed-line-game-tray"
      patch "crossed-line-patch"
      sheet "crossed-line-sheet"
      counter "crossed-line-counter"
      scrap "crossed-line-scrap")

(defn scoop-place [w]
  (at-item w scoop.id))

(defn drawing-place [w]
  (at-item w sheet))

(defn counter-place [w]
  (at-item w counter))

(defn paper-state [w]
  (cond
    (in "cut-game" w.story)
      "Bina cut the sheet for the game. The cut went through the list on its back; the small piece is separate."
    (in "hang-map" w.story)
      "The sheet is still whole. Bina has added arrows and placed it on the board."
    (in "choose-game" w.story)
      "Bina has agreed to make the game, but the sheet is still whole."
    (in "choose-map" w.story)
      "Bina has agreed to make a map, but has not moved or marked the sheet yet."
    True
      "The sheet is whole. Bina's pencil line crosses itself, and there is writing on the back."))

(defn route-state [w]
  (cond
    (in "sort-counter" w.story)
      "Jem followed the crossed line and came back toward the start. Later, Bina moved the counter into the scoop."
    (in "follow-line" w.story)
      "Jem followed the crossed line and came back toward the start. The counter was left on the patch."
    True
      "Jem has not followed the line yet."))

(defn plan-state [w]
  (cond
    (in "game-end" w.story)
      "The game is ready on the game tray, with its counter on the sheet."
    (in "game-counter" w.story)
      "The counter is on the game sheet. Jem and Bina have not finished their game yet."
    (in "cut-game" w.story)
      "Bina has made the game sheet, but the counter has not been placed on it yet."
    (in "choose-game" w.story)
      "Bina chose the game. The drawing has not been cut yet."
    (in "map-end" w.story)
      "The map is on the board with its counter at the bend."
    (in "map-counter" w.story)
      "The counter is on the map. Jem and Bina have not finished with the scoop yet."
    (in "hang-map" w.story)
      "The map is on the board, but the counter has not been placed on it yet."
    (in "choose-map" w.story)
      "Bina chose the map. The drawing is still on the mat."
    True
      "Bina and Jem have not chosen what to make from the drawing."))

(setv story-type
  (connected-story
    "Bina's Line Comes Back"
    street.id
    "A pencil line on Bina's drawing crosses itself just outside the Market Box Office. Jem puts a finger on the crossing and follows it back to the beginning. ‘That can't be the way,’ they say. Bina looks at the sheet, then at the bend in Market Walk. A small wooden counter waits beside her drawing."
    "Find out where the crossed line goes, then make a useful map or a game from it."
    {"map-end" #("map-on-board" "The whole sheet stays on the board as a map.")
     "game-end" #("game-on-tray" "The cut sheet stays on the game tray.")}
    #(
      (Beat "read-line" "read-line" bina.id
        "Bina holds down one corner of the sheet against the mat. ‘I wanted to show the bend from the box office,’ she says. ‘The line was meant to go out, not come back.’ She gives you the corner and points to a place where two pencil lines meet. Jem sets the little counter at the start, ready to try the route."
        "Bina showed where her route crosses itself."
        :pattern "read the drawing with ?thing")

      (Beat "follow-line" "follow-line" jem.id
        "You point at the line, and Jem follows it with the counter. At the crossing they take the line that looks most like a straight line. It curls back toward the start. ‘I thought I was going on,’ they say, setting the counter on the patch beside the mat. Bina leans close. ‘Oh. I joined the wrong ends.’"
        "Jem followed the wrong line and left the counter on the patch."
        :after #("read-line")
        :reveal #(#(counter patch))
        :pattern "follow the line with ?thing")

      (Beat "trace-crossing" "trace-crossing" bina.id
        "Bina traces the two lines without touching the paper. One was meant to show the way out; the other was her first try, which she forgot to rub away. ‘I can use that crossing,’ she says. Jem wants people to see which way leads on. Bina likes the turn back and wonders whether it could be played."
        "Bina found the first line beneath her new route."
        :after #("follow-line")
        :pattern "trace the crossing with ?thing")

      (Beat "fetch-scoop" "fetch-scoop" jem.id
        "Jem goes into the box office and comes back with the Ticket Tray sorting scoop. The little oval scoop is green and its round edge is smooth in their hand. ‘I use this for sorting,’ they say. ‘Let's use it to hold the counter while we decide. I'll take care of it.’ The visitor stays outside with Bina."
        "Jem fetched the office scoop and holds it."
        :after #("trace-crossing")
        :reveal #(#(scoop.id jem.id))
        :pattern "invite ?thing to fetch the scoop")

      (Beat "set-scoop" "set-scoop" jem.id
        "Jem sets the scoop on the mat beside the drawing, with its open side up. Its pale wood shows at the round edge. Bina taps the air above it. ‘One counter in there, one choice to make,’ she says. Jem smiles. ‘And no need to send it rolling across the street while we talk.’"
        "Jem set the scoop on the mat."
        :after #("fetch-scoop")
        :reveal #(#(scoop.id mat))
        :pattern "ask ?thing to set the scoop")

      (Beat "sort-counter" "sort-counter" bina.id
        "You point out the counter on the patch. Bina lifts it and sets it in the scoop, where it rests against the curved edge. ‘That turn surprised me,’ she says. ‘We could keep it as a game, or mark the way through for someone who wants a map.’ Jem looks from the scoop to the sheet and waits for your thought."
        "Bina moved the counter from the patch into the scoop."
        :after #("set-scoop")
        :reveal #(#(counter scoop.id))
        :pattern "sort the counter with ?thing")

      (Beat "choose-map" "choose-map" bina.id
        "You suggest keeping the whole drawing as a map. Bina holds her pencil over the crossing. ‘An arrow on each side, then,’ she says. Jem likes that a person can see the way on without having to try both lines. The sheet is still on the mat, and the counter remains in the scoop while Bina plans her marks."
        "Bina chose a map; neither the sheet nor the counter has moved."
        :after #("sort-counter") :group "drawing-choice"
        :pattern "choose a map with ?thing")

      (Beat "hang-map" "hang-map" bina.id
        "Bina adds two clear arrows to the sheet. You steady the board while she lifts the whole drawing from the mat and places it there. The wrong line is still visible, but the arrows carry the eye past the crossing and toward the bend. ‘Now it tells you where to go,’ Jem says. The writing on the back remains uncut."
        "Bina marked the route and placed the whole sheet on the board."
        :after #("choose-map")
        :reveal #(#(sheet board))
        :pattern "raise the map with ?thing")

      (Beat "map-counter" "map-counter" bina.id
        "You point to the bend on the map. Bina takes the counter from the scoop and sets it there on the sheet. Jem follows the new arrows with a finger, stopping beside the counter instead of returning to the start. ‘That's the turn I wanted,’ they say. Bina leaves the counter where a visitor can see it."
        "Bina placed the counter at the bend on the map."
        :after #("hang-map")
        :reveal #(#(counter sheet))
        :pattern "mark the bend with ?thing")

      (Beat "return-scoop" "return-scoop" jem.id
        "Jem lifts the empty scoop from the mat. ‘It can go back to its shelf now,’ they say. They take it into the Ticket Tray and return outside without it. Bina stays by the board. The counter remains on the map, and the sheet is whole; the scoop is no longer among the things on the mat."
        "Jem returned the scoop to the Ticket Tray."
        :after #("map-counter")
        :reveal #(#(scoop.id ticket-tray.id))
        :pattern "return the scoop with ?thing")

      (Beat "map-end" "map-end" bina.id
        "Bina stands back from the board. ‘I nearly rubbed the whole thing out,’ she says. Jem follows the arrows once more, this time with their eyes. The counter marks the bend, and the old line can still be seen under the new marks. Bina leaves the whole sheet on the board for someone else to read."
        "Bina left the whole drawing as a map."
        :after #("return-scoop")
        :pattern "leave the map with ?thing")

      (Beat "choose-game" "choose-game" bina.id
        "You suggest keeping the turn back as part of a game. Bina grins. ‘A player has to find the way through without coming home too soon.’ Jem would rather have a clear map, but they want to try it. Bina plans a smaller sheet for the game tray. For now the drawing and the counter stay where they are."
        "Bina chose a game; neither the sheet nor the counter has moved."
        :after #("sort-counter") :group "drawing-choice"
        :pattern "choose a game with ?thing")

      (Beat "cut-game" "cut-game" bina.id
        "Bina cuts along the edge of the drawing and puts the smaller sheet on the game tray. A strip falls onto the mat. When she turns it over, half of a list is on the strip and half is on the sheet. ‘Oh, that was my list for later,’ she says. ‘I forgot it was on the back.’"
        "Bina made the game sheet and accidentally cut her list in two."
        :after #("choose-game")
        :reveal #(#(sheet game-tray) #(scrap mat))
        :pattern "shape the game with ?thing")

      (Beat "game-counter" "game-counter" bina.id
        "Bina lifts the counter out of the scoop and places it at the start on the game sheet. You trace a possible move in the air, and she follows it with her finger. ‘You can take either line at the crossing,’ she says. Jem watches the counter. They want to see whether the turn back is as easy to miss in a game."
        "Bina placed the counter at the start of the game."
        :after #("cut-game")
        :reveal #(#(counter sheet))
        :pattern "start the game with ?thing")

      (Beat "hold-scoop" "hold-scoop" jem.id
        "Jem picks up the empty scoop from the mat and holds it. ‘I'll return this when we go in,’ they say. Bina places the strip beside the game tray, with the writing facing up, so she can read the two parts of her list later. The scoop is in Jem's hand; the counter is still on the game sheet."
        "Jem picked up the scoop and will return it later."
        :after #("game-counter")
        :reveal #(#(scoop.id jem.id))
        :pattern "ask ?thing to hold the scoop")

      (Beat "game-end" "game-end" bina.id
        "Bina invites Jem to have the first turn. They study the crossing, then point to a line rather than moving the counter yet. ‘I remember where that one took me,’ they say. Bina laughs. The game stays on its tray, ready to play; the cut strip of her list remains on the mat."
        "Bina left the game ready for Jem's first turn."
        :after #("hold-scoop")
        :pattern "leave the game with ?thing")

      (Beat "jem-memory" "jem-memory" jem.id
        "‘I saw two lines meet and thought the one that looked more like a straight line must go on,’ Jem says. They make a small turn with one finger in the air. ‘It brought me back instead. I didn't notice until I was nearly at the start.’ Bina says the crossing looked clear to her only because she remembered drawing it."
        "Jem described the line they followed earlier."
        :after #("follow-line")
        :pattern "ask ?thing about the first turn")

      (Beat "bina-lines" "bina-lines" bina.id
        "Bina holds her pencil above the mat, making two small arcs in the air. ‘The first line was too short, so I tried again. I didn't see that my second line met it.’ She smiles at Jem. ‘You followed what was there, not what I had in my head.’ Jem says that makes the surprise rather better."
        "Bina explained how the crossing was made."
        :after #("trace-crossing")
        :pattern "ask ?thing about the crossing")

      (Beat "jem-tool" "jem-tool" jem.id
        "Jem says the scoop belongs to the box office and is usually kept at the Ticket Tray. ‘It's light, and the edge is round. I use it to sort, not to draw.’ They show the size of the scoop with their hands. ‘I was happy to bring it out for this, and I'll see that it gets back.’"
        "Jem explained the scoop's ordinary use and where it belongs."
        :after #("fetch-scoop")
        :pattern "ask ?thing about sorting")

      (Beat "bina-writing" "bina-writing" bina.id
        "Bina remembers turning the sheet over before she began the drawing. ‘There was a list on the back,’ she says. ‘I used the other side because it was clear.’ She tries to remember every word she wrote. ‘I know I wanted apples. I can't be sure what came after them without reading it again.’"
        "Bina recalled the list on the back of the drawing."
        :after #("trace-crossing")
        :pattern "ask ?thing about the other side")

      (Beat "jem-counter" "jem-counter" jem.id
        "Jem remembers the little counter against the scoop's curved edge. ‘It didn't roll out when Bina set it there,’ they say. ‘That gave us a place to keep it while we looked at the lines.’ Bina says a counter can stand for a person on a map or a player in a game, though it cannot choose a turn itself."
        "Jem described how the scoop held the counter earlier."
        :after #("sort-counter")
        :pattern "ask ?thing about the counter")
    )
    :rooms [street.id office.id ticket-tray.id]
    :closed [office.id ticket-tray.id]
    :cast {jem.id street.id bina.id street.id}
    :props {scoop.id ticket-tray.id
            mat street.id board street.id game-tray street.id patch street.id
            sheet mat counter mat scrap None}
    :local {mat (Entity "feature" "the drawing mat" #("mat")
                    "A small mat beside the public path.")
            board (Entity "feature" "the map board" #("board")
                    "A board with room for a sheet of paper.")
            game-tray (Entity "feature" "the game tray" #("game tray")
                    "A shallow tray for a small paper game.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the mat.")
            sheet (Entity "feature" "Bina's drawing" #("drawing" "sheet")
                    "A sheet with pencil lines on one side and writing on the other.")
            counter (Entity "feature" "the wooden counter" #("counter")
                    "A small wooden counter, made to stand on a line.")
            scrap (Entity "feature" "the paper strip" #("strip")
                    "A strip of paper with writing on one side.")}
    :fixtures [scoop.id mat board game-tray patch sheet counter scrap]
    :open-holders {mat "on" board "on" game-tray "on" patch "on"
                   sheet "on" scoop.id "in"}
    :aliases {jem.id #("jem") bina.id #("bina") scoop.id #("scoop")}
    :answers {"where is the scoop" scoop-place
              "where is the drawing" drawing-place
              "where is the counter" counter-place
              "what happened to the paper" paper-state
              "where did the line go" route-state
              "what are they making" plan-state}
    :village v))

(setv q "where is the drawing"
      common #("read the drawing with bina"
               q
               "follow the line with jem"
               q
               "trace the crossing with bina"
               q
               "invite jem to fetch the scoop"
               q
               "ask jem to set the scoop"
               q
               "sort the counter with bina"
               q)
      map-route #("choose a map with bina"
                  q
                  "raise the map with bina"
                  q
                  "mark the bend with bina"
                  q
                  "return the scoop with jem"
                  q)
      game-route #("choose a game with bina"
                   q
                   "shape the game with bina"
                   q
                   "start the game with bina"
                   q
                   "ask jem to hold the scoop"
                   q)
      late-talk #("ask jem about the first turn"
                  "ask bina about the crossing"
                  "ask jem about sorting"
                  "ask bina about the other side"
                  "ask jem about the counter"))

(setv walkthroughs
  {"map-end" (+ common map-route #("leave the map with bina"))
   "game-end" (+ common game-route #("leave the game with bina"))}
  optional-walkthroughs
  {"game-end" (+ common game-route late-talk #("leave the game with bina"))})
