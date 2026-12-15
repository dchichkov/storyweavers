"A lesson in getting a sheet into Edna's satchel."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "edna-marsh-satchel")
      edna (v.fact "edna-marsh")
      tess (v.fact "tess-lark")
      home (v.fact "birchfield-31-kite-rise")
      road (v.fact "kite-rise")
      board "edna-lesson-board"
      sheet "edna-lesson-sheet"
      mat "edna-lesson-mat"
      tray "edna-lesson-tray"
      stone "edna-lesson-stone"
      pencil "edna-lesson-pencil"
      line "edna-lesson-line")

(assert (= (satchel.one "owner") edna.id))
(assert (and (satchel.allowed? "shift" edna.id)
             (= (satchel.attribute "base") "cloth")
             (= (satchel.attribute "loan") "ask")))
(assert (= (get edna.fields "pronouns") "she"))
(assert (and (= (get tess.fields "role") "tailor")
             (in tess.id (edna.targets "neighbor"))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("edna-marsh-satchel" "edna-marsh" "tess-lark"
                     "birchfield-31-kite-rise" "kite-rise"))

(defn satchel-place [w]
  (at-item w satchel.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn satchel-opening [w]
  (if (in "open-satchel" w.story)
    "Edna opened the satchel for the lesson. She has not closed it again."
    "Edna has not opened the satchel for the lesson yet."))

(defn first-try [w]
  (cond
    (in "try-slide" w.story)
    "You tried sliding the sheet in without turning it. Its corner caught and the sheet slipped onto the mat."
    (in "try-fold" w.story)
    "You tried folding the sheet first. The edges missed each other, and you set it on the tray."
    True
    "You have not tried either way yet."))

(defn lesson-state [w]
  (cond
    (in "coach-slide" w.story)
    "Edna showed you how to turn the sheet and lead with its narrow edge."
    (in "coach-fold" w.story)
    "Edna showed you how to bring the corners together before pressing a fold."
    (in "try-slide" w.story)
    "Edna has seen the caught corner, but has not shown you her way yet."
    (in "try-fold" w.story)
    "Edna has seen the uneven fold, but has not shown you her way yet."
    True
    "Edna is waiting to see what you try first."))

(defn paper-state [w]
  (cond
    (in "refold-sheet" w.story)
    "The sheet has a new fold made with its corners together."
    (in "unfold-sheet" w.story)
    "You opened the uneven fold. Its first crease is still there."
    (in "try-fold" w.story)
    "The first fold is uneven; the edges did not meet."
    (in "feed-sheet" w.story)
    "The caught corner has a crease. The sheet is inside the satchel."
    (in "turn-sheet" w.story)
    "The caught corner has a crease. You turned the sheet so its narrow edge comes first."
    (in "try-slide" w.story)
    "The caught corner has a crease from the first try."
    True
    "The sheet has two pencil lines and has not yet been folded or caught."))

(defn weight-place [w]
  (at-item w stone))

(defn board-mark [w]
  (if (in "mark-board" w.story)
    "There is a short pencil line on the board, made during the lesson."
    "There is no lesson mark on the board yet."))

(setv story-type
  (connected-story
    "Edna and the Caught Corner"
    road.id
    "A sheet of paper lifts in the breeze on Kite Rise, and Tess catches its edge just before it slides away. Edna's small green satchel sits open side up on a board beside a mat and a shallow tray. The satchel is still closed. Edna has brought it outside herself; the sheet is for trying ways to fit paper inside. ‘Wait,’ she says quietly. ‘Let our visitor have the first try.’"
    "Try a way with the sheet, then learn from Edna what to do next."
    {"slide-end" #("sheet-in-satchel"
                    "Edna carries the satchel with the sheet inside.")
     "fold-end" #("sheet-on-tray"
                   "The newly folded sheet stays on the tray beside the satchel.")}
    #(
      (Beat "ask-edna" "ask-edna" edna.id
        "‘It isn't a letter,’ Edna says, touching one of the two pencil lines on the sheet. ‘It's a piece I can spare to crease. I want to find a way to carry paper without its corners catching.’ Tess looks ready to show you a fold, but Edna raises a finger. ‘I'd like to teach this one. First, I want to see what you do.’"
        "Edna wants to teach by watching a first try."
        :pattern "ask ?thing why the sheet is there")

      (Beat "open-satchel" "open-satchel" edna.id
        "Edna opens her satchel on the board, keeping its mouth facing you. The green cloth has gray trim and a soft smell of wood. ‘You can work with the paper,’ she says. ‘I'll look after my bag.’ Tess moves her hand away from the sheet. A little air moves its edge again, but the board is broad enough for it to settle."
        "Edna opened her own satchel for the paper lesson."
        :after #("ask-edna")
        :pattern "ask ?thing to open the satchel")

      (Beat "hear-tess" "hear-tess" tess.id
        "‘I'd fold it,’ Tess says, then stops herself with a quick smile. ‘But I cut and fold cloth all day. Paper can tell me something else.’ She points at the sheet, not touching it. ‘You might try the opening first, or make a fold first. I want to see which way you pick.’ Edna waits beside her, watching your hands."
        "Tess offered two first tries and left the decision to the visitor."
        :after #("open-satchel")
        :pattern "hear ?thing on the first try")

      (Beat "try-slide" "try-slide" sheet
        "You push the broad edge toward the satchel. One corner catches at the mouth; the sheet bends, slips from your fingers and lands on the mat. A sharp little crease remains at the corner. ‘Oh!’ says Tess, reaching out and then stopping. Edna crouches to see. ‘Now I know what to show you,’ she says. She leaves the sheet where it fell."
        "The broad edge caught; the sheet fell onto the mat with a creased corner."
        :after #("hear-tess") :group "first-try"
        :reveal #(#(sheet mat))
        :pattern "slide ?thing into the satchel")

      (Beat "coach-slide" "coach-slide" edna.id
        "Edna holds her hands apart to show the width of the opening. ‘Try the short edge first,’ she says. ‘Turn the paper before you bring it near the bag. Then the corner won't have to find its own way around.’ Tess copies the turn in the air and laughs. ‘I was going to tell you to push harder. That would have made quite a corner.’"
        "Edna taught the visitor to lead with the narrow edge."
        :after #("try-slide")
        :pattern "ask ?thing about the caught corner")

      (Beat "turn-sheet" "turn-sheet" sheet
        "You lift the sheet from the mat, turn it and lay it on the board with its narrow edge toward the satchel. The creased corner is still there; turning the sheet does not make the crease disappear. Edna lets you judge the angle. Tess bends close, then draws back. ‘There's more room than I thought when it's this way round,’ she says."
        "The visitor turned the sheet and moved it from the mat to the board."
        :after #("coach-slide")
        :reveal #(#(sheet board))
        :pattern "turn ?thing to the narrow edge")

      (Beat "feed-sheet" "feed-sheet" sheet
        "You guide the narrow edge into the satchel. This time the sheet goes through the mouth without a corner catching, and you let it settle inside. The old crease is still visible until the paper slips below the rim. Edna keeps the bag steady on the board. ‘That's the bit I wanted to show,’ she says. Tess nods without reaching for it."
        "The visitor placed the sheet inside Edna's satchel."
        :after #("turn-sheet")
        :reveal #(#(sheet satchel.id))
        :pattern "feed ?thing into the satchel")

      (Beat "slide-end" "slide-end" edna.id
        "Edna lifts her satchel from the board and holds it at her side. The sheet stays inside, with its caught corner still creased. Tess asks if Edna learned that turn from keeping papers in the bag. ‘From getting one stuck,’ Edna says. She looks at the satchel and adds, very quietly, ‘It was a much louder teacher than I am.’"
        "Edna lifted and holds the satchel with the sheet inside."
        :after #("feed-sheet")
        :reveal #(#(satchel.id edna.id))
        :pattern "finish the narrow edge lesson with ?thing")

      (Beat "try-fold" "try-fold" sheet
        "You bring one half of the sheet over the other and press. The edges miss by a little, leaving a narrow strip showing along one side. You set the folded sheet on the tray to see it better. ‘I thought that was straight,’ you say. Tess tilts her head. Edna smiles at the strip. ‘Good. Now we have something to work with.’"
        "The visitor made an uneven fold and set the sheet on the tray."
        :after #("hear-tess") :group "first-try"
        :reveal #(#(sheet tray))
        :pattern "fold ?thing across the middle")

      (Beat "coach-fold" "coach-fold" edna.id
        "Edna points to the narrow strip showing beneath the fold. ‘I look at the corners before I press,’ she says. She brings her fingertips together, corner to corner. ‘The middle can wait until those meet.’ Tess, who had been ready to give directions, follows the movement with her eyes. ‘That would help with my paper patterns too,’ she says. Edna lets you try it yourself."
        "Edna taught the visitor to meet the corners before pressing."
        :after #("try-fold")
        :pattern "ask ?thing about the uneven fold")

      (Beat "unfold-sheet" "unfold-sheet" sheet
        "You lift the sheet off the tray, open the fold and lay it on the board. The first crease does not disappear; it makes a faint ridge across the paper. ‘You can still use the corners,’ Edna says. Tess holds her hands clear while you smooth the sheet. A breeze lifts one edge, and you wait for it to settle before moving on."
        "The visitor opened the sheet and moved it from the tray to the board."
        :after #("coach-fold")
        :reveal #(#(sheet board))
        :pattern "unfold ?thing on the board")

      (Beat "refold-sheet" "refold-sheet" sheet
        "You bring the corners together before pressing the middle. The edges meet this time, though the first crease remains beside the new one. You set the folded sheet back on the tray. Tess looks along the edges. ‘I would have pressed too soon,’ she says. Edna taps the air above the corners, pleased to see you made the new fold yourself."
        "The visitor made a better fold and returned the sheet to the tray."
        :after #("unfold-sheet")
        :reveal #(#(sheet tray))
        :pattern "fold ?thing again by the corners")

      (Beat "fold-end" "fold-end" edna.id
        "Edna looks from the folded sheet to the satchel on the board. ‘Let's leave the paper on the tray for now,’ she says. ‘I want to see the two folds together before I carry it.’ Tess leans over for another look. Edna smiles at the old, uneven crease. ‘That one thinks a great deal of itself,’ she says, almost under her breath."
        "Edna left the folded sheet on the tray and her satchel on the board."
        :after #("refold-sheet")
        :pattern "finish the corner lesson with ?thing")

      (Beat "ask-teaching" "ask-teaching" edna.id
        "‘Tess is often the one people ask about folds,’ Edna says. ‘She's good at them. But I've had time to find my own way with a sheet and a bag, and I'd like a turn at showing it.’ Tess gives her a small bow. ‘I'll try not to answer for you,’ she says. ‘Though I may have to put my hands in my pockets.’"
        "Edna asked for a turn at teaching."
        :after #("ask-edna")
        :pattern "ask ?thing about teaching")

      (Beat "ask-folds" "ask-folds" tess.id
        "Tess holds her hands up, palms apart. ‘With cloth, I can feel an edge and ease it into place. Paper gives a different sort of answer. Press it in the wrong place and it keeps the line.’ She grins at Edna. ‘That's why I'm watching instead of taking over. And your visitor's hands should get a turn before mine do.’"
        "Tess described the difference she notices between cloth and paper."
        :after #("ask-edna")
        :pattern "ask ?thing about folds")

      (Beat "ask-bag" "ask-bag" edna.id
        "‘The satchel is mine,’ Edna says. ‘I keep it at home, and I brought it out for this.’ She runs a finger along the gray trim. ‘It's light enough for my hand, and the cloth is pleasant to touch. I don't want to lend it today, but you're welcome to practise with the sheet while I tend to the bag.’"
        "Edna described her satchel and kept it in her care."
        :after #("ask-edna")
        :pattern "ask ?thing about her satchel")

      (Beat "ask-cloth" "ask-cloth" tess.id
        "‘I'm a tailor,’ Tess says. ‘I spend a lot of time making edges meet. I can get so used to working quickly that I forget what someone else needs to see.’ She looks at Edna. ‘You make room for a person to try, even when you know what might happen.’ Edna answers, ‘Sometimes the trying gives me a better place to begin.’"
        "Tess explained why she wants to watch Edna teach."
        :after #("ask-edna")
        :pattern "ask ?thing about her work")

      (Beat "ask-edges" "ask-edges" edna.id
        "Edna traces a short line in the air. ‘A corner can tell you a lot. If it catches, look at the way it's coming in. If two corners don't meet, look before you press the middle.’ She lowers her hand. ‘I don't mean you must do both. See what your own first try tells us, and we can start from there.’"
        "Edna offered a way to notice what the paper does."
        :after #("ask-edna")
        :pattern "ask ?thing about corners")

      (Beat "ask-watching" "ask-watching" tess.id
        "Tess folds her arms loosely. ‘I like knowing the answer,’ she admits. ‘I like being useful even more. Those aren't always the same thing.’ She looks down at her boots, then gives you a quick smile. ‘Today I can watch the paper and tell you what I notice. Edna can decide what to teach, and you can decide what to try.’"
        "Tess offered to watch rather than take over the lesson."
        :after #("ask-edna")
        :pattern "ask ?thing about watching")

      (Beat "weight-mat" "weight-mat" stone
        "You lift the small stone from the board and set it on the edge of the mat. The mat stops lifting in the breeze, leaving more of the board clear. ‘That's useful,’ Tess says. Edna touches the other edge of the mat with her boot, then lets it go. It stays flat. The stone is still there if anyone wants to see where you placed it."
        "The visitor moved the stone from the board to the mat."
        :after #("ask-edna")
        :reveal #(#(stone mat))
        :pattern "steady the mat with ?thing")

      (Beat "mark-board" "mark-board" board
        "With the pencil beside the board, you draw a short line near its edge. Tess looks at it and nods. ‘A place to bring an edge to, if you want one.’ Edna likes that the line is short enough not to hide the paper. You leave the pencil on the board. The little mark remains as a choice, not an instruction to use it."
        "The visitor made a short pencil line on the board."
        :after #("ask-edna")
        :reveal #(#(line board))
        :pattern "mark ?thing with a short line")
     )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {edna.id road.id tess.id road.id}
    :props {satchel.id board
            board road.id sheet board mat road.id tray road.id
            stone board pencil board line None}
    :local {
      board (Entity "feature" "the small board" #("board")
              "A small board with room for the satchel and a sheet of paper.")
      sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
              "A pale sheet with two pencil lines.")
      mat (Entity "feature" "the flat mat" #("mat")
            "A flat mat beside the board.")
      tray (Entity "feature" "the shallow tray" #("tray")
             "A shallow tray beside the board.")
      stone (Entity "feature" "the small stone" #("stone")
              "A smooth little stone, heavy enough to hold an edge down.")
      pencil (Entity "feature" "the pencil" #("pencil")
               "A pencil for making a small mark.")
      line (Entity "feature" "the pencil line" #("line" "mark")
             "A short pencil line on the board.")}
    :details {road.id "The paved walk on Kite Rise is open to the sky. Edna and Tess have set out a small board, a mat and a tray."
              satchel.id "Edna's small green cloth satchel has gray trim and a firm grip."}
    :aliases {edna.id #("edna") tess.id #("tess") satchel.id #("satchel")}
    :fixtures [satchel.id board sheet mat tray stone pencil line]
    :open-holders {board "on" mat "on" tray "on" satchel.id "in"}
    :answers {"where is ednas satchel" satchel-place
              "where is the sheet" sheet-place
              "is the satchel open" satchel-opening
              "what did i try first" first-try
              "what did edna teach" lesson-state
              "what happened to the sheet" paper-state
              "where is the stone" weight-place
              "is there a mark on the board" board-mark}
    :village v))

(setv common #("ask edna why the sheet is there"
               "ask edna to open the satchel"
               "hear tess on the first try")
      slide-route #("slide sheet into the satchel"
                    "ask edna about the caught corner"
                    "turn sheet to the narrow edge"
                    "feed sheet into the satchel"
                    "finish the narrow edge lesson with edna")
      fold-route #("fold sheet across the middle"
                   "ask edna about the uneven fold"
                   "unfold sheet on the board"
                   "fold sheet again by the corners"
                   "finish the corner lesson with edna")
      extras #("ask edna about teaching"
               "ask tess about folds"
               "ask edna about her satchel"
               "ask tess about her work"
               "ask edna about corners"
               "ask tess about watching"
               "steady the mat with stone"
               "mark board with a short line"))

(setv walkthroughs
  {"slide-end" (+ common slide-route)
   "fold-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"slide-end" (+ common extras slide-route)
   "fold-end" (+ common extras fold-route)})
