"A gust interrupts a small game outside Cross Piece Cafe."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tray (v.fact "cross-piece-cafe-kit-tray")
      cafe (v.fact "cross-piece-cafe")
      road (v.fact "cross-piece")
      deniz (v.fact "deniz-lowe")
      oded (v.fact "oded-lowe"))

(assert (and (= (get deniz.fields "pronouns") "they")
             (= (get oded.fields "pronouns") "he")))
(assert (= (tray.one "owner") cafe.id))
(assert (tray.allowed? "shift" deniz.id))
(assert (= (tray.attribute "base") "wood"))
(assert (and (= (cafe.one "street") road.id)
             (in "long-paddock" (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("cross-piece-cafe-kit-tray" "cross-piece-cafe"
                     "cross-piece" "deniz-lowe" "oded-lowe")
      ledge "turn-gust-ledge"
      board "turn-gust-board"
      card "turn-gust-card"
      blue-start "turn-gust-blue-start"
      blue-next "turn-gust-blue-next"
      red-start "turn-gust-red-start"
      red-next "turn-gust-red-next"
      blue "turn-gust-blue-counter"
      red "turn-gust-red-counter")

(defn turn-answer [w]
  (cond
    (in "advance-blue" w.story)
      "Oded chose to finish his interrupted turn. Blue has moved one space."
    (in "reset-red" w.story)
      "Oded chose to start the round again. Red has gone back; blue has not moved."
    (in "choose-advance" w.story)
      "Oded chose to finish his interrupted turn, but blue has not moved yet."
    (in "choose-reset" w.story)
      "Oded chose to start the round again, but red has not moved back yet."
    (in "change-mind" w.story)
      "Deniz now agrees that Oded's turn was interrupted. Oded has not chosen how to resume."
    (in "match-card" w.story)
      "The card and the counters show that red had moved, while blue was still at its starting space."
    True
      "Deniz thought Oded had finished, but the interrupted turn has not yet been worked out."))

(defn deniz-answer [w]
  (cond
    (in "change-mind" w.story)
      "Deniz first thought Oded had finished. The card and Oded's account changed their mind."
    (in "match-card" w.story)
      "Deniz thought Oded had finished. They have seen the card, but have not yet said what they think of it."
    True
      "Deniz thought Oded had finished before the card blew away."))

(defn card-answer [w] (at-item w card))
(defn tray-answer [w] (at-item w tray.id))
(defn board-answer [w] (at-item w board))
(defn blue-answer [w] (at-item w blue))
(defn red-answer [w] (at-item w red))

(setv story-type
  (connected-story
    "The Turn That Blew Away"
    road.id
    "A card skips across the paving outside Cross Piece Cafe. Oded catches at it and misses. On a small board beside him, a blue counter and a red counter stand on different spaces. ‘You had your turn,’ Deniz says. ‘I was just going to,’ Oded says. The card settles near your feet."
    "Help Deniz and Oded work out whose turn was interrupted, then let Oded decide how to resume."
    {"advance-end" #("turn-finished" "The blue counter rests one space ahead, and red stays where it was.")
     "reset-end" #("round-reset" "Both counters rest at their starting spaces for a fresh round.")}
    #(
      (Beat "ask-oded" "hear-oded" oded.id
        "Oded watches the card instead of reaching past you. ‘Blue is mine. I was going to move it when the card went.’ He puts one finger beside the board, not on a counter. ‘Deniz says I did move. I don't want to take two turns, but I don't want to miss mine either.’"
        "Oded says his blue turn was interrupted."
        :pattern "hear ?thing about the turn")

      (Beat "ask-deniz" "hear-deniz" deniz.id
        "Deniz folds their arms and looks at the board. ‘I saw his hand go over blue. I thought he put it down again after moving it.’ They give Oded a quick smile. ‘I may have looked away when the card went. Let's find out before either of us moves anything else.’"
        "Deniz explains why they thought the turn was complete."
        :after #("ask-oded") :pattern "hear ?thing about the game")

      (Beat "rescue-card" "rescue-card" card
        "You lift the card from the paving and lay it on the board. Its corner is bent, but the writing is clear: blue starts at the circle; red has already moved to the square. Oded holds the board steady with one hand. Deniz leans close enough to read without covering the counters."
        "The visitor returned the reminder card to the board."
        :after #("ask-deniz") :reveal #(#(card board))
        :pattern "return ?thing to the board")

      (Beat "match-card" "match-card" board
        "You point from the card to the spaces. Blue is still on its circle; red is on its square. Deniz touches the edge of the board. ‘I saw a hand, not the counter moving.’ A breeze lifts the card's bent corner again, and Oded catches it before it can slide off."
        "The card matches the counters before blue's move."
        :after #("rescue-card") :pattern "match ?thing to the card")

      (Beat "confirm-oded" "confirm-oded" oded.id
        "‘I reached for blue,’ Oded says, ‘then the card went. I tried to catch it instead.’ He shows the movement with an empty hand, stopping short of the counter. Deniz follows his hand this time. ‘That was the bit I missed,’ they say. Oded lets his hand rest in his lap."
        "Oded shows how he reached for the card instead."
        :after #("match-card") :pattern "ask ?thing to show the interruption")

      (Beat "change-mind" "change-mind" deniz.id
        "Deniz looks from the card to Oded. ‘I was wrong. Your hand went over blue, but blue stayed on its circle. It was still your turn.’ Oded's shoulders come down. ‘Good,’ he says quietly. ‘I thought I had to keep up the argument forever.’ Deniz laughs. ‘Not forever. I needed to look again.’"
        "Deniz changes their mind about the interrupted turn."
        :after #("confirm-oded") :pattern "ask ?thing what they think now")

      (Beat "bring-tray" "bring-tray" deniz.id
        "The card lifts once more. Deniz says, ‘The cafe has a small tray. I can bring it out for the game.’ They return with the gray wooden tray and set it on the ledge beside the board. Its round edge leaves room for the board; the card is still lying where you placed it."
        "Deniz shifts the cafe tray to the ledge."
        :after #("change-mind") :reveal #(#(tray.id ledge))
        :pattern "ask ?thing to bring the tray")

      (Beat "settle-board" "settle-board" board
        "You lift the board onto the tray, keeping it level. The card and both counters travel with it; neither counter changes space. The tray's edge stands a little higher than the board. Oded presses the card flat and lets go. This time the corner rises, then settles back without getting away."
        "The visitor places the board on the tray."
        :after #("bring-tray") :reveal #(#(board tray.id))
        :pattern "settle ?thing on the tray")

      (Beat "ask-card" "hear-card" oded.id
        "Oded points to the writing on the card. ‘We made that to remember where we started. The red bit means Deniz had already played before I reached for blue.’ He smiles at the bent corner. ‘It doesn't say where the counters have to stay. It's just a note about that round.’"
        "Oded explains the reminder card."
        :after #("rescue-card") :pattern "ask ?thing about the card")

      (Beat "ask-tray" "hear-tray" deniz.id
        "Deniz runs a finger along the tray's round edge. ‘It's the cafe's, not mine. I brought it out because that card kept trying to leave us.’ The gray face is plain, and the wood smells slightly warm. ‘There's enough room for the board without covering the spaces,’ they say."
        "Deniz explains why they brought the tray."
        :after #("bring-tray") :pattern "ask ?thing about the tray")

      (Beat "choose-advance" "choose-advance" oded.id
        "You suggest that Oded could finish the turn he was about to take. He studies the two blue spaces. ‘Yes. I still want to see where this round goes.’ Deniz waits, their hand beside the tray. Oded points to the next blue space, but leaves the counter on its circle for you to move."
        "Oded chooses to finish his turn; blue has not moved."
        :after #("settle-board") :group "resume-choice"
        :pattern "suggest finishing the turn to ?thing")

      (Beat "advance-blue" "advance-blue" blue
        "At Oded's nod, you slide the blue counter from its circle to the next space. It makes a soft sound against the board. Red stays on its square. Oded bends low to see both counters. ‘That's the move I meant,’ he says, and moves his finger away from the blue space."
        "The visitor moves blue one space."
        :after #("choose-advance") :reveal #(#(blue blue-next))
        :pattern "slide ?thing ahead")

      (Beat "show-advance" "show-advance" deniz.id
        "You show Deniz where blue has come to rest. They look at red as well. ‘Then it's my turn next,’ they say, but keep their hand off the board. Oded grins. ‘You can think about it first.’ Deniz tips their head, studying the spaces instead of reaching straight for red."
        "Deniz sees the completed blue move."
        :after #("advance-blue") :pattern "show the blue move to ?thing")

      (Beat "advance-end" "finish-advance" oded.id
        "Oded leans back and watches Deniz study the board. ‘I thought the round was lost when the card went,’ he says. ‘Now I want to see your move.’ A breeze moves the card on the tray. Deniz puts a fingertip on its corner, then looks back at the red counter."
        "Oded is ready for Deniz to play next."
        :after #("show-advance") :pattern "leave the next turn to ?thing")

      (Beat "choose-reset" "choose-reset" oded.id
        "You suggest starting the round again instead. Oded looks at red on its square and blue on its circle. ‘Yes. I want a fresh start, now we know what happened.’ Deniz nods. Oded points to red's starting circle. He has chosen a reset, but neither counter has moved yet."
        "Oded chooses a fresh round; red has not moved."
        :after #("settle-board") :group "resume-choice"
        :pattern "suggest a fresh round to ?thing")

      (Beat "reset-red" "reset-red" red
        "At Oded's nod, you slide the red counter back from its square to its circle. Blue stays on its own circle. The two counters now stand at the beginning of the board. Deniz watches the red counter settle. ‘All right,’ they say. ‘This time I'll watch the counter, not just the hand.’"
        "The visitor returns red to its starting space."
        :after #("choose-reset") :reveal #(#(red red-start))
        :pattern "slide ?thing home")

      (Beat "show-reset" "show-reset" deniz.id
        "You show Deniz the two counters on their circles. They point to the card. ‘That was for the round we stopped. Shall we turn it over?’ Oded shakes his head. ‘Leave it. I can remember this is a new round.’ Deniz takes their hand away from the card and waits."
        "Deniz sees the reset and leaves the card as it is."
        :after #("reset-red") :pattern "show the fresh start to ?thing")

      (Beat "reset-end" "finish-reset" oded.id
        "Oded puts his hands on either side of the tray and looks at Deniz. ‘You go first this time,’ he says. Deniz smiles and considers the red counter, still on its circle. The card's corner lifts in the breeze, but stays on the board. Oded watches Deniz's hand approach the tray."
        "Oded invites Deniz to begin the fresh round."
        :after #("show-reset") :pattern "leave the first turn to ?thing")
      )
    :rooms [road.id cafe.id]
    :closed [cafe.id]
    :cast {deniz.id road.id oded.id road.id}
    :props {tray.id cafe.id
            ledge road.id
            board ledge
            card road.id
            blue-start board
            blue-next board
            red-start board
            red-next board
            blue blue-start
            red red-next}
    :local {
      ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low, flat ledge beside the public path.")
      board (Entity "feature" "the game board" #("board")
                    "A small board with blue and red spaces.")
      card (Entity "feature" "the reminder card" #("card")
                   "A card with a bent corner and writing about the start of a round.")
      blue-start (Entity "feature" "the blue circle" #("blue circle")
                         "The starting space for the blue counter.")
      blue-next (Entity "feature" "the next blue space" #("blue space")
                        "The blue space after the starting circle.")
      red-start (Entity "feature" "the red circle" #("red circle")
                        "The starting space for the red counter.")
      red-next (Entity "feature" "the red square" #("red square")
                       "The red space after the starting circle.")
      blue (Entity "feature" "the blue counter" #("blue counter")
                   "Oded's small blue game counter.")
      red (Entity "feature" "the red counter" #("red counter")
                  "Deniz's small red game counter.")}
    :fixtures [tray.id ledge board card blue-start blue-next red-start red-next blue red]
    :open-holders {ledge "on" tray.id "on" board "on"
                   blue-start "on" blue-next "on" red-start "on" red-next "on"}
    :aliases {deniz.id #("deniz") oded.id #("oded") tray.id #("tray")}
    :answers {"whose turn was interrupted" turn-answer
              "what did deniz think" deniz-answer
              "where is the reminder card" card-answer
              "where is the tray" tray-answer
              "where is the board" board-answer
              "where is the blue counter" blue-answer
              "where is the red counter" red-answer}
    :village v))

(setv common
  #("hear oded about the turn"
    "hear deniz about the game"
    "return card to the board"
    "match board to the card"
    "ask oded to show the interruption"
    "ask deniz what they think now"
    "ask deniz to bring the tray"
    "settle board on the tray"))

(setv walkthroughs
  {"advance-end"
    (+ common #("suggest finishing the turn to oded"
                "slide blue counter ahead"
                "show the blue move to deniz"
                "leave the next turn to oded"))
   "reset-end"
    (+ common #("suggest a fresh round to oded"
                "slide red counter home"
                "show the fresh start to deniz"
                "leave the first turn to oded"))})

(setv optional-walkthroughs
  {"advance-end"
    (+ common #("ask oded about the card"
                "ask deniz about the tray"
                "suggest finishing the turn to oded"
                "slide blue counter ahead"
                "show the blue move to deniz"
                "leave the next turn to oded"))
   "reset-end"
    (+ common #("ask deniz about the tray"
                "suggest a fresh round to oded"
                "slide red counter home"
                "ask oded about the card"
                "show the fresh start to deniz"
                "leave the first turn to oded"))})
