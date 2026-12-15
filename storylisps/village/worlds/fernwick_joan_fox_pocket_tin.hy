"Joan and Ava find a way back to an interrupted turn."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      tin (v.fact "joan-fox-pocket-tin")
      joan (v.fact "joan-fox")
      ava (v.fact "ava-watt")
      home (v.fact "fernwick-31-cress-lane")
      lane (v.fact "cress-lane"))

(assert (and (= (tin.attribute "base") "tin")
             (= (tin.attribute "shape") "oval")))
(assert (and (= (tin.one "owner") joan.id)
             (tin.allowed? "shift" joan.id)))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") lane.id)))
(assert (and (= (get joan.fields "pronouns") "she")
             (= (get ava.fields "pronouns") "she")
             (in ava.id (joan.targets "neighbor"))))
(assert (and (= (lane.attribute "access") "open")
             (in "fern-road" (lane.targets "joins"))))

(setv entry-room lane.id
      anchor-facts #("joan-fox-pocket-tin" "joan-fox" "ava-watt"
                     "fernwick-31-cress-lane" "cress-lane")
      board "fox-turn-board"
      flap "fox-turn-flap"
      side "fox-turn-side"
      start "fox-turn-start"
      near "fox-turn-near"
      middle "fox-turn-middle"
      far "fox-turn-far"
      groove "fox-turn-groove"
      white "fox-turn-white"
      dark "fox-turn-dark")

(defn pieces-state [w]
  (if (not (in "lift-flap" w.story))
    "The paper covers the board. Joan last saw her white stone at the middle mark and her tin beside it. Ava is not sure where the dark stone went."
    (+ (at-item w white) " " (at-item w dark) " " (at-item w tin.id))))

(defn turn-state [w]
  (cond
    (in "reset-dark" w.story)
      "Ava has moved the dark stone. It is Joan's turn; Joan may not yet have moved the tin to show it."
    (or (in "far-white" w.story) (in "reset-white" w.story))
      "Joan's move is complete. It is Ava's turn, whether or not Joan has shifted the tin yet."
    (in "reconstruct" w.story)
      "Joan's turn was interrupted. She has not made that move yet."
    True
      "They have not yet worked out whose turn was interrupted."))

(defn choice-state [w]
  (cond
    (in "choose-far" w.story)
      "Ava chose to let Joan play on from the middle mark."
    (in "choose-reset" w.story)
      "Ava chose to count a return to the start as Joan's move."
    (in "reconstruct" w.story)
      "Ava knows it was Joan's turn, but has not chosen how to resume."
    True
      "Ava has not chosen how to resume; first they need to settle whose turn it was."))

(defn dark-history [w]
  (cond
    (in "reset-dark" w.story)
      "Ava pressed the dark stone into the groove by mistake. You returned it to the near mark; later Ava slid it to the middle mark."
    (in "restore-dark" w.story)
      "Ava pressed the dark stone into the groove by mistake. You returned it to the near mark."
    (in "hear-ava" w.story)
      "Ava says she pressed through the paper, thinking it was her turn. The dark stone is still in the groove."
    (in "lift-flap" w.story)
      "The dark stone is in the groove. Ava has not yet explained the press."
    True
      "Something clicked under the paper, but the board is covered."))

(defn paper-state [w]
  (if (in "lift-flap" w.story)
    "You lifted the paper flap off the board and laid it on the side patch."
    "The paper flap covers the board and the pieces."))

