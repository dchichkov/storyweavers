"An outside show made from a fold and Lena's pencil."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "lena-vega-pencil")
      lena (v.fact "lena-vega")
      santi (v.fact "santi-vega")
      huw (v.fact "huw-lang")
      home (v.fact "hazelcross-21-hazel-crescent")
      bindery (v.fact "clock-lane-bookbindery")
      street (v.fact "hazel-crescent")
      sheet "vega-fold-sheet"
      board "vega-fold-board"
      rest "vega-fold-rest"
      stage "vega-fold-stage"
      stand "vega-fold-turning-stand")

(assert (= (pencil.one "owner") lena.id))
(assert (and (= (pencil.attribute "base") "wood")
             (pencil.allowed? "shift" lena.id)))
(assert (and (= (get lena.fields "pronouns") "she")
             (= (get santi.fields "pronouns") "he")
             (= (get huw.fields "pronouns") "he")))
(assert (and (= (get home.fields "access") "family")
             (= (get bindery.fields "access") "staff")))
(assert (and (= (street.attribute "access") "open")
             (in bindery.id (street.targets "buildings"))
             (in bindery.id (huw.targets "works-at"))))

(setv entry-room street.id
      anchor-facts #("lena-vega-pencil" "lena-vega" "santi-vega"
                     "huw-lang" "hazelcross-21-hazel-crescent"
                     "clock-lane-bookbindery" "hazel-crescent"))

(defn sheet-place [w] (at-item w sheet))
(defn pencil-place [w] (at-item w pencil.id))

(defn sheet-face [w]
  (cond
    (in "turn-tent" w.story)
      "The pattern faces out on the turning stand. The dot is on the other side."
    (in "open-sheet" w.story)
      "The pattern faces up on the open sheet. The dot is underneath."
    (in "mark-dot" w.story)
      "The folded sheet shows a dot, but not the pattern. The pattern is inside the fold."
    (in "peek-fold" w.story)
      "The outside of the folded sheet is blank. Huw saw the pattern inside when he lifted the flap."
    True
      "The side of the folded sheet facing you is blank."))

(defn show-plan [w]
  (cond
    (in "tent-end" w.story)
      "Santi's show used the fold: the pattern came into view when the tent turned."
    (in "open-end" w.story)
      "Santi's show used the open sheet, with the pattern facing up."
    (in "choose-tent" w.story)
      "Santi and Lena chose a folded show. The choice did not move the sheet."
    (in "choose-open" w.story)
      "Santi and Lena chose an open show. The choice did not move the sheet."
    (in "compare-shows" w.story)
      "An open sheet could show the whole pattern; a folded tent could make it appear on a turn."
    True
      "No way to show the pattern has been chosen yet."))

(defn fold-discovery [w]
  (cond
    (in "peek-fold" w.story)
      "Huw lifted the flap and saw the pattern on the inside. He let the flap fall again."
    (in "trace-fold" w.story)
      "The sheet has been moved to the fold rest, but nobody has looked inside yet."
    (in "suggest-redraw" w.story)
      "Huw wants to look inside the fold before drawing a new pattern."
    True
      "Huw has not yet looked for the pattern."))

(defn dot-state [w]
  (if (in "mark-dot" w.story)
    "Lena made one dot on the outside of the folded sheet with her pencil."
    "Lena has not made a dot on the folded sheet."))

