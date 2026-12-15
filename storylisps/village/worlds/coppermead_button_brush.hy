"Ravi, Mira, and the turning stripes."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      brush (v.fact "coppermead-button-brush")
      ravi (v.fact "ravi-kaur")
      mira (v.fact "mira-kaur")
      selma (v.fact "selma-kaur")
      button (v.fact "coppermead-button")
      home (v.fact "coppermead-21-copper-way")
      road (v.fact "copper-way"))

(assert (and (= (brush.one "owner") ravi.id)
             (brush.allowed? "shift" ravi.id)
             (brush.allowed? "lend" ravi.id)))
(assert (and (= (brush.attribute "base") "wood")
             (= (brush.attribute "face") "plain")
             (= (brush.attribute "back") "plain")))
(assert (and (= (button.one "owner") ravi.id)
             (= (get button.fields "pronouns") "it")
             (= (button.one "home") home.id)))
(assert (and (= (get ravi.fields "pronouns") "he")
             (= (get mira.fields "pronouns") "she")
             (= (get selma.fields "pronouns") "she")))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)
             (in home.id (road.targets "buildings"))
             (= (road.attribute "access") "open")))

(setv entry-room road.id
      anchor-facts #("coppermead-button-brush" "ravi-kaur" "mira-kaur"
                     "selma-kaur" "coppermead-button"
                     "coppermead-21-copper-way" "copper-way")
      sheet "brush-show-sheet"
      stripes "brush-show-stripes"
      ledge "brush-show-ledge"
      board "brush-show-board"
      mat "brush-show-mat"
      stand "brush-show-stand")

(defn sheet-place [w]
  (at-item w sheet))

(defn brush-place [w]
  (at-item w brush.id))

(defn pattern-state [w]
  (cond
    (= (.get w.positions stripes) sheet)
      "The gray and tan stripes are visible on the sheet."
    (in "fold-paper" w.story)
      "The stripes are inside the fold. They are not visible now."
    (in "turn-away" w.story)
      "The stripes are on the other face of the sheet. They are not visible now."
    True
      "The sheet is folded. Mira's stripes are not visible now."))

(defn ravi-plan [w]
  (cond
    (in "turn-back" w.story)
      "Ravi changed his mind when the stripes came back into view. He wants them in the show."
    (in "turn-away" w.story)
      "Ravi thinks the stripes may have rubbed off and wants to leave them out."
    (in "compare-brush" w.story)
      "Ravi wants the show to make clear that Button's brush is plain."
    True
      "Ravi wants to show Button's brush without giving people a wrong idea about it."))

(defn show-plan [w]
  (cond
    (in "stand-paper" w.story)
      "The folded sheet stands on the paper stand, with the stripes inside."
    (in "fold-paper" w.story)
      "The sheet is folded on the board, with the stripes inside."
    (in "flat-paper" w.story)
      "The sheet lies on the mat, with the stripes visible."
    (in "choose-fold" w.story)
      "The choice is to fold the sheet and stand it up; it has not been folded yet."
    (in "choose-flat" w.story)
      "The choice is to show the sheet flat on the mat; it has not been moved there yet."
    (in "plan-show" w.story)
      "Mira and Ravi have two plans: stripes out on the mat, or stripes hidden in a standing fold."
    True
      "The show has not been planned yet."))

(defn button-state [w]
  "Button is at home. Mira's drawing uses the gray of its front and the tan of its back.")

