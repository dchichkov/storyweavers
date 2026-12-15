"A paper arrow gives Tari and Tim a chance to change places."
(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "tari-okoro-pencil")
      tari (v.fact "tari-okoro")
      tim (v.fact "tim-dean")
      billy (v.fact "billy-dean")
      home (v.fact "dovecote-29-dove-street")
      road (v.fact "dove-street")
      board "arrow-lesson-board"
      patch "arrow-lesson-patch"
      stone "arrow-lesson-stone"
      pebble "arrow-lesson-pebble"
      sheet "arrow-lesson-sheet")

(assert (and (= (pencil.one "owner") tari.id)
             (pencil.allowed? "shift" tari.id)
             (pencil.allowed? "lend" tari.id)))
(assert (and (= (pencil.attribute "base") "wood")
             (= (pencil.attribute "shape") "oval")
             (= (get pencil.fields "use") "write")))
(assert (and (= (get tari.fields "pronouns") "she")
             (= (get tim.fields "pronouns") "he")
             (= (get billy.fields "pronouns") "he")))
(assert (in billy.id (tim.targets "parent")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("tari-okoro-pencil" "tari-okoro" "tim-dean"
                     "billy-dean" "dovecote-29-dove-street" "dove-street"))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn pebble-place [w]
  (at-item w pebble))

(defn first-try [w]
  (if (in "slip" w.story)
    "Tari tried to hold the sheet with the back of her hand while she drew. The sheet slid off the board."
    "Tari has not tried to draw the arrow yet."))

(defn prediction [w]
  (cond
    (in "choose-fold" w.story)
    "You predicted that the folded sheet would stay on the stone when Tim blew on it."
    (in "choose-pencil" w.story)
    "You predicted that the pencil would hold the sheet when Tim tilted the board."
    True
    "You have not made a prediction yet."))

(defn test-result [w]
  (cond
    (in "tilt-test" w.story)
    "When Tim tilted the board, the pencil rolled and the sheet slid down. Tari picked up the pencil afterward only if you asked her to recover it."
    (in "blow-test" w.story)
    "Tim blew across the folded sheet. It stayed on the stone during that test."
    (in "choose-pencil" w.story)
    "The pencil test has been chosen, but Tim has not tilted the board."
    (in "choose-fold" w.story)
    "The fold test has been chosen, but Tim has not blown on the sheet."
    True
    "Neither test has been chosen."))

(defn arrow-state [w]
  (cond
    (in "draw-fold" w.story)
    "Tari drew an arrow on the folded sheet. The fold leaves it standing on the stone."
    (in "draw-flat" w.story)
    "Tari drew an arrow on the flat sheet. The pebble holds one corner on the board."
    (in "fold-sheet" w.story)
    "The sheet is folded, but Tari has not drawn the arrow yet."
    (in "weigh-sheet" w.story)
    "The pebble is on the sheet, but Tari has not drawn the arrow yet."
    True
    "Tari has not drawn the arrow yet."))

