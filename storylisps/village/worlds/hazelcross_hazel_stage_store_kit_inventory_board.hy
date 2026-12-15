"An unexpected fold outside the Hazel Stage Store."

(import storylisps.adventures.runtime [Beat Entity])
(import storylisps.village.catalog [Village])
(import storylisps.village.connected [connected-story at-item])

(setv v (Village)
      board (v.fact "hazel-stage-store-kit-inventory-board")
      store (v.fact "hazel-stage-store")
      street (v.fact "hazel-crescent")
      step (v.fact "hazel-stage-store-loading-step")
      femi (v.fact "femi-blake")
      deniz (v.fact "deniz-lowe")
      counter "fold-test-counter"
      sheet "fold-test-sheet"
      guide "fold-test-guide")

(assert (= (board.attribute "base") "wood"))
(assert (= (board.one "owner") store.id))
(assert (and (board.allowed? "lend" femi.id)
             (board.allowed? "shift" femi.id)))
(assert (and (= (get femi.fields "pronouns") "he")
             (= (get deniz.fields "pronouns") "they")))
(assert (and (= (street.attribute "access") "open")
             (= (get step.fields "access") "public")
             (= (get store.fields "access") "staff")
             (= (store.one "street") street.id)
             (in deniz.id (store.targets "workers"))))

(setv entry-room street.id
      anchor-facts #("hazel-stage-store-kit-inventory-board"
                     "hazel-stage-store"
                     "hazel-crescent"
                     "hazel-stage-store-loading-step"
                     "femi-blake"
                     "deniz-lowe"))

(defn board-place [w]
  (at-item w board.id))

(defn sheet-place [w]
  (at-item w sheet))

(defn prediction [w]
  (cond
    (in "first-fold" w.story)
      "Femi predicted that the writing had gone. His first attempt showed another blank side, but it didn't settle what was inside the fold."
    (in "predict" w.story)
      "Femi predicted that the writing had gone. You predicted that the fold was hiding it."
    True
      "Femi thinks the writing has gone. You haven't made a prediction yet."))

(defn test-state [w]
  (cond
    (in "turn-sheet" w.story)
      "Deniz slid the sheet onto the counter and turned it. The tucked edge opened and showed writing."
    (in "open-fold" w.story)
      "Deniz opened the inner fold while the sheet rested on the board. Writing was visible inside."
    (in "slide-sheet" w.story)
      "Deniz has slid the sheet onto the counter, but hasn't turned it yet."
    (in "choose-turn" w.story)
      "You chose to slide and turn the sheet. It is still on the board."
    (in "choose-open" w.story)
      "You chose to open the fold on the board. The sheet is still folded."
    (in "weigh-tests" w.story)
      "Deniz has offered two tests: open the fold on the board, or slide the sheet off and turn it."
    (in "compare" w.story)
      "Deniz noticed a thick edge. No test of that edge has been chosen yet."
    True
      "The inside of the thick edge hasn't been tested."))

(defn list-state [w]
  (cond
    (or (in "open-fold" w.story) (in "turn-sheet" w.story))
      "The test showed Femi's writing inside the fold: brushes and cloths to count. It was a list of things to check, not a count already made."
    (in "first-fold" w.story)
      "The first fold Femi opened showed no writing. The thick inner edge has not yet been opened."
    True
      "A blank side faces up. Femi says he wrote a list on the sheet, but its writing isn't visible yet."))

(defn loan-state [w]
  (cond
    (in "loan-end" w.story)
      "Femi lent you the board, with the sheet resting on it."
    (in "deniz-end" w.story)
      "Femi passed the board to Deniz for the paint count."
    (in "offer-loan" w.story)
      "Femi offered to lend you the board; he hasn't handed it over yet."
    (in "request-deniz" w.story)
      "Femi agreed to pass the board to Deniz; he hasn't handed it over yet."
    True
      "Femi hasn't offered or passed the board to either of you."))

