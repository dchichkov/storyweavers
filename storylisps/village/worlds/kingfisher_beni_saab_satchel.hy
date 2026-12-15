"Fia's paper fish and Beni's boat plan."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      satchel (v.fact "beni-saab-satchel")
      beni (v.fact "beni-saab")
      fia (v.fact "fia-saab")
      home (v.fact "kingfisher-21-kingfisher-way")
      workshop (v.fact "leat-boat-workshop")
      road (v.fact "kingfisher-way")
      fish "fish-plan-paper-fish"
      sheet "fish-plan-boat-sheet"
      patch "fish-plan-patch"
      board "fish-plan-board"
      rest "fish-plan-satchel-rest"
      strips "fish-plan-wood-strips"
      frame "fish-plan-frame")

(assert (and (= (satchel.one "owner") beni.id)
             (satchel.allowed? "shift" beni.id)
             (satchel.allowed? "lend" beni.id)))
(assert (= (satchel.attribute "base") "cloth"))
(assert (and (= (get beni.fields "pronouns") "he")
             (= (get fia.fields "pronouns") "she")
             (in beni.id (fia.targets "parent"))))
(assert (and (= (home.one "street") road.id)
             (= (get home.fields "access") "family")
             (= (road.attribute "access") "open")))
(assert (and (= (workshop.one "street") road.id)
             (= (get workshop.fields "access") "staff")
             (in beni.id (workshop.targets "workers"))))

(setv entry-room road.id
      anchor-facts #("beni-saab-satchel" "beni-saab" "fia-saab"
                     "kingfisher-21-kingfisher-way" "leat-boat-workshop"
                     "kingfisher-way"))

(defn satchel-place [w] (at-item w satchel.id))
(defn sheet-place [w] (at-item w sheet))
(defn frame-place [w] (at-item w frame))

(defn plan-state [w]
  (cond
    (in "support-end" w.story)
      "Fia's frame holds the sheet above the board. The wood strips are part of the frame."
    (in "support-shift" w.story)
      "The sheet is on the frame. The frame stands above the board."
    (in "build-frame" w.story)
      "The frame is made, but the sheet has not been moved onto it."
    (in "choose-support" w.story)
      "Fia chose to make a support. The sheet has not moved."
    (in "turn-end" w.story)
      "The sheet rests on the board after Beni and the visitor took turns holding it."
    (in "turn-shift" w.story)
      "The sheet is on the board. Beni and the visitor have been taking turns with its corners."
    (in "choose-turns" w.story)
      "Beni chose to take turns. The sheet has not moved."
    (in "compare-plans" w.story)
      "Beni and Fia have two ideas: take turns, or make a support."
    True "They have not settled on a way to hold the sheet."))

(defn mark-state [w]
  (cond
    (in "try-corner" w.story)
      "Fia lifted a corner too soon. A dark mark crossed one line; Beni can still read the plan."
    (in "spill-sheet" w.story)
      "The sheet fell onto the patch. Fia has not tried lifting its corner yet."
    True "The boat sheet has not fallen out."))

(defn fish-state [w]
  (if (in "hear-fish" w.story)
    "Fia put the paper fish under the satchel flap as a joke. It is on the street now."
    "A paper fish lies by Beni's boots. He does not yet know how it got there."))

