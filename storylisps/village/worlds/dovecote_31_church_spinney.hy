"Emmett's Runaway Wheel."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      home (v.fact "dovecote-31-church-spinney")
      street (v.fact "church-spinney")
      emmett (v.fact "emmett-reed")
      nell (v.fact "nell-reed")
      pip "spinney-wheel-pip"
      board "spinney-wheel-board"
      wheel "spinney-wheel-wheel"
      cloth "spinney-wheel-cloth"
      stone "spinney-wheel-stone"
      patch "spinney-wheel-patch"
      flat "spinney-wheel-flat")

(assert (= (get home.fields "access") "family"))
(assert (= (home.one "street") street.id))
(assert (= (emmett.one "home") home.id))
(assert (in emmett.id (nell.targets "neighbor")))
(assert (and (= (get emmett.fields "pronouns") "he")
             (= (get nell.fields "pronouns") "she")
             (= (street.attribute "access") "open")))

(setv entry-room street.id
      anchor-facts #("dovecote-31-church-spinney" "church-spinney"
                     "emmett-reed" "nell-reed"))

(defn wheel-place [w] (at-item w wheel))
(defn board-place [w] (at-item w board))
(defn cloth-place [w] (at-item w cloth))

(defn prediction-state [w]
  (cond
    (in "first-roll" w.story)
      "You thought the folded cloth would stop the wheel. Pip's first push sent the cloth off the board, and the wheel went past it."
    (in "predict-stop" w.story)
      "You said the folded cloth would stop the wheel. Pip hasn't pushed it yet."
    True "You haven't made a prediction about Pip's first push."))

(defn pip-state [w]
  (cond
    (in "soft-roll" w.story)
      "Pip pushed the wheel without a hand on it after the start; this time it came to rest on the cloth."
    (in "level-roll" w.story)
      "Pip pushed the wheel without a hand on it after the start; this time it rolled off the level board onto the flat place."
    (in "first-roll" w.story)
      "Pip pushed the wheel without help. It knocked the folded cloth away and rolled past it."
    True "Pip wants to start the wheel without another hand guiding it. The first push is still to come."))

(defn choice-state [w]
  (cond
    (in "soft-roll" w.story)
      "Pip chose the soft stop, and the wheel has rolled onto the cloth."
    (in "level-roll" w.story)
      "Pip chose the level run, and the wheel has rolled onto the flat place."
    (in "choose-soft" w.story)
      "Pip chose a soft stop. The choice itself didn't move the board, cloth or wheel."
    (in "choose-level" w.story)
      "Pip chose a level run. The choice itself didn't move the board, cloth or wheel."
    (in "make-plan" w.story)
      "Pip has two ideas: lower the board for a level run, or leave it raised and make a soft stop."
    True "Pip hasn't chosen a second run."))