(setv story-type
  (connected-story
    "Mira's Stripes Turn Away"
    road.id
    "A folded sheet slides along the ledge on Copper Way. Mira catches one corner, then looks at the blank side. ‘My stripes have gone!’ Ravi holds Button's wooden brush; Selma stands beside a small board and a mat. Mira had wanted a little show about Button's colors. The cat is at home, but the three of them are outside, and the sheet is trying to get away again."
    "Find Mira's stripes and help make a little show with the sheet and Button's brush."
    {"flat-end" #("stripes-in-view" "The sheet stays flat on the mat, its gray and tan stripes in view.")
     "fold-end" #("stripes-in-fold" "The sheet stays standing in its fold, its stripes hidden inside.")}

    #((Beat "steady-paper" "steady-paper" mira.id
       "You catch the free corner before the breeze can lift it. Mira lets you carry the folded sheet the short way from the ledge to the board, where you hold it down with your palm. ‘Thank you. I thought it was going into the road,’ she says. Selma moves the mat closer with her foot, leaving the board clear for the paper."
       "The folded sheet moved from the ledge to the board."
       :reveal #(#(sheet board))
       :pattern "steady the sheet with ?thing")

      (Beat "open-fold" "open-fold" mira.id
       "Mira points to a crease. You lift the top flap, and two broad stripes appear: one gray, one tan. ‘There they are!’ she says. The paper gives a soft crackle as you smooth it open on the board. Her drawing was inside the fold, not gone. Selma bends close enough to see both colors and smiles at Mira over the edge."
       "The fold opened and the drawn stripes became visible."
       :after #("steady-paper")
       :reveal #(#(stripes sheet))
       :pattern "open the fold with ?thing")

      (Beat "compare-brush" "compare-brush" ravi.id
       "Ravi holds the brush up beside the drawing. Its oval wooden body is tan, but both its face and its back are plain. ‘Button's brush doesn't have stripes,’ he says quietly. ‘I don't want someone to think the drawing is a picture of the brush.’ Mira says the colors are for Button, not for the brush, and asks him to wait before he decides."
       "Ravi compared his plain brush with Mira's drawing."
       :after #("open-fold")
       :pattern "compare the brush with ?thing")

      (Beat "turn-away" "turn-away" mira.id
       "Mira takes the edge and turns the sheet over on the board. The stripes disappear again. She rubs the blank side with a fingertip, then looks at the finger. ‘Did I rub them off?’ Ravi leans forward and sees no color there either. ‘Perhaps we should leave the stripes out of the show,’ he says. Mira's finger has no gray or tan on it."
       "Mira turned the sheet blank side up; Ravi thought the drawing might have rubbed off."
       :after #("compare-brush")
       :reveal #(#(stripes None))
       :pattern "turn the sheet with ?thing")

      (Beat "turn-back" "turn-back" sheet
       "You turn the sheet back over. The gray and tan stripes are just where Mira drew them. Ravi lets out a breath and grins. ‘I was looking at the wrong side. Let's use the stripes after all.’ Mira touches the edge of the gray without rubbing it. ‘They can go away and come back,’ she says. ‘That could be the show.’"
       "The visitor turned the sheet back; Ravi changed his mind."
       :after #("turn-away")
       :reveal #(#(stripes sheet))
       :pattern "turn ?thing to the light")

      (Beat "colors" "colors" selma.id
       "Selma points to the gray stripe, then the tan. ‘Button is gray at the front and tan at the back,’ she says. ‘That is what Mira has drawn. The brush can be plain and the cat can have two colors.’ Mira nods hard. Ravi holds the brush beside the sheet again, a little apart from it, so the two things are easy to tell apart."
       "Selma explained which parts of Button gave Mira the colors."
       :after #("turn-back")
       :pattern "ask ?thing about the colors")

      (Beat "plan-show" "plan-show" ravi.id
       "Ravi sets out two ideas without moving the sheet. It could lie flat on the mat so the stripes are visible from the start. Or Mira could fold it with the colors inside and stand it up, making the missing colors part of the show. ‘I like the surprise,’ Mira says. Selma likes being able to see the colors. Ravi asks you to choose with them."
       "Ravi offered a flat show and a standing folded show."
       :after #("colors")
       :pattern "plan the show with ?thing")

      (Beat "choose-flat" "choose-flat" mira.id
       "You point to the mat and choose a show with the stripes visible. Mira looks at the paper, then gives a quick nod. ‘All right. I can make the surprise be Button's colors, not the turn.’ Selma clears a little space beside the mat with her shoe. The sheet stays open on the board for now; no one has moved it to the mat yet."
       "The flat show was chosen; the sheet remains on the board."
       :after #("plan-show") :group "show-choice"
       :pattern "choose the flat show with ?thing")

      (Beat "flat-paper" "flat-paper" mira.id
       "You and Mira lift opposite edges and lay the sheet flat on the mat. The gray stripe faces the street; the tan stripe lies next to it, with no crease hiding either one. Mira lets go first and watches to see whether the paper will stay. It settles with a soft sound. The board is bare where the sheet had been."
       "The open sheet moved from the board to the mat."
       :after #("choose-flat")
       :reveal #(#(sheet mat))
       :pattern "spread the sheet with ?thing")

      (Beat "smooth-paper" "smooth-paper" sheet
       "You smooth the edge of the sheet against the mat. Mira holds the other edge until the paper lies still, then lifts her hand a little at a time. The stripes remain in view. ‘Good,’ she says. ‘Now I can point without the whole thing coming up with my finger.’ Ravi turns the brush so its plain wooden back faces her."
       "The sheet lies smooth on the mat."
       :after #("flat-paper")
       :pattern "smooth ?thing against the mat")

      (Beat "flat-end" "flat-end" mira.id
       "Mira points to gray, then tan. ‘Button's front and back,’ she says, and Ravi holds up the plain brush beside her drawing. Selma asks which side of the brush has stripes. Mira laughs. ‘Neither side!’ She turns to you for the answer to her next question, and the sheet stays open between you, bright against the mat."
       "Mira showed the stripes flat beside the plain brush."
       :after #("smooth-paper")
       :pattern "show the flat colors with ?thing")

      (Beat "choose-fold" "choose-fold" mira.id
       "You choose Mira's idea: the colors will be hidden at first. She presses her hands together like a little roof and grins. ‘Then I can ask where they went.’ Ravi likes the question, though Selma says she will miss seeing the gray. The sheet remains open on the board while Mira shows you the shape she has in mind."
       "The folded show was chosen; the sheet remains open on the board."
       :after #("plan-show") :group "show-choice"
       :pattern "choose the folded show with ?thing")

      (Beat "fold-paper" "fold-paper" sheet
       "You bring the two sides of the sheet together along Mira's crease. The gray and tan stripes turn inward and disappear between the faces of the paper. Mira peers into the fold but does not open it. ‘They haven't gone far,’ she says. Ravi checks the plain outside with one finger. The folded sheet still rests on the board."
       "The sheet was folded on the board, hiding the stripes."
       :after #("choose-fold")
       :reveal #(#(stripes None))
       :pattern "fold ?thing along the crease")

      (Beat "stand-paper" "stand-paper" mira.id
       "Mira holds the small paper stand while you lift the folded sheet from the board and set it upright against the support. Its blank outside faces you. She takes her hand away, and the fold stays standing. Selma walks around it, looking for the colors without touching the paper. ‘I know they're there,’ she says, ‘but I can't see them.’"
       "The folded sheet moved from the board to the stand."
       :after #("fold-paper")
       :reveal #(#(sheet stand))
       :pattern "stand the fold with ?thing")

      (Beat "fold-question" "fold-question" selma.id
       "You ask Selma to try Mira's question. She studies the blank paper and says, ‘Where have the stripes gone?’ Mira nearly answers at once, then catches herself. Ravi looks over his glasses. Selma laughs at her own stern voice and asks it again, this time more softly. The folded sheet stays upright while Mira waits for you to answer."
       "Selma tried the question for the folded show."
       :after #("stand-paper")
       :pattern "try the question with ?thing")

      (Beat "fold-end" "fold-end" mira.id
       "‘Inside the fold,’ you say. Mira gives a small bow toward the standing sheet. Ravi holds up Button's plain brush and asks whether its back is striped too. ‘No,’ says Selma, before Mira can answer, and they both laugh. Mira leaves the paper closed for another turn of the game. The colors remain hidden, not lost."
       "Mira showed the standing fold and kept the stripes hidden."
       :after #("fold-question")
       :pattern "show the hidden colors with ?thing")

      (Beat "mira-idea" "mira-idea" mira.id
       "Mira says she drew the colors in broad bands so someone could see them without coming close. ‘I tried little marks first, but I kept making the gray too small.’ She holds her hands apart to show the width she wanted. ‘I like asking a question before giving the answer. It gives the other person a turn, too.’"
       "Mira explained her drawing and her question."
       :after #("open-fold")
       :pattern "ask ?thing about her drawing")

      (Beat "selma-witness" "selma-witness" selma.id
       "‘I saw the blank side when Mira turned the paper,’ Selma says. ‘Ravi and I both looked at that side. We didn't see the colors there.’ She taps the back of her own hand and then her palm. ‘A turn can give you a different view without taking anything away.’ She lets Mira tell the next part herself."
       "Selma described the blank side she saw earlier."
       :after #("turn-away")
       :pattern "ask ?thing what she saw")

      (Beat "ravi-brush" "ravi-brush" ravi.id
       "Ravi rolls the brush gently in his hand, showing its rounded edge. ‘It is light, and the wood has a firm grip,’ he says. ‘I use it to groom Button.’ He shows you the plain back as well as the plain face, then keeps the brush in his hand. Mira says its tan color is close to one of her stripes."
       "Ravi showed the shape and plain sides of his brush."
       :after #("compare-brush")
       :pattern "ask ?thing about the brush")

      (Beat "board-corner" "board-corner" board
       "You press the near corner of the board where a little grit has gathered. Selma brushes the grit away with the side of her hand, and you test the corner again. It no longer catches at your palm. ‘That feels better,’ she says. Mira leans over to see what you found, then goes back to thinking about her show."
       "The visitor and Selma cleared grit from the board."
       :after #("turn-back")
       :pattern "clear ?thing at the corner")

      (Beat "mira-question" "mira-question" mira.id
       "Mira practices asking, ‘Which color is Button at the front?’ She waits while you think, then points to her own nose and whispers, ‘Gray.’ She wants people to guess before she tells them about the tan back. Ravi says he will hold the brush where it can be seen when she asks. Mira tries the question again, this time without the hint."
       "Mira practiced a question about Button's colors."
       :after #("colors")
       :pattern "practice the color question with ?thing"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ravi.id road.id mira.id road.id selma.id road.id}
    :props {brush.id ravi.id
            sheet ledge
            stripes None
            ledge road.id
            board road.id
            mat road.id
            stand road.id}
    :local {sheet (Entity "feature" "the display sheet" #("sheet" "paper")
                          "Mira's paper sheet has a crease across its middle.")
            stripes (Entity "feature" "the drawn stripes" #("stripes" "pattern")
                            "Two broad drawn stripes, one gray and one tan.")
            ledge (Entity "feature" "the roadside ledge" #("ledge")
                          "A low ledge beside the public path.")
            board (Entity "feature" "the small board" #("board")
                          "A small board with room for the sheet.")
            mat (Entity "feature" "the show mat" #("mat")
                        "A flat mat beside the board.")
            stand (Entity "feature" "the paper stand" #("stand")
                          "A small support for a folded sheet.")}
    :details {road.id "Copper Way is paved, with a low curb and a wide sky."
              home.id "The family's home stands off Copper Way."}
    :aliases {ravi.id #("ravi")
              mira.id #("mira")
              selma.id #("selma")
              brush.id #("brush")}
    :fixtures [brush.id sheet stripes ledge board mat stand]
    :open-holders {ledge "on" board "on" mat "on" stand "on" sheet "on"}
    :answers {"where is the sheet" sheet-place
              "where are the stripes" pattern-state
              "where is the brush" brush-place
              "what does ravi think" ravi-plan
              "what is the show plan" show-plan
              "where is button" button-state}
    :village v))

(setv common
  #("where is the sheet"
    "where are the stripes"
    "steady the sheet with mira"
    "where is the sheet"
    "where are the stripes"
    "open the fold with mira"
    "where is the sheet"
    "where are the stripes"
    "compare the brush with ravi"
    "where are the stripes"
    "turn the sheet with mira"
    "where are the stripes"
    "what does ravi think"
    "turn sheet to the light"
    "where are the stripes"
    "what does ravi think"
    "ask selma about the colors"
    "plan the show with ravi"))

