"An interrupted game on Rose Bend, and a brush with a different job."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "primrose-bun-brush")
      tari (v.fact "tari-day")
      will (v.fact "will-day")
      bun (v.fact "primrose-bun")
      home (v.fact "primrose-27-rose-bend")
      street (v.fact "rose-bend")
      road (v.fact "primrose-road")
      tari-pronouns (get tari.fields "pronouns")
      will-pronouns (get will.fields "pronouns")
      bun-pronouns (get bun.fields "pronouns"))

(assert (and (= (brush.one "owner") tari.id)
             (= (brush.one "used-with") bun.id)))
(assert (and (= (brush.attribute "base") "wood")
             (brush.allowed? "shift" tari.id)))
(assert (and (= tari-pronouns "he") (= will-pronouns "he")
             (= bun-pronouns "it")))
(assert (= (get home.fields "access") "family"))
(assert (and (in road.id (street.targets "joins"))
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("primrose-bun-brush" "tari-day" "will-day"
                     "primrose-bun" "primrose-27-rose-bend"
                     "rose-bend" "primrose-road")
      board "bun-turn-board"
      start-mark "bun-turn-start"
      near-mark "bun-turn-near"
      line-mark "bun-turn-line"
      score-place "bun-turn-score"
      tray "bun-turn-tray"
      counter "bun-turn-counter"
      bead "bun-turn-bead")

(defn brush-place [w]
  (at-item w brush.id))

(defn counter-place [w]
  (at-item w counter))

(defn turn-answer [w]
  (cond
    (in "reconstruct" w.story)
      "Tari's turn was interrupted before his roll. Will made the roll before it."
    (and (in "will-memory" w.story) (in "tari-memory" w.story))
      "Will remembers his own last roll, and Tari remembers being called away before rolling. They haven't put those memories together yet."
    (in "will-memory" w.story)
      "Will remembers making the last roll, but the next turn hasn't been settled."
    True
      "Will first thought it was his turn. The interrupted turn hasn't been settled."))

(defn prediction-answer [w]
  (cond
    (in "test-roll" w.story)
      "You predicted that the counter would reach the line. On that roll it stopped at the near mark instead."
    (in "predict" w.story)
      "You predicted that the counter would reach the line. The roll hasn't happened yet."
    True
      "You haven't made a prediction about the roll."))

(defn choice-answer [w]
  (cond
    (in "reset-roll" w.story)
      "Will chose another roll. The counter has reached the line."
    (in "reset-counter" w.story)
      "Will chose another roll. The counter is back at the start, ready for it."
    (in "choose-reset" w.story)
      "Will chose another roll. The first roll still stands at the near mark until the counter is moved."
    (in "mark-score" w.story)
      "Will chose to count the short roll. He has placed the bead on the score place."
    (in "choose-count" w.story)
      "Will chose to count the short roll. He hasn't placed the score bead yet."
    (in "test-roll" w.story)
      "Will hasn't decided whether to count the short roll or offer another."
    True
      "Will hasn't been asked to decide how the turn will continue."))

(defn score-answer [w]
  (cond
    (in "mark-score" w.story)
      "The score bead is on the score place for the short roll."
    (in "choose-reset" w.story)
      "Will chose another roll; he hasn't placed the score bead."
    True
      "Will hasn't placed the score bead."))

(setv story-type
  (connected-story
    "Bun's Brush and the Short Roll"
    street.id
    "A wooden counter gives a little knock against a chalk mark on Rose Bend. Tari catches the board before it tips. Will says, ‘That's my turn next.’ Tari has Bun's cream brush in one hand and looks less sure. Their game stopped when Tari went to see to the cat. The brush has come outside with him, but Bun is inside. Will wants to get the game moving; Tari wants to know whose roll they stopped."
    "Work out the interrupted turn, predict a roll, and let Will decide how the game continues."
    {"count-end" #("short-roll-counts"
                    "The bead stays on the score place and the counter stays at the near mark.")
     "reset-end" #("another-roll"
                    "The counter stays at the line after the new roll.")}

    #((Beat "opening-talk" "hear-stopped-game" tari.id
        "Tari steadies the little board with his free hand. ‘We were rolling this counter to the line,’ he says. ‘I went in for Bun's brush and came back with it, and now Will thinks he should roll.’ Will nods, already leaning over the board. Tari smiles at him. ‘You may be right. But I had a turn coming, didn't I?’"
        "Tari wants to recover the interrupted turn."
        :pattern "ask ?thing about the stopped game")

      (Beat "set-brush" "settle-bun-brush" tari.id
        "Tari lays Bun's brush on the small tray beside the board. Its cream wood makes a soft tap. ‘There. I can hold the board now,’ he says. ‘I brought it from its hook because I meant to brush Bun later.’ He turns the tray so it doesn't press against the game. Will draws his hands back and gives Tari room."
        "Tari moved Bun's brush from his hand to the tray."
        :after #("opening-talk")
        :reveal #(#(brush.id tray))
        :pattern "ask ?thing to set the brush aside")

      (Beat "read-trace" "read-chalk-trace" will.id
        "You and Will look at the two little chalk marks beside the start. One is round; the other has a short line through it. ‘We made a mark after each roll,’ Will says. ‘Mine has the line. I can make one even with my left hand while I'm holding the counter with the other.’ The lined mark is the last one in the row."
        "The last chalk mark is Will's."
        :after #("set-brush")
        :pattern "read the chalk marks with ?thing")

      (Beat "will-memory" "recover-will-memory" will.id
        "Will puts a finger beside the lined mark, without rubbing it out. ‘I remember that one. My counter went so slowly I thought it had stopped, and then it gave one last little roll.’ He laughs. ‘I made the mark after that. I was thinking about the next roll just now, not the one I'd already had.’"
        "Will remembers making the last roll."
        :after #("read-trace")
        :pattern "ask ?thing about his last roll")

      (Beat "tari-memory" "recover-tari-memory" tari.id
        "Tari points to the start end of the board. ‘I had the counter there. Then I heard Bun at the door and went in to see what it wanted. I hadn't sent the counter down the board.’ He rubs a chalk spot from his thumb. ‘I remembered holding it, but for a moment I thought that meant I'd rolled it.’"
        "Tari remembers being interrupted before his roll."
        :after #("will-memory")
        :pattern "ask ?thing what he remembers")

      (Beat "reconstruct" "join-turn-clues" will.id
        "Will follows the marks with his finger, then looks at Tari. ‘My mark came after my roll. You had the counter next, but you went inside before you rolled it. So it was your turn that stopped.’ Tari gives a quick nod. ‘I didn't lose a roll after all.’ Will grins. ‘And I nearly gave myself two.’"
        "They establish that Tari's turn was interrupted."
        :after #("tari-memory")
        :pattern "piece the turn together with ?thing")

      (Beat "predict" "predict-long-roll" will.id
        "You say the counter will reach the far line on Tari's roll. Will looks along the board, one eye nearly shut. ‘It might. The board looks level from here.’ Tari rests a hand on the edge. ‘I'll keep it steady, and you can give the counter its start for me.’ Will doesn't move the counter while he waits for your test."
        "You predicted that the counter would reach the line."
        :after #("reconstruct")
        :pattern "predict the counter reaches the line with ?thing")

      (Beat "test-roll" "send-test-counter" tari.id
        "Tari holds the board steady while you send the counter from the start. It rolls with a dry wooden rattle, slows, and stops at the near mark, well short of the line. Will bends to see it. ‘Oh! I thought it would keep going too.’ Tari laughs. ‘That's my roll, then. Will, you decide what we do with it.’"
        "The predicted long roll stopped at the near mark."
        :after #("predict")
        :reveal #(#(counter near-mark))
        :pattern "roll the counter for ?thing")

      (Beat "choose-count" "choose-short-score" will.id
        "Will studies the counter without touching it. ‘Let's count the short roll,’ he says. ‘You got the turn you were waiting for, even if the counter didn't get far.’ Tari accepts that with a little bow. Will has a score bead in his pocket; he hasn't placed it yet. The counter remains at the near mark."
        "Will chose to count the short roll."
        :after #("test-roll")
        :group "resume-choice"
        :pattern "count the short roll with ?thing")

      (Beat "mark-score" "place-short-score" will.id
        "Will brings the small bead from his pocket and places it on the score place at the side of the board. It makes a faint click. ‘One for the short roll,’ he says. Tari leans down to check that it won't roll away, then lets go of the board. The bead stays in its little hollow, and the counter stays at the near mark."
        "Will placed the score bead for the short roll."
        :after #("choose-count")
        :reveal #(#(bead score-place))
        :pattern "mark the short score with ?thing")

      (Beat "read-score" "compare-short-score" tari.id
        "Tari looks from the bead to the counter. ‘I can see what happened without making the counter move again,’ he says. ‘The bead says we counted it; the counter shows how far it got.’ Will tips his head. ‘You can try to beat that on your next turn.’ Tari's quick smile returns. ‘I'll try a little harder.’"
        "Tari read the bead and the short roll together."
        :after #("mark-score")
        :pattern "compare the bead and counter with ?thing")

      (Beat "count-end" "leave-counted-roll" will.id
        "Will stands back from the board. ‘Next time it's mine, and this time I'm sure,’ he says. Tari points at the lined chalk mark and then at the short roll. ‘We have enough to remember it now.’ The breeze passes over the chalk without lifting the bead. Will leaves the counter where it stopped, ready for the game to continue later."
        "The counted short roll remains visible."
        :after #("read-score")
        :pattern "leave the counted roll with ?thing")

      (Beat "choose-reset" "choose-fresh-roll" will.id
        "Will shakes his head at the near mark. ‘We both thought it would go farther, and you rolled for Tari while he held the board. I'd like him to have a fresh try with his own hand.’ Tari looks surprised, then agrees. The counter is still at the near mark; Will has chosen another roll, not moved it."
        "Will offered Tari another roll."
        :after #("test-roll")
        :group "resume-choice"
        :pattern "offer another roll with ?thing")

      (Beat "reset-counter" "return-game-counter" tari.id
        "Tari slides the counter back along the board to the start. It makes a thin sound against the wood. ‘This time I'll send it,’ he says. Will puts both hands on the board's edges to hold it steady. Tari lets the counter rest at the start for a moment, with his finger just behind it, before making the new roll."
        "Tari returned the counter to the start."
        :after #("choose-reset")
        :reveal #(#(counter start-mark))
        :pattern "return the counter to the start with ?thing")

      (Beat "reset-roll" "send-fresh-counter" will.id
        "Will holds the board while Tari gives the counter a firmer push. It rolls past the near mark, turns once more, and reaches the far line. Tari lifts both hands. ‘There! I thought I could do it.’ Will laughs. ‘You were right about your own hand. I was wrong about the first roll.’ The counter stays at the line."
        "Tari's new roll reached the line."
        :after #("reset-counter")
        :reveal #(#(counter line-mark))
        :pattern "watch the fresh roll with ?thing")

      (Beat "reset-end" "leave-fresh-roll" tari.id
        "Tari takes his hand away from the board. ‘Keep it there a moment,’ he says. ‘I want to see that line beside it.’ Will lets go of the edges, and the counter remains at the far mark. He reaches for a bit of chalk but doesn't make another mark yet. ‘My turn next,’ he says, this time with a smile."
        "The fresh roll remains at the line."
        :after #("reset-roll")
        :pattern "leave the fresh roll with ?thing")

      (Beat "brush-detail" "discuss-brush-care" tari.id
        "Tari turns his palm over as if holding the brush again. ‘It's Bun's brush, though I'm the one who keeps it,’ he says. ‘The wood fits my hand, and I wipe it after use. I brought it out by mistake when I came back to the game. I don't want to use it as a piece on the board.’"
        "Tari described his brush and its use."
        :after #("set-brush")
        :pattern "ask ?thing about the brush")

      (Beat "game-detail" "discuss-game-marks" will.id
        "Will points along the chalk row. ‘A round mark is Tari's, and a line through a mark is mine. We put them down after our rolls, not before.’ He holds up his left hand, its finger white at the tip. ‘I make the line the same way each time. It isn't a very special game, but I like seeing the marks grow.’"
        "Will explained how the chalk marks are made."
        :after #("read-trace")
        :pattern "ask ?thing about the chalk")

      (Beat "bun-detail" "discuss-bun-call" tari.id
        "‘Bun has a good way of making itself heard,’ Tari says. ‘I went in because I heard it at the door. I meant to see what it wanted and bring its brush out for later, but the game went straight out of my head.’ He smiles at the board. ‘A cat and a counter can both ask for attention, it seems.’"
        "Tari explained why he went inside."
        :after #("tari-memory")
        :pattern "ask ?thing about buns call")

      (Beat "board-detail" "feel-board-seam" tari.id
        "You run a finger along the side of the board with Tari. A small seam crosses the wood near the middle. ‘I can feel it, but I don't know whether it changes a roll,’ he says. Will bends to feel the same place. ‘I'd been looking at the line, not the board.’ Neither man moves the counter while you look."
        "You found a seam without claiming what it does."
        :after #("read-trace")
        :pattern "feel the board with ?thing")

      (Beat "will-detail" "discuss-will-mistake" will.id
        "Will rubs a little chalk between his fingers. ‘I was ready for a turn, so I decided it must be mine. That's a fine way to give myself an extra roll.’ He smiles at Tari. ‘I'm glad you stopped me. I like to win, but I like knowing how we got there more.’ Tari answers, ‘I like having my turn.’"
        "Will admitted why he nearly took an extra turn."
        :after #("reconstruct")
        :pattern "ask ?thing about his mistake"))

    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {tari.id street.id will.id street.id}
    :props {brush.id tari.id
            board street.id
            tray street.id
            start-mark board
            near-mark board
            line-mark board
            score-place board
            counter start-mark
            bead will.id}
    :local {board (Entity "feature" "the game board" #("board")
                    "A small wooden board with chalk marks and a line.")
            tray (Entity "feature" "the brush tray" #("tray")
                   "A small tray beside the game board.")
            start-mark (Entity "feature" "the start mark" #("start")
                         "The marked starting place on the board.")
            near-mark (Entity "feature" "the near mark" #("near mark")
                        "A chalk mark partway along the board.")
            line-mark (Entity "feature" "the far line" #("line" "far line")
                        "A chalk line near the far end of the board.")
            score-place (Entity "feature" "the score place" #("score place")
                          "A little hollow at the side of the board.")
            counter (Entity "item" "the wooden counter" #("counter")
                      "A small round wooden counter for the game.")
            bead (Entity "item" "the score bead" #("bead" "score bead")
                   "A small bead for marking a score.")}
    :fixtures [brush.id board tray start-mark near-mark line-mark score-place counter bead]
    :open-holders {board "on" tray "on" start-mark "on" near-mark "on"
                   line-mark "on" score-place "on"}
    :aliases {tari.id #("tari") will.id #("will") brush.id #("brush" "buns brush")}
    :details {brush.id "Bun's brush is a cream, oval wooden comb with a firm grip."
              tari.id "Tari has a quick smile and a bright voice."
              will.id "Will speaks in a lively voice and often moves his left hand as he talks."
              street.id "The paved street curves past the Days' home. A small game board stands outside."
              home.id "The Days' home has blue trim and a wide window."}
    :answers {"where is buns brush" brush-place
              "where is the counter" counter-place
              "whose turn was interrupted" turn-answer
              "what did i predict" prediction-answer
              "what did will choose" choice-answer
              "where is the score bead" (fn [w] (at-item w bead))
              "what is the score" score-answer}
    :village v))