(setv story-type
  (connected-story
    "Femi's Fold and the Red Board"
    street.id
    "A blank sheet flaps on the public counter outside the Hazel Stage Store. Femi catches one corner with his hand. ‘I wrote the list here,’ he says, and turns the paper toward Deniz. There isn't a word in sight. Deniz wants the list for a paint count; Femi wants to know what happened before he sends them away with the wrong paper."
    "Predict where the writing went, test the fold, and decide who should receive the store's board."
    {"loan-end" #("board-lent" "The red board and the opened sheet travel with you for a short while.")
     "deniz-end" #("board-with-deniz" "Deniz has the board for the paint count; the opened sheet stays on the counter.")}

    #((Beat "predict" "predict-fold" femi.id
       "Femi taps the blank paper. ‘Perhaps the writing rubbed away in my pocket.’ You predict that it is hidden in a fold instead. Deniz puts a finger near the thick edge without opening it. ‘Then we can find out,’ they say. Femi looks from the edge to your face, not quite ready to give up his own guess."
       "You predicted that the fold hid the writing; Femi guessed it had rubbed away."
       :pattern "predict the hidden list with ?thing")

      (Beat "first-fold" "try-first-fold" femi.id
       "Femi opens the broad outer fold. Another blank side appears, and he gives a small, disappointed laugh. ‘There. I must have lost it.’ Then the paper pops up at one narrow edge. Deniz catches sight of the thickness beneath his thumb. Femi has opened a fold, but he has not opened that tucked edge. His first result isn't the whole test."
       "Femi opened the outer fold and took the blank side for an answer."
       :after #("predict")
       :pattern "try the first fold with ?thing")

      (Beat "compare" "compare-sides" deniz.id
       "Deniz holds their hands above the sheet to compare the edges. ‘This side is two sheets thick, and that little edge is thicker,’ they say. ‘Your thumb covered it, Femi.’ He lifts his thumb and sees what they mean. He looks surprised rather than pleased. ‘I was ready to send you off with no list. Let's give it a proper test.’"
       "Deniz noticed the tucked edge that Femi missed."
       :after #("first-fold")
       :pattern "compare the sides with ?thing")

      (Beat "fetch" "fetch-red-board" femi.id
       "Femi goes into the store and comes back with its small red inventory board. The wood has a dull face and a rounded edge; it is light enough for him to carry in one hand. ‘It hangs on the hook when we're done,’ he says. Deniz stays outside with you and the sheet, keeping the paper from blowing away."
       "Femi brought the store's board outside."
       :after #("compare")
       :reveal #(#(board.id femi.id))
       :pattern "fetch the board with ?thing")

      (Beat "set-board" "set-red-board" femi.id
       "Femi sets the board on the counter, then lifts the folded sheet onto its plain face. The red edge shows all around the paper. ‘A firm place to work,’ he says. Deniz lets go of the sheet and watches the little tucked edge settle. The board hasn't been written on; the possible list is on the separate sheet."
       "Femi placed the board on the counter and the sheet on the board."
       :after #("fetch")
       :reveal #(#(board.id counter) #(sheet board.id))
       :pattern "set the board with ?thing")

      (Beat "weigh-tests" "weigh-fold-tests" deniz.id
       "Deniz points to the tucked edge. ‘We could open it right there on the board. Or we could slide the sheet onto the counter, turn it and lift the edge from the other side.’ They want to see the list before counting paint supplies. Femi wants the board back in use. Both tests leave the choice of who gets the board until afterward."
       "Deniz offered two ways to test the tucked edge."
       :after #("set-board")
       :pattern "weigh the tests with ?thing")

      (Beat "choose-open" "choose-open-test" deniz.id
       "You choose to open the tucked edge while the sheet rests on the board. Deniz nods and puts a fingertip beside the paper, ready to keep it from moving. ‘Let's see whether your guess holds,’ they say. Femi leans closer. Nothing has been unfolded by this choice; the narrow edge still lies against the board."
       "You chose to open the fold on the board."
       :after #("weigh-tests")
       :group "fold-test-choice"
       :pattern "choose the open test with ?thing")

      (Beat "open-fold" "open-inner-fold" deniz.id
       "Deniz holds the sheet steady and lifts the tucked edge. The paper opens across the red board, and a row of Femi's pencil words appears inside. ‘There it is!’ Femi says. He touches his forehead, then laughs. The writing didn't rub away after all. The sheet stays on the board, opened wide enough for both of them to see."
       "Deniz opened the inner fold on the board and exposed the writing."
       :after #("choose-open")
       :pattern "open the inner fold with ?thing")

      (Beat "read-open" "read-open-list" deniz.id
       "Deniz reads the list aloud: brushes, then cloths, each with a space beside it for a count. ‘You made room for the numbers, but you haven't put them in yet,’ they say. Femi agrees. He had written what needed checking, not the answer to the count. Deniz traces the empty spaces in the air without marking the paper."
       "Deniz read the items to be counted and noticed the empty spaces."
       :after #("open-fold")
       :pattern "read the open list with ?thing")

      (Beat "offer-loan" "offer-board-loan" femi.id
       "You ask whether you can carry the board and open sheet to the next place Deniz needs them. Femi considers the paper, then gives a quick smile. ‘All right. I'll lend you the board for this count. Please bring it back to me afterward.’ He has not handed it over yet. Deniz says they can walk beside you and read from the sheet."
       "Femi offered you a short loan of the board."
       :after #("read-open")
       :pattern "request the board loan from ?thing")

      (Beat "loan-end" "accept-board-loan" femi.id
       "Femi lifts the board from the counter with the open sheet still resting on it. He passes the board into your hands, and you settle it into your pack with the writing side up. Deniz reads the first word before you are ready to walk. Femi keeps his hand clear until you have a firm grip."
       "Femi lent you the board with the opened sheet on it."
       :after #("offer-loan")
       :reveal #(#(board.id "pack"))
       :pattern "accept the board from ?thing")

      (Beat "choose-turn" "choose-turn-test" deniz.id
       "You choose the other test: slide the sheet off the board, then turn it and lift the tucked edge. Deniz smiles. ‘I want to see how it lies from that side.’ Femi makes room beside the board on the counter. The sheet has not moved yet. Its narrow fold still rests against the red face."
       "You chose to slide and turn the sheet."
       :after #("weigh-tests")
       :group "fold-test-choice"
       :pattern "choose the turn test with ?thing")

      (Beat "slide-sheet" "slide-folded-sheet" deniz.id
       "Deniz slides the folded sheet off the board and onto the clear part of the counter. The paper makes a soft sound against the wood. Femi steadies the board with his hand, leaving its red face bare. The narrow edge of the sheet is still tucked in. Deniz takes their hand away so you can see where it lies."
       "Deniz slid the still-folded sheet from the board onto the counter."
       :after #("choose-turn")
       :reveal #(#(sheet counter))
       :pattern "slide the sheet with ?thing")

      (Beat "turn-sheet" "turn-folded-sheet" deniz.id
       "Deniz turns the sheet over on the counter. From this side the tucked edge is easy to catch, and they lift it with a fingernail. Pencil words appear inside. Femi bends close. ‘I thought that was the last blank side,’ he says. ‘I missed a whole turn.’ The open paper remains on the counter, separate from the bare board."
       "Deniz turned the sheet and opened the tucked edge on the counter."
       :after #("slide-sheet")
       :pattern "turn the sheet with ?thing")

      (Beat "read-turn" "read-turned-list" deniz.id
       "Deniz reads the pencil words: brushes and cloths, with empty spaces for the numbers. ‘Good. Now I know what to count, not how many there are,’ they say. Femi grins at the distinction. Deniz points from the open sheet to the board. They would like to hold the board for the count while the sheet stays here for a moment."
       "Deniz read the items to be counted and asked to use the board."
       :after #("turn-sheet")
       :pattern "read the turned list with ?thing")

      (Beat "request-deniz" "request-deniz-board" femi.id
       "You ask Femi to pass the board to Deniz for their paint count. He looks at the bare red face and nods. ‘Yes. Deniz can bring it back to the hook when the count is done.’ Deniz holds out both hands but waits. Femi has agreed to the handoff; the board is still on the counter beside the open sheet."
       "Femi agreed to pass the board to Deniz."
       :after #("read-turn")
       :pattern "request the board for deniz from ?thing")

      (Beat "deniz-end" "pass-board-deniz" femi.id
       "Femi lifts the bare board from the counter and passes it to Deniz. They take it in both hands, then hold it against their side. The open sheet stays on the counter, with the list visible. ‘I'll start with the brushes,’ Deniz says. Femi points to the empty spaces on the paper and asks them to tell him the numbers."
       "Femi passed the board to Deniz; the open sheet stayed on the counter."
       :after #("request-deniz")
       :reveal #(#(board.id deniz.id))
       :pattern "pass the board to deniz with ?thing")

      (Beat "list-history" "hear-list-history" femi.id
       "Femi explains that he wrote the list before coming outside. He had folded the sheet small enough for his pocket, then brought it out for Deniz. ‘I knew I'd written it,’ he says. ‘When I saw blank paper, I jumped to the idea that the pencil had rubbed away.’ He rubs his thumb and finger together, still confused by his own hurry."
       "Femi described writing and folding the list before bringing it outside."
       :after #("compare")
       :pattern "ask ?thing about writing the list")

      (Beat "paint-wish" "hear-paint-wish" deniz.id
       "‘I don't want to guess at the paint supplies,’ Deniz says. ‘If I count the brushes and cloths, Femi can see what still needs attention.’ They smile at him. ‘And I won't put a number in an empty space just because it looks like it needs company.’ Femi says he would rather have an honest blank than a number nobody actually checked."
       "Deniz explained why the spaces on the list need a real count."
       :after #("compare")
       :pattern "ask ?thing about the paint count")

      (Beat "board-history" "hear-board-history" femi.id
       "Femi describes the board with his hands: a small oval, plain on both sides, with a rounded edge. ‘The store uses it for lists. It's light, and the wood feels firm in my hand.’ He says the hook is its usual place. The paper is a separate sheet; finding its writing doesn't require adding a mark to the board."
       "Femi described the store's board and its usual hook."
       :after #("compare")
       :pattern "ask ?thing about the red board")

      (Beat "guide" "make-fold-guide" deniz.id
       "Deniz takes a spare strip of paper from their pocket and folds it twice. They set it on the counter as a little guide. ‘See how the first opening can still leave an edge tucked in?’ They open the strip again to show you, then leave it flat. It is only a demonstration; it isn't Femi's list."
       "Deniz made a separate paper guide to the hidden fold."
       :after #("compare")
       :reveal #(#(guide counter))
       :pattern "make a fold guide with ?thing")

      (Beat "missed-edge" "discuss-missed-edge" femi.id
       "‘My thumb was right over that edge,’ Femi says. He puts his hands together to show how he held the paper during his first attempt. ‘I opened the broad fold and stopped looking.’ Deniz says they noticed the extra thickness from the side. Femi thanks them, then asks you whether you had expected the paper to be folded that way."
       "Femi and Deniz recalled how the thick edge was missed."
       :after #("compare")
       :pattern "discuss the missed edge with ?thing"))

    :rooms [street.id store.id]
    :closed [store.id]
    :cast {femi.id street.id deniz.id street.id}
    :props {board.id store.id counter street.id sheet counter guide None}
    :local {counter (Entity "feature" "the public counter" #("counter")
                           "A clear counter outside the store, with room for a small board and a sheet.")
            sheet (Entity "feature" "the folded sheet" #("sheet" "paper" "list")
                         "Femi's separate sheet of paper.")
            guide (Entity "feature" "the paper guide" #("guide" "strip")
                         "A separate strip of paper for showing a fold.")}
    :details {street.id "The paved crescent bends past the stage store. Its public counter stands outside by the loading step."
              store.id "The stage store has a wooden door and a wide window."
              board.id "A small red oval board of light wood, with a dull face and a rounded edge."
              femi.id "Femi Blake is a carpenter with a warm voice and a quick smile."
              deniz.id "Deniz Lowe is a painter who works at the stage store."}
    :aliases {femi.id #("femi") deniz.id #("deniz") board.id #("board" "inventory board")}
    :fixtures [board.id counter sheet guide]
    :open-holders {counter "on" board.id "on"}
    :answers {"where is the board" board-place
              "where is the sheet" sheet-place
              "what did femi predict" prediction
              "what is the test" test-state
              "what did the test show" list-state
              "who has the board" loan-state}
    :village v))

