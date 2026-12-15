"An Arrow That Went Around"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      noel (v.fact "noel-kim")
      ari (v.fact "ari-kim")
      tess (v.fact "tess-lark")
      street (v.fact "orchard-bank")
      home (v.fact "birchfield-27-orchard-bank")
      sheet "arrow-show-sheet"
      board "arrow-show-board"
      tray "arrow-show-tray"
      frame "arrow-show-frame")

(assert (and (= (get noel.fields "pronouns") "he")
             (= (get noel.fields "role") "driver")))
(assert (and (= (get ari.fields "pronouns") "they")
             (in noel.id (ari.targets "parent"))))
(assert (and (= (get tess.fields "role") "tailor")
             (in noel.id (tess.targets "neighbor"))))
(assert (= (street.attribute "access") "open"))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))

(setv entry-room street.id
      anchor-facts #("noel-kim" "ari-kim" "tess-lark"
                     "orchard-bank" "birchfield-27-orchard-bank"))

(defn pattern-face [w]
  (cond
    (in "front-again" w.story)
      "The circle and arrow face out from the frame."
    (in "reverse-frame" w.story)
      "The blank back faces out from the frame; the circle and arrow face the other way."
    (in "hang-sheet" w.story)
      "The circle and arrow face out from the frame."
    (in "fold-edge" w.story)
      "The sheet is folded on the tray. The red circle shows, but the fold covers the blue arrow."
    (in "unfold-sheet" w.story)
      "The sheet is open, with its red circle and blue arrow on the same side."
    (in "turn-sheet" w.story)
      "The sheet is still folded, and its blank back faces up."
    True
      "The sheet is folded with its red circle showing. The blue arrow is hidden in the fold."))

(defn pattern-place [w]
  (+ (at-item w sheet) " " (pattern-face w)))

(defn show-choice [w]
  (cond
    (in "flat-end" w.story)
      "The flat show is finished. Ari left the sheet folded on the tray."
    (in "turn-end" w.story)
      "The turning show is finished. The open sheet faces out from the frame."
    (in "choose-flat" w.story)
      "Noel and Ari chose the flat show: a fold will hide the arrow on the tray."
    (in "choose-turn" w.story)
      "Noel and Ari chose the turning show: the sheet will hang on the frame."
    (in "make-plan" w.story)
      "There are two ideas: fold the sheet on the tray, or turn it on the frame. Neither has been chosen."
    True
      "They haven't made a show plan yet."))

(defn tess-thought [w]
  (cond
    (in "make-plan" w.story)
      "Tess wanted to draw the arrow again, but changed her mind when the fold was opened. The hidden arrow gave her an idea for a show."
    (in "unfold-sheet" w.story)
      "Tess wanted to draw the arrow again. She has now seen it inside the fold."
    (in "trace-fold" w.story)
      "Tess thinks the arrow may be inside the fold, though she still wants to draw another if it is gone."
    (in "turn-sheet" w.story)
      "Tess wants to draw the arrow again; she saw the blank back and thinks it may be gone."
    True
      "Tess is waiting to see the arrow that Noel says is on the other side."))

(defn noel-saw [w]
  (cond
    (in "unfold-sheet" w.story)
      "Noel saw the blank back first. When the sheet was turned and unfolded, he saw the arrow inside the fold."
    (in "turn-sheet" w.story)
      "Noel saw the blank back after the turn. He hasn't yet seen what is inside the fold."
    True
      "Noel saw the circle on the folded sheet. He expects the arrow to be on the other side."))

(defn ari-wish [w]
  (cond
    (in "choose-flat" w.story)
      "Ari wants the arrow to disappear under a fold and come back when they open it."
    (in "choose-turn" w.story)
      "Ari wants to see the whole sheet turn: first the picture, then the blank back, then the picture again."
    (in "make-plan" w.story)
      "Ari wants the arrow to go away and come back in the little show."
    True
      "Ari wants to see the arrow and make it go away again."))