(setv common
  #("ask tari about the stopped game"
    "where is buns brush"
    "where is the counter"
    "ask tari to set the brush aside"
    "where is buns brush"
    "read the chalk marks with will"
    "ask will about his last roll"
    "ask tari what he remembers"
    "piece the turn together with will"
    "whose turn was interrupted"
    "predict the counter reaches the line with will"
    "what did i predict"
    "where is the counter"
    "roll the counter for tari"
    "where is the counter"
    "what did i predict"
    "what did will choose"))

(setv walkthroughs
  {"count-end"
   (+ common
      #("count the short roll with will"
        "what did will choose"
        "where is the score bead"
        "mark the short score with will"
        "where is the score bead"
        "where is the counter"
        "compare the bead and counter with tari"
        "leave the counted roll with will"))
   "reset-end"
   (+ common
      #("offer another roll with will"
        "what did will choose"
        "where is the counter"
        "return the counter to the start with tari"
        "where is the counter"
        "what did will choose"
        "watch the fresh roll with will"
        "where is the counter"
        "what did will choose"
        "leave the fresh roll with tari"))})

(setv optional-walkthroughs
  {"count-end"
   #("ask tari about the stopped game"
     "where is buns brush"
     "ask tari to set the brush aside"
     "where is buns brush"
     "ask tari about the brush"
     "read the chalk marks with will"
     "ask will about the chalk"
     "feel the board with tari"
     "ask will about his last roll"
     "ask tari what he remembers"
     "ask tari about buns call"
     "piece the turn together with will"
     "ask will about his mistake"
     "predict the counter reaches the line with will"
     "where is the counter"
     "roll the counter for tari"
     "where is the counter"
     "count the short roll with will"
     "mark the short score with will"
     "where is the score bead"
     "compare the bead and counter with tari"
     "leave the counted roll with will")})
