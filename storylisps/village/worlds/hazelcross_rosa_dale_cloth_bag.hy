"A wrong turn for Rosa's blue bag."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      bag (v.fact "rosa-dale-cloth-bag")
      rosa (v.fact "rosa-dale")
      femi (v.fact "femi-blake")
      inez (v.fact "inez-vega")
      home (v.fact "hazelcross-31-clock-lane")
      street (v.fact "clock-lane")
      board "rosa-turn-board"
      sheet "rosa-turn-sheet"
      stand "rosa-turn-stand"
      patch "rosa-turn-patch"
      crate "rosa-turn-crate"
      arrow "rosa-turn-arrow")

(assert (= (bag.attribute "base") "cloth"))
(assert (and (= (bag.one "owner") rosa.id)
             (bag.allowed? "shift" rosa.id)
             (bag.allowed? "lend" rosa.id)))
(assert (and (= (get rosa.fields "pronouns") "she")
             (= (get femi.fields "pronouns") "he")
             (= (get inez.fields "pronouns") "she")
             (in femi.id (rosa.targets "neighbor"))
             (in inez.id (rosa.targets "neighbor"))))
(assert (= (get home.fields "access") "family"))
(assert (and (= (street.attribute "access") "open")
             (in "hazel-crescent" (street.targets "joins"))))

(setv entry-room street.id
      anchor-facts #("rosa-dale-cloth-bag" "rosa-dale" "femi-blake"
                     "inez-vega" "hazelcross-31-clock-lane" "clock-lane"))

(defn bag-place [w] (at-item w bag.id))
(defn sheet-place [w] (at-item w sheet))
(defn arrow-place [w] (at-item w arrow))

(defn prediction [w]
  (cond
    (in "follow-line" w.story)
      "You predicted that the arrow would reach the corner dot. Following the line brought you back to the cross instead."
    (in "predict-corner" w.story)
      "You predicted that the arrow would reach the corner dot. You haven't followed it yet."
    True "You haven't made a prediction about the arrow yet."))

(defn line-state [w]
  (cond
    (in "draw-map" w.story)
      "The sheet has a new line from the cross to the corner dot. The old loop is still there too."
    (in "fold-game" w.story)
      "The sheet is folded for the game, with the old loop on the outside. The line has not been corrected."
    (in "follow-line" w.story)
      "The old arrow loops back to the cross. Femi meant it to reach the corner dot."
    True "Femi's drawing has a cross, a corner dot and a line with an arrow. The line has not yet been tested."))

(defn plan-state [w]
  (cond
    (in "choose-map" w.story)
      "You chose to make a map. The drawing will get a new line."
    (in "choose-game" w.story)
      "You chose to make a game. The old loop will stay."
    (in "hear-plans" w.story)
      "Inez offered a map with a new line or a game using the old loop. Neither has been chosen."
    True "No plan for the drawing has been chosen."))

(defn route-state [w]
  (cond
    (in "game-route" w.story)
      "In the game, the arrow has returned to the folded sheet after a trip to the patch. Rosa's bag is on the patch."
    (in "map-bag" w.story)
      "Rosa's bag is beside the map on the board. The new line reaches the corner dot."
    (in "map-marker" w.story)
      "The wooden arrow is on the sheet. The map is not finished yet."
    (in "follow-line" w.story)
      "The first trial ended at the cross. The wooden arrow was left on the clear patch."
    True "The line has not been followed yet."))

