"A little show made from a missing pattern."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "northmere-27-basin-edge-doormat")
      home (v.fact "northmere-27-basin-edge")
      road (v.fact "basin-edge")
      aled (v.fact "aled-pond")
      irma (v.fact "irma-pond")
      luka (v.fact "luka-pond")
      sheet "vanish-sheet"
      blue-tray "vanish-blue-tray"
      gray-tray "vanish-gray-tray"
      stand "vanish-stand"
      screen "vanish-screen")

(assert (and (= (mat.attribute "base") "coir")
             (= (mat.attribute "face") "plain")
             (= (mat.attribute "back") "plain")))
(assert (= (mat.one "kept-at") home.id))
(assert (not (mat.allowed? "shift" aled.id)))
(assert (and (= (get home.fields "access") "family")
             (= (get luka.fields "pronouns") "he")))
(assert (in "northmere-lane" (road.targets "joins")))

(setv entry-room road.id
      anchor-facts #("northmere-27-basin-edge-doormat"
                     "northmere-27-basin-edge"
                     "basin-edge"
                     "aled-pond"
                     "irma-pond"
                     "luka-pond"))

(defn sheet-place [w]
  (at-item w sheet))

(defn visible-side [w]
  (cond
    (in "fold-sheet" w.story)
      "The sheet is folded on the stand. One blue circle shows beside the plain back of the fold."
    (in "return-sheet" w.story)
      "The sheet is open on the blue tray, with all three blue circles showing."
    (in "turn-sheet" w.story)
      "The sheet is open on the gray tray, plain side up. The three circles are underneath."
    True
      "The sheet is open on the blue tray, with three blue circles showing."))

(defn mat-memory [w]
  "Irma saw the doormat at home earlier. Its blue coir is plain on both sides; it has no pattern to lose in a turn.")

(defn show-plan [w]
  (cond
    (in "fold-choice" w.story)
      "You chose a show with a fold: one circle can show while the others are covered."
    (in "return-choice" w.story)
      "You chose a show with a return: the three circles can come back together."
    (in "make-plan" w.story)
      "Luka has offered a fold or a return. Neither choice has been made yet."
    True
      "The show has not been planned yet."))

(defn screen-place [w]
  (at-item w screen))

