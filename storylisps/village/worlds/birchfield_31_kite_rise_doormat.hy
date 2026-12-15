"The two turns of Edna and Tess."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "birchfield-31-kite-rise-doormat")
      home (v.fact "birchfield-31-kite-rise")
      street (v.fact "kite-rise")
      edna (v.fact "edna-marsh")
      tess (v.fact "tess-lark")
      stand "turns-center-stand"
      edna-pad "turns-edna-pad"
      tess-pad "turns-tess-pad"
      board "turns-blue-board"
      slip "turns-color-slip"
      copy-strip "turns-copy-strip"
      cloth "turns-folded-cloth")

(assert (= (mat.attribute "base") "coir"))
(assert (= (mat.one "owner") home.id))
(assert (not (mat.allowed? "shift" edna.id)))
(assert (and (= (get edna.fields "pronouns") "she")
             (= (get tess.fields "pronouns") "she")
             (= (get home.fields "access") "family")))
(assert (in "birch-walk" (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("birchfield-31-kite-rise-doormat"
                     "birchfield-31-kite-rise"
                     "kite-rise"
                     "edna-marsh"
                     "tess-lark"))

(defn board-place [w]
  (at-item w board))

(defn slip-place [w]
  (cond
    (in "tuck-slip" w.story)
      "Edna has the color slip in her pocket. Its dots are no longer visible."
    (in "show-slip" w.story)
      "The color slip is open on the center stand. Its dots are visible for now."
    True
      "Edna has not set the color slip out yet."))

(defn slip-colors [w]
  (cond
    (in "read-slip" w.story)
      "You read red on the left and blue on the right. That is what the slip showed when it was open."
    (in "show-slip" w.story)
      "The open slip shows red on the left and blue on the right."
    True
      "You cannot see the dots yet."))

(defn turns-state [w]
  (cond
    (in "edna-second" w.story)
      "Tess used the board first; Edna has now used it too."
    (in "tess-second" w.story)
      "Edna used the board first; Tess has now used it too."
    (in "tess-first" w.story)
      "Tess has used the board. Edna's turn is still to come."
    (in "edna-first" w.story)
      "Edna has used the board. Tess's turn is still to come."
    (in "choose-tess" w.story)
      "Tess is to have the first turn, but the choice did not move the board."
    (in "choose-edna" w.story)
      "Edna is to have the first turn, but the choice did not move the board."
    (in "promise-tess" w.story)
      "You promised Edna and Tess a turn each. Neither has used the board yet."
    (in "promise-edna" w.story)
      "You promised Edna a turn. Tess has not yet asked you for hers."
    True
      "No turn has been promised yet."))

(defn copy-place [w]
  (at-item w copy-strip))

(defn cloth-place [w]
  (at-item w cloth))

(defn mat-answer [w]
  "Edna's home has a plain red oval coir doormat. The mat has no mark; it stays at 31 Kite Rise.")

(defn mistake-answer [w]
  (if (in "show-slip" w.story)
    "Tess thought the flash of color was on the mat. Edna showed her that it came from a slip in her pocket."
    "Tess has not yet said what she thinks she saw."))

(setv story-type
 (connected-story
  "Edna and Tess and the Two Dots"
  street.id
  "A red flash flies out of Edna's pocket and is gone again. Tess points at the door of 31 Kite Rise. ‘Was that on the mat?’ ‘No,’ Edna says, holding her pocket shut. Between them is a blue board on a small stand. Edna and Tess both want it, and each wants you to see that the other gets a turn."
  "Keep both promises, notice the brief clue, and help Edna and Tess use the same board in an order they can accept."
  {"tess-end" #("board-with-tess"
                "The board rests by Tess's folded cloth. Edna has her copied dots.")
   "edna-end" #("board-with-edna"
                "The board rests by Edna's copied dots. Tess has her folded cloth.")}
  #(
    (Beat "promise-edna" "promise-edna" edna.id
      "Edna keeps one hand over her pocket. ‘I want to copy two dots onto a strip. The board will give me a firm place to write.’ She looks at Tess. ‘She needs it too. Will you see that we both get a turn?’ You promise. Edna's quick smile comes back, though her fingers stay pressed against the pocket."
      "You promised Edna that she and Tess would both get a turn."
      :pattern "promise ?thing a turn")

    (Beat "promise-tess" "promise-tess" tess.id
      "Tess presses a length of blue cloth against her arm. ‘I need that straight edge for a fold,’ she says. ‘I can wait for a turn, but please don't let the board go away before I get one.’ You promise her the same board. She sets a clear pad beside the stand near each woman; the board remains in the middle."
      "You promised Tess a turn with the same board."
      :after #("promise-edna")
      :pattern "promise ?thing the board later")

    (Beat "show-slip" "show-slip" tess.id
      "Tess points toward the house again. ‘I thought I saw red on the mat.’ Edna laughs softly. ‘The mat is plain. The flash came from my pocket.’ She opens a little paper slip on the stand. A red dot and a blue dot face you; the fold runs close to the red. Tess bends nearer. ‘Oh. I was looking in the wrong place.’"
      "Tess found that the flash came from Edna's slip, not the mat."
      :after #("promise-tess")
      :reveal #(#(slip stand))
      :pattern "follow the flash with ?thing")

    (Beat "read-slip" "read-slip" slip
      "You read the dots from left to right: red, then blue. Tess had taken the fold for the edge and guessed the order the other way round. ‘That would have made my answer wrong,’ she says, straightening up. Edna nods. ‘I want my copy in the same order. Please remember it while I put this away.’"
      "You saw red on the left and blue on the right."
      :after #("show-slip")
      :pattern "read the dots on ?thing")

    (Beat "tuck-slip" "tuck-slip" edna.id
      "Edna folds the little slip along its old crease and puts it deep in her pocket. The dots disappear. ‘It's the only slip I brought,’ she says. ‘I don't want the breeze to take it.’ Tess points at the empty stand. ‘Good thing we looked before you folded it. I was quite sure the blue came first.’"
      "Edna put the slip away after you read it."
      :after #("read-slip")
      :reveal #(#(slip edna.id))
      :pattern "fold the slip with ?thing")

    (Beat "weigh-turns" "weigh-turns" edna.id
      "Edna rests a finger on her blank strip. Tess smooths the cloth over her arm. ‘I can go first or wait,’ Edna says, ‘as long as the board comes to me before we finish.’ Tess agrees. The board is still on the center stand. You can offer either woman the first turn; the other will use it afterward."
      "Edna and Tess agreed to either order, with a turn for each."
      :after #("tuck-slip")
      :pattern "weigh the turns with ?thing")

    (Beat "choose-edna" "choose-edna" edna.id
      "‘Edna first,’ you say. She nods and holds her blank strip ready. Tess steps back from her pad, keeping the cloth over her arm. ‘I'll have my turn after the dots,’ she says. Your choice has not moved the board: it is still on the center stand, with room on either side to slide it."
      "Edna will use the board first; it is still on the stand."
      :after #("weigh-turns")
      :group "first-turn"
      :pattern "offer the first turn to ?thing")

    (Beat "board-edna-first" "board-edna-first" edna.id
      "You slide the blue board from the center stand onto Edna's pad. It makes a soft scrape, then lies flat beside her blank strip. Edna steadies the pad with one hand but leaves the board where you put it. Tess watches the open space on the stand. ‘I can see where it's going next,’ she says."
      "You moved the board from the stand to Edna's pad."
      :after #("choose-edna")
      :reveal #(#(board edna-pad))
      :pattern "slide the board to ?thing")

    (Beat "edna-first" "edna-first" edna.id
      "Edna lays her strip against the board and makes two dots. ‘Red, then blue,’ you say, and she checks their order with you. She leaves the finished strip on her pad, clear of the board. ‘There. I can read that without opening my pocket again.’ Tess leans over for a look, then holds up her cloth."
      "Edna copied red then blue and left the strip on her pad."
      :after #("board-edna-first")
      :reveal #(#(copy-strip edna-pad))
      :pattern "trace the order with ?thing")

    (Beat "board-tess-second" "board-tess-second" tess.id
      "You lift the board clear of Edna's strip and set it on Tess's pad. Edna keeps her copy beside her; it does not travel with the board. Tess lays a hand along the straight edge. ‘That's the one I wanted,’ she says. She turns the cloth so its long edge faces the board, ready to make her fold."
      "You moved the board from Edna's pad to Tess's pad."
      :after #("edna-first")
      :reveal #(#(board tess-pad))
      :pattern "pass the board across to ?thing")

    (Beat "tess-second" "tess-second" tess.id
      "Tess draws the cloth against the board's straight edge and folds it. She presses the crease with her palm, then places the folded cloth beside the board on her pad. ‘Much better than the edge I guessed by eye,’ she says. Edna holds up her strip. Tess checks its red and blue dots, then smiles at the neat fold."
      "Tess used the board and left the folded cloth on her pad."
      :after #("board-tess-second")
      :reveal #(#(cloth tess-pad))
      :pattern "line the cloth beside ?thing")

    (Beat "tess-end" "tess-end" tess.id
      "Tess leaves the board on her pad for the moment and lifts a corner of the folded cloth to show Edna the crease. ‘You got the dots; I got the edge,’ she says. Edna taps her strip beside her. The little slip stays in her pocket. You have kept both turns, and the board has not been carried away."
      "Both turns are complete; the board remains by Tess."
      :after #("tess-second")
      :pattern "leave the board with ?thing")

    (Beat "choose-tess" "choose-tess" tess.id
      "‘Tess first,’ you say. She slips the cloth off her arm and holds it ready. Edna puts her blank strip by her pad. ‘I'll wait for the board,’ she says, ‘and keep the order in mind.’ The choice has not moved anything: the blue board still rests on the center stand between Edna's pad and Tess's pad."
      "Tess will use the board first; it is still on the stand."
      :after #("weigh-turns")
      :group "first-turn"
      :pattern "offer the early turn to ?thing")

    (Beat "board-tess-first" "board-tess-first" tess.id
      "You slide the blue board from the center stand onto Tess's pad. The wood makes a low scrape. Tess catches the far edge and settles it flat, then spreads her cloth beside it. Edna keeps her strip clear on the other pad. ‘I'll be ready when she's done,’ she says, touching the place where she plans to write."
      "You moved the board from the stand to Tess's pad."
      :after #("choose-tess")
      :reveal #(#(board tess-pad))
      :pattern "shift the board toward ?thing")

    (Beat "tess-first" "tess-first" tess.id
      "Tess draws the cloth along the board's straight edge and folds it. She presses the crease with the flat of her hand, then sets the folded cloth beside the board. ‘That edge is much better than my guess,’ she says. Edna watches the board, not the cloth. Tess takes her hand away so you can move it."
      "Tess used the board and left the folded cloth on her pad."
      :after #("board-tess-first")
      :reveal #(#(cloth tess-pad))
      :pattern "straighten the cloth with ?thing")

    (Beat "board-edna-second" "board-edna-second" edna.id
      "You lift the board clear of Tess's folded cloth and set it on Edna's pad. The cloth stays with Tess. Edna runs a finger along the board, then places her blank strip against it. ‘Tell me the order once more when I'm ready,’ she says. Tess watches her pad as the board leaves it and gives a small nod."
      "You moved the board from Tess's pad to Edna's pad."
      :after #("tess-first")
      :reveal #(#(board edna-pad))
      :pattern "bring the board across to ?thing")

    (Beat "edna-second" "edna-second" edna.id
      "‘Red, then blue,’ you say. Edna makes the two dots on her strip against the firm board, then leaves the copy on her pad. Tess bends to check. ‘That's the order I got wrong,’ she says. Edna smiles. ‘And it's the order we saw when the slip was open.’ The board stays beside the finished strip."
      "Edna copied red then blue and left the strip on her pad."
      :after #("board-edna-second")
      :reveal #(#(copy-strip edna-pad))
      :pattern "copy the dots beside ?thing")

    (Beat "edna-end" "edna-end" edna.id
      "Edna leaves the board on her pad and holds one end of the copied strip against the breeze. Tess lifts her folded cloth to show the straight crease. ‘I thought the dots were on the mat,’ she says and laughs at herself. Edna touches her pocket. The original slip is tucked away, and the copy lies beside the board."
      "Both turns are complete; the board remains by Edna."
      :after #("edna-second")
      :pattern "rest the board beside ?thing")

    (Beat "mat-story" "mat-story" edna.id
      "‘It's a red coir mat,’ Edna says, looking toward her door. ‘Oval, plain, and just right for wiping boots. There aren't any dots on it.’ She rubs a thumb over her pocket. ‘I know what I keep there, even if a bit of paper does try to get out now and then.’ Tess gives the pocket a doubtful look."
      "Edna described the plain doormat at her home."
      :after #("promise-edna")
      :pattern "ask ?thing about her mat")

    (Beat "edge-story" "edge-story" tess.id
      "Tess holds her hands apart to show the length of the fold she wanted. ‘A straight edge gives my fingers something to follow,’ she says. ‘I can make a fold without one, but I like seeing the edge before I press it.’ She glances at Edna. ‘A board can be useful for more than one kind of work.’"
      "Tess explained why the straight edge helps her fold."
      :after #("promise-tess")
      :pattern "ask ?thing about the edge")

    (Beat "pocket-story" "pocket-story" edna.id
      "Edna pats her pocket. ‘I folded that little slip myself. The crease is close enough to one dot to make a quick look rather misleading.’ She looks at Tess with a quick smile. ‘I don't mind your mistake. I'm glad you said what you thought you saw, so we had a reason to look properly.’"
      "Edna explained why a quick look at the slip could be confusing."
      :after #("read-slip")
      :pattern "listen to ?thing about the fold")

    (Beat "colors-story" "colors-story" tess.id
      "‘I was sure the blue came first when I looked at that fold,’ Tess says. ‘Then you read the open slip, and I saw the red on the left.’ She makes two dots in the air with her finger. ‘It's easy to be certain about a quick look. I like having another pair of eyes nearby.’"
      "Tess described her earlier mistake about the dots."
      :after #("read-slip")
      :pattern "ask ?thing about the colors")
   )
  :rooms [street.id home.id]
  :closed [home.id]
  :cast {edna.id street.id tess.id street.id}
  :props {mat.id home.id
          stand street.id
          edna-pad street.id
          tess-pad street.id
          board stand
          slip None
          copy-strip None
          cloth None}
  :local {stand (Entity "feature" "the center stand" #("center stand" "stand")
                 "A small stand between Edna and Tess.")
          edna-pad (Entity "feature" "Edna's pad" #("edna pad")
                    "A clear pad near Edna, with room for the board and a strip.")
          tess-pad (Entity "feature" "Tess's pad" #("tess pad")
                    "A clear pad near Tess, with room for the board and cloth.")
          board (Entity "feature" "the blue board" #("blue board" "board")
                  "A blue board with a firm face and a straight edge.")
          slip (Entity "feature" "the color slip" #("color slip" "slip")
                 "The open paper slip has a red dot on the left and a blue dot on the right. A fold runs close to the red dot.")
          copy-strip (Entity "feature" "the copied strip" #("copied strip" "strip")
                       "Edna's strip has a red dot on the left and a blue dot on the right.")
          cloth (Entity "feature" "the folded cloth" #("folded cloth" "cloth")
                  "Tess's blue cloth has a straight crease.")}
  :fixtures [mat.id stand edna-pad tess-pad board slip copy-strip cloth]
  :open-holders {stand "on" edna-pad "on" tess-pad "on"}
  :aliases {edna.id #("edna") tess.id #("tess") mat.id #("doormat" "mat")}
  :answers {"where is the board" board-place
            "where is the slip" slip-place
            "what did the slip show" slip-colors
            "who has had a turn" turns-state
            "where is the copy" copy-place
            "where is the cloth" cloth-place
            "what is the mat like" mat-answer
            "what did tess get wrong" mistake-answer}
  :village v))

