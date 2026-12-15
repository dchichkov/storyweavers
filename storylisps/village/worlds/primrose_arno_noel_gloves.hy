"A paper wheel finds a second way to play."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      gloves (v.fact "arno-noel-gloves")
      arno (v.fact "arno-noel")
      sacha (v.fact "sacha-noel")
      home (v.fact "primrose-21-primrose-road")
      road (v.fact "primrose-road")
      wheel "arno-wheel-paper-wheel"
      board "arno-wheel-short-board"
      patch "arno-wheel-clear-patch"
      tray "arno-wheel-low-tray"
      line "arno-wheel-chalk-line")

(assert (and (= (gloves.one "owner") arno.id)
             (gloves.allowed? "shift" arno.id)))
(assert (= (gloves.attribute "base") "wool"))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") road.id)))
(assert (= (road.attribute "access") "open"))
(assert (and (= (get arno.fields "pronouns") "he")
             (= (get sacha.fields "pronouns") "they")))

(setv entry-room road.id
      anchor-facts #("arno-noel-gloves" "arno-noel" "sacha-noel"
                     "primrose-21-primrose-road" "primrose-road"))

(defn wheel-place [w]
  (at-item w wheel))

(defn gloves-place [w]
  (if (.get w.story "gloves-off")
    "Arno's gloves are on the low tray. His hands are bare."
    "Arno has his gloves on his hands."))

(defn mark-state [w]
  (cond
    (.get w.story "find-mark")
      "Arno found a blue mark on the other face of the wheel. It can give him a place to start counting."
    (.get w.story "missed-roll")
      "The wheel fell with its plain face up. Arno has not turned it over yet."
    True
      "The face of the wheel Arno has shown you is plain. You have not seen the other face."))

(defn game-state [w]
  (cond
    (.get w.story "rolling-end")
      "Arno has finished the rolling game. The wheel is parked flat on the board."
    (.get w.story "turning-end")
      "Arno has finished the turning game. The wheel is flat on the tray beside his gloves."
    (.get w.story "choose-roll")
      "Arno chose a rolling game. The choice itself did not move the wheel."
    (.get w.story "choose-turn")
      "Arno chose a turning game. The choice itself did not move the wheel or his gloves."
    (.get w.story "compare-games")
      "Arno has two games in mind, but he has not chosen one."
    True
      "Arno has not chosen a game yet."))

(defn attempt-state [w]
  (cond
    (.get w.story "tray-turn")
      "Arno turned the wheel on the tray with his bare fingers and counted from the blue mark."
    (.get w.story "ramp-roll")
      "Arno rolled the wheel down the board with his gloves on. It reached the patch."
    (.get w.story "missed-roll")
      "On his first try, Arno's gloved hand pushed the wheel over instead of sending it down the board."
    True
      "Arno has not yet made his first try on the board."))

(defn help-state [w]
  (if (.get w.story "steady-board")
    "You steadied the board for Arno. He wants to do the playing himself."
    "Arno wants to play himself. The board has not yet been steadied."))

