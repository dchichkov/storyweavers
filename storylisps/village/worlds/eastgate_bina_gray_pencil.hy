"A sheet, a small turn, and Sprig's own way."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      pencil (v.fact "bina-gray-pencil")
      bina (v.fact "bina-gray")
      nia (v.fact "nia-gray")
      home (v.fact "eastgate-27-gravel-cross")
      road (v.fact "gravel-cross"))

(assert (= (pencil.attribute "base") "wood"))
(assert (and (= (pencil.one "owner") bina.id)
             (pencil.allowed? "lend" bina.id)))
(assert (and (= (get bina.fields "pronouns") "she")
             (= (get nia.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (and (= (road.attribute "access") "open")
             (in "east-avenue" (road.targets "joins"))
             (in "eastgate-sprig" (bina.targets "pets"))))

(setv entry-room road.id
      anchor-facts #("bina-gray-pencil" "bina-gray" "nia-gray"
                     "eastgate-27-gravel-cross" "gravel-cross")
      sprig "pencil-turn-sprig"
      sheet "pencil-turn-sheet"
      mat "pencil-turn-mat"
      tray "pencil-turn-tray"
      board "pencil-turn-board"
      stone "pencil-turn-stone"
      marks "pencil-turn-marks")

(defn sheet-place [w] (at-item w sheet))
(defn pencil-place [w] (at-item w pencil.id))
(defn sprig-place [w] (at-item w sprig))
(defn board-place [w] (at-item w board))

(defn sheet-state [w]
  (cond
    (in "draw-turn" w.story)
    "The sheet has a pencil line showing Sprig's turn. The line is still on the sheet."
    (= (.get w.positions sprig) sheet)
    "Sprig is on the sheet. It has no line on it yet."
    True
    "There is no line on the sheet yet."))

(defn try-state [w]
  (cond
    (in "route-try" w.story)
    "Sprig stepped onto the board after the sheet was moved to the tray. The first call did not bring Sprig across."
    (in "draw-turn" w.story)
    "The first call did not bring Sprig across. The visitor has drawn the turn Sprig made instead."
    (in "first-call" w.story)
    "Nia called Sprig across, but Sprig stayed on the sheet. The next try has not shown a new step across."
    (in "sprig-choice" w.story)
    "Sprig stepped onto the sheet instead of going around it. Nia has not called Sprig across yet."
    True
    "Nia and Bina have not yet seen what Sprig will do with the sheet."))

(defn plan-state [w]
  (cond
    (in "choose-draw" w.story)
    "Bina and Nia chose to draw the turn. They did not choose the board route."
    (in "choose-route" w.story)
    "Bina and Nia chose to make a route with the board. They did not choose to draw the turn."
    (in "compare" w.story)
    "They can draw the turn Sprig made, or make a different route with the board. Neither plan has been chosen."
    True
    "They have not chosen how to prepare the next try."))

(setv story-type
  (connected-story
    "Sprig Chooses the Paper"
    road.id
    "On Gravel Cross, Sprig reaches for the sheet in Nia's hands before she can lay it down. Bina catches one corner as it flaps. She has brought her pencil outside to draw a little path, and Nia wants Sprig to try it. A mat, a tray and a short board wait beside them on the paved street. ‘That wasn't the start I had in mind,’ Nia says."
    "See what Sprig chooses, then help Bina and Nia prepare a different next try."
    {"draw-end" #("turn-on-paper"
                  "The pencil line remains on the sheet, and Bina has her pencil again.")
     "route-end" #("board-on-mat"
                   "The sheet rests on the tray, and Sprig has stepped onto the board.")}
    #(
      (Beat "spread" "spread-sheet" nia.id
        "Nia kneels and spreads the sheet on the mat. Its corners lift in the light air, but the middle lies flat. ‘There,’ she says. ‘Sprig can go around it, and Bina can draw the way afterward.’ Bina holds her pencil in one hand and watches Sprig rather than putting a mark on the paper. Nia moves her hands clear."
        "Nia placed the sheet on the mat."
        :reveal #(#(sheet mat))
        :pattern "spread the sheet with ?thing")

      (Beat "sprig-choice" "watch-sprig-choice" nia.id
        "Sprig goes straight to the sheet, puts both front feet on it, and then steps right into the middle. The paper gives a little crackle. Nia's mouth opens. ‘Around it, Sprig! Not on it!’ Bina's quiet laugh is short and surprised. She keeps the pencil in her hand. Sprig stands on the paper, looking back at them."
        "Sprig stepped onto the sheet instead of going around it."
        :after #("spread")
        :reveal #(#(sprig sheet))
        :pattern "watch sprig with ?thing")

      (Beat "first-call" "invite-first-crossing" nia.id
        "Nia stands on the far side of the mat and calls, ‘Come this way, Sprig.’ She pats her knee and waits. Sprig turns to look at her but stays on the sheet. ‘I thought the paper would leave a clear way around,’ Nia says. ‘I didn't think Sprig would stand in the middle.’ Bina keeps watching; the call has not moved Sprig."
        "Nia's first call did not bring Sprig across."
        :after #("sprig-choice")
        :pattern "invite sprig across with ?thing")

      (Beat "listen" "hear-bina-notice" bina.id
        "Bina crouches where she can see the edge of the paper. ‘The turn was before Sprig stepped on it,’ she says. ‘I nearly drew the way we wanted instead of the way Sprig went.’ Nia looks at the clear space beside the mat. ‘And I nearly called again without changing anything.’ They leave Sprig time to stand and look."
        "Bina noticed the difference between the planned path and Sprig's turn."
        :after #("first-call")
        :pattern "hear what happened from ?thing")

      (Beat "compare" "compare-next-tries" bina.id
        "Bina points to the tray, then to the short board. ‘We could draw the turn we saw, once Sprig has room to step off. Or we could move the sheet and lay a different way across the mat.’ Nia likes the idea of another try. ‘A drawing can wait,’ she says, ‘but I want to know what Sprig chooses.’ Bina asks you to help decide."
        "Bina offered a drawing or a new board route."
        :after #("listen")
        :pattern "compare the next tries with ?thing")

      (Beat "choose-draw" "choose-drawing" bina.id
        "You suggest keeping a picture of the turn before trying another path. Bina nods. ‘The line can show what we saw, not what we hoped to see.’ Nia wants Sprig to choose the next step first. She points to a clear part of the mat and waits for your sign. The sheet, Sprig and pencil have not moved."
        "They chose to draw; nothing moved at the choice."
        :after #("compare")
        :group "next-try"
        :pattern "choose the drawing with ?thing")

      (Beat "clear-for-drawing" "invite-off-for-drawing" nia.id
        "You point to the clear mat. Nia crouches there and softly calls Sprig by name. After a moment Sprig steps off the sheet and stands beside her. The paper settles with a faint rustle. ‘That was Sprig's step,’ Nia says, pleased. ‘Now the line won't have to go around any feet.’ Bina still holds her pencil."
        "Sprig stepped from the sheet onto the mat."
        :after #("choose-draw")
        :reveal #(#(sprig mat))
        :pattern "invite sprig off for the drawing with ?thing")

      (Beat "lend-pencil" "borrow-binas-pencil" bina.id
        "You ask to use Bina's pencil for the line. She places the small gray pencil in your hand. ‘Please give it back when you've finished,’ she says. The wood is light, and the round edge sits comfortably against your fingers. Nia points from the edge of the mat to the middle of the sheet, showing the turn she remembers."
        "Bina lent her pencil to the visitor."
        :after #("clear-for-drawing")
        :reveal #(#(pencil.id "pack"))
        :pattern "borrow the pencil from ?thing")

      (Beat "draw-turn" "sketch-sprigs-turn" sheet
        "You draw a line from the edge toward the middle, with a small turn where Nia saw Sprig change direction. The pencil makes a soft sound against the paper. ‘A turn, not a straight line,’ Nia says. Bina leans close enough to see the mark. Sprig stays on the mat while you lift the pencil from the sheet."
        "The visitor drew Sprig's turn on the sheet."
        :after #("lend-pencil")
        :carry #(pencil.id)
        :reveal #(#(marks sheet))
        :pattern "sketch the turn on ?thing")

      (Beat "return-pencil" "return-binas-pencil" bina.id
        "You return the pencil to Bina. She takes it and turns it in her hand, looking at the line rather than adding another. ‘I would have drawn around the paper,’ she says. ‘I'm glad you put in that turn.’ Nia bends to see it from the side where she was standing. The sheet stays on the mat."
        "Bina has her pencil back."
        :after #("draw-turn")
        :carry #(pencil.id)
        :reveal #(#(pencil.id bina.id))
        :pattern "return the pencil to ?thing")

      (Beat "draw-end" "finish-the-drawing" nia.id
        "Nia follows the line with a finger in the air, without touching the paper. ‘Here is where I thought Sprig would keep going,’ she says, stopping at the bend. ‘And here is where Sprig didn't.’ She grins at Bina. Sprig stands beside the sheet; the little line remains where everyone can see it."
        "The drawing remains on the sheet."
        :after #("return-pencil")
        :pattern "finish the drawing with ?thing")

      (Beat "choose-route" "choose-board-route" nia.id
        "You suggest making a new way with the short board. Nia's face lights up. ‘Then we can see if Sprig wants to use it.’ Bina agrees to keep her pencil for now; no one needs a line to set the board in place. Sprig is still on the sheet, and the board is still beside the mat. The choice has not moved either one."
        "They chose the board route; nothing moved at the choice."
        :after #("compare")
        :group "next-try"
        :pattern "choose the board route with ?thing")

      (Beat "clear-for-route" "invite-off-for-route" nia.id
        "You show Nia the clear side of the mat. She crouches and calls Sprig over, leaving the sheet where it is. Sprig pauses, then steps off the paper and onto the mat beside her. ‘Good, now we can move it,’ Nia says. Bina keeps the pencil in her hand and makes room for you to reach the sheet."
        "Sprig stepped from the sheet onto the mat."
        :after #("choose-route")
        :reveal #(#(sprig mat))
        :pattern "invite sprig off for the route with ?thing")

      (Beat "move-sheet" "shift-sheet-to-tray" sheet
        "You lift the sheet by two corners and lay it flat on the tray. It makes a dry sound as it settles. The middle of the mat is clear of paper now, although Sprig still stands at one side. Nia looks from the mat to the board. ‘That's more space than I thought we had,’ she says."
        "The visitor moved the sheet from the mat to the tray."
        :after #("clear-for-route")
        :reveal #(#(sheet tray))
        :pattern "shift the paper to the tray with ?thing")

      (Beat "lay-board" "lay-board-across" board
        "You lift the short board and lay it across the clear part of the mat. One end is near Nia; the other points toward the place where Sprig stood on the paper. Bina presses the end with a finger and lets go. It stays flat. ‘A different surface, too,’ she says. ‘Let's see rather than guess.’"
        "The visitor laid the board on the mat."
        :after #("move-sheet")
        :reveal #(#(board mat))
        :pattern "lay the route with ?thing")

      (Beat "route-try" "invite-board-step" nia.id
        "Nia moves to the end of the board and calls Sprig once. Sprig looks at her, comes forward and puts a foot on the board. Then Sprig steps up onto it. Nia gives a little clap. ‘Not the paper this time!’ Bina smiles, but waits to see what happens next. Sprig is standing on the board, not yet across it."
        "Sprig stepped onto the board but has not crossed it."
        :after #("lay-board")
        :reveal #(#(sprig board))
        :pattern "invite a board step with ?thing")

      (Beat "route-end" "finish-board-try" bina.id
        "Bina holds out her hand to stop Nia from calling again just yet. ‘We got a step onto it,’ she says. ‘Let's leave the next step to Sprig.’ Nia settles beside the mat and watches. The sheet is on the tray, the board is on the mat, and Sprig stands on the board with room to turn."
        "The new route stays in place for Sprig."
        :after #("route-try")
        :pattern "finish the board try with ?thing")

      (Beat "pencil-talk" "ask-pencil-care" bina.id
        "Bina describes her small gray pencil. ‘It's wood, and I use it to write. If you want to use it, ask me first.’ She rubs her thumb and finger together. ‘I like being able to feel where the edge is. A light line is enough for a little picture; it doesn't need a great deal of pressure.’"
        "Bina described her pencil and how she uses it."
        :pattern "ask ?thing about her pencil")

      (Beat "witness-talk" "ask-nia-witness" nia.id
        "Nia holds one hand out flat and walks two fingers toward its middle. ‘Sprig came in from this side, then turned here. I was looking for a way around, so I almost missed it.’ She tries the little turn again. ‘I saw that before I called. I didn't see a whole crossing then, because Sprig stayed on the paper.’"
        "Nia described the turn she saw before her first call."
        :after #("first-call")
        :pattern "ask ?thing about the first turn")

      (Beat "idea-talk" "ask-bina-ideas" bina.id
        "‘A line and a board tell us different things,’ Bina says. ‘A line can keep what we saw. A board gives Sprig something else to step on.’ She smiles at Nia. ‘Neither one can tell Sprig where to put a foot.’ Nia answers, ‘I still want to see that foot move.’ Bina laughs. ‘So do I.’"
        "Bina explained what each kind of next try could do."
        :after #("compare")
        :pattern "ask ?thing about the two ideas")

      (Beat "steady-tray" "weight-tray-corner" stone
        "You set the small stone on a corner of the tray. It gives a quiet tap and stays there. ‘That corner was lifting,’ Nia says. She tests the other corner with a fingertip and lets it go. The tray has room beside the stone for the sheet; nothing has been put on top of the paper."
        "The visitor placed the stone on the tray."
        :after #("compare")
        :reveal #(#(stone tray))
        :pattern "weight the tray with ?thing")
      )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {bina.id road.id nia.id road.id}
    :props {pencil.id bina.id
            sprig road.id
            sheet nia.id
            mat road.id
            tray road.id
            board road.id
            stone road.id
            marks None}
    :local {sprig (Entity "feature" "Sprig" #("sprig")
                    "Sprig is Bina's pet, with a quick way of turning toward a new thing.")
            sheet (Entity "feature" "the paper sheet" #("sheet" "paper")
                    "A small sheet of paper, light enough for its corners to lift.")
            mat (Entity "feature" "the flat mat" #("mat")
                  "A flat mat with space for a sheet or a short board.")
            tray (Entity "feature" "the shallow tray" #("tray")
                   "A shallow tray with a broad flat middle.")
            board (Entity "feature" "the short board" #("board")
                    "A short, flat board with room for a small foot.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small stone, heavy enough to hold a corner of the tray.")
            marks (Entity "feature" "the pencil line" #("line" "marks")
                    "A light pencil line with a turn in it.")}
    :fixtures [pencil.id sprig sheet mat tray board stone marks]
    :open-holders {mat "on" tray "on" sheet "on" board "on"}
    :aliases {bina.id #("bina") nia.id #("nia") pencil.id #("pencil")}
    :answers {"where is the sheet" sheet-place
              "where is binas pencil" pencil-place
              "where is sprig" sprig-place
              "where is the board" board-place
              "what is on the sheet" sheet-state
              "what did sprig do" try-state
              "what is the plan" plan-state}
    :village v))

