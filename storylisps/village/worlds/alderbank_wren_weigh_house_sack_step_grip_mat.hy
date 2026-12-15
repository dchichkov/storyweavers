"Two Hands at Sack Step."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "wren-weigh-house-sack-step-grip-mat")
      house (v.fact "wren-weigh-house")
      step (v.fact "wren-weigh-house-sack-step")
      road (v.fact "alder-close")
      lane (v.fact "wren-lane")
      ada (v.fact "ada-firth")
      morgan (v.fact "morgan-dill"))

(assert (= (mat.attribute "base") "rubber"))
(assert (and (= (mat.one "owner") house.id)
             (= (mat.one "kept-at") step.id)))
(assert (and (mat.allowed? "shift" ada.id)
             (mat.allowed? "lend" ada.id)))
(assert (and (= (get step.fields "access") "public")
             (= (get house.fields "access") "staff")))
(assert (and (= (get ada.fields "pronouns") "she")
             (= (get morgan.fields "pronouns") "they")
             (in lane.id (road.targets "joins"))))

(setv entry-room road.id
      anchor-facts #("wren-weigh-house-sack-step-grip-mat"
                     "wren-weigh-house" "wren-weigh-house-sack-step"
                     "alder-close" "wren-lane" "ada-firth" "morgan-dill")
      counter "wren-spill-counter"
      sack "wren-spill-sack"
      sheet "wren-spill-sheet"
      tray "wren-spill-tray"
      grains "wren-spill-grains"
      board "wren-spill-board"
      scoop "wren-spill-scoop")

(defn mat-place [w] (at-item w mat.id))
(defn sheet-place [w] (at-item w sheet))
(defn sack-place [w] (at-item w sack))
(defn grain-place [w]
  (cond
    (in "return-grains" w.story) "Ada tipped the spilled grain into the sack."
    (in "try-pour" w.story) "The spilled grain is on the tray."
    True "No grain has spilled onto the tray yet."))
(defn choice-state [w]
  (cond
    (in "choose-turns" w.story)
      "You and Ada chose to take turns. The choice itself didn't move the sheet."
    (in "choose-support" w.story)
      "You and Morgan chose to make a support. The choice itself didn't move the mat or board."
    (in "offer-help" w.story)
      "Ada and Morgan have offered two ways to work, but you haven't chosen one."
    True "Nobody has chosen how to work yet."))
(defn pour-state [w]
  (cond
    (in "support-fill" w.story) "Ada filled the sack using the supported sheet."
    (in "turn-fill" w.story) "Ada filled the sack while you held the sheet."
    (in "try-pour" w.story) "Ada's first pour missed the sack and landed on the tray."
    True "Ada hasn't tried the pour yet."))

