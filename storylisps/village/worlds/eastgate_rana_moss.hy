"A wrong turn on Rana's paper becomes a route worth keeping."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      rana (v.fact "rana-moss")
      reem (v.fact "reem-moss")
      faris (v.fact "faris-moss")
      street (v.fact "east-avenue")
      road (v.fact "market-walk")
      home (v.fact "eastgate-21-east-avenue"))

(assert (= (get rana.fields "pronouns") "she"))
(assert (in faris.id (rana.targets "sibling")))
(assert (in reem.id (rana.targets "parent")))
(assert (= (street.attribute "access") "open"))
(assert (in road.id (street.targets "joins")))

(setv entry-room street.id
      anchor-facts #("rana-moss" "reem-moss" "faris-moss" "east-avenue"
                     "market-walk" "eastgate-21-east-avenue")
      board "rana-route-board"
      drawing "rana-route-drawing"
      patch "rana-route-patch"
      ledge "rana-route-ledge"
      counter "rana-route-counter"
      dots "rana-route-dots"
      arrow "rana-route-arrow"
      disk "rana-route-disk")

(defn drawing-place [w] (at-item w drawing))
(defn counter-place [w] (at-item w counter))
(defn dots-place [w] (at-item w dots True))
(defn arrow-place [w] (at-item w arrow))
(defn disk-place [w] (at-item w disk))

(defn faris-wish [w]
  (cond
    (in "choose-game" w.story)
      "Faris agreed to make a game of the turn. The old line can stay on the drawing."
    (in "choose-map" w.story)
      "Faris chose a map with a blue arrow for the intended way."
    (in "change-mind" w.story)
      "Faris wanted to fix the line at first. After seeing Rana's return dots, he could also see a game in it."
    (in "admit" w.story)
      "Faris wanted a map of the corner. He knows he drew a line in the wrong direction."
    True
      "Faris wants his drawing to show the way around the corner."))

(defn rana-wish [w]
  (cond
    (in "choose-map" w.story)
      "Rana chose to help with the map. Her return dots are part of the drawing."
    (in "choose-game" w.story)
      "Rana chose a game using the wrong turn and her return dots."
    (in "return" w.story)
      "Rana has shown how her dots bring the counter back. She would like to play the turn again."
    (in "crease" w.story)
      "Rana wants to show the dots she made under the fold."
    True
      "Rana is curious about the surprising turn on Faris's drawing."))