(setv story-type
  (connected-story
    "Three Circles Take a Turn"
    road.id
    "A breeze lifts a sheet of paper on Basin Edge. Three blue circles seem to disappear, then drop back into sight with a soft clap. Luka catches the tray, not the paper. ‘Did you see that?’ he asks. Aled and Irma come closer. There is room on the pavement for a very small show."
    "Help Luka make a show from the difference between a side with a pattern and a plain one."
    {"return-end" #("circles-return" "The open sheet rests on the blue tray, all three circles showing.")
     "fold-end" #("circle-peeks" "The folded sheet rests on the stand, with one circle showing.")}
    #(
      (Beat "notice" "notice-circles" luka.id
        "Luka points at the three blue circles in a row. ‘They went away for a bit!’ he says. The sheet is open on a blue tray; its other side is plain. Aled holds the edge of a gray tray beside it. Luka wants the circles to disappear again, but this time he wants to know how."
        "Luka wants to make the circles disappear."
        :pattern "ask ?thing about the circles")

      (Beat "predict" "predict-turn" aled.id
        "Aled studies the paper. ‘I'll turn it over onto this tray,’ he says quietly. ‘Perhaps we'll still see the circles through it.’ Irma tilts her head at the thick paper but says nothing yet. You ask Aled to try his idea. Luka bends close, ready to count whatever appears on the other side."
        "Aled expects the circles might show through."
        :after #("notice")
        :pattern "ask ?thing to try a turn")

      (Beat "turn-sheet" "turn-sheet" aled.id
        "Aled lifts the sheet, turns it over and lays it on the gray tray. The side now facing up is plain. Luka counts aloud: ‘One, two—oh.’ Aled holds the paper near the light without lifting it from the tray. No circles show through. ‘I was wrong about that,’ he says, and smiles."
        "Aled turned the sheet; the circles are underneath."
        :after #("predict")
        :reveal #(#(sheet gray-tray))
        :pattern "watch the turn with ?thing")

      (Beat "compare" "compare-mat" irma.id
        "Irma taps the edge of the gray tray. ‘This reminds me of our doormat,’ she says. Earlier she saw its blue coir at home: both sides are plain. ‘A turn of that mat wouldn't bring a row of circles into sight. This paper has a surprise on only one side.’ Luka grins at the plain paper."
        "Irma compared the paper with the plain doormat."
        :after #("turn-sheet")
        :pattern "ask ?thing about the mat")

      (Beat "test" "test-paper" luka.id
        "You ask Luka where he thinks the circles have gone. He points under the sheet, then peers at the plain side again. ‘They're still on the paper, just not where I can see them.’ Aled asks if the tray made them disappear. Luka shakes his head. ‘The turn did it. The tray caught them.’"
        "Luka found the hidden circles without moving the sheet."
        :after #("compare")
        :pattern "ask ?thing where the circles went")

      (Beat "make-plan" "make-show-plan" luka.id
        "Luka wants to show the change to someone. ‘We could bring all three back at once,’ he says, ‘or fold the paper so only one shows.’ Irma takes a little card screen from her pouch and holds it ready. Aled waits by the trays. You can choose which show they make; the paper has not moved."
        "Luka offered two different shows."
        :after #("test")
        :reveal #(#(screen irma.id))
        :pattern "plan the show with ?thing")

      (Beat "return-choice" "choose-return" luka.id
        "You choose to bring all three circles back together. Luka holds up three fingers and then hides them behind his back. ‘Like that, only with paper,’ he says. Aled nods toward the gray tray. The sheet is still plain side up there; choosing the show has not turned it over."
        "You chose the return show."
        :after #("make-plan")
        :group "show-choice"
        :pattern "choose the return with ?thing")

      (Beat "return-sheet" "return-sheet" aled.id
        "At your request, Aled lifts the sheet from the gray tray, turns it and lays it open on the blue tray. Three circles face up again. Luka counts each one with a finger just above the paper. ‘All present!’ he says. Aled checks the plain side of the gray tray, then gives him a small bow."
        "Aled returned the open sheet to the blue tray."
        :after #("return-choice")
        :reveal #(#(sheet blue-tray))
        :pattern "bring the circles back with ?thing")

      (Beat "stage-return" "stage-return" irma.id
        "Irma sets her little card screen upright on the pavement behind the blue tray. Its pale surface makes the blue circles easy to see. ‘Leave a gap at each end,’ she says, adjusting the screen with one finger. Luka steps to one side and practices looking surprised without touching the paper."
        "Irma set the screen behind the open sheet."
        :after #("return-sheet")
        :reveal #(#(screen road.id))
        :pattern "set the return stage with ?thing")

      (Beat "return-end" "finish-return" irma.id
        "Luka presents the open sheet with a sweep of his arm. Aled tells how he expected the circles to show through, and Luka explains why they did not. The three circles stay in sight on the blue tray, with Irma's screen behind them. Irma watches their little show and says softly, ‘The mat missed its turn.’"
        "The return show ends with all three circles visible."
        :after #("stage-return")
        :pattern "present the return with ?thing")

      (Beat "fold-choice" "choose-fold" luka.id
        "You choose the fold. Luka holds one finger up and curls the other two into his palm. ‘One can show, and two can wait,’ he says. Irma looks at the small stand beside the trays and offers to set the screen behind it. The paper remains open and plain side up on the gray tray."
        "You chose the fold show."
        :after #("make-plan")
        :group "show-choice"
        :pattern "choose the fold with ?thing")

      (Beat "fold-sheet" "fold-sheet" luka.id
        "Luka lifts the sheet from the gray tray, turns the side with the pattern up and folds one end over two circles. He sets it on the little stand. One blue circle shows beside the plain back of the fold. ‘There you are,’ he whispers to it. The other two circles are covered, not rubbed away."
        "Luka folded the sheet and set it on the stand."
        :after #("fold-choice")
        :reveal #(#(sheet stand))
        :pattern "make the peek with ?thing")

      (Beat "stage-fold" "stage-fold" irma.id
        "Irma sets her card screen upright on the pavement behind the little stand. Luka moves his head from side to side, checking that the one circle can be seen. ‘It's looking at us,’ he says. Aled leans down to its height and gives the circle a quiet hello. The fold stays closed."
        "Irma set the screen behind the folded sheet."
        :after #("fold-sheet")
        :reveal #(#(screen road.id))
        :pattern "set the peek stage with ?thing")

      (Beat "fold-end" "finish-fold" irma.id
        "Luka presents the folded sheet, leaving one circle in view. He tells Aled that two circles are waiting under the fold, and Aled asks the visible one if it feels alone. Luka laughs. The sheet stays on its stand with the screen behind it. Irma looks at the circle and says softly, ‘A very small audience.’"
        "The fold show ends with one circle visible."
        :after #("stage-fold")
        :pattern "present the peek with ?thing")

      (Beat "ask-earlier" "ask-earlier" irma.id
        "Irma remembers noticing the mat when she was at home earlier. ‘Blue, oval, coir, and plain,’ she says. ‘I didn't see a picture on either side.’ She rubs her thumb and finger together as if feeling the rough fibers again. ‘Paper is a different thing, but a plain side can be useful in a show.’"
        "Irma described the mat she saw earlier."
        :after #("compare")
        :pattern "ask ?thing what she saw earlier")

      (Beat "ask-mistake" "ask-mistake" aled.id
        "Aled recalls holding the turned paper near the light. ‘I thought the blue might show through. It didn't,’ he says. ‘Luka noticed the difference before I did.’ He smiles at Luka, who puts both hands over his eyes and says that he cannot see anyone at all. Aled answers, ‘An excellent test.’"
        "Aled recalled his mistaken prediction."
        :after #("turn-sheet")
        :pattern "ask ?thing about his guess")

      (Beat "ask-audience" "ask-audience" luka.id
        "Luka says a show needs someone who hasn't already counted every circle. ‘You can watch, even if you know the trick,’ he tells you. He practices a deep bow and nearly loses his balance, then puts one foot back on the pavement. ‘That was the difficult part,’ he says, trying not to laugh."
        "Luka invited the visitor to watch."
        :after #("make-plan")
        :pattern "ask ?thing about the audience")
     )
    :rooms [road.id "northmere-lane" home.id]
    :closed [home.id]
    :cast {aled.id road.id irma.id road.id luka.id road.id}
    :props {mat.id home.id
            sheet blue-tray
            blue-tray road.id
            gray-tray road.id
            stand road.id
            screen None}
    :local {sheet (Entity "feature" "the circle sheet" #("sheet" "paper")
                    "A sheet of thick paper has three blue circles on one side and a plain back.")
            blue-tray (Entity "feature" "the blue tray" #("blue tray")
                        "A small blue tray stands on the pavement.")
            gray-tray (Entity "feature" "the gray tray" #("gray tray")
                        "A small gray tray stands beside the blue one.")
            stand (Entity "feature" "the little stand" #("stand")
                    "A little stand can support a folded sheet.")
            screen (Entity "feature" "the card screen" #("screen")
                     "A pale card screen can stand behind the show.")}
    :fixtures [mat.id sheet blue-tray gray-tray stand screen]
    :open-holders {blue-tray "on" gray-tray "on" stand "on"}
    :aliases {aled.id #("aled") irma.id #("irma") luka.id #("luka")
              mat.id #("doormat" "mat")}
    :answers {"where is the sheet" sheet-place
              "which side can we see" visible-side
              "what did irma see" mat-memory
              "what is the show plan" show-plan
              "where is the screen" screen-place}
    :village v))

(setv common
  #("ask luka about the circles"
    "which side can we see"
    "ask aled to try a turn"
    "watch the turn with aled"
    "which side can we see"
    "ask irma about the mat"
    "ask luka where the circles went"
    "plan the show with luka"))

(setv walkthroughs
  {"return-end"
    (+ common
       #("choose the return with luka"
         "which side can we see"
         "bring the circles back with aled"
         "which side can we see"
         "set the return stage with irma"
         "present the return with irma"))
   "fold-end"
    (+ common
       #("choose the fold with luka"
         "which side can we see"
         "make the peek with luka"
         "which side can we see"
         "set the peek stage with irma"
         "present the peek with irma"))})

(setv optional-walkthroughs
  {"fold-end"
    (+ common
       #("ask irma what she saw earlier"
         "ask aled about his guess"
         "ask luka about the audience"
         "go to northmere lane"
         "go to basin edge"
         "choose the fold with luka"
         "make the peek with luka"
         "which side can we see"
         "set the peek stage with irma"
         "present the peek with irma"))})