(setv story-type
  (connected-story
    "Two Free Hands at Sack Step"
    road.id
    "A dry rattle comes from Sack Step. Ada catches a folded sheet before it can sail off the counter, but a scoop of grain is still waiting beside an open sack. Morgan has a short board under one arm. Ada wants the grain in the sack; Morgan wants to see whether the board can leave both hands free. Ada has already fetched the little grip mat from its high shelf and is holding it."
    "Help Ada get the grain into the sack, either by taking turns or by making a support."
    {"turn-end" #("sack-in-hand"
                  "Ada carries the closed sack. The sheet is back on the counter, and the tray is clear.")
     "support-end" #("sack-on-counter"
                     "The sack stays on the counter beside the supported sheet. A little grain remains on the tray as a sample.")}
    #(
      (Beat "come-to-step" "come-to-step" ada.id
        "‘Could you give me a hand?’ Ada calls. The sheet has a crease down the middle, and she wants to use it to guide the grain into the sack. Morgan follows her to Sack Step with the board. Ada keeps the mat in her hand. ‘Come and see how it sits,’ she says, before setting the scoop beside the open sack."
        "Ada invited you to Sack Step."
        :reveal #(#(ada.id step.id) #(morgan.id step.id))
        :pattern "answer ?thing about the sack")

      (Beat "try-pour" "try-pour" ada.id
        "Ada folds the sheet into a little channel and sets its end over the sack so it is balanced. ‘I can hold it and pour,’ she says. She tips the scoop; the fold opens under the grain, and a little rattles onto the tray instead. She stops with the scoop still in her hand. Morgan points at the open crease. ‘It needs another hand, or something that acts like one.’"
        "Ada's one-handed attempt spilled grain onto the tray."
        :after #("come-to-step")
        :reveal #(#(grains tray) #(scoop ada.id))
        :pattern "try the pour with ?thing")

      (Beat "notice-crease" "notice-crease" morgan.id
        "Morgan bends close to the sheet. ‘I thought the crease would stay sharp by itself,’ they say. ‘It didn't. The grain pushed the sides apart.’ They trace the crease without moving the sheet. Ada sets down her scoop and shakes her head at her own quick pour. The little grain on the tray is easy to see against the pale wood."
        "Morgan noticed why the folded sheet opened."
        :after #("come-to-step" "try-pour")
        :reveal #(#(scoop counter))
        :pattern "show the crease to ?thing")

      (Beat "offer-help" "offer-help" ada.id
        "You offer your hands. Ada smiles. ‘You could hold the fold while I pour, then we can take turns with the sack and tray.’ Morgan taps the board. ‘Or we could use the mat and board to hold the sheet up. That would leave the little spill on the tray for a sample.’ Ada looks at you. Neither plan has moved anything yet."
        "Ada and Morgan offered two different ways to finish."
        :after #("come-to-step" "try-pour" "notice-crease")
        :pattern "offer help to ?thing")

      (Beat "choose-turns" "choose-turns" ada.id
        "‘Let's take turns,’ you say. Ada nods toward the sheet. She will pour while you hold its sides; afterward she wants the little spill back in the sack. Morgan sets a hand on the board but doesn't move it. Ada's scoop, the sack and the sheet remain where they are. ‘Tell me when you have the fold,’ she says."
        "You chose to take turns; nothing moved with the choice."
        :after #("come-to-step" "try-pour" "notice-crease" "offer-help")
        :group "working-choice"
        :pattern "choose turns with ?thing")

      (Beat "hold-fold" "hold-fold" ada.id
        "You lift the sheet and pinch the two sides together, leaving a narrow channel for the grain. Ada brings the mouth of the sack close to the lower end while Morgan watches the crease. The paper gives a soft crackle in your hands. ‘That's better,’ Ada says. She waits for you to say you have a good hold before reaching for the scoop."
        "You picked up and held the folded sheet."
        :after #("come-to-step" "try-pour" "notice-crease" "offer-help" "choose-turns")
        :reveal #(#(sheet "pack"))
        :pattern "hold the fold for ?thing")

      (Beat "turn-fill" "turn-fill" ada.id
        "‘Ready,’ you say. Ada takes the scoop and tips the grain into the channel in a slow stream. You keep the sides together as it slides into the sack. Morgan watches the lower end and gives a small nod when the last grain goes through. Ada leaves the sack on the counter for the moment. You still hold the sheet."
        "Ada filled the sack while you held the sheet."
        :after #("come-to-step" "try-pour" "notice-crease" "offer-help" "choose-turns" "hold-fold")
        :reveal #(#(scoop ada.id))
        :pattern "guide the pour for ?thing")

      (Beat "return-grains" "return-grains" ada.id
        "Ada tips the small spill from the tray into the open sack. A few grains catch at the edge, and she brushes them in with one finger. The tray is clear again. ‘I wanted all of it together,’ she says. Morgan picks up no board; they watch you keep the sheet folded until Ada has finished with the tray."
        "Ada returned the spilled grain to the sack."
        :after #("come-to-step" "try-pour" "notice-crease" "offer-help" "choose-turns" "hold-fold" "turn-fill")
        :reveal #(#(grains None))
        :pattern "return the spill with ?thing")

      (Beat "turn-end" "turn-end" ada.id
        "You lay the sheet back on the counter. Ada closes the sack and lifts it into her arms, its sides settling with a dry rustle. ‘That took two of us, but the tray is clear,’ she says. Morgan smiles at the unused board. ‘Another day, perhaps.’ Ada shifts the sack against her coat and has a hand free for its top."
        "Ada holds the closed sack, and the sheet is on the counter."
        :after #("come-to-step" "try-pour" "notice-crease" "offer-help" "choose-turns" "hold-fold" "turn-fill" "return-grains")
        :reveal #(#(sheet counter) #(sack ada.id))
        :pattern "finish the turns with ?thing")

      (Beat "choose-support" "choose-support" morgan.id
        "‘Let's make the support,’ you say. Morgan smiles and points to the board's broad face. Ada agrees to move the mat for them; she fetched it from the shelf and knows how she wants it used. The sheet and board are still on the counter, and the mat is still in Ada's hand. Morgan asks you to wait until she has placed it."
        "You chose a support; nothing moved with the choice."
        :after #("come-to-step" "try-pour" "notice-crease" "offer-help")
        :group "working-choice"
        :pattern "choose a support with ?thing")

      (Beat "place-mat" "place-mat" ada.id
        "Ada lays the cream mat on the counter, its gray edge flat against the wood. She presses it with her palm. ‘This is the grip side we can use,’ she says. Morgan sets the board alongside it, not on top yet, and asks you to hold the far end when they are ready. The sack and the spilled grain have not moved."
        "Ada placed the grip mat on the counter."
        :after #("come-to-step" "try-pour" "notice-crease" "offer-help" "choose-support")
        :reveal #(#(mat.id counter))
        :pattern "place the mat with ?thing")

      (Beat "brace-board" "brace-board" morgan.id
        "You hold one end of the board while Morgan slides the other onto the mat. Together you angle it toward the sack. Morgan lets go for a moment; the rubber keeps the lower end from sliding across the counter. ‘There,’ they say softly. ‘It can hold the sheet at a slope.’ The sheet is still on the counter beside your hand."
        "You and Morgan set the board on the mat."
        :after #("come-to-step" "try-pour" "notice-crease" "offer-help" "choose-support" "place-mat")
        :reveal #(#(board mat.id))
        :pattern "brace the board with ?thing")

      (Beat "seat-sheet" "seat-sheet" morgan.id
        "You lift the sheet onto the sloping board. Morgan folds its sides up and fits the lower end into the mouth of the sack. When they release the paper, the board holds it at an angle and the sides stay close enough to make a channel. Ada leans over for a look. ‘Now neither of us has to hold it,’ she says."
        "You and Morgan placed the sheet on the board."
        :after #("come-to-step" "try-pour" "notice-crease" "offer-help" "choose-support" "place-mat" "brace-board")
        :reveal #(#(sheet board))
        :pattern "seat the sheet with ?thing")

      (Beat "support-fill" "support-fill" ada.id
        "Ada takes the scoop and pours slowly down the supported sheet. The grain runs into the sack; Morgan watches the board while you watch the lower end. Neither slips. Ada stops at the last of the scoop and sets the sack upright on the counter. The earlier spill is still on the tray, separate from the grain in the sack."
        "Ada filled the sack using the supported sheet."
        :after #("come-to-step" "try-pour" "notice-crease" "offer-help" "choose-support" "place-mat" "brace-board" "seat-sheet")
        :reveal #(#(scoop ada.id))
        :pattern "pour down the support with ?thing")

      (Beat "support-end" "support-end" morgan.id
        "Morgan looks from the grain on the tray to the sack. ‘We lost a little from the sack,’ they say, ‘but now Ada has a sample she can see without opening it.’ Ada pinches one grain and smiles. She leaves the sack on the counter and the sheet on its board for now. The small spill has found a use."
        "The supported sheet stays in place and the spill remains as a sample."
        :after #("come-to-step" "try-pour" "notice-crease" "offer-help" "choose-support" "place-mat" "brace-board" "seat-sheet" "support-fill")
        :pattern "finish the support with ?thing")

      (Beat "mat-story" "mat-story" ada.id
        "Ada describes the mat she fetched from the high shelf at Sack Step. ‘It's light, and the rubber has a good grip. The house keeps it here, and I can shift it or lend it when there's a use for it.’ She rubs her thumb against her palm. ‘I thought it might help with the sack, but I wanted to see the problem first.’"
        "Ada explained where the mat belongs and what it is for."
        :pattern "ask ?thing about the mat")

      (Beat "board-story" "board-story" morgan.id
        "Morgan describes the short board they brought. ‘A flat face gives the paper something to rest on. An angle gives the grain somewhere to go.’ They hold a hand at a slope and then flatten it. ‘Too flat, and we'd have to push every grain along. Too upright, and we'd have to watch where the end meets the sack.’"
        "Morgan explained what they want from the board."
        :after #("come-to-step")
        :pattern "ask ?thing about the board")

      (Beat "spill-story" "spill-story" ada.id
        "‘I was in a hurry to show you,’ Ada admits. ‘I thought I could pour and keep that fold shut with one hand.’ She gives a quick laugh. ‘The tray caught what missed. I was glad to have it there.’ She points to the counter. ‘I didn't see the crease open until the grain was already coming out.’"
        "Ada described her mistaken first attempt."
        :after #("come-to-step" "try-pour")
        :pattern "ask ?thing about the first pour")

      (Beat "sample-story" "sample-story" morgan.id
        "Morgan holds a finger and thumb a little way apart. ‘A small sample is enough to show what went into a sack. You can see its color and size without opening the whole thing.’ They glance at Ada. ‘Of course, if every grain matters more than a sample, the tray can be tipped into the sack instead.’ Ada nods."
        "Morgan explained the use of a small sample."
        :after #("come-to-step" "try-pour" "notice-crease")
        :pattern "ask ?thing about a sample")

      (Beat "sheet-story" "sheet-story" ada.id
        "Ada points out the long crease in the sheet. ‘I folded it before you came. It makes a channel, but the fold isn't stiff enough to stay shut when grain presses on it.’ She holds her hands in a narrow angle to show you. ‘Someone can hold the sides, or we can give the sheet something to rest against.’"
        "Ada explained the fold in the sheet."
        :after #("come-to-step")
        :pattern "ask ?thing about the sheet")

      (Beat "hands-story" "hands-story" morgan.id
        "‘I like making a thing that holds its place,’ Morgan says. ‘But a pair of hands can change angle much faster than a board.’ They turn one palm, then the other. ‘Taking turns isn't a bad way to work. It just leaves a different job afterward.’ Ada grins. ‘And I like seeing the grain go where I meant it to go.’"
        "Morgan compared hands with a fixed support."
        :after #("come-to-step" "try-pour" "notice-crease")
        :pattern "ask ?thing about hands")
    )
    :rooms [road.id step.id house.id lane.id]
    :closed [house.id]
    :cast {ada.id road.id morgan.id road.id}
    :props {mat.id ada.id
            counter step.id sack counter sheet counter tray counter
            grains None board counter scoop counter}
    :local {counter (Entity "feature" "the sack counter" #("counter")
                     "A counter at Sack Step, with room for the sack and a tray.")
            sack (Entity "feature" "the grain sack" #("sack")
                  "A sack with a wide mouth.")
            sheet (Entity "item" "the folded sheet" #("sheet" "paper")
                   "A sheet of paper with a long crease.")
            tray (Entity "feature" "the catch tray" #("tray")
                  "A pale wooden tray.")
            grains (Entity "feature" "the spilled grain" #("grain" "spill")
                    "A little grain from Ada's first pour.")
            board (Entity "feature" "the short board" #("board")
                   "A short board with a broad face.")
            scoop (Entity "feature" "the grain scoop" #("scoop")
                   "A small scoop for grain.")}
    :fixtures [mat.id counter sack sheet tray grains board scoop]
    :open-holders {counter "on" tray "on" mat.id "on" board "on"}
    :aliases {ada.id #("ada") morgan.id #("morgan")
              mat.id #("mat" "grip mat") step.id #("sack step")}
    :answers {"where is the mat" mat-place
              "where is the sheet" sheet-place
              "where is the sack" sack-place
              "where is the spilled grain" grain-place
              "what was chosen" choice-state
              "what happened to the pour" pour-state}
    :village v))