(setv story-type
  (connected-story
    "Noel and the Arrow That Went Around"
    street.id
    "‘It's gone!’ Ari points at a folded sheet on a board beside the path on Orchard Bank. A red circle shows, but the blue arrow they remember is not in sight. Noel thinks the arrow must be on the other side. Tess has brought a tray and a small wooden frame for a little show; she is already looking for a way to put the arrow back."
    "Find the missing arrow and help make a little show with it."
    {"flat-end" #("folded-show" "The folded sheet stays on the tray, ready for Ari to open again.")
     "turn-end" #("turning-show" "The open sheet stays on the frame, its circle and arrow facing the path.")}
    #(
      (Beat "show-wish" "hear-show-wish" noel.id
        "Noel rests one hand on the board without touching the sheet. ‘I drive past here so often,’ he says quietly. ‘Today I'd like to stop and see Ari's show.’ Ari bends close to the red circle, then straightens up. ‘Arrow too,’ they say. Tess taps the empty frame with a fingernail. ‘We'll need something for it to do.’"
        "Noel wants to stop and see Ari's show."
        :pattern "ask ?thing about the show")

      (Beat "turn-sheet" "turn-sheet" noel.id
        "‘The other side,’ Noel says, and you turn the folded sheet over on the board. The paper gives a dry little rustle. There is no arrow there, only a blank back. Noel blinks. ‘Oh. I was sure.’ Ari looks from his face to the paper. Tess reaches for a pencil, thinking she may have to draw the blue arrow again."
        "The folded sheet was turned blank side up."
        :reveal #(#(sheet board))
        :pattern "turn the sheet with ?thing")

      (Beat "notice-fold" "notice-fold" ari.id
        "Ari points at the edge of the paper. ‘Shut,’ they say, and press two fingertips together. Noel leans down beside them. A narrow fold runs across the sheet; turning the paper has not opened it. Tess holds her pencil still. Ari isn't offering to draw anything yet. They want somebody to see the little edge they have found."
        "Ari noticed that the sheet is still folded."
        :after #("turn-sheet")
        :pattern "follow the edge with ?thing")

      (Beat "trace-fold" "trace-fold" tess.id
        "Tess traces the edge in the air, not on the paper. ‘When I fold cloth, a mark can go inside,’ she says. ‘Paper can do that too.’ She wants the arrow back for Ari, and the pencil is ready if it is really gone. Noel looks at the fold more closely. ‘I turned it over,’ he says. ‘I didn't open it.’"
        "Tess suggested looking inside the fold."
        :after #("notice-fold")
        :pattern "trace the fold with ?thing")

      (Beat "unfold-sheet" "unfold-sheet" noel.id
        "At Noel's nod, you turn the sheet face up and open the fold. A blue arrow appears beside the red circle, just where the paper had covered it. Ari gives a short laugh and points from one mark to the other. Tess lowers her pencil. The arrow isn't on the blank back at all; it has been on the folded side."
        "The visitor turned and unfolded the sheet, exposing the arrow."
        :after #("trace-fold")
        :reveal #(#(sheet board))
        :pattern "open the fold with ?thing")

      (Beat "test-arrow" "test-arrow" ari.id
        "Ari follows the blue arrow with one finger, stopping before the edge of the paper. ‘There!’ they say. Noel asks where it went. Ari brings their hands together again, then opens them. Tess smiles. The small hands give her an idea: the arrow can be hidden without drawing over it or making another one. Noel waits to hear it."
        "Ari showed how the fold hid the arrow."
        :after #("unfold-sheet")
        :pattern "follow the arrow with ?thing")

      (Beat "make-plan" "make-plan" tess.id
        "‘I don't want to draw another arrow now,’ Tess says. ‘This one can do a trick.’ She points to the tray. A fold there could hide it while the circle stays in sight. Or the open sheet could hang on the frame and turn from picture to blank back and around again. Ari says, ‘Gone! Back!’ Noel lets them point to the show they want."
        "Tess changed her mind and offered two ways to show the arrow."
        :after #("test-arrow")
        :pattern "make a show plan with ?thing")

      (Beat "choose-flat" "choose-flat" ari.id
        "Ari points at the tray. ‘Shut it,’ they say, bringing their hands together. Noel asks if they mean the paper, and Ari nods. Tess puts her pencil away. The sheet is still open on the board; nobody has folded it or moved it to the tray yet. Ari keeps one hand open, waiting for the arrow to be hidden."
        "Ari chose the show with a fold on the tray."
        :after #("make-plan") :group "show-choice"
        :pattern "choose the folding show with ?thing")

      (Beat "slide-sheet" "slide-sheet" noel.id
        "You slide the open sheet from the board onto the tray while Noel steadies its edge. The paper makes a soft scrape. Both marks remain in sight: the blue arrow points away from the red circle. Ari puts their hands behind their back for a moment. ‘Not yet,’ Noel says with a smile. ‘Let's give the arrow somewhere to go.’"
        "The visitor moved the open sheet from the board to the tray."
        :after #("choose-flat")
        :reveal #(#(sheet tray))
        :pattern "slide the sheet with ?thing")

      (Beat "fold-edge" "fold-edge" noel.id
        "Noel points to the crease, and you fold the edge over along it. The blue arrow vanishes under the paper. The red circle is still visible on top. Ari leans sideways, trying to see under the fold without opening it. ‘Gone,’ they whisper. Tess turns the tray a little so Ari can reach the folded edge from where they stand."
        "The visitor folded the arrow under the sheet on the tray."
        :after #("slide-sheet")
        :reveal #(#(sheet tray))
        :pattern "fold the edge with ?thing")

      (Beat "invite-fold" "invite-fold" ari.id
        "Ari puts one finger on the folded edge and looks up at Noel. ‘Back?’ they ask. ‘When you open it,’ he says. They lift the edge just enough to glimpse blue, then let it settle shut again. Tess laughs softly. Ari has found a way to give the arrow a tiny appearance before the big one, and asks you to watch."
        "Ari caught a glimpse of the arrow and let the fold settle shut."
        :after #("fold-edge")
        :pattern "watch the little glimpse with ?thing")

      (Beat "flat-end" "finish-flat" ari.id
        "‘Gone,’ Ari says to Noel, with a hand over their eyes. Then they open the fold. ‘Back!’ The arrow is blue and whole beside the red circle. Noel gives a quiet clap, and Tess adds a louder one. Ari folds the edge shut once more, leaving the sheet on the tray. ‘Again,’ they say, holding out the tray for Noel to see."
        "Ari showed the arrow and folded the sheet shut again."
        :after #("invite-fold")
        :reveal #(#(sheet tray))
        :pattern "see the folding show with ?thing")

      (Beat "choose-turn" "choose-turn" ari.id
        "Ari points to the frame and turns around on their boots. ‘Round!’ they say. Noel turns with them, a little more slowly, and stops with his back to the board. Tess laughs and points him toward the sheet again. The sheet is still open on the board. Choosing the frame has not put it there; that is the next thing to do."
        "Ari chose the show with the turning frame."
        :after #("make-plan") :group "show-choice"
        :pattern "choose the turning show with ?thing")

      (Beat "hang-sheet" "hang-sheet" tess.id
        "You lift the open sheet from the board and set it on the little frame while Tess holds the frame steady. Its lower edge rests on the wooden lip. The red circle and blue arrow face the path. Ari steps to one side to see around it. Noel catches their eye. ‘First the picture,’ he says. Ari points at the arrow."
        "The visitor moved the open sheet from the board to the frame."
        :after #("choose-turn")
        :reveal #(#(sheet frame))
        :pattern "hang the sheet with ?thing")

      (Beat "reverse-frame" "reverse-frame" noel.id
        "Noel holds the frame while you turn the sheet around on its lip. The blank back faces the path now. Ari steps in front of it, mouth open, then moves to the side and peeps around. ‘There!’ they say, seeing blue on the far side. Noel laughs at his own earlier guess. ‘This time I know which side it's on.’"
        "The visitor turned the sheet so its blank back faces out."
        :after #("hang-sheet")
        :reveal #(#(sheet frame))
        :pattern "reverse the sheet with ?thing")

      (Beat "front-again" "front-again" ari.id
        "‘Back now,’ Ari says. You turn the sheet on the frame again, and the circle and arrow face the path. Ari claps once, then points behind the sheet. Tess lets them walk around the frame and see the blank side too. Nothing has been drawn on it. Noel keeps a hand on the frame until Ari comes around to the front."
        "The visitor turned the picture side to the front again."
        :after #("reverse-frame")
        :reveal #(#(sheet frame))
        :pattern "bring the picture around with ?thing")

      (Beat "turn-end" "finish-turn" noel.id
        "Noel stands beside Ari and gives the frame a little turn, then brings the picture back to face the path. ‘Gone and back,’ he says in his quiet voice. Ari supplies a loud ‘Back!’ Tess claps for both of them. The open sheet stays on the frame. Ari walks around once more, checking that the blank back is still there."
        "Noel and Ari showed both sides, leaving the picture facing out."
        :after #("front-again")
        :reveal #(#(sheet frame))
        :pattern "see the turning show with ?thing")

      (Beat "ari-edge" "hear-ari-edge" ari.id
        "Ari holds up two fingers with a narrow space between them. ‘Little door,’ they say. Noel asks if they mean the edge they noticed on the paper, and Ari nods. They open and shut their fingers twice. Tess tries it too, making her hands into a much bigger door. Ari shakes their head and makes the small one again."
        "Ari called the folded edge a little door."
        :after #("notice-fold")
        :pattern "ask ?thing about the little door")

      (Beat "tess-cloth" "hear-tess-cloth" tess.id
        "Tess pinches a fold in her own sleeve. ‘A line can be right here,’ she says, ‘and I can't see it from this side.’ She opens the sleeve again and smooths it with her palm. ‘That's why I thought of the fold.’ Ari touches their own sleeve and tries to make a little door in it, while Noel holds his cuff out of the way."
        "Tess showed how a fold can hide a mark."
        :after #("trace-fold")
        :pattern "ask ?thing about the sleeve")

      (Beat "noel-mistake" "hear-noel-mistake" noel.id
        "Noel rubs his chin. ‘I saw the circle and thought I knew the rest. I sent you to the other side before looking at that edge.’ He smiles at Ari. ‘You saw it first.’ Ari makes their little finger door again. Tess says a blank side can be useful too, even if it wasn't where Noel expected the arrow to be."
        "Noel remembered his mistaken guess and Ari's observation."
        :after #("unfold-sheet")
        :pattern "ask ?thing about his guess")

      (Beat "ari-audience" "hear-ari-audience" ari.id
        "‘You watch,’ Ari tells you, then points at Noel. ‘And you.’ Noel puts a hand on his chest as if he might have been missed. ‘Me too? Good.’ Tess asks whether she may clap. Ari considers this for a moment and gives her a quick nod. The little audience is ready, whatever Ari chooses to do with the sheet."
        "Ari invited the visitor, Noel and Tess to watch."
        :after #("make-plan")
        :pattern "ask ?thing who can watch")

      (Beat "tess-pencil" "hear-tess-pencil" tess.id
        "Tess takes out her pencil and holds it up. ‘I was going to make a new arrow with this,’ she says. ‘I'm glad we looked first. The old one has more to do than I thought.’ She puts the pencil away again. Ari asks for a pencil too; Tess offers them a finger to draw with in the air instead."
        "Tess explained why she put her pencil away."
        :after #("make-plan")
        :pattern "ask ?thing about the pencil")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {noel.id street.id ari.id street.id tess.id street.id}
    :props {sheet board board street.id tray street.id frame street.id}
    :local {sheet (Entity "item" "the pattern sheet" #("sheet" "pattern")
                    "A paper sheet with a red circle and a blue arrow on one side.")
            board (Entity "feature" "the flat board" #("board")
                    "A flat board that Tess brought for the little show.")
            tray (Entity "feature" "the show tray" #("tray")
                   "A shallow tray with room for the sheet.")
            frame (Entity "feature" "the small frame" #("frame")
                    "A small wooden frame with a lip for the sheet.")}
    :fixtures [sheet board tray frame]
    :open-holders {board "on" tray "on" frame "on"}
    :aliases {noel.id #("noel") ari.id #("ari") tess.id #("tess")}
    :answers {"where is the pattern" pattern-place
              "what is the show plan" show-choice
              "what does tess think" tess-thought
              "what did noel see" noel-saw
              "what does ari want" ari-wish}
    :village v))

(setv common
  #("ask noel about the show"
    "where is the pattern"
    "turn the sheet with noel"
    "where is the pattern"
    "follow the edge with ari"
    "trace the fold with tess"
    "where is the pattern"
    "open the fold with noel"
    "where is the pattern"
    "follow the arrow with ari"
    "make a show plan with tess"))

(setv flat-route
  #("what is the show plan"
    "choose the folding show with ari"
    "what is the show plan"
    "where is the pattern"
    "slide the sheet with noel"
    "where is the pattern"
    "fold the edge with noel"
    "where is the pattern"
    "watch the little glimpse with ari"
    "where is the pattern"
    "see the folding show with ari"))

(setv turn-route
  #("what is the show plan"
    "choose the turning show with ari"
    "what is the show plan"
    "where is the pattern"
    "hang the sheet with tess"
    "where is the pattern"
    "reverse the sheet with noel"
    "where is the pattern"
    "bring the picture around with ari"
    "where is the pattern"
    "see the turning show with noel"))

(setv walkthroughs
  {"flat-end" (+ common flat-route)
   "turn-end" (+ common turn-route)})

(setv extra
  #("ask ari about the little door"
    "ask tess about the sleeve"
    "ask noel about his guess"
    "ask ari who can watch"
    "ask tess about the pencil"
    "what does tess think"
    "what did noel see"
    "what does ari want"))

(setv optional-walkthroughs
  {"flat-end" (+ common extra flat-route)
   "turn-end" (+ common extra turn-route)})