(setv story-type
  (connected-story
    "Arno's Wheel and the Blue Side"
    road.id
    "A paper wheel rolls off a short board and stops against your boot on Primrose Road. Arno, wearing his tan wool gloves, reaches after it. ‘I was going to make it roll to the chalk line,’ he says. ‘Please don't do the rolling for me.’ Sacha stands nearby with a low tray; the three of you are outside their home."
    "Help Arno try his wheel, then let him choose a game and make it work."

    {"rolling-end" #("wheel-on-board"
                     "Arno leaves the wheel flat on the board, ready for another roll.")
     "turning-end" #("wheel-on-tray"
                     "Arno leaves the wheel on the tray beside his gloves.")}

    #((Beat "steady-board" "steady-board" board
       "You catch the short board before its end tips toward the wheel. Arno gives a quick smile. ‘That part can be yours,’ he says. He wants to set the wheel up and send it along himself. Sacha lowers the tray beside the clear patch of pavement, then steps back. The wheel is still against your boot."
       "You steadied the board for Arno."
       :pattern "steady ?thing for arno")

      (Beat "set-wheel" "set-wheel" arno.id
       "Arno picks up the paper wheel and stands it on edge at one end of the board. His wool gloves brush the folded rim. He keeps one hand near it until it stands on its own, then takes his hand away. ‘There,’ he says softly. The chalk line is beyond the other end. Sacha watches his hands rather than reaching in."
       "Arno stood the wheel on the board."
       :after #("steady-board")
       :reveal #(#(wheel board))
       :pattern "invite ?thing to set the wheel")

      (Beat "missed-roll" "missed-roll" arno.id
       "Arno gives the wheel a quick push with his gloved left hand. Instead of rolling along the board, it tips sideways and falls onto the clear patch. Its plain face is up. ‘Oh,’ he says. ‘I thought I had the edge.’ Sacha starts to bend down, but Arno puts out a hand. ‘Wait. I want to see it.’"
       "Arno missed the rim and the wheel fell onto the patch."
       :after #("set-wheel")
       :reveal #(#(wheel patch))
       :pattern "watch ?thing try the roll")

      (Beat "find-mark" "find-mark" wheel
       "At Arno's request, you turn the fallen wheel over on the patch. A small blue mark shows on the other face, close to the rim. Arno crouches beside it. ‘I forgot I put that there,’ he says. ‘When it comes round again, I can tell where I started.’ The wheel stays flat while he traces the mark with a gloved finger."
       "You turned the wheel and Arno found its blue mark."
       :after #("missed-roll")
       :reveal #(#(wheel patch))
       :pattern "turn ?thing to its other face")

      (Beat "see-advantage" "see-advantage" sacha.id
       "‘I was going to pick it straight up,’ Sacha admits. ‘I wouldn't have seen that side.’ They crouch where Arno can still reach the wheel. He points from the blue mark to the chalk line. ‘It fell the wrong way,’ he says, ‘but now we can count.’ Sacha smiles. ‘You found something I missed.’"
       "Sacha noticed that the fall showed Arno a useful mark."
       :after #("find-mark")
       :pattern "show ?thing the blue mark")

      (Beat "count-mark" "count-mark" arno.id
       "Arno turns the wheel a little against the pavement with one gloved finger. The blue mark travels round its face. He stops when it is back where it began and says, ‘One.’ The wheel has not gone anywhere. ‘I can count turns like that,’ he says. Sacha repeats the count with him, quietly enough that he can hear his own voice."
       "Arno used the blue mark to count one turn."
       :after #("find-mark")
       :pattern "count the mark with ?thing")

      (Beat "compare-games" "compare-games" arno.id
       "Arno looks from the board to the low tray. ‘I could roll it again, with my gloves on,’ he says. ‘Or I could take them off and turn it flat on the tray.’ Rolling would send it along the board. Turning would keep it close to his fingers. He asks you which game you would like to help him set up."
       "Arno offered a rolling game and a turning game."
       :after #("see-advantage" "count-mark")
       :pattern "weigh the games with ?thing")

      (Beat "arno-own-way" "arno-own-way" arno.id
       "‘I don't mind you helping with the board,’ Arno says, pressing his palms together. ‘I mind when someone sends the wheel before I get a turn.’ He grins at Sacha. ‘Even if it falls.’ He looks at you too. ‘You can tell me what you see. I might want to try it in my own way first.’"
       "Arno explained the help he wants."
       :after #("missed-roll")
       :pattern "hear ?thing on playing")

      (Beat "sacha-wait" "sacha-wait" sacha.id
       "Sacha lifts the hand they started to reach out with and gives a small laugh. ‘That was quick of me. Too quick, perhaps.’ They tell Arno, ‘You can ask me if you want another hand.’ He nods, but does not ask for one. The chalk line and the board are close enough for them both to see."
       "Sacha offered help without taking over."
       :after #("missed-roll")
       :pattern "hear ?thing on waiting")

      (Beat "blue-story" "blue-story" arno.id
       "Arno says he made the blue mark while folding the paper wheel. ‘I wanted one bit to be different,’ he says. ‘Then I put that side down and forgot it.’ He holds up a finger and makes a little circle in the air. ‘Now I know when a turn is finished, even if it goes slowly.’"
       "Arno explained why the wheel has a blue mark."
       :after #("find-mark")
       :pattern "ask ?thing about the blue spot")

      (Beat "choose-roll" "choose-roll" arno.id
       "‘The rolling game,’ Arno says when you point toward the board. He wants to keep his gloves on and try the rim again. This time he plans to set the wheel straight and give it a smaller push. Sacha offers to watch the chalk line. For now the wheel stays on the patch; choosing a game has not moved it."
       "Arno chose to roll the wheel with his gloves on."
       :after #("compare-games")
       :group "wheel-game"
       :pattern "choose the rolling game with ?thing")

      (Beat "stand-for-roll" "stand-for-roll" arno.id
       "Arno lifts the wheel from the patch and stands it at the near end of the board. He uses both gloved hands to line up its rim. You steady the board while he lets go. It wobbles once, then stands. ‘A little push,’ he tells himself. Sacha moves to a spot where they can see the chalk line."
       "Arno set the wheel on edge for another roll."
       :after #("choose-roll")
       :reveal #(#(wheel board))
       :pattern "set up the roll with ?thing")

      (Beat "ramp-roll" "ramp-roll" arno.id
       "Arno touches the rim gently with his left glove. This time the wheel runs down the board, rattles onto the pavement and tips onto the clear patch. It stops short of the chalk line, blue side up. ‘It went!’ he says. Sacha holds up one finger. Arno laughs. ‘I was watching the wheel. You got the count.’"
       "Arno rolled the wheel down the board to the patch."
       :after #("stand-for-roll")
       :reveal #(#(wheel patch))
       :pattern "send the wheel rolling with ?thing")

      (Beat "park-wheel" "park-wheel" arno.id
       "Arno picks up the wheel and sets it flat on the board, with the blue mark showing. ‘It didn't get to the line,’ he says, ‘but it did roll.’ He taps the board beside it. Next time he wants to try another small push and see if it goes farther. His gloves stay on, and the patch is clear."
       "Arno parked the wheel flat on the board."
       :after #("ramp-roll")
       :reveal #(#(wheel board))
       :pattern "park the wheel with ?thing")

      (Beat "rolling-end" "rolling-end" sacha.id
       "Sacha points to the short space between the end of the board and the chalk line. ‘I can watch from here again,’ they say. Arno puts his gloved hands behind his back and studies the wheel. ‘Not yet,’ he says. ‘I'm thinking about the next push.’ Sacha waits beside him while the blue mark shows on the board."
       "Arno finished his rolling game with the wheel on the board."
       :after #("park-wheel")
       :pattern "leave the next roll to ?thing")

      (Beat "choose-turn" "choose-turn" arno.id
       "‘The turning game,’ Arno says when you point to the tray. He wants bare fingers for the rim and a flat place where the wheel will stay close. Sacha holds still while he makes his plan. The wheel is still on the patch, and Arno still has both gloves on. He has only chosen; he has not set up yet."
       "Arno chose to turn the wheel on the tray."
       :after #("compare-games")
       :group "wheel-game"
       :pattern "choose the turning game with ?thing")

      (Beat "gloves-off" "gloves-off" arno.id
       "Arno pulls off his own gloves, first one and then the other. He lays the tan wool pair together on the low tray. ‘My fingers are a bit cold,’ he says, bending them, ‘but I can feel the little edge now.’ Sacha asks if he wants to stop. ‘Not yet. I want to try one turn.’"
       "Arno took off his gloves and placed them on the tray."
       :after #("choose-turn")
       :reveal #(#(gloves.id tray))
       :pattern "make room for fingers with ?thing")

      (Beat "tray-wheel" "tray-wheel" wheel
       "You lift the paper wheel from the patch at Arno's request and place it flat on the tray beside his gloves. The blue mark is on top. Arno puts one bare finger near the rim, then draws it back to make room for your hand. ‘There. I can reach all the way round,’ he says. You let go."
       "You placed the wheel on the tray beside Arno's gloves."
       :after #("gloves-off")
       :reveal #(#(wheel tray))
       :pattern "place ?thing beside the gloves")

      (Beat "tray-turn" "tray-turn" arno.id
       "Arno nudges the rim with a bare finger. The wheel turns on the tray without rolling away. He follows the blue mark with his eyes and stops it where it began. ‘One,’ he says, and starts again. His finger slips on the second turn, but the tray keeps the wheel close enough for him to find the rim again."
       "Arno turned the wheel on the tray and counted from the mark."
       :after #("tray-wheel")
       :pattern "try the flat turn with ?thing")

      (Beat "turning-end" "turning-end" sacha.id
       "Sacha offers Arno his gloves, but he points to the tray. ‘In a minute. I want to see the blue bit once more.’ They leave the gloves where he put them. Arno gives the wheel another slow turn with his finger, then rests his hand beside it. The board and chalk line can wait for another game."
       "Arno finished his turning game with the wheel and gloves on the tray."
       :after #("tray-turn")
       :pattern "leave the next turn to ?thing")

      (Beat "glove-talk" "glove-talk" arno.id
       "Arno rubs his hands together and looks at the wheel. ‘The wool is warm,’ he says, ‘and the rim is thin. I can try with gloves, or I can take them off for a little while.’ He likes having both ways. He does not offer the gloves to anyone else; they are his, and he wants to decide when to use them."
       "Arno described the warm gloves and the thin rim."
       :after #("missed-roll")
       :pattern "ask ?thing about the wool")

      (Beat "count-talk" "count-talk" sacha.id
       "Sacha draws a circle in the air with one finger. ‘I can watch for the blue mark,’ they say. ‘But Arno may see a turn that I miss, or I may see one while he's watching his hand.’ Arno nods. ‘We can each say what we saw.’ He traces a smaller circle in the air beside theirs."
       "Sacha offered to watch the blue mark with Arno."
       :after #("count-mark")
       :pattern "ask ?thing about counting"))

    :rooms [road.id home.id]
    :closed [home.id]
    :cast {arno.id road.id sacha.id road.id}
    :props {gloves.id arno.id
            wheel patch
            board road.id
            patch road.id
            tray road.id
            line road.id}
    :local {wheel (Entity "feature" "the paper wheel" #("wheel" "paper wheel")
                    "A round folded paper wheel with a thin rim and two faces.")
            board (Entity "feature" "the short board" #("board" "short board")
                    "A short board with room for a paper wheel to roll along it.")
            patch (Entity "feature" "the clear patch" #("patch" "clear patch")
                    "A clear patch of pavement beside the board.")
            tray (Entity "feature" "the low tray" #("tray" "low tray")
                   "A low tray with a flat surface.")
            line (Entity "feature" "the chalk line" #("line" "chalk line")
                   "A chalk line beyond the end of the board.")}
    :fixtures [gloves.id wheel board patch tray line]
    :open-holders {board "on" patch "on" tray "on"}
    :aliases {arno.id #("arno")
              sacha.id #("sacha")
              gloves.id #("gloves")}
    :answers {"where is the wheel" wheel-place
              "where are arnos gloves" gloves-place
              "what is on the other face" mark-state
              "which game did arno choose" game-state
              "what happened when arno tried" attempt-state
              "what help does arno want" help-state}
    :village v))