(setv story-type
  (connected-story
    "Emmett's Runaway Wheel"
    street.id
    "A wooden wheel rocks at the top of a little board on Church Spinney. At the far edge, a folded cloth hangs over the end like a soft wall. ‘It'll stop there,’ Emmett says. Pip, a child visiting the street, has one finger ready behind the wheel. ‘Don't push for me,’ Pip says. Nell stands nearby, watching the cloth. A small stone holds one end of the board up."
    "Predict what the first push will do, then help Pip make a different run."
    {"level-end" #("level-run" "The wheel rests on the flat place beside the board. Pip is already thinking of another push.")
     "soft-end" #("soft-stop" "The wheel rests on the cloth on the raised board. Pip smiles at the little dent it made.")}

    #((Beat "predict-stop" "predict-stop" pip
        "You point to the folded cloth and say, ‘I think that'll stop the wheel.’ Pip looks from your finger to the small wooden circle. ‘Then watch my hand,’ Pip says. ‘Just one push, and then it's mine to roll.’ Emmett takes his hands away from the board. The wheel stays where it is, with the cloth at the far end."
        "You predicted that the cloth would stop the wheel."
        :pattern "predict the stop with ?thing")

      (Beat "first-roll" "first-roll" pip
        "Pip gives the wheel one quick push and lifts a finger clear. It rattles down the board, hits the folded cloth and knocks it off. The wheel follows and hops onto a patch of paving beyond the board. ‘Oh!’ says Emmett. ‘I thought the fold was heavy enough.’ Pip runs a finger along the now empty end, then grins at you."
        "Pip's push knocked the cloth off and sent the wheel onto the patch."
        :after #("predict-stop")
        :reveal #(#(cloth street.id) #(wheel patch))
        :pattern "watch the first roll with ?thing")

      (Beat "feel-edge" "feel-edge" board
        "You run a finger along the end of the board. It is smooth, but the folded cloth had been balanced right on its edge. Nell points to the small stone under the other end. ‘That gave the wheel a good start,’ she says. Pip crouches by the patch and traces the path of the wheel in the air, without moving it."
        "You felt the edge and noticed the raised end."
        :after #("first-roll")
        :pattern "feel the edge of ?thing")

      (Beat "make-plan" "make-plan" pip
        "Pip holds two hands apart. ‘We could make it slope less, so it doesn't go so fast. Or we could leave the stone and put the cloth farther in, so the wheel can roll onto it.’ Nell likes the sound of a soft stop. Emmett says he wants to see the level run. Pip looks at both of them, then at you. Nothing moves while you talk."
        "Pip offered a level run or a soft stop."
        :after #("feel-edge")
        :pattern "make another plan with ?thing")

      (Beat "choose-level" "choose-level" pip
        "‘Let's try the level run,’ you say. Pip nods, though Emmett has already begun to smile. ‘I still get to give the push,’ Pip says. ‘You can help with the board.’ The stone remains under one end, the cloth lies on the paving, and the wheel is still on the patch. Choosing the run hasn't moved any of them."
        "Pip chose the level run."
        :after #("make-plan") :group "run-choice"
        :pattern "choose the level run with ?thing")

      (Beat "lower-board" "lower-board" board
        "You lift the board clear of the stone and lay it on the flat place. It makes a dry wooden tap against the paving. Pip checks the end with a fingertip. ‘That doesn't go up now,’ Pip says. Emmett crouches to look along it and keeps his hands in his pockets. The stone stays where it was; the wheel is still on the patch."
        "You moved the board from the stone to the flat place."
        :after #("choose-level")
        :reveal #(#(board flat))
        :pattern "lower ?thing onto the flat place")

      (Beat "return-level" "return-level" wheel
        "You bring the wheel from the patch and set it at the near end of the level board. Pip puts a finger behind it, then waits. ‘Not yet,’ Pip says, looking along the board as if measuring a very long road. The cloth remains on the paving. Nell steps to one side so Pip has a clear view of the whole run."
        "You set the wheel on the level board."
        :after #("lower-board")
        :reveal #(#(wheel board))
        :pattern "set ?thing for the level run")

      (Beat "level-roll" "level-roll" pip
        "Pip pushes once. The wheel rolls along the board with a small, even rattle, leaves the far end and settles on the flat place beside it. Pip doesn't touch it again during the run. Emmett lets out a soft laugh. ‘That was slower than mine,’ he says. ‘It was my push,’ Pip answers, and Emmett tips his head in agreement."
        "Pip rolled the wheel from the level board onto the flat place."
        :after #("return-level")
        :reveal #(#(wheel flat))
        :pattern "send the level wheel with ?thing")

      (Beat "level-end" "level-end" pip
        "Pip crouches beside the wheel but leaves it where it stopped. ‘Next time I want to see how little I can push it,’ Pip says. Emmett offers one finger as a pretend wheel, and Pip sends it along the air above the board. Nell laughs at his slow progress. The cloth is still on the paving, ready for a different game."
        "Pip left the wheel on the flat place after the level run."
        :after #("level-roll")
        :pattern "finish the level game with ?thing")

      (Beat "choose-soft" "choose-soft" pip
        "‘Let's try the soft stop,’ you say. Pip nods toward Nell. ‘But not right on the edge again.’ Emmett looks at the end of the board and gives a little wave of his hand. ‘Fair enough. That was my idea.’ The board remains on the stone; the cloth and wheel are still where they fell. The choice hasn't moved them."
        "Pip chose the soft stop."
        :after #("make-plan") :group "run-choice"
        :pattern "choose the soft stop with ?thing")

      (Beat "place-cloth" "place-cloth" cloth
        "You pick up the cloth from the paving, open the fold and lay it across the board, a little way in from the far end. Its soft edge lies flat rather than hanging over. Pip presses the middle once and takes a hand away. ‘The wheel can get onto that,’ Pip says. The board is still raised on the stone."
        "You moved the cloth from the paving onto the board."
        :after #("choose-soft")
        :reveal #(#(cloth board))
        :pattern "spread ?thing across the board")

      (Beat "return-soft" "return-soft" wheel
        "You bring the wheel back from the patch and set it at the raised end of the board. Pip puts a finger behind it and peers down at the cloth. ‘A little push again,’ Pip says, ‘not a big one.’ Emmett leans close, then remembers to move his hand out of the way. The cloth lies across the board ahead."
        "You set the wheel on the raised board."
        :after #("place-cloth")
        :reveal #(#(wheel board))
        :pattern "set ?thing for the soft stop")

      (Beat "soft-roll" "soft-roll" pip
        "Pip pushes once and pulls a finger away. The wheel rattles down the board, climbs onto the cloth and stops in a small fold. Nell claps one hand against the other. ‘There it is!’ Pip bends close without touching the wheel. Emmett studies the cloth. ‘Farther in was better than my edge,’ he says. Pip gives him a quick, pleased look."
        "Pip rolled the wheel onto the cloth."
        :after #("return-soft")
        :reveal #(#(wheel cloth))
        :pattern "send the soft stop wheel with ?thing")

      (Beat "soft-end" "soft-end" pip
        "Pip leaves the wheel in its soft fold and looks down the raised board. ‘I want to try a smaller push next,’ Pip says. Nell holds her hands apart to show a tiny distance, and Pip holds two fingers even closer together. Emmett laughs. The stone still raises the board, and the cloth stays under the wheel for now."
        "Pip left the wheel on the cloth after the soft stop."
        :after #("soft-roll")
        :pattern "finish the soft stop game with ?thing")

      (Beat "nell-game" "nell-game" nell.id
        "‘I like a game with a surprise in it,’ Nell says quietly. She watches Pip's face rather than reaching for the wheel. ‘Emmett likes to make things ready. Pip likes to find out what happens. I want to see both of them have their turn.’ Emmett hears her and gives a quick smile. Pip asks you not to tell the wheel what to do."
        "Nell wants to see both Pip and Emmett enjoy the game."
        :pattern "ask ?thing about the game")

      (Beat "emmett-edge" "emmett-edge" emmett.id
        "Emmett points to the far end of the board. ‘I put the folded cloth there because I thought it would be like a wall. I didn't think about what would happen to the cloth itself.’ He rubs his thumb against his finger. ‘It was lighter than I guessed.’ Pip says the wheel gave it a very good push."
        "Emmett explained why he put the cloth at the edge."
        :after #("first-roll")
        :pattern "ask ?thing about the first stop")

      (Beat "pip-first" "pip-first" pip
        "‘I pushed once and let go,’ Pip says, holding up one finger. ‘The wheel did the rest. I saw the cloth jump, and then I heard the wheel on the paving.’ Pip makes a rattling sound, then a small tap. ‘I didn't know it would go that far. I want to try again, but I still want to do the push.’"
        "Pip described the first push and what happened afterward."
        :after #("first-roll")
        :pattern "ask ?thing about the first push")

      (Beat "nell-cloth" "nell-cloth" nell.id
        "Nell folds her hands, then opens them flat. ‘The cloth was folded when the wheel hit it the first time. It went off the end instead of staying there.’ She makes the fold again with her fingers. ‘A soft thing can move too.’ Pip copies the movement and adds a little sound for the wheel. Nell answers with a quiet laugh."
        "Nell described the movement of the cloth during the first run."
        :after #("first-roll")
        :pattern "ask ?thing about the falling cloth")

      (Beat "emmett-stone" "emmett-stone" emmett.id
        "‘I put the stone under one end to give the wheel a start,’ Emmett says. ‘I was looking at how far it could go, not at how much it might push.’ He makes a slope with one hand. Pip holds a finger above it and asks whether a wheel could go up instead. ‘That's another good game,’ Emmett says."
        "Emmett explained why he raised the board."
        :after #("first-roll")
        :pattern "ask ?thing about the stone")

      (Beat "pip-alone" "pip-alone" pip
        "‘I can push it myself,’ Pip says. ‘You can help make the run, because the board is awkward for me. But please don't hold my hand while the wheel goes.’ Nell nods without speaking. Emmett puts both hands behind his back and makes a very deep bow. Pip laughs. ‘You can look, Emmett. Looking doesn't count as holding.’"
        "Pip asked to make the push independently."
        :pattern "ask ?thing about playing alone")

      (Beat "nell-ideas" "nell-ideas" nell.id
        "Nell holds one hand level and slopes the other. ‘Those are different things to find out,’ she says. ‘A lower board changes the run. Cloth gives the wheel something soft to meet.’ She looks at Pip. ‘I wanted to see the cloth work, but it's your game.’ Pip answers, ‘And you can watch either way.’ Emmett studies his boots and grins."
        "Nell compared the two ideas and left the choice to Pip."
        :after #("make-plan")
        :pattern "compare the ideas with ?thing"))

    :rooms [street.id home.id]
    :closed [home.id]
    :cast {emmett.id street.id nell.id street.id pip street.id}
    :props {board stone wheel board cloth board
            stone street.id patch street.id flat street.id}
    :local {pip (Entity "person" "Pip" #("pip")
                  "Pip is a child with a quick voice and a finger ready for the wheel.")
            board (Entity "feature" "the little board" #("board")
                    "A smooth wooden board, long enough for the little wheel to roll along.")
            wheel (Entity "feature" "the wooden wheel" #("wheel")
                    "A small wooden wheel with a smooth rim.")
            cloth (Entity "feature" "the soft cloth" #("cloth")
                    "A soft cloth that can be folded or spread out.")
            stone (Entity "feature" "the small stone" #("stone")
                    "A small stone that can hold one end of the board up.")
            patch (Entity "feature" "the paving patch" #("patch")
                    "A clear patch of paving beyond the board's first position.")
            flat (Entity "feature" "the flat place" #("flat place")
                    "A flat place on the paving beside the stone.")}
    :fixtures [board wheel cloth stone patch flat]
    :open-holders {stone "on" board "on" cloth "on" patch "on" flat "on"}
    :aliases {emmett.id #("emmett") nell.id #("nell")}
    :answers {"where is the wheel" wheel-place
              "where is the board" board-place
              "where is the cloth" cloth-place
              "what was the prediction" prediction-state
              "what did pip do" pip-state
              "what did pip choose" choice-state}
    :village v))

