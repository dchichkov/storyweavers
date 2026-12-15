"A paper oval on Fern Road needs two pairs of hands."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "fernwick-29-fern-road-doormat")
      home (v.fact "fernwick-29-fern-road")
      road (v.fact "fern-road")
      ava (v.fact "ava-watt")
      beth (v.fact "beth-knox"))

(assert (and (= (mat.one "owner") home.id)
             (= (mat.attribute "base") "coir")))
(assert (not (mat.allowed? "shift" ava.id)))
(assert (= (get home.fields "access") "family"))
(assert (and (= (road.attribute "access") "open")
             (in home.id (road.targets "buildings"))))
(assert (and (= (get ava.fields "pronouns") "she")
             (= (get beth.fields "pronouns") "she")
             (in beth.id (ava.targets "neighbor"))))

(setv entry-room road.id
      anchor-facts #("fernwick-29-fern-road-doormat"
                     "fernwick-29-fern-road"
                     "fern-road"
                     "ava-watt"
                     "beth-knox")
      board "oval-paper-board"
      patch "oval-paper-patch"
      sheet "oval-paper-sheet"
      card "oval-paper-card")

(defn done? [w id]
  (bool (.get w.story id)))

(defn sheet-place [w]
  (at-item w sheet))

(defn mat-place [w]
  (at-item w mat.id))

(defn plan-state [w]
  (cond
    (done? w "choose-turns")
      "Ava and Beth chose to take turns. They have not chosen the card support."
    (done? w "choose-support")
      "Ava and Beth chose to make a card support. They have not chosen to take turns holding the sheet."
    (done? w "compare-plans")
      "They have compared taking turns with making a support, but have not chosen either."
    True
      "They have not yet compared the two plans."))

(defn card-state [w]
  (cond
    (done? w "rest-sheet")
      "The folded card supports the sheet on the board."
    (done? w "fold-card")
      "The card is folded into a support on the board. The sheet has not yet been set on it."
    True
      "The card is flat on the board; it is not a support yet."))

(defn line-state [w]
  (cond
    (done? w "mark-turns")
      "Beth added a line for the trim while Ava held the sheet."
    (done? w "mark-support")
      "Beth added a line for the trim while the folded card held the sheet."
    True
      "The sheet has Ava's outline, but Beth has not yet added her trim line."))

(defn mat-memory [w]
  (if (done? w "remember-mat")
    "Ava remembers the plain blue coir, the gray trim and the round edge from making the outline at home."
    "Ava made the outline at home. You have not yet asked her what she remembers of the mat."))

(defn slip-state [w]
  (cond
    (done? w "catch-sheet")
      "Ava's first try let the sheet slip onto the patch. You caught it and returned it to the board."
    (done? w "try-alone")
      "Ava's first try let the sheet slip onto the patch."
    True
      "Ava has not yet tried to hold the sheet and draw at the same time."))

