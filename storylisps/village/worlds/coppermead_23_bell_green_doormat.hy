"June and Lew find a turn on Bell Green."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      mat (v.fact "coppermead-23-bell-green-doormat")
      home (v.fact "coppermead-23-bell-green")
      street (v.fact "bell-green")
      june (v.fact "june-cope")
      lew (v.fact "lew-cope")
      board "turn-board"
      ground "turn-ground"
      landing "turn-landing"
      first "turn-first-square"
      second "turn-second-square"
      third "turn-third-square"
      tray "turn-tray"
      red "turn-red-counter"
      blue "turn-blue-counter")

(assert (and (= (mat.attribute "base") "coir")
             (not (get mat.fields "portable"))))
(assert (and (= (mat.one "owner") home.id)
             (not (mat.allowed? "shift" june.id))))
(assert (and (= (get home.fields "access") "family")
             (= (home.one "street") street.id)
             (= (street.attribute "access") "open")))
(assert (and (= (get june.fields "pronouns") "she")
             (= (get lew.fields "pronouns") "he")))
(assert (in june.id (lew.targets "parent")))

(setv entry-room street.id
      anchor-facts #("coppermead-23-bell-green-doormat"
                     "coppermead-23-bell-green"
                     "bell-green"
                     "june-cope"
                     "lew-cope"))

(defn red-place [w]
  (at-item w red))

(defn blue-place [w]
  (at-item w blue))

(defn turn-answer [w]
  (cond
    (in "finish-turn" w.story)
    "Lew finished his interrupted turn. His red counter reached the third square."
    (in "move-middle" w.story)
    "Lew is partway through his interrupted turn. His red counter has crossed one square."
    (in "restore-first" w.story)
    "Lew has restored the red counter to the first square, ready for his turn."
    (in "pocket-counter" w.story)
    "Lew chose to pause his interrupted turn. He has the red counter for later."
    (in "choose-pause" w.story)
    "Lew chose to pause his interrupted turn. He has not finished putting the game away."
    (in "choose-turn" w.story)
    "Lew chose to resume his interrupted turn, but has not restored the counter yet."
    (in "find-turn" w.story)
    "Lew's turn was interrupted. June had moved blue; Lew had not yet moved red."
    True
    "June and Lew have not yet put the last moves together."))

(defn mat-answer [w]
  (cond
    (in "notice-sleeve" w.story)
    "June wiped her boots on the coir mat inside earlier. Lew saw her sleeve bump the board outside, after he had carried it out."
    (in "ask-mat" w.story)
    "June remembers wiping her boots on the coir mat inside. She thinks the mat may have caught the board, but has not checked that memory with Lew."
    True
    "June has not yet described what happened at the mat."))

(defn test-answer [w]
  (cond
    (in "test-slide" w.story)
    "You predicted that red would stop on the tilted board. It slid off the lower edge instead. That was a test, not Lew's game move."
    (in "predict-stop" w.story)
    "You predicted that red would stop on the tilted board. The test has not happened yet."
    True
    "You have not yet made a prediction about the tilted board."))

(defn choice-answer [w]
  (cond
    (in "finish-turn" w.story)
    "Lew chose to resume and moved red to the third square."
    (in "pocket-counter" w.story)
    "Lew chose to pause and has the red counter in his pocket."
    (in "set-aside" w.story)
    "Lew chose to pause and set red on the tray. He has not put it in his pocket yet."
    (in "choose-pause" w.story)
    "Lew chose to pause. Red has not yet been set aside."
    (in "move-middle" w.story)
    "Lew chose to resume. Red has crossed the middle square but has not reached the third."
    (in "restore-first" w.story)
    "Lew chose to resume and restored red to the first square."
    (in "choose-turn" w.story)
    "Lew chose to resume. Red is still where the test left it."
    True
    "Lew has not yet chosen how to resume."))

(defn bump-answer [w]
  (cond
    (in "notice-sleeve" w.story)
    "Lew saw June's sleeve touch the board outside. June accepts that she had mixed up the mat and the later bump."
    (in "ask-lew" w.story)
    "Lew remembers a sleeve touching the board outside, but June has not yet heard his account."
    (in "ask-mat" w.story)
    "June thinks the mat might have caught the board. Lew has not yet given his account."
    True
    "Neither of them has yet explained the bump."))