(setv story-type
 (connected-story
  "Tim's Fold and Tari's Pencil"
  road.id
  "A sheet of paper lifts at one corner on Dove Street. Tari has her pencil ready, Billy needs an arrow, and Tim has a thought he has not quite said aloud. Tari reaches across the paper to begin. The board is balanced on a flat place beside the pavement, with a small stone nearby."
  "Help Tim teach Tari, make a prediction, and find out what the paper does."
  {"fold-end" #("folded-arrow" "The folded arrow stands on the stone for Billy to use.")
   "flat-end" #("weighted-arrow" "The flat arrow rests on the board beneath the pebble.")}
  #(
    (Beat "slip" "watch-first-line" tari.id
     "Tari sets the back of her hand on the sheet and starts to draw. The paper slides out from under her hand and off the board before the pencil can make a line. It lands on the patch by Tim's boots. ‘Oh,’ she says. Tim bends toward it, then stops and looks at the pencil still in her hand."
     "Tari's first attempt sent the sheet off the board."
     :reveal #(#(sheet patch))
     :pattern "watch ?thing try the line")

    (Beat "rescue" "rescue-sheet" tim.id
     "You lift the sheet from the patch and lay it back on the board. One corner has picked up a little grit; Tim brushes it away with his sleeve. ‘It went that way,’ he says, moving a finger through the air rather than pushing the paper again. Billy opens his mouth, but waits when Tim takes a breath to speak."
     "The visitor returned the sheet to the board."
     :after #("slip")
     :reveal #(#(sheet board))
     :pattern "rescue the sheet with ?thing")

    (Beat "edge-lesson" "hear-edge-lesson" tim.id
     "‘Your hand went across it,’ Tim tells Tari. His voice is quiet, so Billy leans closer. Tim traces a short path in the air above the edge. ‘The paper went with your hand. If something holds it, you can draw without pushing it away.’ Tari tries the movement in the air too. ‘Show me what you'd try,’ she says."
     "Tim used Tari's slip to begin his lesson."
     :after #("rescue")
     :pattern "hear the edge lesson from ?thing")

    (Beat "pencil-talk" "ask-pencil" tari.id
     "Tari turns the small wooden pencil between her fingers. Its tan side catches the soft light, and its oval shape feels firm in her hand. ‘It's mine,’ she says. ‘I brought it from my desk. I'll use it for the arrow, and I'll move it if we want to try it on the paper.’ She keeps hold of it while Tim thinks."
     "Tari offered to move her own pencil for a test."
     :after #("edge-lesson")
     :pattern "ask ?thing about her pencil")

    (Beat "set-test" "invite-test" tim.id
     "Tim studies the sheet, the stone and the board. ‘We could fold the paper so it stands on the stone and see what a little breath does,’ he says. ‘Or Tari could set her pencil on it, and I could tip the board.’ Billy grins. ‘I'll wait for the result.’ Tim asks you to predict one test before anyone changes the setup."
     "Tim offered two tests and invited a prediction."
     :after #("pencil-talk")
     :pattern "invite ?thing to set the test")

    (Beat "choose-fold" "predict-fold" tim.id
     "You predict that a folded sheet will stay on the stone when Tim blows across it. Tim looks at the sheet, still flat on the board. ‘Let's try a low fold,’ he says. ‘Not a big puff, just a breath we can see the effect of.’ Tari holds her pencil ready. Nobody has folded or moved the sheet yet."
     "The visitor predicted the result of a fold test."
     :after #("set-test") :group "arrow-test"
     :pattern "predict the fold with ?thing")

    (Beat "fold-sheet" "fold-sheet" tim.id
     "At Tim's direction, you fold the sheet down its middle, open it a little and stand it on the flat stone. The two sides make a low shape with the fold at the top. Tim crouches to see whether both edges touch. ‘That looks right,’ he says. Tari keeps her pencil in her hand and waits for the test."
     "The visitor folded the sheet and stood it on the stone."
     :after #("choose-fold")
     :reveal #(#(sheet stone))
     :pattern "fold the sheet with ?thing")

    (Beat "blow-test" "blow-fold" tim.id
     "Tim takes a breath and blows across the folded sheet. One side lifts a little, then settles; the sheet stays on the stone. He tries the same gentle breath once more, and the fold still stands. ‘You were right about that breath,’ he says. Billy bends down to see the moving edge, careful not to touch it."
     "The folded sheet stayed on the stone during Tim's test."
     :after #("fold-sheet")
     :pattern "blow on the fold with ?thing")

    (Beat "draw-fold" "draw-fold" tari.id
     "Tari steadies one side of the fold with her free hand. This time she draws toward the fold rather than dragging her hand across the whole sheet. A dark arrow appears on the side facing the street. ‘I can see it from here,’ Billy says. Tari lifts her hand, and the folded sheet remains standing on the stone."
     "Tari drew an arrow on the standing fold."
     :after #("blow-test")
     :pattern "draw the folded arrow with ?thing")

    (Beat "show-fold" "show-fold" billy.id
     "You ask Billy to stand a few steps away and read the arrow. He moves along the pavement, then points in the direction the arrow points. ‘That way. Good.’ Tim turns the stone a little, without lifting the paper, so Billy can see it from another place. Tari watches the fold and smiles when it stays upright."
     "Billy read the folded arrow from the pavement."
     :after #("draw-fold")
     :pattern "show the fold to ?thing")

    (Beat "fold-end" "finish-fold" tim.id
     "Tim looks at the arrow, then at Tari. ‘You held the side instead of pushing across it,’ he says. ‘And you made me find out first,’ she replies. Billy sets off in the direction of the arrow, still able to see it on the stone. Tim stands beside the board, pleased that his small breath had been enough for a test."
     "The folded arrow remains on the stone."
     :after #("show-fold")
     :pattern "finish the folded arrow with ?thing")

    (Beat "choose-pencil" "predict-pencil" tim.id
     "You predict that Tari's pencil will hold the sheet when Tim tips the board. Tim looks from the pencil to the paper. ‘Let's see how far it needs to tip,’ he says. Tari agrees to set her pencil on the sheet herself. For now she still holds it, and the sheet remains flat on the board."
     "The visitor predicted the result of a pencil test."
     :after #("set-test") :group "arrow-test"
     :pattern "predict the pencil with ?thing")

    (Beat "place-pencil" "set-pencil" tari.id
     "Tari lays her pencil across the sheet near its lower edge. Its tan wood shows against the pale paper. She takes her hand away and Tim puts his fingers under one side of the board. ‘Not yet,’ he says to Billy, who is already leaning forward. You can see the pencil and the paper separately, one resting on the other."
     "Tari placed her pencil on the sheet."
     :after #("choose-pencil")
     :reveal #(#(pencil.id sheet))
     :pattern "set the pencil with ?thing")

    (Beat "tilt-test" "tilt-board" tim.id
     "Tim lifts one side of the board. For a moment the pencil stays where Tari put it. Then it rolls, and the sheet slides after it onto the patch. ‘I thought the pencil would stop it,’ you say. ‘So did I,’ says Tari. Tim lowers the board. Billy reaches out, but lets Tari decide what to do with her pencil."
     "The pencil rolled and the sheet slid off the tilted board."
     :after #("place-pencil")
     :reveal #(#(pencil.id patch) #(sheet patch))
     :pattern "tilt the board with ?thing")

    (Beat "recover-pencil" "recover-pencil" tari.id
     "Tari picks up her pencil and checks its point. ‘Still ready,’ she says. You return the sheet to the now level board. Tim puts his palm beside the paper, not on it. ‘A rolling thing wasn't what I wanted there,’ he says. ‘Could we use the little pebble instead, and keep the board flat while Tari draws?’"
     "Tari recovered her pencil and the visitor returned the sheet."
     :after #("tilt-test")
     :reveal #(#(pencil.id tari.id) #(sheet board))
     :pattern "recover the pencil with ?thing")

    (Beat "weigh-sheet" "weigh-sheet" tim.id
     "You pick up the pebble from the patch and set it on one corner of the sheet. Tim touches the opposite corner lightly, then takes his finger away. The paper stays on the level board. ‘Now the pencil can be a pencil again,’ he says. Tari laughs, holds it ready and asks which way Billy wants the arrow to point."
     "The visitor placed the pebble on the sheet."
     :after #("recover-pencil")
     :reveal #(#(pebble sheet))
     :pattern "weigh the sheet with ?thing")

    (Beat "draw-flat" "draw-flat" tari.id
     "Billy points along Dove Street. Tari draws an arrow that way, keeping her hand clear of the pebble. The sheet stays on the level board as the pencil makes a dark line and two shorter ones for the point. Tim watches the edge that slid before. ‘It didn't follow your hand that time,’ he says. Tari lifts the pencil."
     "Tari drew an arrow on the weighted sheet."
     :after #("weigh-sheet")
     :pattern "draw the flat arrow with ?thing")

    (Beat "flat-end" "finish-flat" billy.id
     "Billy walks a few steps away and turns back. ‘I can read that,’ he says, pointing the way the arrow points. The sheet lies flat on the board, with the pebble at its corner. Tari holds her pencil; Tim checks the edge with his eyes. Billy gives Tim a quick smile. ‘I'll ask you before I tip another board.’"
     "The arrow remains flat on the board beneath the pebble."
     :after #("draw-flat")
     :pattern "finish the flat arrow with ?thing")

    (Beat "billy-arrow" "ask-arrow" billy.id
     "‘I want an arrow people can see from the street,’ Billy says. ‘I'm meeting someone along here, and I don't want them standing at the wrong end looking for me.’ He measures the distance with a glance. ‘A big point helps more than a lot of little words.’ He leaves the paper and pencil to the people working on them."
     "Billy explained why he wants a clear arrow."
     :pattern "ask ?thing about the arrow")

    (Beat "tim-hand" "ask-hand" tim.id
     "Tim holds one hand above the board and moves it sideways without touching anything. ‘A hand can carry paper along with it,’ he says. ‘I noticed that when I tried to draw on a loose sheet.’ He pauses, then adds, ‘You can hold one part and draw on another.’ Billy gives him room to finish, and Tim's smile comes quickly."
     "Tim explained why he watches the drawing hand."
     :pattern "ask ?thing about a moving hand")

    (Beat "tari-clay" "ask-clay" tari.id
     "Tari rubs a thumb along the side of her pencil. ‘At the kiln I work with clay,’ she says. ‘Paper has its own ways of moving. I can't expect it to stay just because I want a straight line.’ Tim nods at that. Tari looks at him rather than the board. ‘I'm glad you're showing me what you've noticed.’"
     "Tari welcomed Tim's observations about paper."
     :pattern "ask ?thing about clay")
   )
  :rooms [road.id home.id]
  :closed [home.id]
  :cast {tari.id road.id tim.id road.id billy.id road.id}
  :props {pencil.id tari.id board road.id patch road.id stone road.id
          pebble patch sheet board}
  :local {board (Entity "feature" "practice board" #("board")
                  "A small board with a flat surface for the paper.")
          patch (Entity "feature" "clear patch" #("patch")
                  "A clear patch beside the paved way.")
          stone (Entity "feature" "flat stone" #("stone")
                  "A flat stone beside the board.")
          pebble (Entity "feature" "small pebble" #("pebble")
                   "A small pebble, heavy enough to hold a paper corner on a level board.")
          sheet (Entity "feature" "practice sheet" #("sheet" "paper")
                  "A sheet of paper for Billy's arrow.")}
  :fixtures [pencil.id board patch stone pebble sheet]
  :open-holders {board "on" patch "on" stone "on" sheet "on"}
  :aliases {tari.id #("tari") tim.id #("tim") billy.id #("billy")
            pencil.id #("pencil")}
  :answers {"where is the pencil" pencil-place
            "where is the sheet" sheet-place
            "where is the pebble" pebble-place
            "what did tari try" first-try
            "what did i predict" prediction
            "what happened in the test" test-result
            "what is on the sheet" arrow-state}
  :village v))

(setv common #("watch tari try the line"
               "rescue the sheet with tim"
               "hear the edge lesson from tim"
               "ask tari about her pencil"
               "invite tim to set the test"))

