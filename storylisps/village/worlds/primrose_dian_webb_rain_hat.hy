"An arrow, a hat, and a turn that goes nowhere."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      hat (v.fact "dian-webb-rain-hat")
      dian (v.fact "dian-webb")
      zo (v.fact "zo-webb")
      home (v.fact "primrose-25-violet-row")
      street (v.fact "violet-row")
      bend (v.fact "rose-bend")
      board "hat-turn-board"
      sheet "hat-turn-sheet"
      chalk "hat-turn-chalk"
      square "hat-turn-square"
      counter "hat-turn-counter"
      stone "hat-turn-stone")

(assert (= (hat.one "owner") dian.id))
(assert (and (= (hat.attribute "base") "nylon")
             (= (hat.attribute "hue") "red")
             (hat.allowed? "shift" dian.id)))
(assert (and (= (get dian.fields "pronouns") "she")
             (= (get zo.fields "pronouns") "they")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (in bend.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("dian-webb-rain-hat" "dian-webb" "zo-webb"
                     "primrose-25-violet-row" "violet-row" "rose-bend"))

(defn hat-place [w]
  (at-item w hat.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn chalk-place [w]
  (at-item w chalk))

(defn hedge-answer [w]
  (cond
    (in "try-turn" w.story)
    "Dian tried the drawn turn on Violet Row. It led to the hedge, not to Rose Bend."
    (in "trace-arrow" w.story)
    "The arrow points toward a turn, but nobody has tried that turn yet."
    True
    "The arrow has not been tested against the street."))

(defn sheet-answer [w]
  (cond
    (in "correct-sheet" w.story)
    "Zo added a second line to the sheet, leaving the first, mistaken turn visible."
    (in "trace-arrow" w.story)
    "The sheet has Zo's arrow and a line that was meant to show the bend."
    True
    "Zo's sheet has an arrow pointing toward Dian's hat."))

(defn plan-answer [w]
  (cond
    (in "game-end" w.story)
    "The game is ready: the hat is the red landmark and the counter has reached the chalk square."
    (in "try-game" w.story)
    "The counter has reached the chalk square. Dian has not yet given the game its last turn."
    (in "draw-game" w.story)
    "The chalk course is drawn and the counter is on the board."
    (in "choose-game" w.story)
    "Zo chose a game. The hat has not yet been set back on the board for it."
    (in "map-end" w.story)
    "Zo's corrected map is on the stone at Rose Bend."
    (in "mark-map" w.story)
    "The corrected map has a chalk mark at Rose Bend; Zo has not yet finished with it."
    (in "lay-map" w.story)
    "The sheet is on the stone at Rose Bend, ready for a chalk mark."
    (in "send-map" w.story)
    "Zo took the sheet and chalk to Rose Bend."
    (in "choose-map" w.story)
    "Dian chose a map. Zo has not yet taken the sheet to Rose Bend."
    (in "weigh-plans" w.story)
    "Dian and Zo have offered a map or a game, but neither has been chosen."
    True
    "Nobody has chosen what to make from the drawing."))

(setv story-type
  (connected-story
    "Zo's Hat Turn"
    street.id
    "On Violet Row, Zo points at a sheet on a little drawing board. Its arrow ends under Dian's red rain hat. ‘A map all the way to your hat,’ they say. Dian follows it with one finger, then looks toward the real bend. ‘Does that turn go where you think it does?’ Zo's smile begins to change."
    "Test Zo's turn, then make either a game or a corrected map."
    {"game-end" #("hat-game" "The red hat stays on the board, and the counter rests at the end of the chalk course.")
     "map-end" #("bend-map" "The corrected sheet rests on the stone at Rose Bend. Dian has her hat.")}
    #(
      (Beat "notice-joke" "notice-joke" zo.id
        "Zo presses a hand over their mouth, but a laugh gets out. ‘I said I'd draw Dian a route, and I did. It goes straight to her hat.’ Dian's quick smile appears. ‘A very useful journey,’ she says quietly. Then she bends over the line before the arrow. ‘Wait. Did you mean this to be Violet Row?’"
        "Zo's joke led Dian to notice the drawn street."
        :pattern "point out the joke to ?thing")

      (Beat "lift-hat" "lift-hat" dian.id
        "Dian lifts her small red hat from the board and holds it by the round edge. The rest of Zo's line is easy to see now. It curves toward an arrow, with a little mark for the bend. ‘I nearly followed that without looking,’ she says. Zo leans close to the sheet, still with a smile but less certain."
        "Dian lifted her hat and exposed the rest of the drawing."
        :after #("notice-joke")
        :reveal #(#(hat.id dian.id))
        :pattern "lift the hat with ?thing")

      (Beat "trace-arrow" "trace-arrow" zo.id
        "Zo traces the pencil line with a finger. ‘This bit is our street. That bit is the way to Rose Bend. I put the hat at the end because it looked like a big red stop.’ Dian follows the finger, not the arrow. ‘Let's try the turn on the pavement before we call it a route,’ she says."
        "Zo explained what the line was meant to show."
        :after #("lift-hat")
        :pattern "trace the arrow with ?thing")

      (Beat "try-turn" "try-turn" dian.id
        "You and Dian try the direction Zo drew. Dian makes a short chalk line on a clear square of paving, then follows it with her boot. She stops at the hedge. ‘That's not Rose Bend,’ she says. Zo's mouth falls open. Dian sets the chalk on the square; the little line points straight at the leaves."
        "The first turning led to the hedge."
        :after #("trace-arrow")
        :reveal #(#(chalk square))
        :pattern "try the drawn turn with ?thing")

      (Beat "compare-turn" "compare-turn" zo.id
        "Zo crouches beside the chalk line and looks from it to the sheet. ‘I turned the paper around when I drew the bend,’ they say. ‘I thought the arrow was right because it reached the hat.’ Dian stands by the hedge, her hat in hand. Zo points back toward the joining street, then laughs once at the mistake."
        "Zo found why the drawn turn was wrong."
        :after #("try-turn")
        :pattern "compare the turning with ?thing")

      (Beat "find-bend" "find-bend" zo.id
        "You stand beside Zo and follow Violet Row with your eyes. Rose Bend joins it, but not through the hedge. Zo points out the joining street, then puts a finger on the wrong turn on the sheet. ‘We can keep that line,’ they say. ‘It shows where I went wrong. A second line could show the way out.’"
        "Zo identified the joining street and proposed a second line."
        :after #("compare-turn")
        :pattern "find the real bend with ?thing")

      (Beat "weigh-plans" "weigh-plans" dian.id
        "Dian considers the sheet and the chalk. ‘We could make a map and take it to the bend to see if it works,’ she says. Zo has another idea: a game in which the wrong turn sends a counter to the hedge before it finds the hat. Dian smiles. ‘You choose. The things can stay where they are until then.’"
        "Dian and Zo offered a map or a game."
        :after #("find-bend")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-game" "choose-game" zo.id
        "‘The game,’ Zo says when you choose it. They hold a finger over the wrong turn, happy that it can stay. ‘First the counter goes to the hedge. Then it has to find the red hat.’ Dian looks at the hat she is holding and agrees to use it as the landmark. She has not put it down yet."
        "Zo chose the game; Dian still has the hat."
        :after #("weigh-plans")
        :group "turn-choice"
        :pattern "choose the game with ?thing")

      (Beat "set-hat" "set-hat" dian.id
        "Dian sets her hat back on the drawing board beside the sheet. Its plain red top makes a bright end for Zo's course. She turns the round edge toward the chalk square, then takes her hand away. ‘There,’ she says. ‘Now the hat can wait for the counter.’ Zo tests a little turn with one finger in the air."
        "Dian placed her hat on the board as the game landmark."
        :after #("choose-game")
        :reveal #(#(hat.id board))
        :pattern "set the hat for the game with ?thing")

      (Beat "draw-game" "draw-game" square
        "You use the chalk on the square to draw a short course: a line to the hedge, a turn back, and a line toward the board. Zo sets a small counter on the board at the start. ‘The wrong way gets a turn too,’ they say. Dian watches the chalk dust settle on the dark paving."
        "The visitor drew the course; Zo placed a counter on the board."
        :after #("set-hat")
        :reveal #(#(counter board))
        :pattern "draw the game course on ?thing")

      (Beat "try-game" "try-game" zo.id
        "Zo moves the counter from the board along the chalk course. At the hedge they stop it with a finger. ‘Oh no. Leaves for lunch.’ They bring it back along the second line and set it on the chalk square. Dian points toward the red hat. ‘One more turn would get it home,’ she says, and Zo nods."
        "Zo moved the game counter to the chalk square."
        :after #("draw-game")
        :reveal #(#(counter square))
        :pattern "try the game course with ?thing")

      (Beat "game-end" "game-end" dian.id
        "Dian gives the counter an imaginary last turn with her finger, stopping just short of touching it. ‘It can wait there for the next player,’ she says. Zo gives a bow to the hat on the board. ‘You make a very good village.’ The real hat stays where Dian placed it, and the chalk line still goes to the hedge."
        "The game is ready for another player."
        :after #("try-game")
        :pattern "finish the hat game with ?thing")

      (Beat "choose-map" "choose-map" dian.id
        "Dian nods when you choose the map. ‘Let's make it show the bend as it is.’ Zo looks at the first line and starts to rub it out, but Dian stops them with a word. ‘Leave it. We can see the difference if the new line goes beside it.’ The sheet remains on the board while Zo considers where to draw."
        "Dian chose a corrected map; the sheet remains on the board."
        :after #("weigh-plans")
        :group "turn-choice"
        :pattern "choose the map with ?thing")

      (Beat "correct-sheet" "correct-sheet" zo.id
        "Zo draws a second pencil line on the sheet. It starts beside the first, then turns toward the joining street instead of the hedge. They leave a little space between the lines. ‘This one is the way I meant,’ they say. You follow it with a finger. Dian holds her hat while she watches the two lines part."
        "Zo added a second line toward Rose Bend."
        :after #("choose-map")
        :pattern "correct the drawing with ?thing")

      (Beat "send-map" "send-map" zo.id
        "Zo picks up the sheet from the board and the chalk from the paving. ‘I'll meet you at Rose Bend. We can see whether my new line reaches it.’ They walk toward the joining street with both things in hand. Dian stays on Violet Row with her hat. The drawing board and the first chalk line remain behind."
        "Zo took the sheet and chalk to Rose Bend."
        :after #("correct-sheet")
        :reveal #(#(sheet zo.id) #(chalk zo.id) #(zo.id bend.id))
        :pattern "send the map ahead with ?thing")

      (Beat "lay-map" "lay-map" zo.id
        "At Rose Bend, Zo sets the sheet and chalk on a flat stone beside the pavement. A little breeze lifts one corner, so they smooth it with a hand. ‘This is the place I wanted the line to reach,’ they say. From here you can look back toward Violet Row and compare the joining streets with the drawing."
        "Zo placed the sheet and chalk on the stone."
        :after #("send-map")
        :reveal #(#(sheet stone) #(chalk stone))
        :pattern "lay out the map with ?thing")

      (Beat "mark-map" "mark-map" stone
        "You take the chalk from the stone and make a small mark at the end of Zo's new line. The joining street is in front of you; the hedge is back along Violet Row. Zo puts a finger beside the chalk mark. ‘That's the bend, then. Not the hat and not the hedge.’ You set the chalk beside the sheet again."
        "The visitor marked Rose Bend on the corrected sheet."
        :after #("lay-map")
        :pattern "mark the bend on ?thing")

      (Beat "map-end" "map-end" zo.id
        "Zo follows the corrected line from its beginning to your chalk mark. This time they do not turn the sheet around. ‘I can show Dian where the first turn went wrong,’ they say. For now they leave the sheet open on the stone, with the chalk beside it. The old line and the new one are both visible."
        "Zo left the corrected map open at Rose Bend."
        :after #("mark-map")
        :pattern "finish the bend map with ?thing")

      (Beat "hat-detail" "hat-detail" dian.id
        "Dian describes her hat with a small smile. ‘It's light, and the edge is easy to hold when the wind gets up.’ The red nylon is plain; the arrow belongs to Zo's paper, not to the hat. ‘I brought it out with me,’ she says. ‘I didn't expect it to become the end of a journey.’"
        "Dian described her own rain hat."
        :after #("lift-hat")
        :pattern "ask ?thing about the red hat")

      (Beat "joke-detail" "joke-detail" zo.id
        "‘I wanted Dian to think I'd made a very long route,’ Zo says. ‘Then she'd find it ended at the hat beside her.’ They make a long, winding motion in the air and smile. ‘I didn't tell her the first line was a real route. That part was supposed to look right all by itself.’"
        "Zo explained the joke."
        :after #("notice-joke")
        :pattern "ask ?thing about the joke")

      (Beat "hedge-detail" "hedge-detail" dian.id
        "Dian remembers following the chalk direction toward the leaves. ‘I was ready to believe the drawing because I knew where I wanted to go,’ she says. ‘My boot got there before my eyes did.’ She gives you a quick smile. ‘The hedge was a useful answer, even if it wasn't the one Zo meant to draw.’"
        "Dian described her mistaken turn."
        :after #("compare-turn")
        :pattern "ask ?thing about the hedge")

      (Beat "lines-detail" "lines-detail" zo.id
        "Zo holds two fingers apart. ‘One line can tell you what I drew first. The other can tell you what I meant. If I make a game, the first line can be the funny part instead.’ They bring their fingers together again. ‘I like knowing which is which. Otherwise I might send Dian into the leaves twice.’"
        "Zo explained why the two lines matter."
        :after #("compare-turn")
        :pattern "ask ?thing about the lines")
     )
    :rooms [street.id bend.id home.id]
    :closed [home.id]
    :cast {dian.id street.id zo.id street.id}
    :props {hat.id board
            board street.id
            sheet board
            chalk board
            square street.id
            counter None
            stone bend.id}
    :local {board (Entity "feature" "drawing board" #("board")
                    "A small board with a flat top.")
            sheet (Entity "feature" "drawing sheet" #("sheet" "drawing")
                    "A sheet with pencil lines on it.")
            chalk (Entity "feature" "piece of chalk" #("chalk")
                    "A short piece of white chalk.")
            square (Entity "feature" "chalk square" #("square")
                    "A clear square of paving beside the path.")
            counter (Entity "feature" "game counter" #("counter")
                    "A small counter for Zo's game.")
            stone (Entity "feature" "flat stone" #("stone")
                    "A flat stone beside the pavement at Rose Bend.")}
    :fixtures [hat.id board sheet chalk square counter stone]
    :open-holders {board "on" square "on" stone "on"}
    :aliases {dian.id #("dian") zo.id #("zo") hat.id #("hat" "rain hat")}
    :answers {"where is dians hat" hat-place
              "where is the drawing sheet" sheet-place
              "where is the chalk" chalk-place
              "what happened at the hedge" hedge-answer
              "what is on the sheet" sheet-answer
              "what are they making" plan-answer}
    :village v))

(setv common
  #("point out the joke to zo"
    "lift the hat with dian"
    "trace the arrow with zo"
    "try the drawn turn with dian"
    "compare the turning with zo"
    "find the real bend with zo"
    "weigh the two ideas with dian")
  game-route
  #("choose the game with zo"
    "set the hat for the game with dian"
    "draw the game course on square"
    "try the game course with zo"
    "finish the hat game with dian")
  map-route
  #("choose the map with dian"
    "correct the drawing with zo"
    "send the map ahead with zo"
    "go to rose bend"
    "lay out the map with zo"
    "mark the bend on stone"
    "finish the bend map with zo")
  extra
  #("ask dian about the red hat"
    "ask zo about the joke"
    "ask dian about the hedge"
    "ask zo about the lines"))

(setv walkthroughs
  {"game-end" (+ common game-route)
   "map-end" (+ common map-route)}
  optional-walkthroughs
  {"game-end" (+ common extra game-route)
   "map-end" (+ common extra map-route)})
