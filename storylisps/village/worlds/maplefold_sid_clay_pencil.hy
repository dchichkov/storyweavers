"A paper pattern hides in a fold on Acorn Row."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "sid-clay-pencil")
      sid (v.fact "sid-clay")
      lise (v.fact "lise-clay")
      rin (v.fact "rin-dan")
      home (v.fact "maplefold-25-acorn-row")
      road (v.fact "acorn-row")
      sheet "fold-show-sheet"
      board "fold-show-board"
      tray "fold-show-tray"
      box "fold-show-box")

(assert (and (= (pencil.one "owner") sid.id)
             (pencil.allowed? "lend" sid.id)
             (= (pencil.attribute "base") "wood")))
(assert (and (= (get sid.fields "pronouns") "he")
             (= (get lise.fields "pronouns") "she")
             (= (get rin.fields "pronouns") "they")
             (< (get rin.fields "age") (get sid.fields "age"))
             (< (get rin.fields "age") (get lise.fields "age"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (in "elm-turn" (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("sid-clay-pencil" "sid-clay" "lise-clay" "rin-dan"
                     "maplefold-25-acorn-row" "acorn-row"))

(defn sheet-place [w]
  (at-item w sheet))

(defn pencil-place [w]
  (at-item w pencil.id))

(defn showing [w]
  (cond
    (or (in "open-surprise" w.story) (in "flatten-display" w.story))
    "The stripes and the little arrow are showing on the open sheet."
    (in "test-fold" w.story)
    "The sheet is folded with the stripes and arrow inside; the plain side shows."
    (in "draw-arrow" w.story)
    "The open sheet shows the stripes and the little arrow."
    (in "open-sheet" w.story)
    "The open sheet shows the stripes. There is no arrow yet."
    True
    "The sheet is folded with a plain side showing. The stripes are not in view."))

(defn show-plan [w]
  (cond
    (in "choose-surprise" w.story)
    "Rin chose a show in which the stripes appear when the sheet opens."
    (in "choose-display" w.story)
    "Rin chose to show the stripes open on the raised board."
    (in "discuss-show" w.story)
    "Rin has two ideas for the show, but has not chosen one."
    True
    "There is no show plan yet."))

(defn rin-notice [w]
  (if (in "rin-corrects" w.story)
    "Rin noticed that the fold could have turned the stripes inside. Opening the sheet can test that idea."
    "Rin has not yet said where they think the stripes went."))

(setv story-type
  (connected-story
    "Rin and the Vanishing Stripes" road.id
    "‘The stripes are gone!’ Lise lifts her hands from a folded sheet on a small board. Sid peers at its plain side. Rin stands on the tips of their toes, looking at the fold. Beside them are a tray and a low box, brought out for a little show. Sid has his green pencil in his hand. The paved walk is clear, and a light breeze moves the edge of the paper."
    "Find the stripes and help Rin make a little show."
    {"surprise-end" #("stripes-appear" "The open sheet rests on the tray after Rin's surprise.")
     "display-end" #("stripes-on-show" "The open sheet rests on the raised board for Rin's show.")}
    #((Beat "lise-mistake" "hear-mistake" lise.id
       "Lise taps the plain paper with one finger. ‘I turned it over and folded it, and now the stripes have gone. I thought the breeze had taken the marked sheet and left another one.’ Sid holds down a corner before it can lift. Rin bends close to the fold. ‘It looks like the same paper to me,’ they say."
       "Lise thought the marked sheet had been lost."
       :pattern "ask ?thing what happened")
      (Beat "rin-corrects" "hear-correction" rin.id
       "Rin points at the folded edge. ‘What if you put the stripes inside?’ Lise starts to answer, then stops. Sid turns his head to see the edge from Rin's side. ‘That could be it,’ he says quietly. Rin does not pull the paper open; they leave a finger beside the fold so you can see where to start."
       "Rin suggested that the fold hid the stripes."
       :after #("lise-mistake") :pattern "hear ?thing out")
      (Beat "open-sheet" "open-pattern" sheet
       "You lift the sheet from the board, open it and lay it on the tray. Three broad stripes appear on the inside, a little uneven and all the more lively for it. ‘There they are!’ says Rin. Lise laughs. ‘You were right. I was looking at the back and thinking about the front.’ Sid holds the tray still while the paper settles."
       "The sheet was opened on the tray and its stripes came into view."
       :after #("rin-corrects") :reveal #(#(sheet tray))
       :pattern "unfold ?thing on the tray")
      (Beat "borrow-pencil" "request-pencil" sid.id
       "Sid holds out his small green pencil. ‘You can use it for an arrow,’ he says. ‘Please give it back when we're done.’ Its wooden side is smooth and plain, and it feels light in your hand. Rin points to a clear corner of the paper. Lise keeps the tray steady, leaving plenty of room for your hand."
       "Sid lent his pencil to the visitor."
       :after #("open-sheet") :reveal #(#(pencil.id "pack"))
       :pattern "ask ?thing to lend the pencil")
      (Beat "draw-arrow" "draw-arrow" sheet
       "You draw a small arrow in the clear corner, pointing toward the stripes. The pencil makes a soft sound against the paper. Rin follows the arrow with a finger in the air. ‘It says look here, without words,’ they say. Sid likes that the arrow leaves the stripes themselves alone. Lise lets go of the tray for a moment to see the whole page."
       "The visitor drew an arrow beside the stripes."
       :after #("borrow-pencil") :carry #(pencil.id)
       :pattern "draw an arrow on ?thing")
      (Beat "test-fold" "try-fold" lise.id
       "Lise lifts the sheet from the tray and folds the striped side inward, then lays it on the board. The arrow disappears with the stripes. ‘I nearly said they were gone again,’ she says, with a smile for Rin. Rin presses the fold gently. The plain side faces up; nothing has been rubbed out. Sid watches the paper edge rather than the empty tray."
       "Lise folded the marked side inward and placed the sheet on the board."
       :after #("draw-arrow") :reveal #(#(sheet board))
       :pattern "ask ?thing to try the fold")
      (Beat "discuss-show" "invent-show" rin.id
       "Rin holds both hands above the folded paper. ‘We could start with nothing showing, then open it. Surprise!’ They spread their hands wide. ‘Or we could put the stripes up high so everyone sees them at once.’ Sid likes the surprise; Lise likes the raised board. Rin looks at you. ‘Help me pick? The paper stays here until we do something.’"
       "Rin offered a surprise opening or an open display."
       :after #("test-fold") :pattern "make a show plan with ?thing")

      (Beat "choose-surprise" "select-surprise" rin.id
       "‘Let's make them appear,’ you say. Rin gives a quick nod. They want the plain fold to be the first thing an audience sees, with the stripes saved for a moment later. Sid grins at Lise. She pretends to search the air for the missing marks, then catches herself as she laughs. The folded sheet remains on the board."
       "Rin chose the surprise opening; the sheet has not moved."
       :after #("discuss-show") :group "show-choice"
       :pattern "choose the surprise with ?thing")
      (Beat "set-surprise" "set-surprise" sheet
       "You lift the folded sheet from the board and set it on the tray, plain side up. The tray gives Rin a clear place to open it without the paper sliding away. Sid steadies one edge of the tray. ‘Don't tell me where the stripes are,’ he says, covering his eyes for a moment. Rin waits with a hand beside the fold."
       "The folded sheet moved from the board to the tray."
       :after #("choose-surprise") :reveal #(#(sheet tray))
       :pattern "set ?thing for the surprise")
      (Beat "open-surprise" "reveal-stripes" rin.id
       "At your little nod, Rin opens the sheet on the tray. The stripes spread out, and the arrow points toward them. Sid uncovers his eyes. ‘There!’ he says, much louder than before. Rin laughs and traces the air above each stripe without touching the pencil mark. Lise watches the open paper settle flat; the plain folded side is no longer on top."
       "Rin opened the sheet on the tray, revealing the stripes."
       :after #("set-surprise") :pattern "cue the surprise with ?thing")
      (Beat "return-surprise" "return-after-surprise" sid.id
       "You put the pencil back into Sid's hand. He turns it once between his fingers, then tucks it into his pocket. ‘The arrow was a good idea,’ he says. Rin asks him to keep his eyes open for the next showing; he says he can manage that. The paper stays open on the tray, its striped side facing up."
       "The visitor returned the pencil to Sid."
       :after #("open-surprise") :carry #(pencil.id)
       :reveal #(#(pencil.id sid.id))
       :pattern "return the pencil after the surprise to ?thing")
      (Beat "surprise-end" "finish-surprise" rin.id
       "Rin stands beside the tray and takes a small bow. Lise gives them a quiet clap, and Sid adds two loud ones. ‘Next time I'll try not to tell everyone before the fold opens,’ Rin says. Then they look at the stripes again and smile. The open sheet remains on the tray, ready for someone to see without another turn."
       "Rin finished the surprise show with the sheet open on the tray."
       :after #("return-surprise") :pattern "finish the surprise with ?thing")

      (Beat "choose-display" "select-display" rin.id
       "‘Let's show the stripes at once,’ you say. Rin considers the board, then nods. ‘High enough for people to see from over there.’ Lise likes the sound of that, while Sid asks whether the arrow can still point at the stripes. Rin says yes: the arrow can help even when there is no surprise. The sheet stays folded on the board."
       "Rin chose the raised display; the sheet has not moved."
       :after #("discuss-show") :group "show-choice"
       :pattern "choose the display with ?thing")
      (Beat "flatten-display" "open-display" sheet
       "You open the sheet on the board and smooth the fold with your palm. The stripes and the small arrow face up. Rin leans close, then steps back to see them together. ‘I can see all three,’ they say. Lise holds the board steady while you straighten the paper; the tray remains empty beside the low box."
       "The visitor opened the sheet on the board."
       :after #("choose-display") :pattern "open ?thing for the display")
      (Beat "raise-display" "raise-display" board
       "You lift the board with the open sheet on it and set it on the low box. Lise steadies the paper until the board is level. From a few steps away, Rin can see the stripes above the edge of the box. ‘That's it,’ they say. Sid points along the little arrow and follows it to the first stripe."
       "The board and its open sheet moved onto the low box."
       :after #("flatten-display") :reveal #(#(board box))
       :pattern "raise ?thing onto the box")
      (Beat "return-display" "return-after-display" sid.id
       "You return the pencil to Sid. He slips it into his pocket and steps back beside Rin. ‘The arrow still works from here,’ he says, pointing without touching the sheet. Lise tries the view from the other side of the box. The board stays level, and the paper remains open on it, with all three stripes in view."
       "The visitor returned the pencil to Sid."
       :after #("raise-display") :carry #(pencil.id)
       :reveal #(#(pencil.id sid.id))
       :pattern "return the pencil after the display to ?thing")
      (Beat "display-end" "finish-display" rin.id
       "Rin stands by the raised board and welcomes Sid and Lise to the show. ‘First, the arrow. Then the stripes,’ they say. Lise follows the arrow with a very straight face until Sid makes her laugh. Rin steps aside so both of them have a clear view. The open sheet remains on the board above the box."
       "Rin finished the display with the open sheet on the raised board."
       :after #("return-display") :pattern "finish the display with ?thing")

      (Beat "sid-pencil-talk" "discuss-pencil" sid.id
       "Sid says he likes his pencil because it fits his hand and makes a clear mark. ‘It's only plain green wood,’ he says, ‘but I can use it for all sorts of things.’ He turns toward Rin. ‘An arrow doesn't have to be big to help someone find a stripe.’ Rin makes a tiny arrow in the air and follows it with their eyes."
       "Sid described his pencil and a small arrow."
       :pattern "ask ?thing about his pencil")
      (Beat "rin-show-talk" "discuss-audience" rin.id
       "Rin says a show needs people who have time to look. ‘You can't just say there it is and run away,’ they say. They try a slow sweep of one hand, then a faster one. Sid follows the slow hand easily but misses the fast one. Rin tries it again, even slower, and Sid gives them a quiet nod."
       "Rin tried a slow gesture for the audience."
       :after #("rin-corrects") :pattern "ask ?thing about an audience")
      (Beat "lise-work-talk" "discuss-turning" lise.id
       "Lise holds her hands as if turning a small piece of wood. ‘At the woodshop I have to look from more than one side,’ she says. ‘A turn can show me a part I couldn't see before.’ She tips her head at Rin. ‘And sometimes another person sees it first.’ Rin turns their head the other way and smiles."
       "Lise described looking at a turning from different sides."
       :pattern "ask ?thing about turning")
      (Beat "sid-arrow-talk" "discuss-arrow" sid.id
       "Sid points toward the paper without touching it. ‘You made that arrow on the striped side,’ he says. ‘It can hide in the fold along with the stripes.’ Rin holds one finger over another to show how a fold can cover a mark. ‘Then it can come back,’ they say. Sid agrees that a hidden mark is still a mark."
       "Sid explained that the arrow can be hidden by the fold."
       :after #("draw-arrow") :pattern "ask ?thing about the arrow"))
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {sid.id road.id lise.id road.id rin.id road.id}
    :props {pencil.id sid.id sheet board board road.id tray road.id box road.id}
    :local {sheet (Entity "feature" "paper sheet" #("sheet" "paper")
                    "A sheet of paper with a fold across it.")
            board (Entity "feature" "show board" #("board")
                    "A small board with room for the paper sheet.")
            tray (Entity "feature" "show tray" #("tray")
                   "A shallow tray with a flat bottom.")
            box (Entity "feature" "low box" #("box")
                  "A low box broad enough to support the show board.")}
    :details {pencil.id "Sid's small green wooden pencil has a plain side and a round edge."}
    :aliases {sid.id #("sid") lise.id #("lise") rin.id #("rin")
              pencil.id #("pencil")}
    :fixtures [sheet board tray box]
    :open-holders {board "on" tray "on" box "on"}
    :answers {"where is the sheet" sheet-place
              "where is sids pencil" pencil-place
              "what is showing" showing
              "what is the plan" show-plan
              "what did rin notice" rin-notice}
    :village v))

(setv questions #("where is the sheet" "where is sids pencil"
                  "what is showing" "what is the plan" "what did rin notice"))

(defn step [command]
  (+ #(command) questions))

(setv common
  (+ (step "ask lise what happened")
     (step "hear rin out")
     (step "unfold sheet on the tray")
     (step "ask sid to lend the pencil")
     (step "draw an arrow on sheet")
     (step "ask lise to try the fold")
     (step "make a show plan with rin")))

(setv walkthroughs
  {"surprise-end"
   (+ common
      (step "choose the surprise with rin")
      (step "set sheet for the surprise")
      (step "cue the surprise with rin")
      (step "return the pencil after the surprise to sid")
      #("finish the surprise with rin"))
   "display-end"
   (+ common
      (step "choose the display with rin")
      (step "open sheet for the display")
      (step "raise board onto the box")
      (step "return the pencil after the display to sid")
      #("finish the display with rin"))})

(setv optional-walkthroughs
  {"surprise-end"
   (+ (step "ask lise what happened")
      (step "ask lise about turning")
      (step "ask sid about his pencil")
      (step "hear rin out")
      (step "ask rin about an audience")
      (step "unfold sheet on the tray")
      (step "ask sid to lend the pencil")
      (step "draw an arrow on sheet")
      (step "ask lise to try the fold")
      (step "make a show plan with rin")
      (step "choose the surprise with rin")
      (step "set sheet for the surprise")
      (step "ask sid about the arrow")
      (step "cue the surprise with rin")
      (step "return the pencil after the surprise to sid")
      #("finish the surprise with rin"))
   "display-end"
   (+ common
      (step "choose the display with rin")
      (step "open sheet for the display")
      (step "raise board onto the box")
      (step "ask lise about turning")
      (step "ask sid about his pencil")
      (step "ask rin about an audience")
      (step "ask sid about the arrow")
      (step "return the pencil after the display to sid")
      #("finish the display with rin"))})