(setv story-type
  (connected-story
    "Joan's Tin and the Crooked Turn"
    lane.id
    "A paper flap blows over a little game board on Cress Lane. Ava presses it down; something clicks underneath. ‘That was my move, wasn't it?’ she asks. Joan's hand stops above the paper. She brought her pocket tin out for their game, but neither woman can see the pieces now. The board rests on a low support beside the path, with room for you to help."
    "Take the cover off the game, work out whose turn was interrupted, and let Ava decide how play continues."
    {"far-end" #("middle-played" "Joan's white stone has reached the far mark. Ava has the next turn and a narrow gap to think about.")
     "reset-end" #("start-opened" "Joan's white stone is back at the start, but Ava has room to move and the game is going again.")}

    #((Beat "tin-story" "hear-tin-story" joan.id
       "Joan gives you a quick smile. ‘The little green tin is mine. I brought it out from my shelf for our game.’ Its round edge is easy for her to hold, and its plain face doesn't tell one player from the other. ‘That is why I put it beside the stone whose turn comes next. I shift it myself.’"
       "Joan explained how she uses her own tin."
       :pattern "ask ?thing about her tin")

      (Beat "lift-flap" "lift-game-flap" flap
       "You lift the paper by one corner and lay it on the side patch. The board comes into view: the white stone is at the middle mark, while the dark stone sits in a shallow groove beside the near mark. Joan's small green tin is on the board. Ava bends close. ‘I didn't mean to push anything into that groove.’"
       "The paper is off the board; the pieces are visible."
       :reveal #(#(flap side))
       :pattern "lift ?thing clear")

      (Beat "trace-groove" "trace-game-groove" groove
       "You trace the shallow groove with a finger. It runs down the slope from the near mark, and a thin dark streak joins the mark to the stone. The mark itself is still clear. Joan leans in without touching either piece. ‘A press through the paper could have sent it that way,’ she says. Ava tries the slope with her fingertip and nods."
       "The streak connects the near mark and the groove."
       :after #("lift-flap")
       :pattern "trace the ?thing with a finger")

      (Beat "hear-ava" "hear-ava-press" ava.id
       "Ava tucks a hand into her pocket. ‘I thought it was my turn. When the paper came down, I pressed where I thought my stone was. I wanted to hold it in place.’ She looks at the groove and gives a small laugh. ‘Instead I sent it away from the mark. I couldn't see that through the paper.’"
       "Ava admitted that she pressed the dark stone through the paper."
       :after #("lift-flap")
       :pattern "ask ?thing about the press")

      (Beat "restore-dark" "restore-dark-stone" ava.id
       "Ava points to the near mark. ‘That's where my stone was before I pressed it.’ With her agreement, you slide the dark stone up out of the groove and back onto the mark. It leaves a faint line in the dust. Ava keeps her hand clear. ‘Thanks. That wasn't a game move; I was trying to stop it moving.’"
       "You returned Ava's dark stone from the groove to the near mark."
       :after #("trace-groove" "hear-ava")
       :reveal #(#(dark near))
       :pattern "guide the dark stone back with ?thing")

      (Beat "hear-signal" "hear-joan-signal" joan.id
       "Joan taps the board beside the tin, not the tin itself. ‘Ava moved to the near mark. Then I set my tin beside my white stone, at the middle mark. That meant my turn was next.’ She pauses. ‘I had reached for the white stone when the paper blew over us. I didn't get to slide it.’"
       "Joan recalled placing the tin beside her stone after Ava's move."
       :after #("lift-flap")
       :pattern "ask ?thing about the signal")

      (Beat "reconstruct" "reconstruct-game-turn" ava.id
       "You point from the near mark to the groove, then to Joan's tin beside the white stone. Ava follows your finger. ‘I moved to the near mark before the paper came down. Joan set the tin beside hers. So it was Joan's turn, not mine.’ Joan relaxes her hand. Ava studies the two stones. ‘Then I get to say how we start again.’"
       "Ava recognized that Joan's turn was interrupted."
       :after #("restore-dark" "hear-signal")
       :pattern "work out the turn with ?thing")

      (Beat "choose-far" "choose-middle-play" ava.id
       "Ava looks along the marks. ‘Joan can play from the middle. She won that place before the paper fell.’ Joan looks pleased, though she points out the narrow far end of the board. Ava grins. ‘I can think about that on my turn.’ The stones and tin stay where they are; Joan has not made her move yet."
       "Ava chose for Joan to play from the middle."
       :after #("reconstruct") :group "resume-choice"
       :pattern "ask ?thing to keep the middle")

      (Beat "far-white" "slide-white-forward" joan.id
       "Joan points to the far mark. You slide her white stone there, along the line she shows you. It passes the middle mark and stops just short of the board's edge. ‘I was going to try that before the paper came down,’ she says. From the near mark, Ava can see how little room remains beside the white stone."
       "You moved Joan's white stone from the middle to the far mark."
       :after #("choose-far")
       :reveal #(#(white far))
       :pattern "slide the white stone forward with ?thing")

      (Beat "far-tin" "signal-ava-far" joan.id
       "Joan picks up her tin and sets it beside Ava's dark stone at the near mark. The tin makes a soft tap on the board. ‘Your turn,’ she says. Ava looks from the tin to the far end, then folds her arms and takes a little more time. Joan leaves the tin where Ava can see it."
       "Joan moved her tin beside Ava's stone."
       :after #("far-white")
       :reveal #(#(tin.id near))
       :pattern "ask ?thing to signal ava")

      (Beat "far-gap" "test-far-gap" ava.id
       "Ava lays two fingers along the far end without touching either stone. ‘There's room to reach the middle, but getting past Joan later will be tight.’ She lifts her fingers again. Joan smiles. ‘You wanted me to keep my place.’ Ava smiles back. ‘I did. I didn't say it would make my next move easy.’"
       "Ava tested the narrow space without moving a stone."
       :after #("far-tin")
       :pattern "test the far gap with ?thing")

      (Beat "far-end" "finish-far-game" ava.id
       "Ava pulls a face at the narrow end, then laughs. ‘I'm not moving just yet. I want to find an angle.’ Joan rests her hands in her lap and watches the board with her. The white stone remains at the far mark, the dark one at the near mark, and the green tin waits beside Ava's stone."
       "Ava kept her next move for a little later."
       :after #("far-gap")
       :pattern "leave the far move with ?thing")

      (Beat "choose-reset" "choose-start-play" ava.id
       "Ava points back to the start. ‘What if Joan slides her stone all the way back and we count that as her move? Then it's my turn.’ Joan raises an eyebrow. ‘That's worse for me.’ ‘It is,’ says Ava, ‘but look at the space it leaves us.’ Joan agrees to try. Neither stone moves during their choice."
       "Ava chose to count a return to the start as Joan's move."
       :after #("reconstruct") :group "resume-choice"
       :pattern "ask ?thing to choose the start")

      (Beat "reset-white" "slide-white-back" joan.id
       "At Joan's invitation, you slide the white stone back from the middle mark to the start. It travels farther than either woman expected, leaving the middle of the board open. Joan watches it stop. ‘I've given up my place,’ she says, ‘but now I can see the whole line.’ Ava bends to look from the near mark."
       "You moved Joan's white stone from the middle back to the start."
       :after #("choose-reset")
       :reveal #(#(white start))
       :pattern "slide the white stone back with ?thing")

      (Beat "reset-dark" "slide-dark-middle" ava.id
       "Ava slides her dark stone from the near mark to the middle. Nothing is in its way. ‘There,’ she says softly. ‘I can move without trying to pass your stone at the narrow end.’ Joan nods at the open line between the pieces. Ava takes her hand away, leaving the dark stone on the middle mark."
       "Ava moved her dark stone from the near mark to the middle."
       :after #("reset-white")
       :reveal #(#(dark middle))
       :pattern "invite ?thing to slide the dark stone")

      (Beat "reset-tin" "signal-joan-start" joan.id
       "Joan lifts her tin and places it beside her white stone at the start. ‘Mine again,’ she says. The green tin sits just outside the line the stone will follow. Ava points to the clear middle of the board, then notices her own stone there and changes her finger's path. Joan gives her a quick, warm smile."
       "Joan moved her tin beside her white stone."
       :after #("reset-dark")
       :reveal #(#(tin.id start))
       :pattern "ask ?thing to signal her turn")

      (Beat "reset-end" "finish-start-game" joan.id
       "Joan studies the long line ahead of her white stone. ‘I have farther to go now,’ she says. ‘But Ava had a clear move, and I can choose my angle before the stones meet.’ She leaves the white stone at the start for now. The dark stone rests at the middle, and her tin is beside her own piece."
       "Joan kept her next move for a little later."
       :after #("reset-tin")
       :pattern "leave the start move with ?thing")

      (Beat "ava-wish" "hear-ava-wish" ava.id
       "Ava rests an elbow on her knee. ‘I like a game where I can see what I'm choosing,’ she says. ‘A quick move is fun, but not if I send a stone somewhere I didn't mean to.’ She looks at the paper on the side patch. ‘That click sounded much better than the move looked when we uncovered it.’"
       "Ava explained why seeing the line matters to her."
       :after #("lift-flap")
       :pattern "ask ?thing what makes a good game")

      (Beat "paper-edge" "feel-paper-edge" flap
       "You feel the folded edge of the paper. It is thin enough to lift in a small breeze, with one heavier fold that can press on a stone. Ava remembers putting her hand over that fold. ‘I thought I was holding everything still,’ she says. Joan looks at the paper as she thinks, but leaves it on the side patch."
       "You felt the fold that carried Ava's press."
       :after #("lift-flap")
       :pattern "feel the edge of ?thing")

      (Beat "joan-rules" "hear-joan-rules" joan.id
       "‘We take turns sliding one stone along the marks,’ Joan says. ‘The tin is only a signal. It doesn't make a move for either of us.’ She holds a finger over the board to show the direction, then draws it back. ‘If we agree to count a return as a move, it takes a turn just like a slide forward.’"
       "Joan explained the turn signal and the agreed return."
       :after #("reconstruct")
       :pattern "ask ?thing how the turns work")

      (Beat "compare-tracks" "compare-game-tracks" ava.id
       "You show Ava the faint track between the near mark and the groove. She compares it with the straight line of marks on the board. ‘That first track was my hand pressing through paper,’ she says. ‘It wasn't the line I meant to follow.’ She doesn't touch a stone while you look, and she doesn't mistake the old track for a new move."
       "Ava separated the accidental track from a game move."
       :after #("reconstruct")
       :pattern "compare the tracks with ?thing"))

    :rooms [lane.id home.id]
    :closed [home.id]
    :cast {joan.id lane.id ava.id lane.id}
    :props {tin.id middle
            board lane.id flap board side lane.id
            start board near board middle board far board groove board
            white middle dark groove}
    :local
      {board (Entity "feature" "game board" #("board")
               "A small board with a line of marks and a shallow groove beside it.")
       flap (Entity "feature" "paper flap" #("flap" "paper")
              "A thin piece of folded paper, light enough for a breeze to lift.")
       side (Entity "feature" "side patch" #("patch")
              "A clear patch beside the game board.")
       start (Entity "feature" "start mark" #("start")
               "The first mark on the game board.")
       near (Entity "feature" "near mark" #("near")
              "A mark near the start, beside a shallow groove.")
       middle (Entity "feature" "middle mark" #("middle")
                "A mark halfway along the line on the game board.")
       far (Entity "feature" "far mark" #("far")
             "A mark at the narrow end of the game board.")
       groove (Entity "feature" "shallow groove" #("groove")
                "A shallow groove running down from the near mark.")
       white (Entity "feature" "white stone" #("white")
               "Joan's small white game stone.")
       dark (Entity "feature" "dark stone" #("dark")
              "A small dark game stone used by Ava.")}
    :details {tin.id "Joan's small oval green tin has a plain face and a round edge."}
    :aliases {joan.id #("joan") ava.id #("ava") tin.id #("tin" "pocket tin")}
    :fixtures [tin.id board flap side start near middle far groove white dark]
    :open-holders {board "on" side "on" start "on" near "on"
                   middle "on" far "on" groove "in"}
    :holder-covers {board flap}
    :answers {"where are the game pieces" pieces-state
              "whose turn is it" turn-state
              "what did ava choose" choice-state
              "what happened to the dark stone" dark-history
              "where is the paper" paper-state
              "where is joans tin"
                (fn [w]
                  (if (in "lift-flap" w.story)
                    (at-item w tin.id)
                    "The paper covers Joan's tin. She last saw it beside the white stone."))}
    :village v))

