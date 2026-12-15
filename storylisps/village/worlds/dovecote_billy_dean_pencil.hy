"Tim gives a lesson in lines on Stone Arch."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "billy-dean-pencil")
      billy (v.fact "billy-dean")
      tim (v.fact "tim-dean")
      cora (v.fact "cora-yu")
      home (v.fact "dovecote-27-stone-arch")
      street (v.fact "stone-arch"))

(assert (and (= (pencil.one "owner") billy.id)
             (pencil.allowed? "lend" billy.id)))
(assert (= (pencil.attribute "base") "wood"))
(assert (and (= (get tim.fields "pronouns") "he")
             (= (get cora.fields "pronouns") "she")))
(assert (= (get home.fields "access") "family"))
(assert (= (street.attribute "access") "open"))

(setv entry-room street.id
      anchor-facts #("billy-dean-pencil" "billy-dean" "tim-dean"
                     "cora-yu" "dovecote-27-stone-arch" "stone-arch")
      board "line-lesson-board"
      tray "line-lesson-tray"
      sheet "line-lesson-sheet"
      dark "line-lesson-dark-stroke"
      dots "line-lesson-dots"
      strip "line-lesson-strip")

(defn pencil-place [w]
  (at-item w pencil.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn first-try [w]
  (cond
    (in "try-dark" w.story)
      "Cora first drew a dark line. The sheet slipped and the line bent."
    (in "try-dots" w.story)
      "Cora first made a row of light dots, with gaps between them."
    True "Cora hasn't tried a line yet."))

(defn sheet-marks [w]
  (cond
    (in "lay-strip" w.story)
      "The sheet has Cora's light dots on it, with Tim's narrow strip alongside them."
    (in "try-dots" w.story)
      "The sheet has Cora's light dots on it. The gaps are still visible."
    (in "try-dark" w.story)
      "The sheet has Cora's dark, bent line on it."
    True "The drawing sheet has no marks yet."))

(defn lesson-state [w]
  (cond
    (in "slide-sheet" w.story)
      "Tim used the bend to show where the sheet slipped. He asked for the sheet to be moved onto the tray."
    (in "follow-tilt" w.story)
      "Tim has used the bend to show where the sheet slipped; he hasn't asked for it to be moved yet."
    (in "lay-strip" w.story)
      "Tim has placed a narrow strip alongside the dots, using the gaps to see its edge."
    (in "compare-gaps" w.story)
      "Tim has shown how the gaps let an edge be seen between the dots."
    (in "try-dark" w.story)
      "Cora's dark line bent. Tim hasn't shown her what he sees in it yet."
    (in "try-dots" w.story)
      "Cora's dots have gaps. Tim hasn't shown her what he sees in them yet."
    True "Tim wants Cora to try a line before he teaches her."))

(defn loan-state [w]
  (if (in "lend-pencil" w.story)
    "Billy lent you his pencil for Cora's lesson and asked for it back afterward."
    "Billy hasn't lent his pencil for the lesson yet."))

(setv story-type
  (connected-story
    "The Line That Moved"
    street.id
    "A sheet jumps in the breeze and lands in a tray on Stone Arch. Cora catches the tray before it tips. ‘I only wanted a straight line!’ she says. Tim, usually quiet, has an idea, but he wants to see her try first. Billy has brought his pencil out from home. There is a small board beside the tray, and plenty of room on the public street."
    "Help Tim teach Cora from the line she actually makes."
    {"dark-end" #("line-on-tray"
                  "The bent line stays visible on the sheet in the tray. Billy has his pencil back.")
     "dots-end" #("dots-and-strip"
                  "The dotted sheet stays on the board with the strip alongside it. Billy has his pencil back.")}
    #(
      (Beat "hear-tim" "hear-tim" tim.id
        "Tim reaches for the sheet, then stops with his hand above it. ‘Cora, show me how you'd start,’ he says quietly. Billy begins to suggest a ruler, but Tim shakes his head. ‘Not yet. I want to see what the pencil does first.’ Cora gives Tim a surprised smile. She asks you to stay near the paper while she tries."
        "Tim wants Cora's first attempt to guide his lesson."
        :pattern "listen to ?thing about the lesson")

      (Beat "lend-pencil" "lend-pencil" billy.id
        "Billy rolls the gray pencil between his fingers. ‘It's mine, and I usually keep it at my desk,’ he says. ‘I'll lend it to you for this. Cora can use it while you help her; I'd like it back when you're done.’ He places the light wooden pencil in your hand. Tim watches the paper rather than reaching for the pencil."
        "Billy lent the visitor his pencil for the lesson."
        :after #("hear-tim")
        :reveal #(#(pencil.id "pack"))
        :pattern "ask ?thing to lend the pencil")

      (Beat "steady-sheet" "steady-sheet" sheet
        "You lift the sheet from the tray and set it on the board. The paper makes a soft sound against the wood. Cora holds one corner with a fingertip, leaving the rest free. ‘I'm ready,’ she says, though she keeps looking at Tim. He points to the open space on the sheet and asks her to begin in a way she likes."
        "The visitor moved the sheet from the tray onto the board."
        :after #("lend-pencil")
        :carry #(pencil.id)
        :reveal #(#(sheet board))
        :pattern "steady ?thing on the board")

      (Beat "try-dark" "try-dark" cora.id
        "You hand Cora the pencil. She presses hard and draws one dark line. Halfway across, the sheet slips beneath her finger and the line bends. ‘Oh, that's bad,’ she says. She sets the pencil on the board and pulls her hand back. Tim leans close. The bend has left a clear sign of just where the paper began to move."
        "Cora drew a dark line; the sheet slipped and the line bent."
        :after #("steady-sheet")
        :carry #(pencil.id)
        :reveal #(#(pencil.id board) #(dark sheet))
        :group "first-line"
        :pattern "try a dark line with ?thing")

      (Beat "follow-tilt" "follow-tilt" tim.id
        "Tim follows the dark line with a finger held just above the sheet. ‘See this turn? Your hand was going on, but the paper went sideways.’ Cora traces the air beside him. She had thought her hand alone made the bend. Billy stops himself from reaching over them. ‘I can see it now too,’ he says, in his low voice."
        "Tim showed Cora what the bend revealed about the moving paper."
        :after #("try-dark")
        :pattern "follow the tilt with ?thing")

      (Beat "slide-sheet" "slide-sheet" tim.id
        "‘Could you slide it into the tray?’ Tim asks you. You lift the sheet onto the tray, keeping the dark line face up. The tray's low rim gives the paper an edge to rest against. Cora touches the rim, then points to the bend. ‘So it wasn't just my hand.’ Tim nods. The pencil remains on the board beside the empty space."
        "The visitor moved the marked sheet onto the tray."
        :after #("follow-tilt")
        :reveal #(#(sheet tray))
        :pattern "slide the sheet with ?thing")

      (Beat "dark-end" "dark-end" billy.id
        "You return the pencil from the board to Billy. He holds it while Cora and Tim study the sheet in the tray. ‘I wanted a straight line,’ Cora says, ‘but that turn showed me the paper moved.’ Tim smiles. ‘Next time we can start with the edge of the tray.’ Billy asks Tim to show him the bend once more."
        "Billy received his pencil; the bent line remains on the tray."
        :after #("slide-sheet")
        :reveal #(#(pencil.id billy.id))
        :pattern "finish the dark lesson with ?thing")

      (Beat "try-dots" "try-dots" cora.id
        "You hand Cora the pencil. She makes a row of light dots, lifting the point between each one, then sets the pencil on the board. ‘It isn't even a line,’ she says. The dots have gaps, and one sits a little high. Tim studies them without filling any in. ‘Wait,’ he says. ‘Those spaces may help us see something.’"
        "Cora made a row of light dots with gaps."
        :after #("steady-sheet")
        :carry #(pencil.id)
        :reveal #(#(pencil.id board) #(dots sheet))
        :group "first-line"
        :pattern "try a dotted line with ?thing")

      (Beat "compare-gaps" "compare-gaps" tim.id
        "Tim points between two dots. ‘If we put an edge beside them, we can see the edge through the gaps. A dark line could cover it.’ Cora bends down until her eyes are close to the paper. ‘Even the high one shows me something,’ she says. Billy grins, but waits for Tim to go on. The dots remain just as Cora made them."
        "Tim showed Cora how the gaps can make an edge easier to see."
        :after #("try-dots")
        :pattern "compare the gaps with ?thing")

      (Beat "lay-strip" "lay-strip" tim.id
        "Tim takes a narrow paper strip from his pocket and gives it to you. At his direction, you lay it on the sheet beside the dots. Its edge shows in the gaps. Cora points to the dot above the edge and the others near it. ‘I can see which one went high,’ she says. Tim leaves the strip where you placed it."
        "The visitor placed Tim's strip alongside Cora's dots."
        :after #("compare-gaps")
        :reveal #(#(strip sheet))
        :pattern "lay the strip with ?thing")

      (Beat "dots-end" "dots-end" billy.id
        "You return the pencil from the board to Billy. Cora leaves her dotted sheet on the board, with the strip beside the marks. ‘I thought the gaps were the bad part,’ she says. Tim points to one. ‘They let us see the edge.’ Billy holds his pencil and asks Cora to show him the high dot; she finds it at once."
        "Billy received his pencil; the dots and strip remain on the board."
        :after #("lay-strip")
        :reveal #(#(pencil.id billy.id))
        :pattern "finish the dotted lesson with ?thing")

      (Beat "pencil-wood" "pencil-wood" billy.id
        "Billy tells you the pencil is wood under its gray outside. ‘It's light, but I can hold it firmly,’ he says. He shows you the shape of his hand without taking the pencil back. Cora tries the same grip in the air, then makes her fingers loose again. ‘You can find your own way to hold it,’ Billy tells her."
        "Billy described his wooden pencil and his grip."
        :after #("lend-pencil")
        :pattern "ask ?thing about the wood")

      (Beat "cora-wish" "cora-wish" cora.id
        "‘I want a line that goes where I mean it to,’ Cora says. She draws a long line in the air with one finger and then a very short one. ‘This one is for a little house. This one is for a very big door.’ Tim asks which she would draw first. Cora changes her mind twice and laughs."
        "Cora described the lines she wants to draw."
        :after #("hear-tim")
        :pattern "ask ?thing about drawing")

      (Beat "tim-teaching" "tim-teaching" tim.id
        "Tim speaks so softly that Billy bends closer to hear. ‘When someone tells me every step before I start, I forget half of it,’ Tim says. ‘I'd rather see what happens and work from there.’ Cora asks whether he has a whole lesson ready. ‘Only the first bit,’ he says, and gives her a quick smile."
        "Tim explained why he wants to see a first attempt."
        :after #("hear-tim")
        :pattern "ask ?thing about teaching")

      (Beat "board-feel" "board-feel" board
        "You run a fingertip along the board's edge. Its face is flat, and there is room for the sheet without folding it. Billy points out a little grain in the wood. ‘Not every piece feels the same,’ he says. Cora feels the edge too, then holds up her finger as though the grain might have left a mark on it."
        "The visitor felt the board and its wooden edge."
        :after #("hear-tim")
        :pattern "feel the edge of ?thing")

      (Beat "billy-work" "billy-work" billy.id
        "Billy says he visits the frame shop and likes seeing how pieces fit at their corners. ‘I can spend a long time on an edge,’ he says. ‘But Tim has the lesson today.’ He folds his arms and steps back enough for Cora to see the board. Tim looks up at him, surprised for a moment, then turns back to Cora."
        "Billy gave Tim room to lead the lesson."
        :after #("hear-tim")
        :pattern "ask ?thing about frames")

      (Beat "dots-memory" "dots-memory" cora.id
        "Cora holds a finger above the place where she first made the dots. ‘I lifted the pencil each time because I was afraid of going too far,’ she says. ‘I didn't plan the gaps for Tim's strip.’ Tim says that is why he wanted to see her try. Cora is pleased that something she didn't plan gave them an idea."
        "Cora recalled why she made separate dots."
        :after #("try-dots")
        :pattern "ask ?thing about the dots")

      (Beat "bend-memory" "bend-memory" tim.id
        "Tim recalls the moment the dark line turned. ‘Cora's hand kept going, and the paper slipped under her finger,’ he says. ‘The turn gave us a place to start looking.’ Cora says she remembers the little sound the paper made. Billy tries to copy it with his mouth, so badly that both children laugh."
        "Tim recalled what he saw when the line bent."
        :after #("try-dark")
        :pattern "ask ?thing about the bend")

      (Beat "tray-rim" "tray-rim" tray
        "You tap the tray's low rim. It answers with a hollow sound, quite different from the board. Cora taps it once too, then tries the board and listens. ‘That one's lower,’ she says. Billy gives each a gentle tap and lets her compare them again. Tim watches her hands and waits until the sounds have stopped."
        "The visitor and Cora compared the sounds of tray and board."
        :after #("hear-tim")
        :pattern "tap the rim of ?thing")

      (Beat "paper-talk" "paper-talk" tim.id
        "Tim holds his hands a little way apart. ‘A sheet can move even when one corner is held,’ he says. Cora puts a finger down in the air and lets her other hand slide beneath it. ‘Like that?’ Tim nods. Billy watches the small play of their hands and does not try to finish Tim's explanation for him."
        "Tim explained that holding one corner may not stop a sheet moving."
        :after #("steady-sheet")
        :pattern "ask ?thing about the paper")

      (Beat "return-talk" "return-talk" billy.id
        "‘When you're done, please give my pencil back to me,’ Billy says. ‘I brought it out for this, and I want to put it away later.’ Cora asks if a pencil can have a rest after drawing. ‘This one really can,’ Billy says. He makes a tiny pillow with his hands, and Cora pretends to tuck the pencil in."
        "Billy said he wants his pencil back after the lesson."
        :after #("lend-pencil")
        :pattern "ask ?thing about returning it")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {billy.id street.id tim.id street.id cora.id street.id}
    :props {pencil.id billy.id
            board street.id
            tray street.id
            sheet tray
            dark None
            dots None
            strip None}
    :local {board (Entity "feature" "the small board" #("board")
                    "A small wooden board with a flat face and room for a sheet.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a low rim.")
            sheet (Entity "feature" "the drawing sheet" #("sheet" "paper")
                    "A sheet of paper with room for a line.")
            dark (Entity "feature" "the dark stroke" #("dark line" "stroke")
                   "A dark line bends where the sheet slipped.")
            dots (Entity "feature" "the light dots" #("dots")
                   "A row of light dots has gaps, and one dot sits high.")
            strip (Entity "feature" "the narrow strip" #("strip")
                    "A narrow strip of paper with a straight edge.")}
    :fixtures [pencil.id board tray sheet dark dots strip]
    :open-holders {board "on" tray "on" sheet "on"}
    :aliases {billy.id #("billy") tim.id #("tim") cora.id #("cora")
              pencil.id #("pencil")}
    :answers {"where is the pencil" pencil-place
              "where is the sheet" sheet-place
              "what did cora try" first-try
              "what is on the sheet" sheet-marks
              "what is tim teaching" lesson-state
              "what did billy agree" loan-state}
    :village v))

(setv common
  #("listen to tim about the lesson"
    "ask billy to lend the pencil"
    "steady sheet on the board"))

(setv walkthroughs
  {"dark-end"
    (+ common #("try a dark line with cora"
                "follow the tilt with tim"
                "slide the sheet with tim"
                "finish the dark lesson with billy"))
   "dots-end"
    (+ common #("try a dotted line with cora"
                "compare the gaps with tim"
                "lay the strip with tim"
                "finish the dotted lesson with billy"))})

(setv optional-walkthroughs
  {"dots-end"
    (+ common #("ask billy about the wood"
                "ask cora about drawing"
                "ask tim about teaching"
                "feel the edge of board"
                "ask billy about frames"
                "tap the rim of tray"
                "ask tim about the paper"
                "ask billy about returning it"
                "try a dotted line with cora"
                "compare the gaps with tim"
                "lay the strip with tim"
                "ask cora about the dots"
                "finish the dotted lesson with billy"))
   "dark-end"
    (+ common #("ask tim about teaching"
                "try a dark line with cora"
                "follow the tilt with tim"
                "slide the sheet with tim"
                "ask tim about the bend"
                "finish the dark lesson with billy"))})