(setv story-type
  (connected-story
    "Santi's Vanishing Pattern"
    street.id
    "‘It's gone!’ Santi points at a folded sheet on a board on Hazel Crescent. A moment ago he saw a pattern on it; now the side facing him is blank. Lena has her pencil, and Huw has stopped beside them outside the bookbindery. Santi wants a little show, but first someone has to find out what happened to his pattern."
    "Find the pattern and help Santi make a show with the sheet."
    {"open-end" #("open-pattern" "The open sheet stays on the board, pattern up.")
     "tent-end" #("turning-pattern" "The folded sheet stays on the turning stand, pattern facing out.")}
    #((Beat "notice-blank" "notice-blank" lena.id
       "Lena holds the board steady while Santi bends close to the blank paper. ‘It was here,’ he says, and taps a corner. Lena remembers drawing a row of circles for him, but she cannot see them now either. A breeze lifts the loose edge and lets it fall. Huw watches the fold without touching it. ‘We have time,’ Lena says. ‘Let's find out.’"
       "Lena and Santi noticed that the circles are out of sight."
       :pattern "notice the blank with ?thing")

      (Beat "suggest-redraw" "suggest-redraw" huw.id
       "You suggest drawing the circles again on the blank side. Huw shakes his head. ‘Not yet. A fold can hide more than you think, and a new row won't tell us where the first one went.’ Santi presses his lips together. He wants circles now, not a long wait. Huw points to the folded edge. ‘Just one look first?’"
       "Huw preferred checking the fold to drawing a new row."
       :after #("notice-blank")
       :pattern "suggest a new pattern to ?thing")

      (Beat "trace-fold" "trace-fold" lena.id
       "You trace the edge of the fold with one finger. Lena lifts the sheet from the board and sets it, still folded, on the small fold rest beside it. The paper makes a dry little sound. ‘There,’ she says. ‘We can see the edge without holding the board as well.’ Santi peers at the blank side. The row has not come into sight."
       "Lena moved the folded sheet from the board to the fold rest."
       :after #("suggest-redraw")
       :reveal #(#(sheet rest))
       :pattern "trace the fold with ?thing")

      (Beat "peek-fold" "peek-fold" huw.id
       "Huw lifts only the loose flap. Under it is Lena's row of circles, with a small circle at each end and three larger ones between. ‘There you are,’ he says softly. Santi gives a bright laugh and reaches toward them. Huw lets the flap fall back before Santi touches it. The outside looks blank again, but now they know where the row is."
       "Huw saw the circles inside the fold and let the flap fall."
       :after #("trace-fold")
       :pattern "peek under the fold with ?thing")

      (Beat "set-pencil" "set-pencil" lena.id
       "Lena takes her small wooden pencil from her hand and lays it on the board. Its plain tan side looks almost gray in the soft light. ‘This is mine,’ she says. ‘I'll make the next mark. I don't want another row of circles on top of the first one.’ Santi watches the pencil rather than reaching for it. The folded sheet stays on the rest."
       "Lena set her pencil on the board for a moment."
       :after #("peek-fold")
       :reveal #(#(pencil.id board))
       :pattern "set out the pencil with ?thing")

      (Beat "mark-dot" "mark-dot" lena.id
       "You ask for a small mark on the blank side, so everyone can tell the two sides apart. Lena picks up her pencil and makes one dot near the edge, well away from the fold. ‘A door for the circles,’ Santi says. Huw smiles. The dot is outside; the row of circles is still hidden inside. Lena keeps the pencil in her hand."
       "Lena made a dot on the outside and took her pencil back."
       :after #("set-pencil")
       :reveal #(#(pencil.id lena.id))
       :pattern "mark the outside with ?thing")

      (Beat "hear-show" "hear-show" santi.id
       "‘Gone! Back!’ Santi calls, spreading his hands and bringing them together. He wants the circles to be part of a little show, not just a drawing to put away. Lena asks whether he wants everyone to see them all at once. ‘Yes. And gone,’ he says. Huw laughs under his breath. Both parts matter to Santi, even if they cannot happen at the same instant."
       "Santi wants a show with both a disappearing act and a return."
       :after #("mark-dot")
       :pattern "hear the show from ?thing")

      (Beat "compare-shows" "compare-shows" huw.id
       "Huw points first to the board, then to a small stage beside it. ‘Open the sheet on the board and the whole row can stay in sight. Or leave it folded like a tent and turn it on the stage. Then the circles can appear.’ Lena asks Santi which he likes. He looks from one place to the other, thinking about the choice."
       "Huw offered an open display or a turning folded show."
       :after #("hear-show")
       :pattern "compare the shows with ?thing")

      (Beat "choose-open" "choose-open" lena.id
       "You suggest opening the sheet for the show. Lena asks Santi, who spreads his hands wide. ‘All the circles!’ he says. Huw nods; with the paper flat, Santi can point to the whole row without waiting for a turn. Lena agrees to open it when everyone is ready. For now the folded sheet remains on the fold rest, dot facing out."
       "Lena and Santi chose an open show without moving the sheet."
       :after #("compare-shows") :group "show-choice"
       :pattern "choose the open show with ?thing")

      (Beat "open-sheet" "open-sheet" lena.id
       "At your signal Lena lifts the sheet from the rest and opens it on the board, with the circles facing up. The dot is on the underside now. Santi puts one finger beside the small end circle, then follows the row without touching the pencil lines. ‘All here!’ he says. The crease still runs across the paper, but it no longer hides the pattern."
       "Lena opened the sheet on the board with the circles up."
       :after #("choose-open")
       :reveal #(#(sheet board))
       :pattern "open the sheet with ?thing")

      (Beat "frame-row" "frame-row" huw.id
       "You ask Huw how to make the row easy to see. He sets his hands apart at either end without covering the paper. ‘Start here, and finish here,’ he says. Santi tries the same gesture, then makes his hands much too wide and laughs. Lena holds the board at its edge while he tries again. The circles remain open to view."
       "Huw helped Santi frame the visible row with his hands."
       :after #("open-sheet")
       :pattern "frame the row with ?thing")

      (Beat "open-end" "open-finish" santi.id
       "Santi begins at the small circle and moves his finger along the row. ‘Small, big, big, big, small!’ He gives a bow so low that Lena catches the edge of the board before it tips. Huw gives him a quiet clap. ‘Again,’ Santi says, looking at the circles still spread out in front of him. Lena leaves the sheet open for his next show."
       "Santi showed the row on the open sheet."
       :after #("frame-row")
       :pattern "start the open show with ?thing")

      (Beat "choose-tent" "choose-tent" lena.id
       "You suggest using the fold for the show. Lena asks Santi what should happen first. ‘Gone,’ he says, hiding his eyes, ‘then back!’ Huw says the folded sheet can stand like a little tent, with one side facing the audience at a time. Lena agrees to set it up. The sheet remains on the fold rest while they make their choice."
       "Lena and Santi chose a folded show without moving the sheet."
       :after #("compare-shows") :group "show-choice"
       :pattern "choose the folded show with ?thing")

      (Beat "raise-tent" "raise-tent" lena.id
       "You hold a hand beside the little stage to show Lena where Santi can see. She lifts the folded sheet from the rest and stands it on the stage like a tent. The dotted side faces out; the circles are hidden on the other side. Santi crouches until his eyes are level with the dot. ‘Door shut,’ he whispers. The paper stands without his hand."
       "Lena stood the folded sheet on the stage, dot facing out."
       :after #("choose-tent")
       :reveal #(#(sheet stage))
       :pattern "raise the tent with ?thing")

      (Beat "turn-tent" "turn-tent" lena.id
       "Santi calls, ‘Back!’ At your cue Lena lifts the paper tent, turns it, and sets it on the turning stand beside the stage. The row of circles faces out. The dot is on the far side now. Santi straightens so fast that his glasses slip down his nose. Huw catches the edge of the stand while Lena settles the paper. ‘There they are,’ she says."
       "Lena turned the tent onto the stand with the circles facing out."
       :after #("raise-tent")
       :reveal #(#(sheet stand))
       :pattern "turn the tent with ?thing")

      (Beat "tent-end" "tent-finish" santi.id
       "Santi points at each circle, then gives a little bow to the turning stand. ‘Back!’ he says again, pleased with the word. Lena gives a bow too, keeping her pencil in her hand. Huw claps once, softly, and Santi asks for another turn later. For now the folded sheet stays on the stand with its circles facing the little audience."
       "Santi showed the returned pattern on the folded tent."
       :after #("turn-tent")
       :pattern "finish the turning show with ?thing")

      (Beat "pencil-story" "pencil-story" lena.id
       "‘It's a good pencil for my hand,’ Lena says. ‘Small enough for my pocket, and the grip is firm.’ She tells you it is wooden and ready to write, with a plain side rather than a picture. Santi asks if a pencil can draw a circle as big as the street. ‘Not on this sheet,’ Lena says, and he grins."
       "Lena described her own wooden pencil."
       :after #("notice-blank")
       :pattern "ask ?thing about her pencil")

      (Beat "fold-story" "fold-story" huw.id
       "Huw holds two fingers together, then opens them a little. ‘When I lifted the flap, the row was inside. I didn't need to draw anything to find it.’ He lets his fingers close again. ‘A fold gives you two views, but you have to remember which one you're looking at.’ Santi tries the gesture with both hands and calls his fingers doors."
       "Huw described what he saw under the flap."
       :after #("peek-fold")
       :pattern "ask ?thing about the hidden row")

      (Beat "santi-cue" "santi-cue" santi.id
       "You ask Santi what word he likes for the show. ‘Back!’ he says, much louder than before. Lena puts a hand to her ear and gives him a surprised look. He tries it in a tiny voice, then laughs and says it once more at a comfortable size. Huw says he heard every one. Santi takes a small bow toward you."
       "Santi tried a loud cue and a quiet one."
       :after #("hear-show")
       :pattern "practice the cue with ?thing")

      (Beat "first-idea" "first-idea" lena.id
       "Lena says she almost liked your idea of drawing a new row. ‘Santi wanted circles, and my pencil was ready. It would have been quick.’ She smiles at Huw. ‘I'm glad you asked us to look first. Now we have the first row to play with, and that dot can tell us which side we're seeing.’ Santi calls the dot his door again."
       "Lena explained why she was glad they checked the fold."
       :after #("mark-dot")
       :pattern "ask ?thing about the first idea")

      (Beat "street-sound" "street-sound" huw.id
       "Huw stops speaking and listens with you. Boots sound on the paving, and a little air moves the loose edge of his coat. ‘A show out here doesn't need a big voice,’ he says. Santi tries a very small clap, then a larger one. Lena answers with a clap of her own. Huw's is so soft that Santi asks him to do it again."
       "Huw and Santi tried quiet sounds for the outside show."
       :after #("hear-show")
       :pattern "listen to the street with ?thing"))
    :rooms [street.id]
    :cast {lena.id street.id santi.id street.id huw.id street.id}
    :props {pencil.id lena.id sheet board board street.id rest street.id
            stage street.id stand street.id}
    :local {sheet (Entity "feature" "the pattern sheet" #("sheet")
                    "A sheet of paper with a fold across it.")
            board (Entity "feature" "the flat board" #("board")
                    "A flat board with room for an open sheet.")
            rest (Entity "feature" "the fold rest" #("rest")
                   "A small flat rest beside the board.")
            stage (Entity "feature" "the little stage" #("stage")
                    "A small support for a paper tent.")
            stand (Entity "feature" "the turning stand" #("stand")
                    "A small support beside the stage.")}
    :fixtures [pencil.id sheet board rest stage stand]
    :open-holders {board "on" rest "on" stage "on" stand "on"}
    :aliases {lena.id #("lena") santi.id #("santi") huw.id #("huw")
              pencil.id #("pencil")}
    :answers {"where is the sheet" sheet-place
              "where is lenas pencil" pencil-place
              "what is visible on the sheet" sheet-face
              "what is the plan for the show" show-plan
              "what did huw discover" fold-discovery
              "what did lena draw" dot-state}
    :village v))