(setv story-type
  (connected-story
    "Ava's Oval in the Breeze"
    road.id
    "A sheet lifts at one corner on Fern Road. Ava catches it with her elbow, but the pencil in her hand is already rolling. ‘Oh, no. That line took me all morning,’ she says softly. Beth reaches for the pencil. On the sheet is Ava's outline of the doormat at home; Beth wants to add a possible line for its gray trim. A flat card and a board wait beside them."
    "Help Ava and Beth add a trim line without losing the paper oval."
    {"turns-end" #("oval-in-hand" "Ava holds the marked sheet while Beth picks up her pencil.")
     "support-end" #("oval-on-support" "The marked sheet stays on the folded card for Ava and Beth to see.")}
    #(
      (Beat "try-alone" "try-alone" ava.id
        "Ava presses the sheet with one hand and reaches for the pencil with the other. The board tips a little; the paper slides off and lands on the clear patch beside the path. ‘I thought my elbow would do it,’ she says. Beth catches the pencil before it follows. The oval is still visible, but the sheet is no longer on the board."
        "Ava's one-person attempt failed and the sheet slipped onto the patch."
        :reveal #(#(sheet patch))
        :pattern "try the sheet with ?thing")

      (Beat "catch-sheet" "catch-sheet" sheet
        "You catch the loose corner before it can turn again and lift the sheet back onto the board. The pencil line has not torn; a faint bit of grit comes away under your thumb. Ava lets out a breath. ‘That's my outline,’ she says. Beth puts the pencil crosswise on her palm instead of laying it on the paper."
        "The visitor returned the sheet from the patch to the board."
        :after #("try-alone")
        :reveal #(#(sheet board))
        :pattern "catch ?thing")

      (Beat "suggest-mat" "suggest-mat" ava.id
        "You suggest using the doormat as a weight. Ava shakes her head. ‘I'd rather leave it where it is. Also, it's at home, and the sheet would be under it when Beth needs to draw.’ She wants a line she can see before she decides anything about trim. Beth taps the board. ‘We have hands and a piece of card here.’"
        "Ava did not agree with using the mat as a weight."
        :after #("catch-sheet")
        :pattern "suggest the mat to ?thing")

      (Beat "consult-beth" "consult-beth" beth.id
        "Beth crouches beside the board, her pencil held up out of the way. ‘The line needs to follow the oval, not the edge of my hand,’ she says. She would like to keep the paper still for one careful pass. Ava wants to be able to see the line as it appears. Neither wants to cover the whole drawing with a weight."
        "Beth explained why the paper must stay visible and still."
        :after #("suggest-mat")
        :pattern "discuss the oval with ?thing")

      (Beat "compare-plans" "compare-plans" ava.id
        "Ava puts a finger beside the pencil outline without drawing on it. ‘I can hold the sheet while Beth draws, if you steady the board first.’ Beth turns the flat card over. ‘Or you could fold this into a support, and we could rest the sheet on it.’ Ava likes being able to compare the line from a little farther back. The sheet stays where it is."
        "Ava and Beth compared taking turns with making a support."
        :after #("consult-beth")
        :pattern "compare the plans with ?thing")

      (Beat "choose-turns" "choose-turns" ava.id
        "You suggest taking turns. Ava smiles. ‘I'll hold it, then Beth can use both hands for the pencil and the board.’ Beth agrees, though she asks you to steady the board while Ava gets her grip. No one lifts the sheet yet. The card remains flat; they will not need to fold it for this plan."
        "Ava chose to hold the sheet while Beth draws."
        :after #("compare-plans")
        :group "oval-choice"
        :pattern "choose turns with ?thing")

      (Beat "steady-board" "steady-board" board
        "You brace the board at its two near corners. It no longer tips when Ava tests the far edge with a finger. ‘There,’ she says, and brings her hands close to the sheet. Beth waits with the pencil above her knee. For the moment the paper is still on the board, and the card lies flat beside it."
        "The visitor steadied the board for Ava."
        :after #("choose-turns")
        :pattern "steady ?thing")

      (Beat "lift-for-turns" "lift-for-turns" ava.id
        "Ava lifts the sheet by two corners and holds it against the board while you ease your hands away. The paper bends a little, but the oval faces Beth. ‘Not too tight,’ Ava says, adjusting her grip. She has the sheet now; it is no longer resting on the board by itself. Beth brings the pencil to the line."
        "Ava lifted and now holds the sheet."
        :after #("steady-board")
        :reveal #(#(sheet ava.id))
        :pattern "help ?thing hold the sheet")

      (Beat "mark-turns" "mark-turns" beth.id
        "Beth makes a short line just inside Ava's oval, stops, and checks the curve. Ava shifts one finger when Beth reaches it. The pencil makes a soft scratch as Beth carries the line around. ‘That gives me room for the gray,’ she says. Ava keeps holding the sheet; Beth has drawn a proposed line on paper, not changed the mat."
        "Beth drew the trim line while Ava held the sheet."
        :after #("lift-for-turns")
        :pattern "draw the line with ?thing")

      (Beat "turns-end" "turns-end" ava.id
        "Ava turns the sheet toward herself, still holding it by the corners. ‘I like seeing the whole curve,’ she says. Beth lowers her pencil and asks her to keep the sheet until the line is ready to be considered again. Ava does. The flat card is left on the board, and the mat at home has not been moved."
        "Ava kept the marked sheet in her hands."
        :after #("mark-turns")
        :pattern "finish the hand plan with ?thing")

      (Beat "choose-support" "choose-support" beth.id
        "You suggest making the card into a support. Beth nods. ‘A fold down the middle, then two feet. It won't need another pair of hands once it stands.’ Ava wants to see the paper from the front rather than hold it herself. The card is still flat, and the sheet remains on the board while you decide where to make the folds."
        "Beth chose the card support for the sheet."
        :after #("compare-plans")
        :group "oval-choice"
        :pattern "choose the support with ?thing")

      (Beat "fold-card" "fold-card" card
        "You fold the card down the middle, then turn out a small foot on each side. At first one foot sits higher than the other, and the card leans. Beth points without taking it from you. You press the shorter fold again. Now the card stands on the board like a low tent, with its two feet spread."
        "The visitor folded the card into a standing support."
        :after #("choose-support")
        :pattern "fold ?thing")

      (Beat "rest-sheet" "rest-sheet" sheet
        "You lift the sheet by its corners and rest it across the folded card. The card holds the paper at a gentle angle, with the outline facing Ava and Beth. Ava brings her hands close, then takes them away. The sheet stays on the support. ‘Oh,’ she says with a smile. ‘I can see it without holding it at all.’"
        "The visitor moved the sheet onto the folded card."
        :after #("fold-card")
        :reveal #(#(sheet card))
        :pattern "rest ?thing on the support")

      (Beat "mark-support" "mark-support" beth.id
        "Beth touches the pencil to the sheet. The card gives slightly but stays standing, so she draws a short line inside the oval and follows its curve around. Ava watches from the front. ‘A little wider at this end?’ she asks. Beth adjusts the line on the paper. The mat itself remains at home, just as it was."
        "Beth drew the trim line with the sheet on the card."
        :after #("rest-sheet")
        :pattern "trace the trim with ?thing")

      (Beat "support-end" "support-end" ava.id
        "Ava steps back far enough to see the whole sheet on its little card tent. ‘Now I can leave it there while I think,’ she says. Beth sets her pencil across her palm and studies the line with her. The sheet remains on the support, the support on the board, and the flat patch beside the path is clear."
        "The marked sheet remained on the card support."
        :after #("mark-support")
        :pattern "finish the support plan with ?thing")

      (Beat "remember-mat" "remember-mat" ava.id
        "Ava remembers making the outline at home. ‘It's blue coir, with gray trim and a round edge. The face is plain. I put the paper beside it and followed the outside edge with my pencil.’ She runs a finger through the air above the oval. ‘I didn't bring the mat out. I only brought the line I made.’"
        "Ava described the mat she saw when she made the outline."
        :after #("catch-sheet")
        :pattern "ask ?thing about the mat")

      (Beat "card-idea" "card-idea" beth.id
        "Beth shows you with her hands how a fold can stand if its feet are spread. ‘A flat piece wants to lie flat. Give it two feet and it has something to stand on.’ She laughs. ‘That doesn't make every fold a good one. If the feet are uneven, the whole thing can lean.’ Ava watches the shape of Beth's hands."
        "Beth explained the feet of a folded card support."
        :after #("consult-beth")
        :pattern "ask ?thing about folded feet")

      (Beat "ava-purpose" "ava-purpose" ava.id
        "‘I'm not ready to change anything at home today,’ Ava says. ‘I wanted to see what another line might look like first.’ She speaks softly, then gives Beth a quick smile. ‘You can tell me if you think my oval is wonky.’ Beth says an outline made by hand can still be useful, even when it isn't exactly even."
        "Ava explained why she wanted a proposed line on paper first."
        :after #("catch-sheet")
        :pattern "ask ?thing why the line matters")

      (Beat "beth-pencil" "beth-pencil" beth.id
        "Beth rolls the pencil between her fingers. ‘I nearly let it go when the paper moved. I was watching the oval and forgot the board could tip.’ She grins at Ava. ‘I'm a designer, not a person with extra hands.’ Ava says that is exactly why she asked Beth to come and draw with her."
        "Beth admitted what she missed during the first attempt."
        :after #("try-alone")
        :pattern "ask ?thing about the pencil")

      (Beat "edge-talk" "edge-talk" beth.id
        "‘The outside line is Ava's,’ Beth says. ‘My line is only an idea for the trim. If Ava doesn't like it, we can make another drawing another day.’ She makes a small oval in the air. ‘I want enough space between the lines to see the gray, but not so much that it fills the middle.’"
        "Beth described the difference between the outline and her proposed trim line."
        :after #("consult-beth")
        :pattern "ask ?thing about the edge")

      (Beat "ava-neighbor" "ava-neighbor" ava.id
        "Ava says she asked Beth because Beth lives nearby and enjoys working out shapes. ‘I can make a line, but I wanted another eye on it.’ Beth answers, ‘And I wanted to see whether my idea would fit your oval, not just the one in my head.’ Ava laughs. ‘That's why the paper is worth catching.’"
        "Ava explained why she asked her neighbor Beth for help."
        :after #("catch-sheet")
        :pattern "ask ?thing about beth")
    )
    :rooms [road.id home.id]
    :closed [home.id]
    :cast {ava.id road.id beth.id road.id}
    :props {mat.id home.id
            board road.id
            patch road.id
            sheet board
            card board}
    :local {board (Entity "feature" "the drawing board" #("board")
                    "A small board Ava and Beth are using for their drawing.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the public path.")
            sheet (Entity "feature" "the oval sheet" #("sheet" "paper")
                    "A sheet with Ava's pencil outline of an oval.")
            card (Entity "feature" "the piece of card" #("card")
                    "A piece of card Ava and Beth brought for their work.")}
    :fixtures [mat.id board patch sheet card]
    :open-holders {board "on" patch "on" card "on"}
    :aliases {ava.id #("ava")
              beth.id #("beth")
              mat.id #("doormat" "mat")}
    :answers {"where is the sheet" sheet-place
              "where is the mat" mat-place
              "what is the plan" plan-state
              "what is the card doing" card-state
              "what lines are on the sheet" line-state
              "what does ava remember about the mat" mat-memory
              "what happened to the sheet" slip-state}
    :village v))

(setv common
  #("try the sheet with ava"
    "where is the sheet"
    "catch the sheet"
    "where is the sheet"
    "suggest the mat to ava"
    "discuss the oval with beth"
    "compare the plans with ava"))

