"An uneven run outside Femi's home."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "hazelcross-29-hazel-crescent")
      street (v.fact "hazel-crescent")
      femi (v.fact "femi-blake")
      deniz (v.fact "deniz-lowe")
      oded (v.fact "oded-lowe"))

(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)))
(assert (and (= (get femi.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")))
(assert (and (= (get oded.fields "pronouns") "he")
             (= (oded.one "parent") deniz.id)))
(assert (and (= (street.attribute "access") "open")
             (in "cross-piece" (street.targets "joins"))))
(assert (in femi.id (deniz.targets "neighbor")))

(setv entry-room street.id
      anchor-facts #("hazelcross-29-hazel-crescent" "hazel-crescent"
                     "femi-blake" "deniz-lowe" "oded-lowe")
      boat "hazel-run-boat"
      board "hazel-run-board"
      flag "hazel-run-flag"
      mat "hazel-run-mat"
      curb "hazel-run-curb"
      low "hazel-run-low-block"
      high "hazel-run-high-block"
      chip "hazel-run-chip")

(defn boat-place [w] (at-item w boat))
(defn board-place [w] (at-item w board))
(defn flag-place [w] (at-item w flag))

(defn oded-play [w]
  (cond
    (in "high-roll" w.story)
      "Oded sent the boat down the high board by himself. It reached the mat, and the flag came off the board."
    (in "low-roll" w.story)
      "Oded sent the boat along the low board by himself. It stopped on the board."
    (in "high-load" w.story)
      "Oded has placed the boat on the high board, but he hasn't sent it down yet."
    (in "low-load" w.story)
      "Oded has placed the boat on the low board, but he hasn't sent it along yet."
    (in "launch" w.story)
      "Oded sent the boat from the mat. It stopped at the curb."
    True
      "Oded wants to send the boat along the board without anyone pushing it for him."))

(defn flag-state [w]
  (if (in "high-roll" w.story)
    (+ "The boat knocked the flag off the board and left it crumpled. " (flag-place w))
    (+ "The paper flag has a red mark. " (flag-place w))))

(defn plan-state [w]
  (cond
    (in "choose-high" w.story)
      "Oded chose the high block for a faster run."
    (in "choose-low" w.story)
      "Oded chose the low block for a slower run."
    (in "compare" w.story)
      "Oded has two ideas: a low run or a high run. He hasn't chosen yet."
    True
      "Oded hasn't chosen a new run."))

(defn femi-learning [w]
  (cond
    (in "test-board" w.story)
      "Femi saw his board wobble on the curb. He knows that setting it there didn't make a steady run."
    (in "curb-idea" w.story)
      "Femi thinks the curb might hold the board steady. He hasn't tested that idea yet."
    True
      "Femi hasn't suggested a new support yet."))

(setv story-type
  (connected-story
    "Oded's Boat and the Wobbling Board"
    street.id
    "A little wooden boat bumps across the mat outside 29 Hazel Crescent and stops just short of the curb. Oded catches his breath. ‘It went sideways!’ A paper flag rattles on a board nearby. Femi has brought the board outside, and Deniz is watching with Oded. He wants to make the boat run by himself, not have a grownup send it for him."
    "Help Oded test a run for his boat, then let him choose how to set the board."
    {"low-end" #("low-run" "The boat rests on the low board, with the flag still on the board.")
     "high-end" #("high-run" "The boat reached the mat, but the flag was knocked off and wrinkled.")}
    #(
      (Beat "launch" "send-boat" oded.id
        "Oded puts one finger behind the boat and gives it a quick push. It crosses the mat, bumps the curb, and stops. ‘I thought it would go over,’ he says. He crouches beside it without asking anyone to pick it up. Deniz watches his hand, then looks at the board. Femi's quick smile slowly disappears as he sees how high the curb is beside the boat."
        "Oded tried the boat; it stopped at the curb."
        :reveal #(#(boat curb))
        :pattern "watch ?thing send the boat")

      (Beat "curb-idea" "suggest-curb" femi.id
        "Femi turns the board in his hands, then points at the curb. ‘It's wood, and the edge is wood too. I think it'll sit there.’ Oded looks from the board to the little boat. ‘Can I still do the push?’ he asks. ‘That's your part,’ Femi says. Deniz asks Femi to try his idea before anyone calls it a good one."
        "Femi suggested using the curb as a support."
        :after #("launch")
        :pattern "hear ?thing suggest a support")

      (Beat "test-board" "test-curb" femi.id
        "Femi sets the board on the curb. The paper flag travels on top, but the board wobbles when he presses one end. ‘Oh. I thought it was flat there,’ he says. The flag slides a little but stays on the wood. Oded taps the curb with his boot. ‘The edge is rounded,’ he says. Femi presses again, more gently, and the board wobbles again."
        "Femi placed the board on the curb and found it was wobbling."
        :after #("curb-idea")
        :reveal #(#(board curb))
        :pattern "watch ?thing test the curb")

      (Beat "compare" "compare-runs" oded.id
        "Oded points to two wooden blocks beside the mat. ‘The low one for slow. The high one for fast.’ Deniz asks which he wants to try, rather than answering for him. Femi says you can help slide the board onto either block. Oded can place and push the boat himself once the board is set. The boat waits by the curb while he thinks."
        "Oded considered a low run and a high run."
        :after #("test-board")
        :pattern "weigh the runs with ?thing")

      (Beat "choose-low" "choose-low" oded.id
        "‘Low first,’ Oded says. He holds his hands close together to show how slowly he wants the boat to move. ‘I want to see it all the way.’ Deniz nods. Femi points out the low block, but leaves the board where it is. Oded looks at you. ‘Will you move the board? I'll do the boat after that.’ Nothing has moved yet."
        "Oded chose the low block."
        :after #("compare") :group "run-choice"
        :pattern "choose the low run with ?thing")

      (Beat "low-board" "slide-low" board
        "You slide the board off the curb and onto the low block. Its other end rests on the mat. The flag travels with the board and stays on top. Femi touches the end of the wood; it doesn't wobble under his hand. ‘Better than my curb,’ he says. Oded leans close to see the small slope, then looks back at his boat."
        "The board moved onto the low block."
        :after #("choose-low")
        :reveal #(#(board low))
        :pattern "slide ?thing onto the low block")

      (Beat "low-load" "load-low" oded.id
        "Oded picks up the boat from beside the curb. He places it at the high end of the board, with its little nose toward the mat. It moves a finger's width, and he catches it. ‘Not yet,’ he says, with a smile at his own hand. Femi draws his hands back. Deniz stays beside Oded, leaving him room to reach both ends of the boat."
        "Oded placed the boat on the low board."
        :after #("low-board")
        :reveal #(#(boat board))
        :pattern "invite ?thing to place the boat low")

      (Beat "low-roll" "roll-low" oded.id
        "Oded gives the boat a small push. It travels slowly down the board, with a soft wooden sound, and stops before it reaches the mat. He watches until it is quite still. ‘I saw the whole thing!’ he says. The boat and the flag are both still on the board. Deniz asks if he wants another turn later. ‘Yes, but don't make it faster yet.’"
        "Oded sent the boat along the low board; it stopped there."
        :after #("low-load")
        :pattern "watch ?thing try the low run")

      (Beat "low-end" "show-low" deniz.id
        "You point out where the boat stopped. Deniz bends to see the little space between its nose and the end of the board. ‘You made it most of the way,’ they tell Oded. He puts his finger beside the boat, not on it, and shows them where he started. Femi watches the board stay steady. The red mark on the flag is still visible beside the boat."
        "Deniz saw where Oded's low run ended."
        :after #("low-roll")
        :pattern "show ?thing the low finish")

      (Beat "choose-high" "choose-high" oded.id
        "‘High,’ Oded says, and stretches his hands wide. ‘I want to see it go fast enough to reach the mat.’ Deniz looks at the taller block and asks whether he still wants to do the push. ‘Yes. Me,’ he says. Femi points out where the block is. The board remains on the curb, and the boat is still beside it."
        "Oded chose the high block."
        :after #("compare") :group "run-choice"
        :pattern "choose the high run with ?thing")

      (Beat "high-board" "slide-high" board
        "You slide the board off the curb and set it on the high block, with the other end reaching the mat. The paper flag travels up with it. Femi presses the end, then lets go; this time the board stays in place. Oded peers down the longer slope. ‘That looks fast,’ Deniz says. Oded grins and goes to fetch his boat."
        "The board moved onto the high block."
        :after #("choose-high")
        :reveal #(#(board high))
        :pattern "slide ?thing onto the high block")

      (Beat "high-load" "load-high" oded.id
        "Oded lifts the boat from beside the curb and sets it at the top of the board. He keeps a finger behind it while he lines up its nose. The flag is farther down, on the same piece of wood. ‘Ready?’ Deniz asks. ‘Nearly,’ he says. He shifts his finger to the side, then puts it back behind the boat for his push."
        "Oded placed the boat on the high board."
        :after #("high-board")
        :reveal #(#(boat board))
        :pattern "invite ?thing to place the boat high")

      (Beat "high-roll" "roll-high" oded.id
        "Oded pushes. The boat rattles down the board and reaches the mat, but its side catches the paper flag on the way. The flag flips off and lands wrinkled beside the curb. Oded laughs at the boat, then sees the paper. ‘Oh. I wanted that on the board.’ Deniz lets him look at both things before saying anything. The boat has stopped on the mat."
        "Oded's boat reached the mat and knocked the flag onto the curb."
        :after #("high-load")
        :reveal #(#(boat mat) #(flag curb))
        :pattern "watch ?thing try the high run")

      (Beat "high-end" "show-high" femi.id
        "You show Femi the flag by the curb. He crouches, but doesn't pick it up. ‘The boat got there before the paper could get out of its way,’ he says. Oded looks at the red mark in the wrinkled paper. ‘I can make it flat later. I want to see the boat first.’ He goes to the mat, where his boat has stopped."
        "Femi saw the flag out of place; Oded went to see his boat."
        :after #("high-roll")
        :pattern "show ?thing the fallen flag")

      (Beat "oded-witness" "recall-launch" oded.id
        "Oded holds his hands a little way apart. ‘It went this far, then bumped.’ He makes the sound with his mouth, quite softly. He says he was watching the nose of the boat when it reached the curb, not looking at the board. ‘I thought the nose would lift up.’ He curls one finger upward to show you what he had expected."
        "Oded recalled watching the boat reach the curb."
        :after #("launch")
        :pattern "ask ?thing about the first bump")

      (Beat "deniz-wish" "hear-deniz" deniz.id
        "‘He wants to be the one who makes it go,’ Deniz says quietly. ‘I want to see what he can do before I offer my hands.’ They smile at Oded, who is looking at the boat rather than at them. ‘He can tell us if he wants help with it. Moving the board is different; it's long, and we can help with that.’"
        "Deniz wants to give Oded room to play."
        :after #("launch")
        :pattern "hear ?thing talk about helping")

      (Beat "femi-mistake" "recall-rock" femi.id
        "Femi runs a finger along the edge of a block. ‘I saw a straight piece of wood and thought the curb would hold it straight. I didn't look closely enough at the edge.’ He gives a short laugh. ‘Good thing Oded noticed the rocking. A boat might have shown us too, but it wouldn't have been much of a run.’"
        "Femi remembered why his curb idea failed."
        :after #("test-board")
        :pattern "ask ?thing about the rocking")

      (Beat "flag-story" "hear-flag" oded.id
        "‘The red mark is the flag,’ Oded says. ‘I made it big so I can see it from the other end.’ He holds up one finger like a small post. ‘A boat needs somewhere to go. The flag can be the place.’ He thinks for a moment. ‘Or the boat can go past it. That would be a very long trip.’"
        "Oded described the mark on the flag."
        :after #("launch")
        :pattern "ask ?thing about the red mark")

      (Beat "brush-chip" "brush-chip" mat
        "A little piece of wood has caught on the mat. You brush it across the paving to the curb, leaving the rest of the mat where it is. Oded hears the dry scrape and looks up. ‘That could have been an island,’ he says. Femi smiles. ‘It's a very small island.’ Oded makes a small space between his finger and thumb to show just how small."
        "The visitor brushed the piece of wood from the mat to the curb."
        :after #("launch")
        :reveal #(#(chip curb))
        :pattern "brush the chip off ?thing")

      (Beat "tap-board" "tap-board" board
        "You tap the side of the board with one finger. It gives a low wooden sound, quite different from the little boat's rattle. Femi taps it once too. ‘I like that sound,’ he says. Oded taps his boot on the paving in answer. Deniz tries a softer tap with a fingertip, and Oded waits for the sound before tapping his boot again."
        "The visitor and the others listened to the board."
        :after #("test-board")
        :pattern "tap the side of ?thing")

      (Beat "deniz-sight" "recall-board" deniz.id
        "‘I saw Femi press the board, and I saw the end move,’ Deniz says. ‘At first I thought it was his hand shaking.’ Femi raises his hands and holds them very still, which makes Oded smile. ‘Then he pressed again, and I could see it was the board.’ Deniz tips one palm from side to side to show you the movement they saw."
        "Deniz described seeing the board wobble."
        :after #("test-board")
        :pattern "ask ?thing what moved")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {femi.id street.id deniz.id street.id oded.id street.id}
    :props {boat mat board street.id flag board mat street.id curb street.id
            low street.id high street.id chip mat}
    :local {
      boat (Entity "feature" "the wooden boat" #("boat")
             "A little wooden boat with a pointed nose.")
      board (Entity "feature" "the wooden board" #("board")
              "A long piece of wood, wide enough for the little boat.")
      flag (Entity "feature" "the paper flag" #("flag")
             "A small piece of paper with a red mark.")
      mat (Entity "feature" "the play mat" #("mat")
            "A small mat on the paving.")
      curb (Entity "feature" "the curb edge" #("curb" "edge")
             "The low curb at the edge of the paving.")
      low (Entity "feature" "the low block" #("low block")
            "A low wooden block.")
      high (Entity "feature" "the high block" #("high block")
             "A wooden block taller than the low one.")
      chip (Entity "feature" "the wood chip" #("chip")
             "A little piece of wood.")
    }
    :fixtures [boat board flag mat curb low high chip]
    :open-holders {mat "on" curb "on" board "on" low "on" high "on"}
    :aliases {femi.id #("femi") deniz.id #("deniz") oded.id #("oded")}
    :answers {
      "where is the boat" boat-place
      "where is the board" board-place
      "where is the flag" flag-place
      "what has oded done" oded-play
      "what happened to the flag" flag-state
      "what is odeds plan" plan-state
      "what did femi learn" femi-learning}
    :village v))

(setv common
  #("watch oded send the boat"
    "hear femi suggest a support"
    "watch femi test the curb"
    "weigh the runs with oded"))

(setv low-route
  #("choose the low run with oded"
    "slide board onto the low block"
    "invite oded to place the boat low"
    "watch oded try the low run"
    "show deniz the low finish"))

(setv high-route
  #("choose the high run with oded"
    "slide board onto the high block"
    "invite oded to place the boat high"
    "watch oded try the high run"
    "show femi the fallen flag"))

(setv walkthroughs
  {"low-end" (+ common low-route)
   "high-end" (+ common high-route)})

(setv optional-walkthroughs
  {"high-end"
   (+ common
      #("ask oded about the first bump"
        "hear deniz talk about helping"
        "ask femi about the rocking"
        "ask oded about the red mark"
        "brush the chip off mat"
        "tap the side of board"
        "ask deniz what moved")
      high-route)})