(setv story-type
  (connected-story
    "Rosa and the Arrow That Came Back"
    street.id
    "A sheet snaps against a board on Clock Lane. Femi has drawn a way to a corner dot, but the arrow at the end points straight back at the start. Rosa stops with her blue cloth bag in her hand. Inez bends close and laughs. ‘That line knows a way home,’ she says. Femi isn't so sure. He asks you to try it."
    "Test Femi's line, then turn the mistake into a map or a game."
    {"map-end" #("a-new-way" "The board holds the new map and Rosa's blue bag.")
     "game-end" #("the-way-back" "The folded game stays on the crate, and Rosa's blue bag stands on the patch.")}
    #(
      (Beat "notice-line" "notice-line" femi.id
        "You hold the board steady as Femi catches the sheet. A cross sits at one end of his drawing and a dot sits at the corner. The pencil line goes out from the cross, bends, and seems to double back. ‘I meant to draw a way to the dot,’ he says. ‘I may have given it one bend too many.’"
        "Femi showed you the line he meant to draw."
        :pattern "notice the doubled line with ?thing")

      (Beat "trace-corner" "trace-corner" femi.id
        "Femi puts a finger at the cross, then stops before the bend. ‘Don't tell me yet,’ he says, though his smile is getting wider. You trace just the first stretch beside his finger. The two pencil lines lie so close together that they look like one thick line. Inez watches from the other side of the board."
        "You followed the first stretch, but not the whole line."
        :after #("notice-line")
        :pattern "trace the first stretch with ?thing")

      (Beat "predict-corner" "predict-corner" femi.id
        "You predict that the arrow will reach the corner dot. Femi lifts his hand from the paper so you can test it for yourself. ‘That's where I thought it went,’ he says. Rosa leans in, her bag still hooked over her arm. Inez says nothing; she presses her lips together and studies the bend."
        "You predicted that the arrow would reach the corner dot."
        :after #("trace-corner")
        :pattern "predict the corner with ?thing")

      (Beat "follow-line" "follow-line" femi.id
        "You follow the pencil with one finger: out, around the bend, and back to the cross. The arrow never reaches the dot. Femi takes a small wooden arrow from his pocket and sets it on the clear patch to mark the place where your trial ended. ‘Oh,’ he says. ‘I drew the return before I drew the way there.’"
        "The trial returned to the cross; the wooden arrow marks the result."
        :after #("predict-corner")
        :reveal #(#(arrow patch))
        :pattern "follow the arrow with ?thing")

      (Beat "set-bag" "set-bag" rosa.id
        "Rosa slips her blue bag off her arm and sets it on the little stand. Its plain cloth side faces the board. ‘There. We can use that as the place we want to reach,’ she says. The bag is hers, and she makes the move herself. Femi turns from the patch to the bag and nods."
        "Rosa set her bag on the stand as a destination."
        :after #("follow-line")
        :reveal #(#(bag.id stand))
        :pattern "ask ?thing to set the bag")

      (Beat "hear-plans" "hear-plans" inez.id
        "Inez taps the edge of the board. ‘Give the line a new way to the dot and we could have a map,’ she says. Then she points to the patch. ‘Or keep the funny turn and make a game of coming back.’ Femi wants the map to work. Rosa likes the sound of a game. Both wait for your choice."
        "Inez offered a corrected map or a game with the old loop."
        :after #("follow-line" "set-bag")
        :pattern "hear the two plans from ?thing")

      (Beat "choose-map" "choose-map" femi.id
        "You choose the map. Femi gives a small, pleased nod. ‘Let me show you where the new line could leave the old one.’ Inez steps aside to give you room at the board, but keeps watching. Rosa's bag stays on the stand for now. Choosing a map has not moved the paper, the arrow or the bag."
        "You chose to make a map."
        :after #("hear-plans")
        :group "drawing-choice"
        :pattern "choose the map with ?thing")

      (Beat "map-marker" "map-marker" femi.id
        "You pick up the wooden arrow from the patch and set it on the sheet where the two pencil lines part. Femi holds the board while you turn the arrow toward the corner dot. ‘There,’ he says. ‘That's the place I missed.’ The arrow lies across the old line; no new pencil mark has been made yet."
        "You moved the arrow from the patch to the sheet."
        :after #("choose-map")
        :reveal #(#(arrow sheet))
        :pattern "mark the turning with ?thing")

      (Beat "draw-map" "draw-map" femi.id
        "Femi offers you his pencil. Starting beside the wooden arrow, you draw a line to the corner dot. He follows it with a fingertip, then follows the old line back to the cross. ‘Now there are two ways to read it,’ he says. Inez asks you to leave the old loop showing; it makes the new turn easier to find."
        "You drew a new line to the dot and kept the old loop."
        :after #("map-marker")
        :pattern "draw the new line with ?thing")

      (Beat "map-bag" "map-bag" rosa.id
        "Rosa lifts her bag from the stand and places it on the board beside the sheet. You point from the cross along the new line to the dot, then to the blue bag. ‘That's a destination I can see,’ she says. The wooden arrow remains on the paper, and the old loop is still visible beneath it."
        "Rosa moved her bag from the stand to the board beside the map."
        :after #("draw-map")
        :reveal #(#(bag.id board))
        :pattern "place the bag beside the map with ?thing")

      (Beat "map-end" "map-end" femi.id
        "Femi follows your new line once more without lifting his finger. This time he reaches the dot. ‘I thought a neat line had to be right,’ he says. ‘Next time I'll follow it before I fold the paper.’ Inez points at the old loop and grins. Rosa leaves her bag beside the sheet while they look."
        "The new line reaches the dot; Rosa's bag remains beside the map."
        :after #("map-bag")
        :pattern "finish the map with ?thing")

      (Beat "choose-game" "choose-game" inez.id
        "You choose Inez's game. She smiles. ‘Good. A wrong turn can stay wrong and still take us somewhere.’ Femi agrees to leave his pencil line alone. Rosa looks from the sheet to the patch, already trying to work out the turn. The sheet stays on the board and her bag stays on the stand while you talk."
        "You chose to make a game from the old loop."
        :after #("hear-plans")
        :group "drawing-choice"
        :pattern "choose the game with ?thing")

      (Beat "fold-game" "fold-game" inez.id
        "You fold the sheet with Inez, leaving the loop on the outside, and set it on the low crate. The corner dot is tucked inside the fold. ‘A player follows the line and says where it ends,’ she says. Femi can still see the arrow and the cross. The drawing has moved, but its line has not changed."
        "You folded the sheet and moved it from the board to the crate."
        :after #("choose-game")
        :reveal #(#(sheet crate))
        :pattern "fold the game with ?thing")

      (Beat "game-rule" "game-rule" inez.id
        "Inez points from the crate toward the clear patch. ‘Start here, walk to the patch, turn, and come back. Then tell us where you began.’ You try the turn with an empty hand. Femi laughs when you arrive back beside the crate. ‘I drew a trip with no arrival,’ he says. ‘You did arrive,’ Inez replies."
        "Inez made the loop into a return trip between crate and patch."
        :after #("fold-game")
        :pattern "try the return with ?thing")

      (Beat "game-bag" "game-bag" rosa.id
        "Rosa lifts her bag from the stand and carries it to the clear patch. She sets it down beside the wooden arrow. ‘Now the patch has something worth reaching,’ she says. Its blue cloth makes a bright spot against the ground. The arrow and bag are both on the patch; the folded sheet remains on the crate."
        "Rosa moved her bag from the stand to the patch."
        :after #("game-rule")
        :reveal #(#(bag.id patch))
        :pattern "make the patch a destination with ?thing")

      (Beat "game-route" "game-route" inez.id
        "You walk from the crate to Rosa's bag, pick up the wooden arrow beside it, and bring the arrow back to the folded sheet. Inez points to the cross. ‘Back where you began!’ Femi checks the bag at the far end with a glance. It stays on the patch; only the little arrow has made the return trip."
        "You brought the arrow from the patch back to the folded sheet."
        :after #("game-bag")
        :reveal #(#(arrow sheet))
        :pattern "bring the arrow back with ?thing")

      (Beat "game-end" "game-end" rosa.id
        "Rosa follows the loop with her finger, then looks across at her bag. ‘I like a game with a place to reach,’ she says. ‘Even if the arrow comes home again.’ Inez offers Femi the next turn. He starts at the cross and takes a very slow step, making both of them laugh."
        "The game remains on the crate, with Rosa's bag at the patch."
        :after #("game-route")
        :pattern "finish the game with ?thing")

      (Beat "bag-story" "bag-story" rosa.id
        "Rosa brushes a hand over her sleeve. ‘I brought my cloth bag out with me. It's the one I use for the shop,’ she says. ‘The plain blue side makes it easy to see from here.’ She likes having both hands free when she can, though she wants to decide for herself where her bag rests."
        "Rosa described her shop bag and her wish to choose where it rests."
        :after #("set-bag")
        :pattern "ask ?thing about her blue bag")

      (Beat "femi-mistake" "femi-mistake" femi.id
        "Femi holds his hands a little way apart. ‘I thought those were two sides of one path. When I put the arrow on, I joined the wrong ends.’ He pauses and smiles at Inez. ‘You saw it before I did, didn't you?’ She says she saw a line coming back, but waited to see where he thought it went."
        "Femi explained how he joined the wrong ends of the line."
        :after #("follow-line")
        :pattern "ask ?thing how he joined the ends")

      (Beat "inez-turn" "inez-turn" inez.id
        "Inez makes a turn in the air with one finger. ‘A bend doesn't have to be a mistake,’ she says. ‘It's the place it takes you that matters for this drawing.’ She remembers watching you follow the pencil back to the cross. ‘I liked your face when you saw the arrow. You looked ready to disagree with it.’"
        "Inez remembered the first trial and its unexpected turn."
        :after #("hear-plans")
        :pattern "ask ?thing about the bend")

      (Beat "rosa-places" "rosa-places" rosa.id
        "‘I like knowing where a path is meant to finish,’ Rosa says. ‘But I also like a trip that brings me back to the start.’ She looks at Femi. ‘Your drawing gave us both to think about.’ He lowers his head as if she has given him a prize, and she answers with a quick smile."
        "Rosa said she likes both a destination and a return."
        :after #("hear-plans")
        :pattern "ask ?thing about a return")

      (Beat "femi-dot" "femi-dot" femi.id
        "Femi puts his fingertip in the air where the corner dot was on the open sheet. ‘That was meant to stand for a place, not for the bag itself,’ he says. ‘Rosa's bag gave us a real place to aim for.’ He adds that he drew the dot before the line, which made him expect the line to reach it."
        "Femi explained what the corner dot meant in his first drawing."
        :after #("hear-plans")
        :pattern "ask ?thing what the dot meant")
      )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {rosa.id street.id femi.id street.id inez.id street.id}
    :props {bag.id rosa.id
            board street.id
            sheet board
            stand street.id
            patch street.id
            crate street.id
            arrow None}
    :local {board (Entity "feature" "the drawing board" #("board")
                    "A small board with room for a sheet and a bag.")
            sheet (Entity "feature" "the drawing sheet" #("sheet" "drawing")
                    "A sheet with a cross, a corner dot and pencil lines.")
            stand (Entity "feature" "the little stand" #("stand")
                    "A low stand beside the board.")
            patch (Entity "feature" "the clear patch" #("patch")
                    "A clear patch beside the paved path.")
            crate (Entity "feature" "the low crate" #("crate")
                    "A low wooden crate with a flat top.")
            arrow (Entity "feature" "the wooden arrow" #("wooden arrow" "arrow")
                    "A small wooden arrow, easy to turn by hand.")}
    :fixtures [bag.id board sheet stand patch crate arrow]
    :open-holders {board "on" sheet "on" stand "on" patch "on" crate "on"}
    :aliases {rosa.id #("rosa") femi.id #("femi") inez.id #("inez")
              bag.id #("blue bag" "cloth bag")}
    :answers {"where is rosas bag" bag-place
              "where is the drawing sheet" sheet-place
              "where is the wooden arrow" arrow-place
              "what did i predict" prediction
              "what is on the drawing" line-state
              "what plan did i choose" plan-state
              "what happened on the route" route-state}
    :village v))

(setv common
  #("notice the doubled line with femi"
    "trace the first stretch with femi"
    "what did i predict"
    "predict the corner with femi"
    "what did i predict"
    "where is the wooden arrow"
    "follow the arrow with femi"
    "where is the wooden arrow"
    "what did i predict"
    "where is rosas bag"
    "ask rosa to set the bag"
    "where is rosas bag"
    "hear the two plans from inez"))

