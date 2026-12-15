"A drawing lesson on Alder Close."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      notebook (v.fact "mina-dari-notebook")
      mina (v.fact "mina-dari")
      salim (v.fact "salim-dari")
      home (v.fact "six-alder-close")
      bed (v.fact "bed-three")
      street (v.fact "alder-close")
      board "mina-lesson-board"
      paving "mina-lesson-paving"
      sheet "mina-lesson-sheet"
      corner "mina-lesson-corner"
      pencil "mina-lesson-pencil"
      stone "mina-lesson-stone"
      edge "mina-lesson-bed-edge")

(assert (and (= (notebook.one "owner") mina.id)
             (notebook.allowed? "shift" mina.id)))
(assert (= (notebook.attribute "base") "paper"))
(assert (and (= (get mina.fields "pronouns") "she")
             (= (get salim.fields "pronouns") "he")))
(assert (and (= (get bed.fields "access") "public")
             (in street.id (bed.targets "street"))))
(assert (= (get home.fields "access") "family"))

(setv entry-room street.id
      anchor-facts #("mina-dari-notebook" "mina-dari" "salim-dari"
                     "six-alder-close" "bed-three" "alder-close"))

(defn notebook-place [w]
  (at-item w notebook.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn corner-state [w]
  (if (in "quick-rub" w.story)
    "A corner came off the sheet when you rubbed it. It is on the paving."
    "The sheet has all its corners so far."))

(defn lesson-state [w]
  (cond
    (in "notebook-end" w.story)
      "Mina's notebook has the new line. The torn sheet is still on the paving."
    (in "sheet-end" w.story)
      "The torn sheet is on the board with a new line. Mina has her notebook."
    (in "notebook-line" w.story)
      "You have drawn a new line in Mina's notebook. Mina is looking at it with you."
    (in "sheet-return" w.story)
      "The torn sheet is back on the board. You have seen the bed edge again."
    (in "compare-edge" w.story)
      "You have seen the bed edge again, but the torn sheet is still on the paving."
    (in "choose-notebook" w.story)
      "Mina has chosen a page in her notebook. She has not put the notebook on the board yet."
    (in "choose-sheet" w.story)
      "You and Mina have chosen the torn sheet. It is still on the paving."
    (in "make-plan" w.story)
      "Mina has offered a choice of drawing surfaces. Neither has moved."
    (in "quick-rub" w.story)
      "The quick rub sent the sheet to the paving and a corner was torn off. Mina wants to change the lesson."
    True
      "Mina has a line to teach you, but the first try has not happened."))

(defn mina-plan [w]
  (cond
    (in "notebook-end" w.story)
      "Mina let you draw in her notebook and left it open on the board."
    (in "notebook-place" w.story)
      "Mina put her notebook on the board and opened it for the lesson."
    (in "choose-notebook" w.story)
      "Mina agreed to use her notebook, but she has not put it on the board yet."
    (in "sheet-end" w.story)
      "Mina kept her notebook and taught you on the torn sheet."
    (in "choose-sheet" w.story)
      "Mina agreed to use the torn sheet and keeps her notebook with her."
    (in "make-plan" w.story)
      "Mina will let you choose the torn sheet or a page of her notebook."
    True
      "Mina has brought her notebook. She decides how it is used."))

(defn salim-view [w]
  (cond
    (in "compare-edge" w.story)
      "Salim saw the quick rub and the tear. You have since looked at the bed edge again."
    (in "quick-rub" w.story)
      "Salim saw the sheet slip and its corner tear. He had thought a quick rub would help."
    True
      "Salim wants a line that will help him remember the garden bed edge."))

(defn board-state [w]
  (cond
    (in "notebook-place" w.story)
      (+ "Mina's notebook is open on the board. " (at-item w stone))
    (in "sheet-return" w.story)
      (+ "The torn sheet is on the board. " (at-item w stone))
    (in "quick-rub" w.story)
      (+ "The sheet slipped off the board. " (at-item w stone))
    True
      (+ "The sheet is on the board. " (at-item w stone))))

(setv story-type
  (connected-story
    "Mina and the Missing Corner"
    street.id
    "A sheet slides across a board on Alder Close as Salim reaches for it. A dark line runs almost to one corner. ‘That's the bend I wanted,’ he says, but the line is too faint at the edge. Mina has her blue notebook with her. She watches the sheet, then says quietly, ‘I could show you how I draw it.’"
    "Let Mina teach the line, and decide what to do after the first try."
    {"sheet-end" #("sheet-lesson" "The torn sheet stays on the board, with the bed edge drawn again.")
     "notebook-end" #("notebook-lesson" "Mina's notebook stays open on the board, with the new line on its page.")}
    #((Beat "invite" "invite-mina" mina.id
        "You invite Mina to show you. She puts a finger above the dark line without touching it. ‘Start at this end and let the line turn slowly,’ she says. Salim leans close. He wants a drawing of the wooden edge at Garden Bed Three, so he can remember its shape. The pencil and sheet are on a small drawing board beside you."
        "Mina began teaching the line."
        :pattern "invite ?thing to teach")

      (Beat "quick-rub" "rub-quickly" board
        "Salim says, ‘A quick rub might make that end clear.’ You rub the faint end with a finger. The paper catches on the board's edge; the sheet slips onto the paving, and a corner tears off. The dark line ends at the torn edge. Salim blinks. ‘Oh. I thought that would help.’ Mina crouches to see what is missing."
        "The first try failed: the sheet fell and lost a corner."
        :after #("invite")
        :reveal #(#(sheet paving) #(corner paving))
        :pattern "rub the line on ?thing")

      (Beat "notice" "notice-tear" mina.id
        "Mina points to the little corner on the paving. ‘The end of the bend was there,’ she says. ‘We can't see all of it on the sheet now.’ She doesn't put the pieces together. Salim starts to reach for the corner, then stops when she asks him to leave it. The pencil is still on the board."
        "Mina identified the missing end of the line."
        :after #("quick-rub")
        :pattern "notice the tear with ?thing")

      (Beat "listen" "listen-to-lesson" mina.id
        "Mina draws a slow curve in the air with one finger. ‘Don't rub it into the shape,’ she says. ‘Make little lines first. Look at the spaces between them, then join them if you like.’ Salim tries the movement in the air too, much too fast. Mina smiles. ‘Slower than that. You can stop between marks.’"
        "Mina changed the lesson to short marks with pauses."
        :after #("notice")
        :pattern "listen to the lesson from ?thing")

      (Beat "make-plan" "discuss-surfaces" mina.id
        "Mina looks from the torn sheet to her notebook. ‘We can use the sheet, but you'll need another look at the bed for the missing end. Or I can open my notebook and you can try on a clean page.’ Salim likes the sound of a clean page. Mina waits for you to choose; she moves neither surface."
        "Mina offered the torn sheet or a notebook page."
        :after #("listen")
        :pattern "discuss the drawing with ?thing")

      (Beat "choose-sheet" "choose-sheet" mina.id
        "You choose the torn sheet. Mina nods, though Salim looks toward her notebook. ‘All right,’ she says. ‘Go and look at the bed edge again. I can't tell you what the lost end looked like just from this bit.’ The sheet remains on the paving. Mina keeps her notebook with her while you set off."
        "The torn sheet was chosen; nothing moved."
        :after #("make-plan") :group "surface-choice"
        :pattern "choose the torn sheet with ?thing")

      (Beat "compare-edge" "compare-bed-edge" edge
        "At Garden Bed Three, you follow the wooden edge with your eyes. It runs straight, then turns gently. You stop where you think the missing end of the drawing should begin and look back along it. The grass smells fresh beside the gravel path. The extra walk is the cost of losing the corner; now you have seen the turn again."
        "You looked again at the garden bed's wooden edge."
        :after #("choose-sheet")
        :pattern "compare the bend at ?thing")

      (Beat "sheet-return" "return-sheet" mina.id
        "Back on Alder Close, you tell Mina where the edge turns. She asks you to bring the sheet up from the paving. You slide it onto the board, torn side toward you. The little corner stays where it fell. ‘Now leave a space for the part you saw,’ Mina says. Salim holds his hands back and lets you work."
        "The torn sheet moved from the paving onto the board."
        :after #("compare-edge")
        :reveal #(#(sheet board))
        :pattern "return the sheet with ?thing")

      (Beat "sheet-end" "finish-sheet" mina.id
        "You make three short marks on the sheet, pausing between them as Mina showed you. At the torn end you draw the turn you saw at the bed. The line doesn't reach the missing corner, but Salim can follow it. ‘I went too fast before,’ he says. Mina tips her head at your marks. ‘That turn looks right to me.’"
        "The new line is on the torn sheet."
        :after #("sheet-return")
        :pattern "finish the sheet lesson with ?thing")

      (Beat "choose-notebook" "choose-notebook" mina.id
        "You choose the notebook. Mina holds it close for a moment, thinking about the page she wants to use. ‘You can draw in it,’ she says. ‘A small line, please. I want room for another drawing later.’ Salim smiles at the clear space she has in mind. The notebook is still with Mina; she hasn't put it down."
        "Mina agreed to a small drawing in her notebook."
        :after #("make-plan") :group "surface-choice"
        :pattern "choose the notebook with ?thing")

      (Beat "notebook-place" "open-notebook" mina.id
        "Mina puts her blue notebook on the drawing board and opens it to a clean page. She smooths the paper with her hand, leaving room on both sides. The torn sheet stays on the paving. ‘Begin here,’ she says, pointing near the middle of the page. Salim bends to see, but Mina asks you to take the pencil."
        "Mina placed her notebook open on the board."
        :after #("choose-notebook")
        :reveal #(#(notebook.id board))
        :pattern "open the notebook with ?thing")

      (Beat "notebook-line" "draw-notebook-line" mina.id
        "You draw a short mark, stop, and draw another. Mina watches the space between them. ‘Now the turn can start,’ she says. You join the marks with a light curve on her page. Salim begins to suggest a longer line, but he sees Mina shake her head. There is still plenty of clean paper around your drawing."
        "You drew the line on a page of Mina's notebook."
        :after #("notebook-place")
        :pattern "draw the line with ?thing")

      (Beat "notebook-end" "finish-notebook" mina.id
        "Mina studies your line, then traces its path just above the paper. ‘You stopped before the turn,’ she says. ‘That gave you time to see it.’ Salim looks from her hand to your drawing. ‘I'll try it that way next time.’ Mina leaves the notebook open on the board so he can see the small curve."
        "Mina left the notebook open with the new line visible."
        :after #("notebook-line")
        :pattern "finish the notebook lesson with ?thing")

      (Beat "count-pauses" "count-pauses" mina.id
        "Mina taps the air once, waits, and taps it again. ‘The wait is part of it,’ she says. She lets you try the same count. Your second tap comes early, and she gives you a quick smile rather than correcting it for you. You try again, leaving a little more space between the two movements."
        "Mina demonstrated a pause between marks."
        :after #("invite")
        :pattern "count the pauses with ?thing")

      (Beat "salim-mistake" "ask-about-rub" salim.id
        "‘I thought rubbing would bring the line out,’ Salim says. He rubs a finger and thumb together, remembering the movement. ‘I didn't see the paper catch until it slipped.’ He looks at Mina. ‘You noticed where it went wrong before I did.’ Mina says the edge of the board caught the paper, not his voice."
        "Salim explained his mistaken suggestion."
        :after #("quick-rub")
        :pattern "ask ?thing about the rub")

      (Beat "notebook-owner" "ask-notebook-owner" mina.id
        "Mina says the blue notebook is hers. ‘I use it for drawings and things I want to remember,’ she says. ‘If someone wants to use it, I want them to ask me.’ Salim says he knows she likes to keep space for more than one thing on a page. Mina says that depends on the drawing."
        "Mina explained how she uses her notebook."
        :after #("invite")
        :pattern "ask ?thing about her notebook")

      (Beat "study-corner" "study-corner" corner
        "You crouch by the little piece of paper. A dark bit of line runs to its torn edge, but there isn't enough of the turn on it to tell you the whole shape. Mina watches from beside you. ‘It was only a small piece,’ she says, ‘but it was the piece we needed to see.’ You leave it on the paving."
        "The torn corner alone does not show the whole turn."
        :after #("notice")
        :pattern "study the small ?thing")

      (Beat "steady-board" "steady-board" board
        "A small stone lies on the paving by the board. You set it at one edge of the board, where it will not cover the drawing space. Salim presses the other edge lightly, then lets go. ‘That won't mend the paper,’ he says. ‘No,’ Mina replies, ‘but it might stop the board moving while someone draws.’"
        "You moved the small stone onto the board."
        :after #("quick-rub")
        :reveal #(#(stone board))
        :pattern "steady the edge of ?thing")

      (Beat "shape-talk" "ask-about-shape" mina.id
        "‘The turn isn't a corner like a box,’ Mina says. She makes a square in the air, then a softer bend beside it. ‘See? You can change direction without making a point.’ Salim tries both shapes with his finger. ‘The second one is the bed,’ he says. Mina asks you which movement feels slower to make."
        "Mina compared a sharp corner with a gentle bend."
        :after #("listen")
        :pattern "ask ?thing about the shape")

      (Beat "salim-wait" "ask-about-waiting" salim.id
        "Salim laughs softly when you ask him about waiting. ‘I like a job I can finish with my hands. Standing still is harder.’ Mina holds up two fingers, leaving a space between them. ‘That's where you wait,’ she says. He looks at the space and counts under his breath, then opens his hands."
        "Salim tried Mina's way of allowing a pause."
        :after #("listen")
        :pattern "ask ?thing about waiting")

      (Beat "light-talk" "compare-light" mina.id
        "Mina holds a hand over the board, then moves it away. The light changes across the drawing space. ‘A faint line isn't always gone,’ she says. ‘Sometimes you need to move your head to see it.’ Salim shifts to one side and squints. Mina asks you to try looking from the other side, without rubbing anything."
        "Mina showed how a change of view can make a faint line easier to see."
        :after #("notice")
        :pattern "compare the light with ?thing"))
    :rooms [street.id bed.id home.id]
    :closed [home.id]
    :cast {mina.id street.id salim.id street.id}
    :props {notebook.id mina.id
            board street.id
            paving street.id
            sheet board
            corner None
            pencil board
            stone paving
            edge bed.id}
    :local {board (Entity "feature" "the drawing board" #("board")
                    "A small board with a flat drawing space.")
            paving (Entity "feature" "the paving" #("ground")
                     "The paved surface beside the board.")
            sheet (Entity "feature" "the drawing sheet" #("sheet" "paper")
                    "A sheet of paper with a dark line on it.")
            corner (Entity "feature" "the torn corner" #("corner")
                     "A small piece of paper with a bit of dark line.")
            pencil (Entity "feature" "the pencil" #("pencil")
                     "A pencil for making dark marks.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small, flat stone.")
            edge (Entity "feature" "the bed edge" #("bed edge" "edge")
                   "The wooden edge of Garden Bed Three runs beside the gravel path.")}
    :fixtures [notebook.id board paving sheet corner pencil stone edge]
    :open-holders {board "on" paving "on"}
    :aliases {mina.id #("mina")
              salim.id #("salim")
              notebook.id #("notebook")
              bed.id #("garden bed three" "bed three")
              street.id #("alder close")}
    :answers {"where is minas notebook" notebook-place
              "where is the drawing sheet" sheet-place
              "what happened to the corner" corner-state
              "how is the lesson going" lesson-state
              "what did mina decide" mina-plan
              "what did salim see" salim-view
              "what is on the board" board-state}
    :village v))

(setv common
  #("invite mina to teach"
    "what happened to the corner"
    "rub the line on board"
    "what happened to the corner"
    "notice the tear with mina"
    "listen to the lesson from mina"
    "discuss the drawing with mina"))

