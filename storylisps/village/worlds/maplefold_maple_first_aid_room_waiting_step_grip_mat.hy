"An unfinished arrow and a mat due back on Maple Drive."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "maple-first-aid-room-waiting-step-grip-mat")
      hall (v.fact "maple-first-aid-room")
      step (v.fact "maple-first-aid-room-waiting-step")
      road (v.fact "maple-drive")
      sami (v.fact "sami-park")
      tao (v.fact "tao-park")
      patch "arrow-work-patch"
      board "arrow-work-board"
      sheet "arrow-paper"
      ledge "arrow-low-ledge"
      shelf "arrow-high-shelf"
      wedge "arrow-wood-wedge"
      arrow "arrow-drawn-arrow")

(assert (= (mat.attribute "base") "rubber"))
(assert (and (= (mat.one "owner") hall.id)
             (= (mat.one "kept-at") step.id)))
(assert (and (mat.allowed? "lend" sami.id)
             (mat.allowed? "shift" sami.id)))
(assert (and (= (get step.fields "setting") "outside")
             (= (step.one "street") road.id)
             (= (road.attribute "access") "open")))
(assert (and (= (get sami.fields "pronouns") "he")
             (= (get tao.fields "pronouns") "he")))

(setv entry-room road.id
      anchor-facts #("maple-first-aid-room-waiting-step-grip-mat"
                     "maple-first-aid-room"
                     "maple-first-aid-room-waiting-step"
                     "maple-drive"
                     "sami-park"
                     "tao-park"))

(defn mat-place [w] (at-item w mat.id))
(defn paper-place [w] (at-item w sheet))
(defn board-place [w] (at-item w board))

(defn loan-state [w]
  (cond
    (in "extend-choice" w.story)
      "Sami agreed that the mat could stay with the work until the next bell."
    (in "return-choice" w.story)
      "Tao chose to return the mat now. Sami has not agreed to another loan."
    (in "due-time" w.story)
      "Sami lent the mat to Tao, but he asked for it back now."
    True
      "Sami lent the mat to Tao for the arrow. The time for returning it has not yet been discussed."))

(defn arrow-state [w]
  (cond
    (or (in "return-end" w.story) (in "extended-draw" w.story))
      "Tao has drawn the arrow on the paper."
    (in "slip" w.story)
      "The paper slipped when Tao lifted the board. The arrow is not drawn yet."
    True
      "The paper is blank. Tao has not drawn the arrow yet."))

(defn wedge-state [w]
  (cond
    (in "brace-board" w.story)
      "The wedge is on the low ledge, with the board on it."
    (in "find-wedge" w.story)
      "Tao found a wedge for the low ledge; it has not been fitted under the board."
    True
      "Tao has not brought out a wedge."))