(setv common
  #("predict the hidden list with femi"
    "what did femi predict"
    "what did the test show"
    "try the first fold with femi blake"
    "what did the test show"
    "compare the sides with deniz"
    "where is the board"
    "where is the sheet"
    "fetch the board with femi"
    "where is the board"
    "where is the sheet"
    "set the board with femi"
    "where is the board"
    "where is the sheet"
    "weigh the tests with deniz lowe"))

(setv open-route
  #("choose the open test with deniz"
    "what is the test"
    "what did the test show"
    "open the inner fold with deniz"
    "what is the test"
    "what did the test show"
    "read the open list with deniz"
    "request the board loan from femi"
    "who has the board"
    "where is the board"
    "where is the sheet"
    "accept the board from femi"))

(setv turn-route
  #("choose the turn test with deniz"
    "what is the test"
    "where is the sheet"
    "slide the sheet with deniz"
    "where is the sheet"
    "what did the test show"
    "turn the sheet with deniz"
    "what did the test show"
    "read the turned list with deniz"
    "request the board for deniz from femi"
    "who has the board"
    "where is the board"
    "pass the board to deniz with femi"))

(setv walkthroughs
  {"loan-end" (+ common open-route)
   "deniz-end" (+ common turn-route)})

(setv optional-walkthroughs
  {"loan-end" (+ common
                 #("ask femi about writing the list"
                   "ask deniz about the paint count"
                   "ask femi about the red board"
                   "make a fold guide with deniz"
                   "discuss the missed edge with femi")
                 open-route)
   "deniz-end" (+ common
                  #("ask femi about the red board"
                    "make a fold guide with deniz"
                    "ask deniz about the paint count"
                    "discuss the missed edge with femi"
                    "ask femi about writing the list")
                  turn-route)})