(setv walkthroughs
  {"sheet-end"
    (+ common
       #("choose the torn sheet with mina"
         "go to garden bed three"
         "compare the bend at bed edge"
         "go to alder close"
         "return the sheet with mina"
         "finish the sheet lesson with mina"))
   "notebook-end"
    (+ common
       #("choose the notebook with mina"
         "open the notebook with mina"
         "draw the line with mina"
         "finish the notebook lesson with mina"))})

(setv optional-walkthroughs
  {"sheet-end"
    #("invite mina to teach"
      "count the pauses with mina"
      "ask mina about her notebook"
      "rub the line on board"
      "ask salim about the rub"
      "steady the edge of board"
      "notice the tear with mina"
      "study the small corner"
      "compare the light with mina"
      "listen to the lesson from mina"
      "ask mina about the shape"
      "ask salim about waiting"
      "discuss the drawing with mina"
      "choose the torn sheet with mina"
      "go to garden bed three"
      "compare the bend at bed edge"
      "go to alder close"
      "return the sheet with mina"
      "finish the sheet lesson with mina")
   "notebook-end"
    #("invite mina to teach"
      "ask mina about her notebook"
      "rub the line on board"
      "notice the tear with mina"
      "listen to the lesson from mina"
      "discuss the drawing with mina"
      "choose the notebook with mina"
      "open the notebook with mina"
      "draw the line with mina"
      "ask salim about the rub"
      "ask mina about the shape"
      "ask salim about waiting"
      "finish the notebook lesson with mina")})