(setv flat-route
  #("what is the show plan"
    "choose the flat show with mira"
    "what is the show plan"
    "where is the sheet"
    "where are the stripes"
    "spread the sheet with mira"
    "where is the sheet"
    "where are the stripes"
    "smooth sheet against the mat"
    "show the flat colors with mira"))

(setv fold-route
  #("what is the show plan"
    "choose the folded show with mira"
    "what is the show plan"
    "where is the sheet"
    "where are the stripes"
    "fold sheet along the crease"
    "where is the sheet"
    "where are the stripes"
    "stand the fold with mira"
    "where is the sheet"
    "where are the stripes"
    "try the question with selma"
    "show the hidden colors with mira"))

(setv walkthroughs
  {"flat-end" (+ common flat-route)
   "fold-end" (+ common fold-route)})

(setv optional-walkthroughs
  {"flat-end"
    (+ common
       #("ask mira about her drawing"
         "ask selma what she saw"
         "ask ravi about the brush"
         "clear board at the corner"
         "practice the color question with mira"
         "where is button"
         "where is the brush")
       flat-route)
   "fold-end"
    (+ common
       #("ask ravi about the brush"
         "ask mira about her drawing"
         "clear board at the corner"
         "ask selma what she saw"
         "practice the color question with mira"
         "where is button"
         "where is the brush")
       fold-route)})