(setv map-path
  #("what plan did i choose"
    "where is rosas bag"
    "choose the map with femi"
    "what plan did i choose"
    "where is rosas bag"
    "where is the wooden arrow"
    "mark the turning with femi"
    "where is the wooden arrow"
    "what is on the drawing"
    "draw the new line with femi"
    "what is on the drawing"
    "where is rosas bag"
    "place the bag beside the map with rosa"
    "where is rosas bag"
    "finish the map with femi"))

(setv game-path
  #("what plan did i choose"
    "where is rosas bag"
    "choose the game with inez"
    "what plan did i choose"
    "where is rosas bag"
    "where is the drawing sheet"
    "fold the game with inez"
    "where is the drawing sheet"
    "try the return with inez"
    "where is rosas bag"
    "make the patch a destination with rosa"
    "where is rosas bag"
    "where is the wooden arrow"
    "bring the arrow back with inez"
    "where is the wooden arrow"
    "finish the game with rosa"))

(setv optional-talk
  #("ask rosa about her blue bag"
    "ask femi how he joined the ends"
    "ask inez about the bend"
    "ask rosa about a return"
    "ask femi what the dot meant"))

(setv walkthroughs
  {"map-end" (+ common map-path)
   "game-end" (+ common game-path)})

(setv optional-walkthroughs
  {"map-end" (+ common optional-talk map-path)
   "game-end" (+ common optional-talk game-path)})