(setv walkthroughs
  {"turns-end"
   (+ common
      #("where is the sheet"
        "choose turns with ava"
        "where is the sheet"
        "steady the board"
        "where is the sheet"
        "help ava hold the sheet"
        "where is the sheet"
        "draw the line with beth"
        "where is the sheet"
        "finish the hand plan with ava"))
   "support-end"
   (+ common
      #("where is the sheet"
        "choose the support with beth"
        "where is the sheet"
        "fold the card"
        "where is the sheet"
        "rest the sheet on the support"
        "where is the sheet"
        "trace the trim with beth"
        "where is the sheet"
        "finish the support plan with ava"))})

(setv optional-walkthroughs
  {"turns-end"
   (+ common
      #("ask ava about the mat"
        "ask ava why the line matters"
        "ask beth about the pencil"
        "ask beth about the edge"
        "ask ava about beth"
        "choose turns with ava"
        "steady the board"
        "help ava hold the sheet"
        "what lines are on the sheet"
        "draw the line with beth"
        "what lines are on the sheet"
        "ask beth about folded feet"
        "finish the hand plan with ava"))
   "support-end"
   (+ common
      #("ask ava about the mat"
        "ask beth about folded feet"
        "ask ava why the line matters"
        "ask beth about the pencil"
        "ask beth about the edge"
        "choose the support with beth"
        "what is the card doing"
        "fold the card"
        "what is the card doing"
        "rest the sheet on the support"
        "what is the card doing"
        "trace the trim with beth"
        "ask ava about beth"
        "finish the support plan with ava"))})