(setv story-type
  (connected-story
    "The Fish in Beni's Satchel"
    road.id
    "A silver paper fish lies at Beni's boots on Kingfisher Way. He looks hard at his gray satchel. ‘That jumped out at me,’ he says, in a low voice. Fia has both hands over her mouth. Beni was bringing a rolled boat plan along the street; he wants to keep its lines clear while the ink dries."
    "Help Beni and Fia hold the boat plan while it dries."
    {"turn-end" #("turns" "The boat plan stays on the board, with no frame under it.")
     "support-end" #("support" "The boat plan stays on Fia's new frame above the board.")}
    #(
      (Beat "hear-fish" "hear-fish" fia.id
        "Fia takes her hands away from her mouth. ‘I put it under the flap. I thought the fish could say hello when Dad opened his bag.’ The silver paper catches the light at Beni's feet. He gives her a look, then laughs. ‘It did say hello. Rather louder than I expected.’ Fia wants him to look at the fish's folded tail."
        "Fia admitted making the paper fish jump."
        :pattern "ask ?thing about the fish")

      (Beat "spill-sheet" "spill-sheet" beni.id
        "You offer to steady the satchel. Beni still laughs as he tips it to show you the flap before you can reach it. A roll of paper slips out, opens, and lands on a clear patch of pavement. One dark line shines wet. ‘Oh, that's the boat plan,’ he says. Fia's smile disappears. Beni keeps hold of his satchel."
        "Beni tipped the satchel and the boat sheet fell onto the patch."
        :after #("hear-fish")
        :reveal #(#(sheet patch))
        :pattern "steady the satchel with ?thing")

      (Beat "notice-sheet" "notice-sheet" fia.id
        "Fia crouches beside the sheet. The paper has rolled at both ends, and the middle rises when she presses one edge flat. ‘It wants to be a hollow roll again,’ she says. Beni points out the wet ink and asks her not to press the drawing itself. She moves her fingers to a blank corner and holds it there for a moment."
        "Fia noticed how the rolled sheet lifts at the edges."
        :after #("spill-sheet")
        :pattern "study the curled paper with ?thing")

      (Beat "rest-satchel" "rest-satchel" beni.id
        "Beni sets his satchel on a low wooden rest beside the path. The gray cloth settles with a soft sound, and he closes the flap. ‘I'll want both hands free,’ he says. The rest is clear of the wet sheet. Fia watches him check that the satchel is steady, then points to the paper curling up from the pavement."
        "Beni set his own satchel on the rest."
        :after #("spill-sheet")
        :reveal #(#(satchel.id rest))
        :pattern "clear your hands with ?thing")

      (Beat "try-corner" "try-corner" fia.id
        "Fia lifts the corner, hoping to carry the sheet straight to the board. The other end rolls over before Beni can catch it. A wet line touches the paper and leaves a dark mark across another line. ‘I thought I could get both ends,’ she says. Beni looks closely. ‘I can still read it. Let's hold the ends together next time.’"
        "Fia's quick lift left a mark across a line."
        :after #("notice-sheet")
        :pattern "try the corner with ?thing")

      (Beat "compare-plans" "compare-plans" beni.id
        "Beni studies the broad board and the short wood strips beside it. ‘You and I could take turns holding the corners while Fia watches the ink,’ he says. Fia points at the strips. ‘Or we could make a frame to hold it up.’ Beni nods. Both ways need a second pair of hands; neither has moved the sheet yet."
        "Beni and Fia offered two ways to hold the sheet."
        :after #("try-corner" "rest-satchel")
        :pattern "weigh the two ideas with ?thing")

      (Beat "choose-turns" "choose-turns" beni.id
        "You choose to take turns. Beni puts one hand near a blank edge and waits for you to reach the other. ‘I'll tell you before I let go,’ he says. Fia kneels by the board, ready to watch the wet lines. The sheet is still on the patch; choosing hands has not carried it across the pavement."
        "Beni chose the taking-turns plan with the visitor."
        :after #("compare-plans")
        :group "holding-choice"
        :pattern "choose turns with ?thing")

      (Beat "turn-shift" "turn-shift" fia.id
        "At Fia's count, you and Beni lift the blank edges together. The paper rustles as you carry it the short distance to the board and lower it. Fia catches a corner before it curls over the drawing. ‘There,’ she says. Beni keeps his hand at the other end, and you hold the middle edge until she is ready."
        "The visitor and Beni moved the sheet onto the board."
        :after #("choose-turns")
        :reveal #(#(sheet board))
        :pattern "carry the sheet together with ?thing")

      (Beat "turn-smooth" "turn-smooth" beni.id
        "Beni asks you to hold his corner while he moves his hand to the opposite edge. You press the blank paper, not the ink. The corner lifts a little, then settles under your fingers. ‘Your turn, then mine,’ he says. Fia watches the lines from the side and tells him when his sleeve is clear of the drawing."
        "The visitor held a corner while Beni changed hands."
        :after #("turn-shift")
        :pattern "trade corners with ?thing")

      (Beat "turn-dry" "turn-dry" fia.id
        "Fia leans close without touching the ink. ‘That line doesn't shine now,’ she says. Beni changes places with you again so you can rest your fingers. A breeze lifts the silver tail of the paper fish, but the sheet stays flat under their hands. Fia waits, watching the dark mark as well as the long boat line."
        "Fia watched the ink while the others took another turn."
        :after #("turn-smooth")
        :pattern "watch the ink with ?thing")

      (Beat "turn-end" "turn-end" beni.id
        "Beni lifts his hand a little. The corner rises, but it no longer rolls over the drawing. He lets it settle on the board. ‘It can stay here while I fetch the rest of my things later,’ he says. Fia places the paper fish beside the board, not on the plan. Beni gives you a tired smile of thanks."
        "The sheet remains on the board after the turns."
        :after #("turn-dry")
        :pattern "leave the sheet flat with ?thing")

      (Beat "choose-support" "choose-support" fia.id
        "You choose Fia's idea. She lines up the wood strips with her eyes and holds her hands apart to show how wide the support could be. ‘A little frame, not a lid,’ she says. Beni agrees to help her make it while you hold the pieces. The sheet is still on the patch; there is no frame yet."
        "Fia chose to make a frame with help."
        :after #("compare-plans")
        :group "holding-choice"
        :pattern "choose a frame with ?thing")

      (Beat "build-frame" "build-frame" beni.id
        "You hold the short strips in place while Beni fits their ends together. Fia checks the space in the middle with her fingers. The wood clicks as Beni presses the last join. They set the finished frame over the board, leaving air under the place for the sheet. ‘Now it has a place of its own,’ Fia says."
        "The visitor helped Beni make the frame from the strips."
        :after #("choose-support")
        :reveal #(#(frame road.id) #(strips frame))
        :pattern "fit the strips with ?thing")

      (Beat "support-shift" "support-shift" fia.id
        "Fia counts while you and Beni lift the sheet by its blank edges. This time the two ends move together. You lower the paper onto the new frame; Fia guides a corner clear of the wood join. The sheet rests above the board with air beneath it. Beni keeps one finger nearby until the curl stops moving."
        "The visitor and Beni moved the sheet onto the frame."
        :after #("build-frame")
        :reveal #(#(sheet frame))
        :pattern "lift the sheet together with ?thing")

      (Beat "support-settle" "support-settle" beni.id
        "Beni touches the wood, not the drawing, and gives the frame a small push. It stays on the board. Fia watches the edge of the sheet rise and settle again. ‘The air can get under it,’ she says. Beni looks along the dark marked line and then at the open space below. ‘And we can take our hands away.’"
        "Beni tested the frame with the sheet on it."
        :after #("support-shift")
        :pattern "test the frame with ?thing")

      (Beat "support-end" "support-end" fia.id
        "Fia draws her hands back and waits. The sheet stays on the frame, its curled ends clear of the wet lines. ‘I like this better than holding my breath,’ she says. Beni laughs and looks underneath at the little space above the board. The wood strips stay fitted together, and the paper fish lies beside the work."
        "The sheet remains on the frame above the board."
        :after #("support-settle")
        :pattern "leave the frame standing with ?thing")

      (Beat "fish-tail" "fish-tail" fia.id
        "Fia describes folding the silver paper into a tail with two points. ‘I wanted it to look as if it was moving through water,’ she says. She had tucked the other end under Beni's satchel flap before he saw it. ‘I didn't think he'd jump.’ Her eyes shine at the memory, although she makes the fish's voice very quiet."
        "Fia explained how she made the fish joke."
        :after #("hear-fish")
        :pattern "ask ?thing about the tail")

      (Beat "bag-story" "bag-story" beni.id
        "Beni looks toward his satchel. ‘I brought the plan in that because it's light and easy to carry,’ he says. ‘The flap kept the roll from falling out until I tipped the bag.’ He rubs a thumb over his palm and smiles at Fia. ‘Next time I may check for fish before I show anyone inside.’"
        "Beni explained why he brought the plan in his satchel."
        :after #("rest-satchel")
        :pattern "ask ?thing about carrying the plan")

      (Beat "mark-story" "mark-story" fia.id
        "Fia traces a line in the air, well away from the paper. ‘I lifted this end first, and the other end rolled over,’ she says. ‘I heard it touch before I saw the mark.’ She had hoped to save Beni a lift. Now she knows the two ends need to move together, even when the paper looks light."
        "Fia described the earlier lift and its mark."
        :after #("try-corner")
        :pattern "ask ?thing what touched the ink")

      (Beat "wood-story" "wood-story" beni.id
        "Beni points out the ends of the short strips. ‘They fit together, but someone has to keep them level while I press the join,’ he says. He holds his hands apart to show the space a frame could leave beneath the paper. ‘A frame takes a little longer to make. Taking turns needs hands for longer instead.’"
        "Beni described the work each idea needs."
        :after #("compare-plans")
        :pattern "ask ?thing about the wood")

      (Beat "curl-story" "curl-story" fia.id
        "Fia makes a small roll with her hands. ‘When I pressed one end, the middle came up,’ she says. ‘It's been rolled so long it wants to stay that way.’ She turns her hands over and opens them. ‘I thought the board would be enough by itself. Then I saw how much it moved.’"
        "Fia recalled how the sheet curled on the patch."
        :after #("notice-sheet")
        :pattern "ask ?thing about the curl")
    )
    :rooms [road.id home.id workshop.id]
    :closed [home.id workshop.id]
    :cast {beni.id road.id fia.id road.id}
    :props {satchel.id beni.id
            fish road.id sheet None patch road.id board road.id
            rest road.id strips road.id frame None}
    :local {
      fish (Entity "feature" "the paper fish" #("fish")
             "A silver paper fish with a folded tail.")
      sheet (Entity "feature" "the boat sheet" #("sheet" "boat plan")
              "Beni's paper boat plan has long ink lines and curled ends.")
      patch (Entity "feature" "the clear patch" #("patch")
              "A clear patch of pavement beside the path.")
      board (Entity "feature" "the broad board" #("board")
              "A broad wooden board with room for the boat sheet.")
      rest (Entity "feature" "the wooden rest" #("rest")
             "A low wooden rest beside the path.")
      strips (Entity "feature" "the wood strips" #("strips")
               "Short wood strips with ends that fit together.")
      frame (Entity "feature" "the small frame" #("frame")
              "A small frame made from the short wood strips.")}
    :fixtures [satchel.id fish sheet patch board rest strips frame]
    :open-holders {patch "on" board "on" rest "on" frame "on"}
    :aliases {beni.id #("beni") fia.id #("fia") satchel.id #("satchel")}
    :answers {"where is benis satchel" satchel-place
              "where is the boat sheet" sheet-place
              "where is the frame" frame-place
              "what is the plan" plan-state
              "what happened to the ink" mark-state
              "where did the fish come from" fish-state}
    :village v))

(setv common
  #("ask fia about the fish"
    "steady the satchel with beni"
    "study the curled paper with fia"
    "clear your hands with beni"
    "try the corner with fia"
    "weigh the two ideas with beni"))

(setv walkthroughs
  {"turn-end"
   (+ common #("choose turns with beni"
               "carry the sheet together with fia"
               "trade corners with beni"
               "watch the ink with fia"
               "leave the sheet flat with beni"))
   "support-end"
   (+ common #("choose a frame with fia"
               "fit the strips with beni"
               "lift the sheet together with fia"
               "test the frame with beni"
               "leave the frame standing with fia"))})

(setv optional-walkthroughs
  {"turn-end"
   (+ common #("ask fia about the tail"
               "ask beni about carrying the plan"
               "ask fia what touched the ink"
               "ask beni about the wood"
               "ask fia about the curl"
               "choose turns with beni"
               "carry the sheet together with fia"
               "trade corners with beni"
               "watch the ink with fia"
               "leave the sheet flat with beni"))
   "support-end"
   (+ common #("choose a frame with fia"
               "fit the strips with beni"
               "ask fia about the tail"
               "ask beni about carrying the plan"
               "ask fia what touched the ink"
               "ask beni about the wood"
               "ask fia about the curl"
               "lift the sheet together with fia"
               "test the frame with beni"
               "leave the frame standing with fia"))})