(setv story-type
  (connected-story
    "Rana's Wrong Turn"
    street.id
    "A red counter has reached a hedge on a drawing, although Faris meant it to go around a corner. ‘That's not the way!’ he says. Rana gives a quick smile and points at the line. Reem stands beside them on East Avenue, where a little board holds the paper. A blue arrow and a yellow circle wait beside it."
    "Find what is hidden by the fold, then help Rana and Faris make either a map or a game."
    {"map-end" #("map-on-ledge" "The drawing stays on the ledge with its new blue arrow.")
     "game-end" #("turning-game" "The counter and yellow circle stay on the patch, ready for another turn.")}
    #(
      (Beat "notice" "show-arrow" reem.id
        "You show Reem the line that ends at the hedge. She bends close, her hand on the edge of the board. ‘I thought that was the way you wanted me to go,’ she tells Faris. He shakes his head. Rana taps the red counter and says softly, ‘Let's see where it goes.’ Reem gives you room to try it."
        "Reem saw the line and made room for a test."
        :pattern "show ?thing the arrow")

      (Beat "follow" "follow-arrow" rana.id
        "With Rana watching, you slide the red counter from the board onto a clear patch beside it. The line sends it straight to the hedge instead of around the corner. ‘Oh!’ Rana says, pleased by the stop. Faris opens his mouth, then closes it. Reem looks from the patch back to the drawing, trying to see what he meant."
        "The counter followed the wrong line to the patch."
        :after #("notice") :reveal #(#(counter patch))
        :pattern "follow the arrow with ?thing")

      (Beat "admit" "hear-mistake" faris.id
        "Faris points to the corner on the paper. ‘I wanted a map for Mum. I drew the line the wrong way round, and then I put an arrow on it.’ He rubs his thumb against his sleeve. ‘I could cover it up.’ Rana leans nearer. ‘But it goes somewhere,’ she says. Faris looks at the hedge and does not answer yet."
        "Faris explained how he drew the wrong line."
        :after #("follow") :pattern "hear the mistake from ?thing")

      (Beat "crease" "find-fold" rana.id
        "Rana puts a finger on a fold at the bottom of the drawing. ‘Mine is under there,’ she says. Faris had folded that part back to make the sheet fit the board; he did not know she had drawn there. A few red dots show at the edge. Reem holds the board steady while you look for the end of the fold."
        "Rana showed where her dots were hidden."
        :after #("admit") :pattern "find the fold with ?thing")

      (Beat "unfold" "open-fold" reem.id
        "You lift the folded edge while Reem keeps the board still. A line of red dots appears, curling from the hedge back toward the starting place. Rana made it before Faris folded the paper. ‘That was my way back,’ she says. Faris bends so close that his hair almost touches the dots. The wrong line and the return are both visible now."
        "The unfolded drawing revealed Rana's return dots."
        :after #("crease") :reveal #(#(dots drawing))
        :pattern "open the fold with ?thing")

      (Beat "return" "walk-dots" rana.id
        "You slide the counter from the patch back onto the board, following Rana's dots with your finger. She counts softly, ‘One, two, home.’ The counter stops beside the drawing. Faris follows your finger rather than the counter for the last bit. ‘It comes back to the start,’ he says. Rana nods and asks to do the turn again."
        "The counter came back to the board along Rana's dots."
        :after #("unfold") :reveal #(#(counter board))
        :pattern "walk the dots with ?thing")

      (Beat "change-mind" "hear-new-idea" faris.id
        "Faris looks again at the place where his line meets Rana's dots. ‘I thought I'd made a mess of it,’ he says. ‘I didn't see her way back. If the counter can come home, the wrong turn could be part of a game.’ He still wants Reem to know the intended way, but he no longer wants to hide the whole drawing."
        "Rana's return changed how Faris saw the wrong line."
        :after #("return") :pattern "hear the new idea from ?thing")

      (Beat "plans" "compare-plans" reem.id
        "Reem points first to the ledge and then to the patch. ‘We could show the intended way with the blue arrow and leave the drawing on the ledge. Or we could keep it on the board and use the patch for a game.’ Rana likes the game. Faris likes the map, but smiles at the idea of playing too. Reem asks you to help them choose."
        "Reem offered a map on the ledge or a game on the board."
        :after #("change-mind") :pattern "compare the plans with ?thing")

      (Beat "choose-map" "choose-map" faris.id
        "You suggest making the map. Faris nods at once. ‘Then Mum can see the way I meant,’ he says. Rana asks whether her dots can stay. ‘Yes,’ he says, ‘they can show the way back from the hedge.’ The drawing is still on the board, and the blue arrow is still beside it. Nothing has been moved yet."
        "Faris and Rana chose the map."
        :after #("plans") :group "route-choice"
        :pattern "choose the map with ?thing")

      (Beat "move-map" "move-map" reem.id
        "You lift the drawing from the board and lay it on the ledge. Reem steadies the paper with one finger as the edge curls. The old line and Rana's dots are still visible; the blue arrow remains on the board. Faris steps beside the ledge. ‘There's room to show the corner here,’ he says, pointing without drawing a new line."
        "The drawing moved from the board to the ledge."
        :after #("choose-map") :reveal #(#(drawing ledge))
        :pattern "set the drawing on the ledge with ?thing")

      (Beat "map-arrow" "place-blue-arrow" faris.id
        "You carry the little blue paper arrow from the board and lay it on the drawing, pointing around the intended corner. The old wrong line is still visible beside it. Faris traces the blue direction with his finger. ‘That one is for Mum,’ he says. Rana traces her red dots from the hedge back to the start and gives him a quick smile."
        "The blue arrow moved onto the drawing."
        :after #("move-map") :reveal #(#(arrow drawing))
        :pattern "place the blue arrow with ?thing")

      (Beat "map-end" "finish-map" reem.id
        "Reem follows the blue arrow with her finger, then stops at the old line. ‘And this one takes me to the hedge?’ Rana says, ‘Then my dots bring you back.’ Reem tries that route too. Faris lets her keep looking instead of covering his first mark. The drawing remains on the ledge, with the blue arrow resting on the paper."
        "Reem read both routes on the map."
        :after #("map-arrow") :pattern "read the finished map with ?thing")

      (Beat "choose-game" "choose-game" rana.id
        "You suggest making a game. Rana presses her hands together. ‘The hedge can be the turn!’ Faris pauses, then agrees: his line can send the counter there, and Rana's dots can bring it back. Reem asks where the turning place should be. Rana points to the patch. The counter, drawing and yellow circle are still on the board."
        "Rana and Faris chose the game."
        :after #("plans") :group "route-choice"
        :pattern "choose the game with ?thing")

      (Beat "set-turn" "set-yellow-turn" rana.id
        "You move the yellow circle from the board to the patch. Rana crouches beside it. ‘Stop at yellow,’ she says, touching the edge with one boot. Faris points from the wrong line on the drawing toward the circle. Reem can see both from where she stands. The red counter is still on the board, waiting for its first game turn."
        "The yellow circle moved to the patch as a turning place."
        :after #("choose-game") :reveal #(#(disk patch))
        :pattern "set the yellow turn with ?thing")

      (Beat "play-turn" "play-wrong-turn" faris.id
        "You slide the red counter from the board to the patch, stopping it beside the yellow circle. Faris follows the line with his finger as you move. ‘I didn't mean to draw that way,’ he says, ‘but I did mean to get all the way to yellow this time.’ Rana laughs and points back to her dots on the drawing."
        "The counter reached the yellow turning place."
        :after #("set-turn") :reveal #(#(counter patch))
        :pattern "play the wrong turn with ?thing")

      (Beat "game-end" "finish-game" rana.id
        "Rana traces her dots back to the starting place while the counter waits beside the yellow circle. ‘Now you know the way home,’ she tells it. Faris asks Reem to try the next turn, and she holds out a finger for the drawing. The board keeps the paper in view; the counter and circle remain together on the patch."
        "Rana showed the return while the counter waited at yellow."
        :after #("play-turn") :pattern "finish the turning game with ?thing")

      (Beat "dots-story" "hear-dots-story" rana.id
        "Rana points to the red dots she made. ‘I wanted it to come back,’ she says. She holds one finger at the hedge and walks the fingers of her other hand along an imaginary line. ‘A little way, a little way, home.’ Faris had folded this part away before he saw it. Rana is pleased that he has seen it now."
        "Rana explained why she drew the return dots."
        :after #("unfold") :pattern "hear the dots story from ?thing")

      (Beat "corner-story" "hear-corner-story" faris.id
        "Faris describes the corner he meant to draw. ‘I started at the board, went past the hedge, and then I turned my pencil too soon.’ He makes the turn in the air, his hand stopping short. ‘I saw the arrow and thought it was right until Reem followed it with her finger.’ He gives the hedge a small, sorry smile."
        "Faris described the turn he meant to draw."
        :after #("admit") :pattern "hear the corner story from ?thing")

      (Beat "avenue-story" "hear-avenue-story" reem.id
        "Reem looks along the paved walk. ‘The real corner is easier to see when you're standing here than when it's a little mark on paper,’ she says. She had wanted Faris to show her his drawing, not lead her anywhere. ‘I followed what I saw on the page. That's how we found the line was going somewhere else.’"
        "Reem explained how she read Faris's line."
        :after #("notice") :pattern "hear the avenue story from ?thing")

      (Beat "counter-story" "hear-counter-story" rana.id
        "Rana holds out a finger the size of the red counter. ‘That's the walker,’ she says. ‘It doesn't have to be me. It can be you, or Mum, or Faris.’ She makes her finger take a tiny step and then another. ‘It can stop too.’ Reem says she likes a walker who can wait while everyone looks at the paper."
        "Rana gave the counter a part to play."
        :after #("notice") :pattern "hear the counter story from ?thing")

      (Beat "two-ways" "hear-two-ways" reem.id
        "Reem holds up two fingers. ‘A map can show the way Faris meant. A game can use the way he drew.’ She lowers one finger, then the other. ‘Either way, Rana's dots show a return from the hedge.’ Faris says he is glad the dots were there. Rana asks whether Reem can make her fingers walk as slowly as the counter."
        "Reem described what each plan could use."
        :after #("plans") :pattern "hear the two ways from ?thing")
      )
    :rooms [street.id road.id home.id]
    :closed [home.id]
    :cast {rana.id street.id reem.id street.id faris.id street.id}
    :props {board street.id drawing board patch street.id ledge street.id
            counter board dots None arrow board disk board}
    :local {
      board (Entity "feature" "the little board" #("board")
                    "A little board with a flat top.")
      drawing (Entity "feature" "the drawing" #("drawing" "paper")
                      "Faris's drawing has a corner, a hedge and a line with an arrow.")
      patch (Entity "feature" "the clear patch" #("patch")
                   "A clear patch beside the board.")
      ledge (Entity "feature" "the low ledge" #("ledge")
                   "A low ledge with room for a sheet of paper.")
      counter (Entity "feature" "the red counter" #("counter")
                     "A small red counter for following a line.")
      dots (Entity "feature" "the return dots" #("dots")
                  "Rana's red dots make a way back from the hedge.")
      arrow (Entity "feature" "the blue arrow" #("blue arrow")
                   "A small arrow cut from blue paper.")
      disk (Entity "feature" "the yellow disk" #("yellow disk" "disk")
                  "A round yellow paper circle.")}
    :fixtures [board drawing patch ledge counter dots arrow disk]
    :open-holders {board "on" drawing "on" patch "on" ledge "on"}
    :aliases {rana.id #("rana") reem.id #("reem") faris.id #("faris")}
    :answers {"where is the drawing" drawing-place
              "where is the counter" counter-place
              "where are the return dots" dots-place
              "where is the blue arrow" arrow-place
              "where is the yellow disk" disk-place
              "what does faris want" faris-wish
              "what does rana want" rana-wish}
    :village v))

(setv start #("show reem the arrow")
      common-rest #("where is the counter"
                    "follow the arrow with rana"
                    "where is the counter"
                    "hear the mistake from faris"
                    "find the fold with rana"
                    "where are the return dots"
                    "open the fold with reem"
                    "where are the return dots"
                    "where is the counter"
                    "walk the dots with rana"
                    "where is the counter"
                    "hear the new idea from faris"
                    "compare the plans with reem")
      common (+ start common-rest)
      map-route #("choose the map with faris"
                  "where is the drawing"
                  "set the drawing on the ledge with reem"
                  "where is the drawing"
                  "where is the blue arrow"
                  "place the blue arrow with faris"
                  "where is the blue arrow"
                  "read the finished map with reem")
      game-route #("choose the game with rana"
                   "where is the yellow disk"
                   "set the yellow turn with rana"
                   "where is the yellow disk"
                   "where is the counter"
                   "play the wrong turn with faris"
                   "where is the counter"
                   "finish the turning game with rana"))

(setv walkthroughs
  {"map-end" (+ common map-route)
   "game-end" (+ common game-route)})

(setv optional-walkthroughs
  {"game-end"
   (+ start
      #("go to market walk" "go to east avenue")
      common-rest
      #("hear the dots story from rana"
        "hear the corner story from faris"
        "hear the avenue story from reem"
        "hear the counter story from rana"
        "hear the two ways from reem"
        "what does faris want"
        "what does rana want")
      game-route)})