(setv common
  #("promise edna a turn"
    "promise tess the board later"
    "where is the slip"
    "follow the flash with tess"
    "where is the slip"
    "examine color slip"
    "read the dots on color slip"
    "where is the slip"
    "fold the slip with edna"
    "where is the slip"
    "weigh the turns with edna"
    "where is the board"))

(setv walkthroughs
  {"tess-end"
   (+ common
      #("offer the first turn to edna"
        "where is the board"
        "slide the board to edna"
        "where is the board"
        "where is the copy"
        "trace the order with edna"
        "where is the copy"
        "where is the board"
        "pass the board across to tess"
        "where is the board"
        "where is the cloth"
        "line the cloth beside tess"
        "where is the cloth"
        "leave the board with tess"))
   "edna-end"
   (+ common
      #("offer the early turn to tess"
        "where is the board"
        "shift the board toward tess"
        "where is the board"
        "where is the cloth"
        "straighten the cloth with tess"
        "where is the cloth"
        "where is the board"
        "bring the board across to edna"
        "where is the board"
        "where is the copy"
        "copy the dots beside edna"
        "where is the copy"
        "rest the board beside edna"))})

(setv optional-walkthroughs
  {"tess-end"
   (+ common
      #("ask edna about her mat"
        "ask tess about the edge"
        "listen to edna about the fold"
        "offer the first turn to edna"
        "slide the board to edna"
        "trace the order with edna"
        "pass the board across to tess"
        "line the cloth beside tess"
        "ask tess about the colors"
        "who has had a turn"
        "what did the slip show"
        "leave the board with tess"))
   "edna-end"
   (+ common
      #("ask tess about the edge"
        "offer the early turn to tess"
        "shift the board toward tess"
        "straighten the cloth with tess"
        "bring the board across to edna"
        "copy the dots beside edna"
        "ask edna about her mat"
        "listen to edna about the fold"
        "ask tess about the colors"
        "who has had a turn"
        "what did tess get wrong"
        "rest the board beside edna"))})