(setv common
  #("steady board for arno"
    "where is the wheel"
    "invite arno to set the wheel"
    "where is the wheel"
    "watch arno try the roll"
    "where is the wheel"
    "turn wheel to its other face"
    "where is the wheel"
    "show sacha the blue mark"
    "where is the wheel"
    "count the mark with arno"
    "where is the wheel"
    "weigh the games with arno"
    "where is the wheel"))

(setv walkthroughs
  {"rolling-end"
   (+ common
      #("choose the rolling game with arno"
        "where is the wheel"
        "set up the roll with arno"
        "where is the wheel"
        "send the wheel rolling with arno"
        "where is the wheel"
        "park the wheel with arno"
        "where is the wheel"
        "leave the next roll to sacha"))

   "turning-end"
   (+ common
      #("choose the turning game with arno"
        "where is the wheel"
        "make room for fingers with arno"
        "where is the wheel"
        "place wheel beside the gloves"
        "where is the wheel"
        "try the flat turn with arno"
        "where is the wheel"
        "leave the next turn to sacha"))})

(setv optional-walkthroughs
  {"rolling-end"
   (+ common
      #("hear arno on playing"
        "hear sacha on waiting"
        "ask arno about the blue spot"
        "ask arno about the wool"
        "ask sacha about counting"
        "where are arnos gloves"
        "what is on the other face"
        "choose the rolling game with arno"
        "which game did arno choose"
        "where is the wheel"
        "set up the roll with arno"
        "where is the wheel"
        "send the wheel rolling with arno"
        "what happened when arno tried"
        "where is the wheel"
        "park the wheel with arno"
        "where is the wheel"
        "leave the next roll to sacha"))

   "turning-end"
   (+ common
      #("choose the turning game with arno"
        "which game did arno choose"
        "where is the wheel"
        "make room for fingers with arno"
        "where are arnos gloves"
        "where is the wheel"
        "place wheel beside the gloves"
        "where is the wheel"
        "try the flat turn with arno"
        "what happened when arno tried"
        "where is the wheel"
        "hear arno on playing"
        "hear sacha on waiting"
        "ask arno about the blue spot"
        "ask arno about the wool"
        "ask sacha about counting"
        "leave the next turn to sacha"))})