(setv common
  #("predict the stop with pip"
    "where is the wheel"
    "where is the cloth"
    "watch the first roll with pip"
    "where is the wheel"
    "where is the cloth"
    "what was the prediction"
    "feel the edge of board"
    "make another plan with pip"))

(setv level-route
  #("choose the level run with pip"
    "where is the board"
    "lower board onto the flat place"
    "where is the board"
    "where is the wheel"
    "set wheel for the level run"
    "where is the wheel"
    "send the level wheel with pip"
    "where is the wheel"
    "what did pip do"
    "finish the level game with pip"))

(setv soft-route
  #("choose the soft stop with pip"
    "where is the cloth"
    "spread cloth across the board"
    "where is the cloth"
    "where is the wheel"
    "set wheel for the soft stop"
    "where is the wheel"
    "send the soft stop wheel with pip"
    "where is the wheel"
    "what did pip do"
    "finish the soft stop game with pip"))

(setv walkthroughs
  {"level-end" (+ common level-route)
   "soft-end" (+ common soft-route)})

(setv optional-common
  #("ask nell about the game"
    "ask pip about playing alone"
    "ask emmett about the first stop"
    "ask pip about the first push"
    "ask nell about the falling cloth"
    "ask emmett about the stone"
    "compare the ideas with nell"
    "what did pip choose"))

(setv optional-walkthroughs
  {"level-end" (+ common optional-common level-route)
   "soft-end" (+ common optional-common soft-route)})
