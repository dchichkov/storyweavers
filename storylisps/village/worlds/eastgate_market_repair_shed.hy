"Two Sheets on Market Walk"

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      shed (v.fact "market-repair-shed")
      street (v.one shed.id "street")
      enzo (v.fact "enzo-lane")
      ciro (v.fact "ciro-lane")
      mat "sheet-fall-street-mat"
      board "sheet-fall-test-board"
      blue "sheet-fall-blue-paper"
      white "sheet-fall-white-paper")

(assert (= (get shed.fields "access") "staff"))
(assert (= (street.attribute "access") "open"))
(assert (shed.allowed? "manage" enzo.id))
(assert (in enzo.id (ciro.targets "parent")))
(assert (and (= (get enzo.fields "pronouns") "he")
             (= (get ciro.fields "pronouns") "he")))

(setv entry-room street.id
      anchor-facts #("market-repair-shed" "market-walk" "enzo-lane" "ciro-lane"))

(defn blue-place [w] (at-item w blue))
(defn white-place [w] (at-item w white))

(defn shapes [w]
  (cond
    (in "roll-white" w.story)
      "The blue paper is open and flat. The white paper is rolled into a loose ball."
    (in "open-blue" w.story)
      "Both papers are open and flat."
    True
      "The blue paper is a loose ball. The white paper is open and flat."))

(defn enzo-thought [w]
  (if (in "match-papers" w.story)
    "Enzo no longer thinks the blue ball fell first because it had less paper. He saw the two open sheets match and wants to test their shapes."
    "Enzo thought the blue ball fell first because it contained less paper. He has not yet seen the two sheets open together."))

(defn ciro-thought [w]
  (if (in "match-papers" w.story)
    "Ciro's guess that the blue ball could be a full sheet was right. He wants to see what happens when the shapes change."
    "Ciro thinks the blue ball might open into a sheet as big as the white one, though he has not yet matched them."))

(defn test-state [w]
  (cond
    (in "spread-pair" w.story)
      "The two flat sheets fell slowly and are now together on the board."
    (in "release-pair" w.story)
      "The two flat sheets have fallen onto the mat. They have not yet been moved to the board."
    (in "lift-pair" w.story)
      "Ciro and Enzo hold one flat sheet each, ready for the drop."
    (in "choose-pair" w.story)
      "The two flat sheets are still on the board. The next test has been chosen, but the sheets have not been lifted."
    (in "show-ball" w.story)
      "The blue sheet is open on the board. The white ball remains on the mat after the drop."
    (in "release-ball" w.story)
      "The white ball and the open blue sheet have both landed on the mat."
    (in "roll-white" w.story)
      "The white sheet is now a ball on the mat; the open blue sheet is on the board."
    (in "choose-switch" w.story)
      "The shapes have not been switched yet. Both sheets remain open on the board."
    (in "match-papers" w.story)
      "The sheets have been opened and matched. No second drop has been chosen yet."
    True
      "The first drop is over. The blue ball landed before the flat white paper."))

(defn first-fall [w]
  "Ciro and Enzo saw the blue ball land before the open white sheet. That was one drop, not a count of every possible drop.")

(setv story-type
  (connected-story
    "Ciro's Falling Sheets"
    street.id
    "A blue paper ball taps the mat, and only then does a broad white sheet settle beside it. Enzo looks up. ‘I thought the little one would land first, but I didn't expect that much time between them.’ Ciro crouches by the papers. ‘Are you sure it's little?’ The two are outside the Market Repair Shed on Market Walk, with a low board beside their mat."
    "Find out what is inside the blue ball, then choose a second drop to test the papers."
    {"switch-end" #("switched-shapes" "The blue sheet is open on the board; the white paper remains a ball on the mat.")
     "pair-end" #("two-flat-sheets" "Both sheets lie open together on the board.")}
    #(
      (Beat "hear-fall" "hear-fall" ciro.id
        "Ciro points at the blue ball without picking it up. ‘I let both go from here,’ he says, holding his hand level with his shoulder. ‘The ball went down quickly. The white one moved from side to side.’ Enzo grins. ‘I thought less paper would be quicker.’ Ciro says quietly, ‘I don't know how much paper is in that ball.’"
        "Ciro described the first drop and questioned the size it seemed to be."
        :pattern "ask ?thing about the fall")

      (Beat "predict" "predict" enzo.id
        "You ask Enzo what he expects to find. He points to the ball. ‘A small piece, I'm sure. It looks so much smaller than the white sheet.’ Ciro raises one finger. ‘I think it might be the same size, all folded up.’ Neither touches the papers yet. Enzo wants to know which guess fits before they make another drop."
        "Enzo predicted a smaller piece; Ciro predicted a full sheet."
        :after #("hear-fall")
        :pattern "share a prediction with ?thing")

      (Beat "compare-edges" "compare-edges" ciro.id
        "You crouch beside Ciro and follow a blue edge with your eye. It goes under another fold and disappears. ‘That's a long way for a little piece to go,’ he says. Enzo leans in, then draws back. ‘It could still be short inside.’ The white sheet lies beside the ball, its four corners showing against the dark mat."
        "A folded blue edge gave Ciro a reason to look inside."
        :after #("predict")
        :pattern "trace the blue edge with ?thing")

      (Beat "open-blue" "open-blue" ciro.id
        "You lift the blue ball from the mat and open it carefully on the low board. It makes a crackle under your fingers. Ciro holds one corner while you ease out the last fold; the paper is still creased, but it reaches across most of the board. Enzo watches the blue surface grow. The white paper remains on the mat for the moment."
        "The blue ball was opened on the board."
        :after #("compare-edges")
        :reveal #(#(blue board))
        :pattern "open the blue paper with ?thing")

      (Beat "match-papers" "match-papers" enzo.id
        "You bring the white paper from the mat and lay it over the blue one. The corners match, even though the blue creases keep the edges from lying quite flat. Enzo gives a short laugh. ‘I was wrong about there being less paper. The ball only looked smaller.’ He wants to know whether changing the shape changes the fall."
        "The matching sheets changed Enzo's mind about the amount of paper."
        :after #("open-blue")
        :reveal #(#(white board))
        :pattern "match the papers with ?thing")

      (Beat "plan-test" "plan-test" ciro.id
        "Ciro slides a finger through the air above the board. ‘We could roll the white one and leave the blue one open. Then the other color would be the ball.’ Enzo offers another idea: ‘Or drop both open and see how they fall together.’ Ciro looks at you. ‘Which would you like to try first?’ Neither sheet moves."
        "Ciro and Enzo offered two different second drops."
        :after #("match-papers")
        :pattern "weigh the next test with ?thing")

      (Beat "choose-switch" "choose-switch" ciro.id
        "‘Let's change which one is the ball,’ you say. Ciro nods at the white sheet. ‘Then the blue one gets a turn falling open.’ Enzo holds his hands apart to show where he will release them, but doesn't touch either sheet. The papers remain flat on the board; choosing the test has not yet changed their shapes."
        "The visitor chose to switch which sheet is rolled."
        :after #("plan-test")
        :group "second-drop"
        :pattern "choose the switched shapes with ?thing")

      (Beat "roll-white" "roll-white" enzo.id
        "You gather the white sheet gently into a loose ball, leaving the blue sheet open. Enzo places the white ball on the mat while you smooth one blue corner against the board. ‘The colors have changed places,’ he says, ‘but the ball is still the smaller shape.’ Ciro holds his hand above the papers, ready to mark the same release height."
        "The white sheet became a ball on the mat."
        :after #("choose-switch")
        :reveal #(#(white mat))
        :pattern "roll the white paper with ?thing")

      (Beat "release-ball" "release-ball" ciro.id
        "Ciro holds the white ball and you hold the open blue sheet. At his count you release them from the same height above the mat. The ball taps down first; the blue sheet turns and settles afterward. Enzo watches both land. ‘This time it was the white ball,’ he says. ‘I was looking at the shape, not a smaller piece of paper.’"
        "The white ball landed before the open blue sheet."
        :after #("roll-white")
        :reveal #(#(blue mat) #(white mat))
        :pattern "release the switched papers with ?thing")

      (Beat "show-ball" "show-ball" enzo.id
        "You lift the blue sheet back onto the board and spread it open. The white ball stays on the mat beside it. Enzo bends close to the creases. ‘We didn't prove what every sheet will do,’ he says, ‘but changing the color of the ball didn't stop it landing first here.’ Ciro looks briefly at the white ball, thinking."
        "The open blue sheet was placed on the board beside the white ball."
        :after #("release-ball")
        :reveal #(#(blue board))
        :pattern "set out the switched papers with ?thing")

      (Beat "switch-end" "switch-end" ciro.id
        "Ciro points from the flat blue paper to the white ball. ‘I want to keep them like this until I can show someone the two drops,’ he says. Enzo smiles. ‘Start with the bit where I guessed wrong.’ Ciro does, copying Enzo's voice in a bright way. Enzo laughs and asks him not to make the voice quite so bright."
        "Ciro kept the two shapes visible for a later explanation."
        :after #("show-ball")
        :pattern "leave the switched shapes with ?thing")

      (Beat "choose-pair" "choose-pair" enzo.id
        "‘Let's drop them both open,’ you say. Enzo looks from one sheet to the other. ‘Then we can see whether two flat sheets fall more alike than the ball and the sheet did.’ Ciro holds his hands ready but leaves the papers where they are. Both are still open on the board; the next drop has only been chosen."
        "The visitor chose a drop with both sheets open."
        :after #("plan-test")
        :group "second-drop"
        :pattern "choose the flat pair with ?thing")

      (Beat "lift-pair" "lift-pair" ciro.id
        "You pass the blue sheet to Ciro and the white one to Enzo. They raise them over the mat, holding the top edges at the same height. The blue paper keeps a little of its old crease. ‘Don't pull it tight,’ Ciro says. He wants to see what the opened sheet does as it is, not make it a new sheet."
        "Ciro and Enzo lifted one open sheet each."
        :after #("choose-pair")
        :reveal #(#(blue ciro.id) #(white enzo.id))
        :pattern "raise the flat papers with ?thing")

      (Beat "release-pair" "release-pair" enzo.id
        "You count, and Enzo and Ciro let go together. The sheets sway down rather than tapping straight onto the mat. Blue lands a moment before white, but neither makes the quick drop of the ball. ‘That was closer,’ Enzo says. Ciro points to the blue crease. ‘They aren't quite the same shape, even when both are open.’"
        "Both open sheets drifted down and landed close together."
        :after #("lift-pair")
        :reveal #(#(blue mat) #(white mat))
        :pattern "release the flat papers with ?thing")

      (Beat "spread-pair" "spread-pair" ciro.id
        "You gather the two sheets from the mat and spread them side by side on the board. Ciro puts a finger beside the blue crease without pressing it out. ‘I can still see where it was folded,’ he says. Enzo compares the corners again. The papers take up the same space on the board, though their surfaces aren't quite alike."
        "Both open sheets were placed side by side on the board."
        :after #("release-pair")
        :reveal #(#(blue board) #(white board))
        :pattern "spread the flat papers with ?thing")

      (Beat "pair-end" "pair-end" enzo.id
        "Enzo looks at the two open sheets and shakes his head at his first guess. ‘I was ready to call one a small piece without opening it.’ Ciro asks if they can leave the papers side by side for a while. ‘I want to see that crease when I tell the story.’ Enzo agrees, and moves his hands away from the board."
        "The two open sheets remain visible together."
        :after #("spread-pair")
        :pattern "leave the flat pair with ?thing")

      (Beat "ask-shed" "ask-shed" enzo.id
        "You ask why they brought the papers outside. Enzo nods toward the shed's white trim. ‘I wanted a little light for looking at them, and Ciro wanted room for a drop.’ He manages the workshop, but today the board and mat are out on the walk. Through the wide window there is a soft view of wood and tile."
        "Enzo explained why they brought the test outside."
        :after #("hear-fall")
        :pattern "ask ?thing about the shed")

      (Beat "ask-first-guess" "ask-first-guess" ciro.id
        "Ciro says his first guess came from watching the blue edge disappear into the ball. ‘I couldn't see where it ended. A fold can hide a lot.’ He makes a tiny square with his fingers, then opens his hands wide. ‘I didn't know the answer just by looking. I wanted to open it and find out.’"
        "Ciro explained what made him question the size it seemed to be."
        :after #("compare-edges")
        :pattern "ask ?thing about his first guess")

      (Beat "ask-air" "ask-air" enzo.id
        "Enzo holds his palm flat and moves it through the air, then turns it edge on. ‘You can feel a difference when you move your hand quickly,’ he says. ‘An open sheet meets the air in a different way from a ball.’ He stops his hand. ‘That gives us something to try, not an answer before we watch.’"
        "Enzo suggested that the paper's shape matters in air."
        :after #("match-papers")
        :pattern "ask ?thing about the air")

      (Beat "ask-height" "ask-height" ciro.id
        "Ciro lifts both hands level with his shoulders. ‘If one starts much higher, it has farther to go,’ he says. ‘I'd rather keep the starting height the same and watch the shapes.’ He lowers his hands again. He is talking about how to make the drops easier to compare, not claiming that every release will be exactly alike."
        "Ciro explained why he wants the same starting height."
        :after #("plan-test")
        :pattern "ask ?thing about the height")

      (Beat "ask-first-view" "ask-first-view" enzo.id
        "Enzo looks toward the mat. ‘At the first drop I saw a blue ball and a white sheet. The ball reached the mat first, and I guessed it was made from less paper.’ He taps the side of his head. ‘That last bit was a guess, not something I saw.’ He leaves room for Ciro to tell you what he noticed."
        "Enzo separated what he saw at the first drop from his guess."
        :after #("hear-fall")
        :pattern "ask ?thing what he saw first")
    )
    :rooms [street.id shed.id]
    :closed [shed.id]
    :cast {enzo.id street.id ciro.id street.id}
    :props {mat street.id board street.id blue mat white mat}
    :local {
      mat (Entity "feature" "the street mat" #("mat")
        "A dark mat on the public walk, with room for two pieces of paper.")
      board (Entity "feature" "the test board" #("board")
        "A low board beside the mat, broad enough for the papers.")
      blue (Entity "feature" "the blue paper" #("blue paper" "blue sheet")
        "Blue paper with visible creases.")
      white (Entity "feature" "the white paper" #("white paper" "white sheet")
        "White paper for the same small test.")
    }
    :fixtures [mat board blue white]
    :open-holders {mat "on" board "on"}
    :aliases {enzo.id #("enzo") ciro.id #("ciro")}
    :answers {
      "where is the blue paper" blue-place
      "where is the white paper" white-place
      "what shape are the papers" shapes
      "what does enzo think" enzo-thought
      "what does ciro think" ciro-thought
      "what happened in the first drop" first-fall
      "what is happening in the test" test-state}
    :village v))

(setv common
  #("ask ciro about the fall"
    "what shape are the papers"
    "share a prediction with enzo"
    "trace the blue edge with ciro"
    "where is the blue paper"
    "open the blue paper with ciro"
    "where is the blue paper"
    "match the papers with enzo"
    "what does enzo think"
    "weigh the next test with ciro"))

(setv switched
  #("choose the switched shapes with ciro"
    "what is happening in the test"
    "roll the white paper with enzo"
    "what shape are the papers"
    "release the switched papers with ciro"
    "set out the switched papers with enzo"
    "where is the blue paper"
    "where is the white paper"
    "leave the switched shapes with ciro"))

(setv flat-pair
  #("choose the flat pair with enzo"
    "what is happening in the test"
    "raise the flat papers with ciro"
    "where is the blue paper"
    "release the flat papers with enzo"
    "spread the flat papers with ciro"
    "where is the blue paper"
    "where is the white paper"
    "leave the flat pair with enzo"))

(setv walkthroughs
  {"switch-end" (+ common switched)
   "pair-end" (+ common flat-pair)})

(setv optional-walkthroughs
  {"switch-end"
    (+ common
       #("ask enzo about the shed"
         "ask ciro about his first guess"
         "ask enzo about the air"
         "ask ciro about the height"
         "ask enzo what he saw first"
         "what happened in the first drop")
       switched)
   "pair-end"
    (+ common
       #("ask enzo about the shed"
         "ask ciro about his first guess"
         "ask enzo about the air"
         "ask ciro about the height"
         "ask enzo what he saw first"
         "what does ciro think")
       flat-pair)})