(setv story-type
  (connected-story
    "The Red Counter and the Coir Mat"
    street.id
    "A red counter skips off a little board and lands on the paving. Lew catches the board before the blue counter follows it. ‘That was my turn,’ he says, while June looks back toward their home. She is sure the trouble began at the mat. Lew isn't. The board and both players are outside on Bell Green; the counter lies between their boots."
    "Help June and Lew work out the interrupted turn, test a prediction, and let Lew decide what to do with red."
    {"finish-turn" #("turn-resumed" "The red counter rests on the third square, alongside the game June and Lew can continue.")
     "finish-pause" #("turn-paused" "Lew keeps the red counter for later; the blue counter remains on the board.")}
    #(
      (Beat "steady" "steady-board" june.id
        "You steady one end of the board while June catches the other. Lew lets go slowly, and blue stays on its square. Red is still on the paving. ‘I thought I had it level,’ June says. Lew gives her a quick smile. ‘You did after it fell.’ He crouches beside the board, keeping his hands clear of the counters."
        "The board is steady enough to discuss the fallen counter."
        :pattern "steady the board with ?thing")

      (Beat "ask-lew" "hear-last-move" lew.id
        "Lew points to blue. ‘Mum moved that one from the start to the second square. Then it was my turn. I hadn't touched red yet.’ He holds two fingers above the squares without moving anything. ‘Two squares on a turn. Red was on the first one before it fell.’ He also remembers June's sleeve touching the board after they came outside."
        "Lew remembered the last move and the sleeve outside."
        :after #("steady")
        :pattern "ask ?thing about the last move")

      (Beat "ask-mat" "hear-mat" june.id
        "June looks toward the front path. ‘I wiped my boots on our mat before coming out. I thought its edge caught the board, and that's what sent red flying.’ She speaks quietly, then looks at Lew. ‘The mat is coir, with a rounded edge. I didn't move it.’ She is certain about wiping her boots, less certain about the bump."
        "June recalled the mat and offered a possible cause."
        :after #("steady")
        :pattern "ask ?thing about the mat")

      (Beat "notice-sleeve" "compare-bump" june.id
        "You tell June what Lew saw: red was still on the first square after he carried the board outside. Her sleeve brushed the board when she reached over it on the street. June lifts her arm and looks at the loose cuff. ‘Oh. I put two moments together.’ Lew nods. ‘The mat stayed inside. The bump was out here.’"
        "June separated her memory of the mat from the bump outside."
        :after #("ask-lew" "ask-mat")
        :pattern "compare the bump with ?thing")

      (Beat "find-turn" "rebuild-turn" lew.id
        "You point from the blue counter to the empty first square. Lew follows your finger. ‘Blue moved two. Red was waiting here. So I was next.’ June had remembered the mat clearly, but not the order of the moves. ‘I nearly asked for another turn,’ she says. Lew laughs. ‘You can have one after mine, if I ever get it.’"
        "Lew's turn was next when the counter fell."
        :after #("notice-sleeve")
        :pattern "rebuild the turn with ?thing")

      (Beat "predict-stop" "predict-stop" lew.id
        "Lew lifts one edge of the board a little, then sets it level again. ‘Would red stay on that if I let it go?’ You predict that it would stop before the lower edge. June studies the smooth surface. ‘I'm not sure,’ she says. Red is still on the paving; nobody has used it to test your idea yet."
        "The visitor predicted that red would stop on the tilted board."
        :after #("find-turn")
        :pattern "predict a stop with ?thing")

      (Beat "test-slide" "test-slide" lew.id
        "Lew picks red off the paving and sets it on the board while June holds one edge up. He releases it. The counter slides across the smooth surface and off the lower edge, coming to rest on a clear patch of paving. ‘It didn't stop!’ Lew says. June lowers the board. The test has not counted as his game move."
        "Red slid off the tilted board and landed on the clear patch."
        :after #("predict-stop")
        :reveal #(#(red landing))
        :pattern "test the slope with ?thing")

      (Beat "choose-turn" "offer-turn" lew.id
        "You offer to help Lew resume from the first square. He looks at June, then at the board. ‘Yes. I want to see where I get before we stop.’ June draws her hands back so he has room. Lew has chosen to play, but the red counter remains on the clear patch where the test left it."
        "Lew chose to resume his turn; red has not moved."
        :after #("test-slide")
        :group "turn-choice"
        :pattern "offer a turn to ?thing")

      (Beat "restore-first" "restore-counter" lew.id
        "Lew picks up red and places it on the first square, where he remembers it before the bump. You hold the board level for him. June points to her blue counter on the second square. ‘We can share a square,’ Lew says. ‘We agreed that before we started.’ He keeps a finger beside red, ready to begin his two-square move."
        "Lew restored red to the first square."
        :after #("choose-turn")
        :reveal #(#(red first))
        :pattern "restore the counter with ?thing")

      (Beat "move-middle" "cross-middle" lew.id
        "Lew slides red onto the second square, beside June's blue counter. The two make a small click. ‘One,’ he says, and pauses with his finger on red. June watches the edge of the board instead of reaching across it. The counter has crossed one square; Lew has one more to go in the turn he chose to finish."
        "Red crossed one square and rests beside blue."
        :after #("restore-first")
        :reveal #(#(red second))
        :pattern "cross the middle with ?thing")

      (Beat "finish-turn" "finish-turn" lew.id
        "Lew slides red onto the third square and lifts his finger. ‘Two. Now it's yours, Mum.’ June smiles at the counter, then at him. ‘I nearly took the turn before you even started it.’ Lew taps the clear space beside the board. ‘You can plan yours while I hold this level.’ Red stays on the third square."
        "Lew completed his two-square turn."
        :after #("move-middle")
        :reveal #(#(red third))
        :pattern "finish the turn with ?thing")

      (Beat "choose-pause" "offer-pause" lew.id
        "You offer Lew a pause instead of a move. He looks at the board for a moment. ‘Yes. I know it's my turn now, but I want to play it later, when we can sit down.’ June nods and brings the small tray closer. Lew has chosen to pause; red remains on the clear patch where the test left it."
        "Lew chose to pause his turn; red has not moved."
        :after #("test-slide")
        :group "turn-choice"
        :pattern "offer a pause to ?thing")

      (Beat "set-aside" "set-aside" lew.id
        "Lew picks red up from the clear patch and sets it on the small tray. It makes a light tap against the tray. ‘Not a move,’ he says, holding both hands up. ‘I'm only keeping it off the paving.’ Blue remains on the second square. June points at the empty first square, and Lew nods without replacing red there."
        "Lew set red on the tray without taking his turn."
        :after #("choose-pause")
        :reveal #(#(red tray))
        :pattern "set the counter aside with ?thing")

      (Beat "pocket-counter" "pocket-counter" lew.id
        "A breeze touches the edge of the tray. Lew picks up red and slips it into his pocket, where it is no longer visible on the tray. ‘I'll bring it back to the first square when we're ready,’ he says. June doesn't move blue. She runs a finger along the side of the board, well away from its square."
        "Lew put red in his pocket for the paused game."
        :after #("set-aside")
        :reveal #(#(red lew.id))
        :pattern "pocket the counter with ?thing")

      (Beat "finish-pause" "finish-pause" lew.id
        "Lew holds the board level while June lifts the empty tray clear. He pats his pocket. ‘Red's here. It's still my turn, but it can wait.’ June looks at the blue counter and leaves it in place. ‘Then I won't move that one either,’ she says. Lew grins. ‘You can still plan. Just don't take two turns.’"
        "Lew kept the red counter and left his turn for later."
        :after #("pocket-counter")
        :pattern "finish the pause with ?thing")

      (Beat "board-detail" "discuss-board" lew.id
        "Lew shows you the smooth board without lifting either counter. The squares are drawn in a row, with enough room on each for both pieces. ‘We use whatever counters we have,’ he says. ‘The colours tell us whose is whose, not who has won.’ He presses the edge flat against the paving, then lets you see it again."
        "Lew explained the board and its two counters."
        :after #("steady")
        :pattern "discuss the board with ?thing")

      (Beat "mat-detail" "describe-mat" june.id
        "‘Cream, with gray trim,’ June says when you ask what the mat is like. ‘Plain on both sides, and oval.’ She makes a rounded shape with her hands. ‘It grips the floor well. I wiped my boots there before I came outside.’ She does not ask you to fetch it; the game is already out on the street."
        "June described the mat she used earlier."
        :after #("ask-mat")
        :pattern "ask ?thing to describe the mat")

      (Beat "sleeve-detail" "discuss-sleeve" june.id
        "June turns her cuff back and lets it fall again. ‘I was reaching over to see blue, and I didn't notice the sleeve touch the board. Lew did.’ She gives him a small smile. ‘I was so sure about that mat.’ Lew answers, ‘You did wipe your boots. It just wasn't the same moment as the bump.’"
        "June described how she had confused two moments."
        :after #("notice-sleeve")
        :pattern "discuss the sleeve with ?thing")

      (Beat "order-detail" "discuss-order" lew.id
        "Lew holds up two fingers again. ‘A turn is two squares, even if we pause between them. We can both land on the same square.’ He points along the row without touching either counter. ‘Mum had already moved blue when mine was interrupted. That's why I get the next turn.’ June says she remembers the rule now."
        "Lew explained the order and length of a turn."
        :after #("find-turn")
        :pattern "discuss the order with ?thing")

      (Beat "blue-detail" "discuss-blue" june.id
        "June points toward the game without touching it. ‘Blue is mine. I moved it two squares before Lew's turn was interrupted.’ She pauses. ‘I remember being pleased it reached the second square. I don't remember the bump as well as he does.’ Lew says that is why he spoke up, not because he wanted her to feel bad."
        "June recalled moving blue and accepted Lew's account."
        :after #("find-turn")
        :pattern "ask ?thing about the blue move")

      (Beat "test-detail" "discuss-test" lew.id
        "‘I thought it might stop too,’ Lew admits. ‘Then it went right off the edge.’ He shows the tilt with one hand rather than lifting the board again. June says a test is easier to read when everyone can see where the counter starts and where it ends. Lew adds, ‘And when we agree it isn't a turn.’"
        "Lew thought about the slide without changing the game."
        :after #("test-slide")
        :pattern "discuss the test with ?thing")
    )
    :rooms [street.id home.id]
    :closed [home.id]
    :cast {june.id street.id lew.id street.id}
    :props {mat.id home.id
            board street.id
            ground street.id
            landing street.id
            first street.id
            second street.id
            third street.id
            tray street.id
            red ground
            blue second}
    :local {
      board (Entity "feature" "the game board" #("board")
              "A small board with a row of squares and a smooth surface.")
      ground (Entity "feature" "the paving patch" #("paving patch")
               "A patch of paving beside the game board.")
      landing (Entity "feature" "the clear patch" #("clear patch")
                "A clear patch below the edge used for the slide test.")
      first (Entity "feature" "the first square" #("first square")
              "The first square in the row on the game board.")
      second (Entity "feature" "the second square" #("second square" "middle square")
               "The second square in the row has room for both counters.")
      third (Entity "feature" "the third square" #("third square")
              "The third square in the row on the game board.")
      tray (Entity "feature" "the small tray" #("tray")
             "A small tray beside the board.")
      red (Entity "feature" "the red counter" #("red counter" "red")
            "Lew's small red game counter.")
      blue (Entity "feature" "the blue counter" #("blue counter" "blue")
             "June's small blue game counter.")}
    :fixtures [mat.id board ground landing first second third tray red blue]
    :open-holders {ground "on" landing "on" first "on" second "on" third "on" tray "on"}
    :aliases {june.id #("june") lew.id #("lew") mat.id #("doormat" "mat")}
    :answers {"where is the red counter" red-place
              "where is the blue counter" blue-place
              "whose turn was interrupted" turn-answer
              "what happened at the mat" mat-answer
              "what happened to the prediction" test-answer
              "what did lew choose" choice-answer
              "what caused the bump" bump-answer}
    :village v))

(setv q "where is the red counter"
      common #("steady the board with june"
               "where is the red counter"
               "ask lew about the last move"
               "ask june about the mat"
               "compare the bump with june"
               "rebuild the turn with lew"
               "predict a stop with lew"
               "where is the red counter"
               "test the slope with lew"
               "where is the red counter")
      optional-common #("steady the board with june"
                        "where is the red counter"
                        "discuss the board with lew"
                        "ask lew about the last move"
                        "ask june about the mat"
                        "ask june to describe the mat"
                        "compare the bump with june"
                        "discuss the sleeve with june"
                        "rebuild the turn with lew"
                        "discuss the order with lew"
                        "ask june about the blue move"
                        "predict a stop with lew"
                        "where is the red counter"
                        "test the slope with lew"
                        "where is the red counter"
                        "discuss the test with lew")
      turn-route #("offer a turn to lew"
                   "where is the red counter"
                   "restore the counter with lew"
                   "where is the red counter"
                   "cross the middle with lew"
                   "where is the red counter"
                   "finish the turn with lew"
                   "where is the red counter")
      pause-route #("offer a pause to lew"
                    "where is the red counter"
                    "set the counter aside with lew"
                    "where is the red counter"
                    "pocket the counter with lew"
                    "where is the red counter"
                    "finish the pause with lew"
                    "where is the red counter"))

(setv walkthroughs
  {"finish-turn" (+ common turn-route)
   "finish-pause" (+ common pause-route)})

(setv optional-walkthroughs
  {"finish-turn" (+ optional-common turn-route)
   "finish-pause" (+ optional-common pause-route)})