(setv q-sheet "where is the sheet"
      q-pencil "where is binas pencil"
      q-sprig "where is sprig"
      q-board "where is the board"
      q-marks "what is on the sheet"
      q-try "what did sprig do"
      q-plan "what is the plan")

(setv common
  #("spread the sheet with nia"
    "where is the sheet"
    "where is sprig"
    "watch sprig with nia"
    "where is the sheet"
    "where is sprig"
    "what is on the sheet"
    "invite sprig across with nia"
    "what did sprig do"
    "hear what happened from bina"
    "compare the next tries with bina"
    "what is the plan"))

(setv drawing
  #("choose the drawing with bina"
    "what is the plan"
    "where is sprig"
    "where is the sheet"
    "invite sprig off for the drawing with nia"
    "where is sprig"
    "where is the sheet"
    "where is binas pencil"
    "borrow the pencil from bina"
    "where is binas pencil"
    "what is on the sheet"
    "sketch the turn on sheet"
    "what is on the sheet"
    "where is binas pencil"
    "return the pencil to bina"
    "where is binas pencil"
    "finish the drawing with nia"))

(setv route
  #("choose the board route with nia"
    "what is the plan"
    "where is sprig"
    "where is the sheet"
    "invite sprig off for the route with nia"
    "where is sprig"
    "where is the sheet"
    "shift the paper to the tray with sheet"
    "where is the sheet"
    "where is the board"
    "lay the route with board"
    "where is the board"
    "where is sprig"
    "invite a board step with nia"
    "where is sprig"
    "what did sprig do"
    "finish the board try with bina"))

(setv walkthroughs
  {"draw-end" (+ common drawing)
   "route-end" (+ common route)})

(setv optional-common
  #("spread the sheet with nia"
    "ask bina about her pencil"
    "watch sprig with nia"
    "invite sprig across with nia"
    "ask nia about the first turn"
    "hear what happened from bina"
    "compare the next tries with bina"
    "ask bina about the two ideas"
    "weight the tray with stone"
    "where is the sheet"
    "where is binas pencil"))

(setv optional-walkthroughs
  {"draw-end" (+ optional-common drawing)
   "route-end" (+ optional-common route)})