(setv sheet-question #("where is the sheet")
      mat-question #("where is the mat")
      grain-question #("where is the spilled grain")
      common #("answer ada about the sack"
               "go to sack step"
               "where is the spilled grain"
               "try the pour with ada"
               "where is the spilled grain"
               "show the crease to morgan"
               "offer help to ada")
      turns #("choose turns with ada"
              "where is the sheet"
              "hold the fold for ada"
              "where is the sheet"
              "guide the pour for ada"
              "where is the spilled grain"
              "return the spill with ada"
              "where is the spilled grain"
              "where is the sack"
              "finish the turns with ada")
      support #("choose a support with morgan"
                "where is the mat"
                "place the mat with ada"
                "where is the mat"
                "brace the board with morgan"
                "where is the sheet"
                "seat the sheet with morgan"
                "where is the sheet"
                "pour down the support with ada"
                "where is the spilled grain"
                "finish the support with morgan")
      long-common #("ask ada about the mat"
                    "answer ada about the sack"
                    "go to sack step"
                    "ask morgan about the board"
                    "ask ada about the sheet"
                    "where is the spilled grain"
                    "try the pour with ada"
                    "where is the spilled grain"
                    "ask ada about the first pour"
                    "show the crease to morgan"
                    "ask morgan about a sample"
                    "ask morgan about hands"
                    "offer help to ada"))

(setv walkthroughs {"turn-end" (+ common turns)
                   "support-end" (+ common support)}
      optional-walkthroughs {"turn-end" (+ long-common turns)
                             "support-end" (+ long-common support)})