(setv story-type
  (connected-story
    "Tao's Arrow and the Red Mat"
    road.id
    "A sheet of paper slides across a board as Tao lifts one edge. He catches his breath. The board rests on a red rubber mat on a clear patch by the Waiting Step; Sami lent the mat to him for a short job. Sami comes along the pavement, looking toward the mat. A low ledge stands nearby."
    "Help Tao finish his arrow while he and Sami decide what to do about the borrowed mat."
    {"return-end" #("arrow-with-wedge"
                    "The mat is back on its high shelf. Tao's arrow is on the board at the low ledge.")
     "extend-end" #("arrow-with-mat"
                    "The mat and board remain on the low ledge for the agreed extra time.")}
    #(
      (Beat "slip" "steady-paper" tao.id
        "You catch the edge of the board as Tao sets it down. The paper has already slid off onto the clear patch, but it hasn't reached the road. ‘I thought the mat would hold the paper too,’ he says. ‘It only held the board.’ He keeps his hand still now, watching the loose sheet rather than trying another quick lift."
        "Tao's paper slipped from the board."
        :reveal #(#(sheet patch))
        :pattern "steady the board with ?thing")

      (Beat "due-time" "hear-due-time" sami.id
        "Sami stops beside you. ‘I lent Tao the mat for this arrow, and I said I'd want it back now,’ he says. He wants it ready at the Waiting Step before he goes on with his work. Tao looks from the blank paper to the mat. ‘The arrow isn't done.’ Sami's bright voice grows softer: ‘Then let's find out what you need.’"
        "Sami asked for the borrowed mat back now."
        :after #("slip")
        :pattern "hear the time from ?thing")

      (Beat "recover-sheet" "smooth-sheet" tao.id
        "You lift the paper from the patch and smooth it back onto the board. Tao holds the opposite corners while you flatten a small curl with your palm. There is no arrow on it yet. ‘I was going to draw it big enough to see from here,’ he says. He points along the paper, then takes his finger away so you can see the whole space."
        "The paper is back on the board."
        :after #("due-time")
        :reveal #(#(sheet board))
        :pattern "smooth the paper with ?thing")

      (Beat "find-wedge" "find-wedge" tao.id
        "Tao reaches into his bag and brings out a small wooden wedge. He sets it on the patch. ‘I was keeping this for the board if the ground was uneven,’ he says. Sami turns it over with a finger. The thick end has a flat face; the thin end is almost a line. Neither of them moves the mat."
        "Tao brought out a wooden wedge."
        :after #("recover-sheet")
        :reveal #(#(wedge patch))
        :pattern "find the wedge with ?thing")

      (Beat "test-ledge" "test-ledge" tao.id
        "You and Tao press the wedge against the low ledge without moving the board. It rocks until Tao turns its flat face down. The ledge has a lip that could stop the thick end from sliding away. ‘That might hold the board at an angle,’ he says. ‘But I'd have to draw gently.’ Sami watches the test without reaching for the mat."
        "Tao found a possible way to brace the board."
        :after #("find-wedge")
        :pattern "test the ledge with ?thing")

      (Beat "compare" "weigh-options" sami.id
        "Sami crouches beside the patch. ‘I can put the mat back now, and you can try the wedge on the ledge,’ he tells Tao. ‘Or you can ask me for a little more time with it.’ Tao wants a clear arrow today, not a sheet covered in starts that go wrong. He asks you which plan to try. The board is still on the mat."
        "Sami offered a return or a request for more time."
        :after #("test-ledge")
        :pattern "weigh the plans with ?thing")

      (Beat "return-choice" "choose-return" tao.id
        "You point to the wedge and suggest returning the mat now. Tao nods. ‘All right. I can use the ledge if you help me get the board steady.’ Sami says he will put the mat away himself once the board is clear. For the moment the paper, board and mat remain where they are. Tao puts a hand near the board, ready to lift."
        "Tao chose to return the mat and try the wedge."
        :after #("compare")
        :group "mat-plan"
        :pattern "choose the wedge with ?thing")

      (Beat "return-mat" "return-mat" sami.id
        "Tao lifts the board with the paper still on it, and you help him set it on the patch. Sami picks up the red mat. He carries it to the Waiting Step and puts it on its high shelf. ‘There,’ he says, brushing his hands together. Tao looks at the bare patch where the mat was. ‘Now for the part I haven't tried.’"
        "Sami returned the mat to its shelf."
        :after #("return-choice")
        :reveal #(#(board patch) #(mat.id shelf))
        :pattern "return the mat with ?thing")

      (Beat "brace-board" "brace-board" tao.id
        "You set the wedge flat on the low ledge, its thick end against the lip. Tao brings the board and lowers it onto the wedge while you hold the wood in place. The paper stays on top. He presses one corner of the board, then another. It rocks a little until you turn the wedge; afterward it holds for his light touch."
        "The board rests on the wedge at the low ledge."
        :after #("return-mat")
        :reveal #(#(wedge ledge) #(board wedge))
        :pattern "brace the board with ?thing")

      (Beat "return-end" "draw-with-wedge" tao.id
        "Tao draws a long line, pauses, and adds two short lines at its end. You hold the board lightly while he works. The arrow points down the street, and the paper stays on the board. He leans back to look at it. ‘It looks like it knows where it's going,’ he says. Sami smiles. ‘One of us should.’"
        "Tao drew the arrow on the braced board."
        :after #("brace-board")
        :reveal #(#(arrow sheet))
        :pattern "draw on the wedge with ?thing")

      (Beat "extend-choice" "request-time" sami.id
        "You ask Sami whether Tao can keep the mat a little longer. Sami considers the blank paper and the low ledge. ‘Until the next bell,’ he says. ‘Then I'll put it back at the Waiting Step.’ Tao agrees and asks to move the work to the ledge, where he can reach it more easily. The mat has not moved yet."
        "Sami agreed to lend the mat until the next bell."
        :after #("compare")
        :group "mat-plan"
        :pattern "request more time from ?thing")

      (Beat "shift-mat" "shift-mat" sami.id
        "Tao lifts the board just clear of the mat while you keep the paper from sliding. Sami shifts the mat onto the low ledge, and Tao sets the board back on it. Sami presses the edge of the mat flat. ‘That should give you room to work,’ he says. Tao lets go of the board carefully; this time the paper stays on top."
        "Sami shifted the mat to the ledge beneath the board."
        :after #("extend-choice")
        :reveal #(#(mat.id ledge))
        :pattern "shift the mat with ?thing")

      (Beat "extended-draw" "draw-with-mat" tao.id
        "Tao puts his pencil to the paper and draws a long line. You hold the paper at one corner while he adds the point. The mat keeps the board from moving on the ledge, and he doesn't have to hurry the last stroke. He lifts the pencil and grins. ‘It points the right way. I checked before I drew it.’"
        "Tao drew the arrow with the mat under the board."
        :after #("shift-mat")
        :reveal #(#(arrow sheet))
        :pattern "draw on the mat with ?thing")

      (Beat "extend-end" "settle-loan" sami.id
        "Sami looks at the arrow from the street, then at the mat beneath the board. ‘You can leave it there until the bell,’ he says. Tao wants to add a few words beside his arrow and has room to do it. Sami starts toward the Waiting Step, then looks back. ‘I'll try not to ring the bell myself.’"
        "The mat remains on loan until the next bell."
        :after #("extended-draw")
        :pattern "settle the extra time with ?thing")

      (Beat "paper-story" "hear-slip" tao.id
        "Tao shows you the small curl at one edge of the paper. ‘I lifted the board to see if the red mat was straight,’ he says. ‘The board stayed with my hands, but the paper went its own way.’ He had expected the mat to hold both. Now he knows the paper needs a hand of its own when the board is lifted."
        "Tao explained why the paper slipped."
        :after #("slip")
        :pattern "hear about the slip from ?thing")

      (Beat "mat-story" "hear-mat-story" sami.id
        "Sami describes the mat: red, oval and rubber, with a plain face. ‘It lives at the Waiting Step,’ he says. ‘I lent it to Tao because he wanted the board to stay still while he drew.’ He rubs his thumb against his palm. ‘It has a good grip, but it doesn't reach through the board to hold the paper.’"
        "Sami described the mat and the loan."
        :after #("due-time")
        :pattern "hear about the mat from ?thing")

      (Beat "arrow-story" "hear-arrow" tao.id
        "Tao points along Maple Drive. He wants an arrow that can be seen from a little way off, with enough blank paper beside it for words. ‘A tiny arrow would fit in my pocket,’ he says, ‘but that isn't much use to anybody looking from the street.’ He spreads his hands to show the length he has in mind."
        "Tao explained the size of his arrow."
        :after #("recover-sheet")
        :pattern "hear about the arrow from ?thing")

      (Beat "wedge-story" "hear-wedge" tao.id
        "Tao holds his hands apart, one higher than the other, to show the shape of the wedge. ‘The thick end has to stay against something,’ he says. ‘Otherwise the board can push it away.’ He taps the air where the ledge lip would be. ‘I hadn't thought of using that edge until we tried the wood against it.’"
        "Tao explained what the wedge needs."
        :after #("test-ledge")
        :pattern "hear about the wedge from ?thing")

      (Beat "sami-work" "hear-work" sami.id
        "Sami says he likes to have the mat ready at the Waiting Step when he needs it. ‘I shouldn't have said “a short while” and expected us both to hear the same time,’ he says. Tao gives him a quick look. Sami adds, ‘Next time I'll say the time as well.’ His voice is bright again, but he waits for Tao's answer."
        "Sami thought about the time he gave Tao."
        :after #("due-time")
        :pattern "hear about the timing from ?thing")

      (Beat "tao-work" "hear-words" tao.id
        "Tao has a pencil behind one ear. He takes it down and turns it between his fingers. ‘I want to add words after the arrow,’ he says, ‘but the point comes first. If I get that wrong, the words won't help much.’ He puts the pencil behind his ear again and looks along the street before giving you a quick smile."
        "Tao explained why he wants to draw the arrow first."
        :after #("recover-sheet")
        :pattern "hear about the words from ?thing")

      (Beat "ledge-story" "hear-ledge" sami.id
        "Sami runs a finger along the lip of the low ledge. ‘It's useful to have an edge that stops something,’ he says. ‘It's useful to know which way the thing wants to move, too.’ He glances at Tao. ‘I once set a board down the wrong way round and watched it go.’ Tao asks how far. Sami holds his hands a short distance apart."
        "Sami described the ledge and an earlier mistake."
        :after #("test-ledge")
        :pattern "hear about the ledge from ?thing")
     )
    :rooms [road.id]
    :cast {sami.id road.id tao.id road.id}
    :props {mat.id patch
            patch road.id
            board mat.id
            sheet board
            ledge road.id
            shelf road.id
            wedge None
            arrow None}
    :local {
      patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the pavement.")
      board (Entity "feature" "the work board" #("board")
                    "A flat board with room for a sheet of paper.")
      sheet (Entity "feature" "the paper" #("paper" "sheet")
                    "A sheet of paper with a small curl at one edge.")
      ledge (Entity "feature" "the low ledge" #("ledge")
                    "A low ledge with a lip along one edge.")
      shelf (Entity "feature" "the high shelf" #("shelf")
                    "The high shelf at the Waiting Step is kept for its keeper.")
      wedge (Entity "feature" "the wooden wedge" #("wedge")
                    "A small wooden wedge with one flat face.")
      arrow (Entity "feature" "the drawn arrow" #("arrow")
                    "A long pencil line with a point at one end.")}
    :fixtures [mat.id patch board sheet ledge shelf wedge arrow]
    :open-holders {patch "on" mat.id "on" board "on" sheet "on"
                   ledge "on" wedge "on"}
    :aliases {sami.id #("sami") tao.id #("tao") mat.id #("mat" "grip mat")}
    :answers {
      "where is the mat" mat-place
      "where is the paper" paper-place
      "where is the board" board-place
      "what is the loan" loan-state
      "what is on the paper" arrow-state
      "what happened to the wedge" wedge-state}
    :village v))