(setv visible "what is visible on the sheet"
      place "where is the sheet"
      plan "what is the plan for the show"
      common #("notice the blank with lena"
               "suggest a new pattern to huw"
               "what did huw discover"
               "where is the sheet"
               "trace the fold with lena"
               "where is the sheet"
               "what is visible on the sheet"
               "peek under the fold with huw"
               "what did huw discover"
               "what is visible on the sheet"
               "where is lenas pencil"
               "set out the pencil with lena"
               "where is lenas pencil"
               "what did lena draw"
               "mark the outside with lena"
               "where is lenas pencil"
               "what did lena draw"
               "what is visible on the sheet"
               "hear the show from santi"
               "compare the shows with huw"
               "what is the plan for the show")
      open-route #("choose the open show with lena"
                   "what is the plan for the show"
                   "where is the sheet"
                   "what is visible on the sheet"
                   "open the sheet with lena"
                   "where is the sheet"
                   "what is visible on the sheet"
                   "frame the row with huw"
                   "start the open show with santi")
      tent-route #("choose the folded show with lena"
                   "what is the plan for the show"
                   "where is the sheet"
                   "what is visible on the sheet"
                   "raise the tent with lena"
                   "where is the sheet"
                   "what is visible on the sheet"
                   "turn the tent with lena"
                   "where is the sheet"
                   "what is visible on the sheet"
                   "finish the turning show with santi")
      extras #("ask lena about her pencil"
               "ask huw about the hidden row"
               "practice the cue with santi"
               "ask lena about the first idea"
               "listen to the street with huw"))

(setv walkthroughs
  {"open-end" (+ common open-route)
   "tent-end" (+ common tent-route)}
  optional-walkthroughs
  {"open-end" (+ common extras open-route)
   "tent-end" (+ common extras tent-route)})