(setv walkthroughs
 {"fold-end" (+ common #("predict the fold with tim"
                         "fold the sheet with tim"
                         "blow on the fold with tim"
                         "draw the folded arrow with tari"
                         "show the fold to billy"
                         "finish the folded arrow with tim"))
  "flat-end" (+ common #("predict the pencil with tim"
                         "set the pencil with tari"
                         "tilt the board with tim"
                         "recover the pencil with tari"
                         "weigh the sheet with tim"
                         "draw the flat arrow with tari"
                         "finish the flat arrow with billy"))})

(setv optional-walkthroughs
 {"fold-end" (+ common #("ask billy about the arrow"
                         "ask tim about a moving hand"
                         "predict the fold with tim"
                         "fold the sheet with tim"
                         "blow on the fold with tim"
                         "ask tari about clay"
                         "draw the folded arrow with tari"
                         "show the fold to billy"
                         "finish the folded arrow with tim"))
  "flat-end" (+ common #("ask tari about clay"
                         "predict the pencil with tim"
                         "set the pencil with tari"
                         "tilt the board with tim"
                         "ask tim about a moving hand"
                         "recover the pencil with tari"
                         "weigh the sheet with tim"
                         "draw the flat arrow with tari"
                         "ask billy about the arrow"
                         "finish the flat arrow with billy"))})