(setv opening-commands
  #("ask joan about her tin"
    "where are the game pieces"
    "lift paper flap clear"
    "where are the game pieces"))

(setv common
  (+ opening-commands
     #("trace the groove with a finger"
       "ask ava about the press"
       "where are the game pieces"
       "guide the dark stone back with ava"
       "where are the game pieces"
       "ask joan about the signal"
       "work out the turn with ava")))

(setv far-route
  #("ask ava to keep the middle"
    "where are the game pieces"
    "slide the white stone forward with joan"
    "where are the game pieces"
    "ask joan to signal ava"
    "where are the game pieces"
    "test the far gap with ava"
    "leave the far move with ava"))

(setv reset-route
  #("ask ava to choose the start"
    "where are the game pieces"
    "slide the white stone back with joan"
    "where are the game pieces"
    "invite ava to slide the dark stone"
    "where are the game pieces"
    "ask joan to signal her turn"
    "where are the game pieces"
    "leave the start move with joan"))

(setv walkthroughs
  {"far-end" (+ common far-route)
   "reset-end" (+ common reset-route)})

(setv longer-common
  (+ common
     #("ask ava what makes a good game"
       "feel the edge of paper flap"
       "ask joan how the turns work"
       "compare the tracks with ava"
       "whose turn is it"
       "what did ava choose")))

(setv optional-walkthroughs
  {"far-end" (+ longer-common far-route)
   "reset-end" (+ longer-common reset-route)})