(setv common
  #("steady the board with tao"
    "where is the paper"
    "hear the time from sami"
    "what is the loan"
    "where is the paper"
    "smooth the paper with tao"
    "where is the paper"
    "find the wedge with tao"
    "test the ledge with tao"
    "weigh the plans with sami"))

(setv return-route
  #("where is the mat"
    "choose the wedge with tao"
    "where is the mat"
    "where is the board"
    "return the mat with sami"
    "where is the mat"
    "where is the board"
    "brace the board with tao"
    "where is the board"
    "what is on the paper"
    "draw on the wedge with tao"))

(setv extend-route
  #("where is the mat"
    "request more time from sami"
    "where is the mat"
    "what is the loan"
    "shift the mat with sami"
    "where is the mat"
    "what is on the paper"
    "draw on the mat with tao"
    "what is on the paper"
    "settle the extra time with sami"))

(setv walkthroughs
  {"return-end" (+ common return-route)
   "extend-end" (+ common extend-route)})

(setv optional-walkthroughs
  {"return-end"
   (+ common
      #("hear about the slip from tao"
        "hear about the mat from sami"
        "hear about the arrow from tao"
        "hear about the wedge from tao"
        "hear about the timing from sami"
        "hear about the words from tao"
        "hear about the ledge from sami")
      return-route)})
